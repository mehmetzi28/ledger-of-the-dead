# Keepsakes: what a gate's hunter or a deep mark elsewhere leaves, worn as a charm (L_GameKeep).
class_name LT_Keepsakes
extends RefCounted


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq = J.g(h, "eq")
	# A fight of three of yours against n plain foes that neither die nor hurt; the first wears k.
	var fight := func(k: String, n := 2, strength := 1) -> Dictionary:
		J.fcall(J.g(h, "fresh"), [30.0])
		var S_: Dictionary = L_GameData.S
		S_["army"] = []
		for i in 3:
			S_["uid"] = J.n(S_.uid) + 1.0
			S_.army.append({"uid": S_.uid, "nick": ["Ada", "Bo", "Cy"][i], "name": "Tunnel Rat", "kind": "Tunnel Rat", "role": "vanguard", "rankI": 0.0, "lvl": 20.0, "lvl0": 20.0, "xp": 0.0,
				"hp": 9000.0, "maxHp": 9000.0, "atk": 100.0 + i * 50.0, "hf": 1.0, "af": 1.0, "stage": 0.0, "traits": []})
		L_GameKeep.give(k, strength)
		J.fcall(ok, [L_GameArmy.giveCharm(S_.army[0].uid, 0.0), "given like any charm"])
		L_GameArmy.takeCharm(S_.army[0].uid)
		L_GameArmy.giveCharm(S_.army[0].uid, 0.0)
		J.fcall(eq, [S_.army[0].sty.filter(func(x): return x[1] == "ch").size(), 1, "off and on again is one line of its story"])
		L_GameRuns.startRun(0.0)
		var r: Dictionary = S_.run
		r["enemies"] = r.enemies.slice(0, 1)
		var e: Dictionary = r.enemies[0]
		for x in ["kit", "kit2", "it", "it2", "aff", "elite", "boss", "abil"]:
			e.erase(x)
		e.merge({"hp": 1.0e7, "maxHp": 1.0e7, "atk": 10.0, "role": "vanguard", "base": "Grave Robber"}, true)
		for i in n - 1:
			var o := e.duplicate(true)
			o["id"] = "x%d" % i
			r.enemies.append(o)
		L_GameKits.echoRoom()
		return r
	var lost := func(e: Dictionary) -> float: return e.maxHp - e.hp

	J.fcall(test, ["Keepsakes: each comes from one place, grows twice there, and lies in the pouch like a charm", func():
		J.fcall(J.g(h, "fresh"), [9.0])
		var S_: Dictionary = L_GameData.S
		var gates := L_GameKeep.THINGS.values().filter(func(t): return t.has("gate")).map(func(t): return t.gate)
		J.fcall(eq, [str(gates), str([0, 1, 2, 3, 4, 5, 6]), "one for every hunter"])
		for i in 4:
			var lines := []
			L_GameKeep.night_won(1.0, lines)
			J.fcall(eq, [lines.size(), 1 if i < 3 else 0])
			J.fcall(eq, [L_GameKeep.rank("kp_lock"), mini(3, i + 1)])
		J.fcall(eq, [S_.charms.size(), 1, "one of a kind"])
		J.fcall(eq, [L_GameArmy.charmName(S_.charms[0]), "Warden's lock III"])
		J.fcall(ok, [L_GameKits.echoTxt("kp_lock").contains("125%")])
		for i in 5:
			L_GamePlayer.tally("pitWins")
		J.fcall(eq, [L_GameKeep.rank("kp_collar"), 1])
		S_["tower"]["best"] = 55.0
		L_GameKeep.on("twWarden")
		J.fcall(eq, [L_GameKeep.rank("kp_step"), 2, "an old climb counts at the next warden"])
		J.fcall(ok, [J.s(S_.notices[0].m).begins_with("A keepsake: Hundredth step II."), "it is new, however strong"])
		S_["iron"] = 1.0
		J.fcall(ok, [not L_GameKeep.give("kp_tail", 1), "Ironman has no nights"])])
	J.fcall(test, ["Keepsakes: a save keeps them, once each, and puts back one that went missing", func():
		var r: Dictionary = fight.call("kp_tail")
		J.fcall(ok, [r != null])
		var S_: Dictionary = L_GameData.S
		L_GameKeep.give("kp_mask", 2)
		var load_ := func(): return L_GamePlayer.normalizeSave(JSON.parse_string(JSON.stringify(S_)))
		var g = load_.call()
		J.fcall(eq, [str(g.keep), str({"kp_tail": 1.0, "kp_mask": 2.0})])
		J.fcall(eq, [g.army[0].charm.k, "kp_tail"])
		J.fcall(eq, [",".join(g.charms.map(func(c): return c.k)), "kp_mask"])
		for where in ["hold", "below"]:   # worn by one who is away for the night
			var h2: Dictionary = JSON.parse_string(JSON.stringify(S_))
			var m = h2.army.pop_front()
			h2[where] = {"1": {"chapel": {"m": m, "day": 1.0}}} if where == "hold" else {"1": [m]}
			J.fcall(eq, [",".join(L_GamePlayer.normalizeSave(h2).charms.map(func(c): return c.k)), "kp_mask", "not copied: " + where])
		S_.charms.append({"k": "kp_tail", "src": "x"})
		S_.charms.append({"k": "kp_root", "src": "x"})
		S_.charms = S_.charms.filter(func(c): return c.k != "kp_mask")
		g = load_.call()
		J.fcall(eq, [",".join(g.charms.map(func(c): return c.k)), "kp_mask", "no second one, none unearned, none lost"])
		S_.erase("keep")
		S_.erase("charms")
		S_.army[0].erase("charm")
		J.fcall(ok, [not load_.call().has("keep"), "an older save stays as it was"])])
	J.fcall(test, ["Keepsakes: what those that strike do", func():
		var r: Dictionary = fight.call("kp_edge")
		L_GameRuns.act("strike")
		J.fcall(ok, [lost.call(r.enemies[1]) > 0.0, "the Torn edge cuts the other one too"])
		r = fight.call("kp_tail")
		r.enemies[0].hp = 1.0
		L_GameData.S.army = L_GameData.S.army.slice(0, 1)
		L_GameData.S.player["mana"] = 0.0
		var m = L_GameData.S.army[0]
		L_GameRuns.HITTER = m
		r.enemies[0].hp = 0.0
		L_GameRuns.checkDeaths()
		L_GameKeep.again(m, r.enemies[0])
		J.fcall(ok, [lost.call(r.enemies[1]) > 0.0, "the Tail-knot goes on to the next"])
		r = fight.call("kp_ember", 3)
		m = L_GameData.S.army[0]
		L_GameKeep.landed(m, r.enemies[0], 1.0, "phys")
		J.fcall(eq, [r.enemies.filter(func(e): return J.t(J.g(e.get("dots"), "burn"))).size(), 1])
		L_GameKeep.landed(m, r.enemies[0], 1.0, "phys")
		J.fcall(eq, [r.enemies.filter(func(e): return J.t(J.g(e.get("dots"), "burn"))).size(), 3, "a burning foe passes it on"])
		r = fight.call("kp_root", 3, 2)
		m = L_GameData.S.army[0]
		for e in r.enemies:
			L_GameKeep.landed(m, e, 1.0, "phys")
		J.fcall(eq, [r.enemies.filter(func(e): return J.t(e.get("stun"))).size(), 2, "two foes at its second strength"])
		r = fight.call("kp_tooth", 1)
		L_GameKeep.cast()
		J.fcall(ok, [lost.call(r.enemies[0]) > 0.0, "the Bishop's tooth answers a skill"])
		r = fight.call("kp_step", 1)
		m = L_GameData.S.army[0]
		J.fcall(eq, [L_GameKeep.hit_k(m), 1.0])
		r["turn"] = 3.0
		J.fcall(eq, [snappedf(L_GameKeep.hit_k(m), 0.001), 1.24])
		r["turn"] = 99.0
		J.fcall(eq, [snappedf(L_GameKeep.hit_k(m), 0.001), 1.96, "eight steps at most"])
		r = fight.call("kp_glass", 1)
		m = L_GameData.S.army[0]
		L_GameKeep.again(m, r.enemies[0])
		var one: float = lost.call(r.enemies[0])
		J.fcall(ok, [one > 0.0])
		r["turn"] = 2.0
		L_GameKeep.again(m, r.enemies[0])
		J.fcall(eq, [lost.call(r.enemies[0]), one, "only on the first turn"])])
	J.fcall(test, ["Keepsakes: what those that stand, lead and mourn do", func():
		var r: Dictionary = fight.call("kp_crown", 1)
		var S_: Dictionary = L_GameData.S
		J.fcall(ok, [L_GameKeep.order(S_.army[0])])
		J.fcall(ok, [r.log.any(func(l): return str(l).contains("Cy obeys Ada")), "the strongest of the others"])
		S_.army = S_.army.slice(0, 1)
		J.fcall(ok, [not L_GameKeep.order(S_.army[0]), "alone it strikes itself"])
		r = fight.call("kp_lock", 2)
		S_ = L_GameData.S
		var b: Array = L_GameKeep.blow(r.enemies[0], S_.player, 100.0)
		J.fcall(ok, [is_same(b[0], S_.army[0])])
		J.fcall(eq, [b[1], 50.0, "half as hard"])
		J.fcall(eq, [lost.call(r.enemies[0]), 0.0])
		L_GameKeep.back(r.enemies[0])
		J.fcall(ok, [lost.call(r.enemies[0]) > 0.0, "and it strikes back"])
		J.fcall(ok, [is_same(L_GameKeep.blow(r.enemies[1], S_.player, 100.0)[0], S_.player), "one blow a turn"])
		r = fight.call("kp_collar", 2)
		S_ = L_GameData.S
		r.enemies[1].atk = 50.0
		J.fcall(eq, [L_GameGateRules.foeReach(r.enemies[1], L_GameRuns.allies()).size(), 1])
		J.fcall(ok, [is_same(L_GameGateRules.foeReach(r.enemies[1], L_GameRuns.allies())[0], S_.army[0])])
		J.fcall(ok, [L_GameGateRules.foeReach(r.enemies[0], L_GameRuns.allies()).size() > 1, "the others go where they like"])
		J.fcall(eq, [L_GameKeep.blow(r.enemies[1], S_.army[0], 100.0)[1], 75.0])
		J.fcall(eq, [L_GameKeep.blow(r.enemies[0], S_.army[0], 100.0)[1], 100.0])
		r.enemies[1].atk = 1000.0
		var told: float = L_GameGateRules.foeBlow(r.enemies[1], S_.army[0])
		var worn: Dictionary = S_.army[0].charm
		S_.army[0].erase("charm")
		J.fcall(eq, [snappedf(told / L_GameGateRules.foeBlow(r.enemies[1], S_.army[0]), 0.01), 0.75, "the sign over the foe knows"])
		S_.army[0]["charm"] = worn
		told = L_GameGateRules.foeBlow(r.enemies[1], S_.army[0])   # with the draught of iron and a ward, too
		S_.run["iron"] = J.n(S_.run.turn) + 2.0
		J.fcall(eq, [snappedf(L_GameGateRules.foeBlow(r.enemies[1], S_.army[0]) / told, 0.01), 0.75, "it knows the iron draught"])
		S_.run.erase("iron")
		S_.army[0]["mw"] = 10.0
		J.fcall(eq, [L_GameGateRules.foeBlow(r.enemies[1], S_.army[0]), told - 10.0, "and a minion's ward"])
		S_.army[0].erase("mw")
		r = fight.call("kp_mask", 1)
		S_ = L_GameData.S
		S_.army[0].hp = 1000.0
		L_GameRuns.hurtAlly(S_.army[2], 1.0e9)
		J.fcall(eq, [S_.army[2].hp, 0.0])
		J.fcall(ok, [S_.army[0].hp > 1000.0, "it mends"])
		J.fcall(eq, [snappedf(L_GameKeep.hit_k(S_.army[0]), 0.01), 1.0 + snappedf(S_.army[2].atk * 0.6 / S_.army[0].atk, 0.01)])
		L_GameKits.echoRoom()
		J.fcall(eq, [L_GameKeep.hit_k(S_.army[0]), 1.0, "until the fight is over"])])
	J.fcall(test, ["Keepsakes: the Charms page shows those you have, and where the others are", func():
		fight.call("kp_ember")
		L_GameData.S.run = null
		L_GameData.S.mode = "town"
		L_GameKeep.give("kp_tail", 1)
		L_ScreensArmy.charms_html()
		var d: Dictionary = L_Screens.data().cboard
		var tiles := func(id: String) -> Array:
			for x in d.secs:
				if x.id == id: return x.tiles
			return []
		J.fcall(eq, [tiles.call("worn")[0].name, "Ember splinter"])
		J.fcall(eq, [tiles.call("pouch")[0].name, "Tail-knot"])
		J.fcall(eq, [tiles.call("pouch")[0].src, "Stronger: Win another night in the Rat Warren"])
		J.fcall(eq, [tiles.call("find").size(), 9])
		J.fcall(eq, [tiles.call("find")[0].src, "Win a night in the Sunken Crypt"])
		J.fcall(L_UiInput.ACTIONS["mkpick"], ["charm|f:kp_lock"])
		L_ScreensArmy.charms_html()
		J.fcall(eq, [L_Screens.data().cboard.pan.name, "Warden's lock", "one you have not opens and says where it is"])])
