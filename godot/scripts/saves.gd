extends RefCounted
## The save files on disk, written so that a crash or a power cut never costs the game (C1).
##
## Overwriting a save in place empties it first, so a crash at that moment left nothing. Here each file is written
## beside the old one (.new), read back, and only then swapped in by renaming, so a whole save is on disk at every moment.
##   lotd-save.json            the game; the name and format older builds used, so their saves load as they are
##   lotd-save.json.new        a save being written; whole when a crash fell between the renames
##   lotd-save.prev.json       the save before the last
##   lotd-save.day1..3.json    the first save of each of the last three days, the newest first
##   lotd-save.kept-*.json     games replaced by a new or loaded one, for Bring a save
##   lotd-save.damaged.json    a save that could not be read, left alone for a rescue

const DAYS := 3
const KEEP := 5

static var dir := "user://"        # the tests point it at a folder of their own
static var _day := -1              # the day of the main save, once this session has read or written it; -1: not yet
static var refused := false        # the main save is whole, but the rules turned it down: treat it as damaged
static var _day1 := -1             # the same for the newest daily copy


static func path(kind := "") -> String:
	return dir.path_join("lotd-save" + ("" if kind == "" else "." + kind) + ".json")


## Forgets what was learnt about the files (the tests change them behind its back).
static func forget() -> void:
	_day = -1
	_day1 = -1
	refused = false


## A file's text, "" if it is missing, cut short or full of the zeros a power cut leaves.
static func text_of(p: String) -> String:
	if not FileAccess.file_exists(p):
		return ""
	var b := FileAccess.get_file_as_bytes(p)
	if b.is_empty() or b.has(0):
		return ""
	return b.get_string_from_utf8().strip_edges()


## What a save says of itself: {day, lvl, army}; empty if the text is not a whole save. (Whether the rules take it is theirs to say.)
static func about(txt: String) -> Dictionary:
	if not (txt.begins_with("{") and txt.ends_with("}")):
		return {}
	var js := JSON.new()   # parse_string would print an error for a damaged file
	if js.parse(txt) != OK or not js.data is Dictionary:
		return {}
	var d: Dictionary = js.data
	if not d.get("player") is Dictionary or not d.player.get("lvl") is float:
		return {}
	return {"day": int(d.day) if d.get("day") is float else 1, "lvl": int(d.player.lvl), "army": d.army.size() if d.get("army") is Array else 0}


static func _entry(p: String) -> Dictionary:
	var txt := text_of(p)
	var a := about(txt)
	if not a.is_empty():
		a["path"] = p
		a["text"] = txt
	return a


## The whole saves of the game, best first: [{day, lvl, army, path, text, fallback}]. fallback: the main save is there but
## damaged or it is lost, so this one is older. A save whose swap was cut short (.new, no main) is the newest there is: no fallback.
static func candidates(all := true) -> Array:
	var out := []
	var ps := [path(), path() + ".new", path("prev")]
	for i in DAYS:
		ps.append(path("day%d" % (i + 1)))
	for p in ps:
		var e := _entry(p)
		if e.is_empty():
			continue
		e["fallback"] = p != path() and (p != path() + ".new" or FileAccess.file_exists(path()))
		out.append(e)
		if not all:
			break
	return out


## The save Continue opens; empty if there is none.
static func best() -> Dictionary:
	var c := candidates(false)
	return {} if c.is_empty() else c[0]


## Writes a file whole or not at all: beside the old one, read back, then swapped in. On failure the old file stands.
static func put(p: String, txt: String) -> bool:
	return _put_new(p, txt) and _move(p + ".new", p)


static func _put_new(p: String, txt: String) -> bool:
	var f := FileAccess.open(p + ".new", FileAccess.WRITE)
	if f == null:
		return false
	var data := txt.to_utf8_buffer()
	var ok := f.store_buffer(data)   # false on a full disk
	f.flush()
	ok = ok and f.get_error() == OK
	f.close()
	return ok and FileAccess.get_file_as_bytes(p + ".new") == data


static func _move(from: String, to: String) -> bool:
	for i in 4:
		if DirAccess.rename_absolute(from, to) == OK:
			return true
		OS.delay_msec(15)   # on Windows a virus scanner may hold a file just written for a moment
	return false


static func _drop(p: String) -> void:
	if FileAccess.file_exists(p):
		DirAccess.remove_absolute(p)


## Writes the game's save. other_game: it replaces a different game (a new one, or a loaded one), which is kept for Bring
## a save; so is a game whose day went back (a new cycle). False if it could not be written: the last save still stands.
static func write(txt: String, other_game := false) -> bool:
	var a := about(txt)
	if a.is_empty():
		return false
	var main := path()
	if not FileAccess.file_exists(main) and not _entry(main + ".new").is_empty():
		_move(main + ".new", main)   # a swap cut short: finish it before .new is written over
		_day = -1
	if refused:
		_day = -1
	elif _day < 0:
		_day = int(_entry(main).get("day", -1))
	if _day1 < 0:
		_day1 = int(_entry(path("day1")).get("day", -1))
	var replaces: bool = other_game or a.day < _day
	if replaces:
		var old := best()
		if not old.is_empty() and old.text != txt and not _keep(old):
			return false   # never write over a game that could not be put aside
	if not _put_new(main, txt):
		return false
	if FileAccess.file_exists(main):
		_move(main, path("prev") if _day >= 0 else path("damaged"))   # a damaged save never takes a good one's place
	if not _move(main + ".new", main):
		_day = -1
		return false
	_day = a.day
	refused = false
	if replaces:   # the older copies are of the other game, which has its own
		_drop(path("prev"))
		for i in DAYS:
			_drop(path("day%d" % (i + 1)))
		_day1 = -1
	if a.day != _day1 and _put_new(path("day1"), txt):
		for i in range(DAYS, 1, -1):
			var from := path("day%d" % (i - 1))
			if FileAccess.file_exists(from):
				_move(from, path("day%d" % i))
		if _move(path("day1") + ".new", path("day1")):
			_day1 = a.day
	return true


# ------------------------------------------------------------------------------------ games replaced by another
## The games put aside, newest first: [{day, lvl, army, path, text}].
static func kept() -> Array:
	var out := []
	var names := Array(DirAccess.get_files_at(dir)).filter(func(n): return n.begins_with("lotd-save.kept-") and n.ends_with(".json"))
	names.sort()   # the name carries the time
	names.reverse()
	for n in names:
		var e := _entry(dir.path_join(n))
		if not e.is_empty():
			out.append(e)
	return out


## A game brought back is the main save again, so its copy goes, once the main save is safely that game.
static func drop_kept(p: String) -> void:
	var a := _entry(p)
	var b := _entry(path())
	if not a.is_empty() and not b.is_empty() and a.day == b.day and a.lvl == b.lvl:
		_drop(p)


## Puts a game aside. Past KEEP games the one with the fewest days goes, never the newest, so a few false starts do not
## push out a long run.
static func _keep(e: Dictionary) -> bool:
	var ks := kept()
	for k in ks:
		if k.text == e.text:
			return true
	var t := int(Time.get_unix_time_from_system() * 1000.0)
	while FileAccess.file_exists(path("kept-%d" % t)):
		t += 1
	if not put(path("kept-%d" % t), e.text):
		return false
	while ks.size() >= KEEP:
		var least: Dictionary = ks.reduce(func(m, k): return k if k.day <= m.day else m)
		_drop(least.path)
		ks.erase(least)
	return true
