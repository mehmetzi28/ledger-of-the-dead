# Translated from src/groups/saves.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_Saves
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var _near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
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
		var _setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var _corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var _raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var _wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var _give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
		var canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var firstDiff = (_d2.get("firstDiff") if _d2 is Dictionary else J.g(_d2, "firstDiff"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var _TABS = (_d2.get("TABS") if _d2 is Dictionary else J.g(_d2, "TABS"))
		var richState = (_d2.get("richState") if _d2 is Dictionary else J.g(_d2, "richState"))
		var invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var NODE = (_d2.get("NODE") if _d2 is Dictionary else J.g(_d2, "NODE"))
		var _bossFight = (_d2.get("bossFight") if _d2 is Dictionary else J.g(_d2, "bossFight"))
		var _earn = (_d2.get("earn") if _d2 is Dictionary else J.g(_d2, "earn"))
		var _eventScene = (_d2.get("eventScene") if _d2 is Dictionary else J.g(_d2, "eventScene"))
		var _cursedRun = (_d2.get("cursedRun") if _d2 is Dictionary else J.g(_d2, "cursedRun"))
		var _wonRoom = (_d2.get("wonRoom") if _d2 is Dictionary else J.g(_d2, "wonRoom"))
		var _master = (_d2.get("master") if _d2 is Dictionary else J.g(_d2, "master"))
		var _board = (_d2.get("board") if _d2 is Dictionary else J.g(_d2, "board"))
		var _cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var _f3 = func():
			var _f4 = func():
				var _s = J.fcall(richState, [])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(L_GamePlayer.save, [])
				var before = J.fcall(canon, [J.call_static("JSON", "parse", [J.call_static("localStorage", "getItem", [L_GameData.SAVE_KEY])])])
				L_GameData.S = null
				L_GamePlayer.loadGame()
				var d = J.fcall(firstDiff, [J.call_static("JSON", "parse", [before]), J.call_static("JSON", "parse", [J.fcall(canon, [L_GameData.S])])])
				J.fcall(eq, [d, null, "differs at"])
			var _f5 = func():
				L_GameRuns.startRun(0.0)
				J.fcall(eq, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 2.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
				var snap = L_GamePlayer.snapshot()
				J.fcall(eq, [(snap.get("mode") if snap is Dictionary else J.g(snap, "mode")), "town"])
				J.fcall(eq, [(snap.get("run") if snap is Dictionary else J.g(snap, "run")), null])
				J.fcall(eq, [J.g((snap.get("player") if snap is Dictionary else J.g(snap, "player")), "hp"), L_GamePlayer.pMax()])
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle", "the live game is untouched"])
				J.fcall(L_GamePlayer.save, [])
				L_GameData.S = null
				L_GamePlayer.loadGame()
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
				J.fcall(eq, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 2.0])
				J.fcall(eq, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), L_GamePlayer.pMax()])
			var _f6 = func():
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
				else: J.sk(L_GameData.S, "watches", 0.0)
				J.fcall(L_GamePlayer.save, [])
				L_GameData.S = null
				L_GamePlayer.loadGame()
				J.fcall(eq, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0])
				J.fcall(eq, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), L_GameData.WATCHES])
			var _f7 = func():
				var g = L_GamePlayer.normalizeSave({"v": 1.0, "player": {"lvl": 5.0, "stats": {"might": 9.0, "vigor": 7.0, "intellect": 6.0, "will": 5.0}}})
				J.fcall(eq, [(g.get("v") if g is Dictionary else J.g(g, "v")), 2.0])
				J.fcall(eq, [J.g(J.g((g.get("player") if g is Dictionary else J.g(g, "player")), "stats"), "strength"), 9.0])
				J.fcall(eq, [J.g(J.g((g.get("player") if g is Dictionary else J.g(g, "player")), "stats"), "constitution"), 7.0])
				J.fcall(eq, [J.g(J.g((g.get("player") if g is Dictionary else J.g(g, "player")), "stats"), "intelligence"), 6.0])
				J.fcall(eq, [J.g((g.get("player") if g is Dictionary else J.g(g, "player")), "sp"), 4.0])
				J.fcall(eq, [J.g(J.g((g.get("player") if g is Dictionary else J.g(g, "player")), "stats"), "might"), null])
				J.fcall(eq, [J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 5.0, "sp": 1.0}}), "player"), "sp"), 1.0, "existing points kept"])
			var _f8 = func():
				var _f9 = func(x = null, i = null):
					return J.fcall(eq, [L_GamePlayer.normalizeSave(x), null, ("case " + J.s(i))])
				J.mc_forEach([null, null, "x", 5.0, [], {}, {"player": {}}, {"v": 2.0, "player": {"lvl": 0.0}}, {"v": 3.0, "player": {"lvl": 2.0}}, {"v": 2.0, "player": {"lvl": "9"}}], _f9)
			return J.fcall(J.get_global("steps"), [["save and load bring back the same game", _f4], ["closing the tab mid-run counts as walking out (watch spent, run gone)", _f5], ["loading after the last watch ends the day", _f6], ["old v1 saves migrate stat names and get skill points", _f7], ["junk is rejected", _f8]])
		J.fcall(test, ["Saves: save and load bring back the same game; closing the tab mid-run counts as walking out (watch spent, run gone) (and 3 more)", _f3])
		var _f10 = func():
			var _f11 = func():
				var g_1 = L_GamePlayer.normalizeSave({"v": 2.0, "uid": 3.0, "gold": NAN, "player": {"lvl": 3.7, "xp": "a", "stats": {"strength": "x"}, "skills": {"spear": 1.0, "fly": 2.0}}, "inv": [{"u": 50.0, "id": "0-wa"}, {"u": 51.0, "id": "nope"}, null], "equip": {"weapon": {"u": 9.0, "id": "bad"}}, "army": [{"role": "striker", "lvl": 2.0, "rankI": 0.0, "name": "Imp", "traits": ["vicious", "fake"], "stage": 9.0}, {"role": "wizard", "lvl": 1.0, "rankI": 0.0}], "trophies": {"Tunnel Rat": 2.6, "Fake": 3.0, "Imp": (-1.0)}, "belt": {"hp": 99.0, "mp": (-1.0)}, "bagLv": 99.0, "salts": (-4.0), "shop": {"day": 1.0, "stock": [{"id": "nope"}]}, "quest": "x"})
				J.fcall(eq, [J.g((g_1.get("player") if g_1 is Dictionary else J.g(g_1, "player")), "lvl"), 3.0])
				J.fcall(eq, [J.g((g_1.get("player") if g_1 is Dictionary else J.g(g_1, "player")), "xp"), 0.0])
				J.fcall(eq, [J.g(J.g((g_1.get("player") if g_1 is Dictionary else J.g(g_1, "player")), "stats"), "strength"), 4.0])
				J.fcall(eq, [J.mc_join(J.call_static("Object", "keys", [J.g((g_1.get("player") if g_1 is Dictionary else J.g(g_1, "player")), "skills")])), "spear"])
				J.fcall(eq, [J.g(g_1, "gold"), 0.0])
				J.fcall(eq, [J.length_((g_1.get("inv") if g_1 is Dictionary else J.g(g_1, "inv"))), 1.0])
				J.fcall(eq, [J.g((g_1.get("equip") if g_1 is Dictionary else J.g(g_1, "equip")), "weapon"), null])
				J.fcall(eq, [J.length_((g_1.get("army") if g_1 is Dictionary else J.g(g_1, "army"))), 1.0])
				J.fcall(eq, [J.mc_join(J.g(J.gi((g_1.get("army") if g_1 is Dictionary else J.g(g_1, "army")), 0.0), "traits")), "vicious"])
				J.fcall(eq, [J.g(J.gi((g_1.get("army") if g_1 is Dictionary else J.g(g_1, "army")), 0.0), "stage"), L_GameSkillsMarket.STAGE_MAX])
				J.fcall(eq, [J.g(J.gi((g_1.get("army") if g_1 is Dictionary else J.g(g_1, "army")), 0.0), "uid"), 51.0])
				J.fcall(eq, [(g_1.get("uid") if g_1 is Dictionary else J.g(g_1, "uid")), 51.0])
				J.fcall(eq, [J.fcall(canon, [(g_1.get("trophies") if g_1 is Dictionary else J.g(g_1, "trophies"))]), J.fcall(canon, [{"Tunnel Rat": 2.0}])])
				J.fcall(eq, [J.g((g_1.get("belt") if g_1 is Dictionary else J.g(g_1, "belt")), "hp"), L_GameSkillsMarket.BELT_MAX])
				J.fcall(eq, [J.g((g_1.get("belt") if g_1 is Dictionary else J.g(g_1, "belt")), "mp"), 0.0])
				J.fcall(eq, [(g_1.get("bagLv") if g_1 is Dictionary else J.g(g_1, "bagLv")), (float(L_GameData.BAG_COST.size()) if L_GameData.BAG_COST is Array else J.length_(L_GameData.BAG_COST))])
				J.fcall(eq, [(g_1.get("salts") if g_1 is Dictionary else J.g(g_1, "salts")), 0.0])
				J.fcall(eq, [(g_1.get("shop") if g_1 is Dictionary else J.g(g_1, "shop")), null])
				J.fcall(eq, [J.g((g_1.get("quest") if g_1 is Dictionary else J.g(g_1, "quest")), "kills"), 0.0])
				J.fcall(eq, [(g_1.get("mode") if g_1 is Dictionary else J.g(g_1, "mode")), "town"])
				J.fcall(ok, [L_GamePlayer.adoptSave(g_1), "the repaired save loads"])
				J.fcall(invariants, ["repaired save"])
			var _f12 = func():
				J.call_static("localStorage", "setItem", [L_GameData.SAVE_KEY, "{not json"])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 9.0
				else: J.sk(L_GameData.S, "day", 9.0)
				L_GamePlayer.loadGame()
				J.fcall(eq, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0])
				J.fcall(eq, [J.call_static("localStorage", "getItem", [(J.s(L_GameData.SAVE_KEY) + "-broken")]), "{not json"])
				var _f13 = func(n = null):
					return J.eq((n.get("c") if n is Dictionary else J.g(n, "c")), "bad")
				J.fcall(ok, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f13)])
			var _f14 = func():
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 7.0
				else: J.sk(L_GameData.S, "day", 7.0)
				var cur = L_GameData.S
				J.fcall(ok, [(not J.t(L_GamePlayer.adoptSave({"v": 2.0, "player": {"lvl": 1.0e308}}))), "impossible numbers"])
				J.fcall(ok, [J.eq(L_GameData.S, cur)])
				J.fcall(ok, [(not J.t(L_GamePlayer.adoptSave("junk")))])
				J.fcall(ok, [(not J.t(L_GamePlayer.importCode("LOTD1:@@@")))])
				J.fcall(ok, [(not J.t(L_GamePlayer.importCode("hello")))])
				J.fcall(ok, [(not J.t(L_GamePlayer.importCode("")))])
				J.fcall(ok, [J.eq(L_GameData.S, cur)])
				J.fcall(eq, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0])
			return J.fcall(J.get_global("steps"), [["damaged saves are repaired", _f11], ["an unreadable save is kept aside and a new game starts", _f12], ["a bad load never replaces the current game", _f14]])
		J.fcall(test, ["Saves: damaged saves are repaired; an unreadable save is kept aside and a new game starts; a bad load never replaces the current game", _f10])
		var _f15 = func():
			var _f16 = func():
				J.sk_acc(L_GameData.S, "gold", 321.0)
				J.fcall(ok, [L_GamePlayer.slotWrite(1.0)])
				J.fcall(ok, [L_GamePlayer.slotRead(1.0)])
				J.fcall(eq, [J.g(J.g(L_GamePlayer.slotRead(1.0), "data"), "gold"), 321.0])
				J.fcall(eq, [L_GamePlayer.slotRead(2.0), null])
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(ok, [L_GamePlayer.slotLoad(1.0)])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 321.0])
				L_GamePlayer.slotDelete(1.0)
				J.fcall(eq, [L_GamePlayer.slotRead(1.0), null])
				J.fcall(ok, [(not J.t(L_GamePlayer.slotLoad(1.0)))])
				J.fcall(arena, [[J.fcall(foe, [])]])
				J.fcall(ok, [(not J.t(L_GamePlayer.slotWrite(2.0))), "no slot saves mid-run"])
				J.call_static("localStorage", "setItem", [L_GamePlayer.slotKey(3.0), "{\"data\":{\"bad\":1}}"])
				J.fcall(eq, [L_GamePlayer.slotRead(3.0), null])
			var _f17 = func():
				J.sk_acc(L_GameData.S, "gold", 4321.0)
				J.fcall(mkMinion, [{"nick": "Çağrı Ğü 墓"}])
				var code = L_GamePlayer.exportCode()
				J.fcall(ok, [J.mc_startsWith(code, L_GamePlayer.CODE_TAG)])
				J.sk_acc(L_GameData.S, "gold", 0.0)
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.fcall(ok, [L_GamePlayer.importCode(((((" " + J.s(J.mc_slice(code, 0.0, 20.0))) + "\n") + J.s(J.mc_slice(code, 20.0))) + " ")), "whitespace is ignored"])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 4321.0])
				J.fcall(eq, [J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "nick"), "Çağrı Ğü 墓"])
			var _f18 = func():
				if not (NODE is Array or NODE is Dictionary or (NODE and NODE == NODE)):
					return null
				var orig = J.g(J.builtin("localStorage"), "setItem")
				var _f19 = func():
					J.throw_(J.new_obj("Error", ["QuotaExceeded"]))
					return null
				J.sk(J.builtin("localStorage"), "setItem", _f19)
				var _xs20 = J.exc_save()
				J.fcall(L_GamePlayer.save, [])
				pass
				if J.exc == null:
					J.fcall(eq, [L_GamePlayer.slotWrite(1.0), false])
					pass
					if J.exc == null:
						J.fcall(eq, [L_GamePlayer.storageOk(), false])
						pass
				J.sk(J.builtin("localStorage"), "setItem", orig)
				J.exc_restore(_xs20)
				J.fcall(ok, [L_GamePlayer.storageOk()])
			return J.fcall(J.get_global("steps"), [["three save slots write, read, load and delete", _f16], ["save codes round-trip, even with non-English text", _f17], ["a full browser storage does not crash the game", _f18]])
		J.fcall(test, ["Saves: three save slots write, read, load and delete; save codes round-trip, even with non-English text; a full browser storage does not crash the game", _f15])
		var _f21 = func():
			var _f22 = func():
				J.fcall(richState, [])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				var X = "<i>X</i>"
				var g_2 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				var m = J.fcall(mkMinion, [{"nick": "Tw"}])
				J.mc_push((g_2.get("hist") if g_2 is Dictionary else J.g(g_2, "hist")), {"d": 1.0, "g": 999.0, "res": "cleared", "rooms": 1.0}, {"d": 2.0, "g": 0.0, "res": X, "rooms": 1.0}, {"d": 3.0, "g": 0.0, "res": "left", "rooms": X, "kills": X, "xp": (-5.0), "gold": {}, "items": null, "raised": []})
				if g_2 is Dictionary: g_2["kills"] = {"Tunnel Rat": X, "Imp": (-1.0)}
				else: J.sk(g_2, "kills", {"Tunnel Rat": X, "Imp": (-1.0)})
				if g_2 is Dictionary: g_2["ti"] = J.call_static("Object", "assign", [{}, (g_2.get("ti") if g_2 is Dictionary else J.g(g_2, "ti")), {"got": {"d_raise1": X}, "bosses": X}])
				else: J.sk(g_2, "ti", J.call_static("Object", "assign", [{}, (g_2.get("ti") if g_2 is Dictionary else J.g(g_2, "ti")), {"got": {"d_raise1": X}, "bosses": X}]))
				J.sk((g_2.get("equip") if g_2 is Dictionary else J.g(g_2, "equip")), "zz", X)
				J.mc_push((g_2.get("army") if g_2 is Dictionary else J.g(g_2, "army")), J.call_static("Object", "assign", [J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [m])]), {"uid": 9999.0, "tw": 30.0, "rankI": X, "eq": X}]))
				var ok1 = null
				var _xs23 = J.exc_save()
				ok1 = L_GamePlayer.importCode((J.s(L_GamePlayer.CODE_TAG) + J.btoa(J.js_unescape(J.uri_enc(J.call_static("JSON", "stringify", [g_2]))))))
				pass
				if J.exc != null:
					var e = J.exc_take()
					J.fcall(ok, [false, ("importCode threw: " + J.s((e.get("message") if e is Dictionary else J.g(e, "message"))))])
					pass
				J.exc_restore(_xs23)
				J.fcall(ok, [ok1, "the repaired code loads"])
				J.fcall(eq, [J.g(J.gi((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), (J.length_((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist"))) - 1.0)), "rooms"), 0.0])
				var _f24 = func(h = null):
					return (J.eq((h.get("g") if h is Dictionary else J.g(h, "g")), 999.0) if J.t(J.eq((h.get("g") if h is Dictionary else J.g(h, "g")), 999.0)) else J.eq((h.get("res") if h is Dictionary else J.g(h, "res")), X))
				J.fcall(ok, [(not J.mc_some((L_GameData.S.get("hist") if L_GameData.S is Dictionary else J.g(L_GameData.S, "hist")), _f24))])
				var _f25 = func(x_1 = null):
					return J.eq((x_1.get("uid") if x_1 is Dictionary else J.g(x_1, "uid")), 9999.0)
				J.fcall(eq, [J.g(J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f25), "rankI"), L_GameData.twRank(30.0)])
				for t in J.iter(["hist", "bes", "titles", "army", "town"]):
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = t
					else: J.sk(L_UiIcons.ui, "tab", t)
					var h_1 = J.fcall(renderAll, [("poisoned " + J.s(t))])
					J.fcall(ok, [(not J.mc_includes(h_1, "<i>X")), t])
					pass
			var _f26 = func():
				var g_3 = L_GamePlayer.normalizeSave({"v": 2.0, "uid": 1.0, "player": {"lvl": 2.0}, "inv": [{"u": 5.0, "id": "0-wa"}], "army": [{"role": "striker", "lvl": 2.0, "rankI": 0.0, "name": "Imp", "uid": 9.0}]})
				L_GamePlayer.adoptSave(g_3)
				J.fcall(eq, [(L_GameData.S.get("uid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "uid")), 9.0])
				var it = L_GameRuns.addItem("0-ta")
				J.fcall(eq, [(it.get("u") if it is Dictionary else J.g(it, "u")), 10.0])
			return J.fcall(J.get_global("steps"), [["a poisoned save code cannot put markup in the page or break a tab", _f22], ["item and minion ids stay unique after loading", _f26]])
		J.fcall(test, ["Saves: a poisoned save code cannot put markup in the page or break a tab; item and minion ids stay unique after loading", _f21])
	J.fcall(_f1, [])
	var _f27 = func():
		var _d28 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d28.get("test") if _d28 is Dictionary else J.g(_d28, "test"))
		var ok_1 = (_d28.get("ok") if _d28 is Dictionary else J.g(_d28, "ok"))
		var eq_1 = (_d28.get("eq") if _d28 is Dictionary else J.g(_d28, "eq"))
		var _near_1 = (_d28.get("near") if _d28 is Dictionary else J.g(_d28, "near"))
		var _finite_1 = (_d28.get("finite") if _d28 is Dictionary else J.g(_d28, "finite"))
		var _fmt_1 = (_d28.get("fmt") if _d28 is Dictionary else J.g(_d28, "fmt"))
		var _BAD_TEXT_1 = (_d28.get("BAD_TEXT") if _d28 is Dictionary else J.g(_d28, "BAD_TEXT"))
		var _cleanHTML_1 = (_d28.get("cleanHTML") if _d28 is Dictionary else J.g(_d28, "cleanHTML"))
		var _mulberry32_1 = (_d28.get("mulberry32") if _d28 is Dictionary else J.g(_d28, "mulberry32"))
		var _seed__1 = (_d28.get("seed") if _d28 is Dictionary else J.g(_d28, "seed"))
		var _fix_1 = (_d28.get("fix") if _d28 is Dictionary else J.g(_d28, "fix"))
		var _seq_1 = (_d28.get("seq") if _d28 is Dictionary else J.g(_d28, "seq"))
		var _H_1 = (_d28.get("H") if _d28 is Dictionary else J.g(_d28, "H"))
		var _fresh_1 = (_d28.get("fresh") if _d28 is Dictionary else J.g(_d28, "fresh"))
		var setLvl_1 = (_d28.get("setLvl") if _d28 is Dictionary else J.g(_d28, "setLvl"))
		var foe_1 = (_d28.get("foe") if _d28 is Dictionary else J.g(_d28, "foe"))
		var arena_1 = (_d28.get("arena") if _d28 is Dictionary else J.g(_d28, "arena"))
		var _mkMinion_1 = (_d28.get("mkMinion") if _d28 is Dictionary else J.g(_d28, "mkMinion"))
		var _corpse_1 = (_d28.get("corpse") if _d28 is Dictionary else J.g(_d28, "corpse"))
		var _raiseScene_1 = (_d28.get("raiseScene") if _d28 is Dictionary else J.g(_d28, "raiseScene"))
		var _wear_1 = (_d28.get("wear") if _d28 is Dictionary else J.g(_d28, "wear"))
		var _give_1 = (_d28.get("give") if _d28 is Dictionary else J.g(_d28, "give"))
		var _canon_1 = (_d28.get("canon") if _d28 is Dictionary else J.g(_d28, "canon"))
		var _firstDiff_1 = (_d28.get("firstDiff") if _d28 is Dictionary else J.g(_d28, "firstDiff"))
		var renderAll_1 = (_d28.get("renderAll") if _d28 is Dictionary else J.g(_d28, "renderAll"))
		var _TABS_1 = (_d28.get("TABS") if _d28 is Dictionary else J.g(_d28, "TABS"))
		var _richState_1 = (_d28.get("richState") if _d28 is Dictionary else J.g(_d28, "richState"))
		var _invariants_1 = (_d28.get("invariants") if _d28 is Dictionary else J.g(_d28, "invariants"))
		var _NODE_1 = (_d28.get("NODE") if _d28 is Dictionary else J.g(_d28, "NODE"))
		var _bossFight_1 = (_d28.get("bossFight") if _d28 is Dictionary else J.g(_d28, "bossFight"))
		var _earn_1 = (_d28.get("earn") if _d28 is Dictionary else J.g(_d28, "earn"))
		var _eventScene_1 = (_d28.get("eventScene") if _d28 is Dictionary else J.g(_d28, "eventScene"))
		var _cursedRun_1 = (_d28.get("cursedRun") if _d28 is Dictionary else J.g(_d28, "cursedRun"))
		var _wonRoom_1 = (_d28.get("wonRoom") if _d28 is Dictionary else J.g(_d28, "wonRoom"))
		var _master_1 = (_d28.get("master") if _d28 is Dictionary else J.g(_d28, "master"))
		var _board_1 = (_d28.get("board") if _d28 is Dictionary else J.g(_d28, "board"))
		var _cdx_1 = (_d28.get("cdx") if _d28 is Dictionary else J.g(_d28, "cdx"))
		var _f29 = func():
			var was = (L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on"))
			J.fcall(ok_1, [J.mc_test(_RE0, L_Scenes.musicScene())])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "tower"
			else: J.sk(L_UiIcons.ui, "tab", "tower")
			J.fcall(ok_1, [J.mc_test(_RE1, L_Scenes.musicScene())])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(arena_1, [[J.fcall(foe_1, [])]])
			J.fcall(eq_1, [L_Scenes.musicScene(), "g0"])
			L_GameRuns.flee()
			J.fcall(setLvl_1, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
			L_GameRuns.startTower(1.0)
			J.fcall(eq_1, [L_Scenes.musicScene(), "tower:0"])
			L_GameRuns.flee()
			J.mcall(L_UiInput.ACTIONS, "music", [])
			J.fcall(eq_1, [(L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on")), (not (was is Array or was is Dictionary or (was and was == was)))])
			J.fcall(eq_1, [J.call_static("localStorage", "getItem", ["lotd-music"]), ("on" if J.t((L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on"))) else "off")])
			L_Scenes.music()
			J.mcall(L_UiInput.ACTIONS, "music", [])
			J.fcall(eq_1, [(L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on")), was])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			J.fcall(ok_1, [J.mc_test(_RE2, J.fcall(renderAll_1, ["settings"]))])
		J.fcall(test_1, ["Music: a switch in Settings, remembered; picks a scene; silent without Web Audio", _f29])
		var _f30 = func():
			var keep = J.call_static("Object", "assign", [{}, L_Scenes.VIEW])
			var _xs31 = J.exc_save()
			J.mcall(L_UiInput.ACTIONS, "view", ["size|2"])
			pass
			if J.exc == null:
				J.fcall(eq_1, [(L_Scenes.VIEW.get("size") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "size")), 2.0])
				pass
				if J.exc == null:
					J.fcall(ok_1, [J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["ts2"])])
					pass
					if J.exc == null:
						J.mcall(L_UiInput.ACTIONS, "view", ["size|9"])
						pass
						if J.exc == null:
							J.fcall(eq_1, [(L_Scenes.VIEW.get("size") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "size")), 3.0, "clamped at 130%"])
							pass
							if J.exc == null:
								J.fcall(ok_1, [J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["ts3"])])
								pass
								if J.exc == null:
									J.mcall(L_UiInput.ACTIONS, "view", ["size|0"])
									pass
									if J.exc == null:
										J.fcall(ok_1, [(not J.t(J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["ts2"])))])
										pass
										if J.exc == null:
											J.mcall(L_UiInput.ACTIONS, "view", ["size|-1"])
											pass
											if J.exc == null:
												J.fcall(eq_1, [(L_Scenes.VIEW.get("size") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "size")), (-1.0), "compact"])
												pass
												if J.exc == null:
													J.fcall(ok_1, [J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["compact"])])
													pass
													if J.exc == null:
														J.mcall(L_UiInput.ACTIONS, "view", ["size|-5"])
														pass
														if J.exc == null:
															J.fcall(eq_1, [(L_Scenes.VIEW.get("size") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "size")), (-1.0), "clamped low"])
															pass
															if J.exc == null:
																if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
																else: J.sk(L_UiIcons.ui, "tab", "settings")
																pass
																if J.exc == null:
																	J.fcall(ok_1, [J.mc_test(_RE3, J.fcall(renderAll_1, ["compact"]))])
																	pass
																	if J.exc == null:
																		J.mcall(L_UiInput.ACTIONS, "view", ["size|0"])
																		pass
																		if J.exc == null:
																			J.fcall(ok_1, [(not J.t(J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["compact"])))])
																			pass
																			if J.exc == null:
																				var c = (L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm"))
																				pass
																				if J.exc == null:
																					J.mcall(L_UiInput.ACTIONS, "view", ["calm"])
																					pass
																					if J.exc == null:
																						J.fcall(eq_1, [(L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm")), (not (c is Array or c is Dictionary or (c and c == c)))])
																						pass
																						if J.exc == null:
																							J.fcall(eq_1, [J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["calm"]), (L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm"))])
																							pass
																							if J.exc == null:
																								J.mcall(L_UiInput.ACTIONS, "view", ["hc"])
																								pass
																								if J.exc == null:
																									var _t32 = J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["hc"])
																									J.fcall(ok_1, [(_t32 if (_t32 is Array or _t32 is Dictionary or (_t32 and _t32 == _t32)) else (not J.t((L_Scenes.VIEW.get("hc") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "hc")))))])
																									pass
																									if J.exc == null:
																										J.fcall(eq_1, [J.g(J.call_static("JSON", "parse", [J.call_static("localStorage", "getItem", ["lotd-view"])]), "size"), 0.0])
																										pass
																										if J.exc == null:
																											if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
																											else: J.sk(L_UiIcons.ui, "tab", "settings")
																											pass
																											if J.exc == null:
																												J.fcall(ok_1, [J.mc_test(_RE4, J.fcall(renderAll_1, ["display"]))])
																												pass
			J.call_static("Object", "assign", [L_Scenes.VIEW, keep])
			L_UiView.saveView()
			L_UiView.applyView()
			J.exc_restore(_xs31)
		J.fcall(test_1, ["Display: text size, reduced motion and high contrast apply and are remembered", _f30])
		var _f33 = func():
			J.sk_acc(L_GameData.S, "gold", 777.0)
			var code_1 = L_GamePlayer.exportCode()
			J.sk_acc(L_GameData.S, "gold", 0.0)
			J.fcall(ok_1, [L_UiView.importText((("\n" + J.s(code_1)) + "\n"))])
			J.fcall(eq_1, [J.g(L_GameData.S, "gold"), 777.0])
			J.sk_acc(L_GameData.S, "gold", 5.0)
			J.fcall(ok_1, [L_UiView.importText(J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]), {"gold": 42.0}])]))])
			J.fcall(eq_1, [J.g(L_GameData.S, "gold"), 42.0])
			var cur_1 = L_GameData.S
			J.fcall(ok_1, [(not J.t(L_UiView.importText("hello")))])
			J.fcall(ok_1, [(not J.t(L_UiView.importText("")))])
			J.fcall(ok_1, [(not J.t(L_UiView.importText("{\"v\":9}")))])
			J.fcall(ok_1, [J.eq(L_GameData.S, cur_1)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["file"] = {"name": "save.txt", "text": code_1}
			else: J.sk(L_UiIcons.ui, "file", {"name": "save.txt", "text": code_1})
			J.sk_acc(L_GameData.S, "gold", 1.0)
			J.mcall(L_UiInput.ACTIONS, "loadfile", [])
			J.fcall(eq_1, [J.g(L_GameData.S, "gold"), 1.0, "asks first"])
			J.mcall(L_UiInput.ACTIONS, "loadfile", [])
			J.fcall(eq_1, [J.g(L_GameData.S, "gold"), 777.0])
			J.fcall(eq_1, [(L_UiIcons.ui.get("file") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "file")), null])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["file"] = {"name": "bad.txt", "text": "nope"}
			else: J.sk(L_UiIcons.ui, "file", {"name": "bad.txt", "text": "nope"})
			J.mcall(L_UiInput.ACTIONS, "loadfile", [])
			J.mcall(L_UiInput.ACTIONS, "loadfile", [])
			J.fcall(eq_1, [J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c"), "bad"])
			J.mcall(L_UiInput.ACTIONS, "dlsave", [])
			J.fcall(ok_1, [(L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			J.fcall(ok_1, [J.mc_test(_RE5, J.fcall(renderAll_1, ["save files"]))])
		J.fcall(test_1, ["Save files: a save file round-trips, plain JSON saves load too, junk is refused", _f33])
	J.fcall(_f27, [])
	var _f34 = func():
		var _d35 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d35.get("test") if _d35 is Dictionary else J.g(_d35, "test"))
		var ok_2 = (_d35.get("ok") if _d35 is Dictionary else J.g(_d35, "ok"))
		var eq_2 = (_d35.get("eq") if _d35 is Dictionary else J.g(_d35, "eq"))
		var _near_2 = (_d35.get("near") if _d35 is Dictionary else J.g(_d35, "near"))
		var _finite_2 = (_d35.get("finite") if _d35 is Dictionary else J.g(_d35, "finite"))
		var _fmt_2 = (_d35.get("fmt") if _d35 is Dictionary else J.g(_d35, "fmt"))
		var _BAD_TEXT_2 = (_d35.get("BAD_TEXT") if _d35 is Dictionary else J.g(_d35, "BAD_TEXT"))
		var _cleanHTML_2 = (_d35.get("cleanHTML") if _d35 is Dictionary else J.g(_d35, "cleanHTML"))
		var _mulberry32_2 = (_d35.get("mulberry32") if _d35 is Dictionary else J.g(_d35, "mulberry32"))
		var _seed__2 = (_d35.get("seed") if _d35 is Dictionary else J.g(_d35, "seed"))
		var _fix_2 = (_d35.get("fix") if _d35 is Dictionary else J.g(_d35, "fix"))
		var _seq_2 = (_d35.get("seq") if _d35 is Dictionary else J.g(_d35, "seq"))
		var _H_2 = (_d35.get("H") if _d35 is Dictionary else J.g(_d35, "H"))
		var _fresh_2 = (_d35.get("fresh") if _d35 is Dictionary else J.g(_d35, "fresh"))
		var setLvl_2 = (_d35.get("setLvl") if _d35 is Dictionary else J.g(_d35, "setLvl"))
		var _foe_2 = (_d35.get("foe") if _d35 is Dictionary else J.g(_d35, "foe"))
		var _arena_2 = (_d35.get("arena") if _d35 is Dictionary else J.g(_d35, "arena"))
		var mkMinion_2 = (_d35.get("mkMinion") if _d35 is Dictionary else J.g(_d35, "mkMinion"))
		var _corpse_2 = (_d35.get("corpse") if _d35 is Dictionary else J.g(_d35, "corpse"))
		var _raiseScene_2 = (_d35.get("raiseScene") if _d35 is Dictionary else J.g(_d35, "raiseScene"))
		var _wear_2 = (_d35.get("wear") if _d35 is Dictionary else J.g(_d35, "wear"))
		var give_2 = (_d35.get("give") if _d35 is Dictionary else J.g(_d35, "give"))
		var _canon_2 = (_d35.get("canon") if _d35 is Dictionary else J.g(_d35, "canon"))
		var _firstDiff_2 = (_d35.get("firstDiff") if _d35 is Dictionary else J.g(_d35, "firstDiff"))
		var renderAll_2 = (_d35.get("renderAll") if _d35 is Dictionary else J.g(_d35, "renderAll"))
		var _TABS_2 = (_d35.get("TABS") if _d35 is Dictionary else J.g(_d35, "TABS"))
		var _richState_2 = (_d35.get("richState") if _d35 is Dictionary else J.g(_d35, "richState"))
		var invariants_2 = (_d35.get("invariants") if _d35 is Dictionary else J.g(_d35, "invariants"))
		var NODE_2 = (_d35.get("NODE") if _d35 is Dictionary else J.g(_d35, "NODE"))
		var _bossFight_2 = (_d35.get("bossFight") if _d35 is Dictionary else J.g(_d35, "bossFight"))
		var _earn_2 = (_d35.get("earn") if _d35 is Dictionary else J.g(_d35, "earn"))
		var _eventScene_2 = (_d35.get("eventScene") if _d35 is Dictionary else J.g(_d35, "eventScene"))
		var _cursedRun_2 = (_d35.get("cursedRun") if _d35 is Dictionary else J.g(_d35, "cursedRun"))
		var _wonRoom_2 = (_d35.get("wonRoom") if _d35 is Dictionary else J.g(_d35, "wonRoom"))
		var _master_2 = (_d35.get("master") if _d35 is Dictionary else J.g(_d35, "master"))
		var _board_2 = (_d35.get("board") if _d35 is Dictionary else J.g(_d35, "board"))
		var _cdx_2 = (_d35.get("cdx") if _d35 is Dictionary else J.g(_d35, "cdx"))
		var _f36 = func():
			var _f37 = func():
				if not (NODE_2 is Array or NODE_2 is Dictionary or (NODE_2 and NODE_2 == NODE_2)):
					return null
				var ls = J.gi(J.g(J.builtin("window"), "__listeners"), "w:storage")
				J.fcall(ok_2, [((float(ls.size()) if ls is Array else J.length_(ls)) if (ls is Array or ls is Dictionary or (ls and ls == ls)) else ls), "listens for other tabs"])
				J.fcall(L_GamePlayer.save, [])
				var mine = J.call_static("localStorage", "getItem", [L_GameData.SAVE_KEY])
				J.sk_acc(L_GameData.S, "gold", 123.0)
				var _xs38 = J.exc_save()
				J.mcall(ls, J.key(0.0), [{"key": L_GameData.SAVE_KEY, "newValue": "{\"other\":1}"}])
				pass
				if J.exc == null:
					J.fcall(ok_2, [(L_GamePlayer.TAB.get("blocked") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "blocked"))])
					pass
					if J.exc == null:
						J.fcall(L_GamePlayer.save, [])
						pass
						if J.exc == null:
							J.fcall(eq_2, [J.call_static("localStorage", "getItem", [L_GameData.SAVE_KEY]), mine, "no overwrite while blocked"])
							pass
							if J.exc == null:
								J.fcall(ok_2, [J.mc_test(_RE6, J.fcall(renderAll_2, ["blocked"]))])
								pass
								if J.exc == null:
									J.mcall(L_UiInput.ACTIONS, "tabsync", [])
									pass
									if J.exc == null:
										J.fcall(ok_2, [(not J.t((L_GamePlayer.TAB.get("blocked") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "blocked"))))])
										pass
				if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["blocked"] = false
				else: J.sk(L_GamePlayer.TAB, "blocked", false)
				J.exc_restore(_xs38)
				J.mcall(ls, J.key(0.0), [{"key": "lotd-view", "newValue": "{}"}])
				J.fcall(ok_2, [(not J.t((L_GamePlayer.TAB.get("blocked") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "blocked")))), "other keys are ignored"])
			var _f39 = func():
				J.fcall(L_GamePlayer.save, [])
				var a = J.call_static("localStorage", "getItem", [L_GameData.SAVE_KEY])
				var writes = [null]
				writes[0] = 0.0
				var set_ = J.g(J.builtin("localStorage"), "setItem")
				var _f40 = func(k = null, v = null):
					if J.eq(k, L_GameData.SAVE_KEY):
						writes[0] = J.n(writes[0]) + 1.0
						pass
					return J.mcall(set_, "call", [null, k, v])
				J.sk(J.builtin("localStorage"), "setItem", _f40)
				var _xs41 = J.exc_save()
				J.fcall(L_GamePlayer.save, [])
				pass
				if J.exc == null:
					J.fcall(L_GamePlayer.save, [])
					pass
					if J.exc == null:
						J.fcall(eq_2, [writes[0], 0.0, "nothing changed"])
						pass
						if J.exc == null:
							var _o42 = L_GameData.S
							var _t43 = J.add(J.g(_o42, "gold"), 5.0)
							J.sk_acc(_o42, "gold", _t43)
							pass
							if J.exc == null:
								J.fcall(L_GamePlayer.save, [])
								pass
								if J.exc == null:
									J.fcall(eq_2, [writes[0], 1.0, "a change is saved"])
									pass
									if J.exc == null:
										J.call_static("localStorage", "removeItem", [L_GameData.SAVE_KEY])
										pass
										if J.exc == null:
											J.fcall(L_GamePlayer.save, [])
											pass
											if J.exc == null:
												J.fcall(eq_2, [writes[0], 2.0, "a missing save is written back"])
												pass
												if J.exc == null:
													J.fcall(ok_2, [J.call_static("localStorage", "getItem", [L_GameData.SAVE_KEY])])
													pass
				J.sk(J.builtin("localStorage"), "setItem", set_)
				J.exc_restore(_xs41)
				J.fcall(ok_2, [a])
			var _f44 = func():
				var g_4 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				if g_4 is Dictionary: g_4["notices"] = [{"m": "<img src=x onerror=alert(1)>", "c": "x\" onclick="}]
				else: J.sk(g_4, "notices", [{"m": "<img src=x onerror=alert(1)>", "c": "x\" onclick="}])
				if g_4 is Dictionary: g_4["memorial"] = [{"nick": "Bob", "name": "<svg onload=alert(2)>", "kind": "Rat", "rk": 0.0, "lvl": 1.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0}]
				else: J.sk(g_4, "memorial", [{"nick": "Bob", "name": "<svg onload=alert(2)>", "kind": "Rat", "rk": 0.0, "lvl": 1.0, "st": 0.0, "tr": [], "role": "striker", "day": 1.0}])
				J.fcall(ok_2, [L_GamePlayer.importCode(("LOTD1:" + J.btoa(J.js_unescape(J.uri_enc(J.call_static("JSON", "stringify", [g_4])))))), "imports"])
				J.fcall(eq_2, [J.g(J.gi((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), 0.0), "c"), "info"])
				J.fcall(ok_2, [(not J.mc_test(_RE7, L_UiPanels.notesHTML())), "notices"])
				J.fcall(ok_2, [(not J.mc_test(_RE8, L_UiLedger.memorialHTML())), "memorial"])
			return J.fcall(J.get_global("steps"), [["another tab saving stops this tab from saving until you load the newer save", _f37], ["an unchanged game is not written again, but a cleared save is written back", _f39], ["a pasted save code cannot put markup into the page (notices, memorial names)", _f44]])
		J.fcall(test_2, ["Safety: another tab saving stops this tab from saving until you load the newer save (and 2 more)", _f36])
		var _f45 = func():
			var _f46 = func():
				J.fcall(eq_2, [(float(L_GameGateRules.USET.size()) if L_GameGateRules.USET is Array else J.length_(L_GameGateRules.USET)), 7.0])
				var _f47 = func(d_1 = null):
					return ((not J.eq((d_1.get("id") if d_1 is Dictionary else J.g(d_1, "id")), ("u" + J.s(L_GameData.ABBEY)))) if J.t((d_1.get("uq") if d_1 is Dictionary else J.g(d_1, "uq"))) else (d_1.get("uq") if d_1 is Dictionary else J.g(d_1, "uq")))
				var _f48 = func(d_2 = null):
					return (d_2.get("id") if d_2 is Dictionary else J.g(d_2, "id"))
				var all = J.mc_map(J.mc_filter(J.call_static("Object", "values", [L_GameData.ITEM]), _f47), _f48)
				var _f49 = func(u = null):
					return (u.get("ids") if u is Dictionary else J.g(u, "ids"))
				var used = J.mc_flatMap(L_GameGateRules.USET, _f49)
				J.fcall(eq_2, [J.g(J.new_obj("Set", [used]), "size"), (float(used.size()) if used is Array else J.length_(used)), "no unique in two sets"])
				J.fcall(eq_2, [J.mc_join(J.mc_sort(J.mc_slice(used))), J.mc_join(J.mc_sort(J.mc_slice(all))), "every unique is in a set"])
				var _f50 = func(u_1 = null):
					var _f51 = func(id = null):
						return J.g(J.gi(L_GameData.ITEM, id), "slot")
					J.fcall(eq_2, [J.mc_join(J.mc_sort(J.mc_map((u_1.get("ids") if u_1 is Dictionary else J.g(u_1, "ids")), _f51))), "armor,relic,weapon", (u_1.get("name") if u_1 is Dictionary else J.g(u_1, "name"))])
					J.fcall(eq_2, [J.g(J.gi(L_GameData.ITEM, J.gi((u_1.get("ids") if u_1 is Dictionary else J.g(u_1, "ids")), 0.0)), "uset"), J.mc_indexOf(L_GameGateRules.USET, u_1)])
					var _t52 = L_GamePlayer.buffTxt(J.gi((u_1.get("b") if u_1 is Dictionary else J.g(u_1, "b")), 2.0))
					J.fcall(ok_2, [(L_GamePlayer.buffTxt(J.gi((u_1.get("b") if u_1 is Dictionary else J.g(u_1, "b")), 3.0)) if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else _t52), (J.s((u_1.get("name") if u_1 is Dictionary else J.g(u_1, "name"))) + " text")])
				J.mc_forEach(L_GameGateRules.USET, _f50)
			var _f53 = func():
				J.fcall(setLvl_2, [40.0])
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				var _m0 = L_GamePlayer.pMana()
				var r0 = J.fcall(L_GameData.G, ["raise"])
				var _mp0 = J.fcall(L_GameData.G, ["mpow"])
				var _f54 = func(id_1 = null):
					var it_1 = L_GameRuns.addItem(id_1, null)
					L_GameRuns.equip((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))
				var wearU = _f54
				J.fcall(wearU, ["u0"])
				J.fcall(eq_2, [L_GameGateRules.usetCount(0.0), 1.0])
				J.fcall(eq_2, [(J.n(J.fcall(L_GameData.G, ["raise"])) - J.n(r0)), (J.g(J.g((L_GameData.ITEM.get("u0") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u0")), "stats"), "raise") if J.t(J.g(J.g((L_GameData.ITEM.get("u0") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u0")), "stats"), "raise")) else 0.0), "one piece: no set bonus"])
				J.fcall(wearU, ["u1"])
				J.fcall(eq_2, [L_GameGateRules.usetCount(0.0), 2.0])
				J.fcall(eq_2, [J.fcall(L_GameData.G, ["raise"]), J.add(J.add(J.add(r0, (J.g(J.g((L_GameData.ITEM.get("u0") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u0")), "stats"), "raise") if J.t(J.g(J.g((L_GameData.ITEM.get("u0") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u0")), "stats"), "raise")) else 0.0)), (J.g(J.g((L_GameData.ITEM.get("u1") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u1")), "stats"), "raise") if J.t(J.g(J.g((L_GameData.ITEM.get("u1") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u1")), "stats"), "raise")) else 0.0)), J.g(J.gi(J.g((L_GameGateRules.USET[0] if L_GameGateRules.USET is Array and L_GameGateRules.USET.size() > 0 else J.gi(L_GameGateRules.USET, 0.0)), "b"), 2.0), "raise")), "two pieces"])
				var d0 = L_GameFaithStory.xb("dmgp")
				J.fcall(wearU, ["u2"])
				J.fcall(eq_2, [L_GameGateRules.usetCount(0.0), 3.0])
				J.fcall(eq_2, [(J.n(L_GameFaithStory.xb("dmgp")) - J.n(d0)), J.g(J.gi(J.g((L_GameGateRules.USET[0] if L_GameGateRules.USET is Array and L_GameGateRules.USET.size() > 0 else J.gi(L_GameGateRules.USET, 0.0)), "b"), 3.0), "dmgp"), "three pieces"])
				J.fcall(eq_2, [L_GameFaithStory.xb("xpp"), J.add(L_GamePlayer.titleB("xpp"), J.g(J.gi(J.g((L_GameGateRules.USET[0] if L_GameGateRules.USET is Array and L_GameGateRules.USET.size() > 0 else J.gi(L_GameGateRules.USET, 0.0)), "b"), 3.0), "xpp"))])
				var _t55 = J.le((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax())
				J.fcall(ok_2, [(J.le((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()) if (_t55 is Array or _t55 is Dictionary or (_t55 and _t55 == _t55)) else _t55)])
				J.fcall(invariants_2, ["uset"])
				L_GameRuns.unequip("weapon")
				J.fcall(eq_2, [L_GameGateRules.usetCount(0.0), 2.0])
				J.fcall(eq_2, [L_GameFaithStory.xb("dmgp"), d0, "the 3-piece bonus goes with the third piece"])
				var it_2 = L_GameRuns.addItem("w10", null)
				L_GameRuns.equip((it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u")))
				var it2 = L_GameRuns.addItem("w11", null)
				L_GameRuns.equip((it2.get("u") if it2 is Dictionary else J.g(it2, "u")))
				J.fcall(eq_2, [L_GameGateRules.usetCount(5.0), 2.0])
				J.fcall(eq_2, [L_GameGateRules.usetCount(0.0), 1.0, "only its armor is still worn"])
				J.fcall(ok_2, [J.ge(L_GameFaithStory.xb("hpp"), J.g(J.gi(J.g((L_GameGateRules.USET[5] if L_GameGateRules.USET is Array and L_GameGateRules.USET.size() > 5 else J.gi(L_GameGateRules.USET, 5.0)), "b"), 2.0), "hpp"))])
			return J.fcall(J.get_global("steps"), [["seven trios of one weapon, armor and relic; every unique but the abbey's Ledger-Chain belongs to exactly one", _f46], ["two and three worn pieces add their bonuses, on top of the gate set", _f53]])
		J.fcall(test_2, ["Unique sets: seven trios of one weapon, armor and relic; every unique but the abbey's Ledger-Chain belongs to exactly one (and 1 more)", _f45])
		var _f56 = func():
			var a_1 = L_GameRuns.addItem("w1", null)
			var b = L_GameRuns.addItem("w2", null)
			L_GameRuns.equip((a_1.get("u") if a_1 is Dictionary else J.g(a_1, "u")))
			L_GameRuns.equip((b.get("u") if b is Dictionary else J.g(b, "u")))
			var c_1 = J.fcall(give_2, ["w3"])
			var _t57 = J.mc_test(_RE9, L_UiPanels.itemCard(c_1, ""))
			J.fcall(ok_2, [(J.mc_test(_RE10, L_UiPanels.itemCard(c_1, "")) if (_t57 is Array or _t57 is Dictionary or (_t57 and _t57 == _t57)) else _t57)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(ok_2, [J.mc_test(_RE11, J.fcall(renderAll_2, ["panel"]))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "codex"
			else: J.sk(L_UiIcons.ui, "tab", "codex")
			J.mcall(L_UiInput.ACTIONS, "cx", ["sets"])
			var h_2 = J.fcall(renderAll_2, ["codex"])
			var _f58 = func(u_2 = null):
				return J.fcall(ok_2, [J.mc_includes(h_2, J.mc_replace((u_2.get("name") if u_2 is Dictionary else J.g(u_2, "name")), "'", "'")), (u_2.get("name") if u_2 is Dictionary else J.g(u_2, "name"))])
			J.mc_forEach(L_GameGateRules.USET, _f58)
			J.fcall(ok_2, [J.mc_test(_RE12, h_2)])
		J.fcall(test_2, ["Unique sets: item cards, the equipment panel and the Codex show them", _f56])
		var _f59 = func():
			var m_1 = J.fcall(mkMinion_2, [{}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			J.mcall(L_UiInput.ACTIONS, "renameo", [J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rn"] = "Half-typed"
			else: J.sk(L_UiIcons.ui, "rn", "Half-typed")
			J.fcall(ok_2, [J.mc_test(_RE13, J.fcall(renderAll_2, ["redraw"])), "shows the typed text"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rn"] = "<b>\"x\"</b>"
			else: J.sk(L_UiIcons.ui, "rn", "<b>\"x\"</b>")
			var h_3 = J.fcall(renderAll_2, ["dirty"])
			var _t60 = J.mc_test(_RE14, h_3)
			J.fcall(ok_2, [((not J.mc_test(_RE15, h_3)) if (_t60 is Array or _t60 is Dictionary or (_t60 and _t60 == _t60)) else _t60), "never raw HTML in the box"])
		J.fcall(test_2, ["Army: the rename box keeps what you typed across a redraw, cleaned (bug found in review)", _f59])
		var _f61 = func():
			var a_2 = J.fcall(mkMinion_2, [{"role": "striker"}])
			var b_1 = J.fcall(mkMinion_2, [{"role": "striker"}])
			if a_2 is Dictionary: a_2["fused"] = "1"
			else: J.sk(a_2, "fused", "1")
			if b_1 is Dictionary: b_1["fused"] = (-3.0)
			else: J.sk(b_1, "fused", (-3.0))
			var g_5 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_2, [J.g(J.gi((g_5.get("army") if g_5 is Dictionary else J.g(g_5, "army")), 0.0), "fused"), 1.0])
			J.fcall(eq_2, [J.g(J.gi((g_5.get("army") if g_5 is Dictionary else J.g(g_5, "army")), 1.0), "fused"), 0.0])
			if a_2 is Dictionary: a_2["fused"] = 7.0
			else: J.sk(a_2, "fused", 7.0)
			J.fcall(eq_2, [J.g(J.gi(J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "army"), 0.0), "fused"), L_GamePhasesTown.FUSE_MAX])
			var _c_2 = J.fcall(mkMinion_2, [{}])
			J.fcall(eq_2, [J.has_key(J.gi(J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "army"), 2.0), "fused"), false, "never fused: no field added"])
		J.fcall(test_2, ["Saves: a damaged fusion count is clamped, so the two-fusion limit holds (bug found in review)", _f61])
		var _f62 = func():
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var h_4 = J.fcall(renderAll_2, ["new game"])
			var _t63 = (not J.mc_test(_RE16, h_4))
			J.fcall(ok_2, [((not J.mc_test(_RE17, h_4)) if (_t63 is Array or _t63 is Dictionary or (_t63 and _t63 == _t63)) else _t63), "hidden at the start"])
			var _it_3 = J.fcall(give_2, ["2-wa"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
			else: J.sk(L_UiIcons.ui, "tab", "gear")
			h_4 = J.fcall(renderAll_2, ["gear"])
			var _t64 = (not J.mc_test(_RE18, h_4))
			var _t65 = ((not J.mc_test(_RE19, h_4)) if (_t64 is Array or _t64 is Dictionary or (_t64 and _t64 == _t64)) else _t64)
			J.fcall(ok_2, [((not J.mc_test(_RE20, h_4)) if (_t65 is Array or _t65 is Dictionary or (_t65 and _t65 == _t65)) else _t65)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			J.fcall(renderAll_2, ["locked town"])
			J.fcall(eq_2, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates", "a closed tab falls back to the gates"])
			J.fcall(setLvl_2, [6.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			h_4 = J.fcall(renderAll_2, ["one clear"])
			var _t66 = (not J.mc_test(_RE16, h_4))
			J.fcall(ok_2, [((not J.mc_test(_RE17, h_4)) if (_t66 is Array or _t66 is Dictionary or (_t66 and _t66 == _t66)) else _t66), "one clear is not enough, whatever the level"])
			J.fcall(setLvl_2, [1.0])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0})
			h_4 = J.fcall(renderAll_2, ["after two clears"])
			var _t67 = L_GamePhasesTown.townOpen()
			J.fcall(ok_2, [(J.mc_test(_RE17, h_4) if (_t67 is Array or _t67 is Dictionary or (_t67 and _t67 == _t67)) else _t67)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "market"
			else: J.sk(L_UiIcons.ui, "tab", "market")
			J.fcall(ok_2, [J.mc_test(_RE16, J.fcall(renderAll_2, ["the Necropolis"])), "R40: Buildings in the Necropolis"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var _f68 = func(t_1 = null):
				return J.eq((t_1.get("id") if t_1 is Dictionary else J.g(t_1, "id")), "townopen")
			J.fcall(ok_2, [J.mcall(J.mc_find(L_GameSkillsMarket.TIPS, _f68), "when", [])])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
			else: J.sk(L_UiIcons.ui, "tab", "gear")
			J.fcall(ok_2, [J.mc_test(_RE18, J.fcall(renderAll_2, ["a clear and spare gear"])), "R38: the workbench opens on the first gear that wants it"])
			L_GameData.PACE_ON = false
			var _xs69 = J.exc_save()
			J.fcall(ok_2, [(not J.mc_test(_RE18, J.fcall(renderAll_2, ["still early"])))])
			pass
			if J.exc == null:
				if L_GameData.S is Dictionary: L_GameData.S["dust"] = 1.0
				else: J.sk(L_GameData.S, "dust", 1.0)
				pass
				if J.exc == null:
					J.fcall(ok_2, [J.mc_test(_RE18, J.fcall(renderAll_2, ["with dust"]))])
					pass
					if J.exc == null:
						if L_GameData.S is Dictionary: L_GameData.S["dust"] = 0.0
						else: J.sk(L_GameData.S, "dust", 0.0)
						pass
						if J.exc == null:
							J.fcall(setLvl_2, [6.0])
							pass
							if J.exc == null:
								J.fcall(ok_2, [J.mc_test(_RE19, J.fcall(renderAll_2, ["level 6"]))])
								pass
			L_GameData.PACE_ON = true
			J.exc_restore(_xs69)
		J.fcall(test_2, ["Screens: the Town tab, bounty board, salvage and enchanting appear only once they matter", _f62])
	J.fcall(_f34, [])
	var _f70 = func():
		var _d71 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d71.get("test") if _d71 is Dictionary else J.g(_d71, "test"))
		var ok_3 = (_d71.get("ok") if _d71 is Dictionary else J.g(_d71, "ok"))
		var eq_3 = (_d71.get("eq") if _d71 is Dictionary else J.g(_d71, "eq"))
		var _near_3 = (_d71.get("near") if _d71 is Dictionary else J.g(_d71, "near"))
		var _finite_3 = (_d71.get("finite") if _d71 is Dictionary else J.g(_d71, "finite"))
		var _fmt_3 = (_d71.get("fmt") if _d71 is Dictionary else J.g(_d71, "fmt"))
		var _BAD_TEXT_3 = (_d71.get("BAD_TEXT") if _d71 is Dictionary else J.g(_d71, "BAD_TEXT"))
		var _cleanHTML_3 = (_d71.get("cleanHTML") if _d71 is Dictionary else J.g(_d71, "cleanHTML"))
		var _mulberry32_3 = (_d71.get("mulberry32") if _d71 is Dictionary else J.g(_d71, "mulberry32"))
		var _seed__3 = (_d71.get("seed") if _d71 is Dictionary else J.g(_d71, "seed"))
		var _fix_3 = (_d71.get("fix") if _d71 is Dictionary else J.g(_d71, "fix"))
		var _seq_3 = (_d71.get("seq") if _d71 is Dictionary else J.g(_d71, "seq"))
		var _H_3 = (_d71.get("H") if _d71 is Dictionary else J.g(_d71, "H"))
		var _fresh_3 = (_d71.get("fresh") if _d71 is Dictionary else J.g(_d71, "fresh"))
		var setLvl_3 = (_d71.get("setLvl") if _d71 is Dictionary else J.g(_d71, "setLvl"))
		var foe_3 = (_d71.get("foe") if _d71 is Dictionary else J.g(_d71, "foe"))
		var arena_3 = (_d71.get("arena") if _d71 is Dictionary else J.g(_d71, "arena"))
		var _mkMinion_3 = (_d71.get("mkMinion") if _d71 is Dictionary else J.g(_d71, "mkMinion"))
		var _corpse_3 = (_d71.get("corpse") if _d71 is Dictionary else J.g(_d71, "corpse"))
		var _raiseScene_3 = (_d71.get("raiseScene") if _d71 is Dictionary else J.g(_d71, "raiseScene"))
		var _wear_3 = (_d71.get("wear") if _d71 is Dictionary else J.g(_d71, "wear"))
		var give_3 = (_d71.get("give") if _d71 is Dictionary else J.g(_d71, "give"))
		var _canon_3 = (_d71.get("canon") if _d71 is Dictionary else J.g(_d71, "canon"))
		var _firstDiff_3 = (_d71.get("firstDiff") if _d71 is Dictionary else J.g(_d71, "firstDiff"))
		var renderAll_3 = (_d71.get("renderAll") if _d71 is Dictionary else J.g(_d71, "renderAll"))
		var _TABS_3 = (_d71.get("TABS") if _d71 is Dictionary else J.g(_d71, "TABS"))
		var _richState_3 = (_d71.get("richState") if _d71 is Dictionary else J.g(_d71, "richState"))
		var _invariants_3 = (_d71.get("invariants") if _d71 is Dictionary else J.g(_d71, "invariants"))
		var _NODE_3 = (_d71.get("NODE") if _d71 is Dictionary else J.g(_d71, "NODE"))
		var _bossFight_3 = (_d71.get("bossFight") if _d71 is Dictionary else J.g(_d71, "bossFight"))
		var _earn_3 = (_d71.get("earn") if _d71 is Dictionary else J.g(_d71, "earn"))
		var _eventScene_3 = (_d71.get("eventScene") if _d71 is Dictionary else J.g(_d71, "eventScene"))
		var _cursedRun_3 = (_d71.get("cursedRun") if _d71 is Dictionary else J.g(_d71, "cursedRun"))
		var _wonRoom_3 = (_d71.get("wonRoom") if _d71 is Dictionary else J.g(_d71, "wonRoom"))
		var _master_3 = (_d71.get("master") if _d71 is Dictionary else J.g(_d71, "master"))
		var _board_3 = (_d71.get("board") if _d71 is Dictionary else J.g(_d71, "board"))
		var _cdx_3 = (_d71.get("cdx") if _d71 is Dictionary else J.g(_d71, "cdx"))
		var _f72 = func():
			J.fcall(setLvl_3, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0}})
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "fury"}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "fury"})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.fcall(eq_3, [L_GameGateRules.curseRise(0.0), 0.0, "Throne not cleared yet"])
			var lv0 = J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "lvl")
			L_GameRuns.flee()
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0, 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "fury"}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "fury"})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.fcall(eq_3, [L_GameGateRules.curseRise(0.0), ((40.0 - J.n(L_GameGateRules.CURSE_GAP)) - J.n(J.g((L_GameData.RK[0] if L_GameData.RK is Array and L_GameData.RK.size() > 0 else J.gi(L_GameData.RK, 0.0)), "lv")))])
			var _f73 = func(e_1 = null):
				return J.ge((e_1.get("lvl") if e_1 is Dictionary else J.g(e_1, "lvl")), (40.0 - J.n(L_GameGateRules.CURSE_GAP)))
			J.fcall(ok_3, [J.mc_every(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f73), "foes rose"])
			J.fcall(ok_3, [J.gt(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "lvl"), lv0)])
			L_GameRuns.flee()
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 1.0, "id": "fury"}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 1.0, "id": "fury"})
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			J.fcall(eq_3, [L_GameGateRules.curseRise(0.0), 0.0, "a plain gate stays as it is"])
			L_GameRuns.flee()
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "horde"}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "horde"})
			J.fcall(ok_3, [J.mc_test(_RE21, J.fcall(renderAll_3, ["gate card"]))])
		J.fcall(test_3, ["Curses: after the Throne falls, a cursed gate's foes rise to five levels below you; before that, and in plain gates, they do not", _f72])
		var _f74 = func():
			J.fcall(eq_3, [L_GameData.twHpF(60.0), 60.0])
			J.fcall(eq_3, [L_GameData.twAtkF(60.0), 60.0])
			J.fcall(eq_3, [L_GameData.twHpF(100.0), 120.0])
			J.fcall(eq_3, [L_GameData.twAtkF(100.0), 120.0])
			J.fcall(eq_3, [J.g(L_GameData.towerStats(100.0, 60.0, 1.0, 1.0, false, false), "atk"), J.m_max_v([1.0, J.m_round(((((3.2 * J.n((L_GameData.TW.get("atk0") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "atk0")))) * J.m_pow(J.add(1.0, (L_GameData.TW.get("atkG") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "atkG"))), 119.0)) * J.n((L_GameData.DIFF.get("atk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "atk")))) * (1.0 + (0.12 * 59.0))))]), "floor 100 attacks like a straight floor 120"])
			J.fcall(eq_3, [L_GameData.recLv(20.0), 20.0])
			J.fcall(eq_3, [L_GameData.recLv(60.0), 40.0])
			J.fcall(eq_3, [L_GameData.recLv(90.0), 76.0])
			J.fcall(eq_3, [L_GameData.recLv(100.0), 88.0])
			var f = 2.0
			var _first75 = true
			while true:
				if not _first75:
					f = J.n(f) + 1.0
					pass
				_first75 = false
				if not (J.le(f, 200.0)):
					break
				J.fcall(ok_3, [J.ge(L_GameData.recLv(f), L_GameData.recLv((J.n(f) - 1.0))), ("never drops at floor " + J.s(f))])
				pass
			J.fcall(eq_3, [J.g(L_GameData.towerStats(30.0, 20.0, 1.0, 1.0, false, false), "hp"), J.m_round(((((14.0 * J.n((L_GameData.TW.get("hp0") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "hp0")))) * J.m_pow(J.add(1.0, (L_GameData.TW.get("hpG") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "hpG"))), 29.0)) * J.n((L_GameData.DIFF.get("hp") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "hp")))) * (1.0 + (0.16 * 19.0)))), "floors up to 60 are unchanged"])
		J.fcall(test_3, ["Tower: the climb steepens faster past floor 60 (the Soul Tether ended one-shots), and the recommended level tells the truth", _f74])
		var _f76 = func():
			if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["bakDay"] = null
			else: J.sk(L_GamePlayer.TAB, "bakDay", null)
			if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["last"] = null
			else: J.sk(L_GamePlayer.TAB, "last", null)
			var i_1 = 1.0
			var _first77 = true
			while true:
				if not _first77:
					i_1 = J.n(i_1) + 1.0
					pass
				_first77 = false
				if not (J.le(i_1, L_GamePlayer.BAK_N)):
					break
				J.call_static("localStorage", "removeItem", [L_GamePlayer.bakKey(i_1)])
				pass
			J.sk_acc(L_GameData.S, "gold", 1.0)
			J.fcall(L_GamePlayer.save, [])
			J.fcall(eq_3, [J.g(L_GamePlayer.bakRead(1.0), "day"), 1.0])
			J.sk_acc(L_GameData.S, "gold", 2.0)
			J.fcall(L_GamePlayer.save, [])
			J.fcall(eq_3, [J.g(J.g(L_GamePlayer.bakRead(1.0), "data"), "gold"), 1.0, "once per day"])
			var d_3 = 0.0
			var _first78 = true
			while true:
				if not _first78:
					d_3 = J.n(d_3) + 1.0
					pass
				_first78 = false
				if not (J.lt(d_3, 4.0)):
					break
				L_GamePlayer.endDay()
				J.sk_acc(L_GameData.S, "gold", J.add(10.0, d_3))
				J.fcall(L_GamePlayer.save, [])
				pass
			J.fcall(eq_3, [J.g(L_GamePlayer.bakRead(1.0), "day"), 5.0])
			J.fcall(eq_3, [J.g(L_GamePlayer.bakRead(3.0), "day"), 3.0])
			J.fcall(eq_3, [J.call_static("localStorage", "getItem", [L_GamePlayer.bakKey(4.0)]), null, "only three"])
			J.fcall(arena_3, [[J.fcall(foe_3, [])]])
			var _n_1 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			L_GamePlayer.endDay()
			J.fcall(L_GamePlayer.save, [])
			var _t79 = (not J.eq(J.g(L_GamePlayer.bakRead(1.0), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))
			J.fcall(ok_3, [(_t79 if (_t79 is Array or _t79 is Dictionary or (_t79 and _t79 == _t79)) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")), "no backup from inside a fight"])
			L_GameRuns.flee()
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			var h_5 = J.fcall(renderAll_3, ["settings"])
			var _t80 = J.mc_test(_RE22, h_5)
			J.fcall(ok_3, [(J.mc_test(_RE23, h_5) if (_t80 is Array or _t80 is Dictionary or (_t80 and _t80 == _t80)) else _t80)])
			var b3 = J.g(L_GamePlayer.bakRead(3.0), "data")
			J.mcall(L_UiInput.ACTIONS, "bakload", ["3"])
			J.fcall(eq_3, [(L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "bl3", "asks first"])
			J.mcall(L_UiInput.ACTIONS, "bakload", ["3"])
			J.fcall(eq_3, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (b3.get("day") if b3 is Dictionary else J.g(b3, "day"))])
			J.fcall(eq_3, [J.g(L_GameData.S, "gold"), J.g(b3, "gold")])
			J.fcall(ok_3, [J.mc_test(_RE24, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))])
		J.fcall(test_3, ["Saves: the first save of each day is kept as an earlier autosave (three at most), and can be restored", _f76])
		J.fcall(test_3, ["Saves: files on disk survive a crash while saving, a damaged save, and a game replaced by another", _disk_test.bind(ok_3, eq_3)])
		var _f81 = func():
			var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__1 is Dictionary: P__1["pts"] = 3.0
			else: J.sk(P__1, "pts", 3.0)
			var h_6 = J.fcall(renderAll_3, ["preview"])
			var a_3 = L_GamePlayer.pAtk()
			var m_2 = L_GamePlayer.pMax()
			J.fcall(ok_3, [J.mc_test(_RE25, h_6)])
			J.fcall(ok_3, [J.mc_test(_RE26, h_6), "Strength: minion attack"])
			J.fcall(ok_3, [J.mc_test(_RE27, h_6)])
			J.fcall(ok_3, [J.mc_test(_RE28, h_6)])
			J.fcall(ok_3, [J.mc_test(_RE29, h_6), "Will follows RAISE_WILL"])
			J.sk((P__1.get("stats") if P__1 is Dictionary else J.g(P__1, "stats")), "strength", 4.0)
			J.fcall(ok_3, [(not J.mc_test(_RE30, L_UiPanels.statGain("strength"))), "4 to 5: no new piercing"])
			J.sk((P__1.get("stats") if P__1 is Dictionary else J.g(P__1, "stats")), "strength", 5.0)
			J.fcall(ok_3, [J.mc_test(_RE31, L_UiPanels.statGain("strength")), "5 to 6: +1% piercing"])
			J.sk((P__1.get("stats") if P__1 is Dictionary else J.g(P__1, "stats")), "strength", 4.0)
			J.fcall(eq_3, [L_UiView.trText("Next point: Strike +2, crit +0.5%, armor pierce +1%"), "Sonraki puan: Vuruş +2, kritik +%0.5, zırh delme +%1"])
			J.fcall(eq_3, [L_UiView.trText("Next point: Max HP +5, damage taken -0.25%, healing received +1.5%"), "Sonraki puan: Azami Can +5, alınan hasar -%0.25, alınan iyileşme +%1.5"])
			J.fcall(eq_3, [L_UiView.trText("minion attack +1.3%"), "hizmetkâr saldırısı +%1.3"])
			J.fcall(eq_3, [L_UiView.trText("Next point: Mana +6, Siphon +3, Ward +3, skill damage +1%"), "Sonraki puan: Mana +6, Emme +3, Kalkan +3, yetenek hasarı +%1"])
			J.fcall(eq_3, [L_UiView.trText("Next point: Mana +3, Slots +1, raise +1.1%, minions +2%"), "Sonraki puan: Mana +3, Ordu yeri +1, diriltme +%1.1, hizmetkârlar +%2"])
			J.fcall(eq_3, [L_GamePlayer.pAtk(), a_3, "previewing changes nothing"])
			J.fcall(eq_3, [L_GamePlayer.pMax(), m_2])
			if P__1 is Dictionary: P__1["pts"] = 0.0
			else: J.sk(P__1, "pts", 0.0)
			J.fcall(ok_3, [(not J.mc_test(_RE32, J.fcall(renderAll_3, ["no points"])))])
		J.fcall(test_3, ["Stats: each + button previews what the next point gives, from the real formulas", _f81])
		var _f82 = func():
			J.fcall(ok_3, [J.mc_test(_RE33, L_UiPanels.itemCard(J.fcall(give_3, ["3-wa"]), ""))])
			J.fcall(ok_3, [(not J.mc_test(_RE34, L_UiPanels.itemCard(J.fcall(give_3, ["u0"]), "")))])
		J.fcall(test_3, ["Accessibility: an item's gate set is spelled out for screen readers", _f82])
		var _f83 = func():
			J.fcall(eq_3, [J.g((L_GamePlayer.TITLE.get("m0") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "m0")), "req"), "Clear the Rat Warren 10 times."])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clrN0": 10.0}
			else: J.sk(L_GameData.S, "ti", {"clrN0": 10.0})
			J.fcall(ok_3, [J.mcall((L_GamePlayer.TITLE.get("m0") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "m0")), "ok", [])])
			J.fcall(eq_3, [J.g((L_GamePlayer.TITLE.get("m5") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "m5")), "req"), "Clear the Throne of Ash 25 times."])
			var _f84 = func(n_2 = null):
				if not J.mc_includes(L_GameData.TW_BOSS, n_2):
					J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), n_2, L_GameData.KNOW_AT)
					pass
			J.mc_forEach(L_GamePlayer.allNames(), _f84)
			J.fcall(ok_3, [J.mcall((L_GamePlayer.TITLE.get("d_all") if L_GamePlayer.TITLE is Dictionary else J.g(L_GamePlayer.TITLE, "d_all")), "ok", []), "no warden kills needed"])
		J.fcall(test_3, ["Titles: gate-farming titles ask for fewer clears, and Keeper of the Ledger leaves the wardens out", _f83])
	J.fcall(_f70, [])

# C1: scripts/saves.gd, on a folder of its own. A crash is played by leaving on disk what it would have left.
const Disk = preload("res://scripts/saves.gd")

static func _disk_save(day: int, gold := 0) -> String:
	return JSON.stringify({"v": 2, "day": day, "gold": gold, "army": [], "player": {"lvl": day + 1}})

static func _disk_raw(kind: String, txt: String) -> void:
	var f := FileAccess.open(Disk.path(kind) if kind != "new" else Disk.path() + ".new", FileAccess.WRITE)
	f.store_string(txt)
	f.close()
	Disk.forget()

static func _disk_clear() -> void:
	for n in DirAccess.get_files_at(Disk.dir):
		DirAccess.remove_absolute(Disk.dir.path_join(n))
	Disk.forget()

static func _disk_test(ok: Callable, eq: Callable) -> void:
	Disk.dir = "user://save-test-%d" % OS.get_process_id()
	DirAccess.make_dir_recursive_absolute(Disk.dir)
	_disk_steps(ok, eq)
	_disk_clear()
	DirAccess.remove_absolute(Disk.dir)
	Disk.dir = "user://"

static func _disk_steps(ok: Callable, eq: Callable) -> void:
	var gold := func() -> float: return JSON.parse_string(Disk.best().text).gold if not Disk.best().is_empty() else -1.0
	# a save an older build left, alone in the folder, loads and is saved over as before
	_disk_raw("", _disk_save(4, 1))
	eq.call(gold.call(), 1.0, "an older build's save")
	ok.call(Disk.write(_disk_save(4, 2)))
	eq.call(gold.call(), 2.0)
	eq.call(Disk.kept().size(), 0, "the same game is not put aside")
	# a crash while the new save is being written: the old one stands
	for cut in ["", _disk_save(4, 3).left(20)]:
		_disk_raw("new", cut)
		eq.call(gold.call(), 2.0, "cut short while writing")
		eq.call(Disk.best().fallback, false)
	# a crash between the two renames: the new one is whole and nothing is lost, also through the next save
	DirAccess.rename_absolute(Disk.path(), Disk.path("prev"))
	_disk_raw("new", _disk_save(4, 3))
	eq.call(gold.call(), 3.0, "cut short between the renames")
	eq.call(Disk.best().fallback, false)
	ok.call(Disk.write(_disk_save(4, 4)))
	eq.call(JSON.parse_string(Disk.text_of(Disk.path("prev"))).gold, 3.0)
	# a damaged main save (emptied, cut, or the zeros of a power cut): the one before it, and it never replaces a good copy
	var zeros := PackedByteArray()
	zeros.resize(200)
	for bad in ["", _disk_save(4, 4).left(30), null]:
		_disk_raw("", bad if bad != null else "")
		if bad == null:
			var f := FileAccess.open(Disk.path(), FileAccess.WRITE)
			f.store_buffer(zeros)
			f.close()
		eq.call(gold.call(), 3.0, "the save before the damaged one")
		eq.call(Disk.best().fallback, true)
	ok.call(Disk.write(_disk_save(4, 5)))
	eq.call(gold.call(), 5.0)
	eq.call(JSON.parse_string(Disk.text_of(Disk.path("prev"))).gold, 3.0, "the good copy stays")
	# a save the rules turn down is treated the same
	Disk.refused = true
	ok.call(Disk.write(_disk_save(4, 6)))
	eq.call(JSON.parse_string(Disk.text_of(Disk.path("prev"))).gold, 3.0)
	# the first save of each of the last three days
	for d in [5, 6, 7]:
		Disk.write(_disk_save(d, d * 10))
		Disk.write(_disk_save(d, d * 10 + 1))
	ok.call([1, 2, 3].map(func(i): return JSON.parse_string(Disk.text_of(Disk.path("day%d" % i))).gold) == [70.0, 60.0, 50.0])
	_disk_raw("", "")
	_disk_raw("prev", "")
	eq.call(gold.call(), 70.0, "the newest day, when both newer saves are gone")
	# nothing is written over with a broken save
	Disk.write(_disk_save(7, 72))
	eq.call(Disk.write("{\"day\": 7"), false)
	eq.call(gold.call(), 72.0)
	# another game puts this one aside; its own copies start afresh; so does a new cycle (the day goes back)
	ok.call(Disk.write(_disk_save(9, 90), true))
	ok.call(Disk.kept().map(func(k): return k.day) == [7])
	ok.call(not FileAccess.file_exists(Disk.path("prev")), "no copy of the other game to fall back to")
	eq.call(Disk.text_of(Disk.path("day1")), _disk_save(9, 90))
	ok.call(not FileAccess.file_exists(Disk.path("day2")))
	ok.call(Disk.write(_disk_save(1)))
	ok.call(Disk.kept().map(func(k): return k.day) == [9, 7])
	# five are kept, and false starts do not push out a long run
	for i in 6:
		ok.call(Disk.write(_disk_save(1, 100 + i), true))
	eq.call(Disk.kept().size(), 5)
	ok.call(Disk.kept().filter(func(k): return k.day > 1).map(func(k): return k.day) == [9, 7])
	# brought back: it is the main save again and its copy goes
	var back: Dictionary = Disk.kept().filter(func(k): return k.day == 9)[0]
	ok.call(Disk.write(back.text, true))
	Disk.drop_kept(back.path)
	eq.call(gold.call(), 90.0)
	ok.call(Disk.kept().filter(func(k): return k.day > 1).map(func(k): return k.day) == [7])

static var _RE0 = J.re("^town:(calm|uneasy|afraid|terror)$", "")
static var _RE1 = J.re("^tower:\\d+$", "")
static var _RE2 = J.re("data-a=\"music\"", "")
static var _RE3 = J.re("data-k=\"size\\|-1\"[^>]*aria-pressed=\"true\">90%", "")
static var _RE4 = J.re("data-a=\"view\" data-k=\"size\\|1\"", "")
static var _RE5 = J.re("data-a=\"dlsave\"", "")
static var _RE6 = J.re("data-a=\"tabsync\"", "")
static var _RE7 = J.re("<img", "")
static var _RE8 = J.re("<svg onload", "")
static var _RE9 = J.re("Unique set: <b>Wardens&#39;|Unique set: <b>Wardens'", "")
static var _RE10 = J.re("\\(2\\/3 worn\\)", "")
static var _RE11 = J.re("uset-on\">Wardens", "")
static var _RE12 = J.re("Worn 2\\/3", "")
static var _RE13 = J.re("id=\"rn\"[^>]*value=\"Half-typed\"", "")
static var _RE14 = J.re("value=\"bxb\"", "")
static var _RE15 = J.re("value=\"<b>", "")
static var _RE16 = J.re("data-k=\"town\"", "")
static var _RE17 = J.re("The Board", "")
static var _RE18 = J.re("data-a=\"salvage\"", "")
static var _RE19 = J.re("data-a=\"ench\"", "")
static var _RE20 = J.re(" dust<", "")
static var _RE21 = J.re("&middot; Foes Lv 35<", "")
static var _RE22 = J.re("Earlier autosaves", "")
static var _RE23 = J.re("data-a=\"bakload\" data-k=\"3\"", "")
static var _RE24 = J.re("Restored", "")
static var _RE25 = J.re("Next point: Strike \\+[23], crit \\+0.5%", "")
static var _RE26 = J.re("minion attack \\+1.3%", "")
static var _RE27 = J.re("Next point: Max HP \\+5, damage taken -0.25%, healing received \\+1.5%", "")
static var _RE28 = J.re("Ward \\+3, skill damage \\+2%, minion attack \\+1.2%", "")
static var _RE29 = J.re("raise \\+1.1%", "")
static var _RE30 = J.re("armor pierce", "")
static var _RE31 = J.re("armor pierce \\+1%", "")
static var _RE32 = J.re("Next point", "")
static var _RE33 = J.re("class=\"sr\"> &middot; gate B set", "")
static var _RE34 = J.re("class=\"sr\"", "")
