extends Node3D
## Linnet in your own nights (docs/design/systems/15-story.md): somebody small and wet stands by the door that leads to
## something you have not learned yet, and is gone when you come nearer. The book says that there is nobody; what it says
## changes with how much of your own story you know (L_GameTale.stage), and once it has told you the truth, she speaks.
## She only looks on: the walk's rules know nothing of her, none of their rolls are used, and nothing of this is saved.

const TaleBody = preload("res://scripts/tale_body.gd")

const TIMES := 3         # how often a night
const APART := 3         # steps between two times
const OFTEN := 0.6
## Where a gate's secrets are learned: the sign -> the rooms it can be read in.
const WHERE := [
	{"trade": ["vats"], "line": ["page"], "plea": ["nest", "pantry"]},
	{"face": ["supper"], "name": ["graves"], "order": ["cells"]},
	{"eleven": ["ring"], "oath": ["hall"], "sleeper": ["crack", "pile"]},
	{"hand": ["books", "stalls"], "vow": ["shrift"], "note": ["bell"]},
	{"page": ["shed"], "fence": ["ring"], "water": ["well", "sapling"]},
	{"name": ["desk"], "chain": ["under"], "voice": ["table", "knees"]},
	{"face": ["masks"], "hand": ["oswin"], "wish": ["seats"]}]
## What the book says when she is first seen in a night, by how many of the seven memories you have.
const BOOK := ["There is nobody by the wall.", "The small footprints are yours.", "You are tired. Nobody is standing there.", "Do not look over there. You will only lose time.",
	"I said there is nobody there. Why do you never listen to me?", "That is only a name. I have thousands.", "Yes. That is her. Walk on, please."]
## What your dead say of her, and what she says herself once you know who she is.
const THEY := ["Who is the little one?", "She is pointing.", "She waved. I waved back.", "She has no shoes on."]
const SHE := ["You read it out. Thank you.", "I was never cross about it.", "This way. I looked already.", "Is it still too low?", "They are nice, your dead. They step round me."]
const TOLD := 6          # from this memory on she speaks

var place: Node3D
var rules: RefCounted
var stage := 0
var word: Array = []     # voices that wait to be heard (night_hud.gd)
var _left := TIMES
var _last := -9
var _body: Node3D
var _in := 0             # the room she stands in
var _rng := RandomNumberGenerator.new()
var _nth := 0            # which of the lines comes next


func _init(p: Node3D, r: RefCounted, know: int, seed_: int) -> void:
	place = p
	rules = r
	stage = know
	_rng.seed = seed_ + 77
	_nth = _rng.randi() % 20
	_last = r.steps - APART + 1


## After a step: is she here? Returns what the book has to say about it.
func look() -> Array:
	if _body and _in != rules.at:   # a run through the dark
		leave()
	if _body or _left == 0 or rules.steps - _last < APART or rules.over != "" or rules.caught or rules.w == rules.at or rules.guest != "" or not rules.fight.is_empty() or not rules.bodies.is_empty():
		return []
	var to := next_to()
	if to < 0 or _rng.randf() > OFTEN:
		return []
	_last = rules.steps
	_left -= 1
	_in = rules.at
	_stand(to)
	if stage >= TOLD:
		word = [{"id": "linnet", "n": "Linnet", "t": _line(SHE), "v": {}}]
	elif _left < TIMES - 1:
		var who: Array = rules.dead.filter(func(m): return not m.get("sulk", false))
		if not who.is_empty():
			var m: Dictionary = who[_nth % who.size()]
			word = [{"id": m.id, "n": m.n, "t": _line(THEY), "v": {}}]
	return [[BOOK[stage]]] if _left == TIMES - 1 and stage < BOOK.size() else []


func _line(of: Array) -> String:
	_nth += 1
	return of[_nth % of.size()]


## The room next to this one on the shortest way to something not learned yet, or -1.
func next_to() -> int:
	var want := []
	for k in WHERE[rules.gate]:
		if not rules.signs.has(k):
			want += WHERE[rules.gate][k]
	var from := {rules.at: -1}
	var q := [rules.at]
	while not q.is_empty():
		var x: int = q.pop_front()
		if x != rules.at and rules.what[x] in want and not rules.done.has(x):
			while from[x] != rules.at:
				x = from[x]
			return x if rules.can_walk(x) else -1
		for y in rules.to[x]:
			if not from.has(y):
				from[y] = x
				q.append(y)
	return -1


func _stand(to: int) -> void:
	var mid: Vector3 = place.room_at(rules.at)
	var d: Vector3 = place.door(rules.at, to) - mid
	var side := d.normalized().cross(Vector3.UP)
	if side.z < 0.0:   # on the side of the door that the camera sees
		side = -side
	_body = TaleBody.new()
	_body.raise("linnet", false)
	_body.position = mid + d * 0.8 + side * 0.75
	add_child(_body)
	var back := mid - _body.position
	_body.rotation.y = atan2(back.x, back.z)
	if stage >= TOLD:
		_body.take_lamp(1.8, 4.5)
		_body.hold("high", 0.0)
	else:   # she points the way
		_body.rotation.y = lerp_angle(_body.rotation.y, atan2(d.x, d.z), 0.35)
		_body.hold("point", 0.0)
	var l := OmniLight3D.new()
	l.light_color = Color("9fc4c8")
	l.omni_range = 3.2
	l.light_energy = 0.0
	l.position = Vector3(0, 1.5, 0.9)
	l.set_meta("key", true)
	_body.add_child(l)
	l.create_tween().tween_property(l, "light_energy", 1.3, 1.6)


## You move, and nobody is there.
func leave() -> void:
	word = []
	if _body:
		var b := _body
		_body = null
		var tw := b.create_tween()
		tw.tween_property(b, "scale", Vector3(1.0, 0.02, 1.0), 0.35)   # down, like water
		tw.tween_callback(b.queue_free)


## Where she is on the screen, over her head.
func head() -> Vector2:
	return place.cam.unproject_position(_body.global_position + Vector3(0, 1.25, 0)) if _body else Vector2(-999, -999)
