# Every fighter has its turn (L_GameTurns): the round behind the switch.
class_name LT_Turns
extends RefCounted

const T := preload("res://game/game_turns.gd")


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test := func(n: String, f: Callable): J.fcall(J.g(h, "test"), ["Turns: " + n, func():
		f.call()
		T.want = false
		T.on = false])
	var ok := func(c, m := ""): J.fcall(J.g(h, "ok"), [c, m])
	var eq := func(a, b, m := ""): J.fcall(J.g(h, "eq"), [a, b, m])
	var foe := func(o := {}): return J.fcall(J.g(h, "foe"), [{"hp": 100000.0, "atk": 1.0}.merged(o, true)])
	## Your dead by role, against these foes; every roll is a half.
	var field := func(roles: Array, foes: Array) -> Array:
		J.fcall(J.g(h, "fresh"), [30.0])
		T.want = true
		for x in roles: J.fcall(J.g(h, "mkMinion"), [{"role": x, "lvl": 30.0}])
		J.fcall(J.g(h, "arena"), [foes])
		J.fcall(J.g(h, "fix"), [0.5])
		L_GameData.S.player.hp = L_GamePlayer.pMax()
		for m in L_GameData.S.army: m.hp = m.maxHp
		L_GameGateRules.planFoes()
		return L_GameData.S.army.map(func(m): return L_GameRuns.fxKey(m))
	var order := func() -> String: return "".join(T.view().order.map(func(x): return ("p" if x.k == "p" else "y") if x.side == "you" else "f"))
	var same_ := func(a, b, m := ""): eq.call(str(a), str(b), m)
	var boss := {"boss": true, "abil": "sunder", "abilT": 9.0, "role": "reaper"}

	test.call("late in a fight a foe's shield is worth nothing, so that no fight is a draw", func():
		field.call(["striker"], [foe.call()])
		var e: Dictionary = L_GameData.S.run.enemies[0]
		var shield := func(turn: float) -> float:
			L_GameData.S.run.turn = turn
			e["shield"] = 0.0
			e["it"] = {"k": "shield", "t": e.id}
			L_GameKits.kitAct(e, e.it)
			return e.shield
		ok.call(shield.call(3.0) > 0.0)
		eq.call(shield.call(16.0), 0.0))

	test.call("the Hundredth step climbs twice as fast, and no higher", func():
		field.call(["striker"], [foe.call()])
		var m: Dictionary = L_GameData.S.army[0]
		L_GameData.S["keep"] = {"kp_step": 1.0}
		m["charm"] = {"k": "kp_step"}
		var plain: float = L_GameKeep.hit_k(m)
		L_GameData.S.run.turn = 3.0
		eq.call(snappedf(L_GameKeep.hit_k(m) - plain, 0.001), 0.48)
		L_GameData.S.run.turn = 99.0
		eq.call(snappedf(L_GameKeep.hit_k(m) - plain, 0.001), 0.96))

	test.call("you open the round, then the sides mix evenly; nothing of yours acts without a press", func():
		var k: Array = field.call(["vanguard", "striker", "mender", "reaper"], [foe.call(boss)])
		eq.call(order.call(), "pyyfyy")
		eq.call(T.up(), "p")
		L_GameRuns.act("strike")
		eq.call(T.up(), k[0])
		var hp: float = L_GameData.S.run.enemies[0].hp
		eq.call(L_GameRuns.act("strike"), false, "you have had your turn")
		eq.call(L_GameData.S.run.enemies[0].hp, hp)
		ok.call(T.press(k[0], "strike"))
		ok.call(L_GameData.S.run.enemies[0].hp < hp)
		eq.call(T.press(k[0], "strike"), false, "a late press, meant for the one before, is dropped")
		eq.call(T.up(), k[1])
		ok.call(T.press(k[1], "strike"))
		eq.call(T.up(), k[2], "the boss has had its turn between the two")
		eq.call(",".join(T.view().beats.map(func(b): return b.k)), "%s,%s" % [k[1], L_GameData.S.run.enemies[0].id])
		eq.call(L_GameData.S.run.turn, 1.0)
		T.press(k[2], "strike")
		T.press(k[3], "strike")
		eq.call(T.up(), "p")
		eq.call(L_GameData.S.run.turn, 2.0, "a new round")
		field.call(["vanguard"], [foe.call(), foe.call()])
		eq.call(order.call(), "pfyf", "where they outnumber yours, a foe comes first")
		field.call(["striker", "striker"], [foe.call(), foe.call()])
		eq.call(order.call(), "pyfyf", "yours on a tie")
		L_GameRuns.act("strike")
		ok.call(L_Inside.state().turns.up == T.up(), "the screen is told")
		var was: String = T.up()
		L_Inside.press("turn", was + "|strike|" + str(L_GameData.S.run.enemies[1].id))
		ok.call(T.up() != was and L_GameData.S.run.target == L_GameData.S.run.enemies[1].id, "and its press goes the same way")
		T.on = false
		eq.call(L_Inside.state().turns, null))
	test.call("one that waits acts at the end of the round, once a round", func():
		var k: Array = field.call(["vanguard", "striker"], [foe.call()])
		L_GameRuns.act("strike")
		ok.call(T.press(k[0], "wait"))
		eq.call(T.up(), k[1])
		T.press(k[1], "strike")
		eq.call(T.up(), k[0])
		eq.call(T.press(k[0], "wait"), false)
		T.press(k[0], "strike")
		eq.call(T.up(), "p")
		L_GameRuns.act("strike")
		T.press(k[0], "strike")
		eq.call(T.press(k[1], "wait"), false, "the last has nobody to wait for"))
	test.call("a frozen foe and a rooted minion lose one turn, whenever it comes, and the order shows it", func():
		var e: Dictionary = foe.call()
		var k: Array = field.call(["vanguard", "striker"], [e])
		e.stun = 1.0
		ok.call(T.view().order.any(func(x): return x.k == e.id and x.lost))
		var m: Dictionary = L_GameData.S.army[1]
		m.root = L_GameData.S.run.turn + 3.0
		ok.call(T.view().order.any(func(x): return x.k == k[1] and x.lost))
		var hp: float = L_GameData.S.player.hp + L_GameData.S.army[0].hp + m.hp
		T.act_round("strike")
		eq.call(L_GameData.S.player.hp + L_GameData.S.army[0].hp + m.hp, hp, "nobody was struck")
		ok.call(not m.has("root") and not J.t(e.stun))
		L_GameRuns.act("strike")
		T.press(k[0], "strike")
		m.root = L_GameData.S.run.turn + 3.0
		ok.call(T.view().order.any(func(x): return x.k == k[1] and x.lost), "given in the middle of a round")
		field.call(["striker", "striker"], [e])
		k = L_GameData.S.army.map(func(x): return L_GameRuns.fxKey(x))
		L_GameRuns.act("strike")
		T.press(k[0], "strike")
		L_GameData.S.army[0].root = L_GameData.S.run.turn + 3.0
		T.press(k[1], "strike")
		eq.call(T.up(), "p")
		L_GameRuns.act("strike")
		eq.call(T.up(), k[1], "it had acted: its turn in the next round is the one lost"))
	test.call("Taunt pulls the foes until its next turn, at once and for less; then it rests", func():
		var e: Dictionary = foe.call({"atk": 40.0})
		var k: Array = field.call(["vanguard", "vanguard"], [e])
		var a: Array = L_GameData.S.army
		L_GameRuns.act("strike")
		e.it = {"k": "atk", "t": "p"}
		var free = L_GameRuns.blowOn(a[0], 1000.0)
		ok.call(T.press(k[0], "role"))
		var hits: Array = T.view().beats
		ok.call(hits[1].fx.has(k[0]) and not hits[1].fx.has("p"), "the blow meant for you lands on it")
		ok.call(absf(L_GameRuns.blowOn(a[0], 1000.0) - free * 0.5) <= 2.0, "it takes half")
		eq.call(e.get("it"), null)
		T.press(k[1], "strike")
		eq.call(e.it.t, k[0], "the next intent is on it too, not on the other vanguard")
		L_GameRuns.act("strike")
		eq.call(T.up(), k[0])
		ok.call(not T.taunting(a[0]) and L_GameData.S.run.taunt == 0.0, "its turn has come: over")
		eq.call(T.why(a[0], "role"), "It rests: ready again next turn.")
		eq.call(T.press(k[0], "role"), false)
		T.press(k[0], "strike")
		T.press(k[1], "strike")
		L_GameRuns.act("strike")
		eq.call(T.why(a[0], "role"), "")
		L_GameData.S.run.charm = "ch_order"
		T.press(k[0], "role")
		T.press(k[1], "strike")
		L_GameRuns.act("strike")
		ok.call(T.press(k[0], "role"), "the Extra Order charm: once a fight it need not rest")
		T.press(k[1], "strike")
		L_GameRuns.act("strike")
		eq.call(T.press(k[0], "role"), false))
	test.call("a Sundering Blow lands on the one who taunts, on the boss's next turn", func():
		var b: Dictionary = foe.call(boss.merged({"atk": 50.0, "abilT": 1.0}, true))
		var k: Array = field.call(["vanguard", "striker"], [b])
		T.act_round("strike")
		ok.call(b.charging, "gathered on its turn")
		L_GameRuns.act("strike")
		ok.call(T.view().moves[1].answers, "the tile that answers it is marked")
		var hp: float = L_GameData.S.player.hp
		T.press(k[0], "role")
		eq.call([b.charging, L_GameData.S.player.hp] == [false, hp], true)
		ok.call(L_GameData.S.army[0].hp < L_GameData.S.army[0].maxHp))
	test.call("Focus is a sure crit and breaks a gathering blow, once a fight for each striker", func():
		var b: Dictionary = foe.call(boss)
		var k: Array = field.call(["striker"], [b])
		L_GameRuns.act("strike")
		b.merge({"charging": true, "move": "sunder"}, true)
		ok.call(T.press(k[0], "role"))
		ok.call(not b.charging)
		ok.call(not J.t(L_GameData.S.run.focus))
		T.act_round("strike")
		L_GameRuns.act("strike")
		b.merge({"charging": true, "move": "sunder"}, true)
		T._go(L_GameData.S.run)
		eq.call(T.view().moves[1].answers, false)
		var how := b.charging as bool
		var seen := [false]
		var was = L_Fx.spy
		L_Fx.spy = func(kind, _k, _o): seen[0] = seen[0] or (kind == "turn" and b.charging)
		T.press(k[0], "role")
		L_Fx.spy = was
		ok.call(how and seen[0], "the second time it only hurts: the boss still had it when its turn came"))
	test.call("a broken focus gives its cue once, by the move's name alone; a great blow that lands gives none", func():
		for x in [["role", 1], ["strike", 0]]:
			var b: Dictionary = foe.call(boss)
			var k: Array = field.call(["striker"], [b])
			L_GameRuns.act("strike")
			b.merge({"charging": true, "move": "sunder"}, true)
			var cues := []
			var was = L_Fx.spy
			L_Fx.spy = func(kind, _k, o):
				if kind == "broke": cues.append(o)
			T.press(k[0], x[0])
			L_Fx.spy = was
			same_.call(cues, [{"move": "Sundering Blow"}] if x[1] else [], x[0])
		ok.call(L_UiView.trText("Sundering Blow broken") != "Sundering Blow broken"))
	test.call("a great blow that is stopped leaves the foe sundered, and a clean body; one that lands does not, nor does one that never hurts", func():
		var b: Dictionary = foe.call(boss)
		# [who presses, the blow, their move, your ward] -> is it open?
		for x in [["striker", "sunder", "role", 0.0, true], ["striker", "hymn", "role", 0.0, false], ["striker", "sunder", "strike", 0.0, false],
				["vanguard", "sunder", "role", 0.0, true], ["striker", "wail", "strike", 1e6, true], ["striker", "hymn", "strike", 0.0, false]]:
			b = foe.call(boss.merged({"atk": 50.0}, true))
			var k: Array = field.call([x[0]], [b])
			L_GameRuns.act("strike")
			b.merge({"charging": true, "move": x[1]}, true)
			L_GameData.S.player.shield = x[3]
			ok.call(T.press(k[0], x[2]))
			ok.call(not b.charging)
			same_.call([T.opened(b), L_GameGateRules.hasSt(b, "sundered")], [x[4], x[4]], str(x))
			b["lt"] = null
			eq.call(L_GameGateRules.deathCond(b, 1.0) == "clean", x[4], str(x))
			if x[4]:
				b.merge({"lt": "fire", "res": {"fire": -0.9}}, true)
				eq.call(L_GameGateRules.deathCond(b, 1.0), "undone", "it raises better than a clean one")
				b["dots"] = {"blight": {"d": 1.0, "t": 2.0}}
				eq.call(L_GameGateRules.deathCond(b, 1.0), "clean", "and a rotten one worse")
				L_GameData.S.run.turn += 2.0
				ok.call(not T.opened(b), "a later sundering is another"))
	test.call("an Edict on the vanguard who taunts is not stopped by it; on another it is", func():
		for own in [true, false]:
			var b: Dictionary = foe.call(boss.merged({"atk": 50.0}, true))
			var k: Array = field.call(["vanguard", "striker"], [b])
			L_GameRuns.act("strike")
			b.merge({"charging": true, "move": "edict", "edictT": k[0 if own else 1]}, true)
			ok.call(T.press(k[0], "role"))
			eq.call(T.opened(b), not own))
	test.call("Focus crits only a foe that gathers or is afflicted; Curse lasts a turn longer; Execute doubles on the sundered", func():
		var f: Dictionary = foe.call()
		var k: Array = field.call(["striker", "striker"], [f])
		var crits := func(): return L_GameData.S.run.log.filter(func(l): return J.s(J.g(l, "m")).contains("(crit)")).size()
		L_GameRuns.act("strike")
		var n: int = crits.call()
		T.press(k[0], "role")
		eq.call(crits.call(), n, "a plain strike")
		L_GameGateRules.addSt(f, "chilled", 3.0)
		T.press(k[1], "role")
		eq.call(crits.call(), n + 1)
		f = foe.call()
		k = field.call(["hexer", "striker"], [f])
		L_GameRuns.act("strike")
		T.press(k[0], "role")
		eq.call(f.st.hexed, L_GameArmy.HEX_T + 1.0)
		var took := []
		for mv in ["strike", "role"]:
			f = foe.call()
			k = field.call(["reaper", "striker"], [f])
			L_GameRuns.act("strike")
			L_GameGateRules.addSt(f, "sundered", 3.0)
			var hp: float = f.hp
			T.press(k[0], mv)
			took.append(hp - f.hp)
		ok.call(took[1] >= took[0] * 1.9, str(took)))
	test.call("Bone Shield is twice as strong while a foe gathers, and its tile answers what a ward can take", func():
		var b: Dictionary = foe.call(boss)
		var k: Array = field.call(["mender", "striker"], [b])
		var m: Dictionary = L_GameData.S.army[0]
		m.atk = 10.0
		for mv in ["", "wail", "hymn"]:
			L_GameData.S.run.erase("rnd")
			L_GameRuns.act("strike")
			b.merge({"charging": mv != "", "move": mv if mv else null, "abilT": 9.0}, true)
			eq.call(T.view().moves[1].answers, mv == "wail", mv)
			L_GameData.S.army[1]["mw"] = 0.0
			T._role(L_GameData.S.run, m, L_GameData.S.army[1])
			eq.call(L_GameData.S.army[1].mw, 15.0 if mv == "" else 30.0, mv))
	test.call("a boss by day lasts longer and begins later; one on a climb is as it was", func():
		var on_ := L_GameWake.ON
		for x in [[{}, 1e9, T.ROUNDS.boss * T.BOSS_SPAN[1], 1.0], [{"di": 1.0}, 1.0, T.BOSS_OLD[0], 2.0], [{"di": 0.0}, 1.0, T.BOSS_OLD[0] * T.BOSS_GATE[0], 2.0], [{"tw": 1.0}, 1e9, T.HARD_BOSS * T.HARD_SPAN[1], 0.0]]:
			field.call(["vanguard", "striker", "mender", "reaper"], [foe.call()])
			L_GameWake.ON = true   # (field turned it off)
			var b: Dictionary = foe.call(boss.merged({"hp": x[1], "maxHp": x[1]}, true))
			var r: Dictionary = {"di": 6.0, "heat": 0.0}.merged(x[0], true)
			T.weigh(r, [b])
			ok.call(absf(b.maxHp / L_GameWake.round_of(1) - x[2]) < 0.1, str(x))
			eq.call(b.abilT, 9.0 + x[3])
		L_GameWake.ON = on_)
	test.call("the other moves: Execute, Curse, Bone Shield, a chosen mend, an Elder's power", func():
		var f: Array = [foe.call(), foe.call(), foe.call({"role": "mender"})]
		var k: Array = field.call(["reaper", "hexer", "mender", "striker"], f)
		var a: Array = L_GameData.S.army
		f[0].hp = 30000.0
		L_GameData.S.run.target = f[0].id
		L_GameRuns.act("strike")
		while T.up() != k[0]: T.press(T.up(), "strike")
		eq.call(T.press(k[0], "strike", f[2].id), false, "a reaper can not reach the back row")
		var n := [f[0].hp, f[1].hp, f[2].hp]
		ok.call(T.press(k[0], "role", T.reach(a[0], "role")[0]))
		eq.call([f[0].hp, f[1].hp, f[2].hp].filter(func(x): return not n.has(x)).size(), 1, "Execute does not cleave")
		while T.up() != k[1]: T.press(T.up(), "strike")
		ok.call(T.press(k[1], "role", f[1].id))
		for e in f: eq.call(L_GameGateRules.hasSt(e, "hexed"), L_GameGateRules.rowOf(e) == L_GameGateRules.rowOf(f[1]), "Curse: that row")
		while T.up() != k[2]: T.press(T.up(), "strike")
		ok.call(T.press(k[2], "role", k[3]))
		ok.call(a[3].mw > 0.0, "Bone Shield on one of yours")
		while T.up() != "p": T.press(T.up(), "strike")
		L_GameRuns.act("strike")
		while T.up() != k[2]: T.press(T.up(), "strike")
		a[3].hp = 1.0
		a[0].hp = a[0].maxHp - 1.0
		ok.call(T.press(k[2], "strike", k[0]))
		eq.call(a[0].hp, a[0].maxHp, "mends the one you choose, not the worst hurt")
		while T.up() != "p": T.press(T.up(), "strike")
		a[1].stage = 2.0
		eq.call(L_GameRuns.act("ma:" + J.s(a[1].uid)), false, "not your turn's to spend")
		L_GameRuns.act("strike")
		while T.up() != k[1]: T.press(T.up(), "strike")
		var was: Callable = L_Scenes.sfx
		var heard := []
		L_Scenes.sfx = func(s = null): heard.append(s)
		ok.call(T.press(k[1], "elder", f[0].id))
		L_Scenes.sfx = was
		ok.call(heard.has("elder"), "an Elder's power is heard")
		ok.call(f[0].has("doom") and T.up() != k[1])
		eq.call(T.why(a[1], "elder"), "Used up in this fight."))
	test.call("a fight won in the middle of a round ends there, and the next begins with you", func():
		var e: Dictionary = foe.call()
		var k: Array = field.call(["striker", "striker", "striker"], [e])
		L_GameRuns.act("strike")
		e.hp = 1.0
		ok.call(T.press(k[0], "strike"))
		eq.call(L_GameData.S.mode, "raise")
		eq.call(T.up(), "")
		eq.call(T.press(k[1], "strike"), false)
		eq.call(L_GameData.S.run.turn, 1.0, "no end of a round")
		J.fcall(J.g(h, "arena"), [[foe.call()]])
		eq.call(T.up(), "p"))
	test.call("a boss turns the moment its line is crossed, on a minion's turn", func():
		J.fcall(J.g(h, "fresh"), [30.0])
		var b = J.fcall(J.g(h, "bossFight"), [1.0])
		var k: Array = field.call(["striker", "striker"], [b])
		L_GameRuns.act("strike")
		ok.call(not J.t(b.get("phase2")))
		b.hp = b.maxHp * 0.5 + 1.0
		T.press(k[0], "strike")
		ok.call(J.t(b.get("phase2")))
		eq.call(T.up(), k[1]))
	test.call("haste strikes right after its own turn; a hex on one who has acted counts from the next round", func():
		var e: Dictionary = foe.call()
		var k: Array = field.call(["striker", "striker"], [e])
		L_GameRuns.act("strike")
		var m: Dictionary = L_GameData.S.army[0]
		L_GameGateRules.addSt(m, "hasted", 1.0)
		var hits := [0]
		var was = L_Fx.spy
		L_Fx.spy = func(kind, _k, _o): hits[0] += 1 if kind == "mhit" else 0
		T.press(k[0], "strike")
		L_Fx.spy = was
		eq.call(hits[0], 2)
		L_GameGateRules.addSt(m, "hexed", 1.0)
		eq.call(m.st.hexed, 2.0)
		L_GameGateRules.addSt(L_GameData.S.army[1], "hexed", 1.0)
		eq.call(L_GameData.S.army[1].st.hexed, 1.0))
	test.call("the trial in the Crypt is weighed in rounds, four foes at once; the rest fill the gaps", func():
		J.fcall(J.g(h, "fresh"), [5.0])
		T.want = true
		var R = load("res://scripts/night_rules_crypt.gd")
		var s = R.new()
		L_GameNight.begin(s.first)
		var ids: Array = s.first.map(func(m): return m.id)
		L_GameNight.fight([R.H, R.H, R.P, R.H, R.G], ids)
		var r: Dictionary = L_GameData.S.run
		eq.call([r.enemies.size(), r.rank2.size()] == [4, 1], true)
		var all: float = (r.enemies + r.rank2).reduce(func(n, e): return n + e.maxHp, 0.0)
		var share: float = [R.H, R.H, R.P, R.H, R.G].reduce(func(n, f): return n + f.get("hp", 1.0), 0.0) / 5.0
		ok.call(absf(all / L_GameWake.round_of(4) - T.TRIAL.room[0] * share * 1.25) < 0.1, "a fifth foe brings a quarter more")
		r.turn = 2.0
		L_GameFights.rankTurn(r)
		eq.call(r.enemies.size(), 4, "no place yet")
		r.enemies[0].hp = 0.0
		L_GameRuns.checkDeaths()
		L_GameFights.rankTurn(r)
		eq.call([r.enemies.size(), r.has("rank2")] == [5, false], true)
		L_GameNight.fight([], ids, s.hunter.strong)
		ok.call(absf(L_GameData.S.run.enemies[0].maxHp / L_GameWake.round_of(1) - T.TRIAL.boss[0]) < 0.1)
		L_GameRuns.flee()
		L_GameNight.end())
	## Six of yours in a gate, against one who falls to nobody.
	var six := func(foes := [foe.call()]) -> Dictionary:
		field.call(["vanguard", "striker", "mender", "reaper", "striker", "hexer"], foes)
		return L_GameData.S.run
	var same := func(a, b, m := ""): eq.call(str(a), str(b), m)
	var uids := func(a: Array) -> Array: return a.map(func(m): return m.uid)
	test.call("four of yours fight, the first of the army; the others wait and step up where one fell", func():
		var r: Dictionary = six.call()
		var army: Array = L_GameData.S.army
		same.call(uids.call(T.field()), uids.call(army.slice(0, 4)))
		eq.call(L_GameRuns.allies().size(), 5)
		eq.call(T.view().order.size(), 6, "you, four and the foe")
		same.call([L_Inside.state().army.size(), L_Inside.state().behind.size()], [4, 2])
		var strong: Dictionary = army[4]
		strong["atk"] = 1e9
		ok.call(not is_same(L_GameBossKits.strongestMinion(), strong), "nobody aims at one who waits")
		ok.call(is_equal_approx(L_GameWake.round_of(1), L_GameWake.round_of(1, army.slice(0, 4))), "and their blows do not count")
		army[1].hp = 0.0
		T.act_round("strike")
		same.call(uids.call(T.field()), uids.call([army[0], army[2], army[3], army[4]]), "the next round, in the order of the army")
		ok.call(r.log.any(func(l): return J.s(J.g(l, "m")).contains("steps up")), "and it is said")
		army[1].hp = 5.0
		same.call(uids.call(T.behind()), uids.call([army[1], army[5]]), "one raised again waits behind")
		for m in army: m.hp = 0.0
		T.act_round("strike")
		same.call([T.field().size(), T.behind().size(), army.size()], [4, 0, 6])
		eq.call(L_GameData.S.mode, "battle", "you fight on alone, as always"))
	test.call("nobody who waits is lost: flight, defeat, retry, a fight won, the game closed in the middle", func():
		var ids := []
		for how in ["flee", "fall", "won", "closed"]:
			six.call([foe.call({"hp": 1.0})] if how == "won" else [foe.call()])
			ids = uids.call(L_GameData.S.army)
			L_GameData.S.army[5]["st"] = {"hexed": 3.0}
			L_GameData.S.army[5].hp = 7.0
			T.act_round("strike")
			match how:
				"flee": L_GameRuns.flee()
				"fall":
					L_GameData.S.player.hp = 0.0
					L_GameRuns.defeat()
				"closed": J.fcall(L_GamePlayer.applyLoaded, [L_GamePlayer.normalizeSave(J.json_clone(L_GameData.S))])
			ok.call(L_GameData.S.mode != "battle", how)
			same.call(uids.call(L_GameData.S.army), ids, how)
			if how == "flee": same.call([L_GameData.S.army[5].hp, L_GameData.S.army[5].has("st")], [L_GameData.S.army[5].maxHp, false], "well again at home")
			eq.call(T.field().size(), 6, "at home it is the whole army"))
	test.call("a retry sets the same four up again, wounds and all", func():
		J.fcall(J.g(h, "fresh"), [30.0])
		T.want = true
		for x in 6: J.fcall(J.g(h, "mkMinion"), [{"role": "striker", "lvl": 30.0}])
		L_GameData.S.watches = 3.0
		L_GameData.S.army[2].hp = 3.0
		L_GameData.S.army[5].hp = 4.0
		L_GameRuns.startRun(0.0)
		var four: Array = uids.call(T.field())
		var foes: Array = L_GameData.S.run.enemies.map(func(e): return [e.id, e.maxHp])
		L_GameData.S.army[0].hp = 0.0
		T.act_round("strike")
		if L_GameData.S.mode == "battle":
			L_GameData.S.player.hp = 0.0
			L_GameRuns.defeat()
			ok.call(L_GameRuns.retryRoom())
			same.call(uids.call(T.field()), four)
			same.call([L_GameData.S.army[2].hp, L_GameData.S.army[5].hp, T.up()], [3.0, 4.0, "p"])
			same.call(L_GameData.S.run.enemies.map(func(e): return [e.id, e.maxHp]), foes))
	test.call("the switch is heard when a fight begins, in every place", func():
		six.call()
		T.want = false
		ok.call(T.on and T.view() != null, "not in the middle of one")
		T.act_round("strike")
		ok.call(T.on)
		L_GameGateRules.roomStart(L_GameData.S.run.enemies)
		ok.call(not T.on and T.view() == null and T.field().size() == 6)
		T.want = true
		T.begin(null)
		ok.call(not T.on)
		for r in [{"tw": 3.0}, {"rift": 2.0}, {"rift": 2.0, "wk": 1.0}, {"trial": 1.0}, {"siege": 1.0}, {"sv": "raid"}, {}, {"heat": 3.0}, {"rg": 1.0}, {"rk": 1.0}, {"sv": "escort"}, {"sv": "den"}, {"night": true}]:
			T.begin(r)
			ok.call(T.on, str(r)))
	test.call("level 3, three of the dead, the Rat Warren: turns from the first room to the last, and no harder", func():
		var won := {}
		for on in [false, true]:
			J.fcall(J.g(h, "fresh"), [3.0])
			T.want = on
			for x in ["vanguard", "striker", "mender"]: J.fcall(J.g(h, "mkMinion"), [{"role": x, "lvl": 3.0, "rankI": 0.0}])
			L_GameData.S.watches = 3.0
			L_GameRuns.startRun(0.0)
			won[on] = 0
			while L_GameData.S.mode == "battle":
				eq.call(L_Inside.state().turns != null, on)
				ok.call(L_GameData.S.run.enemies.size() <= T.FIELD or not on)
				for i in 60:
					if L_GameData.S.mode == "battle": T.act_round("strike")
				if L_GameData.S.mode == "raise":
					won[on] += 1
					if J.t(L_GameData.S.run.get("cleared")): break
					L_GameRuns.descend()
		ok.call(won[true] >= won[false] and won[true] >= 3, str(won)))
	test.call("a gate you have outgrown: no second rank, but foes that last and lead themselves", func():
		J.fcall(J.g(h, "fresh"), [45.0])
		L_GameWake.ON = true
		T.want = true
		for x in ["vanguard", "striker", "mender", "reaper", "striker"]: J.fcall(J.g(h, "mkMinion"), [{"role": x, "lvl": 45.0}])
		L_GameData.S.watches = 3.0
		L_GameRuns.startRun(1.0)
		var r: Dictionary = L_GameData.S.run
		eq.call(L_GameWake.seen[1], 1)
		ok.call(r.enemies.any(func(e): return J.t(e.get("charging"))), "one gathers from the start")
		var all: float = r.enemies.reduce(func(n, e): return n + e.maxHp, 0.0)
		ok.call(all / L_GameWake.round_of(r.enemies.size()) >= T.ROUNDS.room * 0.9)
		L_GameWake.ON = false)
	var at_home := func(lvl: float) -> void:   # six of yours, every place open
		J.fcall(J.g(h, "fresh"), [lvl])
		T.want = true
		for x in ["vanguard", "striker", "mender", "reaper", "striker", "hexer"]: J.fcall(J.g(h, "mkMinion"), [{"role": x, "lvl": lvl}])
		L_GameData.S.watches = 3.0
		L_GameData.S["tower"] = {"best": 40.0, "got": {}}
		L_GameData.S["rift"] = {"best": 5.0}
		L_GameData.S["ti"] = {"clr": {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0}}
	test.call("the Tower and the Rift: turns, four foes at most, and a wall that still stands", func():
		at_home.call(40.0)
		L_GameRuns.startTower(41.0)
		ok.call(T.on and T.up() == "p" and T.field().size() == 4 and L_GameData.S.run.enemies.size() <= 4)
		L_GameData.S.mode = "town"
		at_home.call(40.0)
		L_GameSkillsMarket.startRift(3.0)
		ok.call(T.on and T.up() == "p" and L_GameData.S.run.enemies.size() <= 4)
		for tw in [1.0, null]:   # far too strong for you: it bites harder there than a gate's would, as it lasts shorter
			var f: Dictionary = foe.call({"hp": 1e9, "maxHp": 1e9, "atk": 100.0})
			var r: Dictionary = L_GameData.S.run
			r.erase("rift")
			r["tw"] = tw
			T.weigh(r, [f])
			ok.call(f.atk > 150.0 if tw else f.atk <= 110.0, str(f.atk)))
	test.call("a siege: the wall steps up first, a wave past four comes in ranks, and each wave is yours to open", func():
		at_home.call(40.0)
		L_GameData.S["reserve"] = []
		J.fcall(J.g(h, "mkMinion"), [{"role": "striker", "lvl": 40.0}])
		L_GameData.S.reserve.append(L_GameData.S.army.pop_back())
		var men: Array = L_GameData.S.army.duplicate()
		L_GamePhasesTown.startSiege()
		L_GamePhasesTown.sg()["wall"] = [L_GameData.S.reserve[0].uid]
		ok.call(L_GamePhasesTown.beginSiege())
		var r: Dictionary = L_GameData.S.run
		ok.call(T.on and T.up() == "p" and r.enemies.size() <= 4)
		same.call(T.behind().map(func(m): return J.t(m.get("wall"))), [true, false, false])
		r.erase("rank2")
		for e in r.enemies:
			e.hp = 1.0
			e.erase("st")
		var wave = r.room
		var guard := 0
		while L_GameData.S.mode == "battle" and r.room == wave and guard < 80:
			guard += 1
			for e in r.enemies: if e.hp > 1.0: e.hp = 1.0
			L_GameData.S.player.hp = L_GamePlayer.pMax()
			if T.up() == "p": T.act("strike")
			else: T.press(T.up(), "strike")
		same.call([L_GameData.S.mode, r.room, r.turn, T.up()], ["battle", wave + 1.0, 1.0, "p"], "the next wave stands before you, and has not moved")
		ok.call(not T.view().beats.is_empty(), "the last blow is still shown")
		ok.call(men.all(func(m): return L_GameData.S.army.has(m))))
	test.call("a weekly Trial and a raid on a village have turns, and the Trial a par of its own", func():
		at_home.call(48.0)
		eq.call(L_GameRivalTrials.par(), T.PAR)
		T.want = false
		eq.call(L_GameRivalTrials.par(), L_GameRivalTrials.TRIAL_PAR)
		T.want = true
		for r in [{"trial": 1.0}, {"sv": "raid"}]:
			var f := [foe.call(), foe.call()]
			T.begin(r)
			T.weigh(r, f)
			ok.call(f[0].maxHp < 100000.0, str(r)))
	test.call("records in turns are measured anew: the old one stays, marked, and neither beats the other", func():
		at_home.call(30.0)
		T.on = false
		L_GameData.S["rec"] = {}
		L_GameGateRules.recLow("tw10", 20.0)
		eq.call(T.rec_note(L_GameData.S.rec.tw10, "v"), " &middot; old rules")
		T.on = true
		L_GameGateRules.recLow("tw10", 31.0)
		same.call([L_GameData.S.rec.tw10.v, L_GameData.S.rec.tw10.was.v], [31.0, 20.0])
		L_GameGateRules.recLow("tw10", 33.0)
		eq.call(L_GameData.S.rec.tw10.v, 31.0)
		L_GameGateRules.recLow("tw10", 28.0)
		same.call([L_GameData.S.rec.tw10.v, L_GameData.S.rec.tw10.was.v], [28.0, 20.0])
		T.on = false
		L_GameGateRules.recLow("tw10", 25.0)
		eq.call(L_GameData.S.rec.tw10.was.v, 20.0)
		L_GameGateRules.recLow("tw10", 18.0)
		same.call([L_GameData.S.rec.tw10.v, L_GameData.S.rec.tw10.was.v], [28.0, 18.0])
		eq.call(T.rec_note(L_GameData.S.rec.tw10, "v"), " &middot; old rules: 18")
		L_GameData.S["trials"] = {"cur": null, "day": 1.0, "best": {"s": 9.0, "day": 1.0, "w": 1.0, "di": 5.0, "t": 0.0}, "log": [{"w": 1.0, "di": 5.0, "t": 0.0, "s": 9.0, "day": 1.0, "paid": 1.0, "hp": 0.0}]}
		T.on = true
		var gold: float = L_GameData.S.gold
		L_GameRivalTrials.trialCleared({"trial": 1.0, "di": 5.0, "tt": 12.0, "events": []})
		var back: Dictionary = L_GamePlayer.normalizeSave(J.json_clone(L_GameData.S)).trials
		for x in [back.best, back.log[0]]: same.call([x.s, x.n, x.was.s], [12.0, 1.0, 9.0])
		same.call([back.log.size(), L_GameData.S.gold], [1, gold], "the week is paid once"))
	test.call("the cards in a fight speak of the fight they are in, and in Turkish", func():
		field.call(["striker"], [foe.call()])
		L_GameData.S["tips"] = {"nv": 1.0}
		var c: Dictionary = L_GameGuide.card()
		eq.call(c.id, "g_turns")
		L_GameGuide.pressed("act", "strike")
		L_GameRuns.act("strike")
		eq.call(L_GameGuide.card().id, "g_yours")
		var k := T.up()
		L_GameGuide.pressed("turn", k + "|strike||")
		var own: Dictionary = L_GameGuide.card()
		same.call([own.id, own.point], ["g_move", ["tmove:role"]], "a blow learned: now its own move")
		L_GameGuide.pressed("turn", k + "|strike||")
		eq.call(L_GameGuide.card().id, "g_move", "only the move itself teaches it")
		L_GameGuide.pressed("turn", k + "|role||")
		eq.call(L_GameGuide.card().id, "g_next")
		for w in L_GameGuide.ROLE_WORDS.values():   # as the card says it
			w += " The move then rests a turn."
			ok.call(L_UiView.trText(w) != w, w)
		for g in L_GameGuide.GTIPS: if g.id in ["g_turns", "g_move", "g_next"]: ok.call(L_UiView.trText(g.t) != g.t, g.t)
		var said := [c.m, L_GameGuide.card().m]
		L_GameData.S.tips["g_signs"] = 1.0
		for g in L_GameGuide.GTIPS: if g.id == "g_power": said.append(g.m.call())
		for w in said: ok.call(L_UiView.trText(w) != w, w)
		T.on = false
		L_GameData.S["tips"] = {"nv": 1.0}
		eq.call(L_GameGuide.card().id, "battle"))
	test.call("the switch is on for everybody but who turned it off by hand", func():
		var M = load("res://scripts/hud.gd")
		same.call([M.turns_wanted({}), M.turns_wanted({"lang": "tr"}), M.turns_wanted({"turns": true}), M.turns_wanted({"turns": false})], [true, true, true, false]))
	test.call("the texts tell of the fight the player is in, and in Turkish", func():
		J.fcall(J.g(h, "fresh"), [30.0])
		var P = load("res://game/page_reader.gd")
		var old := "Hasted for the first 2 turns of every fight: strikes again for 50% at the end of each turn."
		eq.call(P.tx(old), old)
		T.want = true
		eq.call(P.tx(old), "Hasted for the first 2 turns of every fight: strikes again for 50% right after its own turn.")
		var n := 0
		for w in JSON.parse_string(FileAccess.get_file_as_string("res://data/turn_words.json")).WORDS:
			var one: String = P.of_turns(str(w[0]).replace("#", "7"))
			eq.call(one, str(w[1]).replace("#", "7"))
			n += 1
		ok.call(n > 25)
		for s in L_GameFaithStory.CMDS.values() + L_GameArmy.ACTIVES.values() + L_GameSkillsMarket.TRAITS.values():
			var said: String = P.of_turns(str(s.desc))
			ok.call(said == str(s.desc) or L_UiView.trText(said) != said, said))
	test.call("a night at every gate: turns, four at a time, two of light a round, and home with everyone", func():
		for g in 7:
			J.fcall(J.g(h, "fresh"), [5.0])
			T.want = true
			var R = load("res://dev/night_bot.gd").GATES[g].new()
			L_GameNight.begin(R.first, float(g))
			var ids: Array = R.first.map(func(m): return m.id)
			L_GameNight.fight([{"k": L_GameNight.KINDS.keys()[0]}], ids, R.hunter.weak)
			ok.call(T.on and T.up() == "p" and T.field().size() == mini(4, ids.size()), "gate %d" % g)
			T.act_round("strike")
			var turns: float = L_GameData.S.run.turn
			if L_GameData.S.mode == "battle": L_GameRuns.flee()
			if L_GameNight.out.how == "fled": eq.call(L_GameNight.out.turns, turns * 2.0)
			eq.call(L_GameData.S.army.size(), ids.size())
			L_GameNight.end()
		six.call()
		eq.call(L_GameNights.rage_at(), 5.0)
		T.on = false
		eq.call(L_GameNights.rage_at(), 8.0))
	test.call("the hunter who has never lost: past NEVER_ROUNDS his health shrinks, and for it he strikes more often and his rage comes sooner", func():
		field.call(["vanguard", "striker", "mender"], [foe.call()])
		T.on = true
		var hunter := func(rounds: float) -> Dictionary:
			var hp: float = rounds * L_GameWake.round_of(1)
			var e: Dictionary = foe.call({"boss": true, "never": 1.0, "hp": hp, "maxHp": hp, "atk": 100.0})
			T.weigh({"di": 1.0, "weigh": ["boss"]}, [e])
			return e
		var short: Dictionary = hunter.call(T.NEVER_ROUNDS - 1.0)
		same_.call(short.never, 1.0, "a short fight is as it was")
		eq.call(L_GameNights.rage_from(1.0), T.RAGE_AT + 1.0)
		var long: Dictionary = hunter.call(T.NEVER_ROUNDS * 2.4)
		ok.call(absf(long.never - pow(2.4, 1.0 - T.NEVER_LONG)) < 0.01, str(long.never))
		ok.call(absf(long.maxHp / L_GameWake.round_of(1) - T.NEVER_ROUNDS * pow(2.4, T.NEVER_LONG)) < 0.1)
		eq.call(long.atk, short.atk, "his blows start no heavier")
		var r: Dictionary = L_GameData.S.run
		r.turn = L_GameNights.rage_from(long.never) - 1.0
		eq.call(L_GameData.enrage(long), 1.0)
		r.turn += 1.0
		ok.call(L_GameData.enrage(long) > 1.0, "the round the log warns of")
		ok.call(is_equal_approx(L_GameData.enrage(long), pow(L_GameNights.RAGE, r.turn * pow(long.never, T.NEVER_RAGE) - T.RAGE_AT)), "his rounds count for more")
		r.di = 1.0
		r.enemies = [long]
		var strikes := 0
		for t in range(1, 21):
			r.turn = float(t)
			strikes += 1 + T._again(long)
			eq.call(T._again(short) + T._again(foe.call({"boss": true})), 0, "nobody else")
			eq.call(T.line_up().filter(func(x): return x.side == "foe").size(), 1 + T._again(long), "each a turn of its own")
		eq.call(strikes, maxi(20, int(20.0 * pow(long.never, T.NEVER_HAND) * T.NEVER_GATE.get(1, 1.0))), "they add up over the rounds, one a round at least")
		eq.call(",".join(load("res://scripts/turns_hud.gd").ids([{"k": "e1"}, {"k": "m1"}, {"k": "e1"}])), "e1/1,m1/0,e1/0", "and a face of its own"))
	test.call("the old orders are off the bar and refused; Guard stays", func():
		field.call(["vanguard", "striker", "mender"], [foe.call()])
		var html: String = L_UiScreens.cmdHTML()
		ok.call(not html.contains("data-a=\"cmd\"") and html.contains("data-k=\"guard\""))
		for x in ["vanguard", "striker", "mender"]:
			L_Inside.press("cmd", x)
			eq.call(L_GameFaithStory.command(x), false)
		ok.call(not J.t(J.gi(J.bor(L_GameData.S.run.get("cmd"), {}), "vanguard")) and T.up() == "p")
		T.on = false
		ok.call(L_UiScreens.cmdHTML().contains("data-a=\"cmd\"")))
	test.call("a fight in which role moves were made can be written down", func():
		var k: Array = field.call(["vanguard", "striker"], [foe.call(), foe.call()])
		L_GameRuns.act("strike")
		ok.call(T.press(k[0], "role"))
		ok.call(T.press(k[1], "role", L_GameData.S.run.enemies[0].id))
		var rnd: Dictionary = J.json_clone(L_GameData.S).run.rnd
		ok.call(rnd.rest.size() == 2 and rnd.rest.keys().all(func(x): return x is String), "who rests is kept"))
	test.call("the field knows a role move from a strike, and gives each its own motion", func():
		var A: Script = load("res://scripts/arena.gd")
		var f = A.Figure.new()
		var ev := []   # what the rules tell the screen, as inside.gd passes it on
		var was := [L_Fx.spy, L_Scenes.sfx]
		L_Fx.spy = func(kind = null, k = null, o = null): ev.append({"t": "fx", "kind": kind, "k": k, "o": o})
		L_Scenes.sfx = func(k = null): ev.append({"t": "sfx", "k": k})
		for role in T.ROLE:
			for mv in ["role", "strike"]:
				var k: Array = field.call([role], [foe.call(), foe.call()])
				L_GameRuns.act("strike")
				while T.up() == "p": L_GameRuns.act("strike")
				var to: Array = T.reach(L_GameData.S.army[0], mv)
				ev.clear()
				ok.call(T.press(k[0], mv, to[0] if not to.is_empty() else null))
				f.data = {"role": role}
				f.key = k[0]
				var at: int = ev.find_custom(func(e): return str(e.get("kind", "")) == "turn" and str(e.k) == k[0])
				ok.call(at >= 0, role + " has its turn")
				eq.call(A._move_in(ev, at, f), A.ROLE_MOVE[role] if mv == "role" else "", role + " " + mv)
		L_Fx.spy = was[0]
		L_Scenes.sfx = was[1]
		f.free())
	test.call("every move and every blow of your dead has a recorded sound", func():
		var A: Script = load("res://scripts/arena.gd")
		var kinds: Array = ["turn", "wait", "elder"] + A.ROLE_MOVE.values()
		for role in A.ROLE_MOVE:
			kinds += [A.blow_sound(role, false, ""), A.blow_sound(role, true, "")]
			eq.call(A.blow_sound(role, false, "focus"), "focus", "a role move sounds like itself")
		for k in kinds: ok.call(ResourceLoader.exists("res://audio/sfx/%s_1.ogg" % k), "no sound for " + k))
	test.call("a boss's move has one Turkish name, in the warning and when it lands", func():
		field.call(["striker"], [foe.call(boss)])
		var e: Dictionary = L_GameData.S.run.enemies[0]
		e.charging = true
		var moves: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/game_gate_rules.json")).BOSS_ABIL
		for k in moves:
			e.move = k
			var c: Dictionary = L_GameGateRules.chargeInfo(e)
			eq.call(c.name, moves[k].name)
			for w in [c.name, c.hint]: ok.call(L_UiView.trText(w) != w, w)
		for x in [["Vol raises a Bone Wall", "bonewall"], ["Vol unleashes a Cinder Wave for 9 damage across your side", "cinder"], ["Vol sings the Hymn of Silence", "hymn"], ["Vol scatters Seedfall. Every foe mends", "seedfall"],
				["Vol speaks a Royal Decree", "decree"], ["Vol's Grave Wail strikes you for 9", "wail"], ["Vol brings down a Sundering Blow on you for 9", "sunder"]]:
			ok.call(L_UiView.trText(x[0]).contains(L_UiView.trText(moves[x[1]].name)), L_UiView.trText(x[0]))
		ok.call(L_UiView.trText("weak") != "weak", "the word on a damage number"))
	test.call("with every voice taken, what matters is heard and the small sounds give way", func():
		var V: Script = load("res://scripts/sound.gd")
		var full := [[2, "curse", 1], [1, "strike", 2], [1, "blade", 3], [0, "click", 4]]
		ok.call([V.rank("execute"), V.rank("blade", 1.0), V.rank("blade"), V.rank("turn")] == [2, 2, 1, 0], "what ranks above what")
		eq.call(V.voice_for([[2, "curse", 1], []], "turn", 0), 1, "a free voice")
		eq.call(V.voice_for(full, "turn", 0), -1, "a small one takes nobody's")
		eq.call(V.voice_for(full, "death", 2), 3, "the small one first")
		eq.call(V.voice_for(full.slice(0, 3), "blade", 1), 2, "then a repeat of the same blow")
		eq.call(V.voice_for(full.slice(0, 3), "death", 2), 1, "then the oldest")
		eq.call(V.voice_for([[2, "curse", 5], [2, "kill", 2]], "blade", 1), -1)
		eq.call(V.voice_for([[2, "curse", 5], [2, "kill", 2]], "death", 2), 1, "one that matters is always heard"))
	test.call("no sound fades past the audio lock: a rare crash in the engine (Sound.loud)", func():
		var s: Node = load("res://scripts/sound.gd").new()
		var p := AudioStreamPlayer.new()
		s.loud(-12.0, p)
		eq.call(p.volume_db, -12.0)
		p.free()
		s.free()
		var given := RegEx.create_from_string("(\\S+)\\.volume_(db|linear) = ")
		for f in DirAccess.get_files_at("res://scripts"):
			if not f.ends_with(".gd"): continue
			var lines := FileAccess.get_file_as_string("res://scripts/" + f).split("\n")
			for i in lines.size():
				ok.call(not lines[i].contains(', "volume_'), "%s:%d fades a voice itself" % [f, i + 1])
				var m := given.search(lines[i])
				if m == null or m.get_string(1) in ["_keys", "_noise"]: continue   # the two 3D voices: the engine gives theirs itself
				var before := "\n".join(lines.slice(maxi(0, i - 2), i))   # its stream just given (that stops it), or the lock
				ok.call(before.contains(m.get_string(1) + ".stream = ") or before.contains("AudioServer.lock()"), "%s:%d gives a voice its loudness without Sound.loud" % [f, i + 1]))
	test.call("the hunter who has never lost gets back no more of his blow than a share of the health it found, and only in his shortened fight", func():
		var back := func(never) -> Array:   # what an avenger with 10 HP left returns (30%), and what that share of 10 does to him
			var k: String = field.call(["striker"], [foe.call({"boss": true, "role": "reaper", "atk": 50000.0})])[0]
			var m: Dictionary = L_GameData.S.army[0]
			var e: Dictionary = L_GameData.S.run.enemies[0]
			m.merge({"spec": "avenger", "hp": 10.0}, true)
			if never != null: e["never"] = never
			e["it"] = {"k": "atk", "t": k}
			L_GameRuns.foe_turn(e)
			var lost: float = e.maxHp - e.hp
			L_GameRuns.hurtFoe(e, 3.0, "phys")
			return [lost, e.maxHp - e.hp - lost]
		var his: Array = back.call(3.0)
		ok.call(his[0] > 0.0, "something returns")
		eq.call(his[0], his[1])
		ok.call(back.call(null)[0] > 1000.0, "any other fight: of the whole blow")
		eq.call(back.call(1.0)[0], back.call(null)[0], "and his own when it was not shortened"))
	test.call("every word of it is in Turkish too", func():
		var words: Array = T.STRIKE.values() + T.ROLE.values().map(func(x): return x[0]) + T.ROLE.values().map(func(x): return x[1])
		for w in RegEx.create_from_string("return \"([A-Z][^\"]+)\"|\"([A-Z][^\"]+\\.)\"").search_all(FileAccess.get_file_as_string("res://game/game_turns.gd")):
			words.append(w.get_string(1) + w.get_string(2))
		words += ["Wait", "Every fighter has its turn", "From the next fight on, everywhere but in the Bone Pit.", "Bram steps up.", "Taunt: Bram bellows, and every foe turns on it.", "Bone Shield: Wick wards you.", "Bone Shield: Wick wards itself.",
			"Bone Shield: Wick wards Bram.", "Curse: Lull speaks, and the whole row hears it."]
		for w in words: ok.call(L_UiView.trText(w) != w, w)
		for w in ["day 12 · old rules", "day 12 · old rules: 20", "depth 12 · day 30 · old rules: 44", "day 9 · Hard · old rules: 8"]:
			ok.call(L_UiView.trText(w).contains("gün") and L_UiView.trText(w).contains("eski kurallar"), w + " => " + L_UiView.trText(w)))
