# Hand-written (R51): hot functions written natively for speed (the codex page hash, the title count). Each translated
# original stays beside its caller as name__js; change both together until R54 retires the translations.
class_name L_Native
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameFaithStory = preload("res://game/game_faith_story.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_UiCodex = preload("res://game/ui_codex.gd")
@warning_ignore_restore("shadowed_global_identifier")

static var _digits: RegEx = null

# ui-codex.js cxHash(k): a djb2-style hash of a codex page's text without its numbers, as a base-36 string
static func cxHash(k = null) -> Variant:
	if _digits == null: _digits = RegEx.create_from_string("[0-9]+")
	var s: String = _digits.sub(J.s(L_UiCodex.codexSection(k)), "", true)
	var h := 5381
	for i in s.length():
		var c := s.unicode_at(i)
		if c > 0xFFFF:   # JavaScript reads it as two UTF-16 units
			c -= 0x10000
			h = _i32(h * 33) ^ (0xD800 + (c >> 10))
			h = _i32(h * 33) ^ (0xDC00 + (c & 0x3FF))
		else: h = _i32(h * 33) ^ c
	return _base36(h & 0xFFFFFFFF)

static func _i32(x: int) -> int:   # ToInt32
	x &= 0xFFFFFFFF
	return x - 0x100000000 if x >= 0x80000000 else x

static func _base36(n: int) -> String:
	if n == 0: return "0"
	var d := "0123456789abcdefghijklmnopqrstuvwxyz"
	var r := ""
	while n > 0:
		r = d[n % 36] + r
		n /= 36
	return r

# game-player.js titlesGot(): how many titles are earned
static var render_memo := false   # R65: true while state() builds the answer (pages never change the game)

static var rm := {}   # R85: answers remembered while state() builds the answer (scarV, distinctClears)

static func memo_begin() -> void:
	render_memo = true
	L_GameFaithStory._xb_memo.clear()
	rm.clear()

static func memo_end() -> void:
	render_memo = false
	L_GameFaithStory._xb_memo.clear()
	rm.clear()

static var _tg_hash := 0
static var _tg_n := 0.0

static func titlesGot() -> Variant:
	var S = L_GameData.S
	if not J.t(S): return 0.0
	var ti = J.g(S, "ti")
	if not J.t(ti): return 0.0
	var got = J.g(ti, "got")
	if not J.t(got): return 0.0
	var n := 0
	if got is Dictionary:
		var hk: int = got.hash()   # R65: asked ~130 times a press; the count only changes with the titles held
		if hk == _tg_hash: return _tg_n
		for t in L_GamePlayer.TITLES:
			if J.t(got.get(J.s(t["id"]) if t is Dictionary else J.g(t, "id"))): n += 1
		_tg_hash = hk
		_tg_n = float(n)
	else:
		for t in L_GamePlayer.TITLES:
			if J.t(J.g(got, J.g(t, "id"))): n += 1
	return float(n)
