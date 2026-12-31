extends MeshInstance3D
## The bank of fog round a fight's floor: it swallows the ragged edge, the gaps between the tiles and the empty space
## behind the walls. One mesh, one draw: a full sheet under the floor, and sheets above it with a hole where the fighters
## stand, each higher one beginning further out, so none comes between the camera and a fighter even at its flattest.
## The arena shows it in every fight; in those of a night walked through a gate it is the dark of the night's own rooms. It is coloured by hand (no light passes over it, no scene fog on it).

const HEIGHTS := [0.06, 0.35, 0.75, 1.25, 1.9]
const HEIGHTS_LOW := [0.06, 0.9]   # Low graphics: two, and they stand still
const FAR := 150.0
const LEAN := 1.7   # how much further out a sheet begins for each unit of its height
const CODE := """shader_type spatial;
render_mode unshaded, fog_disabled, cull_disabled, depth_draw_never, shadows_disabled;
uniform sampler2D clouds : filter_linear_mipmap, repeat_enable;
uniform vec3 deep : source_color;
uniform vec3 pale : source_color;
uniform vec3 glow : source_color;
uniform vec3 turned;   // what the weather has changed the scene's own fog by
uniform float wrath;   // 1 in a boss's second phase: the fog goes the red of dried blood, as bright as it was
uniform vec3 blood;
uniform vec4 inner;   // left, right, back, front: where the lowest sheet begins
uniform vec2 steep = vec2(1.0);   // how much faster it thickens on the left and at the back, where a sunk wall leaves the edge bare
uniform vec4 fires[4];   // place, and 1 when there is one
uniform float drift;
uniform float thick;
uniform float gap;
uniform float night;   // 1 in a night's fight: it closes in sooner and lies thicker
varying vec3 at;
void vertex() { at = VERTEX; }
void fragment() {
	float sheet = COLOR.r;   // 0: the one under the floor
	vec2 p = at.xz;
	vec2 lap = at.y < 0.2 ? steep : vec2(1.0);   // only the lowest sheet: a higher one would stand before the fighters
	vec2 out_by = max(max((vec2(inner.x, inner.z) - p) * lap, p - vec2(inner.y, inner.w)), vec2(0.0));
	float d = length(out_by);
	vec2 go = vec2(TIME * 0.006, TIME * 0.0025) * drift;
	float n = texture(clouds, p * 0.045 + go + sheet * vec2(0.37, 0.61)).r;
	float m = texture(clouds, p * 0.13 - go * 1.7 + sheet * vec2(0.71, 0.23)).r;
	float c = n * 0.65 + m * 0.35;
	float far = exp(-d * 0.09);
	vec3 col = mix(deep, pale, smoothstep(0.2, 0.9, c) * (0.2 + 0.8 * far));
	float lit = 0.0;
	for (int i = 0; i < 4; i++) {
		vec3 to = at - fires[i].xyz;
		lit += fires[i].w / (1.0 + dot(to, to) * 0.35);
	}
	col += glow * min(lit, 1.0) * (0.4 + c);
	col = mix(max(col + turned * (0.4 + c) * far, vec3(0.0)), dot(col, vec3(0.2126, 0.7152, 0.0722)) * blood, wrath);
	ALBEDO = col;
	if (sheet < 0.01) {
		ALBEDO *= mix(gap, 1.0, max(smoothstep(-0.2, 0.8, d), smoothstep(4.8, 6.0, -p.y)));   // a gap inside the floor is dark; past its edge the fog stands clear
		ALPHA = 1.0;
	} else {
		ALPHA = smoothstep(0.0, mix(1.4, 0.9, night), d - at.y * LEAN - (1.0 - c) * 0.6) * mix(0.96, mix(thick, 0.92, night), sheet) * (0.8 + 0.2 * c);
	}
}
"""

static var _shader: Shader
static var _clouds: ImageTexture

var _mat := ShaderMaterial.new()


func _init() -> void:
	if _shader == null:
		_shader = Shader.new()
		_shader.code = CODE.replace("LEAN", str(LEAN))
		var n := FastNoiseLite.new()
		n.seed = 11
		n.frequency = 0.022
		n.fractal_octaves = 4
		var im := n.get_seamless_image(128, 128)
		im.generate_mipmaps()
		_clouds = ImageTexture.create_from_image(im)
	_mat.shader = _shader
	_mat.render_priority = -10   # before every other see-through thing: rings, bars, signs and numbers lie over it
	_mat.set_shader_parameter("clouds", _clouds)
	material_override = _mat
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	visible = false


func _ready() -> void:
	Gfx.changed.connect(_fit)
	_fit()


## Few still sheets where the effects are turned low, all of them drifting elsewhere.
func _fit() -> void:
	var low := float(Gfx.cur.effects) <= 0.5
	_mat.set_shader_parameter("drift", 0.0 if low else 1.0)
	_mat.set_shader_parameter("thick", 0.9 if low else 0.7)
	_build(HEIGHTS_LOW if low else HEIGHTS)


const ROOM := Vector4(-7.4, 5.8, -7.4, 4.4)
const SUNK := Vector4(-7.2, 5.8, -4.3, 4.4)   # the back and the left wall sunk out of the camera's way: over the floor's bare edge
const RIFT := Vector4(-6.2, 6.2, -4.4, 4.4)
## Places whose fog is not simply their floor's colour: [fog, what the torches add].
const TINT := {
	1: [Color("272b22"), Color("1d2019")],   # the Crypt: cold and drowned
	3: [Color("292724"), Color("453d2e")],   # the Cathedral: plain grey, a little candle in it
	5: [Color("352d1c"), Color("4c3e22")],   # the Throne: ash with gold in it
	6: [Color("20231c"), Color("32482a")],   # the Abbey: ink and its green candles
}

var _inner := ROOM   # where it begins now
var _hanging := false
var _under := -0.62
var _wrath := 0.0

func _build(heights: Array) -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	_quad(st, Rect2(-FAR, -FAR, FAR * 2.0, FAR * 2.0), _under, 0.0)
	var hole := RIFT if _hanging else SUNK   # the smallest it gets: the shader keeps the rest clear
	for i in heights.size():
		var h: float = heights[i]
		var l: float = hole.x - h * LEAN
		var r: float = hole.y + h * LEAN
		var b: float = hole.z - h * LEAN
		var f: float = hole.w + h * LEAN
		var k := float(i + 1) / heights.size()
		_quad(st, Rect2(-FAR, -FAR, FAR * 2.0, b + FAR), h, k)
		_quad(st, Rect2(-FAR, f, FAR * 2.0, FAR - f), h, k)
		_quad(st, Rect2(-FAR, b, l + FAR, f - b), h, k)
		_quad(st, Rect2(r, b, FAR - r, f - b), h, k)
	mesh = st.commit()


func _quad(st: SurfaceTool, q: Rect2, y: float, k: float) -> void:
	st.set_color(Color(k, k, k))
	for c in [q.position, Vector2(q.end.x, q.position.y), q.end, q.position, q.end, Vector2(q.position.x, q.end.y)]:
		st.add_vertex(Vector3(c.x, y, c.y))


## The place (a gate's number, a row of Arena.THEMES), its torches, whether it is worn by moonlight, and whether it is a fight
## of a night: then what is left of its colour is little, as round the rooms you walked through.
func dress(gate: int, th: Array, torches: Array, moon: Color, night: bool) -> void:
	var own: Array = TINT.get(gate, [(th[0] as Color).lerp(th[3], 0.1), (th[3] as Color).darkened(0.65)])
	var pale: Color = own[0].lerp(moon, moon.a * 0.35)
	if night:
		pale = pale.darkened(0.3)
	_mat.set_shader_parameter("night", 1.0 if night else 0.0)
	_mat.set_shader_parameter("deep", Color(pale.darkened(0.68 if night else 0.6), 1.0))
	_mat.set_shader_parameter("pale", Color(pale, 1.0))
	_mat.set_shader_parameter("glow", (own[1] as Color).darkened(0.4) if night else own[1])
	var at := []
	for i in 4:
		at.append(Vector4(torches[i].position.x, torches[i].position.y, torches[i].position.z, 1.0) if i < torches.size() else Vector4.ZERO)
	_mat.set_shader_parameter("fires", at)
	_hanging = gate == 11
	_under = -2.4 if _hanging else -0.62
	_mat.set_shader_parameter("gap", 0.8 if _hanging else 0.3)
	_mat.set_shader_parameter("blood", (Vector3(1.05, 0.36, 0.27) if gate == 6 else Vector3(1.25, 0.3, 0.2)) * (1.3 if night else 1.0))   # the Abbey's own fog is the brightest: a duller red
	_fit()
	begin()


## A fight begins, in a place just dressed or in the same one again (a night has one room for all of its fights).
func begin() -> void:
	_wrath = 0.0
	_inner = RIFT if _hanging else ROOM
	step(0.0, Color(0, 0, 0, 0), false, true, true)   # its first frame is drawn before the first real step


## Each frame in a fight: how far the scene's own fog is from the place's, a boss in its second phase, and whether the
## back and the left wall stand.
func step(dt: float, off: Color, wrath: bool, back: bool, left: bool) -> void:
	_mat.set_shader_parameter("turned", Vector3(off.r, off.g, off.b) * 0.5)
	_wrath = move_toward(_wrath, 1.0 if wrath else 0.0, dt / 1.2)
	_mat.set_shader_parameter("wrath", _wrath)
	if not _hanging:
		var to := Vector4(ROOM.x if left else SUNK.x, ROOM.y, ROOM.z if back else SUNK.z, ROOM.w)
		_inner = _inner.lerp(to, 1.0 - exp(-dt * 10.0))
	_mat.set_shader_parameter("inner", _inner)
	_mat.set_shader_parameter("steep", Vector2(remap(_inner.x, ROOM.x, SUNK.x, 1.0, 2.2), remap(_inner.z, ROOM.z, SUNK.z, 1.0, 2.2)) if not _hanging else Vector2.ONE)
