extends SceneTree
# The page reader (godot/game/page_reader.gd) checked on real pages: every town tab from the day 26 and day 101 saves,
# in English and Turkish, as HTML pages and with the native screens in place. A page read block by block must give the
# same tree as one read whole (R65), and no tree may be empty or hold broken words. Then every fight screen of
# dev/scripts/compare-cmds.jsonl: buttons() must list the buttons the whole tree has, and Godot's JSON writer must
# write the save as J's own does (R54).   godot --headless --path godot -s res://dev/viewcheck.gd
var bad := 0
var trees := 0
var us := 0
var br

func _init() -> void:
	L_Order.run_all()
	br = J.get_global("__bridge")
	for save_name in ["day26", "day101"]:
		var save = J.json_parse(FileAccess.get_file_as_string("res://tests/fixtures/saves/" + save_name + ".json"))
		for lang in ["en", "tr"]:
			ask({"cmd": "seed", "n": 42.0})
			ask({"cmd": "load_json", "save": save})
			ask({"cmd": "lang", "v": lang})
			ask({"cmd": "press", "a": "dawnx"})
			for native in [false, true]:
				ask({"cmd": "native", "v": native})
				for home in L_UiScreens.HOMES:
					for sub in home["subs"]:
						ask({"cmd": "press", "a": "tab", "k": sub[0]})
						L_Screens.reset()
						check_page("%s %s %s" % [save_name, lang, sub[0]], J.s(L_UiScreens.townHTML()))
			ask({"cmd": "native", "v": false})
			check_page("%s %s rail" % [save_name, lang], J.s(L_UiPanels.goalsHTML()) + J.s(L_UiPanels.statusHTML()))
	var fights := check_fights()
	print("BUTTONS and JSON on ", fights, " fight screens")
	print("VIEWCHECK %d trees, %d different; read in %d ms" % [trees, bad, us / 1000.0])
	J.release()
	quit()


func ask(cmd: Dictionary) -> void:
	J.mcall(br, "handle", [cmd])


func report(what: String, a: String, b: String) -> void:
	bad += 1
	if bad > 5: return
	var i := 0
	while i < mini(a.length(), b.length()) and a[i] == b[i]: i += 1
	print("DIFF ", what, " at ", i, "\n  ", a.substr(maxi(0, i - 150), 300), "\n  ", b.substr(maxi(0, i - 150), 300))


func check_page(what: String, html: String) -> void:
	var t0 := Time.get_ticks_usec()
	var tree := J.s(J.json_stringify(L_PageReader.view0(html)))
	us += Time.get_ticks_usec() - t0
	trees += 1
	var blocks := J.s(J.json_stringify(L_PageReader.view_blocks(html)))
	if tree != blocks: report(what + ": whole and by blocks", tree, blocks)
	if html != "" and tree == "[]": report(what + ": nothing read", html, tree)
	for word in ["undefined", "NaN", "[object", "<span", "</"]:
		if tree.contains(word): report(what + ": broken words", tree.substr(maxi(0, tree.find(word) - 150)), "")


func pressable(nodes: Array, out: Array) -> Array:   # the buttons of a tree, as buttons() lists them
	for n in nodes:
		if n["t"] == "btn": out.append([n["a"], n["k"], n["on"]])
		elif n.has("kids"): pressable(n["kids"], out)
	return out


func check_fights() -> int:
	var n := 0
	for line in FileAccess.get_file_as_string("res://dev/scripts/compare-cmds.jsonl").split("\n", false):
		var cmd = J.json_parse(line)
		if not J.t(J.g(L_Inside.CMDS, cmd["cmd"])): continue
		J.fcall(J.g(L_Inside.CMDS, cmd["cmd"]), [cmd])
		if L_GameData.S == null or J.g(L_GameData.S, "mode") == "town": continue
		var what := "%s %s" % [cmd["cmd"], cmd.get("a", "")]
		for v in [L_GameData.S, L_GamePlayer.snapshot()]:
			var out := PackedStringArray()
			J._js(v, "", "", out)
			if "".join(out) != J.json_stringify(v): report(what + ": JSON", "".join(out), J.s(J.json_stringify(v)))
		var html := J.s(L_Inside.mainHTML())
		var quick := L_PageReader.buttons(html).map(func(b): return [b["a"], b["k"], b["on"]])
		var whole := pressable(L_PageReader.view0(html), [])
		if quick != whole: report(what + ": buttons", str(quick), str(whole))
		n += 1
	return n
