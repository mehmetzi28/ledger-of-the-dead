extends Node3D
## R112: who moves about the town and the valley. In the town each of your dead has a trade by its role and by what is
## built (guards at the gates, blows at the forge, graves dug, rites, books), goes on an errand now and then and comes
## back; the first of them clear a building the siege burnt; the reserve keeps the wall; the apprentices study; the
## necromancer goes to the building you pick. In the valley raid parties camp where they fight, a siege marches by its
## road, nemeses wait, villagers and travellers go about, a pair of your dead walk the near roads.
##
## Everything comes from the state (game/living.gd); the only dice are this node's own.

const Model = preload("res://scripts/model.gd")
const FigureS = preload("res://scripts/figure.gd")
const Batch = preload("res://scripts/batch.gd")
const Dress = preload("res://scripts/dress.gd")
const SIZE := 0.56          # a fighter's size in the town
const VSIZE := 0.42         # and on the valley map
const PACE := 0.4           # world units a second (a stroll: the steps keep pace)
const POSE := 1.0 / 30.0    # C4: a body this small takes a new pose 30 times a second (it still moves every frame)
const CLEAR := 0.62         # how far round a building one walks
## role -> the buildings it works at, best first, and the work's word (living.gd JOBS) by building
const TRADES := {
	"vanguard": ["@gate"], "striker": ["war", "forge", "workshop"], "reaper": ["yard", "crypt", "ossuary"],
	"mender": ["embalm", "apoth", "temple"], "hexer": ["altar", "library", "temple"]}
const WORD := {"war": "drill", "forge": "forge", "workshop": "build", "yard": "bones", "crypt": "dig", "ossuary": "bones", "embalm": "tend",
	"apoth": "brew", "temple": "pray", "altar": "rite", "library": "study"}
const LIVING := [Color("6a5a44"), Color("5c5248"), Color("705a48"), Color("56503e")]

var world            # the world node (its positions, its pieces)
var hands: Array = []    # everyone who moves: see _hand
var _key := 0
var _rng := RandomNumberGenerator.new()
var _at := {}        # building key -> where it stands (the town)
var _shut := {}      # building key -> nobody works there (burnt, unpaid, not built)
var _jobs := {}      # the words
var _hero: Dictionary = {}
var _label: Label3D
var _crows: Array = []
var _camp := ""     # R118: the road the host stands on tonight, to see it march to another
var _t := 0.0
var _name_t := 0.0


func _ready() -> void:
	_label = Label3D.new()
	_label.font = preload("res://scripts/gothic.gd").strong_font()
	_label.font_size = 26
	_label.pixel_size = 0.009
	_label.outline_size = 10
	_label.outline_modulate = Color(0, 0, 0, 0.9)
	_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	_label.no_depth_test = true
	_label.render_priority = 6
	_label.outline_render_priority = 5
	_label.visible = false


func clear() -> void:
	_key = 0
	hands.clear()
	_crows.clear()
	_camp = ""
	_hero = {}
	if _label.get_parent():
		_label.get_parent().remove_child(_label)
	for c in get_children():
		c.queue_free()


func _notification(what: int) -> void:
	if what == NOTIFICATION_PREDELETE and is_instance_valid(_label) and _label.get_parent() == null:
		_label.free()


## How many of a crowd to draw at the graphics level's share of effects and scenery (never none).
static func _share(n: int) -> int:
	return maxi(mini(n, 3), ceili(n * float(Gfx.cur.effects)))


# ---------------------------------------------------------------- bodies
func _rig(u: Dictionary, foe: bool, living := false) -> Node3D:
	var m: Array = u.get("mat", []) if u.get("mat") is Array else []
	var col := Color(str(m[1])) if m.size() > 1 else FigureS.kind_color(str(u.get("kind", "")), foe)
	var rig = Model.new()
	rig.build(u, col if foe else col.lerp(FigureS.BONE, 0.35), foe)
	if living:   # the living's eyes do not burn, and they carry no blades to market
		for mi in rig.find_children("*", "MeshInstance3D", true, false):
			if str(mi.name).ends_with("_Eyes"):
				mi.visible = false
		for b in rig.find_children("*", "BoneAttachment3D", true, false):
			if str(b.bone_name).begins_with("handslot"):
				b.visible = false
	return rig


## One of the folk: n its node, rig its body, pts the way it still has to go, wait how long it stays, job the word for
## what it does, home the building (or "@gate", "@wall") it belongs to.
func _hand(u: Dictionary, at: Vector3, size: float, foe := false, living := false) -> Dictionary:
	var rig := _rig(u, foe, living)
	var n := Node3D.new()
	n.scale = Vector3.ONE * size * (1.15 if u.get("boss", false) else 1.0)
	n.position = at
	n.add_child(rig)
	add_child(n)
	if world.scene == "valley" or foe:   # a shadow this small is not worth its draws
		_no_shadow(rig)
	var h := {"n": n, "rig": rig, "pts": [] as Array[Vector3], "wait": _rng.randf_range(1.0, 9.0), "job": "", "home": "", "beat": _rng.randf_range(0.2, 1.6),
		"name": str(u.get("name", "")), "i": hands.size(), "face": NAN, "pace": PACE, "load": null, "out": false, "pose_t": hands.size() % 5 * POSE / 5.0}   # not all of them on one frame
	if rig._ap:
		rig._ap.callback_mode_process = AnimationMixer.ANIMATION_CALLBACK_MODE_PROCESS_MANUAL
	hands.append(h)
	return h


func _no_shadow(n: Node) -> void:
	for mi in n.find_children("*", "GeometryInstance3D", true, false):
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


## A lantern (or a torch) in its hand, for those who walk the walls and the roads at night.
func _lamp(h: Dictionary, light := false) -> void:
	var c := Color("ffc070")
	var b: MeshInstance3D = world._box(h.n, Vector3(0.09, 0.13, 0.09), Vector3(0.42, 0.62, 0.2), c)
	b.material_override = world._mat("lamp", c, 2.4, true)
	b.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	if light:
		world._light(h.n, c, Vector3(0.42, 0.8, 0.3), 0.55, 1.5)


## What it carries from one place to the next, seen only on the way.
func _load(h: Dictionary, prop: String, tall: float) -> void:
	var c: Node3D = Dress.piece(world, h.n, prop, Vector3(0, 0.62, 0.42), 0.0, tall)
	if c:
		c.visible = false
		h.load = c


# ---------------------------------------------------------------- the town
## at: building key -> where it stands; shut: those nobody works at; burnt: the one a siege took, or "".
func town(life: Dictionary, party: Dictionary, at: Dictionary, shut: Dictionary, burnt: String, sel: String, land_key: int) -> void:
	_jobs = life.get("jobs", {})
	var army: Array = party.get("army", []) if party.get("army") is Array else []
	var hero: Dictionary = party.get("hero", {}) if party.get("hero") is Dictionary else {}
	var siege := int((life.get("siege", {}) as Dictionary).get("in", -1))
	var looks := func(u): return [u.get("key"), u.get("kind"), u.get("mat"), u.get("role"), u.get("elite"), u.get("boss")]
	var key := [army.map(looks), (life.get("reserve", []) as Array).map(looks), life.get("appr", []), hero.get("gear"), siege, life.get("siege"), life.get("night"), life.get("dread"), land_key, float(Gfx.cur.effects)].hash()
	if key != _key:
		var was := {}   # those already about stay where they stand when the town changes round them
		for h in hands:
			if h.has("key"):
				was[h.key] = (h.n as Node3D).position
		var from := _camp
		clear()
		_key = key
		add_child(_label)
		_at = at
		_shut = shut
		_rng.seed = 95
		_town_folk(army, life, siege, burnt)
		_town_hero(hero, was)
		for h in hands:
			if h.has("key") and was.has(h.key) and str(h.home) != "@wall":
				h.n.position = was[h.key]
				h.pts = _way(h.n.position, _post(h))
				h.rig.stride(true, h.pace)
		if siege >= 0:
			_host(str((life.get("siege", {}) as Dictionary).get("road", "")), siege, life.get("night", false), from)
		_crow_ring(Vector3(-1.2, 2.6, -2.0), {"calm": 0, "uneasy": 2, "afraid": 4, "terror": 7}.get(str(life.get("dread", "")), 0), 3.4)
	visit(sel)


func _town_folk(army: Array, life: Dictionary, siege: int, burnt: String) -> void:
	var turn := {}
	var crew := 0
	for i in _share(army.size()):
		var u: Dictionary = army[i]
		var role := str(u.get("role", ""))
		var home := ""
		if burnt != "" and role != "vanguard" and crew < 3:   # the first of them put out the fire
			home = burnt
			crew += 1
		elif role == "vanguard" or (siege == 0 and i % 2 == 0):   # tonight every second one goes to the gates
			home = "@gate"
		else:
			var open: Array = (TRADES.get(role, TRADES.striker) as Array).filter(func(k): return _at.has(k) and not _shut.has(k))
			if open.is_empty():
				open = WORD.keys().filter(func(k): return _at.has(k) and not _shut.has(k))
			if not open.is_empty():
				home = open[int(turn.get(role, 0)) % open.size()]
				turn[role] = int(turn.get(role, 0)) + 1
		var h := _hand(u, Vector3.ZERO, SIZE)
		h.key = str(u.get("key", ""))
		h.home = home
		h.job = "guard" if home == "@gate" else ("repair" if home == burnt and burnt != "" else str(WORD.get(home, "walk")))
		h.n.position = _post(h)
		_face_post(h)
		if home == "@gate":
			_lamp(h, i < 4)
			h.rig.set_ready(siege == 0)
		elif home in ["workshop", "forge"] or h.job == "repair":
			_load(h, "box_small", 0.3)
		elif home in ["yard", "crypt", "ossuary"]:
			_load(h, "ribcage", 0.32)
	var res: Array = life.get("reserve", [])
	var n := _share(res.size()) if float(Gfx.cur.effects) > 0.5 else 0
	for i in n:   # the reserve on the wall, facing out; most on the side the living come by
		var h := _hand(res[i], Vector3.ZERO, SIZE * 0.92)
		h.key = str(res[i].get("key", ""))
		h.home = "@wall"
		h.job = "wall"
		var spot := _wall_spot(i, n, str((life.get("siege", {}) as Dictionary).get("road", "")))
		h.n.position = spot[0]
		h.post = spot[0]
		h.look = spot[1]
		_face_post(h)
		h.wait = _rng.randf_range(4.0, 16.0)
		_no_shadow(h.rig)
	for a in life.get("appr", []):
		var h := _hand({"key": a.get("key", ""), "name": a.get("name", ""), "kind": "Apprentice", "role": "mender", "mat": ["cloth", "#4a5246"]}, Vector3.ZERO, SIZE * 0.95, true, true)
		h.key = str(a.get("key", ""))
		h.home = "library" if _at.has("library") and not _shut.has("library") else ("altar" if _at.has("altar") else "")
		h.job = "study"
		h.n.position = _post(h)
		_face_post(h)


func _town_hero(hero: Dictionary, was: Dictionary) -> void:
	if hero.is_empty():
		return
	_hero = _hand(hero, world.tpos(50, 47) + Vector3(0.7, 0, 0.7), SIZE * 1.12)
	_hero.key = "p"
	_hero.home = "@hero"
	_hero.pace = 0.95
	_hero.job = ""
	_hero.wait = INF
	_hero.n.rotation.y = PI / 4.0
	if was.has("p"):
		_hero.n.position = was["p"]


## The necromancer walks to the building picked on the plan.
func visit(k: String) -> void:
	if _hero.is_empty() or k == "" or str(_hero.get("went", "")) == k or not world._town_at.has("@" + k):
		return
	var first: bool = not _hero.has("went")
	_hero.went = k
	var to: Vector3 = world._town_at["@" + k] + Dress.front(0.0, 1.0)
	if first and _hero.n.position.distance_to(to) > 0.1 and hands.size() > 0 and _t < 0.1:
		_hero.n.position = to   # the page opens with it already there
		return
	_hero.pts = _way(_hero.n.position, to)
	_hero.look = world._town_at["@" + k]
	_hero.rig.stride(true, _hero.pace)


## Where a hand stands at its work: spread along the building's face.
func _post(h: Dictionary) -> Vector3:
	var home := str(h.home)
	if h.has("post"):
		return h.post
	if home == "@gate":   # two by two on either side of the north and the south gate, inside
		var g := 0
		for o in hands:
			if o == h:
				break
			if o.home == "@gate":
				g += 1
		h.post = Vector3((0.5 + 0.42 * floorf(g / 4.0)) * (1.0 if g % 2 else -1.0), 0, 6.55 if (g >> 1) % 2 == 0 else -6.55)
		h.look = h.post + Vector3(0, 0, signf(h.post.z))
		return h.post
	if not _at.has(home):
		var ks := _spots()
		if ks.is_empty():
			return world.tpos(50, 60)
		home = ks[int(h.i) % ks.size()]
		h.home = home
	var c := 0
	for o in hands:
		if o == h:
			break
		if o.home == home:
			c += 1
	h.post = _at[home] + Dress.front([0.12, -0.42, 0.6, -0.8][c % 4], 1.12 + 0.12 * (c % 2))
	h.look = _at[home]
	return h.post


func _spots() -> Array:
	return _at.keys().filter(func(k): return not _shut.has(k))


func _face_post(h: Dictionary) -> void:
	if h.has("look"):
		var d: Vector3 = h.look - h.n.position
		h.n.rotation.y = atan2(d.x, d.z)


## The i-th of n on the wall: [where, what it looks at].
func _wall_spot(i: int, n: int, road: String) -> Array:
	var sides := [["grave", 7], ["river", 4], ["west", 4], ["north", 5]]
	var heavy: String = road if road in ["grave", "river", "north"] else ""
	var side: String = heavy if heavy != "" and i % 3 != 2 else str(sides[(i * 3 + 1) % 4][0] if heavy != "" else sides[i % 4][0])
	var t := ((i * 0.618) - floorf(i * 0.618)) * 2.0 - 1.0
	if n < 2:
		t = 0.4
	if absf(t) < 0.22:
		t = 0.3
	match side:
		"river": return [Vector3(5.3, 0, 5.2 * t), Vector3(9, 0, 5.2 * t)]
		"west": return [Vector3(-5.3, 0, 5.2 * t), Vector3(-9, 0, 5.2 * t)]
		"north": return [Vector3(4.2 * t, 0, -6.7), Vector3(4.2 * t, 0, -12)]
	return [Vector3(4.2 * t, 0, 6.7), Vector3(4.2 * t, 0, 12)]


## The way through the town: by its roads (world.town_way), stepping round whatever building stands on them.
func _way(a: Vector3, b: Vector3) -> Array[Vector3]:
	var raw: Array[Vector3] = [a]
	if a.distance_to(b) < 1.6:
		raw.append(b)
	else:
		raw.append_array(world.town_way(a, b))
	var out: Array[Vector3] = []
	for i in raw.size() - 1:
		out.append_array(_round(raw[i], raw[i + 1]))
		out.append(raw[i + 1])
	return out


## The points that carry the leg a-b round the buildings on it, each passed on the side it is nearer to already.
func _round(a: Vector3, b: Vector3) -> Array[Vector3]:
	var d := b - a
	var ln := d.length()
	var pts: Array[Vector3] = []
	if ln < 0.05:
		return pts
	var dir := d / ln
	var side := Vector3(dir.z, 0, -dir.x)
	var met: Array = []
	for k in world._town_at:
		if not str(k).begins_with("@"):
			continue
		var c: Vector3 = world._town_at[k]
		var along := (c - a).dot(dir)
		if along < 0.3 or along > ln - 0.3:
			continue
		var off := (c - a).dot(side)
		if absf(off) < CLEAR:
			met.append([along, c, -1.0 if off > 0.01 else 1.0])
	met.sort_custom(func(x, y): return x[0] < y[0])
	for m in met:
		for s in [-0.5, 0.5]:
			var p: Vector3 = m[1] + side * float(m[2]) * (CLEAR + 0.2) + dir * float(s)
			if (p - a).dot(dir) > 0.05 and (b - p).dot(dir) > 0.05:
				pts.append(p)
	return pts


# ---------------------------------------------------------------- the living at the walls
const HOST := [["Templar Shieldwall", "vanguard", "metal", "#6e6650"], ["Militia Spearman", "striker", "metal", "#5e5448"], ["Chaplain", "mender", "cloth", "#6e6450"],
	["Crossbowman", "striker", "wood", "#5a4a38"], ["Templar Shieldwall", "vanguard", "metal", "#6a604e"], ["Flagellant", "reaper", "flesh", "#7a5a48"]]


func _soldier(i: int, at: Vector3, size: float) -> Dictionary:
	var k: Array = HOST[i % HOST.size()]
	return _hand({"key": "host%d" % i, "name": "", "kind": k[0], "role": k[1], "mat": [k[2], k[3]]}, at, size, true)


## The camp of the living under the walls: fires and tents, and tonight the host itself drawn up before them.
## On the siege night itself (R118) it burns brighter between rows of torches, and when you choose another road the men
## run there round the walls (from: the road they stood on) and their tents go up as they come.
func _host(road: String, days: int, night := false, from := "") -> void:
	var march := night and from != "" and from != road and from != "all" and road != "all"
	if night:
		_camp = road
	for r in (["north", "river", "grave"] if road == "all" else [road]):
		var sd := Dress.side_of(r)
		var o: Vector3 = sd[0]
		var out: Vector3 = sd[1]
		var al: Vector3 = sd[2]
		if night and al.x > 0.5:   # beside its road, clear of the hero's plate and the guide's card
			o += al * CAMP_ASIDE
		var far := 2.0 if days == 0 else 2.6
		var camp := Node3D.new()
		add_child(camp)
		for i in 4 if days == 0 else 2:
			var at := o + out * (far + 0.35 * (i % 2)) + al * ((i - 1.5) * 1.25 if days == 0 else (i - 0.5) * 1.6)
			tent(camp, at, atan2(-out.x, -out.z) + 0.3 * (i % 2))
			var f := at - out * 0.5 + al * 0.5
			Dress.fire(world, camp, f, 0.2)
			if i % 2 == 0:
				world._light(camp, Dress.FLAME, f + Vector3(0, 0.5, 0), 2.6 if night else 0.9, 3.4 if night else 2.0)
		if night:
			for s in [-3.6, -2.9, -2.2, 2.2, 2.9, 3.6]:
				var t := o + out * 1.5 + al * float(s)
				world._cyl(camp, 0.02, 0.03, 0.6, t + Vector3(0, 0.3, 0), Dress.DARK_WOOD, 5)
				Dress.fire(world, camp, t + Vector3(0, 0.58, 0), 0.3)
		if march:
			camp.scale.y = 0.01
			camp.create_tween().tween_property(camp, "scale:y", 1.0, 0.5).set_delay(MARCH * 0.75).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		for i in (_share(6) if days == 0 else 2):
			var at := o + out * (far - 0.85 + 0.35 * (i % 2)) + al * ((i - 2.5) * 0.55)
			var h := _soldier(i, at, SIZE * 0.95)
			h.n.rotation.y = atan2(-out.x, -out.z)
			h.home = "@host"
			h.wait = _rng.randf_range(3.0, 9.0)
			if days == 0:
				h.rig.set_ready(true)
			if i % 2 == 0 or night:
				_lamp(h)
			if march:
				h.look = at - out
				_march_round(h, from, road, at)
				if i == 0:
					world._light(h.n, Dress.FLAME, Vector3(0, 1.4, 0), 2.2, 2.6)


const CAMP_ASIDE := 1.0
const MARCH := 1.6   # seconds from one road to another

## From its place on one road to `at` on another, outside the walls by the river side.
func _march_round(h: Dictionary, from: String, road: String, at: Vector3) -> void:
	var was := Dress.side_of(from)
	var now := Dress.side_of(road)
	var rel: Vector3 = at - now[0]
	h.n.position = was[0] + was[1] * rel.dot(now[1]) + was[2] * rel.dot(now[2])
	var pts: Array[Vector3] = []
	for z in ([-8.4, 8.4] if from == "north" else [8.4, -8.4]):
		if "river" in [from, road] and signf(z) != (-1.0 if "north" in [from, road] else 1.0):
			continue
		pts.append(Vector3(7.0, 0, z))
	pts.append(at)
	var way := 0.0
	var p: Vector3 = h.n.position
	for q in pts:
		way += p.distance_to(q)
		p = q
	h.pts = pts
	h.pace = way / MARCH
	h.rig.stride(true, h.pace)


func tent(p: Node3D, at: Vector3, yaw: float, s := 1.0) -> void:
	world._kit_h(p, "own/tent", at, yaw, 0.62 * s)


# ---------------------------------------------------------------- the valley
var _web := {}   # the world's data, for the roads travellers take


func valley(w: Dictionary) -> void:
	var life: Dictionary = w.get("life", {})
	var nodes := {}
	for n in w.get("nodes", []):
		nodes[str(n.id)] = n
	var seen := nodes.keys().filter(func(k): return nodes[k].seen)
	var key := [life, seen, nodes.values().map(func(n): return n.get("st")), w.get("enc"), float(Gfx.cur.effects)].hash()
	if key == _key:
		return
	clear()
	_key = key
	add_child(_label)
	_rng.seed = 1121
	_web = {"nodes": nodes, "roads": (w.get("roads", []) as Array).filter(func(r): return r[3])}
	var pos := func(id: String) -> Vector3: return world.vpos(nodes[id].x, nodes[id].y)
	for s in life.get("squads", []):
		_squad(s, pos.call(str(s.at)))
	for a in life.get("appr", []):
		var h := _hand({"key": a.get("key", ""), "name": a.get("name", ""), "kind": "Apprentice", "role": "mender", "mat": ["cloth", "#4a5246"]}, pos.call(str(a.at)) + Dress.front(-0.75, 0.75), VSIZE, true, true)
		h.home = "@camp"
		h.n.rotation.y = 2.2
		_lamp(h)
	for e in life.get("nems", []):
		var at: Vector3 = pos.call(str(e.at)) + Dress.front(0.72, 0.5)
		if e.get("hid", false):
			world._smoke(self, at + Vector3(0, 0.1, 0), Color(0.6, 0.62, 0.6, 1.0), 10)
			world._label(self, "?", at + Vector3(0, 0.75, 0), Color("ff6a4a"), 34)
			continue
		var h := _hand(e.u, at, VSIZE * 1.35, true)
		h.home = "@lurk"
		h.n.rotation.y = PI / 4.0
		world._light(h.n, Color("ff4a2a"), Vector3(0, 1.0, 0.3), 0.8, 1.6)
	_encounter(str(life.get("enc", "")), w.get("enc"), nodes)
	for id in seen:
		var n: Dictionary = nodes[id]
		var st: Dictionary = n.get("st", {}) if n.get("st") is Dictionary else {}
		var at: Vector3 = pos.call(id)
		match str(n.k):
			"village": _village(str(st.get("vil", "")), at)
			"gallows": _crow_ring(at + Vector3(0, 1.0, 0), 3, 0.6)
			"field":
				if st.get("ready", false):
					_crow_ring(at + Vector3(0, 0.7, 0), 4, 0.55)
	_march(life.get("siege", {}), w)
	_travel(life, seen, nodes)


## A raid of yours in the field: its fire, a tent, your banner, the first of its fighters round it.
func _squad(s: Dictionary, gate: Vector3) -> void:
	var at := gate + Dress.front(0.95, 0.55)
	var camp := Node3D.new()
	camp.position = at
	add_child(camp)
	tent(camp, Dress.front(0.42, -0.32), PI / 4.0 - 0.5, 0.72)
	Dress.banner(world, camp, Dress.front(-0.3, -0.35), 0.72)
	Dress.fire(world, camp, Vector3.ZERO, 0.16, Color("8dff9a"))
	world._light(camp, Color("7dff9a"), Vector3(0, 0.45, 0), 0.8, 1.6)
	var us: Array = s.get("units", [])
	for i in us.size():
		var a := PI / 4.0 + PI + (i - (us.size() - 1) / 2.0) * 1.5
		var h := _hand(us[i], at + Vector3(sin(a) * 0.42, 0, cos(a) * 0.42), VSIZE * 0.92)
		h.home = "@camp"
		h.look = at
		_face_post(h)


func _encounter(k: String, where, nodes: Dictionary) -> void:
	if where == null or not nodes.has(str(where)):
		return
	var at: Vector3 = world.vpos(nodes[str(where)].x, nodes[str(where)].y) + Vector3(0, 0, 0.8)
	match k:
		"patrol":
			for i in 2:
				var h := _soldier(i, at + Vector3(-0.2 + 0.4 * i, 0, 0.1 * i), VSIZE)
				h.home = "@host"
				h.n.rotation.y = PI / 4.0
				if i == 0:
					_lamp(h)
		"elite":
			var h := _hand({"key": "roadelite", "name": "", "kind": "Ash Revenant", "role": "striker", "mat": ["bone", "#6a6050"], "elite": true}, at, VSIZE * 1.25, true)
			h.home = "@lurk"
			h.n.rotation.y = PI / 4.0
		"cart":
			_cart(self, at + Vector3(0.15, 0, 0), 0.6)
			var h := _villager(3, at + Vector3(-0.3, 0, 0.1))
			h.home = "@camp"
		"pilgrim":
			var h := _villager(1, at)
			h.home = "@camp"
			_lamp(h)


func _cart(p: Node3D, at: Vector3, yaw: float) -> void:
	var c := Node3D.new()
	c.position = at
	c.rotation.y = yaw
	p.add_child(c)
	world._box(c, Vector3(0.22, 0.08, 0.36), Vector3(0, 0.13, 0), Dress.WOOD)
	for x in [-0.13, 0.13]:
		world._cyl(c, 0.09, 0.09, 0.02, Vector3(x, 0.09, -0.04), Dress.DARK_WOOD, 10).rotation_degrees.z = 90
	for x in [-0.07, 0.07]:
		world._box(c, Vector3(0.02, 0.02, 0.26), Vector3(x, 0.16, 0.28), Dress.DARK_WOOD)
	world._box(c, Vector3(0.17, 0.09, 0.27), Vector3(0, 0.2, 0), Color("6e6552"), Vector3(0, 8, 0))


func _villager(i: int, at: Vector3) -> Dictionary:
	var c: Color = LIVING[i % LIVING.size()]
	var h := _hand({"key": "living%d" % i, "name": "", "kind": "Villager", "role": "mender" if i % 3 == 0 else "striker", "mat": ["cloth" if i % 2 else "wood", "#" + c.to_html(false)]}, at, VSIZE * 0.86, true, true)
	h.home = "@camp"
	return h


## The people of a village: about their houses, or behind their stakes with torches, or gone.
func _village(st: String, at: Vector3) -> void:
	match st:
		"open", "ally":
			for i in (3 if st == "ally" else 2):
				var h := _villager(i, at + Dress.front(-0.4 + 0.4 * i, 0.55))
				h.home = "@village"
				h.heart = at
				h.wait = _rng.randf_range(0.5, 5.0)
		"shut":
			for i in 2:
				var h := _soldier(1, at + Dress.front(-0.35 + 0.7 * i, 0.52), VSIZE * 0.92)
				h.home = "@host"
				h.n.rotation.y = PI / 4.0
				_lamp(h)
		"gone":
			_crow_ring(at + Vector3(0, 0.8, 0), 3, 0.6)


const FROM := {"north": Vector2(50, -2), "river": Vector2(102, 44), "grave": Vector2(46, 86)}


## The siege on its way: tomorrow's camps where its road enters the valley; tonight's column comes on as the watches go.
func _march(s: Dictionary, _w: Dictionary) -> void:
	var days := int(s.get("in", -1))
	if days < 0:
		return
	var goal: Vector3 = world.vpos(50, 40)
	for r in (FROM.keys() if str(s.get("road", "")) == "all" else [str(s.get("road", "grave"))]):
		if not FROM.has(r):
			continue
		var a: Vector3 = world.vpos(FROM[r].x, FROM[r].y)
		var dir := (goal - a).normalized()
		var f := 0.1 if days > 0 else clampf(0.62 - 0.14 * int(s.get("left", 0)), 0.2, 0.62)
		var at := a.lerp(goal, f)
		var side := Vector3(dir.z, 0, -dir.x)
		if days > 0:
			for i in 2:
				tent(self, at + side * (0.6 * i - 0.3) , atan2(dir.x, dir.z), 0.7)
			Dress.fire(world, self, at + dir * 0.55, 0.18)
			world._light(self, Dress.FLAME, at + dir * 0.55 + Vector3(0, 0.4, 0), 0.9, 1.8)
		for i in (_share(6) if days == 0 else 2):
			@warning_ignore("integer_division")
			var h := _soldier(i, at - dir * 0.42 * (i / 2) + side * (0.17 if i % 2 else -0.17) + dir * 0.95, VSIZE * 0.95)
			h.home = "@host"
			h.n.rotation.y = atan2(dir.x, dir.z)
			if i % 2 == 0:
				_lamp(h, i == 0)
			if days == 0:   # on the move: they come up the last stretch as the page opens
				var to: Vector3 = h.n.position
				h.n.position -= dir * 1.1
				h.pts = [to] as Array[Vector3]
				h.pace = 0.22
				h.rig.stride(true, h.pace)
		# their road, a red thread to your gate
		var thread := Node3D.new()
		add_child(thread)
		for i in int((at.distance_to(goal) - 2.1) / 0.34):
			var m: MeshInstance3D = world._box(thread, Vector3(0.05, 0.012, 0.16), at + dir * (1.3 + 0.34 * i) + Vector3(0, 0.05, 0), Color("c8402c"))
			m.material_override = world._mat("march", Color("c8402c"), 1.4, true)
			m.rotation.y = atan2(dir.x, dir.z)
			m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		Batch.bake(thread)


## The roads are used: the living between their villages and shrines (fewer the more they fear you), and two of the
## reserve walking your nearest roads.
func _travel(life: Dictionary, seen: Array, nodes: Dictionary) -> void:
	var ends := seen.filter(func(k): return str(nodes[k].k) in ["village", "shrine", "cross", "ford"] and not str((nodes[k].get("st", {}) as Dictionary).get("vil", "")) in ["gone", "shut"])
	var n: int = {"calm": 4, "uneasy": 3, "afraid": 2, "terror": 0}.get(str(life.get("dread", "")), 3)
	if ends.size() >= 2:
		for i in _share(n) if n > 0 else 0:
			var from: String = ends[_rng.randi() % ends.size()]
			var h := _villager(i + 4, world.vpos(nodes[from].x, nodes[from].y) + Vector3(0.3, 0, 0.45))
			h.home = "@road"
			h.stops = ends
			h.here = from
			h.pace = 0.3
			h.wait = 0.5 + 2.5 * i
			if i % 2 == 0:
				_cart(h.n, Vector3(0, 0, -0.75), 0.0)
			else:
				_lamp(h)
	var near := seen.filter(func(k): return str(k) in ["T", "g0", "g1", "g2", "g3", "cr", "gy0"])
	var pat: Array = life.get("patrol", [])
	if near.size() >= 2:
		for i in pat.size():
			var h := _hand(pat[i], world.vpos(50, 40) + Vector3(-0.7 - 0.3 * i, 0, 0.6), VSIZE * 0.95)
			h.home = "@road"
			h.stops = near
			h.here = "T"
			h.pace = 0.32
			h.wait = 1.0 + 6.0 * i
			_lamp(h)


# ---------------------------------------------------------------- crows
## n crows wheeling over a place.
func _crow_ring(c: Vector3, n: int, r: float) -> void:
	for i in n:
		var b := Node3D.new()
		add_child(b)
		var ink := Color("0c0b0c")
		world._box(b, Vector3(0.035, 0.03, 0.12), Vector3.ZERO, ink)
		var wings: Array = []
		for s in [-1.0, 1.0]:
			var j := Node3D.new()
			b.add_child(j)
			world._box(j, Vector3(0.13, 0.008, 0.07), Vector3(0.075 * s, 0, 0), ink)
			wings.append(j)
		for m in b.find_children("*", "MeshInstance3D", true, false):
			m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		_crows.append([b, wings, c, r * (0.75 + 0.18 * (i % 4)), TAU * i / n, 0.7 + 0.12 * (i % 3)])


func _fly() -> void:
	for c in _crows:
		var a: float = c[4] + _t * c[5]
		var b: Node3D = c[0]
		b.position = c[2] + Vector3(cos(a) * c[3], 0.16 * sin(_t * 0.7 + c[4] * 3.0), sin(a) * c[3])
		b.rotation = Vector3(0, -a, 0.25)
		var beat := sin(_t * 9.0 + c[4] * 5.0) * (0.75 if sin(_t * 0.6 + c[4] * 2.0) > -0.2 else 0.08)   # a few beats, then a glide
		c[1][0].rotation.z = -beat
		c[1][1].rotation.z = beat


# ---------------------------------------------------------------- moving
func _process(dt: float) -> void:
	if not is_visible_in_tree() or hands.is_empty() and _crows.is_empty():
		return
	_t += dt
	_fly()
	for h in hands:
		if is_instance_valid(h.n):
			_step(h, dt)
			h.pose_t += dt
			if h.pose_t >= POSE and h.rig._ap:
				h.rig._ap.advance(h.pose_t)
				h.pose_t = 0.0
	_name_t -= dt
	if _name_t <= 0.0:
		_name_t = 0.1
		_point()


func _step(h: Dictionary, dt: float) -> void:
	var n: Node3D = h.n
	if h.pts.is_empty():
		h.wait -= dt
		if h.wait > 0.0:
			_work(h, dt)
		else:
			_next(h)
		return
	var goal: Vector3 = h.pts[0]
	var d := goal - n.position
	var step: float = float(h.pace) * dt
	if d.length() <= step:
		n.position = goal
		h.pts.pop_front()
		if h.pts.is_empty():
			_arrive(h)
		return
	n.position += d.normalized() * step
	n.rotation.y = lerp_angle(n.rotation.y, atan2(d.x, d.z), minf(1.0, dt * 8.0))


func _arrive(h: Dictionary) -> void:
	h.rig.stride(false)
	if h.load:
		h.load.visible = false
	h.beat = 0.6
	match str(h.home):
		"@hero", "@host":
			h.wait = INF
		"@road", "@village":
			h.wait = _rng.randf_range(3.0, 9.0)
		_:
			h.wait = _rng.randf_range(3.0, 6.0) if h.out else _rng.randf_range(10.0, 24.0)
	if h.has("look") and not h.out:
		var d: Vector3 = h.look - h.n.position
		h.face = atan2(d.x, d.z)
	elif h.out and h.has("eye"):
		var d: Vector3 = h.eye - h.n.position
		h.face = atan2(d.x, d.z)


## Its stay is over: an errand to another building (or the other gate, or along the wall) and back again.
func _next(h: Dictionary) -> void:
	h.face = NAN
	match str(h.home):
		"@host", "@camp", "@lurk", "@hero":
			h.wait = _rng.randf_range(4.0, 10.0)
			return
		"@village":
			h.pts = [h.heart + Dress.front(_rng.randf_range(-0.6, 0.6), _rng.randf_range(0.42, 0.75))] as Array[Vector3]
			h.pace = 0.26
		"@road":
			var to: String = h.stops[_rng.randi() % h.stops.size()]
			var way: Array = world.route(_web, h.here, to)
			if to == h.here or way.size() < 2:
				h.wait = 2.0
				return
			var pts: Array[Vector3] = []
			for id in way.slice(1):
				var nd: Dictionary = _web.nodes[id]
				var off: Vector3 = Vector3(0.62, 0, 0.62) if id == to or str(nd.k) in ["gate", "town"] else Vector3(0.12, 0, 0.12)
				pts.append(world.vpos(nd.x, nd.y) + off)
			h.pts = pts
			h.here = to
		"@wall":
			var along: Vector3 = Vector3(1, 0, 0) if absf(h.post.z) > 6.0 else Vector3(0, 0, 1)
			h.out = not h.out
			h.pts = [h.post + along * (_rng.randf_range(0.7, 1.3) * (1.0 if h.i % 2 else -1.0) if h.out else 0.0)] as Array[Vector3]
			h.eye = h.pts[0] + (h.look - h.post)
		_:
			h.out = not h.out
			if not h.out:
				h.pts = _way(h.n.position, h.post)
			elif h.home == "@gate":   # across the town to the other gate
				var to := Vector3(h.post.x, 0, -h.post.z)
				h.pts = _way(h.n.position, to)
				h.eye = to + Vector3(0, 0, signf(to.z))
			else:
				var ks := _spots().filter(func(k): return k != h.home)
				if ks.is_empty():
					h.wait = 5.0
					return
				var k: String = ks[_rng.randi() % ks.size()]
				h.pts = _way(h.n.position, _at[k] + Dress.front(_rng.randf_range(-0.5, 0.5), 1.25))
				h.eye = _at[k]
			if h.load:
				h.load.visible = true
	h.rig.stride(true, h.pace)


## While it stays: it turns to its work, and every so often does a stroke of it.
func _work(h: Dictionary, dt: float) -> void:
	if not is_nan(h.face):
		h.n.rotation.y = lerp_angle(h.n.rotation.y, h.face, minf(1.0, dt * 6.0))
	h.beat -= dt
	if h.beat > 0.0:
		return
	if h.out and str(h.home) != "@host":
		h.beat = 2.0
		return
	h.beat = _rng.randf_range(1.5, 2.3)
	var at: Vector3 = h.n.position + (Vector3.FORWARD * -0.34).rotated(Vector3.UP, h.n.rotation.y)
	match str(h.job):
		"forge":
			h.rig.swing(0.5)
			_puff(at + Vector3(0, 0.22, 0), Color("ffb050"), 7, true)
		"drill":
			h.rig.swing(0.4)
		"build", "repair", "bones":
			h.rig.swing(0.6)
			_puff(at + Vector3(0, 0.1, 0), Color("8a7a60"), 5)
		"dig":
			h.rig.swing(0.8)
			_puff(at, Color("4a3c2c"), 7)
			h.beat += 0.8
		"rite":
			h.rig.raise_arms(true)
			_puff(at + Vector3(0, 0.4, 0), Dress.YOURS, 5, true)
			h.beat += 3.0
		"pray", "study":
			h.rig.gesture("cast_up" if h.job == "pray" else "use")
			h.beat += 4.0
		"brew", "tend":
			h.rig.gesture("work")
			h.beat += 1.5
		_:
			if str(h.home) == "@host":
				h.rig.gesture("taunt" if h.i % 2 else "work")
			h.beat = _rng.randf_range(6.0, 14.0)


## A few specks where the tool falls. hot: sparks, not earth.
func _puff(at: Vector3, c: Color, n: int, hot := false) -> void:
	if float(Gfx.cur.effects) < 0.5:
		return
	var p := CPUParticles3D.new()
	p.one_shot = true
	p.explosiveness = 0.9
	p.amount = n
	p.lifetime = 0.55
	p.position = at
	p.direction = Vector3.UP
	p.spread = 50.0
	p.gravity = Vector3(0, -3.0, 0)
	p.initial_velocity_min = 0.5
	p.initial_velocity_max = 1.1
	var b := BoxMesh.new()
	b.size = Vector3.ONE * (0.022 if hot else 0.035)
	b.material = world._mat("puff", c, 3.0 if hot else 0.0, hot)
	p.mesh = b
	add_child(p)
	p.emitting = true
	p.finished.connect(p.queue_free)


# ---------------------------------------------------------------- the pointer
## The one under the pointer says its name and what it is doing.
func _point() -> void:
	_label.visible = false
	var vp := get_viewport()
	var cam := vp.get_camera_3d() if vp else null
	if cam == null or vp.gui_get_hovered_control() != null:
		return
	var m := vp.get_mouse_position()
	var best: Dictionary = {}
	var d := 26.0
	for h in hands:
		if str(h.name) == "" or not is_instance_valid(h.n):
			continue
		var s: float = cam.unproject_position(h.n.global_position + Vector3(0, 0.35, 0)).distance_to(m)
		if s < d:
			d = s
			best = h
	if not best.is_empty():
		tell(best)


func tell(h: Dictionary) -> void:
	var doing := str(_jobs.get("walk" if h.out else str(h.job), ""))
	_label.text = str(h.name) + ("  ·  " + doing if doing != "" else "")
	_label.position = h.n.position + Vector3(0, 1.0, 0)
	_label.visible = true
