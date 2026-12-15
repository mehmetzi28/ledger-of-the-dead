# Hand-written (R51): hot functions of the game's JavaScript written natively in GDScript, for speed. js2gd.js routes
# each here (NATIVE in the translator) and keeps the translation beside it as name__js. Each must give exactly what the
# JavaScript gives: compare.js and fuzzdiff.js check that. When the JavaScript function changes, change it here too.
class_name L_Native
extends RefCounted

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
static func titlesGot() -> Variant:
	var S = L_GameData.S
	if not J.t(S): return 0.0
	var ti = J.g(S, "ti")
	if not J.t(ti): return 0.0
	var got = J.g(ti, "got")
	if not J.t(got): return 0.0
	var n := 0
	if got is Dictionary:
		for t in L_GamePlayer.TITLES:
			if J.t(got.get(J.s(t["id"]) if t is Dictionary else J.g(t, "id"))): n += 1
	else:
		for t in L_GamePlayer.TITLES:
			if J.t(J.g(got, J.g(t, "id"))): n += 1
	return float(n)
