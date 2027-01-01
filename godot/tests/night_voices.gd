# Voices in the dark (scripts/night_voices.gd): who speaks, when, how often, and that every line has its Turkish.
class_name LT_NightVoices
extends RefCounted

const Voices = preload("res://scripts/night_voices.gd")
const Night = preload("res://scripts/night.gd")
const Signs = preload("res://scripts/night_signs.gd")
const Crypt = preload("res://scripts/night_rules_crypt.gd")


static func _all(x) -> Array:   # every line in a table
	if x is String:
		return [x]
	var out := []
	for y in (x.values() if x is Dictionary else x):
		out += _all(y)
	return out


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq = J.g(h, "eq")
	J.fcall(test, ["One night: your dead speak when one is given up, taken, found, cracked or missed", func():
		var s := Crypt.new()
		s.start(0, 1)
		J.fcall(eq, [s.voices.hear(s).size(), 0, "the start says enough"])
		s.at = 1
		s.steps = 1
		s.done[1] = true
		s.burn("oda")
		var v: Array = s.voices.hear(s)
		J.fcall(eq, [",".join(v.map(func(x): return x.id)), "oda,bram", "her last words, then her friend's"])
		J.fcall(eq, [v[1].v.n, "Oda"])
		J.fcall(eq, [s.voices.hear(s).size(), 0, "said once"])
		s.taken = [s.dead.pop_back()]
		v = s.voices.hear(s)
		J.fcall(ok, [v.size() == 1 and v[0].id == "wick" and v[0].t in Voices.TAKEN.hear])
		s.dead.append(s.taken.pop_back())
		J.fcall(ok, [s.voices.hear(s)[0].t in Voices.FOUND.hear])
		s.find("lorn")["crack"] = true
		J.fcall(ok, [s.voices.hear(s)[0].t in Voices.CRACK.bless])
		s._join("Skeleton Guard")
		J.fcall(ok, [s.voices.hear(s)[0].t in Voices.RISEN])
		s.w = Crypt.DOOR
		s.at = s.room_of("graves")
		s.signs = {}
		s.steps += 1
		s.gone = true
		v = s.voices.hear(s)
		J.fcall(ok, [v.size() == 1 and v[0].t in Voices.MISS.dig and v[0].v.n == "Oda", "a grave to dig, and nobody who can"])
		s.over = "home"
		J.fcall(eq, [s.voices.last(s).v.n, "Oda", "and once more at home"])
		for god in ["", "choir", "candle"]:   # wick's second line says that nobody listens now, and lorn's that he will not pray
			s = Crypt.new()
			s.god = god if god == "choir" else ""
			s.start(0, 1)
			s.voices.hear(s)
			s.voices._nth = 1
			s.at = 1
			s.steps = 1
			s.done[1] = true
			if god == "candle":
				s.pack["shrive"] = 1
			s.burn("wick")
			v = s.voices.hear(s)
			J.fcall(eq, [v.any(func(x): return x.t in Voices.NOT_CHOIR), god != "choir", "under the Choir the lost one still listens"])
			J.fcall(eq, [v.any(func(x): return x.t == Voices.GRIEF.bless[1]), god != "candle", "with the candle lit he still helps"])
		s = Crypt.new()
		s.start(0, 1)
		s.holding = true
		s.voices.hear(s)
		s.at = 4
		s.done[4] = true
		s.steps = 1
		s.post("bram")
		J.fcall(ok, [s.voices.hear(s)[0].t in Voices.STAY.speak])
		s.relieve()
		J.fcall(ok, [not s.voices.hear(s).any(func(x): return x.t in Voices.FOUND.speak), "he was never lost"])])
	J.fcall(test, ["One night: the hunter says more the more you know, and voices stay few and change nothing", func():
		var s := Crypt.new()
		s.start(0, 1)
		s.voices.hear(s)
		s.at = 6
		s.w = 8
		for n in 4:
			s.steps += 1
			J.fcall(eq, [s.voices.hear(s)[0].t, Voices.HUNTER[1][n]])
			if n < 3:
				s.signs[["face", "name", "order"][n]] = true
		var rnd := RandomNumberGenerator.new()
		for n in 210:   # whole nights at random, one with ears and one without
			var a = Night.GATES[n % 7][0].new()
			var b = Night.GATES[n % 7][0].new()
			a.start(n % 3, n)
			b.start(n % 3, n)
			rnd.seed = n
			var most := 0
			var acts := 0
			while a.over == "" and acts < 400:
				acts += 1
				var v: Array = a.voices.hear(a)
				most += 1 if not v.is_empty() else 0
				J.fcall(ok, [v.size() <= 2])
				for x in v:
					J.fcall(ok, [x.n != "" and x.t != "" and (not x.t.contains("{n}") or x.v.get("n", "") != ""), str(x)])
				var c := [rnd.randi(), rnd.randi() % 5]
				for s2 in [a, b]:
					if not s2.fight.is_empty():
						var hp := {}
						for k in s2.dead.size():
							hp[s2.dead[k].id] = float((c[0] + k) % 3)
						s2.fought({"how": ["won", "won", "won", "won", "fled"][c[1]], "turns": 4, "hp": hp})
					elif not s2.bodies.is_empty():
						s2.body(["raise", "burn"][c[0] % 2] if s2.can_raise() else "burn")
					elif s2.scene() != "":
						var ch: Array = s2.choices[s2.scene()]
						var free := range(ch.size()).filter(func(i): return s2.bars(ch[i]).is_empty())
						s2.choose(free[c[0] % free.size()])
					elif c[1] == 0 and s2.light < 30 and not s2.dead.is_empty():
						s2.burn(s2.dead[c[0] % s2.dead.size()].id)
					else:
						s2.walk(s2.to[s2.at][c[0] % s2.to[s2.at].size()])
			J.fcall(eq, [a.keep(), b.keep(), "gate %d: listening changes nothing" % (n % 7)])
			J.fcall(ok, [most <= a.steps + 25, "too much talk: %d in %d steps" % [most, a.steps]])
			var w: Dictionary = a.voices.last(a)
			J.fcall(ok, [w.is_empty() or w.t != ""])])
	J.fcall(test, ["One night: every voice is short, and has its Turkish", func():
		var d: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/tr.json")).TR_DICT
		var c: Dictionary = (Voices as Script).get_script_constant_map()
		for k in c:
			if c[k] is int:
				continue
			for t in _all(c[k]):
				J.fcall(ok, [d.has(t), "no Turkish: " + t])
				J.fcall(ok, [t.length() <= 72 and str(d.get(t, "")).length() <= 80, "too long: " + t])
				J.fcall(eq, [str(d.get(t, "")).contains("{n}"), t.contains("{n}")])])
	J.fcall(test, ["One night: a choice's line becomes signs, and its Turkish says the same sentences", func():
		J.fcall(eq, [str(Signs.read("Two foes. Loud. They will wait. −15 light", "a. b. Beklerler. c")), str([[["foes", "2"], ["loud", ""], ["light", "−15"]], "Beklerler"])])
		for g in 7:
			var s = Night.GATES[g][0].new()
			s.start(0, 1)
			var kept: String = L_UiView.trText(s.say_.kept)
			J.fcall(ok, [kept != s.say_.kept and Signs.parts_of(kept).size() == Signs.parts_of(s.say_.kept).size(), "no Turkish: " + s.say_.kept])
			for scene in s.choices:
				for c in s.choices[scene]:
					var en: String = c.get("s", "")
					J.fcall(eq, [Signs.parts_of(L_UiView.trText(en)).size(), Signs.parts_of(en).size(), "gate %d: %s" % [g, en]])
					J.fcall(ok, [en == "" or L_UiView.trText(en) != en, "no Turkish: " + en])])
