extends SceneTree
# The GDScript rules (godot/game) behind the same line protocol as godot/bridge/host.js: one JSON command per line on
# stdin, one JSON answer per line on stdout. godot/bridge/compare.js runs both and checks every answer is the same.
#   godot --headless --path godot -s res://port/host.gd
func _init() -> void:
	L_Order.run_all()
	_out({"id": 0.0, "ok": true, "ready": true})
	var bridge = J.get_global("__bridge")
	while true:
		var line := OS.read_string_from_stdin(1 << 26)
		if line == "": break
		if line.strip_edges() == "": continue
		var cmd = J.json_parse(line)
		if typeof(cmd) != TYPE_DICTIONARY:
			_out({"id": null, "ok": false, "error": "Bad JSON"})
			continue
		if cmd.get("cmd") == "quit":
			_out({"id": cmd.get("id"), "ok": true})
			break
		var t0 := Time.get_ticks_usec()
		var res = J.mcall(bridge, "handle", [cmd])
		if OS.get_environment("LOTD_TIME") != "": printerr("TIME ", cmd.get("cmd"), " ", cmd.get("a", ""), " ", cmd.get("k", ""), " ", (Time.get_ticks_usec() - t0) / 1000, " ms")
		if typeof(res) != TYPE_DICTIONARY: res = {"ok": false, "error": "no answer"}
		res["id"] = cmd.get("id")
		_out(res)
	if OS.get_environment("LOTD_PROF") != "": J.prof_dump(60)
	quit()

func _out(o) -> void:
	printraw(J.json_stringify(o) + "\n")
