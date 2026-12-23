# The trial night in the Sunken Crypt: the walk's rules (scripts/night_rules.gd) and its side of the game's (L_GameNight).
class_name LT_OneNight
extends RefCounted

const Rules = preload("res://scripts/night_rules_crypt.gd")
const Warren = preload("res://scripts/night_rules_warren.gd")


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
	J.fcall(test, ["One night: every night can be walked to its door, and always ends", func():
		var rnd := RandomNumberGenerator.new()
		var ends := {}
		for n in 240:
			rnd.seed = n
			var s = (Warren if n % 2 else Rules).new()
			s.start(n % 3, n)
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
