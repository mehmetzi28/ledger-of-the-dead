# Translated from src/groups/town.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_Town
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
		var _finite = (_d2.get("finite") if _d2 is Dictionary else J.g(_d2, "finite"))
		var _fmt = (_d2.get("fmt") if _d2 is Dictionary else J.g(_d2, "fmt"))
		var _BAD_TEXT = (_d2.get("BAD_TEXT") if _d2 is Dictionary else J.g(_d2, "BAD_TEXT"))
		var _cleanHTML = (_d2.get("cleanHTML") if _d2 is Dictionary else J.g(_d2, "cleanHTML"))
		var _mulberry32 = (_d2.get("mulberry32") if _d2 is Dictionary else J.g(_d2, "mulberry32"))
		var _seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var _fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var _seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var _H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var _fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var _raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var _wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
		var _canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var _firstDiff = (_d2.get("firstDiff") if _d2 is Dictionary else J.g(_d2, "firstDiff"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var _TABS = (_d2.get("TABS") if _d2 is Dictionary else J.g(_d2, "TABS"))
		var _richState = (_d2.get("richState") if _d2 is Dictionary else J.g(_d2, "richState"))
		var invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var _NODE = (_d2.get("NODE") if _d2 is Dictionary else J.g(_d2, "NODE"))
		var _bossFight = (_d2.get("bossFight") if _d2 is Dictionary else J.g(_d2, "bossFight"))
		var _earn = (_d2.get("earn") if _d2 is Dictionary else J.g(_d2, "earn"))
		var _eventScene = (_d2.get("eventScene") if _d2 is Dictionary else J.g(_d2, "eventScene"))
		var _cursedRun = (_d2.get("cursedRun") if _d2 is Dictionary else J.g(_d2, "cursedRun"))
		var _wonRoom = (_d2.get("wonRoom") if _d2 is Dictionary else J.g(_d2, "wonRoom"))
		var _master = (_d2.get("master") if _d2 is Dictionary else J.g(_d2, "master"))
		var _board = (_d2.get("board") if _d2 is Dictionary else J.g(_d2, "board"))
		var cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var _f3 = func():
			var _f4 = func():
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(ok, [(not J.t(L_GamePhasesTown.build("crypt"))), "no gold"])
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				J.fcall(ok, [L_GamePhasesTown.build("crypt")])
				J.fcall(eq, [L_GamePhasesTown.bl("crypt"), 1.0])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), (1000000.0 - J.n(J.gi((L_GamePhasesTown.BUILD_COST[0] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 0 else J.gi(L_GamePhasesTown.BUILD_COST, 0.0)), 0.0)))])
				J.fcall(ok, [(not J.t(L_GamePhasesTown.build("crypt"))), "level 2 needs dust"])
				if L_GameData.S is Dictionary: L_GameData.S["dust"] = 200.0
				else: J.sk(L_GameData.S, "dust", 200.0)
				J.fcall(ok, [L_GamePhasesTown.build("crypt")])
				J.fcall(ok, [L_GamePhasesTown.build("crypt")])
				J.fcall(eq, [L_GamePhasesTown.bl("crypt"), 3.0])
				J.fcall(eq, [(L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), ((200.0 - J.n(J.gi((L_GamePhasesTown.BUILD_COST[1] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 1 else J.gi(L_GamePhasesTown.BUILD_COST, 1.0)), 1.0))) - J.n(J.gi((L_GamePhasesTown.BUILD_COST[2] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 2 else J.gi(L_GamePhasesTown.BUILD_COST, 2.0)), 1.0)))])
				if L_GameData.S is Dictionary: L_GameData.S["dust"] = 10000.0
				else: J.sk(L_GameData.S, "dust", 10000.0)
				J.fcall(ok, [(not J.t(L_GamePhasesTown.build("crypt"))), "level 4 waits for the Throne"])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", J.call_static("Object", "assign", [(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr")) else {}), {"5": 1.0}]))
				var _t5 = L_GamePhasesTown.build("crypt")
				J.fcall(ok, [(L_GamePhasesTown.build("crypt") if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)])
				J.fcall(eq, [L_GamePhasesTown.bl("crypt"), L_GamePhasesTown.BUILD_MAX])
				J.fcall(ok, [(not J.t(L_GamePhasesTown.build("crypt"))), "maxed"])
				J.fcall(eq, [L_GamePhasesTown.buildCost("crypt"), null])
				J.fcall(ok, [(not J.t(L_GamePhasesTown.build("nope")))])
				J.fcall(arena, [[J.fcall(foe, [])]])
				J.fcall(ok, [(not J.t(L_GamePhasesTown.build("forge"))), "not in battle"])
				J.fcall(eq, [L_GamePhasesTown.bl("forge"), 0.0])
			var _f6 = func():
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.fcall(setLvl, [60.0])
				J.sk((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "will", 100.0)
				J.fcall(eq, [L_GamePlayer.slots(), L_GamePlayer.ARMY_CAP])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt", 2.0)
				J.fcall(eq, [L_GamePlayer.slots(), J.add(L_GamePlayer.ARMY_CAP, 2.0), "Crypt lifts the cap"])
				var it = J.fcall(give, ["3-wa"])
				var r0 = L_GameRuns.reforgeCost(it)
				var e0 = L_GamePhasesTown.enchCost(it)
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "forge", 2.0)
				J.fcall(eq, [L_GameRuns.reforgeCost(it), J.m_round(((J.n(L_GameSkillsMarket.buyPrice(J.gi(L_GameData.ITEM, "3-wa"))) * J.n(L_GameData.REFORGE_COST)) * 0.7))])
				var _t7 = J.lt(L_GamePhasesTown.enchCost(it), e0)
				J.fcall(ok, [(J.lt(L_GameRuns.reforgeCost(it), r0) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)])
				J.fcall(setLvl, [1.0])
				J.sk((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "will", 4.0)
				var c = J.fcall(corpse, [{}])
				var ch = L_GameRuns.raiseChance(c)
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "ossuary", 1.0)
				J.fcall(eq, [L_GameRuns.raiseChance(c), J.add(ch, 3.0)])
				var m0 = L_GamePlayer.pMana()
				var mn = J.fcall(mkMinion, [{"lvl": 1.0}])
				var ec = L_GameSkillsMarket.empowerCost(mn)
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "altar", 2.0)
				J.fcall(near, [L_GamePlayer.pMana(), (J.n(m0) * 1.1), 1.0])
				J.fcall(eq, [L_GameSkillsMarket.empowerCost(mn), J.m_round(((J.n(L_GameData.mneed(1.0)) * 0.6) * 0.76))])
				J.fcall(ok, [J.le(L_GameSkillsMarket.empowerCost(mn), ec)])
				mn.lvl = 50.0
				J.fcall(eq, [L_GameSkillsMarket.empowerCost(mn), J.m_round(((J.n(L_GameData.mneed(L_GameForge.softLv(50.0))) * 0.6) * 0.76)), "past level 35 the price grows as slowly as income does"])
				var P_l = L_GameData.S.player
				var lv0 = P_l.lvl
				P_l.lvl = 60.0
				J.fcall(eq, [L_GameSkillsMarket.altarK(mn), L_GameSkillsMarket.ALTAR_CATCH, "half price far under your level"])
				P_l.lvl = 55.0
				J.fcall(eq, [L_GameSkillsMarket.altarK(mn), 1.0, "full price five levels under it"])
				P_l.lvl = lv0
			return J.fcall(J.get_global("steps"), [["buildings cost gold, then bone dust, wait for the Throne past level 3 and stop at level 5", _f4], ["each building changes its numbers", _f6]])
		J.fcall(test, ["Town: buildings cost gold, then bone dust, wait for the Throne past level 3 and stop at level 5; each building changes its numbers", _f3])
		var _f8 = func():
			var _f9 = func():
				J.fcall(eq, [J.mc_join([L_GamePhasesTown.B_FORGE, L_GamePhasesTown.B_OSS, L_GamePhasesTown.B_ALT_MANA, L_GamePhasesTown.B_ALT_COST]), "0.15,3,0.05,0.12", "measured 2026-11-15 (Altar discount 10% to 12%)"])
				J.fcall(eq, [J.call_static("JSON", "stringify", [L_GamePhasesTown.buildCost("ossuary")]), J.call_static("JSON", "stringify", [(L_GamePhasesTown.BUILD_COST[0] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 0 else J.gi(L_GamePhasesTown.BUILD_COST, 0.0))])])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "ossuary", 1.0)
				J.fcall(eq, [J.call_static("JSON", "stringify", [L_GamePhasesTown.buildCost("ossuary")]), J.call_static("JSON", "stringify", [(L_GamePhasesTown.BUILD_COST[0] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 0 else J.gi(L_GamePhasesTown.BUILD_COST, 0.0))]), "level 2 at the level-1 price"])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "ossuary", 2.0)
				J.fcall(eq, [J.call_static("JSON", "stringify", [L_GamePhasesTown.buildCost("ossuary")]), J.call_static("JSON", "stringify", [(L_GamePhasesTown.BUILD_COST[1] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 1 else J.gi(L_GamePhasesTown.BUILD_COST, 1.0))])])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "ossuary", 3.0)
				J.fcall(eq, [J.call_static("JSON", "stringify", [L_GamePhasesTown.buildCost("ossuary")]), J.call_static("JSON", "stringify", [(L_GamePhasesTown.BUILD_COST[2] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 2 else J.gi(L_GamePhasesTown.BUILD_COST, 2.0))])])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "ossuary", L_GamePhasesTown.BUILD_MAX)
				J.fcall(eq, [L_GamePhasesTown.buildCost("ossuary"), null])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "ossuary", 3.0)
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "forge", 2.0)
				J.fcall(eq, [J.call_static("JSON", "stringify", [L_GamePhasesTown.buildCost("forge")]), J.call_static("JSON", "stringify", [(L_GamePhasesTown.BUILD_COST[1] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 1 else J.gi(L_GamePhasesTown.BUILD_COST, 1.0))])])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt", 1.0)
				J.fcall(eq, [J.call_static("JSON", "stringify", [L_GamePhasesTown.buildCost("crypt")]), J.call_static("JSON", "stringify", [(L_GamePhasesTown.BUILD_COST[1] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 1 else J.gi(L_GamePhasesTown.BUILD_COST, 1.0))]), "Crypt untouched"])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "altar", 2.0)
				J.fcall(eq, [J.call_static("JSON", "stringify", [L_GamePhasesTown.buildCost("altar")]), J.call_static("JSON", "stringify", [(L_GamePhasesTown.BUILD_COST[2] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 2 else J.gi(L_GamePhasesTown.BUILD_COST, 2.0))])])
				J.fcall(setLvl, [6.0])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
				else: J.sk(L_UiIcons.ui, "tab", "town")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tlist"] = true
				else: J.sk(L_UiIcons.ui, "tlist", true)
				var h = J.fcall(renderAll, ["town now"])
				for s in J.iter([(("Now: +1 army slot, +" + J.s(L_GamePlayer.RESERVE_CRYPT)) + " Reserve places."), "Now: reforging and enchanting 30% cheaper.", "Now: +9% raise chance.", "Now: +10% max mana, Bone Altar 24% cheaper."]):
					J.fcall(ok, [J.mc_includes(h, s), s])
					pass
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {}
				else: J.sk(L_GameData.S, "build", {})
				J.fcall(ok, [(not J.mc_test(_RE0, J.fcall(renderAll, ["none"]))), "nothing built, no line"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tlist"] = false
				else: J.sk(L_UiIcons.ui, "tlist", false)
				J.fcall(eq, [L_UiView.trText("Now: +9% raise chance."), "Şu an: +%9 diriltme şansı."])
				J.fcall(eq, [L_UiView.trText("Now: +2 army slots"), "Şu an: +2 ordu yeri"])
				J.fcall(eq, [L_UiView.trText("Now: +10% max mana, Bone Altar 24% cheaper"), "Şu an: +%10 azami mana, Kemik Sunağı %24 daha ucuz"])
				J.fcall(ok, [J.mc_test(_RE1, J.fcall(cdx, ["town"])), "Codex"])
			var _f10 = func():
				var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk_acc(L_GameData.S, "gold", 10000.0)
				if P__1 is Dictionary: P__1["mana"] = L_GamePlayer.pMana()
				else: J.sk(P__1, "mana", L_GamePlayer.pMana())
				J.fcall(ok, [L_GamePhasesTown.build("altar")])
				J.fcall(eq, [(P__1.get("mana") if P__1 is Dictionary else J.g(P__1, "mana")), L_GamePlayer.pMana()])
				J.fcall(invariants, ["altar"])
			return J.fcall(J.get_global("steps"), [["measured building numbers, the cheaper Forge and Ossuary steps, and what each gives now on the Town tab", _f9], ["building the Altar fills the new mana at once, like gear", _f10]])
		J.fcall(test, ["Town: measured building numbers, the cheaper Forge and Ossuary steps, and what each gives now on the Town tab; building the Altar fills the new mana at once, like gear", _f8])
		var _f11 = func():
			J.fcall(setLvl, [6.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}]))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			var h_1 = J.fcall(renderAll, ["town"])
			var _t12 = J.mc_test(_RE2, h_1)
			J.fcall(ok, [(J.mc_test(_RE3, L_UiArmy.fleshPitHTML()) if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else _t12)])
			J.sk_acc(L_GameData.S, "gold", 10000.0)
			J.mcall(L_UiInput.ACTIONS, "build", ["ossuary"])
			J.fcall(eq, [L_GamePhasesTown.bl("ossuary"), 1.0])
			J.fcall(ok, [(J.mc_test(_RE4, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m")) if J.t((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))) else (L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")))])
			var g = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 1.0}, "build": {"crypt": 2.0, "forge": 9.0, "fake": 1.0, "altar": "x", "ossuary": 0.0}, "dust": (-5.0)})
			J.fcall(eq, [J.call_static("JSON", "stringify", [(g.get("build") if g is Dictionary else J.g(g, "build"))]), (("{\"crypt\":2,\"forge\":" + J.s(L_GamePhasesTown.BUILD_MAX)) + "}")])
			J.fcall(eq, [(g.get("dust") if g is Dictionary else J.g(g, "dust")), 0.0])
			var o = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 1.0}})
			J.fcall(eq, [J.call_static("JSON", "stringify", [(o.get("build") if o is Dictionary else J.g(o, "build"))]), "{}"])
			J.fcall(eq, [(o.get("dust") if o is Dictionary else J.g(o, "dust")), 0.0])
			J.fcall(eq, [(o.get("bounty") if o is Dictionary else J.g(o, "bounty")), null])
		J.fcall(test, ["Town: the Town tab shows the buildings; saves keep only valid buildings and dust", _f11])
		var _f13 = func():
			J.fcall(setLvl, [6.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}]))
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"forge": 1.0}
			else: J.sk(L_GameData.S, "build", {"forge": 1.0})
			J.sk_acc(L_GameData.S, "gold", 0.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bsel"] = null
			else: J.sk(L_UiIcons.ui, "bsel", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tlist"] = false
			else: J.sk(L_UiIcons.ui, "tlist", false)
			var h_2 = J.fcall(renderAll, ["village"])
			var _t14 = J.mc_match(h_2, J.re("class=\"vb[^\"]*\" data-a=\"bsel\"", "g"))
			J.fcall(eq, [J.length_((_t14 if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else [])), J.length_(J.mc_filter(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), J.fv(L_GameTown2.bOpen))), "a button per open building"])
			J.fcall(ok, [J.mc_test(_RE5, h_2), "built is lit"])
			var _t15 = J.mc_test(_RE6, h_2)
			J.fcall(ok, [(J.mc_test(_RE7, h_2) if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else _t15), "the first is open; unbuilt ones are ruins"])
			var _t16 = J.mc_match(h_2, J.re("data-a=\"build\" data-k=", "g"))
			J.fcall(eq, [J.length_((_t16 if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else [])), 1.0, "only the open building's row"])
			J.mcall(L_UiInput.ACTIONS, "bsel", ["altar"])
			h_2 = J.fcall(renderAll, ["altar"])
			var _t17 = J.mc_test(_RE8, h_2)
			J.fcall(ok, [((not J.mc_test(_RE2, h_2)) if (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)) else _t17), "pressing a building opens its row"])
			J.sk_acc(L_GameData.S, "gold", 10000.0)
			J.fcall(ok, [J.mc_test(_RE9, J.fcall(renderAll, ["can"])), "affordable is marked"])
			J.mcall(L_UiInput.ACTIONS, "bsel", ["list"])
			h_2 = J.fcall(renderAll, ["list"])
			var _t18 = J.mc_match(h_2, J.re("data-a=\"build\" data-k=", "g"))
			J.fcall(eq, [J.length_((_t18 if (_t18 is Array or _t18 is Dictionary or (_t18 and _t18 == _t18)) else [])), J.length_(J.mc_filter(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), J.fv(L_GameTown2.bOpen))), "List: every row"])
			J.fcall(ok, [(not J.mc_test(_RE10, h_2)), "no building picked in List"])
			J.mcall(L_UiInput.ACTIONS, "bsel", ["list"])
			J.mcall(L_UiInput.ACTIONS, "bsel", ["nope"])
			J.fcall(eq, [(L_UiIcons.ui.get("bsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "bsel")), "altar", "unknown keys are ignored"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bsel"] = null
			else: J.sk(L_UiIcons.ui, "bsel", null)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _t19 = (not J.eq(L_UiView.trText("Show every building as a list"), "Show every building as a list"))
			var _t20 = ((not J.eq(L_UiView.trText("Can build"), "Can build")) if (_t19 is Array or _t19 is Dictionary or (_t19 and _t19 == _t19)) else _t19)
			J.fcall(ok, [(J.eq(L_UiView.trText("Sealed · Lv 12"), "Mühürlü · Sv 12") if (_t20 is Array or _t20 is Dictionary or (_t20 and _t20 == _t20)) else _t20), "Turkish"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test, ["Town: the village shows one building per BUILD entry; pressing one opens its row, List shows them all", _f13])
	J.fcall(_f1, [])
	var _f21 = func():
		var _d22 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d22.get("test") if _d22 is Dictionary else J.g(_d22, "test"))
		var ok_1 = (_d22.get("ok") if _d22 is Dictionary else J.g(_d22, "ok"))
		var eq_1 = (_d22.get("eq") if _d22 is Dictionary else J.g(_d22, "eq"))
		var _near_1 = (_d22.get("near") if _d22 is Dictionary else J.g(_d22, "near"))
		var _finite_1 = (_d22.get("finite") if _d22 is Dictionary else J.g(_d22, "finite"))
		var _fmt_1 = (_d22.get("fmt") if _d22 is Dictionary else J.g(_d22, "fmt"))
		var _BAD_TEXT_1 = (_d22.get("BAD_TEXT") if _d22 is Dictionary else J.g(_d22, "BAD_TEXT"))
		var _cleanHTML_1 = (_d22.get("cleanHTML") if _d22 is Dictionary else J.g(_d22, "cleanHTML"))
		var _mulberry32_1 = (_d22.get("mulberry32") if _d22 is Dictionary else J.g(_d22, "mulberry32"))
		var seed__1 = (_d22.get("seed") if _d22 is Dictionary else J.g(_d22, "seed"))
		var _fix_1 = (_d22.get("fix") if _d22 is Dictionary else J.g(_d22, "fix"))
		var _seq_1 = (_d22.get("seq") if _d22 is Dictionary else J.g(_d22, "seq"))
		var _H_1 = (_d22.get("H") if _d22 is Dictionary else J.g(_d22, "H"))
		var _fresh_1 = (_d22.get("fresh") if _d22 is Dictionary else J.g(_d22, "fresh"))
		var setLvl_1 = (_d22.get("setLvl") if _d22 is Dictionary else J.g(_d22, "setLvl"))
		var foe_1 = (_d22.get("foe") if _d22 is Dictionary else J.g(_d22, "foe"))
		var arena_1 = (_d22.get("arena") if _d22 is Dictionary else J.g(_d22, "arena"))
		var _mkMinion_1 = (_d22.get("mkMinion") if _d22 is Dictionary else J.g(_d22, "mkMinion"))
		var _corpse_1 = (_d22.get("corpse") if _d22 is Dictionary else J.g(_d22, "corpse"))
		var _raiseScene_1 = (_d22.get("raiseScene") if _d22 is Dictionary else J.g(_d22, "raiseScene"))
		var _wear_1 = (_d22.get("wear") if _d22 is Dictionary else J.g(_d22, "wear"))
		var give_1 = (_d22.get("give") if _d22 is Dictionary else J.g(_d22, "give"))
		var _canon_1 = (_d22.get("canon") if _d22 is Dictionary else J.g(_d22, "canon"))
		var _firstDiff_1 = (_d22.get("firstDiff") if _d22 is Dictionary else J.g(_d22, "firstDiff"))
		var renderAll_1 = (_d22.get("renderAll") if _d22 is Dictionary else J.g(_d22, "renderAll"))
		var _TABS_1 = (_d22.get("TABS") if _d22 is Dictionary else J.g(_d22, "TABS"))
		var _richState_1 = (_d22.get("richState") if _d22 is Dictionary else J.g(_d22, "richState"))
		var _invariants_1 = (_d22.get("invariants") if _d22 is Dictionary else J.g(_d22, "invariants"))
		var _NODE_1 = (_d22.get("NODE") if _d22 is Dictionary else J.g(_d22, "NODE"))
		var _bossFight_1 = (_d22.get("bossFight") if _d22 is Dictionary else J.g(_d22, "bossFight"))
		var _earn_1 = (_d22.get("earn") if _d22 is Dictionary else J.g(_d22, "earn"))
		var _eventScene_1 = (_d22.get("eventScene") if _d22 is Dictionary else J.g(_d22, "eventScene"))
		var _cursedRun_1 = (_d22.get("cursedRun") if _d22 is Dictionary else J.g(_d22, "cursedRun"))
		var wonRoom_1 = (_d22.get("wonRoom") if _d22 is Dictionary else J.g(_d22, "wonRoom"))
		var _master_1 = (_d22.get("master") if _d22 is Dictionary else J.g(_d22, "master"))
		var board_1 = (_d22.get("board") if _d22 is Dictionary else J.g(_d22, "board"))
		var cdx_1 = (_d22.get("cdx") if _d22 is Dictionary else J.g(_d22, "cdx"))
		var _f23 = func():
			var _f24 = func():
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 50.0}
				else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 50.0})
				var L_ = L_GamePhasesTown.bounties()
				J.fcall(eq_1, [(float(L_.size()) if L_ is Array else J.length_(L_)), L_GamePhasesTown.BOUNTY_N])
				var _f25 = func(b = null):
					return (b.get("id") if b is Dictionary else J.g(b, "id"))
				J.fcall(eq_1, [J.g(J.new_obj("Set", [J.mc_map(L_, _f25)]), "size"), L_GamePhasesTown.BOUNTY_N])
				var _f26 = func(b_1 = null):
					J.fcall(ok_1, [J.gi(L_GamePhasesTown.BOUNTIES, (b_1.get("id") if b_1 is Dictionary else J.g(b_1, "id")))])
					J.fcall(eq_1, [L_GamePhasesTown.bountyGot(b_1), 0.0])
					J.fcall(ok_1, [(not J.t((b_1.get("claimed") if b_1 is Dictionary else J.g(b_1, "claimed"))))])
				J.mc_forEach(L_, _f26)
				J.fcall(ok_1, [J.eq(L_GamePhasesTown.bounties(), L_), "same board all day"])
				L_GamePlayer.endDay()
				J.fcall(ok_1, [(not J.eq(L_GamePhasesTown.bounties(), L_)), "a new board at dawn"])
				J.fcall(eq_1, [J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			var _f27 = func():
				J.fcall(eq_1, [L_GamePhasesTown.BOUNTY_GATE, 0.3])
				J.fcall(setLvl_1, [1.0])
				J.fcall(eq_1, [L_GamePhasesTown.topGate(), 0.0])
				J.fcall(eq_1, [J.g(L_GamePhasesTown.bountyReward("gold"), "g"), 90.0, "day 1 as before"])
				J.fcall(eq_1, [J.g(L_GamePhasesTown.bountyReward("dust"), "dust"), 4.0])
				J.fcall(eq_1, [J.g(L_GamePhasesTown.bountyReward("salt"), "salt"), 1.0])
				J.fcall(setLvl_1, [J.g((L_GameData.RK[5] if L_GameData.RK is Array and L_GameData.RK.size() > 5 else J.gi(L_GameData.RK, 5.0)), "unlock")])
				J.fcall(eq_1, [L_GamePhasesTown.topGate(), 5.0])
				var lv = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")
				J.fcall(eq_1, [J.g(L_GamePhasesTown.bountyReward("gold"), "g"), J.m_round(((60.0 + (J.n(lv) * 30.0)) * 2.5))])
				J.fcall(eq_1, [J.g(L_GamePhasesTown.bountyReward("dust"), "dust"), J.m_round(((4.0 + J.m_floor(J.div(J.n(lv), 4.0))) * 2.5))])
				J.fcall(ok_1, [J.mc_test(_RE11, J.fcall(cdx_1, ["bounties"])), "Codex"])
			var _f28 = func():
				var L__1 = J.fcall(board_1, [[{"id": "kills", "rw": {"g": 100.0}}, {"id": "elites", "rw": {"g": 5.0, "salt": 1.0}}, {"id": "rooms", "rw": {"g": 0.0, "dust": 7.0}}]])
				J.fcall(eq_1, [L_GamePhasesTown.claimBounty(0.0), null, "not done"])
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", J.add((J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat") if J.t(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat")) else 0.0), J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "n")))
				J.fcall(ok_1, [L_GamePhasesTown.bountyDone((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)))])
				J.fcall(arena_1, [[J.fcall(foe_1, [])]])
				J.fcall(eq_1, [L_GamePhasesTown.claimBounty(0.0), null, "not in battle"])
				L_GameRuns.flee()
				var g_1 = J.g(L_GameData.S, "gold")
				J.fcall(ok_1, [L_GamePhasesTown.claimBounty(0.0)])
				J.fcall(eq_1, [J.g(L_GameData.S, "gold"), J.add(g_1, 100.0)])
				J.fcall(eq_1, [L_GamePhasesTown.claimBounty(0.0), null, "only once"])
				L_GamePlayer.tally("elites", J.g((L__1[1] if L__1 is Array and L__1.size() > 1 else J.gi(L__1, 1.0)), "n"))
				if L_GameData.S is Dictionary: L_GameData.S["salts"] = L_GameRuns.SALT_MAX
				else: J.sk(L_GameData.S, "salts", L_GameRuns.SALT_MAX)
				g_1 = J.g(L_GameData.S, "gold")
				J.fcall(ok_1, [J.mc_test(_RE12, L_GamePhasesTown.claimBounty(1.0))])
				J.fcall(eq_1, [J.g(L_GameData.S, "gold"), J.add(J.add(g_1, 5.0), L_GameRuns.saltPrice())])
				J.fcall(wonRoom_1, [0.0])
				J.fcall(eq_1, [(J.n(L_GamePlayer.T_("rooms")) - J.n(J.g((L__1[2] if L__1 is Array and L__1.size() > 2 else J.gi(L__1, 2.0)), "base"))), 1.0, "a won room counts"])
				L_GameRuns.returnTown()
				L_GamePlayer.tally("rooms", (J.n(J.g((L__1[2] if L__1 is Array and L__1.size() > 2 else J.gi(L__1, 2.0)), "n")) - 1.0))
				J.fcall(ok_1, [L_GamePhasesTown.claimBounty(2.0)])
				J.fcall(eq_1, [(L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), 7.0])
			return J.fcall(J.get_global("steps"), [["three a day, all different, new every dawn, counted from when the board goes up", _f24], ["gold and bone dust grow with level and the deepest open gate; day-1 pay unchanged", _f27], ["deeds count toward contracts, and a finished one pays once, in town", _f28]])
		J.fcall(test_1, ["Bounties: three a day, all different, new every dawn, counted from when the board goes up (and 2 more)", _f23])
		var _f29 = func():
			var _f30 = func():
				var a = L_GamePlayer.T_("archs")
				var f = L_GamePlayer.T_("floors")
				var r = J.fcall(wonRoom_1, [0.0])
				if r is Dictionary: r["doors"] = ["fight", "elite"]
				else: J.sk(r, "doors", ["fight", "elite"])
				L_GameRuns.descend("elite")
				J.fcall(eq_1, [L_GamePlayer.T_("archs"), J.add(a, 1.0)])
				L_GameRuns.returnTown()
				J.fcall(setLvl_1, [20.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
				L_GameRuns.startTower(1.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe_1, [{"hp": 0.0, "dead": true}])])
				L_GameRuns.roomWon()
				J.fcall(eq_1, [L_GamePlayer.T_("floors"), J.add(f, 1.0)])
			var _f31 = func():
				var L__2 = J.fcall(board_1, [[{"id": "kills", "rw": {"gear": 1.0}}]])
				J.sk((L__2[0] if L__2 is Array and L__2.size() > 0 else J.gi(L__2, 0.0)), "base", (J.n(L_GamePlayer.totalKills()) - J.n(J.g((L__2[0] if L__2 is Array and L__2.size() > 0 else J.gi(L__2, 0.0)), "n"))))
				while J.lt(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax()):
					J.fcall(give_1, ["0-ta"])
					pass
				J.fcall(eq_1, [L_GamePhasesTown.claimBounty(0.0), null, "bag full"])
				if L_GameData.S is Dictionary: L_GameData.S["inv"] = []
				else: J.sk(L_GameData.S, "inv", [])
				J.fcall(ok_1, [L_GamePhasesTown.claimBounty(0.0)])
				J.fcall(eq_1, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 1.0])
				J.fcall(ok_1, [((J.length_(J.g(J.gi((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), 0.0), "ro")) >= 1.0) if J.t(J.g(J.gi((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), 0.0), "ro")) else J.g(J.gi((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), 0.0), "ro"))])
				J.fcall(eq_1, [J.g(J.gi(L_GameData.ITEM, J.g(J.gi((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), 0.0), "id")), "set"), L_GamePhasesTown.topGate()])
				var i = 0.0
				var _first32 = true
				while true:
					if not _first32:
						i = J.n(i) + 1.0
						pass
					_first32 = false
					if not (J.lt(i, 60.0)):
						break
					J.fcall(seed__1, [J.add(i, 1.0)])
					L_GamePhasesTown.makeBounties()
					var _f33 = func(b_2 = null):
						return J.fcall(ok_1, [(not J.mc_includes(["cursed", "flawless", "orders", "floors", "poison"], (b_2.get("id") if b_2 is Dictionary else J.g(b_2, "id")))), (J.s((b_2.get("id") if b_2 is Dictionary else J.g(b_2, "id"))) + " offered too early")])
					J.mc_forEach(J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list"), _f33)
					pass
			var _f34 = func():
				J.fcall(setLvl_1, [6.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}]))
				var L__3 = J.fcall(board_1, [[{"id": "kills", "rw": {"g": 50.0}}, {"id": "raise", "rw": {"dust": 3.0}}, {"id": "bosses", "rw": {"gear": 1.0}}]])
				var _o35 = (L__3[0] if L__3 is Array and L__3.size() > 0 else J.gi(L__3, 0.0))
				var _t36 = (J.n((_o35.get("base") if _o35 is Dictionary else J.g(_o35, "base"))) - J.n(J.g((L__3[0] if L__3 is Array and L__3.size() > 0 else J.gi(L__3, 0.0)), "n")))
				if _o35 is Dictionary: _o35["base"] = _t36
				else: J.sk(_o35, "base", _t36)
				var h_3 = J.fcall(renderAll_1, ["board"])
				var _t37 = J.mc_test(_RE13, h_3)
				J.fcall(ok_1, [(J.mc_test(J.new_obj("RegExp", [(("Defeat " + J.s(J.g((L_GamePhasesTown.BOUNTIES.get("kills") if L_GamePhasesTown.BOUNTIES is Dictionary else J.g(L_GamePhasesTown.BOUNTIES, "kills")), "n"))) + " foes<")]), h_3) if (_t37 is Array or _t37 is Dictionary or (_t37 and _t37 == _t37)) else _t37)])
				J.fcall(ok_1, [J.mc_test(_RE14, h_3)])
				J.fcall(ok_1, [(not J.mc_test(_RE15, h_3))])
				J.fcall(L_GamePlayer.save, [])
				var a_1 = J.call_static("JSON", "stringify", [L_GameData.S])
				L_GameData.S = null
				L_GamePlayer.loadGame()
				J.fcall(eq_1, [J.call_static("JSON", "stringify", [L_GameData.S]), a_1])
				J.mcall(L_UiInput.ACTIONS, "claimb", ["0"])
				var _f38 = func(n = null):
					return J.mc_test(_RE16, (n.get("m") if n is Dictionary else J.g(n, "m")))
				J.fcall(ok_1, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f38)])
				J.fcall(ok_1, [J.mc_test(_RE17, J.fcall(renderAll_1, ["claimed"]))])
				J.fcall(eq_1, [J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 1.0}, "bounty": {"day": 1.0, "list": [{"id": "fake", "n": 1.0, "base": 0.0, "rw": {}, "claimed": false}]}}), "bounty"), null])
			return J.fcall(J.get_global("steps"), [["arches, floors and bosses are counted where they happen", _f30], ["gear needs bag room; conditional contracts only appear when they make sense", _f31], ["the board shows in the side panel and survives a save", _f34]])
		J.fcall(test_1, ["Bounties: arches, floors and bosses are counted where they happen; gear needs bag room; conditional contracts only appear when they make sense (and 1 more)", _f29])
	J.fcall(_f21, [])
	var _f39 = func():
		var _d40 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d40.get("test") if _d40 is Dictionary else J.g(_d40, "test"))
		var ok_2 = (_d40.get("ok") if _d40 is Dictionary else J.g(_d40, "ok"))
		var eq_2 = (_d40.get("eq") if _d40 is Dictionary else J.g(_d40, "eq"))
		var near_2 = (_d40.get("near") if _d40 is Dictionary else J.g(_d40, "near"))
		var fresh_2 = (_d40.get("fresh") if _d40 is Dictionary else J.g(_d40, "fresh"))
		var _setLvl_2 = (_d40.get("setLvl") if _d40 is Dictionary else J.g(_d40, "setLvl"))
		var foe_2 = (_d40.get("foe") if _d40 is Dictionary else J.g(_d40, "foe"))
		var arena_2 = (_d40.get("arena") if _d40 is Dictionary else J.g(_d40, "arena"))
		var mkMinion_2 = (_d40.get("mkMinion") if _d40 is Dictionary else J.g(_d40, "mkMinion"))
		var corpse_2 = (_d40.get("corpse") if _d40 is Dictionary else J.g(_d40, "corpse"))
		var renderAll_2 = (_d40.get("renderAll") if _d40 is Dictionary else J.g(_d40, "renderAll"))
		var invariants_2 = (_d40.get("invariants") if _d40 is Dictionary else J.g(_d40, "invariants"))
		var _f41 = func(lvl = null):
			J.fcall(fresh_2, [(lvl if (lvl is Array or lvl is Dictionary or (lvl and lvl == lvl)) else 40.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 10000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 100000.0
			else: J.sk(L_GameData.S, "dust", 100000.0)
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0})
			return L_GameData.S
		var town = _f41
		var _f42 = func(k = null, n_1 = null):
			var i_1 = 0.0
			var _first43 = true
			while true:
				if not _first43:
					i_1 = J.n(i_1) + 1.0
					pass
				_first43 = false
				if not (J.lt(i_1, n_1)):
					break
				J.fcall(ok_2, [L_GamePhasesTown.build(k), ((J.s(k) + " to ") + J.s(J.add(L_GamePhasesTown.blRaw(k), 1.0)))])
				pass
		var up = _f42
		var _f44 = func():
			var _f45 = func():
				J.fcall(fresh_2, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 1.0}
				else: J.sk(L_GameData.S, "build", {"crypt": 1.0})
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
				J.fcall(ok_2, [L_GameTown2.bOpen("yard"), "the Yard with the town"])
				var _t46 = (not J.t(L_GameTown2.bOpen("library")))
				var _t47 = ((not J.t(L_GameTown2.bOpen("embalm"))) if (_t46 is Array or _t46 is Dictionary or (_t46 and _t46 == _t46)) else _t46)
				var _t48 = ((not J.t(L_GameTown2.bOpen("bell"))) if (_t47 is Array or _t47 is Dictionary or (_t47 and _t47 == _t47)) else _t47)
				var _t49 = ((not J.t(L_GameTown2.bOpen("apoth"))) if (_t48 is Array or _t48 is Dictionary or (_t48 and _t48 == _t48)) else _t48)
				J.fcall(ok_2, [((not J.t(L_GameTown2.bOpen("war"))) if (_t49 is Array or _t49 is Dictionary or (_t49 and _t49 == _t49)) else _t49), "the rest wait"])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
				var _t50 = L_GameTown2.bOpen("library")
				J.fcall(ok_2, [((not J.t(L_GameTown2.bOpen("embalm"))) if (_t50 is Array or _t50 is Dictionary or (_t50 and _t50 == _t50)) else _t50)])
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 3.0, 1.0)
				J.fcall(ok_2, [L_GameTown2.bOpen("embalm")])
				L_GamePlayer.tally("siegeWarned")
				J.fcall(ok_2, [L_GameTown2.bOpen("bell")])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "forge", 2.0)
				J.fcall(ok_2, [L_GameTown2.bOpen("apoth")])
				L_GamePlayer.tally("raidsSent")
				J.fcall(ok_2, [L_GameTown2.bOpen("war")])
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(ok_2, [(not J.t(L_GamePhasesTown.build("temple"))), "the Temple needs an oath"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
				else: J.sk(L_UiIcons.ui, "tab", "town")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tlist"] = true
				else: J.sk(L_UiIcons.ui, "tlist", true)
				var h_4 = J.fcall(renderAll_2, ["town2"])
				var _t51 = J.mc_test(_RE18, h_4)
				var _t52 = (J.mc_test(_RE19, h_4) if (_t51 is Array or _t51 is Dictionary or (_t51 and _t51 == _t51)) else _t51)
				J.fcall(ok_2, [(J.mc_test(_RE20, h_4) if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else _t52)])
				J.fcall(ok_2, [(not J.mc_test(_RE21, h_4)), "no Temple without an oath"])
			var _f53 = func():
				J.fcall(town, [])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0})
				J.fcall(up, ["yard", 3.0])
				J.fcall(ok_2, [(not J.t(L_GamePhasesTown.build("yard"))), "the Throne first"])
				J.fcall(ok_2, [(not J.t(L_GameTown2.buildReady("yard")))])
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0, 1.0)
				J.fcall(ok_2, [L_GameTown2.buildReady("yard")])
				J.fcall(up, ["yard", 2.0])
				J.fcall(eq_2, [L_GamePhasesTown.blRaw("yard"), L_GamePhasesTown.BUILD_MAX])
				J.fcall(ok_2, [(not J.t(L_GamePhasesTown.build("yard")))])
				J.fcall(eq_2, [L_GamePhasesTown.buildCost("yard"), null])
				J.fcall(eq_2, [(float(L_GamePhasesTown.BUILD_COST.size()) if L_GamePhasesTown.BUILD_COST is Array else J.length_(L_GamePhasesTown.BUILD_COST)), L_GamePhasesTown.BUILD_MAX])
				var _t54 = J.gt(J.gi((L_GamePhasesTown.BUILD_COST[3] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 3 else J.gi(L_GamePhasesTown.BUILD_COST, 3.0)), 0.0), J.gi((L_GamePhasesTown.BUILD_COST[2] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 2 else J.gi(L_GamePhasesTown.BUILD_COST, 2.0)), 0.0))
				J.fcall(ok_2, [(J.gt(J.gi((L_GamePhasesTown.BUILD_COST[4] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 4 else J.gi(L_GamePhasesTown.BUILD_COST, 4.0)), 0.0), J.gi((L_GamePhasesTown.BUILD_COST[3] if L_GamePhasesTown.BUILD_COST is Array and L_GamePhasesTown.BUILD_COST.size() > 3 else J.gi(L_GamePhasesTown.BUILD_COST, 3.0)), 0.0)) if (_t54 is Array or _t54 is Dictionary or (_t54 and _t54 == _t54)) else _t54), "each level dearer"])
				var g_2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"build": {"crypt": 9.0, "yard": 5.0}, "spec": {"crypt": {"3": "a", "5": "b"}, "yard": {"3": "z"}, "nope": {"3": "a"}}}])])]))
				J.fcall(eq_2, [J.g((g_2.get("build") if g_2 is Dictionary else J.g(g_2, "build")), "crypt"), L_GamePhasesTown.BUILD_MAX])
				J.fcall(eq_2, [J.call_static("JSON", "stringify", [(g_2.get("spec") if g_2 is Dictionary else J.g(g_2, "spec"))]), J.call_static("JSON", "stringify", [{"crypt": {"3": "a", "5": "b"}}]), "only valid picks at a reached level"])
				var g2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"build": {"crypt": 2.0}, "spec": {"crypt": {"3": "a"}}}])])]))
				J.fcall(eq_2, [J.call_static("JSON", "stringify", [(g2.get("spec") if g2 is Dictionary else J.g(g2, "spec"))]), "{}", "a pick above the level is dropped"])
			return J.fcall(J.get_global("steps"), [["seven new ones open as the town grows, and the Town tab lists only the open ones", _f45], ["every building stops at level 5, levels 4 and 5 wait for the Throne, and old saves are capped", _f53]])
		J.fcall(test_2, ["Buildings: seven new ones open as the town grows, and the Town tab lists only the open ones (and 1 more)", _f44])
		var _f55 = func():
			J.fcall(town, [])
			J.fcall(eq_2, [J.length_(L_GameTown2.specPend("crypt")), 0.0])
			J.fcall(up, ["crypt", 3.0])
			J.fcall(eq_2, [J.call_static("JSON", "stringify", [L_GameTown2.specPend("crypt")]), "[3]"])
			J.fcall(ok_2, [(not J.t(L_GameTown2.chooseSpec("crypt", 5.0, "a"))), "not yet"])
			J.fcall(ok_2, [(not J.t(L_GameTown2.chooseSpec("crypt", 3.0, "c"))), "a or b"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tlist"] = true
			else: J.sk(L_UiIcons.ui, "tlist", true)
			var h_5 = J.fcall(renderAll_2, ["spec"])
			var _t56 = J.mc_test(_RE22, h_5)
			var _t57 = (J.mc_includes(h_5, "Ossuary Halls") if (_t56 is Array or _t56 is Dictionary or (_t56 and _t56 == _t56)) else _t56)
			J.fcall(ok_2, [(J.mc_includes(h_5, "War Crypt") if (_t57 is Array or _t57 is Dictionary or (_t57 and _t57 == _t57)) else _t57)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.fcall(ok_2, [(not J.t(L_GameTown2.chooseSpec("crypt", 3.0, "a"))), "only in town"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_2, [L_GameTown2.chooseSpec("crypt", 3.0, "a")])
			var _t58 = L_GameTown2.hasSpec("crypt", 3.0, "a")
			J.fcall(ok_2, [((not J.t(L_GameTown2.hasSpec("crypt", 3.0, "b"))) if (_t58 is Array or _t58 is Dictionary or (_t58 and _t58 == _t58)) else _t58)])
			J.fcall(ok_2, [(not J.t(L_GameTown2.chooseSpec("crypt", 3.0, "b"))), "final"])
			J.fcall(eq_2, [J.length_(L_GameTown2.specPend("crypt")), 0.0])
			J.fcall(up, ["crypt", 2.0])
			J.fcall(ok_2, [L_GameTown2.chooseSpec("crypt", 5.0, "b")])
			J.fcall(eq_2, [L_GameTown2.specName("crypt", 5.0, "b"), "Throne Crypt"])
			J.fcall(eq_2, [L_GamePlayer.T_("specs"), 2.0])
			var _f59 = func(k_1 = null):
				J.fcall(ok_2, [J.gi(L_GamePhasesTown.BUILD, k_1), (J.s(k_1) + " is a building")])
				var _f60 = func(lv_1 = null):
					J.fcall(eq_2, [J.length_(J.gi(J.gi(L_GameTown2.SPEC, k_1), lv_1)), 2.0, J.add(k_1, lv_1)])
					var _f61 = func(_p0 = null):
						var _n_2 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
						var d = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
						if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
						else: J.sk(L_Scenes.VIEW, "lang", "tr")
						J.fcall(ok_2, [(not J.eq(L_UiView.trText(d), d)), ("Turkish: " + J.s(d))])
						if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
						else: J.sk(L_Scenes.VIEW, "lang", "en")
					J.mc_forEach(J.gi(J.gi(L_GameTown2.SPEC, k_1), lv_1), _f61)
				J.mc_forEach([3.0, 5.0], _f60)
			J.mc_forEach(J.call_static("Object", "keys", [L_GameTown2.SPEC]), _f59)
			J.mcall(L_UiInput.ACTIONS, "spec", ["forge|3|a"])
			J.fcall(ok_2, [(not J.t(L_GameTown2.hasSpec("forge", 3.0, "a"))), "the Forge is not at level 3"])
			J.fcall(invariants_2, ["spec"])
		J.fcall(test_2, ["Specializations: offered at levels 3 and 5, one of two, final, and shown on the Town tab", _f55])
		var _f62 = func():
			var _f63 = func():
				J.fcall(town, [60.0])
				var P__2 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P__2.get("stats") if P__2 is Dictionary else J.g(P__2, "stats")), "will", 200.0)
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 5.0, "forge": 5.0, "ossuary": 5.0, "altar": 5.0}
				else: J.sk(L_GameData.S, "build", {"crypt": 5.0, "forge": 5.0, "ossuary": 5.0, "altar": 5.0})
				var s0 = L_GamePlayer.slots()
				var r0_1 = L_GamePhasesTown.reserveMax()
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"crypt": {"3": "a", "5": "b"}}
				else: J.sk(L_GameData.S, "spec", {"crypt": {"3": "a", "5": "b"}})
				J.fcall(eq_2, [L_GamePlayer.slots(), J.add(s0, 1.0), "Throne Crypt"])
				J.fcall(eq_2, [L_GamePhasesTown.reserveMax(), J.add(r0_1, 4.0), "Ossuary Halls"])
				var m = J.fcall(mkMinion_2, [{"lvl": 30.0}])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {}
				else: J.sk(L_GameData.S, "spec", {})
				L_GamePlayer.syncArmy()
				var hp0 = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"crypt": {"3": "b"}}
				else: J.sk(L_GameData.S, "spec", {"crypt": {"3": "b"}})
				L_GamePlayer.syncArmy()
				J.fcall(ok_2, [J.ge((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")), (J.m_floor((J.n(hp0) * 1.05)) - 1.0)), "War Crypt"])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"forge": {"3": "b"}}
				else: J.sk(L_GameData.S, "spec", {"forge": {"3": "b"}})
				J.fcall(eq_2, [L_GameTown2.temperK(), 0.75])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"forge": {"5": "b"}}
				else: J.sk(L_GameData.S, "spec", {"forge": {"5": "b"}})
				J.fcall(eq_2, [L_GameTown2.temperStep(), 2.0])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"forge": {"5": "a"}}
				else: J.sk(L_GameData.S, "spec", {"forge": {"5": "a"}})
				J.fcall(eq_2, [L_GameTown2.hfTownK(), 0.75])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"forge": {"3": "a"}}
				else: J.sk(L_GameData.S, "spec", {"forge": {"3": "a"}})
				J.fcall(eq_2, [L_GameTown2.smithK(), 0.1])
				var e = J.fcall(corpse_2, [{"elite": true}])
				var b_3 = J.fcall(corpse_2, [{"boss": true}])
				var c_1 = J.fcall(corpse_2, [{}])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {}
				else: J.sk(L_GameData.S, "spec", {})
				var ce = L_GameRuns.raiseChance(e)
				var cb = L_GameRuns.raiseChance(b_3)
				var cc = L_GameRuns.raiseChance(c_1)
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"ossuary": {"3": "a", "5": "b"}}
				else: J.sk(L_GameData.S, "spec", {"ossuary": {"3": "a", "5": "b"}})
				J.fcall(ok_2, [J.ge(L_GameRuns.raiseChance(e), J.m_min_v([L_GameRuns.RAISE_MAX, J.add(ce, 10.0)])), "Charnel Rites"])
				J.fcall(ok_2, [J.ge(L_GameRuns.raiseChance(c_1), J.m_min_v([L_GameRuns.RAISE_MAX, J.add(cc, 5.0)])), "Deep Ossuary"])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"ossuary": {"5": "a"}}
				else: J.sk(L_GameData.S, "spec", {"ossuary": {"5": "a"}})
				J.fcall(ok_2, [J.ge(L_GameRuns.raiseChance(b_3), J.m_min_v([L_GameRuns.RAISE_MAX, J.add(cb, 10.0)])), "Grave Lord's Seat"])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {}
				else: J.sk(L_GameData.S, "spec", {})
				var mp = L_GamePlayer.pMana()
				var ec_1 = L_GameSkillsMarket.empowerCost(m)
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"altar": {"3": "b", "5": "a"}}
				else: J.sk(L_GameData.S, "spec", {"altar": {"3": "b", "5": "a"}})
				J.fcall(near_2, [L_GamePlayer.pMana(), (J.n(mp) * 1.1), 1.0])
				J.fcall(ok_2, [J.lt(L_GameSkillsMarket.empowerCost(m), ec_1), "Bone Altar"])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"altar": {"3": "a"}}
				else: J.sk(L_GameData.S, "spec", {"altar": {"3": "a"}})
				J.fcall(eq_2, [L_GameTown2.skillK(), 0.95])
			var _f64 = func():
				J.fcall(town, [30.0])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "ossuary", 3.0)
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"ossuary": {"3": "b"}}
				else: J.sk(L_GameData.S, "spec", {"ossuary": {"3": "b"}})
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				L_GameRuns.startRun(0.0)
				J.fcall(ok_2, [J.ge((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls")) else 0.0), 1.0), "Soul Well"])
				J.fcall(fresh_2, [30.0])
				J.fcall(arena_2, [[J.fcall(foe_2, [{"boss": true, "hp": 1.0}])], 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"altar": 5.0}
				else: J.sk(L_GameData.S, "build", {"altar": 5.0})
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"altar": {"5": "b"}}
				else: J.sk(L_GameData.S, "spec", {"altar": {"5": "b"}})
				var s0_1 = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls")) else 0.0)
				L_GameTown2.townKill(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0))
				J.fcall(ok_2, [J.gt((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls")) else 0.0), s0_1), "Grave Altar"])
			return J.fcall(J.get_global("steps"), [["the Crypt, Forge, Ossuary and Altar picks change their numbers", _f63], ["the Soul Well starts a run with a Soul; the Grave Altar takes one from a boss", _f64]])
		J.fcall(test_2, ["Specializations: the Crypt, Forge, Ossuary and Altar picks change their numbers; the Soul Well starts a run with a Soul; the Grave Altar takes one from a boss", _f62])
		var _f65 = func():
			var _f66 = func():
				J.fcall(town, [])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "library", 2.0)
				J.fcall(eq_2, [L_GameTown2.libStudy(), (J.n(L_GameTown2.LIB_STUDY) * 2.0)])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"library": {"3": "b"}}
				else: J.sk(L_GameData.S, "spec", {"library": {"3": "b"}})
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "library", 3.0)
				J.fcall(eq_2, [L_GameTown2.libStudy(), ((J.n(L_GameTown2.LIB_STUDY) * 3.0) * 1.5)])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "apoth", 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {}
				else: J.sk(L_GameData.S, "spec", {})
				var p0 = J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", [])
				var bg = L_GameBrew.brewGold("inc_low")
				var bm = L_GameBrew.beltMax()
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "apoth", 3.0)
				J.fcall(ok_2, [J.lt(J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", []), p0), "cheaper potions"])
				J.fcall(ok_2, [J.lt(L_GameBrew.brewGold("inc_low"), bg), "cheaper brews"])
				J.fcall(eq_2, [L_GameBrew.beltMax(), J.m_min_v([L_GameBrew.BELT_CAP, J.add(bm, 1.0)]), "one more on the belt"])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "war", 0.0)
				var c_2 = {"stage": 0.0, "boss": false}
				var q0 = L_GameSkillsMarket.squadMax(c_2)
				var _o0 = L_GameTown2.warOdds()
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "war", 5.0)
				J.fcall(eq_2, [L_GameSkillsMarket.squadMax(c_2), J.add(q0, 3.0)])
				J.fcall(near_2, [L_GameTown2.warOdds(), (J.n(L_GameTown2.WAR_ODDS) * 5.0), 1.0e-9])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"war": {"5": "a"}}
				else: J.sk(L_GameData.S, "spec", {"war": {"5": "a"}})
				J.fcall(near_2, [L_GameTown2.warOdds(), ((J.n(L_GameTown2.WAR_ODDS) * 5.0) + 0.05), 1.0e-9])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"war": {"3": "b"}}
				else: J.sk(L_GameData.S, "spec", {"war": {"3": "b"}})
				J.fcall(eq_2, [L_GameBrew.brewGold("bn_courage"), 0.0, "Quartermaster"])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"war": {"5": "b"}}
				else: J.sk(L_GameData.S, "spec", {"war": {"5": "b"}})
				J.fcall(eq_2, [L_GameTown2.spyK(), 2.0])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "bell", 4.0)
				J.fcall(eq_2, [L_GameTown2.bellAhead(), 2.0])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "temple", 3.0)
				J.fcall(near_2, [L_GameTown2.templeDev(), (1.0 + (J.n(L_GameTown2.TEMPLE_DEV) * 3.0)), 1.0e-9])
				J.fcall(eq_2, [L_GameTown2.templeBuff(), J.add(1.0, L_GameTown2.TEMPLE_BUFF)])
				for k_2 in J.keys(L_GameSkillsMarket.TROPHY):
					if not J.mc_startsWith(k_2, "b:"):
						J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_2, 50.0)
						pass
					pass
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"apoth": {"3": "a"}}
				else: J.sk(L_GameData.S, "spec", {"apoth": {"3": "a"}})
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "apoth", 3.0)
				if L_GameData.S is Dictionary: L_GameData.S["stash"] = {}
				else: J.sk(L_GameData.S, "stash", {})
				J.fcall(ok_2, [L_GameBrew.brewIt("inc_low")])
				J.fcall(eq_2, [L_GameBrew.stashN("inc_low"), 2.0, "Distillery brews two"])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"apoth": {"5": "a"}}
				else: J.sk(L_GameData.S, "spec", {"apoth": {"5": "a"}})
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "apoth", 5.0)
				var g_3 = J.g(L_GameData.S, "gold")
				J.fcall(ok_2, [L_GameBrew.brewIt("inc_low")])
				J.fcall(eq_2, [J.g(L_GameData.S, "gold"), g_3, "the first brew of the day is free"])
				var g2_1 = J.g(L_GameData.S, "gold")
				J.fcall(ok_2, [L_GameBrew.brewIt("inc_low")])
				J.fcall(ok_2, [J.lt(J.g(L_GameData.S, "gold"), g2_1), "the second is not"])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"apoth": {"3": "b"}}
				else: J.sk(L_GameData.S, "spec", {"apoth": {"3": "b"}})
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "apoth", 3.0)
				J.fcall(eq_2, [L_GameTown2.censerK(), 2.0])
			var _f67 = func():
				J.fcall(fresh_2, [30.0])
				J.fcall(arena_2, [[J.fcall(foe_2, [{"hp": 1000000.0}])], 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"apoth": 5.0}
				else: J.sk(L_GameData.S, "build", {"apoth": 5.0})
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"apoth": {"5": "b"}}
				else: J.sk(L_GameData.S, "spec", {"apoth": {"5": "b"}})
				var m_1 = J.fcall(mkMinion_2, [{"lvl": 20.0}])
				if m_1 is Dictionary: m_1["hp"] = 1.0
				else: J.sk(m_1, "hp", 1.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
				J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp", 1.0)
				J.fcall(ok_2, [L_GameSkillsMarket.drink("hp")])
				J.fcall(ok_2, [J.gt((m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), 1.0), "the minion is mended"])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"library": 5.0}
				else: J.sk(L_GameData.S, "build", {"library": 5.0})
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"library": {"5": "b"}}
				else: J.sk(L_GameData.S, "spec", {"library": {"5": "b"}})
				var e_1 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
				J.fcall(eq_2, [L_GameTown2.archiveK(e_1), (1.05 if (J.t(L_GameData.masteryOf((e_1.get("base") if e_1 is Dictionary else J.g(e_1, "base")))) and J.eq(J.g(L_GameData.masteryOf((e_1.get("base") if e_1 is Dictionary else J.g(e_1, "base"))), "id"), "ledgered")) else 1.0)])
			return J.fcall(J.get_global("steps"), [["Library study, Apothecary prices and belt, War Room raids, Bell Tower warnings, Temple devotion", _f66], ["the Plague Kitchen mends minions with a Healing Draught; the Archive strikes Ledgered kinds harder", _f67]])
		J.fcall(test_2, ["New buildings: Library study, Apothecary prices and belt, War Room raids, Bell Tower warnings, Temple devotion (and 1 more)", _f65])
		var _f68 = func():
			var _f69 = func(k_3 = null):
				J.fcall(ok_2, [J.gi(L_GamePhasesTown.SIEGE_PERK, k_3), k_3])
				var t = J.mcall(J.gi(L_GamePhasesTown.SIEGE_PERK, k_3), "t", [2.0])
				var d_1 = J.g(J.gi(L_GamePhasesTown.SIEGE_PERK, k_3), "d")
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
				else: J.sk(L_Scenes.VIEW, "lang", "tr")
				J.fcall(ok_2, [(not J.eq(L_UiView.trText(d_1), d_1)), d_1])
				J.fcall(ok_2, [(not J.eq(L_UiView.trText(t), t)), t])
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
				else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.mc_forEach(["yard", "library", "embalm", "bell", "apoth", "war"], _f69)
			J.fcall(fresh_2, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"bell": 3.0, "library": 2.0}
			else: J.sk(L_GameData.S, "build", {"bell": 3.0, "library": 2.0})
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {}
			else: J.sk(L_GameData.S, "spec", {})
			var L__4 = [{"maxHp": 1000.0, "hp": 1000.0, "atk": 100.0, "boss": false}, {"maxHp": 1000.0, "hp": 1000.0, "atk": 100.0, "boss": true}]
			L_GameTown2.townSiegeWave(L__4, {"room": 0.0})
			J.fcall(eq_2, [J.g((L__4[0] if L__4 is Array and L__4.size() > 0 else J.gi(L__4, 0.0)), "maxHp"), J.m_round((1000.0 * (1.0 - (J.n(L_GameTown2.SIEGE_BELL) * 3.0))))])
			J.fcall(eq_2, [J.g((L__4[1] if L__4 is Array and L__4.size() > 1 else J.gi(L__4, 1.0)), "maxHp"), J.m_round(((1000.0 * (1.0 - (J.n(L_GameTown2.SIEGE_BELL) * 3.0))) * (1.0 - (J.n(L_GameTown2.SIEGE_LIB) * 2.0))))])
			J.fcall(eq_2, [J.g((L__4[0] if L__4 is Array and L__4.size() > 0 else J.gi(L__4, 0.0)), "atk"), 100.0])
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"bell": {"3": "a"}}
			else: J.sk(L_GameData.S, "spec", {"bell": {"3": "a"}})
			var L2 = [{"maxHp": 100.0, "hp": 100.0, "atk": 100.0}]
			L_GameTown2.townSiegeWave(L2, {"room": 0.0})
			J.fcall(eq_2, [J.g((L2[0] if L2 is Array and L2.size() > 0 else J.gi(L2, 0.0)), "atk"), 95.0, "Watchtower"])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"war": 5.0}
			else: J.sk(L_GameData.S, "build", {"war": 5.0})
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {}
			else: J.sk(L_GameData.S, "spec", {})
			J.fcall(near_2, [L_GameTown2.siegePayK(), (1.0 + (J.n(L_GameTown2.SIEGE_WAR) * 5.0)), 1.0e-9])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"war": 5.0, "bell": 3.0}
			else: J.sk(L_GameData.S, "build", {"war": 5.0, "bell": 3.0})
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"bell": {"3": "b"}}
			else: J.sk(L_GameData.S, "spec", {"bell": {"3": "b"}})
			J.fcall(near_2, [L_GameTown2.siegePayK(), ((1.0 + (J.n(L_GameTown2.SIEGE_WAR) * 5.0)) * 1.2), 1.0e-9])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "bell", 5.0)
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"bell": {"5": "a"}}
			else: J.sk(L_GameData.S, "spec", {"bell": {"5": "a"}})
			J.fcall(eq_2, [L_GameTown2.siegeDustK(), 2.0])
			J.fcall(fresh_2, [30.0])
			J.fcall(arena_2, [[J.fcall(foe_2, [{"hp": 1000000.0}])], 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"apoth": 2.0}
			else: J.sk(L_GameData.S, "build", {"apoth": 2.0})
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
			L_GameTown2.townSiegeWave([], {"room": 1.0})
			J.fcall(ok_2, [J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), 1.0), "the salves"])
		J.fcall(test_2, ["Sieges: every new building has a perk; the Bell Tower and Library soften the attackers, the War Room and Belfry pay more", _f68])
	J.fcall(_f39, [])
	var _f70 = func():
		var _d71 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d71.get("test") if _d71 is Dictionary else J.g(_d71, "test"))
		var ok_3 = (_d71.get("ok") if _d71 is Dictionary else J.g(_d71, "ok"))
		var eq_3 = (_d71.get("eq") if _d71 is Dictionary else J.g(_d71, "eq"))
		var _near_3 = (_d71.get("near") if _d71 is Dictionary else J.g(_d71, "near"))
		var fresh_3 = (_d71.get("fresh") if _d71 is Dictionary else J.g(_d71, "fresh"))
		var _setLvl_3 = (_d71.get("setLvl") if _d71 is Dictionary else J.g(_d71, "setLvl"))
		var _foe_3 = (_d71.get("foe") if _d71 is Dictionary else J.g(_d71, "foe"))
		var _arena_3 = (_d71.get("arena") if _d71 is Dictionary else J.g(_d71, "arena"))
		var mkMinion_3 = (_d71.get("mkMinion") if _d71 is Dictionary else J.g(_d71, "mkMinion"))
		var corpse_3 = (_d71.get("corpse") if _d71 is Dictionary else J.g(_d71, "corpse"))
		var raiseScene_2 = (_d71.get("raiseScene") if _d71 is Dictionary else J.g(_d71, "raiseScene"))
		var renderAll_3 = (_d71.get("renderAll") if _d71 is Dictionary else J.g(_d71, "renderAll"))
		var invariants_3 = (_d71.get("invariants") if _d71 is Dictionary else J.g(_d71, "invariants"))
		var _f72 = func(lvl_1 = null):
			J.fcall(fresh_3, [(lvl_1 if (lvl_1 is Array or lvl_1 is Dictionary or (lvl_1 and lvl_1 == lvl_1)) else 40.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 10000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 100000.0
			else: J.sk(L_GameData.S, "dust", 100000.0)
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0})
			return L_GameData.S
		var town_1 = _f72
		var _f73 = func(o_1 = null):
			var m_2 = J.fcall(mkMinion_3, [o_1])
			J.fcall(ok_3, [L_GamePhasesTown.toReserve((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid"))), "to the Reserve"])
			return m_2
		var bench = _f73
		var _f74 = func():
			var _f75 = func():
				J.fcall(town_1, [40.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 2.0, "yard": 1.0}
				else: J.sk(L_GameData.S, "build", {"crypt": 2.0, "yard": 1.0})
				var top = J.fcall(mkMinion_3, [{"lvl": 20.0}])
				var p = J.fcall(bench, [{"lvl": 10.0}])
				if p is Dictionary: p["xp"] = 0.0
				else: J.sk(p, "xp", 0.0)
				var x0 = (p.get("xp") if p is Dictionary else J.g(p, "xp"))
				var l0 = (p.get("lvl") if p is Dictionary else J.g(p, "lvl"))
				J.fcall(ok_3, [J.ge(L_GameTown2.yardDawn(), 0.0)])
				J.fcall(ok_3, [(J.gt((p.get("lvl") if p is Dictionary else J.g(p, "lvl")), l0) if J.t(J.gt((p.get("lvl") if p is Dictionary else J.g(p, "lvl")), l0)) else J.gt((p.get("xp") if p is Dictionary else J.g(p, "xp")), x0)), "it learned"])
				J.fcall(eq_3, [(top.get("lvl") if top is Dictionary else J.g(top, "lvl")), 20.0, "the army does not train"])
				var q = J.fcall(bench, [{"lvl": 18.0}])
				if q is Dictionary: q["xp"] = 0.0
				else: J.sk(q, "xp", 0.0)
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "yard", 5.0)
				var i_2 = 0.0
				var _first76 = true
				while true:
					if not _first76:
						i_2 = J.n(i_2) + 1.0
						pass
					_first76 = false
					if not (J.lt(i_2, 200.0)):
						break
					L_GameTown2.yardDawn()
					pass
				J.fcall(eq_3, [(q.get("lvl") if q is Dictionary else J.g(q, "lvl")), (20.0 - J.n(L_GameTown2.YARD_GAP)), "capped"])
				J.fcall(ok_3, [J.le((p.get("lvl") if p is Dictionary else J.g(p, "lvl")), (20.0 - J.n(L_GameTown2.YARD_GAP)))])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "yard", 3.0)
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"yard": {"3": "b"}}
				else: J.sk(L_GameData.S, "spec", {"yard": {"3": "b"}})
				var i_3 = 0.0
				var _first77 = true
				while true:
					if not _first77:
						i_3 = J.n(i_3) + 1.0
						pass
					_first77 = false
					if not (J.lt(i_3, 200.0)):
						break
					L_GameTown2.yardDawn()
					pass
				J.fcall(eq_3, [(q.get("lvl") if q is Dictionary else J.g(q, "lvl")), 20.0, "Bone Pits: up to the top"])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {}
				else: J.sk(L_GameData.S, "build", {})
				J.fcall(eq_3, [L_GameTown2.yardDawn(), 0.0, "no Yard, no training"])
			var _f78 = func():
				var _f79 = func(spec = null):
					J.fcall(town_1, [40.0])
					if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 5.0, "yard": 5.0}
					else: J.sk(L_GameData.S, "build", {"crypt": 5.0, "yard": 5.0})
					if L_GameData.S is Dictionary: L_GameData.S["spec"] = spec
					else: J.sk(L_GameData.S, "spec", spec)
					J.fcall(mkMinion_3, [{"lvl": 30.0}])
					var p_1 = J.fcall(bench, [{"lvl": 5.0}])
					if p_1 is Dictionary: p_1["xp"] = 0.0
					else: J.sk(p_1, "xp", 0.0)
					L_GameTown2.yardDawn()
					return J.add((J.n((p_1.get("lvl") if p_1 is Dictionary else J.g(p_1, "lvl"))) * 1000000.0), (p_1.get("xp") if p_1 is Dictionary else J.g(p_1, "xp")))
				var gain = _f79
				var base = J.fcall(gain, [{}])
				J.fcall(ok_3, [J.gt(J.fcall(gain, [{"yard": {"3": "a"}}]), base), "Drill Yard"])
				J.fcall(ok_3, [J.gt(J.fcall(gain, [{"crypt": {"5": "a"}}]), base), "Catacombs"])
				J.fcall(town_1, [40.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 5.0, "yard": 5.0}
				else: J.sk(L_GameData.S, "build", {"crypt": 5.0, "yard": 5.0})
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"yard": {"5": "a"}}
				else: J.sk(L_GameData.S, "spec", {"yard": {"5": "a"}})
				J.fcall(mkMinion_3, [{"lvl": 30.0}])
				var w = J.fcall(mkMinion_3, [{"lvl": 5.0}])
				if w is Dictionary: w["xp"] = 0.0
				else: J.sk(w, "xp", 0.0)
				L_GameTown2.yardDawn()
				J.fcall(ok_3, [(J.gt((w.get("lvl") if w is Dictionary else J.g(w, "lvl")), 5.0) if J.t(J.gt((w.get("lvl") if w is Dictionary else J.g(w, "lvl")), 5.0)) else J.gt((w.get("xp") if w is Dictionary else J.g(w, "xp")), 0.0)), "the weakest of the army trains"])
				var i_4 = 0.0
				var _first80 = true
				while true:
					if not _first80:
						i_4 = J.n(i_4) + 1.0
						pass
					_first80 = false
					if not (J.lt(i_4, 300.0)):
						break
					L_GameTown2.yardDawn()
					pass
				J.fcall(eq_3, [(w.get("lvl") if w is Dictionary else J.g(w, "lvl")), (30.0 - J.n(L_GameTown2.YARD_GAP)), "army pupils keep the gap"])
			var _f81 = func():
				J.fcall(town_1, [40.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 5.0, "yard": 5.0}
				else: J.sk(L_GameData.S, "build", {"crypt": 5.0, "yard": 5.0})
				J.fcall(mkMinion_3, [{"lvl": 30.0}])
				var m_3 = J.fcall(bench, [{"lvl": 12.0, "role": "striker"}])
				J.fcall(ok_3, [(not J.t(L_GameTown2.yardSell((m_3.get("uid") if m_3 is Dictionary else J.g(m_3, "uid"))))), "no Grave Market"])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"yard": {"5": "b"}}
				else: J.sk(L_GameData.S, "spec", {"yard": {"5": "b"}})
				if m_3 is Dictionary: m_3["lk"] = true
				else: J.sk(m_3, "lk", true)
				J.fcall(ok_3, [(not J.t(L_GameTown2.yardSell((m_3.get("uid") if m_3 is Dictionary else J.g(m_3, "uid"))))), "locked"])
				if m_3 is Dictionary: m_3["lk"] = false
				else: J.sk(m_3, "lk", false)
				var g_4 = J.g(L_GameData.S, "gold")
				var p_2 = L_GameTown2.yardPrice(m_3)
				J.fcall(eq_3, [L_GameTown2.yardSell((m_3.get("uid") if m_3 is Dictionary else J.g(m_3, "uid"))), p_2])
				J.fcall(eq_3, [(J.n(J.g(L_GameData.S, "gold")) - J.n(g_4)), p_2])
				J.fcall(ok_3, [(not J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_3))])
				J.fcall(eq_3, [p_2, ((J.n(L_GameTown2.YARD_SELL) * 12.0) * J.n(J.add(1.0, ((m_3.get("stage") if m_3 is Dictionary else J.g(m_3, "stage")) if J.t((m_3.get("stage") if m_3 is Dictionary else J.g(m_3, "stage"))) else 0.0))))])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
				else: J.sk(L_UiIcons.ui, "tab", "town")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tlist"] = true
				else: J.sk(L_UiIcons.ui, "tlist", true)
				var b_4 = J.fcall(bench, [{"lvl": 10.0}])
				J.fcall(ok_3, [J.mc_test(_RE23, J.fcall(renderAll_3, ["yard"])), "the sell button"])
				J.mcall(L_UiInput.ACTIONS, "yardsell", [J.s((b_4.get("uid") if b_4 is Dictionary else J.g(b_4, "uid")))])
				J.fcall(ok_3, [(not J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), b_4))])
			return J.fcall(J.get_global("steps"), [["the Reserve trains at dawn, never past the army's highest level minus two; Bone Pits lift the cap", _f75], ["Drill Yard and Catacombs speed it up; Yard of Heroes trains the army's three weakest", _f78], ["the Grave Market buys a Reserve minion, never a locked one, only with the pick", _f81]])
		J.fcall(test_3, ["Charnel Yard: the Reserve trains at dawn, never past the army's highest level minus two; Bone Pits lift the cap (and 2 more)", _f74])
		var _f82 = func():
			var _f83 = func():
				J.fcall(town_1, [30.0])
				var P__3 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				var base_1 = J.g(J.g(L_GamePlayer.freshState(), "player"), "stats")
				J.fcall(ok_3, [(not J.t(L_GameTown2.respecReady())), "needs Library 2"])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"library": 2.0}
				else: J.sk(L_GameData.S, "build", {"library": 2.0})
				J.fcall(ok_3, [L_GameTown2.respecReady()])
				var _o84 = P__3
				var _t85 = J.add((_o84.get("pts") if _o84 is Dictionary else J.g(_o84, "pts")), 5.0)
				if _o84 is Dictionary: _o84["pts"] = _t85
				else: J.sk(_o84, "pts", _t85)
				var _o86 = (P__3.get("stats") if P__3 is Dictionary else J.g(P__3, "stats"))
				var _t87 = J.add((_o86.get("strength") if _o86 is Dictionary else J.g(_o86, "strength")), 5.0)
				if _o86 is Dictionary: _o86["strength"] = _t87
				else: J.sk(_o86, "strength", _t87)
				var _o88 = P__3
				var _t89 = (J.n((_o88.get("pts") if _o88 is Dictionary else J.g(_o88, "pts"))) - 5.0)
				if _o88 is Dictionary: _o88["pts"] = _t89
				else: J.sk(_o88, "pts", _t89)
				var _f90 = func(a_2 = null, k_4 = null):
					return J.add(a_2, J.m_max_v([0.0, (J.n(J.gi((P__3.get("stats") if P__3 is Dictionary else J.g(P__3, "stats")), k_4)) - J.n((J.gi(base_1, k_4) if J.t(J.gi(base_1, k_4)) else 0.0)))]))
				var spent = J.add(J.mc_reduce(J.call_static("Object", "keys", [(P__3.get("stats") if P__3 is Dictionary else J.g(P__3, "stats"))]), _f90, 0.0), (P__3.get("pts") if P__3 is Dictionary else J.g(P__3, "pts")))
				J.fcall(eq_3, [J.call_static("JSON", "stringify", [L_GameTown2.respecCost()]), J.call_static("JSON", "stringify", [{"g": 0.0, "d": 0.0}])])
				var g_5 = J.g(L_GameData.S, "gold")
				J.fcall(ok_3, [L_GameTown2.respec()])
				J.fcall(eq_3, [J.g(L_GameData.S, "gold"), g_5, "free"])
				if L_GameData.S is Dictionary: L_GameData.S["respecDay"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
				else: J.sk(L_GameData.S, "respecDay", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
				var t_1 = L_GamePlayer.T_("respecs")
				J.fcall(ok_3, [J.ge(t_1, 1.0)])
				J.fcall(eq_3, [(P__3.get("pts") if P__3 is Dictionary else J.g(P__3, "pts")), spent, "every point back"])
				var _f91 = func(k_5 = null):
					return J.fcall(eq_3, [J.gi((P__3.get("stats") if P__3 is Dictionary else J.g(P__3, "stats")), k_5), (J.gi(base_1, k_5) if J.t(J.gi(base_1, k_5)) else 0.0), k_5])
				J.mc_forEach(J.call_static("Object", "keys", [(P__3.get("stats") if P__3 is Dictionary else J.g(P__3, "stats"))]), _f91)
				J.fcall(ok_3, [(not J.t(L_GameTown2.respecReady())), "a week"])
				J.fcall(invariants_3, ["respec"])
				var _o92 = L_GameData.S
				var _t93 = J.add((_o92.get("day") if _o92 is Dictionary else J.g(_o92, "day")), L_GameTown2.RESPEC_DAYS)
				if _o92 is Dictionary: _o92["day"] = _t93
				else: J.sk(_o92, "day", _t93)
				J.fcall(ok_3, [L_GameTown2.respecReady()])
				J.fcall(eq_3, [J.g(L_GameTown2.respecCost(), "g"), (J.n(L_GameTown2.RESPEC_GOLD) * J.n((P__3.get("lvl") if P__3 is Dictionary else J.g(P__3, "lvl"))))])
				var _o94 = (P__3.get("stats") if P__3 is Dictionary else J.g(P__3, "stats"))
				var _t95 = J.add((_o94.get("strength") if _o94 is Dictionary else J.g(_o94, "strength")), 3.0)
				if _o94 is Dictionary: _o94["strength"] = _t95
				else: J.sk(_o94, "strength", _t95)
				var _o96 = P__3
				var _t97 = (J.n((_o96.get("pts") if _o96 is Dictionary else J.g(_o96, "pts"))) - 3.0)
				if _o96 is Dictionary: _o96["pts"] = _t97
				else: J.sk(_o96, "pts", _t97)
				var g2_2 = J.g(L_GameData.S, "gold")
				var d2 = (L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))
				J.fcall(ok_3, [L_GameTown2.respec()])
				J.fcall(eq_3, [(J.n(g2_2) - J.n(J.g(L_GameData.S, "gold"))), (J.n(L_GameTown2.RESPEC_GOLD) * J.n((P__3.get("lvl") if P__3 is Dictionary else J.g(P__3, "lvl"))))])
				J.fcall(eq_3, [(J.n(d2) - J.n((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")))), L_GameTown2.RESPEC_DUST])
				var _o98 = L_GameData.S
				var _t99 = J.add((_o98.get("day") if _o98 is Dictionary else J.g(_o98, "day")), L_GameTown2.RESPEC_DAYS)
				if _o98 is Dictionary: _o98["day"] = _t99
				else: J.sk(_o98, "day", _t99)
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(ok_3, [(not J.t(L_GameTown2.respec())), "too poor"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				J.fcall(ok_3, [(not J.t(L_GameTown2.respec())), "only in town"])
			var _f100 = func():
				J.fcall(town_1, [30.0])
				var P__4 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				var pt = (P__4.get("pts") if P__4 is Dictionary else J.g(P__4, "pts"))
				var sp = ((P__4.get("sp") if P__4 is Dictionary else J.g(P__4, "sp")) if J.t((P__4.get("sp") if P__4 is Dictionary else J.g(P__4, "sp"))) else 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"library": 5.0}
				else: J.sk(L_GameData.S, "build", {"library": 5.0})
				J.fcall(ok_3, [L_GameTown2.chooseSpec("library", 3.0, "a")])
				J.fcall(eq_3, [(P__4.get("pts") if P__4 is Dictionary else J.g(P__4, "pts")), J.add(pt, 1.0)])
				J.fcall(ok_3, [L_GameTown2.chooseSpec("library", 5.0, "a")])
				J.fcall(eq_3, [(P__4.get("sp") if P__4 is Dictionary else J.g(P__4, "sp")), J.add(sp, 1.0)])
				J.fcall(ok_3, [(not J.t(L_GameTown2.chooseSpec("library", 5.0, "a"))), "once"])
			return J.fcall(J.get_global("steps"), [["the first respec is free, the next cost gold and dust and wait a week; points come back", _f83], ["Reading Room and Forbidden Stacks give their points once", _f100]])
		J.fcall(test_3, ["Library: the first respec is free, the next cost gold and dust and wait a week; points come back; Reading Room and Forbidden Stacks give their points once", _f82])
		var _f101 = func():
			J.fcall(fresh_3, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"embalm": 1.0}
			else: J.sk(L_GameData.S, "build", {"embalm": 1.0})
			var a_3 = J.fcall(corpse_3, [{"lvl": 20.0, "name": "Tunnel Rat"}])
			var b_5 = J.fcall(corpse_3, [{"lvl": 20.0}])
			var _r_1 = J.fcall(raiseScene_2, [[a_3, b_5]])
			J.fcall(eq_3, [L_GameTown2.embCap(), 1.0])
			J.fcall(eq_3, [L_GameTown2.embHold(), 3.0])
			J.fcall(ok_3, [J.mc_test(_RE24, J.fcall(renderAll_3, ["raise"])), "the keep button"])
			J.fcall(ok_3, [L_GameTown2.embKeepId((a_3.get("id") if a_3 is Dictionary else J.g(a_3, "id")))])
			J.fcall(eq_3, [(a_3.get("result") if a_3 is Dictionary else J.g(a_3, "result")), "kept"])
			J.fcall(ok_3, [(a_3.get("tried") if a_3 is Dictionary else J.g(a_3, "tried"))])
			J.fcall(ok_3, [(not J.t(L_GameTown2.embCan(b_5))), "one a run"])
			J.fcall(ok_3, [(not J.t(L_GameTown2.embKeepId((b_5.get("id") if b_5 is Dictionary else J.g(b_5, "id")))))])
			J.fcall(eq_3, [J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {}
			else: J.sk(L_GameData.S, "spec", {})
			var c_3 = J.call_static("Object", "assign", [{}, J.g(J.gi((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")), 0.0), "c"), {"id": "x"}])
			var base_2 = L_GameRuns.raiseChance(c_3)
			L_GameTown2.EMB_RAISING = true
			J.fcall(eq_3, [L_GameRuns.raiseChance(c_3), J.m_min_v([L_GameRuns.RAISE_MAX, J.add(base_2, L_GameTown2.EMB_RAISE)])])
			L_GameTown2.EMB_RAISING = false
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.fcall(eq_3, [L_GameTown2.embRaise(0.0), null, "only in town"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var n_3 = J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
			var res = L_GameTown2.embRaise(0.0)
			J.fcall(ok_3, [res])
			J.fcall(eq_3, [J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))), 0.0, "the body is spent"])
			J.fcall(eq_3, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), J.add(n_3, (1.0 if J.t((res.get("ok") if res is Dictionary else J.g(res, "ok"))) else 0.0))])
			J.fcall(eq_3, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
			J.fcall(ok_3, [(not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))), "no run left behind"])
			if L_GameData.S is Dictionary: L_GameData.S["embalm"] = [{"c": J.call_static("Object", "assign", [{}, (J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0) if J.t(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)) else a_3), {"name": "Tunnel Rat", "base": "Tunnel Rat", "rankI": 0.0, "lvl": 5.0}]), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}]
			else: J.sk(L_GameData.S, "embalm", [{"c": J.call_static("Object", "assign", [{}, (J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0) if J.t(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)) else a_3), {"name": "Tunnel Rat", "base": "Tunnel Rat", "rankI": 0.0, "lvl": 5.0}]), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}])
			var _o102 = L_GameData.S
			var _t103 = J.add((_o102.get("day") if _o102 is Dictionary else J.g(_o102, "day")), (J.n(L_GameTown2.embDays(1.0)) - 1.0))
			if _o102 is Dictionary: _o102["day"] = _t103
			else: J.sk(_o102, "day", _t103)
			L_GameTown2.embDawn()
			J.fcall(eq_3, [J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))), 1.0, "still fresh"])
			var _o104 = L_GameData.S
			var _t105 = J.add((_o104.get("day") if _o104 is Dictionary else J.g(_o104, "day")), 1.0)
			if _o104 is Dictionary: _o104["day"] = _t105
			else: J.sk(_o104, "day", _t105)
			L_GameTown2.embDawn()
			J.fcall(eq_3, [J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))), 0.0, "spoiled"])
		J.fcall(test_3, ["Embalmery: keep one untried body a run, raise it in town with a bonus, and lose it if it waits too long", _f101])
		var _f106 = func():
			var _f107 = func():
				J.fcall(fresh_3, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"embalm": 3.0}
				else: J.sk(L_GameData.S, "build", {"embalm": 3.0})
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"embalm": {"3": "b"}}
				else: J.sk(L_GameData.S, "spec", {"embalm": {"3": "b"}})
				var a_4 = J.fcall(corpse_3, [{}])
				var b_6 = J.fcall(corpse_3, [{}])
				var c_4 = J.fcall(corpse_3, [{}])
				J.fcall(raiseScene_2, [[a_4, b_6, c_4]])
				var _t108 = L_GameTown2.embKeepId((a_4.get("id") if a_4 is Dictionary else J.g(a_4, "id")))
				J.fcall(ok_3, [(L_GameTown2.embKeepId((b_6.get("id") if b_6 is Dictionary else J.g(b_6, "id"))) if (_t108 is Array or _t108 is Dictionary or (_t108 and _t108 == _t108)) else _t108)])
				J.fcall(ok_3, [(not J.t(L_GameTown2.embKeepId((c_4.get("id") if c_4 is Dictionary else J.g(c_4, "id"))))), "two at most"])
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"embalm": {"3": "a"}}
				else: J.sk(L_GameData.S, "spec", {"embalm": {"3": "a"}})
				J.fcall(eq_3, [L_GameTown2.embDays(3.0), J.add(J.add(L_GameTown2.EMB_DAYS, 3.0), 3.0)])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"embalm": 5.0}
				else: J.sk(L_GameData.S, "build", {"embalm": 5.0})
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"embalm": {"5": "b"}}
				else: J.sk(L_GameData.S, "spec", {"embalm": {"5": "b"}})
				if L_GameData.S is Dictionary: L_GameData.S["embalm"] = [{"c": {"name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 20.0, "hf": 0.85, "af": 1.1, "boss": false, "elite": false}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}]
				else: J.sk(L_GameData.S, "embalm", [{"c": {"name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 20.0, "hf": 0.85, "af": 1.1, "boss": false, "elite": false}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}])
				while J.lt(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots()):
					J.fcall(mkMinion_3, [{"lvl": 5.0}])
					pass
				if L_GameData.S is Dictionary: L_GameData.S["reserve"] = []
				else: J.sk(L_GameData.S, "reserve", [])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt", 0.0)
				if not J.t(L_GamePhasesTown.reserveRoom()):
					J.fcall(eq_3, [L_GameTown2.embRaise(0.0), null, "a full army waits"])
					J.fcall(eq_3, [J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))), 1.0])
					J.mcall(L_UiInput.ACTIONS, "embraise", ["0"])
					J.fcall(ok_3, [(J.mc_test(_RE25, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m")) if J.t((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))) else (L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")))])
					pass
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				var m_4 = null
				var i_5 = 0.0
				var _first109 = true
				while true:
					if not _first109:
						i_5 = J.n(i_5) + 1.0
						pass
					_first109 = false
					if not ((J.lt(i_5, 40.0) and not (m_4 is Array or m_4 is Dictionary or (m_4 and m_4 == m_4)))):
						break
					if L_GameData.S is Dictionary: L_GameData.S["embalm"] = [{"c": {"name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 20.0, "hf": 0.85, "af": 1.1, "boss": false, "elite": false}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}]
					else: J.sk(L_GameData.S, "embalm", [{"c": {"name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 20.0, "hf": 0.85, "af": 1.1, "boss": false, "elite": false}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}])
					var r_2 = L_GameTown2.embRaise(0.0)
					if ((r_2 is Array or r_2 is Dictionary or (r_2 and r_2 == r_2)) and J.t((r_2.get("ok") if r_2 is Dictionary else J.g(r_2, "ok")))):
						m_4 = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) - 1.0))
						pass
					pass
				J.fcall(ok_3, [m_4, "one rises in forty tries"])
				if (m_4 is Array or m_4 is Dictionary or (m_4 and m_4 == m_4)):
					J.fcall(eq_3, [(m_4.get("lvl") if m_4 is Dictionary else J.g(m_4, "lvl")), J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), 23.0]), "Grave Garden: three levels higher"])
					pass
			var _f110 = func():
				J.fcall(fresh_3, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"embalm": 2.0}
				else: J.sk(L_GameData.S, "build", {"embalm": 2.0})
				if L_GameData.S is Dictionary: L_GameData.S["embalm"] = []
				else: J.sk(L_GameData.S, "embalm", [])
				var r_3 = {"fallen": [J.fcall(corpse_3, [{"name": "Tunnel Rat"}])], "corpses": [], "events": []}
				L_GameTown2.townSiegeWon(r_3)
				J.fcall(eq_3, [J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))), 1.0])
				J.fcall(ok_3, [J.mc_test(_RE26, J.g(J.gi((r_3.get("events") if r_3 is Dictionary else J.g(r_3, "events")), 0.0), "m"))])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {}
				else: J.sk(L_GameData.S, "build", {})
				L_GameTown2.townSiegeWon({"fallen": [J.fcall(corpse_3, [{}])], "corpses": [], "events": []})
				J.fcall(eq_3, [J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))), 1.0, "no Embalmery, no body"])
				var g_6 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"embalm": [{"c": {"name": "Tunnel Rat", "rankI": 0.0, "lvl": "7.5"}, "day": 3.0}, {"c": {"name": 5.0}, "day": 1.0}, {"c": {"name": "X", "rankI": 99.0}, "day": 1.0}, null, {"c": {"name": "Y", "rankI": 0.0}, "day": "z"}]}])])]))
				J.fcall(eq_3, [J.length_((g_6.get("embalm") if g_6 is Dictionary else J.g(g_6, "embalm"))), 1.0])
				J.fcall(eq_3, [J.g(J.g(J.gi((g_6.get("embalm") if g_6 is Dictionary else J.g(g_6, "embalm")), 0.0), "c"), "lvl"), 7.0])
			return J.fcall(J.get_global("steps"), [["Body Thieves keep two, Preservers keep longer, Grave Garden raises higher; a full army waits", _f107], ["a won siege keeps a fallen attacker; saves keep only sound bodies", _f110]])
		J.fcall(test_3, ["Embalmery: Body Thieves keep two, Preservers keep longer, Grave Garden raises higher; a full army waits; a won siege keeps a fallen attacker; saves keep only sound bodies", _f106])
		var _f111 = func():
			J.fcall(fresh_3, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"temple": 4.0}
			else: J.sk(L_GameData.S, "build", {"temple": 4.0})
			J.fcall(ok_3, [(not J.t(L_GameTown2.omenReady()))])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "temple", 5.0)
			J.fcall(ok_3, [L_GameTown2.omenReady()])
			var id = L_GameTown2.callOmen()
			J.fcall(ok_3, [(J.gi(L_GameGateRules.OMENS, id) if (id is Array or id is Dictionary or (id and id == id)) else id)])
			J.fcall(eq_3, [J.g(L_GameGateRules.dayOmen(), "id"), id])
			J.fcall(ok_3, [(not J.t(L_GameTown2.omenReady())), "once a week"])
			var _o112 = L_GameData.S
			var _t113 = J.add((_o112.get("day") if _o112 is Dictionary else J.g(_o112, "day")), 7.0)
			if _o112 is Dictionary: _o112["day"] = _t113
			else: J.sk(_o112, "day", _t113)
			J.fcall(ok_3, [L_GameTown2.omenReady()])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tlist"] = true
			else: J.sk(L_UiIcons.ui, "tlist", true)
			var h_6 = J.fcall(renderAll_3, ["omen"])
			if J.t(L_GameTown2.bOpen("temple")):
				J.fcall(ok_3, [J.mc_test(_RE27, h_6)])
				pass
		J.fcall(test_3, ["Temple: at level 5 a new omen can be called once a week", _f111])
	J.fcall(_f70, [])
	var _f114 = func():
		var _d115 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d115.get("test") if _d115 is Dictionary else J.g(_d115, "test"))
		var ok_4 = (_d115.get("ok") if _d115 is Dictionary else J.g(_d115, "ok"))
		var eq_4 = (_d115.get("eq") if _d115 is Dictionary else J.g(_d115, "eq"))
		var near_4 = (_d115.get("near") if _d115 is Dictionary else J.g(_d115, "near"))
		var fresh_4 = (_d115.get("fresh") if _d115 is Dictionary else J.g(_d115, "fresh"))
		var _setLvl_4 = (_d115.get("setLvl") if _d115 is Dictionary else J.g(_d115, "setLvl"))
		var foe_4 = (_d115.get("foe") if _d115 is Dictionary else J.g(_d115, "foe"))
		var arena_4 = (_d115.get("arena") if _d115 is Dictionary else J.g(_d115, "arena"))
		var mkMinion_4 = (_d115.get("mkMinion") if _d115 is Dictionary else J.g(_d115, "mkMinion"))
		var corpse_4 = (_d115.get("corpse") if _d115 is Dictionary else J.g(_d115, "corpse"))
		var raiseScene_3 = (_d115.get("raiseScene") if _d115 is Dictionary else J.g(_d115, "raiseScene"))
		var _wonRoom_2 = (_d115.get("wonRoom") if _d115 is Dictionary else J.g(_d115, "wonRoom"))
		var fix_2 = (_d115.get("fix") if _d115 is Dictionary else J.g(_d115, "fix"))
		var renderAll_4 = (_d115.get("renderAll") if _d115 is Dictionary else J.g(_d115, "renderAll"))
		var invariants_4 = (_d115.get("invariants") if _d115 is Dictionary else J.g(_d115, "invariants"))
		var _f116 = func(lv_2 = null, b_7 = null):
			J.fcall(fresh_4, [(lv_2 if (lv_2 is Array or lv_2 is Dictionary or (lv_2 and lv_2 == lv_2)) else 30.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 10000.0
			else: J.sk(L_GameData.S, "dust", 10000.0)
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 1.0}, (b_7 if (b_7 is Array or b_7 is Dictionary or (b_7 and b_7 == b_7)) else {})])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 1.0}, (b_7 if (b_7 is Array or b_7 is Dictionary or (b_7 and b_7 == b_7)) else {})]))
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = L_GameDread.DREAD_START
			else: J.sk(L_GameData.S, "dread", L_GameDread.DREAD_START)
			return L_GameData.S
		var town_2 = _f116
		var _f117 = func(d_2 = null):
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = d_2
			else: J.sk(L_GameData.S, "dread", d_2)
			return J.g(L_GameDread.dreadBand(), "id")
		var band = _f117
		var _f118 = func():
			var _f119 = func():
				J.fcall(fresh_4, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {}
				else: J.sk(L_GameData.S, "build", {})
				J.fcall(ok_4, [(not J.t(L_GameDread.dreadOn()))])
				J.fcall(eq_4, [L_GameDread.dread(10.0), 0.0])
				J.fcall(eq_4, [L_GameDread.dreadOf(), L_GameDread.DREAD_START])
				J.fcall(eq_4, [J.g(L_GameDread.dreadBand(), "id"), "uneasy", "no band effects yet"])
				J.fcall(town_2, [30.0])
				J.fcall(ok_4, [L_GameDread.dreadOn()])
				var c_5 = J.fcall(corpse_4, [{}])
				J.fcall(raiseScene_3, [[c_5], 30.0])
				J.fcall(fix_2, [0.0])
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 30.0
				else: J.sk(L_GameData.S, "dread", 30.0)
				L_GameRuns.tryRaise((c_5.get("id") if c_5 is Dictionary else J.g(c_5, "id")))
				J.fcall(near_4, [L_GameDread.dreadOf(), J.add(30.0, L_GameDread.DREAD_RAISE), 1.0e-9, "a raise in the gates"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 30.0
				else: J.sk(L_GameData.S, "dread", 30.0)
				L_GamePhasesTown.build("ossuary")
				J.fcall(eq_4, [L_GameDread.dreadOf(), J.add(30.0, L_GameDread.DREAD_BUILD), "a new level"])
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 30.0
				else: J.sk(L_GameData.S, "dread", 30.0)
				L_GameTown2.townSiegeWon({"fallen": [], "corpses": [], "events": []})
				J.fcall(eq_4, [L_GameDread.dreadOf(), (30.0 - J.n(L_GameDread.DREAD_SIEGE_WON))])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "bell", 5.0)
				if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"bell": {"5": "a"}}
				else: J.sk(L_GameData.S, "spec", {"bell": {"5": "a"}})
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 30.0
				else: J.sk(L_GameData.S, "dread", 30.0)
				L_GameTown2.townSiegeWon({"fallen": [], "corpses": [], "events": []})
				J.fcall(eq_4, [L_GameDread.dreadOf(), (30.0 - (2.0 * J.n(L_GameDread.DREAD_SIEGE_WON))), "Toll of the Dead"])
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 30.0
				else: J.sk(L_GameData.S, "dread", 30.0)
				if L_GameData.S is Dictionary: L_GameData.S["siege"] = ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {})
				else: J.sk(L_GameData.S, "siege", ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {}))
				L_GamePhasesTown.siegeLost(true)
				J.fcall(eq_4, [L_GameDread.dreadOf(), J.add(30.0, L_GameDread.DREAD_SIEGE_LOST)])
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 99.0
				else: J.sk(L_GameData.S, "dread", 99.0)
				L_GameDread.dread(50.0)
				J.fcall(eq_4, [L_GameDread.dreadOf(), 100.0])
				L_GameDread.dread((-500.0))
				J.fcall(eq_4, [L_GameDread.dreadOf(), 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 30.0
				else: J.sk(L_GameData.S, "dread", 30.0)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.sk_acc(L_GameData.S, "gold", 100000.0)
				var g_7 = J.g(L_GameData.S, "gold")
				var t_2 = L_GameDread.titheCost()
				J.fcall(eq_4, [L_GameDread.payTithe(), t_2])
				J.fcall(eq_4, [(J.n(g_7) - J.n(J.g(L_GameData.S, "gold"))), J.m_round((100000.0 * J.n(L_GameDread.TITHE_K)))])
				J.fcall(eq_4, [L_GameDread.dreadOf(), (30.0 - J.n(L_GameDread.DREAD_TITHE))])
				J.fcall(eq_4, [L_GameDread.payTithe(), 0.0, "once a day"])
			var _f120 = func():
				J.fcall(town_2, [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 30.0
				else: J.sk(L_GameData.S, "dread", 30.0)
				L_GameDread.dreadDawn()
				J.fcall(eq_4, [L_GameDread.dreadOf(), 31.0])
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 60.0
				else: J.sk(L_GameData.S, "dread", 60.0)
				L_GameDread.dreadDawn()
				J.fcall(eq_4, [L_GameDread.dreadOf(), 59.0])
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 40.0
				else: J.sk(L_GameData.S, "dread", 40.0)
				L_GameDread.dreadDawn()
				J.fcall(eq_4, [L_GameDread.dreadOf(), 40.0])
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 49.5
				else: J.sk(L_GameData.S, "dread", 49.5)
				L_GameDread.dread(1.0)
				var _f121 = func(n_4 = null):
					return J.mc_test(_RE28, (n_4.get("m") if n_4 is Dictionary else J.g(n_4, "m")))
				J.fcall(ok_4, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f121), "a band notice"])
				J.fcall(eq_4, [L_GamePlayer.T_("band_afraid"), 1.0])
				J.fcall(eq_4, [J.fcall(band, [0.0]), "calm"])
				J.fcall(eq_4, [J.fcall(band, [19.9]), "calm"])
				J.fcall(eq_4, [J.fcall(band, [20.0]), "uneasy"])
				J.fcall(eq_4, [J.fcall(band, [50.0]), "afraid"])
				J.fcall(eq_4, [J.fcall(band, [80.0]), "terror"])
				J.fcall(eq_4, [J.fcall(band, [100.0]), "terror"])
			return J.fcall(J.get_global("steps"), [["asleep until the sieges begin, then moved by what you do, clamped to 0-100", _f119], ["drifts toward 40 at dawn and announces a new band", _f120]])
		J.fcall(test_4, ["Dread: asleep until the sieges begin, then moved by what you do, clamped to 0-100; drifts toward 40 at dawn and announces a new band", _f118])
		var _f122 = func():
			var _f123 = func():
				J.fcall(town_2, [30.0])
				J.fcall(band, [30.0])
				var p_3 = J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", [])
				var s_1 = L_GameRuns.saltPrice()
				var _f124 = func(x = null):
					return (J.eq((x.get("set") if x is Dictionary else J.g(x, "set")), 1.0) if J.t((not J.t((x.get("uq") if x is Dictionary else J.g(x, "uq"))))) else (not J.t((x.get("uq") if x is Dictionary else J.g(x, "uq")))))
				var d_3 = J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f124)
				var b_8 = L_GameSkillsMarket.shopPrice(d_3)
				var pay = L_GameTown2.siegePayK()
				J.fcall(band, [10.0])
				var _t125 = J.lt(J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", []), p_3)
				var _t126 = (J.lt(L_GameRuns.saltPrice(), s_1) if (_t125 is Array or _t125 is Dictionary or (_t125 and _t125 == _t125)) else _t125)
				J.fcall(ok_4, [(J.lt(L_GameSkillsMarket.shopPrice(d_3), b_8) if (_t126 is Array or _t126 is Dictionary or (_t126 and _t126 == _t126)) else _t126), "Calm is cheaper"])
				J.fcall(band, [90.0])
				var _t127 = J.gt(J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", []), p_3)
				J.fcall(ok_4, [(J.eq(L_GameSkillsMarket.shopPrice(d_3), J.m_round((J.n(L_GameSkillsMarket.buyPrice(d_3)) * 1.25))) if (_t127 is Array or _t127 is Dictionary or (_t127 and _t127 == _t127)) else _t127), "Terror is dearer"])
				J.fcall(near_4, [L_GameTown2.siegePayK(), (J.n(pay) * 1.3), 1.0e-9])
				for _it128 in J.iter([[10.0, [9.0, 12.0]], [30.0, [7.0, 10.0]], [60.0, [6.0, 9.0]], [90.0, [5.0, 7.0]]]):
					var x_1 = (_it128[0] if _it128 is Array and _it128.size() > 0 else J.gi(_it128, 0.0))
					var G_ = (_it128[1] if _it128 is Array and _it128.size() > 1 else J.gi(_it128, 1.0))
					J.fcall(band, [x_1])
					var dd = 1.0
					var _first129 = true
					while true:
						if not _first129:
							dd = J.n(dd) + 1.0
							pass
						_first129 = false
						if not (J.lt(dd, 40.0)):
							break
						if L_GameData.S is Dictionary: L_GameData.S["day"] = dd
						else: J.sk(L_GameData.S, "day", dd)
						var v = L_GamePhasesTown.siegeGap()
						J.fcall(ok_4, [(J.le(v, (G_[1] if G_ is Array and G_.size() > 1 else J.gi(G_, 1.0))) if J.t(J.ge(v, (G_[0] if G_ is Array and G_.size() > 0 else J.gi(G_, 0.0)))) else J.ge(v, (G_[0] if G_ is Array and G_.size() > 0 else J.gi(G_, 0.0)))), ((J.s(x_1) + ": gap ") + J.s(v))])
						pass
					pass
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 14.0
				else: J.sk(L_GameData.S, "day", 14.0)
				J.fcall(band, [90.0])
				J.fcall(ok_4, [(not J.t(L_GameBrew.bmOpen())), "no black market in Terror"])
				J.fcall(band, [30.0])
				J.fcall(ok_4, [L_GameBrew.bmOpen()])
				J.fcall(band, [90.0])
				var L__5 = [{"maxHp": 100.0, "hp": 100.0, "atk": 10.0, "boss": true}, {"maxHp": 100.0, "hp": 100.0, "atk": 10.0}, {"maxHp": 100.0, "hp": 100.0, "atk": 10.0}, {"maxHp": 100.0, "hp": 100.0, "atk": 10.0}]
				L_GameDread.dreadWave(L__5, {"room": 2.0})
				var _f130 = func(e_2 = null):
					return (e_2.get("elite") if e_2 is Dictionary else J.g(e_2, "elite"))
				J.fcall(eq_4, [J.length_(J.mc_filter(L__5, _f130)), 2.0, "two elites with the Captain"])
				J.fcall(eq_4, [J.g((L__5[0] if L__5 is Array and L__5.size() > 0 else J.gi(L__5, 0.0)), "maxHp"), 115.0])
				J.fcall(band, [10.0])
				var L2_1 = [{"maxHp": 100.0, "hp": 100.0, "atk": 10.0}]
				L_GameDread.dreadWave(L2_1, {"room": 0.0})
				J.fcall(eq_4, [J.g((L2_1[0] if L2_1 is Array and L2_1.size() > 0 else J.gi(L2_1, 0.0)), "maxHp"), 90.0])
			var _f131 = func():
				J.fcall(town_2, [30.0, {"embalm": 2.0}])
				if L_GameData.S is Dictionary: L_GameData.S["embalm"] = []
				else: J.sk(L_GameData.S, "embalm", [])
				J.fcall(band, [5.0])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = J.add(7.0, L_GameDread.CALL_DAY)
				else: J.sk(L_GameData.S, "day", J.add(7.0, L_GameDread.CALL_DAY))
				L_GameDread.dreadDawn()
				J.fcall(eq_4, [J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))), 1.0, "a body at the gate"])
				J.fcall(eq_4, [L_GamePlayer.T_("mourners"), 1.0])
				J.fcall(band, [60.0])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = J.add(7.0, L_GameDread.TRIBUTE_DAY)
				else: J.sk(L_GameData.S, "day", J.add(7.0, L_GameDread.TRIBUTE_DAY))
				var g_8 = J.g(L_GameData.S, "gold")
				L_GameDread.dreadDawn()
				J.fcall(ok_4, [J.gt(J.g(L_GameData.S, "gold"), g_8), "a tribute"])
				J.fcall(eq_4, [L_GamePlayer.T_("tributes"), 1.0])
			return J.fcall(J.get_global("steps"), [["prices, siege gaps, wave strength and pay; Terror shuts the black market and brings two elites", _f123], ["Calm mourners bring a body; the Afraid leave a tribute", _f131]])
		J.fcall(test_4, ["Dread bands: prices, siege gaps, wave strength and pay; Terror shuts the black market and brings two elites; Calm mourners bring a body; the Afraid leave a tribute", _f122])
		var _f132 = func():
			J.fcall(fresh_4, [10.0])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {}
			else: J.sk(L_GameData.S, "build", {})
			J.fcall(ok_4, [(not J.t(L_GameDread.ordersOn()))])
			J.fcall(eq_4, [L_GameDread.orders(), null])
			J.fcall(ok_4, [J.mc_test(_RE29, J.fcall(renderAll_4, ["quest"]))])
			J.fcall(town_2, [30.0])
			var r_4 = J.g(J.builtin("Math"), "random")
			var _f133 = func():
				J.throw_(J.new_obj("Error", ["orders must not use Math.random"]))
				return null
			J.sk(J.builtin("Math"), "random", _f133)
			var O = null
			var _xs134 = J.exc_save()
			O = L_GameDread.orders()
			pass
			J.sk(J.builtin("Math"), "random", r_4)
			J.exc_restore(_xs134)
			J.fcall(eq_4, [(J.length_((O.get("list") if O is Dictionary else J.g(O, "list"))) + J.length_(((O.get("bonus") if O is Dictionary else J.g(O, "bonus")) if J.t((O.get("bonus") if O is Dictionary else J.g(O, "bonus"))) else []))), 3.0, "three slots: orders, and a bonus where Tribute or Old debt was drawn (R32)"])
			J.fcall(eq_4, [(O.get("day") if O is Dictionary else J.g(O, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			J.fcall(ok_4, [J.eq(L_GameDread.orders(), O), "the same day"])
			J.fcall(eq_4, [(O.get("pick") if O is Dictionary else J.g(O, "pick")), (-1.0)])
			var _f135 = func(o_2 = null):
				return J.fcall(ok_4, [J.gi(L_GameDread.ORDERS, (o_2.get("k") if o_2 is Dictionary else J.g(o_2, "k"))), (o_2.get("k") if o_2 is Dictionary else J.g(o_2, "k"))])
			J.mc_forEach((O.get("list") if O is Dictionary else J.g(O, "list")), _f135)
			var hunts = 0.0
			var d_4 = 1.0
			var _first136 = true
			while true:
				if not _first136:
					d_4 = J.n(d_4) + 1.0
					pass
				_first136 = false
				if not (J.le(d_4, 100.0)):
					break
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d_4
				else: J.sk(L_GameData.S, "day", d_4)
				if L_GameData.S is Dictionary: L_GameData.S["orders"] = null
				else: J.sk(L_GameData.S, "orders", null)
				var L__6 = J.g(L_GameDread.orders(), "list")
				var _f137 = func(o_3 = null):
					return J.eq((o_3.get("k") if o_3 is Dictionary else J.g(o_3, "k")), "hunt")
				if J.mc_some(L__6, _f137):
					hunts = J.n(hunts) + 1.0
					pass
				var _f138 = func(o_4 = null):
					return (o_4.get("k") if o_4 is Dictionary else J.g(o_4, "k"))
				J.fcall(ok_4, [J.eq(J.g(J.new_obj("Set", [J.mc_map(L__6, _f138)]), "size"), (float(L__6.size()) if L__6 is Array else J.length_(L__6))), "no repeats"])
				pass
			J.fcall(ok_4, [(J.le(hunts, 75.0) if J.t(J.ge(hunts, 45.0)) else J.ge(hunts, 45.0)), ("a Hunt about 60% of days: " + J.s(hunts))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var h_7 = J.fcall(renderAll_4, ["orders"])
			var _t139 = J.mc_test(_RE30, h_7)
			J.fcall(ok_4, [(J.mc_test(_RE31, h_7) if (_t139 is Array or _t139 is Dictionary or (_t139 and _t139 == _t139)) else _t139)])
			if L_GameData.S is Dictionary: L_GameData.S["quest"] = {"kills": 8.0, "rooms": 4.0, "clears": 1.0, "claimed": false}
			else: J.sk(L_GameData.S, "quest", {"kills": 8.0, "rooms": 4.0, "clears": 1.0, "claimed": false})
			var pts = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts")
			var x0_1 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp")
			L_GamePlayer.claimQuest()
			J.fcall(eq_4, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts"), pts, "no stat point from the old quest"])
			J.fcall(ok_4, [J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp"), x0_1), "a day's work still pays XP"])
			J.fcall(eq_4, [L_GamePlayer.T_("dayWork"), 1.0])
		J.fcall(test_4, ["Orders: the quest stays until a building stands; then three orders a day from the day, Math.random untouched", _f132])
		var _f140 = func():
			J.fcall(town_2, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["orders"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": [{"k": "hunt", "g": 2.0}, {"k": "debt"}, {"k": "clean", "g": 1.0}], "pick": (-1.0), "n": 0.0, "done": false}
			else: J.sk(L_GameData.S, "orders", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": [{"k": "hunt", "g": 2.0}, {"k": "debt"}, {"k": "clean", "g": 1.0}], "pick": (-1.0), "n": 0.0, "done": false})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.fcall(ok_4, [(not J.t(L_GameDread.pickOrder(0.0))), "in town only"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_4, [L_GameDread.pickOrder(0.0)])
			J.fcall(ok_4, [(not J.t(L_GameDread.pickOrder(1.0))), "once"])
			var P__5 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var pts_1 = (P__5.get("pts") if P__5 is Dictionary else J.g(P__5, "pts"))
			L_GameDread.orderEv("clear", 1.0)
			J.fcall(eq_4, [(P__5.get("pts") if P__5 is Dictionary else J.g(P__5, "pts")), pts_1, "a shallower gate"])
			L_GameDread.orderEv("clear", 3.0)
			J.fcall(eq_4, [(P__5.get("pts") if P__5 is Dictionary else J.g(P__5, "pts")), J.add(pts_1, L_GameData.QUEST_PTS)])
			J.fcall(ok_4, [J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "done")])
			L_GameDread.orderEv("clear", 3.0)
			J.fcall(eq_4, [(P__5.get("pts") if P__5 is Dictionary else J.g(P__5, "pts")), J.add(pts_1, L_GameData.QUEST_PTS), "pays once"])
			J.fcall(eq_4, [L_GamePlayer.T_("ord_hunt"), 1.0])
			var _f141 = func(n_5 = null):
				return J.mc_test(_RE32, (n_5.get("m") if n_5 is Dictionary else J.g(n_5, "m")))
			J.fcall(ok_4, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f141)])
			if L_GameData.S is Dictionary: L_GameData.S["orders"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": [{"k": "hunt", "g": 0.0}], "pick": 0.0, "n": 0.0, "done": false}
			else: J.sk(L_GameData.S, "orders", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": [{"k": "hunt", "g": 0.0}], "pick": 0.0, "n": 0.0, "done": false})
			var c_6 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims")) else 0.0)
			L_GameRuns.startRun(0.0)
			var r_5 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			if r_5 is Dictionary: r_5["room"] = (J.n((r_5.get("rooms") if r_5 is Dictionary else J.g(r_5, "rooms"))) - 1.0)
			else: J.sk(r_5, "room", (J.n((r_5.get("rooms") if r_5 is Dictionary else J.g(r_5, "rooms"))) - 1.0))
			J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 0.0, "dead": true}])], 0.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0))
			J.fcall(fix_2, [0.99])
			L_GameRuns.roomWon()
			J.fcall(ok_4, [J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "done"), "a real clear"])
			J.fcall(eq_4, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims"), J.add(c_6, 1.0)])
		J.fcall(test_4, ["Orders: take one in town, once; a Hunt pays a point when its gate or a deeper one falls", _f140])
		var _f142 = func():
			var _f143 = func(o_5 = null, fn = null):
				J.fcall(town_2, [30.0, {"yard": 2.0}])
				if L_GameData.S is Dictionary: L_GameData.S["orders"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": [o_5], "pick": 0.0, "n": 0.0, "done": false}
				else: J.sk(L_GameData.S, "orders", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": [o_5], "pick": 0.0, "n": 0.0, "done": false})
				var x0_2 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp")
				var l0_1 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")
				J.fcall(fn, [])
				J.fcall(ok_4, [J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "done"), (J.s((o_5.get("k") if o_5 is Dictionary else J.g(o_5, "k"))) + " done")])
				J.fcall(ok_4, [(J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp"), x0_2) if J.t(J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp"), x0_2)) else J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), l0_1)), (J.s((o_5.get("k") if o_5 is Dictionary else J.g(o_5, "k"))) + " pays XP")])
			var go = _f143
			var _f144 = func():
				var d_5 = (L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))
				L_GameDread.orderEv("raise", {"role": "reaper"})
				L_GameDread.orderEv("raise", {"role": "striker"})
				L_GameDread.orderEv("raise", {"role": "striker"})
				J.fcall(ok_4, [(not J.t(J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "done")))])
				L_GameDread.orderEv("raise", {"role": "striker"})
				J.fcall(eq_4, [(J.n((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) - J.n(d_5)), (J.n(L_GameDread.ORD_DUST) * J.n(J.add(L_GamePhasesTown.topGate(), 3.0)))])
			J.fcall(go, [{"k": "harvest", "role": "striker"}, _f144])
			var _f145 = func():
				L_GameDread.orderEv("room", {"ok": false, "di": 3.0})
				J.fcall(ok_4, [(not J.t(J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "done"))), "a minion fell"])
				L_GameDread.orderEv("room", {"ok": true, "di": 0.0})
				J.fcall(ok_4, [(not J.t(J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "done"))), "too shallow"])
				L_GameDread.orderEv("room", {"ok": true, "di": 2.0})
			J.fcall(go, [{"k": "clean", "g": 1.0}, _f145])
			var _c_7 = J.fcall(corpse_4, [{}])
			if L_GameData.S is Dictionary: L_GameData.S["cleanDay"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(L_GameData.S, "cleanDay", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			J.fcall(eq_4, [L_GameDread.cleanRaise(), L_GameDread.CLEAN_RAISE])
			var _o146 = L_GameData.S
			var _t147 = J.n((_o146.get("day") if _o146 is Dictionary else J.g(_o146, "day")))
			if _o146 is Dictionary: _o146["day"] = _t147 + 1.0
			else: J.sk(_o146, "day", _t147 + 1.0)
			J.fcall(eq_4, [L_GameDread.cleanRaise(), 0.0])
			var _f148 = func():
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 30.0)
				var _f149 = func(a_5 = null, b_9 = null):
					return J.add(a_5, b_9)
				var n_6 = J.mc_reduce(J.call_static("Object", "values", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f149, 0.0)
				L_GameDread.orderEv("floor")
				L_GameDread.orderEv("floor")
				L_GameDread.orderEv("floor")
				var _f150 = func(a_6 = null, b_10 = null):
					return J.add(a_6, b_10)
				J.fcall(eq_4, [J.mc_reduce(J.call_static("Object", "values", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f150, 0.0), J.add(n_6, 1.0)])
			J.fcall(go, [{"k": "climb"}, _f148])
			var _f151 = func():
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 40.0
				else: J.sk(L_GameData.S, "dread", 40.0)
				L_GameDread.orderEv("comm")
				J.fcall(eq_4, [L_GameDread.dreadOf(), (40.0 - J.n(L_GameDread.DREAD_TITHE))])
			J.fcall(go, [{"k": "tribute"}, _f151])
			var _f152 = func():
				var g_9 = J.g(L_GameData.S, "gold")
				L_GameDread.orderEv("bounty", 400.0)
				J.fcall(eq_4, [(J.n(J.g(L_GameData.S, "gold")) - J.n(g_9)), 200.0])
			J.fcall(go, [{"k": "debt"}, _f152])
			var _f153 = func():
				J.fcall(mkMinion_4, [{"lvl": 30.0}])
				var m_5 = J.fcall(mkMinion_4, [{"lvl": 5.0}])
				J.fcall(ok_4, [L_GamePhasesTown.toReserve((m_5.get("uid") if m_5 is Dictionary else J.g(m_5, "uid")))])
				var w_1 = (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))
				J.fcall(ok_4, [L_GameDread.standWatch()])
				J.fcall(eq_4, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), (J.n(w_1) - 1.0)])
				J.fcall(ok_4, [(J.gt((m_5.get("lvl") if m_5 is Dictionary else J.g(m_5, "lvl")), 5.0) if J.t(J.gt((m_5.get("lvl") if m_5 is Dictionary else J.g(m_5, "lvl")), 5.0)) else J.gt((m_5.get("xp") if m_5 is Dictionary else J.g(m_5, "xp")), 0.0)), "the Yard trained"])
			J.fcall(go, [{"k": "watch"}, _f153])
			J.fcall(town_2, [30.0])
			J.fcall(band, [90.0])
			if L_GameData.S is Dictionary: L_GameData.S["orders"] = null
			else: J.sk(L_GameData.S, "orders", null)
			var O_1 = L_GameDread.orders()
			var _f154 = func(o_6 = null):
				return J.eq((o_6.get("k") if o_6 is Dictionary else J.g(o_6, "k")), "plunder")
			var i_6 = J.mc_findIndex((O_1.get("list") if O_1 is Dictionary else J.g(O_1, "list")), _f154)
			J.fcall(ok_4, [J.ge(i_6, 0.0), "Terror offers Plunder"])
			var g_10 = J.g(L_GameData.S, "gold")
			var d_6 = L_GameDread.dreadOf()
			J.fcall(ok_4, [L_GameDread.pickOrder(i_6)])
			J.fcall(ok_4, [J.gt(J.g(L_GameData.S, "gold"), g_10)])
			J.fcall(eq_4, [L_GameDread.dreadOf(), J.m_min_v([100.0, J.add(d_6, L_GameDread.DREAD_PLUNDER)])])
			J.fcall(ok_4, [J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "done"), "at once"])
		J.fcall(test_4, ["Orders: Harvest, Clean kill, Climb, Tribute, Old debt, Stand watch and Plunder pay what they say, with XP", _f142])
		var _f155 = func():
			J.fcall(town_2, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["orders"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": [{"k": "harvest", "role": "striker"}], "pick": 0.0, "n": 0.0, "done": false}
			else: J.sk(L_GameData.S, "orders", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": [{"k": "harvest", "role": "striker"}], "pick": 0.0, "n": 0.0, "done": false})
			var c_8 = J.fcall(corpse_4, [{"role": "striker"}])
			J.fcall(raiseScene_3, [[c_8], 30.0])
			J.fcall(fix_2, [0.0])
			L_GameRuns.tryRaise((c_8.get("id") if c_8 is Dictionary else J.g(c_8, "id")))
			J.fcall(eq_4, [J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "n"), 1.0, "a raise counts"])
			var g_11 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"orders": {"day": 3.0, "list": [{"k": "hunt", "g": 2.0}, {"k": "nope"}, {"k": "harvest", "role": "x"}, {"k": "clean", "g": 99.0}, {"k": "debt"}], "pick": 7.0, "n": "z"}, "dread": "x", "unpaid": {"crypt": 1.0, "fake": 1.0}, "titheDay": "q"}])])]))
			var _f156 = func(o_7 = null):
				return (o_7.get("k") if o_7 is Dictionary else J.g(o_7, "k"))
			J.fcall(eq_4, [J.call_static("JSON", "stringify", [J.mc_map(J.g((g_11.get("orders") if g_11 is Dictionary else J.g(g_11, "orders")), "list"), _f156)]), "[\"hunt\",\"debt\"]"])
			J.fcall(eq_4, [J.g((g_11.get("orders") if g_11 is Dictionary else J.g(g_11, "orders")), "pick"), (-1.0)])
			J.fcall(eq_4, [J.g((g_11.get("orders") if g_11 is Dictionary else J.g(g_11, "orders")), "n"), 0.0])
			J.fcall(eq_4, [(g_11.get("dread") if g_11 is Dictionary else J.g(g_11, "dread")), L_GameDread.DREAD_START])
			J.fcall(eq_4, [J.call_static("JSON", "stringify", [(g_11.get("unpaid") if g_11 is Dictionary else J.g(g_11, "unpaid"))]), "{\"crypt\":1}"])
			J.fcall(ok_4, [(not J.has_key(g_11, "titheDay"))])
			var g2_3 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"dread": 250.0}])])]))
			J.fcall(eq_4, [(g2_3.get("dread") if g2_3 is Dictionary else J.g(g2_3, "dread")), 100.0])
		J.fcall(test_4, ["Orders: a bounty, a commission, a Tower floor and a raise feed them from the real systems; saves keep sound orders", _f155])
		var _f157 = func():
			J.fcall(town_2, [30.0, {"crypt": 4.0, "yard": 3.0}])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
			var g_12 = L_GamePhasesTown.topGate()
			J.fcall(eq_4, [L_GameDread.upkeepOf("crypt"), ((2.0 * J.n(L_GameDread.UPKEEP)) * J.n(J.add(g_12, 1.0)))])
			J.fcall(eq_4, [L_GameDread.upkeepOf("forge"), 0.0])
			J.fcall(eq_4, [L_GameDread.upkeepAll(), ((3.0 * J.n(L_GameDread.UPKEEP)) * J.n(J.add(g_12, 1.0)))])
			J.sk_acc(L_GameData.S, "gold", 100000.0)
			J.fcall(eq_4, [L_GameDread.upkeepDawn(), L_GameDread.upkeepAll()])
			J.fcall(eq_4, [J.g(L_GameData.S, "gold"), (100000.0 - J.n(L_GameDread.upkeepAll()))])
			J.fcall(eq_4, [J.length_(J.call_static("Object", "keys", [(L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid"))])), 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"yard": {"3": "a"}}
			else: J.sk(L_GameData.S, "spec", {"yard": {"3": "a"}})
			J.fcall(ok_4, [L_GameTown2.hasSpec("yard", 3.0, "a")])
			J.sk_acc(L_GameData.S, "gold", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 30.0
			else: J.sk(L_GameData.S, "dread", 30.0)
			L_GameDread.upkeepDawn()
			J.fcall(ok_4, [(J.g((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")), "yard") if J.t(J.g((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")), "crypt")) else J.g((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")), "crypt"))])
			J.fcall(eq_4, [L_GamePhasesTown.bl("crypt"), 3.0])
			J.fcall(eq_4, [L_GamePhasesTown.blRaw("crypt"), 4.0])
			J.fcall(ok_4, [(not J.t(L_GameTown2.hasSpec("yard", 3.0, "a"))), "the pick is off"])
			J.fcall(eq_4, [L_GameDread.dreadOf(), J.add(30.0, L_GameDread.DREAD_UNPAID)])
			J.sk_acc(L_GameData.S, "gold", 100000.0)
			L_GameDread.upkeepDawn()
			J.fcall(eq_4, [L_GamePhasesTown.bl("crypt"), 4.0])
			J.fcall(ok_4, [L_GameTown2.hasSpec("yard", 3.0, "a")])
			var _f158 = func(n_7 = null):
				return J.mc_test(_RE33, (n_7.get("m") if n_7 is Dictionary else J.g(n_7, "m")))
			J.fcall(ok_4, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f158)])
			if L_GameData.S is Dictionary: L_GameData.S["siege"] = ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {})
			else: J.sk(L_GameData.S, "siege", ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {}))
			J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg", "crypt")
			J.fcall(eq_4, [L_GameDread.upkeepAll(), (J.n(L_GameDread.UPKEEP) * J.n(J.add(g_12, 1.0))), "a burned building costs nothing"])
			J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tlist"] = true
			else: J.sk(L_UiIcons.ui, "tlist", true)
			var h_8 = J.fcall(renderAll_4, ["upkeep"])
			var _t159 = J.mc_test(_RE34, h_8)
			var _t160 = (J.mc_test(_RE35, h_8) if (_t159 is Array or _t159 is Dictionary or (_t159 and _t159 == _t159)) else _t159)
			var _t161 = (J.mc_test(_RE36, h_8) if (_t160 is Array or _t160 is Dictionary or (_t160 and _t160 == _t160)) else _t160)
			J.fcall(ok_4, [(J.mc_test(_RE37, h_8) if (_t161 is Array or _t161 is Dictionary or (_t161 and _t161 == _t161)) else _t161)])
			J.fcall(invariants_4, ["upkeep"])
			J.fcall(fresh_4, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 1.0, "forge": 1.0}
			else: J.sk(L_GameData.S, "build", {"crypt": 1.0, "forge": 1.0})
			J.sk_acc(L_GameData.S, "gold", 5.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
			else: J.sk(L_GameData.S, "watches", 0.0)
			var d0 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			L_GamePlayer.endDay()
			J.fcall(eq_4, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.add(d0, 1.0), "dawn runs with no upkeep due"])
		J.fcall(test_4, ["Upkeep: levels past 2 cost gold at dawn; an unpaid building loses its top level and its pick until a dawn pays", _f157])
		var _f162 = func():
			J.fcall(fresh_4, [30.0])
			J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 1000000.0}])], 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"bell": 5.0}
			else: J.sk(L_GameData.S, "build", {"bell": 5.0})
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {}
			else: J.sk(L_GameData.S, "spec", {})
			var _f163 = func(boss = null):
				var _o166 = L_GameData.S
				var _t167 = J.n((_o166.get("uid") if _o166 is Dictionary else J.g(_o166, "uid")))
				if _o166 is Dictionary: _o166["uid"] = _t167 + 1.0
				else: J.sk(_o166, "uid", _t167 + 1.0)
				return {"id": ("x" + J.s((_t167 + 1.0))), "name": "Militia Spearman", "base": "Militia Spearman", "maxHp": 1000.0, "hp": 1000.0, "atk": 10.0, "boss": (not not (boss is Array or boss is Dictionary or (boss and boss == boss)))}
			var mk = _f163
			var L__7 = [J.fcall(mk, []), J.fcall(mk, [])]
			L_GameDread.bellDefense(L__7, {"room": 0.0})
			J.fcall(ok_4, [(J.g(J.g((L__7[0] if L__7 is Array and L__7.size() > 0 else J.gi(L__7, 0.0)), "dots"), "bleed") if J.t(J.g((L__7[0] if L__7 is Array and L__7.size() > 0 else J.gi(L__7, 0.0)), "dots")) else J.g((L__7[0] if L__7 is Array and L__7.size() > 0 else J.gi(L__7, 0.0)), "dots")), "caltrops"])
			J.fcall(eq_4, [J.g((L__7[0] if L__7 is Array and L__7.size() > 0 else J.gi(L__7, 0.0)), "hp"), 950.0, "arrow slits"])
			L__7 = [J.fcall(mk, [])]
			L_GameDread.bellDefense(L__7, {"room": 1.0})
			J.fcall(ok_4, [J.le(J.g((L__7[0] if L__7 is Array and L__7.size() > 0 else J.gi(L__7, 0.0)), "hp"), (((1000.0 - 50.0) - J.m_round((100.0 * (1.0 - J.n(L_GameData.foeRes((L__7[0] if L__7 is Array and L__7.size() > 0 else J.gi(L__7, 0.0)), "fire")))))) + 1.0)), "burning oil"])
			L__7 = [J.fcall(mk, [true])]
			L_GameDread.bellDefense(L__7, {"room": 2.0})
			J.fcall(eq_4, [J.g((L__7[0] if L__7 is Array and L__7.size() > 0 else J.gi(L__7, 0.0)), "stun"), 1.0, "the bells"])
			J.fcall(ok_4, [J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield"), J.m_round((J.n(L_GamePlayer.pMax()) * 0.1))), "sanctuary"])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"bell": 1.0}
			else: J.sk(L_GameData.S, "build", {"bell": 1.0})
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield", 0.0)
			L__7 = [J.fcall(mk, [])]
			L_GameDread.bellDefense(L__7, {"room": 1.0})
			J.fcall(eq_4, [J.g((L__7[0] if L__7 is Array and L__7.size() > 0 else J.gi(L__7, 0.0)), "hp"), 1000.0, "level 1 only bleeds wave 1"])
			J.fcall(eq_4, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield"), 0.0])
		J.fcall(test_4, ["Bell Tower: wall defenses by level", _f162])
	J.fcall(_f114, [])
	var _f168 = func():
		var test_5 = [null]
		var ok_5 = [null]
		var eq_5 = [null]
		var fresh_5 = [null]
		var mkMinion_5 = [null]
		var renderAll_5 = [null]
		var invariants_5 = [null]
		var cdx_2 = [null]
		var tr_ = [null]
		var town_3 = [null]
		var warn = [null]
		var oldOrders = [null]
		var _fn169 = func():
			var g_13 = L_GamePhasesTown.topGate()
			var roles = J.call_static("Object", "keys", [L_GameData.ROLES])
			var pool = ["harvest", "clean", "debt"]
			var out = []
			if J.t(L_GamePhasesTown.bl("yard")):
				J.mc_push(pool, "watch")
				pass
			var _f170 = func(c_9 = null):
				return (not J.t((c_9.get("done") if c_9 is Dictionary else J.g(c_9, "done"))))
			if ((J.t((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm"))) and J.eq(J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "week"), L_GameBrew.weekOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))) and J.mc_some(J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "list"), _f170)):
				J.mc_push(pool, "tribute")
				pass
			if J.t(L_GamePhasesTown.towerOpen()):
				J.mc_push(pool, "climb")
				pass
			if J.lt(L_GameDread.ordHash(0.0), L_GameDread.ORD_HUNT):
				J.mc_push(out, {"k": "hunt", "g": J.m_max_v([0.0, (J.n(g_13) - (1.0 if J.lt(L_GameDread.ordHash(1.0), 0.5) else 0.0))])})
				pass
			if J.eq(J.g(L_GameDread.dreadBand(), "id"), "terror"):
				J.mc_push(out, {"k": "plunder"})
				pass
			var i_7 = 2.0
			while (((float(out.size()) if out is Array else J.length_(out)) < 3.0) and J.t((float(pool.size()) if pool is Array else J.length_(pool)))):
				var _t171 = J.n(i_7)
				i_7 = _t171 + 1.0
				var k_6 = J.gi(J.mc_splice(pool, J.m_floor((J.n(L_GameDread.ordHash(_t171)) * (float(pool.size()) if pool is Array else J.length_(pool)))), 1.0), 0.0)
				var o_8 = {"k": k_6}
				if (k_6 is String and k_6 == "harvest"):
					var _t172 = J.n(i_7)
					i_7 = _t172 + 1.0
					if o_8 is Dictionary: o_8["role"] = J.gi(roles, J.m_floor((J.n(L_GameDread.ordHash(_t172)) * (float(roles.size()) if roles is Array else J.length_(roles)))))
					else: J.sk(o_8, "role", J.gi(roles, J.m_floor((J.n(L_GameDread.ordHash(_t172)) * (float(roles.size()) if roles is Array else J.length_(roles))))))
					pass
				if (k_6 is String and k_6 == "clean"):
					if o_8 is Dictionary: o_8["g"] = J.m_max_v([0.0, (J.n(g_13) - 1.0)])
					else: J.sk(o_8, "g", J.m_max_v([0.0, (J.n(g_13) - 1.0)]))
					pass
				J.mc_push(out, o_8)
				pass
			return out
		oldOrders[0] = _fn169
		var _d173 = J.g(J.builtin("window"), "LOTD_T")
		test_5[0] = (_d173.get("test") if _d173 is Dictionary else J.g(_d173, "test"))
		ok_5[0] = (_d173.get("ok") if _d173 is Dictionary else J.g(_d173, "ok"))
		eq_5[0] = (_d173.get("eq") if _d173 is Dictionary else J.g(_d173, "eq"))
		fresh_5[0] = (_d173.get("fresh") if _d173 is Dictionary else J.g(_d173, "fresh"))
		mkMinion_5[0] = (_d173.get("mkMinion") if _d173 is Dictionary else J.g(_d173, "mkMinion"))
		renderAll_5[0] = (_d173.get("renderAll") if _d173 is Dictionary else J.g(_d173, "renderAll"))
		invariants_5[0] = (_d173.get("invariants") if _d173 is Dictionary else J.g(_d173, "invariants"))
		cdx_2[0] = (_d173.get("cdx") if _d173 is Dictionary else J.g(_d173, "cdx"))
		var _f174 = func(s_2 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs175 = J.exc_save()
			var _rv176 = L_UiView.trText(s_2)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv176
		tr_[0] = _f174
		var _f177 = func(lv_3 = null, b_11 = null):
			J.fcall(fresh_5[0], [(lv_3 if (lv_3 is Array or lv_3 is Dictionary or (lv_3 and lv_3 == lv_3)) else 30.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 10000.0
			else: J.sk(L_GameData.S, "dust", 10000.0)
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 1.0}, (b_11 if (b_11 is Array or b_11 is Dictionary or (b_11 and b_11 == b_11)) else {})])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 1.0}, (b_11 if (b_11 is Array or b_11 is Dictionary or (b_11 and b_11 == b_11)) else {})]))
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = L_GameDread.DREAD_START
			else: J.sk(L_GameData.S, "dread", L_GameDread.DREAD_START)
			return L_GameData.S
		town_3[0] = _f177
		var _f178 = func():
			J.fcall(town_3[0], [30.0, {"yard": 1.0}])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 12.0
			else: J.sk(L_GameData.S, "day", 12.0)
			var L__8 = L_GameBoard.boardList()
			var O_2 = L_GameDread.orders()
			var _f179 = func(c_10 = null):
				return J.eq((c_10.get("src") if c_10 is Dictionary else J.g(c_10, "src")), "ledger")
			J.fcall(eq_5[0], [J.length_(J.mc_filter(L__8, _f179)), J.length_((O_2.get("list") if O_2 is Dictionary else J.g(O_2, "list")))])
			var _f180 = func(o_9 = null, i_8 = null):
				var _f181 = func(c_11 = null):
					return J.eq((c_11.get("id") if c_11 is Dictionary else J.g(c_11, "id")), ("o" + J.s(i_8)))
				return J.fcall(ok_5[0], [J.mc_startsWith(J.g(J.mc_find(L__8, _f181), "pay"), J.mcall(J.gi(L_GameDread.ORDERS, (o_9.get("k") if o_9 is Dictionary else J.g(o_9, "k"))), "pay", [o_9])), ("order pay " + J.s((o_9.get("k") if o_9 is Dictionary else J.g(o_9, "k"))))])
			J.mc_forEach((O_2.get("list") if O_2 is Dictionary else J.g(O_2, "list")), _f180)
			var B = L_GamePhasesTown.bounties()
			var _f182 = func(c_12 = null):
				return J.eq((c_12.get("src") if c_12 is Dictionary else J.g(c_12, "src")), "town")
			J.fcall(eq_5[0], [J.length_(J.mc_filter(L__8, _f182)), (float(B.size()) if B is Array else J.length_(B))])
			var _f183 = func(b_12 = null, i_9 = null):
				var _f184 = func(c_13 = null):
					return J.eq((c_13.get("id") if c_13 is Dictionary else J.g(c_13, "id")), ("b" + J.s(i_9)))
				return J.fcall(eq_5[0], [J.g(J.mc_find(L__8, _f184), "pay"), (b_12.get("rw") if b_12 is Dictionary else J.g(b_12, "rw")), "bounty reward"])
			J.mc_forEach(B, _f183)
			var C = L_GameBrew.commissions()
			var _f185 = func(c_14 = null, i_10 = null):
				var _f186 = func(x_2 = null):
					return J.eq((x_2.get("id") if x_2 is Dictionary else J.g(x_2, "id")), ("c" + J.s(i_10)))
				return J.fcall(eq_5[0], [J.call_static("JSON", "stringify", [J.g(J.mc_find(L__8, _f186), "pay")]), J.call_static("JSON", "stringify", [L_GameBrew.commPay(c_14)]), "commission pay"])
			J.mc_forEach(C, _f185)
			for v_1 in J.iter(L_GameVillages.VIL_IDS):
				var _f187 = func(x_3 = null):
					return J.eq((x_3.get("src") if x_3 is Dictionary else J.g(x_3, "src")), ("vil:" + J.s(v_1)))
				var c_15 = J.mc_find(L__8, _f187)
				J.fcall(ok_5[0], [c_15, ("a favor from " + J.s(v_1))])
				J.fcall(eq_5[0], [(c_15.get("k") if c_15 is Dictionary else J.g(c_15, "k")), J.g(L_GameVillages.vilFav(v_1), "k")])
				J.fcall(ok_5[0], [J.mc_includes((c_15.get("pay") if c_15 is Dictionary else J.g(c_15, "pay")), (("+" + J.s(L_GameVillages.VIL_FAV)) + " standing"))])
				pass
			var _f188 = func(c_16 = null):
				var _t189 = ((J.length_((c_16.get("ask") if c_16 is Dictionary else J.g(c_16, "ask"))) > 3.0) if J.t(J.eq(J.typeof_((c_16.get("ask") if c_16 is Dictionary else J.g(c_16, "ask"))), "string")) else J.eq(J.typeof_((c_16.get("ask") if c_16 is Dictionary else J.g(c_16, "ask"))), "string"))
				return (J.ge((c_16.get("due") if c_16 is Dictionary else J.g(c_16, "due")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) if J.t((J.ge((c_16.get("n") if c_16 is Dictionary else J.g(c_16, "n")), 1.0) if (_t189 is Array or _t189 is Dictionary or (_t189 and _t189 == _t189)) else _t189)) else (J.ge((c_16.get("n") if c_16 is Dictionary else J.g(c_16, "n")), 1.0) if (_t189 is Array or _t189 is Dictionary or (_t189 and _t189 == _t189)) else _t189))
			J.fcall(ok_5[0], [J.mc_every(L__8, _f188), "every line has an ask, a count and a deadline"])
			var h_9 = J.fcall(renderAll_5[0], ["board"])
			J.fcall(ok_5[0], [J.mc_test(_RE38, h_9)])
			J.fcall(ok_5[0], [(not J.mc_test(_RE39, h_9)), "one panel where there were two"])
			J.fcall(ok_5[0], [J.mc_test(_RE40, h_9)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bf"] = "open"
			else: J.sk(L_UiIcons.ui, "bf", "open")
			var h2 = J.fcall(renderAll_5[0], ["open"])
			J.fcall(ok_5[0], [J.mc_test(_RE41, h2)])
			J.fcall(ok_5[0], [(not J.mc_test(_RE42, h2)), "the Open filter shows bounties only"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bf"] = "all"
			else: J.sk(L_UiIcons.ui, "bf", "all")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "market"
			else: J.sk(L_UiIcons.ui, "tab", "market")
			J.fcall(ok_5[0], [(not J.mc_test(_RE43, J.fcall(renderAll_5[0], ["market"]))), "no commission block on the Market"])
		J.fcall(test_5[0], ["Board: every open order, bounty, commission and favor, each with the pay its system pays", _f178])
		var _f190 = func():
			J.fcall(town_3[0], [30.0, {"yard": 1.0}])
			var bon = 0.0
			var seen = {"market": 0.0, "town": 0.0}
			var d_7 = 1.0
			var _first191 = true
			while true:
				if not _first191:
					d_7 = J.n(d_7) + 1.0
					pass
				_first191 = false
				if not (J.le(d_7, 200.0)):
					break
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d_7
				else: J.sk(L_GameData.S, "day", d_7)
				if L_GameData.S is Dictionary: L_GameData.S["orders"] = null
				else: J.sk(L_GameData.S, "orders", null)
				if L_GameData.S is Dictionary: L_GameData.S["comm"] = {"week": L_GameBrew.weekOf(d_7), "list": [{"k": "tro", "role": "striker", "g": 0.0, "n": 5.0}]}
				else: J.sk(L_GameData.S, "comm", {"week": L_GameBrew.weekOf(d_7), "list": [{"k": "tro", "role": "striker", "g": 0.0, "n": 5.0}]})
				var old = J.fcall(oldOrders[0], [])
				var O_3 = L_GameDread.orders()
				var _f192 = func(o_10 = null):
					return ((not J.eq((o_10.get("k") if o_10 is Dictionary else J.g(o_10, "k")), "debt")) if J.t((not J.eq((o_10.get("k") if o_10 is Dictionary else J.g(o_10, "k")), "tribute"))) else (not J.eq((o_10.get("k") if o_10 is Dictionary else J.g(o_10, "k")), "tribute")))
				var want = J.mc_filter(old, _f192)
				var _f193 = func(o_11 = null):
					return (J.eq((o_11.get("k") if o_11 is Dictionary else J.g(o_11, "k")), "tribute") if J.t(J.eq((o_11.get("k") if o_11 is Dictionary else J.g(o_11, "k")), "tribute")) else J.eq((o_11.get("k") if o_11 is Dictionary else J.g(o_11, "k")), "debt"))
				var _f194 = func(o_12 = null):
					return ("market" if J.eq((o_12.get("k") if o_12 is Dictionary else J.g(o_12, "k")), "tribute") else "town")
				var b_13 = J.mc_map(J.mc_filter(old, _f193), _f194)
				var _f195 = func(o_13 = null):
					return ((not J.eq((o_13.get("k") if o_13 is Dictionary else J.g(o_13, "k")), "debt")) if J.t((not J.eq((o_13.get("k") if o_13 is Dictionary else J.g(o_13, "k")), "tribute"))) else (not J.eq((o_13.get("k") if o_13 is Dictionary else J.g(o_13, "k")), "tribute")))
				J.fcall(ok_5[0], [J.mc_every((O_3.get("list") if O_3 is Dictionary else J.g(O_3, "list")), _f195), "never posted"])
				J.fcall(eq_5[0], [J.call_static("JSON", "stringify", [(O_3.get("list") if O_3 is Dictionary else J.g(O_3, "list"))]), J.call_static("JSON", "stringify", [want]), (("day " + J.s(d_7)) + ": the other orders")])
				J.fcall(eq_5[0], [J.call_static("JSON", "stringify", [((O_3.get("bonus") if O_3 is Dictionary else J.g(O_3, "bonus")) if J.t((O_3.get("bonus") if O_3 is Dictionary else J.g(O_3, "bonus"))) else [])]), J.call_static("JSON", "stringify", [b_13]), (("day " + J.s(d_7)) + ": the bonus")])
				if J.t((float(b_13.size()) if b_13 is Array else J.length_(b_13))):
					bon = J.n(bon) + 1.0
					pass
				var _f196 = func(x_4 = null):
					var _o197 = seen
					var _k198 = x_4
					var _t199 = J.n(J.gi(_o197, _k198))
					J.si(_o197, _k198, _t199 + 1.0)
					return _t199
				J.mc_forEach(b_13, _f196)
				pass
			J.fcall(ok_5[0], [(J.gt((seen.get("town") if seen is Dictionary else J.g(seen, "town")), 0.0) if J.t((J.gt((seen.get("market") if seen is Dictionary else J.g(seen, "market")), 0.0) if J.t(J.gt(bon, 20.0)) else J.gt(bon, 20.0))) else (J.gt((seen.get("market") if seen is Dictionary else J.g(seen, "market")), 0.0) if J.t(J.gt(bon, 20.0)) else J.gt(bon, 20.0))), ("bonus days: " + J.s(bon))])
			var d_8 = 1.0
			var _first200 = true
			while true:
				if not _first200:
					d_8 = J.n(d_8) + 1.0
					pass
				_first200 = false
				if not (J.lt(d_8, 200.0)):
					break
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d_8
				else: J.sk(L_GameData.S, "day", d_8)
				if L_GameData.S is Dictionary: L_GameData.S["orders"] = null
				else: J.sk(L_GameData.S, "orders", null)
				var _t201 = J.g(L_GameDread.orders(), "bonus")
				if J.mc_includes((_t201 if (_t201 is Array or _t201 is Dictionary or (_t201 and _t201 == _t201)) else []), "town"):
					break
					pass
				pass
			var B_1 = L_GamePhasesTown.bounties()
			J.sk((B_1[0] if B_1 is Array and B_1.size() > 0 else J.gi(B_1, 0.0)), "base", (-999.0))
			var g_14 = J.g(L_GameData.S, "gold")
			var gw = (J.g(J.g((B_1[0] if B_1 is Array and B_1.size() > 0 else J.gi(B_1, 0.0)), "rw"), "g") if J.t(J.g(J.g((B_1[0] if B_1 is Array and B_1.size() > 0 else J.gi(B_1, 0.0)), "rw"), "g")) else 0.0)
			J.fcall(ok_5[0], [L_GamePhasesTown.claimBounty(0.0)])
			var _t203 = gw
			var _t204 = J.m_round((J.n(gw) * 0.5))
			J.fcall(eq_5[0], [(J.n(J.g(L_GameData.S, "gold")) - J.n(g_14)), J.add(_t203, (_t204 if (_t204 is Array or _t204 is Dictionary or (_t204 and _t204 == _t204)) else (100.0 * J.n(J.add(L_GamePhasesTown.topGate(), 1.0))))), "half its gold again"])
			J.fcall(ok_5[0], [(not J.mc_includes((J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "bonus") if J.t(J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "bonus")) else []), "town")), "once"])
			J.sk((B_1[1] if B_1 is Array and B_1.size() > 1 else J.gi(B_1, 1.0)), "base", (-999.0))
			var g2_4 = J.g(L_GameData.S, "gold")
			var gw2 = (J.g(J.g((B_1[1] if B_1 is Array and B_1.size() > 1 else J.gi(B_1, 1.0)), "rw"), "g") if J.t(J.g(J.g((B_1[1] if B_1 is Array and B_1.size() > 1 else J.gi(B_1, 1.0)), "rw"), "g")) else 0.0)
			J.fcall(ok_5[0], [L_GamePhasesTown.claimBounty(1.0)])
			J.fcall(eq_5[0], [(J.n(J.g(L_GameData.S, "gold")) - J.n(g2_4)), gw2, "a second claim pays only itself"])
			var d_9 = 1.0
			var _first205 = true
			while true:
				if not _first205:
					d_9 = J.n(d_9) + 1.0
					pass
				_first205 = false
				if not (J.lt(d_9, 200.0)):
					break
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d_9
				else: J.sk(L_GameData.S, "day", d_9)
				if L_GameData.S is Dictionary: L_GameData.S["orders"] = null
				else: J.sk(L_GameData.S, "orders", null)
				if L_GameData.S is Dictionary: L_GameData.S["comm"] = {"week": L_GameBrew.weekOf(d_9), "list": [{"k": "tro", "role": "striker", "g": 0.0, "n": 1.0}]}
				else: J.sk(L_GameData.S, "comm", {"week": L_GameBrew.weekOf(d_9), "list": [{"k": "tro", "role": "striker", "g": 0.0, "n": 1.0}]})
				var _t206 = J.g(L_GameDread.orders(), "bonus")
				if J.mc_includes((_t206 if (_t206 is Array or _t206 is Dictionary or (_t206 and _t206 == _t206)) else []), "market"):
					break
					pass
				pass
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
			else: J.sk(L_GameData.S, "trophies", {})
			var _o207 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _f209 = func(m_6 = null):
				return J.eq((m_6[1] if m_6 is Array and m_6.size() > 1 else J.gi(m_6, 1.0)), "striker")
			var _k208 = J.gi(J.mc_find(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "mobs"), _f209), 0.0)
			var _t210 = 3.0
			J.si(_o207, _k208, _t210)
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 40.0
			else: J.sk(L_GameData.S, "dread", 40.0)
			J.fcall(ok_5[0], [L_GameBrew.commFill(0.0)])
			J.fcall(eq_5[0], [L_GameDread.dreadOf(), ((40.0 - J.n(L_GameDread.DREAD_COMM)) - J.n(L_GameDread.DREAD_TITHE)), "the commission and its bonus"])
			J.fcall(eq_5[0], [J.g((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")), "pick"), (-1.0), "no pick used"])
		J.fcall(test_5[0], ["Board: Tribute and Old debt never post: on the days they would, a bonus pays once, and the other orders are the old draw", _f190])
		var _f211 = func():
			J.fcall(town_3[0], [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 90.0
			else: J.sk(L_GameData.S, "dread", 90.0)
			if L_GameData.S is Dictionary: L_GameData.S["orders"] = null
			else: J.sk(L_GameData.S, "orders", null)
			var L__9 = L_GameBoard.boardList()
			var _f212 = func(c_17 = null):
				return J.eq((c_17.get("k") if c_17 is Dictionary else J.g(c_17, "k")), "plunder")
			var p_4 = J.mc_find(L__9, _f212)
			J.fcall(ok_5[0], [((p_4.get("red") if p_4 is Dictionary else J.g(p_4, "red")) if (p_4 is Array or p_4 is Dictionary or (p_4 and p_4 == p_4)) else p_4)])
			J.fcall(ok_5[0], [J.mc_includes((p_4.get("pay") if p_4 is Dictionary else J.g(p_4, "pay")), (("+" + J.s(L_GameDread.DREAD_PLUNDER)) + " dread"))])
			var h_10 = J.fcall(renderAll_5[0], ["plunder"])
			J.fcall(ok_5[0], [J.mc_test(_RE44, h_10)])
			J.fcall(ok_5[0], [L_GameDread.pickOrder((p_4.get("i") if p_4 is Dictionary else J.g(p_4, "i")))])
			J.fcall(ok_5[0], [J.g(L_GameDread.orders(), "done")])
			var _f213 = func(c_18 = null):
				return ((c_18.get("can") if c_18 is Dictionary else J.g(c_18, "can")) if J.t(J.eq((c_18.get("src") if c_18 is Dictionary else J.g(c_18, "src")), "ledger")) else J.eq((c_18.get("src") if c_18 is Dictionary else J.g(c_18, "src")), "ledger"))
			J.fcall(ok_5[0], [(not J.mc_some(L_GameBoard.boardList(), _f213)), "the pick is used"])
		J.fcall(test_5[0], ["Board: Plunder at Terror shows its dread and uses the day's pick", _f211])
		var _f214 = func(tier = null, dr = null):
			J.fcall(town_3[0], [40.0, {"bell": 0.0}])
			if L_GameData.S is Dictionary: L_GameData.S["siege"] = J.call_static("Object", "assign", [{}, ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {}), {"next": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "tier": tier}])
			else: J.sk(L_GameData.S, "siege", J.call_static("Object", "assign", [{}, ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {}), {"next": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "tier": tier}]))
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = (40.0 if (dr == null) else dr)
			else: J.sk(L_GameData.S, "dread", (40.0 if (dr == null) else dr))
			if L_GameData.S is Dictionary: L_GameData.S["board"] = null
			else: J.sk(L_GameData.S, "board", null)
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			L_GamePhasesTown.siegeTick()
			var _t215 = (J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "inq") if J.t((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))) else (L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")))
			return (_t215 if (_t215 is Array or _t215 is Dictionary or (_t215 and _t215 == _t215)) else [])
		warn[0] = _f214
		var _f216 = func():
			if not J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])):
				J.fcall(town_3[0], [40.0])
				pass
			var L__10 = J.fcall(warn[0], [1.0])
			J.fcall(ok_5[0], [J.fcall(L_GamePhasesTown.siegeOpen, []), "sieges open"])
			J.fcall(eq_5[0], [(float(L__10.size()) if L__10 is Array else J.length_(L__10)), 1.0])
			J.fcall(ok_5[0], [J.gi(L_GameBoard.INQ, J.g((L__10[0] if L__10 is Array and L__10.size() > 0 else J.gi(L__10, 0.0)), "k"))])
			J.fcall(eq_5[0], [J.g((L__10[0] if L__10 is Array and L__10.size() > 0 else J.gi(L__10, 0.0)), "due"), J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next")])
			var _f217 = func(n_8 = null):
				return J.mc_test(_RE45, (n_8.get("m") if n_8 is Dictionary else J.g(n_8, "m")))
			J.fcall(ok_5[0], [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f217)])
			var k1 = J.g((L__10[0] if L__10 is Array and L__10.size() > 0 else J.gi(L__10, 0.0)), "k")
			L__10 = J.fcall(warn[0], [1.0])
			J.fcall(eq_5[0], [J.g((L__10[0] if L__10 is Array and L__10.size() > 0 else J.gi(L__10, 0.0)), "k"), k1, "a hash, not a die"])
			L__10 = J.fcall(warn[0], [3.0])
			J.fcall(eq_5[0], [(float(L__10.size()) if L__10 is Array else J.length_(L__10)), 2.0])
			var _f218 = func(c_19 = null):
				return (c_19.get("k") if c_19 is Dictionary else J.g(c_19, "k"))
			J.fcall(eq_5[0], [J.g(J.new_obj("Set", [J.mc_map(L__10, _f218)]), "size"), 2.0])
			L__10 = J.fcall(warn[0], [4.0])
			J.fcall(ok_5[0], [J.eq((float(L__10.size()) if L__10 is Array else J.length_(L__10)), 2.0)])
			if L_GameData.S is Dictionary: L_GameData.S["board"] = null
			else: J.sk(L_GameData.S, "board", null)
			J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "pd", 1.0)
			J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "warned", 0.0)
			L_GamePhasesTown.siegeTick()
			J.fcall(ok_5[0], [(not (J.t((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))) and J.t(J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "inq")))), "the Purge posts none"])
			J.del((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "pd")
			L_GameBoard.INQ_ON = false
			L__10 = J.fcall(warn[0], [3.0])
			J.fcall(eq_5[0], [(float(L__10.size()) if L__10 is Array else J.length_(L__10)), 0.0, "the off switch"])
			L_GameBoard.INQ_ON = true
			var _f219 = func(c_20 = null):
				return J.eq((c_20.get("src") if c_20 is Dictionary else J.g(c_20, "src")), "inq")
			var b_14 = J.mc_filter(L_GameBoard.boardList(), _f219)
			var _f220 = func(c_21 = null):
				return (c_21.get("night") if c_21 is Dictionary else J.g(c_21, "night"))
			J.fcall(ok_5[0], [(J.eq((float(b_14.size()) if b_14 is Array else J.length_(b_14)), 0.0) if J.t(J.eq((float(b_14.size()) if b_14 is Array else J.length_(b_14)), 0.0)) else J.mc_every(b_14, _f220))])
		J.fcall(test_5[0], ["Board: The Inquisition: one contract at a warning, two from tier 3, the same for the same save; none at the Purge", _f216])
		var _f221 = func():
			var _f222 = func(k_7 = null, o_14 = null):
				J.fcall(town_3[0], [40.0])
				if L_GameData.S is Dictionary: L_GameData.S["board"] = {"inq": [J.call_static("Object", "assign", [{"k": k_7, "due": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, ({"b": "crypt"} if (k_7 is String and k_7 == "stone") else {})])]}
				else: J.sk(L_GameData.S, "board", {"inq": [J.call_static("Object", "assign", [{"k": k_7, "due": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, ({"b": "crypt"} if (k_7 is String and k_7 == "stone") else {})])]})
				var r_6 = J.call_static("Object", "assign", [{"siege": 1.0, "events": [], "road": "grave", "siegePay": {"g": 1000.0}}, (o_14 if (o_14 is Array or o_14 is Dictionary or (o_14 and o_14 == o_14)) else {})])
				return r_6
			var run = _f222
			var r_7 = J.fcall(run, ["hold", {"hpLow": 0.6}])
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 40.0
			else: J.sk(L_GameData.S, "dread", 40.0)
			J.fcall(eq_5[0], [J.mc_join(L_GameBoard.inqCheck(r_7, true)), "Hold the line"])
			J.fcall(eq_5[0], [L_GameDread.dreadOf(), (40.0 - J.n(L_GameBoard.INQ_DREAD))])
			J.fcall(ok_5[0], [(not J.t(J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "inq"))), "they lapse once settled"])
			r_7 = J.fcall(run, ["hold", {"hpLow": 0.4}])
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 40.0
			else: J.sk(L_GameData.S, "dread", 40.0)
			J.fcall(eq_5[0], [J.length_(L_GameBoard.inqCheck(r_7, true)), 0.0])
			J.fcall(eq_5[0], [L_GameDread.dreadOf(), 40.0])
			r_7 = J.fcall(run, ["road", {"road": "north"}])
			var g_15 = J.g(L_GameData.S, "gold")
			L_GameBoard.inqCheck(r_7, true)
			J.fcall(eq_5[0], [(J.n(J.g(L_GameData.S, "gold")) - J.n(g_15)), J.m_round((1000.0 * J.n(L_GameBoard.INQ_ROAD)))])
			r_7 = J.fcall(run, ["road", {"road": "river"}])
			g_15 = J.g(L_GameData.S, "gold")
			L_GameBoard.inqCheck(r_7, true)
			J.fcall(eq_5[0], [J.g(L_GameData.S, "gold"), g_15])
			r_7 = J.fcall(run, ["none"])
			if L_GameData.S is Dictionary: L_GameData.S["stash"] = {}
			else: J.sk(L_GameData.S, "stash", {})
			L_GameBoard.inqCheck(r_7, true)
			J.fcall(eq_5[0], [L_GameBrew.stashN(L_GameBoard.INQ_BANNER), 1.0])
			r_7 = J.fcall(run, ["none"])
			if L_GameData.S is Dictionary: L_GameData.S["stash"] = {}
			else: J.sk(L_GameData.S, "stash", {})
			var m_7 = J.fcall(mkMinion_5[0], [{"lvl": 30.0}])
			if m_7 is Dictionary: m_7["hp"] = 0.0
			else: J.sk(m_7, "hp", 0.0)
			L_GameBoard.inqCheck(r_7, true)
			J.fcall(eq_5[0], [L_GameBrew.stashN(L_GameBoard.INQ_BANNER), 0.0, "a minion down"])
			r_7 = J.fcall(run, ["stone", {"burnt": "forge"}])
			L_GameBoard.inqCheck(r_7, true)
			J.fcall(eq_5[0], [J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "wk"), 1.0])
			var k_8 = (L_GameSiege2.WORK_IDS[0] if L_GameSiege2.WORK_IDS is Array and L_GameSiege2.WORK_IDS.size() > 0 else J.gi(L_GameSiege2.WORK_IDS, 0.0))
			var w0 = J.m_round((J.n(J.g(J.gi(L_GameSiege2.WORKS, k_8), "g")) * J.n(L_GameResearch.rsWorks())))
			J.fcall(eq_5[0], [L_GameSiege2.workG(k_8), J.m_round((J.n(w0) * J.n(L_GameBoard.INQ_WORK)))])
			if L_GameData.S is Dictionary: L_GameData.S["siege"] = ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {})
			else: J.sk(L_GameData.S, "siege", ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {}))
			if J.t(L_GameSiege2.workCan(k_8)):
				L_GameSiege2.buildWork(k_8)
				J.fcall(ok_5[0], [(not (J.t((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))) and J.t(J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "wk")))), "spent by the next work"])
				pass
			r_7 = J.fcall(run, ["stone", {"burnt": "crypt"}])
			L_GameBoard.inqCheck(r_7, true)
			J.fcall(ok_5[0], [(not (J.t((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))) and J.t(J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "wk")))), "the named building burned"])
			r_7 = J.fcall(run, ["road", {"road": "north"}])
			g_15 = J.g(L_GameData.S, "gold")
			L_GameBoard.inqCheck(r_7, false)
			J.fcall(eq_5[0], [J.g(L_GameData.S, "gold"), g_15, "a lost siege pays nothing"])
			J.fcall(ok_5[0], [(not (J.t((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))) and J.t(J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "inq"))))])
			J.fcall(town_3[0], [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["board"] = {"inq": [{"k": "hold", "due": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}]}
			else: J.sk(L_GameData.S, "board", {"inq": [{"k": "hold", "due": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}]})
			if L_GameData.S is Dictionary: L_GameData.S["siege"] = ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {})
			else: J.sk(L_GameData.S, "siege", ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {}))
			if L_GameData.S is Dictionary: L_GameData.S["run"] = {"siege": 1.0, "events": [], "road": "grave", "di": 3.0}
			else: J.sk(L_GameData.S, "run", {"siege": 1.0, "events": [], "road": "grave", "di": 3.0})
			L_GamePhasesTown.siegeLost(false)
			J.fcall(ok_5[0], [(not (J.t((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))) and J.t(J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "inq")))), "siegeLost lapses them"])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
		J.fcall(test_5[0], ["Board: The Inquisition: each contract pays in its condition and never outside it, and all lapse on a loss", _f221])
		var _f223 = func():
			J.fcall(town_3[0], [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 30.0
			else: J.sk(L_GameData.S, "day", 30.0)
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			L_GamePlayer.endDay()
			var L__11 = L_GameBoard.dawnList()
			J.fcall(ok_5[0], [((float(L__11.size()) if L__11 is Array else J.length_(L__11)) >= 1.0)])
			var _f224 = func(x_5 = null):
				return J.gi(L_GameBoard.DAWN_SYS, (x_5.get("s") if x_5 is Dictionary else J.g(x_5, "s")))
			J.fcall(ok_5[0], [J.mc_every(L__11, _f224), "every line has a system"])
			var _f225 = func(x_6 = null):
				return (J.mc_test(_RE46, (x_6.get("m") if x_6 is Dictionary else J.g(x_6, "m"))) if J.t(J.eq((x_6.get("s") if x_6 is Dictionary else J.g(x_6, "s")), "day")) else J.eq((x_6.get("s") if x_6 is Dictionary else J.g(x_6, "s")), "day"))
			J.fcall(ok_5[0], [J.mc_some(L__11, _f225)])
			var _f226 = func(n_9 = null):
				return (n_9.get("m") if n_9 is Dictionary else J.g(n_9, "m"))
			var N = J.mc_map((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f226)
			var _f227 = func(x_7 = null):
				var _t228 = J.mc_includes(N, (x_7.get("m") if x_7 is Dictionary else J.g(x_7, "m")))
				return J.fcall(ok_5[0], [(_t228 if (_t228 is Array or _t228 is Dictionary or (_t228 and _t228 == _t228)) else J.eq(J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))), 6.0)), "also a toast"])
			J.mc_forEach(J.mc_slice(L__11, (-6.0)), _f227)
			J.sk((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "dl", {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "l": [{"s": "day", "m": "Day 31 begins.", "c": "info"}]})
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["dawn"] = 1.0
			else: J.sk(L_UiIcons.ui, "dawn", 1.0)
			var h_11 = J.fcall(renderAll_5[0], ["quiet"])
			J.fcall(ok_5[0], [J.mc_test(_RE47, h_11)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["dawn"] = 0.0
			else: J.sk(L_UiIcons.ui, "dawn", 0.0)
			J.sk((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "dl", {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "l": [{"s": "raid", "m": "A raid held.", "c": "ok"}, {"s": "crypt", "m": "Robbers came.", "c": "bad"}, {"s": "day", "m": "Day 31 begins.", "c": "info"}]})
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = [{"m": "Robbers came.", "c": "bad"}, {"m": "A raid held.", "c": "ok"}, {"m": "Day 31 begins.", "c": "info"}]
			else: J.sk(L_GameData.S, "notices", [{"m": "Robbers came.", "c": "bad"}, {"m": "A raid held.", "c": "ok"}, {"m": "Day 31 begins.", "c": "info"}])
			J.sk((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "seen", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			h_11 = J.fcall(renderAll_5[0], ["folded"])
			J.fcall(ok_5[0], [J.mc_test(_RE48, h_11), "one toast"])
			J.fcall(ok_5[0], [(not J.mc_test(_RE49, J.mc_slice(h_11, 0.0, J.mc_indexOf(h_11, "class=\"tabs\"")))), "folded"])
			J.del((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "seen")
			h_11 = J.fcall(renderAll_5[0], ["page"])
			var _t229 = J.mc_test(_RE50, h_11)
			var _t230 = (J.mc_test(_RE49, h_11) if (_t229 is Array or _t229 is Dictionary or (_t229 and _t229 == _t229)) else _t229)
			var _t231 = (J.mc_test(_RE51, h_11) if (_t230 is Array or _t230 is Dictionary or (_t230 and _t230 == _t230)) else _t230)
			J.fcall(ok_5[0], [(J.mc_test(_RE52, h_11) if (_t231 is Array or _t231 is Dictionary or (_t231 and _t231 == _t231)) else _t231)])
			J.mcall(L_UiInput.ACTIONS, "dawnx", [])
			J.fcall(eq_5[0], [J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "seen"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			J.fcall(ok_5[0], [(not J.mc_test(_RE50, J.fcall(renderAll_5[0], ["closed"])))])
			J.mcall(L_UiInput.ACTIONS, "dawn", [])
			J.fcall(ok_5[0], [J.mc_test(_RE50, J.fcall(renderAll_5[0], ["reopened"]))])
			J.mcall(L_UiInput.ACTIONS, "dawnx", [])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["dawn"] = "off"
			else: J.sk(L_Scenes.VIEW, "dawn", "off")
			J.fcall(ok_5[0], [J.mc_test(_RE49, J.fcall(renderAll_5[0], ["off"])), "off: the old toasts"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["dawn"] = "open"
			else: J.sk(L_Scenes.VIEW, "dawn", "open")
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 3.0
			else: J.sk(L_GameData.S, "day", 3.0)
			J.del((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "seen")
			J.fcall(ok_5[0], [(not J.t(L_GameBoard.dawnDue())), ("not before day " + J.s(L_GameBoard.DAWN_FROM))])
		J.fcall(test_5[0], ["Board: The dawn collector holds every notice of a dawn, each tagged with its system; a quiet dawn says so; the toasts fold", _f223])
		var _f232 = func():
			var _f233 = func():
				J.fcall(town_3[0], [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 40.0
				else: J.sk(L_GameData.S, "day", 40.0)
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "bell", 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["crypt"] = {"rooms": [{"t": "treasure", "tr": []}], "share": 0.1, "next": 42.0}
				else: J.sk(L_GameData.S, "crypt", {"rooms": [{"t": "treasure", "tr": []}], "share": 0.1, "next": 42.0})
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt", 1.0)
				var C_1 = L_GameBoard.weekCells()
				var _f234 = func(c_22 = null):
					return J.mc_includes((c_22.get("ic") if c_22 is Dictionary else J.g(c_22, "ic")), "crypt")
				J.fcall(ok_5[0], [(not J.mc_some(C_1, _f234)), ("no crypt raid without the Bell Tower at 2: " + J.call_static("JSON", "stringify", [C_1]))])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "bell", 2.0)
				C_1 = L_GameBoard.weekCells()
				var _f235 = func(c_23 = null):
					return J.eq((c_23.get("d") if c_23 is Dictionary else J.g(c_23, "d")), 42.0)
				J.fcall(ok_5[0], [J.mc_includes(J.g(J.mc_find(C_1, _f235), "ic"), "crypt"), ("crypt with the Bell Tower: " + J.call_static("JSON", "stringify", [C_1]))])
				var _f236 = func(c_24 = null):
					return J.eq((c_24.get("d") if c_24 is Dictionary else J.g(c_24, "d")), 42.0)
				J.fcall(ok_5[0], [J.mc_includes(J.g(J.mc_find(C_1, _f236), "ic"), "bm"), "the black market every 7th day"])
				if L_GameData.S is Dictionary: L_GameData.S["siege"] = J.call_static("Object", "assign", [((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {}), {"next": 44.0, "warned": 0.0}])
				else: J.sk(L_GameData.S, "siege", J.call_static("Object", "assign", [((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {}), {"next": 44.0, "warned": 0.0}]))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sieges", 0.0)
				C_1 = L_GameBoard.weekCells()
				var _f237 = func(c_25 = null):
					return J.eq((c_25.get("d") if c_25 is Dictionary else J.g(c_25, "d")), 44.0)
				var _f238 = func(k_9 = null):
					return J.mc_startsWith(k_9, "siege")
				J.fcall(ok_5[0], [(not J.mc_some(J.g(J.mc_find(C_1, _f237), "ic"), _f238)), "no siege before it is known"])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sieges", 2.0)
				C_1 = L_GameBoard.weekCells()
				var _f239 = func(c_26 = null):
					return J.eq((c_26.get("d") if c_26 is Dictionary else J.g(c_26, "d")), 44.0)
				J.fcall(ok_5[0], [J.mc_includes(J.g(J.mc_find(C_1, _f239), "ic"), "siege~"), (("reckoned: " + J.s(J.fcall(L_GamePhasesTown.siegeOpen, []))) + J.call_static("JSON", "stringify", [C_1]))])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 43.0
				else: J.sk(L_GameData.S, "day", 43.0)
				C_1 = L_GameBoard.weekCells()
				var _f240 = func(c_27 = null):
					return J.eq((c_27.get("d") if c_27 is Dictionary else J.g(c_27, "d")), 44.0)
				J.fcall(ok_5[0], [J.mc_includes(J.g(J.mc_find(C_1, _f240), "ic"), "siege"), ("warned: " + J.call_static("JSON", "stringify", [C_1]))])
				J.fcall(ok_5[0], [J.mc_test(_RE53, L_UiTown.weekStripHTML())])
			var _f241 = func():
				J.fcall(town_3[0], [30.0])
				J.fcall(ok_5[0], [L_GameBoard.planSet(0.0, "g:1")])
				J.fcall(eq_5[0], [J.mc_join(J.g((L_GameData.S.get("plan") if L_GameData.S is Dictionary else J.g(L_GameData.S, "plan")), "w"), "|"), "g:1||"])
				J.fcall(ok_5[0], [(not J.t(L_GameBoard.planSet(1.0, "g:99"))), "not on the list"])
				var _t242 = L_GameBoard.planSet(1.0, "tower")
				J.fcall(ok_5[0], [(_t242 if (_t242 is Array or _t242 is Dictionary or (_t242 and _t242 == _t242)) else (not J.t(L_GamePhasesTown.towerOpen())))])
				J.fcall(ok_5[0], [J.mc_test(_RE54, J.fcall(renderAll_5[0], ["plan"]))])
				J.mcall(L_UiInput.ACTIONS, "plan", ["0|"])
				J.mcall(L_UiInput.ACTIONS, "plan", ["1|"])
				J.fcall(ok_5[0], [(not J.t((L_GameData.S.get("plan") if L_GameData.S is Dictionary else J.g(L_GameData.S, "plan")))), "an empty plan is dropped"])
				L_GameBoard.planSet(2.0, "g:0")
				var _o243 = L_GameData.S
				var _t244 = J.n((_o243.get("day") if _o243 is Dictionary else J.g(_o243, "day")))
				if _o243 is Dictionary: _o243["day"] = _t244 + 1.0
				else: J.sk(_o243, "day", _t244 + 1.0)
				J.fcall(eq_5[0], [L_GameBoard.planNext(), null, "yesterday's plan is gone"])
				var g_16 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(ok_5[0], [(not J.has_key(g_16, "plan"))])
			return J.fcall(J.get_global("steps"), [["The week strip shows what is known and never a hidden schedule", _f233], ["Plans are reminders: three watch slots, shown by the day, never read by a rule", _f241]])
		J.fcall(test_5[0], ["Board: The week strip shows what is known and never a hidden schedule; Plans are reminders: three watch slots, shown by the day, never read by a rule", _f232])
		var _f245 = func():
			J.fcall(town_3[0], [40.0, {"library": 3.0}])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 60.0)
			if ((not J.eq(J.typeof_global("apprCand"), "function")) and not J.t((L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand")))):
				if L_GameData.S is Dictionary: L_GameData.S["apprCand"] = {"n": "Ilse", "t": "careful", "o": 0.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
				else: J.sk(L_GameData.S, "apprCand", {"n": "Ilse", "t": "careful", "o": 0.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
				pass
			if L_GameData.S is Dictionary: L_GameData.S["appr"] = [{"n": "Ilse", "t": "careful", "o": 0.0, "lvl": 40.0, "xp": 0.0, "loy": 60.0, "army": [], "task": null, "log": [], "day": 1.0}]
			else: J.sk(L_GameData.S, "appr", [{"n": "Ilse", "t": "careful", "o": 0.0, "lvl": 40.0, "xp": 0.0, "loy": 60.0, "army": [], "task": null, "log": [], "day": 1.0}])
			var a_7 = J.gi((L_GameData.S.get("appr") if L_GameData.S is Dictionary else J.g(L_GameData.S, "appr")), 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["bounty"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": [{"id": "elites", "n": 4.0, "base": L_GamePlayer.T_("elites"), "rw": {"g": 1000.0}, "claimed": false}]}
			else: J.sk(L_GameData.S, "bounty", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": [{"id": "elites", "n": 4.0, "base": L_GamePlayer.T_("elites"), "rw": {"g": 1000.0}, "claimed": false}]})
			J.fcall(ok_5[0], [(not J.t(L_GameAppr.apprSet(0.0, "bounty", {"id": "elites"}))), "only the ordained"])
			if a_7 is Dictionary: a_7["p"] = "bone"
			else: J.sk(a_7, "p", "bone")
			J.fcall(ok_5[0], [L_GameAppr.apprSet(0.0, "bounty", {"id": "elites"})])
			J.fcall(eq_5[0], [J.g((a_7.get("task") if a_7 is Dictionary else J.g(a_7, "task")), "k"), "bounty"])
			var r_8 = J.g(J.builtin("Math"), "random")
			var _f246 = func():
				return 0.0
			J.sk(J.builtin("Math"), "random", _f246)
			var _xs247 = J.exc_save()
			L_GameAppr.apprDawn()
			pass
			J.sk(J.builtin("Math"), "random", r_8)
			J.exc_restore(_xs247)
			J.fcall(eq_5[0], [J.g(J.gi(J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list"), 0.0), "ap"), 1.0])
			J.fcall(eq_5[0], [L_GamePhasesTown.bountyGot(J.gi(J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list"), 0.0)), 1.0])
			J.sk(J.gi(J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list"), 0.0), "ap", 4.0)
			if L_GameData.S is Dictionary: L_GameData.S["orders"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": [], "pick": (-1.0), "n": 0.0, "done": false}
			else: J.sk(L_GameData.S, "orders", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": [], "pick": (-1.0), "n": 0.0, "done": false})
			var g_17 = J.g(L_GameData.S, "gold")
			var l = (a_7.get("loy") if a_7 is Dictionary else J.g(a_7, "loy"))
			J.fcall(ok_5[0], [L_GamePhasesTown.claimBounty(0.0)])
			J.fcall(eq_5[0], [(J.n(J.g(L_GameData.S, "gold")) - J.n(g_17)), 750.0, "75%"])
			J.fcall(eq_5[0], [(a_7.get("loy") if a_7 is Dictionary else J.g(a_7, "loy")), J.add(l, L_GameBoard.APPR_BTY_LOY)])
			var g2_5 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(ok_5[0], [((J.g(J.gi((g2_5.get("appr") if g2_5 is Dictionary else J.g(g2_5, "appr")), 0.0), "task") == null) if J.t((J.g(J.gi((g2_5.get("appr") if g2_5 is Dictionary else J.g(g2_5, "appr")), 0.0), "task") == null)) else J.eq(J.g(J.g(J.gi((g2_5.get("appr") if g2_5 is Dictionary else J.g(g2_5, "appr")), 0.0), "task"), "k"), "bounty"))])
		J.fcall(test_5[0], ["Board: An ordained apprentice works a bounty: it moves the counter and pays 75%, and they gain loyalty", _f245])
		var _f248 = func():
			J.fcall(town_3[0], [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["board"] = {"inq": [{"k": "hold", "due": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)}, {"k": "stone", "due": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "b": "nope"}, {"k": "zzz", "due": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)}], "wk": 1.0, "seen": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "dl": {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "l": [{"s": "raid", "m": "x<b>y</b>", "c": "ok"}, {"s": "??", "m": "z", "c": "bad"}]}}
			else: J.sk(L_GameData.S, "board", {"inq": [{"k": "hold", "due": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)}, {"k": "stone", "due": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "b": "nope"}, {"k": "zzz", "due": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)}], "wk": 1.0, "seen": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "dl": {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "l": [{"s": "raid", "m": "x<b>y</b>", "c": "ok"}, {"s": "??", "m": "z", "c": "bad"}]}})
			if L_GameData.S is Dictionary: L_GameData.S["plan"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "w": ["g:0", "", ""]}
			else: J.sk(L_GameData.S, "plan", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "w": ["g:0", "", ""]})
			var g_18 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_5[0], [J.length_(J.g((g_18.get("board") if g_18 is Dictionary else J.g(g_18, "board")), "inq")), 1.0])
			J.fcall(eq_5[0], [J.g(J.gi(J.g((g_18.get("board") if g_18 is Dictionary else J.g(g_18, "board")), "inq"), 0.0), "k"), "hold"])
			J.fcall(eq_5[0], [J.g((g_18.get("board") if g_18 is Dictionary else J.g(g_18, "board")), "wk"), 1.0])
			J.fcall(eq_5[0], [J.g(J.gi(J.g(J.g((g_18.get("board") if g_18 is Dictionary else J.g(g_18, "board")), "dl"), "l"), 0.0), "m"), "xby/b"])
			J.fcall(eq_5[0], [J.g(J.gi(J.g(J.g((g_18.get("board") if g_18 is Dictionary else J.g(g_18, "board")), "dl"), "l"), 1.0), "s"), "day"])
			J.fcall(eq_5[0], [J.gi(J.g((g_18.get("plan") if g_18 is Dictionary else J.g(g_18, "plan")), "w"), 0.0), "g:0"])
			var s1 = J.call_static("JSON", "stringify", [L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [g_18])]))])
			J.fcall(eq_5[0], [s1, J.call_static("JSON", "stringify", [g_18]), "a round trip keeps it"])
			if L_GameData.S is Dictionary: L_GameData.S["board"] = {"inq": [{"k": "hold", "due": 1.0}]}
			else: J.sk(L_GameData.S, "board", {"inq": [{"k": "hold", "due": 1.0}]})
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 10.0
			else: J.sk(L_GameData.S, "day", 10.0)
			var g3 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(ok_5[0], [(not J.has_key(g3, "board")), "a past contract lapses"])
			J.fcall(town_3[0], [30.0])
			J.del(L_GameData.S, "board")
			J.del(L_GameData.S, "plan")
			var g4 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(ok_5[0], [((not J.has_key(g4, "plan")) if J.t((not J.has_key(g4, "board"))) else (not J.has_key(g4, "board"))), "an old save gets no new keys"])
			J.fcall(ok_5[0], [J.mc_includes(J.fcall(cdx_2[0], ["board"]), "The Inquisition")])
			J.fcall(ok_5[0], [J.mc_includes(J.fcall(cdx_2[0], ["dawn"]), "week strip")])
			for x_8 in J.iter(["The Board", "Hold the line", "The road you chose", "None of yours lost", "Not one stone", "What happened", "A quiet dawn", "Dawn page", "The week strip", "Button only", "Hold the siege with your HP never under 50%", "Today · 3", "Day 61: 11 reports.", "The Inquisition posts a contract for tomorrow night: Hold the line. They are on the Board."]):
				J.fcall(ok_5[0], [(not J.eq(J.fcall(tr_[0], [x_8]), x_8)), ("Turkish: " + J.s(x_8))])
				pass
			J.fcall(invariants_5[0], ["board"])
		J.fcall(test_5[0], ["Board: The save keeps S.board and S.plan, cleans them, and an old save loads unchanged; the Codex pages and Turkish", _f248])
	J.fcall(_f168, [])
	var _f249 = func():
		var _d250 = J.g(J.builtin("window"), "LOTD_T")
		var test_6 = (_d250.get("test") if _d250 is Dictionary else J.g(_d250, "test"))
		var ok_6 = (_d250.get("ok") if _d250 is Dictionary else J.g(_d250, "ok"))
		var eq_6 = (_d250.get("eq") if _d250 is Dictionary else J.g(_d250, "eq"))
		var fresh_6 = (_d250.get("fresh") if _d250 is Dictionary else J.g(_d250, "fresh"))
		var arena_5 = (_d250.get("arena") if _d250 is Dictionary else J.g(_d250, "arena"))
		var foe_5 = (_d250.get("foe") if _d250 is Dictionary else J.g(_d250, "foe"))
		var mkMinion_6 = (_d250.get("mkMinion") if _d250 is Dictionary else J.g(_d250, "mkMinion"))
		var renderAll_6 = (_d250.get("renderAll") if _d250 is Dictionary else J.g(_d250, "renderAll"))
		var invariants_6 = (_d250.get("invariants") if _d250 is Dictionary else J.g(_d250, "invariants"))
		var canon_2 = (_d250.get("canon") if _d250 is Dictionary else J.g(_d250, "canon"))
		var _f251 = func(s_3 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs252 = J.exc_save()
			var _rv253 = L_UiView.trText(s_3)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv253
		var tr_1 = _f251
		var _f254 = func(lv_4 = null):
			J.fcall(fresh_6, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 10000.0
			else: J.sk(L_GameData.S, "dust", 10000.0)
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 2.0, "workshop": (1.0 if (lv_4 == null) else lv_4)}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 2.0, "workshop": (1.0 if (lv_4 == null) else lv_4)}]))
			if L_GameData.S is Dictionary: L_GameData.S["parts"] = {}
			else: J.sk(L_GameData.S, "parts", {})
			if L_GameData.S is Dictionary: L_GameData.S["broken"] = []
			else: J.sk(L_GameData.S, "broken", [])
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {}
			else: J.sk(L_GameData.S, "spec", {})
			return L_GameData.S
		var shop = _f254
		var D_ = {"fr": "Grave Beetle", "ar": "Tunnel Rat", "hd": "Bog Witch", "co": "soul"}
		var _f255 = func(k_10 = null, n_10 = null):
			if L_GameData.S is Dictionary: L_GameData.S["parts"] = ((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")) if J.t((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))) else {})
			else: J.sk(L_GameData.S, "parts", ((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")) if J.t((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))) else {}))
			J.si((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")), k_10, J.add((J.gi((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")), k_10) if J.t(J.gi((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")), k_10)) else 0.0), (n_10 if (n_10 is Array or n_10 is Dictionary or (n_10 and n_10 == n_10)) else 1.0)))
		var kit = _f255
		var _f256 = func():
			J.fcall(kit, [(D_.get("fr") if D_ is Dictionary else J.g(D_, "fr"))])
			J.fcall(kit, [(D_.get("ar") if D_ is Dictionary else J.g(D_, "ar"))])
			J.fcall(kit, [(D_.get("hd") if D_ is Dictionary else J.g(D_, "hd"))])
		var stock = _f256
		var _f257 = func():
			J.fcall(shop, [0.0])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt", 1.0)
			J.fcall(ok_6, [(not J.t(J.mcall((L_GamePhasesTown.BUILD.get("workshop") if L_GamePhasesTown.BUILD is Dictionary else J.g(L_GamePhasesTown.BUILD, "workshop")), "open", []))), "Crypt 1"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "crRepelled", L_GameData.PACE_WS_HELD)
			J.fcall(ok_6, [J.mcall((L_GamePhasesTown.BUILD.get("workshop") if L_GamePhasesTown.BUILD is Dictionary else J.g(L_GamePhasesTown.BUILD, "workshop")), "open", []), "R38: the crypt held PACE_WS_HELD raids"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "crRepelled", 0.0)
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt", 2.0)
			J.fcall(ok_6, [J.mcall((L_GamePhasesTown.BUILD.get("workshop") if L_GamePhasesTown.BUILD is Dictionary else J.g(L_GamePhasesTown.BUILD, "workshop")), "open", [])])
			J.fcall(ok_6, [(not J.t(L_GameWorkshop.consOpen())), "not built"])
			J.fcall(shop, [])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 3.0}
			else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 3.0})
			J.fcall(ok_6, [L_GameWorkshop.sewPart("Tunnel Rat"), "R38: the first construct's parts at half"])
			J.fcall(shop, [])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "constructs", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 5.0}
			else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 5.0})
			J.fcall(ok_6, [(not J.t(L_GameWorkshop.sewPart("Tunnel Rat"))), "five is not enough"])
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat", 6.0)
			J.fcall(ok_6, [L_GameWorkshop.sewPart("Tunnel Rat")])
			J.fcall(eq_6, [L_GameWorkshop.partsOf("Tunnel Rat"), 1.0])
			J.fcall(ok_6, [(not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat"))), "spent"])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "workshop", 3.0)
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"workshop": {"3": "a"}}
			else: J.sk(L_GameData.S, "spec", {"workshop": {"3": "a"}})
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat", 4.0)
			J.fcall(ok_6, [L_GameWorkshop.sewPart("Tunnel Rat"), "Bonesmith"])
			J.fcall(eq_6, [L_GameWorkshop.partsOf("Tunnel Rat"), 2.0])
			if L_GameData.S is Dictionary: L_GameData.S["embalm"] = [{"c": {"base": "Crypt Ghoul", "name": "Crypt Ghoul", "lvl": 5.0}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, {"c": {"base": "The Crypt Warden", "name": "Boss", "lvl": 5.0, "boss": true}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}]
			else: J.sk(L_GameData.S, "embalm", [{"c": {"base": "Crypt Ghoul", "name": "Crypt Ghoul", "lvl": 5.0}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, {"c": {"base": "The Crypt Warden", "name": "Boss", "lvl": 5.0, "boss": true}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}])
			J.fcall(ok_6, [(not J.t(L_GameWorkshop.cutPart(1.0))), "not a boss"])
			J.fcall(ok_6, [L_GameWorkshop.cutPart(0.0)])
			J.fcall(eq_6, [L_GameWorkshop.partsOf("Crypt Ghoul"), 1.0])
			J.fcall(eq_6, [J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"workshop": {"3": "b"}}
			else: J.sk(L_GameData.S, "spec", {"workshop": {"3": "b"}})
			J.mc_unshift((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")), {"c": {"base": "Crypt Ghoul", "name": "Crypt Ghoul", "lvl": 5.0}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
			L_GameWorkshop.cutPart(0.0)
			J.fcall(eq_6, [L_GameWorkshop.partsOf("Crypt Ghoul"), 3.0, "Flesh Sculptor: two parts"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat", 6.0)
			J.fcall(ok_6, [(not J.t(L_GameWorkshop.sewPart("Tunnel Rat"))), "only in town"])
		J.fcall(test_6, ["Workshop: opens at the Crypt level 2; parts are sewn from trophies (4 with the Bonesmith) or cut from kept bodies", _f257])
		var _f258 = func():
			J.fcall(shop, [])
			J.fcall(stock, [])
			J.fcall(ok_6, [J.mc_test(_RE55, L_GameWorkshop.consWhy({"fr": (D_.get("fr") if D_ is Dictionary else J.g(D_, "fr")), "ar": (D_.get("ar") if D_ is Dictionary else J.g(D_, "ar")), "hd": (D_.get("hd") if D_ is Dictionary else J.g(D_, "hd"))}))])
			var g0 = J.g(L_GameData.S, "gold")
			var d0_1 = (L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))
			var w0_1 = (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))
			var p_5 = L_GameWorkshop.consCost(D_)
			var m_8 = L_GameWorkshop.buildCons(D_)
			J.fcall(ok_6, [m_8, "built"])
			J.fcall(eq_6, [(m_8.get("role") if m_8 is Dictionary else J.g(m_8, "role")), "vanguard"])
			J.fcall(eq_6, [(m_8.get("kind") if m_8 is Dictionary else J.g(m_8, "kind")), "Grave Beetle"])
			J.fcall(ok_6, [(J.eq(J.g((m_8.get("cons") if m_8 is Dictionary else J.g(m_8, "cons")), "co"), "soul") if J.t((m_8.get("cons") if m_8 is Dictionary else J.g(m_8, "cons"))) else (m_8.get("cons") if m_8 is Dictionary else J.g(m_8, "cons")))])
			J.fcall(eq_6, [J.g(L_GameData.S, "gold"), (J.n(g0) - J.n((p_5.get("g") if p_5 is Dictionary else J.g(p_5, "g"))))])
			J.fcall(eq_6, [(L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), ((J.n(d0_1) - J.n((p_5.get("d") if p_5 is Dictionary else J.g(p_5, "d")))) - J.n(L_GameWorkshop.CONS_SOUL_DUST))])
			J.fcall(eq_6, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), (J.n(w0_1) - 1.0)])
			J.fcall(eq_6, [L_GameWorkshop.partsOf((D_.get("fr") if D_ is Dictionary else J.g(D_, "fr"))), 0.0])
			J.fcall(ok_6, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m_8)])
			J.fcall(eq_6, [L_GameWorkshop.consN(), 1.0])
			J.fcall(ok_6, [J.mc_includes(L_GameWorkshop.consKits(m_8), J.gi(L_GameKits.KIT_OF, "Bog Witch")), "a kit head gives its echo"])
			J.fcall(ok_6, [L_GameWorkshop.consEchoK(m_8, J.gi(L_GameKits.KIT_OF, "Bog Witch"))])
			J.fcall(ok_6, [J.mc_test(_RE56, L_GameWorkshop.consWhy(D_)), "the cap"])
			J.fcall(eq_6, [L_GamePlayer.T_("constructs"), 1.0])
			J.fcall(shop, [])
			J.fcall(kit, ["Grave Beetle"])
			J.fcall(kit, ["Crypt Ghoul"])
			J.fcall(kit, ["Tallow Chandler"])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"b:The Crypt Warden": 1.0}
			else: J.sk(L_GameData.S, "trophies", {"b:The Crypt Warden": 1.0})
			var c_28 = {"fr": "Grave Beetle", "ar": "Crypt Ghoul", "hd": "Tallow Chandler", "co": "heart:The Crypt Warden"}
			var _f259 = func(o_15 = null):
				return J.eq((o_15[0] if o_15 is Array and o_15.size() > 0 else J.gi(o_15, 0.0)), (c_28.get("co") if c_28 is Dictionary else J.g(c_28, "co")))
			J.fcall(ok_6, [J.mc_some(L_GameWorkshop.coreOpts(), _f259), "a spare heart is a core"])
			var n_11 = L_GameWorkshop.buildCons(c_28)
			J.fcall(ok_6, [n_11])
			J.fcall(eq_6, [L_GameWorkshop.consType(n_11), (L_GameData.GATE_HITS[1] if L_GameData.GATE_HITS is Array and L_GameData.GATE_HITS.size() > 1 else J.gi(L_GameData.GATE_HITS, 1.0)), "striker arms strike with their gate"])
			J.fcall(eq_6, [L_GameWorkshop.consK(n_11, "atk"), J.add(1.0, L_GameWorkshop.CONS_HEART)])
			J.fcall(eq_6, [L_GamePlayer.T_("heartCores"), 1.0])
			J.fcall(ok_6, [(not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Crypt Warden"))), "the heart is spent"])
			J.fcall(eq_6, [L_GameWorkshop.consType({"cons": {"ar": "Crypt Ghoul"}}), (L_GameData.GATE_HITS[1] if L_GameData.GATE_HITS is Array and L_GameData.GATE_HITS.size() > 1 else J.gi(L_GameData.GATE_HITS, 1.0))])
			J.fcall(eq_6, [L_GameWorkshop.consType({"cons": {"ar": "Grave Beetle"}}), "phys"])
			J.fcall(shop, [])
			J.fcall(stock, [])
			J.fcall(eq_6, [L_GameWorkshop.headTrait("Grave Beetle"), "stalwart", "the role trait"])
			J.fcall(eq_6, [L_GameWorkshop.headTrait("Bog Witch"), "hexing"])
			var x_9 = L_GameWorkshop.consPreview(J.call_static("Object", "assign", [{}, D_, {"hd": "Pit Warden"}]))
			J.fcall(ok_6, [J.mc_includes((x_9.get("traits") if x_9 is Dictionary else J.g(x_9, "traits")), "stalwart")])
		J.fcall(test_6, ["A construct: the frame sets role and HP, the arms attack and type, the head a trait or a kit, the core its gift; costs a watch", _f258])
		var _f260 = func():
			J.fcall(shop, [])
			var lo = L_GameWorkshop.consPreview({"fr": "Ember Stalker", "ar": "Ember Stalker", "hd": "Ember Stalker", "co": ""})
			var mix = L_GameWorkshop.consPreview({"fr": "Ember Stalker", "ar": "Tunnel Rat", "hd": "Tunnel Rat", "co": ""})
			J.fcall(eq_6, [(lo.get("rankI") if lo is Dictionary else J.g(lo, "rankI")), 2.0])
			J.fcall(ok_6, [J.lt((mix.get("hf") if mix is Dictionary else J.g(mix, "hf")), (lo.get("hf") if lo is Dictionary else J.g(lo, "hf"))), "lower HP factor"])
			J.fcall(eq_6, [(mix.get("hf") if mix is Dictionary else J.g(mix, "hf")), J.div(J.m_round(((J.n(J.g(L_GameWorkshop.kindInfo("Ember Stalker"), "hf")) * (1.0 - J.n(L_GameWorkshop.CONS_LOW))) * 100.0)), 100.0), "(2+0+0+2)/4: one step"])
			var m_9 = {"cons": {"fr": "Tunnel Rat", "ar": "Tunnel Rat", "hd": "Tunnel Rat", "co": "shard"}}
			J.fcall(eq_6, [L_GameWorkshop.consK(m_9, "atk"), J.add(1.0, L_GameWorkshop.CONS_SHARD_K)])
			J.fcall(eq_6, [L_GameWorkshop.consK(m_9, "hp"), 1.0])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "workshop", 4.0)
			J.fcall(eq_6, [L_GameWorkshop.consK(m_9, "hp"), J.add(1.0, L_GameWorkshop.CONS_L4)])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = {"rift": 1.0}
			else: J.sk(L_GameData.S, "run", {"rift": 1.0})
			J.fcall(eq_6, [L_GameWorkshop.consK(m_9, "atk"), J.add(1.0, L_GameWorkshop.CONS_SHARD_RIFT)])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			L_GameWorkshop.CONS_ON = false
			J.fcall(eq_6, [L_GameWorkshop.consK(m_9, "atk"), 1.0, "off"])
			L_GameWorkshop.CONS_ON = true
		J.fcall(test_6, ["Mismatched parts cost 5% a gate step; a striker frame of gate 3 with gate-1 parts is weaker; Rift core and level 4", _f260])
		var _f261 = func():
			J.fcall(shop, [])
			J.fcall(stock, [])
			var m_10 = L_GameWorkshop.buildCons(D_)
			var r_9 = {"events": []}
			J.fcall(ok_6, [L_GameWorkshop.consBreak(m_10, r_9)])
			J.fcall(ok_6, [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m_10))])
			J.fcall(ok_6, [J.mc_includes((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken")), m_10)])
			J.fcall(eq_6, [(m_10.get("broken") if m_10 is Dictionary else J.g(m_10, "broken")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			J.fcall(ok_6, [J.length_((r_9.get("events") if r_9 is Dictionary else J.g(r_9, "events")))])
			J.fcall(ok_6, [(not J.t(L_GameWorkshop.consRepairReady(m_10))), "not the same day"])
			J.fcall(ok_6, [(not J.t(L_GameWorkshop.repairCons((m_10.get("uid") if m_10 is Dictionary else J.g(m_10, "uid")))))])
			var _o262 = L_GameData.S
			var _t263 = J.n((_o262.get("day") if _o262 is Dictionary else J.g(_o262, "day")))
			if _o262 is Dictionary: _o262["day"] = _t263 + 1.0
			else: J.sk(_o262, "day", _t263 + 1.0)
			J.fcall(ok_6, [L_GameWorkshop.consRepairReady(m_10)])
			var c_29 = L_GameWorkshop.consRepairCost(m_10)
			J.fcall(eq_6, [(c_29.get("g") if c_29 is Dictionary else J.g(c_29, "g")), (J.n(L_GameWorkshop.CONS_REPAIR_G) * J.n(J.add((m_10.get("rankI") if m_10 is Dictionary else J.g(m_10, "rankI")), 1.0)))])
			var g0_1 = J.g(L_GameData.S, "gold")
			J.fcall(ok_6, [L_GameWorkshop.repairCons((m_10.get("uid") if m_10 is Dictionary else J.g(m_10, "uid")))])
			J.fcall(eq_6, [J.g(L_GameData.S, "gold"), (J.n(g0_1) - J.n((c_29.get("g") if c_29 is Dictionary else J.g(c_29, "g"))))])
			J.fcall(ok_6, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m_10)])
			J.fcall(eq_6, [(m_10.get("hp") if m_10 is Dictionary else J.g(m_10, "hp")), (m_10.get("maxHp") if m_10 is Dictionary else J.g(m_10, "maxHp"))])
			J.fcall(ok_6, [((m_10.get("broken") if m_10 is Dictionary else J.g(m_10, "broken")) == null)])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "workshop", 2.0)
			J.fcall(eq_6, [J.g(L_GameWorkshop.consRepairCost(m_10), "g"), J.m_round(((J.n(L_GameWorkshop.CONS_REPAIR_G) * J.n(J.add((m_10.get("rankI") if m_10 is Dictionary else J.g(m_10, "rankI")), 1.0))) * 0.5))])
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"workshop": {"5": "b"}}
			else: J.sk(L_GameData.S, "spec", {"workshop": {"5": "b"}})
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "workshop", 5.0)
			L_GameWorkshop.consBreak(m_10)
			J.fcall(ok_6, [L_GameWorkshop.consRepairReady(m_10), "Living Steel: at once"])
			J.fcall(eq_6, [J.g(L_GameWorkshop.consRepairCost(m_10), "g"), 0.0])
			var _f264 = func(x_10 = null):
				return (not J.t((x_10.get("cons") if x_10 is Dictionary else J.g(x_10, "cons"))))
			var _t265 = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f264)
			J.fcall(ok_6, [(not J.t(L_GameWorkshop.consBreak((_t265 if (_t265 is Array or _t265 is Dictionary or (_t265 and _t265 == _t265)) else {})))), "an ordinary minion is not handled"])
			var _f266 = func(x_11 = null):
				return (J.eq((x_11.get("role") if x_11 is Dictionary else J.g(x_11, "role")), "vanguard") if J.t((not J.t((x_11.get("cons") if x_11 is Dictionary else J.g(x_11, "cons"))))) else (not J.t((x_11.get("cons") if x_11 is Dictionary else J.g(x_11, "cons")))))
			var _t267 = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f266)
			var o_16 = (_t267 if (_t267 is Array or _t267 is Dictionary or (_t267 and _t267 == _t267)) else {"role": "vanguard"})
			var _t268 = (not J.t(L_GamePhasesTown.canFuse(m_10, o_16)))
			J.fcall(ok_6, [((not J.t(L_GamePhasesTown.canFuse(o_16, m_10))) if (_t268 is Array or _t268 is Dictionary or (_t268 and _t268 == _t268)) else _t268), "never fused"])
		J.fcall(test_6, ["A construct never shatters: it breaks, waits a day, and the Workshop repairs it (half price at level 2, free with Living Steel)", _f261])
		var _f269 = func():
			J.fcall(shop, [])
			J.fcall(stock, [])
			var m_11 = L_GameWorkshop.buildCons(D_)
			J.fcall(kit, ["Crypt Ghoul"])
			var g0_2 = J.g(L_GameData.S, "gold")
			J.fcall(ok_6, [L_GameWorkshop.replacePart((m_11.get("uid") if m_11 is Dictionary else J.g(m_11, "uid")), "ar", "Crypt Ghoul")])
			J.fcall(eq_6, [J.g((m_11.get("cons") if m_11 is Dictionary else J.g(m_11, "cons")), "ar"), "Crypt Ghoul"])
			J.fcall(eq_6, [J.g(L_GameData.S, "gold"), (J.n(g0_2) - J.n(L_GameWorkshop.CONS_REPLACE))])
			J.fcall(eq_6, [L_GameWorkshop.consType(m_11), (L_GameData.GATE_HITS[1] if L_GameData.GATE_HITS is Array and L_GameData.GATE_HITS.size() > 1 else J.gi(L_GameData.GATE_HITS, 1.0))])
			J.fcall(kit, ["Marrow Mite"])
			J.fcall(ok_6, [(not J.t(L_GameWorkshop.replacePart((m_11.get("uid") if m_11 is Dictionary else J.g(m_11, "uid")), "h2", "Marrow Mite"))), "no Masterwork"])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "workshop", 5.0)
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"workshop": {"5": "a"}}
			else: J.sk(L_GameData.S, "spec", {"workshop": {"5": "a"}})
			J.fcall(ok_6, [L_GameWorkshop.replacePart((m_11.get("uid") if m_11 is Dictionary else J.g(m_11, "uid")), "h2", "Marrow Mite")])
			J.fcall(ok_6, [((J.length_((m_11.get("ht") if m_11 is Dictionary else J.g(m_11, "ht"))) + J.length_(L_GameWorkshop.consKits(m_11))) >= 2.0), "two heads"])
			J.fcall(shop, [5.0])
			if L_GameData.S is Dictionary: L_GameData.S["spec"] = {"workshop": {"5": "a"}}
			else: J.sk(L_GameData.S, "spec", {"workshop": {"5": "a"}})
			J.fcall(stock, [])
			J.fcall(kit, ["Marrow Mite"])
			J.fcall(ok_6, [L_GameWorkshop.buildCons(J.call_static("Object", "assign", [{}, D_, {"h2": "Marrow Mite"}])), "built with two heads"])
		J.fcall(test_6, ["Replacing a part: the old one is lost, the construct changes; a second head needs the Masterwork", _f269])
		var _f270 = func():
			J.fcall(shop, [5.0])
			var i_11 = 0.0
			var _first271 = true
			while true:
				if not _first271:
					i_11 = J.n(i_11) + 1.0
					pass
				_first271 = false
				if not (J.lt(i_11, 3.0)):
					break
				J.fcall(stock, [])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				J.fcall(ok_6, [L_GameWorkshop.buildCons(D_), ("construct " + J.s(J.add(i_11, 1.0)))])
				pass
			J.fcall(eq_6, [L_GamePlayer.T_("patchwork"), 1.0])
			J.fcall(stock, [])
			J.fcall(ok_6, [J.mc_test(_RE57, L_GameWorkshop.consWhy(D_))])
			var _f272 = func(m_12 = null):
				return (m_12.get("cons") if m_12 is Dictionary else J.g(m_12, "cons"))
			L_GameWorkshop.consBreak(J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f272))
			J.fcall(ok_6, [J.mc_test(_RE57, L_GameWorkshop.consWhy(D_)), "the broken still count"])
			J.fcall(shop, [])
			J.fcall(kit, ["Ember Stalker"])
			J.fcall(kit, ["Crypt Ghoul"])
			J.fcall(kit, ["Tunnel Rat"])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"b:The Choir Eternal": 1.0}
			else: J.sk(L_GameData.S, "trophies", {"b:The Choir Eternal": 1.0})
			J.fcall(ok_6, [L_GameWorkshop.buildCons({"fr": "Ember Stalker", "ar": "Crypt Ghoul", "hd": "Tunnel Rat", "co": "heart:The Choir Eternal"})])
			J.fcall(eq_6, [L_GamePlayer.T_("gatesInOne"), 1.0])
		J.fcall(test_6, ["Three constructs at level 5 earn Patchwork Army; four gates in one; the cap counts the broken", _f270])
		var _f273 = func():
			J.fcall(shop, [])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 6.0}
			else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 6.0})
			if L_GameData.S is Dictionary: L_GameData.S["embalm"] = [{"c": {"base": "Crypt Ghoul", "name": "Crypt Ghoul", "lvl": 5.0}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}]
			else: J.sk(L_GameData.S, "embalm", [{"c": {"base": "Crypt Ghoul", "name": "Crypt Ghoul", "lvl": 5.0}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "workshop"
			else: J.sk(L_UiIcons.ui, "tab", "workshop")
			var h_12 = J.fcall(renderAll_6, ["workshop"])
			var _t274 = J.mc_includes(h_12, "data-a=\"wssew\"")
			var _t275 = (J.mc_includes(h_12, "data-a=\"wscut\"") if (_t274 is Array or _t274 is Dictionary or (_t274 and _t274 == _t274)) else _t274)
			J.fcall(ok_6, [(J.mc_includes(h_12, "data-a=\"wsslot\"") if (_t275 is Array or _t275 is Dictionary or (_t275 and _t275 == _t275)) else _t275), "the bench"])
			J.mcall(L_UiInput.ACTIONS, "wssew", ["Tunnel Rat"])
			J.fcall(eq_6, [L_GameWorkshop.partsOf("Tunnel Rat"), 1.0])
			J.fcall(stock, [])
			J.mcall(L_UiInput.ACTIONS, "wsslot", ["fr"])
			J.mcall(L_UiInput.ACTIONS, "wspick", [(D_.get("fr") if D_ is Dictionary else J.g(D_, "fr"))])
			J.fcall(eq_6, [J.g((L_UiIcons.ui.get("ws") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ws")), "fr"), (D_.get("fr") if D_ is Dictionary else J.g(D_, "fr"))])
			J.fcall(eq_6, [J.g((L_UiIcons.ui.get("ws") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ws")), "s"), "ar", "moves on"])
			J.mcall(L_UiInput.ACTIONS, "wspick", [(D_.get("ar") if D_ is Dictionary else J.g(D_, "ar"))])
			J.mcall(L_UiInput.ACTIONS, "wspick", [(D_.get("hd") if D_ is Dictionary else J.g(D_, "hd"))])
			J.fcall(eq_6, [J.g((L_UiIcons.ui.get("ws") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ws")), "s"), "co"])
			J.mcall(L_UiInput.ACTIONS, "wspick", ["soul"])
			h_12 = J.fcall(renderAll_6, ["workshop preview"])
			var _t276 = J.mc_includes(h_12, "ws-card")
			J.fcall(ok_6, [(J.mc_includes(h_12, "data-a=\"wsbuild\"") if (_t276 is Array or _t276 is Dictionary or (_t276 and _t276 == _t276)) else _t276)])
			J.mcall(L_UiInput.ACTIONS, "wsbuild", [])
			J.fcall(eq_6, [L_GameWorkshop.consN(), 1.0])
			var m_13 = J.gi(L_GameWorkshop.consAll(), 0.0)
			L_GameWorkshop.consBreak(m_13)
			var _o277 = L_GameData.S
			var _t278 = J.n((_o277.get("day") if _o277 is Dictionary else J.g(_o277, "day")))
			if _o277 is Dictionary: _o277["day"] = _t278 + 1.0
			else: J.sk(_o277, "day", _t278 + 1.0)
			h_12 = J.fcall(renderAll_6, ["workshop broken"])
			J.fcall(ok_6, [J.mc_includes(h_12, "data-a=\"wsfix\"")])
			J.mcall(L_UiInput.ACTIONS, "wsfix", [J.s((m_13.get("uid") if m_13 is Dictionary else J.g(m_13, "uid")))])
			J.fcall(ok_6, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m_13)])
			J.mcall(L_UiInput.ACTIONS, "wsrep", [J.s((m_13.get("uid") if m_13 is Dictionary else J.g(m_13, "uid")))])
			J.fcall(eq_6, [J.g((L_UiIcons.ui.get("ws") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ws")), "r"), (m_13.get("uid") if m_13 is Dictionary else J.g(m_13, "uid"))])
			h_12 = J.fcall(renderAll_6, ["workshop replace"])
			J.fcall(ok_6, [J.mc_includes(h_12, "Replacing a part")])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "codex"
			else: J.sk(L_UiIcons.ui, "tab", "codex")
			J.fcall(ok_6, [J.mc_includes(L_UiCodex.consCxHTML(), "Constructs")])
			for s_4 in J.iter(["Bone Workshop", "Build the Bone Workshop first.", "Fill all four slots.", "First Stitch", "Constructs", "The workbench"]):
				J.fcall(ok_6, [(not J.eq(J.fcall(tr_1, [s_4]), s_4)), ("Turkish: " + J.s(s_4))])
				pass
			J.fcall(invariants_6, [])
		J.fcall(test_6, ["The bench on the Town tab: sew, cut, the slots, the preview card, build, repair; the Codex section; Turkish", _f273])
		var _f279 = func():
			J.fcall(shop, [])
			J.fcall(stock, [])
			var m_14 = L_GameWorkshop.buildCons(D_)
			J.fcall(kit, ["Tunnel Rat", 2.0])
			L_GameWorkshop.consBreak(m_14)
			var j = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			L_GamePlayer.normalizeSave(j)
			J.fcall(eq_6, [J.fcall(canon_2, [(j.get("parts") if j is Dictionary else J.g(j, "parts"))]), J.fcall(canon_2, [(L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts"))])])
			J.fcall(eq_6, [J.length_((j.get("broken") if j is Dictionary else J.g(j, "broken"))), 1.0])
			J.fcall(eq_6, [J.g(J.g(J.gi((j.get("broken") if j is Dictionary else J.g(j, "broken")), 0.0), "cons"), "fr"), (D_.get("fr") if D_ is Dictionary else J.g(D_, "fr"))])
			var b_15 = {"army": [{"cons": {"fr": "Nope"}, "lvl": 1.0}], "reserve": [], "parts": {"Nope": 3.0, "Tunnel Rat": "2"}, "broken": [{"cons": D_, "lvl": 3.0, "role": "vanguard", "broken": "x"}, 5.0, {"lvl": 2.0}]}
			L_GameWorkshop.consFix(b_15)
			J.fcall(ok_6, [(not J.t(J.g(J.gi((b_15.get("army") if b_15 is Dictionary else J.g(b_15, "army")), 0.0), "cons")))])
			J.fcall(eq_6, [J.fcall(canon_2, [(b_15.get("parts") if b_15 is Dictionary else J.g(b_15, "parts"))]), J.fcall(canon_2, [{"Tunnel Rat": 2.0}])])
			J.fcall(eq_6, [J.length_((b_15.get("broken") if b_15 is Dictionary else J.g(b_15, "broken"))), 1.0])
			J.fcall(eq_6, [J.g(J.gi((b_15.get("broken") if b_15 is Dictionary else J.g(b_15, "broken")), 0.0), "broken"), 0.0])
			var c_30 = {"army": [], "reserve": []}
			L_GameWorkshop.consFix(c_30)
			J.fcall(ok_6, [((not J.has_key(c_30, "broken")) if J.t((not J.has_key(c_30, "parts"))) else (not J.has_key(c_30, "parts"))), "only what is there"])
			L_GameWorkshop.CONS_ON = false
			J.fcall(ok_6, [(not J.t(L_GameWorkshop.consOpen()))])
			L_GameWorkshop.CONS_ON = true
		J.fcall(test_6, ["Save: parts, constructs and the broken survive; bad data is cleaned; off switch", _f279])
		var _f280 = func():
			J.fcall(shop, [])
			J.fcall(stock, [])
			var m_15 = L_GameWorkshop.buildCons(D_)
			J.fcall(kit, ["Grave Beetle"])
			J.fcall(kit, ["Tunnel Rat", 3.0])
			J.fcall(ok_6, [(not J.t(L_GameWorkshop.replacePart((m_15.get("uid") if m_15 is Dictionary else J.g(m_15, "uid")), "pl", "Grave Beetle"))), "not yet Greater"])
			if m_15 is Dictionary: m_15["stage"] = 1.0
			else: J.sk(m_15, "stage", 1.0)
			J.fcall(ok_6, [(not J.t(L_GameWorkshop.replacePart((m_15.get("uid") if m_15 is Dictionary else J.g(m_15, "uid")), "pl", "Tunnel Rat"))), "a plate is a vanguard part"])
			var g0_3 = J.g(L_GameData.S, "gold")
			J.fcall(ok_6, [L_GameWorkshop.replacePart((m_15.get("uid") if m_15 is Dictionary else J.g(m_15, "uid")), "pl", "Grave Beetle")])
			J.fcall(eq_6, [J.g(L_GameData.S, "gold"), (J.n(g0_3) - J.n(L_GameWorkshop.CONS_REPLACE))])
			J.fcall(eq_6, [L_GamePlayer.T_("evoSlots"), 1.0])
			J.fcall(eq_6, [L_GameWorkshop.consDr(m_15, 1000.0), J.m_round((1000.0 * (1.0 - J.n(L_GameWorkshop.CONS_PLATE_MATCH)))), "a plate of the frame's gate"])
			J.sk((m_15.get("cons") if m_15 is Dictionary else J.g(m_15, "cons")), "pl", "Skeleton Guard")
			J.fcall(eq_6, [L_GameWorkshop.consDr(m_15, 1000.0), J.m_round((1000.0 * (1.0 - J.n(L_GameWorkshop.CONS_PLATE_MATCH))))])
			J.sk((m_15.get("cons") if m_15 is Dictionary else J.g(m_15, "cons")), "pl", "Grave Beetle")
			J.sk((m_15.get("cons") if m_15 is Dictionary else J.g(m_15, "cons")), "fr", "Skeleton Guard")
			J.fcall(eq_6, [L_GameWorkshop.consDr(m_15, 1000.0), J.m_round((1000.0 * (1.0 - J.n(L_GameWorkshop.CONS_PLATE))))])
			J.sk((m_15.get("cons") if m_15 is Dictionary else J.g(m_15, "cons")), "fr", (D_.get("fr") if D_ is Dictionary else J.g(D_, "fr")))
			J.fcall(ok_6, [(not J.t(L_GameWorkshop.replacePart((m_15.get("uid") if m_15 is Dictionary else J.g(m_15, "uid")), "c2", "soul"))), "not yet Elder"])
			if m_15 is Dictionary: m_15["stage"] = 2.0
			else: J.sk(m_15, "stage", 2.0)
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"b:The Crypt Warden": 1.0}
			else: J.sk(L_GameData.S, "trophies", {"b:The Crypt Warden": 1.0})
			J.fcall(ok_6, [L_GameWorkshop.replacePart((m_15.get("uid") if m_15 is Dictionary else J.g(m_15, "uid")), "c2", "heart:The Crypt Warden")])
			J.fcall(eq_6, [L_GameWorkshop.consK(m_15, "atk"), J.add(1.0, L_GameWorkshop.CONS_HEART), "the heart in the second core"])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = {"room": 3.0, "log": []}
			else: J.sk(L_GameData.S, "run", {"room": 3.0, "log": []})
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "souls", 0.0)
			L_GameWorkshop.consKill(m_15)
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if m_15 is Dictionary: m_15["stage"] = 3.0
			else: J.sk(m_15, "stage", 3.0)
			J.fcall(ok_6, [L_GameWorkshop.replacePart((m_15.get("uid") if m_15 is Dictionary else J.g(m_15, "uid")), "wg", "Tunnel Rat")])
			var _r_10 = J.fcall(arena_5, [[J.fcall(foe_5, [{"hp": 1000000.0}])]])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = [m_15]
			else: J.sk(L_GameData.S, "army", [m_15])
			if m_15 is Dictionary: m_15["row"] = "f"
			else: J.sk(m_15, "row", "f")
			J.fcall(ok_6, [J.eq(L_GameGateRules.rowOf(m_15), "f")])
			if m_15 is Dictionary: m_15["hp"] = (m_15.get("maxHp") if m_15 is Dictionary else J.g(m_15, "maxHp"))
			else: J.sk(m_15, "hp", (m_15.get("maxHp") if m_15 is Dictionary else J.g(m_15, "maxHp")))
			L_GameRuns.hurtAlly(m_15, J.m_round((J.n((m_15.get("maxHp") if m_15 is Dictionary else J.g(m_15, "maxHp"))) * 0.9)))
			J.fcall(eq_6, [L_GameGateRules.rowOf(m_15), "b", "wings: to the back row"])
			var home = m_15.duplicate(true)   # back home it lands: the row you pick counts
			home["uid"] = 77001.0
			var mode0 = L_GameData.S.mode
			var army0 = L_GameData.S.army
			L_GameData.S.mode = "town"
			L_GameData.S.army = [home]
			L_GameGateRules.setRow(77001.0)
			J.fcall(eq_6, [L_GameGateRules.rowOf(home), "f", "wings: lands when you move it"])
			L_GameData.S.mode = mode0
			L_GameData.S.army = army0
			if m_15 is Dictionary: m_15["hp"] = (m_15.get("maxHp") if m_15 is Dictionary else J.g(m_15, "maxHp"))
			else: J.sk(m_15, "hp", (m_15.get("maxHp") if m_15 is Dictionary else J.g(m_15, "maxHp")))
			L_GameWorkshop.consRoom()
			J.fcall(eq_6, [L_GameGateRules.rowOf(m_15), "f", "a new room"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if m_15 is Dictionary: m_15["stage"] = 4.0
			else: J.sk(m_15, "stage", 4.0)
			J.fcall(ok_6, [L_GameWorkshop.replacePart((m_15.get("uid") if m_15 is Dictionary else J.g(m_15, "uid")), "cr", "Tunnel Rat")])
			J.fcall(eq_6, [L_GamePlayer.T_("consFull"), 1.0])
			var a_8 = J.fcall(mkMinion_6, [{"role": "striker"}])
			var b_16 = J.fcall(mkMinion_6, [{"role": "striker"}])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = [a_8, m_15, b_16]
			else: J.sk(L_GameData.S, "army", [a_8, m_15, b_16])
			var k_11 = J.gi(L_GameKits.KIT_OF, (D_.get("hd") if D_ is Dictionary else J.g(D_, "hd")))
			J.fcall(eq_6, [L_GameKits.echoV(a_8, k_11), L_GameWorkshop.CONS_CROWN, "the crown, beside it"])
			J.fcall(eq_6, [L_GameKits.echoV(b_16, k_11), L_GameWorkshop.CONS_CROWN])
			J.fcall(ok_6, [J.mc_includes(L_GameKits.echoKits(a_8), k_11)])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = [a_8, b_16, m_15]
			else: J.sk(L_GameData.S, "army", [a_8, b_16, m_15])
			J.fcall(eq_6, [L_GameKits.echoV(a_8, k_11), 0.0, "not beside it"])
			J.fcall(eq_6, [L_GameKits.echoV(m_15, k_11), 1.0, "its own head in full"])
			var j_1 = {"army": [J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [m_15])])], "reserve": []}
			J.sk(J.g(J.gi((j_1.get("army") if j_1 is Dictionary else J.g(j_1, "army")), 0.0), "cons"), "pl", "Tunnel Rat")
			L_GameWorkshop.consFix(j_1)
			J.fcall(ok_6, [(not J.t(J.g(J.g(J.gi((j_1.get("army") if j_1 is Dictionary else J.g(j_1, "army")), 0.0), "cons"), "pl"))), "a plate must be a vanguard part"])
			J.fcall(eq_6, [J.g(J.g(J.gi((j_1.get("army") if j_1 is Dictionary else J.g(j_1, "army")), 0.0), "cons"), "cr"), "Tunnel Rat"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "workshop"
			else: J.sk(L_UiIcons.ui, "tab", "workshop")
			J.mcall(L_UiInput.ACTIONS, "wsrep", [J.s((m_15.get("uid") if m_15 is Dictionary else J.g(m_15, "uid")))])
			var h_13 = J.fcall(renderAll_6, ["evolution slots"])
			var _t281 = J.mc_includes(h_13, "Plate")
			J.fcall(ok_6, [(J.mc_includes(h_13, "Crown") if (_t281 is Array or _t281 is Dictionary or (_t281 and _t281 == _t281)) else _t281)])
			for x_12 in J.iter(["Plate", "Second core", "Wings", "Crown", "Eternal Machine", L_GameWorkshop.evoRule("pl"), L_GameWorkshop.evoRule("wg")]):
				J.fcall(ok_6, [(not J.eq(J.fcall(tr_1, [x_12]), x_12)), ("Turkish: " + J.s(x_12))])
				pass
			J.fcall(invariants_6, [])
		J.fcall(test_6, ["Evolution slots: Greater opens the plate (a vanguard part), Elder a second core, Ancient wings, Eternal a crown", _f280])
	J.fcall(_f249, [])
	var _f282 = func():
		var _d283 = J.g(J.builtin("window"), "LOTD_T")
		var test_7 = (_d283.get("test") if _d283 is Dictionary else J.g(_d283, "test"))
		var ok_7 = (_d283.get("ok") if _d283 is Dictionary else J.g(_d283, "ok"))
		var eq_7 = (_d283.get("eq") if _d283 is Dictionary else J.g(_d283, "eq"))
		var fix_3 = (_d283.get("fix") if _d283 is Dictionary else J.g(_d283, "fix"))
		var fresh_7 = (_d283.get("fresh") if _d283 is Dictionary else J.g(_d283, "fresh"))
		var renderAll_7 = (_d283.get("renderAll") if _d283 is Dictionary else J.g(_d283, "renderAll"))
		var invariants_7 = (_d283.get("invariants") if _d283 is Dictionary else J.g(_d283, "invariants"))
		var canon_3 = (_d283.get("canon") if _d283 is Dictionary else J.g(_d283, "canon"))
		var _f284 = func(s_5 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs285 = J.exc_save()
			var _rv286 = L_UiView.trText(s_5)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv286
		var tr_2 = _f284
		var _f287 = func(o_17 = null):
			return {"c": J.call_static("Object", "assign", [{"name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 5.0, "hf": 1.0, "af": 1.0}, o_17]), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
		var body = _f287
		var _f288 = func(lv_5 = null):
			J.fcall(fresh_7, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 10000.0
			else: J.sk(L_GameData.S, "dust", 10000.0)
			if L_GameData.S is Dictionary: L_GameData.S["salts"] = 5.0
			else: J.sk(L_GameData.S, "salts", 5.0)
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"embalm": (1.0 if (lv_5 == null) else lv_5)}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"embalm": (1.0 if (lv_5 == null) else lv_5)}]))
			if L_GameData.S is Dictionary: L_GameData.S["embalm"] = [J.fcall(body, []), J.fcall(body, [{"name": "Crypt Ghoul", "base": "Crypt Ghoul"}])]
			else: J.sk(L_GameData.S, "embalm", [J.fcall(body, []), J.fcall(body, [{"name": "Crypt Ghoul", "base": "Crypt Ghoul"}])])
			if L_GameData.S is Dictionary: L_GameData.S["garden"] = []
			else: J.sk(L_GameData.S, "garden", [])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
			else: J.sk(L_GameData.S, "trophies", {})
			return L_GameData.S
		var yard = _f288
		var _f289 = func():
			J.fcall(yard, [0.0])
			J.fcall(ok_7, [(not J.t(L_GameGarden.plant(0.0))), "no Embalmery"])
			J.fcall(yard, [1.0])
			J.fcall(eq_7, [L_GameGarden.gardenPlots(), 2.0])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "embalm", 5.0)
			J.fcall(eq_7, [L_GameGarden.gardenPlots(), 6.0])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "embalm", 1.0)
			J.fcall(ok_7, [L_GameGarden.plant(0.0)])
			J.fcall(eq_7, [J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))), 1.0])
			J.fcall(eq_7, [J.length_(L_GameGarden.gardenL()), 1.0])
			var p_6 = J.gi(L_GameGarden.gardenL(), 0.0)
			var G__1 = L_GameGarden.gGrowth(p_6)
			J.fcall(eq_7, [(G__1.get("lv") if G__1 is Dictionary else J.g(G__1, "lv")), 0.0])
			J.fcall(eq_7, [(G__1.get("st") if G__1 is Dictionary else J.g(G__1, "st")), 0.0])
			J.fcall(eq_7, [(G__1.get("ch") if G__1 is Dictionary else J.g(G__1, "ch")), 10.0])
			var _o290 = L_GameData.S
			var _t291 = J.add((_o290.get("day") if _o290 is Dictionary else J.g(_o290, "day")), 3.0)
			if _o290 is Dictionary: _o290["day"] = _t291
			else: J.sk(_o290, "day", _t291)
			G__1 = L_GameGarden.gGrowth(p_6)
			J.fcall(eq_7, [(G__1.get("lv") if G__1 is Dictionary else J.g(G__1, "lv")), 1.0])
			J.fcall(eq_7, [(G__1.get("ch") if G__1 is Dictionary else J.g(G__1, "ch")), 20.0])
			var _o292 = L_GameData.S
			var _t293 = J.add((_o292.get("day") if _o292 is Dictionary else J.g(_o292, "day")), 1.0)
			if _o292 is Dictionary: _o292["day"] = _t293
			else: J.sk(_o292, "day", _t293)
			J.fcall(eq_7, [J.g(L_GameGarden.gGrowth(p_6), "lv"), 2.0])
			var _o294 = L_GameData.S
			var _t295 = J.add((_o294.get("day") if _o294 is Dictionary else J.g(_o294, "day")), 1.0)
			if _o294 is Dictionary: _o294["day"] = _t295
			else: J.sk(_o294, "day", _t295)
			G__1 = L_GameGarden.gGrowth(p_6)
			J.fcall(eq_7, [(G__1.get("st") if G__1 is Dictionary else J.g(G__1, "st")), 1.0])
			J.fcall(eq_7, [(G__1.get("lv") if G__1 is Dictionary else J.g(G__1, "lv")), 2.0])
			J.fcall(eq_7, [(G__1.get("ch") if G__1 is Dictionary else J.g(G__1, "ch")), 30.0])
			J.fcall(ok_7, [(not J.t((G__1.get("rot") if G__1 is Dictionary else J.g(G__1, "rot"))))])
			var _o296 = L_GameData.S
			var _t297 = J.add((_o296.get("day") if _o296 is Dictionary else J.g(_o296, "day")), 3.0)
			if _o296 is Dictionary: _o296["day"] = _t297
			else: J.sk(_o296, "day", _t297)
			J.fcall(ok_7, [J.g(L_GameGarden.gGrowth(p_6), "rot"), "day 8: over-ripe"])
			L_GameGarden.gardenDawn()
			J.fcall(eq_7, [L_GamePlayer.T_("overripe"), 1.0])
			L_GameGarden.gardenDawn()
			J.fcall(eq_7, [L_GamePlayer.T_("overripe"), 1.0, "announced once"])
			J.fcall(ok_7, [L_GameGarden.fertilize(0.0, "salt")])
			J.fcall(ok_7, [(not J.t(J.g(L_GameGarden.gGrowth(p_6), "rot"))), "a salt holds it a day"])
			J.fcall(eq_7, [(L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 4.0])
			var _o298 = L_GameData.S
			var _t299 = J.add((_o298.get("day") if _o298 is Dictionary else J.g(_o298, "day")), 1.0)
			if _o298 is Dictionary: _o298["day"] = _t299
			else: J.sk(_o298, "day", _t299)
			J.fcall(ok_7, [L_GameGarden.gRotten(p_6)])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"chapel_vesh": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"chapel_vesh": 1.0}]))
			if (J.eq(J.typeof_(J.fv(L_GamePantheon.iceHouse)), "function") and J.t(L_GamePantheon.iceHouse())):
				J.fcall(ok_7, [(not J.t(L_GameGarden.gRotten(p_6))), "the Ice House"])
				pass
			L_GameGarden.plant(0.0)
			J.fcall(ok_7, [(not J.t(L_GameGarden.plant(0.0))), "no kept body left"])
		J.fcall(test_7, ["Garden: plots by Embalmery level; plant a kept body; growth by days; rot from 8 unless salted or iced", _f289])
		var _f300 = func():
			J.fcall(yard, [])
			L_GameGarden.plant(0.0)
			var p_7 = J.gi(L_GameGarden.gardenL(), 0.0)
			J.fcall(ok_7, [L_GameGarden.fertilize(0.0, "meal")])
			J.fcall(eq_7, [(L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), (10000.0 - J.n(L_GameGarden.GARDEN_MEAL))])
			J.fcall(eq_7, [J.g(L_GameGarden.gGrowth(p_7), "lv"), 1.0])
			J.fcall(ok_7, [(not J.t(L_GameGarden.fertilize(0.0, "meal"))), "once"])
			J.fcall(ok_7, [(not J.t(L_GameGarden.fertilize(0.0, "blood"))), "no mender trophies"])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Marrow Mite": 3.0}
			else: J.sk(L_GameData.S, "trophies", {"Marrow Mite": 3.0})
			J.fcall(ok_7, [L_GameGarden.fertilize(0.0, "blood")])
			J.fcall(ok_7, [(not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Marrow Mite")))])
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null})
			J.fcall(ok_7, [(not J.t(L_GameGarden.fertilize(0.0, "moon"))), "not without a Pale Tide"])
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "paletide"}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "paletide"})
			J.fcall(ok_7, [L_GameGarden.fertilize(0.0, "moon")])
			J.fcall(eq_7, [J.g(L_GameGarden.gGrowth(p_7), "st"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 5.0, "Grave Beetle": 3.0, "Bog Witch": 2.0}
			else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 5.0, "Grave Beetle": 3.0, "Bog Witch": 2.0})
			J.fcall(eq_7, [J.fcall(canon_3, [L_GameGarden.graftOpts(p_7)]), J.fcall(canon_3, [["Grave Beetle"]]), "another kind, with 3 trophies"])
			J.fcall(ok_7, [L_GameGarden.graft(0.0, "Grave Beetle")])
			J.fcall(eq_7, [(p_7.get("g") if p_7 is Dictionary else J.g(p_7, "g")), "Grave Beetle"])
			J.fcall(ok_7, [(not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Grave Beetle")))])
			J.fcall(ok_7, [(not J.t(L_GameGarden.graft(0.0, "Grave Beetle"))), "once"])
		J.fcall(test_7, ["Fertilizers: Bone Meal a level, Blood Soil a ward, Moonlit Water only on a Pale Tide; a graft of another kind's kit", _f300])
		var _f301 = func():
			J.fcall(yard, [])
			L_GameGarden.plant(0.0)
			var _p_8 = J.gi(L_GameGarden.gardenL(), 0.0)
			var _o302 = L_GameData.S
			var _t303 = J.add((_o302.get("day") if _o302 is Dictionary else J.g(_o302, "day")), 5.0)
			if _o302 is Dictionary: _o302["day"] = _t303
			else: J.sk(_o302, "day", _t303)
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Marrow Mite": 3.0, "Grave Beetle": 3.0}
			else: J.sk(L_GameData.S, "trophies", {"Marrow Mite": 3.0, "Grave Beetle": 3.0})
			L_GameGarden.fertilize(0.0, "blood")
			L_GameGarden.graft(0.0, "Grave Beetle")
			var c0 = L_UiArmy.gardenChance(0.0)
			J.fcall(ok_7, [J.gt(c0, 0.0)])
			J.fcall(fix_3, [0.0])
			var _n0 = (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])))
			var r_11 = L_GameGarden.gardenRaise(0.0)
			J.fcall(ok_7, [((r_11.get("ok") if r_11 is Dictionary else J.g(r_11, "ok")) if (r_11 is Array or r_11 is Dictionary or (r_11 and r_11 == r_11)) else r_11), "raised"])
			J.fcall(eq_7, [J.length_(L_GameGarden.gardenL()), 0.0])
			var _f304 = func(x_13 = null):
				return J.eq((x_13.get("graft") if x_13 is Dictionary else J.g(x_13, "graft")), "Grave Beetle")
			var m_16 = J.mc_find(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f304)
			J.fcall(ok_7, [m_16, "the graft"])
			J.fcall(eq_7, [(m_16.get("stage") if m_16 is Dictionary else J.g(m_16, "stage")), 1.0])
			J.fcall(eq_7, [(m_16.get("lvl") if m_16 is Dictionary else J.g(m_16, "lvl")), 7.0])
			J.fcall(ok_7, [J.mc_includes((m_16.get("traits") if m_16 is Dictionary else J.g(m_16, "traits")), "warded")])
			J.fcall(eq_7, [(m_16.get("lvl0") if m_16 is Dictionary else J.g(m_16, "lvl0")), (J.n((m_16.get("lvl") if m_16 is Dictionary else J.g(m_16, "lvl"))) - J.n((L_GameSkillsMarket.EVOLVE_AT[1] if L_GameSkillsMarket.EVOLVE_AT is Array and L_GameSkillsMarket.EVOLVE_AT.size() > 1 else J.gi(L_GameSkillsMarket.EVOLVE_AT, 1.0))))])
			J.fcall(eq_7, [L_GameKits.echoV(m_16, J.gi(L_GameKits.KIT_OF, "Grave Beetle")), L_GameGarden.GRAFT_K])
			J.fcall(ok_7, [J.mc_includes(L_GameKits.echoKits(m_16), J.gi(L_GameKits.KIT_OF, "Grave Beetle"))])
			J.fcall(eq_7, [L_GamePlayer.T_("gardenRaised"), 1.0])
			J.fcall(eq_7, [L_GamePlayer.T_("graftRaised"), 1.0])
			J.fcall(yard, [])
			L_GameGarden.plant(0.0)
			var _o305 = L_GameData.S
			var _t306 = J.add((_o305.get("day") if _o305 is Dictionary else J.g(_o305, "day")), 9.0)
			if _o305 is Dictionary: _o305["day"] = _t306
			else: J.sk(_o305, "day", _t306)
			J.fcall(fix_3, [0.0])
			L_GameGarden.gardenRaise(0.0)
			var q_1 = J.gi(J.mc_slice(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), (-1.0)), 0.0)
			J.fcall(ok_7, [(J.eq((q_1.get("cd") if q_1 is Dictionary else J.g(q_1, "cd")), "rot") if J.t(J.eq((q_1.get("cd") if q_1 is Dictionary else J.g(q_1, "cd")), "rot")) else J.mc_includes((q_1.get("traits") if q_1 is Dictionary else J.g(q_1, "traits")), "necrotic")), "it rose Rotten"])
		J.fcall(test_7, ["Raising a plot: the stage, the levels, the ward and the graft rise with it; the plot empties; titles count", _f301])
		var _f307 = func():
			J.fcall(yard, [])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "garden"
			else: J.sk(L_UiIcons.ui, "tab", "garden")
			var h_14 = J.fcall(renderAll_7, ["garden empty"])
			J.fcall(ok_7, [J.mc_includes(h_14, "data-a=\"plant\"")])
			J.mcall(L_UiInput.ACTIONS, "plant", ["0"])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Grave Beetle": 3.0}
			else: J.sk(L_GameData.S, "trophies", {"Grave Beetle": 3.0})
			h_14 = J.fcall(renderAll_7, ["garden plot"])
			var _t308 = J.mc_includes(h_14, "data-a=\"gdnraise\"")
			var _t309 = (J.mc_includes(h_14, "data-a=\"fert\"") if (_t308 is Array or _t308 is Dictionary or (_t308 and _t308 == _t308)) else _t308)
			J.fcall(ok_7, [(J.mc_includes(h_14, "data-a=\"gsel\"") if (_t309 is Array or _t309 is Dictionary or (_t309 and _t309 == _t309)) else _t309)])
			J.mcall(L_UiInput.ACTIONS, "gsel", ["0"])
			h_14 = J.fcall(renderAll_7, ["graft pick"])
			J.fcall(ok_7, [J.mc_includes(h_14, "data-a=\"graft\"")])
			J.mcall(L_UiInput.ACTIONS, "graft", ["0|Grave Beetle"])
			J.fcall(eq_7, [J.g(J.gi(L_GameGarden.gardenL(), 0.0), "g"), "Grave Beetle"])
			J.mcall(L_UiInput.ACTIONS, "fert", ["0|meal"])
			J.fcall(ok_7, [J.g(J.g(J.gi(L_GameGarden.gardenL(), 0.0), "f"), "meal")])
			J.fcall(ok_7, [J.mc_includes(L_UiCodex.gardenCxHTML(), "Grafting")])
			for x_14 in J.iter(["The grave garden", "Grafting", "Green Thumb", "Over-Ripe", "Strange Fruit", "Bone Meal", "Plant", "Rises as it was"]):
				J.fcall(ok_7, [(not J.eq(J.fcall(tr_2, [x_14]), x_14)), ("Turkish: " + J.s(x_14))])
				pass
			var j_2 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			L_GamePlayer.normalizeSave(j_2)
			J.fcall(eq_7, [J.fcall(canon_3, [(j_2.get("garden") if j_2 is Dictionary else J.g(j_2, "garden"))]), J.fcall(canon_3, [(L_GameData.S.get("garden") if L_GameData.S is Dictionary else J.g(L_GameData.S, "garden"))])])
			var b_17 = {"army": [{"graft": "Nope"}, {"graft": "Grave Beetle"}], "reserve": [], "garden": [{"c": {"name": "X"}, "d": 3.0, "f": {"salt": 9.0, "meal": 1.0, "zz": 1.0}, "g": "Nope"}, 5.0, {"c": 5.0}]}
			L_GameGarden.gardenFix(b_17)
			J.fcall(eq_7, [J.length_((b_17.get("garden") if b_17 is Dictionary else J.g(b_17, "garden"))), 1.0])
			J.fcall(eq_7, [J.fcall(canon_3, [J.g(J.gi((b_17.get("garden") if b_17 is Dictionary else J.g(b_17, "garden")), 0.0), "f")]), J.fcall(canon_3, [{"meal": 1.0, "salt": L_GameGarden.GARDEN_SALT_MAX}])])
			J.fcall(ok_7, [(not J.t(J.g(J.gi((b_17.get("garden") if b_17 is Dictionary else J.g(b_17, "garden")), 0.0), "g")))])
			J.fcall(ok_7, [(not J.has_key(J.gi((b_17.get("army") if b_17 is Dictionary else J.g(b_17, "army")), 0.0), "graft"))])
			J.fcall(eq_7, [J.g(J.gi((b_17.get("army") if b_17 is Dictionary else J.g(b_17, "army")), 1.0), "graft"), "Grave Beetle"])
			var c_31 = {"army": [], "reserve": []}
			L_GameGarden.gardenFix(c_31)
			J.fcall(ok_7, [(not J.has_key(c_31, "garden"))])
			J.fcall(invariants_7, [])
		J.fcall(test_7, ["The garden on the Embalmery card; the Codex; Turkish; the save", _f307])
	J.fcall(_f282, [])
	var _f310 = func():
		var _d311 = J.g(J.builtin("window"), "LOTD_T")
		var test_8 = (_d311.get("test") if _d311 is Dictionary else J.g(_d311, "test"))
		var ok_8 = (_d311.get("ok") if _d311 is Dictionary else J.g(_d311, "ok"))
		var eq_8 = (_d311.get("eq") if _d311 is Dictionary else J.g(_d311, "eq"))
		var fresh_8 = (_d311.get("fresh") if _d311 is Dictionary else J.g(_d311, "fresh"))
		var mkMinion_7 = (_d311.get("mkMinion") if _d311 is Dictionary else J.g(_d311, "mkMinion"))
		var renderAll_8 = (_d311.get("renderAll") if _d311 is Dictionary else J.g(_d311, "renderAll"))
		var invariants_8 = (_d311.get("invariants") if _d311 is Dictionary else J.g(_d311, "invariants"))
		var canon_4 = (_d311.get("canon") if _d311 is Dictionary else J.g(_d311, "canon"))
		var _f312 = func(s_6 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs313 = J.exc_save()
			var _rv314 = L_UiView.trText(s_6)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv314
		var tr_3 = _f312
		var _f315 = func(v_2 = null, fn_1 = null):
			var r_12 = J.g(J.builtin("Math"), "random")
			var _f316 = func():
				return v_2
			J.sk(J.builtin("Math"), "random", _f316)
			var _xs317 = J.exc_save()
			var _rv318 = J.fcall(fn_1, [])
			J.sk(J.builtin("Math"), "random", r_12)
			return _rv318
		var rnd_ = _f315
		var _f319 = func(lib = null, lvl_2 = null):
			J.fcall(fresh_8, [(lvl_2 if (lvl_2 is Array or lvl_2 is Dictionary or (lvl_2 and lvl_2 == lvl_2)) else 40.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"library": (3.0 if (lib == null) else lib)}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"library": (3.0 if (lib == null) else lib)}]))
			if L_GameData.S is Dictionary: L_GameData.S["appr"] = []
			else: J.sk(L_GameData.S, "appr", [])
			if L_GameData.S is Dictionary: L_GameData.S["apprCand"] = {"n": "Edda", "t": "careful", "o": 0.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
			else: J.sk(L_GameData.S, "apprCand", {"n": "Edda", "t": "careful", "o": 0.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0})
			return L_GameData.S
		var school = _f319
		var _f320 = func(t_3 = null, o_18 = null):
			if L_GameData.S is Dictionary: L_GameData.S["apprCand"] = {"n": "Wren", "t": (t_3 if (t_3 is Array or t_3 is Dictionary or (t_3 and t_3 == t_3)) else "careful"), "o": 1.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
			else: J.sk(L_GameData.S, "apprCand", {"n": "Wren", "t": (t_3 if (t_3 is Array or t_3 is Dictionary or (t_3 and t_3 == t_3)) else "careful"), "o": 1.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			J.fcall(ok_8, [L_GameAppr.apprRecruit(), "recruited"])
			var a_9 = J.gi(L_GameAppr.apprL(), (J.length_(L_GameAppr.apprL()) - 1.0))
			J.call_static("Object", "assign", [a_9, (o_18 if (o_18 is Array or o_18 is Dictionary or (o_18 and o_18 == o_18)) else {})])
			return a_9
		var pupil = _f320
		var _f321 = func():
			J.fcall(school, [1.0])
			J.fcall(eq_8, [L_GameAppr.apprCap(), 0.0])
			J.fcall(ok_8, [(not J.t(L_GameAppr.apprRecruit()))])
			J.fcall(school, [2.0])
			J.fcall(eq_8, [L_GameAppr.apprCap(), 1.0])
			var g_19 = J.g(L_GameData.S, "gold")
			J.fcall(ok_8, [L_GameAppr.apprRecruit()])
			J.fcall(eq_8, [J.g(L_GameData.S, "gold"), (J.n(g_19) - J.n((L_GameAppr.APPR_COST[0] if L_GameAppr.APPR_COST is Array and L_GameAppr.APPR_COST.size() > 0 else J.gi(L_GameAppr.APPR_COST, 0.0))))])
			J.fcall(eq_8, [J.g(J.gi(L_GameAppr.apprL(), 0.0), "n"), "Edda"])
			J.fcall(eq_8, [J.g(J.gi(L_GameAppr.apprL(), 0.0), "loy"), L_GameAppr.APPR_LOY0])
			J.fcall(eq_8, [L_GamePlayer.T_("apprRecruited"), 1.0])
			J.fcall(ok_8, [((not J.eq(J.g((L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand")), "n"), "Edda")) if J.t((L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand"))) else (L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand"))), "a new face"])
			J.fcall(ok_8, [(not J.t(L_GameAppr.apprRecruit())), "the cap"])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "library", 4.0)
			J.fcall(eq_8, [L_GameAppr.apprCap(), 2.0])
			J.fcall(ok_8, [L_GameAppr.apprRecruit()])
			J.fcall(eq_8, [J.g(L_GameData.S, "gold"), ((J.n(g_19) - J.n((L_GameAppr.APPR_COST[0] if L_GameAppr.APPR_COST is Array and L_GameAppr.APPR_COST.size() > 0 else J.gi(L_GameAppr.APPR_COST, 0.0)))) - J.n((L_GameAppr.APPR_COST[1] if L_GameAppr.APPR_COST is Array and L_GameAppr.APPR_COST.size() > 1 else J.gi(L_GameAppr.APPR_COST, 1.0))))])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), L_GameData.ABBEY, 1.0)
			J.fcall(eq_8, [L_GameAppr.apprCap(), 2.0])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "library", 5.0)
			J.fcall(eq_8, [L_GameAppr.apprCap(), 3.0])
			J.fcall(ok_8, [L_GameAppr.apprRecruit()])
			J.fcall(eq_8, [L_GamePlayer.T_("apprThree"), 1.0])
			J.fcall(ok_8, [(not J.t(L_GameAppr.apprRecruit())), "three at most"])
			var c_32 = (L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand"))
			J.sk((L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand")), "day", (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 7.0))
			L_GameAppr.apprDawn()
			J.fcall(ok_8, [(not J.eq((L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand")), c_32)), "a week later someone new"])
			L_GameAppr.APPR_ON = false
			J.fcall(eq_8, [L_GameAppr.apprCap(), 0.0])
			L_GameAppr.APPR_ON = true
		J.fcall(test_8, ["Recruitment: one at Library 2, two at 4, three at 5 with the abbey fallen; the cost rises; a new face each week", _f321])
		var _f322 = func():
			J.fcall(school, [])
			var a_10 = J.fcall(pupil, ["careful", {"lvl": 5.0}])
			var m_17 = J.fcall(mkMinion_7, [{"lvl": 10.0}])
			var n_12 = J.fcall(mkMinion_7, [{"lvl": 10.0}])
			var k_12 = J.fcall(mkMinion_7, [{"cons": {"fr": "x"}}])
			var q_2 = J.fcall(mkMinion_7, [])
			J.fcall(ok_8, [L_GameAppr.apprGive(0.0, (m_17.get("uid") if m_17 is Dictionary else J.g(m_17, "uid")))])
			J.fcall(ok_8, [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m_17))])
			J.fcall(eq_8, [J.gi((a_10.get("army") if a_10 is Dictionary else J.g(a_10, "army")), 0.0), m_17])
			J.fcall(eq_8, [(a_10.get("loy") if a_10 is Dictionary else J.g(a_10, "loy")), J.add(L_GameAppr.APPR_LOY0, L_GameAppr.APPR_GIVE)])
			J.fcall(ok_8, [(not J.t(L_GameAppr.apprGive(0.0, (k_12.get("uid") if k_12 is Dictionary else J.g(k_12, "uid"))))), "no constructs"])
			J.fcall(ok_8, [L_GameAppr.apprGive(0.0, (n_12.get("uid") if n_12 is Dictionary else J.g(n_12, "uid")))])
			J.fcall(eq_8, [L_GameAppr.apprArmyMax(a_10), 2.0])
			J.fcall(ok_8, [(not J.t(L_GameAppr.apprGive(0.0, (q_2.get("uid") if q_2 is Dictionary else J.g(q_2, "uid"))))), "their army is full"])
			if a_10 is Dictionary: a_10["lvl"] = 10.0
			else: J.sk(a_10, "lvl", 10.0)
			J.fcall(eq_8, [L_GameAppr.apprArmyMax(a_10), 3.0])
			var _t323 = (not J.eq(L_GameRuns.freeNick(), (m_17.get("nick") if m_17 is Dictionary else J.g(m_17, "nick"))))
			J.fcall(ok_8, [(_t323 if (_t323 is Array or _t323 is Dictionary or (_t323 and _t323 == _t323)) else true)])
			J.fcall(ok_8, [L_GameAppr.apprTake(0.0, (n_12.get("uid") if n_12 is Dictionary else J.g(n_12, "uid")))])
			J.fcall(ok_8, [J.mc_includes(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), n_12)])
			J.fcall(eq_8, [(a_10.get("loy") if a_10 is Dictionary else J.g(a_10, "loy")), (J.n(J.add(L_GameAppr.APPR_LOY0, (2.0 * J.n(L_GameAppr.APPR_GIVE)))) - J.n(L_GameAppr.APPR_TAKE))])
			var g_20 = J.g(L_GameData.S, "gold")
			J.fcall(ok_8, [L_GameAppr.apprGift(0.0)])
			J.fcall(eq_8, [J.g(L_GameData.S, "gold"), (J.n(g_20) - J.n(L_GameAppr.apprGiftCost(a_10)))])
			J.fcall(ok_8, [(not J.t(L_GameAppr.apprGift(0.0))), "once a day"])
			J.fcall(ok_8, [L_GameAppr.apprDismiss(0.0)])
			J.fcall(eq_8, [J.length_(L_GameAppr.apprL()), 0.0])
			J.fcall(ok_8, [J.mc_includes(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])), m_17), "home"])
			J.fcall(invariants_8, [])
		J.fcall(test_8, ["Their army: give from the Reserve or the army (not constructs or the wall), take back, gifts once a day, dismissal brings them home", _f322])
		var _f324 = func():
			J.fcall(school, [2.0, 40.0])
			var a_11 = J.fcall(pupil, ["careful", {"lvl": 20.0}])
			J.fcall(ok_8, [(not J.t(L_GameAppr.apprSet(0.0, "farm", {"di": 3.0}))), "not cleared"])
			J.fcall(ok_8, [L_GameAppr.apprSet(0.0, "farm", {"di": 0.0})])
			J.fcall(eq_8, [J.g((a_11.get("task") if a_11 is Dictionary else J.g(a_11, "task")), "k"), "farm"])
			var _f325 = func():
				return L_GameAppr.apprGive(0.0, J.g(J.fcall(mkMinion_7, [{"lvl": 30.0}]), "uid"))
			J.mc_forEach([1.0, 2.0, 3.0], _f325)
			var g_21 = J.g(L_GameData.S, "gold")
			var _f326 = func():
				return L_GameAppr.apprDo(a_11)
			var m_18 = J.fcall(rnd_, [0.0, _f326])
			J.fcall(ok_8, [J.mc_startsWith(m_18, "came back with"), m_18])
			J.fcall(ok_8, [J.gt(J.g(L_GameData.S, "gold"), g_21)])
			J.fcall(eq_8, [J.length_((a_11.get("army") if a_11 is Dictionary else J.g(a_11, "army"))), 4.0, "a body joins when there is room"])
			J.mc_push((a_11.get("army") if a_11 is Dictionary else J.g(a_11, "army")), J.fcall(mkMinion_7, [{"lvl": 30.0}]))
			J.mc_pop((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
			var n0_1 = J.length_((a_11.get("army") if a_11 is Dictionary else J.g(a_11, "army")))
			var _f327 = func():
				return L_GameAppr.apprDo(a_11)
			m_18 = J.fcall(rnd_, [0.999, _f327])
			J.fcall(ok_8, [J.mc_startsWith(m_18, "was beaten back"), m_18])
			J.fcall(ok_8, [(J.length_((a_11.get("army") if a_11 is Dictionary else J.g(a_11, "army"))) >= (J.n(n0_1) - 1.0)), "careful: one at most"])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "library", 5.0)
			J.fcall(pupil, ["cruel"])
			J.fcall(eq_8, [L_GameAppr.apprOdds(a_11, {"k": "study"}), 1.0])
			J.fcall(ok_8, [(L_GameAppr.apprLoy(a_11, (-200.0)) == null)])
			J.fcall(eq_8, [(a_11.get("loy") if a_11 is Dictionary else J.g(a_11, "loy")), 0.0])
			if a_11 is Dictionary: a_11["task"] = null
			else: J.sk(a_11, "task", null)
			L_GameAppr.apprDawn()
			J.fcall(ok_8, [(not J.mc_includes(L_GameAppr.apprL(), a_11)), "loyalty 0: they leave"])
			J.fcall(eq_8, [L_GamePlayer.T_("apprLeft"), 1.0])
		J.fcall(test_8, ["Tasks: farm needs an old gate; a win pays and may raise a body into their army; a loss costs minions (a Careful one loses one at most)", _f324])
		var _f328 = func():
			J.fcall(school, [5.0, 40.0])
			if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Tunnel Rat": 4.0}
			else: J.sk(L_GameData.S, "kills", {"Tunnel Rat": 4.0})
			var a_12 = J.fcall(pupil, ["bookish", {"lvl": 5.0}])
			J.fcall(ok_8, [L_GameAppr.apprSet(0.0, "study", {"kind": "Tunnel Rat"})])
			L_GameAppr.apprDo(a_12)
			J.fcall(ok_8, [J.ge(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat"), (4.0 + (2.0 * J.n(L_GameAppr.APPR_STUDY))))])
			var _t329 = (not J.t(L_GameAppr.apprSet(0.0, "tend")))
			J.fcall(ok_8, [(_t329 if (_t329 is Array or _t329 is Dictionary or (_t329 and _t329 == _t329)) else L_GameGarden.gardenOpen())])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "embalm", 1.0)
			J.fcall(ok_8, [L_GameAppr.apprSet(0.0, "tend")])
			if L_GameData.S is Dictionary: L_GameData.S["embalm"] = [{"c": {"name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 5.0, "hf": 1.0, "af": 1.0}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}]
			else: J.sk(L_GameData.S, "embalm", [{"c": {"name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 5.0, "hf": 1.0, "af": 1.0}, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}])
			L_GameGarden.plant(0.0)
			var d0_2 = J.g(J.gi(L_GameGarden.gardenL(), 0.0), "d")
			L_GameAppr.apprDo(a_12)
			J.fcall(eq_8, [J.g(J.gi(L_GameGarden.gardenL(), 0.0), "d"), (J.n(d0_2) - 1.0)])
			J.fcall(ok_8, [(not J.t(L_GameAppr.apprSet(0.0, "climb")))])
			if L_GameData.S is Dictionary: L_GameData.S["tower"] = J.call_static("Object", "assign", [((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")) if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else {}), {"best": 55.0}])
			else: J.sk(L_GameData.S, "tower", J.call_static("Object", "assign", [((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")) if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else {}), {"best": 55.0}]))
			J.fcall(ok_8, [L_GameAppr.apprSet(0.0, "climb")])
			J.fcall(eq_8, [L_GameAppr.apprClimbF(), 20.0])
			var b_18 = J.fcall(pupil, ["cruel", {"lvl": 30.0}])
			L_GameAppr.apprSet(1.0, "study", {"kind": "Tunnel Rat"})
			var dr_1 = L_GameDread.dreadOf()
			L_GameAppr.apprDo(b_18)
			J.fcall(ok_8, [J.ge(L_GameDread.dreadOf(), dr_1), "cruel: dread"])
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), L_GameData.ABBEY, 1.0)
			var c_33 = J.fcall(pupil, ["devout"])
			L_GameAppr.apprSet(2.0, "study", {"kind": "Tunnel Rat"})
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 95.0
			else: J.sk(L_GameData.S, "dread", 95.0)
			if (J.t(L_GameDread.dreadOn()) and J.eq(J.g(L_GameDread.dreadBand(), "id"), "terror")):
				J.fcall(ok_8, [J.mc_startsWith(L_GameAppr.apprDo(c_33), "refuses")])
				pass
			J.fcall(fresh_8, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"library": 3.0, "crypt": 3.0, "forge": 3.0, "ossuary": 3.0, "altar": 3.0}
			else: J.sk(L_GameData.S, "build", {"library": 3.0, "crypt": 3.0, "forge": 3.0, "ossuary": 3.0, "altar": 3.0})
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["apprCand"] = {"n": "Bram", "t": "careful", "o": 0.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
			else: J.sk(L_GameData.S, "apprCand", {"n": "Bram", "t": "careful", "o": 0.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			J.fcall(ok_8, [L_GameAppr.apprRecruit()])
			var h_15 = J.gi(L_GameAppr.apprL(), 0.0)
			if h_15 is Dictionary: h_15["lvl"] = 40.0
			else: J.sk(h_15, "lvl", 40.0)
			var i_12 = 0.0
			var _first330 = true
			while true:
				if not _first330:
					i_12 = J.n(i_12) + 1.0
					pass
				_first330 = false
				if not (J.lt(i_12, 3.0)):
					break
				L_GameAppr.apprGive(0.0, J.g(J.fcall(mkMinion_7, [{"lvl": 40.0}]), "uid"))
				pass
			if J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])):
				J.fcall(ok_8, [L_GameAppr.apprSet(0.0, "hold")])
				var r_13 = {"room": 0.0, "di": 0.0, "log": []}
				if L_GameData.S is Dictionary: L_GameData.S["run"] = r_13
				else: J.sk(L_GameData.S, "run", r_13)
				var _f331 = func():
					return L_GameAppr.apprAid(r_13)
				J.fcall(rnd_, [0.0, _f331])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				J.fcall(eq_8, [(r_13.get("room") if r_13 is Dictionary else J.g(r_13, "room")), 1.0, "they held the first wave"])
				J.fcall(eq_8, [L_GamePlayer.T_("apprHeld"), 1.0])
				pass
		J.fcall(test_8, ["Study, tend, climb, hold the walls; Bookish studies twice; Cruel adds dread; Devout refuses in Terror", _f328])
		var _f332 = func():
			J.fcall(school, [])
			var a_13 = J.fcall(pupil, ["ambitious", {"lvl": 12.0}])
			var m_19 = J.fcall(mkMinion_7, [{"lvl": 8.0}])
			L_GameAppr.apprGive(0.0, (m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid")))
			L_GameAppr.apprSet(0.0, "farm", {"di": 0.0})
			if a_13 is Dictionary: a_13["log"] = [{"d": 3.0, "m": "was beaten back."}]
			else: J.sk(a_13, "log", [{"d": 3.0, "m": "was beaten back."}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "library"
			else: J.sk(L_UiIcons.ui, "tab", "library")
			var h_16 = J.fcall(renderAll_8, ["library apprentices"])
			var _t333 = J.mc_includes(h_16, "data-a=\"apset\"")
			var _t334 = (J.mc_includes(h_16, "data-a=\"apgift\"") if (_t333 is Array or _t333 is Dictionary or (_t333 and _t333 == _t333)) else _t333)
			J.fcall(ok_8, [(J.mc_includes(h_16, "data-a=\"apdis\"") if (_t334 is Array or _t334 is Dictionary or (_t334 and _t334 == _t334)) else _t334)])
			J.mcall(L_UiInput.ACTIONS, "apsel", ["g0"])
			h_16 = J.fcall(renderAll_8, ["give list"])
			var _t335 = J.mc_includes(h_16, "data-a=\"apgive\"")
			J.fcall(ok_8, [(_t335 if (_t335 is Array or _t335 is Dictionary or (_t335 and _t335 == _t335)) else (not J.mc_some(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), J.fv(L_GameAppr.apprGiveable))))])
			J.mcall(L_UiInput.ACTIONS, "apset", ["0|rest"])
			J.fcall(ok_8, [(not J.t((a_13.get("task") if a_13 is Dictionary else J.g(a_13, "task"))))])
			J.mcall(L_UiInput.ACTIONS, "apdis", ["0"])
			J.fcall(ok_8, [J.eq(J.length_(L_GameAppr.apprL()), 1.0), "two presses"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			var _t336 = J.mc_includes(L_UiCodex.apprCxHTML(), "Temperament")
			J.fcall(ok_8, [(_t336 if (_t336 is Array or _t336 is Dictionary or (_t336 and _t336 == _t336)) else J.mc_includes(L_UiCodex.apprCxHTML(), "temperament"))])
			for x_15 in J.iter(["Apprentices", "Teacher", "Three Students", "Careful", "Bookish", J.g((L_GameAppr.APPR_TEMPS.get("cruel") if L_GameAppr.APPR_TEMPS is Dictionary else J.g(L_GameAppr.APPR_TEMPS, "cruel")), "good"), (L_GameAppr.APPR_FROM[2] if L_GameAppr.APPR_FROM is Array and L_GameAppr.APPR_FROM.size() > 2 else J.gi(L_GameAppr.APPR_FROM, 2.0)), "Hold the walls", "Take as apprentice", ("Edda, " + J.s((L_GameAppr.APPR_FROM[0] if L_GameAppr.APPR_FROM is Array and L_GameAppr.APPR_FROM.size() > 0 else J.gi(L_GameAppr.APPR_FROM, 0.0)))), ("Farming the " + J.s(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "name"))), "Wren was beaten back: Mn1, Mn2 fell.", "Wren came back with +120 gold, 2 Tunnel Rat trophies.", "Loyalty 50/100", "Day 3: Wren was beaten back."]):
				J.fcall(ok_8, [(not J.eq(J.fcall(tr_3, [x_15]), x_15)), ("Turkish: " + J.s(x_15))])
				pass
			var j_3 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			var g_22 = L_GamePlayer.normalizeSave(j_3)
			J.fcall(eq_8, [J.fcall(canon_4, [(g_22.get("appr") if g_22 is Dictionary else J.g(g_22, "appr"))]), J.fcall(canon_4, [(L_GameData.S.get("appr") if L_GameData.S is Dictionary else J.g(L_GameData.S, "appr"))])])
			J.fcall(eq_8, [J.fcall(canon_4, [(g_22.get("apprCand") if g_22 is Dictionary else J.g(g_22, "apprCand"))]), J.fcall(canon_4, [(L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand"))])])
			var _f337 = func(x_16 = null):
				return J.eq((x_16.get("uid") if x_16 is Dictionary else J.g(x_16, "uid")), (m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid")))
			J.fcall(ok_8, [(not J.mc_some((g_22.get("army") if g_22 is Dictionary else J.g(g_22, "army")), _f337)), "not in the army"])
			var b_19 = {"army": [], "reserve": [], "appr": [{"n": "X", "t": "nope", "lvl": "x", "loy": 500.0, "army": [{"_raid": "ap0", "nick": "Q"}], "task": {"k": "farm", "di": 99.0}, "log": [5.0, {"d": 1.0, "m": "hi"}]}, 5.0, {"n": 3.0}], "apprCand": {"n": "Y", "t": "zz"}}
			L_GameAppr.apprIn(b_19)
			L_GameAppr.apprOut(b_19)
			J.fcall(eq_8, [J.length_((b_19.get("appr") if b_19 is Dictionary else J.g(b_19, "appr"))), 1.0])
			J.fcall(eq_8, [J.g(J.gi((b_19.get("appr") if b_19 is Dictionary else J.g(b_19, "appr")), 0.0), "t"), "careful"])
			J.fcall(eq_8, [J.g(J.gi((b_19.get("appr") if b_19 is Dictionary else J.g(b_19, "appr")), 0.0), "loy"), 100.0])
			J.fcall(eq_8, [J.g(J.gi((b_19.get("appr") if b_19 is Dictionary else J.g(b_19, "appr")), 0.0), "lvl"), 1.0])
			J.fcall(eq_8, [J.g(J.gi((b_19.get("appr") if b_19 is Dictionary else J.g(b_19, "appr")), 0.0), "task"), null])
			J.fcall(eq_8, [J.length_(J.g(J.gi((b_19.get("appr") if b_19 is Dictionary else J.g(b_19, "appr")), 0.0), "log")), 1.0])
			J.fcall(ok_8, [(not J.has_key(b_19, "apprCand"))])
			var c_34 = {"army": [], "reserve": []}
			L_GameAppr.apprIn(c_34)
			L_GameAppr.apprOut(c_34)
			J.fcall(ok_8, [(not J.has_key(c_34, "appr"))])
			J.fcall(invariants_8, [])
		J.fcall(test_8, ["The Library card, the Codex, Turkish, the save", _f332])
		var _f338 = func():
			J.fcall(school, [2.0, 40.0])
			var a_14 = J.fcall(pupil, ["careful", {"lvl": 20.0}])
			J.fcall(ok_8, [J.mc_startsWith(L_GameAppr.apprOrdWhy(a_14), "Level")])
			J.fcall(ok_8, [(not J.t(L_GameAppr.apprOrdain(0.0, "bone")))])
			if a_14 is Dictionary: a_14["lvl"] = 30.0
			else: J.sk(a_14, "lvl", 30.0)
			if a_14 is Dictionary: a_14["loy"] = 40.0
			else: J.sk(a_14, "loy", 40.0)
			J.fcall(ok_8, [J.mc_startsWith(L_GameAppr.apprOrdWhy(a_14), "Loyalty")])
			if a_14 is Dictionary: a_14["loy"] = 60.0
			else: J.sk(a_14, "loy", 60.0)
			L_GameAppr.apprGive(0.0, J.g(J.fcall(mkMinion_7, [{"lvl": 30.0}]), "uid"))
			var o0_1 = L_GameAppr.apprOdds(a_14, {"k": "farm", "di": 0.0})
			var k0 = L_GameAppr.apprPayK(a_14)
			var g_23 = J.g(L_GameData.S, "gold")
			J.fcall(ok_8, [L_GameAppr.apprOrdain(0.0, "bone")])
			J.fcall(eq_8, [J.g(L_GameData.S, "gold"), (J.n(g_23) - J.n(L_GameAppr.APPR_ORD_G))])
			J.fcall(eq_8, [(a_14.get("p") if a_14 is Dictionary else J.g(a_14, "p")), "bone"])
			J.fcall(eq_8, [L_GamePlayer.T_("apprOrdained"), 1.0])
			J.fcall(ok_8, [J.ge(L_GameAppr.apprOdds(a_14, {"k": "farm", "di": 0.0}), (J.m_min_v([L_GameSkillsMarket.RAID_MAX, (J.n(o0_1) * 1.1)]) - 1.0e-9))])
			J.fcall(eq_8, [L_GameAppr.apprPayK(a_14), (J.n(k0) * J.n(L_GameAppr.APPR_ORD_PAY))])
			J.fcall(ok_8, [(not J.t(L_GameAppr.apprOrdain(0.0, "rot"))), "once"])
			if a_14 is Dictionary: a_14["loy"] = 100.0
			else: J.sk(a_14, "loy", 100.0)
			if a_14 is Dictionary: a_14["task"] = null
			else: J.sk(a_14, "task", null)
			L_GameAppr.apprDawn()
			J.fcall(ok_8, [L_GameAppr.apprDevoted(a_14)])
			J.fcall(eq_8, [L_GamePlayer.T_("apprDevoted"), 1.0])
			if a_14 is Dictionary: a_14["loy"] = 40.0
			else: J.sk(a_14, "loy", 40.0)
			J.fcall(ok_8, [(not J.t(L_GameAppr.apprDevoted(a_14))), "not below 50"])
			if a_14 is Dictionary: a_14["loy"] = 80.0
			else: J.sk(a_14, "loy", 80.0)
			if L_GameData.S is Dictionary: L_GameData.S["run"] = {"siege": 1.0, "log": []}
			else: J.sk(L_GameData.S, "run", {"siege": 1.0, "log": []})
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
			J.fcall(ok_8, [L_GameAppr.apprGuard()])
			J.fcall(eq_8, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameAppr.APPR_DEV_HP)))])
			J.fcall(ok_8, [(not J.t(L_GameAppr.apprGuard())), "once a siege"])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
		J.fcall(test_8, ["Ordination at 30: the path, +20% pay, Bone +10% to fights; Devoted at 100 takes a siege blow once", _f338])
		var _f339 = func():
			J.fcall(school, [2.0, 40.0])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["rival"] = J.call_static("Object", "assign", [((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")) if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else {}), {"name": (L_GameRivalTrials.RIVAL_NAMES[0] if L_GameRivalTrials.RIVAL_NAMES is Array and L_GameRivalTrials.RIVAL_NAMES.size() > 0 else J.gi(L_GameRivalTrials.RIVAL_NAMES, 0.0)), "met": 1.0}])
			else: J.sk(L_GameData.S, "rival", J.call_static("Object", "assign", [((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")) if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else {}), {"name": (L_GameRivalTrials.RIVAL_NAMES[0] if L_GameRivalTrials.RIVAL_NAMES is Array and L_GameRivalTrials.RIVAL_NAMES.size() > 0 else J.gi(L_GameRivalTrials.RIVAL_NAMES, 0.0)), "met": 1.0}]))
			var a_15 = J.fcall(pupil, ["ambitious", {"lvl": 25.0, "loy": 10.0}])
			L_GameAppr.apprGive(0.0, J.g(J.fcall(mkMinion_7, [{"lvl": 30.0, "name": "Tunnel Rat", "kind": "Tunnel Rat"}]), "uid"))
			L_GameAppr.apprSet(0.0, "farm", {"di": 0.0})
			if J.t(J.fcall(L_GameRivalTrials.rivalOpen, [])):
				if a_15 is Dictionary: a_15["task"] = null
				else: J.sk(a_15, "task", null)
				var _f340 = func():
					return L_GameAppr.apprDawn()
				J.fcall(rnd_, [0.0, _f340])
				J.fcall(ok_8, [(not J.mc_includes(L_GameAppr.apprL(), a_15)), "gone"])
				J.fcall(eq_8, [L_GamePlayer.T_("apprDefected"), 1.0])
				J.fcall(ok_8, [(J.eq(J.g((L_GameData.S.get("apprFoe") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprFoe")), "n"), "Wren") if J.t((L_GameData.S.get("apprFoe") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprFoe"))) else (L_GameData.S.get("apprFoe") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprFoe"))), ("foe " + J.call_static("JSON", "stringify", [(L_GameData.S.get("apprFoe") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprFoe"))]))])
				var fd = J.g((L_GameData.S.get("apprFoe") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprFoe")), "di")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = {"di": fd, "room": 0.0, "log": [], "events": []}
				else: J.sk(L_GameData.S, "run", {"di": fd, "room": 0.0, "log": [], "events": []})
				var L__12 = []
				L_GameAppr.turncoatRoom(L__12, fd, 0.0, 5.0)
				var _t341 = (J.g((L__12[0] if L__12 is Array and L__12.size() > 0 else J.gi(L__12, 0.0)), "turncoat") if J.t((L__12[0] if L__12 is Array and L__12.size() > 0 else J.gi(L__12, 0.0))) else (L__12[0] if L__12 is Array and L__12.size() > 0 else J.gi(L__12, 0.0)))
				var _f342 = func(e_3 = null):
					return (e_3.get("name") if e_3 is Dictionary else J.g(e_3, "name"))
				J.fcall(ok_8, [(J.eq(J.g((L__12[0] if L__12 is Array and L__12.size() > 0 else J.gi(L__12, 0.0)), "name"), "Wren the Turncoat") if (_t341 is Array or _t341 is Dictionary or (_t341 and _t341 == _t341)) else _t341), ("list " + J.s(J.mc_map(L__12, _f342)))])
				J.fcall(ok_8, [(not J.t((L_GameData.S.get("apprFoe") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprFoe")))), "once"])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				pass
			var b_20 = J.fcall(pupil, ["careful", {"loy": 5.0}])
			if b_20 is Dictionary: b_20["task"] = null
			else: J.sk(b_20, "task", null)
			var n_13 = J.length_(L_GameAppr.apprL())
			var _f343 = func():
				return L_GameAppr.apprDefect(b_20)
			J.fcall(rnd_, [0.0, _f343])
			J.fcall(eq_8, [J.length_(L_GameAppr.apprL()), n_13, "only the Ambitious"])
		J.fcall(test_8, ["Betrayal: an Ambitious apprentice under 20 loyalty goes over to the rival and waits in the first room of their gate", _f339])
		var _f344 = func():
			J.fcall(school, [2.0, 40.0])
			var a_16 = J.fcall(pupil, ["cruel", {"lvl": 30.0, "loy": 80.0}])
			var i_13 = 0.0
			var _first345 = true
			while true:
				if not _first345:
					i_13 = J.n(i_13) + 1.0
					pass
				_first345 = false
				if not ((J.lt(i_13, 4.0) and J.lt(J.length_((a_16.get("army") if a_16 is Dictionary else J.g(a_16, "army"))), L_GameAppr.apprArmyMax(a_16)))):
					break
				L_GameAppr.apprGive(0.0, J.g(J.fcall(mkMinion_7, [{"lvl": 30.0}]), "uid"))
				pass
			J.fcall(ok_8, [L_GameAppr.apprOrdain(0.0, "rot")])
			J.fcall(ok_8, [(not J.t(L_GameAppr.heirOpen())), "only after Keep writing"])
			if L_GameData.S is Dictionary: L_GameData.S["ending"] = {"k": "kept", "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "cycle": 0.0}
			else: J.sk(L_GameData.S, "ending", {"k": "kept", "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "cycle": 0.0})
			J.fcall(ok_8, [L_GameAppr.heirOpen()])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			var _h_17 = J.fcall(renderAll_8, ["ngp heir"])
			J.fcall(ok_8, [L_GameAppr.apprHeirPick(0.0)])
			J.fcall(eq_8, [(L_GameData.S.get("heirPick") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heirPick")), 0.0])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			var d0_3 = L_GameFaithStory.xb("dmgp")
			var x0_3 = L_GameFaithStory.xb("xpp")
			J.fcall(ok_8, [L_GamePlayer.startNGP()])
			J.fcall(eq_8, [J.g((L_GameData.S.get("heir") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heir")), "n"), "Wren"])
			J.fcall(eq_8, [J.g((L_GameData.S.get("heir") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heir")), "t"), "cruel"])
			J.fcall(ok_8, [(L_GameData.S.get("mentor") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mentor"))])
			J.fcall(eq_8, [L_GameFaithStory.xb("dmgp"), J.add(d0_3, J.g((L_GameAppr.APPR_HEIR.get("cruel") if L_GameAppr.APPR_HEIR is Dictionary else J.g(L_GameAppr.APPR_HEIR, "cruel")), "v"))])
			J.fcall(eq_8, [L_GameFaithStory.xb("xpp"), J.add(x0_3, L_GameAppr.APPR_MENTOR_XP)])
			J.fcall(eq_8, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), J.m_min_v([L_GameAppr.APPR_HEIR_N, 3.0])])
			var _f346 = func(m_20 = null):
				return J.eq((m_20.get("lvl") if m_20 is Dictionary else J.g(m_20, "lvl")), 1.0)
			J.fcall(ok_8, [J.mc_every((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f346)])
			J.fcall(eq_8, [L_GamePlayer.T_("bookChanged"), 1.0])
			J.fcall(ok_8, [(not J.has_key(L_GameData.S, "heirPick"))])
			J.fcall(eq_8, [J.length_(L_GameAppr.apprL()), 0.0])
			J.fcall(invariants_8, [])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			J.fcall(ok_8, [L_GamePlayer.startNGP()])
			J.fcall(eq_8, [J.g((L_GameData.S.get("heir") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heir")), "n"), "Wren", "the heir stays"])
			J.fcall(ok_8, [(L_GameData.S.get("mentor") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mentor"))])
			var j_4 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			var g_24 = L_GamePlayer.normalizeSave(j_4)
			J.fcall(eq_8, [J.fcall(canon_4, [(g_24.get("heir") if g_24 is Dictionary else J.g(g_24, "heir"))]), J.fcall(canon_4, [(L_GameData.S.get("heir") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heir"))])])
			J.fcall(eq_8, [J.fcall(canon_4, [(g_24.get("mentor") if g_24 is Dictionary else J.g(g_24, "mentor"))]), J.fcall(canon_4, [(L_GameData.S.get("mentor") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mentor"))])])
			var b_21 = {"heir": {"n": "Q", "t": "nope"}, "mentor": 5.0, "apprFoe": {"n": "Z", "di": 99.0}, "heirPick": "x"}
			L_GameAppr.heirFix(b_21)
			var _t347 = ((not J.has_key(b_21, "mentor")) if J.t((not J.has_key(b_21, "heir"))) else (not J.has_key(b_21, "heir")))
			J.fcall(ok_8, [((not J.has_key(b_21, "heirPick")) if J.t(((not J.has_key(b_21, "apprFoe")) if (_t347 is Array or _t347 is Dictionary or (_t347 and _t347 == _t347)) else _t347)) else ((not J.has_key(b_21, "apprFoe")) if (_t347 is Array or _t347 is Dictionary or (_t347 and _t347 == _t347)) else _t347))])
			for x_17 in J.iter(["Ordained", "The Book Changes Hands", "Betrayed", "Devoted", "Wren the Turncoat", "Careful heir", J.g((L_GameAppr.APPR_PATH.get("blood") if L_GameAppr.APPR_PATH is Dictionary else J.g(L_GameAppr.APPR_PATH, "blood")), "d"), "Wren is ordained on the path of Bone.", "The Ledger changes hands. Wren writes now; the old keeper stays on as the Mentor."]):
				J.fcall(ok_8, [(not J.eq(J.fcall(tr_3, [x_17]), x_17)), ("Turkish: " + J.s(x_17))])
				pass
		J.fcall(test_8, ["Succession: after Keep writing, New Game+ passes the Ledger to an ordained apprentice; the heir's perk, the Mentor, three of their dead", _f344])
		var _living = func():
			# R112: the 3D town and valley are told what the save says, and reading it changes nothing
			L_GameData.S = L_GamePlayer.normalizeSave(JSON.parse_string(FileAccess.get_file_as_string("res://tests/fixtures/saves/day101.json")))
			var S: Dictionary = L_GameData.S
			L_GamePhasesTown.sg()["dmg"] = "forge"
			S["unpaid"] = {"library": 1.0}
			L_GameGateRules.dayMod()   # the day's curse, drawn from the day by whoever asks first
			var before = J.fcall(canon_4, [S])
			L_UiIcons.ui["tab"] = "town"
			var w: Dictionary = L_Inside.world()
			var at := {}
			for pl in w.places:
				at[str(pl.k)] = pl
			J.fcall(ok_8, [at.forge.dmg and not at.library.dmg, "the burnt forge"])
			J.fcall(ok_8, [at.library.unpaid and not at.forge.unpaid, "the unpaid library"])
			J.fcall(eq_8, [int(w.life.land.siege["in"]), 0, "the siege comes tonight"])
			J.fcall(eq_8, [w.life.folk.reserve.size(), mini(L_Living.RESERVE_SEEN, S.reserve.size())])
			J.fcall(eq_8, [w.life.land.graves, mini(40, S.memorial.size())])
			L_UiIcons.ui["tab"] = "vmap"
			var v: Dictionary = L_Inside.world()
			J.fcall(eq_8, [v.life.siege.road, L_GameSiege2.siegeRoad(), "they march by the road you were told of"])
			J.fcall(eq_8, [v.life.squads.size(), J.length_(L_GameRoads.mapSquads())])
			J.fcall(ok_8, [J.eq(J.fcall(canon_4, [S]), before), "looking changes nothing"])
			for k in L_Living.JOBS.values():
				J.fcall(ok_8, [not J.eq(J.fcall(tr_3, [k]), k), "Turkish: " + str(k)])
		J.fcall(test_8, ["The living town: damage, unpaid upkeep, the siege, the reserve and the graves reach the 3D scenes, and the save is untouched", _living])
	J.fcall(_f310, [])

static var _RE0 = J.re("Now: ", "")
static var _RE1 = J.re("Forge and the Ossuary cost one step less", "")
static var _RE2 = J.re("data-a=\"build\" data-k=\"crypt\"", "")
static var _RE3 = J.re("Flesh Pit", "")
static var _RE4 = J.re("Ossuary raised to level 1", "")
static var _RE5 = J.re("class=\"vb built\" data-a=\"bsel\" data-k=\"forge\" aria-pressed=\"false\"", "")
static var _RE6 = J.re("data-k=\"crypt\" aria-pressed=\"true\"", "")
static var _RE7 = J.re("vb-svg ruin", "")
static var _RE8 = J.re("data-a=\"build\" data-k=\"altar\"", "")
static var _RE9 = J.re("data-k=\"forge\" aria-pressed=\"false\">[\\s\\S]*?Can build", "")
static var _RE10 = J.re("class=\"vb[^\"]*\" data-a=\"bsel\" data-k=\"\\w+\" aria-pressed=\"true\"", "")
static var _RE11 = J.re("grow with your level and your deepest open gate", "")
static var _RE12 = J.re("pouch is full", "")
static var _RE13 = J.re("Bounty board", "")
static var _RE14 = J.re("data-a=\"claimb\" data-k=\"0\"", "")
static var _RE15 = J.re("data-k=\"1\"[^>]*>Claim", "")
static var _RE16 = J.re("Bounty claimed: 50 gold", "")
static var _RE17 = J.re("Claimed\\.", "")
static var _RE18 = J.re("data-k=\"yard\"", "")
static var _RE19 = J.re("data-k=\"library\"", "")
static var _RE20 = J.re("Charnel Yard", "")
static var _RE21 = J.re("data-k=\"temple\"", "")
static var _RE22 = J.re("data-a=\"spec\"", "")
static var _RE23 = J.re("data-a=\"yardsell\"", "")
static var _RE24 = J.re("data-a=\"embkeep\"", "")
static var _RE25 = J.re("full", "")
static var _RE26 = J.re("Embalmery takes in", "")
static var _RE27 = J.re("data-a=\"callomen\"", "")
static var _RE28 = J.re("The town is afraid now", "")
static var _RE29 = J.re("Daily quest", "")
static var _RE30 = J.re("The Board", "")
static var _RE31 = J.re("data-a=\"ord\"", "")
static var _RE32 = J.re("Order fulfilled \\(Hunt\\)", "")
static var _RE33 = J.re("Upkeep paid", "")
static var _RE34 = J.re("Upkeep: \\d+ gold a day", "")
static var _RE35 = J.re("adds \\d+ gold a day in upkeep", "")
static var _RE36 = J.re("data-a=\"tithe\"", "")
static var _RE37 = J.re("dread-card", "")
static var _RE38 = J.re("id=\"h-quest\">The Board", "")
static var _RE39 = J.re("id=\"h-bty\"", "")
static var _RE40 = J.re("data-a=\"bfilter\" data-k=\"week\"", "")
static var _RE41 = J.re("data-a=\"bfilter\" data-k=\"open\"[^>]*aria-selected=\"true\"", "")
static var _RE42 = J.re("The Ledger<\\/span> Clear", "")
static var _RE43 = J.re("Commissions &middot; this week", "")
static var _RE44 = J.re("bd-red", "")
static var _RE45 = J.re("The Inquisition posts a contract", "")
static var _RE46 = J.re("begins", "")
static var _RE47 = J.re("A quiet dawn", "")
static var _RE48 = J.re("Day 31: 3 reports", "")
static var _RE49 = J.re("Robbers came", "")
static var _RE50 = J.re("id=\"h-dawn\"", "")
static var _RE51 = J.re("What happened", "")
static var _RE52 = J.re("What\\'s due|What&#39;s due", "")
static var _RE53 = J.re("class=\"week-strip\"", "")
static var _RE54 = J.re("next: ", "")
static var _RE55 = J.re("four slots", "")
static var _RE56 = J.re("keeps 1 construct", "")
static var _RE57 = J.re("keeps 3", "")
