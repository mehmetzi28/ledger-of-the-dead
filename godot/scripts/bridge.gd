extends Node
## The rules of Ledger of the Dead, as the web game has them.
##
## The rules run in a process next to Godot that loads the built index.html and answers one JSON command per line.
## Every press goes through the web page's own ACTIONS table, so the Godot client and the browser play by exactly the
## same code. That process is, in order of preference:
##   1. LOTD_RULES, if set: a packed rules program;
##   2. lotd-rules (lotd-rules.exe) next to the game's executable, or in res://bridge/bin while developing: the rules
##      packed into one program (bridge/pack.js: QuickJS, about 7 MB, or Node's single executable, about 120 MB), so
##      players need no Node;
##   3. the same program carried inside the game's own file (res://rules, put there by bridge/export.js): unpacked once
##      into the player's data folder and started from there, so a build is one file with nothing beside it;
##   4. node (or LOTD_NODE) running bridge/host.js on ../index.html.
##   0. with --rules=gd (or LOTD_RULES=gd): no process at all. The rules translated to GDScript (res://game, made by
##      port/js2gd.js and checked against the JavaScript by bridge/compare.js) run inside the engine, answering the same
##      commands through the same bridge code.
## The commands are the same either way, so nothing above this file has to change.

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


var engine := ""   # which rules run: the packed program's path, "node", or "gdscript" (in the engine)
var _gd: Script = null   # the in-engine rules' runtime (res://game/j.gd), loaded only when they are used
var _gd_bridge = null


## The packed rules program, if there is one.
func packed_rules() -> String:
	var env := OS.get_environment("LOTD_RULES")
	if env != "":
		return env
	var exe := "lotd-rules.exe" if OS.get_name() == "Windows" else "lotd-rules"
	var beside := OS.get_executable_path().get_base_dir().path_join(exe)
	if FileAccess.file_exists(beside):
		return beside
	var inside := embedded_rules(exe) if OS.has_feature("template") else ""   # an exported build only
	if inside != "":
		return inside
	# while developing: only if it was packed after the last change to the game or the bridge, so a stale pack never
	# plays old rules (node runs the current ones instead)
	var dev := ProjectSettings.globalize_path("res://bridge/bin").path_join(exe)
	if FileAccess.file_exists(dev):
		var t := FileAccess.get_modified_time(dev)
		for src in [repo_root().path_join("index.html"), ProjectSettings.globalize_path("res://bridge/inside.js"), ProjectSettings.globalize_path("res://bridge/host.js"), ProjectSettings.globalize_path("res://bridge/qhost.js")]:
			if FileAccess.file_exists(src) and FileAccess.get_modified_time(src) > t:
				push_warning("The packed rules are older than %s; using node. Pack again: node godot/bridge/pack.js" % src.get_file())
				return ""
		return dev
	return ""


## The rules program the build carries in its own file, unpacked to user://rules (again only when it changed, by its
## MD5), and made runnable. "" when the build carries none.
func embedded_rules(exe: String) -> String:
	var src := "res://rules/" + exe
	if not FileAccess.file_exists(src):
		return ""
	var dir := "user://rules"
	DirAccess.make_dir_recursive_absolute(dir)
	var dst := dir.path_join(exe)
	var want := FileAccess.get_md5(src)
	if not FileAccess.file_exists(dst) or FileAccess.get_md5(dst) != want:
		var data := FileAccess.get_file_as_bytes(src)
		var tmp := dst + ".part"
		var f := FileAccess.open(tmp, FileAccess.WRITE)
		if f == null:
			push_warning("The rules could not be unpacked to " + ProjectSettings.globalize_path(dir))
			return ""
		f.store_buffer(data)
		f.close()
		DirAccess.remove_absolute(dst)
		DirAccess.rename_absolute(tmp, dst)
	if OS.get_name() != "Windows":
		FileAccess.set_unix_permissions(dst, FileAccess.UNIX_READ_OWNER | FileAccess.UNIX_WRITE_OWNER | FileAccess.UNIX_EXECUTE_OWNER)
	return ProjectSettings.globalize_path(dst)


func wants_gd() -> bool:
	return OS.get_environment("LOTD_RULES") == "gd" or OS.get_cmdline_user_args().has("--rules=gd")


## The GDScript rules, loaded on first use (they are big: the client in another mode never compiles them).
func _start_gd() -> bool:
	var order: Script = load("res://game/rules_order.gd")
	_gd = load("res://game/j.gd")
	if order == null or _gd == null:
		return _fail("The GDScript rules (res://game) could not be loaded.")
	order.run_all()
	_gd_bridge = _gd.get_global("__bridge")
	if _gd_bridge == null:
		return _fail("The GDScript rules did not set up their bridge.")
	engine = "gdscript"
	ready_ok = true
	return true


func start() -> bool:
	if ready_ok:
		return true
	if wants_gd():
		return _start_gd()
	var info := {}
	var packed := packed_rules()
	if packed != "":
		engine = packed
		info = OS.execute_with_pipe(packed, PackedStringArray(), true)
		if info.is_empty():
			return _fail("The rules program could not be started: " + packed)
	else:
		var host := ProjectSettings.globalize_path("res://bridge/host.js")
		var html := repo_root().path_join("index.html")
		if not FileAccess.file_exists(html):
			return _fail("The built game (index.html) was not found next to the godot folder: " + html)
		engine = "node"
		info = OS.execute_with_pipe(node_path(), PackedStringArray([host, html]), true)
		if info.is_empty():
			return _fail("Node.js could not be started. Install Node 20 or newer, set LOTD_NODE to its path, or pack the rules (node godot/bridge/pack.js).")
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
	var res: Dictionary
	if _gd != null:   # in the engine: the same JSON both ways as the process, so answers look alike and share nothing
		var out = _gd.mcall(_gd_bridge, "handle", [_gd.json_parse(JSON.stringify(cmd))])
		var parsed = JSON.parse_string(_gd.json_stringify(out)) if typeof(out) == TYPE_DICTIONARY else null
		res = parsed if typeof(parsed) == TYPE_DICTIONARY else {"ok": false, "error": "The GDScript rules gave no answer."}
	else:
		_pipe.store_string(JSON.stringify(cmd) + "\n")
		_pipe.flush()
		res = _read()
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
