# Translated from src/ui-hero.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiHero
extends RefCounted

static func _top():
	pass

static func hfSwapHTML(it = null):
	if (((not (it is Array or it is Dictionary or (it and it == it)) or not J.t((it.get("hf") if it is Dictionary else J.g(it, "hf")))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t((it.get("ro") if it is Dictionary else J.g(it, "ro")))):
		return ""
	var _t1 = J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), L_GameForge.hfKey((it.get("hf") if it is Dictionary else J.g(it, "hf"))))
	var n = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)
	var open = J.eq((L_UiIcons.ui.get("hfsw") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfsw")), (it.get("u") if it is Dictionary else J.g(it, "u")))
	var h = (((((((((("<button class=\"btn small\" data-a=\"hfsw\" data-k=\"" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "\" aria-expanded=\"") + J.s(open)) + "\"") + ("" if (n is Array or n is Dictionary or (n and n == n)) else " disabled")) + " title=\"A heart of ") + J.s((it.get("hf") if it is Dictionary else J.g(it, "hf")))) + " swaps one line for another of its list\">Swap a line &middot; 1 heart (") + J.s(n)) + ")</button>")
	if ((open is Array or open is Dictionary or (open and open == open)) and (n is Array or n is Dictionary or (n and n == n))):
		var _f2 = func(k = null):
			var _f3 = func(r = null):
				return J.eq((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)), k)
			return (not J.mc_some((it.get("ro") if it is Dictionary else J.g(it, "ro")), _f3))
		var left = J.mc_filter(L_GameForge.hfLinesFor((it.get("hf") if it is Dictionary else J.g(it, "hf")), J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot")), _f2)
		var _f4 = func(r_1 = null, i = null):
			var _f5 = func(k_1 = null):
				return (((((((((("<button class=\"btn small\" data-a=\"hfswap\" data-k=\"" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "|") + J.s(i)) + "|") + J.s(k_1)) + "\">") + J.s(L_UiPanels.statTxt((r_1[0] if r_1 is Array and r_1.size() > 0 else J.gi(r_1, 0.0)), (r_1[1] if r_1 is Array and r_1.size() > 1 else J.gi(r_1, 1.0))))) + " &rarr; ") + J.s(L_UiPanels.statTxt(k_1, L_GameForge.hfLineVal(L_GameForge.hfInfo((it.get("hf") if it is Dictionary else J.g(it, "hf"))), k_1)))) + "</button>")
			return J.mc_join(J.mc_map(left, _f5), "")
		h = (J.s(h) + (("<div class=\"ench\">" + J.mc_join(J.mc_map((it.get("ro") if it is Dictionary else J.g(it, "ro")), _f4), "")) + "</div>"))
		pass
	return h

static func sortedBag():
	var by = ((L_UiIcons.ui.get("sort") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "sort")) if J.t((L_UiIcons.ui.get("sort") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "sort"))) else "tier")
	var _f1 = func(it = null):
		return J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	var D_ = _f1
	var _f2 = func(it_1 = null):
		return J.add(((J.n(J.g(J.fcall(D_, [it_1]), "tier")) * 100.0) + (J.n(J.g(J.fcall(D_, [it_1]), "set")) * 10.0)), ((J.length_((it_1.get("ro") if it_1 is Dictionary else J.g(it_1, "ro"))) if J.t((it_1.get("ro") if it_1 is Dictionary else J.g(it_1, "ro"))) else (it_1.get("ro") if it_1 is Dictionary else J.g(it_1, "ro"))) if J.t((J.length_((it_1.get("ro") if it_1 is Dictionary else J.g(it_1, "ro"))) if J.t((it_1.get("ro") if it_1 is Dictionary else J.g(it_1, "ro"))) else (it_1.get("ro") if it_1 is Dictionary else J.g(it_1, "ro")))) else 0.0))
	var score = _f2
	var order = {"weapon": 0.0, "armor": 1.0, "relic": 2.0}
	var _f3 = func(a = null, b = null):
		return (J.n((b.get("u") if b is Dictionary else J.g(b, "u"))) - J.n((a.get("u") if a is Dictionary else J.g(a, "u"))))
	var _f4 = func(a_1 = null, b_1 = null):
		var _t5 = (J.n(J.gi(order, J.g(J.fcall(D_, [a_1]), "slot"))) - J.n(J.gi(order, J.g(J.fcall(D_, [b_1]), "slot"))))
		return (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else (J.n(J.fcall(score, [b_1])) - J.n(J.fcall(score, [a_1]))))
	var _f6 = func(a_2 = null, b_2 = null):
		var _t7 = (J.n(J.fcall(score, [b_2])) - J.n(J.fcall(score, [a_2])))
		return (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else J.mc_localeCompare(J.g(J.fcall(D_, [a_2]), "name"), J.g(J.fcall(D_, [b_2]), "name")))
	return J.mc_sort(J.mc_slice((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), (_f3 if (by is String and by == "new") else (_f4 if (by is String and by == "slot") else _f6)))

static func junkHTML():
	var j = J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.fv(L_GameGateRules.isJunk))
	if (not J.t((float(j.size()) if j is Array else J.length_(j))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return ""
	var _f1 = func(a = null, it = null):
		return J.add(a, L_GameSkillsMarket.sellValue(it))
	var g = J.mc_reduce(j, _f1, 0.0)
	return (("<button class=\"btn small warn\" data-a=\"junk\">" + (((("Press again to sell " + J.s((float(j.size()) if j is Array else J.length_(j)))) + " for ") + J.s(L_UiPanels.gold(g))) if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "junk") else ((("Sell junk (" + J.s((float(j.size()) if j is Array else J.length_(j)))) + " Common and Uncommon) &middot; ") + J.s(L_UiPanels.gold(g))))) + "</button>")

static func tierBulkHTML(kind = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or ((kind is String and kind == "salv") and not J.t(L_GamePhasesTown.workOpen()))):
		return ""
	var _f1 = func(t = null):
		var lot = L_GameGateRules.tierLot(t)
		if not J.t((float(lot.size()) if lot is Array else J.length_(lot))):
			return ""
		var key = (("st" if (kind is String and kind == "sell") else "sv") + J.s(t))
		var _f2 = func(a = null, it = null):
			return J.add(a, (L_GameSkillsMarket.sellValue(it) if (kind is String and kind == "sell") else L_GamePhasesTown.dustValue(it)))
		var v = J.mc_reduce(lot, _f2, 0.0)
		var price = (L_UiPanels.gold(v) if (kind is String and kind == "sell") else L_UiPanels.dust(v))
		return (((((((("<button class=\"btn small bulk t" + J.s(t)) + "\" data-a=\"") + ("selltier" if (kind is String and kind == "sell") else "salvtier")) + "\" data-k=\"") + J.s(t)) + "\">") + (((("Press again: " + J.s((float(lot.size()) if lot is Array else J.length_(lot)))) + " for ") + J.s(price)) if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), key) else ((((((("Sell" if (kind is String and kind == "sell") else "Salvage") + " ") + J.s(J.gi(L_GameData.TIERS, t))) + " (") + J.s((float(lot.size()) if lot is Array else J.length_(lot)))) + ") &middot; ") + J.s(price)))) + "</button>")
	return J.mc_join(J.mc_map(L_GameGateRules.BULK_TIERS, _f1), "")

static func salvJunkHTML():
	var j = J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.fv(L_GameGateRules.isJunk))
	if ((not J.t((float(j.size()) if j is Array else J.length_(j))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(L_GamePhasesTown.workOpen())):
		return ""
	var _f1 = func(a = null, it = null):
		return J.add(a, L_GamePhasesTown.dustValue(it))
	var n = J.mc_reduce(j, _f1, 0.0)
	return (("<button class=\"btn small\" data-a=\"sjunk\">" + (((("Press again to salvage " + J.s((float(j.size()) if j is Array else J.length_(j)))) + " for ") + J.s(L_UiPanels.dust(n))) if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "sjunk") else ("Salvage junk &middot; " + J.s(L_UiPanels.dust(n))))) + "</button>")

static func bagHTML():
	var sl = ((L_Scenes.VIEW.get("bag") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "bag")) if J.t((L_Scenes.VIEW.get("bag") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "bag"))) else "all")
	var _f1 = func(it = null):
		return ((sl is String and sl == "all") if J.t((sl is String and sl == "all")) else J.eq(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot"), sl))
	var all = J.mc_filter(sortedBag(), _f1)
	var n = J.m_max_v([L_UiPanels.BAG_PAGE, J.bor((L_UiIcons.ui.get("bagN") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "bagN")), 0.0)])
	var more = ((float(all.size()) if all is Array else J.length_(all)) - J.n(n))
	var _f2 = func(it_1 = null):
		var d = J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id")))
		var cur = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), (d.get("slot") if d is Dictionary else J.g(d, "slot")))
		var conf = J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("d" + J.s((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))))
		return L_UiPanels.itemCard(it_1, ((((((("<button class=\"btn small primary\" data-a=\"equip\" data-k=\"" + J.s((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))) + "\">") + ("Swap" if (cur is Array or cur is Dictionary or (cur and cur == cur)) else "Equip")) + "</button>") + J.s(("" if J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))) else L_UiPanels.lockBtn(it_1)))) + J.s(L_UiPanels.reforgeBtn(it_1))) + ("" if (J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))) or J.t((it_1.get("lk") if it_1 is Dictionary else J.g(it_1, "lk")))) else (((((((((("<button class=\"btn small\" data-a=\"salvage\" data-k=\"" + J.s((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))) + "\" title=\"Break it into bone dust\">Salvage &middot; ") + J.s(L_UiPanels.dust(L_GamePhasesTown.dustValue(it_1)))) + "</button>") if J.t(L_GamePhasesTown.workOpen()) else "") + "<button class=\"btn small warn\" data-a=\"discard\" data-k=\"") + J.s((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))) + "\">") + ("Confirm" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "Discard")) + "</button>"))), true)
	var rows = J.mc_join(J.mc_map(J.mc_slice(all, 0.0, n), _f2), "")
	var _f3 = func(k = null):
		return (((((("<button class=\"linkbtn\" data-a=\"sort\" data-k=\"" + J.s(k)) + "\" aria-pressed=\"") + J.s(J.eq(((L_UiIcons.ui.get("sort") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "sort")) if J.t((L_UiIcons.ui.get("sort") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "sort"))) else "tier"), k))) + "\">") + J.s(J.gi(L_UiPanels.BAG_SORTS, k))) + "</button>")
	var _f4 = func(x = null):
		return [x, J.gi(L_GameData.SLOTS, x)]
	var _f5 = func(_p0 = null):
		var k_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var t = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return (((((("<button class=\"linkbtn\" data-a=\"bagsl\" data-k=\"" + J.s(k_1)) + "\" aria-pressed=\"") + J.s(J.eq(sl, k_1))) + "\">") + J.s(t)) + "</button>")
	return ((((((((((("<section class=\"win\" aria-labelledby=\"h-bag\"><h2 class=\"win-h\" id=\"h-bag\">Bag " + J.s(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))))) + "/") + J.s(L_GameData.bagMax())) + ((" &middot; " + J.s(J.mc_toLocaleString(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0))) + " dust") if J.t(L_GamePhasesTown.workOpen()) else "")) + "</h2>") + "<p class=\"lede\">Uniques ignore the bag limit. Green lines are bonus rolls.</p>") + ((((("<div class=\"note " + J.s((J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c") if J.t(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c")) else ""))) + "\"><span>") + J.s(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))) + "</span></div>") if (J.t((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))) and J.t(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "mk"))) else "")) + (((((((("<div class=\"bag-tools\">Sort: " + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_UiPanels.BAG_SORTS]), _f3), "")) + " &middot; Show: ") + J.mc_join(J.mc_map(J.mc_concat([["all", "All"]], J.mc_map(L_GameData.GEAR_SLOTS, _f4)), _f5), "")) + J.s(junkHTML())) + J.s(salvJunkHTML())) + J.s(tierBulkHTML("salv"))) + "</div>") if J.t(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))) else "")) + ((("<div class=\"items\">" + J.s(rows)) + "</div>") if (rows is Array or rows is Dictionary or (rows and rows == rows)) else ((("<p class=\"lede\">No " + J.mc_toLowerCase((J.gi(L_GameData.SLOTS, sl) if J.t(J.gi(L_GameData.SLOTS, sl)) else ""))) + " pieces in the bag. <button class=\"linkbtn\" data-a=\"bagsl\" data-k=\"all\">Show all</button></p>") if J.t(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))) else "<p class=\"lede\">Empty. Kill things and clear rooms to fill it.</p>"))) + ((((("<div class=\"btns\"><button class=\"btn small\" data-a=\"bagmore\">Show " + J.s(J.m_min_v([L_UiPanels.BAG_PAGE, more]))) + " more (") + J.s(more)) + " not shown)</button></div>") if J.gt(more, 0.0) else "")) + "</section>")

static func buildLineHTML():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var k = J.call_static("Object", "keys", [L_GameProgression.PATHS])
	var best = J.m_max_v(J.concat_all([J.to_array(J.mc_map(k, J.fv(L_GameProgression.pathPts)))]))
	if J.le(best, 0.0):
		return ""
	var _f1 = func(x = null):
		return J.eq(L_GameProgression.pathPts(x), best)
	var p = J.mc_filter(k, _f1)
	var lean = ((P_.get("capPath") if P_ is Dictionary else J.g(P_, "capPath")) if J.mc_includes(p, (P_.get("capPath") if P_ is Dictionary else J.g(P_, "capPath"))) else (p[0] if p is Array and p.size() > 0 else J.gi(p, 0.0)))
	var sp = L_GameBuilds.sgnPath()
	var _f2 = func(id = null):
		return J.gi(L_GameBuilds.RUNES, id)
	var _f3 = func(id_1 = null):
		return J.g(J.gi(L_GameBuilds.RUNES, id_1), "name")
	var rn = J.mc_map(J.mc_filter(J.call_static("Object", "values", [((P_.get("runes") if P_ is Dictionary else J.g(P_, "runes")) if J.t((P_.get("runes") if P_ is Dictionary else J.g(P_, "runes"))) else {})]), _f2), _f3)
	var _f4 = func(n = null):
		return (("<span>" + J.s(n)) + "</span>")
	return (((((((("<p class=\"u-sub\"><span>Build: " + J.s(J.g(J.gi(L_GameProgression.PATHS, lean), "name"))) + " (") + J.s(best)) + (" point)" if (best is float and best == 1.0) else " points)")) + "</span>") + (((" &middot; <span>Signature: " + J.s(J.g(J.gi(L_GameBuilds.SGN, sp), "name"))) + "</span>") if (sp is Array or sp is Dictionary or (sp and sp == sp)) else "")) + ((" &middot; <span>Runes:</span> " + J.mc_join(J.mc_map(rn, _f4), ", ")) if J.t((float(rn.size()) if rn is Array else J.length_(rn))) else "")) + "</p>")

static func phylHTML():
	if not (L_GamePhyl.PHYL_ON is Array or L_GamePhyl.PHYL_ON is Dictionary or (L_GamePhyl.PHYL_ON and L_GamePhyl.PHYL_ON == L_GamePhyl.PHYL_ON)):
		return ""
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var c = L_GamePhyl.corrI()
	var b = L_GamePhyl.corrBand()
	var town = J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")
	var h = ((((((("<div class=\"ph-row\" title=\"Corruption: what the Ledger has made of you. Dark power raises it; restraint lowers it.\">" + J.s(inkStain(c))) + "<span><b>Corruption ") + J.s(c)) + "</b> &middot; ") + J.s((b.get("name") if b is Dictionary else J.g(b, "name")))) + ((((" &middot; <span class=\"ph-v\">" + J.s(J.g(J.gi(L_GamePhyl.VESSELS, J.g((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "v")), "name"))) + (" (cracked until dawn)" if J.t(J.g((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "cr")) else "")) + "</span>") if J.t(L_GamePhyl.phylOn()) else "")) + "</span></div>")
	# R68: corruption as a meter over its bands
	var bands := []
	for x in J.to_array(L_GamePhyl.CORR_BANDS): bands.append({"min": J.n(J.g(x, "min")), "name": L_Screens.tx(J.g(x, "name"))})
	h = L_Screens.corr_place({"c": J.n(c), "band": L_Screens.tx(J.g(b, "name")), "bands": bands, "head": L_Screens.tx("Corruption"),
		"vessel": (L_Screens.tx(J.g(J.gi(L_GamePhyl.VESSELS, J.g(J.g(P_, "phyl"), "v")), "name")) + (L_Screens.tx(" (cracked until dawn)") if J.t(J.g(J.g(P_, "phyl"), "cr")) else "")) if J.t(L_GamePhyl.phylOn()) else "",
		"tip": L_Screens.tx("Corruption: what the Ledger has made of you. Dark power raises it; restraint lowers it.")})
	var fx = []
	if J.ge(c, L_GamePhyl.CORR_SEEN):
		J.mc_push(fx, "sieges bring one more foe each wave; the villages cool a step a day")
		pass
	if J.ge(c, L_GamePhyl.CORR_HUNGER):
		J.mc_push(fx, "the Ledger may hunger at dawn")
		pass
	if J.t((P_.get("named") if P_ is Dictionary else J.g(P_, "named"))):
		J.mc_push(fx, "the Grand Inquisitor knows your name")
		pass
	if J.t((float(fx.size()) if fx is Array else J.length_(fx))):
		var t = J.mc_join(fx, "; ")
		h = (J.s(h) + ((("<p class=\"u-sub ph-fx\">" + J.mc_toUpperCase((t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)))) + J.s(J.mc_slice(t, 1.0))) + ".</p>"))
		pass
	if (J.t((P_.get("hun") if P_ is Dictionary else J.g(P_, "hun"))) and J.eq(J.g((P_.get("hun") if P_ is Dictionary else J.g(P_, "hun")), "d"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))):
		h = (J.s(h) + (((("<div class=\"chips\"><span class=\"chip " + ("mem-buff" if J.eq(J.g((P_.get("hun") if P_ is Dictionary else J.g(P_, "hun")), "k"), "dmg") else "")) + "\">") + ("Fed the Ledger: +5% damage until dawn" if J.eq(J.g((P_.get("hun") if P_ is Dictionary else J.g(P_, "hun")), "k"), "dmg") else "Refused the Ledger: -5% max HP until dawn")) + "</span></div>"))
		pass
	if J.t(L_GamePhyl.hungerOpen()):
		var v = L_GamePhyl.hungerVictim()
		h = (J.s(h) + (((("<div class=\"ph-hunger\"><p class=\"q-note bad\">The Ledger hungers. Give it one of your Reserve and your dead strike 5% harder today; refuse and it takes 5% of your max HP until dawn.</p><div class=\"btns\"><button class=\"btn small danger\" data-a=\"hunger\" data-k=\"feed\"" + ("" if (v is Array or v is Dictionary or (v and v == v)) else " disabled title=\"No one in your Reserve\"")) + ">") + (("Give it " + J.s((v.get("nick") if v is Dictionary else J.g(v, "nick")))) if (v is Array or v is Dictionary or (v and v == v)) else "Give it a Reserve minion")) + "</button><button class=\"btn small\" data-a=\"hunger\" data-k=\"refuse\">Refuse</button></div></div>"))
		pass
	h = J.add(h, formHTML(town))
	if (J.t(L_GamePhyl.phylCan()) and (town is Array or town is Dictionary or (town and town == town))):
		var _f1 = func(k = null):
			return (((((("<button class=\"btn small primary\" data-a=\"phylbind\" data-k=\"" + J.s(k)) + "\" title=\"") + J.s(J.g(J.gi(L_GamePhyl.VESSELS, k), "desc"))) + "\">") + J.s(J.g(J.gi(L_GamePhyl.VESSELS, k), "name"))) + "</button>")
		h = (J.s(h) + (((("<div class=\"ph-bind\"><p class=\"q-note\">The Ledger offers to bind your soul into a vessel. Once a day a killing blow will leave you at 1 HP, but your corruption will never fall under " + J.s(L_GamePhyl.PHYL_FLOOR)) + ". Choose the vessel:</p><div class=\"btns\">") + J.mc_join(J.mc_map(L_GamePhyl.VESSEL_IDS, _f1), "")) + "</div></div>"))
		pass
	return h

static func formHTML(town = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var k = L_GamePhyl.formOf()
	if (k is Array or k is Dictionary or (k and k == k)):
		var F = J.gi(L_GamePhyl.FORMS, k)
		var st = L_GamePhyl.formSt()
		return ((((((((((((("<div class=\"ph-form f-" + J.s(k)) + "\"><p><b>") + J.s((F.get("name") if F is Dictionary else J.g(F, "name")))) + "</b> &middot; stage ") + J.s(st)) + " of 3</p><p class=\"u-sub\">") + J.s((F.get("gain") if F is Dictionary else J.g(F, "gain")))) + ".</p><p class=\"u-sub bad\">Cost: ") + J.s((F.get("cost") if F is Dictionary else J.g(F, "cost")))) + ".</p>") + ((((("<p class=\"u-sub\">" + J.s(J.gi((F.get("s2") if F is Dictionary else J.g(F, "s2")), 0.0))) + ": ") + J.s(J.gi((F.get("s2") if F is Dictionary else J.g(F, "s2")), 1.0))) + ".</p>") if J.ge(st, 2.0) else (((("<p class=\"u-sub dim\">At corruption " + J.s(L_GamePhyl.FM_FORM_S2)) + ": ") + J.s(J.gi((F.get("s2") if F is Dictionary else J.g(F, "s2")), 0.0))) + ".</p>"))) + ((((("<p class=\"u-sub\">Apotheosis, " + J.s(J.gi((F.get("apo") if F is Dictionary else J.g(F, "apo")), 0.0))) + ": ") + J.s(J.gi((F.get("apo") if F is Dictionary else J.g(F, "apo")), 1.0))) + ". Once a run.</p>") if J.ge(st, 3.0) else (((("<p class=\"u-sub dim\">At corruption " + J.s(L_GamePhyl.FM_FORM_S3)) + ": ") + J.s(J.gi((F.get("apo") if F is Dictionary else J.g(F, "apo")), 0.0))) + ".</p>"))) + "</div>")
	if (((not (town is Array or town is Dictionary or (town and town == town)) or not J.t(L_GamePhyl.phylOn())) or J.lt(L_GamePhyl.corr(), L_GamePhyl.FM_FORM_AT)) or J.t((P_.get("form") if P_ is Dictionary else J.g(P_, "form")))):
		return ""
	var _f1 = func(f = null):
		var F_1 = J.gi(L_GamePhyl.FORMS, f)
		var ok = J.mcall(F_1, "ok", [])
		return (((((((((((((((((("<div class=\"ph-fcard" + ("" if (ok is Array or ok is Dictionary or (ok and ok == ok)) else " dim")) + "\"><p><b>") + J.s((F_1.get("name") if F_1 is Dictionary else J.g(F_1, "name")))) + "</b> <span class=\"u-sub\">") + J.s((F_1.get("need") if F_1 is Dictionary else J.g(F_1, "need")))) + "</span></p><p class=\"u-sub\">") + J.s((F_1.get("gain") if F_1 is Dictionary else J.g(F_1, "gain")))) + ".</p><p class=\"u-sub bad\">Cost: ") + J.s((F_1.get("cost") if F_1 is Dictionary else J.g(F_1, "cost")))) + ".</p><button class=\"btn small") + (" primary" if (ok is Array or ok is Dictionary or (ok and ok == ok)) else "")) + "\" data-a=\"form\" data-k=\"") + J.s(f)) + "\"") + ("" if (ok is Array or ok is Dictionary or (ok and ok == ok)) else ((" disabled title=\"" + J.s((F_1.get("need") if F_1 is Dictionary else J.g(F_1, "need")))) + "\""))) + ">Take the form of the ") + J.s((F_1.get("name") if F_1 is Dictionary else J.g(F_1, "name")))) + "</button></div>")
	return (("<div class=\"ph-forms\"><p class=\"q-note\">The Ledger will rewrite you, once this cycle. Choose a form your build can carry:</p>" + J.mc_join(J.mc_map(L_GamePhyl.FORM_IDS, _f1), "")) + "</div>")

static func apoBtnHTML():
	if J.lt(L_GamePhyl.formSt(), 3.0):
		return ""
	var F = J.gi(L_GamePhyl.FORMS, L_GamePhyl.formOf())
	return (((((((("<button class=\"btn ult" + (" primary" if J.t(L_GamePhyl.canApo()) else "")) + "\" data-a=\"act\" data-k=\"apo\" title=\"") + J.s(J.gi((F.get("apo") if F is Dictionary else J.g(F, "apo")), 1.0))) + ". Once a run.\"") + ("" if J.t(L_GamePhyl.canApo()) else " disabled")) + ">") + J.s(J.gi((F.get("apo") if F is Dictionary else J.g(F, "apo")), 0.0))) + "</button>")

static func inkStain(c = null):
	var r = (3.0 + (J.n(c) * 0.065))
	var k = J.div(J.n(c), 100.0)
	var _f1 = func(x = null):
		return J.div(J.m_round((J.n(x) * 10.0)), 10.0)
	var q = _f1
	var d = (((((((((((((((((((((((((((((("M " + J.s(J.fcall(q, [(12.0 - J.n(r))]))) + " 12 Q ") + J.s(J.fcall(q, [(12.0 - (J.n(r) * 1.05))]))) + " ") + J.s(J.fcall(q, [(12.0 - (J.n(r) * 1.1))]))) + " 12 ") + J.s(J.fcall(q, [(12.0 - (J.n(r) * 0.95))]))) + " Q ") + J.s(J.fcall(q, [(12.0 + (J.n(r) * 1.25))]))) + " ") + J.s(J.fcall(q, [(12.0 - (J.n(r) * 1.05))]))) + " ") + J.s(J.fcall(q, [(12.0 + (J.n(r) * 0.95))]))) + " ") + J.s(J.fcall(q, [(12.0 + (J.n(r) * 0.15))]))) + " Q ") + J.s(J.fcall(q, [(12.0 + (J.n(r) * 0.75))]))) + " ") + J.s(J.fcall(q, [(12.0 + (J.n(r) * 1.2))]))) + " ") + J.s(J.fcall(q, [(12.0 - (J.n(r) * 0.15))]))) + " ") + J.s(J.fcall(q, [J.add(12.0, r)]))) + " Q ") + J.s(J.fcall(q, [(12.0 - (J.n(r) * 1.2))]))) + " ") + J.s(J.fcall(q, [(12.0 + (J.n(r) * 0.8))]))) + " ") + J.s(J.fcall(q, [(12.0 - J.n(r))]))) + " 12 Z")
	var _f2 = func(x_1 = null):
		return J.ge(c, (x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)))
	var _f3 = func(x_2 = null):
		return (((((("<circle cx=\"" + J.s((x_2[1] if x_2 is Array and x_2.size() > 1 else J.gi(x_2, 1.0)))) + "\" cy=\"") + J.s((x_2[2] if x_2 is Array and x_2.size() > 2 else J.gi(x_2, 2.0)))) + "\" r=\"") + J.s((x_2[3] if x_2 is Array and x_2.size() > 3 else J.gi(x_2, 3.0)))) + "\" fill=\"currentColor\"/>")
	var drops = J.mc_join(J.mc_map(J.mc_filter([[25.0, 19.5, 5.0, 1.1], [50.0, 4.5, 19.0, 1.4], [75.0, 20.0, 19.5, 1.7]], _f2), _f3), "")
	return (((((("<svg class=\"ink-stain\" viewBox=\"0 0 24 24\" width=\"28\" height=\"28\" aria-hidden=\"true\"><path d=\"" + J.s(d)) + "\" fill=\"currentColor\" opacity=\"") + J.mc_toFixed((0.45 + (J.n(k) * 0.55)), 2.0)) + "\"/>") + J.s(drops)) + "</svg>")

static func scarTip(s = null):
	var D_ = J.gi(L_GameScars.SCARS, (s.get("k") if s is Dictionary else J.g(s, "k")))
	return ((((((((J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name"))) + (" (Mark of Survival)" if J.t((s.get("rit") if s is Dictionary else J.g(s, "rit"))) else (" (deepened)" if J.t((s.get("deep") if s is Dictionary else J.g(s, "deep"))) else ""))) + ". From ") + J.s((D_.get("from") if D_ is Dictionary else J.g(D_, "from")))) + ". Bane: ") + J.s(L_GameScars.scarLine(s, "bane"))) + ". Boon: ") + J.s(L_GameScars.scarLine(s, "boon"))) + ".")

static func scarStripHTML():
	if not (L_GameScars.SCAR_ON is Array or L_GameScars.SCAR_ON is Dictionary or (L_GameScars.SCAR_ON and L_GameScars.SCAR_ON == L_GameScars.SCAR_ON)):
		return ""
	var L_ = L_GameScars.scarsL()
	var p = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scarP")
	if (not J.t((float(L_.size()) if L_ is Array else J.length_(L_))) and not (p is Array or p is Dictionary or (p and p == p))):
		return ""
	var _f1 = func(s = null):
		return (((((("<span class=\"chip scar" + (" rit" if J.t((s.get("rit") if s is Dictionary else J.g(s, "rit"))) else (" deep" if J.t((s.get("deep") if s is Dictionary else J.g(s, "deep"))) else ""))) + "\" title=\"") + J.s(scarTip(s))) + "\"><i aria-hidden=\"true\">&#10007;</i> ") + J.s(L_GameMarks.scarName(s))) + "</span>")
	return ((("<div class=\"chips scar-strip\">" + J.mc_join(J.mc_map(L_, _f1), "")) + ((((("<span class=\"chip bad\" title=\"" + J.s(scarTip(p))) + "\">A sixth scar waits: ") + J.s(J.g(J.gi(L_GameScars.SCARS, (p.get("k") if p is Dictionary else J.g(p, "k"))), "name"))) + "</span>") if (p is Array or p is Dictionary or (p and p == p)) else "")) + "</div>")

static func soPowTxt(n = null, slot = null, t = null):
	var P_ = L_GameSpirit.soPow(n, slot)
	if not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		return ""
	var K = L_GameSpirit.soK({"n": n, "t": t, "emp": 0.0})
	return ((((((J.s(J.gi(J.gi(L_GameData.STATL, (P_.get("st") if P_ is Dictionary else J.g(P_, "st"))), 0.0)) + " line (") + ((("x" + J.s((P_.get("v") if P_ is Dictionary else J.g(P_, "v")))) + " ") if J.gt((P_.get("v") if P_ is Dictionary else J.g(P_, "v")), 1.0) else "")) + "a rolled line of the item's set at ") + J.s(J.m_round((J.n(K) * 100.0)))) + "%)") if J.t((P_.get("st") if P_ is Dictionary else J.g(P_, "st"))) else J.mcall(P_, "d", [(J.n((P_.get("v") if P_ is Dictionary else J.g(P_, "v"))) * J.n(K))]))

static func soLineHTML(it = null):
	if (not J.t((it.get("so") if it is Dictionary else J.g(it, "so"))) or not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))):
		return ""
	var e = J.bor(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "emp"), 0.0)
	return (((((((((("<div class=\"i-so\"><span class=\"so-gem" + (" boss" if J.t(L_GameSpirit.spiritBoss(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "n"))) else "")) + "\" aria-hidden=\"true\"></span>Soul socket &middot; ") + J.s(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "n"))) + " (") + J.s(J.gi(L_GameData.RANKS, J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "t")))) + ")") + ((((" &middot; empowered " + J.s(e)) + "/") + J.s(L_GameSpirit.SO_EMP_MAX)) if (e is Array or e is Dictionary or (e and e == e)) else "")) + ": <b>") + J.s(L_GameSpirit.soDesc(it))) + "</b></div>")

static func soKitName(n = null):
	return ("Boss" if J.t(L_GameSpirit.spiritBoss(n)) else (J.g(J.gi(L_GameKits.KITS, J.gi(L_GameKits.KIT_OF, n)), "name") if J.t(J.gi(L_GameKits.KITS, J.gi(L_GameKits.KIT_OF, n))) else ""))
