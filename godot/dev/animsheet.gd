extends SceneTree
## Dev (animation pass): frames of KayKit clips on one body, for choosing clips by eye.
## xvfb-run godot --path godot -s res://dev/animsheet.gd -- --out=DIR --anims=A,B --body=skeleton_warrior --n=6
func _init():
	var opts := {}
	for a in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		opts[kv[0]] = kv[1] if kv.size() > 1 else ""
	var KK = load("res://scripts/kaykit.gd")
	root.size = Vector2i(320, 360)
	var cam := Camera3D.new()
	root.add_child(cam)
	cam.position = Vector3(2.6, 1.8, 3.6)
	cam.look_at_from_position(cam.position, Vector3(0, 0.9, 0), Vector3.UP)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-50, 30, 0)
	root.add_child(sun)
	var env := WorldEnvironment.new()
	env.environment = Environment.new()
	env.environment.background_mode = Environment.BG_COLOR
	env.environment.background_color = Color(0.25, 0.25, 0.27)
	env.environment.ambient_light_color = Color(0.6, 0.6, 0.6)
	env.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	root.add_child(env)
	var floor_ := MeshInstance3D.new()
	var pm := PlaneMesh.new()
	pm.size = Vector2(6, 6)
	floor_.mesh = pm
	root.add_child(floor_)
	var n: Node3D = KK.character(str(opts.get("body", "skeleton_warrior")))
	root.add_child(n)
	var ap := AnimationPlayer.new()
	n.add_child(ap)
	ap.add_animation_library("", KK.library())
	var nfr := int(opts.get("n", "6"))
	var out := str(opts.get("out", "/tmp/sheet"))
	DirAccess.make_dir_recursive_absolute(out)
	for a in str(opts.get("anims", "Idle_A")).split(","):
		var anim := ap.get_animation(a)
		ap.play(a)
		for i in nfr:
			var t := anim.length * i / maxf(1.0, nfr - 1.0)
			ap.seek(t, true)
			await process_frame
			await RenderingServer.frame_post_draw
			root.get_texture().get_image().save_png("%s/%s_%02d.png" % [out, a, i])
	quit()
