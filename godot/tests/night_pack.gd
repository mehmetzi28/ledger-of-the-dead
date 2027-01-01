# What you carry down into a night: one thing from every activity of the day (L_GamePack, scripts/night_rules.gd).
class_name LT_NightPack
extends RefCounted

const Crypt = preload("res://scripts/night_rules_crypt.gd")
const Night = preload("res://scripts/night.gd")


## The client's bridge (an autoload) on the rules these tests run on, without starting them again.
static func _bridge() -> Node:
	if J.get_global("__bridge") == null:
		var hooks := [L_GameRuns.log_, L_Scenes.sfx, L_Fx.spy]
		L_Inside._top()   # its hooks on the log, the sounds and the drawing are taken off again
		L_GameRuns.log_ = hooks[0]
		L_Scenes.sfx = hooks[1]
		L_Fx.spy = hooks[2]
	var b: Node = (Engine.get_main_loop() as SceneTree).root.get_node("Bridge")
	b._gd = J
	b._gd_bridge = J.get_global("__bridge")
	b.ready_ok = true
	return b


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq = J.g(h, "eq")
	var down := func(keys: Array) -> Crypt:
		var s := Crypt.new()
		s.start(0, 1)
		s.carry(keys)
		s.walk(1)
		s.choose(1)
		return s
	J.fcall(test, ["Carried down: every activity gives its own thing, one a day and three at most, and a save keeps them", func():
		J.fcall(J.g(h, "fresh"), [9.0])
		var S_: Dictionary = L_GameData.S
		for k in L_GamePack.THINGS:
			J.fcall(ok, [L_GamePack.BY.values().has(k), k + " comes from somewhere"])
		L_GamePlayer.tally("pitWins")
		L_GamePlayer.tally("pitWins")
		J.fcall(eq, [L_GamePack.count(S_, "chain"), 1, "one a day"])
		J.fcall(ok, [J.iter(S_.notices).any(func(n): return J.s(n.m).contains("Pit chain")), "and it is said"])
		for d in 5:
			S_["day"] += 1.0
			L_GamePlayer.tally("pitWins")
		J.fcall(eq, [L_GamePack.count(S_, "chain"), 3, "three at most"])
		var g = L_GamePlayer.normalizeSave(JSON.parse_string(JSON.stringify(S_)))
		J.fcall(eq, [L_GamePack.count(g, "chain"), 3])
		g["pack"] = {"have": {"chain": "x", "rope": 99.0, "sword": 1.0}, "day": 4.0}
		L_GamePack.fix(g)
		J.fcall(eq, [str(g.pack.have), str({"rope": 3.0}), "nonsense is dropped"])
		S_["iron"] = 1.0
		L_GamePlayer.tally("favors")
		J.fcall(eq, [L_GamePack.count(S_, "tallow"), 0, "Ironman has no nights"])])
	J.fcall(test, ["Carried down: a night takes three of them and uses them up; Grave earth makes room for a fifth", func():
		J.fcall(J.g(h, "fresh"), [9.0])
		var S_: Dictionary = L_GameData.S
		S_["watches"] = 3.0
		S_["pack"] = {"have": {"earth": 1.0, "rope": 1.0, "coal": 2.0, "map": 1.0}, "day": {}}
		L_GamePlayer.tally("clrN0")
		S_["army"] = []
		for i in 6:
			S_["uid"] += 1.0
			var m := {"uid": S_.uid, "armed": false, "eq": null, "nick": "N%d" % i, "name": "Tunnel Rat", "kind": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 9.0, "lvl0": 9.0,
				"xp": 0.0, "boss": false, "elite": false, "hf": 0.85, "af": 1.1, "hp": 1.0, "maxHp": null, "atk": 0.0, "stage": 0.0, "traits": []}
			L_GamePlayer.syncMinion(m)
			S_.army.append(m)
		var uids: Array = S_.army.map(func(m): return m.uid)
		J.fcall(ok, [L_GameNights.begin(0.0, uids, "", ["earth", "rope", "earth", "salt", "coal", "map"])])
		J.fcall(eq, [S_.night.went.size(), 5, "a fifth"])
		J.fcall(eq, [str(S_.night.pack), str(["earth", "rope", "coal"]), "each once, only what you have, three"])
		J.fcall(eq, [L_GamePack.count(S_, "coal"), 1])
		J.fcall(eq, [L_GamePack.count(S_, "map"), 1])
		L_GameNights.finish({"over": "fell", "loot": 50, "dead": S_.night.went, "taken": []})
		J.fcall(eq, [S_.army.size() + L_GamePhasesTown.benched().size(), 6, "the rope: everybody is home"])
		J.fcall(ok, [L_GameNights.below(0.0).is_empty()])])
	J.fcall(test, ["Carried down: what each does on the walk", func():
		var s: Crypt = down.call(["coal", "robe", "thread"])
		s.light = 5
		s._add(-30)
		J.fcall(eq, [s.light, 60, "the coal catches"])
		J.fcall(eq, [s.unpacked().size(), 1, "said once"])
		s._add(-90)
		J.fcall(eq, [s.light, 0, "only once"])
		s.caught = true
		J.fcall(ok, [not s.caught and s.w != s.at, "the robe: he goes on"])
		s.caught = true
		J.fcall(ok, [s.caught])
		J.fcall(ok, [s.can_leave(), "the thread leads out, even of his hands"])
		var t := Crypt.new()   # a night taken up again has the same things, and does not use them up by being read
		t.start(0, 1)
		s = down.call(["coal", "robe", "list"])
		s.pack.erase("coal")
		s.light = 0
		s.pack["coal"] = true
		s.loot = 20
		J.fcall(eq, [s.loot, 29, "loot is worth more"])
		t.take_up(s.keep())
		J.fcall(eq, [t.keep(), s.keep()])
		s = down.call(["picks", "chain", "tallow"])
		J.fcall(ok, [s.step_cost(2) < down.call([]).step_cost(2), "tallow"])
		var who: Dictionary = s.dead[0]
		s._drag(who)
		J.fcall(ok, [s.dead.has(who) and s.taken.is_empty(), "the picks"])
		s._fight([Crypt.G], "post")
		var hp := {}
		for m in s.dead:
			hp[m.id] = 0.0
		s.fixes = []
		s.fought({"how": "won", "turns": 1, "hp": hp})
		J.fcall(eq, [s.fixes.filter(func(x): return x[0] == "mend" and x.size() > 2).size(), 1, "the chain holds one"])
		J.fcall(eq, [s.dead.filter(func(m): return m.get("crack", false)).size(), 3])
		s = down.call(["powder", "list", "salt"])
		s._fight([Crypt.G, Crypt.G], "post")
		J.fcall(eq, [s.fight.foes.size(), 3, "one more foe"])
		J.fcall(eq, [s.fight.foes[0].hp, Crypt.G.hp * 0.5, "half health"])
		s._fight([Crypt.G], "post")
		J.fcall(eq, [s.fight.foes[0].hp, Crypt.G.hp, "the first only"])
		s._join("Skeleton Guard")
		s._join("Skeleton Guard")
		J.fcall(eq, [s.dead.filter(func(m): return m.get("elite", false)).size(), 1])
		for g in Night.GATES:   # every gate knows how to be passed, taught and mapped
			var x = Night.GATES[g][0].new()
			x.start(1, 3)
			x.carry(["page", "robe", "map"])
			J.fcall(eq, [x.signs.size(), 1, "a page read before you begin"])
			J.fcall(ok, [x.shows(5)])
			x.walk(1)
			x.w = 1
			x.caught = true
			J.fcall(ok, [not x.caught and x.w != 1, "gate %d: he passes" % g])])
	J.fcall(test, ["Carried down: each gate's run by day brings its own supply, one of each and once a day; a sweep and a won night bring none", func():
		J.fcall(J.g(h, "fresh"), [40.0])
		var S_: Dictionary = L_GameData.S
		J.fcall(eq, [str(L_GamePack.THINGS.keys().slice(-7)), str(L_GamePack.SUPPLY), "last in the table: the bots choose in its order"])
		for di in 7:
			L_GameRuns.gateCleared({"di": float(di), "events": []})
			J.fcall(eq, [L_GamePack.count(S_, L_GamePack.SUPPLY[di]), 1, "gate %d" % di])
		S_["day"] += 1.0
		L_GameRuns.gateCleared({"di": 0.0, "events": [], "heat": 2.0})
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 1, "one is kept"])
		J.fcall(eq, [L_GamePack.count(S_, "salt"), 1, "a hard gate has its salt as well"])
		J.fcall(eq, [str(L_GamePack.take(S_, ["rats"])), str(["rats"])])
		L_GameRuns.gateCleared({"di": 0.0, "events": []})
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 1, "used, it matters again"])
		L_GamePack.take(S_, ["rats"])
		L_GameRuns.gateCleared({"di": 0.0, "events": []})
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 0, "once a day"])
		L_GamePack.bring(S_, ["rats", "rats"])
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 1])
		S_["pack"] = {"have": {}, "day": {}}
		for r in [{"night": true}, {"sweep": 1.0}, {"sweepStop": 1.0}]:
			r.merge({"di": 0.0, "events": []})
			L_GameRuns.gateCleared(r)
			J.fcall(eq, [L_GamePack.count(S_, "rats"), 0, str(r.keys())])
		S_.ti["clr"] = {"0": 1.0}
		S_.ti["clrN0"] = L_GameKits.SWEEP_CLEARS
		S_["watches"] = L_GameData.WATCHES
		S_["mod"] = {"day": S_.day, "gi": -1.0, "id": null}
		S_["heat"] = {}
		var roll = L_GameData.secretRoll
		L_GameData.secretRoll = func(): return false
		J.fcall(ok, [L_GameKits.sweep(0.0) and J.t(S_.run.cleared), "swept"])
		L_GameData.secretRoll = roll
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 0, "a sweep brings nothing for the night"])
		S_["iron"] = 1.0
		L_GamePack.on(S_, "run0")
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 0, "Ironman has no nights"])])
	J.fcall(test, ["Carried down: a button of the day knows what it brings, and whether it would come", func():
		J.fcall(J.g(h, "fresh"), [40.0])
		var S_: Dictionary = L_GameData.S
		S_["mod"] = {"day": S_.day, "gi": -1.0, "id": null}
		var keys := func(a: String, k = null) -> String: return ",".join(L_GamePack.brings(a, k).map(func(x): return x.k))
		for di in 7:
			J.fcall(eq, [keys.call("enter", str(di)), L_GamePack.SUPPLY[di]])
		S_.ti = {"clr": {"2": 1.0}}   # Hard opens with the first clear
		S_["heat"] = {"2": 1.0}
		J.fcall(eq, [keys.call("enter", "2"), "pitch,salt", "Hard"])
		S_["mod"] = {"day": S_.day, "gi": 3.0, "id": L_GameGateRules.MODS.keys()[0]}
		J.fcall(eq, [keys.call("enter", "3"), "shrive,salt", "cursed"])
		J.fcall(eq, [str(L_GamePack.brings("tower", "1")), str([{"k": "coal", "n": "Tower coal", "on": true}])])
		L_GamePack.on(S_, "twWarden")
		J.fcall(ok, [not L_GamePack.brings("tower", "1")[0].on, "had today"])
		S_["day"] += 1.0
		J.fcall(ok, [L_GamePack.brings("tower", "1")[0].on])
		for x in [["sweep", "0"], ["nightpick", "0"], ["town", null], ["apset", "0|rest"], ["vvil", "mill|salt"]]:
			J.fcall(eq, [keys.call(x[0], x[1]), "", x[0]])
		J.fcall(eq, [keys.call("apset", "0|farm|2"), "rope"])
		J.fcall(eq, [keys.call("vvil", "mill|escort"), "tallow"])
		var shown := {}
		for a in L_GamePack.PRESS:
			J.fcall(ok, [L_UiInput.ACTIONS.has(a), a + " is a button"])
			shown[L_GamePack.PRESS[a]] = true
		for k in ["salt", "robe", "rope", "tallow"] + L_GamePack.SUPPLY:
			shown[k] = true
		J.fcall(eq, [shown.size(), L_GamePack.THINGS.size(), "every thing has a button"])
		var den: String = J.s(J.iter(J.call_static("Object", "keys", [L_GameMap.VALLEY_NODES])).filter(func(id): return J.eq(L_GameRoads.siteKind(id), "den"))[0])
		for v in L_GameVillages.VIL_IDS:
			L_GameVillages.vilFav(v)["done"] = 1.0
		J.fcall(eq, [keys.call("vpick", den + "|fight"), "", "nobody asked for it"])
		var f = L_GameVillages.vilFav(L_GameVillages.VIL_IDS[0])
		f["done"] = 0.0
		f["k"] = "den"
		J.fcall(eq, [keys.call("vpick", den + "|fight"), "tallow", "the wolves a village fears"])
		f["k"] = "shrine"
		J.fcall(eq, [keys.call("vpick", "x|pray"), "tallow"])
		S_["iron"] = 1.0
		J.fcall(eq, [keys.call("enter", "0"), ""])])
	J.fcall(test, ["Carried down: your god goes with you from the first rank, and who holds a room has something ready; one switch turns it all off", func():
		J.fcall(J.g(h, "fresh"), [40.0])
		var S_: Dictionary = L_GameData.S
		S_["watches"] = 3.0
		S_["army"] = [J.fcall(J.g(h, "mkMinion"), [{"uid": 71.0, "nick": "Mott"}])]
		L_GamePlayer.tally("clrN0")
		J.fcall(eq, [str(L_GamePack.GODS.keys()), str(J.iter(L_GamePantheon.GODS))])
		J.fcall(eq, [L_GameNights.roster(0.0).god + L_GameNights.roster(0.0).gift, "", "no god, no room"])
		S_["faith"] = {"id": "ulm", "dev": L_GamePantheon.DEV_STEP - 1.0}
		J.fcall(eq, [L_GamePack.god(), "", "not before the first rank"])
		S_.faith["dev"] = L_GamePantheon.DEV_STEP
		S_["hold"] = {"0": {"vats": {"m": J.fcall(J.g(h, "mkMinion"), [{"uid": 72.0, "nick": "Odo"}]), "day": 1.0}}}
		S_["pack"] = {"have": {"rats": 1.0, "coal": 1.0}, "day": {}}
		var d: Dictionary = L_GameNights.roster(0.0)
		J.fcall(eq, [d.god + " " + d.gift, "ulm Odo"])
		J.fcall(eq, [L_GameNights.gift(1.0), "", "in its own gate only"])
		L_GamePack.GIFTS = false
		d = L_GameNights.roster(0.0)
		J.fcall(eq, [d.god + d.gift, ""])
		J.fcall(eq, [d.pack.size(), L_GamePack.THINGS.size() - 7])
		J.fcall(eq, [L_GamePack.brings("enter", "0").size(), 0])
		L_GamePack.on(S_, "run1")
		J.fcall(eq, [L_GamePack.count(S_, "bolt"), 0])
		J.fcall(ok, [L_GameNights.begin(0.0, [71.0])])
		var real: Dictionary = L_GameNight.state().night.real
		J.fcall(eq, ["%s %s" % [real.god, real.gifts], " false"])
		L_GameNights.finish({"over": "home", "loot": 0.0, "dead": S_.night.went, "taken": [], "hold": {}})
		L_GamePack.GIFTS = true
		S_["watches"] = 3.0
		J.fcall(ok, [L_GameNights.begin(0.0, [71.0], "", ["rats"])])
		real = L_GameNight.state().night.real
		J.fcall(eq, ["%s %s %s" % [real.god, real.gifts, real.pack], "ulm true [\"rats\"]"])
		S_.faith["id"] = "dis"
		J.fcall(eq, [S_.night.god, "ulm", "what you swear down there waits for the morning"])
		L_GameNights.finish({"over": "won", "loot": 0.0, "dead": S_.night.went, "taken": [], "hold": {}})
		J.fcall(eq, [L_GamePack.count(S_, "rats"), 0, "a won night brings none"])])
	J.fcall(test, ["A night on the screen: the burnt and the broken are gone for good, the fallen get up, and Morrow mends", func():
		J.fcall(J.g(h, "fresh"), [20.0])
		_bridge()
		var S_: Dictionary = L_GameData.S
		S_["watches"] = 3.0
		S_["army"] = []
		L_GamePlayer.tally("clrN0")
		for i in 5:
			S_.army.append(J.fcall(J.g(h, "mkMinion"), [{"uid": 71.0 + i, "nick": "N%d" % i}]))
		var holder: Dictionary = S_.army.pop_back()
		S_["hold"] = {"0": {"vats": {"m": holder, "day": 1.0}}}
		var first: Dictionary = S_.army[0]
		first["eq"] = {"weapon": {"u": 900.0, "id": "rustblade"}}
		first["bond"] = {"u": 72.0, "n": "N1"}
		S_.army[1]["bond"] = {"u": 71.0, "n": "N0"}
		J.fcall(ok, [L_GameNights.begin(0.0, [71.0, 72.0, 73.0, 74.0])])
		var N = Night.new(null, 0, 1, 1)
		N.real = L_GameNight.state().night.real
		N.look = L_GameNight.look()
		var r = Night.GATES[0][0].new()
		N.rules = r
		r.start(1, 1, N.real.who.who)
		r.set_holds(N.real.who.hold)
		r.walk(1)
		var has := func(uid: float) -> bool: return L_GameData.S.army.any(func(m): return J.eq(m.uid, uid))
		r.fight = {}
		r.burn("u71")
		N._fix()
		J.fcall(ok, [not has.call(71.0) and has.call(72.0) and has.call(73.0) and has.call(74.0) and has.call(75.0), "the right one, and nobody else"])
		J.fcall(ok, [not N.look.dead.has("u71") and N.look.dead.size() == 4, "the screen sees it too"])
		J.fcall(eq, [S_.memorial.filter(func(e): return J.eq(e.nick, "N0")).size(), 1, "on the Memorial, once"])
		J.fcall(ok, [S_.inv.any(func(it): return J.eq(it.u, 900.0)), "what it wore is in your bag"])
		J.fcall(eq, [S_.night.lost, 1.0])
		r._fight([{"k": "Tunnel Rat", "hp": 1.0, "atk": 1.0}], "post")
		r.fought({"how": "won", "turns": 1, "hp": {"u72": 0.0}})
		L_GameNight.dead.u72.hp = 0.0
		N._fix()
		J.fcall(eq, [N.look.dead.u72.hp, J.m_round(N.look.dead.u72.max * N.Rules.FALLEN_HP), "the fallen get up with a third"])
		r.god = "hon"
		r.bodies = ["Tunnel Rat"]
		r.body("burn")
		N._fix()
		J.fcall(eq, [N.look.dead.u72.hp, N.look.dead.u72.max, "Morrow: whole again"])
		L_GameNight.cmd({"do": "fight", "foes": [{"k": "Tunnel Rat", "hp": 1.0, "atk": 1.0}], "party": N._order(), "boss": null})
		J.fcall(eq, [S_.army.size(), 3, "three stand in the next fight"])
		L_GameRuns.act("strike")
		if S_.mode == "battle":
			L_GameNight.over("fled")
		L_GameNight.state()
		r._lose(r.find("u73"))
		r._lose(r.hold.values()[0])   # one who held a room, lost: nowhere any more
		N._fix()
		L_GameNight.cmd({"do": "keep", "walk": r.keep()})
		L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(JSON.parse_string(JSON.stringify(S_))))   # closed and opened halfway
		S_ = L_GameData.S
		L_GameNights.resume()
		var real: Dictionary = L_GameNight.state().night.real
		J.fcall(eq, [str(real.who.who.map(func(m): return m.id)), str(["u72", "u74"]), "the night goes on with those who are left"])
		L_GameNight.cmd({"do": "finish", "over": "home", "loot": 0.0, "dead": ["u72"], "taken": ["u74"], "hold": {}, "crack": [], "burnt": [{"n": "N0", "k": "Tunnel Rat"}]})
		J.fcall(ok, [has.call(72.0) and S_.army.size() == 1, "one came home"])
		J.fcall(eq, [str(S_.below["0"].map(func(m): return m.uid)), str([74.0]), "one waits in the cells"])
		J.fcall(ok, [S_.hold["0"].is_empty()])
		J.fcall(ok, [not S_.army[0].has("bond") or L_GameFaithStory.bondMate(S_.army[0]) == null, "no friend who is not there"])
		J.fcall(eq, [J.n(S_.burnt.n), 1.0])
		J.fcall(J.g(h, "invariants"), ["after a night that cost three"])
		N.rules = null
		N.free()])
	J.fcall(test, ["A night on the screen: one whom an older game sent home burnt, and who burns again, is written down once", func():
		J.fcall(J.g(h, "fresh"), [20.0])
		var S_: Dictionary = L_GameData.S
		S_["burnt"] = {"n": 2.0, "who": [{"n": "Ash", "k": "Tunnel Rat", "di": 0.0, "day": 3.0}, {"n": "Tam", "k": "Tunnel Rat", "di": 0.0, "day": 3.0}]}
		var ash: Dictionary = J.fcall(J.g(h, "mkMinion"), [{"nick": "Ash"}])
		S_["army"] = [ash]
		J.fcall(eq, [L_GamePlayer.normalizeSave(JSON.parse_string(JSON.stringify(S_))).army.size(), 1, "it stays with you"])
		var burn := func() -> void:
			L_GamePhasesTown.memorialize(ash, {"g": 0.0})
			L_GameLastPage.night_over(0.0, "home", [{"n": "Ash", "k": "Tunnel Rat"}])
		burn.call()
		J.fcall(eq, ["%d %d %d" % [S_.burnt.n, S_.burnt.who.size(), S_.memorial.size()], "2 2 1"])
		burn.call()
		J.fcall(eq, [S_.burnt.n, 3.0, "another of the same name counts"])])
	J.fcall(test, ["A night on the screen: every command reaches the rules as it was sent", func():
		var b := _bridge()
		var got := [null]
		b._gd_bridge = {"handle": func(c): got[0] = c; return {"ok": true}}
		var sent := {"cmd": "night", "do": "gone", "id": "u7", "el": "x", "seq": 5.0, "n": 1.0}
		b.call_cmd(sent.duplicate())
		_bridge()
		J.fcall(ok, [got[0] == sent, str(got[0])])])
