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
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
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
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs5)
		var tr = _f4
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
				var _t11 = ((not J.eq(J.fcall(tr, [J.g(J.gi(L_GameGateRules.MODS, k), "name")]), J.g(J.gi(L_GameGateRules.MODS, k), "name"))) if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else _t10)
				return J.fcall(ok, [((not J.eq(J.fcall(tr, [J.g(J.gi(L_GameGateRules.MODS, k), "desc")]), J.g(J.gi(L_GameGateRules.MODS, k), "desc"))) if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else _t11), k])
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
			var plain = J.fcall(_f13, [])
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
				J.fcall(ok, [(not J.eq(J.fcall(tr, [J.g(J.gi(L_GameGateRules.OMENS, k_1), "name")]), J.g(J.gi(L_GameGateRules.OMENS, k_1), "name")))])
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
				return J.fcall(ok, [(not J.eq(J.fcall(tr, [m_2]), m_2)), ("Turkish: " + J.s(m_2))])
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
					return J.fcall(ok, [(not J.eq(J.fcall(tr, [s_1]), s_1)), ((J.s(k_2) + ": ") + J.s(s_1))])
				J.mc_forEach(J.mc_concat([(E_.get("name") if E_ is Dictionary else J.g(E_, "name")), J.g(E_, "text")], J.mc_map(J.g(E_, "opts"), _f38)), _f39)
			J.mc_forEach(L_GameValley.VEV_IDS, _f37)
		J.fcall(test, ["Valley events: all ten resolve, each choice does what it says, and every outcome reads in Turkish", _f20])
		var _f40 = func():
			var _f41 = func(id_3 = null, ch_1 = null, di_3 = null):
				var r_3 = J.fcall(scene_, [id_3, di_3])
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				if L_GameData.S is Dictionary: L_GameData.S["chains"] = ((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")) if J.t((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains"))) else {})
				else: J.sk(L_GameData.S, "chains", ((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains")) if J.t((L_GameData.S.get("chains") if L_GameData.S is Dictionary else J.g(L_GameData.S, "chains"))) else {}))
				return r_3
			var step = _f41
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
					J.fcall(ok, [(not J.eq(J.fcall(tr, [m_4]), m_4)), ("Turkish: " + J.s(m_4))])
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
		var _f57 = func():
			for _it58 in J.iter(L_GameMap.VALLEY_ROADS):
				var a_1 = (_it58[0] if _it58 is Array and _it58.size() > 0 else J.gi(_it58, 0.0))
				var b_1 = (_it58[1] if _it58 is Array and _it58.size() > 1 else J.gi(_it58, 1.0))
				var n = (_it58[2] if _it58 is Array and _it58.size() > 2 else J.gi(_it58, 2.0))
				J.fcall(ok_1, [(J.gi(L_GameMap.VALLEY_NODES, b_1) if J.t(J.gi(L_GameMap.VALLEY_NODES, a_1)) else J.gi(L_GameMap.VALLEY_NODES, a_1)), ((J.s(a_1) + "-") + J.s(b_1))])
				J.fcall(ok_1, [(J.le(n, 3.0) if J.t(J.ge(n, 1.0)) else J.ge(n, 1.0)), ("steps " + J.s(n))])
				pass
			for id_5 in J.iter(L_GameMap.MAP_IDS):
				J.fcall(ok_1, [J.is_finite_(L_GameMap.mapDist("T", id_5)), ("reachable " + J.s(id_5))])
				var n_1 = J.gi(L_GameMap.VALLEY_NODES, id_5)
				var _t59 = (J.le((n_1.get("x") if n_1 is Dictionary else J.g(n_1, "x")), 100.0) if J.t(J.ge((n_1.get("x") if n_1 is Dictionary else J.g(n_1, "x")), 0.0)) else J.ge((n_1.get("x") if n_1 is Dictionary else J.g(n_1, "x")), 0.0))
				J.fcall(ok_1, [(J.le(J.add((n_1.get("y") if n_1 is Dictionary else J.g(n_1, "y")), 6.4), 84.0) if J.t((J.ge((n_1.get("y") if n_1 is Dictionary else J.g(n_1, "y")), 0.0) if (_t59 is Array or _t59 is Dictionary or (_t59 and _t59 == _t59)) else _t59)) else (J.ge((n_1.get("y") if n_1 is Dictionary else J.g(n_1, "y")), 0.0) if (_t59 is Array or _t59 is Dictionary or (_t59 and _t59 == _t59)) else _t59)), ("on the vellum " + J.s(id_5))])
				J.fcall(ok_1, [J.gi(L_UiMap.MAP_GLYPH, (n_1.get("k") if n_1 is Dictionary else J.g(n_1, "k"))), ("glyph " + J.s(id_5))])
				pass
			var i_2 = 0.0
			var _first60 = true
			while true:
				if not _first60:
					i_2 = J.n(i_2) + 1.0
					pass
				_first60 = false
				if not (J.lt(i_2, L_GameData.GATE_N)):
					break
				J.fcall(eq_1, [J.g(J.gi(L_GameMap.VALLEY_NODES, L_GameMap.gateNode(i_2)), "g"), i_2])
				pass
			J.fcall(eq_1, [L_GameMap.mapDist("T", "T"), 0.0])
			J.fcall(eq_1, [L_GameMap.mapDist("T", "g0"), 1.0])
			J.fcall(eq_1, [L_GameMap.mapDist("g0", "g1"), 1.0])
			J.fcall(eq_1, [L_GameMap.mapDist("T", "nope"), INF])
		J.fcall(test_1, ["Valley: the roads and nodes are whole: every node is reachable, every road joins two nodes, every gate has a node", _f57])
		var _f61 = func():
			J.fcall(fresh_1, [30.0])
			J.fcall(town, [])
			J.fcall(clr[0], [{"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0}])
			L_GameMap.mapSt()
			J.fcall(eq_1, [L_GameMap.mapPos(), "T"])
			L_GameRuns.startRun(0.0)
			J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
			J.fcall(eq_1, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos"), "g0"])
			J.fcall(eq_1, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st"), 1.0])
			J.fcall(eq_1, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), (J.n(L_GameData.WATCHES) - 1.0), "one step: no watch for the walk"])
			J.fcall(town, [])
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "g0")
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 0.0)
			L_GameRuns.startRun(0.0)
			J.fcall(eq_1, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st"), 0.0, "from where you stand: free"])
			J.fcall(eq_1, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), (J.n(L_GameData.WATCHES) - 1.0)])
			J.fcall(town, [])
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 2.0)
			var w = (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))
			L_GameRuns.startRun(3.0)
			J.fcall(eq_1, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos"), "g3"])
			J.fcall(eq_1, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st"), 1.0, "2 + 2 steps = a watch and 1 over"])
			J.fcall(eq_1, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), (J.n(w) - 2.0), "a watch for the walk and one for the run"])
			J.fcall(eq_1, [L_GamePlayer.T_("mapW"), 1.0])
			J.fcall(eq_1, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "steps"), 3.0, "steps kept"])
		J.fcall(test_1, [(("Valley: a run from where you stand is free; elsewhere the walk is paid in steps, every " + J.s(L_GameMap.MAP_STEP)) + " a watch; you then stand at the gate"), _f61])
		var _f62 = func():
			var _f63 = func():
				J.fcall(fresh_1, [30.0])
				J.fcall(town, [])
				J.fcall(clr[0], [{"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0}])
				L_GameMap.mapSt()
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 1.0
				else: J.sk(L_GameData.S, "watches", 1.0)
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 2.0)
				J.fcall(ok_1, [(not J.t(L_GameMap.mapCan("g3"))), "too far"])
				L_GameRuns.startRun(3.0)
				J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town", "refused"])
				J.fcall(eq_1, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos"), "T"])
				J.fcall(eq_1, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0])
				J.fcall(ok_1, [L_GameMap.mapCan("T"), "standing still is free"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
				else: J.sk(L_UiIcons.ui, "gsub", "valley")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["vsel"] = "g3"
				else: J.sk(L_UiIcons.ui, "vsel", "g3")
				var h_1 = J.fcall(renderAll_1, ["far"])
				J.fcall(ok_1, [J.mc_test(_RE0, h_1), "the Enter button is shut"])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
				else: J.sk(L_GameData.S, "watches", 0.0)
				J.fcall(ok_1, [(not J.t(L_GameMap.mapCan("g0"))), "no watches, no walk"])
			var _f64 = func():
				J.fcall(fresh_1, [30.0])
				J.fcall(town, [])
				L_GameMap.mapSt()
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "g3")
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 2.0)
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies", [{"c": {"name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 3.0, "hf": 1.0, "af": 1.0, "old": 1.0}, "s": "gy0"}])
				L_GamePlayer.restDay()
				J.fcall(eq_1, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos"), "T"])
				J.fcall(eq_1, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st"), 0.0])
				J.fcall(eq_1, [J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")), 0.0])
				var _f65 = func(n_2 = null):
					return J.mc_test(_RE1, (n_2.get("m") if n_2 is Dictionary else J.g(n_2, "m")))
				J.fcall(ok_1, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f65), "told"])
			var _f66 = func():
				J.fcall(fresh_1, [1.0])
				var _f67 = func(id_6 = null):
					return J.fcall(ok_1, [L_GameMap.mapSeen(id_6), id_6])
				J.mc_forEach(["T", "g0", "g1"], _f67)
				J.fcall(ok_1, [(not J.t(L_GameMap.mapSeen("g6"))), "the last gate hidden"])
				J.fcall(ok_1, [(not J.t(L_GameMap.mapSeen("gy1"))), "Lych Hill hidden"])
				J.fcall(ok_1, [(not J.t(L_GameMap.mapSeen("tw"))), "the Tower hidden"])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				J.fcall(ok_1, [(not J.t(L_GameMap.mapCan("g6"))), "an unseen node cannot be walked to"])
				J.fcall(clr[0], [{"1": 1.0}])
				J.fcall(ok_1, [L_GameMap.mapSeen("gy1"), "next to a cleared gate"])
				J.fcall(ok_1, [L_GameMap.mapSeen("bf0")])
				J.fcall(ok_1, [L_GameMap.mapSeen("g6"), "the gate beyond a cleared one"])
				J.fcall(clr[0], [{}])
				J.fcall(setLvl_1, [J.g((L_GameData.RK[6] if L_GameData.RK is Array and L_GameData.RK.size() > 6 else J.gi(L_GameData.RK, 6.0)), "unlock")])
				J.fcall(ok_1, [J.eq(L_GameMap.mapSeen("g6"), (not J.t(L_GameAbbey.gateLocked(6.0)))), "an open gate"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
				else: J.sk(L_UiIcons.ui, "gsub", "valley")
				var h_2 = J.fcall(renderAll_1, ["fog"])
				var _t68 = J.mc_test(_RE2, h_2)
				J.fcall(ok_1, [(_t68 if (_t68 is Array or _t68 is Dictionary or (_t68 and _t68 == _t68)) else J.mc_every(L_GameMap.MAP_IDS, J.fv(L_GameMap.mapSeen))), "smudges for the unknown"])
			return J.fcall(J.get_global("steps"), [["a walk that would leave no watch for the run is refused, and the gate card says so", _f63], ["at dawn you are pulled home; the steps and the dug bodies go", _f64], ["fog: the town and the first gates from the start; an open gate, the Tower and the neighbours of a cleared gate later", _f66]])
		J.fcall(test_1, ["Valley: a walk that would leave no watch for the run is refused, and the gate card says so (and 2 more)", _f62])
		var _f69 = func():
			J.fcall(fresh_1, [20.0])
			J.fcall(town, [])
			J.fcall(clr[0], [{"0": 1.0}])
			L_GameMap.mapSt()
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "g0")
			var _t70 = L_GameMap.mapSeen("gy0")
			J.fcall(ok_1, [(L_GameMap.siteReady("gy0") if (_t70 is Array or _t70 is Dictionary or (_t70 and _t70 == _t70)) else _t70)])
			var b_2 = L_GameMap.siteVisit("gy0")
			J.fcall(ok_1, [(J.le((float(b_2.size()) if b_2 is Array else J.length_(b_2)), (L_GameMap.MAP_GY_N[1] if L_GameMap.MAP_GY_N is Array and L_GameMap.MAP_GY_N.size() > 1 else J.gi(L_GameMap.MAP_GY_N, 1.0))) if J.t((J.ge((float(b_2.size()) if b_2 is Array else J.length_(b_2)), (L_GameMap.MAP_GY_N[0] if L_GameMap.MAP_GY_N is Array and L_GameMap.MAP_GY_N.size() > 0 else J.gi(L_GameMap.MAP_GY_N, 0.0))) if (b_2 is Array or b_2 is Dictionary or (b_2 and b_2 == b_2)) else b_2)) else (J.ge((float(b_2.size()) if b_2 is Array else J.length_(b_2)), (L_GameMap.MAP_GY_N[0] if L_GameMap.MAP_GY_N is Array and L_GameMap.MAP_GY_N.size() > 0 else J.gi(L_GameMap.MAP_GY_N, 0.0))) if (b_2 is Array or b_2 is Dictionary or (b_2 and b_2 == b_2)) else b_2)), ("bodies: " + J.s(((float(b_2.size()) if b_2 is Array else J.length_(b_2)) if (b_2 is Array or b_2 is Dictionary or (b_2 and b_2 == b_2)) else b_2)))])
			J.fcall(eq_1, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos"), "gy0"])
			J.fcall(eq_1, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st"), 1.0])
			var g_1 = L_GameMap.nearGate("gy0")
			var _f71 = func(c_6 = null):
				var _f72 = func(m_5 = null):
					return J.eq((m_5[0] if m_5 is Array and m_5.size() > 0 else J.gi(m_5, 0.0)), (c_6.get("name") if c_6 is Dictionary else J.g(c_6, "name")))
				return (J.mc_some(J.g(J.gi(L_GameData.DUNGEONS, g_1), "mobs"), _f72) if J.t((c_6.get("old") if c_6 is Dictionary else J.g(c_6, "old"))) else (c_6.get("old") if c_6 is Dictionary else J.g(c_6, "old")))
			J.fcall(ok_1, [J.mc_every(b_2, _f71), "the nearest gate's kinds"])
			J.fcall(eq_1, [L_GameMap.siteRest("gy0"), L_GameMap.MAP_GY_REST])
			J.fcall(ok_1, [(not J.t(L_GameMap.siteReady("gy0")))])
			J.fcall(eq_1, [L_GameMap.siteVisit("gy0"), null, "resting"])
			var c_7 = J.call_static("Object", "assign", [{}, (b_2[0] if b_2 is Array and b_2.size() > 0 else J.gi(b_2, 0.0))])
			var plain_1 = J.call_static("Object", "assign", [{}, c_7])
			J.del(plain_1, "old")
			J.fcall(eq_1, [L_GameMap.mapRaise(c_7), (-J.n(L_GameMap.MAP_OLD))])
			J.fcall(eq_1, [L_GameMap.mapRaise(plain_1), 0.0])
			var _o73 = L_GameData.S
			var _t74 = J.add((_o73.get("day") if _o73 is Dictionary else J.g(_o73, "day")), L_GameMap.MAP_GY_REST)
			if _o73 is Dictionary: _o73["day"] = _t74
			else: J.sk(_o73, "day", _t74)
			J.fcall(ok_1, [L_GameMap.siteReady("gy0"), "rested"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
			else: J.sk(L_UiIcons.ui, "gsub", "valley")
			var h_3 = J.fcall(renderAll_1, ["dug"])
			var _t75 = J.mc_test(_RE3, h_3)
			J.fcall(ok_1, [(J.mc_test(_RE4, h_3) if (_t75 is Array or _t75 is Dictionary or (_t75 and _t75 == _t75)) else _t75), "the dug list"])
			var n_3 = J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
			var k_3 = J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies"))
			var mana = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana")
			var r_5 = L_GameMap.siteRaise(0.0)
			J.fcall(ok_1, [r_5, "tried"])
			J.fcall(eq_1, [J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")), (J.n(k_3) - 1.0)])
			J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), mana, "no mana"])
			J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
			J.fcall(eq_1, [(L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), null])
			if J.t((r_5.get("ok") if r_5 is Dictionary else J.g(r_5, "ok"))):
				J.fcall(eq_1, [J.ge((J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + (0.0 if J.t(J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))) else 0.0)), n_3), true])
				pass
			J.fcall(invariants_1, ["dig"])
		J.fcall(test_1, [(((("Valley: a graveyard gives old bodies of the nearest gate, " + J.s(L_GameMap.MAP_OLD)) + "% harder to raise, then rests ") + J.s(L_GameMap.MAP_GY_REST)) + " days"), _f69])
		var _f76 = func():
			J.fcall(fresh_1, [20.0])
			J.fcall(town, [])
			J.fcall(clr[0], [{"1": 1.0}])
			L_GameMap.mapSt()
			J.fcall(ok_1, [(not J.t(L_GameMap.siteReady("bf0"))), "empty before a siege"])
			L_GameMap.mapSiege()
			J.fcall(ok_1, [L_GameMap.siteReady("bf0")])
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "g1")
			var b_3 = L_GameMap.siteVisit("bf0")
			J.fcall(ok_1, [(J.le((float(b_3.size()) if b_3 is Array else J.length_(b_3)), (L_GameMap.MAP_BF_N[1] if L_GameMap.MAP_BF_N is Array and L_GameMap.MAP_BF_N.size() > 1 else J.gi(L_GameMap.MAP_BF_N, 1.0))) if J.t((J.ge((float(b_3.size()) if b_3 is Array else J.length_(b_3)), (L_GameMap.MAP_BF_N[0] if L_GameMap.MAP_BF_N is Array and L_GameMap.MAP_BF_N.size() > 0 else J.gi(L_GameMap.MAP_BF_N, 0.0))) if (b_3 is Array or b_3 is Dictionary or (b_3 and b_3 == b_3)) else b_3)) else (J.ge((float(b_3.size()) if b_3 is Array else J.length_(b_3)), (L_GameMap.MAP_BF_N[0] if L_GameMap.MAP_BF_N is Array and L_GameMap.MAP_BF_N.size() > 0 else J.gi(L_GameMap.MAP_BF_N, 0.0))) if (b_3 is Array or b_3 is Dictionary or (b_3 and b_3 == b_3)) else b_3))])
			var _f77 = func(c_8 = null):
				return (c_8.get("fresh") if c_8 is Dictionary else J.g(c_8, "fresh"))
			J.fcall(ok_1, [J.mc_every(b_3, _f77)])
			J.fcall(eq_1, [L_GameMap.mapRaise((b_3[0] if b_3 is Array and b_3.size() > 0 else J.gi(b_3, 0.0))), L_GameMap.MAP_FRESH])
			J.fcall(ok_1, [(not J.t(L_GameMap.siteReady("bf0"))), "walked"])
			J.fcall(eq_1, [L_GamePlayer.T_("mapField"), (float(b_3.size()) if b_3 is Array else J.length_(b_3))])
		J.fcall(test_1, [(("Valley: a battlefield fills after a siege with the fallen living, " + J.s(L_GameMap.MAP_FRESH)) + "% easier to raise, once"), _f76])
		var _f78 = func():
			var _f79 = func():
				J.fcall(fresh_1, [20.0])
				J.fcall(town, [])
				J.fcall(clr[0], [{"0": 1.0}])
				L_GameMap.mapSt()
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 1.0
				else: J.sk(L_GameData.S, "watches", 1.0)
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 1.0)
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
				J.fcall(eq_1, [L_GameMap.siteVisit("gy0"), null, "2 steps with 1 over would take the last watch"])
				J.fcall(eq_1, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 2.0
				else: J.sk(L_GameData.S, "watches", 2.0)
				J.fcall(ok_1, [L_GameMap.siteVisit("gy0")])
				J.fcall(eq_1, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0])
				J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
				J.fcall(fresh_1, [20.0])
				J.fcall(town, [])
				J.fcall(clr[0], [{"0": 1.0}])
				L_GameMap.mapSt()
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
				else: J.sk(L_GameData.S, "watches", 0.0)
				J.fcall(eq_1, [L_GameMap.siteVisit("gy0"), null, "no watch, no walk"])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 1.0
				else: J.sk(L_GameData.S, "watches", 1.0)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				J.fcall(eq_1, [L_GameMap.siteVisit("gy0"), null, "only in town"])
			var _f80 = func():
				J.fcall(fresh_1, [20.0])
				J.fcall(town, [])
				J.fcall(clr[0], [{"0": 1.0}])
				L_GameMap.mapSt()
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "g0")
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 2.0)
				L_GameMap.siteVisit("gy0")
				var g_2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq_1, [J.call_static("JSON", "stringify", [(g_2.get("map") if g_2 is Dictionary else J.g(g_2, "map"))]), J.call_static("JSON", "stringify", [(L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))]), "round trip"])
				var bad = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				if bad is Dictionary: bad["map"] = {"pos": "zz", "st": 99.0, "seen": {"zz": 1.0, "g3": 1.0}, "sites": {"gy0": {"rest": "x"}, "nope": {"rest": 5.0}, "bf0": {"fresh": 1.0}}, "steps": (-4.0), "bodies": [{"c": {"name": "<b>x</b>", "base": "Tunnel Rat", "lvl": "q", "role": "king", "rankI": 99.0}, "s": "gy0"}, {"c": {"name": 1.0}, "s": "gy0"}, {"c": {"name": "a", "base": "b"}, "s": "zz"}, 5.0]}
				else: J.sk(bad, "map", {"pos": "zz", "st": 99.0, "seen": {"zz": 1.0, "g3": 1.0}, "sites": {"gy0": {"rest": "x"}, "nope": {"rest": 5.0}, "bf0": {"fresh": 1.0}}, "steps": (-4.0), "bodies": [{"c": {"name": "<b>x</b>", "base": "Tunnel Rat", "lvl": "q", "role": "king", "rankI": 99.0}, "s": "gy0"}, {"c": {"name": 1.0}, "s": "gy0"}, {"c": {"name": "a", "base": "b"}, "s": "zz"}, 5.0]})
				var m_6 = J.g(L_GamePlayer.normalizeSave(bad), "map")
				J.fcall(eq_1, [(m_6.get("pos") if m_6 is Dictionary else J.g(m_6, "pos")), "T"])
				J.fcall(ok_1, [(J.le((m_6.get("st") if m_6 is Dictionary else J.g(m_6, "st")), J.add(L_GameMap.MAP_STEP, 3.0)) if J.t(J.ge((m_6.get("st") if m_6 is Dictionary else J.g(m_6, "st")), 0.0)) else J.ge((m_6.get("st") if m_6 is Dictionary else J.g(m_6, "st")), 0.0)), "clamped to the longest day (weather and roads add steps)"])
				J.fcall(eq_1, [J.call_static("JSON", "stringify", [(m_6.get("seen") if m_6 is Dictionary else J.g(m_6, "seen"))]), "{\"g3\":true}"])
				var _t81 = ((not J.t(J.g((m_6.get("sites") if m_6 is Dictionary else J.g(m_6, "sites")), "nope"))) if J.t((not J.t(J.g((m_6.get("sites") if m_6 is Dictionary else J.g(m_6, "sites")), "gy0")))) else (not J.t(J.g((m_6.get("sites") if m_6 is Dictionary else J.g(m_6, "sites")), "gy0"))))
				J.fcall(ok_1, [(J.g(J.g((m_6.get("sites") if m_6 is Dictionary else J.g(m_6, "sites")), "bf0"), "fresh") if (_t81 is Array or _t81 is Dictionary or (_t81 and _t81 == _t81)) else _t81)])
				J.fcall(eq_1, [(m_6.get("steps") if m_6 is Dictionary else J.g(m_6, "steps")), 0.0])
				J.fcall(eq_1, [J.length_((m_6.get("bodies") if m_6 is Dictionary else J.g(m_6, "bodies"))), 1.0])
				J.fcall(ok_1, [(not J.mc_test(_RE5, J.g(J.g(J.gi((m_6.get("bodies") if m_6 is Dictionary else J.g(m_6, "bodies")), 0.0), "c"), "name"))), "name cleaned"])
				J.fcall(eq_1, [J.g(J.g(J.gi((m_6.get("bodies") if m_6 is Dictionary else J.g(m_6, "bodies")), 0.0), "c"), "lvl"), 1.0])
				J.fcall(eq_1, [J.g(J.g(J.gi((m_6.get("bodies") if m_6 is Dictionary else J.g(m_6, "bodies")), 0.0), "c"), "role"), "striker"])
				J.fcall(ok_1, [J.lt(J.g(J.g(J.gi((m_6.get("bodies") if m_6 is Dictionary else J.g(m_6, "bodies")), 0.0), "c"), "rankI"), (float(L_GameData.RANKS.size()) if L_GameData.RANKS is Array else J.length_(L_GameData.RANKS)))])
				var old = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				J.del(old, "map")
				var _t82 = (not J.has_key(L_GamePlayer.normalizeSave(old), "map"))
				J.fcall(ok_1, [(_t82 if (_t82 is Array or _t82 is Dictionary or (_t82 and _t82 == _t82)) else J.g(L_GamePlayer.normalizeSave(old), "map")), "an old save loads"])
			return J.fcall(J.get_global("steps"), [["the walk to a site must leave a watch (a day never ends on the road); not mid-fight", _f79], ["the save keeps the map and cleans a bad one", _f80]])
		J.fcall(test_1, ["Valley: the walk to a site must leave a watch (a day never ends on the road); not mid-fight; the save keeps the map and cleans a bad one", _f78])
		var _f83 = func():
			var _f84 = func():
				J.fcall(fresh_1, [20.0])
				J.fcall(town, [])
				J.fcall(clr[0], [{"0": 1.0, "1": 1.0}])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
				else: J.sk(L_UiIcons.ui, "gsub", "valley")
				var h_4 = J.fcall(renderAll_1, ["valley"])
				J.fcall(ok_1, [J.mc_test(_RE6, h_4), "the map"])
				J.fcall(ok_1, [J.mc_test(_RE7, h_4), "places to press"])
				J.fcall(ok_1, [J.mc_test(_RE8, h_4), "the list"])
				J.fcall(ok_1, [J.mc_test(_RE9, h_4), "the \"?\" opens the Codex"])
				var _t85 = J.mc_test(_RE10, h_4)
				J.fcall(ok_1, [(J.mc_test(_RE11, h_4) if (_t85 is Array or _t85 is Dictionary or (_t85 and _t85 == _t85)) else _t85), "the plan"])
				J.mcall(L_UiInput.ACTIONS, "vnode", ["gy0"])
				J.fcall(eq_1, [(L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel")), "gy0"])
				h_4 = J.fcall(renderAll_1, ["site card"])
				J.fcall(ok_1, [J.mc_test(_RE12, h_4), "Dig"])
				J.mcall(L_UiInput.ACTIONS, "vsite", ["gy0"])
				J.fcall(ok_1, [(J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")) > 0.0)])
				J.mcall(L_UiInput.ACTIONS, "vnode", ["zz"])
				J.fcall(eq_1, [(L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel")), "gy0", "a bad node is ignored"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
				else: J.sk(L_UiIcons.ui, "gsub", "open")
				h_4 = J.fcall(renderAll_1, ["list"])
				J.fcall(ok_1, [J.mc_test(_RE13, h_4), "the list view enters gates"])
				var _f86 = func(c_9 = null):
					return J.eq((c_9[0] if c_9 is Array and c_9.size() > 0 else J.gi(c_9, 0.0)), "valley")
				J.fcall(ok_1, [J.mc_some(L_UiCodex.CODEX, _f86)])
				var cx = L_UiMap.cxValleyHTML()
				var _t87 = J.mc_includes(cx, (("Every " + J.s(L_GameMap.MAP_STEP)) + " steps"))
				J.fcall(ok_1, [(J.mc_includes(cx, (J.s(L_GameMap.MAP_GY_REST) + " days")) if (_t87 is Array or _t87 is Dictionary or (_t87 and _t87 == _t87)) else _t87), "from the constants"])
				var _f88 = func(t_1 = null):
					return J.eq((t_1.get("id") if t_1 is Dictionary else J.g(t_1, "id")), "valley")
				var _f89 = func(t_2 = null):
					return J.eq((t_2.get("id") if t_2 is Dictionary else J.g(t_2, "id")), "valley")
				var _t90 = J.mc_some(L_GameSkillsMarket.TIPS, _f88)
				J.fcall(ok_1, [(J.eq(L_GameSkillsMarket.tipKind(J.mc_find(L_GameSkillsMarket.TIPS, _f89)), "sys") if (_t90 is Array or _t90 is Dictionary or (_t90 and _t90 == _t90)) else _t90)])
			var _f91 = func():
				J.fcall(fresh_1, [30.0])
				J.fcall(town, [])
				J.fcall(clr[0], [{"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0}])
				L_GameMap.mapSt()
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 2.0)
				L_GameMap.MAP_ON = false
				var _xs92 = J.exc_save()
				J.fcall(eq_1, [L_GameMap.mapPos(), "T"])
				pass
				if J.exc == null:
					J.fcall(eq_1, [L_GameMap.tripSteps("g4"), 0.0])
					pass
					if J.exc == null:
						J.fcall(ok_1, [L_GameMap.mapCan("g4")])
						pass
						if J.exc == null:
							L_GameRuns.startRun(4.0)
							pass
							if J.exc == null:
								J.fcall(eq_1, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), (J.n(L_GameData.WATCHES) - 1.0)])
								pass
								if J.exc == null:
									J.fcall(eq_1, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st"), 2.0, "no steps"])
									pass
				L_GameMap.MAP_ON = true
				J.exc_restore(_xs92)
			return J.fcall(J.get_global("steps"), [["the view draws the map, the card and the list; the Gates list still starts every gate; the Codex page and its \"?\"", _f84], ["with the map off every road is free, as before", _f91]])
		J.fcall(test_1, ["Valley: the view draws the map, the card and the list; the Gates list still starts every gate; the Codex page and its \"?\"; with the map off every road is free, as before", _f83])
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
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs96)
		var tr_1 = _f95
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
					pass
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d0
				else: J.sk(L_GameData.S, "day", d0)
				pass
			return null
		var dayFor = _f106
		var _f108 = func():
			var _f109 = func():
				J.fcall(eq_2, [(float(L_GameMap.MAP_IDS.size()) if L_GameMap.MAP_IDS is Array else J.length_(L_GameMap.MAP_IDS)), 30.0])
				for id_10 in J.iter(L_GameMap.MAP_IDS):
					var n_4 = J.gi(L_GameMap.VALLEY_NODES, id_10)
					J.fcall(ok_2, [(J.gi(L_UiMap.KIND_NAME, (n_4.get("k") if n_4 is Dictionary else J.g(n_4, "k"))) if J.t(J.gi(L_UiMap.MAP_GLYPH, (n_4.get("k") if n_4 is Dictionary else J.g(n_4, "k")))) else J.gi(L_UiMap.MAP_GLYPH, (n_4.get("k") if n_4 is Dictionary else J.g(n_4, "k")))), ("kind " + J.s((n_4.get("k") if n_4 is Dictionary else J.g(n_4, "k"))))])
					J.fcall(ok_2, [J.is_finite_(L_GameMap.mapDist("T", id_10)), ("reachable " + J.s(id_10))])
					pass
				for k_4 in J.iter(L_GameRoads.SITE_KINDS):
					var _f110 = func(id_11 = null):
						return J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_11), "k"), k_4)
					J.fcall(ok_2, [J.mc_some(L_GameMap.MAP_IDS, _f110), ("a " + J.s(k_4))])
					pass
				var _f111 = func(id_12 = null):
					return J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_12), "k"), "shrine")
				var _f112 = func(id_13 = null):
					return J.g(J.gi(L_GameMap.VALLEY_NODES, id_13), "g")
				J.fcall(eq_2, [J.mc_join(J.mc_sort(J.mc_map(J.mc_filter(L_GameMap.MAP_IDS, _f111), _f112))), J.mc_join(J.mc_sort(J.mc_slice(L_GamePantheon.GODS)))])
				for _it113 in J.iter(L_GameMap.VALLEY_ROADS):
					var a_2 = (_it113[0] if _it113 is Array and _it113.size() > 0 else J.gi(_it113, 0.0))
					var b_4 = (_it113[1] if _it113 is Array and _it113.size() > 1 else J.gi(_it113, 1.0))
					var n_5 = (_it113[2] if _it113 is Array and _it113.size() > 2 else J.gi(_it113, 2.0))
					J.fcall(ok_2, [((not J.eq(a_2, b_4)) if J.t((J.le(n_5, 3.0) if J.t(J.ge(n_5, 1.0)) else J.ge(n_5, 1.0))) else (J.le(n_5, 3.0) if J.t(J.ge(n_5, 1.0)) else J.ge(n_5, 1.0))), ((J.s(a_2) + "-") + J.s(b_4))])
					pass
				var _f114 = func(_p0 = null):
					var a_3 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
					var b_5 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
					return J.mc_join(J.mc_sort([a_3, b_5]))
				J.fcall(eq_2, [J.g(J.new_obj("Set", [J.mc_map(L_GameMap.VALLEY_ROADS, _f114)]), "size"), (float(L_GameMap.VALLEY_ROADS.size()) if L_GameMap.VALLEY_ROADS is Array else J.length_(L_GameMap.VALLEY_ROADS)), "no road twice"])
				J.fcall(all, [])
				for id_14 in J.iter(J.mc_filter(L_GameMap.MAP_IDS, J.fv(L_GameRoads.isSite))):
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
					else: J.sk(L_UiIcons.ui, "tab", "gates")
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
					else: J.sk(L_UiIcons.ui, "gsub", "valley")
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["vsel"] = id_14
					else: J.sk(L_UiIcons.ui, "vsel", id_14)
					var h_5 = J.fcall(renderAll_2, [("site " + J.s(id_14))])
					var _t115 = J.mc_includes(h_5, ("<h3>" + J.mc_replace(L_GameMap.nodeName(id_14), J.re("'", "g"), "&#39;")))
					J.fcall(ok_2, [(_t115 if (_t115 is Array or _t115 is Dictionary or (_t115 and _t115 == _t115)) else J.mc_includes(h_5, ("<h3>" + J.s(L_GameMap.nodeName(id_14))))), ("card " + J.s(id_14))])
					pass
			var _f116 = func():
				J.fcall(all, [])
				var _f117 = func(id_15 = null):
					return (J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_15), "g"), "hon") if J.t(J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_15), "k"), "shrine")) else J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_15), "k"), "shrine"))
				var sh = J.mc_find(L_GameMap.MAP_IDS, _f117)
				J.fcall(at, [sh])
				if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": "hon", "day": 1.0, "dev": 0.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0}
				else: J.sk(L_GameData.S, "faith", {"id": "hon", "day": 1.0, "dev": 0.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0})
				var d0_1 = J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev")
				J.fcall(ok_2, [L_GameRoads.siteAct(sh, "pray"), "prayed"])
				J.fcall(ok_2, [J.gt(J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev"), d0_1), "devotion"])
				J.fcall(eq_2, [L_GameMap.siteRest(sh), (L_GameRoads.SITE_REST.get("shrine") if L_GameRoads.SITE_REST is Dictionary else J.g(L_GameRoads.SITE_REST, "shrine"))])
				J.fcall(eq_2, [L_GameRoads.siteAct(sh, "pray"), null, "resting"])
				var _f118 = func(id_16 = null):
					return (J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_16), "g"), "vesh") if J.t(J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_16), "k"), "shrine")) else J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_16), "k"), "shrine"))
				var o_4 = J.mc_find(L_GameMap.MAP_IDS, _f118)
				J.fcall(at, [o_4])
				var _f119 = func(x_3 = null):
					return J.eq((x_3.get("k") if x_3 is Dictionary else J.g(x_3, "k")), "convert")
				J.fcall(ok_2, [J.mc_some(L_GameRoads.siteOpts(o_4), _f119)])
				J.fcall(ok_2, [L_GameRoads.siteAct(o_4, "convert")])
				J.fcall(eq_2, [L_GamePantheon.faithOf(), "vesh"])
				if L_GameData.S is Dictionary: L_GameData.S["faith"] = null
				else: J.sk(L_GameData.S, "faith", null)
				var _f120 = func(id_17 = null):
					return (J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_17), "g"), "ulm") if J.t(J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_17), "k"), "shrine")) else J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_17), "k"), "shrine"))
				var u = J.mc_find(L_GameMap.MAP_IDS, _f120)
				J.fcall(at, [u])
				if J.t(L_GamePhasesTown.faithOpen()):
					J.fcall(ok_2, [L_GameRoads.siteAct(u, "swear")])
					J.fcall(eq_2, [L_GamePantheon.faithOf(), "ulm"])
					pass
				else:
					J.fcall(ok_2, [L_GameRoads.siteWhy(u, "swear"), "not yet"])
					pass
			return J.fcall(J.get_global("steps"), [["30 places; every site kind has a glyph, a name, a rest and a card; the five shrines are the five gods", _f109], ["a shrine prays to your god, swears the unsworn, converts the rest; then rests a week", _f116]])
		J.fcall(test_2, ["Roads: 30 places; every site kind has a glyph, a name, a rest and a card; the five shrines are the five gods (and 1 more)", _f108])
		var _f121 = func():
			var _f122 = func():
				J.fcall(all, [])
				var id_18 = "cr"
				J.fcall(ok_2, [(J.fcall(dayFor, [id_18, "pedlar"]) != null)])
				J.fcall(at, [id_18])
				var k_5 = L_GameRoads.crossPot(id_18)
				J.si((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_5, 0.0)
				J.fcall(ok_2, [L_GameRoads.siteAct(id_18, "pedlar"), "bought"])
				J.fcall(eq_2, [J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_5), 1.0])
				J.fcall(ok_2, [(J.fcall(dayFor, [id_18, "bounty"]) != null)])
				J.fcall(at, [id_18])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 5.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 5.0})
				var g_3 = J.g(L_GameData.S, "gold")
				J.fcall(ok_2, [L_GameRoads.siteAct(id_18, "bounty")])
				J.fcall(eq_2, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat"), (5.0 - J.n(L_GameRoads.BOUNTY_TRO))])
				J.fcall(ok_2, [J.gt(J.g(L_GameData.S, "gold"), g_3)])
				J.fcall(ok_2, [(J.fcall(dayFor, [id_18, "stranger"]) != null)])
				J.fcall(at, [id_18])
				J.fcall(ok_2, [L_GameRoads.siteAct(id_18, "raven")])
				J.fcall(ok_2, [L_GameRoads.ravenOn()])
				J.fcall(at, [id_18])
				J.fcall(eq_2, [L_GameRoads.crossOffer(id_18), "mapsell", "the stranger has no second raven"])
			var _f123 = func():
				J.fcall(all, [])
				J.fcall(at, ["hm"])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 9.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 9.0})
				if L_GameData.S is Dictionary: L_GameData.S["pages"] = 0.0
				else: J.sk(L_GameData.S, "pages", 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = {"Grave Beetle": 7.0}
				else: J.sk(L_GameData.S, "kills", {"Grave Beetle": 7.0})
				var can = J.ge(L_GameFaithStory.nextPage(), 0.0)
				if (can is Array or can is Dictionary or (can and can == can)):
					J.fcall(ok_2, [L_GameRoads.siteAct("hm", "page")])
					J.fcall(eq_2, [(L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 1.0])
					J.fcall(eq_2, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat"), (9.0 - J.n(L_GameRoads.HERMIT_TRO))])
					pass
				J.fcall(at, ["hm"])
				J.fcall(ok_2, [L_GameRoads.siteAct("hm", "lesson")])
				J.fcall(eq_2, [J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Grave Beetle"), L_GameData.KNOW_AT, "studied"])
				J.fcall(at, ["hm"])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
				else: J.sk(L_GameData.S, "trophies", {})
				J.fcall(ok_2, [L_GameRoads.siteWhy("hm", "lesson"), "no trophies, no lesson"])
			var _f124 = func():
				J.fcall(all, [])
				J.fcall(at, ["gl"])
				var n_6 = J.length_((J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies") if J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")) else []))
				J.fcall(ok_2, [L_GameRoads.siteAct("gl", "cut")])
				J.fcall(eq_2, [J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")), J.add(n_6, 1.0)])
				J.fcall(eq_2, [J.g(J.g(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies"), n_6), "c"), "role"), "hexer"])
				J.fcall(at, ["gl"])
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 50.0
				else: J.sk(L_GameData.S, "dread", 50.0)
				J.fcall(ok_2, [L_GameRoads.siteAct("gl", "sing")])
				var _t125 = (not J.t(L_GameDread.dreadOn()))
				J.fcall(ok_2, [(_t125 if (_t125 is Array or _t125 is Dictionary or (_t125 and _t125 == _t125)) else J.lt((L_GameData.S.get("dread") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dread")), 50.0)), "calmer"])
				J.fcall(at, ["st"])
				var o_5 = J.gi(L_GameRoads.stoneOmens("st"), 0.0)
				J.fcall(ok_2, [L_GameRoads.siteAct("st", ("call:" + J.s(o_5)))])
				J.fcall(eq_2, [J.g((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")), "id"), o_5])
				J.fcall(eq_2, [J.g((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")), "day"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)])
				var _o126 = L_GameData.S
				var _t127 = J.n((_o126.get("day") if _o126 is Dictionary else J.g(_o126, "day")))
				if _o126 is Dictionary: _o126["day"] = _t127 + 1.0
				else: J.sk(_o126, "day", _t127 + 1.0)
				J.fcall(eq_2, [J.g(L_GameGateRules.dayOmen(), "id"), o_5, "tomorrow is the called omen"])
				J.fcall(all, [])
				J.fcall(at, ["fd"])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
				var _f128 = func(id_19 = null):
					return J.ge(L_GameMap.mapDist("T", id_19), 3.0)
				var far = J.mc_find(L_GameMap.MAP_IDS, _f128)
				var d_1 = L_GameMap.tripSteps(far)
				J.fcall(at, ["fd"])
				J.fcall(ok_2, [L_GameRoads.siteAct("fd", "toll")])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
				J.fcall(eq_2, [L_GameMap.tripSteps(far), (J.n(d_1) - 1.0), "a step less"])
				J.fcall(ok_2, [L_GameRoads.siteWhy("fd", "toll"), "once a day"])
				J.fcall(all, [])
				J.fcall(at, ["fd"])
				J.fcall(ok_2, [L_GameRoads.siteAct("fd", "search")])
				var b_6 = J.g(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies"), (J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")) - 1.0)), "c")
				J.fcall(eq_2, [(b_6.get("cd") if b_6 is Dictionary else J.g(b_6, "cd")), "preserved"])
				J.fcall(eq_2, [L_GameGateRules.condRaise(b_6), J.g((L_GameGateRules.CORPSE_CONDS.get("preserved") if L_GameGateRules.CORPSE_CONDS is Dictionary else J.g(L_GameGateRules.CORPSE_CONDS, "preserved")), "raise")])
			return J.fcall(J.get_global("steps"), [["the crossroads has a stranger a day: a pedlar, a bounty-man, the raven, then a map-seller", _f122], ["the hermit trades trophies for a torn page or a lesson", _f123], ["gallows give a hexer's body or calm the town; the stones call tomorrow; the ford saves a step or gives a Preserved body", _f124]])
		J.fcall(test_2, ["Roads: the crossroads has a stranger a day: a pedlar, a bounty-man, the raven, then a map-seller (and 2 more)", _f121])
		var _f129 = func():
			J.fcall(all, [])
			J.fcall(at, ["mn"])
			var w_1 = (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))
			J.fcall(ok_2, [(L_GameRoads.siteAct("mn", "fight") != null)])
			J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
			J.fcall(eq_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sv"), "mine"])
			J.fcall(eq_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms"), 2.0])
			J.fcall(eq_2, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), (J.n(w_1) - 1.0)])
			var _f130 = func(e_3 = null):
				var _f131 = func(m_7 = null):
					return J.eq((m_7[0] if m_7 is Array and m_7.size() > 0 else J.gi(m_7, 0.0)), (e_3.get("base") if e_3 is Dictionary else J.g(e_3, "base")))
				return J.mc_some(J.g((L_GameData.DUNGEONS[4] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 4 else J.gi(L_GameData.DUNGEONS, 4.0)), "mobs"), _f131)
			J.fcall(ok_2, [J.mc_every(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f130), "the Iron Orchard's kinds"])
			var _f132 = func(e_4 = null):
				return (e_4.get("boss") if e_4 is Dictionary else J.g(e_4, "boss"))
			J.fcall(ok_2, [(not J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f132))])
			J.fcall(win, [])
			J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
			J.fcall(ok_2, [((not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"))) if J.t((not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors")))) else (not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors")))), "no doors or events"])
			L_GameRuns.descend()
			J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
			J.fcall(eq_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"), 1.0])
			J.fcall(win, [])
			J.fcall(ok_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")])
			J.fcall(ok_2, [(J.le(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"), 2.0) if J.t(J.ge(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"), 1.0)) else J.ge(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"), 1.0)), ("ore " + J.s(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore")))])
			L_GameRuns.returnTown()
			J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore", 3.0)
			J.fcall(ok_2, [(J.m_abs((J.n(L_GameRoads.oreK()) - 0.7)) < 1.0e-9)])
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore", 9.0)
			J.fcall(ok_2, [(J.m_abs((J.n(L_GameRoads.oreK()) - (1.0 - (J.n(L_GameRoads.ORE_K) * J.n(L_GameRoads.ORE_MAX))))) < 1.0e-9), ("at most " + J.s(L_GameRoads.ORE_MAX))])
			var b_7 = J.gi(J.call_static("Object", "keys", [L_GameForge.HF_LINES]), 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {J.key(("b:" + J.s(b_7))): 2.0}
			else: J.sk(L_GameData.S, "trophies", {J.key(("b:" + J.s(b_7))): 2.0})
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 1000000.0
			else: J.sk(L_GameData.S, "dust", 1000000.0)
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore", 3.0)
			var I = L_GameForge.hfInfo(b_7)
			var want = (J.n((I.get("n") if I is Dictionary else J.g(I, "n"))) - (1.0 if J.t((I.get("pw") if I is Dictionary else J.g(I, "pw"))) else 0.0))
			var lines = J.mc_slice(L_GameForge.hfLinesFor(b_7, "weapon"), 0.0, want)
			J.sk_acc(L_GameData.S, "gold", J.m_round((J.n(J.g(I, "gold")) * 0.7)))
			J.fcall(ok_2, [L_GameForge.hfCan(b_7, "weapon", lines), "affordable with ore"])
			var it = L_GameForge.heartforge(b_7, "weapon", lines, true)
			J.fcall(ok_2, [it, "forged"])
			J.fcall(eq_2, [J.g(L_GameData.S, "gold"), 0.0])
			J.fcall(ok_2, [(not J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"))), "spent"])
			J.fcall(invariants_2, ["mine"])
		J.fcall(test_2, ["Roads: the mine is two rooms of iron foes that pay ore; ore makes heart-forging cheaper and is spent", _f129])
		var _f133 = func():
			J.fcall(all, [])
			if L_GameData.S is Dictionary: L_GameData.S["charms"] = []
			else: J.sk(L_GameData.S, "charms", [])
			var i_3 = 0.0
			var _first134 = true
			while true:
				if not _first134:
					i_3 = J.n(i_3) + 1.0
					pass
				_first134 = false
				if not (J.lt(i_3, L_GameRoads.DEN_PELTS)):
					break
				J.fcall(at, ["wd"])
				L_GameRoads.siteAct("wd", "fight")
				J.fcall(eq_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sv"), "den"])
				var _f135 = func(e_5 = null):
					return J.mc_includes(L_GameRoads.BEAST_NAMES, (e_5.get("base") if e_5 is Dictionary else J.g(e_5, "base")))
				J.fcall(ok_2, [J.mc_every(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f135)])
				var _f136 = func(e_6 = null):
					return J.gi(L_GameKits.KIT_OF, (e_6.get("base") if e_6 is Dictionary else J.g(e_6, "base")))
				J.fcall(ok_2, [J.mc_every(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f136)])
				J.fcall(win, [])
				J.fcall(ok_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")])
				L_GameRuns.returnTown()
				pass
			J.fcall(eq_2, [J.length_((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))), 1.0, "a charm"])
			J.fcall(ok_2, [J.gi(L_GameKits.KITS, J.g(J.gi((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")), 0.0), "k"))])
			var _f137 = func(n_7 = null):
				return (J.gi(L_UiIcons.MAT, n_7) if J.t(J.gi(L_UiIcons.IC, n_7)) else J.gi(L_UiIcons.IC, n_7))
			J.fcall(ok_2, [J.mc_every(L_GameRoads.BEAST_NAMES, _f137), "icons"])
			J.fcall(at, ["wd"])
			L_GameRoads.siteAct("wd", "fight")
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
			var _f138 = func(e_7 = null):
				if e_7 is Dictionary: e_7["atk"] = 99999.0
				else: J.sk(e_7, "atk", 99999.0)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f138)
			var g_4 = 0.0
			var _first139 = true
			while true:
				if not _first139:
					g_4 = J.n(g_4) + 1.0
					pass
				_first139 = false
				if not ((J.lt(g_4, 20.0) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))):
					break
				L_GameRuns.act("strike")
				pass
			J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
			var _f140 = func(n_8 = null):
				return J.mc_test(_RE14, (n_8.get("m") if n_8 is Dictionary else J.g(n_8, "m")))
			J.fcall(ok_2, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f140)])
			J.fcall(ok_2, [(not J.t(J.length_(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else [])))), "no nemesis from the den"])
			J.fcall(ok_2, [J.mc_test(_RE15, L_GameLost.lostWhere(J.gi((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")), 0.0)))])
		J.fcall(test_2, [(("Roads: the den's beasts; every " + J.s(L_GameRoads.DEN_PELTS)) + " clears make a charm; a fall there is told as the den"), _f133])
		var _f141 = func():
			J.fcall(all, [])
			var R = J.g(J.builtin("Math"), "random")
			var _xs142 = J.exc_save()
			var _f143 = func():
				return 0.0
			J.sk(J.builtin("Math"), "random", _f143)
			pass
			if J.exc == null:
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
				pass
				if J.exc == null:
					L_GameMap.mapGo("g3", 1.0)
					pass
			J.sk(J.builtin("Math"), "random", R)
			J.exc_restore(_xs142)
			J.fcall(ok_2, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "met"])
			var _f144 = func(n_9 = null):
				return J.mc_test(_RE16, (n_9.get("m") if n_9 is Dictionary else J.g(n_9, "m")))
			J.fcall(ok_2, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f144)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
			else: J.sk(L_UiIcons.ui, "gsub", "valley")
			var h_6 = J.fcall(renderAll_2, ["enc"])
			var _t145 = J.mc_test(_RE17, h_6)
			J.fcall(ok_2, [(J.mc_test(_RE18, h_6) if (_t145 is Array or _t145 is Dictionary or (_t145 and _t145 == _t145)) else _t145)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			J.fcall(ok_2, [J.mc_test(_RE19, J.fcall(renderAll_2, ["list"]))])
			var _f146 = func(k_6 = null):
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc", {"k": k_6, "s": "g0", "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
			var go_1 = _f146
			J.fcall(go_1, ["patrol"])
			var g_5 = J.g(L_GameData.S, "gold")
			J.fcall(ok_2, [L_GameRoads.encAct("bribe")])
			J.fcall(ok_2, [J.lt(J.g(L_GameData.S, "gold"), g_5)])
			J.fcall(ok_2, [(not J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc")))])
			J.fcall(go_1, ["cart"])
			var n_10 = J.length_((J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies") if J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")) else []))
			J.fcall(ok_2, [L_GameRoads.encAct("buy")])
			J.fcall(eq_2, [J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")), J.m_min_v([L_GameMap.MAP_BODIES, J.add(n_10, L_GameRoads.CART_N)])])
			J.fcall(go_1, ["pilgrim"])
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 50.0
			else: J.sk(L_GameData.S, "dread", 50.0)
			J.fcall(ok_2, [L_GameRoads.encAct("spare")])
			var _t147 = (not J.t(L_GameDread.dreadOn()))
			J.fcall(ok_2, [(_t147 if (_t147 is Array or _t147 is Dictionary or (_t147 and _t147 == _t147)) else J.eq((L_GameData.S.get("dread") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dread")), 48.0))])
			J.fcall(go_1, ["elite"])
			var w_2 = (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))
			J.fcall(ok_2, [(L_GameRoads.encAct("fight") != null)])
			J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
			J.fcall(eq_2, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), w_2, "no watch"])
			var _f148 = func(e_8 = null):
				return (e_8.get("elite") if e_8 is Dictionary else J.g(e_8, "elite"))
			J.fcall(ok_2, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f148)])
			J.fcall(win, [])
			J.fcall(ok_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")])
			L_GameRuns.returnTown()
			J.fcall(go_1, ["patrol"])
			J.fcall(eq_2, [L_GameRoads.encAct("buy"), null, "not a patrol's choice"])
			L_GamePlayer.restDay()
			J.fcall(ok_2, [(not J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"))), "gone at dawn"])
		J.fcall(test_2, ["Roads: something on the road: held until dawn; fight it for no watch, bribe, buy bodies, spare or take a pilgrim", _f141])
		var _f149 = func():
			var _f150 = func():
				J.fcall(fresh_2, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				J.fcall(clr_1[0], [{}])
				L_GameMap.mapSt()
				var L__1 = L_GameRoads.scoutable()
				J.fcall(ok_2, [((float(L__1.size()) if L__1 is Array else J.length_(L__1)) > 0.0)])
				var _f151 = func(id_20 = null):
					return (not J.t(L_GameMap.mapSeen(id_20)))
				J.fcall(ok_2, [J.mc_every(L__1, _f151)])
				var id_21 = (L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0))
				J.fcall(ok_2, [L_GameRoads.scout(id_21)])
				J.fcall(ok_2, [L_GameMap.mapSeen(id_21)])
				J.fcall(eq_2, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st"), L_GameRoads.SCOUT_STEPS])
				J.fcall(eq_2, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos"), "T", "you stay"])
				J.fcall(ok_2, [(not J.t(L_GameRoads.scout("T"))), "a known place"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
				else: J.sk(L_UiIcons.ui, "gsub", "valley")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["vsel"] = J.gi(L_GameRoads.scoutable(), 0.0)
				else: J.sk(L_UiIcons.ui, "vsel", J.gi(L_GameRoads.scoutable(), 0.0))
				J.fcall(ok_2, [J.mc_test(_RE20, J.fcall(renderAll_2, ["scout card"]))])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {})
				else: J.sk(L_GameData.S, "build", ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {}))
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "war", 2.0)
				var n0 = J.length_(J.mc_filter(L_GameMap.MAP_IDS, J.fv(L_GameMap.mapSeen)))
				L_GameRoads.roadsDawn()
				J.fcall(eq_2, [J.length_(J.mc_filter(L_GameMap.MAP_IDS, J.fv(L_GameMap.mapSeen))), J.add(n0, 1.0), "the War Room"])
				J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "library", 3.0)
				L_GameRoads.roadsDawn()
				J.fcall(ok_2, [L_GameRoads.ravenOn(), "the Library's raven"])
				if L_GameData.S is Dictionary: L_GameData.S["nem"] = [{"id": 9.0, "name": "Grubjaw", "g": 0.0, "lvl": 5.0, "k": 1.0, "v": [{"n": "Bob", "d": 1.0}]}]
				else: J.sk(L_GameData.S, "nem", [{"id": 9.0, "name": "Grubjaw", "g": 0.0, "lvl": 5.0, "k": 1.0, "v": [{"n": "Bob", "d": 1.0}]}])
				J.fcall(ok_2, [J.mc_test(_RE21, J.fcall(renderAll_2, ["nem"]))])
			var _f152 = func():
				J.fcall(all, [])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
				else: J.sk(L_UiIcons.ui, "gsub", "valley")
				J.fcall(ok_2, [(not J.mc_test(_RE22, J.fcall(renderAll_2, ["no siege"])))])
				if J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])):
					var _o153 = L_GamePhasesTown.sg()
					var _t154 = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)
					if _o153 is Dictionary: _o153["next"] = _t154
					else: J.sk(_o153, "next", _t154)
					J.fcall(ok_2, [J.mc_test(_RE23, J.fcall(renderAll_2, ["siege eve"]))])
					pass
				if L_GameData.S is Dictionary: L_GameData.S["raids"] = [{"di": 1.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": [], "t": {"k": "gate", "di": 1.0}, "nights": 2.0, "night": 1.0}]
				else: J.sk(L_GameData.S, "raids", [{"di": 1.0, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "units": [], "t": {"k": "gate", "di": 1.0}, "nights": 2.0, "night": 1.0}])
				J.fcall(ok_2, [J.mc_test(_RE24, J.fcall(renderAll_2, ["squad"]))])
				if L_GameData.S is Dictionary: L_GameData.S["raids"] = []
				else: J.sk(L_GameData.S, "raids", [])
			return J.fcall(J.get_global("steps"), [["scouting looks down a road for a step; the War Room and the raven scout at dawn; the raven shows the nemeses", _f150], ["the map shows tonight's siege road and your squads in the field", _f152]])
		J.fcall(test_2, ["Roads: scouting looks down a road for a step; the War Room and the raven scout at dawn; the raven shows the nemeses (and 1 more)", _f149])
		var _f155 = func():
			J.fcall(all, [])
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
			L_GameMap.mapGo("g3", 1.0)
			J.fcall(ok_2, [(J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "rw")) >= 1.0)])
			var _f156 = func(j = null):
				return J.gi(L_GameMap.VALLEY_ROADS, j)
			J.fcall(ok_2, [J.mc_every(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "rw"), _f156)])
			var _f157 = func(k_7 = null):
				return J.fcall(ok_2, [J.gi(L_GamePlayer.TITLE, k_7), k_7])
			J.mc_forEach(["v_cart", "v_road", "v_ford", "v_wolf"], _f157)
			J.fcall(ok_2, [J.mcall((L_GamePlayer.TITLE.get("v_cart") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "v_cart")), "ok", []), "every place known"])
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore", 4.0)
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pelt", 2.0)
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "raven", 1.0)
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ford", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc", {"k": "cart", "s": "g1", "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
			var g_6 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_2, [J.fcall(canon, [(g_6.get("map") if g_6 is Dictionary else J.g(g_6, "map"))]), J.fcall(canon, [(L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))]), "round trip"])
			var bad_1 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.call_static("Object", "assign", [(bad_1.get("map") if bad_1 is Dictionary else J.g(bad_1, "map")), {"rw": [1.0, 1.0, 999.0, "x", (-1.0)], "ore": 99.0, "pelt": 9.0, "enc": {"k": "dragon", "s": "g1"}, "ford": "q"}])
			var m_8 = J.g(L_GamePlayer.normalizeSave(bad_1), "map")
			J.fcall(eq_2, [J.call_static("JSON", "stringify", [(m_8.get("rw") if m_8 is Dictionary else J.g(m_8, "rw"))]), "[1]"])
			J.fcall(eq_2, [(m_8.get("ore") if m_8 is Dictionary else J.g(m_8, "ore")), L_GameRoads.ORE_HOLD])
			J.fcall(eq_2, [(m_8.get("pelt") if m_8 is Dictionary else J.g(m_8, "pelt")), (J.n(L_GameRoads.DEN_PELTS) - 1.0)])
			J.fcall(ok_2, [((not J.t((m_8.get("ford") if m_8 is Dictionary else J.g(m_8, "ford")))) if J.t((not J.t((m_8.get("enc") if m_8 is Dictionary else J.g(m_8, "enc"))))) else (not J.t((m_8.get("enc") if m_8 is Dictionary else J.g(m_8, "enc")))))])
		J.fcall(test_2, ["Roads: every road walked is remembered; the four titles; the save keeps it all and cleans a bad one", _f155])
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
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs161)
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
		var _f173 = func():
			var _f174 = func():
				J.fcall(all_1, [])
				J.fcall(eq_3, [(float(L_GameVillages.VIL_IDS.size()) if L_GameVillages.VIL_IDS is Array else J.length_(L_GameVillages.VIL_IDS)), 3.0])
				for v_1 in J.iter(L_GameVillages.VIL_IDS):
					var V = J.gi(L_GameVillages.VILLAGES, v_1)
					var id_23 = (V.get("node") if V is Dictionary else J.g(V, "node"))
					J.fcall(eq_3, [J.g(J.gi(L_GameMap.VALLEY_NODES, id_23), "k"), "village"])
					J.fcall(ok_3, [L_GameMap.mapSeen(id_23), ("known " + J.s(v_1))])
					J.fcall(ok_3, [J.is_finite_(L_GameMap.mapDist("T", id_23)), "reachable"])
					J.fcall(eq_3, [J.g(J.gi(L_GameMap.VALLEY_NODES, (V.get("gy") if V is Dictionary else J.g(V, "gy"))), "k"), "grave", ("graveyard " + J.s(v_1))])
					var _f175 = func(k_9 = null):
						return (J.gi(L_GameVillages.FAVOR_NAME, k_9) if J.t(J.gi(L_GameVillages.FAVOR_TEXT, k_9)) else J.gi(L_GameVillages.FAVOR_TEXT, k_9))
					J.fcall(ok_3, [(J.mc_every((V.get("favors") if V is Dictionary else J.g(V, "favors")), _f175) if J.t(J.eq(J.length_((V.get("favors") if V is Dictionary else J.g(V, "favors"))), 3.0)) else J.eq(J.length_((V.get("favors") if V is Dictionary else J.g(V, "favors"))), 3.0)), "favors"])
					var _f176 = func(g_7 = null):
						return J.gi(L_GameVillages.GOOD_TEXT, g_7)
					J.fcall(ok_3, [J.mc_every((V.get("goods") if V is Dictionary else J.g(V, "goods")), _f176), "goods"])
					J.fcall(eq_3, [L_GameVillages.vilSt(v_1), L_GameVillages.VIL_ST0])
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
					else: J.sk(L_UiIcons.ui, "tab", "gates")
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
					else: J.sk(L_UiIcons.ui, "gsub", "valley")
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["vsel"] = id_23
					else: J.sk(L_UiIcons.ui, "vsel", id_23)
					var h_7 = J.fcall(renderAll_3, [("village " + J.s(v_1))])
					J.fcall(ok_3, [J.mc_includes(h_7, "Standing"), "standing shown"])
					J.fcall(ok_3, [J.mc_includes(h_7, "This week"), "favor shown"])
					J.fcall(ok_3, [J.mc_includes(h_7, "data-a=\"vvil\""), "stall"])
					pass
				J.fcall(ok_3, [(not J.t(L_GameRoads.isSite("vm"))), "not a resting site"])
				J.fcall(invariants_3, [])
			var _f177 = func():
				J.fcall(all_1, [])
				J.fcall(eq_3, [J.g(L_GameVillages.vilBand("mill"), "id"), "wary"])
				L_GameVillages.stand("mill", 1000.0)
				J.fcall(eq_3, [L_GameVillages.vilSt("mill"), 100.0])
				J.fcall(eq_3, [J.g(L_GameVillages.vilBand("mill"), "id"), "ally"])
				L_GameVillages.stand("mill", (-1000.0))
				J.fcall(eq_3, [L_GameVillages.vilSt("mill"), (-100.0)])
				J.fcall(eq_3, [J.g(L_GameVillages.vilBand("mill"), "id"), "hate"])
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				var _o178 = L_GameVillages.vil("grey")
				var _t179 = 19.0
				if _o178 is Dictionary: _o178["st"] = _t179
				else: J.sk(_o178, "st", _t179)
				L_GameVillages.stand("grey", 1.0, "a test")
				var _f180 = func(n_11 = null):
					return J.mc_test(_RE25, (n_11.get("m") if n_11 is Dictionary else J.g(n_11, "m")))
				J.fcall(ok_3, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f180), "announced"])
				L_GameVillages.VIL_ON = false
				var _xs181 = J.exc_save()
				J.fcall(eq_3, [L_GameVillages.stand("grey", 10.0), 0.0, "off: nothing moves"])
				pass
				L_GameVillages.VIL_ON = true
				J.exc_restore(_xs181)
			var _f182 = func():
				J.fcall(all_1, [])
				var _o183 = L_GameVillages.vil("mill")
				var _t184 = 0.0
				if _o183 is Dictionary: _o183["st"] = _t184
				else: J.sk(_o183, "st", _t184)
				var p0 = L_GameVillages.vilPrice("mill", L_GameVillages.VIL_SALT)
				var _o185 = L_GameVillages.vil("mill")
				var _t186 = 100.0
				if _o185 is Dictionary: _o185["st"] = _t186
				else: J.sk(_o185, "st", _t186)
				J.fcall(ok_3, [J.lt(L_GameVillages.vilPrice("mill", L_GameVillages.VIL_SALT), p0), "cheaper for friends"])
				var _o187 = L_GameVillages.vil("mill")
				var _t188 = (-50.0)
				if _o187 is Dictionary: _o187["st"] = _t188
				else: J.sk(_o187, "st", _t188)
				J.fcall(ok_3, [J.gt(L_GameVillages.vilPrice("mill", L_GameVillages.VIL_SALT), p0), "dearer for the feared"])
				var _o189 = L_GameVillages.vil("mill")
				var _t190 = L_GameVillages.VIL_SHUT
				if _o189 is Dictionary: _o189["st"] = _t190
				else: J.sk(_o189, "st", _t190)
				J.fcall(ok_3, [L_GameVillages.vilShut("mill")])
				var _f191 = func(o_6 = null):
					return ((o_6.get("why") if o_6 is Dictionary else J.g(o_6, "why")) if J.t((o_6.get("why") if o_6 is Dictionary else J.g(o_6, "why"))) else J.eq((o_6.get("k") if o_6 is Dictionary else J.g(o_6, "k")), "raid"))
				J.fcall(ok_3, [J.mc_every(L_GameVillages.vilOpts("mill"), _f191), "everything shut but a raid"])
				J.fcall(at_1, ["vm"])
				J.fcall(eq_3, [L_GameVillages.vilAct("vm", "tribute"), null])
				J.fcall(eq_3, [L_GameVillages.vilAct("vm", "salt"), null])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
				else: J.sk(L_UiIcons.ui, "gsub", "valley")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["vsel"] = "vm"
				else: J.sk(L_UiIcons.ui, "vsel", "vm")
				J.fcall(ok_3, [J.mc_includes(J.fcall(renderAll_3, ["shut"]), "bar their doors")])
			return J.fcall(J.get_global("steps"), [["three on the map, known from the start, each with a graveyard, people and a card with its standing and favor", _f174], ["standing is clamped to -100..100, falls into five bands, and a new band is announced", _f177], ["prices move with standing; at -60 and below they will not trade, take tribute or ask favors", _f182]])
		J.fcall(test_3, ["Villages: three on the map, known from the start, each with a graveyard, people and a card with its standing and favor (and 2 more)", _f173])
		var _f192 = func():
			var _f193 = func():
				J.fcall(all_1, [])
				J.fcall(at_1, ["vm"])
				var g_8 = J.g(L_GameData.S, "gold")
				J.fcall(ok_3, [L_GameVillages.vilAct("vm", "salt")])
				J.fcall(eq_3, [J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt"), 1.0])
				J.fcall(ok_3, [J.lt(J.g(L_GameData.S, "gold"), g_8)])
				J.fcall(eq_3, [L_GameVillages.vilSt("mill"), J.add(L_GameVillages.VIL_ST0, L_GameVillages.VIL_TRADE)])
				J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp", 0.0)
				J.fcall(ok_3, [L_GameVillages.vilAct("vm", "draught")])
				J.fcall(eq_3, [J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp"), 1.0])
				J.fcall(at_1, ["vg"])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore", 0.0)
				J.fcall(ok_3, [L_GameVillages.vilAct("vg", "ore")])
				J.fcall(eq_3, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"), 1.0])
				J.fcall(ok_3, [L_GameVillages.vilWhy("vg", "charm"), "not a friend yet"])
				var _o194 = L_GameVillages.vil("grey")
				var _t195 = L_GameVillages.VIL_FRIEND
				if _o194 is Dictionary: _o194["st"] = _t195
				else: J.sk(_o194, "st", _t195)
				var c_10 = J.length_(((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.t((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))) else []))
				J.fcall(ok_3, [L_GameVillages.vilAct("vg", "charm")])
				J.fcall(eq_3, [J.length_((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))), J.add(c_10, 1.0)])
				J.fcall(ok_3, [J.gi(L_GameKits.KITS, J.g(J.gi((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")), c_10), "k")), "a real kit"])
				J.fcall(ok_3, [J.mc_test(_RE26, L_GameVillages.vilWhy("vg", "charm")), "once a week"])
				J.fcall(at_1, ["va"])
				if L_GameData.S is Dictionary: L_GameData.S["faith"] = null
				else: J.sk(L_GameData.S, "faith", null)
				J.fcall(ok_3, [L_GameVillages.vilWhy("va", "relic"), "no god"])
				if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": "hon", "day": 1.0, "dev": 0.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0}
				else: J.sk(L_GameData.S, "faith", {"id": "hon", "day": 1.0, "dev": 0.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0})
				J.fcall(ok_3, [L_GameVillages.vilAct("va", "relic")])
				J.fcall(ok_3, [J.gt(J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev"), 0.0), "devotion"])
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 50.0
				else: J.sk(L_GameData.S, "dread", 50.0)
				J.fcall(ok_3, [L_GameDread.dreadOn()])
				J.fcall(ok_3, [L_GameVillages.vilAct("va", "incense")])
				J.fcall(eq_3, [L_GameDread.dreadOf(), (50.0 - J.n(L_GameVillages.VIL_INCENSE_DREAD))])
				J.fcall(eq_3, [L_GameVillages.vilSt("aldric"), J.add(L_GameVillages.VIL_ST0, (2.0 * J.n(L_GameVillages.VIL_TRADE)))])
				if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": "dis", "day": 1.0, "dev": 0.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0}
				else: J.sk(L_GameData.S, "faith", {"id": "dis", "day": 1.0, "dev": 0.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0})
				J.fcall(ok_3, [J.mc_test(_RE27, L_GameVillages.vilWhy("va", "relic"))])
			var _f196 = func():
				J.fcall(all_1, [])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 1.0
				else: J.sk(L_GameData.S, "watches", 1.0)
				J.fcall(ok_3, [L_GameVillages.vilWhy("va", "tribute"), "too far on the last watch"])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				J.fcall(ok_3, [L_GameVillages.vilAct("va", "tribute")])
				J.fcall(eq_3, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos"), "va"])
				J.fcall(eq_3, [L_GameVillages.vilSt("aldric"), J.add(L_GameVillages.VIL_ST0, L_GameVillages.VIL_TRIB_ST)])
				J.fcall(ok_3, [J.mc_test(_RE28, L_GameVillages.vilWhy("va", "tribute"))])
				var _o197 = L_GameData.S
				var _t198 = J.n((_o197.get("day") if _o197 is Dictionary else J.g(_o197, "day")))
				if _o197 is Dictionary: _o197["day"] = _t198 + 1.0
				else: J.sk(_o197, "day", _t198 + 1.0)
				J.fcall(ok_3, [L_GameVillages.vilAct("va", "tribute")])
				J.fcall(eq_3, [L_GameVillages.vilSt("aldric"), J.add(L_GameVillages.VIL_ST0, (2.0 * J.n(L_GameVillages.VIL_TRIB_ST)))])
			return J.fcall(J.get_global("steps"), [["the stall sells salt, a draught, ore, an iron charm (friends, once a week), a relic and incense; each purchase +1", _f193], ["the walk is paid like a site's and must leave a watch; tribute is once a day for +5", _f196]])
		J.fcall(test_3, ["Villages: the stall sells salt, a draught, ore, an iron charm (friends, once a week), a relic and incense; each purchase +1 (and 1 more)", _f192])
		var _f199 = func():
			J.fcall(all_1, [])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 8.0
			else: J.sk(L_GameData.S, "day", 8.0)
			var k_10 = J.g(L_GameVillages.vilFav("mill"), "k")
			var w_3 = L_GameVillages.vilWeek()
			J.del(L_GameVillages.vil("mill"), "fav")
			J.fcall(eq_3, [J.g(L_GameVillages.vilFav("mill"), "k"), k_10, "same favor"])
			J.fcall(eq_3, [J.g(L_GameVillages.vilFav("mill"), "w"), w_3])
			var seen = J.new_obj("Set", [])
			var d_2 = 1.0
			var _first200 = true
			while true:
				if not _first200:
					d_2 = J.add(d_2, 7.0)
					pass
				_first200 = false
				if not (J.lt(d_2, 200.0)):
					break
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d_2
				else: J.sk(L_GameData.S, "day", d_2)
				J.del(L_GameVillages.vil("mill"), "fav")
				J.mc_add(seen, J.g(L_GameVillages.vilFav("mill"), "k"))
				pass
			J.fcall(eq_3, [(seen.get("size") if seen is Dictionary else J.g(seen, "size")), 3.0, "every favor comes up"])
			J.fcall(all_1, [])
			J.fcall(fav[0], ["mill", "den"])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = {"sv": "den", "events": [], "di": 2.0}
			else: J.sk(L_GameData.S, "run", {"sv": "den", "events": [], "di": 2.0})
			L_GameRoads.svCleared((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(ok_3, [J.g(L_GameVillages.vilFav("mill"), "done"), "den"])
			J.fcall(eq_3, [L_GameVillages.vilSt("mill"), J.add(L_GameVillages.VIL_ST0, L_GameVillages.VIL_FAV)])
			var s_5 = L_GameVillages.vilSt("mill")
			L_GameVillages.favDone("mill")
			J.fcall(eq_3, [L_GameVillages.vilSt("mill"), s_5, "paid once"])
			J.fcall(fav[0], ["grey", "mine"])
			L_GameRoads.svCleared({"sv": "mine", "events": [], "di": 2.0})
			J.fcall(ok_3, [J.g(L_GameVillages.vilFav("grey"), "done"), "mine"])
			J.fcall(fav[0], ["mill", "ford"])
			J.fcall(at_1, ["fd"])
			J.fcall(ok_3, [L_GameRoads.siteAct("fd", "search")])
			J.fcall(ok_3, [J.g(L_GameVillages.vilFav("mill"), "done"), "ford"])
			J.fcall(fav[0], ["aldric", "shrine"])
			if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": "hon", "day": 1.0, "dev": 0.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0}
			else: J.sk(L_GameData.S, "faith", {"id": "hon", "day": 1.0, "dev": 0.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0})
			var _f201 = func(id_24 = null):
				return (J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_24), "g"), "hon") if J.t(J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_24), "k"), "shrine")) else J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_24), "k"), "shrine"))
			var sh_1 = J.mc_find(L_GameMap.MAP_IDS, _f201)
			J.si(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "seen"), sh_1, true)
			J.fcall(at_1, [sh_1])
			J.fcall(ok_3, [L_GameRoads.siteAct(sh_1, "pray")])
			J.fcall(ok_3, [J.g(L_GameVillages.vilFav("aldric"), "done"), "shrine"])
			J.fcall(all_1, [])
			if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": "dis", "day": 1.0, "dev": 0.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0}
			else: J.sk(L_GameData.S, "faith", {"id": "dis", "day": 1.0, "dev": 0.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0})
			var _f202 = func(id_25 = null):
				return (J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_25), "g"), "hon") if J.t(J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_25), "k"), "shrine")) else J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_25), "k"), "shrine"))
			var o_7 = J.mc_find(L_GameMap.MAP_IDS, _f202)
			J.si(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "seen"), o_7, true)
			J.fcall(at_1, [o_7])
			J.fcall(ok_3, [L_GameRoads.siteAct(o_7, "desecrate")])
			J.fcall(eq_3, [L_GameVillages.vilSt("aldric"), (J.n(L_GameVillages.VIL_ST0) - J.n(L_GameVillages.VIL_DESECRATE)), "a shrine broken"])
			J.fcall(all_1, [])
			var _o203 = L_GameVillages.vil("mill")
			var _t204 = L_GameVillages.VIL_SHUT
			if _o203 is Dictionary: _o203["st"] = _t204
			else: J.sk(_o203, "st", _t204)
			J.fcall(fav[0], ["mill", "den"])
			L_GameRoads.svCleared({"sv": "den", "events": [], "di": 2.0})
			J.fcall(ok_3, [(not J.t(J.g(L_GameVillages.vilFav("mill"), "done"))), "a shut village asks nothing"])
		J.fcall(test_3, ["Villages: one favor a week from a hash of the week (the same on a reload), done once; the den, the mine, the ford and the shrines do them", _f199])
		var _f205 = func():
			var _f206 = func():
				J.fcall(all_1, [])
				J.fcall(fav[0], ["mill", "cart"])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				var _f207 = func(o_8 = null):
					return ((not J.t((o_8.get("why") if o_8 is Dictionary else J.g(o_8, "why")))) if J.t(J.eq((o_8.get("k") if o_8 is Dictionary else J.g(o_8, "k")), "escort")) else J.eq((o_8.get("k") if o_8 is Dictionary else J.g(o_8, "k")), "escort"))
				J.fcall(ok_3, [J.mc_some(L_GameVillages.vilOpts("mill"), _f207)])
				var w0 = (J.n(L_GameData.WATCHES) - J.m_floor(J.div(J.n(L_GameMap.tripSteps("vm")), J.n(L_GameMap.MAP_STEP))))
				J.fcall(eq_3, [L_GameVillages.vilAct("vm", "escort"), ""])
				J.fcall(eq_3, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), w0, "the walk paid as steps, no watch for the fight"])
				J.fcall(eq_3, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
				J.fcall(eq_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sv"), "escort"])
				J.fcall(eq_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "svV"), "mill"])
				J.fcall(ok_3, [(J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")) >= 3.0), "foes"])
				var _f208 = func(e_10 = null):
					return J.mc_includes(L_GameRoads.BEAST_NAMES, (e_10.get("base") if e_10 is Dictionary else J.g(e_10, "base")))
				J.fcall(ok_3, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f208), "wolves for the mill"])
				J.fcall(eq_3, [L_GameRoads.svWhere((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))), "the road to Miller's Ford"])
				J.fcall(win_1, [])
				J.fcall(ok_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")])
				J.fcall(ok_3, [J.g(L_GameVillages.vilFav("mill"), "done"), "favor done"])
				var _f209 = func(e_11 = null):
					return J.mc_test(_RE29, (e_11.get("m") if e_11 is Dictionary else J.g(e_11, "m")))
				J.fcall(ok_3, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), _f209)])
				J.fcall(ok_3, [((not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors"))) if J.t((not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors")))) else (not J.t(J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors"))))), "no doors"])
				J.fcall(all_1, [])
				J.fcall(fav[0], ["grey", "cart"])
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				J.fcall(eq_3, [L_GameVillages.vilAct("vg", "escort"), ""])
				var _f210 = func(e_12 = null):
					var _f211 = func(m_9 = null):
						return J.eq((m_9[0] if m_9 is Array and m_9.size() > 0 else J.gi(m_9, 0.0)), (e_12.get("base") if e_12 is Dictionary else J.g(e_12, "base")))
					return J.mc_some(J.g((L_GameData.DUNGEONS[4] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 4 else J.gi(L_GameData.DUNGEONS, 4.0)), "mobs"), _f211)
				J.fcall(ok_3, [J.mc_every(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f210), "iron things for Greyhollow"])
			var _f212 = func():
				J.fcall(all_1, [])
				J.fcall(fav[0], ["grey", "worker"])
				J.fcall(ok_3, [L_GameVillages.vilWhy("vg", "worker"), "needs a body"])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies", [J.fcall(body, ["gy0"]), J.fcall(body, ["gy0"])])
				J.fcall(at_1, ["vg"])
				J.fcall(ok_3, [L_GameVillages.vilAct("vg", "worker")])
				J.fcall(eq_3, [J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")), 1.0])
				J.fcall(ok_3, [J.g(L_GameVillages.vilFav("grey"), "done")])
				J.fcall(ok_3, [(J.bor(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"), 0.0) >= 2.0), "ore paid"])
				J.fcall(all_1, [])
				J.fcall(fav[0], ["aldric", "bury"])
				var _o213 = L_GameMap.siteState("bf0")
				var _t214 = 1.0
				if _o213 is Dictionary: _o213["fresh"] = _t214
				else: J.sk(_o213, "fresh", _t214)
				J.sk(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "seen"), "bf0", true)
				J.fcall(ok_3, [L_GameVillages.buryOpen("bf0")])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
				else: J.sk(L_UiIcons.ui, "gsub", "valley")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["vsel"] = "bf0"
				else: J.sk(L_UiIcons.ui, "vsel", "bf0")
				J.fcall(ok_3, [J.mc_includes(J.fcall(renderAll_3, ["bury"]), "data-a=\"vbury\"")])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
				J.fcall(ok_3, [L_GameVillages.buryField("bf0")])
				J.fcall(ok_3, [(not J.t(L_GameMap.siteReady("bf0"))), "the field is empty"])
				J.fcall(eq_3, [J.length_((J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies") if J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")) else [])), 0.0, "no bodies"])
				J.fcall(ok_3, [J.g(L_GameVillages.vilFav("aldric"), "done")])
				J.fcall(ok_3, [J.gt(L_GameVillages.vilBlessK(), 1.0), "blessed"])
				J.fcall(eq_3, [L_GameVillages.buryField("bf0"), null])
			return J.fcall(J.get_global("steps"), [["the escort favor is a fight on the road (no watch); winning it does the favor; it is a site run (no rivals, doors or events)", _f206], ["Greyhollow takes a dug body as a worker; Saint Aldric's asks you to bury a battlefield's dead", _f212]])
		J.fcall(test_3, ["Villages: the escort favor is a fight on the road (no watch); winning it does the favor; it is a site run (no rivals, doors or events) (and 1 more)", _f205])
		var _f215 = func():
			var _f216 = func():
				J.fcall(all_1, [])
				J.sk((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt", 0.0)
				J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp", 0.0)
				J.fcall(fav[0], ["mill", "den"])
				L_GameVillages.favDone("mill")
				J.fcall(eq_3, [J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt"), 2.0])
				J.fcall(eq_3, [J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp"), 1.0])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore", 0.0)
				var g_9 = J.g(L_GameData.S, "gold")
				J.fcall(fav[0], ["grey", "mine"])
				L_GameVillages.favDone("grey")
				J.fcall(eq_3, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"), 2.0])
				J.fcall(ok_3, [J.gt(J.g(L_GameData.S, "gold"), g_9)])
				var m_10 = {"spec": null}
				J.fcall(eq_3, [L_GameArmy.healK(m_10), 1.0])
				J.fcall(fav[0], ["aldric", "shrine"])
				L_GameVillages.favDone("aldric")
				J.fcall(eq_3, [L_GameArmy.healK(m_10), J.add(1.0, L_GameVillages.VIL_BLESS)])
				var _o217 = L_GameData.S
				var _t218 = J.add((_o217.get("day") if _o217 is Dictionary else J.g(_o217, "day")), J.add(L_GameVillages.VIL_BLESS_DAYS, 1.0))
				if _o217 is Dictionary: _o217["day"] = _t218
				else: J.sk(_o217, "day", _t218)
				J.fcall(eq_3, [L_GameArmy.healK(m_10), 1.0, "a week"])
			var _f219 = func():
				J.fcall(all_1, [])
				L_GameVillages.standAll(0.0)
				if L_GameData.S is Dictionary: L_GameData.S["siege"] = ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {})
				else: J.sk(L_GameData.S, "siege", ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {}))
				L_GamePhasesTown.siegeLost(true)
				var _f220 = func(v_2 = null):
					return J.fcall(eq_3, [L_GameVillages.vilSt(v_2), (J.n(L_GameVillages.VIL_ST0) - J.n(L_GameVillages.VIL_SIEGE_LOST))])
				J.mc_forEach(L_GameVillages.VIL_IDS, _f220)
				J.fcall(all_1, [])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies", [J.fcall(body, ["gy0"]), J.fcall(body, ["gy2"])])
				var _f221 = func(b_8 = null):
					J.sk((b_8.get("c") if b_8 is Dictionary else J.g(b_8, "c")), "old", 0.0)
				J.mc_forEach(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies"), _f221)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 99.0)
				var r_6 = null
				var t_3 = 0.0
				var _first222 = true
				while true:
					if not _first222:
						t_3 = J.n(t_3) + 1.0
						pass
					_first222 = false
					if not ((J.lt(t_3, 40.0) and not ((r_6 is Array or r_6 is Dictionary or (r_6 and r_6 == r_6)) and J.t((r_6.get("ok") if r_6 is Dictionary else J.g(r_6, "ok")))))):
						break
					J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies", [J.fcall(body, ["gy0"])])
					var _o223 = L_GameVillages.vil("mill")
					var _t224 = L_GameVillages.VIL_ST0
					if _o223 is Dictionary: _o223["st"] = _t224
					else: J.sk(_o223, "st", _t224)
					r_6 = L_GameMap.siteRaise(0.0)
					pass
				if ((r_6 is Array or r_6 is Dictionary or (r_6 and r_6 == r_6)) and J.t((r_6.get("ok") if r_6 is Dictionary else J.g(r_6, "ok")))):
					J.fcall(eq_3, [L_GameVillages.vilSt("mill"), (J.n(L_GameVillages.VIL_ST0) - J.n(L_GameVillages.VIL_GRAVE)), "their dead raised"])
					pass
				J.fcall(eq_3, [L_GameVillages.vilSt("grey"), L_GameVillages.VIL_ST0, "not theirs"])
			var _f225 = func():
				J.fcall(all_1, [])
				J.fcall(ok_3, [L_GameDread.dreadOn()])
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 90.0
				else: J.sk(L_GameData.S, "dread", 90.0)
				L_GameVillages.vilDawn()
				var _f226 = func(v_3 = null):
					return J.fcall(eq_3, [L_GameVillages.vilSt(v_3), (J.n(L_GameVillages.VIL_ST0) - J.n(L_GameVillages.VIL_BAND))])
				J.mc_forEach(L_GameVillages.VIL_IDS, _f226)
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 5.0
				else: J.sk(L_GameData.S, "dread", 5.0)
				L_GameVillages.vilDawn()
				L_GameVillages.vilDawn()
				var _f227 = func(v_4 = null):
					return J.fcall(eq_3, [L_GameVillages.vilSt(v_4), J.add(L_GameVillages.VIL_ST0, L_GameVillages.VIL_BAND)])
				J.mc_forEach(L_GameVillages.VIL_IDS, _f227)
				if L_GameData.S is Dictionary: L_GameData.S["dread"] = 40.0
				else: J.sk(L_GameData.S, "dread", 40.0)
				L_GameVillages.vilDawn()
				J.fcall(eq_3, [L_GameVillages.vilSt("mill"), J.add(L_GameVillages.VIL_ST0, L_GameVillages.VIL_BAND), "uneasy: nothing"])
				J.sk((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt", 2.0)
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies", [J.fcall(body, ["gy0"]), J.fcall(body, ["gy0"]), J.fcall(body, ["gy0"])])
				L_GameMap.mapDawn()
				J.fcall(eq_3, [J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")), 2.0, "two salted"])
				J.fcall(ok_3, [(not J.t(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt"))), "salt spent"])
				L_GameMap.mapDawn()
				J.fcall(eq_3, [J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")), 0.0, "no salt left"])
			return J.fcall(J.get_global("steps"), [["the favors pay their thanks; the blessing makes menders heal more for a week", _f216], ["sieges won and lost reach every village; raising a body from a village's graveyard costs standing there", _f219], ["the town's dread reaches them at dawn (Terror -1, Calm +1); grain-salt keeps dug bodies through the dawn", _f225]])
		J.fcall(test_3, ["Villages: the favors pay their thanks; the blessing makes menders heal more for a week (and 2 more)", _f215])
		var _f228 = func():
			var _f229 = func():
				J.fcall(all_1, [])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc", {"k": "pilgrim", "s": "g0", "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
				J.fcall(ok_3, [L_GameRoads.encAct("spare")])
				J.fcall(eq_3, [L_GameVillages.vilSt("aldric"), J.add(L_GameVillages.VIL_ST0, L_GameVillages.VIL_PILGRIM)])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc", {"k": "pilgrim", "s": "g0", "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
				J.fcall(ok_3, [L_GameRoads.encAct("take")])
				J.fcall(eq_3, [L_GameVillages.vilSt("aldric"), (J.n(J.add(L_GameVillages.VIL_ST0, L_GameVillages.VIL_PILGRIM)) - J.n(L_GameVillages.VIL_TAKE))])
				J.fcall(fav[0], ["mill", "den"])
				var _o230 = L_GameVillages.vil("mill")
				var _t231 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
				if _o230 is Dictionary: _o230["td"] = _t231
				else: J.sk(_o230, "td", _t231)
				var _o232 = L_GameVillages.vil("grey")
				var _t233 = 3.0
				if _o232 is Dictionary: _o232["cw"] = _t233
				else: J.sk(_o232, "cw", _t233)
				J.sk((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt", 4.0)
				J.sk((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "bless", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 3.0))
				var a_4 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				L_GamePlayer.normalizeSave(a_4)
				J.fcall(ok_3, [J.eq(J.fcall(canon_1, [(a_4.get("vil") if a_4 is Dictionary else J.g(a_4, "vil"))]), J.fcall(canon_1, [(L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))])), "round trip"])
				var b_9 = {"vil": {"mill": {"st": 900.0, "pop": (-5.0), "fav": {"w": 2.0, "k": "bogus", "done": 1.0}}, "grey": "x", "aldric": {"st": "NaN"}, "salt": 99.0, "bless": (-1.0), "junk": 1.0}}
				L_GameVillages.vilFix(b_9)
				J.fcall(eq_3, [J.g(J.g((b_9.get("vil") if b_9 is Dictionary else J.g(b_9, "vil")), "mill"), "st"), 100.0])
				J.fcall(eq_3, [J.g(J.g((b_9.get("vil") if b_9 is Dictionary else J.g(b_9, "vil")), "mill"), "pop"), 0.0])
				J.fcall(ok_3, [(not J.t(J.g(J.g((b_9.get("vil") if b_9 is Dictionary else J.g(b_9, "vil")), "mill"), "fav"))), "a bad favor"])
				J.fcall(eq_3, [J.g(J.g((b_9.get("vil") if b_9 is Dictionary else J.g(b_9, "vil")), "grey"), "st"), L_GameVillages.VIL_ST0])
				J.fcall(eq_3, [J.g(J.g((b_9.get("vil") if b_9 is Dictionary else J.g(b_9, "vil")), "grey"), "pop"), J.g((L_GameVillages.VILLAGES.get("grey") if L_GameVillages.VILLAGES is Dictionary else J.g(L_GameVillages.VILLAGES, "grey")), "pop")])
				J.fcall(eq_3, [J.g(J.g((b_9.get("vil") if b_9 is Dictionary else J.g(b_9, "vil")), "aldric"), "st"), L_GameVillages.VIL_ST0])
				J.fcall(eq_3, [J.g((b_9.get("vil") if b_9 is Dictionary else J.g(b_9, "vil")), "salt"), L_GameVillages.VIL_SALT_MAX])
				J.fcall(ok_3, [((not J.has_key((b_9.get("vil") if b_9 is Dictionary else J.g(b_9, "vil")), "junk")) if J.t((not J.has_key((b_9.get("vil") if b_9 is Dictionary else J.g(b_9, "vil")), "bless"))) else (not J.has_key((b_9.get("vil") if b_9 is Dictionary else J.g(b_9, "vil")), "bless")))])
				var c_11 = {}
				L_GameVillages.vilFix(c_11)
				J.fcall(ok_3, [(not J.has_key(c_11, "vil")), "an old save stays without villages"])
			var _f234 = func():
				J.fcall(all_1, [])
				for s_6 in J.iter(["Standing", "This week's favor", "They will not deal with you", "Escort the cart: a fight on the road", "Pay tribute: 750 gold, standing +5", "Greyhollow: your standing is now Friendly (a favor done)", "You pay Miller's Ford a tribute of 750 gold. They take it, and remember it.", "The villages"]):
					J.fcall(ok_3, [(not J.eq(J.fcall(tr_2, [s_6]), s_6)), ("tr " + J.s(s_6))])
					pass
				var h_8 = L_UiMap.cxVillagesHTML()
				for v_5 in J.iter(L_GameVillages.VIL_IDS):
					J.fcall(ok_3, [J.mc_includes(h_8, J.mc_replace(J.g(J.gi(L_GameVillages.VILLAGES, v_5), "name"), J.re("'", "g"), "'"))])
					pass
				J.fcall(ok_3, [J.mc_includes(h_8, "Favors")])
				var _f235 = func(id_26 = null):
					return J.gi(L_GamePlayer.TITLE, id_26)
				J.fcall(ok_3, [J.mc_every(["vl_mill", "vl_grey", "vl_aldric"], _f235)])
				var _o236 = L_GameVillages.vil("mill")
				var _t237 = L_GameVillages.VIL_ALLY
				if _o236 is Dictionary: _o236["st"] = _t237
				else: J.sk(_o236, "st", _t237)
				J.fcall(ok_3, [J.mcall((L_GamePlayer.TITLE.get("vl_mill") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "vl_mill")), "ok", [])])
				J.fcall(ok_3, [(not J.t(J.mcall((L_GamePlayer.TITLE.get("vl_grey") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "vl_grey")), "ok", [])))])
				var _f238 = func(t_4 = null):
					return J.eq((t_4.get("id") if t_4 is Dictionary else J.g(t_4, "id")), "villages")
				J.fcall(ok_3, [J.mc_some(L_GameSkillsMarket.TIPS, _f238)])
				J.fcall(eq_3, [J.gi((L_GameSkillsMarket.TIP_META.get("villages") if L_GameSkillsMarket.TIP_META is Dictionary else J.g(L_GameSkillsMarket.TIP_META, "villages")), 1.0), "villages"])
			return J.fcall(J.get_global("steps"), [["the road and the save: a pilgrim spared or taken moves Saint Aldric's; S.vil survives a save and bad data is cleaned", _f229], ["Turkish, the Codex page, the titles and the tip", _f234]])
		J.fcall(test_3, ["Villages: the road and the save: a pilgrim spared or taken moves Saint Aldric's; S.vil survives a save and bad data is cleaned (and 1 more)", _f228])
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
		var _f240 = func():
			J.fcall(all_1, [])
			var w0_1 = ((J.n(L_GameData.WATCHES) - J.m_floor(J.div(J.n(L_GameMap.tripSteps("vm")), J.n(L_GameMap.MAP_STEP)))) - 1.0)
			J.fcall(eq_3, [J.fcall(raid, ["mill"]), ""])
			J.fcall(eq_3, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
			J.fcall(eq_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sv"), "raid"])
			J.fcall(eq_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "svV"), "mill"])
			J.fcall(eq_3, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), w0_1, "a watch"])
			J.fcall(eq_3, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")), 4.0])
			J.fcall(ok_3, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "elite"), "the best"])
			J.fcall(eq_3, [L_GameRoads.svWhere((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))), "Miller's Ford"])
			J.fcall(all_1, [])
			J.fcall(eq_3, [J.fcall(raid, ["aldric"]), ""])
			J.fcall(eq_3, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "base"), (L_GameVillages.KNIGHT[0] if L_GameVillages.KNIGHT is Array and L_GameVillages.KNIGHT.size() > 0 else J.gi(L_GameVillages.KNIGHT, 0.0)), "the knight defends"])
			J.fcall(all_1, [])
			J.sk((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "knight", 1.0)
			J.sk(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "aldric"), "st", 100.0)
			J.fcall(eq_3, [J.fcall(raid, ["aldric"]), ""])
			var _f241 = func(e_13 = null):
				return (not J.eq((e_13.get("base") if e_13 is Dictionary else J.g(e_13, "base")), (L_GameVillages.KNIGHT[0] if L_GameVillages.KNIGHT is Array and L_GameVillages.KNIGHT.size() > 0 else J.gi(L_GameVillages.KNIGHT, 0.0))))
			J.fcall(ok_3, [J.mc_every(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f241), "not when he rides with you"])
			J.fcall(all_1, [])
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 1.0
			else: J.sk(L_GameData.S, "watches", 1.0)
			J.fcall(ok_3, [(not J.t(L_GameVillages.raidStart("vm"))), "not on the last watch"])
		J.fcall(test_3, ["Villages: a raid walks there, spends a watch and fights the militia and the village's best (Saint Aldric's knight unless he rides with you)", _f240])
		var _f242 = func():
			J.fcall(all_1, [])
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 40.0
			else: J.sk(L_GameData.S, "dread", 40.0)
			if L_GameData.S is Dictionary: L_GameData.S["siege"] = ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {})
			else: J.sk(L_GameData.S, "siege", ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {}))
			var g_10 = L_GamePhasesTown.sg()
			if g_10 is Dictionary: g_10["next"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 6.0)
			else: J.sk(g_10, "next", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 6.0))
			if g_10 is Dictionary: g_10["pending"] = false
			else: J.sk(g_10, "pending", false)
			if g_10 is Dictionary: g_10["tier"] = 1.0
			else: J.sk(g_10, "tier", 1.0)
			if g_10 is Dictionary: g_10["streak"] = 1.0
			else: J.sk(g_10, "streak", 1.0)
			var gold_ = J.g(L_GameData.S, "gold")
			var pop = J.g(L_GameVillages.vil("grey"), "pop")
			J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore", 0.0)
			J.fcall(eq_3, [J.fcall(raid, ["grey"]), ""])
			var _f243 = func(e_14 = null):
				if e_14 is Dictionary: e_14["hp"] = 0.0
				else: J.sk(e_14, "hp", 0.0)
				if e_14 is Dictionary: e_14["dead"] = true
				else: J.sk(e_14, "dead", true)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f243)
			L_GameRuns.roomWon()
			J.fcall(ok_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")])
			var B = J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")
			J.fcall(ok_3, [(J.le((float(B.size()) if B is Array else J.length_(B)), (L_GameVillages.VIL_RAID_N[1] if L_GameVillages.VIL_RAID_N is Array and L_GameVillages.VIL_RAID_N.size() > 1 else J.gi(L_GameVillages.VIL_RAID_N, 1.0))) if J.t(J.ge((float(B.size()) if B is Array else J.length_(B)), (L_GameVillages.VIL_RAID_N[0] if L_GameVillages.VIL_RAID_N is Array and L_GameVillages.VIL_RAID_N.size() > 0 else J.gi(L_GameVillages.VIL_RAID_N, 0.0)))) else J.ge((float(B.size()) if B is Array else J.length_(B)), (L_GameVillages.VIL_RAID_N[0] if L_GameVillages.VIL_RAID_N is Array and L_GameVillages.VIL_RAID_N.size() > 0 else J.gi(L_GameVillages.VIL_RAID_N, 0.0)))), "bodies"])
			var _f244 = func(b_10 = null):
				return (J.mc_includes(["Miner", "Foreman"], J.g((b_10.get("c") if b_10 is Dictionary else J.g(b_10, "c")), "name")) if J.t(J.eq(J.g((b_10.get("c") if b_10 is Dictionary else J.g(b_10, "c")), "cd"), "hardened")) else J.eq(J.g((b_10.get("c") if b_10 is Dictionary else J.g(b_10, "c")), "cd"), "hardened"))
			J.fcall(ok_3, [J.mc_every(B, _f244), "Greyhollow's people"])
			J.fcall(eq_3, [L_GameGateRules.condRaise(J.g((B[0] if B is Array and B.size() > 0 else J.gi(B, 0.0)), "c")), J.g((L_GameGateRules.CORPSE_CONDS.get("hardened") if L_GameGateRules.CORPSE_CONDS is Dictionary else J.g(L_GameGateRules.CORPSE_CONDS, "hardened")), "raise")])
			J.fcall(ok_3, [J.gt(J.g(L_GameData.S, "gold"), gold_)])
			J.fcall(eq_3, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"), 2.0])
			var _t245 = J.le(J.g(L_GameVillages.vil("grey"), "pop"), (J.n(pop) - J.n((L_GameVillages.VIL_RAID_POP[0] if L_GameVillages.VIL_RAID_POP is Array and L_GameVillages.VIL_RAID_POP.size() > 0 else J.gi(L_GameVillages.VIL_RAID_POP, 0.0)))))
			J.fcall(ok_3, [(J.ge(J.g(L_GameVillages.vil("grey"), "pop"), (J.n(pop) - J.n((L_GameVillages.VIL_RAID_POP[1] if L_GameVillages.VIL_RAID_POP is Array and L_GameVillages.VIL_RAID_POP.size() > 1 else J.gi(L_GameVillages.VIL_RAID_POP, 1.0))))) if (_t245 is Array or _t245 is Dictionary or (_t245 and _t245 == _t245)) else _t245)])
			J.fcall(eq_3, [L_GameVillages.vilSt("grey"), (J.n(L_GameVillages.VIL_ST0) - J.n(L_GameVillages.VIL_RAID_ST))])
			J.fcall(eq_3, [L_GameVillages.vilSt("mill"), (J.n(L_GameVillages.VIL_ST0) - J.n(L_GameVillages.VIL_RAID_ALL))])
			J.fcall(eq_3, [L_GameVillages.vilSt("aldric"), (J.n(L_GameVillages.VIL_ST0) - J.n(L_GameVillages.VIL_RAID_ALL))])
			J.fcall(eq_3, [L_GameDread.dreadOf(), J.add(40.0, L_GameVillages.VIL_RAID_DREAD)])
			J.fcall(eq_3, [(g_10.get("next") if g_10 is Dictionary else J.g(g_10, "next")), (J.n(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 6.0)) - J.n(L_GameVillages.VIL_RAID_SOONER)), "sooner"])
			J.fcall(eq_3, [(g_10.get("tier") if g_10 is Dictionary else J.g(g_10, "tier")), 1.0, "no tier: the bots lost their early sieges with it"])
			J.fcall(eq_3, [(g_10.get("rd") if g_10 is Dictionary else J.g(g_10, "rd")), 1.0])
			var a_5 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_3, [J.g((a_5.get("siege") if a_5 is Dictionary else J.g(a_5, "siege")), "rd"), 1.0, "saved"])
			J.fcall(eq_3, [L_GameVillages.raidInquisition(), "", "once until that siege"])
			L_GameVillages.raidTierBack()
			J.fcall(ok_3, [(not J.t((g_10.get("rd") if g_10 is Dictionary else J.g(g_10, "rd"))))])
			var _f246 = func(e_15 = null):
				return J.mc_test(_RE30, (e_15.get("m") if e_15 is Dictionary else J.g(e_15, "m")))
			J.fcall(ok_3, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), _f246)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			var c_12 = J.call_static("Object", "assign", [{}, J.g((B[0] if B is Array and B.size() > 0 else J.gi(B, 0.0)), "c")])
			var m_11 = null
			J.fcall(ok_3, [((L_GameSkillsMarket.TRAITS.get("thick") if L_GameSkillsMarket.TRAITS is Dictionary else J.g(L_GameSkillsMarket.TRAITS, "thick")) if J.t(J.eq(J.g((L_GameGateRules.CORPSE_CONDS.get("hardened") if L_GameGateRules.CORPSE_CONDS is Dictionary else J.g(L_GameGateRules.CORPSE_CONDS, "hardened")), "trait"), "thick")) else J.eq(J.g((L_GameGateRules.CORPSE_CONDS.get("hardened") if L_GameGateRules.CORPSE_CONDS is Dictionary else J.g(L_GameGateRules.CORPSE_CONDS, "hardened")), "trait"), "thick")), "its trait is real"])
		J.fcall(test_3, ["Villages: a won raid takes its people as bodies (+15, a trait), gold and goods; standing, the dread and the Inquisition pay for it", _f242])
		var _f247 = func():
			var _f248 = func():
				J.fcall(all_1, [])
				var _o249 = L_GameVillages.vil("mill")
				var _t250 = 10.0
				if _o249 is Dictionary: _o249["pop"] = _t250
				else: J.sk(_o249, "pop", _t250)
				J.fcall(eq_3, [J.fcall(raid, ["mill"]), ""])
				var _f251 = func(e_16 = null):
					if e_16 is Dictionary: e_16["hp"] = 0.0
					else: J.sk(e_16, "hp", 0.0)
					if e_16 is Dictionary: e_16["dead"] = true
					else: J.sk(e_16, "dead", true)
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f251)
				L_GameRuns.roomWon()
				J.fcall(ok_3, [L_GameVillages.vilGone("mill")])
				J.fcall(eq_3, [J.g(L_GameVillages.vil("mill"), "pop"), 0.0])
				J.fcall(ok_3, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "vil_mill3"), "its last passage"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				var _f252 = func(o_9 = null):
					return (not J.t((o_9.get("why") if o_9 is Dictionary else J.g(o_9, "why"))))
				J.fcall(eq_3, [J.length_(J.mc_filter(L_GameVillages.vilOpts("mill"), _f252)), 0.0, "nothing to do"])
				var _f253 = func(o_10 = null):
					return J.eq((o_10.get("k") if o_10 is Dictionary else J.g(o_10, "k")), "raid")
				J.fcall(ok_3, [(not J.mc_some(L_GameVillages.vilOpts("mill"), _f253)), "no raid"])
				J.fcall(eq_3, [L_GameVillages.stand("mill", 10.0), 0.0, "standing is gone with them"])
				J.fcall(ok_3, [(not J.t(L_GameVillages.favOpen("mill", "den")))])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
				else: J.sk(L_UiIcons.ui, "gsub", "valley")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["vsel"] = "vm"
				else: J.sk(L_UiIcons.ui, "vsel", "vm")
				J.fcall(ok_3, [J.mc_includes(J.fcall(renderAll_3, ["gone"]), "Abandoned")])
				J.fcall(eq_3, [L_GameVillages.vilGyK(J.g((L_GameVillages.VILLAGES.get("mill") if L_GameVillages.VILLAGES is Dictionary else J.g(L_GameVillages.VILLAGES, "mill")), "gy")), L_GameVillages.VIL_GY_BIG])
				J.fcall(eq_3, [L_GameVillages.vilGyK("gy2"), 1.0])
				J.fcall(ok_3, [(not J.t(J.mcall((L_GamePlayer.TITLE.get("vl_empty") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "vl_empty")), "ok", [])))])
				var _f254 = func(v_7 = null):
					var _o255 = L_GameVillages.vil(v_7)
					var _t256 = 1.0
					if _o255 is Dictionary: _o255["gone"] = _t256
					else: J.sk(_o255, "gone", _t256)
					var _o257 = L_GameVillages.vil(v_7)
					var _t258 = 0.0
					if _o257 is Dictionary: _o257["pop"] = _t258
					else: J.sk(_o257, "pop", _t258)
				J.mc_forEach(L_GameVillages.VIL_IDS, _f254)
				J.fcall(ok_3, [J.mcall((L_GamePlayer.TITLE.get("vl_empty") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "vl_empty")), "ok", [])])
			var _f259 = func():
				J.fcall(all_1, [])
				var _t260 = {"siege": 1.0, "room": 0.0, "log": [], "events": []}
				if L_GameData.S is Dictionary: L_GameData.S["run"] = _t260
				else: J.sk(L_GameData.S, "run", _t260)
				var r_7 = _t260
				J.fcall(ok_3, [(not J.t(L_GameVillages.vilAid(r_7))), "not yet"])
				var _o261 = L_GameVillages.vil("mill")
				var _t262 = L_GameVillages.VIL_ALLY
				if _o261 is Dictionary: _o261["st"] = _t262
				else: J.sk(_o261, "st", _t262)
				J.fcall(ok_3, [L_GameVillages.vilAid(r_7)])
				J.fcall(eq_3, [(r_7.get("room") if r_7 is Dictionary else J.g(r_7, "room")), 1.0])
				var _t263 = {"siege": 1.0, "room": 0.0, "log": [], "events": []}
				if L_GameData.S is Dictionary: L_GameData.S["run"] = _t263
				else: J.sk(L_GameData.S, "run", _t263)
				var r2 = _t263
				J.fcall(ok_3, [(not J.t(L_GameVillages.vilAid(r2))), "once a week"])
				var _o264 = L_GameData.S
				var _t265 = J.add((_o264.get("day") if _o264 is Dictionary else J.g(_o264, "day")), 7.0)
				if _o264 is Dictionary: _o264["day"] = _t265
				else: J.sk(_o264, "day", _t265)
				J.fcall(ok_3, [L_GameVillages.vilAid(r2)])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				var e0 = L_GameTown2.embDays(1.0)
				var _o266 = L_GameVillages.vil("mill")
				var _t267 = 100.0
				if _o266 is Dictionary: _o266["st"] = _t267
				else: J.sk(_o266, "st", _t267)
				J.fcall(eq_3, [L_GameTown2.embDays(1.0), J.add(e0, L_GameVillages.VIL_EMB)])
			var _f268 = func():
				J.fcall(all_1, [])
				var _o269 = L_GameVillages.vil("grey")
				var _t270 = L_GameVillages.VIL_ALLY
				if _o269 is Dictionary: _o269["st"] = _t270
				else: J.sk(_o269, "st", _t270)
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore", 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 8.0
				else: J.sk(L_GameData.S, "day", 8.0)
				L_GameVillages.vilDawn()
				J.fcall(eq_3, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"), L_GameVillages.VIL_ALLY_ORE])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 9.0
				else: J.sk(L_GameData.S, "day", 9.0)
				L_GameVillages.vilDawn()
				J.fcall(eq_3, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"), L_GameVillages.VIL_ALLY_ORE, "once a week"])
				J.fcall(ok_3, [(not J.t(L_GameVillages.vilForge()))])
				var _o271 = L_GameVillages.vil("grey")
				var _t272 = 100.0
				if _o271 is Dictionary: _o271["st"] = _t272
				else: J.sk(_o271, "st", _t272)
				J.fcall(ok_3, [L_GameVillages.vilForge()])
			return J.fcall(J.get_global("steps"), [["emptied of people a village is abandoned for good; its graveyard digs twice as deep; all three empty is Empty Valley", _f248], ["Miller's Ford in allegiance holds a siege's first wave once a week; at +100 its salt keeps the Embalmery's bodies longer", _f259], ["Greyhollow in allegiance delivers ore each week; at +100 its forge-master reforges at the best roll", _f268]])
		J.fcall(test_3, ["Villages: emptied of people a village is abandoned for good; its graveyard digs twice as deep; all three empty is Empty Valley (and 2 more)", _f247])
		var _f273 = func():
			var _f274 = func():
				J.fcall(all_1, [])
				var m_12 = {"spec": null}
				var _o275 = L_GameVillages.vil("aldric")
				var _t276 = L_GameVillages.VIL_ALLY
				if _o275 is Dictionary: _o275["st"] = _t276
				else: J.sk(_o275, "st", _t276)
				J.fcall(eq_3, [L_GameArmy.healK(m_12), J.add(1.0, L_GameVillages.VIL_BLESS), "blessed"])
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				var _o277 = L_GameVillages.vil("aldric")
				var _t278 = 95.0
				if _o277 is Dictionary: _o277["st"] = _t278
				else: J.sk(_o277, "st", _t278)
				L_GameVillages.stand("aldric", 10.0)
				J.fcall(ok_3, [J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "knight"), "sworn"])
				J.fcall(ok_3, [J.mcall((L_GamePlayer.TITLE.get("vl_knight") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "vl_knight")), "ok", [])])
				var _f279 = func(n_12 = null):
					return J.mc_test(_RE31, (n_12.get("m") if n_12 is Dictionary else J.g(n_12, "m")))
				J.fcall(ok_3, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f279)])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "g0")
				var n0_1 = J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
				L_GameRuns.startRun(0.0)
				var _f280 = func(x_4 = null):
					return ((x_4.get("thrall") if x_4 is Dictionary else J.g(x_4, "thrall")) if J.t((x_4.get("knight") if x_4 is Dictionary else J.g(x_4, "knight"))) else (x_4.get("knight") if x_4 is Dictionary else J.g(x_4, "knight")))
				J.fcall(ok_3, [J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f280), "he rides"])
				var _f281 = func(x_5 = null):
					return ((not J.t((x_5.get("wall") if x_5 is Dictionary else J.g(x_5, "wall")))) if J.t((not J.t((x_5.get("thrall") if x_5 is Dictionary else J.g(x_5, "thrall"))))) else (not J.t((x_5.get("thrall") if x_5 is Dictionary else J.g(x_5, "thrall")))))
				J.fcall(eq_3, [L_GameSkillsMarket.armyUsed(), J.add(J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f281)), L_GameSkillsMarket.raidHeld(false)), "holds no slot"])
				var _f282 = func(x_6 = null):
					return (x_6.get("knight") if x_6 is Dictionary else J.g(x_6, "knight"))
				var k_11 = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f282)
				J.fcall(eq_3, [(k_11.get("nick") if k_11 is Dictionary else J.g(k_11, "nick")), L_GameVillages.KNIGHT_NICK])
				J.fcall(ok_3, [(J.gt((k_11.get("atk") if k_11 is Dictionary else J.g(k_11, "atk")), 0.0) if J.t(J.gt((k_11.get("maxHp") if k_11 is Dictionary else J.g(k_11, "maxHp")), 0.0)) else J.gt((k_11.get("maxHp") if k_11 is Dictionary else J.g(k_11, "maxHp")), 0.0))])
				var g_11 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				var _f283 = func(x_7 = null):
					return (x_7.get("knight") if x_7 is Dictionary else J.g(x_7, "knight"))
				J.fcall(ok_3, [(not J.mc_some((g_11.get("army") if g_11 is Dictionary else J.g(g_11, "army")), _f283)), "never saved past the fight"])
				L_GameRuns.returnTown()
				var _f284 = func(x_8 = null):
					return (x_8.get("knight") if x_8 is Dictionary else J.g(x_8, "knight"))
				J.fcall(ok_3, [(not J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f284)), "home again"])
				J.fcall(eq_3, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), n0_1])
				var _t285 = {"siege": 1.0, "room": 0.0, "log": [], "events": []}
				if L_GameData.S is Dictionary: L_GameData.S["run"] = _t285
				else: J.sk(L_GameData.S, "run", _t285)
				var r_8 = _t285
				J.fcall(ok_3, [L_GameVillages.knightJoin(r_8)])
				J.fcall(ok_3, [(not J.t(L_GameVillages.knightJoin(r_8))), "once"])
				L_GameVillages.knightLeave()
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				L_GameVillages.stand("aldric", (-50.0))
				J.fcall(ok_3, [(not J.t(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "knight"))), "he rides home"])
				J.fcall(ok_3, [(not J.t(L_GameVillages.knightJoin({}))), "gone"])
			var _f286 = func():
				J.fcall(all_1, [])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = {"log": [], "events": []}
				else: J.sk(L_GameData.S, "run", {"log": [], "events": []})
				var t_5 = {"id": "etest", "name": "Militia Spearman", "base": "Militia Spearman", "role": "vanguard", "boss": false, "hp": 10.0, "maxHp": 10.0, "atk": 2.0}
				var L__2 = [t_5]
				L_GameVillages.vilMobs(L__2, {"room": 0.0})
				J.fcall(eq_3, [(float(L__2.size()) if L__2 is Array else J.length_(L__2)), 1.0, "no hatred, no mob"])
				var _o287 = L_GameVillages.vil("grey")
				var _t288 = (-70.0)
				if _o287 is Dictionary: _o287["st"] = _t288
				else: J.sk(_o287, "st", _t288)
				var _o289 = L_GameVillages.vil("mill")
				var _t290 = (-90.0)
				if _o289 is Dictionary: _o289["st"] = _t290
				else: J.sk(_o289, "st", _t290)
				L__2 = [t_5]
				L_GameVillages.vilMobs(L__2, {"room": 0.0})
				J.fcall(eq_3, [(float(L__2.size()) if L__2 is Array else J.length_(L__2)), (1.0 + (2.0 * J.n(L_GameVillages.VIL_MOB)))])
				var _f291 = func(e_17 = null):
					return (e_17.get("id") if e_17 is Dictionary else J.g(e_17, "id"))
				J.fcall(eq_3, [J.g(J.new_obj("Set", [J.mc_map(L__2, _f291)]), "size"), (float(L__2.size()) if L__2 is Array else J.length_(L__2)), "new ids"])
				L__2 = [t_5]
				L_GameVillages.vilMobs(L__2, {"room": 1.0})
				J.fcall(eq_3, [(float(L__2.size()) if L__2 is Array else J.length_(L__2)), 1.0, "the first wave only"])
				var _o292 = L_GameVillages.vil("mill")
				var _t293 = 1.0
				if _o292 is Dictionary: _o292["gone"] = _t293
				else: J.sk(_o292, "gone", _t293)
				L__2 = [t_5]
				L_GameVillages.vilMobs(L__2, {"room": 0.0})
				J.fcall(eq_3, [(float(L__2.size()) if L__2 is Array else J.length_(L__2)), J.add(1.0, L_GameVillages.VIL_MOB), "the empty send no one"])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
			return J.fcall(J.get_global("steps"), [["Saint Aldric's blessing stays in allegiance; at +100 its knight swears, rides in every gate run and siege, and leaves when trust falls", _f274], ["a village at -60 or worse sends a mob with the first wave of each siege", _f286]])
		J.fcall(test_3, ["Villages: Saint Aldric's blessing stays in allegiance; at +100 its knight swears, rides in every gate run and siege, and leaves when trust falls (and 1 more)", _f273])
		var _f294 = func():
			J.fcall(all_1, [])
			var _f295 = func(x_9 = null):
				return J.mc_startsWith((x_9.get("id") if x_9 is Dictionary else J.g(x_9, "id")), "vil_")
			J.fcall(eq_3, [J.length_(J.mc_filter(L_GameFaithStory.STORY, _f295)), 9.0])
			J.fcall(at_1, ["vm"])
			J.fcall(ok_3, [L_GameVillages.vilAct("vm", "salt")])
			J.fcall(ok_3, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "vil_mill1"), "first dealings"])
			var _o296 = L_GameVillages.vil("grey")
			var _t297 = 55.0
			if _o296 is Dictionary: _o296["st"] = _t297
			else: J.sk(_o296, "st", _t297)
			L_GameVillages.stand("grey", 10.0)
			J.fcall(ok_3, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "vil_grey2"), "allegiance"])
			var _o298 = L_GameVillages.vil("mill")
			var _t299 = 3.0
			if _o298 is Dictionary: _o298["aid"] = _t299
			else: J.sk(_o298, "aid", _t299)
			var _o300 = L_GameVillages.vil("aldric")
			var _t301 = 100.0
			if _o300 is Dictionary: _o300["st"] = _t301
			else: J.sk(_o300, "st", _t301)
			J.sk((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "knight", 1.0)
			var _o302 = L_GameVillages.vil("grey")
			var _t303 = 1.0
			if _o302 is Dictionary: _o302["gone"] = _t303
			else: J.sk(_o302, "gone", _t303)
			var _o304 = L_GameVillages.vil("grey")
			var _t305 = 0.0
			if _o304 is Dictionary: _o304["pop"] = _t305
			else: J.sk(_o304, "pop", _t305)
			var a_6 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			L_GamePlayer.normalizeSave(a_6)
			J.fcall(ok_3, [J.eq(J.fcall(canon_1, [(a_6.get("vil") if a_6 is Dictionary else J.g(a_6, "vil"))]), J.fcall(canon_1, [(L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))])), "round trip"])
			var b_11 = {"vil": {"mill": {"st": 10.0, "pop": 0.0}, "aldric": {"st": 100.0, "gone": 1.0}, "knight": 1.0}}
			L_GameVillages.vilFix(b_11)
			J.fcall(ok_3, [J.g(J.g((b_11.get("vil") if b_11 is Dictionary else J.g(b_11, "vil")), "mill"), "gone"), "no people, gone"])
			J.fcall(ok_3, [(not J.t(J.g((b_11.get("vil") if b_11 is Dictionary else J.g(b_11, "vil")), "knight"))), "no knight from an empty village"])
			for s_7 in J.iter(["Raid the village: a fight, a watch", "Farmhand", "Empty Valley", "The Knight's Oath", "Ser Aldwin of Saint Aldric's rides at your side.", "At +60: its knight rides with you"]):
				var _t306 = (not J.eq(J.fcall(tr_2, [s_7]), s_7))
				J.fcall(ok_3, [(_t306 if (_t306 is Array or _t306 is Dictionary or (_t306 and _t306 == _t306)) else J.mc_startsWith(s_7, "Ser")), ("tr " + J.s(s_7))])
				pass
			var h_9 = L_UiMap.cxVillagesHTML()
			var _t307 = J.mc_includes(h_9, "Raiding")
			var _t308 = (J.mc_includes(h_9, "Allegiance") if (_t307 is Array or _t307 is Dictionary or (_t307 and _t307 == _t307)) else _t307)
			J.fcall(ok_3, [(J.mc_includes(h_9, L_GameVillages.KNIGHT_NICK) if (_t308 is Array or _t308 is Dictionary or (_t308 and _t308 == _t308)) else _t308)])
		J.fcall(test_3, ["Villages: nine passages (first dealings, allegiance, abandonment), the save keeps PR B's state, Turkish and the Codex", _f294])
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
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs312)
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
		var _f320 = func():
			J.fcall(valley, [])
			var n_14 = J.fcall(nem[0], [{"g": 2.0}])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 8.0
			else: J.sk(L_GameData.S, "day", 8.0)
			J.fcall(eq_4, [L_GameSpokes.nemNode(n_14), "g2"])
			J.fcall(ok_4, [(not J.t(L_GameSpokes.nemOut(n_14)))])
			L_GameNemesis.nemDawn()
			J.fcall(eq_4, [(n_14.get("node") if n_14 is Dictionary else J.g(n_14, "node")), "cr", "g2 to the Crossroads (dist 1)"])
			J.fcall(ok_4, [L_GameSpokes.nemOut(n_14)])
			J.fcall(ok_4, [L_GameSpokes.nemEdge(n_14), "next to town"])
			J.fcall(week, [])
			L_GameNemesis.nemDawn()
			J.fcall(eq_4, [(n_14.get("node") if n_14 is Dictionary else J.g(n_14, "node")), "cr", "it stops there"])
			var _f321 = func(id_28 = null):
				return ((id_28 is String and id_28 == "T") if J.t((id_28 is String and id_28 == "T")) else true)
			J.fcall(ok_4, [J.mc_every(L_GameMap.MAP_IDS, _f321)])
			J.fcall(ok_4, [(not J.eq((n_14.get("node") if n_14 is Dictionary else J.g(n_14, "node")), "T"))])
			var m_13 = J.fcall(nem[0], [{"g": 6.0, "name": "Rind", "base": J.gi(J.gi(J.g((L_GameData.DUNGEONS[6] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 6 else J.gi(L_GameData.DUNGEONS, 6.0)), "mobs"), 0.0), 0.0), "role": J.gi(J.gi(J.g((L_GameData.DUNGEONS[6] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 6 else J.gi(L_GameData.DUNGEONS, 6.0)), "mobs"), 0.0), 1.0)}])
			J.fcall(week, [])
			L_GameNemesis.nemDawn()
			J.fcall(ok_4, [J.lt(L_GameMap.mapDist((m_13.get("node") if m_13 is Dictionary else J.g(m_13, "node")), "T"), L_GameMap.mapDist("g6", "T")), "g6 walks closer"])
			J.fcall(ok_4, [(not J.eq((m_13.get("node") if m_13 is Dictionary else J.g(m_13, "node")), "T"))])
			var h_10 = J.fcall(nem[0], [{"g": 0.0, "name": "Old Gnaw", "base": J.gi(J.gi(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "mobs"), 0.0), 0.0), "role": J.gi(J.gi(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "mobs"), 0.0), 1.0)}])
			J.fcall(week, [])
			L_GameNemesis.nemDawn()
			J.fcall(ok_4, [(not J.t(L_GameSpokes.nemOut(h_10))), "a gate next to town: it stays home behind its door"])
			J.fcall(ok_4, [(L_GameNemesis.nemAt(2.0) == null), "out walking: no sigil door at its gate"])
			J.fcall(ok_4, [J.eq(L_GameNemesis.nemAt(0.0), h_10)])
			L_GameSpokes.SPOKES_ON = false
			var p = J.fcall(nem[0], [{"g": 4.0, "name": "Graft", "base": J.gi(J.gi(J.g((L_GameData.DUNGEONS[4] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 4 else J.gi(L_GameData.DUNGEONS, 4.0)), "mobs"), 0.0), 0.0), "role": J.gi(J.gi(J.g((L_GameData.DUNGEONS[4] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 4 else J.gi(L_GameData.DUNGEONS, 4.0)), "mobs"), 0.0), 1.0)}])
			J.fcall(week, [])
			L_GameNemesis.nemDawn()
			J.fcall(ok_4, [(not J.t((p.get("node") if p is Dictionary else J.g(p, "node")))), "off: nobody walks"])
			J.fcall(ok_4, [(not J.t(L_GameSpokes.nemOut(n_14))), "off: all at home"])
			L_GameSpokes.SPOKES_ON = true
		J.fcall(test_4, ["Spokes: a nemesis walks one road a week toward town, never into it, and stops at the last node before it", _f320])
		var _f322 = func():
			var _f323 = func():
				J.fcall(valley, [])
				var n_15 = J.fcall(nem[0], [{"g": 2.0, "node": "cr"}])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
				J.fcall(ok_4, [L_GameMap.mapGo("cr", 1.0)])
				var E__1 = J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc")
				J.fcall(ok_4, [(J.eq((E__1.get("id") if E__1 is Dictionary else J.g(E__1, "id")), (n_15.get("id") if n_15 is Dictionary else J.g(n_15, "id"))) if J.t((J.eq((E__1.get("k") if E__1 is Dictionary else J.g(E__1, "k")), "nem") if (E__1 is Array or E__1 is Dictionary or (E__1 and E__1 == E__1)) else E__1)) else (J.eq((E__1.get("k") if E__1 is Dictionary else J.g(E__1, "k")), "nem") if (E__1 is Array or E__1 is Dictionary or (E__1 and E__1 == E__1)) else E__1)), "met"])
				J.fcall(ok_4, [J.mc_test(_RE32, L_GameRoads.encText(E__1))])
				var _f324 = func(o_12 = null):
					return J.eq((o_12.get("k") if o_12 is Dictionary else J.g(o_12, "k")), "fight")
				J.fcall(ok_4, [J.mc_some(L_GameRoads.encOpts(), _f324)])
				var _f325 = func(o_13 = null):
					return J.eq((o_13.get("k") if o_13 is Dictionary else J.g(o_13, "k")), "leave")
				J.fcall(ok_4, [J.mc_some(L_GameRoads.encOpts(), _f325)])
				J.fcall(ok_4, [L_GameRoads.encAct("leave")])
				J.fcall(ok_4, [(not J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc")))])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 0.0)
				J.fcall(ok_4, [L_GameMap.mapGo("cr", 1.0)])
				J.fcall(ok_4, [((not J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"))) if J.t((not J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc")))) else (not J.eq(J.g(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "k"), "nem"))), "once a week"])
				J.del((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc")
				J.fcall(week, [])
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				J.fcall(ok_4, [L_GameMap.mapGo("cr", 1.0)])
				J.fcall(ok_4, [(J.eq(J.g(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "k"), "nem") if J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc")) else J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc")), "a new week"])
				J.fcall(ok_4, [J.eq(L_GameRoads.encAct("fight"), "")])
				J.fcall(eq_4, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "svE"), "nem"])
				var _f326 = func(x_10 = null):
					return J.eq((x_10.get("nem") if x_10 is Dictionary else J.g(x_10, "nem")), (n_15.get("id") if n_15 is Dictionary else J.g(n_15, "id")))
				var e_18 = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f326)
				J.fcall(ok_4, [e_18, "the nemesis"])
				J.fcall(eq_4, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")), 3.0])
				if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "Bones", "kind": "Tunnel Rat", "lvl": 5.0, "day": 1.0, "tr": []}]
				else: J.sk(L_GameData.S, "memorial", [{"nick": "Bones", "kind": "Tunnel Rat", "lvl": 5.0, "day": 1.0, "tr": []}])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph", {})
				L_GameNemesis.nemSlain(e_18, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
				J.fcall(ok_4, [(not J.t(J.length_(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else [])))), "avenged"])
				J.fcall(eq_4, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "av"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
				J.fcall(eq_4, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "avw"), "The Crossroads", "the headstone says where"])
				J.fcall(valley, [])
				var w_4 = J.fcall(nem[0], [{"g": 1.0, "node": "fd"}])
				var r_9 = {"di": 1.0, "loot": [], "spoils": [], "doors": [], "log": []}
				if L_GameData.S is Dictionary: L_GameData.S["run"] = r_9
				else: J.sk(L_GameData.S, "run", r_9)
				var inv = J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))
				L_GameSpokes.nemLair(r_9)
				J.fcall(eq_4, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), J.add(inv, 1.0), "a piece of its victims' gear"])
				J.fcall(eq_4, [(w_4.get("lr") if w_4 is Dictionary else J.g(w_4, "lr")), 1.0])
				L_GameSpokes.nemLair(r_9)
				J.fcall(eq_4, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), J.add(inv, 1.0), "once a walk"])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
			var _f327 = func():
				J.fcall(valley, [])
				var n_16 = J.fcall(nem[0], [{"g": 2.0, "node": "cr"}])
				var r_10 = {"tier": 1.0, "room": 0.0, "rooms": 3.0, "road": "grave", "di": 2.0, "log": []}
				if L_GameData.S is Dictionary: L_GameData.S["run"] = r_10
				else: J.sk(L_GameData.S, "run", r_10)
				L_GameSpokes.nemSiegeJoin(r_10)
				J.fcall(eq_4, [(r_10.get("nemSg") if r_10 is Dictionary else J.g(r_10, "nemSg")), (n_16.get("id") if n_16 is Dictionary else J.g(n_16, "id"))])
				J.fcall(eq_4, [(n_16.get("sg") if n_16 is Dictionary else J.g(n_16, "sg")), 1.0])
				var first = L_GameSiege2.siegeWaveList(r_10, 30.0, 2.0)
				var _f328 = func(e_19 = null):
					return (e_19.get("nem") if e_19 is Dictionary else J.g(e_19, "nem"))
				J.fcall(ok_4, [(not J.mc_some(first, _f328)), "not in the first wave"])
				if r_10 is Dictionary: r_10["room"] = 2.0
				else: J.sk(r_10, "room", 2.0)
				var last = L_GameSiege2.siegeWaveList(r_10, 30.0, 2.0)
				var _f329 = func(x_11 = null):
					return J.eq((x_11.get("nem") if x_11 is Dictionary else J.g(x_11, "nem")), (n_16.get("id") if n_16 is Dictionary else J.g(n_16, "id")))
				var e_20 = J.mc_find(last, _f329)
				J.fcall(ok_4, [e_20, "in the last wave"])
				J.fcall(ok_4, [((e_20.get("elite") if e_20 is Dictionary else J.g(e_20, "elite")) if J.t((e_20.get("living") if e_20 is Dictionary else J.g(e_20, "living"))) else (e_20.get("living") if e_20 is Dictionary else J.g(e_20, "living")))])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				L_GameSpokes.spkSiegeEnd()
				J.fcall(eq_4, [L_GameSpokes.nemNode(n_16), "g2", "home"])
				J.fcall(ok_4, [(not J.t((n_16.get("sg") if n_16 is Dictionary else J.g(n_16, "sg"))))])
			return J.fcall(J.get_global("steps"), [["a road through a nemesis meets it once a week; the fight is its own, with two of its kind; the lair pays once a walk", _f323], ["at the town's edge a nemesis joins the next siege's last wave, then goes back to its gate", _f327]])
		J.fcall(test_4, ["Spokes: a road through a nemesis meets it once a week; the fight is its own, with two of its kind; the lair pays once a walk (and 1 more)", _f322])
		var _f330 = func():
			J.fcall(valley, [])
			var _f331 = func(v_8 = null):
				J.sk(J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v_8), "st", 0.0)
			J.mc_forEach(L_GameVillages.VIL_IDS, _f331)
			var n_17 = J.fcall(nem[0], [{"g": 4.0, "name": "Graft", "base": J.gi(J.gi(J.g((L_GameData.DUNGEONS[4] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 4 else J.gi(L_GameData.DUNGEONS, 4.0)), "mobs"), 0.0), 0.0), "role": J.gi(J.gi(J.g((L_GameData.DUNGEONS[4] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 4 else J.gi(L_GameData.DUNGEONS, 4.0)), "mobs"), 0.0), 1.0)}])
			J.fcall(ok_4, [J.mc_includes(L_GameSpokes.nemVilOf(n_17), "grey"), "g4 is next to Greyhollow"])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 8.0
			else: J.sk(L_GameData.S, "day", 8.0)
			var i_4 = 0.0
			var _first332 = true
			while true:
				if not _first332:
					i_4 = J.n(i_4) + 1.0
					pass
				_first332 = false
				if not (J.lt(i_4, 7.0)):
					break
				L_GameSpokes.spkDawn()
				var _o333 = L_GameData.S
				var _t334 = J.n((_o333.get("day") if _o333 is Dictionary else J.g(_o333, "day")))
				if _o333 is Dictionary: _o333["day"] = _t334 + 1.0
				else: J.sk(_o333, "day", _t334 + 1.0)
				pass
			J.fcall(eq_4, [L_GameVillages.vilSt("grey"), (-7.0)])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 14.0
			else: J.sk(L_GameData.S, "day", 14.0)
			L_GameSpokes.spkDawn()
			L_GameSpokes.spkDawn()
			J.fcall(eq_4, [L_GameVillages.vilSt("grey"), (-7.0), "at most -7 a week"])
			J.fcall(eq_4, [L_GameVillages.vilSt("mill"), 0.0, "not its neighbour"])
			var s0 = L_GameVillages.vilSt("grey")
			L_GameSpokes.spkSlain(n_17)
			J.fcall(eq_4, [L_GameVillages.vilSt("grey"), J.add(s0, L_GameSpokes.SPK_SLAIN)])
			J.fcall(eq_4, [J.g(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "grey"), "dbl"), 1.0])
			var f = L_GameVillages.vilFav("grey")
			if f is Dictionary: f["done"] = 0.0
			else: J.sk(f, "done", 0.0)
			var s1 = L_GameVillages.vilSt("grey")
			L_GameVillages.favDone("grey")
			J.fcall(eq_4, [L_GameVillages.vilSt("grey"), J.add(s1, ((2.0 * J.n(L_GameVillages.VIL_FAV)) * J.n(L_GameWx.wxFav()))), "double"])
			J.fcall(ok_4, [(not J.t(J.g(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "grey"), "dbl"))), "once"])
			var g_12 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [L_GameData.S, {"vil": J.call_static("Object", "assign", [(L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), {"mill": J.call_static("Object", "assign", [J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "mill"), {"dbl": 1.0}])}])}])])]))
			J.fcall(eq_4, [J.g(J.g((g_12.get("vil") if g_12 is Dictionary else J.g(g_12, "vil")), "mill"), "dbl"), 1.0, "the save keeps it"])
		J.fcall(test_4, ["Spokes: a nemesis next to a village costs it a point a day, seven a week at most; its death pays +10 once and doubles the next favor", _f330])
		var _f335 = func():
			J.fcall(valley, [])
			var n_18 = J.fcall(nem[0], [{"arch": 1.0, "k": 3.0}])
			var day = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			var lead = L_GameSpokes.spkArch("robbers", day)
			J.fcall(ok_4, [((lead.get("arch") if lead is Dictionary else J.g(lead, "arch")) if J.t((J.eq((lead.get("nem") if lead is Dictionary else J.g(lead, "nem")), (n_18.get("id") if n_18 is Dictionary else J.g(n_18, "id"))) if (lead is Array or lead is Dictionary or (lead and lead == lead)) else lead)) else (J.eq((lead.get("nem") if lead is Dictionary else J.g(lead, "nem")), (n_18.get("id") if n_18 is Dictionary else J.g(n_18, "id"))) if (lead is Array or lead is Dictionary or (lead and lead == lead)) else lead))])
			J.fcall(eq_4, [(n_18.get("cr") if n_18 is Dictionary else J.g(n_18, "cr")), day])
			J.fcall(ok_4, [(not J.t(L_GameSpokes.spkArch("robbers", day))), "one a week"])
			var _o336 = L_GameData.S
			var _t337 = J.add((_o336.get("day") if _o336 is Dictionary else J.g(_o336, "day")), 7.0)
			if _o336 is Dictionary: _o336["day"] = _t337
			else: J.sk(_o336, "day", _t337)
			J.fcall(ok_4, [(not J.t(L_GameSpokes.spkArch("robbers", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))), "28 days"])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = J.add(day, 28.0)
			else: J.sk(L_GameData.S, "day", J.add(day, 28.0))
			J.fcall(ok_4, [L_GameSpokes.spkArch("robbers", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "a month later"])
			var L__3 = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "Bones", "kind": "Tunnel Rat", "lvl": 5.0, "day": 1.0, "tr": []}]
			else: J.sk(L_GameData.S, "memorial", [{"nick": "Bones", "kind": "Tunnel Rat", "lvl": 5.0, "day": 1.0, "tr": []}])
			L_GameSpokes.spkArchAfter(L__3, {"fallen": [lead]}, [lead])
			J.fcall(ok_4, [(not J.t(J.length_(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []))))])
			J.fcall(eq_4, [(L__3.get("nemD") if L__3 is Dictionary else J.g(L__3, "nemD")), 1.0])
			J.fcall(eq_4, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "avw"), "your crypt"])
			J.fcall(ok_4, [J.mc_test(_RE33, L_GameCrypt.crLine(J.call_static("Object", "assign", [L__3, {"band": "robbers", "won": true}])))])
			var m_14 = J.fcall(nem[0], [{"arch": 1.0, "k": 3.0, "name": "Rind"}])
			var _o338 = L_GameData.S
			var _t339 = J.add((_o338.get("day") if _o338 is Dictionary else J.g(_o338, "day")), 7.0)
			if _o338 is Dictionary: _o338["day"] = _t339
			else: J.sk(_o338, "day", _t339)
			var l2 = L_GameSpokes.spkArch("robbers", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			var wk = J.bor((m_14.get("wk") if m_14 is Dictionary else J.g(m_14, "wk")), 0.0)
			L_GameSpokes.spkArchAfter({"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, {"fallen": []}, [l2])
			J.fcall(eq_4, [(m_14.get("wk") if m_14 is Dictionary else J.g(m_14, "wk")), J.add(wk, 1.0), "a level stronger"])
			var u_1 = {"n": "X", "hp": 40.0, "maxHp": 100.0, "arch": 1.0}
			var lines_1 = []
			L_GameSpokes.spkWind(u_1, 0.0, lines_1)
			J.fcall(ok_4, [((u_1.get("archU") if u_1 is Dictionary else J.g(u_1, "archU")) if J.t(J.gt((u_1.get("hp") if u_1 is Dictionary else J.g(u_1, "hp")), 40.0)) else J.gt((u_1.get("hp") if u_1 is Dictionary else J.g(u_1, "hp")), 40.0)), "second wind"])
			var h_11 = (u_1.get("hp") if u_1 is Dictionary else J.g(u_1, "hp"))
			if u_1 is Dictionary: u_1["hp"] = 10.0
			else: J.sk(u_1, "hp", 10.0)
			L_GameSpokes.spkWind(u_1, 0.0, lines_1)
			J.fcall(eq_4, [(u_1.get("hp") if u_1 is Dictionary else J.g(u_1, "hp")), 10.0, "once"])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 1.0, "bell": 2.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 1.0, "bell": 2.0}]))
			if L_GameData.S is Dictionary: L_GameData.S["crypt"] = {"rooms": [{"t": "treasure", "tr": []}], "share": 0.1, "next": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
			else: J.sk(L_GameData.S, "crypt", {"rooms": [{"t": "treasure", "tr": []}], "share": 0.1, "next": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
			var n3 = J.fcall(nem[0], [{"arch": 1.0, "k": 3.0, "name": "Blot", "cr": 0.0}])
			if L_GameData.S is Dictionary: L_GameData.S["spk"] = {}
			else: J.sk(L_GameData.S, "spk", {})
			var _t340 = J.eq(L_GameSpokes.spkArchNext((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), n3)
			var _t341 = (_t340 if (_t340 is Array or _t340 is Dictionary or (_t340 and _t340 == _t340)) else J.eq(L_GameSpokes.spkArchNext((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), m_14))
			J.fcall(ok_4, [(_t341 if (_t341 is Array or _t341 is Dictionary or (_t341 and _t341 == _t341)) else true)])
		J.fcall(test_4, ["Spokes: an arch-nemesis leads at most one raid in 28 days; falling, it is avenged; getting away, it grows", _f335])
		var _f342 = func():
			J.fcall(valley, [])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 1.0}]))
			if not J.t(L_GameCrypt.cryptOpen()):
				return J.fcall(ok_4, [true, "no town"])
				pass
			var _f343 = func(v_9 = null):
				J.sk(J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v_9), "st", 0.0)
			J.mc_forEach(L_GameVillages.VIL_IDS, _f343)
			J.fcall(ok_4, [(not J.mc_includes(L_GameCrypt.crBandsOpen(), "village"))])
			J.sk(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "mill"), "st", (-40.0))
			J.fcall(ok_4, [J.mc_includes(L_GameCrypt.crBandsOpen(), "village")])
			J.fcall(eq_4, [L_GameSpokes.spkVbOpen((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "mill"])
			L_GameSpokes.spkVbSet("mill")
			var P_ = L_GameCrypt.crParty("village", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			J.fcall(eq_4, [(float(P_.size()) if P_ is Array else J.length_(P_)), 3.0])
			J.fcall(eq_4, [J.g((P_[0] if P_ is Array and P_.size() > 0 else J.gi(P_, 0.0)), "n"), "Farmhand"])
			var L__4 = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "band": "village", "v": "mill"}
			L_GameSpokes.spkVbAfter(L__4, true)
			J.fcall(eq_4, [L_GameVillages.vilSt("mill"), (-45.0), "repelled: -5"])
			J.fcall(ok_4, [(not J.t(L_GameSpokes.spkVbOpen(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0)))), "a fortnight"])
			var _o344 = L_GameData.S
			var _t345 = J.add((_o344.get("day") if _o344 is Dictionary else J.g(_o344, "day")), 14.0)
			if _o344 is Dictionary: _o344["day"] = _t345
			else: J.sk(_o344, "day", _t345)
			J.fcall(ok_4, [L_GameSpokes.spkVbOpen((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "two weeks on"])
			L_GameSpokes.spkVbAfter({"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "v": "mill"}, false)
			J.fcall(eq_4, [L_GameVillages.vilSt("mill"), (-40.0), "robbed: +5"])
			J.fcall(ok_4, [J.mc_test(_RE34, L_GameCrypt.crLine({"band": "village", "v": "mill", "won": true, "gold": 5.0}))])
			if L_GameData.S is Dictionary: L_GameData.S["appr"] = [{"n": "Ilse", "t": "careful", "o": 4.0, "lvl": 20.0, "xp": 0.0, "loy": 60.0, "army": [], "task": null, "log": []}]
			else: J.sk(L_GameData.S, "appr", [{"n": "Ilse", "t": "careful", "o": 4.0, "lvl": 20.0, "xp": 0.0, "loy": 60.0, "army": [], "task": null, "log": []}])
			var _o346 = L_GameData.S
			var _t347 = J.add((_o346.get("day") if _o346 is Dictionary else J.g(_o346, "day")), 14.0)
			if _o346 is Dictionary: _o346["day"] = _t347
			else: J.sk(_o346, "day", _t347)
			J.fcall(ok_4, [(not J.t(L_GameSpokes.spkVbOpen((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))), "an apprentice from Miller's Ford speaks for you"])
		J.fcall(test_4, ["Spokes: a village at -30 or worse sends a band a fortnight apart at most; standing moves both ways; an apprentice from there stops it", _f342])
		var _f348 = func():
			J.fcall(valley, [])
			var f_1 = [{"kind": "Shiv Cutpurse", "role": "striker"}, {"kind": "Tannery Brute", "role": "vanguard"}, {"kind": "Rust Knight", "role": "striker"}]
			var L__5 = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
			L_GameSpokes.spkField(L__5, "robbers", {"fallen": f_1}, (f_1[0] if f_1 is Array and f_1.size() > 0 else J.gi(f_1, 0.0)))
			var F = "bf1"
			J.fcall(ok_4, [(J.g(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), F), "fresh") if J.t(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), F)) else J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), F)), "The North Gate field, nearest the Crossroads"])
			J.fcall(eq_4, [J.length_(J.g(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), F), "b")), 2.0, "the risen one is not there"])
			J.fcall(eq_4, [(L__5.get("bf") if L__5 is Dictionary else J.g(L__5, "bf")), L_GameMap.nodeName(F)])
			var B_1 = L_GameMap.siteBodies(F)
			J.fcall(eq_4, [(float(B_1.size()) if B_1 is Array else J.length_(B_1)), 2.0])
			var _f349 = func(c_13 = null):
				return (c_13.get("fresh") if c_13 is Dictionary else J.g(c_13, "fresh"))
			J.fcall(ok_4, [J.mc_every(B_1, _f349)])
			J.fcall(ok_4, [L_GameMap.siteVisit(F)])
			J.fcall(ok_4, [((not J.t(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), F))) if J.t((not J.t(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), F)))) else (not J.t(J.g(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), F), "b")))), "walked: gone"])
			J.fcall(eq_4, [J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")), 2.0])
			var _o350 = L_GameData.S
			var _t351 = J.add((_o350.get("day") if _o350 is Dictionary else J.g(_o350, "day")), 7.0)
			if _o350 is Dictionary: _o350["day"] = _t351
			else: J.sk(_o350, "day", _t351)
			var L2_1 = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "v": "mill"}
			L_GameSpokes.spkField(L2_1, "village", {"fallen": f_1}, null)
			var _f352 = func(id_29 = null):
				return J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id_29), "k"), "field")
			var _f353 = func(a_7 = null, b_12 = null):
				return (J.n(L_GameMap.mapDist("vm", a_7)) - J.n(L_GameMap.mapDist("vm", b_12)))
			var F2 = J.gi(J.mc_sort(J.mc_filter(L_GameMap.MAP_IDS, _f352), _f353), 0.0)
			var _f354 = func(c_14 = null):
				return J.eq((c_14.get("cd") if c_14 is Dictionary else J.g(c_14, "cd")), "farmhand")
			J.fcall(ok_4, [J.mc_every(L_GameMap.siteBodies(F2), _f354), "Farmhand"])
			var g_13 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_4, [J.fcall(canon_2, [J.gi(J.g((g_13.get("map") if g_13 is Dictionary else J.g(g_13, "map")), "sites"), F2)]), J.fcall(canon_2, [J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), F2)]), "the save keeps them"])
			L_GameMap.mapSiege()
			J.fcall(ok_4, [(not J.t(J.g(J.gi(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "sites"), F2), "b"))), "a siege's dead take their place"])
		J.fcall(test_4, ["Spokes: a repelled raid fills the battlefield nearest its road with the dead not raised; a village band's carry its condition", _f348])
		var _f355 = func():
			J.fcall(valley, [])
			var so = L_GamePhasesTown.siegeOpen
			var _f356 = func():
				return true
			L_GamePhasesTown.siegeOpen = _f356
			var _xs357 = J.exc_save()
			var r_11 = {"tier": 1.0, "room": 0.0, "rooms": 3.0, "road": "grave", "di": 2.0, "log": []}
			pass
			if J.exc == null:
				if L_GameData.S is Dictionary: L_GameData.S["run"] = r_11
				else: J.sk(L_GameData.S, "run", r_11)
				pass
				if J.exc == null:
					var n0_2 = J.length_(L_GameSiege2.siegeWaveList(r_11, 30.0, 2.0))
					pass
					if J.exc == null:
						J.fcall(ok_4, [J.mc_test(_RE35, L_GameSpokes.spkTemplars([{"hp": 5.0}, {"hp": 0.0}], false))])
						pass
						if J.exc == null:
							J.fcall(eq_4, [J.g(L_GamePhasesTown.sg(), "cr"), 1.0])
							pass
							if J.exc == null:
								J.fcall(ok_4, [(not J.t(L_GameSpokes.spkTemplars([{"hp": 0.0}], true))), "once between sieges"])
								pass
								if J.exc == null:
									J.fcall(eq_4, [J.length_(L_GameSiege2.siegeWaveList(r_11, 30.0, 2.0)), J.add(n0_2, 1.0), "+1"])
									pass
									if J.exc == null:
										J.fcall(ok_4, [(not J.has_key(L_GamePhasesTown.sg(), "cr")), "read once"])
										pass
										if J.exc == null:
											J.fcall(eq_4, [J.length_(L_GameSiege2.siegeWaveList(r_11, 30.0, 2.0)), n0_2, "only the first"])
											pass
											if J.exc == null:
												if r_11 is Dictionary: r_11["room"] = 1.0
												else: J.sk(r_11, "room", 1.0)
												pass
												if J.exc == null:
													var _o358 = L_GameData.S
													var _t359 = J.add((_o358.get("day") if _o358 is Dictionary else J.g(_o358, "day")), 7.0)
													if _o358 is Dictionary: _o358["day"] = _t359
													else: J.sk(_o358, "day", _t359)
													pass
													if J.exc == null:
														J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 0.0)
														pass
														if J.exc == null:
															J.fcall(ok_4, [J.mc_test(_RE36, L_GameSpokes.spkTemplars([{"hp": 0.0}, {"hp": 0.0}], true))])
															pass
															if J.exc == null:
																J.fcall(eq_4, [J.g(L_GamePhasesTown.sg(), "cr"), (-1.0)])
																pass
																if J.exc == null:
																	J.fcall(eq_4, [J.length_(L_GameSiege2.siegeWaveList(r_11, 30.0, 2.0)), (J.n(n0_2) - 1.0), "-1"])
																	pass
																	if J.exc == null:
																		var g_14 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [L_GameData.S, {"siege": J.call_static("Object", "assign", [L_GamePhasesTown.sg(), {"cr": 1.0}])}])])]))
																		pass
																		if J.exc == null:
																			J.fcall(eq_4, [J.g((g_14.get("siege") if g_14 is Dictionary else J.g(g_14, "siege")), "cr"), 1.0, "the save keeps it"])
																			pass
			L_GamePhasesTown.siegeOpen = so
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.exc_restore(_xs357)
		J.fcall(test_4, ["Spokes: the templars' report adds or takes one foe from the next siege's first wave only, once between sieges", _f355])
		var _f360 = func():
			J.fcall(valley, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 1.0, "library": 3.0, "yard": 3.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 1.0, "library": 3.0, "yard": 3.0}]))
			if not J.t(L_GameCrypt.cryptOpen()):
				return J.fcall(ok_4, [true, "no town"])
				pass
			var a_8 = {"n": "Ilse", "t": "careful", "o": 2.0, "lvl": 30.0, "xp": 0.0, "loy": 60.0, "army": [], "task": null, "log": []}
			if L_GameData.S is Dictionary: L_GameData.S["appr"] = [a_8]
			else: J.sk(L_GameData.S, "appr", [a_8])
			J.fcall(ok_4, [(not J.t(L_GameAppr.apprSet(0.0, "crypt"))), "no dead: no task"])
			var m_15 = J.fcall(mkMinion_1, [{"lvl": 35.0, "role": "vanguard", "name": "Skeleton Guard", "kind": "Skeleton Guard", "rankI": 1.0}])
			var _f361 = func(x_12 = null):
				return (not J.eq(x_12, m_15))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f361)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f361))
			if a_8 is Dictionary: a_8["army"] = [m_15]
			else: J.sk(a_8, "army", [m_15])
			J.fcall(ok_4, [L_GameAppr.apprSet(0.0, "crypt")])
			J.fcall(eq_4, [J.g((a_8.get("task") if a_8 is Dictionary else J.g(a_8, "task")), "k"), "crypt"])
			if L_GameData.S is Dictionary: L_GameData.S["crypt"] = {"rooms": [{"t": "stair", "tr": []}, {"t": "treasure", "tr": []}], "share": 0.1, "next": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
			else: J.sk(L_GameData.S, "crypt", {"rooms": [{"t": "stair", "tr": []}, {"t": "treasure", "tr": []}], "share": 0.1, "next": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
			var L__6 = L_GameCrypt.cryptNight()
			J.fcall(ok_4, [(J.mc_includes(((L__6.get("ap") if L__6 is Dictionary else J.g(L__6, "ap")) if J.t((L__6.get("ap") if L__6 is Dictionary else J.g(L__6, "ap"))) else []), "Ilse") if (L__6 is Array or L__6 is Dictionary or (L__6 and L__6 == L__6)) else L__6), "posted"])
			var _o362 = L_GameData.S
			var _t363 = J.n((_o362.get("day") if _o362 is Dictionary else J.g(_o362, "day")))
			if _o362 is Dictionary: _o362["day"] = _t363 + 1.0
			else: J.sk(_o362, "day", _t363 + 1.0)
			var line = L_GameAppr.apprDo(a_8)
			J.fcall(ok_4, [J.mc_test(_RE37, line), line])
			var _o364 = L_GameData.S
			var _t365 = J.n((_o364.get("day") if _o364 is Dictionary else J.g(_o364, "day")))
			if _o364 is Dictionary: _o364["day"] = _t365 + 1.0
			else: J.sk(_o364, "day", _t365 + 1.0)
			J.fcall(eq_4, [L_GameAppr.apprDo(a_8), "waits in the crypt. No one came."])
			J.fcall(ok_4, [J.eq(L_GameAppr.apprSet(0.0, "pit"), L_GamePit.pitOpen())])
			if J.t(L_GamePit.pitOpen()):
				if L_GameData.S is Dictionary: L_GameData.S["pit"] = {"rank": 0.0, "tok": 0.0}
				else: J.sk(L_GameData.S, "pit", {"rank": 0.0, "tok": 0.0})
				var t0 = J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok")
				var pl = L_GameAppr.apprDo(a_8)
				J.fcall(ok_4, [J.mc_test(_RE38, pl), pl])
				J.fcall(ok_4, [J.ge(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok"), t0)])
				J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "day", (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0))
				J.fcall(eq_4, [L_GameAppr.apprDo(a_8), "watched you fight in the Pit."])
				pass
			J.fcall(ok_4, [(not J.t(L_GameAppr.apprSet(0.0, "exp", {"di": 0.0}))), "only the ordained"])
			if a_8 is Dictionary: a_8["p"] = "bone"
			else: J.sk(a_8, "p", "bone")
			J.fcall(ok_4, [L_GameAppr.apprSet(0.0, "exp", {"di": 0.0})])
			J.fcall(eq_4, [J.g((a_8.get("task") if a_8 is Dictionary else J.g(a_8, "task")), "di"), 0.0])
			var lo = L_GameSpokes.spkExpOdds(J.call_static("Object", "assign", [{}, a_8, {"lvl": 1.0}]), 0.0)
			var hi = L_GameSpokes.spkExpOdds(a_8, 0.0)
			J.fcall(ok_4, [J.ge(hi, lo), "their level counts"])
			var g0 = J.g(L_GameData.S, "gold")
			var el = L_GameAppr.apprDo(a_8)
			J.fcall(ok_4, [J.mc_test(_RE39, el), el])
			J.fcall(ok_4, [J.ge(J.g(L_GameData.S, "gold"), g0)])
			var o_14 = (null if J.t(J.fv(L_GameAppr.apprOut)) else null)
			var sv = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_4, [J.g(J.g(J.gi((sv.get("appr") if sv is Dictionary else J.g(sv, "appr")), 0.0), "task"), "k"), "exp"])
			J.fcall(eq_4, [J.g(J.g(J.gi((sv.get("appr") if sv is Dictionary else J.g(sv, "appr")), 0.0), "task"), "di"), 0.0])
			J.fcall(eq_4, [J.g(L_GameSpokes.expCommander({"appr": 0.0}), "appr"), 0.0])
			J.fcall(ok_4, [(L_GameSpokes.expCommander({"units": []}) == null)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			var _t366 = J.mc_test(_RE40, L_UiTown.apprHTML())
			J.fcall(ok_4, [(J.mc_test(_RE41, L_UiTown.apprHTML()) if (_t366 is Array or _t366 is Dictionary or (_t366 and _t366 == _t366)) else _t366)])
		J.fcall(test_4, ["Spokes: the apprentices hold the crypt, train in the Pit and, ordained, lead an expedition, each only in its condition", _f360])
		var _f367 = func():
			var _f368 = func():
				J.fcall(valley, [])
				J.sk(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "mill"), "st", 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["appr"] = [{"n": "Ilse", "t": "careful", "o": 4.0, "lvl": 20.0, "xp": 0.0, "loy": 60.0, "army": [], "task": null, "log": []}]
				else: J.sk(L_GameData.S, "appr", [{"n": "Ilse", "t": "careful", "o": 4.0, "lvl": 20.0, "xp": 0.0, "loy": 60.0, "army": [], "task": null, "log": []}])
				L_GameVillages.stand("mill", (-200.0), "test")
				J.fcall(eq_4, [L_GameVillages.vilSt("mill"), (-30.0), "the floor"])
				L_GameVillages.stand("mill", 5.0, "up")
				J.fcall(eq_4, [L_GameVillages.vilSt("mill"), (-25.0)])
				J.sk(J.gi((L_GameData.S.get("appr") if L_GameData.S is Dictionary else J.g(L_GameData.S, "appr")), 0.0), "loy", 40.0)
				L_GameVillages.stand("mill", (-200.0), "test")
				J.fcall(eq_4, [L_GameVillages.vilSt("mill"), (-100.0), "disloyal: no floor"])
				J.sk(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "grey"), "st", (-50.0))
				J.si((L_GameData.S.get("appr") if L_GameData.S is Dictionary else J.g(L_GameData.S, "appr")), 0.0, {"n": "Fenn", "t": "careful", "o": 1.0, "lvl": 20.0, "xp": 0.0, "loy": 60.0, "army": [], "task": null, "log": []})
				L_GameVillages.stand("grey", (-10.0), "test")
				J.fcall(eq_4, [L_GameVillages.vilSt("grey"), (-50.0), "already below: it does not fall further"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
				else: J.sk(L_UiIcons.ui, "gsub", "valley")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["vsel"] = "vg"
				else: J.sk(L_UiIcons.ui, "vsel", "vg")
				J.fcall(ok_4, [J.mc_test(_RE42, J.fcall(renderAll_4, ["vil"]))])
			var _f369 = func():
				J.fcall(valley, [])
				for k_12 in J.iter(L_GameSpokes.SPK_KINDS):
					J.fcall(ok_4, [L_GameSpokes.spkFree(k_12), k_12])
					J.fcall(L_GameSpokes.spkUse, [k_12])
					J.fcall(ok_4, [(not J.t(L_GameSpokes.spkFree(k_12))), (J.s(k_12) + " used")])
					pass
				J.fcall(week, [])
				J.fcall(ok_4, [J.mc_every(L_GameSpokes.SPK_KINDS, J.fv(L_GameSpokes.spkFree)), "a new week"])
				L_GameBoard.dawnStart()
				L_GameSpokes.spkNote("A test line.")
				var _f370 = func(x_13 = null):
					return J.eq((x_13.get("s") if x_13 is Dictionary else J.g(x_13, "s")), "valley")
				J.fcall(ok_4, [J.mc_some((L_GameBoard.DAWN.get("list") if L_GameBoard.DAWN is Dictionary else J.g(L_GameBoard.DAWN, "list")), _f370), "under The valley"])
				J.fcall(eq_4, [(L_GameBoard.DAWN_SYS.get("valley") if L_GameBoard.DAWN_SYS is Dictionary else J.g(L_GameBoard.DAWN_SYS, "valley")), "The valley"])
			var _f371 = func():
				J.fcall(valley, [])
				var n_19 = J.fcall(nem[0], [{"node": "cr", "cr": 5.0, "pv": "grey", "pw": {"w": 1.0, "n": 3.0}, "lr": 1.0}])
				if L_GameData.S is Dictionary: L_GameData.S["spk"] = {"meet": 2.0, "vbd": 9.0, "bad": 3.0}
				else: J.sk(L_GameData.S, "spk", {"meet": 2.0, "vbd": 9.0, "bad": 3.0})
				J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc", {"k": "nem", "s": "cr", "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": (n_19.get("id") if n_19 is Dictionary else J.g(n_19, "id"))})
				var g_15 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq_4, [J.g(J.gi((g_15.get("nem") if g_15 is Dictionary else J.g(g_15, "nem")), 0.0), "node"), "cr"])
				J.fcall(eq_4, [J.g(J.gi((g_15.get("nem") if g_15 is Dictionary else J.g(g_15, "nem")), 0.0), "cr"), 5.0])
				J.fcall(eq_4, [J.g(J.gi((g_15.get("nem") if g_15 is Dictionary else J.g(g_15, "nem")), 0.0), "pv"), "grey"])
				J.fcall(eq_4, [J.fcall(canon_2, [J.g(J.gi((g_15.get("nem") if g_15 is Dictionary else J.g(g_15, "nem")), 0.0), "pw")]), J.fcall(canon_2, [{"w": 1.0, "n": 3.0}])])
				J.fcall(eq_4, [J.g((g_15.get("spk") if g_15 is Dictionary else J.g(g_15, "spk")), "meet"), 2.0])
				J.fcall(eq_4, [J.g((g_15.get("spk") if g_15 is Dictionary else J.g(g_15, "spk")), "vbd"), 9.0])
				J.fcall(ok_4, [(not J.has_key((g_15.get("spk") if g_15 is Dictionary else J.g(g_15, "spk")), "bad"))])
				J.fcall(eq_4, [J.g(J.g((g_15.get("map") if g_15 is Dictionary else J.g(g_15, "map")), "enc"), "id"), (n_19.get("id") if n_19 is Dictionary else J.g(n_19, "id"))])
				if n_19 is Dictionary: n_19["node"] = "nowhere"
				else: J.sk(n_19, "node", "nowhere")
				var h_12 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(ok_4, [(not J.t(J.g(J.gi((h_12.get("nem") if h_12 is Dictionary else J.g(h_12, "nem")), 0.0), "node"))), "back at its gate"])
				J.fcall(ok_4, [(not J.t(J.g(J.gi((h_12.get("nem") if h_12 is Dictionary else J.g(h_12, "nem")), 0.0), "lr")))])
				if n_19 is Dictionary: n_19["node"] = "g2"
				else: J.sk(n_19, "node", "g2")
				J.fcall(ok_4, [(not J.t(J.g(J.gi(J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "nem"), 0.0), "node"))), "its own gate is no walk"])
			return J.fcall(J.get_global("steps"), [["an apprentice born in a village holds its standing at -30 while their loyalty is 50 or more", _f368], ["one event of each kind a week; the dawn page groups them under The valley", _f369], ["the save keeps the walk, the marks and the caps, and cleans a bad node", _f371]])
		J.fcall(test_4, ["Spokes: an apprentice born in a village holds its standing at -30 while their loyalty is 50 or more (and 2 more)", _f367])
		var _f372 = func():
			J.fcall(valley, [])
			J.fcall(nem[0], [{"node": "cr"}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "valley"
			else: J.sk(L_UiIcons.ui, "gsub", "valley")
			var h_13 = J.fcall(renderAll_4, ["map"])
			J.fcall(ok_4, [J.mc_test(_RE43, h_13)])
			J.fcall(ok_4, [J.mc_test(_RE44, h_13)])
			var _f373 = func(c_15 = null):
				return J.eq((c_15[0] if c_15 is Array and c_15.size() > 0 else J.gi(c_15, 0.0)), "valleypeople")
			J.fcall(ok_4, [J.mc_some(L_UiCodex.CODEX, _f373)])
			var c_16 = J.fcall(cdx_1, ["valleypeople"])
			var _t374 = J.mc_test(_RE45, c_16)
			var _t375 = (J.mc_test(_RE46, c_16) if (_t374 is Array or _t374 is Dictionary or (_t374 and _t374 == _t374)) else _t374)
			J.fcall(ok_4, [(J.mc_test(_RE47, c_16) if (_t375 is Array or _t375 is Dictionary or (_t375 and _t375 == _t375)) else _t375)])
			J.fcall(ok_4, [J.mc_test(_RE48, J.fcall(cdx_1, ["crypt"]))])
			for s_9 in J.iter(["The valley's people", "Nemeses on the road", "Ashmouth walks out of the Ash Chapel toward the town. It stands at The Crossroads now.", "Ashmouth bars the road at The Crossroads. It waits on the Valley map until dawn.", "Miller's Ford says you let Ashmouth prey on them: standing -1 a day while it stands next to the village.", "Greyhollow hears that Graft is dead: standing +10, and its next favor pays double.", "A templar got away: the next siege brings one more foe in its first wave.", "Ilse held a room of the crypt: the raiders were repelled.", "Avenged on day 12, on the road at The Crossroads"]):
				J.fcall(ok_4, [(not J.eq(J.fcall(tr_3, [s_9]), s_9)), ("Turkish: " + J.s(s_9))])
				pass
		J.fcall(test_4, ["Spokes: the map shows walking nemeses by name; the Codex page, the touches and the Turkish", _f372])
	J.fcall(_f309, [])
	var _f376 = func():
		var _d377 = J.g(J.builtin("window"), "LOTD_T")
		var test_5 = (_d377.get("test") if _d377 is Dictionary else J.g(_d377, "test"))
		var ok_5 = (_d377.get("ok") if _d377 is Dictionary else J.g(_d377, "ok"))
		var eq_5 = (_d377.get("eq") if _d377 is Dictionary else J.g(_d377, "eq"))
		var fresh_5 = (_d377.get("fresh") if _d377 is Dictionary else J.g(_d377, "fresh"))
		var mkMinion_2 = (_d377.get("mkMinion") if _d377 is Dictionary else J.g(_d377, "mkMinion"))
		var renderAll_5 = (_d377.get("renderAll") if _d377 is Dictionary else J.g(_d377, "renderAll"))
		var canon_3 = (_d377.get("canon") if _d377 is Dictionary else J.g(_d377, "canon"))
		var _f378 = func(s_10 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs379 = J.exc_save()
			var _rv380 = L_UiView.trText(s_10)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv380
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs379)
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
		var _f387 = func():
			if not J.t(J.fcall(pit[0], [])):
				return J.fcall(ok_5, [true, "no Pit"])
				pass
			J.sk(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "mill"), "st", 40.0)
			J.fcall(eq_5, [J.mc_join(L_GameSpokes.spkPitFriend()), "1"])
			var mine = [J.fcall(unit, ["a", 0.0]), J.fcall(unit, ["b", 1.0]), J.fcall(unit, ["c", 2.0])]
			var foes = L_GamePit.pitChamp(10.0)
			J.fcall(ok_5, [J.mc_test(_RE49, L_GameSpokes.spkPitSides({"k": "tour", "i": 10.0}, mine, foes))])
			J.fcall(eq_5, [(float(mine.size()) if mine is Array else J.length_(mine)), 4.0])
			J.fcall(ok_5, [J.g((mine[3] if mine is Array and mine.size() > 3 else J.gi(mine, 3.0)), "vil")])
			var m2 = [J.fcall(unit, ["a", 0.0])]
			L_GameSpokes.spkPitSides({"k": "ladder", "i": 10.0}, m2, L_GamePit.pitChamp(10.0))
			J.fcall(eq_5, [(float(m2.size()) if m2 is Array else J.length_(m2)), 1.0, "only in the tournament"])
			J.sk(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "mill"), "st", (-40.0))
			J.fcall(eq_5, [L_GameSpokes.spkPitFoe(1.0), "mill"])
			var F_1 = L_GamePit.pitChamp(1.0)
			var hp = J.g((F_1[0] if F_1 is Array and F_1.size() > 0 else J.gi(F_1, 0.0)), "maxHp")
			var f2 = L_GamePit.pitChamp(1.0)
			L_GameSpokes.spkPitSides({"k": "ladder", "i": 1.0}, [J.fcall(unit, ["a", 0.0])], f2)
			J.fcall(eq_5, [J.g((f2[0] if f2 is Array and f2.size() > 0 else J.gi(f2, 0.0)), "maxHp"), J.m_round((J.n(hp) * J.n(L_GameSpokes.SPK_PIT_HOSTILE)))])
			J.fcall(ok_5, [J.mc_test(_RE50, L_GameSpokes.spkPitAfter({"k": "ladder", "i": 1.0}, {"won": true}, []))])
			J.fcall(eq_5, [L_GameVillages.vilSt("mill"), (-43.0)])
			L_GameSpokes.SPOKES_ON = false
			var m3 = [J.fcall(unit, ["a", 0.0]), J.fcall(unit, ["b", 1.0]), J.fcall(unit, ["c", 2.0])]
			L_GameSpokes.spkPitSides({"k": "tour", "i": 10.0}, m3, L_GamePit.pitChamp(10.0))
			J.fcall(eq_5, [(float(m3.size()) if m3 is Array else J.length_(m3)), 3.0, "off"])
			L_GameSpokes.SPOKES_ON = true
		J.fcall(test_5, ["Spokes Pit: a friendly village's champion joins your tournament team; a hateful one fights you harder and shames you to beat", _f387])
		var _f388 = func():
			if not J.t(J.fcall(pit[0], [])):
				return J.fcall(ok_5, [true, "no Pit"])
				pass
			var n_22 = J.fcall(nem_1[0], [{"tr": "thick"}])
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "Bones", "kind": "Tunnel Rat", "lvl": 5.0, "day": 1.0, "tr": []}]
			else: J.sk(L_GameData.S, "memorial", [{"nick": "Bones", "kind": "Tunnel Rat", "lvl": 5.0, "day": 1.0, "tr": []}])
			var r_12 = {"souls": 1.0, "loot": [], "troph": {}, "log": []}
			if L_GameData.S is Dictionary: L_GameData.S["run"] = r_12
			else: J.sk(L_GameData.S, "run", r_12)
			var e_21 = L_GameNemesis.nemFoe(n_22, 2.0, 20.0)
			L_GameNemesis.nemSlain(e_21, r_12)
			J.fcall(eq_5, [J.length_(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else [])), 0.0, "not taken: avenged"])
			J.fcall(ok_5, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "av")])
			J.fcall(ok_5, [(not J.t(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "nem")))])
			var n2 = J.fcall(nem_1[0], [{"name": "Rind"}])
			J.sk(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "av", 0.0)
			J.del(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "av")
			J.fcall(ok_5, [L_GameSpokes.spkPitTake(true)])
			J.fcall(eq_5, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "take"), 1.0])
			L_GameNemesis.nemSlain(L_GameNemesis.nemFoe(n2, 2.0, 20.0), r_12)
			J.fcall(eq_5, [J.length_(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "nem")), 1.0])
			J.fcall(eq_5, [(r_12.get("souls") if r_12 is Dictionary else J.g(r_12, "souls")), 0.0, "a Soul spent"])
			J.fcall(ok_5, [(not J.t(J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "av"))), "not yet avenged"])
			var n3_1 = J.fcall(nem_1[0], [{"name": "Blot", "v": [{"n": "Other", "d": 1.0}]}])
			L_GameNemesis.nemSlain(L_GameNemesis.nemFoe(n3_1, 2.0, 20.0), r_12)
			J.fcall(eq_5, [J.length_(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "nem")), 1.0, "no Soul: avenged as usual"])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = J.add((J.m_ceil(J.div(J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), 7.0)) * 7.0), L_GameSpokes.SPK_PIT_NEM_DAY)
			else: J.sk(L_GameData.S, "day", J.add((J.m_ceil(J.div(J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), 7.0)) * 7.0), L_GameSpokes.SPK_PIT_NEM_DAY))
			J.del((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "ch")
			J.del((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tour")
			var o_16 = L_GamePit.pitOpp()
			J.fcall(ok_5, [(J.eq((o_16.get("k") if o_16 is Dictionary else J.g(o_16, "k")), "nem") if (o_16 is Array or o_16 is Dictionary or (o_16 and o_16 == o_16)) else o_16), "it calls you"])
			J.fcall(eq_5, [L_GamePit.pitOppSize(o_16), 3.0])
			J.fcall(eq_5, [J.length_(L_GameSpokes.spkPitNemFoes(o_16)), 3.0])
			J.fcall(ok_5, [J.g(J.gi(L_GameSpokes.spkPitNemFoes(o_16), 0.0), "nem")])
			var t0_1 = J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok")
			J.fcall(ok_5, [J.mc_test(_RE51, L_GameSpokes.spkPitNemAfter(o_16, false))])
			J.fcall(ok_5, [(not J.t(L_GameSpokes.spkPitNemOpp())), "once a week"])
			var k_13 = 0.0
			var _first389 = true
			while true:
				if not _first389:
					k_13 = J.n(k_13) + 1.0
					pass
				_first389 = false
				if not (J.lt(k_13, 2.0)):
					break
				var _o390 = L_GameData.S
				var _t391 = J.add((_o390.get("day") if _o390 is Dictionary else J.g(_o390, "day")), 7.0)
				if _o390 is Dictionary: _o390["day"] = _t391
				else: J.sk(_o390, "day", _t391)
				L_GameSpokes.spkPitNemAfter(L_GameSpokes.spkPitNemOpp(), true)
				pass
			J.fcall(eq_5, [J.g(J.gi(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "nem"), 0.0), "w"), 2.0])
			J.fcall(eq_5, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok"), J.add(t0_1, (2.0 * J.n(L_GameSpokes.SPK_PIT_NEM_TOK)))])
			var _o392 = L_GameData.S
			var _t393 = J.add((_o392.get("day") if _o392 is Dictionary else J.g(_o392, "day")), 7.0)
			if _o392 is Dictionary: _o392["day"] = _t393
			else: J.sk(_o392, "day", _t393)
			J.fcall(ok_5, [J.mc_test(_RE52, L_GameSpokes.spkPitNemAfter(L_GameSpokes.spkPitNemOpp(), true))])
			J.fcall(ok_5, [(not J.t(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "nem"))), "gone"])
			J.fcall(eq_5, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "avw"), "the Bone Pit"])
			J.fcall(ok_5, [J.ge(L_GamePlayer.T_("nemPit"), 1.0)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			J.fcall(ok_5, [J.mc_test(_RE53, L_UiMap.spkPitHTML())])
		J.fcall(test_5, ["Spokes Pit: a nemesis slain with a Soul in hand goes to the Pit when you say so; it calls you weekly and dies at its third loss", _f388])
		var _f394 = func():
			var _f395 = func():
				if not J.t(J.fcall(pit[0], [])):
					return J.fcall(ok_5, [true, "no Pit"])
					pass
				var n_23 = J.fcall(nem_1[0], [{"tr": "venom"}])
				J.fcall(ok_5, [J.mc_test(_RE54, L_GameSpokes.spkPitAfter({"k": "ladder", "i": 0.0}, {"won": false}, []))])
				J.fcall(eq_5, [(n_23.get("ch") if n_23 is Dictionary else J.g(n_23, "ch")), 1.0])
				var e_22 = L_GameNemesis.nemFoe(n_23, 2.0, 20.0)
				J.fcall(eq_5, [(e_22.get("stun") if e_22 is Dictionary else J.g(e_22, "stun")), 1.0, "loses its first action"])
				J.fcall(eq_5, [L_GameSpokes.spkChUse(n_23), 1.0])
				J.fcall(ok_5, [(not J.t((n_23.get("ch") if n_23 is Dictionary else J.g(n_23, "ch"))))])
				J.fcall(eq_5, [J.g(L_GameNemesis.nemFoe(n_23, 2.0, 20.0), "stun"), null])
				var m_16 = J.fcall(nem_1[0], [{"tr": "thick", "name": "Rind"}])
				L_GameSpokes.spkPitAfter({"k": "ladder", "i": 0.0}, {"won": true}, [])
				J.fcall(ok_5, [(not J.t((m_16.get("ch") if m_16 is Dictionary else J.g(m_16, "ch")))), "a win marks nothing"])
			var _f396 = func():
				if not J.t(J.fcall(pit[0], [])):
					return J.fcall(ok_5, [true, "no Pit"])
					pass
				var m_17 = J.fcall(mkMinion_2, [{"lvl": 30.0, "role": "vanguard", "name": "Skeleton Guard", "kind": "Skeleton Guard", "rankI": 1.0}])
				var _f397 = func(x_14 = null):
					return (not J.eq(x_14, m_17))
				if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f397)
				else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f397))
				J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_17)
				L_GameSpokes.spkPitAfter({"k": "ladder", "i": 5.0}, {"won": true}, [(m_17.get("uid") if m_17 is Dictionary else J.g(m_17, "uid"))])
				J.fcall(eq_5, [J.gi(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "fd"), 0.0), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
				var rooms = [{"t": "hall", "tr": [], "posts": [m_17]}]
				L_GameSpokes.spkCryptPit(rooms, (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
				J.fcall(eq_5, [J.g(J.gi(J.g((rooms[0] if rooms is Array and rooms.size() > 0 else J.gi(rooms, 0.0)), "posts"), 0.0), "maxHp"), J.m_round((J.n((m_17.get("maxHp") if m_17 is Dictionary else J.g(m_17, "maxHp"))) * 1.1))])
				J.fcall(eq_5, [J.g(J.gi(J.g((rooms[0] if rooms is Array and rooms.size() > 0 else J.gi(rooms, 0.0)), "posts"), 0.0), "uid"), (m_17.get("uid") if m_17 is Dictionary else J.g(m_17, "uid"))])
				var r2_1 = [{"t": "hall", "tr": [], "posts": [m_17]}]
				L_GameSpokes.spkCryptPit(r2_1, J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0))
				J.fcall(ok_5, [J.eq(J.gi(J.g((r2_1[0] if r2_1 is Array and r2_1.size() > 0 else J.gi(r2_1, 0.0)), "posts"), 0.0), m_17), "only today"])
				if J.t(L_GameDread.dreadOn()):
					if L_GameData.S is Dictionary: L_GameData.S["dread"] = 10.0
					else: J.sk(L_GameData.S, "dread", 10.0)
					var d_3 = L_GameDread.dreadOf()
					J.fcall(ok_5, [J.mc_test(_RE55, L_GameSpokes.spkTourDread())])
					J.fcall(eq_5, [L_GameDread.dreadOf(), (J.n(d_3) - 5.0)])
					if L_GameData.S is Dictionary: L_GameData.S["dread"] = 80.0
					else: J.sk(L_GameData.S, "dread", 80.0)
					var d2 = L_GameDread.dreadOf()
					J.fcall(ok_5, [J.mc_test(_RE56, L_GameSpokes.spkTourDread())])
					J.fcall(eq_5, [L_GameDread.dreadOf(), J.add(d2, 5.0)])
					pass
			return J.fcall(J.get_global("steps"), [["a loss to a champion with a living nemesis's stolen trait marks it; it loses its first action once", _f395], ["today's Pit fighters fight 10% harder in the crypt tonight; a tournament won moves dread by the band", _f396]])
		J.fcall(test_5, ["Spokes Pit: a loss to a champion with a living nemesis's stolen trait marks it; it loses its first action once (and 1 more)", _f394])
		var _f398 = func():
			J.fcall(pit[0], [])
			var a_9 = {"n": "Ilse", "t": "careful", "o": 2.0, "lvl": 30.0, "xp": 0.0, "loy": 50.0, "army": [], "task": null, "log": []}
			if L_GameData.S is Dictionary: L_GameData.S["appr"] = [a_9]
			else: J.sk(L_GameData.S, "appr", [a_9])
			if L_GameData.S is Dictionary: L_GameData.S["nem"] = []
			else: J.sk(L_GameData.S, "nem", [])
			var n_24 = [null]
			n_24[0] = null
			var d_4 = 0.0
			var _first399 = true
			while true:
				if not _first399:
					d_4 = J.n(d_4) + 1.0
					pass
				_first399 = false
				if not ((J.lt(d_4, 200.0) and not J.t(n_24[0]))):
					break
				var _o400 = L_GameData.S
				var _t401 = J.n((_o400.get("day") if _o400 is Dictionary else J.g(_o400, "day")))
				if _o400 is Dictionary: _o400["day"] = _t401 + 1.0
				else: J.sk(_o400, "day", _t401 + 1.0)
				if L_GameData.S is Dictionary: L_GameData.S["spk"] = {}
				else: J.sk(L_GameData.S, "spk", {})
				var m_18 = J.fcall(mkMinion_2, [{"lvl": 30.0, "stage": 2.0, "name": "Tunnel Rat"}])
				var _f402 = func(x_15 = null):
					return (not J.eq(x_15, m_18))
				if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f402)
				else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f402))
				n_24[0] = L_GameSpokes.spkApprNem(a_9, m_18, 1.0)
				pass
			J.fcall(ok_5, [n_24[0], "born within 200 tries"])
			J.fcall(eq_5, [J.g(n_24[0], "ap"), "Ilse"])
			J.fcall(eq_5, [J.g(n_24[0], "g"), 1.0])
			J.fcall(eq_5, [L_GameSpokes.spkHuntK(a_9, 1.0), L_GameSpokes.SPK_HUNT])
			J.fcall(eq_5, [L_GameSpokes.spkHuntK(a_9, 2.0), 1.0])
			var m0_1 = J.fcall(mkMinion_2, [{"lvl": 30.0, "stage": 2.0}])
			J.fcall(ok_5, [(not J.t(L_GameSpokes.spkApprNem(a_9, m0_1, 1.0))), "one a week"])
			J.fcall(ok_5, [(not J.t(L_GameSpokes.spkApprNem(a_9, J.fcall(mkMinion_2, [{"lvl": 30.0, "stage": 0.0}]), 1.0))), "a Lesser one never"])
			L_GameSpokes.spkSlain(n_24[0], J.NA, null)
			J.fcall(eq_5, [(a_9.get("loy") if a_9 is Dictionary else J.g(a_9, "loy")), J.add(50.0, L_GameSpokes.SPK_AVENGE_LOY)])
			var g_16 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			var _f403 = func(x_16 = null):
				return J.eq((x_16.get("id") if x_16 is Dictionary else J.g(x_16, "id")), J.g(n_24[0], "id"))
			J.fcall(eq_5, [J.g(J.mc_find((g_16.get("nem") if g_16 is Dictionary else J.g(g_16, "nem")), _f403), "ap"), "Ilse"])
		J.fcall(test_5, ["Spokes Pit: an apprentice's lost Greater minion may birth a nemesis that hunts them; avenging it wins their loyalty", _f398])
		var _f404 = func():
			J.fcall(pit[0], [])
			var _f405 = func(id_30 = null):
				J.si(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "seen"), id_30, true)
			J.mc_forEach(L_GameMap.MAP_IDS, _f405)
			var seen_1 = {}
			var u0 = L_GameSpokes.spkUse
			var dup = [null]
			dup[0] = null
			var _f406 = func(k_14 = null):
				var key = ((J.s(k_14) + "@") + J.s(L_GameSpokes.spkWeek()))
				if J.t(J.gi(seen_1, key)):
					dup[0] = key
					pass
				J.si(seen_1, key, 1.0)
				J.fcall(u0, [k_14])
			L_GameSpokes.spkUse = _f406
			var _xs407 = J.exc_save()
			var a_10 = {"n": "Ilse", "t": "careful", "o": 2.0, "lvl": 30.0, "xp": 0.0, "loy": 50.0, "army": [], "task": null, "log": []}
			pass
			if J.exc == null:
				if L_GameData.S is Dictionary: L_GameData.S["appr"] = [a_10]
				else: J.sk(L_GameData.S, "appr", [a_10])
				pass
				if J.exc == null:
					J.sk(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "mill"), "st", (-50.0))
					pass
					if J.exc == null:
						var d_5 = 0.0
						var _first408 = true
						while true:
							if not _first408:
								d_5 = J.n(d_5) + 1.0
								pass
							_first408 = false
							if not (J.lt(d_5, 100.0)):
								break
							var _o409 = L_GameData.S
							var _t410 = J.n((_o409.get("day") if _o409 is Dictionary else J.g(_o409, "day")))
							if _o409 is Dictionary: _o409["day"] = _t410 + 1.0
							else: J.sk(_o409, "day", _t410 + 1.0)
							if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
							else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
							if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
							else: J.sk(L_GameData.S, "mode", "town")
							if not J.t(J.length_(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []))):
								J.fcall(nem_1[0], [{"arch": 1.0, "k": 3.0, "node": "cr"}])
								pass
							var n_25 = J.gi((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), 0.0)
							if n_25 is Dictionary: n_25["node"] = "cr"
							else: J.sk(n_25, "node", "cr")
							var k_15 = 0.0
							var _first411 = true
							while true:
								if not _first411:
									k_15 = J.n(k_15) + 1.0
									pass
								_first411 = false
								if not (J.lt(k_15, 3.0)):
									break
								J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "pos", "T")
								J.sk((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "st", 0.0)
								J.del((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc")
								L_GameMap.mapGo("cr", 1.0)
								pass
							var k_16 = 0.0
							var _first412 = true
							while true:
								if not _first412:
									k_16 = J.n(k_16) + 1.0
									pass
								_first412 = false
								if not (J.lt(k_16, 3.0)):
									break
								L_GameSpokes.spkArch("robbers", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
								if (J.t(L_GameSpokes.spkVbOpen((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
									L_GameSpokes.spkVbAfter({"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "v": "mill"}, true)
									pass
								L_GameSpokes.spkField({"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, "robbers", {"fallen": [{"kind": "Shiv Cutpurse"}]}, null)
								L_GameSpokes.spkApprNem(a_10, J.fcall(mkMinion_2, [{"lvl": 30.0, "stage": 3.0}]), 1.0)
								pass
							var so_1 = L_GamePhasesTown.siegeOpen
							var _f413 = func():
								return true
							L_GamePhasesTown.siegeOpen = _f413
							var _xs414 = J.exc_save()
							var k_17 = 0.0
							var _first415 = true
							while true:
								if not _first415:
									k_17 = J.n(k_17) + 1.0
									pass
								_first415 = false
								if not (J.lt(k_17, 3.0)):
									break
								L_GameSpokes.spkTemplars([{"hp": 1.0}], false)
								J.del(L_GamePhasesTown.sg(), "cr")
								pass
							pass
							L_GamePhasesTown.siegeOpen = so_1
							J.exc_restore(_xs414)
							J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "nem", [{"name": "X", "kind": "Tunnel Rat", "trait": "", "lvl": 40.0, "w": 0.0, "g": 0.0, "v": []}])
							var k_18 = 0.0
							var _first416 = true
							while true:
								if not _first416:
									k_18 = J.n(k_18) + 1.0
									pass
								_first416 = false
								if not (J.lt(k_18, 3.0)):
									break
								var o_17 = L_GameSpokes.spkPitNemOpp()
								if (o_17 is Array or o_17 is Dictionary or (o_17 and o_17 == o_17)):
									L_GameSpokes.spkPitNemAfter(o_17, false)
									pass
								pass
							pass
						pass
			L_GameSpokes.spkUse = u0
			J.exc_restore(_xs407)
			J.fcall(ok_5, [(not J.t(dup[0])), ("twice in a week: " + J.s(dup[0]))])
			J.fcall(ok_5, [(J.length_(J.call_static("Object", "keys", [seen_1])) >= 40.0), (("events happened (" + J.s(J.length_(J.call_static("Object", "keys", [seen_1])))) + ")")])
		J.fcall(test_5, ["Spokes: over 100 busy days no week holds two events of a kind", _f404])
		var _f417 = func():
			J.fcall(pit[0], [])
			J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "nem", [{"name": "Rind", "kind": "Tunnel Rat", "trait": "thick", "lvl": 44.0, "w": 1.0, "g": 2.0, "v": ["Bones"]}])
			J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "take", 1.0)
			J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "fd", [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0])
			J.fcall(nem_1[0], [{"ch": 1.0}])
			var g_17 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_5, [J.fcall(canon_3, [J.g((g_17.get("pit") if g_17 is Dictionary else J.g(g_17, "pit")), "nem")]), J.fcall(canon_3, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "nem")])])
			J.fcall(eq_5, [J.g((g_17.get("pit") if g_17 is Dictionary else J.g(g_17, "pit")), "take"), 1.0])
			J.fcall(eq_5, [J.fcall(canon_3, [J.g((g_17.get("pit") if g_17 is Dictionary else J.g(g_17, "pit")), "fd")]), J.fcall(canon_3, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "fd")])])
			J.fcall(eq_5, [J.g(J.gi((g_17.get("nem") if g_17 is Dictionary else J.g(g_17, "nem")), 0.0), "ch"), 1.0])
			J.mc_push(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "nem"), {"name": "A", "kind": "x", "lvl": 1.0}, {"name": "B", "kind": "y", "lvl": 1.0})
			J.fcall(eq_5, [J.length_(J.g(J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "pit"), "nem")), L_GameSpokes.SPK_PIT_NEM_MAX, "two at most"])
			for s_11 in J.iter(["The valley in the Pit", "Rind dies in the sand of the Pit at its third loss. Bones are avenged.", "The Hound of Saint Aldric's fights beside you for Saint Aldric's.", "Ilse thanks you: Rind hunted them (loyalty +10).", "Avenged on day 9, in the Bone Pit"]):
				J.fcall(ok_5, [(not J.eq(J.fcall(tr_4, [s_11]), s_11)), ("Turkish: " + J.s(s_11))])
				pass
		J.fcall(test_5, ["Spokes Pit: the save keeps the Pit's nemeses, the setting, today's fighters and the challenge; the Turkish", _f417])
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
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs421)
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
		var _f427 = func():
			J.fcall(fresh_6, [])
			J.fcall(on, [])
			J.fcall(eq_6, [J.g(L_GameWx.seasonOf(1.0), "id"), "thaw"])
			J.fcall(eq_6, [J.g(L_GameWx.seasonOf(25.0), "id"), "thaw"])
			J.fcall(eq_6, [J.g(L_GameWx.seasonOf(26.0), "id"), "sun"])
			J.fcall(eq_6, [J.g(L_GameWx.seasonOf(51.0), "id"), "harvest"])
			J.fcall(eq_6, [J.g(L_GameWx.seasonOf(100.0), "id"), "dark"])
			J.fcall(eq_6, [J.g(L_GameWx.seasonOf(101.0), "id"), "thaw"])
			J.fcall(eq_6, [L_GameWx.seasonDay(27.0), 2.0])
			var seen_2 = {}
			var d_8 = 1.0
			var _first428 = true
			while true:
				if not _first428:
					d_8 = J.n(d_8) + 1.0
					pass
				_first428 = false
				if not (J.le(d_8, 400.0)):
					break
				var w_5 = L_GameWx.wxOf(d_8)
				J.fcall(eq_6, [L_GameWx.wxOf(d_8), w_5, "the same every time"])
				J.fcall(ok_6, [J.gi(J.gi(L_GameWx.WX_TABLE, J.g(L_GameWx.seasonOf(d_8), "id")), w_5), ((J.s(w_5) + " in ") + J.s(J.g(L_GameWx.seasonOf(d_8), "id")))])
				J.si(seen_2, w_5, 1.0)
				pass
			for k_21 in J.iter(J.call_static("Object", "keys", [L_GameWx.WEATHER])):
				J.fcall(ok_6, [J.gi(seen_2, k_21), ("seen: " + J.s(k_21))])
				pass
			var a_11 = L_GameWx.wxOf(10.0)
			if L_GameData.S is Dictionary: L_GameData.S["wxs"] = 778.0
			else: J.sk(L_GameData.S, "wxs", 778.0)
			var diff = 0.0
			var d_9 = 1.0
			var _first429 = true
			while true:
				if not _first429:
					d_9 = J.n(d_9) + 1.0
					pass
				_first429 = false
				if not (J.le(d_9, 60.0)):
					break
				if L_GameData.S is Dictionary: L_GameData.S["wxs"] = 777.0
				else: J.sk(L_GameData.S, "wxs", 777.0)
				var x_17 = L_GameWx.wxOf(d_9)
				if L_GameData.S is Dictionary: L_GameData.S["wxs"] = 778.0
				else: J.sk(L_GameData.S, "wxs", 778.0)
				if (not J.eq(L_GameWx.wxOf(d_9), x_17)):
					diff = J.n(diff) + 1.0
					pass
				pass
			J.fcall(ok_6, [J.gt(diff, 5.0), "another save, another sky"])
			if L_GameData.S is Dictionary: L_GameData.S["wxs"] = 777.0
			else: J.sk(L_GameData.S, "wxs", 777.0)
			J.fcall(eq_6, [L_GameWx.wxOf(10.0), a_11])
			L_GameWx.WX_ON = false
			J.fcall(eq_6, [L_GameWx.wxNow(), "clear"])
			J.fcall(eq_6, [L_GameWx.seasonNow(), null])
			J.fcall(eq_6, [L_UiPanels.wxChip(), ""])
		J.fcall(test_6, ["Seasons: 25 days each, wrapping after day 100; the weather is the day's own and its season's", _f427])
		var _f430 = func():
			J.fcall(fresh_6, [10.0])
			J.fcall(on, [])
			J.fcall(at_2, ["rain"])
			J.fcall(arena_1, [[J.fcall(foe_1, [])]])
			var e_23 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
			L_GameWx.WX_ON = false
			var f0_1 = L_GameData.foeRes(e_23, "fire")
			L_GameWx.WX_ON = true
			J.fcall(near_1, [(J.n(L_GameData.foeRes(e_23, "fire")) - J.n(f0_1)), L_GameWx.WX_RAIN_FIRE, 1.0e-9])
			var _t431 = L_GameData.foeRes(e_23, "rot")
			L_GameWx.WX_ON = false
			J.fcall(near_1, [(J.n(_t431) - J.n(L_GameData.foeRes(e_23, "rot"))), (-J.n(L_GameWx.WX_RAIN_ROT)), 1.0e-9])
			L_GameWx.WX_ON = true
			var _t432 = (not J.t(L_GameMap.siteReady("fd")))
			J.fcall(ok_6, [(_t432 if (_t432 is Array or _t432 is Dictionary or (_t432 and _t432 == _t432)) else (not J.eq(J.g((L_GameMap.VALLEY_NODES.get("fd") if L_GameMap.VALLEY_NODES is Dictionary else J.g(L_GameMap.VALLEY_NODES, "fd")), "k"), "ford"))), "the Ford is closed"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(at_2, ["snow"])
			J.fcall(arena_1, [[J.fcall(foe_1, [])]])
			J.fcall(near_1, [L_GameWx.wxRes("frost"), (-J.n(J.add(L_GameWx.WX_SNOW_FROST, L_GameWx.WX_DARK_FROST))), 1.0e-9, "snow in the Long Dark"])
			J.fcall(eq_6, [L_GameWx.wxFrozen(), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(at_2, ["heat"])
			J.fcall(arena_1, [[J.fcall(foe_1, [])]])
			var h_14 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
			L_GameGateRules.addDot(h_14, "burn", 10.0, 2.0)
			J.fcall(eq_6, [J.g(J.g((h_14.get("dots") if h_14 is Dictionary else J.g(h_14, "dots")), "burn"), "t"), 3.0])
			J.fcall(eq_6, [L_GameWx.wxRegen((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), 10.0), 9.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(at_2, ["fog"])
			J.fcall(arena_1, [[J.fcall(foe_1, [])]])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 1.0)
			J.fcall(eq_6, [J.g(L_GameGateRules.intentInfo(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)), "k"), "fog"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 2.0)
			var i2 = L_GameGateRules.intentInfo(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0))
			J.fcall(ok_6, [((not (i2 is Array or i2 is Dictionary or (i2 and i2 == i2))) if J.t((not (i2 is Array or i2 is Dictionary or (i2 and i2 == i2)))) else (not J.eq((i2.get("k") if i2 is Dictionary else J.g(i2, "k")), "fog")))])
			J.fcall(eq_6, [L_GameWx.wxSight(), 1.0])
			J.fcall(eq_6, [L_GameWx.wxAmbush(), L_GameWx.WX_AMBUSH])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(at_2, ["bloodrain"])
			var c_17 = J.fcall(corpse, [{"lvl": 10.0}])
			var r1 = L_GameRuns.raiseChance(c_17)
			L_GameWx.WX_ON = false
			var r0_1 = L_GameRuns.raiseChance(c_17)
			L_GameWx.WX_ON = true
			J.fcall(ok_6, [(J.le((J.n(r1) - J.n(r0_1)), L_GameWx.WX_BLOOD_RAISE) if J.t(J.ge(r1, r0_1)) else J.ge(r1, r0_1))])
			J.fcall(near_1, [L_GameWx.wxCrit(), L_GameWx.WX_BLOOD_CRIT, 1.0e-9])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(at_2, ["storm"])
			J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 5.0, "maxHp": 1000.0}])]])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 3.0)
			var r_13 = J.g(J.builtin("Math"), "random")
			var _f433 = func():
				return 0.0
			J.sk(J.builtin("Math"), "random", _f433)
			var _xs434 = J.exc_save()
			L_GameWx.wxStorm((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			pass
			J.sk(J.builtin("Math"), "random", r_13)
			J.exc_restore(_xs434)
			J.fcall(eq_6, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "hp"), 1.0, "never the killing blow"])
			J.fcall(eq_6, [L_GamePlayer.T_("lightning"), 1.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 4.0)
			L_GameWx.wxStorm((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(eq_6, [L_GamePlayer.T_("lightning"), 1.0, "every third turn"])
		J.fcall(test_6, ["Weather rules: rain and snow shift damage types; heat burns longer; fog hides intents and doors; blood rain raises; a storm never kills", _f430])
		var _f435 = func():
			J.fcall(fresh_6, [10.0])
			J.fcall(on, [])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"embalm": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"embalm": 1.0}]))
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 5.0
			else: J.sk(L_GameData.S, "day", 5.0)
			var t_6 = L_GameTown2.embDays(1.0)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 60.0
			else: J.sk(L_GameData.S, "day", 60.0)
			J.fcall(eq_6, [L_GameTown2.embDays(1.0), (J.n(t_6) - 2.0), "Thaw +1, Harvest -1"])
			J.fcall(near_1, [L_GameWx.wxTro(), L_GameWx.WX_HARVEST_TRO, 1.0e-9])
			J.fcall(eq_6, [L_GameWx.wxDeed("ulm"), L_GameWx.WX_ULM])
			J.fcall(eq_6, [L_GameWx.wxDeed("vesh"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 5.0
			else: J.sk(L_GameData.S, "day", 5.0)
			J.fcall(eq_6, [L_GameWx.wxGarden(1.0), 1.0])
			J.fcall(eq_6, [L_GameWx.wxGarden(0.0), 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 30.0
			else: J.sk(L_GameData.S, "day", 30.0)
			J.fcall(eq_6, [L_GameMap.mapStep(), J.add(L_GameMap.MAP_STEP, 1.0)])
			J.fcall(eq_6, [L_GameWx.wxLong(3.0), 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 80.0
			else: J.sk(L_GameData.S, "day", 80.0)
			J.fcall(eq_6, [L_GameWx.wxLong(3.0), 1.0])
			J.fcall(eq_6, [L_GameWx.wxLong(2.0), 0.0])
			J.fcall(eq_6, [L_GameMap.mapStep(), L_GameMap.MAP_STEP])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 30.0
			else: J.sk(L_GameData.S, "day", 30.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.del(L_GameData.S, "sunD")
			L_GameRuns.startRun(0.0)
			J.fcall(ok_6, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sun"), "the day's first run"])
			J.fcall(eq_6, [L_GameWx.wxSun({"id": "m"}), L_GameWx.WX_SUN_K])
			J.fcall(eq_6, [L_GameWx.wxSun((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))), 1.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 1.0)
			J.fcall(eq_6, [L_GameWx.wxSun({"id": "m"}), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			L_GameRuns.startRun(0.0)
			J.fcall(ok_6, [(not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sun"))), "only the first"])
		J.fcall(test_6, ["Season rules: Thaw keeps bodies and grows the garden; High Sun's first room and longer watches; Harvest trophies and Ulm; the Long Dark's walks", _f435])
		var _f436 = func():
			J.fcall(fresh_6, [])
			J.fcall(on, [])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 26.0
			else: J.sk(L_GameData.S, "day", 26.0)
			var h_15 = J.fcall(renderAll_6, ["day bar"])
			var _t437 = J.mc_includes(h_15, "wx-chip")
			J.fcall(ok_6, [(J.mc_includes(h_15, "High Sun") if (_t437 is Array or _t437 is Dictionary or (_t437 and _t437 == _t437)) else _t437)])
			J.fcall(ok_6, [(not J.t(L_GameWx.wxSeen()))])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"bell": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"bell": 1.0}]))
			J.fcall(ok_6, [L_GameWx.wxSeen()])
			J.fcall(ok_6, [J.mc_includes(L_GameWx.wxDawnLine(), ("Tomorrow: " + J.s(L_GameWx.wxName(L_GameWx.wxOf(27.0)))))])
			J.fcall(ok_6, [J.mc_includes(L_GameWx.wxDawnLine(), "High Sun begins")])
			var _t438 = J.mc_includes(L_UiCodex.wxCxHTML(), "Long Dark")
			J.fcall(ok_6, [(J.mc_includes(L_UiCodex.wxCxHTML(), "Blood rain") if (_t438 is Array or _t438 is Dictionary or (_t438 and _t438 == _t438)) else _t438)])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 25.0
			else: J.sk(L_GameData.S, "day", 25.0)
			var n0_3 = L_GamePlayer.T_("seasons")
			L_GamePlayer.closeDay0()
			J.fcall(eq_6, [L_GamePlayer.T_("seasons"), J.add(n0_3, 1.0)])
			J.fcall(eq_6, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 26.0])
			for x_18 in J.iter(["Seasons", "Weather", "Thaw", "Long Dark", "Blood rain", "Four Seasons", "Stormcaller", J.g((L_GameWx.WEATHER.get("fog") if L_GameWx.WEATHER is Dictionary else J.g(L_GameWx.WEATHER, "fog")), "d"), J.g((L_GameWx.SEASONS[2] if L_GameWx.SEASONS is Array and L_GameWx.SEASONS.size() > 2 else J.gi(L_GameWx.SEASONS, 2.0)), "d"), "Hidden", "The sky: Snow", "Tomorrow: Rain", "High Sun begins", "Lightning strikes Bob for 12.", "Today: Thaw, day 3 of 25"]):
				J.fcall(ok_6, [(not J.eq(J.fcall(tr_5, [x_18]), x_18)), ("Turkish: " + J.s(x_18))])
				pass
			var j_2 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			var g_18 = L_GamePlayer.normalizeSave(j_2)
			J.fcall(eq_6, [(g_18.get("wxs") if g_18 is Dictionary else J.g(g_18, "wxs")), 777.0])
			var b_13 = {"wxs": "x", "sunD": "y"}
			L_GameWx.wxFix(b_13)
			J.fcall(ok_6, [((not J.has_key(b_13, "sunD")) if J.t((not J.has_key(b_13, "wxs"))) else (not J.has_key(b_13, "wxs")))])
			J.fcall(invariants_4, [])
			L_GameWx.WX_ON = true
			L_GamePlayer.newGame()
			J.fcall(ok_6, [J.eq(J.typeof_((L_GameData.S.get("wxs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wxs"))), "number"), "a new game draws its sky"])
			L_GameWx.WX_ON = false
			L_GamePlayer.newGame()
			J.fcall(ok_6, [(not J.has_key(L_GameData.S, "wxs")), "off: no dice"])
		J.fcall(test_6, ["The day bar, the forecast, the dawn line, the Codex, titles, Turkish, the save", _f436])
		var _f439 = func():
			J.fcall(fresh_6, [20.0])
			J.fcall(on, [])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 13.0
			else: J.sk(L_GameData.S, "day", 13.0)
			J.fcall(ok_6, [L_GameWx.festToday("thaw")])
			J.fcall(eq_6, [L_GameWx.wxFav(), 2.0])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 14.0
			else: J.sk(L_GameData.S, "day", 14.0)
			J.fcall(eq_6, [L_GameWx.wxFav(), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 38.0
			else: J.sk(L_GameData.S, "day", 38.0)
			J.fcall(ok_6, [L_GameWx.pyresWeek()])
			J.fcall(eq_6, [L_GameWx.wxPyresTier(), (-1.0)])
			J.fcall(eq_6, [L_GameWx.wxPyresPay(), 0.5])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 44.0
			else: J.sk(L_GameData.S, "day", 44.0)
			J.fcall(ok_6, [L_GameWx.pyresWeek()])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 45.0
			else: J.sk(L_GameData.S, "day", 45.0)
			J.fcall(ok_6, [(not J.t(L_GameWx.pyresWeek()))])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 88.0
			else: J.sk(L_GameData.S, "day", 88.0)
			J.fcall(eq_6, [L_GameWx.wxHonor(88.0), L_GameWx.FEST_NAMES])
			J.fcall(eq_6, [L_GameWx.wxHonor(87.0), 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["honor"] = {"day": 88.0, "nick": "X"}
			else: J.sk(L_GameData.S, "honor", {"day": 88.0, "nick": "X"})
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 94.0
			else: J.sk(L_GameData.S, "day", 94.0)
			J.fcall(ok_6, [L_GamePhasesTown.remembered(), "a week"])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 95.0
			else: J.sk(L_GameData.S, "day", 95.0)
			J.fcall(ok_6, [(not J.t(L_GamePhasesTown.remembered()))])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 63.0
			else: J.sk(L_GameData.S, "day", 63.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"embalm": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"embalm": 1.0}]))
			if L_GameData.S is Dictionary: L_GameData.S["embalm"] = []
			else: J.sk(L_GameData.S, "embalm", [])
			if ((J.eq(J.typeof_(J.fv(L_GameVillages.vilSt)), "function") and ((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")) != null)) or true):
				if L_GameData.S is Dictionary: L_GameData.S["vil"] = ((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")) if J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))) else {})
				else: J.sk(L_GameData.S, "vil", ((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")) if J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))) else {}))
				var _f440 = func(v_11 = null):
					J.si((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v_11, J.call_static("Object", "assign", [{}, (J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v_11) if J.t(J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v_11)) else {}), {"st": 40.0}]))
				J.mc_forEach(L_GameVillages.VIL_IDS, _f440)
				pass
			var _f441 = func(v_12 = null):
				return J.ge(L_GameVillages.vilSt(v_12), L_GameWx.FEST_REAP)
			if J.mc_some(L_GameVillages.VIL_IDS, _f441):
				J.fcall(ok_6, [L_GameWx.wxReap()])
				J.fcall(eq_6, [J.length_((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))), 1.0])
				J.fcall(eq_6, [J.g(J.g(J.gi((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")), 0.0), "c"), "name"), "Farmhand"])
				pass
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 64.0
			else: J.sk(L_GameData.S, "day", 64.0)
			J.fcall(ok_6, [(not J.t(L_GameWx.wxReap())), "only on the day"])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 88.0
			else: J.sk(L_GameData.S, "day", 88.0)
			L_GameWx.wxNames()
			J.fcall(eq_6, [L_GamePlayer.T_("nightNames"), 1.0])
		J.fcall(test_6, ["Festivals on day 13: Planting Day doubles favors, the Pyres lower a siege and its pay, the Reaping sends a body, the Night of Names lasts a week", _f439])
		var _f442 = func():
			J.fcall(fresh_6, [10.0])
			J.fcall(on, [])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 5.0
			else: J.sk(L_GameData.S, "day", 5.0)
			J.fcall(arena_1, [[J.fcall(foe_1, [])], 0.0])
			var r_14 = J.g(J.builtin("Math"), "random")
			var _f443 = func():
				return 0.0
			J.sk(J.builtin("Math"), "random", _f443)
			var _xs444 = J.exc_save()
			var L__7 = [J.fcall(foe_1, [{"name": "Tunnel Rat"}]), J.fcall(foe_1, [{"name": "Grave Beetle"}])]
			pass
			if J.exc == null:
				L_GameWx.wxVariants(L__7, 0.0, 0.0)
				pass
				if J.exc == null:
					var _f445 = func(e_24 = null):
						var _t446 = J.mc_startsWith((e_24.get("name") if e_24 is Dictionary else J.g(e_24, "name")), "Mud-born")
						return (J.eq(J.g((e_24.get("res") if e_24 is Dictionary else J.g(e_24, "res")), "phys"), L_GameWx.WX_VAR_RES) if (_t446 is Array or _t446 is Dictionary or (_t446 and _t446 == _t446)) else _t446)
					J.fcall(ok_6, [J.mc_every(L__7, _f445)])
					pass
					if J.exc == null:
						var L2_2 = [J.fcall(foe_1, [])]
						pass
						if J.exc == null:
							L_GameWx.wxVariants(L2_2, 2.0, 0.0)
							pass
							if J.exc == null:
								J.fcall(ok_6, [(not J.t(J.g((L2_2[0] if L2_2 is Array and L2_2.size() > 0 else J.gi(L2_2, 0.0)), "wxv"))), "not this gate"])
								pass
								if J.exc == null:
									if L_GameData.S is Dictionary: L_GameData.S["day"] = 55.0
									else: J.sk(L_GameData.S, "day", 55.0)
									pass
									if J.exc == null:
										var L3 = [J.fcall(foe_1, []), J.fcall(foe_1, [])]
										pass
										if J.exc == null:
											L_GameWx.wxVariants(L3, 2.0, 0.0)
											pass
											if J.exc == null:
												var _f447 = func(e_25 = null):
													return ((e_25.get("elite") if e_25 is Dictionary else J.g(e_25, "elite")) if J.t(J.eq((e_25.get("name") if e_25 is Dictionary else J.g(e_25, "name")), "Scarecrow-thing")) else J.eq((e_25.get("name") if e_25 is Dictionary else J.g(e_25, "name")), "Scarecrow-thing"))
												J.fcall(ok_6, [J.mc_some(L3, _f447)])
												pass
			J.sk(J.builtin("Math"), "random", r_14)
			J.exc_restore(_xs444)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["faith"] = {"id": "hon", "dev": 1000000.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0}
			else: J.sk(L_GameData.S, "faith", {"id": "hon", "dev": 1000000.0, "dd": 0.0, "dday": 0.0, "vb": 0.0, "cv": 0.0})
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 5.0
			else: J.sk(L_GameData.S, "day", 5.0)
			J.fcall(eq_6, [L_GameWx.wxGod("hon"), L_GameWx.WX_GOD])
			J.fcall(eq_6, [L_GameWx.wxDeed("hon"), L_GameWx.WX_GOD])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 30.0
			else: J.sk(L_GameData.S, "day", 30.0)
			J.fcall(eq_6, [L_GameWx.wxDeed("hon"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 60.0
			else: J.sk(L_GameData.S, "day", 60.0)
			J.fcall(eq_6, [L_GameWx.wxDeed("ulm"), L_GameWx.WX_ULM])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 10.0
			else: J.sk(L_GameData.S, "day", 10.0)
			J.fcall(ok_6, [(not J.t(L_GameWx.wxCallWhy()))])
			J.fcall(ok_6, [L_GameWx.wxCall()])
			J.fcall(eq_6, [L_GameWx.wxOf(11.0), "clear"])
			J.fcall(eq_6, [J.g((L_GameData.S.get("wxCall") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wxCall")), "d"), 11.0])
			J.fcall(ok_6, [(not J.t(L_GameWx.wxCall())), "once a week"])
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "id", "vesh")
			if L_GameData.S is Dictionary: L_GameData.S["wxCall"] = null
			else: J.sk(L_GameData.S, "wxCall", null)
			J.fcall(ok_6, [L_GameWx.wxCall()])
			J.fcall(eq_6, [L_GameWx.wxOf(11.0), "snow"])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 11.0
			else: J.sk(L_GameData.S, "day", 11.0)
			J.fcall(ok_6, [(not J.t(L_GameWx.wxOil()))])
			J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "id", "ulm")
			J.fcall(ok_6, [J.mc_startsWith(L_GameWx.wxCallWhy(), "Vesh")])
			var j_3 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.fcall(eq_6, [J.g(J.g(L_GamePlayer.normalizeSave(j_3), "wxCall"), "k"), "snow"])
			var b_14 = {"wxCall": {"k": "nope", "d": 1.0}}
			L_GameWx.wxCallFix(b_14)
			J.fcall(ok_6, [(not J.has_key(b_14, "wxCall"))])
		J.fcall(test_6, ["Seasonal foes in their gates; the Scarecrow-thing in the Harvest; the gods' seasons and weather calls; snow freezes the oil", _f442])
		var _f448 = func():
			J.fcall(fresh_6, [])
			J.fcall(on, [])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 25.0
			else: J.sk(L_GameData.S, "day", 25.0)
			L_GamePlayer.closeDay0()
			J.fcall(ok_6, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "season_sun"), "High Sun's passage"])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 37.0
			else: J.sk(L_GameData.S, "day", 37.0)
			L_GamePlayer.closeDay0()
			J.fcall(eq_6, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 38.0])
			J.fcall(ok_6, [J.mc_includes(J.fcall(renderAll_6, ["festival"]), "Midsummer Pyres")])
			var h_16 = L_UiCodex.wxCxHTML()
			var _t449 = J.mc_includes(h_16, "Festivals")
			var _t450 = (J.mc_includes(h_16, "Scarecrow-thing") if (_t449 is Array or _t449 is Dictionary or (_t449 and _t449 == _t449)) else _t449)
			J.fcall(ok_6, [(J.mc_includes(h_16, "Frost-wight") if (_t450 is Array or _t450 is Dictionary or (_t450 and _t450 == _t450)) else _t450)])
			for x_19 in J.iter(["Festivals", "Midsummer Pyres", J.g((L_GameWx.FESTS.get("dark") if L_GameWx.FESTS is Dictionary else J.g(L_GameWx.FESTS, "dark")), "d"), "Mud-born Tunnel Rat", "Scarecrow-thing", "Night of Names", "Today is The Reaping", "The first snow", J.g((L_GameFaithStory.STORY_BY.get("season_dark") if L_GameFaithStory.STORY_BY is Dictionary else J.g(L_GameFaithStory.STORY_BY, "season_dark")), "m"), "Vesh answers: tomorrow will be snow."]):
				J.fcall(ok_6, [(not J.eq(J.fcall(tr_5, [x_19]), x_19)), ("Turkish: " + J.s(x_19))])
				pass
			J.fcall(invariants_4, [])
		J.fcall(test_6, ["The season's passage at its first dawn; the festival on the day bar; the Codex and Turkish", _f448])
	J.fcall(_f418, [])
	var _f451 = func():
		var _d452 = J.g(J.builtin("window"), "LOTD_T")
		var test_7 = (_d452.get("test") if _d452 is Dictionary else J.g(_d452, "test"))
		var ok_7 = (_d452.get("ok") if _d452 is Dictionary else J.g(_d452, "ok"))
		var eq_7 = (_d452.get("eq") if _d452 is Dictionary else J.g(_d452, "eq"))
		var near_2 = (_d452.get("near") if _d452 is Dictionary else J.g(_d452, "near"))
		var fresh_7 = (_d452.get("fresh") if _d452 is Dictionary else J.g(_d452, "fresh"))
		var mkMinion_3 = (_d452.get("mkMinion") if _d452 is Dictionary else J.g(_d452, "mkMinion"))
		var corpse_1 = (_d452.get("corpse") if _d452 is Dictionary else J.g(_d452, "corpse"))
		var renderAll_7 = (_d452.get("renderAll") if _d452 is Dictionary else J.g(_d452, "renderAll"))
		var _f453 = func():
			L_GameWx.WX_ON = true
			if L_GameData.S is Dictionary: L_GameData.S["wxs"] = 777.0
			else: J.sk(L_GameData.S, "wxs", 777.0)
		var on_1 = _f453
		var SD = {"thaw": 5.0, "sun": 30.0, "harvest": 55.0, "dark": 80.0}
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
		var _f460 = func():
			var _f461 = func():
				J.fcall(fresh_7, [])
				var by = {}
				for r_15 in J.iter(L_GameWx.WX_SYS):
					J.fcall(ok_7, [(J.gi(L_GameWx.WX_SYS_NAME, (r_15.get("sys") if r_15 is Dictionary else J.g(r_15, "sys"))) if J.t((r_15.get("t") if r_15 is Dictionary else J.g(r_15, "t"))) else (r_15.get("t") if r_15 is Dictionary else J.g(r_15, "t"))), (r_15.get("sys") if r_15 is Dictionary else J.g(r_15, "sys"))])
					J.fcall(ok_7, [(not not ((J.t((r_15.get("s") if r_15 is Dictionary else J.g(r_15, "s"))) or J.t((r_15.get("w") if r_15 is Dictionary else J.g(r_15, "w")))) or J.t((r_15.get("f") if r_15 is Dictionary else J.g(r_15, "f")))))])
					J.si(by, (r_15.get("sys") if r_15 is Dictionary else J.g(r_15, "sys")), (J.gi(by, (r_15.get("sys") if r_15 is Dictionary else J.g(r_15, "sys"))) if J.t(J.gi(by, (r_15.get("sys") if r_15 is Dictionary else J.g(r_15, "sys")))) else {"s": 0.0, "w": 0.0}))
					if J.t((r_15.get("s") if r_15 is Dictionary else J.g(r_15, "s"))):
						var _o462 = J.gi(by, (r_15.get("sys") if r_15 is Dictionary else J.g(r_15, "sys")))
						var _t463 = J.n((_o462.get("s") if _o462 is Dictionary else J.g(_o462, "s")))
						if _o462 is Dictionary: _o462["s"] = _t463 + 1.0
						else: J.sk(_o462, "s", _t463 + 1.0)
						pass
					if J.t((r_15.get("w") if r_15 is Dictionary else J.g(r_15, "w"))):
						var _o464 = J.gi(by, (r_15.get("sys") if r_15 is Dictionary else J.g(r_15, "sys")))
						var _t465 = J.n((_o464.get("w") if _o464 is Dictionary else J.g(_o464, "w")))
						if _o464 is Dictionary: _o464["w"] = _t465 + 1.0
						else: J.sk(_o464, "w", _t465 + 1.0)
						pass
					pass
				var _f466 = func(k_24 = null):
					J.fcall(ok_7, [(J.gt(J.g(J.gi(by, k_24), "w"), 0.0) if J.t(J.gt(J.g(J.gi(by, k_24), "s"), 0.0)) else J.gt(J.g(J.gi(by, k_24), "s"), 0.0)), (J.s(k_24) + ": a season and a weather")])
				J.mc_forEach(["nem", "crypt", "pit", "exp", "workshop", "phyl"], _f466)
				J.fcall(ok_7, [(J.length_(J.call_static("Object", "keys", [by])) >= 13.0), "13+ systems"])
				J.fcall(on_1, [])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 1.0
				else: J.sk(L_GameData.S, "day", 1.0)
				J.fcall(ok_7, [J.mc_test(_RE57, L_GameWx.wxSysCxHTML())])
			var _f467 = func():
				J.fcall(fresh_7, [])
				L_GameWx.WX_ON = false
				for r_16 in J.iter(L_GameWx.WX_SYS):
					J.fcall(eq_7, [L_GameWx.wxRule((r_16.get("sys") if r_16 is Dictionary else J.g(r_16, "sys"))), null, (r_16.get("sys") if r_16 is Dictionary else J.g(r_16, "sys"))])
					pass
				J.fcall(eq_7, [J.length_(L_GameWx.wxToday()), 0.0])
				J.fcall(eq_7, [L_GameWx.wxK("crypt", "gap", 0.0), 0.0])
			var _f468 = func():
				J.fcall(fresh_7, [])
				J.fcall(on_1, [])
				J.fcall(clearIn, ["thaw"])
				var g_19 = L_GameCrypt.crGap()
				L_GameWx.WX_ON = false
				var g0_1 = L_GameCrypt.crGap()
				L_GameWx.WX_ON = true
				J.fcall(eq_7, [(g_19[0] if g_19 is Array and g_19.size() > 0 else J.gi(g_19, 0.0)), J.m_max_v([1.0, (J.n((g0_1[0] if g0_1 is Array and g0_1.size() > 0 else J.gi(g0_1, 0.0))) - 1.0)])])
				J.fcall(eq_7, [L_GameCrypt.crTrapG({"g": 100.0}), 80.0])
				var _t469 = L_GameResearch.rsStudyRP()
				L_GameWx.WX_ON = false
				J.fcall(eq_7, [(J.n(_t469) - J.n(L_GameResearch.rsStudyRP())), 1.0])
				L_GameWx.WX_ON = true
				J.fcall(ok_7, [L_GameWx.wxK("nem", "walk2")])
				J.fcall(clearIn, ["sun"])
				J.fcall(eq_7, [L_GameCrypt.crTrapG({"g": 100.0}), 100.0])
				J.fcall(eq_7, [L_GameWx.wxK("nem", "walk2", 0.0), 0.0])
				J.fcall(eq_7, [L_GameWx.wxK("research", "study", 0.0), 0.0])
			return J.fcall(J.get_global("steps"), [["the table names a season and a weather rule for each system it touches, and every row has text", _f461], ["with the weather off every rule is null", _f467], ["Thaw's crypt, research and nemeses; never in High Sun", _f468]])
		J.fcall(test_7, ["Weather reach: the table names a season and a weather rule for each system it touches, and every row has text; with the weather off every rule is null (and 1 more)", _f460])
		var _f470 = func():
			var _f471 = func():
				J.fcall(fresh_7, [])
				J.fcall(on_1, [])
				J.fcall(clearIn, ["sun"])
				J.fcall(eq_7, [L_GameWx.wxK("pit", "tour"), 1.5])
				var R_1 = L_GameWx.wxRule("exp")
				J.fcall(near_2, [(R_1.get("app") if R_1 is Dictionary else J.g(R_1, "app")), 0.05, 1.0e-9])
				J.fcall(ok_7, [J.lt((R_1.get("haul") if R_1 is Dictionary else J.g(R_1, "haul")), 0.0)])
				var c_18 = {"boss": false, "elite": false}
				var _f472 = func():
					return L_GameSpirit.spiritCh(c_18)
				var _d473 = J.fcall(both, [_f472])
				var a_13 = (_d473[0] if _d473 is Array and _d473.size() > 0 else J.gi(_d473, 0.0))
				var b_16 = (_d473[1] if _d473 is Array and _d473.size() > 1 else J.gi(_d473, 1.0))
				J.fcall(near_2, [(J.n(a_13) - J.n(b_16)), (-0.1), 1.0e-9])
				var _t474 = J.eq(L_GameSpirit.spiritCh({"boss": true}), 1.0)
				J.fcall(ok_7, [(_t474 if (_t474 is Array or _t474 is Dictionary or (_t474 and _t474 == _t474)) else J.ge(L_GameSpirit.spiritCh({"boss": true}), b_16))])
				J.fcall(clearIn, ["dark"])
				var _f475 = func():
					return L_GameSpirit.spiritCh(c_18)
				var _d476 = J.fcall(both, [_f475])
				var d_12 = (_d476[0] if _d476 is Array and _d476.size() > 0 else J.gi(_d476, 0.0))
				var e_26 = (_d476[1] if _d476 is Array and _d476.size() > 1 else J.gi(_d476, 1.0))
				J.fcall(near_2, [(J.n(d_12) - J.n(e_26)), 0.1, 1.0e-9])
				var _f477 = func():
					return L_GameSpirit.lanternCap()
				var _d478 = J.fcall(both, [_f477])
				var l = (_d478[0] if _d478 is Array and _d478.size() > 0 else J.gi(_d478, 0.0))
				var l0 = (_d478[1] if _d478 is Array and _d478.size() > 1 else J.gi(_d478, 1.0))
				J.fcall(eq_7, [(J.n(l) - J.n(l0)), 1.0])
				var _f479 = func():
					return L_GameResearch.rsStudyRP()
				var _d480 = J.fcall(both, [_f479])
				var s_16 = (_d480[0] if _d480 is Array and _d480.size() > 0 else J.gi(_d480, 0.0))
				var s0_1 = (_d480[1] if _d480 is Array and _d480.size() > 1 else J.gi(_d480, 1.0))
				J.fcall(eq_7, [(J.n(s_16) - J.n(s0_1)), 1.0])
				J.fcall(eq_7, [L_GameWx.wxK("phyl", "gain"), 1.15])
				J.fcall(ok_7, [L_GameWx.wxK("pit", "nowx")])
				J.fcall(clearIn, ["harvest"])
				J.fcall(eq_7, [L_GameWx.wxK("phyl", "gain", 1.0), 1.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "constructs", 1.0)
				var _f481 = func():
					return L_GameWorkshop.partTrophies()
				var _d482 = J.fcall(both, [_f481])
				var p_1 = (_d482[0] if _d482 is Array and _d482.size() > 0 else J.gi(_d482, 0.0))
				var p0_1 = (_d482[1] if _d482 is Array and _d482.size() > 1 else J.gi(_d482, 1.0))
				J.fcall(eq_7, [(J.n(p_1) - J.n(p0_1)), (-1.0)])
				J.fcall(eq_7, [L_GameWx.wxK("brew", "dose"), 1.0])
				J.fcall(near_2, [L_GameWx.wxK("rift", "rb", 0.0), 0.01, 1.0e-9])
				J.fcall(clearIn, ["thaw"])
				J.fcall(eq_7, [L_GameWx.wxK("rift", "rb", 0.0), 0.0])
			var _f483 = func():
				J.fcall(fresh_7, [30.0])
				J.fcall(on_1, [])
				if J.eq(J.typeof_(L_GamePhyl.PHYL_ON), "undefined"):
					return null
					pass
				L_GamePhyl.PHYL_ON = true
				J.fcall(clearIn, ["dark"])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 10.0)
				L_GamePhyl.corrAdd(4.0, "x")
				J.fcall(near_2, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr"), 14.6, 1.0e-9])
				var _t484 = J.fcall(dayOf_1, ["bloodrain", "thaw"])
				var d_13 = (_t484 if (_t484 is Array or _t484 is Dictionary or (_t484 and _t484 == _t484)) else J.fcall(dayOf_1, ["bloodrain", "sun"]))
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d_13
				else: J.sk(L_GameData.S, "day", d_13)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 10.0)
				L_GamePhyl.corrAdd(4.0, "x")
				J.fcall(near_2, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr"), 18.0, 1.0e-9])
				J.fcall(clearIn, ["thaw"])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 10.0)
				L_GamePhyl.corrAdd(4.0, "x")
				J.fcall(near_2, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr"), 14.0, 1.0e-9])
			return J.fcall(J.get_global("steps"), [["High Sun's Pit tournament, expeditions and the thick veil; the Long Dark's thin veil, lantern, study and corruption", _f471], ["corruption grows faster in the Long Dark and doubles in blood rain", _f483]])
		J.fcall(test_7, ["Weather reach: High Sun's Pit tournament, expeditions and the thick veil; the Long Dark's thin veil, lantern, study and corruption (and 1 more)", _f470])
		var _f485 = func():
			var _f486 = func():
				J.fcall(fresh_7, [20.0])
				J.fcall(on_1, [])
				var _f487 = func(side = null, n_26 = null, hp_1 = null, atk = null):
					var _f488 = func(_u = null, j_4 = null):
						return {"n": J.add(side, j_4), "side": side, "j": j_4, "role": "vanguard", "hp": hp_1, "maxHp": hp_1, "atk": atk}
					return J.call_static("Array", "from", [{"length": n_26}, _f488])
				var mk = _f487
				J.fcall(at_3, ["storm", "sun"])
				var r_17 = L_GamePit.pitSim(J.fcall(mk, ["p", 1.0, 1000.0, 1.0]), J.fcall(mk, ["f", 1.0, 1000.0, 1.0]), "", 5.0)
				var _f489 = func(x_20 = null):
					return J.eq((x_20[1] if x_20 is Array and x_20.size() > 1 else J.gi(x_20, 1.0)), "Lightning")
				J.fcall(ok_7, [J.mc_some((r_17.get("log") if r_17 is Dictionary else J.g(r_17, "log")), _f489), "lightning"])
				J.fcall(ok_7, [(J.gt(J.g(J.gi((r_17.get("foes") if r_17 is Dictionary else J.g(r_17, "foes")), 0.0), "hp"), 0.0) if J.t(J.gt(J.g(J.gi((r_17.get("mine") if r_17 is Dictionary else J.g(r_17, "mine")), 0.0), "hp"), 0.0)) else J.gt(J.g(J.gi((r_17.get("mine") if r_17 is Dictionary else J.g(r_17, "mine")), 0.0), "hp"), 0.0))])
				J.fcall(at_3, ["heat", "sun"])
				var h_17 = L_GamePit.pitSim(J.fcall(mk, ["p", 1.0, 1000.0, 2.0]), J.fcall(mk, ["f", 1.0, 1000.0, 1.0]), "", 5.0)
				J.fcall(eq_7, [(h_17.get("turns") if h_17 is Dictionary else J.g(h_17, "turns")), 20.0])
				J.fcall(ok_7, [(h_17.get("won") if h_17 is Dictionary else J.g(h_17, "won")), "decided on HP"])
				J.fcall(clearIn, ["sun"])
				var c_19 = L_GamePit.pitSim(J.fcall(mk, ["p", 1.0, 1000.0, 2.0]), J.fcall(mk, ["f", 1.0, 1000.0, 1.0]), "", 5.0)
				J.fcall(eq_7, [(c_19.get("turns") if c_19 is Dictionary else J.g(c_19, "turns")), L_GamePit.PIT_TURNS])
				J.fcall(ok_7, [(not J.t((c_19.get("won") if c_19 is Dictionary else J.g(c_19, "won")))), "a timeout is a loss on a clear day"])
			var _f490 = func():
				J.fcall(fresh_7, [])
				J.fcall(on_1, [])
				var _f491 = func():
					return [{"n": "R", "kind": "Tunnel Rat", "role": "striker", "hp": 100.0, "maxHp": 100.0, "atk": 5.0, "side": "f", "j": 0.0}]
				var party = _f491
				J.fcall(at_3, ["fog", "thaw"])
				var res = L_GameCrypt.crSim([{"t": "stair", "tr": ["spikes"], "posts": []}], J.fcall(party, []), false, 1.0)
				var _f492 = func(l_1 = null):
					return J.mc_test(_RE58, (l_1[1] if l_1 is Array and l_1.size() > 1 else J.gi(l_1, 1.0)))
				var _f493 = func(l_2 = null):
					return (l_2[1] if l_2 is Array and l_2.size() > 1 else J.gi(l_2, 1.0))
				J.fcall(ok_7, [J.mc_some((res.get("lines") if res is Dictionary else J.g(res, "lines")), _f492), ("spikes +25%: " + J.mc_join(J.mc_map((res.get("lines") if res is Dictionary else J.g(res, "lines")), _f493), "|"))])
				J.fcall(clearIn, ["thaw"])
				res = L_GameCrypt.crSim([{"t": "stair", "tr": ["spikes"], "posts": []}], J.fcall(party, []), false, 1.0)
				var _f494 = func(l_3 = null):
					return J.mc_test(_RE59, (l_3[1] if l_3 is Array and l_3.size() > 1 else J.gi(l_3, 1.0)))
				J.fcall(ok_7, [J.mc_some((res.get("lines") if res is Dictionary else J.g(res, "lines")), _f494)])
				J.fcall(at_3, ["rain", "thaw"])
				J.fcall(eq_7, [L_GameWx.wxK("crypt", "flood"), 1.0])
				J.fcall(at_3, ["snow", "dark"])
				J.fcall(eq_7, [L_GameWx.wxK("crypt", "seen"), 1.0])
				J.fcall(clearIn, ["dark"])
				J.fcall(eq_7, [L_GameWx.wxK("crypt", "seen", 0.0), 0.0])
			var _f495 = func():
				J.fcall(fresh_7, [])
				J.fcall(on_1, [])
				J.fcall(at_3, ["snow", "dark"])
				J.fcall(eq_7, [L_GameWx.wxK("nem", "stay"), 1.0])
				J.fcall(at_3, ["fog", "thaw"])
				J.fcall(eq_7, [L_GameWx.wxK("nem", "hide"), 1.0])
				var d_14 = J.fcall(dayOf_1, ["bloodrain", "dark"])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d_14
				else: J.sk(L_GameData.S, "day", d_14)
				J.fcall(eq_7, [L_GameNemesis.nemRaise({"avg": "x"}), J.add(L_GameNemesis.NEM_RAISE, 15.0)])
				J.fcall(eq_7, [L_GameNemesis.nemRaise({}), 0.0])
				J.fcall(clearIn, ["dark"])
				J.fcall(eq_7, [L_GameNemesis.nemRaise({"avg": "x"}), L_GameNemesis.NEM_RAISE])
			return J.fcall(J.get_global("steps"), [["the Pit in a storm (never a killing blow) and in heat (20 turns, then HP); none in the Long Dark", _f486], ["fog and rain in the crypt; snow shows tonight's raid", _f490], ["nemeses stay in snow, rise higher in blood rain, and hide in fog", _f495]])
		J.fcall(test_7, ["Weather reach: the Pit in a storm (never a killing blow) and in heat (20 turns, then HP); none in the Long Dark (and 2 more)", _f485])
		var _f496 = func():
			var _f497 = func():
				J.fcall(fresh_7, [20.0])
				J.fcall(on_1, [])
				if (not J.eq(J.typeof_(L_GameScars.SCAR_ON), "undefined")):
					L_GameScars.SCAR_ON = true
					pass
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars", [{"k": "battered", "deep": 0.0, "rit": 0.0, "day": 1.0}])
				J.fcall(at_3, ["rain", "thaw"])
				J.fcall(near_2, [J.gi(J.gi(L_GameScars.scarSide(J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"), 0.0), "boon"), 0.0), 1.0), (5.0 * 1.15), 1.0e-9])
				J.fcall(clearIn, ["thaw"])
				J.fcall(near_2, [J.gi(J.gi(L_GameScars.scarSide(J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars"), 0.0), "boon"), 0.0), 1.0), 5.0, 1.0e-9])
				if L_GameData.S is Dictionary: L_GameData.S["garden"] = [{"c": {"name": "Tunnel Rat"}, "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "f": {}}]
				else: J.sk(L_GameData.S, "garden", [{"c": {"name": "Tunnel Rat"}, "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "f": {}}])
				J.fcall(at_3, ["heat", "sun"])
				var d0_2 = J.g(J.gi((L_GameData.S.get("garden") if L_GameData.S is Dictionary else J.g(L_GameData.S, "garden")), 0.0), "d")
				L_GameGarden.gardenDawn()
				J.fcall(eq_7, [J.g(J.gi((L_GameData.S.get("garden") if L_GameData.S is Dictionary else J.g(L_GameData.S, "garden")), 0.0), "d"), (J.n(d0_2) - 1.0)])
				J.fcall(clearIn, ["sun"])
				L_GameGarden.gardenDawn()
				J.fcall(eq_7, [J.g(J.gi((L_GameData.S.get("garden") if L_GameData.S is Dictionary else J.g(L_GameData.S, "garden")), 0.0), "d"), (J.n(d0_2) - 1.0)])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = L_GameWx.FEST_DAY
				else: J.sk(L_GameData.S, "day", L_GameWx.FEST_DAY)
				J.fcall(ok_7, [L_GameWx.festToday("thaw")])
				J.fcall(eq_7, [L_GameWx.wxK("scars", "heal"), 0.5])
				J.fcall(eq_7, [L_GameWx.wxK("appr", "tend"), 5.0])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = J.add(L_GameWx.FEST_DAY, 1.0)
				else: J.sk(L_GameData.S, "day", J.add(L_GameWx.FEST_DAY, 1.0))
				J.fcall(eq_7, [L_GameWx.wxK("scars", "heal", 1.0), 1.0])
				var bd = J.fcall(dayOf_1, ["bloodrain", "harvest"])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = bd
				else: J.sk(L_GameData.S, "day", bd)
				J.fcall(eq_7, [L_GameWx.wxK("lines", "step"), 1.0])
			var _f498 = func():
				J.fcall(fresh_7, [])
				J.fcall(on_1, [])
				J.fcall(clearIn, ["dark"])
				var L__8 = L_GameWx.wxToday()
				var _f499 = func(t_7 = null):
					return J.mc_test(_RE60, t_7)
				J.fcall(ok_7, [(not J.mc_some(L__8, _f499)), "no Library yet"])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"library": 1.0}])
				else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"library": 1.0}]))
				if (not J.eq(J.typeof_(L_GameResearch.RESEARCH_ON), "undefined")):
					L_GameResearch.RESEARCH_ON = true
					pass
				var _f500 = func(t_8 = null):
					return J.mc_test(_RE60, t_8)
				J.fcall(ok_7, [J.mc_some(L_GameWx.wxToday(), _f500), "the Library open"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(ok_7, [(J.fcall(renderAll_7, ["dawn wx"]) != null)])
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
				else: J.sk(L_Scenes.VIEW, "lang", "tr")
				var _xs501 = J.exc_save()
				var _f502 = func(r_18 = null):
					return J.fcall(ok_7, [(not J.eq(L_UiView.trText((r_18.get("t") if r_18 is Dictionary else J.g(r_18, "t"))), (r_18.get("t") if r_18 is Dictionary else J.g(r_18, "t")))), (r_18.get("t") if r_18 is Dictionary else J.g(r_18, "t"))])
				J.mc_forEach(L_GameWx.WX_SYS, _f502)
				pass
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
				else: J.sk(L_Scenes.VIEW, "lang", "en")
				J.exc_restore(_xs501)
			return J.fcall(J.get_global("steps"), [["scars ache in rain; heat ages the garden; blood rain deepens a line; Planting Day", _f497], ["the dawn page lists only the rules of systems you have opened", _f498]])
		J.fcall(test_7, ["Weather reach: scars ache in rain; heat ages the garden; blood rain deepens a line; Planting Day; the dawn page lists only the rules of systems you have opened", _f496])
	J.fcall(_f451, [])
	var _f503 = func():
		var _d504 = J.g(J.builtin("window"), "LOTD_T")
		var test_8 = (_d504.get("test") if _d504 is Dictionary else J.g(_d504, "test"))
		var ok_8 = (_d504.get("ok") if _d504 is Dictionary else J.g(_d504, "ok"))
		var eq_8 = (_d504.get("eq") if _d504 is Dictionary else J.g(_d504, "eq"))
		var near_3 = (_d504.get("near") if _d504 is Dictionary else J.g(_d504, "near"))
		var fresh_8 = (_d504.get("fresh") if _d504 is Dictionary else J.g(_d504, "fresh"))
		var mkMinion_4 = (_d504.get("mkMinion") if _d504 is Dictionary else J.g(_d504, "mkMinion"))
		var fix_1 = (_d504.get("fix") if _d504 is Dictionary else J.g(_d504, "fix"))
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

static var _RE0 = J.re("data-a=\"enter\" data-k=\"3\" disabled title=\"Too far for the watches left today\"", "")
static var _RE1 = J.re("crumbled back into the earth", "")
static var _RE2 = J.re("class=\"v-fog\"", "")
static var _RE3 = J.re("Bodies from the valley", "")
static var _RE4 = J.re("data-a=\"vraise\" data-k=\"0\"", "")
static var _RE5 = J.re("<", "")
static var _RE6 = J.re("<svg class=\"vmap\"", "")
static var _RE7 = J.re("data-a=\"vnode\" data-k=\"g0\"", "")
static var _RE8 = J.re("class=\"chips v-list\"", "")
static var _RE9 = J.re("data-a=\"cxgo\" data-k=\"valley\"", "")
static var _RE10 = J.re("Watches ", "")
static var _RE11 = J.re("You stand at", "")
static var _RE12 = J.re("data-a=\"vsite\" data-k=\"gy0\"", "")
static var _RE13 = J.re("data-a=\"enter\" data-k=\"0\"", "")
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
static var _RE40 = J.re("Hold the crypt", "")
static var _RE41 = J.re("Expedition: ", "")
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
static var _RE53 = J.re("Take nemeses alive|Taking nemeses alive", "")
static var _RE54 = J.re("You know its trick now", "")
static var _RE55 = J.re("loved the spectacle", "")
static var _RE56 = J.re("saw your strength", "")
static var _RE57 = J.re("in every house", "")
static var _RE58 = J.re("for 19\\b", "")
static var _RE59 = J.re("for 15\\b", "")
static var _RE60 = J.re("research point", "")
static var _RE61 = J.re("data-a=\"runeto\"", "")
