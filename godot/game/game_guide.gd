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
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameTurns = preload("res://game/game_turns.gd")
const L_Inside = preload("res://game/inside.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
const L_UiInput = preload("res://game/ui_input.gd")
const L_UiPanels = preload("res://game/ui_panels.gd")
const L_UiScreens = preload("res://game/ui_screens.gd")
@warning_ignore_restore("shadowed_global_identifier")

## Which buttons a tip points at, first found first. A pointer names a button by its press: "a:k", or "a:*" for any k.
const POINT := {
	"stats": ["alloc:constitution", "alloc:*"],
	"battle": ["act:siphon", "act:strike"],
	"g_turns": ["act:strike"],
	"g_yours": ["tmove:strike"],
	"g_move": ["tmove:role"],
	"g_next": ["tmove:wait"],
	"g_power": ["tmove:elder"],
	"raise": ["raise:*", "raisebest:*", "raiseres:*"],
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
	"g_bossdoor": ["town:*"],
	"g_lvlup": ["alloc:constitution", "alloc:*", "tab:h-valley"],
	"g_gear": ["equip:*", "tab:gear", "tab:h-hero"],
	"g_army": ["tab:army", "tab:h-army"],
}

## The first steps (L_UiPanels.FIRST_STEPS, same order) and where each one is done.
const STEP_POINT := [
	["alloc:constitution", "alloc:*"],
	["raise:*", "enter:0", "gpick:0", "tab:gates", "tab:h-valley"],
	["enter:0", "door:*", "gpick:0", "tab:gates", "tab:h-valley"],
	["learn:spear", "learn:*", "tab:skills", "tab:h-hero"],
	["buypot:hp", "buypot:*", "tab:market", "tab:h-market"],
	["nightpick:0", "gpick:0", "tab:gates", "tab:h-valley"],
	["enter:*", "tab:gates", "tab:h-valley"],
	["enter:*", "tab:gates", "tab:h-valley"],
	["enter:*", "tab:gates", "tab:h-valley"],
]
## From this step on the way forward is the next gate not yet cleared: the ring goes on it first.
const STEP_GATES := 6

## What a dawn of a first game opened (L_GamePacing.ORDER): what it is and what it does for a night, the buttons it points
## at, and the game's own tips it stands in for.
const OPENS := {
	"town": ["The town rises", "Raise houses here: each one helps for good. Bounties open too. A bounty claimed gives a Buyer's list, and with it a night's loot is worth half as much again.", ["tab:town", "tab:h-necro"], ["townopen", "reserve"]],
	"work": ["The workbench", "Break gear you will not wear into bone dust, and use the dust to better what you do wear. It is on the Gear page.", ["tab:gear", "tab:h-hero"], ["salvage"]],
	"valley": ["The valley map", "Villages ask for favors. Do one and it gives you Village tallow: carry it down and walking burns a third less light.", ["tab:vmap", "tab:h-valley"], ["board"]],
	"brew": ["Brewing", "Trophies from the fallen brew into drinks, oils and charms. Drinks on your belt go down with you at night.", ["tab:brew", "tab:h-market"], ["brews"]],
	"fuse": ["The Flesh Pit", "Two of your dead can become one stronger. Only four go down at night, so one strong body beats two weak ones.", ["tab:fuse", "tab:h-pit"], []],
	"heat": ["Harder gates", "A gate you have won can be run on Hard. Clear it so and you bring home Black salt: the first body you raise at night rises as an elite.", ["tab:gates", "tab:h-valley"], ["heat"]],
	"raids": ["The War table", "A Commander of yours can lead a squad against a gate you have won. If they win, you get a Scout's map: every room of a night, known from the start.", ["tab:war", "tab:h-valley"], ["raid"]],
	"faith": ["The Temple", "Five Old Gods will hear an oath. Each gives a boon at every rank and asks a vow. You may also swear to none.", ["tab:pantheon", "tab:h-temple"], ["faith"]],
	"tower": ["The Hell Tower", "A climb of its own, one fight a floor. Every tenth floor has a warden, and a warden leaves Tower coal: when your lantern goes out at night, it lights again.", ["tab:tower", "tab:h-valley"], ["tower"]],
	"bm": ["The black market", "Every seventh day a stall trades without gold: hearts, bone dust, a set piece or a Soul.", ["tab:bm", "tab:h-market"], ["bmarket"]],
}

## The cards as pictures (docs: R118). state() hands the client a card with, besides what it had (kind, id, point, cx...):
##   t     the title, at most four words             s  the one line on the card, translated
##   m     today's full text, for hover              pics  the strip, left to right: one to three signs with joints between
## Each entry of pics is a joint, one of the strings
##   "->" this gives that    "+" this with that    "," only side by side
## or a sign, [kind, name]:
##   rec, cb, coin, vessel, own, crypt   screens.gd match_sign(ci, kind, name, ...) draws it, as on the buttons
##   page   the sign the tab of that id wears: screens.gd SUB_SIGN[name]
##   key    a key cap: "1", "2" or "W"; with a controller its own sign for that press (pad.gd: 1 strike, 2 role, W wait)
##   mark   the sign over a foe: Figure.intent_icon(name): atk, shield, charge
##   pack   night_signs.gd draw(ci, name, ...): light (the lantern), loot (a sack), coal, tallow, salt, map, list
##   art    nothing wears it yet, guide.gd draws it: plus (the + button), foe, minion, body (a fallen one), row (minions side
##          by side), faces (the round order), seal (an Elder's gold seal), mana (a blue drop), arch (one door), arches
##          (three), candles (three), pips (four rooms), village, throne
## The welcome keeps its "lines" ([sign, head, words]) and has no pics.
## CARDS: [pics, line, title if the card's own is too long]. The key is the card's id; a card of many faces says which one
## in "face" (g_move:<role>, ready:<what>, sealed).
const CARDS := {
	"stats": [[["art", "plus"], "->", ["rec", "level"]], "Constitution keeps you alive. Will raises the dead."],
	"s:0": [[["art", "plus"], "->", ["rec", "level"]], "Constitution keeps you alive. Will raises the dead."],
	"battle": [[["art", "foe"], "+", ["cb", "strike"]], "Click a foe, then a blow."],
	"g_turns": [[["art", "foe"], "+", ["key", "1"]], "Click a foe, then strike."],
	"g_yours": [[["art", "minion"], "->", ["art", "foe"]], "The one in the light acts. Click a foe.", "Your minion's turn"],
	"g_move:vanguard": [[["key", "2"], "->", ["cb", "cmd_vanguard"]], "Every foe must strike it."],
	"g_move:striker": [[["key", "2"], "->", ["art", "foe"]], "A sure crit on a foe readying a great blow."],
	"g_move:mender": [[["key", "2"], "->", ["cb", "ward"]], "Click who needs a shield."],
	"g_move:reaper": [[["key", "2"], "->", ["art", "foe"]], "Double damage on a badly hurt foe."],
	"g_move:hexer": [[["key", "2"], "->", ["cb", "curse"]], "Its whole row is cursed."],
	"g_next": [[["art", "faces"], "->", ["key", "W"]], "Wait sends this one to the end."],
	"g_lowhp": [[["cb", "siphon"], "+", ["cb", "pot_hp"]], "Both heal you."],
	"g_mana": [[["cb", "strike"], "->", ["art", "mana"]], "Each Strike gives some back."],
	"g_siphon": [[["cb", "siphon"], "->", ["own", "heart"]], "It hits, and it heals you."],
	"g_signs": [[["mark", "atk"], ",", ["mark", "shield"], ",", ["mark", "charge"]], "The sign over a foe is its next move."],
	"g_power": [[["art", "seal"]], "An Elder's third tile is a great power."],
	"boss": [[["mark", "charge"], "->", ["cb", "ward"]], "Bone Ward soaks it. Grave Chill can break it.", "A great blow comes"],
	"raise": [[["art", "body"], "->", ["art", "minion"]], "Raise one. It fights for you."],
	"s:1": [[["art", "body"], "->", ["art", "minion"]], "Raise one. It fights for you."],
	"doors": [[["art", "arches"]], "Each door tells what kind of room it leads to."],
	"g_bossdoor": [[["rec", "skull"]], "You are hurt. You may leave. The gate waits."],
	"event": [[["crypt", "shrine"]], "Walking past is always safe."],
	"defeat": [[["rec", "skull"], "->", ["art", "arch"]], "Try the room again, or go home."],
	"skill": [[["rec", "level"], "->", ["cb", "spear"]], "Learn Bone Spear first.", "A skill point"],
	"s:3": [[["rec", "level"], "->", ["cb", "spear"]], "Learn Bone Spear first."],
	"market": [[["coin", "gold"], "->", ["cb", "pot_hp"]], "Buy a Healing Draught."],
	"s:4": [[["coin", "gold"], "->", ["cb", "pot_hp"]], "Buy a Healing Draught.", "The Bone Market"],
	"g_lvlup": [[["art", "plus"], "->", ["rec", "level"]], "Press + by a stat."],
	"g_gear": [[["pack", "loot"], "->", ["own", "h-hero"]], "Put it on."],
	"g_army": [[["art", "row"]], "The front row takes the blows."],
	"g_watch": [[["art", "candles"]], "A gate burns one. The last ends the day."],
	"s:2": [[["art", "pips"], "->", ["rec", "skull"]], "Four rooms. The Rat King is last."],
	"s:5": [[["pack", "light"], "->", ["own", "gate"]], "Only a night wins a gate for good.", "The Warren by night"],
	"s:6": [[["own", "gate"], "->", ["own", "h-necro"]], "Win gates, and the town rises."],
	"s:7": [[["own", "gate"], "->", ["rec", "tower"]], "Win gates, and the Tower opens."],
	"s:8": [[["art", "throne"]], "The last gate.", "Break the Throne"],
	"sealed": [[["rec", "level"], "->", ["own", "gate"]], "It asks for level %d.", "The gate is sealed"],
	"ready:stats": [[["rec", "level"]], "Spend your points."],
	"ready:skill": [[["page", "skills"]], "Learn a skill."],
	"ready:gear": [[["page", "gear"]], "Better gear waits."],
	"ready:potion": [[["cb", "pot_hp"]], "Buy a Healing Draught."],
	"ready:dead": [[["art", "minion"]], "Raise more dead first."],
	"o:town": [[["own", "h-necro"], "->", ["pack", "list"]], "A claimed bounty makes night loot worth more."],
	"o:work": [[["page", "gear"], "->", ["coin", "dust"]], "Break what you do not wear."],
	"o:valley": [[["art", "village"], "->", ["pack", "tallow"]], "A favor makes your light last longer."],
	"o:brew": [[["coin", "parts"], "->", ["vessel", "flask"]], "Brew drinks. Your belt goes down with you at night."],
	"o:fuse": [[["art", "minion"], "+", ["art", "minion"]], "Two of your dead become one stronger."],
	"o:heat": [[["own", "gate"], "->", ["pack", "salt"]], "Black salt: your first body at night rises as an elite."],
	"o:raids": [[["cb", "elder"], "->", ["pack", "map"]], "A won raid shows every room of a night."],
	"o:faith": [[["art", "candles"]], "Swear to a god, or to none."],
	"o:tower": [[["rec", "tower"], "->", ["pack", "coal"]], "Coal lights a dead lantern again."],
	"o:bm": [[["pack", "loot"], "+", ["coin", "seal"]], "Every seventh day. No gold taken."],
}
## All other tips: one sign, and the first sentence of their text. Those not here wear the sign of the first tab they point at.
const SIGNS := {
	"trait": ["rec", "traits"], "armor": ["cb", "guard"], "trophy": ["coin", "parts"], "dots": ["rec", "hit"], "rolls": ["page", "gear"],
	"curse": ["page", "gates"], "cmd": ["cb", "cmd_striker"], "affix": ["rec", "traits"], "phase": ["mark", "charge"], "bounty": ["coin", "gold"],
	"ult": ["cb", "ult"], "siege": ["rec", "siege"], "heat": ["page", "gates"], "bless": ["page", "pantheon"], "records": ["page", "rec"],
	"nightmare": ["page", "gates"], "omen": ["page", "gates"], "kits": ["page", "bes"], "types": ["page", "bes"], "sweep": ["page", "gates"],
	"orders": ["coin", "gold"], "dread": ["page", "town"], "nemesis": ["rec", "skull"], "insc": ["page", "titles"], "cosmetic": ["page", "titles"],
	"appr": ["page", "library"], "board": ["coin", "gold"], "dawn": ["own", "h-ledger"], "garden": ["page", "garden"], "lines": ["page", "mem"],
	"valley": ["page", "vmap"], "phyl": ["rec", "souls"], "purse": ["page", "purse"], "rival": ["rec", "skull"], "trial": ["page", "trial"],
	"roads": ["page", "vmap"], "spokes": ["page", "vmap"], "villages": ["art", "village"], "workshop": ["page", "workshop"], "weather": ["page", "vmap"],
}
## Their titles of more than four words.
const TITLES := {"kits": "Foes have tricks", "tower": "The Hell Tower"}

## Which page a system that opens lives on (L_GamePacing.UNLOCK ids -> a sub-tab), for the "New" seals.
const UNLOCK_TAB := {
	"work": "gear", "brew": "brew", "town": "town", "orders": "town", "faith": "pantheon", "tower": "tower",
	"sieges": "town", "raids": "war", "pit": "pit", "appr": "library", "garden": "garden", "bm": "bm", "valley": "vmap", "fuse": "fuse", "ult": "skills",
	"crypt": "crypt", "workshop": "workshop", "cons": "workshop", "trials": "trial", "rift": "rift",
}

## The guide's own moment tips: things a first hour needs said that the game's tips do not say. Each: id, title,
## words (a Callable when it carries numbers), where it may show ("battle", "town", "raise", "defeat") and when.
static var GTIPS: Array = []

const ROLE_WORDS := {"vanguard": "Press Taunt (2). Until its next turn every foe must strike it.", "striker": "Press Focus (2), then click a foe: a sure crit if it gathers a blow or is afflicted.",
	"mender": "Press Bone Shield (2), then click who needs a ward.", "reaper": "Press Execute (2), then click a foe: double damage if it is sundered or below 40% HP.",
	"hexer": "Press Curse (2), then click a foe: its whole row is cursed."}


static func _top() -> void:
	GTIPS = [
		{"id": "g_turns", "at": "battle", "t": "Your turn",   # a turn is learned by playing it: yours, one of theirs, its own move, the order
			"m": "You open the round. Click a foe to aim at it, then press Strike (1).",
			"when": func(): return L_GameTurns.on and L_GameTurns.up() == "p"},
		{"id": "g_yours", "at": "battle", "t": "One of your dead is up",
			"m": "The one in the light acts now. Click a foe and it strikes. Those in the dark are out of its reach.",
			"when": func(): return not _up().is_empty()},
		{"id": "g_move", "at": "battle", "t": "Its own move",
			"m": func(): return ROLE_WORDS.get(_up().get("role"), "") + " The move then rests a turn.",
			"when": func(): return J.t(_tips().get("g_yours")) and ROLE_WORDS.has(_up().get("role")) and L_GameTurns.why(_up(), "role") == ""},
		{"id": "g_next", "at": "battle", "t": "Who acts next",
			"m": "The faces at the top show it. Wait (W) sends this one to the end of the round.",
			"when": func(): return J.t(_tips().get("g_move")) and not _up().is_empty()},
		{"id": "g_lowhp", "at": "battle", "t": "You are badly hurt",
			"m": func(): return "Soul Siphon (2) heals as it hits, and a Healing Draught (Q) heals at once. Bone Ward (3) soaks the next blows." if _draught() else "Soul Siphon (2) heals as it hits. Bone Ward (3) soaks the next blows.",
			"when": func(): return _yours() and J.n(_P().get("hp", 0)) < J.n(L_GamePlayer.pMax()) * 0.4},
		{"id": "g_mana", "at": "battle", "t": "Out of mana",
			"m": "Every Strike (1) gives some mana back. It also refills when you rest or come home.",
			"when": func(): return _yours() and J.n(_P().get("mana", 0)) < 6.0},
		{"id": "g_siphon", "at": "battle", "t": "Soul Siphon heals",
			"m": func(): return "Soul Siphon (2) hits for about %d and heals you. Strike (1) hits for about %d. Siphon while you have the mana, Strike when it runs low." % [int(L_GamePlayer.pSiph()), int(L_GamePlayer.pAtk())],
			"when": func(): return _yours() and _turn() >= 2 and J.n(L_GamePlayer.pSiph()) >= J.n(L_GamePlayer.pAtk()) and J.n(_P().get("mana", 0)) >= J.n(L_GameFaithStory.siphonCost())},
		{"id": "g_signs", "at": "battle", "t": "Read the signs",
			"m": "The sign over a foe is its next move. A sword is a blow, a shield a guard, a cross a heal, a flame a great move. Click a foe to aim at it.",
			"when": func(): return _yours() and J.t(_tips().get("g_turns" if L_GameTurns.on else "battle"))},
		{"id": "g_power", "at": "battle", "t": "Your dead have powers",
			"m": func(): return "This one is an Elder: its third tile is a great power." if L_GameTurns.on else "Click one of your dead with a gold seal to use its power.",
			"when": func(): return J.n(_up().get("stage", 0)) >= 2.0 if L_GameTurns.on else not L_GamePacing.learning() and J.t(_tips().get("g_signs"))},
		{"id": "g_bossdoor", "at": "raise", "t": "The boss is next",
			"m": "The last room of the gate holds its boss, and you are hurt. If you doubt it, leave with your spoils. The gate waits.",
			"when": func(): return _boss_next() and not L_GamePacing.learning() and J.n(_P().get("hp", 0)) < J.n(L_GamePlayer.pMax()) * 0.6},
		{"id": "g_lvlup", "at": "town", "t": "You rose a level",
			"m": "Press + by a stat. Constitution keeps you alive, Will raises more of the dead.",
			"when": func(): return J.n(_P().get("lvl", 1)) > 1.0 and J.n(_P().get("pts", 0)) > 0.0},
		{"id": "g_gear", "at": "town", "t": "Gear to wear",
			"m": "You carry a piece of gear for an empty slot. Open Hero, then Gear, and press Equip.",
			"when": func(): return _gear_waits()},
		{"id": "g_army", "at": "town", "t": "Your army",
			"m": "The dead you raise wait on the Crypt page. Those in the front row take the blows.",
			"when": func(): return (_S().get("army", []) as Array).size() > 0 and not _seen("army")},
		{"id": "g_watch", "at": "town", "t": "Watches and days",
			"m": "The candles at the top are the day's %d watches. Entering a gate burns one. When the last is spent, the day ends." % int(L_GameData.WATCHES),
			"when": func(): return J.n(_S().get("watches", 0)) < J.n(L_GameData.WATCHES)},
	]
	var acts: Dictionary = L_UiInput.ACTIONS
	acts["gintro"] = func(k = null): intro_done(str(k) != "off")
	acts["gstep"] = func(k = null): _tips()["s:" + str(k)] = 1.0
	acts["gagain"] = func(_k = null): again()
	var tip_f = acts.get("tip")
	acts["tip"] = func(k = null):
		_said(str(k))
		if str(_S().get("mode")) == "town" and _plain(str(k)):
			_tips()["told"] = J.n(_S().get("day", 1))
		J.fcall(tip_f, [k])
		if str(k) == "ready":
			_tips()["ready"] = J.n(_S().get("day", 1))   # only for today
	var tab_f = acts.get("tab")
	acts["tab"] = func(k = null):
		J.fcall(tab_f, [k])
		seen_tab(str(k))
		var cur = L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else null
		if cur != null:
			seen_tab(str(cur))


## A press, before it is done: one that a tip rings teaches it, so the card goes without a "Got it". A tip that leads to
## a page stays, as its words are about that page.
static func pressed(a, k) -> void:
	if L_GameData.S == null or off():
		return
	var c := card()
	if a == "turn":   # one of your dead acts: its tiles are tmove:strike, tmove:role...
		a = "tmove"
		k = J.s(k).get_slice("|", 1)
		if k == "role": _tips()["g_move"] = 1.0
	if str(c.get("kind", "")) != "tip" or c.id in ["stats", "ready"]:   # those go when the thing is done
		return
	var ak := "%s:%s" % [J.s(a), "" if k == null else J.s(k)]
	for p in ["act:*"] if c.id in ["battle", "g_turns", "g_signs"] else ["tmove:*"] if c.id in ["g_yours", "g_next", "g_power"] else c.point:   # any blow answers what is said of all of them
		if not str(p).begins_with("tab:") and (ak == p or (str(p).ends_with(":*") and ak.begins_with(str(p).trim_suffix("*")))):
			L_GameSkillsMarket.dismissTip(c.id)
			return


## The card of what this dawn opened, until it is put away.
static func _opened() -> Dictionary:
	var id := L_GamePacing.today()
	if id == "" or J.t(_tips().get("o:" + id)):
		return {}
	var o: Array = OPENS[id]
	return {"kind": "tip", "id": "o:" + id, "t": o[0], "m": o[1], "point": o[2], "cx": "", "sys": true}


## Its card stands in for the game's own tips on the same thing.
static func _said(id: String) -> void:
	if L_GameData.S == null or not id.begins_with("o:") or not OPENS.has(id.substr(2)):
		return
	for t in OPENS[id.substr(2)][3]:
		_tips()[t] = 1.0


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


## The one of your dead whose turn it is; {} on yours, and in the old fights.
static func _up() -> Dictionary:
	var k := L_GameTurns.up() if L_GameTurns.on else ""
	var u = L_GameTurns.fighter(k) if k not in ["", "p"] else null
	return u if u is Dictionary else {}


## Is your own bar on show?
static func _yours() -> bool:
	return not L_GameTurns.on or L_GameTurns.up() == "p"


static func _draught() -> bool:   # a Healing Draught on the belt
	return J.gt(J.g(_S().get("belt"), "hp"), 0.0)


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
		L_GamePacing.hurry()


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
		["atk", "Fight in the gates", "A gate is a few rooms of foes, and a boss."],
		["raise", "Raise what you kill", "Every fallen foe leaves a body. Raise it, and it fights for you."],
		["town", "Grow at home", "Spend your points, buy a potion, dress for the next gate. Something new opens most dawns."],
		["day", "Win gates by night", "Clear a new gate by day and you can go down into it. Only a night wins it for good and opens the next."],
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
		var day := _day_gate()
		var low := g > 0 and J.n(_P().get("lvl", 1)) < _need(g)
		if not L_GameNights.leads() and not low:
			point = ["enter:%d" % g, "gpick:%d" % g] + point
		elif L_GameNights.can(float(g)):
			point = ["nightpick:%d" % g, "gpick:%d" % g] + point
		elif not L_GameNights.open(float(g)) and L_GameNights.run_open(float(g)) and J.n(_P().get("lvl", 1)) >= _need(g):   # a run there comes first
			point = ["enter:%d" % g, "gpick:%d" % g] + point
		elif day >= 0:   # not tonight: a run by day in a gate already won
			point = ["enter:%d" % day, "gpick:%d" % day] + point
	if first in [1, 2, 5, 6, 7, 8] and J.n(_S().get("watches", 0)) <= 0.0:   # no watch left: end the day first
		point = ["rest:*"] + point
	var words := str(steps[first][2])
	var ask := 0   # the level a sealed gate waits for
	if first >= STEP_GATES:   # the next gate is still sealed: what to do till then
		var g := _next_gate()
		var need := _need(g) if g > 0 else 0.0
		if J.n(_P().get("lvl", 1)) < need:
			ask = int(need)
			words = "The next gate asks for level %d. Until then, runs in the gates you have won bring levels, gold and bodies." % int(need)
	var o := {"i": first, "done": done, "n": steps.size(), "t": str(steps[first][0]), "m": words, "point": point}
	if ask > 0:
		o["face"] = "sealed"
		o["ask"] = ask
	return o


## The level for the campaign's next step: the gate's own for a night, the one its runs advise before that.
static func _need(g: int) -> float:
	var need := J.n(J.g(J.gi(L_GameData.RK, float(g)), "unlock"))
	return need if L_GameNights.open(float(g)) else maxf(need, J.n(L_GameData.tierRec(float(g), 0.0)))


## Before the next gate, while the steps last: the one thing at hand that would make you stronger, said until it is done
## or put away for the day. The gates past the first ask for all of it, and nothing else says so twice.
static func _ready_card(step: Dictionary) -> Dictionary:
	if step.is_empty() or int(step.i) < STEP_GATES - 1 or J.n(_tips().get("ready", 0)) >= J.n(_S().get("day", 1)):
		return {}
	var c := func(face: String, m: String, point: Array) -> Dictionary:
		return {"kind": "tip", "id": "ready", "face": "ready:" + face, "t": "Before you go", "m": m, "point": point, "cx": "", "sys": false}
	if J.n(_P().get("pts", 0)) > 0.0:
		return c.call("stats", "You have stat points to spend. Press + by a stat.", ["alloc:constitution", "alloc:*", "tab:h-valley"])   # the town plan covers the stats
	if J.n(_P().get("sp", 0)) > 0.0 and _can_learn():
		return c.call("skill", "You have a skill point to spend. Every skill makes the next gate easier.", ["learn:spear", "learn:*", "tab:skills", "tab:h-hero"])
	var it := _better()
	if it != "":
		return c.call("gear", "Better gear lies in your bag. Put it on.", _gear_point(it))
	if J.n(J.g(_S().get("belt"), "hp")) < 1.0 and J.n(_S().get("gold", 0)) >= J.n(J.mcall(L_GameSkillsMarket.POTIONS.get("hp"), "price", [])):
		return c.call("potion", "No Healing Draught on your belt, and you have the gold for one.", ["buypot:hp", "tab:market", "tab:h-market"])
	var g := _day_gate()
	if int(step.i) >= STEP_GATES and g >= 0 and J.n(_S().get("watches", 0)) >= J.n(L_GameData.WATCHES) and L_GameRuns.allMinions().size() < L_GameNights.START:   # a morning's run, never the whole day
		return c.call("dead", "Four of your dead can go down with you. Run a gate you have won and raise more.", ["enter:%d" % g, "gpick:%d" % g, "tab:gates", "tab:h-valley"])
	return {}


## A skill the point can buy now.
static func _can_learn() -> bool:
	for s in L_GameSkillsMarket.SKILLS:
		var rk := J.n(L_GameData.sk(s.id))
		if rk < J.n(L_GameSkillsMarket.SK_MAX) and J.n(_P().get("lvl", 1)) >= J.n(L_GameSkillsMarket.skReq(s, rk + 1.0)):
			return true
	return false


## The gate for a day's run: the last one won, or the one before it while its foes are still too strong. -1 for none.
static func _day_gate() -> int:
	var g := _next_gate() - 1
	if g > 0 and J.n(_P().get("lvl", 1)) < J.n(L_GameData.tierRec(float(g), 0.0)) + 2.0:
		g -= 1
	return g


## The way to one piece in the bag: Equip on its panel, its tile, the Gear page.
static func _gear_point(u: String) -> Array:
	return ["equip:" + u, "mkpick:gear|b:" + u, "tab:gear", "tab:h-hero"]


## The first piece in the bag of a higher tier than what is worn there (or for an empty slot), by its uid; "" for none.
static func _better() -> String:
	var eq = _S().get("equip")
	for it in _S().get("inv", []):
		var d = J.gi(L_GameData.ITEM, it.get("id")) if it is Dictionary else null
		if not (d is Dictionary) or not (eq is Dictionary) or not eq.has(str(d.get("slot", ""))):
			continue
		var cur = eq.get(str(d.slot))
		if cur == null or J.n(d.get("tier", 0)) > J.n(J.g(J.gi(L_GameData.ITEM, J.g(cur, "id")), "tier")):
			return J.s(it.get("u"))
	return ""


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


## A tip of the game's own that only explains: it rings nothing.
static func _plain(id: String) -> bool:
	return not POINT.has(id) and not id.begins_with("g_") and not id.begins_with("o:") and id != "ready"


static func _card_of_tip(t, where: String) -> Dictionary:
	var id := str(J.g(t, "id"))
	var m = J.g(t, "m")
	var words: String = str(m.call()) if m is Callable else str(m)
	return {"kind": "tip", "id": id, "face": "g_move:" + str(_up().get("role")) if id == "g_move" else "g_siphon" if id == "g_lowhp" and not _draught() else id, "t": str(J.g(t, "t")), "m": words, "point": _gear_point(_better()) if id == "g_gear" else POINT.get(id, []),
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
		if not _yours():   # the game's own speak of your bar: they wait for your turn
			return {}
	if where == "town":
		var o := _opened()
		if not o.is_empty():
			return o
	if where == "town" and _S().get("slow") is Dictionary and not J.t(J.fcall(L_UiPanels.FIRST_STEPS[3][1], [])):
		_tips()["skill"] = 1.0   # the fourth step says it
	var t = L_GameSkillsMarket.currentTip()
	if where == "town" and _S().get("slow") is Dictionary:   # a first game: what asks for a press first, then one thing to know a day
		var g1 := _gtip(where)
		if not g1.is_empty():
			return _card_of_tip(g1, where)
		if t != null and _plain(str(J.g(t, "id"))) and J.n(T_.get("told", 0)) >= J.n(_S().get("day", 1)):
			t = null
	if t != null:
		return _card_of_tip(t, where)
	var g2 := _gtip(where)
	if not g2.is_empty():
		return _card_of_tip(g2, where)
	if where == "town":
		var s := _step()
		var rd := _ready_card(s)
		if not rd.is_empty():
			return rd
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
		var sl = _S().get("slow")
		var d := J.n(sl[id]) if sl is Dictionary and sl.has(id) else J.n(L_GamePacing.unlkDay(id))
		if d > 0.0 and d >= since and not _seen(tab) and not out.has(tab):
			out.append(tab)
			var h = L_UiScreens.homeOf(tab)
			var hid = J.g(h, "id") if h != null else null
			if hid != null and not out.has(str(hid)):
				out.append(str(hid))
	if (_S().get("army", []) as Array).size() > 0 and not _seen("army") and J.n(_S().get("day", 1)) <= 3.0:
		out.append_array(["army", "h-army"])
	return out


static func _title(c: Dictionary) -> String:
	var own: Array = CARDS.get(c.get("face", c.get("id", "")), [])
	return own[2] if own.size() > 2 else str(TITLES.get(c.get("id", ""), c.t))


## Its strip and its one line (c.m is translated already: the first sentence is cut in the player's language).
static func _look(c: Dictionary) -> Dictionary:
	if str(c.get("kind")) == "intro":
		return {}
	var id := str(c.get("id"))
	var own: Array = CARDS.get(str(c.get("face", id)), [])
	if own.is_empty() or (id == "g_power" and not L_GameTurns.on):   # the old fights have no third tile: its text says the rest
		return {"pics": own[0] if own else [_sign_of(id)], "s": first_sentence(str(c.m))}
	return {"pics": own[0], "s": str(L_Inside.tx(own[1] % int(c.ask) if c.has("ask") else own[1]))}


static func _sign_of(id: String) -> Array:
	if SIGNS.has(id):
		return SIGNS[id]
	for p in POINT.get(id, []):
		if str(p).begins_with("tab:"):
			return ["page", str(p).substr(4)]
	return ["own", "help"]


## Up to the first stop that no small letter follows ("3. kat" goes on), and before a colon: what comes after it is the list.
static func first_sentence(s: String) -> String:
	var m := RegEx.create_from_string("^.*?[.!?][\"'”’)]*(?=\\s+\\P{Ll}|\\s*$)").search(s)
	var one := m.get_string() if m else s
	return one.get_slice(": ", 0) + "." if one.contains(": ") else one


## The card and seals for the client, in the game's language.
static func state() -> Dictionary:
	var c := card()
	var o := {"fresh": fresh(), "on": not off()}
	if c.is_empty():
		return o
	var tx := func(s): return str(L_Inside.tx(s))
	c["t"] = tx.call(_title(c))
	c["m"] = tx.call(c.m)
	c.merge(_look(c), true)
	if c.has("lines"):
		c["lines"] = c.lines.map(func(l): return [l[0], tx.call(l[1]), tx.call(l[2])])
	o["card"] = c
	return o
