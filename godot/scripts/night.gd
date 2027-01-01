extends Node
## A night on screen (docs/design/systems/18-one-night.md): leads the walk through a gate. The walk's rules are
## scripts/night_rules.gd, the place is scripts/night_place.gd, the fights are the game's own, on its own
## field: main.gd shows them and calls fought() when one is over. Nothing of a night is ever saved but how many there were.

const Rules = preload("res://scripts/night_rules.gd")
const Place = preload("res://scripts/night_place.gd")
## The gates that can be walked by night: gate -> [its rules, its place].
const GATES := {0: [preload("res://scripts/night_rules_warren.gd"), preload("res://scripts/night_warren.gd")],
	1: [preload("res://scripts/night_rules_crypt.gd"), preload("res://scripts/night_crypt.gd")],
	2: [preload("res://scripts/night_rules_barrow.gd"), preload("res://scripts/night_barrow.gd")],
	3: [preload("res://scripts/night_rules_cathedral.gd"), preload("res://scripts/night_cathedral.gd")],
	4: [preload("res://scripts/night_rules_orchard.gd"), preload("res://scripts/night_orchard.gd")],
	5: [preload("res://scripts/night_rules_throne.gd"), preload("res://scripts/night_throne.gd")],
	6: [preload("res://scripts/night_rules_abbey.gd"), preload("res://scripts/night_abbey.gd")]}
const TITLES := {0: "Rat Warren", 1: "Sunken Crypt", 2: "Ashen Barrow", 3: "Hollow Cathedral", 4: "Iron Orchard", 5: "Throne of Ash", 6: "Vane Abbey"}
const Hud = preload("res://scripts/night_hud.gd")
const Race = preload("res://scripts/night_race.gd")
const Small = preload("res://scripts/night_small.gd")
const Rival = preload("res://scripts/night_rival.gd")

const REST := {"hero": 0.4, "others": 0.4, "mana": 0.6}   # what a bolted door gives back
const JOIN_HP := 0.6
## What is seen in a room once a choice was made there.
const SEEN := {"supper2": "fallen", "flood0": "crown", "flood1": "crown", "chapel0": "candles",
	"robes0": "robe", "gallery0": "turned", "knees2": "snuffed", "side_cellar0": "empty"}

var main: Node            # main.gd: the fights, the words, the veil
var rules: Rules
var place: Place
var hud: Hud
var small: Small          # Linnet, in your own nights; or null
var race: Race            # the rival, on the nights they are down here too; or null
var rival: Rival          # and how that looks
var look := {}            # how everyone is, as the game's rules say (L_GameNight.look)
var gate := 1
var nights := 0           # how many were played here before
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
var real := {}            # in your own game: what its rules say of the night (L_GameNight.state)


func _init(m: Node, g: int, n: int, seed_ := -1) -> void:
	main = m
	gate = g
	nights = n
	_rng_seed = seed_


func _ready() -> void:
	rules = GATES[gate][0].new()
	if real.is_empty():
		rules.start(nights, _rng_seed)
		if nights > 0:
			rules.branch(_rng_seed)
		look = _cmd({"do": "begin", "who": rules.first, "gate": gate})
	else:
		rules.start(nights, _rng_seed, real.who.who)
		rules.taken = real.who.taken
		rules.roll += rules.taken
		rules.set_holds(real.who.hold, real.who.key)
		rules.book(real.who.get("book", []))
		if str(real.walk) == "":
			rules.carry(real.get("pack", []))
			if nights > 0 or gate > 0:   # the very first night is the plain one
				rules.branch(_rng_seed)
		rules.god = str(real.get("god", ""))
		rules.asked = not real.get("gifts", true)
		if str(real.walk) != "":
			rules.take_up(str(real.walk))
		if real.get("race") is Dictionary:
			race = Race.new()
			race.start(rules, real.race)
			rules.robbed = race.emptied   # the same one: it fills as they go
	place = GATES[gate][1].new()
	add_child(place)
	place.branch(rules)
	place.build(rules)
	place.party(look.hero, _units(), _order(), rules.at)
	place.stand(rules.at)
	_shown_at = rules.at
	_taken = rules.taken.size()
	place.guards(rules.hold, _units())
	place.hunter(rules.w, true)
	place.hunter_seen(rules.sees_hunter())
	place.light(rules.light, true)
	_lie_down()
	if not real.is_empty():
		small = Small.new(place, rules, int(real.know), _rng_seed)
		place.add_child(small)
	_hud()
	_heart = _sound("heart_1", -5.0)
	_cell = _sound("cell_1", -3.0)
	show_walk(true)
	said = rules.say_.start.duplicate() if rules.steps == 0 else [["You pick up the lantern where you put it down."]]
	ready_to_fight = not rules.fight.is_empty()
	_keep()
	refresh()


## A night taken up again: who fell still lies, who let you by still stands, and who was raised or burnt is gone.
func _lie_down() -> void:
	for i in rules.fell:
		if not rules.robbed.has(i):
			place.change(i, "fallen")
	if race:
		rival = Rival.new(place, race)
		place.add_child(rival)
	for i in rules.risen:   # what you left there stood up: it stands, or it lies since you beat it
		place.risen(i, rules.risen[i])
		if rules.fell.has(i):
			place.change(i, "fallen")
	for i in rules.fell:   # from what the rival left too
		for k in rules.fell[i]:
			place.taken(i, k)


## Your own night is written down after every step, so that closing the game changes nothing.
func _keep() -> void:
	if not real.is_empty():
		_cmd({"do": "keep", "walk": rules.keep(), "race": race.keep() if race else ""})
		main._autosave()


func _hud() -> void:
	hud = Hud.new(self)
	main._ui.add_child(hud)
	main._ui.move_child(hud, 0)
	if rival:
		var map: Control = hud._map
		map.draw.connect(func(): rival.draw_map(map, func(i: int) -> Vector2: return hud.on_map(place.spot[i])))


func redraw() -> void:   # in another language
	hud.queue_free()
	_hud()
	hud.visible = place.visible
	refresh()


func _exit_tree() -> void:
	if is_instance_valid(hud):
		hud.set_process(false)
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
	place.show_place(on)
	hud.visible = on
	main.arena.visible = not on
	if on:
		Sound.hush()
		Sound.set_ambience(place.ambience)
	else:
		main.arena.cam.make_current()


## What a walk's step did to the game's side: someone is gone, mended, rested, or new.
func _fix() -> void:
	for x in rules.fixes:
		match x[0]:
			"gone": look = _cmd({"do": "gone", "id": x[1]})
			"mend": look = _cmd({"do": "mend", "id": x[1], "hp": x[2] if x.size() > 2 else Rules.FALLEN_HP})
			"rest":
				var give: Dictionary = {"hero": x[1], "others": x[1], "mana": 0.0} if x.size() > 1 else REST   # with a share: health only
				look = _cmd({"do": "rest", "hero": give.hero, "others": give.others, "mana": give.mana})
			"scorch": look = _cmd({"do": "scorch", "share": x[1]})
			"deed": look = _cmd({"do": "deed", "what": x[1]})
			"join": look = _cmd({"do": "join", "who": {"id": x[1].id, "n": x[1].n, "k": x[1].k, "hp": JOIN_HP, "elite": x[1].get("elite", false)}})
	rules.fixes = []


## Draws what is so now. out: what there is to say.
func _after(out: Array) -> void:
	if race:
		out = out + race.ending()
	out = out + rules.unpacked()
	_fix()
	_keep()
	if small:
		out = out + small.look()
	said = out
	if rules.at != _shown_at:   # a run through the dark, or a step back from his door
		busy = true   # a second press must not choose something in a room not shown yet
		await main._fade_veil(1.0, 0.2)
		busy = false
		place.stand(rules.at)
		_shown_at = rules.at
		main._fade_veil(0.0, 0.4)
	if rules.taken.size() > _taken and Sound.sfx_on:
		_cell.play()
	_taken = rules.taken.size()
	place.party(look.hero, _units(), _order(), rules.at, (rules.taken + rules.hold.values()).map(func(m): return m.id))
	place.guards(rules.hold, _units())
	place.light(rules.light)
	place.changed(rules)
	if rules.gone:
		place.hunter_gone(rules.over == "broke")
	else:
		if rules.caught:   # he comes to where the fallen lie: whoever is still getting up there makes room
			place.end_raisings()
		place.hunter(rules.w, false, rules.caught)
	place.hunter_seen(rules.sees_hunter() or rules.gone)
	if rival:
		rival.show_now()
	if rules.over != "":
		hud.hunted(0.0)
		refresh()
		return
	if not rules.fight.is_empty():
		if rules.fight.what == "left":
			place.risen(rules.at, rules.fight.foes.map(func(f): return f.k))
		if out.is_empty():
			await fight()
			return
		ready_to_fight = true
	refresh()


func refresh() -> void:
	hud.refresh()


# ------------------------------------------------------------------ the presses
func walk(i: int) -> void:
	if busy or place.walking or not rules.can_walk(i):
		return
	busy = true
	Sound.play("click")
	said = []
	var from := rules.at
	if small:
		small.leave()
	var out := rules.walk(i)
	if race:
		var found := race.arrive()
		if race.emptied.has(i):
			out = out.filter(func(x): return x[0] != "Nothing has moved. Almost nothing.")
		out = out + found
	_shown_at = i
	place.changed(rules)
	place.light(rules.light)
	place.hunter_seen(rules.sees_hunter())
	place.hunter(rules.w)
	_keys_in = minf(_keys_in, 0.6)
	place.walk(from, i)
	refresh()
	await place.arrived
	busy = false
	await _after(out)


func choose(i: int) -> void:
	if busy or place.walking or rules.scene() == "":
		return
	var c: Array = rules.choices[rules.scene()]
	if i >= c.size() or not rules.bars(c[i]).is_empty():
		return
	Sound.play("click")
	var k := "%s%d" % [rules.scene(), i]
	var at := rules.at
	var out: Array
	if race and rules.scene() == "guest":
		out = race.choose(i) + race.time(1.0)
	else:
		out = rules.choose(i)
		if race:
			out += race.time(1.0)
	if SEEN.has(k):
		place.change(at, SEEN[k])
	await _after(out)


func body(how: String) -> void:
	if busy or rules.bodies.is_empty() or (how == "raise" and not rules.can_raise()):
		return
	Sound.play("raise" if how == "raise" else "click")
	if how == "raise":
		place.raise_up(rules.at, rules.bodies[0])
	elif how != "leave" or rules.god == "ulm":
		place.taken(rules.at, rules.bodies[0])
	await _after(rules.body(how) + _passes(0.5))


## Time passes for the rival too. Returns what there is to say of it.
func _passes(n: float) -> Array:
	return race.time(n) if race else []


func burn(id: String) -> void:
	if busy or place.walking or not rules.fight.is_empty():
		return
	Sound.play("raise")
	await _after(rules.burn(id))


## This one stays and holds the room; or the one who holds it comes along.
func post(id: String) -> void:
	if not busy and not place.walking and rules.can_hold():
		Sound.play("click")
		await _after(rules.post(id))


func relieve() -> void:
	if not busy and not place.walking:
		Sound.play("click")
		await _after(rules.relieve())


## What waits for your word: "rats", "bolt", "ink", or "vesh" (rules.can_use).
func use_now(k: String) -> void:
	if not busy and not place.walking and rules.can_use(k):
		Sound.play("click")
		await _after(rules.use_now(k))


## What the one who holds this room kept for you.
func ask() -> void:
	if not busy and not place.walking and rules.can_ask():
		Sound.play("click")
		await _after(rules.ask())


func cover() -> void:
	if not busy and not place.walking and rules.can_cover():
		Sound.play("click")
		await _after(rules.cover() + _passes(1.0))


func leave() -> void:
	if not busy and rules.can_leave():
		rules.leave()
		await _after([])


func again() -> void:
	if rules.over != "" and real.is_empty():
		main._night_again()


## Home, with what is left: the night of your own game is over.
func home() -> void:
	if rules.over != "" and not real.is_empty() and not busy:
		busy = true   # once
		var hold := {}
		for i in rules.hold:
			hold[rules.what[i]] = rules.hold[i].id
		main._night_home({"cmd": "night", "do": "finish", "race": race.result() if race else null, "over": rules.over, "loot": rules.loot, "found": rules.spoils(), "dead": _order(), "taken": rules.taken.map(func(m): return m.id),
			"hold": hold, "crack": rules.dead.filter(func(m): return m.get("crack", false)).map(func(m): return m.id), "burnt": rules.named()})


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
	main.arena.sync({"mode": "town"}, false)   # in the dark: it turns the camera and clears the field
	busy = false
	if look.out.how == "won" and not f.what in ["hunter", "shaken", "race"]:
		place.change(rules.at, "fallen")
	var out := rules.fought({"how": look.out.how, "turns": look.out.turns, "hp": hp})
	if race:
		out += race.fought(f, str(look.out.how), float(look.out.turns))
		if f.what == "race" and look.out.how == "won":
			rival.fallen(rules.at, rules.bodies[-1])
	place.stand(rules.at)
	_shown_at = rules.at
	show_walk(true)
	main._fade_veil(0.0, 0.5)
	await _after(out)


# ------------------------------------------------------------------ what you hear
func _process(dt: float) -> void:
	if rules == null or not place.visible or rules.over != "" or rules.gone or rules.at == Rules.STAIR and not place.walking:
		return
	var far := rules.dist(rules.w, rules.at)
	_keys_in -= dt
	if _keys_in <= 0.0:
		_keys_in = randf_range(1.4, 2.0) if place.walking or far == 0 else randf_range(4.5, 8.0)
		place.keys(far)
		if far <= 4:
			hud.ping(place.hunter_place() - place.hero_place(), far)
	_heart_in -= dt
	if far <= 1 and _heart_in <= 0.0:
		_heart_in = 0.85 if far == 0 else 1.25
		if Sound.sfx_on:
			Sound.loud(-3.0 if far == 0 else -9.0, _heart)   # the last beat may still sound
			_heart.play()
	hud.hunted([1.0, 0.55, 0.12][far] if far < 3 else 0.0)


## Keys: what main.gd did not use itself. True when used.
func key(e: InputEventKey) -> bool:
	if place.walking:
		if e.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER]:
			place.hurry = true
		return true
	var d: int = main._digit(e)
	if d > 0:
		return hud.press(d - 1)
	match e.keycode:
		KEY_SPACE, KEY_ENTER, KEY_KP_ENTER: return hud.press_only()
		KEY_C: cover()
		KEY_E: leave()
		KEY_N: again()
		KEY_H: home()
		KEY_LEFT, KEY_A: _toward(Vector2(-1, 0))
		KEY_RIGHT, KEY_D: _toward(Vector2(1, 0))
		KEY_UP, KEY_W: _toward(Vector2(0, -1))
		KEY_DOWN, KEY_S: _toward(Vector2(0, 1))
		_:
			place.end_raisings()
			return false
	return true


## The way out that lies most in this direction, if one does.
func _toward(d: Vector2) -> void:
	var best := -1
	var most := 0.6
	for i in rules.to[rules.at]:
		var v: Vector2 = place.on_screen(Vector2(place.spot[i] - place.spot[rules.at]).normalized())
		if v.dot(d) > most:
			most = v.dot(d)
			best = i
	if best >= 0:
		walk(best)


func click() -> void:   # a click on the crypt itself
	if place.walking:
		place.hurry = true
	else:
		place.end_raisings()
		hud.close_card()


func wheel(f: float) -> void:
	place.zoom = clampf(place.zoom * f, 0.6, 1.35)
