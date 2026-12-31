extends RefCounted
## How a bot plays one of your dead when every fighter has its turn (game/game_turns.gd), for dev/turns_bot.gd,
## dev/night_bot.gd and the balance bot ("turns" in dev/bots.gd).
##   plain  strikes the weakest foe in reach, every time
##   fair   answers a great blow (Taunt, Focus), mends who is under 60%, shields whom the foes aim at, executes under 40%,
##          curses a row, and spends an Elder's power when it is worth a turn

const T := preload("res://game/game_turns.gd")
const R := preload("res://game/game_runs.gd")
const A := preload("res://game/game_army.gd")


static func minion(style: String) -> void:
	var k := T.up()
	if style == "fair" and _fair(k, T.fighter(k)): return
	T.press(k, "strike", _weakest(T.reach(T.fighter(k), "strike"), 9.0))


static func _fair(k: String, m: Dictionary) -> bool:
	var foes := R.liveFoes()
	var role: Dictionary = T.view().moves[1]
	var gathers := foes.filter(func(e): return e.get("charging"))
	if role.answers:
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
			var low = _weakest(role.reach, 0.4) if role.can else null
			if low != null: return T.press(k, "role", low)
		"striker":
			if role.can and gathers.is_empty(): return T.press(k, "role", _weakest(role.reach, 9.0))   # a sure crit, when no great blow is coming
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
