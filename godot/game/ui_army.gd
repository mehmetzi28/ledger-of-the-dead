# Translated from src/ui-army.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiArmy
extends RefCounted

static func _top():
	pass

static func armyHTML(view = null):
	var canRel = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"))
	var mode = ("" if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle") else (("compact" if (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) > 1.0) else "") if J.eq((L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army")), "compact") else ("grid" if ((view is Array or view is Dictionary or (view and view == view)) and J.eq((L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army")), "grid")) else "")))
	var list = (J.fcall(view, [(L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))]) if (view is Array or view is Dictionary or (view and view == view)) else (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
	var body = ((armyList(list, canRel, "", mode) if J.t((float(list.size()) if list is Array else J.length_(list))) else "<p class=\"u-sub\">No minion matches the filter.</p>") if J.t(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))) else "<p class=\"lede\">No one answers you yet. Win a room, then raise what fell.</p>")
	var _f1 = func(k = null):
		return (((("<button class=\"linkbtn\" data-a=\"asort\" data-k=\"" + J.s(k)) + "\">") + J.s(J.gi(L_GamePhasesTown.ARMY_SORTS, k))) + "</button>")
	var _f2 = func(x = null):
		return (((((((("<button class=\"linkbtn" + (" on" if J.eq((L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army")), (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))) else "")) + "\" data-a=\"view\" data-k=\"army|") + J.s((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)))) + "\" aria-pressed=\"") + J.s(J.eq((L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army")), (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))))) + "\">") + J.s((x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0)))) + "</button>")
	return ((((((((("<section class=\"win\" aria-labelledby=\"h-army\"><h2 class=\"win-h\" id=\"h-army\">Army " + J.s(L_GameSkillsMarket.armyUsed())) + "/") + J.s(L_GamePlayer.slots())) + (((" &middot; " + J.s(L_GameSkillsMarket.raidN())) + " raiding") if J.t(L_GameSkillsMarket.raidN()) else "")) + J.s(L_UiScreens.slotsHTML())) + "</h2>") + ((((("<div class=\"bag-tools\">Order: " + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GamePhasesTown.ARMY_SORTS]), _f1), "")) + "<span class=\"a-dens\" role=\"group\" aria-label=\"Army view\">View: ") + J.mc_join(J.mc_map([["grid", "Portraits"], ["compact", "Compact"]], _f2), "")) + "</span></div>") if ((J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) > 1.0) and (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))) else "")) + J.s((((((("<div class=\"army-cols\"><div class=\"army-col\">" + J.s(body)) + J.s(gateWaitHTML())) + "</div>") + J.s(reserveHTML(view))) + "</div>") if (view is Array or view is Dictionary or (view and view == view)) else J.add(J.add(body, gateWaitHTML()), reserveHTML())))) + "</section>")

static func armyList(L_ = null, can = null, where = null, mode = null):
	var nat = L_Screens.army_place(L_, can, where, mode)   # R55: the native list's place
	if nat != null:
		return nat
	var _f1 = func(m = null):
		var _t2 = (J.eq((L_UiIcons.ui.get("mdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mdet")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) if J.t(J.eq((L_UiIcons.ui.get("mdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mdet")), (m.get("uid") if m is Dictionary else J.g(m, "uid")))) else J.eq((L_UiIcons.ui.get("rename") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rename")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))))
		return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else J.eq((L_UiIcons.ui.get("swap") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "swap")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))))
	var open = _f1
	var _f3 = func(m_1 = null):
		return ((J.s(mPortrait(m_1, J.fcall(open, [m_1]))) + ((("<div class=\"mp-card\">" + J.s(L_UiScreens.minionCard(m_1, can, where))) + "</div>") if J.t(J.fcall(open, [m_1])) else "")) if (mode is String and mode == "grid") else (L_UiScreens.minionRow(m_1, can, where) if ((mode is String and mode == "compact") and not J.t(J.fcall(open, [m_1]))) else L_UiScreens.minionCard(m_1, can, where)))
	return (((("<div class=\"army" + (" pgrid" if (mode is String and mode == "grid") else ((" " + J.s(mode)) if (mode is Array or mode is Dictionary or (mode and mode == mode)) else ""))) + "\">") + J.mc_join(J.mc_map(L_, _f3), "")) + "</div>")

static func mPortrait(m = null, on = null):
	var hp = J.m_max_v([0.0, (m.get("hp") if m is Dictionary else J.g(m, "hp"))])
	var st = ((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0)
	var low = (J.lt(hp, (J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.3)) if J.t(J.gt(hp, 0.0)) else J.gt(hp, 0.0))
	var _f1 = func(t = null):
		return [J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name"), L_UiPanels.traitTip(m, t), (" cmdr" if (t is String and t == "commander") else "")]
	var _f2 = func(k = null):
		return [J.g(J.gi(L_GameSkillsMarket.MARK, k), "name"), L_GameSkillsMarket.markDesc(m, k), " mk"]
	var tg = J.mc_concat(J.mc_map(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else []), _f1), J.mc_map(J.concat_all([J.to_array(J.new_obj("Set", [((m.get("marks") if m is Dictionary else J.g(m, "marks")) if J.t((m.get("marks") if m is Dictionary else J.g(m, "marks"))) else [])]))]), _f2))
	var _f3 = func(x = null):
		return (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))
	var lab = (((((((((((((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + ", ") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m)))) + ", Rank ") + J.s(J.gi(L_GameData.RANKS, (m.get("rankI") if m is Dictionary else J.g(m, "rankI"))))) + ", ") + J.s(J.g(J.gi(L_GameData.ROLES, (m.get("role") if m is Dictionary else J.g(m, "role"))), "label"))) + ", Lv ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + ", HP ") + J.s(hp)) + "/") + J.s((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))) + ((", " + J.mc_trim(J.gi(L_GameSkillsMarket.STAGES, st))) if (st is Array or st is Dictionary or (st and st == st)) else "")) + (", Armed" if J.t((m.get("armed") if m is Dictionary else J.g(m, "armed"))) else "")) + ((", " + J.mc_join(J.mc_map(tg, _f3), ", ")) if J.t((float(tg.size()) if tg is Array else J.length_(tg))) else ""))
	var pips = ""
	var i = 1.0
	var _first4 = true
	while true:
		if not _first4:
			i = J.n(i) + 1.0
			pass
		_first4 = false
		if not (J.le(i, L_GameSkillsMarket.STAGE_MAX)):
			break
		pips = (J.s(pips) + (("<i" + (" class=\"on\"" if J.le(i, st) else "")) + "></i>"))
		pass
	var _f5 = func(sl = null):
		var it = (J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl) if J.t((m.get("eq") if m is Dictionary else J.g(m, "eq"))) else (m.get("eq") if m is Dictionary else J.g(m, "eq")))
		return (("<i class=\"" + (("t" + J.s(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "tier"))) if ((it is Array or it is Dictionary or (it and it == it)) and J.t(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))))) else "empty")) + "\"></i>")
	var _f6 = func(x_1 = null):
		return (((((((("<span class=\"sg tg" + J.s((x_1[2] if x_1 is Array and x_1.size() > 2 else J.gi(x_1, 2.0)))) + "\" data-k=\"trait\" aria-label=\"") + J.s((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)))) + "\" data-h=\"") + J.s((x_1[1] if x_1 is Array and x_1.size() > 1 else J.gi(x_1, 1.0)))) + "\">") + J.s(J.gi((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)), 0.0))) + "</span>")
	return ((((((((((((((((((((((((("<div class=\"mport" + (" on" if (on is Array or on is Dictionary or (on and on == on)) else "")) + (" down" if J.le(hp, 0.0) else (" low" if (low is Array or low is Dictionary or (low and low == low)) else ""))) + (" elite" if J.t((m.get("elite") if m is Dictionary else J.g(m, "elite"))) else "")) + "\"><button class=\"mp-btn\" data-a=\"mdet\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\" aria-expanded=\"") + J.s(on)) + "\" aria-label=\"") + J.s(lab)) + "\">") + J.s(L_UiIcons.ico(((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name"))), (m.get("rankI") if m is Dictionary else J.g(m, "rankI")), m))) + "<span class=\"mp-lv num\" aria-hidden=\"true\">") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + "</span><span class=\"mp-st\" aria-hidden=\"true\">") + J.s(pips)) + "</span>") + "<span class=\"mp-hp\" aria-hidden=\"true\"><i style=\"width:") + J.s(L_UiIcons.pct(hp, (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))))) + "%\"></i></span>") + ((("<span class=\"sg mp-gear\" data-k=\"gear\" aria-label=\"Gear-bearer\" data-h=\"Carries a weapon, armor and a relic; open the card to change them\">" + J.mc_join(J.mc_map(L_GameData.GEAR_SLOTS, _f5), "")) + "</span>") if J.t((m.get("armed") if m is Dictionary else J.g(m, "armed"))) else "")) + "<span class=\"mp-nm\" aria-hidden=\"true\">") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "</span></button>") + ((("<span class=\"mp-tr\" aria-hidden=\"true\">" + J.mc_join(J.mc_map(tg, _f6), "")) + "</span>") if J.t((float(tg.size()) if tg is Array else J.length_(tg))) else "")) + "</div>")

static func reserveHTML(view = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(L_GamePhasesTown.reserveOpen())):
		return ""
		pass
	var R0 = ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])
	var R = (J.fcall(view, [R0]) if (view is Array or view is Dictionary or (view and view == view)) else R0)
	var mode = (("compact" if ((float(R0.size()) if R0 is Array else J.length_(R0)) > 1.0) else "") if J.eq((L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army")), "compact") else ("grid" if ((view is Array or view is Dictionary or (view and view == view)) and J.eq((L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army")), "grid")) else ""))
	var _f1 = func(k = null):
		return (((((("<button class=\"linkbtn\" data-a=\"rsort\" data-k=\"" + J.s(k)) + "\" aria-label=\"Order the Reserve: ") + J.s(J.gi(L_GamePhasesTown.ARMY_SORTS, k))) + "\">") + J.s(J.gi(L_GamePhasesTown.ARMY_SORTS, k))) + "</button>")
	return ((((((("<div class=\"reserve\" role=\"region\" aria-labelledby=\"h-res\"><h3 class=\"res-h\" id=\"h-res\">Reserve " + J.s((float(R0.size()) if R0 is Array else J.length_(R0)))) + "/") + J.s(L_GamePhasesTown.reserveMax())) + "</h3>") + ((("<div class=\"bag-tools\">Order: " + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GamePhasesTown.ARMY_SORTS]), _f1), "")) + "</div>") if ((float(R0.size()) if R0 is Array else J.length_(R0)) > 1.0) else "")) + J.s((armyList(R, true, "res", mode) if J.t((float(R.size()) if R is Array else J.length_(R))) else ("<p class=\"u-sub\">No minion matches the filter.</p>" if J.t((float(R0.size()) if R0 is Array else J.length_(R0))) else L_UiPanels.brief("res", "Places for minions you keep but do not take along. They do not fight, take damage or earn XP, and keep their gear. Moving one in or out is free, in town.", "u-sub"))))) + "</div>")

static func gateWaitHTML():
	var W = ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t((float(W.size()) if W is Array else J.length_(W)))):
		return ""
		pass
	var _f1 = func(m = null):
		var conf = J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), (m.get("uid") if m is Dictionary else J.g(m, "uid")))
		return (((((((((((((((((((((((((((((((((((((("<div class=\"mrow wait-row\">" + J.s(L_UiIcons.ico(((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name"))), (m.get("rankI") if m is Dictionary else J.g(m, "rankI")), m))) + "<span class=\"rk r") + J.s((m.get("rankI") if m is Dictionary else J.g(m, "rankI")))) + "\">") + J.s(J.gi(L_GameData.RANKS, (m.get("rankI") if m is Dictionary else J.g(m, "rankI"))))) + "</span><span class=\"mr-name\"><b>") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "</b> <span class=\"dim\">") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m)))) + "</span></span><span class=\"num mr-st\">Lv ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + " &middot; ") + J.s(L_UiIcons.sgl("atk", "ATK"))) + J.s((m.get("atk") if m is Dictionary else J.g(m, "atk")))) + "</span>") + "<span class=\"mr-acts\"><button class=\"btn small\" data-a=\"gatearmy\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\" aria-label=\"To army: ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "\"") + ("" if J.t(L_GamePhasesTown.armyRoom()) else " disabled title=\"Your army is full\"")) + ">Army</button>") + "<button class=\"btn small\" data-a=\"gateres\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\" aria-label=\"To reserve: ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "\"") + ("" if J.t(L_GamePhasesTown.reserveRoom()) else " disabled title=\"The Reserve is full\"")) + ">Reserve</button>") + "<button class=\"btn small warn\" data-a=\"release\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\" aria-label=\"") + ("Confirm release" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "Release")) + ": ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "\">") + ("Sure?" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "Release")) + "</button></span></div>")
	return (("<div class=\"note bad gate-wait\"><i>Waiting</i><span>Back from a raid, with no room in your army or the Reserve. Make room, or let one go.</span></div><div class=\"army\">" + J.mc_join(J.mc_map(W, _f1), "")) + "</div>")

static func armyTabHTML():
	return J.add(J.add(J.add(J.add(J.add(J.add(J.add(J.add(J.add(J.add(J.add(armySumHTML(), L_UiTown.pitHTML()), L_UiTown.cryptHTML()), charmsHTML()), markPickHTML()), specPickHTML()), bondsArmyHTML()), armyRaidHTML()), armyFilterHTML()), armyHTML(J.fv(L_UiScreens.armyView))), quickGearHTML()), evoHTML())

static func armySumHTML():
	var A_ = (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))
	var R = ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])
	var _f1 = func(L_ = null, f = null):
		var _f2 = func(a = null, m = null):
			return J.add(a, J.fcall(f, [m]))
		return J.mc_reduce(L_, _f2, 0.0)
	var sum = _f1
	var _f3 = func(r = null):
		var _f4 = func(m_1 = null):
			return J.eq((m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role")), r)
		return J.length_(J.mc_filter(A_, _f4))
	var n = _f3
	var _f5 = func(l = null, v = null, t = null):
		return (((((("<div class=\"as-st\"" + (((" title=\"" + J.s(t)) + "\"") if (t is Array or t is Dictionary or (t and t == t)) else "")) + "><span class=\"u-tag\">") + J.s(l)) + "</span><b class=\"num\">") + J.s(v)) + "</b></div>")
	var st = _f5
	var _f6 = func(m_2 = null):
		return (not J.eq((m_2.get("role") if m_2 is Dictionary else J.g(m_2, "role")), "mender"))
	var _f7 = func(m_3 = null):
		return (m_3.get("atk") if m_3 is Dictionary else J.g(m_3, "atk"))
	var _f8 = func(m_4 = null):
		return J.m_max_v([0.0, (m_4.get("hp") if m_4 is Dictionary else J.g(m_4, "hp"))])
	var _f9 = func(m_5 = null):
		return (m_5.get("maxHp") if m_5 is Dictionary else J.g(m_5, "maxHp"))
	var _f10 = func(r_1 = null):
		var c = J.fcall(n, [r_1])
		var on = J.eq((L_UiIcons.ui.get("afr") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "afr")), r_1)
		return (((((((((((((("<button class=\"as-role" + (" on" if (on is Array or on is Dictionary or (on and on == on)) else "")) + "\" data-a=\"afr\" data-k=\"") + J.s(r_1)) + "\" aria-pressed=\"") + J.s(on)) + "\" title=\"") + J.s(J.g(J.gi(L_GameData.ROLES, r_1), "text"))) + "\"><b>") + J.s(J.g(J.gi(L_GameData.ROLES, r_1), "label"))) + "</b><span class=\"num\">") + J.s(c)) + "</span><span class=\"as-bar\"><i style=\"width:") + J.s(L_UiIcons.pct(c, (float(A_.size()) if A_ is Array else J.length_(A_))))) + "%\"></i></span></button>")
	if L_Screens.native:   # R70: the army's numbers as plaques with signs, the roles as coloured tallies
		var sts := [{"g": "power", "l": L_Screens.tx("Power"), "v": J.m_round(J.fcall(sum, [A_, J.fv(L_GamePhasesTown.mPower)])), "tip": L_Screens.tx("Attack x2 plus a quarter of health, added up over the army")},
			{"g": "dmg", "l": L_Screens.tx("Damage per turn"), "v": J.fcall(sum, [J.mc_filter(A_, _f6), _f7]), "tip": L_Screens.tx("The ATK of every minion that strikes, added up. Menders heal instead. Crits, cleaves and armor are not counted")},
			{"g": "hp", "l": L_Screens.tx("Health"), "v": J.fcall(sum, [A_, _f8]), "max": J.fcall(sum, [A_, _f9]), "tip": ""}]
		if J.t(L_GamePhasesTown.reserveOpen()) and J.t((float(R.size()) if R is Array else J.length_(R))):
			sts.append({"g": "res", "l": L_Screens.tx("Reserve power"), "v": J.m_round(J.fcall(sum, [R, J.fv(L_GamePhasesTown.mPower)])), "tip": ""})
		var rls := []
		for r_2 in J.to_array(J.call_static("Object", "keys", [L_GameData.ROLES])):
			rls.append({"id": J.s(r_2), "label": L_Screens.tx(J.g(J.gi(L_GameData.ROLES, r_2), "label")), "n": int(J.n(J.fcall(n, [r_2]))), "all": (float(A_.size()) if A_ is Array else J.n(J.length_(A_))),
				"on": J.eq((L_UiIcons.ui.get("afr") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "afr")), r_2), "tip": L_Screens.tx(J.g(J.gi(L_GameData.ROLES, r_2), "text"))})
		return "<section class=\"win army-sum\" aria-labelledby=\"h-asum\"><h2 class=\"win-h\" id=\"h-asum\">Command</h2>" + L_Screens.command_place(sts, rls) + "</section>"
	return (((((((("<section class=\"win army-sum\" aria-labelledby=\"h-asum\"><h2 class=\"win-h\" id=\"h-asum\">Command</h2><div class=\"as-stats\">" + J.s(J.fcall(st, ["Power", J.mc_toLocaleString(J.m_round(J.fcall(sum, [A_, J.fv(L_GamePhasesTown.mPower)]))), "Attack x2 plus a quarter of health, added up over the army"]))) + J.s(J.fcall(st, ["Damage per turn", J.mc_toLocaleString(J.fcall(sum, [J.mc_filter(A_, _f6), _f7])), "The ATK of every minion that strikes, added up. Menders heal instead. Crits, cleaves and armor are not counted"]))) + J.s(J.fcall(st, ["Health", (((J.mc_toLocaleString(J.fcall(sum, [A_, _f8])) + "<span class=\"as-max\">/ ") + J.mc_toLocaleString(J.fcall(sum, [A_, _f9]))) + "</span>")]))) + J.s((J.fcall(st, ["Reserve power", J.mc_toLocaleString(J.m_round(J.fcall(sum, [R, J.fv(L_GamePhasesTown.mPower)])))]) if (J.t(L_GamePhasesTown.reserveOpen()) and J.t((float(R.size()) if R is Array else J.length_(R)))) else ""))) + "</div>") + "<div class=\"as-roles\" role=\"group\" aria-label=\"Roles\">") + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GameData.ROLES]), _f10), "")) + "</div></section>")

static func armyRaidHTML():
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return ""
		pass
	var out = L_GameSkillsMarket.raidOrders()
	var cmds = J.mc_some(L_GameSkillsMarket.raidPool(), J.fv(L_GameSkillsMarket.isCommander))
	if (not J.t((float(out.size()) if out is Array else J.length_(out))) and not (cmds is Array or cmds is Dictionary or (cmds and cmds == cmds))):
		return ""
		pass
	var _f1 = func(x = null):
		var u = L_GameSkillsMarket.orderSquad(x)
		if not J.t((float(u.size()) if u is Array else J.length_(u))):
			return ""
			pass
		var _f2 = func(m = null):
			return (m.get("nick") if m is Dictionary else J.g(m, "nick"))
		return (((((((((("<div class=\"raid-row\"><div><b>" + J.s(J.g((u[0] if u is Array and u.size() > 0 else J.gi(u, 0.0)), "nick"))) + "</b> leads ") + J.s((float(u.size()) if u is Array else J.length_(u)))) + " to the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (x.get("di") if x is Dictionary else J.g(x, "di"))), "name"))) + " tonight<div class=\"u-sub\">") + J.mc_join(J.mc_map(u, _f2), ", ")) + " &middot; ") + J.s(J.m_round((J.n(L_GameSkillsMarket.raidOdds(u, (x.get("di") if x is Dictionary else J.g(x, "di")))) * 100.0)))) + "% odds now</div></div></div>")
	return (((("<section class=\"win\" aria-labelledby=\"h-araid\"><h2 class=\"win-h\" id=\"h-araid\">Raid squads" + (((" &middot; " + J.s((float(out.size()) if out is Array else J.length_(out)))) + " tonight") if J.t((float(out.size()) if out is Array else J.length_(out))) else "")) + "</h2>") + (J.mc_join(J.mc_map(out, _f1), "") if J.t((float(out.size()) if out is Array else J.length_(out))) else "<p class=\"u-sub\">No raid is ordered for tonight.</p>")) + "<div class=\"btns\"><button class=\"btn small\" data-a=\"war\">War table</button></div></section>")

static func armyFilterHTML():
	if ((J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))) < 2.0):
		return ""
		pass
	var F = ((L_UiIcons.ui.get("afr") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "afr")) if J.t((L_UiIcons.ui.get("afr") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "afr"))) else "")
	var K = ((L_UiIcons.ui.get("asv") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "asv")) if J.t((L_UiIcons.ui.get("asv") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "asv"))) else "")
	var _f1 = func(r = null):
		return [r, J.g(J.gi(L_GameData.ROLES, r), "label")]
	var _f2 = func(x = null):
		return L_UiScreens.avBtn("afr", (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), (x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0)), J.eq(F, (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))))
	var _f3 = func(k = null):
		return L_UiScreens.avBtn("asv", k, J.gi(L_UiScreens.AV_SORTS, k), J.eq(K, k))
	return ((((("<div class=\"chips army-filter\" role=\"group\" aria-label=\"Filter the army\"><span class=\"u-tag\">Role</span>" + J.mc_join(J.mc_map(J.mc_concat([["", "All"]], J.mc_map(J.call_static("Object", "keys", [L_GameData.ROLES]), _f1)), _f2), "")) + J.s(L_UiScreens.avBtn("agb", "1", "Gear-bearers only", (not not J.t((L_UiIcons.ui.get("agb") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "agb"))))))) + "<span class=\"u-tag\">Sort</span>") + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_UiScreens.AV_SORTS]), _f3), "")) + "</div>")

static func gearDelta(m = null, it = null):
	var sl = J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot")
	var c = J.call_static("Object", "assign", [{}, m, {"eq": J.call_static("Object", "assign", [{"weapon": null, "armor": null, "relic": null}, (m.get("eq") if m is Dictionary else J.g(m, "eq")), {J.key(sl): it}])}])
	L_GamePlayer.syncMinion(c)
	return {"atk": (J.n((c.get("atk") if c is Dictionary else J.g(c, "atk"))) - J.n((m.get("atk") if m is Dictionary else J.g(m, "atk")))), "hp": (J.n((c.get("maxHp") if c is Dictionary else J.g(c, "maxHp"))) - J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))))}

static func quickGearHTML():
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return ""
		pass
	var _f1 = func(m = null):
		return (m.get("armed") if m is Dictionary else J.g(m, "armed"))
	var bearers = J.mc_filter(L_GameSkillsMarket.raidPool(), _f1)
	var _f2 = func(m_1 = null):
		return J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), J.n((L_UiIcons.ui.get("aqt") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "aqt"))))
	var _t4 = null
	if (((L_UiIcons.ui.get("aqt") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "aqt")) == null) or J.eq((L_UiIcons.ui.get("aqt") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "aqt")), "p")):
		_t4 = null
	else:
		var _f5 = func(m_2 = null):
			return J.eq((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")), J.n((L_UiIcons.ui.get("aqt") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "aqt"))))
		var _t6 = J.mc_find(bearers, _f5)
		_t4 = (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else null)
	var who = _t4
	var _f7 = func(m_3 = null):
		return L_UiScreens.avBtn("aqt", (m_3.get("uid") if m_3 is Dictionary else J.g(m_3, "uid")), (m_3.get("nick") if m_3 is Dictionary else J.g(m_3, "nick")), J.eq(who, m_3))
	var h = ((("<section class=\"win\" aria-labelledby=\"h-qg\"><h2 class=\"win-h\" id=\"h-qg\">Quick equip</h2><div class=\"chips\" role=\"group\" aria-label=\"Equip whom\">" + J.s(L_UiScreens.avBtn("aqt", "p", "You", (not (who is Array or who is Dictionary or (who and who == who)))))) + J.mc_join(J.mc_map(bearers, _f7), "")) + "</div>")
	if not J.t(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))):
		return (J.s(h) + "<p class=\"u-sub\">Your bag is empty.</p></section>")
		pass
	var _f8 = func(it = null, cmp = null, act_ = null):
		var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
		return (((((((((((((("<div class=\"qg-row t" + J.s((d.get("tier") if d is Dictionary else J.g(d, "tier")))) + "\">") + J.s(L_UiPanels.iico(d))) + "<div class=\"qg-b\"><span class=\"i-name\">") + J.s((d.get("name") if d is Dictionary else J.g(d, "name")))) + "</span> <span class=\"i-tag\">") + J.s(J.gi(L_GameData.TIERS, (d.get("tier") if d is Dictionary else J.g(d, "tier"))))) + " &middot; ") + J.s(J.gi(L_GameData.SLOTS, (d.get("slot") if d is Dictionary else J.g(d, "slot"))))) + "</span>") + J.s(cmp)) + "</div>") + J.s(act_)) + "</div>")
	var row = _f8
	var _f9 = func(v = null, l = null):
		return (((((("<span class=\"" + ("up" if J.gt(v, 0.0) else "down")) + "\"><span class=\"sv\">") + J.s(L_UiIcons.sgl(("hp" if (l is String and l == "HP") else "atk"), l))) + ("+" if J.gt(v, 0.0) else "&minus;")) + J.s(J.m_abs(v))) + "</span></span>")
	var sgn = _f9
	var rows = null
	if not (who is Array or who is Dictionary or (who and who == who)):
		var _f10 = func(it_1 = null):
			return J.fcall(row, [it_1, L_UiPanels.cmpHTML(it_1), (((("<button class=\"btn small primary\" data-a=\"equip\" data-k=\"" + J.s((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))) + "\">") + ("Swap" if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), J.g(J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id"))), "slot"))) else "Equip")) + "</button>")])
		rows = J.mc_map(J.mc_slice(L_UiHero.sortedBag(), 0.0, L_UiScreens.QG_N), _f10)
		pass
	else:
		var _f11 = func(it_2 = null):
			return {"it": it_2, "d": gearDelta(who, it_2)}
		var _f12 = func(a = null, b = null):
			return (((J.n(J.g((b.get("d") if b is Dictionary else J.g(b, "d")), "atk")) * 2.0) + J.div(J.n(J.g((b.get("d") if b is Dictionary else J.g(b, "d")), "hp")), 4.0)) - ((J.n(J.g((a.get("d") if a is Dictionary else J.g(a, "d")), "atk")) * 2.0) + J.div(J.n(J.g((a.get("d") if a is Dictionary else J.g(a, "d")), "hp")), 4.0)))
		var _f13 = func(x = null):
			var cur = (J.gi((who.get("eq") if who is Dictionary else J.g(who, "eq")), J.g(J.gi(L_GameData.ITEM, J.g((x.get("it") if x is Dictionary else J.g(x, "it")), "id")), "slot")) if J.t((who.get("eq") if who is Dictionary else J.g(who, "eq"))) else (who.get("eq") if who is Dictionary else J.g(who, "eq")))
			var ch = J.mc_join([(J.fcall(sgn, [J.g((x.get("d") if x is Dictionary else J.g(x, "d")), "atk"), "ATK"]) if J.t(J.g((x.get("d") if x is Dictionary else J.g(x, "d")), "atk")) else ""), (J.fcall(sgn, [J.g((x.get("d") if x is Dictionary else J.g(x, "d")), "hp"), "HP"]) if J.t(J.g((x.get("d") if x is Dictionary else J.g(x, "d")), "hp")) else "")], "")
			return J.fcall(row, [(x.get("it") if x is Dictionary else J.g(x, "it")), ((("<div class=\"cmp\">" + ((("vs " + J.s(J.g(J.gi(L_GameData.ITEM, (cur.get("id") if cur is Dictionary else J.g(cur, "id"))), "name"))) + ": ") if (cur is Array or cur is Dictionary or (cur and cur == cur)) else "Empty slot: ")) + J.s((ch if (ch is Array or ch is Dictionary or (ch and ch == ch)) else "<span>same stats</span>"))) + "</div>"), (((("<button class=\"btn small primary\" data-a=\"give\" data-k=\"" + J.s((who.get("uid") if who is Dictionary else J.g(who, "uid")))) + "|") + J.s(J.g((x.get("it") if x is Dictionary else J.g(x, "it")), "u"))) + "\">Give</button>")])
		rows = J.mc_map(J.mc_slice(J.mc_sort(J.mc_map((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f11), _f12), 0.0, L_UiScreens.QG_N), _f13)
		pass
	return (((((((J.s(h) + "<div class=\"qg-list\">") + J.mc_join(rows, "")) + "</div><p class=\"u-sub\">The best ") + J.s(J.m_min_v([L_UiScreens.QG_N, J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))]))) + " of ") + J.s(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))))) + " in your bag. The Gear page holds them all.</p></section>")

static func markPickHTML():
	var _f1 = func(m = null):
		return L_GameSkillsMarket.markPend(m)
	var L_ = J.mc_filter(L_GameSkillsMarket.raidPool(), _f1)
	if (not J.t((float(L_.size()) if L_ is Array else J.length_(L_))) or J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		return ""
		pass
	var _f2 = func(m_1 = null):
		var c = ((m_1.get("marks") if m_1 is Dictionary else J.g(m_1, "marks")) if J.t((m_1.get("marks") if m_1 is Dictionary else J.g(m_1, "marks"))) else [])
		var _f3 = func(k = null):
			var emp = J.mc_includes(c, k)
			var x = (J.n(J.g(J.gi(L_GameSkillsMarket.MARK, k), "v")) * (2.0 if (emp is Array or emp is Dictionary or (emp and emp == emp)) else 1.0))
			return (((((((("<button class=\"btn small\" data-a=\"mark\" data-k=\"" + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))) + "|") + J.s(k)) + "\" title=\"") + J.s(J.mcall(J.gi(L_GameSkillsMarket.MARK, k), "desc", [x]))) + "\">") + J.s((("Empower " + J.s(J.g(J.gi(L_GameSkillsMarket.MARK, k), "name"))) if (emp is Array or emp is Dictionary or (emp and emp == emp)) else (("Take " + J.s(J.g(J.gi(L_GameSkillsMarket.MARK, k), "name"))) if J.t((float(c.size()) if c is Array else J.length_(c))) else J.g(J.gi(L_GameSkillsMarket.MARK, k), "name"))))) + "</button>")
		return (((((("<div class=\"mark-row\"><span class=\"mr-name\"><b>" + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + "</b> <span class=\"dim\">") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m_1)))) + "</span></span><div class=\"chips\">") + J.mc_join(J.mc_map(L_GameSkillsMarket.markOpts(m_1), _f3), "")) + "</div></div>")
	return (((("<section class=\"win\" aria-labelledby=\"h-mark\"><h2 class=\"win-h\" id=\"h-mark\">Marks</h2><div class=\"evo-list\">" + J.mc_join(J.mc_map(L_, _f2), "")) + "</div>") + J.s(L_UiPanels.brief("marks", "At Elder a minion takes one of two marks; at Eternal it empowers that mark (its numbers doubled) or takes the other.", "u-sub"))) + "</section>")

static func evoHTML():
	var _f1 = func(m = null):
		return (L_GameSkillsMarket.evoNext(m) != null)
	var _f2 = func(a = null, b = null):
		return ((J.n(L_GameSkillsMarket.evoNext(a)) - J.n((a.get("lvl") if a is Dictionary else J.g(a, "lvl")))) - (J.n(L_GameSkillsMarket.evoNext(b)) - J.n((b.get("lvl") if b is Dictionary else J.g(b, "lvl")))))
	var L_ = J.mc_sort(J.mc_filter(L_GameSkillsMarket.raidPool(), _f1), _f2)
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return ""
		pass
	var _f3 = func(m_1 = null):
		var st = ((m_1.get("stage") if m_1 is Dictionary else J.g(m_1, "stage")) if J.t((m_1.get("stage") if m_1 is Dictionary else J.g(m_1, "stage"))) else 0.0)
		var from = J.add((m_1.get("lvl0") if m_1 is Dictionary else J.g(m_1, "lvl0")), J.gi(L_GameSkillsMarket.EVOLVE_AT, st))
		var to = L_GameSkillsMarket.evoNext(m_1)
		return ((((((((((((((((((("<div class=\"evo-row\"><span class=\"mr-name\"><b>" + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + "</b> <span class=\"dim\">") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m_1)))) + "</span></span><span class=\"u-tag\">") + J.mc_trim(J.gi(L_GameSkillsMarket.STAGES, J.add(st, 1.0)))) + " at Lv ") + J.s(to)) + "</span>") + "<span class=\"as-bar\" role=\"img\" aria-label=\"Lv ") + J.s((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")))) + " of ") + J.s(to)) + "\"><i style=\"width:") + J.s(L_UiIcons.pct((J.n((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl"))) - J.n(from)), (J.n(to) - J.n(from))))) + "%\"></i></span><span class=\"num\">Lv ") + J.s((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")))) + "/") + J.s(to)) + "</span></div>")
	return (("<section class=\"win\" aria-labelledby=\"h-evo\"><h2 class=\"win-h\" id=\"h-evo\">Evolution</h2><div class=\"evo-list\">" + J.mc_join(J.mc_map(L_, _f3), "")) + "</div></section>")

static func charmsHTML():
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return ""
		pass
	var P_ = ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else [])
	var _f1 = func(m = null):
		return (m.get("charm") if m is Dictionary else J.g(m, "charm"))
	var worn = J.length_(J.mc_filter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f1))
	var _f2 = func(n = null):
		var _t4 = L_GameArmy.charmKnown(n)
		var _t5 = _t4
		if not (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)):
			var _t6 = J.gi(((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {}), L_GameArmy.charmKey(n))
			_t5 = J.gt((_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else 0.0), 0.0)
		return _t5
	var _f7 = func(a = null, b = null):
		var _t8 = ((1.0 if J.t(L_GameArmy.craftWhy(a)) else 0.0) - (1.0 if J.t(L_GameArmy.craftWhy(b)) else 0.0))
		return (_t8 if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else (J.n(L_GameArmy.charmTier(a)) - J.n(L_GameArmy.charmTier(b))))
	var kinds = J.mc_sort(J.mc_filter(L_GameArmy.charmKinds(), _f2), _f7)
	var h = ((((("<section class=\"win\" aria-labelledby=\"h-charm\"><h2 class=\"win-h\" id=\"h-charm\">Charms &middot; " + J.s((float(P_.size()) if P_ is Array else J.length_(P_)))) + " in the pouch, ") + J.s(worn)) + " worn</h2>") + J.s(L_UiPanels.brief("charms", (("A charm is made from " + J.s(L_GameArmy.CHARM_TROPHIES)) + " trophies of one kind you know and some gold. It carries that kind's kit as an echo, like an Undone body, on any minion you give it to. One charm a minion; move them freely in town. A charm of a Ledgered kind is half again as strong."), "q-note")))
	if J.t((float(P_.size()) if P_ is Array else J.length_(P_))):
		var _f9 = func(c = null):
			return (((((("<span class=\"kit\" title=\"" + J.s(L_GameKits.echoTxt((c.get("k") if c is Dictionary else J.g(c, "k"))))) + "\">") + J.s(L_GameArmy.charmName(c))) + "</span> <span class=\"dim\">(") + J.s(L_GamePhasesTown.cleanText((c.get("src") if c is Dictionary else J.g(c, "src"))))) + ")</span>")
		h = (J.s(h) + (("<p class=\"u-sub\">" + J.mc_join(J.mc_map(P_, _f9), ", ")) + "</p>"))
		pass
	if not J.t((float(kinds.size()) if kinds is Array else J.length_(kinds))):
		return (J.s(h) + "<p class=\"q-note\">Know a kind in the bestiary (and keep its trophies) to make its charm.</p></section>")
		pass
	var _f10 = func(n_1 = null):
		var w = L_GameArmy.craftWhy(n_1)
		var k = J.gi(L_GameKits.KIT_OF, n_1)
		var _t12 = (((("<div class=\"mrow\"><span class=\"mr-name\"><b>" + J.s(J.g(J.gi(L_GameKits.KITS, k), "name"))) + " charm</b> <span class=\"dim\">") + J.s(n_1)) + " &middot; ")
		var _t13 = J.gi(((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {}), L_GameArmy.charmKey(n_1))
		return (((((((((((((((_t12 + J.s((_t13 if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else 0.0))) + "/") + J.s(L_GameArmy.CHARM_TROPHIES)) + " trophies</span></span><span class=\"u-sub\">") + J.s(L_GameKits.echoTxt(k))) + "</span>") + "<span class=\"mr-acts\"><button class=\"btn small\" data-a=\"craftc\" data-k=\"") + J.s(n_1)) + "\"") + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">Make &middot; ") + J.s(L_GameArmy.charmCost(n_1))) + " gold</button>") + J.s(L_UiPanels.psCharmBtn(n_1))) + "</span></div>")
	var shown = J.mc_slice(kinds, 0.0, (999.0 if J.t((L_UiIcons.ui.get("chAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "chAll"))) else 8.0))
	var nat = L_Screens.charms_place(shown)   # R55: the native list's place
	h = (J.s(h) + (J.s(nat) if nat != null else (("<div class=\"ch-list\">" + J.mc_join(J.mc_map(shown, _f10), "")) + "</div>")))
	if ((float(kinds.size()) if kinds is Array else J.length_(kinds)) > 8.0):
		h = (J.s(h) + (("<div class=\"btns\"><button class=\"linkbtn\" data-a=\"chall\">" + ("Show fewer" if J.t((L_UiIcons.ui.get("chAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "chAll"))) else ("Show all " + J.s((float(kinds.size()) if kinds is Array else J.length_(kinds)))))) + "</button></div>"))
		pass
	return (J.s(h) + "</section>")

static func specPickHTML():
	var _f1 = func(m = null):
		return L_GameArmy.mspecPend(m)
	var L_ = J.mc_filter(L_GameSkillsMarket.raidPool(), _f1)
	if (not J.t((float(L_.size()) if L_ is Array else J.length_(L_))) or J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		return ""
		pass
	var _f2 = func(m_1 = null):
		var _f3 = func(k = null):
			return (((((((("<button class=\"btn small\" data-a=\"mspec\" data-k=\"" + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))) + "|") + J.s(k)) + "\" title=\"") + J.s(J.g(J.gi(L_GameArmy.SPECS, k), "desc"))) + "\">") + J.s(J.g(J.gi(L_GameArmy.SPECS, k), "name"))) + "</button>")
		return (((((("<div class=\"mark-row\"><span class=\"mr-name\"><b>" + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + "</b> <span class=\"dim\">") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m_1)))) + "</span></span><div class=\"chips\">") + J.mc_join(J.mc_map(L_GameArmy.roleSpecs((m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role"))), _f3), "")) + "</div></div>")
	return (((("<section class=\"win\" aria-labelledby=\"h-spec\"><h2 class=\"win-h\" id=\"h-spec\">Specializations</h2>" + J.s(L_UiPanels.brief("mspec", "At Elder each minion picks one of two specializations for its role. The choice is final.", "q-note"))) + "<div class=\"evo-list\">") + J.mc_join(J.mc_map(L_, _f2), "")) + "</div></section>")

static func fleshPitHTML():
	var h = "<section class=\"win\" aria-labelledby=\"h-fuse\"><h2 class=\"win-h\" id=\"h-fuse\">The Flesh Pit</h2><h3 class=\"win-title\">Fuse two minions</h3>"
	if (J.t((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))) and J.t(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "mk"))):
		h = (J.s(h) + (((("<div class=\"note " + J.s((J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c") if J.t(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c")) else ""))) + "\"><i>Flesh Pit</i><span>") + J.s(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))) + "</span></div>"))
		pass
	h = (J.s(h) + ("" + J.s(L_UiPanels.brief("pit", (((((("Two minions of the same role become one. The stronger survives, gains " + J.s(L_GamePhasesTown.FUSE_LV)) + " level (never past your level + 2), keeps the higher evolution and takes the other's traits, up to ") + J.s(L_GamePhasesTown.FUSE_TRAITS)) + ". A minion can take part in at most ") + J.s(L_GamePhasesTown.FUSE_MAX)) + " fusions. The other's gear returns to your bag."), "q-note"))))
	var all = J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))
	var _f1 = func(m = null):
		return J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), (L_UiIcons.ui.get("fuse") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "fuse")))
	var a = (J.mc_find(all, _f1) if J.t(((L_UiIcons.ui.get("fuse") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "fuse")) != null)) else ((L_UiIcons.ui.get("fuse") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "fuse")) != null))
	if ((float(all.size()) if all is Array else J.length_(all)) < 2.0):
		h = (J.s(h) + "<p class=\"lede\">You need at least two minions.</p>")
		pass
	else:
		if not (a is Array or a is Dictionary or (a and a == a)):
			var _f2 = func(m_1 = null):
				var _f3 = func(x = null):
					return L_GamePhasesTown.canFuse(m_1, x)
				var pals = J.length_(J.mc_filter(all, _f3))
				var _f4 = func(t = null):
					return J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name")
				return ((((((((((((((((("<div class=\"tt-row trow\">" + J.s(L_UiIcons.ico(((m_1.get("kind") if m_1 is Dictionary else J.g(m_1, "kind")) if J.t((m_1.get("kind") if m_1 is Dictionary else J.g(m_1, "kind"))) else (m_1.get("name") if m_1 is Dictionary else J.g(m_1, "name"))), (m_1.get("rankI") if m_1 is Dictionary else J.g(m_1, "rankI")), m_1))) + "<div><h4>") + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + " <span class=\"dim\" style=\"font-size:13px\">") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m_1)))) + "</span></h4><div class=\"u-sub\">") + J.s(J.g(J.gi(L_GameData.ROLES, (m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role"))), "label"))) + " &middot; Lv ") + J.s((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")))) + " &middot; ") + J.mc_join(J.mc_map(((m_1.get("traits") if m_1 is Dictionary else J.g(m_1, "traits")) if J.t((m_1.get("traits") if m_1 is Dictionary else J.g(m_1, "traits"))) else []), _f4), ", ")) + "</div></div>") + "<button class=\"btn small\" data-a=\"fusepick\" data-k=\"") + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))) + "\"") + ("" if (pals is Array or pals is Dictionary or (pals and pals == pals)) else ((" disabled title=\"No other " + J.mc_toLowerCase(J.g(J.gi(L_GameData.ROLES, (m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role"))), "label"))) + " to fuse with\""))) + ">Choose</button></div>")
			h = (J.s(h) + (("<div class=\"items\">" + J.mc_join(J.mc_map(all, _f2), "")) + "</div>"))
			pass
		else:
			var _f5 = func(x_1 = null):
				return L_GamePhasesTown.canFuse(a, x_1)
			var _f6 = func(m_2 = null):
				var c = L_GamePhasesTown.fuseCost(a, m_2)
				var conf = J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("fu" + J.s((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")))))
				var _f7 = func(t_1 = null):
					return J.g(J.gi(L_GameSkillsMarket.TRAITS, t_1), "name")
				return ((((((((((((((((((((("<div class=\"tt-row trow\">" + J.s(L_UiIcons.ico(((m_2.get("kind") if m_2 is Dictionary else J.g(m_2, "kind")) if J.t((m_2.get("kind") if m_2 is Dictionary else J.g(m_2, "kind"))) else (m_2.get("name") if m_2 is Dictionary else J.g(m_2, "name"))), (m_2.get("rankI") if m_2 is Dictionary else J.g(m_2, "rankI")), m_2))) + "<div><h4>") + J.s((m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick")))) + " <span class=\"dim\" style=\"font-size:13px\">") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m_2)))) + "</span></h4><div class=\"u-sub\">Lv ") + J.s((m_2.get("lvl") if m_2 is Dictionary else J.g(m_2, "lvl")))) + " &middot; ") + J.mc_join(J.mc_map(((m_2.get("traits") if m_2 is Dictionary else J.g(m_2, "traits")) if J.t((m_2.get("traits") if m_2 is Dictionary else J.g(m_2, "traits"))) else []), _f7), ", ")) + "</div>") + J.s(fusePrev(a, m_2))) + "</div>") + "<button class=\"btn small ") + ("warn" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "primary")) + "\" data-a=\"fuse\" data-k=\"") + J.s((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")))) + "\"") + (" disabled" if J.lt(J.g(L_GameData.S, "gold"), c) else "")) + ">") + ("Confirm: one is consumed" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else ("Fuse &middot; " + J.s(L_UiPanels.gold(c))))) + "</button></div>")
			h = (J.s(h) + (((((((((("<p class=\"q-note\">Fusing <b>" + J.s((a.get("nick") if a is Dictionary else J.g(a, "nick")))) + "</b> (") + J.s(J.g(J.gi(L_GameData.ROLES, (a.get("role") if a is Dictionary else J.g(a, "role"))), "label"))) + ", Lv ") + J.s((a.get("lvl") if a is Dictionary else J.g(a, "lvl")))) + ") with: <button class=\"linkbtn\" data-a=\"fusepick\" data-k=\"") + J.s((a.get("uid") if a is Dictionary else J.g(a, "uid")))) + "\">change</button></p><div class=\"items\">") + J.mc_join(J.mc_map(J.mc_filter(all, _f5), _f6), "")) + "</div>"))
			pass
	return (J.s(h) + "</section>")

static func fusePrev(a = null, b = null):
	var _d1 = L_GamePhasesTown.fuseOrder(a, b)
	var k = (_d1[0] if _d1 is Array and _d1.size() > 0 else J.gi(_d1, 0.0))
	var x = (_d1[1] if _d1 is Array and _d1.size() > 1 else J.gi(_d1, 1.0))
	var f = L_GamePhasesTown.fuseTraits(k, x)
	var _f2 = func(c = null):
		return (not J.t(L_GamePhasesTown.compoundFound(c)))
	var hid = J.mc_some((f.get("made") if f is Dictionary else J.g(f, "made")), _f2)
	var _f3 = func(t = null):
		return ("???" if (J.t(J.gi(L_GameSkillsMarket.COMPOUND, t)) and not J.t(L_GamePhasesTown.compoundFound(t))) else J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name"))
	var _f5 = func(t_1 = null):
		return ("???" if (J.t(J.gi(L_GameSkillsMarket.COMPOUND, t_1)) and not J.t(L_GamePhasesTown.compoundFound(t_1))) else J.g(J.gi(L_GameSkillsMarket.TRAITS, t_1), "name"))
	var _t6 = J.mc_join(J.mc_map((f.get("tr") if f is Dictionary else J.g(f, "tr")), _f5), ", ")
	return ((("<div class=\"u-sub fu-prev\">Becomes: " + (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else "no traits")) + (" &middot; <b>Something new will form</b>" if (hid is Array or hid is Dictionary or (hid and hid == hid)) else "")) + "</div>")

static func bondTags(m = null):
	var t = []
	if J.t((m.get("bond") if m is Dictionary else J.g(m, "bond"))):
		J.mc_push(t, ("Bonded: " + J.s(L_GameFaithStory.bondName(m))))
		pass
	if J.t(L_GameFaithStory.moodOn(m)):
		J.mc_push(t, (("Vengeful: " + J.s(J.g((m.get("mood") if m is Dictionary else J.g(m, "mood")), "n"))) if J.eq(J.g((m.get("mood") if m is Dictionary else J.g(m, "mood")), "k"), "v") else ("Grieving: " + J.s(J.g((m.get("mood") if m is Dictionary else J.g(m, "mood")), "n")))))
		pass
	return t

static func bondChips(m = null):
	var h = ""
	if J.t((m.get("bond") if m is Dictionary else J.g(m, "bond"))):
		h = (J.s(h) + (((("<span class=\"trait bond\" title=\"+" + J.s(bondPct(L_GameFaithStory.BOND_ATK))) + " attack while the bond holds\">Bonded: ") + J.s(L_GamePhasesTown.cleanText(L_GameFaithStory.bondName(m)))) + "</span>"))
		pass
	if J.t(L_GameFaithStory.moodOn(m)):
		h = (J.s(h) + ((((("<span class=\"trait mood-v\" title=\"+" + J.s(bondPct(L_GameFaithStory.BOND_VENGE))) + " attack until dawn\">Vengeful: ") + J.s(L_GamePhasesTown.cleanText(J.g((m.get("mood") if m is Dictionary else J.g(m, "mood")), "n")))) + "</span>") if J.eq(J.g((m.get("mood") if m is Dictionary else J.g(m, "mood")), "k"), "v") else (((("<span class=\"trait mood-g\" title=\"" + J.s(bondPct(L_GameFaithStory.BOND_GRIEF))) + " less attack for a day\">Grieving: ") + J.s(L_GamePhasesTown.cleanText(J.g((m.get("mood") if m is Dictionary else J.g(m, "mood")), "n")))) + "</span>")))
		pass
	return h

static func bondsArmyHTML():
	var P_ = L_GameFaithStory.bondPairs()
	var N = J.mc_slice(L_GameFaithStory.bondNear(), 0.0, 3.0)
	if (not J.t((float(P_.size()) if P_ is Array else J.length_(P_))) and not J.t((float(N.size()) if N is Array else J.length_(N)))):
		return ""
		pass
	var _f1 = func(_p0 = null):
		var a = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var b = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return (((((("<div class=\"tt-row\"><div><h4>" + J.s(L_GamePhasesTown.cleanText((a.get("nick") if a is Dictionary else J.g(a, "nick"))))) + " &amp; ") + J.s(L_GamePhasesTown.cleanText((b.get("nick") if b is Dictionary else J.g(b, "nick"))))) + "</h4><div class=\"u-sub\">Bonded &middot; +") + J.s(bondPct(L_GameFaithStory.BOND_ATK))) + " attack each</div></div></div>")
	var _f2 = func(x = null):
		return (((((((J.s(L_GamePhasesTown.cleanText(J.g((x.get("a") if x is Dictionary else J.g(x, "a")), "nick"))) + " &amp; ") + J.s(L_GamePhasesTown.cleanText(J.g((x.get("b") if x is Dictionary else J.g(x, "b")), "nick")))) + ": ") + J.s((x.get("n") if x is Dictionary else J.g(x, "n")))) + "/") + J.s(L_GameFaithStory.BOND_ROOMS)) + " rooms together")
	return ((("<section class=\"win bonds-w\" aria-labelledby=\"h-bonds\"><h2 class=\"win-h\" id=\"h-bonds\">Bonds</h2>" + ((("<div class=\"items\">" + J.mc_join(J.mc_map(P_, _f1), "")) + "</div>") if J.t((float(P_.size()) if P_ is Array else J.length_(P_))) else "")) + ((("<p class=\"u-sub\">" + J.mc_join(J.mc_map(N, _f2), " &middot; ")) + "</p>") if J.t((float(N.size()) if N is Array else J.length_(N))) else "")) + "</section>")

static func gardenHTML():
	if not J.t(L_GameGarden.gardenOpen()):
		return ""
		pass
	var L_ = L_GameGarden.gardenL()
	var sel = (L_UiIcons.ui.get("gsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gsel"))
	var h = (((("<p class=\"group-h\">The grave garden " + J.s((float(L_.size()) if L_ is Array else J.length_(L_)))) + "/") + J.s(L_GameGarden.gardenPlots())) + "</p>")
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return (J.s(h) + "<p class=\"u-sub\">Plant a kept body to let it grow: a level a day from the third day, a stage higher from the fifth, rotten from the eighth.</p>")
		pass
	var _f1 = func(p = null, i = null):
		var G_ = L_GameGarden.gGrowth(p)
		var f = ((p.get("f") if p is Dictionary else J.g(p, "f")) if J.t((p.get("f") if p is Dictionary else J.g(p, "f"))) else {})
		var w = J.m_min_v([100.0, J.m_round((J.div(J.n((G_.get("d") if G_ is Dictionary else J.g(G_, "d"))), J.n(L_GameGarden.gRotAt(p))) * 100.0))])
		var what = ("Over-ripe: it will rise Rotten" if J.t((G_.get("rot") if G_ is Dictionary else J.g(G_, "rot"))) else ((("Rises " + J.mc_trim(J.gi(L_GameSkillsMarket.STAGES, (G_.get("st") if G_ is Dictionary else J.g(G_, "st"))))) + (((((", " + J.s((G_.get("lv") if G_ is Dictionary else J.g(G_, "lv")))) + " level") + ("s" if J.gt((G_.get("lv") if G_ is Dictionary else J.g(G_, "lv")), 1.0) else "")) + " higher") if J.t((G_.get("lv") if G_ is Dictionary else J.g(G_, "lv"))) else "")) if J.t((G_.get("st") if G_ is Dictionary else J.g(G_, "st"))) else ((((("Rises " + J.s((G_.get("lv") if G_ is Dictionary else J.g(G_, "lv")))) + " level") + ("s" if J.gt((G_.get("lv") if G_ is Dictionary else J.g(G_, "lv")), 1.0) else "")) + " higher") if J.t((G_.get("lv") if G_ is Dictionary else J.g(G_, "lv"))) else "Rises as it was")))
		var _f2 = func(_p0 = null):
			var k = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			return ((((f.get("ess") if f is Dictionary else J.g(f, "ess")) if J.t((f.get("ess") if f is Dictionary else J.g(f, "ess"))) else J.gt(L_GamePurse.psEss(), 0.0)) if (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON)) else L_GameSpirit.SPIRIT_ON) if (k is String and k == "ess") else (J.gt(L_GamePurse.psSalt(), 0.0) if (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON)) else L_GameVillages.VIL_ON))
		var ferts = J.mc_concat([["meal", "Bone Meal", (J.s(L_GameGarden.GARDEN_MEAL) + " dust: a level")], ["salt", "Grave Salt", ("a salt: a day before it rots" + (((((" (" + J.s((f.get("salt") if f is Dictionary else J.g(f, "salt")))) + "/") + J.s(L_GameGarden.GARDEN_SALT_MAX)) + ")") if J.t((f.get("salt") if f is Dictionary else J.g(f, "salt"))) else ""))], ["blood", "Blood Soil", (J.s(L_GameGarden.GARDEN_BLOOD) + " mender trophies: it rises Warded")], ["moon", "Moonlit Water", "only on a Pale Tide: a stage more"]], (J.mc_filter([["ess", "Essence", (J.s(L_GamePurse.PS_FERT) + " Soul Essence: it ripens a day sooner")], ["gsalt", "Grain-salt", "a sack of grain-salt: as Grave Salt"]], _f2) if (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) else []))
		var _f3 = func(_p0 = null):
			var k_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var n = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var d = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			return ((((((((((("<button class=\"btn small\" data-a=\"fert\" data-k=\"" + J.s(i)) + "|") + J.s(k_1)) + "\"") + ("" if J.t(L_GameGarden.fertCan(p, k_1)) else " disabled")) + " title=\"") + J.s(d)) + "\">") + J.s(n)) + (" &#10003;" if J.t((J.ge((f.get("salt") if f is Dictionary else J.g(f, "salt")), L_GameGarden.GARDEN_SALT_MAX) if (k_1 is String and k_1 == "salt") else J.gi(f, k_1))) else "")) + "</button>")
		var _f4 = func(k_2 = null):
			return (((((((((((("<button class=\"btn small\" data-a=\"graft\" data-k=\"" + J.s(i)) + "|") + J.s(k_2)) + "\" title=\"") + J.s(J.g(J.gi(L_GameKits.KITS, J.gi(L_GameKits.KIT_OF, k_2)), "name"))) + ": ") + J.s(J.g(J.gi(L_GameKits.KITS, J.gi(L_GameKits.KIT_OF, k_2)), "rule"))) + "\">") + J.s(k_2)) + " &middot; ") + J.s(J.g(J.gi(L_GameKits.KITS, J.gi(L_GameKits.KIT_OF, k_2)), "name"))) + "</button>")
		var head_ = J.s(J.g((p.get("c") if p is Dictionary else J.g(p, "c")), "name")) + " &middot; Lv " + J.s(J.g((p.get("c") if p is Dictionary else J.g(p, "c")), "lvl")) + " &middot; day " + J.s((G_.get("d") if G_ is Dictionary else J.g(G_, "d"))) + ((" &middot; grafted: " + J.s((p.get("g") if p is Dictionary else J.g(p, "g")))) if J.t((p.get("g") if p is Dictionary else J.g(p, "g"))) else "")
		var sub_ = J.s(what) + " &middot; +" + J.s((G_.get("ch") if G_ is Dictionary else J.g(G_, "ch"))) + "% to raise"
		return L_Screens.gdn_wrap(p, i, G_, head_, sub_, (((((((((((((((((((((((((("<div class=\"b-row gdn\"><span>" + J.s(J.g((p.get("c") if p is Dictionary else J.g(p, "c")), "name"))) + " &middot; Lv ") + J.s(J.g((p.get("c") if p is Dictionary else J.g(p, "c")), "lvl"))) + " &middot; day ") + J.s((G_.get("d") if G_ is Dictionary else J.g(G_, "d")))) + ((" &middot; grafted: " + J.s((p.get("g") if p is Dictionary else J.g(p, "g")))) if J.t((p.get("g") if p is Dictionary else J.g(p, "g"))) else "")) + "</span><button class=\"btn small primary\" data-a=\"gdnraise\" data-k=\"") + J.s(i)) + "\">Raise &middot; ") + J.s(gardenChance(i))) + "%</button>") + "<span class=\"u-sub\">") + J.s(what)) + " &middot; +") + J.s((G_.get("ch") if G_ is Dictionary else J.g(G_, "ch")))) + "% to raise</span><div class=\"bar gdn-bar\"><i class=\"fill") + (" bad" if J.t((G_.get("rot") if G_ is Dictionary else J.g(G_, "rot"))) else "")) + "\" style=\"width:") + J.s(w)) + "%\"></i></div>") + "<div class=\"btns\">") + J.mc_join(J.mc_map(ferts, _f3), "")) + ("" if J.t((p.get("g") if p is Dictionary else J.g(p, "g"))) else (((("<button class=\"btn small\" data-a=\"gsel\" data-k=\"" + J.s(i)) + "\"") + ("" if J.t(J.length_(L_GameGarden.graftOpts(p))) else ((" disabled title=\"Graft: " + J.s(L_GameGarden.GRAFT_TRO)) + " trophies of another kind with a kit\""))) + ">Graft</button>"))) + "</div>") + ((("<div class=\"btns\">" + J.mc_join(J.mc_map(L_GameGarden.graftOpts(p), _f4), "")) + "</div>") if (J.eq(sel, i) and not J.t((p.get("g") if p is Dictionary else J.g(p, "g")))) else "")) + "</div>"))
	return (J.s(h) + J.mc_join(J.mc_map(L_, _f1), ""))

static func gardenChance(i = null):
	var p = J.gi(L_GameGarden.gardenL(), i)
	if not (p is Array or p is Dictionary or (p and p == p)):
		return 0.0
		pass
	var G_ = L_GameGarden.gGrowth(p)
	var c = J.call_static("Object", "assign", [{}, (p.get("c") if p is Dictionary else J.g(p, "c")), {"lvl": J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), J.add(J.bor(J.g((p.get("c") if p is Dictionary else J.g(p, "c")), "lvl"), 0.0), (G_.get("lv") if G_ is Dictionary else J.g(G_, "lv")))])}, ({"cd": "rot"} if J.t((G_.get("rot") if G_ is Dictionary else J.g(G_, "rot"))) else {})])
	L_GameTown2.EMB_RAISING = false
	L_GameGarden.GARDEN_RAISING = (G_.get("ch") if G_ is Dictionary else J.g(G_, "ch"))
	var _xs1 = J.exc_save()
	var _rv2 = L_GameRuns.raiseChance(c)
	L_GameGarden.GARDEN_RAISING = 0.0
	return _rv2
	pass
	L_GameGarden.GARDEN_RAISING = 0.0
	J.exc_restore(_xs1)

static func wsSt():
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ws"] = ((L_UiIcons.ui.get("ws") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ws")) if (J.t((L_UiIcons.ui.get("ws") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ws"))) and J.eq(J.typeof_((L_UiIcons.ui.get("ws") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ws"))), "object")) else {"s": "fr"})
	else: J.sk(L_UiIcons.ui, "ws", ((L_UiIcons.ui.get("ws") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ws")) if (J.t((L_UiIcons.ui.get("ws") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ws"))) and J.eq(J.typeof_((L_UiIcons.ui.get("ws") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ws"))), "object")) else {"s": "fr"}))
	return (L_UiIcons.ui.get("ws") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ws"))

static func wsPickHTML():
	var W = wsSt()
	var s = ((W.get("s") if W is Dictionary else J.g(W, "s")) if J.t((W.get("s") if W is Dictionary else J.g(W, "s"))) else "fr")
	var rep = ((W.get("r") if W is Dictionary else J.g(W, "r")) != null)
	if ((s is String and s == "co") or (s is String and s == "c2")):
		var o = L_GameWorkshop.coreOpts()
		var _f1 = func(_p0 = null):
			var k = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var n = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return (((((("<button class=\"btn small" + (" primary" if (J.eq((W.get("co") if W is Dictionary else J.g(W, "co")), k) and not (rep is Array or rep is Dictionary or (rep and rep == rep))) else "")) + "\" data-a=\"wspick\" data-k=\"") + J.s(k)) + "\">") + J.s((("Soul core &middot; " + J.s(L_UiPanels.dust(L_GameWorkshop.CONS_SOUL_DUST))) if (k is String and k == "soul") else ((("Rift core &middot; " + J.s(L_GameWorkshop.CONS_SHARD)) + " shards") if (k is String and k == "shard") else n)))) + "</button>")
		return (J.mc_join(J.mc_map(o, _f1), "") if J.t((float(o.size()) if o is Array else J.length_(o))) else (((("<span class=\"u-sub\">No core at hand. A core is a spare boss heart, " + J.s(L_GameWorkshop.CONS_SOUL_DUST)) + " bone dust or ") + J.s(L_GameWorkshop.CONS_SHARD)) + " Rift shards.</span>"))
		pass
	var _f2 = func(k_1 = null):
		return ((not (s is String and s == "pl")) if J.t((not (s is String and s == "pl"))) else J.eq(J.g(L_GameWorkshop.kindInfo(k_1), "role"), "vanguard"))
	var K = J.mc_filter(L_GameWorkshop.partKinds(), _f2)
	var _f3 = func(k_2 = null):
		var I = L_GameWorkshop.kindInfo(k_2)
		return (((((((((((("<button class=\"btn small" + (" primary" if (J.eq(J.gi(W, s), k_2) and not (rep is Array or rep is Dictionary or (rep and rep == rep))) else "")) + "\" data-a=\"wspick\" data-k=\"") + J.s(k_2)) + "\" title=\"") + J.s(J.g(J.gi(L_GameData.ROLES, (I.get("role") if I is Dictionary else J.g(I, "role"))), "label"))) + " &middot; ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, J.m_min_v([(I.get("g") if I is Dictionary else J.g(I, "g")), ((float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)) - 1.0)])), "name"))) + "\">") + J.s(k_2)) + " &times;") + J.s(L_GameWorkshop.partsOf(k_2))) + "</button>")
	return (J.mc_join(J.mc_map(K, _f3), "") if J.t((float(K.size()) if K is Array else J.length_(K))) else "<span class=\"u-sub\">No parts yet. Sew them from trophies or cut them from kept bodies.</span>")

static func wsPreviewHTML(c = null):
	var m = L_GameWorkshop.consPreview(c)
	var p = L_GameWorkshop.consCost(c)
	var _f1 = func(k = null):
		return (J.g(J.gi(L_GameKits.KITS, k), "name") if J.t(J.gi(L_GameKits.KITS, k)) else k)
	var kits = J.mc_map(L_GameWorkshop.consKits(m), _f1)
	var why = L_GameWorkshop.consWhy(c)
	var T_ = L_GameWorkshop.consTier(c)
	var _t3 = ((((((((((("<div class=\"ws-card\"><b>" + J.s((m.get("name") if m is Dictionary else J.g(m, "name")))) + "</b> <span class=\"u-sub\">") + J.s(J.g(J.gi(L_GameData.ROLES, (m.get("role") if m is Dictionary else J.g(m, "role"))), "label"))) + " &middot; Lv ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + "</span>") + "<div class=\"u-sub\">HP ") + J.s((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))) + " &middot; attack ") + J.s((m.get("atk") if m is Dictionary else J.g(m, "atk")))) + " &middot; ")
	var _t4 = L_GameWorkshop.consType(m)
	var _f5 = func(k_1 = null):
		return (J.s(k_1) + " (a full echo)")
	var _f6 = func(t = null):
		return (J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name") if J.t(J.gi(L_GameSkillsMarket.TRAITS, t)) else t)
	return (((((((((((((((_t3 + J.s(J.g(J.gi(L_GameData.DTYPE, (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else "phys")), "name"))) + " blows") + (((" &middot; mismatched parts: -" + J.s(J.m_round(((J.n(L_GameWorkshop.CONS_LOW) * (J.n((T_.get("t") if T_ is Dictionary else J.g(T_, "t"))) - J.n((T_.get("avg") if T_ is Dictionary else J.g(T_, "avg"))))) * 100.0)))) + "%") if ((T_ is Array or T_ is Dictionary or (T_ and T_ == T_)) and J.gt((T_.get("t") if T_ is Dictionary else J.g(T_, "t")), (T_.get("avg") if T_ is Dictionary else J.g(T_, "avg")))) else "")) + "</div>") + ((("<div class=\"u-sub\">Head: " + J.mc_join(J.mc_concat(J.mc_map(kits, _f5), J.mc_map(((m.get("ht") if m is Dictionary else J.g(m, "ht")) if J.t((m.get("ht") if m is Dictionary else J.g(m, "ht"))) else []), _f6)), ", ")) + "</div>") if (J.t((float(kits.size()) if kits is Array else J.length_(kits))) or (J.t((m.get("ht") if m is Dictionary else J.g(m, "ht"))) and J.t(J.length_((m.get("ht") if m is Dictionary else J.g(m, "ht")))))) else "")) + ((("<div class=\"u-sub\">Core: " + J.s(L_GameWorkshop.coreName((c.get("co") if c is Dictionary else J.g(c, "co"))))) + "</div>") if J.t((c.get("co") if c is Dictionary else J.g(c, "co"))) else "")) + "<div class=\"btns\"><button class=\"btn small primary\" data-a=\"wsbuild\"") + (((" disabled title=\"" + J.s(why)) + "\"") if (why is Array or why is Dictionary or (why and why == why)) else "")) + ">Build &middot; ") + J.s(L_UiPanels.gold((p.get("g") if p is Dictionary else J.g(p, "g"))))) + " + ") + J.s(L_UiPanels.dust((p.get("d") if p is Dictionary else J.g(p, "d"))))) + " &middot; a watch</button>") + ((("<span class=\"u-sub\">" + J.s(why)) + "</span>") if (why is Array or why is Dictionary or (why and why == why)) else "")) + "</div></div>")

static func wsHTML():
	if not J.t(L_GameWorkshop.consOpen()):
		return ""
		pass
	var W = wsSt()
	var slots_ = J.mc_concat(L_GameWorkshop.CONS_SLOTS, (["h2"] if J.t(L_GameTown2.hasSpec("workshop", 5.0, "a")) else []))
	var _f1 = func(m = null):
		return ((not J.t((m.get("broken") if m is Dictionary else J.g(m, "broken")))) if J.t(J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), (W.get("r") if W is Dictionary else J.g(W, "r")))) else J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), (W.get("r") if W is Dictionary else J.g(W, "r"))))
	var rep = (J.mc_find(L_GameWorkshop.consAll(), _f1) if J.t(((W.get("r") if W is Dictionary else J.g(W, "r")) != null)) else ((W.get("r") if W is Dictionary else J.g(W, "r")) != null))
	if (((W.get("r") if W is Dictionary else J.g(W, "r")) != null) and not (rep is Array or rep is Dictionary or (rep and rep == rep))):
		J.del(W, "r")
		pass
	var h = "<p class=\"group-h\">The workbench</p>"
	var sw = L_GameWorkshop.sewable()
	var _f2 = func(x = null, i = null):
		return [x, i]
	var _f3 = func(_p0 = null):
		var x_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var _t4 = ((not J.t(J.g((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")), "boss"))) if J.t((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c"))) else (x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")))
		return (L_GameWorkshop.kindInfo(J.g((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")), "base")) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var body = J.mc_filter(J.mc_map(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else []), _f2), _f3)
	if J.t((float(sw.size()) if sw is Array else J.length_(sw))):
		var _f5 = func(n = null):
			return (((("<button class=\"btn small\" data-a=\"wssew\" data-k=\"" + J.s(n)) + "\">") + J.s(n)) + "</button>")
		h = (J.s(h) + (((("<p class=\"u-sub\">Sew a part from " + J.s(L_GameWorkshop.partTrophies())) + " trophies:</p><div class=\"btns\">") + J.mc_join(J.mc_map(sw, _f5), "")) + "</div>"))
		pass
	if J.t((float(body.size()) if body is Array else J.length_(body))):
		var _f6 = func(_p0 = null):
			var x_2 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var i_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return (((("<button class=\"btn small\" data-a=\"wscut\" data-k=\"" + J.s(i_1)) + "\">") + J.s(J.g((x_2.get("c") if x_2 is Dictionary else J.g(x_2, "c")), "name"))) + "</button>")
		h = (J.s(h) + (((("<p class=\"u-sub\">Cut a kept body into " + ("two parts" if J.t(L_GameTown2.hasSpec("workshop", 3.0, "b")) else "a part")) + ":</p><div class=\"btns\">") + J.mc_join(J.mc_map(body, _f6), "")) + "</div>"))
		pass
	if (rep is Array or rep is Dictionary or (rep and rep == rep)):
		var T_ = L_GameWorkshop.consTier((rep.get("cons") if rep is Dictionary else J.g(rep, "cons")))
		var g = (J.n(L_GameWorkshop.CONS_REPLACE) * J.n(J.add(((T_.get("t") if T_ is Dictionary else J.g(T_, "t")) if (T_ is Array or T_ is Dictionary or (T_ and T_ == T_)) else 0.0), 1.0)))
		h = (J.s(h) + (((("<p class=\"q-note\">Replacing a part of " + J.s((rep.get("nick") if rep is Dictionary else J.g(rep, "nick")))) + ". The old part is lost. Pick the slot, then the new part. Cost: ") + J.s(L_UiPanels.gold(g))) + "</p>"))
		pass
	var shown = (J.mc_concat(slots_, L_GameWorkshop.CONS_EVO_IDS) if (rep is Array or rep is Dictionary or (rep and rep == rep)) else slots_)
	var _f7 = func(s = null):
		var v = (J.gi((rep.get("cons") if rep is Dictionary else J.g(rep, "cons")), s) if (rep is Array or rep is Dictionary or (rep and rep == rep)) else J.gi(W, s))
		var lock = ((not J.t(L_GameWorkshop.evoOpen(rep, s))) if J.t((J.gi(L_GameWorkshop.CONS_EVO, s) if (rep is Array or rep is Dictionary or (rep and rep == rep)) else rep)) else (J.gi(L_GameWorkshop.CONS_EVO, s) if (rep is Array or rep is Dictionary or (rep and rep == rep)) else rep))
		if (lock is Array or lock is Dictionary or (lock and lock == lock)):
			return (((((("<button class=\"btn small\" disabled title=\"" + J.s(L_GameWorkshop.evoRule(s))) + "\">") + J.s(J.gi(L_GameWorkshop.CONS_SLOT_NAME, s))) + ": at ") + J.mc_trim(J.gi(L_GameSkillsMarket.STAGES, J.gi(L_GameWorkshop.CONS_EVO, s)))) + "</button>")
			pass
		return (((((((((("<button class=\"btn small" + (" primary" if J.eq((W.get("s") if W is Dictionary else J.g(W, "s")), s) else "")) + "\" data-a=\"wsslot\" data-k=\"") + J.s(s)) + "\"") + (((" title=\"" + J.s(L_GameWorkshop.evoRule(s))) + "\"") if J.t(J.gi(L_GameWorkshop.CONS_EVO, s)) else "")) + ">") + J.s(J.gi(L_GameWorkshop.CONS_SLOT_NAME, s))) + ": ") + J.s(((L_GameWorkshop.coreName(v) if ((s is String and s == "co") or (s is String and s == "c2")) else ((((J.s(v) + " (") + J.s(J.g(J.gi(L_GameData.ROLES, J.g(L_GameWorkshop.kindInfo(v), "role")), "label"))) + ")") if (s is String and s == "fr") else v)) if (v is Array or v is Dictionary or (v and v == v)) else "empty"))) + "</button>")
	h = (J.s(h) + (("<div class=\"btns\">" + J.s(L_Screens.ws_slots(shown, W, rep, (J.mc_join(J.mc_map(shown, _f7), "") + ("<button class=\"btn small\" data-a=\"wsrep\" data-k=\"\">Done</button>" if (rep is Array or rep is Dictionary or (rep and rep == rep)) else ""))))) + "</div>"))
	if ((rep is Array or rep is Dictionary or (rep and rep == rep)) and J.t(J.gi(L_GameWorkshop.CONS_EVO, (W.get("s") if W is Dictionary else J.g(W, "s"))))):
		h = (J.s(h) + (("<p class=\"u-sub\">" + J.s(L_GameWorkshop.evoRule((W.get("s") if W is Dictionary else J.g(W, "s"))))) + "</p>"))
		pass
	h = (J.s(h) + (("<div class=\"btns\">" + J.s(wsPickHTML())) + "</div>"))
	if (((not (rep is Array or rep is Dictionary or (rep and rep == rep)) and J.t((W.get("fr") if W is Dictionary else J.g(W, "fr")))) and J.t((W.get("ar") if W is Dictionary else J.g(W, "ar")))) and J.t((W.get("hd") if W is Dictionary else J.g(W, "hd")))):
		h = J.add(h, wsPreviewHTML({"fr": (W.get("fr") if W is Dictionary else J.g(W, "fr")), "ar": (W.get("ar") if W is Dictionary else J.g(W, "ar")), "hd": (W.get("hd") if W is Dictionary else J.g(W, "hd")), "co": ((W.get("co") if W is Dictionary else J.g(W, "co")) if J.t((W.get("co") if W is Dictionary else J.g(W, "co"))) else ""), "h2": (W.get("h2") if W is Dictionary else J.g(W, "h2"))}))
		pass
	var own = L_GameWorkshop.consAll()
	if J.t((float(own.size()) if own is Array else J.length_(own))):
		var _f8 = func(m_1 = null):
			return (not J.t((m_1.get("broken") if m_1 is Dictionary else J.g(m_1, "broken"))))
		var _f9 = func(m_2 = null):
			var c = (L_GameWorkshop.consRepairCost(m_2) if ((m_2.get("broken") if m_2 is Dictionary else J.g(m_2, "broken")) != null) else null)
			var rd = (L_GameWorkshop.consRepairReady(m_2) if J.t(((m_2.get("broken") if m_2 is Dictionary else J.g(m_2, "broken")) != null)) else ((m_2.get("broken") if m_2 is Dictionary else J.g(m_2, "broken")) != null))
			var _f10 = func(k = null):
				return J.gi((m_2.get("cons") if m_2 is Dictionary else J.g(m_2, "cons")), k)
			var _f11 = func(k_1 = null):
				return (((" &middot; " + J.s(J.gi(L_GameWorkshop.CONS_SLOT_NAME, k_1))) + ": ") + J.s((L_GameWorkshop.coreName(J.gi((m_2.get("cons") if m_2 is Dictionary else J.g(m_2, "cons")), k_1)) if (k_1 is String and k_1 == "c2") else J.gi((m_2.get("cons") if m_2 is Dictionary else J.g(m_2, "cons")), k_1))))
			return L_Screens.cons_wrap(m_2, ((((((((((((("<div class=\"b-row\"><span>" + J.s((m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick")))) + " &middot; ") + J.s((m_2.get("name") if m_2 is Dictionary else J.g(m_2, "name")))) + " &middot; Lv ") + J.s((m_2.get("lvl") if m_2 is Dictionary else J.g(m_2, "lvl")))) + "</span>") + (((((((("<button class=\"btn small\" data-a=\"wsfix\" data-k=\"" + J.s((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")))) + "\"") + ("" if (((rd is Array or rd is Dictionary or (rd and rd == rd)) and J.ge(J.g(L_GameData.S, "gold"), (c.get("g") if c is Dictionary else J.g(c, "g")))) and J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (c.get("d") if c is Dictionary else J.g(c, "d")))) else " disabled")) + ">") + (("Repair" + ((((" &middot; " + J.s(L_UiPanels.gold((c.get("g") if c is Dictionary else J.g(c, "g"))))) + " + ") + J.s(L_UiPanels.dust((c.get("d") if c is Dictionary else J.g(c, "d"))))) if J.t((c.get("g") if c is Dictionary else J.g(c, "g"))) else " &middot; free")) if (rd is Array or rd is Dictionary or (rd and rd == rd)) else "Broken: it can be mended tomorrow")) + "</button>") + ((((((((("<button class=\"btn small\" data-a=\"wsfix\" data-k=\"" + J.s((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")))) + "|o\"") + ("" if J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (c.get("d") if c is Dictionary else J.g(c, "d"))) else " disabled")) + ">Repair with plates &middot; ") + J.s(L_GamePurse.PS_PLATE)) + " ore + ") + J.s(L_UiPanels.dust((c.get("d") if c is Dictionary else J.g(c, "d"))))) + "</button>") if ((rd is Array or rd is Dictionary or (rd and rd == rd)) and J.t(L_GamePurse.psPlateCan(m_2))) else "")) if ((m_2.get("broken") if m_2 is Dictionary else J.g(m_2, "broken")) != null) else (("<button class=\"btn small\" data-a=\"wsrep\" data-k=\"" + J.s((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")))) + "\">Replace a part</button>"))) + "<span class=\"u-sub\">") + J.mc_join(J.mc_concat([J.g((m_2.get("cons") if m_2 is Dictionary else J.g(m_2, "cons")), "fr"), J.g((m_2.get("cons") if m_2 is Dictionary else J.g(m_2, "cons")), "ar"), J.g((m_2.get("cons") if m_2 is Dictionary else J.g(m_2, "cons")), "hd")], ([J.g((m_2.get("cons") if m_2 is Dictionary else J.g(m_2, "cons")), "h2")] if J.t(J.g((m_2.get("cons") if m_2 is Dictionary else J.g(m_2, "cons")), "h2")) else [])), " / ")) + " &middot; ") + J.s(L_GameWorkshop.coreName(J.g((m_2.get("cons") if m_2 is Dictionary else J.g(m_2, "cons")), "co")))) + J.mc_join(J.mc_map(J.mc_filter(L_GameWorkshop.CONS_EVO_IDS, _f10), _f11), "")) + "</span></div>"))
		h = (J.s(h) + ((((("<p class=\"group-h\">Constructs " + J.s(J.length_(J.mc_filter(own, _f8)))) + "/") + J.s(L_GameWorkshop.consCap())) + "</p>") + J.mc_join(J.mc_map(own, _f9), "")))
		pass
	return h

static func bondPct(v = null):
	return (J.s(J.m_round((J.m_abs(v) * 100.0))) + "%")

