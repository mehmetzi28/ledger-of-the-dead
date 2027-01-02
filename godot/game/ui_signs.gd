# What every symbol says under the pointer: its name, then at most one short line. The one place for it, so that the same
# symbol says the same everywhere. All of it comes back in the player's language.
class_name L_UiSigns
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GamePurse = preload("res://game/game_purse.gd")
const L_PageReader = preload("res://game/page_reader.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
@warning_ignore_restore("shadowed_global_identifier")

const STAT := {   # the glyphs of page_css.gd; their names are STATL's and SG_WORD's
	"atk": "the base of your Strike and of Bone Spear", "crit": "how often your Strike does nearly double damage",
	"siph": "the base of Soul Siphon and of your skills", "ward": "adds to the damage Bone Ward soaks up",
	"hp": "how much damage you can take before you fall", "mana": "what your spells are paid with",
	"regen": "what you get back each turn of a fight", "raise": "how often a fallen foe rises as your minion",
	"mpow": "added to the attack and health of your minions", "slot": "every $% is also a place in the army, six at most",
	"strength": "Strike damage, crit chance, armor piercing, minion attack, Command",
	"constitution": "Max HP, damage taken, healing received, minion HP, Command, Endurance",
	"intelligence": "Mana, Siphon, Ward, skill damage, minion attack, Command",
	"will": "Mana, army size, minion attack and HP, raise odds, minion bond",
	"fres": "you take less damage from fire", "frres": "you take less damage from frost",
	"rres": "you take less damage from rot", "sres": "you take less damage from shadow",
	"fdmg": "your fire does more damage", "frdmg": "your frost does more damage",
	"rdmg": "your rot does more damage", "sdmg": "your shadow does more damage",
	"pierce": "how much of a foe's armor your Strike ignores", "dr": "how much smaller every blow on you is",
	"heal": "how much more every healing gives you", "skill": "every skill that hits does this much more",
	"matk": "added to the attack of every minion", "mhp": "added to the health of every minion"}

const WORD := {   # the rest, by what it stands for
	"attack": ["Attack", "how hard this one strikes"], "health": ["Max HP", "how much damage this one can take before it falls"],
	"cost": ["Mana cost", "what it takes each time you use it"],
	"hp": ["HP", "your health now, and the most you can have"], "mp": ["Mana", "pays for your spells; Strike gives some back"],
	"rest_hp": ["HP", "what you get back on the way to the next room"], "rest_mp": ["Mana", "what you get back on the way to the next room"],
	"level": ["Level", "a higher level has more health and attack"], "you_level": ["Your level", "each one gives stat points and a skill point"],
	"xp": ["XP", "when the bar is full you gain a level"], "soak": ["Bone Ward", "takes the damage before your health does"],
	"ring": ["Raise chance", "the fuller the ring, the likelier it rises"], "day": ["Day", "it ends when the last watch is spent"],
	"watch": ["Watches", "a run, the Tower or a long walk burns one; a night takes them all"],
	"room": ["The rooms of this run", "gold is done, the skull is the boss"], "lantern": ["Your lantern", "walks and fights burn its light; the darker, the worse the hunt"], "night_loot": ["Loot", "yours once you climb out"],
	"here": ["You are here", ""], "unseen": ["A room you have not seen", ""], "hunter": ["The hunter", ""], "flood": ["Water", ""], "risen": ["The dead you left here will rise", ""],
	"held": ["Yours holds this room", ""], "ratking": ["Rats", ""], "may_hold": ["It may hold", ""], "road_boss": ["The boss of this gate", "it waits in the last room"],
	"rank": ["Rank", "E is the weakest, SS the strongest"],
	"good": ["Good news", ""], "bad": ["Bad news", ""], "story": ["Story", ""], "info": ["News", ""],
	"turn_now": ["Its turn", "the faces stand in the order they act"], "turn_yours": ["One of yours", ""], "turn_foe": ["A foe", ""],
	"turn_you": ["You", ""], "turn_lost": ["It loses this turn", ""], "turn_great": ["Gathering a great blow", "it lands on its own next turn"],
	"turn_late": ["Foes still to come", "they come in when there is room"], "turn_behind": ["Your dead who wait", "they step in when one of yours falls"],
	"raid_place": ["An empty place", "a minion can be sent here"], "post": ["An empty place", "a minion can stand guard here"], "team": ["An empty place", "a minion can fight here"],
	"tower_mark": ["The gold line", "the highest floor you have reached"], "depths": ["Depths of the Rift", "green is where you have been; a face is a guardian"],
	"week": ["Days left this week", "a gold dot is a day you can still try"], "stall": ["Days until the stall opens", "gold is a day gone by"],
	"grow": ["Days in the earth", "it gains levels from the first mark, grows a stage at the second and rots at the last"],
	"mound": ["The grave", "more sprouts, more growth; flies mean rot"], "tier_way": ["The next tier", "it opens once you know two of the one above"], "passage": ["The passage", "raiders walk it from left to right"],
	"bane": ["What the scar costs you", ""], "boon": ["What the scar gives you", ""], "fuse": ["What climbs out", "one stronger minion for two"],
	"fuse_in": ["An empty place", "choose a minion below"], "arrow": ["Becomes", ""], "worn": ["When worn", ""], "inscribed": ["Inscribed", "a small bonus that stays without wearing it"],
	"armed": ["Armed", "it can carry gear of its own"], "trophies": ["Trophies", "what the forge asks for, taken from this gate's dead"], "odds": ["Chance to win", "each side's own"], "nem": ["A nemesis", ""], "friend": ["A friend", ""], "hater": ["An enemy", ""], "done": ["Done", ""], "open": ["Still to do", ""]}

const ROLE := {   # where ROLES speaks of the old fights alone: these are true in both, for yours and for foes
	"vanguard": "foes strike at it more often than at the others", "mender": "strikes, or mends one who is hurt"}

const PICTURE := {   # the guide's strips (game_guide.gd CARDS): kind:name
	"art:plus": "The + by a stat", "art:foe": "A foe", "art:minion": "Your minion", "art:body": "A fallen foe", "art:row": "Your dead, side by side",
	"art:faces": "The order of the turns", "art:seal": "An Elder's power", "art:mana": "Mana", "art:arch": "A door", "art:arches": "Three doors",
	"art:candles": "Watches", "art:pips": "The rooms of this run", "art:village": "A village", "art:throne": "Throne of Ash",
	"cb:strike": "Strike", "cb:siphon": "Soul Siphon", "cb:ward": "Bone Ward", "cb:spear": "Bone Spear", "cb:pot_hp": "Healing Draught", "cb:guard": "Armor",
	"cb:curse": "A curse", "cb:cmd_vanguard": "Taunt", "cb:cmd_striker": "Focus", "cb:ult": "Ultimate", "cb:elder": "An Elder's power",
	"rec:level": "Level", "rec:skull": "The boss", "rec:traits": "Traits", "rec:tower": "The Hell Tower", "rec:souls": "Souls", "rec:siege": "A siege", "rec:hit": "A hard blow",
	"own:gate": "A gate", "own:heart": "Health", "own:help": "Help", "own:h-necro": "The necropolis", "own:h-ledger": "The Ledger", "own:h-hero": "You",
	"mark:atk": "It will strike", "mark:shield": "It will shield itself", "mark:charge": "A great blow is coming",
	"pack:light": "Your lantern", "pack:loot": "Loot", "pack:coal": "Tower coal", "pack:tallow": "Village tallow", "pack:salt": "Black salt", "pack:map": "Scout's map", "pack:list": "Buyer's list",
	"vessel:flask": "A drink", "crypt:shrine": "The crypt",
	"page:gates": "Gates", "page:vmap": "The valley", "page:gear": "Gear", "page:titles": "Titles", "page:bes": "Bestiary", "page:workshop": "Bone Workshop",
	"page:trial": "Trials", "page:town": "The town", "page:skills": "Skills", "page:rec": "Records", "page:purse": "The Purse", "page:pantheon": "The Temple",
	"page:mem": "Memorial", "page:library": "The Library", "page:garden": "The garden"}

static func _tx(s) -> String:
	return L_PageReader.tx(J.s(s))

static func say(name: String, line := "") -> String:   # both in the player's language already
	return name + (": " + line if line != "" else "")

static func word(k: String) -> String:
	var w: Array = WORD[k]
	return say(_tx(w[0]), _tx(w[1]) if w[1] != "" else "")

static func much(k: String, n: String) -> String:   # the same for a sign with its number
	return say(_tx(WORD[k][0]) + " " + n, _tx(WORD[k][1]))

static func stat_name(k: String) -> String:
	var w = L_UiIcons.SG_WORD.get(k)
	return _tx(w if w != null else (L_GameData.STATL[k][0] if L_GameData.STATL.has(k) else k))

static func stat(k: String, name := "") -> String:
	return say(name if name != "" else stat_name(k), _tx(STAT[k].replace("$", str(int(L_GamePlayer.HOST_PCT * 2.0)))) if STAT.has(k) else "")

static func labelled(k: String, name: String) -> String:   # a glyph on a page with the label it has there
	match name:
		"ATK": return word("attack")   # a minion's own, not what gear gives you
		"HP": return word("health")
		"Mana cost": return word("cost")
	return stat(k, _tx(name))

static func role(k: String) -> String:
	var r = L_GameData.ROLES.get(k)
	return say(_tx(r.label), _tx(ROLE.get(k, r.text))) if r is Dictionary else ""

static func rank(letter: String) -> String:
	return say(_tx("Rank") + " " + letter, _tx(WORD.rank[1]))

static func rarity(i: int) -> String:
	return say(_tx("Rarity"), _tx(L_GameData.TIERS[clampi(i, 0, 5)]))

static func coin(k: String) -> String:   # a currency and what it pays for, as the Purse page has it
	for p in L_GamePurse.PURSE:
		if p.k == k: return _tx(p.name) + "\n" + _tx("Pays for") + ": " + ", ".join(PackedStringArray((p.sink as Array).slice(0, 2).map(func(x): return _tx(x[0]))))
	return ""

static func night(k: String) -> String:   # what a room of the night can bring or cost
	return _tx({"hoard": "The best loot here", "foes": "Foes", "light": "Lamp light", "heal": "Healing", "loot": "Loot"}[k])

static func picture(kind: String, k: String) -> String:
	if kind == "coin": return coin(k)
	if kind == "key": return say(_tx("Key") + " " + k)
	return _tx(PICTURE.get(kind + ":" + k, ""))

## A line of page whose stat glyphs were only drawn, with their names in their place: for the words of a hover text.
static func spelled(html: String, sep := " ") -> String:
	for m in L_PageReader._re("<span class=\"sg [^>]*aria-label=\"([^\"]*)\"><svg[\\s\\S]*?</svg></span>").search_all(html):
		html = html.replace(m.get_string(), sep + _tx(m.get_string(1)) + " ")
	return html
