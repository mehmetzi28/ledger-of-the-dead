extends Node
## The trial night on screen (docs/design/systems/18-one-night.md): leads the walk through the Sunken Crypt. The walk's
## rules are scripts/night_rules.gd, the place is scripts/night_crypt.gd, the fights are the game's own, on its own
## field: main.gd shows them and calls fought() when one is over. Nothing of a night is ever saved but how many there were.

const Rules = preload("res://scripts/night_rules.gd")
const Crypt = preload("res://scripts/night_crypt.gd")
const Hud = preload("res://scripts/night_hud.gd")

const REST := {"hero": 0.4, "others": 0.4, "mana": 0.6}   # what a bolted door gives back
const JOIN_HP := 0.6
## What is seen in a room once a choice was made there.
const SEEN := {"supper2": "fallen", "flood0": "crown", "flood1": "crown", "chapel0": "candles"}

var main: Node            # main.gd: the fights, the words, the veil
var rules: Rules
var crypt: Crypt
var hud: Hud
var look := {}            # how everyone is, as the game's rules say (L_GameNight.look)
var nights := 0
var busy := false         # between a press and its answer
var said: Array = []      # what was just said
var ready_to_fight := false
var _shown_at := 0
var _taken := 0
var _keys_in := 2.0
var _heart_in := 0.0
var _heart: AudioStreamPlayer
var _cell: AudioStreamPlayer
var _rng_seed := -1


func _init(m: Node, n: int, seed_ := -1) -> void:
	main = m
	nights = n
	_rng_seed = seed_


func _ready() -> void:
	rules = Rules.new()
	rules.start(nights, _rng_seed)
	look = _cmd({"do": "begin", "who": Rules.FIRST})
	crypt = Crypt.new()
	add_child(crypt)
	crypt.build(rules)
	crypt.party(look.hero, _units(), _order(), 0)
	crypt.stand(0)
	crypt.warden(rules.w, true)
	crypt.light(rules.light, true)
	_hud()
	_heart = _sound("heart_1", -5.0)
	_cell = _sound("cell_1", -3.0)
	show_walk(true)
	said = [["You go down with four dead and one light. Somewhere below, a warden walks with his keys."], ["Learn who he is. Then come back up."]]
	refresh()


func _hud() -> void:
	hud = Hud.new(self)
	main._ui.add_child(hud)
	main._ui.move_child(hud, 0)


func redraw() -> void:   # in another language
	hud.queue_free()
	_hud()
	hud.visible = crypt.visible
	refresh()


func _exit_tree() -> void:
	if is_instance_valid(hud):
		hud.queue_free()


func _sound(nm: String, db: float) -> AudioStreamPlayer:
	var p := AudioStreamPlayer.new()
	p.stream = load("res://audio/sfx/%s.ogg" % nm)
	p.bus = "SFX"
	p.volume_db = db
	add_child(p)
	return p


func _cmd(c: Dictionary) -> Dictionary:
	c["cmd"] = "night"
	var r := Bridge.call_cmd(c)
	return r.data if r.get("ok", false) and r.get("data") is Dictionary else look


func _units() -> Dictionary:
	var out := {}
	for id in look.dead:
		out[id] = look.dead[id].unit
	return out


func _order() -> Array:
	return rules.dead.map(func(m): return m.id)


## The walk's screen and place, or the fight's.
func show_walk(on: bool) -> void:
	crypt.show_place(on)
	hud.visible = on
	main.arena.visible = not on
	if on:
		Sound.set_music({})
		Sound.set_ambience({"drips": 0.7, "wind": 0.16})
	else:
		main.arena.cam.make_current()


## What a walk's step did to the game's side: someone is gone, mended, rested, or new.
func _fix() -> void:
	for x in rules.fixes:
		match x[0]:
			"gone": look = _cmd({"do": "gone", "id": x[1]})
			"mend": look = _cmd({"do": "mend", "id": x[1], "hp": Rules.FALLEN_HP})
			"rest": look = _cmd({"do": "rest", "hero": REST.hero, "others": REST.others, "mana": REST.mana})
			"join": look = _cmd({"do": "join", "who": {"id": x[1].id, "n": x[1].n, "k": x[1].k, "hp": JOIN_HP}})
	rules.fixes = []


## Draws what is so now. out: what there is to say.
func _after(out: Array) -> void:
	_fix()
	said = out
	if rules.at != _shown_at:   # a run through the dark, or a step back from his door
		await main._fade_veil(1.0, 0.2)
		crypt.stand(rules.at)
		_shown_at = rules.at
		main._fade_veil(0.0, 0.4)
	if rules.taken.size() > _taken and Sound.sfx_on:
		_cell.play()
	_taken = rules.taken.size()
	crypt.party(look.hero, _units(), _order(), rules.at, rules.taken.map(func(m): return m.id))
	crypt.light(rules.light)
	if rules.gone:
		crypt.warden_gone(rules.over == "broke")
	else:
		crypt.warden(rules.w, false, rules.caught)
	crypt.warden_seen(rules.sees_warden() or rules.gone)
	if rules.over != "":
		hud.hunted(0.0)
		refresh()
		return
	if not rules.fight.is_empty():
		if rules.fight.what == "left":
			crypt.risen(rules.at, rules.fight.foes.map(func(f): return f.k))
		if out.is_empty():
			await fight()
			return
		ready_to_fight = true
	refresh()


func refresh() -> void:
	hud.refresh()


# ------------------------------------------------------------------ the presses
func walk(i: int) -> void:
	if busy or crypt.walking or not rules.can_walk(i):
		return
	busy = true
	Sound.play("click")
	said = []
	var from := rules.at
	var out := rules.walk(i)
	_shown_at = i
	crypt.light(rules.light)
	crypt.warden_seen(rules.sees_warden())
	crypt.warden(rules.w)
	_keys_in = minf(_keys_in, 0.6)
	crypt.walk(from, i)
	refresh()
	await crypt.arrived
	busy = false
	await _after(out)


func choose(i: int) -> void:
	if busy or crypt.walking or rules.scene() == "":
		return
	var c: Array = Rules.CHOICES[rules.scene()]
	if i >= c.size() or rules.bars(c[i]) != "":
		return
	Sound.play("click")
	var k := "%s%d" % [rules.scene(), i]
	var at := rules.at
	var out := rules.choose(i)
	if SEEN.has(k):
		crypt.change(at, SEEN[k])
	await _after(out)


func body(how: String) -> void:
	if busy or rules.bodies.is_empty() or (how == "raise" and not rules.can_raise()):
		return
	Sound.play("raise" if how == "raise" else "click")
	if how != "leave":
		crypt.taken(rules.at)
	await _after(rules.body(how))


func burn(id: String) -> void:
	if busy or crypt.walking or not rules.fight.is_empty():
		return
	Sound.play("raise")
	await _after(rules.burn(id))


func cover() -> void:
	if not busy and not crypt.walking and rules.can_cover():
		Sound.play("click")
		await _after(rules.cover())


func leave() -> void:
	if not busy and rules.can_leave():
		rules.leave()
		await _after([])


func again() -> void:
	if rules.over != "":
		main._night_again()


# ------------------------------------------------------------------ the fights
func fight() -> void:
	if busy or rules.fight.is_empty():
		return
	busy = true
	ready_to_fight = false
	await main._fade_veil(1.0, 0.25)
	show_walk(false)
	var f := rules.fight
	await main._apply(Bridge.call_cmd({"cmd": "night", "do": "fight", "foes": f.foes, "party": _order(), "boss": f.boss}))
	main._fade_veil(0.0, 0.3)
	busy = false


## A fight is over (main.gd): out: {how, turns}.
func fought(l: Dictionary) -> void:
	look = l
	var f := rules.fight
	var hp := {}
	for id in look.dead:
		hp[id] = look.dead[id].hp
	busy = true
	await get_tree().create_timer(0.9 if not main._test_run() else 0.05).timeout   # the last blow is seen to land
	await main._fade_veil(1.0, 0.3)
	busy = false
	if look.out.how == "won" and not f.what in ["warden", "shaken"]:
		crypt.change(rules.at, "fallen")
	var out := rules.fought({"how": look.out.how, "turns": look.out.turns, "hp": hp})
	crypt.stand(rules.at)
	_shown_at = rules.at
	show_walk(true)
	main._fade_veil(0.0, 0.5)
	await _after(out)


# ------------------------------------------------------------------ what you hear
func _process(dt: float) -> void:
	if rules == null or not crypt.visible or rules.over != "" or rules.gone or rules.at == Rules.STAIR and not crypt.walking:
		return
	var far := rules.dist(rules.w, rules.at)
	_keys_in -= dt
	if _keys_in <= 0.0:
		_keys_in = randf_range(1.4, 2.0) if crypt.walking or far == 0 else randf_range(4.5, 8.0)
		crypt.keys(far)
		if far <= 4:
			hud.ping(crypt.warden_place() - crypt.hero_place(), far)
	_heart_in -= dt
	if far <= 1 and _heart_in <= 0.0:
		_heart_in = 0.85 if far == 0 else 1.25
		if Sound.sfx_on:
			_heart.volume_db = -3.0 if far == 0 else -9.0
			_heart.play()
	hud.hunted([1.0, 0.55, 0.12][far] if far < 3 else 0.0)


## Keys: what main.gd did not use itself. True when used.
func key(e: InputEventKey) -> bool:
	if crypt.walking:
		if e.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER]:
			crypt.hurry = true
		return true
	var d: int = main._digit(e)
	if d > 0:
		return hud.press(d - 1)
	match e.keycode:
		KEY_SPACE, KEY_ENTER, KEY_KP_ENTER: return hud.press_only()
		KEY_C: cover()
		KEY_E: leave()
		KEY_N: again()
		KEY_LEFT, KEY_A: _toward(Vector2(-1, 0))
		KEY_RIGHT, KEY_D: _toward(Vector2(1, 0))
		KEY_UP, KEY_W: _toward(Vector2(0, -1))
		KEY_DOWN, KEY_S: _toward(Vector2(0, 1))
		_: return false
	return true


## The way out that lies most in this direction, if one does.
func _toward(d: Vector2) -> void:
	var best := -1
	var most := 0.6
	for i in rules.to[rules.at]:
		var v := Vector2(Crypt.SPOT[i] - Crypt.SPOT[rules.at]).normalized()
		if v.dot(d) > most:
			most = v.dot(d)
			best = i
	if best >= 0:
		walk(best)


func click() -> void:   # a click on the crypt itself
	if crypt.walking:
		crypt.hurry = true
	else:
		hud.close_card()


func wheel(f: float) -> void:
	crypt.zoom = clampf(crypt.zoom * f, 0.6, 1.35)
