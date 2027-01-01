class_name L_GamePack
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GamePantheon = preload("res://game/game_pantheon.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameRivalTrials = preload("res://game/game_rival_trials.gd")
const L_GameRoads = preload("res://game/game_roads.gd")
const L_GameVillages = preload("res://game/game_villages.gd")
@warning_ignore_restore("shadowed_global_identifier")
## What you carry down into a night (docs/design/systems/18-one-night.md, "What you carry down"). Every activity of the
## day gives one thing that nothing else gives; three of them go down with you, and the night uses them up. What each
## does there is the walk's (scripts/night_rules.gd); this file says what they are, where they come from and how many
## you have.
##
## S.pack: {have: {key: how many}, day: {key: the day you last got one}}. S.night.pack: the keys that went down.
## Each gate's own run brings its supply (SUPPLY), and the god you follow goes down with you (GODS, S.night.god).

const SLOTS := 3        # how many go down with you
const MOST := 3         # how many of one kind you can keep: of a gate's supply only one
static var GIFTS := true   # the bots' "off":["gifts"]: no gate supplies, nothing from who holds a room, no god below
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
	"salt": {"n": "Black salt", "s": "The first body you raise rises as an elite.", "from": "Clear a gate on Hard or above, or a cursed one"},
	"rats": {"n": "Bag of rats", "s": "Let them loose, and the hunter goes back to his own door.", "from": "Clear the Rat Warren by day"},
	"bolt": {"n": "Crypt bolt", "s": "Bolt the room you are in. Everyone heals, and he loses your trail. Costs 10 light.", "from": "Clear the Sunken Crypt by day"},
	"pitch": {"n": "Barrow pitch", "s": "The first body you burn gives 40 light.", "from": "Clear the Ashen Barrow by day"},
	"shrive": {"n": "Shriving candle", "s": "Give up one of yours, and their friend still helps you.", "from": "Clear the Hollow Cathedral by day"},
	"graft": {"n": "Iron graft", "s": "The first body you raise can do what nobody with you can.", "from": "Clear the Iron Orchard by day"},
	"writ": {"n": "Pale writ", "s": "Run from one fight, and nobody is taken. Not from the hunter.", "from": "Clear the Throne of Ash by day"},
	"ink": {"n": "Wet ink", "s": "Write this room again, and choose once more.", "from": "Clear Vane Abbey by day"}}
## Gate -> what its run by day brings. What THINGS has of them is at its end: the bots choose in that order.
const SUPPLY := ["rats", "bolt", "pitch", "shrive", "graft", "writ", "ink"]
## The god you follow, from the first rank of devotion -> what you call them, and what they do for one night.
const GODS := {
	"hon": {"n": "Morrow", "s": "Each body you burn mends one who is cracked."},
	"vesh": {"n": "Vesh", "s": "Once: the hunter freezes where he stands."},
	"ulm": {"n": "Ulm", "s": "A body you leave stays down, and everyone heals a little."},
	"choir": {"n": "The Choir", "s": "Whoever you lose tonight still helps you."},
	"dis": {"n": "The Profane", "s": "Once: burn one of your own, and the lantern is full."}}
## What the game counts already -> the thing it brings. A count that is not here brings nothing.
const BY := {"twWarden": "coal", "rifts": "thread", "trialHearts": "page", "pitWins": "chain", "crRepelled": "picks", "favors": "tallow", "siegeWins": "powder",
	"raidWins": "map", "bounties": "list", "commissions": "list", "rivalWins": "robe", "succWins": "robe", "reckWins": "robe", "mapDug": "earth", "mapField": "earth",
	"apprTasks": "rope", "cursed": "salt", "heat1": "salt", "heat2": "salt", "heat3": "salt",
	"run0": "rats", "run1": "bolt", "run2": "pitch", "run3": "shrive", "run4": "graft", "run5": "writ", "run6": "ink"}   # told by gateCleared, not counted
## The daytime button (its action) -> what it can bring. Those that depend on more are in brings().
const PRESS := {"tower": "coal", "rift": "thread", "wdive": "thread", "trial": "page", "pitgo": "chain", "pitstep": "chain", "pitall": "chain", "crwatch": "picks",
	"vbury": "tallow", "siegego": "powder", "raid": "map", "claimb": "list", "comm": "list", "reck": "robe", "vsite": "earth"}
const SHRINE := ["pray", "swear", "convert", "sing"]   # what a village that wants a shrine kept counts (L_GameRoads.siteChoice)


## Something was done and counted (L_GamePlayer.tally): one of its things a day, as long as there is room for it.
static func on(S_: Dictionary, k: String) -> void:
	if not BY.has(k) or J.t(S_.get("iron")):   # Ironman has no nights
		return
	var it: String = BY[k]
	if not room(S_, it):
		return
	var p := _own(S_)
	p.have[it] = J.n(p.have.get(it, 0.0)) + 1.0
	p.day[it] = S_.get("day")
	L_GamePlayer.notify("For the night: " + THINGS[it].n + ".", "ok")


## Would one more of it come today?
static func room(S_: Dictionary, it: String) -> bool:
	return (GIFTS or not SUPPLY.has(it)) and count(S_, it) < most(it) and not (S_.get("pack") is Dictionary and J.eq(S_.pack.day.get(it), S_.get("day")))


static func most(it: String) -> int:
	return 1 if SUPPLY.has(it) else MOST


## What a button of the day brings for the night, for the signs on it: [{k, n, on: whether it would come now}], empty for most.
static func brings(action: String, key = null) -> Array:
	var S_: Dictionary = L_GameData.S
	if J.t(S_.get("iron")):
		return []
	var at := J.s(key) if key != null else ""
	var what := at.get_slice("|", 1)
	var out := []
	match action:
		"enter":   # the gate's supply, salt for a hard or cursed one, and your rival if that is where they are today
			var di := J.n(key)
			if GIFTS and di >= 0.0 and di < SUPPLY.size():
				out.append(SUPPLY[int(di)])
			if J.t(L_GameGateRules.heatOf(di)) or J.t(L_GameGateRules.gateMod(di)):
				out.append("salt")
			if J.t(L_GameRivalTrials.rivalToday()) and J.eq(L_GameRivalTrials.rv().get("gi"), di):
				out.append("robe")
		"apset":
			if not what in ["rest", "hold"]:
				out.append("rope")
		"vvil":
			if what in ["escort", "worker"]:
				out.append("tallow")
		"vpick":
			if _favor("shrine" if what in SHRINE else ("ford" if what == "search" else J.s(L_GameRoads.siteKind(at.get_slice("|", 0))))):
				out.append("tallow")
		_:
			if PRESS.has(action):
				out.append(PRESS[action])
	return out.map(func(k): return {"k": k, "n": THINGS[k].n, "on": room(S_, k) and not (k == "page" and _par())})


## Does a village want this done?
static func _favor(what: String) -> bool:
	return L_GameVillages.VIL_IDS.any(func(v): return J.t(L_GameVillages.favOpen(v, what)))


## This week's Trial gave its page already: par pays once.
static func _par() -> bool:
	var p = L_GameRivalTrials.trialPlan()
	return J.iter(J.g(L_GameData.S.get("trials"), "log")).any(func(e): return J.eq(J.g(e, "w"), J.g(p, "w")) and not J.t(J.g(e, "old")) and J.t(J.g(e, "hp")))


## The god who goes down with you tonight, or "".
static func god() -> String:
	return J.s(L_GamePantheon.faithOf()) if GIFTS and J.n(L_GamePantheon.faithRank()) >= 1.0 else ""


## What you came by down there and did not use, as far as there is room for it.
static func bring(S_: Dictionary, keys: Array) -> void:
	for k in keys:
		if THINGS.has(k):
			var p := _own(S_)
			p.have[k] = minf(most(k), J.n(p.have.get(k, 0.0)) + 1.0)


static func _own(S_: Dictionary) -> Dictionary:
	if not S_.get("pack") is Dictionary:
		S_["pack"] = {"have": {}, "day": {}}
	return S_.pack


static func count(S_: Dictionary, k: String) -> int:
	return int(J.n(S_.pack.have.get(k, 0.0))) if S_.get("pack") is Dictionary else 0


## For the page to choose who goes: every thing there is, and how many you have.
static func shelf(S_: Dictionary) -> Array:
	return THINGS.keys().filter(func(k): return GIFTS or not SUPPLY.has(k)).map(func(k): return {"k": k, "n": THINGS[k].n, "s": THINGS[k].s, "from": THINGS[k].from, "have": count(S_, k)})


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
			p.have[k] = clampf(floorf(J.n(was.have[k])), 0.0, most(k))
		if was is Dictionary and was.get("day") is Dictionary and J.t(J.n(was.day.get(k))):
			p.day[k] = J.n(was.day[k])
	g["pack"] = p
