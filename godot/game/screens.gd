# Native screens (R55): the data a page needs to be drawn as a Godot screen of its own, instead of being laid out from
# its HTML. Written in plain GDScript over the rules. The client turns native screens on with the "native" command;
# then the page holds a <lotdscreen k="..."> where the screen goes, the page reader turns that into a {"t": "screen"}
# node, and state() sends this file's data for it under "screen". With native screens off (tests, viewcheck), every
# page is the HTML it always was.
class_name L_Screens
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameAbbey = preload("res://game/game_abbey.gd")
const L_GameArmy = preload("res://game/game_army.gd")
const L_GameAsc = preload("res://game/game_asc.gd")
const L_GameBoard = preload("res://game/game_board.gd")
const L_GameBrew = preload("res://game/game_brew.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameDeep = preload("res://game/game_deep.gd")
const L_GameDread = preload("res://game/game_dread.gd")
const L_GameFaithStory = preload("res://game/game_faith_story.gd")
const L_GameFights = preload("res://game/game_fights.gd")
const L_GameForge = preload("res://game/game_forge.gd")
const L_GameGarden = preload("res://game/game_garden.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameKits = preload("res://game/game_kits.gd")
const L_GameLines = preload("res://game/game_lines.gd")
const L_GameMakes = preload("res://game/game_makes.gd")
const L_GameMap = preload("res://game/game_map.gd")
const L_GameNemesis = preload("res://game/game_nemesis.gd")
const L_GameNights = preload("res://game/game_nights.gd")
const L_GamePacing = preload("res://game/game_pacing.gd")
const L_GamePack = preload("res://game/game_pack.gd")
const L_GamePantheon = preload("res://game/game_pantheon.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GamePurse = preload("res://game/game_purse.gd")
const L_GameRift = preload("res://game/game_rift.gd")
const L_GameRivalArc = preload("res://game/game_rival_arc.gd")
const L_GameRivalTrials = preload("res://game/game_rival_trials.gd")
const L_GameRoads = preload("res://game/game_roads.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameSiege2 = preload("res://game/game_siege2.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameSpirit = preload("res://game/game_spirit.gd")
const L_GameTown2 = preload("res://game/game_town2.gd")
const L_GameTurns = preload("res://game/game_turns.gd")
const L_GameWorkshop = preload("res://game/game_workshop.gd")
const L_GameWx = preload("res://game/game_wx.gd")
const L_PageReader = preload("res://game/page_reader.gd")
const L_Scenes = preload("res://game/scenes.gd")
const L_ScreensLedger = preload("res://game/screens_ledger.gd")
const L_UiHero = preload("res://game/ui_hero.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
const L_UiLedger = preload("res://game/ui_ledger.gd")
const L_UiMap = preload("res://game/ui_map.gd")
const L_UiPanels = preload("res://game/ui_panels.gd")
const L_UiRivalTrials = preload("res://game/ui_rival_trials.gd")
const L_UiScreens = preload("res://game/ui_screens.gd")
const L_UiSigns = preload("res://game/ui_signs.gd")
const L_UiTown = preload("res://game/ui_town.gd")
const L_UiValley = preload("res://game/ui_valley.gd")
@warning_ignore_restore("shadowed_global_identifier")

static var active := []      # the screens the last page placed, by key
static var _lists := {}      # what each list screen was asked to show (the page's own filtered, sorted list)
static var _items := []      # the item cards the page placed: {it, acts, cmp}
static var _in_item := false
static var _in_gate := false
static var _in_vcard := false   # building the web HTML a Necropolis screen is cut from

# ------------------------------------------------------------------ helpers
static func S() -> Dictionary:
	return L_GameData.S

static func tx(s) -> String:   # the player's language
	return L_PageReader.tx(J.s(s))

static var _ic_memo := {}
static func _ic(html) -> Dictionary:   # a painted icon's {k, tier, rank}, as the page reader gives it (R78: remembered)
	var src := J.s(html)
	var hit = _ic_memo.get(src)
	if hit != null: return hit.duplicate()
	var h := L_PageReader.mark_icons(src)
	var m := L_PageReader._re("<lotdicon k=\"([^\"]*)\" tier=\"([^\"]*)\" rank=\"([^\"]*)\"").search(h)
	var o := {} if m == null else {"k": m.get_string(1), "tier": m.get_string(2), "rank": m.get_string(3)}
	if _ic_memo.size() > 2000: _ic_memo.clear()
	_ic_memo[src] = o
	return o.duplicate()

static var _body_memo := {}
static func _tree(html: String) -> Array:   # a piece of HTML as the page reader lays it out
	var key := J.s(J.g(L_Scenes.VIEW, "lang")) + "|" + html
	var hit = _body_memo.get(key)
	if hit != null: return hit
	var t = L_PageReader.view0(html)
	if _body_memo.size() > 400: _body_memo.clear()
	_body_memo[key] = t
	return t

static func _btn(a: String, k, label: String, on: bool, primary := true, tip := "") -> Dictionary:
	return {"a": a, "k": null if k == null else J.s(k), "label": tx(label), "on": on, "primary": primary, "tip": tx(tip) if tip != "" else ""}

static func _n0(v) -> float:   # a number, 0 when missing (old history entries lack some)
	var f := J.n(v)
	return 0.0 if is_nan(f) else f

static func gold_n() -> float:
	return J.n(J.g(S(), "gold"))

static func bag_full() -> bool:
	return J.ge(J.length_(J.g(S(), "inv")), L_GameData.bagMax())

const BAG_FULL := "Your bag is full. Make room first."

static func bag_worst():   # the piece a full bag misses least: not locked, no unique, the lowest tier, then the cheapest
	var worst = null
	for it in J.to_array(J.g(S(), "inv")):
		var d = J.gi(L_GameData.ITEM, J.g(it, "id"))
		if not J.t(d) or J.t(J.g(it, "lk")) or J.t(J.g(d, "uq")): continue
		if worst == null or _worth(it) < _worth(worst): worst = it
	return worst

static func _worth(it) -> float:
	return J.n(J.g(J.gi(L_GameData.ITEM, J.g(it, "id")), "tier")) * 1e6 + J.n(L_GameSkillsMarket.sellValue(it))

static func bag_blocks(it) -> bool:   # a worn piece that cannot come off: a full bag still takes a unique
	return bag_full() and J.t(it) and not J.t(J.g(J.gi(L_GameData.ITEM, J.g(it, "id")), "uq"))

# an item as a card: its icon in its tier's frame, its name and tags, and the lines under them (stats, set, powers)
static func _item_head(it) -> Dictionary:   # an item's icon, name, tier and tags
	var d = J.gi(L_GameData.ITEM, J.g(it, "id"))
	var tags := [tx(J.gi(L_GameData.TIERS, J.g(d, "tier"))), tx(J.gi(L_GameData.SLOTS, J.g(d, "slot")))]
	if not J.t(J.g(d, "uq")) and not J.t(J.g(d, "tower")) and J.t(J.gi(L_GameData.RANKS, J.g(d, "set"))):
		tags.append(tx("gate " + J.s(J.gi(L_GameData.RANKS, J.g(d, "set"))) + " set"))
	if J.t(J.g(d, "tower")): tags.append(tx("Hell Tower " + J.s(J.g(d, "floor"))))
	if J.t(J.g(it, "aw")): tags.append(tx("Awakened " + J.s(J.gi(L_GamePhasesTown.AWAKEN_RN, J.g(it, "aw")))))
	return {"ic": _ic(L_UiPanels.iico(d)), "name": tx(J.g(d, "name")), "tier": int(J.n(J.g(d, "tier"))), "tags": tags, "uq": J.t(J.g(d, "uq")), "lk": J.t(J.g(it, "lk"))}

static func item(it: Dictionary, cmp := false) -> Dictionary:   # cmp: with its lines against the piece you wear
	var d = J.gi(L_GameData.ITEM, it.get("id"))
	var tier := int(J.n(J.g(d, "tier")))
	var tags := [tx(J.gi(L_GameData.TIERS, J.g(d, "tier"))), tx(J.gi(L_GameData.SLOTS, J.g(d, "slot")))]
	if not J.t(J.g(d, "uq")) and not J.t(J.g(d, "tower")) and J.t(J.gi(L_GameData.RANKS, J.g(d, "set"))):
		tags.append(tx("gate " + J.s(J.gi(L_GameData.RANKS, J.g(d, "set"))) + " set"))
	if J.t(J.g(d, "tower")): tags.append(tx("Hell Tower " + J.s(J.g(d, "floor"))))
	if J.t(it.get("aw")): tags.append(tx("Awakened " + J.s(J.gi(L_GamePhasesTown.AWAKEN_RN, it.get("aw")))))
	# the card's own lines, the same HTML the web card shows under its name
	var body := "<div class=\"item t" + str(tier) + "\"><div class=\"i-body\"><div class=\"i-stats\">" + J.s(L_UiPanels.statsHTML(d, it)) + "</div>"
	if J.t(it.get("rb")) and J.t(J.gi(L_GameRift.RB_POW, J.g(it.get("rb"), "p"))):
		body += "<div class=\"i-rb\">Riftborn &middot; depth " + J.s(J.g(it.get("rb"), "d")) + " &middot; <b>" + J.s(J.g(J.gi(L_GameRift.RB_POW, J.g(it.get("rb"), "p")), "name")) + "</b>: " + J.s(L_GameRift.rbDesc(it)) + "</div>"
	if J.t(it.get("hf")):
		body += "<div class=\"i-hf\">Heartforged from " + J.s(it.get("hf"))
		if J.t(it.get("pw")): body += " &middot; <b>" + J.s(J.g(J.gi(L_GameForge.HF_POW, it.get("pw")), "name")) + "</b>: " + J.s(J.g(J.gi(L_GameForge.HF_POW, it.get("pw")), "desc"))
		body += "</div>"
	body += J.s(L_UiHero.soLineHTML(it))
	if J.t(J.g(d, "flag")):
		var fl = J.gi(L_GameData.FLAGS, J.g(d, "flag"))
		body += J.s(L_UiPanels.detl("fx" + J.s(J.g(d, "flag")), J.gi(J.mc_split(fl, ":"), 0.0), fl, "i-fx"))
	body += L_GameMakes.line(d)
	body += J.s(L_UiPanels.setLine(d)) + (J.s(L_UiPanels.cmpHTML(it)) if cmp else "") + "</div></div>"
	return {"ic": _ic(L_UiPanels.iico(d)), "name": tx(J.g(d, "name")), "tier": tier, "tags": tags, "body": _inner(_tree(body), "i-body"), "uq": J.t(J.g(d, "uq"))}

static func _btns(tree: Array, out: Array = []) -> Array:   # every button in a piece of page, in order
	for n in tree:
		if n is Dictionary:
			if J.s(n.get("t", "")) == "btn": out.append(n)
			else: _btns(n.get("kids", []), out)
	return out

static func _inner(tree: Array, cls: String) -> Array:   # the children of the first box of that class (the card's own frame left out)
	for n in tree:
		if n is Dictionary:
			if J.s(n.get("cls", "")).split(" ").has(cls): return n.get("kids", [])
			var k = _inner(n.get("kids", []), cls)
			if k != null and not (k as Array).is_empty(): return k
	return []

# ------------------------------------------------------------------ which screen a page holds
static func market_html() -> String:   # HOME_PANEL's market: the screen's place, or the web page
	active.append("market")
	return "<section class=\"win\"><lotdscreen k=\"market\"></lotdscreen></section>"

static func reset() -> void:   # before a page is built
	active = []
	_lists = {}
	_items = []

static func data() -> Variant:   # {key: data} of the screens the page placed, or null
	if active.is_empty(): return null
	var o := {}
	for k in active:
		if k == "market": o[k] = market()
		elif k == "army" or k == "reserve": o[k] = army_list(k)
		elif k.begins_with("it"): o[k] = item_card(int(k.substr(2)))
		elif k.begins_with("gate"): o[k] = gate_card(int(k.substr(4)))
		elif k.begins_with("vcard:"): o[k] = vcard(k.substr(6))
		else: o[k] = _lists.get(k)   # every other screen left its data there when it was placed
		if o[k] is Dictionary: o[k]["pack"] = [S().day, S().get("pack")].hash()   # a page kept as it was must not keep old signs of what a press brings
	return o

static func _place(k: String) -> String:
	if not active.has(k): active.append(k)
	return "<lotdscreen k=\"" + k + "\"></lotdscreen>"

# the army (or the Reserve) as a list: armyList's place on the page, in portraits or compact rows
static func army_place(L_, can, where, mode) -> Variant:
	if not (J.s(mode) == "grid" or J.s(mode) == "compact" or J.s(mode) == ""): return null
	var k := "reserve" if J.s(where) == "res" else "army"
	_lists[k] = {"L": L_, "can": can, "where": where, "mode": J.s(mode) if J.s(mode) != "" else "list"}   # R65 B: the full cards too
	return _place(k)

# any item card (itemCard): the bag, worn gear, a gear-bearer's choices, the forges
static func item_place(it, acts, cmp) -> Variant:
	if _in_item or not (it is Dictionary): return null
	_items.append({"it": it, "acts": J.s(acts) if acts != null else "", "cmp": cmp})
	return _place("it" + str(_items.size() - 1))

# a gate's card on the Gates page (gateHTML); the abbey's closed door stays the web page's
static func gate_place(i) -> Variant:
	if _in_gate: return null
	if J.eq(i, L_GameData.ABBEY) and not J.t(L_GameAbbey.abbeyOpen()): return null
	return _place("gate" + str(int(J.n(i))))

static func gate_card(i: int) -> Dictionary:
	_in_gate = true
	var html := J.s(L_UiValley.gateHTML(float(i)))
	_in_gate = false
	var D_ = J.gi(L_GameData.DUNGEONS, float(i))
	var R = J.gi(L_GameData.RK, float(i))
	var locked := J.t(L_GameAbbey.gateLocked(float(i)))
	var met := J.t(L_UiPanels.bossMet(float(i)))
	var GL = J.gi(L_Scenes.BOSS_LOOK, J.gi(J.g(D_, "boss"), 0.0))
	if not J.t(GL): GL = ["#1a1714", "#5a4a3a"]
	var o := {"k": "gate", "i": i, "rank": J.s(J.gi(L_GameData.RANKS, float(i))), "name": tx(J.g(D_, "name")),
		"locked": locked, "unlock": int(J.n(J.g(R, "unlock"))), "met": met, "cursed": J.t(L_GameGateRules.gateMod(float(i))),
		"g1": J.s(GL[0]), "g2": J.s(GL[1]), "boss": tx(J.gi(J.g(D_, "boss"), 0.0)) if met else "",
		"ic": _ic(L_UiIcons.ico(J.gi(J.g(D_, "boss"), 0.0), float(i), {"boss": true})) if met else {}}
	var bk := J.s(J.g(L_Scenes.VIEW, "lang")) + "|" + html
	if _gate_body.has(bk):   # R78: the same gate text, the same body
		o["body"] = _gate_body[bk]
		return o
	var body := []
	for top in _inner(_tree(html), "gate"):
		if not (top is Dictionary): continue
		var cls := J.s(top.get("cls", ""))
		if cls.begins_with("g-head") or cls.begins_with("badge"): continue
		if cls == "g-body":
			for x in top.get("kids", []):
				if x is Dictionary and J.s(x.get("t", "")) == "h": continue   # the name
				body.append(x)
		else:
			body.append(top)
	o["body"] = body
	if _gate_body.size() > 60: _gate_body.clear()
	_gate_body[bk] = body
	return o

static var _gate_body := {}

# ------------------------------------------------------------------ The gates (B1)
# Every gate as an arch in one row, and one panel for the gate you look at: how hard, the foes' weaknesses, the
# difficulty, the run prep and Enter. The numbers and rules are the gate's web card's (gateHTML), cut into its parts.
static func _boxes(tree: Array, cls: String, out: Array = []) -> Array:   # every box of that class, in order
	for n in tree:
		if n is Dictionary:
			if J.s(n.get("cls", "")).split(" ").has(cls): out.append(n)
			else: _boxes(n.get("kids", []), cls, out)
	return out

static func gate_shown(i: int) -> bool:   # the abbey stays unnamed until the Throne has fallen
	return not J.eq(float(i), L_GameData.ABBEY) or J.t(L_GameAbbey.abbeyOpen()) or J.t(L_GameAbbey.throneDown())

static func gate_shut(i: int) -> bool:
	return J.t(L_GameAbbey.gateLocked(float(i))) or (J.eq(float(i), L_GameData.ABBEY) and not J.t(L_GameAbbey.abbeyOpen()))

static func gate_sel() -> int:   # the gate last looked at; at first the deepest one you are ready for
	var want = J.g(L_UiIcons.ui, "gtsel")
	var n := int(J.length_(L_GameData.DUNGEONS))
	if want != null and int(J.n(want)) >= 0 and int(J.n(want)) < n and gate_shown(int(J.n(want))): return int(J.n(want))
	var lvl := J.n(J.g(J.g(S(), "player"), "lvl"))
	for i in range(n - 1, 0, -1):
		if not gate_shut(i) and lvl >= J.n(L_GameData.tierRec(float(i), L_GameGateRules.heatOf(float(i)))): return i
	return 0

static func _danger(i: int) -> Array:   # [word, recommended level]: the same steps as gateHTML's
	var rec := J.n(L_GameData.tierRec(float(i), L_GameGateRules.heatOf(float(i))))
	var d := J.n(J.g(J.g(S(), "player"), "lvl")) - rec
	return ["Deadly" if d < -2.0 else ("Hard" if d < 0.0 else ("Fair" if d <= 3.0 else "Easy")), rec]

static func gates_html() -> String:
	var h := "<section class=\"win\" aria-labelledby=\"h-gates\"><h2 class=\"win-h\" id=\"h-gates\">Open gates</h2>"
	var head := J.s(hunt_place(L_UiValley.gateArmyHTML()))   # the army, the omens and the way to end the day
	h += head
	h += J.s(L_UiRivalTrials.rivalWarnHTML()) + J.s(L_GameRivalArc.arcGateHTML())
	h += gates_board() + gate_panel(gate_sel())
	h += J.s(L_UiValley.valleyNotesHTML()) + J.s(L_UiValley.nemStripHTML()) + J.s(L_UiValley.stepsLinkHTML(L_UiPanels.stepsDone()))
	if head == "": h += "<div class=\"btns\"><button class=\"btn small\" data-a=\"rest\">Rest until dawn</button></div>"
	return h + "</section>"

static func gates_board() -> String:
	var sel := gate_sel()
	var rv := -1
	if J.t(L_GameRivalTrials.rivalWarned()): rv = int(J.n(J.g(L_GameRivalTrials.rv(), "gi")))
	var tiles := []
	for i in int(J.length_(L_GameData.DUNGEONS)):
		if not gate_shown(i): continue
		var o := _gate_look(i)
		var stars := []
		for x in J.to_array(L_UiPanels.gateStars(float(i))): stars.append(J.t(x))
		o["stars"] = stars
		o["sel"] = i == sel
		o["rival"] = i == rv
		o["rw"] = J.s(L_UiValley.rwLineHTML(float(i))) != ""
		o["fold"] = J.s(L_GameDeep.dpGateLine(float(i))) != ""
		var tip: Array = [o.name]
		if o.shut: tip.append(o.shutw)
		else: tip.append(tx(o.dk + " for you") + " · " + tx("Recommended Lv " + J.s(o.rec) + "+"))
		if o.lead: tip.append(tx("The campaign waits here, by night" if L_GameNights.open(float(i)) else "By night: after a run by day"))
		if o.cursed: tip.append(tx("Cursed") + ": " + tx(J.g(J.gi(L_GameGateRules.MODS, L_GameGateRules.gateMod(float(i))), "name")))
		if o.rival: tip.append(J.s(J.g(L_GameRivalTrials.rv(), "name")))
		o["tip"] = "\n".join(PackedStringArray(tip))
		tiles.append(o)
	_lists["gboard"] = {"k": "gboard", "tiles": tiles}
	return _place("gboard")

static func _gate_look(i: int) -> Dictionary:   # a gate's face: rank, name, colours, its boss once met, how hard it is
	var D_ = J.gi(L_GameData.DUNGEONS, float(i))
	var GL = J.gi(L_Scenes.BOSS_LOOK, J.gi(J.g(D_, "boss"), 0.0))
	if not J.t(GL): GL = ["#1a1714", "#5a4a3a"]
	var met := J.t(L_UiPanels.bossMet(float(i)))
	var shut := gate_shut(i)
	var dn := _danger(i)
	var by := L_GameNights.waits_for(float(i))   # the gate before it, whose keeper still stands
	var two := J.eq(float(i), L_GameData.ABBEY) and not J.t(L_GameAbbey.abbeyOpen())
	return {"i": i, "rank": J.s(J.gi(L_GameData.RANKS, float(i))), "name": tx(J.g(D_, "name")), "g1": J.s(GL[0]), "g2": J.s(GL[1]),
		"shut": shut, "shutw": tx("Sealed · two keys") if two else tx("Win the " + J.s(L_GameData.DUNGEONS[by].name).trim_prefix("The ") + " by night first") if by >= 0 else tx("Sealed") + " · " + tx("Lv") + " " + J.s(J.g(J.gi(L_GameData.RK, float(i)), "unlock")),
		"lv": "" if two else J.s(J.g(J.gi(L_GameData.RK, float(i)), "unlock")),
		"met": met, "boss": tx(J.gi(J.g(D_, "boss"), 0.0)) if met else "???", "dk": dn[0], "rec": dn[1], "cursed": J.t(L_GameGateRules.gateMod(float(i))) and not shut and L_GameNights.run_open(float(i)), "lead": i == L_GameNights.next_gate() and not shut,
		"ic": _ic(L_UiIcons.ico(J.gi(J.g(D_, "boss"), 0.0), float(i), {"boss": true})) if met else {}}

static func gate_panel(i: int) -> String:
	var o := _gate_look(i)
	var D_ = J.gi(L_GameData.DUNGEONS, float(i))
	o["k"] = "gpan"
	o["blurb"] = tx(J.g(D_, "blurb"))
	if J.eq(float(i), L_GameData.ABBEY) and not J.t(L_GameAbbey.abbeyOpen()):   # the abbey's door: its two keys
		o["keys"] = true
		var body := []
		for n in _inner(_tree(J.s(L_UiValley.abbeyDoorHTML())), "g-body"):
			if J.s(n.get("t", "")) != "h" and J.s(n.get("text", "")) != o.blurb: body.append(n)
		o["body"] = body
		_lists["gpan"] = o
		return _place("gpan")
	_in_gate = true
	var tree := _tree(J.s(L_UiValley.gateHTML(float(i))))
	_in_gate = false
	o["danger"] = tx(o.dk + " for you")
	o["recw"] = tx("Recommended Lv " + J.s(o.rec) + "+")
	o["extra"] = _boxes(tree, "curse-line") + (_tree(J.s(L_GameDeep.dpGateLine(float(i)))) if J.s(L_GameDeep.dpGateLine(float(i))) != "" else [])
	var facts := ""   # what to bring: armour, weaknesses, what its strikers deal
	var ar = J.gi(J.g(L_GameData.DIFF, "armor"), float(i))
	if J.t(ar): facts += J.s(L_UiPanels.armorTag(ar)) + " &middot; "
	o["body"] = _tree("<div class=\"gate\"><div class=\"g-body\"><div class=\"meta\">" + facts + J.s(L_UiPanels.resTag(J.gi(L_GameData.GATE_RES, float(i)), J.gi(L_GameData.GATE_HITS, float(i)))) + "</div></div></div>")
	o["body"] = _boxes(o.body, "meta") if not _boxes(o.body, "meta").is_empty() else _inner(o.body, "g-body")
	var best = J.gi(J.g(J.g(S(), "rec"), "fast"), float(i)) if J.t(J.g(S(), "rec")) and J.t(J.g(J.g(S(), "rec"), "fast")) else null
	if J.t(best): o["best"] = tx("Best " + J.s(J.g(best, "t")) + (" turn" if J.eq(J.g(best, "t"), 1.0) else " turns")) + _rec_mark(best, "t")
	var stars = L_UiPanels.gateStars(float(i))
	var heats := []
	for b in _btns(tree):
		var a := J.s(b.get("a", ""))
		if a == "heat":
			var lv := int(J.s(b.k).get_slice("|", 1))
			heats.append({"a": a, "k": b.k, "lv": lv, "name": tx(J.g(J.gi(L_GameGateRules.HEAT, float(lv)), "name")), "rec": J.s(L_GameData.tierRec(float(i), float(lv))) + "+",
				"on": b.get("on", true), "sel": b.get("sel", false), "clr": J.t(J.gi(stars, float(lv))), "tip": J.s(b.get("tip", ""))})
		elif a == "enter":
			o["enter"] = {"a": a, "k": b.k, "label": J.s(b.label), "on": b.get("on", true), "tip": J.s(b.get("tip", "")), "primary": true}
		elif a == "sweep":
			o["sweep"] = {"a": a, "k": b.k, "label": J.s(b.label), "on": b.get("on", true), "tip": (J.s(b.get("tip", "")) + "\n" + tx("A sweep brings nothing for the night.")).strip_edges()}
	o["heats"] = heats
	var runs := L_GameNights.run_open(float(i))
	var lead := L_GameNights.leads() and not L_GameNights.kept(float(i))   # its keeper still stands: only a night moves the campaign on
	if o.has("enter") and L_GameNights.open(float(i)):
		var night := {"a": "nightpick", "k": str(i), "label": tx("Go down tonight"), "on": L_GameNights.can(float(i)), "primary": lead,
			"tip": tx(("Its keeper falls for good only at night, and that opens the next gate." if lead
				else "A long night in a gate that is yours: loot, held rooms, and whoever you left there.") + " It ends the day."
				if J.gt(J.g(S(), "watches"), 0.0) else "The day is spent. Come back tomorrow."),
			"god": L_GamePack.god(), "gift": L_GameNights.gift(float(i))}
		if runs:
			o["night"] = night
			o.enter["primary"] = not lead
		else:
			o["enter"] = night
	elif o.has("enter") and lead and not o.shut:   # its night is not open yet: the way down stands there, shut, with what opens it
		o["night"] = {"a": "nightshut", "k": str(i), "label": tx("By night: after a run by day"), "on": false, "tip": tx("Clear this gate once by day, and you can go down by night.")}
	if lead and L_GameNights.open(float(i)):
		o["leadw"] = tx("The campaign waits here, by night")
	if not runs and not o.shut:   # nothing of a run to set yet
		o["dk"] = "Fair"
		o["danger"] = tx("As strong as you are")
		o.erase("recw")
		o.erase("sweep")
		o["extra"] = []
		o["heats"] = []
	var hx := _boxes(tree, "heat")
	var more := []
	if not hx.is_empty():
		for n in hx[0].get("kids", []):
			if J.s(n.get("t", "")) != "btn" and runs: more.append(n)
	if J.lt(L_GameGateRules.gateFarm(float(i)), 1.0) and not o.shut and runs:
		more += _tree("<p class=\"q-note\">Rewards " + J.s(J.m_round(J.n(L_GameGateRules.gateFarm(float(i))) * 100.0)) + "% &middot; Hard+ full</p>")
	o["rest"] = more
	var open = J.g(L_UiIcons.ui, "gdet")
	o["more"] = {"a": "gdet", "k": J.s(open) if open != null else str(i), "label": tx("Hide details" if open != null else "Details"), "on": true}
	if open != null: o["det"] = _inner(_tree(J.s(L_UiValley.gateDetHTML(float(i)))), "g-rows") + _tree("<p class=\"q-note\">" + J.s(D_.get("blurb")) + "</p>")
	if not o.shut and runs: _panel_prep(o)
	_lists["gpan"] = o
	return _place("gpan")

static func _panel_prep(o: Dictionary) -> void:   # the brews to arm, all kinds in one row, and what else goes with a run
	var html := J.s(L_UiValley.prepHTML())
	if html == "": return
	var tiles := []
	for kind in J.to_array(L_GameBrew.PREP_KINDS):
		var key := "prep:" + J.s(kind)
		if not active.has(key): continue
		active.erase(key)
		for t in _lists[key].tiles:
			t["kind"] = J.s(kind)
			t["tip"] = _lists[key].name + ": " + t.name + "\n" + t.tip
			tiles.append(t)
	var rest := []
	for n in _inner(_tree(html), "prep"):
		var t := J.s(n.get("t", ""))
		if t == "h" or t == "screen" or n.get("fold", false) or (t == "p" and J.s(n.get("text", "")) == tx("Run prep")): continue
		rest.append(n)
	o["prep"] = tiles.filter(func(t): return t.n > 0)   # a brew armed for good but used up is not worth a tile
	o["preph"] = tx("Run prep")
	o["prepq"] = tx("Armed brews go with your next gate run, one of each kind, while your stash lasts. A banner goes with each raid you order tonight.")
	o["lines"] = rest

static func _mk_sec() -> String:
	var want = J.g(L_UiIcons.ui, "mk")
	for x in L_UiPanels.MK_SECS:
		if J.eq(x[0], want): return J.s(want)
	return "buy"

# ------------------------------------------------------------------ the Bone Market (B2)
# Every section is a shelf: goods as picture tiles, the picked one's card under them. The numbers and rules are the web
# page's (L_UiTown.marketHTML). A tile: {ic or g, name, sub, price, n, on, sel, a, k, tip, tier}.
static func _tile(a: String, k, name: String, on: bool, tip := "") -> Dictionary:
	return {"a": a, "k": null if k == null else J.s(k), "name": name, "on": on, "tip": tip if tip != "" else name}

static func _picked(sec: String, keys: Array, first := "") -> String:   # the good looked at in a section; one that is gone gives way to the first
	var want := J.s(J.gi(J.g(L_UiIcons.ui, "mkp"), sec)) if J.t(J.g(L_UiIcons.ui, "mkp")) else ""
	if keys.has(want): return want
	return first if first != "" or keys.is_empty() else J.s(keys[0])

static func market() -> Dictionary:
	var sec := _mk_sec()
	var o := {"k": "market", "title": tx("Bone Market"), "gold": gold_n(), "sec": sec, "secs": []}
	for x in L_UiPanels.MK_SECS:
		o.secs.append({"a": "mk", "k": J.s(x[0]), "label": tx(x[1]), "sel": J.eq(x[0], sec), "on": true})
	var msg = J.g(L_UiIcons.ui, "msg")
	if J.t(msg) and J.t(J.g(msg, "mk")): o["note"] = {"m": tx(J.g(msg, "m")), "c": J.s(J.g(msg, "c"))}
	o["lede"] = tx("The dead pay well for what the living leave behind. Sell trophies and spare gear here, and buy supplies before you go down. The merchant's wares change every dawn.")
	if sec == "buy": _market_buy(o)
	elif sec == "forge": _market_forge(o)
	elif sec == "altar": _market_altar(o)
	elif sec == "spirits": _market_spirits(o)
	else: _market_sell(o)
	return o

static func _market_buy(o: Dictionary) -> void:
	var S_ := S()
	var bm := J.n(L_GameBrew.beltMax())
	var pots := []
	for k in J.keys(L_GameSkillsMarket.POTIONS):
		var p = J.gi(L_GameSkillsMarket.POTIONS, k)
		var c := J.n(J.mcall(p, "price", []))
		var have := J.n(J.gi(J.g(S_, "belt"), k))
		var full := have >= bm
		pots.append({"v": J.s(k), "name": tx(J.g(p, "name")), "have": have, "max": bm,
			"desc": tx(L_GameSkillsMarket.potTxt(k) + " Key " + J.s(J.g(p, "key")) + " in battle."),
			"btn": _btn("buypot", k, "Belt full" if full else "Buy", not full and gold_n() >= c), "price": 0.0 if full else c})
		var pm := minf(bm - have, floorf(gold_n() / maxf(1.0, c)))
		if bm - have > 1.0:   # B7: the whole gap in one press, as the salts have it
			pots[-1]["btn2"] = _btn("buypot", J.s(k) + "|max", "Buy max", pm > 0.0, false, ("Buy " + J.num_s(pm) + " for " + J.num_s(pm * c) + " gold") if pm > 0.0 else "")
	var sc := J.n(L_GameRuns.saltPrice())
	var sfull := J.ge(J.g(S_, "salts"), L_GameRuns.SALT_MAX)
	var salts := {"v": "salt", "name": tx("Grave Salts"), "have": J.n(J.g(S_, "salts")), "max": J.n(L_GameRuns.SALT_MAX),
		"desc": tx("Sprinkle on a body before raising it: +" + J.s(L_GameRuns.saltAdd()) + "% raise chance for that attempt. Worth it on bosses and elites."),
		"btn": _btn("buysalt", null, "Pouch full" if sfull else "Buy", not sfull and gold_n() >= sc), "price": 0.0 if sfull else sc}
	if not sfull:
		var mx := J.n(L_GameSkillsMarket.saltMaxN())
		salts["btn2"] = _btn("buysaltmax", null, "Buy max", mx > 0.0, false, ("Buy " + J.num_s(mx) + " for " + J.num_s(mx * sc) + " gold") if mx > 0.0 else "")
	pots.append(salts)
	o["supplies"] = pots
	o["supplies_h"] = tx("Supplies · carry up to " + J.num_s(bm) + " of each")
	var full_bag := bag_full()
	var stock = L_GameSkillsMarket.shopStock()
	var keys := []
	var first := ""
	for i in J.length_(stock):
		keys.append(str(i))
		if first == "" and not J.t(J.g(stock[i], "sold")): first = str(i)
	var sel := _picked("buy", keys, first)
	var wares := []
	for i in J.length_(stock):
		var s = stock[i]
		var d = J.gi(L_GameData.ITEM, J.g(s, "id"))
		var c := J.n(L_GameSkillsMarket.shopPrice(d))
		var sold := J.t(J.g(s, "sold"))
		var it := {"id": J.g(s, "id"), "ro": J.g(s, "ro"), "u": -1.0 - i}
		wares.append(_item_tile(it, "buy|" + str(i), sel == str(i), 0.0 if sold else c, tx("Sold") if sold else "", gold_n() < c))
		if sel == str(i):
			var card := item(it, not sold)
			if sold: card["state"] = tx("Sold")
			else:
				card["btn"] = _btn("buyitem", float(i), "Buy", gold_n() >= c and not full_bag, true, BAG_FULL if full_bag else "")
				card["price"] = c
			o["pick"] = card
	o["wares"] = wares
	o["wares_h"] = tx("Merchant's wares · day " + J.s(J.g(S_, "day")))
	if full_bag: o["bag_note"] = tx("Your bag is full. Sell or discard something first.")

static func _item_tile(it, k: String, sel: bool, price: float, state := "", poor := false) -> Dictionary:   # a piece of gear on a shelf; pressing it opens its card
	var h := _item_head(it)
	var t := _tile("mkpick", k, h.name, true, h.name + "\n" + " · ".join(PackedStringArray(h.tags)))
	t["ic"] = h.ic
	t["tier"] = h.tier
	t["sel"] = sel
	if state != "": t["sub"] = state
	elif price > 0.0: t["price"] = price
	t["off"] = state != ""
	t["poor"] = poor
	return t

static func _market_sell(o: Dictionary) -> void:
	var S_ := S()
	var TR = L_GameSkillsMarket.TROPHY
	var tro = J.g(S_, "trophies")
	var tk: Array = J.keys(tro)
	tk.sort_custom(func(a, b):
		var va := J.n(J.g(J.gi(TR, a), "value"))
		var vb := J.n(J.g(J.gi(TR, b), "value"))
		if va != vb: return va > vb
		return J.n(J.mc_localeCompare(J.g(J.gi(TR, a), "name"), J.g(J.gi(TR, b), "name"))) < 0.0)
	var total := 0.0
	var rows := []
	for k in tk:
		var t = J.gi(TR, k)
		var n := J.n(J.gi(tro, k))
		var v := L_GameSkillsMarket.trophyGold(k, 1.0)
		total += L_GameSkillsMarket.trophyGold(k, L_GameSkillsMarket.trophySpare(k))   # what the button really pays: kept hearts stay
		var r := {"ic": _ic(L_UiIcons.ico(J.g(t, "ico"), J.g(t, "rankI"), {"boss": J.s(k).begins_with("b:")})), "name": tx(J.g(t, "name")), "n": n, "value": v,
			"btn": _btn("selltro", k, "Sell 1", true, false)}
		if n > 1.0:
			r["btn2"] = _btn("selltroall", k, "Sell all", true)
			r["price2"] = L_GameSkillsMarket.trophyGold(k, n)
		rows.append(r)
	o["trophies"] = rows
	o["trophies_h"] = tx("Trophy pouch")
	if total > 0.0:
		o["sell_all"] = _btn("sellalltro", null, "Sell every trophy", true)
		o["trophies_total"] = total
	if rows.is_empty(): o["trophies_empty"] = tx("Empty. Enemies drop trophies when they fall; win the room to keep them.")
	var inv: Array = (J.g(S_, "inv") as Array).duplicate()
	inv.sort_custom(func(a, b):
		var da = J.gi(L_GameData.ITEM, J.g(a, "id"))
		var db = J.gi(L_GameData.ITEM, J.g(b, "id"))
		var ta := J.n(J.g(da, "tier"))
		var tb := J.n(J.g(db, "tier"))
		if ta != tb: return ta < tb
		return J.n(J.mc_localeCompare(J.g(da, "name"), J.g(db, "name"))) < 0.0)
	o["gear_h"] = tx("Sell gear from your bag · " + J.s(J.length_(J.g(S_, "inv"))) + "/" + J.s(L_GameData.bagMax()))
	var bulk := J.s(L_UiHero.junkHTML()) + J.s(L_UiHero.tierBulkHTML("sell"))
	if bulk != "": o["bulk"] = _tree("<div class=\"btns\">" + bulk + "</div>")
	var keys := []
	var first := ""
	for it in inv:
		keys.append(J.s(J.g(it, "u")))
		if first == "" and not J.t(J.g(J.gi(L_GameData.ITEM, J.g(it, "id")), "uq")) and not J.t(J.g(it, "lk")): first = J.s(J.g(it, "u"))
	var sel := _picked("sell", keys, first)
	var gear := []
	for it in inv:
		var d = J.gi(L_GameData.ITEM, J.g(it, "id"))
		var u := J.s(J.g(it, "u"))
		var state := tx("Cannot be sold") if J.t(J.g(d, "uq")) else (tx("Locked") if J.t(J.g(it, "lk")) else "")
		var v := J.n(L_GameSkillsMarket.sellValue(it))
		gear.append(_item_tile(it, "sell|" + u, sel == u, v, state))
		if sel == u:
			var card := item(it, true)
			if state != "": card["state"] = state
			else:
				var conf := J.eq(J.g(L_UiIcons.ui, "confirm"), "si" + u)
				card["btn"] = _btn("sellitem", J.g(it, "u"), "Confirm" if conf else "Sell", true, conf)
				if not conf: card["price"] = v
			o["pick"] = card
	o["gear"] = gear
	if gear.is_empty(): o["gear_empty"] = tx("Nothing in your bag. Equipped gear is not for sale; unequip it first.")

static func _slots(a: String, pre: String, on: bool, full := false) -> Array:   # a button for each gear slot, by its sign
	var out := []
	for sl in L_GameData.GEAR_SLOTS:
		var t := _tile(a, pre + J.s(sl), tx(J.gi(L_GameData.SLOTS, sl)), on)
		t["g"] = ["hf", "gear:" + J.s(sl)]
		if full: t["tip"] = t.tip + "\n" + tx(BAG_FULL)
		out.append(t)
	return out

# the forge: a row for each gate whose trophies you hold: how many, the price, a tile per slot
static func _market_forge(o: Dictionary) -> void:
	var full := bag_full()
	var need := J.n(L_GameSkillsMarket.FORGE_N)
	o["forge_h"] = tx("Trophy forge")
	o["forge_q"] = tx(J.s(need) + " trophies from one gate (a boss heart counts as 5) and a little gold forge that gate's gear in the slot you pick. " + J.s(J.m_round(J.n(J.add(L_GameSkillsMarket.MASTERWORK, L_GameTown2.smithK())) * 100.0)) + "% come out a masterwork from the next gate. Or brew a potion from any " + J.s(L_GameSkillsMarket.BREW_N) + " trophies.")
	var rows := []
	for i in int(J.length_(L_GameData.DUNGEONS)):
		var pts := J.n(L_GameSkillsMarket.forgePoints(float(i)))
		if pts <= 0.0: continue
		var c := J.n(L_GameSkillsMarket.forgeGold(float(i)))
		var tier := int(J.n(J.gi(L_GameData.SET_TIER, float(i))))
		rows.append({"rank": J.s(J.gi(L_GameData.RANKS, float(i))), "ri": i, "name": tx(J.g(J.gi(L_GameData.DUNGEONS, float(i)), "name")), "what": tx(J.gi(L_GameData.TIERS, float(tier))), "tier": tier,
			"have": minf(pts, 99.0), "need": need, "price": c, "poor": gold_n() < c, "slots": _slots("forge", str(i) + "|", pts >= need and gold_n() >= c and not full, full)})
	var tn := J.n(L_GameForge.towerTrophies())
	if tn > 0.0:
		var tc := J.n(L_GameForge.TW_FORGE_GOLD)
		rows.append({"g": ["rec", "tower"], "name": tx("Hell Tower"), "what": tx("Throne of Ash gear, " + J.s(J.m_round(J.n(J.add(L_GameForge.TW_EXTRA, L_GameTown2.smithK())) * 100.0)) + "% with an extra line"), "tier": 4,
			"have": minf(tn, 99.0), "need": J.n(L_GameForge.TW_FORGE_N), "price": tc, "poor": gold_n() < tc, "slots": _slots("twforge", "", tn >= J.n(L_GameForge.TW_FORGE_N) and gold_n() >= tc and not full, full)})
	o["forge_rows"] = rows
	if rows.is_empty(): o["forge_empty"] = tx("Empty. Enemies drop trophies when they fall; win the room to keep them.")
	elif full: o["bag_note"] = tx("Your bag is full. Sell or discard something first.")
	var total := 0.0
	for k in J.keys(J.g(S(), "trophies")): total += J.n(J.gi(J.g(S(), "trophies"), k))
	var bn := J.n(L_GameSkillsMarket.BREW_N)
	var bm := J.n(L_GameBrew.beltMax())
	var pots := []
	for k in J.keys(L_GameSkillsMarket.POTIONS):
		var p = J.gi(L_GameSkillsMarket.POTIONS, k)
		var have := J.n(J.gi(J.g(S(), "belt"), k))
		pots.append({"v": J.s(k), "name": tx(J.g(p, "name")), "have": have, "max": bm, "desc": tx(L_GameSkillsMarket.potTxt(k) + " Key " + J.s(J.g(p, "key")) + " in battle."),
			"btn": _btn("brew", k, "Belt full" if have >= bm else J.s(bn) + " trophies", have < bm and total >= bn)})
	o["supplies"] = pots
	o["supplies_h"] = tx("Brew a potion")
	o["link"] = _btn("tab", "hforge", "the Heartforge", true, false, "Hearts, abyssal and Delver pieces are forged at the Heartforge.")

# the altar: the army and the Reserve as faces with the price of a level; the bag under them
static func _market_altar(o: Dictionary) -> void:
	var S_ := S()
	o["altar_h"] = tx("Bone Altar")
	o["altar_q"] = tx("Pour gold on the altar to raise a minion one level at once. Minions still stop at your level + 2.")
	var cap := J.n(J.g(J.g(S_, "player"), "lvl")) + 2.0
	var tiles := []
	for m in J.to_array(J.g(S_, "army")) + (J.to_array(J.g(S_, "reserve")) if J.t(J.g(S_, "reserve")) else []):
		var lv := J.n(J.g(m, "lvl"))
		var c := J.n(L_GameSkillsMarket.empowerCost(m))
		var capped := lv >= cap
		var nm := J.s(J.g(m, "nick"))
		var t := _tile("empower", J.g(m, "uid"), nm, not capped and gold_n() >= c,
			nm + " " + tx(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m))) + "\n" + (tx("At the cap") if capped else tx("Empower") + ": " + tx("Lv") + " " + J.s(lv) + " > " + J.s(lv + 1.0)))
		t["ic"] = _ic(L_UiIcons.ico(J.g(m, "kind") if J.t(J.g(m, "kind")) else J.g(m, "name"), J.g(m, "rankI"), m))
		t["sub2"] = tx("Lv") + " " + J.s(lv)
		if capped: t["sub"] = tx("At the cap")
		else:
			t["price"] = c
			t["poor"] = gold_n() < c
		tiles.append(t)
	o["altar"] = tiles
	if tiles.is_empty(): o["altar_empty"] = tx("No minions yet. Raise the dead first.")
	var lv_ := J.n(J.bor(J.g(S_, "bagLv"), 0.0))
	var cost = J.gi(L_GameData.BAG_COST, lv_)
	var bag := {"g": "bag", "name": tx("Larger bag"), "slots": tx(J.s(L_GameData.bagMax()) + " slots"),
		"lv": int(lv_), "max": int(J.length_(L_GameData.BAG_COST)),
		"desc": tx("Stitch in " + J.s(L_GameData.BAG_STEP) + " more slots. Upgrade " + J.s(lv_ + 1.0) + " of " + J.s(J.length_(L_GameData.BAG_COST)) + ".") if cost != null else tx("Your bag cannot grow any larger.")}
	if cost != null:
		bag["btn"] = _btn("buybag", null, "Upgrade", gold_n() >= J.n(cost))
		bag["price"] = J.n(cost)
	else: bag["state"] = tx("Maxed")
	o["bag"] = bag

# the Spirit Ledger: the banked spirits as faces; the picked one, what it gives and the gear it can go into
static func _market_spirits(o: Dictionary) -> void:
	if not J.t(L_GameSpirit.SPIRIT_ON): return
	var S_ := S()
	var ess := J.n(J.bor(J.g(S_, "essence"), 0.0))
	o["ess"] = ess
	o["ess_w"] = tx("Soul Essence")
	o["spirits_h"] = tx("Spirit Ledger")
	var web := _tree(J.s(L_UiTown.spiritsHTML()))
	o["spirits_q"] = tx(L_UiTown.spiritRules())
	if not J.gt(L_GamePhasesTown.bl("altar"), 0.0): o["sp_note"] = tx("Build the Altar to bind spirits.")
	var have = J.g(S_, "spirits")
	var ks := []
	if J.t(have):
		for k in J.to_array(J.mc_sort(J.call_static("Object", "keys", [have]))):
			if J.gt(J.gi(have, k), 0.0): ks.append(J.s(k))
	var sel := J.s(J.g(L_UiIcons.ui, "spk")) if J.g(L_UiIcons.ui, "spk") != null else ""
	if not ks.has(sel): sel = J.s(ks[0]) if not ks.is_empty() else ""
	var tiles := []
	for k in ks:
		var p = L_GameSpirit.spiritParse(k)
		var t := _spirit_tile(p, "spk", k)
		t["n"] = J.n(J.gi(have, k))
		t["sel"] = k == sel
		tiles.append(t)
	o["spirits"] = tiles
	if tiles.is_empty(): o["sp_empty"] = tx("No spirits yet. Failed raises leave them.")
	else:
		var p = L_GameSpirit.spiritParse(sel)
		var n = J.g(p, "n")
		var pan := {"name": tx(n), "kit": tx(L_UiHero.soKitName(n)), "ic": _ic(L_UiIcons.ico(n, J.g(p, "t"), {"boss": J.t(L_GameSpirit.spiritBoss(n))})), "powers": [], "btns": []}
		for sl in L_GameData.GEAR_SLOTS:
			var w := J.s(L_UiHero.soPowTxt(n, sl, J.g(p, "t")))
			pan.powers.append({"g": ["hf", "gear:" + J.s(sl)], "slot": tx(J.gi(L_GameData.SLOTS, sl)), "t": tx(w if w != "" else "no power")})
		pan.btns = _btns(web).filter(func(b): return J.s(b.get("a")) in ["spslot", "wisp"])
		for b in pan.btns:
			if J.s(b.get("a")) == "wisp":   # what it gives moves to the hover
				var gives = J.gi(L_GameSpirit.WISP_TXT, J.gi(L_GameSpirit.WISP_OF, L_GameSpirit.spellKit(sel)))
				if J.t(gives): b["tip"] = (tx(gives) + "\n" + J.s(b.get("tip", ""))).strip_edges()
				b["label"] = tx("Free as a wisp")
		var bind := []
		var gear := []
		for sl in L_GameData.GEAR_SLOTS:
			if J.t(J.gi(J.g(S_, "equip"), sl)): gear.append([J.gi(J.g(S_, "equip"), sl), true])
		for it in J.to_array(J.g(S_, "inv")):
			if J.mc_includes(L_GameData.GEAR_SLOTS, J.g(J.gi(L_GameData.ITEM, J.g(it, "id")), "slot")): gear.append([it, false])
		for g in gear:
			var why := J.s(L_GameSpirit.soBindWhy(sel, g[0])) if J.t(L_GameSpirit.soBindWhy(sel, g[0])) else ""
			var h := _item_head(g[0])
			var tip: String = h.name + " · " + tx(J.gi(L_GameData.SLOTS, J.g(J.gi(L_GameData.ITEM, J.g(g[0], "id")), "slot")))
			var so = J.g(g[0], "so")
			if J.t(so): tip += "\n" + tx("Rebinding destroys the spirit in it") + ": " + tx(J.g(so, "n"))
			if why != "": tip += "\n" + tx(why)
			var t := _tile("sobind", sel + "|" + J.s(J.g(g[0], "u")), h.name, why == "", tip)
			t["ic"] = h.ic
			t["tier"] = h.tier
			t["gem"] = J.t(so)
			if g[1]: t["sub"] = tx("worn")
			bind.append(t)
		pan["bind"] = bind
		pan["bind_h"] = tx("Bind")
		o["sp_pan"] = pan
	var spells := []
	var sp_l = L_GameSpirit.spellsL()
	for i in int(J.length_(sp_l)):
		var p = L_GameSpirit.spiritParse(sp_l[i])
		spells.append({"ic": _spirit_tile(p, "", "").ic, "name": tx(J.g(p, "n")), "desc": tx(J.g(J.gi(L_GameSpirit.SPELL, L_GameSpirit.spellKit(sp_l[i])), "d")), "btn": _btn("spun", float(i), "Unslot", true, false)})
	if not spells.is_empty():
		o["spells"] = spells
		o["spells_h"] = tx("Spirit spells · " + J.s(spells.size()) + "/" + J.s(L_GameSpirit.SPELL_MAX))
	if J.t(J.g(S_, "wisps")):
		var ws := PackedStringArray()
		for k in J.to_array(J.call_static("Object", "keys", [L_GameSpirit.WISP_TXT])):
			if J.t(L_GameSpirit.wispB(k)): ws.append(tx(J.s(J.gi(L_GameSpirit.WISP_TXT, k)).replace("1%", J.s(L_GameSpirit.wispB(k)) + "%")))
		o["wisps"] = " · ".join(ws)
		o["wisps_h"] = tx("Wisps · " + J.s(L_GameSpirit.wispN()) + "/" + J.s(L_GameSpirit.WISP_MAX))
	var socks := []
	var held := []
	for sl in L_GameData.GEAR_SLOTS:
		if J.t(J.gi(J.g(S_, "equip"), sl)): held.append(J.gi(J.g(S_, "equip"), sl))
	for it in held + J.to_array(J.g(S_, "inv")):
		if not J.t(J.g(it, "so")): continue
		var c = L_GameSpirit.soEmpCost(it)
		var h := _item_head(it)
		var t := _tile("soemp", J.g(it, "u"), h.name, c != null and ess >= J.n(c), h.name + "\n" + _words(_tree(J.s(L_UiHero.soLineHTML(it)))))
		t["ic"] = h.ic
		t["tier"] = h.tier
		t["gem"] = true
		if c == null: t["sub"] = tx("Fully empowered")
		else:
			t["price"] = J.n(c)
			t["coin"] = "ess"
			t["poor"] = ess < J.n(c)
		socks.append(t)
	if not socks.is_empty():
		o["sockets"] = socks
		o["sockets_h"] = tx("Soul sockets")
		o["sockets_q"] = tx("Empower")
	var calls := []
	for n in J.to_array(L_GameSpirit.bossCallable()):
		var why = L_GameSpirit.bossCallWhy(n)
		var t := _tile("bcall", n, tx(n), not J.t(why), tx(n) + (("\n" + tx(why)) if why is String and why != "" else ""))
		t["ic"] = _ic(L_UiIcons.ico(n, 0.0, {"boss": true}))
		t["price"] = J.n(L_GamePurse.rsBossCall())
		t["coin"] = "ess"
		t["poor"] = ess < J.n(L_GamePurse.rsBossCall())
		calls.append(t)
	if not calls.is_empty():
		o["calls"] = calls
		o["calls_h"] = tx("Call a boss back")

static func _spirit_tile(p, a: String, k) -> Dictionary:
	var n = J.g(p, "n")
	var t := _tile(a, k, tx(n), true, tx(n) + " · " + tx(L_UiHero.soKitName(n)))
	t["ic"] = _ic(L_UiIcons.ico(n, J.g(p, "t"), {"boss": J.t(L_GameSpirit.spiritBoss(n))}))
	t["rank"] = J.s(J.gi(L_GameData.RANKS, J.g(p, "t")))
	t["ri"] = int(J.n(J.g(p, "t")))
	return t

static func _words(tree: Array) -> String:   # a piece of page as plain words
	var out := PackedStringArray()
	for n in tree:
		if not (n is Dictionary): continue
		var runs := "".join(PackedStringArray((n.get("r", []) as Array).map(func(r): return J.s(r.get("s", "")))))
		for w in [runs if runs.strip_edges() != "" else J.s(n.get("text", "")), _words(n.get("kids", []))]:   # once: a node with runs carries its words in them
			if w.strip_edges() != "": out.append(w.strip_edges())
	return " ".join(out)

# ------------------------------------------------------------------ the black market (B2)
# The five trades and the converter as a shelf, there to be seen on every day; barred while the stall is shut.
const BM_SIGN := {"heart": ["own", "heart"], "dust": ["coin", "dust"], "warden": ["rec", "tower"], "piece": ["cb", "guard"], "soul": ["rec", "souls"]}
static func bm_html() -> String:
	var open := J.t(L_GameBrew.bmOpen())
	var day := J.n(J.g(S(), "day"))
	var every := J.n(L_GameBrew.BM_DAY)
	var o := {"k": "bmarket", "title": tx("Black market"), "open": open,
		"q": tx("A stall that opens every seventh day and trades without gold (but for one trade). Each trade once a week."), "trades": []}
	if not open:
		var next := maxf(every, ceilf((day + 1.0) / every) * every)
		o["shut"] = tx("The stall is shut. It opens on day " + J.s(next) + ".")
		o["pips"] = [int(every - (next - day)), int(every)]
	for k in J.to_array(J.call_static("Object", "keys", [L_GameBrew.BM_TRADES])):
		var T_ = J.gi(L_GameBrew.BM_TRADES, k)
		var used := J.t(L_GameBrew.bmUsed(k))
		var ok := open and not used and J.t(J.mcall(T_, "can", []))
		var t := {"g": BM_SIGN.get(J.s(k), ["coin", "tok"]), "name": tx(J.g(T_, "name")), "take": tx("For " + J.s(J.g(T_, "take")) + "."), "used": used}
		if J.s(k) == "piece": t["slots"] = _slots("bmt", "piece|", ok, open and not used and bag_full())
		else: t["btn"] = _btn("bmt", k, "Traded" if used else "Trade", ok)
		o.trades.append(t)
	var cv := []
	if J.t(L_GamePurse.PURSE_ON):
		for k in J.to_array(L_GamePurse.PS_CV_IDS):
			var C = J.gi(L_GamePurse.PURSE_CV, k)
			if not J.t(J.mcall(C, "on", [])): continue
			var used := J.t(L_GamePurse.psCvUsed(k))
			cv.append({"g": ["coin", "shards"], "name": tx(J.g(C, "name")), "take": tx("For " + J.s(J.g(C, "tk")) + "."), "used": used,
				"btn": _btn("pscv", k, "Traded" if used else "Trade", open and not J.t(L_GamePurse.psCvWhy(k)))})
	if not cv.is_empty():
		o["conv"] = cv
		o["conv_h"] = tx("The converter")
	_lists["bmarket"] = o
	return "<section class=\"win\">" + _place("bmarket") + "</section>"

# ------------------------------------------------------------------ the town (B2)
# The buildings as pictures, the picked one's card under them; the siege and the town's dread as a strip each.
static func town_html() -> String:
	var keys := []
	for k in J.to_array(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD])):
		if J.t(L_GameTown2.bOpen(k)): keys.append(J.s(k))
	var o := {"k": "town", "title": tx("The town"), "dust": J.n(J.bor(J.g(S(), "dust"), 0.0)), "dust_w": tx("Bone dust"),
		"q": tx("Build up the necropolis. Each building has " + J.s(L_GamePhasesTown.BUILD_MAX) + " levels and its bonus lasts for the rest of this game. The higher levels need bone dust, which you get by salvaging gear on the Gear page."),
		"max": int(J.n(L_GamePhasesTown.BUILD_MAX)), "tiles": []}
	var msg = J.g(L_UiIcons.ui, "msg")
	if J.t(msg) and J.t(J.g(msg, "mk")): o["note"] = {"m": tx(J.g(msg, "m")), "c": J.s(J.g(msg, "c"))}
	var can := ""
	for k in keys:
		var t := _bld_tile(k)
		if can == "" and t.can: can = k
		o.tiles.append(t)
	var sel := J.s(J.g(L_UiIcons.ui, "bsel")) if J.g(L_UiIcons.ui, "bsel") != null else ""
	if not keys.has(sel):
		var dmg = J.g(L_GamePhasesTown.sg(), "dmg")
		sel = J.s(dmg) if J.t(dmg) else (can if can != "" else (J.s(keys[0]) if not keys.is_empty() else ""))
	for t in o.tiles: t["sel"] = t.k == sel
	if sel != "": o["pan"] = bld_panel(sel)
	if J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])): o["siege"] = _siege_strip()
	if J.t(L_GameDread.dreadOn()): o["dread"] = dread_card()
	_lists["town"] = o
	return "<section class=\"win\">" + _place("town") + "</section>"

static func _bld_ic(k: String, lv: float) -> Dictionary:   # a building's picture at its level (a ruin's outline before it is built)
	var svg := J.s(L_Scenes.vbIcon(k, lv)).replace("<svg ", "<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"100\" height=\"90\" ")
	if lv > 0.0 and svg != "":   # built: the photograph of our own model (scripts/pics.gd)
		var at := svg.find(">") + 1
		svg = svg.substr(0, at) + "<g data-pic=\"b_" + k + "\">" + svg.substr(at).replace("</svg>", "</g></svg>")
	return {"k": L_PageReader._pic(svg)} if svg != "" else {}

static func _bld_tile(k: String) -> Dictionary:
	var lv := J.n(L_GamePhasesTown.blRaw(k))
	var dmg := J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k)
	var unpaid := J.t(J.g(S(), "unpaid")) and J.t(J.gi(J.g(S(), "unpaid"), k))
	var c = L_GamePhasesTown.buildCost(k)
	var can := J.t(c) and not dmg and J.t(L_GameTown2.buildReady(k)) and gold_n() >= J.n(J.gi(c, 0.0)) and J.ge(J.bor(J.g(S(), "dust"), 0.0), J.gi(c, 1.0))
	var name := tx(J.g(J.gi(L_GamePhasesTown.BUILD, k), "name"))
	var badge := J.s(L_UiTown.tpBadge(k))
	var st := tx("Damaged") if dmg else (tx("Unpaid") if unpaid else (tx(badge) if badge != "" and not can else (tx("Can build") if can else "")))
	return {"k": k, "name": name, "lv": int(lv), "ic": _bld_ic(k, 0.0 if dmg else lv), "dmg": dmg, "unpaid": unpaid, "can": can, "mark": badge != "" and not can,
		"tip": name + " · " + tx("Level " + J.s(lv)) + (("\n" + st) if st != "" else "")}

static func bld_panel(k: String) -> Dictionary:   # the picked building: what it does now, what the next level does, its price, its own work
	var row := J.s(L_UiTown.bldRow(k, J.fcall(L_GamePhasesTown.siegeOpen, [])))
	var B = J.gi(L_GamePhasesTown.BUILD, k)
	var t := _bld_tile(k)
	var lv := J.n(L_GamePhasesTown.blRaw(k))
	var mx := J.n(L_GamePhasesTown.BUILD_MAX)
	var tree := _tree(row)
	var act := []
	var extra := []
	for top in tree:
		if not (top is Dictionary): continue
		if J.s(top.get("cls", "")).begins_with("tt-row"): act = (top.get("kids", []) as Array).slice(1)
		else: extra.append(top)
	var o := {"id": k, "name": t.name, "lv": int(lv), "max": int(mx), "ic": t.ic, "dmg": t.dmg, "desc": tx(J.g(B, "desc")), "now": [], "extra": extra}
	if t.dmg: o.now.append(["", tx("No effect until repaired")])
	else:
		if lv > 0.0: o.now.append([tx("Now"), tx(J.mcall(B, "now", [lv]))])
		if lv < mx: o.now.append([tx("Level " + J.s(lv + 1.0)), tx(J.mcall(B, "now", [lv + 1.0]))])
		var P_ = J.gi(L_GamePhasesTown.SIEGE_PERK, k)
		if J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])) and J.t(P_) and lv > 0.0: o.now.append([tx("Siege"), tx(J.mcall(P_, "t", [lv]))])
	var c = L_GamePhasesTown.buildCost(k)
	if t.dmg:
		var rc := J.n(L_GamePhasesTown.repairCost())
		var conf := J.eq(J.g(L_UiIcons.ui, "confirm"), "repair")
		o["btn"] = _btn("repair", null, "Confirm" if conf else "Repair", gold_n() >= rc, true, "Burned in the last siege. Its effects, siege perk included, are lost until it is repaired. Repairs cost gold only.")
		o["gold"] = rc
	elif J.t(c) and J.t(L_GameTown2.buildReady(k)):
		o["btn"] = _btn("build", k, "Upgrade" if lv > 0.0 else "Build", t.can)
		o["gold"] = J.n(J.gi(c, 0.0))
		o["dustc"] = J.n(J.gi(c, 1.0))
		o["poor_g"] = gold_n() < J.n(J.gi(c, 0.0))
		o["poor_d"] = J.lt(J.bor(J.g(S(), "dust"), 0.0), J.gi(c, 1.0))
	else: o["act"] = act   # complete, or waiting for the Throne
	return o

const WORK_SIGN := {"caltrops": ["crypt", "trap:spikes"], "oil": ["vessel", "oil"], "palisade": ["cb", "ward"], "catapult": ["cb", "catapult"], "wards": ["coin", "shards"]}
static func _siege_strip() -> Dictionary:   # one line: when, how strong, the works that stand; opened: who comes, by which road, the works for sale
	var now := J.t(L_GamePhasesTown.siegeTonight())
	var warned := J.t(L_GamePhasesTown.siegeWarned())
	var t := J.n(L_GameSiege2.siegeTier())
	var ST = J.gi(L_GameSiege2.STIERS, t - 1.0)
	var o := {"open": J.t(J.g(L_UiIcons.ui, "sgo")), "warned": warned, "works": [], "works_h": tx("Siege works"), "read": _btn("cxgo", "sieges", "Read about sieges", true, false)}
	if warned: o["title"] = tx("Siege: tonight" if now else "Siege: in 1 day")
	elif J.t(L_GameSiege2.siegePeace()): o["title"] = tx("The Inquisition's peace: no siege until day " + J.s(J.g(J.g(L_GamePhasesTown.sg(), "peace"), "until")) + ".")
	else: o["title"] = tx("Sieges")
	if warned: o["tip"] = tx("The living march on the necropolis tonight, when the day ends." if now else "The living march on the necropolis tomorrow at dusk.")
	if J.t(L_GameSiege2.STIERS_ON) and (J.t(L_GamePlayer.T_("sieges")) or J.gt(L_GameSiege2.stierRaw(), 1.0)):
		o["tier"] = tx("Tier " + J.s(t) + ": " + J.s(J.g(ST, "name")))
		o["tiertip"] = tx(J.g(ST, "rule")) + " " + tx("Two sieges held in a row raise the tier; a lost one lowers it. Calm lowers the tier a siege is fought at by one, Terror raises it.")
		if t < J.n(L_GameSiege2.STIER_MAX): o["tier"] += " · " + tx("held in a row " + J.s(J.bor(J.g(L_GamePhasesTown.sg(), "streak"), 0.0)) + "/" + J.s(L_GameSiege2.STIER_UP))
	for k in J.to_array(L_GameSiege2.WORK_IDS):
		var W = J.gi(L_GameSiege2.WORKS, k)
		var own := J.t(L_GameSiege2.worksOwn(k))
		var w := _tile("swork", k, tx(J.g(W, "name")), J.t(L_GameSiege2.workCan(k)), tx(J.g(W, "name")) + "\n" + tx(J.g(W, "desc")))
		w["g"] = WORK_SIGN.get(J.s(k), ["rec", "siege"])
		w["own"] = own
		if own: w["sub"] = tx("built")
		else:
			w["price"] = J.n(L_GameSiege2.workG(k))
			w["dust"] = J.n(J.g(W, "d"))
			w["poor"] = not w.on
		o.works.append(w)
	if warned and o.open: o["plan"] = siege_plan()
	return o

# an item card: the head drawn by the screen, the card's own lines and its buttons laid out from the web card
static func item_card(i: int) -> Dictionary:
	var e: Dictionary = _items[i]
	_in_item = true
	var html := J.s(L_UiPanels.itemCard(e.it, "", e.cmp))
	_in_item = false
	if e.has("spoil"):   # its lines are words on hover: each stat's sign gives way to its name
		html = L_UiSigns.spelled(html)
	var body := []
	for n in _inner(_tree(html), "i-body"):
		if n is Dictionary and J.s(n.get("cls", "")).split(" ").has("i-top"): continue
		body.append(n)
	var o := _item_head(e.it)
	o["k"] = "item"
	o["body"] = body
	o["acts"] = _tree(e.acts) if e.acts != "" else []
	if e.has("spoil"): o["spoil"] = e.spoil
	return o

# ------------------------------------------------------------------ the army and the Reserve
static func _open(m) -> bool:   # its card is open (details, renaming or swapping)
	var u = J.g(m, "uid")
	return J.eq(J.g(L_UiIcons.ui, "mdet"), u) or J.eq(J.g(L_UiIcons.ui, "rename"), u) or J.eq(J.g(L_UiIcons.ui, "swap"), u)

static func army_list(k: String) -> Dictionary:
	var a: Dictionary = _lists.get(k, {})
	var o := {"k": k, "mode": a.get("mode", "grid"), "items": []}
	for m in J.to_array(a.get("L", [])):
		o.items.append(_minion(m, a))
	return o

static func _minion(m, a: Dictionary) -> Dictionary:
	var hp := maxf(0.0, J.n(J.g(m, "hp")))
	var mx := maxf(1.0, J.n(J.g(m, "maxHp")))
	var traits := []
	for t in J.to_array(J.g(m, "traits") if J.t(J.g(m, "traits")) else []):
		traits.append({"n": tx(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name")), "tip": tx(L_UiPanels.traitTip(m, t)), "c": "cmdr" if J.eq(t, "commander") else ""})
	var seen := {}
	for mk in J.to_array(J.g(m, "marks") if J.t(J.g(m, "marks")) else []):
		if seen.has(J.s(mk)): continue
		seen[J.s(mk)] = true
		traits.append({"n": tx(J.g(J.gi(L_GameSkillsMarket.MARK, mk), "name")), "tip": tx(L_GameSkillsMarket.markDesc(m, mk)), "c": "mk"})
	var gear := []
	if J.t(J.g(m, "armed")):
		for sl in L_GameData.GEAR_SLOTS:
			var it = J.gi(J.g(m, "eq"), sl) if J.t(J.g(m, "eq")) else null
			var d = J.gi(L_GameData.ITEM, J.g(it, "id")) if J.t(it) else null
			gear.append(int(J.n(J.g(d, "tier"))) if J.t(d) else 0)
	var role = J.g(m, "role")
	var o := {
		"uid": J.s(J.g(m, "uid")), "nick": J.s(J.g(m, "nick")),
		"title": tx(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m))),
		"ic": _ic(L_UiIcons.ico(J.g(m, "kind") if J.t(J.g(m, "kind")) else J.g(m, "name"), J.g(m, "rankI"), m)),
		"rank": J.s(J.gi(L_GameData.RANKS, J.g(m, "rankI"))), "rankI": int(J.n(J.g(m, "rankI"))),
		"role": J.s(role), "role_l": tx(J.g(J.gi(L_GameData.ROLES, role), "label")),
		"lvl": int(J.n(J.g(m, "lvl"))), "atk": J.n(J.g(m, "atk")),
		"st": int(J.n(J.g(m, "stage"))) if J.t(J.g(m, "stage")) else 0, "stmax": int(J.n(L_GameSkillsMarket.STAGE_MAX)),
		"hp": hp, "maxHp": mx, "elite": J.t(J.g(m, "elite")), "traits": traits, "gear": gear,
		"open": _open(m),
	}
	if o.open or a.get("mode", "") == "list":   # list: every minion as its card, each card's tree kept by its own text
		var ct := _tree(J.s(L_UiScreens.minionCard(m, a.get("can"), a.get("where"))))
		o["card"] = _card_parts(ct)
	elif a.get("mode", "") == "compact":
		o["acts"] = _btns(_tree(J.s(L_UiScreens.minionRow(m, a.get("can"), a.get("where")))))
	return o

# the open card's working parts (its rank line, traits, charm, links, details, bars and buttons), stacked; the screen
# draws the portrait and the name itself
static func _card_parts(ct: Array) -> Array:
	var out := []
	for top in _inner(ct, "minion"):
		if not (top is Dictionary): continue
		if J.s(top.get("t", "")) != "box" or J.s(top.get("cls", "")) != "":
			out.append(top)
			continue
		for k in top.get("kids", []):
			if k is Dictionary and J.s(k.get("cls", "")) == "u-head":
				for h in k.get("kids", []):
					if h is Dictionary and J.s(h.get("cls", "")) == "u-id":
						var named := false
						for x in h.get("kids", []):
							if not named and x is Dictionary and J.s(x.get("t", "")) == "p":
								named = true   # the name line
								continue
							out.append(x)
			else:
				out.append(k)
	return out if not out.is_empty() else ct

# ------------------------------------------------------------------ the Necropolis (R56 part C)
static func siege_plan() -> Dictionary:   # the coming siege: each wave as a row of faces, the roads as buttons
	var t = L_GameSiege2.siegeTier()
	var W = L_GamePhasesTown.SIEGE_WAVE if J.le(t, 1.0) else J.gi(L_GameSiege2.STIER_WAVES, J.n(t) - 1.0)
	var purge := J.t(L_GameSiege2.purgeDue())
	if purge: W = L_GameFights.PURGE_TBL
	var riv := J.t(L_GameRivalArc.rivalSiegeNow())   # the rival and their dead stand in the last wave's place
	var waves := []
	for w in J.iter(W).slice(0, -1) if riv else J.iter(W):
		var seen := {}
		var row := []
		for k0 in J.iter(w):
			var k := J.s(k0).replace("*", "")
			var boss := k == "boss"
			var nm := ""
			if boss: nm = J.s(L_GameSiege2.siegeBossName(t))
			else:
				var F = J.gi(L_GameSiege2.SIEGE2_FOES, k)
				nm = J.s(J.gi(F, 0.0)) if J.t(F) else J.s(J.gi(J.gi(L_GamePhasesTown.SIEGE_FOES, k), 0.0))
			if seen.has(nm):
				seen[nm]["n"] += 1
				continue
			var kit = J.gi(L_GameKits.KIT_OF, nm)
			var f := {"name": tx(nm), "kit": tx(J.g(J.gi(L_GameKits.KITS, kit), "name")) if J.t(kit) else "", "boss": boss, "n": 1,
				"ic": _ic(L_UiIcons.ico(nm, 0.0, {"boss": true} if boss else {}))}
			seen[nm] = f
			row.append(f)
		waves.append(row)
	if riv:
		waves.append([{"name": J.s(J.g(L_GameRivalTrials.rv(), "name")), "kit": "", "boss": true, "n": 1, "ic": _ic(L_UiIcons.ico(L_GameRivalTrials.RIVAL_KIND, 0.0, {"boss": true}))}])
	var rd := J.s(L_GameSiege2.siegeRoad())
	var roads := []
	if rd != "all":
		for r in J.iter(L_GameSiege2.ROAD_IDS):
			roads.append(_btn("sroad", r, J.s(J.g(J.gi(L_GameSiege2.ROADS, r), "name")), true, J.s(r) == rd))
	return {"k": "siege", "tier": int(J.n(t)), "title": tx("The Purge") if purge else tx("Tier " + J.s(t) + ": " + J.s(J.g(J.gi(L_GameSiege2.STIERS, J.n(t) - 1.0), "name"))),
		"purge": purge, "waves": waves, "road": tx(J.g(J.gi(L_GameSiege2.ROADS, rd), "desc")), "all": rd == "all", "roads": roads}

const ROAD_LINE := {"north": "One more foe in every wave.", "river": "Fewer foes, but every one an elite.", "grave": "The Ossuary raises two at each wave.", "all": "From every road: one more foe in every wave."}

static func siege_night() -> String:   # R118: the night of a siege: who comes, by which road, what is guarded and who stands on the wall
	var g = L_GamePhasesTown.sg()
	var plan := siege_plan()
	var t = L_GameSiege2.siegeTier()
	var o := {"k": "siegen", "title": tx("Siege"), "tier": plan.title, "go": _btn("siegego", null, "Man the walls", true), "waves": plan.waves, "road": tx(ROAD_LINE.get(J.s(L_GameSiege2.siegeRoad()), "")), "roads": []}
	o["tip"] = "\n".join(PackedStringArray([tx("The living are at the walls"), tx(J.g(J.gi(L_GameSiege2.STIERS, J.n(t) - 1.0), "rule")),
		tx(J.s(L_GameSiege2.siegeRooms(t)) + " waves") + " · " + tx("Lv " + J.s(L_GamePhasesTown.siegeLvl())) + " · " + tx("Like the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, L_GamePhasesTown.siegeGate()), "name"))),
		tx("Between waves you heal as between rooms; nothing can be raised until the last wave falls. On home ground your downed minions never shatter. Fleeing counts as a defeat.")]))
	if plan.all: o["road_tip"] = plan.road
	for b in plan.roads:
		var R = J.gi(L_GameSiege2.ROADS, b.k)
		var pay := J.n(J.g(R, "pay")) - 1.0
		o.roads.append({"a": b.a, "k": b.k, "on": true, "sel": b.primary, "name": b.label, "pay": int(roundf(pay * 100.0)), "tip": b.label + "\n" + tx(J.g(R, "desc"))})
	# what you guard, and the two of the Reserve on the wall
	var dmg := J.s(J.g(g, "dmg")) if J.t(J.g(g, "dmg")) else ""
	o["guard_l"] = tx("Guarded")
	o["guard_tip"] = tx("If the walls fall, the living cannot burn the building you guard; they fire another, or take gold if none is left.")
	o["guards"] = []
	for k in [] if dmg != "" else J.to_array(L_GamePhasesTown.guardable()):
		var lv := J.n(L_GamePhasesTown.blRaw(k))
		var name := tx(J.g(J.gi(L_GamePhasesTown.BUILD, k), "name"))
		o.guards.append({"a": "sguard", "k": J.s(k), "on": true, "sel": J.eq(J.g(g, "guard"), k), "name": name, "lv": int(lv), "ic": _bld_ic(J.s(k), lv), "tip": name + " · " + tx("Level " + J.s(lv))})
	var wall := J.to_array(J.g(g, "wall"))
	o["wall_l"] = tx("On the wall")
	o["wall_tip"] = tx("Up to " + J.s(L_GamePhasesTown.SIEGE_WALL) + " minions from the Reserve fight this siege in your front row, then go back to the Reserve.")
	o["wall_n"] = int(J.n(L_GamePhasesTown.SIEGE_WALL))
	o["none"] = tx("Nobody waits in the Reserve")
	o["pool"] = []
	for m in J.to_array(L_GamePhasesTown.wallPool()):
		var up := wall.has(J.g(m, "uid"))
		o.pool.append({"a": "swall", "k": J.s(J.g(m, "uid")), "on": up or wall.size() < o.wall_n, "sel": up, "lv": int(J.n(J.g(m, "lvl"))), "name": J.s(J.g(m, "nick")),
			"ic": _ic(L_UiIcons.ico(J.g(m, "kind") if J.t(J.g(m, "kind")) else J.g(m, "name"), J.g(m, "rankI"), m)),
			"tip": J.s(J.g(m, "nick")) + " · " + tx("Lv " + J.s(J.g(m, "lvl"))) + " · " + tx(J.g(J.gi(L_GameData.ROLES, J.g(m, "role")), "label"))})
	# the town's help
	var burn = L_GameSiege2.siegeBurnPick(t)
	o["help"] = []
	for p in J.to_array(L_GamePhasesTown.siegePerks()):
		var fire := J.eq(p.k, burn)
		o.help.append({"ic": _bld_ic(J.s(p.k), J.n(L_GamePhasesTown.blRaw(p.k))), "burn": fire, "tip": tx(p.name) + ": " + tx(p.t) + ("\n" + tx("burnt tonight") if fire else "")})
	if dmg != "":
		o.help.append({"ic": _bld_ic(dmg, 0.0), "ruin": true, "tip": tx("The " + J.s(J.g(J.gi(L_GamePhasesTown.BUILD, dmg), "name")) + " still lies in ruins and gives nothing.")})
	o["works"] = []
	for k in J.to_array(L_GameSiege2.WORK_IDS):
		var W = J.gi(L_GameSiege2.WORKS, k)
		var own := J.t(L_GameSiege2.worksOwn(k))
		o.works.append({"g": WORK_SIGN.get(J.s(k), ["rec", "siege"]), "own": own, "tip": tx(J.g(W, "name")) + " · " + tx("built" if own else "not built") + "\n" + tx(J.g(W, "desc"))})
	o["hold"] = tx("Hold: gold, dust, gear")
	o["fall"] = tx("Fall: a building burns")
	o["pay_tip"] = tx("Hold, and the town pays: gold, bone dust and a piece of gear. Fall, and they burn one of your buildings until you repair it.")
	var away := int(J.n(L_GameSkillsMarket.raidN()))
	if away > 0:
		o["away"] = tx(str(away) + " on a raid")
		o["away_tip"] = tx(str(away) + " of your dead marched on a raid tonight and are not on the walls.")
	_lists["siegen"] = o
	return _place("siegen")

static func dread_card() -> Dictionary:   # the town's dread (dreadHTML): its band and effect, the upkeep, the tithe
	var b = L_GameDread.dreadBand()
	var bands := []
	for x in J.iter(L_GameDread.DREAD_BANDS):
		bands.append({"id": J.s(J.g(x, "id")), "name": tx(J.g(x, "name")), "min": J.n(J.g(x, "min"))})
	var o := {"k": "dread", "d": J.m_round(L_GameDread.dreadOf()), "id": J.s(J.g(b, "id")), "name": tx(J.g(b, "name")), "fx": tx(J.g(b, "fx")), "bands": bands,
		"q": tx(L_GameDread.dreadRules())}
	var up = L_GameDread.upkeepAll()
	if J.t(up): o["upkeep"] = tx("Upkeep: " + J.s(up) + " gold a day at dawn.")
	var unpaid = J.g(S(), "unpaid")
	o["unpaid"] = J.t(unpaid) and J.t(J.length_(J.call_static("Object", "keys", [unpaid])))
	if J.eq(J.g(S(), "mode"), "town"):
		o["tithe"] = _btn("tithe", null, "Pay a tithe", J.t(L_GameDread.titheReady()), false, "Pay the Old Shrine " + J.s(L_GamePhasesTown.b100(L_GameDread.TITHE_K)) + "% of your gold, once a day: dread -" + J.s(L_GameDread.DREAD_TITHE))
		o["cost"] = J.n(L_GameDread.titheCost())
	return o

# ------------------------------------------------------------------ the valley (R56 part D)
const PLACE_GROUPS := [["town", "gate", "tower"], ["village"], ["grave", "field"], ["shrine"]]
static func _node_look(id) -> Dictionary:   # a place's kind, its gate's rank, whether it is shut
	var n = J.gi(L_GameMap.VALLEY_NODES, id)
	var k := J.s(J.g(n, "k"))
	var o := {"kind": k, "rank": "", "ri": 0, "shut": false}
	if k == "gate":
		var g = J.g(n, "g")
		o["rank"] = J.s(J.gi(L_GameData.RANKS, g))
		o["ri"] = int(J.n(g))
		o["shut"] = J.t(L_GameAbbey.gateLocked(g))
	return o

static func places_place(known, sel) -> Variant:   # the known places, grouped by kind, each a tile with its road's steps
	var groups := []
	var used := {}
	var heads := ["Town, gates and the Tower", "Villages", "Graveyards and battlefields", "Shrines", "Other sites"]
	for gi in PLACE_GROUPS.size() + 1:
		var tiles := []
		for id in J.iter(known):
			if used.has(J.s(id)): continue
			var lk := _node_look(id)
			if gi < PLACE_GROUPS.size() and not PLACE_GROUPS[gi].has(lk.kind): continue
			used[J.s(id)] = true
			lk["id"] = J.s(id)
			lk["name"] = tx(L_GameMap.nodeName(id))
			lk["steps"] = int(J.n(L_GameMap.tripSteps(id)))
			lk["far"] = tx(str(lk.steps) + (" step" if lk.steps == 1 else " steps"))
			lk["here"] = J.eq(id, L_GameMap.mapPos())
			lk["sel"] = J.eq(id, sel)
			lk["tip"] = tx(J.gi(L_UiMap.KIND_NAME, lk.kind))
			if lk.kind == "grave" or lk.kind == "field" or J.t(L_GameRoads.isSite(id)):   # something to do there now
				lk["ready"] = J.t(L_GameMap.siteReady(id))
			tiles.append(lk)
		if not tiles.is_empty(): groups.append({"h": tx(heads[gi]), "tiles": tiles})
	_lists["places"] = {"k": "places", "groups": groups, "l": {"y": tx("Ready"), "n": tx("Resting")}}
	return _place("places")

static func vcard_place(id) -> Variant:   # a known place's card: its glyph, name and kind drawn, the rest from the page
	if _in_vcard: return null
	var nd = J.gi(L_GameMap.VALLEY_NODES, id)
	if J.eq(J.g(nd, "k"), "gate"):   # B1: a gate on the map is the same panel as on the Gates page
		var g := int(J.n(J.g(nd, "g")))
		return gate_panel(g) + ("<div class=\"btns\"><button class=\"btn small\" data-a=\"gsub\" data-k=\"rift\">The Rift lies under it</button></div>" if g == 5 and J.t(L_GameSkillsMarket.riftOpen()) else "")
	return _place("vcard:" + J.s(id))

static func vcard(id: String) -> Dictionary:
	_in_vcard = true
	var html := J.s(L_UiMap.nodeCardHTML(id))
	_in_vcard = false
	var o := _node_look(id)
	var body := []
	var first_sub := true
	for x in _inner(_tree(html), "v-card"):
		if x is Dictionary and J.s(x.get("t", "")) == "h": continue
		if first_sub and x is Dictionary and J.s(x.get("t", "")) == "p":
			first_sub = false
			o["sub"] = J.s(x.get("text", ""))
			continue
		body.append(x)
	o["k"] = "vcard"
	o["id"] = id
	o["name"] = tx(L_GameMap.nodeName(id))
	o["body"] = body
	return o

# ------------------------------------------------------------------ the Ledger (R57 part A)

# ------------------------------------------------------------------ after a fight (R58 part A)
const SG_COL := {"hp": "#b8483a", "atk": "#b9b0a0", "crit": "#d9a24c", "siph": "#a9c98a", "raise": "#8fbf72", "mana": "#6f9fe0", "regen": "#6f9fe0", "strength": "#c4825a", "will": "#e08a3c"}   # page_css.gd's

# one number: its sign, how much, and against what it would take the place of (was; null: nothing to hold it against)
static func _stat(k: String, v, was = null, name := "", unit := "") -> Dictionary:
	return {"ic": {"k": L_PageReader._glyph(k, SG_COL.get(k, "#d6ccb2"))}, "n": int(J.n(v)), "d": 0 if was == null else int(J.n(v) - J.n(was)), "u": unit, "tip": name}

static func _fighter(m, was = null) -> Array:   # a minion's attack and health
	return [_stat("atk", J.g(m, "atk"), null if was == null else J.g(was, "atk"), L_UiSigns.word("attack")), _stat("hp", J.g(m, "maxHp"), null if was == null else J.g(was, "maxHp"), L_UiSigns.word("health"))]

## The minion body c would rise as, as far as that is sure: tryRaise's own steps (game_runs.gd) without its dice. A trait
## still to be drawn is left out, so what rises is this or a little better. It changes nothing: m is nobody's yet.
static func risen(c) -> Dictionary:
	var cond = J.gi(L_GameGateRules.CORPSE_CONDS, J.g(c, "cd")) if J.t(J.g(c, "cd")) else null
	var t = L_GameNemesis.nemTrait(c)
	if not J.t(t) and J.t(cond): t = J.g(cond, "trait")
	var m := {"uid": -1.0, "eq": null, "name": J.g(c, "name"), "kind": J.g(c, "base"), "role": J.g(c, "role"), "rankI": J.g(c, "rankI"), "lvl": J.g(c, "lvl"), "xp": 0.0,
		"boss": J.g(c, "boss"), "elite": J.g(c, "elite"), "hf": J.g(c, "hf"), "af": J.g(c, "af"), "tw": J.g(c, "tw"), "recl": J.g(c, "recl"),
		"hp": 1.0, "maxHp": null, "atk": 0.0, "stage": 2.0 if J.t(J.g(c, "st2")) else 0.0, "traits": [t] if J.t(t) else []}
	if J.t(L_GameData.hasFlag("bindsouls")): m.lvl = L_GamePlayer.lvlUp(m.lvl, 2.0)
	if J.t(L_GameFaithStory.hasMod("mastery", "a")): m.lvl = L_GamePlayer.lvlUp(m.lvl, L_GameFaithStory.GRAVECALLER)
	var ml = L_GameData.masteryLv(J.g(c, "base"))
	if J.t(ml): m.lvl = L_GamePlayer.lvlUp(m.lvl, ml)
	var aff := J.to_array(J.g(c, "aff")) if J.t(J.g(c, "aff")) else []
	if aff.size() == 1: m.traits.append(J.g(J.gi(L_GamePhasesTown.AFFIX, aff[0]), "trait"))
	var ct = J.g(L_GameData.S.get("asc"), "ct") if J.t(L_GameData.S.get("asc")) else null
	if J.t(ct) and J.t(J.gi(L_GameSkillsMarket.TRAITS, ct)) and not m.traits.has(ct): m.traits.append(ct)
	if J.t(L_GameLines.LINES_ON):
		var k = L_GameLines.lineKind(m)
		var n := J.n(L_GameLines.lineN(k))
		if n > 0.0: n = minf(J.n(L_GameLines.LINE_CAP), n + J.n(L_GameWx.wxK("lines", "step", 0.0)))
		if n > 0.0: m["lin"] = n
		if n >= J.n(L_GameLines.LINE_LV_AT): m.lvl = L_GamePlayer.lvlUp(m.lvl, 1.0)
	L_GamePlayer.syncMinion(m)
	return m

# what a body brings with it: how it died, the trait it surely has or one of those it may keep: [{n, up, tip}]
static func _brings(c) -> Array:
	var out := []
	var tr := func(t) -> String: return tx(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name"))
	var does := func(t) -> String: return tx(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "desc"))
	var K = J.gi(L_GameGateRules.CORPSE_CONDS, J.g(c, "cd")) if J.t(J.g(c, "cd")) else null
	if J.t(K):
		var up := J.n(J.g(K, "raise"))
		out.append({"n": tx(J.g(K, "name")), "pc": int(up), "up": int(signf(up)), "tip": tx(J.g(K, "when"))})
	if J.t(J.g(c, "free")): out.append({"n": tx("Straggler: free, +" + J.s(L_GameGateRules.STRAGGLER_BONUS) + "%"), "up": 1, "tip": ""})
	if J.t(J.g(c, "armed")): out.append({"n": tx("Armed"), "up": 1, "tip": L_UiSigns.word("armed")})
	var t = L_GameNemesis.nemTrait(c)
	if not J.t(t) and J.t(K): t = J.g(K, "trait")
	if J.t(t) and J.t(K) and tr.call(t) == out[0].n: out[0].merge({"tip": out[0].tip + " " + does.call(t), "say": does.call(t)}, true)   # named alike: once is enough
	elif J.t(t): out.append({"n": tr.call(t), "up": 0, "trait": true, "tip": does.call(t), "say": does.call(t)})
	var aff := J.to_array(J.g(c, "aff")).map(func(a): return J.g(J.gi(L_GamePhasesTown.AFFIX, a), "trait")) if J.t(J.g(c, "aff")) else []
	if not aff.is_empty():
		var each: String = does.call(aff[0]) if aff.size() == 1 else "\n".join(aff.map(func(a): return tr.call(a) + ": " + does.call(a)))   # alone, its name stands before it already
		out.append({"n": " / ".join(aff.map(tr)), "up": 0, "trait": true, "tip": (tx("A raised elite keeps one of these as a trait") + "\n" if aff.size() > 1 else "") + each, "say": each})
	return out

static func corpse_wrap(c, html, ch, cost) -> Variant:
	var tree := _tree(J.s(html))
	var head := {}
	var lines := []
	var acts := []
	for top in tree:
		if not (top is Dictionary): continue
		for x in top.get("kids", []):
			if not (x is Dictionary): continue
			if J.s(x.get("cls", "")) == "u-head":
				for y in x.get("kids", []):
					if y is Dictionary and y.has("icon"): head["ic"] = {"k": J.s(y.icon.get("k", "")), "rank": J.s(y.icon.get("rank", "")), "tier": J.s(y.icon.get("tier", ""))}
				var idk := _inner([x], "u-id")
				for j in idk.size():
					if j >= 2: lines.append(idk[j])
			else:
				var bs := _btns([x])
				if bs.is_empty(): acts.append(x)
				else: acts.append_array(bs)
	var key := "corpse:" + str(active.size())
	var mu = J.g(c, "mu")
	var m = L_GamePhasesTown.findMinion(mu) if mu != null else null
	var m1 := {} if J.t(J.g(c, "tried")) else risen(c)
	var full := J.ge(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots())
	_lists[key] = {"k": "corpse", "lv": int(J.n(J.g(m1, "lvl"))), "stats": [] if m1.is_empty() else _fighter(m1, L_GameRuns.weakest() if full else null),
		"brings": [] if m1.is_empty() else _brings(c), "salt": int(J.n(L_GameRuns.saltChance(c))), "rc": J.s(J.g(c, "role")), "l_lv": tx("Lv"),
		"many": J.to_array(J.g(J.g(S(), "run"), "corpses")).filter(func(x): return not J.t(J.g(x, "tried"))).size() > 2, "ic": head.get("ic", {}), "name": tx(J.g(c, "name")), "rank": J.s(J.gi(L_GameData.RANKS, J.g(c, "rankI"))),
		"ri": int(J.n(J.g(c, "rankI"))), "role": tx(J.g(J.gi(L_GameData.ROLES, J.g(c, "role")), "label")), "elite": J.t(J.g(c, "elite")),
		"boss": J.t(J.g(c, "boss")), "armed": J.t(J.g(c, "armed")), "tried": J.t(J.g(c, "tried")), "result": J.s(J.g(c, "result")) if J.g(c, "result") != null else "",
		"ch": J.n(ch), "cost": J.n(cost), "why": tx(L_GameRuns.raise_why(c, J.g(S(), "run"))), "lines": lines, "acts": acts,
		"fallen": {"key": key if mu == null else "m" + J.s(mu), "id": J.s(J.g(c, "id")), "kind": J.s(J.g(c, "base")), "mat": L_UiIcons.matOf(J.g(c, "base")), "role": J.s(J.g(c, "role")), "elite": J.t(J.g(c, "elite")), "boss": J.t(J.g(c, "boss")),   # R93: for its 3D body
			# R117: once raised, key is the fighter's own on the field, mu the same ("" before). res: it went to the Reserve;
			# val: how good a body it is, the order Raise the best tries them in
			"mu": "" if mu == null else "m" + J.s(mu), "first": J.t(J.g(c, "first")), "stage": J.n(J.g(m, "stage")) if J.t(m) else 0.0,
			"cd": J.s(J.g(c, "cd")) if J.t(J.g(c, "cd")) else "", "res": J.t(J.g(c, "res")), "val": J.n(L_GameRuns.bodyValue(c))},
		"l_elite": tx("Elite"), "l_boss": tx("Boss"), "l_armed": tx("Armed"), "l_chance": tx("raise chance"), "l_raise": tx("Raise")}
	return _place(key)

# the next room's doors (doorsHTML): each a card with its name, key, effect and what waits behind it
static func doors_place() -> Variant:
	var r = J.g(S(), "run")
	var di = J.g(r, "di")
	var doors := []
	var i := 0
	for k in J.iter(J.g(r, "doors")):
		i += 1
		var D_ = J.gi(L_GameGateRules.DOORS, k)
		var o := {"k": J.s(k), "key": i, "name": tx(J.g(D_, "name")), "s": tx(J.g(D_, "s")) if J.t(J.g(D_, "s")) else "",
			"desc": tx(J.g(D_, "desc")), "foes": [], "boss": {}}
		if J.s(k) == "boss":
			var b = L_GameGateRules.doorBoss(di)
			if J.t(b): o["boss"] = {"name": tx(J.g(b, "name")), "tip": tx(J.g(b, "tip")), "ic": _ic(L_UiIcons.ico(J.g(b, "name"), di, {"boss": true}))}
		else:
			var sight = 2.0 if J.s(k) == "nem" else L_GameGateRules.doorSight(di)
			var L_ = J.gi(J.g(r, "pre"), k) if J.t(J.g(r, "pre")) else null
			if J.t(sight) and J.t(L_):
				for e in J.iter(L_):
					var af := []
					for a in (J.iter(J.g(e, "aff")) if J.t(J.g(e, "aff")) else []): af.append(tx(J.g(J.gi(L_GamePhasesTown.AFFIX, a), "name")))
					if J.t(L_GameKits.kitOf(e)) and J.ge(L_GameGateRules.knowLv(e), 1.0): af.append(tx(J.g(J.gi(L_GameKits.KITS, L_GameKits.kitOf(e)), "name")))
					o.foes.append({"name": tx(J.g(e, "name")), "role": tx(J.g(J.gi(L_GameData.ROLES, J.g(e, "role")), "label")), "elite": J.t(J.g(e, "elite")), "aff": af,
						"ic": _ic(L_UiIcons.ico(J.g(e, "base") if J.t(J.g(e, "base")) else J.g(e, "name"), J.g(e, "rankI") if J.t(J.g(e, "rankI")) else di, e)),
						"row": tx("Front row" if J.eq(L_GameGateRules.rowOf(e), "f") else "Back row") if J.gt(sight, 1.0) else "",
						"lvl": int(J.n(J.g(e, "lvl"))) if J.gt(sight, 1.0) else 0})
		doors.append(o)
	var full: bool = L_GamePacing.learning() and J.mc_includes(J.g(r, "doors"), "boss")   # breath(): the first boss, always the only door, is met rested
	_lists["doors"] = {"k": "doors", "doors": doors, "l_behind": tx("Behind it"), "l_lv": tx("Lv"), "leave": _btn("town", null, "Leave with spoils", true, false),
		"rest": [_stat("hp", 100.0 if full else J.m_round(J.n(L_GameData.DIFF.get("heal")) * 100.0), null, L_UiSigns.word("rest_hp"), "%"), _stat("mana", 100.0 if full else J.m_round(J.n(L_GameData.DIFF.get("mana")) * 100.0), null, L_UiSigns.word("rest_mp"), "%")], "l_next": tx("Next room"),
		"way": tx("You meet the boss rested") if full else tx("Next room · heal " + J.s(J.m_round(J.n(L_GameData.DIFF.get("heal")) * 100.0)) + "%, mana +" + J.s(J.m_round(J.n(L_GameData.DIFF.get("mana")) * 100.0)) + "% · keys 1–" + str(doors.size()))}
	return _place("doors")

# ------------------------------------------------------------------ the fight's command bar (R58 B)
# state()'s battle buttons, sorted into groups and given what a tile draws: a glyph, its mana cost or gain, its
# cooldown, the elder's face, the flask's count, whether it answers the charging foe, and its key: the keys the tips,
# the Codex and the skills page name (1 to 3 the blows, 4 to 9 the skills, R the ultimate, Q W E T the drinks, Z X C V
# the orders, G guard, T the signature; an elder or a rally takes a number no skill uses). Flee has none, so no slip of a finger leaves the gate.
const _CB_LETTERS := ["A", "S", "D", "F", "H", "J", "K", "B", "N", "M", "Y", "U", "O", "P", "0"]   # not L (the fight log), nor I (two letters in Turkish)
static func cmdbar(btns) -> Dictionary:
	var r = J.g(S(), "run")
	var ans: Array = J.to_array(L_UiScreens.chargeAns())
	var groups := {"act": [], "sk": [], "ma": [], "cmd": [], "pot": []}
	var skills: Array = J.to_array(L_GameSkillsMarket.activeSkills()).map(func(s): return J.s(J.g(s, "id")))
	var orders := {}
	for o in L_UiScreens.ORDER_KEYS:
		orders[J.s(L_UiScreens.ORDER_KEYS[o])] = J.s(o).to_upper()
	var used_keys := {}
	var tail := L_PageReader._re("\\s*[+]?\\d+$")
	for b in J.iter(btns):
		var a := J.s(J.g(b, "a"))
		var k := J.s(J.g(b, "k")) if J.g(b, "k") != null else ""
		if a in ["asort", "view", "mdet", "mtab", "renameo", "rename", "renamex", "keys", "lostv", "settings", "spell"]: continue
		var on := J.t(J.g(b, "on"))
		var lab := J.s(J.g(b, "label"))
		var t := {"a": a, "k": J.g(b, "k"), "on": on, "tip": J.s(J.g(b, "tip")), "key": "", "name": tail.sub(lab, ""), "g": "dot", "cost": 0, "gain": 0, "cd": 0, "ans": false}
		var g := "act"
		var id := k
		if a == "act" and k == "strike":
			t.name = tx("Strike"); t.g = "strike"; t.gain = 3; t.key = "1"
			if t.tip == "": t.tip = tx("Hits your target for about %d and gives mana back." % int(J.n(L_GamePlayer.pAtk())))
		elif a == "act" and k == "siphon":
			t.name = tx("Soul Siphon"); t.g = "siphon"; t.cost = int(J.n(L_GameFaithStory.siphonCost())); t.key = "2"
			if t.tip == "": t.tip = tx("Hits your target for about %d, heals you by what it drains and gives a Soul." % int(J.n(L_GamePlayer.pSiph())))
		elif a == "act" and k == "ward":
			t.name = tx("Bone Ward"); t.g = "ward"; t.cost = 6; t.key = "3"
			if t.tip == "": t.tip = tx("Bone armor that soaks the next %d damage you take." % int(J.n(L_GamePlayer.pWard())))
		elif a == "act" and k == "guard":
			t.name = tx(J.g(L_GameFaithStory.GUARD, "name")); t.g = "guard"; t.key = "G"
		elif a == "act" and k == "ult":
			var U = J.gi(L_GamePhasesTown.ULTS, J.g(J.g(S(), "player"), "ult"))
			t.name = tx(J.g(U, "name")); t.g = "ult"; t.key = "R"
			t["souls"] = int(J.n(J.bor(J.g(r, "souls"), 0.0))); t["of"] = int(J.n(L_GameAsc.ultCost()))
		elif a == "flee":
			t.g = "flee"; t["warn"] = true
			if t.tip == "": t.tip = tx("Leave the gate alive. This room's spoils stay behind.")
		elif a == "psdoor":
			t.g = "soul"
		elif a == "act" and k == "apo":
			t.g = "apo"
		elif a == "sgn":
			t.g = "sgn"; t.key = "T"
			var m := L_PageReader._re("(\\d+)$").search(lab)
			if m != null: t.cost = int(m.get_string(1))
		elif a == "act" and k.begins_with("sk:"):
			g = "sk"; id = k.substr(3)
			var s = J.gi(L_GameSkillsMarket.SKILL, id)
			t.name = tx(J.g(s, "name")); t.g = id
			t.cost = int(J.n(L_GameFaithStory.skCost(s))); t.cd = int(J.n(L_GameSkillsMarket.skCd(id)))
			var at := skills.find(id)
			if at >= 0 and at < 6: t.key = str(at + 4)
		elif a == "act" and k.begins_with("ma:"):
			g = "ma"
			var uid := k.substr(3)
			for m in J.iter(J.g(S(), "army")):
				if J.s(J.g(m, "uid")) == uid:
					t.name = tx(J.g(J.gi(L_GameArmy.ACTIVES, J.g(m, "role")), "name"))
					t["nick"] = J.s(J.g(m, "nick"))
					t["ic"] = _ic(L_UiIcons.ico(J.g(m, "kind") if J.t(J.g(m, "kind")) else J.g(m, "name"), J.g(m, "rankI"), m))
					t["hp"] = clampf(J.n(J.g(m, "hp")) / maxf(1.0, J.n(J.g(m, "maxHp"))), 0.0, 1.0)
					var used = J.gi(J.g(r, "maU") if J.t(J.g(r, "maU")) else {}, J.g(m, "uid"))
					t["left"] = int(J.n(L_GameArmy.maUses(m)) - J.n(used if J.t(used) else 0.0))
					t.g = "ma_" + J.s(J.g(m, "role"))
					break
		elif a == "cmd":
			g = "cmd"
			t.name = tx(J.g(J.gi(L_GameFaithStory.CMDS, k), "name")); t.g = "cmd_" + k; t.key = orders.get(k, "")
			var hint := lab.substr(t.name.length()).strip_edges() if lab.begins_with(t.name) else ""
			if hint != "": t["sub"] = hint
		elif a == "rally":
			g = "cmd"; t.g = "rally_" + k
		elif a == "act" and k.begins_with("pot:"):
			g = "pot"; id = k.substr(4)
			t.name = tx(J.g(L_GameBrew.drinkDef(id), "name")); t.g = "pot_" + id
			t["count"] = int(J.n(J.gi(J.g(S(), "belt"), id)))
			t.key = J.s(J.g(L_GameBrew.drinkDef(id), "key")).to_upper() if J.t(J.g(L_GameBrew.drinkDef(id), "key")) else ""
		if used_keys.has(t.key): t.key = ""   # the signature and one draught share T: the signature, first on the bar, has it
		elif t.key != "": used_keys[t.key] = true
		t.ans = on and (ans.has(id) or ans.has(k))
		groups[g].append(t)
	var spare := range(4, 10).map(func(i): return str(i)).filter(func(i): return not used_keys.has(i))
	spare.append_array(_CB_LETTERS.filter(func(i): return not used_keys.has(i)))   # B7: and then the free letters, so a full bar has a key on every tile
	for g in ["sk", "ma", "cmd", "act", "pot"]:   # the numbers no skill took go to what has no key of its own (elders, rallies)
		for t in groups[g]:
			if t.key == "" and t.g != "flee" and not spare.is_empty(): t.key = spare.pop_front()
	var out := []
	var names := {"act": "Actions", "sk": "Skills", "ma": "Elder actives", "cmd": "Orders", "pot": "Potions"}
	for g in ["act", "sk", "ma", "cmd", "pot"]:
		if not groups[g].is_empty(): out.append({"t": tx(names[g]), "g": g, "tiles": groups[g]})
	return {"k": "cmdbar", "groups": out}

# ------------------------------------------------------------------ the Records page (R59)
# recordsHTML's rows, gathered per group into one screen of plaques: a drawn sign, the record's name, its value big,
# when it was set small. The first row of a group places the screen; the others join it and leave no HTML.
static var _rec_keys := {}
const _REC_GLYPH := {"Deepest Tower floor": "tower", "Ascension": "asc", "Rewritten gates cleared": "rewrite", "Endings": "ending",
	"Biggest single hit": "hit", "Most foes slain in one run": "slain", "Most gold from one run": "gold", "Souls spent on ultimates": "souls",
	"Sieges fought / held": "siege", "Highest level": "level", "Longest win streak": "streak",
	"Most damage taken and survived in one run": "survive", "Highest minion level": "minion", "Most traits on a fused minion": "traits",
	"Most gold held at once": "hoard"}
static func rec_reset() -> void:
	_rec_keys = {}

static func rec_row(t, v) -> Variant:   # null: the web row
	var title := J.s(t)
	var grp := "main"
	var o := {"g": J.s(_REC_GLYPH.get(title, "dot"))}
	var gi := -1
	var i := 0
	for D_ in J.iter(L_GameData.DUNGEONS):
		if J.s(J.g(D_, "name")) == title: gi = i
		i += 1
	if title.begins_with("Hell Tower, ") or title.begins_with("The Rift"):
		grp = "climb"; o.g = "tower" if title.begins_with("Hell") else "rift"
	elif gi >= 0:
		grp = "fast"; o.g = "gate"; o["rank"] = J.s(J.gi(L_GameData.RANKS, float(gi))); o["ri"] = gi
	elif title.contains("sec-k"):
		grp = "sec"; o.g = "skull"
	o["t"] = tx(title.replace("&#9760;", ""))
	var lines := []
	for part in J.s(v).split("<br>"):
		var m := L_PageReader._re("<b>(.*?)</b>").search(part)
		var big := tx(m.get_string(1)) if m != null else ""
		var rest := part.substr(m.get_end()) if m != null else part
		var tail := tx(rest).strip_edges()
		if tail.begins_with("·"): tail = tail.substr(1).strip_edges()
		if big == "" and tail != "" and m == null and not part.contains("class=\"dim\""):
			big = tail; tail = ""
		lines.append({"big": big, "tail": tail})
	o["lines"] = lines
	o["none"] = lines.size() == 1 and lines[0].big == ""
	if _rec_keys.has(grp):
		_lists[_rec_keys[grp]].recs.append(o)
		return ""
	var key := "rec:" + grp
	_rec_keys[grp] = key
	_lists[key] = {"k": "recs", "grp": grp, "recs": [o]}
	return _place(key)

# ------------------------------------------------------------------ the Memorial (R59 B)
# memorialHTML's rows: each name under a drawn headstone, its carved tiers as notches, the face set in the stone;
# the row's own lines and buttons below the name.
static func mem_wrap(e, _i, html) -> Variant:
	var tree := _tree(J.s(html))
	var lines := []
	var idk := _inner(tree, "mem-t")
	for j in idk.size():
		if j >= 1: lines.append(idk[j])
	var key := "mem:" + str(active.size())
	_lists[key] = {"k": "mem", "ic": _ic(html), "nick": J.s(J.g(e, "nick")),
		"name": tx(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName({"name": J.g(e, "name"), "stage": J.g(e, "st")}))),
		"rank": J.s(J.gi(L_GameData.RANKS, J.g(e, "rk"))), "ri": int(J.n(J.g(e, "rk"))), "hs": L_ScreensLedger._i(J.g(e, "hs")),
		"top": int(J.n(L_GamePhasesTown.HEAD_TOP)), "maus": J.t(J.g(e, "maus")), "boss": J.t(J.g(e, "boss")),
		"lines": lines, "acts": _btns(tree)}
	return _place(key)

# ------------------------------------------------------------------ History's runs (R59 C)
# histHTML's table of the last runs, as cards: where the run went (a sign: the gate's rank letter, the tower, the
# rift, the walls), how it ended, its boss, its tags, and its numbers as small drawn stats; the details fold below.
static func runs_place(H, wh, RES) -> Variant:
	var runs := []
	var i := 0
	var whs: Array = J.to_array(wh)
	for x in J.iter(H):
		var res := J.s(J.g(x, "res"))
		var o := {"day": int(J.n(J.g(x, "d"))), "where": tx(whs[i] if i < whs.size() else ""), "res": res,
			"resl": tx("Held" if (J.t(J.g(x, "siege")) and res == "cleared") else (J.gi(RES, res) if J.t(J.gi(RES, res)) else res)),
			"tags": [], "sec": tx(J.g(x, "sec")) if J.t(J.g(x, "sec")) else "", "boss": "", "bs": false,
			"n": [["turns", _n0(J.g(x, "tt"))], ["rooms", _n0(J.g(x, "rooms"))], ["kills", _n0(J.g(x, "kills"))], ["xp", _n0(J.g(x, "xp"))],
				["gold", _n0(J.g(x, "gold"))], ["gear", _n0(J.g(x, "items"))], ["raised", _n0(J.g(x, "raised"))]]}
		var g = J.g(x, "g")
		if J.t(J.g(x, "siege")): o["sign"] = "siege"
		elif J.t(J.g(x, "rift")): o["sign"] = "rift"
		elif J.lt(g, 0.0): o["sign"] = "tower"
		else:
			o["sign"] = "gate"; o["rank"] = J.s(J.gi(L_GameData.RANKS, g)); o["ri"] = int(J.n(g))
		for pair in [[L_GameGateRules.MODS, "mod"], [L_GameGateRules.HEAT, "heat"], [L_GameGateRules.OMENS, "om"]]:
			var v = J.g(x, pair[1])
			if J.t(v) and J.t(J.gi(pair[0], v)): o.tags.append(tx(J.g(J.gi(pair[0], v), "name")))
		var bo = J.g(x, "bo")
		if J.t(bo) and not J.t(J.g(x, "sec")):
			o.boss = tx(L_GamePhasesTown.cleanText(J.gi(bo, 0.0))); o.bs = J.t(J.gi(bo, 1.0))
		var det := J.s(L_UiLedger.histDetail(x))
		if det != "": o["det"] = _tree(det)
		runs.append(o)
		i += 1
	var key := "runs"
	_lists[key] = {"k": "runs", "runs": runs, "l": {"turns": tx("Turns"), "rooms": tx("Rooms"), "kills": tx("Kills"), "xp": tx("XP"),
		"gold": tx("Gold"), "gear": tx("Gear"), "raised": tx("Raised"), "day": tx("Day")}}
	return _place(key)

# ------------------------------------------------------------------ the War table's choices (R60 B)
# R68: What next on the rail: the next objective as a banner, each goal a card (its words, where it goes, the button's
# word as the tip); pressing a card is the page's goal button.
static func goals_place(g, n) -> String:
	var L_ := []
	for x in J.to_array(g):
		L_.append({"t": tx(J.g(x, "t")), "b": tx(J.g(x, "b")), "k": J.s(J.g(x, "k"))})
	if not L_.any(func(x): return x.k in ["||quest", "||bounty"]) and not board_goal().is_empty(): L_.append(board_goal())   # B7
	var o := {"k": "goals", "goals": L_}
	if n != null and J.t(n):
		o["next"] = {"t": tx(J.g(n, "t")), "b": tx(J.g(n, "b")), "k": J.s(J.g(n, "k")), "h": tx("Next objective")}
	_lists["goals"] = o
	return _place("goals")

static func status_place(o: Dictionary) -> String:   # R68: the Status window's head and stats (ui_panels.statusHTML)
	o["k"] = "status"
	_lists["status"] = o
	return _place("status")

static func corr_place(o: Dictionary) -> String:   # R68: the phylactery strip's corruption row (ui_hero.phylHTML)
	o["k"] = "corr"
	_lists["corr"] = o
	return _place("corr")

# R69: the notices over the page (ui_panels.notesHTML): each a card with its kind's sign, its words as the page lays them out
static func notes_place(ns, acts: String) -> String:
	var L_ := []
	for n in J.to_array(ns):
		L_.append({"c": J.s(J.g(n, "c")), "body": _tree("<p>" + J.s(J.g(n, "m")) + "</p>")})
	_lists["notes"] = {"k": "notes", "notes": L_, "acts": _btns(_tree("<div>" + acts + "</div>"))}
	return _place("notes")

static func prep_place(kind: String, name: String, ts: Array) -> String:   # R69: a run prep row (ui_valley)
	var key := "prep:" + kind
	_lists[key] = {"k": "prep", "kind": kind, "name": name, "tiles": ts}
	return _place(key)

# R67: the home tabs (The Valley, The Army, ...) and the open home's sub-tabs as drawn emblems; the buttons as the page
# made them (label, selected, key), the "?" keys button kept at the end.
static func homes(kind: String, html) -> Variant:
	var tabs := []
	for b in _btns(_tree(J.s(html))):
		var lab := J.s(b.get("label", "")).strip_edges()
		tabs.append({"a": J.s(b.get("a")), "k": b.get("k"), "label": lab, "sel": b.get("sel", false), "on": b.get("on", true), "tip": J.s(b.get("tip", ""))})
	if tabs.is_empty(): return html
	_lists[kind] = {"k": "homes", "kind": kind, "tabs": tabs}
	return _place(kind)

# ------------------------------------------------------------------ The grave garden (R62 B)
# a planted body: its face, a mound that sprouts as the days pass, the days to the level, the stage and the rot,
# the fertilisers as small signed tiles, the raise button
static func gdn_wrap(p, i, G_, head, sub, html) -> Variant:
	var c = J.g(p, "c")
	var _f = J.g(p, "f") if J.t(J.g(p, "f")) else {}
	var key := "gdn:" + str(int(J.n(i)))
	_lists[key] = {"k": "gdn", "ic": _ic(L_UiIcons.ico(J.g(c, "base") if J.t(J.g(c, "base")) else J.g(c, "name"), J.g(c, "rankI"), c)), "head": _tree("<span>" + J.s(head) + "</span>"),
		"sub": _tree("<span class=\"u-sub\">" + J.s(sub) + "</span>"), "d": J.n(J.g(G_, "d")), "rot": J.t(J.g(G_, "rot")),
		"rotAt": J.n(L_GameGarden.gRotAt(p)), "st": int(J.n(J.g(G_, "st"))), "acts": _btns(_tree(J.s(html)))}
	return _place(key)

# ------------------------------------------------------------------ The Bone Workshop (R62 B)
const _WS_CORE := ["co", "c2"]
static func _ws_part(s: String, v) -> Dictionary:   # a slot and what fills it: a kind's face, or a core's sign
	var o := {"s": s, "slot": tx(J.gi(L_GameWorkshop.CONS_SLOT_NAME, s))}
	if v == null or not J.t(v): return o
	if _WS_CORE.has(s):
		o["core"] = true
		o["name"] = tx(L_GameWorkshop.coreName(v))
	else:
		o["ic"] = _ic(L_UiIcons.ico(v))
		o["name"] = tx(v)
	return o

# a construct: its face, its name, every part as a small face (cores as a drawn heart), repair or replace
static func cons_wrap(m, html) -> Variant:
	var C = J.g(m, "cons")
	var parts := []
	for s in ["fr", "ar", "hd", "h2", "co", "c2", "pl", "wg", "cr"]:
		var v = J.gi(C, s)
		if J.t(v): parts.append(_ws_part(s, v))
	var key := "cons:" + J.s(J.g(m, "uid"))
	_lists[key] = {"k": "cons", "ic": _ic(L_UiIcons.ico(J.g(m, "kind"), J.g(m, "rankI"), m)), "broken": J.g(m, "broken") != null,
		"head": _tree("<span>" + J.s(J.g(m, "nick")) + " &middot; " + J.s(J.g(m, "name")) + " &middot; Lv " + J.s(J.g(m, "lvl")) + "</span>"),
		"parts": parts, "acts": _btns(_tree(J.s(html)))}
	return _place(key)

# the workbench's slots as tiles: a filled slot shows its part's face, an empty one its drawn sign
static func ws_slots(shown, W, rep, html) -> Variant:
	var bs := _btns(_tree(J.s(html)))
	var L_: Array = J.to_array(shown)
	var tiles := []
	for j in bs.size():
		var b: Dictionary = bs[j]
		var t := {"a": J.s(b.get("a")), "k": b.get("k"), "label": J.s(b.get("label")), "on": b.get("on", true), "tip": J.s(b.get("tip", "")), "sel": false}
		if j < L_.size():
			var sl := J.s(L_[j])
			var v = (J.gi(J.g(rep, "cons"), sl) if J.t(rep) else J.gi(W, sl))
			var pt := _ws_part(sl, v)
			if pt.has("ic"): t["ic"] = pt.ic
			else: t["g"] = "slot:" + sl
			t["sel"] = J.eq(J.g(W, "s"), sl)
		tiles.append(t)
	if tiles.is_empty(): return html
	_lists["ws:slots"] = {"k": "picks", "kind": "wsslot", "tiles": tiles}
	return _place("ws:slots")

# ------------------------------------------------------------------ The Trial (R63 B)
# this week's Trial: the gate's boss, its name and line, the days left as seven pips, then each room's rule as a drawn door
static func trial_place(p, left, sub, html) -> Variant:
	var D = J.gi(L_GameData.DUNGEONS, J.g(p, "di"))
	var mods := []
	for k in J.to_array(J.g(p, "mods")):
		var M = J.gi(L_GameGateRules.MODS, k)
		mods.append({"k": J.s(k), "name": tx(J.g(M, "name")), "desc": tx(J.g(M, "desc"))})
	_lists["trial"] = {"k": "trial", "ic": _ic(L_UiIcons.ico(J.gi(J.g(D, "boss"), 0.0), 5.0, {"boss": true})), "name": tx(J.g(D, "name")),
		"di": int(J.n(J.g(p, "di"))), "sub": _tree("<span class=\"u-sub\">" + J.s(sub) + "</span>"), "left": int(J.n(left)), "mods": mods,
		"enter": _btn("trial", null, "Enter the Trial · 1 watch", J.t(L_GameRivalTrials.trialReady()))}
	return _place("trial")

static func _rec_mark(o, key: String) -> String:   # " · old rules", in the player's language
	var s := L_GameTurns.rec_note(o, key).trim_prefix(" &middot; ")
	return " · " + tx(s) if s != "" else ""

static func trial_best(wb, ever) -> String:   # your two scores, side by side
	var rows := []
	for x in [["Your best this week", wb], ["Your best ever", ever]]:
		var has := J.t(x[1])
		rows.append({"t": tx(x[0]), "v": J.s(J.g(x[1], "s")) if has else "", "sub": tx("day " + J.s(J.g(x[1], "day"))) + _rec_mark(x[1], "s") if has else tx("not yet")})
	_lists["trialb"] = {"k": "trialb", "rows": rows}
	return _place("trialb")

# ------------------------------------------------------------------ fewer presses (B7)
# What a player would otherwise choose again every day. All of it is what is on show before the press that acts on it.
static func leave_dawn() -> void:   # going to a page puts the Board and the morning report away ("Open the dawn" brings it back)
	J.sk(L_UiIcons.ui, "board", false)
	if not (J.t(L_GameBoard.dawnDue()) or J.t(J.g(L_UiIcons.ui, "dawn"))): return
	J.sk(L_UiIcons.ui, "dawn", 0.0)
	L_GameBoard.dawnSeen()

# The war table's squad: the player's own picks (ui.rsq); until there are any, the last squad sent, those of it at home;
# or else one body from the Reserve for each step no one covers yet, never one of the army.
static func squad_now(c) -> Array:
	var mine = J.g(L_UiIcons.ui, "rsq")
	if not J.t(c): return mine if mine is Array else []
	var free := J.to_array(L_GameSkillsMarket.raidPool()).filter(func(m): return not J.eq(m, c) and not J.t(L_GameSkillsMarket.inOrder(m)))
	if mine is Array and (mine.is_empty() or mine.any(func(u): return free.any(func(m): return J.eq(J.g(m, "uid"), u)))): return mine
	var last = J.g(L_UiIcons.ui, "lsq")
	var out := []
	if last is Array:
		out = last.filter(func(u): return free.any(func(m): return J.eq(J.g(m, "uid"), u)))
	if out.is_empty():
		var bench := free.filter(func(m): return J.t(L_GamePhasesTown.inReserve(m)))
		bench.sort_custom(func(a, b): return J.n(J.g(a, "lvl")) > J.n(J.g(b, "lvl")) if J.n(J.g(a, "lvl")) != J.n(J.g(b, "lvl")) else J.n(J.g(a, "uid")) < J.n(J.g(b, "uid")))
		for roles in [["vanguard"], ["striker", "reaper"], ["mender"]]:
			if J.s(J.g(c, "role")) in roles: continue
			for m in bench:
				if J.s(J.g(m, "role")) in roles:
					out.append(J.g(m, "uid"))
					break
	return out.slice(0, maxi(0, int(J.n(L_GameSkillsMarket.squadMax(c))) - 1))

static func _war_lead() -> Variant:   # the commander on show at the war table
	var cmds := J.to_array(L_GameSkillsMarket.raidPool()).filter(func(m): return J.t(L_GameSkillsMarket.isCommander(m)) and not J.t(L_GameSkillsMarket.inOrder(m)))
	for m in cmds:
		if J.eq(J.g(m, "uid"), J.g(L_UiIcons.ui, "rc")): return m
	return null if cmds.is_empty() else cmds[0]

static func squad_touch() -> void:
	if not (J.g(L_UiIcons.ui, "rsq") is Array): J.sk(L_UiIcons.ui, "rsq", squad_now(_war_lead()))

static func squad_sent(sel) -> void:
	J.sk(L_UiIcons.ui, "lsq", J.to_array(sel).duplicate())
	J.sk(L_UiIcons.ui, "rsq", null)

static func fill_belt(k: String) -> void:   # potions to the belt's limit, or as many as the gold buys
	var n := 0.0
	var paid := 0.0
	while n < 99.0:
		var c := J.n(J.mcall(J.gi(L_GameSkillsMarket.POTIONS, k), "price", []))
		if not J.t(L_GameSkillsMarket.buyPotion(k)): break
		n += 1.0
		paid += c
	J.sk(L_UiIcons.ui, "msg", {"mk": 1.0, "c": "ok", "m": "Bought " + J.num_s(n) + " " + J.s(J.g(J.gi(L_GameSkillsMarket.POTIONS, k), "name")) + " for " + J.num_s(paid) + " gold."} if n > 0.0 else null)

static func _reserve_bodies() -> Array:   # the bodies a full army could still send to the Reserve, best first
	var r = J.g(S(), "run")
	if not J.eq(J.g(S(), "mode"), "raise") or not J.t(r) or J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()) or not J.t(L_GamePhasesTown.reserveRoom()) or J.t(L_GameAbbey.quietLocked()): return []
	var L_ := J.to_array(J.g(r, "corpses")).filter(func(c): return not J.t(J.g(c, "tried")) and not J.t(L_GameRuns.soulBound(c)) and J.n(L_GameRuns.raiseCost(c)) <= J.n(J.g(J.g(S(), "player"), "mana")))
	L_.sort_custom(func(a, b): return J.n(L_GameRuns.bodyValue(a)) > J.n(L_GameRuns.bodyValue(b)))
	return L_

static func raise_reserve_n() -> int:
	return _reserve_bodies().size()

static func raise_reserve() -> void:   # as Raise the best does for the army: salts on bosses and elites
	var P_ = J.g(S(), "player")
	var first := true
	var rose := false
	for c in _reserve_bodies():
		if not J.t(L_GamePhasesTown.reserveRoom()) or (not first and J.t(L_GamePantheon.vowWarn("raise"))): break   # a vow asks again before it is broken
		if J.n(J.g(P_, "mana")) < J.n(L_GameRuns.raiseCost(c)): continue
		first = false
		L_GameRuns.tryRaise(J.g(c, "id"), J.n(J.g(S(), "salts")) > 0.0 and (J.t(J.g(c, "boss")) or J.t(J.g(c, "elite"))), true)
		rose = rose or J.eq(J.g(c, "result"), "raised")
	if rose: L_GamePlayer.refused = null

# the fallen's heading (R118): a full army says so, with whom to let go; the press that raises them all
static func fallen_place(r, full, bench) -> String:
	var open := J.to_array(J.g(r, "corpses")).filter(func(c): return not J.t(J.g(c, "tried"))).size()
	var o := {"k": "fallen", "title": tx("The fallen")}
	if J.t(full) and open > 0:
		o["full"] = tx("Army full") + " " + J.s(L_GameSkillsMarket.armyUsed()) + "/" + J.s(L_GamePlayer.slots())
		o["full_tip"] = tx("Army full · Reserve: " + J.s(J.n(L_GamePhasesTown.reserveMax()) - J.n(J.length_(J.g(S(), "reserve")))) + " free" if J.t(bench) else "Army full · release someone")
		var w = L_GameRuns.weakest()
		if J.t(w):
			var sure := J.eq(J.g(L_UiIcons.ui, "confirm"), J.g(w, "uid"))
			o["weak"] = {"ic": _ic(L_UiIcons.ico(J.g(w, "kind") if J.t(J.g(w, "kind")) else J.g(w, "name"), J.g(w, "rankI"), w)), "name": J.s(J.g(w, "nick")), "rank": J.s(J.gi(L_GameData.RANKS, J.g(w, "rankI"))), "ri": int(J.n(J.g(w, "rankI"))),
				"role": tx(J.g(J.gi(L_GameData.ROLES, J.g(w, "role")), "label")), "rc": J.s(J.g(w, "role")), "lv": int(J.n(J.g(w, "lvl"))), "l_lv": tx("Lv"), "stats": _fighter(w),
				"brings": J.to_array(J.g(w, "traits") if J.t(J.g(w, "traits")) else []).map(func(t): return {"n": tx(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name")), "tip": tx(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "desc"))})}
			o["free"] = _btn("release", J.g(w, "uid"), ("Confirm: release " if sure else "Release ") + J.s(J.g(w, "nick")), true, sure,
				"Release your weakest, " + J.s(J.g(w, "nick")) + " (Lv " + J.s(J.g(w, "lvl")) + " " + J.mc_toLowerCase(J.g(J.gi(L_GameData.ROLES, J.g(w, "role")), "label")) + ")")
	if open > 0 and J.n(J.g(S(), "salts")) > 0.0:
		o["salts"] = int(J.n(J.g(S(), "salts")))
		o["salts_tip"] = tx("Grave Salts")
	var all := raise_reserve_n() >= 2
	if all or open >= 2 and not J.t(full):
		var can := all or L_GameRuns.canRaiseAny()
		o["best"] = _btn("raisebest", null, "Raise all to the Reserve" if all else "Raise the best", can, true,
			"Tries every body, most valuable first; uses salts on bosses and elites" if can else ("The Ledger is quiet" if J.t(L_GameAbbey.quietLocked()) else "Not enough mana"))
	_lists["fallen"] = o
	return _place("fallen")

# something between rooms (eventHTML's card): its sign, its name, its choices; its story on hover
static func event_place(ev, html) -> String:
	var id := J.s(J.g(ev, "id"))
	var box := _inner(_tree(J.s(html)), "event-box")
	var words := PackedStringArray()
	for n in box:
		if n is Dictionary and J.s(n.get("t", "")) == "p": words.append(J.s(n.get("text", "")))
	_lists["event"] = {"k": "event", "name": tx(J.g(J.gi(L_GameGateRules.EVENTS, id), "name")), "tip": "\n".join(words), "btns": _btns(box),
		"g": ["crypt", "room:shrine"] if id.contains("shrine") or id in ["oldgods", "defiled"] else ({"pedlar": ["cb", "pot_hp"], "coffer": ["crypt", "room:treasure"]}.get(id, ["cb", "soul"]))}
	return _place("event")

const SPOIL_SG := {"hpp": "hp", "manap": "mana", "dmgp": "atk", "drp": "dr", "goldp": "", "xpp": "", "studyp": ""}   # a set bonus that borrows a sign, or is said in words
# a piece won in this room, on one line; its button is gold when it is of a higher tier and costs you nothing
static func spoil_place(it) -> String:
	var d = J.gi(L_GameData.ITEM, J.g(it, "id"))
	var cur = J.gi(J.g(S(), "equip"), J.g(d, "slot"))
	var gap := 1.0 if not J.t(cur) else J.n(J.g(d, "tier")) - J.n(J.g(J.gi(L_GameData.ITEM, J.g(cur, "id")), "tier"))
	var ch := L_UiPanels.swap(it)
	var stats := []
	for q in ch.rows:
		var x := _stat(SPOIL_SG.get(q.k, q.k), q.own if J.t(cur) else q.d, null, tx(q.name), q.unit)   # an empty slot: all it gives is the change
		if not SPOIL_SG.has(q.k): x.tip = L_UiSigns.stat(q.k, tx(q.name))
		x.k = q.k
		if SPOIL_SG.get(q.k, q.k) == "": x.word = tx(q.name)
		if J.t(cur): x.d = int(q.d)
		stats.append(x)
	var worse: bool = ch.rows.any(func(q): return q.d < 0.0) or ch.sets.any(func(q): return not q.up)
	var pow_ := ""   # the one thing it does besides its numbers
	if J.t(J.g(d, "flag")): pow_ = J.s(J.gi(L_GameData.FLAGS, J.g(d, "flag")))
	elif J.t(J.g(it, "rb")) and J.t(J.gi(L_GameRift.RB_POW, J.g(J.g(it, "rb"), "p"))): pow_ = J.s(J.g(J.gi(L_GameRift.RB_POW, J.g(J.g(it, "rb"), "p")), "name")) + ": " + J.s(L_GameRift.rbDesc(it))
	elif J.t(J.g(it, "pw")): pow_ = J.s(J.g(J.gi(L_GameForge.HF_POW, J.g(it, "pw")), "name")) + ": " + J.s(J.g(J.gi(L_GameForge.HF_POW, J.g(it, "pw")), "desc"))
	else: pow_ = L_GameMakes.text(d)
	var worn := int(J.n(L_GameGateRules.setCount(J.g(d, "set")))) if not J.t(J.g(d, "uq")) and not J.t(J.g(d, "tower")) else 0
	_items.append({"it": it, "acts": "", "cmp": true, "spoil": {"stats": stats, "sets": ch.sets, "pow": tx(_plain(pow_)) if pow_ != "" else "", "set": " %d/3" % worn if worn > 0 else "", "btn": _btn("equip", J.g(it, "u"), "Swap in" if J.t(cur) else "Equip", true, gap > 0.0 and not worse)}})
	return _place("it" + str(_items.size() - 1))

# The Board (the Ledger's orders, the bounties, the commissions, the villages' favours), which no Godot page drew: opened
# over the page by a goal, the rail's own card or the dawn's Board button; going to a page puts it away.
static func board_toggle() -> void:
	J.sk(L_UiIcons.ui, "board", not J.t(J.g(L_UiIcons.ui, "board")))

static func _plain(html: String) -> String:
	html = L_PageReader._re("<svg[\\s\\S]*?</svg>").sub(html, "", true)
	html = L_PageReader._re("<span class=\"gold-n\">([^<]*)</span>").sub(html, "$1 gold", true)
	html = L_PageReader._re("<[^>]*>").sub(html, "", true)
	for e in [["&middot;", "·"], ["&amp;", "&"], ["&minus;", "-"], ["&#39;", "'"], ["&quot;", "\""]]: html = html.replace(e[0], e[1])
	return html.strip_edges()

static func board_place() -> String:
	if not J.t(J.g(L_UiIcons.ui, "board")) or not J.eq(J.g(S(), "mode"), "town"): return ""
	var rows := []
	if not J.t(L_GameDread.ordersOn()):   # before the orders: the old daily quest
		var q = J.g(S(), "quest")
		var D_ := []
		for x in [["kills", "Defeat foes"], ["rooms", "Clear rooms"], ["clears", "Clear a dungeon"]]:
			var of := J.n(J.g(L_GameData.QUEST, x[0]))
			D_.append(tx(x[1]) + " " + J.num_s(minf(J.n(J.g(q, x[0])), of)) + "/" + J.num_s(of))
		var qb := _btns(_tree(J.s(L_UiPanels.questHTML()))).filter(func(b): return b.get("a") == "claim")
		rows.append({"src": "ledger", "from": tx("The Ledger"), "ask": " · ".join(D_), "n": 0, "of": 0, "pay": "", "due": tx("today"), "state": tx("Claimed.") if J.t(J.g(q, "claimed")) else "", "btns": qb, "tag": ""})
	for c in J.to_array(L_GameBoard.boardList()):
		var src := J.s(J.g(c, "src"))
		var over := J.t(J.g(c, "claimed"))
		var tags := []
		if J.t(J.g(c, "picked")) and not J.t(J.g(c, "done")): tags.append(tx("in hand"))
		if J.t(J.g(c, "bonus")): tags.append(tx("bonus"))
		if J.g(c, "link") != null: tags.append("∞ " + tx(J.g(J.gi(L_GameData.DUNGEONS, J.g(c, "link")), "name")))
		if J.t(J.g(c, "ap")): tags.append(tx("an apprentice works it"))
		rows.append({"src": src.get_slice(":", 0), "from": tx(J.s(L_GameBoard.bdSrcName(src))), "ask": tx(_plain(J.s(J.g(c, "ask")))), "n": int(minf(J.n(J.g(c, "got")), J.n(J.g(c, "n")))), "of": int(J.n(J.g(c, "n"))),
			"pay": tx(_plain("Pays " + J.s(L_UiTown.bdPayHTML(c)))), "due": tx(_plain(J.s(L_UiPanels.bdDue(c)))), "tag": " · ".join(tags),
			"state": tx("Fulfilled." if src == "ledger" else ("Claimed." if src == "town" else "Done.")) if over else "",
			"btns": _btns(_tree(J.s(L_UiTown.boardRowHTML(c)))), "rank": 3 if over else (0 if J.t(J.g(c, "can")) else (1 if J.t(J.g(c, "picked")) else 2))})
	var order := range(rows.size())
	order.sort_custom(func(a, b): return a < b if int(rows[a].get("rank", 0)) == int(rows[b].get("rank", 0)) else int(rows[a].get("rank", 0)) < int(rows[b].get("rank", 0)))
	_lists["board"] = {"k": "board", "rows": order.map(func(i): return rows[i])}
	return "<section class=\"win dawn-page\" aria-labelledby=\"h-board\"><h2 class=\"win-h\" id=\"h-board\">The Board &middot; Day " + J.s(J.g(S(), "day")) + " <button class=\"btn small\" data-a=\"goal\" data-k=\"||quest\">Close</button></h2>" + _place("board") + "</section>"

static func board_goal() -> Dictionary:   # the rail's way to the Board on a day when no goal leads there
	if L_GamePacing.held("valley"): return {}
	var L_ := J.to_array(L_GameBoard.boardList())
	if L_.is_empty(): return {}
	return {"t": tx("The Board") + ": " + tx(str(L_.filter(func(c): return J.t(L_GameBoard.bdOpen(c))).size()) + " open"), "b": tx("The Board"), "k": "||quest"}

# ------------------------------------------------------------------ The Hell Tower (R63 B)
# the climb so far: ten stretches of ten floors, filled to the best floor, each crowned by its warden (a face once seen)
static func tower_place(T_, bosses, html) -> Variant:
	var best := int(J.n(J.g(T_, "best")))
	var ws := []
	for b in J.to_array(bosses):
		var f := int(J.n(J.g(b, "f")))
		var seen := best >= f - 10
		ws.append({"f": f, "seen": seen, "beat": best >= f, "name": (tx(J.g(b, "name")) if seen else "???"),
			"ic": (_ic(L_UiIcons.ico(J.g(b, "name"), 5.0, {"boss": true})) if seen else {})})
	var got := int(J.length_(J.call_static("Object", "keys", [J.g(T_, "got")])))
	_lists["tower"] = {"k": "tower", "best": best, "ws": ws,
		"t1": _tree("<b>Highest floor " + str(best) + " / 100</b>"),
		"t2": _tree("<span class=\"u-sub\">Uniques claimed " + str(got) + " / " + str(int(J.length_(L_GameData.TW_UNIQ))) + "</span>")}
	return _place("tower")

# ------------------------------------------------------------------ A room won (R73)
# the run's road (each room a pip, the boss's face at its end), then what the fight gave: XP, a level, mana, gold, trophies
static func win_place(r) -> String:
	var D = J.gi(L_GameData.DUNGEONS, J.g(r, "di"))
	var rooms := int(J.n(J.g(r, "rooms")))
	var road := rooms > 1 and not J.t(J.g(r, "tw")) and not J.t(J.g(r, "siege")) and not J.t(J.g(r, "wk"))
	var done := J.t(J.g(r, "cleared"))
	var quiet = J.gi(L_GameGateRules.DOORS, J.g(r, "quiet")) if J.t(J.g(r, "quiet")) else null
	var tro := []
	var lt = J.g(r, "lastTroph")
	if lt is Dictionary:
		for k in lt.keys():
			var T_ = J.gi(L_GameSkillsMarket.TROPHY, k)
			tro.append({"name": tx(J.g(T_, "name")), "n": int(J.n(lt[k])),
				"ic": _ic(L_UiIcons.ico(J.g(T_, "ico"), J.g(T_, "rankI"), {"boss": J.mc_startsWith(k, "b:")}))})
	var title := tx(J.g(D, "name"))
	var say := ""   # in sight where the page has little else to say, else on hover
	var tip := ""
	if J.t(J.g(r, "siege")):
		title = tx("Siege · The necropolis holds")
		tip = tx("The living break and run. Their dead are yours.")
	elif J.t(J.g(r, "tw")):
		title = tx("Hell Tower · Floor " + J.s(J.g(r, "tw")) + (" · Conquered" if done else " cleared"))
		if done: say = tx("Abaddon is dead. The Tower is yours.")
	elif J.t(J.g(r, "wk")): title = tx("Weekly dive · Depth " + J.s(J.g(r, "rift")) + " held")
	elif J.t(J.g(r, "trial")):
		title = tx("Trial") + " · " + title
		say = tx("The Trial is over." if done else "No bodies rise in a Trial. On to the next room.")
	else:
		if J.t(J.g(r, "rift")): title = tx("The Rift " + J.s(J.g(r, "rift"))) + " · " + title
		if J.t(J.g(r, "sweep")) and done:
			say = tx("Swept: the gate's dead never stood a chance.")
			tip = tx(J.s(J.g(r, "rooms")) + " rooms · " + J.s(J.g(r, "kills")) + " kills · +" + J.s(J.g(r, "gained")) + " XP")
		elif done: tip = tx("The gate falls silent.")
		elif J.t(quiet): say = tx(J.g(quiet, "name"))
	var P_ = J.g(S(), "player")
	_lists["win"] = {"k": "win", "need": maxi(0, int(J.n(J.fcall(L_GameData.need, [J.g(P_, "lvl")])) - J.n(J.g(P_, "xp")))), "lvl": int(J.n(J.g(P_, "lvl"))),
		"have": [_stat("hp", J.g(P_, "hp"), null, L_UiSigns.word("hp")).merged({"of": int(J.n(L_GamePlayer.pMax()))}), _stat("mana", J.g(P_, "mana"), null, L_UiSigns.word("mp")).merged({"of": int(J.n(L_GamePlayer.pMana()))})],
		"title": title, "say": say, "tip": tip, "road": road, "rooms": rooms, "room": int(J.n(J.g(r, "room"))), "done": done,
		"boss": (_ic(L_UiIcons.ico(J.gi(J.g(D, "boss"), 0.0), 5.0, {"boss": true})) if road else {}),
		"xp": 0 if J.t(quiet) else int(_n0(J.g(r, "lastXp"))), "ups": int(_n0(J.g(r, "ups"))), "gold": int(_n0(J.g(r, "lastGold"))), "tro": tro,
		"l": {"xp": tx("XP"), "to": tx("{n} to Lv {l}"), "up": tx("Level up"), "gold": tx("gold"), "room": tx("Room")}}
	return _place("win")

# a run lost: the same road, broken at the room where you fell, over the words on what felled you
static func fell_wrap(r, html) -> Variant:
	var D = J.gi(L_GameData.DUNGEONS, J.g(r, "di"))
	var rooms := int(J.n(J.g(r, "rooms")))
	var road := rooms > 1 and not J.t(J.g(r, "tw")) and not J.t(J.g(r, "wk"))
	_lists["fell"] = {"k": "fell", "road": road, "rooms": rooms, "room": int(J.n(J.g(r, "room"))), "done": false, "fell": true,
		"boss": (_ic(L_UiIcons.ico(J.gi(J.g(D, "boss"), 0.0), 5.0, {"boss": true})) if road else {}),
		"body": _tree(J.s(html)), "l": {"room": tx("Room")}}
	return _place("fell")

# ------------------------------------------------------------------ Before the hunt (R74)
# the gates page's head: the army as a row of faces, each ringed by its health, its count and health drawn; then today's
# omen and tomorrow's as signs. The words the web line had (raids, waiting raiders) stay as the page's own pieces.
static func hunt_place(html) -> Variant:
	if J.s(html) == "": return html
	var A_ = J.g(L_GameData.S, "army")
	var faces := []
	var hp := 0.0
	var mx := 0.0
	var down := 0
	var hurt := 0
	for m in J.to_array(A_):
		var h := maxf(0.0, J.n(J.g(m, "hp")))
		var x := maxf(1.0, J.n(J.g(m, "maxHp")))
		hp += h
		mx += x
		if h <= 0.0: down += 1
		elif h < x: hurt += 1
		faces.append({"ic": _ic(L_UiIcons.ico(J.g(m, "kind") if J.t(J.g(m, "kind")) else J.g(m, "name"), J.g(m, "rankI"), m)),
			"f": h / x, "tip": J.s(J.g(m, "nick")) + " · " + tx("HP") + " " + str(int(h)) + "/" + str(int(x))})
	var extra := ""   # the raid and waiting pieces of the web line, as they were
	var rx := RegEx.create_from_string("<span class=\"ga-(?:raid|wait)\">[^<]*</span>")
	for mt in rx.search_all(J.s(html)):
		extra += "<p class=\"q-note\">" + mt.get_string() + "</p>"
	var om := {}
	var id = L_GameGateRules.omen()
	if J.t(id):
		var O = J.gi(L_GameGateRules.OMENS, id)
		om = {"id": J.s(id), "name": tx(J.g(O, "name")), "desc": tx(J.g(O, "desc"))}
	var tm := {}
	var fc = L_GamePantheon.forecast()
	if J.t(fc):
		var fid = J.g(fc, "id")
		tm = {"id": J.s(fid) if J.t(fid) else "", "name": tx(J.g(J.gi(L_GameGateRules.OMENS, fid), "name")) if J.t(fid) else tx("no omen"),
			"by": tx(J.g(J.gi(L_GamePantheon.FAITH, L_GamePantheon.faithOf()), "short"))}
	_lists["hunt"] = {"k": "hunt", "used": int(J.n(L_GameSkillsMarket.armyUsed())), "slots": int(J.n(L_GamePlayer.slots())),
		"hp": int(hp), "mx": int(mx), "down": down, "hurt": hurt, "faces": faces, "extra": _tree(extra) if extra != "" else [], "omen": om, "tmr": tm,
		"l": {"army": tx("Army"), "health": tx("Health"), "down": tx("down"), "hurt": tx("wounded"), "whole": tx("All whole"),
			"dawn": tx("Rest until dawn"), "today": tx("Omen today"), "tmr": tx("Tomorrow"), "by": tx("foreseen by")}}
	return _place("hunt")

# ------------------------------------------------------------------ A fighter looked at (R75)
# the web chips of a fighter's conditions (stPills) as {k, l, t}: the sign's key, its word with turns, what it does
static var _pill_rx: RegEx = null
static func pills(html) -> Array:
	var out := []
	if J.s(html) == "": return out
	if _pill_rx == null:
		_pill_rx = RegEx.create_from_string("<span class=\"pill p-([a-z]+)\" title=\"([^\"]*)\">(.*?)</span>")
	var tag := RegEx.create_from_string("<[^>]*>")
	for m in _pill_rx.search_all(J.s(html)):
		var l := tag.sub(m.get_string(3), "", true).replace("&middot;", "·").strip_edges()
		out.append({"k": m.get_string(1), "l": tx(l), "t": tx(m.get_string(2).replace("&middot;", "·"))})
	return out
