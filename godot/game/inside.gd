# Translated from godot/bridge/inside.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_Inside
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_Fx = preload("res://game/fx.gd")
const L_GameAbbey = preload("res://game/game_abbey.gd")
const L_GameBoard = preload("res://game/game_board.gd")
const L_GameCollection = preload("res://game/game_collection.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameGuide = preload("res://game/game_guide.gd")
const L_GameKits = preload("res://game/game_kits.gd")
const L_GameLastPage = preload("res://game/game_last_page.gd")
const L_GameMap = preload("res://game/game_map.gd")
const L_GameModes = preload("res://game/game_modes.gd")
const L_GameNight = preload("res://game/game_night.gd")
const L_GameNights = preload("res://game/game_nights.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GamePlaylog = preload("res://game/game_playlog.gd")
const L_GameRoads = preload("res://game/game_roads.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameSiege2 = preload("res://game/game_siege2.gd")
const L_GameTale = preload("res://game/game_tale.gd")
const L_GameTurns = preload("res://game/game_turns.gd")
const L_GameWx = preload("res://game/game_wx.gd")
const L_Living = preload("res://game/living.gd")
const L_Native = preload("res://game/native.gd")
const L_PageReader = preload("res://game/page_reader.gd")
const L_Scenes = preload("res://game/scenes.gd")
const L_Screens = preload("res://game/screens.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
const L_UiInput = preload("res://game/ui_input.gd")
const L_UiPanels = preload("res://game/ui_panels.gd")
const L_UiScreens = preload("res://game/ui_screens.gd")
const L_UiTown = preload("res://game/ui_town.gd")
const L_UiView = preload("res://game/ui_view.gd")
@warning_ignore_restore("shadowed_global_identifier")

static var TL = null
static var log0 = null
static var VIEW_MEMO := {}
static var ICO_MEMO := {}
const QUIET := {"svgs": true, "icons": true, "tr": true, "export": true, "plogset": true}   # R77: commands that only look things up
static var CMDS = null

static func _loaded() -> void:   # in town the hero's share of the army is what it is now, not what the file kept: max HP fell at the first press
	if J.eq(L_GameData.S.get("mode"), "town") and not J.t(L_GameData.S.get("night")): L_GamePlayer.cmdSync()   # a night keeps the share of those who fought last
	L_GameNights.resume()

static var said = null   # the answer to the last press (ui.msg), until the client has it

## The game as a save. gid tells the saves of one run from another's (scripts/saves.gd): a run gets it with its first
## save, and a new game or a new cycle starts without one.
static func save_text() -> String:
	if not J.t(L_GameData.S.get("gid")):
		L_GameData.S["gid"] = J.call_static("Date", "now", [])
	return J.call_static("JSON", "stringify", [L_GameData.S])

static func press(a, k = null) -> void:
	var f = J.gi(L_UiInput.ACTIONS, a)
	if f == null:
		J.throw_(J.new_obj("Error", ["No such action: " + J.s(a)]))
		return
	if not (a in L_UiInput.CONFIRM_ACTS): L_UiIcons.ui["confirm"] = null   # any other press calls off a "press again"
	var old = L_UiIcons.ui.get("msg")
	L_GameGuide.pressed(a, k)
	L_GamePlayer.refused = null
	J.fcall(f, [null if k == null else J.s(k)])
	var msg = L_UiIcons.ui.get("msg")
	said = msg if msg is Dictionary and not is_same(msg, old) else null
	if L_GamePlayer.refused != null: said = L_GamePlayer.refused
	L_UiInput.settled()

static func _top():
	TL = []
	log0 = L_GameRuns.log_
	var _f1 = func(m = null, c = null):
		_see_foes()
		J.mc_push(TL, {"t": "log", "m": J.s(m), "c": (c if (c is Array or c is Dictionary or (c and c == c)) else "")})
		return J.fcall(log0, [m, c])
	L_GameRuns.log_ = _f1
	var _f2 = func(kind = null, k = null, o = null):
		J.mc_push(TL, {"t": "fx", "kind": kind, "k": k, "o": (o if (o is Array or o is Dictionary or (o and o == o)) else null)})
	L_Fx.spy = _f2
	var _f3 = func(k_1_in = null):
		var k_1 = [k_1_in]
		k_1[0] = J.s(k_1[0])
		var _f4 = func(e = null):
			return (J.eq((e.get("k") if e is Dictionary else J.g(e, "k")), k_1[0]) if J.t(J.eq((e.get("t") if e is Dictionary else J.g(e, "t")), "sfx")) else J.eq((e.get("t") if e is Dictionary else J.g(e, "t")), "sfx"))
		if not J.mc_some(TL, _f4):
			J.mc_push(TL, {"t": "sfx", "k": k_1[0]})
	L_Scenes.sfx = _f3
	var _f23 = func(c_5 = null):
		var x_4 = [null]
		x_4[0] = (J.ushr((c_5.get("n") if c_5 is Dictionary else J.g(c_5, "n")), 0.0) if J.t(J.ushr((c_5.get("n") if c_5 is Dictionary else J.g(c_5, "n")), 0.0)) else 1.0)
		var _f24 = func():
			x_4[0] = J.ushr((J.m_imul(x_4[0], 1664525.0) + 1013904223.0), 0.0)
			return J.div(J.n(x_4[0]), 4294967296.0)
		J.sk(J.builtin("Math"), "random", _f24)
		if ((c_5.get("t") if c_5 is Dictionary else J.g(c_5, "t")) != null):
			var t = J.n((c_5.get("t") if c_5 is Dictionary else J.g(c_5, "t")))
			var _f25 = func():
				return t
			J.sk(J.builtin("Date"), "now", _f25)
		return {}
	var _f26 = func():
		return {"engine": "Ledger of the Dead (web rules)", "gates": (float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)), "saveKey": L_GameData.SAVE_KEY}
	var _f27 = func():
		return {}
	var _f28 = func():   # as the Ledger's New game page starts one: with the nights that lead the campaign
		L_GameModes.newGameMode("normal")
		L_GameData.S["notices"] = []   # the first scene and the guide say it
		L_UiIcons.ui["title"] = false
		return {}
	var _f29 = func(c_6 = null):
		var g = (J.call_static("JSON", "parse", [(c_6.get("save") if c_6 is Dictionary else J.g(c_6, "save"))]) if J.eq(J.typeof_((c_6.get("save") if c_6 is Dictionary else J.g(c_6, "save"))), "string") else (c_6.get("save") if c_6 is Dictionary else J.g(c_6, "save")))
		if not J.t(adopt(g)):
			J.throw_(J.new_obj("Error", ["That save could not be read."]))
			return null
		_loaded()
		return {}
	var _f30 = func(c_7 = null):
		L_UiIcons.ui["title"] = false
		if not J.t(L_GamePlayer.importCode((c_7.get("code") if c_7 is Dictionary else J.g(c_7, "code")))):
			J.throw_(J.new_obj("Error", ["That save code could not be read."]))
			return null
		_loaded()
		return {}
	var _f31 = func(c_x = null):   # R78: {"nocode": true} (the client's autosave) leaves out the long save code
		var txt := save_text()
		return {"save": txt} if c_x is Dictionary and J.t(c_x.get("nocode")) else {"save": txt, "code": L_GamePlayer.exportCode()}
	var _f32 = func(c_8):   # what the player writes in a box
		var v = c_8.get("value")
		L_UiInput.typed(J.s(c_8.get("el", c_8.get("id"))), "" if v == null else J.s(v))
		return {}
	var _f33 = func(c_9 = null):
		var _f34 = func(x_5 = null):
			return iconSVG(J.s((x_5.get("kind") if x_5 is Dictionary else J.g(x_5, "kind"))), J.bor((x_5.get("rank") if x_5 is Dictionary else J.g(x_5, "rank")), 0.0), {"boss": (not not J.t((x_5.get("boss") if x_5 is Dictionary else J.g(x_5, "boss")))), "elite": (not not J.t((x_5.get("elite") if x_5 is Dictionary else J.g(x_5, "elite")))), "stage": J.bor((x_5.get("stage") if x_5 is Dictionary else J.g(x_5, "stage")), 0.0), "role": (x_5.get("role") if x_5 is Dictionary else J.g(x_5, "role"))})
		return {"svg": J.mc_map(((c_9.get("list") if c_9 is Dictionary else J.g(c_9, "list")) if J.t((c_9.get("list") if c_9 is Dictionary else J.g(c_9, "list"))) else []), _f34)}
	var _f35 = func(c_10 = null):
		var ids = J.g(c_10, "ids")
		var svg := []
		if ids is Array:
			for id in ids: svg.append(L_PageReader.picture(J.s(id)))
		return {"svg": svg}
	var _f38 = func(c_11 = null):
		var _f39 = func(x_6 = null):
			return tx(J.s(x_6))
		return {"out": J.mc_map(((c_11.get("s") if c_11 is Dictionary else J.g(c_11, "s")) if J.t((c_11.get("s") if c_11 is Dictionary else J.g(c_11, "s"))) else []), _f39)}
	var _f40 = func(c_12 = null):
		L_Scenes.VIEW["lang"] = ("tr" if J.eq((c_12.get("v") if c_12 is Dictionary else J.g(c_12, "v")), "tr") else "en")
		L_UiView.saveView()
		return {}
	var _f41 = func(c_13 = null):
		press(J.g(c_13, "a"), J.g(c_13, "k"))
		return {}
	CMDS = {"night": func(c_n = null): return L_GameNight.cmd(c_n), "seed": _f23, "hello": _f26, "state": _f27, "new_game": _f28, "load_json": _f29, "load_code": _f30, "export": _f31, "type": _f32, "icons": _f33, "svgs": _f35, "tr": _f38, "lang": _f40, "press": _f41, "plogset": func(c_p = null): return {"on": L_GamePlaylog.plogSet(c_p.on) if c_p.has("on") else L_GamePlaylog.plogOn()}, "plog": func(_c = null): return {"text": L_GamePlaylog.plogExport(), "day": J.g(L_GameData.S, "day")}}
	var _f50 = func(cmd_ = null):
		J.set_len(TL, 0.0)
		_foe_names.clear()
		_see_foes()
		var f_2 = J.gi(CMDS, ((cmd_.get("cmd") if cmd_ is Dictionary else J.g(cmd_, "cmd")) if (cmd_ is Array or cmd_ is Dictionary or (cmd_ and cmd_ == cmd_)) else cmd_))
		if not (f_2 is Array or f_2 is Dictionary or (f_2 and f_2 == f_2)):
			return {"ok": false, "error": ("Unknown command " + J.s(((cmd_.get("cmd") if cmd_ is Dictionary else J.g(cmd_, "cmd")) if (cmd_ is Array or cmd_ is Dictionary or (cmd_ and cmd_ == cmd_)) else cmd_)))}
		var _xs51 = J.exc_save()
		var _t52 = J.fcall(f_2, [cmd_])
		var data = (_t52 if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else {})
		if J.exc == null and QUIET.has(J.s(J.g(cmd_, "cmd"))):   # R77: a look-up changes nothing: no state to send back
			return {"ok": true, "data": data, "events": []}
		if J.exc == null:
			var _f53 = func(e_8 = null):
				return ({"t": "log", "m": tx((e_8.get("m") if e_8 is Dictionary else J.g(e_8, "m"))), "c": (e_8.get("c") if e_8 is Dictionary else J.g(e_8, "c")), "b": bar_line(J.s(J.g(e_8, "m")), J.s(J.g(e_8, "c")))} if J.eq((e_8.get("t") if e_8 is Dictionary else J.g(e_8, "t")), "log") else e_8)
			var ev_ = J.mc_map(TL, _f53)
			L_Native.memo_begin()
			var st_ = state()
			L_Native.memo_end()
			return {"ok": true, "data": data, "events": ev_, "state": st_}
		if J.exc != null:
			var e_9 = J.exc_take()
			return {"ok": false, "error": J.s((((e_9.get("message") if e_9 is Dictionary else J.g(e_9, "message")) if (e_9 is Array or e_9 is Dictionary or (e_9 and e_9 == e_9)) else e_9) if J.t(((e_9.get("message") if e_9 is Dictionary else J.g(e_9, "message")) if (e_9 is Array or e_9 is Dictionary or (e_9 and e_9 == e_9)) else e_9)) else e_9)), "events": J.mc_slice(TL), "state": (state() if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else null)}
		J.exc_restore(_xs51)
	J.sk(J.builtin("window"), "__bridge", {"handle": _f50})

static func musicInfo():
	var scene_ = L_Scenes.musicScene()
	var P_ = L_Scenes.themeOf(scene_)
	var _t1 = (J.gi(L_Scenes.PADS, (P_.get("pad") if P_ is Dictionary else J.g(P_, "pad"))) if J.t((P_.get("pad") if P_ is Dictionary else J.g(P_, "pad"))) else (P_.get("pad") if P_ is Dictionary else J.g(P_, "pad")))
	return {"scene": scene_, "seed": L_Scenes.strHash(scene_), "P": P_, "mode": (J.gi(L_Scenes.MODES, (P_.get("mode") if P_ is Dictionary else J.g(P_, "mode"))) if J.t(J.gi(L_Scenes.MODES, (P_.get("mode") if P_ is Dictionary else J.g(P_, "mode")))) else (L_Scenes.MODES.get("aeo") if L_Scenes.MODES is Dictionary else J.g(L_Scenes.MODES, "aeo"))), "voice": (J.gi(L_Scenes.VOICES, (P_.get("lead") if P_ is Dictionary else J.g(P_, "lead"))) if J.t(J.gi(L_Scenes.VOICES, (P_.get("lead") if P_ is Dictionary else J.g(P_, "lead")))) else null), "pad": (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else null)}

static func plain(h = null) -> String:
	return L_PageReader.plain(h)

static func buttons(html = null) -> Array:   # what the fight's screen offers to press
	return L_PageReader.buttons(J.s(html))

## What the band over a fight says of a line of its log: the log's words without any foe's name, or "" for nothing.
## A plain blow is seen; a great move is its name and what stops it (the flame stands over whoever gathers it).
static var _foe_names := {}   # of this command, the ones that fell in it too

static func _see_foes() -> void:
	if L_GameData.S == null or not J.eq(L_GameData.S.get("mode"), "battle") or not J.t(L_GameData.S.get("run")): return
	for e in J.iter(L_GameData.S.run.get("enemies")):
		_foe_names[J.s(e.name)] = true
		_foe_names[J.s(e.name).trim_suffix(" the Turncoat")] = true
	if J.t(L_GameData.S.run.get("siege")):   # one of them may be on the road, named before it stands there
		for n in J.iter(L_GameData.S.get("nem")): _foe_names[J.s(n.name)] = true


static func bar_line(m: String, c: String) -> String:
	if not c in ["bad", "story"] or L_GameData.S == null or not J.eq(L_GameData.S.get("mode"), "battle"): return ""
	if J.t(L_GameData.S.run.get("siege")):   # its opening lines name who comes: the band says how many times
		if m.begins_with("The Purge: "): return ""
		if L_PageReader._re("^Tier \\d+: ").search(m) != null: return tx("%d waves" % int(J.n(L_GameData.S.run.rooms)))
	if m.contains(" gathers itself for "):
		var up: Array = L_GameRuns.liveFoes().map(func(e): return L_GameGateRules.chargeInfo(e)).filter(func(x): return x is Dictionary)
		if up.size() == 1: return "%s  ·  %s" % [tx(up[0].name), tx(up[0].hint)]
		return "  ·  ".join(up.map(func(x): return tx(x.name)))
	var out := tx(m)
	var names := _foe_names.keys()
	names.sort_custom(func(a, b): return a.length() > b.length())   # "Ashen Pyre Witch" before "Pyre Witch"
	for n in names:
		if m.begins_with(n + " hits ") or m.begins_with(n + " is hasted and strikes "): return ""
		for nm in [n, tx(n)]:
			var lead := L_PageReader._re("^\\Q" + nm + "\\E(['’]\\w+)?,? ").search(out)
			if lead != null:
				out = out.substr(lead.get_end())
				out = ("İ" if out[0] == "i" and L_Scenes.VIEW.get("lang") == "tr" else out[0].to_upper()) + out.substr(1)
	for n in names:   # named further on: what was said before it
		for nm in [n, tx(n)]:
			var at := L_PageReader._re("(?<!\\w)\\Q" + nm + "\\E(?!\\w)").search(out)
			if at != null:
				var said_ := out.left(at.get_start())
				var end := maxi(said_.rfind(". "), maxi(said_.rfind(": "), said_.rfind("! ")))
				out = said_.left(end) + "." if end > 0 else ""
	return out


static func tx(s = null) -> String:
	return L_PageReader.tx(s)

static var _lede_rx: RegEx = null
## R103: a page's long explanation paragraph (<p class="lede"> of 100 letters or more, with no button in it) becomes a
## closed "How it works" fold, so the page starts with what you can do rather than a paragraph about it.
static func _fold_ledes(html: String) -> String:
	if not html.contains("class=\"lede\""):
		return html
	if _lede_rx == null:
		_lede_rx = RegEx.create_from_string("<p class=\"lede\">((?:(?!</p>|<button|<p)[\\s\\S]){100,}?)</p>")
	return _lede_rx.sub(html, "<details class=\"more brief q-note\"><summary><span class=\"more-l\">How it works</span><span class=\"more-h\">Hide</span></summary><div class=\"more-b\">$1</div></details>", true)


static func view(html = null) -> Array:   # a page's layout tree; the last 8 are kept
	var src: String = J.s(html) if J.t(html) else ""
	var key := J.s(J.g(L_Scenes.VIEW, "lang")) + ("|t|" if L_PageReader.turns() else "|") + src
	if VIEW_MEMO.has(key): return VIEW_MEMO[key]
	# R103: a long lede folds away under "How it works"
	src = _fold_ledes(src)
	var out := L_PageReader.view_blocks(src)   # R65: block by block, unchanged blocks kept
	VIEW_MEMO[key] = out
	if VIEW_MEMO.size() > 8: VIEW_MEMO.erase(VIEW_MEMO.keys()[0])
	return out

static func page():
	if J.eq(L_GameData.S.get("mode"), "battle"):
		return []
	if (not J.eq(L_GameData.S.get("mode"), "town")):
		return view(mainHTML())
	return view(L_UiScreens.townHTML())

static func iconSVG(kind = null, rank = null, o = null) -> String:   # a creature's painted icon as a picture of its own
	var look: Dictionary = o if o is Dictionary else {}
	var key := "%s|%s|%s|%s" % [J.s(kind), J.s(rank), J.s(look.get("stage", 0.0)), J.t(look.get("boss"))]
	if not ICO_MEMO.has(key): ICO_MEMO[key] = L_PageReader.clean_icon(J.s(L_UiIcons.ico(kind, J.bor(rank, 0.0), look)))
	return ICO_MEMO[key]

static func world():
	var siege_ := J.eq(L_GameData.S.get("mode"), "siege")   # R118: the siege night sees the town from above, as the Town page does
	if (not J.eq(L_GameData.S.get("mode"), "town")) and not siege_:
		return {"scene": "fight"}
	if (not siege_ and J.eq(L_UiIcons.ui.get("tab"), "vmap") and (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON))):
		var pos = L_GameMap.mapPos()
		var sc = L_GameRoads.scoutable()
		var N = L_GameMap.VALLEY_NODES
		var _f1 = func(id = null):
			var n_ = J.gi(N, id)
			var seen = L_GameMap.mapSeen(id)
			return {"id": id, "k": (n_.get("k") if n_ is Dictionary else J.g(n_, "k")), "x": (n_.get("x") if n_ is Dictionary else J.g(n_, "x")), "y": (n_.get("y") if n_ is Dictionary else J.g(n_, "y")), "g": ((n_.get("g") if n_ is Dictionary else J.g(n_, "g")) if J.eq((n_.get("k") if n_ is Dictionary else J.g(n_, "k")), "gate") else null), "seen": seen, "scout": (J.mc_includes(sc, id) if J.t((not (seen is Array or seen is Dictionary or (seen and seen == seen)))) else (not (seen is Array or seen is Dictionary or (seen and seen == seen)))), "name": (tx(L_GameMap.nodeName(id)) if (seen is Array or seen is Dictionary or (seen and seen == seen)) else ""), "steps": (L_GameMap.tripSteps(id) if (seen is Array or seen is Dictionary or (seen and seen == seen)) else 0.0), "st": L_Living.place(str(id)) if J.t(seen) else {}}
		var _f2 = func(_p0 = null):
			var p = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var q = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var _t3 = L_GameMap.mapSeen(p)
			return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else L_GameMap.mapSeen(q))
		var _f4 = func(_p0 = null):
			var p_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var q_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var n__1 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			var _t5 = L_GameMap.mapSeen(p_1)
			return [p_1, q_1, n__1, (L_GameMap.mapSeen(q_1) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)]
		return {"scene": "valley", "pos": pos, "sel": (L_UiIcons.ui.get("vsel") if (J.t(L_UiIcons.ui.get("vsel")) and J.t(J.gi(N, L_UiIcons.ui.get("vsel")))) else pos), "nodes": J.mc_map(L_GameMap.MAP_IDS, _f1), "roads": J.mc_map(J.mc_filter(L_GameMap.VALLEY_ROADS, _f2), _f4), "enc": (J.g(J.g(L_GameData.S.get("map"), "enc"), "s") if ((J.t(L_GameData.S.get("map")) and J.t(J.g(L_GameData.S.get("map"), "enc"))) and J.t(J.gi(N, J.g(J.g(L_GameData.S.get("map"), "enc"), "s")))) else null), "life": L_Living.valley()}
	if siege_ or (J.eq(L_UiIcons.ui.get("tab"), "town") and J.t(L_GamePhasesTown.townOpen())):
		var _f6 = func(k = null):
			var B = J.gi(L_GamePhasesTown.BUILD, k)
			return {"k": k, "x": J.gi(J.gi(L_UiTown.TOWN_PLAN, k), 0.0), "y": J.gi(J.gi(L_UiTown.TOWN_PLAN, k), 1.0), "b": (not not (B is Array or B is Dictionary or (B and B == B))), "lv": (L_GamePhasesTown.blRaw(k) if (B is Array or B is Dictionary or (B and B == B)) else 1.0), "dmg": (not not ((B is Array or B is Dictionary or (B and B == B)) and J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k))), "unpaid": (not not (((B is Array or B is Dictionary or (B and B == B)) and J.t(L_GameData.S.get("unpaid"))) and J.t(J.gi(L_GameData.S.get("unpaid"), k)))), "badge": tx(L_UiTown.tpBadge(k)), "name": tx(((B.get("name") if B is Dictionary else J.g(B, "name")) if (B is Array or B is Dictionary or (B and B == B)) else ("Market" if (k is String and k == "market") else ("The Pit" if (k is String and k == "pit") else "Crypt stair")))), "label": tx(L_UiTown.tpLabel(k))}
		var out := {"scene": "town", "sel": (L_UiIcons.ui.get("bsel") if J.t(L_UiIcons.ui.get("bsel")) else null), "places": J.mc_map(J.mc_filter(J.call_static("Object", "keys", [L_UiTown.TOWN_PLAN]), J.fv(L_UiTown.tpOpen)), _f6), "reserve": J.length_((L_GameData.S.get("reserve") if J.t(L_GameData.S.get("reserve")) else [])), "life": L_Living.town()}
		if siege_:
			out["night"] = true
			# the camp is there tonight, on the road you choose; the ring is on the building you guard (none while one lies burnt)
			out["sel"] = J.g(L_GamePhasesTown.sg(), "guard") if not J.t(J.g(L_GamePhasesTown.sg(), "dmg")) else null
			out["life"]["land"]["siege"] = {"in": 0, "road": str(L_GameSiege2.siegeRoad())}
		return out
	return {"scene": "yard"}

static func rail():
	return (view(J.mc_join(J.mc_filter([L_UiPanels.goalsHTML(), L_UiPanels.statusHTML()], J.builtin("Boolean")), "")) if J.eq(L_GameData.S.get("mode"), "town") else [])

static func n(v = null):
	return (v if (J.eq(J.typeof_(v), "number") and J.is_finite_(v)) else 0.0)

static func stList(u = null):
	return J.mc_concat(J.call_static("Object", "keys", [((u.get("st") if u is Dictionary else J.g(u, "st")) if J.t((u.get("st") if u is Dictionary else J.g(u, "st"))) else {})]), J.call_static("Object", "keys", [((u.get("dots") if u is Dictionary else J.g(u, "dots")) if J.t((u.get("dots") if u is Dictionary else J.g(u, "dots"))) else {})]))

static func unit(u = null, side = null):
	var P_ = J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p")
	var o = {"key": L_GameRuns.fxKey(u), "side": side, "name": (tx("You") if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else ((u.get("nick") if u is Dictionary else J.g(u, "nick")) if J.t((u.get("nick") if u is Dictionary else J.g(u, "nick"))) else (u.get("name") if u is Dictionary else J.g(u, "name")))), "kind": ("Necromancer" if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else (((u.get("kind") if u is Dictionary else J.g(u, "kind")) if J.t((u.get("kind") if u is Dictionary else J.g(u, "kind"))) else (u.get("base") if u is Dictionary else J.g(u, "base"))) if J.t(((u.get("kind") if u is Dictionary else J.g(u, "kind")) if J.t((u.get("kind") if u is Dictionary else J.g(u, "kind"))) else (u.get("base") if u is Dictionary else J.g(u, "base")))) else (u.get("name") if u is Dictionary else J.g(u, "name")))), "role": ("hero" if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else (u.get("role") if u is Dictionary else J.g(u, "role"))), "rank": J.bor((u.get("rankI") if u is Dictionary else J.g(u, "rankI")), 0.0), "lvl": (J.g(L_GameData.S.get("player"), "lvl") if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else J.bor((u.get("lvl") if u is Dictionary else J.g(u, "lvl")), 0.0)), "hp": J.m_max_v([0.0, n((u.get("hp") if u is Dictionary else J.g(u, "hp")))]), "max": (L_GamePlayer.pMax() if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else n((u.get("maxHp") if u is Dictionary else J.g(u, "maxHp")))), "row": L_GameGateRules.rowOf(u), "boss": (not not J.t((u.get("boss") if u is Dictionary else J.g(u, "boss")))), "elite": (not not J.t((u.get("elite") if u is Dictionary else J.g(u, "elite")))), "stage": J.bor((u.get("stage") if u is Dictionary else J.g(u, "stage")), 0.0), "st": stList(u), "shield": (n(J.g(L_GameData.S.get("player"), "shield")) if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else n(((u.get("ward") if u is Dictionary else J.g(u, "ward")) if J.t((u.get("ward") if u is Dictionary else J.g(u, "ward"))) else 0.0)))}
	if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		if o is Dictionary: o["mana"] = n(J.g(L_GameData.S.get("player"), "mana"))
		else: J.sk(o, "mana", n(J.g(L_GameData.S.get("player"), "mana")))
		if o is Dictionary: o["maxMana"] = L_GamePlayer.pMana()
		else: J.sk(o, "maxMana", L_GamePlayer.pMana())
	var M = L_UiIcons.matOf((o.get("kind") if o is Dictionary else J.g(o, "kind")))
	var _t2 = null
	if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		var _t3 = L_UiIcons.heroRobe({})
		_t2 = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else (M[1] if M is Array and M.size() > 1 else J.gi(M, 1.0)))
	else:
		_t2 = (M[1] if M is Array and M.size() > 1 else J.gi(M, 1.0))
	if o is Dictionary: o["mat"] = [(M[0] if M is Array and M.size() > 0 else J.gi(M, 0.0)), _t2]
	else: J.sk(o, "mat", [(M[0] if M is Array and M.size() > 0 else J.gi(M, 0.0)), _t2])
	if J.eq(J.g(L_GameData.S, "mode"), "battle") and o is Dictionary:   # R75: the inspect card's conditions
		o["pills"] = L_Screens.pills(L_UiScreens.stPills(u))
	return o

static func foeUnit(e = null):
	var o = unit(e, "foe")
	var it = L_GameGateRules.intentInfo(e)
	if o is Dictionary: o["intent"] = ({"k": (it.get("k") if it is Dictionary else J.g(it, "k")), "txt": tx((it.get("txt") if it is Dictionary else J.g(it, "txt"))), "tip": tx(((it.get("tip") if it is Dictionary else J.g(it, "tip")) if J.t((it.get("tip") if it is Dictionary else J.g(it, "tip"))) else ""))} if (it is Array or it is Dictionary or (it and it == it)) else null)
	else: J.sk(o, "intent", ({"k": (it.get("k") if it is Dictionary else J.g(it, "k")), "txt": tx((it.get("txt") if it is Dictionary else J.g(it, "txt"))), "tip": tx(((it.get("tip") if it is Dictionary else J.g(it, "tip")) if J.t((it.get("tip") if it is Dictionary else J.g(it, "tip"))) else ""))} if (it is Array or it is Dictionary or (it and it == it)) else null))
	if o is Dictionary and o.get("intent") is Dictionary and o.intent.k == "heal" and J.g(it, "txt") != "Heals itself":   # whom it mends is a foe, and foes are not named in a fight
		o["intent"] = {"k": "heal", "txt": o.intent.tip, "tip": ""}
	if it is Dictionary and o is Dictionary and o.get("intent") is Dictionary and it.get("tg") != null:   # R71: whom it means to strike
		o["intent"]["tk"] = J.s(L_GameRuns.fxKey(it.get("tg")))
	if o is Dictionary: o["aim"] = (J.s(J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "t")) if (J.t((e.get("it") if e is Dictionary else J.g(e, "it"))) and (J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "t") != null)) else null)
	else: J.sk(o, "aim", (J.s(J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "t")) if (J.t((e.get("it") if e is Dictionary else J.g(e, "it"))) and (J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "t") != null)) else null))
	if o is Dictionary: o["charging"] = (not not J.t((e.get("charging") if e is Dictionary else J.g(e, "charging"))))
	else: J.sk(o, "charging", (not not J.t((e.get("charging") if e is Dictionary else J.g(e, "charging")))))
	var ch = L_GameGateRules.chargeInfo(e)
	if ch is Dictionary: o["gather"] = {"txt": tx(ch.name), "tip": J.s(tx(J.g(J.gi(L_GameGateRules.BOSS_ABIL, ch.mv), "desc"))) + ("" if ch.mv in ["sunder", "edict", "wail"] else " " + J.s(tx(ch.hint)) + ".")}   # what it gathers for and what answers it
	if o is Dictionary: o["reach"] = L_GameKits.reachable(e)
	else: J.sk(o, "reach", L_GameKits.reachable(e))
	if o is Dictionary: o["rival"] = (not not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival"))))
	else: J.sk(o, "rival", (not not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))))
	if o is Dictionary and J.eq(J.g(L_GameData.S, "mode"), "battle"):   # R115: what its next blow deals, shown beside its sign once you know its kind (foeKnow keeps the rest hidden)
		var K = J.fcall(L_GameGateRules.foeKnow, [e])
		if K is Dictionary and K.get("dmg") != null:
			o["dmg"] = J.n(K.get("dmg"))
		elif K is Dictionary and K.get("sig") is Dictionary and J.t(K.sig.get("you")) and (J.t(J.g(e, "charging")) or not J.t(L_GameGateRules.sigCharged(e, J.g(it, "mv")))):   # a great move that lands next, on you
			o["dmg"] = J.n(K.sig.get("you"))
			o["dmg_you"] = true
	if o is Dictionary and e is Dictionary and e.get("boss"):   # R111: a boss in its second phase (or its second rule), for the client's look only
		o["p2"] = J.t(e.get("phase2")) or J.t(e.get("half"))
	return o

static func mainHTML():
	return (L_UiScreens.battleHTML() if J.eq(L_GameData.S.get("mode"), "battle") else (L_UiScreens.raiseHTML() if J.eq(L_GameData.S.get("mode"), "raise") else (L_UiScreens.defeatHTML() if J.eq(L_GameData.S.get("mode"), "defeat") else (L_UiScreens.siegeHTML() if J.eq(L_GameData.S.get("mode"), "siege") else ""))))

static func gates():
	var _f1 = func(d = null, i = null):
		var lock = L_GameAbbey.gateLocked(i)
		var road = (L_GameMap.mapCan(L_GameMap.gateNode(i)) if J.t((not (lock is Array or lock is Dictionary or (lock and lock == lock)))) else (not (lock is Array or lock is Dictionary or (lock and lock == lock))))
		var _t2 = (J.gt(L_GameData.S.get("watches"), 0.0) if J.t(J.eq(L_GameData.S.get("mode"), "town")) else J.eq(L_GameData.S.get("mode"), "town"))
		return {"i": i, "name": (d.get("name") if d is Dictionary else J.g(d, "name")), "blurb": (d.get("blurb") if d is Dictionary else J.g(d, "blurb")), "unlock": J.g(J.gi(L_GameData.RK, i), "unlock"), "locked": lock, "can": ((not not (road is Array or road is Dictionary or (road and road == road))) if J.t(((not (lock is Array or lock is Dictionary or (lock and lock == lock))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not (lock is Array or lock is Dictionary or (lock and lock == lock))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)), "why": (("Sealed" if J.eq(i, L_GameData.ABBEY) else ("Needs level " + J.s(J.g(J.gi(L_GameData.RK, i), "unlock")))) if (lock is Array or lock is Dictionary or (lock and lock == lock)) else ("No watches left today" if J.le(L_GameData.S.get("watches"), 0.0) else ("Out of reach today" if not (road is Array or road is Dictionary or (road and road == road)) else "")))}
	return J.mc_map(L_GameData.DUNGEONS, _f1)

## R92: the tier (0-5) of each piece the hero wears, by slot, with its name.
static func hero_gear() -> Dictionary:
	var out := {}
	for k in ["robe", "staff"]:   # O10: what the hero chose to wear, seen on the field too
		var c = L_GameCollection.cosOf(k)
		if J.t(c):
			out[k] = J.s(c)
			if k == "robe":
				out["dye"] = J.s(J.g(J.gi(J.g(L_GameCollection.COS, "robe"), c), "c"))
	var S_ = L_GameData.S
	var eq = S_.get("equip") if S_ is Dictionary else null
	if not (eq is Dictionary):
		return out
	for sl in eq:
		var it = eq[sl]
		if it is Dictionary:
			var I = L_GameData.ITEM.get(it.get("id")) if L_GameData.ITEM is Dictionary else null
			if I is Dictionary:
				out[str(sl)] = {"t": int(J.n(I.get("tier", 0.0))), "name": str(tx(I.get("name", ""))), "ic": L_Screens._ic(L_UiPanels.iico(I))}   # R103: its picture too
	return out

## R88: the day's weather and season for the client's sky: the kind, its name and rule, the season, and whether the
## player has met the weather yet (the bell or a faith: wxSeen), and how often a storm strikes.
static func wx_now() -> Dictionary:
	var k := str(L_GameWx.wxNow())
	var W = J.gi(L_GameWx.WEATHER, k)
	var sid = L_GameWx.seasonNow()
	var out := {"k": k, "seen": J.t(L_GameWx.wxSeen()), "every": int(J.n(L_GameWx.WX_STORM_EVERY)), "season": str(sid) if sid != null else ""}
	if W is Dictionary:
		out["name"] = str(tx(W.get("name")))
		out["d"] = str(tx(W.get("d")))
	if sid != null:
		var so = L_GameWx.seasonOf(L_GameData.S.get("day") if L_GameData.S is Dictionary else null)
		if so is Dictionary:
			out["sname"] = str(tx(so.get("name")))
			out["sd"] = str(tx(so.get("d")))
	return out

static func state():
	if L_GameNight.on and not J.eq(L_GameData.S.get("mode"), "battle"): return L_GameNight.state()   # the trial night walks on screens of its own
	var P_ = L_GameData.S.get("player")
	var r = L_GameData.S.get("run")
	var _f1 = func(m = null):
		return unit(m, "ally")
	var o = {"dawn_mode": L_GameBoard.dawnMode(), "mode": L_GameData.S.get("mode"), "day": L_GameData.S.get("day"), "watches": L_GameData.S.get("watches"), "gold": J.bor(J.g(L_GameData.S, "gold"), 0.0), "lvl": (P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), "xp": (P_.get("xp") if P_ is Dictionary else J.g(P_, "xp")), "need": J.fcall(L_GameData.need, [(P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))]), "hero": unit(P_, "ally"), "army": J.mc_map(L_GameTurns.field(), _f1)}
	if L_GameTale.due() != "": o["tale"] = L_GameTale.due()   # a memory waits: scripts/tale.gd
	elif L_GameLastPage.due(): o["lastpage"] = true   # the book lies open: scripts/ending.gd
	if L_GameModes.fallKept(): o["keep"] = true   # the game writes this now, not only once back in town
	if o is Dictionary: o["lang"] = L_Scenes.VIEW.get("lang")
	else: J.sk(o, "lang", L_Scenes.VIEW.get("lang"))
	if o is Dictionary: o["tab"] = (L_UiIcons.ui.get("tab") if J.t(L_UiIcons.ui.get("tab")) else "gates")
	else: J.sk(o, "tab", (L_UiIcons.ui.get("tab") if J.t(L_UiIcons.ui.get("tab")) else "gates"))
	if o is Dictionary: o["music"] = musicInfo()
	else: J.sk(o, "music", musicInfo())
	if (not J.eq(L_GameData.S.get("mode"), "battle")):
		L_Screens.reset()
		if o is Dictionary: o["page"] = page()
		else: J.sk(o, "page", page())
		if o is Dictionary: o["rail"] = rail()
		else: J.sk(o, "rail", rail())
		var scr = L_Screens.data()   # R55: a native screen the page (or, R68, the rail) placed
		if scr != null: o["screens"] = scr
	if said != null:   # an answer the page has no place for (the valley, the gates, a raise): the client says it
		var words := plain(J.s(said.get("m")))
		if J.t(said.get("here")):   # a refused press: said at its button, though the page may tell it elsewhere
			o["say"] = {"m": tx(words), "c": "bad", "here": true}
		elif words != "" and not JSON.stringify([o.get("page"), o.get("screens")], "", false).contains(JSON.stringify(tx(words)).trim_prefix("\"").trim_suffix("\"")):
			o["say"] = {"m": tx(words), "c": J.s(said.get("c", ""))}
		said = null
	if o is Dictionary: o["world"] = world()
	else: J.sk(o, "world", world())
	o["wx"] = wx_now()   # R88: the day's weather and season, for the sky the client draws
	if o.get("hero") is Dictionary:   # R92: what the hero wears, by tier, so the body can show it
		o.hero["gear"] = hero_gear()
	o["iron"] = J.t(L_GameModes.ironOn())   # an Ironman game has no save slots
	o["looks"] = {}   # the cosmetics worn that the client draws round the game: the army's banner and the Ledger's cover
	if J.t(L_GameCollection.cosOf("banner")):
		o.looks["banner"] = L_UiPanels.bannerSVG(L_GameCollection.cosOf("banner"), 40.0)
	if J.t(L_GameCollection.cosOf("cover")) and L_GameData.S.get("mode") == "town" and J.eq(L_UiScreens.homeOf(o.tab), L_UiScreens.HOMES[-1]):   # on the Ledger's own pages
		o.looks["cover"] = J.s(J.g(J.gi(J.g(L_GameCollection.COS, "cover"), L_GameCollection.cosOf("cover")), "c"))
	o["guide"] = L_GameGuide.state()   # R105: the first hour's card, its pointers and the "New" seals
	if J.eq(L_GameData.S.get("mode"), "town"):
		if o is Dictionary: o["gates"] = gates()
		else: J.sk(o, "gates", gates())
		return o
	var h = mainHTML()
	var _f2 = func(b = null):
		return (not J.eq((b.get("a") if b is Dictionary else J.g(b, "a")), "target"))
	if o is Dictionary: o["buttons"] = J.mc_filter(buttons(h), _f2)
	else: J.sk(o, "buttons", J.mc_filter(buttons(h), _f2))
	if J.eq(L_GameData.S.get("mode"), "battle"):
		o["cmdbar"] = L_Screens.cmdbar(o.get("buttons"))   # R58 B: the fight's command bar drawn as tiles
	J.sk_acc(o, "text", J.mc_slice(plain(h), 0.0, 1600.0))
	if (r is Array or r is Dictionary or (r and r == r)):
		var place = ("tower" if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else ("rift" if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else ("siege" if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else ("trial" if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) else ("site" if J.t((r.get("sv") if r is Dictionary else J.g(r, "sv"))) else "gate")))))
		var _t10 = null
		if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
			_t10 = ("The Hell Tower · Floor " + J.s((r.get("tw") if r is Dictionary else J.g(r, "tw"))))
		else:
			var _t14 = null
			if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))):
				_t14 = ("The Rift · Depth " + J.s((r.get("rift") if r is Dictionary else J.g(r, "rift"))))
			else:
				var _t16 = null
				if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))):
					_t16 = ("Siege · Wave " + J.s((J.bor((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0) + 1.0)))
				else:
					var _t17 = J.g((J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))) if J.t(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di")))) else {}), "name")
					_t16 = (_t17 if (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)) else "")
				_t14 = _t16
			_t10 = _t14
		var _f18 = func(e = null):
			return (e.get("boss") if e is Dictionary else J.g(e, "boss"))
		var _f19 = func(x = null):
			return {"m": tx((x.get("m") if x is Dictionary else J.g(x, "m"))), "c": ((x.get("c") if x is Dictionary else J.g(x, "c")) if J.t((x.get("c") if x is Dictionary else J.g(x, "c"))) else "")}
		if o is Dictionary: o["run"] = {"di": J.bor((r.get("di") if r is Dictionary else J.g(r, "di")), 0.0), "place": place, "gate": tx(_t10), "room": J.bor((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0), "rooms": J.bor((r.get("rooms") if r is Dictionary else J.g(r, "rooms")), 0.0), "turn": J.bor((r.get("turn") if r is Dictionary else J.g(r, "turn")), 0.0), "kind": ((r.get("roomKind") if r is Dictionary else J.g(r, "roomKind")) if J.t((r.get("roomKind") if r is Dictionary else J.g(r, "roomKind"))) else "fight"), "tower": J.bor((r.get("tw") if r is Dictionary else J.g(r, "tw")), 0.0), "boss": (not not (J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) and J.mc_some((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f18))), "log": J.mc_map(((r.get("log") if r is Dictionary else J.g(r, "log")) if J.t((r.get("log") if r is Dictionary else J.g(r, "log"))) else []), _f19)}
		else: J.sk(o, "run", {"di": J.bor((r.get("di") if r is Dictionary else J.g(r, "di")), 0.0), "place": place, "gate": tx(_t10), "room": J.bor((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0), "rooms": J.bor((r.get("rooms") if r is Dictionary else J.g(r, "rooms")), 0.0), "turn": J.bor((r.get("turn") if r is Dictionary else J.g(r, "turn")), 0.0), "kind": ((r.get("roomKind") if r is Dictionary else J.g(r, "roomKind")) if J.t((r.get("roomKind") if r is Dictionary else J.g(r, "roomKind"))) else "fight"), "tower": J.bor((r.get("tw") if r is Dictionary else J.g(r, "tw")), 0.0), "boss": (not not (J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) and J.mc_some((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f18))), "log": J.mc_map(((r.get("log") if r is Dictionary else J.g(r, "log")) if J.t((r.get("log") if r is Dictionary else J.g(r, "log"))) else []), _f19)})
		if o is Dictionary and o.get("run") is Dictionary:   # R78: what the last room gave, for the spoils flying home
			o["run"]["night"] = place == "gate" and J.eq(L_GameCollection.cosOf("stage"), "g" + J.s(o.run.di))   # a night backdrop is worn for this gate
			o["run"]["late"] = (r.get("rank2") as Array).size() if r.get("rank2") is Array else 0   # those of the second rank, still on their way
			o["run"]["lastGold"] = J.n(J.g(r, "lastGold")) if J.t(J.g(r, "lastGold")) else 0.0
			o["run"]["lastXp"] = J.n(J.g(r, "lastXp")) if J.t(J.g(r, "lastXp")) else 0.0
		if o is Dictionary: o["foes"] = J.mc_map(((r.get("enemies") if r is Dictionary else J.g(r, "enemies")) if J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) else []), J.fv(foeUnit))
		else: J.sk(o, "foes", J.mc_map(((r.get("enemies") if r is Dictionary else J.g(r, "enemies")) if J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) else []), J.fv(foeUnit)))
		if o is Dictionary: o["target"] = (J.s((r.get("target") if r is Dictionary else J.g(r, "target"))) if ((r.get("target") if r is Dictionary else J.g(r, "target")) != null) else null)
		else: J.sk(o, "target", (J.s((r.get("target") if r is Dictionary else J.g(r, "target"))) if ((r.get("target") if r is Dictionary else J.g(r, "target")) != null) else null))
		o["turns"] = L_GameTurns.view()   # every fighter has its turn: null while that is off
		if L_GameTurns.on: o["behind"] = L_GameTurns.behind().map(func(m): return unit(m, "ally"))
		if o is Dictionary: o["fx"] = {}
		else: J.sk(o, "fx", {})
		for k in J.keys(((r.get("fx") if r is Dictionary else J.g(r, "fx")) if J.t((r.get("fx") if r is Dictionary else J.g(r, "fx"))) else {})):
			J.si((o.get("fx") if o is Dictionary else J.g(o, "fx")), k, {"d": n(J.g(J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k), "d")), "h": n(J.g(J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k), "h")), "ty": (J.g(J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k), "ty") if J.t(J.g(J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k), "ty")) else null), "w": (J.g(J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k), "w") if J.t(J.g(J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k), "w")) else null)})
		if J.eq(L_GameData.S.get("mode"), "raise"):
			var _f20 = func(c = null):
				return {"id": (c.get("id") if c is Dictionary else J.g(c, "id")), "name": (c.get("name") if c is Dictionary else J.g(c, "name")), "base": (c.get("base") if c is Dictionary else J.g(c, "base")), "role": (c.get("role") if c is Dictionary else J.g(c, "role")), "rank": J.bor((c.get("rankI") if c is Dictionary else J.g(c, "rankI")), 0.0), "lvl": J.bor((c.get("lvl") if c is Dictionary else J.g(c, "lvl")), 0.0), "boss": (not not J.t((c.get("boss") if c is Dictionary else J.g(c, "boss")))), "elite": (not not J.t((c.get("elite") if c is Dictionary else J.g(c, "elite")))), "tried": (not not J.t((c.get("tried") if c is Dictionary else J.g(c, "tried")))), "result": ((c.get("result") if c is Dictionary else J.g(c, "result")) if J.t((c.get("result") if c is Dictionary else J.g(c, "result"))) else null), "chance": L_GameRuns.raiseChance(c)}
			if o is Dictionary: o["corpses"] = J.mc_map(((r.get("corpses") if r is Dictionary else J.g(r, "corpses")) if J.t((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))) else []), _f20)
			else: J.sk(o, "corpses", J.mc_map(((r.get("corpses") if r is Dictionary else J.g(r, "corpses")) if J.t((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))) else []), _f20))
	return o

static func adopt(g = null):
	L_UiIcons.ui["title"] = false
	for k in J.keys(L_UiIcons.ui):
		if (not (k is String and k == "confirm")):
			J.del(L_UiIcons.ui, k)
	L_UiIcons.ui["confirm"] = null
	L_UiIcons.ui["tab"] = "gates"
	return L_GamePlayer.adoptSave(g)

