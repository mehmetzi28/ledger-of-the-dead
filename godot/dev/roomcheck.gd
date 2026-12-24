extends RefCounted
## The rooms of every gate by night, as they fall in the nights' own plans (part of --smoke --night): each keeps to itself,
## its doors can be reached on flat floor, and what stands in its corners stands on its floor.


static func run(gates: Dictionary) -> String:
	for gate in gates:
		var bad := _gate(gate, gates[gate][0], gates[gate][1])
		if bad != "":
			return bad
	return ""


static func _gate(gate: int, rules_of: GDScript, place_of: GDScript) -> String:
	var looks := {}
	for night in 6:
		var place: Node3D = place_of.new()
		var bad := _night(gate, night, rules_of.new(), place, looks)
		place.free()
		if bad != "":
			return bad
	return "" if looks.size() >= 7 else "gate %d has only %d shapes of room" % [gate, looks.size()]


static func _night(gate: int, night: int, rules: RefCounted, place: Node3D, looks: Dictionary) -> String:
	rules.start(night, 31 + night)
	if night > 0:   # with its side rooms
		rules.branch(31 + night)
		place.branch(rules)
	place.lay(rules.what)
	for i in place.spot.size():
		var where := "gate %d, night %d, the %s in place %d: " % [gate, night, rules.what[i], i]
		var home: Vector2i = place.built(place.spot[i])
		var bays: Array = place.room_bays(i)
		if night == 0:
			looks[str(bays.map(func(b): return [b - home, place._kind.get(b, "#")]))] = true
		if not bays.has(home):
			return where + "no floor in the middle"
		for b in bays:
			for d in [Vector2i(1, 0), Vector2i(0, 1), Vector2i(-1, 0), Vector2i(0, -1)]:
				if not place._bays.get(b + d, -1) in [-1, i]:
					return where + "open to the next room at %s" % b
		for to in rules.to[i]:
			var way: Array = place.way(i, to)
			for k in way.size() - 1:
				for n in 21:
					var p: Vector3 = way[k].lerp(way[k + 1], n / 20.0)
					if not place._bays.has(place.bay_of(p)) or place.ground_y(p) != 0.0:
						return where + "no flat floor on the way to %d, at %s" % [to, p]
		for c in [Vector3(-3.6, 0, -2.4), Vector3(3.6, 0, -2.4), Vector3(-3.6, 0, 2.4), Vector3(3.6, 0, 2.4)]:
			var at: Vector3 = place.room_at(i) + place.put(i, c)
			if place._bays.get(place.bay_of(at), -9) != i:
				return where + "what stands at %s would stand outside, at %s" % [c, at]
	return ""
