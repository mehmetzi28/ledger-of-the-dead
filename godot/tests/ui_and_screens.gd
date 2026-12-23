# Translated from src/groups/ui-and-screens.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_UiAndScreens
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
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var _seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var _H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var _corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var _raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var _wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
		var _canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var _firstDiff = (_d2.get("firstDiff") if _d2 is Dictionary else J.g(_d2, "firstDiff"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var TABS = (_d2.get("TABS") if _d2 is Dictionary else J.g(_d2, "TABS"))
		var richState = (_d2.get("richState") if _d2 is Dictionary else J.g(_d2, "richState"))
		var _invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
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
				for t in J.iter(TABS):
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = t
					else: J.sk(L_UiIcons.ui, "tab", t)
					J.fcall(renderAll, [(("fresh game, " + J.s(t)) + " tab")])
					pass
				J.fcall(richState, [])
				for t_1 in J.iter(TABS):
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = t_1
					else: J.sk(L_UiIcons.ui, "tab", t_1)
					J.fcall(renderAll, [(("late game, " + J.s(t_1)) + " tab")])
					pass
			var _f5 = func():
				J.fcall(richState, [])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "bes"
				else: J.sk(L_UiIcons.ui, "tab", "bes")
				var _f6 = func(n = null):
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bes"] = n
					else: J.sk(L_UiIcons.ui, "bes", n)
					J.fcall(renderAll, [("bestiary: " + J.s(n))])
				J.mc_forEach(L_GamePlayer.allNames(), _f6)
				J.fcall(fresh, [])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "bes"
				else: J.sk(L_UiIcons.ui, "tab", "bes")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bes"] = "Tunnel Rat"
				else: J.sk(L_UiIcons.ui, "bes", "Tunnel Rat")
				J.fcall(renderAll, ["unstudied bestiary"])
			var _f7 = func():
				J.fcall(richState, [])
				L_GameRuns.startRun(5.0)
				J.fcall(renderAll, ["gate battle"])
				var b = L_GameRuns.makeEnemy(5.0, 30.0, true)
				if b is Dictionary: b["charging"] = true
				else: J.sk(b, "charging", true)
				if b is Dictionary: b["shield"] = 50.0
				else: J.sk(b, "shield", 50.0)
				if b is Dictionary: b["stun"] = 1.0
				else: J.sk(b, "stun", 1.0)
				if b is Dictionary: b["curse"] = {"mul": 1.5, "t": 2.0}
				else: J.sk(b, "curse", {"mul": 1.5, "t": 2.0})
				J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), b)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "frenzy", 2.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "frenzyMul", 1.4)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence", 2.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {"spear": 2.0})
				J.fcall(renderAll, ["busy gate battle"])
				var _f8 = func(e = null):
					if e is Dictionary: e["hp"] = 0.0
					else: J.sk(e, "hp", 0.0)
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f8)
				L_GameRuns.checkDeaths()
				L_GameRuns.roomWon()
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
				J.fcall(renderAll, ["raise screen"])
				J.fcall(fix, [0.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 999.0)
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				var _f9 = func(c = null):
					return L_GameRuns.tryRaise((c.get("id") if c is Dictionary else J.g(c, "id")))
				J.mc_forEach(J.mc_slice(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), 0.0, 2.0), _f9)
				J.fcall(renderAll, ["raise screen after raising"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "defeat"
				else: J.sk(L_GameData.S, "mode", "defeat")
				J.fcall(renderAll, ["defeat screen"])
				L_GameRuns.returnTown()
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startTower(91.0)
				J.fcall(renderAll, ["tower battle"])
				J.fcall(ok, [J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["hell"]), "hell backdrop in the Tower"])
				L_GameRuns.flee()
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				J.fcall(renderAll, ["back in town"])
				J.fcall(ok, [(not J.t(J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["hell"])))])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "tower"
				else: J.sk(L_UiIcons.ui, "tab", "tower")
				J.fcall(renderAll, ["tower tab"])
				J.fcall(ok, [J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["hell"])])
			return J.fcall(J.get_global("steps"), [["every town tab renders without blank values", _f4], ["every bestiary entry opens without blank values", _f5], ["battle, raise and defeat screens render in gates and the Tower", _f7]])
		J.fcall(test, ["UI: every town tab renders without blank values; every bestiary entry opens without blank values; battle, raise and defeat screens render in gates and the Tower", _f3])
		var _f10 = func():
			var _f11 = func():
				var seen = J.new_obj("Set", [])
				var _f12 = func(h = null):
					for m in J.iter(J.mc_matchAll(h, J.re("data-a=\"([^\"]+)\"", "g"))):
						J.mc_add(seen, (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)))
						pass
				var grab = _f12
				J.fcall(richState, [])
				var _f13 = func(t_2 = null):
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = t_2
					else: J.sk(L_UiIcons.ui, "tab", t_2)
					J.fcall(grab, [J.fcall(renderAll, [t_2])])
				J.mc_forEach(TABS, _f13)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "market"
				else: J.sk(L_UiIcons.ui, "tab", "market")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "new"
				else: J.sk(L_UiIcons.ui, "confirm", "new")
				J.fcall(grab, [J.fcall(renderAll, [])])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["exp"] = L_GamePlayer.exportCode()
				else: J.sk(L_UiIcons.ui, "exp", L_GamePlayer.exportCode())
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
				else: J.sk(L_UiIcons.ui, "tab", "settings")
				J.fcall(grab, [J.fcall(renderAll, [])])
				L_GameRuns.startRun(5.0)
				J.fcall(grab, [J.fcall(renderAll, [])])
				var _f14 = func(e_1 = null):
					if e_1 is Dictionary: e_1["hp"] = 0.0
					else: J.sk(e_1, "hp", 0.0)
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f14)
				L_GameRuns.checkDeaths()
				L_GameRuns.roomWon()
				J.fcall(grab, [J.fcall(renderAll, [])])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "defeat"
				else: J.sk(L_GameData.S, "mode", "defeat")
				J.fcall(grab, [J.fcall(renderAll, [])])
				var _f15 = func(a = null):
					return (not J.t(J.gi(L_UiInput.ACTIONS, a)))
				var miss = J.mc_filter(J.concat_all([J.to_array(seen)]), _f15)
				J.fcall(eq, [J.mc_join(miss), "", "buttons without a handler"])
				J.fcall(ok, [J.gt((seen.get("size") if seen is Dictionary else J.g(seen, "size")), 25.0), (("found " + J.s((seen.get("size") if seen is Dictionary else J.g(seen, "size")))) + " kinds of buttons")])
			var _f16 = func():
				J.mcall(L_UiInput.ACTIONS, "settings", [])
				J.fcall(eq, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "settings"])
				J.mcall(L_UiInput.ACTIONS, "settings", [])
				J.fcall(eq, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates"])
				J.fcall(arena, [[J.fcall(foe, [])]])
				J.mcall(L_UiInput.ACTIONS, "settings", [])
				J.fcall(eq, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates"])
				J.fcall(ok, [J.mc_test(_RE0, J.fcall(renderAll, []))])
			var _f17 = func():
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 5.0
				else: J.sk(L_GameData.S, "day", 5.0)
				J.mcall(L_UiInput.ACTIONS, "newgame", [])
				J.fcall(eq, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 5.0])
				J.mcall(L_UiInput.ACTIONS, "newgame", [])
				J.fcall(eq, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0])
				var a_1 = J.fcall(give, ["0-wa"])
				J.mcall(L_UiInput.ACTIONS, "discard", [J.s((a_1.get("u") if a_1 is Dictionary else J.g(a_1, "u")))])
				J.fcall(eq, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 1.0])
				J.mcall(L_UiInput.ACTIONS, "discard", [J.s((a_1.get("u") if a_1 is Dictionary else J.g(a_1, "u")))])
				J.fcall(eq, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 0.0])
				var b_1 = J.fcall(give, ["1-wa"])
				J.mcall(L_UiInput.ACTIONS, "sellitem", [J.s((b_1.get("u") if b_1 is Dictionary else J.g(b_1, "u")))])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 0.0])
				J.mcall(L_UiInput.ACTIONS, "sellitem", [J.s((b_1.get("u") if b_1 is Dictionary else J.g(b_1, "u")))])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 20.0])
				var m_1 = J.fcall(mkMinion, [{}])
				J.mcall(L_UiInput.ACTIONS, "release", [J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))])
				J.fcall(eq, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 1.0])
				J.mcall(L_UiInput.ACTIONS, "release", [J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))])
				J.fcall(eq, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), 0.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills", {})
				J.fcall(setLvl, [5.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp", 1.0)
				J.mcall(L_UiInput.ACTIONS, "learn", ["spear"])
				J.fcall(eq, [L_GameData.sk("spear"), 1.0])
				J.mcall(L_UiInput.ACTIONS, "skreset", [])
				J.fcall(eq, [L_GameData.sk("spear"), 1.0])
				J.mcall(L_UiInput.ACTIONS, "skreset", [])
				J.fcall(eq, [L_GameData.sk("spear"), 0.0])
			return J.fcall(J.get_global("steps"), [["every button on every screen has a handler", _f11], ["settings open only in town", _f16], ["risky buttons ask twice", _f17]])
		J.fcall(test, ["UI: every button on every screen has a handler; settings open only in town; risky buttons ask twice", _f10])
		var _f18 = func():
			var _f19 = func():
				J.sk_acc(L_GameData.S, "gold", 77.0)
				J.mcall(L_UiInput.ACTIONS, "slotsave", ["2"])
				J.fcall(ok, [L_GamePlayer.slotRead(2.0)])
				J.fcall(eq, [J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c"), "ok"])
				J.sk_acc(L_GameData.S, "gold", 1.0)
				J.mcall(L_UiInput.ACTIONS, "slotsave", ["2"])
				J.fcall(eq, [J.g(J.g(L_GamePlayer.slotRead(2.0), "data"), "gold"), 77.0, "overwrite asks first"])
				J.mcall(L_UiInput.ACTIONS, "slotsave", ["2"])
				J.fcall(eq, [J.g(J.g(L_GamePlayer.slotRead(2.0), "data"), "gold"), 1.0])
				J.sk_acc(L_GameData.S, "gold", 50.0)
				J.mcall(L_UiInput.ACTIONS, "slotload", ["2"])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 50.0])
				J.mcall(L_UiInput.ACTIONS, "slotload", ["2"])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 1.0])
				J.mcall(L_UiInput.ACTIONS, "slotdel", ["2"])
				J.mcall(L_UiInput.ACTIONS, "slotdel", ["2"])
				J.fcall(eq, [L_GamePlayer.slotRead(2.0), null])
				J.sk_acc(L_GameData.S, "gold", 999.0)
				J.mcall(L_UiInput.ACTIONS, "mkcode", [])
				J.fcall(ok, [J.mc_startsWith((L_UiIcons.ui.get("exp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "exp")), L_GamePlayer.CODE_TAG)])
				J.sk_acc(L_GameData.S, "gold", 0.0)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["imp"] = (L_UiIcons.ui.get("exp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "exp"))
				else: J.sk(L_UiIcons.ui, "imp", (L_UiIcons.ui.get("exp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "exp")))
				J.mcall(L_UiInput.ACTIONS, "loadcode", [])
				J.mcall(L_UiInput.ACTIONS, "loadcode", [])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 999.0])
				J.fcall(eq, [J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c"), "ok"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["imp"] = "nonsense"
				else: J.sk(L_UiIcons.ui, "imp", "nonsense")
				J.mcall(L_UiInput.ACTIONS, "loadcode", [])
				J.mcall(L_UiInput.ACTIONS, "loadcode", [])
				J.fcall(eq, [J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c"), "bad"])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 999.0])
			var _f20 = func():
				J.sk_acc(L_GameData.S, "gold", 100000.0)
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 10.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 10.0})
				var m_2 = J.fcall(mkMinion, [{}])
				J.fcall(setLvl, [5.0])
				J.mcall(L_UiInput.ACTIONS, "buypot", ["hp"])
				J.fcall(ok, [J.mc_test(_RE1, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))])
				J.mcall(L_UiInput.ACTIONS, "buyitem", ["0"])
				J.fcall(ok, [J.mc_test(_RE2, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))])
				J.mcall(L_UiInput.ACTIONS, "selltro", ["Tunnel Rat"])
				J.fcall(ok, [J.mc_test(_RE3, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))])
				J.mcall(L_UiInput.ACTIONS, "selltroall", ["Tunnel Rat"])
				J.fcall(ok, [J.mc_test(_RE4, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))])
				J.mcall(L_UiInput.ACTIONS, "buysalt", [])
				J.fcall(ok, [J.mc_test(_RE5, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))])
				J.mcall(L_UiInput.ACTIONS, "buybag", [])
				J.fcall(ok, [J.mc_test(_RE6, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))])
				J.mcall(L_UiInput.ACTIONS, "empower", [J.s((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")))])
				J.fcall(ok, [J.mc_test(_RE7, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 10.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 10.0})
				J.mcall(L_UiInput.ACTIONS, "forge", ["0|armor"])
				J.fcall(ok, [J.mc_test(_RE8, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))])
				J.mcall(L_UiInput.ACTIONS, "brew", ["mp"])
				J.fcall(ok, [J.mc_test(_RE9, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
				else: J.sk(L_GameData.S, "trophies", {})
				J.mcall(L_UiInput.ACTIONS, "sellalltro", [])
				J.fcall(eq, [(L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), null])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "market"
				else: J.sk(L_UiIcons.ui, "tab", "market")
				J.fcall(renderAll, ["market after shopping"])
			var _f21 = func():
				J.mcall(L_UiInput.ACTIONS, "tip", ["stats"])
				J.fcall(ok, [J.g((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "stats")])
				J.mcall(L_UiInput.ACTIONS, "tipsoff", [])
				J.fcall(ok, [J.g((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "off")])
				J.mcall(L_UiInput.ACTIONS, "tipson", [])
				J.fcall(ok, [(not J.t(J.g((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "off")))])
				J.mcall(L_UiInput.ACTIONS, "tipsreset", [])
				J.fcall(eq, [J.length_(J.call_static("Object", "keys", [(L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips"))])), 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"got": {"g0": 1.0}, "sel": null}
				else: J.sk(L_GameData.S, "ti", {"got": {"g0": 1.0}, "sel": null})
				J.mcall(L_UiInput.ACTIONS, "wear", ["g0"])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), "g0"])
				J.mcall(L_UiInput.ACTIONS, "wear", ["g0"])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), null])
				var was = (L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on"))
				J.mcall(L_UiInput.ACTIONS, "sound", [])
				J.fcall(eq, [(L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on")), (not (was is Array or was is Dictionary or (was and was == was)))])
				J.fcall(eq, [J.call_static("localStorage", "getItem", ["lotd-sound"]), ("on" if J.t((L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on"))) else "off")])
				J.mcall(L_UiInput.ACTIONS, "sound", [])
				J.fcall(eq, [(L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on")), was])
			return J.fcall(J.get_global("steps"), [["save slot and save code buttons work end to end", _f19], ["market buttons report what happened", _f20], ["tips, titles and sound switches", _f21]])
		J.fcall(test, ["UI: save slot and save code buttons work end to end; market buttons report what happened; tips, titles and sound switches", _f18])
		var _f22 = func():
			var _f23 = func():
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "strength", 400.0)
				J.sk((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "constitution", 300.0)
				if P_ is Dictionary: P_["hp"] = L_GamePlayer.pMax()
				else: J.sk(P_, "hp", L_GamePlayer.pMax())
				J.fcall(fix, [0.5])
				J.mcall(L_UiInput.ACTIONS, "enter", ["0"])
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
				var n_1 = 0.0
				while true:
					var _t25 = J.n(n_1)
					n_1 = _t25 + 1.0
					if not (((_t25 < 200.0) and not (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise") and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared"))))):
						break
					if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
						J.mcall(L_UiInput.ACTIONS, "act", ["strike"])
						pass
					else:
						J.mcall(L_UiInput.ACTIONS, "descend", [])
						pass
					J.fcall(L_UiInput.render, [])
					pass
				J.fcall(ok, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")])
				J.fcall(fix, [0.0])
				if P_ is Dictionary: P_["mana"] = 999.0
				else: J.sk(P_, "mana", 999.0)
				var _f26 = func(c_1 = null):
					return J.mcall(L_UiInput.ACTIONS, "raise", [(c_1.get("id") if c_1 is Dictionary else J.g(c_1, "id"))])
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), _f26)
				J.fcall(ok, [(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) > 0.0)])
				J.mcall(L_UiInput.ACTIONS, "town", [])
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
				J.fcall(renderAll, ["after a full run"])
			var _f27 = func():
				if not (NODE is Array or NODE is Dictionary or (NODE and NODE == NODE)):
					return null
				var click = [null]
				var _f28 = func(a_2 = null, k = null, dis = null):
					var _f29 = func():
						return {"dataset": {"a": a_2, "k": k}, "disabled": (not not (dis is Array or dis is Dictionary or (dis and dis == dis)))}
					return J.mcall(J.g(J.g(J.builtin("window"), "__listeners"), "click"), J.key(0.0), [{"target": {"closest": _f29}}])
				click[0] = _f28
				J.fcall(click[0], ["tab", "market"])
				J.fcall(eq, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "market"])
				J.fcall(ok, [J.mc_test(_RE10, (L_UiIcons.app.get("innerHTML") if L_UiIcons.app is Dictionary else J.g(L_UiIcons.app, "innerHTML")))])
				J.fcall(click[0], ["tab", "gear", true])
				J.fcall(eq, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "market", "disabled buttons do nothing"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = "new"
				else: J.sk(L_UiIcons.ui, "confirm", "new")
				J.fcall(click[0], ["tab", "gates"])
				J.fcall(eq, [(L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), null, "another click cancels a pending confirm"])
				J.fcall(arena, [[J.fcall(foe, [{"hp": 1000000.0}])]])
				J.fcall(fix, [0.5])
				var _f30 = func():
					pass
				J.mcall(J.g(J.g(J.builtin("window"), "__listeners"), "keydown"), J.key(0.0), [{"key": "1", "preventDefault": _f30}])
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 2.0])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "spear", 1.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 99.0)
				var _f31 = func():
					pass
				J.mcall(J.g(J.g(J.builtin("window"), "__listeners"), "keydown"), J.key(0.0), [{"key": "4", "preventDefault": _f31}])
				J.fcall(ok, [J.gt(L_GameSkillsMarket.skCd("spear"), 0.0), "key 4 = first skill"])
			return J.fcall(J.get_global("steps"), [["a whole run can be played through the buttons alone", _f23], ["clicks and number keys reach the game", _f27]])
		J.fcall(test, ["UI: a whole run can be played through the buttons alone; clicks and number keys reach the game", _f22])
	J.fcall(_f1, [])
	var _f32 = func():
		var _d33 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d33.get("test") if _d33 is Dictionary else J.g(_d33, "test"))
		var _ok_1 = (_d33.get("ok") if _d33 is Dictionary else J.g(_d33, "ok"))
		var eq_1 = (_d33.get("eq") if _d33 is Dictionary else J.g(_d33, "eq"))
		var _near_1 = (_d33.get("near") if _d33 is Dictionary else J.g(_d33, "near"))
		var _finite_1 = (_d33.get("finite") if _d33 is Dictionary else J.g(_d33, "finite"))
		var _fmt_1 = (_d33.get("fmt") if _d33 is Dictionary else J.g(_d33, "fmt"))
		var _BAD_TEXT_1 = (_d33.get("BAD_TEXT") if _d33 is Dictionary else J.g(_d33, "BAD_TEXT"))
		var _cleanHTML_1 = (_d33.get("cleanHTML") if _d33 is Dictionary else J.g(_d33, "cleanHTML"))
		var _mulberry32_1 = (_d33.get("mulberry32") if _d33 is Dictionary else J.g(_d33, "mulberry32"))
		var _seed__1 = (_d33.get("seed") if _d33 is Dictionary else J.g(_d33, "seed"))
		var _fix_1 = (_d33.get("fix") if _d33 is Dictionary else J.g(_d33, "fix"))
		var _seq_1 = (_d33.get("seq") if _d33 is Dictionary else J.g(_d33, "seq"))
		var _H_1 = (_d33.get("H") if _d33 is Dictionary else J.g(_d33, "H"))
		var _fresh_1 = (_d33.get("fresh") if _d33 is Dictionary else J.g(_d33, "fresh"))
		var _setLvl_1 = (_d33.get("setLvl") if _d33 is Dictionary else J.g(_d33, "setLvl"))
		var _foe_1 = (_d33.get("foe") if _d33 is Dictionary else J.g(_d33, "foe"))
		var _arena_1 = (_d33.get("arena") if _d33 is Dictionary else J.g(_d33, "arena"))
		var _mkMinion_1 = (_d33.get("mkMinion") if _d33 is Dictionary else J.g(_d33, "mkMinion"))
		var _corpse_1 = (_d33.get("corpse") if _d33 is Dictionary else J.g(_d33, "corpse"))
		var _raiseScene_1 = (_d33.get("raiseScene") if _d33 is Dictionary else J.g(_d33, "raiseScene"))
		var _wear_1 = (_d33.get("wear") if _d33 is Dictionary else J.g(_d33, "wear"))
		var _give_1 = (_d33.get("give") if _d33 is Dictionary else J.g(_d33, "give"))
		var _canon_1 = (_d33.get("canon") if _d33 is Dictionary else J.g(_d33, "canon"))
		var _firstDiff_1 = (_d33.get("firstDiff") if _d33 is Dictionary else J.g(_d33, "firstDiff"))
		var _renderAll_1 = (_d33.get("renderAll") if _d33 is Dictionary else J.g(_d33, "renderAll"))
		var _TABS_1 = (_d33.get("TABS") if _d33 is Dictionary else J.g(_d33, "TABS"))
		var _richState_1 = (_d33.get("richState") if _d33 is Dictionary else J.g(_d33, "richState"))
		var _invariants_1 = (_d33.get("invariants") if _d33 is Dictionary else J.g(_d33, "invariants"))
		var NODE_1 = (_d33.get("NODE") if _d33 is Dictionary else J.g(_d33, "NODE"))
		var _bossFight_1 = (_d33.get("bossFight") if _d33 is Dictionary else J.g(_d33, "bossFight"))
		var _earn_1 = (_d33.get("earn") if _d33 is Dictionary else J.g(_d33, "earn"))
		var _eventScene_1 = (_d33.get("eventScene") if _d33 is Dictionary else J.g(_d33, "eventScene"))
		var _cursedRun_1 = (_d33.get("cursedRun") if _d33 is Dictionary else J.g(_d33, "cursedRun"))
		var _wonRoom_1 = (_d33.get("wonRoom") if _d33 is Dictionary else J.g(_d33, "wonRoom"))
		var _master_1 = (_d33.get("master") if _d33 is Dictionary else J.g(_d33, "master"))
		var _board_1 = (_d33.get("board") if _d33 is Dictionary else J.g(_d33, "board"))
		var _cdx_1 = (_d33.get("cdx") if _d33 is Dictionary else J.g(_d33, "cdx"))
		var _f34 = func():
			if not (NODE_1 is Array or NODE_1 is Dictionary or (NODE_1 and NODE_1 == NODE_1)):
				return null
			var was_1 = (L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on"))
			if L_Scenes.SFX is Dictionary: L_Scenes.SFX["on"] = true
			else: J.sk(L_Scenes.SFX, "on", true)
			var _xs35 = J.exc_save()
			var _f36 = func(k_1 = null):
				return J.fcall(L_Scenes.sfx, [k_1])
			J.mc_forEach(["strike", "skill", "hurt", "heal", "kill", "raise", "fail", "coin", "level", "warn", "boss", "death", "nope"], _f36)
			pass
			if L_Scenes.SFX is Dictionary: L_Scenes.SFX["on"] = was_1
			else: J.sk(L_Scenes.SFX, "on", was_1)
			J.exc_restore(_xs35)
			var made = [null]
			made[0] = 0.0
			var _f37 = func():
				made[0] = J.n(made[0]) + 1.0
				J.throw_(J.new_obj("Error", ["no audio"]))
				return null
			J.sk(J.builtin("window"), "AudioContext", _f37)
			if L_Scenes.SFX is Dictionary: L_Scenes.SFX["on"] = false
			else: J.sk(L_Scenes.SFX, "on", false)
			J.fcall(L_Scenes.sfx, ["coin"])
			J.fcall(eq_1, [made[0], 0.0])
			if L_Scenes.SFX is Dictionary: L_Scenes.SFX["on"] = true
			else: J.sk(L_Scenes.SFX, "on", true)
			if L_Scenes.SFX is Dictionary: L_Scenes.SFX["last"] = {}
			else: J.sk(L_Scenes.SFX, "last", {})
			J.fcall(L_Scenes.sfx, ["coin"])
			J.fcall(eq_1, [made[0], 1.0])
			if L_Scenes.SFX is Dictionary: L_Scenes.SFX["on"] = was_1
			else: J.sk(L_Scenes.SFX, "on", was_1)
			J.del(J.builtin("window"), "AudioContext")
			if L_Scenes.SFX is Dictionary: L_Scenes.SFX["ctx"] = null
			else: J.sk(L_Scenes.SFX, "ctx", null)
		J.fcall(test_1, ["Sound: effects never throw, even without Web Audio, and stay quiet when off", _f34])
	J.fcall(_f32, [])
	var _f38 = func():
		var _d39 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d39.get("test") if _d39 is Dictionary else J.g(_d39, "test"))
		var ok_2 = (_d39.get("ok") if _d39 is Dictionary else J.g(_d39, "ok"))
		var eq_2 = (_d39.get("eq") if _d39 is Dictionary else J.g(_d39, "eq"))
		var _near_2 = (_d39.get("near") if _d39 is Dictionary else J.g(_d39, "near"))
		var _finite_2 = (_d39.get("finite") if _d39 is Dictionary else J.g(_d39, "finite"))
		var _fmt_2 = (_d39.get("fmt") if _d39 is Dictionary else J.g(_d39, "fmt"))
		var _BAD_TEXT_2 = (_d39.get("BAD_TEXT") if _d39 is Dictionary else J.g(_d39, "BAD_TEXT"))
		var _cleanHTML_2 = (_d39.get("cleanHTML") if _d39 is Dictionary else J.g(_d39, "cleanHTML"))
		var _mulberry32_2 = (_d39.get("mulberry32") if _d39 is Dictionary else J.g(_d39, "mulberry32"))
		var _seed__2 = (_d39.get("seed") if _d39 is Dictionary else J.g(_d39, "seed"))
		var _fix_2 = (_d39.get("fix") if _d39 is Dictionary else J.g(_d39, "fix"))
		var _seq_2 = (_d39.get("seq") if _d39 is Dictionary else J.g(_d39, "seq"))
		var _H_2 = (_d39.get("H") if _d39 is Dictionary else J.g(_d39, "H"))
		var _fresh_2 = (_d39.get("fresh") if _d39 is Dictionary else J.g(_d39, "fresh"))
		var _setLvl_2 = (_d39.get("setLvl") if _d39 is Dictionary else J.g(_d39, "setLvl"))
		var foe_2 = (_d39.get("foe") if _d39 is Dictionary else J.g(_d39, "foe"))
		var arena_2 = (_d39.get("arena") if _d39 is Dictionary else J.g(_d39, "arena"))
		var mkMinion_2 = (_d39.get("mkMinion") if _d39 is Dictionary else J.g(_d39, "mkMinion"))
		var _corpse_2 = (_d39.get("corpse") if _d39 is Dictionary else J.g(_d39, "corpse"))
		var _raiseScene_2 = (_d39.get("raiseScene") if _d39 is Dictionary else J.g(_d39, "raiseScene"))
		var _wear_2 = (_d39.get("wear") if _d39 is Dictionary else J.g(_d39, "wear"))
		var _give_2 = (_d39.get("give") if _d39 is Dictionary else J.g(_d39, "give"))
		var _canon_2 = (_d39.get("canon") if _d39 is Dictionary else J.g(_d39, "canon"))
		var _firstDiff_2 = (_d39.get("firstDiff") if _d39 is Dictionary else J.g(_d39, "firstDiff"))
		var renderAll_2 = (_d39.get("renderAll") if _d39 is Dictionary else J.g(_d39, "renderAll"))
		var _TABS_2 = (_d39.get("TABS") if _d39 is Dictionary else J.g(_d39, "TABS"))
		var _richState_2 = (_d39.get("richState") if _d39 is Dictionary else J.g(_d39, "richState"))
		var _invariants_2 = (_d39.get("invariants") if _d39 is Dictionary else J.g(_d39, "invariants"))
		var _NODE_2 = (_d39.get("NODE") if _d39 is Dictionary else J.g(_d39, "NODE"))
		var _bossFight_2 = (_d39.get("bossFight") if _d39 is Dictionary else J.g(_d39, "bossFight"))
		var _earn_2 = (_d39.get("earn") if _d39 is Dictionary else J.g(_d39, "earn"))
		var _eventScene_2 = (_d39.get("eventScene") if _d39 is Dictionary else J.g(_d39, "eventScene"))
		var _cursedRun_2 = (_d39.get("cursedRun") if _d39 is Dictionary else J.g(_d39, "cursedRun"))
		var _wonRoom_2 = (_d39.get("wonRoom") if _d39 is Dictionary else J.g(_d39, "wonRoom"))
		var _master_2 = (_d39.get("master") if _d39 is Dictionary else J.g(_d39, "master"))
		var _board_2 = (_d39.get("board") if _d39 is Dictionary else J.g(_d39, "board"))
		var _cdx_2 = (_d39.get("cdx") if _d39 is Dictionary else J.g(_d39, "cdx"))
		var _f40 = func():
			var _f41 = func():
				for r in J.iter(J.call_static("Object", "keys", [L_GameData.ROLES])):
					var h_1 = L_UiIcons.ico("Tunnel Rat", 0.0, {"role": r})
					J.fcall(ok_2, [J.mc_includes(h_1, ("rb rb-" + J.s(r))), (J.s(r) + " badge")])
					pass
				J.fcall(ok_2, [(not J.mc_includes(L_UiIcons.ico("Necromancer", 0.0, {"role": "striker"}), "class=\"rb")), "no badge on you"])
				J.fcall(ok_2, [(not J.mc_includes(L_UiIcons.ico("Tunnel Rat", 0.0, {}), "class=\"rb")), "no role, no badge"])
				var g = L_UiPanels.iico(J.gi(L_GameData.ITEM, "3-wa"))
				var _t42 = J.mc_test(_RE11, g)
				J.fcall(ok_2, [(J.mc_test(_RE12, g) if (_t42 is Array or _t42 is Dictionary or (_t42 and _t42 == _t42)) else _t42)])
				var _f43 = func(d = null):
					return (d.get("uq") if d is Dictionary else J.g(d, "uq"))
				var u = J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f43)
				J.fcall(ok_2, [(not J.mc_includes(L_UiPanels.iico(u), "rb gl"))])
				var _f44 = func(d_1 = null):
					return (d_1.get("tower") if d_1 is Dictionary else J.g(d_1, "tower"))
				var tw = J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f44)
				J.fcall(ok_2, [((not (tw is Array or tw is Dictionary or (tw and tw == tw))) if J.t((not (tw is Array or tw is Dictionary or (tw and tw == tw)))) else (not J.mc_includes(L_UiPanels.iico(tw), "rb gl")))])
				J.fcall(arena_2, [[J.fcall(foe_2, [{"role": "mender"}])]])
				J.fcall(mkMinion_2, [{"role": "reaper"}])
				var h_2 = J.fcall(renderAll_2, ["badges"])
				var _t45 = J.mc_includes(h_2, "rb rb-mender")
				J.fcall(ok_2, [(J.mc_includes(h_2, "rb rb-reaper") if (_t45 is Array or _t45 is Dictionary or (_t45 and _t45 == _t45)) else _t45)])
			var _f46 = func():
				var _f47 = func(k_2 = null):
					return ("i_" + J.s(k_2))
				var generic = J.mc_map(L_GameData.KINDS, _f47)
				var seen_1 = {}
				var _f48 = func(k_3 = null):
					return J.fcall(ok_2, [((J.length_(J.gi(L_UiIcons.IC, k_3)) > 100.0) if J.t(J.gi(L_UiIcons.IC, k_3)) else J.gi(L_UiIcons.IC, k_3)), ("fallback " + J.s(k_3))])
				J.mc_forEach(generic, _f48)
				var _f49 = func(d_2 = null):
					var g_1 = L_UiIcons.iglyph(d_2)
					J.fcall(ok_2, [((J.length_(J.gi(L_UiIcons.IC, g_1)) > 150.0) if J.t(J.gi(L_UiIcons.IC, g_1)) else J.gi(L_UiIcons.IC, g_1)), (J.s((d_2.get("name") if d_2 is Dictionary else J.g(d_2, "name"))) + " painted")])
					J.fcall(ok_2, [(not J.mc_includes(generic, g_1)), (J.s((d_2.get("name") if d_2 is Dictionary else J.g(d_2, "name"))) + " has its own shape")])
					J.fcall(ok_2, [(not J.t(J.gi(seen_1, g_1))), ((((J.s((d_2.get("name") if d_2 is Dictionary else J.g(d_2, "name"))) + " shares ") + J.s(g_1)) + " with ") + J.s(J.gi(seen_1, g_1)))])
					J.si(seen_1, g_1, (d_2.get("name") if d_2 is Dictionary else J.g(d_2, "name")))
					J.fcall(ok_2, [J.mc_includes(L_UiPanels.iico(d_2), J.gi(L_UiIcons.IC, g_1)), (J.s((d_2.get("name") if d_2 is Dictionary else J.g(d_2, "name"))) + " drawn")])
				J.mc_forEach(J.call_static("Object", "values", [L_GameData.ITEM]), _f49)
				J.fcall(eq_2, [L_UiIcons.iglyph({"id": "u1", "kind": "u", "glyph": "i_wa"}), "i_wa", "an old shared glyph still draws"])
				J.fcall(eq_2, [L_UiIcons.iglyph({"id": "zz", "kind": "wa"}), "i_wa", "unknown pieces fall back to their kind"])
				var _t50 = J.mc_includes(L_UiPanels.iico(J.gi(L_GameData.ITEM, "0-ab")), "mt-fur")
				J.fcall(ok_2, [(J.mc_includes(L_UiPanels.iico(J.gi(L_GameData.ITEM, "1-wa")), "mt-metal") if (_t50 is Array or _t50 is Dictionary or (_t50 and _t50 == _t50)) else _t50), "gear has its own material"])
				var _t51 = J.mc_includes(L_UiPanels.iico(J.gi(L_GameData.ITEM, "u0")), "class=\"glint\"")
				J.fcall(ok_2, [((not J.mc_includes(L_UiPanels.iico(J.gi(L_GameData.ITEM, "0-wa")), "class=\"glint\"")) if (_t51 is Array or _t51 is Dictionary or (_t51 and _t51 == _t51)) else _t51), "only Legendary and Unique gear glints"])
			return J.fcall(J.get_global("steps"), [["creatures show a role badge (bosses too), you do not; set gear shows its gate letter, uniques do not", _f41], ["every set piece and unique has its own painted shape; the old shared glyphs stay as fallbacks", _f46]])
		J.fcall(test_2, ["Icons: creatures show a role badge (bosses too), you do not; set gear shows its gate letter, uniques do not (and 1 more)", _f40])
		var _f52 = func():
			var names = L_GamePlayer.allNames()
			var _f53 = func(n_2 = null):
				return J.fcall(ok_2, [((J.length_(J.gi(L_UiIcons.IC, n_2)) > 200.0) if J.t(J.gi(L_UiIcons.IC, n_2)) else J.gi(L_UiIcons.IC, n_2)), n_2])
			J.mc_forEach(names, _f53)
			var seen_2 = {}
			var _f54 = func(n_3 = null):
				J.fcall(ok_2, [(not J.t(J.gi(seen_2, J.gi(L_UiIcons.IC, n_3)))), ((J.s(n_3) + " looks exactly like ") + J.s(J.gi(seen_2, J.gi(L_UiIcons.IC, n_3))))])
				J.si(seen_2, J.gi(L_UiIcons.IC, n_3), n_3)
			J.mc_forEach(names, _f54)
		J.fcall(test_2, ["Icons: every redrawn enemy still has a picture and no two gate or Tower icons are identical", _f52])
	J.fcall(_f38, [])
	var _f55 = func():
		var _d56 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d56.get("test") if _d56 is Dictionary else J.g(_d56, "test"))
		var ok_3 = (_d56.get("ok") if _d56 is Dictionary else J.g(_d56, "ok"))
		var eq_3 = (_d56.get("eq") if _d56 is Dictionary else J.g(_d56, "eq"))
		var _near_3 = (_d56.get("near") if _d56 is Dictionary else J.g(_d56, "near"))
		var _finite_3 = (_d56.get("finite") if _d56 is Dictionary else J.g(_d56, "finite"))
		var _fmt_3 = (_d56.get("fmt") if _d56 is Dictionary else J.g(_d56, "fmt"))
		var _BAD_TEXT_3 = (_d56.get("BAD_TEXT") if _d56 is Dictionary else J.g(_d56, "BAD_TEXT"))
		var _cleanHTML_3 = (_d56.get("cleanHTML") if _d56 is Dictionary else J.g(_d56, "cleanHTML"))
		var _mulberry32_3 = (_d56.get("mulberry32") if _d56 is Dictionary else J.g(_d56, "mulberry32"))
		var _seed__3 = (_d56.get("seed") if _d56 is Dictionary else J.g(_d56, "seed"))
		var _fix_3 = (_d56.get("fix") if _d56 is Dictionary else J.g(_d56, "fix"))
		var _seq_3 = (_d56.get("seq") if _d56 is Dictionary else J.g(_d56, "seq"))
		var _H_3 = (_d56.get("H") if _d56 is Dictionary else J.g(_d56, "H"))
		var fresh_3 = (_d56.get("fresh") if _d56 is Dictionary else J.g(_d56, "fresh"))
		var setLvl_3 = (_d56.get("setLvl") if _d56 is Dictionary else J.g(_d56, "setLvl"))
		var foe_3 = (_d56.get("foe") if _d56 is Dictionary else J.g(_d56, "foe"))
		var arena_3 = (_d56.get("arena") if _d56 is Dictionary else J.g(_d56, "arena"))
		var mkMinion_3 = (_d56.get("mkMinion") if _d56 is Dictionary else J.g(_d56, "mkMinion"))
		var _corpse_3 = (_d56.get("corpse") if _d56 is Dictionary else J.g(_d56, "corpse"))
		var _raiseScene_3 = (_d56.get("raiseScene") if _d56 is Dictionary else J.g(_d56, "raiseScene"))
		var _wear_3 = (_d56.get("wear") if _d56 is Dictionary else J.g(_d56, "wear"))
		var give_3 = (_d56.get("give") if _d56 is Dictionary else J.g(_d56, "give"))
		var _canon_3 = (_d56.get("canon") if _d56 is Dictionary else J.g(_d56, "canon"))
		var _firstDiff_3 = (_d56.get("firstDiff") if _d56 is Dictionary else J.g(_d56, "firstDiff"))
		var renderAll_3 = (_d56.get("renderAll") if _d56 is Dictionary else J.g(_d56, "renderAll"))
		var _TABS_3 = (_d56.get("TABS") if _d56 is Dictionary else J.g(_d56, "TABS"))
		var _richState_3 = (_d56.get("richState") if _d56 is Dictionary else J.g(_d56, "richState"))
		var _invariants_3 = (_d56.get("invariants") if _d56 is Dictionary else J.g(_d56, "invariants"))
		var _NODE_3 = (_d56.get("NODE") if _d56 is Dictionary else J.g(_d56, "NODE"))
		var _bossFight_3 = (_d56.get("bossFight") if _d56 is Dictionary else J.g(_d56, "bossFight"))
		var _earn_3 = (_d56.get("earn") if _d56 is Dictionary else J.g(_d56, "earn"))
		var _eventScene_3 = (_d56.get("eventScene") if _d56 is Dictionary else J.g(_d56, "eventScene"))
		var _cursedRun_3 = (_d56.get("cursedRun") if _d56 is Dictionary else J.g(_d56, "cursedRun"))
		var _wonRoom_3 = (_d56.get("wonRoom") if _d56 is Dictionary else J.g(_d56, "wonRoom"))
		var _master_3 = (_d56.get("master") if _d56 is Dictionary else J.g(_d56, "master"))
		var _board_3 = (_d56.get("board") if _d56 is Dictionary else J.g(_d56, "board"))
		var _cdx_3 = (_d56.get("cdx") if _d56 is Dictionary else J.g(_d56, "cdx"))
		var _f57 = func():
			var _f58 = func():
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				var h_3 = [null]
				h_3[0] = J.fcall(renderAll_3, ["tabs"])
				var _t59 = (not J.mc_test(_RE13, h_3[0]))
				J.fcall(ok_3, [((not J.mc_test(_RE14, h_3[0])) if (_t59 is Array or _t59 is Dictionary or (_t59 and _t59 == _t59)) else _t59), "old tabs folded in"])
				J.mcall(L_UiInput.ACTIONS, "tab", ["ledger"])
				J.fcall(eq_3, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "codex", "opens on the Codex"])
				h_3[0] = J.fcall(renderAll_3, ["ledger"])
				J.fcall(ok_3, [J.mc_test(_RE15, h_3[0])])
				var _f60 = func(x = null):
					return J.fcall(ok_3, [J.mc_test(J.new_obj("RegExp", [(("data-a=\"tab\" data-k=\"" + J.s((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)))) + "\"")]), h_3[0]), (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))])
				J.mc_forEach(L_UiScreens.homeSubs(L_UiScreens.HOMES[4]), _f60)
				J.mcall(L_UiInput.ACTIONS, "tab", ["hist"])
				J.fcall(renderAll_3, ["hist"])
				J.mcall(L_UiInput.ACTIONS, "tab", ["gates"])
				J.mcall(L_UiInput.ACTIONS, "tab", ["ledger"])
				J.fcall(eq_3, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "hist", "back to the last page"])
			var _f61 = func():
				J.sk_acc(L_GameData.S, "gold", 10000.0)
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 8.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 8.0})
				J.fcall(mkMinion_3, [{}])
				J.fcall(give_3, ["0-wa"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "market"
				else: J.sk(L_UiIcons.ui, "tab", "market")
				var _f62 = func(k_4 = null):
					J.mcall(L_UiInput.ACTIONS, "mk", [k_4])
					return J.fcall(renderAll_3, [("market " + J.s(k_4))])
				var page = _f62
				var h_4 = J.fcall(page, ["buy"])
				var _t63 = J.mc_test(_RE16, h_4)
				var _t64 = (J.mc_test(_RE17, h_4) if (_t63 is Array or _t63 is Dictionary or (_t63 and _t63 == _t63)) else _t63)
				var _t65 = ((not J.mc_test(_RE18, h_4)) if (_t64 is Array or _t64 is Dictionary or (_t64 and _t64 == _t64)) else _t64)
				J.fcall(ok_3, [((not J.mc_test(_RE19, h_4)) if (_t65 is Array or _t65 is Dictionary or (_t65 and _t65 == _t65)) else _t65)])
				h_4 = J.fcall(page, ["forge"])
				var _t66 = J.mc_test(_RE18, h_4)
				var _t67 = (J.mc_test(_RE20, h_4) if (_t66 is Array or _t66 is Dictionary or (_t66 and _t66 == _t66)) else _t66)
				J.fcall(ok_3, [((not J.mc_test(_RE16, h_4)) if (_t67 is Array or _t67 is Dictionary or (_t67 and _t67 == _t67)) else _t67)])
				h_4 = J.fcall(page, ["altar"])
				var _t68 = J.mc_test(_RE21, h_4)
				J.fcall(ok_3, [(J.mc_test(_RE22, h_4) if (_t68 is Array or _t68 is Dictionary or (_t68 and _t68 == _t68)) else _t68)])
				h_4 = J.fcall(page, ["sell"])
				var _t69 = J.mc_test(_RE23, h_4)
				J.fcall(ok_3, [(J.mc_test(_RE19, h_4) if (_t69 is Array or _t69 is Dictionary or (_t69 and _t69 == _t69)) else _t69)])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mk"] = "bogus"
				else: J.sk(L_UiIcons.ui, "mk", "bogus")
				J.fcall(ok_3, [J.mc_test(_RE16, J.fcall(renderAll_3, ["fallback"]))])
			var _f70 = func():
				var keep = J.call_static("JSON", "stringify", [(L_Scenes.VIEW.get("fold") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fold"))])
				var _xs71 = J.exc_save()
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fold"] = {}
				else: J.sk(L_Scenes.VIEW, "fold", {})
				pass
				if J.exc == null:
					var h_5 = J.fcall(renderAll_3, ["open"])
					pass
					if J.exc == null:
						J.fcall(ok_3, [(not J.mc_test(_RE24, h_5))])
						pass
						if J.exc == null:
							J.mcall(L_UiInput.ACTIONS, "fold", ["quest"])
							pass
							if J.exc == null:
								h_5 = J.fcall(renderAll_3, ["folded"])
								pass
								if J.exc == null:
									var _t72 = J.mc_test(_RE25, h_5)
									J.fcall(ok_3, [(J.mc_test(_RE26, h_5) if (_t72 is Array or _t72 is Dictionary or (_t72 and _t72 == _t72)) else _t72)])
									pass
									if J.exc == null:
										J.fcall(eq_3, [J.g(J.g(J.call_static("JSON", "parse", [J.call_static("localStorage", "getItem", ["lotd-view"])]), "fold"), "quest"), true])
										pass
										if J.exc == null:
											J.mcall(L_UiInput.ACTIONS, "fold", ["quest"])
											pass
											if J.exc == null:
												J.fcall(ok_3, [(not J.t(J.g((L_Scenes.VIEW.get("fold") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fold")), "quest")))])
												pass
												if J.exc == null:
													J.mcall(L_UiInput.ACTIONS, "fold", ["nope"])
													pass
													if J.exc == null:
														J.fcall(eq_3, [J.g((L_Scenes.VIEW.get("fold") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fold")), "nope"), null])
														pass
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fold"] = J.call_static("JSON", "parse", [keep])
				else: J.sk(L_Scenes.VIEW, "fold", J.call_static("JSON", "parse", [keep]))
				L_UiView.saveView()
				J.exc_restore(_xs71)
			return J.fcall(J.get_global("steps"), [["the Ledger tab holds the Codex, Bestiary, History and How to play, and remembers the last page", _f58], ["the Market is split into Buy, Forge, Altar and bag, and Sell", _f61], ["side panel windows fold to one line with a summary, remembered per browser", _f70]])
		J.fcall(test_3, ["Screens: the Ledger tab holds the Codex, Bestiary, History and How to play, and remembers the last page (and 2 more)", _f57])
		var _f73 = func():
			var _f74 = func():
				J.fcall(arena_3, [[J.fcall(foe_3, [])]])
				var h_6 = J.fcall(renderAll_3, ["mini"])
				var _t75 = J.mc_test(_RE27, h_6)
				J.fcall(ok_3, [(J.mc_test(J.new_obj("RegExp", [((("HP " + J.s(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"))) + "/") + J.s(L_GamePlayer.pMax()))]), h_6) if (_t75 is Array or _t75 is Dictionary or (_t75 and _t75 == _t75)) else _t75)])
			var _f76 = func():
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				var a_3 = J.fcall(mkMinion_3, [{"lvl": 5.0}])
				var b_2 = J.fcall(mkMinion_3, [{"lvl": 6.0}])
				var c_2 = J.fcall(mkMinion_3, [{"lvl": 7.0}])
				if b_2 is Dictionary: b_2["hp"] = J.m_floor((J.n((b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp"))) * 0.2))
				else: J.sk(b_2, "hp", J.m_floor((J.n((b_2.get("maxHp") if b_2 is Dictionary else J.g(b_2, "maxHp"))) * 0.2)))
				var h_7 = L_UiArmy.armyHTML()
				J.fcall(eq_3, [(L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army")), "grid", "portraits by default"])
				var _t77 = J.mc_test(_RE28, h_7)
				var _t78 = ((not J.mc_test(_RE29, h_7)) if (_t77 is Array or _t77 is Dictionary or (_t77 and _t77 == _t77)) else _t77)
				J.fcall(ok_3, [((not J.mc_test(_RE30, h_7)) if (_t78 is Array or _t78 is Dictionary or (_t78 and _t78 == _t78)) else _t78), "cards outside the Army tab"])
				J.fcall(ok_3, [J.mc_test(_RE31, h_7)])
				J.mcall(L_UiInput.ACTIONS, "view", ["army|compact"])
				J.fcall(eq_3, [(L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army")), "compact"])
				J.fcall(eq_3, [J.g(J.call_static("JSON", "parse", [J.call_static("localStorage", "getItem", ["lotd-view"])]), "army"), "compact", "saved"])
				h_7 = L_UiArmy.armyHTML()
				var _t79 = J.mc_match(h_7, J.re("class=\"mrow\"", "g"))
				J.fcall(eq_3, [J.length_((_t79 if (_t79 is Array or _t79 is Dictionary or (_t79 and _t79 == _t79)) else [])), 3.0, "one row each"])
				J.fcall(ok_3, [(not J.mc_test(_RE28, h_7))])
				var _t80 = J.mc_match(h_7, J.re("data-a=\"release\"", "g"))
				J.fcall(eq_3, [J.length_((_t80 if (_t80 is Array or _t80 is Dictionary or (_t80 and _t80 == _t80)) else [])), 3.0])
				var _t81 = J.mc_match(h_7, J.re("data-a=\"mdet\"", "g"))
				J.fcall(eq_3, [J.length_((_t81 if (_t81 is Array or _t81 is Dictionary or (_t81 and _t81 == _t81)) else [])), 3.0])
				var _t82 = J.mc_match(h_7, J.re("data-a=\"renameo\"", "g"))
				J.fcall(eq_3, [J.length_((_t82 if (_t82 is Array or _t82 is Dictionary or (_t82 and _t82 == _t82)) else [])), 3.0])
				J.fcall(ok_3, [J.mc_test(_RE32, h_7), "low HP marked"])
				var _t83 = J.mc_includes(h_7, (("Lv " + J.s((c_2.get("lvl") if c_2 is Dictionary else J.g(c_2, "lvl")))) + " &middot; "))
				J.fcall(ok_3, [(J.mc_includes(h_7, ("aria-label=\"ATK\"><svg viewBox=\"0 0 10 10\" aria-hidden=\"true\"><use href=\"#sgp-atk\"/></svg></span>" + J.s((c_2.get("atk") if c_2 is Dictionary else J.g(c_2, "atk"))))) if (_t83 is Array or _t83 is Dictionary or (_t83 and _t83 == _t83)) else _t83), "level and attack: the attack glyph, labelled ATK, then the number"])
				J.fcall(ok_3, [(not J.mc_test(_RE33, h_7)), "no bulk action"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = (a_3.get("uid") if a_3 is Dictionary else J.g(a_3, "uid"))
				else: J.sk(L_UiIcons.ui, "confirm", (a_3.get("uid") if a_3 is Dictionary else J.g(a_3, "uid")))
				J.fcall(ok_3, [J.mc_test(_RE34, L_UiArmy.armyHTML()), "release keeps its two presses"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
				else: J.sk(L_UiIcons.ui, "confirm", null)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mdet"] = (b_2.get("uid") if b_2 is Dictionary else J.g(b_2, "uid"))
				else: J.sk(L_UiIcons.ui, "mdet", (b_2.get("uid") if b_2 is Dictionary else J.g(b_2, "uid")))
				h_7 = L_UiArmy.armyHTML()
				var _t84 = J.mc_match(h_7, J.re("class=\"minion\"", "g"))
				J.fcall(eq_3, [J.length_((_t84 if (_t84 is Array or _t84 is Dictionary or (_t84 and _t84 == _t84)) else [])), 1.0, "Details expands that row"])
				var _t85 = J.mc_match(h_7, J.re("class=\"mrow\"", "g"))
				J.fcall(eq_3, [J.length_((_t85 if (_t85 is Array or _t85 is Dictionary or (_t85 and _t85 == _t85)) else [])), 2.0])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mdet"] = null
				else: J.sk(L_UiIcons.ui, "mdet", null)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rename"] = (c_2.get("uid") if c_2 is Dictionary else J.g(c_2, "uid"))
				else: J.sk(L_UiIcons.ui, "rename", (c_2.get("uid") if c_2 is Dictionary else J.g(c_2, "uid")))
				J.fcall(ok_3, [J.mc_test(_RE35, L_UiArmy.armyHTML()), "Rename expands that row"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rename"] = null
				else: J.sk(L_UiIcons.ui, "rename", null)
				J.mcall(L_UiInput.ACTIONS, "view", ["army|nonsense"])
				J.fcall(eq_3, [(L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army")), "compact"])
				J.mcall(L_UiInput.ACTIONS, "view", ["army|cards"])
				J.fcall(eq_3, [(L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army")), "compact", "no separate cards view"])
				J.mcall(L_UiInput.ACTIONS, "view", ["army|grid"])
				J.fcall(eq_3, [(L_Scenes.VIEW.get("army") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "army")), "grid"])
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
				else: J.sk(L_Scenes.VIEW, "army", "cards")
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
			return J.fcall(J.get_global("steps"), [["a battle carries a pinned HP and mana bar for phones", _f74], ["the army list has a Compact view, one row per minion with the same actions, remembered in VIEW", _f76]])
		J.fcall(test_3, ["Screens: a battle carries a pinned HP and mana bar for phones; the army list has a Compact view, one row per minion with the same actions, remembered in VIEW", _f73])
		var _f86 = func():
			J.fcall(setLvl_3, [4.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}]))
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "grid"
			else: J.sk(L_Scenes.VIEW, "army", "grid")
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = []
			else: J.sk(L_GameData.S, "reserve", [])
			var a_4 = J.fcall(mkMinion_3, [{"lvl": 5.0, "traits": ["stalwart"], "armed": true, "eq": {"weapon": null, "armor": null, "relic": null}}])
			var b_3 = J.fcall(mkMinion_3, [{"lvl": 6.0}])
			if a_4 is Dictionary: a_4["stage"] = 2.0
			else: J.sk(a_4, "stage", 2.0)
			if b_3 is Dictionary: b_3["hp"] = J.m_floor((J.n((b_3.get("maxHp") if b_3 is Dictionary else J.g(b_3, "maxHp"))) * 0.2))
			else: J.sk(b_3, "hp", J.m_floor((J.n((b_3.get("maxHp") if b_3 is Dictionary else J.g(b_3, "maxHp"))) * 0.2)))
			var h_8 = [null]
			h_8[0] = L_UiArmy.armyHTML(J.fv(L_UiScreens.armyView))
			J.fcall(ok_3, [J.mc_test(_RE36, h_8[0])])
			var _t87 = J.mc_match(h_8[0], J.re("class=\"mport", "g"))
			J.fcall(eq_3, [J.length_((_t87 if (_t87 is Array or _t87 is Dictionary or (_t87 and _t87 == _t87)) else [])), 2.0, "a portrait each"])
			var _t88 = (not J.mc_test(_RE28, h_8[0]))
			J.fcall(ok_3, [((not J.mc_test(_RE29, h_8[0])) if (_t88 is Array or _t88 is Dictionary or (_t88 and _t88 == _t88)) else _t88), "no card until one is opened"])
			J.fcall(ok_3, [J.mc_test(J.new_obj("RegExp", [(((((((((((("class=\"mp-btn\" data-a=\"mdet\" data-k=\"" + J.s((a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid")))) + "\" aria-expanded=\"false\" aria-label=\"") + J.s((a_4.get("nick") if a_4 is Dictionary else J.g(a_4, "nick")))) + ", [^\"]*Lv ") + J.s((a_4.get("lvl") if a_4 is Dictionary else J.g(a_4, "lvl")))) + ", HP ") + J.s((a_4.get("hp") if a_4 is Dictionary else J.g(a_4, "hp")))) + "/") + J.s((a_4.get("maxHp") if a_4 is Dictionary else J.g(a_4, "maxHp")))) + ", Elder, Armed, ") + J.s(J.g((L_GameSkillsMarket.TRAITS.get("stalwart") if L_GameSkillsMarket.TRAITS is Dictionary else J.g(L_GameSkillsMarket.TRAITS, "stalwart")), "name"))) + "\"")]), h_8[0]), "one button: name, level, HP, stage, gear and traits in its label"])
			J.fcall(ok_3, [J.mc_includes(h_8[0], L_UiIcons.ico(((a_4.get("kind") if a_4 is Dictionary else J.g(a_4, "kind")) if J.t((a_4.get("kind") if a_4 is Dictionary else J.g(a_4, "kind"))) else (a_4.get("name") if a_4 is Dictionary else J.g(a_4, "name"))), (a_4.get("rankI") if a_4 is Dictionary else J.g(a_4, "rankI")), a_4)), "the painted icon"])
			J.fcall(ok_3, [J.mc_test(_RE37, h_8[0]), "low HP"])
			var _t89 = J.mc_match(h_8[0], J.re("<i class=\"on\"><\\/i>", "g"))
			J.fcall(eq_3, [J.length_((_t89 if (_t89 is Array or _t89 is Dictionary or (_t89 and _t89 == _t89)) else [])), 2.0, "stage pips"])
			J.fcall(ok_3, [J.mc_includes(h_8[0], (("class=\"sg tg\" data-k=\"trait\" aria-label=\"" + J.s(J.g((L_GameSkillsMarket.TRAITS.get("stalwart") if L_GameSkillsMarket.TRAITS is Dictionary else J.g(L_GameSkillsMarket.TRAITS, "stalwart")), "name"))) + "\" data-h=\"")), "trait glyph, with the stat-glyph tooltip"])
			J.fcall(ok_3, [J.mc_test(_RE38, h_8[0]), "the view switch"])
			J.mcall(L_UiInput.ACTIONS, "mdet", [J.s((a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid")))])
			h_8[0] = L_UiArmy.armyHTML(J.fv(L_UiScreens.armyView))
			var _t90 = J.mc_match(h_8[0], J.re("class=\"minion\"", "g"))
			J.fcall(eq_3, [J.length_((_t90 if (_t90 is Array or _t90 is Dictionary or (_t90 and _t90 == _t90)) else [])), 1.0, "opened: its card"])
			var _t91 = (J.mc_indexOf(h_8[0], "class=\"mp-card\"") > J.mc_indexOf(h_8[0], (("data-k=\"" + J.s((a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid")))) + "\" aria-expanded=\"true\"")))
			J.fcall(ok_3, [((J.mc_indexOf(h_8[0], "class=\"mp-card\"") < J.mc_indexOf(h_8[0], (("data-k=\"" + J.s((b_3.get("uid") if b_3 is Dictionary else J.g(b_3, "uid")))) + "\" aria-expanded"))) if (_t91 is Array or _t91 is Dictionary or (_t91 and _t91 == _t91)) else _t91), "right after its portrait"])
			var _f92 = func(x_1 = null):
				return J.fcall(ok_3, [J.mc_test(J.new_obj("RegExp", [((("data-a=\"" + J.s(x_1)) + "\" data-k=\"") + J.s((a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid"))))]), h_8[0]), x_1])
			J.mc_forEach(["release", "renameo", "mrow", "tores", "pick"], _f92)
			J.fcall(ok_3, [J.mc_test(_RE39, h_8[0]), "and its details"])
			J.mcall(L_UiInput.ACTIONS, "mdet", [J.s((a_4.get("uid") if a_4 is Dictionary else J.g(a_4, "uid")))])
			J.mcall(L_UiInput.ACTIONS, "renameo", [J.s((b_3.get("uid") if b_3 is Dictionary else J.g(b_3, "uid")))])
			J.fcall(ok_3, [J.mc_test(_RE35, L_UiArmy.armyHTML(J.fv(L_UiScreens.armyView))), "Rename opens it too"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rename"] = null
			else: J.sk(L_UiIcons.ui, "rename", null)
			J.fcall(ok_3, [L_GamePhasesTown.toReserve((b_3.get("uid") if b_3 is Dictionary else J.g(b_3, "uid")))])
			h_8[0] = J.fcall(renderAll_3, ["reserve"])
			J.fcall(ok_3, [J.mc_test(J.new_obj("RegExp", [(("class=\"reserve\"[^]*class=\"army pgrid\"[^]*data-k=\"" + J.s((b_3.get("uid") if b_3 is Dictionary else J.g(b_3, "uid")))) + "\" aria-expanded=\"false\"")]), h_8[0]), "the Reserve as portraits"])
			J.mcall(L_UiInput.ACTIONS, "swapo", [J.s((b_3.get("uid") if b_3 is Dictionary else J.g(b_3, "uid")))])
			h_8[0] = J.fcall(renderAll_3, ["swap"])
			var _t93 = J.mc_test(_RE40, h_8[0])
			J.fcall(ok_3, [(J.mc_includes(h_8[0], (("data-a=\"toarmy\" data-k=\"" + J.s((b_3.get("uid") if b_3 is Dictionary else J.g(b_3, "uid")))) + "\"")) if (_t93 is Array or _t93 is Dictionary or (_t93 and _t93 == _t93)) else _t93), "Swap opens its card"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["swap"] = null
			else: J.sk(L_UiIcons.ui, "swap", null)
			J.fcall(mkMinion_3, [{"lvl": 2.0}])
			h_8[0] = J.fcall(renderAll_3, ["sort"])
			var _t94 = J.mc_test(_RE41, h_8[0])
			J.fcall(ok_3, [(J.eq(J.mc_test(_RE42, h_8[0]), false) if (_t94 is Array or _t94 is Dictionary or (_t94 and _t94 == _t94)) else _t94), "Order links stay"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs95 = J.exc_save()
			J.fcall(eq_3, [L_UiView.trText("Portraits"), "Portreler"])
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs95)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
			else: J.sk(L_Scenes.VIEW, "army", "cards")
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = []
			else: J.sk(L_GameData.S, "reserve", [])
		J.fcall(test_3, ["Screens: the Army tab shows framed portraits; a press opens that minion's full card after it, with every action; the Reserve too", _f86])
		var _f96 = func():
			var _f97 = func():
				J.fcall(setLvl_3, [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 2.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 17.0)
				var h_9 = L_UiPanels.statusHTML()
				J.fcall(ok_3, [J.mc_test(J.new_obj("RegExp", [(((("class=\"vial v-hp\" role=\"meter\" aria-label=\"HP\" aria-valuemin=\"0\" aria-valuemax=\"" + J.s(L_GamePlayer.pMax())) + "\" aria-valuenow=\"17\" aria-valuetext=\"17 / ") + J.s(L_GamePlayer.pMax())) + "\"")]), h_9), "HP meter"])
				J.fcall(ok_3, [J.mc_test(J.new_obj("RegExp", [(("class=\"vial v-mp\" role=\"meter\" aria-label=\"Mana\"[^>]*aria-valuenow=\"" + J.s(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"))) + "\"")]), h_9), "mana meter"])
				J.fcall(ok_3, [J.mc_test(_RE43, h_9), "the number on the flask"])
				J.fcall(ok_3, [J.mc_test(_RE44, h_9), "XP groove"])
				J.fcall(ok_3, [J.mc_test(_RE45, h_9), "engraved counter"])
				var _t98 = J.mc_match(h_9, J.re("class=\"plus\" data-a=\"alloc\"", "g"))
				J.fcall(eq_3, [J.length_((_t98 if (_t98 is Array or _t98 is Dictionary or (_t98 and _t98 == _t98)) else [])), 4.0, "a + per stat"])
				var s0 = J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will")
				J.mcall(L_UiInput.ACTIONS, "alloc", ["will"])
				J.fcall(eq_3, [J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will"), J.add(s0, 1.0)])
				J.fcall(eq_3, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts"), 1.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", (-5.0))
				J.fcall(ok_3, [J.mc_test(_RE46, L_UiPanels.statusHTML()), "never below zero"])
			var _f99 = func():
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				var m_3 = J.fcall(mkMinion_3, [{"name": "Grave Ghoul", "kind": "Grave Ghoul", "rankI": 2.0, "role": "vanguard"}])
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "compact"
				else: J.sk(L_Scenes.VIEW, "army", "compact")
				var h_10 = L_UiScreens.minionRow(m_3, true)
				J.fcall(ok_3, [J.mc_startsWith(h_10, ("<div class=\"mrow\">" + J.s(L_UiIcons.ico("Grave Ghoul", 2.0, m_3)))), "icon first"])
				J.fcall(ok_3, [J.mc_includes(h_10, "<span class=\"ico r2"), "rank class"])
				J.fcall(mkMinion_3, [{"lvl": 3.0}])
				var _t100 = J.mc_match(L_UiArmy.armyHTML(), J.re("class=\"mrow\"><span class=\"ico ", "g"))
				J.fcall(eq_3, [J.length_((_t100 if (_t100 is Array or _t100 is Dictionary or (_t100 and _t100 == _t100)) else [])), 2.0, "every row"])
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
				else: J.sk(L_Scenes.VIEW, "army", "cards")
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
			return J.fcall(J.get_global("steps"), [["HP and mana are painted flasks with meter roles and the numbers on them; XP a groove; + stays one press per stat", _f97], ["each compact army row starts with the minion icon, the same one its card uses", _f99]])
		J.fcall(test_3, ["Screens: HP and mana are painted flasks with meter roles and the numbers on them; XP a groove; + stays one press per stat (and 1 more)", _f96])
		var _f101 = func():
			var _f102 = func():
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				var m_4 = J.fcall(mkMinion_3, [{"name": "Grave Ghoul", "kind": "Grave Ghoul", "rankI": 2.0, "role": "vanguard", "elite": true, "traits": ["stalwart"]}])
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "compact"
				else: J.sk(L_Scenes.VIEW, "army", "compact")
				var h_11 = L_UiScreens.minionRow(m_4, true)
				J.fcall(ok_3, [(not J.mc_test(_RE47, h_11)), "no wrapped tag line"])
				J.fcall(ok_3, [J.mc_test(J.new_obj("RegExp", [((("class=\"mr-name\" title=\"" + J.s((m_4.get("nick") if m_4 is Dictionary else J.g(m_4, "nick")))) + ", the Grave Ghoul &middot; Vanguard &middot; ") + J.s(J.g((L_GameSkillsMarket.TRAITS.get("stalwart") if L_GameSkillsMarket.TRAITS is Dictionary else J.g(L_GameSkillsMarket.TRAITS, "stalwart")), "name")))]), h_11), ("traits in the title: " + J.s(J.mc_slice(h_11, 0.0, 400.0)))])
				J.fcall(ok_3, [(not J.mc_test(_RE48, h_11)), "no marker without a Commander"])
				J.mc_push((m_4.get("traits") if m_4 is Dictionary else J.g(m_4, "traits")), "commander")
				J.fcall(ok_3, [L_GameSkillsMarket.isCommander(m_4), "an elite Commander"])
				h_11 = L_UiScreens.minionRow(m_4, true)
				J.fcall(ok_3, [J.mc_test(_RE49, h_11), "Commander marker"])
				var _t103 = J.mc_test(_RE50, h_11)
				var _t104 = (J.mc_test(_RE51, h_11) if (_t103 is Array or _t103 is Dictionary or (_t103 and _t103 == _t103)) else _t103)
				J.fcall(ok_3, [(J.mc_test(_RE52, h_11) if (_t104 is Array or _t104 is Dictionary or (_t104 and _t104 == _t104)) else _t104), "accessible names"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = (m_4.get("uid") if m_4 is Dictionary else J.g(m_4, "uid"))
				else: J.sk(L_UiIcons.ui, "confirm", (m_4.get("uid") if m_4 is Dictionary else J.g(m_4, "uid")))
				J.fcall(ok_3, [J.mc_test(_RE53, L_UiScreens.minionRow(m_4, true)), "two-press release"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
				else: J.sk(L_UiIcons.ui, "confirm", null)
				J.fcall(eq_3, [L_UiView.trText("Sure?"), "Emin misin?"])
				J.fcall(eq_3, [L_UiView.trText("Info"), "Bilgi"])
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
				else: J.sk(L_Scenes.VIEW, "army", "cards")
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
			var _f105 = func():
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.fcall(arena_3, [[J.fcall(foe_3, [])]])
				var h_12 = J.fcall(renderAll_3, ["no army"])
				J.fcall(ok_3, [J.mc_test(_RE54, h_12), "battle bar"])
				J.fcall(ok_3, [(not J.mc_test(_RE55, h_12)), "absent with no army"])
				var a_5 = J.fcall(mkMinion_3, [{"lvl": 5.0}])
				var b_4 = J.fcall(mkMinion_3, [{"lvl": 5.0}])
				var c_3 = J.fcall(mkMinion_3, [{"lvl": 5.0}])
				if b_4 is Dictionary: b_4["hp"] = J.m_floor((J.n((b_4.get("maxHp") if b_4 is Dictionary else J.g(b_4, "maxHp"))) * 0.2))
				else: J.sk(b_4, "hp", J.m_floor((J.n((b_4.get("maxHp") if b_4 is Dictionary else J.g(b_4, "maxHp"))) * 0.2)))
				if c_3 is Dictionary: c_3["hp"] = 0.0
				else: J.sk(c_3, "hp", 0.0)
				h_12 = J.fcall(renderAll_3, ["party strip"])
				J.fcall(ok_3, [J.mc_test(_RE56, h_12), "inside the pinned bar, above the buttons"])
				var _t106 = J.mc_match(h_12, J.re("class=\"pt[ \"]", "g"))
				J.fcall(eq_3, [J.length_((_t106 if (_t106 is Array or _t106 is Dictionary or (_t106 and _t106 == _t106)) else [])), 3.0])
				J.fcall(ok_3, [J.mc_includes(h_12, (((((("title=\"" + J.s((a_5.get("nick") if a_5 is Dictionary else J.g(a_5, "nick")))) + ": ") + J.s((a_5.get("hp") if a_5 is Dictionary else J.g(a_5, "hp")))) + "/") + J.s((a_5.get("maxHp") if a_5 is Dictionary else J.g(a_5, "maxHp")))) + "\"")), "title"])
				J.fcall(ok_3, [J.mc_test(_RE57, h_12), "low"])
				if c_3 is Dictionary: c_3["hp"] = 0.0
				else: J.sk(c_3, "hp", 0.0)
				h_12 = L_UiScreens.partyStrip()
				J.fcall(ok_3, [J.mc_test(_RE58, h_12), "fallen dimmed"])
				J.fcall(ok_3, [J.mc_includes(h_12, (((("aria-label=\"" + J.s((c_3.get("nick") if c_3 is Dictionary else J.g(c_3, "nick")))) + ": ") + J.s(L_UiScreens.downTip(c_3))) + "\"")), "down label"])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
			return J.fcall(J.get_global("steps"), [["a compact row keeps traits, evolution and Commander in the name title, one short marker, and named actions", _f102], ["on phones the pinned action bar carries a thin HP tick per minion, none without an army", _f105]])
		J.fcall(test_3, ["Screens: a compact row keeps traits, evolution and Commander in the name title, one short marker, and named actions (and 1 more)", _f101])
		var _f107 = func():
			var _f108 = func():
				for k_5 in J.iter(J.call_static("Object", "keys", [L_UiIcons.SG_PATH])):
					J.fcall(ok_3, [J.gi(L_UiIcons.SG_HINT, k_5), ("hint for " + J.s(k_5))])
					J.fcall(ok_3, [(not J.eq(L_UiView.trText(J.gi(L_UiIcons.SG_HINT, k_5)), J.gi(L_UiIcons.SG_HINT, k_5))), (("Turkish for the " + J.s(k_5)) + " hint")])
					pass
				var g_2 = L_UiIcons.sgl("atk")
				var _t109 = J.mc_includes(g_2, "data-k=\"atk\"")
				J.fcall(ok_3, [(J.mc_includes(g_2, "aria-label=\"Strike\"") if (_t109 is Array or _t109 is Dictionary or (_t109 and _t109 == _t109)) else _t109), "key and label"])
				J.fcall(ok_3, [(not J.mc_test(_RE59, g_2)), "no native title"])
				J.fcall(ok_3, [(J.eq(J.typeof_(J.fv(L_UiInput.sgTipHide)), "function") if J.t(J.eq(J.typeof_(J.fv(L_UiInput.sgTipShow)), "function")) else J.eq(J.typeof_(J.fv(L_UiInput.sgTipShow)), "function")), "tooltip helpers"])
			var _f110 = func():
				J.fcall(fresh_3, [])
				var _o111 = L_GameData.S
				var _t112 = J.n((_o111.get("uid") if _o111 is Dictionary else J.g(_o111, "uid")))
				if _o111 is Dictionary: _o111["uid"] = _t112 + 1.0
				else: J.sk(_o111, "uid", _t112 + 1.0)
				var a_6 = J.fcall(mkMinion_3, [{"armed": true, "eq": {"weapon": {"u": (_t112 + 1.0), "id": "0-wa"}, "armor": null, "relic": null}}])
				var b_5 = J.fcall(mkMinion_3, [{}])
				var ha = L_UiArmy.mPortrait(a_6, false)
				var hb = L_UiArmy.mPortrait(b_5, false)
				J.fcall(ok_3, [J.mc_test(_RE60, ha), "marked"])
				var _t113 = J.mc_match(J.gi(J.mc_match(ha, _RE61), 0.0), J.re("<i ", "g"))
				J.fcall(eq_3, [J.length_((_t113 if (_t113 is Array or _t113 is Dictionary or (_t113 and _t113 == _t113)) else [])), 3.0, "three slots"])
				J.fcall(ok_3, [J.mc_includes(ha, (("<i class=\"t" + J.s(J.g(J.gi(L_GameData.ITEM, "0-wa"), "tier"))) + "\"></i><i class=\"empty\"></i><i class=\"empty\"></i>")), "weapon filled, armor and relic empty"])
				J.fcall(ok_3, [(not J.mc_test(_RE62, hb)), "not a gear-bearer"])
				J.fcall(ok_3, [(not J.eq(L_UiView.trText("Carries a weapon, armor and a relic; open the card to change them"), "Carries a weapon, armor and a relic; open the card to change them")), "Turkish"])
			var _f114 = func():
				J.fcall(fresh_3, [])
				J.fcall(arena_3, [[J.fcall(foe_3, [])]])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "spear", 1.0)
				var h_13 = L_UiScreens.battleHTML()
				var m_5 = "aria-label=\"Mana cost\""
				J.fcall(ok_3, [J.mc_test(J.new_obj("RegExp", [(((("data-k=\"siphon\"[^>]*>Soul Siphon <span class=\"mcost\">[^]*?" + J.s(m_5)) + "[^]*?</span>") + J.s(L_GameFaithStory.siphonCost())) + "</span>")]), h_13), "Soul Siphon"])
				J.fcall(ok_3, [J.mc_test(J.new_obj("RegExp", [(("Bone Ward <span class=\"mcost\">[^]*?" + J.s(m_5)) + "[^]*?</span>6</span>")]), h_13), "Bone Ward"])
				J.fcall(ok_3, [J.mc_test(J.new_obj("RegExp", [("data-k=\"sk:spear\"[^>]*>Bone Spear <span class=\"mcost\">[^]*?" + J.s(m_5))]), h_13), "a skill"])
				J.fcall(ok_3, [(not J.eq(L_UiView.trText("Mana cost"), "Mana cost")), "Turkish"])
			return J.fcall(J.get_global("steps"), [["every stat glyph explains itself in a tooltip (name and what it does), in Turkish too; no slow native title", _f108], ["a gear-bearer portrait shows its three gear slots, filled in the item rarity colour; others show none", _f110], ["battle buttons show their mana cost with the mana glyph, not a bare number", _f114]])
		J.fcall(test_3, ["Screens: every stat glyph explains itself in a tooltip (name and what it does), in Turkish too; no slow native title (and 2 more)", _f107])
		var _f115 = func():
			var it = J.fcall(give_3, ["2-wa"])
			if it is Dictionary: it["ro"] = [["will", 3.0]]
			else: J.sk(it, "ro", [["will", 3.0]])
			var h_14 = L_UiPanels.itemCard(it, "", true)
			var d_3 = J.gi(L_GameData.ITEM, "2-wa")
			var _f116 = func(k_6 = null):
				return J.gi((d_3.get("stats") if d_3 is Dictionary else J.g(d_3, "stats")), k_6)
			var _f117 = func(k_7 = null):
				return J.fcall(ok_3, [J.mc_includes(h_14, (((((("class=\"sg sg-" + J.s(k_7)) + "\" role=\"img\" data-k=\"") + J.s(k_7)) + "\" aria-label=\"") + J.s(J.gi(J.gi(L_GameData.STATL, k_7), 0.0))) + "\"")), ("glyph for " + J.s(k_7))])
			J.mc_forEach(J.mc_filter(J.call_static("Object", "keys", [(d_3.get("stats") if d_3 is Dictionary else J.g(d_3, "stats"))]), _f116), _f117)
			var _t118 = J.mc_test(_RE63, h_14)
			J.fcall(ok_3, [(J.mc_includes(h_14, "+3</span>") if (_t118 is Array or _t118 is Dictionary or (_t118 and _t118 == _t118)) else _t118), "a bonus line"])
			J.fcall(ok_3, [(not J.mc_test(_RE64, J.mc_replace(J.mc_replace(h_14, J.re("<[^>]+>", "g"), " "), J.re("title=\"[^\"]*\"", "g"), ""))), "no stat words after numbers"])
			var _f119 = func(k_8 = null):
				return (not not J.t(J.mc_match(L_UiIcons.sgl(k_8), _RE65)))
			J.fcall(ok_3, [J.mc_every(J.call_static("Object", "keys", [L_UiIcons.SG_PATH]), _f119), "every glyph has a word"])
			var _f120 = func(w = null):
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
				else: J.sk(L_Scenes.VIEW, "lang", "tr")
				var _xs121 = J.exc_save()
				J.fcall(ok_3, [(not J.eq(L_UiView.trText(w), w)), ("Turkish: " + J.s(w))])
				pass
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
				else: J.sk(L_Scenes.VIEW, "lang", "en")
				J.exc_restore(_xs121)
			J.mc_forEach(["Armor pierce", "Minion attack", "Skill damage", "Healing received"], _f120)
		J.fcall(test_3, ["Screens: item lines are stat glyphs with numbers, each glyph labelled with the full word; the comparison keeps its colours", _f115])
		var _f122 = func():
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			var h_15 = L_UiTown.buildHTML()
			J.fcall(ok_3, [J.mc_test(_RE66, h_15), "the lede is one small link, its text in the tooltip"])
			J.fcall(ok_3, [J.mc_includes(h_15, "which you get by salvaging gear on the Gear page.</div></details>"), "the whole paragraph is in Details"])
			var _t123 = J.mc_includes(h_15, "data-det=\"bcrypt\"")
			J.fcall(ok_3, [(J.mc_includes(h_15, J.g((L_GamePhasesTown.BUILD.get("crypt") if L_GamePhasesTown.BUILD is Dictionary else J.g(L_GamePhasesTown.BUILD, "crypt")), "desc")) if (_t123 is Array or _t123 is Dictionary or (_t123 and _t123 == _t123)) else _t123), "building descriptions fold, kept whole"])
			J.fcall(ok_3, [J.mc_test(_RE67, L_UiArmy.fleshPitHTML()), "the Flesh Pit intro folds"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["det"] = {"town": true}
			else: J.sk(L_UiIcons.ui, "det", {"town": true})
			J.fcall(ok_3, [J.mc_test(_RE68, L_UiTown.buildHTML()), "remembered open"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["det"] = {}
			else: J.sk(L_UiIcons.ui, "det", {})
			var it_1 = J.fcall(give_3, ["w1"])
			var c_4 = L_UiPanels.itemCard(it_1, "")
			var _t124 = J.mc_test(_RE69, c_4)
			J.fcall(ok_3, [(J.mc_includes(c_4, J.gi(L_GameData.FLAGS, J.g((L_GameData.ITEM.get("w1") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "w1")), "flag"))) if (_t124 is Array or _t124 is Dictionary or (_t124 and _t124 == _t124)) else _t124), "a unique effect: its name, the rule one press away"])
			J.fcall(setLvl_3, [10.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 1.0)
			var st = L_UiPanels.statusHTML()
			var _t125 = J.mc_test(_RE70, st)
			J.fcall(ok_3, [(J.mc_includes(st, "Strike damage, crit chance") if (_t125 is Array or _t125 is Dictionary or (_t125 and _t125 == _t125)) else _t125), "stat descriptions fold"])
			J.fcall(ok_3, [J.mc_test(_RE71, st), "the next point in glyphs"])
			J.fcall(ok_3, [J.mc_test(_RE72, st), "derived stats as glyphs"])
		J.fcall(test_3, ["Screens: long text folds behind Details (native, keyboard-ready) and stays open across renders; the full text is kept", _f122])
		var _f126 = func():
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["notesAll"] = false
			else: J.sk(L_UiIcons.ui, "notesAll", false)
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			var _f127 = func(m_6 = null):
				return L_GamePlayer.notify(m_6)
			J.mc_forEach(["one", "two", "three", "four"], _f127)
			var h_16 = L_UiPanels.notesHTML()
			var _t128 = J.mc_match(h_16, J.re("class=\"note ", "g"))
			J.fcall(eq_3, [J.length_((_t128 if (_t128 is Array or _t128 is Dictionary or (_t128 and _t128 == _t128)) else [])), 2.0])
			var _t129 = J.mc_includes(h_16, "four")
			var _t130 = (J.mc_includes(h_16, "three") if (_t129 is Array or _t129 is Dictionary or (_t129 and _t129 == _t129)) else _t129)
			J.fcall(ok_3, [((not J.mc_includes(h_16, ">one<")) if (_t130 is Array or _t130 is Dictionary or (_t130 and _t130 == _t130)) else _t130), "newest first"])
			var _t131 = J.mc_test(_RE73, h_16)
			J.fcall(ok_3, [(J.mc_test(_RE74, h_16) if (_t131 is Array or _t131 is Dictionary or (_t131 and _t131 == _t131)) else _t131)])
			J.mcall(L_UiInput.ACTIONS, "notesall", [])
			h_16 = L_UiPanels.notesHTML()
			var _t132 = J.mc_match(h_16, J.re("class=\"note ", "g"))
			J.fcall(eq_3, [J.length_((_t132 if (_t132 is Array or _t132 is Dictionary or (_t132 and _t132 == _t132)) else [])), 4.0])
			J.fcall(ok_3, [J.mc_test(_RE75, h_16)])
			J.mcall(L_UiInput.ACTIONS, "notesall", [])
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			L_GamePlayer.notify("only")
			J.fcall(ok_3, [(not J.mc_test(_RE76, L_UiPanels.notesHTML())), "no toggle for one or two"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs133 = J.exc_save()
			var _t134 = (not J.eq(L_UiView.trText("Show all (4)"), "Show all (4)"))
			var _t135 = ((not J.eq(L_UiView.trText("Show fewer"), "Show fewer")) if (_t134 is Array or _t134 is Dictionary or (_t134 and _t134 == _t134)) else _t134)
			J.fcall(ok_3, [((not J.eq(L_UiView.trText("Next"), "Next")) if (_t135 is Array or _t135 is Dictionary or (_t135 and _t135 == _t135)) else _t135)])
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs133)
		J.fcall(test_3, ["Screens: the notices box shows the newest two, with Show all and Dismiss", _f126])
	J.fcall(_f55, [])
	var _f136 = func():
		var _d137 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d137.get("test") if _d137 is Dictionary else J.g(_d137, "test"))
		var ok_4 = (_d137.get("ok") if _d137 is Dictionary else J.g(_d137, "ok"))
		var eq_4 = (_d137.get("eq") if _d137 is Dictionary else J.g(_d137, "eq"))
		var _near_4 = (_d137.get("near") if _d137 is Dictionary else J.g(_d137, "near"))
		var _finite_4 = (_d137.get("finite") if _d137 is Dictionary else J.g(_d137, "finite"))
		var _fmt_4 = (_d137.get("fmt") if _d137 is Dictionary else J.g(_d137, "fmt"))
		var _BAD_TEXT_4 = (_d137.get("BAD_TEXT") if _d137 is Dictionary else J.g(_d137, "BAD_TEXT"))
		var _cleanHTML_4 = (_d137.get("cleanHTML") if _d137 is Dictionary else J.g(_d137, "cleanHTML"))
		var _mulberry32_4 = (_d137.get("mulberry32") if _d137 is Dictionary else J.g(_d137, "mulberry32"))
		var _seed__4 = (_d137.get("seed") if _d137 is Dictionary else J.g(_d137, "seed"))
		var fix_4 = (_d137.get("fix") if _d137 is Dictionary else J.g(_d137, "fix"))
		var _seq_4 = (_d137.get("seq") if _d137 is Dictionary else J.g(_d137, "seq"))
		var _H_4 = (_d137.get("H") if _d137 is Dictionary else J.g(_d137, "H"))
		var _fresh_4 = (_d137.get("fresh") if _d137 is Dictionary else J.g(_d137, "fresh"))
		var _setLvl_4 = (_d137.get("setLvl") if _d137 is Dictionary else J.g(_d137, "setLvl"))
		var foe_4 = (_d137.get("foe") if _d137 is Dictionary else J.g(_d137, "foe"))
		var arena_4 = (_d137.get("arena") if _d137 is Dictionary else J.g(_d137, "arena"))
		var mkMinion_4 = (_d137.get("mkMinion") if _d137 is Dictionary else J.g(_d137, "mkMinion"))
		var corpse_4 = (_d137.get("corpse") if _d137 is Dictionary else J.g(_d137, "corpse"))
		var raiseScene_4 = (_d137.get("raiseScene") if _d137 is Dictionary else J.g(_d137, "raiseScene"))
		var _wear_4 = (_d137.get("wear") if _d137 is Dictionary else J.g(_d137, "wear"))
		var _give_4 = (_d137.get("give") if _d137 is Dictionary else J.g(_d137, "give"))
		var _canon_4 = (_d137.get("canon") if _d137 is Dictionary else J.g(_d137, "canon"))
		var _firstDiff_4 = (_d137.get("firstDiff") if _d137 is Dictionary else J.g(_d137, "firstDiff"))
		var renderAll_4 = (_d137.get("renderAll") if _d137 is Dictionary else J.g(_d137, "renderAll"))
		var _TABS_4 = (_d137.get("TABS") if _d137 is Dictionary else J.g(_d137, "TABS"))
		var _richState_4 = (_d137.get("richState") if _d137 is Dictionary else J.g(_d137, "richState"))
		var _invariants_4 = (_d137.get("invariants") if _d137 is Dictionary else J.g(_d137, "invariants"))
		var NODE_4 = (_d137.get("NODE") if _d137 is Dictionary else J.g(_d137, "NODE"))
		var bossFight_4 = (_d137.get("bossFight") if _d137 is Dictionary else J.g(_d137, "bossFight"))
		var _earn_4 = (_d137.get("earn") if _d137 is Dictionary else J.g(_d137, "earn"))
		var _eventScene_4 = (_d137.get("eventScene") if _d137 is Dictionary else J.g(_d137, "eventScene"))
		var _cursedRun_4 = (_d137.get("cursedRun") if _d137 is Dictionary else J.g(_d137, "cursedRun"))
		var _wonRoom_4 = (_d137.get("wonRoom") if _d137 is Dictionary else J.g(_d137, "wonRoom"))
		var _master_4 = (_d137.get("master") if _d137 is Dictionary else J.g(_d137, "master"))
		var _board_4 = (_d137.get("board") if _d137 is Dictionary else J.g(_d137, "board"))
		var _cdx_4 = (_d137.get("cdx") if _d137 is Dictionary else J.g(_d137, "cdx"))
		var _f138 = func():
			var _f139 = func():
				J.set_len(L_GamePlayer.MOMENTS, 0.0)
				L_GamePlayer.addXp(J.fcall(L_GameData.need, [1.0]))
				var _f140 = func(x_2 = null):
					var _t141 = J.mc_test(_RE77, (x_2.get("t") if x_2 is Dictionary else J.g(x_2, "t")))
					return (J.eq((x_2.get("c") if x_2 is Dictionary else J.g(x_2, "c")), "gold") if (_t141 is Array or _t141 is Dictionary or (_t141 and _t141 == _t141)) else _t141)
				J.fcall(ok_4, [J.mc_some(L_GamePlayer.MOMENTS, _f140)])
				var h_17 = J.fcall(renderAll_4, ["banner"])
				var _t142 = J.mc_test(_RE78, h_17)
				J.fcall(ok_4, [(J.mc_test(_RE77, h_17) if (_t142 is Array or _t142 is Dictionary or (_t142 and _t142 == _t142)) else _t142)])
				J.fcall(eq_4, [(float(L_GamePlayer.MOMENTS.size()) if L_GamePlayer.MOMENTS is Array else J.length_(L_GamePlayer.MOMENTS)), 0.0, "cleared after showing"])
				J.fcall(ok_4, [(not J.mc_test(_RE78, J.fcall(renderAll_4, ["gone"])))])
				var b_6 = J.fcall(bossFight_4, [1.0])
				if b_6 is Dictionary: b_6["hp"] = J.div(J.n((b_6.get("maxHp") if b_6 is Dictionary else J.g(b_6, "maxHp"))), 2.0)
				else: J.sk(b_6, "hp", J.div(J.n((b_6.get("maxHp") if b_6 is Dictionary else J.g(b_6, "maxHp"))), 2.0))
				L_GamePhasesTown.checkPhase()
				var _f143 = func(x_3 = null):
					var _t144 = J.mc_test(_RE79, (x_3.get("t") if x_3 is Dictionary else J.g(x_3, "t")))
					return (J.eq((x_3.get("c") if x_3 is Dictionary else J.g(x_3, "c")), "bad") if (_t144 is Array or _t144 is Dictionary or (_t144 and _t144 == _t144)) else _t144)
				J.fcall(ok_4, [J.mc_some(L_GamePlayer.MOMENTS, _f143)])
				if b_6 is Dictionary: b_6["charging"] = true
				else: J.sk(b_6, "charging", true)
				if b_6 is Dictionary: b_6["move"] = "sunder"
				else: J.sk(b_6, "move", "sunder")
				L_GamePhasesTown.breakCharge(b_6, "Test.")
				var _f145 = func(x_4 = null):
					return J.mc_test(_RE80, (x_4.get("t") if x_4 is Dictionary else J.g(x_4, "t")))
				J.fcall(ok_4, [J.mc_some(L_GamePlayer.MOMENTS, _f145)])
				L_GameRuns.flee()
				var m_7 = J.fcall(mkMinion_4, [{"lvl": 5.0}])
				if m_7 is Dictionary: m_7["lvl"] = 10.0
				else: J.sk(m_7, "lvl", 10.0)
				L_GameSkillsMarket.checkEvolve(m_7)
				var _f146 = func(x_5 = null):
					return J.mc_test(_RE81, (x_5.get("t") if x_5 is Dictionary else J.g(x_5, "t")))
				J.fcall(ok_4, [J.mc_some(L_GamePlayer.MOMENTS, _f146)])
				J.fcall(ok_4, [((float(L_GamePlayer.MOMENTS.size()) if L_GamePlayer.MOMENTS is Array else J.length_(L_GamePlayer.MOMENTS)) <= 3.0), "at most three at once"])
				J.set_len(L_GamePlayer.MOMENTS, 0.0)
				var c_5 = J.fcall(corpse_4, [{"elite": true}])
				J.fcall(raiseScene_4, [[c_5], 20.0])
				J.fcall(fix_4, [0.0])
				L_GameRuns.tryRaise((c_5.get("id") if c_5 is Dictionary else J.g(c_5, "id")))
				var _f147 = func(x_6 = null):
					return J.mc_test(_RE82, (x_6.get("t") if x_6 is Dictionary else J.g(x_6, "t")))
				J.fcall(ok_4, [J.mc_some(L_GamePlayer.MOMENTS, _f147)])
			var _f148 = func():
				if not (NODE_4 is Array or NODE_4 is Dictionary or (NODE_4 and NODE_4 == NODE_4)):
					return null
				var key = [null]
				var _f149 = func(k_9 = null, o = null):
					var _f150 = func():
						pass
					return J.mcall(J.g(J.g(J.builtin("window"), "__listeners"), "keydown"), J.key(0.0), [J.call_static("Object", "assign", [{"key": k_9, "preventDefault": _f150, "target": {}}, (o if (o is Array or o is Dictionary or (o and o == o)) else {})])])
				key[0] = _f149
				var a_7 = J.fcall(foe_4, [])
				var b_7 = J.fcall(foe_4, [])
				var c_6 = J.fcall(foe_4, [])
				J.fcall(arena_4, [[a_7, b_7, c_6]])
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"), (a_7.get("id") if a_7 is Dictionary else J.g(a_7, "id"))])
				J.fcall(key[0], ["]"])
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"), (b_7.get("id") if b_7 is Dictionary else J.g(b_7, "id"))])
				J.fcall(key[0], ["]"])
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"), (c_6.get("id") if c_6 is Dictionary else J.g(c_6, "id"))])
				J.fcall(key[0], ["]"])
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"), (a_7.get("id") if a_7 is Dictionary else J.g(a_7, "id"))])
				J.fcall(key[0], ["["])
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"), (c_6.get("id") if c_6 is Dictionary else J.g(c_6, "id"))])
				var prevented = [null]
				prevented[0] = false
				var _f151 = func():
					prevented[0] = true
				J.mcall(J.g(J.g(J.builtin("window"), "__listeners"), "keydown"), J.key(0.0), [{"key": "Tab", "preventDefault": _f151, "target": {}}])
				J.fcall(ok_4, [(not J.t(prevented[0])), "Tab is not taken over"])
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"), (c_6.get("id") if c_6 is Dictionary else J.g(c_6, "id"))])
				J.fcall(mkMinion_4, [{"role": "vanguard"}])
				J.fcall(mkMinion_4, [{"role": "striker"}])
				J.fcall(key[0], ["z"])
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt"), 2.0])
				J.fcall(ok_4, [J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"), "vanguard")])
				J.fcall(key[0], ["X"])
				J.fcall(ok_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "focus")])
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 1.0, "orders do not use the turn"])
				J.fcall(ok_4, [J.mc_test(_RE83, J.fcall(renderAll_4, ["keys"]))])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rename"] = null
				else: J.sk(L_UiIcons.ui, "rename", null)
				var m_8 = J.fcall(mkMinion_4, [{}])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rename"] = (m_8.get("uid") if m_8 is Dictionary else J.g(m_8, "uid"))
				else: J.sk(L_UiIcons.ui, "rename", (m_8.get("uid") if m_8 is Dictionary else J.g(m_8, "uid")))
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["rn"] = "Keyed"
				else: J.sk(L_UiIcons.ui, "rn", "Keyed")
				J.fcall(key[0], ["Enter", {"target": {"id": "rn"}}])
				J.fcall(eq_4, [(m_8.get("nick") if m_8 is Dictionary else J.g(m_8, "nick")), "Keyed", "Enter saves a new name"])
			return J.fcall(J.get_global("steps"), [["big moments get a banner once (level up, boss phase, broken move, evolution, a raised elite)", _f139], ["] and [ change target (Tab is left to the browser), Z X C V give orders", _f148]])
		J.fcall(test_4, ["Feel: big moments get a banner once (level up, boss phase, broken move, evolution, a raised elite) (and 1 more)", _f138])
	J.fcall(_f136, [])
	var _f152 = func():
		var test_5 = [null]
		var ok_5 = [null]
		var eq_5 = [null]
		var seed__5 = [null]
		var fix_5 = [null]
		var fresh_5 = [null]
		var setLvl_5 = [null]
		var foe_5 = [null]
		var arena_5 = [null]
		var mkMinion_5 = [null]
		var corpse_5 = [null]
		var raiseScene_5 = [null]
		var canon_5 = [null]
		var renderAll_5 = [null]
		var invariants_5 = [null]
		var NODE_5 = [null]
		var noLayer = [null]
		var spied = [null]
		var playGate = [null]
		var _fn153 = func(fn = null):
			var st_1 = (L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st"))
			if not J.t(NODE_5[0]):
				if L_Fx.FXL is Dictionary: L_Fx.FXL["st"] = "failed"
				else: J.sk(L_Fx.FXL, "st", "failed")
				pass
			var _xs154 = J.exc_save()
			J.fcall(fn, [])
			pass
			if L_Fx.FXL is Dictionary: L_Fx.FXL["st"] = st_1
			else: J.sk(L_Fx.FXL, "st", st_1)
			if L_Fx.FXL is Dictionary: L_Fx.FXL["spy"] = null
			else: J.sk(L_Fx.FXL, "spy", null)
			J.set_len((L_Fx.FXL.get("q") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "q")), 0.0)
			J.exc_restore(_xs154)
		noLayer[0] = _fn153
		var _fn155 = func(fn_1 = null):
			var calls = []
			var _f156 = func(k_10 = null, key_1 = null):
				return J.mc_push(calls, ((J.s(k_10) + ":") + J.s(key_1)))
			if L_Fx.FXL is Dictionary: L_Fx.FXL["spy"] = _f156
			else: J.sk(L_Fx.FXL, "spy", _f156)
			var _xs157 = J.exc_save()
			J.fcall(fn_1, [calls])
			pass
			if L_Fx.FXL is Dictionary: L_Fx.FXL["spy"] = null
			else: J.sk(L_Fx.FXL, "spy", null)
			J.exc_restore(_xs157)
			return calls
		spied[0] = _fn155
		var _fn158 = func(steps = null):
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startRun(0.0)
			var boss = false
			var i = 0.0
			var _first159 = true
			while true:
				if not _first159:
					i = J.n(i) + 1.0
					pass
				_first159 = false
				if not (((J.lt(i, steps) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")))):
					break
				if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
					if J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"), (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0)):
						boss = true
						pass
					L_GameRuns.act(("siphon" if (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), L_GameFaithStory.siphonCost()) and J.eq(J.mod(i, 3.0), 0.0)) else "strike"))
					pass
				else:
					if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
						for c_7 in J.iter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses")):
							if not J.t((c_7.get("tried") if c_7 is Dictionary else J.g(c_7, "tried"))):
								L_GameRuns.tryRaise((c_7.get("id") if c_7 is Dictionary else J.g(c_7, "id")))
								pass
							pass
						if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")):
							break
							pass
						L_GameRuns.descend()
						pass
					else:
						break
						pass
				J.fcall(renderAll_5[0], [("fx play " + J.s(i))])
				J.fcall(invariants_5[0], [("fx play " + J.s(i))])
				pass
			return boss
		playGate[0] = _fn158
		var _d160 = J.g(J.builtin("window"), "LOTD_T")
		test_5[0] = (_d160.get("test") if _d160 is Dictionary else J.g(_d160, "test"))
		ok_5[0] = (_d160.get("ok") if _d160 is Dictionary else J.g(_d160, "ok"))
		eq_5[0] = (_d160.get("eq") if _d160 is Dictionary else J.g(_d160, "eq"))
		seed__5[0] = (_d160.get("seed") if _d160 is Dictionary else J.g(_d160, "seed"))
		fix_5[0] = (_d160.get("fix") if _d160 is Dictionary else J.g(_d160, "fix"))
		fresh_5[0] = (_d160.get("fresh") if _d160 is Dictionary else J.g(_d160, "fresh"))
		setLvl_5[0] = (_d160.get("setLvl") if _d160 is Dictionary else J.g(_d160, "setLvl"))
		foe_5[0] = (_d160.get("foe") if _d160 is Dictionary else J.g(_d160, "foe"))
		arena_5[0] = (_d160.get("arena") if _d160 is Dictionary else J.g(_d160, "arena"))
		mkMinion_5[0] = (_d160.get("mkMinion") if _d160 is Dictionary else J.g(_d160, "mkMinion"))
		corpse_5[0] = (_d160.get("corpse") if _d160 is Dictionary else J.g(_d160, "corpse"))
		raiseScene_5[0] = (_d160.get("raiseScene") if _d160 is Dictionary else J.g(_d160, "raiseScene"))
		canon_5[0] = (_d160.get("canon") if _d160 is Dictionary else J.g(_d160, "canon"))
		renderAll_5[0] = (_d160.get("renderAll") if _d160 is Dictionary else J.g(_d160, "renderAll"))
		invariants_5[0] = (_d160.get("invariants") if _d160 is Dictionary else J.g(_d160, "invariants"))
		NODE_5[0] = (_d160.get("NODE") if _d160 is Dictionary else J.g(_d160, "NODE"))
		var _f161 = func():
			var _f162 = func():
				if J.t(NODE_5[0]):
					J.fcall(ok_5[0], [J.eq(J.typeof_(J.g(J.builtin("window"), "PIXI")), "undefined"), "no library in the Node harness"])
					J.fcall(eq_5[0], [(L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st")), "off"])
					pass
				J.fcall(seed__5[0], [77.0])
				J.fcall(setLvl_5[0], [12.0])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.fcall(mkMinion_5[0], [{"lvl": 8.0}])
				J.fcall(mkMinion_5[0], [{"lvl": 8.0, "role": "striker"}])
				J.fcall(ok_5[0], [J.fcall(playGate[0], [400.0]), "reached the boss room"])
				J.fcall(ok_5[0], [(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat")), "the gate ended"])
				J.fcall(eq_5[0], [J.length_((L_Fx.FXL.get("q") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "q"))), 0.0, "nothing queued while the layer is off"])
				J.fcall(eq_5[0], [J.length_((L_Fx.FXL.get("live") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "live"))), 0.0])
				J.fcall(ok_5[0], [((L_Fx.FXL.get("app") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "app")) == null)])
				L_Fx.fxe("strike", null)
				L_Fx.fxe("strike", "nobody")
				L_Fx.fxe("ult", {"id": "e1"}, {"id": "toll"})
				L_Fx.fxSync()
				J.fcall(eq_5[0], [J.length_((L_Fx.FXL.get("q") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "q"))), 0.0])
			return J.fcall(noLayer[0], [_f162])
		J.fcall(test_5[0], ["Battle effects: with no PIXI every hook is a no-op, and a full battle, raises and a boss room run clean", _f161])
		var _f163 = func():
			var _f164 = func():
				J.fcall(setLvl_5[0], [10.0])
				var a_8 = J.fcall(foe_5[0], [{"hp": 3.0}])
				var b_8 = J.fcall(foe_5[0], [{"atk": 5.0}])
				J.fcall(arena_5[0], [[a_8, b_8]])
				var m_9 = J.fcall(mkMinion_5[0], [{}])
				var _f165 = func():
					J.fcall(fix_5[0], [0.5])
					L_GameRuns.act("strike")
				var c_8 = J.fcall(spied[0], [_f165])
				J.fcall(ok_5[0], [J.mc_includes(c_8, ("strike:" + J.s((a_8.get("id") if a_8 is Dictionary else J.g(a_8, "id"))))), "strike"])
				J.fcall(ok_5[0], [J.mc_includes(c_8, ("death:" + J.s((a_8.get("id") if a_8 is Dictionary else J.g(a_8, "id"))))), "a foe dies"])
				J.fcall(ok_5[0], [J.mc_includes(c_8, ("mhit:" + J.s((b_8.get("id") if b_8 is Dictionary else J.g(b_8, "id"))))), "a minion hit sparks on its target"])
				var _f166 = func(x_7 = null):
					return J.mc_test(_RE84, x_7)
				J.fcall(ok_5[0], [J.mc_some(c_8, _f166), "a foe hits back"])
				J.fcall(ok_5[0], [(J.mc_indexOf(c_8, ("strike:" + J.s((a_8.get("id") if a_8 is Dictionary else J.g(a_8, "id"))))) < J.mc_indexOf(c_8, ("death:" + J.s((a_8.get("id") if a_8 is Dictionary else J.g(a_8, "id")))))), "the death comes after the blow that caused it"])
				var _f167 = func():
					J.fcall(fix_5[0], [0.0])
					L_GameRuns.act("strike")
				c_8 = J.fcall(spied[0], [_f167])
				J.fcall(ok_5[0], [J.mc_includes(c_8, ("strike:" + J.s((b_8.get("id") if b_8 is Dictionary else J.g(b_8, "id"))))), "a crit is still a strike"])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 99.0)
				var _f168 = func():
					J.fcall(fix_5[0], [0.5])
					L_GameRuns.act("siphon")
				c_8 = J.fcall(spied[0], [_f168])
				J.fcall(ok_5[0], [J.mc_includes(c_8, ("siphon:" + J.s((b_8.get("id") if b_8 is Dictionary else J.g(b_8, "id"))))), "siphon"])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 99.0)
				var _f169 = func():
					L_GameRuns.act("ward")
				c_8 = J.fcall(spied[0], [_f169])
				J.fcall(ok_5[0], [J.mc_includes(c_8, "ward:p"), "ward"])
				var _f170 = func():
					L_GameRuns.hurtAlly(m_9, J.add((m_9.get("hp") if m_9 is Dictionary else J.g(m_9, "hp")), 5.0))
					L_GameRuns.hurtAlly((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), 1.0)
				c_8 = J.fcall(spied[0], [_f170])
				J.fcall(ok_5[0], [J.mc_includes(c_8, ("death:m" + J.s((m_9.get("uid") if m_9 is Dictionary else J.g(m_9, "uid"))))), "a minion that falls"])
				J.fcall(ok_5[0], [(not J.mc_includes(c_8, "death:p")), "not the Necromancer: the defeat screen covers that"])
				var ok1 = J.fcall(corpse_5[0], [])
				var bad = J.fcall(corpse_5[0], [])
				J.fcall(raiseScene_5[0], [[ok1, bad], 20.0])
				var _f171 = func():
					J.fcall(fix_5[0], [0.0])
					L_GameRuns.tryRaise((ok1.get("id") if ok1 is Dictionary else J.g(ok1, "id")))
					J.fcall(fix_5[0], [0.999])
					L_GameRuns.tryRaise((bad.get("id") if bad is Dictionary else J.g(bad, "id")))
				c_8 = J.fcall(spied[0], [_f171])
				J.fcall(ok_5[0], [J.mc_includes(c_8, ("raise:" + J.s((ok1.get("id") if ok1 is Dictionary else J.g(ok1, "id"))))), "raise"])
				J.fcall(ok_5[0], [J.mc_includes(c_8, ("rfail:" + J.s((bad.get("id") if bad is Dictionary else J.g(bad, "id"))))), "failed raise"])
				J.fcall(arena_5[0], [[J.fcall(foe_5[0], [])]])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0))
				var _f172 = func():
					L_GameRuns.spawnRoom()
				c_8 = J.fcall(spied[0], [_f172])
				J.fcall(ok_5[0], [J.mc_includes(c_8, ("boss:" + J.s(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "id")))), "a boss room starts"])
			return J.fcall(noLayer[0], [_f164])
		J.fcall(test_5[0], ["Battle effects: hooks fire on strike, crit, siphon, ward, a minion hit, a foe hit, deaths, raises and a boss room", _f163])
		var _f173 = func():
			var _f174 = func():
				J.fcall(setLvl_5[0], [10.0])
				var e_2 = J.fcall(foe_5[0], [])
				var m_10 = J.fcall(mkMinion_5[0], [{}])
				J.fcall(arena_5[0], [[e_2, J.fcall(foe_5[0], [{"hp": 0.0, "dead": true}])]])
				var h_18 = J.fcall(renderAll_5[0], ["fx keys"])
				J.fcall(ok_5[0], [J.mc_includes(h_18, "data-u=\"p\""), "the Necromancer"])
				J.fcall(ok_5[0], [J.mc_includes(h_18, (("data-u=\"m" + J.s((m_10.get("uid") if m_10 is Dictionary else J.g(m_10, "uid")))) + "\"")), "a minion"])
				J.fcall(ok_5[0], [J.mc_includes(h_18, (("data-u=\"" + J.s((e_2.get("id") if e_2 is Dictionary else J.g(e_2, "id")))) + "\"")), "a foe"])
				J.fcall(ok_5[0], [J.mc_includes(h_18, (("data-u=\"" + J.s(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 1.0), "id"))) + "\"")), "a fallen foe keeps its key"])
				J.fcall(eq_5[0], [L_GameRuns.fxKey(m_10), ("m" + J.s((m_10.get("uid") if m_10 is Dictionary else J.g(m_10, "uid"))))])
				J.fcall(eq_5[0], [L_GameRuns.fxKey((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))), "p"])
				J.fcall(eq_5[0], [L_GameRuns.fxKey(null), null])
				var c_9 = J.fcall(corpse_5[0], [])
				J.fcall(raiseScene_5[0], [[c_9], 10.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lastXp", 0.0)
				h_18 = J.fcall(renderAll_5[0], ["fx raise"])
				J.fcall(ok_5[0], [J.mc_includes(h_18, (("data-u=\"" + J.s((c_9.get("id") if c_9 is Dictionary else J.g(c_9, "id")))) + "\"")), "a body on the raise screen"])
				var _f175 = func(spy = null):
					J.fcall(fresh_5[0], [])
					J.fcall(seed__5[0], [4242.0])
					J.fcall(setLvl_5[0], [14.0])
					J.fcall(mkMinion_5[0], [{"lvl": 10.0}])
					J.fcall(mkMinion_5[0], [{"lvl": 10.0, "role": "reaper"}])
					if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
					else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
					L_GameRuns.startRun(1.0)
					if (spy is Array or spy is Dictionary or (spy and spy == spy)):
						var _f176 = func():
							pass
						if L_Fx.FXL is Dictionary: L_Fx.FXL["spy"] = _f176
						else: J.sk(L_Fx.FXL, "spy", _f176)
						pass
					var i_1 = 0.0
					var _first177 = true
					while true:
						if not _first177:
							i_1 = J.n(i_1) + 1.0
							pass
						_first177 = false
						if not ((J.lt(i_1, 30.0) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))):
							break
						L_GameRuns.act(("siphon" if J.eq(J.mod(i_1, 4.0), 1.0) else "strike"))
						pass
					if L_Fx.FXL is Dictionary: L_Fx.FXL["spy"] = null
					else: J.sk(L_Fx.FXL, "spy", null)
					return J.fcall(canon_5[0], [{"run": (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "p": (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "army": (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), "rnd": J.m_random()}])
				var fight = _f175
				J.fcall(eq_5[0], [J.fcall(fight, [true]), J.fcall(fight, [false]), "the same seed gives the same fight with the hooks spied on"])
			return J.fcall(noLayer[0], [_f174])
		J.fcall(test_5[0], ["Battle effects: the cards carry the data-u keys the layer aims at, and hooks never move the numbers", _f173])
		var _f178 = func():
			var _f179 = func():
				J.fcall(setLvl_5[0], [10.0])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				var a_9 = J.fcall(mkMinion_5[0], [{"lvl": 8.0}])
				var b_9 = J.fcall(mkMinion_5[0], [{"lvl": 8.0}])
				var c_10 = J.fcall(mkMinion_5[0], [{"lvl": 8.0}])
				J.fcall(arena_5[0], [[J.fcall(foe_5[0], [])]])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx", {})
				L_GameRuns.hurtAlly(a_9, 4.0)
				L_GameRuns.hurtAlly(b_9, 9.0)
				J.fcall(ok_5[0], [(not J.has_key(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), "undefined")), "no mark lands on an undefined key"])
				J.fcall(eq_5[0], [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), ("m" + J.s((a_9.get("uid") if a_9 is Dictionary else J.g(a_9, "uid"))))), "d"), 4.0])
				J.fcall(eq_5[0], [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), ("m" + J.s((b_9.get("uid") if b_9 is Dictionary else J.g(b_9, "uid"))))), "d"), 9.0])
				J.fcall(ok_5[0], [(not J.t(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), ("m" + J.s((c_10.get("uid") if c_10 is Dictionary else J.g(c_10, "uid"))))))), "the third minion was not hit"])
				var h_19 = J.fcall(renderAll_5[0], ["fx minion marks"])
				var _f180 = func(u_1 = null):
					var i_2 = J.mc_indexOf(h_19, (("data-u=\"m" + J.s((u_1.get("uid") if u_1 is Dictionary else J.g(u_1, "uid")))) + "\""))
					J.fcall(ok_5[0], [J.ge(i_2, 0.0), ("card for " + J.s((u_1.get("uid") if u_1 is Dictionary else J.g(u_1, "uid"))))])
					var st_2 = J.mc_lastIndexOf(h_19, "<div class=\"unit", i_2)
					return J.mc_slice(h_19, st_2, J.mc_indexOf(h_19, "<div class=\"bar\"", i_2))
				var card = _f180
				var A_ = J.fcall(card, [a_9])
				var B = J.fcall(card, [b_9])
				var C = J.fcall(card, [c_10])
				var _t181 = J.mc_includes(A_, "<span class=\"fx neg\">-4</span>")
				J.fcall(ok_5[0], [((not J.mc_includes(A_, "-9<")) if (_t181 is Array or _t181 is Dictionary or (_t181 and _t181 == _t181)) else _t181), "the first minion shows 4"])
				var _t182 = J.mc_includes(B, "<span class=\"fx neg\">-9</span>")
				J.fcall(ok_5[0], [((not J.mc_includes(B, "-4<")) if (_t182 is Array or _t182 is Dictionary or (_t182 and _t182 == _t182)) else _t182), "the second shows 9"])
				var _f183 = func(s = null):
					return J.mc_test(_RE85, s)
				var hit_ = _f183
				var _t184 = J.fcall(hit_, [A_])
				J.fcall(ok_5[0], [(J.fcall(hit_, [B]) if (_t184 is Array or _t184 is Dictionary or (_t184 and _t184 == _t184)) else _t184), "both hurt cards shake"])
				var _t185 = (not J.mc_includes(C, "class=\"fx"))
				J.fcall(ok_5[0], [((not J.t(J.fcall(hit_, [C]))) if (_t185 is Array or _t185 is Dictionary or (_t185 and _t185 == _t185)) else _t185), "the unhurt minion shows no number and no hit"])
			return J.fcall(noLayer[0], [_f179])
		J.fcall(test_5[0], ["Battle effects: each minion card shows its own damage number, and an unhurt one shows none", _f178])
		var _f186 = func():
			if not J.t(NODE_5[0]):
				return null
			var keep_1 = {"st": (L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st")), "tag": (L_Fx.FXL.get("tag") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "tag")), "later": (L_Fx.FXL.get("later") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "later")), "mm": J.g(J.builtin("window"), "matchMedia"), "ce": J.g(J.builtin("document"), "createElement"), "head": J.g(J.builtin("document"), "head"), "fx": (L_Scenes.VIEW.get("fx") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fx")), "calm": (L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm")), "info": J.g(J.builtin("console"), "info")}
			var made_1 = []
			var added = [null]
			added[0] = 0.0
			var _xs187 = J.exc_save()
			var _f188 = func():
				return {"matches": false}
			J.sk(J.builtin("window"), "matchMedia", _f188)
			pass
			if J.exc == null:
				var _f189 = func(t_3 = null):
					var el = {"tag": t_3}
					J.mc_push(made_1, el)
					return el
				J.sk(J.builtin("document"), "createElement", _f189)
				pass
				if J.exc == null:
					var _f190 = func():
						added[0] = J.n(added[0]) + 1.0
					J.sk(J.builtin("document"), "head", {"appendChild": _f190})
					pass
					if J.exc == null:
						var _f191 = func(f = null):
							return J.fcall(f, [])
						if L_Fx.FXL is Dictionary: L_Fx.FXL["later"] = _f191
						else: J.sk(L_Fx.FXL, "later", _f191)
						pass
						if J.exc == null:
							if L_Fx.FXL is Dictionary: L_Fx.FXL["st"] = "off"
							else: J.sk(L_Fx.FXL, "st", "off")
							pass
							if J.exc == null:
								if L_Fx.FXL is Dictionary: L_Fx.FXL["tag"] = false
								else: J.sk(L_Fx.FXL, "tag", false)
								pass
								if J.exc == null:
									var _f192 = func():
										pass
									J.sk(J.builtin("console"), "info", _f192)
									pass
									if J.exc == null:
										if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["calm"] = false
										else: J.sk(L_Scenes.VIEW, "calm", false)
										pass
										if J.exc == null:
											if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = "light"
											else: J.sk(L_Scenes.VIEW, "fx", "light")
											pass
											if J.exc == null:
												J.fcall(ok_5[0], [(not J.t(L_Fx.fxAllowed()))])
												pass
												if J.exc == null:
													L_Fx.fxSync()
													pass
													if J.exc == null:
														J.fcall(eq_5[0], [(L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st")), "off", "Light"])
														pass
														if J.exc == null:
															J.fcall(eq_5[0], [(float(made_1.size()) if made_1 is Array else J.length_(made_1)), 0.0])
															pass
															if J.exc == null:
																if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = "full"
																else: J.sk(L_Scenes.VIEW, "fx", "full")
																pass
																if J.exc == null:
																	if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["calm"] = true
																	else: J.sk(L_Scenes.VIEW, "calm", true)
																	pass
																	if J.exc == null:
																		J.fcall(ok_5[0], [(not J.t(L_Fx.fxAllowed()))])
																		pass
																		if J.exc == null:
																			L_Fx.fxSync()
																			pass
																			if J.exc == null:
																				J.fcall(eq_5[0], [(L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st")), "off", "Reduce motion"])
																				pass
																				if J.exc == null:
																					J.fcall(eq_5[0], [(float(made_1.size()) if made_1 is Array else J.length_(made_1)), 0.0])
																					pass
																					if J.exc == null:
																						if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["calm"] = false
																						else: J.sk(L_Scenes.VIEW, "calm", false)
																						pass
																						if J.exc == null:
																							var _f193 = func():
																								return {"matches": true}
																							J.sk(J.builtin("window"), "matchMedia", _f193)
																							pass
																							if J.exc == null:
																								J.fcall(ok_5[0], [(not J.t(L_Fx.fxAllowed()))])
																								pass
																								if J.exc == null:
																									L_Fx.fxSync()
																									pass
																									if J.exc == null:
																										J.fcall(eq_5[0], [(L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st")), "off", "OS reduced motion"])
																										pass
																										if J.exc == null:
																											J.fcall(eq_5[0], [(float(made_1.size()) if made_1 is Array else J.length_(made_1)), 0.0])
																											pass
																											if J.exc == null:
																												var _f194 = func():
																													return {"matches": false}
																												J.sk(J.builtin("window"), "matchMedia", _f194)
																												pass
																												if J.exc == null:
																													J.fcall(ok_5[0], [L_Fx.fxAllowed(), "Full, calm off, no OS request"])
																													pass
																													if J.exc == null:
																														L_Fx.fxSync()
																														pass
																														if J.exc == null:
																															J.fcall(eq_5[0], [(L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st")), "loading"])
																															pass
																															if J.exc == null:
																																J.fcall(eq_5[0], [(float(made_1.size()) if made_1 is Array else J.length_(made_1)), 1.0])
																																pass
																																if J.exc == null:
																																	J.fcall(eq_5[0], [J.g((made_1[0] if made_1 is Array and made_1.size() > 0 else J.gi(made_1, 0.0)), "tag"), "script"])
																																	pass
																																	if J.exc == null:
																																		J.fcall(eq_5[0], [J.g((made_1[0] if made_1 is Array and made_1.size() > 0 else J.gi(made_1, 0.0)), "src"), "lib/pixi.min.js", "relative path, so it works from disk too"])
																																		pass
																																		if J.exc == null:
																																			J.fcall(eq_5[0], [added[0], 1.0])
																																			pass
																																			if J.exc == null:
																																				L_Fx.fxSync()
																																				pass
																																				if J.exc == null:
																																					J.fcall(eq_5[0], [(float(made_1.size()) if made_1 is Array else J.length_(made_1)), 1.0, "loaded once"])
																																					pass
																																					if J.exc == null:
																																						if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = "light"
																																						else: J.sk(L_Scenes.VIEW, "fx", "light")
																																						pass
																																						if J.exc == null:
																																							L_Fx.fxSync()
																																							pass
																																							if J.exc == null:
																																								J.fcall(eq_5[0], [(L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st")), "off", "switched off while loading"])
																																								pass
																																								if J.exc == null:
																																									J.mcall((made_1[0] if made_1 is Array and made_1.size() > 0 else J.gi(made_1, 0.0)), "onload", [])
																																									pass
																																									if J.exc == null:
																																										J.fcall(eq_5[0], [(L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st")), "off", "a late load does not start it"])
																																										pass
																																										if J.exc == null:
																																											if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = "full"
																																											else: J.sk(L_Scenes.VIEW, "fx", "full")
																																											pass
																																											if J.exc == null:
																																												if L_Fx.FXL is Dictionary: L_Fx.FXL["st"] = "loading"
																																												else: J.sk(L_Fx.FXL, "st", "loading")
																																												pass
																																												if J.exc == null:
																																													J.mcall((made_1[0] if made_1 is Array and made_1.size() > 0 else J.gi(made_1, 0.0)), "onload", [])
																																													pass
																																													if J.exc == null:
																																														J.fcall(eq_5[0], [(L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st")), "failed", "loaded but no PIXI: off, quietly"])
																																														pass
																																														if J.exc == null:
																																															L_Fx.fxSync()
																																															pass
																																															if J.exc == null:
																																																J.fcall(eq_5[0], [(float(made_1.size()) if made_1 is Array else J.length_(made_1)), 1.0, "never retried"])
																																																pass
																																																if J.exc == null:
																																																	if L_Fx.FXL is Dictionary: L_Fx.FXL["st"] = "loading"
																																																	else: J.sk(L_Fx.FXL, "st", "loading")
																																																	pass
																																																	if J.exc == null:
																																																		J.mcall((made_1[0] if made_1 is Array and made_1.size() > 0 else J.gi(made_1, 0.0)), "onerror", [])
																																																		pass
																																																		if J.exc == null:
																																																			J.fcall(eq_5[0], [(L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st")), "failed", "a missing file"])
																																																			pass
																																																			if J.exc == null:
																																																				L_Fx.fxe("strike", (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))
																																																				pass
																																																				if J.exc == null:
																																																					J.fcall(eq_5[0], [J.length_((L_Fx.FXL.get("q") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "q"))), 0.0, "still a no-op"])
																																																					pass
			if L_Fx.FXL is Dictionary: L_Fx.FXL["st"] = (keep_1.get("st") if keep_1 is Dictionary else J.g(keep_1, "st"))
			else: J.sk(L_Fx.FXL, "st", (keep_1.get("st") if keep_1 is Dictionary else J.g(keep_1, "st")))
			if L_Fx.FXL is Dictionary: L_Fx.FXL["tag"] = (keep_1.get("tag") if keep_1 is Dictionary else J.g(keep_1, "tag"))
			else: J.sk(L_Fx.FXL, "tag", (keep_1.get("tag") if keep_1 is Dictionary else J.g(keep_1, "tag")))
			if L_Fx.FXL is Dictionary: L_Fx.FXL["later"] = (keep_1.get("later") if keep_1 is Dictionary else J.g(keep_1, "later"))
			else: J.sk(L_Fx.FXL, "later", (keep_1.get("later") if keep_1 is Dictionary else J.g(keep_1, "later")))
			J.sk(J.builtin("window"), "matchMedia", (keep_1.get("mm") if keep_1 is Dictionary else J.g(keep_1, "mm")))
			J.sk(J.builtin("document"), "createElement", (keep_1.get("ce") if keep_1 is Dictionary else J.g(keep_1, "ce")))
			J.sk(J.builtin("document"), "head", (keep_1.get("head") if keep_1 is Dictionary else J.g(keep_1, "head")))
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = (keep_1.get("fx") if keep_1 is Dictionary else J.g(keep_1, "fx"))
			else: J.sk(L_Scenes.VIEW, "fx", (keep_1.get("fx") if keep_1 is Dictionary else J.g(keep_1, "fx")))
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["calm"] = (keep_1.get("calm") if keep_1 is Dictionary else J.g(keep_1, "calm"))
			else: J.sk(L_Scenes.VIEW, "calm", (keep_1.get("calm") if keep_1 is Dictionary else J.g(keep_1, "calm")))
			J.sk(J.builtin("console"), "info", (keep_1.get("info") if keep_1 is Dictionary else J.g(keep_1, "info")))
			if ((keep_1.get("ce") if keep_1 is Dictionary else J.g(keep_1, "ce")) == null):
				J.del(J.builtin("document"), "createElement")
				pass
			if ((keep_1.get("head") if keep_1 is Dictionary else J.g(keep_1, "head")) == null):
				J.del(J.builtin("document"), "head")
				pass
			J.exc_restore(_xs187)
		J.fcall(test_5[0], ["Battle effects: Light, Reduce motion and the OS reduced-motion setting keep the library from loading", _f186])
		var _f195 = func():
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = "auto"
			else: J.sk(L_Scenes.VIEW, "fx", "auto")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			var h_20 = J.fcall(renderAll_5[0], ["fx setting"])
			J.fcall(ok_5[0], [J.mc_test(_RE86, h_20)])
			var en = "Light uses simpler icon shading and still backgrounds, for phones. Full also draws battle effects. Auto picks Light shading on small or slow devices and keeps battle effects unless the device is slow"
			for t_4 in J.iter([(J.s(en) + " (now: Full)."), (J.s(en) + " (now: Light)."), (J.s(en) + ".")]):
				J.fcall(ok_5[0], [J.mc_test(_RE87, L_UiView.trText(t_4)), ("Turkish: " + J.s(t_4))])
				pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = "auto"
			else: J.sk(L_Scenes.VIEW, "fx", "auto")
		J.fcall(test_5[0], ["Battle effects: the Effects setting says Full draws them, in Turkish too", _f195])
		var _f196 = func():
			var _f197 = func():
				var _f198 = func():
					J.fcall(setLvl_5[0], [10.0])
					J.fcall(arena_5[0], [[J.fcall(foe_5[0], []), J.fcall(foe_5[0], [])]])
					var i_3 = 0.0
					var _first199 = true
					while true:
						if not _first199:
							i_3 = J.n(i_3) + 1.0
							pass
						_first199 = false
						if not (J.lt(i_3, 6.0)):
							break
						J.fcall(L_GameRuns.log_, [("line " + J.s(i_3))])
						pass
					J.fcall(ok_5[0], [(not J.t(L_Fx.stageOn())), "no stage without the layer"])
					var h_21 = J.fcall(renderAll_5[0], ["stage off"])
					var _t200 = (not J.mc_includes(h_21, " staged"))
					J.fcall(ok_5[0], [((not J.mc_includes(h_21, "class=\"stage\"")) if (_t200 is Array or _t200 is Dictionary or (_t200 and _t200 == _t200)) else _t200), "no stage, no strip"])
					J.fcall(ok_5[0], [(not J.mc_includes(h_21, "data-a=\"logall\"")), "no log toggle"])
					var _t201 = J.mc_includes(h_21, "line 0")
					J.fcall(ok_5[0], [(J.mc_includes(h_21, "line 5") if (_t201 is Array or _t201 is Dictionary or (_t201 and _t201 == _t201)) else _t201), "every line"])
				return J.fcall(noLayer[0], [_f198])
			var _f202 = func():
				J.fcall(setLvl_5[0], [10.0])
				J.fcall(arena_5[0], [[J.fcall(foe_5[0], [])]])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log", [])
				var i_4 = 0.0
				var _first203 = true
				while true:
					if not _first203:
						i_4 = J.n(i_4) + 1.0
						pass
					_first203 = false
					if not (J.lt(i_4, 6.0)):
						break
					J.fcall(L_GameRuns.log_, [("line " + J.s(i_4))])
					pass
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["logAll"] = false
				else: J.sk(L_UiIcons.ui, "logAll", false)
				var h_22 = L_UiScreens.logHTML(true)
				var _t204 = J.mc_match(h_22, J.re("<li", "g"))
				J.fcall(eq_5[0], [J.length_((_t204 if (_t204 is Array or _t204 is Dictionary or (_t204 and _t204 == _t204)) else [])), 3.0, "three lines"])
				var _t205 = J.mc_includes(h_22, "line 5")
				J.fcall(ok_5[0], [((not J.mc_includes(h_22, "line 2<")) if (_t205 is Array or _t205 is Dictionary or (_t205 and _t205 == _t205)) else _t205), "the newest first"])
				var _t206 = J.mc_includes(h_22, "data-a=\"logall\"")
				var _t207 = (J.mc_includes(h_22, "aria-expanded=\"false\"") if (_t206 is Array or _t206 is Dictionary or (_t206 and _t206 == _t206)) else _t206)
				J.fcall(ok_5[0], [(J.mc_includes(h_22, "Show the full log") if (_t207 is Array or _t207 is Dictionary or (_t207 and _t207 == _t207)) else _t207), "a toggle"])
				J.mcall(L_UiInput.ACTIONS, "logall", [])
				h_22 = L_UiScreens.logHTML(true)
				var _t208 = J.mc_match(h_22, J.re("<li", "g"))
				J.fcall(eq_5[0], [J.length_((_t208 if (_t208 is Array or _t208 is Dictionary or (_t208 and _t208 == _t208)) else [])), 6.0, "opened"])
				var _t209 = J.mc_includes(h_22, "aria-expanded=\"true\"")
				J.fcall(ok_5[0], [(J.mc_includes(h_22, "Show fewer lines") if (_t209 is Array or _t209 is Dictionary or (_t209 and _t209 == _t209)) else _t209)])
				J.mcall(L_UiInput.ACTIONS, "logall", [])
				J.fcall(ok_5[0], [(not J.t((L_UiIcons.ui.get("logAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "logAll")))), "closes again"])
				J.fcall(ok_5[0], [(not J.mc_includes(L_UiScreens.logHTML(), "logall")), "the long log has no toggle"])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log", J.mc_slice(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), 0.0, 2.0))
				J.fcall(ok_5[0], [(not J.mc_includes(L_UiScreens.logHTML(true), "logall")), "two lines need no toggle"])
				for k_11 in J.iter(["Show the full log", "Show fewer lines"]):
					J.fcall(ok_5[0], [J.mc_has(L_Tr.TR_DICT, k_11), ("Turkish: " + J.s(k_11))])
					pass
			return J.fcall(J.get_global("steps"), [["off in Node, so the battle keeps its cards and the full log", _f197], ["the short log shows the newest three lines and a toggle that opens the rest", _f202]])
		J.fcall(test_5[0], ["Battle stage: off in Node, so the battle keeps its cards and the full log; the short log shows the newest three lines and a toggle that opens the rest", _f196])
		var _f210 = func():
			J.fcall(setLvl_5[0], [10.0])
			var a_10 = J.fcall(foe_5[0], [])
			var b_10 = J.fcall(foe_5[0], [])
			var c_11 = J.fcall(foe_5[0], [{"hp": 0.0, "dead": true}])
			J.fcall(arena_5[0], [[a_10, b_10, c_11]])
			var A__1 = J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "id")
			var B_1 = J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 1.0), "id")
			var C_1 = J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 2.0), "id")
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target", A__1)
			J.fcall(ok_5[0], [L_UiScreens.stageTap(B_1), "a living foe"])
			J.fcall(eq_5[0], [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"), B_1, "targeted"])
			J.fcall(ok_5[0], [(not J.t(L_UiScreens.stageTap(C_1))), "a fallen foe"])
			J.fcall(ok_5[0], [(not J.t(L_UiScreens.stageTap("nobody"))), "no such foe"])
			J.fcall(eq_5[0], [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"), B_1, "the target stays"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = 5.0
			else: J.sk(L_UiIcons.ui, "confirm", 5.0)
			L_UiScreens.stageTap(A__1)
			J.fcall(eq_5[0], [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"), A__1])
			J.fcall(eq_5[0], [(L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), null, "a pending confirm is dropped, as any click does"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_5[0], [(not J.t(L_UiScreens.stageTap(B_1))), "only in battle"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
		J.fcall(test_5[0], ["Battle stage: clicking a foe on the stage targets it like its card, and dead or unknown foes are ignored", _f210])
		var _f211 = func():
			J.fcall(setLvl_5[0], [10.0])
			J.fcall(arena_5[0], [[J.fcall(foe_5[0], []), J.fcall(foe_5[0], [])]])
			var i_5 = 0.0
			var _first212 = true
			while true:
				if not _first212:
					i_5 = J.n(i_5) + 1.0
					pass
				_first212 = false
				if not (J.lt(i_5, 6.0)):
					break
				J.fcall(L_GameRuns.log_, [("line " + J.s(i_5))])
				pass
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["logAll"] = false
			else: J.sk(L_UiIcons.ui, "logAll", false)
			var ok0 = (L_Fx.FXS.get("ok") if L_Fx.FXS is Dictionary else J.g(L_Fx.FXS, "ok"))
			var st_3 = (L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st"))
			var fx = (L_Scenes.VIEW.get("fx") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fx"))
			if L_Fx.FXS is Dictionary: L_Fx.FXS["ok"] = true
			else: J.sk(L_Fx.FXS, "ok", true)
			if L_Fx.FXL is Dictionary: L_Fx.FXL["st"] = "ready"
			else: J.sk(L_Fx.FXL, "st", "ready")
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = "full"
			else: J.sk(L_Scenes.VIEW, "fx", "full")
			var _xs213 = J.exc_save()
			if not J.t(L_Fx.fxAllowed()):
				var _rv214 = null
				if L_Fx.FXS is Dictionary: L_Fx.FXS["ok"] = ok0
				else: J.sk(L_Fx.FXS, "ok", ok0)
				if L_Fx.FXL is Dictionary: L_Fx.FXL["st"] = st_3
				else: J.sk(L_Fx.FXL, "st", st_3)
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = fx
				else: J.sk(L_Scenes.VIEW, "fx", fx)
				return _rv214
			pass
			if J.exc == null:
				var h_23 = L_UiScreens.battleHTML()
				pass
				if J.exc == null:
					J.fcall(ok_5[0], [J.mc_includes(h_23, "<section class=\"win staged\""), "the strip"])
					pass
					if J.exc == null:
						J.fcall(ok_5[0], [J.mc_test(_RE88, h_23), "the stage host"])
						pass
						if J.exc == null:
							for e_3 in J.iter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")):
								J.fcall(ok_5[0], [J.mc_includes(h_23, (("data-a=\"target\" data-k=\"" + J.s((e_3.get("id") if e_3 is Dictionary else J.g(e_3, "id")))) + "\"")), ("a target button for " + J.s((e_3.get("id") if e_3 is Dictionary else J.g(e_3, "id"))))])
								pass
							pass
							if J.exc == null:
								var _t215 = J.mc_match(h_23, J.re("<div class=\"strip\" role=\"group\"", "g"))
								J.fcall(eq_5[0], [J.length_((_t215 if (_t215 is Array or _t215 is Dictionary or (_t215 and _t215 == _t215)) else [])), 2.0, "one strip per side"])
								pass
								if J.exc == null:
									J.fcall(ok_5[0], [(not J.mc_includes(h_23, "class=\"row")), "no card rows"])
									pass
									if J.exc == null:
										J.fcall(ok_5[0], [J.mc_test(_RE89, h_23), "foe chips are the target buttons"])
										pass
										if J.exc == null:
											var _t216 = J.mc_includes(h_23, "<div class=\"sr-only\">")
											J.fcall(ok_5[0], [(J.mc_includes(h_23, "class=\"intent") if (_t216 is Array or _t216 is Dictionary or (_t216 and _t216 == _t216)) else _t216), "the intent text stays for screen readers"])
											pass
											if J.exc == null:
												J.fcall(ok_5[0], [J.mc_includes(h_23, "class=\"c-i i-"), "an intent glyph"])
												pass
												if J.exc == null:
													J.fcall(ok_5[0], [J.mc_includes(h_23, "data-u=\"p\""), "your chip"])
													pass
													if J.exc == null:
														J.fcall(ok_5[0], [J.mc_includes(h_23, "data-a=\"logall\""), "the short log"])
														pass
			if L_Fx.FXS is Dictionary: L_Fx.FXS["ok"] = ok0
			else: J.sk(L_Fx.FXS, "ok", ok0)
			if L_Fx.FXL is Dictionary: L_Fx.FXL["st"] = st_3
			else: J.sk(L_Fx.FXL, "st", st_3)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = fx
			else: J.sk(L_Scenes.VIEW, "fx", fx)
			J.exc_restore(_xs213)
			J.fcall(ok_5[0], [(not J.mc_includes(L_UiScreens.battleHTML(), "staged")), "and back to cards"])
			var u_2 = J.fcall(foe_5[0], [])
			if u_2 is Dictionary: u_2["dots"] = {"poison": {"d": 3.0, "t": 2.0}}
			else: J.sk(u_2, "dots", {"poison": {"d": 3.0, "t": 2.0}})
			if u_2 is Dictionary: u_2["st"] = {"hasted": 1.0}
			else: J.sk(u_2, "st", {"hasted": 1.0})
			J.fcall(eq_5[0], [J.length_(L_Fx.fxStatus(u_2)), 2.0, "a colour per status"])
			if u_2 is Dictionary: u_2["hp"] = 0.0
			else: J.sk(u_2, "hp", 0.0)
			J.fcall(eq_5[0], [J.length_(L_Fx.fxStatus(u_2)), 0.0, "none on the dead"])
		J.fcall(test_5[0], ["Battle stage: with the stage on, the cards fold into a strip that keeps targets, intents and the short log", _f211])
		var _f217 = func():
			var _f218 = func():
				J.fcall(setLvl_5[0], [30.0])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.fcall(mkMinion_5[0], [{"role": "vanguard", "lvl": 20.0}])
				J.fcall(mkMinion_5[0], [{"role": "striker", "lvl": 20.0}])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "spear", 1.0)
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "reap", 1.0)
				if L_GameData.S is Dictionary: L_GameData.S["belt"] = {"hp": 2.0, "mp": 1.0}
				else: J.sk(L_GameData.S, "belt", {"hp": 2.0, "mp": 1.0})
				J.fcall(arena_5[0], [[J.fcall(foe_5[0], []), J.fcall(foe_5[0], [])]])
				var h_24 = J.fcall(renderAll_5[0], ["command book"])
				J.fcall(ok_5[0], [J.mc_test(_RE90, h_24), "the stage column, then the command column"])
				var _f219 = func(m_11 = null):
					return (m_11[1] if m_11 is Array and m_11.size() > 1 else J.gi(m_11, 1.0))
				var rub = J.mc_map(J.concat_all([J.to_array(J.mc_matchAll(h_24, J.re("<p class=\"rub\">([^<]+)<\\/p>", "g")))]), _f219)
				J.fcall(eq_5[0], [J.mc_join(rub), "Actions,Skills,Orders,Potions", "rubrics in order"])
				var _f220 = func(k_12 = null):
					return J.mc_indexOf(h_24, (("data-k=\"" + J.s(k_12)) + "\""))
				var at = _f220
				for _it221 in J.iter([["strike", "1"], ["siphon", "2"], ["ward", "3"], ["sk:spear", "4"], ["sk:reap", "5"], ["pot:hp", J.g((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "key")], ["pot:mp", J.g((L_GameSkillsMarket.POTIONS.get("mp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "mp")), "key")], ["vanguard", "Z"], ["striker", "X"], ["guard", "G"]]):
					var k_13 = (_it221[0] if _it221 is Array and _it221.size() > 0 else J.gi(_it221, 0.0))
					var key_2 = (_it221[1] if _it221 is Array and _it221.size() > 1 else J.gi(_it221, 1.0))
					var i_6 = J.fcall(at, [k_13])
					J.fcall(ok_5[0], [J.gt(i_6, 0.0), (J.s(k_13) + " is there")])
					J.fcall(ok_5[0], [J.mc_includes(J.mc_slice(h_24, i_6, J.mc_indexOf(h_24, "</button>", i_6)), (("<kbd>" + J.s(key_2)) + "</kbd>")), ((J.s(k_13) + " shows its key ") + J.s(key_2))])
					pass
				J.fcall(ok_5[0], [J.mc_includes(h_24, "data-a=\"flee\""), "Flee"])
				var _t222 = J.lt(J.fcall(at, ["strike"]), J.fcall(at, ["sk:spear"]))
				var _t223 = (J.lt(J.fcall(at, ["sk:spear"]), J.fcall(at, ["vanguard"])) if (_t222 is Array or _t222 is Dictionary or (_t222 and _t222 == _t222)) else _t222)
				J.fcall(ok_5[0], [(J.lt(J.fcall(at, ["vanguard"]), J.fcall(at, ["pot:hp"])) if (_t223 is Array or _t223 is Dictionary or (_t223 and _t223 == _t223)) else _t223), "Actions, Skills, Orders, Potions"])
				J.fcall(ok_5[0], [(J.mc_indexOf(h_24, "class=\"log") > J.mc_indexOf(h_24, "class=\"bat-cmd\"")), "the log sits under the commands"])
				for k_14 in J.iter(["Actions", "Skills", "Orders", "Potions"]):
					J.fcall(ok_5[0], [J.mc_has(L_Tr.TR_DICT, k_14), ("Turkish: " + J.s(k_14))])
					pass
				if L_GameData.S is Dictionary: L_GameData.S["belt"] = {"hp": 0.0, "mp": 0.0}
				else: J.sk(L_GameData.S, "belt", {"hp": 0.0, "mp": 0.0})
				J.fcall(ok_5[0], [(not J.mc_includes(J.fcall(renderAll_5[0], ["no potions"]), ">Potions<")), "an empty group has no rubric"])
			return J.fcall(noLayer[0], [_f218])
		J.fcall(test_5[0], ["Battle command book: every action keeps its data-a, key and order, grouped under Actions, Skills, Orders and Potions", _f217])
		var _f224 = func():
			var w_1 = J.g(J.builtin("window"), "innerWidth")
			var fx_1 = (L_Scenes.VIEW.get("fx") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fx"))
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = "auto"
			else: J.sk(L_Scenes.VIEW, "fx", "auto")
			J.sk(J.builtin("window"), "innerWidth", 375.0)
			var _xs225 = J.exc_save()
			J.fcall(ok_5[0], [L_Scenes.fxLight(), "the icon shading still goes Light"])
			pass
			if J.exc == null:
				if ((not J.t(L_Fx.fxWeak()) and not J.t(L_Fx.fxReduced())) and not J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm")))):
					J.fcall(ok_5[0], [L_Fx.fxAllowed(), "battle effects stay on"])
					pass
				pass
				if J.exc == null:
					if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = "light"
					else: J.sk(L_Scenes.VIEW, "fx", "light")
					pass
					if J.exc == null:
						J.fcall(ok_5[0], [(not J.t(L_Fx.fxAllowed())), "Light turns them off"])
						pass
						if J.exc == null:
							if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = "full"
							else: J.sk(L_Scenes.VIEW, "fx", "full")
							pass
							if J.exc == null:
								if (not J.t(L_Fx.fxReduced()) and not J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm")))):
									J.fcall(ok_5[0], [L_Fx.fxAllowed(), "Full keeps them"])
									pass
								pass
			J.sk(J.builtin("window"), "innerWidth", w_1)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = fx_1
			else: J.sk(L_Scenes.VIEW, "fx", fx_1)
			J.exc_restore(_xs225)
		J.fcall(test_5[0], ["Battle stage: Auto keeps the effects (and the stage) on a phone, unless the device is weak or asks for less motion", _f224])
		var _f226 = func():
			var _f227 = func():
				J.fcall(setLvl_5[0], [4.0])
				var r_1 = J.fcall(raiseScene_5[0], [[J.fcall(corpse_5[0], [{}]), J.fcall(corpse_5[0], [{}]), J.fcall(corpse_5[0], [{}])], 4.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 100.0)
				var _d228 = (r_1.get("corpses") if r_1 is Dictionary else J.g(r_1, "corpses"))
				var a_11 = (_d228[0] if _d228 is Array and _d228.size() > 0 else J.gi(_d228, 0.0))
				var b_11 = (_d228[1] if _d228 is Array and _d228.size() > 1 else J.gi(_d228, 1.0))
				var c_12 = (_d228[2] if _d228 is Array and _d228.size() > 2 else J.gi(_d228, 2.0))
				J.fcall(fix_5[0], [0.0])
				J.fcall(ok_5[0], [L_UiScreens.stageRaise((a_11.get("id") if a_11 is Dictionary else J.g(a_11, "id"))), "a body"])
				J.fcall(ok_5[0], [(J.eq((a_11.get("result") if a_11 is Dictionary else J.g(a_11, "result")), "raised") if J.t((a_11.get("tried") if a_11 is Dictionary else J.g(a_11, "tried"))) else (a_11.get("tried") if a_11 is Dictionary else J.g(a_11, "tried"))), "raised"])
				J.fcall(ok_5[0], [(not J.t(L_UiScreens.stageRaise((a_11.get("id") if a_11 is Dictionary else J.g(a_11, "id"))))), "tried already"])
				J.fcall(ok_5[0], [(not J.t(L_UiScreens.stageRaise("nobody"))), "no such body"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = 5.0
				else: J.sk(L_UiIcons.ui, "confirm", 5.0)
				J.fcall(fix_5[0], [0.99])
				L_UiScreens.stageRaise((b_11.get("id") if b_11 is Dictionary else J.g(b_11, "id")))
				J.fcall(eq_5[0], [(b_11.get("result") if b_11 is Dictionary else J.g(b_11, "result")), "failed", "the odds still decide"])
				J.fcall(eq_5[0], [(L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), null, "a pending confirm is dropped"])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}]))
				while J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()):
					J.fcall(mkMinion_5[0], [{}])
					pass
				var n_4 = J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))
				J.fcall(fix_5[0], [0.0])
				J.fcall(ok_5[0], [L_UiScreens.stageRaise((c_12.get("id") if c_12 is Dictionary else J.g(c_12, "id")))])
				J.fcall(eq_5[0], [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), J.add(n_4, 1.0), "into the Reserve"])
				J.fcall(ok_5[0], [(c_12.get("res") if c_12 is Dictionary else J.g(c_12, "res"))])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.mc_push((r_1.get("corpses") if r_1 is Dictionary else J.g(r_1, "corpses")), J.fcall(corpse_5[0], [{}]))
				J.fcall(ok_5[0], [(not J.t(L_UiScreens.stageRaise(J.g(J.gi((r_1.get("corpses") if r_1 is Dictionary else J.g(r_1, "corpses")), 3.0), "id")))), "only on the raise screen"])
			var _f229 = func():
				J.fcall(setLvl_5[0], [4.0])
				var r_2 = J.fcall(raiseScene_5[0], [[J.fcall(corpse_5[0], [{}]), J.fcall(corpse_5[0], [{}])], 4.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 100.0)
				if L_GameData.S is Dictionary: L_GameData.S["salts"] = 2.0
				else: J.sk(L_GameData.S, "salts", 2.0)
				J.fcall(ok_5[0], [(not J.mc_includes(L_UiScreens.raiseHTML(), "class=\"stage")), "no stage without the layer"])
				J.fcall(ok_5[0], [J.mc_includes(L_UiScreens.raiseHTML(), "<div class=\"corpses\">")])
				var ok0_1 = (L_Fx.FXS.get("ok") if L_Fx.FXS is Dictionary else J.g(L_Fx.FXS, "ok"))
				var st_4 = (L_Fx.FXL.get("st") if L_Fx.FXL is Dictionary else J.g(L_Fx.FXL, "st"))
				var fx_2 = (L_Scenes.VIEW.get("fx") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fx"))
				if L_Fx.FXS is Dictionary: L_Fx.FXS["ok"] = true
				else: J.sk(L_Fx.FXS, "ok", true)
				if L_Fx.FXL is Dictionary: L_Fx.FXL["st"] = "ready"
				else: J.sk(L_Fx.FXL, "st", "ready")
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = "full"
				else: J.sk(L_Scenes.VIEW, "fx", "full")
				var _xs230 = J.exc_save()
				if not J.t(L_Fx.fxAllowed()):
					var _rv231 = null
					if L_Fx.FXS is Dictionary: L_Fx.FXS["ok"] = ok0_1
					else: J.sk(L_Fx.FXS, "ok", ok0_1)
					if L_Fx.FXL is Dictionary: L_Fx.FXL["st"] = st_4
					else: J.sk(L_Fx.FXL, "st", st_4)
					if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = fx_2
					else: J.sk(L_Scenes.VIEW, "fx", fx_2)
					return _rv231
				pass
				if J.exc == null:
					var h_25 = L_UiScreens.raiseHTML()
					pass
					if J.exc == null:
						J.fcall(ok_5[0], [J.mc_test(_RE91, h_25), "the stage host"])
						pass
						if J.exc == null:
							J.fcall(ok_5[0], [J.mc_includes(h_25, "<div class=\"corpses staged\">"), "the compact strip"])
							pass
							if J.exc == null:
								for c_13 in J.iter((r_2.get("corpses") if r_2 is Dictionary else J.g(r_2, "corpses"))):
									J.fcall(ok_5[0], [J.mc_includes(h_25, (("data-a=\"raise\" data-k=\"" + J.s((c_13.get("id") if c_13 is Dictionary else J.g(c_13, "id")))) + "\"")), ("Raise " + J.s((c_13.get("id") if c_13 is Dictionary else J.g(c_13, "id"))))])
									J.fcall(ok_5[0], [J.mc_includes(h_25, (("data-a=\"raisesalt\" data-k=\"" + J.s((c_13.get("id") if c_13 is Dictionary else J.g(c_13, "id")))) + "\"")), ("With salts " + J.s((c_13.get("id") if c_13 is Dictionary else J.g(c_13, "id"))))])
									pass
								pass
								if J.exc == null:
									J.fcall(ok_5[0], [J.mc_includes(h_25, "data-a=\"raisebest\""), "Raise the best (Space)"])
									pass
									if J.exc == null:
										if r_2 is Dictionary: r_2["corpses"] = []
										else: J.sk(r_2, "corpses", [])
										pass
										if J.exc == null:
											J.fcall(ok_5[0], [(not J.mc_includes(L_UiScreens.raiseHTML(), "class=\"stage")), "no bodies, no stage"])
											pass
				if L_Fx.FXS is Dictionary: L_Fx.FXS["ok"] = ok0_1
				else: J.sk(L_Fx.FXS, "ok", ok0_1)
				if L_Fx.FXL is Dictionary: L_Fx.FXL["st"] = st_4
				else: J.sk(L_Fx.FXL, "st", st_4)
				if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["fx"] = fx_2
				else: J.sk(L_Scenes.VIEW, "fx", fx_2)
				J.exc_restore(_xs230)
			return J.fcall(J.get_global("steps"), [["clicking a body raises it like its card, into the Reserve when the army is full; tried or unknown bodies are ignored", _f227], ["with the stage on, the bodies get a stage and the cards a compact strip that keeps Raise and With salts", _f229]])
		J.fcall(test_5[0], ["Raise stage: clicking a body raises it like its card, into the Reserve when the army is full; tried or unknown bodies are ignored (and 1 more)", _f226])
		var _f232 = func():
			J.fcall(setLvl_5[0], [4.0])
			var r_3 = J.fcall(raiseScene_5[0], [[], 4.0])
			var _o233 = L_GameData.S
			var _t234 = J.n((_o233.get("uid") if _o233 is Dictionary else J.g(_o233, "uid")))
			if _o233 is Dictionary: _o233["uid"] = _t234 + 1.0
			else: J.sk(_o233, "uid", _t234 + 1.0)
			var it_2 = {"u": (_t234 + 1.0), "id": "1-wa"}
			J.mc_push((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), it_2)
			if r_3 is Dictionary: r_3["spoils"] = [(it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u"))]
			else: J.sk(r_3, "spoils", [(it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u"))])
			if r_3 is Dictionary: r_3["lastGold"] = 57.0
			else: J.sk(r_3, "lastGold", 57.0)
			if r_3 is Dictionary: r_3["lastTroph"] = {}
			else: J.sk(r_3, "lastTroph", {})
			var h_26 = L_UiScreens.spoilsHTML()
			J.fcall(ok_5[0], [J.mc_test(_RE92, h_26), "the row"])
			J.fcall(ok_5[0], [J.mc_includes(h_26, "<b class=\"gold-up\" data-n=\"57\">57</b>"), "the gold"])
			J.fcall(ok_5[0], [J.mc_includes(h_26, (("class=\"lf-i t" + J.s(J.g(J.gi(L_GameData.ITEM, "1-wa"), "tier"))) + "\"")), "the item, by tier"])
			J.fcall(ok_5[0], [J.mc_test(_RE93, h_26), "the bag and its count"])
			var _t235 = J.mc_includes(h_26, "Spoils from this room")
			J.fcall(ok_5[0], [(J.mc_includes(h_26, "data-a=\"equip\"") if (_t235 is Array or _t235 is Dictionary or (_t235 and _t235 == _t235)) else _t235), "the cards stay"])
			J.fcall(ok_5[0], [J.mc_includes(h_26, "Gold and trophies"), "the text line stays"])
			if r_3 is Dictionary: r_3["spoils"] = []
			else: J.sk(r_3, "spoils", [])
			if r_3 is Dictionary: r_3["lastGold"] = 0.0
			else: J.sk(r_3, "lastGold", 0.0)
			J.fcall(ok_5[0], [(not J.mc_includes(L_UiScreens.spoilsHTML(), "loot-fly")), "nothing won, no row"])
		J.fcall(test_5[0], ["Spoils: the loot row shows item icons by rarity, the gold to count up and a bag mark, hidden from screen readers; the text stays", _f232])
		var _f236 = func():
			J.fcall(setLvl_5[0], [1.0])
			J.set_len(L_GamePlayer.MOMENTS, 0.0)
			L_GamePlayer.addXp(J.fcall(L_GameData.need, [1.0]))
			var _f237 = func(x_8 = null):
				return J.mc_test(_RE77, (x_8.get("t") if x_8 is Dictionary else J.g(x_8, "t")))
			var m_12 = J.mc_find(L_GamePlayer.MOMENTS, _f237)
			J.fcall(ok_5[0], [(J.eq((m_12.get("k") if m_12 is Dictionary else J.g(m_12, "k")), "lvl") if (m_12 is Array or m_12 is Dictionary or (m_12 and m_12 == m_12)) else m_12), "level-up banner"])
			var h_27 = J.fcall(renderAll_5[0], ["lvl banner"])
			J.fcall(ok_5[0], [J.mc_includes(h_27, "class=\"moment gold big lvl\""), "drawn big"])
			J.set_len(L_GamePlayer.MOMENTS, 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "raised", 1.0)
			L_GamePlayer.checkTitles()
			var _f238 = func(x_9 = null):
				return J.mc_test(_RE94, (x_9.get("t") if x_9 is Dictionary else J.g(x_9, "t")))
			var t_5 = J.mc_find(L_GamePlayer.MOMENTS, _f238)
			J.fcall(ok_5[0], [(J.eq((t_5.get("k") if t_5 is Dictionary else J.g(t_5, "k")), "title") if (t_5 is Array or t_5 is Dictionary or (t_5 and t_5 == t_5)) else t_5), "title banner"])
			J.set_len(L_GamePlayer.MOMENTS, 0.0)
			L_GamePlayer.moment("Grace", "gold")
			J.fcall(ok_5[0], [(not J.t(J.g((L_GamePlayer.MOMENTS[0] if L_GamePlayer.MOMENTS is Array and L_GamePlayer.MOMENTS.size() > 0 else J.gi(L_GamePlayer.MOMENTS, 0.0)), "k")))])
			h_27 = J.fcall(renderAll_5[0], ["small"])
			J.fcall(ok_5[0], [J.mc_includes(h_27, "class=\"moment gold\""), "a plain moment"])
		J.fcall(test_5[0], ["Moments: a level-up and a new title are queued as big framed banners; other moments stay small", _f236])
	J.fcall(_f152, [])
	var _f239 = func():
		var _d240 = J.g(J.builtin("window"), "LOTD_T")
		var test_6 = (_d240.get("test") if _d240 is Dictionary else J.g(_d240, "test"))
		var ok_6 = (_d240.get("ok") if _d240 is Dictionary else J.g(_d240, "ok"))
		var eq_6 = (_d240.get("eq") if _d240 is Dictionary else J.g(_d240, "eq"))
		var _fix_6 = (_d240.get("fix") if _d240 is Dictionary else J.g(_d240, "fix"))
		var fresh_6 = (_d240.get("fresh") if _d240 is Dictionary else J.g(_d240, "fresh"))
		var _setLvl_6 = (_d240.get("setLvl") if _d240 is Dictionary else J.g(_d240, "setLvl"))
		var foe_6 = (_d240.get("foe") if _d240 is Dictionary else J.g(_d240, "foe"))
		var arena_6 = (_d240.get("arena") if _d240 is Dictionary else J.g(_d240, "arena"))
		var mkMinion_6 = (_d240.get("mkMinion") if _d240 is Dictionary else J.g(_d240, "mkMinion"))
		var _give_5 = (_d240.get("give") if _d240 is Dictionary else J.g(_d240, "give"))
		var renderAll_6 = (_d240.get("renderAll") if _d240 is Dictionary else J.g(_d240, "renderAll"))
		var _cdx_5 = (_d240.get("cdx") if _d240 is Dictionary else J.g(_d240, "cdx"))
		var bossFight_5 = (_d240.get("bossFight") if _d240 is Dictionary else J.g(_d240, "bossFight"))
		var _f241 = func(s_1 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs242 = J.exc_save()
			var _rv243 = L_UiView.trText(s_1)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv243
		var _tr = _f241
		var spy_1 = [null]
		var _f244 = func(f_1 = null):
			var c_14 = []
			var _f245 = func(k_15 = null, key_3 = null, o_1 = null):
				return J.mc_push(c_14, {"k": k_15, "key": key_3, "o": o_1})
			if L_Fx.FXL is Dictionary: L_Fx.FXL["spy"] = _f245
			else: J.sk(L_Fx.FXL, "spy", _f245)
			var _xs246 = J.exc_save()
			J.fcall(f_1, [])
			pass
			if L_Fx.FXL is Dictionary: L_Fx.FXL["spy"] = null
			else: J.sk(L_Fx.FXL, "spy", null)
			J.exc_restore(_xs246)
			return c_14
		spy_1[0] = _f244
		var _f247 = func():
			for t_6 in J.iter(L_GameData.DT_IDS):
				var _t248 = (J.mc_test(_RE95, J.g(J.gi(L_FxCues.DT_FX, t_6), "c")) if J.t(J.gi(L_FxCues.DT_FX, t_6)) else J.gi(L_FxCues.DT_FX, t_6))
				var _t249 = (J.eq(J.g(J.gi(L_FxCues.DT_FX, t_6), "x"), J.parse_int(J.mc_slice(J.g(J.gi(L_FxCues.DT_FX, t_6), "c"), 1.0), 16.0)) if (_t248 is Array or _t248 is Dictionary or (_t248 and _t248 == _t248)) else _t248)
				J.fcall(ok_6, [(J.length_(J.g(J.gi(L_FxCues.DT_FX, t_6), "g")) if (_t249 is Array or _t249 is Dictionary or (_t249 and _t249 == _t249)) else _t249), ("type " + J.s(t_6))])
				J.fcall(ok_6, [J.mc_test(_RE96, L_FxCues.dtGlyph(t_6))])
				pass
			var _f250 = func(t_7 = null):
				return J.g(J.gi(L_FxCues.DT_FX, t_7), "fx")
			var fx_3 = J.new_obj("Set", [J.mc_map(L_GameData.DT_IDS, _f250)])
			J.fcall(eq_6, [(fx_3.get("size") if fx_3 is Dictionary else J.g(fx_3, "size")), 5.0, "five different bursts"])
			for k_16 in J.iter(L_GameKits.KIT_IDS):
				var _f251 = func(p = null):
					var _f252 = func(v = null):
						return (J.le(v, 10.0) if J.t(J.ge(v, 0.0)) else J.ge(v, 0.0))
					var _t253 = (J.eq(J.mod((float(p.size()) if p is Array else J.length_(p)), 2.0), 0.0) if J.t(((float(p.size()) if p is Array else J.length_(p)) >= 6.0)) else ((float(p.size()) if p is Array else J.length_(p)) >= 6.0))
					return (J.mc_every(p, _f252) if (_t253 is Array or _t253 is Dictionary or (_t253 and _t253 == _t253)) else _t253)
				J.fcall(ok_6, [(J.mc_every(J.g(J.gi(L_FxCues.KIT_FX, k_16), "g"), _f251) if J.t(J.gi(L_FxCues.KIT_FX, k_16)) else J.gi(L_FxCues.KIT_FX, k_16)), ("kit " + J.s(k_16))])
				J.fcall(ok_6, [((J.g(J.gi(L_FxCues.KIT_FX, k_16), "m") == null) if J.t((J.g(J.gi(L_FxCues.KIT_FX, k_16), "m") == null)) else J.mc_includes(["ward", "dust", "motes", "mark", "cleanse", "step"], J.g(J.gi(L_FxCues.KIT_FX, k_16), "m")))])
				pass
			var poses = ["lunge", "rear", "cast", "call", "guard"]
			for mv in J.iter(J.call_static("Object", "keys", [L_GameGateRules.BOSS_ABIL])):
				var c_15 = J.gi(L_FxCues.BOSS_CUE, mv)
				var _t254 = (J.mc_includes(poses, (c_15.get("pose") if c_15 is Dictionary else J.g(c_15, "pose"))) if (c_15 is Array or c_15 is Dictionary or (c_15 and c_15 == c_15)) else c_15)
				J.fcall(ok_6, [(J.gi(L_FxCues.CUE_AT, (c_15.get("at") if c_15 is Dictionary else J.g(c_15, "at"))) if (_t254 is Array or _t254 is Dictionary or (_t254 and _t254 == _t254)) else _t254), ("boss move " + J.s(mv))])
				pass
			for mv_1 in J.iter(J.call_static("Object", "keys", [L_GameGateRules.BOSS_ABIL])):
				if J.t(J.g(J.gi(L_GameGateRules.BOSS_ABIL, mv_1), "warn")):
					J.fcall(ok_6, [(not J.mc_includes(["foes", "self"], J.g(J.gi(L_FxCues.BOSS_CUE, mv_1), "at"))), ("a telegraphed move names its targets: " + J.s(mv_1))])
					pass
				pass
			J.fcall(eq_6, [(float(L_FxCues.STAGE_LOOK.size()) if L_FxCues.STAGE_LOOK is Array else J.length_(L_FxCues.STAGE_LOOK)), J.add(L_GameSkillsMarket.STAGE_MAX, 1.0)])
			J.fcall(ok_6, [(not J.t((L_FxCues.STAGE_LOOK[0] if L_FxCues.STAGE_LOOK is Array and L_FxCues.STAGE_LOOK.size() > 0 else J.gi(L_FxCues.STAGE_LOOK, 0.0))))])
			var i_7 = 1.0
			var _first255 = true
			while true:
				if not _first255:
					i_7 = J.n(i_7) + 1.0
					pass
				_first255 = false
				if not (J.le(i_7, L_GameSkillsMarket.STAGE_MAX)):
					break
				J.fcall(ok_6, [J.g(J.gi(L_FxCues.STAGE_LOOK, i_7), "ol"), ("stage " + J.s(i_7))])
				pass
		J.fcall(test_6, ["Stage tables: every damage type, kit, boss move and evolution stage has its cue", _f247])
		var _f256 = func():
			J.fcall(fresh_6, [10.0])
			var e_4 = J.fcall(foe_6, [{"hp": 5000.0, "res": {"frost": (-0.25), "shad": 0.5}}])
			J.fcall(arena_6, [[e_4]])
			var _f257 = func():
				return L_GameRuns.hurtFoe(e_4, 100.0, "frost")
			var c_16 = J.fcall(spy_1[0], [_f257])
			var f_2 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), (e_4.get("id") if e_4 is Dictionary else J.g(e_4, "id")))
			J.fcall(eq_6, [(f_2.get("ty") if f_2 is Dictionary else J.g(f_2, "ty")), "frost"])
			J.fcall(eq_6, [(f_2.get("w") if f_2 is Dictionary else J.g(f_2, "w")), "weak"])
			var _f258 = func(x_10 = null):
				var _t259 = (J.eq(J.g((x_10.get("o") if x_10 is Dictionary else J.g(x_10, "o")), "ty"), "frost") if J.t(J.eq((x_10.get("k") if x_10 is Dictionary else J.g(x_10, "k")), "typed")) else J.eq((x_10.get("k") if x_10 is Dictionary else J.g(x_10, "k")), "typed"))
				return (J.eq(J.g((x_10.get("o") if x_10 is Dictionary else J.g(x_10, "o")), "w"), 1.0) if (_t259 is Array or _t259 is Dictionary or (_t259 and _t259 == _t259)) else _t259)
			J.fcall(ok_6, [J.mc_some(c_16, _f258), "a typed burst"])
			var _f260 = func():
				return L_GameRuns.hurtFoe(e_4, 10.0, "shad")
			c_16 = J.fcall(spy_1[0], [_f260])
			J.fcall(eq_6, [(f_2.get("ty") if f_2 is Dictionary else J.g(f_2, "ty")), "frost", "the bigger hit keeps the colour"])
			J.fcall(eq_6, [(f_2.get("w") if f_2 is Dictionary else J.g(f_2, "w")), "weak", "weak stays over resisted"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx", {})
			var _f261 = func():
				return L_GameRuns.hurtFoe(e_4, 50.0, "shad")
			c_16 = J.fcall(spy_1[0], [_f261])
			J.fcall(eq_6, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), (e_4.get("id") if e_4 is Dictionary else J.g(e_4, "id"))), "w"), "res"])
			var _f262 = func(x_11 = null):
				return (J.eq(J.g((x_11.get("o") if x_11 is Dictionary else J.g(x_11, "o")), "w"), (-1.0)) if J.t(J.eq((x_11.get("k") if x_11 is Dictionary else J.g(x_11, "k")), "typed")) else J.eq((x_11.get("k") if x_11 is Dictionary else J.g(x_11, "k")), "typed"))
			J.fcall(ok_6, [J.mc_some(c_16, _f262)])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx", {})
			var _f263 = func():
				return L_GameRuns.hurtFoe(e_4, 50.0, "phys")
			c_16 = J.fcall(spy_1[0], [_f263])
			var _f264 = func(x_12 = null):
				return J.eq((x_12.get("k") if x_12 is Dictionary else J.g(x_12, "k")), "typed")
			J.fcall(ok_6, [(not J.mc_some(c_16, _f264)), "plain physical"])
			J.fcall(ok_6, [(not J.t(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), (e_4.get("id") if e_4 is Dictionary else J.g(e_4, "id"))), "w")))])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx", {})
			L_GameRuns.hurtFoe(e_4, 100.0, "frost")
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			var h_28 = J.fcall(renderAll_6, ["typed"])
			var _t265 = J.mc_test(_RE97, h_28)
			var _t266 = (J.mc_includes(h_28, J.g((L_FxCues.DT_FX.get("frost") if L_FxCues.DT_FX is Dictionary else J.g(L_FxCues.DT_FX, "frost")), "c")) if (_t265 is Array or _t265 is Dictionary or (_t265 and _t265 == _t265)) else _t265)
			var _t267 = (J.mc_test(_RE98, h_28) if (_t266 is Array or _t266 is Dictionary or (_t266 and _t266 == _t266)) else _t266)
			J.fcall(ok_6, [(J.mc_test(_RE99, h_28) if (_t267 is Array or _t267 is Dictionary or (_t267 and _t267 == _t267)) else _t267), "the card"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx", {})
			L_GameRuns.hurtFoe(e_4, 100.0, "shad")
			h_28 = J.fcall(renderAll_6, ["resisted"])
			var _t268 = J.mc_test(_RE100, h_28)
			J.fcall(ok_6, [(J.mc_test(_RE101, h_28) if (_t268 is Array or _t268 is Dictionary or (_t268 and _t268 == _t268)) else _t268)])
			var m_13 = J.fcall(mkMinion_6, [{"lvl": 10.0}])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx", {})
			L_GameRuns.hurtAlly(m_13, 5.0, "rot")
			J.fcall(eq_6, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), J.s(L_GameRuns.fxKey(m_13))), "ty"), "rot", "our side too"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx", {})
			var e2 = J.fcall(foe_6, [{"hp": 10.0}])
			J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), e2)
			L_GameRuns.KILL = "exec"
			var _xs269 = J.exc_save()
			L_GameRuns.hurtFoe(e2, 50.0, "phys")
			pass
			L_GameRuns.KILL = null
			J.exc_restore(_xs269)
			J.fcall(eq_6, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), (e2.get("id") if e2 is Dictionary else J.g(e2, "id"))), "x"), 1.0, "an execution is marked for the hit-stop"])
		J.fcall(test_6, ["Typed hits: the biggest hit's type, Weak and Resisted on the card, a burst queued; physical plain hits stay quiet", _f256])
		var _f270 = func():
			J.fcall(fresh_6, [20.0])
			var v_1 = J.fcall(mkMinion_6, [{"lvl": 20.0, "role": "vanguard", "atk": 5.0}])
			var s_2 = J.fcall(mkMinion_6, [{"lvl": 20.0, "role": "striker", "atk": 50.0}])
			var d_4 = J.fcall(mkMinion_6, [{"lvl": 20.0, "role": "mender", "atk": 1.0}])
			var b_12 = J.fcall(bossFight_5, [0.0, 20.0])
			L_GamePlayer.syncArmy()
			var _f271 = func(u_3 = null):
				return J.s(L_GameRuns.fxKey(u_3))
			var K = _f271
			var _f272 = func(mv_2 = null):
				if b_12 is Dictionary: b_12["charging"] = true
				else: J.sk(b_12, "charging", true)
				if b_12 is Dictionary: b_12["move"] = mv_2
				else: J.sk(b_12, "move", mv_2)
				return J.mc_join(J.mc_sort(L_FxCues.threatKeys(b_12)))
			var at_1 = _f272
			J.fcall(eq_6, [J.fcall(at_1, ["decree"]), "p"])
			J.fcall(eq_6, [J.fcall(at_1, ["cinder"]), J.mc_join(J.mc_sort(["p", J.fcall(K, [v_1]), J.fcall(K, [s_2]), J.fcall(K, [d_4])])), "the whole side"])
			var _f273 = func(u_4 = null):
				return J.eq(L_GameGateRules.rowOf(u_4), "b")
			J.fcall(eq_6, [J.fcall(at_1, ["lance"]), J.mc_join(J.mc_sort(J.mc_map(J.mc_filter(J.concat_all([[(L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))], J.to_array((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))]), _f273), K))), "the back row"])
			J.fcall(ok_6, [J.mc_includes(J.fcall(at_1, ["lance"]), "p")])
			var _f274 = func(u_5 = null):
				return J.eq(L_GameGateRules.rowOf(u_5), "f")
			J.fcall(eq_6, [J.fcall(at_1, ["breath"]), J.mc_join(J.mc_sort(J.mc_map(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f274), K))), "the front row"])
			if b_12 is Dictionary: b_12["edictT"] = J.fcall(K, [d_4])
			else: J.sk(b_12, "edictT", J.fcall(K, [d_4]))
			J.fcall(eq_6, [J.fcall(at_1, ["edict"]), J.fcall(K, [d_4]), "the minion the Edict names"])
			J.fcall(eq_6, [J.fcall(at_1, ["lock"]), J.fcall(K, [L_GameBossKits.strongestMinion()]), "the strongest"])
			J.fcall(eq_6, [J.fcall(at_1, ["bonewall"]), ""])
			J.fcall(eq_6, [J.fcall(at_1, ["heartwood"]), ""])
			if b_12 is Dictionary: b_12["charging"] = false
			else: J.sk(b_12, "charging", false)
			J.fcall(eq_6, [J.length_(L_FxCues.threatKeys(b_12)), 0.0, "nothing gathers"])
			if s_2 is Dictionary: s_2["lock"] = J.add(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 3.0)
			else: J.sk(s_2, "lock", J.add(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 3.0))
			if b_12 is Dictionary: b_12["charging"] = true
			else: J.sk(b_12, "charging", true)
			if b_12 is Dictionary: b_12["move"] = "cinder"
			else: J.sk(b_12, "move", "cinder")
			J.fcall(ok_6, [(not J.mc_includes(L_FxCues.threatKeys(b_12), J.fcall(K, [s_2]))), "a locked minion cannot be hit"])
			J.del(s_2, "lock")
			if b_12 is Dictionary: b_12["move"] = "decree"
			else: J.sk(b_12, "move", "decree")
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			var h_29 = J.fcall(renderAll_6, ["threat"])
			var _t275 = J.mc_test(_RE102, h_29)
			var _t276 = (J.mc_test(_RE103, h_29) if (_t275 is Array or _t275 is Dictionary or (_t275 and _t275 == _t275)) else _t275)
			J.fcall(ok_6, [(J.mc_test(_RE104, h_29) if (_t276 is Array or _t276 is Dictionary or (_t276 and _t276 == _t276)) else _t276), "the hero card"])
			J.fcall(ok_6, [J.mc_test(_RE105, h_29), "the boss draws back"])
			J.fcall(eq_6, [J.mc_join(J.mc_get(L_FxCues.threatMap(), "p")), "Royal Decree"])
		J.fcall(test_6, ["Telegraphs: a gathering move marks the units it will land on; its own side and itself mark no one", _f270])
		var _f277 = func():
			J.fcall(fresh_6, [10.0])
			var e_5 = J.fcall(foe_6, [{"hp": 1000.0, "atk": 5.0, "stun": 1.0}])
			J.fcall(arena_6, [[e_5]])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			var h_30 = J.fcall(renderAll_6, ["first"])
			var _t278 = J.mc_test(_RE106, h_30)
			J.fcall(ok_6, [((not J.mc_test(_RE107, h_30)) if (_t278 is Array or _t278 is Dictionary or (_t278 and _t278 == _t278)) else _t278), "not on first sight"])
			h_30 = J.fcall(renderAll_6, ["same"])
			J.fcall(ok_6, [(not J.mc_test(_RE107, h_30))])
			if e_5 is Dictionary: e_5["stun"] = 0.0
			else: J.sk(e_5, "stun", 0.0)
			if e_5 is Dictionary: e_5["abil"] = "swarm"
			else: J.sk(e_5, "abil", "swarm")
			if e_5 is Dictionary: e_5["abilT"] = 1.0
			else: J.sk(e_5, "abilT", 1.0)
			h_30 = J.fcall(renderAll_6, ["changed"])
			J.fcall(ok_6, [J.mc_test(_RE108, h_30), "a changed intent pulses"])
			h_30 = J.fcall(renderAll_6, ["again"])
			J.fcall(ok_6, [J.mc_test(_RE107, h_30), "all this turn"])
			var _o279 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			var _t280 = J.n((_o279.get("turn") if _o279 is Dictionary else J.g(_o279, "turn")))
			if _o279 is Dictionary: _o279["turn"] = _t280 + 1.0
			else: J.sk(_o279, "turn", _t280 + 1.0)
			h_30 = J.fcall(renderAll_6, ["next turn"])
			J.fcall(ok_6, [(not J.mc_test(_RE107, h_30)), "and stops next turn"])
			var kf = J.fcall(foe_6, [{"base": "Skeleton Guard", "name": "Skeleton Guard", "hp": 100.0}])
			J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), kf)
			if L_GameData.S is Dictionary: L_GameData.S["bestiary"] = ((L_GameData.S.get("bestiary") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bestiary")) if J.t((L_GameData.S.get("bestiary") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bestiary"))) else {})
			else: J.sk(L_GameData.S, "bestiary", ((L_GameData.S.get("bestiary") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bestiary")) if J.t((L_GameData.S.get("bestiary") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bestiary"))) else {}))
			var c_17 = L_GameKits.kitChip(kf)
			if J.ge(L_GameGateRules.knowLv(kf), 1.0):
				J.fcall(ok_6, [J.mc_test(_RE109, c_17), "the kit glyph"])
				pass
			else:
				J.fcall(ok_6, [J.mc_test(_RE110, c_17)])
				pass
			var b_13 = J.fcall(bossFight_5, [1.0, 30.0])
			if b_13 is Dictionary: b_13["hp"] = J.m_round((J.n((b_13.get("maxHp") if b_13 is Dictionary else J.g(b_13, "maxHp"))) * 0.3))
			else: J.sk(b_13, "hp", J.m_round((J.n((b_13.get("maxHp") if b_13 is Dictionary else J.g(b_13, "maxHp"))) * 0.3)))
			var _f281 = func():
				return L_GamePhasesTown.checkPhase()
			var calls_1 = J.fcall(spy_1[0], [_f281])
			if J.t((b_13.get("phase2") if b_13 is Dictionary else J.g(b_13, "phase2"))):
				var _f282 = func(x_13 = null):
					return J.eq((x_13.get("k") if x_13 is Dictionary else J.g(x_13, "k")), "phase")
				J.fcall(ok_6, [J.mc_some(calls_1, _f282), "the phase cue"])
				pass
			var _m_14 = J.fcall(mkMinion_6, [{"lvl": 10.0}])
			var ms = J.fcall(foe_6, [{"hp": 5.0, "base": "Coffin Crawler", "name": "Coffin Crawler"}])
			J.fcall(arena_6, [[ms]])
			var _f283 = func():
				return L_GameKits.kitAct(ms, {"k": "burrow"})
			var c2 = J.fcall(spy_1[0], [_f283])
			var _f284 = func(x_14 = null):
				return (J.eq(J.g((x_14.get("o") if x_14 is Dictionary else J.g(x_14, "o")), "k"), "burrow") if J.t(J.eq((x_14.get("k") if x_14 is Dictionary else J.g(x_14, "k")), "kit")) else J.eq((x_14.get("k") if x_14 is Dictionary else J.g(x_14, "k")), "kit"))
			J.fcall(ok_6, [J.mc_some(c2, _f284), "a kit moment"])
		J.fcall(test_6, ["Cards: an intent that changes pulses for its turn, kit glyphs, the phase cue reaches the stage", _f277])
		var _f285 = func():
			J.fcall(fresh_6, [10.0])
			var base = L_UiIcons.ico("Tunnel Rat", 0.0, {"stage": 0.0, "role": "striker"})
			var _t286 = (not J.mc_test(_RE111, base))
			J.fcall(ok_6, [((not J.mc_test(_RE112, base)) if (_t286 is Array or _t286 is Dictionary or (_t286 and _t286 == _t286)) else _t286)])
			var _f287 = func(s_3 = null):
				return L_UiIcons.ico("Tunnel Rat", 0.0, {"stage": s_3, "role": "mender"})
			var l = _f287
			var _t288 = J.mc_test(_RE113, J.fcall(l, [1.0]))
			var _t289 = (J.mc_test(_RE114, J.fcall(l, [1.0])) if (_t288 is Array or _t288 is Dictionary or (_t288 and _t288 == _t288)) else _t288)
			J.fcall(ok_6, [((not J.mc_includes(J.fcall(l, [1.0]), (L_FxCues.ROLE_GLOW.get("mender") if L_FxCues.ROLE_GLOW is Dictionary else J.g(L_FxCues.ROLE_GLOW, "mender")))) if (_t289 is Array or _t289 is Dictionary or (_t289 and _t289 == _t289)) else _t289), "Greater"])
			J.fcall(ok_6, [J.mc_includes(J.fcall(l, [2.0]), ("drop-shadow(0 0 3px " + J.s((L_FxCues.ROLE_GLOW.get("mender") if L_FxCues.ROLE_GLOW is Dictionary else J.g(L_FxCues.ROLE_GLOW, "mender"))))), "Elder glows in its role colour"])
			var _t290 = J.mc_test(_RE115, J.fcall(l, [3.0]))
			var _t291 = (J.mc_test(_RE116, J.fcall(l, [3.0])) if (_t290 is Array or _t290 is Dictionary or (_t290 and _t290 == _t290)) else _t290)
			J.fcall(ok_6, [((not J.mc_test(_RE117, J.fcall(l, [3.0]))) if (_t291 is Array or _t291 is Dictionary or (_t291 and _t291 == _t291)) else _t291), "Ancient"])
			J.fcall(ok_6, [J.mc_test(_RE118, J.fcall(l, [4.0])), "Eternal"])
			var s_4 = 0.0
			var _first292 = true
			while true:
				if not _first292:
					s_4 = J.n(s_4) + 1.0
					pass
				_first292 = false
				if not (J.le(s_4, 4.0)):
					break
				J.fcall(ok_6, [(not J.mc_test(_RE119, J.fcall(l, [s_4])))])
				pass
			J.fcall(eq_6, [L_UiIcons.ico("Necromancer", 0.0, {"stage": 4.0}), L_UiIcons.ico("Necromancer", 0.0, {}), "the hero"])
			var _m_15 = J.fcall(mkMinion_6, [{"lvl": 30.0, "stage": 4.0, "role": "vanguard"}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			J.fcall(ok_6, [J.mc_test(_RE118, J.fcall(renderAll_6, ["army"])), "on the Army tab"])
			var _f293 = func(d_5 = null):
				return (d_5.get("uq") if d_5 is Dictionary else J.g(d_5, "uq"))
			var uq = J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f293)
			J.fcall(ok_6, [J.mc_test(_RE120, L_UiPanels.itemCard({"id": (uq.get("id") if uq is Dictionary else J.g(uq, "id")), "u": 1.0})), "a unique frame"])
			var _f294 = func(d_6 = null):
				return ((not J.t((d_6.get("tower") if d_6 is Dictionary else J.g(d_6, "tower")))) if J.t((not J.t((d_6.get("uq") if d_6 is Dictionary else J.g(d_6, "uq"))))) else (not J.t((d_6.get("uq") if d_6 is Dictionary else J.g(d_6, "uq")))))
			var any = J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f294)
			var _t295 = J.mc_test(_RE121, L_UiPanels.itemCard({"id": (any.get("id") if any is Dictionary else J.g(any, "id")), "u": 2.0, "hf": "The Rat King"}))
			J.fcall(ok_6, [(J.mc_test(_RE122, L_UiPanels.itemCard({"id": (any.get("id") if any is Dictionary else J.g(any, "id")), "u": 3.0, "rb": {"d": 5.0, "p": J.gi(J.call_static("Object", "keys", [L_GameRift.RB_POW]), 0.0)}})) if (_t295 is Array or _t295 is Dictionary or (_t295 and _t295 == _t295)) else _t295)])
		J.fcall(test_6, ["Evolution looks: outline, role glow, larger with motes, halo; the hero and foes stay as drawn; item frames", _f285])
	J.fcall(_f239, [])
	var _f296 = func():
		var _d297 = J.g(J.builtin("window"), "LOTD_T")
		var test_7 = (_d297.get("test") if _d297 is Dictionary else J.g(_d297, "test"))
		var ok_7 = (_d297.get("ok") if _d297 is Dictionary else J.g(_d297, "ok"))
		var eq_7 = (_d297.get("eq") if _d297 is Dictionary else J.g(_d297, "eq"))
		var fresh_7 = (_d297.get("fresh") if _d297 is Dictionary else J.g(_d297, "fresh"))
		var richState_5 = (_d297.get("richState") if _d297 is Dictionary else J.g(_d297, "richState"))
		var renderAll_7 = (_d297.get("renderAll") if _d297 is Dictionary else J.g(_d297, "renderAll"))
		var _setLvl_7 = (_d297.get("setLvl") if _d297 is Dictionary else J.g(_d297, "setLvl"))
		var _give_6 = (_d297.get("give") if _d297 is Dictionary else J.g(_d297, "give"))
		var OLD = [["valleyHTML", "vmap"], ["towerHTML", "tower"], ["riftHTML", "rift"], ["trialHTML", "trial"], ["raidHTML", "war"], ["armyTabHTML", "army"], ["charmsHTML", "charms"], ["fleshPitHTML", "fuse"], ["wsHTML", "workshop"], ["gardenHTML", "garden"], ["buildHTML", "town"], ["marketHTML", "market"], ["bmHTML", "bm"], ["pitHTML", "pit"], ["cryptHTML", "crypt"], ["apprHTML", "library"], ["researchHTML", "library"], ["faithHTML", "pantheon"], ["skillsHTML", "skills"], ["loadoutHTML", "gear"], ["bagHTML", "gear"], ["heartforgeHTML", "hforge"], ["psForgeHTML", "hforge"], ["brewHTML", "brew"], ["scarsHTML", "scars"], ["purseHTML", "purse"], ["loreHTML", "lore"], ["memorialHTML", "mem"], ["titlesHTML", "titles"], ["recordsHTML", "rec"], ["playHTML", "rec"], ["deathLedgerHTML", "rec"], ["histHTML", "hist"], ["bestiaryHTML", "bes"], ["codexHTML", "codex"], ["helpHTML", "help"]]
		var _f298 = func():
			J.fcall(richState_5, [])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", J.call_static("Object", "assign", [{}, J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0}]))
		var rich = _f298
		var _f299 = func():
			var _f300 = func():
				J.fcall(eq_7, [(float(L_UiScreens.HOMES.size()) if L_UiScreens.HOMES is Array else J.length_(L_UiScreens.HOMES)), 5.0])
				var _f301 = func(H_5 = null):
					return (H_5.get("name") if H_5 is Dictionary else J.g(H_5, "name"))
				J.fcall(eq_7, [J.mc_join(J.mc_map(L_UiScreens.HOMES, _f301)), "The Valley,The Army,The Necropolis,The Hero,The Ledger"])
				var _f302 = func(H_6 = null):
					var _f303 = func(x_15 = null):
						return (x_15[0] if x_15 is Array and x_15.size() > 0 else J.gi(x_15, 0.0))
					return J.mc_map((H_6.get("subs") if H_6 is Dictionary else J.g(H_6, "subs")), _f303)
				var subs = J.mc_flatMap(L_UiScreens.HOMES, _f302)
				J.fcall(eq_7, [J.g(J.new_obj("Set", [subs]), "size"), (float(subs.size()) if subs is Array else J.length_(subs)), "each page in one home"])
				var _f304 = func(k_17 = null):
					return J.fcall(ok_7, [J.gi(L_UiScreens.HOME_PANEL, k_17), (J.s(k_17) + " draws")])
				J.mc_forEach(subs, _f304)
				var _f305 = func(_p0 = null):
					var f_3 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
					var k_18 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
					J.fcall(ok_7, [LT_GameTests.fnExists(f_3), f_3])
					J.fcall(ok_7, [(J.mc_includes(LT_GameTests.panelSource(k_18), f_3) or LT_GameTests.panelSource(k_18).contains("L_Screens.")), ((J.s(f_3) + " on ") + J.s(k_18))])
				J.mc_forEach(OLD, _f305)
				J.fcall(rich, [])
				for H_7 in J.iter(L_UiScreens.HOMES):
					for x_16 in J.iter(L_UiScreens.homeSubs(H_7)):
						if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
						else: J.sk(L_UiIcons.ui, "tab", "gates")
						J.fcall(ok_7, [(not J.eq(J.mcall(L_UiInput.ACTIONS, "tab", [(H_7.get("id") if H_7 is Dictionary else J.g(H_7, "id"))]), false)), (H_7.get("id") if H_7 is Dictionary else J.g(H_7, "id"))])
						J.fcall(eq_7, [L_UiScreens.homeOf((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))), H_7, ("one click: " + J.s((H_7.get("name") if H_7 is Dictionary else J.g(H_7, "name"))))])
						var h_31 = J.fcall(renderAll_7, [((J.s((H_7.get("id") if H_7 is Dictionary else J.g(H_7, "id"))) + " ") + J.s((x_16[0] if x_16 is Array and x_16.size() > 0 else J.gi(x_16, 0.0))))])
						var _t306 = J.mc_test(J.new_obj("RegExp", [(("data-a=\"tab\" data-k=\"" + J.s((x_16[0] if x_16 is Array and x_16.size() > 0 else J.gi(x_16, 0.0)))) + "\"")]), h_31)
						J.fcall(ok_7, [(_t306 if (_t306 is Array or _t306 is Dictionary or (_t306 and _t306 == _t306)) else J.eq(J.length_(L_UiScreens.homeSubs(H_7)), 1.0)), ("its page button: " + J.s((x_16[0] if x_16 is Array and x_16.size() > 0 else J.gi(x_16, 0.0))))])
						J.mcall(L_UiInput.ACTIONS, "tab", [(x_16[0] if x_16 is Array and x_16.size() > 0 else J.gi(x_16, 0.0))])
						J.fcall(eq_7, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), (x_16[0] if x_16 is Array and x_16.size() > 0 else J.gi(x_16, 0.0)), ("two clicks: " + J.s((x_16[0] if x_16 is Array and x_16.size() > 0 else J.gi(x_16, 0.0))))])
						var p_1 = J.fcall(renderAll_7, [(x_16[0] if x_16 is Array and x_16.size() > 0 else J.gi(x_16, 0.0))])
						J.fcall(ok_7, [J.mc_test(J.new_obj("RegExp", [(("data-k=\"" + J.s((H_7.get("id") if H_7 is Dictionary else J.g(H_7, "id")))) + "\"[^>]*aria-selected=\"true\"")]), p_1), (J.s((x_16[0] if x_16 is Array and x_16.size() > 0 else J.gi(x_16, 0.0))) + " lights its home")])
						pass
					pass
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				J.mcall(L_UiInput.ACTIONS, "tab", ["play"])
				J.fcall(eq_7, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "rec", "How I play folds into Records"])
				J.mcall(L_UiInput.ACTIONS, "tab", ["h-ledger"])
				J.fcall(eq_7, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "rec", "a home remembers its page"])
			var _f307 = func():
				J.fcall(fresh_7, [])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				var h_32 = J.fcall(renderAll_7, ["fresh"])
				var _f308 = func(k_19 = null):
					return J.fcall(ok_7, [(not J.mc_test(J.new_obj("RegExp", [(("data-k=\"" + J.s(k_19)) + "\"")]), h_32)), (J.s(k_19) + " hidden")])
				J.mc_forEach(["tower", "rift", "trial", "war"], _f308)
				var _t309 = (J.mcall(L_UiInput.ACTIONS, "tab", ["tower"]) == null)
				J.fcall(ok_7, [(J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates") if (_t309 is Array or _t309 is Dictionary or (_t309 and _t309 == _t309)) else _t309), "a closed page does not open"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "crypt"
				else: J.sk(L_UiIcons.ui, "tab", "crypt")
				J.fcall(renderAll_7, ["closed crypt"])
				J.fcall(eq_7, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates", "falls back"])
				J.mcall(L_UiInput.ACTIONS, "gsub", ["valley"])
				J.fcall(eq_7, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "vmap"])
				J.mcall(L_UiInput.ACTIONS, "gsub", ["open"])
				J.fcall(eq_7, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates"])
				J.mcall(L_UiInput.ACTIONS, "tab", ["ledger"])
				J.fcall(eq_7, [L_UiScreens.homeOf((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))), (L_UiScreens.HOMES[4] if L_UiScreens.HOMES is Array and L_UiScreens.HOMES.size() > 4 else J.gi(L_UiScreens.HOMES, 4.0))])
				J.fcall(rich, [])
				J.mcall(L_UiInput.ACTIONS, "war", [])
				J.fcall(ok_7, [J.mc_includes(["war", "gates"], (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")))])
				J.mcall(L_UiInput.ACTIONS, "tab", ["gates"])
				J.fcall(eq_7, [(L_UiIcons.ui.get("gsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gsub")), "open"])
			return J.fcall(J.get_global("steps"), [["five top tabs, each with its pages; every old panel has one page, reached in two clicks from anywhere", _f300], ["closed pages stay hidden and fall back to the gates; old links (gsub, war, ledger) still land", _f307]])
		J.fcall(test_7, ["Homes: five top tabs, each with its pages; every old panel has one page, reached in two clicks from anywhere (and 1 more)", _f299])
		var _f310 = func():
			J.fcall(rich, [])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
			else: J.sk(L_UiIcons.ui, "tab", "gear")
			var h_33 = J.fcall(renderAll_7, ["keys"])
			var _f311 = func(H_8 = null, i_8 = null):
				return J.fcall(ok_7, [J.mc_test(J.new_obj("RegExp", [(((("data-k=\"" + J.s((H_8.get("id") if H_8 is Dictionary else J.g(H_8, "id")))) + "\" aria-keyshortcuts=\"") + J.s(J.add(i_8, 1.0))) + "\"")]), h_33), ((J.s((H_8.get("id") if H_8 is Dictionary else J.g(H_8, "id"))) + " key ") + J.s(J.add(i_8, 1.0)))])
			J.mc_forEach(L_UiScreens.HOMES, _f311)
			var L_ = L_UiScreens.homeSubs((L_UiScreens.HOMES[3] if L_UiScreens.HOMES is Array and L_UiScreens.HOMES.size() > 3 else J.gi(L_UiScreens.HOMES, 3.0)))
			var _f312 = func(x_17 = null, i_9 = null):
				return J.fcall(ok_7, [J.mc_test(J.new_obj("RegExp", [(((("data-k=\"" + J.s((x_17[0] if x_17 is Array and x_17.size() > 0 else J.gi(x_17, 0.0)))) + "\" aria-selected=\"(true|false)\" aria-keyshortcuts=\"Shift\\+") + J.s(J.add(i_9, 1.0))) + "\"")]), h_33), ((J.s((x_17[0] if x_17 is Array and x_17.size() > 0 else J.gi(x_17, 0.0))) + " Shift+") + J.s(J.add(i_9, 1.0)))])
			J.mc_forEach(J.mc_slice(L_, 0.0, 9.0), _f312)
			J.mc_keys(L_UiInput.ACTIONS)
			J.fcall(ok_7, [J.mc_test(_RE123, J.fcall(renderAll_7, ["sheet"]))])
			J.mc_keys(L_UiInput.ACTIONS)
			if J.t(J.g(J.builtin("window"), "__listeners")):
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				var _f313 = func():
					pass
				var ev = {"key": "!", "code": "Digit2", "shiftKey": true, "target": {"tagName": "BODY"}, "preventDefault": _f313, "ctrlKey": false, "metaKey": false, "altKey": false}
				var _f314 = func(f_4 = null):
					return J.fcall(f_4, [ev])
				J.mc_forEach(J.g(J.g(J.builtin("window"), "__listeners"), "keydown"), _f314)
				J.fcall(eq_7, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates", "no page under the key in a test DOM: nothing happens"])
				pass
		J.fcall(test_7, ["Homes: keys 1-5 pick a home and Shift+1-9 a page; the sheet says so", _f310])
		var _f315 = func():
			J.fcall(rich, [])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 2.0, "yard": L_GamePit.PIT_YARD, "library": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 2.0, "yard": L_GamePit.PIT_YARD, "library": 1.0}]))
			J.sk_acc(L_GameData.S, "gold", 0.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tlist"] = false
			else: J.sk(L_UiIcons.ui, "tlist", false)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["tmap"] = "plan"
			else: J.sk(L_Scenes.VIEW, "tmap", "plan")
			var h_34 = J.fcall(renderAll_7, ["plan"])
			var places = J.concat_all([J.to_array(J.mc_matchAll(h_34, J.re("<g class=\"tp-p[^\"]*\" data-a=\"tsel\" data-k=\"([a-z]+)\" tabindex=\"0\" role=\"button\" aria-label=\"([^\"]+)\"", "g")))])
			var want = J.mc_filter(J.call_static("Object", "keys", [L_UiTown.TOWN_PLAN]), J.fv(L_UiTown.tpOpen))
			var _f316 = func(m_16 = null):
				return (m_16[1] if m_16 is Array and m_16.size() > 1 else J.gi(m_16, 1.0))
			J.fcall(eq_7, [J.mc_join(J.mc_sort(J.mc_map(places, _f316))), J.mc_join(J.mc_sort(want)), "one place per open spot"])
			var _t317 = J.mc_includes(want, "market")
			var _t318 = (J.mc_includes(want, "pit") if (_t317 is Array or _t317 is Dictionary or (_t317 and _t317 == _t317)) else _t317)
			J.fcall(ok_7, [(J.mc_includes(want, "stair") if (_t318 is Array or _t318 is Dictionary or (_t318 and _t318 == _t318)) else _t318), "the square, the ring and the stair"])
			J.fcall(ok_7, [J.mc_test(_RE124, h_34), "a label says name and level"])
			J.fcall(ok_7, [J.mc_test(_RE125, h_34), "the strip stays for phones"])
			var _t319 = J.mc_test(_RE126, J.g(J.builtin("window"), "__css"))
			J.fcall(ok_7, [(J.mc_test(_RE127, J.g(J.builtin("window"), "__css")) if (_t319 is Array or _t319 is Dictionary or (_t319 and _t319 == _t319)) else _t319), "shown under 600 px"])
			var _f320 = func(t_8 = null):
				var _f321 = func(f_5 = null):
					var _f322 = func():
						pass
					return J.fcall(f_5, [{"key": "Enter", "code": "Enter", "target": t_8, "preventDefault": _f322, "shiftKey": false, "ctrlKey": false, "metaKey": false, "altKey": false}])
				return J.mc_forEach(J.g(J.g(J.builtin("window"), "__listeners"), "keydown"), _f321)
			var kd = _f320
			for k_20 in J.iter(want):
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
				else: J.sk(L_UiIcons.ui, "tab", "town")
				if J.t(J.gi(L_GamePhasesTown.BUILD, k_20)):
					J.mcall(L_UiInput.ACTIONS, "tsel", [k_20])
					J.fcall(eq_7, [(L_UiIcons.ui.get("bsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "bsel")), k_20, ("click " + J.s(k_20))])
					J.fcall(ok_7, [J.mc_test(J.new_obj("RegExp", [(("data-k=\"" + J.s(k_20)) + "\" tabindex=\"0\" role=\"button\" aria-label=\"[^\"]*\" aria-pressed=\"true\"")]), J.fcall(renderAll_7, [k_20])), (J.s(k_20) + " lit")])
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bsel"] = null
					else: J.sk(L_UiIcons.ui, "bsel", null)
					var _f323 = func(a_12 = null):
						return ("button" if (a_12 is String and a_12 == "role") else null)
					J.fcall(kd, [{"tagName": "g", "getAttribute": _f323, "dataset": {"a": "tsel", "k": k_20}}])
					J.fcall(eq_7, [(L_UiIcons.ui.get("bsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "bsel")), k_20, ("Enter " + J.s(k_20))])
					pass
				else:
					J.mcall(L_UiInput.ACTIONS, "tsel", [k_20])
					J.fcall(eq_7, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), J.gi(L_UiTown.TP_PAGE, k_20), ("click " + J.s(k_20))])
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
					else: J.sk(L_UiIcons.ui, "tab", "town")
					var _f324 = func(a_13 = null):
						return ("button" if (a_13 is String and a_13 == "role") else null)
					J.fcall(kd, [{"tagName": "g", "getAttribute": _f324, "dataset": {"a": "tsel", "k": k_20}}])
					J.fcall(eq_7, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), J.gi(L_UiTown.TP_PAGE, k_20), ("Enter " + J.s(k_20))])
					pass
				pass
			if L_GameData.S is Dictionary: L_GameData.S["unpaid"] = {"forge": 1.0}
			else: J.sk(L_GameData.S, "unpaid", {"forge": 1.0})
			J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg", "crypt")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "town"
			else: J.sk(L_UiIcons.ui, "tab", "town")
			h_34 = J.fcall(renderAll_7, ["marks"])
			var _t325 = J.mc_test(_RE128, h_34)
			J.fcall(ok_7, [(J.mc_test(_RE129, h_34) if (_t325 is Array or _t325 is Dictionary or (_t325 and _t325 == _t325)) else _t325), "a burnt building smokes"])
			J.fcall(ok_7, [J.mc_test(_RE130, h_34), "unpaid is grey"])
			if L_GameData.S is Dictionary: L_GameData.S["unpaid"] = {}
			else: J.sk(L_GameData.S, "unpaid", {})
			J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg", null)
			J.mcall(L_UiInput.ACTIONS, "tmap", [])
			J.fcall(eq_7, [(L_Scenes.VIEW.get("tmap") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "tmap")), "list"])
			h_34 = J.fcall(renderAll_7, ["list"])
			var _t326 = (not J.mc_test(_RE131, h_34))
			J.fcall(ok_7, [(J.mc_test(_RE132, h_34) if (_t326 is Array or _t326 is Dictionary or (_t326 and _t326 == _t326)) else _t326), "the list view keeps today's strip"])
			J.mcall(L_UiInput.ACTIONS, "tmap", [])
			J.fcall(eq_7, [(L_Scenes.VIEW.get("tmap") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "tmap")), "plan"])
			J.mcall(L_UiInput.ACTIONS, "tsel", ["nope"])
			J.mcall(L_UiInput.ACTIONS, "tsel", ["tower"])
			J.fcall(eq_7, [(L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "town", "unknown places do nothing"])
		J.fcall(test_7, ["Town plan: every open building, the market, the Pit and the crypt stair are places; a click or Enter opens each; phones keep the strip", _f315])
		var _f327 = func():
			J.fcall(rich, [])
			J.fcall(eq_7, [(float(L_UiCodex.CX_PATHS.size()) if L_UiCodex.CX_PATHS is Array else J.length_(L_UiCodex.CX_PATHS)), 8.0])
			var _f328 = func(c_18 = null):
				return (c_18[0] if c_18 is Array and c_18.size() > 0 else J.gi(c_18, 0.0))
			var ids = J.mc_map(L_UiCodex.CODEX, _f328)
			J.fcall(eq_7, [(ids[0] if ids is Array and ids.size() > 0 else J.gi(ids, 0.0)), "ask", "the questions come first"])
			var _f329 = func(_p0 = null):
				var q = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				var L__1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
				J.fcall(ok_7, [((float(L__1.size()) if L__1 is Array else J.length_(L__1)) >= 3.0), q])
				var _f330 = func(_p1 = null):
					var k_21 = (_p1[0] if _p1 is Array and _p1.size() > 0 else J.gi(_p1, 0.0))
					var t_9 = (_p1[1] if _p1 is Array and _p1.size() > 1 else J.gi(_p1, 1.0))
					var _t331 = J.mc_includes(ids, k_21)
					var _t332 = (L_UiCodex.codexSection(k_21) if (_t331 is Array or _t331 is Dictionary or (_t331 and _t331 == _t331)) else _t331)
					return J.fcall(ok_7, [(t_9 if (_t332 is Array or _t332 is Dictionary or (_t332 and _t332 == _t332)) else _t332), ((J.s(q) + " -> ") + J.s(k_21))])
				J.mc_forEach(L__1, _f330)
			J.mc_forEach(L_UiCodex.CX_PATHS, _f329)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "codex"
			else: J.sk(L_UiIcons.ui, "tab", "codex")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["cx"] = null
			else: J.sk(L_UiIcons.ui, "cx", null)
			var h_35 = [null]
			h_35[0] = J.fcall(renderAll_7, ["front"])
			var _f333 = func(p_2 = null):
				var _t334 = J.mc_includes(h_35[0], J.mc_replace((p_2[0] if p_2 is Array and p_2.size() > 0 else J.gi(p_2, 0.0)), J.re("'", "g"), "&#39;"))
				return (_t334 if (_t334 is Array or _t334 is Dictionary or (_t334 and _t334 == _t334)) else J.mc_includes(h_35[0], (p_2[0] if p_2 is Array and p_2.size() > 0 else J.gi(p_2, 0.0))))
			var _t335 = J.mc_test(_RE133, h_35[0])
			J.fcall(ok_7, [(J.mc_every(L_UiCodex.CX_PATHS, _f333) if (_t335 is Array or _t335 is Dictionary or (_t335 and _t335 == _t335)) else _t335), "the front page"])
			var L__2 = J.gi((L_UiCodex.CX_PATHS[3] if L_UiCodex.CX_PATHS is Array and L_UiCodex.CX_PATHS.size() > 3 else J.gi(L_UiCodex.CX_PATHS, 3.0)), 1.0)
			J.mcall(L_UiInput.ACTIONS, "cxpath", [("3|" + J.s(J.gi((L__2[0] if L__2 is Array and L__2.size() > 0 else J.gi(L__2, 0.0)), 0.0)))])
			J.fcall(eq_7, [(L_UiIcons.ui.get("cx") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cx")), J.gi((L__2[0] if L__2 is Array and L__2.size() > 0 else J.gi(L__2, 0.0)), 0.0)])
			h_35[0] = J.fcall(renderAll_7, ["path"])
			var _t336 = J.mc_includes(h_35[0], ("1 of " + J.s((float(L__2.size()) if L__2 is Array else J.length_(L__2)))))
			J.fcall(ok_7, [(J.mc_test(J.new_obj("RegExp", [(("data-a=\"cxpath\" data-k=\"3\\|" + J.s(J.gi((L__2[1] if L__2 is Array and L__2.size() > 1 else J.gi(L__2, 1.0)), 0.0))) + "\"")]), h_35[0]) if (_t336 is Array or _t336 is Dictionary or (_t336 and _t336 == _t336)) else _t336), "where you are and the next page"])
			J.mcall(L_UiInput.ACTIONS, "cxpath", [("3|" + J.s(J.gi(J.gi(L__2, ((float(L__2.size()) if L__2 is Array else J.length_(L__2)) - 1.0)), 0.0)))])
			J.fcall(ok_7, [J.mc_test(_RE134, J.fcall(renderAll_7, ["end"])), "the last step goes back"])
			J.mcall(L_UiInput.ACTIONS, "cx", ["ask"])
			J.fcall(eq_7, [(L_UiIcons.ui.get("cxp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cxp")), null])
			J.mcall(L_UiInput.ACTIONS, "cxpath", ["9|basics"])
			J.mcall(L_UiInput.ACTIONS, "cxpath", ["0|nope"])
			J.fcall(eq_7, [(L_UiIcons.ui.get("cx") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "cx")), "ask", "a bad step does nothing"])
		J.fcall(test_7, ["Codex by question: eight questions, each a path through pages that exist; a page on the path shows the next step", _f327])
		var _f337 = func():
			J.fcall(rich, [])
			if not (L_GameAppr.APPR_ON is Array or L_GameAppr.APPR_ON is Dictionary or (L_GameAppr.APPR_ON and L_GameAppr.APPR_ON == L_GameAppr.APPR_ON)):
				return null
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"library": 2.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"library": 2.0}]))
			if L_GameData.S is Dictionary: L_GameData.S["appr"] = [{"n": "Ada", "t": J.gi(J.call_static("Object", "keys", [L_GameAppr.APPR_TEMPS]), 0.0), "o": J.gi(J.call_static("Object", "keys", [L_GameAppr.APPR_FROM]), 0.0), "lvl": 5.0, "loy": 60.0, "army": [], "log": [], "task": {"k": "exp", "di": 0.0}}, {"n": "Bo", "t": J.gi(J.call_static("Object", "keys", [L_GameAppr.APPR_TEMPS]), 0.0), "o": J.gi(J.call_static("Object", "keys", [L_GameAppr.APPR_FROM]), 0.0), "lvl": 5.0, "loy": 60.0, "army": [], "log": [], "task": {"k": "pit"}}]
			else: J.sk(L_GameData.S, "appr", [{"n": "Ada", "t": J.gi(J.call_static("Object", "keys", [L_GameAppr.APPR_TEMPS]), 0.0), "o": J.gi(J.call_static("Object", "keys", [L_GameAppr.APPR_FROM]), 0.0), "lvl": 5.0, "loy": 60.0, "army": [], "log": [], "task": {"k": "exp", "di": 0.0}}, {"n": "Bo", "t": J.gi(J.call_static("Object", "keys", [L_GameAppr.APPR_TEMPS]), 0.0), "o": J.gi(J.call_static("Object", "keys", [L_GameAppr.APPR_FROM]), 0.0), "lvl": 5.0, "loy": 60.0, "army": [], "log": [], "task": {"k": "pit"}}])
			var h_36 = L_UiTown.apprBoardLine()
			J.fcall(ok_7, [((not J.mc_test(_RE135, h_36)) if (h_36 is Array or h_36 is Dictionary or (h_36 and h_36 == h_36)) else h_36), h_36])
			var _t338 = J.mc_test(_RE136, h_36)
			J.fcall(ok_7, [(J.mc_test(_RE137, h_36) if (_t338 is Array or _t338 is Dictionary or (_t338 and _t338 == _t338)) else _t338)])
			J.fcall(ok_7, [J.mc_test(_RE138, h_36)])
			J.fcall(ok_7, [(not J.eq(L_UiView.trText("Apprentices: 1 on an expedition (set at the Library)."), "Apprentices: 1 on an expedition (set at the Library)."))])
		J.fcall(test_7, ["Hunt finds: the Board names every apprentice task (crypt, Pit, expedition) and links the Library page", _f337])
		var _f339 = func():
			var _f340 = func(t_10 = null):
				return (t_10.get("wrong") if t_10 is Dictionary else J.g(t_10, "wrong"))
			return J.mc_flatMap(J.call_static("Object", "values", [L_GameData.TERMS]), _f340)
		var WRONG = _f339
		var _f341 = func(txt = null):
			var _f342 = func(w_2 = null):
				return J.mc_test(J.new_obj("RegExp", [(("(^|[^A-Za-z])" + J.mc_replace(w_2, J.re("[.*+?^${}()|[\\]\\\\]", "g"), "\\$&")) + "($|[^A-Za-z])")]), txt)
			return J.mc_filter(J.fcall(WRONG, []), _f342)
		var hits = _f341
		var _f343 = func(h_37 = null):
			return J.mc_replace(h_37, J.re(" (data-[a-z]+|class|id|for|aria-labelledby|style)=\"[^\"]*\"", "g"), "")
		var visible = _f343
		var _f344 = func():
			var _f345 = func(_p0 = null):
				var k_22 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				var t_11 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
				return J.fcall(ok_7, [(J.call_static("Array", "isArray", [(t_11.get("wrong") if t_11 is Dictionary else J.g(t_11, "wrong"))]) if J.t(((t_11.get("tr") if t_11 is Dictionary else J.g(t_11, "tr")) if J.t((t_11.get("en") if t_11 is Dictionary else J.g(t_11, "en"))) else (t_11.get("en") if t_11 is Dictionary else J.g(t_11, "en")))) else ((t_11.get("tr") if t_11 is Dictionary else J.g(t_11, "tr")) if J.t((t_11.get("en") if t_11 is Dictionary else J.g(t_11, "en"))) else (t_11.get("en") if t_11 is Dictionary else J.g(t_11, "en")))), k_22])
			J.mc_forEach(J.call_static("Object", "entries", [L_GameData.TERMS]), _f345)
			J.fcall(rich, [])
			var seen_3 = []
			for H_9 in J.iter(L_UiScreens.HOMES):
				for x_18 in J.iter(L_UiScreens.homeSubs(H_9)):
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = (x_18[0] if x_18 is Array and x_18.size() > 0 else J.gi(x_18, 0.0))
					else: J.sk(L_UiIcons.ui, "tab", (x_18[0] if x_18 is Array and x_18.size() > 0 else J.gi(x_18, 0.0)))
					var h_38 = J.fcall(visible, [J.fcall(renderAll_7, [(x_18[0] if x_18 is Array and x_18.size() > 0 else J.gi(x_18, 0.0))])])
					var w_3 = J.fcall(hits, [h_38])
					if J.t((float(w_3.size()) if w_3 is Array else J.length_(w_3))):
						J.mc_push(seen_3, ((J.s((x_18[0] if x_18 is Array and x_18.size() > 0 else J.gi(x_18, 0.0))) + ": ") + J.mc_join(w_3)))
						pass
					pass
				pass
			for _it346 in J.iter(L_UiCodex.CODEX):
				var k_23 = (_it346[0] if _it346 is Array and _it346.size() > 0 else J.gi(_it346, 0.0))
				var _t347 = L_UiCodex.codexSection(k_23)
				var w_4 = J.fcall(hits, [J.fcall(visible, [(_t347 if (_t347 is Array or _t347 is Dictionary or (_t347 and _t347 == _t347)) else "")])])
				if J.t((float(w_4.size()) if w_4 is Array else J.length_(w_4))):
					J.mc_push(seen_3, ((("codex " + J.s(k_23)) + ": ") + J.mc_join(w_4)))
					pass
				pass
			var _f348 = func(t_12 = null):
				var w_5 = J.fcall(hits, [((J.s((t_12.get("t") if t_12 is Dictionary else J.g(t_12, "t"))) + " ") + J.s((t_12.get("m") if t_12 is Dictionary else J.g(t_12, "m"))))])
				if J.t((float(w_5.size()) if w_5 is Array else J.length_(w_5))):
					J.mc_push(seen_3, ((("tip " + J.s((t_12.get("id") if t_12 is Dictionary else J.g(t_12, "id")))) + ": ") + J.mc_join(w_5)))
					pass
			J.mc_forEach(L_GameSkillsMarket.TIPS, _f348)
			var _f349 = func(t_13 = null):
				var w_6 = J.fcall(hits, [((J.s((t_13.get("name") if t_13 is Dictionary else J.g(t_13, "name"))) + " ") + J.s((J.g(t_13, "req") if J.t(J.g(t_13, "req")) else "")))])
				if J.t((float(w_6.size()) if w_6 is Array else J.length_(w_6))):
					J.mc_push(seen_3, ((("title " + J.s((t_13.get("id") if t_13 is Dictionary else J.g(t_13, "id")))) + ": ") + J.mc_join(w_6)))
					pass
			J.mc_forEach(L_GamePlayer.TITLES, _f349)
			var _f350 = func(u_6 = null):
				var w_7 = J.fcall(hits, [((J.s((u_6.get("name") if u_6 is Dictionary else J.g(u_6, "name"))) + " ") + J.s((u_6.get("hint") if u_6 is Dictionary else J.g(u_6, "hint"))))])
				if J.t((float(w_7.size()) if w_7 is Array else J.length_(w_7))):
					J.mc_push(seen_3, ((("road " + J.s((u_6.get("id") if u_6 is Dictionary else J.g(u_6, "id")))) + ": ") + J.mc_join(w_7)))
					pass
			J.mc_forEach(L_GamePacing.UNLOCK, _f350)
			var _f351 = func(k_24 = null):
				var w_8 = J.fcall(hits, [((J.s(J.g(J.gi(L_GamePhasesTown.BUILD, k_24), "name")) + " ") + J.s(J.g(J.gi(L_GamePhasesTown.BUILD, k_24), "desc")))])
				if J.t((float(w_8.size()) if w_8 is Array else J.length_(w_8))):
					J.mc_push(seen_3, ((("building " + J.s(k_24)) + ": ") + J.mc_join(w_8)))
					pass
			J.mc_forEach(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), _f351)
			J.fcall(eq_7, [J.mc_join(seen_3, " | "), "", "no wrong forms"])
			J.fcall(ok_7, [J.mc_includes(J.fcall(hits, ["Put it on the bench."]), "bench"), "a planted form is caught"])
			J.fcall(eq_7, [J.mc_join(J.fcall(hits, ["the workbench"])), "", "a longer word is not"])
			J.fcall(ok_7, [((not J.eq(L_UiView.trText("War table"), "War table")) if J.t(J.eq(J.g((L_GamePhasesTown.BUILD.get("war") if L_GamePhasesTown.BUILD is Dictionary else J.g(L_GamePhasesTown.BUILD, "war")), "name"), "War table")) else J.eq(J.g((L_GamePhasesTown.BUILD.get("war") if L_GamePhasesTown.BUILD is Dictionary else J.g(L_GamePhasesTown.BUILD, "war")), "name"), "War table")), "the War table is one place, in Turkish too"])
		J.fcall(test_7, ["Glossary: one word per thing; no wrong form in any page, the Codex, tips, titles or the road ahead", _f344])
		var _f352 = func():
			J.fcall(rich, [])
			var _f353 = func(k_25 = null):
				return (not J.t(J.g(J.gi(L_GameData.ITEM, k_25), "uq")))
			var ids_1 = J.mc_filter(J.call_static("Object", "keys", [L_GameData.ITEM]), _f353)
			var i_10 = 0.0
			var _first354 = true
			while true:
				if not _first354:
					i_10 = J.n(i_10) + 1.0
					pass
				_first354 = false
				if not (J.lt(i_10, 120.0)):
					break
				var _o355 = L_GameData.S
				var _t356 = J.n((_o355.get("uid") if _o355 is Dictionary else J.g(_o355, "uid")))
				if _o355 is Dictionary: _o355["uid"] = _t356 + 1.0
				else: J.sk(_o355, "uid", _t356 + 1.0)
				J.mc_push((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), {"u": (_t356 + 1.0), "id": J.gi(ids_1, J.mod(i_10, (float(ids_1.size()) if ids_1 is Array else J.length_(ids_1))))})
				pass
			J.fcall(eq_7, [L_UiPanels.BAG_PAGE, 30.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
			else: J.sk(L_UiIcons.ui, "tab", "gear")
			var h_39 = J.fcall(renderAll_7, ["bag"])
			var _t357 = J.mc_match(L_UiHero.bagHTML(), J.re("data-a=\"equip\"", "g"))
			J.fcall(eq_7, [J.length_((_t357 if (_t357 is Array or _t357 is Dictionary or (_t357 and _t357 == _t357)) else [])), 30.0, "a page of 30"])
			J.fcall(ok_7, [((float(h_39.size()) if h_39 is Array else J.length_(h_39)) < (200.0 * 1024.0)), (("the whole Gear page " + J.s(J.m_round(J.div((float(h_39.size()) if h_39 is Array else J.length_(h_39)), 1024.0)))) + " KB")])
			J.mcall(L_UiInput.ACTIONS, "bagsl", ["weapon"])
			J.fcall(eq_7, [(L_Scenes.VIEW.get("bag") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "bag")), "weapon"])
			h_39 = L_UiHero.bagHTML()
			var _f358 = func(m_17 = null):
				var _f359 = func(it_3 = null):
					return J.eq((it_3.get("u") if it_3 is Dictionary else J.g(it_3, "u")), J.n((m_17[1] if m_17 is Array and m_17.size() > 1 else J.gi(m_17, 1.0))))
				return J.eq(J.g(J.gi(L_GameData.ITEM, J.g(J.mc_find((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f359), "id")), "slot"), "weapon")
			var _t360 = (not J.mc_test(_RE139, h_39))
			J.fcall(ok_7, [(_t360 if (_t360 is Array or _t360 is Dictionary or (_t360 and _t360 == _t360)) else J.mc_every(J.concat_all([J.to_array(J.mc_matchAll(h_39, J.re("data-a=\"equip\" data-k=\"(\\d+)\"", "g")))]), _f358)), "weapons only"])
			J.fcall(ok_7, [((float(h_39.size()) if h_39 is Array else J.length_(h_39)) < (150.0 * 1024.0)), (("a filtered page is light: " + J.s(J.m_round(J.div((float(h_39.size()) if h_39 is Array else J.length_(h_39)), 1024.0)))) + " KB")])
			J.mcall(L_UiInput.ACTIONS, "bagsl", ["nope"])
			J.fcall(eq_7, [(L_Scenes.VIEW.get("bag") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "bag")), "all"])
			var b_14 = L_UiLedger.bestiaryHTML()
			J.fcall(ok_7, [((float(b_14.size()) if b_14 is Array else J.length_(b_14)) < (120.0 * 1024.0)), (("bestiary " + J.s(J.m_round(J.div((float(b_14.size()) if b_14 is Array else J.length_(b_14)), 1024.0)))) + " KB")])
			var _t361 = J.mc_match(b_14, J.re("data-a=\"besg\"", "g"))
			J.fcall(ok_7, [(J.length_((_t361 if (_t361 is Array or _t361 is Dictionary or (_t361 and _t361 == _t361)) else [])) >= ((float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)) - 1.0)), "the other gates fold to one line"])
			J.mcall(L_UiInput.ACTIONS, "besg", ["0"])
			J.fcall(ok_7, [J.mc_test(_RE140, L_UiLedger.bestiaryHTML()), "a gate opens on a press"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ttf"] = "all"
			else: J.sk(L_UiIcons.ui, "ttf", "all")
			var t_14 = L_UiLedger.titlesHTML()
			J.fcall(ok_7, [((float(t_14.size()) if t_14 is Array else J.length_(t_14)) < (80.0 * 1024.0)), (("Collection " + J.s(J.m_round(J.div((float(t_14.size()) if t_14 is Array else J.length_(t_14)), 1024.0)))) + " KB")])
			J.fcall(ok_7, [J.mc_test(_RE141, t_14), "families fold"])
		J.fcall(test_7, ["Heavy pages: the bag pages at 30 with a slot filter it remembers; the bestiary opens one gate, the Collection one family", _f352])
	J.fcall(_f296, [])
	var _f362 = func():
		var test_8 = [null]
		var ok_8 = [null]
		var eq_8 = [null]
		var fresh_8 = [null]
		var foe_7 = [null]
		var arena_7 = [null]
		var mkMinion_7 = [null]
		var give_7 = [null]
		var renderAll_8 = [null]
		var TABS_5 = [null]
		var richState_6 = [null]
		var tr_1 = [null]
		var med = [null]
		var lateSave = [null]
		var _fn363 = func():
			J.fcall(richState_6[0], [])
			var _f364 = func(id = null):
				return (not J.t(J.g(J.gi(L_GameData.ITEM, id), "uq")))
			var ids_2 = J.mc_filter(J.call_static("Object", "keys", [L_GameData.ITEM]), _f364)
			while (J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))) < 520.0):
				J.fcall(give_7[0], [J.gi(ids_2, J.mod(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), (float(ids_2.size()) if ids_2 is Array else J.length_(ids_2))))])
				pass
			var _f365 = func(it_4 = null, i_11 = null):
				if ((J.t(J.mod(i_11, 2.0)) and not J.t(J.g(J.gi(L_GameData.ITEM, (it_4.get("id") if it_4 is Dictionary else J.g(it_4, "id"))), "uq"))) and not J.t((it_4.get("ro") if it_4 is Dictionary else J.g(it_4, "ro")))):
					if it_4 is Dictionary: it_4["ro"] = L_GameData.rollItem((it_4.get("id") if it_4 is Dictionary else J.g(it_4, "id")), true)
					else: J.sk(it_4, "ro", L_GameData.rollItem((it_4.get("id") if it_4 is Dictionary else J.g(it_4, "id")), true))
					pass
			J.mc_forEach((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f365)
			var _f366 = func(n_5 = null):
				return (not J.mc_includes(L_GameData.TW_BOSS, n_5))
			var names_1 = J.mc_filter(L_GamePlayer.allNames(), _f366)
			var i_12 = J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
			var _first367 = true
			while true:
				if not _first367:
					i_12 = J.n(i_12) + 1.0
					pass
				_first367 = false
				if not (J.lt(i_12, 40.0)):
					break
				J.fcall(mkMinion_7[0], [{"name": J.gi(names_1, J.mod(i_12, (float(names_1.size()) if names_1 is Array else J.length_(names_1)))), "kind": J.gi(names_1, J.mod(i_12, (float(names_1.size()) if names_1 is Array else J.length_(names_1)))), "lvl": (30.0 + J.mod(i_12, 20.0)), "lvl0": 20.0, "stage": J.mod(i_12, 4.0), "traits": ["thick", "vicious"]}])
				pass
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])
			else: J.sk(L_GameData.S, "reserve", ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))
			var i_13 = 0.0
			var _first368 = true
			while true:
				if not _first368:
					i_13 = J.n(i_13) + 1.0
					pass
				_first368 = false
				if not (J.lt(i_13, 20.0)):
					break
				var m_18 = J.fcall(mkMinion_7[0], [{"name": J.gi(names_1, i_13), "kind": J.gi(names_1, i_13), "lvl": 25.0}])
				J.mc_pop((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
				J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_18)
				pass
			var _f369 = func(_u = null, i_14 = null):
				return {"nick": ("N" + J.s(i_14)), "name": "Tunnel Rat", "kind": "Tunnel Rat", "rk": 0.0, "st": J.mod(i_14, 3.0), "lvl": (10.0 + J.mod(i_14, 40.0)), "day": i_14, "tr": ["thick"], "role": "striker"}
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.call_static("Array", "from", [{"length": L_GamePhasesTown.MEM_MAX}, _f369])
			else: J.sk(L_GameData.S, "memorial", J.call_static("Array", "from", [{"length": L_GamePhasesTown.MEM_MAX}, _f369]))
			var _f370 = func(_u_1 = null, i_15 = null):
				var _f371 = func(_u_2 = null, j = null):
					return [(1.0 + J.shr(j, 2.0)), (("Line " + J.s(j)) + " of a long fight in the dark."), ""]
				return {"d": J.add(30.0, i_15), "g": i_15, "room": 2.0, "lv": 30.0, "turns": J.call_static("Array", "from", [{"length": L_GameLost.TJ_MAX}, _f371]), "hp": {"1": [100.0, 200.0, 3.0, 5.0]}, "foes": [{"n": "Tunnel Rat", "hp": 5.0, "mx": 90.0}], "fb": {"n": "Tunnel Rat", "k": "hit"}}
			if L_GameData.S is Dictionary: L_GameData.S["lost"] = J.call_static("Array", "from", [{"length": L_GameLost.LOST_N}, _f370])
			else: J.sk(L_GameData.S, "lost", J.call_static("Array", "from", [{"length": L_GameLost.LOST_N}, _f370]))
			L_GamePlayer.syncArmy()
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			return L_GameData.S
		lateSave[0] = _fn363
		var _d372 = J.g(J.builtin("window"), "LOTD_T")
		test_8[0] = (_d372.get("test") if _d372 is Dictionary else J.g(_d372, "test"))
		ok_8[0] = (_d372.get("ok") if _d372 is Dictionary else J.g(_d372, "ok"))
		eq_8[0] = (_d372.get("eq") if _d372 is Dictionary else J.g(_d372, "eq"))
		fresh_8[0] = (_d372.get("fresh") if _d372 is Dictionary else J.g(_d372, "fresh"))
		foe_7[0] = (_d372.get("foe") if _d372 is Dictionary else J.g(_d372, "foe"))
		arena_7[0] = (_d372.get("arena") if _d372 is Dictionary else J.g(_d372, "arena"))
		mkMinion_7[0] = (_d372.get("mkMinion") if _d372 is Dictionary else J.g(_d372, "mkMinion"))
		give_7[0] = (_d372.get("give") if _d372 is Dictionary else J.g(_d372, "give"))
		renderAll_8[0] = (_d372.get("renderAll") if _d372 is Dictionary else J.g(_d372, "renderAll"))
		TABS_5[0] = (_d372.get("TABS") if _d372 is Dictionary else J.g(_d372, "TABS"))
		richState_6[0] = (_d372.get("richState") if _d372 is Dictionary else J.g(_d372, "richState"))
		var _f373 = func(s_5 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs374 = J.exc_save()
			var _rv375 = L_UiView.trText(s_5)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv375
		tr_1[0] = _f373
		var _f376 = func(f_6 = null):
			J.fcall(f_6, [])
			var t_15 = []
			var i_16 = 0.0
			var _first377 = true
			while true:
				if not _first377:
					i_16 = J.n(i_16) + 1.0
					pass
				_first377 = false
				if not (J.lt(i_16, 5.0)):
					break
				var a_14 = J.call_static("performance", "now", [])
				J.fcall(f_6, [])
				J.mc_push(t_15, (J.n(J.call_static("performance", "now", [])) - J.n(a_14)))
				pass
			var _f378 = func(a_15 = null, b_15 = null):
				return (J.n(a_15) - J.n(b_15))
			return J.gi(J.mc_sort(t_15, _f378), 2.0)
		med[0] = _f376
		var _f379 = func():
			J.fcall(lateSave[0], [])
			J.fcall(eq_8[0], [(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))), 60.0])
			J.fcall(ok_8[0], [(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))) >= 500.0)])
			var got = []
			var K_1 = (J.g(J.builtin("window"), "LOTD_PERF_K") if J.t(J.g(J.builtin("window"), "LOTD_PERF_K")) else 1.0)
			for t_16 in J.iter(TABS_5[0]):
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = t_16
				else: J.sk(L_UiIcons.ui, "tab", t_16)
				var _f380 = func():
					if L_UiInput.PAINTED is Dictionary: L_UiInput.PAINTED["top"] = null
					else: J.sk(L_UiInput.PAINTED, "top", null)
					J.fcall(L_UiInput.render, [])
				var ms_1 = J.fcall(med[0], [_f380])
				J.mc_push(got, ((J.s(t_16) + " ") + J.mc_toFixed(ms_1, 1.0)))
				J.fcall(ok_8[0], [J.lt(ms_1, (J.n(K_1) * (50.0 if ((t_16 is String and t_16 == "town") or (t_16 is String and t_16 == "army")) else 100.0))), (((("tab " + J.s(t_16)) + ": ") + J.mc_toFixed(ms_1, 1.0)) + " ms")])
				pass
			J.fcall(arena_7[0], [[J.fcall(foe_7[0], [{"hp": 1000000000.0}]), J.fcall(foe_7[0], [{"hp": 1000000000.0}]), J.fcall(foe_7[0], [{"hp": 1000000000.0}])]])
			var _f381 = func():
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				L_GameRuns.act("strike")
			var turn = J.fcall(med[0], [_f381])
			J.fcall(ok_8[0], [J.lt(turn, (J.n(K_1) * 16.0)), (("a battle turn: " + J.mc_toFixed(turn, 1.0)) + " ms")])
			if J.gt(K_1, 1.0):
				J.call_static("console", "log", [((("render times (ms): " + J.mc_join(got, ", ")) + ", battle turn ") + J.mc_toFixed(turn, 1.0))])
				pass
			J.fcall(ok_8[0], [(J.lt((L_GamePlayer.TAB.get("size") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "size")), L_GamePlayer.SAVE_WARN) if J.t(J.gt((L_GamePlayer.TAB.get("size") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "size")), 0.0)) else J.gt((L_GamePlayer.TAB.get("size") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "size")), 0.0)), ("the save stays well under the warning: " + J.s((L_GamePlayer.TAB.get("size") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "size"))))])
		J.fcall(test_8[0], ["A late save: every tab renders within budget (Town and Army under 50 ms) and a battle turn under 16 ms", _f379])
		var _f382 = func():
			J.fcall(lateSave[0], [])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
			else: J.sk(L_UiIcons.ui, "tab", "gear")
			var _f383 = func(h_40 = null):
				var _t384 = J.mc_match(h_40, J.re("data-a=\"equip\"", "g"))
				return J.length_((_t384 if (_t384 is Array or _t384 is Dictionary or (_t384 and _t384 == _t384)) else []))
			var eqN = _f383
			var h_41 = J.fcall(renderAll_8[0], ["bag"])
			J.fcall(eq_8[0], [J.fcall(eqN, [h_41]), L_UiPanels.BAG_PAGE])
			J.fcall(ok_8[0], [J.mc_test(J.new_obj("RegExp", [(((("Show " + J.s(L_UiPanels.BAG_PAGE)) + " more \\(") + J.s((J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))) - J.n(L_UiPanels.BAG_PAGE)))) + " not shown\\)")]), h_41)])
			J.mcall(L_UiInput.ACTIONS, "bagmore", [])
			J.fcall(eq_8[0], [J.fcall(eqN, [J.fcall(renderAll_8[0], ["more"])]), (2.0 * J.n(L_UiPanels.BAG_PAGE))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["bagN"] = 10000.0
			else: J.sk(L_UiIcons.ui, "bagN", 10000.0)
			h_41 = J.fcall(renderAll_8[0], ["all"])
			var _f385 = func(it_5 = null):
				return it_5
			J.fcall(eq_8[0], [J.fcall(eqN, [h_41]), J.length_(J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f385))])
			J.fcall(ok_8[0], [(not J.mc_test(_RE142, h_41))])
			J.fcall(ok_8[0], [(not J.eq(J.fcall(tr_1[0], ["Show 60 more (460 not shown)"]), "Show 60 more (460 not shown)")), "Turkish"])
		J.fcall(test_8[0], [("A long bag shows " + "60 pieces at a time, with Show more"), _f382])
		var _f386 = func():
			J.fcall(lateSave[0], [])
			var _f387 = func(_u_3 = null, i_17 = null):
				return {"d": i_17, "g": 0.0, "f0": 0.0, "f1": 0.0, "rooms": 1.0, "kills": 1.0, "xp": 1.0, "gold": 1.0, "items": 0.0, "raised": 0.0, "mod": null, "res": "cleared"}
			if L_GameData.S is Dictionary: L_GameData.S["hist"] = J.call_static("Array", "from", [{"length": J.add(L_GameGateRules.HIST_N, 30.0)}, _f387])
			else: J.sk(L_GameData.S, "hist", J.call_static("Array", "from", [{"length": J.add(L_GameGateRules.HIST_N, 30.0)}, _f387]))
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = J.mc_concat((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), (L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")))
			else: J.sk(L_GameData.S, "memorial", J.mc_concat((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), (L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))))
			if L_GameData.S is Dictionary: L_GameData.S["lost"] = J.mc_concat((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")), (L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")))
			else: J.sk(L_GameData.S, "lost", J.mc_concat((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")), (L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost"))))
			var g_3 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_8[0], [J.length_((g_3.get("hist") if g_3 is Dictionary else J.g(g_3, "hist"))), L_GameGateRules.HIST_N])
			J.fcall(ok_8[0], [J.le(J.length_((g_3.get("memorial") if g_3 is Dictionary else J.g(g_3, "memorial"))), L_GamePhasesTown.MEM_MAX)])
			J.fcall(eq_8[0], [J.length_((g_3.get("lost") if g_3 is Dictionary else J.g(g_3, "lost"))), L_GameLost.LOST_N])
			var _f388 = func(x_19 = null):
				return J.le(J.length_((x_19.get("turns") if x_19 is Dictionary else J.g(x_19, "turns"))), L_GameLost.TJ_MAX)
			J.fcall(ok_8[0], [J.mc_every((g_3.get("lost") if g_3 is Dictionary else J.g(g_3, "lost")), _f388)])
			var r_4 = J.fcall(arena_7[0], [[J.fcall(foe_7[0], [{"hp": 1000000000.0}])]])
			if r_4 is Dictionary: r_4["tj"] = []
			else: J.sk(r_4, "tj", [])
			var i_18 = 0.0
			var _first389 = true
			while true:
				if not _first389:
					i_18 = J.n(i_18) + 1.0
					pass
				_first389 = false
				if not (J.lt(i_18, J.add(L_GameLost.TJ_MAX, 40.0))):
					break
				J.fcall(L_GameRuns.log_, [J.mc_repeat("x", 400.0)])
				pass
			J.fcall(eq_8[0], [J.length_((r_4.get("tj") if r_4 is Dictionary else J.g(r_4, "tj"))), L_GameLost.TJ_MAX])
			var _f390 = func(t_17 = null):
				return J.le(J.length_((t_17[1] if t_17 is Array and t_17.size() > 1 else J.gi(t_17, 1.0))), L_GameLost.TJ_LINE)
			J.fcall(ok_8[0], [J.mc_every((r_4.get("tj") if r_4 is Dictionary else J.g(r_4, "tj")), _f390)])
		J.fcall(test_8[0], ["Saves stay bounded: History, Memorial, lost rooms and the turn journal keep their caps through a load", _f386])
		var _f391 = func():
			J.fcall(fresh_8[0], [5.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			var h_42 = J.fcall(renderAll_8[0], ["settings"])
			J.fcall(ok_8[0], [J.mc_test(_RE143, h_42)])
			var keep_2 = L_GamePlayer.save
			var _xs392 = J.exc_save()
			var _f393 = func():
				pass
			L_GamePlayer.save = _f393
			pass
			if J.exc == null:
				if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["size"] = J.add(L_GamePlayer.SAVE_WARN, 100000.0)
				else: J.sk(L_GamePlayer.TAB, "size", J.add(L_GamePlayer.SAVE_WARN, 100000.0))
				pass
				if J.exc == null:
					h_42 = J.fcall(renderAll_8[0], ["big"])
					pass
					if J.exc == null:
						var _t394 = J.mc_test(_RE144, h_42)
						J.fcall(ok_8[0], [(J.mc_test(_RE145, h_42) if (_t394 is Array or _t394 is Dictionary or (_t394 and _t394 == _t394)) else _t394)])
						pass
						if J.exc == null:
							if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["size"] = 1000.0
							else: J.sk(L_GamePlayer.TAB, "size", 1000.0)
							pass
							if J.exc == null:
								if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["full"] = true
								else: J.sk(L_GamePlayer.TAB, "full", true)
								pass
								if J.exc == null:
									if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
									else: J.sk(L_UiIcons.ui, "tab", "gates")
									pass
									if J.exc == null:
										h_42 = J.fcall(renderAll_8[0], ["full"])
										pass
										if J.exc == null:
											J.fcall(ok_8[0], [J.mc_test(_RE146, h_42)])
											pass
											if J.exc == null:
												if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["full"] = false
												else: J.sk(L_GamePlayer.TAB, "full", false)
												pass
												if J.exc == null:
													J.fcall(ok_8[0], [(not J.mc_test(_RE146, J.fcall(renderAll_8[0], ["ok"])))])
													pass
			L_GamePlayer.save = keep_2
			if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["size"] = 0.0
			else: J.sk(L_GamePlayer.TAB, "size", 0.0)
			if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["full"] = false
			else: J.sk(L_GamePlayer.TAB, "full", false)
			J.exc_restore(_xs392)
			var set_ = J.g(J.builtin("localStorage"), "setItem")
			var _xs395 = J.exc_save()
			var _f396 = func():
				J.throw_(J.new_obj("Error", ["QuotaExceededError"]))
				return null
			J.sk(J.builtin("localStorage"), "setItem", _f396)
			pass
			if J.exc == null:
				var _o397 = L_GameData.S
				var _t398 = J.n(J.g(_o397, "gold"))
				J.sk_acc(_o397, "gold", _t398 + 1.0)
				pass
				if J.exc == null:
					J.fcall(L_GamePlayer.save, [])
					pass
					if J.exc == null:
						J.fcall(ok_8[0], [(L_GamePlayer.TAB.get("full") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "full")), "a refused write is caught"])
						pass
			J.sk(J.builtin("localStorage"), "setItem", set_)
			J.exc_restore(_xs395)
			var _o399 = L_GameData.S
			var _t400 = J.n(J.g(_o399, "gold"))
			J.sk_acc(_o399, "gold", _t400 + 1.0)
			J.fcall(L_GamePlayer.save, [])
			J.fcall(ok_8[0], [(not J.t((L_GamePlayer.TAB.get("full") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "full"))))])
		J.fcall(test_8[0], ["Save size: the Settings page shows it; a large save and a refused write warn on every screen", _f391])
		var _f401 = func():
			var M = {"none": [1.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 1.0], "prot": [0.152286, 1.052583, (-0.204868), 0.114503, 0.786281, 0.099216, (-0.003882), (-0.048116), 1.051998], "deut": [0.367322, 0.860646, (-0.227968), 0.280085, 0.672501, 0.047413, (-0.01182), 0.04294, 0.968881], "trit": [1.255528, (-0.076749), (-0.178779), (-0.078411), 0.930809, 0.147602, 0.004733, 0.691367, 0.3039]}
			var _f402 = func(c_19 = null):
				c_19 = J.div(J.n(c_19), 255.0)
				return (J.div(J.n(c_19), 12.92) if J.le(c_19, 0.04045) else J.m_pow(J.div(J.n(J.add(c_19, 0.055)), 1.055), 2.4))
			var lin = _f402
			var _f403 = func(h_43 = null):
				var _f404 = func(i_19 = null):
					return J.fcall(lin, [J.parse_int(J.mc_slice(h_43, i_19, J.add(i_19, 2.0)), 16.0)])
				return J.mc_map([1.0, 3.0, 5.0], _f404)
			var rgb = _f403
			var _f405 = func(_p0 = null):
				var r_5 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				var g_4 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
				var b_16 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
				var _f406 = func(v_2 = null):
					return J.m_max_v([0.0, v_2])
				var _t407 = J.mc_map([r_5, g_4, b_16], _f406)
				r_5 = (_t407[0] if _t407 is Array and _t407.size() > 0 else J.gi(_t407, 0.0))
				g_4 = (_t407[1] if _t407 is Array and _t407.size() > 1 else J.gi(_t407, 1.0))
				b_16 = (_t407[2] if _t407 is Array and _t407.size() > 2 else J.gi(_t407, 2.0))
				var _f408 = func(t_18 = null):
					return (J.m_cbrt(t_18) if J.gt(t_18, 0.008856) else ((7.787 * J.n(t_18)) + J.div(16.0, 116.0)))
				var f_7 = _f408
				var X = J.fcall(f_7, [J.div((((J.n(r_5) * 0.4124) + (J.n(g_4) * 0.3576)) + (J.n(b_16) * 0.1805)), 0.95047)])
				var Y = J.fcall(f_7, [(((J.n(r_5) * 0.2126) + (J.n(g_4) * 0.7152)) + (J.n(b_16) * 0.0722))])
				var Z = J.fcall(f_7, [J.div((((J.n(r_5) * 0.0193) + (J.n(g_4) * 0.1192)) + (J.n(b_16) * 0.9505)), 1.08883)])
				return [((116.0 * J.n(Y)) - 16.0), (500.0 * (J.n(X) - J.n(Y))), (200.0 * (J.n(Y) - J.n(Z)))]
			var lab = _f405
			for m_19 in J.keys(M):
				var a_16 = J.gi(M, m_19)
				var _f409 = func(t_19 = null):
					var _d410 = J.fcall(rgb, [J.g(J.gi(L_FxCues.DT_FX, t_19), "c")])
					var r_6 = (_d410[0] if _d410 is Array and _d410.size() > 0 else J.gi(_d410, 0.0))
					var g_5 = (_d410[1] if _d410 is Array and _d410.size() > 1 else J.gi(_d410, 1.0))
					var b_17 = (_d410[2] if _d410 is Array and _d410.size() > 2 else J.gi(_d410, 2.0))
					return J.fcall(lab, [[(((J.n((a_16[0] if a_16 is Array and a_16.size() > 0 else J.gi(a_16, 0.0))) * J.n(r_6)) + (J.n((a_16[1] if a_16 is Array and a_16.size() > 1 else J.gi(a_16, 1.0))) * J.n(g_5))) + (J.n((a_16[2] if a_16 is Array and a_16.size() > 2 else J.gi(a_16, 2.0))) * J.n(b_17))), (((J.n((a_16[3] if a_16 is Array and a_16.size() > 3 else J.gi(a_16, 3.0))) * J.n(r_6)) + (J.n((a_16[4] if a_16 is Array and a_16.size() > 4 else J.gi(a_16, 4.0))) * J.n(g_5))) + (J.n((a_16[5] if a_16 is Array and a_16.size() > 5 else J.gi(a_16, 5.0))) * J.n(b_17))), (((J.n((a_16[6] if a_16 is Array and a_16.size() > 6 else J.gi(a_16, 6.0))) * J.n(r_6)) + (J.n((a_16[7] if a_16 is Array and a_16.size() > 7 else J.gi(a_16, 7.0))) * J.n(g_5))) + (J.n((a_16[8] if a_16 is Array and a_16.size() > 8 else J.gi(a_16, 8.0))) * J.n(b_17)))]])
				var L__3 = J.mc_map(L_GameData.DT_IDS, _f409)
				var i_20 = 0.0
				var _first411 = true
				while true:
					if not _first411:
						i_20 = J.n(i_20) + 1.0
						pass
					_first411 = false
					if not (J.lt(i_20, (float(L__3.size()) if L__3 is Array else J.length_(L__3)))):
						break
					var j_1 = J.add(i_20, 1.0)
					var _first412 = true
					while true:
						if not _first412:
							j_1 = J.n(j_1) + 1.0
							pass
						_first412 = false
						if not (J.lt(j_1, (float(L__3.size()) if L__3 is Array else J.length_(L__3)))):
							break
						var d_7 = J.m_hypot((J.n(J.gi(J.gi(L__3, i_20), 0.0)) - J.n(J.gi(J.gi(L__3, j_1), 0.0))), (J.n(J.gi(J.gi(L__3, i_20), 1.0)) - J.n(J.gi(J.gi(L__3, j_1), 1.0))), (J.n(J.gi(J.gi(L__3, i_20), 2.0)) - J.n(J.gi(J.gi(L__3, j_1), 2.0))))
						J.fcall(ok_8[0], [J.ge(d_7, 12.0), ((((((J.s(m_19) + ": ") + J.s(J.gi(L_GameData.DT_IDS, i_20))) + " and ") + J.s(J.gi(L_GameData.DT_IDS, j_1))) + " ") + J.mc_toFixed(d_7, 1.0))])
						pass
					pass
				pass
			for t_20 in J.iter(L_GameData.DT_IDS):
				var _f413 = func(i_21 = null):
					return J.div(J.parse_int(J.mc_slice(J.g(J.gi(L_FxCues.DT_FX, t_20), "c"), i_21, J.add(i_21, 2.0)), 16.0), 255.0)
				var _d414 = J.mc_map([1.0, 3.0, 5.0], _f413)
				var r_7 = (_d414[0] if _d414 is Array and _d414.size() > 0 else J.gi(_d414, 0.0))
				var g_6 = (_d414[1] if _d414 is Array and _d414.size() > 1 else J.gi(_d414, 1.0))
				var b_18 = (_d414[2] if _d414 is Array and _d414.size() > 2 else J.gi(_d414, 2.0))
				var mx = J.m_max_v([r_7, g_6, b_18])
				var mn = J.m_min_v([r_7, g_6, b_18])
				var d_8 = (J.n(mx) - J.n(mn))
				var hue = (((J.mod(J.div((J.n(g_6) - J.n(b_18)), J.n(d_8)), 6.0) if J.eq(mx, r_7) else ((J.div((J.n(b_18) - J.n(r_7)), J.n(d_8)) + 2.0) if J.eq(mx, g_6) else (J.div((J.n(r_7) - J.n(g_6)), J.n(d_8)) + 4.0))) * 60.0) if (d_8 is Array or d_8 is Dictionary or (d_8 and d_8 == d_8)) else 0.0)
				var sat = (J.div(J.n(d_8), J.n(mx)) if (mx is Array or mx is Dictionary or (mx and mx == mx)) else 0.0)
				J.fcall(ok_8[0], [(not ((J.gt(sat, 0.2) and (J.mod(J.add(hue, 360.0), 360.0) >= 190.0)) and (J.mod(J.add(hue, 360.0), 360.0) <= 300.0))), ("not blue or purple: " + J.s(t_20))])
				pass
			if J.t(J.g(J.builtin("window"), "__css")):
				for t_21 in J.iter(L_GameData.DT_IDS):
					J.fcall(ok_8[0], [J.mc_includes(J.g(J.builtin("window"), "__css"), ((((".dt-" + J.s(t_21)) + "{color:") + J.s(J.g(J.gi(L_FxCues.DT_FX, t_21), "c"))) + "}")), ("the CSS class matches: " + J.s(t_21))])
					pass
				pass
			J.fcall(fresh_8[0], [30.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(ok_8[0], [J.mc_test(_RE147, J.fcall(renderAll_8[0], ["gates"])), "a type name carries its glyph"])
		J.fcall(test_8[0], ["Damage colours: apart under protanopia, deuteranopia and tritanopia, never blue or purple, always with their glyph", _f401])
		var _f415 = func():
			J.fcall(fresh_8[0], [5.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			var h_44 = J.fcall(renderAll_8[0], ["sizes"])
			for p_3 in J.iter(["90%", "100%", "110%", "120%", "130%"]):
				J.fcall(ok_8[0], [J.mc_includes(h_44, ((">" + J.s(p_3)) + "</button>")), p_3])
				pass
			J.mcall(L_UiInput.ACTIONS, "view", ["size|3"])
			J.fcall(ok_8[0], [J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["ts3"])])
			J.fcall(eq_8[0], [(L_Scenes.VIEW.get("size") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "size")), 3.0])
			J.mcall(L_UiInput.ACTIONS, "view", ["size|0"])
			J.fcall(ok_8[0], [(not J.t(J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "contains", ["ts3"])))])
			J.fcall(arena_7[0], [[J.fcall(foe_7[0], [{"hp": 1000000.0}])]])
			var i_22 = 0.0
			var _first416 = true
			while true:
				if not _first416:
					i_22 = J.n(i_22) + 1.0
					pass
				_first416 = false
				if not (J.lt(i_22, 6.0)):
					break
				J.fcall(L_GameRuns.log_, [("line " + J.s(i_22))])
				pass
			var w_9 = J.g(J.builtin("window"), "innerWidth")
			var _xs417 = J.exc_save()
			J.sk(J.builtin("window"), "innerWidth", 1200.0)
			pass
			if J.exc == null:
				var _t418 = (not J.mc_test(_RE148, J.fcall(renderAll_8[0], ["wide"])))
				J.fcall(ok_8[0], [(_t418 if (_t418 is Array or _t418 is Dictionary or (_t418 and _t418 == _t418)) else (L_Fx.FXS.get("on") if L_Fx.FXS is Dictionary else J.g(L_Fx.FXS, "on"))), "wide: the whole log"])
				pass
				if J.exc == null:
					J.sk(J.builtin("window"), "innerWidth", 360.0)
					pass
					if J.exc == null:
						J.fcall(ok_8[0], [J.mc_test(_RE148, J.fcall(renderAll_8[0], ["phone"])), "a phone: three lines and a toggle"])
						pass
			J.sk(J.builtin("window"), "innerWidth", w_9)
			J.exc_restore(_xs417)
		J.fcall(test_8[0], ["Text size: five steps from 90% to 130%, kept by the view; the phone shows the short battle log", _f415])
		var _f419 = func():
			var _f420 = func(title = null, ctl = null):
				var _f421 = func(sel = null):
					var _f422 = func():
						return title
					var _f423 = func(s_6 = null):
						return ({} if ((ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)) and J.mc_includes(s_6, "button")) else null)
					return (({"getAttribute": _f422, "closest": _f423} if (title is Array or title is Dictionary or (title and title == title)) else null) if (sel is String and sel == "[title]") else null)
				return {"closest": _f421}
			var el_1 = _f420
			J.fcall(eq_8[0], [L_UiInput.tsheetFor(J.fcall(el_1, ["+20% HP"])), "+20% HP"])
			J.fcall(eq_8[0], [L_UiInput.tsheetFor(J.fcall(el_1, ["Ready in 2 turns", true])), null, "a button"])
			J.fcall(eq_8[0], [L_UiInput.tsheetFor(J.fcall(el_1, [null])), null])
		J.fcall(test_8[0], ["Tooltips on touch: a tap on text with a tooltip opens it; controls keep their own tap", _f419])
	J.fcall(_f362, [])
	var _f424 = func():
		var test_9 = [null]
		var ok_9 = [null]
		var eq_9 = [null]
		var near_5 = [null]
		var fresh_9 = [null]
		var setLvl_8 = [null]
		var foe_8 = [null]
		var arena_8 = [null]
		var renderAll_9 = [null]
		var bossFight_6 = [null]
		var tr_2 = [null]
		var KEYS = [null]
		var mockCtx = [null]
		var _fn425 = func():
			var n_6 = {"osc": 0.0, "gain": 0.0, "filt": 0.0, "buf": 0.0}
			var _f426 = func(v_3 = null):
				var _f427 = func():
					pass
				var _f428 = func():
					pass
				var _f429 = func(x_20 = null):
					if not J.gt(x_20, 0.0):
						J.throw_(J.new_obj("Error", [("exp ramp to " + J.s(x_20))]))
						return null
				var _f430 = func():
					pass
				var _f431 = func():
					pass
				return {"value": (v_3 if (v_3 is Array or v_3 is Dictionary or (v_3 and v_3 == v_3)) else 0.0), "setValueAtTime": _f427, "linearRampToValueAtTime": _f428, "exponentialRampToValueAtTime": _f429, "setTargetAtTime": _f430, "cancelScheduledValues": _f431}
			var param = _f426
			var _f432 = func(o_2 = null):
				var _f433 = func(x_21 = null):
					return x_21
				var _f434 = func():
					pass
				return J.call_static("Object", "assign", [{"connect": _f433, "disconnect": _f434}, o_2])
			var node = _f432
			var _f435 = func():
				var _o436 = n_6
				var _t437 = J.n((_o436.get("osc") if _o436 is Dictionary else J.g(_o436, "osc")))
				if _o436 is Dictionary: _o436["osc"] = _t437 + 1.0
				else: J.sk(_o436, "osc", _t437 + 1.0)
				var _f438 = func():
					pass
				var _f439 = func():
					pass
				return J.fcall(node, [{"type": "sine", "frequency": J.fcall(param, [440.0]), "detune": J.fcall(param, [0.0]), "start": _f438, "stop": _f439}])
			var _f440 = func():
				var _o441 = n_6
				var _t442 = J.n((_o441.get("gain") if _o441 is Dictionary else J.g(_o441, "gain")))
				if _o441 is Dictionary: _o441["gain"] = _t442 + 1.0
				else: J.sk(_o441, "gain", _t442 + 1.0)
				return J.fcall(node, [{"gain": J.fcall(param, [1.0])}])
			var _f443 = func():
				var _o444 = n_6
				var _t445 = J.n((_o444.get("filt") if _o444 is Dictionary else J.g(_o444, "filt")))
				if _o444 is Dictionary: _o444["filt"] = _t445 + 1.0
				else: J.sk(_o444, "filt", _t445 + 1.0)
				return J.fcall(node, [{"type": "lowpass", "frequency": J.fcall(param, [350.0]), "Q": J.fcall(param, [1.0])}])
			var _f446 = func():
				return J.fcall(node, [{"delayTime": J.fcall(param, [0.0])}])
			var _f447 = func(_c_20 = null, len_ = null):
				var _o448 = n_6
				var _t449 = J.n((_o448.get("buf") if _o448 is Dictionary else J.g(_o448, "buf")))
				if _o448 is Dictionary: _o448["buf"] = _t449 + 1.0
				else: J.sk(_o448, "buf", _t449 + 1.0)
				var d_9 = J.new_obj("Float32Array", [len_])
				var _f450 = func():
					return d_9
				return {"getChannelData": _f450}
			var _f451 = func():
				var _f452 = func():
					pass
				var _f453 = func():
					pass
				return J.fcall(node, [{"buffer": null, "loop": false, "start": _f452, "stop": _f453}])
			return {"n": n_6, "currentTime": 0.0, "sampleRate": 8000.0, "destination": J.fcall(node, [{}]), "createOscillator": _f435, "createGain": _f440, "createBiquadFilter": _f443, "createDelay": _f446, "createBuffer": _f447, "createBufferSource": _f451}
		mockCtx[0] = _fn425
		var _d454 = J.g(J.builtin("window"), "LOTD_T")
		test_9[0] = (_d454.get("test") if _d454 is Dictionary else J.g(_d454, "test"))
		ok_9[0] = (_d454.get("ok") if _d454 is Dictionary else J.g(_d454, "ok"))
		eq_9[0] = (_d454.get("eq") if _d454 is Dictionary else J.g(_d454, "eq"))
		near_5[0] = (_d454.get("near") if _d454 is Dictionary else J.g(_d454, "near"))
		fresh_9[0] = (_d454.get("fresh") if _d454 is Dictionary else J.g(_d454, "fresh"))
		setLvl_8[0] = (_d454.get("setLvl") if _d454 is Dictionary else J.g(_d454, "setLvl"))
		foe_8[0] = (_d454.get("foe") if _d454 is Dictionary else J.g(_d454, "foe"))
		arena_8[0] = (_d454.get("arena") if _d454 is Dictionary else J.g(_d454, "arena"))
		renderAll_9[0] = (_d454.get("renderAll") if _d454 is Dictionary else J.g(_d454, "renderAll"))
		bossFight_6[0] = (_d454.get("bossFight") if _d454 is Dictionary else J.g(_d454, "bossFight"))
		var _f455 = func(s_7 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs456 = J.exc_save()
			var _rv457 = L_UiView.trText(s_7)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv457
		tr_2[0] = _f455
		var _f458 = func():
			var _f459 = func(k_26 = null):
				return (not (k_26 is String and k_26 == "tower"))
			var _f460 = func(n_7 = null):
				return ("boss:" + J.s(n_7))
			var _f461 = func(n_8 = null):
				return (("boss:" + J.s(n_8)) + "|2")
			return J.mc_concat(J.mc_filter(J.call_static("Object", "keys", [L_Scenes.THEMES]), _f459), ["tower:0", "tower:5", "tower:12"], J.mc_map(J.call_static("Object", "keys", [L_Scenes.BOSS_THEME]), _f460), J.mc_map(J.call_static("Object", "keys", [L_Scenes.BOSS_THEME]), _f461))
		KEYS[0] = _f458
		var _f462 = func():
			var g_7 = 0.0
			var _first463 = true
			while true:
				if not _first463:
					g_7 = J.n(g_7) + 1.0
					pass
				_first463 = false
				if not (J.le(g_7, 6.0)):
					break
				J.fcall(ok_9[0], [J.gi(L_Scenes.THEMES, ("g" + J.s(g_7))), ("gate " + J.s(g_7))])
				pass
			for b_19 in J.iter(L_GameDread.DREAD_BANDS):
				J.fcall(ok_9[0], [J.gi(L_Scenes.THEMES, ("town:" + J.s((b_19.get("id") if b_19 is Dictionary else J.g(b_19, "id"))))), ("town " + J.s((b_19.get("id") if b_19 is Dictionary else J.g(b_19, "id"))))])
				pass
			for k_27 in J.iter(J.fcall(KEYS[0], [])):
				var P__1 = L_Scenes.themeOf(k_27)
				var _t464 = (J.gt((P__1.get("root") if P__1 is Dictionary else J.g(P__1, "root")), 20.0) if J.t(J.gi(L_Scenes.MODES, (P__1.get("mode") if P__1 is Dictionary else J.g(P__1, "mode")))) else J.gi(L_Scenes.MODES, (P__1.get("mode") if P__1 is Dictionary else J.g(P__1, "mode"))))
				var _t465 = (J.gt((P__1.get("vol") if P__1 is Dictionary else J.g(P__1, "vol")), 0.0) if J.t((J.ge((P__1.get("bpm") if P__1 is Dictionary else J.g(P__1, "bpm")), 30.0) if (_t464 is Array or _t464 is Dictionary or (_t464 and _t464 == _t464)) else _t464)) else (J.ge((P__1.get("bpm") if P__1 is Dictionary else J.g(P__1, "bpm")), 30.0) if (_t464 is Array or _t464 is Dictionary or (_t464 and _t464 == _t464)) else _t464))
				var _t466 = (J.call_static("Array", "isArray", [(P__1.get("motif") if P__1 is Dictionary else J.g(P__1, "motif"))]) if J.t((J.gt((P__1.get("cut") if P__1 is Dictionary else J.g(P__1, "cut")), 0.0) if (_t465 is Array or _t465 is Dictionary or (_t465 and _t465 == _t465)) else _t465)) else (J.gt((P__1.get("cut") if P__1 is Dictionary else J.g(P__1, "cut")), 0.0) if (_t465 is Array or _t465 is Dictionary or (_t465 and _t465 == _t465)) else _t465))
				var _t467 = ((J.length_((P__1.get("motif") if P__1 is Dictionary else J.g(P__1, "motif"))) >= 2.0) if (_t466 is Array or _t466 is Dictionary or (_t466 and _t466 == _t466)) else _t466)
				J.fcall(ok_9[0], [(J.mc_every((P__1.get("motif") if P__1 is Dictionary else J.g(P__1, "motif")), J.g(J.builtin("Number"), "isInteger")) if (_t467 is Array or _t467 is Dictionary or (_t467 and _t467 == _t467)) else _t467), ("theme " + J.s(k_27))])
				J.fcall(ok_9[0], [(((P__1.get("lead") if P__1 is Dictionary else J.g(P__1, "lead")) == null) if J.t(((P__1.get("lead") if P__1 is Dictionary else J.g(P__1, "lead")) == null)) else J.gi(L_Scenes.VOICES, (P__1.get("lead") if P__1 is Dictionary else J.g(P__1, "lead")))), ("voice " + J.s(k_27))])
				J.fcall(ok_9[0], [(((P__1.get("pad") if P__1 is Dictionary else J.g(P__1, "pad")) == null) if J.t(((P__1.get("pad") if P__1 is Dictionary else J.g(P__1, "pad")) == null)) else J.gi(L_Scenes.PADS, (P__1.get("pad") if P__1 is Dictionary else J.g(P__1, "pad")))), ("pad " + J.s(k_27))])
				pass
			var _f468 = func(g_8 = null):
				return J.add(J.g(J.gi(L_Scenes.THEMES, ("g" + J.s(g_8))), "mode"), J.g(J.gi(L_Scenes.THEMES, ("g" + J.s(g_8))), "lead"))
			J.fcall(eq_9[0], [J.g(J.new_obj("Set", [J.mc_map([0.0, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0], _f468)]), "size"), 7.0, "seven gates, seven sounds"])
			var g2 = L_Scenes.themeOf("g2")
			var kb = L_Scenes.themeOf("boss:The Ember Knight")
			J.fcall(eq_9[0], [J.mc_join((kb.get("motif") if kb is Dictionary else J.g(kb, "motif"))), J.mc_join((g2.get("motif") if g2 is Dictionary else J.g(g2, "motif"))), "a gate boss plays its gate's motif"])
			J.fcall(eq_9[0], [(kb.get("mode") if kb is Dictionary else J.g(kb, "mode")), "hm", "in its own mode"])
			var p2 = L_Scenes.themeOf("boss:The Ember Knight|2")
			var _t469 = (J.gt((p2.get("root") if p2 is Dictionary else J.g(p2, "root")), (kb.get("root") if kb is Dictionary else J.g(kb, "root"))) if J.t(J.gt((p2.get("bpm") if p2 is Dictionary else J.g(p2, "bpm")), (kb.get("bpm") if kb is Dictionary else J.g(kb, "bpm")))) else J.gt((p2.get("bpm") if p2 is Dictionary else J.g(p2, "bpm")), (kb.get("bpm") if kb is Dictionary else J.g(kb, "bpm"))))
			J.fcall(ok_9[0], [(J.gt((p2.get("drum") if p2 is Dictionary else J.g(p2, "drum")), (kb.get("drum") if kb is Dictionary else J.g(kb, "drum"))) if (_t469 is Array or _t469 is Dictionary or (_t469 and _t469 == _t469)) else _t469), "the second phase is faster, higher, with more drums"])
			J.fcall(ok_9[0], [J.gt(J.g(L_Scenes.themeOf("tower:3"), "root"), J.g(L_Scenes.themeOf("tower:0"), "root")), "the Tower climbs a semitone every 10 floors"])
			J.fcall(ok_9[0], [J.g(L_Scenes.themeOf("rift"), "atonal")])
			J.fcall(ok_9[0], [(J.length_(J.g(L_Scenes.themeOf("boss:The Gate Hound"), "motif")) >= 4.0), "a boss of no gate has its own motif"])
			J.fcall(eq_9[0], [J.g(L_Scenes.themeOf("nowhere"), "name"), "Town, uneasy"])
		J.fcall(test_9[0], ["Themes: every gate, the town by its dread, Tower bands, the Rift and every boss have a full theme", _f462])
		var _f470 = func():
			J.fcall(fresh_9[0], [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(ok_9[0], [J.mc_test(_RE149, L_Scenes.musicScene())])
			if L_GameData.S is Dictionary: L_GameData.S["dread"] = 90.0
			else: J.sk(L_GameData.S, "dread", 90.0)
			if L_GameData.S is Dictionary: L_GameData.S["siege"] = ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {})
			else: J.sk(L_GameData.S, "siege", ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {}))
			var want_1 = (("town:" + J.s(J.g(L_GameDread.dreadBand(), "id"))) if (J.eq(J.typeof_(J.fv(L_GameDread.dreadOn)), "function") and J.t(L_GameDread.dreadOn())) else "town:uneasy")
			J.fcall(eq_9[0], [L_Scenes.musicScene(), want_1])
			J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 34.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "tower"
			else: J.sk(L_UiIcons.ui, "tab", "tower")
			J.fcall(eq_9[0], [L_Scenes.musicScene(), "tower:3"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			J.fcall(arena_8[0], [[J.fcall(foe_8[0], [])], 3.0])
			J.fcall(eq_9[0], [L_Scenes.musicScene(), "g3"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di", 6.0)
			J.fcall(eq_9[0], [L_Scenes.musicScene(), "g6"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di", 3.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw", 57.0)
			J.fcall(eq_9[0], [L_Scenes.musicScene(), "tower:5"])
			J.del((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw")
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift", 1.0)
			J.fcall(eq_9[0], [L_Scenes.musicScene(), "rift"])
			J.del((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rift")
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			var b_20 = J.fcall(bossFight_6[0], [1.0, 30.0])
			J.fcall(eq_9[0], [L_Scenes.musicScene(), ("boss:" + J.s((b_20.get("base") if b_20 is Dictionary else J.g(b_20, "base"))))])
			if b_20 is Dictionary: b_20["phase2"] = true
			else: J.sk(b_20, "phase2", true)
			J.fcall(eq_9[0], [L_Scenes.musicScene(), (("boss:" + J.s((b_20.get("base") if b_20 is Dictionary else J.g(b_20, "base")))) + "|2")])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "siege"
			else: J.sk(L_GameData.S, "mode", "siege")
			J.fcall(eq_9[0], [L_Scenes.musicScene(), "town:terror"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
		J.fcall(test_9[0], ["Scenes: the gate you stand in, the town by dread, the Tower band, a boss and its second phase", _f470])
		var _f471 = func():
			for k_28 in J.iter(J.fcall(KEYS[0], [])):
				var c_21 = J.fcall(mockCtx[0], [])
				if L_Scenes.MUSIC is Dictionary: L_Scenes.MUSIC["scene"] = k_28
				else: J.sk(L_Scenes.MUSIC, "scene", k_28)
				var P__2 = L_Scenes.themeOf(k_28)
				var n_9 = L_Scenes.musicGraph(c_21, P__2)
				J.fcall(ok_9[0], [((J.length_((n_9.get("src") if n_9 is Dictionary else J.g(n_9, "src"))) >= 2.0) if J.t((n_9.get("g") if n_9 is Dictionary else J.g(n_9, "g"))) else (n_9.get("g") if n_9 is Dictionary else J.g(n_9, "g"))), ("graph " + J.s(k_28))])
				var o0 = J.g((c_21.get("n") if c_21 is Dictionary else J.g(c_21, "n")), "osc")
				var t_22 = 0.0
				var _first472 = true
				while true:
					if not _first472:
						t_22 = J.add(t_22, 0.35)
						pass
					_first472 = false
					if not (J.lt(t_22, 12.0)):
						break
					if c_21 is Dictionary: c_21["currentTime"] = t_22
					else: J.sk(c_21, "currentTime", t_22)
					L_Scenes.musicTick(c_21, n_9, t_22, 0.35)
					pass
				J.fcall(ok_9[0], [(J.gt(J.g((c_21.get("n") if c_21 is Dictionary else J.g(c_21, "n")), "osc"), o0) if J.t(J.gt(J.g((c_21.get("n") if c_21 is Dictionary else J.g(c_21, "n")), "osc"), o0)) else (not J.t((P__2.get("lead") if P__2 is Dictionary else J.g(P__2, "lead"))))), ("notes for " + J.s(k_28))])
				var c2_1 = J.fcall(mockCtx[0], [])
				var n2 = L_Scenes.musicGraph(c2_1, L_Scenes.themeOf(k_28))
				var t_23 = 0.0
				var _first473 = true
				while true:
					if not _first473:
						t_23 = J.add(t_23, 0.35)
						pass
					_first473 = false
					if not (J.lt(t_23, 12.0)):
						break
					if c2_1 is Dictionary: c2_1["currentTime"] = t_23
					else: J.sk(c2_1, "currentTime", t_23)
					L_Scenes.musicTick(c2_1, n2, t_23, 0.35)
					pass
				J.fcall(eq_9[0], [J.g((c2_1.get("n") if c2_1 is Dictionary else J.g(c2_1, "n")), "osc"), J.g((c_21.get("n") if c_21 is Dictionary else J.g(c_21, "n")), "osc"), ("deterministic " + J.s(k_28))])
				pass
			if L_Scenes.MUSIC is Dictionary: L_Scenes.MUSIC["scene"] = null
			else: J.sk(L_Scenes.MUSIC, "scene", null)
			var c_22 = J.fcall(mockCtx[0], [])
			var n_10 = L_Scenes.musicGraph(c_22, L_Scenes.themeOf("g1"))
			if n_10 is Dictionary: n_10["next"] = 0.0
			else: J.sk(n_10, "next", 0.0)
			if c_22 is Dictionary: c_22["currentTime"] = 10.0
			else: J.sk(c_22, "currentTime", 10.0)
			L_Scenes.musicTick(c_22, n_10, 10.0, 0.35)
			J.fcall(ok_9[0], [J.ge((n_10.get("next") if n_10 is Dictionary else J.g(n_10, "next")), 10.0), "a late timer skips ahead"])
			J.fcall(ok_9[0], [(not J.mc_test(_RE150, ((J.mc_toString(J.fv(L_Scenes.musicTick)) + J.mc_toString(J.fv(L_Scenes.musicGraph))) + J.mc_toString(J.fv(L_Scenes.musicNote))))), "the music never touches the game's dice"])
		J.fcall(test_9[0], ["The engine builds every theme and schedules its motif, the same way each time", _f471])
		var _f474 = func():
			var was_2 = (L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on"))
			var v0 = (L_Scenes.MUSIC.get("vol") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "vol"))
			if L_Scenes.MUSIC is Dictionary: L_Scenes.MUSIC["on"] = false
			else: J.sk(L_Scenes.MUSIC, "on", false)
			L_Scenes.musicSetVol(0.3)
			J.fcall(near_5[0], [(L_Scenes.MUSIC.get("vol") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "vol")), 0.3, 1.0e-9])
			J.fcall(eq_9[0], [J.call_static("localStorage", "getItem", ["lotd-music-vol"]), "0.3"])
			J.fcall(ok_9[0], [(L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on")), "on"])
			L_Scenes.musicSetVol(5.0)
			J.fcall(eq_9[0], [(L_Scenes.MUSIC.get("vol") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "vol")), 1.0])
			L_Scenes.musicSetVol((-1.0))
			J.fcall(eq_9[0], [(L_Scenes.MUSIC.get("vol") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "vol")), 0.0])
			J.mcall(L_UiInput.ACTIONS, "mvol", ["1"])
			J.fcall(near_5[0], [(L_Scenes.MUSIC.get("vol") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "vol")), 0.1, 1.0e-9])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "settings"
			else: J.sk(L_UiIcons.ui, "tab", "settings")
			var h_45 = J.fcall(renderAll_9[0], ["settings"])
			var _t475 = J.mc_test(_RE151, h_45)
			var _t476 = (J.mc_test(_RE152, h_45) if (_t475 is Array or _t475 is Dictionary or (_t475 and _t475 == _t475)) else _t475)
			J.fcall(ok_9[0], [(J.mc_test(_RE153, h_45) if (_t476 is Array or _t476 is Dictionary or (_t476 and _t476 == _t476)) else _t476)])
			if L_Scenes.MUSIC is Dictionary: L_Scenes.MUSIC["on"] = was_2
			else: J.sk(L_Scenes.MUSIC, "on", was_2)
			if L_Scenes.MUSIC is Dictionary: L_Scenes.MUSIC["vol"] = v0
			else: J.sk(L_Scenes.MUSIC, "vol", v0)
			L_Scenes.music()
		J.fcall(test_9[0], ["Music volume: its own, kept per browser, and touching it turns the music on", _f474])
		var _f477 = func():
			J.fcall(fresh_9[0], [12.0])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 9.0
			else: J.sk(L_GameData.S, "day", 9.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = true
			else: J.sk(L_UiIcons.ui, "title", true)
			var h_46 = J.fcall(renderAll_9[0], ["title"])
			var _t478 = J.mc_test(_RE154, h_46)
			var _t479 = (J.mc_test(_RE155, h_46) if (_t478 is Array or _t478 is Dictionary or (_t478 and _t478 == _t478)) else _t478)
			var _t480 = (J.mc_test(_RE156, h_46) if (_t479 is Array or _t479 is Dictionary or (_t479 and _t479 == _t479)) else _t479)
			J.fcall(ok_9[0], [(J.mc_test(_RE157, h_46) if (_t480 is Array or _t480 is Dictionary or (_t480 and _t480 == _t480)) else _t480)])
			J.fcall(ok_9[0], [(not J.mc_test(_RE158, h_46)), "no header"])
			J.fcall(ok_9[0], [(not J.mc_test(_RE159, L_Scenes.scTitle()))])
			J.mcall(L_UiInput.ACTIONS, "titlego", [])
			J.fcall(ok_9[0], [(not J.t((L_UiIcons.ui.get("title") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "title"))))])
			h_46 = J.fcall(renderAll_9[0], ["after"])
			J.fcall(ok_9[0], [(not J.mc_test(_RE160, h_46))])
			L_GamePlayer.slotWrite(2.0)
			var day = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 20.0
			else: J.sk(L_GameData.S, "day", 20.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = true
			else: J.sk(L_UiIcons.ui, "title", true)
			h_46 = J.fcall(renderAll_9[0], ["slot"])
			J.fcall(ok_9[0], [J.mc_test(_RE161, h_46)])
			J.mcall(L_UiInput.ACTIONS, "titleslot", ["2"])
			J.fcall(ok_9[0], [(J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "sl2") if J.t((L_UiIcons.ui.get("title") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "title"))) else (L_UiIcons.ui.get("title") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "title"))), "two presses"])
			h_46 = J.fcall(renderAll_9[0], ["confirm"])
			J.fcall(ok_9[0], [J.mc_test(_RE162, h_46)])
			J.mcall(L_UiInput.ACTIONS, "titleslot", ["2"])
			J.fcall(ok_9[0], [(not J.t((L_UiIcons.ui.get("title") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "title"))))])
			J.fcall(eq_9[0], [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), day, "loaded"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = true
			else: J.sk(L_UiIcons.ui, "title", true)
			J.mcall(L_UiInput.ACTIONS, "titlenew", [])
			var _t481 = (J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "settings") if J.t((not J.t((L_UiIcons.ui.get("title") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "title"))))) else (not J.t((L_UiIcons.ui.get("title") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "title")))))
			J.fcall(ok_9[0], [(J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "new") if (_t481 is Array or _t481 is Dictionary or (_t481 and _t481 == _t481)) else _t481)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
			else: J.sk(L_UiIcons.ui, "confirm", null)
			var nt = (L_Scenes.VIEW.get("notitle") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "notitle"))
			J.mcall(L_UiInput.ACTIONS, "view", ["notitle"])
			J.fcall(eq_9[0], [(L_Scenes.VIEW.get("notitle") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "notitle")), (not (nt is Array or nt is Dictionary or (nt and nt == nt)))])
			J.mcall(L_UiInput.ACTIONS, "view", ["notitle"])
			var _xs482 = J.exc_save()
			J.call_static("localStorage", "removeItem", [L_GamePlayer.slotKey(2.0)])
			pass
			if J.exc != null:
				var _e_6 = J.exc_take()
				pass
			J.exc_restore(_xs482)
			J.fcall(fresh_9[0], [1.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = true
			else: J.sk(L_UiIcons.ui, "title", true)
			h_46 = J.fcall(renderAll_9[0], ["new"])
			var _t483 = J.mc_test(_RE163, h_46)
			J.fcall(ok_9[0], [((not J.mc_test(_RE164, h_46)) if (_t483 is Array or _t483 is Dictionary or (_t483 and _t483 == _t483)) else _t483)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = false
			else: J.sk(L_UiIcons.ui, "title", false)
		J.fcall(test_9[0], ["Title screen: the drowned chapel, go on, a slot as a page, a new book; Enter closes it; Settings turns it off", _f477])
		var _f484 = func():
			for k_29 in J.iter(J.call_static("Object", "keys", [L_GameAbbey.ENDINGS])):
				var a_17 = L_Scenes.scEpilogue(k_29)
				J.fcall(ok_9[0], [((not J.mc_test(_RE159, a_17)) if J.t(((float(a_17.size()) if a_17 is Array else J.length_(a_17)) > 2000.0)) else ((float(a_17.size()) if a_17 is Array else J.length_(a_17)) > 2000.0)), k_29])
				pass
			J.fcall(ok_9[0], [(not J.eq(L_Scenes.scEpilogue("closed"), L_Scenes.scEpilogue("kept")))])
			J.fcall(fresh_9[0], [60.0])
			if L_GameData.S is Dictionary: L_GameData.S["lastPage"] = 1.0
			else: J.sk(L_GameData.S, "lastPage", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["ending"] = {"k": "kept", "day": 60.0, "cycle": 0.0, "v": "The pen is still warm."}
			else: J.sk(L_GameData.S, "ending", {"k": "kept", "day": 60.0, "cycle": 0.0, "v": "The pen is still warm."})
			J.fcall(ok_9[0], [J.mc_test(_RE165, L_UiPanels.lastPageHTML())])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["nobg"] = true
			else: J.sk(L_Scenes.VIEW, "nobg", true)
			J.fcall(ok_9[0], [(not J.mc_test(_RE166, L_UiPanels.lastPageHTML()))])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["nobg"] = false
			else: J.sk(L_Scenes.VIEW, "nobg", false)
			if L_GameData.S is Dictionary: L_GameData.S["ending"] = null
			else: J.sk(L_GameData.S, "ending", null)
			if L_GameData.S is Dictionary: L_GameData.S["lastPage"] = 0.0
			else: J.sk(L_GameData.S, "lastPage", 0.0)
		J.fcall(test_9[0], ["Epilogues: each ending painted on its last page; none without backgrounds", _f484])
	J.fcall(_f424, [])
	var _a10 = J.g(J.builtin("window"), "LOTD_T")
	J.fcall(_a10.test, ["Art A10: a fighter's arms come from its key, the same every time, and each piece is a file", func():
		var KK = load("res://scripts/kaykit.gd")
		var seen := {}
		for body in ["skeleton_warrior", "skeleton_minion", "skeleton_guard", "skeleton_rogue", "skeleton_mage", "necromancer", "knight", "ghoul", "scarecrow", "cutpurse", "shade", "acolyte"]:
			J.fcall(_a10.ok, [ResourceLoader.exists("res://art/own/%s.glb" % body), body])
			for role in ["vanguard", "striker", "reaper", "hexer", "mender", "hero"]:
				for i in 12:
					var a: Array = KK.arms_of(body, role, "e%d" % i)
					J.fcall(_a10.eq, [str(a), str(KK.arms_of(body, role, "e%d" % i)), "%s %s e%d" % [body, role, i]])
					J.fcall(_a10.eq, [a.size(), 3.0])
					for g in a:
						if g != "":
							seen[g] = true
							J.fcall(_a10.ok, [KK.OWN_GEAR.has(g) and ResourceLoader.exists("res://art/own/%s.glb" % KK.OWN_GEAR[g]), g])
		J.fcall(_a10.ok, [seen.has("Skeleton_Shield_Large_B") and seen.has("Skeleton_Quiver") and seen.has("axe_2handed"), "the sets are used"])
		J.fcall(_a10.ok, [KK.arms_of("skeleton_warrior", "vanguard", "a") != KK.arms_of("skeleton_warrior", "vanguard", "b") or KK.arms_of("skeleton_warrior", "vanguard", "c") != KK.arms_of("skeleton_warrior", "vanguard", "d"), "a row is not armed alike"])
	])
	LT_GameTests.test("Page reader (C5): text, styles, buttons and boxes read from HTML", func():
		var G = LT_GameTests
		var read := func(html: String) -> Array: return L_PageReader.view0(html)
		var act: String = L_UiInput.ACTIONS.keys()[0]
		G.eq(L_PageReader.plain("<b>Bone</b> &amp; <kbd>Q</kbd> ash &#33;"), "Bone & ash !", "plain text: no key hints, entities read")
		var p: Dictionary = read.call("<div>One <b>two</b>  <b>three</b></div>")[0]
		G.eq(p["text"], "One two three", "a plain box around one paragraph is the paragraph")
		G.eq(str(p["r"].map(func(r): return r.get("b"))), str([null, 1.0, null, 1.0]), "its bold runs")
		var hidden: Array = read.call("<p>seen</p><p aria-hidden=\"true\">no<p>nor this</p></p><p style=\"display:none\">no</p><svg><text>no</text></svg><p>end</p>")
		G.eq(str(hidden.map(func(n): return n["text"])), str(["seen", "end"]), "hidden parts are left out")
		var b: Dictionary = read.call("<button data-a=\"%s\" data-k=\"3\" title=\"why not\" title=\"what\" disabled class=\"btn small\">Go <span>on</span></button>" % act)[0]
		G.eq(str([b["t"], b["a"], b["k"], b["on"], b["tip"], b["label"], b["k2"]]), str(["btn", act, "3", false, "why not", "Go on", ["small"]]), "a button; of two hints the first counts")
		var only: Array = L_PageReader.buttons("<p>x <svg><g data-a=\"%s\"/></svg></p><button data-a=\"%s\"><svg></svg></button><button data-a=\"nothing\">no</button>" % [act, act])
		G.eq(only.size(), 1.0, "only what can be pressed")
		G.eq(only[0]["label"], "", "a button of only a picture has no words")
		var box: Dictionary = read.call("<div style=\"display:grid;grid-template-columns:20px 1fr auto;gap:6px;border:2px solid #abc;padding:1px 2px\"><p>a</p><p>b</p></div>")[0]
		G.eq(str([box["L"], box["tr"], box["gap"], box["bd"], box["bw"], box["pad"]]), str(["g", [20.0, "f", "a"], 6.0, "#aabbccff", [2.0, 2.0, 2.0, 2.0], [1.0, 2.0, 1.0, 2.0]]), "a grid's columns, gap, border and padding")
		G.eq(L_PageStyle.colour("color-mix(in srgb, #ff0000 50%, transparent)"), "#ff000080", "mixed colours")
		G.eq(L_PageStyle.colour("rgba(10,20,30,.5)"), "#0a141e80", "colours by number")
		var whole := "<div>a</div><section><p>b</p></section>"
		G.eq(L_PageReader.top_blocks(whole).size(), 2.0, "a page's top-level blocks")
		G.eq(str(L_PageReader.view_blocks(whole)), str(read.call(whole)), "read by blocks or whole, the same"))

static var _RE0 = J.re("gearbtn[^>]*disabled", "")
static var _RE1 = J.re("Healing", "")
static var _RE2 = J.re("Bought", "")
static var _RE3 = J.re("Sold", "")
static var _RE4 = J.re("Sold 9", "")
static var _RE5 = J.re("Salts", "")
static var _RE6 = J.re("35", "")
static var _RE7 = J.re("level 2", "")
static var _RE8 = J.re("forge", "")
static var _RE9 = J.re("brew", "")
static var _RE10 = J.re("Market", "i")
static var _RE11 = J.re("class=\"ico t\\d s3\"", "")
static var _RE12 = J.re("class=\"rb gl r3\">B<", "")
static var _RE13 = J.re("data-k=\"bes\"", "")
static var _RE14 = J.re("data-k=\"hist\"", "")
static var _RE15 = J.re("data-k=\"h-ledger\" aria-keyshortcuts=\"[0-9]\" aria-selected=\"true\"", "")
static var _RE16 = J.re("data-a=\"buypot\"", "")
static var _RE17 = J.re("data-a=\"buysalt\"", "")
static var _RE18 = J.re("data-a=\"forge\"", "")
static var _RE19 = J.re("data-a=\"sellitem\"", "")
static var _RE20 = J.re("data-a=\"brew\"", "")
static var _RE21 = J.re("data-a=\"empower\"", "")
static var _RE22 = J.re("data-a=\"buybag\"", "")
static var _RE23 = J.re("data-a=\"selltro\"", "")
static var _RE24 = J.re("class=\"win folded\"", "")
static var _RE25 = J.re("class=\"win folded\" aria-labelledby=\"h-quest\"", "")
static var _RE26 = J.re("fold-sum\">0\\/3", "")
static var _RE27 = J.re("class=\"mini-hp\"", "")
static var _RE28 = J.re("class=\"minion\"", "")
static var _RE29 = J.re("class=\"mrow\"", "")
static var _RE30 = J.re("class=\"mport", "")
static var _RE31 = J.re("data-k=\"army\\|compact\" aria-pressed=\"false\"", "")
static var _RE32 = J.re("class=\"mr-hp low\"", "")
static var _RE33 = J.re("data-a=\"(fuse|releaseall|bulk)", "")
static var _RE34 = J.re("Confirm release", "")
static var _RE35 = J.re("id=\"rn\"", "")
static var _RE36 = J.re("class=\"army pgrid\"", "")
static var _RE37 = J.re("class=\"mport low", "")
static var _RE38 = J.re("data-k=\"army\\|grid\" aria-pressed=\"true\"", "")
static var _RE39 = J.re("class=\"m-det\"", "")
static var _RE40 = J.re("class=\"swap-pick\"", "")
static var _RE41 = J.re("data-a=\"asort\"", "")
static var _RE42 = J.re("data-a=\"rsort\"", "")
static var _RE43 = J.re("<span class=\"v-num num\">17<\\/span>", "")
static var _RE44 = J.re("class=\"xp-eng\"><div class=\"meter\">", "")
static var _RE45 = J.re("<span class=\"chip pts\">2 unspent points<\\/span>", "")
static var _RE46 = J.re("aria-valuenow=\"0\"", "")
static var _RE47 = J.re("mr-tags", "")
static var _RE48 = J.re("class=\"mr-mk\"", "")
static var _RE49 = J.re("<span class=\"mr-mk\" title=\"Commander: can lead raids\">Cmdr<\\/span>", "")
static var _RE50 = J.re("aria-label=\"Details: ", "")
static var _RE51 = J.re("aria-label=\"Rename: ", "")
static var _RE52 = J.re("aria-label=\"Release: ", "")
static var _RE53 = J.re("aria-label=\"Confirm release: [^\"]+\"[^>]*>Sure\\?<", "")
static var _RE54 = J.re("class=\"actbar\"", "")
static var _RE55 = J.re("class=\"pstrip\"", "")
static var _RE56 = J.re("class=\"actbar\"><div class=\"pstrip\"", "")
static var _RE57 = J.re("class=\"pt low\"", "")
static var _RE58 = J.re("class=\"pt down\"", "")
static var _RE59 = J.re("title=", "")
static var _RE60 = J.re("class=\"sg mp-gear\" data-k=\"gear\" aria-label=\"Gear-bearer\"", "")
static var _RE61 = J.re("<span class=\"sg mp-gear\"[^]*?<\\/span>", "")
static var _RE62 = J.re("mp-gear", "")
static var _RE63 = J.re("class=\"roll\" title=\"Bonus line\"><span class=\"sv\"><span class=\"sg sg-will\"[^>]*aria-label=\"Will\"", "")
static var _RE64 = J.re("\\d (Strike|Siphon|Max HP|Will)\\b", "")
static var _RE65 = J.re("aria-label=\"[A-Z][^\"]+\"", "")
static var _RE66 = J.re("<details class=\"more brief lede\" data-det=\"town\"><summary title=\"Build up the necropolis\\. [^\"]+\"><span class=\"more-l\">How it works<\\/span>", "")
static var _RE67 = J.re("data-det=\"pit\"", "")
static var _RE68 = J.re("data-det=\"town\" open>", "")
static var _RE69 = J.re("<details class=\"more i-fx\"[^>]*><summary><span class=\"more-1\">[^<:]+<\\/span>", "")
static var _RE70 = J.re("<details class=\"more keep sdesc\" data-det=\"ststrength\"><summary><b>Strength<\\/b>", "")
static var _RE71 = J.re("<small class=\"gain\">Next: <span class=\"sv\"><span class=\"sg sg-atk\"", "")
static var _RE72 = J.re("class=\"derived\"><div><span class=\"sg sg-atk\"[^>]*aria-label=\"Strike\"", "")
static var _RE73 = J.re("data-a=\"notesall\" aria-expanded=\"false\">Show all \\(4\\)", "")
static var _RE74 = J.re("data-a=\"dismiss\"", "")
static var _RE75 = J.re("Show fewer", "")
static var _RE76 = J.re("notesall", "")
static var _RE77 = J.re("Level 2", "")
static var _RE78 = J.re("class=\"moments\"", "")
static var _RE79 = J.re("second phase", "")
static var _RE80 = J.re("Sundering Blow broken", "")
static var _RE81 = J.re("evolves", "")
static var _RE82 = J.re("an elite serves you", "")
static var _RE83 = J.re("Taunt &middot; given<kbd>Z<\\/kbd>", "")
static var _RE84 = J.re("^hurt:(p|m\\d+)$", "")
static var _RE85 = J.re("^<div class=\"[^\"]*\\bhit\\b", "")
static var _RE86 = J.re("Full also draws battle effects", "")
static var _RE87 = J.re("savaş efektlerini de çizer", "")
static var _RE88 = J.re("<div class=\"stage\" aria-hidden=\"true\" style=\"height:\\d+px\"><\\/div>", "")
static var _RE89 = J.re("class=\"unit chip foe[^\"]*\" data-a=\"target\"", "")
static var _RE90 = J.re("<div class=\"bat\"><div class=\"bat-main\">[\\s\\S]*<\\/div><div class=\"bat-cmd\"><div class=\"actbar\">", "")
static var _RE91 = J.re("<div class=\"stage raise-st\" aria-hidden=\"true\" style=\"height:\\d+px\"><\\/div>", "")
static var _RE92 = J.re("<div class=\"loot-fly\" aria-hidden=\"true\" data-k=\"[^\"]+\">", "")
static var _RE93 = J.re("class=\"lf-bag\">.*<b>1<\\/b>", "")
static var _RE94 = J.re("title", "i")
static var _RE95 = J.re("^#[0-9a-f]{6}$", "")
static var _RE96 = J.re("<polygon", "")
static var _RE97 = J.re("fx neg dt-frost wk", "")
static var _RE98 = J.re("class=\"dtg\"", "")
static var _RE99 = J.re(">Weak<", "")
static var _RE100 = J.re(">Resisted<", "")
static var _RE101 = J.re("dt-shad", "")
static var _RE102 = J.re("unit[^\"]*threat", "")
static var _RE103 = J.re(">Threatened<", "")
static var _RE104 = J.re("Gathering against it: Royal Decree", "")
static var _RE105 = J.re("pose-rear", "")
static var _RE106 = J.re("class=\"intent i-frozen\"", "")
static var _RE107 = J.re("i-chg", "")
static var _RE108 = J.re("class=\"intent i-abil i-chg\"", "")
static var _RE109 = J.re("class=\"ktg\"", "")
static var _RE110 = J.re("Kit \\?", "")
static var _RE111 = J.re(" st\\d", "")
static var _RE112 = J.re("drop-shadow", "")
static var _RE113 = J.re(" st1", "")
static var _RE114 = J.re("drop-shadow\\(0 0 1px", "")
static var _RE115 = J.re("scale\\(1\\.1\\)", "")
static var _RE116 = J.re("class=\"motes\"", "")
static var _RE117 = J.re("halo", "")
static var _RE118 = J.re("class=\"halo\"", "")
static var _RE119 = J.re("undefined|NaN", "")
static var _RE120 = J.re("item[^\"]*f-uq", "")
static var _RE121 = J.re("f-hf", "")
static var _RE122 = J.re("f-rb", "")
static var _RE123 = J.re("Shift\\+1-9", "")
static var _RE124 = J.re("aria-label=\"Crypt, level 2", "")
static var _RE125 = J.re("class=\"village gs-vil tp-phone\"", "")
static var _RE126 = J.re("min-width:600px\\)\\{\\.village\\.tp-phone\\{display:none\\}", "")
static var _RE127 = J.re("max-width:599px", "")
static var _RE128 = J.re("class=\"tp-p tp-b[^\"]* tp-dmg[^\"]*\" data-a=\"tsel\" data-k=\"crypt\"", "")
static var _RE129 = J.re("tp-smoke", "")
static var _RE130 = J.re("class=\"tp-p tp-b[^\"]* tp-up[^\"]*\" data-a=\"tsel\" data-k=\"forge\"", "")
static var _RE131 = J.re("class=\"tplan\"", "")
static var _RE132 = J.re("class=\"village gs-vil\"", "")
static var _RE133 = J.re("Codex &middot; Questions", "")
static var _RE134 = J.re("Back to the questions", "")
static var _RE135 = J.re("undefined", "")
static var _RE136 = J.re("1 on an expedition", "")
static var _RE137 = J.re("1 training in the Pit", "")
static var _RE138 = J.re("data-a=\"tab\" data-k=\"library\"", "")
static var _RE139 = J.re("data-a=\"equip\"", "")
static var _RE140 = J.re("data-a=\"besg\" data-k=\"0\" aria-expanded=\"true\"", "")
static var _RE141 = J.re("data-a=\"ttfam\"", "")
static var _RE142 = J.re("data-a=\"bagmore\"", "")
static var _RE143 = J.re("Save size: [\\d,]+ KB", "")
static var _RE144 = J.re("Your save is 4\\.1 MB", "")
static var _RE145 = J.re("large: download a save file", "")
static var _RE146 = J.re("refused the last save", "")
static var _RE147 = J.re("Weak: <b class=\"dt dt-fire\"><svg class=\"dtg\"", "")
static var _RE148 = J.re("class=\"log short\"", "")
static var _RE149 = J.re("^town:", "")
static var _RE150 = J.re("Math\\.random", "")
static var _RE151 = J.re("data-a=\"mvol\"", "")
static var _RE152 = J.re("10%", "")
static var _RE153 = J.re("data-k=\"notitle\"", "")
static var _RE154 = J.re("class=\"title-screen\"", "")
static var _RE155 = J.re("Go on", "")
static var _RE156 = J.re("Day 9 &middot; Level 12", "")
static var _RE157 = J.re("A new book", "")
static var _RE158 = J.re("class=\"top\"", "")
static var _RE159 = J.re("NaN|undefined", "")
static var _RE160 = J.re("title-screen", "")
static var _RE161 = J.re("data-a=\"titleslot\" data-k=\"2\"", "")
static var _RE162 = J.re("Press again to open slot 2", "")
static var _RE163 = J.re("Open the Ledger", "")
static var _RE164 = J.re("A new book<\\/b>", "")
static var _RE165 = J.re("class=\"epi-art\"", "")
static var _RE166 = J.re("epi-art", "")
