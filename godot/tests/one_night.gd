# The trial night in the Sunken Crypt: the walk's rules (scripts/night_rules.gd) and its side of the game's (L_GameNight).
class_name LT_OneNight
extends RefCounted

const Rules = preload("res://scripts/night_rules_crypt.gd")
const Warren = preload("res://scripts/night_rules_warren.gd")
const Cathedral = preload("res://scripts/night_rules_cathedral.gd")
const Orchard = preload("res://scripts/night_rules_orchard.gd")
const Throne = preload("res://scripts/night_rules_throne.gd")
const Barrow = preload("res://scripts/night_rules_barrow.gd")
const Abbey = preload("res://scripts/night_rules_abbey.gd")
const GATES := [Warren, Rules, Barrow, Cathedral, Orchard, Throne, Abbey]


## A walk in room 1, done with and quiet, with the hunter two rooms on.
static func _in(g: int, pack := [], god := "") -> RefCounted:
	var s = GATES[g].new()
	s.start(0, 1)
	s.carry(pack)
	s.god = god
	s.at = 1
	s.steps = 1
	s.done[1] = true
	s.w = s.to[1].filter(func(i): return i != 0)[0]
	return s


static func _same(a, b, msg = null) -> void:   # lists too, by what is in them
	LT_GameTests.eq(str(a), str(b), msg)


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
		var hurt: Dictionary = L_GameData.S.army[0]
		hurt.merge({"lock": 99.0, "st": {"hexed": 99.0}, "dots": {"blight": {"d": 1.0, "t": 99.0}}}, true)
		for t in 40:
			if L_GameData.S.mode == "battle":
				L_GameData.S.player.hp = L_GamePlayer.pMax()
				for e in L_GameData.S.run.enemies:
					e.hp = minf(e.hp, 1.0)
				L_GameRuns.act("strike")
		J.fcall(eq, [L_GameNight.out.get("how"), "won"])
		J.fcall(ok, [not (hurt.has("lock") or hurt.has("st") or hurt.has("dots")), "what was cast on them ends with the fight"])
		var st = L_Inside.state()
		J.fcall(eq, [st.mode, "night"])
		J.fcall(eq, [L_GameData.S.gold, gold, "no gold"])
		J.fcall(eq, [L_GameData.S.player.lvl, 9.0, "no levels"])
		J.fcall(ok, [st.night.dead.has("wick"), "those who stayed out are still there"])
		for e in [false, true]: L_GameNight.cmd({"do": "join", "who": {"id": "x%d" % int(e), "n": "The tall one", "k": "Skeleton Guard", "hp": 0.6, "elite": e}})
		J.fcall(ok, [L_GameNight.dead.x1.elite and L_GameNight.dead.x1.maxHp > L_GameNight.dead.x0.maxHp, "a great one is great here too"])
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
	J.fcall(test, ["Play log: a trial night and one of your own each leave a record, and the runs stay as they were", func():
		var was := [L_GamePlaylog.PLOG, L_GamePlaylog.PLOG_RUN, L_GamePlaylog.PLOG_DIRTY]
		var old := {"v": 1.0, "on": true, "runs": [], "days": [], "seen": {"tabs": {}, "cx": {}}}   # a log from before nights were in it
		J.fcall(J.g(h, "fresh"), [30.0])
		old.runs.append({"key": "a", "g": 0.0, "d": 1.0, "rooms": [], "acts": 0.0, "out": "clear"})
		J.store["lotd-log"] = JSON.stringify(old)
		L_GamePlaylog.PLOG = null   # the game just opened: nothing has read the log yet
		L_GamePlaylog.PLOG_RUN = null
		L_GamePlaylog.PLOG_DIRTY = false
		L_GameNight.begin(Rules.new().first, 1.0)
		L_GameNight.fight([Rules.G, Rules.G], ["bram"])
		L_GameNight.over("fled")
		var mid := L_GameNight.log_so_far()
		L_GameNight.cmd({"do": "end", "over": "", "rooms": 3.0, "home": 4.0, "left": 0.0})
		old = L_GamePlaylog.PLOG
		J.fcall(eq, ["%s %d %d" % [old.on, old.runs.size(), JSON.parse_string(mid).runs.size()], "true 1 1", "a trial played first keeps the log it found"])
		var e: Dictionary = old.nights[0]
		J.fcall(eq, ["%s %d %d %s %d %s" % [e.key, e.g, e.who.size(), e.out, e.rooms, e.fights[0][0]], "trial 1 4 quit 3 fled"])
		J.fcall(eq, [int(e.fights[0][3]), 2, "two foes"])
		J.fcall(eq, ["%s %s %d" % [JSON.parse_string(mid).nights[0].fights.size(), JSON.parse_string(mid).nights[0].has("out"), old.nights.size()], "1 false 1", "written down before it ended"])
		J.fcall(eq, [L_GameNight.log_so_far(), ""])
		J.fcall(J.g(h, "fresh"), [30.0])
		var S_: Dictionary = L_GameData.S
		S_["army"] = []
		for i in 5:
			S_["uid"] = J.n(S_.uid) + 1.0
			var m := {"uid": S_.uid, "armed": false, "eq": null, "nick": "N%d" % i, "name": "Crypt Ghoul", "kind": "Crypt Ghoul", "role": "striker", "rankI": 1.0, "lvl": 30.0, "lvl0": 30.0, "xp": 0.0,
				"boss": false, "elite": false, "hf": 1.0, "af": 1.0, "hp": 1.0, "maxHp": null, "atk": 0.0, "stage": 0.0, "traits": []}
			L_GamePlayer.syncMinion(m)
			m["hp"] = m.maxHp
			S_.army.append(m)
		S_["watches"] = 3.0
		J.fcall(ok, [L_GameNights.begin(1.0, S_.army.slice(0, 4).map(func(m): return m.uid)), "down it goes"])
		var went: Array = S_.night.went.duplicate()
		var kept := func(): return JSON.parse_string(J.store["lotd-log"]).nights.back().fights.size()
		J.store.erase("lotd-log")
		L_GameNight.cmd({"do": "keep", "walk": ""})
		J.fcall(eq, [kept.call(), 0, "a night begun is handed over with its first step"])
		L_GameNight.fight([Rules.G], went)
		L_GameRuns.act("strike")
		if S_.mode == "battle":
			L_GameNight.over("won")
		L_GameNight.state()
		L_GameNight.cmd({"do": "keep", "walk": ""})
		J.fcall(eq, [kept.call(), 1, "and so is each fight"])
		var disk: String = J.store["lotd-log"]
		L_GameNight.cmd({"do": "keep", "walk": ""})
		J.fcall(eq, [J.store["lotd-log"], disk, "a step without one writes nothing"])
		old = JSON.parse_string(disk)   # the game was killed and opened again
		L_GamePlaylog.PLOG = old
		L_GameNights.resume()
		L_GameNight.fight([Rules.G], went)
		L_GameNight.over("fled")
		L_GameNight.state()
		J.fcall(eq, [old.nights.size(), 2, "the same night, not another"])
		L_GameNights.finish({"over": "home", "loot": 10.0, "dead": went, "taken": [], "hold": {}, "rooms": 5.0})
		e = old.nights[1]
		J.fcall(eq, ["%d %d %s %d %d %d" % [e.g, e.fights.size(), e.out, e.rooms, e.home, e.lost], "1 2 home 5 4 0"])
		J.fcall(eq, [JSON.stringify(e.who[0]), "[\"Crypt Ghoul\",30.0]"])
		J.fcall(ok, [e.gold > 0.0 and not e.has("last"), "what it brought home"])
		J.fcall(eq, [old.runs.size(), 1, "a night is not one of the runs the bot's replay reads"])
		J.fcall(eq, [JSON.parse_string(L_GamePlaylog.plogExport()).nights.size(), 2])
		old.nights.append({"key": "x", "g": 0.0, "out": "fell", "fights": []})
		var page: String = L_UiLedger.playHTML()
		J.fcall(ok, [page.contains("Nights logged") and page.contains("<b>3</b>") and page.contains("1 came home") and page.contains("1 lost") and not page.contains("Nothing logged"), "How I play counts them without a run"])
		for x in ["Nights logged", "1 won", "1 came home", "1 lost", "1 broken off"]:
			J.fcall(ok, [L_UiView.trText(x) != x, x])
		old.nights.pop_back()
		for i in 2:   # begun, left, the save from before it loaded, and the same gate again that day
			S_["night"] = null
			S_["watches"] = 3.0
			L_GameNights.begin(1.0, S_.army.slice(0, 4).map(func(m): return m.uid))
		J.fcall(eq, [old.nights.size(), 4, "each try has its own record"])
		L_GameNight.fight([Rules.G], S_.night.went)
		L_GameNight.over("fled")
		L_GameNight.state()
		J.fcall(eq, ["%d %d" % [old.nights[2].fights.size(), old.nights[3].fights.size()], "0 1", "and the later one goes on"])
		S_["night"] = null
		old.nights.resize(2)
		old["on"] = false
		L_GamePlaylog.PLOG_RUN = null
		S_["watches"] = 3.0
		J.fcall(ok, [L_GameNights.begin(1.0, S_.army.slice(0, 4).map(func(m): return m.uid))])
		J.fcall(eq, [old.nights.size(), 2, "nothing while it is off"])
		L_GameNight.on = false
		L_GameNight.real = false
		L_GameNight.dead = {}
		S_["night"] = null
		L_GamePlaylog.PLOG = was[0]
		L_GamePlaylog.PLOG_RUN = was[1]
		L_GamePlaylog.PLOG_DIRTY = was[2]
		J.store.erase("lotd-log")])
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
	J.fcall(test, ["One night: in the Cathedral the choir walks to what it hears, and raising the dead is heard everywhere", func():
		var s := Cathedral.new()
		s.start(0, 1)
		s.walk(1)
		s.choose(1)
		J.fcall(eq, [s.heard, Cathedral.DOOR, "feet are not heard from the altar"])
		s.light = 10
		J.fcall(eq, [s.reach(), 3, "in the dark you stumble"])
		s.light = 90
		J.fcall(eq, [s.reach(), 2])
		s.bodies = ["Nave Stalker"]
		s.body("burn")
		J.fcall(eq, [s.heard, Cathedral.DOOR, "a burnt body says nothing"])
		s.bodies = ["Nave Stalker"]
		s.body("raise")
		J.fcall(ok, [s.heard == 1 and s.w != Cathedral.DOOR, "a raised one screams"])
		var was: int = s.w
		s.cover()
		J.fcall(ok, [s.heard != 1 and not s.caught and s.w == was, "a candle end turns them"])
		s.at = 2
		s.hold[4] = s.dead[0]
		s.w = 7
		s.near = 0.0
		s._loud(20.0)
		J.fcall(ok, [s.w != 4, "never through a room of yours"])
		s.caught = true
		s.choose(1)
		J.fcall(ok, [not s.caught and s.sung and not s.bars(s.choices.caught[1]).is_empty(), "one song, once"])
		s.at = Cathedral.STAIR + 1
		s.dead = []
		for k in 9:
			s.tick(1.0)
		J.fcall(eq, [s.w, Cathedral.DOOR, "they go home when nothing answers"])
		var t2 := Cathedral.new()
		t2.start(0, 1)
		t2.take_up(s.keep())
		J.fcall(eq, [t2.keep(), s.keep()])])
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
	J.fcall(test, ["One night: at the Throne a friend holds on once, a robe passes once, and the third time you stay on your knees", func():
		var s := Throne.new()
		var found := func():   # the court walks into your room
			s.w = s.at
			s.deaf = 0.0
			s._come()
		s.start(0, 1)
		s.at = 4
		s.done[4] = true
		J.fcall(eq, [s.mark().id, "bram", "the strongest of yours"])
		found.call()
		s.choose(0)
		J.fcall(ok, [not s.caught and s.dead.size() == 4 and s.w == Rules.DOOR])
		found.call()
		J.fcall(ok, [not s.bars(s.choices.caught[0]).is_empty(), "Oda has no strength left"])
		s.choose(3)
		J.fcall(eq, [",".join(s.taken.map(func(m): return m.id)), "bram"])
		J.fcall(ok, [s.find("oda").sulk])
		J.fcall(ok, [s._before_him().any(func(f): return f.get("n") == "Bram"), "he stands before the throne"])
		s.livery = true
		found.call()
		J.fcall(ok, [not s.caught and not s.livery])
		s.cover()
		J.fcall(ok, [s.deaf > 0.0 and not s.can_cover()])
		for n in 3:
			J.fcall(eq, [s.over, ""])
			found.call()
			s.choose(2)
		J.fcall(eq, [s.over, "locked"])
		s = Throne.new()
		s.start(0, 1)
		s.taken = [s.dead.pop_front()]
		s._all_rise()
		J.fcall(eq, [s.dead.size(), 4, "nobody orders them any more"])])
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
			var Sn: Dictionary = L_GameData.S
			L_GameWx.WX_ON = true
			Sn["wxCall"] = {"d": Sn.day, "k": "storm"}
			Sn["bondT"] = {}
			for m in Sn.army:
				m.erase("bond")
			var storms = L_GamePlayer.T_("stormWins")
			was["falls"] = L_GamePlayer.T_("deaths")
			was["fast"] = str(Sn.rec.get("fast"))
			for t in 40:
				if L_GameData.S.mode == "battle":
					for e in L_GameData.S.run.enemies:
						e.hp = minf(e.hp, 1.0)
					L_GameRuns.act("strike")
			J.fcall(eq, [L_GameNight.out.how, "won"])
			L_GameWx.WX_ON = false
			J.fcall(eq, [L_GamePlayer.T_("stormWins"), storms + 1.0, "a fight won in a storm counts at night too"])
			J.fcall(eq, [Sn.bondT.size(), 6, "the four who fought are a room closer to a bond, the others not"])
			L_Inside.state()
			J.fcall(eq, [L_GameData.S.army.size(), was.army])
			Sn.night.r["loot"] = ["rustblade"]   # dropped in that fight
			L_GameNight.cmd({"do": "fight", "foes": [Rules.G], "party": ids, "boss": null})
			L_GameRuns.flee()
			L_Inside.state()
			J.fcall(eq, [str(Sn.night.r.loot), str(["rustblade"]), "the next fight leaves it with you"])
			L_GameNight.cmd({"do": "gone", "id": ids[0]})
			r.dead.pop_front()
			L_GameNight.cmd({"do": "join", "who": {"id": "x0", "n": "The tall one", "k": "Skeleton Guard", "hp": 0.6}})
			L_GameNight.cmd({"do": "keep", "walk": r.keep()})
			if cut:   # the game is closed and opened again
				S_ = L_GameData.S
				S_.player.hp = 50.0
				var how := func(): return str([L_GameData.S.day, L_GameData.S.player.hp, L_GameData.S.army.map(func(m): return [m.uid, m.hp])])
				for m in S_.army:
					m.hp = J.m_ceil(m.maxHp * 0.5)
				var before: String = how.call()
				load_.call(L_Inside.save_text())
				J.fcall(eq, [how.call(), before, "nobody is healed and no day passes"])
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
			J.fcall(eq, [str(S1.rec.get("fast")), a.fast, "a night's few turns are no record for a run"])
			J.fcall(eq, [a.left, -1.0 if a.left is float else -1, "one burnt, one locked up, one raised"])
			J.fcall(eq, [L_GameNights.below(1.0).size(), 1])
			J.fcall(ok, [not S1.army.any(func(m): return J.s(m.nick) == "The tall one"), "it has a name now"])
			J.fcall(ok, [S1.day > a.day or S1.mode == "siege" or S1.mode == "battle", "the day is over"])
		var b: Dictionary = go.call("fell")
		J.fcall(eq, [L_GamePlayer.T_("deaths"), b.falls + 1.0, "it is one of your falls"])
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
	J.fcall(test, ["A night of your own: however far the gate, the one who has never lost does not tire, and only names are counted", func():
		L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(FileAccess.get_file_as_string("res://tests/fixtures/saves/day26.json"))))
		L_Inside._loaded()
		var S_: Dictionary = L_GameData.S
		S_.watches = 1.0
		var map: Dictionary = L_GameMap.mapSt()
		map["st"] = 50.0   # no run gets anywhere any more today
		J.fcall(ok, [not J.t(L_GameMap.mapCan("g1")) and L_GameNights.can(1.0), "the last watch is enough for the way down"])
		J.fcall(ok, [L_GameNights.begin(1.0, L_GameNights.roster(1.0).who.slice(0, 4).map(func(m): return m.uid))])
		J.fcall(eq, [S_.map.pos, "g1"])
		var r := Rules.new()
		r.start(0, 1, L_GameNights.members().who)
		var hp := {}
		for what in ["weak", "strong"]:
			L_GameNight.cmd({"do": "fight", "foes": [], "party": S_.night.went, "boss": r.hunter[what]})
			var e: Dictionary = S_.run.enemies[0]
			hp[what] = e.maxHp
			S_.run["turn"] = L_GameNights.RAGE_AT
			J.fcall(eq, [L_GameData.enrage(e), 1.0])
			S_.run["turn"] = L_GameNights.RAGE_AT + 10.0
			J.fcall(eq, [L_GameData.enrage(e) > 3.0, what == "strong"])
			L_GameNight.over("fled")
		J.fcall(ok, [hp.strong > hp.weak * 3.0])
		r._join("Skeleton Guard")
		r.burn("x0")
		J.fcall(eq, [r.burnt.size(), 1])
		J.fcall(eq, [str([r.given().size(), r.named().size()]), "[1, 0]", "raised and burned in one night: no name, no line in the book"])
		var first: Dictionary = r.dead[0]
		r.burn(first.id)
		J.fcall(eq, [str(r.named()), str([{"n": first.n, "k": first.k}])])
		L_GameNight.on = false
		L_GameNight.real = false
		J.fcall(J.g(h, "fresh"), [5.0])])
	J.fcall(test, ["A night of your own: closing the game halfway changes nothing for you or for those who are away", func():
		var load_ := func(txt):
			L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(txt)))
			L_Inside._loaded()
		load_.call(FileAccess.get_file_as_string("res://tests/fixtures/saves/day26.json"))
		var S_: Dictionary = L_GameData.S
		var a: Dictionary = S_.army[0]
		var b: Dictionary = S_.army[1]
		var c: Dictionary = S_.army[2]
		a["bond"] = {"u": b.uid, "n": b.nick}
		b["bond"] = {"u": a.uid, "n": a.nick}
		a["nights"] = 2.0
		S_["hold"] = {"1": {"chapel": {"m": b, "day": 3.0}}}
		S_["below"] = {"1": [c]}
		S_.army.erase(b)
		S_.army.erase(c)
		L_GameFaithStory.bondsClean()
		J.fcall(ok, [a.has("bond"), "a friend who holds a room is still a friend"])
		J.fcall(ok, [not [b.nick, c.nick].has(L_GameRuns.freeNick())])
		S_.watches = 3.0
		J.fcall(ok, [L_GameNights.begin(1.0, [a.uid])])
		L_Inside.state()
		L_GameNight.cmd({"do": "fight", "foes": [Rules.G], "party": ["u%d" % int(a.uid)], "boss": null})
		L_GameRuns.flee()
		L_Inside.state()
		var health := func(): return [L_GameData.S.player.hp, L_GamePlayer.pMax()]
		var was: Array = health.call()
		var half: String = L_Inside.save_text()
		load_.call(half)
		J.fcall(eq, [str(health.call()), str(was)])
		L_GameNight.cmd({"do": "finish", "over": "home", "loot": 0.0, "dead": ["u%d" % int(a.uid)], "taken": ["u%d" % int(c.uid)], "hold": {"chapel": "u%d" % int(b.uid)}})
		J.fcall(eq, [L_GameNights.holds(1.0).chapel.day, 3.0, "it has held the room since then"])
		var again: Dictionary = L_GamePlayer.normalizeSave(J.json_parse(L_Inside.save_text()))
		var a2: Dictionary = again.army.filter(func(m): return J.eq(m.uid, a.uid))[0]
		J.fcall(ok, [a2.has("bond") and again.hold["1"].chapel.m.has("bond")])
		J.fcall(eq, [a2.nights, 3.0, "nights are counted"])
		J.fcall(eq, [again.below["1"].size(), 1])
		var mid: Dictionary = J.json_parse(half)   # a night whose fight came back damaged is dropped, a lost number is nought
		mid.night.r["enemies"] = 5.0
		J.fcall(eq, [L_GamePlayer.normalizeSave(mid).get("night"), null])
		mid = J.json_parse(half)
		mid.night.r["gold"] = "x"
		J.fcall(eq, [L_GamePlayer.normalizeSave(mid).night.r.gold, 0.0])
		for bad in [{"hold": 4.0, "below": [], "nights": "x", "race": 1.0, "night": {"di": 9.0}}, {"hold": {"1": {"chapel": {"m": 5.0}, "well": null}, "77": {"x": {"m": b}}}, "below": {"1": [null, {"uid": "?"}], "2": 3.0}, "nights": {"1": NAN}, "race": {"1": {"n": 4.0}}}]:
			var g = J.json_parse(L_Inside.save_text())
			g.merge(bad, true)
			g = L_GamePlayer.normalizeSave(g)
			J.fcall(ok, [g.army.size() >= again.army.size() and g.get("night") == null, "a damaged night does not cost the save"])
		L_GameNight.on = false
		L_GameNight.real = false
		J.fcall(J.g(h, "fresh"), [5.0])])
	J.fcall(test, ["One night: he goes round the rooms you hold, and loot you run from stays behind", func():
		var s := Rules.new()
		s.start(0, 1)
		var held := {"id": "u9", "n": "Mott", "k": "Skeleton Guard", "pal": "", "can": "", "wish": "", "does": "dig"}
		for i in range(1, 8):   # wherever you stand, he does not step into the one room that is yours
			for j in s.to[i]:
				if j in [Rules.STAIR, Rules.DOOR]:
					continue
				s.at = i
				s.hold = {j: held}
				J.fcall(ok, [s._homeward() != j])
		s.hold = {}
		s.set_holds({s.what[1]: held})
		J.fcall(ok, [s.roll.has(held), "who held a room counts among those who were there"])
		var w := Throne.new()
		w.start(0, 1)
		w.at = 2
		w.from = 1
		w._do("robes1", {})
		var had: int = w.loot
		w.fought({"how": "fled", "turns": 1, "hp": {}})
		J.fcall(eq, [w.loot, had - 12])])
	J.fcall(test, ["One night: every night can be walked to its door, and always ends", func():
		var rnd := RandomNumberGenerator.new()
		var ends := {}
		for n in 600:
			rnd.seed = n
			var s = [Rules, Warren, Cathedral, Orchard, Throne][n % 5].new()
			s.start(floori(n / 5.0) % 3, n)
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
	J.fcall(test, ["Each gate goes by day first, then by night: a run opens its night, and only the night fells the keeper and opens the next gate", func():
		L_GameModes.newGameMode("normal")
		var S_: Dictionary = L_GameData.S
		J.fcall(ok, [S_.kept.is_empty()])
		S_.player.lvl = 9.0
		S_.watches = 3.0
		J.fcall(ok, [not L_GameNights.open(0.0) and L_GameNights.run_open(0.0), "the first way into the Warren is a run"])
		J.fcall(ok, [J.t(L_GameAbbey.gateLocked(1.0)), "the level alone does not open the Crypt"])
		J.fcall(eq, [L_GamePhasesTown.topGate(), 0.0])
		L_GameRuns.gateCleared({"di": 0.0, "events": []})
		J.fcall(ok, [L_GameNights.can(0.0) and not L_GameNights.kept(0.0) and J.t(L_GameAbbey.gateLocked(1.0)), "a run is not enough"])
		J.fcall(eq, [L_UiPanels.nextObjective().t, "Win the Rat Warren by night."])
		var win := func(di: float, over: String):
			S_.watches = 1.0   # two of the day's runs are behind you
			S_.army = [J.fcall(J.g(h, "mkMinion"), [{"uid": 71.0, "nick": "Mott"}])]
			J.fcall(ok, [L_GameNights.begin(di, [71.0]), "with the last watch"])
			L_GameNights.finish({"over": over, "loot": 0.0, "dead": [], "taken": [], "hold": {}})
		var day: float = S_.day
		win.call(0.0, "home")
		J.fcall(eq, [S_.day, day + 1.0, "the night ends the day"])
		J.fcall(ok, [not L_GameNights.kept(0.0), "to come home is not to win"])
		win.call(0.0, "won")
		J.fcall(ok, [L_GameNights.kept(0.0) and not J.t(L_GameAbbey.gateLocked(1.0))])
		J.fcall(ok, [S_.notices.any(func(n): return J.s(n.m).contains("The way to the Sunken Crypt is open"))])
		J.fcall(eq, [L_GamePhasesTown.topGate(), 1.0])
		S_.watches = 3.0
		J.fcall(ok, [not L_GameNights.open(1.0) and not L_GameNights.can(1.0), "no night in the Crypt before a run"])
		J.fcall(ok, [J.s(L_UiPanels.nextObjective().t).begins_with("Clear the Sunken Crypt")])
		L_GameRuns.startRun(1.0)
		J.fcall(eq, [S_.mode, "battle", "its runs open at once"])
		L_GameRuns.returnTown()
		S_.mode = "town"
		L_GameRuns.gateCleared({"di": 1.0, "events": []})
		J.fcall(ok, [L_GameNights.can(1.0) and not L_GameNights.kept(1.0) and J.t(L_GameAbbey.gateLocked(2.0)), "a run opens the night and nothing else"])
		J.fcall(ok, [not J.t(J.gi(S_.ti.clr, 1.0)), "what asks for a cleared gate waits for the night"])
		J.fcall(ok, [S_.notices.any(func(n): return J.s(n.m) == "The way down into the Sunken Crypt by night is open.")])
		J.fcall(eq, [L_UiPanels.nextObjective().t, "Win the Sunken Crypt by night."])
		win.call(1.0, "won")
		J.fcall(ok, [L_GameNights.kept(1.0) and J.t(J.gi(S_.ti.clr, 1.0)) and not J.t(L_GameAbbey.gateLocked(2.0))])
		S_.abbey["open"] = 1.0
		J.fcall(ok, [L_GameNights.run_open(6.0) and not L_GameNights.open(6.0), "the abbey keeps the same order"])
		L_GameRuns.gateCleared({"di": 6.0, "events": []})
		L_GameAbbey.lastPageCheck()
		J.fcall(ok, [L_GameNights.open(6.0) and not J.t(S_.get("lastPage")), "a run there does not end the story"])
		for i in 6: S_.kept[J.s(float(i))] = 1.0
		J.sk(S_.ti, "clr", {"0": 1.0, "1": 1.0, "2": 1.0, "3": 1.0, "4": 1.0, "5": 1.0})
		J.fcall(eq, [L_UiPanels.nextObjective().t, "Win Vane Abbey by night."])
		J.fcall(ok, [L_UiView.trText("Win Vane Abbey by night.") != "Win Vane Abbey by night."])
		J.sk(S_.ti, "clr", {"5": 1.0})
		J.fcall(ok, [J.t(L_GamePlayer.startNGP()), "New Game+"])
		J.fcall(ok, [L_GameData.S.kept.is_empty(), "every keeper stands again"])
		J.fcall(ok, [J.t(L_GameAbbey.gateLocked(1.0))])
		for t in ["The way down into the Throne of Ash by night is open", "The Sunken Crypt is yours for good", L_UiPanels.FIRST_STEPS[6][2], L_GameGuide.intro_lines()[-1][2],
				"The next gate asks for level 10. Until then, runs in the gates you have won bring levels, gold and bodies", "A gate opens for runs by day at its level, once the keeper before it has fallen by night. Clear it once and you can go down there by night too. Whatever else asks for cleared gates counts those won by night"]:
			J.fcall(ok, [J.s(L_UiView.trText(t)) != t, "no Turkish: " + t])
		L_GameModes.newGameMode("iron")
		L_GameData.S.player.lvl = 9.0
		J.fcall(ok, [not L_GameNights.leads() and not J.t(L_GameAbbey.gateLocked(1.0)) and L_GameNights.run_open(1.0), "Ironman has no nights: runs win its gates"])
		var old = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 9.0}, "ti": {"clr": {"0": 1.0, "1": 1.0}}})
		J.fcall(ok, [old.kept.size() == 2 and old.kept.has("0") and old.kept.has("1"), "an older save keeps the gates it cleared"])
		for had in [{"nights": {"1": 1.0}}, {"below": {"1": [{"uid": 71.0}]}}, {"hold": {"1": {"gate": {"m": {"uid": 71.0}, "day": 1.0}}}}]:   # nights walked under the old order
			L_GameModes.newGameMode("normal")
			L_GameData.S.player.lvl = 9.0
			L_GameData.S.kept["0"] = 1.0
			J.fcall(ok, [not L_GameNights.can(1.0)])
			L_GameData.S.merge(had, true)
			J.fcall(ok, [L_GameNights.can(1.0), "%s keeps its night open" % [had.keys()]])
		J.fcall(J.g(h, "fresh"), [5.0])])
	J.fcall(test, ["A night of your own: gear that does not fit the bag waits in town", func():
		L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(FileAccess.get_file_as_string("res://tests/fixtures/saves/day26.json"))))
		L_Inside._loaded()
		var S_: Dictionary = L_GameData.S
		J.fcall(ok, [L_GameNights.begin(1.0, L_GameNights.roster(1.0).who.slice(0, 2).map(func(m): return m.uid))])
		while S_.inv.size() < L_GameData.bagMax(): L_GameRuns.addItem("0-ta", null)
		J.fcall(eq, [L_GameNights.no_room("home") + L_GameNights.no_room("fell"), ""])
		S_.night.r.loot = ["0-wa"]
		J.fcall(eq, [L_UiView.trText(L_GameNights.no_room("home")), "Çantana sığmayanlar kasabada bekler.", "the night's end page says so"])
		var bag: Array = S_.inv
		S_.night.r.loot = []
		S_.inv = bag.slice(0, bag.size() - 3)
		J.fcall(ok, [L_GameNights.no_room("won") != "" and L_GameNights.no_room("home") == "", "his hoard can be four pieces"])
		S_.inv = bag.slice(0, bag.size() - 4)
		J.fcall(eq, [L_GameNights.no_room("won"), "", "and no more"])
		S_.inv = bag
		S_.night.r.loot = ["0-wa"]
		L_GameNight.cmd({"do": "finish", "over": "home", "loot": 0.0, "dead": [], "taken": []})
		J.fcall(eq, [str(L_GameData.S.behind[0]), str({"id": "0-wa"})])
		J.fcall(J.g(h, "fresh"), [5.0])])
	J.fcall(test, ["A refused press says why at its button: a full bag keeps gear on, names its weakest piece to throw away, and a gate's night is shut until a run by day", func():
		J.fcall(J.g(h, "fresh"), [5.0])
		var S_: Dictionary = L_GameData.S
		var m := {"uid": 900.0, "nick": "Yarrow", "name": "Warren Bandit", "kind": "Warren Bandit", "role": "striker", "rankI": 0.0, "lvl": 1.0, "xp": 0.0, "hp": 5.0, "maxHp": 5.0, "atk": 1.0, "armed": true,
			"eq": {"weapon": {"u": 901.0, "id": "0-wa"}, "armor": null, "relic": null}}
		S_.army = [m]
		S_.inv = [{"u": 950.0, "id": "2-tb"}, {"u": 951.0, "id": "0-ta", "lk": 1.0}, {"u": 952.0, "id": "0-ta"}]
		J.fcall(eq, [L_UiScreens.bagFullHTML(m, true), "", "room left: nothing to say"])
		while S_.inv.size() < L_GameData.bagMax(): S_.inv.append({"u": 1000.0 + S_.inv.size(), "id": "1-aa"})
		J.fcall(eq, [L_Screens.bag_worst().u, 952.0, "the weakest is not a locked one"])
		J.fcall(ok, [L_UiScreens.bagFullHTML(m, true).contains("data-k=\"952\"")])
		L_Inside.press("take", "900|weapon")
		J.fcall(eq, [JSON.stringify(L_Inside.state().get("say")), JSON.stringify({"m": "Your bag is full. Make room first.", "c": "bad", "here": true})])
		J.fcall(eq, [JSON.stringify(S_.notices.filter(func(n): return J.s(n.m).contains("bag"))), "[]", "and piles up no notices"])
		L_Inside.press("discard", "952")
		L_Inside.press("discard", "952")
		L_Inside.press("take", "900|weapon")
		J.fcall(ok, [m.eq.weapon == null and not L_Inside.state().has("say"), "with room made it comes off"])
		L_GameModes.newGameMode("normal")
		L_Screens.gate_panel(0)
		J.fcall(eq, [L_Screens._lists.gpan.night.a, "nightshut"])
		L_GameData.S["ti"] = {"clrN0": 1.0}
		L_Screens.gate_panel(0)
		J.fcall(eq, [L_Screens._lists.gpan.night.a, "nightpick"])
		J.fcall(J.g(h, "fresh"), [5.0])])
	LT_GameTests.test("At night the body the page names is the one that is taken (R117), and every shape can lie down and get up", func():
		var G = LT_GameTests
		var place = load("res://scripts/night_place.gd").new()
		var room := Node3D.new()
		var folk := []
		for k in ["Stone Gargoyle", "Nave Stalker", "Stone Gargoyle", "Tunnel Rat"]:
			folk.append(place._body({"kind": k, "key": k, "role": "striker", "mat": ["stone", "#8b857a"] if k == "Stone Gargoyle" else ["flesh", "#6a6458"]}, true, Vector3.ZERO, 0.0, room))
		place._dress = [room]
		place._folk = [folk.duplicate()]
		place._lying = [[]]
		place.change(0, "fallen", 1)
		G.ok(place._folk[0].size() == 1 and place._folk[0][0] == folk[0], "the first still stands")
		place.change(0, "fallen")
		G.eq(place.lying(0, "Nave Stalker"), folk[1], "by its kind, wherever it lies")
		G.eq(place.lying(0, "Crypt Ghoul"), null, "nobody else goes for it")
		place.change(0, "fallen")
		place.taken(0, "Stone Gargoyle")
		G.eq(place._lying[0].size(), 2, "and one at a time")
		for m in folk:
			if m.is_queued_for_deletion():
				continue
			m.lie("fall_front")   # the clip of another rig
			G.ok(m.get_up(1.0), m.get_meta("kind") + " gets up")
		room.free()
		place.free()
	)
	LT_GameTests.test("Gate supplies you press: the rats, the bolt and the ink, in every gate, and when they must wait", func():
		var G = LT_GameTests
		for g in 7:
			var s = _in(g, ["rats", "bolt", "ink"])
			s.near = 1.0
			s.use_now("rats")
			G.ok(s.w == s.DOOR and s.near == 1.0 and not s.pack.has("rats"), "gate %d: he goes back to his own door" % g)
			s.pack["rats"] = 1
			G.ok(not s.can_use("rats") and s.use_now("rats").is_empty() and s.pack.has("rats"), "gate %d: not when he is there already" % g)
			if g in [0, 3, 6]:
				s.set("heard" if g == 3 else "known", 1)
				G.ok(s.can_use("rats"), "gate %d: but when he is about to come" % g)
			s.pack.erase("rats")
			s.w = 3
			s.light = 9
			G.ok(not s.can_use("bolt") and s.use_now("bolt").is_empty() and s.pack.has("bolt"), "too dark for the bolt")
			s.light = 50
			s.use_now("bolt")
			G.ok(s.w == s.DOOR and s.near == -2.0 and s.light == 40 and s.fixes.has(["rest"]) and not s.pack.has("bolt"), "the bolt")
			s.use_now("ink")
			_same([s.scene(), s.pack.size()], [s.what[1], 0], "the room asks again")
		var b = _in(1, ["rats", "bolt", "ink"], "vesh")
		var all := func() -> Array: return ["rats", "bolt", "ink", "vesh"].filter(func(k): return b.can_use(k))
		_same(all.call().size(), 4)
		b.bodies = ["Crypt Ghoul"]
		_same(all.call(), [], "not over a body")
		b.bodies = []
		b.caught = true
		_same(all.call(), [], "not with him before you")
		b.caught = false
		b.fight = {"what": "post"}
		_same(all.call(), [], "not in a fight")
		b.fight = {}
		for i in [b.STAIR, b.DOOR]:
			b.at = i
			b.done[i] = true
			_same(all.call(), [], "not at either door")
		b.at = 1
		b.done.erase(1)
		_same(all.call(), [], "not before the room's own scene")
		b.done[1] = true
		for f in ["hold", "left", "fell", "robbed"]:
			b.get(f)[1] = {} if f == "hold" else []
			G.ok(not b.can_use("ink"), "the ink waits: " + f)
			b.get(f).erase(1)
		for k in Rules.SET:
			b.what[1] = k
			G.ok(not b.can_use("ink"), "its look has changed: " + k)
		b.what[1] = "post"
		b.what.append("side_tear")
		b.to[9] = [1]
		b.at = 9
		b.done[9] = true
		G.ok(not b.can_use("ink") and b.can_use("bolt"), "nor in a side room")
		var a = _in(6, ["rats"], "vesh")
		a.faces = []
		G.ok(not a.can_use("rats") and not a.can_use("vesh"), "the Hunger without a face does not walk")
	)
	LT_GameTests.test("Gate supplies that work by themselves: pitch, candle, graft and writ, and when they are kept", func():
		var G = LT_GameTests
		var s = _in(1, ["pitch", "shrive", "graft", "writ"])
		s.light = 10
		s.bodies = ["Crypt Ghoul", "Crypt Ghoul", "Crypt Ghoul"]
		s.body("leave")
		G.ok(s.pack.has("pitch"), "nothing burnt")
		s.body("burn")
		_same(s.light, 50)
		s.body("burn")
		_same(s.light, 50 + Rules.BURN_BODY, "the first one only")
		s._join("Crypt Ghoul")
		G.ok(s.pack.has("graft") and not s.dead[-1].has("does"), "all four are here: the graft is kept")
		s.burn("x0")
		G.ok(s.pack.has("shrive"), "nobody was its friend: the candle is kept")
		s.find("oda")["sulk"] = true
		s.burn("bram")
		G.ok(s.pack.has("shrive"), "nor for one who was lost to you already")
		s.burn("lorn")
		G.ok(not s.pack.has("shrive") and not s.find("wick").get("sulk", false), "Wick still helps")
		s._join("Crypt Ghoul")
		_same([s.dead[-1].does, s.dead[-1].can, s.pack.has("graft")], ["speak", "Knows the old passwords", false])
		var n: int = s.dead.size()
		var flee := func(what: String) -> void:
			s.at = 1
			s.from = 0
			s.fight = {"foes": [Rules.G], "boss": null, "what": what, "at": 1, "grab": 5}
			s.loot = 9
			s.fought({"how": "fled", "turns": 1, "hp": {}})
		flee.call("hunter")
		G.ok(s.pack.has("writ") and s.dead.size() == n - 1, "not from the hunter")
		flee.call("post")
		G.ok(not s.pack.has("writ") and s.dead.size() == n - 1 and s.loot == 4, "nobody is taken; what you grabbed stays")
		s.pack["writ"] = 1
		s.dead = []
		flee.call("post")
		G.ok(s.pack.has("writ"), "alone, there is nobody to keep")
	)
	LT_GameTests.test("Who holds a room since before tonight has something for you, once a night, in every gate", func():
		var G = LT_GameTests
		var got := [func(s): return s.water == 1 and s.rise == 0.0, func(s): return s.light == 70, func(s): return s.cool == 5, func(s): return s.heard == s.DOOR and s.deaf == 6.0,
			func(s): return s.shears == 2, func(s): return s.livery, func(s): return s.wrote.is_empty() and s.known == s.DOOR]
		for g in 7:
			var s = GATES[g].new()
			s.start(0, 1)
			s.set_holds({s.what[1]: {"id": "u9", "n": "Mott", "k": "Crypt Ghoul", "pal": ""}, s.what[3]: {"id": "u8", "n": "Yarrow", "k": "Crypt Ghoul", "pal": ""}}, s.what[1])
			s.light = 50
			if g == 0:
				s.water = 2
				s.rise = 3.0
			if g == 6:
				s.wrote = {2: true}
			G.ok(s.can_ask(), "gate %d" % g)
			var out: Array = s.ask()
			G.ok(got[g].call(s) and out[0][0].contains("{n}") and out[0][1].n == "Mott", "gate %d gives" % g)
			s.at = 3
			G.ok(not s.can_ask() and s.ask().is_empty(), "once a night, whoever you ask")
			s.asked = false
			if g in [3, 4]:
				G.ok(s.can_ask())
			s.caught = true
			G.ok(not s.can_ask())
			s.caught = false
			if g == 1:
				s.light = 100
				G.ok(not s.can_ask(), "a full lantern takes no lamp")
				s.light = 50
				s.relieve()
				s.post("u8")
				G.ok(s.hold.has(3) and not s.can_ask(), "one posted tonight has nothing yet")
	)
	LT_GameTests.test("Morrow, Ulm, the Choir and the Profane each give the night one rule", func():
		var G = LT_GameTests
		var s = _in(1, [], "hon")
		s.bodies = ["Crypt Ghoul", "Crypt Ghoul"]
		s.body("burn")
		_same(s.fixes, [], "nobody is cracked")
		s.find("oda")["crack"] = true
		s.find("wick")["crack"] = true
		s.body("burn")
		_same(s.fixes, [["mend", "oda", 1.0]])
		G.ok(not s.find("oda").has("crack") and s.find("wick").crack, "the first in line")
		s = _in(1, [], "ulm")
		s.bodies = ["Crypt Ghoul"]
		s.body("leave")
		G.ok(not s.left.has(1) and s.fixes == [["rest", 0.1]], "it stays down, and everyone heals")
		s.done.erase(1)
		s.choose(2)
		G.ok(s.left.has(1), "those you slipped past are still there")
		s = _in(1, [], "dis")
		s.light = 30
		s._join("Crypt Ghoul")
		_same([s.burn_light(s.find("oda")), s.burn_light(s.find("x0"))], [70, Rules.BURN])
		s.burn("x0")
		_same(s.light, 30 + Rules.BURN, "raised and burnt is no endless light")
		s.burn("oda")
		_same(s.light, 100)
		s.light = 30
		var later = Rules.new()
		later.start(0, 1)
		later.take_up(s.keep())
		_same([s.burn_light(s.find("wick")), later.burn_light(later.find("wick"))], [Rules.BURN, Rules.BURN], "once a night, after a load too")
		s.burn("wick")
		_same(s.light, 30 + Rules.BURN, "the second of your own burns like any other")
		s = _in(1, [], "choir")
		var below := {"id": "u7", "n": "Mott", "k": "Crypt Ghoul", "pal": "", "does": "dig"}
		s.taken = [below]
		s.roll.append(below)
		s.find("bram")["pal"] = ""
		var dig: Dictionary = s.choices.graves[1]
		s.burn("oda")
		_same(s.able("does", "dig").get("id"), "oda", "her voice digs")
		G.ok(s.bars(dig).is_empty() and s.label(dig)[1].n == "Oda", "and the choice is open")
		G.ok(s.able("want", "nothing").is_empty())
		s._drag(s.find("wick"))
		G.ok(not s.able("does", "hear").is_empty() and s.sees_hunter(), "one led off tonight too")
		s.roll.erase(s.able("does", "dig"))
		G.ok(s.able("does", "dig").is_empty(), "but not one the cells have held since before")
		s.god = ""
		G.ok(s.able("does", "hear").is_empty())
	)
	LT_GameTests.test("Vesh holds the hunter where he stands, in every gate, and nothing cuts it short", func():
		var G = LT_GameTests
		for g in 7:
			var free := 0
			for god in ["", "vesh"]:
				var s = _in(g, [], god)
				if g == 3:   # the choir stands and listens: the next sound moves it
					s.heard = s.w
				if g == 6:
					s.wrote[1] = true
				if god == "vesh":
					G.ok(s.can_use("vesh"))
					s.use_now("vesh")
					G.ok(s.prayed and not s.can_use("vesh"), "once")
				var was: int = s.w
				s.tick(0.5)
				if g == 3:
					s.heard = 1
				var n := 0
				while s.w == was and n < 30:
					s.tick(1.0)
					n += 1
				if god == "":
					free = n
				else:
					G.ok(n >= free + 4, "gate %d: %d steps, and %d with Vesh" % [g, free, n])
			var c = _in(g, ["rats"], "vesh")
			c.use_now("vesh")
			c.use_now("rats")
			_same(c.near, -8.0, "the rats do not wake him")
		var t = _in(5, [], "vesh")
		t.use_now("vesh")
		t._do("gallery0", {})
		_same(t.near, -8.0, "nor the portraits of the Throne")
		var k = _in(1, [], "vesh")
		k.use_now("vesh")
		k.cover()
		_same(k.near, -8.0, "nor a cloth over the lantern")
	)
	LT_GameTests.test("A night taken up again: who was raised or burnt is not there, who let you by stands, and an old one opens", func():
		var G = LT_GameTests
		var s = _in(1, ["ink"], "hon")
		s.prayed = true
		s.asked = true
		s.at = 3
		s.fight = {"foes": [Rules.G, Rules.L, Rules.G], "boss": null, "what": "vault", "at": 3}
		s.fought({"how": "won", "turns": 1, "hp": {}})
		s.body("raise")
		s.body("burn")
		_same(s.fell, {3: ["Skeleton Guard", "Crypt Legionnaire"]})
		s.caught = false
		s.fight = {"foes": [Rules.G], "boss": null, "what": "race", "at": 1}
		s.at = 1
		s.fought({"how": "won", "turns": 1, "hp": {}})
		s.bodies = ["Skeleton Guard"]
		s.body("burn")
		G.ok(not s.fell.has(1), "the rival's dead are not the room's")
		var back = Rules.new()
		back.start(0, 1)
		back.take_up(s.keep())
		_same(back.keep(), s.keep())
		_same([back.god, back.prayed, back.asked], ["hon", true, true])
		var show := func(r) -> Array:   # [standing in 1, lying in 1, lying in 3]
			var night = load("res://scripts/night.gd").new(null, 1, 1)
			var place = load("res://scripts/night_crypt.gd").new()
			place.lay(r.what)
			for i in 9:
				var room := Node3D.new()
				place.add_child(room)
				place._dress.append(room)
				place._folk.append([])
				place._lying.append([])
				for k in {1: ["Skeleton Guard", "Skeleton Guard"], 3: ["Skeleton Guard", "Crypt Legionnaire", "Skeleton Guard"]}.get(i, []):
					place._folk[i].append(place._body({"kind": k, "key": k, "role": "striker", "mat": ["bone", "#cfc4a8"]}, true, Vector3.ZERO, 0.0, room))
			night.rules = r
			night.place = place
			night._lie_down()
			var out := [place._folk[1].size(), place._lying[1].size(), place._lying[3].map(func(m): return m.get_meta("kind"))]
			if r.risen.has(3) and not r.fell.has(3):
				_same(place._folk[3].map(func(m): return m.get_meta("kind")), r.risen[3], "it stands")
			place.free()
			night.free()
			return out
		_same(show.call(back), [2, 0, ["Skeleton Guard"]], "one raised, one burnt, and the guards you talked to")
		var up = Rules.new()   # one is burnt, one left: it stands up, you run, and come again
		up.start(0, 1)
		up.at = 3
		up.fell = {3: ["Skeleton Guard"]}
		up.left = {3: ["Crypt Legionnaire"]}
		up.done[3] = true
		up.at = 1
		up.done[1] = true
		up.light = 90
		up.walk(3)
		up.fought({"how": "fled", "turns": 1, "hp": {}})
		_same([up.at, up.left, up.fell], [1, {3: ["Crypt Legionnaire"]}, {}])
		var again = Rules.new()
		again.start(0, 1)
		again.take_up(up.keep())
		_same(show.call(again), [2, 0, []], "it does not lie there")
		again.caught = false
		again.walk(3)
		again.fought({"how": "won", "turns": 1, "hp": {}})
		_same(show.call(again), [2, 0, ["Crypt Legionnaire"]], "and when you beat it, it alone does")
		var o: Dictionary = str_to_var(s.keep())
		for k in ["god", "prayed", "asked", "fell", "risen", "theirs"]:
			o.erase(k)
		o.done = {1: true, 3: true}
		var old = Rules.new()
		old.start(0, 1)
		old.take_up(var_to_str(o))
		_same([old.god, old.prayed, old.asked], ["", false, false])
		_same(show.call(old), [0, 2, ["Skeleton Guard", "Crypt Legionnaire", "Skeleton Guard"]], "as it always did")
	)
