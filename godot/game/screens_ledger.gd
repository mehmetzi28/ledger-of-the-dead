# B5: the Ledger's six pages (Story, Memorial, Collection, Records, Bestiary, Codex): pictures to pick on one side, the
# picked one's page beside them. This is the rules side: it gathers what the client draws (scripts/screens_ledger.gd).
# The numbers and words are the web pages' (ui_ledger.gd, ui_codex.gd). Every press is one of theirs, but for those that
# only pick what is open: mkpick "section|key" (a passage, a stone, a title, a creature, a view of the Records).
# The old History and How I play tabs are views of the Records here, and How to play is a page of the Codex.
class_name L_ScreensLedger
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameArmy = preload("res://game/game_army.gd")
const L_GameCollection = preload("res://game/game_collection.gd")
const L_GameCuts = preload("res://game/game_cuts.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameDead = preload("res://game/game_dead.gd")
const L_GameFaithStory = preload("res://game/game_faith_story.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameLastPage = preload("res://game/game_last_page.gd")
const L_GameLines = preload("res://game/game_lines.gd")
const L_GameLost = preload("res://game/game_lost.gd")
const L_GameModes = preload("res://game/game_modes.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameRivalTrials = preload("res://game/game_rival_trials.gd")
const L_GameSiege2 = preload("res://game/game_siege2.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameTale = preload("res://game/game_tale.gd")
const L_PageReader = preload("res://game/page_reader.gd")
const L_Scenes = preload("res://game/scenes.gd")
const L_Screens = preload("res://game/screens.gd")
const L_UiCodex = preload("res://game/ui_codex.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
const L_UiLedger = preload("res://game/ui_ledger.gd")
const L_UiPanels = preload("res://game/ui_panels.gd")
const L_UiRivalTrials = preload("res://game/ui_rival_trials.gd")
const L_UiScreens = preload("res://game/ui_screens.gd")
const L_UiValley = preload("res://game/ui_valley.gd")
@warning_ignore_restore("shadowed_global_identifier")

static func _ui(k: String) -> Variant:
	return J.g(L_UiIcons.ui, k)

static func _pick(sec: String, k) -> void:
	var mkp = _ui("mkp")
	if not (mkp is Dictionary): mkp = {}
	mkp[sec] = J.s(k)
	J.sk(L_UiIcons.ui, "mkp", mkp)

static func tx(s) -> String:
	return L_Screens.tx(s).strip_edges()

static func _i(x) -> int:   # a whole number; what a new game has not counted yet is 0, not NaN
	var n: float = J.n(x)
	return int(n) if is_finite(n) else 0

static func _said(html: String) -> String:   # a paragraph of several pieces: each piece in the player's words, as on the web page
	if not html.contains("<") or not J.eq(J.g(L_Scenes.VIEW, "lang"), "tr"): return tx(html)
	var out := PackedStringArray()
	_texts(L_Screens._tree("<p>" + html + "</p>"), out)
	return " ".join(out).replace("  ", " ").replace(" .", ".").replace(" ,", ",").strip_edges()

static func _texts(tree: Array, out: PackedStringArray) -> void:
	for n in tree:
		if not (n is Dictionary): continue
		if J.s(n.get("text", "")) != "": out.append(J.s(n.text).strip_edges())
		else: _texts(n.get("kids", []), out)

static func _done(k: String, o: Dictionary) -> String:
	o["k"] = k
	var msg = _ui("msg")
	if J.t(msg) and J.t(J.g(msg, "mk")): o["note"] = {"m": tx(J.g(msg, "m")), "c": J.s(J.g(msg, "c"))}
	L_Screens._lists[k] = o
	return "<section class=\"win\">" + L_Screens._place(k) + "</section>"

static func fold(k) -> Variant:   # a tab that is part of another page here: where it went
	if k is String and k in ["hist", "play"]:
		_pick("rec", "runs" if k == "hist" else "play")
		return "rec"
	if k is String and k == "help":
		J.sk(L_UiIcons.ui, "cx", "help")
		J.sk(L_UiIcons.ui, "cxq", "")
		return "codex"
	return k

static func _all(html, pat: String) -> Array:
	return L_PageReader._re(pat).search_all(J.s(html))

static func _para(html, cls: String) -> String:   # the first paragraph of that class, in the player's words
	for m in _all(html, "<p class=\"([^\"]*)\">(.*?)</p>"):
		if m.get_string(1).split(" ").has(cls): return tx(m.get_string(2))
	return ""

static func _met(n) -> bool:
	return J.t(L_UiCodex.metName(n))

static func _kills(n) -> float:
	var k = J.g(L_Screens.S(), "kills")
	return J.n(J.gi(k, n)) if J.t(k) and J.t(J.gi(k, n)) else 0.0

static func _mob_ic(n, di, boss := false, role = null, secret := false) -> Dictionary:
	return L_Screens._ic(L_UiIcons.ico(n, di, {"boss": boss, "role": role, "secret": secret}))

# what a web page would place on the native screen, as data instead: every {k: ...} its rows made, in order
static func _harvest(build: Callable) -> Dictionary:
	var was := [L_Screens.active, L_Screens._lists]
	L_Screens.active = []
	L_Screens._lists = {}
	var html := J.s(build.call())
	var out := {"html": html, "d": L_Screens.active.map(func(k): return L_Screens._lists.get(k))}
	L_Screens.active = was[0]
	L_Screens._lists = was[1]
	return out

# rows of "name: value" with their headings, as {t, q, recs, btns}
static func _groups(html) -> Array:
	var out := []
	var parts := J.s(html).split("<p class=\"group-h\">")
	for i in parts.size():
		var part: String = parts[i]
		var g := {"t": "", "recs": [], "btns": L_Screens._btns(L_Screens._tree(part.substr(maxi(0, part.find("<div class=\"btns\">"))))) if part.contains("<div class=\"btns\">") else []}
		if i > 0:
			g.t = tx(part.substr(0, part.find("</p>")))
			part = part.substr(part.find("</p>") + 4)
		var notes := PackedStringArray()
		for m in _all(part, "<p class=\"(?:q-note|lede|u-sub)[^\"]*\">(.*?)</p>"): notes.append(tx(m.get_string(1)))
		g["q"] = " ".join(notes)
		for m in _all(part, "<div class=\"tt-row\"><div><h4[^>]*>(.*?)</h4>(?:</div><div class=\"rec-v\">(.*?)</div></div>|<div class=\"u-sub\">(.*?)</div></div></div>)"):
			var v: String = m.get_string(2) if m.get_string(2) != "" else m.get_string(3)
			var b := L_PageReader._re("<b[^>]*>(.*?)</b>").search(v)
			var tail := tx(v.substr(b.get_end()) if b != null else v)
			g.recs.append({"t": tx(m.get_string(1)), "big": tx(b.get_string(1)) if b != null else "", "tail": tail.trim_prefix("·").strip_edges()})
		if i > 0 or not g.recs.is_empty() or g.q != "" or not g.btns.is_empty(): out.append(g)
	return out

# ------------------------------------------------------------------ the story
static func story_html() -> String:
	var st = J.g(L_Screens.S(), "story")
	var day := func(x) -> float: return J.n(J.gi(st, J.g(x, "id"))) if J.t(st) and J.t(J.gi(st, J.g(x, "id"))) else 0.0
	var by_act := {}
	var last = null
	for x in J.iter(L_GameFaithStory.STORY):
		var a := J.s(J.g(x, "act"))
		if not by_act.has(a): by_act[a] = {"n": 0, "got": []}
		by_act[a].n += 1
		if day.call(x) > 0.0:
			by_act[a].got.append(x)
			if last == null or day.call(x) >= day.call(last): last = x
	var np := _i(J.g(L_Screens.S(), "pages"))
	var o := {"title": tx("Story"), "chaps": [], "rows": [], "q": tx("The story unfolds as you play: passages for the gates, the Tower and the milestones along the way, and torn pages of the Ledger&#39;s own history.")}
	var keys := []
	var shut := false
	for a in range(1, J.length_(L_GameFaithStory.ACTS)):
		var A: Dictionary = by_act.get(str(a), {"n": 0, "got": []})
		if A.got.is_empty() and a > 1 and by_act.get(str(a - 1), {"got": []}).got.is_empty(): shut = true
		if shut: break
		keys.append(str(a))
		o.chaps.append({"k": "act|" + str(a), "label": tx(J.gi(L_GameFaithStory.ACTS, float(a))), "n": A.got.size(), "of": A.n})
	keys.append("p")
	o.chaps.append({"k": "act|p", "label": tx("Torn pages"), "n": np, "of": J.length_(L_GameFaithStory.LORE_PAGES), "g": ["rec", "rewrite"]})
	var act := L_Screens._picked("act", keys, J.s(J.g(last, "act")) if last != null else "1")
	for t in o.chaps: t["sel"] = t.k == "act|" + act
	var ids := []
	if act == "p":
		var riv = J.g(L_Screens.S(), "rival")
		for i in np:
			var P0 = J.gi(L_GameFaithStory.LORE_PAGES, float(i))
			var gone := J.t(riv) and J.g(riv, "page") != null and J.eq(J.g(riv, "page"), i)
			ids.append("p" + str(i))
			var who := J.s(J.g(riv, "name"))
			o.rows.append({"id": "p" + str(i), "no": str(i + 1), "name": tx("Borrowed by " + who) if gone else tx(J.g(P0, "t")), "off": gone,
				"text": tx("The page is gone from the binding. Beat " + who + " to bring it back.") if gone else tx(J.g(P0, "m"))})
		o["left"] = J.length_(L_GameFaithStory.LORE_PAGES) - np
		var html := J.s(L_UiLedger.loreHTML())
		o["left_tip"] = _para(html.substr(html.rfind("<p class=\"q-note")), "q-note")
	else:
		var A: Dictionary = by_act.get(act, {"n": 0, "got": []})
		A.got.sort_custom(func(x, y): return day.call(x) < day.call(y))
		for x in A.got:
			ids.append(J.s(J.g(x, "id")))
			o.rows.append({"id": ids[-1], "name": tx(J.g(x, "t")), "day": tx("Day " + J.s(day.call(x))), "text": tx(L_GameCuts.storyM(x))})
			var scene := L_GameTale.beside(ids[-1])
			if scene != "":
				o.rows[-1]["scene"] = scene
		o["left"] = int(A.n) - A.got.size()
		o["left_tip"] = tx(str(o.left) + " more in this act.")
	var pick := L_Screens._picked("story", ids, ids[-1] if not ids.is_empty() else "")
	for r in o.rows:
		r["k"] = "story|" + r.id
		r["sel"] = r.id == pick
	return _done("lstory", o)

# ------------------------------------------------------------------ the memorial
static func mem_html() -> String:
	var M := J.to_array(J.g(L_Screens.S(), "memorial")) if J.t(J.g(L_Screens.S(), "memorial")) else []
	var o := {"title": tx("Memorial"), "n": M.size(), "stones": [], "stats": [],
		"q": tx("The Ledger keeps the names of those lost for good, shattered after a fight or fallen on a raid. The released are not written here.")}
	if M.is_empty():
		o["empty"] = tx("No name has been lost yet.")
		return _done("lmem", o)
	var got := _harvest(func(): return L_UiLedger.memorialHTML())
	var html: String = got.html
	var hon := J.t(L_GamePhasesTown.remembered())
	var who = J.g(J.g(L_Screens.S(), "honor"), "nick") if hon else null
	var stones: Array = got.d.filter(func(x): return x is Dictionary and J.s(x.get("k")) == "mem")
	var pick := int(L_Screens._picked("mem", range(stones.size()).map(func(i): return str(i)), "0"))
	for i in stones.size():
		var s: Dictionary = stones[i]
		var e = M[i]
		var t := {"k": "mem|" + str(i), "sel": i == pick, "ic": s.ic, "nick": s.nick, "rank": s.rank, "ri": s.ri, "hs": s.hs, "top": s.top, "maus": s.maus,
			"hon": hon and J.s(who) == s.nick, "tip": s.nick + ", " + s.name + "\n" + tx(L_GamePhasesTown.memWhere(e)) + " · " + tx("Day " + J.s(J.g(e, "day")))}
		o.stones.append(t)
	o["pan"] = stones[pick]
	# what the dead do for the living, each rule behind its number
	var nl = J.g(L_Screens.S(), "nameLines")
	var maus := J.n(L_GameFaithStory.mausN())
	var names := J.s(L_UiScreens.nameLinesHTML())
	o.stats = [
		{"g": ["rec", "siege"], "l": tx("Mausoleums"), "v": J.s(maus) + "/" + J.s(L_GameFaithStory.MAUS_MAX), "on": maus > 0, "tip": tx(L_UiLedger.mausNote())},
		{"g": ["rec", "skull"], "l": tx("Headstones"), "v": tx("+" + J.s(J.mc_toFixed(J.n(L_GamePhasesTown.headBonus()) * 100.0, 1.0)) + "%"), "on": J.t(L_GamePhasesTown.headTiers()), "tip": _para(html, "mem-head-n")},
		{"g": ["rec", "rewrite"], "l": tx("Names"), "v": str(nl.size() if nl is Array else 0) + "/" + J.s(L_GameArmy.NAME_MAX), "on": nl is Array and not nl.is_empty(),
			"tip": tx(names) if not (nl is Array) or nl.is_empty() else _para(names, "u-sub")},
		{"g": ["cb", "apo"], "l": tx("Honoured today"), "v": J.s(who) if hon else "–", "on": hon,
			"tip": tx("Your army is Remembered until dawn.") if hon else tx("Once a day, in town, you may honour one of the Greater or older: the living army has +" + J.s(J.m_round(J.n(L_GamePhasesTown.MEM_HP) * 100.0)) + "% max HP until dawn.")}]
	var rest := J.s(L_UiPanels.psRestHTML())
	if rest != "": o["spirits"] = {"t": tx("Lay a spirit to rest"), "q": _para(rest, "q-note"), "btns": L_Screens._btns(L_Screens._tree(rest))}
	# every kind of the dead, folded away
	var kinds := J.to_array(L_GameDead.dmKinds())
	if not kinds.is_empty():
		var open := L_Screens._picked("kinds", ["0", "1"], "0") == "1"
		o["kinds"] = {"t": tx("The Ledger of the Dead, by kind"), "n": kinds.size(), "k": "kinds|" + ("0" if open else "1"), "open": open, "tiles": []}
		if open:
			for r in kinds:
				var n := J.s(J.g(r, "k"))
				var tip := PackedStringArray([tx(n)])
				for f in [["Line", "line"], ["Names", "names"], ["Headstone tiers", "hs"], ["Spirits", "sp"], ["Your falls to it", "falls"]]: tip.append(tx(f[0] + " " + J.s(J.g(r, f[1]))))
				tip.append(tx("Kills " + J.s(J.g(r, "kills"))))
				o.kinds.tiles.append({"ic": _mob_ic(n, 0.0), "name": tx(n), "n": J.n(J.g(r, "names")), "tip": "\n".join(tip)})
	for m in _all(html, "data-a=\"memall\">(.*?)</button>"): o["more"] = {"a": "memall", "k": null, "on": true, "label": tx(m.get_string(1))}
	return _done("lmem", o)

# ------------------------------------------------------------------ a new game
## New Game+, and starting over with a mode or a challenge code. On the web they were part of the Settings page; the port
## has its own Options panel, so nothing opened that page and neither could be started (bug hunt 7).
static func cycle_html() -> String:
	var ui = L_UiIcons.ui
	var msg = J.g(ui, "msg")
	var sure := J.eq(J.g(ui, "confirm"), "new")
	var mode := J.s(L_GameModes.modeLabel(L_GameData.S))
	var h := ""
	if J.t(msg): h += "<div class=\"note " + J.s(J.g(msg, "c")) + "\"><span>" + J.s(J.g(msg, "m")) + "</span></div>"
	if mode != "": h += "<div class=\"u-sub mode-line\">This game: " + mode + "</div>"
	h += J.s(L_UiPanels.ngpHTML())
	h += "<p class=\"group-h\">New game</p><div class=\"danger-zone\"><p class=\"q-note\" style=\"margin-top:0\">Another hero, from day 1. This game is put aside: Bring a save on the title screen opens it again.</p>"
	if sure: h += J.s(L_UiPanels.ngModesHTML())
	h += "<div class=\"btns\"><button class=\"btn small warn\" data-a=\"newgame\">" + ("Press again: this game is put aside" if sure else "New game") + "</button></div></div>"
	return J.s(L_UiScreens.winP("cycle", "New game", h))

# ------------------------------------------------------------------ the collection
const FAM_SIGN := {"gate": ["own", "gate"], "army": ["rec", "minion"], "raise": ["rec", "souls"], "hero": ["own", "h-hero"], "endless": ["rec", "tower"],
	"town": ["own", "h-necro"], "faith": ["rec", "ending"], "story": ["rec", "rewrite"], "secrets": ["rec", "skull"], "rival": ["cb", "curse"]}

static func coll_html() -> String:
	var sub := J.s(_ui("coll")) if _ui("coll") in ["ms", "cos"] else "tt"
	var o := {"sub": sub, "subs": []}
	for x in [["tt", "Titles", ["rec", "level"]], ["ms", "Milestones", ["rec", "asc"]], ["cos", "Cosmetics", ["cb", "rally"]]]:
		o.subs.append({"a": "collsub", "k": x[0], "label": tx(x[1]), "g": x[2], "sel": sub == x[0]})
	if sub == "ms": _miles(o)
	elif sub == "cos": _looks(o)
	else: _titles(o)
	return _done("lcoll", o)

static func _titles(o: Dictionary) -> void:
	var ti = J.g(L_Screens.S(), "ti")
	var got: Dictionary = J.g(ti, "got") if J.t(ti) and J.g(ti, "got") is Dictionary else {}
	var n := J.n(L_GamePlayer.titlesGot())
	var ins := J.to_array(L_GameCollection.inscList())
	var slots := _i(L_GameCollection.inscSlots(n))
	var worn = J.g(ti, "sel") if J.t(L_GamePlayer.titleName()) else null
	var town: bool = not J.eq(J.g(L_Screens.S(), "mode"), "battle")
	var F := J.s(_ui("ttf")) if J.t(_ui("ttf")) else "all"
	o["title"] = tx("Titles")
	o["n"] = int(n)
	o["max"] = J.length_(L_GamePlayer.TITLES)
	o["q"] = tx("Earned once, kept forever. The title you wear gives its bonus; inscribed titles give their family's perk.") + "\n" + tx(L_GamePlayer.titleColTxt(n))
	var medal := func(id) -> Dictionary:
		var t = J.gi(L_GamePlayer.TITLE, id)
		return {"name": L_PageReader.plain(J.g(t, "name")), "r": _i(J.g(t, "r")), "k": "title|" + J.s(id), "got": true}
	# what works now: the worn title, the three beside it
	var seats := []
	var w := {"l": tx("Worn"), "tip": tx("You wear no title, so no title bonus applies.")}
	if worn != null:
		w.merge(medal.call(worn))
		w["on"] = true
		var b = L_GamePlayer.buffTxt(J.g(J.gi(L_GamePlayer.TITLE, worn), "b"))
		w.tip = tx("When worn: " + J.s(b)) if J.t(b) else tx("no bonus")
	seats.append(w)
	var rule := tx("Up to three earned titles written beside the one you wear (slots at " + ", ".join(PackedStringArray(J.to_array(L_GameCollection.INSC_AT).map(func(x): return J.s(x)))) + " titles). Each gives its family's small perk, one title a family.")
	for i in J.length_(L_GameCollection.INSC_AT):
		var t := {"l": tx("Inscribed"), "tip": rule}
		if i < ins.size():
			t.merge(medal.call(ins[i]))
			t["ins"] = true
			t.tip = tx(J.g(J.gi(L_GameCollection.FAMS, L_GameCollection.famOf(J.gi(L_GamePlayer.TITLE, ins[i]))), "perk"))
		elif i >= slots: t["shut"] = J.s(J.gi(L_GameCollection.INSC_AT, float(i)))
		seats.append(t)
	o["seats"] = seats
	# what to show
	o["filters"] = []
	for x in [["all", "All"], ["got", "Earned"], ["locked", "Locked"], ["close", "Close to earning"]]:
		o.filters.append({"a": "ttf", "k": x[0], "label": tx(x[1]), "on": F == x[0]})
	o["rars"] = []
	for r in int(J.length_(L_GameData.TIERS)):
		var on := F == "r" + str(r)
		o.rars.append({"a": "ttf", "k": "all" if on else "r" + str(r), "r": r, "sel": on, "tip": tx(J.gi(L_GameData.TIERS, float(r)))})
	var keep := func(t) -> bool:
		var g := J.t(got.get(J.s(J.g(t, "id"))))
		if F == "got": return g
		if F == "locked": return not g
		if F == "close":
			if g or J.t(L_GamePlayer.titleHidden(t)): return false
			var p = L_GamePlayer.titleProg(t)
			return J.t(p) and J.n(J.g(p, "v")) / maxf(1.0, J.n(J.g(p, "n"))) >= 0.5
		return not F.begins_with("r") or J.eq(J.g(t, "r"), F.substr(1).to_int())
	# the families, and the picked one's titles as medals
	var by := {}
	var all := {}
	for t in J.iter(L_GamePlayer.TITLES):
		var f := J.s(L_GameCollection.famOf(t))
		if not by.has(f): by[f] = []; all[f] = [0, 0]
		all[f][1] += 1
		if J.t(got.get(J.s(J.g(t, "id")))): all[f][0] += 1
		if keep.call(t): by[f].append(t)
	var fams := J.to_array(L_GameCollection.FAM_IDS)
	var fam := J.s(_ui("ttfam")) if J.t(_ui("ttfam")) else J.s(fams[0])
	if by.get(fam, []).is_empty():
		for f in fams:
			if not by.get(J.s(f), []).is_empty(): fam = J.s(f); break
	o["fams"] = []
	for f in fams:
		var a: Array = all.get(J.s(f), [0, 0])
		var c = J.gi(L_GameCollection.FAMS, f)
		o.fams.append({"a": "ttfam", "k": J.s(f), "g": FAM_SIGN.get(J.s(f), ["rec", "level"]), "name": tx(J.g(c, "name")), "n": a[0], "of": a[1], "sel": J.s(f) == fam,
			"on": not by.get(J.s(f), []).is_empty(), "tip": tx(J.g(c, "name")) + " " + str(a[0]) + "/" + str(a[1]) + "\n" + tx("Inscribed: " + J.s(J.g(c, "perk")))})
	var list: Array = by.get(fam, [])
	o["medals"] = []
	if list.is_empty():
		o["empty"] = tx("No titles match this filter yet.")
		return
	var ids := list.map(func(t): return J.s(J.g(t, "id")))
	var pick := L_Screens._picked("title", ids, J.s(worn) if worn != null and ids.has(J.s(worn)) else ids[0])
	for t in list:
		var id := J.s(J.g(t, "id"))
		var hid := J.t(L_GamePlayer.titleHidden(t))
		var g := J.t(got.get(id))
		var m := {"k": "title|" + id, "name": "???" if hid else L_PageReader.plain(J.g(t, "name")), "r": _i(J.g(t, "r")), "got": g, "hid": hid, "on": worn != null and J.s(worn) == id, "ins": ins.has(J.g(t, "id")), "sel": id == pick}
		var p = L_GamePlayer.titleProg(t) if not g and not hid else null
		if J.t(p):
			m["pv"] = J.n(J.g(p, "v"))
			m["pn"] = J.n(J.g(p, "n"))
		o.medals.append(m)
		if id != pick: continue
		var pan := m.duplicate()
		pan["rar"] = tx(J.gi(L_GameData.TIERS, J.g(t, "r")))
		if hid:
			pan["req"] = tx("Hint: " + J.s(L_GameCollection.titleHint(t))) if J.t(L_GameCollection.hintsOn()) else tx("A hidden " + J.s(J.gi(L_GameData.TIERS, J.g(t, "r"))).to_lower() + " title. Keep playing to discover it.")
		else:
			pan["req"] = tx(J.g(t, "req"))
			var b = L_GamePlayer.buffTxt(J.g(t, "b"))
			if J.t(b): pan["buff"] = tx("When worn: " + J.s(b))
			pan["perk"] = tx("Inscribed: " + J.s(J.g(J.gi(L_GameCollection.FAMS, fam), "perk")))
		pan["btns"] = []
		if g:
			pan["when"] = tx("earned day " + J.s(got.get(id)))
			pan.btns.append(L_Screens._btn("wear", id, "Remove" if m.on else "Wear", true, not m.on))
			var why = L_GameCollection.inscWhy(id)
			if town and (m.ins or (slots > 0 and not J.t(why))): pan.btns.append(L_Screens._btn("insc", id, "Erase" if m.ins else "Inscribe", true, false))
		o["pan"] = pan

static func _miles(o: Dictionary) -> void:
	o["title"] = tx("Milestones")
	o["q"] = tx("Each collection pays at three steps, once and for good, through every New Game+. The middle step eases a rule a little; the others give a cosmetic.")
	o["miles"] = []
	const SIGN := {"ledger": ["rec", "slain"], "mem": ["rec", "skull"], "uq": ["cb", "guard"], "tro": ["crypt", "treasure"], "sets": ["rec", "traits"], "pages": ["rec", "rewrite"]}
	for k in J.iter(L_GameCollection.MS_IDS):
		var M = J.gi(L_GameCollection.MILESTONES, k)
		var st := J.to_array(L_GameCollection.msSteps(k))
		var at := _i(L_GameCollection.msAt(k))
		var steps := []
		for i in st.size(): steps.append({"n": J.n(st[i]), "got": at > i, "rew": tx(J.gi(J.g(M, "rew"), float(i)))})
		o.miles.append({"g": SIGN.get(J.s(k), ["rec", "asc"]), "name": tx(J.g(M, "name")), "unit": tx(J.g(M, "unit")), "v": J.n(J.mcall(M, "get", [])), "steps": steps})

static func _looks(o: Dictionary) -> void:
	var town: bool = not J.eq(J.g(L_Screens.S(), "mode"), "battle")
	o["title"] = tx("Cosmetics")
	o["n"] = _i(L_GameCollection.cosCount())
	o["max"] = _i(L_GameCollection.cosTotal())
	o["q"] = tx("Each look comes from a finished title family, a milestone or a deed. They change nothing but how things look.")
	o["looks"] = []
	for kind in J.iter(L_GameCollection.COS_KIND_IDS):
		var k := J.s(kind)
		var worn = L_GameCollection.cosOf(k)
		var tiles := []
		for id in [null] + J.to_array(J.call_static("Object", "keys", [J.gi(L_GameCollection.COS, k)])):
			var c = J.gi(J.gi(L_GameCollection.COS, k), id) if id != null else null
			var own := id == null or J.t(L_GameCollection.cosOwned(k, id))
			var on := J.eq(worn, id) if id != null else not J.t(worn)
			var t := {"a": "coswear", "k": k + "|" + (J.s(id) if id != null else ""), "on": own and town and not (id == null and on), "sel": on, "off": not own,
				"name": tx("Look: " + J.s(J.g(c, "name"))).trim_prefix("Look: ") if id != null else tx("As the day finds it" if k == "stage" else ("Skull" if k == "staff" else "Plain"))}
			t["tip"] = t.name + "\n" + (tx("The look you start with.") if id == null else tx("Yours" if own else "Locked") + ": " + tx(L_GameCollection.cosSrc(k, id)))
			if k == "stage" and id != null: t.tip += "\n" + tx("Its gate's battles are fought at night.")
			if k in ["robe", "staff"]: t["ic"] = L_Screens._ic(L_UiLedger.cosPreview(k, id))
			elif k == "banner" and id != null:
				var svg := J.s(L_UiPanels.bannerSVG(id, 26.0))
				t["ic"] = {"k": L_PageReader._pic(svg.replace("<svg ", "<svg xmlns=\"http://www.w3.org/2000/svg\" height=\"47\" "))}
			elif k == "stage":
				t["g"] = ["own", "gate"]
				if id != null: t["ri"] = J.s(id).substr(1).to_int(); t["rank"] = J.s(J.gi(L_GameData.RANKS, float(t.ri)))
			elif k == "banner": t["g"] = ["cb", "rally"]
			else: t["g"] = ["own", "h-ledger"]; t["c"] = J.s(J.g(c, "c")) if id != null else ""
			tiles.append(t)
		o.looks.append({"t": tx(J.gi(L_GameCollection.COS_KINDS, k)), "tiles": tiles})

# ------------------------------------------------------------------ the records (with the old History and How I play)
static func rec_html() -> String:
	var S0 := L_Screens.S()
	var life = J.g(S0, "life") if J.t(J.g(S0, "life")) else {}
	var o := {"title": tx("Records"), "views": [], "q": tx("Your best, kept through every New Game+")}
	var deaths := J.to_array(J.g(S0, "deaths")) if J.t(J.g(S0, "deaths")) else []
	var lost := J.to_array(J.g(S0, "lost")) if J.t(J.g(S0, "lost")) else []
	var view := L_Screens._picked("rec", ["best", "runs", "falls", "ends", "play"], "best")
	for x in [["best", "Best", ["rec", "asc"]], ["runs", "Runs", ["own", "gate"]], ["falls", "Deaths", ["rec", "skull"]], ["ends", "Endings", ["rec", "ending"]], ["play", "How I play", ["own", "h-hero"]]]:
		o.views.append({"a": "mkpick", "k": "rec|" + x[0], "label": tx(x[1]), "g": x[2], "sel": view == x[0]})
	o["view"] = view
	# the lifetime figures
	var stats := _all(L_UiLedger.histStatsHTML(life), "<div><span>(.*?)</span><b>(.*?)</b></div>").map(func(m): return [tx(m.get_string(1)), tx(m.get_string(2))])
	var num := func(k): return J.n(J.g(life, k)) if J.t(J.g(life, k)) else 0.0
	o["life"] = [["gate", "Runs", num.call("runs")], ["asc", "Gates cleared", num.call("clears")], ["survive", "Deaths", num.call("deaths")], ["slain", "Kills", num.call("kills")]].map(func(x): return {"g": x[0], "l": tx(x[1]), "v": x[2]})
	const SG := ["hit", "level", "tower", "skull", "souls", "streak"]   # histStatsHTML's six, in its order
	if view == "runs":
		for x in [["ending", "Fled", num.call("fled")], ["rift", "Rooms won", num.call("rooms")], ["level", "XP earned", num.call("xp")], ["gold", "Gold found", num.call("gold")], ["hoard", "Gear found", num.call("items")], ["minion", "Dead raised", num.call("raised")]]:
			o.life.append({"g": x[0], "l": tx(x[1]), "v": x[2]})
		for i in stats.size(): o.life.append({"g": SG[i] if i < SG.size() else "hit", "l": stats[i][0], "v": stats[i][1]})
		_runs(o)
	elif view == "ends":   # which of the eight last pages; the client adds those of your other games
		o["life"] = []
		o["ends"] = L_GameLastPage.seen()
	else:
		for i in [0, 5]:
			if i < stats.size(): o.life.append({"g": SG[i], "l": stats[i][0], "v": stats[i][1]})
		if view == "best": _best(o)
		elif view == "falls": _falls(o, deaths, lost)
		else:
			var html := J.s(L_UiLedger.playHTML())
			for k in ["hist", "help", "play"]:   # pages of others here: not tabs one can leave unopened
				var nm := "<span>" + J.s(J.gi(L_UiPanels.PLOG_TAB_NAMES, k)) + "</span>"
				html = html.replace(nm + ", ", "").replace(", " + nm, "").replace(nm, "<span class=\"dim\">Every tab</span>")
			o["groups"] = _groups(html)
	return _done("lrec", o)

static func _runs(o: Dictionary) -> void:
	var got := _harvest(func(): return L_UiLedger.histHTML())
	for d in got.d:
		if d is Dictionary and J.s(d.get("k")) == "runs": o["runs"] = d.runs; o["l"] = d.l
	if not o.has("runs"):
		o["empty"] = tx("No runs yet. Enter a gate and the ledger will remember it.")
		return
	o["runs_t"] = tx("Last " + J.s(L_GameGateRules.HIST_N) + " runs")
	o["pick"] = int(L_Screens._picked("run", range(o.runs.size()).map(func(i): return str(i)), "0"))

static func _best(o: Dictionary) -> void:
	var got := _harvest(func(): return L_UiLedger.recordsHTML())
	var secs := {}
	for d in got.d:
		if d is Dictionary and J.s(d.get("k")) == "recs": secs[J.s(d.grp)] = d.recs
	var main: Array = secs.get("main", [])
	o["recs"] = main.filter(func(r): return not r.none)
	o["unset"] = main.filter(func(r): return r.none).map(func(r): return {"g": r.g, "t": r.t})
	o["unset_t"] = tx("not yet")
	var qs := _all(got.html, "<p class=\"q-note\">(.*?)</p>").map(func(m): return tx(m.get_string(1)))
	o["fast"] = [{"t": tx("Fastest clears"), "q": qs[1] if qs.size() > 1 else "", "recs": secs.get("fast", [])}, {"t": tx("Fastest climbs and dives"), "q": qs[0] if qs.size() > 0 else "", "recs": secs.get("climb", [])}]
	# the secret masters, slain or still a riddle
	var rec = J.g(L_Screens.S(), "rec")
	var first = J.g(rec, "sec") if J.t(rec) else null
	o["masters"] = {"t": tx("Secret masters"), "tiles": []}
	var i := 0
	for B in J.iter(L_GameData.SECRET):
		var n := J.n(L_GamePlayer.T_("secret_" + str(i)))
		var when = J.gi(first, float(i)) if J.t(first) else null
		if n > 0 or J.t(when):
			var nm := tx(J.g(B, "name"))
			o.masters.tiles.append({"ic": _mob_ic(J.g(B, "name"), float(i), true, "reaper", true), "name": nm, "n": n, "sub": tx("Day " + J.s(when)) if J.t(when) else "", "tip": nm + ("\n" + tx("first slain day " + J.s(when)) if J.t(when) else "")})
		i += 1
	if o.masters.tiles.is_empty(): o.erase("masters")
	else: o.masters["n"] = str(o.masters.tiles.size()) + "/" + str(int(J.length_(L_GameData.SECRET)))
	# the rival, the trials, the challenge codes
	o["groups"] = _groups(L_UiValley.trialRecHTML()) + _groups(L_UiLedger.challengeRecHTML())
	var rv := J.s(L_UiRivalTrials.rivalCardHTML())
	if rv != "":
		var g: Array = _groups(rv)
		var nm := L_PageReader._re("<h4 class=\"rival-name\">(.*?)</h4><div class=\"u-sub\">(.*?)</div>").search(rv)
		var r := {"t": g[0].t, "recs": g[0].recs, "q": g[0].q, "ic": L_Screens._ic(rv), "name": nm.get_string(1) if nm != null else "", "when": tx(nm.get_string(2)) if nm != null else ""}
		for m in g.slice(1): r.recs += m.recs
		var trk := rv.find("<div class=\"arc")
		if trk >= 0: r["track"] = L_Screens._tree(rv.substr(trk, rv.find("<div class=\"items\">") - trk))
		o["rival"] = r

static func _falls(o: Dictionary, deaths: Array, lost: Array) -> void:   # each fall by the face that dealt it; the last few keep their whole room
	o["falls"] = []
	if deaths.is_empty() and lost.is_empty():
		o["empty"] = tx("None. Nothing has felled you yet.")
		return
	o["falls_n"] = deaths.size() + (_i(J.g(L_Screens.S(), "deathsOld")) if J.t(J.g(L_Screens.S(), "deathsOld")) else 0)
	var rows := _all(L_UiLedger.deathLedgerHTML(), "<div class=\"tt-row\"><div><h4>(.*?)</h4><small>(.*?)</small>")
	var used := {}
	var ds := deaths.slice(-30)
	ds.reverse()
	var keys := []
	for i in ds.size():
		var e = ds[i]
		var t := {"by": J.s(J.g(e, "by")), "day": J.g(e, "day"), "head": tx(rows[i].get_string(1)) if i < rows.size() else "", "how": tx(rows[i].get_string(2)) if i < rows.size() else "", "scar": J.t(J.g(e, "sc")), "x": null}
		for j in lost.size():
			if not used.has(j) and J.eq(J.g(lost[j], "d"), t.day) and (_fell(lost[j]) == "" or _fell(lost[j]) == t.by):
				used[j] = true
				t.x = lost[j]
				break
		o.falls.append(t)
	for j in lost.size():
		if not used.has(j):
			var x = lost[j]
			o.falls.append({"by": _fell(x) if _fell(x) != "" else J.s(L_GameLost.lostWhere(x)), "day": J.g(x, "d"), "head": tx("Day " + J.s(J.g(x, "d")) + " &middot; " + J.s(L_GameLost.lostWhere(x))), "how": "", "scar": false, "x": x})
	for i in o.falls.size(): keys.append(str(i))
	var pick := int(L_Screens._picked("fall", keys, "0"))
	for i in o.falls.size():
		var t: Dictionary = o.falls[i]
		t["k"] = "fall|" + str(i)
		t["sel"] = i == pick
		t["ic"] = _mob_ic(t.by, L_GamePhasesTown.topGate()) if J.gi(L_UiIcons.IC, t.by) != null else {}
		t["tip"] = t.head + ("\n" + t.how if t.how != "" else "")
		t["name"] = tx(t.by)
		t["sub"] = tx("Day " + J.s(t.day))
		var x = t.x
		t["room"] = x != null
		t.erase("x")
		if i == pick:
			o["pan"] = {"ic": t.ic, "name": t.name, "head": t.head, "how": t.how}
			if x != null:
				var h := J.s(L_UiLedger.lostHTML(x))
				o.pan["room"] = L_Screens._tree(h.substr(0, h.find("<p class=\"group-h\">")) + h.substr(h.find("</p>") + 4))

static func _fell(x) -> String:   # who struck the last blow in a lost room; "" when a wound or the rot did
	var b = J.g(x, "fb")
	return J.s(J.g(b, "n")) if b is Dictionary and J.t(J.g(b, "n")) else ""

# ------------------------------------------------------------------ the bestiary
static func bes_html() -> String:
	var gates := []
	var i := 0
	for D_ in J.iter(L_GameData.DUNGEONS):
		var list := []
		for m in J.iter(J.g(D_, "mobs")): list.append({"name": J.gi(m, 0.0), "role": J.gi(m, 1.0), "boss": false})
		list.append({"name": J.gi(J.g(D_, "boss"), 0.0), "role": J.gi(J.g(D_, "boss"), 1.0), "boss": true})
		var B = J.gi(L_GameData.SECRET, float(i))
		if J.t(B) and _met(J.g(B, "name")): list.append({"name": J.g(B, "name"), "role": "reaper", "boss": true, "secret": true})
		gates.append({"id": str(i), "di": float(i), "rank": J.s(J.gi(L_GameData.RANKS, float(i))), "ri": i, "name": tx(J.g(D_, "name")), "list": list})
		i += 1
	var tw := []
	for m in J.iter(L_GameData.TW_MOBS): tw.append({"name": J.gi(m, 0.0), "role": J.gi(m, 1.0), "boss": false})
	for n in J.iter(L_GameData.TW_BOSS): tw.append({"name": n, "role": "reaper", "boss": true})
	gates.append({"id": "t", "di": 5.0, "g": ["rec", "tower"], "name": tx("The Hell Tower"), "list": tw, "q": tx("Drops improve with every floor. Studied entries show the tier mix at several heights.")})
	var liv := J.to_array(L_GamePhasesTown.SIEGE_NAMES).filter(func(n): return _met(n)).map(func(n): return {"name": n, "role": L_GameSiege2.siegeRoleOf(n), "boss": J.t(J.mc_includes(L_GameSiege2.SIEGE_BOSSES, n))})
	if not liv.is_empty(): gates.append({"id": "l", "di": L_GamePhasesTown.siegeGate(), "g": ["rec", "siege"], "name": tx("The living"), "list": liv, "q": tx("They come in sieges and carry the deepest open gate's gear, at reduced odds.")})
	if _met(L_GameRivalTrials.RIVAL_KIND): gates.append({"id": "r", "di": L_GamePhasesTown.topGate(), "g": ["cb", "curse"], "name": tx("The Rival"), "list": [{"name": L_GameRivalTrials.RIVAL_KIND, "role": "reaper", "boss": true}], "q": tx("Leaves no body and no table: a beaten rival pays a legendary from your deepest open gate.")})
	var o := {"title": tx("Bestiary"), "seals": [], "tiles": [], "q": tx("Entries stay hidden until you kill the creature. Defeat one " + J.s(L_GameData.KNOW_AT) + " times to study it and reveal its drop table. Ordinary enemies drop something 28% of the time, elites 65% with a lean toward better tiers, and bosses roll twice. Percentages are the share of drops.")}
	var deep := "0"
	var tot := [0, 0, 0]
	for G in gates:
		G["met"] = G.list.filter(func(e): return _met(e.name)).size()
		G["stud"] = G.list.filter(func(e): return _kills(e.name) >= J.n(L_GameData.KNOW_AT)).size()
		if not G.has("g"):
			tot[0] += G.met; tot[1] += G.stud; tot[2] += G.list.size()
			if G.met > 0: deep = G.id
	o["sum"] = tx("Met " + str(tot[0]) + "/" + str(tot[2])) + " · " + tx("Studied " + str(tot[1]) + "/" + str(tot[2]))
	var at := L_Screens._picked("besg", gates.map(func(G): return G.id), deep)
	var cur: Dictionary = {}
	for G in gates:
		if G.id == at: cur = G
		var t := {"k": "besg|" + G.id, "sel": G.id == at, "name": G.name, "n": G.met, "of": G.list.size(), "tip": G.name + "\n" + tx("Met " + str(G.met) + "/" + str(G.list.size())) + " · " + tx("Studied " + str(G.stud) + "/" + str(G.list.size()))}
		for f in ["g", "rank", "ri"]: if G.has(f): t[f] = G[f]
		o.seals.append(t)
	o["name"] = cur.name
	o["gq"] = cur.get("q", "")
	if cur.has("rank") and cur.stud > 0:
		o["mix"] = _mix(J.to_array(J.gi(L_GameData.TIER_W, cur.di)).map(func(w): return J.n(w) if J.t(w) else 0.0))
	var names: Array = cur.list.filter(func(e): return _met(e.name)).map(func(e): return J.s(e.name))
	var pick := L_Screens._picked("bes", names, names[0] if not names.is_empty() else "")
	for e in cur.list:
		var n := J.s(e.name)
		if not names.has(n):
			o.tiles.append({"hid": true, "boss": e.boss, "tip": tx("Unknown. Defeat it to add it to the ledger.")})
			continue
		var k := _kills(n)
		var rungs := J.to_array(L_GameData.masteryRungs(n))
		var t := {"k": "bes|" + n, "sel": n == pick, "name": tx(n), "ic": _mob_ic(n, cur.di, e.boss, e.role, J.t(e.get("secret"))), "role": J.s(e.role), "boss": e.boss,
			"stud": k >= J.n(L_GameData.KNOW_AT), "rung": rungs.filter(func(r): return k >= J.n(J.g(r, "at"))).size(), "rungs": rungs.size()}
		t["tip"] = t.name + "\n" + tx(J.g(J.gi(L_GameData.ROLES, e.role), "label")) + " · " + tx("Kills " + J.s(k))
		o.tiles.append(t)
		if n == pick: o["pan"] = _beast(e, cur, t)
	return _done("lbes", o)

static func _mix(w: Array) -> Array:   # shares of each tier, for a bar
	var out := []
	for t in w.size():
		if w[t] > 0.0: out.append({"t": t, "w": w[t], "name": tx(J.gi(L_GameData.TIERS, float(t)))})
	return out

static func _beast(e: Dictionary, G: Dictionary, t: Dictionary) -> Dictionary:   # the picked creature
	var n := J.s(e.name)
	var k := _kills(n)
	var know := J.n(L_GameData.KNOW_AT)
	var m = L_GameData.masteryOf(n)
	var nx = L_GameData.masteryNext(n)
	var o := {"name": t.name, "ic": t.ic, "role": t.role, "role_l": tx("Warden") if G.id == "t" and e.boss else tx(J.g(J.gi(L_GameData.ROLES, e.role), "label")), "boss": e.boss, "kills": k, "l_kills": tx("kills"),
		"rungs": J.to_array(L_GameData.masteryRungs(n)).map(func(r): return {"at": J.n(J.g(r, "at")), "name": tx(J.g(J.g(r, "t"), "name"))}),
		"rung": tx(J.g(m, "name")) if J.t(m) else "", "gives": tx(L_GameData.masteryGives(m)) if J.t(m) else "",
		"next": tx(J.s(k) + "/" + J.s(J.g(nx, "at")) + " to " + J.s(J.g(J.g(nx, "t"), "name"))) if J.t(nx) else tx("Mastery complete"), "facts": []}
	if J.t(L_GameData.isArmed(n)): o["armed"] = tx("Gear-bearer")
	if J.t(L_GameLines.lineN(n)): o["line"] = tx(L_GameLines.lineTxt(n))
	if G.id in ["l", "r"]: return o
	var tk = ("b:" if e.boss else ("t:" if G.id == "t" else "")) + n
	var tr = J.gi(L_GameSkillsMarket.TROPHY, tk)
	if J.t(tr):
		o.facts.append({"g": ["crypt", "treasure"], "t": tx("Trophy") + ": " + tx(J.g(tr, "name")), "s": tx(J.s(L_UiPanels.gold(L_GameSkillsMarket.trophyGold(tk, 1.0))) + " each") + (" · " + tx("counts as 5 at the forge") if e.boss else "")})
	if e.boss:
		var abil = J.gi(L_GameGateRules.GATE_ABIL, float(posmod(J.to_array(L_GameData.TW_BOSS).find(n), J.length_(L_GameGateRules.GATE_ABIL))) if G.id == "t" else G.di)
		var A = J.gi(L_GameGateRules.BOSS_ABIL, abil) if J.t(abil) else null
		if J.t(A): o.facts.append({"g": ["cb", "blast"], "t": tx("Signature move") + ": " + tx(J.g(A, "name")), "s": tx(J.g(A, "desc"))})
	if k < know:
		var left := know - k
		o["study"] = {"v": k, "n": know, "t": tx("Its drops are still a mystery. Defeat " + ("it" if G.id == "t" else n) + " " + J.s(left) + " more time" + ("" if left == 1.0 else "s") + " to study it.")}
		return o
	if G.id == "t":
		o["floors"] = []
		for f in [1.0, 25.0, 50.0, 75.0, 100.0]:
			var sum := [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
			for r in J.iter(L_GameData.towerTable(f, "vanguard" if e.boss else e.role, e.boss, false)): sum[_i(J.g(J.gi(L_GameData.ITEM, J.g(r, "id")), "tier"))] += J.n(J.g(r, "p"))
			o.floors.append({"f": tx("Floor " + J.s(f)), "mix": _mix(sum.map(func(x): return x * 100.0 if x >= 0.005 else 0.0))})
		o["drops_t"] = tx("Drops")
		o["drops_q"] = tx("Its unique: guaranteed the first time, " + J.s(J.m_round(J.n(J.g(L_GameData.TW, "repeat")) * 100.0)) + "% after (gold instead while you carry one).") if e.boss else tx("Elites of this kind lean toward better tiers.")
		return o
	var rows := J.to_array(L_GameData.tableFor(G.di, e.role, e.boss, false, J.gi(L_GameData.SIG, n))).filter(func(r): return J.n(J.g(r, "p")) > 0.0)
	var tier := func(r) -> float: return J.n(J.g(J.gi(L_GameData.ITEM, J.g(r, "id")), "tier"))
	rows.sort_custom(func(a, b): return J.n(J.g(a, "p")) > J.n(J.g(b, "p")) if tier.call(a) == tier.call(b) else tier.call(a) > tier.call(b))
	o["drops_t"] = tx("Drops")
	o["drops_q"] = tx("2 rolls (100% and 60%)" if e.boss else "28% per kill")
	o["drops"] = rows.map(func(r):
		var h := L_Screens._item_head({"id": J.g(r, "id")})
		var p := tx(L_UiPanels.pc(J.g(r, "p")))
		return {"ic": h.ic, "tier": h.tier, "p": p, "tip": h.name + " · " + p + "\n" + " · ".join(PackedStringArray(h.tags))})
	return o

# ------------------------------------------------------------------ the codex
# its pages on shelves, each with a picture: [shelf, [[page, picture], ...]]; a picture is a sign or a creature you have met
const SHELVES := [
	["Start here", [["help", ["own", "help"]], ["basics", ["rec", "level"]], ["road", ["own", "map"]], ["board", ["rec", "rewrite"]], ["purse", ["coin", "gold"]], ["dawn", ["cb", "ult"]]]],
	["The dead", [["raising", ["cb", "soul"]], ["roles", ["cb", "cmd_vanguard"]], ["traits", ["rec", "traits"]], ["minions", ["own", "h-army"]], ["army", ["rec", "minion"]], ["bonds", ["rec", "streak"]], ["reserve", ["crypt", "stair"]], ["fusion", ["cb", "frenzy"]], ["kits", ["cb", "strike"]], ["affixes", ["cb", "sgn"]], ["bosses", ["rec", "slain"]], ["nemeses", ["cb", "curse"]]]],
	["The hero", [["skills", ["cb", "siphon"]], ["capstones", ["cb", "apo"]], ["pacts", ["cb", "sgn"]], ["orders", ["cb", "rally"]], ["status", ["cb", "chill"]], ["types", ["cb", "blast"]], ["phyl", ["cb", "pot_hp"]], ["scars", ["rec", "survive"]], ["gear", ["cb", "guard"]], ["forge", ["crypt", "works"]], ["uniques", ["coin", "shards"]], ["sets", ["ws", "ar"]], ["supplies", ["vessel", "oil"]], ["titles", ["rec", "level"]], ["collection", ["crypt", "treasure"]]]],
	["The gates", [["gates", ["own", "gate"]], ["rooms", ["cb", "flee"]], ["chains", ["rec", "streak"]], ["omens", ["rec", "ending"]], ["curses", ["cb", "curse"]], ["tower", ["rec", "tower"]], ["rift", ["rec", "rift"]], ["trials", ["rec", "asc"]], ["rival", ["rec", "skull"]]]],
	["The necropolis", [["town", ["own", "h-necro"]], ["sieges", ["rec", "siege"]], ["faith", ["crypt", "shrine"]], ["pit", ["rec", "hit"]], ["crypt", ["crypt", "hall"]], ["research", ["coin", "rp"]], ["trade", ["coin", "tok"]]]],
	["The valley", [["valley", ["own", "map"]], ["villages", ["own", "h-necro"]], ["valleypeople", ["own", "h-hero"]], ["raids", ["cb", "spear"]], ["bounties", ["coin", "seal"]]]],
	["The Ledger", [["records", ["rec", "asc"]], ["modes", ["crypt", "maze"]], ["codes", ["coin", "seal"]], ["playlog", ["rec", "rewrite"]], ["endings", ["rec", "ending"]]]]]

static func _shelves() -> Array:   # SHELVES, with any page they forget on the last one
	var out := SHELVES.duplicate(true)
	var seen := {}
	for sh in out:
		for p in sh[1]: seen[p[0]] = true
	for c in J.iter(L_UiCodex.CODEX):
		var k := J.s(J.gi(c, 0.0))
		if k != "ask" and not seen.has(k): out[-1][1].append([k, ["own", "h-ledger"]])
	return out

static func _cx_name(k: String) -> String:
	if k == "help": return tx("How to play")
	for c in J.iter(L_UiCodex.CODEX):
		if J.s(J.gi(c, 0.0)) == k: return tx(J.gi(c, 1.0))
	return ""

static func codex_html() -> String:
	var k := J.s(_ui("cx")) if J.t(_ui("cx")) else "ask"
	if _cx_name(k) == "": k = "ask"
	var fresh := J.to_array(L_UiCodex.cxFresh(k if k != "help" else "ask"))
	var o := {"title": tx("Codex"), "ph": tx("Search every page (poison, armor, Lifedrain...)"), "typed": J.s(_ui("cxq")) if J.t(_ui("cxq")) else ""}
	var tile := func(p) -> Dictionary: return {"a": "cx", "k": p[0], "g": p[1], "name": _cx_name(p[0]), "new": fresh.has(p[0]), "sel": p[0] == k}
	if J.t(L_UiCodex.cxQuery()):
		o["hits"] = _hits(J.s(L_UiCodex.cxQuery()), tile)
		return _done("lcodex", o)
	var shelves := _shelves()
	if k == "ask":
		o["new_tip"] = tx("Changed since you last read it")
		o["ask"] = []
		var i := 0
		for P in J.iter(L_UiCodex.CX_PATHS):
			var L_ := J.to_array(J.gi(P, 1.0))
			o.ask.append({"a": "cxpath", "k": str(i) + "|" + J.s(J.gi(L_[0], 0.0)), "label": tx(J.gi(P, 0.0)), "tip": "\n".join(PackedStringArray(L_.map(func(x): return _cx_name(J.s(J.gi(x, 0.0))))))})
			i += 1
		o["shelves"] = shelves.map(func(sh): return {"t": tx(sh[0]), "tiles": sh[1].map(tile)})
		return _done("lcodex", o)
	o["name"] = _cx_name(k)
	o["back"] = {"a": "cx", "k": "ask", "on": true, "label": tx("Every page")}
	# the way it was reached: a question's pages, or its own shelf
	var P = J.gi(L_UiCodex.CX_PATHS, _ui("cxp")) if _ui("cxp") != null else null
	var way := J.to_array(J.gi(P, 1.0)).map(func(x): return J.s(J.gi(x, 0.0))) if J.t(P) else []
	for sh in shelves:
		for p in sh[1]:
			if p[0] == k: o["g"] = p[1]
		if not way.has(k) and sh[1].any(func(p): return p[0] == k):
			o["way_t"] = tx(sh[0])
			o["way"] = sh[1].map(tile)
	if way.has(k):
		o["way_t"] = tx(J.gi(P, 0.0))
		o["way"] = []
		for x in way:
			for sh in shelves:
				for p in sh[1]:
					if p[0] == x:
						var t: Dictionary = tile.call(p)
						t["a"] = "cxpath"
						t["k"] = J.s(_ui("cxp")) + "|" + x
						o.way.append(t)
	o["blocks"] = _help() if k == "help" else _blocks(J.s(L_UiCodex.codexSection(k)))
	return _done("lcodex", o)

static func _hits(q: String, tile: Callable) -> Dictionary:   # what the pages say of the word: whole cards, page by page
	var o := {"n": 0, "pages": []}
	for sh in _shelves():
		for p in sh[1]:
			var blocks: Array = _blocks(J.s(L_UiCodex.codexSection(p[0]))) if p[0] != "help" else _help()
			var found := []
			var low := func(s: String) -> bool: return J.s(L_UiCodex.cxLow(s)).contains(q)
			for b in blocks:
				if b.has("p") and low.call(b.p): found.append({"text": b.p})
				for c in b.get("cards", []):
					if low.call(c.get("name", "") + " " + c.get("tag", "") + " " + c.get("text", "")): found.append(c)
			var t: Dictionary = tile.call(p)
			if found.is_empty() and not low.call(t.name): continue
			o.n += maxi(1, found.size())
			o.pages.append({"tile": t, "cards": found, "named": low.call(t.name)})
	# a page called by the word comes first
	var named: Array = o.pages.filter(func(x): return x.named)
	o.pages = named + o.pages.filter(func(x): return not x.named)
	var word := q.replace("<", "").replace(">", "").replace("&", "")
	o["t"] = tx(str(o.n) + " match" + ("es" if o.n > 1 else "") + " for \"" + word + "\".") if o.n > 0 else tx("Nothing in the Codex mentions \"" + word + "\".")
	return o

# a Codex page in pieces: {h} a heading, {p} a paragraph, {cards: [{name, tag, text, ic | g}]} its rows
static func _blocks(html: String) -> Array:
	var out := []
	for m in _all(html, "<p class=\"(group-h|help-p|q-note[^\"]*|lede|u-sub)\">([\\s\\S]*?)</p>|<div class=\"tt-row cx-row[^\"]*\"><div><h4>([\\s\\S]*?)</h4><div class=\"u-sub\">([\\s\\S]*?)</div></div></div>|<div class=\"btns[^\"]*\">[\\s\\S]*?</div>"):
		if m.get_string().begins_with("<div class=\"btns"):   # the pages it leads to
			out.append({"btns": L_Screens._btns(L_Screens._tree(m.get_string()))})
			continue
		var c: String = m.get_string(1)
		if c == "group-h": out.append({"h": tx(m.get_string(2))})
		elif c != "": out.append({"p": _said(m.get_string(2))})
		else:
			var h4: String = m.get_string(3)
			var tag := ""
			var at := h4.rfind(" <span class=\"u-tag\">")
			if at >= 0:
				tag = tx(h4.substr(at))
				h4 = h4.substr(0, at)
			var card := {"name": tx(h4), "tag": tag, "text": _said(m.get_string(4))}
			card.merge(_look(h4))
			if out.is_empty() or not out[-1].has("cards"): out.append({"cards": []})
			out[-1].cards.append(card)
	return out

static var _looks_of := {}
static func _look(title: String) -> Dictionary:   # the picture of what a card is about, by its name in the rules
	if _looks_of.is_empty():
		for k in J.keys(L_GameData.ITEM): _looks_of[J.s(J.g(J.gi(L_GameData.ITEM, k), "name"))] = ["item", k]
		for k in J.keys(L_GamePhasesTown.BUILD): _looks_of[J.s(J.g(J.gi(L_GamePhasesTown.BUILD, k), "name"))] = ["bld", k]
		for k in J.keys(L_GameData.ROLES): _looks_of[J.s(J.g(J.gi(L_GameData.ROLES, k), "label"))] = ["role", k]
		var i := 0
		for D_ in J.iter(L_GameData.DUNGEONS):
			_looks_of[J.s(J.g(D_, "name"))] = ["gate", i]
			i += 1
	var t := title
	for m in _all(title, "<[^>]*>"): t = t.replace(m.get_string(), "")
	t = t.strip_edges()
	if J.gi(L_UiIcons.IC, t) != null and _met(t): return {"ic": _mob_ic(t, L_GamePhasesTown.topGate())}
	var hit = _looks_of.get(t)
	if hit == null: return {}
	match J.s(hit[0]):
		"item": return {"ic": L_Screens._ic(L_UiPanels.iico(J.gi(L_GameData.ITEM, hit[1])))}
		"bld": return {"ic": L_Screens._bld_ic(J.s(hit[1]), 3.0)}
		"role": return {"role": J.s(hit[1])}
	return {"rank": J.s(J.gi(L_GameData.RANKS, float(hit[1]))), "ri": hit[1]}

static func _help() -> Array:   # the first steps as a checklist, what opens later as tiles, the keys and the saving in words
	var html := J.s(L_UiLedger.helpHTML())
	var out := []
	var btn := L_PageReader._re("<button class=\"btn primary\" data-a=\"tab\" data-k=\"gates\">(.*?)</button>").search(html)
	if btn != null: out.append({"btns": [L_Screens._btn("tab", "gates", btn.get_string(1), true)]})
	var steps := []
	for x in J.iter(L_UiPanels.FIRST_STEPS):
		var xs = J.exc_save()
		var ok := J.t(J.mcall(x, J.key(1.0), []))
		if J.exc != null: J.exc_take(); ok = false
		J.exc_restore(xs)
		steps.append({"name": tx(J.gi(x, 0.0)), "text": tx(J.gi(x, 2.0)), "done": ok})
	out.append({"h": tx("First steps") + " " + str(steps.filter(func(s): return s.done).size()) + "/" + str(steps.size()), "q": _para(html, "lede")})
	out.append({"cards": steps})
	out.append({"h": tx("What opens later")})
	out.append({"cards": J.to_array(L_UiPanels.HELP_LATER()).map(func(x): return {"name": tx(J.gi(x, 0.0)), "text": tx(J.gi(x, 1.0)), "done": J.t(J.gi(x, 2.0))})})
	return out + _blocks(html.substr(html.find("<p class=\"group-h\">Keys in battle")))
