# Translated from src/ui-input.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiInput
extends RefCounted

static var PAINTED = null
static var ACTIONS = null
static var CONFIRM_ACTS = null
static var sgTip = null
static var sgTimer = null
static var tsheet = null
static var render = L_UiInput.render__f

static func _top():
	PAINTED = {}
	var _f1 = func(k = null):
		return L_GameRuns.equip(J.n(k))
	var _f2 = func(k_1 = null):
		return L_GameRuns.unequip(k_1)
	var _f3 = func(k_2 = null):
		if (((k_2 is String and k_2 == "ledger") and J.t((L_UiIcons.ui.get("ledger") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ledger")))) and J.eq(L_UiScreens.homeOf((L_UiIcons.ui.get("ledger") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ledger"))), (L_UiScreens.HOMES[4] if L_UiScreens.HOMES is Array and L_UiScreens.HOMES.size() > 4 else J.gi(L_UiScreens.HOMES, 4.0)))):
			k_2 = (L_UiIcons.ui.get("ledger") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ledger"))
			pass
		if J.t(L_UiScreens.tabGo(k_2)):
			L_Screens.leave_dawn()   # B7
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = null
			else: J.sk(L_UiIcons.ui, "msg", null)
			pass
	var _f4 = func(k_3 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bes"] = (null if J.eq((L_UiIcons.ui.get("bes") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "bes")), k_3) else k_3)
		else: J.sk(L_UiIcons.ui, "bes", (null if J.eq((L_UiIcons.ui.get("bes") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "bes")), k_3) else k_3))
	var _f5 = func(k_4 = null):
		if J.mc_includes(L_GameCollection.FAM_IDS, k_4):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ttfam"] = k_4
			else: J.sk(L_UiIcons.ui, "ttfam", k_4)
			pass
	var _f6 = func(k_5 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["besg"] = ((-1.0) if J.eq((L_UiIcons.ui.get("besg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "besg")), J.n(k_5)) else J.n(k_5))
		else: J.sk(L_UiIcons.ui, "besg", ((-1.0) if J.eq((L_UiIcons.ui.get("besg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "besg")), J.n(k_5)) else J.n(k_5)))
	var _f7 = func(k_6 = null):
		if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("d" + J.s(k_6))):
			L_GameRuns.discard(J.n(k_6))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			pass
		else:
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("d" + J.s(k_6))
			else: J.sk(L_UiIcons.ui, "confirm", ("d" + J.s(k_6)))
			pass
	var _f8 = func(k_7 = null):
		return L_GamePlayer.alloc(k_7)
	var _f9 = func(k_8 = null):
		return L_GameSkillsMarket.learnSkill(k_8)
	var _f10 = func(k_9 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ngpPick"] = (null if J.eq((L_UiIcons.ui.get("ngpPick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngpPick")), k_9) else k_9)
		else: J.sk(L_UiIcons.ui, "ngpPick", (null if J.eq((L_UiIcons.ui.get("ngpPick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngpPick")), k_9) else k_9))
	var _f11 = func(k_10 = null):
		var _d12 = J.mc_split(J.s(k_10), "|")
		var a = (_d12[0] if _d12 is Array and _d12.size() > 0 else J.gi(_d12, 0.0))
		var b = (_d12[1] if _d12 is Array and _d12.size() > 1 else J.gi(_d12, 1.0))
		L_GameBuilds.slotRune(a, b)
	var _f13 = func(k_11 = null):
		var a_1 = L_UiPanels.ascPickList()
		var i = J.mc_indexOf(a_1, k_11)
		if J.ge(i, 0.0):
			J.mc_splice(a_1, i, 1.0)
			pass
		else:
			if J.ge((float(a_1.size()) if a_1 is Array else J.length_(a_1)), L_GameAsc.ascPicks()):
				J.mc_shift(a_1)
				pass
			J.mc_push(a_1, k_11)
			pass
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ascPick"] = a_1
		else: J.sk(L_UiIcons.ui, "ascPick", a_1)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
	var _f14 = func(k_12 = null):
		var a_2 = L_UiPanels.carryPickList()
		var i_1 = J.mc_indexOf(a_2, k_12)
		if J.ge(i_1, 0.0):
			J.mc_splice(a_2, i_1, 1.0)
			pass
		else:
			if J.ge((float(a_2.size()) if a_2 is Array else J.length_(a_2)), L_GameAsc.carryN()):
				J.mc_shift(a_2)
				pass
			J.mc_push(a_2, k_12)
			pass
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["carry"] = a_2
		else: J.sk(L_UiIcons.ui, "carry", a_2)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
	var _f15 = func(k_13 = null):
		return L_UiProgression.togglePact(k_13)
	var _f16 = func(k_14 = null):
		return L_GameProgression.choosePath(k_14)
	var _f17 = func():
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "ngp")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "ngp"
			else: J.sk(L_UiIcons.ui, "confirm", "ngp")
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		if J.t(L_GamePlayer.startNGP((L_UiIcons.ui.get("ngpPick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngpPick")), (L_UiIcons.ui.get("ngpPacts") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngpPacts")), L_UiPanels.ascPickList(), L_UiPanels.carryPickList())):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ngpPick"] = null
			else: J.sk(L_UiIcons.ui, "ngpPick", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ngpPacts"] = null
			else: J.sk(L_UiIcons.ui, "ngpPacts", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ascPick"] = null
			else: J.sk(L_UiIcons.ui, "ascPick", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["carry"] = null
			else: J.sk(L_UiIcons.ui, "carry", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = null
			else: J.sk(L_UiIcons.ui, "msg", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["exp"] = ""
			else: J.sk(L_UiIcons.ui, "exp", "")
			pass
	var _f18 = func(k_15 = null):
		return L_GameSkillsMarket.dismissTip(k_15)
	var _f19 = func():
		if L_GameData.S is Dictionary: L_GameData.S["tips"] = ((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")) if J.t((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips"))) else {})
		else: J.sk(L_GameData.S, "tips", ((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")) if J.t((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips"))) else {}))
		J.sk((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "off", 1.0)
	var _f20 = func():
		if L_GameData.S is Dictionary: L_GameData.S["tips"] = ((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")) if J.t((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips"))) else {})
		else: J.sk(L_GameData.S, "tips", ((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")) if J.t((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips"))) else {}))
		J.del((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "off")
	var _f21 = func():
		if L_GameData.S is Dictionary: L_GameData.S["tips"] = {}
		else: J.sk(L_GameData.S, "tips", {})
	var _f22 = func():
		if L_Scenes.SFX is Dictionary: L_Scenes.SFX["on"] = (not J.t((L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on"))))
		else: J.sk(L_Scenes.SFX, "on", (not J.t((L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on")))))
		var _xs23 = J.exc_save()
		J.call_static("localStorage", "setItem", ["lotd-sound", ("on" if J.t((L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on"))) else "off")])
		pass
		if J.exc != null:
			var _e = J.exc_take()
			pass
		J.exc_restore(_xs23)
		if J.t((L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on"))):
			J.fcall(L_Scenes.sfx, ["coin"])
			pass
	var _f24 = func(k_16 = null):
		if J.mc_endsWith(J.s(k_16), "|max"):   # B7
			L_Screens.fill_belt(J.s(k_16).get_slice("|", 0))
			return null
		var c = J.mcall(J.gi(L_GameSkillsMarket.POTIONS, k_16), "price", [])
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("Bought a " + J.s(J.g(J.gi(L_GameSkillsMarket.POTIONS, k_16), "name"))) + " for ") + J.s(c)) + " gold."), "c": "ok"} if J.t(L_GameSkillsMarket.buyPotion(k_16)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("Bought a " + J.s(J.g(J.gi(L_GameSkillsMarket.POTIONS, k_16), "name"))) + " for ") + J.s(c)) + " gold."), "c": "ok"} if J.t(L_GameSkillsMarket.buyPotion(k_16)) else null))
	var _f25 = func(k_17 = null):
		var s = J.gi(L_GameSkillsMarket.shopStock(), J.n(k_17))
		var c_1 = (L_GameSkillsMarket.shopPrice(J.gi(L_GameData.ITEM, (s.get("id") if s is Dictionary else J.g(s, "id")))) if (s is Array or s is Dictionary or (s and s == s)) else s)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("Bought " + J.s(J.g(J.gi(L_GameData.ITEM, (s.get("id") if s is Dictionary else J.g(s, "id"))), "name"))) + " for ") + J.s(c_1)) + " gold. It is in your bag."), "c": "ok"} if J.t(L_GameSkillsMarket.buyStock(J.n(k_17))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("Bought " + J.s(J.g(J.gi(L_GameData.ITEM, (s.get("id") if s is Dictionary else J.g(s, "id"))), "name"))) + " for ") + J.s(c_1)) + " gold. It is in your bag."), "c": "ok"} if J.t(L_GameSkillsMarket.buyStock(J.n(k_17))) else null))
	var _f26 = func(k_18 = null):
		if J.t(vowAsk("sell")):
			return null
		var g = L_GameSkillsMarket.sellTrophy(k_18, false)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("Sold " + J.s(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_18), "name"))) + " for ") + J.s(g)) + " gold."), "c": "ok"} if (g is Array or g is Dictionary or (g and g == g)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("Sold " + J.s(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_18), "name"))) + " for ") + J.s(g)) + " gold."), "c": "ok"} if (g is Array or g is Dictionary or (g and g == g)) else null))
	var _f27 = func(k_19 = null):
		if J.t(vowAsk("sell")):
			return null
		var n = J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_19)
		var g_1 = L_GameSkillsMarket.sellTrophy(k_19, true)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((((("Sold " + J.s(n)) + " ") + J.s(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_19), "name"))) + " for ") + J.s(g_1)) + " gold."), "c": "ok"} if (g_1 is Array or g_1 is Dictionary or (g_1 and g_1 == g_1)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((((("Sold " + J.s(n)) + " ") + J.s(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_19), "name"))) + " for ") + J.s(g_1)) + " gold."), "c": "ok"} if (g_1 is Array or g_1 is Dictionary or (g_1 and g_1 == g_1)) else null))
	var _f28 = func():
		if J.t(vowAsk("sell")):
			return null
		var g_2 = L_GameSkillsMarket.sellAllTrophies()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("Sold every trophy for " + J.s(g_2)) + " gold."), "c": "ok"} if (g_2 is Array or g_2 is Dictionary or (g_2 and g_2 == g_2)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("Sold every trophy for " + J.s(g_2)) + " gold."), "c": "ok"} if (g_2 is Array or g_2 is Dictionary or (g_2 and g_2 == g_2)) else null))
	var _f29 = func():
		var c_2 = L_GameRuns.saltPrice()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("Bought Grave Salts for " + J.s(c_2)) + " gold."), "c": "ok"} if J.t(L_GameSkillsMarket.buySalt()) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("Bought Grave Salts for " + J.s(c_2)) + " gold."), "c": "ok"} if J.t(L_GameSkillsMarket.buySalt()) else null))
	var _f30 = func():
		var r = L_GameSkillsMarket.buySaltMax()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("Bought " + J.s((r.get("n") if r is Dictionary else J.g(r, "n")))) + " Grave Salts for ") + J.s((r.get("g") if r is Dictionary else J.g(r, "g")))) + " gold."), "c": "ok"} if J.t((r.get("n") if r is Dictionary else J.g(r, "n"))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("Bought " + J.s((r.get("n") if r is Dictionary else J.g(r, "n")))) + " Grave Salts for ") + J.s((r.get("g") if r is Dictionary else J.g(r, "g")))) + " gold."), "c": "ok"} if J.t((r.get("n") if r is Dictionary else J.g(r, "n"))) else null))
	var _f31 = func():
		var c_3 = J.gi(L_GameData.BAG_COST, ((L_GameData.S.get("bagLv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bagLv")) if J.t((L_GameData.S.get("bagLv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bagLv"))) else 0.0))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("Your bag now holds " + J.s(L_GameData.bagMax())) + " items. Paid ") + J.s(c_3)) + " gold."), "c": "ok"} if J.t(L_GameSkillsMarket.buyBag()) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("Your bag now holds " + J.s(L_GameData.bagMax())) + " items. Paid ") + J.s(c_3)) + " gold."), "c": "ok"} if J.t(L_GameSkillsMarket.buyBag()) else null))
	var _f32 = func(k_20 = null):
		var m = L_GamePhasesTown.findMinion(J.n(k_20))
		var c_4 = (L_GameSkillsMarket.empowerCost(m) if (m is Array or m is Dictionary or (m and m == m)) else m)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " rises to level ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + ". Paid ") + J.s(c_4)) + " gold."), "c": "ok"} if J.t(L_GameSkillsMarket.empower(J.n(k_20))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " rises to level ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + ". Paid ") + J.s(c_4)) + " gold."), "c": "ok"} if J.t(L_GameSkillsMarket.empower(J.n(k_20))) else null))
	var _f33 = func(k_21 = null):
		var a_3 = J.mc_split(k_21, "|")
		var res = L_GameSkillsMarket.forgeGear(J.n((a_3[0] if a_3 is Array and a_3.size() > 0 else J.gi(a_3, 0.0))), (a_3[1] if a_3 is Array and a_3.size() > 1 else J.gi(a_3, 1.0)))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("Masterwork! " if J.t((res.get("master") if res is Dictionary else J.g(res, "master"))) else "") + "The forge gives you ") + J.s(J.g(J.gi(L_GameData.ITEM, J.g((res.get("it") if res is Dictionary else J.g(res, "it")), "id")), "name"))) + ". It is in your bag."), "c": "ok"} if (res is Array or res is Dictionary or (res and res == res)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("Masterwork! " if J.t((res.get("master") if res is Dictionary else J.g(res, "master"))) else "") + "The forge gives you ") + J.s(J.g(J.gi(L_GameData.ITEM, J.g((res.get("it") if res is Dictionary else J.g(res, "it")), "id")), "name"))) + ". It is in your bag."), "c": "ok"} if (res is Array or res is Dictionary or (res and res == res)) else null))
	var _f34 = func(k_22 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfB"] = k_22
		else: J.sk(L_UiIcons.ui, "hfB", k_22)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfL"] = []
		else: J.sk(L_UiIcons.ui, "hfL", [])
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
	var _f35 = func(k_23 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfS"] = k_23
		else: J.sk(L_UiIcons.ui, "hfS", k_23)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
	var _f36 = func(k_24 = null):
		var _t38 = (L_UiIcons.ui.get("hfB") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfB"))
		if not (_t38 is Array or _t38 is Dictionary or (_t38 and _t38 == _t38)):
			var _t39 = J.gi(L_GameForge.hfHearts(), 0.0)
			_t38 = J.mc_slice((_t39 if (_t39 is Array or _t39 is Dictionary or (_t39 and _t39 == _t39)) else ""), 2.0)
		var I = L_GameForge.hfInfo(_t38)
		var want = ((J.n((I.get("n") if I is Dictionary else J.g(I, "n"))) - (1.0 if J.t((I.get("pw") if I is Dictionary else J.g(I, "pw"))) else 0.0)) if (I is Array or I is Dictionary or (I and I == I)) else 2.0)
		var l = J.mc_slice(((L_UiIcons.ui.get("hfL") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfL")) if J.t((L_UiIcons.ui.get("hfL") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfL"))) else []))
		var _f40 = func(x = null):
			return (not J.eq(x, k_24))
		l = (J.mc_filter(l, _f40) if J.mc_includes(l, k_24) else J.mc_slice(J.mc_concat(l, [k_24]), (-J.n(want))))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfL"] = l
		else: J.sk(L_UiIcons.ui, "hfL", l)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
	var _f41 = func():
		var _t43 = null
		if (J.t((L_UiIcons.ui.get("hfB") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfB"))) and J.mc_includes(L_GameForge.hfHearts(), L_GameForge.hfKey((L_UiIcons.ui.get("hfB") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfB"))))):
			_t43 = (L_UiIcons.ui.get("hfB") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfB"))
		else:
			var _t44 = J.gi(L_GameForge.hfHearts(), 0.0)
			_t43 = J.mc_slice((_t44 if (_t44 is Array or _t44 is Dictionary or (_t44 and _t44 == _t44)) else ""), 2.0)
		var boss = _t43
		var slot = ((L_UiIcons.ui.get("hfS") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfS")) if J.t(J.gi(L_GameData.SLOTS, (L_UiIcons.ui.get("hfS") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfS")))) else "weapon")
		if (J.t(L_GameForge.hfGuard(boss)) and (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "hf"))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "hf"
			else: J.sk(L_UiIcons.ui, "confirm", "hf")
			return null
		var it = L_GameForge.heartforge(boss, slot, ((L_UiIcons.ui.get("hfL") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfL")) if J.t((L_UiIcons.ui.get("hfL") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfL"))) else []), true)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("The heart burns down to " + J.s(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "name"))) + ", heartforged. It is in your bag."), "c": "ok"} if (it is Array or it is Dictionary or (it and it == it)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("The heart burns down to " + J.s(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "name"))) + ", heartforged. It is in your bag."), "c": "ok"} if (it is Array or it is Dictionary or (it and it == it)) else null))
		if (it is Array or it is Dictionary or (it and it == it)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfL"] = []
			else: J.sk(L_UiIcons.ui, "hfL", [])
			pass
	var _f45 = func(k_25 = null):
		var res_1 = L_GameForge.forgeTower(k_25)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("An extra line! " if J.t((res_1.get("extra") if res_1 is Dictionary else J.g(res_1, "extra"))) else "") + "The Tower trophies forge ") + J.s(J.g(J.gi(L_GameData.ITEM, J.g((res_1.get("it") if res_1 is Dictionary else J.g(res_1, "it")), "id")), "name"))) + ". It is in your bag."), "c": "ok"} if (res_1 is Array or res_1 is Dictionary or (res_1 and res_1 == res_1)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("An extra line! " if J.t((res_1.get("extra") if res_1 is Dictionary else J.g(res_1, "extra"))) else "") + "The Tower trophies forge ") + J.s(J.g(J.gi(L_GameData.ITEM, J.g((res_1.get("it") if res_1 is Dictionary else J.g(res_1, "it")), "id")), "name"))) + ". It is in your bag."), "c": "ok"} if (res_1 is Array or res_1 is Dictionary or (res_1 and res_1 == res_1)) else null))
	var _f46 = func(k_26 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfsw"] = (null if J.eq((L_UiIcons.ui.get("hfsw") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfsw")), J.n(k_26)) else J.n(k_26))
		else: J.sk(L_UiIcons.ui, "hfsw", (null if J.eq((L_UiIcons.ui.get("hfsw") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfsw")), J.n(k_26)) else J.n(k_26)))
	var _f47 = func(k_27 = null):
		var a_4 = J.mc_split(k_27, "|")
		L_GameForge.hfSwap(J.n((a_4[0] if a_4 is Array and a_4.size() > 0 else J.gi(a_4, 0.0))), J.n((a_4[1] if a_4 is Array and a_4.size() > 1 else J.gi(a_4, 1.0))), (a_4[2] if a_4 is Array and a_4.size() > 2 else J.gi(a_4, 2.0)))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfsw"] = null
		else: J.sk(L_UiIcons.ui, "hfsw", null)
	var _f48 = func(k_28 = null):
		var a_5 = J.mc_split(k_28, "|")
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("The " + J.s(J.g(J.gi(L_GamePhasesTown.BUILD, (a_5[0] if a_5 is Array and a_5.size() > 0 else J.gi(a_5, 0.0))), "name"))) + " becomes the ") + J.s(L_GameTown2.specName((a_5[0] if a_5 is Array and a_5.size() > 0 else J.gi(a_5, 0.0)), J.n((a_5[1] if a_5 is Array and a_5.size() > 1 else J.gi(a_5, 1.0))), (a_5[2] if a_5 is Array and a_5.size() > 2 else J.gi(a_5, 2.0))))) + "."), "c": "ok"} if J.t(L_GameTown2.chooseSpec((a_5[0] if a_5 is Array and a_5.size() > 0 else J.gi(a_5, 0.0)), J.n((a_5[1] if a_5 is Array and a_5.size() > 1 else J.gi(a_5, 1.0))), (a_5[2] if a_5 is Array and a_5.size() > 2 else J.gi(a_5, 2.0)))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("The " + J.s(J.g(J.gi(L_GamePhasesTown.BUILD, (a_5[0] if a_5 is Array and a_5.size() > 0 else J.gi(a_5, 0.0))), "name"))) + " becomes the ") + J.s(L_GameTown2.specName((a_5[0] if a_5 is Array and a_5.size() > 0 else J.gi(a_5, 0.0)), J.n((a_5[1] if a_5 is Array and a_5.size() > 1 else J.gi(a_5, 1.0))), (a_5[2] if a_5 is Array and a_5.size() > 2 else J.gi(a_5, 2.0))))) + "."), "c": "ok"} if J.t(L_GameTown2.chooseSpec((a_5[0] if a_5 is Array and a_5.size() > 0 else J.gi(a_5, 0.0)), J.n((a_5[1] if a_5 is Array and a_5.size() > 1 else J.gi(a_5, 1.0))), (a_5[2] if a_5 is Array and a_5.size() > 2 else J.gi(a_5, 2.0)))) else null))
	var _f49 = func():
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "respec")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "respec"
			else: J.sk(L_UiIcons.ui, "confirm", "respec")
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		var n_1 = L_GameTown2.respec()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (J.s(n_1) + " stat points come back to you. Spend them on the Hero home."), "c": "ok"} if (n_1 is Array or n_1 is Dictionary or (n_1 and n_1 == n_1)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (J.s(n_1) + " stat points come back to you. Spend them on the Hero home."), "c": "ok"} if (n_1 is Array or n_1 is Dictionary or (n_1 and n_1 == n_1)) else null))
	var _f50 = func(k_29 = null):
		L_GameTown2.embKeepId(k_29)
	var _f51 = func(k_30 = null):
		L_GameCuts.cutRelease(k_30)
	var _f52 = func(k_31 = null):
		var r_1 = L_GameTown2.embRaise(J.n(k_31))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": ((("The kept body rises: " + J.s((r_1.get("minion") if r_1 is Dictionary else J.g(r_1, "minion")))) + ".") if J.t((r_1.get("ok") if r_1 is Dictionary else J.g(r_1, "ok"))) else ((r_1.get("m") if r_1 is Dictionary else J.g(r_1, "m")) if J.t((r_1.get("m") if r_1 is Dictionary else J.g(r_1, "m"))) else "The kept body does not answer. It is gone.")), "c": ("ok" if J.t((r_1.get("ok") if r_1 is Dictionary else J.g(r_1, "ok"))) else "bad")} if (r_1 is Array or r_1 is Dictionary or (r_1 and r_1 == r_1)) else {"mk": 1.0, "m": "Your army and the Reserve are full.", "c": "bad"})
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": ((("The kept body rises: " + J.s((r_1.get("minion") if r_1 is Dictionary else J.g(r_1, "minion")))) + ".") if J.t((r_1.get("ok") if r_1 is Dictionary else J.g(r_1, "ok"))) else ((r_1.get("m") if r_1 is Dictionary else J.g(r_1, "m")) if J.t((r_1.get("m") if r_1 is Dictionary else J.g(r_1, "m"))) else "The kept body does not answer. It is gone.")), "c": ("ok" if J.t((r_1.get("ok") if r_1 is Dictionary else J.g(r_1, "ok"))) else "bad")} if (r_1 is Array or r_1 is Dictionary or (r_1 and r_1 == r_1)) else {"mk": 1.0, "m": "Your army and the Reserve are full.", "c": "bad"}))
	var _f53 = func(k_32 = null):
		var g_3 = L_GameTown2.yardSell(J.n(k_32))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("Sold at the Grave Market for " + J.s(g_3)) + " gold."), "c": "ok"} if (g_3 is Array or g_3 is Dictionary or (g_3 and g_3 == g_3)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("Sold at the Grave Market for " + J.s(g_3)) + " gold."), "c": "ok"} if (g_3 is Array or g_3 is Dictionary or (g_3 and g_3 == g_3)) else null))
	var _f54 = func(k_33 = null):
		L_GameDread.pickOrder(J.n(k_33))
	var _f55 = func(k_34 = null):
		var _f56 = func(x_1 = null):
			return J.eq((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)), k_34)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bf"] = (k_34 if J.mc_some(L_UiPanels.BD_F, _f56) else "all")
		else: J.sk(L_UiIcons.ui, "bf", (k_34 if J.mc_some(L_UiPanels.BD_F, _f56) else "all"))
	var _f57 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["dawn"] = 1.0
		else: J.sk(L_UiIcons.ui, "dawn", 1.0)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = ((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")) if J.t((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))) else "gates")
		else: J.sk(L_UiIcons.ui, "tab", ((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")) if J.t((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))) else "gates"))
	var _f58 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["dawn"] = 0.0
		else: J.sk(L_UiIcons.ui, "dawn", 0.0)
		L_GameBoard.dawnSeen()
	var _f59 = func(k_35 = null):
		var _d60 = J.mc_split(J.s(k_35), "|")
		var i_2 = (_d60[0] if _d60 is Array and _d60.size() > 0 else J.gi(_d60, 0.0))
		var v = (_d60[1] if _d60 is Array and _d60.size() > 1 else J.gi(_d60, 1.0))
		L_GameBoard.planSet(J.n(i_2), (v if (v is Array or v is Dictionary or (v and v == v)) else ""))
	var _f61 = func():
		var c_5 = L_GameDread.payTithe()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("You pay the Old Shrine " + J.s(c_5)) + " gold. The town breathes easier."), "c": "ok"} if (c_5 is Array or c_5 is Dictionary or (c_5 and c_5 == c_5)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("You pay the Old Shrine " + J.s(c_5)) + " gold. The town breathes easier."), "c": "ok"} if (c_5 is Array or c_5 is Dictionary or (c_5 and c_5 == c_5)) else null))
	var _f62 = func():
		L_GameDread.standWatch()
	var _f63 = func(k_36 = null):
		var o = L_GamePantheon.callGodOmen((k_36 if (k_36 is Array or k_36 is Dictionary or (k_36 and k_36 == k_36)) else null))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("Your god calls tomorrow's omen: " + J.s(J.g(J.gi(L_GameGateRules.OMENS, o), "name"))) + "."), "c": "ok"} if (o is Array or o is Dictionary or (o and o == o)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("Your god calls tomorrow's omen: " + J.s(J.g(J.gi(L_GameGateRules.OMENS, o), "name"))) + "."), "c": "ok"} if (o is Array or o is Dictionary or (o and o == o)) else null))
	var _f64 = func():
		var o_1 = L_GamePantheon.wardOmen()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("You ward off tomorrow's " + J.s(J.g(J.gi(L_GameGateRules.OMENS, o_1), "name"))) + "."), "c": "ok"} if (o_1 is Array or o_1 is Dictionary or (o_1 and o_1 == o_1)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("You ward off tomorrow's " + J.s(J.g(J.gi(L_GameGateRules.OMENS, o_1), "name"))) + "."), "c": "ok"} if (o_1 is Array or o_1 is Dictionary or (o_1 and o_1 == o_1)) else null))
	var _f65 = func(k_37 = null):
		if J.t(L_GamePhyl.takeForm(k_37)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (("You take the form of the " + J.s(J.g(J.gi(L_GamePhyl.FORMS, k_37), "name"))) + "."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (("You take the form of the " + J.s(J.g(J.gi(L_GamePhyl.FORMS, k_37), "name"))) + "."), "c": "ok"})
			pass
	var _f66 = func(k_38 = null):
		var x_2 = J.gi(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else []), J.n(k_38))
		if ((x_2 is Array or x_2 is Dictionary or (x_2 and x_2 == x_2)) and J.t(L_GameGarden.plant(J.n(k_38)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (J.s(J.g((x_2.get("c") if x_2 is Dictionary else J.g(x_2, "c")), "name")) + " is planted in the grave garden."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (J.s(J.g((x_2.get("c") if x_2 is Dictionary else J.g(x_2, "c")), "name")) + " is planted in the grave garden."), "c": "ok"})
			pass
	var _f67 = func(k_39 = null):
		var _d68 = J.mc_split(k_39, "|")
		var i_3 = (_d68[0] if _d68 is Array and _d68.size() > 0 else J.gi(_d68, 0.0))
		var f = (_d68[1] if _d68 is Array and _d68.size() > 1 else J.gi(_d68, 1.0))
		if J.t(L_GameGarden.fertilize(J.n(i_3), f)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (("The plot takes the " + J.s(J.gi({"meal": "Bone Meal", "salt": "Grave Salt", "blood": "Blood Soil", "moon": "Moonlit Water", "ess": "Soul Essence", "gsalt": "grain-salt"}, f))) + "."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (("The plot takes the " + J.s(J.gi({"meal": "Bone Meal", "salt": "Grave Salt", "blood": "Blood Soil", "moon": "Moonlit Water", "ess": "Soul Essence", "gsalt": "grain-salt"}, f))) + "."), "c": "ok"})
			pass
	var _f69 = func(k_40 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsel"] = (null if J.eq((L_UiIcons.ui.get("gsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gsel")), J.n(k_40)) else J.n(k_40))
		else: J.sk(L_UiIcons.ui, "gsel", (null if J.eq((L_UiIcons.ui.get("gsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gsel")), J.n(k_40)) else J.n(k_40)))
	var _f70 = func(k_41 = null):
		var i_4 = J.mc_indexOf(k_41, "|")
		var n_2 = J.mc_slice(k_41, J.add(i_4, 1.0))
		if J.t(L_GameGarden.graft(J.n(J.mc_slice(k_41, 0.0, i_4)), n_2)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsel"] = null
			else: J.sk(L_UiIcons.ui, "gsel", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (("The body takes a graft of " + J.s(n_2)) + "."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (("The body takes a graft of " + J.s(n_2)) + "."), "c": "ok"})
			pass
	var _f71 = func(k_42 = null):
		var r_2 = L_GameGarden.gardenRaise(J.n(k_42))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": ((("The garden gives it back: " + J.s((r_2.get("minion") if r_2 is Dictionary else J.g(r_2, "minion")))) + ".") if J.t((r_2.get("ok") if r_2 is Dictionary else J.g(r_2, "ok"))) else ((r_2.get("m") if r_2 is Dictionary else J.g(r_2, "m")) if J.t((r_2.get("m") if r_2 is Dictionary else J.g(r_2, "m"))) else "It does not answer. The plot is empty.")), "c": ("ok" if J.t((r_2.get("ok") if r_2 is Dictionary else J.g(r_2, "ok"))) else "bad")} if (r_2 is Array or r_2 is Dictionary or (r_2 and r_2 == r_2)) else {"mk": 1.0, "m": "Your army and the Reserve are full.", "c": "bad"})
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": ((("The garden gives it back: " + J.s((r_2.get("minion") if r_2 is Dictionary else J.g(r_2, "minion")))) + ".") if J.t((r_2.get("ok") if r_2 is Dictionary else J.g(r_2, "ok"))) else ((r_2.get("m") if r_2 is Dictionary else J.g(r_2, "m")) if J.t((r_2.get("m") if r_2 is Dictionary else J.g(r_2, "m"))) else "It does not answer. The plot is empty.")), "c": ("ok" if J.t((r_2.get("ok") if r_2 is Dictionary else J.g(r_2, "ok"))) else "bad")} if (r_2 is Array or r_2 is Dictionary or (r_2 and r_2 == r_2)) else {"mk": 1.0, "m": "Your army and the Reserve are full.", "c": "bad"}))
	var _f72 = func():
		var c_6 = (L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand"))
		if ((c_6 is Array or c_6 is Dictionary or (c_6 and c_6 == c_6)) and J.t(L_GameAppr.apprRecruit())):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (J.s((c_6.get("n") if c_6 is Dictionary else J.g(c_6, "n"))) + " is your apprentice now."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (J.s((c_6.get("n") if c_6 is Dictionary else J.g(c_6, "n"))) + " is your apprentice now."), "c": "ok"})
			pass
	var _f73 = func(k_43 = null):
		L_GameSpokes.spkPitTake((k_43 is String and k_43 == "1"))
	var _f74 = func(k_44 = null):
		var _d75 = J.mc_split(k_44, "|")
		var i_5 = (_d75[0] if _d75 is Array and _d75.size() > 0 else J.gi(_d75, 0.0))
		var t = (_d75[1] if _d75 is Array and _d75.size() > 1 else J.gi(_d75, 1.0))
		var x_3 = (_d75[2] if _d75 is Array and _d75.size() > 2 else J.gi(_d75, 2.0))
		if J.t(L_GameAppr.apprSet(J.n(i_5), t, ({"di": J.n(x_3)} if ((t is String and t == "farm") or (t is String and t == "exp")) else ({"kind": x_3} if (t is String and t == "study") else {})))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["apsel"] = null
			else: J.sk(L_UiIcons.ui, "apsel", null)
			pass
	var _f76 = func(k_45 = null):
		var _d77 = J.mc_split(k_45, "|")
		var i_6 = (_d77[0] if _d77 is Array and _d77.size() > 0 else J.gi(_d77, 0.0))
		var p = (_d77[1] if _d77 is Array and _d77.size() > 1 else J.gi(_d77, 1.0))
		if J.t(L_GameAppr.apprOrdain(J.n(i_6), p)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (J.s(J.g(J.gi(L_GameAppr.apprL(), J.n(i_6)), "n")) + " is ordained."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (J.s(J.g(J.gi(L_GameAppr.apprL(), J.n(i_6)), "n")) + " is ordained."), "c": "ok"})
			pass
	var _f78 = func(k_46 = null):
		L_GameAppr.apprHeirPick(J.n(k_46))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
	var _f79 = func(k_47 = null):
		L_GameSpirit.castSpell(J.n(k_47))
	var _f80 = func(k_48 = null):
		if J.t(L_GameSpirit.spellSlot(k_48)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["spk"] = null
			else: J.sk(L_UiIcons.ui, "spk", null)
			pass
	var _f81 = func(k_49 = null):
		L_GameSpirit.spellUnslot(J.n(k_49))
	var _f82 = func(k_50 = null):
		if J.t(L_GameSpirit.wispFree(k_50)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["spk"] = null
			else: J.sk(L_UiIcons.ui, "spk", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": "The spirit goes free as a wisp.", "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": "The spirit goes free as a wisp.", "c": "ok"})
			pass
	var _f83 = func(k_51 = null):
		if J.t(L_GameSpirit.bossCall(k_51)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (J.s(k_51) + "'s spirit answers the Ledger."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (J.s(k_51) + "'s spirit answers the Ledger."), "c": "ok"})
			pass
	var _f84 = func(k_52 = null):
		var u = J.n(k_52)
		var _f85 = func(x_4 = null):
			var _f86 = func(m_1 = null):
				return J.eq((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), x_4)
			return J.mc_some(L_GamePit.pitPool(), _f86)
		var L_ = J.mc_filter(((L_UiIcons.ui.get("pitSel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitSel")) if J.t((L_UiIcons.ui.get("pitSel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitSel"))) else []), _f85)
		var _f87 = func(x_5 = null):
			return (not J.eq(x_5, u))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["pitSel"] = (J.mc_filter(L_, _f87) if J.mc_includes(L_, u) else J.mc_slice(J.mc_concat(L_, [u]), (-J.n(L_GamePit.pitOppSize(L_GamePit.pitOpp())))))
		else: J.sk(L_UiIcons.ui, "pitSel", (J.mc_filter(L_, _f87) if J.mc_includes(L_, u) else J.mc_slice(J.mc_concat(L_, [u]), (-J.n(L_GamePit.pitOppSize(L_GamePit.pitOpp()))))))
	var _f88 = func(k_53 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["pitTac"] = (k_53 if J.t(J.gi(L_GamePit.PIT_TAC, k_53)) else "none")
		else: J.sk(L_UiIcons.ui, "pitTac", (k_53 if J.t(J.gi(L_GamePit.PIT_TAC, k_53)) else "none"))
	var _f89 = func():
		if J.t(L_GameFights.pitStepStart(((L_UiIcons.ui.get("pitSel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitSel")) if J.t((L_UiIcons.ui.get("pitSel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitSel"))) else []), J.m_floor((J.n((J.g(L_GameData.S, "gold") if J.t(J.g(L_GameData.S, "gold")) else 0.0)) * J.n(((L_UiIcons.ui.get("pitBet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitBet")) if J.mc_includes([0.0, 0.05, 0.1], (L_UiIcons.ui.get("pitBet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitBet"))) else 0.0)))))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["pitSel"] = []
			else: J.sk(L_UiIcons.ui, "pitSel", [])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = null
			else: J.sk(L_UiIcons.ui, "msg", null)
			pass
	var _f90 = func(k_54 = null):
		L_GameFights.pitStep(k_54)
	var _f91 = func():
		L_GameFights.pitStepAll()
	var _f92 = func(k_55 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["pitBet"] = J.n(k_55)
		else: J.sk(L_UiIcons.ui, "pitBet", J.n(k_55))
	var _f93 = func(k_56 = null):
		L_GamePit.pitExBet(J.n(k_56), J.m_floor((J.n((J.g(L_GameData.S, "gold") if J.t(J.g(L_GameData.S, "gold")) else 0.0)) * J.n(((L_UiIcons.ui.get("pitBet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitBet")) if J.mc_includes([0.05, 0.1], (L_UiIcons.ui.get("pitBet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitBet"))) else 0.05)))))
	var _f94 = func():
		L_GamePit.pitDecline()
	var _f95 = func():
		L_GameResearch.rsStudy()
	var _f96 = func(k_57 = null):
		L_GameMarks.mkRuneTo(k_57)
	var _f97 = func(k_58 = null):
		L_GameResearch.rsLearn(k_58)
	var _f98 = func(k_59 = null):
		var g_4 = L_GamePurse.psLens(J.n(k_59))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("The lens grinds " + J.s(k_59)) + " Rift Shards into ") + J.s(g_4)) + " research points."), "c": "ok"} if (g_4 is Array or g_4 is Dictionary or (g_4 and g_4 == g_4)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("The lens grinds " + J.s(k_59)) + " Rift Shards into ") + J.s(g_4)) + " research points."), "c": "ok"} if (g_4 is Array or g_4 is Dictionary or (g_4 and g_4 == g_4)) else null))
	var _f99 = func(k_60 = null):
		var _f100 = func(x_6 = null):
			return J.eq((x_6.get("uid") if x_6 is Dictionary else J.g(x_6, "uid")), J.n(k_60))
		var m_2 = J.mc_find(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f100)
		var n_3 = (L_GamePurse.psDrill(J.n(k_60)) if ((m_2 is Array or m_2 is Dictionary or (m_2 and m_2 == m_2)) and not J.t(L_GamePurse.psDrillWhy(J.n(k_60)))) else (-1.0))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((J.s((m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick"))) + " drills in the Charnel Yard") + ((((": +" + J.s(n_3)) + " level") + ("s" if J.gt(n_3, 1.0) else "")) if (n_3 is Array or n_3 is Dictionary or (n_3 and n_3 == n_3)) else "")) + "."), "c": "ok"} if J.ge(n_3, 0.0) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((J.s((m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick"))) + " drills in the Charnel Yard") + ((((": +" + J.s(n_3)) + " level") + ("s" if J.gt(n_3, 1.0) else "")) if (n_3 is Array or n_3 is Dictionary or (n_3 and n_3 == n_3)) else "")) + "."), "c": "ok"} if J.ge(n_3, 0.0) else null))
	var _f101 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": "The Embalmery packs a sack of grain-salt.", "c": "ok"} if J.t(L_GamePurse.psSaltMake()) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": "The Embalmery packs a sack of grain-salt.", "c": "ok"} if J.t(L_GamePurse.psSaltMake()) else null))
	var _f102 = func(k_61 = null):
		var _d103 = J.mc_split(k_61, ":")
		var i_7 = (_d103[0] if _d103 is Array and _d103.size() > 0 else J.gi(_d103, 0.0))
		var t_1 = (_d103[1] if _d103 is Array and _d103.size() > 1 else J.gi(_d103, 1.0))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("The " + J.s(J.g(J.gi(L_GameCrypt.CR_TRAP, t_1), "name"))) + " is set, half paid in Pit tokens."), "c": "ok"} if J.t(L_GamePurse.psTrap(J.n(i_7), t_1)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("The " + J.s(J.g(J.gi(L_GameCrypt.CR_TRAP, t_1), "name"))) + " is set, half paid in Pit tokens."), "c": "ok"} if J.t(L_GamePurse.psTrap(J.n(i_7), t_1)) else null))
	var _f104 = func():
		L_GamePurse.psDoor()
	var _f105 = func(k_62 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": "A spirit is laid to rest. Corruption -1.", "c": "ok"} if J.t(L_GamePurse.psRest(k_62)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": "A spirit is laid to rest. Corruption -1.", "c": "ok"} if J.t(L_GamePurse.psRest(k_62)) else null))
	var _f106 = func(k_63 = null):
		var e_1 = J.gi(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), J.n(k_63))
		if ((e_1 is Array or e_1 is Dictionary or (e_1 and e_1 == e_1)) and J.t(L_GamePurse.psRub(J.n(k_63)))):
			L_GamePlayer.notify((((("A headstone for " + J.s((e_1.get("nick") if e_1 is Dictionary else J.g(e_1, "nick")))) + ", tier ") + J.s((e_1.get("hs") if e_1 is Dictionary else J.g(e_1, "hs")))) + ", rubbed with a spirit of its kind."), "ok")
			pass
	var _f107 = func(k_64 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("Construct parts make a " + J.s(J.g(J.gi(L_GameBrew.BREWS, k_64), "name"))) + "."), "c": "ok"} if J.t(L_GamePurse.psCloth(k_64)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("Construct parts make a " + J.s(J.g(J.gi(L_GameBrew.BREWS, k_64), "name"))) + "."), "c": "ok"} if J.t(L_GamePurse.psCloth(k_64)) else null))
	var _f108 = func(k_65 = null):
		var got = L_GamePurse.psCv(k_65)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("The black market converts: you get " + J.s(got)) + "."), "c": "ok"} if (got is Array or got is Dictionary or (got and got == got)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("The black market converts: you get " + J.s(got)) + "."), "c": "ok"} if (got is Array or got is Dictionary or (got and got == got)) else null))
	var _f109 = func(k_66 = null):
		var _d110 = J.mc_split(k_66, "|")
		var sl = (_d110[0] if _d110 is Array and _d110.size() > 0 else J.gi(_d110, 0.0))
		var l_1 = (_d110[1] if _d110 is Array and _d110.size() > 1 else J.gi(_d110, 1.0))
		var it_1 = L_GamePurse.psAbyssForge(sl, l_1)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("Abyssal trophies forge " + J.s(J.g(J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id"))), "name"))) + ", ") + J.s(J.g(J.gi(L_GamePurse.ABYSS_LINE, l_1), "name"))) + "."), "c": "ok"} if (it_1 is Array or it_1 is Dictionary or (it_1 and it_1 == it_1)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("Abyssal trophies forge " + J.s(J.g(J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id"))), "name"))) + ", ") + J.s(J.g(J.gi(L_GamePurse.ABYSS_LINE, l_1), "name"))) + "."), "c": "ok"} if (it_1 is Array or it_1 is Dictionary or (it_1 and it_1 == it_1)) else null))
	var _f111 = func(k_67 = null):
		var it_2 = L_GamePurse.psDvForge(k_67)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("Delver seals forge " + J.s(J.g(J.gi(L_GameData.ITEM, (it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id"))), "name"))) + ", a Delver piece."), "c": "ok"} if (it_2 is Array or it_2 is Dictionary or (it_2 and it_2 == it_2)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("Delver seals forge " + J.s(J.g(J.gi(L_GameData.ITEM, (it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id"))), "name"))) + ", a Delver piece."), "c": "ok"} if (it_2 is Array or it_2 is Dictionary or (it_2 and it_2 == it_2)) else null))
	var _f112 = func(k_68 = null):
		var kind = L_GamePurse.psCut(J.n(k_68))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("The champion's body is cut into " + J.s(L_GamePurse.PS_CUT)) + " parts of ") + J.s(kind)) + "."), "c": "ok"} if (kind is Array or kind is Dictionary or (kind and kind == kind)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("The champion's body is cut into " + J.s(L_GamePurse.PS_CUT)) + " parts of ") + J.s(kind)) + "."), "c": "ok"} if (kind is Array or kind is Dictionary or (kind and kind == kind)) else null))
	var _f113 = func(k_69 = null):
		var _d114 = J.mc_split(k_69, "|")
		var u_1 = (_d114[0] if _d114 is Array and _d114.size() > 0 else J.gi(_d114, 0.0))
		var l_2 = (_d114[1] if _d114 is Array and _d114.size() > 1 else J.gi(_d114, 1.0))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": "The tournament's line is forged on.", "c": "ok"} if J.t(L_GamePurse.psHfApply(J.n(u_1), l_2)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": "The tournament's line is forged on.", "c": "ok"} if J.t(L_GamePurse.psHfApply(J.n(u_1), l_2)) else null))
	var _f115 = func(k_70 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfSel"] = (J.n(k_70) if J.t(J.n(k_70)) else null)
		else: J.sk(L_UiIcons.ui, "hfSel", (J.n(k_70) if J.t(J.n(k_70)) else null))
	var _f116 = func(k_71 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["crSel"] = J.n(k_71)
		else: J.sk(L_UiIcons.ui, "crSel", J.n(k_71))
	var _f117 = func(k_72 = null):
		L_GameCrypt.crAdd(k_72)
	var _f118 = func(k_73 = null):
		var _d119 = J.mc_split(J.s(k_73), ":")
		var i_8 = (_d119[0] if _d119 is Array and _d119.size() > 0 else J.gi(_d119, 0.0))
		var t_2 = (_d119[1] if _d119 is Array and _d119.size() > 1 else J.gi(_d119, 1.0))
		L_GameCrypt.crRetype(J.n(i_8), t_2)
	var _f120 = func(k_74 = null):
		var _d121 = J.mc_split(J.s(k_74), ":")
		var u_2 = (_d121[0] if _d121 is Array and _d121.size() > 0 else J.gi(_d121, 0.0))
		var i_9 = (_d121[1] if _d121 is Array and _d121.size() > 1 else J.gi(_d121, 1.0))
		L_GameCrypt.crPost(J.n(u_2), J.n(i_9))
	var _f122 = func(k_75 = null):
		var _d123 = J.mc_split(J.s(k_75), ":")
		var i_10 = (_d123[0] if _d123 is Array and _d123.size() > 0 else J.gi(_d123, 0.0))
		var t_3 = (_d123[1] if _d123 is Array and _d123.size() > 1 else J.gi(_d123, 1.0))
		L_GameCrypt.crTrap(J.n(i_10), t_3)
	var _f124 = func(k_76 = null):
		var _d125 = J.mc_split(J.s(k_76), ":")
		var i_11 = (_d125[0] if _d125 is Array and _d125.size() > 0 else J.gi(_d125, 0.0))
		var t_4 = (_d125[1] if _d125 is Array and _d125.size() > 1 else J.gi(_d125, 1.0))
		L_GameCrypt.crUntrap(J.n(i_11), t_4)
	var _f126 = func(k_77 = null):
		L_GameCrypt.crShare(J.n(k_77))
	var _f127 = func():
		L_GameCrypt.crDefault()
	var _f128 = func():
		L_GameCrypt.crWatch()
	var _f129 = func(k_78 = null):
		L_GameRuns.vitals(func(): L_GameScars.scarHeal(J.n(k_78)))   # a scar's change to the hero's top HP or mana moves the bars too
	var _f130 = func(k_79 = null):
		L_GameRuns.vitals(func(): L_GameScars.scarDeep(J.n(k_79)))   # a scar's change to the hero's top HP or mana moves the bars too
	var _f131 = func(k_80 = null):
		L_GameRuns.vitals(func(): L_GameScars.scarRit(J.n(k_80)))   # a scar's change to the hero's top HP or mana moves the bars too
	var _f132 = func(k_81 = null):
		L_GameRuns.vitals(func(): L_GameScars.scarReplace(J.n(k_81)))   # a scar's change to the hero's top HP or mana moves the bars too
	var _f133 = func():
		L_GameRuns.vitals(func(): L_GameScars.scarFade())
	var _f134 = func():
		var r_3 = L_GamePit.pitFight(((L_UiIcons.ui.get("pitSel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitSel")) if J.t((L_UiIcons.ui.get("pitSel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitSel"))) else []), (L_UiIcons.ui.get("pitTac") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitTac")), J.m_floor((J.n((J.g(L_GameData.S, "gold") if J.t(J.g(L_GameData.S, "gold")) else 0.0)) * J.n(((L_UiIcons.ui.get("pitBet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitBet")) if J.mc_includes([0.0, 0.05, 0.1], (L_UiIcons.ui.get("pitBet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pitBet"))) else 0.0)))))
		if (r_3 is Array or r_3 is Dictionary or (r_3 and r_3 == r_3)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["pitSel"] = []
			else: J.sk(L_UiIcons.ui, "pitSel", [])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = null
			else: J.sk(L_UiIcons.ui, "msg", null)
			pass
	var _f135 = func(k_82 = null):
		var _d136 = J.mc_split(k_82, "|")
		var u_3 = (_d136[0] if _d136 is Array and _d136.size() > 0 else J.gi(_d136, 0.0))
		var t_5 = (_d136[1] if _d136 is Array and _d136.size() > 1 else J.gi(_d136, 1.0))
		var nt = L_GamePit.pitReroll(J.n(u_3), J.n(t_5))
		if (nt is Array or nt is Dictionary or (nt and nt == nt)):
			L_GamePlayer.notify((("A new trait from the Pit: " + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, nt), "name"))) + "."), "ok")
			pass
	var _f137 = func(k_83 = null):
		var m_3 = L_GamePit.pitBody(J.n(k_83))
		if (m_3 is Array or m_3 is Dictionary or (m_3 and m_3 == m_3)):
			L_GamePlayer.notify((((J.s((m_3.get("nick") if m_3 is Dictionary else J.g(m_3, "nick"))) + ", a ") + J.s((m_3.get("kind") if m_3 is Dictionary else J.g(m_3, "kind")))) + " of the Pit, joins you."), "ok")
			pass
	var _f138 = func(k_84 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["spk"] = (null if J.eq((L_UiIcons.ui.get("spk") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "spk")), k_84) else k_84)
		else: J.sk(L_UiIcons.ui, "spk", (null if J.eq((L_UiIcons.ui.get("spk") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "spk")), k_84) else k_84))
	var _f139 = func(k_85 = null):
		var i_12 = J.mc_lastIndexOf(k_85, "|")
		if J.t(L_GameSpirit.soBind(J.mc_slice(k_85, 0.0, i_12), J.n(J.mc_slice(k_85, J.add(i_12, 1.0))))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["spk"] = null
			else: J.sk(L_UiIcons.ui, "spk", null)
			pass
	var _f140 = func(k_86 = null):
		if J.t(L_GameSpirit.soEmpower(J.n(k_86))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": "The socket drinks the essence.", "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": "The socket drinks the essence.", "c": "ok"})
			pass
	var _f141 = func():
		if J.t(L_GameWx.wxCall()):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": "Tomorrow's sky is called.", "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": "Tomorrow's sky is called.", "c": "ok"})
			pass
	var _f142 = func(k_87 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["apsel"] = (null if J.eq((L_UiIcons.ui.get("apsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "apsel")), k_87) else k_87)
		else: J.sk(L_UiIcons.ui, "apsel", (null if J.eq((L_UiIcons.ui.get("apsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "apsel")), k_87) else k_87))
	var _f143 = func(k_88 = null):
		var _d144 = J.mc_split(k_88, "|")
		var i_13 = (_d144[0] if _d144 is Array and _d144.size() > 0 else J.gi(_d144, 0.0))
		var u_4 = (_d144[1] if _d144 is Array and _d144.size() > 1 else J.gi(_d144, 1.0))
		var m_4 = L_GamePhasesTown.findMinion(J.n(u_4))
		if ((m_4 is Array or m_4 is Dictionary or (m_4 and m_4 == m_4)) and J.t(L_GameAppr.apprGive(J.n(i_13), J.n(u_4)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["apsel"] = null
			else: J.sk(L_UiIcons.ui, "apsel", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (((J.s((m_4.get("nick") if m_4 is Dictionary else J.g(m_4, "nick"))) + " now follows ") + J.s(J.g(J.gi(L_GameAppr.apprL(), J.n(i_13)), "n"))) + "."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (((J.s((m_4.get("nick") if m_4 is Dictionary else J.g(m_4, "nick"))) + " now follows ") + J.s(J.g(J.gi(L_GameAppr.apprL(), J.n(i_13)), "n"))) + "."), "c": "ok"})
			pass
	var _f145 = func(k_89 = null):
		var _d146 = J.mc_split(k_89, "|")
		var i_14 = (_d146[0] if _d146 is Array and _d146.size() > 0 else J.gi(_d146, 0.0))
		var u_5 = (_d146[1] if _d146 is Array and _d146.size() > 1 else J.gi(_d146, 1.0))
		if not J.t(L_GameAppr.apprTake(J.n(i_14), J.n(u_5))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": "Your army and the Reserve are full.", "c": "bad"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": "Your army and the Reserve are full.", "c": "bad"})
			pass
	var _f147 = func(k_90 = null):
		var a_6 = J.gi(L_GameAppr.apprL(), J.n(k_90))
		if ((a_6 is Array or a_6 is Dictionary or (a_6 and a_6 == a_6)) and J.t(L_GameAppr.apprGift(J.n(k_90)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (((J.s((a_6.get("n") if a_6 is Dictionary else J.g(a_6, "n"))) + " takes your gift. Loyalty ") + J.s((a_6.get("loy") if a_6 is Dictionary else J.g(a_6, "loy")))) + "."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (((J.s((a_6.get("n") if a_6 is Dictionary else J.g(a_6, "n"))) + " takes your gift. Loyalty ") + J.s((a_6.get("loy") if a_6 is Dictionary else J.g(a_6, "loy")))) + "."), "c": "ok"})
			pass
	var _f148 = func(k_91 = null):
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("apdis" + J.s(k_91)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("apdis" + J.s(k_91))
			else: J.sk(L_UiIcons.ui, "confirm", ("apdis" + J.s(k_91)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		L_GameAppr.apprDismiss(J.n(k_91))
	var _f149 = func(k_92 = null):
		var m_5 = L_GamePhasesTown.findMinion(J.n(k_92))
		if not (m_5 is Array or m_5 is Dictionary or (m_5 and m_5 == m_5)):
			return null
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("retire" + J.s(k_92)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("retire" + J.s(k_92))
			else: J.sk(L_UiIcons.ui, "confirm", ("retire" + J.s(k_92)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		var n_4 = (m_5.get("nick") if m_5 is Dictionary else J.g(m_5, "nick"))
		if J.t(L_GameLines.retire(J.n(k_92))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (((J.s(n_4) + " is retired into the line of ") + J.s(L_GameLines.lineKind(m_5))) + "."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (((J.s(n_4) + " is retired into the line of ") + J.s(L_GameLines.lineKind(m_5))) + "."), "c": "ok"})
			pass
	var _f150 = func(k_93 = null):
		var _o151 = L_UiArmy.wsSt()
		var _t152 = k_93
		if _o151 is Dictionary: _o151["s"] = _t152
		else: J.sk(_o151, "s", _t152)
	var _f153 = func(k_94 = null):
		var W = L_UiArmy.wsSt()
		var s_1 = ((W.get("s") if W is Dictionary else J.g(W, "s")) if J.t((W.get("s") if W is Dictionary else J.g(W, "s"))) else "fr")
		if ((W.get("r") if W is Dictionary else J.g(W, "r")) != null):
			var _f154 = func(x_7 = null):
				return J.eq((x_7.get("uid") if x_7 is Dictionary else J.g(x_7, "uid")), (W.get("r") if W is Dictionary else J.g(W, "r")))
			var m_6 = J.mc_find(L_GameWorkshop.consAll(), _f154)
			if ((m_6 is Array or m_6 is Dictionary or (m_6 and m_6 == m_6)) and J.t(L_GameWorkshop.replacePart((m_6.get("uid") if m_6 is Dictionary else J.g(m_6, "uid")), s_1, k_94))):
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (J.s((m_6.get("nick") if m_6 is Dictionary else J.g(m_6, "nick"))) + " takes the new part."), "c": "ok"}
				else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (J.s((m_6.get("nick") if m_6 is Dictionary else J.g(m_6, "nick"))) + " takes the new part."), "c": "ok"})
				pass
			else:
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": "That part cannot go in now.", "c": "bad"}
				else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": "That part cannot go in now.", "c": "bad"})
				pass
			return null
		J.si(W, s_1, ("" if J.eq(J.gi(W, s_1), k_94) else k_94))
		var i_15 = J.mc_indexOf(L_GameWorkshop.CONS_SLOTS, s_1)
		if (((J.t(J.gi(W, s_1)) and J.ge(i_15, 0.0)) and J.lt(i_15, 3.0)) and not J.t(J.gi(W, J.gi(L_GameWorkshop.CONS_SLOTS, J.add(i_15, 1.0))))):
			if W is Dictionary: W["s"] = J.gi(L_GameWorkshop.CONS_SLOTS, J.add(i_15, 1.0))
			else: J.sk(W, "s", J.gi(L_GameWorkshop.CONS_SLOTS, J.add(i_15, 1.0)))
			pass
	var _f155 = func(k_95 = null):
		if J.t(L_GameWorkshop.sewPart(k_95)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (("The trophies are sewn into a part: " + J.s(k_95)) + "."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (("The trophies are sewn into a part: " + J.s(k_95)) + "."), "c": "ok"})
			pass
	var _f156 = func(k_96 = null):
		var x_8 = J.gi(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else []), J.n(k_96))
		var n_5 = (J.g((x_8.get("c") if x_8 is Dictionary else J.g(x_8, "c")), "base") if J.t(((x_8.get("c") if x_8 is Dictionary else J.g(x_8, "c")) if (x_8 is Array or x_8 is Dictionary or (x_8 and x_8 == x_8)) else x_8)) else ((x_8.get("c") if x_8 is Dictionary else J.g(x_8, "c")) if (x_8 is Array or x_8 is Dictionary or (x_8 and x_8 == x_8)) else x_8))
		if J.t(L_GameWorkshop.cutPart(J.n(k_96))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (("The kept body is cut into parts: " + J.s(n_5)) + "."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (("The kept body is cut into parts: " + J.s(n_5)) + "."), "c": "ok"})
			pass
	var _f157 = func():
		var W_1 = L_UiArmy.wsSt()
		var m_7 = L_GameWorkshop.buildCons({"fr": (W_1.get("fr") if W_1 is Dictionary else J.g(W_1, "fr")), "ar": (W_1.get("ar") if W_1 is Dictionary else J.g(W_1, "ar")), "hd": (W_1.get("hd") if W_1 is Dictionary else J.g(W_1, "hd")), "co": ((W_1.get("co") if W_1 is Dictionary else J.g(W_1, "co")) if J.t((W_1.get("co") if W_1 is Dictionary else J.g(W_1, "co"))) else ""), "h2": ((W_1.get("h2") if W_1 is Dictionary else J.g(W_1, "h2")) if J.t((W_1.get("h2") if W_1 is Dictionary else J.g(W_1, "h2"))) else null)})
		if (m_7 is Array or m_7 is Dictionary or (m_7 and m_7 == m_7)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ws"] = {"s": "fr"}
			else: J.sk(L_UiIcons.ui, "ws", {"s": "fr"})
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (J.s((m_7.get("nick") if m_7 is Dictionary else J.g(m_7, "nick"))) + " stands up in the Workshop."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (J.s((m_7.get("nick") if m_7 is Dictionary else J.g(m_7, "nick"))) + " stands up in the Workshop."), "c": "ok"})
			pass
	var _f158 = func(k_97 = null):
		var a_7 = J.mc_split(J.s(k_97), "|")
		var _f159 = func(x_9 = null):
			return J.eq((x_9.get("uid") if x_9 is Dictionary else J.g(x_9, "uid")), J.n((a_7[0] if a_7 is Array and a_7.size() > 0 else J.gi(a_7, 0.0))))
		var m_8 = J.mc_find(((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken")) if J.t((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken"))) else []), _f159)
		if J.t(L_GameWorkshop.repairCons(J.n((a_7[0] if a_7 is Array and a_7.size() > 0 else J.gi(a_7, 0.0))), J.eq((a_7[1] if a_7 is Array and a_7.size() > 1 else J.gi(a_7, 1.0)), "o"))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (J.s((m_8.get("nick") if m_8 is Dictionary else J.g(m_8, "nick"))) + " is mended."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (J.s((m_8.get("nick") if m_8 is Dictionary else J.g(m_8, "nick"))) + " is mended."), "c": "ok"})
			pass
		else:
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": "Not now: the gold, the dust or a place for it is missing.", "c": "bad"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": "Not now: the gold, the dust or a place for it is missing.", "c": "bad"})
			pass
	var _f160 = func(k_98 = null):
		var W_2 = L_UiArmy.wsSt()
		if ((k_98 is String and k_98 == "") or J.eq((W_2.get("r") if W_2 is Dictionary else J.g(W_2, "r")), J.n(k_98))):
			J.del(W_2, "r")
			if W_2 is Dictionary: W_2["s"] = "fr"
			else: J.sk(W_2, "s", "fr")
			pass
		else:
			if W_2 is Dictionary: W_2["r"] = J.n(k_98)
			else: J.sk(W_2, "r", J.n(k_98))
			var _f161 = func(x_10 = null):
				return J.eq((x_10.get("uid") if x_10 is Dictionary else J.g(x_10, "uid")), J.n(k_98))
			var m_9 = J.mc_find(L_GameWorkshop.consAll(), _f161)
			var _f162 = func(e_2 = null):
				var _t163 = L_GameWorkshop.evoOpen(m_9, e_2)
				return ((not J.t(J.gi((m_9.get("cons") if m_9 is Dictionary else J.g(m_9, "cons")), e_2))) if (_t163 is Array or _t163 is Dictionary or (_t163 and _t163 == _t163)) else _t163)
			var _t164 = (J.mc_find(L_GameWorkshop.CONS_EVO_IDS, _f162) if (m_9 is Array or m_9 is Dictionary or (m_9 and m_9 == m_9)) else m_9)
			if W_2 is Dictionary: W_2["s"] = (_t164 if (_t164 is Array or _t164 is Dictionary or (_t164 and _t164 == _t164)) else "hd")
			else: J.sk(W_2, "s", (_t164 if (_t164 is Array or _t164 is Dictionary or (_t164 and _t164 == _t164)) else "hd"))
			pass
	var _f165 = func(k_99 = null):
		if J.t(L_GamePhyl.phylBind(k_99)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (("Your soul is bound into " + J.s(J.g(J.gi(L_GamePhyl.VESSELS, k_99), "name"))) + "."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (("Your soul is bound into " + J.s(J.g(J.gi(L_GamePhyl.VESSELS, k_99), "name"))) + "."), "c": "ok"})
			pass
	var _f166 = func():
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "shatter")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "shatter"
			else: J.sk(L_UiIcons.ui, "confirm", "shatter")
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": "The phylactery is shattered. You are mortal again.", "c": "ok"} if J.t(L_GamePhyl.phylShatter()) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": "The phylactery is shattered. You are mortal again.", "c": "ok"} if J.t(L_GamePhyl.phylShatter()) else null))
	var _f167 = func(k_100 = null):
		var m_10 = L_GamePhyl.hungerAnswer((k_100 is String and k_100 == "feed"))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": m_10, "c": ("bad" if (k_100 is String and k_100 == "feed") else "ok")} if (m_10 is Array or m_10 is Dictionary or (m_10 and m_10 == m_10)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": m_10, "c": ("bad" if (k_100 is String and k_100 == "feed") else "ok")} if (m_10 is Array or m_10 is Dictionary or (m_10 and m_10 == m_10)) else null))
	var _f168 = func():
		var id = L_GameTown2.callOmen()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("The Temple calls a new omen: " + J.s(J.g(J.gi(L_GameGateRules.OMENS, id), "name"))) + "."), "c": "ok"} if (id is Array or id is Dictionary or (id and id == id)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("The Temple calls a new omen: " + J.s(J.g(J.gi(L_GameGateRules.OMENS, id), "name"))) + "."), "c": "ok"} if (id is Array or id is Dictionary or (id and id == id)) else null))
	var _f169 = func(k_101 = null):
		var B = J.gi(L_GameBrew.BREWS, k_101)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": ((("You brew " + J.s((B.get("name") if B is Dictionary else J.g(B, "name")))) + ".") + (" It is on your belt." if J.t((B.get("belt") if B is Dictionary else J.g(B, "belt"))) else " It waits in your stash.")), "c": "ok"} if J.t(L_GameBrew.brewIt(k_101)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": ((("You brew " + J.s((B.get("name") if B is Dictionary else J.g(B, "name")))) + ".") + (" It is on your belt." if J.t((B.get("belt") if B is Dictionary else J.g(B, "belt"))) else " It waits in your stash.")), "c": "ok"} if J.t(L_GameBrew.brewIt(k_101)) else null))
	var _f170 = func(k_102 = null):
		var a_8 = J.mc_split(k_102, "|")
		L_GameBrew.prepSet((a_8[0] if a_8 is Array and a_8.size() > 0 else J.gi(a_8, 0.0)), ((a_8[1] if a_8 is Array and a_8.size() > 1 else J.gi(a_8, 1.0)) if J.t((a_8[1] if a_8 is Array and a_8.size() > 1 else J.gi(a_8, 1.0))) else null))
	var _f171 = func(k_103 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("The charm burns down. The next siege comes " + J.s(L_GameBrew.QUIET_DAYS)) + " days later."), "c": "ok"} if J.t(L_GameBrew.useCharm(k_103)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("The charm burns down. The next siege comes " + J.s(L_GameBrew.QUIET_DAYS)) + " days later."), "c": "ok"} if J.t(L_GameBrew.useCharm(k_103)) else null))
	var _f172 = func(k_104 = null):
		var p_1 = L_GameBrew.commFill(J.n(k_104))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("Commission filled: +" + J.s((p_1.get("g") if p_1 is Dictionary else J.g(p_1, "g")))) + " gold and +") + J.s((p_1.get("d") if p_1 is Dictionary else J.g(p_1, "d")))) + " bone dust."), "c": "ok"} if (p_1 is Array or p_1 is Dictionary or (p_1 and p_1 == p_1)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("Commission filled: +" + J.s((p_1.get("g") if p_1 is Dictionary else J.g(p_1, "g")))) + " gold and +") + J.s((p_1.get("d") if p_1 is Dictionary else J.g(p_1, "d")))) + " bone dust."), "c": "ok"} if (p_1 is Array or p_1 is Dictionary or (p_1 and p_1 == p_1)) else null))
	var _f173 = func(k_105 = null):
		var a_9 = J.mc_split(k_105, "|")
		var got_1 = L_GameBrew.bmTrade((a_9[0] if a_9 is Array and a_9.size() > 0 else J.gi(a_9, 0.0)), (a_9[1] if a_9 is Array and a_9.size() > 1 else J.gi(a_9, 1.0)))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("The black market deals: you get " + J.s(got_1)) + "."), "c": "ok"} if (got_1 is Array or got_1 is Dictionary or (got_1 and got_1 == got_1)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("The black market deals: you get " + J.s(got_1)) + "."), "c": "ok"} if (got_1 is Array or got_1 is Dictionary or (got_1 and got_1 == got_1)) else null))
	var _f174 = func(k_106 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("You brew a " + J.s(J.g(J.gi(L_GameSkillsMarket.POTIONS, k_106), "name"))) + " from four trophies."), "c": "ok"} if J.t(L_GameSkillsMarket.brew(k_106)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("You brew a " + J.s(J.g(J.gi(L_GameSkillsMarket.POTIONS, k_106), "name"))) + " from four trophies."), "c": "ok"} if J.t(L_GameSkillsMarket.brew(k_106)) else null))
	var _f175 = func(k_107 = null):
		if not J.t(vowAsk("raise")):
			L_GameRuns.tryRaise(k_107, true)
			pass
	var _f176 = func():
		if not J.t(vowAsk("raise")):
			if J.t(L_Screens.raise_reserve_n()): L_Screens.raise_reserve()   # B7: a full army: every body to the Reserve
			else: L_GameRuns.raiseBest()
			pass
	var _f177 = func(k_108 = null):
		if not J.t(vowAsk("raise")):
			L_GameRuns.tryRaise(k_108, false, true)
			pass
	var _f178 = func(k_109 = null):
		if not J.t(vowAsk("raise")):
			L_GameRuns.tryRaise(k_109, true, true)
			pass
	var _f179 = func(k_110 = null):
		var a_10 = J.mc_split(k_110, "|")
		L_GameSkillsMarket.chooseMark(J.n((a_10[0] if a_10 is Array and a_10.size() > 0 else J.gi(a_10, 0.0))), (a_10[1] if a_10 is Array and a_10.size() > 1 else J.gi(a_10, 1.0)))
	var _f180 = func(k_111 = null):
		L_GamePhasesTown.toReserve(J.n(k_111))
	var _f181 = func(k_112 = null):
		L_GamePhasesTown.toArmy(J.n(k_112))
	var _f182 = func(k_113 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["swap"] = (null if J.eq((L_UiIcons.ui.get("swap") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "swap")), J.n(k_113)) else J.n(k_113))
		else: J.sk(L_UiIcons.ui, "swap", (null if J.eq((L_UiIcons.ui.get("swap") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "swap")), J.n(k_113)) else J.n(k_113)))
	var _f183 = func(k_114 = null):
		var a_11 = J.mc_split(k_114, "|")
		if J.t(L_GamePhasesTown.swapReserve(J.n((a_11[0] if a_11 is Array and a_11.size() > 0 else J.gi(a_11, 0.0))), J.n((a_11[1] if a_11 is Array and a_11.size() > 1 else J.gi(a_11, 1.0))))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["swap"] = null
			else: J.sk(L_UiIcons.ui, "swap", null)
			pass
	var _f184 = func(k_115 = null):
		L_GamePhasesTown.sortReserve(k_115)
	var _f185 = func(k_116 = null):
		L_GamePhasesTown.fromGate(J.n(k_116), "army")
	var _f186 = func(k_117 = null):
		L_GamePhasesTown.fromGate(J.n(k_117), "reserve")
	var _f187 = func(k_118 = null):
		L_GameGateRules.resolveEvent(k_118)
	var _f188 = func(k_119 = null):
		L_GameRuns.descend(k_119)
	var _f189 = func(k_120 = null):
		L_GameFaithStory.command(k_120)
	var _f190 = func(k_121 = null):
		L_GameExp.rally(k_121)
	var _f191 = func(k_122 = null):
		var a_12 = J.mc_split(J.s(k_122), "|")
		L_GameArmy.craftCharm((a_12[0] if a_12 is Array and a_12.size() > 0 else J.gi(a_12, 0.0)), J.eq((a_12[1] if a_12 is Array and a_12.size() > 1 else J.gi(a_12, 1.0)), "p"))
	var _f192 = func(k_123 = null):
		var a_13 = J.mc_split(J.s(k_123), "|")
		L_GameArmy.chooseMSpec(J.n((a_13[0] if a_13 is Array and a_13.size() > 0 else J.gi(a_13, 0.0))), (a_13[1] if a_13 is Array and a_13.size() > 1 else J.gi(a_13, 1.0)))
	var _f193 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["chAll"] = (not J.t((L_UiIcons.ui.get("chAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "chAll"))))
		else: J.sk(L_UiIcons.ui, "chAll", (not J.t((L_UiIcons.ui.get("chAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "chAll")))))
	var _f194 = func(v_1 = null):
		var a_14 = J.mc_split(J.s(v_1), "|")
		if ((float(a_14.size()) if a_14 is Array else J.length_(a_14)) < 2.0):
			return null
		if J.eq((a_14[1] if a_14 is Array and a_14.size() > 1 else J.gi(a_14, 1.0)), "x"):
			L_GameArmy.takeCharm(J.n((a_14[0] if a_14 is Array and a_14.size() > 0 else J.gi(a_14, 0.0))))
			pass
		else:
			L_GameArmy.giveCharm(J.n((a_14[0] if a_14 is Array and a_14.size() > 0 else J.gi(a_14, 0.0))), J.n((a_14[1] if a_14 is Array and a_14.size() > 1 else J.gi(a_14, 1.0))))
			pass
		L_GamePlayer.syncArmy()
	var _f195 = func():
		L_GameBuilds.useSgn()
	var _f196 = func(k_124 = null):
		if not J.t(L_GameRivalArc.wager((null if (k_124 is String and k_124 == "none") else J.n(k_124)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": "They will not take that one.", "c": "bad"}
			else: J.sk(L_UiIcons.ui, "msg", {"m": "They will not take that one.", "c": "bad"})
			pass
	var _f197 = func():
		L_GameRivalArc.startRivalGate()
	var _f198 = func():
		L_GameRivalArc.startReckoning()
	var _f199 = func(k_125 = null):
		L_GameRivalArc.arcEnd(k_125)
	var _f200 = func(k_126 = null):
		if not J.t(L_GameRivalArc.allyTrade(J.n(k_126))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": "They will not take that one.", "c": "bad"}
			else: J.sk(L_UiIcons.ui, "msg", {"m": "They will not take that one.", "c": "bad"})
			pass
	var _f201 = func(k_127 = null):
		var a_15 = J.mc_split(k_127, "|")
		L_GameFaithStory.chooseMod((a_15[0] if a_15 is Array and a_15.size() > 0 else J.gi(a_15, 0.0)), (a_15[1] if a_15 is Array and a_15.size() > 1 else J.gi(a_15, 1.0)))
	var _f202 = func(k_128 = null):
		var c_7 = L_GamePhasesTown.buildCost(k_128)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((((((J.s(J.g(J.gi(L_GamePhasesTown.BUILD, k_128), "name")) + " raised to level ") + J.s(L_GamePhasesTown.bl(k_128))) + " for ") + J.s((c_7[0] if c_7 is Array and c_7.size() > 0 else J.gi(c_7, 0.0)))) + " gold") + (((" and " + J.s((c_7[1] if c_7 is Array and c_7.size() > 1 else J.gi(c_7, 1.0)))) + " bone dust") if J.t((c_7[1] if c_7 is Array and c_7.size() > 1 else J.gi(c_7, 1.0))) else "")) + "."), "c": "ok"} if J.t(L_GamePhasesTown.build(k_128)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((((((J.s(J.g(J.gi(L_GamePhasesTown.BUILD, k_128), "name")) + " raised to level ") + J.s(L_GamePhasesTown.bl(k_128))) + " for ") + J.s((c_7[0] if c_7 is Array and c_7.size() > 0 else J.gi(c_7, 0.0)))) + " gold") + (((" and " + J.s((c_7[1] if c_7 is Array and c_7.size() > 1 else J.gi(c_7, 1.0)))) + " bone dust") if J.t((c_7[1] if c_7 is Array and c_7.size() > 1 else J.gi(c_7, 1.0))) else "")) + "."), "c": "ok"} if J.t(L_GamePhasesTown.build(k_128)) else null))
	var _f203 = func(k_129 = null):
		var r_4 = L_GamePhasesTown.claimBounty(J.n(k_129))
		if (r_4 is Array or r_4 is Dictionary or (r_4 and r_4 == r_4)):
			L_GamePlayer.notify((("Bounty claimed: " + J.s(r_4)) + "."), "ok")
			pass
	var _f204 = func(k_130 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["fuse"] = (null if J.eq((L_UiIcons.ui.get("fuse") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "fuse")), J.n(k_130)) else J.n(k_130))
		else: J.sk(L_UiIcons.ui, "fuse", (null if J.eq((L_UiIcons.ui.get("fuse") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "fuse")), J.n(k_130)) else J.n(k_130)))
	var _f205 = func(k_131 = null):
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("fu" + J.s(k_131)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("fu" + J.s(k_131))
			else: J.sk(L_UiIcons.ui, "confirm", ("fu" + J.s(k_131)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		var _t206 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "compounds") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
		var was = J.length_((_t206 if (_t206 is Array or _t206 is Dictionary or (_t206 and _t206 == _t206)) else []))
		var m_11 = L_GamePhasesTown.fuse((L_UiIcons.ui.get("fuse") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "fuse")), J.n(k_131))
		var nw = (J.gt(J.length_(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "compounds")), was) if (m_11 is Array or m_11 is Dictionary or (m_11 and m_11 == m_11)) else m_11)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["fuse"] = null
		else: J.sk(L_UiIcons.ui, "fuse", null)
		var _f207 = func(t_6 = null):
			return J.g(J.gi(L_GameSkillsMarket.TRAITS, t_6), "name")
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": ((((((("The pit closes over them. " + J.s((m_11.get("nick") if m_11 is Dictionary else J.g(m_11, "nick")))) + " climbs out at level ") + J.s((m_11.get("lvl") if m_11 is Dictionary else J.g(m_11, "lvl")))) + " with ") + J.mc_join(J.mc_map((m_11.get("traits") if m_11 is Dictionary else J.g(m_11, "traits")), _f207), ", ")) + ".") + (" Something new has formed in the pit." if (nw is Array or nw is Dictionary or (nw and nw == nw)) else "")), "c": "ok"} if (m_11 is Array or m_11 is Dictionary or (m_11 and m_11 == m_11)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": ((((((("The pit closes over them. " + J.s((m_11.get("nick") if m_11 is Dictionary else J.g(m_11, "nick")))) + " climbs out at level ") + J.s((m_11.get("lvl") if m_11 is Dictionary else J.g(m_11, "lvl")))) + " with ") + J.mc_join(J.mc_map((m_11.get("traits") if m_11 is Dictionary else J.g(m_11, "traits")), _f207), ", ")) + ".") + (" Something new has formed in the pit." if (nw is Array or nw is Dictionary or (nw and nw == nw)) else "")), "c": "ok"} if (m_11 is Array or m_11 is Dictionary or (m_11 and m_11 == m_11)) else null))
	var _f208 = func(k_132 = null):
		var _f209 = func(x_11 = null):
			return J.eq((x_11.get("u") if x_11 is Dictionary else J.g(x_11, "u")), J.n(k_132))
		var it_3 = J.mc_find((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f209)
		var nm = (J.g(J.gi(L_GameData.ITEM, (it_3.get("id") if it_3 is Dictionary else J.g(it_3, "id"))), "name") if (it_3 is Array or it_3 is Dictionary or (it_3 and it_3 == it_3)) else it_3)
		var n_6 = L_GamePhasesTown.salvage(J.n(k_132))
		if (n_6 is Array or n_6 is Dictionary or (n_6 and n_6 == n_6)):
			J.fcall(L_Scenes.sfx, ["fail"])
			pass
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("Salvaged " + J.s(nm)) + " into ") + J.s(n_6)) + " bone dust."), "c": "ok"} if (n_6 is Array or n_6 is Dictionary or (n_6 and n_6 == n_6)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("Salvaged " + J.s(nm)) + " into ") + J.s(n_6)) + " bone dust."), "c": "ok"} if (n_6 is Array or n_6 is Dictionary or (n_6 and n_6 == n_6)) else null))
	var _f210 = func():
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "sjunk")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "sjunk"
			else: J.sk(L_UiIcons.ui, "confirm", "sjunk")
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		var r_5 = L_GamePhasesTown.salvageJunk()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((((("Salvaged " + J.s((r_5.get("n") if r_5 is Dictionary else J.g(r_5, "n")))) + " piece") + ("s" if J.gt((r_5.get("n") if r_5 is Dictionary else J.g(r_5, "n")), 1.0) else "")) + " of junk into ") + J.s((r_5.get("d") if r_5 is Dictionary else J.g(r_5, "d")))) + " bone dust."), "c": "ok"} if ((r_5 is Array or r_5 is Dictionary or (r_5 and r_5 == r_5)) and J.t((r_5.get("n") if r_5 is Dictionary else J.g(r_5, "n")))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((((("Salvaged " + J.s((r_5.get("n") if r_5 is Dictionary else J.g(r_5, "n")))) + " piece") + ("s" if J.gt((r_5.get("n") if r_5 is Dictionary else J.g(r_5, "n")), 1.0) else "")) + " of junk into ") + J.s((r_5.get("d") if r_5 is Dictionary else J.g(r_5, "d")))) + " bone dust."), "c": "ok"} if ((r_5 is Array or r_5 is Dictionary or (r_5 and r_5 == r_5)) and J.t((r_5.get("n") if r_5 is Dictionary else J.g(r_5, "n")))) else null))
	var _f211 = func(k_133 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ench"] = (null if J.eq((L_UiIcons.ui.get("ench") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ench")), J.n(k_133)) else J.n(k_133))
		else: J.sk(L_UiIcons.ui, "ench", (null if J.eq((L_UiIcons.ui.get("ench") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ench")), J.n(k_133)) else J.n(k_133)))
	var _f212 = func(k_134 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = k_134
		else: J.sk(L_UiIcons.ui, "cx", k_134)
		if (k_134 is String and k_134 == "ask"):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxp"] = null
			else: J.sk(L_UiIcons.ui, "cxp", null)
			pass
	var _f213 = func(v_2 = null):
		var _d214 = J.mc_split(J.s(v_2), "|")
		var i_16 = (_d214[0] if _d214 is Array and _d214.size() > 0 else J.gi(_d214, 0.0))
		var k_135 = (_d214[1] if _d214 is Array and _d214.size() > 1 else J.gi(_d214, 1.0))
		var _f215 = func(x_12 = null):
			return J.eq((x_12[0] if x_12 is Array and x_12.size() > 0 else J.gi(x_12, 0.0)), k_135)
		if (J.t(J.gi(L_UiCodex.CX_PATHS, J.n(i_16))) and J.mc_some(J.gi(J.gi(L_UiCodex.CX_PATHS, J.n(i_16)), 1.0), _f215)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxp"] = J.n(i_16)
			else: J.sk(L_UiIcons.ui, "cxp", J.n(i_16))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = k_135
			else: J.sk(L_UiIcons.ui, "cx", k_135)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = ""
			else: J.sk(L_UiIcons.ui, "cxq", "")
			pass
	var _f216 = func(k_136 = null):
		var it_4 = L_GameRuns.findItem(J.n(k_136))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (J.s(J.g(J.gi(L_GameData.ITEM, (it_4.get("id") if it_4 is Dictionary else J.g(it_4, "id"))), "name")) + " gains a bonus line."), "c": "ok"} if J.t(L_GamePhasesTown.enchant(J.n(k_136), (-1.0))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (J.s(J.g(J.gi(L_GameData.ITEM, (it_4.get("id") if it_4 is Dictionary else J.g(it_4, "id"))), "name")) + " gains a bonus line."), "c": "ok"} if J.t(L_GamePhasesTown.enchant(J.n(k_136), (-1.0))) else null))
	var _f217 = func(k_137 = null):
		var a_16 = J.mc_split(k_137, "|")
		var it_5 = L_GameRuns.findItem(J.n((a_16[0] if a_16 is Array and a_16.size() > 0 else J.gi(a_16, 0.0))))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("Tempered a line on " + J.s(J.g(J.gi(L_GameData.ITEM, (it_5.get("id") if it_5 is Dictionary else J.g(it_5, "id"))), "name"))) + "."), "c": "ok"} if J.t(L_GamePhasesTown.temper(J.n((a_16[0] if a_16 is Array and a_16.size() > 0 else J.gi(a_16, 0.0))), J.n((a_16[1] if a_16 is Array and a_16.size() > 1 else J.gi(a_16, 1.0))), (a_16[2] if a_16 is Array and a_16.size() > 2 else J.gi(a_16, 2.0)))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("Tempered a line on " + J.s(J.g(J.gi(L_GameData.ITEM, (it_5.get("id") if it_5 is Dictionary else J.g(it_5, "id"))), "name"))) + "."), "c": "ok"} if J.t(L_GamePhasesTown.temper(J.n((a_16[0] if a_16 is Array and a_16.size() > 0 else J.gi(a_16, 0.0))), J.n((a_16[1] if a_16 is Array and a_16.size() > 1 else J.gi(a_16, 1.0))), (a_16[2] if a_16 is Array and a_16.size() > 2 else J.gi(a_16, 2.0)))) else null))
	var _f218 = func(k_138 = null):
		var a_17 = J.mc_split(k_138, "|")
		var it_6 = L_GameRuns.findItem(J.n((a_17[0] if a_17 is Array and a_17.size() > 0 else J.gi(a_17, 0.0))))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (("Re-rolled a line on " + J.s(J.g(J.gi(L_GameData.ITEM, (it_6.get("id") if it_6 is Dictionary else J.g(it_6, "id"))), "name"))) + "."), "c": "ok"} if J.t(L_GamePhasesTown.enchant(J.n((a_17[0] if a_17 is Array and a_17.size() > 0 else J.gi(a_17, 0.0))), J.n((a_17[1] if a_17 is Array and a_17.size() > 1 else J.gi(a_17, 1.0))))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (("Re-rolled a line on " + J.s(J.g(J.gi(L_GameData.ITEM, (it_6.get("id") if it_6 is Dictionary else J.g(it_6, "id"))), "name"))) + "."), "c": "ok"} if J.t(L_GamePhasesTown.enchant(J.n((a_17[0] if a_17 is Array and a_17.size() > 0 else J.gi(a_17, 0.0))), J.n((a_17[1] if a_17 is Array and a_17.size() > 1 else J.gi(a_17, 1.0))))) else null))
	var _f219 = func():
		if L_Scenes.MUSIC is Dictionary: L_Scenes.MUSIC["on"] = (not J.t((L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on"))))
		else: J.sk(L_Scenes.MUSIC, "on", (not J.t((L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on")))))
		if L_Scenes.MUSIC is Dictionary: L_Scenes.MUSIC["armed"] = true
		else: J.sk(L_Scenes.MUSIC, "armed", true)
		var _xs220 = J.exc_save()
		J.call_static("localStorage", "setItem", ["lotd-music", ("on" if J.t((L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on"))) else "off")])
		pass
		if J.exc != null:
			var _e_3 = J.exc_take()
			pass
		J.exc_restore(_xs220)
	var _f221 = func(k_139 = null):
		L_Scenes.musicSetVol(J.add((L_Scenes.MUSIC.get("vol") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "vol")), (J.n((J.n(k_139) if J.t(J.n(k_139)) else 0.0)) * 0.1)))
	var _f222 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = false
		else: J.sk(L_UiIcons.ui, "title", false)
	var _f223 = func(k_140 = null):
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("sl" + J.s(k_140)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("sl" + J.s(k_140))
			else: J.sk(L_UiIcons.ui, "confirm", ("sl" + J.s(k_140)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		if J.t(L_GamePlayer.slotLoad(J.n(k_140))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = false
			else: J.sk(L_UiIcons.ui, "title", false)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": (("Loaded slot " + J.s(k_140)) + "."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"m": (("Loaded slot " + J.s(k_140)) + "."), "c": "ok"})
			pass
	var _f224 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = false
		else: J.sk(L_UiIcons.ui, "title", false)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
		else: J.sk(L_UiIcons.ui, "tab", "settings")
		if (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "new"
			else: J.sk(L_UiIcons.ui, "confirm", "new")
			pass
	var _f225 = func(k_141 = null):
		var a_18 = J.mc_split(k_141, "|")
		if J.eq((a_18[0] if a_18 is Array and a_18.size() > 0 else J.gi(a_18, 0.0)), "size"):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["size"] = L_GameData.clamp_((J.n((a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0))) if J.t(J.n((a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0)))) else 0.0), (-1.0), 3.0)
			else: J.sk(L_Scenes.VIEW, "size", L_GameData.clamp_((J.n((a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0))) if J.t(J.n((a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0)))) else 0.0), (-1.0), 3.0))
			pass
		else:
			if (((J.eq((a_18[0] if a_18 is Array and a_18.size() > 0 else J.gi(a_18, 0.0)), "calm") or J.eq((a_18[0] if a_18 is Array and a_18.size() > 0 else J.gi(a_18, 0.0)), "hc")) or J.eq((a_18[0] if a_18 is Array and a_18.size() > 0 else J.gi(a_18, 0.0)), "nobg")) or J.eq((a_18[0] if a_18 is Array and a_18.size() > 0 else J.gi(a_18, 0.0)), "notitle")):
				J.si(L_Scenes.VIEW, (a_18[0] if a_18 is Array and a_18.size() > 0 else J.gi(a_18, 0.0)), (not J.t(J.gi(L_Scenes.VIEW, (a_18[0] if a_18 is Array and a_18.size() > 0 else J.gi(a_18, 0.0))))))
				pass
			else:
				if (J.eq((a_18[0] if a_18 is Array and a_18.size() > 0 else J.gi(a_18, 0.0)), "lang") and J.t(J.gi(L_Scenes.LANGS, (a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0))))):
					if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = (a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0))
					else: J.sk(L_Scenes.VIEW, "lang", (a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0)))
					pass
				else:
					if (J.eq((a_18[0] if a_18 is Array and a_18.size() > 0 else J.gi(a_18, 0.0)), "fx") and J.t(J.gi(L_Scenes.FX_MODES, (a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0))))):
						if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = (a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0))
						else: J.sk(L_Scenes.VIEW, "fx", (a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0)))
						pass
					else:
						if (J.eq((a_18[0] if a_18 is Array and a_18.size() > 0 else J.gi(a_18, 0.0)), "army") and (J.eq((a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0)), "grid") or J.eq((a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0)), "compact"))):
							if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = (a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0))
							else: J.sk(L_Scenes.VIEW, "army", (a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0)))
							pass
						else:
							if (J.eq((a_18[0] if a_18 is Array and a_18.size() > 0 else J.gi(a_18, 0.0)), "dawn") and J.mc_includes(["open", "btn", "off"], (a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0)))):
								if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["dawn"] = (a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0))
								else: J.sk(L_Scenes.VIEW, "dawn", (a_18[1] if a_18 is Array and a_18.size() > 1 else J.gi(a_18, 1.0)))
								pass
		L_UiView.saveView()
		L_UiView.applyView()
	var _f226 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"m": "Save file downloaded.", "c": "ok"} if J.t(L_UiView.downloadSave()) else {"m": "This browser would not create the file. Use a save code instead.", "c": "bad"})
		else: J.sk(L_UiIcons.ui, "msg", ({"m": "Save file downloaded.", "c": "ok"} if J.t(L_UiView.downloadSave()) else {"m": "This browser would not create the file. Use a save code instead.", "c": "bad"}))
	var _f227 = func():
		if not J.t((L_UiIcons.ui.get("file") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "file"))):
			return null
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "lf")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "lf"
			else: J.sk(L_UiIcons.ui, "confirm", "lf")
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		var ok = L_UiView.importText(J.g((L_UiIcons.ui.get("file") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "file")), "text"))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"m": (("Loaded " + J.s(J.g((L_UiIcons.ui.get("file") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "file")), "name"))) + "."), "c": "ok"} if (ok is Array or ok is Dictionary or (ok and ok == ok)) else {"m": (J.s(J.g((L_UiIcons.ui.get("file") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "file")), "name")) + " is not a valid save."), "c": "bad"})
		else: J.sk(L_UiIcons.ui, "msg", ({"m": (("Loaded " + J.s(J.g((L_UiIcons.ui.get("file") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "file")), "name"))) + "."), "c": "ok"} if (ok is Array or ok is Dictionary or (ok and ok == ok)) else {"m": (J.s(J.g((L_UiIcons.ui.get("file") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "file")), "name")) + " is not a valid save."), "c": "bad"}))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["file"] = null
		else: J.sk(L_UiIcons.ui, "file", null)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["exp"] = ""
		else: J.sk(L_UiIcons.ui, "exp", "")
	var _f228 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["file"] = null
		else: J.sk(L_UiIcons.ui, "file", null)
	var _f229 = func(k_142 = null):
		return L_UiPanels.goGoal(k_142)
	var _f230 = func(k_143 = null):
		if not J.mc_includes(["equip", "quest", "bounty", "goal"], k_143):
			return null
		if J.t(J.gi((L_Scenes.VIEW.get("fold") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fold")), k_143)):
			J.del((L_Scenes.VIEW.get("fold") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fold")), k_143)
			pass
		else:
			J.si((L_Scenes.VIEW.get("fold") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fold")), k_143, true)
			pass
		L_UiView.saveView()
	var _f231 = func(k_144 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["sort"] = (k_144 if J.t(J.gi(L_UiPanels.BAG_SORTS, k_144)) else "tier")
		else: J.sk(L_UiIcons.ui, "sort", (k_144 if J.t(J.gi(L_UiPanels.BAG_SORTS, k_144)) else "tier"))
	var _f232 = func(k_145 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mk"] = k_145
		else: J.sk(L_UiIcons.ui, "mk", k_145)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = null
		else: J.sk(L_UiIcons.ui, "msg", null)
	var _f233 = func():
		if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["blocked"] = false
		else: J.sk(L_GamePlayer.TAB, "blocked", false)
		if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["last"] = null
		else: J.sk(L_GamePlayer.TAB, "last", null)
		L_GamePlayer.loadGame()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
		else: J.sk(L_UiIcons.ui, "tab", "gates")
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = null
		else: J.sk(L_UiIcons.ui, "msg", null)
	var _f234 = func(k_146 = null):
		L_GamePhasesTown.lockItem(J.n(k_146))
	var _f235 = func(k_147 = null):
		L_GamePhasesTown.sortArmy(k_147)
	var _f236 = func(k_148 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mdet"] = (null if J.eq((L_UiIcons.ui.get("mdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mdet")), J.n(k_148)) else J.n(k_148))
		else: J.sk(L_UiIcons.ui, "mdet", (null if J.eq((L_UiIcons.ui.get("mdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mdet")), J.n(k_148)) else J.n(k_148)))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mtab"] = null
		else: J.sk(L_UiIcons.ui, "mtab", null)
	var _f237 = func(k_149 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mtab"] = (null if J.eq((L_UiIcons.ui.get("mtab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mtab")), k_149) else k_149)
		else: J.sk(L_UiIcons.ui, "mtab", (null if J.eq((L_UiIcons.ui.get("mtab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mtab")), k_149) else k_149))
	var _f238 = func(k_150 = null):
		L_GameGateRules.setRow(J.n(k_150))
	var _f239 = func(k_151 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["afr"] = ("" if (J.eq((L_UiIcons.ui.get("afr") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "afr")), k_151) or not J.t(J.gi(L_GameData.ROLES, k_151))) else k_151)
		else: J.sk(L_UiIcons.ui, "afr", ("" if (J.eq((L_UiIcons.ui.get("afr") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "afr")), k_151) or not J.t(J.gi(L_GameData.ROLES, k_151))) else k_151))
	var _f240 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["agb"] = (not J.t((L_UiIcons.ui.get("agb") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "agb"))))
		else: J.sk(L_UiIcons.ui, "agb", (not J.t((L_UiIcons.ui.get("agb") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "agb")))))
	var _f241 = func(k_152 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["asv"] = (k_152 if (J.gi(L_UiScreens.AV_SORTS, k_152) != null) else "")
		else: J.sk(L_UiIcons.ui, "asv", (k_152 if (J.gi(L_UiScreens.AV_SORTS, k_152) != null) else ""))
	var _f242 = func(k_153 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["aqt"] = k_153
		else: J.sk(L_UiIcons.ui, "aqt", k_153)
	var _f243 = func():
		if not (J.t(L_UiScreens.tabGo("war"))):
			L_UiScreens.tabGo("gates")
			pass
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = null
		else: J.sk(L_UiIcons.ui, "msg", null)
	var _f244 = func(k_154 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gdet"] = (null if J.eq((L_UiIcons.ui.get("gdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gdet")), J.n(k_154)) else J.n(k_154))
		else: J.sk(L_UiIcons.ui, "gdet", (null if J.eq((L_UiIcons.ui.get("gdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gdet")), J.n(k_154)) else J.n(k_154)))
	var pick_gate = func(k_g = null):   # B1: the gate looked at on the Gates page (gsel is the garden's plot under the graft)
		J.sk(L_UiIcons.ui, "gtsel", J.n(k_g))
	var pick_minion = func(k_u = null):   # B3: the minion whose card is open on the Army page
		J.sk(L_UiIcons.ui, "asel", J.n(k_u))
		for k_c in ["rename", "swap", "pick", "confirm"]:   # what was half done on the card before it
			J.sk(L_UiIcons.ui, k_c, null)
	var goto_minion = func(k_u = null):   # B3: from another page to a minion's card
		pick_minion.call(k_u)
		L_UiScreens.tabGo("army")
	var pick_second = func(k_u = null):   # B3: the Flesh Pit's second body; pressed again it steps back
		J.sk(L_UiIcons.ui, "fuse2", null if J.eq(J.g(L_UiIcons.ui, "fuse2"), J.n(k_u)) else J.n(k_u))
		J.sk(L_UiIcons.ui, "confirm", null)
	var pick_cons = func(k_u = null):   # B3: the construct looked at in the Workshop
		J.sk(L_UiIcons.ui, "wsopen", J.n(k_u))
		J.del(L_UiArmy.wsSt(), "r")
	var pick_plot = func(k_i = null):   # B3: the garden plot looked at
		J.sk(L_UiIcons.ui, "gplot", J.n(k_i))
		J.sk(L_UiIcons.ui, "gsel", null)
	var pick_good = func(k_m = null):   # B2: the good looked at on a market shelf ("section|key")
		var at := J.s(k_m).split("|")
		var mkp = J.g(L_UiIcons.ui, "mkp")
		if not (mkp is Dictionary): mkp = {}
		mkp[at[0]] = at[1] if at.size() > 1 else ""
		J.sk(L_UiIcons.ui, "mkp", mkp)
	var open_siege = func(_k_s = null):   # B2: the town's siege strip opened or shut
		J.sk(L_UiIcons.ui, "sgo", not J.t(J.g(L_UiIcons.ui, "sgo")))
	var _f245 = func(k_155 = null):
		if J.t(J.gi(L_UiTown.TP_PAGE, k_155)):
			J.mcall(ACTIONS, "tab", [J.gi(L_UiTown.TP_PAGE, k_155)])
			pass
		else:
			if (J.t(J.gi(L_GamePhasesTown.BUILD, k_155)) and J.t(L_GameTown2.bOpen(k_155))):
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bsel"] = k_155
				else: J.sk(L_UiIcons.ui, "bsel", k_155)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tlist"] = false
				else: J.sk(L_UiIcons.ui, "tlist", false)
				pass
	var _f246 = func():
		if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["tmap"] = ("plan" if J.eq((L_Scenes.VIEW.get("tmap") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "tmap")), "list") else "list")
		else: J.sk(L_Scenes.VIEW, "tmap", ("plan" if J.eq((L_Scenes.VIEW.get("tmap") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "tmap")), "list") else "list"))
		L_UiView.saveView()
	var _f247 = func(k_156 = null):
		if (k_156 is String and k_156 == "list"):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tlist"] = (not J.t((L_UiIcons.ui.get("tlist") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tlist"))))
			else: J.sk(L_UiIcons.ui, "tlist", (not J.t((L_UiIcons.ui.get("tlist") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tlist")))))
			pass
		else:
			if J.t(J.gi(L_GamePhasesTown.BUILD, k_156)):
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bsel"] = k_156
				else: J.sk(L_UiIcons.ui, "bsel", k_156)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tlist"] = false
				else: J.sk(L_UiIcons.ui, "tlist", false)
				pass
	var _f248 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["keys"] = (not J.t((L_UiIcons.ui.get("keys") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "keys"))))
		else: J.sk(L_UiIcons.ui, "keys", (not J.t((L_UiIcons.ui.get("keys") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "keys")))))
	var _f249 = func(k_157 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rename"] = J.n(k_157)
		else: J.sk(L_UiIcons.ui, "rename", J.n(k_157))
		var m_12 = L_GamePhasesTown.findMinion(J.n(k_157))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rn"] = ((m_12.get("nick") if m_12 is Dictionary else J.g(m_12, "nick")) if (m_12 is Array or m_12 is Dictionary or (m_12 and m_12 == m_12)) else "")
		else: J.sk(L_UiIcons.ui, "rn", ((m_12.get("nick") if m_12 is Dictionary else J.g(m_12, "nick")) if (m_12 is Array or m_12 is Dictionary or (m_12 and m_12 == m_12)) else ""))
	var _f250 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rename"] = null
		else: J.sk(L_UiIcons.ui, "rename", null)
	var _f251 = func(k_158 = null):
		if J.t(L_GamePhasesTown.renameMinion(J.n(k_158), (L_UiIcons.ui.get("rn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rn")))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rename"] = null
			else: J.sk(L_UiIcons.ui, "rename", null)
			pass
	var _f252 = func(k_159 = null):
		var e_4 = J.gi(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), J.n(k_159))
		if ((e_4 is Array or e_4 is Dictionary or (e_4 and e_4 == e_4)) and J.t(L_GamePhasesTown.honour(J.n(k_159)))):
			L_GamePlayer.notify((J.s((e_4.get("nick") if e_4 is Dictionary else J.g(e_4, "nick"))) + " is honoured. Your army is Remembered until dawn."), "ok")
			pass
	var _f253 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["memAll"] = (not J.t((L_UiIcons.ui.get("memAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "memAll"))))
		else: J.sk(L_UiIcons.ui, "memAll", (not J.t((L_UiIcons.ui.get("memAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "memAll")))))
	var _f254 = func():
		if J.t(L_GameCuts.cutWeekAgain()):
			L_GamePlayer.notify("The Rift opens the weekly dive once more today.", "ok")
			pass
	var _f255 = func(k_160 = null):
		var e_5 = J.gi(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), J.n(k_160))
		if ((e_5 is Array or e_5 is Dictionary or (e_5 and e_5 == e_5)) and J.t(L_GameDead.dmRest(J.n(k_160)))):
			L_GamePlayer.notify((J.s((e_5.get("nick") if e_5 is Dictionary else J.g(e_5, "nick"))) + " is laid to rest. Its line remembers it twice."), "ok")
			pass
	var _f256 = func(k_161 = null):
		var e_6 = J.gi(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), J.n(k_161))
		if ((e_6 is Array or e_6 is Dictionary or (e_6 and e_6 == e_6)) and J.t(L_GameFaithStory.raiseMaus(J.n(k_161)))):
			L_GamePlayer.notify((((("A mausoleum rises over " + J.s((e_6.get("nick") if e_6 is Dictionary else J.g(e_6, "nick")))) + ". Your minions have +") + J.s(J.m_round(((J.n(L_GameFaithStory.mausN()) * J.n(L_GameFaithStory.MAUS_K)) * 100.0)))) + "% max HP and attack for good."), "ok")
			pass
	var _f257 = func(k_162 = null):
		var e_7 = J.gi(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), J.n(k_162))
		if ((e_7 is Array or e_7 is Dictionary or (e_7 and e_7 == e_7)) and J.t(L_GamePhasesTown.carveHead(J.n(k_162)))):
			L_GamePlayer.notify((((((("A headstone for " + J.s((e_7.get("nick") if e_7 is Dictionary else J.g(e_7, "nick")))) + ", tier ") + J.s((e_7.get("hs") if e_7 is Dictionary else J.g(e_7, "hs")))) + ". Your minions have +") + J.mc_toFixed((J.n(L_GamePhasesTown.headBonus()) * 100.0), 1.0)) + "% max HP for good."), "ok")
			pass
	var _f258 = func(k_163 = null):
		var i_17 = J.n(k_163)
		var L__1 = J.gi(((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")) if J.t((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts"))) else []), i_17)
		if (((L__1 is Array or L__1 is Dictionary or (L__1 and L__1 == L__1)) and J.t((L__1.get("s") if L__1 is Dictionary else J.g(L__1, "s")))) and (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("lo" + J.s(i_17))))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("lo" + J.s(i_17))
			else: J.sk(L_UiIcons.ui, "confirm", ("lo" + J.s(i_17)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		if J.t(L_GamePhasesTown.saveLoadout(i_17)):
			L_GamePlayer.notify((("Saved to " + J.s(L_GamePhasesTown.loadoutName(i_17))) + "."), "ok")
			pass
	var _f259 = func(k_164 = null):
		L_GamePhasesTown.useLoadout(J.n(k_164))
	var _f260 = func(k_165 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lren"] = J.n(k_165)
		else: J.sk(L_UiIcons.ui, "lren", J.n(k_165))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lrn"] = L_GamePhasesTown.loadoutName(J.n(k_165))
		else: J.sk(L_UiIcons.ui, "lrn", L_GamePhasesTown.loadoutName(J.n(k_165)))
	var _f261 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lren"] = null
		else: J.sk(L_UiIcons.ui, "lren", null)
	var _f262 = func(k_166 = null):
		if J.t(L_GamePhasesTown.renameLoadout(J.n(k_166), (L_UiIcons.ui.get("lrn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lrn")))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lren"] = null
			else: J.sk(L_UiIcons.ui, "lren", null)
			pass
	var _f263 = func(k_167 = null):
		var it_7 = L_GameRuns.findItem(J.n(k_167))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((J.s(J.g(J.gi(L_GameData.ITEM, (it_7.get("id") if it_7 is Dictionary else J.g(it_7, "id"))), "name")) + " is now Awakened ") + J.s(J.gi(L_GamePhasesTown.AWAKEN_RN, (it_7.get("aw") if it_7 is Dictionary else J.g(it_7, "aw"))))) + "."), "c": "ok"} if J.t(L_GamePhasesTown.awaken(J.n(k_167))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((J.s(J.g(J.gi(L_GameData.ITEM, (it_7.get("id") if it_7 is Dictionary else J.g(it_7, "id"))), "name")) + " is now Awakened ") + J.s(J.gi(L_GamePhasesTown.AWAKEN_RN, (it_7.get("aw") if it_7 is Dictionary else J.g(it_7, "aw"))))) + "."), "c": "ok"} if J.t(L_GamePhasesTown.awaken(J.n(k_167))) else null))
	var _f264 = func(k_168 = null):
		var it_8 = L_GameRuns.findItem(J.n(k_168))
		var c_8 = (L_GameRuns.reforgeCost(it_8) if (it_8 is Array or it_8 is Dictionary or (it_8 and it_8 == it_8)) else it_8)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("Reforged " + J.s(J.g(J.gi(L_GameData.ITEM, (it_8.get("id") if it_8 is Dictionary else J.g(it_8, "id"))), "name"))) + " for ") + J.s(c_8)) + " gold."), "c": "ok"} if J.t(L_GameRuns.reforge(J.n(k_168))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("Reforged " + J.s(J.g(J.gi(L_GameData.ITEM, (it_8.get("id") if it_8 is Dictionary else J.g(it_8, "id"))), "name"))) + " for ") + J.s(c_8)) + " gold."), "c": "ok"} if J.t(L_GameRuns.reforge(J.n(k_168))) else null))
	var _f265 = func(k_169 = null):
		L_GameSkillsMarket.startRift(J.n(k_169))
	var _f266 = func(k_170 = null):
		if not (J.t(L_UiScreens.tabGo((J.gi(L_UiScreens.GSUB_TAB, k_170) if J.t(J.gi(L_UiScreens.GSUB_TAB, k_170)) else "gates")))):
			L_UiScreens.tabGo("gates")
			pass
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = null
		else: J.sk(L_UiIcons.ui, "msg", null)
	var _f267 = func(k_171 = null):
		if (J.t(J.gi(L_GameMap.VALLEY_NODES, k_171)) or (((k_171 is String and k_171 == "enc") and J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))) and J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc")))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["vsel"] = k_171
			else: J.sk(L_UiIcons.ui, "vsel", k_171)
			pass
	var _f268 = func(k_172 = null):
		var _d269 = J.mc_split(J.s(k_172), "|")
		var id_1 = (_d269[0] if _d269 is Array and _d269.size() > 0 else J.gi(_d269, 0.0))
		var c_9 = (_d269[1] if _d269 is Array and _d269.size() > 1 else J.gi(_d269, 1.0))
		var m_13 = L_GameRoads.siteAct(id_1, c_9)
		if (m_13 is Array or m_13 is Dictionary or (m_13 and m_13 == m_13)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": m_13, "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"m": m_13, "c": "ok"})
			pass
	var _f270 = func(k_173 = null):
		var _d271 = J.mc_split(J.s(k_173), "|")
		var id_2 = (_d271[0] if _d271 is Array and _d271.size() > 0 else J.gi(_d271, 0.0))
		var c_10 = (_d271[1] if _d271 is Array and _d271.size() > 1 else J.gi(_d271, 1.0))
		var m_14 = L_GameVillages.vilAct(id_2, c_10)
		if (m_14 is Array or m_14 is Dictionary or (m_14 and m_14 == m_14)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": m_14, "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"m": m_14, "c": "ok"})
			pass
	var _f272 = func(k_174 = null):
		var m_15 = L_GameVillages.buryField(k_174)
		if (m_15 is Array or m_15 is Dictionary or (m_15 and m_15 == m_15)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": m_15, "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"m": m_15, "c": "ok"})
			pass
	var _f273 = func(k_175 = null):
		if J.t(L_GameRoads.scout(k_175)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": (("You find " + J.s(L_GameMap.nodeName(k_175))) + " down the road."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"m": (("You find " + J.s(L_GameMap.nodeName(k_175))) + " down the road."), "c": "ok"})
			pass
	var _f274 = func(k_176 = null):
		var m_16 = L_GameRoads.encAct(k_176)
		if (m_16 is Array or m_16 is Dictionary or (m_16 and m_16 == m_16)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": m_16, "c": "info"}
			else: J.sk(L_UiIcons.ui, "msg", {"m": m_16, "c": "info"})
			pass
		if J.eq((L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel")), "enc"):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["vsel"] = null
			else: J.sk(L_UiIcons.ui, "vsel", null)
			pass
	var _f275 = func(k_177 = null):
		L_GameMap.siteVisit(k_177)
	var _f276 = func(k_178 = null):
		var r_6 = L_GameMap.siteRaise(J.n(k_178))
		if (r_6 is Array or r_6 is Dictionary or (r_6 and r_6 == r_6)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": ((("Risen: " + J.s((r_6.get("minion") if r_6 is Dictionary else J.g(r_6, "minion")))) + ".") if J.t((r_6.get("ok") if r_6 is Dictionary else J.g(r_6, "ok"))) else ((r_6.get("m") if r_6 is Dictionary else J.g(r_6, "m")) if J.t((r_6.get("m") if r_6 is Dictionary else J.g(r_6, "m"))) else "It did not rise.")), "c": ("ok" if J.t((r_6.get("ok") if r_6 is Dictionary else J.g(r_6, "ok"))) else "bad")}
			else: J.sk(L_UiIcons.ui, "msg", {"m": ((("Risen: " + J.s((r_6.get("minion") if r_6 is Dictionary else J.g(r_6, "minion")))) + ".") if J.t((r_6.get("ok") if r_6 is Dictionary else J.g(r_6, "ok"))) else ((r_6.get("m") if r_6 is Dictionary else J.g(r_6, "m")) if J.t((r_6.get("m") if r_6 is Dictionary else J.g(r_6, "m"))) else "It did not rise.")), "c": ("ok" if J.t((r_6.get("ok") if r_6 is Dictionary else J.g(r_6, "ok"))) else "bad")})
			pass
	var _f277 = func():
		L_GameRivalTrials.startTrial()
	var _f278 = func(k_179 = null):
		L_GameRift.toggleSigil(k_179)
	var _f279 = func(k_180 = null):
		var ok_1 = L_GameRift.attune(J.n(k_180))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"m": (("Attuned: its depth rises by " + J.s(L_GameRift.RB_ATT_STEP)) + "."), "c": "ok"} if (ok_1 is Array or ok_1 is Dictionary or (ok_1 and ok_1 == ok_1)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"m": (("Attuned: its depth rises by " + J.s(L_GameRift.RB_ATT_STEP)) + "."), "c": "ok"} if (ok_1 is Array or ok_1 is Dictionary or (ok_1 and ok_1 == ok_1)) else null))
	var _f280 = func():
		L_GameRift.startWeek()
	var _f281 = func():
		var k_181 = L_GameRift.buyHeart()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"m": (("The Rift gives up a " + J.s(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_181), "name"))) + "."), "c": "ok"} if (k_181 is Array or k_181 is Dictionary or (k_181 and k_181 == k_181)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"m": (("The Rift gives up a " + J.s(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_181), "name"))) + "."), "c": "ok"} if (k_181 is Array or k_181 is Dictionary or (k_181 and k_181 == k_181)) else null))
	var _f282 = func():
		var k_182 = L_GameRift.unlockSigil()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"m": (("A new sigil opens: " + J.s(J.g(J.gi(L_GameRift.SIGILS, k_182), "name"))) + "."), "c": "ok"} if (k_182 is Array or k_182 is Dictionary or (k_182 and k_182 == k_182)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"m": (("A new sigil opens: " + J.s(J.g(J.gi(L_GameRift.SIGILS, k_182), "name"))) + "."), "c": "ok"} if (k_182 is Array or k_182 is Dictionary or (k_182 and k_182 == k_182)) else null))
	var _f283 = func(k_183 = null):
		var b_1 = L_GameSkillsMarket.riftBest()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rd"] = L_GameData.clamp_(J.add(((L_UiIcons.ui.get("rd") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rd")) if J.t((L_UiIcons.ui.get("rd") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rd"))) else J.add(b_1, 1.0)), (J.n(k_183) if J.t(J.n(k_183)) else 0.0)), 1.0, J.add(b_1, 1.0))
		else: J.sk(L_UiIcons.ui, "rd", L_GameData.clamp_(J.add(((L_UiIcons.ui.get("rd") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rd")) if J.t((L_UiIcons.ui.get("rd") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rd"))) else J.add(b_1, 1.0)), (J.n(k_183) if J.t(J.n(k_183)) else 0.0)), 1.0, J.add(b_1, 1.0)))
	var _f284 = func(k_184 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rc"] = J.n(k_184)
		else: J.sk(L_UiIcons.ui, "rc", J.n(k_184))
		if L_Screens.native: pass   # B7: another commander takes the same squad
		elif L_UiIcons.ui is Dictionary: L_UiIcons.ui["rsq"] = []
		else: J.sk(L_UiIcons.ui, "rsq", [])
	var _f285 = func(k_185 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rg"] = J.n(k_185)
		else: J.sk(L_UiIcons.ui, "rg", J.n(k_185))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rt"] = L_GameExp.tKey({"k": "gate", "di": J.n(k_185)})
		else: J.sk(L_UiIcons.ui, "rt", L_GameExp.tKey({"k": "gate", "di": J.n(k_185)}))
	var _f286 = func(k_186 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rt"] = J.s(k_186)
		else: J.sk(L_UiIcons.ui, "rt", J.s(k_186))
	var _f287 = func(k_187 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rn"] = J.n(k_187)
		else: J.sk(L_UiIcons.ui, "rn", J.n(k_187))
	var _f288 = func(k_188 = null):
		var _d289 = J.mc_split(J.s(k_188), "|")
		var i_18 = (_d289[0] if _d289 is Array and _d289.size() > 0 else J.gi(_d289, 0.0))
		var c_11 = (_d289[1] if _d289 is Array and _d289.size() > 1 else J.gi(_d289, 1.0))
		L_GameExp.expChoose(J.n(i_18), c_11)
	var _f290 = func(k_189 = null):
		L_Screens.squad_touch()   # B7: a change to the squad on show, not to an empty one
		var u_6 = J.n(k_189)
		var _f291 = func(x_13 = null):
			return (not J.eq(x_13, u_6))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rsq"] = (J.mc_filter((L_UiIcons.ui.get("rsq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rsq")), _f291) if J.mc_includes(((L_UiIcons.ui.get("rsq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rsq")) if J.t((L_UiIcons.ui.get("rsq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rsq"))) else []), u_6) else J.mc_concat(((L_UiIcons.ui.get("rsq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rsq")) if J.t((L_UiIcons.ui.get("rsq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rsq"))) else []), [u_6]))
		else: J.sk(L_UiIcons.ui, "rsq", (J.mc_filter((L_UiIcons.ui.get("rsq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rsq")), _f291) if J.mc_includes(((L_UiIcons.ui.get("rsq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rsq")) if J.t((L_UiIcons.ui.get("rsq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rsq"))) else []), u_6) else J.mc_concat(((L_UiIcons.ui.get("rsq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rsq")) if J.t((L_UiIcons.ui.get("rsq") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rsq"))) else []), [u_6])))
	var _f292 = func():
		var pool = L_GameSkillsMarket.raidPool()
		var _f293 = func(m_17 = null):
			return (not J.t(L_GameSkillsMarket.inOrder(m_17)))
		var cmds = J.mc_filter(J.mc_filter(pool, J.fv(L_GameSkillsMarket.isCommander)), _f293)
		var T_ = L_GameExp.expTargets()
		var _f294 = func(m_18 = null):
			return J.eq((m_18.get("uid") if m_18 is Dictionary else J.g(m_18, "uid")), (L_UiIcons.ui.get("rc") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rc")))
		var _t295 = J.mc_find(cmds, _f294)
		var c_12 = (_t295 if (_t295 is Array or _t295 is Dictionary or (_t295 and _t295 == _t295)) else (cmds[0] if cmds is Array and cmds.size() > 0 else J.gi(cmds, 0.0)))
		if (not (c_12 is Array or c_12 is Dictionary or (c_12 and c_12 == c_12)) or not J.t(J.length_(L_GameSkillsMarket.raidGates()))):
			return null
		var _f296 = func(x_14 = null):
			return J.eq(L_GameExp.tKey(x_14), (L_UiIcons.ui.get("rt") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rt")))
		var _f297 = func(x_15 = null):
			return J.eq((x_15.get("k") if x_15 is Dictionary else J.g(x_15, "k")), "gate")
		var _t298 = J.mc_find(T_, _f296)
		var t_7 = (_t298 if (_t298 is Array or _t298 is Dictionary or (_t298 and _t298 == _t298)) else J.gi(J.mc_slice(J.mc_filter(T_, _f297), (-1.0)), 0.0))
		var NN = L_GameExp.expNights((t_7.get("k") if t_7 is Dictionary else J.g(t_7, "k")))
		var n_7 = ((L_UiIcons.ui.get("rn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rn")) if J.mc_includes(NN, (L_UiIcons.ui.get("rn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rn"))) else (NN[0] if NN is Array and NN.size() > 0 else J.gi(NN, 0.0)))
		var _f299 = func(u_7 = null):
			var _f300 = func(m_19 = null):
				var _t301 = ((not J.eq(m_19, c_12)) if J.t(J.eq((m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid")), u_7)) else J.eq((m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid")), u_7))
				return ((not J.t(L_GameSkillsMarket.inOrder(m_19))) if (_t301 is Array or _t301 is Dictionary or (_t301 and _t301 == _t301)) else _t301)
			return J.mc_some(pool, _f300)
		var sel = J.mc_slice(J.mc_filter(L_Screens.squad_now(c_12), _f299), 0.0, (J.n(L_GameSkillsMarket.squadMax(c_12)) - 1.0))
		if J.t(L_GameSkillsMarket.sendRaid((c_12.get("uid") if c_12 is Dictionary else J.g(c_12, "uid")), (t_7.get("di") if t_7 is Dictionary else J.g(t_7, "di")), sel, t_7, n_7)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"mk": 1.0, "m": (((((J.s((c_12.get("nick") if c_12 is Dictionary else J.g(c_12, "nick"))) + " will march on ") + J.s(L_GameExp.tName(t_7))) + " tonight with ") + J.s((float(sel.size()) if sel is Array else J.length_(sel)))) + " at its back. They fight beside you until nightfall."), "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "m": (((((J.s((c_12.get("nick") if c_12 is Dictionary else J.g(c_12, "nick"))) + " will march on ") + J.s(L_GameExp.tName(t_7))) + " tonight with ") + J.s((float(sel.size()) if sel is Array else J.length_(sel)))) + " at its back. They fight beside you until nightfall."), "c": "ok"})
			if L_Screens.native: L_Screens.squad_sent(sel)   # B7: the next order starts from this squad
			elif L_UiIcons.ui is Dictionary: L_UiIcons.ui["rsq"] = []
			else: J.sk(L_UiIcons.ui, "rsq", [])
			if L_Screens.native: pass
			elif L_UiIcons.ui is Dictionary: L_UiIcons.ui["rc"] = null
			else: J.sk(L_UiIcons.ui, "rc", null)
			pass
	var _f302 = func(k_190 = null):
		L_GameSkillsMarket.recallRaid(J.n(k_190))
	var _f303 = func():
		L_GamePhasesTown.beginSiege()
	var _f304 = func(k_191 = null):
		L_GamePhasesTown.siegeGuard(k_191)
	var _f305 = func(k_192 = null):
		L_GamePhasesTown.siegeWallPick(J.n(k_192))
	var _f306 = func(k_193 = null):
		L_GameSiege2.siegeRoadPick(k_193)
	var _f307 = func(k_194 = null):
		L_GameSiege2.buildWork(k_194)
	var _f308 = func(k_195 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "codex"
		else: J.sk(L_UiIcons.ui, "tab", "codex")
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = k_195
		else: J.sk(L_UiIcons.ui, "cx", k_195)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = ""
		else: J.sk(L_UiIcons.ui, "cxq", "")
	var _f309 = func():
		var g_5 = L_GamePhasesTown.sg()
		var k_196 = (g_5.get("dmg") if g_5 is Dictionary else J.g(g_5, "dmg"))
		var c_13 = L_GamePhasesTown.repairCost()
		if not (k_196 is Array or k_196 is Dictionary or (k_196 and k_196 == k_196)):
			return null
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "repair")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "repair"
			else: J.sk(L_UiIcons.ui, "confirm", "repair")
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("The " + J.s(J.g(J.gi(L_GamePhasesTown.BUILD, k_196), "name"))) + " is repaired for ") + J.s(c_13)) + " gold. It works again."), "c": "ok"} if J.t(L_GamePhasesTown.repairBuilding()) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("The " + J.s(J.g(J.gi(L_GamePhasesTown.BUILD, k_196), "name"))) + " is repaired for ") + J.s(c_13)) + " gold. It works again."), "c": "ok"} if J.t(L_GamePhasesTown.repairBuilding()) else null))
	var _f310 = func(k_197 = null):
		var t_8 = J.n(k_197)
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("st" + J.s(t_8)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("st" + J.s(t_8))
			else: J.sk(L_UiIcons.ui, "confirm", ("st" + J.s(t_8)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		var r_7 = L_GameGateRules.sellTier(t_8)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((((((("Sold " + J.s((r_7.get("n") if r_7 is Dictionary else J.g(r_7, "n")))) + " ") + J.s(J.gi(L_GameData.TIERS, t_8))) + " piece") + ("s" if J.gt((r_7.get("n") if r_7 is Dictionary else J.g(r_7, "n")), 1.0) else "")) + " for ") + J.s((r_7.get("g") if r_7 is Dictionary else J.g(r_7, "g")))) + " gold."), "c": "ok"} if ((r_7 is Array or r_7 is Dictionary or (r_7 and r_7 == r_7)) and J.t((r_7.get("n") if r_7 is Dictionary else J.g(r_7, "n")))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((((((("Sold " + J.s((r_7.get("n") if r_7 is Dictionary else J.g(r_7, "n")))) + " ") + J.s(J.gi(L_GameData.TIERS, t_8))) + " piece") + ("s" if J.gt((r_7.get("n") if r_7 is Dictionary else J.g(r_7, "n")), 1.0) else "")) + " for ") + J.s((r_7.get("g") if r_7 is Dictionary else J.g(r_7, "g")))) + " gold."), "c": "ok"} if ((r_7 is Array or r_7 is Dictionary or (r_7 and r_7 == r_7)) and J.t((r_7.get("n") if r_7 is Dictionary else J.g(r_7, "n")))) else null))
	var _f311 = func(k_198 = null):
		var t_9 = J.n(k_198)
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("sv" + J.s(t_9)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("sv" + J.s(t_9))
			else: J.sk(L_UiIcons.ui, "confirm", ("sv" + J.s(t_9)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		var r_8 = L_GamePhasesTown.salvageTier(t_9)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((((((("Salvaged " + J.s((r_8.get("n") if r_8 is Dictionary else J.g(r_8, "n")))) + " ") + J.s(J.gi(L_GameData.TIERS, t_9))) + " piece") + ("s" if J.gt((r_8.get("n") if r_8 is Dictionary else J.g(r_8, "n")), 1.0) else "")) + " into ") + J.s((r_8.get("d") if r_8 is Dictionary else J.g(r_8, "d")))) + " bone dust."), "c": "ok"} if ((r_8 is Array or r_8 is Dictionary or (r_8 and r_8 == r_8)) and J.t((r_8.get("n") if r_8 is Dictionary else J.g(r_8, "n")))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((((((("Salvaged " + J.s((r_8.get("n") if r_8 is Dictionary else J.g(r_8, "n")))) + " ") + J.s(J.gi(L_GameData.TIERS, t_9))) + " piece") + ("s" if J.gt((r_8.get("n") if r_8 is Dictionary else J.g(r_8, "n")), 1.0) else "")) + " into ") + J.s((r_8.get("d") if r_8 is Dictionary else J.g(r_8, "d")))) + " bone dust."), "c": "ok"} if ((r_8 is Array or r_8 is Dictionary or (r_8 and r_8 == r_8)) and J.t((r_8.get("n") if r_8 is Dictionary else J.g(r_8, "n")))) else null))
	var _f312 = func():
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "junk")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "junk"
			else: J.sk(L_UiIcons.ui, "confirm", "junk")
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		var r_9 = L_GameGateRules.sellJunk()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((((("Sold " + J.s((r_9.get("n") if r_9 is Dictionary else J.g(r_9, "n")))) + " piece") + ("s" if J.gt((r_9.get("n") if r_9 is Dictionary else J.g(r_9, "n")), 1.0) else "")) + " of junk for ") + J.s((r_9.get("g") if r_9 is Dictionary else J.g(r_9, "g")))) + " gold."), "c": "ok"} if ((r_9 is Array or r_9 is Dictionary or (r_9 and r_9 == r_9)) and J.t((r_9.get("n") if r_9 is Dictionary else J.g(r_9, "n")))) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((((("Sold " + J.s((r_9.get("n") if r_9 is Dictionary else J.g(r_9, "n")))) + " piece") + ("s" if J.gt((r_9.get("n") if r_9 is Dictionary else J.g(r_9, "n")), 1.0) else "")) + " of junk for ") + J.s((r_9.get("g") if r_9 is Dictionary else J.g(r_9, "g")))) + " gold."), "c": "ok"} if ((r_9 is Array or r_9 is Dictionary or (r_9 and r_9 == r_9)) and J.t((r_9.get("n") if r_9 is Dictionary else J.g(r_9, "n")))) else null))
	var _f313 = func(k_199 = null):
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("si" + J.s(k_199)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("si" + J.s(k_199))
			else: J.sk(L_UiIcons.ui, "confirm", ("si" + J.s(k_199)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		var _f314 = func(x_16 = null):
			return J.eq((x_16.get("u") if x_16 is Dictionary else J.g(x_16, "u")), J.n(k_199))
		var it_9 = J.mc_find((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f314)
		var nm_1 = (J.g(J.gi(L_GameData.ITEM, (it_9.get("id") if it_9 is Dictionary else J.g(it_9, "id"))), "name") if (it_9 is Array or it_9 is Dictionary or (it_9 and it_9 == it_9)) else it_9)
		var g_6 = L_GameGateRules.sellItem(J.n(k_199))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"mk": 1.0, "m": (((("Sold " + J.s(nm_1)) + " for ") + J.s(g_6)) + " gold."), "c": "ok"} if (g_6 is Array or g_6 is Dictionary or (g_6 and g_6 == g_6)) else null)
		else: J.sk(L_UiIcons.ui, "msg", ({"mk": 1.0, "m": (((("Sold " + J.s(nm_1)) + " for ") + J.s(g_6)) + " gold."), "c": "ok"} if (g_6 is Array or g_6 is Dictionary or (g_6 and g_6 == g_6)) else null))
	var _f315 = func():
		if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "skreset"):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			L_GameSkillsMarket.resetSkills()
			pass
		else:
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "skreset"
			else: J.sk(L_UiIcons.ui, "confirm", "skreset")
			pass
	var _f316 = func():
		return L_GamePlayer.claimQuest()
	var _f317 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["notesAll"] = (not J.t((L_UiIcons.ui.get("notesAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "notesAll"))))
		else: J.sk(L_UiIcons.ui, "notesAll", (not J.t((L_UiIcons.ui.get("notesAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "notesAll")))))
	var _f318 = func():
		var _f319 = func(n_8 = null):
			return J.eq((n_8.get("c") if n_8 is Dictionary else J.g(n_8, "c")), "story")
		if L_GameData.S is Dictionary: L_GameData.S["notices"] = (J.mc_filter((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f319) if J.t(L_GameSkillsMarket.currentTip()) else [])
		else: J.sk(L_GameData.S, "notices", (J.mc_filter((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f319) if J.t(L_GameSkillsMarket.currentTip()) else []))
	var _f320 = func(k_200 = null):
		return L_GameRuns.startRun(J.n(k_200))
	var _f321 = func(k_201 = null):
		L_GameKits.sweep(J.n(k_201))
	var _f322 = func(k_202 = null):
		var a_19 = J.mc_split(k_202, "|")
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["pick"] = (null if ((J.t((L_UiIcons.ui.get("pick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pick"))) and J.eq(J.g((L_UiIcons.ui.get("pick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pick")), "uid"), J.n((a_19[0] if a_19 is Array and a_19.size() > 0 else J.gi(a_19, 0.0))))) and J.eq(J.g((L_UiIcons.ui.get("pick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pick")), "slot"), (a_19[1] if a_19 is Array and a_19.size() > 1 else J.gi(a_19, 1.0)))) else {"uid": J.n((a_19[0] if a_19 is Array and a_19.size() > 0 else J.gi(a_19, 0.0))), "slot": (a_19[1] if a_19 is Array and a_19.size() > 1 else J.gi(a_19, 1.0))})
		else: J.sk(L_UiIcons.ui, "pick", (null if ((J.t((L_UiIcons.ui.get("pick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pick"))) and J.eq(J.g((L_UiIcons.ui.get("pick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pick")), "uid"), J.n((a_19[0] if a_19 is Array and a_19.size() > 0 else J.gi(a_19, 0.0))))) and J.eq(J.g((L_UiIcons.ui.get("pick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pick")), "slot"), (a_19[1] if a_19 is Array and a_19.size() > 1 else J.gi(a_19, 1.0)))) else {"uid": J.n((a_19[0] if a_19 is Array and a_19.size() > 0 else J.gi(a_19, 0.0))), "slot": (a_19[1] if a_19 is Array and a_19.size() > 1 else J.gi(a_19, 1.0))}))
	var _f323 = func(k_203 = null):
		var a_20 = J.mc_split(k_203, "|")
		L_GameRuns.giveGear(J.n((a_20[0] if a_20 is Array and a_20.size() > 0 else J.gi(a_20, 0.0))), J.n((a_20[1] if a_20 is Array and a_20.size() > 1 else J.gi(a_20, 1.0))))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["pick"] = null
		else: J.sk(L_UiIcons.ui, "pick", null)
	var _f324 = func(k_204 = null):
		var a_21 = J.mc_split(k_204, "|")
		L_GameRuns.takeGear(J.n((a_21[0] if a_21 is Array and a_21.size() > 0 else J.gi(a_21, 0.0))), (a_21[1] if a_21 is Array and a_21.size() > 1 else J.gi(a_21, 1.0)))
	var _f325 = func():
		if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = ("gates" if J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "settings") else "settings")
		else: J.sk(L_UiIcons.ui, "tab", ("gates" if J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "settings") else "settings"))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = null
		else: J.sk(L_UiIcons.ui, "msg", null)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["exp"] = ""
		else: J.sk(L_UiIcons.ui, "exp", "")
	var _f326 = func(k_205 = null):
		if (J.t(L_GamePlayer.slotRead(J.n(k_205))) and (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("ss" + J.s(k_205))))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("ss" + J.s(k_205))
			else: J.sk(L_UiIcons.ui, "confirm", ("ss" + J.s(k_205)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"m": (("Saved to slot " + J.s(k_205)) + "."), "c": "ok"} if J.t(L_GamePlayer.slotWrite(J.n(k_205))) else {"m": (("Could not write to slot " + J.s(k_205)) + ". Use a save code instead."), "c": "bad"})
		else: J.sk(L_UiIcons.ui, "msg", ({"m": (("Saved to slot " + J.s(k_205)) + "."), "c": "ok"} if J.t(L_GamePlayer.slotWrite(J.n(k_205))) else {"m": (("Could not write to slot " + J.s(k_205)) + ". Use a save code instead."), "c": "bad"}))
	var _f327 = func(k_206 = null):
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("sl" + J.s(k_206)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("sl" + J.s(k_206))
			else: J.sk(L_UiIcons.ui, "confirm", ("sl" + J.s(k_206)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"m": (("Loaded slot " + J.s(k_206)) + "."), "c": "ok"} if J.t(L_GamePlayer.slotLoad(J.n(k_206))) else {"m": "That slot could not be read.", "c": "bad"})
		else: J.sk(L_UiIcons.ui, "msg", ({"m": (("Loaded slot " + J.s(k_206)) + "."), "c": "ok"} if J.t(L_GamePlayer.slotLoad(J.n(k_206))) else {"m": "That slot could not be read.", "c": "bad"}))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["exp"] = ""
		else: J.sk(L_UiIcons.ui, "exp", "")
	var _f328 = func(k_207 = null):
		L_GamePhasesTown.chooseUlt(k_207)
	var _f329 = func(k_208 = null):
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("swear" + J.s(k_208)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("swear" + J.s(k_208))
			else: J.sk(L_UiIcons.ui, "confirm", ("swear" + J.s(k_208)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		if J.t(L_GamePantheon.swear(k_208)):
			L_GamePlayer.notify((("You are now the " + J.s(J.g(J.gi(L_GamePantheon.FAITH, k_208), "name"))) + "."), "ok")
			pass
	var _f330 = func():
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "renounce")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "renounce"
			else: J.sk(L_UiIcons.ui, "confirm", "renounce")
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		if J.t(L_GamePantheon.renounce()):
			L_GamePlayer.notify("You renounce your oath. The shrine is silent.", "")
			pass
	var _f331 = func(k_209 = null):
		var a_22 = J.mc_split(k_209, "|")
		L_GameGateRules.setHeat(J.n((a_22[0] if a_22 is Array and a_22.size() > 0 else J.gi(a_22, 0.0))), J.n((a_22[1] if a_22 is Array and a_22.size() > 1 else J.gi(a_22, 1.0))))
	var _f332 = func(k_210 = null):
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("bl" + J.s(k_210)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("bl" + J.s(k_210))
			else: J.sk(L_UiIcons.ui, "confirm", ("bl" + J.s(k_210)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"m": "Restored the earlier autosave.", "c": "ok"} if J.t(L_GamePlayer.bakLoad(J.n(k_210))) else {"m": "That autosave could not be read.", "c": "bad"})
		else: J.sk(L_UiIcons.ui, "msg", ({"m": "Restored the earlier autosave.", "c": "ok"} if J.t(L_GamePlayer.bakLoad(J.n(k_210))) else {"m": "That autosave could not be read.", "c": "bad"}))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["exp"] = ""
		else: J.sk(L_UiIcons.ui, "exp", "")
	var _f333 = func(k_211 = null):
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("sd" + J.s(k_211)))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("sd" + J.s(k_211))
			else: J.sk(L_UiIcons.ui, "confirm", ("sd" + J.s(k_211)))
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		L_GamePlayer.slotDelete(J.n(k_211))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": (("Slot " + J.s(k_211)) + " deleted."), "c": ""}
		else: J.sk(L_UiIcons.ui, "msg", {"m": (("Slot " + J.s(k_211)) + " deleted."), "c": ""})
	var _f334 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["exp"] = L_GamePlayer.exportCode()
		else: J.sk(L_UiIcons.ui, "exp", L_GamePlayer.exportCode())
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = (null if J.t((L_UiIcons.ui.get("exp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "exp"))) else {"m": "Could not create a code.", "c": "bad"})
		else: J.sk(L_UiIcons.ui, "msg", (null if J.t((L_UiIcons.ui.get("exp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "exp"))) else {"m": "Could not create a code.", "c": "bad"}))
	var _f335 = func():
		var t_10 = J.call_static("document", "getElementById", ["exp"])
		if not (t_10 is Array or t_10 is Dictionary or (t_10 and t_10 == t_10)):
			return null
		var v_3 = (t_10.get("value") if t_10 is Dictionary else J.g(t_10, "value"))
		var _f336 = func():
			var x_17 = J.call_static("document", "getElementById", ["exp"])
			var ok_2 = false
			if (x_17 is Array or x_17 is Dictionary or (x_17 and x_17 == x_17)):
				J.mcall(x_17, "focus", [])
				J.mcall(x_17, "select", [])
				var _xs337 = J.exc_save()
				ok_2 = J.call_static("document", "execCommand", ["copy"])
				pass
				if J.exc != null:
					var _e_8 = J.exc_take()
					pass
				J.exc_restore(_xs337)
				pass
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"m": "Code copied.", "c": "ok"} if (ok_2 is Array or ok_2 is Dictionary or (ok_2 and ok_2 == ok_2)) else {"m": "Copying is blocked here. The code is selected: press Ctrl+C (Cmd+C on a Mac) to copy it.", "c": "bad"})
			else: J.sk(L_UiIcons.ui, "msg", ({"m": "Code copied.", "c": "ok"} if (ok_2 is Array or ok_2 is Dictionary or (ok_2 and ok_2 == ok_2)) else {"m": "Copying is blocked here. The code is selected: press Ctrl+C (Cmd+C on a Mac) to copy it.", "c": "bad"}))
			J.fcall(render, [])
			var y = J.call_static("document", "getElementById", ["exp"])
			if ((y is Array or y is Dictionary or (y and y == y)) and not (ok_2 is Array or ok_2 is Dictionary or (ok_2 and ok_2 == ok_2))):
				J.mcall(y, "focus", [])
				J.mcall(y, "select", [])
				pass
		var fallback = _f336
		var _xs338 = J.exc_save()
		var _f339 = func():
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": "Code copied.", "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"m": "Code copied.", "c": "ok"})
			J.fcall(render, [])
		J.mcall(J.mcall(J.g(J.builtin("navigator"), "clipboard"), "writeText", [v_3]), "then", [_f339, fallback])
		pass
		if J.exc != null:
			var _e_9 = J.exc_take()
			J.fcall(J.get_global("setTimeout"), [fallback, 0.0])
			pass
		J.exc_restore(_xs338)
	var _f340 = func():
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "lc")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "lc"
			else: J.sk(L_UiIcons.ui, "confirm", "lc")
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		if J.t(L_GamePlayer.importCode((L_UiIcons.ui.get("imp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "imp")))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["imp"] = ""
			else: J.sk(L_UiIcons.ui, "imp", "")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["exp"] = ""
			else: J.sk(L_UiIcons.ui, "exp", "")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": "Save code loaded.", "c": "ok"}
			else: J.sk(L_UiIcons.ui, "msg", {"m": "Save code loaded.", "c": "ok"})
			pass
		else:
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": "That code is not a valid save.", "c": "bad"}
			else: J.sk(L_UiIcons.ui, "msg", {"m": "That code is not a valid save.", "c": "bad"})
			pass
	var _f341 = func(k_212 = null):
		L_GamePlayer.wearTitle(k_212)
	var _f342 = func(k_213 = null):
		if not J.t(L_GameCollection.titleInscribe(k_213)):
			var w = L_GameCollection.inscWhy(k_213)
			if (w is Array or w is Dictionary or (w and w == w)):
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": (("Cannot inscribe: " + J.s(w)) + "."), "c": "bad"}
				else: J.sk(L_UiIcons.ui, "msg", {"m": (("Cannot inscribe: " + J.s(w)) + "."), "c": "bad"})
				pass
			pass
	var _f343 = func(k_214 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["coll"] = (k_214 if ((k_214 is String and k_214 == "ms") or (k_214 is String and k_214 == "cos")) else "tt")
		else: J.sk(L_UiIcons.ui, "coll", (k_214 if ((k_214 is String and k_214 == "ms") or (k_214 is String and k_214 == "cos")) else "tt"))
	var _f344 = func(k_215 = null):
		var _d345 = J.mc_split(J.s(k_215), "|")
		var kind_1 = (_d345[0] if _d345 is Array and _d345.size() > 0 else J.gi(_d345, 0.0))
		var id_3 = (_d345[1] if _d345 is Array and _d345.size() > 1 else J.gi(_d345, 1.0))
		L_GameCollection.cosWear(kind_1, (id_3 if (id_3 is Array or id_3 is Dictionary or (id_3 and id_3 == id_3)) else null))
	var _f346 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = ""
		else: J.sk(L_UiIcons.ui, "cxq", "")
	var _f347 = func():
		pass
	var _f348 = func(k_216 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ttf"] = (k_216 if (J.has_key({"all": 1.0, "got": 1.0, "locked": 1.0, "close": 1.0}, k_216) or J.mc_test(_RE0, k_216)) else "all")
		else: J.sk(L_UiIcons.ui, "ttf", (k_216 if (J.has_key({"all": 1.0, "got": 1.0, "locked": 1.0, "close": 1.0}, k_216) or J.mc_test(_RE0, k_216)) else "all"))
	var _f349 = func(k_217 = null):
		return L_GameRuns.startTower(J.n(k_217))
	var _f350 = func(k_218 = null):
		return L_GameRuns.act(k_218)
	var _f351 = func(k_219 = null):
		return L_GameRuns.setTarget(k_219)
	var _f352 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["logAll"] = (not J.t((L_UiIcons.ui.get("logAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "logAll"))))
		else: J.sk(L_UiIcons.ui, "logAll", (not J.t((L_UiIcons.ui.get("logAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "logAll")))))
	var _f353 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bagN"] = J.add(J.m_max_v([L_UiPanels.BAG_PAGE, J.bor((L_UiIcons.ui.get("bagN") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "bagN")), 0.0)]), L_UiPanels.BAG_PAGE)
		else: J.sk(L_UiIcons.ui, "bagN", J.add(J.m_max_v([L_UiPanels.BAG_PAGE, J.bor((L_UiIcons.ui.get("bagN") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "bagN")), 0.0)]), L_UiPanels.BAG_PAGE))
	var _f354 = func(k_220 = null):
		if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["bag"] = (k_220 if ((k_220 is String and k_220 == "all") or J.mc_includes(L_GameData.GEAR_SLOTS, k_220)) else "all")
		else: J.sk(L_Scenes.VIEW, "bag", (k_220 if ((k_220 is String and k_220 == "all") or J.mc_includes(L_GameData.GEAR_SLOTS, k_220)) else "all"))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bagN"] = 0.0
		else: J.sk(L_UiIcons.ui, "bagN", 0.0)
		L_UiView.saveView()
	var _f355 = func(k_221 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lostV"] = (null if J.eq((L_UiIcons.ui.get("lostV") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lostV")), J.n(k_221)) else J.n(k_221))
		else: J.sk(L_UiIcons.ui, "lostV", (null if J.eq((L_UiIcons.ui.get("lostV") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lostV")), J.n(k_221)) else J.n(k_221)))
	var _f356 = func():
		return L_GameRuns.flee()
	var _f357 = func(k_222 = null):
		if not J.t(vowAsk("raise")):
			L_GameRuns.tryRaise(k_222)
			pass
	var _f358 = func():
		return L_GameRuns.descend()
	var _f359 = func():
		return L_GameRuns.returnTown()
	var _f360 = func():
		L_GameRuns.retryRoom()
	var _f361 = func():
		return L_GamePlayer.restDay()
	var _f362 = func(k_223 = null):
		if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), J.n(k_223)):
			L_GameRuns.release(J.n(k_223))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			pass
		else:
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = J.n(k_223)
			else: J.sk(L_UiIcons.ui, "confirm", J.n(k_223))
			pass
	var _f363 = func(k_224 = null):
		if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("end:" + J.s(k_224))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			if J.t(L_GameAbbey.chooseEnding(k_224)):
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lpJust"] = 1.0
				else: J.sk(L_UiIcons.ui, "lpJust", 1.0)
				pass
			pass
		else:
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("end:" + J.s(k_224))
			else: J.sk(L_UiIcons.ui, "confirm", ("end:" + J.s(k_224)))
			pass
	var _f364 = func(k_225 = null):
		L_GameAbbey.inscribe(k_225)
	var _f365 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lpLater"] = 1.0
		else: J.sk(L_UiIcons.ui, "lpLater", 1.0)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lpJust"] = 0.0
		else: J.sk(L_UiIcons.ui, "lpJust", 0.0)
	var _f366 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lpLater"] = 0.0
		else: J.sk(L_UiIcons.ui, "lpLater", 0.0)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lpJust"] = (1.0 if J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending"))) else 0.0)
		else: J.sk(L_UiIcons.ui, "lpJust", (1.0 if J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending"))) else 0.0))
	var _f367 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lpJust"] = 0.0
		else: J.sk(L_UiIcons.ui, "lpJust", 0.0)
	var _f368 = func(k_226 = null):
		if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("x" + J.s(k_226))):
			L_GameAbbey.scriptCross(J.n(k_226))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			pass
		else:
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = ("x" + J.s(k_226))
			else: J.sk(L_UiIcons.ui, "confirm", ("x" + J.s(k_226)))
			pass
	var _f369 = func(k_227 = null):
		if J.t(J.gi(L_GameModes.NG_MODES, k_227)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ng"] = J.call_static("Object", "assign", [L_UiPanels.ngPick(), {"mode": k_227}])
			else: J.sk(L_UiIcons.ui, "ng", J.call_static("Object", "assign", [L_UiPanels.ngPick(), {"mode": k_227}]))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "new"
			else: J.sk(L_UiIcons.ui, "confirm", "new")
			pass
	var _f370 = func(k_228 = null):
		var _d371 = J.mc_split(J.s(k_228), "|")
		var id_4 = (_d371[0] if _d371 is Array and _d371.size() > 0 else J.gi(_d371, 0.0))
		var d = (_d371[1] if _d371 is Array and _d371.size() > 1 else J.gi(_d371, 1.0))
		var n_9 = L_UiPanels.ngPick()
		if J.t(J.gi(L_GameModes.CUSTOM_KEYS, id_4)):
			var v_4 = J.add(J.gi((n_9.get("c") if n_9 is Dictionary else J.g(n_9, "c")), id_4), (J.n(d) * J.n(J.gi(J.gi(L_GameModes.CUSTOM_KEYS, id_4), 2.0))))
			if (((id_4 is String and id_4 == "siege") and J.gt(v_4, 0.0)) and J.lt(v_4, 50.0)):
				v_4 = (0.0 if (J.n(d) < 0.0) else 50.0)
				pass
			if n_9 is Dictionary: n_9["c"] = L_GameModes.custClamp(J.call_static("Object", "assign", [{}, (n_9.get("c") if n_9 is Dictionary else J.g(n_9, "c")), {J.key(id_4): v_4}]))
			else: J.sk(n_9, "c", L_GameModes.custClamp(J.call_static("Object", "assign", [{}, (n_9.get("c") if n_9 is Dictionary else J.g(n_9, "c")), {J.key(id_4): v_4}])))
			if n_9 is Dictionary: n_9["mode"] = "custom"
			else: J.sk(n_9, "mode", "custom")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ng"] = n_9
			else: J.sk(L_UiIcons.ui, "ng", n_9)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "new"
			else: J.sk(L_UiIcons.ui, "confirm", "new")
			pass
	var _f372 = func(k_229 = null):
		var n_10 = L_UiPanels.ngPick()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ngcode"] = L_GamePlaylog.chRandom((k_229 is String and k_229 == "iron"), ((n_10.get("c") if n_10 is Dictionary else J.g(n_10, "c")) if (J.eq((n_10.get("mode") if n_10 is Dictionary else J.g(n_10, "mode")), "custom") or J.t(J.gi(L_GameModes.CUSTOM_PRESETS, (n_10.get("mode") if n_10 is Dictionary else J.g(n_10, "mode"))))) else null))
		else: J.sk(L_UiIcons.ui, "ngcode", L_GamePlaylog.chRandom((k_229 is String and k_229 == "iron"), ((n_10.get("c") if n_10 is Dictionary else J.g(n_10, "c")) if (J.eq((n_10.get("mode") if n_10 is Dictionary else J.g(n_10, "mode")), "custom") or J.t(J.gi(L_GameModes.CUSTOM_PRESETS, (n_10.get("mode") if n_10 is Dictionary else J.g(n_10, "mode"))))) else null)))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ng"] = {"mode": "code"}
		else: J.sk(L_UiIcons.ui, "ng", {"mode": "code"})
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "new"
		else: J.sk(L_UiIcons.ui, "confirm", "new")
	var _f373 = func():
		L_GamePlaylog.plogSet(true)
		L_GamePlaylog.plogTabTime((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": "The play log is on. It stays on this computer.", "c": "ok"}
		else: J.sk(L_UiIcons.ui, "msg", {"m": "The play log is on. It stays on this computer.", "c": "ok"})
	var _f374 = func():
		L_GamePlaylog.plogTabTime(null)
		L_GamePlaylog.plogSet(false)
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": "The play log is off. What it holds is kept until you clear it.", "c": ""}
		else: J.sk(L_UiIcons.ui, "msg", {"m": "The play log is off. What it holds is kept until you clear it.", "c": ""})
	var _f375 = func():
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = ({"m": "Play log downloaded.", "c": "ok"} if J.t(L_GamePlaylog.plogDownload()) else {"m": "This browser would not create the file.", "c": "bad"})
		else: J.sk(L_UiIcons.ui, "msg", ({"m": "Play log downloaded.", "c": "ok"} if J.t(L_GamePlaylog.plogDownload()) else {"m": "This browser would not create the file.", "c": "bad"}))
	var _f376 = func():
		if (not J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "plc")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "plc"
			else: J.sk(L_UiIcons.ui, "confirm", "plc")
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		L_GamePlaylog.plogClear()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": "The play log is cleared.", "c": ""}
		else: J.sk(L_UiIcons.ui, "msg", {"m": "The play log is cleared.", "c": ""})
	var _f377 = func():
		if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "new"):
			var n_11 = L_UiPanels.ngPick()
			if J.eq((n_11.get("mode") if n_11 is Dictionary else J.g(n_11, "mode")), "code"):
				if not J.t(L_GamePlaylog.chDecode((L_UiIcons.ui.get("ngcode") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngcode")))):
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": "That challenge code is not valid. Check each letter.", "c": "bad"}
					else: J.sk(L_UiIcons.ui, "msg", {"m": "That challenge code is not valid. Check each letter.", "c": "bad"})
					return null
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
				else: J.sk(L_UiIcons.ui, "confirm", null)
				L_GamePlaylog.newChallenge((L_UiIcons.ui.get("ngcode") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngcode")))
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ngcode"] = ""
				else: J.sk(L_UiIcons.ui, "ngcode", "")
				pass
			else:
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
				else: J.sk(L_UiIcons.ui, "confirm", null)
				L_GameModes.newGameMode((n_11.get("mode") if n_11 is Dictionary else J.g(n_11, "mode")), (n_11.get("c") if n_11 is Dictionary else J.g(n_11, "c")))
				pass
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ng"] = null
			else: J.sk(L_UiIcons.ui, "ng", null)
			if L_GamePlayer.OPEN_HELP is Dictionary: L_GamePlayer.OPEN_HELP["on"] = false
			else: J.sk(L_GamePlayer.OPEN_HELP, "on", false)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["exp"] = ""
			else: J.sk(L_UiIcons.ui, "exp", "")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = null
			else: J.sk(L_UiIcons.ui, "msg", null)
			pass
		else:
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "new"
			else: J.sk(L_UiIcons.ui, "confirm", "new")
			pass
	ACTIONS = {"equip": _f1, "unequip": _f2, "tab": _f3, "bes": _f4, "ttfam": _f5, "besg": _f6, "discard": _f7, "alloc": _f8, "learn": _f9, "ngppick": _f10, "rune": _f11, "ascpick": _f13, "carrypick": _f14, "ngppact": _f15, "cappath": _f16, "ngp": _f17, "tip": _f18, "tipsoff": _f19, "tipson": _f20, "tipsreset": _f21, "sound": _f22, "buypot": _f24, "buyitem": _f25, "selltro": _f26, "selltroall": _f27, "sellalltro": _f28, "buysalt": _f29, "buysaltmax": _f30, "buybag": _f31, "empower": _f32, "forge": _f33, "hfb": _f34, "hfs": _f35, "hfl": _f36, "hforge": _f41, "twforge": _f45, "hfsw": _f46, "hfswap": _f47, "spec": _f48, "respec": _f49, "embkeep": _f50, "cutrel": _f51, "release": _f362, "embraise": _f52, "yardsell": _f53, "ord": _f54, "bfilter": _f55, "dawn": _f57, "dawnx": _f58, "plan": _f59, "tithe": _f61, "standwatch": _f62, "gcall": _f63, "gward": _f64, "form": _f65, "plant": _f66, "fert": _f67, "gsel": _f69, "graft": _f70, "gdnraise": _f71, "aprec": _f72, "pstake": _f73, "apset": _f74, "apord": _f76, "apheir": _f78, "spell": _f79, "spslot": _f80, "spun": _f81, "wisp": _f82, "bcall": _f83, "pitpick": _f84, "pittac": _f88, "pitstep": _f89, "pitturn": _f90, "pitall": _f91, "pitbet": _f92, "pitex": _f93, "pitdecl": _f94, "rsstudy": _f95, "runeto": _f96, "rslearn": _f97, "pslens": _f98, "psdrill": _f99, "pssalt": _f101, "pstrap": _f102, "psdoor": _f104, "psrest": _f105, "psrub": _f106, "pscloth": _f107, "pscv": _f108, "psab": _f109, "psdv": _f111, "pscut": _f112, "pshf": _f113, "pshfsel": _f115, "crsel": _f116, "cradd": _f117, "crtype": _f118, "crpost": _f120, "crtrap": _f122, "cruntrap": _f124, "crshare": _f126, "crdef": _f127, "crwatch": _f128, "schl": _f129, "scdp": _f130, "scrt": _f131, "scrp": _f132, "scfd": _f133, "pitgo": _f134, "pitrr": _f135, "pitbody": _f137, "spk": _f138, "sobind": _f139, "soemp": _f140, "wxcall": _f141, "apsel": _f142, "apgive": _f143, "aptake": _f145, "apgift": _f147, "apdis": _f148, "retire": _f149, "wsslot": _f150, "wspick": _f153, "wssew": _f155, "wscut": _f156, "wsbuild": _f157, "wsfix": _f158, "wsrep": _f160, "phylbind": _f165, "phylshatter": _f166, "hunger": _f167, "callomen": _f168, "brewx": _f169, "prep": _f170, "burn": _f171, "comm": _f172, "bmt": _f173, "brew": _f174, "raisesalt": _f175, "raisebest": _f176, "raiseres": _f177, "raiseressalt": _f178, "mark": _f179, "tores": _f180, "toarmy": _f181, "swapo": _f182, "swap": _f183, "rsort": _f184, "gatearmy": _f185, "gateres": _f186, "event": _f187, "door": _f188, "cmd": _f189, "rally": _f190, "craftc": _f191, "mspec": _f192, "chall": _f193, "charm": _f194, "sgn": _f195, "wager": _f196, "rgate": _f285, "reck": _f198, "rend": _f199, "atrade": _f200, "skmod": _f201, "build": _f202, "claimb": _f203, "fusepick": _f204, "fuse": _f205, "salvage": _f208, "sjunk": _f210, "ench": _f211, "cx": _f212, "cxpath": _f213, "enchadd": _f216, "temper": _f217, "enchline": _f218, "music": _f219, "mvol": _f221, "titlego": _f222, "titleslot": _f223, "titlenew": _f224, "view": _f225, "dlsave": _f226, "loadfile": _f227, "dropfile": _f228, "goal": _f229, "fold": _f230, "sort": _f231, "mk": _f232, "tabsync": _f233, "lock": _f234, "asort": _f235, "mdet": _f236, "mtab": _f237, "mrow": _f238, "afr": _f239, "agb": _f240, "asv": _f241, "aqt": _f242, "war": _f243, "gdet": _f244, "gpick": pick_gate, "apick": pick_minion, "agoto": goto_minion, "fuse2": pick_second, "wsopen": pick_cons, "gplot": pick_plot, "mkpick": pick_good, "sgopen": open_siege, "tsel": _f245, "tmap": _f246, "bsel": _f247, "keys": _f248, "renameo": _f249, "renamex": _f250, "rename": _f251, "honour": _f252, "memall": _f253, "wagain": _f254, "dmrest": _f255, "maus": _f256, "head": _f257, "losave": _f258, "louse": _f259, "loreno": _f260, "lorenx": _f261, "loren": _f262, "awaken": _f263, "reforge": _f264, "rift": _f265, "gsub": _f266, "vnode": _f267, "vpick": _f268, "vvil": _f270, "vbury": _f272, "vscout": _f273, "venc": _f274, "vsite": _f275, "vraise": _f276, "trial": _f277, "rsig": _f278, "attune": _f279, "wdive": _f280, "rheart": _f281, "runlock": _f282, "rdep": _f283, "rcmd": _f284, "rtgt": _f286, "rnight": _f287, "expc": _f288, "rsq": _f290, "raid": _f292, "recall": _f302, "siegego": _f303, "sguard": _f304, "swall": _f305, "sroad": _f306, "swork": _f307, "cxgo": _f308, "repair": _f309, "selltier": _f310, "salvtier": _f311, "junk": _f312, "sellitem": _f313, "skreset": _f315, "claim": _f316, "notesall": _f317, "dismiss": _f318, "enter": _f320, "sweep": _f321, "pick": _f322, "give": _f323, "take": _f324, "settings": _f325, "slotsave": _f326, "slotload": _f327, "ult": _f328, "swear": _f329, "renounce": _f330, "heat": _f331, "bakload": _f332, "slotdel": _f333, "mkcode": _f334, "copycode": _f335, "loadcode": _f340, "wear": _f341, "insc": _f342, "collsub": _f343, "coswear": _f344, "cxclear": _f346, "cxq": _f347, "ttf": _f348, "tower": _f349, "act": _f350, "target": _f351, "logall": _f352, "bagmore": _f353, "bagsl": _f354, "lostv": _f355, "flee": _f356, "raise": _f357, "descend": _f358, "town": _f359, "retry": _f360, "rest": _f361, "ending": _f363, "inscribe": _f364, "lplater": _f365, "lpopen": _f366, "lpseen": _f367, "cross": _f368, "ngmode": _f369, "ngstep": _f370, "ngcode": _f372, "plogon": _f373, "plogoff": _f374, "plogexp": _f375, "plogclr": _f376, "newgame": _f377}
	CONFIRM_ACTS = J.data("ui_input", "CONFIRM_ACTS")
	var _f378 = func(e_10 = null):
		var _t379 = (J.g((e_10.get("target") if e_10 is Dictionary else J.g(e_10, "target")), "closest") if J.t((e_10.get("target") if e_10 is Dictionary else J.g(e_10, "target"))) else (e_10.get("target") if e_10 is Dictionary else J.g(e_10, "target")))
		var d_1 = (J.mcall((e_10.get("target") if e_10 is Dictionary else J.g(e_10, "target")), "closest", ["[data-drag]"]) if (_t379 is Array or _t379 is Dictionary or (_t379 and _t379 == _t379)) else _t379)
		if ((d_1 is Array or d_1 is Dictionary or (d_1 and d_1 == d_1)) and J.t((e_10.get("dataTransfer") if e_10 is Dictionary else J.g(e_10, "dataTransfer")))):
			J.mcall((e_10.get("dataTransfer") if e_10 is Dictionary else J.g(e_10, "dataTransfer")), "setData", ["text/plain", J.mcall(d_1, "getAttribute", ["data-drag"])])
			J.sk((e_10.get("dataTransfer") if e_10 is Dictionary else J.g(e_10, "dataTransfer")), "effectAllowed", "move")
			pass
	J.call_static("document", "addEventListener", ["dragstart", _f378])
	var _f380 = func(e_11 = null):
		if ((J.t((e_11.get("target") if e_11 is Dictionary else J.g(e_11, "target"))) and J.t(J.g((e_11.get("target") if e_11 is Dictionary else J.g(e_11, "target")), "closest"))) and J.t(J.mcall((e_11.get("target") if e_11 is Dictionary else J.g(e_11, "target")), "closest", ["[data-drop]"]))):
			J.mcall(e_11, "preventDefault", [])
			pass
	J.call_static("document", "addEventListener", ["dragover", _f380])
	var _f381 = func(e_12 = null):
		var _t382 = (J.g((e_12.get("target") if e_12 is Dictionary else J.g(e_12, "target")), "closest") if J.t((e_12.get("target") if e_12 is Dictionary else J.g(e_12, "target"))) else (e_12.get("target") if e_12 is Dictionary else J.g(e_12, "target")))
		var t_11 = (J.mcall((e_12.get("target") if e_12 is Dictionary else J.g(e_12, "target")), "closest", ["[data-drop]"]) if (_t382 is Array or _t382 is Dictionary or (_t382 and _t382 == _t382)) else _t382)
		if (not (t_11 is Array or t_11 is Dictionary or (t_11 and t_11 == t_11)) or not J.t((e_12.get("dataTransfer") if e_12 is Dictionary else J.g(e_12, "dataTransfer")))):
			return null
		J.mcall(e_12, "preventDefault", [])
		if J.t(L_GameCuts.cutDrop(J.mcall((e_12.get("dataTransfer") if e_12 is Dictionary else J.g(e_12, "dataTransfer")), "getData", ["text/plain"]), J.mcall(t_11, "getAttribute", ["data-drop"]))):
			J.fcall(L_GamePlayer.save, [])
			J.fcall(render, [])
			pass
	J.call_static("document", "addEventListener", ["drop", _f381])
	var _f383 = func(e_13 = null):
		if L_Scenes.MUSIC is Dictionary: L_Scenes.MUSIC["armed"] = true
		else: J.sk(L_Scenes.MUSIC, "armed", true)
		var b_2 = J.mcall((e_13.get("target") if e_13 is Dictionary else J.g(e_13, "target")), "closest", ["[data-a]"])
		if (not (b_2 is Array or b_2 is Dictionary or (b_2 and b_2 == b_2)) or J.t((b_2.get("disabled") if b_2 is Dictionary else J.g(b_2, "disabled")))):
			return null
		var a_23 = J.g((b_2.get("dataset") if b_2 is Dictionary else J.g(b_2, "dataset")), "a")
		if (((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")) != null) and not J.mc_includes(CONFIRM_ACTS, a_23)):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			pass
		if (J.t(J.gi(ACTIONS, a_23))):
			J.mcall(ACTIONS, J.key(a_23), [J.g((b_2.get("dataset") if b_2 is Dictionary else J.g(b_2, "dataset")), "k")])
			pass
		settled()
	J.call_static("document", "addEventListener", ["click", _f383])
	var _f384 = func(e_14 = null):
		var d_2 = (e_14.get("target") if e_14 is Dictionary else J.g(e_14, "target"))
		if (((d_2 is Array or d_2 is Dictionary or (d_2 and d_2 == d_2)) and J.t((d_2.get("dataset") if d_2 is Dictionary else J.g(d_2, "dataset")))) and J.t(J.g((d_2.get("dataset") if d_2 is Dictionary else J.g(d_2, "dataset")), "det"))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["det"] = ((L_UiIcons.ui.get("det") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "det")) if J.t((L_UiIcons.ui.get("det") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "det"))) else {})
			else: J.sk(L_UiIcons.ui, "det", ((L_UiIcons.ui.get("det") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "det")) if J.t((L_UiIcons.ui.get("det") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "det"))) else {}))
			J.si((L_UiIcons.ui.get("det") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "det")), J.g((d_2.get("dataset") if d_2 is Dictionary else J.g(d_2, "dataset")), "det"), (d_2.get("open") if d_2 is Dictionary else J.g(d_2, "open")))
			pass
	J.call_static("document", "addEventListener", ["toggle", _f384, true])
	var _f385 = func(e_15 = null):
		if (J.t((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target"))) and J.eq(J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "id"), "cxq")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cxq"] = J.mc_slice(J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "value"), 0.0, 40.0)
			else: J.sk(L_UiIcons.ui, "cxq", J.mc_slice(J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "value"), 0.0, 40.0))
			settled()
			return null
		if (J.t((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target"))) and J.eq(J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "id"), "imp")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["imp"] = J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "value")
			else: J.sk(L_UiIcons.ui, "imp", J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "value"))
			pass
		if (J.t((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target"))) and J.eq(J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "id"), "ngcode")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ngcode"] = J.mc_slice(J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "value"), 0.0, 20.0)
			else: J.sk(L_UiIcons.ui, "ngcode", J.mc_slice(J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "value"), 0.0, 20.0))
			pass
		if (J.t((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target"))) and J.eq(J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "id"), "rn")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rn"] = J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "value")
			else: J.sk(L_UiIcons.ui, "rn", J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "value"))
			pass
		if (J.t((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target"))) and J.eq(J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "id"), "lrn")):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lrn"] = J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "value")
			else: J.sk(L_UiIcons.ui, "lrn", J.g((e_15.get("target") if e_15 is Dictionary else J.g(e_15, "target")), "value"))
			pass
	J.call_static("document", "addEventListener", ["input", _f385])
	var _f386 = func(e_16 = null):
		var _t387 = (J.eq(J.g((e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target")), "tagName"), "SELECT") if J.t((e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target"))) else (e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target")))
		var sl_1 = (J.g(J.g((e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target")), "dataset"), "a") if J.t((J.g((e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target")), "dataset") if (_t387 is Array or _t387 is Dictionary or (_t387 and _t387 == _t387)) else _t387)) else (J.g((e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target")), "dataset") if (_t387 is Array or _t387 is Dictionary or (_t387 and _t387 == _t387)) else _t387))
		if ((sl_1 is Array or sl_1 is Dictionary or (sl_1 and sl_1 == sl_1)) and J.t(J.gi(ACTIONS, sl_1))):
			J.mcall(ACTIONS, J.key(sl_1), [J.g((e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target")), "value")])
			settled()
			return null
		var _t388 = (J.eq(J.g((e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target")), "id"), "loadfile") if J.t((e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target"))) else (e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target")))
		var f_1 = (J.gi(J.g((e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target")), "files"), 0.0) if J.t((J.g((e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target")), "files") if (_t388 is Array or _t388 is Dictionary or (_t388 and _t388 == _t388)) else _t388)) else (J.g((e_16.get("target") if e_16 is Dictionary else J.g(e_16, "target")), "files") if (_t388 is Array or _t388 is Dictionary or (_t388 and _t388 == _t388)) else _t388))
		if not (f_1 is Array or f_1 is Dictionary or (f_1 and f_1 == f_1)):
			return null
		if J.gt((f_1.get("size") if f_1 is Dictionary else J.g(f_1, "size")), 2000000.0):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": "That file is too large to be a save.", "c": "bad"}
			else: J.sk(L_UiIcons.ui, "msg", {"m": "That file is too large to be a save.", "c": "bad"})
			settled()
			return null
		var rd = J.new_obj("FileReader", [])
		var _f389 = func():
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["file"] = {"name": (f_1.get("name") if f_1 is Dictionary else J.g(f_1, "name")), "text": J.s(((rd.get("result") if rd is Dictionary else J.g(rd, "result")) if J.t((rd.get("result") if rd is Dictionary else J.g(rd, "result"))) else ""))}
			else: J.sk(L_UiIcons.ui, "file", {"name": (f_1.get("name") if f_1 is Dictionary else J.g(f_1, "name")), "text": J.s(((rd.get("result") if rd is Dictionary else J.g(rd, "result")) if J.t((rd.get("result") if rd is Dictionary else J.g(rd, "result"))) else ""))})
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			settled()
		if rd is Dictionary: rd["onload"] = _f389
		else: J.sk(rd, "onload", _f389)
		J.mcall(rd, "readAsText", [f_1])
	J.call_static("document", "addEventListener", ["change", _f386])
	sgTip = null
	sgTimer = 0.0
	var _f390 = func(e_17 = null):
		if J.eq((e_17.get("pointerType") if e_17 is Dictionary else J.g(e_17, "pointerType")), "touch"):
			return null
		var g_7 = (J.mcall((e_17.get("target") if e_17 is Dictionary else J.g(e_17, "target")), "closest", [".sg[data-k]"]) if J.t(J.g((e_17.get("target") if e_17 is Dictionary else J.g(e_17, "target")), "closest")) else J.g((e_17.get("target") if e_17 is Dictionary else J.g(e_17, "target")), "closest"))
		if (g_7 is Array or g_7 is Dictionary or (g_7 and g_7 == g_7)):
			sgTipShow(g_7)
			pass
	J.call_static("document", "addEventListener", ["pointerover", _f390])
	var _f391 = func(e_18 = null):
		if (J.t(J.g((e_18.get("target") if e_18 is Dictionary else J.g(e_18, "target")), "closest")) and J.t(J.mcall((e_18.get("target") if e_18 is Dictionary else J.g(e_18, "target")), "closest", [".sg[data-k]"]))):
			sgTipHide()
			pass
	J.call_static("document", "addEventListener", ["pointerout", _f391])
	var _f392 = func(e_19 = null):
		var g_8 = (J.mcall((e_19.get("target") if e_19 is Dictionary else J.g(e_19, "target")), "closest", [".sg[data-k]"]) if J.t(J.g((e_19.get("target") if e_19 is Dictionary else J.g(e_19, "target")), "closest")) else J.g((e_19.get("target") if e_19 is Dictionary else J.g(e_19, "target")), "closest"))
		if ((g_8 is Array or g_8 is Dictionary or (g_8 and g_8 == g_8)) and J.eq((e_19.get("pointerType") if e_19 is Dictionary else J.g(e_19, "pointerType")), "touch")):
			sgTipShow(g_8)
			J.fcall(J.get_global("clearTimeout"), [sgTimer])
			sgTimer = J.fcall(J.get_global("setTimeout"), [J.fv(sgTipHide), 2600.0])
			pass
		else:
			if not (g_8 is Array or g_8 is Dictionary or (g_8 and g_8 == g_8)):
				sgTipHide()
				pass
	J.call_static("document", "addEventListener", ["pointerdown", _f392])
	J.call_static("window", "addEventListener", ["scroll", J.fv(sgTipHide), {"passive": true}])
	tsheet = null
	var _f393 = func(e_20 = null):
		if (not J.eq((e_20.get("pointerType") if e_20 is Dictionary else J.g(e_20, "pointerType")), "touch")):
			return null
		var t_12 = tsheetFor((e_20.get("target") if e_20 is Dictionary else J.g(e_20, "target")))
		if ((t_12 is Array or t_12 is Dictionary or (t_12 and t_12 == t_12)) and not (((tsheet is Array or tsheet is Dictionary or (tsheet and tsheet == tsheet)) and not J.t((tsheet.get("hidden") if tsheet is Dictionary else J.g(tsheet, "hidden")))) and J.eq((tsheet.get("textContent") if tsheet is Dictionary else J.g(tsheet, "textContent")), t_12))):
			tsheetShow(t_12)
			pass
		else:
			tsheetHide()
			pass
	J.call_static("document", "addEventListener", ["pointerup", _f393])
	var _f394 = func(e_21 = null):
		if ((J.eq((e_21.get("key") if e_21 is Dictionary else J.g(e_21, "key")), L_GameData.SAVE_KEY) and ((e_21.get("newValue") if e_21 is Dictionary else J.g(e_21, "newValue")) != null)) and not J.t((L_GamePlayer.TAB.get("blocked") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "blocked")))):
			if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["blocked"] = true
			else: J.sk(L_GamePlayer.TAB, "blocked", true)
			var _xs395 = J.exc_save()
			settled()
			pass
			if J.exc != null:
				var _x_18 = J.exc_take()
				pass
			J.exc_restore(_xs395)
			pass
	J.call_static("window", "addEventListener", ["storage", _f394])
	var _f396 = func():
		if J.eq((L_Scenes.VIEW.get("fx") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fx")), "auto"):
			var _xs397 = J.exc_save()
			L_UiView.applyView()
			pass
			if J.exc != null:
				var _e_22 = J.exc_take()
				pass
			J.exc_restore(_xs397)
			pass
	J.call_static("window", "addEventListener", ["resize", _f396])
	var _f398 = func():
		if not J.t((L_Scenes.MUSIC.get("armed") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "armed"))):
			if L_Scenes.MUSIC is Dictionary: L_Scenes.MUSIC["armed"] = true
			else: J.sk(L_Scenes.MUSIC, "armed", true)
			L_Scenes.music()
			pass
	J.call_static("document", "addEventListener", ["pointerdown", _f398, {"once": true}])
	var _f399 = func(e_23 = null):
		if (J.t((e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target"))) and J.eq(J.g((e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target")), "id"), "lrn")):
			if J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), "Escape"):
				J.mcall(e_23, "preventDefault", [])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lren"] = null
				else: J.sk(L_UiIcons.ui, "lren", null)
				settled()
				return null
			if (J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), "Enter") and ((L_UiIcons.ui.get("lren") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lren")) != null)):
				J.mcall(e_23, "preventDefault", [])
				J.mcall(ACTIONS, "loren", [J.s((L_UiIcons.ui.get("lren") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lren")))])
				settled()
				pass
			return null
		if (J.t((e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target"))) and J.eq(J.g((e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target")), "id"), "rn")):
			if J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), "Escape"):
				J.mcall(e_23, "preventDefault", [])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rename"] = null
				else: J.sk(L_UiIcons.ui, "rename", null)
				settled()
				return null
			if (J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), "Enter") and ((L_UiIcons.ui.get("rename") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rename")) != null)):
				J.mcall(e_23, "preventDefault", [])
				J.mcall(ACTIONS, "rename", [J.s((L_UiIcons.ui.get("rename") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rename")))])
				settled()
				pass
			return null
		if ((J.t((e_23.get("ctrlKey") if e_23 is Dictionary else J.g(e_23, "ctrlKey"))) or J.t((e_23.get("metaKey") if e_23 is Dictionary else J.g(e_23, "metaKey")))) or J.t((e_23.get("altKey") if e_23 is Dictionary else J.g(e_23, "altKey")))):
			return null
		var t_13 = (e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target"))
		if ((((((((J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), "Enter") or J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), " ")) and (t_13 is Array or t_13 is Dictionary or (t_13 and t_13 == t_13))) and (not J.eq((t_13.get("tagName") if t_13 is Dictionary else J.g(t_13, "tagName")), "BUTTON"))) and J.t((t_13.get("getAttribute") if t_13 is Dictionary else J.g(t_13, "getAttribute")))) and J.eq(J.mcall(t_13, "getAttribute", ["role"]), "button")) and J.t((t_13.get("dataset") if t_13 is Dictionary else J.g(t_13, "dataset")))) and J.t(J.g((t_13.get("dataset") if t_13 is Dictionary else J.g(t_13, "dataset")), "a"))) and J.t(J.gi(ACTIONS, J.g((t_13.get("dataset") if t_13 is Dictionary else J.g(t_13, "dataset")), "a")))):
			J.mcall(e_23, "preventDefault", [])
			J.mcall(ACTIONS, J.key(J.g((t_13.get("dataset") if t_13 is Dictionary else J.g(t_13, "dataset")), "a")), [J.g((t_13.get("dataset") if t_13 is Dictionary else J.g(t_13, "dataset")), "k")])
			settled()
			return null
		var typing = (J.mc_test(_RE1, J.g((e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target")), "tagName")) if J.t((e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target"))) else (e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target")))
		if J.t((L_UiIcons.ui.get("title") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "title"))):
			if ((not (typing is Array or typing is Dictionary or (typing and typing == typing)) and ((J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), "Enter") or J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), "Escape")) or J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), " "))) and not (J.t((e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target"))) and J.eq(J.g((e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target")), "tagName"), "BUTTON"))):
				J.mcall(e_23, "preventDefault", [])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = false
				else: J.sk(L_UiIcons.ui, "title", false)
				settled()
				pass
			return null
		if (J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), "?") and not (typing is Array or typing is Dictionary or (typing and typing == typing))):
			J.mcall(e_23, "preventDefault", [])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["keys"] = (not J.t((L_UiIcons.ui.get("keys") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "keys"))))
			else: J.sk(L_UiIcons.ui, "keys", (not J.t((L_UiIcons.ui.get("keys") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "keys")))))
			settled()
			return null
		if J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), "Escape"):
			var ch = true
			if J.t((L_UiIcons.ui.get("keys") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "keys"))):
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["keys"] = false
				else: J.sk(L_UiIcons.ui, "keys", false)
				pass
			else:
				if J.t((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm"))):
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
					else: J.sk(L_UiIcons.ui, "confirm", null)
					pass
				else:
					if ((L_UiIcons.ui.get("rename") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rename")) != null):
						if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rename"] = null
						else: J.sk(L_UiIcons.ui, "rename", null)
						pass
					else:
						if ((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") and J.t((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")))) and (not J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates"))):
							L_UiScreens.tabGo("gates")
							pass
						else:
							ch = false
							pass
			if (ch is Array or ch is Dictionary or (ch and ch == ch)):
				J.mcall(e_23, "preventDefault", [])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = null
				else: J.sk(L_UiIcons.ui, "msg", null)
				settled()
				pass
			return null
		if J.t((L_UiIcons.ui.get("keys") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "keys"))):
			return null
		if (((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") and not (typing is Array or typing is Dictionary or (typing and typing == typing))) and J.t((e_23.get("shiftKey") if e_23 is Dictionary else J.g(e_23, "shiftKey")))) and J.mc_test(_RE2, ((e_23.get("code") if e_23 is Dictionary else J.g(e_23, "code")) if J.t((e_23.get("code") if e_23 is Dictionary else J.g(e_23, "code"))) else ""))):
			var b_3 = J.gi(J.mcall(L_UiIcons.app, "querySelectorAll", [".home-subs>button"]), (J.n(J.mc_slice((e_23.get("code") if e_23 is Dictionary else J.g(e_23, "code")), 5.0)) - 1.0))
			if ((b_3 is Array or b_3 is Dictionary or (b_3 and b_3 == b_3)) and J.t(J.g((b_3.get("dataset") if b_3 is Dictionary else J.g(b_3, "dataset")), "k"))):
				J.mcall(e_23, "preventDefault", [])
				J.mcall(ACTIONS, "tab", [J.g((b_3.get("dataset") if b_3 is Dictionary else J.g(b_3, "dataset")), "k")])
				settled()
				pass
			return null
		if ((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") and not (typing is Array or typing is Dictionary or (typing and typing == typing))) and J.mc_test(_RE3, (e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")))):
			var b_4 = J.gi(J.mcall(L_UiIcons.app, "querySelectorAll", [".tabs>.tab:not(.keyhint)"]), (J.n((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key"))) - 1.0))
			if (((b_4 is Array or b_4 is Dictionary or (b_4 and b_4 == b_4)) and not J.t((b_4.get("disabled") if b_4 is Dictionary else J.g(b_4, "disabled")))) and J.t(J.g((b_4.get("dataset") if b_4 is Dictionary else J.g(b_4, "dataset")), "k"))):
				J.mcall(e_23, "preventDefault", [])
				J.mcall(ACTIONS, "tab", [J.g((b_4.get("dataset") if b_4 is Dictionary else J.g(b_4, "dataset")), "k")])
				settled()
				pass
			return null
		if ((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise") and J.t((e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target")))) and not J.mc_test(_RE1, J.g((e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target")), "tagName"))):
			var r_10 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			var ds = ((r_10.get("doors") if r_10 is Dictionary else J.g(r_10, "doors")) if J.t(((not J.t((r_10.get("cleared") if r_10 is Dictionary else J.g(r_10, "cleared")))) if (r_10 is Array or r_10 is Dictionary or (r_10 and r_10 == r_10)) else r_10)) else ((not J.t((r_10.get("cleared") if r_10 is Dictionary else J.g(r_10, "cleared")))) if (r_10 is Array or r_10 is Dictionary or (r_10 and r_10 == r_10)) else r_10))
			var i_19 = ((J.n((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key"))) - 1.0) if J.mc_test(_RE3, (e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key"))) else (-1.0))
			if (((ds is Array or ds is Dictionary or (ds and ds == ds)) and J.ge(i_19, 0.0)) and J.lt(i_19, (float(ds.size()) if ds is Array else J.length_(ds)))):
				J.mcall(e_23, "preventDefault", [])
				J.mcall(ACTIONS, "door", [J.gi(ds, i_19)])
				settled()
				pass
			else:
				var _f400 = func(c_14 = null):
					return (not J.t((c_14.get("tried") if c_14 is Dictionary else J.g(c_14, "tried"))))
				if (((J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), " ") and (r_10 is Array or r_10 is Dictionary or (r_10 and r_10 == r_10))) and J.mc_some((r_10.get("corpses") if r_10 is Dictionary else J.g(r_10, "corpses")), _f400)) and not (J.t((e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target"))) and J.eq(J.g((e_23.get("target") if e_23 is Dictionary else J.g(e_23, "target")), "tagName"), "BUTTON"))):
					J.mcall(e_23, "preventDefault", [])
					J.mcall(ACTIONS, "raisebest", [])
					settled()
					pass
			return null
		if (((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat") and not (typing is Array or typing is Dictionary or (typing and typing == typing))) and J.eq(J.mc_toLowerCase((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key"))), "r")) and J.t(L_GameRuns.canRetry())):
			J.mcall(e_23, "preventDefault", [])
			L_GameRuns.retryRoom()
			settled()
			return null
		if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
			return null
		if (J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), "]") or J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), "[")):
			var f_2 = L_GameRuns.liveFoes()
			if ((float(f_2.size()) if f_2 is Array else J.length_(f_2)) > 1.0):
				J.mcall(e_23, "preventDefault", [])
				var _f401 = func(x_19 = null):
					return J.eq((x_19.get("id") if x_19 is Dictionary else J.g(x_19, "id")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"))
				var i_20 = J.mc_findIndex(f_2, _f401)
				L_GameRuns.setTarget(J.g(J.gi(f_2, J.mod(J.add(i_20, (((float(f_2.size()) if f_2 is Array else J.length_(f_2)) - 1.0) if J.eq((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")), "[") else 1.0)), (float(f_2.size()) if f_2 is Array else J.length_(f_2)))), "id"))
				settled()
				pass
			return null
		if J.eq(J.mc_toLowerCase((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key"))), "g"):
			J.mcall(e_23, "preventDefault", [])
			if J.t(L_GameFaithStory.canGuard()):
				L_GameRuns.act("guard")
				settled()
				pass
			return null
		var ord_ = J.gi(L_UiScreens.ORDER_KEYS, J.mc_toLowerCase((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key"))))
		if (ord_ is Array or ord_ is Dictionary or (ord_ and ord_ == ord_)):
			J.mcall(e_23, "preventDefault", [])
			if J.t(L_GameFaithStory.command(ord_)):
				settled()
				pass
			return null
		var k_230 = J.gi({"1": "strike", "2": "siphon", "3": "ward"}, (e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")))
		if ((not (k_230 is Array or k_230 is Dictionary or (k_230 and k_230 == k_230)) and J.eq(J.mc_toLowerCase((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key"))), "r")) and J.t(L_GamePhasesTown.canUlt())):
			k_230 = "ult"
			pass
		if (not (k_230 is Array or k_230 is Dictionary or (k_230 and k_230 == k_230)) and J.eq(J.mc_toLowerCase((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key"))), "t")):
			J.mcall(e_23, "preventDefault", [])
			if J.t(L_GameBuilds.useSgn()):
				settled()
				pass
			return null
		if (not (k_230 is Array or k_230 is Dictionary or (k_230 and k_230 == k_230)) and J.mc_test(_RE4, (e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key")))):
			var s_2 = J.gi(L_GameSkillsMarket.activeSkills(), (J.n((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key"))) - 4.0))
			if (s_2 is Array or s_2 is Dictionary or (s_2 and s_2 == s_2)):
				k_230 = ("sk:" + J.s((s_2.get("id") if s_2 is Dictionary else J.g(s_2, "id"))))
				pass
			pass
		if not (k_230 is Array or k_230 is Dictionary or (k_230 and k_230 == k_230)):
			var _f402 = func(x_20 = null):
				return J.eq(J.mc_toLowerCase(J.g(L_GameBrew.drinkDef(x_20), "key")), J.mc_toLowerCase((e_23.get("key") if e_23 is Dictionary else J.g(e_23, "key"))))
			var pk = J.mc_find(L_GameBrew.DRINK_IDS, _f402)
			if (pk is Array or pk is Dictionary or (pk and pk == pk)):
				k_230 = ("pot:" + J.s(pk))
				pass
			pass
		if (k_230 is Array or k_230 is Dictionary or (k_230 and k_230 == k_230)):
			J.mcall(e_23, "preventDefault", [])
			L_GameRuns.act(k_230)
			settled()
			pass
	J.call_static("document", "addEventListener", ["keydown", _f399])
	var _f403 = func():
		var cv = [null]
		var cx = [null]
		var W_3 = [null]
		var H = [null]
		var P_ = [null]
		var still = [null]
		var n_12 = [null]
		var size = [null]
		var mk = [null]
		var draw = [null]
		var step = [null]
		var _fn404 = func():
			var d_3 = J.m_min_v([2.0, (J.g(J.builtin("window"), "devicePixelRatio") if J.t(J.g(J.builtin("window"), "devicePixelRatio")) else 1.0)])
			W_3[0] = J.g(J.builtin("window"), "innerWidth")
			H[0] = J.g(J.builtin("window"), "innerHeight")
			J.sk(cv[0], "width", (J.n(W_3[0]) * J.n(d_3)))
			J.sk(cv[0], "height", (J.n(H[0]) * J.n(d_3)))
			J.mcall(cx[0], "setTransform", [d_3, 0.0, 0.0, d_3, 0.0, 0.0])
		size[0] = _fn404
		var _fn405 = func(init = null):
			return {"x": (J.m_random() * J.n(W_3[0])), "y": ((J.m_random() * J.n(H[0])) if (init is Array or init is Dictionary or (init and init == init)) else J.add(H[0], 12.0)), "r": L_GameData.rnd(0.7, 2.2), "vy": L_GameData.rnd(0.12, 0.5), "dx": L_GameData.rnd((-0.12), 0.12), "ph": (J.m_random() * 6.28), "soul": (J.m_random() < 0.65)}
		mk[0] = _fn405
		var _fn406 = func(t_14 = null):
			J.mcall(cx[0], "clearRect", [0.0, 0.0, W_3[0], H[0]])
			var hell = J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["hell"])
			for p_2 in J.iter(P_[0]):
				var a_24 = (0.25 + (0.35 * J.m_sin(J.add(J.div(J.n(t_14), 900.0), (p_2.get("ph") if p_2 is Dictionary else J.g(p_2, "ph"))))))
				var c_15 = (("255,122,60" if J.t((p_2.get("soul") if p_2 is Dictionary else J.g(p_2, "soul"))) else "255,190,90") if (hell is Array or hell is Dictionary or (hell and hell == hell)) else ("143,212,106" if J.t((p_2.get("soul") if p_2 is Dictionary else J.g(p_2, "soul"))) else "224,138,60"))
				J.sk(cx[0], "fillStyle", (((("rgba(" + J.s(c_15)) + ",") + J.s((J.n(a_24) * 0.18))) + ")"))
				J.mcall(cx[0], "beginPath", [])
				J.mcall(cx[0], "arc", [(p_2.get("x") if p_2 is Dictionary else J.g(p_2, "x")), (p_2.get("y") if p_2 is Dictionary else J.g(p_2, "y")), (J.n((p_2.get("r") if p_2 is Dictionary else J.g(p_2, "r"))) * 4.0), 0.0, 6.283])
				J.mc_fill(cx[0])
				J.sk(cx[0], "fillStyle", (((("rgba(" + J.s(c_15)) + ",") + J.s(a_24)) + ")"))
				J.mcall(cx[0], "beginPath", [])
				J.mcall(cx[0], "arc", [(p_2.get("x") if p_2 is Dictionary else J.g(p_2, "x")), (p_2.get("y") if p_2 is Dictionary else J.g(p_2, "y")), (p_2.get("r") if p_2 is Dictionary else J.g(p_2, "r")), 0.0, 6.283])
				J.mc_fill(cx[0])
				pass
		draw[0] = _fn406
		var _fn407 = func(t_15 = null):
			if J.t(J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["calm"])):
				J.fcall(draw[0], [0.0])
				J.fcall(J.get_global("requestAnimationFrame"), [step[0]])
				return null
			var hot = (2.2 if J.t(J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["hell"])) else 1.0)
			var i_21 = 0.0
			var _first408 = true
			while true:
				if not _first408:
					i_21 = J.n(i_21) + 1.0
					pass
				_first408 = false
				if not (J.lt(i_21, J.length_(P_[0]))):
					break
				var p_3 = J.gi(P_[0], i_21)
				var _o409 = p_3
				var _t410 = (J.n((_o409.get("y") if _o409 is Dictionary else J.g(_o409, "y"))) - (J.n((p_3.get("vy") if p_3 is Dictionary else J.g(p_3, "vy"))) * J.n(hot)))
				if _o409 is Dictionary: _o409["y"] = _t410
				else: J.sk(_o409, "y", _t410)
				var _o411 = p_3
				var _t412 = J.add((_o411.get("x") if _o411 is Dictionary else J.g(_o411, "x")), J.add((p_3.get("dx") if p_3 is Dictionary else J.g(p_3, "dx")), (J.m_sin(J.add(J.div(J.n(t_15), 2000.0), (p_3.get("ph") if p_3 is Dictionary else J.g(p_3, "ph")))) * 0.15)))
				if _o411 is Dictionary: _o411["x"] = _t412
				else: J.sk(_o411, "x", _t412)
				if J.lt((p_3.get("y") if p_3 is Dictionary else J.g(p_3, "y")), (-12.0)):
					J.si(P_[0], i_21, J.fcall(mk[0], [false]))
					pass
				pass
			J.fcall(draw[0], [t_15])
			J.fcall(J.get_global("requestAnimationFrame"), [step[0]])
		step[0] = _fn407
		cv[0] = J.call_static("document", "getElementById", ["embers"])
		if (not J.t(cv[0]) or not J.t(J.g(cv[0], "getContext"))):
			for box in [size, mk, draw, step]:   # no canvas (always, in Godot): these functions hold their own boxes, so let go
				box[0] = null
			return null
		cx[0] = J.mcall(cv[0], "getContext", ["2d"])
		W_3[0] = 0.0
		H[0] = 0.0
		P_[0] = []
		still[0] = (J.g(J.fcall(J.get_global("matchMedia"), ["(prefers-reduced-motion: reduce)"]), "matches") if J.t(J.g(J.builtin("window"), "matchMedia")) else J.g(J.builtin("window"), "matchMedia"))
		J.fcall(size[0], [])
		n_12[0] = (22.0 if J.lt(W_3[0], 600.0) else 44.0)
		var i_22 = 0.0
		var _first413 = true
		while true:
			if not _first413:
				i_22 = J.n(i_22) + 1.0
				pass
			_first413 = false
			if not (J.lt(i_22, n_12[0])):
				break
			J.mc_push(P_[0], J.fcall(mk[0], [true]))
			pass
		var _f414 = func():
			J.fcall(size[0], [])
		J.call_static("window", "addEventListener", ["resize", _f414])
		if J.t(still[0]):
			J.fcall(draw[0], [0.0])
			pass
		else:
			J.fcall(J.get_global("requestAnimationFrame"), [step[0]])
			pass
	J.fcall(_f403, [])
	L_UiView.applyView()
	L_GamePlayer.loadGame()
	if J.t((L_GamePlayer.OPEN_HELP.get("on") if L_GamePlayer.OPEN_HELP is Dictionary else J.g(L_GamePlayer.OPEN_HELP, "on"))):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
		else: J.sk(L_UiIcons.ui, "tab", "gates")
		if L_GamePlayer.OPEN_HELP is Dictionary: L_GamePlayer.OPEN_HELP["on"] = false
		else: J.sk(L_GamePlayer.OPEN_HELP, "on", false)
		pass
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t((not J.t((L_Scenes.VIEW.get("notitle") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "notitle"))))) else (not J.t((L_Scenes.VIEW.get("notitle") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "notitle")))))
	else: J.sk(L_UiIcons.ui, "title", (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t((not J.t((L_Scenes.VIEW.get("notitle") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "notitle"))))) else (not J.t((L_Scenes.VIEW.get("notitle") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "notitle"))))))
	settled()
	L_GamePlaylog.plogWrap(ACTIONS)
	var _xs415 = J.exc_save()
	var _f416 = func():
		L_GamePlaylog.plogTabTime(((L_GamePlaylog.PLOG_TAB.get("k") if L_GamePlaylog.PLOG_TAB is Dictionary else J.g(L_GamePlaylog.PLOG_TAB, "k")) if (L_GamePlaylog.PLOG_TAB is Array or L_GamePlaylog.PLOG_TAB is Dictionary or (L_GamePlaylog.PLOG_TAB and L_GamePlaylog.PLOG_TAB == L_GamePlaylog.PLOG_TAB)) else L_GamePlaylog.PLOG_TAB))
		L_GamePlaylog.plogFlush()
	J.call_static("window", "addEventListener", ["pagehide", _f416])
	pass
	if J.exc != null:
		var _e_24 = J.exc_take()
		pass
	J.exc_restore(_xs415)

static func render__f():
	J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "toggle", ["hell", (J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "tower") if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") else (not not (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw")))))])
	J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "toggle", ["fight", (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))])
	var f = J.g(J.builtin("document"), "activeElement")
	var key = null
	if (((f is Array or f is Dictionary or (f and f == f)) and J.t((f.get("dataset") if f is Dictionary else J.g(f, "dataset")))) and J.t(J.g((f.get("dataset") if f is Dictionary else J.g(f, "dataset")), "a"))):
		key = ((("[data-a=\"" + J.s(J.g((f.get("dataset") if f is Dictionary else J.g(f, "dataset")), "a"))) + "\"]") + ((("[data-k=\"" + J.s(J.g((f.get("dataset") if f is Dictionary else J.g(f, "dataset")), "k"))) + "\"]") if J.t(J.g((f.get("dataset") if f is Dictionary else J.g(f, "dataset")), "k")) else ""))
		pass
	var pips = ""
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, L_GameData.WATCHES)):
			break
		pips = (J.s(pips) + (("<i class=\"pip" + (" on" if J.lt(i, (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))) else "")) + "\"></i>"))
		pass
	var tabNote = ("<div class=\"note bad tab-note\"><span>This game was just saved from another tab. This tab has stopped saving so it cannot overwrite that progress. Close one of the tabs, or load the newer save here.</span><button class=\"btn small primary\" data-a=\"tabsync\">Load the newer save</button></div>" if J.t((L_GamePlayer.TAB.get("blocked") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "blocked"))) else "")
	var big = ("<div class=\"note bad tab-note\"><span>The browser refused the last save: its storage for this page is full. Download a save file from Settings now, then clear old save slots or backups.</span></div>" if J.t((L_GamePlayer.TAB.get("full") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "full"))) else ((("<div class=\"note bad tab-note\"><span>Your save is " + J.mc_toFixed(J.div(J.n((L_GamePlayer.TAB.get("size") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "size"))), 1000000.0), 1.0)) + " MB, close to what a browser keeps for one page. Download a save file from Settings to be safe.</span></div>") if J.gt((L_GamePlayer.TAB.get("size") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "size")), L_GamePlayer.SAVE_WARN) else ""))
	var _f2 = func(x = null):
		return ((((("<div class=\"moment " + J.s((x.get("c") if x is Dictionary else J.g(x, "c")))) + ((" big " + J.s((x.get("k") if x is Dictionary else J.g(x, "k")))) if J.t((x.get("k") if x is Dictionary else J.g(x, "k"))) else "")) + "\">") + J.s((x.get("t") if x is Dictionary else J.g(x, "t")))) + "</div>")
	var mo = ((("<div class=\"moments\" role=\"status\">" + J.mc_join(J.mc_map(L_GamePlayer.MOMENTS, _f2), "")) + "</div>") if J.t((float(L_GamePlayer.MOMENTS.size()) if L_GamePlayer.MOMENTS is Array else J.length_(L_GamePlayer.MOMENTS))) else "")
	J.set_len(L_GamePlayer.MOMENTS, 0.0)
	if J.t((L_UiIcons.ui.get("title") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "title"))):
		paintApp("", L_UiScreens.titleHTML(), [], "")
		var _xs3 = J.exc_save()
		L_Scenes.scene()
		pass
		if J.exc != null:
			var _e = J.exc_take()
			pass
		J.exc_restore(_xs3)
		var _xs4 = J.exc_save()
		L_Scenes.music()
		pass
		if J.exc != null:
			var _e_1 = J.exc_take()
			pass
		J.exc_restore(_xs4)
		return null
	var main = (L_UiScreens.battleHTML() if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle") else (L_UiScreens.raiseHTML() if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise") else (L_UiScreens.defeatHTML() if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat") else (L_UiScreens.siegeHTML() if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege") else L_UiScreens.townHTML()))))
	var hdr = ((((((((((((((((((((((("<header class=\"top\"><div class=\"brand\"><svg class=\"sigil\" viewBox=\"0 0 64 64\" width=\"54\" height=\"54\" aria-hidden=\"true\"><g fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.2\"><circle cx=\"32\" cy=\"32\" r=\"30\"/><circle cx=\"32\" cy=\"32\" r=\"24\" stroke-dasharray=\"1.5 3.5\"/><rect x=\"16\" y=\"16\" width=\"32\" height=\"32\"/><rect x=\"16\" y=\"16\" width=\"32\" height=\"32\" transform=\"rotate(45 32 32)\"/><circle cx=\"32\" cy=\"32\" r=\"6\"/><circle cx=\"32\" cy=\"32\" r=\"2\" fill=\"currentColor\"/></g></svg><div><h1>Ledger of the Dead</h1><p class=\"tag\">Every name in this book answers to you.</p></div></div><div class=\"top-meta\">" + ((("<span class=\"ngp-b\" title=\"New Game+\">NG+" + J.s((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")))) + "</span>") if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else "")) + "<span>Day ") + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + "</span>") + ("<button class=\"linkbtn dawn-b\" data-a=\"dawn\" title=\"Today's dawn reports\">Dawn</button>" if ((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") and J.t(J.length_(L_GameBoard.dawnList()))) and (not J.eq(L_GameBoard.dawnMode(), "off"))) else "")) + ((("<span class=\"plan-next\">next: " + J.s(L_GameBoard.planNext())) + "</span>") if J.t(L_GameBoard.planNext()) else "")) + J.s(L_UiPanels.wxChip())) + "<span title=\"Gold\">") + J.s(L_UiPanels.gold(J.g(L_GameData.S, "gold")))) + "</span><span title=\"Each dungeon you enter uses a watch. When the third is spent, the day closes.\">Watches<span class=\"pips\" aria-label=\"") + J.s((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")))) + " of ") + J.s(L_GameData.WATCHES)) + " watches left\">") + J.s(pips)) + "</span></span></div>") + "<button class=\"gearbtn") + (" on" if (J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "settings") and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else "")) + "\" data-a=\"settings\" aria-label=\"Settings\" aria-pressed=\"") + J.s((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t(J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "settings")) else J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "settings")))) + "\"") + (" title=\"Settings: save, load, new game\"" if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") else " disabled title=\"Settings open when you are back in town\"")) + "><svg viewBox=\"0 0 24 24\" width=\"20\" height=\"20\" aria-hidden=\"true\"><path fill=\"currentColor\" fill-rule=\"evenodd\" d=\"M10.3 2h3.4l.5 2.6c.6.2 1.2.5 1.7.9l2.5-.9 1.7 2.9-2 1.7c.1.6.1 1.3 0 1.9l2 1.7-1.7 2.9-2.5-.9c-.5.4-1.1.7-1.7.9l-.5 2.6h-3.4l-.5-2.6c-.6-.2-1.2-.5-1.7-.9l-2.5.9-1.7-2.9 2-1.7a6 6 0 0 1 0-1.9l-2-1.7 1.7-2.9 2.5.9c.5-.4 1.1-.7 1.7-.9zM12 8.6a3.4 3.4 0 1 0 0 6.8 3.4 3.4 0 0 0 0-6.8z\"/></svg></button></header>")
	paintApp(hdr, J.add(J.add(J.add(J.add(tabNote, big), mo), L_UiLedger.tipHTML()), L_UiCodex.cxHeads(main)), J.mc_map(J.mc_filter([L_UiPanels.goalsHTML(), L_UiTown.boardHTML(), L_UiPanels.statusHTML(), L_UiPanels.equipHTML()], J.builtin("Boolean")), J.fv(L_UiCodex.cxHeads)), (L_UiScreens.keysHTML() if J.t((L_UiIcons.ui.get("keys") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "keys"))) else ""))
	var _xs5 = J.exc_save()
	L_UiCodex.cxMark(L_UiIcons.app)
	pass
	if J.exc == null:
		if J.t(J.g(J.builtin("document"), "documentElement")):
			J.sk(J.g(J.builtin("document"), "documentElement"), "lang", (L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")))
			pass
		pass
	if J.exc != null:
		var _e_2 = J.exc_take()
		pass
	J.exc_restore(_xs5)
	if (key is Array or key is Dictionary or (key and key == key)):
		var n = J.mcall(L_UiIcons.app, "querySelector", [key])
		if (n is Array or n is Dictionary or (n and n == n)):
			J.mcall(n, "focus", [{"preventScroll": true}])
			if (J.eq((n.get("tagName") if n is Dictionary else J.g(n, "tagName")), "INPUT") and J.eq((n.get("type") if n is Dictionary else J.g(n, "type")), "search")):
				var l = J.length_((n.get("value") if n is Dictionary else J.g(n, "value")))
				var _xs6 = J.exc_save()
				J.mcall(n, "setSelectionRange", [l, l])
				pass
				if J.exc != null:
					var _e_3 = J.exc_take()
					pass
				J.exc_restore(_xs6)
				pass
			pass
		pass
	var scr = ((J.s((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))) + "|") + J.s(((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")) if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") else (((J.s((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw")) else "g")) + ":") + J.s(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"))) if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else ""))))
	if ((J.t((L_UiIcons.ui.get("scr") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "scr"))) and (not J.eq((L_UiIcons.ui.get("scr") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "scr")), scr))) and J.eq(J.typeof_(J.g(J.builtin("window"), "scrollTo")), "function")):
		var _xs7 = J.exc_save()
		J.call_static("window", "scrollTo", [0.0, 0.0])
		pass
		if J.exc != null:
			var _e_4 = J.exc_take()
			pass
		J.exc_restore(_xs7)
		pass
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["scr"] = scr
	else: J.sk(L_UiIcons.ui, "scr", scr)
	if J.t((L_UiIcons.ui.get("goto") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "goto"))):
		var g = J.call_static("document", "getElementById", [(L_UiIcons.ui.get("goto") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "goto"))])
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["goto"] = null
		else: J.sk(L_UiIcons.ui, "goto", null)
		if ((g is Array or g is Dictionary or (g and g == g)) and J.t((g.get("scrollIntoView") if g is Dictionary else J.g(g, "scrollIntoView")))):
			var _xs8 = J.exc_save()
			J.mcall(g, "scrollIntoView", [{"block": "start", "behavior": ("auto" if J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm"))) else "smooth")}])
			pass
			if J.exc != null:
				var _e_5 = J.exc_take()
				pass
			J.exc_restore(_xs8)
			pass
		pass
	if (J.t((L_UiIcons.ui.get("shake") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "shake"))) and not J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm")))):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["shake"] = false
		else: J.sk(L_UiIcons.ui, "shake", false)
		var w = J.mcall(L_UiIcons.app, "querySelector", [".main > .win"])
		if (w is Array or w is Dictionary or (w and w == w)):
			J.mc_add((w.get("classList") if w is Dictionary else J.g(w, "classList")), "shake")
			pass
		pass
	var _xs9 = J.exc_save()
	L_Scenes.bossBg()
	pass
	if J.exc != null:
		var _e_6 = J.exc_take()
		pass
	J.exc_restore(_xs9)
	var _xs10 = J.exc_save()
	L_Scenes.scene()
	pass
	if J.exc != null:
		var _e_7 = J.exc_take()
		pass
	J.exc_restore(_xs10)
	var _xs11 = J.exc_save()
	L_UiScreens.srAnnounce()
	pass
	if J.exc != null:
		var _e_8 = J.exc_take()
		pass
	J.exc_restore(_xs11)
	var _xs12 = J.exc_save()
	L_Scenes.music()
	pass
	if J.exc != null:
		var _e_9 = J.exc_take()
		pass
	J.exc_restore(_xs12)
	var _xs13 = J.exc_save()
	L_Fx.fxSync()
	pass
	if J.exc != null:
		var _e_10 = J.exc_take()
		pass
	J.exc_restore(_xs13)
	J.fcall(L_GamePlayer.save, [])

static func paintApp(hdr = null, mainH = null, rail = null, tail = null):
	var P_ = PAINTED
	var top = (L_UiIcons.app.get("firstElementChild") if L_UiIcons.app is Dictionary else J.g(L_UiIcons.app, "firstElementChild"))
	var m = (J.mcall(L_UiIcons.app, "querySelector", [".main"]) if (top is Array or top is Dictionary or (top and top == top)) else top)
	var r = (J.mcall(L_UiIcons.app, "querySelector", [".rail"]) if (top is Array or top is Dictionary or (top and top == top)) else top)
	var _f1 = func(el = null):
		var _xs2 = J.exc_save()
		L_UiView.trDom(el)
		pass
		if J.exc != null:
			var _e = J.exc_take()
			pass
		J.exc_restore(_xs2)
	var tr_ = _f1
	if ((((((((top is Array or top is Dictionary or (top and top == top)) and J.eq(top, (P_.get("top") if P_ is Dictionary else J.g(P_, "top")))) and J.t((P_.get("hdr") if P_ is Dictionary else J.g(P_, "hdr")))) and (hdr is Array or hdr is Dictionary or (hdr and hdr == hdr))) and (m is Array or m is Dictionary or (m and m == m))) and (r is Array or r is Dictionary or (r and r == r))) and J.eq((P_.get("lang") if P_ is Dictionary else J.g(P_, "lang")), (L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")))) and J.eq((P_.get("tail") if P_ is Dictionary else J.g(P_, "tail")), tail)):
		if (not J.eq((P_.get("hdr") if P_ is Dictionary else J.g(P_, "hdr")), hdr)):
			if top is Dictionary: top["outerHTML"] = hdr
			else: J.sk(top, "outerHTML", hdr)
			J.fcall(tr_, [(L_UiIcons.app.get("firstElementChild") if L_UiIcons.app is Dictionary else J.g(L_UiIcons.app, "firstElementChild"))])
			pass
		if ((not J.eq((P_.get("main") if P_ is Dictionary else J.g(P_, "main")), mainH)) or J.t((L_UiIcons.ui.get("shake") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "shake")))):
			if m is Dictionary: m["innerHTML"] = mainH
			else: J.sk(m, "innerHTML", mainH)
			J.fcall(tr_, [m])
			pass
		var old = ((P_.get("rail") if P_ is Dictionary else J.g(P_, "rail")) if J.t((P_.get("rail") if P_ is Dictionary else J.g(P_, "rail"))) else [])
		var kids = (r.get("children") if r is Dictionary else J.g(r, "children"))
		if ((J.eq((float(old.size()) if old is Array else J.length_(old)), (float(rail.size()) if rail is Array else J.length_(rail))) and (kids is Array or kids is Dictionary or (kids and kids == kids))) and J.eq((float(kids.size()) if kids is Array else J.length_(kids)), (float(rail.size()) if rail is Array else J.length_(rail)))):
			var _f3 = func(x = null, i = null):
				if (not J.eq(x, J.gi(old, i))):
					J.sk(J.gi(kids, i), "outerHTML", x)
					J.fcall(tr_, [J.gi((r.get("children") if r is Dictionary else J.g(r, "children")), i)])
					pass
			J.mc_forEach(rail, _f3)
			pass
		else:
			if (not J.eq(J.mc_join(old, ""), J.mc_join(rail, ""))):
				if r is Dictionary: r["innerHTML"] = J.mc_join(rail, "")
				else: J.sk(r, "innerHTML", J.mc_join(rail, ""))
				J.fcall(tr_, [r])
				pass
		pass
	else:
		if L_UiIcons.app is Dictionary: L_UiIcons.app["innerHTML"] = ((((((J.s(hdr) + "<div class=\"layout\"><div class=\"main\">") + J.s(mainH)) + "</div><aside class=\"rail\">") + J.mc_join(rail, "")) + "</aside></div>") + J.s(tail))
		else: J.sk(L_UiIcons.app, "innerHTML", ((((((J.s(hdr) + "<div class=\"layout\"><div class=\"main\">") + J.s(mainH)) + "</div><aside class=\"rail\">") + J.mc_join(rail, "")) + "</aside></div>") + J.s(tail)))
		J.fcall(tr_, [L_UiIcons.app])
		pass
	J.call_static("Object", "assign", [P_, {"top": (L_UiIcons.app.get("firstElementChild") if L_UiIcons.app is Dictionary else J.g(L_UiIcons.app, "firstElementChild")), "hdr": hdr, "main": mainH, "rail": rail, "tail": tail, "lang": (L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang"))}])

static func settled():
	sgTipHide()
	if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		L_GamePlayer.cmdSync()
		pass
	L_GamePlayer.checkTitles()
	var _xs1 = J.exc_save()
	L_GameFaithStory.loreCheck()
	pass
	if J.exc != null:
		var _e = J.exc_take()
		pass
	J.exc_restore(_xs1)
	J.fcall(render, [])

static func vowAsk(k = null):
	if (not J.t(L_GamePantheon.vowWarn(k)) or J.eq((L_UiIcons.ui.get("vowOk") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vowOk")), J.add(k, (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		return false
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["vowOk"] = J.add(k, (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	else: J.sk(L_UiIcons.ui, "vowOk", J.add(k, (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["msg"] = {"m": ((("Raising another body breaks your vow to Morrow (no more than " + J.s(L_GamePantheon.MORROW_RAISE)) + " in a run). Press again to raise anyway.") if (k is String and k == "raise") else "Selling a trophy breaks your vow to Ulm. Press again to sell anyway."), "c": "bad"}
	else: J.sk(L_UiIcons.ui, "msg", {"m": ((("Raising another body breaks your vow to Morrow (no more than " + J.s(L_GamePantheon.MORROW_RAISE)) + " in a run). Press again to raise anyway.") if (k is String and k == "raise") else "Selling a trophy breaks your vow to Ulm. Press again to sell anyway."), "c": "bad"})
	return true

static func sgTipShow(g = null):
	if not (sgTip is Array or sgTip is Dictionary or (sgTip and sgTip == sgTip)):
		sgTip = J.call_static("document", "createElement", ["div"])
		if sgTip is Dictionary: sgTip["id"] = "sgtip"
		else: J.sk(sgTip, "id", "sgtip")
		J.mcall(sgTip, "setAttribute", ["role", "tooltip"])
		J.mcall(J.g(J.builtin("document"), "body"), "appendChild", [sgTip])
		pass
	var h = (J.g((g.get("dataset") if g is Dictionary else J.g(g, "dataset")), "h") if J.t(J.g((g.get("dataset") if g is Dictionary else J.g(g, "dataset")), "h")) else J.gi(L_UiIcons.SG_HINT, J.g((g.get("dataset") if g is Dictionary else J.g(g, "dataset")), "k")))
	var b = J.call_static("document", "createElement", ["b"])
	var _t1 = J.mcall(g, "getAttribute", ["aria-label"])
	if b is Dictionary: b["textContent"] = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else "")
	else: J.sk(b, "textContent", (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else ""))
	J.mcall(sgTip, "replaceChildren", [b])
	if (h is Array or h is Dictionary or (h and h == h)):
		var s = J.call_static("document", "createElement", ["span"])
		if s is Dictionary: s["textContent"] = (L_UiView.trText(h) if J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr") else h)
		else: J.sk(s, "textContent", (L_UiView.trText(h) if J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr") else h))
		J.mcall(sgTip, "appendChild", [s])
		pass
	if sgTip is Dictionary: sgTip["hidden"] = false
	else: J.sk(sgTip, "hidden", false)
	var r = J.mcall(g, "getBoundingClientRect", [])
	var w = (sgTip.get("offsetWidth") if sgTip is Dictionary else J.g(sgTip, "offsetWidth"))
	var th = (sgTip.get("offsetHeight") if sgTip is Dictionary else J.g(sgTip, "offsetHeight"))
	J.sk((sgTip.get("style") if sgTip is Dictionary else J.g(sgTip, "style")), "left", (J.s(J.m_max_v([8.0, J.m_min_v([((J.n(J.get_global("innerWidth")) - J.n(w)) - 8.0), (J.n(J.add((r.get("left") if r is Dictionary else J.g(r, "left")), J.div(J.n((r.get("width") if r is Dictionary else J.g(r, "width"))), 2.0))) - J.div(J.n(w), 2.0))])])) + "px"))
	J.sk((sgTip.get("style") if sgTip is Dictionary else J.g(sgTip, "style")), "top", (J.s((J.add((r.get("bottom") if r is Dictionary else J.g(r, "bottom")), 8.0) if (((J.n((r.get("top") if r is Dictionary else J.g(r, "top"))) - J.n(th)) - 8.0) < 8.0) else ((J.n((r.get("top") if r is Dictionary else J.g(r, "top"))) - J.n(th)) - 8.0))) + "px"))

static func sgTipHide():
	if (sgTip is Array or sgTip is Dictionary or (sgTip and sgTip == sgTip)):
		if sgTip is Dictionary: sgTip["hidden"] = true
		else: J.sk(sgTip, "hidden", true)
		pass
	J.fcall(J.get_global("clearTimeout"), [sgTimer])

static func tsheetShow(t = null):
	if not (tsheet is Array or tsheet is Dictionary or (tsheet and tsheet == tsheet)):
		tsheet = J.call_static("document", "createElement", ["div"])
		if tsheet is Dictionary: tsheet["id"] = "tsheet"
		else: J.sk(tsheet, "id", "tsheet")
		J.mcall(tsheet, "setAttribute", ["role", "status"])
		J.mcall(J.g(J.builtin("document"), "body"), "appendChild", [tsheet])
		pass
	if tsheet is Dictionary: tsheet["textContent"] = t
	else: J.sk(tsheet, "textContent", t)
	if tsheet is Dictionary: tsheet["hidden"] = false
	else: J.sk(tsheet, "hidden", false)

static func tsheetHide():
	if (tsheet is Array or tsheet is Dictionary or (tsheet and tsheet == tsheet)):
		if tsheet is Dictionary: tsheet["hidden"] = true
		else: J.sk(tsheet, "hidden", true)
		pass

static func tsheetFor(el = null):
	var t = (J.mcall(el, "closest", ["[title]"]) if J.t(((el.get("closest") if el is Dictionary else J.g(el, "closest")) if (el is Array or el is Dictionary or (el and el == el)) else el)) else ((el.get("closest") if el is Dictionary else J.g(el, "closest")) if (el is Array or el is Dictionary or (el and el == el)) else el))
	return (J.mcall(t, "getAttribute", ["title"]) if ((t is Array or t is Dictionary or (t and t == t)) and not J.t(J.mcall(t, "closest", ["button,a,input,select,textarea,summary,[data-a],.sg,#tsheet"]))) else null)

static var _RE0 = J.re("^r[0-5]$", "")
static var _RE1 = J.re("^(INPUT|TEXTAREA|SELECT)$", "")
static var _RE2 = J.re("^Digit[1-9]$", "")
static var _RE3 = J.re("^[1-9]$", "")
static var _RE4 = J.re("^[4-9]$", "")
