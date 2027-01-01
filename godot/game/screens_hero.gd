# B4: the hero's six pages (Skills, Gear, Heartforge, Brewing, Scars, Purse) as boards: pictures on one side, the picked
# one's card beside them. This is the rules side: it gathers what the client draws (scripts/screens_hero.gd). The numbers
# and rules are the web pages' (ui_hero.gd); every press is one of theirs, but for mkpick "skill|...", "gear|...",
# "brew|..." and "coin|...", which only choose whose card is open.
class_name L_ScreensHero
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameAsc = preload("res://game/game_asc.gd")
const L_GameBrew = preload("res://game/game_brew.gd")
const L_GameBuilds = preload("res://game/game_builds.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameFaithStory = preload("res://game/game_faith_story.gd")
const L_GameForge = preload("res://game/game_forge.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameMakes = preload("res://game/game_makes.gd")
const L_GameMarks = preload("res://game/game_marks.gd")
const L_GamePantheon = preload("res://game/game_pantheon.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameProgression = preload("res://game/game_progression.gd")
const L_GamePurse = preload("res://game/game_purse.gd")
const L_GameRift = preload("res://game/game_rift.gd")
const L_GameRoads = preload("res://game/game_roads.gd")
const L_GameScars = preload("res://game/game_scars.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameVillages = preload("res://game/game_villages.gd")
const L_Scenes = preload("res://game/scenes.gd")
const L_Screens = preload("res://game/screens.gd")
const L_ScreensArmy = preload("res://game/screens_army.gd")
const L_UiHero = preload("res://game/ui_hero.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
const L_UiPanels = preload("res://game/ui_panels.gd")
const L_UiProgression = preload("res://game/ui_progression.gd")
const L_UiSigns = preload("res://game/ui_signs.gd")
@warning_ignore_restore("shadowed_global_identifier")

static func _ui(k: String) -> Variant:
	return J.g(L_UiIcons.ui, k)

static func tx(s) -> String:
	return L_Screens.tx(s)

static func _P() -> Dictionary:
	return J.g(L_Screens.S(), "player")

static func _town() -> bool:
	return J.eq(J.g(L_Screens.S(), "mode"), "town")

static func _n(v) -> float:
	return L_Screens._n0(v)

static func _btns(html) -> Array:   # the buttons of a piece of page, as the client presses them
	return L_Screens._btns(L_Screens._tree(J.s(html))).map(func(b):
		return {"a": J.s(b.a), "k": b.get("k"), "label": J.s(b.get("label", "")), "on": b.get("on", true), "tip": J.s(b.get("tip", ""))})

static func _words(html) -> String:   # a line of page as plain words
	return _said(L_Screens._tree("<p>" + J.s(html) + "</p>"))

static func _said(tree: Array) -> String:   # its text once: a node with runs carries its words in them
	var out := PackedStringArray()
	for n in tree:
		if not (n is Dictionary): continue
		var runs := "".join(PackedStringArray((n.get("r", []) as Array).map(func(r): return J.s(r.get("s", "")))))
		for w in [runs if runs.strip_edges() != "" else J.s(n.get("text", "")), _said(n.get("kids", []))]:
			if w.strip_edges() != "": out.append(w.strip_edges())
	return " ".join(out)

# ------------------------------------------------------------------ skills: a tab a path; the open one's five skills from the first to the last, its two capstones after them
static func skills_html() -> String:
	var P_ := _P()
	var lvl := _n(P_.get("lvl"))
	var sp := _n(P_.get("sp"))
	var mx := int(J.n(L_GameSkillsMarket.SK_MAX))
	var spent := 0
	for v in J.to_array(J.call_static("Object", "values", [P_.get("skills", {})])): spent += int(_n(v))
	var o := {"title": tx("Skills"), "sp": int(sp), "sp_w": tx("point to spend" if sp == 1.0 else "points to spend"), "paths": [],
		"q": tx("You earn one skill point each level. Active skills appear as buttons in battle (keys 4 and up). They cost mana, and their cooldowns reset every room. Passive skills always apply. Each skill has " + J.s(L_GameSkillsMarket.SK_MAX) + " ranks, and each rank needs " + J.s(L_GameSkillsMarket.SK_STEP) + " more levels than the last.")}
	if spent > 0:
		var conf := J.eq(_ui("confirm"), "skreset")
		o["reset"] = {"a": "skreset", "k": null, "on": true, "warn": conf, "label": tx("Press again to forget all skills" if conf else "Forget all"), "tip": tx("Forget all skills (" + str(spent) + " back)")}
	var tied := J.to_array(L_GameProgression.capTied())
	var lead = L_GameProgression.capPath()
	var on := J.to_array(L_GameProgression.capsOn())
	var keys := []
	var wait := ""
	var can := ""
	for p in J.keys(L_GameProgression.PATHS):
		var D_ = J.gi(L_GameProgression.PATHS, p)
		var pts := int(_n(L_GameProgression.pathPts(p)))
		var col := {"p": J.s(p), "name": tx(J.g(D_, "name")), "pts": pts, "lead": J.eq(lead, p), "skills": [], "caps": [],
			"tip": tx(J.s(J.g(D_, "name")) + " path") + ": " + tx(J.s(L_UiProgression.ptsTxt(float(pts)))) + ("\n" + tx("Followed") if J.eq(lead, p) else "")}
		if tied.size() > 1 and tied.has(p) and not J.eq(P_.get("capPath"), p) and not (J.eq(tied[0], p) and not tied.has(P_.get("capPath"))):
			col["follow"] = {"a": "cappath", "k": J.s(p), "on": true, "label": tx("Follow"), "tip": tx("Two paths hold the same points: the followed one gives its capstones.")}
		var ids := J.to_array(J.g(D_, "skills")).duplicate()
		ids.sort_custom(func(a, b): return J.n(J.g(J.gi(L_GameSkillsMarket.SKILL, a), "lv")) < J.n(J.g(J.gi(L_GameSkillsMarket.SKILL, b), "lv")))
		for id in ids:
			var s = J.gi(L_GameSkillsMarket.SKILL, id)
			var rk := int(_n(L_GameData.sk(id)))
			var req := J.n(L_GameSkillsMarket.skReq(s, rk + 1.0)) if rk < mx else 0.0
			var t := {"a": "mkpick", "k": "skill|" + J.s(id), "on": true, "id": J.s(id), "name": tx(J.g(s, "name")), "live": J.eq(J.g(s, "type"), "active"), "rk": rk, "max": mx,
				"lv": int(req) if rk < mx and lvl < req else 0, "can": rk < mx and lvl >= req and sp > 0.0, "wait": rk >= mx and not J.t(L_GameFaithStory.skMod(id))}
			t["tip"] = t.name + "\n" + tx("Active" if t.live else "Passive") + " · " + str(rk) + "/" + str(mx) + ("\n" + tx("Reach Lv " + str(t.lv)) if t.lv > 0 else "") + ("\n" + tx("Choose an upgrade:").trim_suffix(":") if t.wait else "")
			keys.append(J.s(id))
			if t.wait and wait == "": wait = J.s(id)
			if t.can and can == "": can = J.s(id)
			col.skills.append(t)
		for i in [1, 2]:
			var c := J.s(p) + str(i)
			var C = J.gi(L_GameProgression.CAPS, c)
			var clv := int(J.n(L_GameProgression.CAP_LV1 if i == 1 else L_GameProgression.CAP_LV2))
			keys.append("cap:" + c)
			col.caps.append({"a": "mkpick", "k": "skill|cap:" + c, "on": true, "i": i, "name": tx(J.g(C, "name")), "lit": on.has(c), "lv": clv, "tip": tx(J.g(C, "name")) + "\n" + (tx("Active") if on.has(c) else tx("Level " + str(clv)))})
		o.paths.append(col)
	# the ultimate and the signature
	var ulv := int(J.n(L_GamePhasesTown.ULT_LV))
	o["ult_h"] = tx("Ultimate")
	o["ult_lv"] = ulv if lvl < ulv else 0
	o["ult_q"] = tx("Soul Siphon harvests a Soul, and every elite or boss that falls gives one. With " + J.s(L_GameAsc.ultCost()) + " Souls, unleash your ultimate in battle (key R). Choose one here; you can switch for free in town.")
	o["ults"] = []
	for id in J.keys(L_GamePhasesTown.ULTS):
		keys.append("ult:" + J.s(id))
		o.ults.append({"a": "mkpick", "k": "skill|ult:" + J.s(id), "on": true, "id": J.s(id), "name": tx(J.g(J.gi(L_GamePhasesTown.ULTS, id), "name")), "lit": J.eq(P_.get("ult"), id), "off": lvl < ulv, "tip": tx(J.g(J.gi(L_GamePhasesTown.ULTS, id), "name")) + ("\n" + tx("Chosen") if J.eq(P_.get("ult"), id) else "")})
	var sg = L_GameBuilds.sgnPath()
	keys.append("sgn")
	o["sgn"] = {"a": "mkpick", "k": "skill|sgn", "on": true, "id": "sgn", "p": J.s(sg) if J.t(sg) else "", "name": tx(J.g(J.gi(L_GameBuilds.SGN, sg), "name")) if J.t(sg) else tx("Signature"), "lit": J.t(sg), "off": not J.t(sg), "tip": tx("Signature") + (": " + tx(J.g(J.gi(L_GameBuilds.SGN, sg), "name")) if J.t(sg) else "")}
	# whose card is open: at first the one with a choice waiting, then one you can learn
	var sel := L_Screens._picked("skill", keys, wait if wait != "" else can)
	for col in o.paths:
		for t in col.skills + col.caps: t["sel"] = t.k == "skill|" + sel
	for t in o.ults + [o.sgn]: t["sel"] = t.k == "skill|" + sel
	# one path is open at a time, the picked one's; a tab opens at what waits there, else at what can be learned, else at its first
	o["open"] = J.s(J.g(J.gi(L_GameProgression.CAPS, sel.substr(4)), "path")) if sel.begins_with("cap:") else ("ult" if sel.begins_with("ult:") or sel == "sgn" else _path_of(sel))
	o["tabs"] = []
	for col in o.paths:
		var w: Array = col.skills.filter(func(t): return t.wait)
		var c: Array = col.skills.filter(func(t): return t.can)
		o.tabs.append({"a": "mkpick", "k": (w + c + col.skills)[0].k, "on": true, "p": col.p, "name": col.name, "n": str(col.pts), "tip": col.tip, "lead": col.lead, "sel": o.open == col.p, "mark": "!" if not w.is_empty() else ("+" if not c.is_empty() else "")})
	var mine: Array = o.ults.filter(func(t): return t.lit)
	o.tabs.append({"a": "mkpick", "k": mine[0].k if not mine.is_empty() else o.sgn.k, "on": true, "p": "ult", "name": o.ult_h, "n": J.s(o.ult_lv) if o.ult_lv > 0 else "", "tip": o.ult_h + "\n" + o.ult_q, "lead": false, "sel": o.open == "ult", "mark": "!" if o.ult_lv == 0 and mine.is_empty() else ""})
	if sel.begins_with("cap:"): o["pan"] = _cap(sel.substr(4), on)
	elif sel.begins_with("ult:"): o["pan"] = _ult(sel.substr(4), lvl, ulv)
	elif sel == "sgn": o["pan"] = _sgn(sg, lvl)
	else: o["pan"] = _skill(sel, lvl, sp, mx)
	return L_ScreensArmy._done("skboard", o)

static func _merge(a: String, b: String) -> String:   # two texts that differ only in their numbers as one: "100% → 115%"
	var A := a.split(" ")
	var B := b.split(" ")
	if A.size() != B.size(): return ""
	var out := PackedStringArray()
	for i in A.size():
		if A[i] == B[i]:
			out.append(A[i])
			continue
		var x := A[i]
		var y := B[i]
		if not _has_digit(x) or not _has_digit(y): return ""
		var tail := ""
		while x != "" and y != "" and x.right(1) == y.right(1) and x.right(1) in [".", ",", ":", ";", ")"]:
			tail = x.right(1) + tail
			x = x.left(-1)
			y = y.left(-1)
		out.append(x + "\u00a0→\u00a0" + y + tail)
	return " ".join(out)

static func _has_digit(t: String) -> bool:
	for ch in t:
		if ch >= "0" and ch <= "9": return true
	return false

static func _path_of(id: String) -> String:
	for p in J.keys(L_GameProgression.PATHS):
		if J.to_array(J.g(J.gi(L_GameProgression.PATHS, p), "skills")).has(id): return J.s(p)
	return ""

static func _path_name(p: String) -> String:
	return tx(J.s(J.g(J.gi(L_GameProgression.PATHS, p), "name")) + " path")

static func _skill(id: String, lvl: float, sp: float, mx: int) -> Dictionary:
	var s = J.gi(L_GameSkillsMarket.SKILL, id)
	var rk := int(_n(L_GameData.sk(id)))
	var act := J.eq(J.g(s, "type"), "active")
	var p := _path_of(id)
	var o := {"kind": "skill", "id": id, "p": p, "name": tx(J.g(s, "name")), "sub": _path_name(p) + " · " + tx("Active" if act else "Passive"), "live": act, "rk": rk, "max": mx,
		"now_w": tx("Rank " + str(maxi(rk, 1))), "now": tx(J.mcall(s, "desc", [float(maxi(rk, 1))]))}
	if act:
		var cd := int(J.n(J.g(s, "cd")))
		o["mana"] = int(_n(L_GameFaithStory.skCost(s)))
		o["mana_t"] = tx("Mana cost")
		o["cd"] = cd
		o["cd_t"] = tx("cooldown " + str(cd) + (" turns" if cd > 1 else " turn"))
	if rk < mx:
		var req := J.n(L_GameSkillsMarket.skReq(s, rk + 1.0))
		var low := lvl < req
		if rk > 0:   # one text with what the next rank changes marked in it; two, where the words differ
			var next := tx(J.mcall(s, "desc", [rk + 1.0]))
			var both := _merge(o.now, next)
			if both != "":
				o["now"] = both
				o["step_w"] = tx("Rank " + str(rk)) + " → " + str(rk + 1)
			else:
				o["next_w"] = tx("Rank " + str(rk + 1))
				o["next"] = next
		o["btn"] = {"a": "learn", "k": id, "on": not low and sp > 0.0, "primary": true, "label": tx("Reach Lv " + str(int(req))) if low else tx("Rank up" if rk > 0 else "Learn"), "tip": "" if low or sp > 0.0 else tx("No skill points. You earn one each level.")}
	else: o["done"] = tx("Mastered")
	# the upgrade at the last rank: one of two, for good
	var M = J.gi(L_GameFaithStory.SKILL_MODS, id)
	var mod = L_GameFaithStory.skMod(id)
	if J.t(M):
		var ask := rk >= mx and not J.t(mod)
		o["mods_h"] = tx("Choose an upgrade:").trim_suffix(":") if ask else (tx("Upgrade") if J.t(mod) else tx("Upgrade at rank " + str(mx)))
		o["ask"] = ask
		o["mods"] = ["a", "b"].map(func(c): return {"a": "skmod", "k": id + "|" + c, "name": tx(J.gi(J.gi(M, c), 0.0)), "desc": tx(J.gi(J.gi(M, c), 1.0)), "on": ask, "sel": J.eq(mod, c), "tip": ""})
	# its rune
	if act and rk > 0:
		var cur = J.gi(_P().get("runes"), id) if J.t(_P().get("runes")) else null
		o["runes_h"] = tx("Rune")
		o["runes"] = []
		var lost := []
		for r in J.to_array(L_GameBuilds.RUNE_IDS):
			var R = J.gi(L_GameBuilds.RUNES, r)
			if not J.eq(J.g(R, "sk"), id): continue
			var own := J.t(L_GameBuilds.runeOwned(r))
			if own: o.runes.append({"a": "rune", "k": id + "|" + J.s(r), "name": tx(J.g(R, "name")), "desc": tx(J.g(R, "desc")), "on": _town(), "sel": J.eq(cur, r), "tip": ""})
			else: lost.append(tx(J.g(R, "name")))
		if o.runes.is_empty(): o["runes_no"] = tx("Not found yet")
		if not lost.is_empty(): o["runes_tip"] = tx("Not found yet") + ": " + ", ".join(PackedStringArray(lost))
	return o

static func _cap(id: String, on: Array) -> Dictionary:
	var C = J.gi(L_GameProgression.CAPS, id)
	var p := J.s(J.g(C, "path"))
	var lv := int(J.n(L_GameProgression.CAP_LV1 if id.ends_with("1") else L_GameProgression.CAP_LV2))
	var o := {"kind": "cap", "id": id, "p": p, "i": int(id.right(1)), "name": tx(J.g(C, "name")), "sub": _path_name(p) + " · " + tx("Capstone"), "lit": on.has(id), "now": tx(J.mcall(C, "desc", [])),
		"pts": int(_n(L_GameProgression.pathPts(p))), "need": int(J.n(L_GameProgression.CAP_MIN)), "pts_w": tx("Points"),
		"how": tx("Every skill belongs to a path. At level " + J.s(L_GameProgression.CAP_LV1) + " the path with the most skill points (at least " + J.s(L_GameProgression.CAP_MIN) + ") grants its first capstone, and at level " + J.s(L_GameProgression.CAP_LV2) + " its second. Forgetting skills recounts them.")}
	o["done" if o.lit else "shut"] = tx("Active") if o.lit else tx("Level " + str(lv))
	return o

static func _ult(id: String, lvl: float, ulv: int) -> Dictionary:
	var U = J.gi(L_GamePhasesTown.ULTS, id)
	var o := {"kind": "ult", "id": id, "p": "", "name": tx(J.g(U, "name")), "sub": tx("Ultimate"), "lit": J.eq(_P().get("ult"), id), "now": tx(L_GamePhasesTown.ultTxt(id)), "souls": int(J.n(L_GameAsc.ultCost())), "souls_t": tx("Souls")}
	if o.lit: o["done"] = tx("Chosen")
	else: o["btn"] = {"a": "ult", "k": id, "on": lvl >= ulv, "primary": true, "label": tx("Choose") if lvl >= ulv else tx("Reach Lv " + str(ulv)), "tip": ""}
	return o

static func _sgn(p, lvl: float) -> Dictionary:
	var slv := int(J.n(L_GameData.SGN_LV))
	var o := {"kind": "sgn", "id": "sgn", "p": J.s(p) if J.t(p) else "", "sub": tx("Signature") + (" · " + _path_name(J.s(p)) if J.t(p) else ""), "lit": J.t(p)}
	if J.t(p):
		o["name"] = tx(J.g(J.gi(L_GameBuilds.SGN, p), "name"))
		o["now"] = tx(J.mcall(J.gi(L_GameBuilds.SGN, p), "desc", []))
		o["mana"] = int(_n(L_GameData.SGN_COST))
		o["mana_t"] = tx("Mana cost")
		o["how"] = tx("once a room") + " · " + tx("key T")
		o["done"] = tx("Active")
	else:
		o["name"] = tx("Signature")
		o["now"] = tx("At level " + str(slv) + " the path with the most skill points (at least " + J.s(L_GameProgression.CAP_MIN) + ") gives its signature: one active, " + J.s(L_GameData.SGN_COST) + " mana, once a room." if lvl < slv else "Spend at least " + J.s(L_GameProgression.CAP_MIN) + " points in one path to gain its signature.")
		o["shut"] = tx("Level " + str(slv))
	return o

# ------------------------------------------------------------------ gear: what you wear round your figure, the open piece's card under it, the bag beside them
static func gear_html() -> String:
	var S_ := L_Screens.S()
	var eq = S_.get("equip")
	var inv := J.to_array(L_UiHero.sortedBag())
	var work := J.t(L_GamePhasesTown.workOpen())
	var o := {"title": tx("Gear"), "worn": [], "bag": [], "held": int(_n(J.length_(S_.get("inv")))), "cap": int(J.n(L_GameData.bagMax())), "bag_h": tx("Bag"),
		"q": tx("Uniques ignore the bag limit. Green lines are bonus rolls.") + " " + tx("Press a piece to open its card. Drag it onto your figure to wear it, or off it to put it in the bag.")}
	if work:
		o["dust"] = _n(S_.get("dust"))
		o["dust_t"] = tx("Bone dust")
	var keys := []
	var first := ""
	for sl in J.to_array(L_GameData.GEAR_SLOTS):
		var it = J.gi(eq, sl)
		var k := "w:" + J.s(sl)
		keys.append(k)
		var t := _tile(it, "gear|" + k) if J.t(it) else {"a": "mkpick", "k": "gear|" + k, "on": true, "g": ["hf", "gear:" + J.s(sl)], "tip": tx("No " + J.s(J.gi(L_GameData.SLOTS, sl)).to_lower() + " equipped."), "name": "", "empty": true}
		t["slot"] = J.s(sl)
		t["slot_w"] = tx(J.gi(L_GameData.SLOTS, sl))
		o.worn.append(t)
		if J.t(it) and first == "": first = k
	# the bag, in its order; a slot's sign keeps only its pieces
	var only := J.s(J.g(L_Scenes.VIEW, "bag")) if J.t(J.g(L_Scenes.VIEW, "bag")) else "all"
	var waits := ""
	for it in inv:
		var sl := J.s(J.g(J.gi(L_GameData.ITEM, J.g(it, "id")), "slot"))
		var k := "b:" + J.s(J.g(it, "u"))
		if only != "all" and sl != only: continue
		keys.append(k)
		if waits == "" and not J.t(J.gi(eq, sl)): waits = k
		var t := _tile(it, "gear|" + k)
		t["slot"] = sl
		t["u"] = J.s(J.g(it, "u"))
		o.bag.append(t)
	if _town() and S_.get("behind") is Array and not S_.behind.is_empty():   # what the bag had no room for: tiles as in the bag, each pressed to take it
		o["behind_h"] = tx("Left behind")
		o["behind"] = []
		for i in S_.behind.size():
			var e: Dictionary = S_.behind[i]
			var t := _tile(e if e.has("id") else {"id": L_GameRift.rb_id(e.rb[1])}, str(i))
			t.merge({"a": "takeleft", "sel": false}, true)
			t["tip"] += "\n" + (tx("Riftborn") + "\n" if e.has("rb") else "") + tx("Press to put it in your bag")
			o.behind.append(t)
	if waits != "": first = waits   # something to wear where nothing is worn
	if first == "" and not keys.is_empty(): first = keys[0]
	if o.bag.is_empty(): o["none"] = tx("Empty. Kill things and clear rooms to fill it.") if inv.is_empty() else tx("No " + J.s(J.gi(L_GameData.SLOTS, only)).to_lower() + " pieces in the bag.")
	if not inv.is_empty():
		var by := J.s(_ui("sort")) if J.t(_ui("sort")) else "tier"
		o["sorts"] = J.keys(L_UiPanels.BAG_SORTS).map(func(k): return {"a": "sort", "k": J.s(k), "g": J.s(k), "on": true, "sel": J.s(k) == by, "tip": tx("Sort") + ": " + tx(J.gi(L_UiPanels.BAG_SORTS, k))})
		o["shows"] = [{"a": "bagsl", "k": "all", "g": "all", "on": true, "sel": only == "all", "tip": tx("All")}] + J.to_array(L_GameData.GEAR_SLOTS).map(func(k): return {"a": "bagsl", "k": J.s(k), "g": "gear:" + J.s(k), "on": true, "sel": only == J.s(k), "tip": tx(J.gi(L_GameData.SLOTS, k))})
		o["bulk"] = _btns("<div>" + J.s(L_UiHero.junkHTML()) + J.s(L_UiHero.salvJunkHTML()) + J.s(L_UiHero.tierBulkHTML("salv")) + "</div>")
	o["sets"] = _sets()
	if _town() and J.t(L_GamePhasesTown.townOpen()):
		o["los_h"] = tx("Loadouts")
		o["los"] = []
		for i in int(J.n(L_GamePhasesTown.LOADOUT_N)):
			keys.append("l:" + str(i))
			var full := J.t(_lo(i))
			o.los.append({"a": "mkpick", "k": "gear|l:" + str(i), "on": true, "name": _lo_name(i), "empty": not full, "i": i + 1, "tip": _lo_name(i) + ("" if full else "\n" + tx("Empty"))})
	# whose card is open; a piece just put on or taken off keeps it
	var want := J.s(J.gi(_ui("mkp"), "gear")) if J.t(_ui("mkp")) else ""
	if want.begins_with("b:") and not keys.has(want):
		for sl in J.to_array(L_GameData.GEAR_SLOTS):
			if J.t(J.gi(eq, sl)) and "b:" + J.s(J.g(J.gi(eq, sl), "u")) == want: first = "w:" + J.s(sl)
	var sel := L_Screens._picked("gear", keys, first)
	for t in o.worn + o.bag + o.get("los", []): t["sel"] = t.k == "gear|" + sel
	if sel.begins_with("l:"): o["pan"] = _loadout(int(sel.substr(2)))
	elif sel != "":
		var it = J.gi(eq, sel.substr(2)) if sel.begins_with("w:") else J.mc_find(inv, func(x = null): return "b:" + J.s(J.g(x, "u")) == sel)
		if J.t(it): o["pan"] = _item(it, sel.substr(2) if sel.begins_with("w:") else "")
		else: o["pan"] = {"kind": "none", "slot": sel.substr(2), "t": tx("No " + J.s(J.gi(L_GameData.SLOTS, sel.substr(2))).to_lower() + " equipped.")}
	return L_ScreensArmy._done("gearb", o)

static func _tile(it, k: String) -> Dictionary:   # a piece as a picture: its marks in the corners, its name and numbers on hover
	var h := L_Screens._item_head(it)
	return {"a": "mkpick", "k": k, "on": true, "ic": h.ic, "name": h.name, "tier": h.tier, "lk": h.lk, "uq": h.uq, "gem": J.t(J.g(it, "so")), "aw": J.s(J.gi(L_GamePhasesTown.AWAKEN_RN, J.g(it, "aw"))) if J.t(J.g(it, "aw")) else "",
		"tip": h.name + "\n" + " · ".join(PackedStringArray(h.tags)) + "\n" + _words(L_UiSigns.spelled(J.s(L_UiPanels.statsHTML(J.gi(L_GameData.ITEM, J.g(it, "id")), it)), " · ")).trim_prefix("· ")}

static func _item(it, worn: String) -> Dictionary:   # the open piece: its lines, what it changes, what can be done with it
	var o := L_Screens.item(it, worn == "")
	var d = J.gi(L_GameData.ITEM, J.g(it, "id"))
	var u := J.s(J.g(it, "u"))
	o["kind"] = "item"
	o["lk"] = J.t(J.g(it, "lk"))
	o["btns"] = []
	o["rows"] = []
	if not _town(): return o
	if worn != "": o.btns.append({"a": "unequip", "k": worn, "on": true, "label": tx("Unequip")})
	else: o.btns.append({"a": "equip", "k": u, "on": true, "primary": true, "label": tx("Swap" if J.t(J.gi(J.g(L_Screens.S(), "equip"), J.g(d, "slot"))) else "Equip")})
	# the workbench: what works on a bonus line stands in that line's row, the rest beside Equip
	var by := {}
	var opened := false
	for b in _btns("<div>" + J.s(L_UiPanels.reforgeBtn(it)) + "</div>"):
		if b.a in ["ench", "hfsw"]:
			opened = J.eq(_ui(b.a), J.g(it, "u")) and b.on
			b["sel"] = opened
		if b.a in ["enchline", "temper", "hfswap"]:
			var at: String = J.s(b.k).split("|")[1]
			if b.a == "enchline": b["label"] = _words("Re-roll &middot; " + J.s(L_UiPanels.dust(L_GamePhasesTown.enchCost(it))))
			if not by.has(at): by[at] = []
			by[at].append(b)
		elif b.a == "enchadd": o["add"] = b
		else: o.btns.append(b)
	var ro = J.g(it, "ro") if J.t(J.g(it, "ro")) else []
	if opened: o["body"] = []   # at the workbench the card is its bonus lines
	if opened and J.eq(_ui("hfsw"), J.g(it, "u")):   # a second heart: the line that goes, and what can come in its place
		var mkp = _ui("mkp")
		var out := clampi(int(J.s(mkp.get("hfr", "0"))) if mkp is Dictionary else 0, 0, maxi(0, J.length_(ro) - 1))
		var sw := {"out": {"id": "lines", "tiles": []}, "in": {"id": "lines", "tiles": []}, "h1": tx("Line to give up"), "h2": tx("Line to put in")}
		for i in J.length_(ro):
			sw["out"].tiles.append({"a": "mkpick", "k": "hfr|" + str(i), "on": true, "sel": i == out, "g": ["hf", "st:" + J.s(ro[i][0])], "name": _words(L_UiPanels.statTxt(ro[i][0], ro[i][1])), "tip": ""})
		for b in by.get(str(out), []):
			var k: String = J.s(b.k).split("|")[2]
			sw["in"].tiles.append({"a": "hfswap", "k": b.k, "on": b.on, "sel": false, "g": ["hf", "st:" + k], "name": _words(L_UiPanels.statTxt(k, L_GameForge.hfLineVal(L_GameForge.hfInfo(J.g(it, "hf")), k))), "tip": tx("Costs one heart")})
		o["swap"] = sw
	elif opened:
		for i in J.length_(ro):
			o.rows.append({"t": _words(L_UiPanels.statTxt(ro[i][0], ro[i][1])), "best": tx("at its best") if L_GamePhasesTown.temperTo(it, float(i)) == null and J.eq(_ui("ench"), J.g(it, "u")) else "", "btns": by.get(str(i), [])})
		if o.rows.is_empty() and not o.has("add"): o["note"] = tx("Common gear has no room for a bonus line.")
	if worn == "" and not J.t(J.g(d, "uq")):
		o["lock"] = {"a": "lock", "k": u, "g": "lock", "on": true, "sel": o.lk, "tip": tx("Locked: never sold, salvaged or discarded. Press to unlock." if o.lk else "Lock it so it is never sold, salvaged or discarded")}
		if not o.lk:
			if J.t(L_GamePhasesTown.workOpen()): o["salv"] = {"a": "salvage", "k": u, "g": "salv", "on": true, "n": _n(L_GamePhasesTown.dustValue(it)), "tip": tx("Break it into bone dust") + ": " + J.s(L_GamePhasesTown.dustValue(it))}
			var conf := J.eq(_ui("confirm"), "d" + u)
			o["toss"] = {"a": "discard", "k": u, "g": "toss", "on": true, "warn": conf, "tip": tx("Press again to discard" if conf else "Discard")}
	return o

static func _sets() -> Array:   # the sets two or three worn pieces wake
	var out := []
	for i in J.length_(L_GameGateRules.SET_NAMES):
		var c := int(_n(L_GameGateRules.setCount(float(i))))
		if c < 2: continue
		var B = J.gi(L_GameGateRules.SET_BONUS, float(i))
		out.append({"n": tx(J.s(J.gi(L_GameGateRules.SET_NAMES, float(i))) + " set"), "c": c, "tip": "2: " + _words(L_GamePlayer.buffTxt(J.gi(B, 2.0))) + "\n3: " + _words(J.s(L_GamePlayer.buffTxt(J.gi(B, 3.0))) + L_GameMakes.set_txt(float(i)))})
	for i in J.length_(L_GameGateRules.USET):
		var c := int(_n(L_GameGateRules.usetCount(float(i))))
		if c < 2: continue
		var U = J.gi(L_GameGateRules.USET, float(i))
		out.append({"n": tx(J.g(U, "name")), "c": c, "uq": true, "tip": "2: " + _words(L_GamePlayer.buffTxt(J.gi(J.g(U, "b"), 2.0))) + "\n3: " + _words(L_GamePlayer.buffTxt(J.gi(J.g(U, "b"), 3.0)))})
	return out

static func _lo(i: int) -> Variant:   # what a loadout holds, or null
	var L_ = J.g(L_Screens.S(), "loadouts")
	return J.g(L_[i], "s") if L_ is Array and i < L_.size() and J.t(L_[i]) else null

static func _lo_name(i: int) -> String:   # the name you gave it, or its number
	var L_ = J.g(L_Screens.S(), "loadouts")
	var n := J.s(L_GamePhasesTown.loadoutName(float(i)))
	return n if L_ is Array and i < L_.size() and J.t(J.g(L_[i], "n")) else tx(n)

static func _loadout(i: int) -> Dictionary:   # the open loadout: its three pieces, how many of the dead, use or save over it
	var s = _lo(i)
	var k := str(i)
	var conf := J.eq(_ui("confirm"), "lo" + k)
	var o := {"kind": "lo", "i": i + 1, "name": _lo_name(i), "empty": not J.t(s), "gear": [], "btns": [
		{"a": "louse", "k": k, "on": J.t(s), "primary": true, "label": tx("Use")},
		{"a": "losave", "k": k, "on": true, "warn": conf, "label": tx("Confirm" if conf else "Save here"), "tip": tx("Saves what you wear and who is in your army")},
		{"a": "loreno", "k": k, "on": true, "label": tx("Rename")}]}
	if J.t(s):
		for sl in J.to_array(L_GameData.GEAR_SLOTS):
			var g = J.gi(J.g(s, "gear"), sl) if J.t(J.g(s, "gear")) else null
			var d = J.gi(L_GameData.ITEM, g[1]) if g is Array and g.size() > 1 else null
			o.gear.append({"ic": L_Screens._ic(L_UiPanels.iico(d)), "name": tx(J.g(d, "name"))} if J.t(d) else {"g": ["hf", "gear:" + J.s(sl)], "name": tx(J.gi(L_GameData.SLOTS, sl))})
		o["army"] = tx(str(int(_n(J.length_(J.g(s, "army"))))) + " in the army")
	else: o["t"] = tx("Empty")
	if J.eq(_ui("lren"), float(i)):
		var typed = _ui("lrn")
		o["rest"] = L_Screens._tree("<div class=\"rn-row\"><input id=\"lrn\" class=\"rn-in\" maxlength=\"" + J.s(L_GamePhasesTown.NICK_MAX) + "\" value=\"" + J.s(L_GamePhasesTown.cleanNick(o.name if typed == null else typed)) + "\" aria-label=\"New name for " + o.name + "\"><button class=\"btn small primary\" data-a=\"loren\" data-k=\"" + k + "\">Save</button><button class=\"btn small\" data-a=\"lorenx\">Cancel</button></div>")
	return o

# ------------------------------------------------------------------ the Heartforge: a heart, a place, its lines; on the anvil beside them what they make
static func forge_html() -> String:
	var hs := J.to_array(L_GameForge.hfHearts())
	var full := L_Screens.bag_full()
	var o := {"title": tx("The Heartforge"), "steps": [], "side": [],
		"q": tx("A boss, warden, secret master or Hunger heart, gold and bone dust forge a piece of its set in the slot you pick, with the bonus lines you choose from the boss's six, at the top of their range. Secret masters and the Hunger add a minor power. Reforging keeps the lines; a second heart swaps one.")}
	if hs.is_empty(): o["empty"] = tx("You hold no heart that the forge can use yet.")
	else: _anvil(o, hs, full)
	if J.t(L_GamePurse.PURSE_ON): _side_forges(o)
	return L_ScreensArmy._done("hfboard", o)

static func _anvil(o: Dictionary, hs: Array, full: bool) -> void:
	var boss = _ui("hfB") if hs.has(L_GameForge.hfKey(_ui("hfB"))) else J.mc_slice(hs[0], 2.0)
	var I = L_GameForge.hfInfo(boss)
	var slot := J.s(_ui("hfS")) if J.t(J.gi(L_GameData.SLOTS, _ui("hfS"))) else "weapon"
	var ok := J.to_array(L_GameForge.hfLinesFor(boss, slot))
	var pw = J.g(I, "pw")
	var want := int(J.n(J.g(I, "n")) - (1.0 if J.t(pw) else 0.0))
	var sel := J.to_array(_ui("hfL") if J.t(_ui("hfL")) else []).filter(func(k): return ok.has(k)).slice(0, want)
	var tro = J.g(L_Screens.S(), "trophies")
	o.steps.append({"h": tx("Heart"), "id": "heart", "tiles": hs.map(func(k):
		var b := J.s(k).substr(2)
		return {"a": "hfb", "k": b, "on": true, "sel": b == J.s(boss), "ic": L_Screens._ic(L_UiIcons.ico(b)), "name": tx(b), "n": _n(J.gi(tro, k)), "tip": tx(J.g(J.gi(L_GameSkillsMarket.TROPHY, k), "name")) + " ×" + J.s(J.gi(tro, k))})})
	o.steps.append({"h": tx("Slot"), "id": "slot", "tiles": J.to_array(L_GameData.GEAR_SLOTS).map(func(k): return {"a": "hfs", "k": J.s(k), "on": true, "sel": J.s(k) == slot, "g": ["hf", "gear:" + J.s(k)], "name": tx(J.gi(L_GameData.SLOTS, k)), "tip": tx(J.gi(L_GameData.SLOTS, k))})})
	o.steps.append({"h": tx("Bonus lines") + " · " + str(sel.size()) + "/" + str(want), "id": "lines", "tiles": ok.map(func(k): return {"a": "hfl", "k": J.s(k), "on": true, "sel": sel.has(k), "g": ["hf", "st:" + J.s(k)], "name": _words(L_UiPanels.statTxt(k, L_GameForge.hfLineVal(I, k))), "tip": ""})})
	var c = L_GameForge.hfCost(boss)
	var conf := J.eq(_ui("confirm"), "hf")
	var gd := _n(J.g(c, "g"))
	var du := _n(J.g(c, "d"))
	var why := ""
	if full: why = tx("Your bag is full.")
	elif sel.size() < want: why = tx("Pick " + str(want) + (" lines" if want > 1 else " line"))
	var A := {"ic": L_Screens._ic(L_UiIcons.ico(boss)), "boss": tx(boss), "slot": slot, "slot_w": tx(J.gi(L_GameData.SLOTS, slot)), "want": want, "gold": gd, "dust": du, "poor": L_Screens.gold_n() < gd, "poor_d": _n(J.g(L_Screens.S(), "dust")) < du,
		"rank": J.s(J.gi(L_GameData.RANKS, J.g(I, "set"))), "ri": int(_n(J.g(I, "set"))), "socks": sel.map(func(k): return {"g": "st:" + J.s(k), "t": _words(L_UiPanels.statTxt(k, L_GameForge.hfLineVal(I, k)))}), "why": why,
		"btn": {"a": "hforge", "k": null, "on": J.t(L_GameForge.hfCan(boss, slot, sel)) and not full, "primary": true, "warn": J.t(L_GameForge.hfGuard(boss)), "label": tx("Press again") if conf else tx("Forge"), "tip": tx("Press again: a unique you hold still needs this heart") if conf or J.t(L_GameForge.hfGuard(boss)) else tx(L_Screens.BAG_FULL) if full else ""}}
	if conf: A["why"] = A.btn.tip
	if J.t(pw): A["pw"] = {"n": tx(J.g(J.gi(L_GameForge.HF_POW, pw), "name")), "d": tx(J.g(J.gi(L_GameForge.HF_POW, pw), "desc"))}
	o["anvil"] = A

static func _side_forges(o: Dictionary) -> void:   # the abyssal and the Delver forge, once you hold what they take
	var places := func(a: String, pre: String, why: Callable) -> Array:
		return J.to_array(L_GameData.GEAR_SLOTS).map(func(sl):
			var w = why.call(sl)
			return {"a": a, "k": J.s(sl) + pre, "g": "gear:" + J.s(sl), "on": not J.t(w), "label": tx(J.gi(L_GameData.SLOTS, sl)), "tip": tx(J.gi(L_GameData.SLOTS, sl)) + ("\n" + tx(w) if J.t(w) else "")})
	if J.t(L_GamePurse.psAbyss()):
		var f := {"h": tx("Abyssal forge"), "coin": "abyss", "have": int(J.n(L_GamePurse.psAbyss())), "need": int(J.n(L_GamePurse.PS_AB_N)), "gold": _n(L_GamePurse.PS_AB_G), "tip": tx("Abyssal trophies"), "q": tx("Throne of Ash gear with one abyssal line"), "lines": []}
		for l in J.keys(L_GamePurse.ABYSS_LINE):
			f.lines.append({"n": tx(J.g(J.gi(L_GamePurse.ABYSS_LINE, l), "name")), "d": tx(J.g(J.gi(L_GamePurse.ABYSS_LINE, l), "d")), "tiles": places.call("psab", "|" + J.s(l), func(sl): return L_GamePurse.psAbyssWhy(sl, l))})
		o.side.append(f)
	if J.t(L_GamePurse.psSeals()):
		o.side.append({"h": tx("Delver forge"), "coin": "seal", "have": int(J.n(L_GamePurse.psSeals())), "need": int(J.n(L_GamePurse.PS_DV_N)), "gold": _n(L_GamePurse.psDvG()), "tip": tx("Delver seals"),
			"q": tx("Two worn: +" + J.s(L_GamePurse.PS_DV_ROAD) + "% damage on the roads and map sites. Three: crypt traps fire again at half, and delvers repelled leave a seal and +" + J.s(L_GamePurse.PS_DV_RP) + " research points more."),
			"lines": [{"n": tx(J.g(J.gi(L_GameData.DUNGEONS, L_GamePurse.psDvGate()), "name")), "d": tx("Gear of this gate with the Delver mark"), "tiles": places.call("psdv", "", func(sl): return L_GamePurse.psDvWhy(sl))}]})

# ------------------------------------------------------------------ brewing: the vessels on their shelves, the open recipe beside them
static func brew_html() -> String:
	var hearts := 0
	for x in J.to_array(L_GameBrew.spareHearts()): hearts += int(_n(x[1]))
	var o := {"title": tx("Brewing"), "parts": [], "secs": [],
		"q": tx("Recipes take trophy parts of a role (the part words: Fang, Hide, Relic...) from a gate or deeper, plus a little gold. Tower trophies count as the deepest gate. Oils, incense and charms wait in your stash for the Gates page, banners for tonight's raids; draughts go on your belt.")}
	for r in ["striker", "reaper", "mender", "vanguard"]:
		o.parts.append({"role": r, "n": int(_n(L_GameBrew.partCount(r, 0.0))), "tip": tx(J.g(J.gi(L_GameData.ROLES, r), "label")) + ": " + tx("trophy parts")})
	o.parts.append({"role": "heart", "n": hearts, "tip": tx("spare hearts")})
	var keys := []
	var first := ""
	for kind in J.to_array(L_GameBrew.BREW_KINDS):
		var sec := {"h": tx(J.gi(L_GameBrew.BREW_KIND_NAME, kind)), "kind": J.s(kind), "tiles": []}
		for id in J.to_array(L_GameBrew.BREW_IDS):
			var B = J.gi(L_GameBrew.BREWS, id)
			if not J.eq(J.g(B, "kind"), kind): continue
			var can := J.t(L_GameBrew.brewCan(id))
			keys.append(J.s(id))
			if can and first == "": first = J.s(id)
			var n := _brew_n(id, B)
			sec.tiles.append({"a": "mkpick", "k": "brew|" + J.s(id), "on": true, "kind": J.s(kind), "name": tx(J.g(B, "name")), "have": n[0], "cap": n[1], "can": can, "tip": tx(J.g(B, "name")) + " · " + str(n[0]) + "/" + str(n[1]) + "\n" + tx(J.g(B, "desc"))})
		o.secs.append(sec)
	var sel := L_Screens._picked("brew", keys, first)
	for sec in o.secs:
		for t in sec.tiles: t["sel"] = t.k == "brew|" + sel
	var B = J.gi(L_GameBrew.BREWS, sel)
	var n := _brew_n(sel, B)
	var gd := _n(L_GameBrew.brewGold(sel))
	var pan := {"kind": J.s(J.g(B, "kind")), "name": tx(J.g(B, "name")), "desc": tx(J.g(B, "desc")), "have": n[0], "cap": n[1], "stock_w": tx("In your stash" if not J.t(J.g(B, "belt")) else "On your belt"), "needs": [], "gold": gd, "poor": L_Screens.gold_n() < gd,
		"btn": {"a": "brewx", "k": sel, "on": J.t(L_GameBrew.brewCan(sel)), "primary": true, "label": tx("Brew") if n[0] < n[1] else tx("Full"), "tip": ""}}
	if J.t(J.g(B, "hearts")): pan.needs.append({"role": "heart", "w": tx("spare hearts"), "have": hearts, "need": int(J.n(J.g(B, "hearts")))})
	else:
		var P_ = L_GamePantheon.granary(B)
		for r in J.keys(P_): pan.needs.append({"role": J.s(r), "w": tx(J.g(J.gi(L_GameData.ROLES, r), "label")), "have": int(_n(L_GameBrew.partCount(r, J.g(B, "g")))), "need": int(J.n(J.gi(P_, r)))})
		if J.t(J.g(B, "g")): pan["from"] = tx("Parts from a gate of rank " + J.s(J.gi(L_GameData.RANKS, J.g(B, "g"))) + " or deeper")
	o["pan"] = pan
	return L_ScreensArmy._done("brboard", o)

static func _brew_n(id, B) -> Array:   # how many you hold, how many you can
	if J.t(J.g(B, "belt")): return [int(_n(J.gi(J.g(L_Screens.S(), "belt"), J.g(B, "belt")))), int(J.n(L_GameBrew.beltMax()))]
	return [int(_n(L_GameBrew.stashN(id))), int(J.n(L_GameBrew.BREW_STASH))]

# ------------------------------------------------------------------ scars: a line each, what it takes against what it gives, what can be done about it; your deaths on a meter
static func scars_html() -> String:
	var L_ := J.to_array(L_GameScars.scarsL()) if J.t(L_GameScars.SCAR_ON) else []
	var p = _P().get("scarP") if J.t(L_GameScars.SCAR_ON) else null
	var o := {"title": tx("Scars"), "n": L_.size(), "max": int(J.n(L_GameScars.SCAR_MAX)), "rows": [], "deaths": int(_n(L_GamePlayer.T_("deaths"))), "deaths_w": tx("Deaths"), "bane_w": tx("Bane"), "boon_w": tx("Boon"),
		"q": tx("A fall can leave a scar, with a bane and a boon. The Temple heals it, deepening makes both stronger, and a boss's heart turns a boss's scar into a Mark of Survival.")}
	if L_.is_empty() and not J.t(p):
		o["empty"] = tx("No scars.")
		return L_ScreensArmy._done("scboard", o)
	o["marks"] = [{"n": int(J.n(L_GameScars.SCAR_M_DEEP)), "t": tx("Deepen")}, {"n": int(J.n(L_GameScars.SCAR_M_RIT)), "t": tx("Ritual")}, {"n": int(J.n(L_GameScars.SCAR_M_NAME)), "t": tx("Death knows your name: +" + J.s(L_GameScars.SCAR_NAME_HP) + "% max HP")}]
	if J.t(p):
		o["new"] = _scar(p)
		o["new_h"] = tx("The fall left a sixth scar. Replace one below, or let it fade.")
		o["fade"] = {"a": "scfd", "k": null, "on": true, "label": tx("Let it fade")}
	for i in L_.size():
		var s = L_[i]
		var r := _scar(s)
		var k := str(i)
		r["orders"] = []
		if J.t(p): r.orders.append({"a": "scrp", "k": k, "g": "swap", "label": tx("Replace"), "on": not J.eq(J.g(L_Screens.S(), "mode"), "battle"), "warn": true, "tip": tx("Replace with " + J.s(J.g(J.gi(L_GameScars.SCARS, J.g(p, "k")), "name")))})
		if _town():
			var hw = L_GameScars.scarHealWhy(float(i))
			r.orders.append({"a": "schl", "k": k, "g": "heal", "label": tx("Heal"), "on": not J.t(hw), "price": _n(L_GameScars.scarHealG()), "coin": "gold", "tip": tx("Heal") + " · " + J.num_s(_n(L_GameScars.scarHealG())) + " " + tx("gold") + ("\n" + tx(hw) if J.t(hw) else "")})
			var dw = L_GameScars.scarDeepWhy(float(i))
			var free := J.t(L_GameScars.scarFreeDeep())
			r.orders.append({"a": "scdp", "k": k, "g": "deep", "label": tx("Deepen"), "on": not J.t(dw), "sub": "" if free else tx(J.s(L_GameScars.SCAR_TRO) + " trophies"), "tip": tx("Deepen") + ("" if free else " · " + tx(J.s(L_GameScars.SCAR_TRO) + " trophies")) + ("\n" + tx(dw) if J.t(dw) else "")})
			if r.boss:
				var rw = L_GameScars.scarRitWhy(float(i))
				r.orders.append({"a": "scrt", "k": k, "g": "rit", "label": tx("Ritualize"), "on": not J.t(rw), "sub": tx("a heart"), "tip": tx("Ritualize") + " · " + tx("a heart") + ("\n" + tx(rw) if J.t(rw) else "")})
		o.rows.append(r)
	return L_ScreensArmy._done("scboard", o)

static func _scar(s) -> Dictionary:
	var D_ = J.gi(L_GameScars.SCARS, J.g(s, "k"))
	var o := {"name": tx(L_GameMarks.scarName(s)), "from": tx("From " + J.s(J.g(D_, "from")) + ", day " + J.s(J.g(s, "day")) + "."), "bane": tx(L_GameScars.scarLine(s, "bane")), "boon": tx(L_GameScars.scarLine(s, "boon")),
		"deep": J.t(J.g(s, "deep")), "rit": J.t(J.g(s, "rit")), "boss": J.t(J.g(D_, "boss")), "tags": []}
	if J.t(J.g(s, "av")): o.tags.append(tx("Avenged"))
	if o.rit: o.tags.append(tx("Mark of Survival"))
	elif o.deep: o.tags.append(tx("deepened"))
	return o

# ------------------------------------------------------------------ the purse: every coin as a tile, the open one's ways in and out beside them
static func purse_html() -> String:
	var o := {"title": tx("The Purse"), "coins": [],
		"q": tx("Every currency you hold, where it comes from and where it goes. Most can pay part of a price outside their home: look for a second price on the Forge, the Library, the Yard, the crypt, the garden, the Memorial and the black market.")}
	var on := J.t(L_GamePurse.PURSE_ON)
	var L_ := J.to_array(L_GamePurse.PURSE).filter(func(C): return on or J.s(J.g(C, "k")) in ["gold", "dust"])
	var sel := L_Screens._picked("coin", L_.map(func(C): return J.s(J.g(C, "k"))))
	for C in L_:
		var k := J.s(J.g(C, "k"))
		var n := _n(J.mcall(C, "held", []))
		var off := J.t(J.g(C, "on")) and not J.t(J.mcall(C, "on", []))
		var cap := int(J.n(L_GameRoads.ORE_HOLD if k == "ore" else L_GameVillages.VIL_SALT_MAX)) if k in ["ore", "salt"] else 0
		var t := {"a": "mkpick", "k": "coin|" + k, "on": true, "c": k, "name": tx(J.g(C, "name")), "v": n, "cap": cap, "off": off or n <= 0.0, "sel": k == sel, "tip": tx(J.g(C, "name")) + (("\n" + tx("Not met yet")) if n <= 0.0 and not off else "")}
		o.coins.append(t)
		if k != sel: continue
		var pan := {"c": k, "name": t.name, "v": n, "cap": cap, "in_w": tx("Comes from"), "out_w": tx("Goes to"), "src": J.to_array(J.g(C, "src")).map(func(x): return tx(x[0])), "sink": J.to_array(J.g(C, "sink")).map(func(x): return tx(x[0]))}
		if off: pan["note"] = tx("off")
		if on and k in ["shards", "tok", "ess", "parts", "ore", "salt"]: pan["worth"] = {"w": tx("Worth about"), "n": _n(J.gi(L_GamePurse.PURSE_VAL, k)), "tip": tx("Rough value in gold, as the black market weighs it")}
		if k == "parts":
			var P_ = J.g(L_Screens.S(), "parts")
			pan["held"] = J.keys(P_).filter(func(x): return _n(J.gi(P_, x)) > 0.0).map(func(x): return {"ic": L_Screens._ic(L_UiIcons.ico(x)), "name": tx(x), "n": _n(J.gi(P_, x)), "tip": tx(x)}) if J.t(P_) else []
			if _town():
				pan["cloth"] = _btns(L_UiPanels.psClothHTML())
				pan["cloth_h"] = tx("Banner cloth (" + J.s(L_GamePurse.PS_CLOTH) + " parts)")
		o["pan"] = pan
	return L_ScreensArmy._done("purseb", o)
