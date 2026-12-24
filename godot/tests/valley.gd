# Translated from src/groups/valley.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_Valley
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var _setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var _renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var _f3 = func(id = null, di = null):
			J.fcall(fresh, [40.0])
			J.fcall(arena, [[J.fcall(foe, [{"hp": 0.0, "dead": true}])], (di if (di is Array or di is Dictionary or (di and di == di)) else 0.0)])
			J.fcall(fix, [0.99])
			L_GameRuns.roomWon()
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event", {"id": id})
			if (id is String and id == "saint"):
				J.sk(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), "g", "vesh")
				pass
			return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		var scene_ = _f3
		var _f4 = func(s = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs5 = J.exc_save()
			var _rv6 = L_UiView.trText(s)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv6
		var tr_ = _f4
		var _f7 = func(id_1 = null, di_1 = null):
			J.fcall(fresh, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": (di_1 if (di_1 is Array or di_1 is Dictionary or (di_1 and di_1 == di_1)) else 0.0), "id": id_1}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": (di_1 if (di_1 is Array or di_1 is Dictionary or (di_1 and di_1 == di_1)) else 0.0), "id": id_1})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startRun((di_1 if (di_1 is Array or di_1 is Dictionary or (di_1 and di_1 == di_1)) else 0.0))
			return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		var curse = _f7
		var _f8 = func():
			J.fcall(eq, [(float(L_GameValley.NEW_CURSES.size()) if L_GameValley.NEW_CURSES is Array else J.length_(L_GameValley.NEW_CURSES)), 5.0])
			var _f9 = func(k = null):
				var _t10 = (J.g(J.gi(L_GameGateRules.MODS, k), "desc") if J.t(J.gi(L_GameGateRules.MODS, k)) else J.gi(L_GameGateRules.MODS, k))
				var _t11 = ((not J.eq(J.fcall(tr_, [J.g(J.gi(L_GameGateRules.MODS, k), "name")]), J.g(J.gi(L_GameGateRules.MODS, k), "name"))) if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else _t10)
				return J.fcall(ok, [((not J.eq(J.fcall(tr_, [J.g(J.gi(L_GameGateRules.MODS, k), "desc")]), J.g(J.gi(L_GameGateRules.MODS, k), "desc"))) if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else _t11), k])
			J.mc_forEach(L_GameValley.NEW_CURSES, _f9)
			var r = J.fcall(curse, ["hunger"])
			if r is Dictionary: r["souls"] = 2.0
			else: J.sk(r, "souls", 2.0)
			L_GameRuns.spawnRoom()
			J.fcall(eq, [(r.get("souls") if r is Dictionary else J.g(r, "souls")), 1.0, "Hunger"])
			if r is Dictionary: r["souls"] = 0.0
			else: J.sk(r, "souls", 0.0)
			L_GameRuns.spawnRoom()
			J.fcall(eq, [(r.get("souls") if r is Dictionary else J.g(r, "souls")), 0.0, "never below 0"])
			r = J.fcall(curse, ["long"])
			J.fcall(eq, [(r.get("rooms") if r is Dictionary else J.g(r, "rooms")), 5.0, "Long: one more room"])
			r = J.fcall(curse, ["fury"])
			J.fcall(eq, [(r.get("rooms") if r is Dictionary else J.g(r, "rooms")), 4.0])
			r = J.fcall(curse, ["mirror"])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			var a = J.fcall(mkMinion, [{"lvl": 30.0}])
			var b = J.fcall(mkMinion, [{"lvl": 30.0}])
			if a is Dictionary: a["traits"] = ["venom"]
			else: J.sk(a, "traits", ["venom"])
			if b is Dictionary: b["traits"] = ["venom", "stalwart"]
			else: J.sk(b, "traits", ["venom", "stalwart"])
			J.fcall(eq, [L_GameValley.armyTrait(), "venom"])
			var L_ = L_GameRuns.buildRoom(1.0, "fight")
			var _f12 = func(e = null):
				return (J.mc_includes((e.get("traits") if e is Dictionary else J.g(e, "traits")), "venom") if J.t((e.get("traits") if e is Dictionary else J.g(e, "traits"))) else (e.get("traits") if e is Dictionary else J.g(e, "traits")))
			J.fcall(ok, [J.mc_every(L_, _f12), "every foe takes it"])
			var t = J.fcall(mkMinion, [{"lvl": 30.0}])
			if t is Dictionary: t["hp"] = (t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))
			else: J.sk(t, "hp", (t.get("maxHp") if t is Dictionary else J.g(t, "maxHp")))
			var x = L_GameValley.foeTraitHit((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)), t)
			J.fcall(ok, [(J.g((t.get("dots") if t is Dictionary else J.g(t, "dots")), "poison") if J.t((t.get("dots") if t is Dictionary else J.g(t, "dots"))) else (t.get("dots") if t is Dictionary else J.g(t, "dots"))), "the wound on its hits"])
			J.fcall(ok, [J.mc_includes(x, "poison")])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = [a]
			else: J.sk(L_GameData.S, "army", [a])
			if a is Dictionary: a["traits"] = ["stalwart"]
			else: J.sk(a, "traits", ["stalwart"])
			var L2 = L_GameRuns.buildRoom(1.0, "fight")
			var _f13 = func():
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod", null)
				var q = L_GameRuns.buildRoom(1.0, "fight")
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod", "mirror")
				return q
			var _plain = J.fcall(_f13, [])
			J.fcall(ok, [J.mc_includes(J.g((L2[0] if L2 is Array and L2.size() > 0 else J.gi(L2, 0.0)), "traits"), "stalwart"), "any trait"])
			r = J.fcall(curse, ["silent"])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = [J.fcall(mkMinion, [{"lvl": 30.0, "role": "vanguard"}])]
			else: J.sk(L_GameData.S, "army", [J.fcall(mkMinion, [{"lvl": 30.0, "role": "vanguard"}])])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.fcall(ok, [(not J.t(L_GameFaithStory.canCommand("vanguard"))), "Silent"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod", null)
			J.fcall(ok, [L_GameFaithStory.canCommand("vanguard")])
			r = J.fcall(curse, ["thin"])
			var _f14 = func(i = null):
				return L_GameGateRules.corpseOf(J.fcall(foe, [{"hp": 0.0, "elite": (i is float and i == 3.0)}]))
			if r is Dictionary: r["corpses"] = J.mc_map([1.0, 2.0, 3.0, 4.0], _f14)
			else: J.sk(r, "corpses", J.mc_map([1.0, 2.0, 3.0, 4.0], _f14))
			if r is Dictionary: r["enemies"] = [J.fcall(foe, [{"hp": 0.0, "dead": true}])]
			else: J.sk(r, "enemies", [J.fcall(foe, [{"hp": 0.0, "dead": true}])])
			L_GameRuns.roomWon()
			J.fcall(eq, [J.length_((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))), 2.0, "Thin"])
			var _f15 = func(c = null):
				return (c.get("elite") if c is Dictionary else J.g(c, "elite"))
			J.fcall(ok, [J.mc_some((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f15), "the elite first"])
		J.fcall(test, ["Valley curses: Hunger drains a Soul, Mirror lends your trait, Silent stops orders, Long adds a room, Thin keeps two bodies", _f8])
		var _f16 = func():
			J.fcall(fresh, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			var _f17 = func(k_1 = null):
				J.fcall(ok, [J.mc_includes(L_GameGateRules.OMEN_NAT, k_1), k_1])
				J.fcall(ok, [(not J.eq(J.fcall(tr_, [J.g(J.gi(L_GameGateRules.OMENS, k_1), "name")]), J.g(J.gi(L_GameGateRules.OMENS, k_1), "name")))])
			J.mc_forEach(["redmist", "gravewind", "stillair"], _f17)
			var _t18 = J.mc_includes((L_GamePantheon.GOD_OMENS.get("dis") if L_GamePantheon.GOD_OMENS is Dictionary else J.g(L_GamePantheon.GOD_OMENS, "dis")), "redmist")
			var _t19 = (J.mc_includes((L_GamePantheon.GOD_OMENS.get("choir") if L_GamePantheon.GOD_OMENS is Dictionary else J.g(L_GamePantheon.GOD_OMENS, "choir")), "gravewind") if (_t18 is Array or _t18 is Dictionary or (_t18 and _t18 == _t18)) else _t18)
			J.fcall(ok, [(J.mc_includes((L_GamePantheon.GOD_OMENS.get("vesh") if L_GamePantheon.GOD_OMENS is Dictionary else J.g(L_GamePantheon.GOD_OMENS, "vesh")), "stillair") if (_t19 is Array or _t19 is Dictionary or (_t19 and _t19 == _t19)) else _t19), "each in a god's call list"])
			var c0 = L_GamePlayer.critChance()
			var f0 = L_GameGateRules.foeCrit()
			var m = J.fcall(mkMinion, [{"lvl": 30.0, "role": "vanguard"}])
			var m0 = L_GameRuns.mCritCh(m)
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "redmist"}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "redmist"})
			J.fcall(near, [(J.n(L_GamePlayer.critChance()) - J.n(c0)), L_GameValley.MIST_CRIT, 1.0e-9])
			J.fcall(near, [(J.n(L_GameGateRules.foeCrit()) - J.n(f0)), L_GameValley.MIST_CRIT, 1.0e-9])
			J.fcall(near, [(J.n(L_GameRuns.mCritCh(m)) - J.n(m0)), L_GameValley.MIST_CRIT, 1.0e-9])
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null})
			J.fcall(arena, [[J.fcall(foe, [{"hp": 1000000.0}])]])
			var cs = L_GameGateRules.corpseOf(J.fcall(foe, [{"hp": 0.0, "lvl": 1.0}]))
			var k0 = L_GamePantheon.soulCap()
			var r0 = L_GameRuns.raiseChance(cs)
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "gravewind"}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "gravewind"})
			J.fcall(eq, [L_GamePantheon.soulCap(), J.m_max_v([1.0, (J.n(k0) - 1.0)])])
			J.fcall(ok, [J.ge(L_GameRuns.raiseChance(cs), J.m_min_v([L_GameRuns.RAISE_MAX, (J.n(J.add(r0, L_GameValley.WIND_RAISE)) - 1.0)])), "raise +5"])
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "stillair"}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "stillair"})
			var e_1 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
			if e_1 is Dictionary: e_1["dots"] = {"poison": {"d": 50.0, "t": 3.0}}
			else: J.sk(e_1, "dots", {"poison": {"d": 50.0, "t": 3.0}})
			var h = (e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp"))
			L_GameGateRules.tickDots()
			J.fcall(eq, [(e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp")), h, "Still Air"])
			J.fcall(eq, [J.g(J.g((e_1.get("dots") if e_1 is Dictionary else J.g(e_1, "dots")), "poison"), "t"), 3.0, "it holds"])
		J.fcall(test, ["Valley omens: Red Mist, Grave Wind and Still Air; dawn and the gods' calls know them", _f16])
		var _f20 = func():
			J.fcall(eq, [(float(L_GameValley.VEV_IDS.size()) if L_GameValley.VEV_IDS is Array else J.length_(L_GameValley.VEV_IDS)), 10.0])
			var out = []
			var _f21 = func(id_2 = null, ch = null, di_2 = null, prep = null):
				var r_1 = J.fcall(scene_, [id_2, di_2])
				if (prep is Array or prep is Dictionary or (prep and prep == prep)):
					J.fcall(prep, [r_1])
					pass
				J.fcall(ok, [L_GameGateRules.resolveEvent(ch), ((J.s(id_2) + ":") + J.s(ch))])
				var m_1 = J.g((r_1.get("event") if r_1 is Dictionary else J.g(r_1, "event")), "done")
				J.mc_push(out, m_1)
				return r_1
			var go = _f21
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 5.0
			else: J.sk(L_GameData.S, "dread", 5.0)
			var _f22 = func():
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 5.0
				else: J.sk(L_GameData.S, "dread", 5.0)
			var r_2 = J.fcall(go, ["mourners", "take", 0.0, _f22])
			var _f23 = func(c_1 = null):
				return (c_1.get("free") if c_1 is Dictionary else J.g(c_1, "free"))
			J.fcall(ok, [J.mc_some((r_2.get("corpses") if r_2 is Dictionary else J.g(r_2, "corpses")), _f23), "a free body"])
			var _f24 = func():
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 5.0
				else: J.sk(L_GameData.S, "dread", 5.0)
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 20.0
				else: J.sk(L_GameData.S, "dread", 20.0)
			r_2 = J.fcall(go, ["mourners", "bless", 0.0, _f24])
			var _t25 = (not J.t(L_GameDread.dreadOn()))
			J.fcall(ok, [(_t25 if (_t25 is Array or _t25 is Dictionary or (_t25 and _t25 == _t25)) else J.le((L_GameData.S.get("dread") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dread")), 16.0)), "dread -4"])
			r_2 = J.fcall(go, ["hanged", "cut", 2.0])
			var _f26 = func(c_2 = null):
				return J.eq((c_2.get("base") if c_2 is Dictionary else J.g(c_2, "base")), "Ash Seer")
			J.fcall(ok, [J.mc_some((r_2.get("corpses") if r_2 is Dictionary else J.g(r_2, "corpses")), _f26), "a hexer body"])
			J.fcall(go, ["hanged", "leave"])
			r_2 = J.fcall(go, ["patrol", "raise"])
			var _f27 = func(c_3 = null):
				return (c_3.get("free") if c_3 is Dictionary else J.g(c_3, "free"))
			J.fcall(eq, [J.length_(J.mc_filter((r_2.get("corpses") if r_2 is Dictionary else J.g(r_2, "corpses")), _f27)), 2.0])
			J.fcall(go, ["patrol", "spare"])
			var _f28 = func():
				if L_GameData.S is Dictionary: L_GameData.S["army"] = [J.fcall(mkMinion, [{"lvl": 12.0}])]
				else: J.sk(L_GameData.S, "army", [J.fcall(mkMinion, [{"lvl": 12.0}])])
			r_2 = J.fcall(go, ["bonemerch", "swap", 0.0, _f28])
			J.fcall(eq, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 0.0])
			var _f29 = func(c_4 = null):
				return (J.ge((c_4.get("lvl") if c_4 is Dictionary else J.g(c_4, "lvl")), 12.0) if J.t((c_4.get("free") if c_4 is Dictionary else J.g(c_4, "free"))) else (c_4.get("free") if c_4 is Dictionary else J.g(c_4, "free")))
			J.fcall(ok, [J.mc_some((r_2.get("corpses") if r_2 is Dictionary else J.g(r_2, "corpses")), _f29), "a stranger"])
			J.fcall(go, ["bell", "ring"])
			var _t30 = (J.eq(J.g((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")), "day"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)) if J.t((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext"))) else (L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")))
			J.fcall(ok, [(J.mc_includes(L_GameGateRules.OMEN_NAT, J.g((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")), "id")) if (_t30 is Array or _t30 is Dictionary or (_t30 and _t30 == _t30)) else _t30), "the bell"])
			J.fcall(go, ["bell", "silence"])
			J.fcall(eq, [J.g((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")), "id"), null])
			J.fcall(go, ["statue", "read"])
			var _f31 = func():
				J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "mp", 0.0)
			J.fcall(go, ["statue", "tears", 0.0, _f31])
			J.fcall(eq, [J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "mp"), 1.0])
			var _f32 = func():
				if L_GameData.S is Dictionary: L_GameData.S["rival"] = ((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")) if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else {})
				else: J.sk(L_GameData.S, "rival", ((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")) if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else {}))
				J.sk((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "met", 1.0)
			J.fcall(go, ["thief", "duel", 0.0, _f32])
			var i_1 = 0.0
			var _first33 = true
			while true:
				if not _first33:
					i_1 = J.n(i_1) + 1.0
					pass
				_first33 = false
				if not (J.lt(i_1, 6.0)):
					break
				var _f34 = func():
					if L_GameData.S is Dictionary: L_GameData.S["army"] = [J.fcall(mkMinion, [{"lvl": 10.0}])]
					else: J.sk(L_GameData.S, "army", [J.fcall(mkMinion, [{"lvl": 10.0}])])
					J.sk(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "traits", ["venom"])
				J.fcall(go, ["fever", "throw", 0.0, _f34])
				pass
			J.fcall(go, ["wagon", "cargo"])
			J.fcall(go, ["wagon", "help"])
			r_2 = J.fcall(scene_, ["saint"])
			if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": "hon", "day": 1.0, "dev": 400.0, "dd": 0.0, "dday": 1.0, "vb": 0.0}
			else: J.sk(L_GameData.S, "faith", {"id": "hon", "day": 1.0, "dev": 400.0, "dd": 0.0, "dday": 1.0, "vb": 0.0})
			J.fcall(ok, [L_GameGateRules.resolveEvent("kneel"), "kneel"])
			J.fcall(eq, [L_GamePantheon.faithOf(), "vesh"])
			J.fcall(eq, [J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev"), 300.0])
			J.mc_push(out, J.g((r_2.get("event") if r_2 is Dictionary else J.g(r_2, "event")), "done"))
			var _f35 = func():
				if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": "dis", "day": 1.0, "dev": 0.0, "dd": 0.0, "dday": 1.0, "vb": 0.0}
				else: J.sk(L_GameData.S, "faith", {"id": "dis", "day": 1.0, "dev": 0.0, "dd": 0.0, "dday": 1.0, "vb": 0.0})
			J.fcall(go, ["saint", "break", 0.0, _f35])
			var _f36 = func(m_2 = null):
				return J.fcall(ok, [(not J.eq(J.fcall(tr_, [m_2]), m_2)), ("Turkish: " + J.s(m_2))])
			J.mc_forEach(out, _f36)
			J.fcall(fresh, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 90.0
			else: J.sk(L_GameData.S, "dread", 90.0)
			J.fcall(ok, [(not J.t(L_GameValley.evOk("mourners"))), "mourners only when the town is calm"])
			if L_GameData.S is Dictionary: L_GameData.S["faith"] = null
			else: J.sk(L_GameData.S, "faith", null)
			J.fcall(ok, [(not J.t(L_GameValley.evOk("saint"))), "the saint needs a god"])
			var _f37 = func(k_2 = null):
				var E_ = J.gi(L_GameGateRules.EVENTS, k_2)
				var _f38 = func(o = null):
					return (o[1] if o is Array and o.size() > 1 else J.gi(o, 1.0))
				var _f39 = func(s_1 = null):
					return J.fcall(ok, [(not J.eq(J.fcall(tr_, [s_1]), s_1)), ((J.s(k_2) + ": ") + J.s(s_1))])
				J.mc_forEach(J.mc_concat([(E_.get("name") if E_ is Dictionary else J.g(E_, "name")), J.g(E_, "text")], J.mc_map(J.g(E_, "opts"), _f38)), _f39)
			J.mc_forEach(L_GameValley.VEV_IDS, _f37)
		J.fcall(test, ["Valley events: all ten resolve, each choice does what it says, and every outcome reads in Turkish", _f20])
		var _f40 = func():
			var _f41 = func(id_3 = null, _ch_1 = null, di_3 = null):
				var r_3 = J.fcall(scene_, [id_3, di_3])
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				if L_GameData.S is Dictionary: L_GameData.S["chains"] = ((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")) if J.t((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains"))) else {})
				else: J.sk(L_GameData.S, "chains", ((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")) if J.t((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains"))) else {}))
				return r_3
			var _step = _f41
			var C = [["tanner", 0.0, [["tanner", "take"], ["tanner_2", "pay"], ["tanner_3", "settle"]]], ["warden", 1.0, [["warden", "take"], ["warden_2", "rest"], ["warden_3", "stand"]]], ["ashchoir", 3.0, [["ashchoir", "listen"], ["ashchoir_2", "search"], ["ashchoir_3", "bind"]]]]
			J.fcall(fresh, [40.0])
			var keep = {}
			for _it42 in J.iter(C):
				var c_5 = (_it42[0] if _it42 is Array and _it42.size() > 0 else J.gi(_it42, 0.0))
				var di_4 = (_it42[1] if _it42 is Array and _it42.size() > 1 else J.gi(_it42, 1.0))
				var steps = (_it42[2] if _it42 is Array and _it42.size() > 2 else J.gi(_it42, 2.0))
				for _it43 in J.iter(steps):
					var id_4 = (_it43[0] if _it43 is Array and _it43.size() > 0 else J.gi(_it43, 0.0))
					var ch_2 = (_it43[1] if _it43 is Array and _it43.size() > 1 else J.gi(_it43, 1.0))
					var r_4 = J.fcall(scene_, [id_4, di_4])
					if L_GameData.S is Dictionary: L_GameData.S["chains"] = J.call_static("Object", "assign", [{}, keep])
					else: J.sk(L_GameData.S, "chains", J.call_static("Object", "assign", [{}, keep]))
					J.sk_acc(L_GameData.S, "gold", 1000000.0)
					J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
					if (id_4 is String and id_4 == "warden_3"):
						if L_GameData.S is Dictionary: L_GameData.S["reserve"] = [J.fcall(mkMinion, [{"lvl": 10.0}])]
						else: J.sk(L_GameData.S, "reserve", [J.fcall(mkMinion, [{"lvl": 10.0}])])
						var _f44 = func(m_3 = null):
							return (not J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_3))
						if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f44)
						else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f44))
						pass
					J.fcall(ok, [L_GameGateRules.resolveEvent(ch_2), id_4])
					J.call_static("Object", "assign", [keep, (L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains"))])
					var m_4 = J.g((r_4.get("event") if r_4 is Dictionary else J.g(r_4, "event")), "done")
					J.fcall(ok, [(not J.eq(J.fcall(tr_, [m_4]), m_4)), ("Turkish: " + J.s(m_4))])
					if (id_4 is String and id_4 == "ashchoir_3"):
						var _f45 = func(x_1 = null):
							return (x_1.get("st2") if x_1 is Dictionary else J.g(x_1, "st2"))
						var cp = J.mc_find((r_4.get("corpses") if r_4 is Dictionary else J.g(r_4, "corpses")), _f45)
						J.fcall(ok, [cp, "the bound cantor"])
						if L_GameData.S is Dictionary: L_GameData.S["army"] = []
						else: J.sk(L_GameData.S, "army", [])
						if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
						else: J.sk(L_GameData.S, "mode", "raise")
						var R0 = J.g(J.builtin("Math"), "random")
						var _f46 = func():
							return 0.0
						J.sk(J.builtin("Math"), "random", _f46)
						var _xs47 = J.exc_save()
						J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 1000000.0)
						pass
						if J.exc == null:
							L_GameRuns.tryRaise((cp.get("id") if cp is Dictionary else J.g(cp, "id")))
							pass
						J.sk(J.builtin("Math"), "random", R0)
						J.exc_restore(_xs47)
						var _f48 = func(x_2 = null):
							return J.eq((x_2.get("kind") if x_2 is Dictionary else J.g(x_2, "kind")), "Choir Cantor")
						var mm = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f48)
						J.fcall(ok, [((J.length_((mm.get("traits") if mm is Dictionary else J.g(mm, "traits"))) >= 3.0) if J.t((J.eq((mm.get("stage") if mm is Dictionary else J.g(mm, "stage")), 2.0) if (mm is Array or mm is Dictionary or (mm and mm == mm)) else mm)) else (J.eq((mm.get("stage") if mm is Dictionary else J.g(mm, "stage")), 2.0) if (mm is Array or mm is Dictionary or (mm and mm == mm)) else mm)), "it rises at Elder"])
						pass
					if (id_4 is String and id_4 == "tanner_3"):
						J.fcall(eq, [L_GamePlayer.T_("paidFull"), 1.0, "paid"])
						L_GamePlayer.checkTitles()
						J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "c_paid"), "Paid in Full"])
						pass
					if (id_4 is String and id_4 == "warden_3"):
						J.fcall(ok, [J.eq(J.g(J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), 0.0), "lvl"), 11.0), "the Reserve gains a level"])
						pass
					pass
				J.fcall(eq, [J.g(J.gi(keep, c_5), "s"), "end", (J.s(c_5) + " ended")])
				pass
			J.fcall(scene_, ["coffer", 2.0])
			if L_GameData.S is Dictionary: L_GameData.S["chains"] = {}
			else: J.sk(L_GameData.S, "chains", {})
			J.fcall(ok, [(not J.t(L_GameFaithStory.chainOk("tanner"))), "not outside the Rat Warren"])
			J.fcall(scene_, ["coffer", 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["chains"] = {}
			else: J.sk(L_GameData.S, "chains", {})
			J.fcall(ok, [L_GameFaithStory.chainOk("tanner")])
			if L_GameData.S is Dictionary: L_GameData.S["chains"] = {"warden": {"s": "war1", "d": 1.0}}
			else: J.sk(L_GameData.S, "chains", {"warden": {"s": "war1", "d": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 5.0
			else: J.sk(L_GameData.S, "day", 5.0)
			var due = null
			var R0_1 = J.g(J.builtin("Math"), "random")
			var _f49 = func():
				return 0.0
			J.sk(J.builtin("Math"), "random", _f49)
			var _xs50 = J.exc_save()
			due = L_GameFaithStory.chainDue()
			pass
			J.sk(J.builtin("Math"), "random", R0_1)
			J.exc_restore(_xs50)
			J.fcall(eq, [due, null, "its next step waits in its own gate"])
			J.fcall(scene_, ["coffer", 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["chains"] = {"warden": {"s": "war1", "d": 1.0}}
			else: J.sk(L_GameData.S, "chains", {"warden": {"s": "war1", "d": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 5.0
			else: J.sk(L_GameData.S, "day", 5.0)
			var _f51 = func():
				return 0.0
			J.sk(J.builtin("Math"), "random", _f51)
			var _xs52 = J.exc_save()
			due = L_GameFaithStory.chainDue()
			pass
			J.sk(J.builtin("Math"), "random", R0_1)
			J.exc_restore(_xs52)
			J.fcall(eq, [due, "warden_2"])
			var g = {"chains": {"tanner": {"s": "tan2", "d": 3.0}, "warden": {"s": "end"}, "ashchoir": {"s": "bogus", "d": 1.0}}}
			L_GameFaithStory.chainsFix(g)
			J.fcall(eq, [J.call_static("JSON", "stringify", [(g.get("chains") if g is Dictionary else J.g(g, "chains"))]), J.call_static("JSON", "stringify", [{"tanner": {"s": "tan2", "d": 3.0}, "warden": {"s": "end"}}]), "saved and repaired"])
			J.fcall(ok, [(J.length_(J.fcall(cdx, ["chains"])) > 100.0)])
			J.fcall(invariants, ["valley"])
		J.fcall(test, ["Valley chains: three steps each, only in their own gate, saved and ended", _f40])
	J.fcall(_f1, [])
	var _f53 = func():
		var _d54 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d54.get("test") if _d54 is Dictionary else J.g(_d54, "test"))
		var ok_1 = (_d54.get("ok") if _d54 is Dictionary else J.g(_d54, "ok"))
		var eq_1 = (_d54.get("eq") if _d54 is Dictionary else J.g(_d54, "eq"))
		var fresh_1 = (_d54.get("fresh") if _d54 is Dictionary else J.g(_d54, "fresh"))
		var setLvl_1 = (_d54.get("setLvl") if _d54 is Dictionary else J.g(_d54, "setLvl"))
		var renderAll_1 = (_d54.get("renderAll") if _d54 is Dictionary else J.g(_d54, "renderAll"))
		var invariants_1 = (_d54.get("invariants") if _d54 is Dictionary else J.g(_d54, "invariants"))
		var clr = [null]
		var _f55 = func(o_1 = null):
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", o_1)
		clr[0] = _f55
		var _f56 = func():
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
		var town = _f56
	J.fcall(_f53, [])
	var _f93 = func():
		var _d94 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d94.get("test") if _d94 is Dictionary else J.g(_d94, "test"))
		var ok_2 = (_d94.get("ok") if _d94 is Dictionary else J.g(_d94, "ok"))
		var eq_2 = (_d94.get("eq") if _d94 is Dictionary else J.g(_d94, "eq"))
		var fresh_2 = (_d94.get("fresh") if _d94 is Dictionary else J.g(_d94, "fresh"))
		var renderAll_2 = (_d94.get("renderAll") if _d94 is Dictionary else J.g(_d94, "renderAll"))
		var invariants_2 = (_d94.get("invariants") if _d94 is Dictionary else J.g(_d94, "invariants"))
		var canon = (_d94.get("canon") if _d94 is Dictionary else J.g(_d94, "canon"))
		var _f95 = func(s_2 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs96 = J.exc_save()
			var _rv97 = L_UiView.trText(s_2)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv97
		var _tr_1 = _f95
		var clr_1 = [null]
		var _f98 = func(o_2 = null):
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", o_2)
		clr_1[0] = _f98
		var _f99 = func():
			J.fcall(fresh_2, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(clr_1[0], [{"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0}])
			L_GameMap.mapSt()
			var _f100 = func(id_7 = null):
				J.si(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "seen"), id_7, true)
			J.mc_forEach(L_GameMap.MAP_IDS, _f100)
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
		var all = _f99
		var _f101 = func(id_8 = null):
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", id_8)
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			var _o102 = L_GameMap.siteState(id_8)
			var _t103 = 0.0
			if _o102 is Dictionary: _o102["rest"] = _t103
			else: J.sk(_o102, "rest", _t103)
		var at = _f101
		var _f104 = func():
			var _f105 = func(e_2 = null):
				if e_2 is Dictionary: e_2["hp"] = 0.0
				else: J.sk(e_2, "hp", 0.0)
				if e_2 is Dictionary: e_2["dead"] = true
				else: J.sk(e_2, "dead", true)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f105)
			L_GameRuns.roomWon()
		var win = _f104
		var _f106 = func(id_9 = null, o_3 = null):
			var d = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			var _first107 = true
			while true:
				if not _first107:
					d = J.n(d) + 1.0
					pass
				_first107 = false
				if not (J.lt(d, J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 60.0))):
					break
				var d0 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d
				else: J.sk(L_GameData.S, "day", d)
				if J.eq(L_GameRoads.crossOffer(id_9), o_3):
					return d
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d0
				else: J.sk(L_GameData.S, "day", d0)
				pass
			return null
		var dayFor = _f106
	J.fcall(_f93, [])
	var _f158 = func():
		var _d159 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d159.get("test") if _d159 is Dictionary else J.g(_d159, "test"))
		var ok_3 = (_d159.get("ok") if _d159 is Dictionary else J.g(_d159, "ok"))
		var eq_3 = (_d159.get("eq") if _d159 is Dictionary else J.g(_d159, "eq"))
		var fresh_3 = (_d159.get("fresh") if _d159 is Dictionary else J.g(_d159, "fresh"))
		var renderAll_3 = (_d159.get("renderAll") if _d159 is Dictionary else J.g(_d159, "renderAll"))
		var invariants_3 = (_d159.get("invariants") if _d159 is Dictionary else J.g(_d159, "invariants"))
		var canon_1 = (_d159.get("canon") if _d159 is Dictionary else J.g(_d159, "canon"))
		var _f160 = func(s_3 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs161 = J.exc_save()
			var _rv162 = L_UiView.trText(s_3)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv162
		var tr_2 = _f160
		var _f163 = func():
			J.fcall(fresh_3, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 1.0}, ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {})])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{"crypt": 1.0, "forge": 1.0}, ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {})]))
			L_GameMap.mapSt()
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = L_GameDread.DREAD_START
			else: J.sk(L_GameData.S, "dread", L_GameDread.DREAD_START)
			J.del(L_GameData.S, "vil")
			L_GameVillages.vilAll()
		var all_1 = _f163
		var _f164 = func(id_22 = null):
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", id_22)
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if (not J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_22), "k"), "village")):
				var _o165 = L_GameMap.siteState(id_22)
				var _t166 = 0.0
				if _o165 is Dictionary: _o165["rest"] = _t166
				else: J.sk(_o165, "rest", _t166)
				pass
		var at_1 = _f164
		var fav = [null]
		var _f167 = func(v = null, k_8 = null):
			var _o168 = L_GameVillages.vil(v)
			var _t169 = {"w": L_GameVillages.vilWeek(), "k": k_8, "done": 0.0}
			if _o168 is Dictionary: _o168["fav"] = _t169
			else: J.sk(_o168, "fav", _t169)
		fav[0] = _f167
		var _f170 = func(s_4 = null):
			return {"c": {"name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 3.0, "hf": 1.0, "af": 1.0, "boss": false, "elite": false}, "s": s_4}
		var body = _f170
		var _f171 = func():
			var _f172 = func(e_9 = null):
				if e_9 is Dictionary: e_9["hp"] = 0.0
				else: J.sk(e_9, "hp", 0.0)
				if e_9 is Dictionary: e_9["dead"] = true
				else: J.sk(e_9, "dead", true)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f172)
			L_GameRuns.roomWon()
		var win_1 = _f171
		var _f239 = func(v_6 = null):
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies", [])
			return L_GameVillages.vilAct(J.g(J.gi(L_GameVillages.VILLAGES, v_6), "node"), "raid")
		var raid = _f239
	J.fcall(_f158, [])
	var _f309 = func():
		var _d310 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d310.get("test") if _d310 is Dictionary else J.g(_d310, "test"))
		var ok_4 = (_d310.get("ok") if _d310 is Dictionary else J.g(_d310, "ok"))
		var eq_4 = (_d310.get("eq") if _d310 is Dictionary else J.g(_d310, "eq"))
		var fresh_4 = (_d310.get("fresh") if _d310 is Dictionary else J.g(_d310, "fresh"))
		var mkMinion_1 = (_d310.get("mkMinion") if _d310 is Dictionary else J.g(_d310, "mkMinion"))
		var renderAll_4 = (_d310.get("renderAll") if _d310 is Dictionary else J.g(_d310, "renderAll"))
		var canon_2 = (_d310.get("canon") if _d310 is Dictionary else J.g(_d310, "canon"))
		var cdx_1 = (_d310.get("cdx") if _d310 is Dictionary else J.g(_d310, "cdx"))
		var _f311 = func(s_8 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs312 = J.exc_save()
			var _rv313 = L_UiView.trText(s_8)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv313
		var tr_3 = _f311
		var _f314 = func(lvl = null):
			J.fcall(fresh_4, [(lvl if (lvl is Array or lvl is Dictionary or (lvl and lvl == lvl)) else 30.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 500.0
			else: J.sk(L_GameData.S, "dust", 500.0)
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0})
			L_GameMap.mapSt()
			var _f315 = func(id_27 = null):
				J.si(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "seen"), id_27, true)
			J.mc_forEach(L_GameMap.MAP_IDS, _f315)
			L_GameVillages.vilAll()
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])
			else: J.sk(L_GameData.S, "reserve", ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			L_GameSpokes.SPOKES_ON = true
			return L_GameData.S
		var valley = _f314
		var nem = [null]
		var _f316 = func(o_11 = null):
			var _o317 = L_GameData.S
			var _t318 = J.n((_o317.get("uid") if _o317 is Dictionary else J.g(_o317, "uid")))
			if _o317 is Dictionary: _o317["uid"] = _t318 + 1.0
			else: J.sk(_o317, "uid", _t318 + 1.0)
			var n_13 = J.call_static("Object", "assign", [{"id": (_t318 + 1.0), "name": "Ashmouth", "g": 2.0, "base": J.gi(J.gi(J.g((L_GameData.DUNGEONS[2] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 2 else J.gi(L_GameData.DUNGEONS, 2.0)), "mobs"), 0.0), 0.0), "role": J.gi(J.gi(J.g((L_GameData.DUNGEONS[2] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 2 else J.gi(L_GameData.DUNGEONS, 2.0)), "mobs"), 0.0), 1.0), "k": 1.0, "v": [{"n": "Bones", "d": 1.0}], "tr": "", "born": 1.0, "wk": 0.0}, (o_11 if (o_11 is Array or o_11 is Dictionary or (o_11 and o_11 == o_11)) else {})])
			if L_GameData.S is Dictionary: L_GameData.S["nem"] = J.mc_concat(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), [n_13])
			else: J.sk(L_GameData.S, "nem", J.mc_concat(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), [n_13]))
			return n_13
		nem[0] = _f316
		var _f319 = func():
			if L_GameData.S is Dictionary: L_GameData.S["day"] = ((J.m_floor(J.div((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0), 7.0)) * 7.0) + 8.0)
			else: J.sk(L_GameData.S, "day", ((J.m_floor(J.div((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0), 7.0)) * 7.0) + 8.0))
		var week = _f319
	J.fcall(_f309, [])
	var _f376 = func():
		var _d377 = J.g(J.builtin("window"), "LOTD_T")
		var test_5 = (_d377.get("test") if _d377 is Dictionary else J.g(_d377, "test"))
		var ok_5 = (_d377.get("ok") if _d377 is Dictionary else J.g(_d377, "ok"))
		var eq_5 = (_d377.get("eq") if _d377 is Dictionary else J.g(_d377, "eq"))
		var fresh_5 = (_d377.get("fresh") if _d377 is Dictionary else J.g(_d377, "fresh"))
		var mkMinion_2 = (_d377.get("mkMinion") if _d377 is Dictionary else J.g(_d377, "mkMinion"))
		var _renderAll_5 = (_d377.get("renderAll") if _d377 is Dictionary else J.g(_d377, "renderAll"))
		var canon_3 = (_d377.get("canon") if _d377 is Dictionary else J.g(_d377, "canon"))
		var _f378 = func(s_10 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs379 = J.exc_save()
			var _rv380 = L_UiView.trText(s_10)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv380
		var tr_4 = _f378
		var pit = [null]
		var _f381 = func(lvl_1 = null):
			J.fcall(fresh_5, [(lvl_1 if (lvl_1 is Array or lvl_1 is Dictionary or (lvl_1 and lvl_1 == lvl_1)) else 40.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"yard": 3.0, "crypt": 1.0, "library": 3.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"yard": 3.0, "crypt": 1.0, "library": 3.0}]))
			L_GameMap.mapSt()
			L_GameVillages.vilAll()
			var _f382 = func(v_10 = null):
				J.sk(J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v_10), "st", 0.0)
			J.mc_forEach(L_GameVillages.VIL_IDS, _f382)
			if L_GameData.S is Dictionary: L_GameData.S["pit"] = {"rank": 5.0, "tok": 0.0}
			else: J.sk(L_GameData.S, "pit", {"rank": 5.0, "tok": 0.0})
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])
			else: J.sk(L_GameData.S, "reserve", ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))
			L_GameSpokes.SPOKES_ON = true
			return L_GamePit.pitOpen()
		pit[0] = _f381
		var nem_1 = [null]
		var _f383 = func(o_15 = null):
			var _o384 = L_GameData.S
			var _t385 = J.n((_o384.get("uid") if _o384 is Dictionary else J.g(_o384, "uid")))
			if _o384 is Dictionary: _o384["uid"] = _t385 + 1.0
			else: J.sk(_o384, "uid", _t385 + 1.0)
			var n_20 = J.call_static("Object", "assign", [{"id": (_t385 + 1.0), "name": "Ashmouth", "g": 2.0, "base": J.gi(J.gi(J.g((L_GameData.DUNGEONS[2] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 2 else J.gi(L_GameData.DUNGEONS, 2.0)), "mobs"), 0.0), 0.0), "role": J.gi(J.gi(J.g((L_GameData.DUNGEONS[2] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 2 else J.gi(L_GameData.DUNGEONS, 2.0)), "mobs"), 0.0), 1.0), "k": 1.0, "v": [{"n": "Bones", "d": 1.0}], "tr": "", "born": 1.0, "wk": 0.0}, (o_15 if (o_15 is Array or o_15 is Dictionary or (o_15 and o_15 == o_15)) else {})])
			if L_GameData.S is Dictionary: L_GameData.S["nem"] = J.mc_concat(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), [n_20])
			else: J.sk(L_GameData.S, "nem", J.mc_concat(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), [n_20]))
			return n_20
		nem_1[0] = _f383
		var _f386 = func(n_21 = null, j_1 = null):
			return {"n": n_21, "kind": "Tunnel Rat", "role": "striker", "hp": 100.0, "maxHp": 100.0, "atk": 10.0, "tr": "", "side": "p", "j": j_1}
		var unit = _f386
	J.fcall(_f376, [])
	var _f418 = func():
		var _d419 = J.g(J.builtin("window"), "LOTD_T")
		var test_6 = (_d419.get("test") if _d419 is Dictionary else J.g(_d419, "test"))
		var ok_6 = (_d419.get("ok") if _d419 is Dictionary else J.g(_d419, "ok"))
		var eq_6 = (_d419.get("eq") if _d419 is Dictionary else J.g(_d419, "eq"))
		var near_1 = (_d419.get("near") if _d419 is Dictionary else J.g(_d419, "near"))
		var fresh_6 = (_d419.get("fresh") if _d419 is Dictionary else J.g(_d419, "fresh"))
		var foe_1 = (_d419.get("foe") if _d419 is Dictionary else J.g(_d419, "foe"))
		var arena_1 = (_d419.get("arena") if _d419 is Dictionary else J.g(_d419, "arena"))
		var corpse = (_d419.get("corpse") if _d419 is Dictionary else J.g(_d419, "corpse"))
		var renderAll_6 = (_d419.get("renderAll") if _d419 is Dictionary else J.g(_d419, "renderAll"))
		var invariants_4 = (_d419.get("invariants") if _d419 is Dictionary else J.g(_d419, "invariants"))
		var _f420 = func(s_12 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs421 = J.exc_save()
			var _rv422 = L_UiView.trText(s_12)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv422
		var tr_5 = _f420
		var _f423 = func():
			L_GameWx.WX_ON = true
			if L_GameData.S is Dictionary: L_GameData.S["wxs"] = 777.0
			else: J.sk(L_GameData.S, "wxs", 777.0)
		var on = _f423
		var _f424 = func(k_19 = null, from = null):
			var d_6 = (from if (from is Array or from is Dictionary or (from and from == from)) else 1.0)
			var _first425 = true
			while true:
				if not _first425:
					d_6 = J.n(d_6) + 1.0
					pass
				_first425 = false
				if not ((J.lt(d_6, J.add(from, 400.0)) or J.lt(d_6, 400.0))):
					break
				if J.eq(L_GameWx.wxOf(d_6), k_19):
					return d_6
				pass
			return null
		var dayOf = _f424
		var _f426 = func(k_20 = null):
			var d_7 = J.fcall(dayOf, [k_20, 1.0])
			J.fcall(ok_6, [d_7, ("a day of " + J.s(k_20))])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = d_7
			else: J.sk(L_GameData.S, "day", d_7)
			return d_7
		var at_2 = _f426
	J.fcall(_f418, [])
	var _f451 = func():
		var _d452 = J.g(J.builtin("window"), "LOTD_T")
		var test_7 = (_d452.get("test") if _d452 is Dictionary else J.g(_d452, "test"))
		var ok_7 = (_d452.get("ok") if _d452 is Dictionary else J.g(_d452, "ok"))
		var eq_7 = (_d452.get("eq") if _d452 is Dictionary else J.g(_d452, "eq"))
		var near_2 = (_d452.get("near") if _d452 is Dictionary else J.g(_d452, "near"))
		var fresh_7 = (_d452.get("fresh") if _d452 is Dictionary else J.g(_d452, "fresh"))
		var _mkMinion_3 = (_d452.get("mkMinion") if _d452 is Dictionary else J.g(_d452, "mkMinion"))
		var _corpse_1 = (_d452.get("corpse") if _d452 is Dictionary else J.g(_d452, "corpse"))
		var renderAll_7 = (_d452.get("renderAll") if _d452 is Dictionary else J.g(_d452, "renderAll"))
		var _f453 = func():
			L_GameWx.WX_ON = true
			if L_GameData.S is Dictionary: L_GameData.S["wxs"] = 777.0
			else: J.sk(L_GameData.S, "wxs", 777.0)
		var on_1 = _f453
		var _SD = {"thaw": 5.0, "sun": 30.0, "harvest": 55.0, "dark": 80.0}
		var _f454 = func(k_22 = null, s_13 = null):
			var y = 0.0
			var _first455 = true
			while true:
				if not _first455:
					y = J.n(y) + 1.0
					pass
				_first455 = false
				if not (J.lt(y, 6.0)):
					break
				var i_5 = 0.0
				var _first456 = true
				while true:
					if not _first456:
						i_5 = J.n(i_5) + 1.0
						pass
					_first456 = false
					if not (J.lt(i_5, 25.0)):
						break
					var d_10 = J.add(J.add((J.n(y) * 100.0), J.gi({"thaw": 1.0, "sun": 26.0, "harvest": 51.0, "dark": 76.0}, s_13)), i_5)
					if (J.eq(L_GameWx.wxOf(d_10), k_22) and (not J.eq(L_GameWx.seasonDay(d_10), L_GameWx.FEST_DAY))):
						return d_10
					pass
				pass
			return null
		var dayOf_1 = _f454
		var _f457 = func(k_23 = null, s_14 = null):
			var d_11 = J.fcall(dayOf_1, [k_23, s_14])
			J.fcall(ok_7, [d_11, ((("a day of " + J.s(k_23)) + " in ") + J.s(s_14))])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = d_11
			else: J.sk(L_GameData.S, "day", d_11)
			return d_11
		var at_3 = _f457
		var _f458 = func(s_15 = null):
			return J.fcall(at_3, ["clear", s_15])
		var clearIn = _f458
		var _f459 = func(f_2 = null):
			var a_12 = J.fcall(f_2, [])
			L_GameWx.WX_ON = false
			var b_15 = J.fcall(f_2, [])
			L_GameWx.WX_ON = true
			return [a_12, b_15]
		var both = _f459
	J.fcall(_f451, [])
	var _f503 = func():
		var _d504 = J.g(J.builtin("window"), "LOTD_T")
		var test_8 = (_d504.get("test") if _d504 is Dictionary else J.g(_d504, "test"))
		var ok_8 = (_d504.get("ok") if _d504 is Dictionary else J.g(_d504, "ok"))
		var eq_8 = (_d504.get("eq") if _d504 is Dictionary else J.g(_d504, "eq"))
		var near_3 = (_d504.get("near") if _d504 is Dictionary else J.g(_d504, "near"))
		var fresh_8 = (_d504.get("fresh") if _d504 is Dictionary else J.g(_d504, "fresh"))
		var mkMinion_4 = (_d504.get("mkMinion") if _d504 is Dictionary else J.g(_d504, "mkMinion"))
		var _fix_1 = (_d504.get("fix") if _d504 is Dictionary else J.g(_d504, "fix"))
		var _f505 = func(c_20 = null):
			L_GamePhyl.PHYL_ON = true
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", c_20)
		var phyl = _f505
		var form = [null]
		var _f506 = func(k_25 = null, st = null):
			L_GamePhyl.PHYL_ON = true
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl", (J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl")) else {"cr": 0.0}))
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "form", {"k": k_25, "st": st})
		form[0] = _f506
		var _f507 = func():
			var _f508 = func():
				J.fcall(fresh_8, [20.0])
				L_GameScars.SCAR_ON = true
				var r_19 = {"blow": {"n": "Gutter-Tooth"}, "enemies": [{"name": "Gutter-Tooth", "nem": 41.0}]}
				var x_21 = L_GameMarks.mkScarNem(r_19, "hunted")
				J.fcall(eq_8, [(x_21.get("nem") if x_21 is Dictionary else J.g(x_21, "nem")), 41.0])
				J.fcall(eq_8, [(x_21.get("nn") if x_21 is Dictionary else J.g(x_21, "nn")), "Gutter-Tooth"])
				J.fcall(eq_8, [L_GameMarks.mkScarNem(r_19, "battered"), null])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars", [J.call_static("Object", "assign", [{"k": "hunted", "deep": 0.0, "rit": 0.0, "day": 1.0}, x_21])])
				J.fcall(eq_8, [L_GameMarks.scarName(J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"), 0.0)), "Gutter-Tooth's Bite"])
				J.fcall(ok_8, [(J.length_(L_GameScars.scarSide(J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"), 0.0), "bane")) > 0.0)])
				L_GameMarks.mkNemScarHeal({"id": 7.0, "name": "Other"}, null)
				J.fcall(ok_8, [(not J.t(J.g(J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"), 0.0), "av"))), "another nemesis"])
				L_GameMarks.mkNemScarHeal({"id": 41.0, "name": "Gutter-Tooth"}, null)
				J.fcall(eq_8, [J.g(J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"), 0.0), "av"), 1.0])
				J.fcall(eq_8, [J.length_(L_GameScars.scarSide(J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"), 0.0), "bane")), 0.0])
				J.fcall(ok_8, [(J.length_(L_GameScars.scarSide(J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"), 0.0), "boon")) > 0.0)])
				var o_18 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq_8, [J.g(J.gi(J.g((o_18.get("player") if o_18 is Dictionary else J.g(o_18, "player")), "scars"), 0.0), "nem"), 41.0])
				J.fcall(eq_8, [J.g(J.gi(J.g((o_18.get("player") if o_18 is Dictionary else J.g(o_18, "player")), "scars"), 0.0), "av"), 1.0])
				J.fcall(eq_8, [J.g(J.gi(J.g((o_18.get("player") if o_18 is Dictionary else J.g(o_18, "player")), "scars"), 0.0), "nn"), "Gutter-Tooth"])
				L_GameMarks.MARKS_ON = false
				var _xs509 = J.exc_save()
				J.fcall(eq_8, [L_GameMarks.mkScarNem(r_19, "hunted"), null])
				pass
				L_GameMarks.MARKS_ON = true
				J.exc_restore(_xs509)
			var _f510 = func():
				J.fcall(fresh_8, [20.0])
				var m_19 = J.fcall(mkMinion_4, [{"lvl": 10.0}])
				if L_GameData.S is Dictionary: L_GameData.S["reserve"] = [m_19]
				else: J.sk(L_GameData.S, "reserve", [m_19])
				var _f511 = func(x_22 = null):
					return (not J.eq(x_22, m_19))
				if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f511)
				else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f511))
				var hp0 = (m_19.get("maxHp") if m_19 is Dictionary else J.g(m_19, "maxHp"))
				var at0 = (m_19.get("atk") if m_19 is Dictionary else J.g(m_19, "atk"))
				L_GameMarks.mkPitScars({"mine": [{"uid": (m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid")), "hp": 0.0}]}, [(m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid"))])
				J.fcall(eq_8, [(m_19.get("pitScar") if m_19 is Dictionary else J.g(m_19, "pitScar")), 1.0])
				J.fcall(ok_8, [(J.gt((m_19.get("atk") if m_19 is Dictionary else J.g(m_19, "atk")), at0) if J.t(J.lt((m_19.get("maxHp") if m_19 is Dictionary else J.g(m_19, "maxHp")), hp0)) else J.lt((m_19.get("maxHp") if m_19 is Dictionary else J.g(m_19, "maxHp")), hp0)), ((((((("hp " + J.s(hp0)) + "→") + J.s((m_19.get("maxHp") if m_19 is Dictionary else J.g(m_19, "maxHp")))) + ", atk ") + J.s(at0)) + "→") + J.s((m_19.get("atk") if m_19 is Dictionary else J.g(m_19, "atk"))))])
				J.fcall(eq_8, [L_GameMarks.mkPitScarK(m_19, "atk"), 1.1])
				J.fcall(eq_8, [L_GameMarks.mkPitScarK(m_19, "hp"), 0.95])
				L_GameMarks.mkPitScars({"mine": [{"uid": (m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid")), "hp": 5.0}]}, [(m_19.get("uid") if m_19 is Dictionary else J.g(m_19, "uid"))])
				J.fcall(eq_8, [L_GamePlayer.T_("mkPitScars"), 1.0])
				var o_19 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq_8, [J.g(J.gi((o_19.get("reserve") if o_19 is Dictionary else J.g(o_19, "reserve")), 0.0), "pitScar"), 1.0])
			return J.fcall(J.get_global("steps"), [["a nemesis's scar is named for it, and its bane goes when the nemesis falls (only that one)", _f508], ["a fighter that falls in a bout carries a Pit scar (-5% HP, +10% damage), once, never a construct", _f510]])
		J.fcall(test_8, ["Marks: a nemesis's scar is named for it, and its bane goes when the nemesis falls (only that one) (and 1 more)", _f507])
		var _f512 = func():
			var _f513 = func():
				J.fcall(fresh_8, [20.0])
				J.fcall(phyl, [20.0])
				J.fcall(eq_8, [L_GameMarks.mkPitFear(), 1.0])
				J.fcall(eq_8, [L_GameMarks.mkSpirit(), 0.0])
				J.fcall(eq_8, [L_GameMarks.mkCryptGap(), 0.0])
				J.fcall(eq_8, [L_GameMarks.mkHaul(), 1.0])
				var a_14 = {"t": "devout", "loy": 50.0}
				var b_17 = {"t": "cruel", "loy": 50.0}
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 8.0
				else: J.sk(L_GameData.S, "day", 8.0)
				L_GameMarks.mkApprWeek(a_14)
				J.fcall(eq_8, [(a_14.get("loy") if a_14 is Dictionary else J.g(a_14, "loy")), 50.0, "Clean: nothing"])
				J.fcall(phyl, [30.0])
				L_GameMarks.mkApprWeek(a_14)
				L_GameMarks.mkApprWeek(b_17)
				J.fcall(eq_8, [(a_14.get("loy") if a_14 is Dictionary else J.g(a_14, "loy")), 49.0])
				J.fcall(eq_8, [(b_17.get("loy") if b_17 is Dictionary else J.g(b_17, "loy")), 51.0])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 9.0
				else: J.sk(L_GameData.S, "day", 9.0)
				L_GameMarks.mkApprWeek(a_14)
				J.fcall(eq_8, [(a_14.get("loy") if a_14 is Dictionary else J.g(a_14, "loy")), 49.0, "once a week"])
				J.fcall(phyl, [55.0])
				J.fcall(near_3, [L_GameMarks.mkPitFear(), 0.95, 1.0e-9])
				J.fcall(near_3, [L_GameMarks.mkTourGold(), 0.75, 1.0e-9])
				J.fcall(near_3, [L_GameMarks.mkSpirit(), 0.05, 1.0e-9])
				J.fcall(eq_8, [L_GameMarks.mkCryptGap(), 0.0])
				J.fcall(phyl, [80.0])
				J.fcall(eq_8, [L_GameMarks.mkCryptGap(), 1.0])
				J.fcall(near_3, [L_GameMarks.mkHaul(), 1.1, 1.0e-9])
				var n_27 = {"k": 1.0}
				L_GameMarks.mkNamedArch(n_27)
				J.fcall(ok_8, [(not J.t((n_27.get("arch") if n_27 is Dictionary else J.g(n_27, "arch"))))])
				J.fcall(phyl, [100.0])
				L_GameMarks.mkNamedArch(n_27)
				J.fcall(eq_8, [(n_27.get("arch") if n_27 is Dictionary else J.g(n_27, "arch")), 1.0])
				L_GamePhyl.PHYL_ON = false
				J.fcall(eq_8, [L_GameMarks.mkHaul(), 1.0])
			var _f514 = func():
				J.fcall(fresh_8, [20.0])
				J.fcall(eq_8, [L_GameMarks.mkTrapK(), 1.0])
				J.fcall(form[0], ["lich", 1.0])
				J.fcall(eq_8, [L_GameMarks.mkTrapK(), L_GameMarks.MK_LICH_TRAP])
				J.fcall(eq_8, [L_GameMarks.mkStudy(), 0.0])
				J.fcall(form[0], ["lich", 2.0])
				J.fcall(eq_8, [L_GameMarks.mkStudy(), 1.0])
				J.fcall(form[0], ["blood", 1.0])
				J.fcall(eq_8, [L_GameMarks.mkLeech(), L_GameMarks.MK_BLOOD_LEECH])
				J.fcall(eq_8, [L_GameMarks.mkTrapK(), 1.0])
				J.fcall(form[0], ["colossus", 1.0])
				J.fcall(eq_8, [L_GameMarks.mkConsG(), L_GameMarks.MK_COLOSSUS_G])
				J.fcall(form[0], ["saint", 1.0])
				J.fcall(ok_8, [(not J.t(L_GameMarks.mkSaintLine()))])
				if L_GameData.S is Dictionary: L_GameData.S["appr"] = [{"n": "A", "loy": 10.0, "t": "bookish"}]
				else: J.sk(L_GameData.S, "appr", [{"n": "A", "loy": 10.0, "t": "bookish"}])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				L_GameMarks.mkSaintDay()
				J.fcall(eq_8, [J.g(J.gi((L_GameData.S.get("appr") if L_GameData.S is Dictionary else J.g(L_GameData.S, "appr")), 0.0), "loy"), 11.0])
				J.fcall(form[0], ["saint", 2.0])
				J.fcall(ok_8, [L_GameMarks.mkSaintLine()])
				J.fcall(form[0], ["herald", 1.0])
				if L_GameData.S is Dictionary: L_GameData.S["garden"] = [{"c": {"name": "Tunnel Rat"}, "d": 10.0, "f": {}}]
				else: J.sk(L_GameData.S, "garden", [{"c": {"name": "Tunnel Rat"}, "d": 10.0, "f": {}}])
				L_GameMarks.mkHeraldDawn()
				J.fcall(eq_8, [J.g(J.gi((L_GameData.S.get("garden") if L_GameData.S is Dictionary else J.g(L_GameData.S, "garden")), 0.0), "d"), 9.0])
				J.fcall(form[0], ["lich", 1.0])
				L_GameMarks.mkHeraldDawn()
				J.fcall(eq_8, [J.g(J.gi((L_GameData.S.get("garden") if L_GameData.S is Dictionary else J.g(L_GameData.S, "garden")), 0.0), "d"), 9.0])
				var mine_1 = [{"n": "a", "side": "p", "j": 0.0, "role": "vanguard", "hp": 500.0, "maxHp": 1000.0, "atk": 50.0}]
				var foes_1 = [{"n": "b", "side": "f", "j": 0.0, "role": "vanguard", "hp": 2000.0, "maxHp": 2000.0, "atk": 1.0}]
				J.fcall(form[0], ["blood", 1.0])
				var r_20 = L_GamePit.pitSim(mine_1, foes_1, "", 3.0)
				J.fcall(ok_8, [J.gt(J.g(J.gi((r_20.get("mine") if r_20 is Dictionary else J.g(r_20, "mine")), 0.0), "hp"), 500.0), ("drinks: " + J.s(J.g(J.gi((r_20.get("mine") if r_20 is Dictionary else J.g(r_20, "mine")), 0.0), "hp")))])
			return J.fcall(J.get_global("steps"), [["each corruption band reaches its spoke from its band up, and not below", _f513], ["each form changes its place outside combat, at its stage, only in that form", _f514]])
		J.fcall(test_8, ["Marks: each corruption band reaches its spoke from its band up, and not below; each form changes its place outside combat, at its stage, only in that form", _f512])
		var _f515 = func():
			J.fcall(fresh_8, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["runes"] = []
			else: J.sk(L_GameData.S, "runes", [])
			L_GameMarks.mkRuneGift(null, "test", 1.0)
			J.fcall(eq_8, [J.length_((L_GameData.S.get("runes") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runes"))), 1.0])
			J.fcall(eq_8, [L_GamePlayer.T_("mkRunes"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["runes"] = J.mc_slice(L_GameBuilds.RUNE_IDS)
			else: J.sk(L_GameData.S, "runes", J.mc_slice(L_GameBuilds.RUNE_IDS))
			var d0_3 = ((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)
			L_GameResearch.RESEARCH_ON = true
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"library": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"library": 1.0}]))
			var rp0 = J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0)
			L_GameMarks.mkRuneGift(null, "dup", 2.0)
			J.fcall(eq_8, [(J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0) - J.n(rp0)), L_GameMarks.MK_RUNE_RP])
			J.fcall(eq_8, [((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), d0_3])
			J.fcall(ok_8, [L_GameMarks.mkRuneTo("dust")])
			L_GameMarks.mkRuneGift(null, "dup", 3.0)
			J.fcall(eq_8, [(J.n(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)) - J.n(d0_3)), L_GameData.RUNE_DUST])
			J.fcall(eq_8, [J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "runeTo"), "dust"])
			J.fcall(ok_8, [L_GameMarks.mkRuneTo("rp")])
			J.fcall(ok_8, [(not J.has_key(L_GameData.S, "runeTo"))])
			J.fcall(ok_8, [(not J.t(L_GameMarks.mkRuneTo("x")))])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_8, [J.mc_test(_RE61, L_GameMarks.mkRuneBtn())])
		J.fcall(test_8, ["Marks: runes from the tournament, the delvers and arch-nemeses; a duplicate becomes research points at the Library", _f515])
	J.fcall(_f503, [])

static var _RE1 = J.re("crumbled back into the earth", "")
static var _RE2 = J.re("class=\"v-fog\"", "")
static var _RE3 = J.re("Bodies from the valley", "")
static var _RE4 = J.re("data-a=\"vraise\" data-k=\"0\"", "")
static var _RE5 = J.re("<", "")
static var _RE6 = J.re("<svg class=\"vmap\"", "")
static var _RE7 = J.re("data-a=\"vnode\" data-k=\"g0\"", "")
static var _RE10 = J.re("Watches ", "")
static var _RE11 = J.re("You stand at", "")
static var _RE12 = J.re("data-a=\"vsite\" data-k=\"gy0\"", "")
static var _RE14 = J.re("dragged out of the Wolf Den", "")
static var _RE15 = J.re("Wolf Den", "")
static var _RE16 = J.re("until dawn", "")
static var _RE17 = J.re("On the road", "")
static var _RE18 = J.re("data-a=\"venc\"", "")
static var _RE19 = J.re("Valley map<\\/button>", "")
static var _RE20 = J.re("data-a=\"vscout\"", "")
static var _RE21 = J.re("Grubjaw, Lv", "")
static var _RE22 = J.re("v-siege", "")
static var _RE23 = J.re("class=\"v-siege\"", "")
static var _RE24 = J.re("class=\"v-squad\"", "")
static var _RE25 = J.re("Greyhollow: your standing is now Friendly \\(a test\\)", "")
static var _RE26 = J.re("One a week", "")
static var _RE27 = J.re("Profane", "")
static var _RE28 = J.re("paid today", "")
static var _RE29 = J.re("cart reaches Miller's Ford", "")
static var _RE30 = J.re("Inquisition hears", "")
static var _RE31 = J.re("swears to ride with you", "")
static var _RE32 = J.re("Ashmouth, who .+ bars the road at The Crossroads", "")
static var _RE33 = J.re("led them and fell: avenged", "")
static var _RE34 = J.re("Farmhands of Miller's Ford came in the night", "")
static var _RE35 = J.re("one more foe", "")
static var _RE36 = J.re("one foe short", "")
static var _RE37 = J.re("held a room of the crypt", "")
static var _RE38 = J.re("in the Pit", "")
static var _RE39 = J.re("expedition to the|beaten back", "")
static var _RE42 = J.re("Your apprentice Fenn speaks for you here", "")
static var _RE43 = J.re("Ashmouth, Lv \\+1 \\(on the road\\)", "")
static var _RE44 = J.re("class=\"v-nem-n\"", "")
static var _RE45 = J.re("Nemeses on the road", "")
static var _RE46 = J.re("Village bands", "")
static var _RE47 = J.re("Home village", "")
static var _RE48 = J.re("The valley's people", "")
static var _RE49 = J.re("fights beside you for Miller's Ford", "")
static var _RE50 = J.re("shamed Miller's Ford's champion", "")
static var _RE51 = J.re("wins this one", "")
static var _RE52 = J.re("dies in the sand", "")
static var _RE54 = J.re("You know its trick now", "")
static var _RE55 = J.re("loved the spectacle", "")
static var _RE56 = J.re("saw your strength", "")
static var _RE57 = J.re("in every house", "")
static var _RE58 = J.re("for 19\\b", "")
static var _RE59 = J.re("for 15\\b", "")
static var _RE60 = J.re("research point", "")
static var _RE61 = J.re("data-a=\"runeto\"", "")
