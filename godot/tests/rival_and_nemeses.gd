# Translated from src/groups/rival-and-nemeses.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_RivalAndNemeses
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
		var fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var _mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var _f3 = func(fn = null):
			var r = J.g(J.builtin("Math"), "random")
			var _f4 = func():
				J.throw_(J.new_obj("Error", ["the rival must not use Math.random here"]))
				return null
			J.sk(J.builtin("Math"), "random", _f4)
			var _xs5 = J.exc_save()
			var _rv6 = J.fcall(fn, [])
			J.sk(J.builtin("Math"), "random", r)
			return _rv6
		var noRand = _f3
		var _f7 = func(lv = null):
			J.fcall(setLvl, [(lv if (lv is Array or lv is Dictionary or (lv and lv == lv)) else 25.0)])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0})
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 5.0)
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Grave Beetle", 5.0)
			var _f8 = func():
				return L_GameRivalTrials.rivalTick()
			J.fcall(noRand, [_f8])
			return (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))
		var meet = _f7
		var _f9 = func(bodies = null, room = null, o = null):
			var g = J.fcall(meet, [])
			if g is Dictionary: g["steal"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(g, "steal", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			J.fcall(arena, [[J.fcall(foe, [{"hp": 0.0, "dead": true}])], 0.0])
			J.call_static("Object", "assign", [(L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), (o if (o is Array or o is Dictionary or (o and o == o)) else {})])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (1.0 if (room == null) else room))
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", bodies)
			J.fcall(fix, [0.99])
			L_GameRuns.roomWon()
			return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		var theftRoom = _f9
		var _f10 = func():
			var g_1 = J.fcall(meet, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = (J.n((g_1.get("next") if g_1 is Dictionary else J.g(g_1, "next"))) - 1.0)
			else: J.sk(L_GameData.S, "day", (J.n((g_1.get("next") if g_1 is Dictionary else J.g(g_1, "next"))) - 1.0))
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			var _f11 = func():
				return L_GameRivalTrials.rivalTick()
			J.fcall(noRand, [_f11])
			return g_1
		var warnDay = _f10
		var _f12 = func(di = null):
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startRun(di)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0))
			L_GameRuns.spawnRoom()
			return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		var bossRoom = _f12
		var _f13 = func():
			var _f14 = func():
				J.fcall(setLvl, [25.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
				L_GameRivalTrials.rivalTick()
				var _t15 = (not J.t(J.fcall(L_GameRivalTrials.rivalOpen, [])))
				J.fcall(ok, [((not J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name"))) if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else _t15), "three clears are not enough"])
				J.fcall(eq, [J.mc_join([L_GameRivalTrials.RIVAL_AT, J.mc_join(L_GameRivalTrials.RIVAL_GAP, "-"), J.mc_join(L_GameRivalTrials.RIVAL_THEFT, "-"), L_GameRivalTrials.RIVAL_PUSH, L_GameRivalTrials.RIVAL_GOLD]), "4,12-16,2-6,7,2"])
				var g_2 = J.fcall(meet, [])
				J.fcall(ok, [J.mc_includes(L_GameRivalTrials.RIVAL_NAMES, (g_2.get("name") if g_2 is Dictionary else J.g(g_2, "name"))), ("a name from the list: " + J.s((g_2.get("name") if g_2 is Dictionary else J.g(g_2, "name"))))])
				J.fcall(eq, [(g_2.get("met") if g_2 is Dictionary else J.g(g_2, "met")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
				J.fcall(ok, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "rival0"), "the introduction passage"])
				var _f16 = func(n = null):
					return J.mc_test(J.new_obj("RegExp", [(("A rival necromancer, " + J.s((g_2.get("name") if g_2 is Dictionary else J.g(g_2, "name")))) + ", has opened a ledger")]), (n.get("m") if n is Dictionary else J.g(n, "m")))
				J.fcall(ok, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f16), "a notice names them"])
				var _f17 = func(t = null):
					return J.eq((t.get("id") if t is Dictionary else J.g(t, "id")), "rival")
				J.fcall(ok, [J.mcall(J.mc_find(L_GameSkillsMarket.TIPS, _f17), "when", []), "the one-time tip"])
				var _t18 = J.ge((g_2.get("next") if g_2 is Dictionary else J.g(g_2, "next")), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (L_GameRivalTrials.RIVAL_GAP[0] if L_GameRivalTrials.RIVAL_GAP is Array and L_GameRivalTrials.RIVAL_GAP.size() > 0 else J.gi(L_GameRivalTrials.RIVAL_GAP, 0.0))))
				J.fcall(ok, [(J.le((g_2.get("next") if g_2 is Dictionary else J.g(g_2, "next")), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (L_GameRivalTrials.RIVAL_GAP[1] if L_GameRivalTrials.RIVAL_GAP is Array and L_GameRivalTrials.RIVAL_GAP.size() > 1 else J.gi(L_GameRivalTrials.RIVAL_GAP, 1.0)))) if (_t18 is Array or _t18 is Dictionary or (_t18 and _t18 == _t18)) else _t18), "first challenge scheduled"])
				J.fcall(ok, [J.gt((g_2.get("steal") if g_2 is Dictionary else J.g(g_2, "steal")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "first theft scheduled"])
				J.fcall(invariants, ["met"])
			var _f19 = func():
				J.fcall(setLvl, [25.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
				else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
				J.fcall(arena, [[J.fcall(foe, [{"hp": 0.0, "dead": true}])], 3.0])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0))
				J.fcall(fix, [0.99])
				L_GameRuns.roomWon()
				J.fcall(ok, [(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")) else J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")), "met at the clear"])
				var _f20 = func(e = null):
					return J.mc_test(_RE0, (e.get("m") if e is Dictionary else J.g(e, "m")))
				J.fcall(ok, [J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "events"), _f20), "told in the room's events"])
			var _f21 = func():
				var g_3 = J.fcall(meet, [])
				var name = (g_3.get("name") if g_3 is Dictionary else J.g(g_3, "name"))
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(L_GamePlayer.save, [])
				L_GameData.S = null
				L_GamePlayer.loadGame()
				J.fcall(eq, [J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name"), name])
				var _o22 = L_GameData.S
				var _t23 = J.add((_o22.get("day") if _o22 is Dictionary else J.g(_o22, "day")), 30.0)
				if _o22 is Dictionary: _o22["day"] = _t23
				else: J.sk(_o22, "day", _t23)
				L_GameRivalTrials.rivalTick()
				J.fcall(eq, [J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name"), name, "never renamed"])
				var bad = L_GamePlayer.normalizeSave(J.call_static("Object", "assign", [J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]), {"rival": {"name": "Nobody", "wins": (-3.0), "page": 7.0, "gi": 99.0, "next": "x"}}]))
				J.fcall(eq, [J.g((bad.get("rival") if bad is Dictionary else J.g(bad, "rival")), "name"), ""])
				J.fcall(eq, [J.g((bad.get("rival") if bad is Dictionary else J.g(bad, "rival")), "wins"), 0.0])
				J.fcall(eq, [J.g((bad.get("rival") if bad is Dictionary else J.g(bad, "rival")), "page"), (-1.0)])
				J.fcall(eq, [J.g((bad.get("rival") if bad is Dictionary else J.g(bad, "rival")), "gi"), (-1.0)])
				J.fcall(eq, [J.g((bad.get("rival") if bad is Dictionary else J.g(bad, "rival")), "next"), 0.0])
				var old = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				J.del(old, "rival")
				J.del(old, "trials")
				var g2 = L_GamePlayer.normalizeSave(old)
				J.fcall(eq, [J.fcall(canon, [(g2.get("rival") if g2 is Dictionary else J.g(g2, "rival"))]), J.fcall(canon, [L_GameRivalTrials.rivalDef()]), "an old save gets a blank rival"])
			return J.fcall(J.get_global("steps"), [["appears after the fourth distinct gate clear, with a name from the list, a passage, a notice and a tip; no Math.random", _f14], ["the fourth clear in a run introduces them on the raise screen", _f19], ["the name is picked once and kept through saves; damaged rival data is repaired", _f21]])
		J.fcall(test, ["Rival: appears after the fourth distinct gate clear, with a name from the list, a passage, a notice and a tip; no Math.random (and 2 more)", _f13])
		var _f24 = func():
			var _f25 = func():
				J.fcall(meet, [])
				var gaps = []
				var _f26 = func():
					var d = 1.0
					var _first27 = true
					while true:
						if not _first27:
							d = J.n(d) + 1.0
							pass
						_first27 = false
						if not (J.lt(d, 400.0)):
							break
						if L_GameData.S is Dictionary: L_GameData.S["day"] = d
						else: J.sk(L_GameData.S, "day", d)
						J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rivalThefts", J.mod(d, 7.0))
						J.mc_push(gaps, L_GameRivalTrials.theftGap())
						pass
				J.fcall(noRand, [_f26])
				var _f28 = func(x = null):
					return (J.le(x, (L_GameRivalTrials.RIVAL_THEFT[1] if L_GameRivalTrials.RIVAL_THEFT is Array and L_GameRivalTrials.RIVAL_THEFT.size() > 1 else J.gi(L_GameRivalTrials.RIVAL_THEFT, 1.0))) if J.t(J.ge(x, (L_GameRivalTrials.RIVAL_THEFT[0] if L_GameRivalTrials.RIVAL_THEFT is Array and L_GameRivalTrials.RIVAL_THEFT.size() > 0 else J.gi(L_GameRivalTrials.RIVAL_THEFT, 0.0)))) else J.ge(x, (L_GameRivalTrials.RIVAL_THEFT[0] if L_GameRivalTrials.RIVAL_THEFT is Array and L_GameRivalTrials.RIVAL_THEFT.size() > 0 else J.gi(L_GameRivalTrials.RIVAL_THEFT, 0.0))))
				J.fcall(ok, [J.mc_every(gaps, _f28), "in range"])
				var _f29 = func(a = null, b = null):
					return J.add(a, b)
				J.fcall(near, [J.div(J.n(J.mc_reduce(gaps, _f29, 0.0)), (float(gaps.size()) if gaps is Array else J.length_(gaps))), 4.0, 0.4, "average"])
				J.fcall(ok, [J.eq(J.g(J.new_obj("Set", [gaps]), "size"), 5.0), "every gap occurs"])
			var _f30 = func():
				var elite = J.fcall(corpse, [{"name": "Elite Rat", "elite": true, "lvl": 8.0}])
				var rat = J.fcall(corpse, [{"lvl": 3.0}])
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				var r_1 = J.fcall(theftRoom, [[rat, elite]])
				var g_4 = (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))
				var _t31 = (J.eq((elite.get("result") if elite is Dictionary else J.g(elite, "result")), "taken") if J.t((elite.get("tried") if elite is Dictionary else J.g(elite, "tried"))) else (elite.get("tried") if elite is Dictionary else J.g(elite, "tried")))
				J.fcall(ok, [(J.eq((elite.get("taken") if elite is Dictionary else J.g(elite, "taken")), (g_4.get("name") if g_4 is Dictionary else J.g(g_4, "name"))) if (_t31 is Array or _t31 is Dictionary or (_t31 and _t31 == _t31)) else _t31), "the elite is taken"])
				J.fcall(ok, [(not J.t((rat.get("tried") if rat is Dictionary else J.g(rat, "tried")))), "the other stays"])
				J.fcall(eq, [(g_4.get("thefts") if g_4 is Dictionary else J.g(g_4, "thefts")), 1.0])
				J.fcall(eq, [L_GamePlayer.T_("rivalThefts"), 1.0])
				J.fcall(ok, [J.gt((g_4.get("steal") if g_4 is Dictionary else J.g(g_4, "steal")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "next theft scheduled"])
				var _f32 = func(e_1 = null):
					return J.mc_test(J.new_obj("RegExp", [(J.s((g_4.get("name") if g_4 is Dictionary else J.g(g_4, "name"))) + " was here before you: the body of Elite Rat is taken")]), (e_1.get("m") if e_1 is Dictionary else J.g(e_1, "m")))
				J.fcall(ok, [J.mc_some((r_1.get("events") if r_1 is Dictionary else J.g(r_1, "events")), _f32)])
				var mana = (P_.get("mana") if P_ is Dictionary else J.g(P_, "mana"))
				var salts = (L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts"))
				L_GameRuns.tryRaise((elite.get("id") if elite is Dictionary else J.g(elite, "id")), true)
				J.fcall(eq, [(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), mana])
				J.fcall(eq, [(L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), salts])
				J.fcall(ok, [J.eq((elite.get("result") if elite is Dictionary else J.g(elite, "result")), "taken"), "cannot be raised"])
				var h = J.fcall(renderAll, ["raise"])
				var _t33 = J.mc_test(_RE1, h)
				J.fcall(ok, [(J.mc_test(J.new_obj("RegExp", [("Taken by " + J.s((g_4.get("name") if g_4 is Dictionary else J.g(g_4, "name"))))]), h) if (_t33 is Array or _t33 is Dictionary or (_t33 and _t33 == _t33)) else _t33), "greyed on the raise screen"])
				J.fcall(eq, [L_GameRuns.raiseBest(), 1.0, "raise the best skips it"])
				J.fcall(invariants, ["theft"])
			return J.fcall(J.get_global("steps"), [["thefts come every 2 to 6 days (about 4) from a day hash", _f25], ["a theft takes the most valuable non-boss body before you act, greyed with \"Taken by\", and never spends anything", _f30]])
		J.fcall(test, ["Rival: thefts come every 2 to 6 days (about 4) from a day hash (and 1 more)", _f24])
		var _f34 = func():
			var _f35 = func(bodies_1 = null, room_1 = null, o_1 = null, why = null):
				J.fcall(fresh, [])
				J.fcall(theftRoom, [bodies_1, room_1, o_1])
				var _f36 = func(c = null):
					return (not J.eq((c.get("result") if c is Dictionary else J.g(c, "result")), "taken"))
				J.fcall(ok, [J.mc_every(bodies_1, _f36), why])
				J.fcall(eq, [J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "thefts"), 0.0, why])
			var none = _f35
			J.fcall(none, [[J.fcall(corpse, []), J.fcall(corpse, [{"elite": true}])], 0.0, null, "first room"])
			J.fcall(none, [[J.fcall(corpse, [{"elite": true}])], 1.0, null, "one body"])
			J.fcall(none, [[J.fcall(corpse, [{"boss": true, "name": "The Rat King"}]), J.fcall(corpse, [{"tried": true, "result": "failed"}])], 2.0, null, "one open body and a boss"])
			J.fcall(none, [[J.fcall(corpse, []), J.fcall(corpse, [{"elite": true}])], 1.0, {"rift": 3.0}, "the Rift"])
			J.fcall(none, [[J.fcall(corpse, []), J.fcall(corpse, [{"elite": true}])], 1.0, {"trial": 2.0}, "a Trial"])
			J.fcall(fresh, [])
			var b_1 = [J.fcall(corpse, [{"boss": true, "name": "The Rat King", "lvl": 20.0}]), J.fcall(corpse, [{"lvl": 2.0}])]
			J.fcall(theftRoom, [b_1, 3.0])
			J.fcall(ok, [(J.eq(J.g((b_1[1] if b_1 is Array and b_1.size() > 1 else J.gi(b_1, 1.0)), "result"), "taken") if J.t((not J.t(J.g((b_1[0] if b_1 is Array and b_1.size() > 0 else J.gi(b_1, 0.0)), "tried")))) else (not J.t(J.g((b_1[0] if b_1 is Array and b_1.size() > 0 else J.gi(b_1, 0.0)), "tried")))), "the boss body is never taken"])
			J.fcall(fresh, [])
			var c_1 = [J.fcall(corpse, []), J.fcall(corpse, [{"elite": true}])]
			var g_5 = J.fcall(meet, [])
			if g_5 is Dictionary: g_5["steal"] = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0)
			else: J.sk(g_5, "steal", J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0))
			J.fcall(arena, [[J.fcall(foe, [{"hp": 0.0, "dead": true}])], 0.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 1.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", c_1)
			J.fcall(fix, [0.99])
			L_GameRuns.roomWon()
			var _f37 = func(x_1 = null):
				return (x_1.get("taken") if x_1 is Dictionary else J.g(x_1, "taken"))
			J.fcall(ok, [(not J.mc_some(c_1, _f37)), "not before its day"])
			J.fcall(fresh, [])
			var d_1 = [J.fcall(corpse, []), J.fcall(corpse, [{"elite": true}])]
			var keep = L_GameRivalTrials.rivalOpen
			var _f38 = func():
				return false
			L_GameRivalTrials.rivalOpen = _f38
			var _xs39 = J.exc_save()
			J.fcall(setLvl, [25.0])
			pass
			if J.exc == null:
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}})
				pass
				if J.exc == null:
					J.fcall(arena, [[J.fcall(foe, [{"hp": 0.0, "dead": true}])], 0.0])
					pass
					if J.exc == null:
						J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 1.0)
						pass
						if J.exc == null:
							J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", d_1)
							pass
							if J.exc == null:
								L_GameRuns.roomWon()
								pass
								if J.exc == null:
									var _f40 = func(x_2 = null):
										return (x_2.get("taken") if x_2 is Dictionary else J.g(x_2, "taken"))
									var _t41 = (not J.mc_some(d_1, _f40))
									J.fcall(ok, [((not J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name"))) if (_t41 is Array or _t41 is Dictionary or (_t41 and _t41 == _t41)) else _t41), "switched off (the bot's \"off\":[\"rival\"])"])
									pass
			L_GameRivalTrials.rivalOpen = keep
			J.exc_restore(_xs39)
		J.fcall(test, ["Rival: never from the first room, from fewer than 2 bodies, a boss body, the Tower, the Rift, a siege or a Trial, and not before the next theft day", _f34])
		var _f42 = func():
			var g_6 = J.fcall(warnDay, [])
			J.fcall(ok, [(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), (g_6.get("gi") if g_6 is Dictionary else J.g(g_6, "gi"))) if J.t(J.ge((g_6.get("gi") if g_6 is Dictionary else J.g(g_6, "gi")), 0.0)) else J.ge((g_6.get("gi") if g_6 is Dictionary else J.g(g_6, "gi")), 0.0)), "a cleared gate"])
			J.fcall(eq, [(g_6.get("warned") if g_6 is Dictionary else J.g(g_6, "warned")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			J.fcall(eq, [L_GamePlayer.T_("rivalWarned"), 1.0])
			var _f43 = func(n_1 = null):
				return J.mc_test(J.new_obj("RegExp", [(((J.s((g_6.get("name") if g_6 is Dictionary else J.g(g_6, "name"))) + " will wait for you in the boss room of the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (g_6.get("gi") if g_6 is Dictionary else J.g(g_6, "gi"))), "name"))) + " tomorrow")]), (n_1.get("m") if n_1 is Dictionary else J.g(n_1, "m")))
			J.fcall(ok, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f43)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var h_1 = J.fcall(renderAll, ["warned"])
			var _t44 = J.mc_test(_RE2, h_1)
			J.fcall(ok, [(J.mc_test(J.new_obj("RegExp", [((J.s((g_6.get("name") if g_6 is Dictionary else J.g(g_6, "name"))) + " comes tomorrow to the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (g_6.get("gi") if g_6 is Dictionary else J.g(g_6, "gi"))), "name")))]), h_1) if (_t44 is Array or _t44 is Dictionary or (_t44 and _t44 == _t44)) else _t44)])
			L_GameRivalTrials.rivalTick()
			J.fcall(eq, [L_GamePlayer.T_("rivalWarned"), 1.0, "one warning"])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
			else: J.sk(L_GameData.S, "watches", 0.0)
			L_GamePlayer.endDay()
			J.fcall(eq, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (g_6.get("next") if g_6 is Dictionary else J.g(g_6, "next"))])
			J.fcall(ok, [L_GameRivalTrials.rivalToday()])
			h_1 = J.fcall(renderAll, ["today"])
			J.fcall(ok, [J.mc_test(J.new_obj("RegExp", [((J.s((g_6.get("name") if g_6 is Dictionary else J.g(g_6, "name"))) + " waits today in the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (g_6.get("gi") if g_6 is Dictionary else J.g(g_6, "gi"))), "name")))]), h_1)])
			var days = J.new_obj("Set", [])
			var _f45 = func():
				var d_2 = 1.0
				var _first46 = true
				while true:
					if not _first46:
						d_2 = J.n(d_2) + 1.0
						pass
					_first46 = false
					if not (J.lt(d_2, 200.0)):
						break
					if L_GameData.S is Dictionary: L_GameData.S["day"] = d_2
					else: J.sk(L_GameData.S, "day", d_2)
					J.mc_add(days, L_GameRivalTrials.rivalGap(d_2))
					pass
			J.fcall(noRand, [_f45])
			var _f47 = func(x_3 = null):
				return (J.le(x_3, 16.0) if J.t(J.ge(x_3, 12.0)) else J.ge(x_3, 12.0))
			var _t48 = J.mc_every(J.concat_all([J.to_array(days)]), _f47)
			J.fcall(ok, [(J.eq((days.get("size") if days is Dictionary else J.g(days, "size")), 5.0) if (_t48 is Array or _t48 is Dictionary or (_t48 and _t48 == _t48)) else _t48), "gaps 12 to 16"])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = J.add((g_6.get("next") if g_6 is Dictionary else J.g(g_6, "next")), 1.0)
			else: J.sk(L_GameData.S, "day", J.add((g_6.get("next") if g_6 is Dictionary else J.g(g_6, "next")), 1.0))
			if g_6 is Dictionary: g_6["done"] = 0.0
			else: J.sk(g_6, "done", 0.0)
			L_GameRivalTrials.rivalTick()
			J.fcall(ok, [J.gt((g_6.get("next") if g_6 is Dictionary else J.g(g_6, "next")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "a missed challenge is rescheduled"])
			J.fcall(eq, [(g_6.get("gi") if g_6 is Dictionary else J.g(g_6, "gi")), (-1.0)])
			J.fcall(invariants, ["challenge"])
		J.fcall(test, ["Rival: challenges come every 12 to 16 days, warned the dawn before on the Gates tab and in a notice, in a cleared gate", _f42])
		var _f49 = func():
			var _f50 = func():
				var g_7 = J.fcall(warnDay, [])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = (g_7.get("next") if g_7 is Dictionary else J.g(g_7, "next"))
				else: J.sk(L_GameData.S, "day", (g_7.get("next") if g_7 is Dictionary else J.g(g_7, "next")))
				var _f51 = func(i = null):
					return (not J.eq(i, (g_7.get("gi") if g_7 is Dictionary else J.g(g_7, "gi"))))
				var other = J.mc_find([0.0, 1.0, 2.0], _f51)
				var r_2 = J.fcall(bossRoom, [other])
				J.fcall(ok, [(not J.t(J.g(J.gi((r_2.get("enemies") if r_2 is Dictionary else J.g(r_2, "enemies")), 0.0), "rival"))), "another gate: its own boss"])
				r_2 = J.fcall(bossRoom, [(g_7.get("gi") if g_7 is Dictionary else J.g(g_7, "gi"))])
				var e_2 = J.gi((r_2.get("enemies") if r_2 is Dictionary else J.g(r_2, "enemies")), 0.0)
				var _t52 = (J.eq((e_2.get("role") if e_2 is Dictionary else J.g(e_2, "role")), "reaper") if J.t(((e_2.get("boss") if e_2 is Dictionary else J.g(e_2, "boss")) if J.t((e_2.get("rival") if e_2 is Dictionary else J.g(e_2, "rival"))) else (e_2.get("rival") if e_2 is Dictionary else J.g(e_2, "rival")))) else ((e_2.get("boss") if e_2 is Dictionary else J.g(e_2, "boss")) if J.t((e_2.get("rival") if e_2 is Dictionary else J.g(e_2, "rival"))) else (e_2.get("rival") if e_2 is Dictionary else J.g(e_2, "rival"))))
				J.fcall(ok, [(J.eq((e_2.get("name") if e_2 is Dictionary else J.g(e_2, "name")), (g_7.get("name") if g_7 is Dictionary else J.g(g_7, "name"))) if J.t((J.eq((e_2.get("base") if e_2 is Dictionary else J.g(e_2, "base")), L_GameRivalTrials.RIVAL_KIND) if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else _t52)) else (J.eq((e_2.get("base") if e_2 is Dictionary else J.g(e_2, "base")), L_GameRivalTrials.RIVAL_KIND) if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else _t52)), "the rival leads"])
				J.fcall(eq, [(e_2.get("abil") if e_2 is Dictionary else J.g(e_2, "abil")), L_GameRivalTrials.RIVAL_ABIL])
				J.fcall(ok, [J.g(J.gi(L_GameGateRules.BOSS_ABIL, (e_2.get("abil") if e_2 is Dictionary else J.g(e_2, "abil"))), "warn"), "a telegraphed move"])
				J.fcall(ok, [(r_2.get("rival") if r_2 is Dictionary else J.g(r_2, "rival"))])
				J.fcall(eq, [(g_7.get("done") if g_7 is Dictionary else J.g(g_7, "done")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
				J.fcall(eq, [L_GamePlayer.T_("rivalMet"), 1.0])
				var f = J.mc_slice((r_2.get("enemies") if r_2 is Dictionary else J.g(r_2, "enemies")), 1.0)
				J.fcall(eq, [(float(f.size()) if f is Array else J.length_(f)), (L_GameRivalTrials.RIVAL_FOLLOW[0] if L_GameRivalTrials.RIVAL_FOLLOW is Array and L_GameRivalTrials.RIVAL_FOLLOW.size() > 0 else J.gi(L_GameRivalTrials.RIVAL_FOLLOW, 0.0))])
				var _f53 = func(x_4 = null):
					var _f54 = func(m = null):
						return J.eq((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), (x_4.get("base") if x_4 is Dictionary else J.g(x_4, "base")))
					var _t55 = (J.eq((x_4.get("lvl") if x_4 is Dictionary else J.g(x_4, "lvl")), (e_2.get("lvl") if e_2 is Dictionary else J.g(e_2, "lvl"))) if J.t((x_4.get("follower") if x_4 is Dictionary else J.g(x_4, "follower"))) else (x_4.get("follower") if x_4 is Dictionary else J.g(x_4, "follower")))
					return (J.mc_some(J.g(J.gi(L_GameData.DUNGEONS, (g_7.get("gi") if g_7 is Dictionary else J.g(g_7, "gi"))), "mobs"), _f54) if (_t55 is Array or _t55 is Dictionary or (_t55 and _t55 == _t55)) else _t55)
				J.fcall(ok, [J.mc_every(f, _f53), "followers of this gate at the rival's level"])
				var _f56 = func(m_1 = null):
					return J.gt(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), (m_1[0] if m_1 is Array and m_1.size() > 0 else J.gi(m_1, 0.0))), 0.0)
				var _f57 = func(m_2 = null):
					return (m_2[0] if m_2 is Array and m_2.size() > 0 else J.gi(m_2, 0.0))
				var met = J.mc_map(J.mc_filter(J.g(J.gi(L_GameData.DUNGEONS, (g_7.get("gi") if g_7 is Dictionary else J.g(g_7, "gi"))), "mobs"), _f56), _f57)
				if J.t((float(met.size()) if met is Array else J.length_(met))):
					var _f58 = func(x_5 = null):
						return J.mc_includes(met, (x_5.get("base") if x_5 is Dictionary else J.g(x_5, "base")))
					J.fcall(ok, [J.mc_every(f, _f58), "kinds you have met"])
					pass
				var _f59 = func(x_6 = null):
					return J.eq((x_6.get("role") if x_6 is Dictionary else J.g(x_6, "role")), "mender")
				J.fcall(ok, [(J.length_(J.mc_filter(f, _f59)) <= 1.0), "one mender at most"])
				var _f60 = func(l = null):
					return (J.mc_test(_RE3, (l.get("m") if l is Dictionary else J.g(l, "m"))) if J.t(J.eq((l.get("c") if l is Dictionary else J.g(l, "c")), "boss")) else J.eq((l.get("c") if l is Dictionary else J.g(l, "c")), "boss"))
				J.fcall(ok, [J.mc_some((r_2.get("log") if r_2 is Dictionary else J.g(r_2, "log")), _f60), "the rival speaks"])
				J.fcall(ok, [J.mc_test(J.new_obj("RegExp", ["Room 4/4"]), J.fcall(renderAll, ["battle"])), "the battle screen"])
				J.fcall(invariants, ["rival room"])
				r_2 = J.fcall(bossRoom, [(g_7.get("gi") if g_7 is Dictionary else J.g(g_7, "gi"))])
				J.fcall(ok, [(not J.t(J.g(J.gi((r_2.get("enemies") if r_2 is Dictionary else J.g(r_2, "enemies")), 0.0), "rival"))), "the second visit meets the master"])
			var _f61 = func():
				var g_8 = J.fcall(warnDay, [])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = (g_8.get("next") if g_8 is Dictionary else J.g(g_8, "next"))
				else: J.sk(L_GameData.S, "day", (g_8.get("next") if g_8 is Dictionary else J.g(g_8, "next")))
				var r_3 = J.fcall(bossRoom, [(g_8.get("gi") if g_8 is Dictionary else J.g(g_8, "gi"))])
				var e_3 = J.gi((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies")), 0.0)
				if e_3 is Dictionary: e_3["abilT"] = 1.0
				else: J.sk(e_3, "abilT", 1.0)
				var _t62 = L_GameGateRules.bossTurn(e_3)
				J.fcall(ok, [((e_3.get("charging") if e_3 is Dictionary else J.g(e_3, "charging")) if (_t62 is Array or _t62 is Dictionary or (_t62 and _t62 == _t62)) else _t62), "charges"])
				J.fcall(ok, [L_GameGateRules.chargeInfo(e_3), "the Charging banner applies"])
				if e_3 is Dictionary: e_3["hp"] = J.m_floor((J.n((e_3.get("maxHp") if e_3 is Dictionary else J.g(e_3, "maxHp"))) * 0.4))
				else: J.sk(e_3, "hp", J.m_floor((J.n((e_3.get("maxHp") if e_3 is Dictionary else J.g(e_3, "maxHp"))) * 0.4)))
				L_GamePhasesTown.checkPhase()
				J.fcall(ok, [(e_3.get("phase2") if e_3 is Dictionary else J.g(e_3, "phase2")), "second phase"])
				var _f63 = func(l_1 = null):
					return J.mc_test(_RE4, (l_1.get("m") if l_1 is Dictionary else J.g(l_1, "m")))
				J.fcall(ok, [J.mc_some((r_3.get("log") if r_3 is Dictionary else J.g(r_3, "log")), _f63), "its phase line"])
			return J.fcall(J.get_global("steps"), [["the boss room of the chosen gate holds the rival and followers, first visit only; other gates keep their master", _f50], ["telegraphs Royal Decree and enters a second phase at half HP", _f61]])
		J.fcall(test, ["Rival: the boss room of the chosen gate holds the rival and followers, first visit only; other gates keep their master (and 1 more)", _f49])
		var _f64 = func():
			var _f65 = func():
				J.fcall(meet, [40.0])
				var top = L_GamePhasesTown.topGate()
				var e_4 = L_GameRivalTrials.makeRival(0.0, 5.0)
				var st = L_GamePlayer.mobStats(top, (e_4.get("lvl") if e_4 is Dictionary else J.g(e_4, "lvl")), 1.0, 1.0, true, false)
				J.fcall(ok, [J.ge((e_4.get("lvl") if e_4 is Dictionary else J.g(e_4, "lvl")), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), L_GameRivalTrials.RIVAL_LV)), "at least your level +1"])
				J.fcall(ok, [J.ge((e_4.get("maxHp") if e_4 is Dictionary else J.g(e_4, "maxHp")), J.m_round((J.n((st.get("hp") if st is Dictionary else J.g(st, "hp"))) * J.n(L_GameRivalTrials.RIVAL_HP)))), "the hardest gate's strength"])
				J.fcall(eq, [(e_4.get("rankI") if e_4 is Dictionary else J.g(e_4, "rankI")), top])
				J.sk((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "step", 2.0)
				var e2 = L_GameRivalTrials.makeRival(0.0, 5.0)
				J.fcall(near, [J.div(J.n((e2.get("maxHp") if e2 is Dictionary else J.g(e2, "maxHp"))), J.n((e_4.get("maxHp") if e_4 is Dictionary else J.g(e_4, "maxHp")))), (1.0 + (2.0 * J.n(L_GameRivalTrials.RIVAL_STEP))), 0.01, "HP per win"])
				J.fcall(near, [J.div(J.n((e2.get("atk") if e2 is Dictionary else J.g(e2, "atk"))), J.n((e_4.get("atk") if e_4 is Dictionary else J.g(e_4, "atk")))), (1.0 + (2.0 * J.n(L_GameRivalTrials.RIVAL_STEP))), 0.05, "attack per win"])
				J.fcall(eq, [L_GameRivalTrials.rivalFollowers(), 3.0])
				J.sk((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "step", 9.0)
				J.fcall(eq, [L_GameRivalTrials.rivalFollowers(), (L_GameRivalTrials.RIVAL_FOLLOW[1] if L_GameRivalTrials.RIVAL_FOLLOW is Array and L_GameRivalTrials.RIVAL_FOLLOW.size() > 1 else J.gi(L_GameRivalTrials.RIVAL_FOLLOW, 1.0)), "at most 4 followers"])
			var _f66 = func():
				var g_9 = J.fcall(warnDay, [])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = (g_9.get("next") if g_9 is Dictionary else J.g(g_9, "next"))
				else: J.sk(L_GameData.S, "day", (g_9.get("next") if g_9 is Dictionary else J.g(g_9, "next")))
				if L_GameData.S is Dictionary: L_GameData.S["pages"] = 3.0
				else: J.sk(L_GameData.S, "pages", 3.0)
				if g_9 is Dictionary: g_9["page"] = 1.0
				else: J.sk(g_9, "page", 1.0)
				var r_4 = J.fcall(bossRoom, [(g_9.get("gi") if g_9 is Dictionary else J.g(g_9, "gi"))])
				var e_5 = J.gi((r_4.get("enemies") if r_4 is Dictionary else J.g(r_4, "enemies")), 0.0)
				J.fcall(fix, [0.5])
				var a_1 = J.call_static("Object", "assign", [{}, e_5])
				var b_2 = J.call_static("Object", "assign", [{}, e_5, {"rival": false}])
				var ra = {}
				var rb = {}
				L_GameSkillsMarket.killLoot(a_1, ra)
				L_GameSkillsMarket.killLoot(b_2, rb)
				J.fcall(near, [J.div(J.n(J.g(ra, "gold")), J.n(J.g(rb, "gold"))), L_GameRivalTrials.RIVAL_GOLD, 0.05, "gold x2"])
				if e_5 is Dictionary: e_5["hp"] = 0.0
				else: J.sk(e_5, "hp", 0.0)
				L_GameRuns.checkDeaths()
				J.fcall(eq, [(g_9.get("wins") if g_9 is Dictionary else J.g(g_9, "wins")), 1.0])
				J.fcall(eq, [(g_9.get("enc") if g_9 is Dictionary else J.g(g_9, "enc")), 1.0])
				J.fcall(eq, [(g_9.get("step") if g_9 is Dictionary else J.g(g_9, "step")), 1.0])
				J.fcall(eq, [L_GamePlayer.T_("rivalWins"), 1.0])
				J.fcall(eq, [(g_9.get("page") if g_9 is Dictionary else J.g(g_9, "page")), (-1.0), "the page is back"])
				var _f67 = func(u = null):
					var _f68 = func(x_7 = null):
						return J.eq((x_7.get("u") if x_7 is Dictionary else J.g(x_7, "u")), u)
					var it = J.mc_find((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f68)
					var _t69 = (J.eq(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "tier"), 4.0) if (it is Array or it is Dictionary or (it and it == it)) else it)
					return ((not J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq"))) if (_t69 is Array or _t69 is Dictionary or (_t69 and _t69 == _t69)) else _t69)
				J.fcall(ok, [J.mc_some((r_4.get("spoils") if r_4 is Dictionary else J.g(r_4, "spoils")), _f67), "a legendary, in the bag at once"])
				var _f70 = func(c_2 = null):
					return J.eq((c_2.get("base") if c_2 is Dictionary else J.g(c_2, "base")), L_GameRivalTrials.RIVAL_KIND)
				J.fcall(ok, [(not J.mc_some((r_4.get("corpses") if r_4 is Dictionary else J.g(r_4, "corpses")), _f70)), "no body"])
				J.fcall(ok, [J.ge((g_9.get("next") if g_9 is Dictionary else J.g(g_9, "next")), J.add(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (L_GameRivalTrials.RIVAL_GAP[0] if L_GameRivalTrials.RIVAL_GAP is Array and L_GameRivalTrials.RIVAL_GAP.size() > 0 else J.gi(L_GameRivalTrials.RIVAL_GAP, 0.0))), L_GameRivalTrials.RIVAL_PUSH)), "pushed back 7 days"])
				J.fcall(eq, [J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), L_GameRivalTrials.RIVAL_KIND), 1.0, "the bestiary counts the rival"])
				J.fcall(ok, [L_GameData.bossKind(L_GameRivalTrials.RIVAL_KIND), "mastery as a boss kind"])
				var _f71 = func(l_2 = null):
					return J.mc_test(_RE5, (l_2.get("m") if l_2 is Dictionary else J.g(l_2, "m")))
				J.fcall(ok, [J.mc_some((r_4.get("log") if r_4 is Dictionary else J.g(r_4, "log")), _f71), "their voice line"])
				J.fcall(ok, [J.mcall((L_GameFaithStory.STORY_BY.get("rival1") if L_GameFaithStory.STORY_BY is Dictionary else J.g(L_GameFaithStory.STORY_BY, "rival1")), "when", []), "first-win passage"])
				var _f72 = func(x_8 = null):
					if x_8 is Dictionary: x_8["hp"] = 0.0
					else: J.sk(x_8, "hp", 0.0)
					return 0.0
				J.mc_forEach((r_4.get("enemies") if r_4 is Dictionary else J.g(r_4, "enemies")), _f72)
				L_GameRuns.checkDeaths()
				L_GameRuns.roomWon()
				J.fcall(ok, [(r_4.get("cleared") if r_4 is Dictionary else J.g(r_4, "cleared")), "the gate counts as cleared"])
				J.fcall(invariants, ["won"])
				L_GameRuns.returnTown()
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "bes"
				else: J.sk(L_UiIcons.ui, "tab", "bes")
				J.fcall(ok, [J.mc_test(_RE6, J.fcall(renderAll, ["bestiary"])), "a bestiary row"])
			return J.fcall(J.get_global("steps"), [["never weaker than you, as strong as the hardest gate open, and a little stronger after every win", _f65], ["a win pays a legendary, gold like a secret master x2 not x4, returns a page and pushes the next challenge back", _f66]])
		J.fcall(test, ["Rival: never weaker than you, as strong as the hardest gate open, and a little stronger after every win (and 1 more)", _f64])
		var _f73 = func():
			var _f74 = func():
				var g_10 = [null]
				g_10[0] = J.fcall(warnDay, [])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = J.g(g_10[0], "next")
				else: J.sk(L_GameData.S, "day", J.g(g_10[0], "next"))
				if L_GameData.S is Dictionary: L_GameData.S["pages"] = 4.0
				else: J.sk(L_GameData.S, "pages", 4.0)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp", J.m_round((J.n(J.fcall(L_GameData.need, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")])) * 0.6)))
				var xp = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp")
				var _r_5 = J.fcall(bossRoom, [J.g(g_10[0], "gi")])
				L_GameRuns.defeat()
				J.fcall(eq, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "xp"), J.m_max_v([0.0, (J.n(xp) - J.m_round((J.n(J.fcall(L_GameData.need, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")])) * J.n((L_GameData.DIFF.get("deathXp") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "deathXp"))))))]), "the normal fall only"])
				J.fcall(eq, [J.g(g_10[0], "losses"), 1.0])
				J.fcall(eq, [J.g(g_10[0], "enc"), 1.0])
				J.fcall(ok, [(J.lt(J.g(g_10[0], "page"), 4.0) if J.t(J.ge(J.g(g_10[0], "page"), 0.0)) else J.ge(J.g(g_10[0], "page"), 0.0)), "a page is borrowed"])
				J.fcall(eq, [(L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 4.0, "nothing deleted"])
				J.fcall(ok, [J.mcall((L_GameFaithStory.STORY_BY.get("rivalL") if L_GameFaithStory.STORY_BY is Dictionary else J.g(L_GameFaithStory.STORY_BY, "rivalL")), "when", [])])
				var _f75 = func(n_2 = null):
					return J.mc_test(J.new_obj("RegExp", [(J.s(J.g(g_10[0], "name")) + " takes a torn page from your Ledger")]), (n_2.get("m") if n_2 is Dictionary else J.g(n_2, "m")))
				J.fcall(ok, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f75)])
				L_GameRuns.returnTown()
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "lore"
				else: J.sk(L_UiIcons.ui, "tab", "lore")
				J.fcall(ok, [J.mc_test(J.new_obj("RegExp", [("Borrowed by " + J.s(J.g(g_10[0], "name")))]), J.fcall(renderAll, ["lore"]))])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "rec"
				else: J.sk(L_UiIcons.ui, "tab", "rec")
				J.fcall(ok, [J.mc_test(_RE7, J.fcall(renderAll, ["rec"]))])
				J.sk_acc(L_GameData.S, "gold", 10000.0)
				J.sk(g_10[0], "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
				J.sk(g_10[0], "gi", 1.0)
				J.sk(g_10[0], "done", 0.0)
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 1.0, 1.0)
				_r_5 = J.fcall(bossRoom, [1.0])
				L_GameRuns.flee()
				J.fcall(eq, [J.g(g_10[0], "losses"), 2.0, "fleeing counts"])
				J.fcall(eq, [J.g(L_GameData.S, "gold"), (10000.0 - J.m_min_v([1000.0, L_GameRivalTrials.clearGold(1.0)])), "a page is already borrowed: gold instead, capped"])
				J.fcall(fresh, [])
				g_10[0] = J.fcall(warnDay, [])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = J.g(g_10[0], "next")
				else: J.sk(L_GameData.S, "day", J.g(g_10[0], "next"))
				if L_GameData.S is Dictionary: L_GameData.S["pages"] = 0.0
				else: J.sk(L_GameData.S, "pages", 0.0)
				J.sk_acc(L_GameData.S, "gold", 200.0)
				J.fcall(bossRoom, [J.g(g_10[0], "gi")])
				L_GameRuns.defeat()
				J.fcall(eq, [J.g(L_GameData.S, "gold"), 180.0, "no pages: 10% of the gold"])
				J.fcall(eq, [J.g(g_10[0], "page"), (-1.0)])
				J.fcall(invariants, ["lost"])
			var _f76 = func():
				var g_11 = J.fcall(meet, [])
				if g_11 is Dictionary: g_11["wins"] = 3.0
				else: J.sk(g_11, "wins", 3.0)
				if g_11 is Dictionary: g_11["losses"] = 2.0
				else: J.sk(g_11, "losses", 2.0)
				if g_11 is Dictionary: g_11["enc"] = 5.0
				else: J.sk(g_11, "enc", 5.0)
				if g_11 is Dictionary: g_11["step"] = 3.0
				else: J.sk(g_11, "step", 3.0)
				if g_11 is Dictionary: g_11["thefts"] = 4.0
				else: J.sk(g_11, "thefts", 4.0)
				var name_1 = (g_11.get("name") if g_11 is Dictionary else J.g(g_11, "name"))
				J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0, 1.0)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(ok, [L_GamePlayer.startNGP()])
				var n_3 = (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))
				J.fcall(eq, [(n_3.get("name") if n_3 is Dictionary else J.g(n_3, "name")), name_1])
				J.fcall(eq, [J.mc_join([(n_3.get("wins") if n_3 is Dictionary else J.g(n_3, "wins")), (n_3.get("losses") if n_3 is Dictionary else J.g(n_3, "losses")), (n_3.get("enc") if n_3 is Dictionary else J.g(n_3, "enc")), (n_3.get("thefts") if n_3 is Dictionary else J.g(n_3, "thefts"))]), "3,2,5,4"])
				J.fcall(eq, [(n_3.get("step") if n_3 is Dictionary else J.g(n_3, "step")), 0.0])
				J.fcall(eq, [(n_3.get("next") if n_3 is Dictionary else J.g(n_3, "next")), 0.0])
				J.fcall(eq, [(n_3.get("steal") if n_3 is Dictionary else J.g(n_3, "steal")), 0.0])
				J.fcall(eq, [(n_3.get("gi") if n_3 is Dictionary else J.g(n_3, "gi")), (-1.0)])
				J.fcall(ok, [(not J.t(J.fcall(L_GameRivalTrials.rivalOpen, []))), "needs three clears again (met before)"])
				if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
				else: J.sk(L_GameData.S, "notices", [])
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0})
				L_GameRivalTrials.rivalTick()
				var _f77 = func(x_9 = null):
					return J.mc_test(_RE8, (x_9.get("m") if x_9 is Dictionary else J.g(x_9, "m")))
				J.fcall(ok, [(not J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f77)), "no second introduction"])
				J.fcall(ok, [J.gt((n_3.get("next") if n_3 is Dictionary else J.g(n_3, "next")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "scheduled again"])
			return J.fcall(J.get_global("steps"), [["a loss costs only the normal fall, borrows a page (shown on the Lore page) that comes back at the next win, or a little gold", _f74], ["New Game+ keeps the name and the record, resets strength and dates; no new intro until three clears again", _f76]])
		J.fcall(test, ["Rival: a loss costs only the normal fall, borrows a page (shown on the Lore page) that comes back at the next win, or a little gold (and 1 more)", _f73])
		var _f78 = func():
			var g_12 = J.fcall(meet, [])
			if g_12 is Dictionary: g_12["enc"] = 2.0
			else: J.sk(g_12, "enc", 2.0)
			if g_12 is Dictionary: g_12["wins"] = 1.0
			else: J.sk(g_12, "wins", 1.0)
			if g_12 is Dictionary: g_12["losses"] = 1.0
			else: J.sk(g_12, "losses", 1.0)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "rec"
			else: J.sk(L_UiIcons.ui, "tab", "rec")
			var h_2 = J.fcall(renderAll, ["rec"])
			var _t79 = J.mc_test(_RE9, h_2)
			var _t80 = (J.mc_includes(h_2, (g_12.get("name") if g_12 is Dictionary else J.g(g_12, "name"))) if (_t79 is Array or _t79 is Dictionary or (_t79 and _t79 == _t79)) else _t79)
			var _t81 = (J.mc_test(_RE10, h_2) if (_t80 is Array or _t80 is Dictionary or (_t80 and _t80 == _t80)) else _t80)
			var _t82 = (J.mc_test(_RE11, h_2) if (_t81 is Array or _t81 is Dictionary or (_t81 and _t81 == _t81)) else _t81)
			J.fcall(ok, [(J.mc_test(_RE12, h_2) if (_t82 is Array or _t82 is Dictionary or (_t82 and _t82 == _t82)) else _t82)])
			var c_3 = J.fcall(cdx, ["rival"])
			var _t83 = J.mc_test(_RE13, c_3)
			var _t84 = (J.mc_test(_RE14, c_3) if (_t83 is Array or _t83 is Dictionary or (_t83 and _t83 == _t83)) else _t83)
			var _t85 = (J.mc_test(_RE15, c_3) if (_t84 is Array or _t84 is Dictionary or (_t84 and _t84 == _t84)) else _t84)
			J.fcall(ok, [(J.mc_test(_RE16, c_3) if (_t85 is Array or _t85 is Dictionary or (_t85 and _t85 == _t85)) else _t85)])
			var _f86 = func(x_10 = null):
				return J.eq((x_10[0] if x_10 is Array and x_10.size() > 0 else J.gi(x_10, 0.0)), "The Rival")
			J.fcall(ok, [J.gi(J.mc_find(L_UiPanels.HELP_LATER(), _f86), 2.0)])
			for s in J.iter([(("A rival necromancer, " + J.s((g_12.get("name") if g_12 is Dictionary else J.g(g_12, "name")))) + ", has opened a ledger of their own. They will take bodies from your gates, and some days they will wait for you in one."), ("Taken by " + J.s((g_12.get("name") if g_12 is Dictionary else J.g(g_12, "name")))), (J.s((g_12.get("name") if g_12 is Dictionary else J.g(g_12, "name"))) + " waits today in the Rat Warren."), ("3. Borrowed by " + J.s((g_12.get("name") if g_12 is Dictionary else J.g(g_12, "name")))), (J.s((g_12.get("name") if g_12 is Dictionary else J.g(g_12, "name"))) + " takes 40 gold from your purse."), "Your wins", "Next challenge", (L_GameRivalTrials.RIVAL_LINES.get("win") if L_GameRivalTrials.RIVAL_LINES is Dictionary else J.g(L_GameRivalTrials.RIVAL_LINES, "win")), (L_GameRivalTrials.RIVAL_LINES.get("hi") if L_GameRivalTrials.RIVAL_LINES is Dictionary else J.g(L_GameRivalTrials.RIVAL_LINES, "hi"))]):
				J.fcall(ok, [(not J.eq(L_UiView.trText(s), s)), ("Turkish for: " + J.s(s))])
				pass
			J.fcall(ok, [J.mc_includes(L_UiView.trText((("A rival necromancer, " + J.s((g_12.get("name") if g_12 is Dictionary else J.g(g_12, "name")))) + ", has opened a ledger of their own. They will take bodies from your gates, and some days they will wait for you in one.")), (g_12.get("name") if g_12 is Dictionary else J.g(g_12, "name"))), "the name stays English"])
			J.fcall(fresh, [])
			J.fcall(setLvl, [25.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0}}
			else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0}})
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 5.0)
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Grave Beetle", 5.0)
			J.fcall(seed_, [77.0])
			L_GameRuns.startRun(1.0)
			var _f87 = func(e_6 = null):
				return [(e_6.get("base") if e_6 is Dictionary else J.g(e_6, "base")), (e_6.get("hp") if e_6 is Dictionary else J.g(e_6, "hp"))]
			var a_2 = J.call_static("JSON", "stringify", [J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f87)])
			J.fcall(fresh, [])
			J.fcall(meet, [25.0])
			J.fcall(seed_, [77.0])
			L_GameRuns.startRun(1.0)
			var _f88 = func(e_7 = null):
				return [(e_7.get("base") if e_7 is Dictionary else J.g(e_7, "base")), (e_7.get("hp") if e_7 is Dictionary else J.g(e_7, "hp"))]
			J.fcall(eq, [J.call_static("JSON", "stringify", [J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f88)]), a_2, "a met rival changes nothing on an ordinary day"])
		J.fcall(test, ["Rival: Records card, Codex page, How to play line, Turkish; seeded systems and other runs are untouched", _f78])
	J.fcall(_f1, [])
	var _f89 = func():
		var _d90 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d90.get("test") if _d90 is Dictionary else J.g(_d90, "test"))
		var ok_1 = (_d90.get("ok") if _d90 is Dictionary else J.g(_d90, "ok"))
		var eq_1 = (_d90.get("eq") if _d90 is Dictionary else J.g(_d90, "eq"))
		var fix_1 = (_d90.get("fix") if _d90 is Dictionary else J.g(_d90, "fix"))
		var fresh_1 = (_d90.get("fresh") if _d90 is Dictionary else J.g(_d90, "fresh"))
		var setLvl_1 = (_d90.get("setLvl") if _d90 is Dictionary else J.g(_d90, "setLvl"))
		var foe_1 = (_d90.get("foe") if _d90 is Dictionary else J.g(_d90, "foe"))
		var arena_1 = (_d90.get("arena") if _d90 is Dictionary else J.g(_d90, "arena"))
		var corpse_1 = (_d90.get("corpse") if _d90 is Dictionary else J.g(_d90, "corpse"))
		var mkMinion_1 = (_d90.get("mkMinion") if _d90 is Dictionary else J.g(_d90, "mkMinion"))
		var renderAll_1 = (_d90.get("renderAll") if _d90 is Dictionary else J.g(_d90, "renderAll"))
		var cdx_1 = (_d90.get("cdx") if _d90 is Dictionary else J.g(_d90, "cdx"))
		var invariants_1 = (_d90.get("invariants") if _d90 is Dictionary else J.g(_d90, "invariants"))
		var canon_1 = (_d90.get("canon") if _d90 is Dictionary else J.g(_d90, "canon"))
		var _f91 = func():
			J.fcall(setLvl_1, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0})
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 5.0)
			L_GameRivalTrials.rivalTick()
			return (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))
		var meet_1 = _f91
		var steal = [null]
		var _f92 = func(body = null, di_1 = null):
			var g_13 = (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))
			if g_13 is Dictionary: g_13["steal"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(g_13, "steal", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 0.0, "dead": true}])], (di_1 if (di_1 is Array or di_1 is Dictionary or (di_1 and di_1 == di_1)) else 0.0)])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 1.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [body, J.fcall(corpse_1, [{"lvl": 1.0}])])
			J.fcall(fix_1, [0.99])
			L_GameRuns.roomWon()
			return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		steal[0] = _f92
		var _f93 = func(di_2 = null):
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startRun(di_2)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0))
			L_GameRuns.spawnRoom()
			return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		var bossRoom_1 = _f93
		var _f94 = func():
			var g_14 = (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))
			if g_14 is Dictionary: g_14["next"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(g_14, "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if g_14 is Dictionary: g_14["gi"] = 1.0
			else: J.sk(g_14, "gi", 1.0)
			if g_14 is Dictionary: g_14["done"] = 0.0
			else: J.sk(g_14, "done", 0.0)
			return J.fcall(bossRoom_1, [1.0])
		var challenge = _f94
		var _f95 = func(di_3 = null, i_1 = null):
			var _f96 = func(m_3 = null):
				return (not J.eq((m_3[1] if m_3 is Array and m_3.size() > 1 else J.gi(m_3, 1.0)), "mender"))
			var _t97 = J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, di_3), "mobs"), _f96)
			return (_t97 if (_t97 is Array or _t97 is Dictionary or (_t97 and _t97 == _t97)) else J.gi(J.g(J.gi(L_GameData.DUNGEONS, di_3), "mobs"), (i_1 if (i_1 is Array or i_1 is Dictionary or (i_1 and i_1 == i_1)) else 0.0)))
		var mob = _f95
		var _f98 = func(di_4 = null, o_2 = null):
			var m_4 = J.fcall(mob, [di_4])
			return J.call_static("Object", "assign", [{"base": (m_4[0] if m_4 is Array and m_4.size() > 0 else J.gi(m_4, 0.0)), "name": (m_4[0] if m_4 is Array and m_4.size() > 0 else J.gi(m_4, 0.0)), "role": (m_4[1] if m_4 is Array and m_4.size() > 1 else J.gi(m_4, 1.0)), "rankI": di_4, "hf": (m_4[2] if m_4 is Array and m_4.size() > 2 else J.gi(m_4, 2.0)), "af": (m_4[3] if m_4 is Array and m_4.size() > 3 else J.gi(m_4, 3.0)), "elite": false, "di": di_4, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, (o_2 if (o_2 is Array or o_2 is Dictionary or (o_2 and o_2 == o_2)) else {})])
		var rec = _f98
		var _f99 = func():
			J.fcall(fresh_1, [])
			var g_15 = J.fcall(meet_1, [])
			var m_5 = J.fcall(mob, [0.0])
			var r_6 = J.fcall(steal[0], [J.fcall(corpse_1, [{"base": (m_5[0] if m_5 is Array and m_5.size() > 0 else J.gi(m_5, 0.0)), "name": ("Elite " + J.s((m_5[0] if m_5 is Array and m_5.size() > 0 else J.gi(m_5, 0.0)))), "role": (m_5[1] if m_5 is Array and m_5.size() > 1 else J.gi(m_5, 1.0)), "hf": (m_5[2] if m_5 is Array and m_5.size() > 2 else J.gi(m_5, 2.0)), "af": (m_5[3] if m_5 is Array and m_5.size() > 3 else J.gi(m_5, 3.0)), "elite": true, "aff": ["plague"], "cd": "preserved", "lvl": 9.0}]), 0.0])
			J.fcall(eq_1, [J.length_((g_15.get("stash") if g_15 is Dictionary else J.g(g_15, "stash"))), 1.0])
			var b_3 = J.gi((g_15.get("stash") if g_15 is Dictionary else J.g(g_15, "stash")), 0.0)
			J.fcall(eq_1, [(b_3.get("base") if b_3 is Dictionary else J.g(b_3, "base")), (m_5[0] if m_5 is Array and m_5.size() > 0 else J.gi(m_5, 0.0))])
			J.fcall(eq_1, [(b_3.get("name") if b_3 is Dictionary else J.g(b_3, "name")), ("Elite " + J.s((m_5[0] if m_5 is Array and m_5.size() > 0 else J.gi(m_5, 0.0))))])
			J.fcall(ok_1, [(b_3.get("elite") if b_3 is Dictionary else J.g(b_3, "elite"))])
			J.fcall(eq_1, [J.s((b_3.get("aff") if b_3 is Dictionary else J.g(b_3, "aff"))), "plague"])
			J.fcall(eq_1, [(b_3.get("cd") if b_3 is Dictionary else J.g(b_3, "cd")), "preserved"])
			J.fcall(eq_1, [(b_3.get("di") if b_3 is Dictionary else J.g(b_3, "di")), 0.0])
			J.fcall(eq_1, [(b_3.get("day") if b_3 is Dictionary else J.g(b_3, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			J.fcall(ok_1, [((not J.has_key(b_3, "id")) if J.t((not J.has_key(b_3, "lvl"))) else (not J.has_key(b_3, "lvl"))), "compact"])
			var _f100 = func(e_8 = null):
				return J.mc_test(_RE17, (e_8.get("m") if e_8 is Dictionary else J.g(e_8, "m")))
			J.fcall(ok_1, [J.mc_some((r_6.get("events") if r_6 is Dictionary else J.g(r_6, "events")), _f100)])
			var i_2 = 0.0
			var _first101 = true
			while true:
				if not _first101:
					i_2 = J.n(i_2) + 1.0
					pass
				_first101 = false
				if not (J.lt(i_2, 7.0)):
					break
				J.mc_push((g_15.get("stash") if g_15 is Dictionary else J.g(g_15, "stash")), J.fcall(rec, [0.0, {"name": ("N" + J.s(i_2))}]))
				pass
			J.fcall(steal[0], [J.fcall(corpse_1, [{"base": (m_5[0] if m_5 is Array and m_5.size() > 0 else J.gi(m_5, 0.0)), "name": "Last", "lvl": 9.0}]), 0.0])
			J.fcall(eq_1, [J.length_((g_15.get("stash") if g_15 is Dictionary else J.g(g_15, "stash"))), L_GameRivalTrials.RIVAL_STASH])
			J.fcall(eq_1, [J.g(J.gi((g_15.get("stash") if g_15 is Dictionary else J.g(g_15, "stash")), (J.n(L_GameRivalTrials.RIVAL_STASH) - 1.0)), "name"), "Last", "the newest kept, the oldest dropped"])
		J.fcall(test_1, ["Rival bodies: a theft keeps a compact record (condition, affixes, gate, day), at most 6, and says so", _f99])
		var _f102 = func():
			J.fcall(fresh_1, [])
			var g_16 = J.fcall(meet_1, [])
			if g_16 is Dictionary: g_16["step"] = 2.0
			else: J.sk(g_16, "step", 2.0)
			if g_16 is Dictionary: g_16["stash"] = [J.fcall(rec, [0.0, {"name": "Far"}]), J.fcall(rec, [1.0, {"name": "Here A", "cd": "preserved"}]), J.fcall(rec, [2.0, {"name": "Far2"}]), J.fcall(rec, [1.0, {"name": "Here B", "elite": true, "aff": ["shielded", "plague"]}])]
			else: J.sk(g_16, "stash", [J.fcall(rec, [0.0, {"name": "Far"}]), J.fcall(rec, [1.0, {"name": "Here A", "cd": "preserved"}]), J.fcall(rec, [2.0, {"name": "Far2"}]), J.fcall(rec, [1.0, {"name": "Here B", "elite": true, "aff": ["shielded", "plague"]}])])
			var r_7 = J.fcall(challenge, [])
			var riv = J.gi((r_7.get("enemies") if r_7 is Dictionary else J.g(r_7, "enemies")), 0.0)
			var f_1 = J.mc_slice((r_7.get("enemies") if r_7 is Dictionary else J.g(r_7, "enemies")), 1.0)
			J.fcall(ok_1, [(riv.get("rival") if riv is Dictionary else J.g(riv, "rival"))])
			J.fcall(eq_1, [(float(f_1.size()) if f_1 is Array else J.length_(f_1)), 3.0])
			var _f103 = func(x_11 = null):
				return (x_11.get("stash") if x_11 is Dictionary else J.g(x_11, "stash"))
			var st_1 = J.mc_filter(f_1, _f103)
			J.fcall(eq_1, [(float(st_1.size()) if st_1 is Array else J.length_(st_1)), 3.0, "all places from the stash"])
			var _t104 = J.mc_startsWith(J.g((st_1[0] if st_1 is Array and st_1.size() > 0 else J.gi(st_1, 0.0)), "name"), "Here")
			J.fcall(ok_1, [(J.mc_startsWith(J.g((st_1[1] if st_1 is Array and st_1.size() > 1 else J.gi(st_1, 1.0)), "name"), "Here") if (_t104 is Array or _t104 is Dictionary or (_t104 and _t104 == _t104)) else _t104), "this gate first"])
			J.fcall(eq_1, [J.g((st_1[2] if st_1 is Array and st_1.size() > 2 else J.gi(st_1, 2.0)), "name"), "Far2", "then the newest from elsewhere"])
			var _f105 = func(x_12 = null):
				return J.eq((x_12.get("name") if x_12 is Dictionary else J.g(x_12, "name")), "Here B")
			var B = J.mc_find(st_1, _f105)
			var _t106 = (J.eq(J.s((B.get("aff") if B is Dictionary else J.g(B, "aff"))), "shielded,plague") if J.t((B.get("elite") if B is Dictionary else J.g(B, "elite"))) else (B.get("elite") if B is Dictionary else J.g(B, "elite")))
			J.fcall(ok_1, [(J.gt((B.get("shield") if B is Dictionary else J.g(B, "shield")), 0.0) if (_t106 is Array or _t106 is Dictionary or (_t106 and _t106 == _t106)) else _t106), "elite and its affixes"])
			var _f107 = func(x_13 = null):
				return ((x_13.get("follower") if x_13 is Dictionary else J.g(x_13, "follower")) if J.t(J.eq((x_13.get("lvl") if x_13 is Dictionary else J.g(x_13, "lvl")), (riv.get("lvl") if riv is Dictionary else J.g(riv, "lvl")))) else J.eq((x_13.get("lvl") if x_13 is Dictionary else J.g(x_13, "lvl")), (riv.get("lvl") if riv is Dictionary else J.g(riv, "lvl"))))
			J.fcall(ok_1, [J.mc_every(f_1, _f107)])
			var _f108 = func(x_14 = null):
				return J.eq((x_14.get("name") if x_14 is Dictionary else J.g(x_14, "name")), "Here A")
			var A_ = J.mc_find(st_1, _f108)
			J.fcall(eq_1, [(A_.get("scd") if A_ is Dictionary else J.g(A_, "scd")), "preserved"])
			J.fcall(ok_1, [((not J.t((A_.get("traits") if A_ is Dictionary else J.g(A_, "traits")))) if J.t((not J.t((A_.get("cd") if A_ is Dictionary else J.g(A_, "cd"))))) else (not J.t((A_.get("cd") if A_ is Dictionary else J.g(A_, "cd"))))), "no trait on the foe side"])
			J.fcall(ok_1, [J.mc_test(_RE18, J.fcall(renderAll_1, ["battle"])), "the condition on its card"])
			var t0 = J.call_static("JSON", "stringify", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))])
			J.fcall(fix_1, [0.0])
			if r_7 is Dictionary: r_7["loot"] = []
			else: J.sk(r_7, "loot", [])
			if r_7 is Dictionary: r_7["troph"] = {}
			else: J.sk(r_7, "troph", {})
			if A_ is Dictionary: A_["hp"] = 0.0
			else: J.sk(A_, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(eq_1, [J.length_((r_7.get("loot") if r_7 is Dictionary else J.g(r_7, "loot"))), 0.0, "no gear"])
			J.fcall(ok_1, [(not J.t(J.length_(J.call_static("Object", "keys", [((r_7.get("troph") if r_7 is Dictionary else J.g(r_7, "troph")) if J.t((r_7.get("troph") if r_7 is Dictionary else J.g(r_7, "troph"))) else {})])))), "no trophies"])
			J.fcall(invariants_1, ["stash room"])
			J.fcall(eq_1, [J.call_static("JSON", "stringify", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))]), t0])
		J.fcall(test_1, ["Rival bodies: challenge followers rise from the stash, this gate first, elites keep affixes, a condition label, no gear or trophies", _f102])
		var _f109 = func():
			J.fcall(fresh_1, [])
			var g_17 = J.fcall(meet_1, [])
			if g_17 is Dictionary: g_17["step"] = 2.0
			else: J.sk(g_17, "step", 2.0)
			if g_17 is Dictionary: g_17["stash"] = [J.fcall(rec, [1.0, {"name": "Here A", "cd": "charred"}]), J.fcall(rec, [1.0, {"name": "Here B", "elite": true, "aff": ["vampiric"]}]), J.fcall(rec, [1.0, {"name": "Here C"}])]
			else: J.sk(g_17, "stash", [J.fcall(rec, [1.0, {"name": "Here A", "cd": "charred"}]), J.fcall(rec, [1.0, {"name": "Here B", "elite": true, "aff": ["vampiric"]}]), J.fcall(rec, [1.0, {"name": "Here C"}])])
			var r_8 = J.fcall(challenge, [])
			var _f110 = func(x_15 = null):
				return J.eq((x_15.get("name") if x_15 is Dictionary else J.g(x_15, "name")), "Here A")
			var A__1 = J.mc_find((r_8.get("enemies") if r_8 is Dictionary else J.g(r_8, "enemies")), _f110)
			var _f111 = func(x_16 = null):
				return J.eq((x_16.get("name") if x_16 is Dictionary else J.g(x_16, "name")), "Here B")
			var B_1 = J.mc_find((r_8.get("enemies") if r_8 is Dictionary else J.g(r_8, "enemies")), _f111)
			if A__1 is Dictionary: A__1["stun"] = 2.0
			else: J.sk(A__1, "stun", 2.0)
			if A__1 is Dictionary: A__1["hp"] = 0.0
			else: J.sk(A__1, "hp", 0.0)
			if A__1 is Dictionary: A__1["cd"] = "preserved"
			else: J.sk(A__1, "cd", "preserved")
			L_GameRuns.checkDeaths()
			var _f112 = func(x_17 = null):
				return J.eq((x_17.get("name") if x_17 is Dictionary else J.g(x_17, "name")), "Here A")
			var c_4 = J.mc_find((r_8.get("corpses") if r_8 is Dictionary else J.g(r_8, "corpses")), _f112)
			J.fcall(eq_1, [(c_4.get("cd") if c_4 is Dictionary else J.g(c_4, "cd")), "charred", "the condition it was stolen with"])
			J.fcall(eq_1, [J.length_((g_17.get("stash") if g_17 is Dictionary else J.g(g_17, "stash"))), 2.0])
			var _f113 = func(b_4 = null):
				return J.eq((b_4.get("name") if b_4 is Dictionary else J.g(b_4, "name")), "Here A")
			J.fcall(ok_1, [(not J.mc_some((g_17.get("stash") if g_17 is Dictionary else J.g(g_17, "stash")), _f113)), "gone from the stash at once"])
			if B_1 is Dictionary: B_1["hp"] = 0.0
			else: J.sk(B_1, "hp", 0.0)
			if B_1 is Dictionary: B_1["cd"] = "mangled"
			else: J.sk(B_1, "cd", "mangled")
			L_GameRuns.checkDeaths()
			var _f114 = func(x_18 = null):
				return J.eq((x_18.get("name") if x_18 is Dictionary else J.g(x_18, "name")), "Here B")
			c_4 = J.mc_find((r_8.get("corpses") if r_8 is Dictionary else J.g(r_8, "corpses")), _f114)
			J.fcall(ok_1, [(not J.has_key(c_4, "cd")), "no condition stays none"])
			J.fcall(ok_1, [(J.eq(J.s((c_4.get("aff") if c_4 is Dictionary else J.g(c_4, "aff"))), "vampiric") if J.t((c_4.get("elite") if c_4 is Dictionary else J.g(c_4, "elite"))) else (c_4.get("elite") if c_4 is Dictionary else J.g(c_4, "elite"))), "the elite keeps its affix"])
			J.fcall(eq_1, [J.length_((g_17.get("stash") if g_17 is Dictionary else J.g(g_17, "stash"))), 1.0])
			L_GameRuns.defeat()
			J.fcall(eq_1, [J.length_((g_17.get("stash") if g_17 is Dictionary else J.g(g_17, "stash"))), 1.0, "losing keeps the bodies"])
			J.fcall(eq_1, [J.g(J.gi((g_17.get("stash") if g_17 is Dictionary else J.g(g_17, "stash")), 0.0), "name"), "Here C"])
		J.fcall(test_1, ["Rival bodies: a killed stash follower leaves its original condition and leaves the stash; a loss keeps the rest", _f109])
		var _f115 = func():
			J.fcall(fresh_1, [])
			var g_18 = J.fcall(meet_1, [])
			var m_6 = J.fcall(mob, [1.0])
			var _f116 = func(_u = null, i_3 = null):
				return {"base": (m_6[0] if m_6 is Array and m_6.size() > 0 else J.gi(m_6, 0.0)), "name": ("S" + J.s(i_3)), "di": 1.0, "cd": "rot"}
			var bad_1 = L_GamePlayer.normalizeSave(J.call_static("Object", "assign", [J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]), {"rival": J.call_static("Object", "assign", [{}, g_18, {"stash": J.concat_all([[{"base": "Nobody"}, 5.0, {"base": (m_6[0] if m_6 is Array and m_6.size() > 0 else J.gi(m_6, 0.0)), "di": 99.0, "rankI": 1.0, "cd": "zzz", "aff": ["vampiric", "bad"], "elite": 1.0, "day": "x"}], J.to_array(J.call_static("Array", "from", [{"length": 8.0}, _f116]))])}])}]))
			J.fcall(eq_1, [J.length_(J.g((bad_1.get("rival") if bad_1 is Dictionary else J.g(bad_1, "rival")), "stash")), L_GameRivalTrials.RIVAL_STASH])
			J.fcall(eq_1, [J.g(J.gi(J.g((bad_1.get("rival") if bad_1 is Dictionary else J.g(bad_1, "rival")), "stash"), (J.n(L_GameRivalTrials.RIVAL_STASH) - 1.0)), "name"), "S7"])
			var _f117 = func(b_5 = null):
				var _t118 = (J.eq((b_5.get("role") if b_5 is Dictionary else J.g(b_5, "role")), (m_6[1] if m_6 is Array and m_6.size() > 1 else J.gi(m_6, 1.0))) if J.t(J.eq((b_5.get("base") if b_5 is Dictionary else J.g(b_5, "base")), (m_6[0] if m_6 is Array and m_6.size() > 0 else J.gi(m_6, 0.0)))) else J.eq((b_5.get("base") if b_5 is Dictionary else J.g(b_5, "base")), (m_6[0] if m_6 is Array and m_6.size() > 0 else J.gi(m_6, 0.0))))
				return (J.gi(L_GameData.RK, (b_5.get("di") if b_5 is Dictionary else J.g(b_5, "di"))) if (_t118 is Array or _t118 is Dictionary or (_t118 and _t118 == _t118)) else _t118)
			J.fcall(ok_1, [J.mc_every(J.g((bad_1.get("rival") if bad_1 is Dictionary else J.g(bad_1, "rival")), "stash"), _f117)])
			var one = J.gi(J.g(J.g(L_GamePlayer.normalizeSave(J.call_static("Object", "assign", [J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]), {"rival": J.call_static("Object", "assign", [{}, g_18, {"stash": [{"base": (m_6[0] if m_6 is Array and m_6.size() > 0 else J.gi(m_6, 0.0)), "di": 99.0, "rankI": 1.0, "cd": "zzz", "aff": ["vampiric", "bad"], "elite": 1.0}]}])}])), "rival"), "stash"), 0.0)
			J.fcall(eq_1, [(one.get("di") if one is Dictionary else J.g(one, "di")), 1.0])
			J.fcall(ok_1, [(not J.has_key(one, "cd"))])
			J.fcall(eq_1, [J.s((one.get("aff") if one is Dictionary else J.g(one, "aff"))), "vampiric"])
			J.fcall(eq_1, [(one.get("elite") if one is Dictionary else J.g(one, "elite")), true])
			J.fcall(eq_1, [(one.get("day") if one is Dictionary else J.g(one, "day")), 0.0])
			var old_1 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.del((old_1.get("rival") if old_1 is Dictionary else J.g(old_1, "rival")), "stash")
			J.fcall(eq_1, [J.fcall(canon_1, [J.g(J.g(L_GamePlayer.normalizeSave(old_1), "rival"), "stash")]), "[]", "an old save gets an empty stash"])
			if g_18 is Dictionary: g_18["stash"] = [J.fcall(rec, [1.0, {"name": "Grim Hound", "cd": "preserved"}])]
			else: J.sk(g_18, "stash", [J.fcall(rec, [1.0, {"name": "Grim Hound", "cd": "preserved"}])])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "rec"
			else: J.sk(L_UiIcons.ui, "tab", "rec")
			var h_3 = J.fcall(renderAll_1, ["rec"])
			var _t119 = J.mc_test(_RE19, h_3)
			var _t120 = (J.mc_test(_RE20, h_3) if (_t119 is Array or _t119 is Dictionary or (_t119 and _t119 == _t119)) else _t119)
			J.fcall(ok_1, [(J.mc_includes(h_3, (J.s(J.g((L_GameData.DUNGEONS[1] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 1 else J.gi(L_GameData.DUNGEONS, 1.0)), "name")) + " &middot; Preserved")) if (_t120 is Array or _t120 is Dictionary or (_t120 and _t120 == _t120)) else _t120)])
			J.fcall(ok_1, [J.mc_test(_RE21, J.fcall(cdx_1, ["rival"]))])
			for s_1 in J.iter([(J.s((g_18.get("name") if g_18 is Dictionary else J.g(g_18, "name"))) + " was here before you: the body of Grim Hound is taken. It will raise them against you."), "Bodies it holds", "Bodies they steal stand with them at their next challenge.", "A body the rival stole. Frozen when it died."]):
				var _t121 = (not J.eq(L_UiView.trText(s_1), s_1))
				J.fcall(ok_1, [((not J.mc_test(_RE22, L_UiView.trText(s_1))) if (_t121 is Array or _t121 is Dictionary or (_t121 and _t121 == _t121)) else _t121), ("Turkish for: " + J.s(s_1))])
				pass
			J.fcall(ok_1, [J.mc_includes(L_UiView.trText((J.s((g_18.get("name") if g_18 is Dictionary else J.g(g_18, "name"))) + " was here before you: the body of Grim Hound is taken. It will raise them against you.")), "Grim Hound"), "names stay English"])
		J.fcall(test_1, ["Rival bodies: save repair, record page, Codex and Turkish", _f115])
		var _f122 = func():
			J.fcall(fresh_1, [])
			var g_19 = J.fcall(meet_1, [])
			var D_ = J.g((L_GameData.DUNGEONS[0] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 0 else J.gi(L_GameData.DUNGEONS, 0.0)), "mobs")
			var a_3 = (D_[0] if D_ is Array and D_.size() > 0 else J.gi(D_, 0.0))
			var _f123 = func(m_7 = null):
				return (not J.eq((m_7[1] if m_7 is Array and m_7.size() > 1 else J.gi(m_7, 1.0)), (a_3[1] if a_3 is Array and a_3.size() > 1 else J.gi(a_3, 1.0))))
			var b_6 = J.mc_find(D_, _f123)
			if L_GameData.S is Dictionary: L_GameData.S["army"] = [J.fcall(mkMinion_1, [{"role": (b_6[1] if b_6 is Array and b_6.size() > 1 else J.gi(b_6, 1.0))}]), J.fcall(mkMinion_1, [{"role": (b_6[1] if b_6 is Array and b_6.size() > 1 else J.gi(b_6, 1.0))}]), J.fcall(mkMinion_1, [{"role": (a_3[1] if a_3 is Array and a_3.size() > 1 else J.gi(a_3, 1.0))}])]
			else: J.sk(L_GameData.S, "army", [J.fcall(mkMinion_1, [{"role": (b_6[1] if b_6 is Array and b_6.size() > 1 else J.gi(b_6, 1.0))}]), J.fcall(mkMinion_1, [{"role": (b_6[1] if b_6 is Array and b_6.size() > 1 else J.gi(b_6, 1.0))}]), J.fcall(mkMinion_1, [{"role": (a_3[1] if a_3 is Array and a_3.size() > 1 else J.gi(a_3, 1.0))}])])
			J.fcall(eq_1, [L_GameRivalTrials.rivalWant(), (b_6[1] if b_6 is Array and b_6.size() > 1 else J.gi(b_6, 1.0)), "the most minions"])
			var big = J.fcall(corpse_1, [{"base": (a_3[0] if a_3 is Array and a_3.size() > 0 else J.gi(a_3, 0.0)), "name": "Big", "role": (a_3[1] if a_3 is Array and a_3.size() > 1 else J.gi(a_3, 1.0)), "elite": true, "lvl": 9.0}])
			var mine = J.fcall(corpse_1, [{"base": (b_6[0] if b_6 is Array and b_6.size() > 0 else J.gi(b_6, 0.0)), "name": "Mine", "role": (b_6[1] if b_6 is Array and b_6.size() > 1 else J.gi(b_6, 1.0)), "lvl": 2.0}])
			if g_19 is Dictionary: g_19["steal"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(g_19, "steal", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 0.0, "dead": true}])], 0.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", 1.0)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", [big, mine])
			L_GameRivalTrials.rivalTheft((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			J.fcall(ok_1, [((not J.eq((big.get("result") if big is Dictionary else J.g(big, "result")), "taken")) if J.t(J.eq((mine.get("result") if mine is Dictionary else J.g(mine, "result")), "taken")) else J.eq((mine.get("result") if mine is Dictionary else J.g(mine, "result")), "taken")), "the leaned-on role over a richer body"])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			J.fcall(eq_1, [L_GameRivalTrials.rivalWant(), null])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = [J.fcall(mkMinion_1, [{"role": (a_3[1] if a_3 is Array and a_3.size() > 1 else J.gi(a_3, 1.0)), "lvl": 9.0}]), J.fcall(mkMinion_1, [{"role": (b_6[1] if b_6 is Array and b_6.size() > 1 else J.gi(b_6, 1.0)), "lvl": 2.0}])]
			else: J.sk(L_GameData.S, "army", [J.fcall(mkMinion_1, [{"role": (a_3[1] if a_3 is Array and a_3.size() > 1 else J.gi(a_3, 1.0)), "lvl": 9.0}]), J.fcall(mkMinion_1, [{"role": (b_6[1] if b_6 is Array and b_6.size() > 1 else J.gi(b_6, 1.0)), "lvl": 2.0}])])
			J.fcall(eq_1, [L_GameRivalTrials.rivalWant(), (a_3[1] if a_3 is Array and a_3.size() > 1 else J.gi(a_3, 1.0)), "a tie goes to the most levels"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "rec"
			else: J.sk(L_UiIcons.ui, "tab", "rec")
			var h_4 = J.fcall(renderAll_1, ["rival page"])
			J.fcall(ok_1, [J.mc_test(J.new_obj("RegExp", [(("Hunting.*your " + J.s((a_3[1] if a_3 is Array and a_3.size() > 1 else J.gi(a_3, 1.0)))) + "s")]), h_4), "the Rival page says what they are after"])
			var _t124 = J.fcall(cdx_1, ["rival"])
			J.fcall(ok_1, [J.mc_test(_RE23, (_t124 if (_t124 is Array or _t124 is Dictionary or (_t124 and _t124 == _t124)) else J.add(L_UiRivalTrials.rivalCardHTML(), L_UiRivalTrials.cxRivalHTML()))), "the Codex says so"])
		J.fcall(test_1, ["Rival bodies: a theft prefers the role your army leans on, and the Rival page names it", _f122])
		var _f125 = func():
			J.fcall(fresh_1, [])
			var g_20 = J.fcall(meet_1, [])
			var _f126 = func(k = null):
				var _f127 = func(x_19 = null):
					return (((J.s((g_20.get("name") if g_20 is Dictionary else J.g(g_20, "name"))) + ": \"") + J.s(x_19)) + "\"")
				return J.mc_map(J.gi(L_GameRivalTrials.RIVAL_TAUNT, k), _f127)
			var said = _f126
			var r_9 = J.fcall(steal[0], [J.fcall(corpse_1, [{"name": "Taunted", "lvl": 9.0}]), 0.0])
			var _f128 = func(e_9 = null):
				return J.mc_includes(J.fcall(said, ["theft"]), (e_9.get("m") if e_9 is Dictionary else J.g(e_9, "m")))
			J.fcall(ok_1, [J.mc_some((r_9.get("events") if r_9 is Dictionary else J.g(r_9, "events")), _f128), "after a theft"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = (J.n((g_20.get("next") if g_20 is Dictionary else J.g(g_20, "next"))) - 1.0)
			else: J.sk(L_GameData.S, "day", (J.n((g_20.get("next") if g_20 is Dictionary else J.g(g_20, "next"))) - 1.0))
			if g_20 is Dictionary: g_20["warned"] = 0.0
			else: J.sk(g_20, "warned", 0.0)
			if g_20 is Dictionary: g_20["gi"] = (-1.0)
			else: J.sk(g_20, "gi", (-1.0))
			if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
			else: J.sk(L_GameData.S, "notices", [])
			L_GameRivalTrials.rivalTick()
			var _f129 = func(n_4 = null):
				return J.mc_includes(J.fcall(said, ["warn"]), (n_4.get("m") if n_4 is Dictionary else J.g(n_4, "m")))
			J.fcall(ok_1, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f129), "the dawn before a challenge"])
			var run = J.fcall(challenge, [])
			L_GameRivalTrials.rivalBeaten(J.gi((run.get("enemies") if run is Dictionary else J.g(run, "enemies")), 0.0), run)
			var _f130 = func(l_3 = null):
				return J.mc_includes(J.fcall(said, ["beaten"]), (l_3.get("m") if l_3 is Dictionary else J.g(l_3, "m")))
			J.fcall(ok_1, [J.mc_some((run.get("log") if run is Dictionary else J.g(run, "log")), _f130), "after you beat them"])
			if run is Dictionary: run["log"] = []
			else: J.sk(run, "log", [])
			L_GameRivalTrials.rivalLost(run)
			var _f131 = func(l_4 = null):
				return J.mc_includes(J.fcall(said, ["won"]), (l_4.get("m") if l_4 is Dictionary else J.g(l_4, "m")))
			J.fcall(ok_1, [J.mc_some((run.get("log") if run is Dictionary else J.g(run, "log")), _f131), "after they beat you"])
			for k_1 in J.keys(L_GameRivalTrials.RIVAL_TAUNT):
				J.fcall(ok_1, [(J.length_(J.gi(L_GameRivalTrials.RIVAL_TAUNT, k_1)) >= 3.0), (J.s(k_1) + " pool")])
				for x_20 in J.iter(J.gi(L_GameRivalTrials.RIVAL_TAUNT, k_1)):
					var t_1 = L_UiView.trText((((J.s((g_20.get("name") if g_20 is Dictionary else J.g(g_20, "name"))) + ": \"") + J.s(x_20)) + "\""))
					J.fcall(ok_1, [(J.mc_startsWith(t_1, (J.s((g_20.get("name") if g_20 is Dictionary else J.g(g_20, "name"))) + ": \"")) if J.t((not J.eq(t_1, (((J.s((g_20.get("name") if g_20 is Dictionary else J.g(g_20, "name"))) + ": \"") + J.s(x_20)) + "\"")))) else (not J.eq(t_1, (((J.s((g_20.get("name") if g_20 is Dictionary else J.g(g_20, "name"))) + ": \"") + J.s(x_20)) + "\"")))), ("Turkish: " + J.s(x_20))])
					pass
				pass
		J.fcall(test_1, ["Rival bodies: the rival speaks into the Ledger after a theft, the dawn before, after a win and after a loss; Turkish keeps the name", _f125])
	J.fcall(_f89, [])
	var _f132 = func():
		var _d133 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d133.get("test") if _d133 is Dictionary else J.g(_d133, "test"))
		var ok_2 = (_d133.get("ok") if _d133 is Dictionary else J.g(_d133, "ok"))
		var eq_2 = (_d133.get("eq") if _d133 is Dictionary else J.g(_d133, "eq"))
		var near_1 = (_d133.get("near") if _d133 is Dictionary else J.g(_d133, "near"))
		var fix_2 = (_d133.get("fix") if _d133 is Dictionary else J.g(_d133, "fix"))
		var fresh_2 = (_d133.get("fresh") if _d133 is Dictionary else J.g(_d133, "fresh"))
		var setLvl_2 = (_d133.get("setLvl") if _d133 is Dictionary else J.g(_d133, "setLvl"))
		var _foe_2 = (_d133.get("foe") if _d133 is Dictionary else J.g(_d133, "foe"))
		var _arena_2 = (_d133.get("arena") if _d133 is Dictionary else J.g(_d133, "arena"))
		var _corpse_2 = (_d133.get("corpse") if _d133 is Dictionary else J.g(_d133, "corpse"))
		var mkMinion_2 = (_d133.get("mkMinion") if _d133 is Dictionary else J.g(_d133, "mkMinion"))
		var renderAll_2 = (_d133.get("renderAll") if _d133 is Dictionary else J.g(_d133, "renderAll"))
		var cdx_2 = (_d133.get("cdx") if _d133 is Dictionary else J.g(_d133, "cdx"))
		var invariants_2 = (_d133.get("invariants") if _d133 is Dictionary else J.g(_d133, "invariants"))
		var _f134 = func():
			J.fcall(setLvl_2, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0})
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 5.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			L_GameRivalTrials.rivalTick()
			return (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))
		var meet_2 = _f134
		var _f135 = func(di_5 = null):
			var _f136 = func(m_8 = null):
				return (not J.eq((m_8[1] if m_8 is Array and m_8.size() > 1 else J.gi(m_8, 1.0)), "mender"))
			return J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, di_5), "mobs"), _f136)
		var mob_1 = _f135
		var _f137 = func(di_6 = null, o_3 = null):
			var m_9 = J.fcall(mob_1, [di_6])
			return J.call_static("Object", "assign", [{"base": (m_9[0] if m_9 is Array and m_9.size() > 0 else J.gi(m_9, 0.0)), "name": (m_9[0] if m_9 is Array and m_9.size() > 0 else J.gi(m_9, 0.0)), "role": (m_9[1] if m_9 is Array and m_9.size() > 1 else J.gi(m_9, 1.0)), "rankI": di_6, "hf": (m_9[2] if m_9 is Array and m_9.size() > 2 else J.gi(m_9, 2.0)), "af": (m_9[3] if m_9 is Array and m_9.size() > 3 else J.gi(m_9, 3.0)), "elite": false, "di": di_6, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, (o_3 if (o_3 is Array or o_3 is Dictionary or (o_3 and o_3 == o_3)) else {})])
		var rec_1 = _f137
		var _f138 = func(di_7 = null):
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startRun(di_7)
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (J.n(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) - 1.0))
			L_GameRuns.spawnRoom()
			return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
		var bossRoom_2 = _f138
		var _f139 = func(g_21 = null):
			if g_21 is Dictionary: g_21["next"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(g_21, "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if g_21 is Dictionary: g_21["gi"] = 1.0
			else: J.sk(g_21, "gi", 1.0)
			if g_21 is Dictionary: g_21["done"] = 0.0
			else: J.sk(g_21, "done", 0.0)
		var warn = _f139
		var _f140 = func(di_8 = null, o_4 = null):
			var m_10 = J.fcall(mob_1, [di_8])
			var x_21 = J.fcall(mkMinion_2, [J.call_static("Object", "assign", [{"name": (m_10[0] if m_10 is Array and m_10.size() > 0 else J.gi(m_10, 0.0)), "kind": (m_10[0] if m_10 is Array and m_10.size() > 0 else J.gi(m_10, 0.0)), "role": (m_10[1] if m_10 is Array and m_10.size() > 1 else J.gi(m_10, 1.0)), "rankI": di_8, "hf": (m_10[2] if m_10 is Array and m_10.size() > 2 else J.gi(m_10, 2.0)), "af": (m_10[3] if m_10 is Array and m_10.size() > 3 else J.gi(m_10, 3.0))}, (o_4 if (o_4 is Array or o_4 is Dictionary or (o_4 and o_4 == o_4)) else {})])])
			var _f141 = func(y = null):
				return (not J.eq(y, x_21))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f141)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f141))
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_concat(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), [x_21])
			else: J.sk(L_GameData.S, "reserve", J.mc_concat(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), [x_21]))
			return x_21
		var benchMob = _f140
		var _f142 = func():
			var _f143 = func():
				J.fcall(fresh_2, [])
				var g_22 = J.fcall(meet_2, [])
				J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "ch"), 1.0])
				J.sk((g_22.get("arc") if g_22 is Dictionary else J.g(g_22, "arc")), "f", (J.n(L_GameRivalArc.ARC_FIGHTS) - 1.0))
				L_GameRivalArc.arcTick()
				J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "ch"), 1.0])
				J.sk((g_22.get("arc") if g_22 is Dictionary else J.g(g_22, "arc")), "f", L_GameRivalArc.ARC_FIGHTS)
				L_GameRivalArc.arcTick()
				J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "ch"), 2.0])
				J.fcall(eq_2, [J.gi(J.g(L_GameRivalArc.arc(), "op"), 2.0), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
				var _f144 = func(n_5 = null):
					return J.mc_test(_RE24, (n_5.get("m") if n_5 is Dictionary else J.g(n_5, "m")))
				J.fcall(ok_2, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f144)])
				J.fcall(ok_2, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "rarc2"), "a passage"])
				var _f145 = func(n_6 = null):
					return J.mc_startsWith((n_6.get("m") if n_6 is Dictionary else J.g(n_6, "m")), (J.s((g_22.get("name") if g_22 is Dictionary else J.g(g_22, "name"))) + ": \""))
				J.fcall(ok_2, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f145), "their own voice"])
				if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 3.0, "forge": 3.0, "altar": 3.0, "ossuary": 3.0}
				else: J.sk(L_GameData.S, "build", {"crypt": 3.0, "forge": 3.0, "altar": 3.0, "ossuary": 3.0})
				var _o146 = L_GameData.S
				var _t147 = J.add((_o146.get("day") if _o146 is Dictionary else J.g(_o146, "day")), L_GameRivalArc.ARC_SIEGE_DAYS)
				if _o146 is Dictionary: _o146["day"] = _t147
				else: J.sk(_o146, "day", _t147)
				L_GameRivalArc.arcTick()
				J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "ch"), 2.0, "no siege held yet"])
				if J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])):
					J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "siegeWins", J.add((J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "siegeWins") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "siegeWins")) else 0.0), 1.0))
					L_GameRivalArc.arcTick()
					J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "ch"), 3.0])
					J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "rs"), 1.0])
					J.fcall(ok_2, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "rarc3")])
					pass
				var _f148 = func():
					return false
				L_GameRivalArc.rivalArcOn = _f148
				var _xs149 = J.exc_save()
				J.fcall(fresh_2, [])
				pass
				if J.exc == null:
					var h_5 = J.fcall(meet_2, [])
					pass
					if J.exc == null:
						J.sk((h_5.get("arc") if h_5 is Dictionary else J.g(h_5, "arc")), "f", 9.0)
						pass
						if J.exc == null:
							L_GameRivalArc.arcTick()
							pass
							if J.exc == null:
								J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "ch"), 1.0, "switched off"])
								pass
				var _f150 = func():
					return true
				L_GameRivalArc.rivalArcOn = _f150
				J.exc_restore(_xs149)
			var _f151 = func():
				J.fcall(fresh_2, [])
				var g_23 = J.fcall(meet_2, [])
				J.fcall(warn, [g_23])
				var r_10 = J.fcall(bossRoom_2, [1.0])
				var _f152 = func(e_10 = null):
					return (e_10.get("rival") if e_10 is Dictionary else J.g(e_10, "rival"))
				var riv_1 = J.mc_find((r_10.get("enemies") if r_10 is Dictionary else J.g(r_10, "enemies")), _f152)
				J.fcall(ok_2, [riv_1])
				if riv_1 is Dictionary: riv_1["hp"] = 0.0
				else: J.sk(riv_1, "hp", 0.0)
				J.fcall(fix_2, [0.99])
				L_GameRuns.checkDeaths()
				J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "f"), 1.0])
				J.fcall(warn, [g_23])
				var r2 = J.fcall(bossRoom_2, [1.0])
				L_GameRivalTrials.rivalLost(r2)
				J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "f"), 2.0])
			return J.fcall(J.get_global("steps"), [["chapter 2 after two challenges, chapter 3 ten days later once a siege is held; both say so", _f143], ["a challenge fought counts toward the arc, won or lost", _f151]])
		J.fcall(test_2, ["Rival's war: chapter 2 after two challenges, chapter 3 ten days later once a siege is held; both say so; a challenge fought counts toward the arc, won or lost", _f142])
		var _f153 = func():
			J.fcall(fresh_2, [])
			var g_24 = J.fcall(meet_2, [])
			if g_24 is Dictionary: g_24["arc"] = L_GameRivalArc.arcFix({"ch": 2.0}, g_24)
			else: J.sk(g_24, "arc", L_GameRivalArc.arcFix({"ch": 2.0}, g_24))
			J.fcall(warn, [g_24])
			if g_24 is Dictionary: g_24["stash"] = [J.fcall(rec_1, [0.0, {"name": "Low"}]), J.fcall(rec_1, [2.0, {"name": "High"}]), J.fcall(rec_1, [1.0, {"name": "Mid", "day": (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0)}])]
			else: J.sk(g_24, "stash", [J.fcall(rec_1, [0.0, {"name": "Low"}]), J.fcall(rec_1, [2.0, {"name": "High"}]), J.fcall(rec_1, [1.0, {"name": "Mid", "day": (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0)}])])
			var m_11 = J.fcall(benchMob, [1.0])
			J.fcall(ok_2, [L_GameRivalArc.wagerOpen()])
			J.fcall(eq_2, [J.g(L_GameRivalArc.theirStake(m_11), "name"), "Mid", "the closest at its rank"])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			J.fcall(ok_2, [J.mc_test(_RE25, J.fcall(renderAll_2, ["wager"]))])
			var big_1 = J.fcall(benchMob, [3.0])
			J.fcall(ok_2, [(not J.t(L_GameRivalArc.canStake(big_1))), "nothing of theirs at its rank"])
			if m_11 is Dictionary: m_11["lk"] = true
			else: J.sk(m_11, "lk", true)
			J.fcall(ok_2, [(not J.t(L_GameRivalArc.wager((m_11.get("uid") if m_11 is Dictionary else J.g(m_11, "uid"))))), "locked"])
			if m_11 is Dictionary: m_11["lk"] = false
			else: J.sk(m_11, "lk", false)
			J.fcall(ok_2, [L_GameRivalArc.wager((m_11.get("uid") if m_11 is Dictionary else J.g(m_11, "uid")))])
			J.fcall(ok_2, [L_GameRivalArc.wagerLive()])
			J.fcall(ok_2, [J.mc_test(_RE26, J.fcall(renderAll_2, ["wager live"]))])
			var n_7 = (J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) + J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))))
			var r_11 = J.fcall(bossRoom_2, [1.0])
			var _f154 = func(e_11 = null):
				return (e_11.get("rival") if e_11 is Dictionary else J.g(e_11, "rival"))
			var riv_2 = J.mc_find((r_11.get("enemies") if r_11 is Dictionary else J.g(r_11, "enemies")), _f154)
			if riv_2 is Dictionary: riv_2["hp"] = 0.0
			else: J.sk(riv_2, "hp", 0.0)
			J.fcall(fix_2, [0.99])
			L_GameRuns.checkDeaths()
			J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "wg"), null])
			J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "ww"), 1.0])
			var _f155 = func(b_7 = null):
				return J.eq((b_7.get("name") if b_7 is Dictionary else J.g(b_7, "name")), "Mid")
			J.fcall(ok_2, [(not J.mc_some((g_24.get("stash") if g_24 is Dictionary else J.g(g_24, "stash")), _f155)), "their stake leaves their stash"])
			var _f156 = func(x_22 = null):
				return J.eq((x_22.get("name") if x_22 is Dictionary else J.g(x_22, "name")), "Mid")
			var won = J.mc_find(J.mc_concat((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])), _f156)
			J.fcall(ok_2, [((won.get("recl") if won is Dictionary else J.g(won, "recl")) if (won is Array or won is Dictionary or (won and won == won)) else won), "Reclaimed"])
			J.fcall(eq_2, [L_GamePlayer.T_("wagerWins"), 1.0])
			J.fcall(eq_2, [L_GamePlayer.T_("reclaimed"), 1.0])
			J.fcall(ok_2, [J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_11), "your stake stays"])
			J.fcall(eq_2, [((J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) + J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))) + J.length_(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []))), J.add(n_7, 1.0)])
			J.fcall(invariants_2, ["wager won"])
		J.fcall(test_2, ["Wagers: stake a Reserve body against the closest of theirs at its rank or higher; win and it comes back Reclaimed", _f153])
		var _f157 = func():
			J.fcall(fresh_2, [])
			var g_25 = J.fcall(meet_2, [])
			if g_25 is Dictionary: g_25["arc"] = L_GameRivalArc.arcFix({"ch": 2.0}, g_25)
			else: J.sk(g_25, "arc", L_GameRivalArc.arcFix({"ch": 2.0}, g_25))
			J.fcall(warn, [g_25])
			if g_25 is Dictionary: g_25["stash"] = [J.fcall(rec_1, [1.0, {"name": "Mid"}])]
			else: J.sk(g_25, "stash", [J.fcall(rec_1, [1.0, {"name": "Mid"}])])
			var m_12 = J.fcall(benchMob, [1.0])
			J.fcall(ok_2, [L_GameRivalArc.wager((m_12.get("uid") if m_12 is Dictionary else J.g(m_12, "uid")))])
			J.fcall(ok_2, [L_GameRivalArc.wager(null)])
			J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "wg"), null, "withdrawn"])
			J.fcall(ok_2, [L_GameRivalArc.wager((m_12.get("uid") if m_12 is Dictionary else J.g(m_12, "uid")))])
			var r_12 = J.fcall(bossRoom_2, [1.0])
			L_GameRivalTrials.rivalLost(r_12)
			J.fcall(ok_2, [(not J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_12)), "gone"])
			var _f158 = func(x_23 = null):
				return J.eq((x_23.get("mine") if x_23 is Dictionary else J.g(x_23, "mine")), (m_12.get("nick") if m_12 is Dictionary else J.g(m_12, "nick")))
			var b_8 = J.mc_find((g_25.get("stash") if g_25 is Dictionary else J.g(g_25, "stash")), _f158)
			J.fcall(ok_2, [b_8, "in their book, once yours"])
			J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "wl"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "records"
			else: J.sk(L_UiIcons.ui, "tab", "records")
			var _t159 = J.mc_test(_RE27, J.fcall(renderAll_2, ["records"]))
			J.fcall(ok_2, [(_t159 if (_t159 is Array or _t159 is Dictionary or (_t159 and _t159 == _t159)) else true)])
			J.fcall(warn, [g_25])
			var k_2 = J.fcall(benchMob, [1.0])
			J.fcall(ok_2, [L_GameRivalArc.wager((k_2.get("uid") if k_2 is Dictionary else J.g(k_2, "uid")))])
			var _o160 = L_GameData.S
			var _t161 = J.add((_o160.get("day") if _o160 is Dictionary else J.g(_o160, "day")), 2.0)
			if _o160 is Dictionary: _o160["day"] = _t161
			else: J.sk(_o160, "day", _t161)
			L_GameRivalArc.arcTick()
			J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "wg"), null, "lapsed"])
			J.fcall(ok_2, [J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), k_2)])
			var s_2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			var _f162 = func(x_24 = null):
				return (x_24.get("mine") if x_24 is Dictionary else J.g(x_24, "mine"))
			J.fcall(eq_2, [J.g(J.mc_find(J.g((s_2.get("rival") if s_2 is Dictionary else J.g(s_2, "rival")), "stash"), _f162), "mine"), (m_12.get("nick") if m_12 is Dictionary else J.g(m_12, "nick"))])
			J.fcall(eq_2, [J.g(J.g((s_2.get("rival") if s_2 is Dictionary else J.g(s_2, "rival")), "arc"), "ch"), 2.0])
			J.fcall(eq_2, [J.g(J.g((s_2.get("rival") if s_2 is Dictionary else J.g(s_2, "rival")), "arc"), "wl"), 1.0])
		J.fcall(test_2, ["Wagers: lose and your stake goes into their book; a lapsed or withdrawn wager does nothing", _f157])
		var _f163 = func():
			J.fcall(fresh_2, [])
			J.fcall(setLvl_2, [70.0])
			var a_4 = J.fcall(mkMinion_2, [{"lvl": 70.0, "traits": []}])
			var b_9 = J.fcall(mkMinion_2, [{"lvl": 70.0, "traits": []}])
			if b_9 is Dictionary: b_9["recl"] = 1.0
			else: J.sk(b_9, "recl", 1.0)
			L_GamePlayer.syncArmy()
			J.fcall(near_1, [J.div(J.n((b_9.get("maxHp") if b_9 is Dictionary else J.g(b_9, "maxHp"))), J.n((a_4.get("maxHp") if a_4 is Dictionary else J.g(a_4, "maxHp")))), J.add(1.0, L_GameRivalArc.RECL_K), 0.02])
			J.fcall(near_1, [J.div(J.n((b_9.get("atk") if b_9 is Dictionary else J.g(b_9, "atk"))), J.n((a_4.get("atk") if a_4 is Dictionary else J.g(a_4, "atk")))), J.add(1.0, L_GameRivalArc.RECL_K), 0.05])
			J.fcall(ok_2, [J.mc_test(_RE28, L_UiPanels.traitChips(b_9))])
			J.fcall(fresh_2, [])
			var g_26 = J.fcall(meet_2, [])
			J.fcall(warn, [g_26])
			if g_26 is Dictionary: g_26["stash"] = [J.fcall(rec_1, [1.0, {"name": "Here"}])]
			else: J.sk(g_26, "stash", [J.fcall(rec_1, [1.0, {"name": "Here"}])])
			var r_13 = J.fcall(bossRoom_2, [1.0])
			var _f164 = func(e_12 = null):
				return (e_12.get("stash") if e_12 is Dictionary else J.g(e_12, "stash"))
			var f_2 = J.mc_find((r_13.get("enemies") if r_13 is Dictionary else J.g(r_13, "enemies")), _f164)
			if f_2 is Dictionary: f_2["hp"] = 0.0
			else: J.sk(f_2, "hp", 0.0)
			J.fcall(fix_2, [0.99])
			L_GameRuns.checkDeaths()
			var _f165 = func(x_25 = null):
				return J.eq((x_25.get("name") if x_25 is Dictionary else J.g(x_25, "name")), "Here")
			var c_5 = J.mc_find((r_13.get("corpses") if r_13 is Dictionary else J.g(r_13, "corpses")), _f165)
			J.fcall(ok_2, [((c_5.get("recl") if c_5 is Dictionary else J.g(c_5, "recl")) if (c_5 is Array or c_5 is Dictionary or (c_5 and c_5 == c_5)) else c_5)])
		J.fcall(test_2, ["Reclaimed: +5% HP and attack; a stolen follower killed and raised comes back Reclaimed", _f163])
		var _f166 = func():
			J.fcall(fresh_2, [])
			var g_27 = J.fcall(meet_2, [])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 3.0, "forge": 3.0, "altar": 3.0, "ossuary": 3.0, "bell": 1.0}
			else: J.sk(L_GameData.S, "build", {"crypt": 3.0, "forge": 3.0, "altar": 3.0, "ossuary": 3.0, "bell": 1.0})
			if not J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])):
				return null
			if g_27 is Dictionary: g_27["arc"] = L_GameRivalArc.arcFix({"ch": 3.0, "rs": 1.0, "op": {"2": 1.0, "3": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}}, g_27)
			else: J.sk(g_27, "arc", L_GameRivalArc.arcFix({"ch": 3.0, "rs": 1.0, "op": {"2": 1.0, "3": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}}, g_27))
			if g_27 is Dictionary: g_27["stash"] = [J.fcall(rec_1, [1.0, {"name": "S1"}]), J.fcall(rec_1, [1.0, {"name": "S2"}]), J.fcall(rec_1, [2.0, {"name": "S3"}])]
			else: J.sk(g_27, "stash", [J.fcall(rec_1, [1.0, {"name": "S1"}]), J.fcall(rec_1, [1.0, {"name": "S2"}]), J.fcall(rec_1, [2.0, {"name": "S3"}])])
			J.fcall(ok_2, [L_GameRivalArc.rivalSiegeNow()])
			L_GamePhasesTown.startSiege()
			L_GamePhasesTown.beginSiege()
			var r_14 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			var i_4 = 0.0
			var _first167 = true
			while true:
				if not _first167:
					i_4 = J.n(i_4) + 1.0
					pass
				_first167 = false
				if not (J.lt(i_4, (J.n((r_14.get("rooms") if r_14 is Dictionary else J.g(r_14, "rooms"))) - 1.0))):
					break
				var _f168 = func(e_13 = null):
					if e_13 is Dictionary: e_13["hp"] = 0.0
					else: J.sk(e_13, "hp", 0.0)
					if e_13 is Dictionary: e_13["dead"] = true
					else: J.sk(e_13, "dead", true)
				J.mc_forEach((r_14.get("enemies") if r_14 is Dictionary else J.g(r_14, "enemies")), _f168)
				L_GamePhasesTown.nextWave()
				pass
			J.fcall(ok_2, [(r_14.get("rivalSiege") if r_14 is Dictionary else J.g(r_14, "rivalSiege"))])
			var _f169 = func(e_14 = null):
				return (e_14.get("rival") if e_14 is Dictionary else J.g(e_14, "rival"))
			var riv_3 = J.mc_find((r_14.get("enemies") if r_14 is Dictionary else J.g(r_14, "enemies")), _f169)
			J.fcall(ok_2, [((riv_3.get("rsiege") if riv_3 is Dictionary else J.g(riv_3, "rsiege")) if (riv_3 is Array or riv_3 is Dictionary or (riv_3 and riv_3 == riv_3)) else riv_3), "the rival leads"])
			var _f170 = func(e_15 = null):
				return J.eq((e_15.get("name") if e_15 is Dictionary else J.g(e_15, "name")), L_GamePhasesTown.SIEGE_BOSS)
			J.fcall(ok_2, [(not J.mc_some((r_14.get("enemies") if r_14 is Dictionary else J.g(r_14, "enemies")), _f170)), "no Captain"])
			var _f171 = func(e_16 = null):
				return (e_16.get("stash") if e_16 is Dictionary else J.g(e_16, "stash"))
			J.fcall(ok_2, [J.mc_some((r_14.get("enemies") if r_14 is Dictionary else J.g(r_14, "enemies")), _f171), "their stolen dead"])
			var _f172 = func(l_5 = null):
				return J.mc_test(_RE29, ((l_5.get("m") if l_5 is Dictionary else J.g(l_5, "m")) if J.t((l_5.get("m") if l_5 is Dictionary else J.g(l_5, "m"))) else l_5))
			J.fcall(ok_2, [J.mc_some((r_14.get("log") if r_14 is Dictionary else J.g(r_14, "log")), _f172)])
			J.fcall(fix_2, [0.99])
			if riv_3 is Dictionary: riv_3["hp"] = 0.0
			else: J.sk(riv_3, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(ok_2, [(r_14.get("rsDown") if r_14 is Dictionary else J.g(r_14, "rsDown"))])
			J.fcall(eq_2, [L_GamePlayer.T_("rivalWins"), 0.0, "not a challenge win"])
			var st0 = (g_27.get("steal") if g_27 is Dictionary else J.g(g_27, "steal"))
			if r_14 is Dictionary: r_14["events"] = ((r_14.get("events") if r_14 is Dictionary else J.g(r_14, "events")) if J.t((r_14.get("events") if r_14 is Dictionary else J.g(r_14, "events"))) else [])
			else: J.sk(r_14, "events", ((r_14.get("events") if r_14 is Dictionary else J.g(r_14, "events")) if J.t((r_14.get("events") if r_14 is Dictionary else J.g(r_14, "events"))) else []))
			L_GamePhasesTown.siegeWon(r_14)
			J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "rs"), 2.0])
			J.fcall(eq_2, [J.length_((g_27.get("stash") if g_27 is Dictionary else J.g(g_27, "stash"))), 1.0])
			var _f173 = func(m_13 = null):
				return (m_13.get("recl") if m_13 is Dictionary else J.g(m_13, "recl"))
			J.fcall(ok_2, [(J.length_(J.mc_filter(J.mc_concat((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])), _f173)) >= 2.0), "two come back"])
			J.fcall(ok_2, [(J.gt((g_27.get("steal") if g_27 is Dictionary else J.g(g_27, "steal")), st0) if J.t(J.gt((g_27.get("steal") if g_27 is Dictionary else J.g(g_27, "steal")), st0)) else J.gt((g_27.get("steal") if g_27 is Dictionary else J.g(g_27, "steal")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))), "the theft waits"])
			J.fcall(ok_2, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "rarc3w")])
		J.fcall(test_2, ["Their siege: the last wave is the rival and their stolen dead; broken, two bodies come back and their next theft waits", _f166])
		var _f174 = func():
			J.fcall(fresh_2, [])
			var g_28 = J.fcall(meet_2, [])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 3.0, "forge": 3.0, "altar": 3.0, "ossuary": 3.0}
			else: J.sk(L_GameData.S, "build", {"crypt": 3.0, "forge": 3.0, "altar": 3.0, "ossuary": 3.0})
			if g_28 is Dictionary: g_28["arc"] = L_GameRivalArc.arcFix({"ch": 3.0, "rs": 1.0, "op": {"2": 1.0, "3": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}}, g_28)
			else: J.sk(g_28, "arc", L_GameRivalArc.arcFix({"ch": 3.0, "rs": 1.0, "op": {"2": 1.0, "3": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}}, g_28))
			var w = J.fcall(benchMob, [0.0, {"lvl": 3.0}])
			var s_3 = J.fcall(benchMob, [1.0, {"lvl": 20.0}])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = {"siege": 1.0, "di": 1.0, "rivalSiege": 1.0, "events": []}
			else: J.sk(L_GameData.S, "run", {"siege": 1.0, "di": 1.0, "rivalSiege": 1.0, "events": []})
			L_GamePhasesTown.siegeLost(false)
			J.fcall(eq_2, [J.g(L_GameRivalArc.arc(), "rs"), 3.0])
			J.fcall(ok_2, [(not J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), w)), "the weakest"])
			J.fcall(ok_2, [J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), s_3)])
			var _f175 = func(b_10 = null):
				return J.eq((b_10.get("mine") if b_10 is Dictionary else J.g(b_10, "mine")), (w.get("nick") if w is Dictionary else J.g(w, "nick")))
			J.fcall(ok_2, [J.mc_some((g_28.get("stash") if g_28 is Dictionary else J.g(g_28, "stash")), _f175)])
			var o_5 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_2, [J.call_static("JSON", "stringify", [J.g((o_5.get("rival") if o_5 is Dictionary else J.g(o_5, "rival")), "arc")]), J.call_static("JSON", "stringify", [(g_28.get("arc") if g_28 is Dictionary else J.g(g_28, "arc"))])])
			var old_2 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.del((old_2.get("rival") if old_2 is Dictionary else J.g(old_2, "rival")), "arc")
			J.sk((old_2.get("rival") if old_2 is Dictionary else J.g(old_2, "rival")), "enc", L_GameRivalArc.ARC_FIGHTS)
			J.fcall(eq_2, [J.g(J.g(J.g(L_GamePlayer.normalizeSave(old_2), "rival"), "arc"), "ch"), 2.0, "an old save after enough encounters"])
			var bad_2 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.sk((bad_2.get("rival") if bad_2 is Dictionary else J.g(bad_2, "rival")), "arc", {"ch": 9.0, "rs": 7.0, "wg": {"uid": "x"}, "op": "z", "ww": (-3.0)})
			var f_3 = J.g(J.g(L_GamePlayer.normalizeSave(bad_2), "rival"), "arc")
			J.fcall(eq_2, [(f_3.get("ch") if f_3 is Dictionary else J.g(f_3, "ch")), 5.0])
			J.fcall(eq_2, [(f_3.get("rs") if f_3 is Dictionary else J.g(f_3, "rs")), 3.0])
			J.fcall(eq_2, [(f_3.get("wg") if f_3 is Dictionary else J.g(f_3, "wg")), null])
			J.fcall(eq_2, [(f_3.get("ww") if f_3 is Dictionary else J.g(f_3, "ww")), 0.0])
		J.fcall(test_2, ["Their siege lost: they carry off your weakest Reserve minion; saves keep the arc", _f174])
		var _f176 = func():
			J.fcall(fresh_2, [])
			var g_29 = J.fcall(meet_2, [])
			if g_29 is Dictionary: g_29["arc"] = L_GameRivalArc.arcFix({"ch": 2.0, "op": {"2": 1.0}}, g_29)
			else: J.sk(g_29, "arc", L_GameRivalArc.arcFix({"ch": 2.0, "op": {"2": 1.0}}, g_29))
			var _t177 = J.mc_test(_RE30, L_UiRivalTrials.rivalCardHTML())
			J.fcall(ok_2, [(J.mc_test(_RE31, L_UiRivalTrials.rivalCardHTML()) if (_t177 is Array or _t177 is Dictionary or (_t177 and _t177 == _t177)) else _t177)])
			var _t178 = J.mc_test(_RE32, J.fcall(cdx_2, ["rival"]))
			J.fcall(ok_2, [(J.mc_test(_RE33, J.fcall(cdx_2, ["rival"])) if (_t178 is Array or _t178 is Dictionary or (_t178 and _t178 == _t178)) else _t178)])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs179 = J.exc_save()
			var _f180 = func(s_4 = null):
				return J.fcall(ok_2, [(not J.eq(L_UiView.trText(s_4), s_4)), ("untranslated: " + J.s(s_4))])
			J.mc_forEach(["Margins", "The Open Hand", "Withdraw", "Reclaimed", "High Stakes", "Win back 10 bodies the rival stole.", "Mn1 goes into Morwen Ashgrave's book. They will raise it against you."], _f180)
			pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs179)
		J.fcall(test_2, ["Rival's war: the Rival page shows the chapters; the Codex states it; Turkish for the new words", _f176])
	J.fcall(_f132, [])
	var _f181 = func():
		var _d182 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d182.get("test") if _d182 is Dictionary else J.g(_d182, "test"))
		var ok_3 = (_d182.get("ok") if _d182 is Dictionary else J.g(_d182, "ok"))
		var eq_3 = (_d182.get("eq") if _d182 is Dictionary else J.g(_d182, "eq"))
		var _near_2 = (_d182.get("near") if _d182 is Dictionary else J.g(_d182, "near"))
		var fix_3 = (_d182.get("fix") if _d182 is Dictionary else J.g(_d182, "fix"))
		var fresh_3 = (_d182.get("fresh") if _d182 is Dictionary else J.g(_d182, "fresh"))
		var setLvl_3 = (_d182.get("setLvl") if _d182 is Dictionary else J.g(_d182, "setLvl"))
		var foe_3 = (_d182.get("foe") if _d182 is Dictionary else J.g(_d182, "foe"))
		var arena_3 = (_d182.get("arena") if _d182 is Dictionary else J.g(_d182, "arena"))
		var corpse_3 = (_d182.get("corpse") if _d182 is Dictionary else J.g(_d182, "corpse"))
		var mkMinion_3 = (_d182.get("mkMinion") if _d182 is Dictionary else J.g(_d182, "mkMinion"))
		var renderAll_3 = (_d182.get("renderAll") if _d182 is Dictionary else J.g(_d182, "renderAll"))
		var _cdx_3 = (_d182.get("cdx") if _d182 is Dictionary else J.g(_d182, "cdx"))
		var invariants_3 = (_d182.get("invariants") if _d182 is Dictionary else J.g(_d182, "invariants"))
		var _f183 = func():
			J.fcall(setLvl_3, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0})
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 5.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRivalTrials.rivalTick()
			return (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))
		var meet_3 = _f183
		var _f184 = func(di_9 = null):
			var _f185 = func(m_14 = null):
				return (not J.eq((m_14[1] if m_14 is Array and m_14.size() > 1 else J.gi(m_14, 1.0)), "mender"))
			return J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, di_9), "mobs"), _f185)
		var mob_2 = _f184
		var _f186 = func(di_10 = null, o_6 = null):
			var m_15 = J.fcall(mob_2, [di_10])
			return J.call_static("Object", "assign", [{"base": (m_15[0] if m_15 is Array and m_15.size() > 0 else J.gi(m_15, 0.0)), "name": (m_15[0] if m_15 is Array and m_15.size() > 0 else J.gi(m_15, 0.0)), "role": (m_15[1] if m_15 is Array and m_15.size() > 1 else J.gi(m_15, 1.0)), "rankI": di_10, "hf": (m_15[2] if m_15 is Array and m_15.size() > 2 else J.gi(m_15, 2.0)), "af": (m_15[3] if m_15 is Array and m_15.size() > 3 else J.gi(m_15, 3.0)), "elite": false, "di": di_10, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, (o_6 if (o_6 is Array or o_6 is Dictionary or (o_6 and o_6 == o_6)) else {})])
		var rec_2 = _f186
		var _f187 = func(di_11 = null, o_7 = null):
			var m_16 = J.fcall(mob_2, [di_11])
			var x_26 = J.fcall(mkMinion_3, [J.call_static("Object", "assign", [{"name": (m_16[0] if m_16 is Array and m_16.size() > 0 else J.gi(m_16, 0.0)), "kind": (m_16[0] if m_16 is Array and m_16.size() > 0 else J.gi(m_16, 0.0)), "role": (m_16[1] if m_16 is Array and m_16.size() > 1 else J.gi(m_16, 1.0)), "rankI": di_11, "hf": (m_16[2] if m_16 is Array and m_16.size() > 2 else J.gi(m_16, 2.0)), "af": (m_16[3] if m_16 is Array and m_16.size() > 3 else J.gi(m_16, 3.0))}, (o_7 if (o_7 is Array or o_7 is Dictionary or (o_7 and o_7 == o_7)) else {})])])
			var _f188 = func(y_1 = null):
				return (not J.eq(y_1, x_26))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f188)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f188))
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_concat(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), [x_26])
			else: J.sk(L_GameData.S, "reserve", J.mc_concat(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), [x_26]))
			return x_26
		var benchMob_1 = _f187
		var _f189 = func():
			var _f190 = func(e_17 = null):
				if e_17 is Dictionary: e_17["hp"] = 0.0
				else: J.sk(e_17, "hp", 0.0)
			J.mc_forEach(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f190)
			J.fcall(fix_3, [0.99])
			L_GameRuns.checkDeaths()
			L_GameRuns.roomWon()
		var killAll = _f189
		var _f191 = func():
			var g_30 = J.fcall(meet_3, [])
			if g_30 is Dictionary: g_30["arc"] = L_GameRivalArc.arcFix({"ch": 3.0, "rs": 1.0, "op": {"2": 1.0, "3": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}}, g_30)
			else: J.sk(g_30, "arc", L_GameRivalArc.arcFix({"ch": 3.0, "rs": 1.0, "op": {"2": 1.0, "3": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}}, g_30))
			if g_30 is Dictionary: g_30["stash"] = [J.fcall(rec_2, [0.0, {"name": "Old A", "day": 1.0}]), J.fcall(rec_2, [1.0, {"name": "Mine B", "day": 2.0, "mine": "Bonny"}]), J.fcall(rec_2, [2.0, {"name": "Best C", "day": 3.0, "elite": true}]), J.fcall(rec_2, [1.0, {"name": "New D", "day": 4.0}]), J.fcall(rec_2, [0.0, {"name": "New E", "day": 5.0}]), J.fcall(rec_2, [1.0, {"name": "New F", "day": 6.0}])]
			else: J.sk(g_30, "stash", [J.fcall(rec_2, [0.0, {"name": "Old A", "day": 1.0}]), J.fcall(rec_2, [1.0, {"name": "Mine B", "day": 2.0, "mine": "Bonny"}]), J.fcall(rec_2, [2.0, {"name": "Best C", "day": 3.0, "elite": true}]), J.fcall(rec_2, [1.0, {"name": "New D", "day": 4.0}]), J.fcall(rec_2, [0.0, {"name": "New E", "day": 5.0}]), J.fcall(rec_2, [1.0, {"name": "New F", "day": 6.0}])])
			J.fcall(mkMinion_3, [{"lvl": 40.0, "role": "striker"}])
			L_GameRivalArc.arcOpen(4.0)
			return g_30
		var ch4 = _f191
		var _f192 = func():
			var g_31 = J.fcall(ch4, [])
			L_GameRivalArc.arcOpen(5.0)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = J.g(L_GameRivalArc.arc(), "rd")
			else: J.sk(L_GameData.S, "day", J.g(L_GameRivalArc.arc(), "rd"))
			return g_31
		var ch5 = _f192
		var _f193 = func():
			J.fcall(fresh_3, [])
			var g_32 = J.fcall(meet_3, [])
			if g_32 is Dictionary: g_32["arc"] = L_GameRivalArc.arcFix({"ch": 3.0, "rs": 1.0, "op": {"2": 1.0, "3": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}}, g_32)
			else: J.sk(g_32, "arc", L_GameRivalArc.arcFix({"ch": 3.0, "rs": 1.0, "op": {"2": 1.0, "3": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}}, g_32))
			if L_GameData.S is Dictionary: L_GameData.S["run"] = {"siege": 1.0, "di": 1.0, "events": []}
			else: J.sk(L_GameData.S, "run", {"siege": 1.0, "di": 1.0, "events": []})
			J.fcall(mkMinion_3, [{"lvl": 30.0}])
			L_GameRivalArc.rivalSiegeWon((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(eq_3, [J.g(L_GameRivalArc.arc(), "ch"), 4.0])
			J.fcall(eq_3, [J.g(L_GameRivalArc.arc(), "gu"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), L_GameRivalArc.ARC_GATE_DAYS)])
			J.fcall(ok_3, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "rarc4"), "a passage"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var _t194 = L_GameRivalArc.rgOpen()
			J.fcall(ok_3, [(L_GameRivalArc.rgReady() if (_t194 is Array or _t194 is Dictionary or (_t194 and _t194 == _t194)) else _t194)])
			J.fcall(fresh_3, [])
			var h_6 = J.fcall(meet_3, [])
			if h_6 is Dictionary: h_6["arc"] = L_GameRivalArc.arcFix({"ch": 3.0, "rs": 1.0, "op": {"2": 1.0, "3": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}}, h_6)
			else: J.sk(h_6, "arc", L_GameRivalArc.arcFix({"ch": 3.0, "rs": 1.0, "op": {"2": 1.0, "3": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}}, h_6))
			if L_GameData.S is Dictionary: L_GameData.S["run"] = {"siege": 1.0, "di": 1.0, "events": []}
			else: J.sk(L_GameData.S, "run", {"siege": 1.0, "di": 1.0, "events": []})
			L_GameRivalArc.rivalSiegeLost((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.fcall(eq_3, [J.g(L_GameRivalArc.arc(), "ch"), 4.0, "a lost siege opens it too"])
			var d0 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			if L_GameData.S is Dictionary: L_GameData.S["day"] = J.add(d0, L_GameRivalArc.ARC_GATE_DAYS)
			else: J.sk(L_GameData.S, "day", J.add(d0, L_GameRivalArc.ARC_GATE_DAYS))
			L_GameRivalArc.arcTick()
			J.fcall(ok_3, [(not J.t(L_GameRivalArc.rgOpen())), "closed after a week"])
			J.fcall(eq_3, [J.g(L_GameRivalArc.arc(), "gr"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), L_GameRivalArc.ARC_GATE_WAIT)])
			var _f195 = func(n_8 = null):
				return J.mc_test(_RE34, (n_8.get("m") if n_8 is Dictionary else J.g(n_8, "m")))
			J.fcall(ok_3, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f195)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			J.fcall(ok_3, [J.mc_test(_RE35, J.fcall(renderAll_3, ["rg closed"]))])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = J.g(L_GameRivalArc.arc(), "gr")
			else: J.sk(L_GameData.S, "day", J.g(L_GameRivalArc.arc(), "gr"))
			L_GameRivalArc.arcTick()
			J.fcall(ok_3, [L_GameRivalArc.rgOpen(), "open again"])
			J.fcall(ok_3, [J.mc_test(_RE36, J.fcall(renderAll_3, ["rg open again"]))])
			var bad_3 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.sk(J.g((bad_3.get("rival") if bad_3 is Dictionary else J.g(bad_3, "rival")), "arc"), "gu", (-4.0))
			J.sk(J.g((bad_3.get("rival") if bad_3 is Dictionary else J.g(bad_3, "rival")), "arc"), "gr", "x")
			var f_4 = J.g(J.g(L_GamePlayer.normalizeSave(bad_3), "rival"), "arc")
			J.fcall(eq_3, [(f_4.get("gu") if f_4 is Dictionary else J.g(f_4, "gu")), 0.0])
			J.fcall(eq_3, [(f_4.get("gr") if f_4 is Dictionary else J.g(f_4, "gr")), 0.0])
		J.fcall(test_3, ["Their gate: chapter 4 opens once their siege is fought; open 7 days, closed 10, then open again", _f193])
		var _f196 = func():
			var _f197 = func():
				J.fcall(fresh_3, [])
				var _g_33 = J.fcall(ch4, [])
				var w_1 = (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))
				J.fcall(ok_3, [L_GameRivalArc.startRivalGate()])
				var r_15 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				J.fcall(eq_3, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), (J.n(w_1) - 1.0)])
				J.fcall(ok_3, [(r_15.get("rg") if r_15 is Dictionary else J.g(r_15, "rg"))])
				J.fcall(eq_3, [(r_15.get("rooms") if r_15 is Dictionary else J.g(r_15, "rooms")), 4.0])
				J.fcall(eq_3, [L_GamePlayer.T_("rgRuns"), 1.0])
				var _f198 = func(e_18 = null):
					return (e_18.get("stash") if e_18 is Dictionary else J.g(e_18, "stash"))
				J.fcall(ok_3, [(J.length_(J.mc_filter((r_15.get("enemies") if r_15 is Dictionary else J.g(r_15, "enemies")), _f198)) >= 3.0), "their newest dead"])
				J.fcall(ok_3, [(J.length_((r_15.get("enemies") if r_15 is Dictionary else J.g(r_15, "enemies"))) >= 3.0)])
				var _stats = J.gi((r_15.get("enemies") if r_15 is Dictionary else J.g(r_15, "enemies")), 0.0)
				J.fcall(killAll, [])
				J.fcall(eq_3, [(r_15.get("doors") if r_15 is Dictionary else J.g(r_15, "doors")), null, "no doors"])
				J.fcall(eq_3, [(r_15.get("event") if r_15 is Dictionary else J.g(r_15, "event")), null, "no events"])
				var before = J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
				L_GameRivalTrials.rivalTheft(r_15)
				J.fcall(eq_3, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), before])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				if r_15 is Dictionary: r_15["room"] = 1.0
				else: J.sk(r_15, "room", 1.0)
				if r_15 is Dictionary: r_15["corpses"] = []
				else: J.sk(r_15, "corpses", [])
				L_GameRuns.spawnRoom()
				var _f199 = func(e_19 = null):
					return J.eq((e_19.get("name") if e_19 is Dictionary else J.g(e_19, "name")), "Mine B")
				J.fcall(ok_3, [J.mc_some((r_15.get("enemies") if r_15 is Dictionary else J.g(r_15, "enemies")), _f199), "the ones that were yours"])
				J.fcall(killAll, [])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				if r_15 is Dictionary: r_15["room"] = 2.0
				else: J.sk(r_15, "room", 2.0)
				if r_15 is Dictionary: r_15["corpses"] = []
				else: J.sk(r_15, "corpses", [])
				L_GameRuns.spawnRoom()
				var _f200 = func(e_20 = null):
					return ((e_20.get("stash") if e_20 is Dictionary else J.g(e_20, "stash")) if J.t((e_20.get("elite") if e_20 is Dictionary else J.g(e_20, "elite"))) else (e_20.get("elite") if e_20 is Dictionary else J.g(e_20, "elite")))
				J.fcall(ok_3, [J.mc_some((r_15.get("enemies") if r_15 is Dictionary else J.g(r_15, "enemies")), _f200), "their best as an elite"])
				J.fcall(killAll, [])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				if r_15 is Dictionary: r_15["room"] = 3.0
				else: J.sk(r_15, "room", 3.0)
				if r_15 is Dictionary: r_15["corpses"] = []
				else: J.sk(r_15, "corpses", [])
				L_GameRuns.spawnRoom()
				var _f201 = func(e_21 = null):
					return (e_21.get("rgLt") if e_21 is Dictionary else J.g(e_21, "rgLt"))
				var lt = J.mc_find((r_15.get("enemies") if r_15 is Dictionary else J.g(r_15, "enemies")), _f201)
				J.fcall(ok_3, [(J.mc_test(_RE37, (lt.get("name") if lt is Dictionary else J.g(lt, "name"))) if J.t(((lt.get("boss") if lt is Dictionary else J.g(lt, "boss")) if (lt is Array or lt is Dictionary or (lt and lt == lt)) else lt)) else ((lt.get("boss") if lt is Dictionary else J.g(lt, "boss")) if (lt is Array or lt is Dictionary or (lt and lt == lt)) else lt)), ("the lieutenant: " + J.s(((lt.get("name") if lt is Dictionary else J.g(lt, "name")) if (lt is Array or lt is Dictionary or (lt and lt == lt)) else lt)))])
				J.fcall(killAll, [])
				J.fcall(eq_3, [J.g(L_GameRivalArc.arc(), "ch"), 5.0])
				J.fcall(eq_3, [J.g(L_GameRivalArc.arc(), "rd"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)])
				J.fcall(eq_3, [L_GamePlayer.T_("rgClears"), 1.0])
				var _f202 = func(e_22 = null):
					return J.mc_test(_RE38, (e_22.get("m") if e_22 is Dictionary else J.g(e_22, "m")))
				J.fcall(ok_3, [J.mc_some((r_15.get("events") if r_15 is Dictionary else J.g(r_15, "events")), _f202)])
				J.fcall(invariants_3, ["rival gate"])
			var _f203 = func():
				J.fcall(fresh_3, [])
				J.fcall(ch4, [])
				L_GameRivalArc.startRivalGate()
				var c_6 = J.call_static("Object", "assign", [J.fcall(corpse_3, []), {"recl": 1.0}])
				var plain = J.fcall(corpse_3, [])
				var _t204 = ((J.n(L_GameRuns.raiseChance(c_6)) - J.n(L_GameRuns.raiseChance(plain))) > 0.0)
				J.fcall(eq_3, [(_t204 if (_t204 is Array or _t204 is Dictionary or (_t204 and _t204 == _t204)) else J.ge(L_GameRuns.raiseChance(plain), L_GameRuns.RAISE_MAX)), true])
				J.fcall(eq_3, [L_GameRivalArc.rgRaise(c_6), L_GameRivalArc.ARC_RECL_RAISE])
				J.fcall(eq_3, [L_GameRivalArc.rgRaise(plain), 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				J.fcall(eq_3, [L_GameRivalArc.rgRaise(c_6), 0.0, "only in their gate"])
				var _f205 = func():
					return false
				L_GameRivalArc.rivalArcOn = _f205
				var _xs206 = J.exc_save()
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				pass
				if J.exc == null:
					J.fcall(ok_3, [(not J.t(L_GameRivalArc.rgOpen()))])
					pass
					if J.exc == null:
						J.fcall(ok_3, [(not J.t(L_GameRivalArc.startRivalGate()))])
						pass
						if J.exc == null:
							J.fcall(eq_3, [L_GameRivalArc.arcGateHTML(), ""])
							pass
				var _f207 = func():
					return true
				L_GameRivalArc.rivalArcOn = _f207
				J.exc_restore(_xs206)
			return J.fcall(J.get_global("steps"), [["four rooms of their stolen dead, yours first, their best as an elite, a lieutenant shaped like your strongest", _f197], ["a stolen body killed there rises easier; nothing opens with the arc off", _f203]])
		J.fcall(test_3, ["Their gate: four rooms of their stolen dead, yours first, their best as an elite, a lieutenant shaped like your strongest (and 1 more)", _f196])
		var _f208 = func():
			var _f209 = func():
				J.fcall(fresh_3, [])
				J.fcall(ch4, [])
				L_GameRivalArc.arcOpen(5.0)
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				J.fcall(ok_3, [(not J.t(L_GameRivalArc.reckReady())), "from tomorrow"])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = J.g(L_GameRivalArc.arc(), "rd")
				else: J.sk(L_GameData.S, "day", J.g(L_GameRivalArc.arc(), "rd"))
				J.fcall(ok_3, [L_GameRivalArc.reckReady()])
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
				else: J.sk(L_UiIcons.ui, "gsub", "open")
				J.fcall(ok_3, [J.mc_test(_RE39, J.fcall(renderAll_3, ["reckoning"]))])
				J.fcall(ok_3, [L_GameRivalArc.startReckoning()])
				var r_16 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				var _f210 = func(x_27 = null):
					return (x_27.get("reck") if x_27 is Dictionary else J.g(x_27, "reck"))
				var e_23 = J.mc_find((r_16.get("enemies") if r_16 is Dictionary else J.g(r_16, "enemies")), _f210)
				J.fcall(ok_3, [((e_23.get("rival") if e_23 is Dictionary else J.g(e_23, "rival")) if J.t((e_23 if J.t((r_16.get("rk") if r_16 is Dictionary else J.g(r_16, "rk"))) else (r_16.get("rk") if r_16 is Dictionary else J.g(r_16, "rk")))) else (e_23 if J.t((r_16.get("rk") if r_16 is Dictionary else J.g(r_16, "rk"))) else (r_16.get("rk") if r_16 is Dictionary else J.g(r_16, "rk"))))])
				J.fcall(ok_3, [((J.length_((e_23.get("kit") if e_23 is Dictionary else J.g(e_23, "kit"))) >= 5.0) if J.t((e_23.get("kit") if e_23 is Dictionary else J.g(e_23, "kit"))) else (e_23.get("kit") if e_23 is Dictionary else J.g(e_23, "kit"))), "every move"])
				J.fcall(ok_3, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "rarc5d")])
				var _f211 = func(x_28 = null):
					return ((x_28.get("follower") if x_28 is Dictionary else J.g(x_28, "follower")) if J.t((not J.eq(x_28, e_23))) else (not J.eq(x_28, e_23)))
				var fol = J.length_(J.mc_filter((r_16.get("enemies") if r_16 is Dictionary else J.g(r_16, "enemies")), _f211))
				J.fcall(ok_3, [J.gt(fol, 0.0), "followers"])
				if e_23 is Dictionary: e_23["hp"] = J.m_floor((J.n((e_23.get("maxHp") if e_23 is Dictionary else J.g(e_23, "maxHp"))) * 0.45))
				else: J.sk(e_23, "hp", J.m_floor((J.n((e_23.get("maxHp") if e_23 is Dictionary else J.g(e_23, "maxHp"))) * 0.45)))
				var h0 = (e_23.get("hp") if e_23 is Dictionary else J.g(e_23, "hp"))
				L_GamePhasesTown.checkPhase()
				J.fcall(ok_3, [(e_23.get("phase2") if e_23 is Dictionary else J.g(e_23, "phase2"))])
				var _f212 = func(x_29 = null):
					return (x_29.get("follower") if x_29 is Dictionary else J.g(x_29, "follower"))
				J.fcall(eq_3, [J.length_(J.mc_filter((r_16.get("enemies") if r_16 is Dictionary else J.g(r_16, "enemies")), _f212)), 0.0, "burned"])
				J.fcall(eq_3, [(e_23.get("hp") if e_23 is Dictionary else J.g(e_23, "hp")), J.m_min_v([(e_23.get("maxHp") if e_23 is Dictionary else J.g(e_23, "maxHp")), J.add(h0, J.m_round(((J.n((e_23.get("maxHp") if e_23 is Dictionary else J.g(e_23, "maxHp"))) * J.n(L_GameRivalArc.ARC_LAST_HEAL)) * J.n(fol))))])])
				J.fcall(eq_3, [L_GameRuns.canRetry(), false])
				if e_23 is Dictionary: e_23["hp"] = 0.0
				else: J.sk(e_23, "hp", 0.0)
				J.fcall(fix_3, [0.99])
				L_GameRuns.checkDeaths()
				J.fcall(eq_3, [J.g(L_GameRivalArc.arc(), "pick"), 1.0])
				J.fcall(eq_3, [L_GamePlayer.T_("reckWins"), 1.0])
			var _f213 = func():
				J.fcall(fresh_3, [])
				var g_34 = J.fcall(ch5, [])
				var w_2 = J.fcall(benchMob_1, [1.0, {"lvl": 5.0}])
				var s_5 = J.fcall(benchMob_1, [2.0, {"lvl": 30.0}])
				var wins = (g_34.get("wins") if g_34 is Dictionary else J.g(g_34, "wins"))
				L_GameRivalArc.startReckoning()
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
				else: J.sk(L_GameData.S, "mode", "battle")
				L_GameRuns.flee()
				J.fcall(eq_3, [J.g(L_GameRivalArc.arc(), "rd"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), L_GameRivalArc.ARC_DUEL_WAIT)])
				J.fcall(ok_3, [(not J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), w_2)), "the weakest"])
				J.fcall(ok_3, [J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), s_5)])
				J.fcall(eq_3, [L_GamePlayer.T_("reckLosses"), 1.0])
				J.fcall(eq_3, [J.g(L_GameRivalArc.arc(), "pick"), 0.0])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = J.g(L_GameRivalArc.arc(), "rd")
				else: J.sk(L_GameData.S, "day", J.g(L_GameRivalArc.arc(), "rd"))
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				L_GameRivalArc.startReckoning()
				var _f214 = func(x_30 = null):
					return (x_30.get("reck") if x_30 is Dictionary else J.g(x_30, "reck"))
				var e_24 = J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f214)
				if e_24 is Dictionary: e_24["hp"] = 0.0
				else: J.sk(e_24, "hp", 0.0)
				J.fcall(fix_3, [0.99])
				L_GameRuns.checkDeaths()
				J.fcall(eq_3, [(g_34.get("wins") if g_34 is Dictionary else J.g(g_34, "wins")), wins, "not counted as a challenge win"])
				J.fcall(eq_3, [J.g(L_GameRivalArc.arc(), "pick"), 1.0])
			return J.fcall(J.get_global("steps"), [["the day after, the rival with every move; The Last Page burns their followers to heal", _f209], ["fall or flee and they take a Reserve minion and wait a week; a won duel is no ordinary challenge", _f213]])
		J.fcall(test_3, ["The Reckoning: the day after, the rival with every move; The Last Page burns their followers to heal (and 1 more)", _f208])
		var _f215 = func():
			J.fcall(fresh_3, [])
			var g_35 = J.fcall(ch5, [])
			var _o216 = L_GameRivalArc.arc()
			var _t217 = 1.0
			if _o216 is Dictionary: _o216["pick"] = _t217
			else: J.sk(_o216, "pick", _t217)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			J.fcall(ok_3, [J.mc_test(_RE40, J.fcall(renderAll_3, ["kneels"]))])
			if g_35 is Dictionary: g_35["thefts"] = 3.0
			else: J.sk(g_35, "thefts", 3.0)
			var n_9 = J.length_((g_35.get("stash") if g_35 is Dictionary else J.g(g_35, "stash")))
			var k0 = ((J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))) + J.length_(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])))
			J.fcall(ok_3, [(not J.t(L_GameRivalArc.arcEnd("nope")))])
			J.fcall(ok_3, [L_GameRivalArc.arcEnd("end")])
			J.fcall(eq_3, [J.g(L_GameRivalArc.arc(), "end"), "ended"])
			var _f218 = func(id = null):
				var _f219 = func(it_1 = null):
					return J.eq((it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id")), id)
				return J.fcall(ok_3, [J.mc_some((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f219), id])
			J.mc_forEach(L_GameRivalArc.RIVAL_UQ, _f218)
			J.fcall(eq_3, [J.length_((g_35.get("stash") if g_35 is Dictionary else J.g(g_35, "stash"))), 0.0])
			J.fcall(eq_3, [((J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))) + J.length_(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []))), J.add(k0, n_9)])
			J.fcall(eq_3, [L_GamePlayer.T_("rivalEnded"), 1.0])
			J.fcall(eq_3, [L_GamePlayer.T_("arcClean"), 1.0])
			var _t220 = (J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "r_end") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got")) else J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"))
			J.fcall(ok_3, [(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "r_clean") if (_t220 is Array or _t220 is Dictionary or (_t220 and _t220 == _t220)) else _t220), "Last Word and Not in Their Book"])
			J.fcall(ok_3, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "rend")])
			J.fcall(ok_3, [(not J.t(L_GameRivalArc.arcEnd("spare"))), "once"])
			J.fcall(ok_3, [(not J.t(J.fcall(L_GameRivalTrials.rivalOpen, []))), "the rival is gone"])
			var _o221 = L_GameData.S
			var _t222 = J.add((_o221.get("day") if _o221 is Dictionary else J.g(_o221, "day")), 30.0)
			if _o221 is Dictionary: _o221["day"] = _t222
			else: J.sk(_o221, "day", _t222)
			L_GameRivalTrials.rivalTick()
			J.fcall(eq_3, [L_GameRivalTrials.rivalToday(), false])
			var o_8 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_3, [J.g(J.g((o_8.get("rival") if o_8 is Dictionary else J.g(o_8, "rival")), "arc"), "end"), "ended"])
			J.fcall(invariants_3, ["ended"])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			var old_3 = (g_35.get("name") if g_35 is Dictionary else J.g(g_35, "name"))
			J.fcall(ok_3, [L_GamePlayer.startNGP()])
			J.fcall(ok_3, [(not J.t(J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "end"))), "R36: a new keeper opens a ledger in the next cycle"])
			J.fcall(ok_3, [((not J.eq(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name"), old_3)) if J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name")) else J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name"))])
			J.fcall(ok_3, [(not J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "met")))])
			J.fcall(eq_3, [(L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), null])
		J.fcall(test_3, ["The end: end them and their book is yours (three uniques, every body they hold); no more thefts or challenges", _f215])
		var _f223 = func():
			J.fcall(fresh_3, [])
			var g_36 = J.fcall(ch5, [])
			var _o224 = L_GameRivalArc.arc()
			var _t225 = 1.0
			if _o224 is Dictionary: _o224["pick"] = _t225
			else: J.sk(_o224, "pick", _t225)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if g_36 is Dictionary: g_36["thefts"] = 9.0
			else: J.sk(g_36, "thefts", 9.0)
			var name_2 = (g_36.get("name") if g_36 is Dictionary else J.g(g_36, "name"))
			J.fcall(ok_3, [L_GameRivalArc.arcEnd("spare")])
			J.fcall(eq_3, [J.g(L_GameRivalArc.arc(), "end"), "spared"])
			J.fcall(eq_3, [L_GamePlayer.T_("rivalSpared"), 1.0])
			J.fcall(eq_3, [L_GamePlayer.T_("arcClean"), 0.0])
			J.fcall(ok_3, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "r_spare")])
			J.fcall(ok_3, [(J.eq(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name"), name_2) if J.t((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally"))) else (L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")))])
			J.fcall(ok_3, [L_GameRivalArc.allyOn(), "R36: from the day they kneel"])
			L_GameAfter.SUCC_ON = false
			J.fcall(ok_3, [(not J.t(L_GameRivalArc.allyOn())), "not this cycle without R36"])
			L_GameAfter.SUCC_ON = true
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			J.fcall(ok_3, [L_GamePlayer.startNGP()])
			J.fcall(ok_3, [L_GameRivalArc.allyOn()])
			J.fcall(ok_3, [(J.length_(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "stash")) > 0.0)])
			var b_11 = L_GameRivalArc.allyOffer()
			J.fcall(ok_3, [b_11])
			var m_17 = J.fcall(benchMob_1, [J.m_min_v([(b_11.get("rankI") if b_11 is Dictionary else J.g(b_11, "rankI")), 4.0]), {"lvl": 5.0}])
			if m_17 is Dictionary: m_17["rankI"] = (b_11.get("rankI") if b_11 is Dictionary else J.g(b_11, "rankI"))
			else: J.sk(m_17, "rankI", (b_11.get("rankI") if b_11 is Dictionary else J.g(b_11, "rankI")))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(ok_3, [L_GameRivalArc.allyCan(m_17)])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
			else: J.sk(L_UiIcons.ui, "gsub", "open")
			J.fcall(ok_3, [J.mc_test(_RE41, J.fcall(renderAll_3, ["ally"]))])
			J.fcall(ok_3, [L_GameRivalArc.allyTrade((m_17.get("uid") if m_17 is Dictionary else J.g(m_17, "uid")))])
			J.fcall(ok_3, [(not J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_17))])
			var _f226 = func(x_31 = null):
				return (J.eq((x_31.get("name") if x_31 is Dictionary else J.g(x_31, "name")), (m_17.get("nick") if m_17 is Dictionary else J.g(m_17, "nick"))) if J.t(J.eq((x_31.get("name") if x_31 is Dictionary else J.g(x_31, "name")), (m_17.get("nick") if m_17 is Dictionary else J.g(m_17, "nick")))) else J.eq((x_31.get("base") if x_31 is Dictionary else J.g(x_31, "base")), ((m_17.get("kind") if m_17 is Dictionary else J.g(m_17, "kind")) if J.t((m_17.get("kind") if m_17 is Dictionary else J.g(m_17, "kind"))) else (m_17.get("name") if m_17 is Dictionary else J.g(m_17, "name")))))
			J.fcall(ok_3, [J.mc_some(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "stash"), _f226)])
			J.fcall(eq_3, [L_GameRivalArc.allyOffer(), null, "once a week"])
			J.fcall(eq_3, [L_GamePlayer.T_("allyTrades"), 1.0])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = {"crypt": 3.0, "forge": 3.0, "altar": 3.0, "ossuary": 3.0}
			else: J.sk(L_GameData.S, "build", {"crypt": 3.0, "forge": 3.0, "altar": 3.0, "ossuary": 3.0})
			J.fcall(setLvl_3, [20.0])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", J.call_static("Object", "assign", [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), {"0": 1.0, "1": 1.0, "2": 1.0}]))
			L_GamePhasesTown.siegeTick()
			J.sk((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
			else: J.sk(L_GameData.S, "watches", 0.0)
			L_GamePlayer.endDay()
			if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"):
				L_GamePhasesTown.beginSiege()
				J.fcall(eq_3, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"), 1.0, "they hold the first wave"])
				J.fcall(eq_3, [L_GamePlayer.T_("allyAid"), 1.0])
				pass
			var o_9 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq_3, [J.call_static("JSON", "stringify", [(o_9.get("ally") if o_9 is Dictionary else J.g(o_9, "ally"))]), J.call_static("JSON", "stringify", [(L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally"))])])
			J.fcall(eq_3, [J.g(L_GamePlayer.normalizeSave(J.call_static("Object", "assign", [J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]), {"ally": {"name": "Nobody"}}])), "ally"), null])
			J.fcall(invariants_3, ["ally"])
		J.fcall(test_3, ["The end: spare them and they stand with you next cycle: a weekly trade and the first wave of a siege", _f223])
		var _f227 = func():
			J.fcall(fresh_3, [])
			J.fcall(setLvl_3, [60.0])
			var _f228 = func(id_1 = null):
				var it_2 = L_GameRuns.addItem(id_1)
				L_GameRuns.equip((it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u")))
			J.mc_forEach(["r1", "r2", "r3"], _f228)
			J.fcall(eq_3, [L_GameGateRules.usetCount(((float(L_GameGateRules.USET.size()) if L_GameGateRules.USET is Array else J.length_(L_GameGateRules.USET)) - 1.0)), 3.0])
			J.fcall(ok_3, [L_GameRivalArc.rivalBook()])
			var m_18 = J.fcall(mkMinion_3, [{"lvl": 40.0}])
			if m_18 is Dictionary: m_18["recl"] = 1.0
			else: J.sk(m_18, "recl", 1.0)
			var plain_1 = J.fcall(mkMinion_3, [{"lvl": 40.0}])
			L_GamePlayer.syncArmy()
			J.fcall(ok_3, [J.gt((m_18.get("maxHp") if m_18 is Dictionary else J.g(m_18, "maxHp")), ((J.n((plain_1.get("maxHp") if plain_1 is Dictionary else J.g(plain_1, "maxHp"))) * J.n(J.add(J.add(1.0, L_GameRivalArc.RECL_K), L_GameRivalArc.BOOK_K))) - 2.0)), "Reclaimed +15% with the book"])
			var r_17 = {"room": 0.0}
			J.fcall(eq_3, [L_GameRivalArc.quillK(r_17, 1.0), 2.0])
			J.fcall(eq_3, [L_GameRivalArc.quillK(r_17, 1.0), 1.0, "once a room"])
			if r_17 is Dictionary: r_17["room"] = 1.0
			else: J.sk(r_17, "room", 1.0)
			J.fcall(eq_3, [L_GameRivalArc.quillK(r_17, 0.0), 1.0, "no trophy, no double"])
			J.fcall(eq_3, [L_GameRivalArc.quillK(r_17, 1.0), 2.0])
			J.fcall(arena_3, [[J.fcall(foe_3, [])]])
			var d_3 = J.fcall(mkMinion_3, [{"lvl": 5.0}])
			J.fcall(ok_3, [L_GameRivalArc.secondHand(d_3, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))])
			J.fcall(ok_3, [(not J.t(L_GameRivalArc.secondHand(d_3, (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))))), "once a run"])
			J.fcall(eq_3, [L_GamePlayer.T_("secondHand"), 1.0])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "reclaimed", 40.0)
			J.fcall(eq_3, [L_GameRivalArc.twoBooks(), L_GameRivalArc.TWO_BOOKS_MAX])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "reclaimed", 4.0)
			J.fcall(eq_3, [L_GameRivalArc.twoBooks(), 4.0])
			J.fcall(eq_3, [L_GamePhasesTown.uniqHeart("r1"), ("b:" + J.s(J.gi(J.g((L_GameData.DUNGEONS[5] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 5 else J.gi(L_GameData.DUNGEONS, 5.0)), "boss"), 0.0)))])
			J.fcall(eq_3, [L_GameGateRules.setCount(5.0), 0.0, "the rival's pieces count only toward their own set"])
			J.fcall(ok_3, [L_GamePhasesTown.awakenCost(J.g((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "weapon"))])
		J.fcall(test_3, ["The rival's uniques: Pickpocket, Second Hand, Two Books and the Rival's Book", _f227])
	J.fcall(_f181, [])
	var _f229 = func():
		var _d230 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d230.get("test") if _d230 is Dictionary else J.g(_d230, "test"))
		var ok_4 = (_d230.get("ok") if _d230 is Dictionary else J.g(_d230, "ok"))
		var eq_4 = (_d230.get("eq") if _d230 is Dictionary else J.g(_d230, "eq"))
		var fix_4 = (_d230.get("fix") if _d230 is Dictionary else J.g(_d230, "fix"))
		var fresh_4 = (_d230.get("fresh") if _d230 is Dictionary else J.g(_d230, "fresh"))
		var setLvl_4 = (_d230.get("setLvl") if _d230 is Dictionary else J.g(_d230, "setLvl"))
		var mkMinion_4 = (_d230.get("mkMinion") if _d230 is Dictionary else J.g(_d230, "mkMinion"))
		var renderAll_4 = (_d230.get("renderAll") if _d230 is Dictionary else J.g(_d230, "renderAll"))
		var invariants_4 = (_d230.get("invariants") if _d230 is Dictionary else J.g(_d230, "invariants"))
		var _f231 = func():
			J.fcall(setLvl_4, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0})
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), "Tunnel Rat", 5.0)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRivalTrials.rivalTick()
			return (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))
		var meet_4 = _f231
		var _f232 = func(di_12 = null):
			var _f233 = func(m_19 = null):
				return (not J.eq((m_19[1] if m_19 is Array and m_19.size() > 1 else J.gi(m_19, 1.0)), "mender"))
			return J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, di_12), "mobs"), _f233)
		var mob_3 = _f232
		var _f234 = func(di_13 = null, o_10 = null):
			var m_20 = J.fcall(mob_3, [di_13])
			return J.call_static("Object", "assign", [{"base": (m_20[0] if m_20 is Array and m_20.size() > 0 else J.gi(m_20, 0.0)), "name": (m_20[0] if m_20 is Array and m_20.size() > 0 else J.gi(m_20, 0.0)), "role": (m_20[1] if m_20 is Array and m_20.size() > 1 else J.gi(m_20, 1.0)), "rankI": di_13, "hf": (m_20[2] if m_20 is Array and m_20.size() > 2 else J.gi(m_20, 2.0)), "af": (m_20[3] if m_20 is Array and m_20.size() > 3 else J.gi(m_20, 3.0)), "elite": false, "di": di_13, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}, (o_10 if (o_10 is Array or o_10 is Dictionary or (o_10 and o_10 == o_10)) else {})])
		var rec_3 = _f234
		var _f235 = func():
			var g_37 = J.fcall(meet_4, [])
			if g_37 is Dictionary: g_37["arc"] = L_GameRivalArc.arcFix({"ch": 3.0, "rs": 1.0, "op": {"2": 1.0, "3": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}}, g_37)
			else: J.sk(g_37, "arc", L_GameRivalArc.arcFix({"ch": 3.0, "rs": 1.0, "op": {"2": 1.0, "3": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}}, g_37))
			if g_37 is Dictionary: g_37["stash"] = [J.fcall(rec_3, [0.0, {"name": "Old A", "day": 1.0}]), J.fcall(rec_3, [1.0, {"name": "B", "day": 2.0}])]
			else: J.sk(g_37, "stash", [J.fcall(rec_3, [0.0, {"name": "Old A", "day": 1.0}]), J.fcall(rec_3, [1.0, {"name": "B", "day": 2.0}])])
			J.fcall(mkMinion_4, [{"lvl": 40.0, "role": "striker"}])
			L_GameRivalArc.arcOpen(4.0)
			L_GameRivalArc.arcOpen(5.0)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = J.g(L_GameRivalArc.arc(), "rd")
			else: J.sk(L_GameData.S, "day", J.g(L_GameRivalArc.arc(), "rd"))
			var _o236 = L_GameRivalArc.arc()
			var _t237 = 1.0
			if _o236 is Dictionary: _o236["pick"] = _t237
			else: J.sk(_o236, "pick", _t237)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			return g_37
		var ch5_1 = _f235
		var _f238 = func():
			var g_38 = J.fcall(ch5_1, [])
			J.fcall(ok_4, [L_GameRivalArc.arcEnd("end")])
			return g_38
		var ended = _f238
		var _f239 = func():
			var g_39 = J.fcall(ch5_1, [])
			J.fcall(ok_4, [L_GameRivalArc.arcEnd("spare")])
			return g_39
		var spared = _f239
		var _f240 = func():
			var s_6 = J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "succ")
			if L_GameData.S is Dictionary: L_GameData.S["day"] = (s_6.get("arr") if s_6 is Dictionary else J.g(s_6, "arr"))
			else: J.sk(L_GameData.S, "day", (s_6.get("arr") if s_6 is Dictionary else J.g(s_6, "arr")))
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			L_GameRivalTrials.rivalTick()
			return s_6
		var arrive = _f240
		var _f241 = func():
			return {"log": [], "events": [], "spoils": [], "lostLoot": [], "enemies": [], "di": 0.0}
		var run_1 = _f241
		var _f242 = func():
			var _t243 = J.fcall(run_1, [])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = _t243
			else: J.sk(L_GameData.S, "run", _t243)
			var r_18 = _t243
			L_GameRivalTrials.rivalBeaten({}, r_18)
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			return r_18
		var beat = _f242
		var _f244 = func():
			J.fcall(fresh_4, [])
			var g_40 = J.fcall(ended, [])
			var s_7 = J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "succ")
			J.fcall(ok_4, [((s_7.get("name") if s_7 is Dictionary else J.g(s_7, "name")) if (s_7 is Array or s_7 is Dictionary or (s_7 and s_7 == s_7)) else s_7), "a record waits"])
			J.fcall(eq_4, [(s_7.get("arr") if s_7 is Dictionary else J.g(s_7, "arr")), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), L_GameAfter.SUCC_WAIT)])
			J.fcall(ok_4, [(not J.t(L_GameAfter.succLive()))])
			J.fcall(ok_4, [(not J.t(J.fcall(L_GameRivalTrials.rivalOpen, []))), "nobody steals in the wait"])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = (J.n((s_7.get("arr") if s_7 is Dictionary else J.g(s_7, "arr"))) - 1.0)
			else: J.sk(L_GameData.S, "day", (J.n((s_7.get("arr") if s_7 is Dictionary else J.g(s_7, "arr"))) - 1.0))
			L_GameRivalTrials.rivalTick()
			J.fcall(ok_4, [(not J.t((s_7.get("met") if s_7 is Dictionary else J.g(s_7, "met")))), "not a day early"])
			J.fcall(arrive, [])
			J.fcall(ok_4, [(L_GameAfter.succLive() if J.t((s_7.get("met") if s_7 is Dictionary else J.g(s_7, "met"))) else (s_7.get("met") if s_7 is Dictionary else J.g(s_7, "met")))])
			J.fcall(eq_4, [L_GameRivalTrials.rv(), s_7, "rv() is theirs"])
			J.fcall(ok_4, [J.fcall(L_GameRivalTrials.rivalOpen, [])])
			J.fcall(eq_4, [L_GamePlayer.T_("succMet"), 1.0])
			J.fcall(ok_4, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "succ1")])
			var _f245 = func(n_10 = null):
				var _t246 = J.mc_includes((n_10.get("m") if n_10 is Dictionary else J.g(n_10, "m")), (s_7.get("name") if s_7 is Dictionary else J.g(s_7, "name")))
				return (J.mc_test(_RE42, (n_10.get("m") if n_10 is Dictionary else J.g(n_10, "m"))) if (_t246 is Array or _t246 is Dictionary or (_t246 and _t246 == _t246)) else _t246)
			J.fcall(ok_4, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f245)])
			L_GameRivalArc.arcTick()
			J.fcall(ok_4, [(J.bor(J.g((s_7.get("arc") if s_7 is Dictionary else J.g(s_7, "arc")), "ch"), 0.0) <= 1.0), "chapter 1 only: no wager, siege or gate"])
			if s_7 is Dictionary: s_7["stash"] = [J.fcall(rec_3, [0.0, {"name": "Stolen X"}]), J.fcall(rec_3, [1.0, {"name": "Stolen Y"}])]
			else: J.sk(s_7, "stash", [J.fcall(rec_3, [0.0, {"name": "Stolen X"}]), J.fcall(rec_3, [1.0, {"name": "Stolen Y"}])])
			var k0_1 = ((J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))) + J.length_(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])))
			var g0 = J.g(L_GameData.S, "gold")
			var own = J.length_(L_GamePlayer.ownedUniques())
			J.fcall(beat, [])
			J.fcall(beat, [])
			J.fcall(ok_4, [L_GameAfter.succLive(), "two losses: still here"])
			var r_19 = J.fcall(beat, [])
			J.fcall(ok_4, [(not J.t(L_GameAfter.succLive())), "gone after the third"])
			J.fcall(eq_4, [(s_7.get("gone") if s_7 is Dictionary else J.g(s_7, "gone")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			J.fcall(eq_4, [L_GamePlayer.T_("succGone"), 1.0])
			J.fcall(eq_4, [L_GamePlayer.T_("succWins"), 3.0])
			J.fcall(eq_4, [J.length_((s_7.get("stash") if s_7 is Dictionary else J.g(s_7, "stash"))), 0.0])
			J.fcall(eq_4, [((J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))) + J.length_(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []))), J.add(k0_1, 2.0), "their stash comes home"])
			var _t247 = J.gt(J.length_(L_GamePlayer.ownedUniques()), own)
			J.fcall(ok_4, [(_t247 if (_t247 is Array or _t247 is Dictionary or (_t247 and _t247 == _t247)) else J.ge(J.g(L_GameData.S, "gold"), J.add(g0, L_GameAfter.SUCC_GOLD))), "a unique or the gold"])
			var _f248 = func(e_25 = null):
				return J.mc_test(_RE43, (e_25.get("m") if e_25 is Dictionary else J.g(e_25, "m")))
			J.fcall(ok_4, [J.mc_some((r_19.get("events") if r_19 is Dictionary else J.g(r_19, "events")), _f248)])
			J.fcall(ok_4, [J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "succ2")])
			J.fcall(ok_4, [(not J.t(J.fcall(L_GameRivalTrials.rivalOpen, []))), "nobody left"])
			J.fcall(eq_4, [L_GameRivalTrials.rv(), (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))])
			var _o249 = L_GameData.S
			var _t250 = J.add((_o249.get("day") if _o249 is Dictionary else J.g(_o249, "day")), 30.0)
			if _o249 is Dictionary: _o249["day"] = _t250
			else: J.sk(_o249, "day", _t250)
			L_GameRivalTrials.rivalTick()
			J.fcall(eq_4, [L_GameRivalTrials.rivalToday(), false])
			J.fcall(invariants_4, ["successor gone"])
			J.fcall(ok_4, [J.eq(J.g((g_40.get("arc") if g_40 is Dictionary else J.g(g_40, "arc")), "end"), "ended")])
		J.fcall(test_4, ["The Successor: waits SUCC_WAIT days after End them, then runs chapter 1 only and leaves after three losses", _f244])
		var _f251 = func():
			var _f252 = func():
				J.fcall(fresh_4, [])
				J.fcall(ended, [])
				var s_8 = J.fcall(arrive, [])
				J.fcall(fix_4, [0.5])
				var a_5 = L_GameRivalTrials.makeRival(1.0, 40.0)
				L_GameAfter.SUCC_ON = false
				var b_12 = L_GameRivalTrials.makeRival(1.0, 40.0)
				L_GameAfter.SUCC_ON = true
				J.fcall(fix_4, [null])
				J.fcall(ok_4, [(J.m_abs((J.div(J.n((a_5.get("maxHp") if a_5 is Dictionary else J.g(a_5, "maxHp"))), J.n((b_12.get("maxHp") if b_12 is Dictionary else J.g(b_12, "maxHp")))) - J.n(L_GameAfter.SUCC_K))) < 0.02), ((("hp " + J.s((a_5.get("maxHp") if a_5 is Dictionary else J.g(a_5, "maxHp")))) + " / ") + J.s((b_12.get("maxHp") if b_12 is Dictionary else J.g(b_12, "maxHp"))))])
				J.fcall(ok_4, [(J.m_abs((J.div(J.n((a_5.get("atk") if a_5 is Dictionary else J.g(a_5, "atk"))), J.n((b_12.get("atk") if b_12 is Dictionary else J.g(b_12, "atk")))) - J.n(L_GameAfter.SUCC_K))) < 0.05), "atk"])
				var f_5 = L_GameRivalTrials.rivalFollowers()
				L_GameAfter.SUCC_ON = false
				var f0 = J.m_min_v([(L_GameRivalTrials.RIVAL_FOLLOW[1] if L_GameRivalTrials.RIVAL_FOLLOW is Array and L_GameRivalTrials.RIVAL_FOLLOW.size() > 1 else J.gi(L_GameRivalTrials.RIVAL_FOLLOW, 1.0)), J.add((L_GameRivalTrials.RIVAL_FOLLOW[0] if L_GameRivalTrials.RIVAL_FOLLOW is Array and L_GameRivalTrials.RIVAL_FOLLOW.size() > 0 else J.gi(L_GameRivalTrials.RIVAL_FOLLOW, 0.0)), J.m_floor(J.div(J.n(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "step")), 2.0)))])
				L_GameAfter.SUCC_ON = true
				J.fcall(eq_4, [f_5, (J.m_min_v([(L_GameRivalTrials.RIVAL_FOLLOW[1] if L_GameRivalTrials.RIVAL_FOLLOW is Array and L_GameRivalTrials.RIVAL_FOLLOW.size() > 1 else J.gi(L_GameRivalTrials.RIVAL_FOLLOW, 1.0)), J.add((L_GameRivalTrials.RIVAL_FOLLOW[0] if L_GameRivalTrials.RIVAL_FOLLOW is Array and L_GameRivalTrials.RIVAL_FOLLOW.size() > 0 else J.gi(L_GameRivalTrials.RIVAL_FOLLOW, 0.0)), J.m_floor(J.div(J.n((s_8.get("step") if s_8 is Dictionary else J.g(s_8, "step"))), 2.0)))]) - 1.0)])
				J.fcall(ok_4, [J.ge(f0, 0.0)])
				J.fcall(ok_4, [J.mc_startsWith(L_GameRivalTrials.rivalTaunt("warn", 1.0), ((J.s((s_8.get("name") if s_8 is Dictionary else J.g(s_8, "name"))) + ": \"") + J.s(J.g(J.gi(L_GameAfter.SUCC_LINES, (s_8.get("name") if s_8 is Dictionary else J.g(s_8, "name"))), "warn"))))])
				var _f253 = func(n_11 = null):
					J.fcall(ok_4, [(not J.mc_includes(L_GameRivalTrials.RIVAL_NAMES, n_11)), n_11])
					var _t254 = (J.g(J.gi(L_GameAfter.SUCC_LINES, n_11), "warn") if J.t(J.gi(L_GameAfter.SUCC_LINES, n_11)) else J.gi(L_GameAfter.SUCC_LINES, n_11))
					J.fcall(ok_4, [(J.g(J.gi(L_GameAfter.SUCC_LINES, n_11), "beaten") if (_t254 is Array or _t254 is Dictionary or (_t254 and _t254 == _t254)) else _t254), n_11])
				J.mc_forEach(L_GameAfter.SUCC_NAMES, _f253)
				var names = J.new_obj("Set", [])
				var d_4 = 1.0
				var _first255 = true
				while true:
					if not _first255:
						d_4 = J.n(d_4) + 1.0
						pass
					_first255 = false
					if not (J.lt(d_4, 200.0)):
						break
					J.mc_add(names, J.g(L_GameAfter.succNew(d_4), "name"))
					pass
				J.fcall(ok_4, [J.ge((names.get("size") if names is Dictionary else J.g(names, "size")), 4.0), "the names vary"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
				else: J.sk(L_UiIcons.ui, "tab", "gates")
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = "open"
				else: J.sk(L_UiIcons.ui, "gsub", "open")
				var h_7 = J.fcall(renderAll_4, ["successor"])
				J.fcall(ok_4, [J.mc_includes(h_7, (s_8.get("name") if s_8 is Dictionary else J.g(s_8, "name")))])
			var _f256 = func():
				J.fcall(fresh_4, [])
				L_GameAfter.SUCC_ON = false
				var _xs257 = J.exc_save()
				J.fcall(ended, [])
				pass
				if J.exc == null:
					var _o258 = L_GameData.S
					var _t259 = J.add((_o258.get("day") if _o258 is Dictionary else J.g(_o258, "day")), J.add(L_GameAfter.SUCC_WAIT, 1.0))
					if _o258 is Dictionary: _o258["day"] = _t259
					else: J.sk(_o258, "day", _t259)
					pass
					if J.exc == null:
						L_GameRivalTrials.rivalTick()
						pass
						if J.exc == null:
							J.fcall(ok_4, [(not J.t(L_GameAfter.succLive()))])
							pass
							if J.exc == null:
								J.fcall(ok_4, [(not J.t(J.fcall(L_GameRivalTrials.rivalOpen, [])))])
								pass
								if J.exc == null:
									J.fcall(eq_4, [L_GameRivalTrials.rv(), (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))])
									pass
				L_GameAfter.SUCC_ON = true
				J.exc_restore(_xs257)
				J.fcall(fresh_4, [])
				var g_41 = J.fcall(ended, [])
				var old_4 = (g_41.get("name") if g_41 is Dictionary else J.g(g_41, "name"))
				J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
				J.fcall(ok_4, [L_GamePlayer.startNGP()])
				var _t260 = ((not J.eq(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name"), old_4)) if J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name")) else J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name"))
				J.fcall(ok_4, [(J.mc_includes(L_GameRivalTrials.RIVAL_NAMES, J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "name")) if (_t260 is Array or _t260 is Dictionary or (_t260 and _t260 == _t260)) else _t260)])
				J.fcall(ok_4, [((not J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"))) if J.t((not J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc")))) else (not J.t(J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "end"))))])
				J.fcall(ok_4, [(not J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "succ")))])
			return J.fcall(J.get_global("steps"), [["SUCC_K of the rival's strength, a follower fewer, its own lines, and never a rival's name", _f252], ["off switch keeps the old end; New Game+ after an ended war opens a new keeper's ledger", _f256]])
		J.fcall(test_4, ["C2: the rival hits and is armored like your hardest gate wherever it waits, and it and the sieges grow as you out-level that gate", func():
			var room = func(di, lvl):
				J.fcall(fresh_4, [])
				J.fcall(setLvl_4, [lvl])
				var rv = L_GameRivalTrials.rv()
				rv["name"] = L_GameRivalTrials.RIVAL_NAMES[0]
				rv["met"] = 1.0
				rv["stash"] = []
				L_GameData.S["run"] = J.call_static("Object", "assign", [J.fcall(run_1, []), {"di": di}])
				var list = []
				L_GameRivalTrials.rivalRoom(list, di, 5.0)
				L_GameData.foeScale(list, L_GameGateRules.foeAtkMul(L_GameRivalTrials.powGate(L_GameData.S.run, di)))
				return [list[0].maxHp, list[0].atk, L_GameData.foeArmor()]
			var warren = room.call(0.0, 40.0)
			var deep = room.call(float(L_GamePhasesTown.topGate()), 40.0)
			J.fcall(ok_4, [warren == deep, "the same HP, attack and armor in the first gate and the last (%s, %s)" % [warren, deep]])
			J.fcall(eq_4, [L_GameRivalTrials.powGate({"di": 2.0}, 2.0), 2.0, "an ordinary room keeps its own gate"])
			var late = room.call(0.0, 50.0)
			J.fcall(ok_4, [late[0] > warren[0] * 2.0 and late[1] > warren[1] * 2.0, "ten levels on, it has kept up in HP and attack"])
			var top = float(L_GamePhasesTown.topGate())
			J.fcall(setLvl_4, [float(L_GameData.SAFE[int(top)]) + 5.0])
			J.fcall(eq_4, [L_GameSiege2.siegeGrow(top), 1.0, "a siege near the gate's level is the tier's own"])
			J.fcall(setLvl_4, [float(L_GameData.SAFE[int(top)]) + 20.0])
			J.fcall(ok_4, [L_GameSiege2.siegeGrow(top) > 1.5, "twenty levels past it, the living have grown too"])
			L_GameData.S["run"] = null
		])
		J.fcall(test_4, ["The Successor: SUCC_K of the rival's strength, a follower fewer, its own lines, and never a rival's name (and 1 more)", _f251])
		var _f261 = func():
			J.fcall(fresh_4, [])
			var g_42 = J.fcall(spared, [])
			J.fcall(ok_4, [L_GameRivalArc.allyOn()])
			J.fcall(ok_4, [(not J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "succ"))), "no Successor after a mercy"])
			J.fcall(ok_4, [(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "rally") if J.t(J.g((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")), "rally")) else true)])
			var b_13 = L_GameRivalArc.allyOffer()
			J.fcall(ok_4, [b_13, "a trade this week"])
			var _t262 = J.call_static("Object", "assign", [J.fcall(run_1, []), {"siege": 1.0, "room": 0.0}])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = _t262
			else: J.sk(L_GameData.S, "run", _t262)
			var r_20 = _t262
			J.fcall(ok_4, [L_GameRivalArc.allyAid(r_20)])
			J.fcall(eq_4, [(r_20.get("room") if r_20 is Dictionary else J.g(r_20, "room")), 1.0])
			J.fcall(ok_4, [(not J.t(L_GameRivalArc.allyAid(J.call_static("Object", "assign", [J.fcall(run_1, []), {"room": 0.0}])))), "once a cycle"])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"5": 1.0})
			J.fcall(ok_4, [L_GamePlayer.startNGP()])
			J.fcall(ok_4, [L_GameRivalArc.allyOn(), "still with you"])
			J.fcall(ok_4, [J.eq(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name"), (g_42.get("name") if g_42 is Dictionary else J.g(g_42, "name")))])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = J.fcall(run_1, [])
			else: J.sk(L_GameData.S, "run", J.fcall(run_1, []))
			J.fcall(ok_4, [L_GameRivalArc.allyAid(J.call_static("Object", "assign", [J.fcall(run_1, []), {"room": 0.0}])), "their aid again in the new cycle"])
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
		J.fcall(test_4, ["Spare them: the ally trades and aids in the first cycle; New Game+ keeps them", _f261])
		var _f263 = func():
			J.fcall(fresh_4, [])
			J.fcall(meet_4, [])
			if L_GameData.S is Dictionary: L_GameData.S["nem"] = [{"id": "n1", "name": "Grubb the Hated", "arch": 1.0, "lvl": 20.0, "base": "Tunnel Rat", "rankI": 0.0, "wk": 2.0}]
			else: J.sk(L_GameData.S, "nem", [{"id": "n1", "name": "Grubb the Hated", "arch": 1.0, "lvl": 20.0, "base": "Tunnel Rat", "rankI": 0.0, "wk": 2.0}])
			var d_5 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			var _first264 = true
			while true:
				if not _first264:
					d_5 = J.n(d_5) + 1.0
					pass
				_first264 = false
				if not ((J.lt(d_5, J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 200.0)) and not J.t(J.g(J.gi((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), 0.0), "rc")))):
					break
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d_5
				else: J.sk(L_GameData.S, "day", d_5)
				L_GameAfter.rcDawn()
				pass
			J.fcall(ok_4, [J.g(J.gi((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), 0.0), "rc"), "recruited within a few weeks"])
			J.fcall(eq_4, [L_GamePlayer.T_("nemRecruited"), 1.0])
			var L_ = []
			L_GameAfter.rcFollowers(L_, 0.0, {"lvl": 20.0})
			J.fcall(eq_4, [(float(L_.size()) if L_ is Array else J.length_(L_)), 1.0])
			J.fcall(ok_4, [(J.g((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)), "follower") if J.t(J.g((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)), "rc")) else J.g((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)), "rc"))])
			L_GameAfter.SUCC_ON = false
			var L2 = []
			L_GameAfter.rcFollowers(L2, 0.0, {"lvl": 20.0})
			J.fcall(eq_4, [(float(L2.size()) if L2 is Array else J.length_(L2)), 0.0, "off: none"])
			L_GameAfter.SUCC_ON = true
			J.fcall(fresh_4, [])
			J.fcall(spared, [])
			if L_GameData.S is Dictionary: L_GameData.S["nem"] = [{"id": "n1", "name": "Grubb the Hated", "arch": 1.0, "lvl": 20.0, "base": "Tunnel Rat", "rankI": 0.0, "wk": 3.0}]
			else: J.sk(L_GameData.S, "nem", [{"id": "n1", "name": "Grubb the Hated", "arch": 1.0, "lvl": 20.0, "base": "Tunnel Rat", "rankI": 0.0, "wk": 3.0}])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = (J.m_ceil(J.div(J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), 7.0)) * 7.0)
			else: J.sk(L_GameData.S, "day", (J.m_ceil(J.div(J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), 7.0)) * 7.0))
			L_GameAfter.rcDawn()
			J.fcall(eq_4, [J.g(J.gi((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), 0.0), "wk"), 2.0, "a level weaker"])
			J.fcall(ok_4, [(not J.t(J.g(J.gi((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), 0.0), "rc"))), "nobody recruits"])
			J.fcall(eq_4, [L_GamePlayer.T_("allyHunts"), 1.0])
			J.fcall(fresh_4, [])
			if L_GameData.S is Dictionary: L_GameData.S["nem"] = [{"id": "n1", "name": "Grubb", "arch": 1.0, "lvl": 20.0, "base": "Tunnel Rat", "rankI": 0.0, "wk": 3.0}]
			else: J.sk(L_GameData.S, "nem", [{"id": "n1", "name": "Grubb", "arch": 1.0, "lvl": 20.0, "base": "Tunnel Rat", "rankI": 0.0, "wk": 3.0}])
			var i_5 = 0.0
			var _first265 = true
			while true:
				if not _first265:
					i_5 = J.n(i_5) + 1.0
					pass
				_first265 = false
				if not (J.lt(i_5, 30.0)):
					break
				var _o266 = L_GameData.S
				var _t267 = J.n((_o266.get("day") if _o266 is Dictionary else J.g(_o266, "day")))
				if _o266 is Dictionary: _o266["day"] = _t267 + 1.0
				else: J.sk(_o266, "day", _t267 + 1.0)
				L_GameAfter.rcDawn()
				pass
			J.fcall(ok_4, [(not J.t(J.g(J.gi((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), 0.0), "rc"))), "no rival: no recruit"])
			J.fcall(eq_4, [J.g(J.gi((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), 0.0), "wk"), 3.0, "no ally: no hunt"])
		J.fcall(test_4, ["Arch-nemeses: the rival or the Successor recruits one; their challenge brings it and beating it kills it; the ally hunts instead", _f263])
		var _f268 = func():
			J.fcall(fresh_4, [])
			J.fcall(meet_4, [])
			J.fcall(ok_4, [(not J.t(L_GameAfter.succThieves())), "the rival: R34 already"])
			J.fcall(ok_4, [(not J.t(L_GameAfter.allyGuard()))])
			J.fcall(ok_4, [(not J.t(L_GameAfter.campOpen()))])
			J.sk((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "stash", [J.fcall(rec_3, [0.0])])
			J.fcall(ok_4, [L_GameAfter.cacheOpen(), "the rival holds bodies"])
			J.fcall(eq_4, [L_GameAfter.allyPitK(), 1.0])
			J.fcall(fresh_4, [])
			J.fcall(ended, [])
			J.fcall(ok_4, [(not J.t(L_GameAfter.succThieves()))])
			J.fcall(ok_4, [(not J.t(L_GameAfter.cacheOpen())), "nobody: no cache"])
			J.fcall(arrive, [])
			J.fcall(ok_4, [L_GameAfter.succThieves(), "the Successor sends thieves"])
			var _o269 = L_GameRivalTrials.rv()
			var _t270 = [J.fcall(rec_3, [0.0]), J.fcall(rec_3, [1.0]), J.fcall(rec_3, [0.0, {"name": "Z"}])]
			if _o269 is Dictionary: _o269["stash"] = _t270
			else: J.sk(_o269, "stash", _t270)
			J.fcall(ok_4, [L_GameAfter.cacheOpen()])
			var out = []
			L_GameAfter.afterTargets(out, [0.0, 1.0])
			var _f271 = func(t_2 = null):
				return J.eq((t_2.get("k") if t_2 is Dictionary else J.g(t_2, "k")), "cache")
			J.fcall(ok_4, [J.mc_some(out, _f271)])
			var _f272 = func(t_3 = null):
				return J.eq((t_3.get("k") if t_3 is Dictionary else J.g(t_3, "k")), "camp")
			J.fcall(ok_4, [(not J.mc_some(out, _f272))])
			var n_12 = J.length_(J.g(L_GameRivalTrials.rv(), "stash"))
			var k0_2 = ((J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))) + J.length_(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else [])))
			var msg = L_GameAfter.afterHome({"t": {"k": "cache"}, "won": true, "units": []})
			J.fcall(ok_4, [J.mc_test(_RE44, msg)])
			J.fcall(eq_4, [J.length_(J.g(L_GameRivalTrials.rv(), "stash")), (J.n(n_12) - J.n(L_GameAfter.CACHE_BODIES))])
			J.fcall(eq_4, [((J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))) + J.length_(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []))), J.add(k0_2, L_GameAfter.CACHE_BODIES)])
			J.fcall(eq_4, [L_GameAfter.afterHome({"t": {"k": "cache"}, "won": false, "units": []}), "", "a lost night brings nothing"])
			J.fcall(fresh_4, [])
			J.fcall(spared, [])
			J.fcall(ok_4, [L_GameAfter.allyGuard()])
			J.fcall(ok_4, [L_GameAfter.campOpen()])
			J.fcall(ok_4, [(not J.t(L_GameAfter.cacheOpen()))])
			J.fcall(ok_4, [(not J.t(L_GameAfter.succThieves()))])
			J.fcall(eq_4, [L_GameAfter.allyPitK(), J.add(1.0, L_GameAfter.ALLY_PIT_XP)])
			var o2 = []
			L_GameAfter.afterTargets(o2, [0.0])
			var _f273 = func(t_4 = null):
				return J.eq((t_4.get("k") if t_4 is Dictionary else J.g(t_4, "k")), "camp")
			J.fcall(ok_4, [J.mc_some(o2, _f273)])
			L_GameAfter.SUCC_ON = false
			J.fcall(ok_4, [(not J.t(L_GameAfter.allyGuard()))])
			J.fcall(ok_4, [(not J.t(L_GameAfter.campOpen()))])
			J.fcall(eq_4, [L_GameAfter.allyPitK(), 1.0])
			var o3 = []
			L_GameAfter.afterTargets(o3, [0.0])
			J.fcall(eq_4, [(float(o3.size()) if o3 is Array else J.length_(o3)), 0.0])
			L_GameAfter.SUCC_ON = true
		J.fcall(test_4, ["The restored hooks fire for the right keeper: crypt thieves, the cache, the camp, Pit sparring", _f268])
		var _f274 = func():
			J.fcall(fresh_4, [])
			J.fcall(ended, [])
			J.sk(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "succ"), "gone", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			var _f275 = func():
				return true
			L_GamePhasesTown.siegeOpen = _f275
			var _xs276 = J.exc_save()
			var a_6 = {"n": "Edda", "lvl": 6.0, "loy": 5.0, "tr": "amb"}
			pass
			if J.exc == null:
				if L_GameData.S is Dictionary: L_GameData.S["appr"] = [a_6]
				else: J.sk(L_GameData.S, "appr", [a_6])
				pass
				if J.exc == null:
					J.fcall(fix_4, [0.0])
					pass
					if J.exc == null:
						J.fcall(ok_4, [L_GameAfter.apprInqDefect(a_6)])
						pass
						if J.exc == null:
							J.fcall(fix_4, [null])
							pass
							if J.exc == null:
								J.fcall(ok_4, [(not J.mc_includes((L_GameData.S.get("appr") if L_GameData.S is Dictionary else J.g(L_GameData.S, "appr")), a_6))])
								pass
								if J.exc == null:
									J.fcall(ok_4, [(J.g((L_GameData.S.get("apprFoe") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprFoe")), "inq") if J.t((L_GameData.S.get("apprFoe") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprFoe"))) else (L_GameData.S.get("apprFoe") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprFoe")))])
									pass
									if J.exc == null:
										J.fcall(eq_4, [L_GamePlayer.T_("apprInq"), 1.0])
										pass
										if J.exc == null:
											var fx = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
											pass
											if J.exc == null:
												J.fcall(ok_4, [(J.g((fx.get("apprFoe") if fx is Dictionary else J.g(fx, "apprFoe")), "inq") if J.t((fx.get("apprFoe") if fx is Dictionary else J.g(fx, "apprFoe"))) else (fx.get("apprFoe") if fx is Dictionary else J.g(fx, "apprFoe"))), "kept on load"])
												pass
												if J.exc == null:
													if L_GameData.S is Dictionary: L_GameData.S["run"] = J.fcall(run_1, [])
													else: J.sk(L_GameData.S, "run", J.fcall(run_1, []))
													pass
													if J.exc == null:
														var L__1 = []
														pass
														if J.exc == null:
															L_GameAfter.apprInqWave(L__1, {"room": 1.0, "di": 2.0}, 20.0)
															pass
															if J.exc == null:
																J.fcall(eq_4, [(float(L__1.size()) if L__1 is Array else J.length_(L__1)), 0.0, "only the first wave"])
																pass
																if J.exc == null:
																	L_GameAfter.apprInqWave(L__1, {"room": 0.0, "di": 2.0}, 20.0)
																	pass
																	if J.exc == null:
																		J.fcall(eq_4, [(float(L__1.size()) if L__1 is Array else J.length_(L__1)), 1.0])
																		pass
																		if J.exc == null:
																			var _t277 = (J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "living") if J.t(J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "turncoat")) else J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "turncoat"))
																			J.fcall(ok_4, [(J.mc_test(_RE45, J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "name")) if (_t277 is Array or _t277 is Dictionary or (_t277 and _t277 == _t277)) else _t277)])
																			pass
																			if J.exc == null:
																				J.fcall(ok_4, [(not J.t((L_GameData.S.get("apprFoe") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprFoe"))))])
																				pass
																				if J.exc == null:
																					if L_GameData.S is Dictionary: L_GameData.S["run"] = null
																					else: J.sk(L_GameData.S, "run", null)
																					pass
																					if J.exc == null:
																						J.fcall(fresh_4, [])
																						pass
																						if J.exc == null:
																							J.fcall(meet_4, [])
																							pass
																							if J.exc == null:
																								var b_14 = {"n": "Bo", "lvl": 3.0, "loy": 5.0, "tr": "amb"}
																								pass
																								if J.exc == null:
																									if L_GameData.S is Dictionary: L_GameData.S["appr"] = [b_14]
																									else: J.sk(L_GameData.S, "appr", [b_14])
																									pass
																									if J.exc == null:
																										J.fcall(fix_4, [0.0])
																										pass
																										if J.exc == null:
																											J.fcall(ok_4, [(not J.t(L_GameAfter.apprInqDefect(b_14))), "a living rival takes them instead"])
																											pass
																											if J.exc == null:
																												J.fcall(fix_4, [null])
																												pass
			var _f278 = func():
				var _t279 = (L_GamePhasesTown.townOpen() if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
				var _t280 = (J.ge(L_GamePhasesTown.builtLevels(), L_GamePhasesTown.SIEGE_BUILT) if (_t279 is Array or _t279 is Dictionary or (_t279 and _t279 == _t279)) else _t279)
				return (J.gt(L_GameModes.custK("siege"), 0.0) if (_t280 is Array or _t280 is Dictionary or (_t280 and _t280 == _t280)) else _t280)
			L_GamePhasesTown.siegeOpen = _f278
			J.exc_restore(_xs276)
		J.fcall(test_4, ["The turncoat: with no rival left an Ambitious apprentice goes to the Inquisition and leads a siege's first wave", _f274])
		var _f281 = func():
			J.fcall(fresh_4, [])
			J.fcall(ok_4, [J.mc_includes(L_GameAsc.ASC_IDS, "earlyrival")])
			J.fcall(ok_4, [J.eq(J.g((L_GameAsc.ASC_RULES.get("earlyrival") if L_GameAsc.ASC_RULES is Dictionary else J.g(L_GameAsc.ASC_RULES, "earlyrival")), "name"), "Early Rival")])
			if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 1.0
			else: J.sk(L_GameData.S, "ngp", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": ["earlyrival"]}
			else: J.sk(L_GameData.S, "asc", {"rules": ["earlyrival"]})
			J.fcall(eq_4, [L_GameAfter.rivalAt(), 3.0])
			J.fcall(eq_4, [L_GameAfter.erGold(), L_GameAfter.ER_GOLD])
			J.fcall(meet_4, [])
			J.fcall(ok_4, [J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "met")])
			J.fcall(ok_4, [J.ge(J.g(L_GameRivalArc.arc(), "ch"), 2.0), "chapter 2 from the meeting"])
			J.fcall(fresh_4, [])
			if L_GameData.S is Dictionary: L_GameData.S["ally"] = {"name": (L_GameRivalTrials.RIVAL_NAMES[0] if L_GameRivalTrials.RIVAL_NAMES is Array and L_GameRivalTrials.RIVAL_NAMES.size() > 0 else J.gi(L_GameRivalTrials.RIVAL_NAMES, 0.0)), "ngp": 0.0, "week": 0.0, "aid": (-1.0), "stash": []}
			else: J.sk(L_GameData.S, "ally", {"name": (L_GameRivalTrials.RIVAL_NAMES[0] if L_GameRivalTrials.RIVAL_NAMES is Array and L_GameRivalTrials.RIVAL_NAMES.size() > 0 else J.gi(L_GameRivalTrials.RIVAL_NAMES, 0.0)), "ngp": 0.0, "week": 0.0, "aid": (-1.0), "stash": []})
			var n_13 = 0.0
			var _first282 = true
			while true:
				if not _first282:
					n_13 = J.n(n_13) + 1.0
					pass
				_first282 = false
				if not (J.lt(n_13, 30.0)):
					break
				if L_GameData.S is Dictionary: L_GameData.S["ngp"] = n_13
				else: J.sk(L_GameData.S, "ngp", n_13)
				J.fcall(ok_4, [(not J.mc_includes(L_GameAsc.ascOffer(), "earlyrival")), "not with an ally"])
				pass
			J.fcall(fresh_4, [])
			var seen = false
			var n_14 = 0.0
			var _first283 = true
			while true:
				if not _first283:
					n_14 = J.n(n_14) + 1.0
					pass
				_first283 = false
				if not ((J.lt(n_14, 30.0) and not (seen is Array or seen is Dictionary or (seen and seen == seen)))):
					break
				if L_GameData.S is Dictionary: L_GameData.S["ngp"] = n_14
				else: J.sk(L_GameData.S, "ngp", n_14)
				seen = J.mc_includes(L_GameAsc.ascOffer(), "earlyrival")
				pass
			J.fcall(ok_4, [seen, "offered without one"])
		J.fcall(test_4, ["Early Rival: offered in ascension, starts at chapter 2 after three clears, pays 10% more; never offered with an ally", _f281])
		var _f284 = func():
			var _f285 = func():
				var _f286 = func(o_11 = null):
					return (o_11[1] if o_11 is Array and o_11.size() > 1 else J.gi(o_11, 1.0))
				return ((J.s(J.g((L_GameGateRules.EVENTS.get("thief") if L_GameGateRules.EVENTS is Dictionary else J.g(L_GameGateRules.EVENTS, "thief")), "text")) + " ") + J.mc_join(J.mc_map(J.g((L_GameGateRules.EVENTS.get("thief") if L_GameGateRules.EVENTS is Dictionary else J.g(L_GameGateRules.EVENTS, "thief")), "opts"), _f286), " "))
			var T_ = _f285
			J.fcall(fresh_4, [])
			var g_43 = J.fcall(meet_4, [])
			J.fcall(ok_4, [J.mc_test(_RE46, J.fcall(T_, []))])
			J.fcall(fresh_4, [])
			var e_26 = J.fcall(ended, [])
			J.fcall(ok_4, [J.mc_test(_RE47, J.fcall(T_, []))])
			J.fcall(ok_4, [(not J.mc_includes(J.fcall(T_, []), (e_26.get("name") if e_26 is Dictionary else J.g(e_26, "name")))), "never the dead rival"])
			J.fcall(arrive, [])
			var _t287 = J.mc_includes(J.fcall(T_, []), J.g(L_GameRivalTrials.rv(), "name"))
			J.fcall(ok_4, [((not J.mc_includes(J.fcall(T_, []), (e_26.get("name") if e_26 is Dictionary else J.g(e_26, "name")))) if (_t287 is Array or _t287 is Dictionary or (_t287 and _t287 == _t287)) else _t287)])
			J.fcall(fresh_4, [])
			var s_9 = J.fcall(spared, [])
			J.fcall(ok_4, [J.mc_includes(J.fcall(T_, []), (J.s((s_9.get("name") if s_9 is Dictionary else J.g(s_9, "name"))) + "'s courier"))])
			J.fcall(ok_4, [(not J.mc_test(_RE48, J.fcall(T_, []))), "no fight with an ally"])
			J.fcall(fix_4, [0.0])
			var res = L_GameAfter.thiefAlly(J.fcall(run_1, []))
			J.fcall(fix_4, [null])
			J.fcall(ok_4, [(J.eq((res.get("c") if res is Dictionary else J.g(res, "c")), "ok") if (res is Array or res is Dictionary or (res and res == res)) else res)])
			J.fcall(eq_4, [L_GamePlayer.T_("allyCourier"), 1.0])
			J.fcall(fresh_4, [])
			J.fcall(spared, [])
			L_GameAfter.SUCC_ON = false
			J.fcall(ok_4, [J.mc_test(_RE46, J.fcall(T_, [])), "off: the old text"])
			J.fcall(eq_4, [L_GameAfter.thiefAlly(J.fcall(run_1, [])), null])
			L_GameAfter.SUCC_ON = true
			J.fcall(ok_4, [g_43])
		J.fcall(test_4, ["The valley's thief speaks for whoever is there: rival, Successor, ally, nobody", _f284])
		var _f288 = func():
			J.fcall(fresh_4, [])
			J.fcall(ended, [])
			var bad_4 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			J.del((bad_4.get("rival") if bad_4 is Dictionary else J.g(bad_4, "rival")), "succ")
			var o_12 = L_GamePlayer.normalizeSave(bad_4)
			J.fcall(ok_4, [(J.mc_includes(L_GameAfter.SUCC_NAMES, J.g(J.g((o_12.get("rival") if o_12 is Dictionary else J.g(o_12, "rival")), "succ"), "name")) if J.t(J.g((o_12.get("rival") if o_12 is Dictionary else J.g(o_12, "rival")), "succ")) else J.g((o_12.get("rival") if o_12 is Dictionary else J.g(o_12, "rival")), "succ"))])
			J.fcall(eq_4, [J.g(J.g((o_12.get("rival") if o_12 is Dictionary else J.g(o_12, "rival")), "succ"), "arr"), J.add(J.g(J.g((o_12.get("rival") if o_12 is Dictionary else J.g(o_12, "rival")), "arc"), "ed"), L_GameAfter.SUCC_WAIT)])
			J.fcall(fresh_4, [])
			J.fcall(ended, [])
			J.fcall(arrive, [])
			var _o289 = L_GameRivalTrials.rv()
			var _t290 = [J.fcall(rec_3, [0.0])]
			if _o289 is Dictionary: _o289["stash"] = _t290
			else: J.sk(_o289, "stash", _t290)
			var _o291 = L_GameRivalTrials.rv()
			var _t292 = 1.0
			if _o291 is Dictionary: _o291["wins"] = _t292
			else: J.sk(_o291, "wins", _t292)
			var j = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
			var r_21 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [j])]))
			J.fcall(eq_4, [J.call_static("JSON", "stringify", [J.g((r_21.get("rival") if r_21 is Dictionary else J.g(r_21, "rival")), "succ")]), J.call_static("JSON", "stringify", [J.g(J.g(L_GamePlayer.normalizeSave(r_21), "rival"), "succ")]), "stable"])
			J.fcall(eq_4, [J.g(J.g((r_21.get("rival") if r_21 is Dictionary else J.g(r_21, "rival")), "succ"), "name"), J.g(J.g((j.get("rival") if j is Dictionary else J.g(j, "rival")), "succ"), "name")])
			J.fcall(eq_4, [J.g(J.g((r_21.get("rival") if r_21 is Dictionary else J.g(r_21, "rival")), "succ"), "wins"), 1.0])
			J.fcall(eq_4, [J.length_(J.g(J.g((r_21.get("rival") if r_21 is Dictionary else J.g(r_21, "rival")), "succ"), "stash")), 1.0])
			var w_3 = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [j])])
			J.sk(J.g((w_3.get("rival") if w_3 is Dictionary else J.g(w_3, "rival")), "succ"), "name", "Nobody")
			J.sk(J.g((w_3.get("rival") if w_3 is Dictionary else J.g(w_3, "rival")), "succ"), "arr", (-5.0))
			J.sk(J.g((w_3.get("rival") if w_3 is Dictionary else J.g(w_3, "rival")), "succ"), "gone", "x")
			var f_6 = J.g(J.g(L_GamePlayer.normalizeSave(w_3), "rival"), "succ")
			J.fcall(ok_4, [J.mc_includes(L_GameAfter.SUCC_NAMES, (f_6.get("name") if f_6 is Dictionary else J.g(f_6, "name")))])
			J.fcall(eq_4, [(f_6.get("arr") if f_6 is Dictionary else J.g(f_6, "arr")), 0.0])
			J.fcall(eq_4, [(f_6.get("gone") if f_6 is Dictionary else J.g(f_6, "gone")), 0.0])
			J.fcall(fresh_4, [])
			J.fcall(spared, [])
			var k_3 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(ok_4, [(J.g((k_3.get("ally") if k_3 is Dictionary else J.g(k_3, "ally")), "name") if J.t((k_3.get("ally") if k_3 is Dictionary else J.g(k_3, "ally"))) else (k_3.get("ally") if k_3 is Dictionary else J.g(k_3, "ally")))])
			L_GameData.S = k_3
			J.fcall(ok_4, [L_GameRivalArc.allyOn(), "an ally from the load"])
		J.fcall(test_4, ["Old saves past the war: an ended rival gets the Successor on load, a spared one an ally now; the record survives a round trip", _f288])
		var _f293 = func():
			J.fcall(fresh_4, [])
			J.fcall(ended, [])
			J.fcall(arrive, [])
			J.fcall(ok_4, [J.mc_test(_RE49, L_GameAfter.succCxHTML())])
			var _f294 = func(id_2 = null):
				return J.fcall(ok_4, [(J.g(J.gi(L_GameFaithStory.STORY_BY, id_2), "m") if J.t(J.gi(L_GameFaithStory.STORY_BY, id_2)) else J.gi(L_GameFaithStory.STORY_BY, id_2)), id_2])
			J.mc_forEach(["succ1", "succ2", "rally"], _f294)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs295 = J.exc_save()
			var t_5 = L_UiView.trText(J.g((L_GameGateRules.EVENTS.get("thief") if L_GameGateRules.EVENTS is Dictionary else J.g(L_GameGateRules.EVENTS, "thief")), "text"))
			pass
			if J.exc == null:
				J.fcall(ok_4, [((not J.eq(t_5, J.g((L_GameGateRules.EVENTS.get("thief") if L_GameGateRules.EVENTS is Dictionary else J.g(L_GameGateRules.EVENTS, "thief")), "text"))) if (t_5 is Array or t_5 is Dictionary or (t_5 and t_5 == t_5)) else t_5), "thief text in Turkish"])
				pass
				if J.exc == null:
					var n_15 = L_UiView.trText("Early Rival")
					pass
					if J.exc == null:
						J.fcall(ok_4, [(not (n_15 is String and n_15 == "Early Rival"))])
						pass
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			J.exc_restore(_xs295)
		J.fcall(test_4, ["After the rival in Turkish, the Codex and the story", _f293])
	J.fcall(_f229, [])
	var _f296 = func():
		var _d297 = J.g(J.builtin("window"), "LOTD_T")
		var test_5 = (_d297.get("test") if _d297 is Dictionary else J.g(_d297, "test"))
		var ok_5 = (_d297.get("ok") if _d297 is Dictionary else J.g(_d297, "ok"))
		var eq_5 = (_d297.get("eq") if _d297 is Dictionary else J.g(_d297, "eq"))
		var _near_3 = (_d297.get("near") if _d297 is Dictionary else J.g(_d297, "near"))
		var fresh_5 = (_d297.get("fresh") if _d297 is Dictionary else J.g(_d297, "fresh"))
		var foe_4 = (_d297.get("foe") if _d297 is Dictionary else J.g(_d297, "foe"))
		var arena_4 = (_d297.get("arena") if _d297 is Dictionary else J.g(_d297, "arena"))
		var mkMinion_5 = (_d297.get("mkMinion") if _d297 is Dictionary else J.g(_d297, "mkMinion"))
		var renderAll_5 = (_d297.get("renderAll") if _d297 is Dictionary else J.g(_d297, "renderAll"))
		var cdx_4 = (_d297.get("cdx") if _d297 is Dictionary else J.g(_d297, "cdx"))
		var _f298 = func(o_13 = null):
			J.fcall(fresh_5, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["nem"] = []
			else: J.sk(L_GameData.S, "nem", [])
			var r_22 = J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 1000000.0, "base": "Tunnel Rat"}])]])
			var e_27 = J.gi((r_22.get("enemies") if r_22 is Dictionary else J.g(r_22, "enemies")), 0.0)
			var m_21 = J.fcall(mkMinion_5, [J.call_static("Object", "assign", [{"lvl": 20.0, "stage": 1.0}, (o_13 if (o_13 is Array or o_13 is Dictionary or (o_13 and o_13 == o_13)) else {})])])
			if m_21 is Dictionary: m_21["traits"] = ["venom"]
			else: J.sk(m_21, "traits", ["venom"])
			if m_21 is Dictionary: m_21["hp"] = 0.0
			else: J.sk(m_21, "hp", 0.0)
			L_GameNemesis.nemDown(e_27, m_21)
			L_GameNemesis.nemMake(e_27, r_22, (e_27.get("nv") if e_27 is Dictionary else J.g(e_27, "nv")))
			return {"r": r_22, "e": e_27, "m": m_21, "n": J.gi((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), 0.0)}
		var born = _f298
		var _f299 = func():
			J.fcall(fresh_5, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["nem"] = []
			else: J.sk(L_GameData.S, "nem", [])
			var r_23 = J.fcall(arena_4, [[J.fcall(foe_4, [{"hp": 1000000.0}])]])
			var e_28 = J.gi((r_23.get("enemies") if r_23 is Dictionary else J.g(r_23, "enemies")), 0.0)
			var m_22 = J.fcall(mkMinion_5, [{"lvl": 20.0, "stage": 0.0}])
			if m_22 is Dictionary: m_22["hp"] = 0.0
			else: J.sk(m_22, "hp", 0.0)
			L_GameNemesis.nemDown(e_28, m_22)
			J.fcall(ok_5, [(not J.t((e_28.get("nv") if e_28 is Dictionary else J.g(e_28, "nv")))), "a plain minion makes no grudge"])
			var g_44 = J.fcall(mkMinion_5, [{"lvl": 20.0, "stage": 2.0}])
			if g_44 is Dictionary: g_44["hp"] = 0.0
			else: J.sk(g_44, "hp", 0.0)
			L_GameNemesis.nemDown(e_28, g_44)
			J.fcall(eq_5, [J.length_((e_28.get("nv") if e_28 is Dictionary else J.g(e_28, "nv"))), 1.0])
			J.fcall(eq_5, [J.g(J.gi((e_28.get("nv") if e_28 is Dictionary else J.g(e_28, "nv")), 0.0), "n"), (g_44.get("nick") if g_44 is Dictionary else J.g(g_44, "nick"))])
			J.fcall(eq_5, [J.g(J.gi((e_28.get("nv") if e_28 is Dictionary else J.g(e_28, "nv")), 0.0), "s"), 2.0])
			J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trial", 1.0)
			var t_6 = J.fcall(foe_4, [{"hp": 9.0}])
			L_GameNemesis.nemDown(t_6, g_44)
			J.fcall(ok_5, [(not J.t((t_6.get("nv") if t_6 is Dictionary else J.g(t_6, "nv")))), "not in a Trial"])
			J.del((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trial")
			var fs = []
			var i_6 = 0.0
			var _first300 = true
			while true:
				if not _first300:
					i_6 = J.n(i_6) + 1.0
					pass
				_first300 = false
				if not (J.lt(i_6, 40.0)):
					break
				var x_32 = J.fcall(foe_4, [{"hp": 1000000.0}])
				if x_32 is Dictionary: x_32["nv"] = [{"n": ("V" + J.s(i_6)), "s": 1.0, "t": "venom"}]
				else: J.sk(x_32, "nv", [{"n": ("V" + J.s(i_6)), "s": 1.0, "t": "venom"}])
				J.mc_push(fs, x_32)
				pass
			if r_23 is Dictionary: r_23["enemies"] = fs
			else: J.sk(r_23, "enemies", fs)
			var R0 = J.g(J.builtin("Math"), "random")
			var drawn = [null]
			drawn[0] = 0.0
			var _f301 = func():
				drawn[0] = J.n(drawn[0]) + 1.0
				return J.fcall(R0, [])
			J.sk(J.builtin("Math"), "random", _f301)
			var _xs302 = J.exc_save()
			L_GameNemesis.nemBirth(r_23)
			pass
			J.sk(J.builtin("Math"), "random", R0)
			J.exc_restore(_xs302)
			J.fcall(ok_5, [(J.le(J.length_((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))), L_GameNemesis.NEM_MAX) if J.t((J.length_((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) > 0.0)) else (J.length_((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) > 0.0)), ((("born, capped at " + J.s(L_GameNemesis.NEM_MAX)) + ": ") + J.s(J.length_((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")))))])
			J.fcall(eq_5, [drawn[0], 0.0, "no Math.random"])
			var _f303 = func(x_33 = null):
				return (not J.t((x_33.get("nv") if x_33 is Dictionary else J.g(x_33, "nv"))))
			J.fcall(ok_5, [J.mc_every(fs, _f303), "every candidate rolled once"])
			var b_15 = J.fcall(born, [{"stage": 3.0}])
			var n_16 = (b_15.get("n") if b_15 is Dictionary else J.g(b_15, "n"))
			J.fcall(ok_5, [J.mc_includes((L_GameNemesis.NEM_NAMES[0] if L_GameNemesis.NEM_NAMES is Array and L_GameNemesis.NEM_NAMES.size() > 0 else J.gi(L_GameNemesis.NEM_NAMES, 0.0)), (n_16.get("name") if n_16 is Dictionary else J.g(n_16, "name"))), "a name from its gate"])
			J.fcall(eq_5, [(n_16.get("base") if n_16 is Dictionary else J.g(n_16, "base")), "Tunnel Rat"])
			J.fcall(eq_5, [(n_16.get("k") if n_16 is Dictionary else J.g(n_16, "k")), 1.0])
			J.fcall(eq_5, [J.g(J.gi((n_16.get("v") if n_16 is Dictionary else J.g(n_16, "v")), 0.0), "n"), J.g((b_15.get("m") if b_15 is Dictionary else J.g(b_15, "m")), "nick")])
			J.fcall(eq_5, [(n_16.get("tr") if n_16 is Dictionary else J.g(n_16, "tr")), "venom"])
			J.fcall(eq_5, [(n_16.get("born") if n_16 is Dictionary else J.g(n_16, "born")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			J.fcall(eq_5, [L_GameNemesis.nemUp(n_16), 1.0])
			J.fcall(ok_5, [J.mc_includes(L_GameNemesis.nemTitle(n_16), ("who gnawed down " + J.s(J.g((b_15.get("m") if b_15 is Dictionary else J.g(b_15, "m")), "nick"))))])
			var _f304 = func(x_34 = null):
				var _t305 = (J.mc_includes((x_34.get("m") if x_34 is Dictionary else J.g(x_34, "m")), (n_16.get("name") if n_16 is Dictionary else J.g(n_16, "name"))) if J.t((x_34.get("m") if x_34 is Dictionary else J.g(x_34, "m"))) else (x_34.get("m") if x_34 is Dictionary else J.g(x_34, "m")))
				return (_t305 if (_t305 is Array or _t305 is Dictionary or (_t305 and _t305 == _t305)) else J.mc_includes(J.s(x_34), (n_16.get("name") if n_16 is Dictionary else J.g(n_16, "name"))))
			J.fcall(ok_5, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f304), "a notice names it"])
		J.fcall(test_5, ["Nemeses: a foe that downs a Greater minion and still stands may live on, with a name, its victim and a trait", _f299])
		var _f306 = func():
			var _f307 = func():
				var _d308 = J.fcall(born, [])
				var n_17 = (_d308.get("n") if _d308 is Dictionary else J.g(_d308, "n"))
				if n_17 is Dictionary: n_17["wk"] = 5.0
				else: J.sk(n_17, "wk", 5.0)
				var i_7 = 0.0
				var _first309 = true
				while true:
					if not _first309:
						i_7 = J.n(i_7) + 1.0
						pass
					_first309 = false
					if not (J.lt(i_7, 3.0)):
						break
					var r_24 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
					var e_29 = J.fcall(foe_4, [{"hp": 9.0}])
					if e_29 is Dictionary: e_29["nv"] = [{"n": ("X" + J.s(i_7)), "s": 1.0, "t": ""}]
					else: J.sk(e_29, "nv", [{"n": ("X" + J.s(i_7)), "s": 1.0, "t": ""}])
					L_GameNemesis.nemMake(e_29, r_24, (e_29.get("nv") if e_29 is Dictionary else J.g(e_29, "nv")))
					pass
				J.fcall(eq_5, [J.length_((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))), L_GameNemesis.NEM_MAX])
				J.fcall(ok_5, [J.mc_includes((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), n_17), "the strongest stays"])
				var w0 = (n_17.get("wk") if n_17 is Dictionary else J.g(n_17, "wk"))
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 8.0
				else: J.sk(L_GameData.S, "day", 8.0)
				L_GameNemesis.nemDawn()
				J.fcall(eq_5, [(n_17.get("wk") if n_17 is Dictionary else J.g(n_17, "wk")), J.add(w0, 1.0), "grows on the first dawn of a week"])
				if L_GameData.S is Dictionary: L_GameData.S["day"] = 9.0
				else: J.sk(L_GameData.S, "day", 9.0)
				L_GameNemesis.nemDawn()
				J.fcall(eq_5, [(n_17.get("wk") if n_17 is Dictionary else J.g(n_17, "wk")), J.add(w0, 1.0), "once a week"])
				var _d310 = J.fcall(born, [])
				var e_30 = (_d310.get("e") if _d310 is Dictionary else J.g(_d310, "e"))
				var m_23 = (_d310.get("n") if _d310 is Dictionary else J.g(_d310, "n"))
				if e_30 is Dictionary: e_30["nem"] = (m_23.get("id") if m_23 is Dictionary else J.g(m_23, "id"))
				else: J.sk(e_30, "nem", (m_23.get("id") if m_23 is Dictionary else J.g(m_23, "id")))
				var v1 = J.fcall(mkMinion_5, [{"lvl": 20.0}])
				var v2 = J.fcall(mkMinion_5, [{"lvl": 20.0}])
				if v2 is Dictionary: v2["hp"] = 0.0
				else: J.sk(v2, "hp", 0.0)
				if v1 is Dictionary: v1["hp"] = 0.0
				else: J.sk(v1, "hp", 0.0)
				L_GameNemesis.nemDown(e_30, v1)
				J.fcall(ok_5, [(not J.t((m_23.get("arch") if m_23 is Dictionary else J.g(m_23, "arch"))))])
				L_GameNemesis.nemDown(e_30, v2)
				J.fcall(eq_5, [(m_23.get("k") if m_23 is Dictionary else J.g(m_23, "k")), 3.0])
				J.fcall(ok_5, [((e_30.get("arch") if e_30 is Dictionary else J.g(e_30, "arch")) if J.t((m_23.get("arch") if m_23 is Dictionary else J.g(m_23, "arch"))) else (m_23.get("arch") if m_23 is Dictionary else J.g(m_23, "arch"))), "an arch-nemesis"])
				J.fcall(eq_5, [J.length_((m_23.get("v") if m_23 is Dictionary else J.g(m_23, "v"))), 3.0])
			var _f311 = func():
				var _d312 = J.fcall(born, [])
				var n_18 = (_d312.get("n") if _d312 is Dictionary else J.g(_d312, "n"))
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				L_GameRuns.startRun(0.0)
				var r_25 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				if r_25 is Dictionary: r_25["room"] = 0.0
				else: J.sk(r_25, "room", 0.0)
				var seen_1 = false
				var i_8 = 0.0
				var _first313 = true
				while true:
					if not _first313:
						i_8 = J.n(i_8) + 1.0
						pass
					_first313 = false
					if not (J.lt(i_8, 5.0)):
						break
					var d_6 = L_GameGateRules.rollDoors(r_25)
					if J.mc_includes(d_6, "nem"):
						seen_1 = true
						pass
					pass
				J.fcall(ok_5, [seen_1, "the sigil door shows in its gate"])
				if r_25 is Dictionary: r_25["doors"] = L_GameGateRules.rollDoors(r_25)
				else: J.sk(r_25, "doors", L_GameGateRules.rollDoors(r_25))
				L_GameGateRules.preRooms(r_25)
				var _f314 = func(x_35 = null):
					return J.eq((x_35.get("nem") if x_35 is Dictionary else J.g(x_35, "nem")), (n_18.get("id") if n_18 is Dictionary else J.g(n_18, "id")))
				var ne = J.mc_find(J.g((r_25.get("pre") if r_25 is Dictionary else J.g(r_25, "pre")), "nem"), _f314)
				J.fcall(ok_5, [ne, "the nemesis waits behind it"])
				J.fcall(eq_5, [(ne.get("name") if ne is Dictionary else J.g(ne, "name")), (n_18.get("name") if n_18 is Dictionary else J.g(n_18, "name"))])
				J.fcall(ok_5, [(ne.get("elite") if ne is Dictionary else J.g(ne, "elite"))])
				J.fcall(ok_5, [J.mc_includes((ne.get("traits") if ne is Dictionary else J.g(ne, "traits")), "venom"), "it carries the stolen trait"])
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
				else: J.sk(L_GameData.S, "mode", "raise")
				J.fcall(ok_5, [L_GameRuns.descend("nem"), "through the sigil door"])
				J.fcall(ok_5, [(r_25.get("nemU") if r_25 is Dictionary else J.g(r_25, "nemU")), "once a run"])
				J.fcall(ok_5, [(not J.mc_includes(L_GameGateRules.rollDoors(r_25), "nem"))])
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "wk", 1.0)
				J.fcall(ok_5, [(not J.mc_includes(L_GameNemesis.nemDoor((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), ["fight"]), "nem")), "not in the weekly dive"])
				J.del((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "wk")
				if n_18 is Dictionary: n_18["k"] = 3.0
				else: J.sk(n_18, "k", 3.0)
				if n_18 is Dictionary: n_18["arch"] = 1.0
				else: J.sk(n_18, "arch", 1.0)
				var f_7 = L_GameNemesis.nemFoe(n_18, 0.0, 10.0)
				J.fcall(eq_5, [(f_7.get("lvl") if f_7 is Dictionary else J.g(f_7, "lvl")), J.add(10.0, L_GameNemesis.nemUp(n_18))])
				J.fcall(ok_5, [((not J.eq((f_7.get("kit2") if f_7 is Dictionary else J.g(f_7, "kit2")), J.gi(L_GameKits.KIT_OF, "Tunnel Rat"))) if J.t((f_7.get("kit2") if f_7 is Dictionary else J.g(f_7, "kit2"))) else (f_7.get("kit2") if f_7 is Dictionary else J.g(f_7, "kit2"))), "a second kit at two victims"])
				J.fcall(ok_5, [(f_7.get("arch") if f_7 is Dictionary else J.g(f_7, "arch"))])
				J.fcall(arena_4, [[f_7]])
				L_GameRuns.hurtFoe(f_7, J.m_round((J.n((f_7.get("maxHp") if f_7 is Dictionary else J.g(f_7, "maxHp"))) * 0.6)))
				J.fcall(ok_5, [(f_7.get("archU") if f_7 is Dictionary else J.g(f_7, "archU")), "the second wind"])
				J.fcall(ok_5, [J.gt((f_7.get("hp") if f_7 is Dictionary else J.g(f_7, "hp")), (J.n((f_7.get("maxHp") if f_7 is Dictionary else J.g(f_7, "maxHp"))) * 0.4)), "healed"])
				J.fcall(ok_5, [(not J.t(J.length_((f_7.get("traits") if f_7 is Dictionary else J.g(f_7, "traits"))))), "it ate the stolen trait"])
				var h_8 = (f_7.get("hp") if f_7 is Dictionary else J.g(f_7, "hp"))
				L_GameRuns.hurtFoe(f_7, 1.0)
				J.fcall(ok_5, [J.lt((f_7.get("hp") if f_7 is Dictionary else J.g(f_7, "hp")), h_8), "only once"])
			return J.fcall(J.get_global("steps"), [["the cap pushes out the weakest; weekly growth; the arch-nemesis at three victims", _f307], ["the sigil door, the foe behind it, and the arch-nemesis's second wind", _f311]])
		J.fcall(test_5, ["Nemeses: the cap pushes out the weakest; weekly growth; the arch-nemesis at three victims; the sigil door, the foe behind it, and the arch-nemesis's second wind", _f306])
		var _f315 = func():
			var _d316 = J.fcall(born, [])
			var n_19 = (_d316.get("n") if _d316 is Dictionary else J.g(_d316, "n"))
			var m_24 = (_d316.get("m") if _d316 is Dictionary else J.g(_d316, "m"))
			L_GamePhasesTown.memorialize(m_24, {"g": 0.0})
			var r_26 = J.fcall(arena_4, [[L_GameNemesis.nemFoe(n_19, 0.0, 8.0)]])
			var e_31 = J.gi((r_26.get("enemies") if r_26 is Dictionary else J.g(r_26, "enemies")), 0.0)
			if r_26 is Dictionary: r_26["troph"] = {}
			else: J.sk(r_26, "troph", {})
			if r_26 is Dictionary: r_26["loot"] = []
			else: J.sk(r_26, "loot", [])
			if e_31 is Dictionary: e_31["hp"] = 0.0
			else: J.sk(e_31, "hp", 0.0)
			L_GameRuns.checkDeaths()
			J.fcall(eq_5, [J.length_((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))), 0.0, "gone"])
			J.fcall(eq_5, [L_GamePlayer.T_("nemSlain"), 1.0, ("tally " + J.call_static("JSON", "stringify", [(L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))]))])
			J.fcall(ok_5, [J.ge((J.gi((r_26.get("troph") if r_26 is Dictionary else J.g(r_26, "troph")), "Tunnel Rat") if J.t(J.gi((r_26.get("troph") if r_26 is Dictionary else J.g(r_26, "troph")), "Tunnel Rat")) else 0.0), L_GameNemesis.NEM_TRO), "trophies"])
			J.fcall(ok_5, [(J.length_((r_26.get("loot") if r_26 is Dictionary else J.g(r_26, "loot"))) >= 1.0), "the boss table"])
			var _f317 = func(x_36 = null):
				return J.eq((x_36.get("base") if x_36 is Dictionary else J.g(x_36, "base")), "Tunnel Rat")
			var c_7 = J.mc_find((r_26.get("corpses") if r_26 is Dictionary else J.g(r_26, "corpses")), _f317)
			J.fcall(ok_5, [(J.eq((c_7.get("avg") if c_7 is Dictionary else J.g(c_7, "avg")), "venom") if (c_7 is Array or c_7 is Dictionary or (c_7 and c_7 == c_7)) else c_7), "an Avenged body"])
			J.fcall(eq_5, [L_GameNemesis.nemRaise(c_7), L_GameNemesis.NEM_RAISE])
			J.fcall(eq_5, [L_GameNemesis.nemTrait(c_7), "venom"])
			J.fcall(eq_5, [J.g(J.gi((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), 0.0), "av"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "the headstone says when"])
			if L_GameData.S is Dictionary: L_GameData.S["army"] = []
			else: J.sk(L_GameData.S, "army", [])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
			else: J.sk(L_GameData.S, "mode", "raise")
			var R0_1 = J.g(J.builtin("Math"), "random")
			var _f318 = func():
				return 0.0
			J.sk(J.builtin("Math"), "random", _f318)
			var _xs319 = J.exc_save()
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", 1000000.0)
			pass
			if J.exc == null:
				L_GameRuns.tryRaise((c_7.get("id") if c_7 is Dictionary else J.g(c_7, "id")))
				pass
			J.sk(J.builtin("Math"), "random", R0_1)
			J.exc_restore(_xs319)
			var _f320 = func(x_37 = null):
				return (J.eq(J.gi((x_37.get("traits") if x_37 is Dictionary else J.g(x_37, "traits")), 0.0), "venom") if J.t(J.eq((x_37.get("kind") if x_37 is Dictionary else J.g(x_37, "kind")), "Tunnel Rat")) else J.eq((x_37.get("kind") if x_37 is Dictionary else J.g(x_37, "kind")), "Tunnel Rat"))
			var risen = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f320)
			J.fcall(ok_5, [risen, "the stolen trait comes home"])
			J.fcall(eq_5, [L_GamePlayer.T_("avengedRaised"), 1.0])
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "nemSlain", 1.0)
			L_GamePlayer.checkTitles()
			J.fcall(ok_5, [J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "nm_1")])
		J.fcall(test_5, ["Nemeses: killing one avenges its victims: trophies, the boss table, an Avenged body with the stolen trait, the headstones", _f315])
		var _f321 = func():
			var _d322 = J.fcall(born, [])
			var n_20 = (_d322.get("n") if _d322 is Dictionary else J.g(_d322, "n"))
			if n_20 is Dictionary: n_20["arch"] = 1.0
			else: J.sk(n_20, "arch", 1.0)
			L_GameRuns.returnTown()
			J.fcall(L_GamePlayer.save, [])
			var a_7 = J.call_static("JSON", "stringify", [L_GameData.S])
			L_GameData.S = null
			L_GamePlayer.loadGame()
			J.fcall(eq_5, [J.call_static("JSON", "stringify", [L_GameData.S]), a_7, "a round trip keeps it"])
			var g_45 = J.call_static("JSON", "parse", [a_7])
			J.mc_push((g_45.get("nem") if g_45 is Dictionary else J.g(g_45, "nem")), {"name": "Bad", "g": 99.0, "base": "x", "v": []})
			J.sk(J.gi((g_45.get("nem") if g_45 is Dictionary else J.g(g_45, "nem")), 0.0), "tr", "nope")
			L_GameNemesis.nemFix(g_45)
			J.fcall(eq_5, [J.length_((g_45.get("nem") if g_45 is Dictionary else J.g(g_45, "nem"))), 1.0])
			J.fcall(eq_5, [J.g(J.gi((g_45.get("nem") if g_45 is Dictionary else J.g(g_45, "nem")), 0.0), "tr"), ""])
			var h_9 = {}
			L_GameNemesis.nemFix(h_9)
			J.fcall(ok_5, [(not J.has_key(h_9, "nem")), "no field the save lacks"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
			else: J.sk(L_UiIcons.ui, "tab", "gates")
			var t_7 = J.fcall(renderAll_5, ["gates"])
			var _t323 = J.mc_includes(t_7, "Nemeses")
			J.fcall(ok_5, [(J.mc_includes(t_7, J.g(J.gi((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), 0.0), "name")) if (_t323 is Array or _t323 is Dictionary or (_t323 and _t323 == _t323)) else _t323), "the Gates strip"])
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
			else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
			L_GameRuns.startRun(0.0)
			var r_27 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
			if r_27 is Dictionary: r_27["doors"] = ["fight", "nem"]
			else: J.sk(r_27, "doors", ["fight", "nem"])
			L_GameGateRules.preRooms(r_27)
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
			else: J.sk(L_GameData.S, "mode", "raise")
			if r_27 is Dictionary: r_27["corpses"] = []
			else: J.sk(r_27, "corpses", [])
			var d_7 = L_UiScreens.doorsHTML()
			var _t324 = J.mc_includes(d_7, "A sigil-marked door")
			J.fcall(ok_5, [(J.mc_includes(d_7, J.g(J.gi((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), 0.0), "name")) if (_t324 is Array or _t324 is Dictionary or (_t324 and _t324 == _t324)) else _t324), "the door names it"])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["memorial"] = [{"nick": "Ash", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 3.0, "st": 1.0, "tr": [], "role": "striker", "day": 2.0, "av": 9.0}]
			else: J.sk(L_GameData.S, "memorial", [{"nick": "Ash", "kind": "Tunnel Rat", "name": "Tunnel Rat", "rk": 0.0, "lvl": 3.0, "st": 1.0, "tr": [], "role": "striker", "day": 2.0, "av": 9.0}])
			J.fcall(ok_5, [J.mc_includes(L_UiLedger.memorialHTML(), "Avenged on day 9")])
			var _t325 = J.mc_includes(J.fcall(cdx_4, ["nemeses"]), "Arch-nemesis")
			J.fcall(ok_5, [(J.mc_includes(J.fcall(cdx_4, ["nemeses"]), J.g(J.gi((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), 0.0), "name")) if (_t325 is Array or _t325 is Dictionary or (_t325 and _t325 == _t325)) else _t325), "the Codex page"])
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _f326 = func(s_10 = null):
				return J.fcall(ok_5, [(not J.eq(L_UiView.trText(s_10), s_10)), s_10])
			J.mc_forEach([L_GameNemesis.nemTitle(J.gi((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")), 0.0)), "Avenged on day 9", "A sigil-marked door", J.g((L_GameGateRules.DOORS.get("nem") if L_GameGateRules.DOORS is Dictionary else J.g(L_GameGateRules.DOORS, "nem")), "desc"), "Old Grudge"], _f326)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
		J.fcall(test_5, ["Nemeses: save round trip, repair, the Gates strip, the door, the Memorial, the Codex and Turkish", _f321])
	J.fcall(_f296, [])

static var _RE0 = J.re("A rival necromancer, .+, has opened a ledger", "")
static var _RE1 = J.re("class=\"corpse done taken\"", "")
static var _RE2 = J.re("class=\"rival-line\"", "")
static var _RE3 = J.re("So you are the one the Ledger chose", "")
static var _RE4 = J.re("Enough courtesy", "")
static var _RE5 = J.re("Keep it, then", "")
static var _RE6 = J.re("The Rival", "")
static var _RE7 = J.re("Borrowed page", "")
static var _RE8 = J.re("opened a ledger", "")
static var _RE9 = J.re("class=\"rival-card\"", "")
static var _RE10 = J.re("Your wins", "")
static var _RE11 = J.re("Encounters", "")
static var _RE12 = J.re("unknown until you are warned", "")
static var _RE13 = J.re("Codex &middot; The Rival", "")
static var _RE14 = J.re("Every 12 to 16 days", "")
static var _RE15 = J.re("every 2 to 6 days", "")
static var _RE16 = J.re("Royal Decree", "")
static var _RE17 = J.re("is taken\\. It will raise them against you\\.", "")
static var _RE18 = J.re("class=\"stash-t\"[^>]*>Preserved<", "")
static var _RE19 = J.re("Bodies it holds", "")
static var _RE20 = J.re("Grim Hound", "")
static var _RE21 = J.re("Stolen bodies", "")
static var _RE22 = J.re("raise them against", "")
static var _RE23 = J.re("role your army leans on most", "")
static var _RE24 = J.re("chapter 2: The Open Hand", "")
static var _RE25 = J.re("data-a=\"wager\"", "")
static var _RE26 = J.re("your .* against their Mid", "")
static var _RE27 = J.re("once yours", "")
static var _RE28 = J.re("Reclaimed", "")
static var _RE29 = J.re("comes through the smoke with your stolen dead", "")
static var _RE30 = J.re("arc-track", "")
static var _RE31 = J.re("The Open Hand", "")
static var _RE32 = J.re("Wagers", "")
static var _RE33 = J.re("Their siege", "")
static var _RE34 = J.re("Ledger closes", "")
static var _RE35 = J.re("is closed\\. It opens again in 10 days", "")
static var _RE36 = J.re("data-a=\"rgate\"", "")
static var _RE37 = J.re("^Reflection of ", "")
static var _RE38 = J.re("closed for good", "")
static var _RE39 = J.re("data-a=\"reck\"", "")
static var _RE40 = J.re("data-a=\"rend\" data-k=\"end\"", "")
static var _RE41 = J.re("data-a=\"atrade\"", "")
static var _RE42 = J.re("lesser keeper", "")
static var _RE43 = J.re("leaves the valley for good", "")
static var _RE44 = J.re("thieves' cache", "")
static var _RE45 = J.re("Edda the Turncoat", "")
static var _RE46 = J.re("agent of your rival", "")
static var _RE47 = J.re("Inquisition clerk", "")
static var _RE48 = J.re("Duel|Cut down", "")
static var _RE49 = J.re("After the war", "")
