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
		r = enter.call(40.0)
		for e in r.enemies: e.hp = 0.0
		L_GameRuns.checkDeaths()
		L_GameRuns.roomWon()
		J.fcall(eq, [L_GameData.S.mode, "battle", "the room is not won while they are on their way"])
		J.fcall(ok, [not L_GameRuns.liveFoes().is_empty() and not r.has("rank2")])
		J.fcall(ok, [not L_GameWake.can({"di": 0.0, "trial": 1.0}), "Trials and the like set their own foes"])])
