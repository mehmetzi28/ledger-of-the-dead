# A gate you have outgrown sends a second rank (L_GameWake).
class_name LT_Wake
extends RefCounted


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq = J.g(h, "eq")
	var enter := func(lvl: float) -> Dictionary:
		J.fcall(J.g(h, "fresh"), [30.0])
		L_GameWake.ON = true
		var S_: Dictionary = L_GameData.S
		S_.player.lvl = lvl
		L_GameRuns.startRun(0.0)
		return S_.run
	J.fcall(test, ["Outgrown gates: a room your army would empty at once has a second rank below, weighed on your army; it comes on turn 2 or when the first have fallen", func():
		J.fcall(ok, [not enter.call(L_GameData.gateRec(0.0)).has("rank2"), "a gate of your own level does not wake"])
		J.fcall(ok, [not enter.call(L_GameWake.FROM - 1.0).has("rank2"), "nor does any gate for a young hero"])
		var r: Dictionary = enter.call(40.0)
		var n: int = r.enemies.size()
		J.fcall(eq, [r.rank2.size(), n])
		var all := 0.0
		for e in r.rank2: all += e.maxHp
		J.fcall(ok, [all >= L_GameWake.round_of(n) * L_GameWake.LAST * 0.98])
		J.fcall(eq, [L_Inside.state().run.late, n, "the fight's screen says how many"])
		L_GameFights.rankTurn(r)
		J.fcall(eq, [r.enemies.size(), n, "not on turn 1"])
		r.turn = 2.0
		L_GameFights.rankTurn(r)
		J.fcall(eq, [r.enemies.size(), n * 2])
		var led: Array = r.enemies.filter(func(e): return J.t(e.get("charging")))
		J.fcall(eq, [",".join(led.map(func(e): return str(e.move))), "sunder", "in the first room one leader comes up gathering"])
		J.fcall(ok, [L_Inside.foeUnit(led[0]).has("gather"), "its card says what for"])
		J.fcall(eq, [",".join(L_UiScreens.chargeAns()), "vanguard,chill,striker", "and the bar marks what answers it"])
		r = enter.call(40.0)
		for e in r.enemies: e.hp = 0.0
		L_GameRuns.checkDeaths()
		L_GameRuns.roomWon()
		J.fcall(eq, [L_GameData.S.mode, "battle", "the room is not won while they are on their way"])
		J.fcall(ok, [not L_GameRuns.liveFoes().is_empty() and not r.has("rank2")])
		r = enter.call(40.0)
		r["room"] = 1.0
		L_GameWake.wake(r, r.enemies, null)
		J.fcall(eq, [r.rank2.filter(func(e): return e.has("lead")).size(), mini(2, r.rank2.size()), "further in, two at once"])
		var P_: Dictionary = L_GameData.S.player
		P_.hp = L_GamePlayer.pMax()
		P_.shield = 0.0
		P_.mana = 50.0
		r.enemies[0].move = "wail"
		r["warded"] = r.turn
		L_GameWake.wail(r.enemies[0])
		J.fcall(eq, [P_.hp, L_GamePlayer.pMax(), "a ward raised this turn takes Grave Wail whole"])
		J.fcall(ok, [L_UiView.trText(J.s(r.log[0].m)) != J.s(r.log[0].m), "in Turkish too"])
		r["warded"] = r.turn - 1.0
		L_GameWake.wail(r.enemies[0])
		J.fcall(ok, [P_.hp < L_GamePlayer.pMax() * 0.75, "an older one does not"])
		J.fcall(ok, [L_UiView.trText(J.s(r.log[0].m)) != J.s(r.log[0].m)])
		J.fcall(ok, [not L_GameWake.can({"di": 0.0, "trial": 1.0}), "Trials and the like set their own foes"])])
	J.fcall(test, ["The band over a fight names no foe: a great move is its name and what stops it, a plain blow says nothing, the rest loses the name", func():
		var r: Dictionary = enter.call(40.0)
		var n: String = r.enemies[0].name
		var other: String = r.enemies[-1].name
		L_Inside._foe_names.clear()
		L_Inside._see_foes()
		r.enemies[0].charging = true
		r.enemies[0].move = "sunder"
		J.fcall(eq, [L_Inside.bar_line(n + " gathers itself for Sundering Blow! One blow.", "bad"), "Sundering Blow  ·  Taunt it onto a vanguard, or freeze it"])
		J.fcall(eq, [L_Inside.bar_line(n + " hits you for 12 (crit).", "bad"), ""])
		J.fcall(eq, [L_Inside.bar_line(n + "'s Grave Wail strikes you for 12.", "bad"), "Grave Wail strikes you for 12."])
		J.fcall(eq, [L_Inside.bar_line("More come up from below: %s, %s." % [n, other], "bad"), "More come up from below."])
		J.fcall(eq, [L_Inside.bar_line("Bram is down.", "bad"), "Bram is down."])
		J.fcall(eq, [L_Inside.bar_line("You strike " + n + " for 12.", ""), "", "only what matters is said"])
		r["siege"] = 1.0   # a siege opens with who comes
		r["rooms"] = 4.0
		J.fcall(eq, [L_Inside.bar_line("The Purge: the Grand Inquisitor comes at every wall at once.", "bad"), ""])
		for t in L_GameSiege2.STIERS:
			J.fcall(eq, [L_Inside.bar_line("Tier 3: %s. %s" % [t.name, t.rule], "bad"), "4 waves"])
		var was = L_GameData.S.get("nem")
		L_GameData.S["nem"] = [{"name": "Gnash the Unburied"}]
		L_Inside._see_foes()
		J.fcall(eq, [L_Inside.bar_line("Gnash the Unburied has come down the road with the living. It waits for the last wave.", "bad"), "Has come down the road with the living. It waits for the last wave."])
		L_GameData.S["nem"] = was
		r.erase("siege")
		L_Scenes.VIEW["lang"] = "tr"
		var said := L_Inside.bar_line(n + " marks Lull: next turn every foe that can reach it strikes it.", "bad")
		L_Scenes.VIEW["lang"] = "en"
		J.fcall(ok, [said.begins_with("Lull hizmet") and not said.contains(n), "in Turkish too: " + said])])
