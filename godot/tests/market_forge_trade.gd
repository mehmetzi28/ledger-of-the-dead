# Translated from src/groups/market-forge-trade.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_MarketForgeTrade
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
		var finite = (_d2.get("finite") if _d2 is Dictionary else J.g(_d2, "finite"))
		var fmt = (_d2.get("fmt") if _d2 is Dictionary else J.g(_d2, "fmt"))
		var BAD_TEXT = (_d2.get("BAD_TEXT") if _d2 is Dictionary else J.g(_d2, "BAD_TEXT"))
		var cleanHTML = (_d2.get("cleanHTML") if _d2 is Dictionary else J.g(_d2, "cleanHTML"))
		var mulberry32 = (_d2.get("mulberry32") if _d2 is Dictionary else J.g(_d2, "mulberry32"))
		var seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
		var canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var firstDiff = (_d2.get("firstDiff") if _d2 is Dictionary else J.g(_d2, "firstDiff"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var TABS = (_d2.get("TABS") if _d2 is Dictionary else J.g(_d2, "TABS"))
		var richState = (_d2.get("richState") if _d2 is Dictionary else J.g(_d2, "richState"))
		var invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var NODE = (_d2.get("NODE") if _d2 is Dictionary else J.g(_d2, "NODE"))
		var bossFight = (_d2.get("bossFight") if _d2 is Dictionary else J.g(_d2, "bossFight"))
		var earn = (_d2.get("earn") if _d2 is Dictionary else J.g(_d2, "earn"))
		var eventScene = (_d2.get("eventScene") if _d2 is Dictionary else J.g(_d2, "eventScene"))
		var cursedRun = (_d2.get("cursedRun") if _d2 is Dictionary else J.g(_d2, "cursedRun"))
		var wonRoom = (_d2.get("wonRoom") if _d2 is Dictionary else J.g(_d2, "wonRoom"))
		var master = (_d2.get("master") if _d2 is Dictionary else J.g(_d2, "master"))
		var board = (_d2.get("board") if _d2 is Dictionary else J.g(_d2, "board"))
		var cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var _f3 = func():
			var _f4 = func():
				J.fcall(arena, [[J.fcall(foe, [])]])
				var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				J.fcall(fix, [0.5])
				L_GameSkillsMarket.killLoot(J.fcall(foe, [{"boss": true, "base": "The Rat King"}]), r)
				J.fcall(eq, [J.gi((r.get("troph") if r is Dictionary else J.g(r, "troph")), "b:The Rat King"), 1.0])
				L_GameSkillsMarket.killLoot(J.fcall(foe, [{"elite": true}]), r)
				J.fcall(eq, [J.gi((r.get("troph") if r is Dictionary else J.g(r, "troph")), "Tunnel Rat"), 2.0])
				L_GameSkillsMarket.killLoot(J.fcall(foe, []), r)
				J.fcall(eq, [J.gi((r.get("troph") if r is Dictionary else J.g(r, "troph")), "Tunnel Rat"), 3.0])
				J.fcall(fix, [0.7])
				L_GameSkillsMarket.killLoot(J.fcall(foe, []), r)
				J.fcall(eq, [J.gi((r.get("troph") if r is Dictionary else J.g(r, "troph")), "Tunnel Rat"), 3.0])
				J.fcall(ok, [J.ge(J.g(r, "gold"), 4.0)])
				var g = J.g(r, "gold")
				L_GameSkillsMarket.bankLoot(r)
				J.fcall(eq, [J.g(L_GameData.S, "gold"), g])
				J.fcall(eq, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat"), 3.0])
				J.fcall(eq, [J.g(r, "gold"), 0.0])
			var _f5 = func():
				var st = L_GameSkillsMarket.shopStock()
				J.fcall(eq, [(float(st.size()) if st is Array else J.length_(st)), 4.0])
				var _f6 = func(s = null):
					return (s.get("id") if s is Dictionary else J.g(s, "id"))
				J.fcall(eq, [J.g(J.new_obj("Set", [J.mc_map(st, _f6)]), "size"), 4.0])
				var _f7 = func(s_1 = null):
					return J.fcall(eq, [J.g(J.gi(L_GameData.ITEM, (s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id"))), "set"), 0.0])
				J.mc_forEach(st, _f7)
				J.fcall(eq, [L_GameSkillsMarket.shopStock(), st, "same stock all day"])
				J.fcall(setLvl, [4.0])
				var st2 = L_GameSkillsMarket.shopStock()
				J.fcall(ok, [(not J.eq(st2, st)), "restocked on the new gate"])
				var _f8 = func(s_2 = null):
					return J.fcall(ok, [J.le(J.g(J.gi(L_GameData.ITEM, (s_2.get("id") if s_2 is Dictionary else J.g(s_2, "id"))), "set"), 1.0)])
				J.mc_forEach(st2, _f8)
				var _o9 = L_GameData.S
				var _t10 = J.n((_o9.get("day") if _o9 is Dictionary else J.g(_o9, "day")))
				if _o9 is Dictionary: _o9["day"] = _t10 + 1.0
				else: J.sk(_o9, "day", _t10 + 1.0)
				J.fcall(ok, [(not J.eq(L_GameSkillsMarket.shopStock(), st2)), "restocked on a new day"])
				J.fcall(setLvl, [60.0])
				var _f11 = func(s_3 = null):
					return J.fcall(ok, [((not J.t(J.g(J.gi(L_GameData.ITEM, (s_3.get("id") if s_3 is Dictionary else J.g(s_3, "id"))), "uq"))) if J.t(J.ge(J.g(J.gi(L_GameData.ITEM, (s_3.get("id") if s_3 is Dictionary else J.g(s_3, "id"))), "set"), 4.0)) else J.ge(J.g(J.gi(L_GameData.ITEM, (s_3.get("id") if s_3 is Dictionary else J.g(s_3, "id"))), "set"), 4.0))])
				J.mc_forEach(L_GameSkillsMarket.shopStock(), _f11)
			var _f12 = func():
				var st_1 = L_GameSkillsMarket.shopStock()
				J.sk_acc(L_GameData.S, "gold", 1000.0)
				var p = L_GameSkillsMarket.buyPrice(J.gi(L_GameData.ITEM, J.g((st_1[0] if st_1 is Array and st_1.size() > 0 else J.gi(st_1, 0.0)), "id")))
				J.fcall(ok, [L_GameSkillsMarket.buyStock(0.0)])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), (1000.0 - J.n(p))])
				J.fcall(ok, [J.g((st_1[0] if st_1 is Array and st_1.size() > 0 else J.gi(st_1, 0.0)), "sold")])
				J.fcall(eq, [J.g(J.gi((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), 0.0), "id"), J.g((st_1[0] if st_1 is Array and st_1.size() > 0 else J.gi(st_1, 0.0)), "id")])
				J.fcall(ok, [(not J.t(L_GameSkillsMarket.buyStock(0.0))), "sold out"])
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(ok, [(not J.t(L_GameSkillsMarket.buyStock(1.0))), "too poor"])
				J.sk_acc(L_GameData.S, "gold", 100000.0)
				while J.lt(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax()):
					J.fcall(give, ["0-ta"])
					pass
				J.fcall(ok, [(not J.t(L_GameSkillsMarket.buyStock(1.0))), "bag full"])
				J.fcall(ok, [(not J.t(L_GameSkillsMarket.buyStock(9.0))), "no such slot"])
			return J.fcall(J.get_global("steps"), [["kills drop gold, and trophies (bosses 1, elites 2, others 60%)", _f4], ["the shop sells 4 pieces from your top gate and the one below, restocking daily and on a new gate", _f5], ["buying gear costs the set price and fills the bag", _f12]])
		J.fcall(test, ["Market: kills drop gold, and trophies (bosses 1, elites 2, others 60%) (and 2 more)", _f3])
		var _f13 = func():
			var _f14 = func():
				J.sk_acc(L_GameData.S, "gold", 1000.0)
				J.fcall(ok, [L_GameSkillsMarket.buyPotion("hp")])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), (1000.0 - 20.0)])
				J.fcall(ok, [L_GameSkillsMarket.buyPotion("hp")])
				J.fcall(ok, [L_GameSkillsMarket.buyPotion("hp")])
				J.fcall(ok, [(not J.t(L_GameSkillsMarket.buyPotion("hp"))), "belt full"])
				J.fcall(eq, [J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp"), 3.0])
				J.fcall(ok, [L_GameSkillsMarket.buyPotion("mp")])
				J.fcall(ok, [(not J.t(L_GameSkillsMarket.buyPotion("elixir")))])
				J.fcall(setLvl, [10.0])
				J.fcall(eq, [J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", []), 65.0])
				J.fcall(arena, [[J.fcall(foe, [{"hp": 1000000.0}])]])
				J.fcall(ok, [(not J.t(L_GameSkillsMarket.buyPotion("mp"))), "not in battle"])
				J.fcall(fix, [0.5])
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				L_GameRuns.act("pot:hp")
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 1.0, "full HP: refuses"])
				if P_ is Dictionary: P_["hp"] = 10.0
				else: J.sk(P_, "hp", 10.0)
				L_GameRuns.act("pot:hp")
				J.fcall(eq, [(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), ((10.0 + J.m_round((J.m_round((J.n(L_GamePlayer.pMax()) * 0.35)) * (1.0 + J.div(J.n(L_GamePlayer.conHeal()), 100.0))))) - 1.0), "Constitution adds to healing received"])
				J.fcall(eq, [J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp"), 2.0])
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 2.0])
				if P_ is Dictionary: P_["mana"] = 0.0
				else: J.sk(P_, "mana", 0.0)
				L_GameRuns.act("pot:mp")
				J.fcall(eq, [(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), (J.m_round((J.n(L_GamePlayer.pMana()) * 0.4)) + 1.0)])
				J.fcall(eq, [J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "mp"), 0.0])
				L_GameRuns.act("pot:mp")
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 3.0, "empty belt: refuses"])
			var _f15 = func():
				var a = J.fcall(give, ["1-wa"])
				var u = J.fcall(give, ["u0"])
				J.fcall(eq, [L_GameGateRules.sellItem((a.get("u") if a is Dictionary else J.g(a, "u"))), 20.0])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 20.0])
				J.fcall(eq, [L_GameGateRules.sellItem((u.get("u") if u is Dictionary else J.g(u, "u"))), 0.0])
				J.fcall(ok, [J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), u)])
				J.fcall(eq, [L_GameGateRules.sellItem(999.0), 0.0])
				var b = J.fcall(give, ["0-wa"])
				J.fcall(arena, [[J.fcall(foe, [])]])
				J.fcall(eq, [L_GameGateRules.sellItem((b.get("u") if b is Dictionary else J.g(b, "u"))), 0.0])
			var _f16 = func():
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 3.0, "b:The Rat King": 1.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 3.0, "b:The Rat King": 1.0})
				J.fcall(eq, [L_GameSkillsMarket.sellTrophy("Tunnel Rat"), 3.0])
				J.fcall(eq, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat"), 2.0])
				J.fcall(eq, [L_GameSkillsMarket.sellTrophy("Tunnel Rat", true), 6.0])
				J.fcall(eq, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat"), null])
				J.fcall(eq, [L_GameSkillsMarket.sellAllTrophies(), J.g(J.gi(L_GameSkillsMarket.TROPHY, "b:The Rat King"), "value")])
				J.fcall(eq, [J.length_(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))])), 0.0])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "soldTro"), 4.0])
				J.fcall(eq, [L_GameSkillsMarket.sellTrophy("nope"), 0.0])
			var _f17 = func():
				J.fcall(setLvl, [5.0])
				var m = J.fcall(mkMinion, [{"lvl": 1.0}])
				J.sk_acc(L_GameData.S, "gold", 1000.0)
				var c = L_GameSkillsMarket.empowerCost(m)
				J.fcall(ok, [L_GameSkillsMarket.empower((m.get("uid") if m is Dictionary else J.g(m, "uid")))])
				J.fcall(eq, [(m.get("lvl") if m is Dictionary else J.g(m, "lvl")), 2.0])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), (1000.0 - J.n(c))])
				J.fcall(eq, [(m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "emp"), 1.0])
				if m is Dictionary: m["lvl"] = 7.0
				else: J.sk(m, "lvl", 7.0)
				J.fcall(ok, [(not J.t(L_GameSkillsMarket.empower((m.get("uid") if m is Dictionary else J.g(m, "uid"))))), "capped"])
				if m is Dictionary: m["lvl"] = 2.0
				else: J.sk(m, "lvl", 2.0)
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(ok, [(not J.t(L_GameSkillsMarket.empower((m.get("uid") if m is Dictionary else J.g(m, "uid"))))), "too poor"])
			return J.fcall(J.get_global("steps"), [["potions cost more with level, fill a belt of 3, and are drunk in battle", _f14], ["gear sells for a quarter, uniques never, only in town", _f15], ["trophies sell one at a time or all at once", _f16], ["the Bone Altar levels a minion for gold, up to your level + 2", _f17]])
		J.fcall(test, ["Market: potions cost more with level, fill a belt of 3, and are drunk in battle; gear sells for a quarter, uniques never, only in town (and 2 more)", _f13])
		var _f18 = func():
			var _f19 = func():
				J.sk_acc(L_GameData.S, "gold", 100000.0)
				var i = 0.0
				var _first20 = true
				while true:
					if not _first20:
						i = J.n(i) + 1.0
						pass
					_first20 = false
					if not (J.lt(i, 4.0)):
						break
					J.fcall(ok, [L_GameSkillsMarket.buyBag()])
					J.fcall(eq, [L_GameData.bagMax(), (35.0 + (5.0 * J.n(i)))])
					pass
				J.fcall(ok, [(not J.t(L_GameSkillsMarket.buyBag())), "maxed"])
				var _f21 = func(a_1 = null, b_1 = null):
					return J.add(a_1, b_1)
				J.fcall(eq, [J.g(L_GameData.S, "gold"), (100000.0 - J.n(J.mc_reduce(L_GameData.BAG_COST, _f21, 0.0)))])
			var _f22 = func():
				J.sk_acc(L_GameData.S, "gold", 1000.0)
				var i_1 = 0.0
				var _first23 = true
				while true:
					if not _first23:
						i_1 = J.n(i_1) + 1.0
						pass
					_first23 = false
					if not (J.lt(i_1, 3.0)):
						break
					J.fcall(ok, [L_GameSkillsMarket.buySalt()])
					pass
				J.fcall(ok, [(not J.t(L_GameSkillsMarket.buySalt()))])
				J.fcall(eq, [(L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 3.0])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), (1000.0 - (3.0 * J.n(L_GameRuns.saltPrice())))])
			var _f24 = func():
				var c_1 = L_GameRuns.saltPrice()
				if L_GameData.S is Dictionary: L_GameData.S["salts"] = 0.0
				else: J.sk(L_GameData.S, "salts", 0.0)
				J.sk_acc(L_GameData.S, "gold", ((J.n(c_1) * 2.0) + 1.0))
				J.fcall(ok, [J.mc_test(_RE0, L_UiTown.marketHTML()), "shown"])
				J.fcall(eq, [L_GameSkillsMarket.saltMaxN(), 2.0])
				J.mcall(L_UiInput.ACTIONS, "buysaltmax", [])
				J.fcall(eq, [(L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 2.0])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 1.0])
				J.fcall(eq, [J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"), (("Bought 2 Grave Salts for " + J.s((2.0 * J.n(c_1)))) + " gold.")])
				J.fcall(ok, [J.mc_test(_RE1, L_UiTown.marketHTML()), "no gold: disabled"])
				J.mcall(L_UiInput.ACTIONS, "buysaltmax", [])
				J.fcall(eq, [(L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 2.0])
				J.fcall(eq, [(L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), null])
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				J.mcall(L_UiInput.ACTIONS, "buysaltmax", [])
				J.fcall(eq, [(L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), L_GameRuns.SALT_MAX, "never past the pouch"])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), (1000000.0 - ((J.n(L_GameRuns.SALT_MAX) - 2.0) * J.n(c_1)))])
				J.fcall(ok, [(not J.mc_test(_RE2, L_UiTown.marketHTML())), "pouch full: only the full label"])
				if L_GameData.S is Dictionary: L_GameData.S["salts"] = 0.0
				else: J.sk(L_GameData.S, "salts", 0.0)
				J.fcall(arena, [[J.fcall(foe, [])]])
				J.fcall(eq, [J.g(L_GameSkillsMarket.buySaltMax(), "n"), 0.0, "not in battle"])
				J.fcall(eq, [(L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 0.0])
				J.fcall(eq, [L_UiView.trText("Buy max"), "En fazlasını al"])
				J.fcall(eq, [L_UiView.trText("Bought 2 Grave Salts for 40 gold."), "2 Mezar Tuzu 40 altına alındı."])
			return J.fcall(J.get_global("steps"), [["bag upgrades add 5 slots, four times", _f19], ["Grave Salts stack to 3", _f22], ["Buy max fills the salt pouch as far as the gold goes, in one click, and is disabled when nothing can be bought", _f24]])
		J.fcall(test, ["Market: bag upgrades add 5 slots, four times; Grave Salts stack to 3 (and 1 more)", _f18])
	J.fcall(_f1, [])
	var _f25 = func():
		var _d26 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d26.get("test") if _d26 is Dictionary else J.g(_d26, "test"))
		var ok_1 = (_d26.get("ok") if _d26 is Dictionary else J.g(_d26, "ok"))
		var eq_1 = (_d26.get("eq") if _d26 is Dictionary else J.g(_d26, "eq"))
		var near_1 = (_d26.get("near") if _d26 is Dictionary else J.g(_d26, "near"))
		var finite_1 = (_d26.get("finite") if _d26 is Dictionary else J.g(_d26, "finite"))
		var fmt_1 = (_d26.get("fmt") if _d26 is Dictionary else J.g(_d26, "fmt"))
		var BAD_TEXT_1 = (_d26.get("BAD_TEXT") if _d26 is Dictionary else J.g(_d26, "BAD_TEXT"))
		var cleanHTML_1 = (_d26.get("cleanHTML") if _d26 is Dictionary else J.g(_d26, "cleanHTML"))
		var mulberry32_1 = (_d26.get("mulberry32") if _d26 is Dictionary else J.g(_d26, "mulberry32"))
		var seed__1 = (_d26.get("seed") if _d26 is Dictionary else J.g(_d26, "seed"))
		var fix_1 = (_d26.get("fix") if _d26 is Dictionary else J.g(_d26, "fix"))
		var seq_1 = (_d26.get("seq") if _d26 is Dictionary else J.g(_d26, "seq"))
		var H_1 = (_d26.get("H") if _d26 is Dictionary else J.g(_d26, "H"))
		var fresh_1 = (_d26.get("fresh") if _d26 is Dictionary else J.g(_d26, "fresh"))
		var setLvl_1 = (_d26.get("setLvl") if _d26 is Dictionary else J.g(_d26, "setLvl"))
		var foe_1 = (_d26.get("foe") if _d26 is Dictionary else J.g(_d26, "foe"))
		var arena_1 = (_d26.get("arena") if _d26 is Dictionary else J.g(_d26, "arena"))
		var mkMinion_1 = (_d26.get("mkMinion") if _d26 is Dictionary else J.g(_d26, "mkMinion"))
		var corpse_1 = (_d26.get("corpse") if _d26 is Dictionary else J.g(_d26, "corpse"))
		var raiseScene_1 = (_d26.get("raiseScene") if _d26 is Dictionary else J.g(_d26, "raiseScene"))
		var wear_1 = (_d26.get("wear") if _d26 is Dictionary else J.g(_d26, "wear"))
		var give_1 = (_d26.get("give") if _d26 is Dictionary else J.g(_d26, "give"))
		var canon_1 = (_d26.get("canon") if _d26 is Dictionary else J.g(_d26, "canon"))
		var firstDiff_1 = (_d26.get("firstDiff") if _d26 is Dictionary else J.g(_d26, "firstDiff"))
		var renderAll_1 = (_d26.get("renderAll") if _d26 is Dictionary else J.g(_d26, "renderAll"))
		var TABS_1 = (_d26.get("TABS") if _d26 is Dictionary else J.g(_d26, "TABS"))
		var richState_1 = (_d26.get("richState") if _d26 is Dictionary else J.g(_d26, "richState"))
		var invariants_1 = (_d26.get("invariants") if _d26 is Dictionary else J.g(_d26, "invariants"))
		var NODE_1 = (_d26.get("NODE") if _d26 is Dictionary else J.g(_d26, "NODE"))
		var bossFight_1 = (_d26.get("bossFight") if _d26 is Dictionary else J.g(_d26, "bossFight"))
		var earn_1 = (_d26.get("earn") if _d26 is Dictionary else J.g(_d26, "earn"))
		var eventScene_1 = (_d26.get("eventScene") if _d26 is Dictionary else J.g(_d26, "eventScene"))
		var cursedRun_1 = (_d26.get("cursedRun") if _d26 is Dictionary else J.g(_d26, "cursedRun"))
		var wonRoom_1 = (_d26.get("wonRoom") if _d26 is Dictionary else J.g(_d26, "wonRoom"))
		var master_1 = (_d26.get("master") if _d26 is Dictionary else J.g(_d26, "master"))
		var board_1 = (_d26.get("board") if _d26 is Dictionary else J.g(_d26, "board"))
		var cdx_1 = (_d26.get("cdx") if _d26 is Dictionary else J.g(_d26, "cdx"))
		var _f27 = func():
			var _f28 = func():
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 6.0, "Skeleton Guard": 9.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 6.0, "Skeleton Guard": 9.0})
				J.sk_acc(L_GameData.S, "gold", 100.0)
				J.fcall(eq_1, [L_GameSkillsMarket.forgePoints(0.0), 6.0])
				J.fcall(fix_1, [0.5])
				var r_1 = L_GameSkillsMarket.forgeGear(0.0, "weapon")
				J.fcall(ok_1, [((not J.t((r_1.get("master") if r_1 is Dictionary else J.g(r_1, "master")))) if (r_1 is Array or r_1 is Dictionary or (r_1 and r_1 == r_1)) else r_1)])
				J.fcall(eq_1, [J.g(J.gi(L_GameData.ITEM, J.g((r_1.get("it") if r_1 is Dictionary else J.g(r_1, "it")), "id")), "set"), 0.0])
				J.fcall(eq_1, [J.g(J.gi(L_GameData.ITEM, J.g((r_1.get("it") if r_1 is Dictionary else J.g(r_1, "it")), "id")), "slot"), "weapon"])
				J.fcall(eq_1, [J.g(L_GameData.S, "gold"), (100.0 - J.n(L_GameSkillsMarket.forgeGold(0.0)))])
				J.fcall(eq_1, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat"), null])
				J.fcall(eq_1, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Skeleton Guard"), 9.0, "other gates untouched"])
				J.fcall(eq_1, [L_GameSkillsMarket.forgeGear(0.0, "weapon"), null, "out of trophies"])
				J.fcall(eq_1, [L_GameSkillsMarket.forgeGear(1.0, "cape"), null, "bad slot"])
			var _f29 = func():
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 7.0, "b:The Rat King": 1.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 7.0, "b:The Rat King": 1.0})
				J.sk_acc(L_GameData.S, "gold", 100.0)
				J.fcall(eq_1, [L_GameSkillsMarket.forgePoints(0.0), 12.0])
				J.fcall(fix_1, [0.5])
				L_GameSkillsMarket.forgeGear(0.0, "armor")
				J.fcall(eq_1, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Rat King"), 1.0])
				J.fcall(eq_1, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat"), 1.0])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 2.0, "b:The Rat King": 1.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 2.0, "b:The Rat King": 1.0})
				L_GameSkillsMarket.forgeGear(0.0, "relic")
				J.fcall(eq_1, [J.length_(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))])), 0.0])
			var _f30 = func():
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 6.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 6.0})
				J.sk_acc(L_GameData.S, "gold", 100.0)
				J.fcall(fix_1, [0.0])
				var r_2 = L_GameSkillsMarket.forgeGear(0.0, "relic")
				J.fcall(ok_1, [(r_2.get("master") if r_2 is Dictionary else J.g(r_2, "master"))])
				J.fcall(eq_1, [J.g(J.gi(L_GameData.ITEM, J.g((r_2.get("it") if r_2 is Dictionary else J.g(r_2, "it")), "id")), "set"), 1.0])
				J.fcall(eq_1, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "master"), 1.0])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Throne Guard": 6.0}
				else: J.sk(L_GameData.S, "trophies", {"Throne Guard": 6.0})
				J.sk_acc(L_GameData.S, "gold", 10000.0)
				var r2 = L_GameSkillsMarket.forgeGear(5.0, "weapon")
				J.fcall(ok_1, [(not J.t((r2.get("master") if r2 is Dictionary else J.g(r2, "master"))))])
				J.fcall(eq_1, [J.g(J.gi(L_GameData.ITEM, J.g((r2.get("it") if r2 is Dictionary else J.g(r2, "it")), "id")), "set"), 5.0])
			var _f31 = func():
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 12.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 12.0})
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(eq_1, [L_GameSkillsMarket.forgeGear(0.0, "weapon"), null])
				J.sk_acc(L_GameData.S, "gold", 100.0)
				while J.lt(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax()):
					J.fcall(give_1, ["0-ta"])
					pass
				J.fcall(eq_1, [L_GameSkillsMarket.forgeGear(0.0, "weapon"), null])
				if L_GameData.S is Dictionary: L_GameData.S["inv"] = []
				else: J.sk(L_GameData.S, "inv", [])
				J.fcall(arena_1, [[J.fcall(foe_1, [])]])
				J.fcall(eq_1, [L_GameSkillsMarket.forgeGear(0.0, "weapon"), null])
			var _f32 = func():
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 2.0, "t:Imp": 2.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 2.0, "t:Imp": 2.0})
				J.fcall(ok_1, [L_GameSkillsMarket.brew("hp")])
				J.fcall(eq_1, [J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp"), 1.0])
				J.fcall(eq_1, [J.length_(J.call_static("Object", "keys", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))])), 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 3.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 3.0})
				J.fcall(ok_1, [(not J.t(L_GameSkillsMarket.brew("mp"))), "only 3"])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"Tunnel Rat": 40.0}
				else: J.sk(L_GameData.S, "trophies", {"Tunnel Rat": 40.0})
				J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "mp", 3.0)
				J.fcall(ok_1, [(not J.t(L_GameSkillsMarket.brew("mp"))), "belt full"])
				J.fcall(ok_1, [(not J.t(L_GameSkillsMarket.brew("x")))])
			return J.fcall(J.get_global("steps"), [["six trophies from one gate and some gold forge that gate's gear", _f28], ["a boss heart counts as 5 and is spent last", _f29], ["20% masterworks come from the next gate (never past the last)", _f30], ["needs gold and bag space, only in town", _f31], ["any four trophies brew a potion", _f32]])
		J.fcall(test_1, ["Forge: six trophies from one gate and some gold forge that gate's gear; a boss heart counts as 5 and is spent last (and 3 more)", _f27])
	J.fcall(_f25, [])
	var _f33 = func():
		var _d34 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d34.get("test") if _d34 is Dictionary else J.g(_d34, "test"))
		var ok_2 = (_d34.get("ok") if _d34 is Dictionary else J.g(_d34, "ok"))
		var eq_2 = (_d34.get("eq") if _d34 is Dictionary else J.g(_d34, "eq"))
		var fresh_2 = (_d34.get("fresh") if _d34 is Dictionary else J.g(_d34, "fresh"))
		var setLvl_2 = (_d34.get("setLvl") if _d34 is Dictionary else J.g(_d34, "setLvl"))
		var foe_2 = (_d34.get("foe") if _d34 is Dictionary else J.g(_d34, "foe"))
		var arena_2 = (_d34.get("arena") if _d34 is Dictionary else J.g(_d34, "arena"))
		var mkMinion_2 = (_d34.get("mkMinion") if _d34 is Dictionary else J.g(_d34, "mkMinion"))
		var give_2 = (_d34.get("give") if _d34 is Dictionary else J.g(_d34, "give"))
		var renderAll_2 = (_d34.get("renderAll") if _d34 is Dictionary else J.g(_d34, "renderAll"))
		var invariants_2 = (_d34.get("invariants") if _d34 is Dictionary else J.g(_d34, "invariants"))
		var cdx_2 = (_d34.get("cdx") if _d34 is Dictionary else J.g(_d34, "cdx"))
		var _f35 = func():
			var _f36 = func(d = null):
				return (d.get("uq") if d is Dictionary else J.g(d, "uq"))
			return J.g(J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f36), "id")
		var uqId = _f35
		var _f37 = func(_rest0 = null, _rest1 = null, _rest2 = null, _rest3 = null, _rest4 = null, _rest5 = null, _rest6 = null, _rest7 = null, _rest8 = null, _rest9 = null, _rest10 = null, _rest11 = null, _rest12 = null, _rest13 = null, _rest14 = null, _rest15 = null):
			var t = J.rest_args([_rest0, _rest1, _rest2, _rest3, _rest4, _rest5, _rest6, _rest7, _rest8, _rest9, _rest10, _rest11, _rest12, _rest13, _rest14, _rest15])
			return {"traits": t}
		var bare = _f37
		var _f38 = func():
			var _f39 = func():
				J.fcall(fresh_2, [])
				J.fcall(setLvl_2, [6.0])
				var it = J.fcall(give_2, ["3-wa"])
				var d_1 = J.gi(L_GameData.ITEM, "3-wa")
				var mx = L_GamePhasesTown.rollMax(it, "hp")
				J.fcall(eq_2, [mx, J.m_max_v([1.0, J.m_round((J.n((L_GameData.ROLL_KEYS.get("hp") if L_GameData.ROLL_KEYS is Dictionary else J.g(L_GameData.ROLL_KEYS, "hp"))) * J.n(J.gi(L_GameData.TM, (d_1.get("set") if d_1 is Dictionary else J.g(d_1, "set"))))))]), "max is ROLL_KEYS x TM"])
				if it is Dictionary: it["ro"] = [["hp", 2.0], ["atk", L_GamePhasesTown.rollMax(it, "atk")]]
				else: J.sk(it, "ro", [["hp", 2.0], ["atk", L_GamePhasesTown.rollMax(it, "atk")]])
				J.fcall(eq_2, [L_GamePhasesTown.temperTo(it, 0.0), J.m_min_v([mx, (2.0 + J.m_max_v([1.0, J.m_ceil(((J.n(mx) - 2.0) * 0.25))]))])])
				J.fcall(eq_2, [L_GamePhasesTown.temperTo(it, 1.0), null, "a line at its best cannot be tempered"])
				var _f40 = func(n = null):
					return J.m_round((((J.n(L_GamePhasesTown.TEMPER_GOLD) * J.n(J.add((d_1.get("tier") if d_1 is Dictionary else J.g(d_1, "tier")), 1.0))) * (1.0 + (0.5 * J.n((d_1.get("set") if d_1 is Dictionary else J.g(d_1, "set")))))) * J.m_pow(L_GamePhasesTown.TEMPER_GROW, n)))
				var cost = _f40
				J.fcall(eq_2, [L_GamePhasesTown.temperCost(it), J.fcall(cost, [0.0])])
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(ok_2, [(not J.t(L_GamePhasesTown.temper((it.get("u") if it is Dictionary else J.g(it, "u")), 0.0))), "no gold"])
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				var to = L_GamePhasesTown.temperTo(it, 0.0)
				J.fcall(ok_2, [L_GamePhasesTown.temper((it.get("u") if it is Dictionary else J.g(it, "u")), 0.0)])
				J.fcall(eq_2, [J.gi(J.gi((it.get("ro") if it is Dictionary else J.g(it, "ro")), 0.0), 1.0), to])
				J.fcall(eq_2, [(it.get("tp") if it is Dictionary else J.g(it, "tp")), 1.0])
				J.fcall(eq_2, [J.g(L_GameData.S, "gold"), (1000000.0 - J.n(J.fcall(cost, [0.0])))])
				J.fcall(eq_2, [L_GamePhasesTown.temperCost(it), J.fcall(cost, [1.0]), "x TEMPER_GROW per temper of this piece"])
				J.fcall(ok_2, [(not J.t(L_GamePhasesTown.temper((it.get("u") if it is Dictionary else J.g(it, "u")), 1.0)))])
				J.fcall(ok_2, [(not J.t(L_GamePhasesTown.temper((it.get("u") if it is Dictionary else J.g(it, "u")), 7.0))), "no such line"])
				var n_1 = 0.0
				while ((L_GamePhasesTown.temperTo(it, 0.0) != null) and J.lt(n_1, 50.0)):
					J.fcall(ok_2, [L_GamePhasesTown.temper((it.get("u") if it is Dictionary else J.g(it, "u")), 0.0)])
					n_1 = J.n(n_1) + 1.0
					pass
				J.fcall(eq_2, [J.gi(J.gi((it.get("ro") if it is Dictionary else J.g(it, "ro")), 0.0), 1.0), mx, "never past its best"])
				J.fcall(eq_2, [(it.get("tp") if it is Dictionary else J.g(it, "tp")), J.add(1.0, n_1)])
				if it is Dictionary: it["ro"] = [["hp", (J.n(mx) - 1.0)]]
				else: J.sk(it, "ro", [["hp", (J.n(mx) - 1.0)]])
				J.fcall(eq_2, [L_GamePhasesTown.temperTo(it, 0.0), mx, "at least +1"])
				J.fcall(invariants_2, ["tempered"])
			var _f41 = func():
				J.fcall(fresh_2, [])
				J.fcall(setLvl_2, [1.0])
				if L_GameData.S is Dictionary: L_GameData.S["dust"] = 0.0
				else: J.sk(L_GameData.S, "dust", 0.0)
				var it_1 = J.fcall(give_2, ["3-wa"])
				if it_1 is Dictionary: it_1["ro"] = [["hp", 2.0]]
				else: J.sk(it_1, "ro", [["hp", 2.0]])
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				J.fcall(ok_2, [(not J.t(L_GamePhasesTown.workOpen()))])
				J.fcall(ok_2, [(not J.t(L_GamePhasesTown.temper((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")), 0.0))), "no workshop"])
				J.fcall(setLvl_2, [6.0])
				J.fcall(ok_2, [L_GamePhasesTown.temper((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")), 0.0)])
				if L_GameData.S is Dictionary: L_GameData.S["dust"] = 100.0
				else: J.sk(L_GameData.S, "dust", 100.0)
				J.fcall(ok_2, [L_GamePhasesTown.enchant((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")), 0.0)])
				J.fcall(eq_2, [(it_1.get("tp") if it_1 is Dictionary else J.g(it_1, "tp")), 1.0, "a dust re-roll keeps the count"])
				var uq = J.fcall(give_2, [J.fcall(uqId, [])])
				if uq is Dictionary: uq["ro"] = [["hp", 1.0]]
				else: J.sk(uq, "ro", [["hp", 1.0]])
				J.fcall(eq_2, [L_GamePhasesTown.temperTo(uq, 0.0), null])
				J.fcall(ok_2, [(not J.t(L_GamePhasesTown.temper((uq.get("u") if uq is Dictionary else J.g(uq, "u")), 0.0))), "uniques cannot be tempered"])
				J.fcall(arena_2, [[J.fcall(foe_2, [])]])
				J.fcall(ok_2, [(not J.t(L_GamePhasesTown.temper((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")), 0.0))), "not in battle"])
				L_GameRuns.flee()
				var bad = J.fcall(give_2, ["3-wa"])
				if bad is Dictionary: bad["ro"] = [["hp", 2.0]]
				else: J.sk(bad, "ro", [["hp", 2.0]])
				if bad is Dictionary: bad["tp"] = "x"
				else: J.sk(bad, "tp", "x")
				if uq is Dictionary: uq["tp"] = 3.0
				else: J.sk(uq, "tp", 3.0)
				var nm = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				var _f42 = func(u_1 = null):
					var _f43 = func(x = null):
						return J.eq((x.get("u") if x is Dictionary else J.g(x, "u")), u_1)
					return J.mc_find((nm.get("inv") if nm is Dictionary else J.g(nm, "inv")), _f43)
				var f = _f42
				J.fcall(eq_2, [J.g(J.fcall(f, [(it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u"))]), "tp"), 1.0, "kept"])
				J.fcall(ok_2, [(not J.has_key(J.fcall(f, [(bad.get("u") if bad is Dictionary else J.g(bad, "u"))]), "tp")), "junk dropped"])
				J.fcall(ok_2, [(not J.has_key(J.fcall(f, [(uq.get("u") if uq is Dictionary else J.g(uq, "u"))]), "tp")), "never on a unique"])
			return J.fcall(J.get_global("steps"), [["tempering moves a line a quarter of the way to its best roll, for gold that grows with each temper", _f39], ["tempering needs the workshop and town, refuses uniques, and its count survives re-rolls and saves", _f41]])
		J.fcall(test_2, ["Forge: tempering moves a line a quarter of the way to its best roll, for gold that grows with each temper (and 1 more)", _f38])
		var _f44 = func():
			J.fcall(fresh_2, [])
			J.fcall(setLvl_2, [6.0])
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			var it_2 = J.fcall(give_2, ["3-wa"])
			if it_2 is Dictionary: it_2["ro"] = [["hp", 2.0]]
			else: J.sk(it_2, "ro", [["hp", 2.0]])
			var mx_1 = L_GamePhasesTown.rollMax(it_2, "hp")
			var to_1 = L_GamePhasesTown.temperTo(it_2, 0.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
			else: J.sk(L_UiIcons.ui, "tab", "gear")
			J.mcall(L_UiInput.ACTIONS, "ench", [J.s((it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u")))])
			var h = J.fcall(renderAll_2, ["temper"])
			J.fcall(ok_2, [J.mc_includes(h, (("data-a=\"temper\" data-k=\"" + J.s((it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u")))) + "|0\""))])
			J.fcall(ok_2, [J.mc_includes(h, (((("Temper: 2 &rarr; " + J.s(to_1)) + " (max ") + J.s(mx_1)) + ")")), "shows from, to and max"])
			J.mcall(L_UiInput.ACTIONS, "temper", [(J.s((it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u"))) + "|0")])
			J.fcall(eq_2, [(it_2.get("tp") if it_2 is Dictionary else J.g(it_2, "tp")), 1.0])
			J.fcall(ok_2, [(J.mc_test(_RE3, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m")) if J.t((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))) else (L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")))])
			J.fcall(eq_2, [L_UiView.trText("Temper: 12 → 14 (max 16)"), "Tavla: 12 → 14 (en çok 16)"])
			J.fcall(ok_2, [J.mc_includes(L_UiView.trText("Tempered a line on Bone Blade."), "tavlandı")])
		J.fcall(test_2, ["Forge: the Temper button sits with the enchant choices and reads in Turkish", _f44])
		var _f45 = func():
			var _f46 = func():
				for _it47 in J.iter(L_GameSkillsMarket.COMPOUNDS):
					var c_2 = (_it47[0] if _it47 is Array and _it47.size() > 0 else J.gi(_it47, 0.0))
					var p_1 = (_it47[1] if _it47 is Array and _it47.size() > 1 else J.gi(_it47, 1.0))
					var q = (_it47[2] if _it47 is Array and _it47.size() > 2 else J.gi(_it47, 2.0))
					J.fcall(fresh_2, [])
					J.fcall(setLvl_2, [40.0])
					J.sk_acc(L_GameData.S, "gold", 10000000.0)
					var a_2 = J.fcall(mkMinion_2, [{"role": "striker", "lvl": 20.0, "traits": [p_1]}])
					var b_2 = J.fcall(mkMinion_2, [{"role": "striker", "lvl": 10.0, "traits": [q]}])
					var k = L_GamePhasesTown.fuse((a_2.get("uid") if a_2 is Dictionary else J.g(a_2, "uid")), (b_2.get("uid") if b_2 is Dictionary else J.g(b_2, "uid")))
					J.fcall(eq_2, [J.mc_join((k.get("traits") if k is Dictionary else J.g(k, "traits"))), c_2, c_2])
					var _t48 = L_GameSkillsMarket.hasTrait(k, p_1)
					var _t49 = (L_GameSkillsMarket.hasTrait(k, q) if (_t48 is Array or _t48 is Dictionary or (_t48 and _t48 == _t48)) else _t48)
					J.fcall(ok_2, [(L_GameSkillsMarket.hasTrait(k, c_2) if (_t49 is Array or _t49 is Dictionary or (_t49 and _t49 == _t49)) else _t49), ((((J.s(c_2) + " counts as ") + J.s(p_1)) + " and ") + J.s(q))])
					J.fcall(ok_2, [L_GamePhasesTown.compoundFound(c_2), (J.s(c_2) + " found")])
					var _t50 = (J.g(J.gi(L_GameSkillsMarket.TRAITS, c_2), "desc") if J.t(J.g(J.gi(L_GameSkillsMarket.TRAITS, c_2), "name")) else J.g(J.gi(L_GameSkillsMarket.TRAITS, c_2), "name"))
					J.fcall(ok_2, [(J.g(J.gi(L_GameSkillsMarket.TRAITS, c_2), "story") if (_t50 is Array or _t50 is Dictionary or (_t50 and _t50 == _t50)) else _t50)])
					pass
				J.fcall(eq_2, [(float(L_GameSkillsMarket.COMPOUNDS.size()) if L_GameSkillsMarket.COMPOUNDS is Array else J.length_(L_GameSkillsMarket.COMPOUNDS)), 12.0])
			var _f51 = func():
				J.fcall(eq_2, [J.mc_join(J.g(L_GamePhasesTown.fuseTraits(J.fcall(bare, ["unmarred", "crushing"]), J.fcall(bare, ["vicious"])), "tr")), "pristine,crushing", "Pristine before Bonebreaker"])
				J.fcall(eq_2, [J.mc_join(J.g(L_GamePhasesTown.fuseTraits(J.fcall(bare, ["rimeborn", "crushing"]), J.fcall(bare, ["cinderborn"])), "tr")), "shatterwrought,crushing", "Shatterwrought before Glaciermaul"])
				J.fcall(eq_2, [J.mc_join(J.g(L_GamePhasesTown.fuseTraits(J.fcall(bare, ["stitched", "gravebound"]), J.fcall(bare, ["thick"])), "tr")), "patchwork,gravebound", "Patchwork before Deathless Husk"])
				J.fcall(eq_2, [J.mc_join(J.g(L_GamePhasesTown.fuseTraits(J.fcall(bare, ["venom", "necrotic"]), J.fcall(bare, ["hexing"])), "tr")), "plaguebearer,hexing", "Plaguebearer takes the necrotic before Witchrot"])
				J.fcall(eq_2, [J.mc_join(J.g(L_GamePhasesTown.fuseTraits(J.fcall(bare, ["plaguebearer"]), J.fcall(bare, ["hexing"])), "tr")), "plaguebearer,hexing", "a compound is never an ingredient"])
				var r_3 = L_GamePhasesTown.fuseTraits(J.fcall(bare, ["thick", "stalwart", "venom"]), J.fcall(bare, ["necrotic", "warded"]))
				J.fcall(eq_2, [J.mc_join((r_3.get("tr") if r_3 is Dictionary else J.g(r_3, "tr"))), "thick,ironbound,plaguebearer", "merged first, so all fit under the cap"])
				J.fcall(eq_2, [J.mc_join((r_3.get("made") if r_3 is Dictionary else J.g(r_3, "made"))), "ironbound,plaguebearer"])
				J.fcall(eq_2, [J.mc_join(J.g(L_GamePhasesTown.fuseTraits(J.fcall(bare, ["plaguebearer"]), J.fcall(bare, ["necrotic", "venom"])), "tr")), "plaguebearer,necrotic,venom", "never two of one compound"])
				J.fcall(eq_2, [J.mc_join(J.g(L_GamePhasesTown.fuseTraits(J.fcall(bare, ["thick", "vicious", "leech"]), J.fcall(bare, ["stalwart"])), "tr")), "thick,vicious,leech", "no recipe: the old cap"])
				var e = {"traits": ["commander", "venom"], "elite": true}
				J.fcall(eq_2, [J.mc_join(J.g(L_GamePhasesTown.fuseTraits(e, J.fcall(bare, ["necrotic"])), "tr")), "commander,plaguebearer", "Commander never takes part"])
			return J.fcall(J.get_global("steps"), [["every recipe forms in the Flesh Pit and counts as both halves", _f46], ["recipes resolve in order, each trait feeds one, compounds never feed another, and the cap comes after", _f51]])
		J.fcall(test_2, ["Compounds: every recipe forms in the Flesh Pit and counts as both halves (and 1 more)", _f45])
		var _f52 = func():
			var _f53 = func(x_1 = null):
				return (x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0))
			var ids = J.mc_map(L_GameSkillsMarket.COMPOUNDS, _f53)
			for c_3 in J.iter(ids):
				var _t54 = (not J.mc_includes(L_GameSkillsMarket.TRAIT_IDS, c_3))
				var _t55 = ((not J.mc_includes(L_GameSkillsMarket.AFFIX_TRAITS, c_3)) if (_t54 is Array or _t54 is Dictionary or (_t54 and _t54 == _t54)) else _t54)
				J.fcall(ok_2, [((not J.mc_includes(L_GameSkillsMarket.DEATH_TRAITS, c_3)) if (_t55 is Array or _t55 is Dictionary or (_t55 and _t55 == _t55)) else _t55), c_3])
				var _f56 = func(k_1 = null):
					return J.eq((k_1.get("trait") if k_1 is Dictionary else J.g(k_1, "trait")), c_3)
				J.fcall(ok_2, [(not J.mc_some(J.call_static("Object", "values", [L_GameGateRules.CORPSE_CONDS]), _f56))])
				var _f57 = func(a_3 = null):
					return J.eq((a_3.get("trait") if a_3 is Dictionary else J.g(a_3, "trait")), c_3)
				J.fcall(ok_2, [(not J.mc_some(J.call_static("Object", "values", [L_GamePhasesTown.AFFIX]), _f57))])
				pass
			var i_2 = 0.0
			var _first58 = true
			while true:
				if not _first58:
					i_2 = J.n(i_2) + 1.0
					pass
				_first58 = false
				if not (J.lt(i_2, 300.0)):
					break
				J.fcall(ok_2, [(not J.mc_includes(ids, L_GameSkillsMarket.rollTrait([])))])
				pass
			J.fcall(fresh_2, [])
			var m_1 = J.fcall(mkMinion_2, [{"traits": ["bloodfiend"]}])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "compounds", ["bloodfiend", "nonsense", "bloodfiend"])
			var nm_1 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			var _f59 = func(x_2 = null):
				return J.eq((x_2.get("uid") if x_2 is Dictionary else J.g(x_2, "uid")), (m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))
			J.fcall(eq_2, [J.mc_join(J.g(J.mc_find((nm_1.get("army") if nm_1 is Dictionary else J.g(nm_1, "army")), _f59), "traits")), "bloodfiend"])
			J.fcall(eq_2, [J.mc_join(J.g((nm_1.get("ti") if nm_1 is Dictionary else J.g(nm_1, "ti")), "compounds")), "bloodfiend", "repaired"])
		J.fcall(test_2, ["Compounds: never rolled, never from a death or an affix, kept out of TRAIT_IDS, and kept by a save", _f52])
		var _f60 = func():
			J.fcall(fresh_2, [])
			var a_4 = J.fcall(foe_2, [])
			var b_3 = J.fcall(foe_2, [])
			J.fcall(arena_2, [[a_4, b_3]])
			var pl = J.fcall(mkMinion_2, [{"traits": ["plaguebearer"]}])
			if a_4 is Dictionary: a_4["dots"] = {"poison": {"d": 7.0, "t": 3.0}, "blight": {"d": 4.0, "t": 2.0}}
			else: J.sk(a_4, "dots", {"poison": {"d": 7.0, "t": 3.0}, "blight": {"d": 4.0, "t": 2.0}})
			if a_4 is Dictionary: a_4["hp"] = 0.0
			else: J.sk(a_4, "hp", 0.0)
			J.fcall(ok_2, [J.mc_test(_RE4, L_GameRuns.minionOnHit(pl, a_4))])
			var _t61 = (J.g((b_3.get("dots") if b_3 is Dictionary else J.g(b_3, "dots")), "poison") if J.t((b_3.get("dots") if b_3 is Dictionary else J.g(b_3, "dots"))) else (b_3.get("dots") if b_3 is Dictionary else J.g(b_3, "dots")))
			var _t62 = (J.g((b_3.get("dots") if b_3 is Dictionary else J.g(b_3, "dots")), "blight") if J.t((J.eq(J.g(J.g((b_3.get("dots") if b_3 is Dictionary else J.g(b_3, "dots")), "poison"), "d"), 7.0) if (_t61 is Array or _t61 is Dictionary or (_t61 and _t61 == _t61)) else _t61)) else (J.eq(J.g(J.g((b_3.get("dots") if b_3 is Dictionary else J.g(b_3, "dots")), "poison"), "d"), 7.0) if (_t61 is Array or _t61 is Dictionary or (_t61 and _t61 == _t61)) else _t61))
			J.fcall(ok_2, [(J.eq(J.g(J.g((b_3.get("dots") if b_3 is Dictionary else J.g(b_3, "dots")), "blight"), "d"), 4.0) if (_t62 is Array or _t62 is Dictionary or (_t62 and _t62 == _t62)) else _t62), "poison and blight jump"])
			J.fcall(fresh_2, [])
			J.fcall(arena_2, [[J.fcall(foe_2, [{"hp": 1000000.0}])]])
			var pw = J.fcall(mkMinion_2, [{"traits": ["patchwork"]}])
			L_GameRuns.hurtAlly(pw, 1000000000.0)
			J.fcall(ok_2, [J.gt((pw.get("hp") if pw is Dictionary else J.g(pw, "hp")), 0.0), "first rise"])
			L_GameRuns.hurtAlly(pw, 1000000000.0)
			J.fcall(ok_2, [J.gt((pw.get("hp") if pw is Dictionary else J.g(pw, "hp")), 0.0), "second rise"])
			L_GameRuns.hurtAlly(pw, 1000000000.0)
			J.fcall(eq_2, [(pw.get("hp") if pw is Dictionary else J.g(pw, "hp")), 0.0, "only twice"])
			L_GameGateRules.roomStart([])
			J.fcall(ok_2, [(not J.t((pw.get("sx") if pw is Dictionary else J.g(pw, "sx"))))])
			var dh = J.fcall(mkMinion_2, [{"traits": ["deathlesshusk"]}])
			L_GameRuns.hurtAlly(dh, 1000000000.0)
			J.fcall(eq_2, [(dh.get("hp") if dh is Dictionary else J.g(dh, "hp")), J.m_round((J.n((dh.get("maxHp") if dh is Dictionary else J.g(dh, "maxHp"))) * 0.5)), "rises at 50%"])
			J.fcall(ok_2, [L_GameSkillsMarket.hasTrait(dh, "gravebound"), "never shatters"])
			J.fcall(fresh_2, [])
			var e_1 = J.fcall(foe_2, [])
			J.fcall(arena_2, [[e_1]])
			var bb = J.fcall(mkMinion_2, [{"traits": ["bonebreaker"]}])
			var plain = J.fcall(mkMinion_2, [{}])
			J.fcall(eq_2, [L_GameRuns.breakK(bb, e_1), 1.0])
			L_GameGateRules.addSt(e_1, "sundered", 2.0)
			J.fcall(eq_2, [L_GameRuns.breakK(bb, e_1), 1.25, "+25% on Sundered"])
			J.fcall(eq_2, [L_GameRuns.breakK(plain, e_1), 1.0])
			var f_1 = J.fcall(foe_2, [])
			J.fcall(arena_2, [[f_1]])
			var gm = J.fcall(mkMinion_2, [{"traits": ["glaciermaul"]}])
			L_GameGateRules.addSt(f_1, "chilled", 2.0)
			L_GameRuns.minionOnHit(gm, f_1)
			J.fcall(ok_2, [L_GameGateRules.hasSt(f_1, "sundered"), "a Chilled foe is always Sundered"])
			var g_1 = J.fcall(foe_2, [])
			J.fcall(arena_2, [[g_1]])
			var sw = J.fcall(mkMinion_2, [{"traits": ["shatterwrought"]}])
			L_GameRuns.minionOnHit(sw, g_1)
			var _t63 = L_GameGateRules.hasSt(g_1, "chilled")
			J.fcall(ok_2, [((not (J.t((g_1.get("dots") if g_1 is Dictionary else J.g(g_1, "dots"))) and J.t(J.g((g_1.get("dots") if g_1 is Dictionary else J.g(g_1, "dots")), "burn")))) if (_t63 is Array or _t63 is Dictionary or (_t63 and _t63 == _t63)) else _t63), "Chill first"])
			L_GameRuns.minionOnHit(sw, g_1)
			J.fcall(ok_2, [(J.g((g_1.get("dots") if g_1 is Dictionary else J.g(g_1, "dots")), "burn") if J.t((g_1.get("dots") if g_1 is Dictionary else J.g(g_1, "dots"))) else (g_1.get("dots") if g_1 is Dictionary else J.g(g_1, "dots"))), "then Burn"])
			J.fcall(ok_2, [(not J.t(L_GameGateRules.addSt(sw, "chilled", 2.0)))])
			L_GameGateRules.addDot(sw, "burn", 10.0, 2.0)
			J.fcall(ok_2, [(not (J.t((sw.get("dots") if sw is Dictionary else J.g(sw, "dots"))) and J.t(J.g((sw.get("dots") if sw is Dictionary else J.g(sw, "dots")), "burn")))), "Shatterwrought is immune to both"])
			var ib = J.fcall(mkMinion_2, [{"traits": ["ironbound"]}])
			var _t64 = (not J.t(L_GameGateRules.addSt(ib, "hexed", 2.0)))
			J.fcall(ok_2, [((not J.t(L_GameGateRules.addSt(ib, "chilled", 2.0))) if (_t64 is Array or _t64 is Dictionary or (_t64 and _t64 == _t64)) else _t64)])
			var pr = J.fcall(mkMinion_2, [{"traits": ["pristine"]}])
			J.fcall(ok_2, [(not J.t(L_GameGateRules.addSt(pr, "sundered", 2.0)))])
			J.fcall(ok_2, [L_GameGateRules.addSt(plain, "sundered", 2.0)])
			var h_1 = J.fcall(foe_2, [])
			J.fcall(arena_2, [[h_1]])
			var wr = J.fcall(mkMinion_2, [{"traits": ["witchrot"]}])
			if h_1 is Dictionary: h_1["dots"] = {"blight": {"d": 5.0, "t": 2.0}}
			else: J.sk(h_1, "dots", {"blight": {"d": 5.0, "t": 2.0}})
			L_GameRuns.minionOnHit(wr, h_1)
			var _t65 = (J.g((h_1.get("dots") if h_1 is Dictionary else J.g(h_1, "dots")), "blight") if J.t((h_1.get("dots") if h_1 is Dictionary else J.g(h_1, "dots"))) else (h_1.get("dots") if h_1 is Dictionary else J.g(h_1, "dots")))
			J.fcall(ok_2, [(L_GameGateRules.hasSt(h_1, "hexed") if (_t65 is Array or _t65 is Dictionary or (_t65 and _t65 == _t65)) else _t65), "Witchrot: blighted, so hexed too"])
		J.fcall(test_2, ["Compounds: Plaguebearer spreads, Patchwork rises twice, Deathless Husk at half HP, Bonebreaker, Glaciermaul and the immunities", _f60])
		var _f66 = func():
			J.fcall(fresh_2, [])
			J.fcall(setLvl_2, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}])
			else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}]))
			J.sk_acc(L_GameData.S, "gold", 100000.0)
			J.del((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "compounds")
			var a_5 = J.fcall(mkMinion_2, [{"role": "mender", "lvl": 9.0, "traits": ["venom", "thick"]}])
			var b_4 = J.fcall(mkMinion_2, [{"role": "mender", "lvl": 8.0, "traits": ["necrotic"]}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "fuse"
			else: J.sk(L_UiIcons.ui, "tab", "fuse")
			J.mcall(L_UiInput.ACTIONS, "fusepick", [J.s((a_5.get("uid") if a_5 is Dictionary else J.g(a_5, "uid")))])
			var h_2 = J.fcall(renderAll_2, ["preview"])
			var _t67 = J.mc_includes(h_2, "Becomes: Thick-boned, ???")
			J.fcall(ok_2, [(_t67 if (_t67 is Array or _t67 is Dictionary or (_t67 and _t67 == _t67)) else J.mc_includes(h_2, "Becomes: ???, Thick-boned")), "traits shown, the unfound one hidden"])
			J.fcall(ok_2, [J.mc_includes(h_2, "Something new will form")])
			J.fcall(ok_2, [(not J.mc_includes(h_2, "Plaguebearer"))])
			var c_4 = J.fcall(cdx_2, ["fusion"])
			var _t68 = J.mc_includes(c_4, "Compounds")
			var _t70 = ((not J.mc_includes(c_4, "Plaguebearer")) if (_t68 is Array or _t68 is Dictionary or (_t68 and _t68 == _t68)) else _t68)
			var _t71 = _t70
			if (_t71 is Array or _t71 is Dictionary or (_t71 and _t71 == _t71)):
				var _t72 = J.mc_match(c_4, J.re("\\?\\?\\?", "g"))
				_t71 = (J.length_((_t72 if (_t72 is Array or _t72 is Dictionary or (_t72 and _t72 == _t72)) else [])) >= 12.0)
			J.fcall(ok_2, [_t71, "all 12 listed as ???"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "compounds", ["plaguebearer"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "fuse"
			else: J.sk(L_UiIcons.ui, "tab", "fuse")
			J.mcall(L_UiInput.ACTIONS, "fusepick", [J.s((a_5.get("uid") if a_5 is Dictionary else J.g(a_5, "uid")))])
			J.mcall(L_UiInput.ACTIONS, "fusepick", [J.s((a_5.get("uid") if a_5 is Dictionary else J.g(a_5, "uid")))])
			h_2 = J.fcall(renderAll_2, ["found"])
			var _t73 = J.mc_includes(h_2, "Plaguebearer")
			J.fcall(ok_2, [((not J.mc_includes(h_2, "Something new will form")) if (_t73 is Array or _t73 is Dictionary or (_t73 and _t73 == _t73)) else _t73), "named once found"])
			J.del((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "compounds")
			J.mcall(L_UiInput.ACTIONS, "fuse", [J.s((b_4.get("uid") if b_4 is Dictionary else J.g(b_4, "uid")))])
			J.mcall(L_UiInput.ACTIONS, "fuse", [J.s((b_4.get("uid") if b_4 is Dictionary else J.g(b_4, "uid")))])
			J.fcall(ok_2, [L_GamePhasesTown.compoundFound("plaguebearer")])
			J.fcall(ok_2, [(J.mc_test(_RE5, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m")) if J.t((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))) else (L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")))])
			c_4 = J.fcall(cdx_2, ["fusion"])
			var _t74 = J.mc_includes(c_4, "Plaguebearer")
			J.fcall(ok_2, [(J.mc_includes(c_4, "Found") if (_t74 is Array or _t74 is Dictionary or (_t74 and _t74 == _t74)) else _t74), "found in the Codex"])
			var _f75 = func(x_3 = null):
				return (x_3[0] if x_3 is Array and x_3.size() > 0 else J.gi(x_3, 0.0))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "compounds", J.mc_map(L_GameSkillsMarket.COMPOUNDS, _f75))
			var _f76 = func(s_4 = null):
				return J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace(s_4, J.re("&middot;", "g"), "·"), J.re("&#39;", "g"), "'"), J.re("&amp;", "g"), "&"), J.re("&[a-z#0-9]+;", "gi"), " ")
			var _f77 = func(s_5 = null):
				return J.mc_test(_RE6, s_5)
			var nodes = J.mc_filter(J.mc_map(J.mc_split(J.mc_replace(L_UiCodex.codexSection("fusion"), J.re("<[^>]+>", "g"), "\u0001"), "\u0001"), _f76), _f77)
			for s_6 in J.iter(nodes):
				J.fcall(ok_2, [(not J.eq(L_UiView.trText(s_6), s_6)), (("Turkish for \"" + J.s(J.mc_slice(J.mc_trim(s_6), 0.0, 80.0))) + "\"")])
				pass
			for _it78 in J.iter(L_GameSkillsMarket.COMPOUNDS):
				var k_2 = (_it78[0] if _it78 is Array and _it78.size() > 0 else J.gi(_it78, 0.0))
				var t_1 = ((J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, k_2), "desc")) + " ") + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, k_2), "story")))
				var _t79 = (not J.eq(L_UiView.trText(t_1), t_1))
				J.fcall(ok_2, [((not J.mc_test(_RE7, L_UiView.trText(t_1))) if (_t79 is Array or _t79 is Dictionary or (_t79 and _t79 == _t79)) else _t79), ("tooltip in Turkish: " + J.s(k_2))])
				J.fcall(ok_2, [(not J.eq(L_UiView.trText(J.g(J.gi(L_GameSkillsMarket.TRAITS, k_2), "name")), J.g(J.gi(L_GameSkillsMarket.TRAITS, k_2), "name"))), ("name " + J.s(k_2))])
				pass
			for s_7 in J.iter(["Becomes", "Something new will form", "Something new has formed in the pit", "Temper", "Compounds"]):
				J.fcall(ok_2, [J.mc_has(L_Tr.TR_DICT, s_7), s_7])
				pass
		J.fcall(test_2, ["Compounds: discovery, the Flesh Pit preview and the Codex, in Turkish too", _f66])
	J.fcall(_f33, [])
	var _f80 = func():
		var _d81 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d81.get("test") if _d81 is Dictionary else J.g(_d81, "test"))
		var ok_3 = (_d81.get("ok") if _d81 is Dictionary else J.g(_d81, "ok"))
		var eq_3 = (_d81.get("eq") if _d81 is Dictionary else J.g(_d81, "eq"))
		var fix_2 = (_d81.get("fix") if _d81 is Dictionary else J.g(_d81, "fix"))
		var fresh_3 = (_d81.get("fresh") if _d81 is Dictionary else J.g(_d81, "fresh"))
		var setLvl_3 = (_d81.get("setLvl") if _d81 is Dictionary else J.g(_d81, "setLvl"))
		var foe_3 = (_d81.get("foe") if _d81 is Dictionary else J.g(_d81, "foe"))
		var arena_3 = (_d81.get("arena") if _d81 is Dictionary else J.g(_d81, "arena"))
		var mkMinion_3 = (_d81.get("mkMinion") if _d81 is Dictionary else J.g(_d81, "mkMinion"))
		var renderAll_3 = (_d81.get("renderAll") if _d81 is Dictionary else J.g(_d81, "renderAll"))
		var wear_2 = (_d81.get("wear") if _d81 is Dictionary else J.g(_d81, "wear"))
		var _f82 = func():
			J.fcall(fresh_3, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 10000.0
			else: J.sk(L_GameData.S, "dust", 10000.0)
			if L_GameData.S is Dictionary: L_GameData.S["inv"] = []
			else: J.sk(L_GameData.S, "inv", [])
			return L_GameData.S
		var rich = _f82
		var _f83 = func(boss = null, n_2 = null):
			var _o84 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _k85 = L_GameForge.hfKey(boss)
			var _t86 = J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), L_GameForge.hfKey(boss))
			var _t87 = J.add((_t86 if (_t86 is Array or _t86 is Dictionary or (_t86 and _t86 == _t86)) else 0.0), (n_2 if (n_2 is Array or n_2 is Dictionary or (n_2 and n_2 == n_2)) else 1.0))
			J.si(_o84, _k85, _t87)
		var heart = _f83
		var _f88 = func(boss_1 = null, slot = null, n_3 = null):
			return J.mc_slice(L_GameForge.hfLinesFor(boss_1, slot), 0.0, n_3)
		var lines = _f88
		var _f89 = func():
			var _f90 = func():
				var _f91 = func(D_ = null):
					return J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0)
				var _f92 = func(B = null):
					return (B.get("name") if B is Dictionary else J.g(B, "name"))
				var all = J.mc_concat(J.mc_map(L_GameData.DUNGEONS, _f91), L_GameData.TW_BOSS, J.mc_map(L_GameData.SECRET, _f92))
				var _f93 = func(b_5 = null):
					J.fcall(ok_3, [J.gi(L_GameForge.HF_LINES, b_5), ("lines for " + J.s(b_5))])
					J.fcall(eq_3, [J.g(J.new_obj("Set", [J.gi(L_GameForge.HF_LINES, b_5)]), "size"), 6.0, b_5])
					var _f94 = func(k_3 = null):
						return J.fcall(ok_3, [(J.gi(L_GameData.ROLL_KEYS, k_3) != null), ((J.s(b_5) + ": ") + J.s(k_3))])
					J.mc_forEach(J.gi(L_GameForge.HF_LINES, b_5), _f94)
					J.fcall(ok_3, [J.gi(L_GameSkillsMarket.TROPHY, L_GameForge.hfKey(b_5)), ("a heart trophy for " + J.s(b_5))])
					J.fcall(ok_3, [L_GameForge.hfInfo(b_5), b_5])
				J.mc_forEach(all, _f93)
				var _f95 = func(B_1 = null):
					var I = L_GameForge.hfInfo((B_1.get("name") if B_1 is Dictionary else J.g(B_1, "name")))
					J.fcall(eq_3, [(I.get("n") if I is Dictionary else J.g(I, "n")), 3.0])
					J.fcall(ok_3, [J.gi(L_GameForge.HF_POW, (I.get("pw") if I is Dictionary else J.g(I, "pw"))), (J.s((B_1.get("name") if B_1 is Dictionary else J.g(B_1, "name"))) + " power")])
					J.fcall(eq_3, [J.g(J.gi(L_GameForge.HF_POW, (I.get("pw") if I is Dictionary else J.g(I, "pw"))), "boss"), (B_1.get("name") if B_1 is Dictionary else J.g(B_1, "name"))])
				J.mc_forEach(L_GameData.SECRET, _f95)
				var H_2 = L_GameForge.hfInfo("The Hunger")
				J.fcall(eq_3, [(H_2.get("pw") if H_2 is Dictionary else J.g(H_2, "pw")), "hungry"])
				J.fcall(eq_3, [(H_2.get("set") if H_2 is Dictionary else J.g(H_2, "set")), L_GameData.ABBEY])
				J.fcall(eq_3, [(H_2.get("n") if H_2 is Dictionary else J.g(H_2, "n")), 3.0])
				var _f96 = func(D__1 = null, i_3 = null):
					var I_1 = L_GameForge.hfInfo(J.gi((D__1.get("boss") if D__1 is Dictionary else J.g(D__1, "boss")), 0.0))
					J.fcall(eq_3, [(I_1.get("set") if I_1 is Dictionary else J.g(I_1, "set")), i_3])
					J.fcall(eq_3, [(I_1.get("n") if I_1 is Dictionary else J.g(I_1, "n")), 2.0])
					J.fcall(ok_3, [(not J.t((I_1.get("pw") if I_1 is Dictionary else J.g(I_1, "pw"))))])
				J.mc_forEach(J.mc_slice(L_GameData.DUNGEONS, 0.0, L_GameData.GATE_N), _f96)
				var w1 = L_GameForge.hfInfo((L_GameData.TW_BOSS[0] if L_GameData.TW_BOSS is Array and L_GameData.TW_BOSS.size() > 0 else J.gi(L_GameData.TW_BOSS, 0.0)))
				var w9 = L_GameForge.hfInfo((L_GameData.TW_BOSS[8] if L_GameData.TW_BOSS is Array and L_GameData.TW_BOSS.size() > 8 else J.gi(L_GameData.TW_BOSS, 8.0)))
				J.fcall(ok_3, [J.gt((w9.get("m") if w9 is Dictionary else J.g(w9, "m")), (w1.get("m") if w1 is Dictionary else J.g(w1, "m"))), "deeper wardens forge stronger lines"])
				J.fcall(eq_3, [(w1.get("set") if w1 is Dictionary else J.g(w1, "set")), 5.0])
				J.fcall(ok_3, [(L_GameForge.hfInfo("Tunnel Rat") == null), "no heart, no forge"])
			var _f97 = func():
				J.fcall(rich, [])
				var b_6 = J.gi(J.g((L_GameData.DUNGEONS[2] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 2 else J.gi(L_GameData.DUNGEONS, 2.0)), "boss"), 0.0)
				J.fcall(heart, [b_6, 2.0])
				var L_ = J.fcall(lines, [b_6, "weapon", 2.0])
				var c_5 = L_GameForge.hfCost(b_6)
				var g_2 = J.g(L_GameData.S, "gold")
				var d_2 = (L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))
				var it_3 = L_GameForge.heartforge(b_6, "weapon", L_)
				J.fcall(ok_3, [it_3, "forged"])
				J.fcall(eq_3, [(it_3.get("hf") if it_3 is Dictionary else J.g(it_3, "hf")), b_6])
				J.fcall(eq_3, [J.g(J.gi(L_GameData.ITEM, (it_3.get("id") if it_3 is Dictionary else J.g(it_3, "id"))), "set"), 2.0])
				J.fcall(eq_3, [J.g(J.gi(L_GameData.ITEM, (it_3.get("id") if it_3 is Dictionary else J.g(it_3, "id"))), "slot"), "weapon"])
				J.fcall(ok_3, [(not J.t(J.g(J.gi(L_GameData.ITEM, (it_3.get("id") if it_3 is Dictionary else J.g(it_3, "id"))), "uq")))])
				var _f98 = func(r_4 = null):
					return (r_4[0] if r_4 is Array and r_4.size() > 0 else J.gi(r_4, 0.0))
				J.fcall(eq_3, [J.mc_join(J.mc_map((it_3.get("ro") if it_3 is Dictionary else J.g(it_3, "ro")), _f98)), J.mc_join(L_), "the lines you picked"])
				var _f99 = func(_p0 = null):
					var k_4 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
					var v = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
					return J.fcall(eq_3, [v, L_GameForge.hfLineVal(L_GameForge.hfInfo(b_6), k_4), "top of the range"])
				J.mc_forEach((it_3.get("ro") if it_3 is Dictionary else J.g(it_3, "ro")), _f99)
				J.fcall(eq_3, [(J.n(g_2) - J.n(J.g(L_GameData.S, "gold"))), (c_5.get("g") if c_5 is Dictionary else J.g(c_5, "g"))])
				J.fcall(eq_3, [(J.n(d_2) - J.n((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")))), (c_5.get("d") if c_5 is Dictionary else J.g(c_5, "d"))])
				J.fcall(eq_3, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), L_GameForge.hfKey(b_6)), 1.0])
				J.fcall(eq_3, [L_GamePlayer.T_("heartforged"), 1.0])
				J.fcall(ok_3, [(not J.t(L_GameForge.heartforge(b_6, "weapon", [(L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0))]))), "needs two lines"])
				J.fcall(ok_3, [(not J.t(L_GameForge.heartforge(b_6, "weapon", [(L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)), (L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0))]))), "two different lines"])
				J.fcall(ok_3, [(not J.t(L_GameForge.heartforge(b_6, "weapon", [(L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)), "nope"]))), "from the list"])
				L_GameForge.heartforge(b_6, "weapon", L_)
				J.fcall(ok_3, [(not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), L_GameForge.hfKey(b_6)))), "the last heart is gone"])
				J.fcall(ok_3, [(not J.t(L_GameForge.heartforge(b_6, "weapon", L_))), "no heart left"])
				J.fcall(heart, [b_6])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				J.fcall(ok_3, [(not J.t(L_GameForge.heartforge(b_6, "weapon", L_))), "only in town"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(ok_3, [(not J.t(L_GameForge.heartforge(b_6, "weapon", L_))), "needs the gold"])
			return J.fcall(J.get_global("steps"), [["every gate boss, warden, secret master and the Hunger has six real lines; masters and the Hunger carry a power", _f90], ["forging spends a heart, gold and dust and gives a set piece with exactly the chosen lines at the top of their range", _f97]])
		J.fcall(test_3, ["Heartforge: every gate boss, warden, secret master and the Hunger has six real lines; masters and the Hunger carry a power (and 1 more)", _f89])
		var _f100 = func():
			var _f101 = func():
				J.fcall(rich, [])
				var _f102 = func(b_7 = null):
					var _f103 = func(sl = null):
						var _f104 = func(k_5 = null):
							return J.fcall(ok_3, [((not J.t(J.gi(L_GameData.ROLL_SLOT, k_5))) if J.t((not J.t(J.gi(L_GameData.ROLL_SLOT, k_5)))) else J.mc_includes(J.gi(L_GameData.ROLL_SLOT, k_5), sl)), ((((J.s(b_7) + " ") + J.s(sl)) + " ") + J.s(k_5))])
						return J.mc_forEach(L_GameForge.hfLinesFor(b_7, sl), _f104)
					return J.mc_forEach(L_GameData.GEAR_SLOTS, _f103)
				J.mc_forEach(J.call_static("Object", "keys", [L_GameForge.HF_LINES]), _f102)
				var m_2 = J.g((L_GameData.SECRET[1] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 1 else J.gi(L_GameData.SECRET, 1.0)), "name")
				J.fcall(heart, [m_2])
				var it_4 = L_GameForge.heartforge(m_2, "armor", J.fcall(lines, [m_2, "armor", 2.0]))
				J.fcall(ok_3, [it_4])
				J.fcall(eq_3, [J.length_((it_4.get("ro") if it_4 is Dictionary else J.g(it_4, "ro"))), 2.0])
				J.fcall(eq_3, [(it_4.get("pw") if it_4 is Dictionary else J.g(it_4, "pw")), L_GameForge.powOf(m_2)])
				J.fcall(eq_3, [J.g(J.gi(L_GameData.ITEM, (it_4.get("id") if it_4 is Dictionary else J.g(it_4, "id"))), "set"), 5.0])
				J.fcall(heart, ["The Hunger"])
				var h_3 = L_GameForge.heartforge("The Hunger", "relic", J.fcall(lines, ["The Hunger", "relic", 2.0]))
				J.fcall(ok_3, [h_3])
				J.fcall(eq_3, [(h_3.get("pw") if h_3 is Dictionary else J.g(h_3, "pw")), "hungry"])
				J.fcall(eq_3, [J.g(J.gi(L_GameData.ITEM, (h_3.get("id") if h_3 is Dictionary else J.g(h_3, "id"))), "set"), L_GameData.ABBEY, "the Scribe's Regalia"])
			var _f105 = func():
				J.fcall(rich, [])
				var _f106 = func(d_3 = null):
					return (J.eq((d_3.get("set") if d_3 is Dictionary else J.g(d_3, "set")), 1.0) if J.t(((not J.t((d_3.get("tower") if d_3 is Dictionary else J.g(d_3, "tower")))) if J.t((d_3.get("uq") if d_3 is Dictionary else J.g(d_3, "uq"))) else (d_3.get("uq") if d_3 is Dictionary else J.g(d_3, "uq")))) else ((not J.t((d_3.get("tower") if d_3 is Dictionary else J.g(d_3, "tower")))) if J.t((d_3.get("uq") if d_3 is Dictionary else J.g(d_3, "uq"))) else (d_3.get("uq") if d_3 is Dictionary else J.g(d_3, "uq"))))
				var u_2 = J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f106)
				var _o107 = L_GameData.S
				var _t108 = J.n((_o107.get("uid") if _o107 is Dictionary else J.g(_o107, "uid")))
				if _o107 is Dictionary: _o107["uid"] = _t108 + 1.0
				else: J.sk(_o107, "uid", _t108 + 1.0)
				J.mc_push((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), {"u": (_t108 + 1.0), "id": (u_2.get("id") if u_2 is Dictionary else J.g(u_2, "id"))})
				var k_6 = L_GamePhasesTown.uniqHeart((u_2.get("id") if u_2 is Dictionary else J.g(u_2, "id")))
				var b_8 = J.mc_slice(k_6, 2.0)
				J.fcall(heart, [b_8])
				J.fcall(ok_3, [L_GameForge.hfGuard(b_8), "the unique still needs it"])
				var L__1 = J.fcall(lines, [b_8, "weapon", 2.0])
				J.fcall(ok_3, [(not J.t(L_GameForge.heartforge(b_8, "weapon", L__1))), "not without force"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hforge"
				else: J.sk(L_UiIcons.ui, "tab", "hforge")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfB"] = b_8
				else: J.sk(L_UiIcons.ui, "hfB", b_8)
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfS"] = "weapon"
				else: J.sk(L_UiIcons.ui, "hfS", "weapon")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfL"] = J.mc_slice(L__1)
				else: J.sk(L_UiIcons.ui, "hfL", J.mc_slice(L__1))
				J.mcall(L_UiInput.ACTIONS, "hforge", [])
				J.fcall(eq_3, [(L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "hf", "first press asks"])
				J.fcall(ok_3, [J.mc_test(_RE8, J.fcall(renderAll_3, ["confirm"]))])
				J.mcall(L_UiInput.ACTIONS, "hforge", [])
				var _f109 = func(it_5 = null):
					return J.eq((it_5.get("hf") if it_5 is Dictionary else J.g(it_5, "hf")), b_8)
				J.fcall(ok_3, [J.mc_some((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f109), "forged on the second press"])
				J.fcall(ok_3, [(not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_6)))])
				J.fcall(rich, [])
				J.fcall(heart, [b_8, J.add(L_GamePhasesTown.heartsKept(k_6), 1.0)])
				J.fcall(ok_3, [(not J.t(L_GameForge.hfGuard(b_8))), "a spare heart forges freely"])
			return J.fcall(J.get_global("steps"), [["lines respect the slot; secret masters and the Hunger add their power as a third line", _f101], ["it warns before it spends a heart a held unique still needs; the press-again forges anyway", _f105]])
		J.fcall(test_3, ["Heartforge: lines respect the slot; secret masters and the Hunger add their power as a third line (and 1 more)", _f100])
		var _f110 = func():
			J.fcall(rich, [])
			var b_9 = J.gi(J.g((L_GameData.DUNGEONS[4] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 4 else J.gi(L_GameData.DUNGEONS, 4.0)), "boss"), 0.0)
			J.fcall(heart, [b_9, 3.0])
			var L__2 = J.fcall(lines, [b_9, "armor", 2.0])
			var it_6 = L_GameForge.heartforge(b_9, "armor", L__2)
			var I_2 = L_GameForge.hfInfo(b_9)
			var i_4 = 0.0
			var _first111 = true
			while true:
				if not _first111:
					i_4 = J.n(i_4) + 1.0
					pass
				_first111 = false
				if not (J.lt(i_4, 10.0)):
					break
				L_GameForge.hfReroll(it_6)
				var _f112 = func(r_5 = null):
					return (r_5[0] if r_5 is Array and r_5.size() > 0 else J.gi(r_5, 0.0))
				J.fcall(eq_3, [J.mc_join(J.mc_map((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro")), _f112)), J.mc_join(L__2), "lines kept"])
				var _f113 = func(_p0 = null):
					var k_7 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
					var v_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
					var _t114 = J.ge(v_1, (J.m_round(((J.n(J.gi(L_GameData.ROLL_KEYS, k_7)) * J.n((I_2.get("m") if I_2 is Dictionary else J.g(I_2, "m")))) * J.n((L_GameForge.HF_RE[0] if L_GameForge.HF_RE is Array and L_GameForge.HF_RE.size() > 0 else J.gi(L_GameForge.HF_RE, 0.0))))) - 1.0))
					return J.fcall(ok_3, [(J.le(v_1, L_GameForge.hfLineVal(I_2, k_7)) if (_t114 is Array or _t114 is Dictionary or (_t114 and _t114 == _t114)) else _t114), "80-100%"])
				J.mc_forEach((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro")), _f113)
				pass
			var _f115 = func(k_8 = null):
				return (not J.mc_includes(L__2, k_8))
			var left = J.mc_filter(L_GameForge.hfLinesFor(b_9, "armor"), _f115)
			J.fcall(ok_3, [((float(left.size()) if left is Array else J.length_(left)) > 0.0)])
			J.fcall(ok_3, [(not J.t(L_GameForge.hfSwap((it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")), 0.0, (L__2[1] if L__2 is Array and L__2.size() > 1 else J.gi(L__2, 1.0))))), "not a line it already has"])
			J.fcall(ok_3, [L_GameForge.hfSwap((it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")), 0.0, (left[0] if left is Array and left.size() > 0 else J.gi(left, 0.0)))])
			J.fcall(eq_3, [J.gi(J.gi((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro")), 0.0), 0.0), (left[0] if left is Array and left.size() > 0 else J.gi(left, 0.0))])
			J.fcall(eq_3, [J.gi(J.gi((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro")), 0.0), 1.0), L_GameForge.hfLineVal(I_2, (left[0] if left is Array and left.size() > 0 else J.gi(left, 0.0)))])
			J.fcall(eq_3, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), L_GameForge.hfKey(b_9)), 1.0])
			J.fcall(eq_3, [L_GamePlayer.T_("hfSwaps"), 1.0])
			J.fcall(ok_3, [(not J.t(L_GameForge.hfSwap((it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")), 0.0, "nope"))), "only from its list"])
			J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), L_GameForge.hfKey(b_9))
			J.fcall(ok_3, [(not J.t(L_GameForge.hfSwap((it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")), 1.0, ((left[1] if left is Array and left.size() > 1 else J.gi(left, 1.0)) if J.t((left[1] if left is Array and left.size() > 1 else J.gi(left, 1.0))) else (left[0] if left is Array and left.size() > 0 else J.gi(left, 0.0)))))), "needs a heart"])
			J.fcall(heart, [b_9])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "bag"
			else: J.sk(L_UiIcons.ui, "tab", "bag")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfsw"] = (it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u"))
			else: J.sk(L_UiIcons.ui, "hfsw", (it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")))
			J.fcall(ok_3, [J.mc_test(_RE9, L_UiHero.hfSwapHTML(it_6)), "the swap choices show"])
			J.fcall(ok_3, [J.mc_test(_RE10, (L_UiPanels.itemCard(it_6, "") if J.t(J.fv(L_UiPanels.itemCard)) else "Heartforged from"))])
		J.fcall(test_3, ["Heartforge: a reforge re-rolls the values but never the lines; a second heart swaps one line", _f110])
		var _f116 = func():
			J.fcall(rich, [])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
			else: J.sk(L_GameData.S, "trophies", {})
			var _f117 = func(k_9 = null):
				return J.mc_startsWith(k_9, "t:")
			var tk = J.mc_filter(J.call_static("Object", "keys", [L_GameSkillsMarket.TROPHY]), _f117)
			J.fcall(ok_3, [((float(tk.size()) if tk is Array else J.length_(tk)) > 0.0), "Tower trophies exist"])
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (tk[0] if tk is Array and tk.size() > 0 else J.gi(tk, 0.0)), 5.0)
			J.fcall(ok_3, [(not J.t(L_GameForge.forgeTower("weapon"))), "five is not enough"])
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (tk[0] if tk is Array and tk.size() > 0 else J.gi(tk, 0.0)), (J.n(L_GameForge.TW_FORGE_N) * 40.0))
			var g_3 = J.g(L_GameData.S, "gold")
			var extra = 0.0
			var i_5 = 0.0
			var _first118 = true
			while true:
				if not _first118:
					i_5 = J.n(i_5) + 1.0
					pass
				_first118 = false
				if not (J.lt(i_5, 40.0)):
					break
				var r_6 = L_GameForge.forgeTower(J.gi(L_GameData.GEAR_SLOTS, J.mod(i_5, (float(L_GameData.GEAR_SLOTS.size()) if L_GameData.GEAR_SLOTS is Array else J.length_(L_GameData.GEAR_SLOTS)))))
				J.fcall(ok_3, [((r_6.get("it") if r_6 is Dictionary else J.g(r_6, "it")) if (r_6 is Array or r_6 is Dictionary or (r_6 and r_6 == r_6)) else r_6), "forged"])
				J.fcall(eq_3, [J.g(J.gi(L_GameData.ITEM, J.g((r_6.get("it") if r_6 is Dictionary else J.g(r_6, "it")), "id")), "set"), 5.0])
				if J.t((r_6.get("extra") if r_6 is Dictionary else J.g(r_6, "extra"))):
					extra = J.n(extra) + 1.0
					pass
				if L_GameData.S is Dictionary: L_GameData.S["inv"] = []
				else: J.sk(L_GameData.S, "inv", [])
				pass
			J.fcall(eq_3, [(J.n(g_3) - J.n(J.g(L_GameData.S, "gold"))), (40.0 * J.n(L_GameForge.TW_FORGE_GOLD))])
			J.fcall(ok_3, [(not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (tk[0] if tk is Array and tk.size() > 0 else J.gi(tk, 0.0))))), "all spent"])
			J.fcall(ok_3, [(J.lt(extra, 30.0) if J.t(J.gt(extra, 0.0)) else J.gt(extra, 0.0)), (("an extra line now and then (" + J.s(extra)) + ")")])
		J.fcall(test_3, ["Tower forge: six Tower trophies and gold forge Throne-set gear, sometimes with an extra line", _f116])
		var _f119 = func():
			J.fcall(fresh_3, [40.0])
			var t_2 = J.fcall(foe_3, [{"hp": 1000000.0, "atk": 100.0}])
			J.fcall(arena_3, [[t_2], 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var _f120 = func(pw_1 = null):
				var _o121 = L_GameData.S
				var _t122 = J.n((_o121.get("uid") if _o121 is Dictionary else J.g(_o121, "uid")))
				if _o121 is Dictionary: _o121["uid"] = _t122 + 1.0
				else: J.sk(_o121, "uid", _t122 + 1.0)
				var _f123 = func(d_4 = null):
					var _t124 = ((not J.t((d_4.get("uq") if d_4 is Dictionary else J.g(d_4, "uq")))) if J.t(J.eq((d_4.get("slot") if d_4 is Dictionary else J.g(d_4, "slot")), "relic")) else J.eq((d_4.get("slot") if d_4 is Dictionary else J.g(d_4, "slot")), "relic"))
					return (J.eq((d_4.get("set") if d_4 is Dictionary else J.g(d_4, "set")), 5.0) if (_t124 is Array or _t124 is Dictionary or (_t124 and _t124 == _t124)) else _t124)
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic", {"u": (_t122 + 1.0), "id": J.g(J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f123), "id"), "hf": "x", "pw": pw_1})
			var put = _f120
			J.fcall(put, ["tide"])
			if P__1 is Dictionary: P__1["mana"] = 0.0
			else: J.sk(P__1, "mana", 0.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn", 3.0)
			L_GameForge.hfTurn()
			J.fcall(eq_3, [(P__1.get("mana") if P__1 is Dictionary else J.g(P__1, "mana")), J.m_round((J.n(L_GamePlayer.pMana()) * 0.06))])
			J.fcall(put, ["regrow"])
			var m_3 = J.fcall(mkMinion_3, [{"lvl": 30.0}])
			if m_3 is Dictionary: m_3["hp"] = 1.0
			else: J.sk(m_3, "hp", 1.0)
			L_GameForge.hfTurn()
			J.fcall(ok_3, [J.gt((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), 1.0), "mends"])
			J.fcall(put, ["brood"])
			J.fcall(eq_3, [L_GameForge.hfPoison(t_2, "poison", 100.0), 125.0, "on a foe"])
			J.fcall(eq_3, [L_GameForge.hfPoison(m_3, "poison", 100.0), 100.0, "not on your own"])
			J.fcall(eq_3, [L_GameForge.hfPoison((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "poison", 100.0), 100.0])
			J.fcall(eq_3, [L_GameForge.hfPoison(t_2, "bleed", 100.0), 100.0, "poison only"])
			J.fcall(put, ["scales"])
			L_GameRuns.HITTER = t_2
			var h_4 = (t_2.get("hp") if t_2 is Dictionary else J.g(t_2, "hp"))
			L_GameForge.hfScales(P__1, 500.0)
			J.fcall(ok_3, [J.lt((t_2.get("hp") if t_2 is Dictionary else J.g(t_2, "hp")), h_4), "the blow comes back as fire"])
			L_GameRuns.HITTER = null
			J.fcall(put, ["mirror"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mirU", 0.0)
			J.fcall(ok_3, [L_GameForge.hfFree(), "first skill free"])
			L_GameForge.hfSkill()
			J.fcall(ok_3, [(not J.t(L_GameForge.hfFree()))])
			J.fcall(put, ["verse"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "verseN", 0.0)
			J.fcall(ok_3, [(not J.t(L_GameForge.hfFree()))])
			L_GameForge.hfSkill()
			L_GameForge.hfSkill()
			J.fcall(ok_3, [L_GameForge.hfFree(), "the third is free"])
			L_GameForge.hfSkill()
			J.fcall(ok_3, [(not J.t(L_GameForge.hfFree()))])
			J.fcall(put, ["hungry"])
			if P__1 is Dictionary: P__1["hp"] = 1.0
			else: J.sk(P__1, "hp", 1.0)
			L_GameForge.hfKill(t_2)
			J.fcall(eq_3, [(P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")), (1.0 + J.m_round((J.n(L_GamePlayer.pMax()) * 0.03)))])
			J.fcall(put, [null])
			if P__1 is Dictionary: P__1["mana"] = 0.0
			else: J.sk(P__1, "mana", 0.0)
			L_GameForge.hfTurn()
			J.fcall(eq_3, [(P__1.get("mana") if P__1 is Dictionary else J.g(P__1, "mana")), 0.0, "no power, nothing"])
		J.fcall(test_3, ["Minor powers: Tide, Regrowth, Brood, Scales, Verse, Mirror and the Hungry Page do what they say", _f119])
		var _f125 = func():
			J.fcall(eq_3, [L_GameForge.softLv(10.0), 10.0])
			J.fcall(eq_3, [L_GameForge.softLv(L_GameForge.GOLD_SOFT_LV), L_GameForge.GOLD_SOFT_LV])
			J.fcall(eq_3, [L_GameForge.softLv(J.add(L_GameForge.GOLD_SOFT_LV, 30.0)), J.add(L_GameForge.GOLD_SOFT_LV, (30.0 * J.n(L_GameForge.GOLD_SOFT_K)))])
			J.fcall(ok_3, [J.lt(L_GameForge.softLv(80.0), 80.0)])
			J.fcall(rich, [])
			var b_10 = J.gi(J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "boss"), 0.0)
			J.fcall(heart, [b_10])
			var it_7 = L_GameForge.heartforge(b_10, "weapon", J.fcall(lines, [b_10, "weapon", 2.0]))
			var _o126 = L_GameData.S
			var _t127 = J.n((_o126.get("uid") if _o126 is Dictionary else J.g(_o126, "uid")))
			if _o126 is Dictionary: _o126["uid"] = _t127 + 1.0
			else: J.sk(_o126, "uid", _t127 + 1.0)
			var _o128 = L_GameData.S
			var _t129 = J.n((_o128.get("uid") if _o128 is Dictionary else J.g(_o128, "uid")))
			if _o128 is Dictionary: _o128["uid"] = _t129 + 1.0
			else: J.sk(_o128, "uid", _t129 + 1.0)
			J.mc_push((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), {"u": (_t127 + 1.0), "id": (it_7.get("id") if it_7 is Dictionary else J.g(it_7, "id")), "hf": "Nobody", "pw": "tide"}, {"u": (_t129 + 1.0), "id": (it_7.get("id") if it_7 is Dictionary else J.g(it_7, "id")), "pw": "brood"})
			var g_4 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			var _f130 = func(x_4 = null):
				return J.eq((x_4.get("u") if x_4 is Dictionary else J.g(x_4, "u")), (it_7.get("u") if it_7 is Dictionary else J.g(it_7, "u")))
			var a_6 = J.mc_find((g_4.get("inv") if g_4 is Dictionary else J.g(g_4, "inv")), _f130)
			J.fcall(eq_3, [(a_6.get("hf") if a_6 is Dictionary else J.g(a_6, "hf")), b_10, "kept"])
			J.fcall(eq_3, [J.length_((a_6.get("ro") if a_6 is Dictionary else J.g(a_6, "ro"))), 2.0])
			var bad_1 = J.mc_slice((g_4.get("inv") if g_4 is Dictionary else J.g(g_4, "inv")), (-2.0))
			var _f131 = func(x_5 = null):
				return (((x_5.get("pw") if x_5 is Dictionary else J.g(x_5, "pw")) == null) if J.t(((x_5.get("hf") if x_5 is Dictionary else J.g(x_5, "hf")) == null)) else ((x_5.get("hf") if x_5 is Dictionary else J.g(x_5, "hf")) == null))
			J.fcall(ok_3, [J.mc_every(bad_1, _f131), "unknown boss or a power without a heart is cleared"])
		J.fcall(test_3, ["Late gold: past level 35 the level part of gold grows at a third; old saves keep heartforged items and lose bad fields", _f125])
		var _f132 = func():
			J.fcall(fresh_3, [60.0])
			var di = [null]
			di[0] = 0.0
			var _first133 = true
			while true:
				if not _first133:
					di[0] = J.n(di[0]) + 1.0
					pass
				_first133 = false
				if not (J.lt(di[0], L_GameData.GATE_N)):
					break
				var _f134 = func(r_7 = null):
					var _f135 = func(b_11 = null):
						var _t136 = L_GameData.tableFor(di[0], r_7, b_11, false)
						var _f137 = func(row = null):
							var id = ((row[0] if row is Array and row.size() > 0 else J.gi(row, 0.0)) if J.call_static("Array", "isArray", [row]) else ((row.get("id") if row is Dictionary else J.g(row, "id")) if J.t((row.get("id") if row is Dictionary else J.g(row, "id"))) else row))
							J.fcall(ok_3, [((not J.t(J.gi(L_GameData.ITEM, id))) if J.t((not J.t(J.gi(L_GameData.ITEM, id)))) else (not J.eq(J.g(J.gi(L_GameData.ITEM, id), "set"), L_GameData.ABBEY))), ((("gate " + J.s(di[0])) + " ") + J.s(id))])
						return J.mc_forEach((_t136 if (_t136 is Array or _t136 is Dictionary or (_t136 and _t136 == _t136)) else []), _f137)
					return J.mc_forEach([true, false], _f135)
				J.mc_forEach(["vanguard", "striker", "mender"], _f134)
				pass
			var _f138 = func(row_1 = null):
				var id_1 = ((row_1[0] if row_1 is Array and row_1.size() > 0 else J.gi(row_1, 0.0)) if J.call_static("Array", "isArray", [row_1]) else ((row_1.get("id") if row_1 is Dictionary else J.g(row_1, "id")) if J.t((row_1.get("id") if row_1 is Dictionary else J.g(row_1, "id"))) else row_1))
				return ((not J.t(J.gi(L_GameData.ITEM, id_1))) if J.t((not J.t(J.gi(L_GameData.ITEM, id_1)))) else (not J.eq(J.g(J.gi(L_GameData.ITEM, id_1), "set"), L_GameData.ABBEY)))
			J.fcall(ok_3, [J.mc_every((L_GameData.towerTable(100.0) if J.t(J.fv(L_GameData.towerTable)) else []), _f138), "not in the Tower"])
		J.fcall(test_3, ["Abbey gear stays in the abbey: the Scribe's Regalia drops nowhere else", _f132])
		var _f139 = func():
			J.fcall(rich, [])
			J.fcall(heart, [J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name")])
			J.fcall(heart, [J.gi(J.g((L_GameData.DUNGEONS[1] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 1 else J.gi(L_GameData.DUNGEONS, 1.0)), "boss"), 0.0)])
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name"), 1.0)
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), J.gi(J.g((L_GameData.DUNGEONS[1] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 1 else J.gi(L_GameData.DUNGEONS, 1.0)), "boss"), 0.0), 1.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "hforge"
			else: J.sk(L_UiIcons.ui, "tab", "hforge")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hfB"] = J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name")
			else: J.sk(L_UiIcons.ui, "hfB", J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name"))
			var h_5 = J.fcall(renderAll_3, ["forge"])
			var _t140 = J.mc_test(_RE11, h_5)
			var _t141 = (J.mc_test(_RE12, h_5) if (_t140 is Array or _t140 is Dictionary or (_t140 and _t140 == _t140)) else _t140)
			var _t142 = (J.mc_test(_RE13, h_5) if (_t141 is Array or _t141 is Dictionary or (_t141 and _t141 == _t141)) else _t141)
			J.fcall(ok_3, [(J.mc_test(_RE14, h_5) if (_t142 is Array or _t142 is Dictionary or (_t142 and _t142 == _t142)) else _t142)])
			J.fcall(ok_3, [J.mc_includes(h_5, J.g(J.gi(L_GameForge.HF_POW, L_GameForge.powOf(J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name"))), "name")), "the power is named"])
			J.mcall(L_UiInput.ACTIONS, "hfl", [J.gi(J.fcall(lines, [J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name"), "weapon", 1.0]), 0.0)])
			J.mcall(L_UiInput.ACTIONS, "hfl", [J.gi(J.fcall(lines, [J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name"), "weapon", 2.0]), 1.0)])
			J.fcall(eq_3, [J.length_((L_UiIcons.ui.get("hfL") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfL"))), 2.0])
			J.mcall(L_UiInput.ACTIONS, "hforge", [])
			var _f143 = func(it_8 = null):
				return J.eq((it_8.get("pw") if it_8 is Dictionary else J.g(it_8, "pw")), L_GameForge.powOf(J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name")))
			J.fcall(ok_3, [J.mc_some((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f143), "forged from the screen"])
			var c_6 = L_UiCodex.codexSection("forge")
			var _t144 = J.mc_includes(c_6, J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name"))
			var _t145 = (J.mc_includes(c_6, "Hell Tower forge") if (_t144 is Array or _t144 is Dictionary or (_t144 and _t144 == _t144)) else _t144)
			J.fcall(ok_3, [(J.mc_includes(c_6, "Late gold") if (_t145 is Array or _t145 is Dictionary or (_t145 and _t145 == _t145)) else _t145)])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _f146 = func(p_2 = null):
				J.fcall(ok_3, [(not J.eq(L_UiView.trText((p_2.get("name") if p_2 is Dictionary else J.g(p_2, "name"))), (p_2.get("name") if p_2 is Dictionary else J.g(p_2, "name")))), (p_2.get("name") if p_2 is Dictionary else J.g(p_2, "name"))])
				J.fcall(ok_3, [(not J.eq(L_UiView.trText((p_2.get("desc") if p_2 is Dictionary else J.g(p_2, "desc"))), (p_2.get("desc") if p_2 is Dictionary else J.g(p_2, "desc")))), (p_2.get("desc") if p_2 is Dictionary else J.g(p_2, "desc"))])
			J.mc_forEach(J.call_static("Object", "values", [L_GameForge.HF_POW]), _f146)
			var _f147 = func(s_8 = null):
				return J.fcall(ok_3, [(not J.eq(L_UiView.trText(s_8), s_8)), s_8])
			J.mc_forEach(["Heartforge", "Hell Tower forge", "Heartforged from The Rat King", "Swap a line", "Your bag is full", "Press again: a unique you hold still needs this heart"], _f147)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test_3, ["Heartforge: the Forge, the Codex and Turkish", _f139])
	J.fcall(_f80, [])
	var _f148 = func():
		var _d149 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d149.get("test") if _d149 is Dictionary else J.g(_d149, "test"))
		var ok_4 = (_d149.get("ok") if _d149 is Dictionary else J.g(_d149, "ok"))
		var eq_4 = (_d149.get("eq") if _d149 is Dictionary else J.g(_d149, "eq"))
		var fix_3 = (_d149.get("fix") if _d149 is Dictionary else J.g(_d149, "fix"))
		var fresh_4 = (_d149.get("fresh") if _d149 is Dictionary else J.g(_d149, "fresh"))
		var setLvl_4 = (_d149.get("setLvl") if _d149 is Dictionary else J.g(_d149, "setLvl"))
		var foe_4 = (_d149.get("foe") if _d149 is Dictionary else J.g(_d149, "foe"))
		var arena_4 = (_d149.get("arena") if _d149 is Dictionary else J.g(_d149, "arena"))
		var mkMinion_4 = (_d149.get("mkMinion") if _d149 is Dictionary else J.g(_d149, "mkMinion"))
		var renderAll_4 = (_d149.get("renderAll") if _d149 is Dictionary else J.g(_d149, "renderAll"))
		var _f150 = func(g_5 = null, n_4 = null):
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
			else: J.sk(L_GameData.S, "trophies", {})
			for k_10 in J.keys(L_GameSkillsMarket.TROPHY):
				if (not J.mc_startsWith(k_10, "b:") and J.ge(L_GameBrew.partGate(k_10), (g_5 if (g_5 is Array or g_5 is Dictionary or (g_5 and g_5 == g_5)) else 0.0))):
					J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_10, (n_4 if (n_4 is Array or n_4 is Dictionary or (n_4 and n_4 == n_4)) else 3.0))
					pass
				pass
		var pouch = _f150
		var _f151 = func():
			J.fcall(fresh_4, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 100000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 1000.0
			else: J.sk(L_GameData.S, "dust", 1000.0)
			return L_GameData.S
		var town = _f151
		var _f152 = func():
			var _f153 = func():
				var _f154 = func(k_11 = null):
					return (not J.mc_startsWith(k_11, "b:"))
				var _f155 = func(k_12 = null):
					return J.fcall(ok_4, [J.gi(L_GameSkillsMarket.TROPHY_PART, J.g(J.gi(L_GameSkillsMarket.TROPHY, k_12), "role")), (J.s(k_12) + " has a role")])
				J.mc_forEach(J.mc_filter(J.call_static("Object", "keys", [L_GameSkillsMarket.TROPHY]), _f154), _f155)
				J.fcall(town, [])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "brewed", 1.0)
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
				else: J.sk(L_GameData.S, "trophies", {})
				J.fcall(ok_4, [(not J.t(L_GameBrew.brewCan("oil_fire"))), "no parts"])
				var _f156 = func(k_13 = null):
					var _t157 = (not J.mc_startsWith(k_13, "b:"))
					var _t158 = ((not J.mc_startsWith(k_13, "t:")) if (_t157 is Array or _t157 is Dictionary or (_t157 and _t157 == _t157)) else _t157)
					return (J.lt(L_GameSkillsMarket.trophyGate(k_13), 2.0) if (_t158 is Array or _t158 is Dictionary or (_t158 and _t158 == _t158)) else _t158)
				var lo = J.mc_filter(J.call_static("Object", "keys", [L_GameSkillsMarket.TROPHY]), _f156)
				var _f159 = func(k_14 = null):
					J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_14, 9.0)
					return 9.0
				J.mc_forEach(lo, _f159)
				J.fcall(ok_4, [(not J.t(L_GameBrew.brewCan("oil_fire"))), "gate E and D parts do not make an oil"])
				var _f160 = func(k_15 = null):
					return (J.ge(L_GameSkillsMarket.trophyGate(k_15), 1.0) if J.t(J.eq(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_15), "role"), "mender")) else J.eq(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_15), "role"), "mender"))
				J.fcall(ok_4, [J.eq(L_GameBrew.brewCan("inc_low"), J.mc_some(lo, _f160)), "Low Incense takes gate D menders"])
				J.fcall(pouch, [2.0, 3.0])
				var _f161 = func(a_7 = null, b_12 = null):
					return J.add(a_7, b_12)
				var n0 = J.mc_reduce(J.call_static("Object", "values", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f161, 0.0)
				var g_6 = J.g(L_GameData.S, "gold")
				J.fcall(ok_4, [L_GameBrew.brewIt("oil_fire")])
				J.fcall(eq_4, [L_GameBrew.stashN("oil_fire"), 1.0])
				J.fcall(eq_4, [(J.n(g_6) - J.n(J.g(L_GameData.S, "gold"))), L_GameBrew.brewGold("oil_fire")])
				var _f162 = func(a_8 = null, b_13 = null):
					return J.add(a_8, b_13)
				J.fcall(eq_4, [(J.n(n0) - J.n(J.mc_reduce(J.call_static("Object", "values", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), _f162, 0.0))), 4.0, "3 striker + 1 reaper"])
				var _f163 = func(k_16 = null):
					return J.mc_startsWith(k_16, "t:")
				var tw = J.mc_filter(J.call_static("Object", "keys", [L_GameSkillsMarket.TROPHY]), _f163)
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
				else: J.sk(L_GameData.S, "trophies", {})
				var _f164 = func(k_17 = null):
					var _t165 = J.m_max_v([3.0, L_GameData.PACE_BREW_TRO])
					J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_17, _t165)
					return _t165
				J.mc_forEach(tw, _f164)
				var _f166 = func(k_18 = null):
					return J.eq(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_18), "role"), "vanguard")
				var _t167 = L_GameBrew.brewCan("bn_courage")
				J.fcall(ok_4, [(_t167 if (_t167 is Array or _t167 is Dictionary or (_t167 and _t167 == _t167)) else (not J.mc_some(tw, _f166))), "Tower trophies count as the deepest gate"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				J.fcall(pouch, [0.0, 9.0])
				J.fcall(ok_4, [(not J.t(L_GameBrew.brewIt("dr_iron"))), "only in town"])
			var _f168 = func():
				J.fcall(town, [])
				J.fcall(pouch, [0.0, 50.0])
				var i_6 = 0.0
				var _first169 = true
				while true:
					if not _first169:
						i_6 = J.n(i_6) + 1.0
						pass
					_first169 = false
					if not (J.lt(i_6, 7.0)):
						break
					L_GameBrew.brewIt("inc_low")
					pass
				J.fcall(eq_4, [L_GameBrew.stashN("inc_low"), L_GameBrew.BREW_STASH])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {"b:The Rat King": 1.0}
				else: J.sk(L_GameData.S, "trophies", {"b:The Rat King": 1.0})
				J.fcall(ok_4, [(not J.t(L_GameBrew.brewCan("ch_draft"))), "two hearts"])
				J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Rat King", 2.0)
				J.fcall(ok_4, [L_GameBrew.brewIt("ch_draft")])
				J.fcall(ok_4, [(not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Rat King")))])
				var _f170 = func(d_5 = null):
					return (J.eq((d_5.get("set") if d_5 is Dictionary else J.g(d_5, "set")), 0.0) if J.t(((not J.t((d_5.get("tower") if d_5 is Dictionary else J.g(d_5, "tower")))) if J.t((d_5.get("uq") if d_5 is Dictionary else J.g(d_5, "uq"))) else (d_5.get("uq") if d_5 is Dictionary else J.g(d_5, "uq")))) else ((not J.t((d_5.get("tower") if d_5 is Dictionary else J.g(d_5, "tower")))) if J.t((d_5.get("uq") if d_5 is Dictionary else J.g(d_5, "uq"))) else (d_5.get("uq") if d_5 is Dictionary else J.g(d_5, "uq"))))
				var u_3 = J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f170)
				var _o171 = L_GameData.S
				var _t172 = J.n((_o171.get("uid") if _o171 is Dictionary else J.g(_o171, "uid")))
				if _o171 is Dictionary: _o171["uid"] = _t172 + 1.0
				else: J.sk(_o171, "uid", _t172 + 1.0)
				J.mc_push((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), {"u": (_t172 + 1.0), "id": (u_3.get("id") if u_3 is Dictionary else J.g(u_3, "id"))})
				J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Rat King", 3.0)
				J.fcall(ok_4, [(not J.t(L_GameBrew.brewCan("ch_draft"))), "the unique needs them"])
				J.fcall(eq_4, [J.length_(L_GameBrew.spareHearts()), 0.0])
			return J.fcall(J.get_global("steps"), [["every trophy kind has a role; recipes need their parts from a deep enough gate, spend the cheapest and some gold", _f153], ["the stash holds five of each; charms take spare hearts, never those a unique still needs", _f168]])
		J.fcall(test_4, ["Brewing: every trophy kind has a role; recipes need their parts from a deep enough gate, spend the cheapest and some gold (and 1 more)", _f152])
		var _f173 = func():
			J.fcall(town, [])
			J.fcall(pouch, [0.0, 50.0])
			J.fcall(eq_4, [L_GameBrew.beltMax(), L_GameSkillsMarket.BELT_MAX])
			var i_7 = 0.0
			var _first174 = true
			while true:
				if not _first174:
					i_7 = J.n(i_7) + 1.0
					pass
				_first174 = false
				if not (J.lt(i_7, 9.0)):
					break
				L_GameBrew.brewIt("dr_iron")
				pass
			J.fcall(eq_4, [J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "iron"), L_GameSkillsMarket.BELT_MAX])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "forge", 2.0)
			J.fcall(eq_4, [L_GameBrew.beltMax(), J.add(L_GameSkillsMarket.BELT_MAX, 1.0)])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "forge", 3.0)
			J.fcall(eq_4, [L_GameBrew.beltMax(), J.m_min_v([L_GameBrew.BELT_CAP, J.add(L_GameSkillsMarket.BELT_MAX, 2.0)])])
			J.fcall(ok_4, [L_GameBrew.brewIt("dr_iron")])
			J.sk_acc(L_GameData.S, "gold", 100000.0)
			var _t175 = L_GameSkillsMarket.buyPotion("hp")
			var _t176 = (L_GameSkillsMarket.buyPotion("hp") if (_t175 is Array or _t175 is Dictionary or (_t175 and _t175 == _t175)) else _t175)
			var _t177 = (L_GameSkillsMarket.buyPotion("hp") if (_t176 is Array or _t176 is Dictionary or (_t176 and _t176 == _t176)) else _t176)
			J.fcall(ok_4, [(L_GameSkillsMarket.buyPotion("hp") if (_t177 is Array or _t177 is Dictionary or (_t177 and _t177 == _t177)) else _t177), "four potions with the bigger belt"])
			var g_7 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"belt": {"hp": 2.0, "mp": 1.0}}])])]))
			J.fcall(eq_4, [J.g((g_7.get("belt") if g_7 is Dictionary else J.g(g_7, "belt")), "hp"), 2.0])
			J.fcall(ok_4, [(not J.t(J.g((g_7.get("belt") if g_7 is Dictionary else J.g(g_7, "belt")), "iron"))), "no draughts in an old belt"])
			var g2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"belt": {"hp": 9.0, "mp": 0.0, "iron": 9.0}, "build": {}}])])]))
			J.fcall(eq_4, [J.g((g2.get("belt") if g2 is Dictionary else J.g(g2, "belt")), "hp"), L_GameSkillsMarket.BELT_MAX])
			J.fcall(eq_4, [J.g((g2.get("belt") if g2 is Dictionary else J.g(g2, "belt")), "iron"), L_GameSkillsMarket.BELT_MAX])
		J.fcall(test_4, ["Belt: draughts go on the belt; it holds one more at Forge levels 2 and 3; old belts load", _f173])
		var _f178 = func():
			J.fcall(fresh_4, [30.0])
			var t_3 = J.fcall(foe_4, [{"hp": 1000000.0, "atk": 100.0}])
			J.fcall(arena_4, [[t_3], 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			var P__2 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var m_4 = J.fcall(mkMinion_4, [{"lvl": 20.0}])
			J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "iron", 1.0)
			J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "blood", 1.0)
			if P__2 is Dictionary: P__2["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__2, "hp", L_GamePlayer.pMax())
			var h_6 = (P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp"))
			L_GameRuns.hurtAlly(P__2, 100.0)
			var full = (J.n(h_6) - J.n((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp"))))
			if P__2 is Dictionary: P__2["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__2, "hp", L_GamePlayer.pMax())
			J.fcall(ok_4, [L_GameSkillsMarket.drink("iron")])
			J.fcall(eq_4, [J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "iron"), 0.0])
			h_6 = (P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp"))
			L_GameRuns.hurtAlly(P__2, 100.0)
			J.fcall(eq_4, [(J.n(h_6) - J.n((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")))), J.m_round((J.n(full) * (1.0 - J.n(L_GameBrew.IRON_DR)))), "25% less"])
			var mh = (m_4.get("hp") if m_4 is Dictionary else J.g(m_4, "hp"))
			L_GameRuns.hurtAlly(m_4, 100.0)
			J.fcall(ok_4, [((J.n(mh) - J.n((m_4.get("hp") if m_4 is Dictionary else J.g(m_4, "hp")))) < 100.0), "minions too"])
			var _o179 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			var _t180 = J.add((_o179.get("turn") if _o179 is Dictionary else J.g(_o179, "turn")), L_GameBrew.IRON_TURNS)
			if _o179 is Dictionary: _o179["turn"] = _t180
			else: J.sk(_o179, "turn", _t180)
			if P__2 is Dictionary: P__2["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__2, "hp", L_GamePlayer.pMax())
			h_6 = (P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp"))
			L_GameRuns.hurtAlly(P__2, 100.0)
			J.fcall(eq_4, [(J.n(h_6) - J.n((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")))), full, "wears off"])
			if P__2 is Dictionary: P__2["hp"] = 10.0
			else: J.sk(P__2, "hp", 10.0)
			if m_4 is Dictionary: m_4["hp"] = 1.0
			else: J.sk(m_4, "hp", 1.0)
			J.fcall(ok_4, [L_GameSkillsMarket.drink("blood")])
			J.fcall(ok_4, [(J.gt((m_4.get("hp") if m_4 is Dictionary else J.g(m_4, "hp")), 1.0) if J.t(J.gt((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), 10.0)) else J.gt((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), 10.0)), "both mended"])
			J.fcall(eq_4, [J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "blood"), 0.0])
			J.fcall(ok_4, [(not J.t(L_GameSkillsMarket.drink("blood"))), "none left"])
			J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "iron", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["pacts"] = ["dry"]
			else: J.sk(L_GameData.S, "pacts", ["dry"])
			J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp", 1.0)
			J.fcall(ok_4, [(not J.t(L_GameSkillsMarket.drink("hp"))), "Dry Throat: no potions"])
			if P__2 is Dictionary: P__2["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__2, "hp", L_GamePlayer.pMax())
			J.fcall(ok_4, [L_GameSkillsMarket.drink("iron"), "draughts still work"])
			h_6 = (P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp"))
			L_GameRuns.hurtAlly(P__2, 100.0)
			J.fcall(eq_4, [(J.n(h_6) - J.n((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")))), J.m_round((J.n(full) * (1.0 - (J.n(L_GameBrew.IRON_DR) * J.n(L_GameProgression.PACT_DRY))))), "at half"])
		J.fcall(test_4, ["Draughts: the Iron Draught softens every blow for two turns; Bloodwine mends your whole side", _f178])
		var _f181 = func():
			J.fcall(town, [])
			J.fcall(setLvl_4, [20.0])
			J.fcall(pouch, [3.0, 30.0])
			L_GameBrew.brewIt("oil_fire")
			L_GameBrew.brewIt("inc_grave")
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Rat King", 2.0)
			L_GameBrew.brewIt("ch_lantern")
			var _t182 = L_GameBrew.prepSet("oil", "oil_fire")
			var _t183 = (L_GameBrew.prepSet("inc", "inc_grave") if (_t182 is Array or _t182 is Dictionary or (_t182 and _t182 == _t182)) else _t182)
			J.fcall(ok_4, [(L_GameBrew.prepSet("charm", "ch_lantern") if (_t183 is Array or _t183 is Dictionary or (_t183 and _t183 == _t183)) else _t183)])
			J.fcall(ok_4, [(not J.t(L_GameBrew.prepSet("oil", "inc_low"))), "kind must match"])
			J.fcall(ok_4, [(not J.t(L_GameBrew.prepSet("charm", "ch_quiet"))), "Quiet Grave is burned, not carried"])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startRun(0.0)
			var r_8 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			J.fcall(eq_4, [(r_8.get("oil") if r_8 is Dictionary else J.g(r_8, "oil")), "oil_fire"])
			J.fcall(eq_4, [(r_8.get("inc") if r_8 is Dictionary else J.g(r_8, "inc")), "inc_grave"])
			J.fcall(eq_4, [(r_8.get("charm") if r_8 is Dictionary else J.g(r_8, "charm")), "ch_lantern"])
			J.fcall(eq_4, [L_GameBrew.stashN("oil_fire"), 0.0])
			J.fcall(eq_4, [L_GamePlayer.T_("prepUsed"), 3.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			L_GameRuns.startRun(0.0)
			J.fcall(ok_4, [(not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "oil"))), "the stash ran out"])
			J.fcall(eq_4, [J.g((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "oil"), "oil_fire", "still armed for next time"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(ok_4, [L_GameBrew.prepSet("oil", "oil_fire")])
			J.fcall(ok_4, [(not J.t(J.g((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "oil"))), "pressing again disarms"])
			var g_8 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"prep": {"oil": "inc_low", "inc": "inc_grave", "charm": "nope"}, "stash": {"oil_fire": 99.0, "dr_iron": 2.0, "x": 1.0}}])])]))
			J.fcall(eq_4, [J.call_static("JSON", "stringify", [(g_8.get("prep") if g_8 is Dictionary else J.g(g_8, "prep"))]), J.call_static("JSON", "stringify", [{"inc": "inc_grave"}])])
			J.fcall(eq_4, [J.call_static("JSON", "stringify", [(g_8.get("stash") if g_8 is Dictionary else J.g(g_8, "stash"))]), J.call_static("JSON", "stringify", [{"oil_fire": L_GameBrew.BREW_STASH}])])
		J.fcall(test_4, ["Run prep: an armed oil, incense and charm go with each gate run while the stash lasts", _f181])
		var _f184 = func():
			J.fcall(fresh_4, [30.0])
			var t_4 = J.fcall(foe_4, [{"hp": 1000000.0, "atk": 1.0}])
			J.fcall(arena_4, [[t_4], 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			var r_9 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			var m_5 = J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "striker"}])
			if r_9 is Dictionary: r_9["oil"] = "oil_frost"
			else: J.sk(r_9, "oil", "oil_frost")
			J.fcall(eq_4, [L_GameData.minionType(m_5), "frost"])
			var w = J.lt(L_GameData.foeRes(t_4, "frost"), 0.0)
			L_GameRuns.HITTER = m_5
			J.fcall(eq_4, [L_GameBrew.oilK(t_4, "frost"), (J.add(1.0, L_GameBrew.OIL_WEAK) if (w is Array or w is Dictionary or (w and w == w)) else 1.0)])
			J.fcall(eq_4, [L_GameBrew.oilK(t_4, "fire"), 1.0])
			L_GameRuns.HITTER = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.fcall(eq_4, [L_GameBrew.oilK(t_4, "frost"), 1.0, "only the army"])
			L_GameRuns.HITTER = null
			if r_9 is Dictionary: r_9["oil"] = null
			else: J.sk(r_9, "oil", null)
			var c_7 = {"id": "c1", "name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 20.0, "boss": false, "elite": false}
			var c0 = L_GameRuns.raiseChance(c_7)
			if r_9 is Dictionary: r_9["inc"] = "inc_low"
			else: J.sk(r_9, "inc", "inc_low")
			J.fcall(eq_4, [L_GameRuns.raiseChance(c_7), J.m_min_v([L_GameRuns.RAISE_MAX, J.add(c0, L_GameBrew.INC_LOW)])])
			if r_9 is Dictionary: r_9["inc"] = "inc_grave"
			else: J.sk(r_9, "inc", "inc_grave")
			J.fcall(eq_4, [L_GameRuns.raiseChance(c_7), J.m_min_v([L_GameRuns.RAISE_MAX, J.add(c0, L_GameBrew.INC_GRAVE)])])
			if r_9 is Dictionary: r_9["inc"] = null
			else: J.sk(r_9, "inc", null)
			if r_9 is Dictionary: r_9["charm"] = "ch_draft"
			else: J.sk(r_9, "charm", "ch_draft")
			var P__3 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__3 is Dictionary: P__3["hp"] = 0.0
			else: J.sk(P__3, "hp", 0.0)
			J.fcall(ok_4, [(not J.t(L_GameGateRules.playerFalls())), "Second Draft"])
			J.fcall(eq_4, [(P__3.get("hp") if P__3 is Dictionary else J.g(P__3, "hp")), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameBrew.DRAFT_HP)))])
			if P__3 is Dictionary: P__3["hp"] = 0.0
			else: J.sk(P__3, "hp", 0.0)
			if r_9 is Dictionary: r_9["revives"] = 9.0
			else: J.sk(r_9, "revives", 9.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			if r_9 is Dictionary: r_9["charm"] = "ch_door"
			else: J.sk(r_9, "charm", "ch_door")
			var i_8 = 0.0
			var _first185 = true
			while true:
				if not _first185:
					i_8 = J.n(i_8) + 1.0
					pass
				_first185 = false
				if not (J.lt(i_8, 20.0)):
					break
				if r_9 is Dictionary: r_9["room"] = 0.0
				else: J.sk(r_9, "room", 0.0)
				var d_6 = L_GameGateRules.rollDoors(r_9)
				J.fcall(ok_4, [J.mc_includes(d_6, "elite"), "an elite door"])
				pass
			if r_9 is Dictionary: r_9["charm"] = "ch_lantern"
			else: J.sk(r_9, "charm", "ch_lantern")
			J.fcall(ok_4, [J.ge(L_GameGateRules.doorSight(1.0), 1.0), "the Lantern reads the doors"])
			if r_9 is Dictionary: r_9["charm"] = "ch_order"
			else: J.sk(r_9, "charm", "ch_order")
			J.fcall(mkMinion_4, [{"lvl": 20.0, "role": "vanguard"}])
			if r_9 is Dictionary: r_9["cmd"] = {}
			else: J.sk(r_9, "cmd", {})
			J.fcall(ok_4, [L_GameFaithStory.command("vanguard")])
			J.fcall(ok_4, [L_GameFaithStory.canCommand("vanguard"), "a second order"])
			J.fcall(ok_4, [L_GameFaithStory.command("vanguard")])
			J.fcall(ok_4, [(not J.t(L_GameFaithStory.canCommand("vanguard"))), "only once"])
		J.fcall(test_4, ["Oils, incense and charms do what they say", _f184])
		var _f186 = func():
			J.fcall(fresh_4, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			if L_GameData.S is Dictionary: L_GameData.S["stash"] = {"inc_abbot": 1.0}
			else: J.sk(L_GameData.S, "stash", {"inc_abbot": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["prep"] = {"inc": "inc_abbot"}
			else: J.sk(L_GameData.S, "prep", {"inc": "inc_abbot"})
			L_GameRuns.startRun(0.0)
			var r_10 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			if r_10 is Dictionary: r_10["room"] = (J.n((r_10.get("rooms") if r_10 is Dictionary else J.g(r_10, "rooms"))) - 1.0)
			else: J.sk(r_10, "room", (J.n((r_10.get("rooms") if r_10 is Dictionary else J.g(r_10, "rooms"))) - 1.0))
			var s0 = ((r_10.get("souls") if r_10 is Dictionary else J.g(r_10, "souls")) if J.t((r_10.get("souls") if r_10 is Dictionary else J.g(r_10, "souls"))) else 0.0)
			L_GameRuns.spawnRoom()
			J.fcall(eq_4, [(r_10.get("souls") if r_10 is Dictionary else J.g(r_10, "souls")), J.add(s0, 1.0)])
			L_GameRuns.spawnRoom()
			J.fcall(eq_4, [(r_10.get("souls") if r_10 is Dictionary else J.g(r_10, "souls")), J.add(s0, 1.0), "once"])
			J.fcall(fresh_4, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["stash"] = {"ch_quiet": 1.0}
			else: J.sk(L_GameData.S, "stash", {"ch_quiet": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["siege"] = {"next": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0), "pending": false, "dmg": null, "warned": 0.0}
			else: J.sk(L_GameData.S, "siege", {"next": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0), "pending": false, "dmg": null, "warned": 0.0})
			var open = J.fcall(L_GamePhasesTown.siegeOpen, [])
			J.fcall(ok_4, [J.eq(L_GameBrew.useCharm("ch_quiet"), open)])
			if (open is Array or open is Dictionary or (open and open == open)):
				J.fcall(eq_4, [J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next"), J.add(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0), L_GameBrew.QUIET_DAYS)])
				pass
			var o = {}
			if L_GameData.S is Dictionary: L_GameData.S["stash"] = {"bn_courage": 1.0}
			else: J.sk(L_GameData.S, "stash", {"bn_courage": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["prep"] = {"banner": "bn_courage"}
			else: J.sk(L_GameData.S, "prep", {"banner": "bn_courage"})
			L_GameBrew.bannerTake(o)
			J.fcall(eq_4, [(o.get("bn") if o is Dictionary else J.g(o, "bn")), "bn_courage"])
			J.fcall(eq_4, [L_GameBrew.stashN("bn_courage"), 0.0])
			J.fcall(eq_4, [L_GameBrew.bannerOdds(o, 0.5), J.add(0.5, L_GameBrew.BANNER_ODDS)])
			J.fcall(eq_4, [L_GameBrew.bannerGold({"bn": "bn_spoils"}), L_GameBrew.BANNER_GOLD])
			if L_GameData.S is Dictionary: L_GameData.S["stash"] = {"bn_host": 1.0}
			else: J.sk(L_GameData.S, "stash", {"bn_host": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["prep"] = {"banner": "bn_host"}
			else: J.sk(L_GameData.S, "prep", {"banner": "bn_host"})
			var c_8 = {"stage": 0.0, "boss": false}
			J.fcall(eq_4, [L_GameSkillsMarket.squadMax(c_8), J.add(J.add(1.0, L_GameSkillsMarket.RAID_SQUAD), 1.0), "the Host"])
		J.fcall(test_4, ["Abbot's Incense brings a Soul to the boss room; a Quiet Grave pushes the siege; banners ride with raids", _f186])
		var _f187 = func():
			J.fcall(town, [])
			J.fcall(pouch, [3.0, 30.0])
			L_GameBrew.brewIt("oil_fire")
			L_GameBrew.brewIt("dr_iron")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "brew"
			else: J.sk(L_UiIcons.ui, "tab", "brew")
			var h_7 = J.fcall(renderAll_4, ["brew"])
			var _t188 = J.mc_test(_RE15, h_7)
			var _t189 = (J.mc_includes(h_7, "Oil of Embers") if (_t188 is Array or _t188 is Dictionary or (_t188 and _t188 == _t188)) else _t188)
			J.fcall(ok_4, [(J.mc_includes(h_7, "Bone charms") if (_t189 is Array or _t189 is Dictionary or (_t189 and _t189 == _t189)) else _t189)])
			J.mcall(L_UiInput.ACTIONS, "brewx", ["inc_low"])
			J.fcall(eq_4, [L_GameBrew.stashN("inc_low"), 1.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			h_7 = J.fcall(renderAll_4, ["gates"])
			var _t190 = J.mc_test(_RE16, h_7)
			J.fcall(ok_4, [(J.mc_test(_RE17, h_7) if (_t190 is Array or _t190 is Dictionary or (_t190 and _t190 == _t190)) else _t190)])
			J.mcall(L_UiInput.ACTIONS, "prep", ["oil|oil_fire"])
			J.fcall(eq_4, [J.g((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "oil"), "oil_fire"])
			J.fcall(fresh_4, [30.0])
			J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 1000000.0}])], 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "iron", 1.0)
			h_7 = J.fcall(renderAll_4, ["battle"])
			J.fcall(ok_4, [J.mc_test(_RE18, h_7), "the draught button"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _f191 = func(id_2 = null):
				J.fcall(ok_4, [(not J.eq(L_UiView.trText(J.g(J.gi(L_GameBrew.BREWS, id_2), "name")), J.g(J.gi(L_GameBrew.BREWS, id_2), "name"))), id_2])
				J.fcall(ok_4, [(not J.eq(L_UiView.trText(J.g(J.gi(L_GameBrew.BREWS, id_2), "desc")), J.g(J.gi(L_GameBrew.BREWS, id_2), "desc"))), (J.s(id_2) + " desc")])
			J.mc_forEach(L_GameBrew.BREW_IDS, _f191)
			var _f192 = func(s_9 = null):
				return J.fcall(ok_4, [(not J.eq(L_UiView.trText(s_9), s_9)), s_9])
			J.mc_forEach(J.call_static("Object", "values", [L_GameBrew.BREW_KIND_NAME]), _f192)
			var _f193 = func(s_10 = null):
				return J.fcall(ok_4, [(not J.eq(L_UiView.trText(s_10), s_10)), s_10])
			J.mc_forEach(["Run prep", "Brewing", "Iron Draught", "Bloodwine"], _f193)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test_4, ["Brewing: the market, the Gates tab, the battle buttons and Turkish", _f187])
	J.fcall(_f148, [])
	var _f194 = func():
		var _d195 = J.g(J.builtin("window"), "LOTD_T")
		var test_5 = (_d195.get("test") if _d195 is Dictionary else J.g(_d195, "test"))
		var ok_5 = (_d195.get("ok") if _d195 is Dictionary else J.g(_d195, "ok"))
		var eq_5 = (_d195.get("eq") if _d195 is Dictionary else J.g(_d195, "eq"))
		var fix_4 = (_d195.get("fix") if _d195 is Dictionary else J.g(_d195, "fix"))
		var fresh_5 = (_d195.get("fresh") if _d195 is Dictionary else J.g(_d195, "fresh"))
		var setLvl_5 = (_d195.get("setLvl") if _d195 is Dictionary else J.g(_d195, "setLvl"))
		var foe_5 = (_d195.get("foe") if _d195 is Dictionary else J.g(_d195, "foe"))
		var arena_5 = (_d195.get("arena") if _d195 is Dictionary else J.g(_d195, "arena"))
		var mkMinion_5 = (_d195.get("mkMinion") if _d195 is Dictionary else J.g(_d195, "mkMinion"))
		var renderAll_5 = (_d195.get("renderAll") if _d195 is Dictionary else J.g(_d195, "renderAll"))
		var _f196 = func(d_7 = null):
			J.fcall(fresh_5, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["day"] = (d_7 if (d_7 is Array or d_7 is Dictionary or (d_7 and d_7 == d_7)) else 8.0)
			else: J.sk(L_GameData.S, "day", (d_7 if (d_7 is Array or d_7 is Dictionary or (d_7 and d_7 == d_7)) else 8.0))
			J.sk_acc(L_GameData.S, "gold", 100000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 100.0
			else: J.sk(L_GameData.S, "dust", 100.0)
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 1.0, "forge": 1.0, "ossuary": 1.0, "altar": 1.0}
			else: J.sk(L_GameData.S, "build", {"crypt": 1.0, "forge": 1.0, "ossuary": 1.0, "altar": 1.0})
			return L_GameData.S
		var town_1 = _f196
		var _f197 = func():
			var _f198 = func():
				J.fcall(town_1, [8.0])
				var a_9 = L_GameBrew.commissions()
				J.fcall(eq_5, [(float(a_9.size()) if a_9 is Array else J.length_(a_9)), L_GameBrew.COMM_N])
				var _f199 = func(c_9 = null):
					return J.fcall(ok_5, [J.mc_includes(["tro", "hf", "min"], (c_9.get("k") if c_9 is Dictionary else J.g(c_9, "k")))])
				J.mc_forEach(a_9, _f199)
				J.fcall(eq_5, [J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "week"), L_GameBrew.weekOf(8.0)])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 13.0
				else: J.sk(L_GameData.S, "day", 13.0)
				J.fcall(ok_5, [J.eq(L_GameBrew.commissions(), a_9), "the same week"])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 15.0
				else: J.sk(L_GameData.S, "day", 15.0)
				J.fcall(ok_5, [(not J.eq(L_GameBrew.commissions(), a_9)), "a new week"])
				J.fcall(eq_5, [J.g((L_GameData.S.get("comm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "comm")), "week"), L_GameBrew.weekOf(15.0)])
				var i_9 = 0.0
				var _first200 = true
				while true:
					if not _first200:
						i_9 = J.n(i_9) + 1.0
						pass
					_first200 = false
					if not (J.lt(i_9, 30.0)):
						break
					if L_GameData.S is Dictionary: L_GameData.S["comm"] = null
					else: J.sk(L_GameData.S, "comm", null)
					var _f201 = func(c_10 = null):
						if J.eq((c_10.get("k") if c_10 is Dictionary else J.g(c_10, "k")), "tro"):
							var _t202 = J.le((c_10.get("g") if c_10 is Dictionary else J.g(c_10, "g")), L_GamePhasesTown.topGate())
							var _t203 = (J.ge((c_10.get("n") if c_10 is Dictionary else J.g(c_10, "n")), 4.0) if (_t202 is Array or _t202 is Dictionary or (_t202 and _t202 == _t202)) else _t202)
							J.fcall(ok_5, [(J.le((c_10.get("n") if c_10 is Dictionary else J.g(c_10, "n")), 8.0) if (_t203 is Array or _t203 is Dictionary or (_t203 and _t203 == _t203)) else _t203)])
							var _f204 = func(m_6 = null):
								return J.eq((m_6[1] if m_6 is Array and m_6.size() > 1 else J.gi(m_6, 1.0)), (c_10.get("role") if c_10 is Dictionary else J.g(c_10, "role")))
							J.fcall(ok_5, [J.mc_some(J.g(J.gi(L_GameData.DUNGEONS, (c_10.get("g") if c_10 is Dictionary else J.g(c_10, "g"))), "mobs"), _f204), "the gate has that role"])
							pass
						if J.eq((c_10.get("k") if c_10 is Dictionary else J.g(c_10, "k")), "hf"):
							J.fcall(ok_5, [J.gt(L_GamePlayer.T_("heartforged"), 0.0)])
							pass
					J.mc_forEach(L_GameBrew.commissions(), _f201)
					pass
			var _f205 = func():
				J.fcall(town_1, [8.0])
				if L_GameData.S is Dictionary: L_GameData.S["comm"] = {"week": L_GameBrew.weekOf(8.0), "list": [{"k": "tro", "role": "striker", "g": 0.0, "n": 4.0}]}
				else: J.sk(L_GameData.S, "comm", {"week": L_GameBrew.weekOf(8.0), "list": [{"k": "tro", "role": "striker", "g": 0.0, "n": 4.0}]})
				var _f206 = func(k_19 = null):
					var _t207 = (not J.mc_startsWith(k_19, "b:"))
					var _t208 = (J.eq(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_19), "role"), "striker") if (_t207 is Array or _t207 is Dictionary or (_t207 and _t207 == _t207)) else _t207)
					return (J.eq(L_GameSkillsMarket.trophyGate(k_19), 0.0) if (_t208 is Array or _t208 is Dictionary or (_t208 and _t208 == _t208)) else _t208)
				var ks = J.mc_filter(J.call_static("Object", "keys", [L_GameSkillsMarket.TROPHY]), _f206)
				J.fcall(ok_5, [((float(ks.size()) if ks is Array else J.length_(ks)) > 0.0)])
				if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
				else: J.sk(L_GameData.S, "trophies", {})
				J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (ks[0] if ks is Array and ks.size() > 0 else J.gi(ks, 0.0)), 3.0)
				J.fcall(ok_5, [(not J.t(L_GameBrew.commCan(0.0))), "three is not four"])
				J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (ks[0] if ks is Array and ks.size() > 0 else J.gi(ks, 0.0)), 5.0)
				var g_9 = J.g(L_GameData.S, "gold")
				var d_8 = (L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))
				var p_3 = L_GameBrew.commFill(0.0)
				J.fcall(ok_5, [p_3])
				J.fcall(eq_5, [(J.n(J.g(L_GameData.S, "gold")) - J.n(g_9)), (p_3.get("g") if p_3 is Dictionary else J.g(p_3, "g"))])
				J.fcall(eq_5, [(J.n((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) - J.n(d_8)), (p_3.get("d") if p_3 is Dictionary else J.g(p_3, "d"))])
				J.fcall(eq_5, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (ks[0] if ks is Array and ks.size() > 0 else J.gi(ks, 0.0))), 1.0])
				J.fcall(ok_5, [J.gt((p_3.get("g") if p_3 is Dictionary else J.g(p_3, "g")), ((4.0 * J.n(J.g(J.gi(L_GameSkillsMarket.TROPHY, (ks[0] if ks is Array and ks.size() > 0 else J.gi(ks, 0.0))), "value"))) * 2.0)), "pays well over the price"])
				J.fcall(ok_5, [(not J.t(L_GameBrew.commFill(0.0))), "once"])
				J.fcall(eq_5, [L_GamePlayer.T_("commissions"), 1.0])
			var _f209 = func():
				J.fcall(town_1, [8.0])
				var _f210 = func(d_9 = null):
					return (J.eq((d_9.get("slot") if d_9 is Dictionary else J.g(d_9, "slot")), "armor") if J.t((not J.t((d_9.get("uq") if d_9 is Dictionary else J.g(d_9, "uq"))))) else (not J.t((d_9.get("uq") if d_9 is Dictionary else J.g(d_9, "uq")))))
				var it_9 = L_GameRuns.addItem(J.g(J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f210), "id"))
				if it_9 is Dictionary: it_9["hf"] = "The Rat King"
				else: J.sk(it_9, "hf", "The Rat King")
				if L_GameData.S is Dictionary: L_GameData.S["comm"] = {"week": L_GameBrew.weekOf(8.0), "list": [{"k": "hf", "slot": "armor"}, {"k": "min", "role": "striker", "st": 1.0}]}
				else: J.sk(L_GameData.S, "comm", {"week": L_GameBrew.weekOf(8.0), "list": [{"k": "hf", "slot": "armor"}, {"k": "min", "role": "striker", "st": 1.0}]})
				J.fcall(ok_5, [L_GameBrew.commFill(0.0)])
				J.fcall(ok_5, [(not J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), it_9)), "the piece goes"])
				var m_7 = J.fcall(mkMinion_5, [{"lvl": 20.0, "role": "striker"}])
				if m_7 is Dictionary: m_7["stage"] = 0.0
				else: J.sk(m_7, "stage", 0.0)
				J.fcall(ok_5, [(not J.t(L_GameBrew.commCan(1.0))), "not grown"])
				if m_7 is Dictionary: m_7["stage"] = 1.0
				else: J.sk(m_7, "stage", 1.0)
				var n_5 = J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
				J.fcall(ok_5, [L_GameBrew.commFill(1.0)])
				J.fcall(eq_5, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), (J.n(n_5) - 1.0)])
				var g_10 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.call_static("Object", "assign", [{}, L_GameData.S, {"comm": {"week": 1.0, "list": [{"k": "tro", "role": "x", "g": 0.0, "n": 4.0}, {"k": "hf", "slot": "armor"}, {"k": "nope"}]}}])])]))
				J.fcall(eq_5, [J.length_(J.g((g_10.get("comm") if g_10 is Dictionary else J.g(g_10, "comm")), "list")), 1.0])
			return J.fcall(J.get_global("steps"), [["three a week, new each week, valid orders only", _f198], ["a trophy order takes the parts and pays more than selling them; a filled one cannot be filled twice", _f205], ["a heartforged piece or a grown minion can be handed over", _f209]])
		J.fcall(test_5, ["Commissions: three a week, new each week, valid orders only (and 2 more)", _f197])
		var _f211 = func():
			J.fcall(town_1, [6.0])
			J.fcall(ok_5, [(not J.t(L_GameBrew.bmOpen()))])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 7.0
			else: J.sk(L_GameData.S, "day", 7.0)
			J.fcall(ok_5, [L_GameBrew.bmOpen()])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 13.0
			else: J.sk(L_GameData.S, "day", 13.0)
			J.fcall(ok_5, [(not J.t(L_GameBrew.bmOpen()))])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 14.0
			else: J.sk(L_GameData.S, "day", 14.0)
			J.fcall(ok_5, [L_GameBrew.bmOpen()])
			var _f212 = func(k_20 = null):
				var _t213 = (not J.mc_startsWith(k_20, "b:"))
				var _t214 = ((not J.mc_startsWith(k_20, "t:")) if (_t213 is Array or _t213 is Dictionary or (_t213 and _t213 == _t213)) else _t213)
				return (J.ge(L_GameSkillsMarket.trophyGate(k_20), 2.0) if (_t214 is Array or _t214 is Dictionary or (_t214 and _t214 == _t214)) else _t214)
			var c_11 = J.mc_filter(J.call_static("Object", "keys", [L_GameSkillsMarket.TROPHY]), _f212)
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
			else: J.sk(L_GameData.S, "trophies", {})
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (c_11[0] if c_11 is Array and c_11.size() > 0 else J.gi(c_11, 0.0)), J.add(L_GameBrew.BM_DUST_TRO, 2.0))
			var d_10 = (L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))
			J.fcall(ok_5, [L_GameBrew.bmTrade("dust")])
			J.fcall(eq_5, [(J.n((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) - J.n(d_10)), L_GameBrew.BM_DUST])
			J.fcall(eq_5, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (c_11[0] if c_11 is Array and c_11.size() > 0 else J.gi(c_11, 0.0))), 2.0])
			J.fcall(ok_5, [(not J.t(L_GameBrew.bmTrade("dust"))), "once a week"])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Rat King", 3.0)
			var key = ("b:" + J.s(J.gi(J.g((L_GameData.DUNGEONS[2] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 2 else J.gi(L_GameData.DUNGEONS, 2.0)), "boss"), 0.0)))
			J.fcall(ok_5, [L_GameBrew.bmTrade("heart")])
			J.fcall(ok_5, [(not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Rat King")))])
			J.fcall(eq_5, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key), 1.0])
			J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 30.0)
			var _f215 = func(k_21 = null):
				return J.mc_startsWith(k_21, "t:")
			var tk_1 = J.mc_filter(J.call_static("Object", "keys", [L_GameSkillsMarket.TROPHY]), _f215)
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (tk_1[0] if tk_1 is Array and tk_1.size() > 0 else J.gi(tk_1, 0.0)), L_GameBrew.BM_TW)
			J.fcall(ok_5, [L_GameBrew.bmTrade("warden")])
			J.fcall(eq_5, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), ("b:" + J.s((L_GameData.TW_BOSS[2] if L_GameData.TW_BOSS is Array and L_GameData.TW_BOSS.size() > 2 else J.gi(L_GameData.TW_BOSS, 2.0))))), 1.0])
			J.fcall(ok_5, [(not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (tk_1[0] if tk_1 is Array and tk_1.size() > 0 else J.gi(tk_1, 0.0)))))])
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), ("b:" + J.s(J.g((L_GameData.SECRET[0] if L_GameData.SECRET is Array and L_GameData.SECRET.size() > 0 else J.gi(L_GameData.SECRET, 0.0)), "name"))), 1.0)
			var n_6 = J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))
			J.fcall(ok_5, [L_GameBrew.bmTrade("piece", "relic")])
			J.fcall(eq_5, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), J.add(n_6, 1.0)])
			J.fcall(eq_5, [J.g(J.gi(L_GameData.ITEM, J.g(J.gi((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), n_6), "id")), "slot"), "relic"])
			var g_11 = J.g(L_GameData.S, "gold")
			J.fcall(ok_5, [L_GameBrew.bmTrade("soul")])
			J.fcall(eq_5, [(J.n(g_11) - J.n(J.g(L_GameData.S, "gold"))), L_GameBrew.BM_SOUL_GOLD])
			J.fcall(ok_5, [J.g((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "soul")])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			J.fcall(setLvl_5, [30.0])
			L_GameRuns.startRun(0.0)
			J.fcall(eq_5, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), 1.0])
			J.fcall(ok_5, [(not J.t(J.g((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "soul"))), "spent"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 21.0
			else: J.sk(L_GameData.S, "day", 21.0)
			J.fcall(ok_5, [(not J.t(L_GameBrew.bmUsed("dust"))), "a new week"])
		J.fcall(test_5, ["Black market: open every seventh day; each trade is exact and once a week", _f211])
		var _f216 = func():
			J.fcall(town_1, [7.0])
			if L_GameData.S is Dictionary: L_GameData.S["comm"] = null
			else: J.sk(L_GameData.S, "comm", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var h_8 = J.fcall(renderAll_5, ["board"])
			J.fcall(ok_5, [J.mc_test(_RE19, h_8), "commissions on the Board"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "bm"
			else: J.sk(L_UiIcons.ui, "tab", "bm")
			h_8 = J.fcall(renderAll_5, ["bm"])
			J.fcall(ok_5, [J.mc_test(_RE20, h_8)])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 8.0
			else: J.sk(L_GameData.S, "day", 8.0)
			h_8 = J.fcall(renderAll_5, ["shut"])
			var _t217 = J.mc_test(_RE21, h_8)
			J.fcall(ok_5, [(J.mc_test(_RE22, h_8) if (_t217 is Array or _t217 is Dictionary or (_t217 and _t217 == _t217)) else _t217)])
			var c_12 = L_UiCodex.codexSection("trade")
			var _t218 = J.mc_includes(c_12, "Black market")
			J.fcall(ok_5, [(J.mc_includes(c_12, "Commissions") if (_t218 is Array or _t218 is Dictionary or (_t218 and _t218 == _t218)) else _t218)])
			var s_11 = L_UiCodex.codexSection("supplies")
			var _t219 = J.mc_includes(s_11, "Iron Draught")
			J.fcall(ok_5, [(J.mc_includes(s_11, "Second Draft") if (_t219 is Array or _t219 is Dictionary or (_t219 and _t219 == _t219)) else _t219)])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _f220 = func(T_ = null):
				return J.fcall(ok_5, [(not J.eq(L_UiView.trText((T_.get("name") if T_ is Dictionary else J.g(T_, "name"))), (T_.get("name") if T_ is Dictionary else J.g(T_, "name")))), (T_.get("name") if T_ is Dictionary else J.g(T_, "name"))])
			J.mc_forEach(J.call_static("Object", "values", [L_GameBrew.BM_TRADES]), _f220)
			var _f221 = func(x_6 = null):
				return J.fcall(ok_5, [(not J.eq(L_UiView.trText(L_GameBrew.commTxt(x_6)), L_GameBrew.commTxt(x_6))), L_GameBrew.commTxt(x_6)])
			J.mc_forEach(L_GameBrew.commissions(), _f221)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test_5, ["Trade: the board, the stall, the Codex and Turkish", _f216])
	J.fcall(_f194, [])
	var _f222 = func():
		var _d223 = J.g(J.builtin("window"), "LOTD_T")
		var test_6 = (_d223.get("test") if _d223 is Dictionary else J.g(_d223, "test"))
		var ok_6 = (_d223.get("ok") if _d223 is Dictionary else J.g(_d223, "ok"))
		var eq_6 = (_d223.get("eq") if _d223 is Dictionary else J.g(_d223, "eq"))
		var fresh_6 = (_d223.get("fresh") if _d223 is Dictionary else J.g(_d223, "fresh"))
		var mkMinion_6 = (_d223.get("mkMinion") if _d223 is Dictionary else J.g(_d223, "mkMinion"))
		var renderAll_6 = (_d223.get("renderAll") if _d223 is Dictionary else J.g(_d223, "renderAll"))
		var invariants_3 = (_d223.get("invariants") if _d223 is Dictionary else J.g(_d223, "invariants"))
		var cdx_3 = (_d223.get("cdx") if _d223 is Dictionary else J.g(_d223, "cdx"))
		var _f224 = func(s_12 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs225 = J.exc_save()
			var _rv226 = L_UiView.trText(s_12)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv226
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs225)
		var tr = _f224
		var _f227 = func(lv = null, b_14 = null):
			J.fcall(fresh_6, [(lv if (lv is Array or lv is Dictionary or (lv and lv == lv)) else 40.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 10000.0
			else: J.sk(L_GameData.S, "dust", 10000.0)
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{"crypt": 2.0, "forge": 1.0, "library": 2.0, "yard": 2.0, "embalm": 3.0, "workshop": 1.0, "garden": 1.0}, (b_14 if (b_14 is Array or b_14 is Dictionary or (b_14 and b_14 == b_14)) else {})])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{"crypt": 2.0, "forge": 1.0, "library": 2.0, "yard": 2.0, "embalm": 3.0, "workshop": 1.0, "garden": 1.0}, (b_14 if (b_14 is Array or b_14 is Dictionary or (b_14 and b_14 == b_14)) else {})]))
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 42.0
			else: J.sk(L_GameData.S, "day", 42.0)
			return L_GameData.S
		var town_2 = _f227
		var _f228 = func():
			var _f229 = func(d_11 = null):
				var _t230 = ((not J.t((d_11.get("tower") if d_11 is Dictionary else J.g(d_11, "tower")))) if J.t((not J.t((d_11.get("uq") if d_11 is Dictionary else J.g(d_11, "uq"))))) else (not J.t((d_11.get("uq") if d_11 is Dictionary else J.g(d_11, "uq")))))
				return (J.eq((d_11.get("slot") if d_11 is Dictionary else J.g(d_11, "slot")), "weapon") if J.t((J.eq((d_11.get("set") if d_11 is Dictionary else J.g(d_11, "set")), 3.0) if (_t230 is Array or _t230 is Dictionary or (_t230 and _t230 == _t230)) else _t230)) else (J.eq((d_11.get("set") if d_11 is Dictionary else J.g(d_11, "set")), 3.0) if (_t230 is Array or _t230 is Dictionary or (_t230 and _t230 == _t230)) else _t230))
			var it_10 = L_GameRuns.addItem(J.g(J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f229), "id"), [["atk", 1.0]])
			return it_10
		var tem = _f228
		var _f231 = func():
			J.fcall(town_2, [])
			var _f232 = func(C = null):
				return (C.get("k") if C is Dictionary else J.g(C, "k"))
			var keys = J.mc_map(L_GamePurse.PURSE, _f232)
			for k_22 in J.iter(["gold", "dust", "shards", "tok", "ess", "spirits", "rp", "parts", "ore", "salt", "abyss", "seal"]):
				J.fcall(ok_6, [J.mc_includes(keys, k_22), ("listed: " + J.s(k_22))])
				pass
			for C_1 in J.iter(L_GamePurse.PURSE):
				J.fcall(ok_6, [J.eq(J.typeof_(J.mcall(C_1, "held", [])), "number"), ("held: " + J.s((C_1.get("k") if C_1 is Dictionary else J.g(C_1, "k"))))])
				J.fcall(ok_6, [((J.length_((C_1.get("sink") if C_1 is Dictionary else J.g(C_1, "sink"))) >= 1.0) if J.t((J.length_((C_1.get("src") if C_1 is Dictionary else J.g(C_1, "src"))) >= 1.0)) else (J.length_((C_1.get("src") if C_1 is Dictionary else J.g(C_1, "src"))) >= 1.0)), (C_1.get("k") if C_1 is Dictionary else J.g(C_1, "k"))])
				for _it233 in J.iter(J.mc_concat((C_1.get("src") if C_1 is Dictionary else J.g(C_1, "src")), (C_1.get("sink") if C_1 is Dictionary else J.g(C_1, "sink")))):
					var t_5 = (_it233[0] if _it233 is Array and _it233.size() > 0 else J.gi(_it233, 0.0))
					var cx = (_it233[1] if _it233 is Array and _it233.size() > 1 else J.gi(_it233, 1.0))
					var fn = (_it233[2] if _it233 is Array and _it233.size() > 2 else J.gi(_it233, 2.0))
					J.fcall(ok_6, [(J.eq(J.typeof_(J.gi(J.builtin("window"), fn)), "function") if J.t(J.eq(J.typeof_(J.gi(J.builtin("window"), fn)), "function")) else J.eq(J.typeof_(J.fcall(J.get_global("eval"), [fn])), "function")), (((J.s((C_1.get("k") if C_1 is Dictionary else J.g(C_1, "k"))) + ": ") + J.s(fn)) + " exists")])
					J.fcall(ok_6, [((float(t_5.size()) if t_5 is Array else J.length_(t_5)) > 3.0)])
					pass
				pass
			for k_23 in J.iter(["shards", "tok", "ess", "spirits", "parts", "ore", "salt"]):
				var _f234 = func(x_7 = null):
					return J.eq((x_7.get("k") if x_7 is Dictionary else J.g(x_7, "k")), k_23)
				var C_2 = J.mc_find(L_GamePurse.PURSE, _f234)
				J.fcall(ok_6, [((J.length_((C_2.get("sink") if C_2 is Dictionary else J.g(C_2, "sink"))) >= 3.0) if J.t((J.length_((C_2.get("src") if C_2 is Dictionary else J.g(C_2, "src"))) >= 3.0)) else (J.length_((C_2.get("src") if C_2 is Dictionary else J.g(C_2, "src"))) >= 3.0)), (J.s(k_23) + ": three sources and three sinks")])
				pass
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "purse"
			else: J.sk(L_UiIcons.ui, "tab", "purse")
			var h_9 = J.fcall(renderAll_6, ["purse"])
			J.fcall(ok_6, [J.mc_test(_RE23, h_9)])
			J.fcall(ok_6, [J.mc_test(_RE24, h_9), "a currency never earned shows its first source"])
			if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": 5.0, "shards": 7.0}
			else: J.sk(L_GameData.S, "rift", {"best": 5.0, "shards": 7.0})
			J.fcall(ok_6, [J.mc_test(_RE25, J.fcall(renderAll_6, ["purse2"]))])
		J.fcall(test_6, ["Purse: the table lists every currency the save counts, and each source and sink names a function that exists", _f231])
		var _f235 = func():
			J.fcall(town_2, [])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = ((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})
			else: J.sk(L_GameData.S, "trophies", ((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {}))
			var L__3 = {"day": 42.0}
			L_GamePurse.psRepelled(L__3, "robbers", {"fallen": []})
			J.fcall(eq_6, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok"), 1.0])
			J.fcall(ok_6, [J.mc_test(_RE26, (L__3.get("ps") if L__3 is Dictionary else J.g(L__3, "ps")))])
			L__3 = {"day": 43.0}
			if L_GameData.S is Dictionary: L_GameData.S["rp"] = 0.0
			else: J.sk(L_GameData.S, "rp", 0.0)
			L_GamePurse.psRepelled(L__3, "delvers", {"fallen": [{"lock": 1.0}]})
			J.fcall(eq_6, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok"), 4.0])
			J.fcall(eq_6, [L_GameRift.riftShards(), 2.0])
			J.fcall(eq_6, [(L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 5.0])
			J.fcall(eq_6, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"), 1.0])
			J.fcall(ok_6, [J.mc_test(_RE27, (L__3.get("ps") if L__3 is Dictionary else J.g(L__3, "ps")))])
			J.fcall(ok_6, [J.mc_includes(L_GameCrypt.crLine(J.call_static("Object", "assign", [L__3, {"band": "delvers", "won": true}])), "The purse:")])
			if L_GameData.S is Dictionary: L_GameData.S["rp"] = 0.0
			else: J.sk(L_GameData.S, "rp", 0.0)
			L_GamePurse.psNemesis({"g": 2.0})
			J.fcall(eq_6, [(L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 3.0])
			J.fcall(eq_6, [L_GameRift.riftShards(), 2.0, "no shards under the Throne"])
			L_GamePurse.psNemesis({"g": 5.0})
			J.fcall(eq_6, [L_GameRift.riftShards(), 5.0])
			var tok = J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok")
			J.fcall(ok_6, [J.eq(L_GamePurse.psVillageChamp(), 2.0)])
			J.fcall(eq_6, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok"), J.add(tok, 2.0)])
			if L_GameData.S is Dictionary: L_GameData.S["rp"] = 0.0
			else: J.sk(L_GameData.S, "rp", 0.0)
			J.fcall(ok_6, [J.mc_test(_RE28, L_GamePurse.psTour())])
			J.fcall(eq_6, [(L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 5.0])
			J.fcall(eq_6, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "hfl"), 1.0])
			var M = L_GameMap.mapSt()
			if M is Dictionary: M["ore"] = 0.0
			else: J.sk(M, "ore", 0.0)
			J.fcall(eq_6, [L_GamePurse.psOrchard({"t": {"k": "raid", "di": 4.0}, "won": 2.0}), 2.0])
			J.fcall(eq_6, [L_GamePurse.psOrchard({"t": {"k": "raid", "di": 3.0}, "won": 2.0}), 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["spells"] = ["Grave Robber|0", "Grave Robber|0"]
			else: J.sk(L_GameData.S, "spells", ["Grave Robber|0", "Grave Robber|0"])
			if L_GameData.S is Dictionary: L_GameData.S["essence"] = 0.0
			else: J.sk(L_GameData.S, "essence", 0.0)
			var r_11 = {"souls": 0.0, "lantern": []}
			L_GameSpirit.spiritBank(r_11, "clear")
			J.fcall(eq_6, [(L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")), 1.0, "two spells kept: an essence"])
			if r_11 is Dictionary: r_11["spX"] = 1.0
			else: J.sk(r_11, "spX", 1.0)
			L_GameSpirit.spiritBank(r_11, "clear")
			J.fcall(eq_6, [(L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")), 1.0, "a spell spent: none"])
			J.fcall(eq_6, [L_GamePurse.psFellSouls({"souls": 6.0}), 0.0, "only the Choir"])
			L_GamePurse.PURSE_ON = false
			L__3 = {"day": 44.0}
			L_GamePurse.psRepelled(L__3, "delvers", {"fallen": []})
			J.fcall(ok_6, [(not J.t((L__3.get("ps") if L__3 is Dictionary else J.g(L__3, "ps")))), "off: nothing"])
			L_GamePurse.PURSE_ON = true
		J.fcall(test_6, ["Purse: crypt raids, nemeses, the Pit, the Orchard, spells and the Choir pay the new sources, each in its condition", _f235])
		var _f236 = func():
			J.fcall(town_2, [])
			var it_11 = J.fcall(tem, [])
			if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": 5.0, "shards": 20.0}
			else: J.sk(L_GameData.S, "rift", {"best": 5.0, "shards": 20.0})
			var n_7 = L_GamePurse.psShardTemper(it_11)
			var g_12 = J.g(L_GameData.S, "gold")
			J.fcall(ok_6, [L_GamePhasesTown.temper((it_11.get("u") if it_11 is Dictionary else J.g(it_11, "u")), 0.0, "s")])
			J.fcall(eq_6, [J.g(L_GameData.S, "gold"), g_12, "no gold"])
			J.fcall(eq_6, [L_GameRift.riftShards(), (20.0 - J.n(n_7))])
			J.fcall(ok_6, [(not J.t(L_GamePhasesTown.temper((it_11.get("u") if it_11 is Dictionary else J.g(it_11, "u")), 0.0, "s"))), "one a day"])
			var _o237 = L_GameData.S
			var _t238 = J.n((_o237.get("day") if _o237 is Dictionary else J.g(_o237, "day")))
			if _o237 is Dictionary: _o237["day"] = _t238 + 1.0
			else: J.sk(_o237, "day", _t238 + 1.0)
			var _o239 = L_GameMap.mapSt()
			var _t240 = 3.0
			if _o239 is Dictionary: _o239["ore"] = _t240
			else: J.sk(_o239, "ore", _t240)
			var c_13 = L_GamePhasesTown.temperCost(it_11)
			var g2_1 = J.g(L_GameData.S, "gold")
			J.fcall(ok_6, [L_GamePhasesTown.temper((it_11.get("u") if it_11 is Dictionary else J.g(it_11, "u")), 0.0, "o")])
			J.fcall(eq_6, [(J.n(g2_1) - J.n(J.g(L_GameData.S, "gold"))), J.m_round((J.n(c_13) * (1.0 - (2.0 * J.n(L_GamePurse.PS_ORE_K)))))])
			J.fcall(eq_6, [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["rp"] = 0.0
			else: J.sk(L_GameData.S, "rp", 0.0)
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards", 50.0)
			J.fcall(eq_6, [L_GamePurse.psLens(15.0), 30.0])
			J.fcall(eq_6, [L_GamePurse.psLensLeft(), 5.0])
			J.fcall(ok_6, [(not J.eq(L_GamePurse.psLensWhy(6.0), ""))])
			J.fcall(eq_6, [L_GamePurse.psLens(5.0), 10.0])
			J.fcall(eq_6, [L_GamePurse.psLensLeft(), 0.0])
			var _o241 = L_GameData.S
			var _t242 = J.add((_o241.get("day") if _o241 is Dictionary else J.g(_o241, "day")), 7.0)
			if _o241 is Dictionary: _o241["day"] = _t242
			else: J.sk(_o241, "day", _t242)
			J.fcall(eq_6, [L_GamePurse.psLensLeft(), L_GamePurse.PS_LENS_WK, "a new week"])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = [J.fcall(mkMinion_6, [{"lvl": 30.0}])]
			else: J.sk(L_GameData.S, "army", [J.fcall(mkMinion_6, [{"lvl": 30.0}])])
			var m_8 = J.fcall(mkMinion_6, [{"lvl": 10.0}])
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = [m_8]
			else: J.sk(L_GameData.S, "reserve", [m_8])
			var _o243 = L_GamePit.pitSt()
			var _t244 = 10.0
			if _o243 is Dictionary: _o243["tok"] = _t244
			else: J.sk(_o243, "tok", _t244)
			var xp0 = J.add((J.n((m_8.get("lvl") if m_8 is Dictionary else J.g(m_8, "lvl"))) * 1000000.0), (m_8.get("xp") if m_8 is Dictionary else J.g(m_8, "xp")))
			J.fcall(ok_6, [J.ge(L_GamePurse.psDrill((m_8.get("uid") if m_8 is Dictionary else J.g(m_8, "uid"))), 0.0)])
			J.fcall(ok_6, [J.gt(J.add((J.n((m_8.get("lvl") if m_8 is Dictionary else J.g(m_8, "lvl"))) * 1000000.0), (m_8.get("xp") if m_8 is Dictionary else J.g(m_8, "xp"))), xp0), "it trained"])
			J.fcall(eq_6, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok"), 2.0])
			J.fcall(eq_6, [L_GamePurse.psDrillWhy((m_8.get("uid") if m_8 is Dictionary else J.g(m_8, "uid"))), (("It takes " + J.s(L_GamePurse.PS_DRILL)) + " Pit tokens.")])
			L_GameCrypt.crSt()
			var _o245 = L_GamePit.pitSt()
			var _t246 = 20.0
			if _o245 is Dictionary: _o245["tok"] = _t246
			else: J.sk(_o245, "tok", _t246)
			var g3 = J.g(L_GameData.S, "gold")
			J.fcall(ok_6, [L_GamePurse.psTrap(0.0, "mirror")])
			J.fcall(eq_6, [(J.n(g3) - J.n(J.g(L_GameData.S, "gold"))), 1000.0, "half the gold"])
			J.fcall(eq_6, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok"), 10.0])
			J.fcall(ok_6, [J.mc_includes(J.g(J.gi(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "rooms"), 0.0), "tr"), "mirror")])
			if L_GameData.S is Dictionary: L_GameData.S["essence"] = 10.0
			else: J.sk(L_GameData.S, "essence", 10.0)
			if L_GameData.S is Dictionary: L_GameData.S["run"] = {"rooms": 3.0, "room": 2.0, "souls": 0.0, "di": 2.0, "log": [], "events": []}
			else: J.sk(L_GameData.S, "run", {"rooms": 3.0, "room": 2.0, "souls": 0.0, "di": 2.0, "log": [], "events": []})
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			J.fcall(ok_6, [L_GamePurse.psDoor()])
			J.fcall(eq_6, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), 1.0])
			J.fcall(eq_6, [(L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")), 5.0])
			J.fcall(eq_6, [L_GamePurse.psDoorWhy(), "Once a run."])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 1.0)
			J.del((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "psDoor")
			J.fcall(ok_6, [J.mc_test(_RE29, L_GamePurse.psDoorWhy())])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["garden"] = [{"c": {"name": "Ghoul", "base": "Ghoul", "lvl": 5.0}, "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "f": {}}]
			else: J.sk(L_GameData.S, "garden", [{"c": {"name": "Ghoul", "base": "Ghoul", "lvl": 5.0}, "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "f": {}}])
			if L_GameData.S is Dictionary: L_GameData.S["essence"] = 5.0
			else: J.sk(L_GameData.S, "essence", 5.0)
			J.fcall(ok_6, [L_GameGarden.fertilize(0.0, "ess")])
			J.fcall(eq_6, [J.g(J.gi((L_GameData.S.get("garden") if L_GameData.S is Dictionary else J.g(L_GameData.S, "garden")), 0.0), "d"), (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0)])
			J.fcall(eq_6, [(L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")), 2.0])
			J.fcall(ok_6, [(not J.t(L_GameGarden.fertCan(J.gi((L_GameData.S.get("garden") if L_GameData.S is Dictionary else J.g(L_GameData.S, "garden")), 0.0), "ess"))), "once a plot"])
			var _o247 = L_GameVillages.vilAll()
			var _t248 = 2.0
			if _o247 is Dictionary: _o247["salt"] = _t248
			else: J.sk(_o247, "salt", _t248)
			J.fcall(ok_6, [L_GameGarden.fertilize(0.0, "gsalt")])
			J.fcall(eq_6, [J.g(J.g(J.gi((L_GameData.S.get("garden") if L_GameData.S is Dictionary else J.g(L_GameData.S, "garden")), 0.0), "f"), "salt"), 1.0])
			J.fcall(eq_6, [J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt"), 1.0])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", 10.0)
			if L_GameData.S is Dictionary: L_GameData.S["spirits"] = {"Ghoul|0": 5.0}
			else: J.sk(L_GameData.S, "spirits", {"Ghoul|0": 5.0})
			var i_10 = 0.0
			var _first249 = true
			while true:
				if not _first249:
					i_10 = J.n(i_10) + 1.0
					pass
				_first249 = false
				if not (J.lt(i_10, L_GamePurse.PS_REST)):
					break
				J.fcall(ok_6, [L_GamePurse.psRest("Ghoul|0")])
				pass
			J.fcall(ok_6, [J.lt(L_GamePhyl.corr(), 10.0)])
			J.fcall(ok_6, [(not J.eq(L_GamePurse.psRestWhy("Ghoul|0"), "")), "three a day"])
			var _o250 = L_GameData.S
			var _t251 = J.n((_o250.get("day") if _o250 is Dictionary else J.g(_o250, "day")))
			if _o250 is Dictionary: _o250["day"] = _t251 + 1.0
			else: J.sk(_o250, "day", _t251 + 1.0)
			J.fcall(ok_6, [L_GamePurse.psRest("Ghoul|0")])
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "Bob", "name": "Ghoul", "kind": "Ghoul", "rk": 0.0, "st": 1.0, "day": 3.0, "lvl": 5.0, "tr": []}]
			else: J.sk(L_GameData.S, "memorial", [{"nick": "Bob", "name": "Ghoul", "kind": "Ghoul", "rk": 0.0, "st": 1.0, "day": 3.0, "lvl": 5.0, "tr": []}])
			var e_2 = J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0)
			var hc = L_GamePurse.psRubCost(e_2)
			var g4 = J.g(L_GameData.S, "gold")
			J.fcall(eq_6, [hc, J.m_round((J.n(L_GamePhasesTown.headCost(e_2)) * 0.75))])
			J.fcall(ok_6, [L_GamePurse.psRub(0.0)])
			J.fcall(eq_6, [(J.n(g4) - J.n(J.g(L_GameData.S, "gold"))), hc])
			J.fcall(eq_6, [(e_2.get("hs") if e_2 is Dictionary else J.g(e_2, "hs")), 1.0])
			J.fcall(ok_6, [(not J.t(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), "Ghoul|0"))), "the last spirit of its kind spent"])
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 100.0
			else: J.sk(L_GameData.S, "dust", 100.0)
			var _o252 = L_GameVillages.vilAll()
			var _t253 = 0.0
			if _o252 is Dictionary: _o252["salt"] = _t253
			else: J.sk(_o252, "salt", _t253)
			J.fcall(ok_6, [L_GamePurse.psSaltMake()])
			J.fcall(eq_6, [J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt"), 1.0])
			J.fcall(eq_6, [(L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), (100.0 - J.n(L_GamePurse.PS_SALT_DUST))])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "embalm", 2.0)
			J.fcall(ok_6, [(not J.eq(L_GamePurse.psSaltWhy(), ""))])
		J.fcall(test_6, ["Purse: Shard and ore temper, the lens, the Drill, trap tokens, the door, the garden, rest and rubbing each spend and do what they say, within their caps", _f236])
		var _f254 = func():
			J.fcall(town_2, [])
			var _f255 = func(n_8 = null):
				return L_GameArmy.charmKnown(n_8)
			var _f256 = func(n_9 = null):
				return L_GameArmy.charmKey(n_9)
			var _t257 = J.mc_find(L_GameArmy.charmKinds(), _f255)
			var name = (_t257 if (_t257 is Array or _t257 is Dictionary or (_t257 and _t257 == _t257)) else J.mc_find(J.call_static("Object", "keys", [L_GameKits.KIT_OF]), _f256))
			if not J.t(L_GameArmy.charmKnown(name)):
				if L_GameData.S is Dictionary: L_GameData.S["kills"] = ((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else {})
				else: J.sk(L_GameData.S, "kills", ((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else {}))
				J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), name, 999.0)
				pass
			if L_GameData.S is Dictionary: L_GameData.S["parts"] = {J.key(name): 2.0}
			else: J.sk(L_GameData.S, "parts", {J.key(name): 2.0})
			var _o258 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _k259 = L_GameArmy.charmKey(name)
			var _t260 = 0.0
			J.si(_o258, _k259, _t260)
			J.fcall(eq_6, [L_GamePurse.psCharmParts(name), 2.0])
			J.fcall(eq_6, [L_GamePurse.psCharmTro(name), 0.0])
			J.fcall(ok_6, [(not J.eq(L_GameArmy.craftWhy(name), ""))])
			J.fcall(eq_6, [L_GameArmy.craftWhy(name, true), ""])
			J.fcall(ok_6, [L_GameArmy.craftCharm(name, true)])
			J.fcall(ok_6, [(not J.t(J.gi((L_GameData.S.get("parts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "parts")), name))), "two parts spent"])
			if L_GameData.S is Dictionary: L_GameData.S["parts"] = {J.key(name): 3.0}
			else: J.sk(L_GameData.S, "parts", {J.key(name): 3.0})
			if L_GameData.S is Dictionary: L_GameData.S["stash"] = {}
			else: J.sk(L_GameData.S, "stash", {})
			J.fcall(ok_6, [L_GamePurse.psCloth("bn_host")])
			J.fcall(eq_6, [L_GameBrew.stashN("bn_host"), 1.0])
			J.fcall(eq_6, [L_GamePurse.psPartN(), 1.0])
			var m_9 = J.fcall(mkMinion_6, [{"lvl": 10.0}])
			if m_9 is Dictionary: m_9["cons"] = {"fr": name, "ar": name, "hd": name, "co": ""}
			else: J.sk(m_9, "cons", {"fr": name, "ar": name, "hd": name, "co": ""})
			if m_9 is Dictionary: m_9["broken"] = (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0)
			else: J.sk(m_9, "broken", (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0))
			if L_GameData.S is Dictionary: L_GameData.S["broken"] = [m_9]
			else: J.sk(L_GameData.S, "broken", [m_9])
			var _o261 = L_GameMap.mapSt()
			var _t262 = 1.0
			if _o261 is Dictionary: _o261["ore"] = _t262
			else: J.sk(_o261, "ore", _t262)
			var g_13 = J.g(L_GameData.S, "gold")
			J.fcall(ok_6, [L_GameWorkshop.repairCons((m_9.get("uid") if m_9 is Dictionary else J.g(m_9, "uid")), true)])
			J.fcall(eq_6, [J.g(L_GameData.S, "gold"), g_13, "no gold"])
			J.fcall(ok_6, [(not J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore")))])
			var _o263 = L_GamePit.pitSt()
			var _t264 = [0.0]
			if _o263 is Dictionary: _o263["beat"] = _t264
			else: J.sk(_o263, "beat", _t264)
			J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok", 20.0)
			var k_24 = L_GamePurse.psCut(0.0)
			J.fcall(ok_6, [k_24])
			J.fcall(eq_6, [L_GameWorkshop.partsOf(k_24), (2.0 + (1.0 if J.eq(k_24, name) else 0.0))])
			J.fcall(eq_6, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok"), (20.0 - J.n(L_GamePit.PIT_BODY))])
			J.fcall(ok_6, [(not J.eq(L_GamePit.pitBodyWhy(0.0), "")), "the body is taken"])
		J.fcall(test_6, ["Purse: parts make charms and banners, ore plates a construct, and a Pit champion cuts into parts", _f254])
		var _f265 = func():
			J.fcall(town_2, [])
			for k_25 in J.iter(L_GamePurse.PS_CV_IDS):
				var C_3 = J.gi(L_GamePurse.PURSE_CV, k_25)
				var gv = (J.n(J.gi(L_GamePurse.PURSE_VAL, J.gi((C_3.get("give") if C_3 is Dictionary else J.g(C_3, "give")), 0.0))) * J.n(J.gi((C_3.get("give") if C_3 is Dictionary else J.g(C_3, "give")), 1.0)))
				var tv = (J.n(J.gi(L_GamePurse.PURSE_VAL, J.gi((C_3.get("take") if C_3 is Dictionary else J.g(C_3, "take")), 0.0))) * J.n(J.gi((C_3.get("take") if C_3 is Dictionary else J.g(C_3, "take")), 1.0)))
				J.fcall(ok_6, [J.le(gv, (J.n(tv) * 0.9)), ((((J.s(k_25) + ": ") + J.s(gv)) + " for ") + J.s(tv))])
				pass
			var _f266 = func(k_26 = null):
				return [J.gi(J.g(J.gi(L_GamePurse.PURSE_CV, k_26), "take"), 0.0), J.gi(J.g(J.gi(L_GamePurse.PURSE_CV, k_26), "give"), 0.0)]
			var _f267 = func(e_3 = null):
				return (not J.eq((e_3[0] if e_3 is Array and e_3.size() > 0 else J.gi(e_3, 0.0)), (e_3[1] if e_3 is Array and e_3.size() > 1 else J.gi(e_3, 1.0))))
			var edges = J.mc_concat(J.mc_map(L_GamePurse.PS_CV_IDS, _f266), J.mc_filter([["troC", "dust"], ["heart", "heart"]], _f267))
			var reach = [null]
			var _f268 = func(a_10 = null, seen = null):
				for _it269 in J.iter(edges):
					var x_8 = (_it269[0] if _it269 is Array and _it269.size() > 0 else J.gi(_it269, 0.0))
					var y = (_it269[1] if _it269 is Array and _it269.size() > 1 else J.gi(_it269, 1.0))
					if (J.eq(x_8, a_10) and not J.mc_has(seen, y)):
						J.mc_add(seen, y)
						J.fcall(reach[0], [y, seen])
						pass
					pass
				return seen
			reach[0] = _f268
			for _it270 in J.iter(edges):
				var a_11 = (_it270[0] if _it270 is Array and _it270.size() > 0 else J.gi(_it270, 0.0))
				J.fcall(ok_6, [(not J.mc_has(J.fcall(reach[0], [a_11, J.new_obj("Set", [])]), a_11)), ("no cycle through " + J.s(a_11))])
				pass
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 49.0
			else: J.sk(L_GameData.S, "day", 49.0)
			J.fcall(ok_6, [L_GameBrew.bmOpen()])
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 100.0
			else: J.sk(L_GameData.S, "dust", 100.0)
			var _o271 = L_GameVillages.vilAll()
			var _t272 = 0.0
			if _o271 is Dictionary: _o271["salt"] = _t272
			else: J.sk(_o271, "salt", _t272)
			J.fcall(ok_6, [L_GamePurse.psCv("salt")])
			J.fcall(eq_6, [J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt"), 5.0])
			J.fcall(eq_6, [L_GamePurse.psCvWhy("salt"), "Traded this week."])
			if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": 0.0, "shards": 5.0}
			else: J.sk(L_GameData.S, "rift", {"best": 0.0, "shards": 5.0})
			J.fcall(ok_6, [L_GamePurse.psCv("tok")])
			J.fcall(eq_6, [J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards"), 2.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "bm"
			else: J.sk(L_UiIcons.ui, "tab", "bm")
			J.fcall(ok_6, [J.mc_test(_RE30, J.fcall(renderAll_6, ["m2"]))])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["mk"] = null
			else: J.sk(L_UiIcons.ui, "mk", null)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 50.0
			else: J.sk(L_GameData.S, "day", 50.0)
			J.fcall(ok_6, [(not J.eq(L_GamePurse.psCvWhy("tok"), "")), "shut on other days"])
			L_GameCrypt.CRYPT_ON = false
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 56.0
			else: J.sk(L_GameData.S, "day", 56.0)
			var g_14 = J.g(L_GameData.S, "gold")
			J.fcall(ok_6, [L_GamePurse.psCv("seal")])
			J.fcall(eq_6, [(J.n(g_14) - J.n(J.g(L_GameData.S, "gold"))), L_GamePurse.PS_SEAL_G])
			J.fcall(ok_6, [J.ge(L_GamePurse.psSeals(), 1.0)])
			L_GameCrypt.CRYPT_ON = true
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 63.0
			else: J.sk(L_GameData.S, "day", 63.0)
			J.fcall(eq_6, [L_GamePurse.psCvWhy("seal"), "off", "the seal is for a shut crypt only"])
		J.fcall(test_6, ["Purse: the converter: every line loses at least 10% at PURSE_VAL, the trade graph has no cycle, each line once a week", _f265])
		var _f273 = func():
			var _f274 = func():
				J.fcall(town_2, [])
				var r_12 = {"loot": [], "events": [], "gold": 0.0, "spoils": []}
				L_GameData.towerBossLoot(100.0, r_12)
				var _f275 = func(k_27 = null):
					return J.mc_startsWith(k_27, "a:")
				J.fcall(ok_6, [((not J.t((r_12.get("troph") if r_12 is Dictionary else J.g(r_12, "troph")))) if J.t((not J.t((r_12.get("troph") if r_12 is Dictionary else J.g(r_12, "troph"))))) else (not J.mc_some(J.call_static("Object", "keys", [(r_12.get("troph") if r_12 is Dictionary else J.g(r_12, "troph"))]), _f275))), "not at 100"])
				var r2_1 = {"loot": [], "events": [], "gold": 0.0, "spoils": []}
				L_GameData.towerBossLoot(110.0, r2_1)
				var _f276 = func(k_28 = null):
					return J.mc_startsWith(k_28, "a:")
				J.fcall(ok_6, [J.mc_some(J.call_static("Object", "keys", [(r2_1.get("troph") if r2_1 is Dictionary else J.g(r2_1, "troph"))]), _f276)])
				J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "a:moth", 6.0)
				var it_12 = L_GamePurse.psAbyssForge("weapon", "deep")
				J.fcall(ok_6, [it_12])
				J.fcall(eq_6, [J.g(J.gi(L_GameData.ITEM, (it_12.get("id") if it_12 is Dictionary else J.g(it_12, "id"))), "set"), 5.0])
				J.fcall(eq_6, [(it_12.get("ab") if it_12 is Dictionary else J.g(it_12, "ab")), "deep"])
				J.fcall(eq_6, [L_GamePurse.psAbyss(), 0.0])
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon", it_12)
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 160.0)
				J.fcall(eq_6, [L_GamePurse.purseB("dmgp"), 6.0])
				J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 999.0)
				J.fcall(eq_6, [L_GamePurse.purseB("dmgp"), 15.0, "capped"])
				var _f277 = func(d_12 = null):
					var _t278 = ((not J.t((d_12.get("tower") if d_12 is Dictionary else J.g(d_12, "tower")))) if J.t((not J.t((d_12.get("uq") if d_12 is Dictionary else J.g(d_12, "uq"))))) else (not J.t((d_12.get("uq") if d_12 is Dictionary else J.g(d_12, "uq")))))
					return (J.eq((d_12.get("slot") if d_12 is Dictionary else J.g(d_12, "slot")), "armor") if J.t((J.eq((d_12.get("set") if d_12 is Dictionary else J.g(d_12, "set")), 5.0) if (_t278 is Array or _t278 is Dictionary or (_t278 and _t278 == _t278)) else _t278)) else (J.eq((d_12.get("set") if d_12 is Dictionary else J.g(d_12, "set")), 5.0) if (_t278 is Array or _t278 is Dictionary or (_t278 and _t278 == _t278)) else _t278))
				var a2 = L_GameRuns.addItem(J.g(J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f277), "id"))
				if a2 is Dictionary: a2["ab"] = "press"
				else: J.sk(a2, "ab", "press")
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor", a2)
				J.fcall(eq_6, [L_GamePurse.purseB("drp"), 0.0, "outside the Tower"])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = {"tw": 1.0}
				else: J.sk(L_GameData.S, "run", {"tw": 1.0})
				J.fcall(eq_6, [L_GamePurse.purseB("drp"), 10.0])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
			var _f279 = func():
				J.fcall(town_2, [])
				J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "d:Paladin", 12.0)
				if L_GameData.S is Dictionary: L_GameData.S["equip"] = {}
				else: J.sk(L_GameData.S, "equip", {})
				var _f280 = func(sl_1 = null):
					return L_GamePurse.psDvForge(sl_1)
				var pieces = J.mc_map(L_GameData.GEAR_SLOTS, _f280)
				var _f281 = func(it_13 = null):
					return (J.eq((it_13.get("dv") if it_13 is Dictionary else J.g(it_13, "dv")), 1.0) if (it_13 is Array or it_13 is Dictionary or (it_13 and it_13 == it_13)) else it_13)
				J.fcall(ok_6, [J.mc_every(pieces, _f281)])
				J.fcall(eq_6, [J.g(J.gi(L_GameData.ITEM, J.g((pieces[0] if pieces is Array and pieces.size() > 0 else J.gi(pieces, 0.0)), "id")), "set"), L_GamePurse.psDvGate()])
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon", (pieces[0] if pieces is Array and pieces.size() > 0 else J.gi(pieces, 0.0)))
				J.fcall(eq_6, [L_GamePurse.psDvN(), 1.0])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = {"sv": "den"}
				else: J.sk(L_GameData.S, "run", {"sv": "den"})
				J.fcall(eq_6, [L_GamePurse.purseB("dmgp"), 0.0])
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor", (pieces[1] if pieces is Array and pieces.size() > 1 else J.gi(pieces, 1.0)))
				J.fcall(eq_6, [L_GamePurse.purseB("dmgp"), L_GamePurse.PS_DV_ROAD])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				J.fcall(eq_6, [L_GamePurse.purseB("dmgp"), 0.0, "not at a gate"])
				J.fcall(eq_6, [L_GamePurse.psDvTrap(), 0.0])
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic", (pieces[2] if pieces is Array and pieces.size() > 2 else J.gi(pieces, 2.0)))
				J.fcall(eq_6, [L_GamePurse.psDvTrap(), L_GamePurse.PS_DV_TRAP])
				if L_GameData.S is Dictionary: L_GameData.S["rp"] = 0.0
				else: J.sk(L_GameData.S, "rp", 0.0)
				var L__4 = {"day": 50.0}
				L_GamePurse.psRepelled(L__4, "delvers", {"fallen": []})
				J.fcall(eq_6, [(L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), J.add(5.0, L_GamePurse.PS_DV_RP)])
				var party = [{"n": "A", "hp": 100.0, "maxHp": 100.0, "atk": 1.0, "role": "striker"}]
				var rooms = [{"t": "hall", "tr": ["spikes"], "posts": []}, {"t": "treasure", "tr": [], "posts": []}]
				var res = L_GameCrypt.crSim(rooms, party, false, 7.0)
				var _f282 = func(x_9 = null):
					return J.mc_test(_RE31, (x_9[1] if x_9 is Array and x_9.size() > 1 else J.gi(x_9, 1.0)))
				J.fcall(ok_6, [J.mc_some((res.get("lines") if res is Dictionary else J.g(res, "lines")), _f282)])
				J.fcall(eq_6, [J.g((party[0] if party is Array and party.size() > 0 else J.gi(party, 0.0)), "hp"), ((100.0 - 15.0) - 8.0)])
			return J.fcall(J.get_global("steps"), [["abyssal trophies drop past floor 100 only, forge a Throne piece with one abyssal line, and the lines cap", _f274], ["Delver pieces: two give road damage, three double the crypt's traps and pay delvers more", _f279]])
		J.fcall(test_6, ["Purse: abyssal trophies drop past floor 100 only, forge a Throne piece with one abyssal line, and the lines cap (and 1 more)", _f273])
		var _f283 = func():
			J.fcall(town_2, [])
			if L_GameData.S is Dictionary: L_GameData.S["pit"] = J.call_static("Object", "assign", [L_GamePit.pitSt(), {"hfl": 1.0}])
			else: J.sk(L_GameData.S, "pit", J.call_static("Object", "assign", [L_GamePit.pitSt(), {"hfl": 1.0}]))
			var it_14 = J.fcall(tem, [])
			J.fcall(ok_6, [J.mc_includes(L_GamePurse.psHfPieces(), it_14)])
			var k_29 = J.gi(L_GamePurse.psHfKeys(it_14), 0.0)
			J.fcall(ok_6, [L_GamePurse.psHfApply((it_14.get("u") if it_14 is Dictionary else J.g(it_14, "u")), k_29)])
			J.fcall(eq_6, [J.length_((it_14.get("ro") if it_14 is Dictionary else J.g(it_14, "ro"))), 2.0])
			J.fcall(eq_6, [J.gi(J.gi((it_14.get("ro") if it_14 is Dictionary else J.g(it_14, "ro")), 1.0), 1.0), J.m_max_v([1.0, J.m_round((J.n(L_GamePhasesTown.rollMax(it_14, k_29)) * J.n(L_GamePurse.PS_HF_K)))])])
			J.fcall(ok_6, [(not J.t(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "hfl")))])
			J.fcall(ok_6, [(not J.t(L_GamePurse.psHfApply((it_14.get("u") if it_14 is Dictionary else J.g(it_14, "u")), J.gi(L_GamePurse.psHfKeys(it_14), 0.0)))), "nothing held"])
			if L_GameData.S is Dictionary: L_GameData.S["rp"] = 100.0
			else: J.sk(L_GameData.S, "rp", 100.0)
			if L_GameData.S is Dictionary: L_GameData.S["research"] = {"clean": 1.0, "sinew": 1.0, "manalines": 1.0, "ledgerm": 1.0, "ledger": 1.0, "cold": 1.0}
			else: J.sk(L_GameData.S, "research", {"clean": 1.0, "sinew": 1.0, "manalines": 1.0, "ledgerm": 1.0, "ledger": 1.0, "cold": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": 0.0, "shards": 0.0}
			else: J.sk(L_GameData.S, "rift", {"best": 0.0, "shards": 0.0})
			J.fcall(ok_6, [J.mc_test(_RE32, L_GameResearch.rsWhy("lens"))])
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards", 20.0)
			J.fcall(ok_6, [L_GameResearch.rsLearn("lens")])
			J.fcall(eq_6, [J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "shards"), 0.0])
			J.fcall(ok_6, [J.gt(L_GameRift.rbK(), L_GameRift.RB_OUT)])
			if L_GameData.S is Dictionary: L_GameData.S["essence"] = 40.0
			else: J.sk(L_GameData.S, "essence", 40.0)
			var lc = L_GameSpirit.lanternCap()
			J.fcall(ok_6, [L_GameResearch.rsLearn("wells")])
			J.fcall(eq_6, [L_GameSpirit.lanternCap(), J.add(lc, 1.0)])
			J.fcall(eq_6, [L_GamePurse.rsBossCall(), 15.0])
			J.fcall(eq_6, [((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0), 0.0])
			var _o284 = L_GameVillages.vilAll()
			var _t285 = 6.0
			if _o284 is Dictionary: _o284["salt"] = _t285
			else: J.sk(_o284, "salt", _t285)
			J.fcall(ok_6, [L_GameResearch.rsLearn("salted")])
			J.fcall(eq_6, [J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "salt"), 1.0])
			var _o286 = L_GamePit.pitSt()
			var _t287 = 30.0
			if _o286 is Dictionary: _o286["tok"] = _t287
			else: J.sk(_o286, "tok", _t287)
			J.fcall(ok_6, [L_GameResearch.rsLearn("drills")])
			J.fcall(eq_6, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok"), 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = [J.fcall(mkMinion_6, [{"lvl": 30.0}])]
			else: J.sk(L_GameData.S, "army", [J.fcall(mkMinion_6, [{"lvl": 30.0}])])
			var m_10 = J.fcall(mkMinion_6, [{"lvl": 10.0}])
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = [m_10]
			else: J.sk(L_GameData.S, "reserve", [m_10])
			L_GamePurse.psPitFought([(m_10.get("uid") if m_10 is Dictionary else J.g(m_10, "uid"))])
			J.fcall(ok_6, [J.call_static("Array", "isArray", [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "du")])])
			var xp0_1 = J.add((J.n((m_10.get("lvl") if m_10 is Dictionary else J.g(m_10, "lvl"))) * 1000000.0), (m_10.get("xp") if m_10 is Dictionary else J.g(m_10, "xp")))
			var _o288 = L_GameData.S
			var _t289 = J.n((_o288.get("day") if _o288 is Dictionary else J.g(_o288, "day")))
			if _o288 is Dictionary: _o288["day"] = _t289 + 1.0
			else: J.sk(_o288, "day", _t289 + 1.0)
			L_GamePurse.psPitDrills()
			J.fcall(ok_6, [J.gt(J.add((J.n((m_10.get("lvl") if m_10 is Dictionary else J.g(m_10, "lvl"))) * 1000000.0), (m_10.get("xp") if m_10 is Dictionary else J.g(m_10, "xp"))), xp0_1), "the Yard drilled it"])
			J.fcall(ok_6, [(not J.t(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "du")))])
			if (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON)):
				J.sk(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "mill"), "st", 40.0)
				var d_13 = L_GameMap.mapDist(L_GameMap.mapPos(), "vm")
				J.fcall(eq_6, [L_GameMap.tripSteps("vm"), J.m_max_v([0.0, J.add((J.n(d_13) - 1.0), L_GameWx.wxLong(d_13))])])
				pass
		J.fcall(test_6, ["Purse: the tournament line goes on a free slot, or waits; the four nodes cost both currencies and their hooks read them", _f283])
		var _f290 = func():
			J.fcall(town_2, [])
			if L_GameData.S is Dictionary: L_GameData.S["purse"] = {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "st": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "lw": 6.0, "ln": 5.0, "rest": 2.0, "zz": 4.0}
			else: J.sk(L_GameData.S, "purse", {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "st": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "lw": 6.0, "ln": 5.0, "rest": 2.0, "zz": 4.0})
			if L_GameData.S is Dictionary: L_GameData.S["pit"] = J.call_static("Object", "assign", [L_GamePit.pitSt(), {"hfl": 7.0, "du": [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0, 2.0]}])
			else: J.sk(L_GameData.S, "pit", J.call_static("Object", "assign", [L_GamePit.pitSt(), {"hfl": 7.0, "du": [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0, 2.0]}]))
			var it_15 = J.fcall(tem, [])
			if it_15 is Dictionary: it_15["ab"] = "nope"
			else: J.sk(it_15, "ab", "nope")
			var it2 = J.fcall(tem, [])
			if it2 is Dictionary: it2["dv"] = 3.0
			else: J.sk(it2, "dv", 3.0)
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "a:moth", 2.0)
			var g_15 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(ok_6, [(not J.has_key((g_15.get("purse") if g_15 is Dictionary else J.g(g_15, "purse")), "zz"))])
			J.fcall(eq_6, [J.g((g_15.get("purse") if g_15 is Dictionary else J.g(g_15, "purse")), "ln"), 5.0])
			J.fcall(eq_6, [J.g((g_15.get("pit") if g_15 is Dictionary else J.g(g_15, "pit")), "hfl"), 1.0])
			J.fcall(eq_6, [J.length_(J.g((g_15.get("pit") if g_15 is Dictionary else J.g(g_15, "pit")), "du")), 3.0])
			var _f291 = func(x_10 = null):
				return J.eq((x_10.get("u") if x_10 is Dictionary else J.g(x_10, "u")), (it_15.get("u") if it_15 is Dictionary else J.g(it_15, "u")))
			J.fcall(ok_6, [(not J.t(J.g(J.mc_find((g_15.get("inv") if g_15 is Dictionary else J.g(g_15, "inv")), _f291), "ab")))])
			var _f292 = func(x_11 = null):
				return J.eq((x_11.get("u") if x_11 is Dictionary else J.g(x_11, "u")), (it2.get("u") if it2 is Dictionary else J.g(it2, "u")))
			J.fcall(eq_6, [J.g(J.mc_find((g_15.get("inv") if g_15 is Dictionary else J.g(g_15, "inv")), _f292), "dv"), 1.0])
			J.fcall(eq_6, [J.gi((g_15.get("trophies") if g_15 is Dictionary else J.g(g_15, "trophies")), "a:moth"), 2.0])
			J.fcall(eq_6, [J.call_static("JSON", "stringify", [L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [g_15])]))]), J.call_static("JSON", "stringify", [g_15]), "a round trip keeps it"])
			J.fcall(town_2, [])
			J.del(L_GameData.S, "purse")
			var g2_2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(ok_6, [(not J.has_key(g2_2, "purse"))])
			J.fcall(ok_6, [((not J.t((g2_2.get("pit") if g2_2 is Dictionary else J.g(g2_2, "pit")))) if J.t((not J.t((g2_2.get("pit") if g2_2 is Dictionary else J.g(g2_2, "pit"))))) else (not J.has_key((g2_2.get("pit") if g2_2 is Dictionary else J.g(g2_2, "pit")), "hfl")))])
			L_GamePurse.PURSE_ON = false
			if L_GameData.S is Dictionary: L_GameData.S["rift"] = {"best": 0.0, "shards": 50.0}
			else: J.sk(L_GameData.S, "rift", {"best": 0.0, "shards": 50.0})
			var it3 = J.fcall(tem, [])
			J.fcall(ok_6, [(not J.t(L_GamePhasesTown.temper((it3.get("u") if it3 is Dictionary else J.g(it3, "u")), 0.0, "s")))])
			J.fcall(eq_6, [L_GamePurse.psLens(5.0), 0.0])
			J.fcall(ok_6, [J.eq(L_GamePurse.psCvWhy("salt"), "off")])
			J.fcall(eq_6, [L_GamePurse.rsWhy2("lens"), "off"])
			J.fcall(eq_6, [L_GamePurse.purseB("dmgp"), 0.0])
			L_GamePurse.PURSE_ON = true
			J.fcall(ok_6, [J.mc_includes(J.fcall(cdx_3, ["purse"]), "converter")])
			J.fcall(ok_6, [J.mc_includes(J.fcall(cdx_3, ["purse"]), "Abyssal trophies")])
			for x_12 in J.iter(["The Purse", "Rift Shards", "Pit tokens", "Shard Lenses", "Pit Drills", "Essence Wells", "Salted Roads", "Deep-forged", "Pressure-tempered", "Temper · 2 Rift Shards", "A Soul at the door · 5 Soul Essence", "The converter", "For 3 Rift Shards.", "Rough values in gold, as the black market weighs them: a shard 300, a token 150, an essence 100, a part 500, an ore 120, a sack 80.", "Lay a spirit to rest: corruption -1, 3 a day (2 left today).", "Research · 20 + 30 Pit tokens"]):
				J.fcall(ok_6, [(not J.eq(J.fcall(tr, [x_12]), x_12)), ("Turkish: " + J.s(x_12))])
				pass
			J.fcall(invariants_3, ["purse"])
		J.fcall(test_6, ["Purse: off switches it all; the save keeps the new keys, cleans them, and an old save loads unchanged; Codex and Turkish", _f290])
	J.fcall(_f222, [])

static var _RE0 = J.re("data-a=\"buysaltmax\"[^>]*>Buy max", "")
static var _RE1 = J.re("data-a=\"buysaltmax\" disabled", "")
static var _RE2 = J.re("data-a=\"buysaltmax\"", "")
static var _RE3 = J.re("Tempered", "")
static var _RE4 = J.re("plague jumps", "")
static var _RE5 = J.re("Something new has formed", "")
static var _RE6 = J.re("[A-Za-z]{2}", "")
static var _RE7 = J.re("[A-Z][a-z]+ and [A-Z]", "")
static var _RE8 = J.re("Press again: a unique you hold still needs this heart", "")
static var _RE9 = J.re("data-a=\"hfswap\"", "")
static var _RE10 = J.re("Heartforged from", "")
static var _RE11 = J.re("Heartforge", "")
static var _RE12 = J.re("data-a=\"hfb\"", "")
static var _RE13 = J.re("data-a=\"hfl\"", "")
static var _RE14 = J.re("data-a=\"hforge\"", "")
static var _RE15 = J.re("data-a=\"brewx\"", "")
static var _RE16 = J.re("Run prep", "")
static var _RE17 = J.re("data-a=\"prep\"", "")
static var _RE18 = J.re("data-k=\"pot:iron\"", "")
static var _RE19 = J.re("The market<\\/span>", "")
static var _RE20 = J.re("data-a=\"bmt\"", "")
static var _RE21 = J.re("The stall is shut", "")
static var _RE22 = J.re("day 14", "")
static var _RE23 = J.re("id=\"h-ps\">The Purse", "")
static var _RE24 = J.re("Not met yet", "")
static var _RE25 = J.re("Rift Shards <span class=\"u-tag num\">7", "")
static var _RE26 = J.re("1 Pit token", "")
static var _RE27 = J.re("lump of ore", "")
static var _RE28 = J.re("heartforged line", "")
static var _RE29 = J.re("boss room", "")
static var _RE30 = J.re("The converter", "")
static var _RE31 = J.re("second time", "")
static var _RE32 = J.re("Rift Shards", "")
