extends RefCounted
## Effects from flipbook sheets of our own (art/vfx, rendered by dev/blender/effects.py): a hit's burst,
## a ward's ring, the smoke of a fall, the wisps of a raising. Each sheet is named NAME_COLSxROWS_FRAMES.png; an
## effect is a flat card that always faces the camera and steps through the frames once, then frees itself.
##
## Additive sheets (light: hits, rings, wisps) brighten what is behind them, so a tint colours them; mixed sheets
## (smoke, blood) are laid over like paint.

const DIR := "res://art/vfx/"
const MIXED := ["smoke", "blood"]

static var _sheets := {}   # name -> {tex, cols, rows, frames}
static var _scanned := false
static var made := 0       # for the smoke test


static func _scan() -> void:
	_scanned = true
	for f in ResourceLoader.list_directory(DIR):
		if f.get_extension() != "png":
			continue
		var parts := f.get_basename().split("_")
		if parts.size() < 3:
			continue
		var grid := parts[parts.size() - 2].split("x")
		if grid.size() != 2:
			continue
		var name := "_".join(parts.slice(0, parts.size() - 2))
		var tex = load(DIR + f)
		if tex is Texture2D:
			_sheets[name] = {"tex": tex, "cols": int(grid[0]), "rows": int(grid[1]), "frames": int(parts[parts.size() - 1])}


static func has(name: String) -> bool:
	if not _scanned:
		_scan()
	return _sheets.has(name)


static func names() -> Array:
	if not _scanned:
		_scan()
	return _sheets.keys()


## Plays sheet `name` once at `at` (world space): `size` metres across, over `t` seconds, tinted `tint`.
## `rise` lifts it while it plays.
static func play(parent: Node3D, name: String, at: Vector3, size := 1.0, tint := Color.WHITE, t := 0.45, rise := 0.0) -> void:
	if parent == null or not parent.is_inside_tree() or not has(name):
		return
	var sh: Dictionary = _sheets[name]
	var q := QuadMesh.new()
	q.size = Vector2(size, size)
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.blend_mode = BaseMaterial3D.BLEND_MODE_MIX if MIXED.has(name) else BaseMaterial3D.BLEND_MODE_ADD
	m.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.no_depth_test = true
	m.render_priority = 3
	m.albedo_texture = sh.tex
	m.albedo_color = tint
	m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	var cols: int = sh.cols
	var rows: int = sh.rows
	m.uv1_scale = Vector3(1.0 / cols, 1.0 / rows, 1.0)
	var mi := MeshInstance3D.new()
	mi.mesh = q
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(mi)
	mi.add_to_group("fight_fx")
	mi.global_position = at
	made += 1
	var frames: int = sh.frames
	var step := func(v: float) -> void:
		var i := mini(frames - 1, int(v))
		@warning_ignore("integer_division")
		m.uv1_offset = Vector3(float(i % cols) / cols, float(i / cols) / rows, 0.0)
	step.call(0.0)
	var tw := mi.create_tween().set_parallel(true)
	tw.tween_method(step, 0.0, float(frames), t)
	if rise != 0.0:
		tw.tween_property(mi, "global_position:y", at.y + rise, t).set_ease(Tween.EASE_OUT)
	tw.chain().tween_callback(mi.queue_free)
