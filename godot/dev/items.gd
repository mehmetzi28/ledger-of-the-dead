extends SceneTree
## With --town instead of --from, the town's buildings out of art/own (b_KEY.png).
## The item pictures (O10): every model of dev/blender/items.py in one folder, photographed into art/pics (only the
## photographs are kept). See "Heads and faces" in docs/design/08-art.md for both commands.
## xvfb-run godot --path godot --rendering-driver opengl3 -s res://dev/items.gd -- --from=DIR [--only=i_NAME,i_NAME] [--sheet=PNG]
const PX := 192
const TOP := ["i_wb", "i_1-wb", "i_2-wb", "i_3-wb", "i_4-wb", "i_5-wb", "i_6-wb", "i_tithestaff", "i_ribstaff"]   # a staff: its head is what tells it apart
const FOOT := ["i_ta", "i_0-ta", "i_1-ta", "i_2-ta", "i_3-tc", "i_4-ta", "i_5-tb", "i_6-ta", "i_censer"]   # on a chain: what hangs from it
const PAINT := 1.85
const TOWN := {"b_crypt": "crypt", "b_forge": "forge", "b_ossuary": "ossuary", "b_altar": "altar", "b_yard": "bone_yard", "b_library": "library",
	"b_embalm": "embalmery", "b_bell": "bell_tower", "b_apoth": "apothecary", "b_war": "barracks", "b_temple": "temple", "b_workshop": "workshop"}

func _init() -> void:
	var o := {}
	for a in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		o[kv[0]] = kv[1] if kv.size() > 1 else ""
	var names: Array = []
	var town := o.has("town")
	if town:
		names = TOWN.keys()
	for f in ([] if town else DirAccess.get_files_at(str(o.from))):
		if f.begins_with("i_") and f.ends_with(".glb") and (not o.has("only") or f.get_basename() in str(o.only).split(",")):
			names.append(f.get_basename())
	names.sort()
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
	env.environment.ambient_light_color = Color("7a7270")
	env.environment.ambient_light_energy = 0.9
	env.environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	vp.add_child(env)
	for l in [[Vector3(-0.7, -0.6, 0), "ffe2b8", 1.5], [Vector3(-0.3, 2.5, 0), "8fb0c8", 1.4]]:
		var sun := DirectionalLight3D.new()
		sun.rotation = l[0]
		sun.light_color = Color(l[1])
		sun.light_energy = l[2]
		vp.add_child(sun)
	var cam := Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	vp.add_child(cam)
	var cols := 12
	var sheet := Image.create(PX * cols, PX * ceili(names.size() / float(cols)), false, Image.FORMAT_RGBA8)
	sheet.fill(Color("1a1613"))
	var glow := Image.create(PX, PX, false, Image.FORMAT_RGBA8)   # the same light on the wall behind as the faces have
	for y in PX:
		for x in PX:
			var d := Vector2(x - PX * 0.5, y - PX * 0.5).length() / (PX * 0.5)
			glow.set_pixel(x, y, Color(0.36, 0.29, 0.22, 0.55 * pow(maxf(0.0, 1.0 - d), 0.8)))
	for i in names.size():
		var gs := GLTFState.new()
		var gd := GLTFDocument.new()
		gd.append_from_file(ProjectSettings.globalize_path("res://art/own/%s.glb" % TOWN[names[i]]) if town else str(o.from).path_join(names[i] + ".glb"), gs)
		var n := gd.generate_scene(gs)
		for mi in n.find_children("*", "MeshInstance3D", true, false):
			for s in mi.mesh.get_surface_count():
				var m: StandardMaterial3D = mi.mesh.surface_get_material(s)
				if m.resource_name == "own_painted":
					m.vertex_color_use_as_albedo = true
					m.albedo_color = Color(0.8, 0.74, 0.68) if town else Color(PAINT, PAINT, PAINT)   # a house at night
				else:
					m.emission_energy_multiplier = 1.4
		vp.add_child(n)
		# once wide, to find where it is, then close
		var at := Vector3(0, 0.2, 0)
		var size := 26.0 if town else 4.0
		for pass_ in 2:
			cam.size = size
			cam.look_at_from_position(at + (Vector3(sin(0.5), 0.42, cos(0.5)) * 30.0 if town else Vector3(sin(0.32), 0.22, cos(0.32)) * 6.0), at)
			for f in 3:
				await process_frame
			if pass_ == 0:
				var used := vp.get_texture().get_image().get_used_rect()
				var mid := Vector2(used.get_center()) / float(PX * 2) - Vector2(0.5, 0.5)
				at += (cam.global_basis.x * mid.x - cam.global_basis.y * mid.y) * size
				var h := size * used.size.y / float(PX * 2)
				if names[i] in TOP:
					at += cam.global_basis.y * h * 0.2
					size *= 0.62
				elif names[i] in FOOT:
					at -= cam.global_basis.y * h * 0.13
					size *= 0.76
				size *= maxf(used.size.x, used.size.y) / float(PX * 2) * 1.08
		var img := vp.get_texture().get_image()
		img.resize(PX, PX, Image.INTERPOLATE_LANCZOS)
		var lit := glow.duplicate() as Image
		lit.blend_rect(img, Rect2i(0, 0, PX, PX), Vector2i.ZERO)
		img = lit
		if o.has("sheet"):
			sheet.blend_rect(img, Rect2i(0, 0, PX, PX), Vector2i(i % cols * PX, i / cols * PX))
		else:
			img.save_png(ProjectSettings.globalize_path("res://art/pics/%s.png" % names[i]))
		n.free()
	if o.has("sheet"):
		sheet.save_png(str(o.sheet))
	print("ITEMS ", names.size())
	quit()
