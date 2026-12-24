# Translated from src/groups/playthrough.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_Playthrough
extends RefCounted

static var test = null
static var ok = null
static var eq = null
static var near = null
static var finite = null
static var fmt = null
static var BAD_TEXT = null
static var cleanHTML = null
static var mulberry32 = null
static var seed_ = null
static var fix = null
static var seq = null
static var H = null
static var fresh = null
static var setLvl = null
static var foe = null
static var arena = null
static var mkMinion = null
static var corpse = null
static var raiseScene = null
static var wear = null
static var give = null
static var canon = null
static var firstDiff = null
static var renderAll = null
static var TABS = null
static var richState = null
static var invariants = null
static var NODE = null
static var bossFight = null
static var earn = null
static var eventScene = null
static var cursedRun = null
static var wonRoom = null
static var master = null
static var board = null
static var cdx = null

static func _top():
	var _d1 = J.g(J.builtin("window"), "LOTD_T")
	test = (_d1.get("test") if _d1 is Dictionary else J.g(_d1, "test"))
	ok = (_d1.get("ok") if _d1 is Dictionary else J.g(_d1, "ok"))
	eq = (_d1.get("eq") if _d1 is Dictionary else J.g(_d1, "eq"))
	near = (_d1.get("near") if _d1 is Dictionary else J.g(_d1, "near"))
	finite = (_d1.get("finite") if _d1 is Dictionary else J.g(_d1, "finite"))
	fmt = (_d1.get("fmt") if _d1 is Dictionary else J.g(_d1, "fmt"))
	BAD_TEXT = (_d1.get("BAD_TEXT") if _d1 is Dictionary else J.g(_d1, "BAD_TEXT"))
	cleanHTML = (_d1.get("cleanHTML") if _d1 is Dictionary else J.g(_d1, "cleanHTML"))
	mulberry32 = (_d1.get("mulberry32") if _d1 is Dictionary else J.g(_d1, "mulberry32"))
	seed_ = (_d1.get("seed") if _d1 is Dictionary else J.g(_d1, "seed"))
	fix = (_d1.get("fix") if _d1 is Dictionary else J.g(_d1, "fix"))
	seq = (_d1.get("seq") if _d1 is Dictionary else J.g(_d1, "seq"))
	H = (_d1.get("H") if _d1 is Dictionary else J.g(_d1, "H"))
	fresh = (_d1.get("fresh") if _d1 is Dictionary else J.g(_d1, "fresh"))
	setLvl = (_d1.get("setLvl") if _d1 is Dictionary else J.g(_d1, "setLvl"))
	foe = (_d1.get("foe") if _d1 is Dictionary else J.g(_d1, "foe"))
	arena = (_d1.get("arena") if _d1 is Dictionary else J.g(_d1, "arena"))
	mkMinion = (_d1.get("mkMinion") if _d1 is Dictionary else J.g(_d1, "mkMinion"))
	corpse = (_d1.get("corpse") if _d1 is Dictionary else J.g(_d1, "corpse"))
	raiseScene = (_d1.get("raiseScene") if _d1 is Dictionary else J.g(_d1, "raiseScene"))
	wear = (_d1.get("wear") if _d1 is Dictionary else J.g(_d1, "wear"))
	give = (_d1.get("give") if _d1 is Dictionary else J.g(_d1, "give"))
	canon = (_d1.get("canon") if _d1 is Dictionary else J.g(_d1, "canon"))
	firstDiff = (_d1.get("firstDiff") if _d1 is Dictionary else J.g(_d1, "firstDiff"))
	renderAll = (_d1.get("renderAll") if _d1 is Dictionary else J.g(_d1, "renderAll"))
	TABS = (_d1.get("TABS") if _d1 is Dictionary else J.g(_d1, "TABS"))
	richState = (_d1.get("richState") if _d1 is Dictionary else J.g(_d1, "richState"))
	invariants = (_d1.get("invariants") if _d1 is Dictionary else J.g(_d1, "invariants"))
	NODE = (_d1.get("NODE") if _d1 is Dictionary else J.g(_d1, "NODE"))
	bossFight = (_d1.get("bossFight") if _d1 is Dictionary else J.g(_d1, "bossFight"))
	earn = (_d1.get("earn") if _d1 is Dictionary else J.g(_d1, "earn"))
	eventScene = (_d1.get("eventScene") if _d1 is Dictionary else J.g(_d1, "eventScene"))
	cursedRun = (_d1.get("cursedRun") if _d1 is Dictionary else J.g(_d1, "cursedRun"))
	wonRoom = (_d1.get("wonRoom") if _d1 is Dictionary else J.g(_d1, "wonRoom"))
	master = (_d1.get("master") if _d1 is Dictionary else J.g(_d1, "master"))
	board = (_d1.get("board") if _d1 is Dictionary else J.g(_d1, "board"))
	cdx = (_d1.get("cdx") if _d1 is Dictionary else J.g(_d1, "cdx"))
	var _f2 = func():
		J.fcall(seed_, [2024.0])
		J.fcall(fresh, [])
		var order = ["will", "constitution", "strength", "intelligence", "constitution"]
		var steps = 0.0
		var clears = 0.0
		var lastDay = 0.0
		var towers = 0.0
		while J.le((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 30.0):
			var _t3 = J.n(steps)
			steps = _t3 + 1.0
			if ((_t3 + 1.0) > 60000.0):
				J.throw_(J.new_obj("Error", [((("bot stuck on day " + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + " in ") + J.s((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))))]))
				return null
			if (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") and (not J.eq((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), lastDay))):
				lastDay = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
				L_GameNights.fix(L_GameData.S)
				J.fcall(L_GamePlayer.save, [])
				var before = J.fcall(canon, [L_GameData.S])
				L_GameData.S = null
				L_GamePlayer.loadGame()
				var d = J.fcall(firstDiff, [J.call_static("JSON", "parse", [before]), J.call_static("JSON", "parse", [J.fcall(canon, [L_GameData.S])])])
				if (d is Array or d is Dictionary or (d and d == d)):
					J.throw_(J.new_obj("Error", [((("save/load changed the game on day " + J.s(lastDay)) + " at ") + J.s(d))]))
					return null
				pass
			var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"):
				while J.gt((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 0.0):
					L_GamePlayer.alloc(J.gi(order, J.mod((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), (float(order.size()) if order is Array else J.length_(order)))))
					pass
				var k = 0.0
				var _first4 = true
				while true:
					if not _first4:
						k = J.n(k) + 1.0
						pass
					_first4 = false
					if not (J.lt(k, 3.0)):
						break
					for s in J.iter(L_GameSkillsMarket.SKILLS):
						L_GameSkillsMarket.learnSkill((s.get("id") if s is Dictionary else J.g(s, "id")))
						pass
					pass
				L_GamePlayer.claimQuest()
				L_GameSkillsMarket.sellAllTrophies()
				while (J.gt(J.g(L_GameData.S, "gold"), 150.0) and J.t(L_GameSkillsMarket.buyPotion("hp"))):
					pass
				if J.gt(J.g(L_GameData.S, "gold"), 400.0):
					L_GameSkillsMarket.buySalt()
					pass
				for it in J.iter(J.mc_slice((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))):
					var d_1 = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
					var cur = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), (d_1.get("slot") if d_1 is Dictionary else J.g(d_1, "slot")))
					if ((not (cur is Array or cur is Dictionary or (cur and cur == cur)) or (not J.t(J.g(J.gi(L_GameData.ITEM, (cur.get("id") if cur is Dictionary else J.g(cur, "id"))), "uq")) and J.lt(J.g(J.gi(L_GameData.ITEM, (cur.get("id") if cur is Dictionary else J.g(cur, "id"))), "set"), (d_1.get("set") if d_1 is Dictionary else J.g(d_1, "set"))))) or J.t((d_1.get("uq") if d_1 is Dictionary else J.g(d_1, "uq")))):
						L_GameRuns.equip((it.get("u") if it is Dictionary else J.g(it, "u")))
						pass
					pass
				while (J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))) > (J.n(L_GameData.bagMax()) - 3.0)):
					var _f5 = func(x = null):
						return (not J.t(J.g(J.gi(L_GameData.ITEM, (x.get("id") if x is Dictionary else J.g(x, "id"))), "uq")))
					var it_1 = J.mc_find((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f5)
					if not (it_1 is Array or it_1 is Dictionary or (it_1 and it_1 == it_1)):
						break
						pass
					L_GameGateRules.sellItem((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))
					pass
				if (J.t(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))) and J.gt(J.g(L_GameData.S, "gold"), 800.0)):
					L_GameSkillsMarket.empower(J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0), "uid"))
					pass
				if (J.t(L_GamePhasesTown.towerOpen()) and J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 4.0), 0.0)):
					L_GameRuns.startTower(J.m_max_v(J.concat_all([J.to_array(L_GameData.towerStarts())])))
					towers = J.n(towers) + 1.0
					pass
				else:
					var g = 0.0
					var i = 0.0
					var _first6 = true
					while true:
						if not _first6:
							i = J.n(i) + 1.0
							pass
						_first6 = false
						if not (J.lt(i, 6.0)):
							break
						if ((J.ge((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), J.g(J.gi(L_GameData.RK, i), "unlock")) and J.ge((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), J.gi(L_GameData.SAFE, i))) and J.t(L_GameMap.mapCan(L_GameMap.gateNode(i)))):
							g = i
							pass
						pass
					var di := float(L_GameNights.next_gate())
					if L_GameNights.can(di):   # nights are walked elsewhere (dev/night_bot.gd): this one is simply won
						L_GameNights.begin(di, L_GameNights.roster(di).who.slice(0, 4).map(func(m): return m.uid))
						if J.t(L_GameData.S.get("night")):
							L_GameNights.finish({"over": "won", "loot": 10.0, "dead": [], "taken": [], "hold": {}})
							continue
					g = minf(g, float(L_GamePhasesTown.topGate()))
					while not L_GameNights.run_open(g): g -= 1.0
					L_GameRuns.startRun(g)
					pass
				if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"):
					J.throw_(J.new_obj("Error", [("bot could not start a run on day " + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))]))
					return null
				pass
			else:
				if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
					var a = "strike"
					var _f7 = func(id = null):
						return L_GameSkillsMarket.canUse(id)
					var use = J.mc_find(["reap", "blast", "chill", "spear", "curse", "frenzy", "mend"], _f7)
					if (J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) * 0.35)) and J.t(J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp"))):
						a = "pot:hp"
						pass
					else:
						if (use is Array or use is Dictionary or (use and use == use)):
							a = ("sk:" + J.s(use))
							pass
						else:
							if (J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) * 0.5)) and J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 8.0)):
								a = "siphon"
								pass
							else:
								var _f8 = func(e = null):
									return (e.get("charging") if e is Dictionary else J.g(e, "charging"))
								if ((J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 6.0) and J.eq((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), 0.0)) and J.mc_some(L_GameRuns.liveFoes(), _f8)):
									a = "ward"
									pass
					var turn = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")
					var mode = (L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))
					L_GameRuns.act(a)
					if (((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), mode) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), turn)) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
						J.throw_(J.new_obj("Error", [(J.s(a) + " did nothing")]))
						return null
					pass
				else:
					if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
						for c in J.iter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses")):
							if ((not J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))) and J.lt(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots())) and J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GameRuns.raiseCost(c))):
								L_GameRuns.tryRaise((c.get("id") if c is Dictionary else J.g(c, "id")), (J.gt((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 0.0) if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) else (c.get("boss") if c is Dictionary else J.g(c, "boss"))))
								pass
							pass
						if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")):
							clears = J.n(clears) + 1.0
							L_GameRuns.returnTown()
							pass
						else:
							if J.gt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) * 0.45)):
								L_GameRuns.descend()
								pass
							else:
								L_GameRuns.returnTown()
								pass
						pass
					else:
						L_GameRuns.returnTown()
						pass
			J.fcall(invariants, [((("day " + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + ", step ") + J.s(steps))])
			if J.eq(J.mod(steps, 5.0), 0.0):
				if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = J.gi(TABS, J.mod(steps, (float(TABS.size()) if TABS is Array else J.length_(TABS))))
				else: J.sk(L_UiIcons.ui, "tab", J.gi(TABS, J.mod(steps, (float(TABS.size()) if TABS is Array else J.length_(TABS)))))
				J.fcall(renderAll, [((("day " + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + " ") + J.s((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))))])
				pass
			pass
		J.fcall(ok, [J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 5.0), ("reached level " + J.s(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")))])
		J.fcall(ok, [J.ge(clears, 3.0), (("cleared " + J.s(clears)) + " gates")])
		J.fcall(ok, [J.gt(L_GamePlayer.totalKills(), 100.0)])
	J.fcall(test, ["Playthrough: a bot plays 30 days, checking every rule after every action", _f2])

