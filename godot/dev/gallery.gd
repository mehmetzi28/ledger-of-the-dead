extends SceneTree
## Art review: every creature body in a row, under the yard's light, saved as one picture.
## xvfb-run godot --path godot --rendering-driver opengl3 -s res://dev/gallery.gd -- --out=/tmp/gallery.png [--kits=0]

const Model = preload("res://scripts/model.gd")
const FigureS = preload("res://scripts/figure.gd")

const ROW := [
	["Ash Husk", "stone", "vanguard", false], ["Mother of Gates", "stone", "vanguard", true], ["Glass Sentinel", "glass", "vanguard", false],
	["Soul Tender", "glass", "mender", false], ["Grave Beetle", "chitin", "striker", false], ["Cinder Weaver", "chitin", "mender", true],
	["Lord of Flies", "chitin", "reaper", false], ["Hellhound", "fur", "striker", false], ["Tunnel Rat", "fur", "striker", true],
	["Chain Devil", "flesh", "vanguard", false], ["Thorn Troll", "flesh", "vanguard", false], ["Barrow Wight", "spirit", "striker", false],
	["The Echo", "spirit", "hexer", false], ["Skeleton", "bone", "vanguard", false], ["Imp", "flesh", "striker", false],
	["King of Hell", "flesh", "vanguard", true], ["Stone Gargoyle", "stone", "striker", false], ["The Hunger", "flesh", "striker", false],
]
# A10: the packs' people and your raised dead, in a second row (two of a kind side by side, to see them differ)
const ROW2 := [
	["Grave Knight", "metal", "vanguard", false], ["Grave Knight", "metal", "striker", false], ["Ghoul", "flesh", "reaper", false],
	["Ghoul", "flesh", "striker", true], ["Scarecrow", "wood", "striker", false], ["Scarecrow", "wood", "striker", false],
	["Cultist", "cloth", "reaper", false], ["Hedge Witch", "cloth", "hexer", false], ["Hedge Witch", "cloth", "mender", false],
	["Skeleton", "bone", "vanguard", false, true], ["Skeleton", "bone", "vanguard", false, true], ["Skeleton", "bone", "striker", false, true],
	["Skeleton", "bone", "striker", false, true], ["Skeleton", "bone", "striker", false, true], ["Skeleton", "bone", "reaper", false, true],
	["Skeleton", "bone", "hexer", false, true], ["Skeleton", "bone", "mender", false, true], ["Skeleton", "bone", "striker", true],
]

func _init() -> void:
	var out := "/tmp/gallery.png"
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--out="):
			out = a.substr(6)
		elif a == "--kits=0":
			Model.kits_on = false
	var vp := SubViewport.new()
	vp.size = Vector2i(3400, 1040)
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(vp)
	var w := Node3D.new()
	vp.add_child(w)
	var env := WorldEnvironment.new()
	env.environment = Environment.new()
	env.environment.background_mode = Environment.BG_COLOR
	env.environment.background_color = Color("14110f")
	env.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.environment.ambient_light_color = Color("5a5048")
	w.add_child(env)
	var sun := DirectionalLight3D.new()
	sun.rotation = Vector3(-0.9, 0.6, 0)
	sun.light_energy = 1.1
	w.add_child(sun)
	var cam := Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.size = 9.2
	cam.transform = Transform3D(Basis(), Vector3(0, 1.6 - 2.3, 4)).looking_at(Vector3(0, 0.55 - 2.3, 0))
	w.add_child(cam)
	for i in ROW.size():
		var r: Array = ROW[i]
		var u := {"kind": r[0], "mat": [r[1], "#8a7a6a"], "role": r[2], "key": "g%d" % i, "elite": r[3], "boss": r[0] == "King of Hell"}
		var rig = Model.new()
		rig.build(u, FigureS.kind_color(r[0], true), true)
		rig.position = Vector3(-9.2 + i * 1.08, 0, 0)
		rig.rotation.y = 0.5
		w.add_child(rig)
	var low := Node3D.new()   # a rig keeps its own height (it hovers or stands), so the second row hangs from this
	low.position.y = -2.4
	w.add_child(low)
	for i in ROW2.size():
		var r: Array = ROW2[i]
		var ally: bool = r.size() > 4
		var u := {"kind": r[0], "mat": [r[1], "#8a7a6a"], "role": r[2], "key": "d%d" % i, "elite": r[3]}
		var rig = Model.new()
		var c: Color = FigureS.kind_color(r[0], not ally)
		rig.build(u, c.lerp(FigureS.BONE, 0.35) if ally else c, not ally)
		rig.position = Vector3(-9.2 + i * 1.08, 0, 0)
		rig.rotation.y = 0.5
		low.add_child(rig)
	for f in 20:
		await process_frame
	vp.get_texture().get_image().save_png(out)
	print("GALLERY ", out)
	quit()
