extends RefCounted
## The side rooms of a night (docs/design/systems/18-one-night.md, "Side rooms"): two or three that branch off the way,
## other ones every night, and what the day's activities have to do down there. The way to the last door is as long as it
## was; each of these costs light to walk to and back. What you carry down is an answer to one of them: with a Pit chain
## in your pack the bone ring is there for certain.
##
## They are the same in every gate, only who stands in them is the gate's own (CROWD). r is always the night's rules.

const FIRST := 9          # the plan's own rooms are 0 to 8
const KEY := "side_"      # what stands in one, in rules.what: "side_tear"
## The kinds, and the thing each belongs to (game/game_pack.gd), whose sign it wears on the map.
const KINDS := {"tear": "thread", "ring": "chain", "cellar": "tallow", "brazier": "coal", "stone": "page", "grave": "earth", "camp": "powder", "altar": "salt"}
const THINGS := {"thread": "Rift thread", "chain": "Pit chain", "tallow": "Village tallow", "coal": "Tower coal", "page": "Trial page", "earth": "Grave earth", "powder": "Siege powder", "salt": "Black salt"}
const NAMES := {"tear": "The tear", "ring": "The bone ring", "cellar": "The hiding place", "brazier": "The chained brazier", "stone": "The oath stone", "grave": "The unmarked grave",
	"camp": "The siege camp", "altar": "The hungry altar"}
const TEXT := {
	"tear": "The air is torn here, and it is a different night on the other side. Two of them have already come through.",
	"ring": "Skulls in a circle, and a champion of some old Pit in the middle of it. It has been waiting for a challenger.",
	"cellar": "Villagers, five or six, behind a row of barrels. They heard you coming and took you for him.",
	"brazier": "A brazier out of the Hell Tower, chained to the floor so that it cannot go home. Two guards warm their hands.",
	"stone": "A stone from the Trials, cut with one line: “Swear, and I will tell you.”",
	"grave": "A grave with nothing written on it. The earth has been turned lately.",
	"camp": "Ladders, ropes, kegs of powder. Someone is getting ready for a siege, and it is your crypt on the map.",
	"altar": "An altar that nobody blessed. It is dry, and it would rather not be."}
const CHOICES := {
	"tear": [{"l": "Step through", "s": "Costs 8 light. You come out in a room you have not seen."}, {"l": "Fight what came through", "s": "Two foes. A Rift thread is yours."}, {"l": "Leave it", "s": "Walk on"}],
	"ring": [{"l": "Fight the champion", "s": "One foe. Beaten, it can rise as an elite of yours."}, {"l": "Bet your loot on it", "stake": 6, "s": "One foe. Win and the loot doubles, run and it is gone."}, {"l": "Stay out of the ring", "s": "Walk on"}],
	"cellar": [{"l": "Light them the way out", "s": "Costs 20 light. Their village thanks you."}, {"l": "Take their candles", "s": "+30 light. Their village will hear of it."}, {"l": "Leave them be", "s": "Walk on"}],
	"brazier": [{"l": "Hold your lantern in it", "s": "+35 light. It burns all of you."}, {"l": "Fight for a coal", "s": "Two foes. Tower coal is yours."}, {"l": "Leave it", "s": "Walk on"}],
	"stone": [{"l": "Swear", "s": "Win your next fight with nobody down, and learn something"}, {"l": "Break a piece off", "s": "A little loot. Loud."}, {"l": "Say nothing", "s": "Walk on"}],
	"grave": [{"l": "Dig", "s": "Takes a long time. A body, and Grave earth."}, {"l": "Let {n} dig", "does": "dig", "s": "Takes time. Two bodies, and Grave earth."}, {"l": "Leave it", "s": "Walk on"}],
	"camp": [{"l": "Burn it all", "s": "Two foes. The next siege comes weaker."}, {"l": "Carry off the powder", "s": "Loud. Siege powder is yours."}, {"l": "Leave it", "s": "Walk on"}],
	"altar": [{"l": "Bleed on it", "s": "A quarter of everyone's health. The next you raise is an elite."}, {"l": "Give it the last in line", "some": true, "s": "Gone for good. The hunter forgets you for a long while."}, {"l": "Leave it dry", "s": "Walk on"}]}
## Who of the gate's own stands there, and with the rival (scripts/night_race.gd).
const CROWD := {0: ["Warren Bandit", "Tunnel Rat"], 1: ["Skeleton Guard", "Crypt Ghoul"], 2: ["Ash Husk", "Barrow Wight"], 3: ["Stone Gargoyle", "Nave Stalker"],
	4: ["Rust Knight", "Thorn Troll"], 5: ["Throne Guard", "Ash Revenant"], 6: ["Plague-Year Mourner", "Drowned Novice"]}
const CHAMPION := 1.7     # health of the one in the ring, of one of its kind
const HARDER := 2.2       # and when there is money on it
const BET := 30           # the most a bet pays
static var wish: Array = []   # pictures and tests only: these kinds for certain (--sides=tear,ring)
const FORGOTTEN := -14.0  # how long the hunter forgets you (rules.near)


static func is_side(k: String) -> bool:
	return k.begins_with(KEY)


## The sign a room wears on the map; "" if it is none of these.
static func sign_of(k: String) -> String:
	return KINDS.get(k.trim_prefix(KEY), "") if is_side(k) else ""


## Tonight's: which kinds, and off which of the plan's rooms. Those your pack asks for first.
static func deal(r: RefCounted, seed_: int) -> void:
	var dice := RandomNumberGenerator.new()   # its own, so that the rest of the night falls as it would have
	dice.seed = hash([seed_, "sides"])
	var kinds := KINDS.keys()
	_mix(kinds, dice)
	var sure := kinds.filter(func(k): return r.pack.has(KINDS[k]) or wish.has(k))
	kinds = sure + kinds.filter(func(k): return not sure.has(k))
	var off: Array = r.nooks.duplicate()
	_mix(off, dice)
	for n in maxi(2 + dice.randi() % 2, sure.size()):
		var i: int = r.what.size()
		r.what.append(KEY + kinds[n])
		r.to[i] = [off[n]]
		r.to[off[n]].append(i)
	know(r)


static func _mix(a: Array, dice: RandomNumberGenerator) -> void:
	for i in range(a.size() - 1, 0, -1):
		var j := dice.randi() % (i + 1)
		var t = a[i]
		a[i] = a[j]
		a[j] = t


## The words of those that are there.
static func know(r: RefCounted) -> void:
	for i in range(FIRST, r.what.size()):
		var k: String = r.what[i].trim_prefix(KEY)
		r.names[r.what[i]] = NAMES[k]
		r.text[r.what[i]] = TEXT[k]
		r.choices[r.what[i]] = CHOICES[k]


static func _crowd(r: RefCounted) -> Array:
	return CROWD[r.gate].map(func(k): return r.foe_of(k))


static func _champion(r: RefCounted, much: float) -> Array:
	var f: Dictionary = r.foe_of(CROWD[r.gate][0]).duplicate()
	f["hp"] = float(f.hp) * much
	f["elite"] = true
	return [f]


## What comes of a choice there. k: the room's kind and the choice, as "tear0". m: the one it was asked of.
static func act(r: RefCounted, k: String, m: Dictionary) -> Array:
	match k:
		"tear0": return _through(r)
		"tear1": r._fight(_crowd(r), "side_tear")
		"ring0": r._fight(_champion(r, CHAMPION), "side_ring")
		"ring1": r._fight(_champion(r, HARDER), "side_bet", null, r.loot)
		"cellar0":
			r._add(-20)
			r.fixes.append(["deed", "favor"])
			return [["They go up past you one by one, each with a hand on the next one's back. The last one leaves you what was in her apron."], r.give("tallow")]
		"cellar1":
			r._add(30)
			r.fixes.append(["deed", "rob"])
			return [["Nobody says anything. A child holds out the last one before you ask."]]
		"brazier0":
			r._add(35)
			r.fixes.append(["scorch", 0.15])
			return [["It takes the wick and everybody's eyebrows. For a moment the chain goes tight."]]
		"brazier1": r._fight(_crowd(r), "side_brazier")
		"stone0":
			r.vow = true
			return [["You swear it. The stone is warm afterwards, and waits."]]
		"stone1":
			r.loot += 6
			r.tick(3)
			return [["It comes off with a scream, and there is silver in it."]]
		"grave0", "grave1":
			var alone := k == "grave0"
			r._add(-6 if alone else 0)
			r.tick(3 if alone else 1)
			r.bodies = [CROWD[r.gate][0]] if alone else CROWD[r.gate].duplicate()
			return [["No name, no coffin, and not dead for long."] if alone else ["{n} is down to the shoulders before you have found a spade. There are two in it.", {"n": m.n}], r.give("earth")]
		"camp0": r._fight(_crowd(r), "side_camp")
		"camp1":
			r.tick(3)
			return [["A keg under each arm, and a third one rolling after you."], r.give("powder")]
		"altar0":
			r.fixes.append(["scorch", 0.25])
			return [["Everyone holds a hand over it. It drinks with a small sound, and leaves something black in the bowl."], r.give("salt")]
		"altar1":
			var x: Dictionary = r.dead.back()
			r._lose(x)
			r._passed()
			r.near = FORGOTTEN
			var out := [["{n} lies down on it without being told. Somewhere in the dark the hunter stops, and turns round, and does not know what for.", {"n": x.n}]]
			if r._sulk(x):
				out.append(["{n} saw you do it.", {"n": r.find(str(x.pal)).n}, "bad"])
			return out
		"tear2": return [["You walk round it. For three steps you have two shadows."]]
		"ring2": return [["It lowers its arms, and goes on waiting."]]
		"cellar2": return [["You put a finger on your lips. So do they."]]
		"brazier2", "stone2", "grave2", "camp2", "altar2": return [["You leave it as it is."]]
	return []   # a fight: nothing to say before it


## Out on the other side: a room of the plan you have not seen, or one you have.
static func _through(r: RefCounted) -> Array:
	var ways := range(1, r.DOOR).filter(func(i): return not r.to[i].is_empty() and not r.hold.has(i) and not r.left.has(i))
	var new := ways.filter(func(i): return not r.seen.has(i))
	ways = new if not new.is_empty() else ways
	if ways.is_empty():
		return [["You step through, and you are standing where you stood."]]
	r._add(-8)
	r.at = ways[r.rng.randi() % ways.size()]
	r.from = r.to[r.at].filter(func(i): return i != r.DOOR)[0]
	r.steps += 1
	r.seen[r.at] = true
	return [["Cold, then nothing, then a floor. It is the same gate, and another part of it."]] + r._arrive(false)


## And what a fight there leaves. ks: the kinds of those who fell.
static func won(r: RefCounted, why: String, ks: Array) -> Array:
	r.tick()
	match why:
		"side_tear":
			r.bodies = ks.slice(0, 1)
			return [["The tear closes behind the last of them, all but one end of it."], r.give("thread")]
		"side_ring":
			r.bodies = ks.slice(0, 1)
			r.grand = true
			return [["The skulls knock on the stone, all of them together. The champion is yours, if you want it."]]
		"side_bet":
			var had: int = r.loot
			r.loot += mini(had, BET)
			return [["Nobody saw who pays. It is counted out into your bag all the same: loot {k}.", {"k": r.loot - had}, "good"]]
		"side_brazier":
			r.bodies = ks.slice(0, 1)
			return [["You knock the chain off. It leaves you a coal, and is gone up through the roof."], r.give("coal")]
		"side_camp":
			r.fixes.append(["deed", "siege"])
			return [["It burns for an hour. Whoever comes to your walls next comes without ladders.", {}, "good"]]
	return []
