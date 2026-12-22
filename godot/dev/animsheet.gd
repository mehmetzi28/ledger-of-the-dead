extends SceneTree
## Dev: our clips as a sheet, one row a clip, its frames left to right on one body with what it would hold.
## xvfb-run godot --path godot -s res://dev/animsheet.gd -- --out=PNG --anims=chop,walk [--body=skeleton_warrior] [--n=9] [--yaw=0.6]
const HOLD := {"two": ["greatsword", ""], "shield": ["sword", "shield_heater"], "bash": ["sword", "shield_heater"], "dual": ["dagger", "dagger"], "bow": ["", "bow"],
	"crossbow": ["crossbow", ""], "staff": ["skull_staff", ""], "cast": ["skull_staff", ""], "fists": ["", ""], "punch": ["", ""], "slam": ["", ""], "kick": ["", ""]}
func _init():
	var o := {}
	for a in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		o[kv[0]] = kv[1] if kv.size() > 1 else ""
	var KK = load("res://scripts/kaykit.gd")
	var anims := str(o.get("anims", "idle")).split(",")
	var n := int(o.get("n", "9"))
	var vp := SubViewport.new()
	vp.size = Vector2i(230 * n, 250 * anims.size())
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(vp)
	var w := Node3D.new()
	vp.add_child(w)
	var env := WorldEnvironment.new()
	env.environment = Environment.new()
	env.environment.background_mode = Environment.BG_COLOR
	env.environment.background_color = Color(0.25, 0.25, 0.28)
	env.environment.ambient_light_color = Color(0.7, 0.7, 0.7)
	env.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	w.add_child(env)
	var sun := DirectionalLight3D.new()
	sun.rotation = Vector3(-0.8, 0.5, 0)
	w.add_child(sun)
	var cam := Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	var gy := 2.95
	var gx := gy * 230.0 / 250.0
	cam.size = gy * anims.size()
	w.add_child(cam)
	cam.position = Vector3(0, 0, 30)
	for r in anims.size():
		for i in n:
			var cell := Node3D.new()   # each cell looks down on its body a little, turned by --yaw
			w.add_child(cell)
			cell.position = Vector3((i - (n - 1) / 2.0) * gx, ((anims.size() - 1) / 2.0 - r) * gy - 1.05, 0)
			cell.rotation.x = 0.25
			var disc := MeshInstance3D.new()
			disc.mesh = CylinderMesh.new()
			disc.mesh.height = 0.01
			disc.mesh.top_radius = 1.0
			disc.mesh.bottom_radius = 1.0
			disc.position.y = -0.005
			cell.add_child(disc)
			var b: Node3D = KK.character(str(o.get("body", "skeleton_warrior")))
			cell.add_child(b)
			b.rotation.y = float(o.get("yaw", "0.6"))
			var sk: Skeleton3D = b.find_child("Skeleton3D", true, false)
			var arms: Array = ["sword", ""]
			for h in HOLD:
				if anims[r].contains(h):
					arms = HOLD[h]
			for s in 2:
				if arms[s] == "":
					continue
				var at := BoneAttachment3D.new()
				at.bone_name = ["handslot.r", "handslot.l"][s]
				sk.add_child(at)
				var g: Node3D = KK.gear(arms[s])
				g.scale = Vector3.ONE * 0.8
				g.basis = KK.grip(arms[s]) * g.basis
				at.add_child(g)
			var ap := AnimationPlayer.new()
			b.add_child(ap)
			ap.add_animation_library("", KK.library())
			ap.play(anims[r])
			ap.seek(ap.get_animation(anims[r]).length * i / maxf(1.0, n - 1.0), true)
			ap.pause()
	for f in 8:
		await process_frame
	vp.get_texture().get_image().save_png(str(o.get("out", "/tmp/sheet.png")))
	quit()
