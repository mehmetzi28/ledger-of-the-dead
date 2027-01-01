extends RefCounted
## Effects from flipbook sheets of our own (art/vfx, rendered by dev/blender/effects.py): a hit's burst,
## a ward's ring, the smoke of a fall, the wisps of a raising. Each sheet is named NAME_COLSxROWS_FRAMES.png; an
## effect is a flat card that always faces the camera and steps through the frames once, then frees itself.
##
## Additive sheets (light: hits, rings, wisps) brighten what is behind them, so a tint colours them; mixed sheets
## (smoke, blood) are laid over like paint.
##
## The effects of a raising (stream, stones, fire, dust, ember) need no sheet and are at the end.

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


# ---------- R117: soul-light in the stones of a floor, drawn by shader: no sheet, no light of its own
# It is drawn twice: just over the floor, and deep in the joints, where the stones themselves hide all but the gaps.
const LIFT := 0.05   # over the most raised of the flagstones
const DEEP := -0.058   # over the bed of most gaps, under the top of nearly every stone
const HEAD := "shader_type spatial;\nrender_mode unshaded, blend_add, cull_disabled, depth_draw_never, shadows_disabled, fog_disabled;\nuniform vec3 tint : source_color;\nuniform float power = 1.0;\ninstance uniform float deep = 0.0;\nfloat rnd(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }\n"
## A thread of it. UV.x: metres from its start, UV.y: across it, -1 to 1.
const STREAM := """
uniform float head;
uniform float tail;
void fragment() {
	float across = 1.0 - abs(UV.y);
	float near = smoothstep(head - 1.0, head, UV.x);
	float lit = smoothstep(head, head - 0.15, UV.x) * clamp((UV.x - tail) / 1.5, 0.0, 1.0);
	ALBEDO = mix(tint, vec3(1.0), deep * near * 0.4) * mix(pow(across, 7.0) * (0.35 + 0.4 * near) + across * across * 0.08, across * across * 1.6, deep);
	ALPHA = lit * power;
}
"""
## What it does where a body lies: it fills the joints of the stones there. ring: and lights a ring of old signs, one
## after the other from where the light came in (start, an angle), as far as lit (0 to 1).
const STONES := """
uniform float size;
uniform float ring;
uniform float start;
uniform float lit;
float line(vec2 p, vec2 a, vec2 b) {
	vec2 ab = b - a;
	return length(p - a - ab * clamp(dot(p - a, ab) / dot(ab, ab), 0.0, 1.0));
}
void fragment() {
	vec2 p = UV * 2.0 - 1.0;
	float r = length(p);
	float m = r * size * 0.5;
	float glow = exp(-m * m * 1.8) * smoothstep(1.0, 0.7, r) * mix(0.1, 1.1, deep);
	if (ring > 0.5) {
		float turn = fract((atan(p.y, p.x) - start) / TAU);
		float n = floor(size * 3.9);
		float id = floor(turn * n);
		float from_start = min(id + 0.5, n - id - 0.5) / n * 2.0;
		float on = smoothstep(from_start - 0.02, from_start + 0.1, lit * 1.12);
		float wide = (1.0 - 0.34 / size) - (1.0 - 0.9 / size);
		float v = (r - (1.0 - 0.62 / size)) / wide * 2.0;
		float u = (fract(turn * n) - 0.5) * TAU * r / n / wide * 2.0;
		float a = rnd(vec2(id, 5.0));
		float b = rnd(vec2(id, 9.0));
		float side = a > 0.5 ? 1.0 : -1.0;
		vec2 q = vec2(u, fract(a * 7.0) > 0.5 ? v : -v);
		float d = line(q, vec2(0.0, -0.7), vec2(0.0, 0.08));   // a stem, a bowl with a spark in it, one to three notches: of no alphabet
		d = min(d, q.y < 0.42 ? abs(length(q - vec2(0.0, 0.42)) - 0.34) : length(vec2(abs(q.x) - 0.34, q.y - 0.42)));
		d = min(d, length(q - vec2(0.0, 0.5)) - 0.03);
		for (float i = 0.0; i < 1.0 + floor(b * 3.0); i++) {
			d = min(d, line(q, vec2(0.2 * side, -0.2 - i * 0.2), vec2(0.46 * side, -0.12 - i * 0.2)));
		}
		float cut = smoothstep(0.13, 0.05, d);
		float rim = smoothstep(0.075, 0.03, abs(abs(v) - 1.0)) * step(0.16, rnd(vec2(floor(turn * n * 5.0), v > 0.0 ? 2.0 : 7.0)));
		float worn = mix(0.35, 1.0, rnd(floor(p * size * 9.0)));
		glow += on * mix((cut * 1.1 + rim * 0.3) * worn * mix(0.6, 1.0, b) + exp(-v * v * 1.6) * 0.05, exp(-v * v * 0.9) * 0.5, deep);
	}
	ALBEDO = tint * glow;
	ALPHA = power;
}
"""
## Low soul-fire along the ring.
const FIRE := """
float tongues(float x, float up, float n, float t) {   // pointed, each with its own height, leaning as it licks
	x = x * n + sin(t * 5.0 + x * 31.0) * up * 0.5;
	float id = mod(floor(x), n);
	float high = 0.35 + 0.65 * abs(sin(t * (3.0 + 3.0 * rnd(vec2(id, n))) + id * 2.4)) * rnd(vec2(id, 4.0));
	return step(up, high * (1.0 - abs(fract(x) * 2.0 - 1.0)));
}
void fragment() {
	float up = 1.0 - UV.y * 2.0;
	ALBEDO = tint * (tongues(UV.x, up, 37.0, TIME) + tongues(UV.x + 0.013, up, 23.0, TIME)) * 0.17 * (1.0 - up * 0.7);
	ALPHA = power;
}
"""
## A light seen through the ribs: always turned to the camera, over what hides it.
const EMBER := """
void vertex() {
	MODELVIEW_MATRIX = VIEW_MATRIX * mat4(INV_VIEW_MATRIX[0], INV_VIEW_MATRIX[1], INV_VIEW_MATRIX[2], MODEL_MATRIX[3]);
	POSITION = PROJECTION_MATRIX * (MODELVIEW_MATRIX * vec4(VERTEX, 1.0) + vec4(0.0, 0.0, 0.5, 0.0));
}
void fragment() {
	float r = length(UV * 2.0 - 1.0);
	ALBEDO = mix(tint, vec3(1.0), smoothstep(0.35, 0.0, r) * 0.6);
	ALPHA = pow(max(1.0 - r, 0.0), 2.2) * power;
}
"""

static var _shaders := {}


static func _lit(parent: Node3D, mesh: Mesh, code: String, at: Vector3, tint: Color) -> MeshInstance3D:
	if not _shaders.has(code):
		_shaders[code] = Shader.new()
		_shaders[code].code = HEAD + code
	var m := ShaderMaterial.new()
	m.shader = _shaders[code]
	m.set_shader_parameter("tint", tint)
	m.set_shader_parameter("power", 1.0)
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(mi)
	mi.global_position = at
	made += 1
	return mi


## The same once more, down in the joints.
static func _deep(mi: MeshInstance3D) -> void:
	var low := MeshInstance3D.new()
	low.mesh = mi.mesh
	low.material_override = mi.material_override
	low.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	low.position.y = DEEP - LIFT
	low.set_instance_shader_parameter("deep", 1.0)
	mi.add_child(low)


## A thread of light creeps along the joints from `from` to `to` (both on the floor) in `t` seconds, and after it is there
## its end follows. Frees itself.
static func stream(parent: Node3D, from: Vector3, to: Vector3, tint: Color, t: float) -> void:
	var way := to - from
	var n := maxi(2, roundi(way.length() / 0.3))
	var aside := way.cross(Vector3.UP).normalized()
	var turn := randf() * TAU
	var pts: Array[Vector3] = [Vector3.ZERO]
	for i in n:
		pts.append(way * (i + 1.0) / n + aside * 0.17 * sin(turn + i * 0.8) * sin(PI * (i + 1.0) / n))
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var far := 0.0
	for i in pts.size() - 1:
		var a := pts[i]
		var b := pts[i + 1]
		var l := a.distance_to(b)
		var side := aside * 0.3
		for c in [[a, -1, 0.0], [b, -1, l], [b, 1, l], [a, -1, 0.0], [b, 1, l], [a, 1, 0.0]]:
			st.set_uv(Vector2(far + c[2], c[1]))
			st.add_vertex(c[0] + side * c[1])
		far += l
	var mi := _lit(parent, st.commit(), STREAM, from + Vector3(0, LIFT, 0), tint)
	_deep(mi)
	var m: ShaderMaterial = mi.material_override
	m.set_shader_parameter("head", 0.0)
	m.set_shader_parameter("tail", -1.5)
	var tw := mi.create_tween()
	tw.tween_property(m, "shader_parameter/head", far + 0.1, t)
	tw.tween_property(m, "shader_parameter/tail", far, 0.45)
	tw.tween_callback(mi.queue_free)


## Light in the joints of the stones round `at`, `size` metres across; with a ring of signs at its edge when `t` is given:
## they light within `t` seconds, first where `from` is. Its "power" (0 to 1) is the caller's to turn, and so is its end.
static func stones(parent: Node3D, at: Vector3, size: float, tint: Color, t := 0.0, from := Vector3.ZERO) -> ShaderMaterial:
	var q := PlaneMesh.new()
	q.size = Vector2(size, size)
	var mi := _lit(parent, q, STONES, at + Vector3(0, LIFT, 0), tint)
	_deep(mi)
	var m: ShaderMaterial = mi.material_override
	m.set_shader_parameter("size", size)
	m.set_shader_parameter("ring", 1.0 if t > 0.0 else 0.0)
	if t > 0.0:
		m.set_shader_parameter("start", atan2(from.z - at.z, from.x - at.x))
		m.set_shader_parameter("lit", 0.0)
		mi.create_tween().tween_property(m, "shader_parameter/lit", 1.0, t)
	return m


## Low flames in a ring `size` metres across. "power" as above.
static func fire(parent: Node3D, at: Vector3, size: float, high: float, tint: Color) -> ShaderMaterial:
	var c := CylinderMesh.new()
	c.top_radius = size * 0.5
	c.bottom_radius = size * 0.5
	c.height = high
	c.cap_top = false
	c.cap_bottom = false
	c.radial_segments = 32
	c.rings = 0
	return _lit(parent, c, FIRE, at + Vector3(0, LIFT + high * 0.5, 0), tint).material_override


## Heavy dust that falls, from soot to ash: `n` shards out of the space between two places, drifting to the second.
static func dust(parent: Node3D, from: Vector3, to: Vector3, n: int) -> void:
	var p := CPUParticles3D.new()
	var way := to - from
	p.one_shot = true
	p.explosiveness = 0.7
	p.amount = n
	p.lifetime = 0.55
	p.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	p.emission_box_extents = Vector3(way.length() * 0.5 + 0.35, 0.14, 0.3)
	p.rotation.y = atan2(-way.z, way.x)
	p.direction = Vector3(1, 0.4, 0)
	p.spread = 50.0
	p.initial_velocity_min = 0.2
	p.initial_velocity_max = 0.9
	p.gravity = Vector3(0, -3.5, 0)
	p.scale_amount_min = 0.5
	p.scale_amount_max = 1.5
	p.angle_max = 360.0
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for c in [Vector2(-0.02, -0.007), Vector2(0.003, 0.012), Vector2(0.021, 0.002), Vector2(-0.02, -0.007), Vector2(0.021, 0.002), Vector2(0.006, -0.01)]:
		st.add_vertex(Vector3(c.x, c.y, 0))
	var m := StandardMaterial3D.new()
	m.vertex_color_use_as_albedo = true
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
	m.billboard_keep_scale = true
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	st.set_material(m)
	p.mesh = st.commit()
	var tones := Gradient.new()
	tones.interpolation_mode = Gradient.GRADIENT_INTERPOLATE_CONSTANT
	tones.offsets = PackedFloat32Array([0.0, 0.4, 0.75])
	tones.colors = PackedColorArray([Color(0.07, 0.065, 0.06), Color(0.22, 0.205, 0.185), Color(0.4, 0.38, 0.345)])
	p.color_initial_ramp = tones
	var fade := Gradient.new()
	fade.offsets = PackedFloat32Array([0.0, 0.45, 1.0])
	fade.colors = PackedColorArray([Color.WHITE, Color.WHITE, Color(1, 1, 1, 0)])
	p.color_ramp = fade
	p.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	p.position = parent.to_local((from + to) * 0.5)   # before it is in the tree: it emits at once
	parent.add_child(p)
	p.finished.connect(p.queue_free)
	made += 1


## One small soft light, `size` metres across, that swells and is gone in `t` seconds. It stays on `on`.
static func ember(parent: Node3D, on: Node3D, size: float, tint: Color, t: float) -> void:
	var q := QuadMesh.new()
	q.size = Vector2(size, size)
	var mi := _lit(parent, q, EMBER, on.global_position, tint)
	var m: ShaderMaterial = mi.material_override
	var tw := mi.create_tween()
	tw.tween_method(func(s: float) -> void:
		if is_instance_valid(on):
			mi.global_position = on.global_position
		m.set_shader_parameter("power", minf(s * 5.0, 1.0) * (1.0 - s * s) * 0.75), 0.0, 1.0, t)
	tw.tween_callback(mi.queue_free)
