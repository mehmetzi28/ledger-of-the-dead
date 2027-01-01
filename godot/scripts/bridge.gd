extends Node
## The rules of Ledger of the Dead.
##
## Since the cut-over (R53) the rules are GDScript in res://game, run inside the engine: no process, no JavaScript.
## The client talks to them with the same JSON commands the old rules process answered (hello, state, new_game,
## load_json {save}, load_code {code}, export, press {a,k}; see res://game/inside.gd), so nothing above this file had
## to change. Each command and answer goes through JSON both ways, so the client and the rules share no live objects.

const Saves = preload("res://scripts/saves.gd")

signal failed(message: String)
signal rules_ready   # they are compiled and set up

var _sent := 0   # commands sent, for log_file
var last_error := ""
var ready_ok := false
var engine := ""   # "gdscript" once the rules are loaded
var _gd: Script = null   # the rules' runtime (res://game/j.gd)
var _gd_bridge = null


const ORDER := "res://game/rules_order.gd"
var _bg := false

## Starts compiling the rules on a worker thread (about half a minute from source), so the title screen stays live
## and Continue or New game waits only for what is left. Only the game itself calls it, never the test runners.
func preload_rules() -> void:
	if not ready_ok and not _bg:
		_bg = ResourceLoader.load_threaded_request(ORDER, "", true) == OK


func rules_loaded() -> bool:
	return ready_ok or (_bg and ResourceLoader.load_threaded_get_status(ORDER) == ResourceLoader.THREAD_LOAD_LOADED)


## True while the rules compile behind the title (preload_rules started it and it is not done).
func rules_loading() -> bool:
	return _bg and not rules_loaded()


var _rule_files: Array = []   # the rules' scripts (res://game/*.gd), counted as they come in
var _rule_done := 0

## R100: how far the compile behind the title has come, 0 to 1: the share of the rules' scripts compiled so far
## (the loader's own figure stays at 0 until the very end). Cheap enough to ask every frame.
func rules_progress() -> float:
	if rules_loaded():
		return 1.0
	if not _bg:
		return 0.0
	if _rule_files.is_empty():
		for f in ResourceLoader.list_directory("res://game"):   # in a build too (the scripts there are remapped)
			if f.ends_with(".gd"):
				_rule_files.append("res://game/" + f)
	while _rule_done < _rule_files.size() and ResourceLoader.has_cached(_rule_files[_rule_done]):
		_rule_done += 1
	var n := _rule_done
	for i in range(_rule_done, _rule_files.size()):   # they finish out of order: count the rest too
		if ResourceLoader.has_cached(_rule_files[i]):
			n += 1
	return minf(0.99, float(n) / maxf(1.0, _rule_files.size()))


## Loads the rules on first use (they are big: compiling them takes a moment).
func start() -> bool:
	if ready_ok:
		return true
	var order: Script = ResourceLoader.load_threaded_get(ORDER) if _bg else load(ORDER)
	_gd = load("res://game/j.gd")
	if order == null or _gd == null:
		return _fail("The rules (res://game) could not be loaded.")
	_load_notes()
	order.run_all()
	_gd_bridge = _gd.get_global("__bridge")
	if _gd_bridge == null:
		return _fail("The rules did not set up their bridge.")
	engine = "gdscript"
	ready_ok = true
	rules_ready.emit()
	preload("res://scripts/gothic.gd").tr_table = load("res://game/tr.gd")
	return true


## Sends one command and waits for its answer: {ok, data, events, state} or {ok: false, error}.
var log_file: FileAccess = null   # --log=PATH: every command as a line, for dev/split.gd and dev/profile.py
var timing := {}   # the last answer's cost in ms: rules (with pages), text, parse; and its size


func call_cmd(cmd: Dictionary) -> Dictionary:
	if not ready_ok and not start():
		return {"ok": false, "error": last_error}
	_sent += 1
	if log_file:   # the number goes into the log only: the rules get each command as it was sent
		log_file.store_line(JSON.stringify(cmd.merged({"seq": _sent})))
	var t0 := Time.get_ticks_usec()
	var out = _gd.mcall(_gd_bridge, "handle", [_gd.json_parse(JSON.stringify(cmd))])
	var t1 := Time.get_ticks_usec()
	var txt = _gd.json_stringify(out) if typeof(out) == TYPE_DICTIONARY else ""
	var t2 := Time.get_ticks_usec()
	var parsed = JSON.parse_string(txt) if txt != "" else null
	var t3 := Time.get_ticks_usec()
	if not (str(cmd.get("cmd", "")) in ["svgs", "icons", "tr", "export"]):   # a look-up's time is not a press's
		timing = {"rules": (t1 - t0) / 1000.0, "text": (t2 - t1) / 1000.0, "parse": (t3 - t2) / 1000.0, "bytes": str(txt).length()}
	var res: Dictionary = parsed if typeof(parsed) == TYPE_DICTIONARY else {"ok": false, "error": "The rules gave no answer."}
	if not res.get("ok", false):
		last_error = str(res.get("error", "unknown error"))
		push_warning("Rules: " + last_error)
	return res


# What the rules remember outside a save: the play log, the challenge codes played, the Codex pages read and the view's
# choices. The web kept them in the browser; here they are a file of their own. Only the game itself keeps it (main.gd).
const NOTES := ["lotd-log", "lotd-codes", "lotd-cx-seen", "lotd-view"]
var notes_path := ""   # "" for tests and dev runs: nothing is read or written
var _notes := ""


func _load_notes() -> void:
	if notes_path == "":
		return
	_notes = Saves.text_of(notes_path)
	var js := JSON.new()
	if _notes == "" or js.parse(_notes) != OK or not js.data is Dictionary:
		return
	for k in NOTES:
		if js.data.get(k) is String:
			_gd.store[k] = js.data[k]


## Writes them when they changed. all: also what the play log has not yet handed over (the game is closing).
func keep_notes(all := false) -> void:
	if notes_path == "" or not ready_ok:
		return
	if all:
		load("res://game/game_playlog.gd").plogFlush(true)
	var d := {}
	for k in NOTES:
		if _gd.store.has(k):
			d[k] = _gd.store[k]
	var txt := JSON.stringify(d)
	if txt != _notes and Saves.put(notes_path, txt):
		_notes = txt


## The play log alone, during a trial night: the rest of the notes waits for its end (main._night_begin).
func keep_log(path: String) -> void:
	var log_: String = load("res://game/game_night.gd").log_so_far() if path != "" and ready_ok else ""
	if log_ == "":
		return
	var js := JSON.new()
	var d: Dictionary = js.data if _notes != "" and js.parse(_notes) == OK and js.data is Dictionary else {}
	d["lotd-log"] = log_
	var txt := JSON.stringify(d)
	if txt != _notes and Saves.put(path, txt):
		_notes = txt


func press(a: String, k = null) -> Dictionary:
	var cmd := {"cmd": "press", "a": a}
	if k != null:
		cmd["k"] = str(k)
	if not a in ["newgame", "ngp"] or not ready_ok:
		return call_cmd(cmd)
	var data: Script = load("res://game/game_data.gd")
	var was = data.S
	var res := call_cmd(cmd)
	res["other"] = not is_same(was, data.S)   # the second press began another game
	return res


func _fail(msg: String) -> bool:
	last_error = msg
	push_error(msg)
	failed.emit(msg)
	return false


func stop() -> void:
	ready_ok = false
