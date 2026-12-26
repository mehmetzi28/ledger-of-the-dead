extends "res://scripts/night_place.gd"
## The Sunken Crypt by night: eight drowned halls, the stair, and the Warden at the last door.

const J1 := Vector2i(12, -4)
const J2 := Vector2i(12, 4)
const BEND := Vector2i(24, 4)


func _init() -> void:
	spot = [Vector2i(0, 0), Vector2i(6, 0), Vector2i(6, -4), Vector2i(6, 4), Vector2i(18, -4), Vector2i(12, 0), Vector2i(18, 4), Vector2i(24, -4), Vector2i(24, 0)]
	turns = {"2-4": [], "2-5": [J1], "4-5": [J1], "3-5": [J2], "3-6": [], "5-6": [J2], "6-8": [BEND]}
	lanes = [[spot[0], spot[1]], [spot[1], spot[2]], [spot[1], spot[3]], [spot[2], spot[4]], [spot[3], spot[6]], [J1, spot[5]], [J2, spot[5]],
		[spot[4], spot[7]], [spot[6], BEND], [BEND, spot[8]], [spot[7], spot[8]]]
	rubble = {"j1": [Vector2i(12, -3), 0.0], "j2": [Vector2i(12, 3), 0.0], "e68": [Vector2i(22, 4), PI / 2.0], "e78": [Vector2i(24, -2), 0.0]}
	hunter_unit = {"kind": "The Crypt Warden", "key": "warden", "boss": true, "role": "vanguard", "mat": ["metal", "#6a6a60"]}
	arch = "cry_door"
	pillars = ["pier", "pier_skulls"]
	shapes = {
		"stair": ["c####", "#####", "####."],
		"post": [".#####.", "#######", ".#####."],
		"supper": ["c#####c", "#######", "c#####c"],
		"flood": ["CvvvvvC", "vvvvvvv", "vv###vv", "vv###vv", "CvvvvvC"],
		"chapel": ["..^^^..", ".#####.", ".#####.", ".#####.", "..###.."],
		"graves": ["#####..", "#####..", "#######", "..#####", "..#####"],
		"vault": ["c###c", "#####", "#####", "#####", "c###c"],
		"cells": ["#########", "#########", "..#####.."],
		"door": ["..^^^..", "^^^^^^^", "#######", "#######", ".#####."]}
	tall = {"stair": 1.25, "chapel": 1.35, "cells": 0.82, "vault": 1.15, "post": 0.9, "door": 1.35}
	puts = {"chapel": {"back": true, "br": Vector3(-3.6, 0, -2.4)}, "door": {"br": Vector3(1.25, 0, 0)}}   # the last door: clear of the alcove's corner
	clutter = [["coffin", 0.45], ["urn", 0.7], ["skulls", 0.55], ["sitting_dead", 0.8], ["drowned_stump", 0.6], ["coffin_effigy", 0.5], ["jars", 0.8], ["debris", 0.6], ["candles_slab", 0.7]]
	pit = {"flood": "water"}
	walls = {"": ["room_wall", "room_wall_niche", "room_wall_cracked"], "passage": ["room_wall", "room_wall_tombs", "room_wall_cracked", "room_wall_skulls", "room_wall"],
		"stair": ["room_wall", "room_wall_buttress", "room_wall_cracked"], "post": ["room_wall_arms", "room_wall", "room_wall_cell"],
		"flood": ["room_wall_cracked", "room_wall_earth", "room_wall_fallen", "room_wall"], "chapel": ["room_wall_saint", "room_wall", "room_wall_window", "room_wall_niche"],
		"graves": ["room_wall_tombs", "room_wall_earth", "room_wall_tombs", "room_wall_cracked"], "vault": ["room_wall_blocked", "room_wall_buttress", "room_wall"],
		"cells": ["room_wall_cell", "room_wall_chains", "room_wall_cell", "room_wall"], "door": ["room_wall_skulls", "room_wall_niche", "room_wall_buttress"]}
	paves = {"flood": [["flags_gone", 2], ["flags_split", 3], ["flags", 2]], "chapel": [["flags_grave", 2], ["flags_c", 4], ["flags_b", 4]], "graves": [["dirt", 5], ["dirt_bones", 2], ["flags_gone", 2], ["flags_grave", 2]],
		"vault": [["slab", 6], ["slab_cracked", 2]], "cells": [["flags_b", 5], ["flags_drain", 2], ["flags_split", 2]], "door": [["flags_c", 5], ["flags_carved", 2], ["flags_b", 3]]}


func _room_stair(r: Node3D, _i: int) -> void:
	_own("dead_stair", Vector3(-3.4, 0, -1.4), 0.0, 0.62, r)
	_light_on(Vector3(-3.4, 3.4, -0.6), Color("b8c8c0"), 5.5, 1.3, r)   # what is left of the day comes down with you
	_own("rubble_slope", Vector3(4.6, 0, -3.0), 0.4, 0.6, r)
	_own("debris", Vector3(3.6, 0, 2.8), 1.4, 0.6, r)
	_own("skull_candle", Vector3(2.2, 0, -3.1), 0.2, 0.6, r)


func _room_post(r: Node3D, i: int) -> void:
	_own("arms_rack", Vector3(3.9, 0, -3.15), 0.0, 0.62, r)
	_own("fire_bowl", Vector3(5.2, 0, -2.6), 0.0, 0.7, r)
	_light_on(Vector3(5.2, 1.2, -2.4), Color("ff9a50"), 4.6, 1.2, r)
	_own("table", Vector3(-4.2, 0, -2.7), 0.1, 0.6, r)
	_own("stool", Vector3(-3.4, 0, -1.8), 0.3, 0.6, r)
	_own("shield_pavise", Vector3(-5.4, 0.1, 2.6), 1.2, 0.7, r)
	_stand(i, "Skeleton Guard", Vector3(3.0, 0, -2.0), -0.6)
	_stand(i, "Skeleton Guard", Vector3(4.6, 0, 1.7), -1.9)


func _room_supper(r: Node3D, i: int) -> void:
	_flooded(i, 0.1, 0.5)
	_own("table", Vector3(3.6, 0, -1.9), 0.0, 1.05, r)
	_candles(Vector3(3.6, 0.78, -1.9), 3, r)
	for k in 3:
		_stand(i, ["Crypt Ghoul", "Drowned Priest", "Crypt Ghoul"][k], Vector3(2.7 + k * 0.95, 0, -2.85), 0.0)
	_stand(i, "Crypt Ghoul", Vector3(5.6, 0, -1.8), -PI / 2.0)
	_own("chair", Vector3(1.6, 0, -1.9), PI / 2.0, 0.75, r)
	_frame(r, Vector3(3.6, 1.62, -3.5))
	_own("cabinet", Vector3(-4.7, 0, -3.1), 0.0, 0.7, r)
	_own("jar", Vector3(-3.4, 0, -3.1), 0.0, 0.7, r)
	_own("barrel", Vector3(-5.3, 0, 2.7), 0.0, 0.6, r)


## The family's portrait: a tall man with keys, almost too dark to see.
func _frame(r: Node3D, at: Vector3) -> void:
	for f in [[Vector3(1.36, 1.06, 0.06), Color("5a4426"), 0.0], [Vector3(1.18, 0.88, 0.07), Color("0d0b09"), 0.005]]:
		var b := BoxMesh.new()
		b.size = f[0]
		var n := MeshInstance3D.new()
		n.mesh = b
		n.material_override = _look(f[1], 0.6)
		n.position = at + Vector3(0, 0, f[2])
		r.add_child(n)
	var q := QuadMesh.new()
	q.size = Vector2(0.8, 0.8)
	var m := StandardMaterial3D.new()
	m.albedo_texture = load("res://art/pics/The Crypt Warden.png")
	m.albedo_color = Color(0.55, 0.48, 0.4)
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	var p := MeshInstance3D.new()
	p.mesh = q
	p.material_override = m
	p.position = at + Vector3(0, 0, 0.05)
	p.set_meta("secret", true)
	r.add_child(p)


func _room_flood(r: Node3D, _i: int) -> void:
	for p in [Vector3(-4.9, 0, -2.8), Vector3(-3.2, 0, 2.9), Vector3(4.9, 0, 2.6)]:
		_own("drowned_column" if p.x < -4 else "drowned_stump", p, p.x, 0.9, r)
	_own("reeds", Vector3(-5.2, 0, 1.9), 0.0, 0.7, r)
	var c := _own("crown", Vector3(3.6, 0.72, -2.0), 0.4, 1.5, r)
	if c:
		c.name = "Crown"
		c.rotation.x = 0.3
		_light_on(Vector3(3.6, 1.4, -2.0), Color("ffd070"), 3.0, 1.8, r).name = "Glint"
	_own("coffin", Vector3(1.9, 0.66, -3.0), 1.5, 0.45, r)


func _room_chapel(r: Node3D, _i: int) -> void:
	_own("altar_stone", Vector3(3.6, 0, -2.6), 0.0, 0.9, r)
	_own("calvary", Vector3(3.6, 0, -3.3), 0.0, 0.7, r)
	for k in 2:
		_own("bench_long", Vector3(3.4 + k * 0.2, 0, 1.9 + k * 1.0), 0.0, 0.7, r)
		_own("bench_long", Vector3(-3.6, 0, 1.9 + k * 1.0), 0.0, 0.7, r)
	_own("bench_broken", Vector3(-4.4, 0, -2.8), 0.5, 0.7, r)
	for k in 7:
		var c := _own(["candle", "candle_low", "candle"][k % 3], Vector3(1.9 + k * 0.55, 0.0, -1.7), k * 1.0, 0.5, r)
		c.set_meta("candle", true)
		_flames(c, false)
	_own("candle_stand", Vector3(5.5, 0, -2.4), 0.0, 0.7, r)


func _room_graves(r: Node3D, _i: int) -> void:
	for k in 8:
		var row := 1 if k > 3 else 0
		_own(["round", "lancet", "mourner", "shoulder", "broken", "round", "lancet", "wide"][k], Vector3(-5.3 + (k % 4) * 1.15, 0, -3.0 if row == 0 else 2.3), _rng.randf_range(-0.12, 0.12), 0.55, r)
	_own("open_grave", Vector3(3.5, 0, -2.2), 0.0, 0.75, r)
	_own("lancet", Vector3(3.5, 0, -3.35), 0.0, 0.7, r)
	_own("lancet", Vector3(5.1, 0, -3.3), 0.05, 0.7, r)
	_own("skull_candle", Vector3(4.5, 0, -2.9), 0.4, 0.55, r)
	_light_on(Vector3(4.4, 0.6, -2.7), Color("ffc080"), 2.6, 0.7, r)
	_own("spade", Vector3(2.1, 0, -2.7), 0.6, 0.7, r)
	_own("mourner", Vector3(4.4, 0, 2.6), 0.0, 0.6, r)


func _room_vault(r: Node3D, i: int) -> void:
	_own("gold_heap", Vector3(4.2, 0, -2.4), 0.3, 0.9, r)
	_own("chest_great", Vector3(2.5, 0, -3.0), 0.2, 0.7, r)
	_own("strongbox", Vector3(5.5, 0, -1.1), -0.4, 0.7, r)
	_own("coins", Vector3(2.9, 0, -1.7), 0.0, 0.8, r)
	_own("chalice", Vector3(3.5, 0, -1.5), 0.0, 1.2, r)
	_own("candlestick", Vector3(5.3, 0, 2.2), 0.0, 0.8, r)
	_own("shelf_arch", Vector3(-4.6, 0, -3.2), 0.0, 0.7, r)
	_own("strongbox", Vector3(-5.2, 0, 2.6), 0.5, 0.7, r)
	_light_on(Vector3(4.0, 1.4, -1.8), Color("e8d8a0"), 3.8, 0.8, r)
	_stand(i, "Skeleton Guard", Vector3(2.0, 0, -2.0), -0.4)
	_stand(i, "Crypt Legionnaire", Vector3(3.4, 0, -0.9), -0.7)
	_stand(i, "Skeleton Guard", Vector3(5.0, 0, 0.6), -1.4)


func _room_cells(r: Node3D, _i: int) -> void:
	for k in 4:
		_own("cage", Vector3(-5.0 + k * 1.35 + (2.6 if k > 1 else 0.0), 0, -2.9), 0.0, 0.8, r)
	_own("table", Vector3(4.4, 0, -2.6), 0.0, 0.62, r)   # the last cell: a desk, a book, and the one who wrote in it
	_own("books_candle", Vector3(4.9, 0.6, -2.6), 0.0, 0.6, r)
	_own("skull", Vector3(4.1, 0.6, -2.5), 0.3, 0.28, r)
	_own("bone_bits", Vector3(4.3, 0, -1.7), 0.0, 0.8, r)
	_own("ribcage", Vector3(4.2, 0.1, -3.2), 0.0, 0.5, r)
	_light_on(Vector3(4.9, 1.3, -2.3), Color("ffb060"), 3.8, 1.3, r)
	_light_on(Vector3(-3.4, 1.5, -1.9), Color("9fb0ac"), 3.6, 0.7, r)
	_own("chain", Vector3(-4.6, 0, 2.6), 0.0, 0.8, r)
	_own("keys", Vector3(-2.0, 1.5, -3.55), 0.0, 0.6, r)


func _room_door(r: Node3D, _i: int) -> void:
	_own("warden_gate", Vector3(3.7, 0, -2.9), 0.0, 0.95, r)
	for s in [-1.0, 1.0]:
		_own("fire_bowl", Vector3(3.7 + s * 2.0, 0, -2.2), 0.0, 0.6, r)
	_light_on(Vector3(3.7, 1.6, -1.6), Color("d8603a"), 5.0, 1.2, r)
	_own("pier_bound", Vector3(-5.4, 0, -3.0), 0.0, 0.5, r)
	_water(Vector3(-3.6, 0.03, 2.2), Vector2(3.6, 2.4), r, 0.55)
