extends SceneTree
# What each skill, upgrade, rune, item, flag and set is worth: the same hero fights the same rooms with one thing
# changed. Foes are first scaled until the plain hero gets through half of the gauntlet, so every change shows.
#   godot --headless --path godot -s res://dev/worth.gd -- '{"save":"bot.json","gate":3,"trials":40,"variants":{...}}'
# A save is what bots.gd prints under SAVES. A variant is any of: "skills" {id: rank} (over the hero's own), "only"
# {id: rank} (all other skills at 0), "mods" {id: "a"|"b"}, "runes" {skill: rune}, "equip" {slot: item id or null},
# "hand" "strike" (Strike instead of Siphon), "stats" {stat: points moved there from the others, evenly}, "ult", "path",
# "keep" [keepsake, strength].
# "reach": 1 searches each variant's own foe strength instead (steadier: it does not flatten far from half way).
# Prints one line per variant: progress through the gauntlet (0-100), clears, turns a room and the change on "base".
var B := {"skills": true, "market": false, "full": true, "off": {"brew": 1.0, "purse": 1.0, "rally": 1.0}, "stats": null}
var K := 1.0

func rng(s: int) -> void: J.sk(J.builtin("Math"), "random", LT_BalanceTest.mulberry32(float(s)))

func apply(v: Dictionary) -> void:
	var P = L_GameData.S.player
	if v.has("only"):
		P.skills = {}
		for k in v.only: P.skills[k] = float(v.only[k])
	for k in v.get("skills", {}): P.skills[k] = float(v.skills[k])
	if v.has("clearmods"): P["skMod"] = {}
	for k in v.get("mods", {}):
		if not P.get("skMod") is Dictionary: P["skMod"] = {}
		P.skMod[k] = v.mods[k]
	if v.has("runes"): P["runes"] = v.runes.duplicate()
	if v.has("ult"): P["ult"] = v.ult
	if v.has("path"): P["capPath"] = v.path
	if v.has("stats"):
		var tot := 0.0
		for k in P.stats: tot += float(P.stats[k])
		for k in P.stats: P.stats[k] = floorf(tot * float(v.stats.get(k, 0.0)))
	if v.has("keep"):   # one keepsake at a strength, worn by the one the bot gives it to; every other charm stays
		L_GameData.S.mode = "town"
		L_GameKeep.give(v.keep[0], int(v.keep[1]))
		LT_BalanceTest.wearKeeps()
	for sl in v.get("equip", {}):
		L_GameData.S.equip[sl] = null if v.equip[sl] == null else {"id": v.equip[sl], "u": 900000.0 + sl.length()}

func pick(v: Dictionary):   # the bot's next move; "hand":"strike" makes a hero who Strikes where the bot would Siphon at good health
	var a = LT_BalanceTest.decide(B)
	var P = L_GameData.S.player
	return "strike" if v.get("hand") == "strike" and a == "siphon" and P.hp >= L_GamePlayer.pMax() * 0.35 else a

func fight(snap: String, gate: int, v: Dictionary, s: int) -> Array:
	L_GameData.S = J.json_parse(snap)
	rng(s)
	apply(v)
	var S = L_GameData.S
	S.mode = "town"
	S.run = null
	S.watches = 3.0
	L_GamePlayer.syncArmy()
	L_GamePlayer.cmdSync()
	for m in S.army: m.hp = m.maxHp
	S.player.hp = L_GamePlayer.pMax()
	S.player.mana = L_GamePlayer.pMana()
	L_GameRuns.startRun(float(gate))
	var turns := 0
	var prog := 0.0
	var rooms := 3
	for i in rooms:
		S = L_GameData.S
		var r = S.run
		r.room = r.rooms - float(rooms - i)
		if i > 0:
			L_GameData.S.mode = "battle"
		L_GameRuns.spawnRoom()
		var tot := 0.0
		for e in r.enemies:
			e.hp = J.m_round(float(e.hp) * K); e.maxHp = J.m_round(float(e.maxHp) * K); e.atk = J.m_round(float(e.atk) * K)
			tot += float(e.maxHp)
		var g := 0
		while L_GameData.S.mode == "battle" and g < 120:
			L_GameRuns.act(pick(v))
			g += 1
		turns += g
		if L_GameData.S.mode != "raise":
			var left := 0.0
			if L_GameData.S.run is Dictionary:
				for e in L_GameData.S.run.enemies: left += maxf(0.0, float(e.hp))
			else:
				for e in r.enemies: left += maxf(0.0, float(e.hp))
			return [(prog + 1.0 - minf(1.0, left / maxf(1.0, tot))) / rooms, 0.0, turns / float(i + 1)]
		prog += 1.0
	return [1.0, 1.0, turns / float(rooms)]

func score(snap: String, gate: int, v: Dictionary, n: int) -> Array:
	var a := [0.0, 0.0, 0.0]
	for i in n:
		var r := fight(snap, gate, v, 5000 + i * 17)
		for j in 3: a[j] += r[j] / n
	return a

func reach(snap: String, gate: int, v: Dictionary, n: int, k0: float) -> float:   # how strong foes can be before v gets only half way
	var x := log(k0)
	var sum := 0.0
	var half := n / 3   # the first third only finds the spot
	for i in n:
		K = exp(x)
		if i >= half: sum += x
		x += (1.2 if i < half else 0.5) * (fight(snap, gate, v, 5000 + i * 17)[0] - 0.5)
	return exp(sum / (n - half))

func _init() -> void:
	var o: Dictionary = J.json_parse(OS.get_cmdline_user_args()[0])
	LT_BotOrder.run_all()
	L_GamePlayer.save = func(): pass
	L_Scenes.SFX["on"] = false
	L_GameData.secretRoll = func(): return false
	var snap := FileAccess.get_file_as_string(o.save)
	var gate := int(o.gate)
	var n := int(o.get("trials", 40))
	if o.has("k"): K = float(o.k)
	else:
		var lo := 0.1; var hi := 12.0
		for i in 9:
			K = sqrt(lo * hi)
			if score(snap, gate, o.get("base", {}), 12)[0] > 0.55: lo = K
			else: hi = K
	if o.has("reach"):   # each variant by the foes it can take on: d is % tougher than "k" (worth_par.py passes the base's)
		for name in o.variants:
			var v: Dictionary = o.get("base", {}).duplicate(true)
			v.merge(o.variants[name], true)
			var k := reach(snap, gate, v, n, float(o.k))
			print("WORTH %s k=%.2f d=%+.1f" % [name, k, (k / float(o.k) - 1.0) * 100])
		J.release()
		quit(0)
		return
	var base := score(snap, gate, o.get("base", {}), n)
	print("WORTH base k=%.2f prog=%.1f clear=%.0f turns=%.1f" % [K, base[0] * 100, base[1] * 100, base[2]])
	for name in o.get("variants", {}):
		var v: Dictionary = o.get("base", {}).duplicate(true)
		v.merge(o.variants[name], true)
		var s := score(snap, gate, v, n)
		print("WORTH %s prog=%.1f clear=%.0f turns=%.1f d=%+.1f" % [name, s[0] * 100, s[1] * 100, s[2], (s[0] - base[0]) * 100])
	J.release()
	quit(0)
