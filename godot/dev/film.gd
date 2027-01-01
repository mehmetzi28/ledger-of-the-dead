extends SceneTree
## Films one clip of the trailer from the real game (dev/trailer.py runs them all, side by side, and cuts them).
##   godot --path godot --resolution 1920x1080 --fixed-fps 30 --write-movie OUT.avi -s res://dev/film.gd -- --clip=NAME [--gfx=high]
## Prints "ON n" and "OFF n": the frames worth keeping. Everything between is drawn black and fast. Nothing is staged that
## a player could not see: the same screens, fights and nights, some with the panels hidden, some with the camera turned.

const SAVE := "res://tests/fixtures/saves/%s.json"

var m: Node          # main.gd
var frame := 0
var veil: ColorRect
var _coming := false


func _initialize() -> void:
	seed(7)
	process_frame.connect(func(): frame += 1)
	_go.call_deferred()


func _go() -> void:
	var clip := ""
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--clip="):
			clip = a.trim_prefix("--clip=")
	root.disable_3d = true
	root.content_scale_size = Vector2i(1600, 900)   # the panels at the size a player has them, however large the film
	m = load("res://main.tscn").instantiate()
	m.opts = {}
	root.add_child(m)
	var c := CanvasLayer.new()
	c.layer = 100
	root.add_child(c)
	veil = ColorRect.new()
	veil.color = Color.BLACK
	veil.set_anchors_preset(Control.PRESET_FULL_RECT)
	c.add_child(veil)
	await wait(0.2)
	root.get_node("Sound").set_options(true, false, 0.7)   # the trailer has its own music; the game's sounds stay in step with the picture
	if not has_method(clip):
		printerr("no clip " + clip)
		quit(1)
		return
	await call(clip)
	off()
	await wait(0.1)
	root.get_node("Sound").release()
	quit()


func wait(t: float) -> void:
	await create_timer(t).timeout


func on(after := 0.0) -> void:
	if not veil.visible or _coming:
		return
	_coming = true
	if after > 0.0:
		await wait(after)
	root.disable_3d = false
	for i in 4:   # shaders and shadows are ready before the picture is
		await process_frame
	veil.visible = false
	_coming = false
	print("ON %d" % frame)


func off() -> void:
	if veil.visible:
		return
	print("OFF %d" % frame)
	veil.visible = true
	root.disable_3d = true


func ui(shown: bool) -> void:
	m._ui.visible = shown


func open(save: String) -> void:
	await m._load_file(SAVE % save)
	await m._set_lang("en")
	await press("dawnx")
	if m.state.guide.on:
		await press("tipsoff")


func press(a: String, k = null) -> void:
	await m._press(a, k)


## The rules' own state (game_data.gd S).
func S_() -> Dictionary:
	return load("res://game/game_data.gd").S


## Walks the camera of the field or the maps from one look to another: [focus, size, turn].
func glide(from: Array, to: Array, t: float) -> void:
	var a: Node = m.arena
	for l in a.world.find_children("*", "Label3D", true, false):
		l.visible = false
	a._view_off = Vector2.ZERO
	a.set_turn(from[2])
	a.cam_focus = from[0]
	a.cam_size = from[1]
	var tw := create_tween()
	tw.tween_method(func(k: float):
		a.cam_focus = from[0].lerp(to[0], k)
		a.cam_size = lerpf(from[1], to[1], k)
		a.set_turn(from[2].lerp(to[2], k)), 0.0, 1.0, t).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)


## Into a gate's run by day, fought up to the room asked for (-1: its boss).
func run_to(gate: int, room := 0, filmed := false) -> void:
	await press("enter", str(gate))
	var r: Dictionary = S_().run
	if room < 0:
		room = int(r.rooms) - 1
	if room == 0:
		return
	r.room = float(room - 1)
	await clear()
	for i in 6:
		if m.state.mode == "battle":
			return
		var d: Array = m.shown_doors()
		if filmed:   # its boss's entrance is in the picture
			await wait(2.5)
			m._hide_banner()
			on()
		if not d.is_empty():
			await press("door", str(d[0].get_meta("ak")).trim_prefix("door:"))
		else:
			await press("descend")


## The room is won by the next blows.
func weaken(hp := 1.0) -> void:
	for e in S_().run.enemies:
		e.hp = minf(e.hp, hp)


func clear() -> void:
	m.speed = 40.0
	for i in 30:
		if m.state.mode != "battle":
			break
		weaken()
		await press("act", "strike")
	m.speed = 1.0


func acts(list: Array) -> void:
	for a in list:
		if m.state.mode != "battle":
			return
		await press("act", a)
		await wait(0.15)


## A night in a gate: the trial's own party, or (own) the four strongest of a save. Then these rooms, unseen.
func night(gate: int, rooms := [], nth := 0) -> void:
	await m._night_begin(gate, 3, nth)
	m._night.place.rush = 40.0
	for i in rooms:
		await step(i)
	m._night.place.rush = 1.0


func step(i: int) -> void:
	var n: Node = m._night
	n.rules.at = i   # set down there, as if walked
	n.rules.seen[i] = true
	n._shown_at = i
	n.place.stand(i)
	n.said = []
	n.refresh()
	await wait(0.1)


## How near the night's camera stands, the same in a small room and a wide one (each room has a distance of its own).
func near(z: float) -> float:
	return z * 17.5 / m._night.place._far


# ------------------------------------------------------------------ the clips
func title_yard() -> void:
	ui(false)
	await wait(0.5)
	var a: Node = m.arena
	await on()
	var tw := create_tween().set_parallel(true)
	tw.tween_property(a, "cam_size", 6.2, 7.0).from(8.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tw.tween_property(a, "_view_off", Vector2(0, 40), 7.0).from(Vector2(0, 90))
	await wait(7.0)


## A scene of your own story (scripts/tale.gd), without its words: from this line of it on, each for so many seconds.
## near: the camera goes on to the thing that lies there.
func tale(scene: String, from: int, secs: Array, near_it := false) -> void:
	await m._tale_case(scene, 0, "broke")
	for i in from:
		await wait(1.5)
		await m._ending.next()
	ui(false)
	m._veil.visible = false
	if near_it:
		m._ending.place._cam_now(Vector3(0.6, 0.4, 0.2), 4.6)
		m._ending.place._look_at_spot(Vector3(0.7, 0.25, 0.3), 2.8)
	await on()
	for i in secs.size():
		if i > 0:
			await m._ending.next()
		m._ending._ui.visible = false
		print("CUE %s%d %d" % [scene, from + i, frame])
		await wait(secs[i])


func chapel() -> void: await tale("open", 0, [4.0, 4.0])
func rope() -> void: await tale("m0", 1, [2.6], true)
func boatkey() -> void: await tale("m1", 1, [2.6], true)


func town() -> void:
	await open("day101")
	await press("tab", "town")
	ui(false)
	glide([Vector3(-2, 0, 2), 9.0, Vector2(-10, 4)], [Vector3(3, 0, -2), 8.0, Vector2(8, 8)], 5.0)
	await on()
	await wait(5.0)


func valley() -> void:
	await open("day101")
	await press("tab", "vmap")
	ui(false)
	glide([Vector3(-4, 0, 3), 13.0, Vector2(8, 4)], [Vector3(4, 0, -3), 11.0, Vector2(-8, 6)], 4.0)
	await on()
	await wait(4.0)


func army() -> void:
	await open("day101")
	ui(false)
	glide([Vector3(1, 0.6, 1), 9.0, Vector2(-12, 6)], [Vector3(-1, 0.6, -0.5), 7.0, Vector2(12, 10)], 4.0)
	await on()
	await wait(4.0)


func fight(save := "day101", gate := 3, room := 1, near := 0.84) -> void:
	await open(save)
	await run_to(gate, room)
	await wait(1.5)
	m.arena.zoom_by(near)
	for e in S_().run.enemies:   # an army of day 101 ends an ordinary room in two blows: these stand for a few more
		e.hp *= 40.0
		e["max"] = float(e.get("max", e.hp / 40.0)) * 40.0
	await on()
	await acts(["strike", "strike", "siphon"])


func fight26() -> void: await fight("day26", 1, 0)
func fight5() -> void: await fight("day101", 5, 1)


func raise() -> void:
	await open("day26")
	S_().army.resize(mini(4, S_().army.size()))   # room in the army for the two who fall
	await run_to(1, 0)
	await wait(1.0)
	m.speed = 40.0
	await acts(["strike"])
	m.speed = 1.0
	weaken()
	m._speed_btn.text = "Speed ×1"
	m.arena.zoom_by(0.74)
	await on()
	for i in 6:
		if m.state.mode == "battle":
			await press("act", "strike")
	await wait(1.0)
	print("CUE raise %d" % frame)
	await press("raisebest")
	await wait(3.4)


func boss(gate: int, blows := []) -> void:
	await open("day101")
	await run_to(gate, -1, true)
	print("CUE fight %d" % frame)
	await acts(blows)
	await wait(0.5)


func boss1() -> void: await boss(1)
func boss2() -> void: await boss(2)
func boss3() -> void: await boss(3)
func boss4() -> void: await boss(4)
func boss5() -> void: await boss(5, ["strike"])


func descent() -> void:
	await night(1)
	await on()
	await wait(0.7)
	await m._night.walk(1)
	await wait(1.2)


func room(gate: int, at := 8, t := 2.2) -> void:   # the keeper in the last room of its gate
	await night(gate, [at])
	ui(false)
	var pl: Node = m._night.place
	pl.set_turn(Vector2(-16, 8))
	await wait(1.5)
	await on()
	var tw := create_tween().set_parallel(true)
	tw.tween_method(pl.set_turn, Vector2(-16, 8), Vector2(6, 14), t)
	tw.tween_property(pl, "zoom", near(0.6), t).from(near(0.85))
	tw.tween_property(pl.cam, "h_offset", 2.3, t).from(0.8)   # towards the keeper, who stands by the far wall
	tw.tween_property(pl.cam, "v_offset", 2.0, t).from(1.1)
	await wait(t)


func survey(gate: int) -> void:   # every room of a gate, a moment each, to choose from
	await night(gate)
	m._night.wheel(0.85)
	await on()
	for i in range(1, 9):
		await step(i)
		await wait(1.9)


func survey0() -> void: await survey(0)
func survey1() -> void: await survey(1)
func survey2() -> void: await survey(2)
func survey3() -> void: await survey(3)
func survey4() -> void: await survey(4)
func survey5() -> void: await survey(5)
func survey6() -> void: await survey(6)


func room0() -> void: await room(0)
func room1() -> void: await room(1)
func room2() -> void: await room(2)
func room3() -> void: await room(3)
func room4() -> void: await room(4)
func room5() -> void: await room(5)
func room6() -> void: await room(6)


func hunted() -> void:   # the Warden comes in
	await night(1, [2])
	var n: Node = m._night
	n.rules.light = 40
	n.place.light(40, true)
	n.place.zoom = near(0.8)
	n.rules.w = 4
	n.place.hunter(4, true)
	await wait(1.0)
	await on()
	await wait(1.0)
	n.rules.w = 2
	n.rules.caught = true
	await n._after([])
	await wait(3.5)


func burnt() -> void:
	await night(1, [3])
	var n: Node = m._night
	n.rules.light = 12
	n.place.light(12, true)
	n.place.zoom = near(0.72)
	await wait(1.0)
	await on()
	await wait(1.2)
	print("CUE burn %d" % frame)
	await n.burn("oda")
	await wait(4.0)


func talk() -> void:   # two friends on the way; the lines are the game's own (night_voices.gd TALK)
	await night(1, [5])
	var n: Node = m._night
	n.place.zoom = near(0.72)
	await wait(1.2)
	await on()
	await wait(0.6)
	n.hud._hear([{"id": "bram", "n": "Bram", "t": "What will you do when this is over?", "v": {}}, {"id": "oda", "n": "Oda", "t": "This is what I do when it is over.", "v": {}}])
	await wait(8.0)


## Pictures for the store page: the screens as a player has them. Each is saved as DIR/NAME.png (--pics=DIR).
func pic(nm: String, t := 1.2) -> void:
	await wait(t)
	await RenderingServer.frame_post_draw
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--pics="):
			root.get_texture().get_image().save_png(a.trim_prefix("--pics=").path_join(nm + ".png"))


func pics_town() -> void:
	await open("day101")
	await on()
	await press("tab", "town")
	await pic("town")
	await press("tab", "vmap")
	await pic("valley")
	await press("tab", "gates")
	await pic("gates")
	await press("tab", "army")
	await pic("army")
	await press("tab", "gear")
	await pic("gear")


func pics_chapel() -> void:   # the first day's scene, with its words
	await m._tale_case("open", 0)
	await on()
	await wait(2.0)
	await m._ending.next()
	await pic("chapel", 3.4)


func pics_pack() -> void:   # who goes down, and with what
	m.opts = {"own": "day101", "gate": "3", "pick": "coal,chain,map"}
	await m._night_play([])
	m.opts = {}
	await on()
	await pic("pack", 2.0)


func pics_side() -> void:   # a room off the way
	m.NightS.Rules.Sides.wish = ["ring", "tear", "altar"]
	await night(1, [], 1)
	await on()
	for i in 3:
		await step(9 + i)
		await pic("side%d" % i, 2.0)


func pics_throne() -> void:   # the court finds you
	await night(5, [6])
	await on()
	var n: Node = m._night
	n.rules.w = 6
	n.rules.caught = true
	await n._after([])
	await pic("throne", 4.0)


func pics_barrow() -> void:
	await night(2, [8])
	await on()
	await pic("barrow", 2.0)


func pics_abbey() -> void:
	await night(6, [2])
	await on()
	await pic("abbey", 2.0)


func pics_cathedral() -> void:
	await night(3, [8])
	await on()
	await pic("cathedral", 2.0)


func pics_key() -> void:   # the title's yard, near, for the cover
	ui(false)
	await wait(0.5)
	m.arena.cam_size = 4.6
	m.arena._view_off = Vector2(0, 70)
	await on()
	await pic("key_%d" % root.size.x, 2.0)
