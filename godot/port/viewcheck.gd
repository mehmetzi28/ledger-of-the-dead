extends SceneTree
# The hand-written page reader (godot/game/page_reader.gd) against the translated one (inside.js's view0, kept as
# view0__js): every town tab and the rail, from the day 26 and day 101 saves, in English and Turkish; trees compared
# as JSON, and both timed.   godot --headless --path godot -s res://port/viewcheck.gd
const TABS := ["army", "market", "skills", "gear", "lore", "codex", "vmap", "town", "settings", "ledger", "gates", "hero", "war", "forge", "pit", "library", "temple", "yard", "altar", "bell"]
func _init() -> void:
	L_Order.run_all()
	var br = J.get_global("__bridge")
	var bad := 0
	var n := 0
	var tj := 0
	var tn := 0
	for save_name in ["day26", "day101"]:
		var save = J.json_parse(FileAccess.get_file_as_string("res://../tests/fixtures/saves/" + save_name + ".json"))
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
					if a != b:
						bad += 1
						if bad <= 3:
							var i := 0
							while i < min(a.length(), b.length()) and a[i] == b[i]: i += 1
							print("DIFF ", save_name, " ", lang, " ", tab, " ", which, " at ", i, "\n  js:     ", a.substr(max(0, i - 150), 300), "\n  native: ", b.substr(max(0, i - 150), 300))
	print("VIEWCHECK ", n, " trees, ", bad, " different; translated ", tj / 1000, " ms, native ", tn / 1000, " ms")
	quit()
