# Translated from src/groups/pit-and-crypt.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_PitAndCrypt
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var _near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
		var fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var _f3 = func(s = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs4 = J.exc_save()
			var _rv5 = L_UiView.trText(s)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv5
		var tr_ = _f3
		var _f6 = func():
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"yard": L_GamePit.PIT_YARD}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"yard": L_GamePit.PIT_YARD}]))
			if not J.t(L_GamePhasesTown.townOpen()):
				if L_GameData.S is Dictionary: L_GameData.S["gate"] = J.call_static("Object", "assign", [((L_GameData.S.get("gate") if L_GameData.S is Dictionary else J.g(L_GameData.S, "gate")) if J.t((L_GameData.S.get("gate") if L_GameData.S is Dictionary else J.g(L_GameData.S, "gate"))) else {}), {}])
				else: J.sk(L_GameData.S, "gate", J.call_static("Object", "assign", [((L_GameData.S.get("gate") if L_GameData.S is Dictionary else J.g(L_GameData.S, "gate")) if J.t((L_GameData.S.get("gate") if L_GameData.S is Dictionary else J.g(L_GameData.S, "gate"))) else {}), {}]))
				pass
		var open = _f6
		var _f7 = func():
			J.fcall(fresh, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			var _t8 = (not J.t(L_GamePit.pitOpen()))
			var _t9 = (_t8 if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else J.ge(L_GamePhasesTown.blRaw("yard"), L_GamePit.PIT_YARD))
			J.fcall(ok, [(_t9 if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else J.ge(L_GamePlayer.T_("rivalWins"), 1.0))])
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"yard": L_GamePit.PIT_YARD}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"yard": L_GamePit.PIT_YARD}]))
			var towns = L_GamePhasesTown.townOpen()
			if (towns is Array or towns is Dictionary or (towns and towns == towns)):
				J.fcall(ok, [L_GamePit.pitOpen(), "the Yard at 2"])
				pass
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "yard", 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rivalWins", 1.0)
			if (towns is Array or towns is Dictionary or (towns and towns == towns)):
				J.fcall(ok, [L_GamePit.pitOpen(), "a rival win"])
				pass
			J.fcall(eq, [(float(L_GamePit.PIT_CHAMPS.size()) if L_GamePit.PIT_CHAMPS is Array else J.length_(L_GamePit.PIT_CHAMPS)), 30.0])
			J.fcall(eq, [(float(L_GamePit.PIT_RANKS.size()) if L_GamePit.PIT_RANKS is Array else J.length_(L_GamePit.PIT_RANKS)), 5.0])
			J.fcall(eq, [L_GamePit.pitRankOf(0.0), 0.0])
			J.fcall(eq, [L_GamePit.pitRankOf(29.0), 4.0])
			J.fcall(eq, [L_GamePit.pitSize(0.0), 1.0])
			J.fcall(eq, [L_GamePit.pitSize(29.0), 3.0])
			var i = 0.0
			var _first10 = true
			while true:
				if not _first10:
					i = J.n(i) + 1.0
					pass
				_first10 = false
				if not (J.lt(i, 30.0)):
					break
				var T_ = L_GamePit.pitChamp(i)
				var _f11 = func(u = null):
					var _t12 = (J.gt((u.get("atk") if u is Dictionary else J.g(u, "atk")), 0.0) if J.t(J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)) else J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0))
					return (J.gi(L_GameData.ROLES, (u.get("role") if u is Dictionary else J.g(u, "role"))) if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else _t12)
				var _t13 = (((float(T_.size()) if T_ is Array else J.length_(T_)) <= 3.0) if J.t(((float(T_.size()) if T_ is Array else J.length_(T_)) >= 1.0)) else ((float(T_.size()) if T_ is Array else J.length_(T_)) >= 1.0))
				J.fcall(ok, [(J.mc_every(T_, _f11) if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else _t13), ("champion " + J.s(i))])
				for _it14 in J.iter(J.gi(J.gi(L_GamePit.PIT_CHAMPS, i), 1.0)):
					var n = (_it14[0] if _it14 is Array and _it14.size() > 0 else J.gi(_it14, 0.0))
					var _f15 = func(D_ = null):
						var _f16 = func(m = null):
							return J.eq((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), n)
						return J.mc_some((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f16)
					J.fcall(ok, [J.mc_some(L_GameData.DUNGEONS, _f15), ("a gate kind: " + J.s(n))])
					pass
				pass
			var _f17 = func(i_1 = null):
				var _f18 = func(a = null, u_1 = null):
					return J.add(J.add(a, (J.n((u_1.get("atk") if u_1 is Dictionary else J.g(u_1, "atk"))) * 2.0)), J.div(J.n((u_1.get("maxHp") if u_1 is Dictionary else J.g(u_1, "maxHp"))), 4.0))
				return J.mc_reduce(L_GamePit.pitChamp(i_1), _f18, 0.0)
			var pow_ = _f17
			var _t19 = J.gt(J.fcall(pow_, [29.0]), J.fcall(pow_, [12.0]))
			J.fcall(ok, [(J.gt(J.fcall(pow_, [12.0]), J.fcall(pow_, [0.0])) if (_t19 is Array or _t19 is Dictionary or (_t19 and _t19 == _t19)) else _t19), "a curve"])
			var _f20 = func(c = null):
				return (c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0))
			J.fcall(eq, [J.g(J.new_obj("Set", [J.mc_map(L_GamePit.PIT_CHAMPS, _f20)]), "size"), 30.0, "unique names"])
		J.fcall(test, ["The Pit: opens with the Yard at 2 or a rival win; thirty champions in five ranks of six, 1v1 to 3v3, stronger each step", _f7])
		var _f21 = func():
			J.fcall(fresh, [30.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(open, [])
			var m_1 = J.fcall(mkMinion, [{"lvl": 30.0, "role": "vanguard", "name": "Skeleton Guard", "kind": "Skeleton Guard", "rankI": 1.0}])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rivalWins", 1.0)
			var a_1 = L_GamePit.pitSim(L_GamePit.pitMine([(m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid"))]), L_GamePit.pitChamp(0.0), "none", 123.0)
			var b = L_GamePit.pitSim(L_GamePit.pitMine([(m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid"))]), L_GamePit.pitChamp(0.0), "none", 123.0)
			J.fcall(eq, [J.call_static("JSON", "stringify", [(a_1.get("log") if a_1 is Dictionary else J.g(a_1, "log"))]), J.call_static("JSON", "stringify", [(b.get("log") if b is Dictionary else J.g(b, "log"))]), "seeded"])
			J.fcall(ok, [(a_1.get("won") if a_1 is Dictionary else J.g(a_1, "won")), "a level-30 guard beats Old Gnasher"])
			J.fcall(eq, [J.g(J.gi((a_1.get("mine") if a_1 is Dictionary else J.g(a_1, "mine")), 0.0), "maxHp"), (m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp")), "real HP"])
			J.fcall(eq, [(m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), (m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp")), "the minion itself is untouched"])
			var weak = J.fcall(mkMinion, [{"lvl": 1.0}])
			var c_1 = L_GamePit.pitSim(L_GamePit.pitMine([(weak.get("uid") if weak is Dictionary else J.g(weak, "uid"))]), L_GamePit.pitChamp(29.0), "none", 5.0)
			J.fcall(ok, [(not J.t((c_1.get("won") if c_1 is Dictionary else J.g(c_1, "won")))), "a level-1 rat loses to the Bone King"])
			var f = L_GamePit.pitSim(L_GamePit.pitMine([(m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid"))]), J.mc_slice(L_GamePit.pitChamp(10.0), 0.0, 1.0), "fury", 9.0)
			J.fcall(ok, [J.gt((f.get("turns") if f is Dictionary else J.g(f, "turns")), 0.0)])
			var w = (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))
			var n_1 = J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
			var r = L_GamePit.pitFight([(m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid"))], "guard")
			J.fcall(ok, [((r.get("won") if r is Dictionary else J.g(r, "won")) if (r is Array or r is Dictionary or (r and r == r)) else r)])
			J.fcall(eq, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), w, "no watch"])
			J.fcall(eq, [J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), n_1, "no shatter"])
			J.fcall(eq, [J.g(L_GamePit.pitSt(), "rank"), 1.0])
			J.fcall(eq, [J.g(L_GamePit.pitSt(), "tok"), (L_GamePit.PIT_TOK[0] if L_GamePit.PIT_TOK is Array and L_GamePit.PIT_TOK.size() > 0 else J.gi(L_GamePit.PIT_TOK, 0.0))])
			J.fcall(ok, [J.gt(J.g(L_GameData.S, "gold"), 0.0)])
			J.fcall(ok, [J.mc_includes(L_GamePit.pitWhy([(m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid"))]), "One bout a day")])
			J.fcall(eq, [L_GamePit.pitFight([(m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid"))], "none"), null])
			var _o22 = L_GameData.S
			var _t23 = J.n((_o22.get("day") if _o22 is Dictionary else J.g(_o22, "day")))
			if _o22 is Dictionary: _o22["day"] = _t23 + 1.0
			else: J.sk(_o22, "day", _t23 + 1.0)
			J.fcall(ok, [(not J.t(L_GamePit.pitWhy([(m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid"))])))])
			J.fcall(eq, [L_GamePit.pitWhy([(m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), (weak.get("uid") if weak is Dictionary else J.g(weak, "uid"))]), "Pick 1 fighter."])
			J.fcall(eq, [L_GamePlayer.T_("pitBouts"), 1.0])
			J.fcall(eq, [L_GamePlayer.T_("pitWins"), 1.0])
			J.sk(L_GamePit.pitSt(), "rank", 0.0)   # bug hunt 3: fallen back down the ladder, Old Gnasher beaten again is listed once
			var r2 = L_GamePit.pitFight([(m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid"))], "guard")
			J.fcall(ok, [J.t(J.g(r2, "won")), "beaten again"])
			J.fcall(eq, [J.json_stringify(J.g(L_GamePit.pitSt(), "beat")), "[0]", "listed once"])
		J.fcall(test, ["A bout: real stats, the same dice for the same day, orders change it, the longer side wins; nothing shatters, no watch", _f21])
		var _f24 = func():
			J.fcall(fresh, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(open, [])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rivalWins", 1.0)
			var top = J.fcall(mkMinion, [{"lvl": 40.0, "role": "vanguard", "name": "Skeleton Guard", "kind": "Skeleton Guard", "rankI": 1.0, "traits": ["stalwart"]}])
			var lo = J.fcall(mkMinion, [{"lvl": 10.0}])
			var _f25 = func(x = null):
				return (not J.eq(x, lo))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f25)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f25))
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = [lo]
			else: J.sk(L_GameData.S, "reserve", [lo])
			var x0 = (lo.get("xp") if lo is Dictionary else J.g(lo, "xp"))
			var l0 = (lo.get("lvl") if lo is Dictionary else J.g(lo, "lvl"))
			if L_GameData.S is Dictionary: L_GameData.S["pit"] = {"rank": 0.0, "tok": 0.0}
			else: J.sk(L_GameData.S, "pit", {"rank": 0.0, "tok": 0.0})
			L_GamePit.pitFight([(lo.get("uid") if lo is Dictionary else J.g(lo, "uid"))], "none")
			J.fcall(ok, [(J.gt((lo.get("lvl") if lo is Dictionary else J.g(lo, "lvl")), l0) if J.t(J.gt((lo.get("lvl") if lo is Dictionary else J.g(lo, "lvl")), l0)) else J.gt((lo.get("xp") if lo is Dictionary else J.g(lo, "xp")), x0)), "the Reserve trains"])
			if L_GameData.S is Dictionary: L_GameData.S["pit"] = {"rank": 0.0, "tok": 0.0}
			else: J.sk(L_GameData.S, "pit", {"rank": 0.0, "tok": 0.0})
			var i_2 = 0.0
			var _first26 = true
			while true:
				if not _first26:
					i_2 = J.n(i_2) + 1.0
					pass
				_first26 = false
				if not (J.lt(i_2, 6.0)):
					break
				var _o27 = L_GameData.S
				var _t28 = J.n((_o27.get("day") if _o27 is Dictionary else J.g(_o27, "day")))
				if _o27 is Dictionary: _o27["day"] = _t28 + 1.0
				else: J.sk(_o27, "day", _t28 + 1.0)
				var r_1 = L_GamePit.pitFight([(top.get("uid") if top is Dictionary else J.g(top, "uid"))], "guard")
				J.fcall(ok, [((r_1.get("won") if r_1 is Dictionary else J.g(r_1, "won")) if (r_1 is Array or r_1 is Dictionary or (r_1 and r_1 == r_1)) else r_1), ("win " + J.s(i_2))])
				pass
			J.fcall(eq, [J.g(L_GamePit.pitSt(), "rank"), 6.0])
			J.fcall(eq, [L_GamePlayer.T_("pitRank0"), 1.0])
			L_GamePlayer.checkTitles()
			J.fcall(ok, [(J.g(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "pit_bronze") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got")) else J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got")), "Bronze of the Pit"])
			var t0 = J.g(L_GamePit.pitSt(), "tok")
			J.fcall(ok, [J.ge(t0, L_GamePit.PIT_REROLL), "tokens"])
			var old = J.gi((top.get("traits") if top is Dictionary else J.g(top, "traits")), 0.0)
			var nt = L_GamePit.pitReroll((top.get("uid") if top is Dictionary else J.g(top, "uid")), 0.0)
			J.fcall(ok, [((not J.eq(J.gi((top.get("traits") if top is Dictionary else J.g(top, "traits")), 0.0), old)) if (nt is Array or nt is Dictionary or (nt and nt == nt)) else nt)])
			J.fcall(eq, [J.g(L_GamePit.pitSt(), "tok"), (J.n(t0) - J.n(L_GamePit.PIT_REROLL))])
			var _o29 = L_GamePit.pitSt()
			var _t30 = 100.0
			if _o29 is Dictionary: _o29["tok"] = _t30
			else: J.sk(_o29, "tok", _t30)
			var n_2 = (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])))
			J.fcall(ok, [J.mc_includes(L_GamePit.pitBodyWhy(7.0), "Beat")])
			var b_1 = L_GamePit.pitBody(0.0)
			J.fcall(ok, [(J.eq((b_1.get("kind") if b_1 is Dictionary else J.g(b_1, "kind")), "Tunnel Rat") if J.t(((b_1.get("elite") if b_1 is Dictionary else J.g(b_1, "elite")) if (b_1 is Array or b_1 is Dictionary or (b_1 and b_1 == b_1)) else b_1)) else ((b_1.get("elite") if b_1 is Dictionary else J.g(b_1, "elite")) if (b_1 is Array or b_1 is Dictionary or (b_1 and b_1 == b_1)) else b_1))])
			J.fcall(eq, [(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) + J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))), J.add(n_2, 1.0)])
			J.fcall(ok, [J.mc_includes(L_GamePit.pitBodyWhy(0.0), "already")])
			J.fcall(eq, [J.g(L_GamePit.pitSt(), "tok"), (100.0 - J.n(L_GamePit.PIT_BODY))])
		J.fcall(test, ["Rewards: Pit XP (more for a win, a Reserve minion never past the army's top), a rank title for six wins, the token shop", _f24])
		var _f31 = func():
			J.fcall(fresh, [20.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(open, [])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rivalWins", 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["pit"] = {"rank": 99.0, "tok": (-4.0), "beat": [0.0, 0.0, 1.0, 77.0], "bodies": [1.0, 5.0], "day": 3.0, "junk": 1.0}
			else: J.sk(L_GameData.S, "pit", {"rank": 99.0, "tok": (-4.0), "beat": [0.0, 0.0, 1.0, 77.0], "bodies": [1.0, 5.0], "day": 3.0, "junk": 1.0})
			var j = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq, [J.g((j.get("pit") if j is Dictionary else J.g(j, "pit")), "rank"), 30.0])
			J.fcall(eq, [J.g((j.get("pit") if j is Dictionary else J.g(j, "pit")), "tok"), 0.0])
			J.fcall(eq, [J.mc_join(J.g((j.get("pit") if j is Dictionary else J.g(j, "pit")), "beat")), "0,1"])
			J.fcall(eq, [J.mc_join(J.g((j.get("pit") if j is Dictionary else J.g(j, "pit")), "bodies")), "1"])
			J.fcall(ok, [(not J.has_key((j.get("pit") if j is Dictionary else J.g(j, "pit")), "junk"))])
			var g = {}
			L_GamePit.pitFix(g)
			J.fcall(ok, [(not J.has_key(g, "pit"))])
			if L_GameData.S is Dictionary: L_GameData.S["pit"] = {"rank": 0.0, "tok": 7.0}
			else: J.sk(L_GameData.S, "pit", {"rank": 0.0, "tok": 7.0})
			var m_2 = J.fcall(mkMinion, [{"lvl": 20.0, "traits": ["venom"]}])
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["pitSel"] = [(m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid"))]
			else: J.sk(L_UiIcons.ui, "pitSel", [(m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid"))])
			L_UiIcons.ui["tab"] = "pit"
			var h = J.fcall(renderAll, ["pit"])
			if J.t(L_GamePit.pitOpen()):
				var _t32 = J.mc_includes(h, "The Bone Pit")
				var _t33 = (J.mc_includes(h, "data-a=\"pitgo\"") if (_t32 is Array or _t32 is Dictionary or (_t32 and _t32 == _t32)) else _t32)
				var _t34 = (J.mc_includes(h, "Old Gnasher") if (_t33 is Array or _t33 is Dictionary or (_t33 and _t33 == _t33)) else _t33)
				J.fcall(ok, [(J.mc_includes(h, "data-a=\"pitrr\"") if (_t34 is Array or _t34 is Dictionary or (_t34 and _t34 == _t34)) else _t34), "the page"])
				L_GamePit.pitFight([(m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid"))], "none")
				h = J.fcall(renderAll, ["pit after"])
				J.fcall(ok, [J.mc_includes(h, "Last bout"), "the last bout"])
				pass
			var c_2 = J.fcall(cdx, ["pit"])
			var _t35 = J.mc_includes(c_2, "The ladder")
			var _t36 = (J.mc_includes(c_2, "The Bone King") if (_t35 is Array or _t35 is Dictionary or (_t35 and _t35 == _t35)) else _t35)
			J.fcall(ok, [(J.mc_includes(c_2, "No quarter") if (_t36 is Array or _t36 is Dictionary or (_t36 and _t36 == _t36)) else _t36), "codex"])
			for x_1 in J.iter(["The Bone Pit", "Old Gnasher", "No quarter", J.g((L_GamePit.PIT_TAC.get("focus") if L_GamePit.PIT_TAC is Dictionary else J.g(L_GamePit.PIT_TAC, "focus")), "d"), "Next: Old Gnasher · 1v1 · level 3", "Your fighters · 0/1", "Bronze 1/6", "7 tokens", "Bronze of the Pit", "A new trait from the Pit: Venomous."]):
				J.fcall(ok, [(not J.eq(J.fcall(tr_, [x_1]), x_1)), ("Turkish: " + J.s(x_1))])
				pass
			J.fcall(invariants, [])
		J.fcall(test, ["The save keeps and cleans the Pit; the Army tab shows it; the Codex page and Turkish", _f31])
		var _f37 = func():
			J.fcall(fresh, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(open, [])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rivalWins", 1.0)
			J.sk_acc(L_GameData.S, "gold", 10000.0)
			var m_3 = J.fcall(mkMinion, [{"lvl": 40.0, "role": "vanguard", "name": "Skeleton Guard", "kind": "Skeleton Guard", "rankI": 1.0, "traits": ["stalwart"]}])
			J.fcall(eq, [L_GamePit.pitBetMax(), 1000.0])
			var p = L_GamePit.pitOdds(L_GamePit.pitMine([(m_3.get("uid") if m_3 is Dictionary else J.g(m_3, "uid"))]), L_GamePit.pitChamp(0.0), "none", 0.0)
			J.fcall(ok, [(J.le(p, 0.95) if J.t(J.gt(p, 0.5)) else J.gt(p, 0.5)), "a sure win shows high odds"])
			J.fcall(eq, [L_GamePit.pitPay(100.0, 0.5), 190.0])
			var r_2 = L_GamePit.pitFight([(m_3.get("uid") if m_3 is Dictionary else J.g(m_3, "uid"))], "guard", 5000.0)
			J.fcall(ok, [(r_2.get("won") if r_2 is Dictionary else J.g(r_2, "won"))])
			J.fcall(eq, [(r_2.get("bet") if r_2 is Dictionary else J.g(r_2, "bet")), 1000.0, "capped"])
			J.fcall(ok, [(J.lt((r_2.get("bw") if r_2 is Dictionary else J.g(r_2, "bw")), 1000.0) if J.t(J.ge((r_2.get("bw") if r_2 is Dictionary else J.g(r_2, "bw")), 0.0)) else J.ge((r_2.get("bw") if r_2 is Dictionary else J.g(r_2, "bw")), 0.0)), "a favourite pays little"])
			J.fcall(eq, [L_GamePlayer.T_("betWins"), 1.0])
			var g0 = J.g(L_GameData.S, "gold")
			var ex = L_GamePit.pitExBet(0.0, 100.0)
			J.fcall(ok, [ex])
			J.fcall(ok, [(not J.eq(J.g(L_GameData.S, "gold"), g0))])
			J.fcall(eq, [L_GamePit.pitExBet(0.0, 100.0), null, "once a day"])
			J.fcall(eq, [L_GamePlayer.T_("bets"), 2.0])
			var _o38 = L_GameData.S
			var _t39 = J.n((_o38.get("day") if _o38 is Dictionary else J.g(_o38, "day")))
			if _o38 is Dictionary: _o38["day"] = _t39 + 1.0
			else: J.sk(_o38, "day", _t39 + 1.0)
			J.fcall(eq, [L_GamePit.pitExBet(0.0, 1000000000.0), null, "over the cap"])
			var _d40 = L_GamePit.pitExhibit()
			var a_2 = (_d40[0] if _d40 is Array and _d40.size() > 0 else J.gi(_d40, 0.0))
			var b_2 = (_d40[1] if _d40 is Array and _d40.size() > 1 else J.gi(_d40, 1.0))
			var _t41 = (J.gi(L_GamePit.PIT_CHAMPS, a_2) if J.t((not J.eq(a_2, b_2))) else (not J.eq(a_2, b_2)))
			J.fcall(ok, [(J.gi(L_GamePit.PIT_CHAMPS, b_2) if (_t41 is Array or _t41 is Dictionary or (_t41 and _t41 == _t41)) else _t41)])
		J.fcall(test, ["Betting (PR B): capped at 10% of gold, honest odds, the house keeps 5%; the exhibition once a day; House Edge", _f37])
		var _f42 = func():
			J.fcall(fresh, [40.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(open, [])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rivalWins", 1.0)
			var m_4 = J.fcall(mkMinion, [{"lvl": 40.0, "role": "vanguard", "name": "Skeleton Guard", "kind": "Skeleton Guard", "rankI": 1.0, "traits": ["stalwart"]}])
			if L_GameData.S is Dictionary: L_GameData.S["pit"] = {"rank": 3.0, "tok": 0.0}
			else: J.sk(L_GameData.S, "pit", {"rank": 3.0, "tok": 0.0})
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 14.0
			else: J.sk(L_GameData.S, "day", 14.0)
			J.fcall(ok, [J.mc_includes(L_GamePit.pitDawn(), "rematch")])
			J.fcall(eq, [J.g(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "ch"), "i"), 2.0])
			J.fcall(eq, [J.g(L_GamePit.pitOpp(), "k"), "rematch"])
			var r_3 = L_GamePit.pitFight([(m_4.get("uid") if m_4 is Dictionary else J.g(m_4, "uid"))], "guard")
			J.fcall(ok, [(J.eq((r_3.get("k") if r_3 is Dictionary else J.g(r_3, "k")), "rematch") if J.t((r_3.get("won") if r_3 is Dictionary else J.g(r_3, "won"))) else (r_3.get("won") if r_3 is Dictionary else J.g(r_3, "won")))])
			J.fcall(eq, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "rank"), 3.0])
			J.fcall(ok, [(not J.t(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "ch")))])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 21.0
			else: J.sk(L_GameData.S, "day", 21.0)
			L_GamePit.pitDawn()
			J.fcall(ok, [L_GamePit.pitDecline()])
			J.fcall(eq, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "rank"), 2.0])
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 28.0
			else: J.sk(L_GameData.S, "day", 28.0)
			L_GamePit.pitDawn()
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 35.0
			else: J.sk(L_GameData.S, "day", 35.0)
			J.fcall(ok, [J.mc_includes(L_GamePit.pitDawn(), "never answered")])
			J.fcall(eq, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "rank"), 1.0])
		J.fcall(test, ["Rematches (PR B): every seventh day the last champion calls you back; win pays, a loss or a decline costs a step; ignored, it lapses", _f42])
		var _f43 = func():
			J.fcall(fresh, [70.0])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			J.fcall(open, [])
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "rivalWins", 1.0)
			var _f44 = func():
				return J.fcall(mkMinion, [{"lvl": 72.0, "role": "vanguard", "name": "Skeleton Guard", "kind": "Skeleton Guard", "rankI": 1.0, "traits": ["stalwart"]}])
			var ms = J.mc_map([0.0, 1.0, 2.0], _f44)
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 70.0)
			var _f45 = func(m_5 = null):
				if m_5 is Dictionary: m_5["lvl"] = 72.0
				else: J.sk(m_5, "lvl", 72.0)
				L_GamePlayer.syncMinion(m_5)
				if m_5 is Dictionary: m_5["hp"] = (m_5.get("maxHp") if m_5 is Dictionary else J.g(m_5, "maxHp"))
				else: J.sk(m_5, "hp", (m_5.get("maxHp") if m_5 is Dictionary else J.g(m_5, "maxHp")))
			J.mc_forEach(ms, _f45)
			if L_GameData.S is Dictionary: L_GameData.S["pit"] = {"rank": 2.0, "tok": 0.0}
			else: J.sk(L_GameData.S, "pit", {"rank": 2.0, "tok": 0.0})
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 23.0
			else: J.sk(L_GameData.S, "day", 23.0)
			L_GamePit.pitDawn()
			J.fcall(ok, [(not J.t(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tour"))), "not from the third step"])
			J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "rank", 8.0)
			if L_GameData.S is Dictionary: L_GameData.S["day"] = 48.0
			else: J.sk(L_GameData.S, "day", 48.0)
			J.fcall(ok, [J.mc_includes(L_GamePit.pitDawn(), "tournament")])
			var T__1 = J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tour")
			J.fcall(eq, [J.length_((T__1.get("b") if T__1 is Dictionary else J.g(T__1, "b"))), 8.0])
			J.fcall(eq, [J.gi((T__1.get("b") if T__1 is Dictionary else J.g(T__1, "b")), 0.0), (-1.0)])
			J.fcall(eq, [J.g(J.new_obj("Set", [(T__1.get("b") if T__1 is Dictionary else J.g(T__1, "b"))]), "size"), 8.0])
			J.fcall(eq, [J.g(L_GamePit.pitOpp(), "k"), "tour"])
			J.fcall(eq, [L_GamePit.pitOppSize(L_GamePit.pitOpp()), 3.0])
			J.fcall(ok, [J.mc_includes(L_GamePit.pitWhy([J.g((ms[0] if ms is Array and ms.size() > 0 else J.gi(ms, 0.0)), "uid")]), "Pick 3")])
			var _f46 = func(m_6 = null):
				return (m_6.get("uid") if m_6 is Dictionary else J.g(m_6, "uid"))
			var u_2 = J.mc_map(ms, _f46)
			var r_4 = L_GamePit.pitFight(u_2, "guard")
			J.fcall(ok, [(r_4.get("won") if r_4 is Dictionary else J.g(r_4, "won")), "quarter"])
			J.fcall(eq, [J.length_(J.g(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tour"), "b")), 4.0])
			var _o47 = L_GameData.S
			var _t48 = J.n((_o47.get("day") if _o47 is Dictionary else J.g(_o47, "day")))
			if _o47 is Dictionary: _o47["day"] = _t48 + 1.0
			else: J.sk(_o47, "day", _t48 + 1.0)
			r_4 = L_GamePit.pitFight(u_2, "guard")
			J.fcall(ok, [(r_4.get("won") if r_4 is Dictionary else J.g(r_4, "won")), "semi"])
			J.fcall(eq, [J.length_(J.g(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tour"), "b")), 2.0])
			var _o49 = L_GameData.S
			var _t50 = J.n((_o49.get("day") if _o49 is Dictionary else J.g(_o49, "day")))
			if _o49 is Dictionary: _o49["day"] = _t50 + 1.0
			else: J.sk(_o49, "day", _t50 + 1.0)
			var t0_1 = J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok")
			r_4 = L_GamePit.pitFight(u_2, "guard")
			J.fcall(ok, [(r_4.get("won") if r_4 is Dictionary else J.g(r_4, "won")), "final"])
			J.fcall(ok, [J.g(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tour"), "won")])
			J.fcall(eq, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok"), J.add(t0_1, L_GamePit.PIT_TOUR_TOK)])
			J.fcall(eq, [L_GamePlayer.T_("tourWins"), 1.0])
			var _o51 = L_GameData.S
			var _t52 = J.n((_o51.get("day") if _o51 is Dictionary else J.g(_o51, "day")))
			if _o51 is Dictionary: _o51["day"] = _t52 + 1.0
			else: J.sk(_o51, "day", _t52 + 1.0)
			L_GamePit.pitDawn()
			var _o53 = L_GameData.S
			var _t54 = J.add((_o53.get("day") if _o53 is Dictionary else J.g(_o53, "day")), 2.0)
			if _o53 is Dictionary: _o53["day"] = _t54
			else: J.sk(_o53, "day", _t54)
			L_GamePit.pitDawn()
			J.fcall(ok, [(not J.t(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tour"))), "over"])
			L_GameData.S.pit["tour"] = {"d": L_GameData.S.day - 1.0, "b": [-1.0, 3.0, 4.0, 5.0], "r": 0.0, "out": false, "won": false}   # a day went by without your match
			J.fcall(ok, [J.mc_includes(L_GamePit.pitDawn(), "You missed your match") and L_GameData.S.pit.tour.out and not J.t(L_GamePit.tourOpp()), "a missed match puts you out, and says so"])
			J.del(L_GameData.S.pit, "tour")
			J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "rank", 29.0)
			J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "day", null)
			J.del((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "ch")
			var _f55 = func(m_7 = null):
				if m_7 is Dictionary: m_7["atk"] = 100000.0
				else: J.sk(m_7, "atk", 100000.0)
				if m_7 is Dictionary: m_7["hp"] = 1000000.0
				else: J.sk(m_7, "hp", 1000000.0)
				if m_7 is Dictionary: m_7["maxHp"] = 1000000.0
				else: J.sk(m_7, "maxHp", 1000000.0)
			J.mc_forEach(ms, _f55)
			r_4 = L_GamePit.pitFight(u_2, "guard")
			J.fcall(ok, [(r_4.get("won") if r_4 is Dictionary else J.g(r_4, "won")), "the Bone King falls"])
			J.fcall(ok, [J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "crown")])
			J.fcall(eq, [L_GamePlayer.T_("pitRank4"), 1.0])
			var _f56 = func(m_8 = null):
				L_GamePlayer.syncMinion(m_8)
				if m_8 is Dictionary: m_8["hp"] = (m_8.get("maxHp") if m_8 is Dictionary else J.g(m_8, "maxHp"))
				else: J.sk(m_8, "hp", (m_8.get("maxHp") if m_8 is Dictionary else J.g(m_8, "maxHp")))
			J.mc_forEach(ms, _f56)
			var j_1 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(eq, [J.g((j_1.get("pit") if j_1 is Dictionary else J.g(j_1, "pit")), "crown"), 1.0])
			J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tour", {"d": 1.0, "b": [(-1.0), 99.0, 3.0], "r": 0.0})
			J.sk((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "ch", {"d": 3.0, "i": 999.0})
			var k = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			J.fcall(ok, [((not J.t(J.g((k.get("pit") if k is Dictionary else J.g(k, "pit")), "ch"))) if J.t((not J.t(J.g((k.get("pit") if k is Dictionary else J.g(k, "pit")), "tour")))) else (not J.t(J.g((k.get("pit") if k is Dictionary else J.g(k, "pit")), "tour"))))])
			for x_2 in J.iter(["Betting", "Tournament", "Tournament Champion", "House Edge", "Exhibition · Old Gnasher against The Bone King", "Bet 100 on Old Gnasher (40%, pays 237)", "Old Gnasher calls you back to the Pit for a rematch this week.", "You win the tournament: +30 tokens, +2000 gold."]):
				var _f57 = func():
					var _xs58 = J.exc_save()
					var _rv59 = (not J.eq(L_UiView.trText(x_2), x_2))
					if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
					else: J.sk(L_Scenes.VIEW, "lang", "en")
					return _rv59
				var _t60 = L_Scenes.VIEW
				if (_t60 is Array or _t60 is Dictionary or (_t60 and _t60 == _t60)):
					if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
					else: J.sk(L_Scenes.VIEW, "lang", "tr")
					var _f61 = func():
						var _xs62 = J.exc_save()
						var _rv63 = (not J.eq(L_UiView.trText(x_2), x_2))
						if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
						else: J.sk(L_Scenes.VIEW, "lang", "en")
						return _rv63
					_t60 = J.fcall(_f61, [])
				J.fcall(ok, [_t60, ("Turkish: " + J.s(x_2))])
				pass
			J.fcall(invariants, [])
		J.fcall(test, ["The tournament (PR B): day 23 of 25 from the fourth step, eight teams, three 3v3 rounds, a purse and a title; the Crown of the Pit", _f43])
	J.fcall(_f1, [])
	var _f64 = func():
		var _d65 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d65.get("test") if _d65 is Dictionary else J.g(_d65, "test"))
		var ok_1 = (_d65.get("ok") if _d65 is Dictionary else J.g(_d65, "ok"))
		var eq_1 = (_d65.get("eq") if _d65 is Dictionary else J.g(_d65, "eq"))
		var _near_1 = (_d65.get("near") if _d65 is Dictionary else J.g(_d65, "near"))
		var fresh_1 = (_d65.get("fresh") if _d65 is Dictionary else J.g(_d65, "fresh"))
		var mkMinion_1 = (_d65.get("mkMinion") if _d65 is Dictionary else J.g(_d65, "mkMinion"))
		var renderAll_1 = (_d65.get("renderAll") if _d65 is Dictionary else J.g(_d65, "renderAll"))
		var invariants_1 = (_d65.get("invariants") if _d65 is Dictionary else J.g(_d65, "invariants"))
		var cdx_1 = (_d65.get("cdx") if _d65 is Dictionary else J.g(_d65, "cdx"))
		var _f66 = func(s_1 = null):
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "tr"
			else: J.sk(L_Scenes.VIEW, "lang", "tr")
			var _xs67 = J.exc_save()
			var _rv68 = L_UiView.trText(s_1)
			if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = "en"
			else: J.sk(L_Scenes.VIEW, "lang", "en")
			return _rv68
		var tr_1 = _f66
		var _f69 = func(lvl = null):
			J.fcall(fresh_1, [(lvl if (lvl is Array or lvl is Dictionary or (lvl and lvl == lvl)) else 30.0)])
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["build"] = J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 1.0}])
			else: J.sk(L_GameData.S, "build", J.call_static("Object", "assign", [{}, (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), {"crypt": 1.0}]))
			J.sk_acc(L_GameData.S, "gold", 1000000.0)
			if L_GameData.S is Dictionary: L_GameData.S["dust"] = 500.0
			else: J.sk(L_GameData.S, "dust", 500.0)
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])
			else: J.sk(L_GameData.S, "reserve", ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))
			var _t70 = L_GamePhasesTown.townOpen()
			return (L_GameCrypt.cryptOpen() if (_t70 is Array or _t70 is Dictionary or (_t70 and _t70 == _t70)) else _t70)
		var open_1 = _f69
		var _f71 = func(o = null):
			var m_9 = J.fcall(mkMinion_1, [J.call_static("Object", "assign", [{"lvl": 30.0, "role": "vanguard", "name": "Skeleton Guard", "kind": "Skeleton Guard", "rankI": 1.0}, (o if (o is Array or o is Dictionary or (o and o == o)) else {})])])
			var _f72 = func(x_3 = null):
				return (not J.eq(x_3, m_9))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f72)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f72))
			J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_9)
			return m_9
		var res = _f71
		var _f73 = func():
			if not J.t(J.fcall(open_1, [])):
				return J.fcall(ok_1, [true, "no town in this build"])
			var C = L_GameCrypt.crSt()
			J.fcall(eq_1, [J.length_((C.get("rooms") if C is Dictionary else J.g(C, "rooms"))), 1.0])
			J.fcall(eq_1, [J.g(J.gi((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), 0.0), "t"), "treasure"])
			J.fcall(eq_1, [L_GameCrypt.cryptCap(), 4.0])
			var g0_1 = J.g(L_GameData.S, "gold")
			J.fcall(ok_1, [L_GameCrypt.crAdd("stair")])
			J.fcall(eq_1, [J.g(L_GameData.S, "gold"), (J.n(g0_1) - J.n(L_GameCrypt.CR_ROOM_G))])
			var _f74 = func(r_5 = null):
				return (r_5.get("t") if r_5 is Dictionary else J.g(r_5, "t"))
			J.fcall(eq_1, [J.mc_join(J.mc_map((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), _f74)), "stair,treasure"])
			var m_10 = J.fcall(res, [])
			J.fcall(ok_1, [L_GameCrypt.crPost((m_10.get("uid") if m_10 is Dictionary else J.g(m_10, "uid")), 1.0)])
			J.fcall(eq_1, [(m_10.get("post") if m_10 is Dictionary else J.g(m_10, "post")), 1.0])
			J.fcall(ok_1, [L_GameCrypt.crAdd("hall")])
			J.fcall(eq_1, [(m_10.get("post") if m_10 is Dictionary else J.g(m_10, "post")), 2.0, "the treasure room's posts move with it"])
			J.fcall(eq_1, [J.g(J.gi((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), 2.0), "t"), "treasure"])
			J.fcall(ok_1, [L_GameCrypt.crAdd("vault")])
			J.fcall(ok_1, [(not J.t(L_GameCrypt.crAdd("maze"))), "the cap"])
			J.fcall(ok_1, [J.mc_includes(L_GameCrypt.crAddWhy("maze"), "4 rooms")])
			J.sk((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), "crypt", 5.0)
			L_GamePlayer.syncArmy()
			J.fcall(eq_1, [L_GameCrypt.cryptCap(), 8.0])
			J.fcall(ok_1, [L_GameCrypt.crRetype(0.0, "maze")])
			J.fcall(eq_1, [J.g(J.gi((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), 0.0), "t"), "maze"])
			J.fcall(ok_1, [(not J.t(L_GameCrypt.crRetype(3.0, "hall"))), "the treasure room stays"])
			var a_3 = J.fcall(res, [])
			var b_3 = J.fcall(res, [])
			var c_3 = J.fcall(res, [])
			var _t75 = L_GameCrypt.crPost((a_3.get("uid") if a_3 is Dictionary else J.g(a_3, "uid")), 0.0)
			var _t76 = (L_GameCrypt.crPost((b_3.get("uid") if b_3 is Dictionary else J.g(b_3, "uid")), 0.0) if (_t75 is Array or _t75 is Dictionary or (_t75 and _t75 == _t75)) else _t75)
			J.fcall(ok_1, [(L_GameCrypt.crPost((c_3.get("uid") if c_3 is Dictionary else J.g(c_3, "uid")), 0.0) if (_t76 is Array or _t76 is Dictionary or (_t76 and _t76 == _t76)) else _t76)])
			J.fcall(ok_1, [(not J.t(L_GameCrypt.crPost(J.g(J.fcall(res, []), "uid"), 0.0))), "three a room"])
			var back = J.fcall(res, [])
			back["post"] = 0.0
			L_GameData.S["reserve"].erase(back)
			L_GamePhasesTown.placeMinion(back, true)
			J.fcall(eq_1, [back.get("post"), null, "home from an expedition to a full room: no post"])
			L_GameData.S["reserve"].erase(back)
			J.fcall(ok_1, [L_GameCrypt.crPost((a_3.get("uid") if a_3 is Dictionary else J.g(a_3, "uid")), (-1.0))])
			J.fcall(ok_1, [((a_3.get("post") if a_3 is Dictionary else J.g(a_3, "post")) == null)])
			J.fcall(ok_1, [L_GameCrypt.crTrap(0.0, "spikes")])
			J.fcall(ok_1, [L_GameCrypt.crTrap(0.0, "mirror")])
			J.fcall(eq_1, [(L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")), 480.0])
			J.fcall(ok_1, [J.mc_includes(L_GameCrypt.crTrapWhy(0.0, "gas"), "Two")])
			J.fcall(ok_1, [L_GameCrypt.crUntrap(0.0, "spikes")])
			J.fcall(ok_1, [L_GameCrypt.crTrap(0.0, "gas")])
			J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), J.fcall(mkMinion_1, [{"lvl": 5.0}]))
			J.fcall(ok_1, [(not J.t(L_GameCrypt.crPost(J.g(J.gi((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) - 1.0)), "uid"), 0.0))), "only from the Reserve"])
			J.fcall(ok_1, [L_GameCrypt.crShare(0.15)])
			J.fcall(eq_1, [(C.get("share") if C is Dictionary else J.g(C, "share")), 0.15])
			J.fcall(ok_1, [(not J.t(L_GameCrypt.crShare(0.3)))])
			J.fcall(invariants_1, ["layout"])
		J.fcall(test_1, ["Layout: the treasure room first, rooms dug before it for rising gold, at most 3 + the Crypt's level; posts, traps, retyping", _f73])
		var _f77 = func():
			if not J.t(J.fcall(open_1, [])):
				return J.fcall(ok_1, [true])
			J.sk_acc(L_GameData.S, "gold", 100.0)
			var _C_1 = L_GameCrypt.crSt()
			J.fcall(eq_1, [J.mc_join(L_GameCrypt.crBandsOpen()), "robbers"])
			J.fv(L_GameCrypt.crAdd)
			J.sk_acc(L_GameData.S, "gold", 10000.0)
			L_GameCrypt.crAdd("stair")
			L_GameCrypt.crAdd("hall")
			J.sk_acc(L_GameData.S, "gold", 100.0)
			J.fcall(ok_1, [J.mc_includes(L_GameCrypt.crBandsOpen(), "hunters")])
			J.sk_acc(L_GameData.S, "gold", L_GameCrypt.CR_DELVER_G)
			J.fcall(ok_1, [J.mc_includes(L_GameCrypt.crBandsOpen(), "delvers")])
			if L_GameData.S is Dictionary: L_GameData.S["rival"] = J.call_static("Object", "assign", [((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")) if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else {}), {"arc": {"ch": 2.0}}])
			else: J.sk(L_GameData.S, "rival", J.call_static("Object", "assign", [((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")) if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else {}), {"arc": {"ch": 2.0}}]))
			J.fcall(ok_1, [J.mc_includes(L_GameCrypt.crBandsOpen(), "thieves")])
			var P_ = L_GameCrypt.crParty("delvers", 5.0)
			J.fcall(eq_1, [(float(P_.size()) if P_ is Array else J.length_(P_)), 4.0])
			var _f78 = func(u_3 = null):
				return J.mc_test(_RE0, (u_3.get("n") if u_3 is Dictionary else J.g(u_3, "n")))
			J.fcall(ok_1, [J.mc_every(P_, _f78), "named delvers"])
			var _f79 = func(u_4 = null):
				return (u_4.get("lock") if u_4 is Dictionary else J.g(u_4, "lock"))
			J.fcall(ok_1, [J.mc_some(P_, _f79)])
			J.fcall(eq_1, [J.call_static("JSON", "stringify", [L_GameCrypt.crParty("delvers", 5.0)]), J.call_static("JSON", "stringify", [P_]), "the same party for the same day"])
			var R = L_GameCrypt.crParty("robbers", 5.0)
			var H = L_GameCrypt.crParty("hunters", 5.0)
			var _f80 = func(u_5 = null):
				return (J.gt((u_5.get("atk") if u_5 is Dictionary else J.g(u_5, "atk")), 0.0) if J.t(J.gt((u_5.get("hp") if u_5 is Dictionary else J.g(u_5, "hp")), 0.0)) else J.gt((u_5.get("hp") if u_5 is Dictionary else J.g(u_5, "hp")), 0.0))
			J.fcall(ok_1, [J.mc_every(R, _f80)])
			var _f81 = func(u_6 = null):
				return (u_6.get("lock") if u_6 is Dictionary else J.g(u_6, "lock"))
			var _f82 = func(u_7 = null):
				return J.eq((u_7.get("role") if u_7 is Dictionary else J.g(u_7, "role")), "hexer")
			var _t83 = J.mc_some(H, _f81)
			J.fcall(ok_1, [(J.mc_some(H, _f82) if (_t83 is Array or _t83 is Dictionary or (_t83 and _t83 == _t83)) else _t83)])
			var _f84 = func(u_8 = null):
				return (u_8.get("exo") if u_8 is Dictionary else J.g(u_8, "exo"))
			J.fcall(ok_1, [J.mc_some(L_GameCrypt.crParty("templars", 5.0), _f84)])
		J.fcall(test_1, ["Bands: robbers at first, relic hunters from three rooms, delvers with 50k gold (never in Terror), the rival's thieves from chapter 2", _f77])
		var _f85 = func():
			if not J.t(J.fcall(open_1, [])):
				return J.fcall(ok_1, [true])
			var _f86 = func():
				return J.fcall(res, [{"lvl": 60.0, "atk": 9999.0, "maxHp": 99999.0, "hp": 99999.0}])
			var strong = J.mc_map([1.0, 2.0, 3.0], _f86)
			var _f87 = func(m_11 = null):
				if m_11 is Dictionary: m_11["atk"] = 99999.0
				else: J.sk(m_11, "atk", 99999.0)
				if m_11 is Dictionary: m_11["hp"] = 999999.0
				else: J.sk(m_11, "hp", 999999.0)
				if m_11 is Dictionary: m_11["maxHp"] = 999999.0
				else: J.sk(m_11, "maxHp", 999999.0)
			J.mc_forEach(strong, _f87)
			var _f88 = func():
				return L_GameCrypt.crParty("robbers", 3.0)
			var party = _f88
			var p_1 = J.fcall(party, [])
			var r_6 = L_GameCrypt.crSim([{"t": "stair", "tr": ["spikes"], "posts": []}, {"t": "treasure", "tr": [], "posts": strong}], p_1, false, 11.0)
			J.fcall(ok_1, [(r_6.get("won") if r_6 is Dictionary else J.g(r_6, "won")), "strong posts hold"])
			var _f89 = func(x_4 = null):
				return J.mc_test(_RE1, (x_4[1] if x_4 is Array and x_4.size() > 1 else J.gi(x_4, 1.0)))
			J.fcall(ok_1, [J.mc_some((r_6.get("lines") if r_6 is Dictionary else J.g(r_6, "lines")), _f89), "spikes"])
			p_1 = J.fcall(party, [])
			r_6 = L_GameCrypt.crSim([{"t": "hall", "tr": [], "posts": []}, {"t": "treasure", "tr": [], "posts": []}], p_1, false, 11.0)
			J.fcall(ok_1, [(not J.t((r_6.get("won") if r_6 is Dictionary else J.g(r_6, "won")))), "an empty crypt is robbed"])
			p_1 = L_GameCrypt.crParty("hunters", 3.0)
			r_6 = L_GameCrypt.crSim([{"t": "hall", "tr": ["spikes", "gas"], "posts": []}, {"t": "treasure", "tr": [], "posts": strong}], p_1, false, 4.0)
			var _f90 = func(x_5 = null):
				return J.mc_test(_RE2, (x_5[1] if x_5 is Array and x_5.size() > 1 else J.gi(x_5, 1.0)))
			J.fcall(ok_1, [J.mc_some((r_6.get("lines") if r_6 is Dictionary else J.g(r_6, "lines")), _f90), "the lockbreaker"])
			var _f91 = func(x_6 = null):
				return J.mc_test(_RE3, (x_6[1] if x_6 is Array and x_6.size() > 1 else J.gi(x_6, 1.0)))
			J.fcall(ok_1, [J.mc_some((r_6.get("lines") if r_6 is Dictionary else J.g(r_6, "lines")), _f91)])
			p_1 = J.fcall(party, [])
			r_6 = L_GameCrypt.crSim([{"t": "hall", "tr": ["ceiling"], "posts": []}, {"t": "treasure", "tr": [], "posts": []}], p_1, false, 4.0)
			J.fcall(eq_1, [J.length_((r_6.get("broke") if r_6 is Dictionary else J.g(r_6, "broke"))), 1.0, "the ceiling falls once"])
			var _f92 = func(u_9 = null):
				return J.le((u_9.get("hp") if u_9 is Dictionary else J.g(u_9, "hp")), ((J.n((u_9.get("maxHp") if u_9 is Dictionary else J.g(u_9, "maxHp"))) * 0.75) + 1.0))
			J.fcall(ok_1, [J.mc_every(p_1, _f92)])
			if L_GameData.S is Dictionary: L_GameData.S["spirits"] = {"Tunnel Rat|1": 1.0, "Crypt Ghoul|2": 1.0, "Ash Husk|1": 1.0}
			else: J.sk(L_GameData.S, "spirits", {"Tunnel Rat|1": 1.0, "Crypt Ghoul|2": 1.0, "Ash Husk|1": 1.0})
			if ((not J.eq(J.typeof_(L_GameSpirit.SPIRIT_ON), "undefined")) and (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))):
				p_1 = J.fcall(party, [])
				r_6 = L_GameCrypt.crSim([{"t": "shrine", "tr": [], "posts": []}, {"t": "treasure", "tr": [], "posts": []}], p_1, false, 4.0)
				var _f93 = func(x_7 = null):
					return J.mc_test(_RE4, (x_7[1] if x_7 is Array and x_7.size() > 1 else J.gi(x_7, 1.0)))
				J.fcall(ok_1, [J.mc_some((r_6.get("lines") if r_6 is Dictionary else J.g(r_6, "lines")), _f93), "the shrine"])
				p_1 = L_GameCrypt.crParty("templars", 4.0)
				r_6 = L_GameCrypt.crSim([{"t": "shrine", "tr": [], "posts": []}, {"t": "treasure", "tr": [], "posts": []}], p_1, false, 4.0)
				var _f94 = func(x_8 = null):
					return J.mc_test(_RE5, (x_8[1] if x_8 is Array and x_8.size() > 1 else J.gi(x_8, 1.0)))
				J.fcall(ok_1, [J.mc_some((r_6.get("lines") if r_6 is Dictionary else J.g(r_6, "lines")), _f94), "the exorcist"])
				pass
			var a_4 = L_GameCrypt.crSim([{"t": "maze", "tr": ["snare"], "posts": [J.fcall(res, [{"lvl": 20.0}])]}, {"t": "treasure", "tr": [], "posts": []}], J.fcall(party, []), false, 77.0)
			var b_4 = L_GameCrypt.crSim([{"t": "maze", "tr": ["snare"], "posts": [J.gi((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), (J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) - 1.0))]}, {"t": "treasure", "tr": [], "posts": []}], J.fcall(party, []), false, 77.0)
			J.fcall(eq_1, [J.length_((a_4.get("lines") if a_4 is Dictionary else J.g(a_4, "lines"))), J.length_((b_4.get("lines") if b_4 is Dictionary else J.g(b_4, "lines"))), "seeded"])
			for seed_1 in 12:   # all lost in the maze: they still walk on to the treasure
				var maze: Dictionary = L_GameCrypt.crSim([{"t": "maze", "tr": [], "posts": [{"uid": 900.0, "nick": "Wall", "role": "vanguard", "maxHp": 1e9, "atk": 1.0, "lvl": 1.0}]}, {"t": "treasure", "tr": [], "posts": []}], J.fcall(party, []), false, seed_1 + 1.0)
				J.fcall(ok_1, [maze.lines.any(func(l): return J.eq(l[0], 1.0)), "maze, seed %d" % seed_1])
		J.fcall(test_1, ["The night, room by room: traps fire, a lockbreaker disarms the first, the shrine haunts unless an exorcist comes; strong posts hold, an empty crypt falls", _f85])
		var _f95 = func():
			if not J.t(J.fcall(open_1, [])):
				return J.fcall(ok_1, [true])
			var C_2 = L_GameCrypt.crSt()
			L_GameCrypt.crAdd("stair")
			var _f96 = func():
				return J.fcall(res, [])
			var st = J.mc_map([1.0, 2.0, 3.0], _f96)
			var _f97 = func(m_12 = null):
				if m_12 is Dictionary: m_12["atk"] = 99999.0
				else: J.sk(m_12, "atk", 99999.0)
				if m_12 is Dictionary: m_12["hp"] = 999999.0
				else: J.sk(m_12, "hp", 999999.0)
				if m_12 is Dictionary: m_12["maxHp"] = 999999.0
				else: J.sk(m_12, "maxHp", 999999.0)
				L_GameCrypt.crPost((m_12.get("uid") if m_12 is Dictionary else J.g(m_12, "uid")), 0.0)
			J.mc_forEach(st, _f97)
			if C_2 is Dictionary: C_2["next"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(C_2, "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			var g0_2 = J.g(L_GameData.S, "gold")
			var n0 = J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))
			var L_ = L_GameCrypt.cryptNight()
			J.fcall(ok_1, [((L_.get("won") if L_ is Dictionary else J.g(L_, "won")) if (L_ is Array or L_ is Dictionary or (L_ and L_ == L_)) else L_), "repelled"])
			J.fcall(ok_1, [J.gt(J.g(L_GameData.S, "gold"), g0_2), "their gold"])
			J.fcall(ok_1, [(J.length_((L_.get("lines") if L_ is Dictionary else J.g(L_, "lines"))) > 0.0)])
			J.fcall(eq_1, [J.gi((C_2.get("log") if C_2 is Dictionary else J.g(C_2, "log")), 0.0), L_])
			var _t98 = J.gt((C_2.get("next") if C_2 is Dictionary else J.g(C_2, "next")), (J.n(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (L_GameCrypt.CR_GAP[0] if L_GameCrypt.CR_GAP is Array and L_GameCrypt.CR_GAP.size() > 0 else J.gi(L_GameCrypt.CR_GAP, 0.0)))) - 1.0))
			J.fcall(ok_1, [(J.le((C_2.get("next") if C_2 is Dictionary else J.g(C_2, "next")), J.add(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), (L_GameCrypt.CR_GAP[1] if L_GameCrypt.CR_GAP is Array and L_GameCrypt.CR_GAP.size() > 1 else J.gi(L_GameCrypt.CR_GAP, 1.0)))) if (_t98 is Array or _t98 is Dictionary or (_t98 and _t98 == _t98)) else _t98), "the next raid"])
			J.fcall(eq_1, [L_GamePlayer.T_("crRepelled"), 1.0])
			J.fcall(ok_1, [J.ge(J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), n0)])
			J.fcall(ok_1, [J.mc_includes(L_GameCrypt.crLine(L_), "repelled")])
			var _f99 = func(m_13 = null):
				return L_GameCrypt.crPost((m_13.get("uid") if m_13 is Dictionary else J.g(m_13, "uid")), (-1.0))
			J.mc_forEach(st, _f99)
			J.sk(J.gi((C_2.get("rooms") if C_2 is Dictionary else J.g(C_2, "rooms")), 0.0), "tr", ["spikes"])
			if C_2 is Dictionary: C_2["next"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(C_2, "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			J.sk_acc(L_GameData.S, "gold", 10000.0)
			var L2 = L_GameCrypt.cryptNight()
			J.fcall(ok_1, [((not J.t((L2.get("won") if L2 is Dictionary else J.g(L2, "won")))) if (L2 is Array or L2 is Dictionary or (L2 and L2 == L2)) else L2), "robbed"])
			J.fcall(ok_1, [(J.ge(J.g(L_GameData.S, "gold"), ((10000.0 * (1.0 - J.n((C_2.get("share") if C_2 is Dictionary else J.g(C_2, "share"))))) - 1.0)) if J.t(J.lt(J.g(L_GameData.S, "gold"), 10000.0)) else J.lt(J.g(L_GameData.S, "gold"), 10000.0)), "the share at most"])
			J.fcall(eq_1, [J.length_(J.g(J.gi((C_2.get("rooms") if C_2 is Dictionary else J.g(C_2, "rooms")), 0.0), "tr")), 0.0, "a trap broken"])
			J.fcall(ok_1, [(not J.t((C_2.get("streak") if C_2 is Dictionary else J.g(C_2, "streak"))))])
			if L_GameData.S is Dictionary: L_GameData.S["rival"] = J.call_static("Object", "assign", [((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")) if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else {}), {"arc": {"ch": 2.0}}])
			else: J.sk(L_GameData.S, "rival", J.call_static("Object", "assign", [((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")) if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else {}), {"arc": {"ch": 2.0}}]))
			var d = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			while ((not J.eq(L_GameCrypt.crBand(d), "thieves")) and J.lt(d, J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 400.0))):
				d = J.n(d) + 1.0
				pass
			if J.eq(L_GameCrypt.crBand(d), "thieves"):
				if L_GameData.S is Dictionary: L_GameData.S["day"] = d
				else: J.sk(L_GameData.S, "day", d)
				if C_2 is Dictionary: C_2["next"] = d
				else: J.sk(C_2, "next", d)
				var _spare = J.fcall(res, [{"lvl": 3.0}])
				var kept_ = J.json_parse(J.json_stringify(L_GameData.S.reserve))
				for m_t in L_GameData.S.reserve: m_t["charm"] = {"k": "t"}
				L_GameData.S["charms"] = []
				L_GameCrypt.crRobbed({"rooms": []}, {"day": d}, "thieves")
				J.fcall(ok_1, [L_GameData.S.reserve.size() == kept_.size() - 1 and L_GameData.S.charms.size() == 1, "a body stolen, what it wore stays"])
				L_GameData.S["reserve"] = kept_
				L_GameData.S["charms"] = []
				var nn = J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))
				var L3 = L_GameCrypt.cryptNight()
				if (((L3 is Array or L3 is Dictionary or (L3 and L3 == L3)) and not J.t((L3.get("won") if L3 is Dictionary else J.g(L3, "won")))) and J.t((L3.get("stole") if L3 is Dictionary else J.g(L3, "stole")))):
					J.fcall(eq_1, [J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), (J.n(nn) - 1.0), "a body stolen"])
					pass
				pass
			if J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])):
				if C_2 is Dictionary: C_2["next"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
				else: J.sk(C_2, "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
				var _o100 = L_GamePhasesTown.sg()
				var _t101 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
				if _o100 is Dictionary: _o100["next"] = _t101
				else: J.sk(_o100, "next", _t101)
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
				else: J.sk(L_GameData.S, "watches", 0.0)
				var n_3 = J.bor((C_2.get("n") if C_2 is Dictionary else J.g(C_2, "n")), 0.0)
				L_GamePlayer.endDay()
				J.fcall(eq_1, [J.bor((C_2.get("n") if C_2 is Dictionary else J.g(C_2, "n")), 0.0), n_3, "no crypt raid on a siege night"])
				pass
			var _f102 = func(m_14 = null):
				return L_GamePlayer.syncMinion(m_14)
			J.mc_forEach((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f102)
			J.fcall(invariants_1, ["nights"])
		J.fcall(test_1, ["Outcomes at night: repelled pays and may raise a body; robbed takes the share and breaks a trap; thieves take a body; never on a siege night; posts never shatter", _f95])
		var _f103 = func():
			if not J.t(J.fcall(open_1, [])):
				return J.fcall(ok_1, [true])
			var C_3 = L_GameCrypt.crSt()
			J.fcall(ok_1, [J.mc_includes(L_GameCrypt.crWatchWhy(), "No one")])
			if C_3 is Dictionary: C_3["next"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(C_3, "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = 2.0
			else: J.sk(L_GameData.S, "watches", 2.0)
			J.fcall(ok_1, [L_GameCrypt.crWatch()])
			J.fcall(eq_1, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0])
			J.fcall(eq_1, [(C_3.get("watch") if C_3 is Dictionary else J.g(C_3, "watch")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))])
			J.fcall(ok_1, [(not J.t(L_GameCrypt.crWatch()))])
			var L__1 = L_GameCrypt.cryptNight()
			var _f104 = func(x_9 = null):
				return J.mc_test(_RE6, x_9)
			J.fcall(ok_1, [(J.mc_some((L__1.get("lines") if L__1 is Dictionary else J.g(L__1, "lines")), _f104) if (L__1 is Array or L__1 is Dictionary or (L__1 and L__1 == L__1)) else L__1)])
			J.fcall(eq_1, [L_GamePlayer.T_("crWatch"), 1.0])
			J.fcall(ok_1, [(not J.has_key(C_3, "watch"))])
		J.fcall(test_1, ["Standing watch: a watch on the night they come; you fight in the treasure room", _f103])
		var _f105 = func():
			if not J.t(J.fcall(open_1, [])):
				return J.fcall(ok_1, [true])
			var m_15 = J.fcall(res, [])
			if L_GameData.S is Dictionary: L_GameData.S["crypt"] = {"rooms": [{"t": "stair", "tr": ["spikes", "spikes", "nope", "gas"]}, {"t": "bogus"}, {"t": "treasure", "tr": ["mirror"]}], "share": 0.4, "next": 9.0, "junk": 1.0, "log": [{"day": 3.0, "band": "robbers", "won": true, "lines": ["a", 4.0]}, {"band": "x"}]}
			else: J.sk(L_GameData.S, "crypt", {"rooms": [{"t": "stair", "tr": ["spikes", "spikes", "nope", "gas"]}, {"t": "bogus"}, {"t": "treasure", "tr": ["mirror"]}], "share": 0.4, "next": 9.0, "junk": 1.0, "log": [{"day": 3.0, "band": "robbers", "won": true, "lines": ["a", 4.0]}, {"band": "x"}]})
			if m_15 is Dictionary: m_15["post"] = 1.0
			else: J.sk(m_15, "post", 1.0)
			var a_5 = J.fcall(res, [])
			if a_5 is Dictionary: a_5["post"] = 7.0
			else: J.sk(a_5, "post", 7.0)
			var j_2 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			var _f106 = func(r_7 = null):
				return (r_7.get("t") if r_7 is Dictionary else J.g(r_7, "t"))
			J.fcall(eq_1, [J.mc_join(J.mc_map(J.g((j_2.get("crypt") if j_2 is Dictionary else J.g(j_2, "crypt")), "rooms"), _f106)), "stair,treasure"])
			J.fcall(eq_1, [J.mc_join(J.g(J.gi(J.g((j_2.get("crypt") if j_2 is Dictionary else J.g(j_2, "crypt")), "rooms"), 0.0), "tr")), "spikes,gas"])
			J.fcall(eq_1, [J.g((j_2.get("crypt") if j_2 is Dictionary else J.g(j_2, "crypt")), "share"), 0.1])
			J.fcall(ok_1, [(not J.has_key((j_2.get("crypt") if j_2 is Dictionary else J.g(j_2, "crypt")), "junk"))])
			J.fcall(eq_1, [J.length_(J.g((j_2.get("crypt") if j_2 is Dictionary else J.g(j_2, "crypt")), "log")), 1.0])
			J.fcall(eq_1, [J.mc_join(J.g(J.gi(J.g((j_2.get("crypt") if j_2 is Dictionary else J.g(j_2, "crypt")), "log"), 0.0), "lines")), "a"])
			var _f107 = func(x_10 = null):
				return J.eq((x_10.get("uid") if x_10 is Dictionary else J.g(x_10, "uid")), (m_15.get("uid") if m_15 is Dictionary else J.g(m_15, "uid")))
			var jm = J.mc_find((j_2.get("reserve") if j_2 is Dictionary else J.g(j_2, "reserve")), _f107)
			var _f108 = func(x_11 = null):
				return J.eq((x_11.get("uid") if x_11 is Dictionary else J.g(x_11, "uid")), (a_5.get("uid") if a_5 is Dictionary else J.g(a_5, "uid")))
			var ja = J.mc_find((j_2.get("reserve") if j_2 is Dictionary else J.g(j_2, "reserve")), _f108)
			J.fcall(eq_1, [(jm.get("post") if jm is Dictionary else J.g(jm, "post")), 1.0])
			J.fcall(ok_1, [((ja.get("post") if ja is Dictionary else J.g(ja, "post")) == null), "a post past the rooms is dropped"])
			J.sk((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "rooms", [{"t": "stair", "tr": ["spikes"]}, {"t": "treasure", "tr": []}])
			J.sk((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "share", 0.1)
			J.sk((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "log", [{"day": 3.0, "band": "robbers", "won": true, "gold": 50.0, "lines": ["Narrow stair: 3 intruders enter, and no one stands here."]}])
			J.sk((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "next", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if m_15 is Dictionary: m_15["post"] = 0.0
			else: J.sk(m_15, "post", 0.0)
			J.del(a_5, "post")
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
			else: J.sk(L_UiIcons.ui, "tab", "army")
			L_UiIcons.ui["tab"] = "crypt"
			var h_1 = J.fcall(renderAll_1, ["crypt"])
			J.fcall(ok_1, [LT_GameTests.says(h_1, ["The crypt beneath", "Tomb robbers come for your crypt tonight"]), "the page"])
			var c_4 = J.fcall(cdx_1, ["crypt"])
			var _t113 = J.mc_includes(c_4, "Intruders")
			var _t114 = (J.mc_includes(c_4, "Delver heroes") if (_t113 is Array or _t113 is Dictionary or (_t113 and _t113 == _t113)) else _t113)
			J.fcall(ok_1, [(J.mc_includes(c_4, "Mirror of Names") if (_t114 is Array or _t114 is Dictionary or (_t114 and _t114 == _t114)) else _t114), "codex"])
			for x_12 in J.iter(["The crypt beneath", "Narrow stair", "Pit of spikes", "Grave robbers", "Delver heroes", "Tomb robbers come for your crypt tonight.", "Stand watch (a watch)", "Dungeon Keeper", "Repel a party of delver heroes.", "Grave robbers came in the night and were repelled: +50 gold.", "Narrow stair: 3 intruders enter, and no one stands here.", "The night, room by room"]):
				J.fcall(ok_1, [(not J.eq(J.fcall(tr_1, [x_12]), x_12)), ("Turkish: " + J.s(x_12))])
				pass
			J.fcall(invariants_1, ["crypt ui"])
		J.fcall(test_1, ["The save keeps and cleans the crypt; the Army tab shows it; the Codex page and Turkish", _f105])
		var _f115 = func():
			if not J.t(J.fcall(open_1, [])):
				return J.fcall(ok_1, [true])
			var m_16 = J.fcall(res, [])
			if L_GameData.S is Dictionary: L_GameData.S["crypt"] = {"rooms": [{"t": "hall", "tr": []}, {"t": "treasure", "tr": []}], "share": 0.1, "next": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 9.0)}
			else: J.sk(L_GameData.S, "crypt", {"rooms": [{"t": "hall", "tr": []}, {"t": "treasure", "tr": []}], "share": 0.1, "next": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 9.0)})
			if m_16 is Dictionary: m_16["post"] = 0.0
			else: J.sk(m_16, "post", 0.0)
			var _f116 = func(x_13 = null):
				return (not J.eq(x_13, m_16))
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f116)
			else: J.sk(L_GameData.S, "reserve", J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f116))
			if m_16 is Dictionary: m_16["wall"] = true
			else: J.sk(m_16, "wall", true)
			J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m_16)
			var j_3 = L_GamePlayer.normalizeSave(J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])]))
			var _f117 = func(x_14 = null):
				return J.eq((x_14.get("uid") if x_14 is Dictionary else J.g(x_14, "uid")), (m_16.get("uid") if m_16 is Dictionary else J.g(m_16, "uid")))
			J.fcall(eq_1, [J.g(J.mc_find((j_3.get("army") if j_3 is Dictionary else J.g(j_3, "army")), _f117), "post"), 0.0, "kept on the wall"])
			var _f118 = func(x_15 = null):
				return (not J.eq(x_15, m_16))
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f118)
			else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f118))
			J.del(m_16, "wall")
			J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m_16)
			if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_slice((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0, J.m_max_v([0.0, (J.n(L_GamePlayer.slots()) - 1.0)]))
			else: J.sk(L_GameData.S, "army", J.mc_slice((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), 0.0, J.m_max_v([0.0, (J.n(L_GamePlayer.slots()) - 1.0)])))
			L_GamePlayer.syncArmy()
			J.fcall(ok_1, [L_GamePhasesTown.toArmy((m_16.get("uid") if m_16 is Dictionary else J.g(m_16, "uid"))), "called up"])
			J.fcall(ok_1, [((m_16.get("post") if m_16 is Dictionary else J.g(m_16, "post")) == null), "the army leaves its post"])
		J.fcall(test_1, ["A post survives the siege wall and a reload; it is left behind for the army or an apprentice", _f115])
		var _f119 = func():
			if not J.t(J.fcall(open_1, [])):
				return J.fcall(ok_1, [true])
			var _o120 = L_GameCrypt.crSt()
			var _t121 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			if _o120 is Dictionary: _o120["next"] = _t121
			else: J.sk(_o120, "next", _t121)
			L_GameCrypt.CRYPT_ON = false
			var _xs122 = J.exc_save()
			J.fcall(ok_1, [(not J.t(L_GameCrypt.cryptOpen()))])
			pass
			if J.exc == null:
				J.fcall(eq_1, [L_GameCrypt.cryptNight(), null])
				pass
				if J.exc == null:
					if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "army"
					else: J.sk(L_UiIcons.ui, "tab", "army")
					pass
					if J.exc == null:
						J.fcall(ok_1, [(not J.mc_includes(J.fcall(renderAll_1, ["off"]), "The crypt beneath"))])
						pass
			L_GameCrypt.CRYPT_ON = true
			J.exc_restore(_xs122)
		J.fcall(test_1, ["Off: no crypt, no raids", _f119])
	J.fcall(_f64, [])

static var _RE0 = J.re(" the (Paladin|Ranger|Priest|Rogue)$", "")
static var _RE1 = J.re("Pit of spikes takes", "")
static var _RE2 = J.re("disarms the Pit of spikes", "")
static var _RE3 = J.re("Grave-gas", "")
static var _RE4 = J.re("haunt", "")
static var _RE5 = J.re("exorcist silences", "")
static var _RE6 = J.re("^Treasure room", "")
