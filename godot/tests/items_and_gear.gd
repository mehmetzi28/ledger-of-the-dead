# Translated from src/groups/items-and-gear.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_ItemsAndGear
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
		var seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var _fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var _seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var _H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var _fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var _setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var _mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var _corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var _raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var _wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
		var _canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var _firstDiff = (_d2.get("firstDiff") if _d2 is Dictionary else J.g(_d2, "firstDiff"))
		var _renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var _TABS = (_d2.get("TABS") if _d2 is Dictionary else J.g(_d2, "TABS"))
		var _richState = (_d2.get("richState") if _d2 is Dictionary else J.g(_d2, "richState"))
		var _invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var _NODE = (_d2.get("NODE") if _d2 is Dictionary else J.g(_d2, "NODE"))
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
				J.fcall(eq, [L_GameData.bagMax(), 30.0])
				var i = 0.0
				var _first5 = true
				while true:
					if not _first5:
						i = J.n(i) + 1.0
						pass
					_first5 = false
					if not (J.lt(i, 30.0)):
						break
					J.fcall(ok, [L_GameRuns.addItem("0-wa")])
					pass
				J.fcall(eq, [L_GameRuns.addItem("0-wa"), null])
				J.fcall(ok, [L_GameRuns.addItem("u0")])
				J.fcall(eq, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 31.0])
			var _f6 = func():
				var a = J.fcall(give, ["0-aa"])
				var b = J.fcall(give, ["1-aa"])
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				var h = L_GamePlayer.pMax()
				L_GameRuns.equip((a.get("u") if a is Dictionary else J.g(a, "u")))
				J.fcall(eq, [J.g(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor"), "u"), (a.get("u") if a is Dictionary else J.g(a, "u"))])
				J.fcall(eq, [(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), J.add(h, J.g(J.g(J.gi(L_GameData.ITEM, "0-aa"), "stats"), "hp"))])
				L_GameRuns.equip((b.get("u") if b is Dictionary else J.g(b, "u")))
				J.fcall(eq, [J.g(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor"), "u"), (b.get("u") if b is Dictionary else J.g(b, "u"))])
				var _f7 = func(x = null):
					return J.eq((x.get("u") if x is Dictionary else J.g(x, "u")), (a.get("u") if a is Dictionary else J.g(a, "u")))
				J.fcall(ok, [J.mc_some((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f7)])
				L_GameRuns.unequip("armor")
				J.fcall(eq, [J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor"), null])
				J.fcall(eq, [(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()])
				J.fcall(eq, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 2.0])
				L_GameRuns.discard((a.get("u") if a is Dictionary else J.g(a, "u")))
				J.fcall(eq, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 1.0])
			var _f8 = func():
				var a_1 = J.fcall(give, ["0-aa"])
				L_GameRuns.equip((a_1.get("u") if a_1 is Dictionary else J.g(a_1, "u")))
				var i_1 = 0.0
				var _first9 = true
				while true:
					if not _first9:
						i_1 = J.n(i_1) + 1.0
						pass
					_first9 = false
					if not (J.lt(i_1, 30.0)):
						break
					J.fcall(ok, [L_GameRuns.addItem("0-wa")])
					pass
				L_GameRuns.unequip("armor")
				J.fcall(eq, [J.g(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor"), "u"), (a_1.get("u") if a_1 is Dictionary else J.g(a_1, "u")), "kept on"])
				J.fcall(eq, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 30.0, "bag not over its limit"])
				J.fcall(ok, [L_GamePlayer.refused != null and J.mc_test(_RE0, L_GamePlayer.refused.m), "the button says why"])
			var _f11 = func():
				var a_2 = J.fcall(give, ["0-aa"])
				J.fcall(arena, [[J.fcall(foe, [])]])
				L_GameRuns.equip((a_2.get("u") if a_2 is Dictionary else J.g(a_2, "u")))
				J.fcall(eq, [J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor"), null])
			var _f12 = func():
				var di = [null]
				di[0] = 0.0
				var _first13 = true
				while true:
					if not _first13:
						di[0] = J.n(di[0]) + 1.0
						pass
					_first13 = false
					if not (J.lt(di[0], 6.0)):
						break
					for role in J.iter(J.call_static("Object", "keys", [L_GameData.ROLES])):
						for boss in J.iter([false, true]):
							for el in J.iter([false, true]):
								var rows = L_GameData.tableFor(di[0], role, boss, el)
								var _f14 = func(a_3 = null, r = null):
									return J.add(a_3, (r.get("p") if r is Dictionary else J.g(r, "p")))
								J.fcall(near, [J.mc_reduce(rows, _f14, 0.0), 1.0, 1.0e-9, ((("gate " + J.s(di[0])) + " ") + J.s(role))])
								var _f15 = func(r_1 = null):
									return J.fcall(ok, [J.gi(L_GameData.ITEM, (r_1.get("id") if r_1 is Dictionary else J.g(r_1, "id"))), (r_1.get("id") if r_1 is Dictionary else J.g(r_1, "id"))])
								J.mc_forEach(rows, _f15)
								var _f16 = func(r_2 = null):
									return J.eq((r_2.get("id") if r_2 is Dictionary else J.g(r_2, "id")), ("u" + J.s(di[0])))
								J.fcall(ok, [J.mc_some(rows, _f16)])
								pass
							pass
						pass
					pass
				for f in J.iter([1.0, 10.0, 25.0, 50.0, 99.0, 100.0, 150.0]):
					for role_1 in J.iter(J.call_static("Object", "keys", [L_GameData.ROLES])):
						var rows_1 = L_GameData.towerTable(f, role_1, J.eq(J.mod(f, 10.0), 0.0), false)
						var _f17 = func(a_4 = null, r_3 = null):
							return J.add(a_4, (r_3.get("p") if r_3 is Dictionary else J.g(r_3, "p")))
						J.fcall(near, [J.mc_reduce(rows_1, _f17, 0.0), 1.0, 1.0e-9, ("floor " + J.s(f))])
						pass
					pass
			return J.fcall(J.get_global("steps"), [["the bag holds 30, uniques always fit", _f4], ["equipping swaps slots and keeps HP/mana in step", _f6], ["unequipping into a full bag is refused, as taking gear off a minion is", _f8], ["no equipping in battle", _f11], ["every drop table adds up to 100% and only lists real items", _f12]])
		J.fcall(test, ["Items: the bag holds 30, uniques always fit; equipping swaps slots and keeps HP/mana in step (and 3 more)", _f3])
		var _f18 = func():
			var _f19 = func():
				J.fcall(seed_, [3.0])
				var n = 0.0
				var e = 0.0
				var b_1 = 0.0
				var N = 4000.0
				var i_2 = 0.0
				var _first20 = true
				while true:
					if not _first20:
						i_2 = J.n(i_2) + 1.0
						pass
					_first20 = false
					if not (J.lt(i_2, N)):
						break
					n = J.add(n, J.length_(L_GameData.rollDrops(J.fcall(foe, [{"base": "Tunnel Rat", "role": "striker"}]))))
					e = J.add(e, J.length_(L_GameData.rollDrops(J.fcall(foe, [{"elite": true}]))))
					var d = L_GameData.rollDrops(J.fcall(foe, [{"boss": true, "role": "reaper"}]))
					J.fcall(ok, [((float(d.size()) if d is Array else J.length_(d)) >= 1.0)])
					b_1 = J.add(b_1, (float(d.size()) if d is Array else J.length_(d)))
					pass
				J.fcall(near, [J.div(J.n(n), J.n(N)), 0.28, 0.03])
				J.fcall(near, [J.div(J.n(e), J.n(N)), 0.65, 0.03])
				J.fcall(near, [J.div(J.n(b_1), J.n(N)), 1.6, 0.04])
			var _f21 = func():
				J.fcall(seed_, [9.0])
				var u = 0.0
				var N_1 = 20000.0
				var i_3 = 0.0
				var _first22 = true
				while true:
					if not _first22:
						i_3 = J.n(i_3) + 1.0
						pass
					_first22 = false
					if not (J.lt(i_3, N_1)):
						break
					for id in J.iter(L_GameData.rollDrops(J.fcall(foe, [{"boss": true, "role": "reaper"}]))):
						if (id is String and id == "u0"):
							u = J.n(u) + 1.0
							pass
						pass
					pass
				J.fcall(near, [J.div(J.n(u), (J.n(N_1) * 1.6)), J.div(J.n((L_GameData.UQ[0] if L_GameData.UQ is Array and L_GameData.UQ.size() > 0 else J.gi(L_GameData.UQ, 0.0))), 100.0), 0.01])
			var _f23 = func():
				J.fcall(arena, [[J.fcall(foe, [{"hp": 0.0, "dead": true}])]])
				while J.lt(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax()):
					J.fcall(give, ["0-ta"])
					pass
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "loot", ["0-wa", "u0"])
				L_GameRuns.roomWon()
				J.fcall(eq, [J.mc_join(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lostLoot")), J.g(J.gi(L_GameData.ITEM, "0-wa"), "name")])
				var _f24 = func(x_2 = null):
					return J.eq((x_2.get("id") if x_2 is Dictionary else J.g(x_2, "id")), "u0")
				J.fcall(ok, [J.mc_some((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f24)])
			return J.fcall(J.get_global("steps"), [["ordinary foes drop gear 28% of the time, elites 65%, bosses always", _f19], ["bosses drop their gate unique about as often as the table says", _f21], ["loot that does not fit the bag is listed as lost", _f23]])
		J.fcall(test, ["Items: ordinary foes drop gear 28% of the time, elites 65%, bosses always; bosses drop their gate unique about as often as the table says (and 1 more)", _f18])
	J.fcall(_f1, [])
	var _f25 = func():
		var _d26 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d26.get("test") if _d26 is Dictionary else J.g(_d26, "test"))
		var ok_1 = (_d26.get("ok") if _d26 is Dictionary else J.g(_d26, "ok"))
		var eq_1 = (_d26.get("eq") if _d26 is Dictionary else J.g(_d26, "eq"))
		var near_1 = (_d26.get("near") if _d26 is Dictionary else J.g(_d26, "near"))
		var _finite_1 = (_d26.get("finite") if _d26 is Dictionary else J.g(_d26, "finite"))
		var _fmt_1 = (_d26.get("fmt") if _d26 is Dictionary else J.g(_d26, "fmt"))
		var _BAD_TEXT_1 = (_d26.get("BAD_TEXT") if _d26 is Dictionary else J.g(_d26, "BAD_TEXT"))
		var _cleanHTML_1 = (_d26.get("cleanHTML") if _d26 is Dictionary else J.g(_d26, "cleanHTML"))
		var _mulberry32_1 = (_d26.get("mulberry32") if _d26 is Dictionary else J.g(_d26, "mulberry32"))
		var _seed__1 = (_d26.get("seed") if _d26 is Dictionary else J.g(_d26, "seed"))
		var fix_1 = (_d26.get("fix") if _d26 is Dictionary else J.g(_d26, "fix"))
		var _seq_1 = (_d26.get("seq") if _d26 is Dictionary else J.g(_d26, "seq"))
		var H_1 = (_d26.get("H") if _d26 is Dictionary else J.g(_d26, "H"))
		var fresh_1 = (_d26.get("fresh") if _d26 is Dictionary else J.g(_d26, "fresh"))
		var setLvl_1 = (_d26.get("setLvl") if _d26 is Dictionary else J.g(_d26, "setLvl"))
		var foe_1 = (_d26.get("foe") if _d26 is Dictionary else J.g(_d26, "foe"))
		var arena_1 = (_d26.get("arena") if _d26 is Dictionary else J.g(_d26, "arena"))
		var _mkMinion_1 = (_d26.get("mkMinion") if _d26 is Dictionary else J.g(_d26, "mkMinion"))
		var corpse_1 = (_d26.get("corpse") if _d26 is Dictionary else J.g(_d26, "corpse"))
		var raiseScene_1 = (_d26.get("raiseScene") if _d26 is Dictionary else J.g(_d26, "raiseScene"))
		var wear_1 = (_d26.get("wear") if _d26 is Dictionary else J.g(_d26, "wear"))
		var give_1 = (_d26.get("give") if _d26 is Dictionary else J.g(_d26, "give"))
		var _canon_1 = (_d26.get("canon") if _d26 is Dictionary else J.g(_d26, "canon"))
		var _firstDiff_1 = (_d26.get("firstDiff") if _d26 is Dictionary else J.g(_d26, "firstDiff"))
		var _renderAll_1 = (_d26.get("renderAll") if _d26 is Dictionary else J.g(_d26, "renderAll"))
		var _TABS_1 = (_d26.get("TABS") if _d26 is Dictionary else J.g(_d26, "TABS"))
		var _richState_1 = (_d26.get("richState") if _d26 is Dictionary else J.g(_d26, "richState"))
		var _invariants_1 = (_d26.get("invariants") if _d26 is Dictionary else J.g(_d26, "invariants"))
		var _NODE_1 = (_d26.get("NODE") if _d26 is Dictionary else J.g(_d26, "NODE"))
		var _bossFight_1 = (_d26.get("bossFight") if _d26 is Dictionary else J.g(_d26, "bossFight"))
		var _earn_1 = (_d26.get("earn") if _d26 is Dictionary else J.g(_d26, "earn"))
		var _eventScene_1 = (_d26.get("eventScene") if _d26 is Dictionary else J.g(_d26, "eventScene"))
		var _cursedRun_1 = (_d26.get("cursedRun") if _d26 is Dictionary else J.g(_d26, "cursedRun"))
		var _wonRoom_1 = (_d26.get("wonRoom") if _d26 is Dictionary else J.g(_d26, "wonRoom"))
		var _master_1 = (_d26.get("master") if _d26 is Dictionary else J.g(_d26, "master"))
		var _board_1 = (_d26.get("board") if _d26 is Dictionary else J.g(_d26, "board"))
		var _cdx_1 = (_d26.get("cdx") if _d26 is Dictionary else J.g(_d26, "cdx"))
		var _f27 = func():
			var _f28 = func():
				J.fcall(wear_1, ["u2"])
				J.fcall(arena_1, [[J.fcall(foe_1, [{"atk": 10000000.0}])]])
				J.fcall(fix_1, [0.5])
				var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__1 is Dictionary: P__1["hp"] = 1.0
				else: J.sk(P__1, "hp", 1.0)
				L_GameRuns.act("strike")
				J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
				J.fcall(eq_1, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "revives"), 1.0])
				J.fcall(ok_1, [J.gt((P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")), 0.0)])
				L_GameRuns.act("strike")
				J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
			var _f29 = func():
				J.fcall(wear_1, ["w12"])
				var r_4 = J.fcall(arena_1, [[J.fcall(foe_1, [])]])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
				J.fcall(ok_1, [(not J.t(L_GameGateRules.playerFalls()))])
				J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), J.m_round((J.n(L_GamePlayer.pMax()) * 0.5))])
				J.fcall(ok_1, [(not J.t(L_GameGateRules.playerFalls()))])
				J.fcall(ok_1, [L_GameGateRules.playerFalls()])
				J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
				J.fcall(eq_1, [(r_4.get("revives") if r_4 is Dictionary else J.g(r_4, "revives")), 2.0])
			var _f30 = func():
				J.fcall(wear_1, ["u1"])
				var t = J.fcall(foe_1, [{"hp": 10000000.0}])
				J.fcall(arena_1, [[t]])
				J.fcall(fix_1, [0.5])
				var army = []
				for i in 4: army.append({"uid": 901.0 + i, "nick": "Echoed", "name": "Skeleton", "base": "Skeleton", "role": "guard", "hp": 100.0, "maxHp": 100.0, "atk": [1000.0, 5000.0, 3000.0, 4000.0][i]})
				L_GameData.S.army = army
				L_GameMakes.echo(t)
				J.fcall(eq_1, [(10000000.0 - J.n(t.hp)), J.n(J.fcall(H_1, [5000.0 * J.n(L_GameData.dmgMul())])) + J.n(J.fcall(H_1, [4000.0 * J.n(L_GameData.dmgMul())])) + J.n(J.fcall(H_1, [3000.0 * J.n(L_GameData.dmgMul())]))])
				var nx = J.fcall(foe_1, [{"hp": 10000000.0}])
				L_GameData.S.run.enemies.append(nx)
				t.hp = 1.0
				L_GameMakes.echo(t)
				J.fcall(ok_1, [t.hp <= 0.0 and nx.hp < 10000000.0, "when the foe falls the rest strike the next"])
				L_GameData.S.army = []
				L_GameMakes.echo(t)
			var _f31 = func():
				J.fcall(wear_1, ["w1"])
				var a_5 = J.fcall(foe_1, [{"hp": 10000000.0}])
				var b_2 = J.fcall(foe_1, [{"hp": 3000000.0, "maxHp": 10000000.0}])
				J.fcall(arena_1, [[a_5, b_2]])
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("strike")
				var d_1 = (10000000.0 - J.n((a_5.get("hp") if a_5 is Dictionary else J.g(a_5, "hp"))))
				L_GameRuns.setTarget((b_2.get("id") if b_2 is Dictionary else J.g(b_2, "id")))
				L_GameRuns.act("strike")
				J.fcall(eq_1, [(3000000.0 - J.n((b_2.get("hp") if b_2 is Dictionary else J.g(b_2, "hp")))), J.m_round((J.n(d_1) * 1.5))])
			var _f32 = func():
				J.fcall(wear_1, ["w11"])
				var a_6 = J.fcall(foe_1, [{"hp": 10000000.0}])
				var b_3 = J.fcall(foe_1, [{"hp": 10000000.0}])
				var c = J.fcall(foe_1, [{"hp": 10000000.0}])
				J.fcall(arena_1, [[a_6, b_3, c]])
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("strike")
				var d_2 = (10000000.0 - J.n((a_6.get("hp") if a_6 is Dictionary else J.g(a_6, "hp"))))
				J.fcall(eq_1, [(10000000.0 - J.n((b_3.get("hp") if b_3 is Dictionary else J.g(b_3, "hp")))), J.m_round((J.n(d_2) * 0.4))])
				J.fcall(eq_1, [(10000000.0 - J.n((c.get("hp") if c is Dictionary else J.g(c, "hp")))), J.m_round((J.n(d_2) * 0.4))])
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon", null)
				J.fcall(wear_1, ["w7"])
				var x_3 = J.fcall(foe_1, [{"hp": 10000000.0}])
				var y = J.fcall(foe_1, [{"hp": 10000000.0}])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [x_3, y])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target", (x_3.get("id") if x_3 is Dictionary else J.g(x_3, "id")))
				L_GameRuns.act("strike")
				J.fcall(eq_1, [(10000000.0 - J.n((y.get("hp") if y is Dictionary else J.g(y, "hp")))), J.m_round(((10000000.0 - J.n((x_3.get("hp") if x_3 is Dictionary else J.g(x_3, "hp")))) * 0.6))])
			return J.fcall(J.get_global("steps"), [["Undying revives once at 30%, then you fall", _f28], ["Deathless revives twice at 50%", _f29], ["Echo sends your three strongest minions", _f30], ["Execute adds 50% below 35% HP", _f31], ["Hellfire scorches every other foe, Cleave one other", _f32]])
		J.fcall(test_1, ["Uniques: Undying revives once at 30%, then you fall; Deathless revives twice at 50%; Echo sends your three strongest minions; Execute adds 50% below 35% HP (and 1 more)", _f27])
		var piece := func(kind: String, set_i: float) -> String:
			for id in L_GameData.ITEM:
				var d = L_GameData.ITEM[id]
				if d.kind == kind and J.eq(d.set, set_i): return id
			return ""
		var troop := func(uid: float, atk: float) -> Dictionary:
			return {"uid": uid, "nick": "M" + str(int(uid)), "name": "Skeleton", "base": "Skeleton", "role": "guard", "row": "f", "hp": 100.0, "maxHp": 100.0, "atk": atk}
		var makes := func():
			var t = J.fcall(foe_1, [{"hp": 1000.0, "maxHp": 1000.0}])
			J.fcall(arena_1, [[t]])
			var a = troop.call(901.0, 50.0)
			var b = troop.call(902.0, 90.0)
			var S = L_GameData.S
			S.army = [a, b]
			var r = S.run
			var on := func(kind: String): J.fcall(wear_1, [piece.call(kind, 5.0)])
			J.fcall(near_1, [L_GameMakes.hit_k(a, t), 1.0, 1.0e-9, "bare hands"])
			on.call("wa")
			L_GameMakes.struck(t, true)
			J.fcall(near_1, [L_GameMakes.hit_k(a, t), 1.0 + L_GameMakes.value(piece.call("wa", 5.0)) / 100.0, 1.0e-9, "Blade marks what you Strike"])
			r.turn += 2.0
			J.fcall(near_1, [L_GameMakes.hit_k(a, t), 1.0, 1.0e-9, "until the end of your next turn"])
			on.call("wb")
			L_GameMakes.cast()
			J.fcall(near_1, [L_GameMakes.hit_k(a, t), 1.0 + L_GameMakes.value(piece.call("wb", 5.0)) / 100.0, 1.0e-9, "Staff rouses the dead"])
			r.turn += 1.0
			on.call("tc")
			J.fcall(near_1, [L_GameMakes.hit_k(a, t), 1.0, 1.0e-9, "Token: not the weaker one"])
			J.fcall(near_1, [L_GameMakes.hit_k(b, t), 1.0 + L_GameMakes.MAKE_V.tc / 100.0, 1.0e-9, "Token: the strongest"])
			on.call("tb")
			r.corpses = [{}, {"tried": true}, {}]
			J.fcall(near_1, [L_GameMakes.hit_k(a, t), 1.0 + 2.0 * L_GameMakes.MAKE_V.tb / 100.0, 1.0e-9, "Rosary counts the bodies left lying"])
			on.call("ta")
			J.fcall(eq_1, [L_GameMakes.cooldown(4.0, 5.0), 0.0, "Charm: the first skill of the room"])
			J.fcall(eq_1, [L_GameMakes.cooldown(4.0, 5.0), 4.0, "not the second"])
			J.fcall(eq_1, [L_GameMakes.taken(a, 100.0), 100.0])
			on.call("aa")
			J.fcall(eq_1, [L_GameMakes.taken(a, 100.0), 100.0 - L_GameMakes.value(piece.call("aa", 5.0)), "Plate covers the front row"])
			on.call("ab")
			L_GameMakes.warded()
			J.fcall(eq_1, [a.mw, L_GameMakes.value(piece.call("ab", 5.0)), "Robe wards the minions"])
		var strikers := func():
			var S = L_GameData.S
			for id in ["u1", "w1", "w7", "w11"]:
				var t = J.fcall(foe_1, [{"hp": 1000.0, "maxHp": 1000.0}])
				var o = J.fcall(foe_1, [{"hp": 1000.0, "maxHp": 1000.0}])
				J.fcall(arena_1, [[t, o]])
				var a = troop.call(901.0, 50.0)
				S.army = [a]
				J.fcall(wear_1, [id])
				var v: float = L_GameMakes.value(id) / 100.0
				J.fcall(ok_1, [v > 0.0 and L_GameMakes.text(L_GameData.ITEM[id]).begins_with("Blade: "), id + " is a Blade too"])
				L_GameMakes.struck(t, true)
				J.fcall(near_1, [L_GameMakes.hit_k(a, t), 1.0 + v + (L_GameMakes.ARC_K - 1.0 if id == "w7" else 0.0), 1.0e-9, id + " marks"])
				J.fcall(near_1, [L_GameMakes.hit_k(a, o), 1.0 + (v if id == "w11" else 0.0), 1.0e-9, "Hellmaw marks the rest"])
			J.fcall(eq_1, [L_GameMakes.text(L_GameData.ITEM["w2"]), "", "a unique armor has only its power"])
			S.equip.weapon = null
		var path_skills := func():
			var S = L_GameData.S
			var P = S.player
			var t = J.fcall(foe_1, [{"hp": 1.0e9, "maxHp": 1.0e9}])
			var o = J.fcall(foe_1, [{"hp": 1.0e9, "maxHp": 1.0e9}])
			J.fcall(arena_1, [[t, o]])
			J.fcall(fix_1, [0.5])
			var a = troop.call(901.0, 50.0)
			S.army = [a]
			P.skills = {"spear": 2.0, "chill": 1.0, "lance": 1.0, "blast": 3.0}
			P.mana = 1000.0
			L_GameSkillsMarket.useSkill("spear", t)
			J.fcall(near_1, [L_GameMakes.hit_k(a, t), 1.0 + 2.0 * L_GameMakes.SPEAR_K, 1.0e-9, "Bone Spear cracks its target open"])
			J.fcall(near_1, [L_GameMakes.hit_k(a, o), 1.0, 1.0e-9, "and only its target"])
			S.run.turn += 2.0
			J.fcall(near_1, [L_GameMakes.hit_k(a, t), 1.0, 1.0e-9, "until the end of your next turn"])
			for id in ["chill", "lance"]:
				o.erase("st")
				P.mana = 1000.0
				L_GameSkillsMarket.useSkill(id, t)
				J.fcall(eq_1, [o.st.chilled, 2.0, id + " chills the foe beside it"])
			P["cmd"] = {"a": 1000.0, "h": 0.0}
			J.fcall(near_1, [L_GameMakes.burst(3.0), 3000.0 * L_GameMakes.BLAST_K, 1.0e-6, "a burst body carries the army's attack"])
			P.skills = {}
		var set_rules := func():
			var S = L_GameData.S
			for i in 6:
				var t = J.fcall(foe_1, [{"hp": 1000.0, "maxHp": 1000.0}])
				J.fcall(arena_1, [[t]])
				var a = troop.call(901.0, 50.0)
				a.hp = 50.0
				S.army = [a]
				for k in ["wa", "aa", "tb"]: J.fcall(wear_1, [piece.call(k, float(i))])
				S.run.corpses = []
				var hp0 = t.hp
				match i:
					0: J.fcall(near_1, [L_GameMakes.hit_k(a, t), 1.0 + L_GameMakes.SWARM_K, 1.0e-9, "The Swarm"])
					1:
						L_GameMakes.room()
						J.fcall(ok_1, [L_GameGateRules.hasSt(t, "chilled"), "The Vault"])
					2:
						L_GameGateRules.addDot(t, "poison", 10.0, 2.0)
						J.fcall(eq_1, [t.dots.poison.d, 15.0, "Smoulder"])
					3:
						L_GameMakes.cast()
						J.fcall(eq_1, [a.hp, 54.0, "The Choir"])
					4:
						L_GameMakes.thorns(t, a, 40.0)
						J.fcall(ok_1, [t.hp < hp0, "Thornwall"])
					5:
						S.run.cmd = {"guard": true}
						J.fcall(ok_1, [L_GameMakes.again("guard"), "Royal Command: once more"])
						L_GameMakes.said("guard")
						J.fcall(ok_1, [not L_GameMakes.again("guard"), "and no more"])
				S.equip.trinket = null
				S.equip.relic = null
				S.equip.weapon = null
				S.equip.armor = null
		J.fcall(test_1, ["Makes: every ordinary kind of gear has its own army rule, and every full set another", func(): return J.fcall(J.get_global("steps"), [["kinds", makes], ["sets", set_rules], ["unique weapons keep their kind", strikers], ["path skills reach the army", path_skills]])])
		var _f33 = func():
			var _f34 = func():
				J.fcall(arena_1, [[J.fcall(foe_1, [])], 3.0])
				var m = L_GameData.dmgMul()
				J.fcall(wear_1, ["w10"])
				J.fcall(near_1, [L_GameData.dmgMul(), (J.n(m) * 1.25), 1.0e-9])
			var _f35 = func():
				J.fcall(wear_1, ["u3"])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "constitution", 40.0)
				var a_7 = J.fcall(foe_1, [{"hp": 10000000.0}])
				var b_4 = J.fcall(foe_1, [{"hp": 10000000.0}])
				J.fcall(arena_1, [[a_7, b_4]])
				J.fcall(fix_1, [0.5])
				var P__2 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__2 is Dictionary: P__2["mana"] = 50.0
				else: J.sk(P__2, "mana", 50.0)
				if P__2 is Dictionary: P__2["hp"] = 1.0
				else: J.sk(P__2, "hp", 1.0)
				L_GameRuns.act("siphon")
				var d_3 = (10000000.0 - J.n((a_7.get("hp") if a_7 is Dictionary else J.g(a_7, "hp"))))
				J.fcall(eq_1, [(P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), ((1.0 + J.m_round((J.m_round((J.n(d_3) * 0.8)) * (1.0 + J.div(J.n(L_GamePlayer.conHeal()), 100.0))))) - 2.0)])
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon", null)
				J.fcall(wear_1, ["w5"])
				if P__2 is Dictionary: P__2["mana"] = 50.0
				else: J.sk(P__2, "mana", 50.0)
				var a2 = (a_7.get("hp") if a_7 is Dictionary else J.g(a_7, "hp"))
				var b2 = (b_4.get("hp") if b_4 is Dictionary else J.g(b_4, "hp"))
				L_GameRuns.act("siphon")
				J.fcall(eq_1, [(J.n(b2) - J.n((b_4.get("hp") if b_4 is Dictionary else J.g(b_4, "hp")))), J.m_round(((J.n(a2) - J.n((a_7.get("hp") if a_7 is Dictionary else J.g(a_7, "hp")))) * 0.5))])
			var _f36 = func():
				J.fcall(wear_1, ["w2"])
				var t_1 = J.fcall(foe_1, [{"hp": 1000000.0, "atk": 100.0}])
				J.fcall(arena_1, [[t_1]])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("strike")
				J.fcall(eq_1, [(1000000.0 - J.n((t_1.get("hp") if t_1 is Dictionary else J.g(t_1, "hp")))), J.add(J.fcall(H_1, [(J.n(L_GamePlayer.pAtk()) * J.n(L_GameData.pierceMul(L_GamePlayer.strPen())))]), J.m_round(((100.0 * 0.2) * (1.0 - J.n(J.gi((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), 0.0))))))])
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor", null)
				J.fcall(wear_1, ["w9"])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 10.0)
				if t_1 is Dictionary: t_1["atk"] = 1.0
				else: J.sk(t_1, "atk", 1.0)
				L_GameRuns.act("strike")
				J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), ((10.0 - 1.0) + J.m_round((J.n(L_GamePlayer.pMax()) * 0.04)))])
			var _f37 = func():
				J.fcall(wear_1, ["u4"])
				J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 1.0}])]])
				J.fcall(fix_1, [0.5])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 0.0)
				L_GameRuns.act("strike")
				J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), 13.0])
				J.fcall(fresh_1, [])
				J.fcall(wear_1, ["w3"])
				J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 1.0}])]])
				J.fcall(fix_1, [0.5])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 0.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 10.0)
				L_GameRuns.act("strike")
				J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), 13.0])
				J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), (10.0 + J.m_round((J.n(L_GamePlayer.pMax()) * 0.05)))])
			var _f38 = func():
				J.fcall(wear_1, ["w8"])
				J.fcall(setLvl_1, [5.0])
				L_GameRuns.startRun(0.0)
				J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield"), J.m_round((J.n(L_GamePlayer.pMax()) * 0.25))])
			return J.fcall(J.get_global("steps"), [["Ruin adds 25% to all damage", _f34], ["Lifedrain and Chorus empower Soul Siphon", _f35], ["Thorns hurt attackers, Halo heals each turn", _f36], ["Soul Harvest and Censer restore on kills", _f37], ["Infernal starts every fight with a ward", _f38]])
		J.fcall(test_1, ["Uniques: Ruin adds 25% to all damage; Lifedrain and Chorus empower Soul Siphon; Thorns hurt attackers, Halo heals each turn (and 2 more)", _f33])
		var _f39 = func():
			var _f40 = func():
				var c_1 = J.fcall(corpse_1, [])
				var full = L_GameRuns.raiseCost(c_1)
				J.fcall(wear_1, ["u5"])
				J.fcall(eq_1, [L_GameRuns.raiseCost(c_1), J.m_ceil(J.div(J.n(full), 2.0))])
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor", null)
				J.fcall(wear_1, ["w6"])
				J.fcall(raiseScene_1, [[c_1], 5.0])
				J.fcall(fix_1, [0.0])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 99.0)
				L_GameRuns.tryRaise((c_1.get("id") if c_1 is Dictionary else J.g(c_1, "id")))
				J.fcall(eq_1, [J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "lvl"), 3.0])
			var _f41 = func():
				J.fcall(give_1, ["u0"])
				L_GamePlayer.checkTitles()
				J.fcall(ok_1, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "d_uq")])
			return J.fcall(J.get_global("steps"), [["Cheap Dead halves raise cost, Bind Souls raises two levels higher", _f40], ["holding one earns Touched by Legend", _f41]])
		J.fcall(test_1, ["Uniques: Cheap Dead halves raise cost, Bind Souls raises two levels higher; holding one earns Touched by Legend", _f39])
	J.fcall(_f25, [])
	var _f42 = func():
		var _d43 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d43.get("test") if _d43 is Dictionary else J.g(_d43, "test"))
		var ok_2 = (_d43.get("ok") if _d43 is Dictionary else J.g(_d43, "ok"))
		var eq_2 = (_d43.get("eq") if _d43 is Dictionary else J.g(_d43, "eq"))
		var _near_2 = (_d43.get("near") if _d43 is Dictionary else J.g(_d43, "near"))
		var _finite_2 = (_d43.get("finite") if _d43 is Dictionary else J.g(_d43, "finite"))
		var _fmt_2 = (_d43.get("fmt") if _d43 is Dictionary else J.g(_d43, "fmt"))
		var _BAD_TEXT_2 = (_d43.get("BAD_TEXT") if _d43 is Dictionary else J.g(_d43, "BAD_TEXT"))
		var _cleanHTML_2 = (_d43.get("cleanHTML") if _d43 is Dictionary else J.g(_d43, "cleanHTML"))
		var _mulberry32_2 = (_d43.get("mulberry32") if _d43 is Dictionary else J.g(_d43, "mulberry32"))
		var seed__2 = (_d43.get("seed") if _d43 is Dictionary else J.g(_d43, "seed"))
		var fix_2 = (_d43.get("fix") if _d43 is Dictionary else J.g(_d43, "fix"))
		var seq_2 = (_d43.get("seq") if _d43 is Dictionary else J.g(_d43, "seq"))
		var _H_2 = (_d43.get("H") if _d43 is Dictionary else J.g(_d43, "H"))
		var _fresh_2 = (_d43.get("fresh") if _d43 is Dictionary else J.g(_d43, "fresh"))
		var setLvl_2 = (_d43.get("setLvl") if _d43 is Dictionary else J.g(_d43, "setLvl"))
		var foe_2 = (_d43.get("foe") if _d43 is Dictionary else J.g(_d43, "foe"))
		var arena_2 = (_d43.get("arena") if _d43 is Dictionary else J.g(_d43, "arena"))
		var _mkMinion_2 = (_d43.get("mkMinion") if _d43 is Dictionary else J.g(_d43, "mkMinion"))
		var _corpse_2 = (_d43.get("corpse") if _d43 is Dictionary else J.g(_d43, "corpse"))
		var _raiseScene_2 = (_d43.get("raiseScene") if _d43 is Dictionary else J.g(_d43, "raiseScene"))
		var _wear_2 = (_d43.get("wear") if _d43 is Dictionary else J.g(_d43, "wear"))
		var give_2 = (_d43.get("give") if _d43 is Dictionary else J.g(_d43, "give"))
		var canon_2 = (_d43.get("canon") if _d43 is Dictionary else J.g(_d43, "canon"))
		var _firstDiff_2 = (_d43.get("firstDiff") if _d43 is Dictionary else J.g(_d43, "firstDiff"))
		var _renderAll_2 = (_d43.get("renderAll") if _d43 is Dictionary else J.g(_d43, "renderAll"))
		var _TABS_2 = (_d43.get("TABS") if _d43 is Dictionary else J.g(_d43, "TABS"))
		var _richState_2 = (_d43.get("richState") if _d43 is Dictionary else J.g(_d43, "richState"))
		var _invariants_2 = (_d43.get("invariants") if _d43 is Dictionary else J.g(_d43, "invariants"))
		var _NODE_2 = (_d43.get("NODE") if _d43 is Dictionary else J.g(_d43, "NODE"))
		var _bossFight_2 = (_d43.get("bossFight") if _d43 is Dictionary else J.g(_d43, "bossFight"))
		var _earn_2 = (_d43.get("earn") if _d43 is Dictionary else J.g(_d43, "earn"))
		var _eventScene_2 = (_d43.get("eventScene") if _d43 is Dictionary else J.g(_d43, "eventScene"))
		var _cursedRun_2 = (_d43.get("cursedRun") if _d43 is Dictionary else J.g(_d43, "cursedRun"))
		var _wonRoom_2 = (_d43.get("wonRoom") if _d43 is Dictionary else J.g(_d43, "wonRoom"))
		var _master_2 = (_d43.get("master") if _d43 is Dictionary else J.g(_d43, "master"))
		var _board_2 = (_d43.get("board") if _d43 is Dictionary else J.g(_d43, "board"))
		var _cdx_2 = (_d43.get("cdx") if _d43 is Dictionary else J.g(_d43, "cdx"))
		var _f44 = func():
			var _f45 = func():
				J.fcall(seed__2, [21.0])
				var _f46 = func(t_2 = null):
					var max_ = 0.0
					var sum = 0.0
					var _f47 = func(d_4 = null):
						return (J.eq((d_4.get("tier") if d_4 is Dictionary else J.g(d_4, "tier")), t_2) if J.t((not J.t((d_4.get("uq") if d_4 is Dictionary else J.g(d_4, "uq"))))) else (not J.t((d_4.get("uq") if d_4 is Dictionary else J.g(d_4, "uq")))))
					var id_1 = J.g(J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f47), "id")
					var i_4 = 0.0
					var _first48 = true
					while true:
						if not _first48:
							i_4 = J.n(i_4) + 1.0
							pass
						_first48 = false
						if not (J.lt(i_4, 2000.0)):
							break
						var r_5 = L_GameData.rollItem(id_1)
						var n_1 = ((float(r_5.size()) if r_5 is Array else J.length_(r_5)) if (r_5 is Array or r_5 is Dictionary or (r_5 and r_5 == r_5)) else 0.0)
						max_ = J.m_max_v([max_, n_1])
						sum = J.add(sum, n_1)
						pass
					return {"max": max_, "avg": J.div(J.n(sum), 2000.0)}
				var lines = _f46
				var c_2 = J.fcall(lines, [0.0])
				var u_1 = J.fcall(lines, [1.0])
				var r_6 = J.fcall(lines, [2.0])
				var e_1 = J.fcall(lines, [3.0])
				var l = J.fcall(lines, [4.0])
				J.fcall(eq_2, [(c_2.get("max") if c_2 is Dictionary else J.g(c_2, "max")), 1.0])
				J.fcall(eq_2, [(r_6.get("max") if r_6 is Dictionary else J.g(r_6, "max")), 2.0])
				J.fcall(eq_2, [(l.get("max") if l is Dictionary else J.g(l, "max")), 3.0])
				var _t49 = (J.lt((u_1.get("avg") if u_1 is Dictionary else J.g(u_1, "avg")), (r_6.get("avg") if r_6 is Dictionary else J.g(r_6, "avg"))) if J.t(J.lt((c_2.get("avg") if c_2 is Dictionary else J.g(c_2, "avg")), (u_1.get("avg") if u_1 is Dictionary else J.g(u_1, "avg")))) else J.lt((c_2.get("avg") if c_2 is Dictionary else J.g(c_2, "avg")), (u_1.get("avg") if u_1 is Dictionary else J.g(u_1, "avg"))))
				J.fcall(ok_2, [(J.lt((e_1.get("avg") if e_1 is Dictionary else J.g(e_1, "avg")), (l.get("avg") if l is Dictionary else J.g(l, "avg"))) if J.t((J.lt((r_6.get("avg") if r_6 is Dictionary else J.g(r_6, "avg")), (e_1.get("avg") if e_1 is Dictionary else J.g(e_1, "avg"))) if (_t49 is Array or _t49 is Dictionary or (_t49 and _t49 == _t49)) else _t49)) else (J.lt((r_6.get("avg") if r_6 is Dictionary else J.g(r_6, "avg")), (e_1.get("avg") if e_1 is Dictionary else J.g(e_1, "avg"))) if (_t49 is Array or _t49 is Dictionary or (_t49 and _t49 == _t49)) else _t49)), "average lines rise with tier"])
				J.fcall(eq_2, [L_GameData.rollItem("u0"), null])
				J.fcall(eq_2, [L_GameData.rollItem("w12"), null])
				J.fcall(eq_2, [L_GameData.rollItem("nope"), null])
			var _f50 = func():
				J.fcall(seed__2, [5.0])
				var lo = [null]
				lo[0] = 0.0
				var hi = [null]
				hi[0] = 0.0
				var i_5 = 0.0
				var _first51 = true
				while true:
					if not _first51:
						i_5 = J.n(i_5) + 1.0
						pass
					_first51 = false
					if not (J.lt(i_5, 500.0)):
						break
					var r_7 = L_GameData.rollItem("4-wa", true)
					J.fcall(ok_2, [((float(r_7.size()) if r_7 is Array else J.length_(r_7)) >= 1.0)])
					var _f52 = func(x_4 = null):
						return (x_4[0] if x_4 is Array and x_4.size() > 0 else J.gi(x_4, 0.0))
					J.fcall(eq_2, [J.g(J.new_obj("Set", [J.mc_map(r_7, _f52)]), "size"), (float(r_7.size()) if r_7 is Array else J.length_(r_7))])
					var _f53 = func(x_5 = null):
						J.fcall(ok_2, [(J.gi(L_GameData.STATL, (x_5[0] if x_5 is Array and x_5.size() > 0 else J.gi(x_5, 0.0))) if J.t(J.gi(L_GameData.ROLL_KEYS, (x_5[0] if x_5 is Array and x_5.size() > 0 else J.gi(x_5, 0.0)))) else J.gi(L_GameData.ROLL_KEYS, (x_5[0] if x_5 is Array and x_5.size() > 0 else J.gi(x_5, 0.0)))), (x_5[0] if x_5 is Array and x_5.size() > 0 else J.gi(x_5, 0.0))])
						J.fcall(ok_2, [(J.call_static("Number", "isInteger", [(x_5[1] if x_5 is Array and x_5.size() > 1 else J.gi(x_5, 1.0))]) if J.t(J.ge((x_5[1] if x_5 is Array and x_5.size() > 1 else J.gi(x_5, 1.0)), 1.0)) else J.ge((x_5[1] if x_5 is Array and x_5.size() > 1 else J.gi(x_5, 1.0)), 1.0))])
					J.mc_forEach(r_7, _f53)
					pass
				var i_6 = 0.0
				var _first54 = true
				while true:
					if not _first54:
						i_6 = J.n(i_6) + 1.0
						pass
					_first54 = false
					if not (J.lt(i_6, 500.0)):
						break
					var _t55 = L_GameData.rollItem("0-wa", true)
					var _f56 = func(x_6 = null):
						lo[0] = J.add(lo[0], J.div(J.n((x_6[1] if x_6 is Array and x_6.size() > 1 else J.gi(x_6, 1.0))), J.n(J.gi(L_GameData.ROLL_KEYS, (x_6[0] if x_6 is Array and x_6.size() > 0 else J.gi(x_6, 0.0))))))
						return lo[0]
					J.mc_forEach((_t55 if (_t55 is Array or _t55 is Dictionary or (_t55 and _t55 == _t55)) else []), _f56)
					var _t57 = L_GameData.rollItem("5-wa", true)
					var _f58 = func(x_7 = null):
						hi[0] = J.add(hi[0], J.div(J.n((x_7[1] if x_7 is Array and x_7.size() > 1 else J.gi(x_7, 1.0))), J.n(J.gi(L_GameData.ROLL_KEYS, (x_7[0] if x_7 is Array and x_7.size() > 0 else J.gi(x_7, 0.0))))))
						return hi[0]
					J.mc_forEach((_t57 if (_t57 is Array or _t57 is Dictionary or (_t57 and _t57 == _t57)) else []), _f58)
					pass
				J.fcall(ok_2, [J.gt(hi[0], (J.n(lo[0]) * 5.0)), "set 5 rolls far higher than set 0"])
			var _f59 = func():
				var _o60 = L_GameData.S
				var _t61 = J.n((_o60.get("uid") if _o60 is Dictionary else J.g(_o60, "uid")))
				if _o60 is Dictionary: _o60["uid"] = _t61 + 1.0
				else: J.sk(_o60, "uid", _t61 + 1.0)
				var it = {"u": (_t61 + 1.0), "id": "0-wa", "ro": [["strength", 5.0], ["hp", 40.0]]}
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon", it)
				J.fcall(eq_2, [L_GameData.A("strength"), 9.0])
				J.fcall(eq_2, [J.fcall(L_GameData.G, ["hp"]), 40.0])
				J.fcall(eq_2, [L_GameData.itStat(it, "atk"), J.g(J.g(J.gi(L_GameData.ITEM, "0-wa"), "stats"), "atk")])
				var plain = L_GamePlayer.gearBonus({"eq": {"weapon": {"id": "0-wa"}}})
				var rolled = L_GamePlayer.gearBonus({"eq": {"weapon": it}})
				J.fcall(eq_2, [(rolled.get("atk") if rolled is Dictionary else J.g(rolled, "atk")), J.add((plain.get("atk") if plain is Dictionary else J.g(plain, "atk")), 10.0)])
				J.fcall(eq_2, [(rolled.get("hp") if rolled is Dictionary else J.g(rolled, "hp")), J.add((plain.get("hp") if plain is Dictionary else J.g(plain, "hp")), 40.0)])
			var _f62 = func():
				J.fcall(fix_2, [0.0])
				var it_1 = L_GameRuns.addItem("2-wa")
				J.fcall(ok_2, [(J.eq(J.length_((it_1.get("ro") if it_1 is Dictionary else J.g(it_1, "ro"))), 2.0) if J.t((it_1.get("ro") if it_1 is Dictionary else J.g(it_1, "ro"))) else (it_1.get("ro") if it_1 is Dictionary else J.g(it_1, "ro"))), "rolled 2 lines"])
				J.fcall(eq_2, [L_GameSkillsMarket.sellValue(it_1), J.m_round((J.n(L_GameSkillsMarket.sellPrice(J.gi(L_GameData.ITEM, "2-wa"))) * 1.5))])
				J.fcall(eq_2, [L_GameGateRules.sellItem((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u"))), J.m_round((50.0 * 1.5))])
				var plain_1 = L_GameRuns.addItem("2-wa", null)
				J.fcall(eq_2, [(plain_1.get("ro") if plain_1 is Dictionary else J.g(plain_1, "ro")), null])
				J.fcall(eq_2, [L_GameSkillsMarket.sellValue(plain_1), 50.0])
			return J.fcall(J.get_global("steps"), [["rarer tiers roll more bonus lines, uniques never roll", _f45], ["lines use real stats, never repeat a stat, and grow with the gate set", _f50], ["bonus lines count for you and for gear-bearers", _f59], ["found and forged gear rolls; each line adds a quarter to the sell price", _f62]])
		J.fcall(test_2, ["Rolls: rarer tiers roll more bonus lines, uniques never roll; lines use real stats, never repeat a stat, and grow with the gate set (and 2 more)", _f44])
		var _f63 = func():
			var _f64 = func():
				J.fcall(seed__2, [8.0])
				J.fcall(setLvl_2, [30.0])
				var st = L_GameSkillsMarket.shopStock()
				var _f65 = func(x_8 = null):
					return (x_8.get("ro") if x_8 is Dictionary else J.g(x_8, "ro"))
				var _t66 = J.mc_find(st, _f65)
				var s = (_t66 if (_t66 is Array or _t66 is Dictionary or (_t66 and _t66 == _t66)) else (st[0] if st is Array and st.size() > 0 else J.gi(st, 0.0)))
				if s is Dictionary: s["ro"] = ((s.get("ro") if s is Dictionary else J.g(s, "ro")) if J.t((s.get("ro") if s is Dictionary else J.g(s, "ro"))) else [["will", 3.0]])
				else: J.sk(s, "ro", ((s.get("ro") if s is Dictionary else J.g(s, "ro")) if J.t((s.get("ro") if s is Dictionary else J.g(s, "ro"))) else [["will", 3.0]]))
				J.sk_acc(L_GameData.S, "gold", 1000000.0)
				J.fcall(ok_2, [L_GameSkillsMarket.buyStock(J.mc_indexOf(st, s))])
				J.fcall(eq_2, [J.fcall(canon_2, [J.g(J.gi((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), (J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))) - 1.0)), "ro")]), J.fcall(canon_2, [(s.get("ro") if s is Dictionary else J.g(s, "ro"))])])
			var _f67 = func():
				var it_2 = J.fcall(give_2, ["3-ab"])
				J.sk_acc(L_GameData.S, "gold", 1000.0)
				var c_3 = L_GameRuns.reforgeCost(it_2)
				J.fcall(eq_2, [c_3, J.m_round((480.0 * J.n(L_GameData.REFORGE_COST)))])
				J.fcall(ok_2, [L_GameRuns.reforge((it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u")))])
				J.fcall(eq_2, [J.g(L_GameData.S, "gold"), (1000.0 - J.n(c_3))])
				J.fcall(ok_2, [((J.length_((it_2.get("ro") if it_2 is Dictionary else J.g(it_2, "ro"))) >= 1.0) if J.t((it_2.get("ro") if it_2 is Dictionary else J.g(it_2, "ro"))) else (it_2.get("ro") if it_2 is Dictionary else J.g(it_2, "ro")))])
				J.fcall(eq_2, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "reforged"), 1.0])
				J.sk_acc(L_GameData.S, "gold", 0.0)
				J.fcall(ok_2, [(not J.t(L_GameRuns.reforge((it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u"))))), "too poor"])
				J.sk_acc(L_GameData.S, "gold", 10000.0)
				var u_2 = J.fcall(give_2, ["u0"])
				J.fcall(ok_2, [(not J.t(L_GameRuns.reforge((u_2.get("u") if u_2 is Dictionary else J.g(u_2, "u")))))])
				J.fcall(ok_2, [(not J.t(L_GameRuns.reforge(999.0)))])
				var _o68 = L_GameData.S
				var _t69 = J.n((_o68.get("uid") if _o68 is Dictionary else J.g(_o68, "uid")))
				if _o68 is Dictionary: _o68["uid"] = _t69 + 1.0
				else: J.sk(_o68, "uid", _t69 + 1.0)
				var w = {"u": (_t69 + 1.0), "id": "3-aa"}
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor", w)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				J.fcall(seq_2, [[0.1, 0.1, 0.1, 0.1, 0.0, 0.5, 0.1, 0.0], 0.5])
				J.fcall(ok_2, [L_GameRuns.reforge((w.get("u") if w is Dictionary else J.g(w, "u"))), "equipped gear can be reforged"])
				J.fcall(ok_2, [J.le(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), L_GamePlayer.pMax())])
				J.fcall(arena_2, [[J.fcall(foe_2, [])]])
				J.fcall(ok_2, [(not J.t(L_GameRuns.reforge((it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u"))))), "not in battle"])
			var _f70 = func():
				var g = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 3.0}, "inv": [{"u": 1.0, "id": "0-wa", "ro": [["atk", 3.0], ["fly", 9.0], ["hp", (-2.0)], ["hp", "x"], ["crit", 2.6], ["will", 1.0], ["mana", 4.0]]}, {"u": 2.0, "id": "u0", "ro": [["atk", 5.0]]}, {"u": 3.0, "id": "0-ta", "ro": "junk"}], "shop": {"day": 1.0, "g": 0.0, "stock": [{"id": "0-wa", "ro": [["bogus", 1.0]]}]}})
				J.fcall(eq_2, [J.fcall(canon_2, [J.g(J.gi((g.get("inv") if g is Dictionary else J.g(g, "inv")), 0.0), "ro")]), J.fcall(canon_2, [[["atk", 3.0], ["crit", 3.0], ["will", 1.0]]])])
				J.fcall(eq_2, [J.g(J.gi((g.get("inv") if g is Dictionary else J.g(g, "inv")), 1.0), "ro"), null, "uniques never keep rolls"])
				J.fcall(eq_2, [J.g(J.gi((g.get("inv") if g is Dictionary else J.g(g, "inv")), 2.0), "ro"), null])
				J.fcall(eq_2, [J.g(J.gi(J.g((g.get("shop") if g is Dictionary else J.g(g, "shop")), "stock"), 0.0), "ro"), null])
			var _f71 = func():
				var _o72 = L_GameData.S
				var _t73 = J.n((_o72.get("uid") if _o72 is Dictionary else J.g(_o72, "uid")))
				if _o72 is Dictionary: _o72["uid"] = _t73 + 1.0
				else: J.sk(_o72, "uid", _t73 + 1.0)
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon", {"u": (_t73 + 1.0), "id": "0-wa"})
				var b_5 = J.fcall(give_2, ["1-wa"])
				if b_5 is Dictionary: b_5["ro"] = [["will", 2.0]]
				else: J.sk(b_5, "ro", [["will", 2.0]])
				var h_1 = LT_GameTests.shown(L_UiPanels.cmpHTML(b_5))
				var _t74 = J.mc_test(_RE1, h_1)
				J.fcall(ok_2, [(J.mc_test(_RE2, h_1) if (_t74 is Array or _t74 is Dictionary or (_t74 and _t74 == _t74)) else _t74)])
				J.fcall(ok_2, [(not J.mc_test(_RE3, h_1))])
				var c_4 = J.fcall(give_2, ["0-wb"])
				J.fcall(ok_2, [J.mc_test(_RE3, LT_GameTests.shown(L_UiPanels.cmpHTML(c_4))), "losing Strike shows in red"])
				J.fcall(eq_2, [LT_GameTests.shown(L_UiPanels.cmpHTML(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon"))), ""])
				J.fcall(ok_2, [J.mc_test(_RE4, LT_GameTests.shown(L_UiPanels.cmpHTML(J.fcall(give_2, ["0-aa"]))))])
			return J.fcall(J.get_global("steps"), [["the merchant shows the rolls you will get", _f64], ["reforging re-rolls for gold, always leaves a line, only in town and never on uniques", _f67], ["damaged rolls in a save are cleaned up", _f70], ["the bag compares each piece with what you wear", _f71]])
		J.fcall(test_2, ["Rolls: the merchant shows the rolls you will get; reforging re-rolls for gold, always leaves a line, only in town and never on uniques (and 2 more)", _f63])
	J.fcall(_f42, [])
	var _f75 = func():
		var _d76 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d76.get("test") if _d76 is Dictionary else J.g(_d76, "test"))
		var ok_3 = (_d76.get("ok") if _d76 is Dictionary else J.g(_d76, "ok"))
		var eq_3 = (_d76.get("eq") if _d76 is Dictionary else J.g(_d76, "eq"))
		var _near_3 = (_d76.get("near") if _d76 is Dictionary else J.g(_d76, "near"))
		var _finite_3 = (_d76.get("finite") if _d76 is Dictionary else J.g(_d76, "finite"))
		var _fmt_3 = (_d76.get("fmt") if _d76 is Dictionary else J.g(_d76, "fmt"))
		var _BAD_TEXT_3 = (_d76.get("BAD_TEXT") if _d76 is Dictionary else J.g(_d76, "BAD_TEXT"))
		var _cleanHTML_3 = (_d76.get("cleanHTML") if _d76 is Dictionary else J.g(_d76, "cleanHTML"))
		var _mulberry32_3 = (_d76.get("mulberry32") if _d76 is Dictionary else J.g(_d76, "mulberry32"))
		var _seed__3 = (_d76.get("seed") if _d76 is Dictionary else J.g(_d76, "seed"))
		var fix_3 = (_d76.get("fix") if _d76 is Dictionary else J.g(_d76, "fix"))
		var _seq_3 = (_d76.get("seq") if _d76 is Dictionary else J.g(_d76, "seq"))
		var _H_3 = (_d76.get("H") if _d76 is Dictionary else J.g(_d76, "H"))
		var _fresh_3 = (_d76.get("fresh") if _d76 is Dictionary else J.g(_d76, "fresh"))
		var _setLvl_3 = (_d76.get("setLvl") if _d76 is Dictionary else J.g(_d76, "setLvl"))
		var foe_3 = (_d76.get("foe") if _d76 is Dictionary else J.g(_d76, "foe"))
		var arena_3 = (_d76.get("arena") if _d76 is Dictionary else J.g(_d76, "arena"))
		var _mkMinion_3 = (_d76.get("mkMinion") if _d76 is Dictionary else J.g(_d76, "mkMinion"))
		var _corpse_3 = (_d76.get("corpse") if _d76 is Dictionary else J.g(_d76, "corpse"))
		var _raiseScene_3 = (_d76.get("raiseScene") if _d76 is Dictionary else J.g(_d76, "raiseScene"))
		var _wear_3 = (_d76.get("wear") if _d76 is Dictionary else J.g(_d76, "wear"))
		var give_3 = (_d76.get("give") if _d76 is Dictionary else J.g(_d76, "give"))
		var _canon_3 = (_d76.get("canon") if _d76 is Dictionary else J.g(_d76, "canon"))
		var _firstDiff_3 = (_d76.get("firstDiff") if _d76 is Dictionary else J.g(_d76, "firstDiff"))
		var renderAll_3 = (_d76.get("renderAll") if _d76 is Dictionary else J.g(_d76, "renderAll"))
		var _TABS_3 = (_d76.get("TABS") if _d76 is Dictionary else J.g(_d76, "TABS"))
		var richState_3 = (_d76.get("richState") if _d76 is Dictionary else J.g(_d76, "richState"))
		var _invariants_3 = (_d76.get("invariants") if _d76 is Dictionary else J.g(_d76, "invariants"))
		var _NODE_3 = (_d76.get("NODE") if _d76 is Dictionary else J.g(_d76, "NODE"))
		var _bossFight_3 = (_d76.get("bossFight") if _d76 is Dictionary else J.g(_d76, "bossFight"))
		var _earn_3 = (_d76.get("earn") if _d76 is Dictionary else J.g(_d76, "earn"))
		var _eventScene_3 = (_d76.get("eventScene") if _d76 is Dictionary else J.g(_d76, "eventScene"))
		var _cursedRun_3 = (_d76.get("cursedRun") if _d76 is Dictionary else J.g(_d76, "cursedRun"))
		var _wonRoom_3 = (_d76.get("wonRoom") if _d76 is Dictionary else J.g(_d76, "wonRoom"))
		var _master_3 = (_d76.get("master") if _d76 is Dictionary else J.g(_d76, "master"))
		var _board_3 = (_d76.get("board") if _d76 is Dictionary else J.g(_d76, "board"))
		var _cdx_3 = (_d76.get("cdx") if _d76 is Dictionary else J.g(_d76, "cdx"))
		var _f77 = func():
			var _f78 = func():
				var a_8 = J.fcall(give_3, ["0-ta"])
				var b_6 = J.fcall(give_3, ["3-wa"])
				var c_5 = J.fcall(give_3, ["1-aa"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["sort"] = "tier"
				else: J.sk(L_UiIcons.ui, "sort", "tier")
				var _f79 = func(x_9 = null):
					return (x_9.get("u") if x_9 is Dictionary else J.g(x_9, "u"))
				J.fcall(eq_3, [J.mc_join(J.mc_map(L_UiHero.sortedBag(), _f79)), J.mc_join([(b_6.get("u") if b_6 is Dictionary else J.g(b_6, "u")), (c_5.get("u") if c_5 is Dictionary else J.g(c_5, "u")), (a_8.get("u") if a_8 is Dictionary else J.g(a_8, "u"))])])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["sort"] = "slot"
				else: J.sk(L_UiIcons.ui, "sort", "slot")
				var _f80 = func(x_10 = null):
					return (x_10.get("u") if x_10 is Dictionary else J.g(x_10, "u"))
				J.fcall(eq_3, [J.mc_join(J.mc_map(L_UiHero.sortedBag(), _f80)), J.mc_join([(b_6.get("u") if b_6 is Dictionary else J.g(b_6, "u")), (c_5.get("u") if c_5 is Dictionary else J.g(c_5, "u")), (a_8.get("u") if a_8 is Dictionary else J.g(a_8, "u"))])])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["sort"] = "new"
				else: J.sk(L_UiIcons.ui, "sort", "new")
				J.fcall(eq_3, [J.g(J.gi(L_UiHero.sortedBag(), 0.0), "u"), (c_5.get("u") if c_5 is Dictionary else J.g(c_5, "u"))])
				J.mc_sort(L_UiInput.ACTIONS, "bogus")
				J.fcall(eq_3, [(L_UiIcons.ui.get("sort") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "sort")), "tier"])
			var _f81 = func():
				J.fcall(give_3, ["0-wa"])
				J.fcall(give_3, ["1-aa"])
				var keep = J.fcall(give_3, ["2-wa"])
				var u_3 = J.fcall(give_3, ["u0"])
				var _o82 = L_GameData.S
				var _t83 = J.n((_o82.get("uid") if _o82 is Dictionary else J.g(_o82, "uid")))
				if _o82 is Dictionary: _o82["uid"] = _t83 + 1.0
				else: J.sk(_o82, "uid", _t83 + 1.0)
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon", {"u": (_t83 + 1.0), "id": "0-wb"})
				J.mcall(L_UiInput.ACTIONS, "junk", [])
				J.fcall(eq_3, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 4.0, "asks first"])
				J.mcall(L_UiInput.ACTIONS, "junk", [])
				var _f84 = func(x_11 = null):
					return (x_11.get("u") if x_11 is Dictionary else J.g(x_11, "u"))
				J.fcall(eq_3, [J.mc_join(J.mc_sort(J.mc_map((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f84))), J.mc_join(J.mc_sort([(keep.get("u") if keep is Dictionary else J.g(keep, "u")), (u_3.get("u") if u_3 is Dictionary else J.g(u_3, "u"))]))])
				J.fcall(eq_3, [J.g(L_GameData.S, "gold"), J.add(L_GameSkillsMarket.sellPrice(J.gi(L_GameData.ITEM, "0-wa")), L_GameSkillsMarket.sellPrice(J.gi(L_GameData.ITEM, "1-aa")))])
				J.fcall(ok_3, [J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon"), "worn gear is safe"])
				J.fcall(ok_3, [J.mc_test(_RE5, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))])
				J.fcall(arena_3, [[J.fcall(foe_3, [])]])
				J.fcall(eq_3, [L_GameGateRules.sellJunk(), null])
			var _f85 = func():
				var it_3 = J.fcall(give_3, ["2-wa"])
				if it_3 is Dictionary: it_3["ro"] = [["will", 3.0]]
				else: J.sk(it_3, "ro", [["will", 3.0]])
				J.fcall(give_3, ["0-ta"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
				else: J.sk(L_UiIcons.ui, "tab", "gear")
				var h_2 = J.fcall(renderAll_3, ["gear tab"])
				J.fcall(ok_3, [LT_GameTests.says(h_2, ["Rat-Tooth Charm", "+8"])])
			return J.fcall(J.get_global("steps"), [["sorts best first, by slot, or newest", _f78], ["selling junk sells only Common and Uncommon pieces from the bag, after asking", _f81], ["the gear tab shows tools, rolls and comparisons", _f85]])
		J.fcall(test_3, ["Bag: sorts best first, by slot, or newest; selling junk sells only Common and Uncommon pieces from the bag, after asking; the gear tab shows tools, rolls and comparisons", _f77])
		var _f90 = func():
			J.fcall(richState_3, [])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0})
			if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "volatile"}
			else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 0.0, "id": "volatile"})
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
			else: J.sk(L_GameData.S, "watches", 3.0)
			L_GameRuns.startRun(0.0)
			L_GameGateRules.addDot((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "bleed", 5.0, 2.0)
			L_GameGateRules.addDot(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "poison", 4.0, 3.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "bless", true)
			var h_3 = J.fcall(renderAll_3, ["battle with effects"])
			var _t91 = J.mc_test(_RE12, h_3)
			var _t92 = (J.mc_test(_RE13, h_3) if (_t91 is Array or _t91 is Dictionary or (_t91 and _t91 == _t91)) else _t91)
			var _t93 = (J.mc_test(_RE14, h_3) if (_t92 is Array or _t92 is Dictionary or (_t92 and _t92 == _t92)) else _t92)
			var _t94 = (J.mc_test(_RE15, h_3) if (_t93 is Array or _t93 is Dictionary or (_t93 and _t93 == _t93)) else _t93)
			var _t95 = (J.mc_test(_RE16, h_3) if (_t94 is Array or _t94 is Dictionary or (_t94 and _t94 == _t94)) else _t94)
			J.fcall(ok_3, [(J.mc_test(_RE17, h_3) if (_t95 is Array or _t95 is Dictionary or (_t95 and _t95 == _t95)) else _t95)])
			var _f96 = func(e_2 = null):
				if e_2 is Dictionary: e_2["hp"] = 0.0
				else: J.sk(e_2, "hp", 0.0)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f96)
			L_GameRuns.checkDeaths()
			J.fcall(fix_3, [0.99])
			L_GameRuns.roomWon()
			for id_2 in J.iter(J.call_static("Object", "keys", [L_GameGateRules.EVENTS])):
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event", J.call_static("Object", "assign", [{"id": id_2}, ({"pot": "mp", "price": 9.0} if (id_2 is String and id_2 == "pedlar") else {})]))
				var x_12 = J.fcall(renderAll_3, [("event " + J.s(id_2))])
				J.fcall(ok_3, [J.mc_includes(x_12, J.g(J.gi(L_GameGateRules.EVENTS, id_2), "name")) and J.mc_test(_RE18, x_12), id_2])
				pass
			J.mcall(L_UiInput.ACTIONS, "event", ["pass"])
			J.fcall(ok_3, [(not J.mc_test(_RE18, J.fcall(renderAll_3, ["after the event"])))])
		J.fcall(test_3, ["UI: events, curses and status effects render", _f90])
	J.fcall(_f75, [])
	var _f97 = func():
		var _d98 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d98.get("test") if _d98 is Dictionary else J.g(_d98, "test"))
		var ok_4 = (_d98.get("ok") if _d98 is Dictionary else J.g(_d98, "ok"))
		var eq_4 = (_d98.get("eq") if _d98 is Dictionary else J.g(_d98, "eq"))
		var near_4 = (_d98.get("near") if _d98 is Dictionary else J.g(_d98, "near"))
		var _finite_4 = (_d98.get("finite") if _d98 is Dictionary else J.g(_d98, "finite"))
		var _fmt_4 = (_d98.get("fmt") if _d98 is Dictionary else J.g(_d98, "fmt"))
		var _BAD_TEXT_4 = (_d98.get("BAD_TEXT") if _d98 is Dictionary else J.g(_d98, "BAD_TEXT"))
		var _cleanHTML_4 = (_d98.get("cleanHTML") if _d98 is Dictionary else J.g(_d98, "cleanHTML"))
		var _mulberry32_4 = (_d98.get("mulberry32") if _d98 is Dictionary else J.g(_d98, "mulberry32"))
		var _seed__4 = (_d98.get("seed") if _d98 is Dictionary else J.g(_d98, "seed"))
		var _fix_4 = (_d98.get("fix") if _d98 is Dictionary else J.g(_d98, "fix"))
		var _seq_4 = (_d98.get("seq") if _d98 is Dictionary else J.g(_d98, "seq"))
		var _H_4 = (_d98.get("H") if _d98 is Dictionary else J.g(_d98, "H"))
		var fresh_4 = (_d98.get("fresh") if _d98 is Dictionary else J.g(_d98, "fresh"))
		var _setLvl_4 = (_d98.get("setLvl") if _d98 is Dictionary else J.g(_d98, "setLvl"))
		var foe_4 = (_d98.get("foe") if _d98 is Dictionary else J.g(_d98, "foe"))
		var arena_4 = (_d98.get("arena") if _d98 is Dictionary else J.g(_d98, "arena"))
		var _mkMinion_4 = (_d98.get("mkMinion") if _d98 is Dictionary else J.g(_d98, "mkMinion"))
		var _corpse_4 = (_d98.get("corpse") if _d98 is Dictionary else J.g(_d98, "corpse"))
		var _raiseScene_4 = (_d98.get("raiseScene") if _d98 is Dictionary else J.g(_d98, "raiseScene"))
		var wear_4 = (_d98.get("wear") if _d98 is Dictionary else J.g(_d98, "wear"))
		var give_4 = (_d98.get("give") if _d98 is Dictionary else J.g(_d98, "give"))
		var _canon_4 = (_d98.get("canon") if _d98 is Dictionary else J.g(_d98, "canon"))
		var _firstDiff_4 = (_d98.get("firstDiff") if _d98 is Dictionary else J.g(_d98, "firstDiff"))
		var renderAll_4 = (_d98.get("renderAll") if _d98 is Dictionary else J.g(_d98, "renderAll"))
		var _TABS_4 = (_d98.get("TABS") if _d98 is Dictionary else J.g(_d98, "TABS"))
		var _richState_4 = (_d98.get("richState") if _d98 is Dictionary else J.g(_d98, "richState"))
		var _invariants_4 = (_d98.get("invariants") if _d98 is Dictionary else J.g(_d98, "invariants"))
		var _NODE_4 = (_d98.get("NODE") if _d98 is Dictionary else J.g(_d98, "NODE"))
		var _bossFight_4 = (_d98.get("bossFight") if _d98 is Dictionary else J.g(_d98, "bossFight"))
		var _earn_4 = (_d98.get("earn") if _d98 is Dictionary else J.g(_d98, "earn"))
		var _eventScene_4 = (_d98.get("eventScene") if _d98 is Dictionary else J.g(_d98, "eventScene"))
		var _cursedRun_4 = (_d98.get("cursedRun") if _d98 is Dictionary else J.g(_d98, "cursedRun"))
		var _wonRoom_4 = (_d98.get("wonRoom") if _d98 is Dictionary else J.g(_d98, "wonRoom"))
		var _master_4 = (_d98.get("master") if _d98 is Dictionary else J.g(_d98, "master"))
		var _board_4 = (_d98.get("board") if _d98 is Dictionary else J.g(_d98, "board"))
		var _cdx_4 = (_d98.get("cdx") if _d98 is Dictionary else J.g(_d98, "cdx"))
		var _f99 = func():
			var _f100 = func():
				var h_4 = L_GamePlayer.pMax()
				J.fcall(wear_4, ["0-wa"])
				J.fcall(eq_4, [L_GameGateRules.setCount(0.0), 1.0])
				J.fcall(eq_4, [L_GamePlayer.pMax(), h_4])
				J.fcall(wear_4, ["0-aa"])
				J.fcall(eq_4, [L_GameGateRules.setCount(0.0), 2.0])
				J.fcall(eq_4, [J.fcall(L_GameData.G, ["hp"]), J.add(J.g(J.g(J.gi(L_GameData.ITEM, "0-aa"), "stats"), "hp"), 15.0), "2-piece +15 HP"])
				J.fcall(wear_4, ["0-ta"])
				J.fcall(eq_4, [L_GameGateRules.setCount(0.0), 3.0])
				J.fcall(eq_4, [L_GameFaithStory.xb("goldp"), 10.0, "3-piece +10% gold"])
				var _o101 = L_GameData.S
				var _t102 = J.n((_o101.get("uid") if _o101 is Dictionary else J.g(_o101, "uid")))
				if _o101 is Dictionary: _o101["uid"] = _t102 + 1.0
				else: J.sk(_o101, "uid", _t102 + 1.0)
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic", {"u": (_t102 + 1.0), "id": "1-ta"})
				J.fcall(eq_4, [L_GameGateRules.setCount(0.0), 2.0])
				J.fcall(eq_4, [L_GameFaithStory.xb("goldp"), 0.0])
			var _f103 = func():
				J.fcall(wear_4, ["5-wa"])
				J.fcall(wear_4, ["u5"])
				J.fcall(eq_4, [L_GameGateRules.setCount(5.0), 2.0])
				J.fcall(eq_4, [J.fcall(L_GameData.G, ["mpow"]), J.add(J.g(J.g((L_GameData.ITEM.get("u5") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u5")), "stats"), "mpow"), 8.0)])
				J.fcall(wear_4, ["w10"])
				J.fcall(eq_4, [L_GameGateRules.setCount(5.0), 2.0])
				var _o104 = L_GameData.S
				var _t105 = J.n((_o104.get("uid") if _o104 is Dictionary else J.g(_o104, "uid")))
				if _o104 is Dictionary: _o104["uid"] = _t105 + 1.0
				else: J.sk(_o104, "uid", _t105 + 1.0)
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor", {"u": (_t105 + 1.0), "id": "w2"})
				J.fcall(eq_4, [L_GameGateRules.setCount(5.0), 1.0])
			var _f106 = func():
				J.fcall(arena_4, [[J.fcall(foe_4, [])], 2.0])
				var m_1 = L_GameData.dmgMul()
				J.fcall(wear_4, ["2-wa"])
				J.fcall(wear_4, ["2-aa"])
				J.fcall(wear_4, ["2-tc"])
				J.fcall(near_4, [L_GameData.dmgMul(), (J.n(m_1) * 1.05), 1.0e-9])
				J.fcall(fresh_4, [])
				J.fcall(wear_4, ["4-wa"])
				J.fcall(wear_4, ["4-aa"])
				J.fcall(wear_4, ["4-tc"])
				J.fcall(arena_4, [[J.fcall(foe_4, [])], 4.0])
				var P__3 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P__3.get("stats") if P__3 is Dictionary else J.g(P__3, "stats")), "constitution", 500.0)
				if P__3 is Dictionary: P__3["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__3, "hp", L_GamePlayer.pMax())
				var hp = (P__3.get("hp") if P__3 is Dictionary else J.g(P__3, "hp"))
				L_GameRuns.hurtAlly(P__3, 100.0)
				J.fcall(eq_4, [(J.n(hp) - J.n((P__3.get("hp") if P__3 is Dictionary else J.g(P__3, "hp")))), (95.0 - J.n(L_GamePlayer.CON_DR_CAP)), "set 5% plus the capped Constitution part"])
			var _f107 = func():
				J.fcall(wear_4, ["3-wa"])
				J.fcall(wear_4, ["3-aa"])
				var it_4 = J.fcall(give_4, ["3-ta"])
				var h_5 = LT_GameTests.shown(L_UiPanels.itemCard(it_4, ""))
				J.fcall(ok_4, [J.mc_test(_RE19, h_5)])
				J.fcall(ok_4, [(not J.mc_test(_RE21, h_5))])
				var t_3 = LT_GameTests.shown(L_UiPanels.itemCard({"u": 1.0, "id": "w1"}, ""))
				var _t108 = (not J.mc_test(_RE22, t_3))
				J.fcall(ok_4, [((not J.mc_test(_RE23, t_3)) if (_t108 is Array or _t108 is Dictionary or (_t108 and _t108 == _t108)) else _t108), "tower uniques join no gate set"])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
				else: J.sk(L_UiIcons.ui, "tab", "gear")
				J.fcall(ok_4, [LT_GameTests.says(J.fcall(renderAll_4, ["equipment"]), ["Choir of Bones set", "2: +3 Will"])])
			return J.fcall(J.get_global("steps"), [["two and three pieces of one gate set give their bonuses", _f100], ["a gate unique counts toward its set, Tower gear never does", _f103], ["percent bonuses really apply", _f106], ["items show their set and which bonuses are active", _f107]])
		J.fcall(test_4, ["Sets: two and three pieces of one gate set give their bonuses; a gate unique counts toward its set, Tower gear never does (and 2 more)", _f99])
	J.fcall(_f97, [])
	var _f109 = func():
		var _d110 = J.g(J.builtin("window"), "LOTD_T")
		var test_5 = (_d110.get("test") if _d110 is Dictionary else J.g(_d110, "test"))
		var ok_5 = (_d110.get("ok") if _d110 is Dictionary else J.g(_d110, "ok"))
		var eq_5 = (_d110.get("eq") if _d110 is Dictionary else J.g(_d110, "eq"))
		var _near_5 = (_d110.get("near") if _d110 is Dictionary else J.g(_d110, "near"))
		var _finite_5 = (_d110.get("finite") if _d110 is Dictionary else J.g(_d110, "finite"))
		var _fmt_5 = (_d110.get("fmt") if _d110 is Dictionary else J.g(_d110, "fmt"))
		var _BAD_TEXT_5 = (_d110.get("BAD_TEXT") if _d110 is Dictionary else J.g(_d110, "BAD_TEXT"))
		var _cleanHTML_5 = (_d110.get("cleanHTML") if _d110 is Dictionary else J.g(_d110, "cleanHTML"))
		var _mulberry32_5 = (_d110.get("mulberry32") if _d110 is Dictionary else J.g(_d110, "mulberry32"))
		var _seed__5 = (_d110.get("seed") if _d110 is Dictionary else J.g(_d110, "seed"))
		var _fix_5 = (_d110.get("fix") if _d110 is Dictionary else J.g(_d110, "fix"))
		var _seq_5 = (_d110.get("seq") if _d110 is Dictionary else J.g(_d110, "seq"))
		var _H_5 = (_d110.get("H") if _d110 is Dictionary else J.g(_d110, "H"))
		var _fresh_5 = (_d110.get("fresh") if _d110 is Dictionary else J.g(_d110, "fresh"))
		var setLvl_5 = (_d110.get("setLvl") if _d110 is Dictionary else J.g(_d110, "setLvl"))
		var foe_5 = (_d110.get("foe") if _d110 is Dictionary else J.g(_d110, "foe"))
		var arena_5 = (_d110.get("arena") if _d110 is Dictionary else J.g(_d110, "arena"))
		var _mkMinion_5 = (_d110.get("mkMinion") if _d110 is Dictionary else J.g(_d110, "mkMinion"))
		var _corpse_5 = (_d110.get("corpse") if _d110 is Dictionary else J.g(_d110, "corpse"))
		var _raiseScene_5 = (_d110.get("raiseScene") if _d110 is Dictionary else J.g(_d110, "raiseScene"))
		var _wear_5 = (_d110.get("wear") if _d110 is Dictionary else J.g(_d110, "wear"))
		var give_5 = (_d110.get("give") if _d110 is Dictionary else J.g(_d110, "give"))
		var _canon_5 = (_d110.get("canon") if _d110 is Dictionary else J.g(_d110, "canon"))
		var _firstDiff_5 = (_d110.get("firstDiff") if _d110 is Dictionary else J.g(_d110, "firstDiff"))
		var renderAll_5 = (_d110.get("renderAll") if _d110 is Dictionary else J.g(_d110, "renderAll"))
		var _TABS_5 = (_d110.get("TABS") if _d110 is Dictionary else J.g(_d110, "TABS"))
		var _richState_5 = (_d110.get("richState") if _d110 is Dictionary else J.g(_d110, "richState"))
		var invariants_5 = (_d110.get("invariants") if _d110 is Dictionary else J.g(_d110, "invariants"))
		var _NODE_5 = (_d110.get("NODE") if _d110 is Dictionary else J.g(_d110, "NODE"))
		var _bossFight_5 = (_d110.get("bossFight") if _d110 is Dictionary else J.g(_d110, "bossFight"))
		var _earn_5 = (_d110.get("earn") if _d110 is Dictionary else J.g(_d110, "earn"))
		var _eventScene_5 = (_d110.get("eventScene") if _d110 is Dictionary else J.g(_d110, "eventScene"))
		var _cursedRun_5 = (_d110.get("cursedRun") if _d110 is Dictionary else J.g(_d110, "cursedRun"))
		var _wonRoom_5 = (_d110.get("wonRoom") if _d110 is Dictionary else J.g(_d110, "wonRoom"))
		var _master_5 = (_d110.get("master") if _d110 is Dictionary else J.g(_d110, "master"))
		var _board_5 = (_d110.get("board") if _d110 is Dictionary else J.g(_d110, "board"))
		var _cdx_5 = (_d110.get("cdx") if _d110 is Dictionary else J.g(_d110, "cdx"))
		var _f111 = func():
			var _f112 = func():
				var it_5 = J.fcall(give_5, ["3-wa"])
				if it_5 is Dictionary: it_5["ro"] = [["hp", 5.0], ["atk", 3.0]]
				else: J.sk(it_5, "ro", [["hp", 5.0], ["atk", 3.0]])
				J.fcall(eq_5, [L_GamePhasesTown.dustValue(it_5), J.add(J.gi(L_GamePhasesTown.DUST_TIER, J.g(J.gi(L_GameData.ITEM, "3-wa"), "tier")), 1.0), "one dust per two lines"])
				var n_2 = L_GamePhasesTown.dustValue(it_5)
				J.fcall(eq_5, [L_GamePhasesTown.salvage((it_5.get("u") if it_5 is Dictionary else J.g(it_5, "u"))), n_2])
				J.fcall(eq_5, [(L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), n_2])
				J.fcall(ok_5, [(not J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), it_5))])
				var _f113 = func(d_5 = null):
					return (d_5.get("uq") if d_5 is Dictionary else J.g(d_5, "uq"))
				var uq = J.fcall(give_5, [J.g(J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f113), "id")])
				J.fcall(eq_5, [L_GamePhasesTown.salvage((uq.get("u") if uq is Dictionary else J.g(uq, "u"))), 0.0])
				J.fcall(ok_5, [J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), uq)])
				J.fcall(give_5, ["0-wa"])
				J.fcall(give_5, ["1-wa"])
				var keep_1 = J.fcall(give_5, ["3-wa"])
				var r_8 = L_GamePhasesTown.salvageJunk()
				J.fcall(eq_5, [(r_8.get("n") if r_8 is Dictionary else J.g(r_8, "n")), 2.0])
				J.fcall(eq_5, [(r_8.get("d") if r_8 is Dictionary else J.g(r_8, "d")), J.add((L_GamePhasesTown.DUST_TIER[0] if L_GamePhasesTown.DUST_TIER is Array and L_GamePhasesTown.DUST_TIER.size() > 0 else J.gi(L_GamePhasesTown.DUST_TIER, 0.0)), (L_GamePhasesTown.DUST_TIER[1] if L_GamePhasesTown.DUST_TIER is Array and L_GamePhasesTown.DUST_TIER.size() > 1 else J.gi(L_GamePhasesTown.DUST_TIER, 1.0)))])
				J.fcall(ok_5, [J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), keep_1)])
				J.fcall(arena_5, [[J.fcall(foe_5, [])]])
				J.fcall(eq_5, [L_GamePhasesTown.salvage((keep_1.get("u") if keep_1 is Dictionary else J.g(keep_1, "u"))), 0.0])
			var _f114 = func():
				var it_6 = J.fcall(give_5, ["4-wa"])
				J.del(it_6, "ro")
				var c_6 = L_GamePhasesTown.enchCost(it_6)
				J.fcall(ok_5, [(not J.t(L_GamePhasesTown.enchant((it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")), (-1.0)))), "no dust"])
				if L_GameData.S is Dictionary: L_GameData.S["dust"] = 1000.0
				else: J.sk(L_GameData.S, "dust", 1000.0)
				var i_7 = 0.0
				var _first115 = true
				while true:
					if not _first115:
						i_7 = J.n(i_7) + 1.0
						pass
					_first115 = false
					if not (J.lt(i_7, L_GamePhasesTown.lineMax(it_6))):
						break
					J.fcall(ok_5, [L_GamePhasesTown.enchant((it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")), (-1.0))])
					pass
				J.fcall(eq_5, [J.length_((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro"))), L_GamePhasesTown.lineMax(it_6)])
				J.fcall(ok_5, [(not J.t(L_GamePhasesTown.enchant((it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")), (-1.0)))), "full"])
				var _f116 = func(r_9 = null):
					return (r_9[0] if r_9 is Array and r_9.size() > 0 else J.gi(r_9, 0.0))
				J.fcall(eq_5, [J.g(J.new_obj("Set", [J.mc_map((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro")), _f116)]), "size"), J.length_((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro"))), "no repeated stat"])
				J.fcall(eq_5, [(L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), (1000.0 - (J.n(c_6) * J.n(L_GamePhasesTown.lineMax(it_6))))])
				var _f117 = func(r_10 = null):
					return J.mc_join(r_10)
				var before = J.mc_map((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro")), _f117)
				J.fcall(ok_5, [L_GamePhasesTown.enchant((it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")), 1.0)])
				J.fcall(eq_5, [J.mc_join(J.gi((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro")), 0.0)), (before[0] if before is Array and before.size() > 0 else J.gi(before, 0.0))])
				J.fcall(eq_5, [J.mc_join(J.gi((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro")), 2.0)), (before[2] if before is Array and before.size() > 2 else J.gi(before, 2.0))])
				var _f118 = func(r_11 = null):
					return (r_11[0] if r_11 is Array and r_11.size() > 0 else J.gi(r_11, 0.0))
				J.fcall(eq_5, [J.g(J.new_obj("Set", [J.mc_map((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro")), _f118)]), "size"), 3.0])
				J.fcall(ok_5, [(not J.t(L_GamePhasesTown.enchant((it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")), 7.0))), "no such line"])
				var _f119 = func(d_6 = null):
					return (d_6.get("uq") if d_6 is Dictionary else J.g(d_6, "uq"))
				var uq_1 = J.fcall(give_5, [J.g(J.mc_find(J.call_static("Object", "values", [L_GameData.ITEM]), _f119), "id")])
				J.fcall(ok_5, [(not J.t(L_GamePhasesTown.enchant((uq_1.get("u") if uq_1 is Dictionary else J.g(uq_1, "u")), (-1.0))))])
				var _f120 = func(r_12 = null):
					J.fcall(ok_5, [(J.ge((r_12[1] if r_12 is Array and r_12.size() > 1 else J.gi(r_12, 1.0)), 1.0) if J.t(J.gi(L_GameData.ROLL_KEYS, (r_12[0] if r_12 is Array and r_12.size() > 0 else J.gi(r_12, 0.0)))) else J.gi(L_GameData.ROLL_KEYS, (r_12[0] if r_12 is Array and r_12.size() > 0 else J.gi(r_12, 0.0))))])
				J.mc_forEach((it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro")), _f120)
				L_GameRuns.equip((it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")))
				J.fcall(ok_5, [L_GamePhasesTown.enchant((it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")), 0.0), "works on worn gear"])
				J.fcall(invariants_5, ["enchant worn"])
				var nm = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq_5, [J.call_static("JSON", "stringify", [J.g(J.g((nm.get("equip") if nm is Dictionary else J.g(nm, "equip")), "weapon"), "ro")]), J.call_static("JSON", "stringify", [(it_6.get("ro") if it_6 is Dictionary else J.g(it_6, "ro"))]), "enchanted lines survive a save"])
			return J.fcall(J.get_global("steps"), [["gear breaks into bone dust; uniques and battles refuse", _f112], ["enchanting adds a line where there is room, or re-roll the line you choose, for dust", _f114]])
		J.fcall(test_5, ["Salvage: gear breaks into bone dust; uniques and battles refuse; enchanting adds a line where there is room, or re-roll the line you choose, for dust", _f111])
		var _f121 = func():
			J.fcall(setLvl_5, [6.0])
			var it_7 = J.fcall(give_5, ["3-wa"])
			J.fcall(give_5, ["0-ta"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
			else: J.sk(L_UiIcons.ui, "tab", "gear")
			var h_6 = J.fcall(renderAll_5, ["gear"])
			J.fcall(ok_5, [LT_GameTests.says(h_6, ["Bone dust"])])
			J.mcall(L_UiInput.ACTIONS, "ench", [J.s((it_7.get("u") if it_7 is Dictionary else J.g(it_7, "u")))])
			h_6 = J.fcall(renderAll_5, ["enchant open"])
			J.fcall(ok_5, [J.mc_test(_RE28, h_6)])
			J.mcall(L_UiInput.ACTIONS, "salvage", [J.s((it_7.get("u") if it_7 is Dictionary else J.g(it_7, "u")))])
			J.fcall(ok_5, [J.gt((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), 0.0)])
			J.fcall(ok_5, [(J.mc_test(_RE29, J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m")) if J.t((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))) else (L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")))])
			J.mcall(L_UiInput.ACTIONS, "sjunk", [])
			J.fcall(eq_5, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 1.0, "asks first"])
			J.mcall(L_UiInput.ACTIONS, "sjunk", [])
			J.fcall(eq_5, [J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), 0.0])
		J.fcall(test_5, ["Salvage: buttons on the Gear tab, dust in the bag header", _f121])
	J.fcall(_f109, [])
	var _f124 = func():
		var _d125 = J.g(J.builtin("window"), "LOTD_T")
		var test_6 = (_d125.get("test") if _d125 is Dictionary else J.g(_d125, "test"))
		var ok_6 = (_d125.get("ok") if _d125 is Dictionary else J.g(_d125, "ok"))
		var eq_6 = (_d125.get("eq") if _d125 is Dictionary else J.g(_d125, "eq"))
		var setLvl_6 = (_d125.get("setLvl") if _d125 is Dictionary else J.g(_d125, "setLvl"))
		var foe_6 = (_d125.get("foe") if _d125 is Dictionary else J.g(_d125, "foe"))
		var arena_6 = (_d125.get("arena") if _d125 is Dictionary else J.g(_d125, "arena"))
		var mkMinion_6 = (_d125.get("mkMinion") if _d125 is Dictionary else J.g(_d125, "mkMinion"))
		var give_6 = (_d125.get("give") if _d125 is Dictionary else J.g(_d125, "give"))
		var renderAll_6 = (_d125.get("renderAll") if _d125 is Dictionary else J.g(_d125, "renderAll"))
		var invariants_6 = (_d125.get("invariants") if _d125 is Dictionary else J.g(_d125, "invariants"))
		var _f126 = func(o = null):
			var m_2 = J.fcall(mkMinion_6, [o])
			var _f127 = func(x_13 = null):
				return (not J.eq(x_13, m_2))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f127)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f127))
			J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_2)
			return m_2
		var bench = _f126
		var _f128 = func():
			var _f129 = func(m_3 = null):
				return (J.mc_filter(J.call_static("Object", "values", [(m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq"))]), J.builtin("Boolean")) if J.t((m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq"))) else [])
			var _f130 = func(it_8 = null):
				return (it_8.get("u") if it_8 is Dictionary else J.g(it_8, "u"))
			return J.mc_join(J.mc_sort(J.mc_map(J.mcall((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), "concat", J.concat_all([[J.mc_filter(J.call_static("Object", "values", [(L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))]), J.builtin("Boolean"))], J.to_array(J.mc_map(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), (L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))), _f129))])), _f130)))
		var allItems = _f128
		var _f131 = func():
			var _f132 = func(m_4 = null):
				return (m_4.get("uid") if m_4 is Dictionary else J.g(m_4, "uid"))
			return J.mc_join(J.mc_sort(J.mc_map(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), (L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))), _f132)))
		var allMinions_ = _f131
		var _f133 = func():
			J.fcall(setLvl_6, [25.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var w1 = J.fcall(give_6, ["1-wa"])
			var w2 = J.fcall(give_6, ["2-wa"])
			var r1 = J.fcall(give_6, ["0-ta"])
			L_GameRuns.equip((w1.get("u") if w1 is Dictionary else J.g(w1, "u")))
			L_GameRuns.equip((r1.get("u") if r1 is Dictionary else J.g(r1, "u")))
			var a_9 = J.fcall(mkMinion_6, [{"nick": "Ana"}])
			var b_7 = J.fcall(mkMinion_6, [{"nick": "Bo"}])
			var c_7 = J.fcall(bench, [{"nick": "Cy"}])
			L_GamePhasesTown.chooseUlt("toll")
			return {"w1": w1, "w2": w2, "r1": r1, "a": a_9, "b": b_7, "c": c_7}
		var setup = _f133
		var _f134 = func():
			J.fcall(eq_6, [L_GamePhasesTown.LOADOUT_N, 3.0])
			J.fcall(eq_6, [J.length_((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts"))), 3.0])
			var _f135 = func(L_ = null):
				return ((L_.get("s") if L_ is Dictionary else J.g(L_, "s")) == null)
			J.fcall(ok_6, [J.mc_every((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")), _f135)])
			J.fcall(eq_6, [L_GamePhasesTown.loadoutName(1.0), "Loadout 2"])
			var _d136 = J.fcall(setup, [])
			var w1_1 = (_d136.get("w1") if _d136 is Dictionary else J.g(_d136, "w1"))
			var w2_1 = (_d136.get("w2") if _d136 is Dictionary else J.g(_d136, "w2"))
			var r1_1 = (_d136.get("r1") if _d136 is Dictionary else J.g(_d136, "r1"))
			var a_10 = (_d136.get("a") if _d136 is Dictionary else J.g(_d136, "a"))
			var b_8 = (_d136.get("b") if _d136 is Dictionary else J.g(_d136, "b"))
			var c_8 = (_d136.get("c") if _d136 is Dictionary else J.g(_d136, "c"))
			J.fcall(ok_6, [L_GamePhasesTown.saveLoadout(0.0)])
			var s_1 = J.g(J.gi((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")), 0.0), "s")
			J.fcall(eq_6, [J.mc_join(J.g((s_1.get("gear") if s_1 is Dictionary else J.g(s_1, "gear")), "weapon")), (J.s((w1_1.get("u") if w1_1 is Dictionary else J.g(w1_1, "u"))) + ",1-wa")])
			J.fcall(eq_6, [J.g((s_1.get("gear") if s_1 is Dictionary else J.g(s_1, "gear")), "armor"), null])
			var _f137 = func(x_14 = null):
				return (x_14[0] if x_14 is Array and x_14.size() > 0 else J.gi(x_14, 0.0))
			J.fcall(eq_6, [J.mc_join(J.mc_map((s_1.get("army") if s_1 is Dictionary else J.g(s_1, "army")), _f137)), J.mc_join([(a_10.get("uid") if a_10 is Dictionary else J.g(a_10, "uid")), (b_8.get("uid") if b_8 is Dictionary else J.g(b_8, "uid"))])])
			var _f138 = func(x_15 = null):
				return (x_15[0] if x_15 is Array and x_15.size() > 0 else J.gi(x_15, 0.0))
			J.fcall(eq_6, [J.mc_join(J.mc_map((s_1.get("res") if s_1 is Dictionary else J.g(s_1, "res")), _f138)), J.s((c_8.get("uid") if c_8 is Dictionary else J.g(c_8, "uid")))])
			J.fcall(eq_6, [(s_1.get("ult") if s_1 is Dictionary else J.g(s_1, "ult")), "toll"])
			J.fcall(ok_6, [(not J.has_key(s_1, "skills")), "no skills"])
			L_GameRuns.equip((w2_1.get("u") if w2_1 is Dictionary else J.g(w2_1, "u")))
			L_GameRuns.unequip("relic")
			J.fcall(ok_6, [L_GamePhasesTown.swapReserve((a_10.get("uid") if a_10 is Dictionary else J.g(a_10, "uid")), (c_8.get("uid") if c_8 is Dictionary else J.g(c_8, "uid")))])
			L_GamePhasesTown.chooseUlt("rise")
			var items = J.fcall(allItems, [])
			var mins = J.fcall(allMinions_, [])
			var r_13 = L_GamePhasesTown.useLoadout(0.0)
			J.fcall(eq_6, [J.length_((r_13.get("miss") if r_13 is Dictionary else J.g(r_13, "miss"))), 0.0])
			J.fcall(eq_6, [J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon"), w1_1])
			J.fcall(eq_6, [J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "relic"), r1_1])
			J.fcall(ok_6, [J.mc_includes((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), w2_1), "the old piece goes to the bag"])
			var _t139 = J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), a_10)
			var _t140 = (J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), b_8) if (_t139 is Array or _t139 is Dictionary or (_t139 and _t139 == _t139)) else _t139)
			var _t141 = ((not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), c_8)) if (_t140 is Array or _t140 is Dictionary or (_t140 and _t140 == _t140)) else _t140)
			J.fcall(ok_6, [(J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), c_8) if (_t141 is Array or _t141 is Dictionary or (_t141 and _t141 == _t141)) else _t141)])
			J.fcall(eq_6, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "ult"), "toll"])
			J.fcall(eq_6, [J.fcall(allItems, []), items, "no item gained or lost"])
			J.fcall(eq_6, [J.fcall(allMinions_, []), mins, "no minion gained or lost"])
			J.fcall(ok_6, [J.eq(J.g(J.gi((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), 0.0), "m"), "Loadout restored: Loadout 1.")])
			J.fcall(invariants_6, ["loadout used"])
		J.fcall(test_6, ["Loadouts: three empty slots; Save here stores gear, army, Reserve and the ultimate; Use brings it all back", _f134])
		var _f142 = func():
			var _d143 = J.fcall(setup, [])
			var w1_2 = (_d143.get("w1") if _d143 is Dictionary else J.g(_d143, "w1"))
			var r1_2 = (_d143.get("r1") if _d143 is Dictionary else J.g(_d143, "r1"))
			var a_11 = (_d143.get("a") if _d143 is Dictionary else J.g(_d143, "a"))
			var b_9 = (_d143.get("b") if _d143 is Dictionary else J.g(_d143, "b"))
			J.fcall(ok_6, [L_GamePhasesTown.saveLoadout(1.0)])
			L_GameRuns.unequip("weapon")
			L_GameRuns.unequip("relic")
			J.fcall(ok_6, [J.gt(L_GameGateRules.sellItem((w1_2.get("u") if w1_2 is Dictionary else J.g(w1_2, "u"))), 0.0), "sold"])
			var g_1 = J.fcall(mkMinion_6, [{"nick": "Gb", "name": "Warren Bandit", "kind": "Warren Bandit", "armed": true, "eq": {"weapon": null, "armor": null, "relic": null}}])
			L_GameRuns.giveGear((g_1.get("uid") if g_1 is Dictionary else J.g(g_1, "uid")), (r1_2.get("u") if r1_2 is Dictionary else J.g(r1_2, "u")))
			J.fcall(eq_6, [J.g((g_1.get("eq") if g_1 is Dictionary else J.g(g_1, "eq")), "relic"), r1_2])
			L_GameRuns.release((a_11.get("uid") if a_11 is Dictionary else J.g(a_11, "uid")))
			var items_1 = J.fcall(allItems, [])
			var mins_1 = J.fcall(allMinions_, [])
			var n_3 = J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")))
			var r_14 = L_GamePhasesTown.useLoadout(1.0)
			J.fcall(eq_6, [J.mc_join((r_14.get("miss") if r_14 is Dictionary else J.g(r_14, "miss")), "; "), J.mc_replace(J.mc_replace("Skeleton Guard Blade (gone); Tunnel Rat Charm (held by a minion); Ana (gone)", "Skeleton Guard Blade", J.g(J.gi(L_GameData.ITEM, "1-wa"), "name")), "Tunnel Rat Charm", J.g(J.gi(L_GameData.ITEM, "0-ta"), "name"))])
			J.fcall(eq_6, [J.length_((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices"))), J.add(n_3, 1.0), "one notice"])
			J.fcall(ok_6, [J.mc_test(_RE30, J.g(J.gi((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), 0.0), "m")), J.g(J.gi((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), 0.0), "m")])
			J.fcall(eq_6, [J.g(J.gi((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), 0.0), "c"), "bad"])
			J.fcall(eq_6, [J.g((g_1.get("eq") if g_1 is Dictionary else J.g(g_1, "eq")), "relic"), r1_2, "never taken off a minion"])
			J.fcall(ok_6, [J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), b_9)])
			var _t144 = (not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), g_1))
			J.fcall(ok_6, [(J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), g_1) if (_t144 is Array or _t144 is Dictionary or (_t144 and _t144 == _t144)) else _t144), "others step back to the Reserve"])
			J.fcall(eq_6, [J.fcall(allItems, []), items_1])
			J.fcall(eq_6, [J.fcall(allMinions_, []), mins_1])
			J.fcall(invariants_6, ["partial"])
		J.fcall(test_6, ["Loadouts: a sold item, a fallen minion and gear held by a minion are reported in one notice; nothing else is touched", _f142])
		var _f145 = func():
			var _f146 = func():
				J.fcall(setLvl_6, [25.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0}}]))
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				while J.lt(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots()):
					J.fcall(mkMinion_6, [{}])
					pass
				var kept = J.mc_slice((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
				J.fcall(ok_6, [L_GamePhasesTown.saveLoadout(0.0)])
				var x_16 = (kept[0] if kept is Array and kept.size() > 0 else J.gi(kept, 0.0))
				J.fcall(ok_6, [L_GamePhasesTown.toReserve((x_16.get("uid") if x_16 is Dictionary else J.g(x_16, "uid")))])
				while J.lt(J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), L_GamePhasesTown.reserveMax()):
					J.fcall(bench, [{}])
					pass
				var y_1 = J.fcall(mkMinion_6, [{"nick": "Newcomer"}])
				J.fcall(eq_6, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots()])
				var r_15 = L_GamePhasesTown.useLoadout(0.0)
				J.fcall(eq_6, [J.length_((r_15.get("miss") if r_15 is Dictionary else J.g(r_15, "miss"))), 0.0, "swapped in"])
				var _t147 = J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), x_16)
				J.fcall(ok_6, [(J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), y_1) if (_t147 is Array or _t147 is Dictionary or (_t147 and _t147 == _t147)) else _t147)])
				J.fcall(eq_6, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), L_GamePhasesTown.reserveMax()])
				J.fcall(eq_6, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots()])
				var z = J.fcall(bench, [{"nick": "Extra"}])
				var _f148 = func(m_5 = null):
					return [(m_5.get("uid") if m_5 is Dictionary else J.g(m_5, "uid")), (m_5.get("nick") if m_5 is Dictionary else J.g(m_5, "nick"))]
				J.sk(J.gi((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")), 2.0), "s", {"gear": {"weapon": null, "armor": null, "relic": null}, "army": J.mc_concat(J.mc_map(kept, _f148), [[(z.get("uid") if z is Dictionary else J.g(z, "uid")), "Extra"]]), "res": [], "ult": null})
				var mins_2 = J.fcall(allMinions_, [])
				r_15 = L_GamePhasesTown.useLoadout(2.0)
				J.fcall(eq_6, [J.mc_join((r_15.get("miss") if r_15 is Dictionary else J.g(r_15, "miss"))), "Extra (no room)"])
				J.fcall(ok_6, [J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), z)])
				J.fcall(eq_6, [J.fcall(allMinions_, []), mins_2])
				J.fcall(invariants_6, ["limits"])
			var _f149 = func():
				var _d150 = J.fcall(setup, [])
				var w2_2 = (_d150.get("w2") if _d150 is Dictionary else J.g(_d150, "w2"))
				J.fcall(ok_6, [(not J.t(L_GamePhasesTown.useLoadout(0.0))), "empty slot"])
				J.fcall(ok_6, [L_GamePhasesTown.saveLoadout(0.0)])
				J.fcall(ok_6, [L_GamePhasesTown.renameLoadout(0.0, "  Tower <climb>  ")])
				J.fcall(eq_6, [L_GamePhasesTown.loadoutName(0.0), "Tower climb"])
				J.fcall(ok_6, [(not J.t(L_GamePhasesTown.renameLoadout(0.0, "<>")))])
				L_GameRuns.equip((w2_2.get("u") if w2_2 is Dictionary else J.g(w2_2, "u")))
				J.fcall(arena_6, [[J.fcall(foe_6, [])], 0.0])
				J.fcall(ok_6, [(not J.t(L_GamePhasesTown.saveLoadout(1.0)))])
				J.fcall(ok_6, [(not J.t(L_GamePhasesTown.useLoadout(0.0)))])
				J.fcall(ok_6, [(not J.t(L_GamePhasesTown.renameLoadout(0.0, "x")))])
				J.fcall(eq_6, [J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon"), w2_2, "nothing changed in the run"])
			return J.fcall(J.get_global("steps"), [["the army and Reserve limits hold; a swap needs no free place; no room is reported", _f146], ["refused during a run; Use of an empty slot does nothing; renaming follows the minion rename rules", _f149]])
		J.fcall(test_6, ["Loadouts: the army and Reserve limits hold; a swap needs no free place; no room is reported (and 1 more)", _f145])
		var _f151 = func():
			var _d152 = J.fcall(setup, [])
			var a_12 = (_d152.get("a") if _d152 is Dictionary else J.g(_d152, "a"))
			J.fcall(ok_6, [L_GamePhasesTown.saveLoadout(0.0)])
			L_GameRuns.release((a_12.get("uid") if a_12 is Dictionary else J.g(a_12, "uid")))
			var old = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.del(old, "loadouts")
			var g_2 = L_GamePlayer.normalizeSave(old)
			J.fcall(eq_6, [J.length_((g_2.get("loadouts") if g_2 is Dictionary else J.g(g_2, "loadouts"))), 3.0])
			var _f153 = func(L__1 = null):
				return (J.eq((L__1.get("n") if L__1 is Dictionary else J.g(L__1, "n")), "") if J.t(((L__1.get("s") if L__1 is Dictionary else J.g(L__1, "s")) == null)) else ((L__1.get("s") if L__1 is Dictionary else J.g(L__1, "s")) == null))
			J.fcall(ok_6, [J.mc_every((g_2.get("loadouts") if g_2 is Dictionary else J.g(g_2, "loadouts")), _f153)])
			var bad = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			if bad is Dictionary: bad["loadouts"] = [J.gi((bad.get("loadouts") if bad is Dictionary else J.g(bad, "loadouts")), 0.0), "junk", {"n": "<i>x</i>", "s": {"gear": {"weapon": ["a", 1.0]}, "army": [[1.0, "A"], "b"], "ult": "nope"}}, {"n": "fourth"}]
			else: J.sk(bad, "loadouts", [J.gi((bad.get("loadouts") if bad is Dictionary else J.g(bad, "loadouts")), 0.0), "junk", {"n": "<i>x</i>", "s": {"gear": {"weapon": ["a", 1.0]}, "army": [[1.0, "A"], "b"], "ult": "nope"}}, {"n": "fourth"}])
			var h_7 = L_GamePlayer.normalizeSave(bad)
			J.fcall(eq_6, [J.length_((h_7.get("loadouts") if h_7 is Dictionary else J.g(h_7, "loadouts"))), 3.0])
			var _f154 = func(x_17 = null):
				return J.eq((x_17[0] if x_17 is Array and x_17.size() > 0 else J.gi(x_17, 0.0)), (a_12.get("uid") if a_12 is Dictionary else J.g(a_12, "uid")))
			J.fcall(ok_6, [J.mc_some(J.g(J.g(J.gi((h_7.get("loadouts") if h_7 is Dictionary else J.g(h_7, "loadouts")), 0.0), "s"), "army"), _f154), "a fallen minion stays listed until the slot is used"])
			J.fcall(eq_6, [J.g(J.gi((h_7.get("loadouts") if h_7 is Dictionary else J.g(h_7, "loadouts")), 1.0), "s"), null])
			J.fcall(eq_6, [J.g(J.gi((h_7.get("loadouts") if h_7 is Dictionary else J.g(h_7, "loadouts")), 2.0), "n"), "ixi", "cleaned like a nickname"])
			J.fcall(eq_6, [J.g(J.g(J.g(J.gi((h_7.get("loadouts") if h_7 is Dictionary else J.g(h_7, "loadouts")), 2.0), "s"), "gear"), "weapon"), null])
			J.fcall(eq_6, [J.length_(J.g(J.g(J.gi((h_7.get("loadouts") if h_7 is Dictionary else J.g(h_7, "loadouts")), 2.0), "s"), "army")), 1.0])
			J.fcall(eq_6, [J.length_(J.g(J.g(J.gi((h_7.get("loadouts") if h_7 is Dictionary else J.g(h_7, "loadouts")), 2.0), "s"), "res")), 0.0])
			J.fcall(eq_6, [J.g(J.g(J.gi((h_7.get("loadouts") if h_7 is Dictionary else J.g(h_7, "loadouts")), 2.0), "s"), "ult"), null])
		J.fcall(test_6, ["Loadouts: old saves get three empty slots; bad shapes are repaired; stale ids stay until used", _f151])
		var _f155 = func():
			J.fcall(setLvl_6, [2.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
			else: J.sk(L_UiIcons.ui, "tab", "gear")
			J.fcall(ok_6, [(not J.mc_test(_RE31, J.fcall(renderAll_6, ["locked"]))), "not before the Town tab opens"])
			J.fcall(setup, [])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
			else: J.sk(L_UiIcons.ui, "tab", "gear")
			var h_8 = J.fcall(renderAll_6, ["strip"])
			var _t157 = J.mc_test(_RE31, h_8)
			var _t158 = _t157
			if (_t158 is Array or _t158 is Dictionary or (_t158 and _t158 == _t158)):
				var _t159 = J.mc_match(h_8, J.re("class=\"lo-slot empty\"", "g"))
				_t158 = J.eq(J.length_((_t159 if (_t159 is Array or _t159 is Dictionary or (_t159 and _t159 == _t159)) else [])), 3.0)
			J.fcall(ok_6, [LT_GameTests.says(h_8, ["Loadout 1"])])
			J.mcall(L_UiInput.ACTIONS, "losave", ["0"])
			J.fcall(ok_6, [J.g(J.gi((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")), 0.0), "s"), "an empty slot saves at once"])
			h_8 = J.fcall(renderAll_6, ["saved"])
			J.fcall(ok_6, [LT_GameTests.says(h_8, ["Loadout 1"])])
			var w_1 = J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon")
			L_GameRuns.unequip("weapon")
			J.mcall(L_UiInput.ACTIONS, "losave", ["0"])
			J.fcall(eq_6, [(L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "lo0"])
			J.fcall(eq_6, [J.gi(J.g(J.g(J.g(J.gi((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")), 0.0), "s"), "gear"), "weapon"), 0.0), (w_1.get("u") if w_1 is Dictionary else J.g(w_1, "u")), "not yet overwritten"])
			J.mcall(L_UiInput.ACTIONS, "losave", ["0"])
			J.fcall(eq_6, [(L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), null])
			J.fcall(eq_6, [J.g(J.g(J.g(J.gi((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts")), 0.0), "s"), "gear"), "weapon"), null, "overwritten on the second press"])
			J.mcall(L_UiInput.ACTIONS, "loreno", ["1"])
			h_8 = J.fcall(renderAll_6, ["rename"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["lrn"] = "Rift"
			else: J.sk(L_UiIcons.ui, "lrn", "Rift")
			J.mcall(L_UiInput.ACTIONS, "loren", ["1"])
			J.fcall(eq_6, [L_GamePhasesTown.loadoutName(1.0), "Rift"])
			J.fcall(eq_6, [(L_UiIcons.ui.get("lren") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lren")), null])
			J.fcall(eq_6, [L_UiView.trText("Loadouts"), "Donanımlar"])
			J.fcall(eq_6, [L_UiView.trText("Loadout 3"), "Donanım 3"])
			J.fcall(eq_6, [L_UiView.trText("2 worn · 5 in the army"), "2 giyili · 5 orduda"])
			J.fcall(eq_6, [L_UiView.trText("Save here"), "Buraya kaydet"])
			J.fcall(eq_6, [L_UiView.trText("Loadout restored: Rift. Could not restore: Bone Blade (gone), Ana (no room)."), "Donanım geri yüklendi: Rift. Geri yüklenemedi: Bone Blade (yok), Ana (yer yok)."])
			J.fcall(eq_6, [L_UiView.trText("Loadout restored: Rift."), "Donanım geri yüklendi: Rift."])
		J.fcall(test_6, ["Loadouts: the Gear tab strip; Use is one press, Save over a stored slot two; rename; Turkish", _f155])
	J.fcall(_f124, [])
	var _f160 = func():
		var _d161 = J.g(J.builtin("window"), "LOTD_T")
		var test_7 = (_d161.get("test") if _d161 is Dictionary else J.g(_d161, "test"))
		var ok_7 = (_d161.get("ok") if _d161 is Dictionary else J.g(_d161, "ok"))
		var eq_7 = (_d161.get("eq") if _d161 is Dictionary else J.g(_d161, "eq"))
		var setLvl_7 = (_d161.get("setLvl") if _d161 is Dictionary else J.g(_d161, "setLvl"))
		var give_7 = (_d161.get("give") if _d161 is Dictionary else J.g(_d161, "give"))
		var wear_6 = (_d161.get("wear") if _d161 is Dictionary else J.g(_d161, "wear"))
		var renderAll_7 = (_d161.get("renderAll") if _d161 is Dictionary else J.g(_d161, "renderAll"))
		var cdx_6 = (_d161.get("cdx") if _d161 is Dictionary else J.g(_d161, "cdx"))
		var invariants_7 = (_d161.get("invariants") if _d161 is Dictionary else J.g(_d161, "invariants"))
		var _f162 = func():
			J.fcall(setLvl_7, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.sk_acc(L_GameData.S, "gold", 10000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 100000.0
			else: J.sk(L_GameData.S, "dust", 100000.0)
		var rich = _f162
		var _f163 = func():
			var _f164 = func():
				J.fcall(rich, [])
				var it_9 = J.fcall(give_7, ["u0"])
				var key = "b:The Rat King"
				J.fcall(eq_7, [L_GamePhasesTown.uniqHeart("u0"), key])
				J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key, 100.0)
				var c_9 = L_GamePhasesTown.awakenCost(it_9)
				J.fcall(eq_7, [(c_9.get("h") if c_9 is Dictionary else J.g(c_9, "h")), 1.0])
				J.fcall(eq_7, [(c_9.get("g") if c_9 is Dictionary else J.g(c_9, "g")), L_GamePhasesTown.AWAKEN_GOLD])
				J.fcall(eq_7, [(c_9.get("key") if c_9 is Dictionary else J.g(c_9, "key")), key])
				J.fcall(ok_7, [L_GamePhasesTown.awaken((it_9.get("u") if it_9 is Dictionary else J.g(it_9, "u")))])
				J.fcall(eq_7, [(it_9.get("aw") if it_9 is Dictionary else J.g(it_9, "aw")), 1.0])
				J.fcall(eq_7, [J.g(L_GameData.S, "gold"), (10000000.0 - J.n((c_9.get("g") if c_9 is Dictionary else J.g(c_9, "g"))))])
				J.fcall(eq_7, [(L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), (100000.0 - J.n((c_9.get("d") if c_9 is Dictionary else J.g(c_9, "d"))))])
				J.fcall(eq_7, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key), 99.0])
				var _t165 = J.eq(L_GamePlayer.T_("awakened"), 1.0)
				J.fcall(ok_7, [(J.eq(L_GamePlayer.T_("awakenG"), (c_9.get("g") if c_9 is Dictionary else J.g(c_9, "g"))) if (_t165 is Array or _t165 is Dictionary or (_t165 and _t165 == _t165)) else _t165), "counted"])
				J.fcall(eq_7, [L_GameData.itStat(it_9, "mpow"), J.m_round((J.n(J.g(J.g((L_GameData.ITEM.get("u0") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u0")), "stats"), "mpow")) * J.n(J.add(1.0, L_GamePhasesTown.AWAKEN_K)))), "its own stats grow"])
				J.fcall(eq_7, [L_GameData.itStat(it_9, "slot"), J.g(J.g((L_GameData.ITEM.get("u0") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u0")), "stats"), "slot"), "army slots do not"])
				J.fcall(eq_7, [J.g(L_GameData.itStats(it_9), "mana"), J.m_round((J.n(J.g(J.g((L_GameData.ITEM.get("u0") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u0")), "stats"), "mana")) * J.n(J.add(1.0, L_GamePhasesTown.AWAKEN_K))))])
				J.fcall(eq_7, [J.g(L_GamePhasesTown.awakenCost(it_9), "h"), 2.0, "the next rank wants more hearts"])
				J.fcall(ok_7, [J.gt(J.g(L_GamePhasesTown.awakenCost(it_9), "g"), (c_9.get("g") if c_9 is Dictionary else J.g(c_9, "g"))), "and more gold"])
				var i_8 = 1.0
				var _first166 = true
				while true:
					if not _first166:
						i_8 = J.n(i_8) + 1.0
						pass
					_first166 = false
					if not (J.lt(i_8, L_GamePhasesTown.AWAKEN_MAX)):
						break
					J.fcall(ok_7, [L_GamePhasesTown.awaken((it_9.get("u") if it_9 is Dictionary else J.g(it_9, "u"))), ("rank " + J.s(J.add(i_8, 1.0)))])
					pass
				J.fcall(eq_7, [(it_9.get("aw") if it_9 is Dictionary else J.g(it_9, "aw")), L_GamePhasesTown.AWAKEN_MAX])
				J.fcall(eq_7, [L_GamePhasesTown.awakenCost(it_9), null])
				J.fcall(ok_7, [(not J.t(L_GamePhasesTown.awaken((it_9.get("u") if it_9 is Dictionary else J.g(it_9, "u"))))), "no rank past the top"])
				J.fcall(eq_7, [L_GameData.itStat(it_9, "will"), J.m_round((J.n(J.g(J.g((L_GameData.ITEM.get("u0") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u0")), "stats"), "will")) * (1.0 + (J.n(L_GamePhasesTown.AWAKEN_K) * J.n(L_GamePhasesTown.AWAKEN_MAX)))))])
				J.fcall(invariants_7, ["awakened"])
			var _f167 = func():
				J.fcall(rich, [])
				var it_10 = J.fcall(give_7, ["u5"])
				var key_1 = L_GamePhasesTown.uniqHeart("u5")
				J.fcall(eq_7, [key_1, "b:The Pale Sovereign"])
				J.fcall(ok_7, [(not J.t(L_GamePhasesTown.awaken((it_10.get("u") if it_10 is Dictionary else J.g(it_10, "u"))))), "no hearts"])
				J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key_1, 1.0)
				J.sk_acc(L_GameData.S, "gold", (J.n(J.g(L_GamePhasesTown.awakenCost(it_10), "g")) - 1.0))
				J.fcall(ok_7, [(not J.t(L_GamePhasesTown.awaken((it_10.get("u") if it_10 is Dictionary else J.g(it_10, "u"))))), "too poor"])
				J.sk_acc(L_GameData.S, "gold", 10000000.0)
				if L_GameData.S is Dictionary: L_GameData.S["dust"] = 0.0
				else: J.sk(L_GameData.S, "dust", 0.0)
				J.fcall(ok_7, [(not J.t(L_GamePhasesTown.awaken((it_10.get("u") if it_10 is Dictionary else J.g(it_10, "u"))))), "no dust"])
				if L_GameData.S is Dictionary: L_GameData.S["dust"] = 100000.0
				else: J.sk(L_GameData.S, "dust", 100000.0)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				J.fcall(ok_7, [(not J.t(L_GamePhasesTown.awaken((it_10.get("u") if it_10 is Dictionary else J.g(it_10, "u"))))), "town only"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(ok_7, [L_GamePhasesTown.awaken((it_10.get("u") if it_10 is Dictionary else J.g(it_10, "u")))])
				J.fcall(eq_7, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key_1), null, "the last heart is gone"])
				var g_3 = J.fcall(give_7, ["3-wa"])
				J.fcall(eq_7, [L_GamePhasesTown.awakenCost(g_3), null])
				J.fcall(ok_7, [(not J.t(L_GamePhasesTown.awaken((g_3.get("u") if g_3 is Dictionary else J.g(g_3, "u"))))), "not ordinary gear"])
				J.fcall(eq_7, [L_GamePhasesTown.uniqHeart("w1"), ("b:" + J.s((L_GameData.TW_BOSS[0] if L_GameData.TW_BOSS is Array and L_GameData.TW_BOSS.size() > 0 else J.gi(L_GameData.TW_BOSS, 0.0))))])
				J.fcall(eq_7, [L_GamePhasesTown.uniqHeart("w10"), ("b:" + J.s((L_GameData.TW_BOSS[9] if L_GameData.TW_BOSS is Array and L_GameData.TW_BOSS.size() > 9 else J.gi(L_GameData.TW_BOSS, 9.0))))])
				J.fcall(eq_7, [L_GamePhasesTown.uniqHeart("w12"), ("b:" + J.s((L_GameData.TW_BOSS[9] if L_GameData.TW_BOSS is Array and L_GameData.TW_BOSS.size() > 9 else J.gi(L_GameData.TW_BOSS, 9.0)))), "the last warden's three"])
				J.fcall(ok_7, [J.gt(L_GamePhasesTown.awakenScale((L_GameData.ITEM.get("w12") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "w12"))), L_GamePhasesTown.awakenScale((L_GameData.ITEM.get("u5") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u5")))), "Tower uniques cost more"])
			return J.fcall(J.get_global("steps"), [["a rank costs gold, dust and hearts, adds its share of the unique's stats (not army slots or mana per turn), and stops at the top", _f164], ["needs every part of the price, in town; never for ordinary gear; Tower uniques take their warden's heart", _f167]])
		J.fcall(test_7, ["Awakening: a rank costs gold, dust and hearts, adds its share of the unique's stats (not army slots or mana per turn), and stops at the top (and 1 more)", _f163])
		var _f168 = func():
			J.fcall(rich, [])
			J.fcall(wear_6, ["u2"])
			var hp_1 = L_GamePlayer.pMax()
			var it_11 = J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor")
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Ember Knight", 50.0)
			J.fcall(ok_7, [L_GamePhasesTown.awaken((it_11.get("u") if it_11 is Dictionary else J.g(it_11, "u")))])
			J.fcall(ok_7, [J.gt(L_GamePlayer.pMax(), hp_1), "more HP"])
			var _f169 = func(a_13 = null, b_10 = null):
				return J.add(a_13, b_10)
			var need_ = J.mc_reduce([2.0, 3.0, 4.0, 5.0], _f169, 0.0)
			J.fcall(eq_7, [L_GamePhasesTown.heartsKept("b:The Ember Knight"), need_])
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat", 4.0)
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Crypt Warden", 3.0)
			L_GameSkillsMarket.sellAllTrophies()
			J.fcall(eq_7, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Ember Knight"), need_, "kept what the armor still needs"])
			J.fcall(eq_7, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "Tunnel Rat"), null])
			J.fcall(eq_7, [J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Crypt Warden"), null, "no unique wants these"])
		J.fcall(test_7, ["Awakening: a worn unique makes you stronger; Sell all keeps the hearts your uniques still need", _f168])
		var _f170 = func():
			J.fcall(rich, [])
			var it_12 = J.fcall(give_7, ["u1"])
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Crypt Warden", 3.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gear"
			else: J.sk(L_UiIcons.ui, "tab", "gear")
			var h_9 = J.fcall(renderAll_7, ["gear awaken"])
			J.fcall(ok_7, [J.mc_test(J.new_obj("RegExp", [(("data-a=\"awaken\" data-k=\"" + J.s((it_12.get("u") if it_12 is Dictionary else J.g(it_12, "u")))) + "\"")]), h_9), "the button"])
			var _t171 = J.mc_includes(h_9, "Awaken I")
			J.fcall(ok_7, [(J.mc_includes(h_9, "Heart of The Crypt Warden 3/1") if (_t171 is Array or _t171 is Dictionary or (_t171 and _t171 == _t171)) else _t171), "its price"])
			J.mcall(L_UiInput.ACTIONS, "awaken", [J.s((it_12.get("u") if it_12 is Dictionary else J.g(it_12, "u")))])
			J.fcall(eq_7, [(it_12.get("aw") if it_12 is Dictionary else J.g(it_12, "aw")), 1.0])
			h_9 = J.fcall(renderAll_7, ["awakened"])
			J.fcall(ok_7, [J.mc_includes(h_9, "Awakened I"), "the tag"])
			J.fcall(ok_7, [J.mc_includes(h_9, J.s(J.m_round((J.n(J.g(J.g((L_GameData.ITEM.get("u1") if L_GameData.ITEM is Dictionary else J.g(L_GameData.ITEM, "u1")), "stats"), "atk")) * J.n(J.add(1.0, L_GamePhasesTown.AWAKEN_K)))))), "the awakened figure"])
			J.fcall(wear_6, ["u2"])
			J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), "b:The Ember Knight", 1.0)
			var _f172 = func(x_18 = null):
				return J.eq((x_18.get("t") if x_18 is Dictionary else J.g(x_18, "t")), "A unique you wear can be awakened.")
			J.fcall(ok_7, [J.mc_some(L_UiPanels.goals(), _f172), "What next"])
			J.fcall(ok_7, [(not J.eq(L_UiView.trText("A unique you wear can be awakened."), "A unique you wear can be awakened."))])
			if L_GameData.S is Dictionary: L_GameData.S["trophies"] = {}
			else: J.sk(L_GameData.S, "trophies", {})
			J.fcall(ok_7, [J.mc_test(_RE36, J.fcall(renderAll_7, ["poor"])), "disabled without hearts"])
			J.fcall(ok_7, [J.mc_includes(J.fcall(cdx_6, ["gear"]), "Awaken"), "Codex"])
			var _t173 = (not J.eq(L_UiView.trText(L_GamePhasesTown.AWAKEN_TXT), L_GamePhasesTown.AWAKEN_TXT))
			var _t174 = (J.eq(L_UiView.trText("Awakened II"), "Uyanmış II") if (_t173 is Array or _t173 is Dictionary or (_t173 and _t173 == _t173)) else _t173)
			J.fcall(ok_7, [(J.eq(L_UiView.trText("Awaken III"), "Uyandır III") if (_t174 is Array or _t174 is Dictionary or (_t174 and _t174 == _t174)) else _t174), "Turkish"])
			var n_4 = J.fcall(give_7, ["2-wa"])
			if n_4 is Dictionary: n_4["aw"] = 3.0
			else: J.sk(n_4, "aw", 3.0)
			var big = J.fcall(give_7, ["u3"])
			if big is Dictionary: big["aw"] = 99.0
			else: J.sk(big, "aw", 99.0)
			var bad_1 = J.fcall(give_7, ["u4"])
			if bad_1 is Dictionary: bad_1["aw"] = "x"
			else: J.sk(bad_1, "aw", "x")
			var g_4 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			var find = [null]
			var _f175 = func(u_4 = null):
				var _f176 = func(x_19 = null):
					return J.eq((x_19.get("u") if x_19 is Dictionary else J.g(x_19, "u")), u_4)
				return J.mc_find((g_4.get("inv") if g_4 is Dictionary else J.g(g_4, "inv")), _f176)
			find[0] = _f175
			J.fcall(ok_7, [(not J.has_key(J.fcall(find[0], [(n_4.get("u") if n_4 is Dictionary else J.g(n_4, "u"))]), "aw")), "ordinary gear never"])
			J.fcall(eq_7, [J.g(J.fcall(find[0], [(big.get("u") if big is Dictionary else J.g(big, "u"))]), "aw"), L_GamePhasesTown.AWAKEN_MAX])
			J.fcall(ok_7, [(not J.has_key(J.fcall(find[0], [(bad_1.get("u") if bad_1 is Dictionary else J.g(bad_1, "u"))]), "aw")), "junk dropped"])
			J.fcall(eq_7, [J.g(J.fcall(find[0], [(it_12.get("u") if it_12 is Dictionary else J.g(it_12, "u"))]), "aw"), 1.0, "a good rank stays"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			J.fcall(ok_7, [L_GamePlayer.startNGP("u1")])
			var _f177 = func(x_20 = null):
				return J.eq((x_20.get("id") if x_20 is Dictionary else J.g(x_20, "id")), "u1")
			var c_10 = J.mc_find((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f177)
			J.fcall(ok_7, [c_10, "carried"])
			J.fcall(eq_7, [(c_10.get("aw") if c_10 is Dictionary else J.g(c_10, "aw")), 1.0, "with its rank"])
		J.fcall(test_7, ["Awakening: item cards, the Gear tab button, the Codex and Turkish; saves repair it; New Game+ keeps the carried unique's ranks", _f170])
	J.fcall(_f160, [])
	_behind()

## R117: what does not fit the bag waits in town (S.behind).
static func _behind() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq := func(a, b, m = null): J.fcall(J.g(h, "eq"), [str(a), str(b), m])   # lists too
	var full := func(lvl: float):
		J.fcall(J.g(h, "fresh"), [lvl])
		while L_GameData.S.inv.size() < L_GameData.bagMax(): L_GameRuns.addItem("0-ta", null)
		L_GameData.S["behind"] = []
	var fight := func(di := 0.0) -> Dictionary:
		J.fcall(J.g(h, "arena"), [[J.fcall(J.g(h, "foe"), [{"hp": 0.0, "dead": true}])], di])
		return L_GameData.S.run
	J.fcall(test, ["Left behind: a won room's gear waits in town, is taken there with room in the bag, and is kept by a save but not by New Game+", func():
		full.call(5.0)
		fight.call()["loot"] = ["0-wa", "u0", "1-wa"]
		L_GameRuns.roomWon()
		var S_: Dictionary = L_GameData.S
		J.fcall(eq, [S_.behind, [{"id": "0-wa"}, {"id": "1-wa"}], "a unique always fits"])
		L_GameRuns.take_behind("0")
		J.fcall(eq, [S_.behind.size(), 2, "only in town"])
		S_.mode = "town"
		S_.run = null
		L_GameRuns.leave_behind("2-wa", [["atk", 3.0]])
		L_GameRuns.leave_behind(null, null, [45.0, 12345.0])
		var was := JSON.stringify(S_.behind)
		L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(L_Inside.save_text())))
		S_ = L_GameData.S
		J.fcall(eq, [JSON.stringify(S_.behind), was, "a save keeps it"])
		L_UiIcons.ui["tab"] = "gear"
		L_ScreensHero.gear_html()
		var o: Dictionary = L_Screens._lists.gearb
		J.fcall(eq, [o.behind.map(func(t): return [t.a, t.k, t.on]), [["takeleft", "0", true], ["takeleft", "1", true], ["takeleft", "2", true], ["takeleft", "3", true]]])
		L_Inside.press("takeleft", "2")
		J.fcall(ok, [S_.behind.size() == 4 and L_GamePlayer.refused != null, "a full bag refuses at the tile"])
		S_.inv.resize(L_GameData.bagMax() - 4)
		L_Inside.press("takeleft", "3")
		var piece: Dictionary = S_.inv.back()
		J.fcall(eq, [piece.id, L_GameRift.rb_id(12345.0), "the tile showed the right piece"])
		S_.inv.pop_back()
		var again: Dictionary = L_GameRift.makeRiftborn(45.0, 12345.0)
		J.fcall(eq, [JSON.stringify([piece.id, piece.rb, piece.ro]), JSON.stringify([again.id, again.rb, again.ro]), "the piece it was"])
		L_Inside.press("takeleft", "2")
		J.fcall(eq, [JSON.stringify([S_.inv.back().id, S_.inv.back().ro]), JSON.stringify(["2-wa", [["atk", 3.0]]]), "with the lines it had"])
		L_Inside.press("takeleft", "9")
		J.fcall(eq, [S_.behind, [{"id": "0-wa"}, {"id": "1-wa"}]])
		S_["ti"] = {"clr": {"5": 1.0}, "got": {}}
		J.fcall(ok, [L_GamePlayer.startNGP()])
		J.fcall(eq, [L_GameData.S.behind, []])])
	J.fcall(test, ["Left behind: an old save has none, and a damaged list keeps only what the game knows", func():
		J.fcall(J.g(h, "fresh"), [5.0])
		var g: Dictionary = J.json_parse(L_Inside.save_text())
		g.erase("behind")
		J.fcall(eq, [L_GamePlayer.normalizeSave(g).behind, []])
		g["behind"] = [{"id": "nope"}, 3.0, null, {"rb": ["x", 1.0]}, {"rb": [40.0]}, {"id": "0-wa", "ro": [["bad", 1.0]], "u": 5.0}, {"rb": [40.0, 7.0]}]
		J.fcall(eq, [L_GamePlayer.normalizeSave(g).behind, [{"id": "0-wa"}, {"rb": [40.0, 7.0]}]])])
	J.fcall(test, ["Left behind: every other place that gives gear leaves it too", func():
		var from := {
			"expedition": func(): L_GameExp.expHome({"t": {"k": "gate", "di": 0.0}, "units": [J.fcall(J.g(h, "mkMinion"), [{}])], "sp": {"items": ["0-wa"]}, "won": 1.0}),
			"chain": func():
				fight.call()
				L_GameFaithStory.chainGear(),
			"vault": func():
				fight.call()
				L_GameGateRules.quietRoom("treasure"),
			"coffer": func():
				J.fcall(J.g(h, "eventScene"), ["coffer"])
				J.fcall(J.g(h, "fix"), [0.0])
				L_GameGateRules.resolveEvent("open"),
			"rival": func(): L_GameRivalTrials.rivalBeaten({}, fight.call()),
			"siege": func():
				var r: Dictionary = fight.call()
				r.merge({"siege": 1.0, "fallen": []}, true)
				L_GamePhasesTown.siegeWon(r),
			"Riftborn": func(): L_GameRift.makeRiftborn(40.0, 7.0)}
		for k in from:
			full.call(40.0)
			J.fcall(J.g(h, "fix"), [0.5])
			from[k].call()
			J.fcall(eq, [L_GameData.S.behind.size(), 1, k])])
	J.fcall(test, ["A piece won, in the bag or on sale shows what wearing it would change, to the number, sets and lost ones too", func():
		J.fcall(J.g(h, "fresh"), [20.0])
		var S_: Dictionary = L_GameData.S
		S_.equip.weapon = {"u": 801.0, "id": "1-wa", "ro": [["will", 3.0]]}
		L_Screens.reset()
		L_Screens.spoil_place({"u": 802.0, "id": "3-wa", "ro": [["crit", 4.0], ["will", 0.0]]})
		var sp: Dictionary = L_Screens.item_card(0).spoil
		J.fcall(ok, [sp.stats.filter(func(x): return x.k == "will" and x.d == -3).size() == 1 and sp.pow.begins_with("Blade"), "a lost number once"])
		var every := {}   # every number an item or a set gives
		var ids := {}   # slot: a piece of each set in it
		for id in L_GameData.ITEM:
			var d: Dictionary = L_GameData.ITEM[id]
			for k in d.stats: every[k] = true
			if not ids.has(d.slot): ids[d.slot] = {}
			for s in [["g", d.get("set")], ["u", d.get("uset")]]:
				if s[1] != null and not (s[0] == "g" and (J.t(d.get("tower")) or J.t(d.get("rival")))): ids[d.slot][s[0] + str(s[1])] = id
		for B in L_GameGateRules.SET_BONUS + L_GameGateRules.USET.map(func(u): return u.b):
			for p in B:
				for k in B[p]: every[k] = true
		every.erase("margin")
		var bad := []
		var said := 0
		var words := {"Less damage taken": "drp"}
		for k in L_GamePlayer.TBUFF_L:
			if k != "drp": words[L_GamePlayer.TBUFF_L[k][0]] = k
		var num_ := RegEx.create_from_string("<span class=\"(up|down)\"><span class=\"sv\">(?:<span class=\"sg sg-(\\w+)\".*?</svg></span>)?(\\+|&minus;)([0-9.]+)%?</span>(?: ([^<]+))?</span>")
		for id in L_GameData.ITEM:
			var d: Dictionary = L_GameData.ITEM[id]
			var it := {"u": 803.0, "id": id}
			var own := "u" + str(d.uset) if d.get("uset") != null else "g" + str(d.get("set"))
			var wears := [{}]   # nothing; its own set in the other slots; another set whole; its own set but for this slot
			for w in [[own, null], ["g3", "g3"], [own, "g3"], ["u0", "u0"]]:
				var e := {}
				for sl in L_GameData.GEAR_SLOTS:
					var of = w[1] if sl == d.slot else w[0]
					if of != null and ids.get(sl, {}).has(of): e[sl] = {"u": 804.0, "id": ids[sl][of]}
				wears.append(e)
			for e in wears:
				for sl in L_GameData.GEAR_SLOTS: S_.equip[sl] = e.get(sl)
				var was := {}
				for k in every: was[k] = J.n(L_GameData.G__f(k))
				var sets := _sets_on()
				var before := str(S_.equip)
				L_Screens.reset()
				L_Screens.spoil_place(it)
				var c: Dictionary = L_Screens.item_card(0).spoil
				var cmp_ := J.s(L_UiPanels.cmpHTML(it))
				if str(S_.equip) != before: bad.append(id + " changed what is worn")
				S_.equip[d.slot] = it
				var shown := {}
				for x in c.stats:
					if shown.has(x.k): bad.append("%s lists %s twice" % [id, x.k])
					shown[x.k] = x.d if e.get(d.slot) != null else x.n
				var listed := {}   # the bag's and the market's line; in an empty slot it adds to the piece's own numbers
				if e.get(d.slot) == null:
					for k in d.stats: listed[k] = int(d.stats[k])
				var seen := {}
				for x in num_.search_all(cmp_):
					var k: String = x.get_string(2) if x.get_string(2) != "" else words.get(x.get_string(5), "?")
					if seen.has(k) or (x.get_string(1) == "up") != (x.get_string(3) == "+"): bad.append("bag: %s lists %s twice or in the wrong colour" % [id, k])
					seen[k] = true
					listed[k] = listed.get(k, 0) + int(x.get_string(4)) * (1 if x.get_string(3) == "+" else -1)
				for x in c.sets:
					if not cmp_.contains(x.t): bad.append("bag: %s does not say %s" % [id, x.t])
				for k in every:
					if int(J.n(L_GameData.G__f(k)) - was[k]) != listed.get(k, 0): bad.append("bag: %s over %s: %s shown %s, is %s" % [id, e, k, listed.get(k, 0), J.n(L_GameData.G__f(k)) - was[k]])
					if int(J.n(L_GameData.G__f(k)) - was[k]) != shown.get(k, 0): bad.append("%s over %s: %s shown %s, is %s" % [id, e, k, shown.get(k, 0), J.n(L_GameData.G__f(k)) - was[k]])
				if (sets != _sets_on()) != (not c.sets.is_empty()): bad.append("%s over %s: its sets are not said" % [id, e])
				said += c.sets.size()
		J.fcall(eq, [bad.slice(0, 5), []])
		J.fcall(ok, [said > 100])])
	J.fcall(test, ["The boss door says what you get back at it, before the first gate is won and after", func():
		for clr in [{}, {"0": 1.0}]:
			J.fcall(J.g(h, "fresh"), [20.0])
			var S_: Dictionary = L_GameData.S
			L_GameRuns.startRun(0.0)
			S_["slow"] = {}
			J.si(S_.ti, "clr", clr)
			S_.mode = "raise"
			S_.run.doors = ["boss"]
			S_.player.hp = 1.0
			S_.player.mana = 0.0
			L_Screens.reset()
			L_Screens.doors_place()
			var rest: Array = L_Screens._lists.doors.rest
			L_GameRuns.descend("boss")
			J.fcall(eq, [rest.map(func(x): return x.n), [100, 100] if clr.is_empty() else [15, 25]])
			var hp := J.n(L_GamePlayer.pMax())
			J.fcall(eq, [J.n(S_.player.hp), minf(hp, 1.0 + roundf(hp * 0.15)) if rest[0].n == 15 else hp])])
	J.fcall(test, ["Every trophy has a Turkish name", func():
		J.fcall(J.g(h, "fresh"), [1.0])
		var bad = L_GameSkillsMarket.TROPHY.values().map(func(t): return t.name).filter(func(n): return L_UiView.trText(n) == n)
		J.fcall(eq, [bad, []])])

static func _sets_on() -> Array:   # how far each set is on: 0, 2 or 3
	var out := []
	for i in L_GameGateRules.SET_BONUS.size(): out.append(int(L_GameGateRules.setCount(float(i))))
	for i in L_GameGateRules.USET.size(): out.append(int(L_GameGateRules.usetCount(float(i))))
	return out.map(func(n): return n if n > 1 else 0)

static var _RE0 = J.re("bag is full", "")
static var _RE1 = J.re("class=\"up\"", "")
static var _RE2 = J.re("Will", "")
static var _RE3 = J.re("class=\"down\"", "")
static var _RE4 = J.re("empty", "")
static var _RE5 = J.re("junk", "")
static var _RE12 = J.re("Bleeding 2", "")
static var _RE13 = J.re("5 damage a turn", "")
static var _RE14 = J.re("Poisoned 3", "")
static var _RE15 = J.re("class=\"pills\"", "")
static var _RE16 = J.re("Cursed:", "")
static var _RE17 = J.re("Blood-blessed", "")
static var _RE18 = J.re("data-a=\"event\"", "")
static var _RE19 = J.re("Choir of Bones set \\(2\\/3 worn\\)", "")
static var _RE21 = J.re("class=\"on\">3:", "")
static var _RE22 = J.re("set \\(", "")
static var _RE23 = J.re("Scavenger|Drowned Vigil", "")
static var _RE28 = J.re("data-a=\"enchadd\"", "")
static var _RE29 = J.re("Salvaged", "")
static var _RE30 = J.re("^Loadout restored: Loadout 2\\. Could not restore: .+ \\(gone\\), .+ \\(held by a minion\\), Ana \\(gone\\)\\.$", "")
static var _RE31 = J.re("h-lo", "")
static var _RE36 = J.re("data-a=\"awaken\"[^>]*disabled", "")
