# B3: the army's five pages (Army, Charms, Flesh Pit, Workshop, Garden) as boards: faces on one side, the picked one's
# card beside them. This is the rules side: it gathers what the client draws (scripts/screens_army.gd). The numbers and
# rules are the web pages' (ui_army.gd); every press is one of theirs, but for the few that only pick what is open:
# apick (a minion), fuse2 (the second body), wsopen (a construct), gplot (a plot), mkpick "charm|..." (a charm).
class_name L_ScreensArmy
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameArmy = preload("res://game/game_army.gd")
const L_GameCuts = preload("res://game/game_cuts.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameExp = preload("res://game/game_exp.gd")
const L_GameFaithStory = preload("res://game/game_faith_story.gd")
const L_GameGarden = preload("res://game/game_garden.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameKeep = preload("res://game/game_keep.gd")
const L_GameKits = preload("res://game/game_kits.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GamePurse = preload("res://game/game_purse.gd")
const L_GameResearch = preload("res://game/game_research.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameStory = preload("res://game/game_story.gd")
const L_GameTown2 = preload("res://game/game_town2.gd")
const L_GameWorkshop = preload("res://game/game_workshop.gd")
const L_PageReader = preload("res://game/page_reader.gd")
const L_Screens = preload("res://game/screens.gd")
const L_UiArmy = preload("res://game/ui_army.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
const L_UiPanels = preload("res://game/ui_panels.gd")
const L_UiScreens = preload("res://game/ui_screens.gd")
const L_UiSigns = preload("res://game/ui_signs.gd")
@warning_ignore_restore("shadowed_global_identifier")

static func _ui(k: String) -> Variant:
	return J.g(L_UiIcons.ui, k)

static func _list(k: String) -> Array:
	var v = J.g(L_Screens.S(), k)
	return v if v is Array else []

static func tx(s) -> String:
	return L_Screens.tx(s)

static func _done(k: String, o: Dictionary) -> String:
	o["k"] = k
	var msg = _ui("msg")
	if J.t(msg) and J.t(J.g(msg, "mk")): o["note"] = {"m": tx(J.g(msg, "m")), "c": J.s(J.g(msg, "c"))}
	L_Screens._lists[k] = o
	return "<section class=\"win\">" + L_Screens._place(k) + "</section>"

static func _face(m) -> Dictionary:   # a minion as a tile: its picture, rank, level, health, role
	var mx := maxf(1.0, J.n(J.g(m, "maxHp")))
	var role := J.s(J.g(m, "role"))
	return {"uid": J.s(J.g(m, "uid")), "name": J.s(J.g(m, "nick")), "title": tx(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m))),
		"ic": L_Screens._ic(L_UiIcons.ico(J.g(m, "kind") if J.t(J.g(m, "kind")) else J.g(m, "name"), J.g(m, "rankI"), m)),
		"rank": J.s(J.gi(L_GameData.RANKS, J.g(m, "rankI"))), "ri": int(J.n(J.g(m, "rankI"))), "lvl": int(J.n(J.g(m, "lvl"))),
		"hp": maxf(0.0, J.n(J.g(m, "hp"))), "maxHp": mx, "role": role, "role_l": tx(J.g(J.gi(L_GameData.ROLES, role), "label")),
		"elite": J.t(J.g(m, "elite")) or J.t(J.g(m, "boss")), "wall": J.t(J.g(m, "wall")), "on": true}

# every titled <span> of a piece of page as a chip: {n, tip, c}
static func _chips(html) -> Array:
	var out := []
	for x in L_PageReader._re("<span class=\"([^\"]*)\" title=\"([^\"]*)\">([^<]*)</span>").search_all(J.s(html)):
		var c := x.get_string(1)
		if c.contains("mark-pend"): continue   # the choice itself is on the card
		out.append({"n": tx(x.get_string(3)), "tip": tx(x.get_string(2)), "c": "cmdr" if c.contains("cmdr") else ("mk" if c.contains("mark") else ("bond" if c.contains("bond") or c.contains("mood") else ("kit" if c == "kit" else "")))})
	return out

static func _item_tile(a: String, k: String, it, sel := false) -> Dictionary:   # a piece of gear: its picture and name, its card's lines on hover
	var h := L_Screens._item_head(it)
	return {"a": a, "k": k, "ic": h.ic, "name": h.name, "tier": h.tier, "on": true, "sel": sel,
		"tip": h.name + "\n" + " · ".join(PackedStringArray(h.tags)) + "\n" + L_Screens._words(L_Screens._tree("<p>" + L_UiSigns.spelled(J.s(L_UiPanels.statsHTML(J.gi(L_GameData.ITEM, J.g(it, "id")), it)), " · ") + "</p>")).trim_prefix("· ")}

# ------------------------------------------------------------------ the army
static func army_html() -> String:
	var A := _list("army")
	var R := _list("reserve")
	var W := _list("waiting")
	var res_on := J.t(L_GamePhasesTown.reserveOpen())
	var o := {"title": tx("Army"), "n": int(J.n(L_GameSkillsMarket.armyUsed()) - J.n(L_GameSkillsMarket.raidHeld(false))), "max": int(J.n(L_GamePlayer.slots())), "lanes": [],
		"q": tx("Press a minion to open its card. Drag it to the other row, or to and from the Reserve. Front rows take the blows.")}   # those out on a raid are counted apart, on the War table's button
	var rn := int(J.n(L_GameSkillsMarket.raidN()))
	if A.is_empty() and R.is_empty() and W.is_empty():
		o["empty"] = tx("No one answers you yet. Win a room, then raise what fell.")
		return _done("aboard", o)
	# who goes out tonight
	var out := {}
	var squads := []
	for x in J.to_array(L_GameSkillsMarket.raidOrders()):
		var u := J.to_array(L_GameSkillsMarket.orderSquad(x))
		if u.is_empty(): continue
		var t = J.g(x, "t") if J.t(J.g(x, "t")) else {"k": "gate", "di": J.g(x, "di")}
		var where := (tx(J.g(J.gi(L_GameData.DUNGEONS, J.g(x, "di")), "name")) + tx(L_GameCuts.cutHeatName(t))) if J.eq(J.g(t, "k"), "gate") else tx(L_GameExp.tName(t))
		squads.append(where + " · " + str(int(J.m_round(J.n(L_GameExp.expNightOdds(u, t, x)) * 100.0))) + "%: " + ", ".join(PackedStringArray(u.map(func(m): return J.s(J.g(m, "nick"))))))
		for m in u: out[J.s(J.g(m, "uid"))] = where
	if not squads.is_empty() or J.t(J.mc_some(L_GameSkillsMarket.raidPool(), J.fv(L_GameSkillsMarket.isCommander))):
		o["war"] = {"a": "war", "k": null, "on": true, "label": tx("War table") + ((" · " + str(squads.size())) if not squads.is_empty() else ""),
			"tip": "\n".join(PackedStringArray(squads)) if not squads.is_empty() else tx("No raid is ordered for tonight.")}
	if rn > 0: o["raiding"] = tx(str(rn) + " raiding")
	# the numbers
	var sum := func(L_: Array, f: Callable) -> float: return L_.reduce(func(a, m): return a + J.n(f.call(m)), 0.0)
	var power := func(m): return L_GamePhasesTown.mPower(m)
	o["stats"] = [{"g": "power", "l": tx("Power"), "v": J.m_round(sum.call(A, power)), "tip": tx("Attack x2 plus a quarter of health, added up over the army") + (("\n" + tx("Reserve power") + ": " + tx(J.mc_toLocaleString(J.m_round(sum.call(R, power))))) if not R.is_empty() else "")},
		{"g": "dmg", "l": tx("Damage per turn"), "v": sum.call(A.filter(func(m): return not J.eq(J.g(m, "role"), "mender")), func(m): return J.g(m, "atk")), "tip": tx("The ATK of every minion that strikes, added up. Menders heal instead. Crits, cleaves and armor are not counted")},
		{"g": "hp", "l": tx("Health"), "v": sum.call(A, func(m): return maxf(0.0, J.n(J.g(m, "hp")))), "max": sum.call(A, func(m): return J.g(m, "maxHp")), "tip": ""}]
	var only := J.s(_ui("afr")) if J.t(_ui("afr")) else ""
	var armed := J.t(_ui("agb"))
	o["roles"] = []
	for r in J.to_array(J.call_static("Object", "keys", [L_GameData.ROLES])):
		o.roles.append({"a": "afr", "k": J.s(r), "role": J.s(r), "n": A.filter(func(m): return J.eq(J.g(m, "role"), r)).size(), "sel": only == J.s(r),
			"tip": tx(J.g(J.gi(L_GameData.ROLES, r), "label")) + ": " + tx(J.g(J.gi(L_GameData.ROLES, r), "text"))})
	var bearers := (A + R).filter(func(m): return J.t(J.g(m, "armed"))).size()
	if bearers > 0: o.roles.append({"a": "agb", "k": "1", "role": "gear", "n": bearers, "sel": armed, "tip": tx("Gear-bearers only")})
	# the lanes
	var all := A + R + W
	var sel = null
	for want in [_ui("rename"), _ui("swap"), _ui("asel")]:
		if sel == null and want != null: sel = J.mc_find(all, func(m = null): return J.eq(J.g(m, "uid"), want))
	if sel == null: sel = all[0]
	var swap = sel if R.has(sel) and J.eq(_ui("swap"), J.g(sel, "uid")) else null
	var tile := func(m, lane: String) -> Dictionary:
		var t := _face(m)
		t["a"] = "apick"
		t["k"] = t.uid
		t["lane"] = lane
		t["row"] = J.s(L_GameGateRules.rowOf(m))
		t["sel"] = J.eq(J.g(m, "uid"), J.g(sel, "uid"))
		if swap != null and lane in ["f", "b"]:   # the Reserve's minion waits for the one to change places with
			t["a"] = "swap"
			t["k"] = t.uid + "|" + J.s(J.g(swap, "uid"))
			t["swap"] = true
		t["dim"] = (only != "" and t.role != only) or (armed and not J.t(J.g(m, "armed")))
		t["pend"] = J.t(L_GameSkillsMarket.markPend(m)) or J.t(L_GameArmy.mspecPend(m))
		t["cmdr"] = J.t(L_GameSkillsMarket.isCommander(m))
		t["armed"] = J.t(J.g(m, "armed"))
		t["st"] = int(J.n(J.g(m, "stage"))) if J.t(J.g(m, "stage")) else 0
		if out.has(t.uid): t["out"] = out[t.uid]
		var tip := PackedStringArray([t.name + ", " + t.title, t.role_l + " · " + tx("Lv") + " " + str(t.lvl) + " · " + tx("HP") + " " + str(int(t.hp)) + "/" + str(int(t.maxHp))])
		if t.pend: tip.append(tx("A choice waits on its card"))
		if out.has(t.uid): tip.append(tx("Raids tonight") + ": " + t.out)
		if t.wall: tip.append(tx("Bound to the wall"))
		if t.has("swap"): tip.append(tx("Swap with") + ": " + J.s(J.g(swap, "nick")))
		t["tip"] = "\n".join(tip)
		return t
	var sorts := func(a: String) -> Array:
		return J.to_array(J.call_static("Object", "keys", [L_GamePhasesTown.ARMY_SORTS])).map(func(k): return {"a": a, "k": J.s(k), "g": J.s(k), "tip": tx("Order") + ": " + tx(J.gi(L_GamePhasesTown.ARMY_SORTS, k))})
	for row in [["f", "Front row"], ["b", "Back row"]]:
		var L_ := A.filter(func(m): return J.eq(L_GameGateRules.rowOf(m), row[0]))
		o.lanes.append({"id": row[0], "name": tx(row[1]), "n": L_.size(), "room": J.t(L_GamePhasesTown.armyRoom()), "tiles": L_.map(func(m): return tile.call(m, row[0]))})
	if res_on:
		o.lanes.append({"id": "r", "name": tx("Reserve"), "n": R.size(), "max": int(J.n(L_GamePhasesTown.reserveMax())), "room": J.t(L_GamePhasesTown.reserveRoom()), "tiles": R.map(func(m): return tile.call(m, "r")),
			"q": tx("Places for minions you keep but do not take along. They do not fight, take damage or earn XP, and keep their gear. Moving one in or out is free, in town.")})
	o["free"] = maxi(0, int(J.n(L_GamePlayer.slots()) - J.n(L_GameSkillsMarket.armyUsed())))
	o["free_tip"] = tx("A free place: raise what fell in a won room, or bring one from the Reserve.")
	if swap != null: o["ask"] = tx("Swap with") + ": " + J.s(J.g(swap, "nick"))
	# the role lights and the orders to sort by, folded until asked for
	var open := L_Screens._picked("army", ["", "tools"]) == "tools"
	o["tools"] = {"open": open, "btn": {"a": "mkpick", "k": "army|" + ("" if open else "tools"), "on": true, "sel": open or only != "" or armed, "label": tx("Sort"), "tip": tx("Put the army or the Reserve in order, or light one role")}, "sorts": []}
	if open:
		for x in [["Army", "asort", A], ["Reserve", "rsort", R]]:
			if x[2].size() > 1: o.tools.sorts.append({"h": tx(x[0]), "tiles": sorts.call(x[1])})
	if not W.is_empty():   # first: they need a place
		o.lanes.push_front({"id": "w", "name": tx("Waiting"), "n": W.size(), "room": false, "tiles": W.map(func(m): return tile.call(m, "w")), "bad": true,
			"q": tx("Back from a raid, with no room in your army or the Reserve. Make room, or let one go.")})
	o["pan"] = _card(sel, "r" if R.has(sel) else ("w" if W.has(sel) else J.s(L_GameGateRules.rowOf(sel))), tile.call(sel, "").get("out", ""))
	return _done("aboard", o)

static func _card(m, lane: String, out: String) -> Dictionary:   # the picked minion: who it is, what it carries, the choices that wait, its orders
	var uid := J.s(J.g(m, "uid"))
	var o := _face(m)
	o["lane"] = lane
	o["atk"] = J.n(J.g(m, "atk"))
	o["atk_w"] = tx("ATK")
	o["lv_w"] = tx("Lv") + " " + str(o.lvl)
	var capped := J.ge(J.g(m, "lvl"), J.n(J.g(J.g(L_Screens.S(), "player"), "lvl")) + 2.0)
	o["xp"] = 1.0 if capped else J.n(J.g(m, "xp")) / maxf(1.0, J.n(L_GameData.mneed(J.g(m, "lvl"))))
	o["xp_tip"] = tx("At its level cap: your level + 2") if capped else tx("XP") + " " + str(int(J.n(J.g(m, "xp")))) + "/" + str(int(J.n(L_GameData.mneed(J.g(m, "lvl")))))
	var tags := []
	if J.t(J.g(m, "boss")): tags.append(tx("Boss"))
	elif J.t(J.g(m, "elite")): tags.append(tx("Elite"))
	if J.t(J.g(m, "wall")): tags.append(tx("On the wall"))
	if out != "": tags.append(tx("Raids tonight"))
	if J.t(J.g(m, "kills")): tags.append(tx("Kills " + J.s(J.g(m, "kills"))))
	o["tags"] = tags
	o["chips"] = _chips(L_UiPanels.traitChips(m)) + _chips(L_UiScreens.armyLineHTML(m, false)).filter(func(c): return c.n != tx(L_GameArmy.charmName(J.g(m, "charm"))))
	for x in J.to_array(L_GameFaithStory.bondNear()):   # the bond nearest to forming, if it has none
		if J.t(J.g(m, "bond")): break
		if J.eq(J.g(x, "a"), m) or J.eq(J.g(x, "b"), m):
			var pal = J.g(x, "b") if J.eq(J.g(x, "a"), m) else J.g(x, "a")
			o.chips.append({"n": J.s(J.g(pal, "nick")) + " " + str(int(J.n(J.g(x, "n")))) + "/" + str(int(J.n(L_GameFaithStory.BOND_ROOMS))), "tip": tx("Rooms fought together; then the two are bonded"), "c": "bond"})
			break
	# how far to its next form
	var st := J.n(J.g(m, "stage")) if J.t(J.g(m, "stage")) else 0.0
	var next = L_GameSkillsMarket.evoNext(m)
	if next != null:
		var from := J.n(J.g(m, "lvl0")) + J.n(J.gi(L_GameSkillsMarket.EVOLVE_AT, st))
		o["evo"] = {"t": tx("Evolves at Lv " + J.s(next)), "f": clampf((J.n(J.g(m, "lvl")) - from) / maxf(1.0, J.n(next) - from), 0.0, 1.0),
			"tip": tx(J.mc_trim(J.gi(L_GameSkillsMarket.STAGES, st + 1.0))) + ": " + tx(L_GameSkillsMarket.fxText(J.gi(L_GameSkillsMarket.STAGE_FX, st + 1.0)))}
	elif J.eq(st, L_GameSkillsMarket.STAGE_MAX): o["evo"] = {"t": tx("Eternal"), "f": 1.0, "tip": tx("Eternal, the last form")}
	# choices that wait
	var ch := []
	if J.t(L_GameSkillsMarket.markPend(m)):
		var has := J.to_array(J.g(m, "marks") if J.t(J.g(m, "marks")) else [])
		ch.append({"h": tx("Choose a mark"), "q": tx("At Elder a minion takes one of two marks; at Eternal it empowers that mark (its numbers doubled) or takes the other."),
			"tiles": J.to_array(L_GameSkillsMarket.markOpts(m)).map(func(k):
				var emp := has.has(k)
				var M_ = J.gi(L_GameSkillsMarket.MARK, k)
				return {"a": "mark", "k": uid + "|" + J.s(k), "name": tx(("Empower " if emp else ("Take " if not has.is_empty() else "")) + J.s(J.g(M_, "name"))), "desc": tx(J.mcall(M_, "desc", [J.n(J.g(M_, "v")) * (2.0 if emp else 1.0)]))})})
	if J.t(L_GameArmy.mspecPend(m)):
		ch.append({"h": tx("Choose a specialization"), "q": tx("At Elder each minion picks one of two specializations for its role. The choice is final."),
			"tiles": J.to_array(L_GameArmy.roleSpecs(J.g(m, "role"))).map(func(k): return {"a": "mspec", "k": uid + "|" + J.s(k), "name": tx(J.g(J.gi(L_GameArmy.SPECS, k), "name")), "desc": tx(J.g(J.gi(L_GameArmy.SPECS, k), "desc"))})})
	o["choices"] = ch
	# its charm, and the pouch to change it from
	if lane != "w":
		var c = J.g(m, "charm")
		var cm := {"h": tx("Charm"), "pouch": []}
		if J.t(c):
			cm["worn"] = _charm(c)
			cm.worn["off"] = {"a": "charm", "k": uid + "|x", "on": true, "label": tx("Take it off")}
		else: cm["none"] = tx("No charm")
		var P_ := _list("charms")
		for i in P_.size():
			var t := _charm(P_[i])
			t["a"] = "charm"
			t["k"] = uid + "|" + str(i)
			t["on"] = true
			cm.pouch.append(t)
		if P_.is_empty(): cm["go"] = {"a": "tab", "k": "charms", "on": true, "label": tx("Make one")}
		var worn: Dictionary = cm.get("worn", {})
		cm["open"] = J.eq(_ui("mtab"), "charm")
		cm["place"] = {"a": "mtab", "k": "charm", "on": true, "sel": cm.open, "name": worn.get("name", cm.h), "off": worn.is_empty(), "tip": worn.get("tip", tx("No charm"))}
		if worn.is_empty(): cm.place["g"] = ["hf", "gear:relic"]
		else:
			cm.place["ic"] = worn.ic
			if worn.has("tier"): cm.place["tier"] = worn.tier
		o["charm"] = cm
	if J.t(J.g(m, "armed")): o["gear"] = _gear(m, uid)
	# orders
	var ord := []
	var town := J.t(L_GamePhasesTown.reserveOpen())
	if lane == "w":
		ord.append({"a": "gatearmy", "k": uid, "g": "army", "label": tx("Army"), "on": J.t(L_GamePhasesTown.armyRoom()), "tip": tx("To army" if J.t(L_GamePhasesTown.armyRoom()) else "Your army is full")})
		ord.append({"a": "gateres", "k": uid, "g": "res", "label": tx("Reserve"), "on": J.t(L_GamePhasesTown.reserveRoom()), "tip": tx("To reserve" if J.t(L_GamePhasesTown.reserveRoom()) else "The Reserve is full")})
	else:
		var front := J.eq(L_GameGateRules.rowOf(m), "f")
		ord.append({"a": "mrow", "k": uid, "g": "back" if front else "front", "label": tx("Back" if front else "Front"), "on": not J.t(J.g(m, "wall")), "tip": tx("Bound to the wall" if J.t(J.g(m, "wall")) else ("Move to back" if front else "Move to front"))})
		if lane == "r":
			var room := J.t(L_GamePhasesTown.armyRoom())
			ord.append({"a": "toarmy", "k": uid, "g": "army", "label": tx("Army"), "on": room, "tip": tx("To army" if room else "Your army is full")})
			ord.append({"a": "swapo", "k": uid, "g": "swap", "label": tx("Swap"), "on": not _list("army").is_empty(), "sel": J.eq(_ui("swap"), J.g(m, "uid")), "tip": tx("Swap with an army minion")})
		elif town:
			var room := J.t(L_GamePhasesTown.reserveRoom())
			ord.append({"a": "tores", "k": uid, "g": "res", "label": tx("Reserve"), "on": room, "tip": tx("To reserve" if room else "The Reserve is full")})
		ord.append({"a": "renameo", "k": uid, "g": "name", "label": tx("Name"), "on": true, "tip": tx("Rename")})
	var conf := J.eq(_ui("confirm"), J.g(m, "uid"))
	ord.append({"a": "release", "k": uid, "g": "free", "label": tx("Sure?" if conf else "Release"), "on": true, "warn": conf, "tip": tx("Press again to release" if conf else "Release")})
	o["orders"] = ord
	if J.eq(_ui("rename"), J.g(m, "uid")) and lane != "w":
		var typed = _ui("rn")
		o["rest"] = L_Screens._tree("<div class=\"rn-row\"><input id=\"rn\" class=\"rn-in\" maxlength=\"" + J.s(L_GamePhasesTown.NICK_MAX) + "\" value=\"" + J.s(L_GamePhasesTown.cleanNick(J.g(m, "nick") if typed == null else typed)) + "\" aria-label=\"New name for " + J.s(J.g(m, "nick")) + "\"><button class=\"btn small primary\" data-a=\"rename\" data-k=\"" + uid + "\">Save</button><button class=\"btn small\" data-a=\"renamex\">Cancel</button></div>")
	var tab := J.s(_ui("mtab")) if J.t(_ui("mtab")) else ""
	o["tabs"] = [["det", "Details"], ["story", "Story"], ["shape", "Shaping"]].map(func(t): return {"a": "mtab", "k": t[0], "label": tx(t[1]), "sel": tab == t[0]})
	if tab == "story": o["det"] = L_Screens._tree(J.s(L_GameStory.stStoryHTML(m)))
	elif tab == "shape": o["det"] = L_Screens._tree(J.s(L_GameStory.stShapeHTML(m)))
	elif tab == "det": o["det"] = L_Screens._tree(J.s(L_UiScreens.minionDetail(m)))
	return o

static func _charm(c) -> Dictionary:   # a charm: the kind it was made from is its face
	var name := tx(L_GameArmy.charmName(c))
	var eff := tx(L_GameKits.echoTxt(J.g(c, "k")))
	if J.gt(L_GameArmy.charmV(c), L_GameArmy.CHARM_K): eff += " " + tx("(x1.5: its kind is Ledgered)")
	var from := tx(J.g(c, "src"))
	if L_GameKeep.is_keep(c): from = tx("Stronger") + ": " + tx(L_GameKeep.ask(c.k)) if L_GameKeep.ask(c.k) != "" else tx("Keepsake")
	var o := {"ic": L_Screens._ic(L_UiIcons.ico(J.g(c, "src"))), "name": name, "src": from, "desc": eff, "tip": name + "\n" + from + "\n" + eff}
	if L_GameKeep.is_keep(c): o["tier"] = 5   # one of a kind: its name in gold
	return o

static func _gear(m, uid: String) -> Dictionary:   # a gear-bearer's three places; the picked one opens what the bag holds for it, best first
	var pk = _ui("pick")
	var open := J.s(J.g(pk, "slot")) if J.t(pk) and J.eq(J.g(pk, "uid"), J.g(m, "uid")) else ""
	var g = L_GamePlayer.gearBonus(m)
	var o := {"h": tx("Gear"), "q": tx("Wears gear from your bag. If it is lost, the gear comes back."), "slots": [], "atk": J.n(J.g(g, "atk")), "hp": J.n(J.g(g, "hp"))}
	for sl in L_GameData.GEAR_SLOTS:
		var it = J.gi(J.g(m, "eq"), sl) if J.t(J.g(m, "eq")) else null
		var k := uid + "|" + J.s(sl)
		if J.t(it): o.slots.append(_item_tile("pick", k, it, open == J.s(sl)))
		else: o.slots.append({"a": "pick", "k": k, "g": ["hf", "gear:" + J.s(sl)], "name": tx(J.gi(L_GameData.SLOTS, sl)), "on": true, "sel": open == J.s(sl), "tip": tx(J.gi(L_GameData.SLOTS, sl)), "off": true})
		if J.t(it) and open == J.s(sl): o["take"] = {"a": "take", "k": k, "on": true, "label": tx("Remove")}
		if J.t(it) and open == J.s(sl) and L_Screens.bag_blocks(it):
			var w = L_Screens.bag_worst()
			o["full"] = tx("Your bag is full. " + ("Make room first." if w == null else "Its weakest piece:"))
			if w != null:
				var u := J.s(J.g(w, "u"))
				var conf := J.eq(_ui("confirm"), "d" + u)
				o["full"] += " " + tx(J.g(J.gi(L_GameData.ITEM, J.g(w, "id")), "name"))
				o["toss"] = {"a": "discard", "k": u, "on": true, "warn": conf, "label": tx("Press again to discard" if conf else "Discard")}
	if open == "": return o
	var bag := []
	for it in _list("inv"):
		if not J.eq(J.g(J.gi(L_GameData.ITEM, J.g(it, "id")), "slot"), open): continue
		var d = L_UiArmy.gearDelta(m, it)
		var t := _item_tile("give", uid + "|" + J.s(J.g(it, "u")), it)
		t["da"] = J.n(J.g(d, "atk"))
		t["dh"] = J.n(J.g(d, "hp"))
		t["score"] = t.da * 2.0 + t.dh / 4.0
		bag.append(t)
	bag.sort_custom(func(a, b): return a.score > b.score)
	o["bag"] = bag
	if bag.is_empty(): o["none"] = tx("No " + J.s(J.gi(L_GameData.SLOTS, open)).to_lower() + " in your bag.")
	return o

# ------------------------------------------------------------------ charms: the pouch, who wears what, the kinds to make
static func charms_html() -> String:
	var P_ := _list("charms")
	var own := _list("army") + _list("reserve")
	var worn := own.filter(func(m): return J.t(J.g(m, "charm")))
	var tro = J.g(L_Screens.S(), "trophies") if J.t(J.g(L_Screens.S(), "trophies")) else {}
	var need := int(J.n(L_GameArmy.CHARM_TROPHIES))
	var kinds := J.to_array(L_GameArmy.charmKinds()).filter(func(n): return J.t(L_GameArmy.charmKnown(n)) or J.gt(J.bor(J.gi(tro, L_GameArmy.charmKey(n)), 0.0), 0.0))
	var o := {"title": tx("Charms"), "secs": [],
		"q": tx("A charm is made from " + J.s(need) + " trophies of one kind you know and some gold. It carries that kind's kit as an echo, like an Undone body, on any minion you give it to. One charm a minion; move them freely in town. A charm of a Ledgered kind is half again as strong.")}
	var rows := []   # [key, tile, what it opens]
	var pouch := []
	for i in P_.size():
		pouch.append(["p:" + str(i), _charm(P_[i])])
	var on := []
	for m in worn:
		var t := _charm(J.g(m, "charm"))
		t["sub"] = J.s(J.g(m, "nick"))
		on.append(["w:" + J.s(J.g(m, "uid")), t])
	var find := []   # the keepsakes you have not, each with the one place it comes from
	for k in L_GameKeep.THINGS:
		if L_GameKeep.rank(k) == 0 and L_GameKeep.may(k):
			var from := tx(L_GameKeep.ask(k))
			find.append(["f:" + k, {"ic": L_Screens._ic(L_UiIcons.ico(L_GameKeep.face(k))), "name": tx(L_GameKeep.label(k)), "src": from, "desc": tx(L_GameKeep.says(k)), "off": true,
				"tip": tx(L_GameKeep.label(k)) + "\n" + from + "\n" + tx(L_GameKeep.says(k))}])
	var make := []
	for n in kinds:
		var w = L_GameArmy.craftWhy(n)
		var have := int(J.n(J.bor(J.gi(tro, L_GameArmy.charmKey(n)), 0.0)))
		var kit := tx(J.g(J.gi(L_GameKits.KITS, J.gi(L_GameKits.KIT_OF, n)), "name"))
		var pp = L_GameArmy.craftWhy(n, true) if J.t(L_GamePurse.psCharmParts(n)) else "-"
		make.append(["m:" + J.s(n), {"ic": L_Screens._ic(L_UiIcons.ico(n)), "name": kit, "src": tx(n), "desc": tx(L_GameKits.echoTxt(J.gi(L_GameKits.KIT_OF, n))), "have": have, "need": need,
			"sub": str(have) + "/" + str(need), "own": not J.t(w) or not J.t(pp), "off": J.t(w) and J.t(pp), "tier": J.n(L_GameArmy.charmTier(n)), "tip": tx(n) + "\n" + tx(L_GameKits.echoTxt(J.gi(L_GameKits.KIT_OF, n)))}])
	make.sort_custom(func(a, b): return [0 if a[1].own else 1, -a[1].have, a[1].tier, a[0]] < [0 if b[1].own else 1, -b[1].have, b[1].tier, b[0]])
	for x in make: x[1].erase("tier")   # a tile's tier would colour it
	for sec in [["pouch", "In the pouch", pouch], ["find", "Keepsakes to find", find], ["worn", "Worn", on], ["make", "To make", make]]:
		if sec[2].is_empty(): continue
		o.secs.append({"id": sec[0], "h": tx(sec[1]), "n": sec[2].size(), "tiles": sec[2].map(func(x): return x[1])})
		rows += sec[2]
	if make.is_empty(): o["empty"] = tx("Know a kind in the bestiary (and keep its trophies) to make its charm.")
	var sel := L_Screens._picked("charm", rows.map(func(x): return x[0]))
	for x in rows:
		var t: Dictionary = x[1]
		t["a"] = "mkpick"
		t["k"] = "charm|" + x[0]
		t["on"] = true
		t["sel"] = x[0] == sel
		if not t.sel: continue
		var id: String = x[0].substr(2)
		var pan := {"ic": t.ic, "name": t.name, "src": t.src, "desc": t.desc}
		if x[0].begins_with("p:"):
			pan["h"] = tx("Give it to")
			pan["who"] = own.map(func(m):
				var f := _face(m)
				f["a"] = "charm"
				f["k"] = f.uid + "|" + id
				f["dim"] = J.t(J.g(m, "charm"))
				f["tip"] = f.name + ", " + f.title + "\n" + (tx("Wears") + ": " + tx(L_GameArmy.charmName(J.g(m, "charm"))) if f.dim else tx("No charm"))
				return f)
			pan.who = pan.who.filter(func(f): return not f.dim) + pan.who.filter(func(f): return f.dim)
		elif x[0].begins_with("w:"):
			var m = J.mc_find(own, func(y = null): return J.s(J.g(y, "uid")) == id)
			pan["who"] = [_face(m)]
			pan.who[0]["a"] = "agoto"
			pan.who[0]["k"] = id
			pan.who[0]["tip"] = pan.who[0].name + ", " + pan.who[0].title
			pan["h"] = tx("Worn by")
			pan["acts"] = [{"a": "charm", "k": id + "|x", "on": true, "label": tx("Take it off")}]
		elif x[0].begins_with("m:"):
			var w = L_GameArmy.craftWhy(id)
			pan["have"] = t.have
			pan["need"] = need
			pan["tro_w"] = tx("trophies")
			pan["acts"] = [{"a": "craftc", "k": id, "on": not J.t(w), "primary": true, "label": tx("Make"), "gold": J.n(L_GameArmy.charmCost(id)), "tip": tx(w) if J.t(w) else ""}]
			for b in L_Screens._btns(L_Screens._tree(J.s(L_UiPanels.psCharmBtn(id)))):
				pan.acts.append({"a": J.s(b.a), "k": b.k, "on": b.get("on", true), "label": J.s(b.label), "tip": J.s(b.get("tip", ""))})
		o["pan"] = pan
	return _done("cboard", o)

# ------------------------------------------------------------------ the Flesh Pit: two places over the pit, what climbs out between them
static func flesh_html() -> String:
	var all := _list("army") + _list("reserve")
	var o := {"title": tx("The Flesh Pit"), "tiles": [],
		"q": tx("Two minions of the same role become one. The stronger survives, gains " + J.s(L_GamePhasesTown.FUSE_LV) + " level (never past your level + 2), keeps the higher evolution and takes the other's traits, up to " + J.s(J.add(L_GamePhasesTown.FUSE_TRAITS, L_GameResearch.rsFuse())) + ". A minion can take part in at most " + J.s(L_GamePhasesTown.FUSE_MAX) + " fusions. The other's gear returns to your bag.")}
	if all.size() < 2:
		o["empty"] = tx("You need at least two minions.")
		return _done("fleshpit", o)
	var find := func(u): return null if u == null else J.mc_find(all, func(m = null): return J.eq(J.g(m, "uid"), u))
	var a = find.call(_ui("fuse"))
	var b = find.call(_ui("fuse2"))
	if a == null or b == null or not J.t(L_GamePhasesTown.canFuse(a, b)): b = null
	var full := func(m) -> Dictionary:
		var f := _face(m)
		f["chips"] = _chips(L_UiPanels.traitChips(m)).filter(func(c): return c.c == "" or c.c == "cmdr")
		return f
	if a != null:
		o["a"] = full.call(a)
		o.a["press"] = "fusepick"
	if b != null:
		o["b"] = full.call(b)
		o.b["press"] = "fuse2"
		var ord := J.to_array(L_GamePhasesTown.fuseOrder(a, b))
		var f = L_GamePhasesTown.fuseTraits(ord[0], ord[1])
		var body: Dictionary = ord[0].duplicate(true)   # as it will climb out (game_phases_town.gd fuse)
		body["traits"] = J.to_array(J.g(f, "tr")).duplicate()
		body["stage"] = maxf(J.n(J.bor(J.g(a, "stage"), 0.0)), J.n(J.bor(J.g(b, "stage"), 0.0)))
		body["lvl"] = L_GamePlayer.lvlUp(maxf(J.n(J.g(a, "lvl")), J.n(J.g(b, "lvl"))), L_GamePhasesTown.FUSE_LV)
		L_GamePlayer.syncMinion(body)
		body["hp"] = body.maxHp
		var res := _face(body)
		var hid := func(t) -> bool: return J.t(J.gi(L_GameSkillsMarket.COMPOUND, t)) and not J.t(L_GamePhasesTown.compoundFound(t))
		res["chips"] = J.to_array(J.g(f, "tr")).map(func(t): return {"n": "???" if hid.call(t) else tx(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name")), "tip": tx("Something new will form") if hid.call(t) else tx(L_UiPanels.traitTip(ord[0], t)), "c": "cmdr" if J.eq(t, "commander") else ""})
		if J.to_array(J.g(f, "made")).any(hid): res["new"] = tx("Something new will form")
		var cost := J.n(L_GamePhasesTown.fuseCost(a, b))
		var conf := J.eq(_ui("confirm"), "fu" + J.s(J.g(b, "uid")))
		res["gold"] = cost
		res["poor"] = L_Screens.gold_n() < cost
		res["btn"] = {"a": "fuse", "k": J.s(J.g(b, "uid")), "on": not res.poor, "primary": true, "label": tx("Confirm: one is consumed" if conf else "Fuse")}
		o["out"] = res
	o["ask"] = tx("Choose the first body" if a == null else ("Choose the second: the same role" if b == null else "One climbs out"))
	for m in all:
		var t := _face(m)
		var pals := all.any(func(x): return J.t(L_GamePhasesTown.canFuse(m, x)))
		var mate := a != null and J.t(L_GamePhasesTown.canFuse(a, m))
		var first := a != null and J.eq(J.g(a, "uid"), J.g(m, "uid"))
		t["a"] = "fuse2" if mate else "fusepick"
		t["k"] = t.uid
		t["on"] = pals
		t["dim"] = a != null and not mate and not first
		t["sel"] = first or (b != null and J.eq(J.g(b, "uid"), J.g(m, "uid")))
		t["tip"] = t.name + ", " + t.title + "\n" + t.role_l + " · " + tx("Lv") + " " + str(t.lvl) + "\n" + ", ".join(PackedStringArray(J.to_array(J.g(m, "traits") if J.t(J.g(m, "traits")) else []).map(func(x): return tx(J.g(J.gi(L_GameSkillsMarket.TRAITS, x), "name")))))
		if not pals: t.tip += "\n" + tx("Constructs cannot be fused" if J.t(J.g(m, "cons")) else ("It has fused as often as it can" if J.ge(J.bor(J.g(m, "fused"), 0.0), L_GamePhasesTown.FUSE_MAX) else "No other " + J.s(J.g(J.gi(L_GameData.ROLES, J.g(m, "role")), "label")).to_lower() + " to fuse with"))
		o.tiles.append(t)
	return _done("fleshpit", o)

# ------------------------------------------------------------------ the Bone Workshop: a body on the bench, the parts beside it, your constructs below
static func workshop_html() -> String:
	var o := {"title": tx("The Bone Workshop"), "slots": [], "parts": [], "sew": [], "cut": [], "cons": []}
	L_Screens._lists.erase("ws:slots")
	var page := J.s(L_UiArmy.wsHTML())   # the web page's own pieces: its slots and constructs leave their data in _lists
	L_Screens.active = L_Screens.active.filter(func(k): return k != "ws:slots" and not str(k).begins_with("cons:"))
	if page == "": return ""
	var W = L_UiArmy.wsSt()
	var S_ := J.s(J.g(W, "s"))
	var rep = null if J.g(W, "r") == null else J.mc_find(L_GameWorkshop.consAll(), func(m = null): return J.eq(J.g(m, "uid"), J.g(W, "r")))
	for t in L_Screens._lists.get("ws:slots", {}).get("tiles", []):
		if t.a == "wsrep":
			o["done"] = {"a": t.a, "k": t.k, "on": true, "label": t.label}
			continue
		var at: int = t.label.find(": ")   # "Frame: Ember Herald (Vanguard)": the slot small, what fills it under it
		o.slots.append({"a": t.a, "k": t.k, "slot": t.label.substr(0, at) if at > 0 else t.label, "name": t.label.substr(at + 2) if at > 0 else "", "bare": t.label.substr(at + 2) == tx("empty"), "ic": t.get("ic", {}), "g": ["ws", str(t.get("g", "")).get_slice(":", 1)], "sel": t.sel, "on": t.on, "tip": t.tip if t.tip != "" else t.label})
	if rep != null:
		var T_ = L_GameWorkshop.consTier(J.g(rep, "cons"))
		o["rep"] = tx("Replacing a part of " + J.s(J.g(rep, "nick")) + ". The old part is lost. Pick the slot, then the new part.")
		o["rep_gold"] = J.n(L_GameWorkshop.CONS_REPLACE) * ((J.n(J.g(T_, "t")) if J.t(T_) else 0.0) + 1.0)
		if J.t(J.gi(L_GameWorkshop.CONS_EVO, S_)): o["rule"] = tx(L_GameWorkshop.evoRule(S_))
	var core := S_ == "co" or S_ == "c2"
	for b in L_Screens._btns(L_Screens._tree(J.s(L_UiArmy.wsPickHTML()))):
		var k := J.s(b.k)
		var t := {"a": J.s(b.a), "k": k, "on": b.get("on", true), "tip": J.s(b.label) + (("\n" + J.s(b.tip)) if J.s(b.get("tip", "")) != "" else ""), "sel": rep == null and J.eq(J.gi(W, S_), k)}
		if core:
			t["g"] = ["ws", "co"]
			t["name"] = J.s(b.label)
		else:
			t["ic"] = L_Screens._ic(L_UiIcons.ico(k))
			t["name"] = tx(k)
			t["n"] = J.n(L_GameWorkshop.partsOf(k))
		o.parts.append(t)
	if o.parts.is_empty(): o["none"] = tx(L_UiArmy.wsPickHTML())
	if not core:
		for n in J.to_array(L_GameWorkshop.sewable()):
			o.sew.append({"a": "wssew", "k": J.s(n), "ic": L_Screens._ic(L_UiIcons.ico(n)), "name": tx(n), "on": true, "sub": tx("Sew"), "tip": tx("Sew a part from " + J.s(L_GameWorkshop.partTrophies()) + " trophies:").trim_suffix(":") + " · " + tx(n)})
		var kept := _list("embalm")
		for i in kept.size():
			var c = J.g(kept[i], "c")
			if not J.t(c) or J.t(J.g(c, "boss")) or not J.t(L_GameWorkshop.kindInfo(J.g(c, "base"))): continue
			o.cut.append({"a": "wscut", "k": str(i), "ic": L_Screens._ic(L_UiIcons.ico(J.g(c, "base"), J.g(c, "rankI"), c)), "name": tx(J.g(c, "name")), "on": true, "sub": tx("Cut"),
				"tip": tx("Cut a kept body into " + ("two parts" if J.t(L_GameTown2.hasSpec("workshop", 3.0, "b")) else "a part") + ":").trim_suffix(":") + " · " + tx(J.g(c, "name"))})
	o["parts_h"] = tx("Cores" if core else "Parts")
	if rep == null and J.t(J.g(W, "fr")) and J.t(J.g(W, "ar")) and J.t(J.g(W, "hd")):
		o["body"] = L_Screens._tree(J.s(L_UiArmy.wsPreviewHTML({"fr": J.g(W, "fr"), "ar": J.g(W, "ar"), "hd": J.g(W, "hd"), "co": J.g(W, "co") if J.t(J.g(W, "co")) else "", "h2": J.g(W, "h2")})))
	var own := J.to_array(L_GameWorkshop.consAll())
	o["cons_h"] = tx("Constructs " + str(own.filter(func(m): return not J.t(J.g(m, "broken"))).size()) + "/" + J.s(L_GameWorkshop.consCap()))
	var open = J.g(rep, "uid") if rep != null else _ui("wsopen")
	var sel = J.mc_find(own, func(m = null): return J.eq(J.g(m, "uid"), open))
	if sel == null and not own.is_empty():
		var hurt := own.filter(func(m): return J.g(m, "broken") != null)
		sel = hurt[0] if not hurt.is_empty() else own[0]
	for m in own:
		var t := _face(m)
		t["a"] = "wsopen"
		t["k"] = t.uid
		t["sel"] = J.eq(m, sel)
		t["dim"] = J.g(m, "broken") != null
		t["tip"] = t.name + ", " + t.title + (("\n" + tx("Broken")) if t.dim else "")
		o.cons.append(t)
	if sel != null: o["pan"] = L_Screens._lists.get("cons:" + J.s(J.g(sel, "uid")), {})
	return _done("wboard", o)

# ------------------------------------------------------------------ the grave garden: the plots in a row, the picked one's card, the bodies to plant
static func garden_html() -> String:
	var L_ := J.to_array(L_GameGarden.gardenL())
	var plots := int(J.n(L_GameGarden.gardenPlots()))
	var o := {"title": tx("The grave garden"), "n": L_.size(), "max": plots, "plots": [], "plant": [], "free": tx("Empty plot"),
		"q": tx("Plant a kept body to let it grow: a level a day from the third day, a stage higher from the fifth, rotten from the eighth.")}
	if not J.t(L_GameGarden.gardenOpen()): return ""
	L_UiArmy.gardenHTML()   # each plot leaves its data in _lists
	L_Screens.active = L_Screens.active.filter(func(k): return not str(k).begins_with("gdn:"))
	var want = _ui("gplot")
	var sel := clampi(int(J.n(want)), 0, maxi(0, L_.size() - 1)) if want != null else 0
	for i in L_.size():
		var d: Dictionary = L_Screens._lists.get("gdn:" + str(i), {}).duplicate()
		var c = J.g(L_[i], "c")
		if i == sel: o["pan"] = d
		var words := L_Screens._words(d.get("sub", []))
		o.plots.append({"a": "gplot", "k": str(i), "ic": d.get("ic", {}), "name": tx(J.g(c, "name")), "lvl": int(J.n(J.g(c, "lvl"))), "d": d.get("d", 0.0), "rotAt": d.get("rotAt", 8.0), "st": d.get("st", 0), "rot": d.get("rot", false), "sel": i == sel, "tip": tx(J.g(c, "name")) + " · " + tx("Lv") + " " + J.s(J.g(c, "lvl")) + "\n" + words})
	if o.has("pan"): o.pan["ch"] = int(J.n(L_UiArmy.gardenChance(float(sel))))
	var kept := _list("embalm")
	for i in kept.size():
		var c = J.g(kept[i], "c")
		var room := L_.size() < plots
		o.plant.append({"a": "plant", "k": str(i), "ic": L_Screens._ic(L_UiIcons.ico(J.g(c, "base") if J.t(J.g(c, "base")) else J.g(c, "name"), J.g(c, "rankI"), c)), "name": tx(J.g(c, "name")), "sub": tx("Plant"), "on": room,
			"tip": tx(J.g(c, "name")) + " · " + tx("Lv") + " " + J.s(J.g(c, "lvl")) + "\n" + tx("kept at the Embalmery") + (("\n" + tx("Every plot is taken")) if not room else "")})
	o["plant_h"] = tx("Kept bodies")
	return _done("garden", o)
