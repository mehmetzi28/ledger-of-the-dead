extends SceneTree
# Times a command's rules apart from the page it draws: godot --headless --path godot -s res://dev/split.gd < cmds
func _init() -> void:
	L_Order.run_all()
	if OS.get_environment("LOTD_NORENDER") != "": L_UiInput.render = func(): return null
	if OS.get_environment("LOTD_NOSAVE") != "": L_GamePlayer.save = func(_a = null): return null
	while true:
		var line := OS.read_string_from_stdin(1 << 26)
		if line == "": break
		var cmd = J.json_parse(line)
		var prof_this: bool = OS.get_environment("LOTD_PROF_AT") == str(int(cmd.get("id", 0)))
		if prof_this: J.prof.clear()
		var t0 := Time.get_ticks_usec()
		J.fcall(J.g(L_Inside.CMDS, cmd["cmd"]), [cmd])
		var t1 := Time.get_ticks_usec()
		if prof_this:
			J.prof_dump(30)
			J.prof.clear()
		L_Native.memo_begin()
		var _st = L_Inside.state()
		L_Native.memo_end()
		var t2 := Time.get_ticks_usec()
		var _pg = L_Inside.page() if L_GameData.S != null and J.g(L_GameData.S, "mode") != "battle" else null
		var t3 := Time.get_ticks_usec()
		if prof_this: J.prof_dump(30)
		printerr("%-28s rules %6.1f ms  state+pages %6.1f ms  page() alone %6.1f ms" % [str(cmd.get("cmd")) + " " + str(cmd.get("a", "")) + " " + str(cmd.get("k", "")), (t1 - t0) / 1000.0, (t2 - t1) / 1000.0, (t3 - t2) / 1000.0])
	quit()
