extends RefCounted
## --perfsweep[=FRAMES] on a shot: the frame with one kind of thing turned off at a time, so what costs the most shows in
## one run (docs/design/07-godot.md, frame cost). With a display the numbers are the whole frame (on the software
## renderer mostly pixels, like a weak chip); with --headless only the processor's work: scripts, animations, physics.
## Each line is the median frame, and what it saves against the frame with everything on.

const Model = preload("res://scripts/model.gd")


static func run(main: Node, field: Node, frames: int) -> void:
	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	Engine.max_fps = 0
	Gfx.testing = true
	var all := _under(field)
	var env: Environment = main.get_viewport().get_camera_3d().environment
	if env == null:
		env = main.get_viewport().get_camera_3d().get_world_3d().environment
	var root: Window = main.get_tree().root
	var bodies := all.filter(func(n): return n is Model)
	var in_body := func(n: Node) -> bool: return bodies.any(func(b): return b.is_ancestor_of(n))
	var things := {
		"nothing": [],
		"panels": [[main._ui, "visible", false]],
		"glow": [[env, "glow_enabled", false]],
		"grade": [[env, "adjustment_enabled", false]],
		"fog": [[env, "fog_enabled", false]],
		"sun and fill": _each(all.filter(func(n): return n is DirectionalLight3D), "visible", false),
		"field": [[field, "visible", false]],
		"msaa": [[root, "msaa_3d", Viewport.MSAA_DISABLED]],
		"half size": [[root, "scaling_3d_scale", root.scaling_3d_scale * 0.7]],
		"shadows": _each(all.filter(func(n): return n is Light3D and n.shadow_enabled), "shadow_enabled", false),
		"small lights": _each(all.filter(func(n): return n is OmniLight3D and not n.has_meta("key")), "visible", false),
		"bodies": _each(bodies, "visible", false),
		"particles": _each(all.filter(func(n): return n is CPUParticles3D or n is GPUParticles3D), "visible", false),
		"batches": _each(all.filter(func(n): return n is MultiMeshInstance3D), "visible", false),
		"pieces": _each(all.filter(func(n): return n is MeshInstance3D and not in_body.call(n)), "visible", false),
		"animations": _each(all.filter(func(n): return n is AnimationPlayer), "active", false),
		"3D view": [[root, "disable_3d", true]],
	}
	var base := 0.0
	for k in things:
		var was := []
		things[k] = things[k].filter(func(t): return is_instance_valid(t[0]))   # walkers come and go
		for t in things[k]:
			was.append(t[0].get(t[1]))
			t[0].set(t[1], t[2])
		var ms := await _median(main, frames)
		if k == "nothing":
			base = ms
		print("SWEEP %-13s %7.2f ms  saves %6.2f (%d)" % [k, ms, base - ms, things[k].size()])
		for i in was.size():
			if is_instance_valid(things[k][i][0]):
				things[k][i][0].set(things[k][i][1], was[i])
	var on := []   # the scripts last: which ones
	for n in _under(main):
		if n.is_processing() and n != main:
			on.append(n)
	var by := {}
	for n in on:
		var k: String = n.get_script().resource_path.get_file() if n.get_script() else n.get_class()
		by[k] = by.get(k, []) + [n]
	for k in by:
		by[k] = by[k].filter(func(n): return is_instance_valid(n))
		for n in by[k]:
			n.set_process(false)
		var ms := await _median(main, frames)
		print("SWEEP %-13s %7.2f ms  saves %6.2f (%d)" % [k, ms, base - ms, by[k].size()])
		for n in by[k]:
			if is_instance_valid(n):
				n.set_process(true)


static func _each(ns: Array, prop: String, v) -> Array:
	return ns.map(func(n): return [n, prop, v])


static func _under(n: Node) -> Array:
	var out := []
	var st: Array = [n]
	while not st.is_empty():
		var x: Node = st.pop_back()
		out.append(x)
		st.append_array(x.get_children())
	return out


## The median frame; with --headless, where a frame waits out the clock, the time the main thread really worked (Linux).
static func _median(main: Node, frames: int) -> float:
	var ts := []
	var headless := DisplayServer.get_name() == "headless"
	for i in 2:
		await main.get_tree().process_frame
	var t := _worked() if headless else float(Time.get_ticks_usec())
	for i in frames:
		await main.get_tree().process_frame
		var now := _worked() if headless else float(Time.get_ticks_usec())
		ts.append((now - t) / 1000.0)
		t = now
	ts.sort()
	return ts[ts.size() >> 1]


static func _worked() -> float:
	return float(FileAccess.open("/proc/self/schedstat", FileAccess.READ).get_line().get_slice(" ", 0)) / 1000.0
