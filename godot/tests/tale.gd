# Your own story (game/game_tale.gd): which scene is due when, what an old save gets, and that every line has its Turkish.
class_name LT_Tale
extends RefCounted

const Tale = preload("res://scripts/tale.gd")
const Small = preload("res://scripts/night_small.gd")
const Night = preload("res://scripts/night.gd")


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq = J.g(h, "eq")
	var load_ := func(txt):
		L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(txt)))
		L_Inside._loaded()
	J.fcall(test, ["Tale: a gate brings its memory back once, and a save keeps what was seen", func():
		load_.call(FileAccess.get_file_as_string("res://tests/fixtures/saves/day101.json"))
		L_GameData.S["tale"] = {"seen": [], "q": [], "how": {}}
		J.fcall(eq, [L_GameTale.due(), ""])
		J.fcall(eq, [L_GameTale.stage(), 0])
		for id in ["g0", "g0", "town"]:
			L_GameTale.written(id)
		L_GameTale.settled(0.0, "won")
		L_GameTale.settled(0.0, "broke")
		J.fcall(eq, [L_GameTale.due(), "m0"])
		J.fcall(eq, [L_GameTale.scene().how, "won", "the first time counts"])
		J.fcall(ok, [L_GameTale.told("m0") and not L_GameTale.told("m0")])
		J.fcall(eq, [L_GameTale.due() + str(L_GameTale.stage()), "1"])
		J.fcall(eq, [L_GameTale.beside("g0") + L_GameTale.beside("g1"), "m0"])
		L_GameData.S.story["rend"] = 90.0   # the red book waits until you know what you gave
		L_GameTale.written("rend")
		J.fcall(eq, [L_GameTale.due(), ""])
		L_GameTale.written("g5")
		J.fcall(eq, [str(L_GameData.S.tale.q), str(["m5", "red"])])
		load_.call(L_Inside.save_text())
		J.fcall(eq, [str(L_GameData.S.tale.seen) + str(L_GameData.S.tale.q), str(["m0"]) + str(["m5", "red"])])
		J.fcall(ok, [L_GamePlayer.startNGP(null, [])])
		J.fcall(ok, [L_GameData.S.tale.seen.has("m0") and L_GameData.S.tale.q.has("open2"), "the next cycle goes on from here"])])
	J.fcall(test, ["Tale: a save from before it has seen what it lived through, and a broken one is mended", func():
		var g: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://tests/fixtures/saves/day26.json"))
		load_.call(JSON.stringify(g))
		J.fcall(ok, [L_GameData.S.tale.seen.has("open") and L_GameData.S.tale.q.is_empty()])
		J.fcall(ok, [L_GameData.S.tale.seen.has("m0") == J.t(L_GameData.S.story.get("g0"))])
		for bad in [4, {"seen": "x", "q": ["m0", "m0", "zz", 3], "how": {"0": "?", "1": "won"}}]:
			var o := {"tale": bad}
			L_GameTale.fix(o)
			J.fcall(ok, [o.tale.q.size() <= 1 and not o.tale.how.has("0")])])
	J.fcall(test, ["Tale: every scene is written, short, and has its Turkish", func():
		var d: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/tr.json")).TR_DICT
		J.fcall(eq, [str(L_GameTale.ALL.filter(func(k): return not Tale.TALES.has(k))), "[]"])
		for id in Tale.TALES:
			var lines := [[Tale.TALES[id].t, ""]]
			for how in ["won", "broke"]:
				for end in ["rend", "rspare"]:
					lines += Tale.lines_of(id, how, end)
			for x in lines:
				J.fcall(ok, [d.has(x[0]), "no Turkish: " + x[0]])
				J.fcall(ok, [x[0].length() <= 120, "too long: " + x[0]])
		for t in Small.BOOK + Small.THEY + Small.SHE:
			J.fcall(ok, [d.has(t) and t.length() <= 72 and str(d[t]).length() <= 80, t])])
	J.fcall(test, ["Tale: in every gate there is a room for each secret she points to", func():
		for g in 7:
			var r = Night.GATES[g][0].new()
			r.start(0, 1)
			J.fcall(eq, [str(Small.WHERE[g].keys().filter(func(k): return not r.sign_words.has(k))), "[]"])
			for k in r.sign_words:
				J.fcall(ok, [Small.WHERE[g][k].any(func(x): return r.what.has(x)) or g in [0, 2, 3, 4], "gate %d: %s" % [g, k]])
				for x in Small.WHERE[g][k]:
					J.fcall(ok, [r.choices.has(x), "gate %d has no %s" % [g, x]])])
