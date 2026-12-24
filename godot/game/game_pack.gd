class_name L_GamePack
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
@warning_ignore_restore("shadowed_global_identifier")
## What you carry down into a night (docs/design/systems/18-one-night.md, "What you carry down"). Every activity of the
## day gives one thing that nothing else gives; three of them go down with you, and the night uses them up. What each
## does there is the walk's (scripts/night_rules.gd); this file says what they are, where they come from and how many
## you have.
##
## S.pack: {have: {key: how many}, day: {key: the day you last got one}}. S.night.pack: the keys that went down.

const SLOTS := 3        # how many go down with you
const MOST := 3         # how many of one kind you can keep
## key -> what it is, what it does for one night, and who gives it.
const THINGS := {
	"coal": {"n": "Tower coal", "s": "When your lantern goes out, it lights again at 60.", "from": "Beat a warden in the Hell Tower"},
	"thread": {"n": "Rift thread", "s": "Climb out with your loot from any room.", "from": "Clear a depth of the Rift"},
	"page": {"n": "Trial page", "s": "You begin knowing one thing about the hunter.", "from": "Finish a Weekly Trial at par"},
	"chain": {"n": "Pit chain", "s": "The first of yours to fall gets up unhurt.", "from": "Win a bout in the Bone Pit"},
	"picks": {"n": "Thief's picks", "s": "The first of yours to be taken slips free.", "from": "Drive robbers out of your crypt"},
	"tallow": {"n": "Village tallow", "s": "Walking burns a third less light.", "from": "Do a favor for a village"},
	"powder": {"n": "Siege powder", "s": "The first foes you fight begin at half health. Not the hunter.", "from": "Hold a siege"},
	"map": {"n": "Scout's map", "s": "Every room is on your map from the start.", "from": "Win an expedition"},
	"list": {"n": "Buyer's list", "s": "Loot is worth half as much again, but every fight has one more foe.", "from": "Claim a bounty or a commission"},
	"robe": {"n": "Rival's robe", "s": "The first time the hunter finds you, he passes you by.", "from": "Beat your rival"},
	"earth": {"n": "Grave earth", "s": "A fifth of yours goes down with you.", "from": "Dig an old graveyard or walk a battlefield"},
	"rope": {"n": "Apprentice's rope", "s": "If the night ends badly, those who walk with you still get home.", "from": "An apprentice finishes a task"},
	"salt": {"n": "Black salt", "s": "The first body you raise rises as an elite.", "from": "Clear a gate on Hard or above, or a cursed one"}}
## What the game counts already -> the thing it brings. A count that is not here brings nothing.
const BY := {"twWarden": "coal", "rifts": "thread", "trialHearts": "page", "pitWins": "chain", "crRepelled": "picks", "favors": "tallow", "siegeWins": "powder",
	"raidWins": "map", "bounties": "list", "commissions": "list", "rivalWins": "robe", "succWins": "robe", "reckWins": "robe", "mapDug": "earth", "mapField": "earth",
	"apprTasks": "rope", "cursed": "salt", "heat1": "salt", "heat2": "salt", "heat3": "salt"}


## Something was done and counted (L_GamePlayer.tally): one of its things a day, as long as there is room for it.
static func on(S_: Dictionary, k: String) -> void:
	if not BY.has(k) or J.t(S_.get("iron")):   # Ironman has no nights
		return
	var it: String = BY[k]
	var p := _own(S_)
	var n := J.n(p.have.get(it, 0.0))
	if n >= MOST or J.eq(p.day.get(it), S_.get("day")):
		return
	p.have[it] = n + 1.0
	p.day[it] = S_.get("day")
	L_GamePlayer.notify("For the night: " + THINGS[it].n + ".", "ok")


## What you came by down there and did not use, as far as there is room for it.
static func bring(S_: Dictionary, keys: Array) -> void:
	for k in keys:
		if THINGS.has(k):
			var p := _own(S_)
			p.have[k] = minf(MOST, J.n(p.have.get(k, 0.0)) + 1.0)


static func _own(S_: Dictionary) -> Dictionary:
	if not S_.get("pack") is Dictionary:
		S_["pack"] = {"have": {}, "day": {}}
	return S_.pack


static func count(S_: Dictionary, k: String) -> int:
	return int(J.n(S_.pack.have.get(k, 0.0))) if S_.get("pack") is Dictionary else 0


## For the page to choose who goes: every thing there is, and how many you have.
static func shelf(S_: Dictionary) -> Array:
	return THINGS.keys().map(func(k): return {"k": k, "n": THINGS[k].n, "s": THINGS[k].s, "from": THINGS[k].from, "have": count(S_, k)})


## These go down with you: each once, three at most, and only what you have.
static func take(S_: Dictionary, keys: Array) -> Array:
	var out := []
	for k in keys:
		var it := str(k)
		if out.size() < SLOTS and THINGS.has(it) and not out.has(it) and count(S_, it) > 0:
			out.append(it)
			S_.pack.have[it] = count(S_, it) - 1.0
	return out


## What a save says you have, made sound.
static func fix(g: Dictionary) -> void:
	if not g.has("pack"):
		return
	var was = g.pack
	var p := {"have": {}, "day": {}}
	for k in THINGS:
		if was is Dictionary and was.get("have") is Dictionary and J.t(J.n(was.have.get(k))):
			p.have[k] = clampf(floorf(J.n(was.have[k])), 0.0, MOST)
		if was is Dictionary and was.get("day") is Dictionary and J.t(J.n(was.day.get(k))):
			p.day[k] = J.n(was.day[k])
	g["pack"] = p
