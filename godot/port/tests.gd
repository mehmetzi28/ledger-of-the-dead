extends SceneTree
# The Node tests (tests/game-tests.js and tests/groups), translated into godot/tests by js2gd.js, run in Godot:
#   godot --headless --path godot -s res://port/tests.gd [-- filter]
# Prints each test as tests/run-tests.js does, then "N passed, M failed". Exit code 1 if any failed.
func _init() -> void:
	var filter := ""
	var args := OS.get_cmdline_user_args()
	if args.size() > 0: filter = args[0]
	var t0 := Time.get_ticks_msec()
	# the render-budget test allows this many times its browser budget (LOTD_PERF_K, default 16) until the rules are fast (R54)
	J.set_global("LOTD_PERF_K", float(OS.get_environment("LOTD_PERF_K")) if OS.get_environment("LOTD_PERF_K") != "" else 16.0)
	LT_Order.run_all()
	var T = J.get_global("LOTD_TESTS")
	var res = J.mcall(T, "run", [{"filter": filter, "quiet": true, "trace": OS.get_environment("TRACE") != ""}])
	var group := ""
	for r in J.g(res, "results"):
		var name: String = J.s(J.g(r, "name"))
		var g := name.split(":")[0]
		if g != group:
			group = g
			print("\n" + g)
		var okv: bool = J.t(J.g(r, "ok"))
		print(("  ok   " if okv else "  FAIL ") + name.substr(g.length() + 1).strip_edges() + ("" if okv else "\n         " + J.s(J.g(r, "err"))))
	var pass_n := int(J.n(J.g(res, "pass")))
	var fail_n := int(J.n(J.g(res, "fail")))
	print("\n%d passed, %d failed (%d tests, %d ms)" % [pass_n, fail_n, pass_n + fail_n, Time.get_ticks_msec() - t0])
	quit(1 if fail_n > 0 else 0)
