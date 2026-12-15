# Translated from src/ui-hero.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiHero
extends RefCounted

static func _top():
	pass

static func heartforgeHTML(bagFull = null):
	var hs = L_GameForge.hfHearts()
	var h = ("<p class=\"group-h\">Heartforge</p>" + J.s(L_UiPanels.brief("hforge", "A boss, warden, secret master or Hunger heart, gold and bone dust forge a piece of its set in the slot you pick, with the bonus lines you choose from the boss's six, at the top of their range. Secret masters and the Hunger add a minor power. Reforging keeps the lines; a second heart swaps one.", "q-note")))
	if not J.t((float(hs.size()) if hs is Array else J.length_(hs))):
		return (J.s(h) + "<p class=\"q-note\">You hold no heart that the forge can use yet.</p>")
		pass
	var boss = ((L_UiIcons.ui.get("hfB") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfB")) if J.mc_includes(hs, L_GameForge.hfKey((L_UiIcons.ui.get("hfB") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfB")))) else J.mc_slice((hs[0] if hs is Array and hs.size() > 0 else J.gi(hs, 0.0)), 2.0))
	var I = L_GameForge.hfInfo(boss)
	var slot = ((L_UiIcons.ui.get("hfS") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfS")) if J.t(J.gi(L_GameData.SLOTS, (L_UiIcons.ui.get("hfS") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfS")))) else "weapon")
	var ok = L_GameForge.hfLinesFor(boss, slot)
	var want = (J.n((I.get("n") if I is Dictionary else J.g(I, "n"))) - (1.0 if J.t((I.get("pw") if I is Dictionary else J.g(I, "pw"))) else 0.0))
	var _f1 = func(k = null):
		return J.mc_includes(ok, k)
	var sel = J.mc_slice(J.mc_filter(((L_UiIcons.ui.get("hfL") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfL")) if J.t((L_UiIcons.ui.get("hfL") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfL"))) else []), _f1), 0.0, want)
	var c = L_GameForge.hfCost(boss)
	var _f2 = func(k_1 = null):
		return (((((((((("<button class=\"btn small" + (" primary" if J.eq(J.mc_slice(k_1, 2.0), boss) else "")) + "\" data-a=\"hfb\" data-k=\"") + J.s(J.mc_slice(k_1, 2.0))) + "\" aria-pressed=\"") + J.s(J.eq(J.mc_slice(k_1, 2.0), boss))) + "\">") + J.s(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_1), "name"))) + " &times;") + J.s(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1))) + "</button>")
	h = (J.s(h) + (("<div class=\"chips\">" + J.s(L_Screens.picks("hfb", hs, J.mc_join(J.mc_map(hs, _f2), "")))) + "</div>"))
	var _f3 = func(sl = null):
		return (((((((("<button class=\"btn small" + (" primary" if J.eq(sl, slot) else "")) + "\" data-a=\"hfs\" data-k=\"") + J.s(sl)) + "\" aria-pressed=\"") + J.s(J.eq(sl, slot))) + "\">") + J.s(J.gi(L_GameData.SLOTS, sl))) + "</button>")
	h = (J.s(h) + (("<div class=\"chips\">" + J.s(L_Screens.picks("hfs", L_GameData.GEAR_SLOTS, J.mc_join(J.mc_map(L_GameData.GEAR_SLOTS, _f3), "")))) + "</div>"))
	var _f4 = func(k_2 = null):
		return (((((((("<button class=\"btn small" + (" primary" if J.mc_includes(sel, k_2) else "")) + "\" data-a=\"hfl\" data-k=\"") + J.s(k_2)) + "\" aria-pressed=\"") + J.s(J.mc_includes(sel, k_2))) + "\">") + J.s(L_UiPanels.statTxt(k_2, L_GameForge.hfLineVal(I, k_2)))) + "</button>")
	h = (J.s(h) + ((((((("<p class=\"q-note\">Pick " + J.s(want)) + " line") + ("s" if J.gt(want, 1.0) else "")) + ((((", plus " + J.s(J.g(J.gi(L_GameForge.HF_POW, (I.get("pw") if I is Dictionary else J.g(I, "pw"))), "name"))) + ": ") + J.s(J.g(J.gi(L_GameForge.HF_POW, (I.get("pw") if I is Dictionary else J.g(I, "pw"))), "desc"))) if J.t((I.get("pw") if I is Dictionary else J.g(I, "pw"))) else "")) + "</p><div class=\"chips\">") + J.s(L_Screens.picks("hfl", ok, J.mc_join(J.mc_map(ok, _f4), "")))) + "</div>"))
	var can = L_GameForge.hfCan(boss, slot, sel)
	var guard_ = L_GameForge.hfGuard(boss)
	var conf = J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "hf")
	return J.s(h) + J.s(L_Screens.hf_forge(boss, slot, sel, I, J.t(bagFull), ((((((((("<div class=\"btns\"><button class=\"btn small ") + ("warn" if (guard_ is Array or guard_ is Dictionary or (guard_ and guard_ == guard_)) else "primary")) + "\" data-a=\"hforge\"") + ("" if (can is Array or can is Dictionary or (can and can == can)) else " disabled")) + ">") + ("Press again: a unique you hold still needs this heart" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else ((("Forge &middot; " + J.s(L_UiPanels.gold((c.get("g") if c is Dictionary else J.g(c, "g"))))) + " &middot; ") + J.s(L_UiPanels.dust((c.get("d") if c is Dictionary else J.g(c, "d"))))))) + "</button>") + ("<span class=\"q-note bad\">Your bag is full.</span>" if (bagFull is Array or bagFull is Dictionary or (bagFull and bagFull == bagFull)) else "")) + "</div>")))

static func hfSwapHTML(it = null):
	if (((not (it is Array or it is Dictionary or (it and it == it)) or not J.t((it.get("hf") if it is Dictionary else J.g(it, "hf")))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t((it.get("ro") if it is Dictionary else J.g(it, "ro")))):
		return ""
		pass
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

static func loadoutHTML():
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(L_GamePhasesTown.townOpen())):
		return ""
		pass
	var LS = ((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")) if J.call_static("Array", "isArray", [(L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts"))]) else [])
	var _f1 = func(x = null, i = null):
		var L_ = (J.gi(LS, i) if J.t(J.gi(LS, i)) else {})
		var s = (L_.get("s") if L_ is Dictionary else J.g(L_, "s"))
		var conf = J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("lo" + J.s(i)))
		var _f2 = func(sl = null):
			return (J.gi((s.get("gear") if s is Dictionary else J.g(s, "gear")), sl) if J.t((s.get("gear") if s is Dictionary else J.g(s, "gear"))) else (s.get("gear") if s is Dictionary else J.g(s, "gear")))
		return ((((((((((((((((((("<div class=\"lo-slot" + ("" if (s is Array or s is Dictionary or (s and s == s)) else " empty")) + "\">") + ((((((((("<div class=\"rn-row\"><input id=\"lrn\" class=\"rn-in\" maxlength=\"" + J.s(L_GamePhasesTown.NICK_MAX)) + "\" value=\"") + J.s(L_GamePhasesTown.cleanNick((L_GamePhasesTown.loadoutName(i) if ((L_UiIcons.ui.get("lrn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lrn")) == null) else (L_UiIcons.ui.get("lrn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lrn")))))) + "\" aria-label=\"New name for ") + J.s(L_GamePhasesTown.loadoutName(i))) + "\"><button class=\"btn small primary\" data-a=\"loren\" data-k=\"") + J.s(i)) + "\">Save</button><button class=\"btn small\" data-a=\"lorenx\">Cancel</button></div>") if J.eq((L_UiIcons.ui.get("lren") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lren")), i) else (("<b class=\"lo-n\">" + J.s(L_GamePhasesTown.loadoutName(i))) + "</b>"))) + "<span class=\"u-sub\">") + ((((J.s(J.length_(J.mc_filter(L_GameData.GEAR_SLOTS, _f2))) + " worn &middot; ") + J.s(J.length_((s.get("army") if s is Dictionary else J.g(s, "army"))))) + " in the army") if (s is Array or s is Dictionary or (s and s == s)) else "Empty")) + "</span>") + "<div class=\"lo-btns\"><button class=\"btn small primary\" data-a=\"louse\" data-k=\"") + J.s(i)) + "\"") + ("" if (s is Array or s is Dictionary or (s and s == s)) else " disabled")) + ">Use</button><button class=\"btn small") + (" warn" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "")) + "\" data-a=\"losave\" data-k=\"") + J.s(i)) + "\">") + ("Confirm" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "Save here")) + "</button>") + ("" if J.eq((L_UiIcons.ui.get("lren") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lren")), i) else (("<button class=\"linkbtn\" data-a=\"loreno\" data-k=\"" + J.s(i)) + "\">Rename</button>"))) + "</div></div>")
	if L_Screens.native and not J.t(L_UiIcons.ui.get("lren") != null if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lren") != null):   # R70: loadouts as cards
		var los := []
		for i_1 in int(J.n(L_GamePhasesTown.LOADOUT_N)):
			var L_1 = (J.gi(LS, i_1) if J.t(J.gi(LS, i_1)) else {})
			var s_1 = J.g(L_1, "s")
			var worn := 0
			if J.t(s_1) and J.t(J.g(s_1, "gear")):
				for sl in J.to_array(L_GameData.GEAR_SLOTS):
					if J.t(J.gi(J.g(s_1, "gear"), sl)): worn += 1
			los.append({"name": J.s(L_GamePhasesTown.loadoutName(i_1)), "empty": not J.t(s_1), "worn": worn, "slots": J.length_(L_GameData.GEAR_SLOTS),
				"army": int(J.n(J.length_(J.g(s_1, "army")))) if J.t(s_1) else 0, "acts": L_Screens._btns(L_Screens._tree(J.s(_f1.call(null, float(i_1))))),
				"wl": L_Screens.tx("worn"), "al": L_Screens.tx("in the army"), "el": L_Screens.tx("Empty")})
		return "<section class=\"win lo-w\" aria-labelledby=\"h-lo\"><h2 class=\"win-h\" id=\"h-lo\">Loadouts</h2>" + L_Screens.loadouts_place(los) + "</section>"
	return (("<section class=\"win lo-w\" aria-labelledby=\"h-lo\"><h2 class=\"win-h\" id=\"h-lo\">Loadouts</h2><div class=\"lo-strip\">" + J.mc_join(J.call_static("Array", "from", [{"length": L_GamePhasesTown.LOADOUT_N}, _f1]), "")) + "</div></section>")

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
		pass
	var _f1 = func(a = null, it = null):
		return J.add(a, L_GameSkillsMarket.sellValue(it))
	var g = J.mc_reduce(j, _f1, 0.0)
	return (("<button class=\"btn small warn\" data-a=\"junk\">" + (((("Press again to sell " + J.s((float(j.size()) if j is Array else J.length_(j)))) + " for ") + J.s(L_UiPanels.gold(g))) if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "junk") else ((("Sell junk (" + J.s((float(j.size()) if j is Array else J.length_(j)))) + " Common and Uncommon) &middot; ") + J.s(L_UiPanels.gold(g))))) + "</button>")

static func tierBulkHTML(kind = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or ((kind is String and kind == "salv") and not J.t(L_GamePhasesTown.workOpen()))):
		return ""
		pass
	var _f1 = func(t = null):
		var lot = L_GameGateRules.tierLot(t)
		if not J.t((float(lot.size()) if lot is Array else J.length_(lot))):
			return ""
			pass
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
		pass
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
	return ((((((((((("<section class=\"win\" aria-labelledby=\"h-bag\"><h2 class=\"win-h\" id=\"h-bag\">Bag " + J.s(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))))) + "/") + J.s(L_GameData.bagMax())) + ((" &middot; " + J.s(L_UiPanels.dust(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)))) if J.t(L_GamePhasesTown.workOpen()) else "")) + "</h2>") + "<p class=\"lede\">Uniques ignore the bag limit. Green lines are bonus rolls.</p>") + ((((("<div class=\"note " + J.s((J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c") if J.t(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c")) else ""))) + "\"><span>") + J.s(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))) + "</span></div>") if (J.t((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))) and J.t(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "mk"))) else "")) + (((((((("<div class=\"bag-tools\">Sort: " + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_UiPanels.BAG_SORTS]), _f3), "")) + " &middot; Show: ") + J.mc_join(J.mc_map(J.mc_concat([["all", "All"]], J.mc_map(L_GameData.GEAR_SLOTS, _f4)), _f5), "")) + J.s(junkHTML())) + J.s(salvJunkHTML())) + J.s(tierBulkHTML("salv"))) + "</div>") if J.t(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))) else "")) + ((("<div class=\"items\">" + J.s(rows)) + "</div>") if (rows is Array or rows is Dictionary or (rows and rows == rows)) else ((("<p class=\"lede\">No " + J.mc_toLowerCase((J.gi(L_GameData.SLOTS, sl) if J.t(J.gi(L_GameData.SLOTS, sl)) else ""))) + " pieces in the bag. <button class=\"linkbtn\" data-a=\"bagsl\" data-k=\"all\">Show all</button></p>") if J.t(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))) else "<p class=\"lede\">Empty. Kill things and clear rooms to fill it.</p>"))) + ((((("<div class=\"btns\"><button class=\"btn small\" data-a=\"bagmore\">Show " + J.s(J.m_min_v([L_UiPanels.BAG_PAGE, more]))) + " more (") + J.s(more)) + " not shown)</button></div>") if J.gt(more, 0.0) else "")) + "</section>")

static func skillsHTML():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _f1 = func(a = null, b = null):
		return J.add(a, b)
	var spent = J.mc_reduce(J.call_static("Object", "values", [(P_.get("skills") if P_ is Dictionary else J.g(P_, "skills"))]), _f1, 0.0)
	var h = [null]
	h[0] = ((((("<section class=\"win\" aria-labelledby=\"h-sk\"><h2 class=\"win-h\" id=\"h-sk\">Skills &middot; " + J.s((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")))) + " point") + ("" if J.eq((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 1.0) else "s")) + " to spend</h2>") + J.s(L_UiPanels.brief("skills", (((("You earn one skill point each level. Active skills appear as buttons in battle (keys 4 and up). They cost mana, and their cooldowns reset every room. Passive skills always apply. Each skill has " + J.s(L_GameSkillsMarket.SK_MAX)) + " ranks, and each rank needs ") + J.s(L_GameSkillsMarket.SK_STEP)) + " more levels than the last."), "lede")))
	var _f2 = func(g = null):
		var _f3 = func(s = null):
			return J.eq((s.get("type") if s is Dictionary else J.g(s, "type")), (g[0] if g is Array and g.size() > 0 else J.gi(g, 0.0)))
		var _f4 = func(s_1 = null):
			var rk = L_GameData.sk((s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id")))
			var next = J.add(rk, 1.0)
			var req = (L_GameSkillsMarket.skReq(s_1, next) if J.lt(rk, L_GameSkillsMarket.SK_MAX) else 0.0)
			var lockedLv = (J.lt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), req) if J.t(J.lt(rk, L_GameSkillsMarket.SK_MAX)) else J.lt(rk, L_GameSkillsMarket.SK_MAX))
			var meta = ((((((((J.s(L_GameFaithStory.skCost(s_1)) + " mana &middot; cooldown ") + J.s((s_1.get("cd") if s_1 is Dictionary else J.g(s_1, "cd")))) + " turn") + ("s" if J.gt((s_1.get("cd") if s_1 is Dictionary else J.g(s_1, "cd")), 1.0) else "")) + " &middot; ") if J.eq((s_1.get("type") if s_1 is Dictionary else J.g(s_1, "type")), "active") else "") + "Unlocks at Lv ") + J.s((s_1.get("lv") if s_1 is Dictionary else J.g(s_1, "lv"))))
			var body = ((("<div class=\"u-sub\">" + J.s((((("<span class=\"ok\">Rank " + J.s(rk)) + ":</span> ") + J.s(J.mcall(s_1, "desc", [rk]))) if (rk is Array or rk is Dictionary or (rk and rk == rk)) else J.mcall(s_1, "desc", [1.0])))) + "</div>") + (((((("<div class=\"u-sub dim\">Rank " + J.s(next)) + (((" (Lv " + J.s(req)) + ")") if (lockedLv is Array or lockedLv is Dictionary or (lockedLv and lockedLv == lockedLv)) else "")) + ": ") + J.s(J.mcall(s_1, "desc", [next]))) + "</div>") if ((rk is Array or rk is Dictionary or (rk and rk == rk)) and J.lt(rk, L_GameSkillsMarket.SK_MAX)) else ""))
			var M = J.gi(L_GameFaithStory.SKILL_MODS, (s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id")))
			var mod = L_GameFaithStory.skMod((s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id")))
			var _f5 = func(c = null):
				return (((((((((("<button class=\"btn small primary\" data-a=\"skmod\" data-k=\"" + J.s((s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id")))) + "|") + J.s(c)) + "\" title=\"") + J.s(J.gi(J.gi(M, c), 1.0))) + "\">") + J.s(J.gi(J.gi(M, c), 0.0))) + ": ") + J.s(J.gi(J.gi(M, c), 1.0))) + "</button>")
			var modH = (((((("<div class=\"u-sub ok\">Upgrade: <b>" + J.s(J.gi(J.gi(M, mod), 0.0))) + "</b>. ") + J.s(J.gi(J.gi(M, mod), 1.0))) + "</div>") if (mod is Array or mod is Dictionary or (mod and mod == mod)) else (("<div class=\"u-sub\">Choose an upgrade:</div><div class=\"btns\" style=\"margin:4px 0 0\">" + J.mc_join(J.mc_map(["a", "b"], _f5), "")) + "</div>")) if J.ge(rk, L_GameSkillsMarket.SK_MAX) else (((((((((("<div class=\"u-sub dim\">At rank " + J.s(L_GameSkillsMarket.SK_MAX)) + ", choose: ") + J.s(J.gi((M.get("a") if M is Dictionary else J.g(M, "a")), 0.0))) + " (") + J.mc_replace(J.gi((M.get("a") if M is Dictionary else J.g(M, "a")), 1.0), _RE0, "")) + ") or ") + J.s(J.gi((M.get("b") if M is Dictionary else J.g(M, "b")), 0.0))) + " (") + J.mc_replace(J.gi((M.get("b") if M is Dictionary else J.g(M, "b")), 1.0), _RE0, "")) + ").</div>"))
			var btn = ("<span class=\"u-tag ok\">Mastered</span>" if J.ge(rk, L_GameSkillsMarket.SK_MAX) else ((("<button class=\"btn small\" disabled>Reach Lv " + J.s(req)) + "</button>") if (lockedLv is Array or lockedLv is Dictionary or (lockedLv and lockedLv == lockedLv)) else (((((("<button class=\"btn small primary\" data-a=\"learn\" data-k=\"" + J.s((s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id")))) + "\"") + (" disabled" if J.le((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 0.0) else "")) + ">") + ("Rank up" if (rk is Array or rk is Dictionary or (rk and rk == rk)) else "Learn")) + "</button>")))
			var nat = L_Screens.skill_place(s_1, rk, ("<div class=\"u-sub\">" + J.s(meta) + "</div>") + J.s(body) + J.s(modH) + J.s(runeRowHTML(s_1)), btn, lockedLv)   # R55: the native card's place
			if nat != null:
				return nat
			return ((((((((((((((((("<div class=\"tt-row" + (" on" if (rk is Array or rk is Dictionary or (rk and rk == rk)) else "")) + (" off" if (not (rk is Array or rk is Dictionary or (rk and rk == rk)) and (lockedLv is Array or lockedLv is Dictionary or (lockedLv and lockedLv == lockedLv))) else "")) + "\"><div><h4>") + J.s((s_1.get("name") if s_1 is Dictionary else J.g(s_1, "name")))) + " <span class=\"u-tag\">") + J.s(rk)) + "/") + J.s(L_GameSkillsMarket.SK_MAX)) + "</span></h4><div class=\"u-sub\">") + J.s(meta)) + "</div>") + J.s(body)) + J.s(modH)) + J.s(runeRowHTML(s_1))) + "</div>") + J.s(btn)) + "</div>")
		h[0] = (J.s(h[0]) + (((("<p class=\"group-h\">" + J.s((g[1] if g is Array and g.size() > 1 else J.gi(g, 1.0)))) + "</p><div class=\"items\">") + J.mc_join(J.mc_map(J.mc_filter(L_GameSkillsMarket.SKILLS, _f3), _f4), "")) + "</div>"))
	J.mc_forEach([["active", "Active"], ["passive", "Passive"]], _f2)
	h[0] = J.add(h[0], L_UiProgression.capHTML())
	h[0] = J.add(h[0], sgnHTML())
	var _f6 = func(id = null):
		var U = J.gi(L_GamePhasesTown.ULTS, id)
		var on = J.eq((P_.get("ult") if P_ is Dictionary else J.g(P_, "ult")), id)
		return ((((((((("<div class=\"tt-row" + (" on" if (on is Array or on is Dictionary or (on and on == on)) else "")) + (" off" if J.lt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), L_GamePhasesTown.ULT_LV) else "")) + "\"><div><h4>") + J.s((U.get("name") if U is Dictionary else J.g(U, "name")))) + "</h4><div class=\"u-sub\">") + J.s((U.get("desc") if U is Dictionary else J.g(U, "desc")))) + "</div></div>") + ("<span class=\"u-tag ok\">Chosen</span>" if (on is Array or on is Dictionary or (on and on == on)) else (((("<button class=\"btn small primary\" data-a=\"ult\" data-k=\"" + J.s(id)) + "\"") + (" disabled" if J.lt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), L_GamePhasesTown.ULT_LV) else "")) + ">Choose</button>"))) + "</div>")
	h[0] = (J.s(h[0]) + (((((("<p class=\"group-h\">Ultimate" + ((" &middot; opens at level " + J.s(L_GamePhasesTown.ULT_LV)) if J.lt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), L_GamePhasesTown.ULT_LV) else "")) + "</p>") + J.s(L_UiPanels.brief("ult", (("Soul Siphon harvests a Soul, and every elite or boss that falls gives one. With " + J.s(L_GamePhasesTown.SOUL_MAX)) + " Souls, unleash your ultimate in battle (key R). Choose one here; you can switch for free in town."), "q-note"))) + "<div class=\"items\">") + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GamePhasesTown.ULTS]), _f6), "")) + "</div>"))
	if (spent is Array or spent is Dictionary or (spent and spent == spent)):
		h[0] = (J.s(h[0]) + (("<div class=\"btns\"><button class=\"btn small warn\" data-a=\"skreset\">" + ("Press again to forget all skills" if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "skreset") else (("Forget all skills (" + J.s(spent)) + " back)"))) + "</button></div>"))
		pass
	return (J.s(h[0]) + "</section>")

static func buildLineHTML():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var k = J.call_static("Object", "keys", [L_GameProgression.PATHS])
	var best = J.m_max_v(J.concat_all([J.to_array(J.mc_map(k, J.fv(L_GameProgression.pathPts)))]))
	if J.le(best, 0.0):
		return ""
		pass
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

static func sgnHTML():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var p = L_GameBuilds.sgnPath()
	var h = (("<p class=\"group-h\">Signature" + ((" &middot; opens at level " + J.s(L_GameData.SGN_LV)) if J.lt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), L_GameData.SGN_LV) else "")) + "</p>")
	if not (p is Array or p is Dictionary or (p and p == p)):
		return (((J.s(h) + "<p class=\"q-note\">") + ((((((("At level " + J.s(L_GameData.SGN_LV)) + " the path with the most skill points (at least ") + J.s(L_GameProgression.CAP_MIN)) + ") gives its signature: one active, ") + J.s(L_GameData.SGN_COST)) + " mana, once a room.") if J.lt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), L_GameData.SGN_LV) else (("Spend at least " + J.s(L_GameProgression.CAP_MIN)) + " points in one path to gain its signature."))) + "</p>")
		pass
	return (((((((((J.s(h) + "<div class=\"tt-row on\"><div><h4>") + J.s(J.g(J.gi(L_GameBuilds.SGN, p), "name"))) + " <span class=\"u-tag\">") + J.s(J.g(J.gi(L_GameProgression.PATHS, p), "name"))) + "</span></h4><div class=\"u-sub\">") + J.s(L_GameData.SGN_COST)) + " mana &middot; once a room &middot; key T</div><div>") + J.s(J.mcall(J.gi(L_GameBuilds.SGN, p), "desc", []))) + "</div></div></div>")

static func runeRowHTML(s = null):
	if ((not J.eq((s.get("type") if s is Dictionary else J.g(s, "type")), "active")) or not J.t(L_GameData.sk((s.get("id") if s is Dictionary else J.g(s, "id"))))):
		return ""
		pass
	var _f1 = func(id = null):
		return (L_GameBuilds.runeOwned(id) if J.t(J.eq(J.g(J.gi(L_GameBuilds.RUNES, id), "sk"), (s.get("id") if s is Dictionary else J.g(s, "id")))) else J.eq(J.g(J.gi(L_GameBuilds.RUNES, id), "sk"), (s.get("id") if s is Dictionary else J.g(s, "id"))))
	var own = J.mc_filter(L_GameBuilds.RUNE_IDS, _f1)
	var cur = (J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes"), (s.get("id") if s is Dictionary else J.g(s, "id"))) if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes")) else J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes"))
	if not J.t((float(own.size()) if own is Array else J.length_(own))):
		var _f2 = func(id_1 = null):
			return J.eq(J.g(J.gi(L_GameBuilds.RUNES, id_1), "sk"), (s.get("id") if s is Dictionary else J.g(s, "id")))
		var _f3 = func(id_2 = null):
			return J.g(J.gi(L_GameBuilds.RUNES, id_2), "name")
		return (("<div class=\"u-sub dim rune-row\">Rune: none found yet (" + J.mc_join(J.mc_map(J.mc_filter(L_GameBuilds.RUNE_IDS, _f2), _f3), " or ")) + ")</div>")
		pass
	var _f4 = func(id_3 = null):
		return (((((((((((((("<button class=\"btn small" + (" primary" if J.eq(cur, id_3) else "")) + "\" data-a=\"rune\" data-k=\"") + J.s((s.get("id") if s is Dictionary else J.g(s, "id")))) + "|") + J.s(id_3)) + "\" aria-pressed=\"") + J.s(J.eq(cur, id_3))) + "\" title=\"") + J.s(J.g(J.gi(L_GameBuilds.RUNES, id_3), "desc"))) + "\"") + (" disabled" if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else "")) + ">") + J.s(J.g(J.gi(L_GameBuilds.RUNES, id_3), "name"))) + "</button>")
	return (("<div class=\"rune-row chips\"><span class=\"u-sub\">Rune:</span>" + J.mc_join(J.mc_map(own, _f4), "")) + "</div>")

static func brewHTML():
	L_Screens.brew_reset()
	var h = ("<p class=\"group-h\">Brewing</p>" + J.s(L_UiPanels.brief("brew2", "Recipes take trophy parts of a role (the part words: Fang, Hide, Relic...) from a gate or deeper, plus a little gold. Tower trophies count as the deepest gate. Oils, incense and charms wait in your stash for the Gates page, banners for tonight's raids; draughts go on your belt.", "q-note")))
	var _f1 = func(r = null):
		return ((J.s(L_GameBrew.partCount(r, 0.0)) + " ") + J.s(r))
	var _f2 = func(a = null, _p1 = null):
		var n = (_p1[1] if _p1 is Array and _p1.size() > 1 else J.gi(_p1, 1.0))
		return J.add(a, n)
	h = (J.s(h) + (((("<p class=\"q-note\">Your parts: " + J.mc_join(J.mc_map(["striker", "reaper", "mender", "vanguard"], _f1), " &middot; ")) + " &middot; spare hearts ") + J.s(J.mc_reduce(L_GameBrew.spareHearts(), _f2, 0.0))) + "</p>"))
	for kind in J.iter(L_GameBrew.BREW_KINDS):
		var _f3 = func(id = null):
			return J.eq(J.g(J.gi(L_GameBrew.BREWS, id), "kind"), kind)
		var _f4 = func(id_1 = null):
			var B = J.gi(L_GameBrew.BREWS, id_1)
			var n_1 = ((J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), (B.get("belt") if B is Dictionary else J.g(B, "belt"))) if J.t(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), (B.get("belt") if B is Dictionary else J.g(B, "belt")))) else 0.0) if J.t((B.get("belt") if B is Dictionary else J.g(B, "belt"))) else L_GameBrew.stashN(id_1))
			var cap = (L_GameBrew.beltMax() if J.t((B.get("belt") if B is Dictionary else J.g(B, "belt"))) else L_GameBrew.BREW_STASH)
			return L_Screens.brew_wrap(id_1, B, n_1, cap, (((((((((((((((("<div class=\"tt-row\"><div><h4>" + J.s((B.get("name") if B is Dictionary else J.g(B, "name")))) + " <span class=\"u-tag\">") + J.s(n_1)) + "/") + J.s(cap)) + "</span></h4><div class=\"u-sub\">") + J.s((B.get("desc") if B is Dictionary else J.g(B, "desc")))) + " Needs ") + J.s(L_UiPanels.partsTxt(B))) + ".</div></div><button class=\"btn small primary\" data-a=\"brewx\" data-k=\"") + J.s(id_1)) + "\"") + ("" if J.t(L_GameBrew.brewCan(id_1)) else " disabled")) + ">Brew &middot; ") + J.s(L_UiPanels.gold(L_GameBrew.brewGold(id_1)))) + "</button></div>"))   # R60 C: a recipe card on the native Brewing page
		h = (J.s(h) + (((("<p class=\"group-h\">" + J.s(J.gi(L_GameBrew.BREW_KIND_NAME, kind))) + "</p><div class=\"items\">") + J.mc_join(J.mc_map(J.mc_filter(L_GameBrew.BREW_IDS, _f3), _f4), "")) + "</div>"))
		pass
	return h

static func phylHTML():
	if not (L_GamePhyl.PHYL_ON is Array or L_GamePhyl.PHYL_ON is Dictionary or (L_GamePhyl.PHYL_ON and L_GamePhyl.PHYL_ON == L_GamePhyl.PHYL_ON)):
		return ""
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var c = L_GamePhyl.corrI()
	var b = L_GamePhyl.corrBand()
	var town = J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")
	var h = ((((((("<div class=\"ph-row\" title=\"Corruption: what the Ledger has made of you. Dark power raises it; restraint lowers it.\">" + J.s(inkStain(c))) + "<span><b>Corruption ") + J.s(c)) + "</b> &middot; ") + J.s((b.get("name") if b is Dictionary else J.g(b, "name")))) + ((((" &middot; <span class=\"ph-v\">" + J.s(J.g(J.gi(L_GamePhyl.VESSELS, J.g((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "v")), "name"))) + (" (cracked until dawn)" if J.t(J.g((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "cr")) else "")) + "</span>") if J.t(L_GamePhyl.phylOn()) else "")) + "</span></div>")
	if L_Screens.native:   # R68: corruption as a meter over its bands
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
		pass
	if (((not (town is Array or town is Dictionary or (town and town == town)) or not J.t(L_GamePhyl.phylOn())) or J.lt(L_GamePhyl.corr(), L_GamePhyl.FM_FORM_AT)) or J.t((P_.get("form") if P_ is Dictionary else J.g(P_, "form")))):
		return ""
		pass
	var _f1 = func(f = null):
		var F_1 = J.gi(L_GamePhyl.FORMS, f)
		var ok = J.mcall(F_1, "ok", [])
		return (((((((((((((((((("<div class=\"ph-fcard" + ("" if (ok is Array or ok is Dictionary or (ok and ok == ok)) else " dim")) + "\"><p><b>") + J.s((F_1.get("name") if F_1 is Dictionary else J.g(F_1, "name")))) + "</b> <span class=\"u-sub\">") + J.s((F_1.get("need") if F_1 is Dictionary else J.g(F_1, "need")))) + "</span></p><p class=\"u-sub\">") + J.s((F_1.get("gain") if F_1 is Dictionary else J.g(F_1, "gain")))) + ".</p><p class=\"u-sub bad\">Cost: ") + J.s((F_1.get("cost") if F_1 is Dictionary else J.g(F_1, "cost")))) + ".</p><button class=\"btn small") + (" primary" if (ok is Array or ok is Dictionary or (ok and ok == ok)) else "")) + "\" data-a=\"form\" data-k=\"") + J.s(f)) + "\"") + ("" if (ok is Array or ok is Dictionary or (ok and ok == ok)) else ((" disabled title=\"" + J.s((F_1.get("need") if F_1 is Dictionary else J.g(F_1, "need")))) + "\""))) + ">Take the form of the ") + J.s((F_1.get("name") if F_1 is Dictionary else J.g(F_1, "name")))) + "</button></div>")
	return (("<div class=\"ph-forms\"><p class=\"q-note\">The Ledger will rewrite you, once this cycle. Choose a form your build can carry:</p>" + J.mc_join(J.mc_map(L_GamePhyl.FORM_IDS, _f1), "")) + "</div>")

static func apoBtnHTML():
	if J.lt(L_GamePhyl.formSt(), 3.0):
		return ""
		pass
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

static func psForgeHTML(bagFull = null):
	if not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)):
		return ""
		pass
	var h = ""
	if J.t(L_GamePurse.psAbyss()):
		var _f1 = func(l = null):
			var _f2 = func(sl = null):
				var w = L_GamePurse.psAbyssWhy(sl, l)
				return (((((((("<button class=\"btn small\" data-a=\"psab\" data-k=\"" + J.s(sl)) + "|") + J.s(l)) + "\"") + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">") + J.s(J.gi(L_GameData.SLOTS, sl))) + "</button>")
			return (((((("<div class=\"tt-row\"><div><h4>" + J.s(J.g(J.gi(L_GamePurse.ABYSS_LINE, l), "name"))) + "</h4><div class=\"u-sub\">") + J.s(J.g(J.gi(L_GamePurse.ABYSS_LINE, l), "d"))) + "</div></div><div class=\"btns\" style=\"margin:0\">") + J.mc_join(J.mc_map(L_GameData.GEAR_SLOTS, _f2), "")) + "</div></div>")
		h = (J.s(h) + (((((((("<div class=\"items\"><div class=\"tt-row\"><div><h4>Abyssal forge <span class=\"u-tag\">" + J.s(J.m_min_v([L_GamePurse.psAbyss(), 99.0]))) + "/") + J.s(L_GamePurse.PS_AB_N)) + " abyssal trophies</span></h4><div class=\"u-sub\">Throne of Ash gear with one abyssal line &middot; costs ") + J.s(L_UiPanels.gold(L_GamePurse.PS_AB_G))) + "</div></div></div>") + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GamePurse.ABYSS_LINE]), _f1), "")) + "</div>"))
		pass
	if J.t(L_GamePurse.psSeals()):
		var _f3 = func(sl_1 = null):
			var w_1 = L_GamePurse.psDvWhy(sl_1)
			return (((((("<button class=\"btn small\" data-a=\"psdv\" data-k=\"" + J.s(sl_1)) + "\"") + (((" disabled title=\"" + J.s(w_1)) + "\"") if (w_1 is Array or w_1 is Dictionary or (w_1 and w_1 == w_1)) else "")) + ">") + J.s(J.gi(L_GameData.SLOTS, sl_1))) + "</button>")
		h = (J.s(h) + (((((((((((((("<div class=\"items\"><div class=\"tt-row\"><div><h4>Delver forge <span class=\"u-tag\">" + J.s(J.m_min_v([L_GamePurse.psSeals(), 99.0]))) + "/") + J.s(L_GamePurse.PS_DV_N)) + " seals</span></h4><div class=\"u-sub\">") + J.s(J.g(J.gi(L_GameData.DUNGEONS, L_GamePurse.psDvGate()), "name"))) + " gear with the Delver mark &middot; costs ") + J.s(L_UiPanels.gold(L_GamePurse.psDvG()))) + ". Two worn: +") + J.s(L_GamePurse.PS_DV_ROAD)) + "% damage on the roads and map sites. Three: crypt traps fire again at half, and delvers repelled leave a seal and +") + J.s(L_GamePurse.PS_DV_RP)) + " research points more.</div></div><div class=\"btns\" style=\"margin:0\">") + J.mc_join(J.mc_map(L_GameData.GEAR_SLOTS, _f3), "")) + "</div></div></div>"))
		pass
	return h

static func purseRowHTML(C = null):
	var n = J.mcall(C, "held", [])
	var off = ((not J.t(J.mcall(C, "on", []))) if J.t((C.get("on") if C is Dictionary else J.g(C, "on"))) else (C.get("on") if C is Dictionary else J.g(C, "on")))
	var _f1 = func(k = null):
		return J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k), 0.0)
	var _f2 = func(k_1 = null):
		return J.g(L_GameSpirit.spiritParse(k_1), "n")
	var _f3 = func(k_2 = null):
		return J.gt(J.gi((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")), k_2), 0.0)
	var _f4 = func(k_3 = null):
		return ((J.s(k_3) + " ") + J.s(J.gi((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")), k_3)))
	var v = (((J.s(n) + "/") + J.s(L_GameRoads.ORE_HOLD)) if J.eq((C.get("k") if C is Dictionary else J.g(C, "k")), "ore") else (((J.s(n) + "/") + J.s(L_GameVillages.VIL_SALT_MAX)) if J.eq((C.get("k") if C is Dictionary else J.g(C, "k")), "salt") else ((((J.s(n) + " (") + J.s(J.g(J.new_obj("Set", [J.mc_map(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})]), _f1), _f2)]), "size"))) + " kinds)") if J.eq((C.get("k") if C is Dictionary else J.g(C, "k")), "spirits") else ((J.s(n) + (((" (" + J.mc_join(J.mc_map(J.mc_slice(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")) if J.t((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))) else {})]), _f3), 0.0, 3.0), _f4), ", ")) + ")") if (n is Array or n is Dictionary or (n and n == n)) else "")) if J.eq((C.get("k") if C is Dictionary else J.g(C, "k")), "parts") else J.s(n)))))
	var _f5 = func(L_ = null):
		var _f6 = func(x = null):
			return (("<span>" + J.s((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)))) + "</span>")
		return J.mc_join(J.mc_map(L_, _f6), ", ")
	var list = _f5
	var nat = L_Screens.purse_row(C, n, v, off)   # R60: a tile on the native Purse
	if nat != null: return nat
	return (((((((("<div class=\"tt-row ps-row" + (" dim" if (off is Array or off is Dictionary or (off and off == off)) else "")) + "\"><div><h4>") + J.s((C.get("name") if C is Dictionary else J.g(C, "name")))) + " <span class=\"u-tag num\">") + J.s(("off" if (off is Array or off is Dictionary or (off and off == off)) else v))) + "</span></h4>") + ((((("<div class=\"u-sub\">from: " + J.s(J.fcall(list, [(C.get("src") if C is Dictionary else J.g(C, "src"))]))) + "</div><div class=\"u-sub\">spent: ") + J.s(J.fcall(list, [(C.get("sink") if C is Dictionary else J.g(C, "sink"))]))) + "</div>") if ((n is Array or n is Dictionary or (n and n == n)) or (off is Array or off is Dictionary or (off and off == off))) else (("<div class=\"u-sub\">Not met yet: " + J.s(J.gi(J.gi((C.get("src") if C is Dictionary else J.g(C, "src")), 0.0), 0.0))) + ".</div>"))) + "</div></div>")

static func purseHTML():
	L_Screens.purse_reset()
	var h = ("<section class=\"win ps-w\" aria-labelledby=\"h-ps\"><h2 class=\"win-h\" id=\"h-ps\">The Purse</h2>" + J.s(L_UiPanels.brief("purse", "Every currency you hold, where it comes from and where it goes. Most can pay part of a price outside their home: look for a second price on the Forge, the Library, the Yard, the crypt, the garden, the Memorial and the black market.", "q-note")))
	var _f1 = func(C = null):
		var _t2 = (J.eq((C.get("k") if C is Dictionary else J.g(C, "k")), "gold") if J.t(J.eq((C.get("k") if C is Dictionary else J.g(C, "k")), "gold")) else J.eq((C.get("k") if C is Dictionary else J.g(C, "k")), "dust"))
		return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else L_GamePurse.PURSE_ON)
	h = (J.s(h) + (("<div class=\"items\">" + J.mc_join(J.mc_map(J.mc_filter(L_GamePurse.PURSE, _f1), J.fv(purseRowHTML)), "")) + "</div>"))
	if ((L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		h = J.add(h, L_UiPanels.psClothHTML())
		pass
	if (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)):
		var _f3 = func(k = null):
			return ((J.s(J.gi({"shards": "a shard", "tok": "a token", "ess": "an essence", "parts": "a part", "ore": "an ore", "salt": "a sack"}, k)) + " ") + J.s(J.gi(L_GamePurse.PURSE_VAL, k)))
		h = (J.s(h) + (("<p class=\"u-sub\">Rough values in gold, as the black market weighs them: " + J.mc_join(J.mc_map(["shards", "tok", "ess", "parts", "ore", "salt"], _f3), ", ")) + ".</p>"))
		pass
	return (J.s(h) + "</section>")

static func scarTip(s = null):
	var D_ = J.gi(L_GameScars.SCARS, (s.get("k") if s is Dictionary else J.g(s, "k")))
	return ((((((((J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name"))) + (" (Mark of Survival)" if J.t((s.get("rit") if s is Dictionary else J.g(s, "rit"))) else (" (deepened)" if J.t((s.get("deep") if s is Dictionary else J.g(s, "deep"))) else ""))) + ". From ") + J.s((D_.get("from") if D_ is Dictionary else J.g(D_, "from")))) + ". Bane: ") + J.s(L_GameScars.scarLine(s, "bane"))) + ". Boon: ") + J.s(L_GameScars.scarLine(s, "boon"))) + ".")

static func scarStripHTML():
	if not (L_GameScars.SCAR_ON is Array or L_GameScars.SCAR_ON is Dictionary or (L_GameScars.SCAR_ON and L_GameScars.SCAR_ON == L_GameScars.SCAR_ON)):
		return ""
		pass
	var L_ = L_GameScars.scarsL()
	var p = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scarP")
	if (not J.t((float(L_.size()) if L_ is Array else J.length_(L_))) and not (p is Array or p is Dictionary or (p and p == p))):
		return ""
		pass
	var _f1 = func(s = null):
		return (((((("<span class=\"chip scar" + (" rit" if J.t((s.get("rit") if s is Dictionary else J.g(s, "rit"))) else (" deep" if J.t((s.get("deep") if s is Dictionary else J.g(s, "deep"))) else ""))) + "\" title=\"") + J.s(scarTip(s))) + "\"><i aria-hidden=\"true\">&#10007;</i> ") + J.s(L_GameMarks.scarName(s))) + "</span>")
	return ((("<div class=\"chips scar-strip\">" + J.mc_join(J.mc_map(L_, _f1), "")) + ((((("<span class=\"chip bad\" title=\"" + J.s(scarTip(p))) + "\">A sixth scar waits: ") + J.s(J.g(J.gi(L_GameScars.SCARS, (p.get("k") if p is Dictionary else J.g(p, "k"))), "name"))) + "</span>") if (p is Array or p is Dictionary or (p and p == p)) else "")) + "</div>")

static func scarsHTML():
	if not (L_GameScars.SCAR_ON is Array or L_GameScars.SCAR_ON is Dictionary or (L_GameScars.SCAR_ON and L_GameScars.SCAR_ON == L_GameScars.SCAR_ON)):
		return ""
		pass
	var L_ = L_GameScars.scarsL()
	var p = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scarP")
	var town = J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")
	if (not J.t((float(L_.size()) if L_ is Array else J.length_(L_))) and not (p is Array or p is Dictionary or (p and p == p))):
		return ""
		pass
	var _f1 = func(s = null, i = null):
		var hw = L_GameScars.scarHealWhy(i)
		var dw = L_GameScars.scarDeepWhy(i)
		var rw = (L_GameScars.scarRitWhy(i) if J.t(J.g(J.gi(L_GameScars.SCARS, (s.get("k") if s is Dictionary else J.g(s, "k"))), "boss")) else null)
		return L_Screens.scar_wrap(s, i, (((((((((((((((("<div class=\"tt-row\"><div><h4>" + J.s(L_GameMarks.scarName(s))) + (" <span class=\"ok\">Avenged</span>" if J.t((s.get("av") if s is Dictionary else J.g(s, "av"))) else "")) + (" <span class=\"ok\">Mark of Survival</span>" if J.t((s.get("rit") if s is Dictionary else J.g(s, "rit"))) else (" <span class=\"dim\">deepened</span>" if J.t((s.get("deep") if s is Dictionary else J.g(s, "deep"))) else ""))) + "</h4><small>From ") + J.s(J.g(J.gi(L_GameScars.SCARS, (s.get("k") if s is Dictionary else J.g(s, "k"))), "from"))) + ", day ") + J.s((s.get("day") if s is Dictionary else J.g(s, "day")))) + ".</small>") + "<small class=\"bad\">Bane: ") + J.s(L_GameScars.scarLine(s, "bane"))) + "</small><small class=\"ok\">Boon: ") + J.s(L_GameScars.scarLine(s, "boon"))) + "</small></div><div class=\"btns\">") + ((((((("<button class=\"btn small warn\" data-a=\"scrp\" data-k=\"" + J.s(i)) + "\"") + (" disabled" if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle") else "")) + ">Replace with ") + J.s(J.g(J.gi(L_GameScars.SCARS, (p.get("k") if p is Dictionary else J.g(p, "k"))), "name"))) + "</button>") if (p is Array or p is Dictionary or (p and p == p)) else "")) + ((((((((((((((("<button class=\"btn small\" data-a=\"schl\" data-k=\"" + J.s(i)) + "\"") + (((" disabled title=\"" + J.s(hw)) + "\"") if (hw is Array or hw is Dictionary or (hw and hw == hw)) else "")) + ">Heal &middot; ") + J.s(L_GameScars.scarHealG())) + " gold</button>") + "<button class=\"btn small\" data-a=\"scdp\" data-k=\"") + J.s(i)) + "\"") + (((" disabled title=\"" + J.s(dw)) + "\"") if (dw is Array or dw is Dictionary or (dw and dw == dw)) else "")) + ">Deepen") + ("" if J.t(L_GameScars.scarFreeDeep()) else ((" &middot; " + J.s(L_GameScars.SCAR_TRO)) + " trophies"))) + "</button>") + ((((("<button class=\"btn small\" data-a=\"scrt\" data-k=\"" + J.s(i)) + "\"") + (((" disabled title=\"" + J.s(rw)) + "\"") if (rw is Array or rw is Dictionary or (rw and rw == rw)) else "")) + ">Ritualize &middot; a heart</button>") if (rw != null) else "")) if (town is Array or town is Dictionary or (town and town == town)) else "")) + "</div></div>"))   # R60: a scar card on the native Scars page
	var row = _f1
	return ((((((((((((((((((("<section class=\"win\" aria-labelledby=\"h-scars\"><h2 class=\"win-h\" id=\"h-scars\">Scars &middot; " + J.s((float(L_.size()) if L_ is Array else J.length_(L_)))) + "/") + J.s(L_GameScars.SCAR_MAX)) + "</h2>") + ((((((("<div class=\"tt-row\"><div><h4 class=\"bad\">The fall left a sixth scar: " + J.s(J.g(J.gi(L_GameScars.SCARS, (p.get("k") if p is Dictionary else J.g(p, "k"))), "name"))) + ".</h4><small class=\"bad\">Bane: ") + J.s(L_GameScars.scarLine(p, "bane"))) + "</small><small class=\"ok\">Boon: ") + J.s(L_GameScars.scarLine(p, "boon"))) + "</small><small>Replace one below, or let it fade.</small></div><div class=\"btns\"><button class=\"btn small\" data-a=\"scfd\">Let it fade</button></div></div>") if (p is Array or p is Dictionary or (p and p == p)) else "")) + "<div class=\"items\">") + J.mc_join(J.mc_map(L_, row), "")) + "</div>") + "<p class=\"dim\">") + J.s(L_GamePlayer.T_("deaths"))) + " deaths. Deepening opens at ") + J.s(L_GameScars.SCAR_M_DEEP)) + ", the ritual at ") + J.s(L_GameScars.SCAR_M_RIT)) + "; at ") + J.s(L_GameScars.SCAR_M_NAME)) + " death knows your name (+") + J.s(L_GameScars.SCAR_NAME_HP)) + "% max HP).</p></section>")

static func soPowTxt(n = null, slot = null, t = null):
	var P_ = L_GameSpirit.soPow(n, slot)
	if not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		return ""
		pass
	var K = L_GameSpirit.soK({"n": n, "t": t, "emp": 0.0})
	return ((((((J.s(J.gi(J.gi(L_GameData.STATL, (P_.get("st") if P_ is Dictionary else J.g(P_, "st"))), 0.0)) + " line (") + ((("x" + J.s((P_.get("v") if P_ is Dictionary else J.g(P_, "v")))) + " ") if J.gt((P_.get("v") if P_ is Dictionary else J.g(P_, "v")), 1.0) else "")) + "a rolled line of the item's set at ") + J.s(J.m_round((J.n(K) * 100.0)))) + "%)") if J.t((P_.get("st") if P_ is Dictionary else J.g(P_, "st"))) else J.mcall(P_, "d", [(J.n((P_.get("v") if P_ is Dictionary else J.g(P_, "v"))) * J.n(K))]))

static func soLineHTML(it = null):
	if (not J.t((it.get("so") if it is Dictionary else J.g(it, "so"))) or not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))):
		return ""
		pass
	var e = J.bor(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "emp"), 0.0)
	return (((((((((("<div class=\"i-so\"><span class=\"so-gem" + (" boss" if J.t(L_GameSpirit.spiritBoss(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "n"))) else "")) + "\" aria-hidden=\"true\"></span>Soul socket &middot; ") + J.s(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "n"))) + " (") + J.s(J.gi(L_GameData.RANKS, J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "t")))) + ")") + ((((" &middot; empowered " + J.s(e)) + "/") + J.s(L_GameSpirit.SO_EMP_MAX)) if (e is Array or e is Dictionary or (e and e == e)) else "")) + ": <b>") + J.s(L_GameSpirit.soDesc(it))) + "</b></div>")

static func soKitName(n = null):
	return ("Boss" if J.t(L_GameSpirit.spiritBoss(n)) else (J.g(J.gi(L_GameKits.KITS, J.gi(L_GameKits.KIT_OF, n)), "name") if J.t(J.gi(L_GameKits.KITS, J.gi(L_GameKits.KIT_OF, n))) else ""))

static var _RE0 = J.re("\\.$", "")
