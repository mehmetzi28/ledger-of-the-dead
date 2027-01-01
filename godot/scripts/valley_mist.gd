extends MeshInstance3D
## R120: the mist the valley fades into. One mesh, one draw: a collar that lies on the outer cells of the land and runs on
## past its cut edge, and two sheets hanging over it, each higher one beginning further out, so none comes between the
## camera and a place even at its flattest. It is coloured by hand from the hour's own light and thins out to nothing, so it
## has no edge of its own. The scene's fog lies on it as on the land: in foggy weather the land would else stand out pale
## against it. Low graphics: the collar alone, standing still.

const FogBank = preload("res://scripts/fog_bank.gd")
# the land's grid, as world.gd builds it
const STEP := 0.3
const W := 74
const D := 64
const EDGE := Vector2(W, D) * STEP / 2.0   # the cut edge
const INNER := Vector2(9.4, 8.4)   # where the mist begins: no place lies past it
const SLOPE := 2.9   # past the edge the collar comes down from the hills this far out
const FAR := 14.0   # and has thinned to nothing this far out
const SHEETS := [0.5, 1.2]
const LEAN := 2.1   # how much further out a sheet begins for each unit of its height (at the flattest view it hides 2.05)
const WATER := -0.075
const MOUTHS := [Vector2(10, 0), Vector2(-6, 8.8)]   # where the river's water stops: solid there, clear of the siege camp 0.65 from the first
const CODE := """shader_type spatial;
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled;
uniform sampler2D clouds : filter_linear_mipmap, repeat_enable;
uniform vec3 mist : source_color;
uniform vec3 sky : source_color;
varying vec3 at;
void vertex() { at = VERTEX; }
void fragment() {
	float high = COLOR.r * 2.0;   // how high its sheet hangs; 0: the collar
	vec2 p = at.xz;
	vec2 past = max(abs(p) - INNER - high * LEAN, vec2(0.0));
	float out_by = length(max(abs(p) - EDGE, vec2(0.0)));
#ifdef STILL
	float c = smoothstep(0.1, 0.9, texture(clouds, p * 0.06).r);
#else
	vec2 go = vec2(TIME * 0.004, TIME * 0.0017) * (1.0 + high);
	float c = smoothstep(0.25, 0.75, texture(clouds, p * 0.05 + go + high * vec2(0.37, 0.61)).r * 0.65 + texture(clouds, p * 0.14 - go * 1.6 + high * vec2(0.71, 0.23)).r * 0.35);
#endif
	float fade = 1.0 - smoothstep(0.0, 1.0, pow(max(out_by - 1.2, 0.0) / (FAR - 1.2), 0.7));
	ALBEDO = mix(sky, mist * (0.7 + 0.4 * c), fade);
	if (high < 0.01) {
		float t = clamp(max(length(past / (EDGE - INNER)), COLOR.g), 0.0, 1.0);
		ALPHA = smoothstep(0.0, 1.0, t + (c - 0.5) * 2.0 * t * (1.0 - t)) * fade;   // wisps on the land, solid at its edge
	} else {
		ALPHA = smoothstep(0.0, 2.4, length(past)) * (0.2 + 0.4 * c) * fade;
	}
}
"""
## A place not found yet: a patch of the same mist, thinning to nothing at the rim of world.gd's flat ellipsoid (HALF its
## size). The maps are seen without perspective, so how deep the ellipsoid is at a point follows from its corners alone.
const SOFT := """shader_type spatial;
render_mode unshaded, depth_draw_never, shadows_disabled;
uniform sampler2D clouds : filter_linear_mipmap, repeat_enable;
uniform vec3 mist : source_color;
const vec3 HALF = vec3(0.6, 0.25, 0.6);
varying vec3 at;
varying float deep;
void vertex() {
	at = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	deep = dot(VERTEX / HALF, normalize(INV_VIEW_MATRIX[2].xyz / HALF));
}
void fragment() {
	float c = smoothstep(0.25, 0.75, texture(clouds, at.xz * 0.16).r);
	ALBEDO = mist * (1.3 + 0.5 * c);
	ALPHA = clamp(deep * deep * (0.55 + 0.5 * c), 0.0, 0.8);
}
"""

static var _shaders := {}   # by whether it stands still
static var _soft: ShaderMaterial

var _mat := ShaderMaterial.new()
var _lands := {}


func _init() -> void:
	_mat.render_priority = -10   # before every other see-through thing: names, rings and signs lie over it
	material_override = _mat
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


func _ready() -> void:
	Gfx.changed.connect(_fit)


## The material of a place not found yet; air() colours it with the rest.
static func soft() -> ShaderMaterial:
	if _soft == null:
		_soft = ShaderMaterial.new()
		_soft.shader = Shader.new()
		_soft.shader.code = SOFT
	return _soft


## Lays it round the land: world.gd's _lands.
func build(lands: Dictionary) -> void:
	_lands = lands
	_fit()


## The hour's light, each frame: the sun's and the ambient colour, each times its energy, and the background.
func air(sun: Color, ambient: Color, background: Color) -> void:
	var c := (ambient + sun * 0.35) * 0.42
	var grey := c.get_luminance()
	c = c.lerp(Color(grey, grey, grey), 0.2)
	c *= minf(1.0, 0.4 / maxf(grey, 0.01))   # lightning lights it, but not to white
	c.b = minf(c.b, c.r * 1.2)   # never clear blue
	c += Color(0.03, 0.03, 0.03)   # (the picture's own contrast sinks the darkest hours)
	_mat.set_shader_parameter("mist", c)
	_mat.set_shader_parameter("sky", background)
	soft().set_shader_parameter("mist", c)


func _fit() -> void:
	if _lands.is_empty():
		return
	var low := float(Gfx.cur.effects) <= 0.5
	if not _shaders.has(low):
		var s := Shader.new()
		var code := CODE
		for k: String in ["INNER", "EDGE"]:
			var v: Vector2 = INNER if k == "INNER" else EDGE
			code = code.replace(k, "vec2(%.2f, %.2f)" % [v.x, v.y])
		code = code.replace("LEAN", "%.2f" % LEAN).replace("FAR", "%.2f" % FAR)
		s.code = code.replace("render_mode", "#define STILL\nrender_mode") if low else code
		_shaders[low] = s
	if FogBank._clouds == null:   # the fight's fog makes the texture with its first bank
		FogBank.new().free()
	_mat.shader = _shaders[low]
	for m: ShaderMaterial in [_mat, soft()]:
		m.set_shader_parameter("clouds", FogBank._clouds)
	_lay([] if low else SHEETS)


func _lay(sheets: Array) -> void:
	var h: PackedFloat32Array = _lands.h
	assert(h.size() == (W + 1) * (D + 1), "the land's grid has changed: STEP, W and D here follow world.gd")
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for x in W + 1:
		for z in D + 1:
			var p := Vector2(x - W / 2.0, z - D / 2.0) * STEP
			var mouth := 0.0
			for m: Vector2 in MOUTHS:
				mouth = maxf(mouth, smoothstep(1.6, 0.6, p.distance_to(m)))
			st.set_color(Color(0, mouth, 0))
			st.add_vertex(Vector3(p.x, maxf(h[x * (D + 1) + z], WATER) + 0.05, p.y))
	for x in W:
		for z in D:
			var mid := Vector2(x + 0.5 - W / 2.0, z + 0.5 - D / 2.0) * STEP
			var near := MOUTHS.any(func(m: Vector2): return mid.distance_to(m) < 1.85)
			if absf(mid.x) + STEP * 0.49 <= INNER.x and absf(mid.y) + STEP * 0.49 <= INNER.y and not near:
				continue
			var i := x * (D + 1) + z
			var q := [i, i + D + 1, i + D + 2, i + 1]
			for k: int in ([0, 1, 2, 0, 2, 3] if (x + z) % 2 else [0, 1, 3, 1, 2, 3]):   # split as the land's own cells are
				st.add_index(q[k])
	# past the edge: once round it, each corner of the grid carried straight out
	var rim: Array[int] = []
	for x in W:
		rim.append(x * (D + 1))
	for z in D:
		rim.append(W * (D + 1) + z)
	for x in range(W, 0, -1):
		rim.append(x * (D + 1) + D)
	for z in range(D, 0, -1):
		rim.append(z)
	var base := (W + 1) * (D + 1)
	st.set_color(Color(0, 0, 0))
	for far: float in [SLOPE, FAR]:
		for i in rim:
			@warning_ignore("integer_division")
			var p := Vector2(i / (D + 1) - W / 2.0, i % (D + 1) - D / 2.0) * STEP
			p *= (EDGE + Vector2(far, far)) / EDGE
			st.add_vertex(Vector3(p.x, 0.0, p.y))
	var n := rim.size()
	for j in n:
		var k := (j + 1) % n
		for v: int in [rim[j], rim[k], base + k, rim[j], base + k, base + j, base + j, base + k, base + n + k, base + j, base + n + k, base + n + j]:
			st.add_index(v)
	base += n * 2
	for y: float in sheets:
		st.set_color(Color(y / 2.0, 0, 0))
		var a := INNER + Vector2(y, y) * LEAN
		var b := EDGE + Vector2(FAR, FAR)
		for c: Vector2 in [a, b]:
			for s: Vector2 in [Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1), Vector2(-1, 1)]:
				st.add_vertex(Vector3(c.x * s.x, y, c.y * s.y))
		for j in 4:
			var k := (j + 1) % 4
			for v: int in [j, k, 4 + k, j, 4 + k, 4 + j]:
				st.add_index(base + v)
		base += 8
	mesh = st.commit()
