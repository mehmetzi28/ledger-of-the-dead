# Translated from src/groups/combat.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_Combat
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
		var seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var _seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var _fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var _setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var _corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var _raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var _wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var _give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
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
				var t = J.fcall(foe, [{"hp": 10000.0}])
				J.fcall(arena, [[t]])
				J.fcall(fix, [0.5])
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P_ is Dictionary: P_["mana"] = 0.0
				else: J.sk(P_, "mana", 0.0)
				var d = J.fcall(H, [(J.n(L_GamePlayer.pAtk()) * J.n(L_GameData.pierceMul(L_GamePlayer.strPen())))])
				L_GameRuns.act("strike")
				J.fcall(eq, [(t.get("hp") if t is Dictionary else J.g(t, "hp")), (10000.0 - J.n(d))])
				J.fcall(eq, [d, 9.0, "Strength pierces a little armor"])
				J.fcall(eq, [(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 4.0, "+3 strike, +1 per turn"])
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 2.0])
				J.fcall(eq, [(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) - 1.0), "the foe hits back for 1"])
			var _f5 = func():
				var t_1 = J.fcall(foe, [{"hp": 10000.0}])
				J.fcall(arena, [[t_1]])
				J.fcall(fix, [0.5])
				var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__1 is Dictionary: P__1["mana"] = 7.0
				else: J.sk(P__1, "mana", 7.0)
				L_GameRuns.act("siphon")
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 1.0, "no turn spent"])
				J.fcall(eq, [(P__1.get("mana") if P__1 is Dictionary else J.g(P__1, "mana")), 7.0])
				if P__1 is Dictionary: P__1["mana"] = 20.0
				else: J.sk(P__1, "mana", 20.0)
				if P__1 is Dictionary: P__1["hp"] = 10.0
				else: J.sk(P__1, "hp", 10.0)
				var d_1 = J.fcall(H, [(J.n(L_GamePlayer.pSiph()) * J.n(L_GameData.pierceMul(L_GamePhasesTown.SIPHON_PIERCE)))])
				L_GameRuns.act("siphon")
				J.fcall(eq, [(t_1.get("hp") if t_1 is Dictionary else J.g(t_1, "hp")), (10000.0 - J.n(d_1))])
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls"), 1.0, "a Soul"])
				J.fcall(eq, [(P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")), ((10.0 + J.m_round((J.n(d_1) * 0.35))) - 1.0)])
				J.fcall(eq, [(P__1.get("mana") if P__1 is Dictionary else J.g(P__1, "mana")), ((20.0 - 8.0) + 1.0)])
			var _f6 = func():
				J.fcall(arena, [[J.fcall(foe, [{"atk": 1.0}])]])
				J.fcall(fix, [0.5])
				var P__2 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__2 is Dictionary: P__2["mana"] = 20.0
				else: J.sk(P__2, "mana", 20.0)
				L_GameRuns.act("ward")
				J.fcall(eq, [(P__2.get("shield") if P__2 is Dictionary else J.g(P__2, "shield")), (J.m_min_v([J.m_round((J.n(L_GamePlayer.pMax()) * 0.6)), L_GamePlayer.pWard()]) - 1.0)])
				J.fcall(eq, [(P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), L_GamePlayer.pMax()])
				if P__2 is Dictionary: P__2["mana"] = 60.0
				else: J.sk(P__2, "mana", 60.0)
				var i = 0.0
				var _first7 = true
				while true:
					if not _first7:
						i = J.n(i) + 1.0
						pass
					_first7 = false
					if not (J.lt(i, 5.0)):
						break
					L_GameRuns.act("ward")
					pass
				J.fcall(ok, [J.le((P__2.get("shield") if P__2 is Dictionary else J.g(P__2, "shield")), J.m_round((J.n(L_GamePlayer.pMax()) * 0.6)))])
				if P__2 is Dictionary: P__2["mana"] = 5.0
				else: J.sk(P__2, "mana", 5.0)
				var s = (P__2.get("shield") if P__2 is Dictionary else J.g(P__2, "shield"))
				L_GameRuns.act("ward")
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 7.0, "not enough mana: no turn"])
				J.fcall(ok, [J.eq((P__2.get("shield") if P__2 is Dictionary else J.g(P__2, "shield")), s)])
			var _f8 = func():
				var e = J.fcall(foe, [{"hp": 100.0}])
				J.fcall(arena, [[e]])
				if e is Dictionary: e["shield"] = 8.0
				else: J.sk(e, "shield", 8.0)
				L_GameRuns.hurtFoe(e, 10.0)
				J.fcall(eq, [(e.get("shield") if e is Dictionary else J.g(e, "shield")), 0.0])
				J.fcall(eq, [(e.get("hp") if e is Dictionary else J.g(e, "hp")), 98.0])
				if e is Dictionary: e["curse"] = {"mul": 1.5, "t": 3.0}
				else: J.sk(e, "curse", {"mul": 1.5, "t": 3.0})
				L_GameRuns.hurtFoe(e, 10.0)
				J.fcall(eq, [(e.get("hp") if e is Dictionary else J.g(e, "hp")), 83.0])
				L_GameRuns.hurtFoe(e, 1000.0)
				J.fcall(eq, [(e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0, "HP never goes below zero"])
			var _f9 = func():
				var t_2 = J.fcall(foe, [{"hp": 1.0, "lvl": 1.0}])
				J.fcall(arena, [[t_2]])
				J.fcall(fix, [0.5])
				L_GameRuns.act("strike")
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
				J.fcall(eq, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses")), 1.0])
				J.fcall(eq, [J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "kills"), 1.0])
				J.fcall(eq, [J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat"), 1.0])
				J.fcall(eq, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp"), L_GameRuns.killXp(t_2)])
				J.fcall(ok, [J.gt(J.g(L_GameData.S, "gold"), 0.0), "gold banked"])
				J.fcall(eq, [J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), 0.0), "base"), "Tunnel Rat"])
				J.fcall(ok, [(not J.t(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), 0.0), "tried")))])
			return J.fcall(J.get_global("steps"), [["Strike hits through armor, gives mana and ends the turn", _f4], ["Soul Siphon needs 8 mana, drains and heals", _f5], ["Bone Ward shields you (capped at 60% max HP) and soaks hits first", _f6], ["foe shields soak damage before HP, curses add damage", _f8], ["a kill leaves a body, counts for the quest and bestiary, and wins the room", _f9]])
		J.fcall(test, ["Combat: Strike hits through armor, gives mana and ends the turn; Soul Siphon needs 8 mana, drains and heals (and 3 more)", _f3])
		var _f10 = func():
			var _f11 = func():
				J.fcall(arena, [[J.fcall(foe, [{"atk": 9999.0}])]])
				J.fcall(fix, [0.5])
				var P__3 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__3 is Dictionary: P__3["xp"] = 50.0
				else: J.sk(P__3, "xp", 50.0)
				if P__3 is Dictionary: P__3["hp"] = 1.0
				else: J.sk(P__3, "hp", 1.0)
				J.sk_acc((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "gold", 25.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph", {"Tunnel Rat": 2.0})
				J.sk_acc(L_GameData.S, "gold", 7.0)
				L_GameRuns.act("strike")
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"])
				J.fcall(eq, [(P__3.get("xp") if P__3 is Dictionary else J.g(P__3, "xp")), (50.0 - J.m_round((J.n(J.fcall(L_GameData.need, [1.0])) * J.n((L_GameData.DIFF.get("deathXp") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "deathXp"))))))])
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "gold"), 0.0])
				J.fcall(eq, [J.length_(J.call_static("Object", "keys", [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "troph")])), 0.0])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 7.0])
				J.fcall(eq, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "deaths"), 1.0])
				L_GameRuns.returnTown()
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
				J.fcall(eq, [(P__3.get("hp") if P__3 is Dictionary else J.g(P__3, "hp")), L_GamePlayer.pMax()])
			var _f12 = func():
				J.fcall(arena, [[J.fcall(foe, [{"hp": 1.0}])]])
				J.fcall(fix, [0.5])
				L_GameRuns.act("strike")
				var P__4 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__4 is Dictionary: P__4["hp"] = 10.0
				else: J.sk(P__4, "hp", 10.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {"spear": 2.0})
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence", 2.0)
				L_GameRuns.descend()
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"), 1.0])
				J.fcall(eq, [(P__4.get("hp") if P__4 is Dictionary else J.g(P__4, "hp")), (10.0 + J.m_round((J.n(L_GamePlayer.pMax()) * J.n((L_GameData.DIFF.get("heal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "heal"))))))])
				J.fcall(eq, [J.length_(J.call_static("Object", "keys", [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd")])), 0.0])
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "silence"), 0.0])
				J.fcall(eq, [J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")), 3.0])
				L_GameRuns.flee()
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
				J.fcall(eq, [(P__4.get("hp") if P__4 is Dictionary else J.g(P__4, "hp")), L_GamePlayer.pMax()])
				var _f13 = func(n = null):
					return J.mc_test(_RE0, (n.get("m") if n is Dictionary else J.g(n, "m")))
				J.fcall(ok, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f13)])
			var _f14 = func():
				var P__5 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P__5.get("stats") if P__5 is Dictionary else J.g(P__5, "stats")), "strength", 400.0)
				J.sk((P__5.get("stats") if P__5 is Dictionary else J.g(P__5, "stats")), "constitution", 300.0)
				if P__5 is Dictionary: P__5["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__5, "hp", L_GamePlayer.pMax())
				L_GameRuns.startRun(0.0)
				var n_1 = 0.0
				while true:
					var _t16 = J.n(n_1)
					n_1 = _t16 + 1.0
					if not ((_t16 < 300.0)):
						break
					if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
						L_GameRuns.act("strike")
						pass
					else:
						if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
							if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")):
								break
								pass
							L_GameRuns.descend()
							pass
						else:
							break
							pass
					pass
				J.fcall(ok, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared"), "cleared"])
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"), 3.0])
				J.fcall(eq, [J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 0.0), 1.0])
				J.fcall(eq, [J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "clears"), 1.0])
				J.fcall(ok, [J.ge(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "The Rat King"), 1.0)])
				L_GameRuns.returnTown()
				L_GamePlayer.checkTitles()
				J.fcall(ok, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "g0"), "Ratcatcher title"])
			var _f17 = func():
				var md = J.fcall(foe, [{"role": "mender", "atk": 10.0, "hp": 10000.0}])
				var hurt = J.fcall(foe, [{"hp": 10.0, "maxHp": 100.0}])
				J.fcall(arena, [[md, hurt]])
				J.fcall(fix, [0.5])
				L_GameRuns.act("strike")
				J.fcall(eq, [(hurt.get("hp") if hurt is Dictionary else J.g(hurt, "hp")), (10.0 + J.m_round(((10.0 * 0.9) * (1.0 - J.n(J.gi((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), 0.0))))))])
			return J.fcall(J.get_global("steps"), [["falling ends the run, costs XP and the room's gold and trophies", _f11], ["going deeper heals a little and resets cooldowns; leaving heals fully", _f12], ["a strong necromancer clears the whole Rat Warren", _f14], ["foe menders heal hurt allies, weakened by armor", _f17]])
		J.fcall(test, ["Combat: falling ends the run, costs XP and the room's gold and trophies; going deeper heals a little and resets cooldowns; leaving heals fully (and 2 more)", _f10])
		var _f18 = func():
			var _f19 = func():
				var a = J.fcall(foe, [{"hp": 10000.0}])
				var b = J.fcall(foe, [{"hp": 10000.0}])
				J.fcall(arena, [[a, b]])
				J.fcall(fix, [0.5])
				var md_1 = J.fcall(mkMinion, [{"role": "mender"}])
				if md_1 is Dictionary: md_1["atk"] = 20.0
				else: J.sk(md_1, "atk", 20.0)
				var rp = J.fcall(mkMinion, [{"role": "reaper"}])
				if rp is Dictionary: rp["atk"] = 100.0
				else: J.sk(rp, "atk", 100.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 10.0)
				L_GameRuns.act("strike")
				J.fcall(ok, [J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), ((10.0 + 18.0) - 2.0)), "healed by the mender"])
				var d_2 = J.fcall(H, [(100.0 * J.n(L_GameData.dmgMul()))])
				J.fcall(eq, [(b.get("hp") if b is Dictionary else J.g(b, "hp")), (10000.0 - J.m_round((J.n(d_2) * 0.5)))])
			var _f20 = func():
				J.fcall(arena, [[J.fcall(foe, [{"hp": 1000000.0, "atk": 1.0, "role": "striker"}])]])
				J.fcall(seed_, [5.0])
				var v = J.fcall(mkMinion, [{"role": "vanguard"}])
				if v is Dictionary: v["hp"] = 1000000.0
				else: J.sk(v, "hp", 1000000.0)
				if v is Dictionary: v["maxHp"] = 1000000.0
				else: J.sk(v, "maxHp", 1000000.0)
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "constitution", 10000.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				var onV = 0.0
				var i_1 = 0.0
				var _first21 = true
				while true:
					if not _first21:
						i_1 = J.n(i_1) + 1.0
						pass
					_first21 = false
					if not (J.lt(i_1, 300.0)):
						break
					var h = (v.get("hp") if v is Dictionary else J.g(v, "hp"))
					L_GameRuns.act("strike")
					if J.lt((v.get("hp") if v is Dictionary else J.g(v, "hp")), h):
						onV = J.n(onV) + 1.0
						pass
					pass
				J.fcall(ok, [(J.lt(onV, 260.0) if J.t(J.gt(onV, 170.0)) else J.gt(onV, 170.0)), (("vanguard took " + J.s(onV)) + " of 300 blows")])
			var _f22 = func():
				var a_1 = J.fcall(foe, [{"hp": 1.0}])
				var b_1 = J.fcall(foe, [{"hp": 1000.0}])
				J.fcall(arena, [[a_1, b_1]])
				L_GameRuns.setTarget((b_1.get("id") if b_1 is Dictionary else J.g(b_1, "id")))
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"), (b_1.get("id") if b_1 is Dictionary else J.g(b_1, "id"))])
				L_GameRuns.setTarget("nope")
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "target"), (b_1.get("id") if b_1 is Dictionary else J.g(b_1, "id"))])
				L_GameRuns.setTarget((a_1.get("id") if a_1 is Dictionary else J.g(a_1, "id")))
				J.fcall(fix, [0.5])
				L_GameRuns.act("strike")
				J.fcall(eq, [J.g(L_GameRuns.currentTarget(), "id"), (b_1.get("id") if b_1 is Dictionary else J.g(b_1, "id"))])
			var _f23 = func():
				L_GameRuns.act("strike")
				J.fcall(eq, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
				J.fcall(arena, [[J.fcall(foe, [])]])
				L_GameRuns.act("dance")
				J.fcall(eq, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 1.0])
			return J.fcall(J.get_global("steps"), [["minion menders heal you, reapers cleave a second foe", _f19], ["vanguards draw most enemy blows", _f20], ["the target can be chosen and moves on when it dies", _f22], ["nothing happens on unknown actions or outside battle", _f23]])
		J.fcall(test, ["Combat: minion menders heal you, reapers cleave a second foe; vanguards draw most enemy blows; the target can be chosen and moves on when it dies (and 1 more)", _f18])
	J.fcall(_f1, [])
	var _f24 = func():
		var _d25 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d25.get("test") if _d25 is Dictionary else J.g(_d25, "test"))
		var ok_1 = (_d25.get("ok") if _d25 is Dictionary else J.g(_d25, "ok"))
		var eq_1 = (_d25.get("eq") if _d25 is Dictionary else J.g(_d25, "eq"))
		var near_1 = (_d25.get("near") if _d25 is Dictionary else J.g(_d25, "near"))
		var _finite_1 = (_d25.get("finite") if _d25 is Dictionary else J.g(_d25, "finite"))
		var _fmt_1 = (_d25.get("fmt") if _d25 is Dictionary else J.g(_d25, "fmt"))
		var _BAD_TEXT_1 = (_d25.get("BAD_TEXT") if _d25 is Dictionary else J.g(_d25, "BAD_TEXT"))
		var _cleanHTML_1 = (_d25.get("cleanHTML") if _d25 is Dictionary else J.g(_d25, "cleanHTML"))
		var _mulberry32_1 = (_d25.get("mulberry32") if _d25 is Dictionary else J.g(_d25, "mulberry32"))
		var _seed__1 = (_d25.get("seed") if _d25 is Dictionary else J.g(_d25, "seed"))
		var fix_1 = (_d25.get("fix") if _d25 is Dictionary else J.g(_d25, "fix"))
		var seq_1 = (_d25.get("seq") if _d25 is Dictionary else J.g(_d25, "seq"))
		var _H_1 = (_d25.get("H") if _d25 is Dictionary else J.g(_d25, "H"))
		var fresh_1 = (_d25.get("fresh") if _d25 is Dictionary else J.g(_d25, "fresh"))
		var _setLvl_1 = (_d25.get("setLvl") if _d25 is Dictionary else J.g(_d25, "setLvl"))
		var foe_1 = (_d25.get("foe") if _d25 is Dictionary else J.g(_d25, "foe"))
		var arena_1 = (_d25.get("arena") if _d25 is Dictionary else J.g(_d25, "arena"))
		var mkMinion_1 = (_d25.get("mkMinion") if _d25 is Dictionary else J.g(_d25, "mkMinion"))
		var _corpse_1 = (_d25.get("corpse") if _d25 is Dictionary else J.g(_d25, "corpse"))
		var _raiseScene_1 = (_d25.get("raiseScene") if _d25 is Dictionary else J.g(_d25, "raiseScene"))
		var _wear_1 = (_d25.get("wear") if _d25 is Dictionary else J.g(_d25, "wear"))
		var _give_1 = (_d25.get("give") if _d25 is Dictionary else J.g(_d25, "give"))
		var _canon_1 = (_d25.get("canon") if _d25 is Dictionary else J.g(_d25, "canon"))
		var _firstDiff_1 = (_d25.get("firstDiff") if _d25 is Dictionary else J.g(_d25, "firstDiff"))
		var renderAll_1 = (_d25.get("renderAll") if _d25 is Dictionary else J.g(_d25, "renderAll"))
		var _TABS_1 = (_d25.get("TABS") if _d25 is Dictionary else J.g(_d25, "TABS"))
		var _richState_1 = (_d25.get("richState") if _d25 is Dictionary else J.g(_d25, "richState"))
		var _invariants_1 = (_d25.get("invariants") if _d25 is Dictionary else J.g(_d25, "invariants"))
		var _NODE_1 = (_d25.get("NODE") if _d25 is Dictionary else J.g(_d25, "NODE"))
		var bossFight_1 = (_d25.get("bossFight") if _d25 is Dictionary else J.g(_d25, "bossFight"))
		var _earn_1 = (_d25.get("earn") if _d25 is Dictionary else J.g(_d25, "earn"))
		var _eventScene_1 = (_d25.get("eventScene") if _d25 is Dictionary else J.g(_d25, "eventScene"))
		var _cursedRun_1 = (_d25.get("cursedRun") if _d25 is Dictionary else J.g(_d25, "cursedRun"))
		var _wonRoom_1 = (_d25.get("wonRoom") if _d25 is Dictionary else J.g(_d25, "wonRoom"))
		var _master_1 = (_d25.get("master") if _d25 is Dictionary else J.g(_d25, "master"))
		var _board_1 = (_d25.get("board") if _d25 is Dictionary else J.g(_d25, "board"))
		var cdx_1 = (_d25.get("cdx") if _d25 is Dictionary else J.g(_d25, "cdx"))
		var _f26 = func():
			var _f27 = func():
				var t_3 = J.fcall(foe_1, [{"hp": 1000.0}])
				J.fcall(arena_1, [[t_3]])
				L_GameGateRules.addDot(t_3, "poison", 10.0, 2.0)
				L_GameGateRules.addDot(t_3, "poison", 6.0, 3.0)
				J.fcall(eq_1, [J.g(J.g((t_3.get("dots") if t_3 is Dictionary else J.g(t_3, "dots")), "poison"), "d"), 10.0])
				J.fcall(eq_1, [J.g(J.g((t_3.get("dots") if t_3 is Dictionary else J.g(t_3, "dots")), "poison"), "t"), 3.0])
				L_GameGateRules.addDot(t_3, "poison", 0.2, 5.0)
				J.fcall(eq_1, [J.g(J.g((t_3.get("dots") if t_3 is Dictionary else J.g(t_3, "dots")), "poison"), "t"), 3.0, "tiny doses are ignored"])
				var pk = J.m_round((10.0 * (1.0 - J.n(L_GameData.foeRes(t_3, "rot")))))
				L_GameGateRules.tickDots()
				J.fcall(eq_1, [(t_3.get("hp") if t_3 is Dictionary else J.g(t_3, "hp")), (1000.0 - J.n(pk))])
				L_GameGateRules.tickDots()
				L_GameGateRules.tickDots()
				J.fcall(eq_1, [(t_3.get("hp") if t_3 is Dictionary else J.g(t_3, "hp")), (1000.0 - (3.0 * J.n(pk)))])
				J.fcall(eq_1, [(t_3.get("dots") if t_3 is Dictionary else J.g(t_3, "dots")), null])
				var dead = J.fcall(foe_1, [{"hp": 0.0}])
				L_GameGateRules.addDot(dead, "poison", 5.0, 3.0)
				J.fcall(eq_1, [(dead.get("dots") if dead is Dictionary else J.g(dead, "dots")), null, "the dead cannot be poisoned"])
			var _f28 = func():
				J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 1000000.0}])]])
				var P__6 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__6 is Dictionary: P__6["shield"] = 500.0
				else: J.sk(P__6, "shield", 500.0)
				L_GameGateRules.addDot(P__6, "bleed", 7.0, 2.0)
				L_GameGateRules.tickDots()
				J.fcall(eq_1, [(P__6.get("hp") if P__6 is Dictionary else J.g(P__6, "hp")), (J.n(L_GamePlayer.pMax()) - 7.0)])
				J.fcall(eq_1, [(P__6.get("shield") if P__6 is Dictionary else J.g(P__6, "shield")), 500.0])
				var m = J.fcall(mkMinion_1, [{}])
				if m is Dictionary: m["hp"] = 3.0
				else: J.sk(m, "hp", 3.0)
				L_GameGateRules.addDot(m, "burn", 10.0, 2.0)
				L_GameGateRules.tickDots()
				J.fcall(eq_1, [(m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0])
				var _f29 = func(l = null):
					return J.mc_test(_RE1, (l.get("m") if l is Dictionary else J.g(l, "m")))
				J.fcall(ok_1, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f29)])
				if P__6 is Dictionary: P__6["shield"] = 0.0
				else: J.sk(P__6, "shield", 0.0)
				if P__6 is Dictionary: P__6["hp"] = 5.0
				else: J.sk(P__6, "hp", 5.0)
				L_GameGateRules.addDot(P__6, "bleed", 50.0, 2.0)
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("strike")
				J.fcall(eq_1, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat", "bled out"])
			var _f30 = func():
				var s_1 = J.fcall(foe_1, [{"role": "striker", "atk": 20.0, "hp": 1000000.0}])
				J.fcall(arena_1, [[s_1]])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "constitution", 200.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				J.fcall(seq_1, [[0.5, 0.9, 0.5, 0.5, 0.1], 0.5])
				L_GameRuns.act("strike")
				J.fcall(ok_1, [(J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "dots"), "bleed") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "dots")) else J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "dots")), "bleeding after a crit"])
				J.fcall(eq_1, [J.g(J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "dots"), "bleed"), "d"), 6.0])
				J.fcall(fresh_1, [])
				var b_2 = J.fcall(bossFight_1, [2.0])
				var m_1 = J.fcall(mkMinion_1, [{}])
				if m_1 is Dictionary: m_1["maxHp"] = 100000.0
				else: J.sk(m_1, "maxHp", 100000.0)
				if m_1 is Dictionary: m_1["hp"] = 100000.0
				else: J.sk(m_1, "hp", 100000.0)
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "constitution", 500.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				L_GameGateRules.fireAbility(b_2)
				J.fcall(ok_1, [J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "dots"), "burn")])
				J.fcall(ok_1, [J.g((m_1.get("dots") if m_1 is Dictionary else J.g(m_1, "dots")), "burn")])
			var _f31 = func():
				var t_4 = J.fcall(foe_1, [{"hp": 1000000.0}])
				J.fcall(arena_1, [[t_4], 3.0])
				var m_2 = J.fcall(mkMinion_1, [{"traits": ["venom"]}])
				if m_2 is Dictionary: m_2["atk"] = 200.0
				else: J.sk(m_2, "atk", 200.0)
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("strike")
				J.fcall(ok_1, [(J.g((t_4.get("dots") if t_4 is Dictionary else J.g(t_4, "dots")), "poison") if J.t((t_4.get("dots") if t_4 is Dictionary else J.g(t_4, "dots"))) else (t_4.get("dots") if t_4 is Dictionary else J.g(t_4, "dots")))])
				J.fcall(eq_1, [J.g(J.g((t_4.get("dots") if t_4 is Dictionary else J.g(t_4, "dots")), "poison"), "d"), J.m_round(((200.0 * 0.15) * J.n(L_GameData.pierceMul(0.5))))])
				J.fcall(ok_1, [(L_GameSkillsMarket.TRAITS.get("venom") if L_GameSkillsMarket.TRAITS is Dictionary else J.g(L_GameSkillsMarket.TRAITS, "venom"))])
			return J.fcall(J.get_global("steps"), [["a new dose refreshes, it ticks each turn, then wears off", _f27], ["bleeding ignores your ward, can down minions, and can kill you", _f28], ["enemy striker crits cause bleeding, Cinder Wave burns", _f30], ["Venomous minions poison what they hit", _f31]])
		J.fcall(test_1, ["Status: a new dose refreshes, it ticks each turn, then wears off; bleeding ignores your ward, can down minions, and can kill you (and 2 more)", _f26])
		var _f32 = func():
			var _f33 = func():
				J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 1000000.0}])]])
				var P__7 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp", 2.0)
				L_GameGateRules.addDot(P__7, "bleed", 5.0, 3.0)
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("pot:hp")
				J.fcall(eq_1, [(P__7.get("dots") if P__7 is Dictionary else J.g(P__7, "dots")), null, "drinkable even at full HP when bleeding"])
				J.fcall(eq_1, [J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp"), 1.0])
				var m_3 = J.fcall(mkMinion_1, [{}])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "mend", 1.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 100.0)
				J.fcall(ok_1, [(not J.t(L_GameSkillsMarket.canUse("mend")))])
				L_GameGateRules.addDot(m_3, "burn", 5.0, 3.0)
				L_GameGateRules.addDot(P__7, "burn", 5.0, 3.0)
				J.fcall(ok_1, [L_GameSkillsMarket.canUse("mend"), "usable to cure alone"])
				L_GameRuns.act("sk:mend")
				J.fcall(eq_1, [(m_3.get("dots") if m_3 is Dictionary else J.g(m_3, "dots")), null])
				J.fcall(eq_1, [(P__7.get("dots") if P__7 is Dictionary else J.g(P__7, "dots")), null])
			var _f34 = func():
				J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 0.0, "dead": true}])]])
				J.fcall(fix_1, [0.5])
				var m_4 = J.fcall(mkMinion_1, [{}])
				L_GameGateRules.addDot((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "bleed", 3.0, 3.0)
				L_GameGateRules.addDot(m_4, "poison", 3.0, 3.0)
				var snap = L_GamePlayer.snapshot()
				J.fcall(eq_1, [J.g((snap.get("player") if snap is Dictionary else J.g(snap, "player")), "dots"), null])
				J.fcall(eq_1, [J.g(J.gi((snap.get("army") if snap is Dictionary else J.g(snap, "army")), 0.0), "dots"), null])
				J.fcall(ok_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "dots"), "live game untouched"])
				L_GameRuns.roomWon()
				L_GameRuns.descend()
				J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "dots"), null])
				J.fcall(eq_1, [(m_4.get("dots") if m_4 is Dictionary else J.g(m_4, "dots")), null])
				L_GameGateRules.addDot((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "bleed", 3.0, 3.0)
				L_GameRuns.flee()
				J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "dots"), null])
				J.fcall(eq_1, [J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 2.0, "dots": {"bleed": {"d": 9.0, "t": 9.0}}}, "army": [{"role": "striker", "lvl": 1.0, "rankI": 0.0, "name": "Imp", "dots": {"poison": {"d": 1.0, "t": 1.0}}}]}), "player"), "dots"), null])
			var _f35 = func():
				var t_5 = J.fcall(foe_1, [{"hp": 1000000.0}])
				J.fcall(arena_1, [[t_5]])
				var P__8 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P__8.get("stats") if P__8 is Dictionary else J.g(P__8, "stats")), "constitution", 300.0)
				if P__8 is Dictionary: P__8["hp"] = 10.0
				else: J.sk(P__8, "hp", 10.0)
				var h0 = L_GameRuns.healAlly(P__8, 100.0)
				if P__8 is Dictionary: P__8["hp"] = 10.0
				else: J.sk(P__8, "hp", 10.0)
				L_GameGateRules.addDot(P__8, "blight", 5.0, 2.0)
				var h1 = L_GameRuns.healAlly(P__8, 100.0)
				J.fcall(eq_1, [h1, J.m_round((J.n(h0) * J.n(L_GameGateRules.BLIGHT_HEAL)))])
				J.fcall(ok_1, [(J.g((L_GameGateRules.DOTS.get("blight") if L_GameGateRules.DOTS is Dictionary else J.g(L_GameGateRules.DOTS, "blight")), "tip") if J.t((L_GameGateRules.DOTS.get("blight") if L_GameGateRules.DOTS is Dictionary else J.g(L_GameGateRules.DOTS, "blight"))) else (L_GameGateRules.DOTS.get("blight") if L_GameGateRules.DOTS is Dictionary else J.g(L_GameGateRules.DOTS, "blight")))])
				var mnd = J.fcall(foe_1, [{"role": "mender", "atk": 100.0, "hp": 1000.0}])
				var hurt_1 = J.fcall(foe_1, [{"hp": 1000.0}])
				J.fcall(arena_1, [[mnd, hurt_1]])
				if hurt_1 is Dictionary: hurt_1["hp"] = 100.0
				else: J.sk(hurt_1, "hp", 100.0)
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("strike")
				var g0 = (J.n((hurt_1.get("hp") if hurt_1 is Dictionary else J.g(hurt_1, "hp"))) - 100.0)
				if hurt_1 is Dictionary: hurt_1["hp"] = 100.0
				else: J.sk(hurt_1, "hp", 100.0)
				L_GameGateRules.addDot(hurt_1, "blight", 1.0, 5.0)
				L_GameRuns.act("strike")
				J.fcall(ok_1, [(J.m_abs((((J.n((hurt_1.get("hp") if hurt_1 is Dictionary else J.g(hurt_1, "hp"))) - 100.0) + 1.0) - (J.n(g0) * J.n(L_GameGateRules.BLIGHT_HEAL)))) <= 2.0), "the mender heals half"])
			return J.fcall(J.get_global("steps"), [["a Healing Draught cures you, Dark Mending cures your whole side", _f33], ["effects end when you leave a room and never reach a save", _f34], ["Blight is a wound that halves healing, for you and for a foe mender", _f35]])
		J.fcall(test_1, ["Status: a Healing Draught cures you, Dark Mending cures your whole side; effects end when you leave a room and never reach a save (and 1 more)", _f32])
		var _f36 = func():
			var _f37 = func():
				var t_6 = J.fcall(foe_1, [{"hp": 1000000.0}])
				J.fcall(arena_1, [[t_6]])
				L_GameRuns.hurtFoe(t_6, 100.0)
				J.fcall(eq_1, [(1000000.0 - J.n((t_6.get("hp") if t_6 is Dictionary else J.g(t_6, "hp")))), 100.0])
				L_GameGateRules.addSt(t_6, "sundered", 2.0)
				L_GameRuns.hurtFoe(t_6, 100.0)
				J.fcall(eq_1, [(1000000.0 - J.n((t_6.get("hp") if t_6 is Dictionary else J.g(t_6, "hp")))), 225.0])
				L_GameGateRules.addSt(t_6, "chilled", 2.0)
				L_GameRuns.hurtFoe(t_6, 100.0)
				J.fcall(eq_1, [(1000000.0 - J.n((t_6.get("hp") if t_6 is Dictionary else J.g(t_6, "hp")))), (225.0 + 150.0)])
				var P__9 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.sk((P__9.get("stats") if P__9 is Dictionary else J.g(P__9, "stats")), "constitution", 300.0)
				if P__9 is Dictionary: P__9["shield"] = 0.0
				else: J.sk(P__9, "shield", 0.0)
				if P__9 is Dictionary: P__9["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__9, "hp", L_GamePlayer.pMax())
				L_GameRuns.hurtAlly(P__9, 100.0)
				var a_2 = (J.n(L_GamePlayer.pMax()) - J.n((P__9.get("hp") if P__9 is Dictionary else J.g(P__9, "hp"))))
				if P__9 is Dictionary: P__9["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__9, "hp", L_GamePlayer.pMax())
				L_GameGateRules.addSt(P__9, "sundered", 2.0)
				L_GameRuns.hurtAlly(P__9, 100.0)
				J.fcall(ok_1, [J.gt((J.n(L_GamePlayer.pMax()) - J.n((P__9.get("hp") if P__9 is Dictionary else J.g(P__9, "hp")))), a_2), "you take more too"])
				L_GameGateRules.clearSt(P__9)
				var f = J.fcall(foe_1, [{"atk": 100.0, "hp": 1000000.0}])
				J.fcall(arena_1, [[f]])
				J.sk((P__9.get("stats") if P__9 is Dictionary else J.g(P__9, "stats")), "constitution", 300.0)
				if P__9 is Dictionary: P__9["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__9, "hp", L_GamePlayer.pMax())
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("strike")
				var d0 = (J.n(L_GamePlayer.pMax()) - J.n((P__9.get("hp") if P__9 is Dictionary else J.g(P__9, "hp"))))
				if P__9 is Dictionary: P__9["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__9, "hp", L_GamePlayer.pMax())
				L_GameGateRules.addSt(f, "hexed", 2.0)
				L_GameRuns.act("strike")
				J.fcall(near_1, [(J.n(L_GamePlayer.pMax()) - J.n((P__9.get("hp") if P__9 is Dictionary else J.g(P__9, "hp")))), (J.n(d0) * J.n(L_GameGateRules.HEX_MUL)), 2.0])
				J.fcall(eq_1, [J.g((f.get("st") if f is Dictionary else J.g(f, "st")), "hexed"), 1.0, "ticks at the end of the turn"])
				L_GameRuns.act("strike")
				J.fcall(eq_1, [(f.get("st") if f is Dictionary else J.g(f, "st")), null, "and wears off"])
				L_GameGateRules.addSt(P__9, "hexed", 2.0)
				var m_5 = J.fcall(mkMinion_1, [{}])
				L_GameGateRules.addSt(m_5, "hasted", 2.0)
				var snap_1 = L_GamePlayer.snapshot()
				J.fcall(eq_1, [J.g((snap_1.get("player") if snap_1 is Dictionary else J.g(snap_1, "player")), "st"), null])
				J.fcall(eq_1, [J.g(J.gi((snap_1.get("army") if snap_1 is Dictionary else J.g(snap_1, "army")), 0.0), "st"), null])
				J.fcall(eq_1, [J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 2.0, "st": {"hexed": 3.0}}, "army": [{"role": "striker", "lvl": 1.0, "rankI": 0.0, "name": "Imp", "st": {"hasted": 1.0}}]}), "player"), "st"), null])
				L_GameRuns.flee()
				J.fcall(eq_1, [(P__9.get("st") if P__9 is Dictionary else J.g(P__9, "st")), null])
				J.fcall(eq_1, [(m_5.get("st") if m_5 is Dictionary else J.g(m_5, "st")), null])
				J.fcall(ok_1, [(not J.t(L_GameGateRules.addSt(J.fcall(foe_1, [{"hp": 0.0}]), "hexed", 2.0))), "not on the dead"])
				J.fcall(ok_1, [(not J.t(L_GameGateRules.addSt(t_6, "bogus", 2.0)))])
			var _f38 = func():
				var t_7 = J.fcall(foe_1, [{"hp": 1000000.0, "atk": 1.0}])
				J.fcall(arena_1, [[t_7]])
				var m_6 = J.fcall(mkMinion_1, [{}])
				if m_6 is Dictionary: m_6["atk"] = 200.0
				else: J.sk(m_6, "atk", 200.0)
				L_GameGateRules.addSt(m_6, "hasted", 2.0)
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("strike")
				var _f39 = func(l_1 = null):
					return J.mc_test(_RE2, (l_1.get("m") if l_1 is Dictionary else J.g(l_1, "m")))
				J.fcall(ok_1, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f39)])
				var e_1 = J.fcall(foe_1, [{"hp": 1000000.0, "atk": 50.0}])
				J.fcall(arena_1, [[e_1]])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "constitution", 300.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				L_GameGateRules.addSt(e_1, "hasted", 3.0)
				L_GameRuns.act("strike")
				var _f40 = func(l_2 = null):
					return J.mc_test(_RE3, (l_2.get("m") if l_2 is Dictionary else J.g(l_2, "m")))
				J.fcall(ok_1, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f40)])
				if e_1 is Dictionary: e_1["stun"] = 1.0
				else: J.sk(e_1, "stun", 1.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log", [])
				L_GameRuns.act("strike")
				var _f41 = func(l_3 = null):
					return J.mc_test(_RE4, (l_3.get("m") if l_3 is Dictionary else J.g(l_3, "m")))
				J.fcall(ok_1, [(not J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f41)), "a frozen foe does not follow up"])
			return J.fcall(J.get_global("steps"), [["Sundered takes 25% more, Hexed deals 20% less, Chilled takes 20% more; they tick and end with the room", _f37], ["Hasted units strike again for half at the end of the turn, on both sides", _f38]])
		J.fcall(test_1, ["Status: Sundered takes 25% more, Hexed deals 20% less, Chilled takes 20% more; they tick and end with the room (and 1 more)", _f36])
		var _f42 = func():
			var _f43 = func():
				var t_8 = J.fcall(foe_1, [{"hp": 1000000.0, "atk": 1.0}])
				J.fcall(arena_1, [[t_8]])
				var m_7 = J.fcall(mkMinion_1, [{}])
				if m_7 is Dictionary: m_7["atk"] = 200.0
				else: J.sk(m_7, "atk", 200.0)
				J.fcall(fix_1, [0.5])
				var _f44 = func():
					L_GameGateRules.addSt(m_7, "hasted", 2.0)
					var h_1 = (t_8.get("hp") if t_8 is Dictionary else J.g(t_8, "hp"))
					L_GameGateRules.hasteStrikes()
					return (J.n(h_1) - J.n((t_8.get("hp") if t_8 is Dictionary else J.g(t_8, "hp"))))
				var blow = _f44
				var d0_1 = J.fcall(blow, [])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "frenzy", 2.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "frenzyMul", 1.5)
				var d1 = J.fcall(blow, [])
				J.fcall(ok_1, [J.gt(d0_1, 0.0)])
				J.fcall(near_1, [J.div(J.n(d1), J.n(d0_1)), 1.5, 0.02])
			var _f45 = func():
				var t_9 = J.fcall(foe_1, [{"hp": 1000000.0}])
				J.fcall(arena_1, [[t_9]])
				var v_1 = J.fcall(mkMinion_1, [{"role": "vanguard"}])
				if v_1 is Dictionary: v_1["atk"] = 50.0
				else: J.sk(v_1, "atk", 50.0)
				J.fcall(fix_1, [0.05])
				L_GameRuns.act("strike")
				J.fcall(ok_1, [L_GameGateRules.hasSt(t_9, "sundered"), "a vanguard hit 1 in 10"])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.del(t_9, "st")
				var n_2 = J.fcall(mkMinion_1, [{"traits": ["necrotic", "hexing"]}])
				if n_2 is Dictionary: n_2["atk"] = 100.0
				else: J.sk(n_2, "atk", 100.0)
				J.fcall(fix_1, [0.2])
				L_GameRuns.act("strike")
				J.fcall(ok_1, [(J.g((t_9.get("dots") if t_9 is Dictionary else J.g(t_9, "dots")), "blight") if J.t((t_9.get("dots") if t_9 is Dictionary else J.g(t_9, "dots"))) else (t_9.get("dots") if t_9 is Dictionary else J.g(t_9, "dots")))])
				J.fcall(ok_1, [L_GameGateRules.hasSt(t_9, "hexed")])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.del(t_9, "st")
				var c = J.fcall(mkMinion_1, [{"traits": ["crushing"]}])
				if c is Dictionary: c["atk"] = 50.0
				else: J.sk(c, "atk", 50.0)
				J.fcall(fix_1, [0.3])
				L_GameRuns.act("strike")
				J.fcall(ok_1, [L_GameGateRules.hasSt(t_9, "sundered")])
				var _f46 = func(k = null):
					return ((not J.mc_includes(L_GameSkillsMarket.TRAIT_IDS, k)) if J.t(J.gi(L_GameSkillsMarket.TRAITS, k)) else J.gi(L_GameSkillsMarket.TRAITS, k))
				J.fcall(ok_1, [J.mc_every(L_GameSkillsMarket.AFFIX_TRAITS, _f46), "affix traits are never rolled"])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				var sw = J.fcall(mkMinion_1, [{"traits": ["swift"]}])
				L_GameRuns.flee()
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
				else: J.sk(L_GameData.S, "watches", 3.0)
				L_GameRuns.startRun(0.0)
				J.fcall(eq_1, [J.g((sw.get("st") if sw is Dictionary else J.g(sw, "st")), "hasted"), 2.0, "Swift: hasted as the room starts"])
				var P__10 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				var t2 = J.fcall(foe_1, [{"hp": 1000000.0}])
				J.fcall(arena_1, [[t2]])
				if P__10 is Dictionary: P__10["mana"] = 999.0
				else: J.sk(P__10, "mana", 999.0)
				J.sk((P__10.get("skills") if P__10 is Dictionary else J.g(P__10, "skills")), "frenzy", 3.0)
				J.fcall(fix_1, [0.5])
				L_GameRuns.act("sk:frenzy")
				var _f47 = func(m_8 = null):
					return (J.le((m_8.get("hp") if m_8 is Dictionary else J.g(m_8, "hp")), 0.0) if J.t(J.le((m_8.get("hp") if m_8 is Dictionary else J.g(m_8, "hp")), 0.0)) else L_GameGateRules.hasSt(m_8, "hasted"))
				J.fcall(ok_1, [J.mc_every((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f47)])
				J.sk((P__10.get("skills") if P__10 is Dictionary else J.g(P__10, "skills")), "curse", 2.0)
				L_GameRuns.act("sk:curse")
				J.fcall(ok_1, [(not J.t(L_GameGateRules.hasSt(t2, "hexed"))), "rank 2: no hex"])
				J.del(t2, "curse")
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
				J.sk((P__10.get("skills") if P__10 is Dictionary else J.g(P__10, "skills")), "curse", 3.0)
				L_GameRuns.act("sk:curse")
				J.fcall(ok_1, [L_GameGateRules.hasSt(t2, "hexed"), "rank 3 hexes"])
			return J.fcall(J.get_global("steps"), [["a Hasted strike carries Unholy Frenzy, like a normal minion hit", _f43], ["sources: vanguards and Crushing sunder, Necrotic blights, Hexing hexes, Swift hastes, Frenzy 3 hastes, Curse 3 hexes", _f45]])
		J.fcall(test_1, ["Status: a Hasted strike carries Unholy Frenzy, like a normal minion hit (and 1 more)", _f42])
		var _f48 = func():
			var b_3 = J.fcall(bossFight_1, [1.0])
			var P__11 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.sk((P__11.get("stats") if P__11 is Dictionary else J.g(P__11, "stats")), "constitution", 500.0)
			if P__11 is Dictionary: P__11["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__11, "hp", L_GamePlayer.pMax())
			L_GameGateRules.fireAbility(b_3, "sunder")
			J.fcall(ok_1, [L_GameGateRules.hasSt(P__11, "sundered"), "the Sundering Blow cracks your guard"])
			var e_2 = J.fcall(foe_1, [{"atk": 10.0, "hp": 1000000.0, "elite": true, "aff": ["plague", "sundering", "hexing"]}])
			J.fcall(arena_1, [[e_2]])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			if P__11 is Dictionary: P__11["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__11, "hp", L_GamePlayer.pMax())
			J.fcall(fix_1, [0.1])
			L_GameRuns.act("strike")
			J.fcall(ok_1, [(J.g((P__11.get("dots") if P__11 is Dictionary else J.g(P__11, "dots")), "blight") if J.t((P__11.get("dots") if P__11 is Dictionary else J.g(P__11, "dots"))) else (P__11.get("dots") if P__11 is Dictionary else J.g(P__11, "dots")))])
			var _t49 = L_GameGateRules.hasSt(P__11, "sundered")
			J.fcall(ok_1, [(L_GameGateRules.hasSt(P__11, "hexed") if (_t49 is Array or _t49 is Dictionary or (_t49 and _t49 == _t49)) else _t49)])
			L_GameGateRules.clearAll(P__11)
			var w = J.fcall(foe_1, [{"base": "Whisper Choir", "name": "Whisper Choir", "role": "mender", "atk": 10.0, "hp": 1000000.0}])
			J.fcall(arena_1, [[w]])
			J.fcall(fix_1, [0.1])
			L_GameRuns.act("strike")
			J.fcall(ok_1, [L_GameGateRules.hasSt(P__11, "hexed"), "the Choir hexes"])
			var s_2 = J.fcall(foe_1, [{"hp": 1000.0, "elite": true, "aff": ["swift"]}])
			L_GameGateRules.foeRise([s_2])
			J.fcall(eq_1, [J.g((s_2.get("st") if s_2 is Dictionary else J.g(s_2, "st")), "hasted"), 3.0])
			var _f50 = func(a_3 = null):
				return (J.gi(L_GameSkillsMarket.TRAITS, J.g(J.gi(L_GamePhasesTown.AFFIX, a_3), "trait")) if J.t(J.gi(L_GamePhasesTown.AFFIX, a_3)) else J.gi(L_GamePhasesTown.AFFIX, a_3))
			J.fcall(ok_1, [J.mc_every(["plague", "sundering", "hexing", "swift"], _f50)])
		J.fcall(test_1, ["Status: foes apply them too: Sundering Blow, Plaguebearer, Sundering and Hexing elites, the Whisper Choir, Swift elites", _f48])
		var _f51 = func():
			var t_10 = J.fcall(foe_1, [{"hp": 1000000.0, "shield": 20.0}])
			J.fcall(arena_1, [[t_10]])
			var m_9 = J.fcall(mkMinion_1, [{}])
			L_GameGateRules.addDot(t_10, "blight", 4.0, 2.0)
			L_GameGateRules.addSt(t_10, "sundered", 2.0)
			if t_10 is Dictionary: t_10["stun"] = 1.0
			else: J.sk(t_10, "stun", 1.0)
			if t_10 is Dictionary: t_10["curse"] = {"mul": 1.3, "t": 2.0}
			else: J.sk(t_10, "curse", {"mul": 1.3, "t": 2.0})
			L_GameGateRules.addSt(m_9, "hasted", 2.0)
			L_GameGateRules.addSt((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hexed", 2.0)
			var h_2 = J.fcall(renderAll_1, ["pills"])
			var _f52 = func(c_1 = null):
				return J.fcall(ok_1, [J.mc_includes(h_2, ("pill " + J.s(c_1))), c_1])
			J.mc_forEach(["p-blight", "p-sundered", "p-frozen", "p-cursed", "p-shield", "p-hasted", "p-hexed"], _f52)
			J.fcall(ok_1, [J.mc_test(_RE5, h_2)])
			J.fcall(ok_1, [J.mc_test(_RE6, h_2)])
			L_GameRuns.flee()
			var c_2 = J.fcall(cdx_1, ["status"])
			var _f53 = func(n_3 = null):
				return J.fcall(ok_1, [J.mc_includes(c_2, n_3), ("codex " + J.s(n_3))])
			J.mc_forEach(["Blighted", "Sundered", "Hexed", "Hasted", "Chilled"], _f53)
			J.fcall(ok_1, [J.mc_includes(J.fcall(cdx_1, ["traits"]), "Necrotic")])
			J.fcall(ok_1, [J.mc_includes(J.fcall(cdx_1, ["affixes"]), "Plaguebearer")])
			var _f54 = func(x = null):
				return J.fcall(ok_1, [(not J.eq(L_UiView.trText(x), x)), x])
			J.mc_forEach(["Blighted 2", "Sundered 2", "Hexed 2", "Hasted 2", "Chilled 2", "Frozen 1", "Cursed 2"], _f54)
			var _f55 = func(x_1 = null):
				var y = L_UiView.trText(x_1)
				J.fcall(ok_1, [((not J.mc_test(_RE7, y)) if J.t((not J.eq(y, x_1))) else (not J.eq(y, x_1))), y])
			J.mc_forEach([(J.s(J.g((L_GameGateRules.CONDS.get("hexed") if L_GameGateRules.CONDS is Dictionary else J.g(L_GameGateRules.CONDS, "hexed")), "desc")) + " 2 turns left."), (J.s(J.g((L_GameGateRules.DOTS.get("blight") if L_GameGateRules.DOTS is Dictionary else J.g(L_GameGateRules.DOTS, "blight")), "tip")) + " 4 damage a turn. 2 turns left."), (J.s(J.g((L_GameGateRules.CONDS.get("hasted") if L_GameGateRules.CONDS is Dictionary else J.g(L_GameGateRules.CONDS, "hasted")), "desc")) + " 1 turn left.")], _f55)
			var _f56 = func(C = null):
				J.fcall(ok_1, [(not J.eq(L_UiView.trText((C.get("name") if C is Dictionary else J.g(C, "name"))), (C.get("name") if C is Dictionary else J.g(C, "name")))), ("tr " + J.s((C.get("name") if C is Dictionary else J.g(C, "name"))))])
				J.fcall(ok_1, [(not J.eq(L_UiView.trText((C.get("desc") if C is Dictionary else J.g(C, "desc"))), (C.get("desc") if C is Dictionary else J.g(C, "desc")))), ("tr " + J.s((C.get("desc") if C is Dictionary else J.g(C, "desc"))))])
			J.mc_forEach(J.call_static("Object", "values", [L_GameGateRules.CONDS]), _f56)
		J.fcall(test_1, ["Status: pills with tooltips on every card in battle, in the Codex, and in Turkish", _f51])
	J.fcall(_f24, [])
	var _f57 = func():
		var _d58 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d58.get("test") if _d58 is Dictionary else J.g(_d58, "test"))
		var ok_2 = (_d58.get("ok") if _d58 is Dictionary else J.g(_d58, "ok"))
		var eq_2 = (_d58.get("eq") if _d58 is Dictionary else J.g(_d58, "eq"))
		var near_2 = (_d58.get("near") if _d58 is Dictionary else J.g(_d58, "near"))
		var _finite_2 = (_d58.get("finite") if _d58 is Dictionary else J.g(_d58, "finite"))
		var _fmt_2 = (_d58.get("fmt") if _d58 is Dictionary else J.g(_d58, "fmt"))
		var _BAD_TEXT_2 = (_d58.get("BAD_TEXT") if _d58 is Dictionary else J.g(_d58, "BAD_TEXT"))
		var _cleanHTML_2 = (_d58.get("cleanHTML") if _d58 is Dictionary else J.g(_d58, "cleanHTML"))
		var _mulberry32_2 = (_d58.get("mulberry32") if _d58 is Dictionary else J.g(_d58, "mulberry32"))
		var seed__2 = (_d58.get("seed") if _d58 is Dictionary else J.g(_d58, "seed"))
		var fix_2 = (_d58.get("fix") if _d58 is Dictionary else J.g(_d58, "fix"))
		var _seq_2 = (_d58.get("seq") if _d58 is Dictionary else J.g(_d58, "seq"))
		var H_2 = (_d58.get("H") if _d58 is Dictionary else J.g(_d58, "H"))
		var fresh_2 = (_d58.get("fresh") if _d58 is Dictionary else J.g(_d58, "fresh"))
		var _setLvl_2 = (_d58.get("setLvl") if _d58 is Dictionary else J.g(_d58, "setLvl"))
		var foe_2 = (_d58.get("foe") if _d58 is Dictionary else J.g(_d58, "foe"))
		var arena_2 = (_d58.get("arena") if _d58 is Dictionary else J.g(_d58, "arena"))
		var mkMinion_2 = (_d58.get("mkMinion") if _d58 is Dictionary else J.g(_d58, "mkMinion"))
		var _corpse_2 = (_d58.get("corpse") if _d58 is Dictionary else J.g(_d58, "corpse"))
		var _raiseScene_2 = (_d58.get("raiseScene") if _d58 is Dictionary else J.g(_d58, "raiseScene"))
		var _wear_2 = (_d58.get("wear") if _d58 is Dictionary else J.g(_d58, "wear"))
		var _give_2 = (_d58.get("give") if _d58 is Dictionary else J.g(_d58, "give"))
		var _canon_2 = (_d58.get("canon") if _d58 is Dictionary else J.g(_d58, "canon"))
		var _firstDiff_2 = (_d58.get("firstDiff") if _d58 is Dictionary else J.g(_d58, "firstDiff"))
		var renderAll_2 = (_d58.get("renderAll") if _d58 is Dictionary else J.g(_d58, "renderAll"))
		var _TABS_2 = (_d58.get("TABS") if _d58 is Dictionary else J.g(_d58, "TABS"))
		var _richState_2 = (_d58.get("richState") if _d58 is Dictionary else J.g(_d58, "richState"))
		var _invariants_2 = (_d58.get("invariants") if _d58 is Dictionary else J.g(_d58, "invariants"))
		var NODE_2 = (_d58.get("NODE") if _d58 is Dictionary else J.g(_d58, "NODE"))
		var bossFight_2 = (_d58.get("bossFight") if _d58 is Dictionary else J.g(_d58, "bossFight"))
		var _earn_2 = (_d58.get("earn") if _d58 is Dictionary else J.g(_d58, "earn"))
		var _eventScene_2 = (_d58.get("eventScene") if _d58 is Dictionary else J.g(_d58, "eventScene"))
		var _cursedRun_2 = (_d58.get("cursedRun") if _d58 is Dictionary else J.g(_d58, "cursedRun"))
		var wonRoom_2 = (_d58.get("wonRoom") if _d58 is Dictionary else J.g(_d58, "wonRoom"))
		var _master_2 = (_d58.get("master") if _d58 is Dictionary else J.g(_d58, "master"))
		var _board_2 = (_d58.get("board") if _d58 is Dictionary else J.g(_d58, "board"))
		var cdx_2 = (_d58.get("cdx") if _d58 is Dictionary else J.g(_d58, "cdx"))
		var _f59 = func():
			var _f60 = func():
				J.fcall(arena_2, [[J.fcall(foe_2, [{"hp": 1000000.0}])]])
				J.fcall(ok_2, [(not J.t(L_GameFaithStory.canCommand("vanguard"))), "no vanguard"])
				var v_2 = J.fcall(mkMinion_2, [{"role": "vanguard"}])
				J.fcall(ok_2, [L_GameFaithStory.canCommand("vanguard")])
				var t_11 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")
				J.fcall(ok_2, [L_GameFaithStory.command("vanguard")])
				J.fcall(eq_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), t_11, "free"])
				J.fcall(ok_2, [(not J.t(L_GameFaithStory.command("vanguard"))), "once a room"])
				J.fcall(eq_2, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "commands"), 1.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe_2, [{"hp": 0.0, "dead": true}])])
				J.fcall(fix_2, [0.99])
				L_GameRuns.roomWon()
				L_GameRuns.descend()
				J.fcall(ok_2, [L_GameFaithStory.canCommand("vanguard"), "again next room"])
				if v_2 is Dictionary: v_2["hp"] = 0.0
				else: J.sk(v_2, "hp", 0.0)
				J.fcall(ok_2, [(not J.t(L_GameFaithStory.canCommand("vanguard"))), "not with the dead"])
			var _f61 = func():
				var e_3 = J.fcall(foe_2, [{"hp": 1000000.0, "atk": 5.0, "role": "striker"}])
				J.fcall(arena_2, [[e_3]])
				var v_3 = J.fcall(mkMinion_2, [{"role": "vanguard"}])
				if v_3 is Dictionary: v_3["hp"] = 1000000.0
				else: J.sk(v_3, "hp", 1000000.0)
				if v_3 is Dictionary: v_3["maxHp"] = 1000000.0
				else: J.sk(v_3, "maxHp", 1000000.0)
				var P__12 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.fcall(seed__2, [3.0])
				L_GameFaithStory.command("vanguard")
				var i_2 = 0.0
				var _first62 = true
				while true:
					if not _first62:
						i_2 = J.n(i_2) + 1.0
						pass
					_first62 = false
					if not (J.lt(i_2, 2.0)):
						break
					var hp = (P__12.get("hp") if P__12 is Dictionary else J.g(P__12, "hp"))
					L_GameRuns.act("strike")
					J.fcall(eq_2, [(P__12.get("hp") if P__12 is Dictionary else J.g(P__12, "hp")), hp, (("turn " + J.s(i_2)) + ": you are untouched")])
					pass
				J.fcall(eq_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt"), 0.0])
				var hit_ = false
				var i_3 = 0.0
				var _first63 = true
				while true:
					if not _first63:
						i_3 = J.n(i_3) + 1.0
						pass
					_first63 = false
					if not ((J.lt(i_3, 20.0) and not (hit_ is Array or hit_ is Dictionary or (hit_ and hit_ == hit_)))):
						break
					var hp_1 = (P__12.get("hp") if P__12 is Dictionary else J.g(P__12, "hp"))
					L_GameRuns.act("strike")
					if J.lt((P__12.get("hp") if P__12 is Dictionary else J.g(P__12, "hp")), hp_1):
						hit_ = true
						pass
					pass
				J.fcall(ok_2, [hit_, "after Taunt you can be hit again"])
			var _f64 = func():
				var t_12 = J.fcall(foe_2, [{"hp": 1000000.0}])
				J.fcall(arena_2, [[t_12]])
				var s_3 = J.fcall(mkMinion_2, [{"role": "striker"}])
				if s_3 is Dictionary: s_3["atk"] = 100.0
				else: J.sk(s_3, "atk", 100.0)
				J.fcall(fix_2, [0.5])
				L_GameFaithStory.command("striker")
				L_GameRuns.act("strike")
				J.fcall(eq_2, [(1000000.0 - J.n((t_12.get("hp") if t_12 is Dictionary else J.g(t_12, "hp")))), J.add(J.fcall(H_2, [(J.n(L_GamePlayer.pAtk()) * J.n(L_GameData.dmgMul()))]), J.m_round((J.n(J.fcall(H_2, [(100.0 * J.n(L_GameData.dmgMul()))])) * 1.8)))])
				J.fcall(ok_2, [(not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "focus"))), "only one turn"])
				J.fcall(fresh_2, [])
				var w_1 = J.fcall(foe_2, [{"hp": 300000.0, "maxHp": 1000000.0}])
				J.fcall(arena_2, [[w_1]])
				var r = J.fcall(mkMinion_2, [{"role": "reaper"}])
				if r is Dictionary: r["atk"] = 100.0
				else: J.sk(r, "atk", 100.0)
				J.fcall(fix_2, [0.5])
				L_GameFaithStory.command("reaper")
				L_GameRuns.act("strike")
				J.fcall(eq_2, [(300000.0 - J.n((w_1.get("hp") if w_1 is Dictionary else J.g(w_1, "hp")))), J.add(J.fcall(H_2, [(J.n(L_GamePlayer.pAtk()) * J.n(L_GameData.dmgMul()))]), J.fcall(H_2, [((100.0 * J.n(L_GameData.dmgMul())) * 2.0)]))])
				J.fcall(fresh_2, [])
				J.fcall(arena_2, [[J.fcall(foe_2, [])]])
				var m_10 = J.fcall(mkMinion_2, [{"role": "mender"}])
				if m_10 is Dictionary: m_10["atk"] = 10.0
				else: J.sk(m_10, "atk", 10.0)
				L_GameFaithStory.command("mender")
				J.fcall(eq_2, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield"), 15.0])
			return J.fcall(J.get_global("steps"), [["each kind of minion takes one free order per room", _f60], ["Taunt makes foes hit only your vanguards for 2 turns", _f61], ["Focus makes strikers crit, Execute doubles reapers on weak foes, Bone Shield wards you", _f64]])
		J.fcall(test_2, ["Orders: each kind of minion takes one free order per room; Taunt makes foes hit only your vanguards for 2 turns (and 1 more)", _f59])
		var _f65 = func():
			J.fcall(arena_2, [[J.fcall(foe_2, [])]])
			J.fcall(mkMinion_2, [{"role": "vanguard"}])
			J.fcall(mkMinion_2, [{"role": "mender"}])
			var h_3 = J.fcall(renderAll_2, ["orders"])
			var _t66 = J.mc_test(_RE8, h_3)
			J.fcall(ok_2, [(J.mc_test(_RE9, h_3) if (_t66 is Array or _t66 is Dictionary or (_t66 and _t66 == _t66)) else _t66)])
			J.mcall(L_UiInput.ACTIONS, "cmd", ["mender"])
			J.fcall(ok_2, [J.mc_test(_RE10, J.fcall(renderAll_2, ["given"]))])
		J.fcall(test_2, ["Orders: order buttons show in battle", _f65])
		var _f67 = func():
			J.fcall(fresh_2, [10.0])
			J.fcall(arena_2, [[J.fcall(foe_2, [{"hp": 1.0}])]])
			J.fcall(mkMinion_2, [{"role": "striker"}])
			J.fcall(mkMinion_2, [{"role": "reaper"}])
			J.fcall(ok_2, [L_GameFaithStory.command("striker")])
			J.fcall(ok_2, [L_GameFaithStory.command("reaper")])
			L_GameRuns.act("strike")
			J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"])
			L_GameRuns.descend("fight")
			J.fcall(ok_2, [(not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "focus"))), "no free Focus in the next room"])
			J.fcall(ok_2, [(not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "execute"))), "no free Execute"])
		J.fcall(test_2, ["Commands: Focus and Execute end with the room even when your own blow won it", _f67])
		var _f68 = func(atk = null):
			J.fcall(fresh_2, [10.0])
			var a_4 = J.fcall(foe_2, [{"name": "Grim Biter", "hp": 1000000.0, "atk": (atk if (atk is Array or atk is Dictionary or (atk and atk == atk)) else 50.0), "role": "striker"}])
			J.fcall(arena_2, [[a_4]])
			var v_4 = J.fcall(mkMinion_2, [{"role": "vanguard"}])
			if v_4 is Dictionary: v_4["hp"] = 1000000.0
			else: J.sk(v_4, "hp", 1000000.0)
			if v_4 is Dictionary: v_4["maxHp"] = 1000000.0
			else: J.sk(v_4, "maxHp", 1000000.0)
			var P__13 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__13 is Dictionary: P__13["hp"] = 1.0
			else: J.sk(P__13, "hp", 1.0)
			if P__13 is Dictionary: P__13["shield"] = 0.0
			else: J.sk(P__13, "shield", 0.0)
			J.fcall(fix_2, [0.99])
			if a_4 is Dictionary: a_4["it"] = {"k": "atk", "t": "p"}
			else: J.sk(a_4, "it", {"k": "atk", "t": "p"})
			return {"a": a_4, "v": v_4, "P": P__13}
		var guardRoom = _f68
		var _f69 = func():
			var _f70 = func():
				var _d71 = J.fcall(guardRoom, [])
				var a_5 = (_d71.get("a") if _d71 is Dictionary else J.g(_d71, "a"))
				var v_5 = (_d71.get("v") if _d71 is Dictionary else J.g(_d71, "v"))
				var P__14 = (_d71.get("P") if _d71 is Dictionary else J.g(_d71, "P"))
				var t_13 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")
				J.fcall(ok_2, [L_GameFaithStory.canGuard()])
				L_GameRuns.act("guard")
				J.fcall(eq_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), J.add(t_13, 1.0), "Guard was your turn"])
				J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle", "saved"])
				J.fcall(eq_2, [(P__14.get("hp") if P__14 is Dictionary else J.g(P__14, "hp")), 1.0])
				var _f72 = func(l_4 = null):
					return J.mc_test(_RE11, (l_4.get("m") if l_4 is Dictionary else J.g(l_4, "m")))
				J.fcall(ok_2, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f72), "logged"])
				var took = (J.n((v_5.get("maxHp") if v_5 is Dictionary else J.g(v_5, "maxHp"))) - J.n((v_5.get("hp") if v_5 is Dictionary else J.g(v_5, "hp"))))
				J.fcall(ok_2, [J.gt(took, 0.0)])
				J.fcall(ok_2, [(not J.t(L_GameFaithStory.canGuard())), "once per room"])
				var t1 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")
				L_GameRuns.act("guard")
				J.fcall(eq_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), t1, "refused the second time"])
				var _t73 = J.fcall(guardRoom, [])
				a_5 = (_t73.get("a") if _t73 is Dictionary else J.g(_t73, "a"))
				v_5 = (_t73.get("v") if _t73 is Dictionary else J.g(_t73, "v"))
				P__14 = (_t73.get("P") if _t73 is Dictionary else J.g(_t73, "P"))
				if a_5 is Dictionary: a_5["it"] = {"k": "atk", "t": L_GameRuns.fxKey(v_5)}
				else: J.sk(a_5, "it", {"k": "atk", "t": L_GameRuns.fxKey(v_5)})
				L_GameRuns.act("strike")
				J.fcall(near_2, [J.div(J.n(took), (J.n((v_5.get("maxHp") if v_5 is Dictionary else J.g(v_5, "maxHp"))) - J.n((v_5.get("hp") if v_5 is Dictionary else J.g(v_5, "hp"))))), L_GameFaithStory.SB_TAKE, 0.05, "at SB_TAKE of the same blow"])
			var _f74 = func():
				var _d75 = J.fcall(guardRoom, [])
				var a_6 = (_d75.get("a") if _d75 is Dictionary else J.g(_d75, "a"))
				var v_6 = (_d75.get("v") if _d75 is Dictionary else J.g(_d75, "v"))
				var P__15 = (_d75.get("P") if _d75 is Dictionary else J.g(_d75, "P"))
				if P__15 is Dictionary: P__15["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__15, "hp", L_GamePlayer.pMax())
				if a_6 is Dictionary: a_6["atk"] = 2.0
				else: J.sk(a_6, "atk", 2.0)
				L_GameRuns.act("guard")
				J.fcall(ok_2, [J.lt((P__15.get("hp") if P__15 is Dictionary else J.g(P__15, "hp")), L_GamePlayer.pMax()), "a hit you survive lands on you"])
				J.fcall(eq_2, [(v_6.get("hp") if v_6 is Dictionary else J.g(v_6, "hp")), (v_6.get("maxHp") if v_6 is Dictionary else J.g(v_6, "maxHp")), "the vanguard is untouched"])
				if P__15 is Dictionary: P__15["hp"] = 1.0
				else: J.sk(P__15, "hp", 1.0)
				if a_6 is Dictionary: a_6["atk"] = 50.0
				else: J.sk(a_6, "atk", 50.0)
				if a_6 is Dictionary: a_6["it"] = {"k": "atk", "t": "p"}
				else: J.sk(a_6, "it", {"k": "atk", "t": "p"})
				L_GameRuns.act("strike")
				J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat", "gone at your next turn: it was spent on nothing"])
				J.fcall(ok_2, [((not J.t(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled"), "c"))) if J.t((not J.t(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled"), "c")))) else (not J.mc_includes(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled"), "c"), "guard"))), "given this room: not listed"])
				var _t76 = J.fcall(guardRoom, [])
				a_6 = (_t76.get("a") if _t76 is Dictionary else J.g(_t76, "a"))
				v_6 = (_t76.get("v") if _t76 is Dictionary else J.g(_t76, "v"))
				P__15 = (_t76.get("P") if _t76 is Dictionary else J.g(_t76, "P"))
				L_GameRuns.act("strike")
				J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat", "no Guard, no save"])
				J.fcall(ok_2, [J.mc_includes(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "felled"), "c"), "guard")])
				J.fcall(ok_2, [J.mc_includes(J.fcall(renderAll_2, ["recap"]), "Guard was not used.")])
			var _f77 = func():
				J.fcall(fresh_2, [])
				var b_4 = J.fcall(bossFight_2, [5.0])
				var _f78 = func(e_4 = null):
					if (not J.eq(e_4, b_4)):
						if e_4 is Dictionary: e_4["hp"] = 1000000.0
						else: J.sk(e_4, "hp", 1000000.0)
						if e_4 is Dictionary: e_4["maxHp"] = 1000000.0
						else: J.sk(e_4, "maxHp", 1000000.0)
						if e_4 is Dictionary: e_4["stun"] = 5.0
						else: J.sk(e_4, "stun", 5.0)
						pass
				J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f78)
				if b_4 is Dictionary: b_4["charging"] = true
				else: J.sk(b_4, "charging", true)
				if b_4 is Dictionary: b_4["move"] = "decree"
				else: J.sk(b_4, "move", "decree")
				var v_7 = J.fcall(mkMinion_2, [{"role": "vanguard"}])
				if v_7 is Dictionary: v_7["hp"] = 10000000.0
				else: J.sk(v_7, "hp", 10000000.0)
				if v_7 is Dictionary: v_7["maxHp"] = 10000000.0
				else: J.sk(v_7, "maxHp", 10000000.0)
				J.fcall(fix_2, [0.99])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield", 0.0)
				L_GameRuns.act("guard")
				J.fcall(eq_2, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle", "the Decree landed on the vanguard"])
				J.fcall(eq_2, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), 1.0])
				J.fcall(ok_2, [J.lt((v_7.get("hp") if v_7 is Dictionary else J.g(v_7, "hp")), (v_7.get("maxHp") if v_7 is Dictionary else J.g(v_7, "maxHp")))])
			return J.fcall(J.get_global("steps"), [["Guard costs your turn, and a front-row vanguard takes the blow that would kill you at SB_TAKE", _f70], ["Guard holds only until your next turn and lets survivable hits through", _f74], ["Guard covers a telegraphed boss move, unlike Taunt", _f77]])
		J.fcall(test_2, ["Orders: Guard costs your turn, and a front-row vanguard takes the blow that would kill you at SB_TAKE (and 2 more)", _f69])
		var _f79 = func():
			var _d80 = J.fcall(guardRoom, [])
			var v_8 = (_d80.get("v") if _d80 is Dictionary else J.g(_d80, "v"))
			if v_8 is Dictionary: v_8["row"] = "b"
			else: J.sk(v_8, "row", "b")
			J.fcall(ok_2, [(not J.t(L_GameFaithStory.canGuard())), "back row"])
			var t_14 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")
			L_GameRuns.act("guard")
			J.fcall(eq_2, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), t_14, "refused: no turn spent"])
			if v_8 is Dictionary: v_8["row"] = "f"
			else: J.sk(v_8, "row", "f")
			if v_8 is Dictionary: v_8["hp"] = 0.0
			else: J.sk(v_8, "hp", 0.0)
			J.fcall(ok_2, [(not J.t(L_GameFaithStory.canGuard())), "downed"])
			var _t81 = J.fcall(guardRoom, [])
			v_8 = (_t81.get("v") if _t81 is Dictionary else J.g(_t81, "v"))
			J.fcall(mkMinion_2, [{"role": "reaper"}])
			if v_8 is Dictionary: v_8["role"] = "striker"
			else: J.sk(v_8, "role", "striker")
			J.fcall(ok_2, [(not J.t(L_GameFaithStory.canGuard())), "only a vanguard"])
			var _t82 = J.fcall(guardRoom, [])
			v_8 = (_t82.get("v") if _t82 is Dictionary else J.g(_t82, "v"))
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
			v_8["mw"] = 40.0
			L_GameRuns.snapRoom()
			L_GameRuns.act("guard")
			J.fcall(ok_2, [(not J.t(L_GameFaithStory.canGuard()))])
			v_8["mw"] = 0.0
			v_8["lock"] = 9.0
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 0.0)
			L_GameRuns.defeat()
			J.fcall(ok_2, [L_GameRuns.retryRoom()])
			J.fcall(ok_2, [L_GameFaithStory.canGuard(), "back after a Retry"])
			J.fcall(ok_2, [v_8.get("mw") == 40.0 and not v_8.has("lock"), "its ward too, and nothing the lost fight did to it"])
			J.fcall(wonRoom_2, [0.0])
			L_GameRuns.descend("fight")
			J.fcall(ok_2, [L_GameFaithStory.canGuard(), "back in the next room"])
			var h_4 = J.fcall(renderAll_2, ["guard"])
			J.fcall(ok_2, [J.mc_test(_RE12, h_4), "the button"])
			J.fcall(fresh_2, [])
			J.fcall(ok_2, [J.mc_includes(J.fcall(cdx_2, ["orders"]), "Unlike Taunt"), "Codex"])
			var _t84 = (not J.eq(L_UiView.trText((L_GameFaithStory.GUARD.get("desc") if L_GameFaithStory.GUARD is Dictionary else J.g(L_GameFaithStory.GUARD, "desc"))), (L_GameFaithStory.GUARD.get("desc") if L_GameFaithStory.GUARD is Dictionary else J.g(L_GameFaithStory.GUARD, "desc"))))
			J.fcall(ok_2, [(J.eq(L_UiView.trText("Guard was not used."), "Siper kullanılmadı.") if (_t84 is Array or _t84 is Dictionary or (_t84 and _t84 == _t84)) else _t84), "Turkish"])
			J.fcall(ok_2, [J.mc_startsWith(L_UiView.trText("Guard: Bonehound steps in front of you and takes the killing blow."), "Siper:")])
			J.fcall(ok_2, [J.mc_startsWith(L_UiView.trText("Guard: Bonehound plants itself before you. The next blow that would kill you is its to take."), "Siper:")])
		J.fcall(test_2, ["Orders: Guard needs a living vanguard in the front row, comes back each room and after a Retry; button, Codex, Turkish", _f79])
	J.fcall(_f57, [])
	var _f85 = func():
		var _d86 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d86.get("test") if _d86 is Dictionary else J.g(_d86, "test"))
		var ok_3 = (_d86.get("ok") if _d86 is Dictionary else J.g(_d86, "ok"))
		var eq_3 = (_d86.get("eq") if _d86 is Dictionary else J.g(_d86, "eq"))
		var near_3 = (_d86.get("near") if _d86 is Dictionary else J.g(_d86, "near"))
		var _finite_3 = (_d86.get("finite") if _d86 is Dictionary else J.g(_d86, "finite"))
		var _fmt_3 = (_d86.get("fmt") if _d86 is Dictionary else J.g(_d86, "fmt"))
		var _BAD_TEXT_3 = (_d86.get("BAD_TEXT") if _d86 is Dictionary else J.g(_d86, "BAD_TEXT"))
		var _cleanHTML_3 = (_d86.get("cleanHTML") if _d86 is Dictionary else J.g(_d86, "cleanHTML"))
		var _mulberry32_3 = (_d86.get("mulberry32") if _d86 is Dictionary else J.g(_d86, "mulberry32"))
		var seed__3 = (_d86.get("seed") if _d86 is Dictionary else J.g(_d86, "seed"))
		var fix_3 = (_d86.get("fix") if _d86 is Dictionary else J.g(_d86, "fix"))
		var _seq_3 = (_d86.get("seq") if _d86 is Dictionary else J.g(_d86, "seq"))
		var H_3 = (_d86.get("H") if _d86 is Dictionary else J.g(_d86, "H"))
		var _fresh_3 = (_d86.get("fresh") if _d86 is Dictionary else J.g(_d86, "fresh"))
		var setLvl_3 = (_d86.get("setLvl") if _d86 is Dictionary else J.g(_d86, "setLvl"))
		var foe_3 = (_d86.get("foe") if _d86 is Dictionary else J.g(_d86, "foe"))
		var arena_3 = (_d86.get("arena") if _d86 is Dictionary else J.g(_d86, "arena"))
		var mkMinion_3 = (_d86.get("mkMinion") if _d86 is Dictionary else J.g(_d86, "mkMinion"))
		var corpse_3 = (_d86.get("corpse") if _d86 is Dictionary else J.g(_d86, "corpse"))
		var _raiseScene_3 = (_d86.get("raiseScene") if _d86 is Dictionary else J.g(_d86, "raiseScene"))
		var _wear_3 = (_d86.get("wear") if _d86 is Dictionary else J.g(_d86, "wear"))
		var _give_3 = (_d86.get("give") if _d86 is Dictionary else J.g(_d86, "give"))
		var _canon_3 = (_d86.get("canon") if _d86 is Dictionary else J.g(_d86, "canon"))
		var _firstDiff_3 = (_d86.get("firstDiff") if _d86 is Dictionary else J.g(_d86, "firstDiff"))
		var renderAll_3 = (_d86.get("renderAll") if _d86 is Dictionary else J.g(_d86, "renderAll"))
		var _TABS_3 = (_d86.get("TABS") if _d86 is Dictionary else J.g(_d86, "TABS"))
		var _richState_3 = (_d86.get("richState") if _d86 is Dictionary else J.g(_d86, "richState"))
		var _invariants_3 = (_d86.get("invariants") if _d86 is Dictionary else J.g(_d86, "invariants"))
		var _NODE_3 = (_d86.get("NODE") if _d86 is Dictionary else J.g(_d86, "NODE"))
		var bossFight_3 = (_d86.get("bossFight") if _d86 is Dictionary else J.g(_d86, "bossFight"))
		var _earn_3 = (_d86.get("earn") if _d86 is Dictionary else J.g(_d86, "earn"))
		var _eventScene_3 = (_d86.get("eventScene") if _d86 is Dictionary else J.g(_d86, "eventScene"))
		var _cursedRun_3 = (_d86.get("cursedRun") if _d86 is Dictionary else J.g(_d86, "cursedRun"))
		var _wonRoom_3 = (_d86.get("wonRoom") if _d86 is Dictionary else J.g(_d86, "wonRoom"))
		var master_3 = (_d86.get("master") if _d86 is Dictionary else J.g(_d86, "master"))
		var _board_3 = (_d86.get("board") if _d86 is Dictionary else J.g(_d86, "board"))
		var _cdx_3 = (_d86.get("cdx") if _d86 is Dictionary else J.g(_d86, "cdx"))
		var _f87 = func():
			var _f88 = func():
				var a_7 = J.fcall(foe_3, [{"hp": 1000000.0, "atk": 30.0}])
				var b_5 = J.fcall(foe_3, [{"hp": 1000000.0, "atk": 30.0}])
				J.fcall(arena_3, [[a_7, b_5]])
				var m_11 = J.fcall(mkMinion_3, [{"role": "striker"}])
				if m_11 is Dictionary: m_11["maxHp"] = 100000.0
				else: J.sk(m_11, "maxHp", 100000.0)
				if m_11 is Dictionary: m_11["hp"] = 100000.0
				else: J.sk(m_11, "hp", 100000.0)
				L_GameGateRules.planFoes()
				var _t89 = (J.eq(J.g((a_7.get("it") if a_7 is Dictionary else J.g(a_7, "it")), "k"), "atk") if J.t((a_7.get("it") if a_7 is Dictionary else J.g(a_7, "it"))) else (a_7.get("it") if a_7 is Dictionary else J.g(a_7, "it")))
				J.fcall(ok_3, [((b_5.get("it") if b_5 is Dictionary else J.g(b_5, "it")) if (_t89 is Array or _t89 is Dictionary or (_t89 and _t89 == _t89)) else _t89), "both planned"])
				if a_7 is Dictionary: a_7["it"] = {"k": "atk", "t": L_GameRuns.fxKey(m_11)}
				else: J.sk(a_7, "it", {"k": "atk", "t": L_GameRuns.fxKey(m_11)})
				if b_5 is Dictionary: b_5["it"] = {"k": "atk", "t": "p"}
				else: J.sk(b_5, "it", {"k": "atk", "t": "p"})
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				var h_5 = J.fcall(renderAll_3, ["intents"])
				var _t90 = J.mc_test(_RE13, h_5)
				J.fcall(ok_3, [(J.mc_test(_RE14, h_5) if (_t90 is Array or _t90 is Dictionary or (_t90 and _t90 == _t90)) else _t90), "shown on the cards"])
				var mh = (m_11.get("hp") if m_11 is Dictionary else J.g(m_11, "hp"))
				var ph = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp")
				J.fcall(fix_3, [0.5])
				L_GameRuns.act("strike")
				J.fcall(ok_3, [J.lt((m_11.get("hp") if m_11 is Dictionary else J.g(m_11, "hp")), mh), "the minion it named took the blow"])
				J.fcall(ok_3, [J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), ph), "you took the other"])
				J.fcall(ok_3, [((b_5.get("it") if b_5 is Dictionary else J.g(b_5, "it")) if J.t((a_7.get("it") if a_7 is Dictionary else J.g(a_7, "it"))) else (a_7.get("it") if a_7 is Dictionary else J.g(a_7, "it"))), "planned again for the next turn"])
			var _f91 = func():
				var a_8 = J.fcall(foe_3, [{"hp": 1000000.0, "atk": 30.0}])
				J.fcall(arena_3, [[a_8]])
				var m_12 = J.fcall(mkMinion_3, [{"role": "striker"}])
				var v_9 = J.fcall(mkMinion_3, [{"role": "vanguard"}])
				if v_9 is Dictionary: v_9["maxHp"] = 100000.0
				else: J.sk(v_9, "maxHp", 100000.0)
				if v_9 is Dictionary: v_9["hp"] = 100000.0
				else: J.sk(v_9, "hp", 100000.0)
				if a_8 is Dictionary: a_8["it"] = {"k": "atk", "t": L_GameRuns.fxKey(m_12)}
				else: J.sk(a_8, "it", {"k": "atk", "t": L_GameRuns.fxKey(m_12)})
				if m_12 is Dictionary: m_12["hp"] = 0.0
				else: J.sk(m_12, "hp", 0.0)
				J.fcall(ok_3, [(not J.t(L_GameGateRules.intentOk(a_8))), "a fallen target"])
				L_GameGateRules.planFoes()
				J.fcall(ok_3, [(not J.eq(J.g((a_8.get("it") if a_8 is Dictionary else J.g(a_8, "it")), "t"), L_GameRuns.fxKey(m_12))), "rolled again"])
				if m_12 is Dictionary: m_12["hp"] = (m_12.get("maxHp") if m_12 is Dictionary else J.g(m_12, "maxHp"))
				else: J.sk(m_12, "hp", (m_12.get("maxHp") if m_12 is Dictionary else J.g(m_12, "maxHp")))
				if a_8 is Dictionary: a_8["it"] = {"k": "atk", "t": "p"}
				else: J.sk(a_8, "it", {"k": "atk", "t": "p"})
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd", {})
				L_GameFaithStory.command("vanguard")
				J.fcall(ok_3, [(not J.t(L_GameGateRules.intentOk(a_8))), "Taunt pulls it away"])
				var vh = (v_9.get("hp") if v_9 is Dictionary else J.g(v_9, "hp"))
				var ph_1 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp")
				J.fcall(fix_3, [0.5])
				L_GameRuns.act("strike")
				J.fcall(ok_3, [(J.eq(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), ph_1) if J.t(J.lt((v_9.get("hp") if v_9 is Dictionary else J.g(v_9, "hp")), vh)) else J.lt((v_9.get("hp") if v_9 is Dictionary else J.g(v_9, "hp")), vh)), "it hits the vanguard instead"])
				if a_8 is Dictionary: a_8["it"] = {"k": "atk", "t": "p"}
				else: J.sk(a_8, "it", {"k": "atk", "t": "p"})
				if a_8 is Dictionary: a_8["stun"] = 1.0
				else: J.sk(a_8, "stun", 1.0)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				J.fcall(ok_3, [J.mc_test(_RE15, J.g(L_GameGateRules.intentInfo(a_8), "txt"))])
				var p2 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp")
				L_GameRuns.act("strike")
				J.fcall(eq_3, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), p2, "frozen: no blow"])
				J.fcall(ok_3, [(a_8.get("it") if a_8 is Dictionary else J.g(a_8, "it")), "a fresh plan after the freeze"])
			var _f92 = func():
				var a_9 = J.fcall(foe_3, [{"hp": 1000000.0, "role": "striker"}])
				J.fcall(arena_3, [[a_9]])
				var v_10 = J.fcall(mkMinion_3, [{"role": "vanguard"}])
				J.fcall(mkMinion_3, [{"role": "striker"}])
				J.fcall(seed__3, [77.0])
				var n_4 = 0.0
				var N = 4000.0
				var i_4 = 0.0
				var _first93 = true
				while true:
					if not _first93:
						i_4 = J.n(i_4) + 1.0
						pass
					_first93 = false
					if not (J.lt(i_4, N)):
						break
					J.del(a_9, "it")
					L_GameGateRules.rollIntent(a_9)
					if J.eq(J.g((a_9.get("it") if a_9 is Dictionary else J.g(a_9, "it")), "t"), L_GameRuns.fxKey(v_10)):
						n_4 = J.n(n_4) + 1.0
						pass
					pass
				J.fcall(near_3, [J.div(J.n(n_4), J.n(N)), J.div(5.0, 9.0), 0.03])
			return J.fcall(J.get_global("steps"), [["every foe plans its next action, the card shows it, and the foe does exactly that", _f88], ["re-rolled when the target falls or Taunt pulls the foe away; a frozen foe loses its action", _f91], ["the same target weights as before (vanguards 5, everyone else 2)", _f92]])
		J.fcall(test_3, ["Intents: every foe plans its next action, the card shows it, and the foe does exactly that (and 2 more)", _f87])
		var _f94 = func():
			var md_2 = J.fcall(foe_3, [{"role": "mender", "hp": 1000000.0, "atk": 20.0}])
			var hurt_2 = J.fcall(foe_3, [{"hp": 100.0, "maxHp": 1000.0}])
			J.fcall(arena_3, [[md_2, hurt_2]])
			L_GameGateRules.planFoes()
			J.fcall(eq_3, [J.g((md_2.get("it") if md_2 is Dictionary else J.g(md_2, "it")), "k"), "heal"])
			J.fcall(eq_3, [J.g((md_2.get("it") if md_2 is Dictionary else J.g(md_2, "it")), "t"), (hurt_2.get("id") if hurt_2 is Dictionary else J.g(hurt_2, "id"))])
			J.fcall(ok_3, [J.mc_test(_RE16, J.g(L_GameGateRules.intentInfo(md_2), "txt"))])
			J.fcall(fix_3, [0.5])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
			L_GameRuns.act("strike")
			var _f95 = func(l_5 = null):
				return J.mc_test(_RE17, (l_5.get("m") if l_5 is Dictionary else J.g(l_5, "m")))
			var _t96 = J.gt((hurt_2.get("hp") if hurt_2 is Dictionary else J.g(hurt_2, "hp")), (100.0 - J.n(J.fcall(H_3, [L_GamePlayer.pAtk()]))))
			J.fcall(ok_3, [(_t96 if (_t96 is Array or _t96 is Dictionary or (_t96 and _t96 == _t96)) else J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f95)), "it mended"])
			var b_6 = J.fcall(bossFight_3, [1.0])
			if b_6 is Dictionary: b_6["abilT"] = 1.0
			else: J.sk(b_6, "abilT", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
			else: J.sk(L_GameData.S, "mode", "battle")
			var i_5 = L_GameGateRules.intentInfo(b_6)
			J.fcall(eq_3, [(i_5.get("k") if i_5 is Dictionary else J.g(i_5, "k")), "abil"])
			J.fcall(ok_3, [J.mc_includes((i_5.get("txt") if i_5 is Dictionary else J.g(i_5, "txt")), J.g(J.gi(L_GameGateRules.BOSS_ABIL, (b_6.get("abil") if b_6 is Dictionary else J.g(b_6, "abil"))), "name"))])
			if b_6 is Dictionary: b_6["abilT"] = 3.0
			else: J.sk(b_6, "abilT", 3.0)
			L_GameGateRules.planFoes()
			J.fcall(eq_3, [J.g(L_GameGateRules.intentInfo(b_6), "k"), "atk"])
		J.fcall(test_3, ["Intents: menders plan a heal, bosses show their next move", _f94])
		var _f97 = func():
			var P__16 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var t_15 = J.fcall(foe_3, [{"hp": 1000000.0}])
			J.fcall(arena_3, [[t_15]])
			J.fcall(fix_3, [0.5])
			if t_15 is Dictionary: t_15["stun"] = 1.0
			else: J.sk(t_15, "stun", 1.0)
			L_GameGateRules.addSt(t_15, "chilled", 2.0)
			var base = J.fcall(H_3, [(J.n(L_GamePlayer.pAtk()) * J.n(L_GameData.pierceMul(L_GamePlayer.strPen())))])
			L_GameRuns.act("strike")
			J.fcall(ok_3, [((1000000.0 - J.n((t_15.get("hp") if t_15 is Dictionary else J.g(t_15, "hp")))) >= (J.m_round((J.m_round((J.n(base) * J.n(L_GameGateRules.CHILL_MUL))) * J.n(L_GameGateRules.FROSTBREAK))) - 2.0)), "50% more"])
			var _f98 = func(l_6 = null):
				return J.mc_test(_RE18, (l_6.get("m") if l_6 is Dictionary else J.g(l_6, "m")))
			J.fcall(ok_3, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f98), "logged"])
			var x_2 = J.fcall(foe_3, [{"hp": 1000000.0}])
			var y_1 = J.fcall(foe_3, [{"hp": 1000000.0}])
			J.fcall(arena_3, [[x_2, y_1], 2.0])
			J.fcall(setLvl_3, [40.0])
			J.fcall(master_3, ["blast"])
			if P__16 is Dictionary: P__16["mana"] = 99.0
			else: J.sk(P__16, "mana", 99.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [J.fcall(corpse_3, [{"bl": 20.0}])])
			L_GameRuns.act("sk:blast")
			var _t99 = (J.g((x_2.get("dots") if x_2 is Dictionary else J.g(x_2, "dots")), "blight") if J.t((x_2.get("dots") if x_2 is Dictionary else J.g(x_2, "dots"))) else (x_2.get("dots") if x_2 is Dictionary else J.g(x_2, "dots")))
			J.fcall(ok_3, [(J.g((y_1.get("dots") if y_1 is Dictionary else J.g(y_1, "dots")), "blight") if J.t(((y_1.get("dots") if y_1 is Dictionary else J.g(y_1, "dots")) if (_t99 is Array or _t99 is Dictionary or (_t99 and _t99 == _t99)) else _t99)) else ((y_1.get("dots") if y_1 is Dictionary else J.g(y_1, "dots")) if (_t99 is Array or _t99 is Dictionary or (_t99 and _t99 == _t99)) else _t99)), "the blight spreads"])
			var _f100 = func(l_7 = null):
				return J.mc_test(_RE19, (l_7.get("m") if l_7 is Dictionary else J.g(l_7, "m")))
			J.fcall(ok_3, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f100)])
			var z = J.fcall(foe_3, [{"hp": 1000000.0}])
			J.fcall(arena_3, [[z]])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [J.fcall(corpse_3, [])])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
			if P__16 is Dictionary: P__16["mana"] = 99.0
			else: J.sk(P__16, "mana", 99.0)
			L_GameRuns.act("sk:blast")
			J.fcall(ok_3, [(not (J.t((z.get("dots") if z is Dictionary else J.g(z, "dots"))) and J.t(J.g((z.get("dots") if z is Dictionary else J.g(z, "dots")), "blight")))), "no blight, no spread"])
			var s_4 = J.fcall(foe_3, [{"role": "striker", "hp": 1000000.0, "atk": 40.0}])
			J.fcall(arena_3, [[s_4]])
			L_GameGateRules.addSt(s_4, "hexed", 3.0)
			if s_4 is Dictionary: s_4["it"] = {"k": "atk", "t": "p"}
			else: J.sk(s_4, "it", {"k": "atk", "t": "p"})
			J.fcall(fix_3, [0.1])
			L_GameRuns.act("strike")
			J.fcall(ok_3, [(not (J.t((P__16.get("dots") if P__16 is Dictionary else J.g(P__16, "dots"))) and J.t(J.g((P__16.get("dots") if P__16 is Dictionary else J.g(P__16, "dots")), "bleed")))), "a hexed foe opens no wound"])
			var _f101 = func(l_8 = null):
				return J.mc_test(_RE20, (l_8.get("m") if l_8 is Dictionary else J.g(l_8, "m")))
			J.fcall(ok_3, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f101)])
			var k_1 = J.fcall(foe_3, [{"hp": 1000000.0}])
			J.fcall(arena_3, [[k_1], 3.0])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			var rp_1 = J.fcall(mkMinion_3, [{"role": "reaper"}])
			if rp_1 is Dictionary: rp_1["atk"] = 100.0
			else: J.sk(rp_1, "atk", 100.0)
			L_GameGateRules.addSt(k_1, "sundered", 3.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd", {})
			L_GameFaithStory.command("reaper")
			J.fcall(fix_3, [0.5])
			var h0_1 = (k_1.get("hp") if k_1 is Dictionary else J.g(k_1, "hp"))
			L_GameRuns.act("strike")
			var _f102 = func(l_9 = null):
				return J.mc_test(_RE21, (l_9.get("m") if l_9 is Dictionary else J.g(l_9, "m")))
			J.fcall(ok_3, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f102), "Breach logged"])
			J.fcall(ok_3, [J.gt((J.n(h0_1) - J.n((k_1.get("hp") if k_1 is Dictionary else J.g(k_1, "hp")))), J.add(J.fcall(H_3, [((J.n(L_GamePlayer.pAtk()) * J.n(L_GameData.pierceMul(L_GamePlayer.strPen()))) * J.n(L_GameGateRules.SUNDER_MUL))]), (J.n(J.fcall(H_3, [(100.0 * J.n(L_GameData.dmgMul()))])) * J.n(L_GameGateRules.SUNDER_MUL)))), "armor ignored"])
			var w_2 = J.fcall(foe_3, [{"hp": 1000000.0}])
			J.fcall(arena_3, [[w_2]])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			var vm = J.fcall(mkMinion_3, [{"role": "striker", "traits": ["venom"]}])
			L_GameGateRules.addSt(vm, "hasted", 2.0)
			J.del(w_2, "dots")
			J.fcall(fix_3, [0.5])
			L_GameGateRules.hasteStrikes()
			J.fcall(ok_3, [(J.g((w_2.get("dots") if w_2 is Dictionary else J.g(w_2, "dots")), "poison") if J.t((w_2.get("dots") if w_2 is Dictionary else J.g(w_2, "dots"))) else (w_2.get("dots") if w_2 is Dictionary else J.g(w_2, "dots"))), "the follow-up poisons"])
			var _f103 = func(l_10 = null):
				return J.mc_test(_RE22, (l_10.get("m") if l_10 is Dictionary else J.g(l_10, "m")))
			J.fcall(ok_3, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f103)])
			J.fcall(ok_3, [(J.eq(J.g(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), (w_2.get("id") if w_2 is Dictionary else J.g(w_2, "id"))), "c"), "Swift Blow") if J.t(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), (w_2.get("id") if w_2 is Dictionary else J.g(w_2, "id")))) else J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "fx"), (w_2.get("id") if w_2 is Dictionary else J.g(w_2, "id")))), "a floating word on the card"])
		J.fcall(test_3, ["Combos: Frostbreak, Spreading Rot, Fizzle, Breach and Swift Blow", _f97])
		var _f104 = func():
			var P__17 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var t_16 = J.fcall(foe_3, [{"hp": 1000000.0}])
			J.fcall(arena_3, [[t_16]])
			J.fcall(setLvl_3, [40.0])
			J.fcall(fix_3, [0.5])
			if P__17 is Dictionary: P__17["mana"] = 999.0
			else: J.sk(P__17, "mana", 999.0)
			J.fcall(master_3, ["reap"])
			var _f105 = func():
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
				var h_6 = (t_16.get("hp") if t_16 is Dictionary else J.g(t_16, "hp"))
				L_GameRuns.act("sk:reap")
				return (J.n(h_6) - J.n((t_16.get("hp") if t_16 is Dictionary else J.g(t_16, "hp"))))
			var d0_2 = J.fcall(_f105, [])
			J.sk((P__17.get("skMod") if P__17 is Dictionary else J.g(P__17, "skMod")), "reap", "a")
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
			var h_7 = (t_16.get("hp") if t_16 is Dictionary else J.g(t_16, "hp"))
			L_GameRuns.act("sk:reap")
			J.fcall(near_3, [(J.n(h_7) - J.n((t_16.get("hp") if t_16 is Dictionary else J.g(t_16, "hp")))), (J.n(d0_2) * J.n(L_GameFaithStory.MOON_HIGH)), 2.0, "Harvest Moon above the line"])
			J.sk((P__17.get("skMod") if P__17 is Dictionary else J.g(P__17, "skMod")), "reap", "b")
			if P__17 is Dictionary: P__17["hp"] = 100.0
			else: J.sk(P__17, "hp", 100.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cd", {})
			L_GameRuns.act("sk:reap")
			J.fcall(ok_3, [J.gt((P__17.get("hp") if P__17 is Dictionary else J.g(P__17, "hp")), 100.0), "Soul Reap heals on every reap"])
			J.fcall(master_3, ["edge"])
			J.sk((P__17.get("skMod") if P__17 is Dictionary else J.g(P__17, "skMod")), "edge", "a")
			J.fcall(fix_3, [0.01])
			L_GameRuns.act("strike")
			J.fcall(ok_3, [L_GameGateRules.hasSt(t_16, "sundered"), "Rending: a crit sunders"])
			J.sk((P__17.get("skMod") if P__17 is Dictionary else J.g(P__17, "skMod")), "edge", "b")
			J.fcall(fix_3, [0.5])
			J.del(t_16, "dots")
			L_GameRuns.act("strike")
			J.fcall(ok_3, [(J.g((t_16.get("dots") if t_16 is Dictionary else J.g(t_16, "dots")), "bleed") if J.t((t_16.get("dots") if t_16 is Dictionary else J.g(t_16, "dots"))) else (t_16.get("dots") if t_16 is Dictionary else J.g(t_16, "dots"))), "Bloodletting: the target bleeds"])
			J.fcall(master_3, ["deathless"])
			J.sk((P__17.get("skMod") if P__17 is Dictionary else J.g(P__17, "skMod")), "deathless", "a")
			if P__17 is Dictionary: P__17["mana"] = 0.0
			else: J.sk(P__17, "mana", 0.0)
			L_GameRuns.act("strike")
			var g1 = (P__17.get("mana") if P__17 is Dictionary else J.g(P__17, "mana"))
			J.sk((P__17.get("skMod") if P__17 is Dictionary else J.g(P__17, "skMod")), "deathless", "b")
			if P__17 is Dictionary: P__17["mana"] = 0.0
			else: J.sk(P__17, "mana", 0.0)
			L_GameRuns.act("strike")
			J.fcall(eq_3, [(J.n(g1) - J.n((P__17.get("mana") if P__17 is Dictionary else J.g(P__17, "mana")))), L_GameFaithStory.DEEP_REGEN, "Deep Well: a mana more each turn"])
			if P__17 is Dictionary: P__17["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__17, "hp", L_GamePlayer.pMax())
			if P__17 is Dictionary: P__17["shield"] = 0.0
			else: J.sk(P__17, "shield", 0.0)
			J.del((P__17.get("skMod") if P__17 is Dictionary else J.g(P__17, "skMod")), "deathless")
			L_GameRuns.hurtAlly(P__17, 200.0)
			var full = (J.n(L_GamePlayer.pMax()) - J.n((P__17.get("hp") if P__17 is Dictionary else J.g(P__17, "hp"))))
			if P__17 is Dictionary: P__17["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__17, "hp", L_GamePlayer.pMax())
			J.sk((P__17.get("skMod") if P__17 is Dictionary else J.g(P__17, "skMod")), "deathless", "b")
			L_GameRuns.hurtAlly(P__17, 200.0)
			J.fcall(ok_3, [J.lt((J.n(L_GamePlayer.pMax()) - J.n((P__17.get("hp") if P__17 is Dictionary else J.g(P__17, "hp")))), full), "Iron Will at full HP"])
			J.fcall(eq_3, [J.g(J.g(J.g(L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 40.0, "skills": {"reap": 3.0, "edge": 3.0, "deathless": 3.0}, "skMod": {"reap": "a", "edge": "b", "deathless": "b"}}}), "player"), "skMod"), "reap"), "a", "saved choices stay valid"])
		J.fcall(test_3, ["Rank 3: Necrotic Edge, Reap and Deathless Will choices each work in normal play", _f104])
	J.fcall(_f85, [])
	var _f106 = func():
		var _d107 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d107.get("test") if _d107 is Dictionary else J.g(_d107, "test"))
		var ok_4 = (_d107.get("ok") if _d107 is Dictionary else J.g(_d107, "ok"))
		var eq_4 = (_d107.get("eq") if _d107 is Dictionary else J.g(_d107, "eq"))
		var fresh_4 = (_d107.get("fresh") if _d107 is Dictionary else J.g(_d107, "fresh"))
		var foe_4 = (_d107.get("foe") if _d107 is Dictionary else J.g(_d107, "foe"))
		var arena_4 = (_d107.get("arena") if _d107 is Dictionary else J.g(_d107, "arena"))
		var mkMinion_4 = (_d107.get("mkMinion") if _d107 is Dictionary else J.g(_d107, "mkMinion"))
		var seed__4 = (_d107.get("seed") if _d107 is Dictionary else J.g(_d107, "seed"))
		var renderAll_4 = (_d107.get("renderAll") if _d107 is Dictionary else J.g(_d107, "renderAll"))
		var cdx_4 = (_d107.get("cdx") if _d107 is Dictionary else J.g(_d107, "cdx"))
		var _f108 = func():
			var _f109 = func():
				J.fcall(fresh_4, [])
				var _f110 = func(r_1 = null):
					return J.fcall(mkMinion_4, [{"role": r_1}])
				var m_13 = _f110
				J.fcall(eq_4, [L_GameGateRules.rowOf((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))), "b"])
				J.fcall(eq_4, [L_GameGateRules.rowOf(J.fcall(m_13, ["vanguard"])), "f"])
				J.fcall(eq_4, [L_GameGateRules.rowOf(J.fcall(m_13, ["reaper"])), "f"])
				J.fcall(eq_4, [L_GameGateRules.rowOf(J.fcall(m_13, ["striker"])), "b"])
				J.fcall(eq_4, [L_GameGateRules.rowOf(J.fcall(m_13, ["mender"])), "b"])
				J.fcall(eq_4, [L_GameGateRules.rowOf(J.fcall(foe_4, [{"role": "vanguard"}])), "f"])
				J.fcall(eq_4, [L_GameGateRules.rowOf(J.fcall(foe_4, [{"role": "reaper"}])), "f"])
				J.fcall(eq_4, [L_GameGateRules.rowOf(J.fcall(foe_4, [{"role": "striker"}])), "b"])
				J.fcall(eq_4, [L_GameGateRules.rowOf(J.fcall(foe_4, [{"role": "mender"}])), "b"])
				J.fcall(eq_4, [L_GameGateRules.rowOf(J.fcall(foe_4, [{"role": "striker", "boss": true}])), "f"])
				var s_5 = J.fcall(m_13, ["striker"])
				if s_5 is Dictionary: s_5["row"] = "f"
				else: J.sk(s_5, "row", "f")
				J.fcall(eq_4, [L_GameGateRules.rowOf(s_5), "f", "a chosen row wins"])
			var _f111 = func():
				J.fcall(fresh_4, [])
				var a_10 = J.fcall(foe_4, [{"hp": 1000000.0}])
				J.fcall(arena_4, [[a_10]])
				var v_11 = J.fcall(mkMinion_4, [{"role": "vanguard"}])
				var st = J.fcall(mkMinion_4, [{"role": "striker"}])
				J.fcall(seed__4, [11.0])
				var i_6 = 0.0
				var _first112 = true
				while true:
					if not _first112:
						i_6 = J.n(i_6) + 1.0
						pass
					_first112 = false
					if not (J.lt(i_6, 300.0)):
						break
					J.del(a_10, "it")
					L_GameGateRules.rollIntent(a_10)
					if (not J.eq(J.g((a_10.get("it") if a_10 is Dictionary else J.g(a_10, "it")), "t"), L_GameRuns.fxKey(v_11))):
						J.throw_(J.new_obj("Error", [("a melee foe planned to hit " + J.s(J.g((a_10.get("it") if a_10 is Dictionary else J.g(a_10, "it")), "t")))]))
						return null
					pass
				if a_10 is Dictionary: a_10["it"] = {"k": "atk", "t": "p"}
				else: J.sk(a_10, "it", {"k": "atk", "t": "p"})
				J.fcall(ok_4, [(not J.t(L_GameGateRules.intentOk(a_10))), "a plan on the back row is rolled again"])
				L_GameGateRules.planFoes()
				J.fcall(eq_4, [J.g((a_10.get("it") if a_10 is Dictionary else J.g(a_10, "it")), "t"), L_GameRuns.fxKey(v_11)])
				if a_10 is Dictionary: a_10["role"] = "striker"
				else: J.sk(a_10, "role", "striker")
				var seen = J.new_obj("Set", [])
				var i_7 = 0.0
				var _first113 = true
				while true:
					if not _first113:
						i_7 = J.n(i_7) + 1.0
						pass
					_first113 = false
					if not (J.lt(i_7, 300.0)):
						break
					J.del(a_10, "it")
					L_GameGateRules.rollIntent(a_10)
					J.mc_add(seen, J.g((a_10.get("it") if a_10 is Dictionary else J.g(a_10, "it")), "t"))
					pass
				var _t114 = J.mc_has(seen, "p")
				J.fcall(ok_4, [(J.mc_has(seen, L_GameRuns.fxKey(st)) if (_t114 is Array or _t114 is Dictionary or (_t114 and _t114 == _t114)) else _t114), "a striker reaches the back row"])
				if a_10 is Dictionary: a_10["role"] = "vanguard"
				else: J.sk(a_10, "role", "vanguard")
				if a_10 is Dictionary: a_10["boss"] = true
				else: J.sk(a_10, "boss", true)
				var sb = J.new_obj("Set", [])
				var i_8 = 0.0
				var _first115 = true
				while true:
					if not _first115:
						i_8 = J.n(i_8) + 1.0
						pass
					_first115 = false
					if not (J.lt(i_8, 300.0)):
						break
					J.del(a_10, "it")
					L_GameGateRules.rollIntent(a_10)
					J.mc_add(sb, J.g((a_10.get("it") if a_10 is Dictionary else J.g(a_10, "it")), "t"))
					pass
				J.fcall(ok_4, [J.mc_has(sb, "p"), "a boss reaches every row"])
				if a_10 is Dictionary: a_10["boss"] = false
				else: J.sk(a_10, "boss", false)
				if a_10 is Dictionary: a_10["role"] = "vanguard"
				else: J.sk(a_10, "role", "vanguard")
				if v_11 is Dictionary: v_11["hp"] = 0.0
				else: J.sk(v_11, "hp", 0.0)
				var s2 = J.new_obj("Set", [])
				var i_9 = 0.0
				var _first116 = true
				while true:
					if not _first116:
						i_9 = J.n(i_9) + 1.0
						pass
					_first116 = false
					if not (J.lt(i_9, 300.0)):
						break
					J.del(a_10, "it")
					L_GameGateRules.rollIntent(a_10)
					J.mc_add(s2, J.g((a_10.get("it") if a_10 is Dictionary else J.g(a_10, "it")), "t"))
					pass
				J.fcall(ok_4, [J.mc_has(s2, "p"), "with the front row down, melee reaches you"])
			return J.fcall(J.get_global("steps"), [["vanguards and reapers stand in front, strikers, menders and you at the back; bosses in front", _f109], ["foe melee strikes only the front row while it stands; ranged foes and bosses reach anyone", _f111]])
		J.fcall(test_4, ["Rows: vanguards and reapers stand in front, strikers, menders and you at the back; bosses in front (and 1 more)", _f108])
		var _f117 = func():
			var _f118 = func():
				J.fcall(fresh_4, [])
				var a_11 = J.fcall(foe_4, [{"hp": 1000000.0, "atk": 20.0}])
				J.fcall(arena_4, [[a_11]])
				var v_12 = J.fcall(mkMinion_4, [{"role": "vanguard"}])
				if v_12 is Dictionary: v_12["hp"] = 1000000.0
				else: J.sk(v_12, "hp", 1000000.0)
				if v_12 is Dictionary: v_12["maxHp"] = 1000000.0
				else: J.sk(v_12, "maxHp", 1000000.0)
				var _t119 = L_GamePlayer.pMax()
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "maxHp", _t119)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", _t119)
				J.fcall(seed__4, [4.0])
				var i_10 = 0.0
				var _first120 = true
				while true:
					if not _first120:
						i_10 = J.n(i_10) + 1.0
						pass
					_first120 = false
					if not (J.lt(i_10, 30.0)):
						break
					var hp_2 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp")
					L_GameRuns.act("strike")
					J.fcall(eq_4, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), hp_2, (("turn " + J.s(i_10)) + ": you are behind the front row")])
					pass
				if v_12 is Dictionary: v_12["row"] = "b"
				else: J.sk(v_12, "row", "b")
				var hit__1 = false
				var i_11 = 0.0
				var _first121 = true
				while true:
					if not _first121:
						i_11 = J.n(i_11) + 1.0
						pass
					_first121 = false
					if not ((J.lt(i_11, 30.0) and not (hit__1 is Array or hit__1 is Dictionary or (hit__1 and hit__1 == hit__1)))):
						break
					var hp_3 = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp")
					L_GameRuns.act("strike")
					if J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), hp_3):
						hit__1 = true
						pass
					pass
				J.fcall(ok_4, [hit__1, "nobody in front: you can be hit"])
			var _f122 = func():
				J.fcall(fresh_4, [])
				var a_12 = J.fcall(foe_4, [{"hp": 1000000.0}])
				J.fcall(arena_4, [[a_12]])
				var v_13 = J.fcall(mkMinion_4, [{"role": "vanguard"}])
				if v_13 is Dictionary: v_13["row"] = "b"
				else: J.sk(v_13, "row", "b")
				J.fcall(mkMinion_4, [{"role": "reaper"}])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt", 2.0)
				J.fcall(seed__4, [9.0])
				var i_12 = 0.0
				var _first123 = true
				while true:
					if not _first123:
						i_12 = J.n(i_12) + 1.0
						pass
					_first123 = false
					if not (J.lt(i_12, 200.0)):
						break
					J.del(a_12, "it")
					L_GameGateRules.rollIntent(a_12)
					if (not J.eq(J.g((a_12.get("it") if a_12 is Dictionary else J.g(a_12, "it")), "t"), L_GameRuns.fxKey(v_13))):
						J.throw_(J.new_obj("Error", [("Taunt lost a blow to " + J.s(J.g((a_12.get("it") if a_12 is Dictionary else J.g(a_12, "it")), "t")))]))
						return null
					pass
			var _f124 = func():
				J.fcall(fresh_4, [])
				var f_1 = J.fcall(foe_4, [{"name": "Front Foe", "hp": 1000000.0, "role": "vanguard"}])
				var b_7 = J.fcall(foe_4, [{"name": "Back Foe", "hp": 1000000.0, "role": "mender"}])
				J.fcall(arena_4, [[f_1, b_7]])
				L_GameRuns.setTarget((b_7.get("id") if b_7 is Dictionary else J.g(b_7, "id")))
				var v_14 = J.fcall(mkMinion_4, [{"role": "vanguard"}])
				var s_6 = J.fcall(mkMinion_4, [{"role": "striker"}])
				J.fcall(seed__4, [2.0])
				L_GameRuns.act("strike")
				var _f125 = func(l_11 = null):
					return (l_11.get("m") if l_11 is Dictionary else J.g(l_11, "m"))
				var L_ = J.mc_join(J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f125), "|")
				J.fcall(ok_4, [J.mc_includes(L_, (J.s((v_14.get("nick") if v_14 is Dictionary else J.g(v_14, "nick"))) + " hits Front Foe")), ("vanguard hits the front: " + J.s(L_))])
				J.fcall(ok_4, [J.mc_includes(L_, (J.s((s_6.get("nick") if s_6 is Dictionary else J.g(s_6, "nick"))) + " hits Back Foe")), "striker reaches the back"])
				J.fcall(ok_4, [J.mc_test(_RE23, L_), "you hit whom you choose"])
				if f_1 is Dictionary: f_1["hp"] = 0.0
				else: J.sk(f_1, "hp", 0.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log", [])
				L_GameRuns.act("strike")
				var _f126 = func(l_12 = null):
					return J.mc_startsWith((l_12.get("m") if l_12 is Dictionary else J.g(l_12, "m")), (J.s((v_14.get("nick") if v_14 is Dictionary else J.g(v_14, "nick"))) + " hits Back Foe"))
				J.fcall(ok_4, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f126), "front row down: melee reaches the back"])
			return J.fcall(J.get_global("steps"), [["the foe phase does what the intent says, and a vanguard moved back is not a front row", _f118], ["Taunt pulls melee onto your vanguards even in the back row", _f122], ["your melee hits the foe front row, strikers and your Strike reach the back", _f124]])
		J.fcall(test_4, ["Rows: the foe phase does what the intent says, and a vanguard moved back is not a front row (and 2 more)", _f117])
		var _f127 = func():
			var _f128 = func():
				J.fcall(fresh_4, [])
				var v_15 = J.fcall(mkMinion_4, [{"role": "vanguard"}])
				var s_7 = J.fcall(mkMinion_4, [{"role": "striker"}])
				J.fcall(eq_4, [L_GameGateRules.rowK(v_15), 1.0])
				J.fcall(eq_4, [L_GameGateRules.rowK(s_7), 1.0])
				if v_15 is Dictionary: v_15["row"] = "b"
				else: J.sk(v_15, "row", "b")
				J.fcall(eq_4, [L_GameGateRules.rowK(v_15), L_GameGateRules.BACK_MELEE])
				J.fcall(eq_4, [L_GameGateRules.BACK_MELEE, 0.5])
				if s_7 is Dictionary: s_7["row"] = "f"
				else: J.sk(s_7, "row", "f")
				J.fcall(eq_4, [L_GameGateRules.rowK(s_7), 1.0, "a striker in front keeps full damage"])
				var _f129 = func(row = null):
					J.fcall(fresh_4, [])
					var f_2 = J.fcall(foe_4, [{"name": "Dummy", "hp": 10000000.0, "atk": 0.0}])
					J.fcall(arena_4, [[f_2]])
					var m_14 = J.fcall(mkMinion_4, [{"role": "vanguard"}])
					if m_14 is Dictionary: m_14["atk"] = 1000.0
					else: J.sk(m_14, "atk", 1000.0)
					if m_14 is Dictionary: m_14["row"] = row
					else: J.sk(m_14, "row", row)
					J.fcall(seed__4, [5.0])
					var h_8 = (f_2.get("hp") if f_2 is Dictionary else J.g(f_2, "hp"))
					J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "atk", 0.0)
					L_GameRuns.act("strike")
					return (J.n(h_8) - J.n((f_2.get("hp") if f_2 is Dictionary else J.g(f_2, "hp"))))
				var run = _f129
				var front = J.fcall(run, ["f"])
				var back = J.fcall(run, ["b"])
				J.fcall(ok_4, [(J.gt(back, (J.n(front) * 0.3)) if J.t(J.lt(back, (J.n(front) * 0.7))) else J.lt(back, (J.n(front) * 0.7))), ((("back " + J.s(back)) + " vs front ") + J.s(front))])
			var _f130 = func():
				J.fcall(fresh_4, [])
				var v_16 = J.fcall(mkMinion_4, [{"role": "vanguard"}])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.mcall(L_UiInput.ACTIONS, "mrow", [J.s((v_16.get("uid") if v_16 is Dictionary else J.g(v_16, "uid")))])
				J.fcall(eq_4, [(v_16.get("row") if v_16 is Dictionary else J.g(v_16, "row")), "b"])
				J.mcall(L_UiInput.ACTIONS, "mrow", [J.s((v_16.get("uid") if v_16 is Dictionary else J.g(v_16, "uid")))])
				J.fcall(eq_4, [(v_16.get("row") if v_16 is Dictionary else J.g(v_16, "row")), "f"])
				J.fcall(arena_4, [[J.fcall(foe_4, [])]])
				J.mcall(L_UiInput.ACTIONS, "mrow", [J.s((v_16.get("uid") if v_16 is Dictionary else J.g(v_16, "uid")))])
				J.fcall(eq_4, [(v_16.get("row") if v_16 is Dictionary else J.g(v_16, "row")), "f", "no switching mid-fight"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if v_16 is Dictionary: v_16["row"] = "b"
				else: J.sk(v_16, "row", "b")
				var g = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
				J.fcall(eq_4, [J.g(J.gi((g.get("army") if g is Dictionary else J.g(g, "army")), 0.0), "row"), "b", "kept"])
				var j = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				J.sk(J.gi((j.get("army") if j is Dictionary else J.g(j, "army")), 0.0), "row", "side")
				J.fcall(eq_4, [J.g(J.gi(J.g(L_GamePlayer.normalizeSave(j), "army"), 0.0), "row"), null, "junk dropped: the role decides"])
			return J.fcall(J.get_global("steps"), [["a vanguard or reaper in the back row strikes for half damage; strikers lose nothing", _f128], ["switched out of battle only, saved on the minion, junk repaired on load", _f130]])
		J.fcall(test_4, ["Rows: a vanguard or reaper in the back row strikes for half damage; strikers lose nothing; switched out of battle only, saved on the minion, junk repaired on load", _f127])
		var _f131 = func():
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
			else: J.sk(L_Scenes.VIEW, "army", "cards")
			J.fcall(fresh_4, [])
			var v_17 = J.fcall(mkMinion_4, [{"role": "vanguard"}])
			J.fcall(mkMinion_4, [{"role": "striker"}])
			J.fcall(arena_4, [[J.fcall(foe_4, [{"role": "vanguard"}]), J.fcall(foe_4, [{"role": "striker"}])]])
			var h_9 = J.fcall(renderAll_4, ["battle"])
			var _t132 = J.mc_match(h_9, J.re("class=\"row-l\"", "g"))
			J.fcall(eq_4, [J.length_((_t132 if (_t132 is Array or _t132 is Dictionary or (_t132 and _t132 == _t132)) else [])), 4.0, "two rows a side"])
			J.fcall(ok_4, [(J.mc_indexOf(h_9, ">Front<") < J.mc_indexOf(h_9, ">Back<"))])
			J.fcall(ok_4, [(not J.mc_test(_RE24, h_9)), "no switch in battle"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			h_9 = J.fcall(renderAll_4, ["army"])
			var _t133 = J.mc_test(J.new_obj("RegExp", [(("data-a=\"mrow\" data-k=\"" + J.s((v_17.get("uid") if v_17 is Dictionary else J.g(v_17, "uid")))) + "\"")]), h_9)
			var _t134 = (J.mc_test(_RE25, h_9) if (_t133 is Array or _t133 is Dictionary or (_t133 and _t133 == _t133)) else _t133)
			J.fcall(ok_4, [(J.mc_test(_RE26, h_9) if (_t134 is Array or _t134 is Dictionary or (_t134 and _t134 == _t134)) else _t134)])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "compact"
			else: J.sk(L_Scenes.VIEW, "army", "compact")
			J.fcall(ok_4, [LT_GameTests.says(J.fcall(renderAll_4, ["compact"]), ["Front row"])])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["army"] = "cards"
			else: J.sk(L_Scenes.VIEW, "army", "cards")
			var _t135 = J.mc_test(_RE28, J.fcall(cdx_4, ["roles"]))
			J.fcall(ok_4, [(J.mc_test(_RE29, J.fcall(cdx_4, ["roles"])) if (_t135 is Array or _t135 is Dictionary or (_t135 and _t135 == _t135)) else _t135)])
			var _xs136 = J.exc_save()
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			pass
			if J.exc == null:
				var _f137 = func(t_17 = null):
					return J.fcall(ok_4, [(not J.eq(L_UiView.trText(t_17), t_17)), ("untranslated: " + J.s(t_17))])
				J.mc_forEach(["Front", "Back", "Front row", "Back row", "Move to back", "Move to front", "Rows", "Melee", "Reach", "Back-row melee", "What ignores rows"], _f137)
				pass
				if J.exc == null:
					J.fcall(ok_4, [J.eq(L_UiView.trText("Vanguard · Front row"), "Öncü · Ön sıra"), "a card tag"])
					pass
					if J.exc == null:
						var _f138 = func(x_3 = null):
							return J.mc_replace(x_3, J.re("&#39;", "g"), "'")
						var _f139 = func(x_4 = null):
							return J.mc_test(_RE30, x_4)
						var nodes = J.mc_filter(J.mc_map(J.mc_split(J.mc_replace(L_UiCodex.codexSection("roles"), J.re("<[^>]+>", "g"), "|"), "|"), _f138), _f139)
						pass
						if J.exc == null:
							J.fcall(ok_4, [((float(nodes.size()) if nodes is Array else J.length_(nodes)) >= 4.0)])
							pass
							if J.exc == null:
								var _f140 = func(x_5 = null):
									return J.fcall(ok_4, [(not J.eq(L_UiView.trText(x_5), x_5)), ("untranslated: " + J.s(x_5))])
								J.mc_forEach(nodes, _f140)
								pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs136)
		J.fcall(test_4, ["Rows: battle shows Front and Back, the Army tab toggles them, the Codex explains, all in Turkish too", _f131])
	J.fcall(_f106, [])
	var _f141 = func():
		var _d142 = J.g(J.builtin("window"), "LOTD_T")
		var test_5 = (_d142.get("test") if _d142 is Dictionary else J.g(_d142, "test"))
		var ok_5 = (_d142.get("ok") if _d142 is Dictionary else J.g(_d142, "ok"))
		var eq_5 = (_d142.get("eq") if _d142 is Dictionary else J.g(_d142, "eq"))
		var fix_4 = (_d142.get("fix") if _d142 is Dictionary else J.g(_d142, "fix"))
		var seed__5 = (_d142.get("seed") if _d142 is Dictionary else J.g(_d142, "seed"))
		var fresh_5 = (_d142.get("fresh") if _d142 is Dictionary else J.g(_d142, "fresh"))
		var foe_5 = (_d142.get("foe") if _d142 is Dictionary else J.g(_d142, "foe"))
		var arena_5 = (_d142.get("arena") if _d142 is Dictionary else J.g(_d142, "arena"))
		var mkMinion_5 = (_d142.get("mkMinion") if _d142 is Dictionary else J.g(_d142, "mkMinion"))
		var renderAll_5 = (_d142.get("renderAll") if _d142 is Dictionary else J.g(_d142, "renderAll"))
		var bossFight_4 = (_d142.get("bossFight") if _d142 is Dictionary else J.g(_d142, "bossFight"))
		var kills = [null]
		var _f143 = func(name = null, n_5 = null):
			if L_GameData.S is Dictionary: L_GameData.S["kills"] = ((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else {})
			else: J.sk(L_GameData.S, "kills", ((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else {}))
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), name, n_5)
		kills[0] = _f143
		var _f144 = func(e_5 = null):
			var h_10 = J.fcall(renderAll_5, ["knowledge"])
			var i_13 = J.mc_indexOf(h_10, (("data-u=\"" + J.s((e_5.get("id") if e_5 is Dictionary else J.g(e_5, "id")))) + "\""))
			J.fcall(ok_5, [J.ge(i_13, 0.0), "the foe card is drawn"])
			return J.mc_slice(h_10, i_13, J.mc_indexOf(h_10, "</button>", i_13))
		var card = _f144
		var _f145 = func():
			J.fcall(fresh_5, [])
			var a_13 = J.fcall(foe_5, [{"name": "Grim Biter", "base": "Tunnel Rat", "role": "striker", "atk": 300.0, "aff": ["vampiric"]}])
			J.fcall(arena_5, [[a_13]])
			L_GameGateRules.planFoes()
			if a_13 is Dictionary: a_13["it"] = {"k": "atk", "t": "p"}
			else: J.sk(a_13, "it", {"k": "atk", "t": "p"})
			J.fcall(kills[0], ["Tunnel Rat", 0.0])
			var c_3 = J.fcall(card, [a_13])
			var _t146 = J.mc_includes(c_3, "Attacks you")
			var _t147 = ((not J.mc_includes(c_3, "about ")) if (_t146 is Array or _t146 is Dictionary or (_t146 and _t146 == _t146)) else _t146)
			var _t148 = ((not J.mc_includes(c_3, "then likely")) if (_t147 is Array or _t147 is Dictionary or (_t147 and _t147 == _t147)) else _t147)
			J.fcall(ok_5, [((not J.mc_includes(c_3, "can crit")) if (_t148 is Array or _t148 is Dictionary or (_t148 and _t148 == _t148)) else _t148), "action only"])
			J.fcall(kills[0], ["Tunnel Rat", 25.0])
			var P__18 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__18 is Dictionary: P__18["shield"] = 40.0
			else: J.sk(P__18, "shield", 40.0)
			c_3 = J.fcall(card, [a_13])
			J.fcall(ok_5, [J.mc_includes(c_3, ("about " + J.s(L_UiScreens.aboutN(J.m_max_v([0.0, (J.n(L_GameRuns.allyDr(P__18, 300.0)) - 40.0)]))))), ("damage after reduction and ward: " + J.s(c_3))])
			J.fcall(ok_5, [J.mc_includes(c_3, "can crit"), "a striker can crit"])
			J.fcall(ok_5, [(not J.mc_includes(c_3, "then likely")), "not yet Known"])
			J.fcall(kills[0], ["Tunnel Rat", 75.0])
			c_3 = J.fcall(card, [a_13])
			var n_6 = L_GameGateRules.nextInfo(a_13)
			var _t149 = (J.mc_includes(c_3, "then likely") if (n_6 is Array or n_6 is Dictionary or (n_6 and n_6 == n_6)) else n_6)
			J.fcall(ok_5, [(J.mc_includes(c_3, (n_6.get("txt") if n_6 is Dictionary else J.g(n_6, "txt"))) if (_t149 is Array or _t149 is Dictionary or (_t149 and _t149 == _t149)) else _t149), "Known: the move after"])
			J.fcall(ok_5, [J.mc_includes(c_3, J.g((L_GamePhasesTown.AFFIX.get("vampiric") if L_GamePhasesTown.AFFIX is Dictionary else J.g(L_GamePhasesTown.AFFIX, "vampiric")), "desc")), "Known: the affix explained in the tooltip"])
		J.fcall(test_5, ["Knowledge: unstudied shows the action only; Studied adds the blow after reduction and ward and a crit mark; Known adds the next move and affixes", _f145])
		var _f150 = func():
			J.fcall(fresh_5, [])
			var b_8 = J.fcall(bossFight_4, [5.0])
			L_GameGateRules.giveAbility(b_8, "decree")
			if b_8 is Dictionary: b_8["abilT"] = 1.0
			else: J.sk(b_8, "abilT", 1.0)
			L_GameGateRules.planFoes()
			var P__19 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__19 is Dictionary: P__19["shield"] = 0.0
			else: J.sk(P__19, "shield", 0.0)
			J.fcall(mkMinion_5, [{"role": "striker"}])
			J.fcall(kills[0], [(b_8.get("base") if b_8 is Dictionary else J.g(b_8, "base")), 5.0])
			var c_4 = J.fcall(card, [b_8])
			var _t151 = J.mc_includes(c_4, "Gathers for Royal Decree")
			var _t152 = ((not J.mc_includes(c_4, "kn-ans")) if (_t151 is Array or _t151 is Dictionary or (_t151 and _t151 == _t151)) else _t151)
			J.fcall(ok_5, [((not J.mc_includes(c_4, "then likely")) if (_t152 is Array or _t152 is Dictionary or (_t152 and _t152 == _t152)) else _t152), "too few kills: no knowledge"])
			J.fcall(kills[0], [(b_8.get("base") if b_8 is Dictionary else J.g(b_8, "base")), 6.0])
			c_4 = J.fcall(card, [b_8])
			var _t153 = J.mc_includes(c_4, "then likely")
			J.fcall(ok_5, [(J.mc_includes(c_4, "Will use Royal Decree") if (_t153 is Array or _t153 is Dictionary or (_t153 and _t153 == _t153)) else _t153), "Known boss: then it lands"])
			J.fcall(ok_5, [(not J.mc_includes(c_4, ">you ")), "not yet Mastered"])
			J.fcall(kills[0], [(b_8.get("base") if b_8 is Dictionary else J.g(b_8, "base")), 15.0])
			c_4 = J.fcall(card, [b_8])
			var d_3 = L_GameRuns.allyDr(P__19, J.m_round((J.n(L_GamePlayer.pMax()) * 0.45)))
			J.fcall(ok_5, [J.mc_includes(c_4, ("you " + J.s(d_3))), ("Mastered: exact damage to you " + J.s(d_3))])
			J.fcall(kills[0], [(b_8.get("base") if b_8 is Dictionary else J.g(b_8, "base")), 35.0])
			c_4 = J.fcall(card, [b_8])
			var _t154 = J.mc_includes(c_4, "kn-ans")
			var _t155 = (J.mc_includes(c_4, "Bone Ward") if (_t154 is Array or _t154 is Dictionary or (_t154 and _t154 == _t154)) else _t154)
			var _t156 = (J.mc_includes(c_4, "Focus") if (_t155 is Array or _t155 is Dictionary or (_t155 and _t155 == _t155)) else _t155)
			J.fcall(ok_5, [((not J.mc_includes(c_4, ">Taunt<")) if (_t156 is Array or _t156 is Dictionary or (_t156 and _t156 == _t156)) else _t156), "Ledgered: ward and focus, no Taunt for a Decree"])
			if P__19 is Dictionary: P__19["shield"] = 5.0
			else: J.sk(P__19, "shield", 5.0)
			J.fcall(ok_5, [(not J.mc_includes(J.fcall(card, [b_8]), ">Bone Ward<")), "a ward already up is not offered"])
			if b_8 is Dictionary: b_8["charging"] = true
			else: J.sk(b_8, "charging", true)
			if b_8 is Dictionary: b_8["move"] = "decree"
			else: J.sk(b_8, "move", "decree")
			if P__19 is Dictionary: P__19["shield"] = 0.0
			else: J.sk(P__19, "shield", 0.0)
			c_4 = J.fcall(card, [b_8])
			var _t157 = J.mc_includes(c_4, "Charging: Royal Decree")
			var _t158 = (J.mc_includes(c_4, ("you " + J.s(d_3))) if (_t157 is Array or _t157 is Dictionary or (_t157 and _t157 == _t157)) else _t157)
			J.fcall(ok_5, [(J.mc_includes(c_4, "Focus breaks this") if (_t158 is Array or _t158 is Dictionary or (_t158 and _t158 == _t158)) else _t158), "the charge banner carries it too"])
		J.fcall(test_5, ["Knowledge: Mastered gives boss signature numbers, Ledgered the answers you hold; a boss needs 6/15/35 kills", _f150])
		var _f159 = func():
			var _f160 = func():
				J.fcall(fresh_5, [])
				J.fcall(seed__5, [4242.0])
				var A_ = J.fcall(foe_5, [{"name": "Foe A", "role": "striker", "atk": 2.0, "hp": 10000000.0}])
				var B = J.fcall(foe_5, [{"name": "Foe B", "role": "vanguard", "atk": 2.0, "hp": 10000000.0}])
				J.fcall(arena_5, [[A_, B]])
				var _f161 = func(r_2 = null):
					var m_15 = J.fcall(mkMinion_5, [{"role": r_2}])
					if m_15 is Dictionary: m_15["hp"] = 1000000.0
					else: J.sk(m_15, "hp", 1000000.0)
					if m_15 is Dictionary: m_15["maxHp"] = 1000000.0
					else: J.sk(m_15, "maxHp", 1000000.0)
				J.mc_forEach(["vanguard", "striker", "mender", "reaper"], _f161)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1000000.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 50.0)
				L_GameGateRules.planFoes()
				var t_18 = [null]
				t_18[0] = 0.0
				var _first162 = true
				while true:
					if not _first162:
						t_18[0] = J.n(t_18[0]) + 1.0
						pass
					_first162 = false
					if not (J.lt(t_18[0], 8.0)):
						break
					var _f163 = func(e_6 = null):
						return (J.call_static("Object", "assign", [{}, (e_6.get("it2") if e_6 is Dictionary else J.g(e_6, "it2"))]) if J.t((e_6.get("it2") if e_6 is Dictionary else J.g(e_6, "it2"))) else (e_6.get("it2") if e_6 is Dictionary else J.g(e_6, "it2")))
					var want = J.mc_map([A_, B], _f163)
					L_GameRuns.act("strike")
					J.fcall(eq_5, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
					var _f164 = func(e_7 = null, i_14 = null):
						J.fcall(eq_5, [J.call_static("JSON", "stringify", [(e_7.get("it") if e_7 is Dictionary else J.g(e_7, "it"))]), J.call_static("JSON", "stringify", [J.gi(want, i_14)]), (("turn " + J.s(t_18[0])) + ": the shown next move became the plan")])
					J.mc_forEach([A_, B], _f164)
					var _f165 = func(e_8 = null):
						return (e_8.get("it") if e_8 is Dictionary else J.g(e_8, "it"))
					var plan = J.mc_map([A_, B], _f165)
					J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log", [])
					L_GameRuns.act("strike")
					var _f166 = func(x_6 = null):
						return (x_6.get("m") if x_6 is Dictionary else J.g(x_6, "m"))
					var L__1 = J.mc_join(J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f166), "|")
					var _f167 = func(e_9 = null, i_15 = null):
						var _f168 = func(a_14 = null):
							return J.eq(L_GameRuns.fxKey(a_14), J.g(J.gi(plan, i_15), "t"))
						var tg = J.mc_find(L_GameRuns.allies(), _f168)
						J.fcall(ok_5, [J.mc_includes(L__1, ((J.s((e_9.get("name") if e_9 is Dictionary else J.g(e_9, "name"))) + " hits ") + J.s(("you" if J.eq((tg.get("id") if tg is Dictionary else J.g(tg, "id")), "p") else L_GameRuns.nameOf(tg))))), ((("carried out: " + J.s((e_9.get("name") if e_9 is Dictionary else J.g(e_9, "name")))) + " on ") + J.s(J.g(J.gi(plan, i_15), "t")))])
					J.mc_forEach([A_, B], _f167)
					pass
				var r_3 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				var _f169 = func(m_16 = null):
					return J.eq((m_16.get("role") if m_16 is Dictionary else J.g(m_16, "role")), "vanguard")
				var v_18 = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f169)
				if r_3 is Dictionary: r_3["taunt"] = 1.0
				else: J.sk(r_3, "taunt", 1.0)
				J.del(A_, "it2")
				L_GameGateRules.planFoes()
				J.fcall(eq_5, [J.g((A_.get("it2") if A_ is Dictionary else J.g(A_, "it2")), "t"), L_GameRuns.fxKey(v_18), "rolled under Taunt"])
				J.fcall(ok_5, [J.g((A_.get("it2") if A_ is Dictionary else J.g(A_, "it2")), "tn")])
				if r_3 is Dictionary: r_3["taunt"] = 0.0
				else: J.sk(r_3, "taunt", 0.0)
				J.del(A_, "it")
				L_GameGateRules.planFoes()
				J.fcall(ok_5, [(not J.t(J.g((A_.get("it") if A_ is Dictionary else J.g(A_, "it")), "tn"))), "Taunt lapsed: the promoted move is rolled again"])
				var _f170 = func(a_15 = null):
					return J.eq(L_GameRuns.fxKey(a_15), J.g((A_.get("it2") if A_ is Dictionary else J.g(A_, "it2")), "t"))
				var tgt = J.mc_find(L_GameRuns.allies(), _f170)
				if (not J.eq((tgt.get("id") if tgt is Dictionary else J.g(tgt, "id")), "p")):
					if tgt is Dictionary: tgt["hp"] = 0.0
					else: J.sk(tgt, "hp", 0.0)
					L_GameGateRules.planFoes()
					J.fcall(ok_5, [(not J.eq(J.g((A_.get("it2") if A_ is Dictionary else J.g(A_, "it2")), "t"), L_GameRuns.fxKey(tgt))), "its target fell: rolled again"])
					pass
			var _f171 = func():
				J.fcall(fresh_5, [])
				J.fcall(fix_4, [0.5])
				var b_9 = J.fcall(bossFight_4, [1.0])
				L_GameGateRules.giveAbility(b_9, "bonewall")
				if b_9 is Dictionary: b_9["abilT"] = 1.0
				else: J.sk(b_9, "abilT", 1.0)
				var _o172 = J.fcall(mkMinion_5, [{"role": "vanguard"}])
				var _t173 = 1000000.0
				if _o172 is Dictionary: _o172["maxHp"] = _t173
				else: J.sk(_o172, "maxHp", _t173)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "maxHp", 1000000.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 1000000.0)
				L_GameGateRules.planFoes()
				J.fcall(kills[0], [(b_9.get("base") if b_9 is Dictionary else J.g(b_9, "base")), 6.0])
				var said = L_GameGateRules.nextInfo(b_9)
				var it = J.call_static("JSON", "stringify", [(b_9.get("it") if b_9 is Dictionary else J.g(b_9, "it"))])
				J.fcall(eq_5, [(said.get("txt") if said is Dictionary else J.g(said, "txt")), J.g(L_GameGateRules.planTxt(b_9, (b_9.get("it") if b_9 is Dictionary else J.g(b_9, "it"))), "txt")])
				L_GameRuns.act("strike")
				J.fcall(ok_5, [J.gt((b_9.get("shield") if b_9 is Dictionary else J.g(b_9, "shield")), 0.0), "the wall went up"])
				J.fcall(eq_5, [J.call_static("JSON", "stringify", [(b_9.get("it") if b_9 is Dictionary else J.g(b_9, "it"))]), it, "the blow is kept for its next turn"])
			return J.fcall(J.get_global("steps"), [["the second intent is truthful: promoted and then carried out, re-rolled only when it no longer holds", _f160], ["a boss move turn keeps its planned blow, which the card showed as the next move", _f171]])
		J.fcall(test_5, ["Knowledge: the second intent is truthful: promoted and then carried out, re-rolled only when it no longer holds (and 1 more)", _f159])
		var _f174 = func():
			J.fcall(fresh_5, [])
			J.fcall(fix_4, [0.5])
			var m_17 = J.fcall(foe_5, [{"name": "Mender", "role": "mender", "hp": 1000.0}])
			var x_7 = J.fcall(foe_5, [{"name": "X", "hp": 1000.0}])
			J.fcall(arena_5, [[m_17, x_7]])
			J.fcall(mkMinion_5, [{"role": "vanguard"}])
			L_GameGateRules.planFoes()
			J.fcall(eq_5, [J.g((m_17.get("it2") if m_17 is Dictionary else J.g(m_17, "it2")), "k"), "atk", "nobody hurt: it attacks"])
			if x_7 is Dictionary: x_7["hp"] = 100.0
			else: J.sk(x_7, "hp", 100.0)
			J.del(m_17, "it")
			L_GameGateRules.planFoes()
			J.fcall(eq_5, [J.g((m_17.get("it") if m_17 is Dictionary else J.g(m_17, "it")), "k"), "heal"])
			J.fcall(eq_5, [J.g((m_17.get("it") if m_17 is Dictionary else J.g(m_17, "it")), "t"), (x_7.get("id") if x_7 is Dictionary else J.g(x_7, "id")), "the promoted attack gives way to a heal"])
		J.fcall(test_5, ["Knowledge: menders heal whoever is most hurt when the move comes up, as a fresh roll would", _f174])
		var _f175 = func():
			J.fcall(fresh_5, [])
			var a_16 = J.fcall(foe_5, [{"name": "A", "role": "striker", "atk": 5.0}])
			var b_10 = J.fcall(foe_5, [{"name": "B", "role": "striker", "atk": 5.0, "hp": 300.0, "maxHp": 1000.0}])
			J.fcall(arena_5, [[a_16, b_10]])
			var v_19 = J.fcall(mkMinion_5, [{"role": "vanguard"}])
			var s_8 = J.fcall(mkMinion_5, [{"role": "striker"}])
			var md_3 = J.fcall(mkMinion_5, [{"role": "mender"}])
			J.fcall(mkMinion_5, [{"role": "reaper"}])
			L_GameGateRules.planFoes()
			if a_16 is Dictionary: a_16["it"] = {"k": "atk", "t": "p"}
			else: J.sk(a_16, "it", {"k": "atk", "t": "p"})
			if b_10 is Dictionary: b_10["it"] = {"k": "atk", "t": L_GameRuns.fxKey(s_8)}
			else: J.sk(b_10, "it", {"k": "atk", "t": L_GameRuns.fxKey(s_8)})
			var h_11 = J.fcall(renderAll_5, ["hints"])
			J.fcall(ok_5, [J.mc_includes(h_11, "pulls 2"), "two blows to pull"])
			if b_10 is Dictionary: b_10["it"] = {"k": "atk", "t": L_GameRuns.fxKey(v_19)}
			else: J.sk(b_10, "it", {"k": "atk", "t": L_GameRuns.fxKey(v_19)})
			J.fcall(ok_5, [J.mc_includes(J.fcall(renderAll_5, ["hints"]), "pulls 1"), "a blow already on a vanguard is not counted"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield", 0.0)
			var w_3 = J.m_min_v([J.m_round((J.n(L_GamePlayer.pMax()) * 0.6)), J.m_round((J.n((md_3.get("atk") if md_3 is Dictionary else J.g(md_3, "atk"))) * 1.5))])
			J.fcall(ok_5, [J.mc_includes(J.fcall(renderAll_5, ["hints"]), (("+" + J.s(w_3)) + " ward")), "Bone Shield ward"])
			var _t176 = J.mc_includes(J.fcall(card, [b_10]), "kn-exe")
			J.fcall(ok_5, [((not J.mc_includes(J.fcall(card, [a_16]), "kn-exe")) if (_t176 is Array or _t176 is Dictionary or (_t176 and _t176 == _t176)) else _t176), "Execute marks the foe below 40%"])
			L_GameFaithStory.command("vanguard")
			L_GameFaithStory.command("mender")
			L_GameFaithStory.command("reaper")
			h_11 = J.fcall(renderAll_5, ["hints"])
			var _t177 = (not J.mc_includes(h_11, "pulls "))
			var _t178 = ((not J.mc_includes(h_11, "kn-exe")) if (_t177 is Array or _t177 is Dictionary or (_t177 and _t177 == _t177)) else _t177)
			J.fcall(ok_5, [((not J.mc_test(_RE31, h_11)) if (_t178 is Array or _t178 is Dictionary or (_t178 and _t178 == _t178)) else _t178), "given: hints hidden"])
			J.fcall(fresh_5, [])
			var c_5 = J.fcall(bossFight_4, [5.0])
			if c_5 is Dictionary: c_5["charging"] = true
			else: J.sk(c_5, "charging", true)
			if c_5 is Dictionary: c_5["move"] = "decree"
			else: J.sk(c_5, "move", "decree")
			J.fcall(mkMinion_5, [{"role": "striker"}])
			J.fcall(ok_5, [J.mc_includes(J.fcall(card, [c_5]), "Focus breaks this")])
			L_GameFaithStory.command("striker")
			J.fcall(ok_5, [(not J.mc_includes(J.fcall(card, [c_5]), "Focus breaks this")), "Focus given"])
		J.fcall(test_5, ["Order hints: Taunt pulls, Bone Shield ward, Execute marks, Focus on a charge; each gone once its order is given", _f175])
		var _f179 = func():
			var _f180 = func():
				J.fcall(fresh_5, [])
				var b_11 = J.fcall(bossFight_4, [5.0])
				L_GameGateRules.giveAbility(b_11, "cinder")
				if b_11 is Dictionary: b_11["abilT"] = 2.0
				else: J.sk(b_11, "abilT", 2.0)
				var e_10 = J.fcall(foe_5, [{"name": "Low", "role": "striker", "hp": 100.0, "maxHp": 1000.0, "aff": ["vampiric"]}])
				J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), e_10)
				var _f181 = func(r_4 = null):
					return J.fcall(mkMinion_5, [{"role": r_4}])
				J.mc_forEach(["vanguard", "striker", "mender", "reaper"], _f181)
				L_GameGateRules.planFoes()
				J.fcall(kills[0], [(b_11.get("base") if b_11 is Dictionary else J.g(b_11, "base")), 99.0])
				J.fcall(kills[0], [(e_10.get("base") if e_10 is Dictionary else J.g(e_10, "base")), 999.0])
				J.fcall(renderAll_5, ["warm-up"])
				var before = (J.call_static("JSON", "stringify", [(L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))]) + J.call_static("JSON", "stringify", [(L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))]))
				var R = J.g(J.builtin("Math"), "random")
				var _f182 = func():
					J.throw_(J.new_obj("Error", [("random during render " + J.mc_join(J.mc_slice(J.mc_split(J.g(J.new_obj("Error", []), "stack"), "\n"), 2.0, 6.0), " < "))]))
					return null
				J.sk(J.builtin("Math"), "random", _f182)
				var _xs183 = J.exc_save()
				J.fcall(renderAll_5, ["no rng"])
				pass
				if J.exc == null:
					if b_11 is Dictionary: b_11["charging"] = true
					else: J.sk(b_11, "charging", true)
					pass
					if J.exc == null:
						if b_11 is Dictionary: b_11["move"] = "cinder"
						else: J.sk(b_11, "move", "cinder")
						pass
						if J.exc == null:
							J.fcall(renderAll_5, ["no rng, charging"])
							pass
							if J.exc == null:
								J.del(b_11, "charging")
								pass
								if J.exc == null:
									J.del(b_11, "move")
									pass
				J.sk(J.builtin("Math"), "random", R)
				J.exc_restore(_xs183)
				J.fcall(eq_5, [(J.call_static("JSON", "stringify", [(L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))]) + J.call_static("JSON", "stringify", [(L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))])), before, "nothing changed"])
			var _f184 = func():
				var _f185 = func(draw = null):
					J.fcall(fresh_5, [])
					J.fcall(renderAll_5, ["warm-up"])
					J.fcall(seed__5, [9.0])
					var A__1 = J.fcall(foe_5, [{"name": "A", "role": "striker", "atk": 30.0, "hp": 4000.0}])
					var B_1 = J.fcall(foe_5, [{"name": "B", "role": "mender", "atk": 20.0, "hp": 3000.0}])
					J.fcall(arena_5, [[A__1, B_1]])
					var _f186 = func(r_5 = null):
						return J.fcall(mkMinion_5, [{"role": r_5, "lvl": 20.0}])
					J.mc_forEach(["vanguard", "striker", "mender"], _f186)
					L_GameGateRules.planFoes()
					J.fcall(kills[0], ["Tunnel Rat", 999.0])
					var L__2 = []
					var shown = false
					var t_19 = 0.0
					var _first187 = true
					while true:
						if not _first187:
							t_19 = J.n(t_19) + 1.0
							pass
						_first187 = false
						if not ((J.lt(t_19, 12.0) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))):
							break
						if J.mc_includes(J.fcall(renderAll_5, ["fight"]), "class=\"kn"):
							shown = true
							pass
						J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log", [])
						L_GameRuns.act("strike")
						var _f188 = func(x_8 = null):
							return (x_8.get("m") if x_8 is Dictionary else J.g(x_8, "m"))
						J.mc_push(L__2, J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f188))
						pass
					J.fcall(ok_5, [J.eq(shown, draw), ("knowledge drawn: " + J.s(draw))])
					var _f189 = func(m_18 = null):
						return (m_18.get("hp") if m_18 is Dictionary else J.g(m_18, "hp"))
					return J.call_static("JSON", "stringify", [[L__2, J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f189), (A__1.get("hp") if A__1 is Dictionary else J.g(A__1, "hp")), (B_1.get("hp") if B_1 is Dictionary else J.g(B_1, "hp"))]])
				var fight = _f185
				var K = L_GameGateRules.foeKnow
				var O = L_GameGateRules.orderHints
				var on = J.fcall(fight, [true])
				var off = null
				var _xs190 = J.exc_save()
				var _f191 = func():
					return {"lv": 0.0}
				L_GameGateRules.foeKnow = _f191
				pass
				if J.exc == null:
					var _f192 = func():
						return {}
					L_GameGateRules.orderHints = _f192
					pass
					if J.exc == null:
						off = J.fcall(fight, [false])
						pass
				L_GameGateRules.foeKnow = K
				L_GameGateRules.orderHints = O
				J.exc_restore(_xs190)
				J.fcall(eq_5, [on, off])
			return J.fcall(J.get_global("steps"), [["drawing it never touches Math.random or the game state", _f180], ["the same seeded fight ends the same whether or not its knowledge is drawn", _f184]])
		J.fcall(test_5, ["Knowledge: drawing it never touches Math.random or the game state; the same seeded fight ends the same whether or not its knowledge is drawn", _f179])
		var _f193 = func():
			var _f194 = func(draw_1 = null):
				J.fcall(fresh_5, [])
				J.fcall(renderAll_5, ["warm-up"])
				J.fcall(seed__5, [9.0])
				var A__2 = J.fcall(foe_5, [{"name": "A", "role": "striker", "atk": 30.0, "hp": 4000.0}])
				var B_2 = J.fcall(foe_5, [{"name": "B", "role": "mender", "atk": 20.0, "hp": 3000.0}])
				J.fcall(arena_5, [[A__2, B_2]])
				var _f195 = func(r_6 = null):
					return J.fcall(mkMinion_5, [{"role": r_6, "lvl": 20.0}])
				J.mc_forEach(["vanguard", "striker", "mender", "reaper"], _f195)
				L_GameGateRules.planFoes()
				J.fcall(kills[0], ["Tunnel Rat", 999.0])
				var t_20 = 0.0
				var _first196 = true
				while true:
					if not _first196:
						t_20 = J.n(t_20) + 1.0
						pass
					_first196 = false
					if not ((J.lt(t_20, 12.0) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))):
						break
					if (draw_1 is Array or draw_1 is Dictionary or (draw_1 and draw_1 == draw_1)):
						J.fcall(renderAll_5, ["fight"])
						pass
					L_GameRuns.act("strike")
					pass
				return J.call_static("JSON", "stringify", [[(L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))]])
			var fight_1 = _f194
			J.fcall(eq_5, [J.fcall(fight_1, [true]), J.fcall(fight_1, [false])])
		J.fcall(test_5, ["Safety: the same seeded fight ends with identical state whether or not render() runs each turn", _f193])
		var _f197 = func():
			var cx = L_UiCodex.codexSection("basics")
			var _t198 = J.mc_includes(cx, "What the Ledger tells you")
			J.fcall(ok_5, [(J.mc_includes(cx, "Ledgered") if (_t198 is Array or _t198 is Dictionary or (_t198 and _t198 == _t198)) else _t198)])
			var _xs199 = J.exc_save()
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			pass
			if J.exc == null:
				var _f200 = func(t_21 = null):
					return J.fcall(ok_5, [(not J.eq(L_UiView.trText(t_21), t_21)), ("untranslated: " + J.s(t_21))])
				J.mc_forEach(["about 120", "can crit", "you 85", "army 40", "vanguard 60", "then likely", "Focus breaks this", "pulls 3", "12 ward", "Taunt pulls this onto a vanguard", "Bone Ward soaks it", "Grave Chill freezes it first", "Focus breaks it", "A striker: its blow can crit for 80% more and open a wound", "Below 40% HP: Execute doubles your reapers' blows on it this turn"], _f200)
				pass
				if J.exc == null:
					var i_16 = J.mc_indexOf(cx, "What the Ledger tells you")
					var part = J.mc_slice(cx, i_16, J.mc_indexOf(cx, "<p class=\"group-h\">Lore", i_16))
					pass
					if J.exc == null:
						var _f201 = func(x_9 = null):
							return J.mc_trim(J.mc_replace(x_9, J.re("&#39;", "g"), "'"))
						var _f202 = func(x_10 = null):
							return J.mc_test(_RE32, x_10)
						var _f203 = func(x_11 = null):
							return J.fcall(ok_5, [(not J.eq(L_UiView.trText(x_11), x_11)), ("untranslated: " + J.s(x_11))])
						J.mc_forEach(J.mc_filter(J.mc_map(J.mc_split(J.mc_replace(part, J.re("<[^>]+>", "g"), "|"), "|"), _f201), _f202), _f203)
						pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs199)
		J.fcall(test_5, ["Knowledge: the Codex explains it, and all of it reads in Turkish", _f197])
	J.fcall(_f141, [])
	var _f204 = func():
		var _d205 = J.g(J.builtin("window"), "LOTD_T")
		var test_6 = (_d205.get("test") if _d205 is Dictionary else J.g(_d205, "test"))
		var ok_6 = (_d205.get("ok") if _d205 is Dictionary else J.g(_d205, "ok"))
		var eq_6 = (_d205.get("eq") if _d205 is Dictionary else J.g(_d205, "eq"))
		var fix_5 = (_d205.get("fix") if _d205 is Dictionary else J.g(_d205, "fix"))
		var fresh_6 = (_d205.get("fresh") if _d205 is Dictionary else J.g(_d205, "fresh"))
		var foe_6 = (_d205.get("foe") if _d205 is Dictionary else J.g(_d205, "foe"))
		var arena_6 = (_d205.get("arena") if _d205 is Dictionary else J.g(_d205, "arena"))
		var mkMinion_6 = (_d205.get("mkMinion") if _d205 is Dictionary else J.g(_d205, "mkMinion"))
		var corpse_4 = (_d205.get("corpse") if _d205 is Dictionary else J.g(_d205, "corpse"))
		var raiseScene_4 = (_d205.get("raiseScene") if _d205 is Dictionary else J.g(_d205, "raiseScene"))
		var renderAll_6 = (_d205.get("renderAll") if _d205 is Dictionary else J.g(_d205, "renderAll"))
		var cdx_5 = (_d205.get("cdx") if _d205 is Dictionary else J.g(_d205, "cdx"))
		var _f206 = func(atk_1 = null, row_1 = null):
			J.fcall(fresh_6, [10.0])
			var a_17 = J.fcall(foe_6, [{"name": "Grim Biter", "hp": 1000000.0, "atk": atk_1, "role": "striker"}])
			J.fcall(arena_6, [[a_17]])
			var v_20 = J.fcall(mkMinion_6, [{"role": "vanguard"}])
			if v_20 is Dictionary: v_20["hp"] = 1000000.0
			else: J.sk(v_20, "hp", 1000000.0)
			if v_20 is Dictionary: v_20["maxHp"] = 1000000.0
			else: J.sk(v_20, "maxHp", 1000000.0)
			if (row_1 is Array or row_1 is Dictionary or (row_1 and row_1 == row_1)):
				if v_20 is Dictionary: v_20["row"] = row_1
				else: J.sk(v_20, "row", row_1)
				pass
			var P__20 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if P__20 is Dictionary: P__20["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__20, "hp", L_GamePlayer.pMax())
			if P__20 is Dictionary: P__20["shield"] = 0.0
			else: J.sk(P__20, "shield", 0.0)
			J.fcall(fix_5, [0.99])
			if a_17 is Dictionary: a_17["it"] = {"k": "atk", "t": "p"}
			else: J.sk(a_17, "it", {"k": "atk", "t": "p"})
			return {"a": a_17, "v": v_20, "P": P__20}
		var room = _f206
		var _f207 = func():
			var _f208 = func():
				var _d209 = J.fcall(room, [5000.0])
				var v_21 = (_d209.get("v") if _d209 is Dictionary else J.g(_d209, "v"))
				var P__21 = (_d209.get("P") if _d209 is Dictionary else J.g(_d209, "P"))
				var cap = J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameFaithStory.TETHER)))
				L_GameRuns.act("strike")
				J.fcall(eq_6, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle", "you stand"])
				J.fcall(eq_6, [(P__21.get("hp") if P__21 is Dictionary else J.g(P__21, "hp")), (J.n(L_GamePlayer.pMax()) - J.n(cap)), "exactly the cap"])
				J.fcall(ok_6, [((J.n((v_21.get("maxHp") if v_21 is Dictionary else J.g(v_21, "maxHp"))) - J.n((v_21.get("hp") if v_21 is Dictionary else J.g(v_21, "hp")))) > 4000.0), "the vanguard took the rest"])
				var _f210 = func(l_13 = null):
					return J.mc_test(_RE33, (l_13.get("m") if l_13 is Dictionary else J.g(l_13, "m")))
				J.fcall(ok_6, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f210), "logged"])
				J.fcall(ok_6, [J.ge(L_GamePlayer.T_("tethered"), 1.0), "counted"])
			var _f211 = func():
				var _d212 = J.fcall(room, [5000.0, "b"])
				var v_22 = (_d212.get("v") if _d212 is Dictionary else J.g(_d212, "v"))
				var P__22 = (_d212.get("P") if _d212 is Dictionary else J.g(_d212, "P"))
				L_GameRuns.act("strike")
				J.fcall(eq_6, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat", "a back-row army cannot hold the blow"])
				J.fcall(eq_6, [(v_22.get("hp") if v_22 is Dictionary else J.g(v_22, "hp")), (v_22.get("maxHp") if v_22 is Dictionary else J.g(v_22, "maxHp")), "and takes none of it"])
				var _t213 = J.fcall(room, [5.0])
				v_22 = (_t213.get("v") if _t213 is Dictionary else J.g(_t213, "v"))
				P__22 = (_t213.get("P") if _t213 is Dictionary else J.g(_t213, "P"))
				L_GameRuns.act("strike")
				var _t214 = J.lt((P__22.get("hp") if P__22 is Dictionary else J.g(P__22, "hp")), L_GamePlayer.pMax())
				J.fcall(ok_6, [(J.gt((P__22.get("hp") if P__22 is Dictionary else J.g(P__22, "hp")), (J.n(L_GamePlayer.pMax()) - 20.0)) if (_t214 is Array or _t214 is Dictionary or (_t214 and _t214 == _t214)) else _t214), "a small blow lands on you"])
				J.fcall(eq_6, [(v_22.get("hp") if v_22 is Dictionary else J.g(v_22, "hp")), (v_22.get("maxHp") if v_22 is Dictionary else J.g(v_22, "maxHp")), "the tether stays out of it"])
				var _t215 = J.fcall(room, [5000.0])
				v_22 = (_t215.get("v") if _t215 is Dictionary else J.g(_t215, "v"))
				P__22 = (_t215.get("P") if _t215 is Dictionary else J.g(_t215, "P"))
				var cap_1 = J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameFaithStory.TETHER)))
				if P__22 is Dictionary: P__22["shield"] = 100.0
				else: J.sk(P__22, "shield", 100.0)
				L_GameRuns.act("strike")
				J.fcall(eq_6, [(P__22.get("shield") if P__22 is Dictionary else J.g(P__22, "shield")), 0.0, "the ward went first"])
				J.fcall(eq_6, [(P__22.get("hp") if P__22 is Dictionary else J.g(P__22, "hp")), (J.n(L_GamePlayer.pMax()) - J.n(cap_1)), "then the cap"])
				var _t216 = J.fcall(room, [1.0])
				v_22 = (_t216.get("v") if _t216 is Dictionary else J.g(_t216, "v"))
				P__22 = (_t216.get("P") if _t216 is Dictionary else J.g(_t216, "P"))
				var d_4 = J.m_round((J.n(L_GamePlayer.pMax()) * 0.9))
				var want_1 = (J.n((P__22.get("hp") if P__22 is Dictionary else J.g(P__22, "hp"))) - J.n(L_GameRuns.allyDr(P__22, d_4)))
				L_GameRuns.hurtAlly(P__22, d_4)
				J.fcall(eq_6, [(P__22.get("hp") if P__22 is Dictionary else J.g(P__22, "hp")), want_1, "not a blow: no cap"])
				J.fcall(eq_6, [(v_22.get("hp") if v_22 is Dictionary else J.g(v_22, "hp")), (v_22.get("maxHp") if v_22 is Dictionary else J.g(v_22, "maxHp"))])
			return J.fcall(J.get_global("steps"), [["while a minion holds the front row, one foe blow takes at most half your max HP and the minion takes the rest", _f208], ["no front row, no tether; a small blow is not touched; Bone Ward soaks first; damage over time is never tethered", _f211]])
		J.fcall(test_6, ["Tether: while a minion holds the front row, one foe blow takes at most half your max HP and the minion takes the rest (and 1 more)", _f207])
		var _f217 = func():
			var _d218 = J.fcall(room, [5000.0])
			var v_23 = (_d218.get("v") if _d218 is Dictionary else J.g(_d218, "v"))
			var P__23 = (_d218.get("P") if _d218 is Dictionary else J.g(_d218, "P"))
			var cap_2 = J.m_round((J.n(L_GamePlayer.pMax()) * J.n(L_GameFaithStory.TETHER)))
			J.fcall(eq_6, [L_GameGateRules.afterWard(P__23, 99999.0), cap_2, "previews are capped"])
			if v_23 is Dictionary: v_23["row"] = "b"
			else: J.sk(v_23, "row", "b")
			J.fcall(eq_6, [L_GameGateRules.afterWard(P__23, 99999.0), 99999.0, "not without a front row"])
			if v_23 is Dictionary: v_23["row"] = "f"
			else: J.sk(v_23, "row", "f")
			J.fcall(mkMinion_6, [{"role": "vanguard"}])
			L_GameRuns.act("guard")
			J.fcall(ok_6, [(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "guard") != null), "Guard given"])
			J.sk(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0), "it", {"k": "atk", "t": "p"})
			L_GameRuns.act("strike")
			var _f219 = func(l_14 = null):
				return J.mc_test(_RE34, (l_14.get("m") if l_14 is Dictionary else J.g(l_14, "m")))
			J.fcall(ok_6, [((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "guard") != null) if J.t((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "guard") != null)) else (not J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f219))), "a held blow does not spend Guard"])
			var _f220 = func(l_15 = null):
				return J.mc_test(_RE35, (l_15.get("m") if l_15 is Dictionary else J.g(l_15, "m")))
			J.fcall(ok_6, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f220)])
			var _t221 = J.fcall(room, [1.0])
			v_23 = (_t221.get("v") if _t221 is Dictionary else J.g(_t221, "v"))
			P__23 = (_t221.get("P") if _t221 is Dictionary else J.g(_t221, "P"))
			var h_12 = J.fcall(renderAll_6, ["tether pill"])
			var _t222 = J.mc_test(_RE36, h_12)
			J.fcall(ok_6, [(J.mc_includes(h_12, "Tethered") if (_t222 is Array or _t222 is Dictionary or (_t222 and _t222 == _t222)) else _t222), "the pill on you"])
			J.fcall(ok_6, [J.mc_includes(J.fcall(cdx_5, ["roles"]), "Soul Tether"), "Codex row"])
			J.fcall(ok_6, [J.mc_startsWith(L_UiView.trText("Soul Tether: Vesk takes 120 of the blow for you."), "Ruh Bağı:"), "log in Turkish"])
			J.fcall(ok_6, [(not J.eq(L_UiView.trText(L_GameFaithStory.tetherTxt()), L_GameFaithStory.tetherTxt())), "rule in Turkish"])
		J.fcall(test_6, ["Tether: the blow previews and Guard count it; the battle shows a Tethered pill; Codex and Turkish", _f217])
		var _f223 = func():
			J.fcall(fresh_6, [20.0])
			var k_2 = J.fcall(mkMinion_6, [{"name": "The Rat King", "kind": "The Rat King", "role": "reaper", "boss": true, "lvl": 10.0}])
			var r_7 = J.fcall(raiseScene_4, [[J.fcall(corpse_4, [{"name": "The Rat King", "base": "The Rat King", "role": "reaper", "boss": true, "lvl": 3.0}]), J.fcall(corpse_4, [{"name": "The Crypt Warden", "base": "The Crypt Warden", "role": "reaper", "rankI": 1.0, "boss": true, "lvl": 6.0}])], 20.0])
			var _d224 = (r_7.get("corpses") if r_7 is Dictionary else J.g(r_7, "corpses"))
			var c1 = (_d224[0] if _d224 is Array and _d224.size() > 0 else J.gi(_d224, 0.0))
			var c2 = (_d224[1] if _d224 is Array and _d224.size() > 1 else J.gi(_d224, 1.0))
			var _t225 = L_GameRuns.soulBound(c1)
			J.fcall(ok_6, [((not J.t(L_GameRuns.soulBound(c2))) if (_t225 is Array or _t225 is Dictionary or (_t225 and _t225 == _t225)) else _t225)])
			J.fcall(eq_6, [L_GameRuns.raiseChance(c1), 0.0])
			J.fcall(eq_6, [L_GameRuns.saltChance(c1), 0.0])
			J.fcall(ok_6, [J.gt(L_GameRuns.raiseChance(c2), 0.0), "another boss is fine"])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", L_GamePlayer.pMana())
			if L_GameData.S is Dictionary: L_GameData.S["salts"] = 1.0
			else: J.sk(L_GameData.S, "salts", 1.0)
			var mana = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana")
			L_GameRuns.tryRaise((c1.get("id") if c1 is Dictionary else J.g(c1, "id")), true)
			J.fcall(eq_6, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"), mana, "no mana spent"])
			J.fcall(eq_6, [(L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 1.0, "no salt spent"])
			J.fcall(ok_6, [(not J.t((c1.get("tried") if c1 is Dictionary else J.g(c1, "tried")))), "not tried"])
			var _f226 = func(e_11 = null):
				return J.eq((e_11.get("m") if e_11 is Dictionary else J.g(e_11, "m")), "The Rat King's soul is already bound to you.")
			J.fcall(ok_6, [J.mc_some((r_7.get("events") if r_7 is Dictionary else J.g(r_7, "events")), _f226), "told why"])
			var h_13 = J.fcall(renderAll_6, ["bound"])
			J.fcall(ok_6, [J.mc_includes(h_13, "Soul already bound"), "raise screen"])
			J.fcall(ok_6, [(not J.mc_test(J.new_obj("RegExp", [(("data-a=\"raise\" data-k=\"" + J.s((c1.get("id") if c1 is Dictionary else J.g(c1, "id")))) + "\"")]), h_13)), "no raise button for it"])
			var _f227 = func(m_19 = null):
				return (not J.eq(m_19, k_2))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f227)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f227))
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = [k_2]
			else: J.sk(L_GameData.S, "reserve", [k_2])
			J.fcall(ok_6, [L_GameRuns.soulBound(c1), "in the Reserve"])
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = []
			else: J.sk(L_GameData.S, "reserve", [])
			if L_GameData.S is Dictionary: L_GameData.S["raids"] = [{"units": [k_2]}]
			else: J.sk(L_GameData.S, "raids", [{"units": [k_2]}])
			J.fcall(ok_6, [L_GameRuns.soulBound(c1), "on a raid"])
			if L_GameData.S is Dictionary: L_GameData.S["raids"] = []
			else: J.sk(L_GameData.S, "raids", [])
			J.fcall(ok_6, [(not J.t(L_GameRuns.soulBound(c1))), "released: free again"])
			J.fcall(ok_6, [J.gt(L_GameRuns.raiseChance(c1), 0.0)])
			J.fcall(ok_6, [(not J.t(L_GameRuns.soulBound(J.fcall(corpse_4, [{"base": "Tunnel Rat"}])))), "ordinary bodies never"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(ok_6, [J.mc_includes(J.fcall(cdx_5, ["raising"]), "One soul per boss"), "Codex"])
			var _t228 = (not J.eq(L_UiView.trText(L_GameRuns.SOUL_BOUND), L_GameRuns.SOUL_BOUND))
			J.fcall(ok_6, [((not J.eq(L_UiView.trText("The Rat King's soul is already bound to you."), "The Rat King's soul is already bound to you.")) if (_t228 is Array or _t228 is Dictionary or (_t228 and _t228 == _t228)) else _t228), "Turkish"])
		J.fcall(test_6, ["Souls: a boss already serving you will not rise again; another boss will; the Reserve and raids count; a release frees the soul", _f223])
	J.fcall(_f204, [])
	var _f229 = func():
		var _d230 = J.g(J.builtin("window"), "LOTD_T")
		var test_7 = (_d230.get("test") if _d230 is Dictionary else J.g(_d230, "test"))
		var ok_7 = (_d230.get("ok") if _d230 is Dictionary else J.g(_d230, "ok"))
		var eq_7 = (_d230.get("eq") if _d230 is Dictionary else J.g(_d230, "eq"))
		var _near_4 = (_d230.get("near") if _d230 is Dictionary else J.g(_d230, "near"))
		var fresh_7 = (_d230.get("fresh") if _d230 is Dictionary else J.g(_d230, "fresh"))
		var _setLvl_4 = (_d230.get("setLvl") if _d230 is Dictionary else J.g(_d230, "setLvl"))
		var foe_7 = (_d230.get("foe") if _d230 is Dictionary else J.g(_d230, "foe"))
		var arena_7 = (_d230.get("arena") if _d230 is Dictionary else J.g(_d230, "arena"))
		var mkMinion_7 = (_d230.get("mkMinion") if _d230 is Dictionary else J.g(_d230, "mkMinion"))
		var _corpse_5 = (_d230.get("corpse") if _d230 is Dictionary else J.g(_d230, "corpse"))
		var _raiseScene_5 = (_d230.get("raiseScene") if _d230 is Dictionary else J.g(_d230, "raiseScene"))
		var renderAll_7 = (_d230.get("renderAll") if _d230 is Dictionary else J.g(_d230, "renderAll"))
		var cdx_6 = (_d230.get("cdx") if _d230 is Dictionary else J.g(_d230, "cdx"))
		var invariants_4 = (_d230.get("invariants") if _d230 is Dictionary else J.g(_d230, "invariants"))
		var _f231 = func(s_9 = null, c_6 = null, i_17 = null):
			J.call_static("Object", "assign", [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), {"strength": s_9, "constitution": c_6, "intelligence": i_17, "will": 4.0}])
		var st_1 = _f231
		var _f232 = func():
			J.fcall(fresh_7, [30.0])
			J.fcall(st_1, [0.0, 0.0, 0.0])
			var a_18 = J.fcall(mkMinion_7, [{"lvl": 30.0, "rankI": 5.0}])
			var b_12 = J.fcall(mkMinion_7, [{"lvl": 10.0}])
			var w_4 = J.fcall(mkMinion_7, [{"lvl": 40.0, "rankI": 5.0}])
			if w_4 is Dictionary: w_4["wall"] = true
			else: J.sk(w_4, "wall", true)
			var c_7 = L_GamePlayer.cmdPow()
			J.fcall(eq_7, [(c_7.get("a") if c_7 is Dictionary else J.g(c_7, "a")), J.m_round(J.div(J.n(J.add((a_18.get("atk") if a_18 is Dictionary else J.g(a_18, "atk")), (b_12.get("atk") if b_12 is Dictionary else J.g(b_12, "atk")))), J.n(L_GamePlayer.CMD_TOP) * L_GamePlayer.hostK())), "empty places count as nothing; the siege wall is not the army"])
			J.fcall(eq_7, [(c_7.get("h") if c_7 is Dictionary else J.g(c_7, "h")), J.m_round(J.div(J.n(J.add((a_18.get("maxHp") if a_18 is Dictionary else J.g(a_18, "maxHp")), (b_12.get("maxHp") if b_12 is Dictionary else J.g(b_12, "maxHp")))), J.n(L_GamePlayer.CMD_TOP) * L_GamePlayer.hostK()))])
			var base_1 = {"atk": L_GamePlayer.pAtk(), "siph": L_GamePlayer.pSiph(), "hp": L_GamePlayer.pMax()}
			L_GamePlayer.cmdSync()
			J.fcall(eq_7, [L_GamePlayer.pAtk(), (base_1.get("atk") if base_1 is Dictionary else J.g(base_1, "atk")), "no Strength, no share"])
			J.fcall(eq_7, [L_GamePlayer.pMax(), (base_1.get("hp") if base_1 is Dictionary else J.g(base_1, "hp"))])
			J.fcall(st_1, [20.0, 30.0, 40.0])
			L_GamePlayer.syncArmy()
			L_GamePlayer.cmdSync()
			var p0 = {"atk": J.m_round(J.add(J.add((3.0 + (20.0 * 2.2)), J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")), J.fcall(L_GameData.G, ["atk"]))), "siph": J.m_round(J.add(J.add((6.0 + (40.0 * 2.8)), J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")), J.fcall(L_GameData.G, ["siph"])))}
			J.fcall(eq_7, [L_GamePlayer.cmdAtk(), J.m_round(J.div(((J.n(J.g(L_GamePlayer.cmd(), "a")) * 20.0) * J.n(L_GamePlayer.CMD_STR)), 100.0))])
			J.fcall(eq_7, [L_GamePlayer.pAtk(), J.add((p0.get("atk") if p0 is Dictionary else J.g(p0, "atk")), L_GamePlayer.cmdAtk()), "Strike"])
			J.fcall(eq_7, [L_GamePlayer.pSiph(), J.add((p0.get("siph") if p0 is Dictionary else J.g(p0, "siph")), L_GamePlayer.cmdSiph()), "Siphon, and the skills built on it"])
			J.fcall(eq_7, [L_GamePlayer.cmdHp(), J.m_round(J.div(((J.n(J.g(L_GamePlayer.cmd(), "h")) * 30.0) * J.n(L_GamePlayer.CMD_CON)), 100.0))])
			J.fcall(ok_7, [J.gt(L_GamePlayer.cmdHp(), 0.0)])
			var i_18 = 0.0
			var _first233 = true
			while true:
				if not _first233:
					i_18 = J.n(i_18) + 1.0
					pass
				_first233 = false
				if not (J.lt(i_18, 4.0)):
					break
				J.fcall(mkMinion_7, [{"lvl": 30.0, "rankI": 5.0}])
				pass
			L_GamePlayer.cmdSync()
			var _f234 = func(m_20 = null):
				return (not J.t((m_20.get("wall") if m_20 is Dictionary else J.g(m_20, "wall"))))
			var _f235 = func(m_21 = null):
				return (m_21.get("atk") if m_21 is Dictionary else J.g(m_21, "atk"))
			var _f236 = func(x_12 = null, y_2 = null):
				return (J.n(y_2) - J.n(x_12))
			var top = J.mc_slice(J.mc_sort(J.mc_map(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f234), _f235), _f236), 0.0, 3.0)
			var _f237 = func(x_13 = null, y_3 = null):
				return J.add(x_13, y_3)
			J.fcall(eq_7, [J.g(L_GamePlayer.cmd(), "a"), J.m_round(J.div(J.n(J.mc_reduce(top, _f237, 0.0)), 3.0 * L_GamePlayer.hostK())), "only the three strongest count"])
			var _f238 = func(m_22 = null):
				return (not J.t((m_22.get("wall") if m_22 is Dictionary else J.g(m_22, "wall"))))
			J.fcall(ok_7, [(J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f238)) > 3.0)])
			J.fcall(invariants_4, ["command"])
		J.fcall(test_7, ["Command: the army's power is its three strongest minions averaged over three places; Strength, Intelligence and Constitution take their shares", _f232])
		var _f239 = func():
			var _f240 = func():
				J.fcall(fresh_7, [30.0])
				J.fcall(st_1, [10.0, 60.0, 10.0])
				J.fcall(mkMinion_7, [{"lvl": 30.0, "rankI": 5.0}])
				J.fcall(mkMinion_7, [{"lvl": 30.0, "rankI": 5.0}])
				J.fcall(mkMinion_7, [{"lvl": 30.0, "rankI": 5.0}])
				L_GamePlayer.cmdSync()
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				J.fcall(arena_7, [[J.fcall(foe_7, [{"hp": 999.0}])]])
				var hp_4 = L_GamePlayer.pMax()
				var atk_2 = L_GamePlayer.pAtk()
				J.fcall(ok_7, [J.gt(hp_4, ((J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) * 4.0) + (60.0 * J.n(L_GamePlayer.CON_HP)))), "Constitution draws on the army"])
				var _f241 = func(m_23 = null):
					if m_23 is Dictionary: m_23["hp"] = 0.0
					else: J.sk(m_23, "hp", 0.0)
				J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f241)
				J.set_len((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)
				J.fcall(eq_7, [L_GamePlayer.pMax(), hp_4, "a minion lost mid-fight changes nothing until the next room"])
				J.fcall(eq_7, [L_GamePlayer.pAtk(), atk_2])
				L_GameGateRules.roomStart(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"))
				J.fcall(ok_7, [J.lt(L_GamePlayer.pMax(), hp_4), "the next room measures again"])
				J.fcall(ok_7, [J.le(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), L_GamePlayer.pMax()), "and caps your HP"])
				var lo = L_GamePlayer.pMax()
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", 10.0)
				J.fcall(mkMinion_7, [{"lvl": 40.0, "rankI": 5.0}])
				L_GameGateRules.roomStart(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"))
				J.fcall(ok_7, [J.gt(L_GamePlayer.pMax(), lo)])
				J.fcall(eq_7, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), 10.0, "a stronger army is no heal"])
				J.fcall(invariants_4, ["rooms"])
				L_GameRuns.returnTown()
				J.fcall(eq_7, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"), L_GamePlayer.pMax(), "home: full HP at the new measure"])
			var _f242 = func():
				J.fcall(fresh_7, [30.0])
				J.fcall(st_1, [10.0, 10.0, 10.0])
				J.fcall(mkMinion_7, [{"lvl": 30.0, "rankI": 5.0}])
				L_GamePlayer.cmdSync()
				var want_2 = J.call_static("JSON", "stringify", [L_GamePlayer.cmd()])
				J.fcall(eq_7, [J.call_static("JSON", "stringify", [J.g(J.g(L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])), "player"), "cmd")]), want_2, "kept"])
				var g_1 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				J.del((g_1.get("player") if g_1 is Dictionary else J.g(g_1, "player")), "cmd")
				J.fcall(eq_7, [J.call_static("JSON", "stringify", [J.g(J.g(L_GamePlayer.normalizeSave(g_1), "player"), "cmd")]), want_2, "an old save measures its army"])
				var j_1 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				J.sk((j_1.get("player") if j_1 is Dictionary else J.g(j_1, "player")), "cmd", {"a": "x", "h": (-5.0)})
				J.fcall(eq_7, [J.call_static("JSON", "stringify", [J.g(J.g(L_GamePlayer.normalizeSave(j_1), "player"), "cmd")]), want_2, "junk measured again"])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "cmd", {"a": NAN})
				J.fcall(eq_7, [L_GamePlayer.cmdAtk(), 0.0, "a broken measure reads as none"])
				J.fcall(ok_7, [J.is_finite_(L_GamePlayer.pMax())])
			return J.fcall(J.get_global("steps"), [["measured as each room begins and on the way home, never mid-fight; a stronger army never heals you, a weaker one caps your HP", _f240], ["saves keep a sound measure and measure an old or damaged one again", _f242]])
		J.fcall(test_7, ["Command: measured as each room begins and on the way home, never mid-fight; a stronger army never heals you, a weaker one caps your HP (and 1 more)", _f239])
		var _f243 = func():
			J.fcall(fresh_7, [30.0])
			J.fcall(st_1, [10.0, 10.0, 10.0])
			J.fcall(mkMinion_7, [{"lvl": 30.0, "rankI": 5.0}])
			L_GamePlayer.cmdSync()
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var h_14 = J.fcall(renderAll_7, ["status"])
			J.fcall(ok_7, [J.mc_includes(h_14, (((((("Command: +" + J.s(L_GamePlayer.cmdAtk())) + " Strike, +") + J.s(L_GamePlayer.cmdSiph())) + " Siphon, +") + J.s(L_GamePlayer.cmdHp())) + " max HP")), "the line"])
			var c_8 = J.fcall(cdx_6, ["basics"])
			var _t244 = J.mc_includes(c_8, "strongest minions")
			var _t245 = (J.mc_includes(c_8, (J.s(L_GamePlayer.CMD_STR) + "% of that attack per Strength point")) if (_t244 is Array or _t244 is Dictionary or (_t244 and _t244 == _t244)) else _t244)
			J.fcall(ok_7, [(J.mc_includes(c_8, (("Now: +" + J.s(L_GamePlayer.cmdAtk())) + " Strike")) if (_t245 is Array or _t245 is Dictionary or (_t245 and _t245 == _t245)) else _t245), "Codex"])
			J.fcall(eq_7, [L_UiView.trText("Command: +5 Strike, +3 Siphon, +40 max HP"), "Komuta: +5 Vuruş, +3 Emme, +40 azami can"])
			J.fcall(fresh_7, [1.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_7, [(not J.mc_test(_RE37, J.fcall(renderAll_7, ["none"]))), "no army, no line"])
		J.fcall(test_7, ["Command: the status panel line, the Codex row and Turkish", _f243])
		var _f246 = func():
			J.fcall(fresh_7, [60.0])
			var s_10 = L_GamePlayer.mobStats(5.0, 60.0, 1.0, 1.0, true, false)
			var t_22 = L_GameData.twMinion(90.0, 60.0, 1.0, 1.0, true, false)
			J.fcall(eq_7, [(t_22.get("hp") if t_22 is Dictionary else J.g(t_22, "hp")), J.m_round((J.n((s_10.get("hp") if s_10 is Dictionary else J.g(s_10, "hp"))) * (1.0 + (J.n(L_GameData.TW_MINION) * 90.0))))])
			J.fcall(eq_7, [(t_22.get("atk") if t_22 is Dictionary else J.g(t_22, "atk")), J.m_max_v([1.0, J.m_round((J.n((s_10.get("atk") if s_10 is Dictionary else J.g(s_10, "atk"))) * (1.0 + (J.n(L_GameData.TW_MINION) * 90.0))))])])
			J.fcall(ok_7, [J.gt(J.g(L_GameData.towerStats(90.0, 60.0, 1.0, 1.0, true, false), "hp"), (J.n((t_22.get("hp") if t_22 is Dictionary else J.g(t_22, "hp"))) * 50.0)), "the foe curve itself is untouched"])
			var m_24 = J.fcall(mkMinion_7, [{"name": "Archdevil Vael", "kind": "Archdevil Vael", "tw": 80.0, "boss": true, "lvl": 60.0, "role": "reaper", "rankI": 5.0}])
			var g_2 = J.fcall(mkMinion_7, [{"name": "The Pale Sovereign", "kind": "The Pale Sovereign", "boss": true, "lvl": 60.0, "role": "reaper", "rankI": 5.0}])
			J.fcall(ok_7, [(J.lt((m_24.get("maxHp") if m_24 is Dictionary else J.g(m_24, "maxHp")), (J.n((g_2.get("maxHp") if g_2 is Dictionary else J.g(g_2, "maxHp"))) * 2.0)) if J.t(J.gt((m_24.get("maxHp") if m_24 is Dictionary else J.g(m_24, "maxHp")), (g_2.get("maxHp") if g_2 is Dictionary else J.g(g_2, "maxHp")))) else J.gt((m_24.get("maxHp") if m_24 is Dictionary else J.g(m_24, "maxHp")), (g_2.get("maxHp") if g_2 is Dictionary else J.g(g_2, "maxHp")))), "a floor-80 warden: stronger than a Throne boss, not hundreds of times"])
			J.fcall(eq_7, [J.call_static("JSON", "stringify", [L_GameData.minionBase(m_24)]), J.call_static("JSON", "stringify", [L_GameData.twMinion(80.0, 60.0, 1.0, 1.0, true, false)])])
			J.fcall(ok_7, [J.mc_includes(J.fcall(cdx_6, ["tower"]), "% stronger for each floor it fell on"), "Codex"])
		J.fcall(test_7, ["Tower minions: like a Throne of Ash minion of their level plus 1% per floor; no more runaway from the floor curve", _f246])
	J.fcall(_f229, [])
	var _f247 = func():
		var _d248 = J.g(J.builtin("window"), "LOTD_T")
		var test_8 = (_d248.get("test") if _d248 is Dictionary else J.g(_d248, "test"))
		var ok_8 = (_d248.get("ok") if _d248 is Dictionary else J.g(_d248, "ok"))
		var eq_8 = (_d248.get("eq") if _d248 is Dictionary else J.g(_d248, "eq"))
		var near_5 = (_d248.get("near") if _d248 is Dictionary else J.g(_d248, "near"))
		var fix_6 = (_d248.get("fix") if _d248 is Dictionary else J.g(_d248, "fix"))
		var _H_4 = (_d248.get("H") if _d248 is Dictionary else J.g(_d248, "H"))
		var fresh_8 = (_d248.get("fresh") if _d248 is Dictionary else J.g(_d248, "fresh"))
		var _setLvl_5 = (_d248.get("setLvl") if _d248 is Dictionary else J.g(_d248, "setLvl"))
		var foe_8 = (_d248.get("foe") if _d248 is Dictionary else J.g(_d248, "foe"))
		var arena_8 = (_d248.get("arena") if _d248 is Dictionary else J.g(_d248, "arena"))
		var mkMinion_8 = (_d248.get("mkMinion") if _d248 is Dictionary else J.g(_d248, "mkMinion"))
		var renderAll_8 = (_d248.get("renderAll") if _d248 is Dictionary else J.g(_d248, "renderAll"))
		var _cdx_7 = (_d248.get("cdx") if _d248 is Dictionary else J.g(_d248, "cdx"))
		var _f249 = func():
			var _f250 = func(id = null):
				var _t251 = ((not J.t(J.g(J.gi(L_GameData.ITEM, id), "uq"))) if J.t(J.eq(J.g(J.gi(L_GameData.ITEM, id), "slot"), "armor")) else J.eq(J.g(J.gi(L_GameData.ITEM, id), "slot"), "armor"))
				return (J.ge(J.g(J.gi(L_GameData.ITEM, id), "tier"), 3.0) if (_t251 is Array or _t251 is Dictionary or (_t251 and _t251 == _t251)) else _t251)
			return J.mc_find(J.call_static("Object", "keys", [L_GameData.ITEM]), _f250)
		var armorId = _f249
		var _f252 = func():
			var _f253 = func(id_1 = null):
				var _t254 = ((not J.t(J.g(J.gi(L_GameData.ITEM, id_1), "uq"))) if J.t(J.eq(J.g(J.gi(L_GameData.ITEM, id_1), "slot"), "weapon")) else J.eq(J.g(J.gi(L_GameData.ITEM, id_1), "slot"), "weapon"))
				return (J.ge(J.g(J.gi(L_GameData.ITEM, id_1), "tier"), 3.0) if (_t254 is Array or _t254 is Dictionary or (_t254 and _t254 == _t254)) else _t254)
			return J.mc_find(J.call_static("Object", "keys", [L_GameData.ITEM]), _f253)
		var weaponId = _f252
		var _f255 = func():
			J.fcall(fresh_8, [])
			J.fcall(eq_8, [J.mc_join(L_GameData.DT_IDS), "phys,shad,frost,fire,rot"])
			J.fcall(eq_8, [(float(L_GameData.GATE_RES.size()) if L_GameData.GATE_RES is Array else J.length_(L_GameData.GATE_RES)), (float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS))])
			J.fcall(eq_8, [(float(L_GameData.GATE_HITS.size()) if L_GameData.GATE_HITS is Array else J.length_(L_GameData.GATE_HITS)), (float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS))])
			var _f256 = func(p = null, i_19 = null):
				var _f257 = func(t_23 = null):
					return J.lt(J.gi(p, t_23), 0.0)
				J.fcall(ok_8, [J.mc_some(L_GameData.DT_IDS, _f257), (("gate " + J.s(i_19)) + " has a weakness")])
				var _f258 = func(t_24 = null):
					return J.gt(J.gi(p, t_24), 0.0)
				J.fcall(ok_8, [J.mc_some(L_GameData.DT_IDS, _f258), (("gate " + J.s(i_19)) + " has a resistance")])
				var _f259 = func(t_25 = null):
					return J.gi(L_GameData.DTYPE, t_25)
				J.fcall(ok_8, [J.mc_every(J.call_static("Object", "keys", [p]), _f259), "known types"])
				J.fcall(ok_8, [J.gi(L_GameData.DTYPE, J.gi(L_GameData.GATE_HITS, i_19))])
			J.mc_forEach(L_GameData.GATE_RES, _f256)
			J.fcall(eq_8, [L_GameData.placeRes({"di": 2.0}), (L_GameData.GATE_RES[2] if L_GameData.GATE_RES is Array and L_GameData.GATE_RES.size() > 2 else J.gi(L_GameData.GATE_RES, 2.0))])
			J.fcall(eq_8, [L_GameData.placeRes({"tw": 7.0, "di": 5.0}), L_GameData.TOWER_RES])
			J.fcall(eq_8, [L_GameData.placeRes({"siege": 1.0, "di": 3.0}), L_GameData.SIEGE_RES])
			J.fcall(eq_8, [J.call_static("JSON", "stringify", [L_GameData.placeRes(null)]), "{}", "outside a run"])
			var n_7 = 1.0
			var _first260 = true
			while true:
				if not _first260:
					n_7 = J.n(n_7) + 1.0
					pass
				_first260 = false
				if not (J.le(n_7, 60.0)):
					break
				var r_8 = L_GameData.riftRes(n_7)
				var _f261 = func(t_26 = null):
					return J.lt(J.gi(r_8, t_26), 0.0)
				var w_5 = J.mc_filter(L_GameData.DT_IDS, _f261)
				var _f262 = func(t_27 = null):
					return J.gt(J.gi(r_8, t_27), 0.0)
				var s_11 = J.mc_filter(L_GameData.DT_IDS, _f262)
				J.fcall(eq_8, [(float(w_5.size()) if w_5 is Array else J.length_(w_5)), 1.0, ("one weakness at depth " + J.s(n_7))])
				J.fcall(eq_8, [(float(s_11.size()) if s_11 is Array else J.length_(s_11)), 1.0, ("one resistance at depth " + J.s(n_7))])
				J.fcall(ok_8, [(not J.eq((w_5[0] if w_5 is Array and w_5.size() > 0 else J.gi(w_5, 0.0)), (s_11[0] if s_11 is Array and s_11.size() > 0 else J.gi(s_11, 0.0))))])
				J.fcall(eq_8, [J.call_static("JSON", "stringify", [L_GameData.riftRes(n_7)]), J.call_static("JSON", "stringify", [r_8]), "the same every time"])
				J.fcall(eq_8, [J.call_static("JSON", "stringify", [L_GameData.placeRes({"rift": n_7, "di": 5.0})]), J.call_static("JSON", "stringify", [r_8])])
				pass
			var _f263 = func(n_8 = null):
				return J.call_static("JSON", "stringify", [L_GameData.riftRes(n_8)])
			J.fcall(ok_8, [J.ge(J.g(J.new_obj("Set", [J.mc_map([1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0, 10.0], _f263)]), "size"), 4.0), "depths differ"])
		J.fcall(test_8, ["Damage types: five types; every gate, the Tower, the Rift and sieges have a profile; the Rift rolls one weakness and one resistance per depth", _f255])
		var _f264 = func():
			J.fcall(fresh_8, [10.0])
			var a_19 = J.fcall(foe_8, [{"hp": 1000000.0}])
			var b_13 = J.fcall(foe_8, [{"hp": 1000000.0}])
			var c_9 = J.fcall(foe_8, [{"hp": 1000000.0, "shield": 100.0}])
			J.fcall(arena_8, [[a_19, b_13, c_9], 2.0])
			L_GameRuns.hurtFoe(a_19, 1000.0, "frost")
			J.fcall(eq_8, [(1000000.0 - J.n((a_19.get("hp") if a_19 is Dictionary else J.g(a_19, "hp")))), 1250.0, "weak: +25%"])
			L_GameRuns.hurtFoe(b_13, 1000.0, "fire")
			J.fcall(eq_8, [(1000000.0 - J.n((b_13.get("hp") if b_13 is Dictionary else J.g(b_13, "hp")))), 500.0, "strong resistance: -50%"])
			var h_15 = (a_19.get("hp") if a_19 is Dictionary else J.g(a_19, "hp"))
			L_GameRuns.hurtFoe(a_19, 1000.0)
			J.fcall(eq_8, [(J.n(h_15) - J.n((a_19.get("hp") if a_19 is Dictionary else J.g(a_19, "hp")))), 1000.0, "no type is physical, and the Barrow has no physical profile"])
			J.fcall(eq_8, [(a_19.get("lt") if a_19 is Dictionary else J.g(a_19, "lt")), "phys"])
			L_GameRuns.hurtFoe(a_19, 1000.0, "bogus")
			J.fcall(eq_8, [(a_19.get("lt") if a_19 is Dictionary else J.g(a_19, "lt")), "phys", "an unknown type is physical"])
			L_GameRuns.hurtFoe(c_9, 200.0, "fire")
			J.fcall(eq_8, [(c_9.get("shield") if c_9 is Dictionary else J.g(c_9, "shield")), 0.0, "the shield soaks what is left after the resistance"])
			J.fcall(eq_8, [(1000000.0 - J.n((c_9.get("hp") if c_9 is Dictionary else J.g(c_9, "hp")))), 0.0])
			L_GameRuns.hurtFoe(c_9, 1000.0, "frost")
			J.fcall(eq_8, [(1000000.0 - J.n((c_9.get("hp") if c_9 is Dictionary else J.g(c_9, "hp")))), 1250.0])
			if a_19 is Dictionary: a_19["res"] = {"frost": 0.25}
			else: J.sk(a_19, "res", {"frost": 0.25})
			var h2 = (a_19.get("hp") if a_19 is Dictionary else J.g(a_19, "hp"))
			L_GameRuns.hurtFoe(a_19, 1000.0, "frost")
			J.fcall(eq_8, [(J.n(h2) - J.n((a_19.get("hp") if a_19 is Dictionary else J.g(a_19, "hp")))), 1000.0, "a foe's own resistance adds to the place's"])
			if a_19 is Dictionary: a_19["res"] = {"fire": 0.9}
			else: J.sk(a_19, "res", {"fire": 0.9})
			var h3 = (a_19.get("hp") if a_19 is Dictionary else J.g(a_19, "hp"))
			L_GameRuns.hurtFoe(a_19, 1000.0, "fire")
			J.fcall(eq_8, [(J.n(h3) - J.n((a_19.get("hp") if a_19 is Dictionary else J.g(a_19, "hp")))), J.m_round((1000.0 * (1.0 - J.n(L_GameData.FOE_RES_MAX)))), ("capped at " + J.s(L_GameData.FOE_RES_MAX))])
		J.fcall(test_8, ["Damage types: a resistance or weakness scales a hit once, after armor and before a shield; untyped hits are physical", _f264])
		var _f265 = func():
			var lt = [null]
			var _f266 = func(setup = null, key = null):
				J.fcall(fresh_8, [30.0])
				var t_28 = J.fcall(foe_8, [{"hp": 100000000.0, "maxHp": 100000000.0}])
				J.fcall(arena_8, [[t_28], 4.0])
				J.fcall(fix_6, [0.5])
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 500.0)
				if (setup is Array or setup is Dictionary or (setup and setup == setup)):
					J.fcall(setup, [t_28])
					pass
				L_GameRuns.act(key)
				return (t_28.get("lt") if t_28 is Dictionary else J.g(t_28, "lt"))
			lt[0] = _f266
			J.fcall(eq_8, [J.fcall(lt[0], [null, "strike"]), "phys"])
			J.fcall(eq_8, [J.fcall(lt[0], [null, "siphon"]), "shad"])
			var _f267 = func():
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "spear", 1.0)
			J.fcall(eq_8, [J.fcall(lt[0], [_f267, "sk:spear"]), "phys"])
			var _f268 = func():
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "chill", 1.0)
			J.fcall(eq_8, [J.fcall(lt[0], [_f268, "sk:chill"]), "frost"])
			var _f269 = func():
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "reap", 1.0)
			J.fcall(eq_8, [J.fcall(lt[0], [_f269, "sk:reap"]), "shad"])
			var _f270 = func():
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "blast", 1.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [{"id": "cx", "name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 1.0, "tried": false}])
			J.fcall(eq_8, [J.fcall(lt[0], [_f270, "sk:blast"]), "rot"])
			J.fcall(fresh_8, [30.0])
			var t_29 = J.fcall(foe_8, [{"hp": 100000000.0, "maxHp": 100000000.0}])
			J.fcall(arena_8, [[t_29], 4.0])
			J.fcall(fix_6, [0.5])
			for _it271 in J.iter([["poison", "rot"], ["blight", "rot"], ["burn", "fire"], ["bleed", "phys"]]):
				var k_3 = (_it271[0] if _it271 is Array and _it271.size() > 0 else J.gi(_it271, 0.0))
				var ty = (_it271[1] if _it271 is Array and _it271.size() > 1 else J.gi(_it271, 1.0))
				if t_29 is Dictionary: t_29["dots"] = {}
				else: J.sk(t_29, "dots", {})
				J.si((t_29.get("dots") if t_29 is Dictionary else J.g(t_29, "dots")), k_3, {"d": 10.0, "t": 1.0})
				L_GameGateRules.tickDots()
				J.fcall(eq_8, [(t_29.get("lt") if t_29 is Dictionary else J.g(t_29, "lt")), ty, ((J.s(k_3) + " ticks are ") + J.s(ty))])
				pass
			var m_25 = J.fcall(mkMinion_8, [{"lvl": 20.0}])
			var _f272 = func(tr_ = null):
				if m_25 is Dictionary: m_25["traits"] = tr_
				else: J.sk(m_25, "traits", tr_)
				return L_GameData.minionType(m_25)
			var typeOf = _f272
			J.fcall(eq_8, [J.fcall(typeOf, [[]]), "phys"])
			J.fcall(eq_8, [J.fcall(typeOf, [["rimeborn"]]), "frost"])
			J.fcall(eq_8, [J.fcall(typeOf, [["glaciermaul"]]), "frost"])
			J.fcall(eq_8, [J.fcall(typeOf, [["cinderborn"]]), "fire"])
			J.fcall(eq_8, [J.fcall(typeOf, [["pyreheart"]]), "fire"])
			J.fcall(eq_8, [J.fcall(typeOf, [["venom"]]), "rot"])
			J.fcall(eq_8, [J.fcall(typeOf, [["necrotic"]]), "rot"])
			J.fcall(eq_8, [J.fcall(typeOf, [["plaguebearer"]]), "rot"])
			J.fcall(eq_8, [J.fcall(typeOf, [["witchrot"]]), "rot"])
			J.fcall(eq_8, [J.fcall(typeOf, [["bloodfiend"]]), "shad"])
			if m_25 is Dictionary: m_25["traits"] = ["shatterwrought"]
			else: J.sk(m_25, "traits", ["shatterwrought"])
			J.del(m_25, "swt")
			var seen_1 = []
			var i_20 = 0.0
			var _first273 = true
			while true:
				if not _first273:
					i_20 = J.n(i_20) + 1.0
					pass
				_first273 = false
				if not (J.lt(i_20, 4.0)):
					break
				J.mc_push(seen_1, L_GameData.minionType(m_25))
				L_GameRuns.minionOnHit(m_25, t_29)
				pass
			J.fcall(eq_8, [J.mc_join(seen_1), "frost,fire,frost,fire", "Shatterwrought alternates with its chill and burn"])
			if m_25 is Dictionary: m_25["traits"] = ["rimeborn"]
			else: J.sk(m_25, "traits", ["rimeborn"])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = [m_25]
			else: J.sk(L_GameData.S, "army", [m_25])
			if t_29 is Dictionary: t_29["dots"] = {}
			else: J.sk(t_29, "dots", {})
			J.del(t_29, "dots")
			L_GameRuns.act("strike")
			J.fcall(eq_8, [(t_29.get("lt") if t_29 is Dictionary else J.g(t_29, "lt")), "frost", "a minion's hit carries its type"])
		J.fcall(test_8, ["Damage types: every source of your damage carries its type", _f265])
		var _f274 = func():
			J.fcall(fresh_8, [30.0])
			var types = ["fres", "frres", "rres", "sres"]
			var dmg = ["fdmg", "frdmg", "rdmg", "sdmg"]
			var _f275 = func(k_4 = null):
				var _t276 = (J.gi(L_GameData.STATL, k_4) if J.t(J.gi(L_GameData.ROLL_KEYS, k_4)) else J.gi(L_GameData.ROLL_KEYS, k_4))
				return (J.eq(J.gi(J.gi(L_GameData.STATL, k_4), 1.0), "%") if (_t276 is Array or _t276 is Dictionary or (_t276 and _t276 == _t276)) else _t276)
			J.fcall(ok_8, [J.mc_every(J.mc_concat(types, dmg), _f275), "roll keys with labels"])
			var i_21 = 0.0
			var _first277 = true
			while true:
				if not _first277:
					i_21 = J.n(i_21) + 1.0
					pass
				_first277 = false
				if not (J.lt(i_21, 300.0)):
					break
				var _t278 = L_GameData.rollItem(J.fcall(armorId, []))
				var a_20 = (_t278 if (_t278 is Array or _t278 is Dictionary or (_t278 and _t278 == _t278)) else [])
				var _t279 = L_GameData.rollItem(J.fcall(weaponId, []))
				var w_6 = (_t279 if (_t279 is Array or _t279 is Dictionary or (_t279 and _t279 == _t279)) else [])
				var _f280 = func(r_9 = null):
					return J.mc_includes(dmg, (r_9[0] if r_9 is Array and r_9.size() > 0 else J.gi(r_9, 0.0)))
				J.fcall(ok_8, [(not J.mc_some(a_20, _f280)), "no damage line on armor"])
				var _f281 = func(r_10 = null):
					return J.mc_includes(types, (r_10[0] if r_10 is Array and r_10.size() > 0 else J.gi(r_10, 0.0)))
				J.fcall(ok_8, [(not J.mc_some(w_6, _f281)), "no resistance line on a weapon"])
				pass
			var _f282 = func(k_5 = null):
				return J.mc_includes(dmg, k_5)
			J.fcall(eq_8, [J.length_(J.mc_filter(L_GameData.rollKeys("armor"), _f282)), 0.0])
			var _f283 = func(k_6 = null):
				return J.mc_includes(types, k_6)
			J.fcall(eq_8, [J.length_(J.mc_filter(L_GameData.rollKeys("relic"), _f283)), 0.0])
			var _t284 = J.mc_includes(L_GameData.rollKeys("relic"), "sdmg")
			J.fcall(ok_8, [(J.mc_includes(L_GameData.rollKeys("armor"), "fres") if (_t284 is Array or _t284 is Dictionary or (_t284 and _t284 == _t284)) else _t284)])
			J.fcall(ok_8, [(J.m_round((J.n((L_GameData.ROLL_KEYS.get("fres") if L_GameData.ROLL_KEYS is Dictionary else J.g(L_GameData.ROLL_KEYS, "fres"))) * J.n((L_GameData.TM[5] if L_GameData.TM is Array and L_GameData.TM.size() > 5 else J.gi(L_GameData.TM, 5.0))))) <= 21.0), "a best roll stays near 20%"])
			var _o285 = L_GameData.S
			var _t286 = J.n((_o285.get("uid") if _o285 is Dictionary else J.g(_o285, "uid")))
			if _o285 is Dictionary: _o285["uid"] = _t286 + 1.0
			else: J.sk(_o285, "uid", _t286 + 1.0)
			var it_1 = {"u": (_t286 + 1.0), "id": J.fcall(armorId, [])}
			J.mc_push((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), it_1)
			var i_22 = 0.0
			var _first287 = true
			while true:
				if not _first287:
					i_22 = J.n(i_22) + 1.0
					pass
				_first287 = false
				if not (J.lt(i_22, 60.0)):
					break
				var l_16 = L_GamePhasesTown.rollLine(it_1, [])
				J.fcall(ok_8, [(not J.mc_includes(dmg, (l_16[0] if l_16 is Array and l_16.size() > 0 else J.gi(l_16, 0.0)))), "enchanting armor never adds a damage line"])
				pass
		J.fcall(test_8, ["Damage types: gear lines resist one type (armor only) or add damage of one type (weapon and relic only)", _f274])
		var _f288 = func():
			J.fcall(fresh_8, [30.0])
			J.fcall(arena_8, [[J.fcall(foe_8, [{"hp": 1000000.0}])], 2.0])
			var P__24 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var _o289 = L_GameData.S
			var _t290 = J.n((_o289.get("uid") if _o289 is Dictionary else J.g(_o289, "uid")))
			if _o289 is Dictionary: _o289["uid"] = _t290 + 1.0
			else: J.sk(_o289, "uid", _t290 + 1.0)
			J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor", {"u": (_t290 + 1.0), "id": J.fcall(armorId, []), "ro": [["fres", 20.0]]})
			J.fcall(eq_8, [L_GameData.allyRes(P__24, "fire"), 0.2])
			J.fcall(eq_8, [L_GameData.allyRes(P__24, "phys"), 0.0])
			J.fcall(eq_8, [L_GameData.allyRes(P__24, "frost"), 0.0])
			if P__24 is Dictionary: P__24["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__24, "hp", L_GamePlayer.pMax())
			if P__24 is Dictionary: P__24["shield"] = 0.0
			else: J.sk(P__24, "shield", 0.0)
			J.sk((P__24.get("stats") if P__24 is Dictionary else J.g(P__24, "stats")), "constitution", 400.0)
			if P__24 is Dictionary: P__24["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__24, "hp", L_GamePlayer.pMax())
			var h_16 = (P__24.get("hp") if P__24 is Dictionary else J.g(P__24, "hp"))
			L_GameRuns.hurtAlly(P__24, 1000.0, "fire")
			J.fcall(eq_8, [(J.n(h_16) - J.n((P__24.get("hp") if P__24 is Dictionary else J.g(P__24, "hp")))), J.m_round((J.n(L_GameRuns.allyDr(P__24, 1000.0)) * 0.8)), "a fire hit is 20% softer"])
			if P__24 is Dictionary: P__24["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__24, "hp", L_GamePlayer.pMax())
			var h2_1 = (P__24.get("hp") if P__24 is Dictionary else J.g(P__24, "hp"))
			L_GameRuns.hurtAlly(P__24, 1000.0, "phys")
			J.fcall(eq_8, [(J.n(h2_1) - J.n((P__24.get("hp") if P__24 is Dictionary else J.g(P__24, "hp")))), L_GameRuns.allyDr(P__24, 1000.0), "physical is not resisted"])
			if P__24 is Dictionary: P__24["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__24, "hp", L_GamePlayer.pMax())
			if P__24 is Dictionary: P__24["dots"] = {"burn": {"d": 100.0, "t": 1.0}}
			else: J.sk(P__24, "dots", {"burn": {"d": 100.0, "t": 1.0}})
			var h3_1 = (P__24.get("hp") if P__24 is Dictionary else J.g(P__24, "hp"))
			L_GameGateRules.tickDots()
			J.fcall(eq_8, [(J.n(h3_1) - J.n((P__24.get("hp") if P__24 is Dictionary else J.g(P__24, "hp")))), 80.0, "a burn tick is softened too"])
			J.sk(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor"), "ro", [["fres", 90.0]])
			J.fcall(eq_8, [L_GameData.allyRes(P__24, "fire"), L_GameData.RES_CAP, "capped"])
			var m_26 = J.fcall(mkMinion_8, [{"lvl": 10.0, "traits": ["cinderborn"]}])
			J.fcall(eq_8, [L_GameData.allyRes(m_26, "fire"), J.gi((L_GameData.TRAIT_RES.get("cinderborn") if L_GameData.TRAIT_RES is Dictionary else J.g(L_GameData.TRAIT_RES, "cinderborn")), 1.0)])
			J.fcall(eq_8, [L_GameData.allyRes(m_26, "frost"), 0.0])
			if m_26 is Dictionary: m_26["traits"] = ["shatterwrought"]
			else: J.sk(m_26, "traits", ["shatterwrought"])
			J.fcall(eq_8, [L_GameData.allyRes(m_26, "frost"), 0.25, "compounds count as both halves"])
		J.fcall(test_8, ["Damage types: your resistance softens typed hits, burns and wounds, up to its cap; physical has none; typed minions resist their element", _f288])
		var _f291 = func():
			J.fcall(fresh_8, [30.0])
			var s_12 = J.fcall(foe_8, [{"role": "striker"}])
			var v_24 = J.fcall(foe_8, [{"role": "vanguard"}])
			var md_4 = J.fcall(foe_8, [{"role": "mender"}])
			J.fcall(arena_8, [[s_12, v_24, md_4], 2.0])
			J.fcall(eq_8, [L_GameData.foeHitType(s_12), "fire"])
			J.fcall(eq_8, [L_GameData.foeHitType(v_24), "phys"])
			J.fcall(eq_8, [L_GameData.foeHitType(md_4), "phys"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di", 1.0)
			J.fcall(eq_8, [L_GameData.foeHitType(s_12), "frost"])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw", 5.0)
			J.fcall(eq_8, [L_GameData.foeHitType(s_12), L_GameData.TOWER_HITS])
			J.del((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw")
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege", 1.0)
			J.fcall(eq_8, [L_GameData.foeHitType(s_12), L_GameData.SIEGE_HITS])
			J.del((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege")
			if v_24 is Dictionary: v_24["aff"] = ["frosty"]
			else: J.sk(v_24, "aff", ["frosty"])
			J.fcall(eq_8, [L_GameData.foeHitType(v_24), "frost"])
			if v_24 is Dictionary: v_24["aff"] = ["burning"]
			else: J.sk(v_24, "aff", ["burning"])
			J.fcall(eq_8, [L_GameData.foeHitType(v_24), "fire"])
			var _t292 = ((L_GamePhasesTown.AFFIX.get("burning") if L_GamePhasesTown.AFFIX is Dictionary else J.g(L_GamePhasesTown.AFFIX, "burning")) if J.t((L_GamePhasesTown.AFFIX.get("frosty") if L_GamePhasesTown.AFFIX is Dictionary else J.g(L_GamePhasesTown.AFFIX, "frosty"))) else (L_GamePhasesTown.AFFIX.get("frosty") if L_GamePhasesTown.AFFIX is Dictionary else J.g(L_GamePhasesTown.AFFIX, "frosty")))
			var _t293 = (J.mc_includes(L_GamePhasesTown.AFFIX_IDS, "frosty") if (_t292 is Array or _t292 is Dictionary or (_t292 and _t292 == _t292)) else _t292)
			J.fcall(ok_8, [(J.mc_includes(L_GamePhasesTown.AFFIX_IDS, "burning") if (_t293 is Array or _t293 is Dictionary or (_t293 and _t293 == _t293)) else _t293)])
			J.fcall(eq_8, [J.g((L_GamePhasesTown.AFFIX.get("frosty") if L_GamePhasesTown.AFFIX is Dictionary else J.g(L_GamePhasesTown.AFFIX, "frosty")), "trait"), "rimeborn"])
			J.fcall(eq_8, [J.g((L_GamePhasesTown.AFFIX.get("burning") if L_GamePhasesTown.AFFIX is Dictionary else J.g(L_GamePhasesTown.AFFIX, "burning")), "trait"), "cinderborn"])
			var P__25 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			J.fcall(fix_6, [0.0])
			if v_24 is Dictionary: v_24["atk"] = 50.0
			else: J.sk(v_24, "atk", 50.0)
			var tx = L_GameGateRules.foeOnHit(v_24, P__25)
			J.fcall(ok_8, [(J.g((P__25.get("dots") if P__25 is Dictionary else J.g(P__25, "dots")), "burn") if J.t((P__25.get("dots") if P__25 is Dictionary else J.g(P__25, "dots"))) else (P__25.get("dots") if P__25 is Dictionary else J.g(P__25, "dots"))), "Burning burns"])
			J.fcall(ok_8, [J.mc_test(_RE38, tx)])
			J.sk((P__25.get("stats") if P__25 is Dictionary else J.g(P__25, "stats")), "constitution", 400.0)
			J.del(P__25, "dots")
			if v_24 is Dictionary: v_24["aff"] = ["frosty"]
			else: J.sk(v_24, "aff", ["frosty"])
			L_GameGateRules.foeOnHit(v_24, P__25)
			J.fcall(ok_8, [L_GameGateRules.hasSt(P__25, "chilled"), "Frost-touched chills 1 time in 3"])
			if P__25 is Dictionary: P__25["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__25, "hp", L_GamePlayer.pMax())
			if P__25 is Dictionary: P__25["shield"] = 0.0
			else: J.sk(P__25, "shield", 0.0)
			var h_17 = (P__25.get("hp") if P__25 is Dictionary else J.g(P__25, "hp"))
			L_GameRuns.hurtAlly(P__25, 1000.0, "phys")
			var chilledHit = (J.n(h_17) - J.n((P__25.get("hp") if P__25 is Dictionary else J.g(P__25, "hp"))))
			J.del(P__25, "st")
			if P__25 is Dictionary: P__25["hp"] = L_GamePlayer.pMax()
			else: J.sk(P__25, "hp", L_GamePlayer.pMax())
			var h2_2 = (P__25.get("hp") if P__25 is Dictionary else J.g(P__25, "hp"))
			L_GameRuns.hurtAlly(P__25, 1000.0, "phys")
			J.fcall(ok_8, [J.gt(chilledHit, (J.n(h2_2) - J.n((P__25.get("hp") if P__25 is Dictionary else J.g(P__25, "hp"))))), "a Chilled ally takes more"])
		J.fcall(test_8, ["Damage types: strikers hit with their place's type, vanguards and menders physical; Frost-touched and Burning elites", _f291])
		var _f294 = func():
			J.fcall(fresh_8, [30.0])
			var a_21 = J.fcall(foe_8, [{"hp": 1000000.0}])
			J.fcall(arena_8, [[a_21], 0.0])
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "ironrain"}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "ironrain"})
			J.fcall(near_5, [L_GameData.foeRes(a_21, "phys"), L_GameData.IRON_PHYS, 1.0e-9])
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null})
			J.fcall(eq_8, [L_GameData.foeRes(a_21, "phys"), 0.0])
			J.fcall(eq_8, [L_GameData.typeDmg("shad"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "soulstorm"}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": "soulstorm"})
			J.fcall(near_5, [L_GameData.typeDmg("shad"), L_GameData.STORM_SHAD, 1.0e-9])
			J.fcall(eq_8, [L_GameData.typeDmg("frost"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null}
			else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null})
			var _o295 = L_GameData.S
			var _t296 = J.n((_o295.get("uid") if _o295 is Dictionary else J.g(_o295, "uid")))
			if _o295 is Dictionary: _o295["uid"] = _t296 + 1.0
			else: J.sk(_o295, "uid", _t296 + 1.0)
			J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon", {"u": (_t296 + 1.0), "id": J.fcall(weaponId, []), "ro": [["frdmg", 20.0]]})
			J.fcall(near_5, [L_GameData.typeDmg("frost"), 1.2, 1.0e-9])
			J.fcall(eq_8, [L_GameData.typeDmg("phys"), 1.0])
			var h_18 = (a_21.get("hp") if a_21 is Dictionary else J.g(a_21, "hp"))
			L_GameRuns.hurtFoe(a_21, 1000.0, "frost")
			J.fcall(eq_8, [(J.n(h_18) - J.n((a_21.get("hp") if a_21 is Dictionary else J.g(a_21, "hp")))), 1200.0, "a frost damage line: +20% for every frost hit of yours"])
			var _t297 = J.mc_test(_RE39, J.g((L_GameGateRules.OMENS.get("ironrain") if L_GameGateRules.OMENS is Dictionary else J.g(L_GameGateRules.OMENS, "ironrain")), "desc"))
			J.fcall(ok_8, [(J.mc_test(_RE40, J.g((L_GameGateRules.OMENS.get("soulstorm") if L_GameGateRules.OMENS is Dictionary else J.g(L_GameGateRules.OMENS, "soulstorm")), "desc")) if (_t297 is Array or _t297 is Dictionary or (_t297 and _t297 == _t297)) else _t297)])
		J.fcall(test_8, ["Damage types: Iron Rain toughens foes against physical, Soul Storm and damage lines sharpen your types", _f294])
		var _f298 = func():
			J.fcall(fresh_8, [30.0])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var g_3 = J.fcall(renderAll_8, ["gates"])
			J.fcall(arena_8, [[J.fcall(foe_8, [{"hp": 1000000.0}])], 1.0])
			var b_14 = J.fcall(renderAll_8, ["battle"])
			var _t300 = J.mc_test(_RE43, b_14)
			var _t301 = (J.mc_test(_RE44, b_14) if (_t300 is Array or _t300 is Dictionary or (_t300 and _t300 == _t300)) else _t300)
			J.fcall(ok_8, [(J.mc_test(_RE45, b_14) if (_t301 is Array or _t301 is Dictionary or (_t301 and _t301 == _t301)) else _t301), "battle header"])
			var t_30 = L_UiPanels.resTag(L_GameData.riftRes(4.0), (L_GameData.GATE_HITS[5] if L_GameData.GATE_HITS is Array and L_GameData.GATE_HITS.size() > 5 else J.gi(L_GameData.GATE_HITS, 5.0)))
			var _t302 = J.mc_test(_RE46, t_30)
			J.fcall(ok_8, [(J.mc_test(_RE47, t_30) if (_t302 is Array or _t302 is Dictionary or (_t302 and _t302 == _t302)) else _t302)])
			J.fcall(ok_8, [J.mc_includes(L_UiPanels.resTag(L_GameData.TOWER_RES, L_GameData.TOWER_HITS), "Resists strongly"), "the Tower resists fire strongly"])
			J.fcall(eq_8, [L_UiPanels.resTag({}, "phys"), ""])
			var _f303 = func(c_10 = null):
				return J.eq((c_10[0] if c_10 is Array and c_10.size() > 0 else J.gi(c_10, 0.0)), "types")
			J.fcall(ok_8, [J.mc_some(L_UiCodex.CODEX, _f303)])
			var c_11 = L_UiCodex.codexSection("types")
			var _f304 = func(D_ = null):
				return J.fcall(ok_8, [J.mc_includes(c_11, (D_.get("name") if D_ is Dictionary else J.g(D_, "name"))), (D_.get("name") if D_ is Dictionary else J.g(D_, "name"))])
			J.mc_forEach(L_GameData.DUNGEONS, _f304)
			var _f305 = func(t_31 = null):
				return J.fcall(ok_8, [J.mc_includes(c_11, J.g(J.gi(L_GameData.DTYPE, t_31), "name"))])
			J.mc_forEach(L_GameData.DT_IDS, _f305)
			var _f306 = func(t_32 = null):
				return J.g(J.gi(L_GameData.DTYPE, t_32), "name")
			var _f307 = func(t_33 = null):
				return J.g(J.gi(L_GameData.DTYPE, t_33), "res")
			var _f308 = func(k_7 = null):
				return J.gi(J.gi(L_GameData.STATL, k_7), 0.0)
			var _f309 = func(s_13 = null):
				return J.fcall(ok_8, [(not J.eq(L_UiView.trText(s_13), s_13)), ("Turkish: " + J.s(s_13))])
			J.mc_forEach(J.mc_concat(["Weak", "Resists", "Resists strongly", "Strikers deal", "Damage types", "Frost-touched"], J.mc_map(L_GameData.DT_IDS, _f306), J.mc_map(J.mc_filter(J.mc_map(J.call_static("Object", "keys", [L_GameData.DTYPE]), _f307), J.builtin("Boolean")), _f308)), _f309)
			J.fcall(ok_8, [(not J.eq(L_UiView.trText("Weak to Frost (+25%). Resists Fire (-50%). Strikers deal Fire"), "Weak to Frost (+25%). Resists Fire (-50%). Strikers deal Fire"))])
			J.fcall(ok_8, [(not J.mc_test(_RE48, L_UiView.trText("Weak to Frost (+25%). Resists Fire (-50%). Strikers deal Fire"))), "every piece translated"])
		J.fcall(test_8, ["Damage types: the gate card, the Tower, the Rift and the battle show the profile; the Codex page; Turkish", _f298])
	J.fcall(_f247, [])
	var _f310 = func():
		var _d311 = J.g(J.builtin("window"), "LOTD_T")
		var test_9 = (_d311.get("test") if _d311 is Dictionary else J.g(_d311, "test"))
		var ok_9 = (_d311.get("ok") if _d311 is Dictionary else J.g(_d311, "ok"))
		var eq_9 = (_d311.get("eq") if _d311 is Dictionary else J.g(_d311, "eq"))
		var near_6 = (_d311.get("near") if _d311 is Dictionary else J.g(_d311, "near"))
		var fix_7 = (_d311.get("fix") if _d311 is Dictionary else J.g(_d311, "fix"))
		var foe_9 = (_d311.get("foe") if _d311 is Dictionary else J.g(_d311, "foe"))
		var arena_9 = (_d311.get("arena") if _d311 is Dictionary else J.g(_d311, "arena"))
		var mkMinion_9 = (_d311.get("mkMinion") if _d311 is Dictionary else J.g(_d311, "mkMinion"))
		var renderAll_9 = (_d311.get("renderAll") if _d311 is Dictionary else J.g(_d311, "renderAll"))
		var _f312 = func(o = null):
			return J.fcall(mkMinion_9, [J.call_static("Object", "assign", [{"elite": true, "traits": ["commander"], "lvl": 20.0, "rankI": 2.0, "role": "striker"}, o])])
		var cmdr = _f312
		var _f313 = func():
			var _f314 = func():
				J.fcall(arena_9, [[J.fcall(foe_9, [{"hp": 1000000.0, "atk": 0.0}])]])
				J.fcall(ok_9, [(not J.t(L_GameExp.canRally())), "no Commander"])
				var c_12 = J.fcall(cmdr, [])
				J.fcall(ok_9, [L_GameExp.canRally()])
				var t_34 = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")
				J.fcall(ok_9, [L_GameExp.rally("dmg")])
				J.fcall(eq_9, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), t_34, "free"])
				J.fcall(ok_9, [(not J.t(L_GameExp.rally("cleanse"))), "once a room"])
				J.fcall(eq_9, [L_GamePlayer.T_("rallies"), 1.0])
				J.fcall(arena_9, [[J.fcall(foe_9, [{"hp": 1000000.0, "atk": 0.0}])]])
				J.fcall(ok_9, [L_GameExp.canRally(), "again next room"])
				J.fcall(ok_9, [(not J.t(L_GameExp.rally("nope")))])
				if c_12 is Dictionary: c_12["hp"] = 0.0
				else: J.sk(c_12, "hp", 0.0)
				J.fcall(ok_9, [(not J.t(L_GameExp.canRally())), "not with a fallen Commander"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				J.fcall(ok_9, [(not J.t(L_GameExp.canRally()))])
			var _f315 = func():
				J.fcall(arena_9, [[J.fcall(foe_9, [{"hp": 1000000.0, "atk": 0.0}])]])
				J.fcall(cmdr, [])
				J.fcall(ok_9, [L_GameExp.rally("dmg")])
				J.fcall(eq_9, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rally"), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")])
				J.fcall(near_6, [L_GameExp.rallyK(true), J.add(1.0, L_GameExp.RALLY_DMG), 1.0e-9])
				L_GameRuns.HITTER = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.fcall(eq_9, [L_GameExp.rallyK(), 1.0, "your own blows"])
				L_GameRuns.HITTER = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)
				J.fcall(near_6, [L_GameExp.rallyK(), J.add(1.0, L_GameExp.RALLY_DMG), 1.0e-9])
				L_GameRuns.HITTER = null
				J.fcall(arena_9, [[J.fcall(foe_9, [{"hp": 1000000.0, "atk": 0.0}])]])
				J.fcall(cmdr, [])
				J.fcall(cmdr, [])
				L_GameExp.rally("dmg")
				J.fcall(near_6, [L_GameExp.rallyK(true), J.add(J.add(1.0, L_GameExp.RALLY_DMG), L_GameExp.RALLY_TWO), 1.0e-9])
				var _o316 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				var _t317 = J.n((_o316.get("turn") if _o316 is Dictionary else J.g(_o316, "turn")))
				if _o316 is Dictionary: _o316["turn"] = _t317 + 1.0
				else: J.sk(_o316, "turn", _t317 + 1.0)
				L_GameRuns.HITTER = J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0)
				J.fcall(eq_9, [L_GameExp.rallyK(), 1.0, "only this turn"])
				L_GameRuns.HITTER = null
				var _f318 = func(r_11 = null):
					J.fcall(arena_9, [[J.fcall(foe_9, [{"hp": 1000000.0, "atk": 0.0}])]])
					if L_GameData.S is Dictionary: L_GameData.S["army"] = []
					else: J.sk(L_GameData.S, "army", [])
					var c_13 = J.fcall(cmdr, [])
					if c_13 is Dictionary: c_13["atk"] = 200.0
					else: J.sk(c_13, "atk", 200.0)
					J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 100.0)
					J.fcall(fix_7, [0.5])
					if (r_11 is Array or r_11 is Dictionary or (r_11 and r_11 == r_11)):
						L_GameExp.rally("dmg")
						pass
					var e_12 = J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), 0.0)
					var h_19 = (e_12.get("hp") if e_12 is Dictionary else J.g(e_12, "hp"))
					L_GameRuns.act("ward")
					return (J.n(h_19) - J.n((e_12.get("hp") if e_12 is Dictionary else J.g(e_12, "hp"))))
				var hit__2 = _f318
				var a_22 = J.fcall(hit__2, [false])
				var b_15 = J.fcall(hit__2, [true])
				J.fcall(ok_9, [J.gt(a_22, 0.0), "the Commander strikes"])
				J.fcall(near_6, [J.div(J.n(b_15), J.n(a_22)), J.add(1.0, L_GameExp.RALLY_DMG), 0.06, "20% harder"])
			var _f319 = func():
				J.fcall(arena_9, [[J.fcall(foe_9, [{"hp": 1000000.0, "atk": 0.0}])]])
				var c_14 = J.fcall(cmdr, [])
				var m_27 = J.fcall(mkMinion_9, [{}])
				if m_27 is Dictionary: m_27["st"] = {"stun": 1.0, "slow": 2.0}
				else: J.sk(m_27, "st", {"stun": 1.0, "slow": 2.0})
				if c_14 is Dictionary: c_14["dots"] = {"bleed": {"d": 3.0, "t": 2.0}}
				else: J.sk(c_14, "dots", {"bleed": {"d": 3.0, "t": 2.0}})
				J.fcall(ok_9, [L_GameExp.rally("cleanse")])
				J.fcall(eq_9, [J.length_(J.call_static("Object", "keys", [(m_27.get("st") if m_27 is Dictionary else J.g(m_27, "st"))])), 1.0])
				J.fcall(eq_9, [J.length_(J.call_static("Object", "keys", [(c_14.get("dots") if c_14 is Dictionary else J.g(c_14, "dots"))])), 0.0])
				var _f320 = func(l_17 = null):
					return J.mc_test(_RE49, ((l_17.get("m") if l_17 is Dictionary else J.g(l_17, "m")) if J.t((l_17.get("m") if l_17 is Dictionary else J.g(l_17, "m"))) else l_17))
				J.fcall(ok_9, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"), _f320), "logged"])
			return J.fcall(J.get_global("steps"), [["only in battle with a living Commander, once a room, and counted", _f314], ["Strike harder lifts your minions' damage this turn by 20%, 25% with two Commanders; never your own", _f315], ["Steady takes one condition off every living minion", _f319]])
		J.fcall(test_9, ["Rally: only in battle with a living Commander, once a room, and counted (and 2 more)", _f313])
		var _f321 = func():
			var _f322 = func():
				J.fcall(arena_9, [[J.fcall(foe_9, [{"hp": 1000000.0, "atk": 0.0}])]])
				J.fcall(mkMinion_9, [{"role": "vanguard"}])
				L_GameFaithStory.command("vanguard")
				J.fcall(eq_9, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt"), 2.0])
				J.fcall(arena_9, [[J.fcall(foe_9, [{"hp": 1000000.0, "atk": 0.0}])]])
				if L_GameData.S is Dictionary: L_GameData.S["army"] = []
				else: J.sk(L_GameData.S, "army", [])
				J.fcall(mkMinion_9, [{"role": "vanguard"}])
				J.fcall(cmdr, [{"stage": L_GameExp.ELDER_STAGE}])
				J.fcall(ok_9, [L_GameExp.elderCmdr()])
				L_GameFaithStory.command("vanguard")
				J.fcall(eq_9, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "taunt"), 3.0])
				var _f323 = func(e_13 = null):
					J.fcall(arena_9, [[J.fcall(foe_9, [{"hp": 1000000.0, "atk": 0.0}])]])
					if L_GameData.S is Dictionary: L_GameData.S["army"] = []
					else: J.sk(L_GameData.S, "army", [])
					J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield", 0.0)
					var m_28 = J.fcall(mkMinion_9, [{"role": "mender"}])
					if m_28 is Dictionary: m_28["atk"] = 10.0
					else: J.sk(m_28, "atk", 10.0)
					if (e_13 is Array or e_13 is Dictionary or (e_13 and e_13 == e_13)):
						J.fcall(cmdr, [{"stage": L_GameExp.ELDER_STAGE}])
						pass
					L_GameFaithStory.command("mender")
					return J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield")
				var ward = _f323
				J.fcall(eq_9, [J.fcall(ward, [true]), J.m_round((15.0 * J.n(L_GameExp.ELDER_SHIELD)))])
				J.fcall(eq_9, [J.fcall(ward, [false]), 15.0])
			var _f324 = func():
				J.fcall(arena_9, [[J.fcall(foe_9, [{"hp": 1000000.0, "atk": 0.0}])]])
				J.fcall(cmdr, [])
				var h_20 = J.fcall(renderAll_9, ["rally"])
				var _t325 = J.mc_test(_RE50, h_20)
				J.fcall(ok_9, [(J.mc_test(_RE51, h_20) if (_t325 is Array or _t325 is Dictionary or (_t325 and _t325 == _t325)) else _t325)])
				J.mcall(L_UiInput.ACTIONS, "rally", ["cleanse"])
				J.fcall(eq_9, [J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"), "rally"), "cleanse"])
				h_20 = J.fcall(renderAll_9, ["rally given"])
				J.fcall(ok_9, [J.mc_test(_RE52, h_20)])
			return J.fcall(J.get_global("steps"), [["an Elder Commander makes Taunt last a turn longer and Bone Shield 25% stronger", _f322], ["the buttons show beside the commands and work", _f324]])
		J.fcall(test_9, ["Rally: an Elder Commander makes Taunt last a turn longer and Bone Shield 25% stronger; the buttons show beside the commands and work", _f321])
	J.fcall(_f310, [])
	_kept()

## What a new effect may not take away from the one that stands.
static func _kept() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var eq = J.g(h, "eq")
	J.fcall(J.g(h, "test"), ["Effects that meet: the stronger curse and surge hold, a finished surge counts for nothing, mending keeps a bigger ward and your haste", func():
		J.fcall(J.g(h, "fresh"), [30.0])
		var S_: Dictionary = L_GameData.S
		S_.army.append({"uid": 1.0, "nick": "Ada", "name": "Tunnel Rat", "kind": "Tunnel Rat", "role": "vanguard", "rankI": 0.0, "lvl": 20.0, "lvl0": 20.0, "xp": 0.0, "hp": 9000.0, "maxHp": 9000.0, "atk": 100.0, "hf": 1.0, "af": 1.0, "stage": 0.0, "traits": []})
		L_GameRuns.startRun(0.0)
		var foe: Dictionary = S_.run.enemies[0]
		L_GameSkillsMarket.curseOn(foe, 1.65, 5.0)
		L_GameSkillsMarket.curseOn(foe, 1.2, 3.0)
		J.fcall(eq, [str([foe.curse.mul, foe.curse.t]), "[1.65, 5.0]"])
		var r: Dictionary = S_.run
		L_GameSkillsMarket.surge(r, 3.0, 1.8)
		L_GameSkillsMarket.surge(r, 2.0, 1.15)
		J.fcall(eq, [str([r.frenzy, r.frenzyMul]), "[3.0, 1.8]"])
		r.frenzy = 0.0
		L_GameSkillsMarket.surge(r, 2.0, 1.15)
		J.fcall(eq, [str([r.frenzy, r.frenzyMul]), "[2.0, 1.15]", "after it ran out"])
		S_.player.skills.merge({"mend": 3.0}, true)
		S_.player.runes = {"mend": "mend_b"}
		var m: Dictionary = S_.army[0]
		m.hp = m.maxHp
		m.mw = J.m_round(m.maxHp * .3)
		var had: float = m.mw
		S_.player.mana = L_GamePlayer.pMana()
		L_GameSkillsMarket.useSkill("mend", foe)
		J.fcall(eq, [m.mw, had, "a ward past what Overgrowth gives stays"])
		m.st = {"hasted": 2.0, "hexed": 2.0}
		L_GameGateRules.cleanse(m)
		J.fcall(eq, [str(m.st.keys()), "[\"hasted\"]"])
	])
	J.fcall(J.g(h, "test"), ["One fight's marks end with it: a Tower floor, a siege wave and a room all start clean", func():
		J.fcall(J.g(h, "fresh"), [40.0])
		var S_: Dictionary = L_GameData.S
		S_.tower = {"best": 1.0}
		S_.watches = 3.0
		L_GameRuns.startTower(1.0)
		J.fcall(eq, [S_.mode, "battle"])
		var used := {"maU": {"1": 1.0}, "cloud": 12.0, "guard": 1.0, "mirU": 1.0, "lcU": 1.0, "soA": 1.0, "spU": 1.0}
		S_.run.merge(used, true)
		S_.run.tw = 2.0
		L_GameData.spawnFloor()
		J.fcall(eq, [str(used.keys().filter(func(k): return J.t(S_.run.get(k)))), "[]"])
	])

static var _RE0 = J.re("fled", "")
static var _RE1 = J.re("succumbs", "")
static var _RE2 = J.re("is hasted and strikes Test Foe again for \\d+", "")
static var _RE3 = J.re("is hasted and strikes you again", "")
static var _RE4 = J.re("hasted", "")
static var _RE5 = J.re("title=\"Deals 20% less damage\\. 2 turns left\\.\"", "")
static var _RE6 = J.re("title=\"Rot eats HP[^\"]*4 damage a turn\\. 2 turns left\\.\"", "")
static var _RE7 = J.re("turns? left|damage a turn", "")
static var _RE8 = J.re("data-a=\"cmd\" data-k=\"vanguard\"", "")
static var _RE9 = J.re("data-a=\"cmd\" data-k=\"mender\"", "")
static var _RE10 = J.re("Bone Shield &middot; given", "")
static var _RE11 = J.re("^Guard: .+ steps in front of you and takes the killing blow\\.$", "")
static var _RE12 = J.re("data-a=\"act\" data-k=\"guard\"[^>]*>Guard<kbd>G<\\/kbd>", "")
static var _RE13 = J.re("class=\"intent i-atk\"[^>]*>.*Attacks Mn\\d+", "")
static var _RE14 = J.re("Attacks you", "")
static var _RE15 = J.re("Frozen", "")
static var _RE16 = J.re("Heals Test Foe", "")
static var _RE17 = J.re("mends", "")
static var _RE18 = J.re("^Frostbreak", "")
static var _RE19 = J.re("Spreading Rot", "")
static var _RE20 = J.re("^Fizzle", "")
static var _RE21 = J.re("^Breach", "")
static var _RE22 = J.re("^Swift Blow: .* is poisoned", "")
static var _RE23 = J.re("You strike Back Foe", "")
static var _RE24 = J.re("data-a=\"mrow\"", "")
static var _RE25 = J.re("Front row", "")
static var _RE26 = J.re("Back row", "")
static var _RE28 = J.re("Rows", "")
static var _RE29 = J.re("What ignores rows", "")
static var _RE30 = J.re("Rows|row|Taunt pulls", "")
static var _RE31 = J.re("ord-h", "")
static var _RE32 = J.re("[A-Za-z]", "")
static var _RE33 = J.re("^Soul Tether: .+ takes \\d+ of the blow for you\\.$", "")
static var _RE34 = J.re("^Guard: .+ steps in front", "")
static var _RE35 = J.re("^Soul Tether:", "")
static var _RE36 = J.re("class=\"pill p-shield\" title=\"Soul Tether: [^\"]+ stands in front\\.", "")
static var _RE37 = J.re("Command: \\+", "")
static var _RE38 = J.re("burning", "")
static var _RE39 = J.re("resist 15% of physical", "")
static var _RE40 = J.re("shadow damage is 10% stronger", "")
static var _RE43 = J.re("Weak: <b class=\"dt dt-frost\"><svg[^]*?<\\/svg>Frost<\\/b>", "")
static var _RE44 = J.re("Resists: <b class=\"dt dt-fire\"><svg[^]*?<\\/svg>Fire<\\/b>", "")
static var _RE45 = J.re("Strikers deal: <b class=\"dt dt-frost\">", "")
static var _RE46 = J.re("Weak:", "")
static var _RE47 = J.re("Resists:", "")
static var _RE48 = J.re("Frost|Fire", "")
static var _RE49 = J.re("steadies the line", "")
static var _RE50 = J.re("data-a=\"rally\"", "")
static var _RE51 = J.re("Strike harder", "")
static var _RE52 = J.re("Steady &middot; given", "")
