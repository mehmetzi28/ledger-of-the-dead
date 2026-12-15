# Translated from src/replay-log.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_ReplayLog
extends RefCounted

static var LOTD_REPLAY = null

static func _top():
	var _f1 = func():
		var NEAR = [null]
		var SAFE_ = [null]
		var valid = [null]
		var matchBot = [null]
		var compare = [null]
		var lines = [null]
		var _fn2 = func(log_ = null):
			var _t3 = (J.eq((log_.get("kind") if log_ is Dictionary else J.g(log_, "kind")), "lotd-play-log") if J.t((not not (log_ is Array or log_ is Dictionary or (log_ and log_ == log_)))) else (not not (log_ is Array or log_ is Dictionary or (log_ and log_ == log_))))
			return (J.call_static("Array", "isArray", [(log_.get("runs") if log_ is Dictionary else J.g(log_, "runs"))]) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		valid[0] = _fn2
		var _fn4 = func(bot = null, e = null):
			var _f5 = func(x = null):
				var _t6 = (J.eq(J.bor((x.get("h") if x is Dictionary else J.g(x, "h")), 0.0), J.bor((e.get("h") if e is Dictionary else J.g(e, "h")), 0.0)) if J.t(J.eq((x.get("g") if x is Dictionary else J.g(x, "g")), (e.get("g") if e is Dictionary else J.g(e, "g")))) else J.eq((x.get("g") if x is Dictionary else J.g(x, "g")), (e.get("g") if e is Dictionary else J.g(e, "g"))))
				return (J.le(J.m_abs((J.n((x.get("l") if x is Dictionary else J.g(x, "l"))) - J.n((e.get("lv") if e is Dictionary else J.g(e, "lv"))))), NEAR[0]) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
			var m = J.mc_filter(bot, _f5)
			if not J.t((float(m.size()) if m is Array else J.length_(m))):
				var _f7 = func(x_1 = null):
					return (J.le(J.m_abs((J.n((x_1.get("l") if x_1 is Dictionary else J.g(x_1, "l"))) - J.n((e.get("lv") if e is Dictionary else J.g(e, "lv"))))), NEAR[0]) if J.t(J.eq((x_1.get("g") if x_1 is Dictionary else J.g(x_1, "g")), (e.get("g") if e is Dictionary else J.g(e, "g")))) else J.eq((x_1.get("g") if x_1 is Dictionary else J.g(x_1, "g")), (e.get("g") if e is Dictionary else J.g(e, "g"))))
				m = J.mc_filter(bot, _f7)
				pass
			return m
		matchBot[0] = _fn4
		var _fn8 = func(log__1 = null, bot_1 = null, botDoors = null, gateNames = null):
			if not J.t(J.fcall(valid[0], [log__1])):
				J.throw_(J.new_obj("Error", ["not a Ledger of the Dead play log (Records, Export play log)"]))
				return null
				pass
			var _f9 = func(g = null):
				return ((J.gi(gateNames, g) if (gateNames is Array or gateNames is Dictionary or (gateNames and gateNames == gateNames)) else gateNames) if J.t((J.gi(gateNames, g) if (gateNames is Array or gateNames is Dictionary or (gateNames and gateNames == gateNames)) else gateNames)) else ("gate " + J.s(g)))
			var name = _f9
			var _f10 = func(e_1 = null):
				return J.eq(J.typeof_((e_1.get("g") if e_1 is Dictionary else J.g(e_1, "g"))), "number")
			var gates = J.mc_filter((log__1.get("runs") if log__1 is Dictionary else J.g(log__1, "runs")), _f10)
			var per = {}
			var avoided = []
			var unmatched = []
			var hc = 0.0
			var bc = 0.0
			var n = 0.0
			var ha = 0.0
			var hr = 0.0
			var ba = 0.0
			var br = 0.0
			for e_2 in J.iter(gates):
				var m_1 = J.fcall(matchBot[0], [bot_1, e_2])
				if not J.t((float(m_1.size()) if m_1 is Array else J.length_(m_1))):
					J.mc_push(unmatched, e_2)
					continue
					pass
				var _f11 = func(x_2 = null):
					return (x_2.get("c") if x_2 is Dictionary else J.g(x_2, "c"))
				var rate = J.div(J.length_(J.mc_filter(m_1, _f11)), (float(m_1.size()) if m_1 is Array else J.length_(m_1)))
				var won = J.eq((e_2.get("out") if e_2 is Dictionary else J.g(e_2, "out")), "clear")
				n = J.n(n) + 1.0
				hc = J.add(hc, (1.0 if (won is Array or won is Dictionary or (won and won == won)) else 0.0))
				bc = J.add(bc, rate)
				var _t12 = (J.gi(per, (e_2.get("g") if e_2 is Dictionary else J.g(e_2, "g"))) if J.t(J.gi(per, (e_2.get("g") if e_2 is Dictionary else J.g(e_2, "g")))) else {"n": 0.0, "h": 0.0, "b": 0.0})
				J.si(per, (e_2.get("g") if e_2 is Dictionary else J.g(e_2, "g")), _t12)
				var p = _t12
				var _o13 = p
				var _t14 = J.n((_o13.get("n") if _o13 is Dictionary else J.g(_o13, "n")))
				if _o13 is Dictionary: _o13["n"] = _t14 + 1.0
				else: J.sk(_o13, "n", _t14 + 1.0)
				var _o15 = p
				var _t16 = J.add((_o15.get("h") if _o15 is Dictionary else J.g(_o15, "h")), (1.0 if (won is Array or won is Dictionary or (won and won == won)) else 0.0))
				if _o15 is Dictionary: _o15["h"] = _t16
				else: J.sk(_o15, "h", _t16)
				var _o17 = p
				var _t18 = J.add((_o17.get("b") if _o17 is Dictionary else J.g(_o17, "b")), rate)
				if _o17 is Dictionary: _o17["b"] = _t18
				else: J.sk(_o17, "b", _t18)
				if (J.t((e_2.get("death") if e_2 is Dictionary else J.g(e_2, "death"))) and J.ge((J.n(rate) * 100.0), SAFE_[0])):
					J.mc_push(avoided, {"g": (e_2.get("g") if e_2 is Dictionary else J.g(e_2, "g")), "lv": (e_2.get("lv") if e_2 is Dictionary else J.g(e_2, "lv")), "rm": J.g((e_2.get("death") if e_2 is Dictionary else J.g(e_2, "death")), "rm"), "blow": (J.s(J.g((e_2.get("death") if e_2 is Dictionary else J.g(e_2, "death")), "n")) + (((" (" + J.s(J.g((e_2.get("death") if e_2 is Dictionary else J.g(e_2, "death")), "mv"))) + ")") if J.t(J.g((e_2.get("death") if e_2 is Dictionary else J.g(e_2, "death")), "mv")) else "")), "bot": J.m_round((J.n(rate) * 100.0))})
					pass
				for o in J.iter(((e_2.get("rooms") if e_2 is Dictionary else J.g(e_2, "rooms")) if J.t((e_2.get("rooms") if e_2 is Dictionary else J.g(e_2, "rooms"))) else [])):
					if J.t((o.get("acts") if o is Dictionary else J.g(o, "acts"))):
						ha = J.add(ha, (o.get("acts") if o is Dictionary else J.g(o, "acts")))
						hr = J.n(hr) + 1.0
						pass
					pass
				for x_3 in J.iter(m_1):
					if J.t((x_3.get("rm") if x_3 is Dictionary else J.g(x_3, "rm"))):
						ba = J.add(ba, J.div(J.div(J.n((x_3.get("t") if x_3 is Dictionary else J.g(x_3, "t"))), J.n((x_3.get("rm") if x_3 is Dictionary else J.g(x_3, "rm")))), (float(m_1.size()) if m_1 is Array else J.length_(m_1))))
						br = J.add(br, J.div(1.0, (float(m_1.size()) if m_1 is Array else J.length_(m_1))))
						pass
					pass
				pass
			var hd = {}
			var hp = [null]
			hp[0] = 0.0
			for e_3 in J.iter((log__1.get("runs") if log__1 is Dictionary else J.g(log__1, "runs"))):
				for o_1 in J.iter(((e_3.get("rooms") if e_3 is Dictionary else J.g(e_3, "rooms")) if J.t((e_3.get("rooms") if e_3 is Dictionary else J.g(e_3, "rooms"))) else [])):
					if J.t((o_1.get("of") if o_1 is Dictionary else J.g(o_1, "of"))):
						J.si(hd, (o_1.get("k") if o_1 is Dictionary else J.g(o_1, "k")), (J.bor(J.gi(hd, (o_1.get("k") if o_1 is Dictionary else J.g(o_1, "k"))), 0.0) + 1.0))
						hp[0] = J.n(hp[0]) + 1.0
						pass
					pass
				pass
			var _f19 = func(a = null, b = null):
				return J.add(a, b)
			var bp = J.mc_reduce(J.call_static("Object", "values", [(botDoors if (botDoors is Array or botDoors is Dictionary or (botDoors and botDoors == botDoors)) else {})]), _f19, 0.0)
			var kinds = J.mc_sort(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_concat(J.call_static("Object", "keys", [hd]), J.call_static("Object", "keys", [(botDoors if (botDoors is Array or botDoors is Dictionary or (botDoors and botDoors == botDoors)) else {})]))]))]))
			var _f20 = func(a_1 = null, b_1 = null):
				return ((J.s(J.m_round((J.div(J.n(a_1), J.n(b_1)) * 100.0))) + "%") if (b_1 is Array or b_1 is Dictionary or (b_1 and b_1 == b_1)) else "-")
			var pc_ = _f20
			var _f21 = func(a_2 = null, b_2 = null):
				return (J.n(a_2) - J.n(b_2))
			var _f22 = func(g_1 = null):
				return {"gate": J.fcall(name, [g_1]), "runs": J.g(J.gi(per, g_1), "n"), "human": J.fcall(pc_, [J.g(J.gi(per, g_1), "h"), J.g(J.gi(per, g_1), "n")]), "bot": J.fcall(pc_, [J.g(J.gi(per, g_1), "b"), J.g(J.gi(per, g_1), "n")])}
			var _f23 = func(k = null):
				return {"door": k, "human": J.fcall(pc_, [J.bor(J.gi(hd, k), 0.0), hp[0]]), "bot": J.fcall(pc_, [J.bor(J.gi((botDoors if (botDoors is Array or botDoors is Dictionary or (botDoors and botDoors == botDoors)) else {}), k), 0.0), bp])}
			var _t24 = (J.g((log__1.get("game") if log__1 is Dictionary else J.g(log__1, "game")), "code") if J.t((log__1.get("game") if log__1 is Dictionary else J.g(log__1, "game"))) else (log__1.get("game") if log__1 is Dictionary else J.g(log__1, "game")))
			var out = {"runs": J.length_((log__1.get("runs") if log__1 is Dictionary else J.g(log__1, "runs"))), "gateRuns": (float(gates.size()) if gates is Array else J.length_(gates)), "matched": n, "human": J.fcall(pc_, [hc, n]), "bot": J.fcall(pc_, [bc, n]), "avoided": avoided, "unmatched": (float(unmatched.size()) if unmatched is Array else J.length_(unmatched)), "perGate": J.mc_map(J.mc_sort(J.mc_map(J.call_static("Object", "keys", [per]), J.builtin("Number")), _f21), _f22), "actsHuman": (J.n(J.mc_toFixed(J.div(J.n(ha), J.n(hr)), 1.0)) if (hr is Array or hr is Dictionary or (hr and hr == hr)) else null), "actsBot": (J.n(J.mc_toFixed(J.div(J.n(ba), J.n(br)), 1.0)) if (br is Array or br is Dictionary or (br and br == br)) else null), "doors": J.mc_map(kinds, _f23), "never": ((log__1.get("never") if log__1 is Dictionary else J.g(log__1, "never")) if J.t((log__1.get("never") if log__1 is Dictionary else J.g(log__1, "never"))) else {"tabs": [], "cx": [], "bld": []}), "code": (_t24 if (_t24 is Array or _t24 is Dictionary or (_t24 and _t24 == _t24)) else null)}
			return out
		compare[0] = _fn8
		var _fn25 = func(o_2 = null):
			var L_ = [(((((((("== play log replay: " + J.s((o_2.get("runs") if o_2 is Dictionary else J.g(o_2, "runs")))) + " runs logged, ") + J.s((o_2.get("gateRuns") if o_2 is Dictionary else J.g(o_2, "gateRuns")))) + " in the gates, ") + J.s((o_2.get("matched") if o_2 is Dictionary else J.g(o_2, "matched")))) + " matched to bot runs") + (((" (" + J.s((o_2.get("unmatched") if o_2 is Dictionary else J.g(o_2, "unmatched")))) + " at levels the bots never stood)") if J.t((o_2.get("unmatched") if o_2 is Dictionary else J.g(o_2, "unmatched"))) else "")) + (("; challenge " + J.s((o_2.get("code") if o_2 is Dictionary else J.g(o_2, "code")))) if J.t((o_2.get("code") if o_2 is Dictionary else J.g(o_2, "code"))) else "")), ((("  clear rate at matched gates and levels: human " + J.s((o_2.get("human") if o_2 is Dictionary else J.g(o_2, "human")))) + ", bot ") + J.s((o_2.get("bot") if o_2 is Dictionary else J.g(o_2, "bot"))))]
			for p_1 in J.iter((o_2.get("perGate") if o_2 is Dictionary else J.g(o_2, "perGate"))):
				J.mc_push(L_, ((((((("    " + J.s((p_1.get("gate") if p_1 is Dictionary else J.g(p_1, "gate")))) + ": ") + J.s((p_1.get("runs") if p_1 is Dictionary else J.g(p_1, "runs")))) + " runs, human ") + J.s((p_1.get("human") if p_1 is Dictionary else J.g(p_1, "human")))) + ", bot ") + J.s((p_1.get("bot") if p_1 is Dictionary else J.g(p_1, "bot")))))
				pass
			J.mc_push(L_, ((("  actions a fight room: human " + J.s(("-" if ((o_2.get("actsHuman") if o_2 is Dictionary else J.g(o_2, "actsHuman")) == null) else (o_2.get("actsHuman") if o_2 is Dictionary else J.g(o_2, "actsHuman"))))) + ", bot ") + J.s(("-" if ((o_2.get("actsBot") if o_2 is Dictionary else J.g(o_2, "actsBot")) == null) else (o_2.get("actsBot") if o_2 is Dictionary else J.g(o_2, "actsBot"))))))
			var by = {}
			for a_3 in J.iter((o_2.get("avoided") if o_2 is Dictionary else J.g(o_2, "avoided"))):
				var k_1 = ((a_3.get("blow") if a_3 is Dictionary else J.g(a_3, "blow")) if J.t((a_3.get("blow") if a_3 is Dictionary else J.g(a_3, "blow"))) else "a damage-over-time")
				J.si(by, k_1, J.add((J.gi(by, k_1) if J.t(J.gi(by, k_1)) else 0.0), 1.0))
				pass
			var _f26 = func(a_4 = null, b_3 = null):
				return (J.n((b_3[1] if b_3 is Array and b_3.size() > 1 else J.gi(b_3, 1.0))) - J.n((a_4[1] if a_4 is Array and a_4.size() > 1 else J.gi(a_4, 1.0))))
			var top = J.mc_sort(J.call_static("Object", "entries", [by]), _f26)
			var _f27 = func(_p0 = null):
				var k_2 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				var n_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
				return ((J.s(k_2) + " x") + J.s(n_1))
			J.mc_push(L_, ((("  deaths the bot avoided (it clears " + J.s(SAFE_[0])) + "%+ there): ") + (((J.s(J.length_((o_2.get("avoided") if o_2 is Dictionary else J.g(o_2, "avoided")))) + " of the human's deaths; most from ") + J.mc_join(J.mc_map(J.mc_slice(top, 0.0, 6.0), _f27), ", ")) if J.t(J.length_((o_2.get("avoided") if o_2 is Dictionary else J.g(o_2, "avoided")))) else "none")))
			if J.t(J.length_((o_2.get("doors") if o_2 is Dictionary else J.g(o_2, "doors")))):
				var _f28 = func(d = null):
					return ((((J.s((d.get("door") if d is Dictionary else J.g(d, "door"))) + " ") + J.s((d.get("human") if d is Dictionary else J.g(d, "human")))) + " / ") + J.s((d.get("bot") if d is Dictionary else J.g(d, "bot"))))
				J.mc_push(L_, ("  doors chosen (human / bot): " + J.mc_join(J.mc_map((o_2.get("doors") if o_2 is Dictionary else J.g(o_2, "doors")), _f28), ", ")))
				pass
			var _t30 = J.mc_join(J.g((o_2.get("never") if o_2 is Dictionary else J.g(o_2, "never")), "tabs"), ", ")
			var _t32 = (((("  never opened by the human: tabs " + (_t30 if (_t30 is Array or _t30 is Dictionary or (_t30 and _t30 == _t30)) else "none")) + "; Codex pages ") + J.s(J.length_((J.g((o_2.get("never") if o_2 is Dictionary else J.g(o_2, "never")), "cx") if J.t(J.g((o_2.get("never") if o_2 is Dictionary else J.g(o_2, "never")), "cx")) else [])))) + "; buildings ")
			var _t33 = J.mc_join((J.g((o_2.get("never") if o_2 is Dictionary else J.g(o_2, "never")), "bld") if J.t(J.g((o_2.get("never") if o_2 is Dictionary else J.g(o_2, "never")), "bld")) else []), ", ")
			J.mc_push(L_, (_t32 + (_t33 if (_t33 is Array or _t33 is Dictionary or (_t33 and _t33 == _t33)) else "none")))
			return L_
		lines[0] = _fn25
		NEAR[0] = 2.0
		SAFE_[0] = 75.0
		return {"compare": compare[0], "lines": lines[0], "valid": valid[0], "NEAR": NEAR[0], "SAFE": SAFE_[0]}
	LOTD_REPLAY = J.fcall(_f1, [])
	if ((not J.eq(J.typeof_global("module"), "undefined")) and J.t(J.g(J.get_global("module"), "exports"))):
		J.sk(J.get_global("module"), "exports", LOTD_REPLAY)
		pass

