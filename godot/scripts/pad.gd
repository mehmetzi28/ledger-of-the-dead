extends Node
## The controller. Nothing on the screens knows about it: it looks at what main.gd has drawn, keeps one thing chosen
## (a button, a slider, a fighter, a place on the map) with a gold frame round it, and presses it as a click would.
## The stick or the cross jumps to the next thing that way; the right stick turns the view and scrolls the page.
## It wakes at the first press of a controller and steps back at the first move of the mouse or press of a key.

const Gothic = preload("res://scripts/gothic.gd")
const OWN := 77            # the device on the pointer moves made here, to tell them from the player's mouse
const FIRST := 360         # a stick held over: the second step comes after this many ms,
const NEXT := 125          # and one more each time this many have passed
const LETTERS := {"xbox": {"A": "A", "B": "B", "X": "X", "Y": "Y", "LB": "LB", "RB": "RB", "LT": "LT", "RT": "RT", "LS": "L", "RS": "R"},
	"ps": {"LB": "L1", "RB": "R1", "LT": "L2", "RT": "R2", "LS": "L", "RS": "R"},   # its four are shapes
	"nin": {"A": "B", "B": "A", "X": "Y", "Y": "X", "LB": "L", "RB": "R", "LT": "ZL", "RT": "ZR", "LS": "L", "RS": "R"}}

static var on := false          # a controller is what the player holds now
static var brand := "xbox"      # whose letters its buttons wear

var main: Node
var sel = null                  # the chosen Control or Node3D (untyped: it may be freed)
var look := false               # what only has something to say can be chosen too
var keyboard: Control           # the letters on the screen, while something is typed

var _ink: Control
var _who := ""                  # the press the chosen one makes, to find it again when the page is drawn anew
var _rect := Rect2()            # where it is or last was
var _shown := Rect2()           # the frame on its way there
var _hovered = null
var _point := Vector2(-99, -99)
var _scope: Node
var _start := true              # begin at the place this screen is for, not where the last one was left
var _lost := 0                  # frames since the chosen one went away
var _axes := {}
var _cross := Vector2.ZERO
var _way := Vector2.ZERO
var _again := 0
var _trig := {}
var _away := false              # another window is in front: its presses are not ours
var _told := false
var _ticks := 0


func _init(m: Node) -> void:
	main = m


func _ready() -> void:
	var layer := CanvasLayer.new()
	layer.layer = 5
	add_child(layer)
	_ink = Control.new()
	_ink.set_anchors_preset(Control.PRESET_FULL_RECT)
	_ink.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_ink.draw.connect(_draw)
	layer.add_child(_ink)
	_ticks = Time.get_ticks_msec()
	Input.joy_connection_changed.connect(func(_d, there):
		if not there and Input.get_connected_joypads().is_empty():
			wake(false))


func _exit_tree() -> void:
	on = false


func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		_away = true
		_let_go()
	elif what == NOTIFICATION_APPLICATION_FOCUS_IN:
		_away = false


func _let_go() -> void:
	_axes.clear()
	_trig.clear()
	_cross = Vector2.ZERO
	_way = Vector2.ZERO


# ------------------------------------------------------------------ controller or mouse and keys
func wake(yes: bool, device := 0) -> void:
	if yes:
		var b: String = main.opts.get("padbrand", brand_of(Input.get_joy_name(device)))
		if on and b == brand:
			return
		brand = b
	elif not on:
		return
	on = yes
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN if yes else Input.MOUSE_MODE_VISIBLE
	for n in get_tree().get_nodes_in_group("keycap"):
		n.visible = not yes
	for n in get_tree().get_nodes_in_group("padcap"):
		n.visible = yes
	for b in get_tree().get_nodes_in_group("keyed"):
		_word(b)
	var todo: Array = [main._ui]   # the keys painted on tiles and tabs
	while not todo.is_empty():
		var n: Node = todo.pop_back()
		if n is CanvasItem and n.visible:
			n.queue_redraw()
			todo.append_array(n.get_children())
	if yes:
		_start = true
		sel = null
		if not _told:
			_told = true
			main._say(main.T("Controller found. Options lists what its buttons do."))
	else:
		_leave_hover()
		sel = null
		look = false
		_let_go()
		if keyboard:
			_type_end(false)
	_ink.queue_redraw()


static func brand_of(nm: String) -> String:
	var n := nm.to_lower()
	if n == "wireless controller":
		return "ps"
	for w in ["dualsense", "dualshock", "sony", "playstation", "ps3", "ps4", "ps5"]:
		if n.contains(w):
			return "ps"
	for w in ["nintendo", "switch", "joy-con", "joycon"]:
		if n.contains(w):
			return "nin"
	return "xbox"


## A label that only names a key: gone while a controller is held.
static func keycap(c: Control) -> Control:
	c.add_to_group("keycap")
	c.visible = not on
	return c


## A button whose words end in its key: "Close  (Esc)"; with a controller the words stand alone, with sign on the corner.
static func keyed(b: Button, txt: String, key: String, sign_ := "") -> Button:
	b.set_meta("words", [txt, key])
	b.set_meta("pad", sign_)
	b.add_to_group("keyed")
	_word(b)
	return b


static func _word(b: Button) -> void:
	var w: Array = b.get_meta("words")
	b.text = w[0] if on or w[1] == "" else "%s  (%s)" % w


# ------------------------------------------------------------------ what comes in
func _input(e: InputEvent) -> void:
	if e.device == OWN and e is InputEventMouse:
		return
	if e is InputEventMouseMotion:
		if on and e.relative.length() > 3.0:
			wake(false)
		return
	if (e is InputEventMouseButton or e is InputEventKey) and e.is_pressed():
		wake(false)
		return
	if not (e is InputEventJoypadButton or e is InputEventJoypadMotion):
		return
	get_viewport().set_input_as_handled()   # Godot's own focus must not move as well
	if _away:
		return
	if e is InputEventJoypadMotion:
		_axes[e.axis] = e.axis_value
		if absf(e.axis_value) > 0.5:
			wake(true, e.device)
		if on and e.axis in [JOY_AXIS_TRIGGER_LEFT, JOY_AXIS_TRIGGER_RIGHT]:
			var was: bool = _trig.get(e.axis, false)
			_trig[e.axis] = e.axis_value > (0.3 if was else 0.5)
			if _trig[e.axis] and not was:
				_shoulder(-1 if e.axis == JOY_AXIS_TRIGGER_LEFT else 1, true)
		return
	var d := {JOY_BUTTON_DPAD_LEFT: Vector2.LEFT, JOY_BUTTON_DPAD_RIGHT: Vector2.RIGHT, JOY_BUTTON_DPAD_UP: Vector2.UP, JOY_BUTTON_DPAD_DOWN: Vector2.DOWN}
	if d.has(e.button_index):
		_cross += d[e.button_index] if e.pressed else -d[e.button_index]
		_cross = _cross.clamp(-Vector2.ONE, Vector2.ONE)
	if not e.pressed:
		return
	var slept := not on
	wake(true, e.device)
	if main.arena.intro_on:   # a boss comes in: any button skips to the fight
		main.arena.skip_intro()
		return
	if slept and not d.has(e.button_index) and e.button_index != JOY_BUTTON_START:
		return   # the first press only takes the controller up: nothing was chosen yet
	press(e.button_index)


func press(b: int) -> void:
	match b:
		JOY_BUTTON_A: _choose()
		JOY_BUTTON_B: _back()
		JOY_BUTTON_X: _main()
		JOY_BUTTON_Y: _other()
		JOY_BUTTON_LEFT_SHOULDER: _shoulder(-1, false)
		JOY_BUTTON_RIGHT_SHOULDER: _shoulder(1, false)
		JOY_BUTTON_START:
			if keyboard:
				_type_end(true)
			elif not _over_all():
				main._show_options()
		JOY_BUTTON_BACK:
			look = not look
			main._say(main.T("Looking: signs that explain themselves can be chosen too." if look else "Looking: off."))
		JOY_BUTTON_LEFT_STICK: _zoom(0)
		JOY_BUTTON_RIGHT_STICK:
			if main._turned_place() != null:
				main._turned_place().turn_home()


func _process(_dt: float) -> void:
	var now := Time.get_ticks_msec()   # real time: a blow slows the engine's
	var dt := minf((now - _ticks) / 1000.0, 0.1)
	_ticks = now
	if not on:
		return
	_keep()
	var s := Vector2(_axes.get(JOY_AXIS_LEFT_X, 0.0), _axes.get(JOY_AXIS_LEFT_Y, 0.0))
	var way := _cross.normalized() if _cross != Vector2.ZERO else (s.normalized() if s.length() > (0.4 if _way != Vector2.ZERO else 0.55) else Vector2.ZERO)
	if way == Vector2.ZERO:
		_way = way
	elif _way == Vector2.ZERO or (_way.dot(way) < 0.6 and now > _again - NEXT):
		_way = way
		_again = now + FIRST
		go(way)
	elif now >= _again:
		_again = now + NEXT
		go(way)
	var r := Vector2(_axes.get(JOY_AXIS_RIGHT_X, 0.0), _axes.get(JOY_AXIS_RIGHT_Y, 0.0))
	if r.length() > 0.2:
		_right(r * (r.length() - 0.2) / 0.8, dt)
	_shown = Rect2(_shown.position.lerp(_rect.position, 1.0 - exp(-dt * 26.0)), _shown.size.lerp(_rect.size, 1.0 - exp(-dt * 26.0)))
	_ink.queue_redraw()


## The right stick: across turns the view; up and down scrolls the page the chosen thing is on, or tilts the view.
func _right(r: Vector2, dt: float) -> void:
	var sc := _page_of()
	if sc != null and absf(r.y) > absf(r.x):
		main._scroll_gen += 1
		sc.scroll_vertical += int(signf(r.y) * ceilf(absf(r.y) * 1300.0 * dt))
		return
	if _over_all() or main.state.is_empty() or main._turned_place() == null:
		return
	if sc != null:
		r.y = 0.0
	main._turned_place().turn_by(Vector2(r.x * 380.0, r.y * 300.0) * dt)


func _page_of() -> ScrollContainer:   # what the right stick scrolls, if it has anywhere to go
	var sc := scroller(sel) if _good(sel) and sel is Control else null
	if sc == null and not _over_all() and main._sheet.visible and not (_good(sel) and sel is Node3D):
		sc = main._sheet_box.get_parent()
	if sc == null or sc.get_v_scroll_bar().max_value <= sc.size.y + 1.0:
		return null
	return sc


static func scroller(c: Node) -> ScrollContainer:
	var n := c.get_parent()
	while n != null and not n is ScrollContainer:
		n = n.get_parent()
	return n


# ------------------------------------------------------------------ what there is to choose
func _over_all() -> bool:   # something lies over the whole screen
	return keyboard != null or _opts() != null or main._guide.covering() or _pick() != null


func _opts() -> Control:
	return main._opts_layer if main._opts_layer != null and is_instance_valid(main._opts_layer) and not main._opts_layer.is_queued_for_deletion() else null


func _pick() -> Control:   # the page to pick who goes down tonight
	for c in main._ui.get_children():
		if c.get_script() == main.NightPick and not c.is_queued_for_deletion():
			return c
	return null


## The part of the screen that takes presses now: whatever lies on top of the rest.
func scope() -> Node:
	if keyboard:
		return keyboard
	if _opts():
		return _opts()
	if main._guide.covering():
		return main._guide._intro
	if _pick():
		return _pick()
	if main._ending != null:
		return main._ending._ui
	if main._night != null and main.state.get("mode") == "night" and main._night.hud._end != null:
		return main._night.hud._end
	if main._tray_open != "" and main._trays.has(main._tray_open):
		return main._trays[main._tray_open]
	return main._ui


static func _good(n) -> bool:
	return n != null and is_instance_valid(n) and n.is_inside_tree() and not n.is_queued_for_deletion() and n.is_visible_in_tree()


func _takes(c: Control) -> bool:
	if c.mouse_filter == Control.MOUSE_FILTER_IGNORE or c.size.x < 6 or c.size.y < 6:
		return false
	if c is BaseButton or c is Slider or c is LineEdit:
		return true
	if c.mouse_default_cursor_shape == Control.CURSOR_POINTING_HAND and not c.gui_input.get_connections().is_empty():
		return true
	return look and c.tooltip_text != ""


## Everything that can be chosen now: [node, where it is on the screen, the scroll it lies in or null].
func all() -> Array:
	var out := []
	var top := scope()
	var screen := Rect2(Vector2.ZERO, main._ui.size)
	var todo: Array = [[top, null]]
	while not todo.is_empty():
		var t: Array = todo.pop_back()
		var n: Node = t[0]
		if n is CanvasItem and (not n.visible or n.is_queued_for_deletion()):
			continue
		if n is Control and _takes(n):
			var r: Rect2 = n.get_global_rect()
			if t[1] != null or screen.has_point(r.get_center()):
				out.append([n, r, t[1]])
		for c in n.get_children():
			if not c is Window:
				todo.append([c, n if n is ScrollContainer else t[1]])
	if top == main._ui:
		out.append_array(_field())
	return out


## The fighters of a fight and the places of the two maps, where no panel lies over them.
func _field() -> Array:
	var out := []
	var mode := str(main.state.get("mode", ""))
	var things := []
	if mode == "battle":
		for k in main.arena.figures:
			var f = main.arena.figures[k]
			if _good(f) and not f.down:
				things.append([f, f._height])
	elif mode in ["town", "siege"] and main.arena.world.visible:
		for n in get_tree().get_nodes_in_group("picked"):
			if _good(n):
				things.append([n, float(n.get_meta("pick")[2])])
	var walls := [main._sheet, main._rail_panel, main._top, main._hero_box.get_parent(), main._log_panel, main._acts_panel, main._guide._card]
	walls = walls.filter(func(w): return w != null and is_instance_valid(w) and w.is_visible_in_tree() and w.mouse_filter != Control.MOUSE_FILTER_IGNORE).map(func(w): return w.get_global_rect())
	var screen := Rect2(Vector2.ZERO, main._ui.size)
	for t in things:
		var r := _rect3(t[0], t[1])
		if r.size.y > 0.0 and screen.has_point(r.get_center()) and not walls.any(func(w): return w.has_point(r.get_center())):
			out.append([t[0], r, null])
	return out


func _rect3(n: Node3D, h: float) -> Rect2:
	var cam: Camera3D = main.arena.cam
	var a := n.global_position
	if cam.is_position_behind(a):
		return Rect2()
	var foot := cam.unproject_position(a)
	var head := cam.unproject_position(a + Vector3(0, h, 0))
	var tall := maxf(foot.distance_to(head), 24.0)
	return Rect2(foot.x - tall * 0.4, minf(foot.y, head.y), tall * 0.8, tall).grow(6)


func _where_is(n) -> Rect2:
	if n is Control:
		return n.get_global_rect()
	return _rect3(n, n._height if n.has_method("face") else float(n.get_meta("pick", [0, 0, 1.0])[2]))


static func name_of(n: Node) -> String:
	if n.has_meta("ak"):
		return "ak " + str(n.get_meta("ak"))
	if n.has_meta("pick"):
		return "at " + str(n.get_meta("pick").slice(0, 2))
	if n.has_meta("fold"):
		return "fold " + str(n.get_meta("fold"))
	if n.has_meta("who"):
		return "who " + str(n.get_meta("who"))
	if n is Button and n.text != "":
		return "b " + n.text
	if n is Node3D:
		return "f " + str(n.get("key"))
	return ""


# ------------------------------------------------------------------ keeping one chosen
func fresh_start() -> void:   # another page was asked for: begin at its own place
	_start = true
	sel = null
	_lost = 0


## R116: one of your dead is up: its target is what is chosen; you are: the bar again.
func turn_of(k: String) -> void:
	if not on:
		return
	var f = main.arena.figures.get(main._turns.target_of(main._turns.shown_move()))
	if k == "p" or f == null:
		fresh_start()
	else:
		choose(f, false)


func _keep() -> void:
	var top := scope()
	if top != _scope:   # something opened over the page, or closed again
		if top != main._ui:
			fresh_start()
		else:
			sel = null
			_lost = 0
		_scope = top
	if _good(sel) and (sel is Node3D or top == sel or top.is_ancestor_of(sel)) and not (sel is Control and sel.size.x < 6):
		_lost = 0
		_rect = _where_is(sel)
		if sel is Control and sel == _hovered and _rect.size.y > 0.0 and _aim(_rect).distance_to(_point) > 2.0:
			_hover(sel)
		return
	if main.busy and top == main._ui and not main.state.is_empty():
		_leave_hover()
		return   # the turn is played out: the bar comes back after it
	_lost += 1
	if _lost < 3 or (_lost > 12 and _lost % 6 != 0):
		return
	var pool := all().filter(func(c): return _seen(c))
	if pool.is_empty():
		_leave_hover()
		sel = null
		return
	var best = null
	if _start:
		best = _first(pool)
		if best == null and _lost < 12:   # its last blocks may still be on their way
			return
	elif _who != "":
		var same := pool.filter(func(c): return name_of(c[0]) == _who)
		best = _nearest(same)
		if best == null and _lost < 12:
			return
	if best == null:
		best = _nearest(pool)
	_start = false
	choose(best[0], false)


func _seen(c: Array) -> bool:   # not scrolled out of sight
	return c[2] == null or c[2].get_global_rect().grow(2).has_point(c[1].get_center())


func _nearest(pool: Array):
	var best = null
	var at := _rect.get_center() if _rect.size != Vector2.ZERO else Vector2.ZERO
	for c in pool:
		if best == null or c[1].get_center().distance_to(at) < best[1].get_center().distance_to(at):
			best = c
	return best


## Where a screen is begun: at what it is for.
func _first(pool: Array):
	var by := func(n): return pool.filter(func(c): return c[0] == n)[0] if n != null and pool.any(func(c): return c[0] == n) else null
	var live := pool.filter(func(c): return not (c[0] is BaseButton and c[0].disabled))
	live.sort_custom(func(p, q): return p[1].position.y < q[1].position.y - 4 or (absf(p[1].position.y - q[1].position.y) <= 4 and p[1].position.x < q[1].position.x))
	var top := scope()
	if top == _opts():
		var tabs := live.filter(func(c): return c[0].has_meta("padtab"))
		var under := live.filter(func(c): return tabs.is_empty() or c[1].position.y > tabs[0][1].end.y)
		return under[0] if not under.is_empty() else (tabs[0] if not tabs.is_empty() else null)
	if top != main._ui:
		return live[0] if not live.is_empty() else null
	var mode := str(main.state.get("mode", ""))
	if mode == "":
		var on_title := live.filter(func(c): return main._title != null and main._title.is_ancestor_of(c[0]))
		return on_title[0] if not on_title.is_empty() else null
	if mode == "battle":
		return by.call(main._hot.get("1"))
	if mode == "night":
		var h = main._night.hud
		for r in h._rows.map(func(x): return x[0]) + h._exits.values():
			if by.call(r) != null and not r.disabled:
				return by.call(r)
		return null
	var b = by.call(main.second_btn() if mode == "raise" else null)
	if b == null:
		b = by.call(main.main_btn())
	if b != null:
		return b
	var page := live.filter(func(c): return main._sheet.is_ancestor_of(c[0]))
	var tab_end := 0.0
	for c in page:
		if str(c[0].get_meta("ak", "")).begins_with("tab:") and c[1].position.y < main._sheet.global_position.y + 260.0:
			tab_end = maxf(tab_end, c[1].end.y)
	var body := page.filter(func(c): return c[1].position.y >= tab_end)
	return body[0] if not body.is_empty() else null


func choose(n, moved := true) -> void:
	_leave_hover()
	var jump: bool = _rect.size == Vector2.ZERO or not moved
	sel = n
	_who = name_of(n)
	if n is Control:
		var sc := scroller(n)
		while sc != null:   # it may lie in a scroll within the page's own
			if moved:
				main._scroll_gen += 1
				_show_in(sc, n)
			sc = scroller(sc)
	_rect = _where_is(n)
	if jump:
		_shown = _rect.grow(10)
	_hover(n)


func _show_in(sc: ScrollContainer, c: Control) -> void:   # with a little of what comes next
	var v := sc.get_global_rect()
	var r := c.get_global_rect()
	var room := minf(70.0, maxf(0.0, (v.size.y - r.size.y) / 2.0))
	if r.position.y - room < v.position.y:
		sc.scroll_vertical += int(r.position.y - room - v.position.y)
	elif r.end.y + room > v.end.y:
		sc.scroll_vertical += int(ceilf(r.end.y + room - v.end.y))


# ------------------------------------------------------------------ from one to the next
func go(way: Vector2) -> void:
	if main._night != null and main.state.get("mode") == "night" and main._night.place.walking:
		return
	if not _good(sel):
		return
	if main._turns.mine():   # among those the move can reach
		var can: Array = main._turns.shown_move().get("reach", [])
		var there = next(sel, way, _field().filter(func(c): return can.has(c[0].key)))
		if there != null:
			main._turns.aim_at(there.key)
			choose(there)
		return
	if sel is Slider and absf(way.x) > absf(way.y):
		sel.value += sel.step * signf(way.x)
		return
	var to = next(sel, way, all())
	if to != null:
		choose(to)


## The next thing that way from one of pool, or null. Straight ahead and near wins; what lies aside costs more.
func next(from, way: Vector2, pool: Array):
	var here: Rect2 = _where_is(from)
	var home: ScrollContainer = scroller(from) if from is Control else null
	var d := Vector2(signf(way.x), 0) if absf(way.x) > absf(way.y) else Vector2(0, signf(way.y))
	if home != null and d.y != 0 and pool.any(func(c): return c[2] != home):   # up and down a page to its end, before leaving it for what lies over or under its frame
		var in_it = next(from, way, pool.filter(func(c): return c[2] == home))
		if in_it != null:
			return in_it
	var best = null
	var least := INF
	for c in pool:
		if c[0] == from or (c[0] is Control and from is Control and (c[0].is_ancestor_of(from) or from.is_ancestor_of(c[0]))):
			continue
		if c[2] != home and not _seen(c):
			continue
		var r: Rect2 = c[1]
		var off := r.get_center() - here.get_center()
		var cost := INF
		if from is Node3D and c[0] is Node3D:   # on the field any direction is as good as another
			var along := off.dot(way)
			if along < 4.0 or along < off.length() * 0.42:
				continue
			cost = along + 2.2 * absf(off.dot(way.orthogonal()))
		else:
			var ahead := off.dot(d)
			if ahead < 4.0:
				continue
			var gap := 0.0   # from edge to edge
			var aside := 0.0
			if d.x != 0:
				gap = (r.position.x - here.end.x) if d.x > 0 else (here.position.x - r.end.x)
				aside = maxf(0.0, maxf(r.position.y - here.end.y, here.position.y - r.end.y))
			else:
				gap = (r.position.y - here.end.y) if d.y > 0 else (here.position.y - r.end.y)
				aside = maxf(0.0, maxf(r.position.x - here.end.x, here.position.x - r.end.x))
			if gap < -0.5 * minf(absf(here.size.dot(d)), absf(r.size.dot(d))):
				continue   # beside it, not ahead
			cost = maxf(gap, 0.0) + 2.5 * aside + 0.15 * absf(off.dot(Vector2(d.y, d.x)))
			if d.x != 0 and aside > 0.0:
				cost += 60.0   # another row is not to the side
			if c[2] != home:
				cost += 40.0   # stay on the page while it has more
		if cost < least:
			least = cost
			best = c[0]
	return best


# ------------------------------------------------------------------ the pointer goes along, so cards and words open as under a mouse
func _aim(r: Rect2) -> Vector2:
	return Vector2(r.get_center().x, r.end.y - minf(5.0, r.size.y * 0.3))   # low, so its words hang under it


func _hover(n) -> void:
	_hovered = n
	if n is Node3D:
		_move(Vector2(-99, -99))
		if n.has_method("hover"):
			n.hover(true)
		return
	_move(_aim(n.get_global_rect()))


func _leave_hover() -> void:
	if _good(_hovered) and _hovered is Node3D and _hovered.has_method("hover"):
		_hovered.hover(false)
	elif _hovered != null:
		_move(Vector2(-99, -99))
	_hovered = null


func _move(p: Vector2) -> void:
	var e := InputEventMouseMotion.new()
	e.device = OWN
	e.position = p
	e.global_position = p
	e.relative = p - _point
	_point = p
	get_viewport().push_input(e, true)


# ------------------------------------------------------------------ the buttons
func _choose() -> void:
	if _walking():
		return
	if main._turns.mine():
		main._turns.tile("strike")
		return
	if not _good(sel) or (sel is Control and not scope().is_ancestor_of(sel)):
		return
	press_on(sel)


func press_on(n) -> void:
	if n is Node3D:
		if n.has_meta("pick"):
			main.arena.world.picked.emit(n.get_meta("pick")[0], n.get_meta("pick")[1])   # as a click: on a siege night it guards
		else:
			main._on_unit(n.key)
	elif n is OptionButton:   # its list would open in a window of its own: go through it here
		if n.item_count > 0:
			n.select((n.selected + 1) % n.item_count)
			n.item_selected.emit(n.selected)
	elif n is BaseButton:
		if n.disabled:
			return
		if n.toggle_mode:
			n.button_pressed = true if n.button_group != null else not n.button_pressed
		n.pressed.emit()
	elif n is LineEdit:
		type_in(n)
	elif not n is Slider:
		var e := InputEventMouseButton.new()
		e.device = OWN
		e.button_index = MOUSE_BUTTON_LEFT
		e.pressed = true
		n.gui_input.emit(e)


func _walking() -> bool:   # any press hurries a walk
	if main._night == null or main.state.get("mode") != "night" or _over_all() or not main._night.place.walking:
		return false
	main._night.place.hurry = true
	return true


func _back() -> void:
	if _walking():
		return
	if look:
		look = false
	if keyboard:
		_type_end(false)
	elif _opts():
		main._close_options()
	elif main._guide.covering():
		return
	elif _pick():
		_pick().close()
	elif main._ending != null:
		return
	elif main._tray_open != "":
		main._open_tray("")
	elif main._turns.mine():
		if not main._turns.cancel():
			main._turns.tile("wait")
	elif main.state.get("mode") == "night" and main._night != null:
		main._night.hud.close_card()
	elif main.state.get("screens") is Dictionary and (main.state.screens.has("board") or main.state.screens.has("dnboard")):
		_enter()   # what lies over the page is put away
	elif tip_btn() != null:
		tip_btn().pressed.emit()


func tip_btn() -> Button:   # the guide's card has been read
	var c = main._guide._card
	if main._guide.shown.begins_with("tip:") and _good(c):
		for b in c.find_children("*", "Button", true, false):
			return b
	return null


func _enter() -> void:
	var e := InputEventKey.new()
	e.keycode = KEY_ENTER
	e.pressed = true
	main._page_key(e)


## X: what the screen is for.
func _main() -> void:
	if _walking():
		return
	if keyboard:
		_type_key("back")
	elif main._turns.mine():
		main._turns.tile("role")
	elif _opts() or main._guide.covering() or main.busy:
		return
	elif _pick():
		_pick().go()
	elif main._ending != null:
		if main._ending._next.is_valid():
			main._ending._next.call()
	elif main.state.get("mode") == "night":
		if main._night != null:
			main._night.hud.press_only()
	elif main.state.get("mode") == "battle":
		_hot("1")
	elif not main.state.is_empty():
		_enter()


## Y: the second thing: Soul Siphon in a fight, raise the dead, cover the lantern, try again.
func _other() -> void:
	if _walking():
		return
	if keyboard:
		_type_key(" ")
	elif main._turns.mine():
		main._turns.tile("elder")
	elif _over_all() or main.busy or main._ending != null:
		return
	elif main.state.get("mode") == "night":
		if main._night != null and main._night.hud._end == null:
			main._night.cover()
	elif main.state.get("mode") == "battle":
		_hot("2")
	elif main.second_btn() != null:
		main.second_btn().pressed.emit()


func _hot(k: String) -> void:
	var b = main._hot.get(k)
	if _good(b) and not b.disabled:
		b.pressed.emit()


## The shoulders: the ten pages, the tabs of Options, the next target. The triggers: the parts of a page, or nearer and further.
func _shoulder(by: int, trigger: bool) -> void:
	if keyboard or main._guide.covering() or _pick() or main.arena.intro_on:
		return
	if _opts():
		if not trigger:
			var tabs: Array = _opts().find_children("*", "Button", true, false).filter(func(b): return b.has_meta("padtab"))
			var at: int = main.OPTS_TABS.find(main._opts_tab)
			tabs[posmod(at + by, tabs.size())].pressed.emit()
			fresh_start()
		return
	var mode := str(main.state.get("mode", ""))
	if main._ending != null or mode == "":
		return
	if mode in ["battle", "night"] and trigger:
		_zoom(by)
	elif mode == "battle" and not main.busy:
		if main._turns.mine():
			main._turns.next(by)
			turn_of(main._turns.up)
		else:
			main.next_target(by)
	elif mode == "town" and not main.busy:
		var scr = main.state.get("screens")
		var tabs: Array = main.page_tabs("hsubs" if trigger else "homes") if scr is Dictionary else []
		var at := -1
		for i in tabs.size():
			if tabs[i].get("sel", false):
				at = i
		for i in range(1, tabs.size()):
			var t: Dictionary = tabs[posmod(at + by * i, tabs.size())]
			if bool(t.get("on", true)):
				main._press("tab", t.k)
				fresh_start()
				return


func _zoom(by: int) -> void:   # 0: nearer, and at the nearest back again
	if _over_all() or main._ending != null or main.state.is_empty():
		return
	var night: bool = main.state.get("mode") == "night" and main._night != null
	var z: float = main._night.place.zoom if night else main.arena._zoom
	var f := 0.85 if by > 0 else 1.18
	if by == 0:
		f = 0.78 if z > 0.68 else 1.0 / z
	if night:
		main._night.wheel(f)
	else:
		main.arena.zoom_by(f)


# ------------------------------------------------------------------ letters, for whoever has no keys at hand
const ROWS := ["1234567890", "qwertyuiop", "asdfghjkl-", "zxcvbnm.,'"]
const ROWS_TR := ["1234567890", "qwertyuıopğü", "asdfghjklşi", "zxcvbnmöç.-'"]
var _into: LineEdit
var _typed := ""
var _line: Label
var _big := false

func type_in(le: LineEdit) -> void:
	_into = le
	_typed = le.text
	_big = _typed == ""
	keyboard = Control.new()
	keyboard.set_anchors_preset(Control.PRESET_FULL_RECT)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.6)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	keyboard.add_child(dim)
	var mid := CenterContainer.new()
	mid.set_anchors_preset(Control.PRESET_FULL_RECT)
	keyboard.add_child(mid)
	var p := PanelContainer.new()
	mid.add_child(p)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	p.add_child(v)
	if le.placeholder_text != "":
		var ph := Label.new()
		ph.text = le.placeholder_text
		ph.add_theme_font_size_override("font_size", Gothic.TEXT)
		ph.add_theme_color_override("font_color", Gothic.DIM)
		v.add_child(ph)
	_line = Label.new()
	_line.custom_minimum_size = Vector2(620, 34)
	_line.clip_text = true
	_line.add_theme_font_size_override("font_size", Gothic.HEAD)
	_line.add_theme_color_override("font_color", Gothic.GOLD)
	v.add_child(_line)
	for r in ROWS_TR if main._lg() == "tr" else ROWS:
		var h := HBoxContainer.new()
		h.add_theme_constant_override("separation", 5)
		v.add_child(h)
		for ch in r:
			h.add_child(_key(ch, ch))
	var foot := HBoxContainer.new()
	foot.add_theme_constant_override("separation", 5)
	v.add_child(foot)
	for k in [["big", "Capitals", ""], [" ", "Space", "Y"], ["back", "Delete", "X"], ["paste", "Paste", ""], ["done", "Done", "START"]]:
		foot.add_child(_key(k[0], main.T(k[1]), k[2]))
	main._ui.add_child(keyboard)
	_type_show()


func _key(k: String, txt: String, sign_ := "") -> Button:
	var b := Button.new()
	b.text = txt
	b.focus_mode = Control.FOCUS_NONE
	b.language = "en"   # the letter as it is
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.custom_minimum_size = Vector2(54, 46)
	b.set_meta("letter", k)
	if sign_ != "":
		keyed(b, txt, "", sign_)
	b.pressed.connect(func(): _type_key(k))
	return b


func _type_key(k: String) -> void:
	match k:
		"big": _big = not _big
		"back": _typed = _typed.left(-1)
		"done":
			_type_end(true)
			return
		"paste": _typed += DisplayServer.clipboard_get().strip_edges()
		_:
			_typed += _capital(k) if _big else k
			_big = _big and k == _capital(k)   # a figure keeps the capital waiting
	if _good(_into) and _into.max_length > 0:
		_typed = _typed.left(_into.max_length)
	_type_show()


func _capital(ch: String) -> String:
	return "İ" if ch == "i" and main._lg() == "tr" else ("I" if ch == "ı" else ch.to_upper())


func _type_show() -> void:
	_line.text = _typed + "_"
	for b in keyboard.find_children("*", "Button", true, false):
		var k := str(b.get_meta("letter"))
		if k.length() == 1 and k != " ":
			b.text = _capital(k) if _big else k


func _type_end(keep: bool) -> void:
	keyboard.queue_free()
	keyboard = null
	if keep and _good(_into):
		_into.text = _typed
		_into.text_changed.emit(_typed)
		_into.text_submitted.emit(_typed)
	_into = null


# ------------------------------------------------------------------ what is drawn: the frame, and the signs of the buttons
func _draw() -> void:
	if not on or main.arena.intro_on:
		return
	var top := scope()
	if _good(sel) and _rect.size.y > 0.0:
		var sc := scroller(sel) if sel is Control else null
		if sc == null or sc.get_global_rect().grow(6).intersects(_rect):
			var beat := 0.75 + 0.25 * sin(Time.get_ticks_msec() / 260.0)
			var sb := StyleBoxFlat.new()
			sb.draw_center = false
			sb.border_color = Color(Color("fff3cf"), beat)
			sb.set_border_width_all(3)
			sb.set_corner_radius_all(6)
			sb.shadow_color = Color(Gothic.GOLD, 0.3 * beat)
			sb.shadow_size = 9
			_ink.draw_style_box(sb, _shown.grow(4))
			if _live(sel):
				_sign("A", _shown.end + Vector2(2, 2))
	for b in get_tree().get_nodes_in_group("keyed"):
		if _good(b) and b.get_meta("pad") != "" and (top == b or top.is_ancestor_of(b)):
			_on(b, b.get_meta("pad"))
	if top == _opts():
		var tabs: Array = top.find_children("*", "Button", true, false).filter(func(x): return x.has_meta("padtab"))
		_ends(tabs, "LB", "RB")
		return
	if top != main._ui:
		return
	match str(main.state.get("mode", "")):
		"battle":
			if main._turns.mine():
				for b in main._all_acts():
					if not b.disabled: _on(b, {"strike": "A", "role": "X", "elder": "Y", "wait": "B"}[str(b.get_meta("ak")).get_slice(":", 1)])
				return
			if main.busy:
				return
			for h in [["1", "X"], ["2", "Y"]]:
				var b = main._hot.get(h[0])
				if _good(b) and not b.disabled and not (_good(main._act) and main._act.get_global_rect().grow(8).has_point(Vector2(b.get_global_rect().end.x, b.get_global_rect().position.y))):   # not over an open card's words
					_on(main._hot[h[0]], h[1])
			var f = main.arena.figures.get(str(main.state.get("target", "")))
			if _good(f) and main.live_foes().size() > 1:
				var r := _rect3(f, f._height)
				_sign("LB", Vector2(r.position.x - 26, r.get_center().y))
				_sign("RB", Vector2(r.end.x + 26, r.get_center().y))
		"town", "raise", "defeat", "siege":
			var m: Button = main.main_btn()
			if m != null:
				_on(m, "X")
			var s: Button = main.second_btn()
			if s != null and s != m:
				_on(s, "Y")
			if main.state.get("mode") == "town" and main.state.get("screens") is Dictionary:
				_ends(_tab_btns("homes"), "LB", "RB")
				_ends(_tab_btns("hsubs"), "LT", "RT")
	if tip_btn() != null and not (main.state.get("screens") is Dictionary and (main.state.screens.has("board") or main.state.screens.has("dnboard"))):
		_on(tip_btn(), "B")


func _live(n) -> bool:   # A does something here
	if n is Node3D:
		return n.has_meta("pick") or (not main.busy and (main._powers.has(n.key) or main.live_foes().any(func(f): return str(f.key) == n.key)))
	return not n is Slider and (n is LineEdit or (n is BaseButton and not n.disabled) or (not n is BaseButton and n.mouse_default_cursor_shape == Control.CURSOR_POINTING_HAND))


func _tab_btns(what: String) -> Array:
	var want: Array = main.page_tabs(what).map(func(t): return "tab:%s" % t.k)
	return main._sheet_box.find_children("*", "Button", true, false).filter(func(b): return want.has(str(b.get_meta("ak", ""))) and _good(b)).slice(0, want.size())


func _ends(row: Array, a: String, b: String) -> void:   # at the two ends of a row of tabs
	if row.size() < 2:
		return
	var r: Rect2 = row[0].get_global_rect()
	for t in row:   # they may stand in two rows
		r = r.merge(t.get_global_rect())
	var sc := scroller(row[0])
	if sc == null or sc.get_global_rect().grow(2).encloses(r):
		_sign(a, r.position)
		_sign(b, Vector2(r.end.x, r.position.y))


func _on(b: Control, sign_: String) -> void:   # on its upper right corner
	var r := b.get_global_rect()
	var sc := scroller(b)
	if sc == null or sc.get_global_rect().grow(2).has_point(r.get_center()):
		_sign(sign_, Vector2(r.end.x + (5 if r.size.y < 34.0 else -4), r.position.y + 2))   # a low button's words reach almost to its edge


func _sign(k: String, at: Vector2) -> void:
	draw_sign(_ink, k, at.clamp(Vector2(20, 16), _ink.size - Vector2(20, 16)))


## A small control with one button's sign on it, for lists.
static func sign_of(ks: Array) -> Control:
	var c := Control.new()
	c.custom_minimum_size = Vector2(40.0 * ks.size(), 30)
	c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	c.draw.connect(func():
		for i in ks.size():
			draw_sign(c, ks[i], Vector2(20.0 + 40.0 * i, 15)))
	return c


static func draw_sign(ci: CanvasItem, k: String, at: Vector2) -> void:
	var face := k in ["A", "B", "X", "Y"]
	var stick := k in ["LS", "RS"]
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("17110d")
	sb.border_color = Gothic.GOLD
	sb.set_border_width_all(2)
	sb.shadow_color = Color(0, 0, 0, 0.6)
	sb.shadow_size = 3
	var half := Vector2(12, 12) if face or stick else Vector2(16, 11)
	sb.set_corner_radius_all(12 if face or stick else 5)
	sb.anti_aliasing = true
	ci.draw_style_box(sb, Rect2(at - half, half * 2.0))
	var c := Color("f3e3c0")
	if k == "START":
		for y in [-4, 0, 4]:
			ci.draw_line(at + Vector2(-6, y), at + Vector2(6, y), c, 2.0)
	elif k == "BACK":
		ci.draw_rect(Rect2(at + Vector2(-6, -5), Vector2(8, 7)), c, false, 1.5)
		ci.draw_rect(Rect2(at + Vector2(-2, -2), Vector2(8, 7)), c, false, 1.5)
	elif k == "PAD":
		ci.draw_rect(Rect2(at + Vector2(-7, -2), Vector2(14, 4)), c)
		ci.draw_rect(Rect2(at + Vector2(-2, -7), Vector2(4, 14)), c)
	elif face and brand == "ps":
		if k == "A":
			ci.draw_line(at + Vector2(-5, -5), at + Vector2(5, 5), c, 2.0, true)
			ci.draw_line(at + Vector2(-5, 5), at + Vector2(5, -5), c, 2.0, true)
		elif k == "B":
			ci.draw_arc(at, 5.5, 0, TAU, 24, c, 2.0, true)
		elif k == "X":
			ci.draw_rect(Rect2(at - Vector2(5, 5), Vector2(10, 10)), c, false, 2.0)
		else:
			ci.draw_polyline(PackedVector2Array([at + Vector2(0, -6), at + Vector2(6, 4), at + Vector2(-6, 4), at + Vector2(0, -6)]), c, 2.0, true)
	else:
		if stick:
			ci.draw_arc(at, 15.0, 0, TAU, 28, Color(Gothic.GOLD, 0.5), 1.5, true)
		var f := Gothic.strong_font()
		ci.draw_string(f, at + Vector2(-20, 5), LETTERS[brand].get(k, k), HORIZONTAL_ALIGNMENT_CENTER, 40, Gothic.NUM, c)
