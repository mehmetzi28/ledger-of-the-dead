extends RefCounted
## How a bot plays one of your dead when every fighter has its turn (game/game_turns.gd), for dev/turns_bot.gd,
## dev/night_bot.gd and the balance bot ("turns" in dev/bots.gd).
##   plain  strikes the weakest foe in reach, every time
##   fair   answers a great blow (Taunt, Focus, a shield on you if it can be warded), mends who is under 60%, shields whom the foes aim at,
##          executes the sundered and those under 40%, uses Focus only for a crit and saves it for a boss's great blow, curses a row, and spends an Elder's power when it is worth a turn

const T := preload("res://game/game_turns.gd")
const R := preload("res://game/game_runs.gd")
const A := preload("res://game/game_army.gd")
const G := preload("res://game/game_gate_rules.gd")
const L := preload("res://game/game_data.gd")


## Great blows (T.BLOWS) that came and cost your side something, and those that were stopped: gathering() before a press, came() after it.
static var landed := 0
static var stopped := 0


static func gathering() -> Array:
	return R.liveFoes().filter(func(e): return T._gathers(e) != "").map(func(e): return [e, e.get("opened")])


static func came(was: Array) -> void:
	for x in was:
		if x[0].get("opened") != x[1]: stopped += 1
		elif not x[0].get("charging") and x[0].hp > 0.0: landed += 1


static func minion(style: String) -> void:
	var k := T.up()
	if style == "fair" and _fair(k, T.fighter(k)): return
	T.press(k, "strike", _weakest(T.reach(T.fighter(k), "strike"), 9.0))


static func _fair(k: String, m: Dictionary) -> bool:
	var foes := R.liveFoes()
	var role: Dictionary = T.view().moves[1]
	var gathers := foes.filter(func(e): return e.get("charging"))
	if role.answers and m.role == "mender":
		var P: Dictionary = L.S.player
		if P.shield < T._full(P) * 0.5: return T.press(k, "role", "p")
	elif role.answers:
		return T.press(k, "role", null if m.role == "vanguard" else _first(role.reach, func(e): return e.get("charging")))
	if T.why(m, "elder") == "" and _elder(m, foes, gathers):
		var c := T.reach(m, "elder")
		if T.press(k, "elder", null if c.is_empty() else (_weakest(c, 9.0) if m.role != "hexer" else _first(c, func(e): return e.get("boss")))): return true
	match m.role:
		"mender":
			var hurt = _hurt(0.6)
			if hurt != null and T.reach(m, "strike").has(hurt): return T.press(k, "strike", hurt)
			if role.can:
				var aim = _aimed(foes)
				if aim != null and role.reach.has(aim): return T.press(k, "role", aim)
		"reaper":
			var low = null
			if role.can:
				low = _weakest(role.reach.filter(func(x): return G.hasSt(T.fighter(x), "sundered")), 9.0)
				if low == null: low = _weakest(role.reach, 0.4)
			if low != null: return T.press(k, "role", low)
		"striker":
			var keep: bool = foes.any(func(e): return e.get("boss")) and not T._rnd(L.S.run).broke.has(T.J.key(m.uid))
			var crit = _weakest(role.reach.filter(func(x): return T.sure(T.fighter(x))), 9.0) if role.can and not keep else null
			if crit != null: return T.press(k, "role", crit)
		"hexer":
			if role.can and foes.size() > 1: return T.press(k, "role", role.reach[0])
		"vanguard":
			if role.can and _hurt(0.5) != null and m.hp > m.maxHp * 0.6: return T.press(k, "role")
	return false


static func _elder(m: Dictionary, foes: Array, gathers: Array) -> bool:
	match m.role:
		"vanguard": return not gathers.is_empty()
		"mender": return T.field().filter(func(a): return a.hp > 0.0 and a.hp < a.maxHp * 0.5).size() >= 2
		"hexer": return foes.any(func(e): return e.get("boss"))
	return true


## Whom most of the foes mean to strike, you among them.
static func _aimed(foes: Array):
	var n := {}
	for e in foes:
		var t = e.it.get("t") if e.get("it") is Dictionary else null
		if e.get("it") is Dictionary and e.it.get("k") == "atk" and t != null: n[t] = n.get(t, 0) + 1
	var best = null
	for a in n:
		if best == null or n[a] > n[best]: best = a
	return best


static func _hurt(under: float):
	var best = null
	var low := under
	for a in R.allies():
		var h: float = a.hp / T._full(a)
		if a.hp > 0.0 and h < low:
			low = h
			best = R.fxKey(a)
	return best


## The foe with the least health among these, if it has less than that share of it.
static func _weakest(keys: Array, under: float):
	var w = null
	for k in keys:
		var e: Dictionary = T.fighter(k)
		if R.liveFoes().has(e) and e.hp < e.maxHp * under and (w == null or e.hp < w.hp): w = e
	return null if w == null else R.fxKey(w)


static func _first(keys: Array, f: Callable):
	for k in keys:
		if f.call(T.fighter(k)): return k
	return null if keys.is_empty() else keys[0]
