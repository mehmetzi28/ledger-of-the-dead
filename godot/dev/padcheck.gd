extends RefCounted
## --smoke --pad: the game played by controller events alone, as the engine would send them: the title, a new game's
## welcome, every page of a late save (can everything on it be reached?), the letters, Options, the map, a fight and
## a night (--pad=welcome,pages,options,map,fight,night,ending: only some;
## --pad=storm --seed=S: random presses that never wait). --padshot: a few presses before a picture.

const BTN := {"A": JOY_BUTTON_A, "B": JOY_BUTTON_B, "X": JOY_BUTTON_X, "Y": JOY_BUTTON_Y, "LB": JOY_BUTTON_LEFT_SHOULDER, "RB": JOY_BUTTON_RIGHT_SHOULDER,
	"L": JOY_BUTTON_DPAD_LEFT, "R": JOY_BUTTON_DPAD_RIGHT, "U": JOY_BUTTON_DPAD_UP, "D": JOY_BUTTON_DPAD_DOWN, "START": JOY_BUTTON_START, "BACK": JOY_BUTTON_BACK, "LS": JOY_BUTTON_LEFT_STICK, "RS": JOY_BUTTON_RIGHT_STICK}
const WAYS := [Vector2.LEFT, Vector2.RIGHT, Vector2.UP, Vector2.DOWN]

var m: Node
var pad: Node
var bad := []


func frames(n: int) -> void:
	for i in n:
		await m.get_tree().process_frame


func axis(a: int, v: float) -> void:
	var e := InputEventJoypadMotion.new()
	e.axis = a as JoyAxis
	e.axis_value = v
	m.get_viewport().push_input(e)


func hit(k: String) -> void:
	if k in ["LT", "RT"]:
		for v in [1.0, 0.0]:
			axis(JOY_AXIS_TRIGGER_LEFT if k == "LT" else JOY_AXIS_TRIGGER_RIGHT, v)
			await frames(1)
	else:
		for down in [true, false]:
			var e := InputEventJoypadButton.new()
			e.button_index = BTN[k]
			e.pressed = down
			m.get_viewport().push_input(e)
			await frames(1)
	await settle()


func settle() -> void:
	for i in 3000:
		await frames(1)
		if not m.busy and (m._night == null or not (m._night.busy or m._night.place.walking)):
			break
	await frames(20)


func keys(main: Node, ks: Array) -> void:
	m = main
	pad = m._pad
	for k in ["U"] + ks:   # the first wakes it
		if k == "WAIT":
			await m.get_tree().create_timer(1.0).timeout
		else:
			await hit(k)


## What cannot be reached from the chosen one by single steps, as the player would take them (a step scrolls the page).
func unreached() -> Array:
	var pool: Array = pad.all()
	var seen := {}
	if not pad._good(pad.sel):
		return ["nothing is chosen"]
	var todo := [pad.sel]
	seen[pad.sel] = true
	while not todo.is_empty():
		var at = todo.pop_back()
		for w in WAYS:
			var home = pad.scroller(at) if at is Control else null   # standing on it means it is in sight
			if home != null:
				pad._show_in(home, at)
				await frames(1)
				pool = pad.all()
			var to = pad.next(at, w, pool)
			if to != null and not seen.has(to):
				seen[to] = true
				todo.append(to)
	return pool.filter(func(c): return not seen.has(c[0])).map(func(c): return "%s %s" % [pad.name_of(c[0]), c[1]])


func say(what: String) -> void:
	bad.append(what)
	printerr("SMOKE FAIL: " + what)


func run(main: Node) -> void:
	m = main
	pad = m._pad
	m.speed = 40.0
	m.NightS.Place.rush = 40.0
	Bridge.start()
	m._show_menu()
	await frames(10)
	await title()
	var parts := {"welcome": welcome, "pages": pages, "options": options, "map": map, "fight": fight, "night": night, "ending": ending}
	for k in parts:   # --pad=map,fight: only these
		if bad.is_empty() and (m.opts.pad is bool or str(m.opts.pad).split(",").has(k)):
			await parts[k].call()
	if bad.is_empty() and str(m.opts.pad) == "storm":
		await storm()
	if bad.is_empty():
		mouse()
	if bad.is_empty():
		print("SMOKE OK")
	m._leave(0 if bad.is_empty() else 1)


func title() -> void:
	await hit("D")
	if not m.PadS.on or pad.sel == null or not m._title.is_ancestor_of(pad.sel):
		return say("the controller does not wake on the title")
	var left := await unreached()
	if not left.is_empty():
		say("on the title: %s" % [left])
	print("pad: the title, %d to choose" % pad.all().size())


func welcome() -> void:
	m._new_game()
	await settle()
	if not m._guide.covering():
		return say("no welcome")
	await hit("A")
	if m._guide.covering() or not pad._good(pad.sel):
		say("A does not choose on the welcome")


func pages() -> void:
	await m._load_file("res://tests/fixtures/saves/day101.json")
	await m._set_lang(m._menu_lang)
	await settle()
	if m.state.screens.has("dnboard"):
		var up := await unreached()
		if not up.is_empty():
			say("on the dawn: %s" % [up])
		await hit("X")
		if m.state.screens.has("dnboard"):
			return say("X does not close the dawn")
	var seen := {}
	var n := 0
	for h in m.page_tabs("homes").size():
		for i in maxi(1, m.page_tabs("hsubs").size()):
			if not seen.has(m.state.tab):
				seen[m.state.tab] = true
				var left := await unreached()
				n += pad.all().size()
				if not left.is_empty():
					say("on %s from %s: %s" % [m.state.tab, pad.name_of(pad.sel) if pad._good(pad.sel) else "nothing", left])
			await hit("RT")
		await hit("RB")
	print("pad: %d pages, %d things to choose, all reached: %s" % [seen.size(), n, seen.keys()])
	if seen.size() < 28:
		say("the shoulders open only %d pages" % seen.size())
	# the letters: the Codex' search
	await m._press("tab", "help")
	await settle()
	var box: Array = m._sheet_box.find_children("*", "LineEdit", true, false)
	if box.is_empty():
		await m._press("tab", "codex")
		await settle()
		box = m._sheet_box.find_children("*", "LineEdit", true, false)
	if box.is_empty():
		return say("no search on the Codex")
	pad.choose(box[0])
	await hit("A")
	if pad.keyboard == null:
		return say("A opens no letters")
	var lost := await unreached()
	if not lost.is_empty():
		say("in the letters: %s" % [lost])
	await hit("A")   # "1"
	await hit("X")
	for ch in ["s", "o"]:
		for b in pad.keyboard.find_children("*", "Button", true, false):
			if str(b.get_meta("letter")) == ch:
				pad.choose(b)
		await hit("A")
	if pad._typed != "So":
		say("the letters write %s" % pad._typed)
	await hit("START")
	if pad.keyboard != null or not m._sheet_box.find_children("*", "LineEdit", true, false).any(func(l): return l.text == "So"):
		say("the search did not take the word")


func options() -> void:
	await m._load_file("res://tests/fixtures/saves/day101.json")
	await settle()
	await hit("START")
	if m._opts_layer == null:
		return say("Start does not open Options")
	for t in m.OPTS_TABS:
		var left := await unreached()
		if not left.is_empty():
			say("on Options, %s: %s" % [m._opts_tab, left])
		await hit("RB")
	while m._opts_tab != "Sound":
		await hit("RB")
	var was: float = Sound.master_vol
	pad.choose(m._opts_layer.find_children("*", "HSlider", true, false)[0])
	await hit("L")
	if not pad.sel is Slider or is_equal_approx(Sound.master_vol, was):
		say("the stick does not move a slider")
	await hit("R")
	await hit("B")
	if m._opts_layer != null:
		say("B does not close Options")


func map() -> void:
	await m._load_file("res://tests/fixtures/saves/day101.json")
	await settle()
	await m._press("tab", "vmap")
	pad.fresh_start()
	await settle()
	for i in 12:
		if pad.sel is Node3D:
			break
		await hit("L")
	if not pad.sel is Node3D:
		return say("the stick does not get onto the map")
	var there: int = pad._field().size()
	var to: String = str(pad.sel.get_meta("pick")[1])
	await hit("A")
	if not JSON.stringify(m.state.screens).contains(to):
		say("A does not choose the place %s" % to)
	var yaw: float = m.arena.cam.rotation.y
	axis(JOY_AXIS_RIGHT_X, 1.0)
	await m.get_tree().create_timer(0.3).timeout
	axis(JOY_AXIS_RIGHT_X, 0.0)
	await frames(2)
	if absf(angle_difference(m.arena.cam.rotation.y, yaw)) < 0.05:
		say("the right stick does not turn the map")
	await hit("RS")
	await m.get_tree().create_timer(0.6).timeout
	if absf(angle_difference(m.arena.cam.rotation.y, yaw)) > 0.01:
		say("the right stick's press does not turn it back")
	print("pad: the map, %d places" % there, " ", m._ui.size)


## A press in a fight, as the signs on the bar say: X or Y on your own turn; for one of your dead A strikes, and X or Y is
## tried first now and then, with A for the target. A press that is refused must leave it free to strike.
func blow(i: int) -> void:
	if not m._turns.mine():
		await hit("Y" if i % 5 == 4 else "X")
		return
	for i_ in 3000:   # a press in a new bar's first moment is dropped (LOCK in turns_hud.gd), and this hand is faster than that
		if m._turns.fresh(): break
		await frames(1)
	var who: String = m._turns.up
	var was: Dictionary = m.state
	if i % 3 == 2:
		await hit("Y" if i % 2 else "X")
	if m._turns.mine() and is_same(m.state, was):
		await hit("A")
		if is_same(m.state, was):
			say("A does nothing for %s" % who)


func fight() -> void:
	await m._load_file("res://tests/fixtures/saves/day26.json")
	await settle()
	if m.state.screens.has("dnboard"):
		await hit("B")
	await m._press("tab", "gates")
	pad.fresh_start()
	await settle()
	await hit("X")
	if m.state.mode != "battle":
		return say("X on the gates does not go in (%s)" % m.state.mode)
	var left := await unreached()
	if not left.is_empty():
		say("in a fight: %s" % [left])
	if m.live_foes().size() > 1:
		var was: String = str(m.state.target)
		await hit("RB")
		if str(m.state.target) == was:
			say("RB does not change the target")
		await hit("LB")
		if str(m.state.target) != was:
			say("LB does not go back")
	for i in 30:   # up from the tiles to someone on the field
		if pad.sel is Node3D:
			break
		await hit("U")
	if not pad.sel is Node3D or m._insp == null:
		say("a fighter cannot be chosen from the tiles, or shows no card")
	for f in m._acts.find_children("*", "Button", true, false):
		if f.has_meta("fold"):
			pad.choose(f)
			await hit("A")
			if m._tray_open == "" or not m._trays[m._tray_open].is_ancestor_of(pad.sel):
				say("A does not open the tray %s and go in" % f.get_meta("fold"))
			await hit("B")
			if m._tray_open != "":
				say("B does not shut the tray")
			break
	for i in 200:
		if m.state.mode != "battle":
			break
		await blow(i)
	if m.state.mode not in ["raise", "defeat"]:
		return say("the buttons do not fight to the end (%s, %s is up)" % [m.state.mode, m._turns.up])
	left = await unreached()
	if not left.is_empty():
		say("after a fight: %s" % [left])
	var army: String = JSON.stringify(m.state)
	await hit("Y")
	if JSON.stringify(m.state) == army:
		say("Y raises nobody")
	for i in 300:   # through the run and home
		if m.state.mode == "town":
			break
		if m.state.mode == "battle": await blow(i)
		elif m.state.mode == "raise" and not m.shown_doors().is_empty():   # X leaves the choice to the player
			await hit("X")
			if m.state.mode != "raise":
				return say("X leaves the run where there are doors")
			pad.press_on(m.shown_doors()[0])
			await settle()
		else: await hit(["X", "A"][i % 2])
	if m.state.mode != "town":
		say("no way home (%s)" % m.state.mode)
	print("pad: a run and home")


func night() -> void:
	await m._load_file("res://tests/fixtures/saves/day26.json")
	await settle()
	if m.state.screens.has("dnboard"):
		await hit("B")
	await m._press("nightpick", "1")
	await settle()
	var left := await unreached()
	if not left.is_empty():
		say("who goes tonight: %s" % [left])
	await hit("X")
	if m._night == null:
		return say("X does not go down")
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(m.opts.get("seed", 1))
	var n := 0
	var rooms := {}
	while m._night != null and m._night.rules.over == "" and n < 400 and bad.is_empty():
		n += 1
		if (Sound.current_scene() != "") != (m.state.mode == "battle"):   # the walk has no music, its fights do
			say("in room %d (%s) the music is '%s'" % [m._night.rules.at, m.state.mode, Sound.current_scene()])
			break
		if m.state.mode == "battle":
			await blow(n)
			if n % 6 == 5 and m.state.mode == "battle":
				await m._apply(Bridge.call_cmd({"cmd": "night", "do": "win"}))
				await settle()
			continue
		if not pad._good(pad.sel):
			say("nothing is chosen in room %d" % m._night.rules.at)
			break
		if not rooms.has(m._night.rules.at):
			rooms[m._night.rules.at] = true
			left = await unreached()
			if not left.is_empty():
				say("in room %d: %s" % [m._night.rules.at, left])
		if rnd.randf() < 0.55:
			await hit(["L", "R", "U", "D"][rnd.randi() % 4])
		else:
			await hit("A" if rnd.randf() < 0.85 else ["B", "Y"][rnd.randi() % 2])
	if m._night != null and m._night.rules.over != "":
		await settle()
		await hit("X")
		for i in 100:
			if m._night == null:
				break
			await frames(5)
	if m._night != null:
		say("the night does not end (%d presses, %s)" % [n, m._night.rules.over])
	elif m.state.get("mode") == "town" and Sound.current_scene() == "":   # (leaving to the title is silent)
		say("home from the night, no music plays")
	print("pad: a night, %d rooms, %d presses" % [rooms.size(), n])


func ending() -> void:
	m.EndingS.Place.rush = 40.0
	m.opts["ending"] = true   # a test opens the book only when asked
	await m._ending_case("ask:3")
	await settle()
	pad.fresh_start()
	await frames(10)
	if m._ending == null:
		return say("no last page")
	var left := await unreached()
	if not left.is_empty():
		say("on the last page: %s" % [left])
	for i in 60:   # an answer, given twice; then its lines, and the book is closed
		if m._ending == null:
			break
		await hit("A" if m._ending.id == "" or i % 2 else "X")
		await m.get_tree().create_timer(0.4).timeout   # what is asked twice wants two presses
	if m._ending != null:
		say("the last page does not close (%s, line %d)" % [m._ending.id, m._ending.beat])
	print("pad: the last page")


func storm() -> void:
	m.speed = 4.0   # one that its button knows
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(m.opts.get("seed", 1))
	var all: Array = BTN.keys() + ["LT", "RT", "A", "A", "A", "X", "X", "L", "R", "U", "D", "L", "R", "U", "D"]
	var modes := {}
	for i in 1500:
		if m.state.is_empty():   # the title: Quit is among its buttons
			await settle()
			await m._load_file("res://tests/fixtures/saves/%s.json" % ["day26", "day101"][rnd.randi() % 2])
			if rnd.randf() < 0.6:
				await m._press("nightpick", "1")
			continue
		modes[m.state.mode] = int(modes.get(m.state.mode, 0)) + 1
		var k: String = all[rnd.randi() % all.size()]
		if k in ["LT", "RT"]:
			axis(JOY_AXIS_TRIGGER_LEFT if k == "LT" else JOY_AXIS_TRIGGER_RIGHT, rnd.randi() % 2)
		else:
			for down in [true, false]:
				var e := InputEventJoypadButton.new()
				e.button_index = BTN[k]
				e.pressed = down
				m.get_viewport().push_input(e)
		axis(rnd.randi() % 4, rnd.randf_range(-1.0, 1.0))
		await frames(rnd.randi() % 3)
	for a in 6:
		axis(a, 0.0)
	await settle()
	await frames(30)
	if not m.state.is_empty() and not pad._good(pad.sel):
		say("after the storm nothing is chosen (%s)" % m.state.mode)
	print("pad: a storm: ", modes)


func mouse() -> void:   # the mouse takes over, and the keys are named again
	var e := InputEventMouseMotion.new()
	e.position = Vector2(400, 400)
	e.relative = Vector2(20, 0)
	m.get_viewport().push_input(e, true)
	if m.PadS.on or pad.sel != null:
		say("the mouse does not take over")
