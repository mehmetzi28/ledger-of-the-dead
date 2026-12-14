extends Node
## The rules of Ledger of the Dead, as the web game has them.
##
## For now the rules run in a Node.js process next to Godot (bridge/host.js), which loads the built index.html and
## answers one JSON command per line. Every press goes through the web page's own ACTIONS table, so the Godot client
## and the browser play by exactly the same code. A later step swaps the process for a JavaScript engine embedded in
## Godot; the commands stay the same, so nothing above this file has to change.

signal failed(message: String)

var _pipe: FileAccess
var _err: FileAccess
var _pid := -1
var _next_id := 1
var last_error := ""
var ready_ok := false


func repo_root() -> String:
	return ProjectSettings.globalize_path("res://").path_join("..").simplify_path()


func node_path() -> String:
	var env := OS.get_environment("LOTD_NODE")
	if env != "":
		return env
	return "node.exe" if OS.get_name() == "Windows" else "node"


func start() -> bool:
	if ready_ok:
		return true
	var host := ProjectSettings.globalize_path("res://bridge/host.js")
	var html := repo_root().path_join("index.html")
	if not FileAccess.file_exists(html):
		return _fail("The built game (index.html) was not found next to the godot folder: " + html)
	var info := OS.execute_with_pipe(node_path(), PackedStringArray([host, html]), true)
	if info.is_empty():
		return _fail("Node.js could not be started. Install Node 20 or newer, or set LOTD_NODE to its path.")
	_pipe = info["stdio"]
	_err = info["stderr"]
	_pid = info["pid"]
	var hello := _read()
	if not hello.get("ok", false):
		return _fail("The rules did not load: " + str(hello.get("error", "no answer from Node.js")))
	ready_ok = true
	return true


## Sends one command and waits for its answer: {ok, data, events, state} or {ok: false, error}.
func call_cmd(cmd: Dictionary) -> Dictionary:
	if not ready_ok and not start():
		return {"ok": false, "error": last_error}
	cmd["id"] = _next_id
	_next_id += 1
	_pipe.store_string(JSON.stringify(cmd) + "\n")
	_pipe.flush()
	var res := _read()
	if not res.get("ok", false):
		last_error = str(res.get("error", "unknown error"))
		push_warning("Rules: " + last_error)
	return res


func press(a: String, k = null) -> Dictionary:
	var cmd := {"cmd": "press", "a": a}
	if k != null:
		cmd["k"] = str(k)
	return call_cmd(cmd)


func _read() -> Dictionary:
	if _pipe == null:
		return {"ok": false, "error": "not started"}
	var line := _pipe.get_line()
	if line == "":
		var why := ""
		if _err != null:
			why = _err.get_as_text()
		ready_ok = false
		return {"ok": false, "error": "The rules process stopped. " + why}
	var parsed = JSON.parse_string(line)
	if typeof(parsed) != TYPE_DICTIONARY:
		return {"ok": false, "error": "Unreadable answer: " + line.left(200)}
	return parsed


func _fail(msg: String) -> bool:
	last_error = msg
	push_error(msg)
	failed.emit(msg)
	return false


func stop() -> void:
	if _pipe != null and ready_ok:
		_pipe.store_string("{\"cmd\":\"quit\"}\n")
		_pipe.flush()
	if _pid > 0 and OS.is_process_running(_pid):
		OS.kill(_pid)
	_pid = -1
	ready_ok = false


func _exit_tree() -> void:
	stop()
