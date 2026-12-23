# The trial night in the Sunken Crypt: the walk's rules (scripts/night_rules.gd) and its side of the game's (L_GameNight).
class_name LT_OneNight
extends RefCounted

const Rules = preload("res://scripts/night_rules_crypt.gd")
const Warren = preload("res://scripts/night_rules_warren.gd")
const Orchard = preload("res://scripts/night_rules_orchard.gd")
const Abbey = preload("res://scripts/night_rules_abbey.gd")


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq = J.g(h, "eq")
	J.fcall(test, ["One night: its fights are real, pay nothing, and the game outside is as it was", func():
		J.fcall(J.g(h, "fresh"), [5.0])
		L_GamePlaylog.PLOG = L_GamePlaylog.plogBlank()
		var plog = L_GamePlaylog.PLOG
		L_GameNight.begin(Rules.new().first)
		J.fcall(eq, [L_GameData.S.army.size(), 4])
		J.fcall(eq, [L_Inside.state().mode, "night"])
		L_GameNight.fight([Rules.G], ["bram", "oda"])
		J.fcall(eq, [L_GameData.S.mode, "battle"])
		J.fcall(eq, [L_GameData.S.army.size(), 2, "only those who walk with you fight"])
		var gold = L_GameData.S.gold
		for t in 40:
			if L_GameData.S.mode == "battle":
				L_GameData.S.player.hp = L_GamePlayer.pMax()
				for e in L_GameData.S.run.enemies:
					e.hp = minf(e.hp, 1.0)
				L_GameRuns.act("strike")
		J.fcall(eq, [L_GameNight.out.get("how"), "won"])
		var st = L_Inside.state()
		J.fcall(eq, [st.mode, "night"])
		J.fcall(eq, [L_GameData.S.gold, gold, "no gold"])
		J.fcall(eq, [L_GameData.S.player.lvl, 9.0, "no levels"])
		J.fcall(ok, [st.night.dead.has("wick"), "those who stayed out are still there"])
		L_GameNight.fight([], ["wick"], Rules.new().hunter.strong)
		J.fcall(ok, [L_GameData.S.run.enemies[0].boss, "the Warden himself"])
		L_GameRuns.flee()
		J.fcall(eq, [L_GameNight.out.how, "fled"])
		L_GameNight.fight([Rules.G], [])
		L_GameRuns.defeat()
		J.fcall(eq, [L_GameNight.out.how, "fell"])
		L_GameNight.end()
		J.fcall(ok, [is_same(L_GamePlaylog.PLOG, plog), "the play log knows nothing of the night"])
		J.fcall(ok, [L_Inside.state().mode != "night"])])
	J.fcall(test, ["One night: what your dead ask for leads to the Warden's name, and he is relieved", func():
		var s := Rules.new()
		s.start(0, 1)
		var go := func(i: int):
			s.w = Rules.DOOR   # he is kept at his door: this is about the rooms
			s.near = -99.0
			s.caught = false
			return s.walk(i)
		J.fcall(ok, [not s.can_walk(2), "only to the next room"])
		go.call(1)
		J.fcall(eq, [s.light, 86])
		J.fcall(eq, [s.scene(), "post"])
		J.fcall(ok, [not s.can_walk(2), "first the room"])
		s.choose(1)
		go.call(2)
		s.choose(2)
		J.fcall(ok, [s.signs.has("face")])
		go.call(5)
		s.choose(0)
		J.fcall(ok, [s.signs.has("name") and s.find("bram").is_empty(), "Bram lies down, and the stone beside his is read"])
		J.fcall(ok, [s.fixes == [["gone", "bram"]]])
		go.call(4)
		s.choose(1)
		go.call(7)
		s.choose(0)
		go.call(8)
		J.fcall(eq, [s.scene(), "door"])
		s.choose(0)
		J.fcall(eq, [s.over, "won"])])
	J.fcall(test, ["One night: light bought with a friend is paid for, and one who falls twice is gone", func():
		var s := Rules.new()
		s.start(0, 1)
		s.light = 40
		s.burn("bram")
		J.fcall(eq, [s.light, 40 + Rules.BURN])
		J.fcall(ok, [s.able("does", "dig").is_empty(), "Oda will not help any more"])
		J.fcall(ok, [not s.able("does", "hear").is_empty()])
		s.walk(1)
		s.caught = false
		for k in 2:
			s.fight = {"foes": [Rules.G], "boss": null, "what": "post", "at": 1}
			s.fought({"how": "won", "turns": 3, "hp": {"oda": 5.0, "lorn": 5.0, "wick": 0.0}})
			s.bodies = []
			J.fcall(eq, [s.find("wick").is_empty(), k == 1])
		s.fight = {"foes": [Rules.G], "boss": null, "what": "post", "at": 1}
		var n := s.dead.size()
		s.fought({"how": "fled", "turns": 1, "hp": {}})
		J.fcall(ok, [s.dead.size() == n - 1 and s.taken.size() == 1, "the last in line is taken"])])
	J.fcall(test, ["One night: in the Warren rats tell on you, water hides you, and takes rooms", func():
		var s := Warren.new()
		s.start(0, 1)
		s.walk(1)
		s.choose(1)
		var nest: int = s.room_of("nest")
		J.fcall(ok, [s.hears(nest) and not s.hears(1)])
		s.at = nest
		s.done[nest] = true
		s.tick(0.1)
		J.fcall(eq, [s.known, nest, "the rats told him"])
		s.cover()
		J.fcall(ok, [not s.hears(nest) and s.known == Warren.DOOR])
		s.at = 5
		s.rats[5] = true
		var dry := s.step_cost(5)
		s._level(1)
		J.fcall(ok, [s.wet(5) and not s.rats.has(5), "rats leave the wet"])
		J.fcall(ok, [s.step_cost(5) > dry])
		s._level(2)
		J.fcall(eq, [s.scene(), "", "too deep to do anything there"])
		s._level(0)
		J.fcall(eq, [s.scene(), s.what[5], "and there again when it falls"])
		s.at = 1
		s.walk(3)
		s.caught = true
		J.fcall(eq, [s.scene(), "caught"])
		J.fcall(ok, [not s.bars(s.choices.caught[0]).is_empty(), "no water to hide in"])])
	J.fcall(test, ["One night: in the Abbey it reads where you were, wears whom you burn, and pages can be torn out", func():
		var s := Abbey.new()
		s.start(0, 1)
		J.fcall(eq, [s.faces.size(), 3])
		s.walk(1)
		J.fcall(ok, [not s.hears(1), "a room you never saw is a blank page"])
		s.choose(2)
		s.walk(2)
		J.fcall(ok, [s.hears(1) and not s.hears(2)])
		s.caught = false
		s.done[2] = true
		s.left = {}
		s.walk(1)
		s.caught = false
		J.fcall(ok, [s.hears(1) and s.can_cover(), "the way back is written"])
		s.cover()
		J.fcall(ok, [not s.hears(1) and not s.can_cover()])
		J.fcall(eq, [s.known, Abbey.DOOR])
		s.walk(3)
		J.fcall(ok, [not s.seen.has(1) and not s.wrote.has(1), "and your map has lost it too"])
		s.caught = false
		var who: String = s.dead[0].n
		s.burn(s.dead[0].id)
		J.fcall(eq, [s.face().n, who, "whoever you burn it wears next"])
		J.fcall(eq, [s.faces.size(), 4])
		var again := Abbey.new()
		again.start(0, 1)
		again.take_up(JSON.parse_string(JSON.stringify(s.keep())) if not s.keep() is String else s.keep())
		J.fcall(eq, [again.keep(), s.keep()])
		J.fcall(ok, [again.hears(again.at) == s.hears(s.at) and again.face().n == who])
		# told that it is not who it says it is, it loses that face; without any it does not walk
		s.signs = {"face": true}
		s.light = 100
		while not s.faces.is_empty():
			s.caught = true
			s.light = 100
			J.fcall(eq, [s.scene(), "caught"])
			s.choose(0)
			J.fcall(ok, [not s.caught])
		for t in 60:
			s.tick(3)
		J.fcall(ok, [not s.caught and not s.gone])
		# what it takes from you can be learned again where it was
		var l := Abbey.new()
		l.start(0, 2)
		l.at = 4
		l.done[4] = true
		l._learn("wish")
		l.caught = true
		l.choose(2)
		J.fcall(ok, [not l.caught and l.signs.is_empty() and not l.done.has(4)])
		# in your own game it wears those of your Memorial, and a brother of the abbey when there are none
		l.book([{"n": "Ash", "k": "Crypt Ghoul"}, {"n": "Bor", "k": "Tunnel Rat"}])
		J.fcall(eq, [l.face().n, "Ash", "the last one you lost comes first"])
		l.book([])
		J.fcall(ok, [l.face().get("kin", false)])])
	J.fcall(test, ["One night: in the Orchard the paths move, she feels feet, and shears open a way", func():
		for n in 60:
			var s := Orchard.new()
			s.start(n % 2, n)
			s.at = 1
			for t in 40:
				s._shift()
				J.fcall(ok, [s.shut.size() <= Orchard.SHUT_MOST])
				for i in range(1, 9):
					J.fcall(ok, [s.dist(1, i) < 9, "night %d: room %d is cut off" % [n, i]])
				for l in s.shut:
					J.fcall(ok, [not s.to[l[0]].has(l[1]) and not s.to[l[1]].has(l[0])])
		var s := Orchard.new()
		s.start(0, 1)
		s.walk(1)
		s.done[1] = true
		s.walk(2)
		if s.shut.is_empty():
			s._shift()
		J.fcall(eq, [str(s.shut[0]), "[1, 2]", "the path behind you"])
		s.done[2] = true
		s.caught = false
		J.fcall(ok, [s.can_cover() and not s.can_walk(1)])
		var light: int = s.light
		s.shears = 1
		s.cover()
		J.fcall(ok, [s.can_walk(1) and s.light == light and s.shears == 0])
		var feel := func(n: int) -> float:   # how near she comes with so many behind you
			var o := Orchard.new()
			o.start(0, 1)
			o.at = 1
			o.dead = o.dead.slice(0, n)
			o.tick()
			return o.near
		J.fcall(ok, [feel.call(4) > feel.call(1)])
		s.signs = {"page": true}
		s.caught = true
		s.choose(2)
		J.fcall(ok, [not s.caught])
		s.caught = true
		J.fcall(ok, [not s.bars(s.choices.caught[2]).is_empty(), "she believes it once"])])
	J.fcall(test, ["A night of your own: who goes, what it pays, who stays below, and a save in the middle of it", func():
		var S0: String = FileAccess.get_file_as_string("res://tests/fixtures/saves/day26.json")
		var load_ := func(txt):
			L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(txt)))
			L_Inside._loaded()
		var go := func(over: String, cut := false) -> Dictionary:   # one night in the Crypt with the first four
			load_.call(S0)
			var S_: Dictionary = L_GameData.S
			S_.watches = 3.0
			var was := {"army": S_.army.size(), "gold": S_.gold, "day": S_.day}
			J.fcall(ok, [L_GameNights.can(1.0)])
			var who: Array = L_GameNights.roster(1.0).who.slice(0, 4).map(func(m): return m.uid)
			J.fcall(ok, [L_GameNights.begin(1.0, who)])
			J.fcall(ok, [not L_GameNights.can(1.0), "one night at a time"])
			var st: Dictionary = L_Inside.state()
			J.fcall(eq, [st.mode, "night"])
			var r := Rules.new()
			r.start(0, 1, st.night.real.who.who)
			J.fcall(eq, [r.dead.size(), 4])
			J.fcall(ok, [not r.able("want", "grave").is_empty(), "someone wishes for a grave"])
			var ids: Array = r.dead.map(func(m): return m.id)
			L_GameNight.cmd({"do": "fight", "foes": [Rules.G], "party": ids, "boss": null})
			J.fcall(eq, [L_GameData.S.army.size(), 4, "the others stay out of it"])
			for t in 40:
				if L_GameData.S.mode == "battle":
					for e in L_GameData.S.run.enemies:
						e.hp = minf(e.hp, 1.0)
					L_GameRuns.act("strike")
			J.fcall(eq, [L_GameNight.out.how, "won"])
			L_Inside.state()
			J.fcall(eq, [L_GameData.S.army.size(), was.army])
			L_GameNight.cmd({"do": "gone", "id": ids[0]})
			r.dead.pop_front()
			L_GameNight.cmd({"do": "join", "who": {"id": "x0", "n": "The tall one", "k": "Skeleton Guard", "hp": 0.6}})
			L_GameNight.cmd({"do": "keep", "walk": r.keep()})
			if cut:   # the game is closed and opened again
				load_.call(L_Inside.save_text())
				st = L_Inside.state()
				J.fcall(eq, [st.mode, "night"])
				J.fcall(eq, [st.night.dead.size(), 4, "three of yours and the one raised"])
				var r2 := Rules.new()
				r2.start(0, 1, st.night.real.who.who)
				r2.take_up(st.night.real.walk)
				J.fcall(eq, [r2.keep(), r.keep()])
			L_GameNight.cmd({"do": "finish", "over": over, "loot": 40.0, "dead": [ids[1], ids[2], "x0"], "taken": [ids[3]]})
			was["left"] = L_GameData.S.army.size() - was.army
			return was
		for cut in [false, true]:
			var a: Dictionary = go.call("won", cut)
			var S1: Dictionary = L_GameData.S
			J.fcall(ok, [S1.gold > a.gold, "loot is gold at home"])
			J.fcall(eq, [S1.get("night"), null])
			J.fcall(eq, [a.left, -1.0 if a.left is float else -1, "one burnt, one locked up, one raised"])
			J.fcall(eq, [L_GameNights.below(1.0).size(), 1])
			J.fcall(ok, [not S1.army.any(func(m): return J.s(m.nick) == "The tall one"), "it has a name now"])
			J.fcall(ok, [S1.day > a.day or S1.mode == "siege" or S1.mode == "battle", "the day is over"])
		var b: Dictionary = go.call("fell")
		J.fcall(eq, [L_GameData.S.gold <= b.gold + 0.0 or L_GameData.S.day > b.day, true])
		J.fcall(eq, [L_GameNights.below(1.0).size(), 4, "everyone who was with you waits there"])
		var S2: Dictionary = L_GameData.S
		if S2.mode == "town":
			S2.watches = 3.0
			S2.run = null
			J.fcall(ok, [L_GameNights.begin(1.0, [S2.army[0].uid])])
			J.fcall(eq, [L_GameNights.members().taken.size(), 4, "and can be found"])
			J.fcall(eq, [L_GameNights.below(1.0).size(), 0])
			# a room is held, pays at dawn, lets another night begin in it, and is lost when a night ends badly
			var id: String = L_GameData.S.night.went[0]
			L_GameNight.cmd({"do": "finish", "over": "home", "loot": 0.0, "dead": [], "taken": [], "hold": {"chapel": id}})
			J.fcall(eq, [", ".join(L_GameNights.holds(1.0).keys()), "chapel"])
			J.fcall(ok, [not L_GameData.S.army.any(func(m): return "u%d" % int(m.uid) == id), "who holds a room is not at home"])
			L_GameData.S.mode = "town"
			L_GameData.S.watches = 3.0
			var g0: float = L_GameData.S.gold
			L_GameNights.dawn()
			J.fcall(ok, [L_GameData.S.gold > g0])
			load_.call(L_Inside.save_text())
			J.fcall(ok, [L_GameNights.begin(1.0, [L_GameData.S.army[0].uid], "chapel")])
			var r3 := Rules.new()
			var w3 := L_GameNights.members()
			r3.start(3, 5, w3.who)
			r3.set_holds(w3.hold, w3.key)
			J.fcall(eq, [r3.what[r3.at], "chapel"])
			J.fcall(ok, [not r3.can_leave(), "not before a step is taken"])
			for t in 60:
				r3.tick(3)
			J.fcall(ok, [not r3.caught, "he does not come into a held room"])
			J.fcall(eq, [r3.relieve().size(), 1])
			J.fcall(eq, [r3.dead.size(), 2])
			J.fcall(eq, [r3.post(r3.dead[0].id).size(), 1])
			L_GameNight.cmd({"do": "finish", "over": "fell", "loot": 0.0, "dead": [r3.dead[0].id], "taken": [], "hold": {"chapel": r3.hold.values()[0].id}})
			J.fcall(eq, [L_GameNights.holds(1.0).size(), 0])
			J.fcall(eq, [L_GameNights.below(1.0).size(), 2])
		L_GameNight.on = false
		L_GameNight.real = false
		J.fcall(J.g(h, "fresh"), [5.0])])
	J.fcall(test, ["One night: every night can be walked to its door, and always ends", func():
		var rnd := RandomNumberGenerator.new()
		var ends := {}
		for n in 480:
			rnd.seed = n
			var s = [Rules, Warren, Orchard, Abbey][n % 4].new()
			s.start(floori(n / 4.0) % 3, n)
			for i in range(1, 9):
				J.fcall(ok, [s.dist(1, i) < 9, "night %d: room %d cannot be reached" % [n, i]])
			var acts := 0
			while s.over == "" and acts < 600:
				acts += 1
				s.fixes = []
				if not s.fight.is_empty():
					var hp := {}
					for m in s.dead:
						hp[m.id] = float(rnd.randi() % 3)
					s.fought({"how": ["won", "won", "won", "fled", "fell"][rnd.randi() % 5], "turns": 4, "hp": hp})
				elif not s.bodies.is_empty():
					s.body(["raise", "burn", "leave"][rnd.randi() % 3] if s.can_raise() else "burn")
				elif s.scene() != "":
					var c: Array = s.choices[s.scene()]
					var free := range(c.size()).filter(func(i): return s.bars(c[i]).is_empty())
					J.fcall(ok, [not free.is_empty(), "nothing to choose in " + s.scene()])
					s.choose(free[rnd.randi() % free.size()])
				else:
					var to: Array = s.to[s.at]
					s.walk(to[rnd.randi() % to.size()])
				J.fcall(ok, [s.light >= 0 and s.light <= 100])
			J.fcall(ok, [s.over != "", "night %d never ended" % n])
			ends[s.over] = true
		J.fcall(ok, [ends.has("won") and ends.has("fell") and ends.has("locked"), "random nights end in every way: %s" % [ends.keys()]])])
