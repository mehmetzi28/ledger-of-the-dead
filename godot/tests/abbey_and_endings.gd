# Translated from src/groups/abbey-and-endings.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_AbbeyAndEndings
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var _fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var _f3 = func():
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", J.call_static("Object", "assign", [(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr")) else {}), {"5": 1.0}]))
			var _o4 = L_GameAbbey.abbeyState()
			var _t5 = 1.0
			if _o4 is Dictionary: _o4["open"] = _t5
			else: J.sk(_o4, "open", _t5)
		var openAbbey = _f3
		var _f6 = func(list = null):
			J.fcall(setLvl, [36.0])
			J.fcall(openAbbey, [])
			var r = J.fcall(arena, [(list if (list is Array or list is Dictionary or (list and list == list)) else [J.fcall(foe, [])]), L_GameData.ABBEY])
			return r
		var inAbbey = _f6
		var _f7 = func():
			J.fcall(fresh, [40.0])
			J.fcall(ok, [(not J.t(L_GameAbbey.abbeyOpen()))])
			J.fcall(ok, [L_GameAbbey.gateLocked(L_GameData.ABBEY)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(ok, [(not J.mc_test(_RE0, J.fcall(renderAll, ["fresh gates"]))), "no seventh card yet"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startRun(L_GameData.ABBEY)
			J.fcall(ok, [((not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) if J.t((not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))))) else (not J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di"), L_GameData.ABBEY))), "cannot enter while sealed"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			L_GameAbbey.abbeyCheck()
			J.fcall(ok, [(not J.t(L_GameAbbey.abbeyOpen())), "the Throne alone is not a key"])
			var h = J.fcall(renderAll, ["sealed door"])
			var _t8 = J.mc_test(_RE0, h)
			var _t9 = (J.mc_test(_RE1, h) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
			J.fcall(ok, [_t9])
			J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", L_GameAbbey.ABBEY_TOWER)
			if L_GameData.S is Dictionary: L_GameData.S["pages"] = L_GameAbbey.ABBEY_PAGES
			else: J.sk(L_GameData.S, "pages", L_GameAbbey.ABBEY_PAGES)
			L_GameAbbey.abbeyCheck()
			J.fcall(ok, [L_GameAbbey.abbeyOpen(), "the deep route"])
			J.fcall(eq, [J.g(J.g((L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey")), "keys"), "deep"), 1.0])
			J.fcall(eq, [L_GamePlayer.T_("abbeyOpened"), 1.0])
			J.fcall(ok, [(not J.mc_test(_RE1, J.fcall(renderAll, ["open"])))])
			J.fcall(fresh, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			var _f11 = func(_B = null, i = null):
				return L_GamePlayer.tally(("secret_" + J.s(i)))
			J.mc_forEach(L_GameData.SECRET, _f11)
			L_GameAbbey.abbeyCheck()
			J.fcall(ok, [L_GameAbbey.abbeyOpen(), "the secret route"])
			J.fcall(eq, [J.g(J.g((L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey")), "keys"), "secret"), 1.0])
			J.fcall(eq, [J.g(J.g((L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey")), "keys"), "deep"), 0.0])
			var g = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.del(g, "abbey")
			J.fcall(eq, [J.call_static("JSON", "stringify", [L_GameAbbey.abbeyFix(J.g(L_GamePlayer.normalizeSave(g), "abbey"))]), J.call_static("JSON", "stringify", [{"keys": {"deep": 0.0, "secret": 0.0}, "open": 0.0}]), "old save: sealed"])
			J.fcall(eq, [J.call_static("JSON", "stringify", [L_GameAbbey.abbeyFix({"keys": {"deep": "x"}, "open": true})]), J.call_static("JSON", "stringify", [{"keys": {"deep": 1.0, "secret": 0.0}, "open": 1.0}])])
		J.fcall(test, ["Abbey door: sealed on a fresh save and hidden until the Throne falls; each key opens it; an old save loads sealed", _f7])
		var _f12 = func():
			J.fcall(fresh, [60.0])
			J.fcall(openAbbey, [])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0, "6": 1.0})
			var d = 0.0
			var _first13 = true
			while true:
				if not _first13:
					d = J.n(d) + 1.0
					pass
				_first13 = false
				if not (J.lt(d, 40.0)):
					break
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d
				else: J.sk(L_GameData.S, "day", d)
				J.fcall(ok, [(not J.t(L_GameGateRules.gateMod(L_GameData.ABBEY))), "no curse"])
				pass
			J.fcall(ok, [(not J.mc_includes(L_GameSkillsMarket.raidGates(), L_GameData.ABBEY))])
			J.fcall(ok, [(not J.mc_includes(L_GameRivalTrials.rivalGates(), L_GameData.ABBEY))])
			J.fcall(eq, [L_GamePhasesTown.topGate(), 5.0])
			var i_1 = 0.0
			var _first14 = true
			while true:
				if not _first14:
					i_1 = J.n(i_1) + 1.0
					pass
				_first14 = false
				if not (J.lt(i_1, 20.0)):
					break
				var p = (L_GameRivalTrials.trialPlan() if J.t(J.fv(L_GameRivalTrials.trialPlan)) else J.fv(L_GameRivalTrials.trialPlan))
				if (p is Array or p is Dictionary or (p and p == p)):
					J.fcall(ok, [J.lt((p.get("di") if p is Dictionary else J.g(p, "di")), L_GameData.GATE_N), "trial gate"])
					pass
				pass
			J.fcall(ok, [(not J.t(J.gi(L_GameData.SECRET, L_GameData.ABBEY))), "no secret master"])
			J.fcall(eq, [J.fcall(L_GameData.secretRoll, [L_GameData.ABBEY]), false])
		J.fcall(test, ["Abbey: never cursed, raided, a Rift gate, a Trial gate, a rival gate or a shop tier; topGate stops at the Throne", _f12])
		var _f15 = func():
			J.fcall(fresh, [36.0])
			var r_1 = J.fcall(inAbbey, [])
			J.fcall(eq, [(r_1.get("rooms") if r_1 is Dictionary else J.g(r_1, "rooms")), L_GameAbbey.ABBEY_ROOMS])
			if r_1 is Dictionary: r_1["room"] = (J.n((r_1.get("rooms") if r_1 is Dictionary else J.g(r_1, "rooms"))) - 3.0)
			else: J.sk(r_1, "room", (J.n((r_1.get("rooms") if r_1 is Dictionary else J.g(r_1, "rooms"))) - 3.0))
			J.fcall(eq, [J.mc_join(L_GameGateRules.rollDoors(r_1)), "script"])
			L_GameGateRules.quietRoom("script")
			J.fcall(eq, [(r_1.get("quiet") if r_1 is Dictionary else J.g(r_1, "quiet")), "script"])
			J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
			J.fcall(ok, [((J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "abbey4") != null) if J.t((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story"))) else (L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story"))), "the Scriptorium passage"])
			J.fcall(eq, [J.gi(L_GameKits.KIT_OF, "Ink Wraith"), "unwritten"])
			J.fcall(eq, [J.gi(L_GameKits.KIT_OF, "Chained Lector"), "recite"])
			var _t16 = (not J.mc_includes(L_GameKits.KIT_IDS, "unwritten"))
			J.fcall(ok, [((not J.mc_includes(L_GameKits.KIT_IDS, "recite")) if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else _t16), "abbey-only kits"])
		J.fcall(test, ["Abbey run: five rooms with the Scriptorium before the boss; its foes carry Unwritten and Recitation", _f15])
		var _f17 = func():
			J.fcall(fresh, [36.0])
			var w = J.fcall(foe, [{"hp": 100000.0, "atk": 1.0}])
			if w is Dictionary: w["base"] = "Ink Wraith"
			else: J.sk(w, "base", "Ink Wraith")
			J.fcall(inAbbey, [[w]])
			var m = J.fcall(mkMinion, [{"lvl": 30.0, "role": "striker"}])
			J.fcall(ok, [L_GameKits.hasKit(w, "unwritten"), "carries the kit"])
			var h_1 = (w.get("hp") if w is Dictionary else J.g(w, "hp"))
			L_GameRuns.HITTER = m
			L_GameRuns.hurtFoe(w, 500.0)
			L_GameRuns.HITTER = null
			J.fcall(eq, [(w.get("hp") if w is Dictionary else J.g(w, "hp")), h_1, "passes through"])
			L_GameRuns.HITTER = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			L_GameRuns.hurtFoe(w, 500.0)
			L_GameRuns.HITTER = null
			J.fcall(ok, [J.lt((w.get("hp") if w is Dictionary else J.g(w, "hp")), h_1), "the hero lands"])
			h_1 = (w.get("hp") if w is Dictionary else J.g(w, "hp"))
			L_GameRuns.SKILLHIT = 1.0
			L_GameRuns.hurtFoe(w, 10.0)
			L_GameRuns.SKILLHIT = null
			J.fcall(ok, [L_GameAbbey.inked(w)])
			h_1 = (w.get("hp") if w is Dictionary else J.g(w, "hp"))
			L_GameRuns.HITTER = m
			L_GameRuns.hurtFoe(w, 500.0)
			L_GameRuns.HITTER = null
			J.fcall(ok, [J.lt((w.get("hp") if w is Dictionary else J.g(w, "hp")), h_1), "inked: the army reaches it"])
			J.fcall(eq, [L_GameAbbey.abbeyTarget(m, w), w, "inked foes are fair targets"])
		J.fcall(test, ["Unwritten: a minion's blow passes through until a skill or Siphon inks it; your Strike still lands", _f17])
		var _f18 = func():
			J.fcall(fresh, [36.0])
			var L_ = J.fcall(foe, [{"hp": 10000.0, "atk": 100.0}])
			if L_ is Dictionary: L_["base"] = "Chained Lector"
			else: J.sk(L_, "base", "Chained Lector")
			J.fcall(inAbbey, [[L_]])
			var m_1 = J.fcall(mkMinion, [{"lvl": 30.0, "role": "striker", "traits": ["vicious"]}])
			if m_1 is Dictionary: m_1["atk"] = 1000000.0
			else: J.sk(m_1, "atk", 1000000.0)
			J.fcall(ok, [J.eq(L_GameAbbey.readable(), m_1)])
			J.fcall(ok, [L_GameAbbey.abbeyKitAct(L_, {"k": "read", "t": L_GameRuns.fxKey(m_1)})])
			J.fcall(eq, [(m_1.get("read") if m_1 is Dictionary else J.g(m_1, "read")), "vicious"])
			J.fcall(ok, [(not J.t(L_GameSkillsMarket.hasTrait(m_1, "vicious"))), "muted"])
			var weak: float = m_1.atk
			J.fcall(eq, [(L_.get("atk") if L_ is Dictionary else J.g(L_, "atk")), J.m_round((100.0 * J.n(L_GameAbbey.LECTOR_ATK))), "reads harder"])
			var _t19 = L_GameAbbey.abbeyKitAct(L_, {"k": "read"})
			J.fcall(ok, [(J.eq((L_.get("atk") if L_ is Dictionary else J.g(L_, "atk")), J.m_round((100.0 * J.n(L_GameAbbey.LECTOR_ATK)))) if (_t19 is Array or _t19 is Dictionary or (_t19 and _t19 == _t19)) else _t19), "once"])
			if L_ is Dictionary: L_["hp"] = 0.0
			else: J.sk(L_, "hp", 0.0)
			L_GameAbbey.abbeyKitDeath(L_)
			J.fcall(ok, [L_GameSkillsMarket.hasTrait(m_1, "vicious"), "remembered"])
			J.fcall(eq, [J.m_round(m_1.atk / weak * 10.0), 12.0, "the trait's 20% goes with it and comes back"])
			m_1["hp"] = 0.0
			m_1["maxHp"] = 1.0
			L_GamePlayer.syncMinion(m_1)
			J.fcall(eq, [m_1.hp, 0.0, "nobody gets up because their health grew"])
			J.fcall(ok, [((m_1.get("read") if m_1 is Dictionary else J.g(m_1, "read")) == null)])
			var _t20 = L_GameGateRules.planTxt(L_, {"k": "read"})
			var _t21 = J.g((_t20 if (_t20 is Array or _t20 is Dictionary or (_t20 and _t20 == _t20)) else {}), "txt")
			J.fcall(ok, [J.mc_test(_RE4, J.s((_t21 if (_t21 is Array or _t21 is Dictionary or (_t21 and _t21 == _t21)) else "Read aloud")))])
		J.fcall(test, ["Recitation: the Lector reads your strongest minion's best trait aloud; killing it gives the trait back", _f18])
		var _f22 = func():
			J.fcall(fresh, [36.0])
			var r_2 = J.fcall(inAbbey, [])
			if r_2 is Dictionary: r_2["room"] = (J.n((r_2.get("rooms") if r_2 is Dictionary else J.g(r_2, "rooms"))) - 3.0)
			else: J.sk(r_2, "room", (J.n((r_2.get("rooms") if r_2 is Dictionary else J.g(r_2, "rooms"))) - 3.0))
			L_GameGateRules.quietRoom("script")
			var a = J.fcall(mkMinion, [{"lvl": 30.0, "role": "striker", "traits": ["vicious"], "nick": "Ash"}])
			var b = J.fcall(mkMinion, [{"lvl": 30.0, "role": "vanguard", "nick": "Bram"}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var h_2 = J.fcall(renderAll, ["scriptorium"])
			var _t23 = J.mc_test(_RE5, h_2)
			J.fcall(ok, [(J.mc_test(_RE6, h_2) if (_t23 is Array or _t23 is Dictionary or (_t23 and _t23 == _t23)) else _t23)])
			J.mcall(L_UiInput.ACTIONS, "cross", [J.s((a.get("uid") if a is Dictionary else J.g(a, "uid")))])
			J.fcall(ok, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a), "first press only asks"])
			J.fcall(ok, [J.mc_test(_RE7, J.fcall(renderAll, ["confirm"]))])
			J.mcall(L_UiInput.ACTIONS, "cross", [J.s((a.get("uid") if a is Dictionary else J.g(a, "uid")))])
			J.fcall(ok, [(not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a)), "gone"])
			var _f24 = func(e = null):
				return ((e.get("uw") if e is Dictionary else J.g(e, "uw")) if J.t(J.eq((e.get("nick") if e is Dictionary else J.g(e, "nick")), "Ash")) else J.eq((e.get("nick") if e is Dictionary else J.g(e, "nick")), "Ash"))
			J.fcall(ok, [J.mc_some(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), _f24), "Unwritten in the Memorial (R45)"])
			J.fcall(eq, [J.g((r_2.get("crossed") if r_2 is Dictionary else J.g(r_2, "crossed")), "nick"), "Ash"])
			J.fcall(eq, [(r_2.get("lbless") if r_2 is Dictionary else J.g(r_2, "lbless")), "vicious"])
			J.fcall(eq, [L_GamePlayer.T_("scriptor"), 1.0])
			J.fcall(ok, [(not J.t(L_GameAbbey.scriptCross((b.get("uid") if b is Dictionary else J.g(b, "uid"))))), "one name a run"])
			J.fcall(ok, [J.mc_test(_RE8, J.fcall(renderAll, ["after"]))])
			J.fcall(eq, [L_GameAbbey.echoCap(), (J.n(L_GameAbbey.HUNGER_ECHOES) - 1.0)])
			J.fcall(ok, [(not J.t(L_GameSkillsMarket.hasTrait(b, "vicious"))), "not before the boss room"])
			if r_2 is Dictionary: r_2["room"] = (J.n((r_2.get("rooms") if r_2 is Dictionary else J.g(r_2, "rooms"))) - 1.0)
			else: J.sk(r_2, "room", (J.n((r_2.get("rooms") if r_2 is Dictionary else J.g(r_2, "rooms"))) - 1.0))
			J.fcall(ok, [L_GameSkillsMarket.hasTrait(b, "vicious"), "the Ledger blessing"])
		J.fcall(test, ["Scriptorium: cross out a name for good; the Hunger calls one echo fewer and the trait blesses the boss room", _f22])
		var _f25 = func():
			J.fcall(fresh, [36.0])
			var t = J.fcall(foe, [{"hp": 1000000.0, "atk": 1.0}])
			J.fcall(inAbbey, [[t]])
			J.fcall(wear, ["u6"])
			J.fcall(ok, [L_GameData.hasFlag("ledgerchain")])
			J.fcall(eq, [L_GameAbbey.chainK(), 0.0])
			var _f26 = func(_x = null, i_2 = null):
				return {"nick": ("N" + J.s(i_2)), "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 1.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0, "hs": 1.0}
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.call_static("Array", "from", [{"length": 30.0}, _f26])
			else: J.sk(L_GameData.S, "memorial", J.call_static("Array", "from", [{"length": 30.0}, _f26]))
			J.fcall(eq, [L_GameAbbey.chainK(), L_GameAbbey.CHAIN_MAX])
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.mc_slice((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0, 5.0)
			else: J.sk(L_GameData.S, "memorial", J.mc_slice((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0, 5.0))
			J.fcall(eq, [J.m_round((J.n(L_GameAbbey.chainK()) * 100.0)), 5.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			var h_3 = (t.get("hp") if t is Dictionary else J.g(t, "hp"))
			L_GameAbbey.chainSpear()
			J.fcall(ok, [J.lt((t.get("hp") if t is Dictionary else J.g(t, "hp")), h_3), "the spear lands"])
			var h2 = (t.get("hp") if t is Dictionary else J.g(t, "hp"))
			L_GameAbbey.chainSpear()
			J.fcall(eq, [(t.get("hp") if t is Dictionary else J.g(t, "hp")), h2, "once a room"])
		J.fcall(test, ["Ledger-Chain: +1% to every minion stat per headstone (up to 20%) and a Bone Spear when a minion is downed, once a room", _f25])
		var _f27 = func():
			J.fcall(fresh, [36.0])
			var t_1 = J.fcall(foe, [{"hp": 1000000.0, "atk": 1.0}])
			J.fcall(inAbbey, [[t_1]])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.mc_forEach(["6-wa", "6-aa", "6-ta"], wear)
			J.fcall(ok, [J.gt(L_GameGateRules.setB("margin"), 0.0), "three pieces of the Regalia"])
			var r_3 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			var i_3 = 0.0
			var _first28 = true
			while true:
				if not _first28:
					i_3 = J.n(i_3) + 1.0
					pass
				_first28 = false
				if not (J.lt(i_3, 3.0)):
					break
				L_GameAbbey.marginSkill(r_3, t_1, false)
				pass
			J.fcall(eq, [(r_3.get("notes") if r_3 is Dictionary else J.g(r_3, "notes")), 3.0])
			J.fcall(ok, [L_GameAbbey.marginReady()])
			L_GameAbbey.marginSkill(r_3, t_1, true)
			J.fcall(eq, [(r_3.get("notes") if r_3 is Dictionary else J.g(r_3, "notes")), 0.0])
			J.fcall(eq, [L_GameAbbey.MARGIN, L_GameAbbey.weakOf(t_1)])
			L_GameAbbey.MARGIN = null
		J.fcall(test, ["Marginalia: three skills write three notes; the next is free and lands as the target's weakest damage type", _f27])
		var _f29 = func():
			J.fcall(fresh, [40.0])
			J.fcall(openAbbey, [])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0})
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "The Hunger", 1.0)
			var c = L_UiCodex.codexSection("gates")
			var _t30 = J.mc_includes(c, "Vane Abbey")
			J.fcall(ok, [(J.mc_includes(c, "Opens by either of its keys") if (_t30 is Array or _t30 is Dictionary or (_t30 and _t30 == _t30)) else _t30)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok, [J.mc_test(_RE0, J.call_static("JSON", "stringify", [L_UiPanels.nextObjective()])), "the objective points down"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _f31 = func(s = null):
				return J.fcall(ok, [(not J.eq(L_UiView.trText(s), s)), J.mc_slice(s, 0.0, 40.0)])
			J.mc_forEach(["The Scriptorium", "Unwritten", "Recitation", L_GameAbbey.MARGIN_TXT, J.g((L_GameGateRules.DOORS.get("script") if L_GameGateRules.DOORS is Dictionary else J.g(L_GameGateRules.DOORS, "script")), "desc"), J.g((L_GameKits.KITS.get("unwritten") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "unwritten")), "rule"), J.g((L_GameKits.KITS.get("recite") if L_GameKits.KITS is Dictionary else J.g(L_GameKits.KITS, "recite")), "rule"), J.g(J.gi(L_GameData.DUNGEONS, L_GameData.ABBEY), "blurb")], _f31)
			var _f32 = func(s_1 = null):
				return J.eq((s_1.get("act") if s_1 is Dictionary else J.g(s_1, "act")), 6.0)
			var _f33 = func(s_2 = null):
				J.fcall(ok, [(not J.eq(L_UiView.trText((s_2.get("t") if s_2 is Dictionary else J.g(s_2, "t"))), (s_2.get("t") if s_2 is Dictionary else J.g(s_2, "t")))), (s_2.get("t") if s_2 is Dictionary else J.g(s_2, "t"))])
				J.fcall(ok, [(not J.eq(L_UiView.trText((s_2.get("m") if s_2 is Dictionary else J.g(s_2, "m"))), (s_2.get("m") if s_2 is Dictionary else J.g(s_2, "m")))), (s_2.get("id") if s_2 is Dictionary else J.g(s_2, "id"))])
			J.mc_forEach(J.mc_filter(L_GameFaithStory.STORY, _f32), _f33)
			var _f34 = func(p_1 = null):
				return (p_1.get("abbey") if p_1 is Dictionary else J.g(p_1, "abbey"))
			var _f35 = func(p_2 = null):
				J.fcall(ok, [(not J.eq(L_UiView.trText((p_2.get("t") if p_2 is Dictionary else J.g(p_2, "t"))), (p_2.get("t") if p_2 is Dictionary else J.g(p_2, "t"))))])
				J.fcall(ok, [(not J.eq(L_UiView.trText((p_2.get("m") if p_2 is Dictionary else J.g(p_2, "m"))), (p_2.get("m") if p_2 is Dictionary else J.g(p_2, "m")))), (p_2.get("t") if p_2 is Dictionary else J.g(p_2, "t"))])
			J.mc_forEach(J.mc_filter(L_GameFaithStory.LORE_PAGES, _f34), _f35)
			J.fcall(ok, [(not J.eq(L_UiView.trText((L_GameFaithStory.ACTS[6] if L_GameFaithStory.ACTS is Array and L_GameFaithStory.ACTS.size() > 6 else J.gi(L_GameFaithStory.ACTS, 6.0))), (L_GameFaithStory.ACTS[6] if L_GameFaithStory.ACTS is Array and L_GameFaithStory.ACTS.size() > 6 else J.gi(L_GameFaithStory.ACTS, 6.0))))])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test, ["Abbey: the Codex, the objective and Turkish cover the seventh gate", _f29])
	J.fcall(_f1, [])
	var _f36 = func():
		var _d37 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d37.get("test") if _d37 is Dictionary else J.g(_d37, "test"))
		var ok_1 = (_d37.get("ok") if _d37 is Dictionary else J.g(_d37, "ok"))
		var eq_1 = (_d37.get("eq") if _d37 is Dictionary else J.g(_d37, "eq"))
		var _fix_1 = (_d37.get("fix") if _d37 is Dictionary else J.g(_d37, "fix"))
		var fresh_1 = (_d37.get("fresh") if _d37 is Dictionary else J.g(_d37, "fresh"))
		var setLvl_1 = (_d37.get("setLvl") if _d37 is Dictionary else J.g(_d37, "setLvl"))
		var _foe_1 = (_d37.get("foe") if _d37 is Dictionary else J.g(_d37, "foe"))
		var arena_1 = (_d37.get("arena") if _d37 is Dictionary else J.g(_d37, "arena"))
		var mkMinion_1 = (_d37.get("mkMinion") if _d37 is Dictionary else J.g(_d37, "mkMinion"))
		var _renderAll_1 = (_d37.get("renderAll") if _d37 is Dictionary else J.g(_d37, "renderAll"))
		var _f38 = func():
			J.fcall(fresh_1, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"5": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"5": 1.0}})
			var _o39 = L_GameAbbey.abbeyState()
			var _t40 = 1.0
			if _o39 is Dictionary: _o39["open"] = _t40
			else: J.sk(_o39, "open", _t40)
			J.fcall(setLvl_1, [40.0])
			var b_1 = L_GameRuns.makeEnemy(L_GameData.ABBEY, J.add(J.g(J.gi(L_GameData.RK, L_GameData.ABBEY), "lv"), 3.0), true)
			if b_1 is Dictionary: b_1["maxHp"] = 1000000.0
			else: J.sk(b_1, "maxHp", 1000000.0)
			if b_1 is Dictionary: b_1["hp"] = 1000000.0
			else: J.sk(b_1, "hp", 1000000.0)
			J.fcall(arena_1, [[b_1], L_GameData.ABBEY])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			return b_1
		var hunger = _f38
		var _f41 = func():
			var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.sk((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "constitution", 3000.0)
			if P_ is Dictionary: P_["hp"] = L_GamePlayer.pMax()
			else: J.sk(P_, "hp", L_GamePlayer.pMax())
			return P_
		var big = _f41
		var _f42 = func(nick_ = null, o = null):
			return J.call_static("Object", "assign", [{"nick": nick_, "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 30.0, "st": 0.0, "tr": [], "role": "striker", "day": 7.0}, (o if (o is Array or o is Dictionary or (o and o == o)) else {})])
		var mem = _f42
		var _f43 = func():
			var b_2 = J.fcall(hunger, [])
			J.fcall(big, [])
			J.fcall(ok_1, [(b_2.get("hunger") if b_2 is Dictionary else J.g(b_2, "hunger"))])
			J.fcall(eq_1, [(b_2.get("ph") if b_2 is Dictionary else J.g(b_2, "ph")), 1.0])
			J.fcall(eq_1, [(b_2.get("twist") if b_2 is Dictionary else J.g(b_2, "twist")), "blank"])
			J.fcall(eq_1, [J.call_static("JSON", "stringify", [(b_2.get("kit") if b_2 is Dictionary else J.g(b_2, "kit"))]), J.call_static("JSON", "stringify", [J.g((L_GameAbbey.HUNGER_PH[1] if L_GameAbbey.HUNGER_PH is Array and L_GameAbbey.HUNGER_PH.size() > 1 else J.gi(L_GameAbbey.HUNGER_PH, 1.0)), "kit")])])
			J.fcall(eq_1, [L_GameData.foeRes(b_2, "shad"), 1.0, "immune to shadow"])
			if b_2 is Dictionary: b_2["hp"] = (J.n((b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp"))) * 0.8)
			else: J.sk(b_2, "hp", (J.n((b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp"))) * 0.8))
			var x_1 = (b_2.get("hp") if b_2 is Dictionary else J.g(b_2, "hp"))
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 5.0)
			L_GameBossKits.bossRoomTurn()
			J.fcall(ok_1, [J.gt((b_2.get("hp") if b_2 is Dictionary else J.g(b_2, "hp")), x_1), "the blank page drinks"])
			L_GameRuns.hurtFoe(b_2, 100.0, "fire")
			x_1 = (b_2.get("hp") if b_2 is Dictionary else J.g(b_2, "hp"))
			L_GameBossKits.bossRoomTurn()
			J.fcall(eq_1, [(b_2.get("hp") if b_2 is Dictionary else J.g(b_2, "hp")), x_1, "not after fire"])
			if b_2 is Dictionary: b_2["hp"] = (J.n((b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp"))) * 0.55)
			else: J.sk(b_2, "hp", (J.n((b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp"))) * 0.55))
			L_GameBossKits.bossRoomTurn()
			J.fcall(eq_1, [(b_2.get("ph") if b_2 is Dictionary else J.g(b_2, "ph")), 2.0])
			J.fcall(eq_1, [(b_2.get("twist") if b_2 is Dictionary else J.g(b_2, "twist")), "remembered"])
			J.fcall(ok_1, [(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "abbey5") != null), "What the book wore"])
			var t_2 = L_GamePlayer.T_("phases")
			L_GameBossKits.bossRoomTurn()
			J.fcall(eq_1, [(b_2.get("ph") if b_2 is Dictionary else J.g(b_2, "ph")), 2.0, "once"])
			J.fcall(eq_1, [L_GamePlayer.T_("phases"), t_2])
			if b_2 is Dictionary: b_2["hp"] = (J.n((b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp"))) * 0.25)
			else: J.sk(b_2, "hp", (J.n((b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp"))) * 0.25))
			L_GameBossKits.bossRoomTurn()
			J.fcall(eq_1, [(b_2.get("ph") if b_2 is Dictionary else J.g(b_2, "ph")), 3.0])
			J.fcall(eq_1, [(b_2.get("twist") if b_2 is Dictionary else J.g(b_2, "twist")), "lastentry"])
			J.fcall(eq_1, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "p3n"), 0.0])
			var _t44 = ((not J.t((b_2.get("twistU") if b_2 is Dictionary else J.g(b_2, "twistU")))) if J.t((not J.t((b_2.get("half") if b_2 is Dictionary else J.g(b_2, "half"))))) else (not J.t((b_2.get("half") if b_2 is Dictionary else J.g(b_2, "half")))))
			J.fcall(ok_1, [(_t44 if (_t44 is Array or _t44 is Dictionary or (_t44 and _t44 == _t44)) else true)])
			L_GamePhasesTown.checkPhase()
			J.fcall(eq_1, [(b_2.get("ph") if b_2 is Dictionary else J.g(b_2, "ph")), 3.0, "the old phase rule leaves it alone"])
		J.fcall(test_1, ["Hunger: three pages turn once each at 60% and 30%; immune to shadow on the first, which mends unless fire hits it", _f43])
		var _f45 = func():
			var _f46 = func():
				var b_3 = J.fcall(hunger, [])
				J.fcall(big, [])
				if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [J.fcall(mem, ["Low", {"st": 0.0, "lvl": 10.0}]), J.fcall(mem, ["High", {"st": 2.0, "lvl": 30.0, "tr": ["vicious"], "bd": "Bram"}]), J.fcall(mem, ["Mid", {"st": 1.0, "lvl": 20.0}]), J.fcall(mem, ["Fourth", {"st": 0.0, "lvl": 5.0}])]
				else: J.sk(L_GameData.S, "memorial", [J.fcall(mem, ["Low", {"st": 0.0, "lvl": 10.0}]), J.fcall(mem, ["High", {"st": 2.0, "lvl": 30.0, "tr": ["vicious"], "bd": "Bram"}]), J.fcall(mem, ["Mid", {"st": 1.0, "lvl": 20.0}]), J.fcall(mem, ["Fourth", {"st": 0.0, "lvl": 5.0}])])
				L_GameAbbey.hungerPhase(b_3, 2.0)
				L_GameGateRules.fireAbility(b_3, "remember")
				var _f47 = func(e_1 = null):
					return (e_1.get("echo") if e_1 is Dictionary else J.g(e_1, "echo"))
				var es = J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f47)
				J.fcall(eq_1, [(float(es.size()) if es is Array else J.length_(es)), 3.0])
				J.fcall(eq_1, [J.g((es[0] if es is Array and es.size() > 0 else J.gi(es, 0.0)), "name"), "Echo of High"])
				J.fcall(eq_1, [J.g((es[0] if es is Array and es.size() > 0 else J.gi(es, 0.0)), "base"), "Memorial Echo"])
				J.fcall(eq_1, [J.g(J.g((es[0] if es is Array and es.size() > 0 else J.gi(es, 0.0)), "echo"), "bd"), "Bram"])
				var _f48 = func(e_2 = null):
					return J.eq((e_2.get("name") if e_2 is Dictionary else J.g(e_2, "name")), "Echo of Fourth")
				J.fcall(ok_1, [(not J.mc_some(es, _f48)), "only three"])
				L_GameGateRules.fireAbility(b_3, "remember")
				var _f49 = func(e_3 = null):
					return (e_3.get("echo") if e_3 is Dictionary else J.g(e_3, "echo"))
				J.fcall(eq_1, [J.length_(J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f49)), 3.0, "never more than three"])
				J.fcall(eq_1, [L_GameAbbey.hungerTaken(b_3, 1000.0), (1000.0 * (1.0 - J.n(L_GameAbbey.HUNGER_DR))), "an echo guards it"])
				J.fcall(ok_1, [J.mc_test(_RE9, L_GameBossKits.bossRotChip(b_3))])
				var c0 = J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"))
				var _f50 = func(e_4 = null):
					if e_4 is Dictionary: e_4["hp"] = 0.0
					else: J.sk(e_4, "hp", 0.0)
				J.mc_forEach(es, _f50)
				L_GameRuns.checkDeaths()
				J.fcall(eq_1, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses")), c0, "echoes leave no body"])
				J.fcall(eq_1, [L_GameAbbey.hungerTaken(b_3, 1000.0), 1000.0])
				b_3 = J.fcall(hunger, [])
				if L_GameData.S is Dictionary: L_GameData.S["memorial"] = []
				else: J.sk(L_GameData.S, "memorial", [])
				L_GameAbbey.hungerPhase(b_3, 2.0)
				L_GameGateRules.fireAbility(b_3, "remember")
				var _f51 = func(e_5 = null):
					return (e_5.get("echo") if e_5 is Dictionary else J.g(e_5, "echo"))
				J.fcall(eq_1, [J.length_(J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f51)), 3.0])
				var _f52 = func(e_6 = null):
					return (e_6.get("echo") if e_6 is Dictionary else J.g(e_6, "echo"))
				var _f53 = func(e_7 = null):
					return J.mc_test(_RE10, (e_7.get("name") if e_7 is Dictionary else J.g(e_7, "name")))
				J.fcall(ok_1, [J.mc_every(J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f52), _f53), "stand-ins"])
				b_3 = J.fcall(hunger, [])
				if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [J.fcall(mem, ["Ash"]), J.fcall(mem, ["Bo"]), J.fcall(mem, ["Cy"]), J.fcall(mem, ["Di"])]
				else: J.sk(L_GameData.S, "memorial", [J.fcall(mem, ["Ash"]), J.fcall(mem, ["Bo"]), J.fcall(mem, ["Cy"]), J.fcall(mem, ["Di"])])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "crossed", {"nick": "Ash"})
				L_GameAbbey.hungerPhase(b_3, 2.0)
				L_GameGateRules.fireAbility(b_3, "remember")
				var _f54 = func(e_8 = null):
					return (e_8.get("echo") if e_8 is Dictionary else J.g(e_8, "echo"))
				var _f55 = func(e_9 = null):
					return (e_9.get("name") if e_9 is Dictionary else J.g(e_9, "name"))
				var n = J.mc_map(J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f54), _f55)
				J.fcall(eq_1, [(float(n.size()) if n is Array else J.length_(n)), 2.0, "one fewer"])
				J.fcall(ok_1, [(not J.mc_includes(n, "Echo of Ash")), "the crossed-out name never returns"])
			var _f56 = func():
				var b_4 = J.fcall(hunger, [])
				J.fcall(big, [])
				var m_2 = J.fcall(mkMinion_1, [{"lvl": 30.0, "role": "striker", "nick": "Bram"}])
				if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [J.fcall(mem, ["Wren", {"bd": "Bram"}])]
				else: J.sk(L_GameData.S, "memorial", [J.fcall(mem, ["Wren", {"bd": "Bram"}])])
				L_GameAbbey.hungerPhase(b_4, 2.0)
				L_GameGateRules.fireAbility(b_4, "remember")
				var _f57 = func(x_2 = null):
					return (x_2.get("echo") if x_2 is Dictionary else J.g(x_2, "echo"))
				var e_10 = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f57)
				J.fcall(eq_1, [L_GameAbbey.abbeyTarget(m_2, e_10), b_4, "turns to the Hunger"])
				J.fcall(eq_1, [L_GameAbbey.bondEchoK(m_2, b_4), L_GameAbbey.ECHO_BOND])
				if e_10 is Dictionary: e_10["hp"] = 0.0
				else: J.sk(e_10, "hp", 0.0)
				L_GameRuns.checkDeaths()
				J.fcall(eq_1, [L_GameAbbey.bondEchoK(m_2, b_4), 1.0])
			return J.fcall(J.get_global("steps"), [["the Remembered calls your fallen from the Memorial, strongest first, at 60%; stand-ins when the Memorial is empty", _f46], ["a bonded minion will not strike its partner's echo and hits the Hunger 30% harder", _f56]])
		J.fcall(test_1, ["Hunger: the Remembered calls your fallen from the Memorial, strongest first, at 60%; stand-ins when the Memorial is empty (and 1 more)", _f45])
		var _f58 = func():
			var _f59 = func():
				var b_5 = J.fcall(hunger, [])
				var P__1 = J.fcall(big, [])
				L_GameGateRules.fireAbility(b_5, "writename")
				J.fcall(eq_1, [(P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")), 1.0, "written"])
				b_5 = J.fcall(hunger, [])
				J.fcall(big, [])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield", 500.0)
				L_GameGateRules.fireAbility(b_5, "writename")
				J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield"), 0.0])
				J.fcall(ok_1, [J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), 1.0), "the Ward takes it"])
				J.fcall(ok_1, [(J.g((L_GameGateRules.BOSS_ABIL.get("devour") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "devour")), "warn") if J.t(J.g((L_GameGateRules.BOSS_ABIL.get("writename") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "writename")), "warn")) else J.g((L_GameGateRules.BOSS_ABIL.get("writename") if L_GameGateRules.BOSS_ABIL is Dictionary else J.g(L_GameGateRules.BOSS_ABIL, "writename")), "warn")), "both telegraph"])
				var _t60 = L_GameGateRules.chargeInfo(J.call_static("Object", "assign", [b_5, {"charging": true, "move": "writename"}]))
				J.fcall(ok_1, [J.mc_test(_RE11, J.call_static("JSON", "stringify", [(_t60 if (_t60 is Array or _t60 is Dictionary or (_t60 and _t60 == _t60)) else {})])), "the banner names the answer"])
			var _f61 = func():
				var b_6 = J.fcall(hunger, [])
				J.fcall(big, [])
				var s_3 = J.fcall(mkMinion_1, [{"lvl": 30.0, "role": "striker"}])
				if s_3 is Dictionary: s_3["atk"] = 1000000.0
				else: J.sk(s_3, "atk", 1000000.0)
				J.fcall(mkMinion_1, [{"lvl": 10.0, "role": "vanguard"}])
				L_GameGateRules.fireAbility(b_6, "devour")
				J.fcall(eq_1, [(s_3.get("hp") if s_3 is Dictionary else J.g(s_3, "hp")), 0.0, "devoured"])
				J.fcall(ok_1, [(b_6.get("devU") if b_6 is Dictionary else J.g(b_6, "devU"))])
				J.fcall(ok_1, [(not J.t(J.mcall(L_GameBossKits.kitNeeds, "devour", [b_6]))), "once a fight"])
				b_6 = J.fcall(hunger, [])
				J.fcall(big, [])
				var v = J.fcall(mkMinion_1, [{"lvl": 30.0, "role": "vanguard"}])
				if v is Dictionary: v["maxHp"] = 1000000.0
				else: J.sk(v, "maxHp", 1000000.0)
				if v is Dictionary: v["hp"] = 1000000.0
				else: J.sk(v, "hp", 1000000.0)
				var w_1 = J.fcall(mkMinion_1, [{"lvl": 30.0, "role": "striker"}])
				if w_1 is Dictionary: w_1["atk"] = 10000000.0
				else: J.sk(w_1, "atk", 10000000.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "guard", J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))
				L_GameGateRules.fireAbility(b_6, "devour")
				J.fcall(ok_1, [J.gt((w_1.get("hp") if w_1 is Dictionary else J.g(w_1, "hp")), 0.0), "guarded"])
			var _f62 = func():
				var b_7 = J.fcall(hunger, [])
				var P__2 = J.fcall(big, [])
				if P__2 is Dictionary: P__2["shield"] = 100.0
				else: J.sk(P__2, "shield", 100.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "frenzy", 3.0)
				L_GameGateRules.fireAbility(b_7, "erase")
				J.fcall(eq_1, [(P__2.get("shield") if P__2 is Dictionary else J.g(P__2, "shield")), 0.0])
				J.fcall(eq_1, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "frenzy"), 0.0])
				var m_3 = J.fcall(mkMinion_1, [{"lvl": 30.0, "role": "striker", "traits": ["vicious"]}])
				if m_3 is Dictionary: m_3["atk"] = 1000000.0
				else: J.sk(m_3, "atk", 1000000.0)
				if m_3 is Dictionary: m_3["maxHp"] = 1000000.0
				else: J.sk(m_3, "maxHp", 1000000.0)
				if m_3 is Dictionary: m_3["hp"] = 1000000.0
				else: J.sk(m_3, "hp", 1000000.0)
				L_GameGateRules.fireAbility(b_7, "readaloud")
				J.fcall(ok_1, [(not J.t(L_GameSkillsMarket.hasTrait(m_3, "vicious")))])
				J.fcall(eq_1, [(m_3.get("readBy") if m_3 is Dictionary else J.g(m_3, "readBy")), "fight"])
				var h_4 = (P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp"))
				var mh = (m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp"))
				L_GameGateRules.fireAbility(b_7, "hollow")
				J.fcall(ok_1, [(J.lt((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), mh) if J.t(J.lt((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), h_4)) else J.lt((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), h_4))])
			var _f63 = func():
				var b_8 = J.fcall(hunger, [])
				J.fcall(big, [])
				L_GameAbbey.hungerPhase(b_8, 3.0)
				var i_4 = 0.0
				var _first64 = true
				while true:
					if not _first64:
						i_4 = J.n(i_4) + 1.0
						pass
					_first64 = false
					if not (J.lt(i_4, (J.n(L_GameAbbey.HUNGER_ACTS) - 1.0))):
						break
					L_GameAbbey.hungerAct()
					pass
				J.fcall(ok_1, [J.gt((b_8.get("hp") if b_8 is Dictionary else J.g(b_8, "hp")), 0.0)])
				J.fcall(eq_1, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "p3n"), (J.n(L_GameAbbey.HUNGER_ACTS) - 1.0)])
				J.fcall(ok_1, [J.mc_test(_RE12, L_GameBossKits.bossRotChip(b_8))])
				L_GameAbbey.hungerAct()
				J.fcall(eq_1, [(b_8.get("hp") if b_8 is Dictionary else J.g(b_8, "hp")), 0.0, "the book runs out"])
				J.fcall(eq_1, [L_GamePlayer.T_("bookOut"), 1.0])
			return J.fcall(J.get_global("steps"), [["Write Your Name drops you to 1 HP unless a Bone Ward takes the pen; it telegraphs, so a freeze breaks it", _f59], ["Devour the Margin eats your strongest minion once; a Guard order saves it", _f61], ["Erase wipes your Ward and Frenzy; Read Aloud takes a trait for the fight; Hollow Hymn hits your whole side", _f62], ["on the Last Entry six of your actions end the fight in your favour", _f63]])
		J.fcall(test_1, ["Hunger: Write Your Name drops you to 1 HP unless a Bone Ward takes the pen; it telegraphs, so a freeze breaks it (and 3 more)", _f58])
		var _f65 = func():
			var b_9 = J.fcall(hunger, [])
			J.fcall(big, [])
			J.fcall(mkMinion_1, [{"lvl": 30.0, "role": "vanguard"}])
			L_GameAbbey.hungerPhase(b_9, 2.0)
			L_GameAbbey.hungerPhase(b_9, 3.0)
			J.fcall(eq_1, [L_GamePlayer.T_("echoBreak"), 1.0])
			b_9 = J.fcall(hunger, [])
			J.fcall(big, [])
			var m_4 = J.fcall(mkMinion_1, [{"lvl": 30.0, "role": "vanguard"}])
			L_GameAbbey.hungerPhase(b_9, 2.0)
			if m_4 is Dictionary: m_4["hp"] = 0.0
			else: J.sk(m_4, "hp", 0.0)
			L_GameAbbey.hungerPhase(b_9, 3.0)
			J.fcall(eq_1, [L_GamePlayer.T_("echoBreak"), 0.0, "a minion fell"])
			J.fcall(ok_1, [J.mc_includes(L_GameBossKits.bossKitTxt("The Hunger"), "The Blank Page")])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "The Hunger", 1.0)
			var c_1 = L_UiCodex.codexSection("bosses")
			var _f66 = func(n_1 = null):
				return J.fcall(ok_1, [J.mc_includes(c_1, n_1), n_1])
			J.mc_forEach(["The Blank Page", "The Remembered", "The Last Entry"], _f66)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			J.fcall(ok_1, [(not J.eq(L_UiView.trText(L_GameBossKits.bossKitTxt("The Hunger")), L_GameBossKits.bossKitTxt("The Hunger")))])
			J.fcall(ok_1, [(not J.eq(L_UiView.trText("Page 2/3"), "Page 2/3"))])
			var _f67 = func(k = null):
				return J.fcall(ok_1, [(not J.eq(L_UiView.trText(J.g(J.gi(L_GameGateRules.BOSS_ABIL, k), "desc")), J.g(J.gi(L_GameGateRules.BOSS_ABIL, k), "desc"))), k])
			J.mc_forEach(["erase", "hollow", "hunger", "remember", "readaloud", "writename", "devour"], _f67)
			var _f68 = func(l = null):
				return J.fcall(ok_1, [(not J.eq(L_UiView.trText(l), l)), l])
			J.mc_forEach(J.mc_concat(J.gi(L_GameFaithStory.BOSS_LINES, "The Hunger"), [J.gi(L_GamePhasesTown.PHASE_LINES, "The Hunger")]), _f68)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test_1, ["Hunger: Echo-Breaker when no minion falls in the second page; Codex, door and Turkish name its pages", _f65])
	J.fcall(_f36, [])
	var _f69 = func():
		var test_2 = [null]
		var ok_2 = [null]
		var eq_2 = [null]
		var fix_2 = [null]
		var fresh_2 = [null]
		var setLvl_2 = [null]
		var foe_2 = [null]
		var arena_2 = [null]
		var mkMinion_2 = [null]
		var renderAll_2 = [null]
		var beaten = [null]
		var ngp = [null]
		var invariantsOk = [null]
		var corpseLike = [null]
		var raiseSceneLike = [null]
		var _fn70 = func():
			return {"id": "c1", "name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 20.0, "hf": 1.0, "af": 1.0, "boss": false, "elite": false, "tried": false}
		corpseLike[0] = _fn70
		var _fn71 = func():
			J.fcall(arena_2[0], [[J.fcall(foe_2[0], [])], 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
			else: J.sk(L_GameData.S, "mode", "raise")
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [J.fcall(corpseLike[0], [])])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events", [])
			return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		raiseSceneLike[0] = _fn71
		var _d72 = J.g(J.builtin("window"), "LOTD_T")
		test_2[0] = (_d72.get("test") if _d72 is Dictionary else J.g(_d72, "test"))
		ok_2[0] = (_d72.get("ok") if _d72 is Dictionary else J.g(_d72, "ok"))
		eq_2[0] = (_d72.get("eq") if _d72 is Dictionary else J.g(_d72, "eq"))
		fix_2[0] = (_d72.get("fix") if _d72 is Dictionary else J.g(_d72, "fix"))
		fresh_2[0] = (_d72.get("fresh") if _d72 is Dictionary else J.g(_d72, "fresh"))
		setLvl_2[0] = (_d72.get("setLvl") if _d72 is Dictionary else J.g(_d72, "setLvl"))
		foe_2[0] = (_d72.get("foe") if _d72 is Dictionary else J.g(_d72, "foe"))
		arena_2[0] = (_d72.get("arena") if _d72 is Dictionary else J.g(_d72, "arena"))
		mkMinion_2[0] = (_d72.get("mkMinion") if _d72 is Dictionary else J.g(_d72, "mkMinion"))
		renderAll_2[0] = (_d72.get("renderAll") if _d72 is Dictionary else J.g(_d72, "renderAll"))
		var _f73 = func():
			J.fcall(fresh_2[0], [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0, "6": 1.0})
			var _o74 = L_GameAbbey.abbeyState()
			var _t75 = 1.0
			if _o74 is Dictionary: _o74["open"] = _t75
			else: J.sk(_o74, "open", _t75)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GamePlayer.checkTitles()
			return L_GameData.S
		beaten[0] = _f73
		var _f76 = func():
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_2[0], [L_GamePlayer.startNGP(null, []), "New Game+ starts"])
			J.fcall(invariantsOk[0], [])
		ngp[0] = _f76
		var _f77 = func():
			var g_1 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(ok_2[0], [((g_1.get("player") if g_1 is Dictionary else J.g(g_1, "player")) if (g_1 is Array or g_1 is Dictionary or (g_1 and g_1 == g_1)) else g_1), "the save is valid"])
		invariantsOk[0] = _f77
		var _f78 = func():
			J.fcall(fresh_2[0], [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(ok_2[0], [(not J.t((L_GameData.S.get("lastPage") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lastPage"))))])
			J.fcall(ok_2[0], [(not J.mc_test(_RE13, J.fcall(renderAll_2[0], ["before"])))])
			J.fcall(beaten[0], [])
			J.fcall(eq_2[0], [(L_GameData.S.get("lastPage") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lastPage")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			var h_5 = J.fcall(renderAll_2[0], ["page"])
			var _t79 = J.mc_test(_RE13, h_5)
			var _t80 = (J.mc_test(_RE14, h_5) if (_t79 is Array or _t79 is Dictionary or (_t79 and _t79 == _t79)) else _t79)
			J.fcall(ok_2[0], [(J.mc_test(_RE15, h_5) if (_t80 is Array or _t80 is Dictionary or (_t80 and _t80 == _t80)) else _t80)])
			J.fcall(ok_2[0], [(not J.mc_test(_RE16, h_5)), "the Ledger, not the gate list"])
			J.mcall(L_UiInput.ACTIONS, "lplater", [])
			h_5 = J.fcall(renderAll_2[0], ["later"])
			var _t81 = J.mc_test(_RE16, h_5)
			J.fcall(ok_2[0], [(J.mc_test(_RE17, h_5) if (_t81 is Array or _t81 is Dictionary or (_t81 and _t81 == _t81)) else _t81), "a banner over the gates"])
			J.mcall(L_UiInput.ACTIONS, "lpopen", [])
			J.fcall(ok_2[0], [J.mc_test(_RE18, J.fcall(renderAll_2[0], ["reopened"]))])
			J.mcall(L_UiInput.ACTIONS, "ending", ["closed"])
			J.fcall(ok_2[0], [(not J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")))), "the first press only asks"])
			J.fcall(ok_2[0], [J.mc_test(_RE19, J.fcall(renderAll_2[0], ["confirm"]))])
		J.fcall(test_2[0], ["Last page: it opens once the Hunger has fallen, waits on the Gates tab, and can be put off", _f78])
		var _f82 = func():
			J.fcall(beaten[0], [])
			var _f83 = func(_x_3 = null, i_5 = null):
				return {"nick": ("N" + J.s(i_5)), "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 1.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0}
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.call_static("Array", "from", [{"length": 12.0}, _f83])
			else: J.sk(L_GameData.S, "memorial", J.call_static("Array", "from", [{"length": 12.0}, _f83]))
			J.fcall(ok_2[0], [L_GameAbbey.chooseEnding("closed")])
			J.fcall(eq_2[0], [J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "k"), "closed"])
			J.fcall(eq_2[0], [J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "cycle"), 0.0])
			J.fcall(ok_2[0], [(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "end_closed") != null)])
			J.fcall(ok_2[0], [J.mc_test(_RE20, J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "v"))])
			J.fcall(ok_2[0], [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "a_keeper")])
			J.fcall(ok_2[0], [(not J.t(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "a_both")))])
			J.fcall(ok_2[0], [(not J.t(L_GameAbbey.chooseEnding("kept"))), "once"])
			J.fcall(eq_2[0], [J.length_((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist"))), 1.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lpJust"] = 1.0
			else: J.sk(L_UiIcons.ui, "lpJust", 1.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(ok_2[0], [J.mc_test(_RE21, J.fcall(renderAll_2[0], ["epilogue"]))])
			J.mcall(L_UiInput.ACTIONS, "lpseen", [])
			J.fcall(ok_2[0], [J.mc_test(_RE16, J.fcall(renderAll_2[0], ["back"]))])
			J.fcall(ngp[0], [])
			J.fcall(ok_2[0], [((not J.t((L_GameData.S.get("lastPage") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lastPage")))) if J.t((not J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending"))))) else (not J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending"))))), "a new cycle asks again"])
			J.fcall(eq_2[0], [J.length_((L_GameData.S.get("endHist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "endHist"))), 1.0])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"6": 1.0})
			L_GamePlayer.checkTitles()
			J.fcall(ok_2[0], [L_GameAbbey.chooseEnding("kept")])
			J.fcall(ok_2[0], [(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "a_both") if J.t(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "a_hand")) else J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "a_hand")), "both endings"])
			J.fcall(eq_2[0], [J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "cycle"), 1.0])
		J.fcall(test_2[0], ["Endings: Close the book and Keep writing set S.ending, the epilogue and the titles; one answer a cycle", _f82])
		var _f84 = func():
			J.fcall(beaten[0], [])
			L_GameAbbey.chooseEnding("kept")
			J.fcall(eq_2[0], [J.mc_join(L_GameAbbey.inscOffer()), "", "nothing earned"])
			J.fcall(beaten[0], [])
			J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 100.0)
			var i_6 = 0.0
			var _first85 = true
			while true:
				if not _first85:
					i_6 = J.n(i_6) + 1.0
					pass
				_first85 = false
				if not (J.lt(i_6, 6.0)):
					break
				J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("secret_" + J.s(i_6)), 1.0)
				pass
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised", 300.0)
			L_GameAbbey.chooseEnding("kept")
			J.fcall(eq_2[0], [J.mc_join(J.mc_sort(L_GameAbbey.inscOffer())), "many,masters,tower"])
			J.fcall(ok_2[0], [(not J.t(L_GameAbbey.inscribe("fallen"))), "not earned"])
			J.fcall(ok_2[0], [L_GameAbbey.inscribe("tower")])
			J.fcall(eq_2[0], [J.mc_join((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions"))), "tower"])
			J.fcall(eq_2[0], [J.mc_join(L_GameAbbey.inscOffer()), "", "one per ending"])
			J.fcall(ok_2[0], [(not J.mc_test(_RE22, J.fcall(renderAll_2[0], ["done"])))])
			var g_2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_2[0], [J.mc_join((g_2.get("inscriptions") if g_2 is Dictionary else J.g(g_2, "inscriptions"))), "tower", "survives a save"])
			J.fcall(ngp[0], [])
			J.fcall(eq_2[0], [J.mc_join((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions"))), "tower", "survives New Game+"])
			J.fcall(ok_2[0], [J.mc_includes(L_GameData.towerStarts(), 11.0), "Of the Tower"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0, "6": 1.0})
			L_GamePlayer.checkTitles()
			var _o86 = (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))
			var _t87 = J.add((_o86.get("raised") if _o86 is Dictionary else J.g(_o86, "raised")), 300.0)
			if _o86 is Dictionary: _o86["raised"] = _t87
			else: J.sk(_o86, "raised", _t87)
			L_GameAbbey.chooseEnding("kept")
			J.fcall(ok_2[0], [J.mc_includes(L_GameAbbey.inscOffer(), "many"), "raises counted from this cycle only"])
			J.fcall(ok_2[0], [(not J.mc_includes(L_GameAbbey.inscOffer(), "tower")), "already written"])
			L_GameAbbey.inscribe("many")
			J.fcall(ngp[0], [])
			J.fcall(eq_2[0], [J.mc_join((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions"))), "tower,many", "a second New Game+ keeps both"])
			if L_GameData.S is Dictionary: L_GameData.S["inscriptions"] = ["many", "fallen", "tower", "masters", "faithful"]
			else: J.sk(L_GameData.S, "inscriptions", ["many", "fallen", "tower", "masters", "faithful"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"6": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["lastPage"] = 0.0
			else: J.sk(L_GameData.S, "lastPage", 0.0)
			L_GamePlayer.checkTitles()
			L_GameAbbey.chooseEnding("closed")
			J.fcall(eq_2[0], [J.length_(L_GameAbbey.inscOffer()), 0.0, "five at most"])
			J.fcall(eq_2[0], [(L_GameAbbey.endingFix(J.call_static("Object", "assign", [{}, {"inscriptions": ["many", "x", "many"]}])) == null), true])
			var h_6 = {"inscriptions": ["many", "x", "many"]}
			L_GameAbbey.endingFix(h_6)
			J.fcall(eq_2[0], [J.mc_join((h_6.get("inscriptions") if h_6 is Dictionary else J.g(h_6, "inscriptions"))), "many"])
		J.fcall(test_2[0], ["Inscriptions: only earned ones are offered, one per ending, kept through New Game+ and a save, at most five", _f84])
		var _f88 = func():
			J.fcall(fresh_2[0], [30.0])
			var c_2 = J.fcall(corpseLike[0], [])
			var r0 = L_GameRuns.raiseChance(c_2)
			if L_GameData.S is Dictionary: L_GameData.S["inscriptions"] = ["many"]
			else: J.sk(L_GameData.S, "inscriptions", ["many"])
			J.fcall(eq_2[0], [L_GameRuns.raiseChance(c_2), J.m_min_v([L_GameRuns.RAISE_MAX, J.add(r0, L_GameAbbey.INSC_RAISE)])])
			if L_GameData.S is Dictionary: L_GameData.S["inscriptions"] = ["fallen"]
			else: J.sk(L_GameData.S, "inscriptions", ["fallen"])
			var _f89 = func(_x_4 = null, i_7 = null):
				return {"nick": ("N" + J.s(i_7)), "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 1.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0}
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.call_static("Array", "from", [{"length": 15.0}, _f89])
			else: J.sk(L_GameData.S, "memorial", J.call_static("Array", "from", [{"length": 15.0}, _f89]))
			J.fcall(eq_2[0], [J.m_round((J.n(L_GameAbbey.fallenK()) * 100.0)), L_GameAbbey.INSC_FALLEN_MAX])
			if L_GameData.S is Dictionary: L_GameData.S["inscriptions"] = ["faithful"]
			else: J.sk(L_GameData.S, "inscriptions", ["faithful"])
			J.del(L_GameData.S, "faith")
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", J.call_static("Object", "assign", [(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr")) else {}), {"0": 1.0, "1": 1.0, "2": 1.0}]))
			J.fcall(setLvl_2[0], [J.m_max_v([J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 10.0])])
			J.fcall(ok_2[0], [L_GamePantheon.swear("vesh")])
			J.fcall(eq_2[0], [L_GamePantheon.faithRank(), 1.0, "rank 1 at once"])
			if L_GameData.S is Dictionary: L_GameData.S["inscriptions"] = ["rival"]
			else: J.sk(L_GameData.S, "inscriptions", ["rival"])
			var g2 = L_GameRivalTrials.theftGap()
			if L_GameData.S is Dictionary: L_GameData.S["inscriptions"] = []
			else: J.sk(L_GameData.S, "inscriptions", [])
			J.fcall(eq_2[0], [g2, (J.n(L_GameRivalTrials.theftGap()) * 2.0)])
			var b_10 = L_GameRuns.makeSecret(2.0, 30.0)
			J.fcall(arena_2[0], [[b_10], 2.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod", null)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph", {})
			if L_GameData.S is Dictionary: L_GameData.S["inscriptions"] = []
			else: J.sk(L_GameData.S, "inscriptions", [])
			L_GameSkillsMarket.killLoot(b_10, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			var k_1 = L_GameSkillsMarket.trophyKey(b_10)
			var n0 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph"), k_1)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph", {})
			if L_GameData.S is Dictionary: L_GameData.S["inscriptions"] = ["masters"]
			else: J.sk(L_GameData.S, "inscriptions", ["masters"])
			L_GameSkillsMarket.killLoot(b_10, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(eq_2[0], [J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph"), k_1), J.add(n0, 1.0), "Of the Masters"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph", {})
			var L__1 = L_GameRuns.makeEnemy(2.0, 30.0, true)
			if L__1 is Dictionary: L__1["ledger"] = 1.0
			else: J.sk(L__1, "ledger", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["inscriptions"] = []
			else: J.sk(L_GameData.S, "inscriptions", [])
			L_GameSkillsMarket.killLoot(L__1, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(eq_2[0], [J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph"), L_GameSkillsMarket.trophyKey(L__1)), L_GameAbbey.LEDGER_HEART, "a Ledger-form heart pays twice"])
		J.fcall(test_2[0], ["Inscriptions: each does what it says", _f88])
		var _f90 = func():
			J.fcall(beaten[0], [])
			L_GameAbbey.chooseEnding("closed")
			var _f0 = L_GameData.ngpFoe()
			J.fcall(ngp[0], [])
			J.fcall(eq_2[0], [(L_GameData.S.get("cycle") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cycle")), "quiet"])
			J.fcall(ok_2[0], [L_GameAbbey.quietLocked()])
			J.fcall(eq_2[0], [J.m_round((J.n(L_GameData.ngpFoe()) * 1000.0)), J.m_round((((1.0 + (J.n(L_GameData.NGP_FOE) * J.n((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))))) * J.n(L_GameAbbey.QUIET_FOE)) * 1000.0))])
			var r_4 = J.fcall(raiseSceneLike[0], [])
			var c_3 = J.gi((r_4.get("corpses") if r_4 is Dictionary else J.g(r_4, "corpses")), 0.0)
			L_GameRuns.tryRaise((c_3.get("id") if c_3 is Dictionary else J.g(c_3, "id")))
			J.fcall(ok_2[0], [(not J.t((c_3.get("tried") if c_3 is Dictionary else J.g(c_3, "tried")))), "the Ledger is quiet"])
			var _f91 = func(e_11 = null):
				return (e_11.get("m") if e_11 is Dictionary else J.g(e_11, "m"))
			J.fcall(ok_2[0], [J.mc_test(_RE23, J.mc_join(J.mc_map((r_4.get("events") if r_4 is Dictionary else J.g(r_4, "events")), _f91)))])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			L_GamePlayer.checkTitles()
			J.fcall(ok_2[0], [(not J.t(L_GameAbbey.quietLocked())), "the first clear wakes it"])
			J.fcall(ok_2[0], [(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "stir") != null)])
		J.fcall(test_2[0], ["Quiet Valley: foes 15% gentler and nothing rises until the first gate clear, then The book stirs", _f90])
		var _f92 = func():
			J.fcall(beaten[0], [])
			L_GameAbbey.chooseEnding("kept")
			J.fcall(ngp[0], [])
			J.fcall(eq_2[0], [(L_GameData.S.get("cycle") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cycle")), "keeper"])
			J.fcall(ok_2[0], [(J.lt((L_GameData.S.get("ledgerBoss") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ledgerBoss")), L_GameData.GATE_N) if J.t(J.ge((L_GameData.S.get("ledgerBoss") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ledgerBoss")), 0.0)) else J.ge((L_GameData.S.get("ledgerBoss") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ledgerBoss")), 0.0))])
			var di = (L_GameData.S.get("ledgerBoss") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ledgerBoss"))
			J.fcall(setLvl_2[0], [J.m_max_v([J.g(J.gi(L_GameData.RK, di), "unlock"), 30.0])])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startRun(di)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0))
			L_GameRuns.spawnRoom()
			var _f93 = func(e_12 = null):
				var _t94 = ((not J.t((e_12.get("secret") if e_12 is Dictionary else J.g(e_12, "secret")))) if J.t((e_12.get("boss") if e_12 is Dictionary else J.g(e_12, "boss"))) else (e_12.get("boss") if e_12 is Dictionary else J.g(e_12, "boss")))
				return ((not J.t((e_12.get("rival") if e_12 is Dictionary else J.g(e_12, "rival")))) if (_t94 is Array or _t94 is Dictionary or (_t94 and _t94 == _t94)) else _t94)
			var b_11 = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f93)
			if (b_11 is Array or b_11 is Dictionary or (b_11 and b_11 == b_11)):
				J.fcall(ok_2[0], [(b_11.get("ledger") if b_11 is Dictionary else J.g(b_11, "ledger")), "Ledger form"])
				J.fcall(ok_2[0], [(b_11.get("phase2") if b_11 is Dictionary else J.g(b_11, "phase2")), "second phase from the start"])
				pass
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(ok_2[0], [J.mc_includes(L_GameAbbey.abbeyKeyIds(), "remembered")])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["pages"] = L_GameAbbey.ABBEY_PAGES
			else: J.sk(L_GameData.S, "pages", L_GameAbbey.ABBEY_PAGES)
			L_GamePlayer.checkTitles()
			J.fcall(ok_2[0], [L_GameAbbey.abbeyOpen(), "the Throne and one more part"])
			J.fcall(ok_2[0], [J.g(J.g((L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey")), "keys"), "remembered")])
			J.fcall(beaten[0], [])
			J.fcall(ok_2[0], [(not J.mc_includes(L_GameAbbey.abbeyKeyIds(), "remembered")), "only in the Keeper's Cycle"])
		J.fcall(test_2[0], ["Keeper's Cycle: one gate boss in Ledger form (phase two, double heart) and the remembered way into the abbey", _f92])
		var _f95 = func():
			J.fcall(beaten[0], [])
			L_GameAbbey.chooseEnding("closed")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "rec"
			else: J.sk(L_UiIcons.ui, "tab", "rec")
			var _t96 = J.mc_test(_RE24, J.fcall(renderAll_2[0], ["rec"]))
			J.fcall(ok_2[0], [(J.mc_test(_RE25, J.fcall(renderAll_2[0], ["rec2"])) if (_t96 is Array or _t96 is Dictionary or (_t96 and _t96 == _t96)) else _t96)])
			J.fcall(ok_2[0], [J.mc_test(_RE26, LT_GameTests.shown(L_UiPanels.ngpHTML()))])
			var c_4 = L_UiCodex.codexSection("endings")
			var _t97 = J.mc_includes(c_4, "Of the Many")
			J.fcall(ok_2[0], [(J.mc_includes(c_4, "Keep writing") if (_t97 is Array or _t97 is Dictionary or (_t97 and _t97 == _t97)) else _t97)])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _f98 = func(id = null):
				return J.g(J.gi(L_GameAbbey.INSCRIPTIONS, id), "desc")
			var _f99 = func(id_1 = null):
				return J.g(J.gi(L_GameAbbey.INSCRIPTIONS, id_1), "need")
			var _f100 = func(s_4 = null):
				return J.fcall(ok_2[0], [(not J.eq(L_UiView.trText(s_4), s_4)), J.mc_slice(s_4, 0.0, 40.0)])
			J.mc_forEach(J.mc_concat([J.g((L_GameAbbey.ENDINGS.get("closed") if L_GameAbbey.ENDINGS is Dictionary else J.g(L_GameAbbey.ENDINGS, "closed")), "ngp"), J.g((L_GameAbbey.ENDINGS.get("kept") if L_GameAbbey.ENDINGS is Dictionary else J.g(L_GameAbbey.ENDINGS, "kept")), "ngp"), J.g((L_GameAbbey.ENDINGS.get("closed") if L_GameAbbey.ENDINGS is Dictionary else J.g(L_GameAbbey.ENDINGS, "closed")), "line"), J.g((L_GameAbbey.ENDINGS.get("kept") if L_GameAbbey.ENDINGS is Dictionary else J.g(L_GameAbbey.ENDINGS, "kept")), "line"), J.g((L_GameFaithStory.STORY_BY.get("end_closed") if L_GameFaithStory.STORY_BY is Dictionary else J.g(L_GameFaithStory.STORY_BY, "end_closed")), "m"), J.g((L_GameFaithStory.STORY_BY.get("end_kept") if L_GameFaithStory.STORY_BY is Dictionary else J.g(L_GameFaithStory.STORY_BY, "end_kept")), "m"), J.g((L_GameFaithStory.STORY_BY.get("stir") if L_GameFaithStory.STORY_BY is Dictionary else J.g(L_GameFaithStory.STORY_BY, "stir")), "m"), J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "v")], J.mc_map(L_GameAbbey.INSC_IDS, _f98), J.mc_map(L_GameAbbey.INSC_IDS, _f99)), _f100)
			var _f101 = func(x_5 = null):
				return J.mc_trim(x_5)
			var _f102 = func(x_6 = null):
				return J.mc_test(_RE27, x_6)
			var _f103 = func(x_7 = null):
				return J.fcall(ok_2[0], [(not J.eq(L_UiView.trText(x_7), x_7)), ("codex: " + J.s(J.mc_slice(x_7, 0.0, 50.0)))])
			J.mc_forEach(J.mc_filter(J.mc_map(J.mc_split(J.mc_replace(c_4, J.re("<[^>]+>", "g"), "\n"), "\n"), _f101), _f102), _f103)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test_2[0], ["Endings: Records, New Game+, Codex and Turkish", _f95])
		J.fcall(test_2[0], ["Endings: their lines keep their quote marks on the Codex page and the last page, in Turkish too", func():
			LT_GameTests.fresh()
			L_GameData.S["lastPage"] = 1.0
			for lang in ["en", "tr"]:
				L_Scenes.VIEW["lang"] = lang
				var codex: String = str(L_ScreensLedger._blocks(L_UiCodex.codexSection("endings")))
				var page: String = J.s(L_UiPanels.lastPageHTML())
				var said := []
				for k in L_GameAbbey.ENDINGS:
					var line: String = L_GameAbbey.ENDINGS[k].line
					var shown: String = "“" + L_Screens.tx(line) + "”"
					said.append([shown, codex.contains(shown + (" Title: " if lang == "en" else " Unvan: ")), page.contains("&ldquo;" + line + "&rdquo;") and L_Screens.tx("&ldquo;" + line + "&rdquo;") == shown, lang == "en" or not shown.contains(line)])
				L_Scenes.VIEW["lang"] = "en"
				for x in said: J.fcall(ok_2[0], [x[1] and x[2] and x[3], str(x) + codex.left(900)])
		])
	J.fcall(_f69, [])

static var _RE0 = J.re("Vane Abbey", "")
static var _RE1 = J.re("Sealed &middot; two keys", "")
static var _RE4 = J.re("Reads .* aloud|Read aloud", "")
static var _RE5 = J.re("data-a=\"cross\"", "")
static var _RE6 = J.re("carries Vicious", "")
static var _RE7 = J.re("Confirm: cross out Ash", "")
static var _RE8 = J.re("You crossed out", "")
static var _RE9 = J.re("Echoes guard it", "")
static var _RE10 = J.re("plague-year dead", "")
static var _RE11 = J.re("ward|freeze", "i")
static var _RE12 = J.re("The book: 5\\/6", "")
static var _RE13 = J.re("The last page", "")
static var _RE14 = J.re("data-a=\"ending\" data-k=\"closed\"", "")
static var _RE15 = J.re("data-a=\"ending\" data-k=\"kept\"", "")
static var _RE16 = J.re("h-gates", "")
static var _RE17 = J.re("The last page waits", "")
static var _RE18 = J.re("h-lp", "")
static var _RE19 = J.re("Press again", "")
static var _RE20 = J.re("Memorial holds more names", "")
static var _RE21 = J.re("The quiet valley", "")
static var _RE22 = J.re("data-a=\"inscribe\"", "")
static var _RE23 = J.re("Ledger is quiet", "")
static var _RE24 = J.re("Endings", "")
static var _RE25 = J.re("Close the book", "")
static var _RE26 = J.re("The Quiet Valley", "")
static var _RE27 = J.re("[a-z]{3}", "")
