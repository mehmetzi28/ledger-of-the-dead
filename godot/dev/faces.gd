extends SceneTree
## The faces on cards (O10): each creature's body from the field, head and shoulders, saved as art/pics/NAME.png.
## xvfb-run godot --path godot --rendering-driver opengl3 -s res://dev/faces.gd -- [--only=Name,Name] [--out=DIR] [--sheet=PNG]
## A sheet puts them all in one picture to look at instead.
const PX := 192
const ROLES := {"Tide Acolyte": "mender", "Pyre Witch": "hexer", "Tallow Chandler": "hexer", "Skeleton Guard": "vanguard"}

func _init() -> void:
	var o := {}
	for a in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		o[kv[0]] = kv[1] if kv.size() > 1 else ""
	load("res://game/rules_order.gd").run_all()
	var U = load("res://game/ui_icons.gd")
	var Model = load("res://scripts/model.gd")
	var FigureS = load("res://scripts/figure.gd")
	var kinds: Array = []
	for k in U.IC:
		if k is String and not k.begins_with("i_") and k != "?":
			kinds.append(k)
	kinds.erase("Necromancer")
	var COS: Dictionary = L_GameCollection.COS
	for r in [""] + COS.robe.keys():
		for st in [""] + COS.staff.keys():
			kinds.append("Necromancer-%s-%s" % [r, st])
	if str(o.get("only", "")) != "":
		kinds = Array(str(o.only).split(","))
	var vp := SubViewport.new()
	vp.size = Vector2i(PX * 2, PX * 2)
	vp.own_world_3d = true
	vp.transparent_bg = true
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(vp)
	var env := WorldEnvironment.new()
	env.environment = Environment.new()
	env.environment.background_mode = Environment.BG_COLOR
	env.environment.background_color = Color(0, 0, 0, 0)
	env.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.environment.ambient_light_color = Color("6a6470")
	env.environment.ambient_light_energy = 0.8
	env.environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	vp.add_child(env)
	for l in [[Vector3(-0.7, -0.7, 0), "ffe2b8", 1.45], [Vector3(-0.3, 2.5, 0), "8fb0c8", 1.5]]:   # a candle before the face, cold light behind it
		var sun := DirectionalLight3D.new()
		sun.rotation = l[0]
		sun.light_color = Color(l[1])
		sun.light_energy = l[2]
		vp.add_child(sun)
	var cam := Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	vp.add_child(cam)
	var out := str(o.get("out", ProjectSettings.globalize_path("res://art/pics")))
	var cols := 12
	var sheet: Image = null
	if o.has("sheet"):
		sheet = Image.create(PX * cols, PX * ceili(kinds.size() / float(cols)), false, Image.FORMAT_RGBA8)
		sheet.fill(Color("1a1613"))
	var glow := Image.create(PX, PX, false, Image.FORMAT_RGBA8)   # a little light on the wall behind, so a black hat still reads
	for y in PX:
		for x in PX:
			var d := Vector2(x - PX * 0.5, y - PX * 0.52).length() / (PX * 0.5)
			glow.set_pixel(x, y, Color(0.36, 0.29, 0.22, 0.75 * pow(maxf(0.0, 1.0 - d), 0.8)))
	for i in kinds.size():
		var k: String = kinds[i]
		var m = U.MAT.get("Necromancer" if k.begins_with("Necromancer-") else k)
		if m == null:
			m = ["cloth", "#6a5a4a"]
		var rig = Model.new()
		var hero: bool = k.begins_with("Necromancer-")
		var u := {"kind": k, "mat": m, "role": "hero" if hero else _role(k), "key": "face", "elite": false, "boss": false}
		if hero:
			var c := k.split("-")
			u.gear = {}
			if c[1] != "":
				u.gear.dye = str(COS.robe[c[1]].c)
			if c[2] != "":
				u.gear.staff = c[2]
		rig.build(u, FigureS.kind_color(k, true).lerp(Color(str(m[1])), 0.6), not hero)
		vp.add_child(rig)
		for f in 3:
			await process_frame
		var hd: Vector3 = rig.j.head.global_position if rig.j.has("head") else Vector3(0, rig.height * 0.8, 0)
		var beast: bool = rig.CREATURES.has(rig._kit.scene_file_path.get_file().get_basename()) if rig._kit else false
		var size := 0.95
		var at := hd + Vector3(0, 0.12, 0)
		if beast:   # the whole creature: its head alone says too little
			size = 0.0
		if size == 0.0:   # once wide, to find where it is, then close: a little past its edges on the head's side
			cam.size = 3.0
			at = Vector3(0, rig.height * 0.6, 0)
			cam.look_at_from_position(at + Vector3(sin(0.5), 0.16, cos(0.5)) * 6.0, at)
			for f in 3:
				await process_frame
			var used := vp.get_texture().get_image().get_used_rect()
			var mid := Vector2(used.get_center()) / float(PX * 2) - Vector2(0.5, 0.5)
			at += (cam.global_basis.x * mid.x - cam.global_basis.y * mid.y) * 3.0
			size = maxf(used.size.x, used.size.y) / float(PX * 2) * 3.0 * 0.9
			at = at.lerp(hd, 0.18)
		else:   # a tall hat is let in, a bare head comes closer
			cam.size = 2.4
			cam.look_at_from_position(at + Vector3(sin(0.5), 0.16, cos(0.5)) * 6.0, at)
			for f in 3:
				await process_frame
			var top := (0.5 - vp.get_texture().get_image().get_used_rect().position.y / float(PX * 2)) * 2.4
			size = clampf(top + 0.44, 0.7, 1.1)
			at.y += minf(top, 0.68) + 0.02 - size * 0.5
		if hero:   # his staff beside him
			size = 1.2
			at = hd - cam.global_basis.x * 0.24 + Vector3(0, 0.12, 0)
		cam.size = size
		var from := Vector3(sin(0.5), 0.16, cos(0.5)) * 6.0
		cam.look_at_from_position(at + from, at)
		for f in 3:
			await process_frame
		var img := vp.get_texture().get_image()
		img.resize(PX, PX, Image.INTERPOLATE_LANCZOS)
		var lit := glow.duplicate() as Image
		lit.blend_rect(img, Rect2i(0, 0, PX, PX), Vector2i.ZERO)
		img = lit
		if sheet:
			sheet.blend_rect(img, Rect2i(0, 0, PX, PX), Vector2i(i % cols * PX, i / cols * PX))
		else:
			img.save_png(out.path_join(load("res://scripts/pics.gd").file_of(k).get_file()))
		rig.queue_free()
	if sheet:
		sheet.save_png(str(o.sheet))
	print("FACES ", kinds.size())
	quit()


static func _role(k: String) -> String:
	return ROLES.get(k, "striker")
