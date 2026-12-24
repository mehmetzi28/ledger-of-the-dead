class_name L_GameTale
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_Inside = preload("res://game/inside.gd")
@warning_ignore_restore("shadowed_global_identifier")
## What happened to you before the book (docs/design/systems/15-story.md): which of its scenes are due and which you have
## seen. Winning a gate brings one memory back, whichever way it was won; the words and pictures are scripts/tale.gd's.
##
## S.tale: {seen: [ids, as they were seen], q: [those still to show], how: {gate: "won" or "broke"}}.

## A passage of the story, and the scene that comes with it.
const WITH := {"intro": "open", "ngp": "open2", "g0": "m0", "g1": "m1", "g2": "m2", "g3": "m3", "g4": "m4", "g5": "m5", "g6": "m6"}
const ALL := ["open", "m0", "m1", "m2", "m3", "m4", "m5", "red", "m6", "open2"]   # in the order they are told


static func book() -> Dictionary:
	var S_: Dictionary = L_GameData.S
	if not S_.get("tale") is Dictionary:
		S_["tale"] = {"seen": [], "q": [], "how": {}}
	return S_.tale


## A passage of the story has just been written (L_GameFaithStory.unlockStory).
static func written(id: String) -> void:
	if WITH.has(id):
		_due(WITH[id])
	if id in ["g5", "rend", "rspare"]:
		_red()


static func _due(id: String) -> void:
	var b := book()
	if not b.seen.has(id) and not b.q.has(id):
		b.q.append(id)


## The rival's book says why, once you know what you gave and they have stopped.
static func _red() -> void:
	var b := book()
	if rival_end() != "" and (b.seen.has("m5") or b.q.has("m5")):
		_due("red")


## "rend": you finished them; "rspare": you let them go; "" while they are about.
static func rival_end() -> String:
	var st = L_GameData.S.get("story")
	for id in ["rspare", "rend"]:
		if st is Dictionary and J.t(st.get(id)):
			return id
	return ""


## The scene that goes with a passage, if you have seen it, or "".
static func beside(passage: String) -> String:
	var id: String = WITH.get(passage, "red" if passage in ["rend", "rspare"] else "")
	return id if book().seen.has(id) else ""


## A keeper is settled for the first time. how: "won" when you knew what to say, "broke" when it was force.
static func settled(di: float, how: String) -> void:
	var h: Dictionary = book().how
	if not h.has(J.s(di)):
		h[J.s(di)] = how


## How much of it you know: 0 nothing, 7 all of it.
static func stage() -> int:
	var b := book()
	for i in range(6, -1, -1):
		if b.seen.has("m%d" % i):
			return i + 1
	return 0


## The scene that waits for you in the town now, or "".
static func due() -> String:
	var b = L_GameData.S.get("tale")
	return J.s(b.q[0]) if b is Dictionary and not b.q.is_empty() and J.eq(L_GameData.S.mode, "town") else ""


## All a scene needs (scripts/tale.gd). id: one you have seen, to see it again; "" for the one that waits.
static func scene(id := "") -> Dictionary:
	var S_: Dictionary = L_GameData.S
	var x := id if id != "" else due()
	var how := J.s(book().how.get(x.trim_prefix("m"), "broke"))
	var riv = S_.get("rival")
	return {"id": x, "how": how, "again": id != "", "hero": L_Inside.unit(S_.player, "ally"), "end": rival_end(), "rival": J.s(J.g(riv, "name")) if J.t(J.g(riv, "name")) else "",
		"army": J.iter(S_.army).slice(0, 4).map(func(m): return {"n": J.s(m.nick), "unit": L_Inside.unit(m, "ally")})}


static func told(id: String) -> bool:
	var b := book()
	if not b.q.has(id):
		return false
	b.q.erase(id)
	b.seen.append(id)
	return true


# ------------------------------------------------------------------ saves
## A save's scenes, as they may be. One from before there were any: what it has lived through counts as seen, and can be
## looked at on the Story page.
static func fix(g: Dictionary) -> void:
	var t = g.get("tale")
	var o := {"seen": [], "q": [], "how": {}}
	if t is Dictionary:
		for k in ["seen", "q"]:
			for id in (t[k] if t.get(k) is Array else []):
				if id is String and id in ALL and not o.seen.has(id) and not o.q.has(id):
					o[k].append(id)
		if t.get("how") is Dictionary:
			for k in t.how:
				if J.s(t.how[k]) in ["won", "broke"] and WITH.has("g" + J.s(k)):
					o.how[J.s(k)] = J.s(t.how[k])
	elif g.get("story") is Dictionary:
		for id in WITH:
			if J.t(g.story.get(id)):
				o.seen.append(WITH[id])
		if (J.t(g.story.get("rend")) or J.t(g.story.get("rspare"))) and o.seen.has("m5"):
			o.seen.append("red")
		if o.seen.size() > 1 and g.get("notices") is Array:
			g.notices.insert(0, {"m": "Your story has been written anew. What you have lived through so far waits on the Story page of the Ledger.", "c": "story"})
	g["tale"] = o
