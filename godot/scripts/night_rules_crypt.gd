extends "res://scripts/night_rules.gd"
## The Sunken Crypt by night (docs/design/systems/18-one-night.md). Nothing stays down here, and the Warden walks: he
## comes towards your light and your noise. The secret is who he was, and that nobody ever relieved him.

const G := {"k": "Skeleton Guard", "hp": 0.6, "atk": 1.6}
const L := {"k": "Crypt Legionnaire", "hp": 0.6, "atk": 1.5}
const H := {"k": "Crypt Ghoul", "hp": 0.7, "atk": 1.3}
const P := {"k": "Drowned Priest", "hp": 0.7, "atk": 1.2}


func _init() -> void:
	gate = 1
	first = [
		{"id": "bram", "n": "Bram", "k": "Skeleton Guard", "pal": "oda", "does": "speak", "want": "grave", "can": "Knows the old passwords", "wish": "My grave is in the third hall. Take me there."},
		{"id": "oda", "n": "Oda", "k": "Crypt Ghoul", "pal": "bram", "does": "dig", "can": "Digs without tools", "wish": "Do not leave Bram behind."},
		{"id": "lorn", "n": "Father Lorn", "k": "Drowned Priest", "pal": "wick", "does": "bless", "can": "Walks through water, speaks for the dead", "wish": "A family waits at a table. I never blessed them."},
		{"id": "wick", "n": "Wick", "k": "Tunnel Rat", "pal": "lorn", "does": "hear", "can": "Hears the Warden, and shows where he is", "wish": "Keep the light up. Please."}]
	names = {"stair": "The stair", "post": "Guard post", "supper": "The supper table", "flood": "Flooded hall", "chapel": "Cold chapel",
		"graves": "The third hall", "vault": "The silver vault", "cells": "The cells", "door": "The last door"}
	sign_words = {"face": ["His face", "his face, in a family portrait"], "name": ["His name", "his name, on a stone"], "order": ["His order", "his last order"]}
	ends = ["stair", "post", "cells", "door"]
	middle = ["supper", "flood", "chapel", "graves", "vault"]
	nooks = [2, 3, 4, 6]
	# J1 joins 2, 4 and 5; J2 joins 3, 5 and 6 (night_crypt.gd)
	links = [[0, 1], [1, 2], [1, 3], [2, 4], [2, 5], [4, 5], [3, 5], [3, 6], [5, 6], [4, 7], [6, 8], [7, 8]]
	falls = {"j1": [[2, 5], [4, 5]], "j2": [[3, 5], [5, 6]], "e68": [[6, 8]], "e78": [[7, 8]]}
	hunter = {"strong": {"id": "strong", "lvl": 14.0, "hp": 2.6, "atk": 2.0}, "weak": {"id": "weak", "lvl": 7.0, "hp": 0.6, "atk": 1.15}}
	stranger = H
	say_ = {
		"start": [["You go down with your dead and one light. Somewhere below, a warden walks with his keys."], ["Learn who he is. Then come back up."]],
		"drag": "The Warden takes {n} by the arm, gently, and leads them off to the cells. The key turns.",
		"locked": "There is nobody left to take but you. He is gentle about it. The key turns.",
		"found": "You find {list} in the first cell, waiting.",
		"out": ["Your lantern is out. Every sound is keys."],
		"almost": ["He almost believes you, and his sword arm does not."],
		"back": ["You back away. He lets you. He is not here to chase, he is here to hold the door. Then you hear him pick up his keys."],
		"free": [["“Captain Edrik.” Nobody has said it in two hundred years."],
			["He looks at the keys as if someone had just put them in his hand. Then he gives them to you, and walks you up to the stair with his lamp held high."]],
		"fell": ["He does not even hurry."],
		"broke": ["The cage of his helm is empty when it stops. The keys lie in the water. Nobody relieved him, and nobody will."],
		"know": "What you know about the Warden. Know all three, and you can relieve him.",
		"kept": "A lamp nobody saw. +20 light",
		"cover": ["Cover the lantern", "Costs 8 light. In the dark he loses you for a while."],
		"ends": {
			"won": ["He is relieved", "Edrik is not at the gate any more. The keys are yours, and they are heavier than they look."],
			"broke": ["The Warden is broken", "The Crypt is quiet now, and it is your fault. There was another way to end this."],
			"home": ["Back up the stair", "You came home. Below, the keys are still walking."],
			"fell": ["You fell", "What you carried stays down there with you."],
			"locked": ["Locked in", "Another cell, another candle. Someone may come."]}}
	text = {
		"post": "Two guards at their post. They have not looked down in two hundred years.",
		"supper": "A family sits at supper, in water to the wrists. One chair at the head is empty.",
		"flood": "Black water, waist deep. Something gold is lying on the bottom.",
		"chapel": "A cold chapel. A row of candles, never lit. It is the only room with a bolt on the inside.",
		"graves": "Rows of small graves. One is open and has been swept clean.",
		"vault": "The family silver, stacked to the roof. Three guards sit on it like hens.",
		"cells": "Every cell is locked from the outside. Behind the last door, a candle is burning.",
		"door": "The last door. The Warden is standing in front of it. He does not raise his weapon yet. “No one passes.”",
		"caught": "Keys, right behind you. The Warden is in the room."}
	choices = {
		"post": [{"l": "Fight them", "s": "Two foes. Loud."}, {"l": "Let {n} speak", "does": "speak", "s": "Someone here knows the word"}, {"l": "Slip past", "s": "They will be here on your way back"}],
		"supper": [{"l": "Fight them", "s": "Four foes. The portrait may not survive."}, {"l": "Sit in the empty chair", "s": "Takes time. Costs 12 light."}, {"l": "Let {n} bless them", "does": "bless", "s": "Nobody ever did"}],
		"flood": [{"l": "Wade in", "s": "Costs 14 light"}, {"l": "Send {n} under", "does": "bless", "s": "Water does not trouble the drowned"}, {"l": "Leave it", "s": "Quiet and safe"}],
		"chapel": [{"l": "Light the candles", "s": "+25 light. He will see it."}, {"l": "Bolt the door and rest", "s": "Everyone heals. He loses your trail."}],
		"graves": [{"l": "Let {n} lie down", "want": "grave", "s": "Gone for good. It is what they asked for."}, {"l": "Let {n} dig", "does": "dig", "s": "Loot. The one who wants a grave will hate it."}, {"l": "Touch nothing", "s": "Walk on"}],
		"vault": [{"l": "Fight for all of it", "s": "Three foes. The best loot here."}, {"l": "Take what you can reach", "s": "Costs 10 light"}, {"l": "Walk through", "s": "Hands in your sleeves"}],
		"cells": [{"l": "Open the last cell", "s": "The hinges will scream"}, {"l": "Leave it shut", "s": "Some doors are shut for a reason"}],
		"door": [{"l": "“You are relieved, Captain.”", "need": 2, "s": "He will listen, if you know who he is"}, {"l": "Fight him", "s": "He has never lost here"}, {"l": "Step back", "s": "Not yet"}],
		"caught": [{"l": "Cover the light. Do not breathe.", "s": "Half the time it works, rarely in the dark"}, {"l": "Run for it", "s": "Costs 15 light. Someone may be too slow."}, {"l": "Push someone forward", "s": "You choose nobody. It is always the nearest."}]}


func foe_of(k: String) -> Dictionary:
	return {"Skeleton Guard": G, "Crypt Legionnaire": L, "Crypt Ghoul": H, "Drowned Priest": P}[k]


func _do(k: String, m: Dictionary) -> Array:
	match k:
		"post0": _fight([G, G], "post")
		"post1":
			loot += 2
			return [["{n} says one word. Both guards step aside, and one of them hands over a coin.", {"n": m.n}]]
		"post2":
			left[at] = ["Skeleton Guard", "Skeleton Guard"]
			return [["You keep to the wall. Behind you, two heads turn slowly."]]
		"supper0": _fight([H, H, P, H], "supper")
		"supper1":
			_add(-12)
			tick(2)
			return [["You sit. They pass you an empty plate and smile at the picture on the wall: this family, and a tall man with keys."], _sign("face")]
		"supper2":
			if m.get("id") == "lorn":
				m["wish"] = "It is done. I will follow you anywhere."
			fell[at] = []   # they lie down too
			return [["{n} says the words they were owed. One by one they lay down their spoons and close their eyes. On the wall behind them: this family, and a tall man with keys.", {"n": m.n}], _sign("face")]
		"flood0":
			_add(-14)
			loot += 14
			tick()
			return [["The cold puts half your lantern out. You come up with a drowned bride's crown."]]
		"flood1":
			loot += 14
			return [["{n} walks down until it closes overhead, is gone a long time, and comes back with a crown.", {"n": m.n}]]
		"flood2": return [["You walk around the edge. The water follows you a little."]]
		"chapel0":
			_add(25)
			tick(3)
			return [["The candles take one by one. It is beautiful, and it can be seen from everywhere."]]
		"chapel1":
			w = DOOR
			near = _eased(-2.0)
			fixes.append(["rest"])
			if dead.is_empty():
				return [["The keys go past the door, stop, and go on."]]
			var x: Dictionary = dead[rng.randi() % dead.size()]
			var wish := str(x.get("wish", ""))
			return [["The keys go past the door, stop, and go on. In the dark {n} says: “{wish}”", {"n": x.n, "wish": wish if wish != "" else "I had a name. I think it was short."}]]
		"graves0":
			_lose(m)
			_add(20)
			var o := find(str(m.get("pal", "")))
			if not o.is_empty():
				o["pal"] = ""
				o["sulk"] = false
				o["wish"] = "You kept your word. I saw."
			return [["{n} lies down and folds both hands. The stone beside reads EDRIK, CAPTAIN OF KEYS, and that grave is empty. The fire in the bones goes into your lantern on its own.", {"n": m.n}], _sign("name")]
		"graves1":
			loot += 12
			tick()
			var out := [["{n} is quick. Rings, buckles, and an empty coffin with a plate: EDRIK, CAPTAIN OF KEYS.", {"n": m.n}]]
			var b := able("want", "grave")
			if not b.is_empty():
				b["sulk"] = true
				b["wish"] = "Do not speak to me."
				out.append(["{n} turns to face the wall.", {"n": b.n}, "bad"])
			return out + [_sign("name")]
		"graves2": return [["You leave the dead as they are. For once."]]
		"vault0": _fight([G, L, G], "vault")
		"vault1":
			_add(-10)
			loot += 12
			tick()
			return [["A cup. Another cup. One of the guards opens an eye, and you stop at two."]]
		"vault2": return [["You count forty candlesticks and touch none of them."]]
		"cells0":
			tick(2)
			return [["A keeper's bones sit at a desk, the book's chain still on the wrist. He had himself locked in. Pinned to the door is an order: “Hold this post until I return.”"], _sign("order")]
		"cells1": return [["You put your ear to it. Someone in there is writing."]]
		"caught0": return _hide()
		"caught1": return _run()
		"caught2": return _push()
	return []


func _free() -> Array:
	var out := super._free()
	if not signs.has("name"):
		out[0] = ["He hears the order in your mouth."]
	return out


func _hide() -> Array:
	if rng.randf() < (0.5 if light > 0 else 0.2):
		caught = false
		w = _homeward()   # he goes on towards his door
		near = _eased(-1.0)
		_add(-5)
		return [["He stands so close you can smell the river on him. Then the keys move off."]]
	return [["He lifts the cloth off your lantern."], _drag(dead[rng.randi() % dead.size()] if not dead.is_empty() else {})]


func _won(why: String, ks: Array) -> Array:
	match why:
		"post":
			loot += 6
			bodies = ks.slice(0, 1)
			tick()
			return [["Shields break on the stairs."]]
		"supper":
			loot += 12
			bodies = ks.slice(0, 1)
			tick()
			return [["The table goes over. The portrait above it lands face down in the water, ruined."]]
		"vault":
			loot += 32
			bodies = ks.slice(0, 2)
			tick(2)
			return [["It is loud, and it goes on too long."]]
	return []


## A cloth over the lantern: he loses you for a while.
func cover() -> Array:
	if not can_cover():
		return []
	_add(-8)
	for x in to[w]:
		if x != STAIR and not hold.has(x) and dist(x, at) > dist(w, at):
			w = x
			break
	near = _eased(-1.5)
	return [["You pull the cloth over the lantern and count to a hundred. The keys drift away."]]

func can_ask() -> bool:
	return super.can_ask() and light < 100


func _gift() -> String:
	_add(20)
	return "{n} kept a lamp burning, low down, where nobody would see it. You pour it into yours."
