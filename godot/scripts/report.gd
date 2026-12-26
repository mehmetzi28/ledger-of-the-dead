extends RefCounted
## "Report a problem" (Options): one zip in Documents with all it takes to understand what went wrong on somebody else's
## PC. Nothing is sent: the player sends the file. The Windows user's name and the PC's are taken out of it.

const Saves = preload("res://scripts/saves.gd")
const NOTES_PATH := "user://lotd-notes.json"
const SETTINGS_PATH := "user://settings.json"
const LOGS_DIR := "user://logs"
const LOGS := 3            # the newest: this run's, and the one before it that perhaps crashed
const LOG_TAIL := 200000   # bytes of each, from its end


static func version() -> String:
	return str(ProjectSettings.get_setting("application/config/version", "?"))


## What the report holds, file name -> bytes. now: the open game as text, "" on the title; play_log: as the rules export
## it, "" to take what was last written down.
static func collect(facts: Dictionary, now: String, play_log: String, pic: Image) -> Dictionary:
	var out := {}
	var lines := []
	for k in facts:
		lines.append("%s: %s" % [k, facts[k]])
	out["report.txt"] = clean("\n".join(lines) + "\n").to_utf8_buffer()
	if pic != null and not pic.is_empty():
		out["picture.jpg"] = pic.save_jpg_to_buffer(0.85)
	if play_log == "":
		var notes = JSON.parse_string(_text(NOTES_PATH)) if FileAccess.file_exists(NOTES_PATH) else null
		play_log = str(notes.get("lotd-log", "")) if notes is Dictionary else ""
	for x in [["save.json", str(Saves.best().get("text", ""))], ["save-now.json", now], ["play-log.json", play_log], ["settings.json", _text(SETTINGS_PATH)]]:
		if x[1] != "":
			out[x[0]] = clean_paths(x[1]).to_utf8_buffer()
	var logs := newest_logs(LOGS_DIR)
	for i in logs.size():
		out["log-%d.txt" % (i + 1)] = clean(_tail(logs[i])).to_utf8_buffer()
	return out


## The machine and how the game is drawn on it.
static func machine() -> Dictionary:
	var at := DisplayServer.window_get_current_screen()
	return {"Version": version() + (" (debug)" if OS.is_debug_build() else ""), "Date": Time.get_datetime_string_from_system(false, true),
		"Windows": "%s %s" % [OS.get_distribution_name(), OS.get_version()], "Processor": "%s, %d threads" % [OS.get_processor_name(), OS.get_processor_count()],
		"Graphics chip": "%s (%s), %s" % [RenderingServer.get_video_adapter_name(), RenderingServer.get_video_adapter_vendor(), RenderingServer.get_video_adapter_api_version()],
		"Screen": "%s at %d%%, window %s" % [DisplayServer.screen_get_size(at), DisplayServer.screen_get_scale(at) * 100.0, DisplayServer.window_get_size()],
		"Minutes played": Time.get_ticks_msec() / 60000}


## Writes it into the first of these folders that takes it; its path, or "".
static func write(files: Dictionary, dirs: Array) -> String:
	var name_ := "ledger-report-%s.zip" % Time.get_datetime_string_from_system().replace(":", "-")
	for dir in dirs:
		if str(dir) == "":
			continue
		var p := str(dir).path_join(name_)
		var zip := ZIPPacker.new()
		if zip.open(p) != OK:
			continue
		var ok := true
		for f in files:
			ok = ok and zip.start_file(f) == OK and zip.write_file(files[f]) == OK and zip.close_file() == OK
		ok = zip.close() == OK and ok
		if ok and whole(p, files):
			return p
		DirAccess.remove_absolute(p)
	return ""


## Read back: a full disk can fail without a word.
static func whole(p: String, files: Dictionary) -> bool:
	var zip := ZIPReader.new()
	if zip.open(p) != OK:
		return false
	var ok := files.keys().all(func(f): return zip.file_exists(f) and zip.read_file(f) == files[f])
	zip.close()
	return ok


static func newest_logs(dir: String) -> Array:
	var all := []
	for f in DirAccess.get_files_at(dir) if DirAccess.dir_exists_absolute(dir) else PackedStringArray():
		if f.ends_with(".log"):
			all.append(dir.path_join(f))
	all.sort_custom(func(a, b): return FileAccess.get_modified_time(a) > FileAccess.get_modified_time(b))
	return all.slice(0, LOGS)


static func _text(p: String) -> String:
	return FileAccess.get_file_as_string(p) if FileAccess.file_exists(p) else ""


static func _tail(p: String) -> String:
	var f := FileAccess.open(p, FileAccess.READ)
	if f == null:
		return ""
	f.seek(maxi(0, f.get_length() - LOG_TAIL))
	return f.get_buffer(LOG_TAIL).get_string_from_utf8()


## The user's folder, however a path writes it. A save holds no names of the PC's own, so only this is taken from it: a
## user called "Moth" must not break the words of a save.
static func clean_paths(txt: String, home := _home()) -> String:
	if home.length() < 4:
		return txt
	var h := home.replace("\\", "/")
	for way in [h, h.replace("/", "\\"), h.replace("/", "\\\\"), h.replace("/", "\\/")]:
		txt = txt.replacen(way, "~")
	return txt


## And the two names wherever they stand alone.
static func clean(txt: String, home := _home(), names := [OS.get_environment("USERNAME"), OS.get_environment("USER"), OS.get_environment("COMPUTERNAME")]) -> String:
	txt = clean_paths(txt, home)
	for n in names:
		if n != "":
			txt = RegEx.create_from_string("(?i)(?<![\\p{L}\\p{N}_])\\Q" + n + "\\E(?![\\p{L}\\p{N}_])").sub(txt, "***", true)
	return txt


static func _home() -> String:
	var h := OS.get_environment("USERPROFILE")
	return h if h != "" else OS.get_environment("HOME")
