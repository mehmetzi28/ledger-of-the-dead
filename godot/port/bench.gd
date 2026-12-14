extends SceneTree
func _init() -> void:
	var d = {"a": 1.0, "b": "x"}
	var N := 300000
	var t := Time.get_ticks_usec()
	var s = 0.0
	for i in N: s = J.g(d, "a")
	print("J.g          ", (Time.get_ticks_usec() - t) * 1000.0 / N, " ns")
	t = Time.get_ticks_usec()
	for i in N: s = d.get("a") if typeof(d) == TYPE_DICTIONARY else J.g(d, "a")
	print("inline get   ", (Time.get_ticks_usec() - t) * 1000.0 / N, " ns")
	t = Time.get_ticks_usec()
	for i in N: s = d["a"]
	print("d[a]         ", (Time.get_ticks_usec() - t) * 1000.0 / N, " ns")
	t = Time.get_ticks_usec()
	for i in N: s = J.t(d)
	print("J.t          ", (Time.get_ticks_usec() - t) * 1000.0 / N, " ns")
	t = Time.get_ticks_usec()
	for i in N: s = J.eq(s, "x")
	print("J.eq         ", (Time.get_ticks_usec() - t) * 1000.0 / N, " ns")
	t = Time.get_ticks_usec()
	var a = [1.0, 2.0]
	for i in N: s = J.gi(a, 1.0)
	print("J.gi         ", (Time.get_ticks_usec() - t) * 1000.0 / N, " ns")
	t = Time.get_ticks_usec()
	for i in N: s = J.add(1.0, 2.0)
	print("J.add        ", (Time.get_ticks_usec() - t) * 1000.0 / N, " ns")
	t = Time.get_ticks_usec()
	for i in N: s = J.n(2.0)
	print("J.n          ", (Time.get_ticks_usec() - t) * 1000.0 / N, " ns")
	t = Time.get_ticks_usec()
	var f = func(x = null): return x
	for i in N: s = f.call(1.0)
	print("lambda call  ", (Time.get_ticks_usec() - t) * 1000.0 / N, " ns")
	t = Time.get_ticks_usec()
	for i in N: s = J.mc_includes(a, 2.0)
	print("mc_includes  ", (Time.get_ticks_usec() - t) * 1000.0 / N, " ns")
	t = Time.get_ticks_usec()
	for i in N: s = J.s(3.0)
	print("J.s int      ", (Time.get_ticks_usec() - t) * 1000.0 / N, " ns")
	t = Time.get_ticks_usec()
	for i in N: s = J.length_(a)
	print("J.length_    ", (Time.get_ticks_usec() - t) * 1000.0 / N, " ns")
	quit()
