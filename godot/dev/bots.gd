extends SceneTree
# The balance bot (godot/tests/balance_test.gd) run in Godot:
#   godot --headless --path godot -s res://dev/bots.gd -- '{"bots":2,"days":20,"modes":["market"]}'
# Prints "BOTS " and LOTD_BALANCE.run's result as JSON (without its timing); with "saveAt":[days], "SAVES " and the
# bot's save on each of those days. "tune": {"GameData.NGP_MATCH": 0.2, ...} sets rules constants first (a tuned
# copy without editing the code: the class is the L_ class name without "L_").
func _init() -> void:
	var args := OS.get_cmdline_user_args()
	var opts = J.json_parse(args[0]) if args.size() > 0 else {"bots": 2, "days": 20, "modes": ["market"]}
	var t0 := Time.get_ticks_msec()
	LT_BotOrder.run_all()
	if opts is Dictionary and opts.has("tune"): tune(opts.tune)
	if OS.get_environment("LOTD_GSRC") == "1": LT_BalanceTest.GSRC = {}
	if OS.get_environment("LOTD_RLOG") == "1": LT_BalanceTest.RLOG = []
	var out = J.mcall(J.get_global("LOTD_BALANCE"), "run", [opts])
	if out is Dictionary: out.erase("ms")
	print("BOTS " + J.s(J.json_stringify(out)))
	if LT_BalanceTest.GSRC != null: print("GSRC " + JSON.stringify(LT_BalanceTest.GSRC))
	if LT_BalanceTest.RLOG != null: print("RLOG " + J.s(J.json_stringify(LT_BalanceTest.RLOG)))
	if not LT_BalanceTest.NLOG.is_empty():
		for l in LT_BalanceTest.NLOG: l.erase("book")
		print("NIGHTS " + J.s(J.json_stringify(LT_BalanceTest.NLOG)))
	var saves = J.get_global("BOT_SAVES")
	if saves != null: print("SAVES " + J.s(J.json_stringify(saves)))
	printerr("bots in Godot: %d ms" % (Time.get_ticks_msec() - t0))
	J.release()
	quit(0)


static func tune(t: Dictionary) -> void:
	var paths := {}
	for c in ProjectSettings.get_global_class_list(): paths[str(c["class"])] = str(c["path"])
	for k in t:
		var p = str(k).split(".")
		var v = t[k]
		if v is Array: v = v.map(func(x): return float(x) if (x is int or x is float) else x)
		elif v is int: v = float(v)
		load(paths["L_" + p[0]]).set(p[1], v)
		printerr("tune %s = %s" % [k, v])
