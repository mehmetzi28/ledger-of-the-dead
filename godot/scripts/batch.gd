extends RefCounted
## Static scenery drawn in bulk: every mesh piece under a root that repeats (a hundred tufts of grass, forty pines,
## the reeds by the river) becomes one MultiMeshInstance3D per mesh and look, so the GPU draws it once instead of
## once a copy (and once again for every shadow pass). Only for things that never move after they are built: a
## piece under a node marked with meta "live" (a swinging bell, a flame) is left alone.

## Pieces smaller than this (their mesh's height in the world) cast no shadow: a tuft's shadow can't be seen from
## the map's height, but it costs a draw in every shadow pass.
const SMALL := 0.3


## Batches the meshes under root. min_n: a mesh needs at least this many copies to be worth a MultiMesh.
## cell: when the camera sees only a part of the place at a time, the copies of a mesh are kept in squares this wide, a
## batch each, so that those out of view are not drawn (a batch is drawn whole or not at all). 0: one batch for all.
## Returns how many pieces were folded in.
static func bake(root: Node3D, min_n := 3, cell := 0.0) -> int:
	var groups := {}   # key -> [mesh, material_override, overrides, cast, [Transform3D]]
	var found: Array = []
	_walk(root, Transform3D.IDENTITY, groups, found, cell)
	var folded := 0
	for key in groups:
		var g: Array = groups[key]
		var xs: Array = g[4]
		if xs.size() < min_n:
			continue
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.mesh = g[0]
		mm.instance_count = xs.size()
		var tall := 0.0
		for i in xs.size():
			tall = maxf(tall, (xs[i][0] * g[0].get_aabb()).size.y)
		var order := range(xs.size())
		if tall < SMALL:   # R100: small scenery in an even spread, so Gfx can draw only the first share of it
			var rng := RandomNumberGenerator.new()
			rng.seed = xs.size()
			for i in range(order.size() - 1, 0, -1):
				var j := rng.randi_range(0, i)
				var o = order[i]
				order[i] = order[j]
				order[j] = o
		for i in xs.size():
			mm.set_instance_transform(i, xs[order[i]][0])
		var mmi := MultiMeshInstance3D.new()
		mmi.multimesh = mm
		mmi.material_override = g[1]
		mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF if tall < SMALL else g[3]
		mmi.transparency = g[5]
		mmi.layers = g[6]
		if tall < SMALL:
			mmi.set_meta("small", true)
		if g[2] != null:   # per-surface materials, which a MultiMeshInstance can't hold: bake them into a copy of the mesh
			var m: Mesh = g[0].duplicate()
			for s in (g[2] as Array).size():
				if g[2][s] != null:
					m.surface_set_material(s, g[2][s])
			mm.mesh = m
		root.add_child(mmi)
		for x in xs:
			var mi: MeshInstance3D = x[1]
			mi.get_parent().remove_child(mi)
			mi.queue_free()
			folded += 1
	return folded


## Which square of that width a point lies in.
static func cell_of(at: Vector3, cell: float) -> Vector2i:
	return Vector2i(floori(at.x / cell), floori(at.z / cell)) if cell > 0.0 else Vector2i.ZERO


static func _walk(n: Node, t: Transform3D, groups: Dictionary, found: Array, cell: float) -> void:
	for ch in n.get_children():
		if not (ch is Node3D) or ch.has_meta("live") or not ch.visible or ch is CollisionObject3D or ch.is_queued_for_deletion():
			# (queued: the last place's pieces, freed at the end of this frame)
			continue
		var ct: Transform3D = t * ch.transform
		if ch is MeshInstance3D and ch.get_child_count() == 0 and ch.mesh != null and ch.skin == null \
				and ch.get_script() == null:
			var ov = null
			for s in ch.get_surface_override_material_count():
				var m: Material = ch.get_surface_override_material(s)
				if m != null:
					if ov == null:
						ov = []
						ov.resize(ch.get_surface_override_material_count())
					ov[s] = m
			var key := [ch.mesh.get_rid(), ch.material_override.get_rid() if ch.material_override else RID(), ov.map(func(m): return m.get_rid() if m else RID()) if ov != null else [], ch.cast_shadow, ch.transparency, ch.layers, cell_of(ct.origin, cell)].hash()
			if not groups.has(key):
				groups[key] = [ch.mesh, ch.material_override, ov, ch.cast_shadow, [], ch.transparency, ch.layers]
			groups[key][4].append([ct, ch])
		elif not (ch is MeshInstance3D):
			if ch is GeometryInstance3D or ch is Light3D or ch is Camera3D or ch.get_script() != null:
				continue   # particles, labels, lights and scripted nodes stay as they are (and what is under them)
			_walk(ch, ct, groups, found, cell)
