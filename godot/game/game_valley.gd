# Translated from src/game-valley.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameValley
extends RefCounted

static var NEW_CURSES = null
static var MIRROR_K = null
static var THIN_KEEP = null
static var WOUND_TRAIT = null
static var MIST_CRIT = null
static var WIND_RAISE = null
static var VEV = null
static var VEV_IDS = null
static var FEVER_LOSS = null
static var SAINT_KEEP = null

static func _top():
	J.call_static("Object", "assign", [L_GameGateRules.MODS, J.data("game_valley", "MODS+")])
	NEW_CURSES = ["hunger", "mirror", "silent", "long", "thin"]
	MIRROR_K = 1.15
	THIN_KEEP = 2.0
	WOUND_TRAIT = {"venom": ["poison", 0.2, 3.0], "necrotic": ["blight", 0.15, 2.0], "cinderborn": ["burn", 0.2, 2.0]}
	J.call_static("Object", "assign", [L_GameGateRules.OMENS, J.data("game_valley", "OMENS+")])
	J.mc_push(L_GameGateRules.OMEN_NAT, "redmist", "gravewind", "stillair")
	J.mc_push((L_GamePantheon.GOD_OMENS.get("dis") if L_GamePantheon.GOD_OMENS is Dictionary else J.g(L_GamePantheon.GOD_OMENS, "dis")), "redmist")
	J.mc_push((L_GamePantheon.GOD_OMENS.get("choir") if L_GamePantheon.GOD_OMENS is Dictionary else J.g(L_GamePantheon.GOD_OMENS, "choir")), "gravewind")
	J.mc_push((L_GamePantheon.GOD_OMENS.get("vesh") if L_GamePantheon.GOD_OMENS is Dictionary else J.g(L_GamePantheon.GOD_OMENS, "vesh")), "stillair")
	MIST_CRIT = 0.1
	WIND_RAISE = 5.0
	var _f1 = func():
		var _t2 = L_GameDread.dreadOn()
		return (J.eq(J.g(L_GameDread.dreadBand(), "id"), "calm") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _f3 = func(k = null):
		return ((not J.t(weakMinion())) if J.t((k is String and k == "swap")) else (k is String and k == "swap"))
	var _f4 = func():
		return (not not (J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) and J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "met"))))
	var _f5 = func(k_1 = null):
		return ((not J.t(weakMinion())) if J.t((k_1 is String and k_1 == "throw")) else (k_1 is String and k_1 == "throw"))
	var _f6 = func():
		return (not not J.t(L_GamePantheon.faithOf()))
	var _f7 = func(k_2 = null):
		return ((not J.t(L_GamePantheon.faithOf())) if J.t((k_2 is String and k_2 == "kneel")) else (k_2 is String and k_2 == "kneel"))
	VEV = {"mourners": {"vl": 1.0, "name": "Mourners at the gate", "text": "The living have come to the gate with a body on a door. They are not afraid of you today, and they ask nothing.", "opts": [["take", "Take the body they bring (a free raise)"], ["bless", "Bless it and send it home (dread -4)"], ["pass", "Walk past"]], "when": _f1}, "hanged": J.data("game_valley", "VEV.hanged"), "patrol": J.data("game_valley", "VEV.patrol"), "bonemerch": {"vl": 1.0, "name": "The bone merchant", "text": "A dealer in the dead offers a trade: your weakest servant for one of his, sight unseen.", "opts": [["swap", "Trade your weakest minion for a stranger of this gate"], ["pass", "Walk past"]], "off": _f3}, "bell": J.data("game_valley", "VEV.bell"), "statue": J.data("game_valley", "VEV.statue"), "thief": {"vl": 1.0, "name": "The Ledger thief", "text": "A masked agent of your rival crouches over a body with a knife and a stolen page.", "opts": [["duel", "Duel the agent (lose 20% HP: the page or its price)"], ["pass", "Let them go"]], "when": _f4}, "fever": {"vl": 1.0, "name": "The fever pit", "text": "A pit of hot grave-mud bubbles in the floor. What goes in comes out changed, if it comes out.", "opts": [["throw", "Throw in your weakest minion (a new trait; 30%: it is lost)"], ["pass", "Walk past"]], "off": _f5}, "wagon": J.data("game_valley", "VEV.wagon"), "saint": {"vl": 1.0, "name": "The hollow saint", "text": "A statue of another god, hollow inside, and something in it is listening.", "opts": [["kneel", "Kneel (convert to its god, keep 75% of your devotion)"], ["break", "Break it (Profane devotion +20, dread +2)"], ["pass", "Walk past"]], "when": _f6, "off": _f7}}
	J.call_static("Object", "assign", [L_GameGateRules.EVENTS, VEV])
	VEV_IDS = J.call_static("Object", "keys", [VEV])
	FEVER_LOSS = 0.3
	SAINT_KEEP = 0.75
	var _f8 = func():
		return [["take", "Take the ledger"], ["pass", "Leave it in the vat"]]
	var _f9 = func():
		return [["fight", "Fight them off (lose 20% HP, bonus XP)"], ["pay", (("Pay them (" + J.s(L_GameFaithStory.chainGold(1.0))) + " gold)")], ["pass", "Not now"]]
	var _f10 = func(k_3 = null):
		return (J.lt(J.g(L_GameData.S, "gold"), L_GameFaithStory.chainGold(1.0)) if J.t((k_3 is String and k_3 == "pay")) else (k_3 is String and k_3 == "pay"))
	var _f11 = func():
		return [["settle", (("Settle the debt in his name (" + J.s(L_GameFaithStory.chainGold(1.5))) + " gold)")], ["pass", "Not now"]]
	var _f12 = func(k_4 = null):
		return (J.lt(J.g(L_GameData.S, "gold"), L_GameFaithStory.chainGold(1.5)) if J.t((k_4 is String and k_4 == "settle")) else (k_4 is String and k_4 == "settle"))
	var _f13 = func():
		return [["take", "Take the roster"], ["pass", "Leave it"]]
	var _f14 = func():
		return [["rest", "Lay them to rest (lose 25% HP, bonus XP)"], ["pass", "Not now"]]
	var _f15 = func():
		return [["stand", "Stand it yourself (lose 20% HP: every Reserve minion gains a level)"], ["pass", "Not now"]]
	var _f16 = func():
		return [["listen", "Listen for the missing voice"], ["pass", "Walk past"]]
	var _f17 = func():
		return [["search", "Search the crypts (lose 15% HP)"], ["pass", "Not now"]]
	var _f18 = func():
		return [["free", "Free it (Choir devotion +50, or a Soul and full mana)"], ["bind", "Bind it (a cantor's body, raised at Elder, free)"], ["pass", "Not now"]]
	J.call_static("Object", "assign", [L_GameFaithStory.CHAIN_EV, {"tanner": {"chain": "tanner", "start": 1.0, "gate": 0.0, "name": "A ledger in the vats", "text": "Floating in a tanning vat: a ledger of debts, every page signed by the Rat King, every debt unpaid.", "opts": J.getter(_f8)}, "tanner_2": {"chain": "tanner", "gate": 0.0, "name": "The Rat King's creditors", "text": "Three dead moneylenders block the tunnel. They want what the Rat King owes, and you carry his ledger.", "opts": J.getter(_f9), "off": _f10}, "tanner_3": {"chain": "tanner", "gate": 0.0, "name": "Paid in full", "text": "The last line of the ledger is a debt to the warren itself. Pay it, and the Rat King's name is clean.", "opts": J.getter(_f11), "off": _f12}, "warden": {"chain": "warden", "start": 1.0, "gate": 1.0, "name": "The watch roster", "text": "A drowned board lists the crypt's night watch. Three names are scratched out; three are not.", "opts": J.getter(_f13)}, "warden_2": {"chain": "warden", "gate": 1.0, "name": "Three watchmen", "text": "The three watchmen on the roster still keep their posts, rotting in the water. They will not stand down.", "opts": J.getter(_f14)}, "warden_3": {"chain": "warden", "gate": 1.0, "name": "The last watch", "text": "The roster ends with an empty line. Someone has to stand the last watch.", "opts": J.getter(_f15)}, "ashchoir": {"chain": "ashchoir", "start": 1.0, "gate": 3.0, "name": "The missing voice", "text": "The cathedral's choir of bones sings with a gap in it, one voice missing from every hymn.", "opts": J.getter(_f16)}, "ashchoir_2": {"chain": "ashchoir", "gate": 3.0, "name": "The lost cantor", "text": "Deep under the nave, something hums the missing part, alone.", "opts": J.getter(_f17)}, "ashchoir_3": {"chain": "ashchoir", "gate": 3.0, "name": "The cantor found", "text": "The Bishop's cantor, chained in the dark, still singing. It looks at you and waits.", "opts": J.getter(_f18)}}])
	J.call_static("Object", "assign", [L_GameGateRules.EVENTS, L_GameFaithStory.CHAIN_EV])
	J.mc_push(L_GameFaithStory.CHAIN_IDS, "tanner", "warden", "ashchoir")
	J.call_static("Object", "assign", [L_GameFaithStory.CHAIN_NEXT, {"tan1": "tanner_2", "tan2": "tanner_3", "war1": "warden_2", "war2": "warden_3", "ash1": "ashchoir_2", "ash2": "ashchoir_3"}])
	if L_GameFaithStory.PAGE_CHANCE is Dictionary: L_GameFaithStory.PAGE_CHANCE["statue"] = 0.5
	else: J.sk(L_GameFaithStory.PAGE_CHANCE, "statue", 0.5)

static func curseRoom(r = null):
	if (J.t(L_GameGateRules.hasRunMod("hunger")) and J.gt(((r.get("souls") if r is Dictionary else J.g(r, "souls")) if J.t((r.get("souls") if r is Dictionary else J.g(r, "souls"))) else 0.0), 0.0)):
		var _o1 = r
		var _t2 = J.n((_o1.get("souls") if _o1 is Dictionary else J.g(_o1, "souls")))
		if _o1 is Dictionary: _o1["souls"] = _t2 + -1.0
		else: J.sk(_o1, "souls", _t2 + -1.0)
		J.fcall(L_GameRuns.log_, [(("Hunger: a Soul drains away (" + J.s((r.get("souls") if r is Dictionary else J.g(r, "souls")))) + " left)."), "bad"])
		pass

static func armyTrait():
	var n = {}
	for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		if not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))):
			for t in J.iter(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else [])):
				J.si(n, t, J.add((J.gi(n, t) if J.t(J.gi(n, t)) else 0.0), 1.0))
				pass
			pass
		pass
	var b = null
	for t_1 in J.iter(J.call_static("Object", "keys", [n])):
		if (not (b is Array or b is Dictionary or (b and b == b)) or J.gt(J.gi(n, t_1), J.gi(n, b))):
			b = t_1
			pass
		pass
	return b

static func mirrorRoom(list = null):
	if not J.t(L_GameGateRules.hasRunMod("mirror")):
		return null
		pass
	var t = armyTrait()
	if (not (t is Array or t is Dictionary or (t and t == t)) or not J.t(J.gi(L_GameSkillsMarket.TRAITS, t))):
		return null
		pass
	for e in J.iter(list):
		if J.t((e.get("rival") if e is Dictionary else J.g(e, "rival"))):
			continue
			pass
		var _f1 = func(x = null):
			return (not J.eq(x, t))
		if e is Dictionary: e["traits"] = J.mc_concat(J.mc_filter(((e.get("traits") if e is Dictionary else J.g(e, "traits")) if J.t((e.get("traits") if e is Dictionary else J.g(e, "traits"))) else []), _f1), [t])
		else: J.sk(e, "traits", J.mc_concat(J.mc_filter(((e.get("traits") if e is Dictionary else J.g(e, "traits")) if J.t((e.get("traits") if e is Dictionary else J.g(e, "traits"))) else []), _f1), [t]))
		if (not J.t(J.gi(WOUND_TRAIT, t)) and (not (t is String and t == "rimeborn"))):
			var _t2 = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(MIRROR_K)))
			if e is Dictionary: e["hp"] = _t2
			else: J.sk(e, "hp", _t2)
			if e is Dictionary: e["maxHp"] = _t2
			else: J.sk(e, "maxHp", _t2)
			if e is Dictionary: e["atk"] = J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(MIRROR_K)))])
			else: J.sk(e, "atk", J.m_max_v([1.0, J.m_round((J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n(MIRROR_K)))]))
			pass
		pass

static func foeTraitHit(e = null, tg = null):
	if ((not J.t((e.get("traits") if e is Dictionary else J.g(e, "traits"))) or not J.t(J.length_((e.get("traits") if e is Dictionary else J.g(e, "traits"))))) or not J.gt((tg.get("hp") if tg is Dictionary else J.g(tg, "hp")), 0.0)):
		return ""
		pass
	var x = ""
	for t in J.iter((e.get("traits") if e is Dictionary else J.g(e, "traits"))):
		var w = J.gi(WOUND_TRAIT, t)
		if (w is Array or w is Dictionary or (w and w == w)):
			L_GameGateRules.addDot(tg, (w[0] if w is Array and w.size() > 0 else J.gi(w, 0.0)), (J.n((e.get("atk") if e is Dictionary else J.g(e, "atk"))) * J.n((w[1] if w is Array and w.size() > 1 else J.gi(w, 1.0)))), (w[2] if w is Array and w.size() > 2 else J.gi(w, 2.0)))
			if (J.t((tg.get("dots") if tg is Dictionary else J.g(tg, "dots"))) and J.t(J.gi((tg.get("dots") if tg is Dictionary else J.g(tg, "dots")), (w[0] if w is Array and w.size() > 0 else J.gi(w, 0.0))))):
				x = (J.s(x) + (", " + J.mc_toLowerCase(J.g(J.gi(L_GameGateRules.DOTS, (w[0] if w is Array and w.size() > 0 else J.gi(w, 0.0))), "name"))))
				pass
			pass
		else:
			if ((t is String and t == "rimeborn") and J.t(L_GameGateRules.addSt(tg, "chilled", 1.0))):
				x = (J.s(x) + ", chilled")
				pass
		pass
	return x

static func silentNow():
	return L_GameGateRules.hasRunMod("silent")

static func longRooms(mods = null):
	return (1.0 if ((mods is Array or mods is Dictionary or (mods and mods == mods)) and J.mc_includes(mods, "long")) else 0.0)

static func thinRoom(r = null):
	if (not J.t(L_GameGateRules.hasRunMod("thin")) or J.le(J.length_((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))), THIN_KEEP)):
		return null
		pass
	var _f1 = func(c = null):
		return (0.0 if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) else (1.0 if J.t((c.get("elite") if c is Dictionary else J.g(c, "elite"))) else 2.0))
	var k = _f1
	var _f2 = func(a = null, b = null):
		return (J.n(J.fcall(k, [a])) - J.n(J.fcall(k, [b])))
	var keep = J.mc_slice(J.mc_sort(J.mc_slice((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))), _f2), 0.0, THIN_KEEP)
	var gone = (J.length_((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))) - (float(keep.size()) if keep is Array else J.length_(keep)))
	var _f3 = func(c_1 = null):
		return J.mc_includes(keep, c_1)
	if r is Dictionary: r["corpses"] = J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f3)
	else: J.sk(r, "corpses", J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f3))
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": ((((("Thin: " + J.s(gone)) + (" bodies crumble" if J.gt(gone, 1.0) else " body crumbles")) + " to dust before you can reach ") + ("them" if J.gt(gone, 1.0) else "it")) + "."), "c": "bad"})

static func mistCrit():
	return J.add((MIST_CRIT if J.eq(L_GameGateRules.omen(), "redmist") else 0.0), L_GameWx.wxCrit())

static func windRaise():
	return (WIND_RAISE if J.eq(L_GameGateRules.omen(), "gravewind") else 0.0)

static func windSoul():
	return (1.0 if J.eq(L_GameGateRules.omen(), "gravewind") else 0.0)

static func stillAir():
	return J.eq(L_GameGateRules.omen(), "stillair")

static func evOk(k = null):
	return ((not J.t(J.g(J.gi(L_GameGateRules.EVENTS, k), "when"))) if J.t((not J.t(J.g(J.gi(L_GameGateRules.EVENTS, k), "when")))) else (not not J.t(J.mcall(J.gi(L_GameGateRules.EVENTS, k), "when", []))))

static func weakMinion():
	var _f1 = func(m = null):
		var _t2 = ((not J.t((m.get("boss") if m is Dictionary else J.g(m, "boss")))) if J.t((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))) else (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))))
		return ((not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if J.t(((not J.t((m.get("recl") if m is Dictionary else J.g(m, "recl")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((m.get("recl") if m is Dictionary else J.g(m, "recl")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	var _f3 = func(a = null, b = null):
		return ((J.n((a.get("lvl") if a is Dictionary else J.g(a, "lvl"))) - J.n((b.get("lvl") if b is Dictionary else J.g(b, "lvl")))) if J.t((J.n((a.get("lvl") if a is Dictionary else J.g(a, "lvl"))) - J.n((b.get("lvl") if b is Dictionary else J.g(b, "lvl"))))) else (J.n(((a.get("stage") if a is Dictionary else J.g(a, "stage")) if J.t((a.get("stage") if a is Dictionary else J.g(a, "stage"))) else 0.0)) - J.n(((b.get("stage") if b is Dictionary else J.g(b, "stage")) if J.t((b.get("stage") if b is Dictionary else J.g(b, "stage"))) else 0.0))))
	var _t4 = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), _f3), 0.0)
	return (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else null)

static func vlBody(r = null, base = null, free = null):
	var lvl = J.add(J.g(J.gi(L_GameData.RK, (r.get("di") if r is Dictionary else J.g(r, "di"))), "lv"), J.m_floor(J.div(J.n((r.get("room") if r is Dictionary else J.g(r, "room"))), 2.0)))
	var e = L_GameRuns.makeEnemy((r.get("di") if r is Dictionary else J.g(r, "di")), lvl, false)
	if (base is Array or base is Dictionary or (base and base == base)):
		var _f1 = func(x = null):
			return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), base)
		var row = J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))), "mobs"), _f1)
		if (row is Array or row is Dictionary or (row and row == row)):
			var s = L_GamePlayer.mobStats((r.get("di") if r is Dictionary else J.g(r, "di")), lvl, (row[2] if row is Array and row.size() > 2 else J.gi(row, 2.0)), (row[3] if row is Array and row.size() > 3 else J.gi(row, 3.0)), false, false)
			J.call_static("Object", "assign", [e, {"name": (row[0] if row is Array and row.size() > 0 else J.gi(row, 0.0)), "base": (row[0] if row is Array and row.size() > 0 else J.gi(row, 0.0)), "role": (row[1] if row is Array and row.size() > 1 else J.gi(row, 1.0)), "hf": (row[2] if row is Array and row.size() > 2 else J.gi(row, 2.0)), "af": (row[3] if row is Array and row.size() > 3 else J.gi(row, 3.0)), "elite": false, "maxHp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "hp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "atk": (s.get("atk") if s is Dictionary else J.g(s, "atk"))}])
			pass
		pass
	var c = L_GameGateRules.corpseOf(e)
	if (free is Array or free is Dictionary or (free and free == free)):
		if c is Dictionary: c["free"] = true
		else: J.sk(c, "free", true)
		pass
	J.mc_push((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), c)
	return c

static func valleyEv(ev = null, ch = null):
	var E_ = J.gi(L_GameGateRules.EVENTS, (ev.get("id") if ev is Dictionary else J.g(ev, "id")))
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _f1 = func(o = null):
		return (not J.eq((o[0] if o is Array and o.size() > 0 else J.gi(o, 0.0)), ch))
	if (J.mc_every(J.g(E_, "opts"), _f1) or (J.t((E_.get("off") if E_ is Dictionary else J.g(E_, "off"))) and J.t(J.mcall(E_, "off", [ch])))):
		return null
		pass
	var id = (ev.get("id") if ev is Dictionary else J.g(ev, "id"))
	var _f2 = func(k = null):
		var g = L_GameFaithStory.chainGold(k)
		L_GameFaithStory.chainCoin(g)
		return g
	var gold_ = _f2
	if ((id is String and id == "mourners") and (ch is String and ch == "take")):
		var c = vlBody(r, null, true)
		L_GamePlayer.tally("mourners")
		return {"m": (("You take the body from the mourners. " + J.s((c.get("name") if c is Dictionary else J.g(c, "name")))) + " waits with the others; raising it costs no mana."), "c": "ok"}
		pass
	if ((id is String and id == "mourners") and (ch is String and ch == "bless")):
		L_GameDread.dread((-4.0))
		L_GamePlayer.tally("mourners")
		return {"m": "You bless the dead one and send it home. The living will speak of it (dread -4).", "c": "ok"}
		pass
	if ((id is String and id == "hanged") and (ch is String and ch == "cut")):
		var d = L_GameFaithStory.chainHp(0.15)
		var h = J.gi(L_GameData.HEXER_FOES, (r.get("di") if r is Dictionary else J.g(r, "di")))
		var c_1 = vlBody(r, ((h[0] if h is Array and h.size() > 0 else J.gi(h, 0.0)) if (h is Array or h is Dictionary or (h and h == h)) else h), false)
		return {"m": (((("You cut the choir down. One of them claws you for " + J.s(d)) + " HP before it dies. ") + J.s((c_1.get("name") if c_1 is Dictionary else J.g(c_1, "name")))) + "'s body can be raised."), "c": ""}
		pass
	if ((id is String and id == "hanged") and (ch is String and ch == "leave")):
		var p = (L_GamePantheon.deed("choir", J.div(J.div(15.0, J.n((L_GamePantheon.DEED_K.get("choir") if L_GamePantheon.DEED_K is Dictionary else J.g(L_GamePantheon.DEED_K, "choir")))), J.n(L_GameTown2.templeDev()))) if J.eq(L_GamePantheon.faithOf(), "choir") else 0.0)
		return {"m": ("You leave them singing. The Choir hears its own (+15 devotion)." if (p is Array or p is Dictionary or (p and p == p)) else "You leave them singing. No god of yours is listening."), "c": ("ok" if (p is Array or p is Dictionary or (p and p == p)) else "")}
		pass
	if ((id is String and id == "patrol") and (ch is String and ch == "spare")):
		L_GameDread.dread((-3.0))
		return {"m": "You point the patrol back to the light. They will tell the town the dead let them live (dread -3).", "c": "ok"}
		pass
	if ((id is String and id == "patrol") and (ch is String and ch == "raise")):
		vlBody(r, null, true)
		vlBody(r, null, true)
		L_GameDread.dread(3.0)
		L_GamePlayer.tally("patrolRaised")
		return {"m": "The patrol joins the bodies on the floor. Two of them can be raised for free (dread +3).", "c": "ok"}
		pass
	if ((id is String and id == "bonemerch") and (ch is String and ch == "swap")):
		var m = weakMinion()
		if not (m is Array or m is Dictionary or (m and m == m)):
			return null
			pass
		L_GameRuns.returnGear(m)
		var _f3 = func(x = null):
			return (not J.eq(x, m))
		if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3)
		else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3))
		L_GameFaithStory.bondsClean()
		var c_2 = vlBody(r, null, true)
		if c_2 is Dictionary: c_2["lvl"] = J.m_max_v([(c_2.get("lvl") if c_2 is Dictionary else J.g(c_2, "lvl")), (m.get("lvl") if m is Dictionary else J.g(m, "lvl"))])
		else: J.sk(c_2, "lvl", J.m_max_v([(c_2.get("lvl") if c_2 is Dictionary else J.g(c_2, "lvl")), (m.get("lvl") if m is Dictionary else J.g(m, "lvl"))]))
		L_GamePlayer.tally("swapped")
		return {"m": (((((("The merchant takes " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " away. In its place, ") + J.s((c_2.get("name") if c_2 is Dictionary else J.g(c_2, "name")))) + " (Lv ") + J.s((c_2.get("lvl") if c_2 is Dictionary else J.g(c_2, "lvl")))) + ") waits to be raised for free."), "c": ""}
		pass
	if ((id is String and id == "bell") and (ch is String and ch == "ring")):
		if L_GameData.S is Dictionary: L_GameData.S["omenNext"] = {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": L_GameData.pick(L_GameGateRules.OMEN_NAT)}
		else: J.sk(L_GameData.S, "omenNext", {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": L_GameData.pick(L_GameGateRules.OMEN_NAT)})
		return {"m": (("The bell tolls under the water. Tomorrow brings " + J.s(J.g(J.gi(L_GameGateRules.OMENS, J.g((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")), "id")), "name"))) + "."), "c": "ok"}
		pass
	if ((id is String and id == "bell") and (ch is String and ch == "silence")):
		if L_GameData.S is Dictionary: L_GameData.S["omenNext"] = {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": null}
		else: J.sk(L_GameData.S, "omenNext", {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": null})
		return {"m": "You muffle the bell with mud. Tomorrow's sky will be still.", "c": ""}
		pass
	if ((id is String and id == "statue") and (ch is String and ch == "read")):
		if J.t(L_GameFaithStory.findPage("statue", r)):
			return {"m": "You read the worn words, and under the bowl lies a torn page.", "c": "ok"}
			pass
		var xp = L_GameFaithStory.chainXp()
		return {"m": (("The words are a prayer for the dead. You learn something from them (+" + J.s(xp)) + " XP)."), "c": "ok"}
		pass
	if ((id is String and id == "statue") and (ch is String and ch == "tears")):
		if J.lt(J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "mp"), L_GameBrew.beltMax()):
			var _o4 = (L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))
			var _t5 = J.n((_o4.get("mp") if _o4 is Dictionary else J.g(_o4, "mp")))
			if _o4 is Dictionary: _o4["mp"] = _t5 + 1.0
			else: J.sk(_o4, "mp", _t5 + 1.0)
			return {"m": "You bottle the black tears: a mana draught for your belt.", "c": "ok"}
			pass
		var g_1 = J.fcall(gold_, [0.5])
		return {"m": (("Your belt is full. You sell the tears to the next dead man you meet: " + J.s(g_1)) + " gold."), "c": "ok"}
		pass
	if ((id is String and id == "thief") and (ch is String and ch == "duel")):
		var al = L_GameAfter.thiefAlly(r)
		if (al is Array or al is Dictionary or (al and al == al)):
			return al
			pass
		pass
	if ((id is String and id == "thief") and (ch is String and ch == "duel")):
		var d_1 = L_GameFaithStory.chainHp(0.2)
		L_GamePlayer.tally("thiefDuels")
		if J.t(L_GameFaithStory.findPage("statue", r)):
			return {"m": (("You cut the agent down for " + J.s(d_1)) + " HP of your own and take back the stolen page."), "c": "ok"}
			pass
		var g_2 = J.fcall(gold_, [1.2])
		return {"m": (((("You cut the agent down for " + J.s(d_1)) + " HP of your own. The page burns, but their purse does not: ") + J.s(g_2)) + " gold."), "c": "ok"}
		pass
	if ((id is String and id == "fever") and (ch is String and ch == "throw")):
		var m_1 = weakMinion()
		if not (m_1 is Array or m_1 is Dictionary or (m_1 and m_1 == m_1)):
			return null
			pass
		L_GamePlayer.tally("fever")
		if J.lt(J.m_random(), FEVER_LOSS):
			if J.t(L_GameWorkshop.consBreak(m_1, null)):
				return {"m": (J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))) + " comes apart in the fever pit. The Workshop can mend it."), "c": "bad"}
				pass
			L_GameRuns.returnGear(m_1)
			var _f6 = func(x_1 = null):
				return (not J.eq(x_1, m_1))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f6)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f6))
			L_GamePhasesTown.memorialize(m_1, {"g": (r.get("di") if r is Dictionary else J.g(r, "di"))})
			return {"m": (J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))) + " sinks into the fever pit and does not come back."), "c": "bad"}
			pass
		var old = (J.gi((m_1.get("traits") if m_1 is Dictionary else J.g(m_1, "traits")), (J.length_((m_1.get("traits") if m_1 is Dictionary else J.g(m_1, "traits"))) - 1.0)) if J.t(J.length_((m_1.get("traits") if m_1 is Dictionary else J.g(m_1, "traits")))) else null)
		var _f7 = func(t = null):
			return (not J.eq(t, old))
		var nt = L_GameSkillsMarket.rollTrait(J.mc_filter((m_1.get("traits") if m_1 is Dictionary else J.g(m_1, "traits")), _f7))
		if (old is Array or old is Dictionary or (old and old == old)):
			J.si((m_1.get("traits") if m_1 is Dictionary else J.g(m_1, "traits")), (J.length_((m_1.get("traits") if m_1 is Dictionary else J.g(m_1, "traits"))) - 1.0), nt)
			pass
		else:
			J.mc_push((m_1.get("traits") if m_1 is Dictionary else J.g(m_1, "traits")), nt)
			pass
		L_GamePlayer.syncMinion(m_1)
		return {"m": ((((J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))) + " crawls out of the pit changed: ") + ((J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, old), "name")) + " is gone, ") if (old is Array or old is Dictionary or (old and old == old)) else "")) + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, nt), "name"))) + " instead."), "c": "ok"}
		pass
	if ((id is String and id == "wagon") and (ch is String and ch == "cargo")):
		var row = J.gi(J.g(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))), "mobs"), 0.0)
		var key = (row[0] if row is Array and row.size() > 0 else J.gi(row, 0.0))
		if r is Dictionary: r["troph"] = ((r.get("troph") if r is Dictionary else J.g(r, "troph")) if J.t((r.get("troph") if r is Dictionary else J.g(r, "troph"))) else {})
		else: J.sk(r, "troph", ((r.get("troph") if r is Dictionary else J.g(r, "troph")) if J.t((r.get("troph") if r is Dictionary else J.g(r, "troph"))) else {}))
		J.si((r.get("troph") if r is Dictionary else J.g(r, "troph")), key, J.add((J.gi((r.get("troph") if r is Dictionary else J.g(r, "troph")), key) if J.t(J.gi((r.get("troph") if r is Dictionary else J.g(r, "troph")), key)) else 0.0), 3.0))
		return {"m": (("You take the cargo: 3 " + J.s(key)) + " trophies."), "c": "ok"}
		pass
	if ((id is String and id == "wagon") and (ch is String and ch == "help")):
		L_GameDread.dread((-2.0))
		var g_3 = J.fcall(gold_, [0.6])
		return {"m": (("You lift the wheel. The driver pays you " + J.s(g_3)) + " gold and swears he never saw you (dread -2)."), "c": "ok"}
		pass
	if ((id is String and id == "saint") and (ch is String and ch == "kneel")):
		var g_4 = (ev.get("g") if ev is Dictionary else J.g(ev, "g"))
		var _t8 = (J.g((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev") if J.t((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith"))) else (L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")))
		var dev = (_t8 if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else 0.0)
		if not J.t(L_GamePantheon.convert_(g_4)):
			return null
			pass
		J.sk((L_GameData.S.get("faith") if L_GameData.S is Dictionary else J.g(L_GameData.S, "faith")), "dev", J.m_floor((J.n(dev) * J.n(SAINT_KEEP))))
		return {"m": (("You kneel to " + J.s(J.g(J.gi(L_GamePantheon.FAITH, g_4), "name"))) + ". Three quarters of your devotion comes with you."), "c": "ok"}
		pass
	if ((id is String and id == "saint") and (ch is String and ch == "break")):
		L_GameDread.dread(2.0)
		var p_1 = (L_GamePantheon.deed("dis", J.div(J.div(20.0, J.n((L_GamePantheon.DEED_K.get("dis") if L_GamePantheon.DEED_K is Dictionary else J.g(L_GamePantheon.DEED_K, "dis")))), J.n(L_GameTown2.templeDev()))) if J.eq(L_GamePantheon.faithOf(), "dis") else 0.0)
		return {"m": (("You break the hollow saint" + (". The Profane approve (+20 devotion)." if (p_1 is Array or p_1 is Dictionary or (p_1 and p_1 == p_1)) else ".")) + " The town hears of it (dread +2)."), "c": ("ok" if (p_1 is Array or p_1 is Dictionary or (p_1 and p_1 == p_1)) else "")}
		pass
	return null

static func chainGate(k = null):
	return ((J.g(J.gi(L_GameGateRules.EVENTS, k), "gate") == null) if J.t((J.g(J.gi(L_GameGateRules.EVENTS, k), "gate") == null)) else (not not (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di"), J.g(J.gi(L_GameGateRules.EVENTS, k), "gate")))))

static func valleyChain(id = null, ch = null, go = null, end = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if ((id is String and id == "tanner") and (ch is String and ch == "take")):
		J.fcall(go, ["tan1"])
		return {"m": "You fish out the ledger. The Rat King owed everyone.", "c": ""}
		pass
	if ((id is String and id == "tanner_2") and (ch is String and ch == "fight")):
		var d = L_GameFaithStory.chainHp(0.2)
		var xp = L_GameFaithStory.chainXp()
		J.fcall(go, ["tan2"])
		return {"m": (((("You send the creditors back to their graves. It costs " + J.s(d)) + " HP; +") + J.s(xp)) + " XP."), "c": "bad"}
		pass
	if ((id is String and id == "tanner_2") and (ch is String and ch == "pay")):
		var g = L_GameFaithStory.chainGold(1.0)
		var _o1 = L_GameData.S
		var _t2 = (J.n(J.g(_o1, "gold")) - J.n(g))
		J.sk_acc(_o1, "gold", _t2)
		J.fcall(go, ["tan2"])
		return {"m": (("You pay the creditors " + J.s(g)) + " gold. They cross the debt out and fade."), "c": ""}
		pass
	if ((id is String and id == "tanner_3") and (ch is String and ch == "settle")):
		var g_1 = L_GameFaithStory.chainGold(1.5)
		var _o3 = L_GameData.S
		var _t4 = (J.n(J.g(_o3, "gold")) - J.n(g_1))
		J.sk_acc(_o3, "gold", _t4)
		J.fcall(end, [])
		L_GamePlayer.tally("paidFull")
		return {"m": (("You pay " + J.s(g_1)) + " gold into the warren's mud. The Rat King's name is clean, and the Ledger marks you Paid in Full."), "c": "ok"}
		pass
	if ((id is String and id == "warden") and (ch is String and ch == "take")):
		J.fcall(go, ["war1"])
		return {"m": "You take the roster. Three names wait.", "c": ""}
		pass
	if ((id is String and id == "warden_2") and (ch is String and ch == "rest")):
		var d_1 = L_GameFaithStory.chainHp(0.25)
		var xp_1 = L_GameFaithStory.chainXp()
		J.fcall(go, ["war2"])
		return {"m": (((("You lay the three watchmen to rest. It costs " + J.s(d_1)) + " HP; +") + J.s(xp_1)) + " XP."), "c": "bad"}
		pass
	if ((id is String and id == "warden_3") and (ch is String and ch == "stand")):
		var d_2 = L_GameFaithStory.chainHp(0.2)
		var _f5 = func(m = null):
			return (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))
		var R = J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f5)
		for m_1 in J.iter(R):
			if m_1 is Dictionary: m_1["lvl"] = J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), J.add((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")), 1.0)])
			else: J.sk(m_1, "lvl", J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), J.add((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")), 1.0)]))
			L_GamePlayer.syncMinion(m_1)
			pass
		J.fcall(end, [])
		L_GamePlayer.tally("lastWatch")
		return {"m": ((("You stand the last watch through the night for " + J.s(d_2)) + " HP. ") + ((((("Your Reserve watched with you: " + J.s((float(R.size()) if R is Array else J.length_(R)))) + " minion") + ("s gain" if ((float(R.size()) if R is Array else J.length_(R)) > 1.0) else " gains")) + " a level.") if J.t((float(R.size()) if R is Array else J.length_(R))) else "Your Reserve is empty; only you learn from it.")), "c": "ok"}
		pass
	if ((id is String and id == "ashchoir") and (ch is String and ch == "listen")):
		J.fcall(go, ["ash1"])
		return {"m": "You hear it, faintly: the missing voice, somewhere below.", "c": ""}
		pass
	if ((id is String and id == "ashchoir_2") and (ch is String and ch == "search")):
		var d_3 = L_GameFaithStory.chainHp(0.15)
		J.fcall(go, ["ash2"])
		return {"m": (("You search the crypts for " + J.s(d_3)) + " HP of scrapes and bites, and find where the humming comes from."), "c": ""}
		pass
	if ((id is String and id == "ashchoir_3") and (ch is String and ch == "free")):
		J.fcall(end, [])
		L_GamePlayer.tally("cantorFreed")
		if J.eq(L_GamePantheon.faithOf(), "choir"):
			L_GamePantheon.deed("choir", J.div(J.div(50.0, J.n((L_GamePantheon.DEED_K.get("choir") if L_GamePantheon.DEED_K is Dictionary else J.g(L_GamePantheon.DEED_K, "choir")))), J.n(L_GameTown2.templeDev())))
			return {"m": "You break the cantor's chain. The choir is whole again, and the Choir remembers it (+50 devotion).", "c": "ok"}
			pass
		var got = L_GamePhasesTown.gainSoul()
		if P_ is Dictionary: P_["mana"] = L_GamePlayer.pMana()
		else: J.sk(P_, "mana", L_GamePlayer.pMana())
		return {"m": (("You break the cantor's chain. It sings you whole: full mana" + (((((" and a Soul (" + J.s((r.get("souls") if r is Dictionary else J.g(r, "souls")))) + "/") + J.s(L_GamePhasesTown.SOUL_MAX)) + ")") if (got is Array or got is Dictionary or (got and got == got)) else "")) + "."), "c": "ok"}
		pass
	if ((id is String and id == "ashchoir_3") and (ch is String and ch == "bind")):
		var c = vlBody(r, "Choir Cantor", true)
		if c is Dictionary: c["st2"] = 1.0
		else: J.sk(c, "st2", 1.0)
		J.fcall(end, [])
		L_GamePlayer.tally("cantorBound")
		return {"m": "You bind the cantor to the Ledger. Its body waits to rise at Elder, for free.", "c": "ok"}
		pass
	return null

static func cantorStage(c = null, m = null):
	if (not (c is Array or c is Dictionary or (c and c == c)) or not J.t((c.get("st2") if c is Dictionary else J.g(c, "st2")))):
		return null
		pass
	if m is Dictionary: m["stage"] = 2.0
	else: J.sk(m, "stage", 2.0)
	J.mc_push((m.get("traits") if m is Dictionary else J.g(m, "traits")), L_GameSkillsMarket.rollTrait((m.get("traits") if m is Dictionary else J.g(m, "traits"))))
	J.mc_push((m.get("traits") if m is Dictionary else J.g(m, "traits")), L_GameSkillsMarket.rollTrait((m.get("traits") if m is Dictionary else J.g(m, "traits"))))

