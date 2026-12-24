# The rival's race: their walk through a night (scripts/night_race.gd), and what the game keeps of it (L_GameRace).
class_name LT_NightRace
extends RefCounted

const Race = preload("res://scripts/night_race.gd")
const Crypt = preload("res://scripts/night_rules_crypt.gd")


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq = J.g(h, "eq")
	var night := func(knows: Array = []) -> Array:
		var s := Crypt.new()
		s.start(0, 1)
		var r := Race.new()
		r.start(s, {"n": "Morwen", "knows": knows})
		return [s, r]
	J.fcall(test, ["The race: what the rival took is not there, what they read can be read, and a fight gives it back", func():
		var a: Array = night.call()
		var s: Crypt = a[0]
		var r: Race = a[1]
		s.walk(1)
		s.choose(1)
		s.w = Crypt.DOOR
		J.fcall(ok, [r.far() > 1, "they begin far from you"])
		for n in 40:
			r.time(1.0)
			if r.met:   # not today
				r.choose(r._acts.find("pass"))
		J.fcall(ok, [r.out and r.emptied.size() == Race.MOST, "three rooms, and out by the stair"])
		J.fcall(ok, [r.took != "", "one thing torn out"])
		for i in r.emptied:
			s.at = i
			s.bodies = []
			r.time(0.0)
			s.bodies = []
			var e: Dictionary = r.emptied[i]
			if e.sign == "":
				J.fcall(eq, [s.scene(), "", "nothing left to choose"])
				continue
			J.fcall(eq, [s.scene(), "guest"])
			J.fcall(eq, [r._acts.has("look"), not e.torn])
			r.choose(0 if e.torn else r._acts.find("look"))
			J.fcall(eq, [s.signs.has(e.sign), not e.torn])
			J.fcall(eq, [s.scene(), "", "once"])
		# they stand before you: a fight for it
		var face_them := func() -> void:
			r.out = false
			r.shy = 0.0
			r.at = s.at
			r.wait = Race.WORK
			r.arrive()
		face_them.call()
		J.fcall(ok, [r.met, "face to face"])
		var here := s.at
		s.at = Crypt.STAIR
		r._look()
		J.fcall(ok, [not r.met, "they do not run with you"])
		s.at = here
		face_them.call()
		r.choose(r._acts.find("fight"))
		J.fcall(eq, [s.fight.what, "race"])
		var f := s.fight
		var loot := s.loot
		var had := r.loot
		var took := r.took
		s.fought({"how": "won", "turns": 3, "hp": {}})
		r.fought(f, "won", 3.0)
		J.fcall(ok, [s.signs.has(took) and r.took == "" and s.loot == loot + had and r.out])
		J.fcall(eq, [s.bodies.size(), 1])])
	J.fcall(test, ["The race: the rival leaves your rooms alone, knows it all in the end, and halves the hoard", func():
		var a: Array = night.call(["face", "name"])
		var s: Crypt = a[0]
		var r: Race = a[1]
		s.at = 1
		for i in range(2, 7):
			s.done[i] = true   # you were in every room before them
		for n in 30:
			r.time(1.0)
			if r.met:
				r.choose(r._acts.find("pass"))
		J.fcall(eq, [r.emptied.size(), 0])
		J.fcall(ok, [r.hoard and r.out and r.knows.is_empty()])
		s.over = "won"
		s.loot = 40
		r.ending()
		r.ending()
		J.fcall(eq, [s.loot, 40 - Race.HOARD, "once"])
		var t := Crypt.new()
		t.start(0, 1)
		t.take_up(s.keep())
		var r2 := Race.new()
		r2.start(t, {"n": "Morwen", "knows": [], "walk": r.keep()})
		J.fcall(eq, [r2.keep(), r.keep()])])
	J.fcall(test, ["The race: which nights they come, and what a save remembers", func():
		var txt: String = FileAccess.get_file_as_string("res://tests/fixtures/saves/day26.json")
		L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(txt)))
		L_Inside._loaded()
		var S_: Dictionary = L_GameData.S
		J.fcall(eq, [L_GameRace.who(1.0), "", "the first night in a gate is yours alone"])
		J.fcall(eq, [L_GameRace.seen(1.0).n, "", "a save without it opens"])
		S_["nights"] = {"1": 1.0}
		var came := 0
		var day: float = S_.day
		for k in 30:
			S_.day = day + k
			came += 1 if L_GameRace.who(1.0) != "" else 0
		J.fcall(ok, [came > 12 and came < 28, "most nights, not all: %d" % came])
		S_.day = day
		while L_GameRace.who(1.0) == "":
			S_.day += 1.0
		S_.watches = 3.0
		day = S_.day
		J.fcall(ok, [L_GameNights.begin(1.0, [S_.army[0].uid])])
		J.fcall(eq, [S_.night.race.n, S_.rival.name])
		L_GameNight.cmd({"do": "keep", "walk": "", "race": "x"})
		J.fcall(eq, [L_Inside.state().night.real.race.walk, "x"])
		L_GameNight.cmd({"do": "finish", "over": "home", "loot": 0.0, "dead": [], "taken": [], "race": {"at": "vault", "knows": ["face"], "hoard": false}})
		L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(L_Inside.save_text())))
		var o: Dictionary = L_GameRace.seen(1.0)
		J.fcall(eq, ["%s %d" % [o.at, o.day], "vault %d" % day])
		L_GameNight.on = false
		L_GameNight.real = false
		J.fcall(J.g(h, "fresh"), [5.0])])
