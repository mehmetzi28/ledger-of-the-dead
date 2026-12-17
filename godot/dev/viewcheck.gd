extends SceneTree
# The hand-written page reader (godot/game/page_reader.gd) against the translated one (inside.js's view0, kept as
# view0__js): every town tab and the rail, from the day 26 and day 101 saves, in English and Turkish; trees compared
# as JSON, and both timed. Then the fight screens of dev/scripts/compare-cmds.jsonl: blocks against blocks__js, and
# Godot's JSON writer against J's own on the save (R54), and a page read block by block against read whole (R65). Last, every element's style (styleOf__js against style_of).   godot --headless --path godot -s res://dev/viewcheck.gd
const TABS := ["army", "market", "skills", "gear", "lore", "codex", "vmap", "town", "settings", "ledger", "gates", "hero", "war", "forge", "pit", "library", "temple", "yard", "altar", "bell"]
func _init() -> void:
	L_Order.run_all()
	var br = J.get_global("__bridge")
	var bad := 0
	var n := 0
	var tj := 0
	var tn := 0
	for save_name in ["day26", "day101"]:
		var save = J.json_parse(FileAccess.get_file_as_string("res://tests/fixtures/saves/" + save_name + ".json"))
		for lang in ["en", "tr"]:
			J.mcall(br, "handle", [{"cmd": "seed", "n": 42.0}])
			J.mcall(br, "handle", [{"cmd": "load_json", "save": save}])
			J.mcall(br, "handle", [{"cmd": "lang", "v": lang}])
			J.mcall(br, "handle", [{"cmd": "press", "a": "dawnx"}])
			for tab in TABS:
				J.mcall(br, "handle", [{"cmd": "press", "a": "tab", "k": tab}])
				for which in ["page", "rail"]:
					var h = L_UiScreens.townHTML() if which == "page" else J.s(L_UiPanels.goalsHTML()) + J.s(L_UiPanels.statusHTML())
					var t0 := Time.get_ticks_usec()
					var a = J.json_stringify(L_Inside.view0__js(h))
					var t1 := Time.get_ticks_usec()
					var b = J.json_stringify(L_PageReader.view0(h))
					var t2 := Time.get_ticks_usec()
					tj += t1 - t0
					tn += t2 - t1
					if OS.get_environment("LOTD_VC_EACH") != "": print("%s %s %-8s %s js %6.1f native %6.1f ms (%d chars)" % [save_name, lang, tab, which, (t1 - t0) / 1000.0, (t2 - t1) / 1000.0, J.s(h).length()])
					n += 1
					if b != J.json_stringify(L_PageReader.view_blocks(h)):   # R65: read block by block, the same tree
						bad += 1
						print("DIFF view_blocks ", save_name, " ", lang, " ", tab, " ", which)
					if J.json_stringify(L_Inside.blocks__js(h)) != J.json_stringify(L_PageReader.blocks(h)):
						bad += 1
						print("DIFF blocks ", save_name, " ", lang, " ", tab, " ", which)
					if a != b:
						bad += 1
						if bad <= 3:
							var i := 0
							while i < min(a.length(), b.length()) and a[i] == b[i]: i += 1
							print("DIFF ", save_name, " ", lang, " ", tab, " ", which, " at ", i, "\n  js:     ", a.substr(max(0, i - 150), 300), "\n  native: ", b.substr(max(0, i - 150), 300))
	# a fight's blocks (inside.js's blocks) on every screen of the command script that is not the town, and the save text
	var nb := 0
	var tbj := 0
	var tbn := 0
	for line in FileAccess.get_file_as_string("res://dev/scripts/compare-cmds.jsonl").split("\n", false):
		var cmd = J.json_parse(line)
		J.fcall(J.g(L_Inside.CMDS, cmd["cmd"]), [cmd])
		if L_GameData.S == null or J.g(L_GameData.S, "mode") == "town": continue
		for v in [L_GameData.S, L_GamePlayer.snapshot()]:   # Godot's JSON writer (J.json_text) against J's own
			var out := PackedStringArray()
			J._js(v, "", "", out)
			if "".join(out) != J.json_stringify(v):
				bad += 1
				print("DIFF json ", cmd.get("cmd"), " ", cmd.get("a", ""))
		var h = L_Inside.mainHTML()
		var t0 := Time.get_ticks_usec()
		var a = J.json_stringify(L_Inside.blocks__js(h))
		var t1 := Time.get_ticks_usec()
		var b = J.json_stringify(L_PageReader.blocks(h))
		tbj += t1 - t0
		tbn += Time.get_ticks_usec() - t1
		nb += 1
		if a != b:
			bad += 1
			if bad <= 3:
				var i := 0
				while i < min(a.length(), b.length()) and a[i] == b[i]: i += 1
				print("DIFF blocks ", cmd.get("cmd"), " ", cmd.get("a", ""), " at ", i, "\n  js:     ", a.substr(max(0, i - 150), 300), "\n  native: ", b.substr(max(0, i - 150), 300))
	@warning_ignore("integer_division")
	print("BLOCKS ", nb, " fight screens; translated ", tbj / 1000, " ms, native ", tbn / 1000, " ms")
	# every element's style: the pages again from an empty memo, styleOf__js against the hand-written style_of
	J.mc_clear(L_Inside.STY_MEMO)
	for i in L_PageReader._smemo.size(): L_PageReader._smemo[i] = {}
	L_PageReader.sty_cmp = true
	for save_name in ["day26", "day101"]:
		var save = J.json_parse(FileAccess.get_file_as_string("res://tests/fixtures/saves/" + save_name + ".json"))
		for lang in ["en", "tr"]:
			J.mcall(br, "handle", [{"cmd": "seed", "n": 42.0}])
			J.mcall(br, "handle", [{"cmd": "load_json", "save": save}])
			J.mcall(br, "handle", [{"cmd": "lang", "v": lang}])
			J.mcall(br, "handle", [{"cmd": "press", "a": "dawnx"}])
			for tab in TABS:
				J.mcall(br, "handle", [{"cmd": "press", "a": "tab", "k": tab}])
				for i in L_PageReader._smemo.size(): L_PageReader._smemo[i] = {}
				J.mc_clear(L_Inside.STY_MEMO)
				L_PageReader.view0(L_UiScreens.townHTML())
				L_PageReader.view0(J.s(L_UiPanels.goalsHTML()) + J.s(L_UiPanels.statusHTML()))
	L_PageReader.sty_cmp = false
	bad += L_PageReader.sty_bad.size()
	for e in L_PageReader.sty_bad.slice(0, 3): print("DIFF style ", e[0], "\n  js:     ", e[1].substr(0, 400), "\n  native: ", e[2].substr(0, 400))
	print("STYLES ", L_PageReader.sty_n, " elements, ", L_PageReader.sty_bad.size(), " different")
	@warning_ignore("integer_division")
	print("VIEWCHECK ", n, " trees, ", bad, " different; translated ", tj / 1000, " ms, native ", tn / 1000, " ms")
	J.release()
	quit()
