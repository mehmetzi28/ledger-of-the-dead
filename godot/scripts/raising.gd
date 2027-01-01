extends Node3D
## R117: one of the dead gets up where it fell, by day (arena.gd) and at night (night_place.gd). The rules have already
## decided how it ends; this only shows it, and nothing waits for it. end() puts everything where it belongs at once.
##
## The minion's own body plays the scene and then takes its place, so there is one body, never two: the living shape falls
## to dust, the bones it leaves are the ones that stand up. A body that keeps its shape (a beast, a golem, a shade, a boss)
## has no dust: the light reaches it and it gets up.
##
## Each beat has one call for what is seen (fx_) and one for what is heard (snd_), at the end of this file. What they make
## hangs on this node and goes with it. The call of the raise itself comes from the rules ("raise", "fail").

const Model = preload("res://scripts/model.gd")
const Vfx = preload("res://scripts/vfx.gd")

## How long each kind takes, in seconds.
const SECS := {"failed": 0.9, "clean": 1.2, "plain": 1.4, "night": 1.6, "elite": 2.0, "boss": 3.0, "first": 3.0}
## When each beat comes, as a share of that.
const TAKE := 0.14    # the light is there: the living shape is gone, its bones lie there
const RISE := 0.21
const DROP := 0.6     # a failed one falls apart again
const EMBER := 0.71
const GO := 0.79      # it stands, and goes to its place
const SLOW := [0.17, 0.6]   # a boss, or the first of its kind: up sooner, and then it only stands there until GO
const GREEN := Color("7dff9a")
const PALE := Color("e2ecc8")
const WHITE := Color("ffffff")

var body: Node3D          # what stands in the field for it: a Figure, or a Model by itself
var rig: Model            # its shape
var corpse: Node3D        # what lay there before
var old: Model            # and its shape
var from := Vector3.ZERO  # where the light comes from
var at := Vector3.ZERO    # where it lies
var wait := 0.0
var secs := 1.4
var how := "raised"       # raised, failed, or reserve: it stands and sinks away again
var clean := false        # in one piece: no dust, up in one move
var great := ""           # elite or boss
var glow := GREEN         # the light on it
var run := GREEN          # the light on its way there
var go := Callable()      # go.call(0 to 1): on the way to its place. Without one it is let go as soon as it stands
var over := Callable()    # over.call(cut): it is done; cut: before its time

var _t := 0.0
var _next := 0
var _rise := RISE
var _ember := EMBER
var _up := GO             # it is upright
var _beats: Array = []    # [when, what]
var _paint: Array = []    # the living shape's paints: [material, colour, its own light]
var _big := 1.0           # how much larger the living shape lay there
var _done := false
var _lamp: OmniLight3D


func _ready() -> void:
	at = corpse.global_position if corpse else body.global_position
	var keeps := not rig.boned()
	if secs > 2.0:
		_rise = SLOW[0]
		_ember = SLOW[1]
		_up = SLOW[1]
	rig.lie(old._fell if keeps and old else ("fall_back" if clean else ""))
	if rig.j.has("ember"):
		rig.j.ember.visible = false
	if old:
		_paint = old.mats.map(func(m): return [m, m.albedo_color, m.emission_energy_multiplier])
		if keeps:
			_big = old.global_basis.get_scale().x / rig.global_basis.get_scale().x
			rig.scale = Vector3.ONE * _big
	_beats = [[0.0, func():
		fx_light_runs(secs * TAKE)
		if great == "boss" and how != "failed": snd_boss()],
		[TAKE, func():
			if not keeps and not clean: fx_dust()
			if great != "" and how != "failed": fx_ring()],
		[_rise, func():
			rig.get_up(secs * (DROP - RISE) / 0.5 if how == "failed" else secs * (_up - _rise))
			snd_bones()]]
	if how == "failed":
		_beats.append([DROP, func():
			rig.drop()
			fx_light_out()
			fx_crumble()
			snd_crumble()])
	else:
		_beats.append([_ember, func():
			if rig.j.has("ember"):
				rig.j.ember.visible = true
			fx_ember()
			snd_ember()])
		_beats.append([GO, func():
			fx_light_out()
			if how == "reserve": fx_sinks()])
	_show(0.0)


func _process(dt: float) -> void:
	if _done:
		return
	if not is_instance_valid(rig):   # its figure is gone, or has a new shape
		end()
		return
	_t += minf(dt, 0.05)   # the press that raised it also drew a page: that long frame is not taken from the scene
	var s := (_t - wait) / secs
	while _next < _beats.size() and s >= _beats[_next][0]:
		_beats[_next][1].call()
		_next += 1
	_show(s)
	if s >= (1.0 if go.is_valid() or how != "raised" else GO):
		_finish(false)


func _show(s: float) -> void:
	body.visible = s >= TAKE
	if is_instance_valid(corpse):
		var dark := clampf(s / TAKE, 0.0, 1.0)
		if rig.boned():
			for p in _paint:
				p[0].albedo_color = (p[1] as Color).lerp(Color(0.03, 0.03, 0.03, p[1].a), dark)
				p[0].emission_energy_multiplier = p[2] * (1.0 - dark)
		var gone := 1.0 if s < TAKE else (0.0 if not rig.boned() or clean else clampf(1.0 - (s - TAKE) / 0.1, 0.0, 1.0))
		corpse.visible = gone > 0.0
		old.scale.y = maxf(gone, 0.02)   # what is left of it settles into the floor
	if s < TAKE:
		return
	if _big != 1.0:
		rig.scale = Vector3.ONE * lerpf(_big, 1.0, smoothstep(_rise, _up, s))
	if how == "failed":
		body.position.y = at.y - 0.7 * smoothstep(0.8, 1.0, s)
	elif how == "reserve":
		body.position.y = at.y - 2.2 * smoothstep(GO, 1.0, s)
	elif go.is_valid():
		go.call(clampf((s - GO) / (1.0 - GO), 0.0, 1.0))


## It has stood there, and goes to its place.
func going() -> bool:
	return _next >= _beats.size()


## At once: whoever rises stands where it belongs, and nothing of the scene is left.
func end() -> void:
	_finish(true)


func _finish(cut: bool) -> void:
	if _done:
		if cut:
			queue_free()
		return
	_done = true
	if cut:
		snd_cut()
	if is_instance_valid(corpse):
		corpse.visible = false
	if is_instance_valid(body):
		body.visible = how == "raised"
	if is_instance_valid(rig):
		rig.scale = Vector3.ONE
		if rig.j.has("ember"):
			rig.j.ember.visible = true
		if cut and how == "raised":
			rig.on_feet()
	over.call(cut)
	if cut:
		queue_free()
	else:   # the last of the dust and the light still fades
		var tw := create_tween()
		tw.tween_interval(0.8)
		tw.tween_callback(queue_free)


# ------------------------------------------------------------------ what is seen of each beat
var _seen: Array = []   # the lights in the floor that burn until fx_light_out


## The light leaves your staff (or your lantern), creeps through the joints of the stones to the body and lights it.
func fx_light_runs(t: float) -> void:
	var mid := _mid(old if old else rig)
	Vfx.stream(self, from, mid, run, t)
	_seen = [Vfx.stones(self, mid, 2.2, glow)]
	_seen[0].set_shader_parameter("power", 0.0)
	create_tween().tween_property(_seen[0], "shader_parameter/power", 0.8, 0.15).set_delay(t * 0.8)
	_lamp = OmniLight3D.new()
	_lamp.light_color = glow
	_lamp.light_cull_mask = 2   # bodies only: the floor has its own light
	_lamp.omni_range = 1.9
	_lamp.light_energy = 0.0
	_lamp.set_meta("gfx_e", 1.4)   # where few lights may burn it takes the place of the one on your staff, never a torch's
	add_child(_lamp)
	_lamp.global_position = mid + Vector3(0, 1.1, 0.5)
	create_tween().tween_property(_lamp, "light_energy", 2.0, 0.15).set_delay(t * 0.8)


## The floor between where it lies and where it will stand (on its back it lies beside where its feet were).
func _mid(m: Model) -> Vector3:
	var p := at.lerp(m.j.torso.global_position, 0.35)
	return Vector3(p.x, at.y, p.z)


## The living shape falls to dust, and the dust goes over to its bones.
func fx_dust() -> void:
	var bones: Vector3 = rig.j.torso.global_position
	var chest: Vector3 = old.j.torso.global_position if old else bones
	chest.y = at.y
	bones.y = at.y
	Vfx.dust(self, chest + Vector3(0, 0.35, 0), bones + Vector3(0, 0.35, 0), 60)
	var tw := create_tween()
	for i in 3:
		tw.tween_callback(func(): Vfx.play(self, "smoke", chest.lerp(bones, i * 0.5) + Vector3(0, 0.15, 0), 1.7 - i * 0.2, Color(0.42, 0.385, 0.32, 1.0 - i * 0.2), 0.6, -0.1))
		tw.tween_interval(0.06)


## A great one: old signs light in the stones round it, with soul-fire along them.
func fx_ring() -> void:
	var boss := great == "boss"
	var wide := 3.6 if boss else 2.6
	var mid := _mid(rig)
	_seen.append(Vfx.stones(self, mid, wide, glow, secs * 0.25, from))
	if float(Gfx.cur.effects) > 0.5:
		var f := Vfx.fire(self, mid, wide - 0.2, 0.42 if boss else 0.28, glow)
		f.set_shader_parameter("power", 0.0)
		create_tween().tween_property(f, "shader_parameter/power", 1.0, secs * 0.25)
		_seen.append(f)


## The heart lights in its ribs.
func fx_ember() -> void:
	Vfx.ember(self, rig.j.torso, 0.8 if great != "" else 0.6, glow, 0.4)


## It failed: the bones are only bones.
func fx_crumble() -> void:
	var mid := _mid(rig) + Vector3(0, 0.4, 0)
	Vfx.dust(self, mid, mid, 24)


## To the Reserve: the ground takes it back, in green light.
func fx_sinks() -> void:
	var m := Vfx.stones(self, _mid(rig), 2.2, glow)
	create_tween().tween_property(m, "shader_parameter/power", 0.0, 0.7).set_ease(Tween.EASE_IN)


## It goes out. Of a failed one it gutters: almost gone, once more, gone.
func fx_light_out() -> void:
	for m in _seen + [_lamp]:
		var what := "light_energy" if m == _lamp else "shader_parameter/power"
		var full: float = m.get(what)
		var tw := create_tween()
		if how == "failed":
			tw.tween_property(m, what, full * 0.15, 0.05)
			tw.tween_property(m, what, full * 0.7, 0.06)
		tw.tween_property(m, what, 0.0, 0.12 if how == "failed" else 0.25)


# ------------------------------------------------------------------ and what is heard
## Several at once (wait): the bones gather once, for the first, and each of the others has one sound only, softer.
func snd_bones() -> void:   # they drag and lock together, just before the ember
	if wait > 0.0:
		return
	if secs > 2.0:   # a slow one: twice, the second time for good
		Sound.play("bones", -3.0, 0.75)
		create_tween().tween_callback(Sound.play.bind("bones", 0.0, 0.85)).set_delay(secs * (_ember - _rise) - 0.73)   # (they lock on the ember)
	else:   # the bones lock 0.62 s into the take
		Sound.play("bones", 0.0, 1.0 if how == "failed" else clampf(0.62 / (secs * (EMBER - RISE) - 0.08), 0.75, 1.25))


func snd_ember() -> void:   # one is up: short and soft, for each of them
	Sound.play("breath", -4.0 if wait > 0.0 else 0.0)


func snd_crumble() -> void:   # the bones drop and the breath goes out
	if wait == 0.0:
		Sound.cut(["bones"])   # they never lock
	Sound.play("bonefall", -4.0 if wait > 0.0 else 0.0)


func snd_boss() -> void:   # one low hit
	Sound.play("boss", -4.0, 0.7)


func snd_cut() -> void:   # skipped: nothing of it sounds on in the next room
	Sound.cut(["raise", "bones", "breath", "bonefall", "boss"])
