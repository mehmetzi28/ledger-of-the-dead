# Every fighter has its turn (L_GameTurns): the round behind the switch.
class_name LT_Turns
extends RefCounted

const T := preload("res://game/game_turns.gd")


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test := func(n: String, f: Callable): J.fcall(J.g(h, "test"), ["Turns: " + n, func():
		f.call()
		T.on = false])
	var ok := func(c, m := ""): J.fcall(J.g(h, "ok"), [c, m])
	var eq := func(a, b, m := ""): J.fcall(J.g(h, "eq"), [a, b, m])
	var foe := func(o := {}): return J.fcall(J.g(h, "foe"), [{"hp": 100000.0, "atk": 1.0}.merged(o, true)])
	## Your dead by role, against these foes; every roll is a half.
	var field := func(roles: Array, foes: Array) -> Array:
		J.fcall(J.g(h, "fresh"), [30.0])
		for x in roles: J.fcall(J.g(h, "mkMinion"), [{"role": x, "lvl": 30.0}])
		J.fcall(J.g(h, "arena"), [foes])
		J.fcall(J.g(h, "fix"), [0.5])
		T.on = true
		L_GameData.S.player.hp = L_GamePlayer.pMax()
		for m in L_GameData.S.army: m.hp = m.maxHp
		L_GameGateRules.planFoes()
		return L_GameData.S.army.map(func(m): return L_GameRuns.fxKey(m))
	var order := func() -> String: return "".join(T.view().order.map(func(x): return ("p" if x.k == "p" else "y") if x.side == "you" else "f"))
	var boss := {"boss": true, "abil": "sunder", "abilT": 9.0, "role": "reaper"}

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
		ok.call(absf(L_GameRuns.blowOn(a[0], 1000.0) - free * 0.7) <= 2.0, "30% less")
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
		ok.call(T.press(k[1], "elder", f[0].id))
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
		T.on = true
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
		var kinds: Array = ["turn", "wait"] + A.ROLE_MOVE.values()
		for role in A.ROLE_MOVE:
			kinds += [A.blow_sound(role, false, ""), A.blow_sound(role, true, "")]
			eq.call(A.blow_sound(role, false, "focus"), "focus", "a role move sounds like itself")
		for k in kinds: ok.call(ResourceLoader.exists("res://audio/sfx/%s_1.ogg" % k), "no sound for " + k))
	test.call("every word of it is in Turkish too", func():
		var words: Array = T.STRIKE.values() + T.ROLE.values().map(func(x): return x[0]) + T.ROLE.values().map(func(x): return x[1])
		for w in RegEx.create_from_string("return \"([A-Z][^\"]+)\"|\"([A-Z][^\"]+\\.)\"").search_all(FileAccess.get_file_as_string("res://game/game_turns.gd")):
			words.append(w.get_string(1) + w.get_string(2))
		words += ["Wait", "Every fighter has its turn (trial)", "Taunt: Bram bellows, and every foe turns on it.", "Bone Shield: Wick wards you.", "Bone Shield: Wick wards itself.",
			"Bone Shield: Wick wards Bram.", "Curse: Lull speaks, and the whole row hears it."]
		for w in words: ok.call(L_UiView.trText(w) != w, w))
