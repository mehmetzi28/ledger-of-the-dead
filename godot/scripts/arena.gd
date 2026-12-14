extends Node3D
## The isometric field: a worn stone floor under an orthographic camera, lit per gate, with your side on the left and
## the foes on the right, each in a front and a back row as the rules place them. It only draws what the rules say.

const Figure = preload("res://scripts/figure.gd")
const World = preload("res://scripts/world.gd")

signal unit_clicked(key: String)

const THEMES := {
	# gate index: [floor colour, fog/sky colour, light colour, torch colour]
	-1: [Color("2a2620"), Color("0d0c0b"), Color("b8b0a0"), Color("ffb060")],   # the town's graveyard
	0: [Color("2b2a22"), Color("0b0d0a"), Color("a7b39a"), Color("d9a050")],    # Rat Warren: wet, mossy
	1: [Color("262a29"), Color("090c0c"), Color("9fb0ac"), Color("c9b080")],    # Sunken Crypt: cold, drowned
	2: [Color("2e2420"), Color("120a07"), Color("d09070"), Color("ff7a30")],    # Ashen Barrow: embers
	3: [Color("2a2826"), Color("0c0b0b"), Color("c8c0b4"), Color("ffd890")],    # Hollow Cathedral: candles
	4: [Color("2d241d"), Color("100b08"), Color("c09a78"), Color("e08a40")],    # Iron Orchard: rust
	5: [Color("2a2724"), Color("0d0c0a"), Color("cfc4a8"), Color("ffcf70")],    # Throne of Ash: ash and gold
	6: [Color("1f1e1d"), Color("060606"), Color("a8a39a"), Color("b0ff90")],    # Vane Abbey: ink
}
const COLS := 12
const ROWS := 8
const TILE := 1.0

var cam: Camera3D
var figures := {}   # key -> Figure
var target_key := ""
var _floor_root: Node3D
var _props_root: Node3D
var _sun: DirectionalLight3D
var _env: Environment
var _ring: MeshInstance3D
var _theme := -2
var _rng := RandomNumberGenerator.new()
var _torches: Array[OmniLight3D] = []
var _t := 0.0
var world: Node3D
var _tex := {}   # icon key -> Texture2D: the game's own creature art


static func icon_key(u: Dictionary) -> String:
	return "%s|%d|%d|%d" % [u.get("kind", ""), int(u.get("rank", 0)), 1 if u.get("boss", false) else 0, int(u.get("stage", 0))]


## Fetches the art of any kind not seen yet, in one call, and keeps it for the session.
func _fetch_icons(units: Array) -> void:
	var want := []
	var keys := []
	for u in units:
		var k := icon_key(u)
		if not _tex.has(k) and not keys.has(k):
			keys.append(k)
			want.append({"kind": u.get("kind", ""), "rank": u.get("rank", 0), "boss": u.get("boss", false), "stage": u.get("stage", 0)})
	if want.is_empty():
		return
	var res: Dictionary = Bridge.call_cmd({"cmd": "icons", "list": want})
	var svgs: Array = res.get("data", {}).get("svg", []) if res.get("ok", false) else []
	for i in keys.size():
		var tex: Texture2D = null
		if i < svgs.size() and str(svgs[i]) != "":
			var img := Image.new()
			if img.load_svg_from_string(str(svgs[i]), 4.0) == OK:
				img.generate_mipmaps()
				tex = ImageTexture.create_from_image(img)
		_tex[keys[i]] = tex
var _view := ""


func _ready() -> void:
	cam = Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.rotation_degrees = Vector3(-35.264, 45, 0)   # true isometric
	cam.near = 1.0
	cam.far = 120.0
	add_child(cam)

	var we := WorldEnvironment.new()
	_env = Environment.new()
	_env.background_mode = Environment.BG_COLOR
	_env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	_env.ambient_light_energy = 0.55
	_env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	_env.glow_enabled = true
	_env.glow_intensity = 0.6
	_env.glow_bloom = 0.08
	_env.fog_enabled = true
	_env.fog_density = 0.012
	we.environment = _env
	add_child(we)

	_sun = DirectionalLight3D.new()
	_sun.rotation_degrees = Vector3(-52, 25, 0)
	_sun.light_energy = 0.75
	_sun.shadow_enabled = true
	add_child(_sun)

	_floor_root = Node3D.new()
	add_child(_floor_root)
	_props_root = Node3D.new()
	add_child(_props_root)

	_ring = MeshInstance3D.new()
	var tor := TorusMesh.new()
	tor.inner_radius = 0.5
	tor.outer_radius = 0.58
	tor.rings = 32
	_ring.mesh = tor
	var rm := StandardMaterial3D.new()
	rm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	rm.albedo_color = Color("e04a2a")
	rm.emission_enabled = true
	rm.emission = Color("e04a2a")
	rm.emission_energy_multiplier = 2.0
	_ring.material_override = rm
	_ring.visible = false
	add_child(_ring)
	world = World.new()
	add_child(world)
	set_theme(-1)
	set_view(11.0, Vector2(-190, 30))


## The camera's zoom (world units on screen, top to bottom) and where the scene's centre sits, in pixels from the
## screen's centre (negative x: left), so the panels never cover it.
func set_view(size: float, offset_px: Vector2) -> void:
	cam.size = size
	var px := size / 900.0
	cam.position = Vector3(0, 0.6, 0) + cam.basis.z * 40.0 - cam.basis.x * offset_px.x * px + cam.basis.y * offset_px.y * px


func _process(dt: float) -> void:
	_t += dt
	_ring.rotation.y += dt * 1.2
	for i in _torches.size():
		_torches[i].light_energy = 1.4 + 0.25 * sin(_t * 7.0 + i * 1.7) + 0.12 * sin(_t * 13.0 + i)


# ---------- the place
func set_theme(gate: int) -> void:
	if gate == _theme:
		return
	_theme = gate
	var th: Array = THEMES.get(gate, THEMES[-1])
	_env.background_color = th[1]
	_env.ambient_light_color = th[2].darkened(0.55)
	_env.fog_light_color = th[1].lightened(0.05)
	_sun.light_color = th[2]
	for c in _floor_root.get_children():
		c.queue_free()
	for c in _props_root.get_children():
		c.queue_free()
	_torches.clear()
	_rng.seed = 7919 * (gate + 3)
	var stone := StandardMaterial3D.new()
	stone.albedo_color = th[0]
	stone.roughness = 0.95
	var tile := BoxMesh.new()
	tile.size = Vector3(TILE * 0.96, 0.25, TILE * 0.96)
	# one MultiMesh for the whole floor: each tile slightly sunk or raised, slightly lighter or darker
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.use_colors = true
	mm.mesh = tile
	mm.instance_count = COLS * ROWS
	var i := 0
	for x in COLS:
		for z in ROWS:
			var p := Vector3((x - COLS / 2.0 + 0.5) * TILE, -0.125 + _rng.randf_range(-0.03, 0.03), (z - ROWS / 2.0 + 0.5) * TILE)
			mm.set_instance_transform(i, Transform3D(Basis().rotated(Vector3.UP, _rng.randf_range(-0.02, 0.02)), p))
			var k := _rng.randf_range(0.75, 1.15)
			mm.set_instance_color(i, Color(k, k, k))
			i += 1
	stone.vertex_color_use_as_albedo = true
	var mmi := MultiMeshInstance3D.new()
	mmi.multimesh = mm
	mmi.material_override = stone
	_floor_root.add_child(mmi)
	_add_props(th)


func _add_props(th: Array) -> void:
	var rock := StandardMaterial3D.new()
	rock.albedo_color = th[0].lightened(0.12)
	rock.roughness = 1.0
	# broken pillars along the far edges
	for j in 5:
		var pil := CylinderMesh.new()
		pil.top_radius = 0.32
		pil.bottom_radius = 0.38
		pil.height = _rng.randf_range(0.8, 3.2)
		var mi := MeshInstance3D.new()
		mi.mesh = pil
		mi.material_override = rock
		var along := -COLS / 2.0 + 1.0 + j * (COLS - 2.0) / 4.0
		mi.position = Vector3(along, pil.height / 2.0, -ROWS / 2.0 - 0.4)
		_props_root.add_child(mi)
	for j in 3:
		var pil := CylinderMesh.new()
		pil.top_radius = 0.32
		pil.bottom_radius = 0.38
		pil.height = _rng.randf_range(0.8, 2.6)
		var mi := MeshInstance3D.new()
		mi.mesh = pil
		mi.material_override = rock
		mi.position = Vector3(-COLS / 2.0 - 0.4, pil.height / 2.0, -ROWS / 2.0 + 1.5 + j * 2.4)
		_props_root.add_child(mi)
	# grave markers and rubble scattered off the fighting lanes
	for j in 10:
		var b := BoxMesh.new()
		b.size = Vector3(_rng.randf_range(0.2, 0.5), _rng.randf_range(0.15, 0.7), _rng.randf_range(0.12, 0.4))
		var mi := MeshInstance3D.new()
		mi.mesh = b
		mi.material_override = rock
		var edge := _rng.randi() % 2
		var px := _rng.randf_range(-COLS / 2.0 + 0.5, COLS / 2.0 - 0.5)
		var pz := (ROWS / 2.0 - 0.5) if edge == 0 else (-ROWS / 2.0 + 0.5)
		mi.position = Vector3(px, b.size.y / 2.0, pz + _rng.randf_range(-0.2, 0.2))
		mi.rotation_degrees = Vector3(_rng.randf_range(-12, 12), _rng.randf_range(0, 180), _rng.randf_range(-12, 12))
		_props_root.add_child(mi)
	# torches at the corners of the far wall
	var flame := StandardMaterial3D.new()
	flame.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	flame.albedo_color = th[3]
	flame.emission_enabled = true
	flame.emission = th[3]
	flame.emission_energy_multiplier = 4.0
	for pos in [Vector3(-COLS / 2.0 + 0.6, 0, -ROWS / 2.0 - 0.2), Vector3(COLS / 2.0 - 0.6, 0, -ROWS / 2.0 - 0.2), Vector3(-COLS / 2.0 - 0.2, 0, ROWS / 2.0 - 0.8)]:
		var post := CylinderMesh.new()
		post.top_radius = 0.05
		post.bottom_radius = 0.07
		post.height = 1.5
		var pm := MeshInstance3D.new()
		pm.mesh = post
		pm.material_override = rock
		pm.position = pos + Vector3(0, 0.75, 0)
		_props_root.add_child(pm)
		var f := SphereMesh.new()
		f.radius = 0.12
		f.height = 0.3
		var fm := MeshInstance3D.new()
		fm.mesh = f
		fm.material_override = flame
		fm.position = pos + Vector3(0, 1.6, 0)
		_props_root.add_child(fm)
		var l := OmniLight3D.new()
		l.light_color = th[3]
		l.omni_range = 6.0
		l.light_energy = 1.4
		l.shadow_enabled = false
		l.position = pos + Vector3(0, 1.8, 0)
		_props_root.add_child(l)
		_torches.append(l)


# ---------- the fighters
## Where a unit stands: your side on the left (-X), the foes on the right (+X); the front rows face each other.
func slot_pos(side: String, row: String, i: int, n: int) -> Vector3:
	var x := 0.0
	if side == "foe":
		x = 1.6 if row == "f" else 3.6
	else:
		x = -1.6 if row == "f" else -3.6
	var spread := minf(1.25, 6.4 / maxf(1.0, n))
	var z := (i - (n - 1) / 2.0) * spread
	return Vector3(x, 0, z)


func layout(units: Array) -> Dictionary:
	# units: the dictionaries of one side; returns key -> position, front and back rows laid out apart
	var out := {}
	for row in ["f", "b"]:
		var line := units.filter(func(u): return str(u.get("row", "f")) == row)
		for i in line.size():
			out[str(line[i].key)] = slot_pos(str(line[i].get("side", "ally")), row, i, line.size())
	return out


## Brings the field in line with a state: new fighters rise, missing ones go, everyone else moves to their spot.
func sync(state: Dictionary, animate_new := true) -> void:
	var w: Dictionary = state.get("world", {})
	var sc := str(w.get("scene", "yard" if state.get("mode", "town") == "town" else "fight"))
	world.show_world(w)
	var place := sc == "valley" or sc == "town"
	_floor_root.visible = not place
	_props_root.visible = not place
	for f in figures.values():
		f.visible = not place
	if sc != _view:
		_view = sc
		match sc:
			"valley":
				set_view(18.0, Vector2(-240, 10))
			"town":
				set_view(16.5, Vector2(-250, -10))
			_:
				set_view(11.0, Vector2(-190, 30))
	if place:
		set_target("")
		return
	var units: Array = []
	if state.has("hero"):
		units.append(state.hero)
	units.append_array(state.get("army", []))
	var foes: Array = state.get("foes", []) if state.get("mode", "town") != "town" else []
	var pos := layout(units)
	pos.merge(layout(foes))
	_fetch_icons(units + foes)
	var seen := {}
	for u in units + foes:
		var k := str(u.key)
		seen[k] = true
		var f: Figure = figures.get(k)
		if f == null:
			f = Figure.new()
			add_child(f)
			f.position = pos[k]
			f.home = pos[k]
			f.build(u, cam.global_transform.basis, _tex.get(icon_key(u)))
			f.clicked.connect(func(key): unit_clicked.emit(key))
			figures[k] = f
			if animate_new:
				f.emerge()
		else:
			f.refresh(u)
			if f.home != pos[k]:
				f.home = pos[k]
				create_tween().tween_property(f, "position", pos[k], 0.35)
	for k in figures.keys():
		if not seen.has(k):
			var f: Figure = figures[k]
			figures.erase(k)
			var tw := f.create_tween()
			tw.tween_property(f, "position:y", -1.5, 0.5)
			tw.tween_callback(f.queue_free)
	var tk = state.get("target")
	set_target(str(tk) if tk != null and state.get("mode") == "battle" else "")


func set_target(k: String) -> void:
	target_key = k
	var f: Figure = figures.get(k)
	_ring.visible = f != null and not f.down
	if _ring.visible:
		_ring.position = f.home + Vector3(0, 0.07, 0)


# ---------- what happened: played in order, a beat at a time
func play(events: Array, speed := 1.0, on_log: Callable = Callable()) -> void:
	var beat := 0.3 / speed
	for ev in events:
		if ev.get("t") == "log":
			if on_log.is_valid():
				on_log.call(ev)
			continue
		var kind := str(ev.get("kind", ""))
		var k := str(ev.get("k", ""))
		var o = ev.get("o")
		var by := ""
		if typeof(o) == TYPE_DICTIONARY and o.has("by") and o.by != null:
			by = str(o.by)
		var tgt: Figure = figures.get(k)
		match kind:
			"strike", "spear", "siphon", "ult", "burst":
				var hero: Figure = figures.get("p")
				if hero and tgt:
					if kind == "strike":
						hero.lunge_to(tgt.home, beat)
					else:
						hero.cast()
						_bolt(hero.head_point(), tgt.head_point(), Color("7dff9a") if kind != "ult" else Color("e8d27a"), beat)
					await get_tree().create_timer(beat * 0.5).timeout
					tgt.flash()
					await get_tree().create_timer(beat * 0.5).timeout
			"mhit", "hurt", "kit":
				var src: Figure = figures.get(by)
				if src and tgt:
					src.lunge_to(tgt.home, beat)
					await get_tree().create_timer(beat * 0.45).timeout
				if tgt:
					tgt.flash()
				await get_tree().create_timer(beat * 0.55).timeout
			"ward", "mend":
				if tgt:
					tgt.flash(Color("e8e0c8"))
					await get_tree().create_timer(beat * 0.6).timeout
			"death":
				if tgt and not tgt.down:
					tgt.fall()
					await get_tree().create_timer(beat * 0.6).timeout
			"boss", "phase", "charge":
				if tgt:
					tgt.flash(Color("ff3a1a"))
					await get_tree().create_timer(beat).timeout
			_:
				pass


func numbers(fx: Dictionary) -> void:
	for k in fx.keys():
		var f: Figure = figures.get(str(k))
		if f == null:
			continue
		var d := int(fx[k].get("d", 0))
		var h := int(fx[k].get("h", 0))
		if d > 0:
			_float_text(f.head_point(), str(d) + (" weak" if fx[k].get("w") == "weak" else ""), Color("ff6a4a"))
		if h > 0:
			_float_text(f.head_point() + Vector3(0, 0.3, 0), "+" + str(h), Color("9fe07a"))


func _float_text(at: Vector3, txt: String, c: Color) -> void:
	var l := Label3D.new()
	l.text = txt
	l.font_size = 44
	l.pixel_size = 0.006
	l.modulate = c
	l.outline_size = 10
	l.outline_modulate = Color(0, 0, 0, 0.95)
	l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	l.no_depth_test = true
	l.render_priority = 8
	l.outline_render_priority = 7
	add_child(l)
	l.global_position = at
	var tw := l.create_tween().set_parallel(true)
	tw.tween_property(l, "position:y", l.position.y + 0.9, 1.1).set_ease(Tween.EASE_OUT)
	tw.tween_property(l, "modulate:a", 0.0, 1.1).set_delay(0.4)
	tw.chain().tween_callback(l.queue_free)


func _bolt(a: Vector3, b: Vector3, c: Color, t: float) -> void:
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = c
	m.emission_enabled = true
	m.emission = c
	m.emission_energy_multiplier = 4.0
	var s := SphereMesh.new()
	s.radius = 0.1
	s.height = 0.2
	var mi := MeshInstance3D.new()
	mi.mesh = s
	mi.material_override = m
	add_child(mi)
	mi.global_position = a
	var tw := mi.create_tween()
	tw.tween_property(mi, "global_position", b, t * 0.5)
	tw.tween_property(mi, "scale", Vector3.ONE * 2.5, t * 0.2)
	tw.tween_callback(mi.queue_free)
