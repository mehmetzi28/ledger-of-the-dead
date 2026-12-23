extends SceneTree
# B7: how many presses a normal day takes, and how many of them have a key. The same day is played from a save on any
# version of the game: close the dawn, fill the belt (three short of each potion every morning), send an expedition
# with a squad where there is a commander, then the default gate again and again until the candles are out, raising
# every body the army and the Reserve can hold, and rest (a siege is fought).
#   godot --headless --path godot -s res://dev/presses.gd -- --save=res://tests/fixtures/saves/day101.json [--days=2] [--list]
const TOWN_KEYS := ["tab", "dawnx", "raid", "enter", "rest", "siegego", "raise", "raiseres", "raisebest", "descend", "town", "retry"]   # main.gd _page_key

var br
var st: Dictionary
var b7 := false   # this version has the pages' keys
var n := {}   # part of the day -> [presses, of them by key]
var list := []
var sent := []   # how many marched each time


func press(part: String, a: String, k = null, keyed := false) -> void:
	var c := {"cmd": "press", "a": a}
	if k != null: c["k"] = k
	var r = J.mcall(br, "handle", [c])
	st = r.state
	if not n.has(part): n[part] = [0, 0]
	n[part][0] += 1
	if keyed or (b7 and a in TOWN_KEYS): n[part][1] += 1
	list.append("%s: %s %s -> %s, watches %s, day %s" % [part, a, k, st.mode, st.get("watches"), st.day])


func walk(x, out: Array) -> void:
	if x is Array:
		for y in x: walk(y, out)
	elif x is Dictionary:
		if x.get("a") is String and x.get("on", true) != false: out.append(x)
		for k in x: walk(x[k], out)


func offered(a: String) -> Array:   # what the page offers of this kind of press, as [k, whether it is picked]
	var out := []
	walk([st.get("page", []), st.get("screens", {}), st.get("buttons", [])], out)
	return out.filter(func(x): return str(x.a) == a)


func go(part: String, page: String) -> void:   # to a page by the tabs, as few presses as it takes
	if str(st.get("tab", "")) == page: return
	for h in L_UiScreens.HOMES:
		if not J.to_array(L_UiScreens.homeSubs(h)).any(func(x): return str(x[0]) == page): continue
		if not st.screens.homes.tabs.any(func(t): return str(t.get("k")) == str(h.id) and t.get("sel", false)): press(part, "tab", str(h.id))
		if str(st.tab) != page: press(part, "tab", page)
		return


func belt() -> void:
	for k in L_GameSkillsMarket.POTIONS.keys():
		J.sk(J.g(L_GameData.S, "belt"), k, maxf(J.n(L_GameBrew.beltMax()) - 3.0, 0.0))
	go("belt", "market")
	for i in 20:
		var o := offered("buypot")
		if o.is_empty(): return
		var m := o.filter(func(x): return str(x.k).ends_with("|max"))
		press("belt", "buypot", o[0].k if m.is_empty() else m[0].k)


func expedition() -> void:   # a commander and one Reserve body of each role it lacks (what B7 fills in by itself)
	var pool := J.to_array(L_GameSkillsMarket.raidPool()).filter(func(m): return not J.t(L_GameSkillsMarket.inOrder(m)))
	var leads := pool.filter(func(m): return J.t(L_GameSkillsMarket.isCommander(m)))
	if leads.is_empty(): return
	go("expedition", "war")
	var free := pool.filter(func(m): return not J.eq(m, leads[0]) and J.t(L_GamePhasesTown.inReserve(m)))
	for roles in [["vanguard"], ["striker", "reaper"], ["mender"]]:
		var m := free.filter(func(x): return J.s(J.g(x, "role")) in roles)
		if b7 or J.s(J.g(leads[0], "role")) in roles or m.is_empty(): continue
		press("expedition", "rsq", J.g(m[0], "uid"))
	if offered("raid").is_empty() and not offered("rtgt").is_empty(): press("expedition", "rtgt", offered("rtgt")[0].k)
	if not offered("raid").is_empty(): press("expedition", "raid", offered("raid")[0].get("k"))
	sent += J.to_array(L_GameSkillsMarket.raidOrders()).map(func(r): return J.to_array(L_GameSkillsMarket.orderSquad(r)).size())


func fight() -> void:
	for turn in 80:
		if str(st.mode) != "battle": return
		var tiles := []
		for g in st.cmdbar.groups:
			for t in g.tiles:
				if t.on and not (str(t.g) in ["flee", "guard", "ward", "sgn"]) and g.g in ["act", "sk", "ma"]: tiles.append(t)
		var hurt: bool = J.n(J.g(J.g(L_GameData.S, "player"), "hp")) < 0.4 * J.n(L_GamePlayer.pMax())
		var pick = null
		for g in st.cmdbar.groups:
			for t in g.tiles:
				if hurt and g.g == "pot" and t.on and str(t.k) == "hp": pick = t
		if pick == null:   # the dearest skill that is ready, else a strike
			for t in tiles:
				if pick == null or J.n(t.cost) > J.n(pick.cost): pick = t
		press("fight", str(pick.a), pick.k, str(pick.get("key", "")) != "")


func after() -> void:   # raise what can be raised, then on or home
	for i in 30:
		if str(st.mode) != "raise": return
		if not offered("raisebest").is_empty(): press("raising", "raisebest", offered("raisebest")[0].get("k")); continue
		if not offered("raise").is_empty(): press("raising", "raise", offered("raise")[0].get("k")); continue
		if not offered("raiseres").is_empty(): press("raising", "raiseres", offered("raiseres")[0].get("k")); continue
		break
	for a in ["door", "descend", "town"]:
		if not offered(a).is_empty(): return press("on and home", a, offered(a)[0].get("k"), a == "door")


func _init() -> void:
	L_Order.run_all()
	br = J.get_global("__bridge")
	var o := {}
	for a in OS.get_cmdline_user_args(): o[a.trim_prefix("--").get_slice("=", 0)] = a.get_slice("=", 1) if "=" in a else "1"
	b7 = "squad_now" in (load("res://game/screens.gd") as Script).get_script_method_list().map(func(m): return m.name)
	J.mcall(br, "handle", [{"cmd": "native", "v": true}])
	J.mcall(br, "handle", [{"cmd": "seed", "n": 7.0}])
	st = J.mcall(br, "handle", [{"cmd": "load_json", "save": J.json_parse(FileAccess.get_file_as_string(str(o.get("save"))))}]).state
	for d in int(o.get("days", "2")):
		if (st.screens.has("dawn") or st.screens.has("dnboard")) and not b7: press("dawn", "dawnx")
		belt()
		expedition()
		var day := int(st.day)
		for i in 80:   # the last candle brings the night by itself, and a siege with it
			var m := str(st.mode)
			if m == "town":
				if int(st.day) != day: break
				go("gates", "gates")
				if int(st.watches) > 0 and not offered("enter").is_empty(): press("gates", "enter", offered("enter")[0].k)
				else: press("rest", "rest")
			elif m == "siege": press("rest", "siegego")
			elif m == "battle": fight()
			elif m == "raise": after()
			else: press("on and home", "town")
	var all := [0, 0]
	for p in n:
		print("%-12s %3d presses, %3d by key" % [p, n[p][0], n[p][1]])
		all = [all[0] + n[p][0], all[1] + n[p][1]]
	print("PRESSES %s day %d: %d, %d by key" % [str(o.get("save")).get_file(), int(st.day), all[0], all[1]])
	print("marched: ", sent)
	if o.has("list"): print("\n".join(list))
	quit()
