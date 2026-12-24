# R105: the first hour's guide. The game's tips (TIPS, R18) had no place on the Godot client's screens: its pages are
# drawn from L_UiScreens.townHTML() and the fight from state, not from the web page that carried the tip box. This file
# picks the one card the client shows (L_Inside.state() -> "guide"): the welcome on a fresh game, the current tip
# (the game's own, or one of the guide's moment tips below), or the next of the first steps; and for each, the buttons
# it points at ("a:k", k "*" for any). It also keeps the "New" seals on the tabs of systems that opened since you last
# looked. Everything it remembers lives in S.tips, which saves and loads as it always did.
class_name L_GameGuide
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameFaithStory = preload("res://game/game_faith_story.gd")
const L_GameNights = preload("res://game/game_nights.gd")
const L_GamePacing = preload("res://game/game_pacing.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_Inside = preload("res://game/inside.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
const L_UiInput = preload("res://game/ui_input.gd")
const L_UiPanels = preload("res://game/ui_panels.gd")
const L_UiScreens = preload("res://game/ui_screens.gd")
@warning_ignore_restore("shadowed_global_identifier")

## Which buttons a tip points at, first found first. A pointer names a button by its press: "a:k", or "a:*" for any k.
const POINT := {
	"g_night": ["nightpick:0", "gpick:0"],
	"stats": ["alloc:constitution", "alloc:*"],
	"battle": ["act:siphon", "act:strike"],
	"raise": ["raise:*", "raisebest:*"],
	"skill": ["learn:spear", "learn:*", "tab:skills", "tab:h-hero"],
	"market": ["buypot:hp", "buypot:*"],
	"boss": ["act:ward"],
	"defeat": ["retry:*", "town:*"],
	"doors": ["door:*"],
	"cmd": ["cmd:*"],
	"skmod": ["tab:skills", "tab:h-hero"],
	"salvage": ["tab:gear", "tab:h-hero"],
	"townopen": ["tab:town", "tab:h-necro"],
	"reserve": ["tab:army", "tab:h-army"],
	"faith": ["tab:pantheon", "tab:h-temple"],
	"ult": ["tab:skills", "tab:h-hero"],
	"raid": ["tab:war", "tab:h-valley"],
	"rift": ["tab:rift", "tab:h-valley"],
	"tower": ["tab:tower", "tab:h-valley"],
	"heart": ["tab:hforge", "tab:h-forge"],
	"brews": ["tab:brew", "tab:h-market"],
	"mark": ["mark:*", "tab:army", "tab:h-army"],
	"awaken": ["tab:gear", "tab:h-hero"],
	"bmarket": ["tab:bm", "tab:h-market"],
	"g_siphon": ["act:siphon"],
	"g_lowhp": ["act:pot:hp", "act:siphon", "act:ward"],
	"g_mana": ["act:pot:mp", "act:strike"],
	"g_bossdoor": ["door:rest", "town:*"],
	"g_lvlup": ["alloc:constitution", "alloc:*"],
	"g_gear": ["equip:*", "tab:gear", "tab:h-hero"],
	"g_army": ["tab:army", "tab:h-army"],
	"g_watch": ["rest:*", "tab:gates", "tab:h-valley"],
}

## The first steps (L_UiPanels.FIRST_STEPS, same order) and where each one is done.
const STEP_POINT := [
	["alloc:constitution", "alloc:*"],
	["raise:*", "enter:0", "gpick:0", "tab:gates", "tab:h-valley"],
	["enter:0", "door:*", "gpick:0", "tab:gates", "tab:h-valley"],
	["learn:spear", "learn:*", "tab:skills", "tab:h-hero"],
	["buypot:hp", "buypot:*", "tab:market", "tab:h-market"],
	["enter:*", "tab:gates", "tab:h-valley"],
	["enter:*", "tab:gates", "tab:h-valley"],
	["enter:*", "tab:gates", "tab:h-valley"],
	["enter:*", "tab:gates", "tab:h-valley"],
]
## From this step on the way forward is the next gate not yet cleared: the ring goes on it first.
const STEP_GATES := 6

## Which page a system that opens lives on (L_GamePacing.UNLOCK ids -> a sub-tab), for the "New" seals.
const UNLOCK_TAB := {
	"work": "gear", "brew": "brew", "town": "town", "orders": "town", "faith": "pantheon", "tower": "tower",
	"sieges": "town", "raids": "war", "pit": "pit", "appr": "library", "garden": "garden", "bm": "bm", "ult": "skills",
	"crypt": "crypt", "workshop": "workshop", "cons": "workshop", "trials": "trial", "rift": "rift",
}

## The guide's own moment tips: things a first hour needs said that the game's tips do not say. Each: id, title,
## words (a Callable when it carries numbers), where it may show ("battle", "town", "raise", "defeat") and when.
static var GTIPS: Array = []


static func _top() -> void:
	GTIPS = [
		{"id": "g_lowhp", "at": "battle", "t": "You are badly hurt",
			"m": "Drink a Healing Draught (Q) if you carry one, or use Soul Siphon (2), which heals as it hits. Bone Ward (3) soaks the next blows. If the room is lost, Flee takes you home alive but leaves the room's spoils behind.",
			"when": func(): return J.n(_P().get("hp", 0)) < J.n(L_GamePlayer.pMax()) * 0.4},
		{"id": "g_mana", "at": "battle", "t": "Out of mana",
			"m": "Soul Siphon and Bone Ward cost mana. Every Strike (1) gives some back, and a Mana Tonic (W) fills it. Mana refills when you rest or come home.",
			"when": func(): return J.n(_P().get("mana", 0)) < 6.0},
		{"id": "g_siphon", "at": "battle", "t": "Soul Siphon heals",
			"m": func(): return "Soul Siphon (2) hits for about %d and heals you by what it drains; Strike (1) hits for about %d and gives mana back. Early on, Siphon is the stronger blow. Strike when mana runs low." % [int(L_GamePlayer.pSiph()), int(L_GamePlayer.pAtk())],
			"when": func(): return _turn() >= 2 and J.n(L_GamePlayer.pSiph()) >= J.n(L_GamePlayer.pAtk()) and J.n(_P().get("mana", 0)) >= J.n(L_GameFaithStory.siphonCost())},
		{"id": "g_signs", "at": "battle", "t": "Read the signs",
			"m": "The sign over a foe is its next move. A sword is a blow, a cross a heal, a shield a guard, a flame a great move. The number is its damage, once you know its kind. Click a foe to aim at it (Tab picks the next). Click one of your dead with a gold seal to use its power.",
			"when": func(): return J.t(_tips().get("battle"))},
		{"id": "g_bossdoor", "at": "raise", "t": "The boss is next",
			"m": "The last room of the gate holds its boss. You are hurt, so take the quiet ossuary if it is offered, or Leave with spoils. What you carry home is kept, and the gate waits for you.",
			"when": func(): return _boss_next() and J.n(_P().get("hp", 0)) < J.n(L_GamePlayer.pMax()) * 0.6},
		{"id": "g_lvlup", "at": "town", "t": "You rose a level",
			"m": "Every level brings stat points and a skill point. Press + by a stat in the Status panel. Constitution keeps you alive, Will raises more of the dead.",
			"when": func(): return J.n(_P().get("lvl", 1)) > 1.0 and J.n(_P().get("pts", 0)) > 0.0},
		{"id": "g_gear", "at": "town", "t": "Gear to wear",
			"m": "You carry a piece of gear for an empty slot. Open The Hero, then Gear, and press Equip on it.",
			"when": func(): return _gear_waits()},
		{"id": "g_army", "at": "town", "t": "Your army",
			"m": "The dead you raise wait on The Army page, each with its card, its trait and whether it stands in the front or the back row. Front rows take the blows.",
			"when": func(): return (_S().get("army", []) as Array).size() > 0 and not _seen("army")},
		{"id": "g_night", "at": "town", "t": "Now go down by night",
			"m": "A run brings home gold, bodies and levels. Its keeper falls for good only at night. You choose four, take one light, and walk the gate room by room. That opens the next gate. A night can wait until your last watch, and it ends the day.",
			"when": func(): return L_GameNights.leads() and L_GameNights.next_gate() == 0 and L_GameNights.open(0.0)},
		{"id": "g_watch", "at": "town", "t": "Watches and days",
			"m": "A day has %d watches, the candles at the top. Entering a gate or the Tower burns one; when the last is spent the day ends. Rest until dawn ends it early, and every dawn brings a new daily quest." % int(L_GameData.WATCHES),
			"when": func(): return J.n(_S().get("watches", 0)) < J.n(L_GameData.WATCHES)},
	]
	var acts: Dictionary = L_UiInput.ACTIONS
	acts["gintro"] = func(k = null): intro_done(str(k) != "off")
	acts["gstep"] = func(k = null): _tips()["s:" + str(k)] = 1.0
	acts["gagain"] = func(_k = null): again()
	var tab_f = acts.get("tab")
	acts["tab"] = func(k = null):
		J.fcall(tab_f, [k])
		seen_tab(str(k))
		var cur = L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else null
		if cur != null:
			seen_tab(str(cur))


static func _S() -> Dictionary:
	return L_GameData.S if L_GameData.S is Dictionary else {}


static func _P() -> Dictionary:
	var p = _S().get("player")
	return p if p is Dictionary else {}


static func _tips() -> Dictionary:
	var S_ := _S()
	if not (S_.get("tips") is Dictionary):
		S_["tips"] = {}
	return S_.tips


static func _turn() -> int:
	var r = _S().get("run")
	return int(J.n(r.get("turn", 0))) if r is Dictionary else 0


static func _boss_next() -> bool:
	var r = _S().get("run")
	if not (r is Dictionary) or J.t(r.get("tw")) or J.t(r.get("rift")) or J.t(r.get("siege")):
		return false
	var doors = r.get("doors")
	return doors is Array and doors.size() > 0 and int(J.n(r.get("room", 0))) + 2 == int(J.n(r.get("rooms", 0)))


static func _gear_waits() -> bool:
	var eq = _S().get("equip")
	if not (eq is Dictionary):
		return false
	for it in _S().get("inv", []):
		var d = J.gi(L_GameData.ITEM, it.get("id")) if it is Dictionary else null
		if d is Dictionary and eq.has(str(d.get("slot", ""))) and eq.get(str(d.slot)) == null:
			return true
	return false


static func off() -> bool:
	return J.t(_tips().get("off"))


static func _seen(tab: String) -> bool:
	return J.t(_tips().get("v:" + tab))


## A tab was opened: its "New" seal goes (only tabs that can carry one are written down).
static func seen_tab(k: String) -> void:
	if L_GameData.S == null:
		return
	if k == "army" or UNLOCK_TAB.values().has(k):
		_tips()["v:" + k] = 1.0


static func intro_done(guide: bool) -> void:
	_tips()["intro"] = 1.0
	_tips().erase("again")
	if not guide:
		_tips()["off"] = 1.0


## Options -> Start the guide again: every tip and step shows once more, from the welcome.
static func again() -> void:
	var nv = _tips().get("nv", null)
	L_GameData.S["tips"] = {"again": 1.0}
	if nv != null:
		_tips()["nv"] = nv


static func _fresh_game() -> bool:
	return J.n(_S().get("runs", 0)) == 0.0 and J.n(_S().get("day", 1)) <= 1.0 and J.n(_S().get("ngp", 0)) == 0.0


## The welcome card's four lines: [sign, head, words].
static func intro_lines() -> Array:
	return [
		["atk", "Fight in the gates", "Each gate is a few rooms of foes and a boss. Choose a target, then Strike, Siphon or Ward; the foes answer."],
		["raise", "Raise what you kill", "Every fallen foe leaves a body. Raise it and it fights for you from the next room on."],
		["town", "Grow between runs", "Come home to spend stat and skill points, buy potions and gear, and later build up the necropolis."],
		["day", "Days and watches", "A gate run burns one of the day's watches. A night ends the day, and only a night wins a gate for good and opens the next."],
	]


static func _step() -> Dictionary:
	var steps = L_UiPanels.FIRST_STEPS
	var done := 0
	var first := -1
	for i in steps.size():
		if J.t(J.fcall(steps[i][1], [])):
			done += 1
		elif first < 0 and not J.t(_tips().get("s:" + str(i))):   # "Later" puts one step away, not those after it
			first = i
	if first < 0:
		return {}
	var point: Array = STEP_POINT[first]
	if first >= STEP_GATES:
		var g := _next_gate()
		point = ["enter:%d" % g, "nightpick:%d" % g, "gpick:%d" % g] + (["enter:%d" % (g - 1)] if g > 0 else []) + point   # sealed by level: the one before it
	return {"i": first, "done": done, "n": steps.size(), "t": str(steps[first][0]), "m": str(steps[first][2]),
		"point": point}


## The first of the six gates not cleared yet (the last one if all are).
static func _next_gate() -> int:
	var ti = _S().get("ti")
	var clr = ti.get("clr") if ti is Dictionary else null
	if L_GameNights.leads() and clr is Dictionary and L_GameNights.next_gate() >= 0:   # it goes on by night
		return L_GameNights.next_gate()
	for i in 6:
		if not J.t(J.gi(clr, float(i)) if clr != null else null):
			return i
	return 5


static func _gtip(where: String) -> Dictionary:
	for g in GTIPS:
		if g.at == where and not J.t(_tips().get(g.id)) and bool(g.when.call()):
			return g
	return {}


static func _card_of_tip(t, where: String) -> Dictionary:
	var id := str(J.g(t, "id"))
	var m = J.g(t, "m")
	var words: String = str(m.call()) if m is Callable else str(m)
	return {"kind": "tip", "id": id, "t": str(J.g(t, "t")), "m": words, "point": POINT.get(id, []),
		"cx": L_GameSkillsMarket.tipCx(t) if where == "town" else "", "sys": L_GameSkillsMarket.tipKind(t) == "sys"}


## The one card to show now, or {} for none. Its words are still English; L_Inside translates them.
static func card() -> Dictionary:
	if L_GameData.S == null:
		return {}
	var T_ := _tips()
	if not T_.has("nv"):   # the day the guide first looked: "New" seals count only systems that open from here on
		T_["nv"] = 1.0 if _fresh_game() else J.n(_S().get("day", 1))
	if off():
		return {}
	var mode := str(_S().get("mode", "town"))
	if not J.t(T_.get("intro")) and mode == "town" and (_fresh_game() or J.t(T_.get("again"))):
		return {"kind": "intro", "t": "The Ledger is open", "m": "You are a necromancer with an empty book. Every name written in it answers to you.", "lines": intro_lines()}
	var where := mode if mode in ["battle", "raise", "defeat"] else "town"
	if where == "battle":   # in a fight the guide's urgent words come before the game's own
		var g := _gtip("battle")
		if not g.is_empty():
			return _card_of_tip(g, where)
	var t = L_GameSkillsMarket.currentTip()
	if t != null:
		return _card_of_tip(t, where)
	var g2 := _gtip(where)
	if not g2.is_empty():
		return _card_of_tip(g2, where)
	if where == "town":
		var s := _step()
		if not s.is_empty():
			s["kind"] = "step"
			s["id"] = "s:" + str(s.i)
			return s
	return {}


## The tabs that should wear a "New" seal: each opened system's page and its home, until you have looked.
static func fresh() -> Array:
	if L_GameData.S == null or J.t(_tips().get("off")):
		return []
	var since := J.n(_tips().get("nv", 1))
	var out: Array = []
	for id in UNLOCK_TAB:
		var tab: String = UNLOCK_TAB[id]
		var d := J.n(L_GamePacing.unlkDay(id))
		if d > 0.0 and d >= since and not _seen(tab) and not out.has(tab):
			out.append(tab)
			var h = L_UiScreens.homeOf(tab)
			var hid = J.g(h, "id") if h != null else null
			if hid != null and not out.has(str(hid)):
				out.append(str(hid))
	if (_S().get("army", []) as Array).size() > 0 and not _seen("army") and J.n(_S().get("day", 1)) <= 3.0:
		out.append_array(["army", "h-army"])
	return out


## The card and seals for the client, in the game's language.
static func state() -> Dictionary:
	var c := card()
	var o := {"fresh": fresh(), "on": not off()}
	if c.is_empty():
		return o
	var tx := func(s): return str(L_Inside.tx(s))
	c["t"] = tx.call(c.t)
	c["m"] = tx.call(c.m)
	if c.has("lines"):
		c["lines"] = c.lines.map(func(l): return [l[0], tx.call(l[1]), tx.call(l[2])])
	o["card"] = c
	return o
