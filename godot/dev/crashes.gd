extends Logger
## Hears every script error the engine reports. GDScript only leaves the function it happens in and goes on, so without
## this a test that crashes halfway looks like one that passed (dev/tests.gd).

var _seen: Array[String] = []
var _lock := Mutex.new()   # the engine may report from any thread


func _log_error(_function: String, file: String, line: int, code: String, rationale: String, _editor: bool, type: int, traces: Array[ScriptBacktrace]) -> void:
	if type != ERROR_TYPE_SCRIPT:
		return
	var at := "%s:%d" % [file, line]
	for t in traces:
		for i in mini(t.get_frame_count(), 4):
			var f := "%s:%d" % [t.get_frame_file(i), t.get_frame_line(i)]
			if f != at and not f.begins_with("res://game/j.gd"):
				at += " < " + f
	_lock.lock()
	_seen.append("crashed: %s (%s)" % [code if rationale == "" else rationale, at])
	_lock.unlock()


## What came in since the last time.
func take() -> Array[String]:
	_lock.lock()
	var out := _seen.duplicate()
	_seen.clear()
	_lock.unlock()
	return out
