extends SceneTree
# Random presses straight on the rules (no client): every button and choice the page, the rail and the fight bar
# offer, from a save, checking each answer. Much faster than --hunt, so it reaches far more states.
#   godot --headless --path godot -s res://dev/fuzz.gd -- --save=res://tests/fixtures/saves/day101.json --n=3000 --seed=1 [--lang=tr] [--rt=25] [--turns]
# Fails (exit 1) and prints "FUZZ BAD" on: a press the rules threw on, broken words in what is shown (undefined, NaN,
# [object...), a number in the save that is not finite, a broken invariant of the tests (game_tests.gd invariants), and a save that changes when it is written
# out and read back in (every --rt presses in town: the file and the save code). --ngp=K starts New Game+ every K
# presses when it is open. "FUZZ done" ends a clean run.
const SKIP := ["loadfile", "dlsave", "dropfile", "copycode", "mkcode", "loadcode", "newgame", "titlenew", "titlego",
	"titleslot", "plogexp", "plogclr", "ngcode", "type", "renameo",
	"rename", "renamex", "keys"]
const BAD_RX := "undefined|\\bNaN\\b|\\[object|\\bInfinity\\b|\\{t1\\}"

var br
var bad := 0
var seen := {}
var acts_ok := {}   # the actions the pages know: a native screen's data has other fields called "a"


func press(a: String, k) -> Dictionary:
	var c := {"cmd": "press", "a": a}
	if k != null: c["k"] = k
	return J.mcall(br, "handle", [c])


func walk(n, out: Array) -> void:
	if n is Array:
		for x in n: walk(x, out)
	elif n is Dictionary:
		if n.get("a") is String and acts_ok.has(n.a) and not (n.a in SKIP):
			if n.get("t") == "sel":
				for o in n.get("opts", []):
					if not o.get("on", false): out.append([str(n.a), o.v])
			elif n.get("on", true) != false and n.get("t") != "in":
				out.append([str(n.a), n.get("k")])
		for k in n:
			if k != "a": walk(n[k], out)


func report(i: int, what: String, msg: String) -> void:
	var key := msg.left(120) if msg.begins_with("invariant") else what + "|" + msg.left(120)   # a broken invariant stays broken: said once
	if seen.has(key): return
	seen[key] = true
	bad += 1
	printerr("FUZZ BAD step %d after %s: %s" % [i, what, msg])


func nonfinite(v, path: String, out: Array) -> void:
	if out.size() > 3: return
	if v is float:
		if is_nan(v) or is_inf(v): out.append(path)
	elif v is Array:
		for i in v.size(): nonfinite(v[i], path + "[%d]" % i, out)
	elif v is Dictionary:
		for k in v: nonfinite(v[k], path + "." + str(k), out)


func save_text() -> String:   # the day's omen and gate mod are rolled when first read and a past day's plan is dropped when read: all settled first
	L_GameGateRules.omen()
	L_GameGateRules.dayMod()
	var s = J.json_parse(J.s(J.json_stringify(L_GameData.S)))
	s.erase("savedAt")
	if s.get("plan") is Dictionary and s.plan.get("day") != s.get("day"): s.erase("plan")
	return JSON.stringify(s, "", true)


func diff(a, b, path: String, out: Array) -> void:
	if out.size() > 4: return
	if typeof(a) != typeof(b):
		out.append("%s: %s -> %s" % [path, JSON.stringify(a).left(60), JSON.stringify(b).left(60)])
	elif a is Dictionary:
		for k in a:
			if not b.has(k): out.append("%s.%s dropped (%s)" % [path, k, JSON.stringify(a[k]).left(60)])
			else: diff(a[k], b[k], path + "." + str(k), out)
		for k in b:
			if not a.has(k): out.append("%s.%s added (%s)" % [path, k, JSON.stringify(b[k]).left(60)])
	elif a is Array:
		if a.size() != b.size(): out.append("%s: %d -> %d items" % [path, a.size(), b.size()])
		else:
			for i in a.size(): diff(a[i], b[i], path + "[%d]" % i, out)
	elif a != b:
		out.append("%s: %s -> %s" % [path, JSON.stringify(a).left(60), JSON.stringify(b).left(60)])


func roundtrip(i: int, last: String) -> void:
	save_text()   # what is only rolled when first read, before it is written
	var ex = J.mcall(br, "handle", [{"cmd": "export"}])   # first: a run's first save gives it its gid
	var before := save_text()
	for how in ["load_json", "load_code"]:
		var c := {"cmd": how}
		if how == "load_json": c["save"] = ex.data.save
		else: c["code"] = ex.data.code
		var r = J.mcall(br, "handle", [c])
		if not r.ok:
			report(i, last, "%s failed: %s" % [how, r.get("error")])
			continue
		var after := save_text()
		if after != before:
			var d := []
			diff(JSON.parse_string(before), JSON.parse_string(after), "S", d)
			report(i, last, "%s changed the save: %s" % [how, "; ".join(d)])
			before = after


func _init() -> void:
	var o := {}
	for a in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		o[kv[0]] = kv[1] if kv.size() > 1 else "1"
	var n := int(o.get("n", "2000"))
	var rt := int(o.get("rt", "25"))
	var rng := RandomNumberGenerator.new()
	rng.seed = int(o.get("seed", "1"))
	L_Order.run_all()
	L_GameTurns.want = o.has("turns")   # --turns: every fighter has its turn
	br = J.get_global("__bridge")
	J.mcall(br, "handle", [{"cmd": "seed", "n": float(o.get("seed", "1"))}])
	for k in J.to_array(J.call_static("Object", "keys", [L_UiInput.ACTIONS])): acts_ok[J.s(k)] = true
	var src := str(o.get("save", "res://tests/fixtures/saves/day26.json"))
	var r = J.mcall(br, "handle", [{"cmd": "load_json", "save": J.json_parse(FileAccess.get_file_as_string(src))}])
	if not r.ok:
		printerr("FUZZ BAD: the save did not load: ", r.get("error"))
		J.release()
		quit(1)
		return
	J.mcall(br, "handle", [{"cmd": "lang", "v": str(o.get("lang", "en"))}])
	var bad_rx := RegEx.create_from_string(BAD_RX)
	var last := "load"
	var stuck := 0
	var modes := {}
	var acts := {}
	var day0 = L_GameData.S.get("day")
	var t0 := Time.get_ticks_msec()
	for i in n:
		if o.has("ngp") and i % int(o.ngp) == 0 and str(r.get("state", {}).get("mode")) == "town" and J.t(L_GamePlayer.canNGP()):   # --ngp=K: New Game+ every K presses when it is open
			press("ngp", null)
			r = press("ngp", null)
			print("FUZZ ngp at step %d: %s, now NG+%s day %s" % [i, r.ok, L_GameData.S.get("ngp"), L_GameData.S.get("day")])
			if not r.ok: report(i, "ngp", "error: %s" % r.get("error"))
			r = J.mcall(br, "handle", [{"cmd": "state"}])
		var st: Dictionary = r.get("state", {})
		var mode := str(st.get("mode", "?"))
		modes[mode] = int(modes.get(mode, 0)) + 1
		stuck = stuck + 1 if mode != "town" else 0
		var pool := []
		for k in st:
			if k != "music": walk(st[k], pool)
		if st.get("turns") is Dictionary and st.turns.up != "p":   # --turns: the bar is that of one of yours
			pool = pool.filter(func(p): return p[0] != "act")
			for mv in st.turns.moves:
				if mv.can:
					for t in [""] + mv.reach: pool.append(["turn", "%s|%s|%s|" % [st.turns.up, mv.id, t]])
		if stuck > 300:   # far too long away from town: a stuck state
			report(i, last, "%d presses in %s without getting home" % [stuck, mode])
			pool = [["town", null], ["flee", null], ["retry", null]]
			stuck = 0
		if o.has("turns") and mode == "battle" and rng.randf() < 0.98: pool = pool.filter(func(p): return p[0] != "flee")   # it stays to fight
		if pool.is_empty():
			report(i, last, "nothing to press in %s" % mode)
			pool = [["town", null], ["tab", "h-valley"]]
		var tabs := pool.filter(func(p): return p[0] == "tab")
		var kinds := {}   # a kind of press first, then one of its keys: tabs and long shelves would drown out the rest
		for p in pool: kinds.get_or_add(p[0], []).append(p)
		var some: Array = kinds[kinds.keys()[rng.randi() % kinds.size()]]
		var pick: Array = some[rng.randi() % some.size()]
		if not tabs.is_empty() and rng.randf() < 0.15: pick = tabs[rng.randi() % tabs.size()]
		last = "%s:%s on %s/%s day %s" % [pick[0], pick[1], mode, st.get("tab", ""), st.get("day", "?")]
		acts[pick[0]] = int(acts.get(pick[0], 0)) + 1
		if o.has("trace") and i >= int(o.trace): print("FUZZ %d %s" % [i, last])   # --trace=STEP: every press from that step on
		r = press(pick[0], pick[1])
		if not r.ok:
			report(i, last, "error: %s" % r.get("error"))
			r = J.mcall(br, "handle", [{"cmd": "state"}])
			continue
		var txt := JSON.stringify(r.state.get("page", [])) + JSON.stringify(r.state.get("rail", [])) + JSON.stringify(r.state.get("screens", {})) + JSON.stringify(r.state.get("buttons", [])) + JSON.stringify(r.state.get("text", "")) + JSON.stringify(r.get("events", []))
		var m := bad_rx.search(txt)
		if m: report(i, last, "'%s' in ...%s..." % [m.get_string(), txt.substr(maxi(0, m.get_start() - 100), 200)])
		var nf := []
		nonfinite(L_GameData.S, "S", nf)
		if not nf.is_empty(): report(i, last, "not a finite number: " + ", ".join(nf))
		var xs = J.exc_save()   # the tests' own checks of a sound game: bars inside their tops, whole gold, the army cap, items...
		LT_GameTests.FAILED = null
		LT_GameTests.invariants(mode)
		if J.exc != null or LT_GameTests.FAILED != null:
			var e = J.exc_take() if J.exc != null else LT_GameTests.FAILED
			report(i, last, "invariant: " + J.s(J.g(e, "message")))
		LT_GameTests.FAILED = null
		J.exc_restore(xs)
		if rt > 0 and i % rt == rt - 1 and str(r.state.get("mode")) == "town":
			roundtrip(i, last)
			r = J.mcall(br, "handle", [{"cmd": "state"}])
	if o.has("out"):   # --out=PATH: the save as it ends, to start a --hunt from
		var f := FileAccess.open(str(o.out), FileAccess.WRITE)
		f.store_string(J.s(J.mcall(br, "handle", [{"cmd": "export"}]).data.save))
		f.close()
	print("FUZZ modes " + JSON.stringify(modes))
	print("FUZZ actions " + JSON.stringify(acts))
	print("FUZZ done: %d presses, day %s -> %s, %d bad, %.0f s" % [n, day0, L_GameData.S.get("day"), bad, (Time.get_ticks_msec() - t0) / 1000.0])
	J.release()
	quit(1 if bad > 0 else 0)
