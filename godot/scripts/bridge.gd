extends Node
## The rules of Ledger of the Dead.
##
## Since the cut-over (R53) the rules are GDScript in res://game, run inside the engine: no process, no JavaScript.
## The client talks to them with the same JSON commands the old rules process answered (hello, state, new_game,
## load_json {save}, load_code {code}, export, press {a,k}; see res://game/inside.gd), so nothing above this file had
## to change. Each command and answer goes through JSON both ways, so the client and the rules share no live objects.

signal failed(message: String)

var _next_id := 1
var last_error := ""
var ready_ok := false
var engine := ""   # "gdscript" once the rules are loaded
var _gd: Script = null   # the rules' runtime (res://game/j.gd)
var _gd_bridge = null


## The folder that holds the godot project (the repository while developing).
func repo_root() -> String:
	return ProjectSettings.globalize_path("res://").path_join("..").simplify_path()


## Loads the rules on first use (they are big: compiling them takes a moment).
func start() -> bool:
	if ready_ok:
		return true
	var order: Script = load("res://game/rules_order.gd")
	_gd = load("res://game/j.gd")
	if order == null or _gd == null:
		return _fail("The rules (res://game) could not be loaded.")
	order.run_all()
	_gd_bridge = _gd.get_global("__bridge")
	if _gd_bridge == null:
		return _fail("The rules did not set up their bridge.")
	engine = "gdscript"
	ready_ok = true
	# R55: native screens where the client has them (screens.gd), unless --pages asks for every page as HTML
	_gd.mcall(_gd_bridge, "handle", [_gd.json_parse(JSON.stringify({"cmd": "native", "v": not ("--pages" in OS.get_cmdline_user_args())}))])
	return true


## Sends one command and waits for its answer: {ok, data, events, state} or {ok: false, error}.
func call_cmd(cmd: Dictionary) -> Dictionary:
	if not ready_ok and not start():
		return {"ok": false, "error": last_error}
	cmd["id"] = _next_id
	_next_id += 1
	var out = _gd.mcall(_gd_bridge, "handle", [_gd.json_parse(JSON.stringify(cmd))])
	var parsed = JSON.parse_string(_gd.json_stringify(out)) if typeof(out) == TYPE_DICTIONARY else null
	var res: Dictionary = parsed if typeof(parsed) == TYPE_DICTIONARY else {"ok": false, "error": "The rules gave no answer."}
	if not res.get("ok", false):
		last_error = str(res.get("error", "unknown error"))
		push_warning("Rules: " + last_error)
	return res


func press(a: String, k = null) -> Dictionary:
	var cmd := {"cmd": "press", "a": a}
	if k != null:
		cmd["k"] = str(k)
	return call_cmd(cmd)


func _fail(msg: String) -> bool:
	last_error = msg
	push_error(msg)
	failed.emit(msg)
	return false


func stop() -> void:
	ready_ok = false
