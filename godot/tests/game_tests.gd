# Translated from src/game-tests.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_GameTests
extends RefCounted

static var TESTS = null
# The first failed check of the running test. A throw in GDScript does not stop the code after it (J.exc only
# stops statements inside a try), so a later catch in game code could clear it and a failing test passed.
static var FAILED = null
static var NODE = null
static var BAD_TEXT = null
static var TABS = null
static var VIEW0 = null
static var FILES = null

static func _top():
	TESTS = []
	NODE = (not not J.t(J.g(J.builtin("window"), "__listeners")))
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = false
	else: J.sk(L_UiIcons.ui, "title", false)
	BAD_TEXT = _RE0
	TABS = ["gates", "vmap", "tower", "rift", "trial", "war", "army", "charms", "fuse", "workshop", "garden", "town", "market", "bm", "pit", "crypt", "library", "pantheon", "skills", "gear", "hforge", "brew", "scars", "purse", "lore", "mem", "titles", "rec", "hist", "bes", "codex", "help", "settings"]
	VIEW0 = J.call_static("JSON", "stringify", [L_Scenes.VIEW])
	var _f1 = func(_rest0 = null, _rest1 = null, _rest2 = null, _rest3 = null, _rest4 = null, _rest5 = null, _rest6 = null, _rest7 = null, _rest8 = null, _rest9 = null, _rest10 = null, _rest11 = null, _rest12 = null, _rest13 = null, _rest14 = null, _rest15 = null):
		var list = J.rest_args([_rest0, _rest1, _rest2, _rest3, _rest4, _rest5, _rest6, _rest7, _rest8, _rest9, _rest10, _rest11, _rest12, _rest13, _rest14, _rest15])
		var _f2 = func(_p0 = null, i = null):
			var label = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var fn = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			if (i is Array or i is Dictionary or (i and i == i)):
				reset()
				pass
			var _xs3 = J.exc_save()
			J.fcall(fn, [])
			pass
			if J.exc != null:
				var e = J.exc_take()
				J.throw_(J.new_obj("Error", [((J.s(label) + ": ") + J.s((((e.get("message") if e is Dictionary else J.g(e, "message")) if (e is Array or e is Dictionary or (e and e == e)) else e) if J.t(((e.get("message") if e is Dictionary else J.g(e, "message")) if (e is Array or e is Dictionary or (e and e == e)) else e)) else e)))]))
				return null
			J.exc_restore(_xs3)
		return J.mc_forEach(list, _f2)
	J.sk(J.builtin("window"), "steps", _f1)
	FILES = ["core.js", "combat.js", "raising-and-minions.js", "items-and-gear.js", "skills.js", "market-forge-trade.js", "bosses-and-foes.js", "tower-and-rift.js", "titles-and-collection.js", "guidance.js", "saves.js", "new-game-plus-and-modes.js", "ui-and-screens.js", "gates-and-runs.js", "story-lore-memorial.js", "codex-history-bestiary.js", "town.js", "sieges.js", "rival-and-nemeses.js", "raids-and-expeditions.js", "faith-corruption-spirits.js", "valley.js", "pit-and-crypt.js", "abbey-and-endings.js", "regressions.js", "playthrough.js"]
	J.sk(J.builtin("window"), "LOTD_T", {"test": J.fv(test), "ok": J.fv(ok), "eq": J.fv(eq), "near": J.fv(near), "finite": J.fv(finite), "fmt": J.fv(fmt), "BAD_TEXT": BAD_TEXT, "cleanHTML": J.fv(cleanHTML), "mulberry32": J.fv(mulberry32), "seed": J.fv(seed_), "fix": J.fv(fix), "seq": J.fv(seq), "H": J.fv(H), "fresh": J.fv(fresh), "setLvl": J.fv(setLvl), "foe": J.fv(foe), "arena": J.fv(arena), "mkMinion": J.fv(mkMinion), "corpse": J.fv(corpse), "raiseScene": J.fv(raiseScene), "wear": J.fv(wear), "give": J.fv(give), "canon": J.fv(canon), "firstDiff": J.fv(firstDiff), "renderAll": J.fv(renderAll), "TABS": TABS, "richState": J.fv(richState), "invariants": J.fv(invariants), "NODE": NODE, "bossFight": J.fv(bossFight), "earn": J.fv(earn), "eventScene": J.fv(eventScene), "cursedRun": J.fv(cursedRun), "wonRoom": J.fv(wonRoom), "master": J.fv(master), "board": J.fv(board), "cdx": J.fv(cdx)})
	var _f4 = func():
		return (float(TESTS.size()) if TESTS is Array else J.length_(TESTS))
	J.sk(J.builtin("window"), "LOTD_TESTS", {"run": J.fv(run), "load": J.fv(load_), "files": FILES, "count": J.getter(_f4), "invariants": J.fv(invariants), "cleanHTML": J.fv(cleanHTML), "mulberry32": J.fv(mulberry32)})

static func _fail(e) -> void:
	if FAILED == null: FAILED = e
	J.throw_(e)

# Whether a game function of that name exists (the JS tests asked window[name] or eval(name); in Godot the
# rules' functions are static methods of the game's script classes, not globals).
static var _FN_NAMES := {}
static func fnExists(name = null) -> bool:
	if J.eq(J.typeof_(J.gi(J.builtin("window"), name)), "function"): return true
	if _FN_NAMES.is_empty():
		for c in ProjectSettings.get_global_class_list():
			if not String(c["path"]).begins_with("res://game/"): continue
			var sc = load(c["path"])
			if sc is Script:
				for m in sc.get_script_method_list(): _FN_NAMES[m["name"]] = true
	return _FN_NAMES.has(J.s(name))

# The source text of a Home page's drawer (HOME_PANEL[k] in ui_screens.gd): the JS test read String(fn);
# a Godot lambda prints as "<anonymous lambda>", so it is read from the script's own source.
static func panelSource(k = null) -> String:
	var src: String = load("res://game/ui_screens.gd").source_code
	var m := RegEx.create_from_string("\"" + J.s(k) + "\": (_f\\d+)[,}]").search(src)
	if m == null: return ""
	var at := src.find("\tvar " + m.get_string(1) + " = func")
	if at < 0: return ""
	var nx := src.find("\n\tvar _f", at + 1)
	return src.substr(at, (nx if nx > 0 else src.length()) - at)

static func test(name = null, fn = null):
	return J.mc_push(TESTS, {"name": name, "fn": fn})

static func fmt(v = null):
	return J.call_static("JSON", "stringify", [v])

static func ok(c = null, msg = null):
	if not (c is Array or c is Dictionary or (c and c == c)):
		_fail(J.new_obj("Error", [(msg if (msg is Array or msg is Dictionary or (msg and msg == msg)) else "expected true")]))
		return null

static func eq(a = null, b = null, msg = null):
	if (not J.eq(a, b)):
		_fail(J.new_obj("Error", [((((((J.s(msg) + ": ") if (msg is Array or msg is Dictionary or (msg and msg == msg)) else "") + "expected ") + J.s(fmt(b))) + ", got ") + J.s(fmt(a)))]))
		return null

static func near(a = null, b = null, tol = null, msg = null):
	if not J.le(J.m_abs((J.n(a) - J.n(b))), tol):
		_fail(J.new_obj("Error", [((((((((J.s(msg) + ": ") if (msg is Array or msg is Dictionary or (msg and msg == msg)) else "") + "expected ") + J.s(b)) + " ±") + J.s(tol)) + ", got ") + J.s(a))]))
		return null

static func finite(v = null, msg = null):
	if ((not J.eq(J.typeof_(v), "number")) or not J.is_finite_(v)):
		_fail(J.new_obj("Error", [((J.s((msg if (msg is Array or msg is Dictionary or (msg and msg == msg)) else "value")) + " is not a finite number: ") + J.s(v))]))
		return null

static func cleanHTML(h = null, where = null):
	var m = J.mc_match(h, BAD_TEXT)
	if (m is Array or m is Dictionary or (m and m == m)):
		var i = J.mc_indexOf(h, (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)))
		_fail(J.new_obj("Error", [(((((J.s((where if (where is Array or where is Dictionary or (where and where == where)) else "page")) + " shows \"") + J.s((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)))) + "\": …") + J.mc_replace(J.mc_slice(h, J.m_max_v([0.0, (J.n(i) - 80.0)]), J.add(i, 40.0)), J.re("\\s+", "g"), " ")) + "…")]))
		return null

static func mulberry32(a_in = null):
	var a = [a_in]
	var _f1 = func():
		a[0] = J.bor(a[0], 0.0)
		a[0] = J.bor(J.add(a[0], 1831565813.0), 0.0)
		var t = J.m_imul(J.bxor(a[0], J.ushr(a[0], 15.0)), J.bor(1.0, a[0]))
		t = J.bxor(J.add(t, J.m_imul(J.bxor(t, J.ushr(t, 7.0)), J.bor(61.0, t))), t)
		return J.div(J.ushr(J.bxor(t, J.ushr(t, 14.0)), 0.0), 4294967296.0)
	return _f1

static func seed_(n = null):
	J.sk(J.builtin("Math"), "random", mulberry32(n))

static func fix(v = null):
	var _f1 = func():
		return v
	J.sk(J.builtin("Math"), "random", _f1)

static func seq(list = null, after = null):
	var i = [null]
	i[0] = 0.0
	var _f1 = func():
		var _t3 = null
		if J.lt(i[0], (float(list.size()) if list is Array else J.length_(list))):
			var _t4 = J.n(i[0])
			i[0] = _t4 + 1.0
			_t3 = J.gi(list, _t4)
		else:
			_t3 = (0.5 if (after == null) else after)
		return _t3
	J.sk(J.builtin("Math"), "random", _f1)

static func H(b = null):
	return J.m_max_v([1.0, J.m_round((J.n(b) * (0.85 + (0.5 * 0.3))))])

static func fresh(lvl = null):
	L_GamePlayer.newGame()
	if L_GameData.S is Dictionary: L_GameData.S["firstRaise"] = 0.0
	else: J.sk(L_GameData.S, "firstRaise", 0.0)
	if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
	else: J.sk(L_GameData.S, "notices", [])
	for k in J.keys(L_UiIcons.ui):
		J.del(L_UiIcons.ui, k)
		pass
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
	else: J.sk(L_UiIcons.ui, "confirm", null)
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
	else: J.sk(L_UiIcons.ui, "tab", "gates")
	if L_GameData.S is Dictionary: L_GameData.S["omen"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null}
	else: J.sk(L_GameData.S, "omen", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "id": null})
	if ((lvl is Array or lvl is Dictionary or (lvl and lvl == lvl)) and J.gt(lvl, 1.0)):
		setLvl(lvl)
		pass
	return L_GameData.S

static func setLvl(l = null):
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", l)
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", L_GamePlayer.pMana())

static func foe(o = null):
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("uid") if _o3 is Dictionary else J.g(_o3, "uid")))
	if _o3 is Dictionary: _o3["uid"] = _t4 + 1.0
	else: J.sk(_o3, "uid", _t4 + 1.0)
	var e = J.call_static("Object", "assign", [{"id": ("e" + J.s((_t4 + 1.0))), "name": "Test Foe", "base": "Tunnel Rat", "role": "vanguard", "rankI": 0.0, "lvl": 1.0, "hf": 1.0, "af": 1.0, "boss": false, "elite": false, "maxHp": 1000.0, "hp": 1000.0, "atk": 1.0, "dead": false}, o])
	if (((o is Array or o is Dictionary or (o and o == o)) and ((o.get("hp") if o is Dictionary else J.g(o, "hp")) != null)) and ((o.get("maxHp") if o is Dictionary else J.g(o, "maxHp")) == null)):
		if e is Dictionary: e["maxHp"] = (o.get("hp") if o is Dictionary else J.g(o, "hp"))
		else: J.sk(e, "maxHp", (o.get("hp") if o is Dictionary else J.g(o, "hp")))
		pass
	return e

static func arena(list = null, di = null):
	di = (di if (di is Array or di is Dictionary or (di and di == di)) else 0.0)
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
	else: J.sk(L_GameData.S, "mode", "town")
	if L_GameData.S is Dictionary: L_GameData.S["run"] = null
	else: J.sk(L_GameData.S, "run", null)
	if J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.g(J.gi(L_GameData.RK, di), "unlock")):
		setLvl(J.g(J.gi(L_GameData.RK, di), "unlock"))
		pass
	if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
	else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
	L_GameRuns.startRun(di)
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if r is Dictionary: r["enemies"] = list
	else: J.sk(r, "enemies", list)
	if r is Dictionary: r["target"] = J.g((list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)), "id")
	else: J.sk(r, "target", J.g((list[0] if list is Array and list.size() > 0 else J.gi(list, 0.0)), "id"))
	if r is Dictionary: r["log"] = []
	else: J.sk(r, "log", [])
	return r

static func mkMinion(o = null):
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("uid") if _o1 is Dictionary else J.g(_o1, "uid")))
	if _o1 is Dictionary: _o1["uid"] = _t2 + 1.0
	else: J.sk(_o1, "uid", _t2 + 1.0)
	var m = J.call_static("Object", "assign", [{"uid": (_t2 + 1.0), "armed": false, "eq": null, "nick": ("Mn" + J.s((L_GameData.S.get("uid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "uid")))), "name": "Tunnel Rat", "kind": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 1.0, "xp": 0.0, "boss": false, "elite": false, "hf": 1.0, "af": 1.0, "hp": 1.0, "maxHp": null, "atk": 0.0, "lvl0": null, "stage": 0.0, "traits": []}, o])
	if ((m.get("lvl0") if m is Dictionary else J.g(m, "lvl0")) == null):
		if m is Dictionary: m["lvl0"] = (m.get("lvl") if m is Dictionary else J.g(m, "lvl"))
		else: J.sk(m, "lvl0", (m.get("lvl") if m is Dictionary else J.g(m, "lvl")))
		pass
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
	else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
	J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)
	return m

static func corpse(o = null):
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("uid") if _o3 is Dictionary else J.g(_o3, "uid")))
	if _o3 is Dictionary: _o3["uid"] = _t4 + 1.0
	else: J.sk(_o3, "uid", _t4 + 1.0)
	return J.call_static("Object", "assign", [{"id": ("c" + J.s((_t4 + 1.0))), "armed": false, "name": "Tunnel Rat", "base": "Tunnel Rat", "role": "striker", "rankI": 0.0, "lvl": 1.0, "hf": 0.85, "af": 1.1, "boss": false, "elite": false, "tried": false, "result": null, "minion": null}, o])

static func raiseScene(list = null, lvl = null):
	arena([foe()], 0.0)
	if (lvl is Array or lvl is Dictionary or (lvl and lvl == lvl)):
		setLvl(lvl)
		pass
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "raise"
	else: J.sk(L_GameData.S, "mode", "raise")
	J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses", list)
	J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lastXp", 0.0)
	return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))

static func wear(id = null):
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("uid") if _o1 is Dictionary else J.g(_o1, "uid")))
	if _o1 is Dictionary: _o1["uid"] = _t2 + 1.0
	else: J.sk(_o1, "uid", _t2 + 1.0)
	J.si((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), J.g(J.gi(L_GameData.ITEM, id), "slot"), {"u": (_t2 + 1.0), "id": id})

static func give(id = null):
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("uid") if _o1 is Dictionary else J.g(_o1, "uid")))
	if _o1 is Dictionary: _o1["uid"] = _t2 + 1.0
	else: J.sk(_o1, "uid", _t2 + 1.0)
	var it = {"u": (_t2 + 1.0), "id": id}
	J.mc_push((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), it)
	return it

static func canon(o = null):
	var _f1 = func(_k = null, v = null):
		var _f2 = func(a = null, x = null):
			J.si(a, x, J.gi(v, x))
			return a
		return (J.mc_reduce(J.mc_sort(J.call_static("Object", "keys", [v])), _f2, {}) if (((v is Array or v is Dictionary or (v and v == v)) and J.eq(J.typeof_(v), "object")) and not J.call_static("Array", "isArray", [v])) else v)
	return J.call_static("JSON", "stringify", [o, _f1])

static func firstDiff(a = null, b = null, p = null):
	p = (p if (p is Array or p is Dictionary or (p and p == p)) else "")
	if J.eq(canon(a), canon(b)):
		return null
	if (((not (a is Array or a is Dictionary or (a and a == a)) or not (b is Array or b is Dictionary or (b and b == b))) or (not J.eq(J.typeof_(a), "object"))) or (not J.eq(J.typeof_(b), "object"))):
		return ((((J.s(p) + ": ") + J.s(fmt(a))) + " vs ") + J.s(fmt(b)))
	for k in J.iter(J.new_obj("Set", [J.mc_concat(J.call_static("Object", "keys", [a]), J.call_static("Object", "keys", [b]))])):
		var d = firstDiff(J.gi(a, k), J.gi(b, k), ((J.s(p) + ".") + J.s(k)))
		if (d is Array or d is Dictionary or (d and d == d)):
			return d
		pass
	return p

## What the screen shows now, as text to search: the page's HTML, and what the native screens on it say and offer.
static func renderAll(where = null):
	L_UiInput.render()
	L_Screens.reset()
	var town := J.eq(J.g(L_GameData.S, "mode"), "town")
	var h := J.s(L_UiScreens.townHTML() if town else L_Inside.mainHTML())
	if town: h += J.s(L_UiPanels.goalsHTML()) + J.s(L_UiPanels.statusHTML())
	h = shown(h)
	cleanHTML(h, where)
	return h

## A page, or a piece of one, with what the native screens placed in it say and offer.
static func shown(h) -> String:
	var said := PackedStringArray([J.s(h)])
	var data = L_Screens.data() if said[0].contains("<lotdscreen") else null
	if data is Dictionary:
		for k in data:
			if said[0].contains("<lotdscreen k=\"" + str(k) + "\""): _said(data[k], said)
	return "\n".join(said).replace("·", "&middot;").replace("→", "&rarr;").replace("−", "&minus;")

## Whether a page says all of these words, whatever markup or capitals is around them.
static func says(page, words: Array) -> bool:
	var t := _words(J.s(page))
	return words.all(func(w): return t.contains(_words(J.s(w))))

static func _words(h: String) -> String:
	h = L_PageReader._re("<svg[\\s\\S]*?</svg>|<[^>]*>").sub(h, "", true)
	for e in [["&middot;", "·"], ["&rarr;", "→"], ["&minus;", "−"], ["&#39;", "'"], ["&quot;", "\""], ["&lt;", "<"], ["&gt;", ">"], ["&amp;", "&"]]: h = h.replace(e[0], e[1])
	return h.to_lower()

## The Board, opened over the page.
static func board_page() -> String:
	var was = L_UiIcons.ui.get("board")
	L_UiIcons.ui["board"] = true
	var h = renderAll("board")
	L_UiIcons.ui["board"] = was
	return h

static func _said(v, out: PackedStringArray) -> void:
	if v is String:
		out.append(v.replace("&", "&amp;") if not v.contains("<") else v)
	elif v is Array:
		for x in v: _said(x, out)
	elif v is Dictionary:
		if v.get("a") is String:
			out.append("<button data-a=\"%s\" data-k=\"%s\"%s>" % [v.a, "" if v.get("k") == null else J.s(v.k), "" if J.t(v.get("on", true)) else " disabled"])
		for k in v: _said(v[k], out)

static func richState():
	fresh(30.0)
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if P_ is Dictionary: P_["sp"] = 4.0
	else: J.sk(P_, "sp", 4.0)
	if P_ is Dictionary: P_["pts"] = 2.0
	else: J.sk(P_, "pts", 2.0)
	var _f1 = func(s = null):
		J.si((P_.get("skills") if P_ is Dictionary else J.g(P_, "skills")), (s.get("id") if s is Dictionary else J.g(s, "id")), 3.0)
		return 3.0
	J.mc_forEach(L_GameSkillsMarket.SKILLS, _f1)
	J.sk_acc(L_GameData.S, "gold", 99999.0)
	if L_GameData.S is Dictionary: L_GameData.S["belt"] = {"hp": 3.0, "mp": 3.0}
	else: J.sk(L_GameData.S, "belt", {"hp": 3.0, "mp": 3.0})
	if L_GameData.S is Dictionary: L_GameData.S["bagLv"] = (float(L_GameData.BAG_COST.size()) if L_GameData.BAG_COST is Array else J.length_(L_GameData.BAG_COST))
	else: J.sk(L_GameData.S, "bagLv", (float(L_GameData.BAG_COST.size()) if L_GameData.BAG_COST is Array else J.length_(L_GameData.BAG_COST)))
	if L_GameData.S is Dictionary: L_GameData.S["salts"] = L_GameRuns.SALT_MAX
	else: J.sk(L_GameData.S, "salts", L_GameRuns.SALT_MAX)
	if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 2.0
	else: J.sk(L_GameData.S, "ngp", 2.0)
	if L_GameData.S is Dictionary: L_GameData.S["day"] = 40.0
	else: J.sk(L_GameData.S, "day", 40.0)
	var _f2 = func(id = null):
		return give(id)
	J.mc_forEach(J.call_static("Object", "keys", [L_GameData.ITEM]), _f2)
	wear("w11")
	wear("w12")
	wear("w10")
	var _f3 = func(k = null):
		J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k, 2.0)
		return 2.0
	J.mc_forEach(J.call_static("Object", "keys", [L_GameSkillsMarket.TROPHY]), _f3)
	var _f4 = func(n = null):
		var _t5 = J.add(L_GameData.KNOW_AT, 1.0)
		J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), n, _t5)
		return _t5
	J.mc_forEach(L_GamePlayer.allNames(), _f4)
	J.sk((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best", 120.0)
	var _f6 = func(_u = null, i = null):
		J.si(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "got"), ("w" + J.s(J.add(i, 1.0))), true)
		return true
	J.mc_forEach(L_GameData.TW_UNIQ, _f6)
	L_GamePlayer.checkTitles()
	var _f7 = func(t = null):
		J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), (t.get("id") if t is Dictionary else J.g(t, "id")), 1.0)
		return 1.0
	J.mc_forEach(L_GamePlayer.TITLES, _f7)
	J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel", "d_all")
	J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0})
	var _o8 = L_GameData.S
	var _t9 = J.n((_o8.get("uid") if _o8 is Dictionary else J.g(_o8, "uid")))
	if _o8 is Dictionary: _o8["uid"] = _t9 + 1.0
	else: J.sk(_o8, "uid", _t9 + 1.0)
	var _o10 = L_GameData.S
	var _t11 = J.n((_o10.get("uid") if _o10 is Dictionary else J.g(_o10, "uid")))
	if _o10 is Dictionary: _o10["uid"] = _t11 + 1.0
	else: J.sk(_o10, "uid", _t11 + 1.0)
	var _o12 = L_GameData.S
	var _t13 = J.n((_o12.get("uid") if _o12 is Dictionary else J.g(_o12, "uid")))
	if _o12 is Dictionary: _o12["uid"] = _t13 + 1.0
	else: J.sk(_o12, "uid", _t13 + 1.0)
	mkMinion({"name": "Warren Bandit", "kind": "Warren Bandit", "armed": true, "eq": {"weapon": {"u": (_t9 + 1.0), "id": "2-wa"}, "armor": {"u": (_t11 + 1.0), "id": "2-aa"}, "relic": {"u": (_t13 + 1.0), "id": "2-ta"}}, "traits": ["thick"]})
	mkMinion({"name": "The Rat King", "kind": "The Rat King", "role": "reaper", "boss": true, "traits": ["vicious", "leech"], "lvl": 20.0, "lvl0": 10.0, "stage": 2.0})
	mkMinion({"name": "Imp", "kind": "Imp", "tw": 30.0, "rankI": 3.0, "lvl": 20.0, "traits": ["gravebound"], "stage": 1.0})
	mkMinion({"name": "Ashen Drowned Priest", "kind": "Drowned Priest", "role": "mender", "rankI": 1.0, "elite": true, "lvl": 12.0, "traits": ["stalwart", "frenzied"]})
	var _f14 = func(it = null, i_1 = null):
		if (not J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq")) and J.t(J.mod(i_1, 2.0))):
			if it is Dictionary: it["ro"] = L_GameData.rollItem((it.get("id") if it is Dictionary else J.g(it, "id")), true)
			else: J.sk(it, "ro", L_GameData.rollItem((it.get("id") if it is Dictionary else J.g(it, "id")), true))
			pass
	J.mc_forEach((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f14)
	if L_GameData.S is Dictionary: L_GameData.S["hist"] = []
	else: J.sk(L_GameData.S, "hist", [])
	var i_2 = 0.0
	var _first15 = true
	while true:
		if not _first15:
			i_2 = J.n(i_2) + 1.0
			pass
		_first15 = false
		if not (J.lt(i_2, 25.0)):
			break
		var r = {"di": J.mod(i_2, 6.0), "tw": (J.add(10.0, i_2) if J.eq(J.mod(i_2, 5.0), 0.0) else 0.0), "tw0": (10.0 if J.eq(J.mod(i_2, 5.0), 0.0) else 0.0), "won": 3.0, "kills": 9.0, "gained": 400.0, "goldTot": 120.0, "items": 2.0, "raised": 1.0, "mod": (null if J.t(J.mod(i_2, 3.0)) else "drought"), "cleared": J.eq(J.mod(i_2, 2.0), 0.0)}
		if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
		else: J.sk(L_GameData.S, "mode", "town")
		L_GameGateRules.recordRun(L_GameData.S, r, J.gi(["cleared", "fell", "fled", "left"], J.mod(i_2, 4.0)))
		pass
	if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 2.0, "id": "horde"}
	else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": 2.0, "id": "horde"})
	if L_GameData.S is Dictionary: L_GameData.S["notices"] = [{"m": "A notice.", "c": "info"}, {"m": "A bad one.", "c": "bad"}]
	else: J.sk(L_GameData.S, "notices", [{"m": "A notice.", "c": "info"}, {"m": "A bad one.", "c": "bad"}])
	return L_GameData.S

static func invariants(where = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var w = ((" (" + J.s(where)) + ")")
	ok(J.mc_includes(["town", "battle", "raise", "defeat", "siege"], (L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))), (("unknown mode " + J.s((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")))) + J.s(w)))
	finite((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), ("player hp" + J.s(w)))
	finite((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), ("player mana" + J.s(w)))
	finite((P_.get("xp") if P_ is Dictionary else J.g(P_, "xp")), ("xp" + J.s(w)))
	finite(J.g(L_GameData.S, "gold"), ("gold" + J.s(w)))
	finite((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), ("shield" + J.s(w)))
	ok(J.le((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()), (((("player hp " + J.s((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")))) + " above max ") + J.s(L_GamePlayer.pMax())) + J.s(w)))
	ok((J.le((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()) if J.t(J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 0.0)) else J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 0.0)), (((("mana " + J.s((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")))) + " outside 0..") + J.s(L_GamePlayer.pMana())) + J.s(w)))
	ok(J.ge(J.g(L_GameData.S, "gold"), 0.0), ("gold below zero" + J.s(w)))
	ok(J.call_static("Number", "isInteger", [J.g(L_GameData.S, "gold")]), ((("gold " + J.s(J.g(L_GameData.S, "gold"))) + " not a whole number") + J.s(w)))
	ok((J.le((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), L_GameData.WATCHES) if J.t(J.ge((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0)) else J.ge((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0)), (("watches " + J.s((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")))) + J.s(w)))
	ok((J.lt((P_.get("xp") if P_ is Dictionary else J.g(P_, "xp")), J.fcall(L_GameData.need, [(P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))])) if J.t(J.ge((P_.get("xp") if P_ is Dictionary else J.g(P_, "xp")), 0.0)) else J.ge((P_.get("xp") if P_ is Dictionary else J.g(P_, "xp")), 0.0)), ((("xp " + J.s((P_.get("xp") if P_ is Dictionary else J.g(P_, "xp")))) + " not rolled into a level") + J.s(w)))
	ok(J.le(L_GameSkillsMarket.armyUsed(), J.add(J.add(L_GamePlayer.ARMY_CAP, L_GamePhasesTown.bl("crypt")), L_GameTown2.cryptSlot())), ("army larger than its cap" + J.s(w)))
	finite(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), ("dust" + J.s(w)))
	ok(J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), 0.0), ("dust below zero" + J.s(w)))
	var own = J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), ((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []))
	var _f1 = func(m = null):
		return (not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m))
	var _f2 = func(m_1 = null):
		var _t3 = (not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m_1))
		return ((not J.mc_includes(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), m_1)) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t4 = J.mc_every(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1)
	ok((J.mc_every(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []), _f2) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4), ("a minion in two lists" + J.s(w)))
	for m_2 in J.iter(own):
		finite((m_2.get("hp") if m_2 is Dictionary else J.g(m_2, "hp")), ("minion hp" + J.s(w)))
		finite((m_2.get("maxHp") if m_2 is Dictionary else J.g(m_2, "maxHp")), ("minion maxHp" + J.s(w)))
		finite((m_2.get("atk") if m_2 is Dictionary else J.g(m_2, "atk")), ("minion atk" + J.s(w)))
		ok(J.le((m_2.get("hp") if m_2 is Dictionary else J.g(m_2, "hp")), (m_2.get("maxHp") if m_2 is Dictionary else J.g(m_2, "maxHp"))), ((J.s((m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick"))) + " hp above max") + J.s(w)))
		ok(J.le((m_2.get("lvl") if m_2 is Dictionary else J.g(m_2, "lvl")), J.m_max_v([J.add((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), 2.0), (m_2.get("lvl0") if m_2 is Dictionary else J.g(m_2, "lvl0"))])), ((J.s((m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick"))) + " grew past the level cap") + J.s(w)))
		var c = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [m_2])])
		L_GamePlayer.syncMinion(c)
		ok((J.eq((c.get("atk") if c is Dictionary else J.g(c, "atk")), (m_2.get("atk") if m_2 is Dictionary else J.g(m_2, "atk"))) if J.t(J.eq((c.get("maxHp") if c is Dictionary else J.g(c, "maxHp")), (m_2.get("maxHp") if m_2 is Dictionary else J.g(m_2, "maxHp")))) else J.eq((c.get("maxHp") if c is Dictionary else J.g(c, "maxHp")), (m_2.get("maxHp") if m_2 is Dictionary else J.g(m_2, "maxHp")))), ((((((((((J.s((m_2.get("nick") if m_2 is Dictionary else J.g(m_2, "nick"))) + " has stale stats (") + J.s((m_2.get("maxHp") if m_2 is Dictionary else J.g(m_2, "maxHp")))) + "/") + J.s((m_2.get("atk") if m_2 is Dictionary else J.g(m_2, "atk")))) + ", should be ") + J.s((c.get("maxHp") if c is Dictionary else J.g(c, "maxHp")))) + "/") + J.s((c.get("atk") if c is Dictionary else J.g(c, "atk")))) + ")") + J.s(w)))
		pass
	var seen = J.new_obj("Set", [])
	var all = J.mc_concat((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.mc_filter(J.call_static("Object", "values", [(L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))]), J.builtin("Boolean")))
	var _f5 = func(m_3 = null):
		var _f6 = func(x = null):
			return (J.mc_push(all, x) if (x is Array or x is Dictionary or (x and x == x)) else x)
		return (J.mc_forEach(J.call_static("Object", "values", [(m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq"))]), _f6) if J.t((m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq"))) else (m_3.get("eq") if m_3 is Dictionary else J.g(m_3, "eq")))
	J.mc_forEach(own, _f5)
	for it in J.iter(all):
		ok(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), (("unknown item " + J.s((it.get("id") if it is Dictionary else J.g(it, "id")))) + J.s(w)))
		ok((not J.mc_has(seen, (it.get("u") if it is Dictionary else J.g(it, "u")))), (("two items share id " + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + J.s(w)))
		J.mc_add(seen, (it.get("u") if it is Dictionary else J.g(it, "u")))
		ok(J.le((it.get("u") if it is Dictionary else J.g(it, "u")), (L_GameData.S.get("uid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "uid"))), ("item id above S.uid" + J.s(w)))
		pass
	for k in J.keys((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))):
		ok((J.gt(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k), 0.0) if J.t(J.gi(L_GameSkillsMarket.TROPHY, k)) else J.gi(L_GameSkillsMarket.TROPHY, k)), (("bad trophy entry " + J.s(k)) + J.s(w)))
		pass
	for k_1 in J.iter(L_GameBrew.DRINK_IDS):
		var _t7 = J.ge((J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_1) if J.t(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_1)) else 0.0), 0.0)
		ok((J.le((J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_1) if J.t(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_1)) else 0.0), L_GameBrew.BELT_CAP) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7), (((("belt " + J.s(k_1)) + " = ") + J.s(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_1))) + J.s(w)))
		pass
	if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))):
		for e in J.iter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")):
			finite((e.get("hp") if e is Dictionary else J.g(e, "hp")), ("foe hp" + J.s(w)))
			finite((e.get("atk") if e is Dictionary else J.g(e, "atk")), ("foe atk" + J.s(w)))
			ok((J.le((e.get("hp") if e is Dictionary else J.g(e, "hp")), (e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) if J.t(J.ge((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) else J.ge((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)), (((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " hp ") + J.s((e.get("hp") if e is Dictionary else J.g(e, "hp")))) + "/") + J.s((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")))) + J.s(w)))
			pass
		pass
	if (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") or J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege")):
		ok((not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))), (("a run is left over in " + J.s((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")))) + J.s(w)))
		pass
	else:
		ok((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), ("no run outside town" + J.s(w)))
		pass
	var g = ((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")) if J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) else {})
	ok((J.call_static("Number", "isInteger", [(g.get("next") if g is Dictionary else J.g(g, "next"))]) if J.t(J.ge((g.get("next") if g is Dictionary else J.g(g, "next")), 0.0)) else J.ge((g.get("next") if g is Dictionary else J.g(g, "next")), 0.0)), (("siege day " + J.s((g.get("next") if g is Dictionary else J.g(g, "next")))) + J.s(w)))
	ok((((g.get("dmg") if g is Dictionary else J.g(g, "dmg")) == null) if J.t(((g.get("dmg") if g is Dictionary else J.g(g, "dmg")) == null)) else (J.gt(L_GamePhasesTown.blRaw((g.get("dmg") if g is Dictionary else J.g(g, "dmg"))), 0.0) if J.t(J.gi(L_GamePhasesTown.BUILD, (g.get("dmg") if g is Dictionary else J.g(g, "dmg")))) else J.gi(L_GamePhasesTown.BUILD, (g.get("dmg") if g is Dictionary else J.g(g, "dmg"))))), (("a damaged building that is not built: " + J.s((g.get("dmg") if g is Dictionary else J.g(g, "dmg")))) + J.s(w)))
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"):
		ok((J.fcall(L_GamePhasesTown.siegeOpen, []) if J.t((g.get("pending") if g is Dictionary else J.g(g, "pending"))) else (g.get("pending") if g is Dictionary else J.g(g, "pending"))), ("a siege screen with no siege pending" + J.s(w)))
		pass
	if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))):
		ok(((g.get("pending") if g is Dictionary else J.g(g, "pending")) if J.t((g.get("pending") if g is Dictionary else J.g(g, "pending"))) else (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))), ("a siege fought that is not pending" + J.s(w)))
		var _t8 = J.lt(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"), (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms")) else L_GamePhasesTown.SIEGE_WAVES))
		ok((J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms"), L_GameFights.PURGE_WAVES if J.t(J.g(L_GameData.S.run, "purge")) else L_GameSiege2.siegeRooms((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tier") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tier")) else 1.0))) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8), (("siege wave " + J.s(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"))) + J.s(w)))
		pass
	var _t9 = J.call_static("Array", "isArray", [(L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))])
	var _f10 = func(e_1 = null):
		return (J.gi(L_GameData.RANKS, (e_1.get("rk") if e_1 is Dictionary else J.g(e_1, "rk"))) if J.t((J.eq(J.typeof_((e_1.get("nick") if e_1 is Dictionary else J.g(e_1, "nick"))), "string") if (e_1 is Array or e_1 is Dictionary or (e_1 and e_1 == e_1)) else e_1)) else (J.eq(J.typeof_((e_1.get("nick") if e_1 is Dictionary else J.g(e_1, "nick"))), "string") if (e_1 is Array or e_1 is Dictionary or (e_1 and e_1 == e_1)) else e_1))
	var _t11 = (J.le(J.length_((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))), L_GamePhasesTown.MEM_MAX) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)
	ok((J.mc_every((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")), _f10) if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else _t11), ("a bad Memorial" + J.s(w)))
	var _t12 = J.call_static("Array", "isArray", [(L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts"))])
	ok((J.eq(J.length_((L_GameData.S.get("loadouts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "loadouts"))), L_GamePhasesTown.LOADOUT_N) if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else _t12), ("loadouts" + J.s(w)))
	var R = (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))
	ok((((not J.t((R.get("name") if R is Dictionary else J.g(R, "name")))) if J.t((not J.t((R.get("name") if R is Dictionary else J.g(R, "name"))))) else J.mc_includes(L_GameRivalTrials.RIVAL_NAMES, (R.get("name") if R is Dictionary else J.g(R, "name")))) if J.t((J.eq(J.typeof_((R.get("name") if R is Dictionary else J.g(R, "name"))), "string") if (R is Array or R is Dictionary or (R and R == R)) else R)) else (J.eq(J.typeof_((R.get("name") if R is Dictionary else J.g(R, "name"))), "string") if (R is Array or R is Dictionary or (R and R == R)) else R)), ("rival name" + J.s(w)))
	if (R is Array or R is Dictionary or (R and R == R)):
		for k_2 in J.iter(["met", "enc", "wins", "losses", "thefts", "step", "next", "warned", "done", "steal"]):
			var _t13 = J.call_static("Number", "isInteger", [J.gi(R, k_2)])
			ok((J.ge(J.gi(R, k_2), 0.0) if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else _t13), (((("rival " + J.s(k_2)) + " = ") + J.s(J.gi(R, k_2))) + J.s(w)))
			pass
		# a New Game+ rival with a new name keeps the old record but meets you afresh (enc from 0)
		ok((J.le if J.t(L_GameData.S.get("ngp")) else J.eq).call((R.get("enc") if R is Dictionary else J.g(R, "enc")), J.add((R.get("wins") if R is Dictionary else J.g(R, "wins")), (R.get("losses") if R is Dictionary else J.g(R, "losses")))), (((((("rival record " + J.s((R.get("enc") if R is Dictionary else J.g(R, "enc")))) + " vs ") + J.s((R.get("wins") if R is Dictionary else J.g(R, "wins")))) + "+") + J.s((R.get("losses") if R is Dictionary else J.g(R, "losses")))) + J.s(w)))
		ok((J.eq((R.get("page") if R is Dictionary else J.g(R, "page")), (-1.0)) if J.t(J.eq((R.get("page") if R is Dictionary else J.g(R, "page")), (-1.0))) else (J.lt((R.get("page") if R is Dictionary else J.g(R, "page")), ((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")) if J.t((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages"))) else 0.0)) if J.t(J.ge((R.get("page") if R is Dictionary else J.g(R, "page")), 0.0)) else J.ge((R.get("page") if R is Dictionary else J.g(R, "page")), 0.0))), (("a borrowed page that is not owned: " + J.s((R.get("page") if R is Dictionary else J.g(R, "page")))) + J.s(w)))
		ok((J.eq((R.get("gi") if R is Dictionary else J.g(R, "gi")), (-1.0)) if J.t(J.eq((R.get("gi") if R is Dictionary else J.g(R, "gi")), (-1.0))) else (not not J.t(J.gi(L_GameData.RK, (R.get("gi") if R is Dictionary else J.g(R, "gi")))))), (("rival gate " + J.s((R.get("gi") if R is Dictionary else J.g(R, "gi")))) + J.s(w)))
		if not J.t((R.get("name") if R is Dictionary else J.g(R, "name"))):
			ok(((not J.t((R.get("enc") if R is Dictionary else J.g(R, "enc")))) if J.t((not J.t((R.get("met") if R is Dictionary else J.g(R, "met"))))) else (not J.t((R.get("met") if R is Dictionary else J.g(R, "met"))))), ("a rival met without a name" + J.s(w)))
			pass
		pass
	var TR = (L_GameData.S.get("trials") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trials"))
	var _t14 = (J.call_static("Array", "isArray", [(TR.get("log") if TR is Dictionary else J.g(TR, "log"))]) if (TR is Array or TR is Dictionary or (TR and TR == TR)) else TR)
	var _f15 = func(x_1 = null):
		var _t16 = J.call_static("Number", "isInteger", [(x_1.get("s") if x_1 is Dictionary else J.g(x_1, "s"))])
		var _t17 = (J.ge((x_1.get("s") if x_1 is Dictionary else J.g(x_1, "s")), 0.0) if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else _t16)
		return (J.gi(L_GameData.RK, (x_1.get("di") if x_1 is Dictionary else J.g(x_1, "di"))) if (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)) else _t17)
	var _t18 = (J.le(J.length_((TR.get("log") if TR is Dictionary else J.g(TR, "log"))), L_GameRivalTrials.TRIAL_LOG) if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else _t14)
	ok((J.mc_every((TR.get("log") if TR is Dictionary else J.g(TR, "log")), _f15) if (_t18 is Array or _t18 is Dictionary or (_t18 and _t18 == _t18)) else _t18), ("trial records" + J.s(w)))
	if ((TR is Array or TR is Dictionary or (TR and TR == TR)) and J.t((TR.get("best") if TR is Dictionary else J.g(TR, "best")))):
		var _f19 = func(x_2 = null):
			return J.ge((x_2.get("s") if x_2 is Dictionary else J.g(x_2, "s")), J.g((TR.get("best") if TR is Dictionary else J.g(TR, "best")), "s"))
		ok(J.mc_every((TR.get("log") if TR is Dictionary else J.g(TR, "log")), _f19), ("a week better than the best ever" + J.s(w)))
		pass
	if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "trial"))):
		ok(((not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"))) if J.t((not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors")))) else (not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "doors")))), ("a Trial with doors or an event" + J.s(w)))
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
			ok((not J.t(J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses")))), ("bodies to raise in a Trial" + J.s(w)))
			pass
		ok(J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms"), L_GameRivalTrials.TRIAL_ROOMS), ("Trial rooms" + J.s(w)))
		pass
	if not (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))):
		var _f20 = func(m_4 = null):
			return ((not J.t((m_4.get("ln") if m_4 is Dictionary else J.g(m_4, "ln")))) if J.t((m_4.get("thrall") if m_4 is Dictionary else J.g(m_4, "thrall"))) else (m_4.get("thrall") if m_4 is Dictionary else J.g(m_4, "thrall")))
		ok((not J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f20)), ("a siege thrall outside a siege" + J.s(w)))
		pass
	var _f21 = func(m_5 = null):
		return ((not J.t((m_5.get("ln") if m_5 is Dictionary else J.g(m_5, "ln")))) if J.t((m_5.get("thrall") if m_5 is Dictionary else J.g(m_5, "thrall"))) else (m_5.get("thrall") if m_5 is Dictionary else J.g(m_5, "thrall")))
	var _t23 = J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f21))
	var _t24 = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rooms") if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	ok((_t23 <= (J.m_max_v([0.0, (J.n((_t24 if (_t24 is Array or _t24 is Dictionary or (_t24 and _t24 == _t24)) else L_GamePhasesTown.SIEGE_WAVES)) - 1.0)]) * 2.0)), ("too many thralls" + J.s(w)))

static func resetView():
	var v = J.call_static("JSON", "parse", [VIEW0])
	for k in J.keys(L_Scenes.VIEW):
		if not J.has_key(v, k):
			J.del(L_Scenes.VIEW, k)
			pass
		pass
	J.call_static("Object", "assign", [L_Scenes.VIEW, v])

static func reset():
	resetView()
	var i = (J.length_(J.builtin("localStorage")) - 1.0)
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + -1.0
			pass
		_first1 = false
		if not (J.ge(i, 0.0)):
			break
		var k = J.call_static("localStorage", "key", [i])
		if ((J.mc_startsWith(k, L_GameData.SAVE_KEY) or J.mc_startsWith(k, "lotd")) and (not (k is String and k == "lotd-sound"))):
			J.call_static("localStorage", "removeItem", [k])
			pass
		pass
	L_GameWx.WX_ON = false
	seed_(12345.0)
	fresh()

static func bossFight(di = null, lvl = null):
	setLvl(J.m_max_v([J.g(J.gi(L_GameData.RK, di), "unlock"), (lvl if (lvl is Array or lvl is Dictionary or (lvl and lvl == lvl)) else 1.0)]))
	var b = L_GameRuns.makeEnemy(di, J.add(J.g(J.gi(L_GameData.RK, di), "lv"), 3.0), true)
	if b is Dictionary: b["maxHp"] = 10000000.0
	else: J.sk(b, "maxHp", 10000000.0)
	if b is Dictionary: b["hp"] = 10000000.0
	else: J.sk(b, "hp", 10000000.0)
	arena([b], di)
	return b

static func earn(_rest0 = null, _rest1 = null, _rest2 = null, _rest3 = null, _rest4 = null, _rest5 = null, _rest6 = null, _rest7 = null, _rest8 = null, _rest9 = null, _rest10 = null, _rest11 = null, _rest12 = null, _rest13 = null, _rest14 = null, _rest15 = null):
	var ids = J.rest_args([_rest0, _rest1, _rest2, _rest3, _rest4, _rest5, _rest6, _rest7, _rest8, _rest9, _rest10, _rest11, _rest12, _rest13, _rest14, _rest15])
	L_GamePlayer.checkTitles()
	var _f1 = func(id = null):
		J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), id, 1.0)
		return 1.0
	J.mc_forEach(ids, _f1)

static func eventScene(id = null, lvl = null):
	arena([foe({"hp": 0.0, "dead": true})], 0.0)
	if (lvl is Array or lvl is Dictionary or (lvl and lvl == lvl)):
		setLvl(lvl)
		pass
	fix(0.99)
	L_GameRuns.roomWon()
	J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event", J.call_static("Object", "assign", [L_GameGateRules.rollEvent(), {"id": id}]))
	if (id is String and id == "pedlar"):
		J.sk(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), "pot", "hp")
		J.sk(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "event"), "price", J.m_ceil(J.div(J.n(J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", [])), 2.0)))
		pass
	return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))

static func cursedRun(id = null, di = null):
	di = (di if (di is Array or di is Dictionary or (di and di == di)) else 0.0)
	setLvl(J.m_max_v([J.g(J.gi(L_GameData.RK, di), "unlock"), 5.0]))
	if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {J.key(di): 1.0}}
	else: J.sk(L_GameData.S, "ti", {"clr": {J.key(di): 1.0}})
	if L_GameData.S is Dictionary: L_GameData.S["mod"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": di, "id": id}
	else: J.sk(L_GameData.S, "mod", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "gi": di, "id": id})
	if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
	else: J.sk(L_GameData.S, "watches", 3.0)
	L_GameRuns.startRun(di)
	eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod"), id)
	return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))

static func wonRoom(room = null):
	arena([foe({"hp": 0.0, "dead": true})])
	J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", (room if (room is Array or room is Dictionary or (room and room == room)) else 0.0))
	fix(0.99)
	L_GameRuns.roomWon()
	return (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))

static func master(id = null):
	setLvl(40.0)
	J.si(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), id, L_GameSkillsMarket.SK_MAX)

static func board(list = null):
	var _f1 = func(b = null):
		return J.call_static("Object", "assign", [{"claimed": false, "base": L_GamePhasesTown.bountyVal((b.get("id") if b is Dictionary else J.g(b, "id"))), "n": J.g(J.gi(L_GamePhasesTown.BOUNTIES, (b.get("id") if b is Dictionary else J.g(b, "id"))), "n")}, b])
	if L_GameData.S is Dictionary: L_GameData.S["bounty"] = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": J.mc_map(list, _f1)}
	else: J.sk(L_GameData.S, "bounty", {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "list": J.mc_map(list, _f1)})
	return J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list")

static func cdx(k = null):   # a page of the Codex, opened: the screen, and the page's own text it is cut from
	L_UiIcons.ui["tab"] = "codex"
	J.mcall(L_UiInput.ACTIONS, "cx", [k])
	return renderAll("codex " + J.s(k)) + J.s(L_UiCodex.codexSection(k))

static func run(opts = null):
	opts = (opts if (opts is Array or opts is Dictionary or (opts and opts == opts)) else {})
	var filter = J.mc_toLowerCase(((opts.get("filter") if opts is Dictionary else J.g(opts, "filter")) if J.t((opts.get("filter") if opts is Dictionary else J.g(opts, "filter"))) else ""))
	var keep = {"S": L_GameData.S, "rnd": J.g(J.builtin("Math"), "random"), "sfx": (L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on")), "ui": J.call_static("Object", "assign", [{}, L_UiIcons.ui]), "store": {}}
	var _f1 = func(k = null):
		var _t2 = J.mc_startsWith(k, L_GameData.SAVE_KEY)
		return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else J.mc_startsWith(k, "lotd"))
	var ours = _f1
	var i = 0.0
	var _first3 = true
	while true:
		if not _first3:
			i = J.n(i) + 1.0
			pass
		_first3 = false
		if not (J.lt(i, J.length_(J.builtin("localStorage")))):
			break
		var k_1 = J.call_static("localStorage", "key", [i])
		if J.t(J.fcall(ours, [k_1])):
			J.si((keep.get("store") if keep is Dictionary else J.g(keep, "store")), k_1, J.call_static("localStorage", "getItem", [k_1]))
			pass
		pass
	if L_Scenes.SFX is Dictionary: L_Scenes.SFX["on"] = false
	else: J.sk(L_Scenes.SFX, "on", false)
	var results = []
	var t0 = J.call_static("Date", "now", [])
	# opts.shard = [k, n] runs only every n-th matching test from the k-th (dev/tests_par.py runs n of these at once)
	var shard = (opts.get("shard") if opts is Dictionary else null)
	var nth := -1
	for t in J.iter(TESTS):
		if ((filter is Array or filter is Dictionary or (filter and filter == filter)) and not J.mc_includes(J.mc_toLowerCase((t.get("name") if t is Dictionary else J.g(t, "name"))), filter)):
			continue
			pass
		nth += 1
		if shard is Array and nth % int(shard[1]) != int(shard[0]):
			continue
		var ks = []
		var i_1 = 0.0
		var _first4 = true
		while true:
			if not _first4:
				i_1 = J.n(i_1) + 1.0
				pass
			_first4 = false
			if not (J.lt(i_1, J.length_(J.builtin("localStorage")))):
				break
			var k_2 = J.call_static("localStorage", "key", [i_1])
			if (J.t(J.fcall(ours, [k_2])) and (not (k_2 is String and k_2 == "lotd-sound"))):
				J.mc_push(ks, k_2)
				pass
			pass
		var _f5 = func(k_3 = null):
			return J.call_static("localStorage", "removeItem", [k_3])
		J.mc_forEach(ks, _f5)
		if J.t((opts.get("trace") if opts is Dictionary else J.g(opts, "trace"))):
			J.call_static("console", "log", [("… " + J.s((t.get("name") if t is Dictionary else J.g(t, "name"))))])
			pass
		L_GameWx.WX_ON = false
		seed_(12345.0)
		resetView()
		var res = {"name": (t.get("name") if t is Dictionary else J.g(t, "name")), "ok": true}
		var _xs6 = J.exc_save()
		FAILED = null
		fresh()
		pass
		if J.exc == null:
			J.mcall(t, "fn", [])
			pass
		if J.exc == null and FAILED != null: J.exc = FAILED   # a failed check that later code swallowed
		FAILED = null
		if J.exc != null:
			var e = J.exc_take()
			res = {"name": (t.get("name") if t is Dictionary else J.g(t, "name")), "ok": false, "err": (((e.get("message") if e is Dictionary else J.g(e, "message")) if (e is Array or e is Dictionary or (e and e == e)) else e) if J.t(((e.get("message") if e is Dictionary else J.g(e, "message")) if (e is Array or e is Dictionary or (e and e == e)) else e)) else J.s(e)), "stack": ((e.get("stack") if e is Dictionary else J.g(e, "stack")) if (e is Array or e is Dictionary or (e and e == e)) else e)}
			pass
		J.exc_restore(_xs6)
		J.mc_push(results, res)
		if not J.t((opts.get("quiet") if opts is Dictionary else J.g(opts, "quiet"))):
			J.mcall(J.builtin("console"), J.key(("log" if J.t((res.get("ok") if res is Dictionary else J.g(res, "ok"))) else "error")), [((("ok   " if J.t((res.get("ok") if res is Dictionary else J.g(res, "ok"))) else "FAIL ") + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + ("" if J.t((res.get("ok") if res is Dictionary else J.g(res, "ok"))) else ("\n     " + J.s((res.get("err") if res is Dictionary else J.g(res, "err"))))))])
			pass
		pass
	L_GameWx.WX_ON = true
	J.sk(J.builtin("Math"), "random", (keep.get("rnd") if keep is Dictionary else J.g(keep, "rnd")))
	L_GameData.S = (keep.get("S") if keep is Dictionary else J.g(keep, "S"))
	if L_Scenes.SFX is Dictionary: L_Scenes.SFX["on"] = (keep.get("sfx") if keep is Dictionary else J.g(keep, "sfx"))
	else: J.sk(L_Scenes.SFX, "on", (keep.get("sfx") if keep is Dictionary else J.g(keep, "sfx")))
	for k_4 in J.keys(L_UiIcons.ui):
		J.del(L_UiIcons.ui, k_4)
		pass
	J.call_static("Object", "assign", [L_UiIcons.ui, (keep.get("ui") if keep is Dictionary else J.g(keep, "ui"))])
	var now = []
	var i_2 = 0.0
	var _first7 = true
	while true:
		if not _first7:
			i_2 = J.n(i_2) + 1.0
			pass
		_first7 = false
		if not (J.lt(i_2, J.length_(J.builtin("localStorage")))):
			break
		var k_5 = J.call_static("localStorage", "key", [i_2])
		if J.t(J.fcall(ours, [k_5])):
			J.mc_push(now, k_5)
			pass
		pass
	var _f8 = func(k_6 = null):
		return J.call_static("localStorage", "removeItem", [k_6])
	J.mc_forEach(now, _f8)
	for k_7 in J.keys((keep.get("store") if keep is Dictionary else J.g(keep, "store"))):
		J.call_static("localStorage", "setItem", [k_7, J.gi((keep.get("store") if keep is Dictionary else J.g(keep, "store")), k_7)])
		pass
	if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)):
		var _xs9 = J.exc_save()
		J.fcall(L_UiInput.render, [])
		pass
		if J.exc != null:
			var _e_1 = J.exc_take()
			pass
		J.exc_restore(_xs9)
		pass
	var _f10 = func(r = null):
		return (r.get("ok") if r is Dictionary else J.g(r, "ok"))
	var pass_ = J.length_(J.mc_filter(results, _f10))
	var out = {"pass": pass_, "fail": ((float(results.size()) if results is Array else J.length_(results)) - J.n(pass_)), "results": results, "ms": (J.call_static("Date", "now", []) - J.n(t0))}
	if not J.t((opts.get("quiet") if opts is Dictionary else J.g(opts, "quiet"))):
		J.call_static("console", "log", [(((J.s(pass_) + " passed, ") + J.s((out.get("fail") if out is Dictionary else J.g(out, "fail")))) + " failed")])
		pass
	return out

static func load_(base_in = null):
	var base = [base_in]
	base[0] = (base[0] if J.t(base[0]) else "/tests/groups/")
	for f in J.iter(FILES):
		var _f1 = func(ok_ = null, bad = null):
			var s = J.call_static("document", "createElement", ["script"])
			if s is Dictionary: s["src"] = ((J.s(J.add(base[0], f)) + "?") + J.s(J.call_static("Date", "now", [])))
			else: J.sk(s, "src", ((J.s(J.add(base[0], f)) + "?") + J.s(J.call_static("Date", "now", []))))
			if s is Dictionary: s["onload"] = ok_
			else: J.sk(s, "onload", ok_)
			var _f2 = func():
				return J.fcall(bad, [J.new_obj("Error", [("could not load " + J.s(f))])])
			if s is Dictionary: s["onerror"] = _f2
			else: J.sk(s, "onerror", _f2)
			J.mcall(J.g(J.builtin("document"), "head"), "appendChild", [s])
		J.new_obj("Promise", [_f1])
		pass
	return (float(TESTS.size()) if TESTS is Array else J.length_(TESTS))

static var _RE0 = J.re("undefined|\\bNaN\\b|\\[object Object\\]|Infinity", "")
