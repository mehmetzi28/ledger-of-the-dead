extends Control
## Every fighter has its turn (R116): the fight screen for it. The round's faces in a row at the top, the acting one
## first; the bar of whoever is up (yours is the old one, main.gd draws it); whom it can reach. What a turn may do comes from
## L_GameTurns.view(), sent as state.turns; what is pressed goes back as "turn".
## A press is taken while the foes still move: it waits, they hurry, and it names the fighter whose bar was on show. One
## made before the next bar has been on show for LOCK ms was meant for the fighter before, and is dropped.

const Gothic = preload("res://scripts/gothic.gd")
const Hud = preload("res://scripts/hud.gd")
const Signs = preload("res://game/ui_signs.gd")
const LOCK := 200
const BIG := 72.0
const SMALL := 52.0
const GAP := 7.0
const YOURS := Color("7fae52")
const THEIRS := Color("c0402e")
const ACT := "tmove"        # the press of a tile of this bar

var main: Node
var up := ""                # whose bar is on show; "" while the blow just ordered is played
var armed := ""             # a move that waits for its target
var early := false          # the bar is on show while the foes still move
var hover := ""             # the fighter under the pointer
var look := ""              # the tile under the pointer: whom that move reaches
var late := []              # presses made early, played when the foes are done
var _since := 0             # when this bar was first on the screen; -1: not yet
var _came := 0              # the frame it was made in
var _want := ""             # the foe last chosen by hand
var _pick := ""             # the target chosen in this turn, by key or stick
var _view := {}
var _drawn := {}            # the state the bar was drawn for
var _beats := []
var _idle := false          # the press played no turn (a target chosen): no new blows, and the same bar stays
var _by := ""               # who made the press being played
var _base := []             # this round's order while it is played
var _came_back := false     # --smoke: the one who waits and is up again at once has been tried
var _row: Control
var _begun := false         # the first of _base has had its turn
var _faces := {}            # a turn (ids) -> {x, size, a, u, o}


func _init(m: Node) -> void:
	main = m
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	visible = false


func _ready() -> void:
	_row = Control.new()
	_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_row.draw.connect(_draw_row)
	add_child(_row)
	main.arena.on_turn = _turn


# ------------------------------------------------------------------ what the fight tells it
## A new state is about to be played (null in it: the old round, or no fight).
func begin(state: Dictionary, events := []) -> void:
	var v = state.get("turns")
	var was := _view
	_view = v if v is Dictionary else {}
	_beats = _view.get("beats", []) if not was.is_empty() else []
	_base = was.get("order", []).filter(func(o): return not o.done or o.k == was.up)
	_begun = false
	_idle = not was.is_empty() and on() and not events.any(func(e): return str(e.get("kind", "")) == "turn")
	_by = up if up != "" else str(was.get("up", ""))
	early = false
	if was.is_empty() or _view.is_empty():
		late.clear()
	_close()


func on() -> bool:
	return not _view.is_empty()


func fx(state: Dictionary) -> Dictionary:   # a press without a turn still carries the last blow's numbers: not again
	return {} if _idle else state.get("fx", {})


func under() -> float:   # the first free height below the faces and their mark
	return _top() + BIG + 16.0


func _top() -> float:
	return 14.0 if main._night != null else 50.0


## One of the turns of the press begins on the field (k "": the end of the round). Those before it are over.
func _turn(k: String) -> void:
	var a = main.arena
	if _beats.any(func(b): return b.has("seen")): a.numbers(a._fx)   # the turn before; at the first one the field still holds the whole press's
	var i := 0
	while i < _beats.size() and (_beats[i].has("seen") or str(_beats[i].k) != k): i += 1
	if not _beats.is_empty(): a.set_fx(_beats[i].fx if i < _beats.size() else {})   # (none once the fight is over: the state has the last blow)
	if i < _beats.size(): _beats[i]["seen"] = true
	if _view.is_empty():
		return
	a.set_actor(k)
	var at := _base.find_custom(func(o): return str(o.k) == k, int(_begun))   # (one who strikes twice running: the second of them)
	if k == "":
		_base = _view.order
	elif at >= 0:
		_base = _base.slice(at)
	else:   # one that waited: it stands at the end of the new order
		_base = _view.order.filter(func(o): return not o.done or str(o.k) == k)
	_begun = not _base.is_empty() and str(_base[0].k) == k
	_show_row(_base)
	if k != _by and up == "":
		early = true
		_open()


## All of it has been played: the screen stands as the rules do.
func settled() -> void:
	early = false
	main.arena.hurry = 1.0
	visible = on()
	if not on():
		up = ""
		main.arena.set_actor("")
		main.arena.dim([])
		return
	if up != str(_view.up):
		_open()
	_show_row(_view.order.filter(func(o): return not o.done))
	main.arena.set_actor(up)
	_aim()


## The bar of the next one up.
func _open() -> void:
	visible = true
	up = str(_view.up)
	armed = ""
	look = ""
	_pick = ""
	if not _idle or up != _by or main._last_ak.begins_with("turn:"):   # a Wait plays no turn either, but the next one is up, who may be the same one
		_since = -1
		_came = Engine.get_process_frames()
	_drawn = {}
	main._draw_actions()
	main._set_acts_enabled(true)
	_drawn = main.state
	_aim()
	main._pad.turn_of(up)
	if up != "p" and late.is_empty():   # one of your dead is up (not when its press is already in)
		Sound.play("turn")


func _close() -> void:
	up = ""
	armed = ""
	look = ""
	_pick = ""
	main.arena.dim([])
	main._set_acts_enabled(false)


func drawn() -> bool:   # the bar on show is already the one for this state
	return on() and is_same(_drawn, main.state)


## Is a press made now meant for the one whose bar is on show?
func fresh() -> bool:
	return not on() or (up != "" and _since >= 0 and Time.get_ticks_msec() - _since >= LOCK)


## A press while the last one is still played: kept, and the foes hurry.
func keep(a: String, k) -> bool:
	if not early or not fresh() or late.any(func(l): return l[0] != "target") or (up != "p" and a != "turn"):
		return early
	late.append([a, k])
	if a != "target":
		main.arena.hurry = 4.0
		_close()
	return true


# ------------------------------------------------------------------ moves and targets
func mine() -> bool:   # one of your dead is up, and its bar takes presses
	return on() and up not in ["", "p"] and (not main.busy or early) and main.state.get("mode") == "battle" and main._opts_layer == null and not main._guide.covering()


func _move(id: String) -> Dictionary:
	for m in _view.get("moves", []):
		if m.id == id: return m
	return {}


func shown_move() -> Dictionary:   # the one whose reach the field shows
	return _move(armed if armed != "" else ("strike" if look in ["", "wait"] or not _move(look).get("can", false) else look))


## Whom that move would go to: the one under the pointer, the one picked, the foe last chosen, or the first it can reach.
func target_of(m: Dictionary) -> String:
	var can: Array = m.get("reach", []).map(func(x): return str(x))
	for k in [hover, _pick]:
		if can.has(k): return k
	if can.is_empty(): return ""
	if not can.any(func(k): return _foe(k)):   # a ward: on the one the foes aim at most
		var worst: String = can[0]
		var n := -1.0
		for k in can:
			var aimed: Array = main.state.foes.filter(func(f): return f.hp > 0 and f.get("intent") is Dictionary and str(f.intent.get("tk", "")) == k)
			var harm: float = aimed.reduce(func(s, f): return s + 1.0 + float(f.get("dmg", 0)), 0.0)
			if harm > n:
				n = harm
				worst = k
		return worst
	for k in [_want, str(main.state.get("target", ""))]:
		if can.has(k): return k
	return can[0]


func _foe(k: String) -> bool:
	return main.state.get("foes", []).any(func(f): return str(f.key) == k)


func _aim() -> void:
	if not on() or up in ["", "p"]:
		main.arena.dim([])
		main.arena.set_target(str(main.state.get("target", "")) if up == "p" else "")
		return
	var m := shown_move()
	var can: Array = m.get("reach", []).map(func(x): return str(x))
	if can.is_empty() and m.get("id") != "strike":   # it needs nobody: everyone stays lit
		main.arena.dim([])
		main.arena.set_target("")
		return
	var out: Array = main.state.foes.map(func(f): return str(f.key)).filter(func(k): return not can.has(k))
	if not can.any(_foe):   # it is for your own
		out.append_array((["p"] + main.state.army.map(func(a): return str(a.key))).filter(func(k): return not can.has(k)))
	main.arena.dim(out, can.filter(func(k): return not _foe(k)))
	main.arena.set_target(target_of(m))


## A tile, its key or its controller button. A move with more than one to choose from waits for the target; the same press again takes
## the one marked.
func tile(id: String) -> void:
	if not mine() or not fresh():
		return
	var m := _move(id)
	if not m.get("can", false):
		if m.get("why", "") != "": main._say(str(m.why), main.BAD)
		return
	if id == "strike" and armed != "":   # the key that strikes also says yes to the move that waits
		_do(armed, target_of(_move(armed)))
	elif id in ["strike", "wait"] or m.reach.size() < 2 or armed == id:
		_do(id, target_of(m))
	else:
		armed = id
		look = ""
		_mark_tiles()
		_aim()
		main._pad.turn_of(up)


func _do(id: String, to: String) -> void:
	if _foe(to) and to in [hover, _pick]: _want = to
	if id == "wait": Sound.play("wait")
	main._press("turn", "%s|%s|%s" % [up, id, to])


## A click on a fighter. True when it was this screen's to answer.
func unit(k: String) -> bool:
	if not on() or up == "p" and not early:
		return false
	if up == "p":   # your own next target, chosen while the foes still move
		if fresh() and main.live_foes().any(func(f): return str(f.key) == k): main._press("target", k)
		return true
	if mine() and fresh():
		var m := _move(armed if armed != "" else "strike")
		if m.get("reach", []).has(k):
			if _foe(k): _want = k
			_do(m.id, k)
	return true


func over(k: String, yes: bool) -> void:   # the pointer is on a fighter
	hover = k if yes else ("" if hover == k else hover)
	if on(): _aim()


func over_tile(id: String, yes: bool) -> void:
	look = id if yes else ("" if look == id else look)
	_aim()


## The next one this move can reach, from left to right.
func next(by: int) -> void:
	if not mine():
		return
	var m := shown_move()
	var can: Array = m.get("reach", []).map(func(x): return str(x)).filter(func(k): return main.arena.figures.has(k))
	if can.is_empty():
		return
	var cam: Camera3D = main.arena.cam
	can.sort_custom(func(a, b): return cam.unproject_position(main.arena.figures[a].home).x < cam.unproject_position(main.arena.figures[b].home).x)
	aim_at(can[posmod(can.find(target_of(m)) + by, can.size())])


func aim_at(k: String) -> void:
	hover = ""
	_pick = k
	if _foe(k): _want = k
	_aim()


func cancel() -> bool:
	if armed == "":
		return false
	armed = ""
	_mark_tiles()
	_aim()
	main._pad.turn_of(up)
	return true


func key(e: InputEventKey) -> bool:
	if not mine() or e.ctrl_pressed or e.alt_pressed or e.meta_pressed:
		return false
	var d: int = main._digit(e)
	if e.keycode == KEY_ESCAPE:
		return cancel()
	if e.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER] or d == 1: tile("strike")
	elif d == 2: tile("role")
	elif d == 3: tile("elder")
	elif e.keycode == KEY_W: tile("wait")
	elif e.keycode in [KEY_TAB, KEY_RIGHT, KEY_DOWN]: next(-1 if e.shift_pressed else 1)
	elif e.keycode in [KEY_LEFT, KEY_UP]: next(-1)
	else: return false
	return true


# ------------------------------------------------------------------ the bar of one of your dead
const KEYS := {"strike": "1", "role": "2", "elder": "3", "wait": "W"}

func bar(box: Container, px: float) -> void:
	var u: Dictionary = main._unit_of(up)
	var face := Control.new()
	face.custom_minimum_size = Vector2(82, 82)
	Gothic.hint(face, Signs.say(Signs._tx(Signs.WORD.turn_now[0]), str(u.get("name", ""))) + "\n" + Signs.role(str(u.get("role", ""))))
	var tex := _tex(u)
	face.draw.connect(func():
		_face(face, Rect2(1, 1, 80, 80), tex, Gothic.GOLD, false)
		var hp := clampf(float(u.get("hp", 0)) / maxf(1.0, float(u.get("max", 1))), 0.0, 1.0)
		face.draw_rect(Rect2(6, 71, 70, 5), Color("201a15"))
		face.draw_rect(Rect2(6, 71, 70 * hp, 5), Color("8fd08a") if hp > 0.3 else Gothic.BLOOD))
	box.add_child(face)
	var role := str(u.get("role", ""))
	for m in _view.moves:
		var tip := str(m.desc) + ("\n" + str(m.why) if m.why != "" else "")
		var g: String = {"strike": "strike", "role": "curse" if role == "hexer" else "cmd_" + role, "elder": "elder", "wait": "wait"}[m.id]
		var b: Button = main._page.screens._cb_tile({"a": ACT, "k": m.id, "on": m.can, "tip": tip, "key": KEYS[m.id], "name": m.name, "g": g, "ans": m.answers, "cd": 1 if m.rests and not m.can else 0}, px, true)
		b.mouse_entered.connect(over_tile.bind(str(m.id), true))
		b.mouse_exited.connect(over_tile.bind(str(m.id), false))
		b.draw.connect(func():
			if armed == m.id:
				var pulse := 0.6 + 0.4 * sin(Time.get_ticks_msec() / 130.0)
				b.draw_rect(Rect2(Vector2(-2, -2), b.size + Vector2(4, 4)), Color(1.0, 0.9, 0.6, pulse), false, 4.0))
		box.add_child(b)


func _mark_tiles() -> void:
	for b in main._all_acts(): b.queue_redraw()


# ------------------------------------------------------------------ the round's faces
func _tex(u: Dictionary) -> Texture2D:
	if u.is_empty() or str(u.get("key", "")) == "p":
		return null
	main.arena._fetch_icons([u])
	return main.arena._tex.get(main.arena.icon_key(u))


## A name for each turn of the row: whose it is and how many of theirs come after it, so that it keeps its name as the row moves up.
static func ids(order: Array) -> Array:
	var after := {}
	var out := []
	for i in range(order.size() - 1, -1, -1):
		var k := str(order[i].k)
		out.push_front("%s/%d" % [k, after.get(k, 0)])
		after[k] = after.get(k, 0) + 1
	return out


func _show_row(order: Array) -> void:
	var seen := {}
	var n := 0
	var names := ids(order)
	for i in order.size():
		var o: Dictionary = order[i]
		var k: String = names[i]
		var u: Dictionary = main._unit_of(str(o.k))
		if u.is_empty(): continue
		seen[k] = true
		if not _faces.has(k): _faces[k] = {"at": float(n) + 1.0, "size": SMALL, "a": 0.0, "tex": _tex(u)}
		_faces[k].merge({"to": n, "o": o, "u": u, "gone": false}, true)
		n += 1
	for k in _faces:
		if not seen.has(k): _faces[k]["gone"] = true
	_tell_row(names)
	_row.queue_redraw()


## Where the row begins when it stands still.
func _row_x(total: int) -> float:
	return (size.x - BIG - (total - 1) * (SMALL + GAP)) / 2.0


## What each face of the row says under the pointer: whose turn, and what is drawn over it. No foe's name, only its role.
func _tell_row(names: Array) -> void:
	var total: int = maxi(_view.get("order", []).size(), 1)
	var x0 := _row_x(total)
	var y := _top()
	var i := 0
	for k in names:
		if not _faces.has(k): continue
		var f: Dictionary = _faces[k]
		var me := str(f.o.k) == "p"
		var who: String = Signs.word("turn_you") if me else Signs.say(Signs.word("turn_foe" if f.o.side == "foe" else "turn_yours"), Signs.role(str(f.u.get("role", ""))).get_slice(":", 0))
		if f.o.side != "foe" and not me: who += ", " + str(f.u.get("name", ""))
		var say := [Signs.word("turn_now") if i == 0 else "", who, Signs.word("turn_lost") if f.o.lost else "", Signs.word("turn_great") if f.u.get("charging", false) else ""]
		Gothic.pane(_row, i + 2, Rect2(x0 + (0.0 if i == 0 else BIG + GAP + (i - 1) * (SMALL + GAP)), y + (0.0 if i == 0 else (BIG - SMALL) / 2.0), BIG if i == 0 else SMALL, BIG if i == 0 else SMALL), "\n".join(say.filter(func(s): return s != "")))
		i += 1
	for j in range(i + 2, _row.get_child_count()): Gothic.pane(_row, j, Rect2(), "")
	var late_ := _late()
	var mine_: int = mini(main.state.get("behind", []).size(), 6)
	Gothic.pane(_row, 0, Rect2(x0 + BIG + total * (SMALL + GAP), y + 16.0, mini(late_, 6) * 17.0 + 6.0, 42.0), Signs.much("turn_late", str(late_)) if late_ > 0 else "")
	Gothic.pane(_row, 1, Rect2(x0 - 10.0 - mine_ * 17.0, y + 16.0, mine_ * 17.0 + 4.0, 42.0), Signs.much("turn_behind", str(main.state.behind.size())) if mine_ > 0 else "")


func _late() -> int:   # foes still on their way
	return int(main.state.get("run", {}).get("late", 0)) if main.state.get("run") is Dictionary else 0


func _process(dt: float) -> void:
	if not visible:
		return
	if _since < 0 and Engine.get_process_frames() > _came:   # the frame it was made in is over, however long it took (frames run where nothing is drawn too)
		_since = Time.get_ticks_msec()
	var w := 1.0 - exp(-dt / maxf(Engine.time_scale, 0.05) * 14.0)
	for k in _faces.keys():
		var f: Dictionary = _faces[k]
		f.at = lerpf(f.at, float(f.to) - (0.6 if f.gone else 0.0), w)
		f.size = lerpf(f.size, BIG if f.to == 0 and not f.gone else SMALL, w)
		f.a = lerpf(f.a, 0.0 if f.gone else 1.0, w)
		if f.gone and f.a < 0.03: _faces.erase(k)
	_row.queue_redraw()
	if armed != "": _mark_tiles()


## The first stands at one place all through the round, the others move up behind it.
func _draw_row() -> void:
	var total: int = maxi(_view.get("order", []).size(), 1)
	var x0 := _row_x(total)
	var y := _top()
	var keys := _faces.keys()
	keys.sort_custom(func(a, b): return _faces[a].at > _faces[b].at)
	for k in keys:
		var f: Dictionary = _faces[k]
		var s: float = f.size
		var x: float = x0 + (f.at * BIG if f.at < 1.0 else BIG + (f.at - 1.0) * (SMALL + GAP)) + (GAP if f.at >= 1.0 else f.at * GAP)
		var r := Rect2(x, y + (BIG - s) / 2.0, s, s)
		var foe: bool = f.o.side == "foe"
		_row.draw_set_transform(Vector2.ZERO)
		var tint := Color(1, 1, 1, f.a)
		_face(_row, r, f.tex, Gothic.GOLD if s > (BIG + SMALL) / 2.0 else (THEIRS if foe else YOURS), f.o.lost, tint)
		if s > (BIG + SMALL) / 2.0:   # and a mark over the one whose turn it is
			var c := Vector2(r.get_center().x, r.end.y + 4)
			_row.draw_colored_polygon(PackedVector2Array([c + Vector2(-7, 7), c, c + Vector2(7, 7)]), Color(Gothic.GOLD, f.a))
		if f.u.get("charging", false):   # it gathers a great blow
			main._page.screens._cb_glyph(_row, "frenzy", Vector2(r.end.x - 7, r.position.y + 5), 11.0, Color(Color("ff6a3a"), f.a))
	_heads(_late(), x0 + BIG + total * (SMALL + GAP) + 8.0, 1.0, THEIRS)
	_heads(main.state.get("behind", []).size(), x0 - 18.0, -1.0, YOURS)


## Those who wait behind the others: as many dark heads, theirs after the row and yours before it.
func _heads(n: int, x: float, way: float, c: Color) -> void:
	var y := _top() + BIG / 2.0
	for i in mini(n, 6):
		_row.draw_circle(Vector2(x + i * 17.0 * way, y - 5.0), 6.0, Color(c, 0.55))
		_row.draw_circle(Vector2(x + i * 17.0 * way, y + 8.0), 8.0, Color(c.darkened(0.3), 0.55))


func _face(ci: CanvasItem, r: Rect2, tex: Texture2D, edge: Color, lost: bool, tint := Color.WHITE) -> void:
	ci.draw_rect(r, Color(0.06, 0.05, 0.045, 0.94 * tint.a))
	if tex != null:
		ci.draw_texture_rect(tex, r.grow(-3), false, tint if not lost else Color(0.6, 0.6, 0.6, tint.a))
	else:
		Hud._skull(ci, r.get_center(), r.size.x * 0.33)
	ci.draw_rect(r.grow(-1), Color(edge if not lost else edge.darkened(0.5), tint.a), false, 2.0 if r.size.x < 60 else 3.0)
	if lost:   # this turn is lost
		var c := Color("e0563a", tint.a)
		ci.draw_line(r.position + Vector2(6, 6), r.end - Vector2(6, 6), c, 4.0, true)
		ci.draw_line(Vector2(r.end.x - 6, r.position.y + 6), Vector2(r.position.x + 6, r.end.y - 6), c, 4.0, true)


# ------------------------------------------------------------------ dev
## --smoke --night --turns: one press through the screen, any that can be made, and a second at once: meant for the same fighter, it
## must not act for the next.
func check(rnd: RandomNumberGenerator, bad: Array) -> void:
	var t0 := Time.get_ticks_msec()
	while not fresh() or not late.is_empty():
		await get_tree().process_frame
		if not on() or main.state.get("mode") != "battle": return
		if Time.get_ticks_msec() - t0 > 20000:
			bad.append("no bar came up in the fight (%s)" % _view.get("up"))
			return
	var who := up
	var kept := main.busy as bool
	if who == "p" and not kept:
		main._press("target", str(main.live_foes()[0].key))
		if not fresh(): bad.append("choosing a target locked the bar")
	var was: Dictionary = main.state
	var any := func() -> String:
		var can: Array = _view.get("moves", []).filter(func(m): return m.can)
		return armed if armed != "" else ("strike" if who == "p" or can.is_empty() else str(can[rnd.randi() % can.size()].id))
	var twice := func(id: String) -> void:
		if who == "p":
			main._tile_press("act", "strike")
		else:
			tile(id)
			if armed != "": tile(armed)
	var first: String = any.call()
	var back := {}   # a foe whose turn passes unplayed, as the one who gathers a great blow: the one who waits for it is up again at once
	var gathers = null
	if not _came_back and not kept and who != "p" and _move("wait").get("can", false):
		_came_back = true
		first = "wait"
		var rules = load("res://game/game_turns.gd")
		back = rules.fighter(str(main.live_foes()[0].key))
		gathers = back.get("charging")
		back["charging"] = true
		var d: Dictionary = rules._rnd(load("res://game/game_data.gd").S.run)
		d.ord = [rules._next(d), rules._turn(back, "foe").merged({"again": true})]
	twice.call(first)
	if not back.is_empty():
		back["charging"] = gathers
		if up != who or not _idle: bad.append("the one who waited was not up again at once (%s, %s)" % [who, up])
	if kept:
		if late.size() != 1: bad.append("an early press was not kept (%s, %d)" % [who, late.size()])
	elif is_same(main.state, was):
		bad.append("a press did nothing (%s)" % who)
	var next_: Dictionary = main.state
	OS.delay_msec(LOCK + 50)   # a slow PC: the press before took longer than the lock, and the next bar has not been drawn yet
	twice.call(any.call() if back.is_empty() else "strike")
	if late.size() > (1 if kept else 0) or not is_same(main.state, next_):
		bad.append("a second press acted for the next fighter (after %s: %s)" % [who, first])
	if not kept and not is_same(main.state, was) and main.state.get("mode") == "battle" and main.state.turns.up != load("res://game/game_turns.gd").up():
		bad.append("the screen and the rules differ about whose turn it is")
	await get_tree().process_frame
