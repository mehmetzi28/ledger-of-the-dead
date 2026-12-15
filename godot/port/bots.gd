extends SceneTree
# The balance bot (tests/balance-test.js, translated into godot/tests by js2gd.js) run in Godot:
#   godot --headless --path godot -s res://port/bots.gd -- '{"bots":2,"days":20,"modes":["market"]}'
# Prints "BOTS " and LOTD_BALANCE.run's result as JSON (without its timing), as godot/port/botdiff.js reads it.
func _init() -> void:
	var args := OS.get_cmdline_user_args()
	var opts = J.json_parse(args[0]) if args.size() > 0 else {"bots": 2, "days": 20, "modes": ["market"]}
	var t0 := Time.get_ticks_msec()
	LT_BotOrder.run_all()
	var out = J.mcall(J.get_global("LOTD_BALANCE"), "run", [opts])
	if out is Dictionary: out.erase("ms")
	print("BOTS " + J.s(J.json_stringify(out)))
	var saves = J.get_global("BOT_SAVES")   # "saveAt":[days]: the bot's save on each of those days (botdiff.js finds the first that differs)
	if saves != null: print("SAVES " + J.s(J.json_stringify(saves)))
	printerr("bots in Godot: %d ms" % (Time.get_ticks_msec() - t0))
	quit(0)
