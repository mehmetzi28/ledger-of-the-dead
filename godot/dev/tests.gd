extends SceneTree
# The game's tests (godot/tests: the harness game_tests.gd and one file per system) run in Godot:
#   godot --headless --path godot -s res://dev/tests.gd [-- filter] [--shard=k/n]
# --shard=k/n runs only every n-th test from the k-th (0-based); dev/tests_par.py runs all n shards at once.
# Prints each test as tests/run-tests.js does, then "N passed, M failed". Exit code 1 if any failed.
# A script error inside a test fails that test; one outside them all (a file that does not compile) fails the run.
const Crashes = preload("res://dev/crashes.gd")


func _initialize() -> void:   # not _init, and the tests only by load(): the game's autoloads stand from here on
	var crashes := Crashes.new()
	OS.add_logger(crashes)
	var filter := ""
	var shard = null
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--shard="):
			var kn := a.substr(8).split("/")
			shard = [int(kn[0]), int(kn[1])]
		else: filter = a
	var t0 := Time.get_ticks_msec()
	# the render-budget test allows this many times its browser budget (LOTD_PERF_K, default 16) until the rules are fast (R54)
	J.set_global("LOTD_PERF_K", float(OS.get_environment("LOTD_PERF_K")) if OS.get_environment("LOTD_PERF_K") != "" else 16.0)
	load("res://tests/test_order.gd").run_all()
	var outside: Array[String] = crashes.take()
	var T = J.get_global("LOTD_TESTS")
	var res = J.mcall(T, "run", [{"filter": filter, "shard": shard, "quiet": true, "crashes": crashes, "trace": OS.get_environment("TRACE") != ""}])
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
	outside += crashes.take()
	for c in outside:
		print("\n  FAIL outside the tests\n         " + c)
	print("\n%d passed, %d failed (%d tests, %d ms)" % [pass_n, fail_n, pass_n + fail_n, Time.get_ticks_msec() - t0])
	J.release()
	OS.remove_logger(crashes)
	quit(1 if fail_n > 0 or not outside.is_empty() else 0)
