extends SceneTree
# A first game played by somebody who does what the guide says and nothing cleverer (game/game_guide.gd): it presses
# what the card rings, or "Got it", and otherwise the plain thing. For the first hour: does each step lead to the next,
# what opens on which day, how often does a newcomer fall, does the guide ever leave them stuck?
#   godot --headless --path godot -s res://dev/newplayer.gd -- '{"n":20,"days":8,"seed":1,"trace":1,"plain":1}'
# "plain": never ward (a newcomer who only clicks what is ringed, else the strongest blow). "trace" prints every card.
const Walker := preload("res://dev/night_walker.gd")
var br
var st: Dictionary
var opts: Dictionary
var falls := {}
var card_n := {}
var stuck := []


func press(a: String, k = null) -> bool:
	var c := {"cmd": "press", "a": a}
	if k != null: c["k"] = k
	var r = J.mcall(br, "handle", [c])
	if not r.ok:
		printerr("NEWPLAYER BAD %s:%s %s" % [a, k, r.get("error")])
	st = r.get("state", st)
	return r.ok


func walk(n, out: Array) -> void:
	if n is Array:
		for x in n: walk(x, out)
	elif n is Dictionary:
		if n.get("a") is String and n.get("on", true) != false and n.get("t") != "in":
			out.append(n.a + ":" + ("" if n.get("k") == null else str(n.k)))
		for k in n:
			if k != "a": walk(n[k], out)


## The first button the card rings that is on the page, as the client looks for it.
func ringed(c: Dictionary) -> String:
	var all := []
	for k in st:
		if k != "music" and k != "guide": walk(st[k], all)
	for s in ["strength", "constitution", "intelligence", "will"]:
		if J.n(L_GameData.S.player.pts) > 0.0: all.append("alloc:" + s)
	if st.get("tab") == "gates":   # the arches and the bag's tiles: the client draws them and gives them their presses
		for i in 7: all.append("gpick:%d" % i)
	if st.get("tab") == "gear":
		for it in L_GameData.S.inv: all.append("mkpick:gear|b:" + J.s(it.u))
	for p in c.get("point", []):
		for b in all:
			if b == p or (str(p).ends_with(":*") and b.begins_with(str(p).trim_suffix("*"))): return b
	return ""


func go_press(b: String) -> void:
	var i := b.find(":")
	press(b.left(i), b.substr(i + 1) if b.substr(i + 1) != "" else null)


func blow() -> void:
	var S = L_GameData.S
	var foes: Array = S.run.enemies.filter(func(e): return e.hp > 0.0)
	if not opts.has("plain") and J.t(S.player.get("shield")) == false and foes.any(func(e): return J.t(e.get("charge"))) and J.n(S.player.mana) >= 6.0:
		press("act", "ward")
	elif J.n(S.player.hp) < J.n(st.hero.max) * 0.4 and J.n(S.belt.hp) > 0.0:
		press("act", "pot:hp")
	elif J.t(J.gi(S.player.skills, "spear")) and J.n(S.player.mana) >= 10.0 and not J.t(J.gi(S.player.get("cd"), "spear")) and opts.get("last") != S.run.turn:
		opts["last"] = S.run.turn
		press("act", "sk:spear")
	elif J.n(S.player.mana) >= J.n(L_GameFaithStory.siphonCost()):
		press("act", "siphon")
	else:
		press("act", "strike")


func _init() -> void:
	opts = JSON.parse_string(OS.get_cmdline_user_args()[0]) if OS.get_cmdline_user_args().size() else {}
	L_Order.run_all()
	br = J.get_global("__bridge")
	var opened := {}
	var ends := []
	for i in int(opts.get("n", 10)):
		var sd := int(opts.get("seed", 1)) + i
		J.mcall(br, "handle", [{"cmd": "seed", "n": float(sd)}])
		var r = J.mcall(br, "handle", [{"cmd": "new_game"}])
		st = r.state
		ends.append(play(sd, int(opts.get("days", 8)), opened))
	for k in opened: print("OPENED %-7s days %s" % [k, opened[k]])
	print("FALLS by gate and room, over %d games: %s" % [ends.size(), falls])
	print("STEPS done at the end: %s" % str(ends.map(func(e): return e.steps)))
	print("FIRST WARREN RUN won without a fall: %d of %d; Warren won by night on day: %s" % [ends.filter(func(e): return e.clean).size(), ends.size(), ends.map(func(e): return e.night)])
	if not stuck.is_empty(): print("STUCK ", stuck)
	print("NEWPLAYER %s" % ("OK" if stuck.is_empty() else "STUCK"))
	J.release()
	quit(0 if stuck.is_empty() else 1)


func play(sd: int, days: int, opened: Dictionary) -> Dictionary:
	var o := {"clean": false, "night": -1, "steps": 0}
	var fell := false
	var book := {}
	var last := ""
	var same := 0
	var tried := 0
	for n in 4000:
		var S = L_GameData.S
		if J.n(S.day) > days: break
		var c: Dictionary = st.get("guide", {}).get("card", {}) if st.get("guide") is Dictionary else {}
		var id := str(c.get("kind", "")) + ":" + str(c.get("id", ""))
		if id != last:
			if opts.has("trace") and c.has("t"): print("  s%d d%d w%d lv%d %-7s %-10s %s | %s" % [sd, S.day, S.watches, S.player.lvl, S.mode, c.get("id", "intro"), c.t, ringed(c)])
			last = id
			same = 0
		same += 1
		if S.mode == "town" and same > 60 and not c.is_empty():
			stuck.append([sd, "day %d" % S.day, id, ringed(c)])
			break
		if S.get("slow") is Dictionary:
			for k in S.slow:
				var l: Array = opened.get_or_add(k, [])
				while l.size() < sd - int(opts.get("seed", 1)): l.append(0)
				if l.size() == sd - int(opts.get("seed", 1)): l.append(int(S.slow[k]))
		var won: bool = S.get("ti") is Dictionary and S.ti.get("clr") is Dictionary and S.ti.clr.has("0")
		if won and not fell: o.clean = true
		if o.night < 0 and S.get("kept") is Dictionary and S.kept.has("0"): o.night = int(S.kept["0"])
		match str(S.mode):
			"battle":
				var b := ringed(c)
				if (b.begins_with("act:") and b != "act:ward") or b.begins_with("cmd:"): go_press(b)
				else:
					if c.get("kind") == "tip" and b == "": press("tip", c.id)
					blow()
			"raise":
				var b2 := ringed(c)
				if b2.begins_with("raise") or b2 == "door:rest": go_press(b2)
				elif c.get("kind") == "tip" and b2 == "": press("tip", c.id)
				else:
					var opt := []
					walk(st, opt)
					var ra := opt.filter(func(x): return x.begins_with("raise:"))
					var ev := opt.filter(func(x): return x.begins_with("event:"))
					var doors: Array = J.iter(S.run.get("doors")).map(func(x): return "door:" + str(J.g(x, "t") if x is Dictionary else x))
					if not ra.is_empty(): go_press(ra[0])
					elif not doors.is_empty():
						go_press("door:rest" if doors.has("door:rest") and minf(J.n(S.player.hp) / J.n(st.hero.max), J.n(S.player.mana) / J.n(L_GamePlayer.pMana())) < 0.6 else doors[0])
					elif not ev.is_empty() and doors.is_empty(): go_press(ev.back())
					else: press("town")
			"defeat":
				var g := "%s.%d" % [S.run.get("di"), int(J.n(S.run.room)) + 1]
				falls[g] = falls.get(g, 0) + 1
				if not won: fell = true
				tried += 1
				if tried % 3 != 0 and J.t(L_GameRuns.canRetry()): press("retry")
				else: press("town")
			_:
				town(c, book)
	o.steps = int(L_UiPanels.stepsDone())
	return o


func town(c: Dictionary, book: Dictionary) -> void:
	var S = L_GameData.S
	if c.get("kind") == "intro":
		press("gintro", "on")
		return
	if J.n(S.player.pts) > 0.0:
		press("alloc", "constitution")
		return
	for it in S.inv.duplicate():   # what fits an empty slot is put on, as the card asks
		var d = J.gi(L_GameData.ITEM, it.id)
		if S.equip.has(J.s(J.g(d, "slot"))) and S.equip[J.s(J.g(d, "slot"))] == null: press("equip", J.s(it.u))
	var b := ringed(c)
	if c.get("id") == "ready" and b != "":
		go_press(b)
		return
	if c.get("kind") == "tip":
		if b.begins_with("tab:") and st.get("tab") != b.substr(4): go_press(b)
		if b != "" and not b.begins_with("tab:") and not b.begins_with("nightpick") : go_press(b)
		press("tip", c.id)
		return
	if b.begins_with("nightpick:"):
		night(float(b.substr(10)), book)
	elif b != "":
		if J.n(S.watches) <= 0.0: press("rest")
		else: go_press(b)
	else:   # nothing to ring: the day's plain things
		if J.n(S.player.sp) > 0.0:
			for k in ["spear", "armor", "mastery"]:
				press("learn", k)
				if J.n(L_GameData.S.player.sp) <= 0.0: break
		if J.n(S.watches) <= 0.0: press("rest")
		else:
			press("rest")


func night(g: float, book: Dictionary) -> void:
	var w = Walker.new("fair", book, blow)
	var who: Array = L_GameNights.roster(g).who.slice(0, 4).map(func(m): return m.uid)
	var o: Dictionary = w.night(g, who) if not who.is_empty() else {}
	if opts.has("trace"): print("  night in gate %d with %d: %s" % [g, who.size(), {"over": o.get("over"), "lost": o.get("lost"), "steps": o.get("steps")}])
	if o.is_empty(): press("rest")
	press("tab", "gates")
