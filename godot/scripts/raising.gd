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
var _beats: Array = []    # [when, what]
var _paint: Array = []    # the living shape's paints: [material, colour, its own light]
var _big := 1.0           # how much larger the living shape lay there
var _done := false
var _lamp: OmniLight3D


func _ready() -> void:
	at = corpse.global_position if corpse else body.global_position
	var keeps := not rig.boned()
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
		[RISE, func():
			rig.get_up(secs * (DROP - RISE) / 0.5 if how == "failed" else secs * (GO - RISE))
			snd_bones()]]
	if how == "failed":
		_beats.append([DROP, func():
			rig.drop()
			fx_light_out()
			fx_crumble()
			snd_crumble()])
	else:
		_beats.append([EMBER, func():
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
		rig.scale = Vector3.ONE * lerpf(_big, 1.0, smoothstep(RISE, GO, s))
	if how == "failed":
		body.position.y = at.y - 0.7 * smoothstep(0.8, 1.0, s)
	elif how == "reserve":
		body.position.y = at.y - 2.2 * smoothstep(GO, 1.0, s)
	elif go.is_valid():
		go.call(clampf((s - GO) / (1.0 - GO), 0.0, 1.0))


## At once: whoever rises stands where it belongs, and nothing of the scene is left.
func end() -> void:
	_finish(true)


func _finish(cut: bool) -> void:
	if _done:
		if cut:
			queue_free()
		return
	_done = true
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


# ------------------------------------------------------------------ what is seen of each beat (stand-ins: the VFX Artist)
## The light leaves your staff (or your lantern), runs along the floor to the body and stays over it.
func fx_light_runs(t: float) -> void:
	_lamp = OmniLight3D.new()
	_lamp.light_color = run
	_lamp.omni_range = 2.6
	_lamp.light_energy = 2.0
	add_child(_lamp)
	_lamp.global_position = from + Vector3(0, 0.5, 0)
	var tw := create_tween()
	tw.tween_property(_lamp, "global_position", at + Vector3(0, 1.3, 0.3), t).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tw.tween_property(_lamp, "light_color", glow, 0.1)
	var puffs := create_tween()
	for i in 6:
		puffs.tween_callback(func(): Vfx.play(self, "wisp", from.lerp(at, (i + 1) / 6.0) + Vector3(0, 0.25, 0), 0.8, Color(run, 0.7), 0.4))
		puffs.tween_interval(t / 6.0)


## The living shape falls to dust.
func fx_dust() -> void:
	Vfx.play(self, "smoke", at + Vector3(0, 0.35, 0), 1.9, Color(0.4, 0.37, 0.32, 0.85), 0.5, 0.3)


## A great one: a ring on the floor round it.
func fx_ring() -> void:
	var mid: Vector3 = rig.j.torso.global_position   # (a body on its back lies beside where its feet were)
	Vfx.play(self, "fire_ring", Vector3(mid.x, at.y + 0.2, mid.z), 3.4 if great == "boss" else 2.4, glow, 0.8)


## The heart lights in its ribs (a great one's torc catches it).
func fx_ember() -> void:
	Vfx.play(self, "stars" if great != "" else "wisp", rig.j.torso.global_position, 1.3 if great != "" else 1.0, glow, 0.5)


## It failed: the bones are only bones.
func fx_crumble() -> void:
	Vfx.play(self, "smoke", at + Vector3(0, 0.25, 0), 1.3, Color(0.4, 0.38, 0.34, 0.7), 0.5, 0.15)


## To the Reserve: back into the ground, in green light.
func fx_sinks() -> void:
	Vfx.play(self, "wisp", at + Vector3(0, 0.5, 0), 1.7, Color(glow, 0.9), 0.7)


func fx_light_out() -> void:
	create_tween().tween_property(_lamp, "light_energy", 0.0, 0.25)


# ------------------------------------------------------------------ and what is heard (stand-ins: the SFX Designer)
func snd_bones() -> void:   # they gather
	Sound.play("crumble", -10.0, 1.25)


func snd_ember() -> void:   # one is up: short and soft, for each of them
	Sound.play("ember", -8.0)


func snd_crumble() -> void:
	Sound.play("crumble", -5.0, 0.9)


func snd_boss() -> void:   # one low hit
	Sound.play("boss", -4.0, 0.7)
