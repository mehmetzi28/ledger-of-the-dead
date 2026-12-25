# Translated from src/groups/core.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_Core
extends RefCounted

static func _top():
	var _f1 = func():
		var _d2 = J.g(J.builtin("window"), "LOTD_T")
		var test = (_d2.get("test") if _d2 is Dictionary else J.g(_d2, "test"))
		var ok = (_d2.get("ok") if _d2 is Dictionary else J.g(_d2, "ok"))
		var eq = (_d2.get("eq") if _d2 is Dictionary else J.g(_d2, "eq"))
		var _near = (_d2.get("near") if _d2 is Dictionary else J.g(_d2, "near"))
		var finite = (_d2.get("finite") if _d2 is Dictionary else J.g(_d2, "finite"))
		var _fmt = (_d2.get("fmt") if _d2 is Dictionary else J.g(_d2, "fmt"))
		var BAD_TEXT = (_d2.get("BAD_TEXT") if _d2 is Dictionary else J.g(_d2, "BAD_TEXT"))
		var _cleanHTML = (_d2.get("cleanHTML") if _d2 is Dictionary else J.g(_d2, "cleanHTML"))
		var _mulberry32 = (_d2.get("mulberry32") if _d2 is Dictionary else J.g(_d2, "mulberry32"))
		var _seed_ = (_d2.get("seed") if _d2 is Dictionary else J.g(_d2, "seed"))
		var _fix = (_d2.get("fix") if _d2 is Dictionary else J.g(_d2, "fix"))
		var _seq = (_d2.get("seq") if _d2 is Dictionary else J.g(_d2, "seq"))
		var _H = (_d2.get("H") if _d2 is Dictionary else J.g(_d2, "H"))
		var _fresh = (_d2.get("fresh") if _d2 is Dictionary else J.g(_d2, "fresh"))
		var _setLvl = (_d2.get("setLvl") if _d2 is Dictionary else J.g(_d2, "setLvl"))
		var _foe = (_d2.get("foe") if _d2 is Dictionary else J.g(_d2, "foe"))
		var _arena = (_d2.get("arena") if _d2 is Dictionary else J.g(_d2, "arena"))
		var _mkMinion = (_d2.get("mkMinion") if _d2 is Dictionary else J.g(_d2, "mkMinion"))
		var _corpse = (_d2.get("corpse") if _d2 is Dictionary else J.g(_d2, "corpse"))
		var _raiseScene = (_d2.get("raiseScene") if _d2 is Dictionary else J.g(_d2, "raiseScene"))
		var _wear = (_d2.get("wear") if _d2 is Dictionary else J.g(_d2, "wear"))
		var _give = (_d2.get("give") if _d2 is Dictionary else J.g(_d2, "give"))
		var _canon = (_d2.get("canon") if _d2 is Dictionary else J.g(_d2, "canon"))
		var _firstDiff = (_d2.get("firstDiff") if _d2 is Dictionary else J.g(_d2, "firstDiff"))
		var _renderAll = (_d2.get("renderAll") if _d2 is Dictionary else J.g(_d2, "renderAll"))
		var _TABS = (_d2.get("TABS") if _d2 is Dictionary else J.g(_d2, "TABS"))
		var _richState = (_d2.get("richState") if _d2 is Dictionary else J.g(_d2, "richState"))
		var _invariants = (_d2.get("invariants") if _d2 is Dictionary else J.g(_d2, "invariants"))
		var _NODE = (_d2.get("NODE") if _d2 is Dictionary else J.g(_d2, "NODE"))
		var _bossFight = (_d2.get("bossFight") if _d2 is Dictionary else J.g(_d2, "bossFight"))
		var _earn = (_d2.get("earn") if _d2 is Dictionary else J.g(_d2, "earn"))
		var _eventScene = (_d2.get("eventScene") if _d2 is Dictionary else J.g(_d2, "eventScene"))
		var _cursedRun = (_d2.get("cursedRun") if _d2 is Dictionary else J.g(_d2, "cursedRun"))
		var _wonRoom = (_d2.get("wonRoom") if _d2 is Dictionary else J.g(_d2, "wonRoom"))
		var _master = (_d2.get("master") if _d2 is Dictionary else J.g(_d2, "master"))
		var _board = (_d2.get("board") if _d2 is Dictionary else J.g(_d2, "board"))
		var _cdx = (_d2.get("cdx") if _d2 is Dictionary else J.g(_d2, "cdx"))
		var _f3 = func():
			var _f4 = func():
				J.fcall(eq, [(float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)), 7.0])
				J.fcall(eq, [L_GameData.GATE_N, 6.0])
				J.fcall(eq, [L_GameData.ABBEY, 6.0])
				var _f5 = func(D_ = null, i = null):
					J.fcall(eq, [J.length_((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs"))), (7.0 if J.eq(i, L_GameData.ABBEY) else 8.0), (D_.get("name") if D_ is Dictionary else J.g(D_, "name"))])
					var _f6 = func(m = null):
						J.fcall(ok, [J.gi(L_GameData.ROLES, (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))), (J.s((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0))) + " role")])
						J.fcall(ok, [(J.gt((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0)), 0.0) if J.t(J.gt((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)), 0.0)) else J.gt((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)), 0.0)), (J.s((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0))) + " factors")])
					J.mc_forEach((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f6)
					J.fcall(eq, [J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 1.0), "reaper", (J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name"))) + " boss role")])
					if J.eq(i, L_GameData.ABBEY):
						var _f7 = func(m_1 = null):
							return J.eq((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)), "mender")
						J.fcall(eq, [J.length_(J.mc_filter((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f7)), 1.0, "the abbey: one mender"])
						var _f8 = func(m_2 = null):
							return J.eq((m_2[1] if m_2 is Array and m_2.size() > 1 else J.gi(m_2, 1.0)), "reaper")
						J.fcall(eq, [J.length_(J.mc_filter((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f8)), 2.0, "and two reapers"])
						return null
					var _f9 = func(m_3 = null):
						return J.eq((m_3[1] if m_3 is Array and m_3.size() > 1 else J.gi(m_3, 1.0)), "mender")
					J.fcall(eq, [J.length_(J.mc_filter((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), _f9)), 2.0, (J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name"))) + " menders")])
					J.fcall(ok, [J.mc_has(L_GameData.ARMED, J.gi(J.gi((D_.get("mobs") if D_ is Dictionary else J.g(D_, "mobs")), 6.0), 0.0)), (J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name"))) + " gear-bearer")])
				J.mc_forEach(L_GameData.DUNGEONS, _f5)
			var _f10 = func():
				var a = L_GamePlayer.allNames()
				J.fcall(eq, [J.g(J.new_obj("Set", [a]), "size"), (float(a.size()) if a is Array else J.length_(a))])
			var _f11 = func():
				J.fcall(eq, [J.length_(J.call_static("Object", "keys", [L_GameData.ITEM])), 71.0])
				for d in J.iter(J.call_static("Object", "values", [L_GameData.ITEM])):
					J.fcall(ok, [J.gi(L_GameData.SLOTS, (d.get("slot") if d is Dictionary else J.g(d, "slot"))), (J.s((d.get("id") if d is Dictionary else J.g(d, "id"))) + " slot")])
					J.fcall(ok, [(J.lt((d.get("tier") if d is Dictionary else J.g(d, "tier")), (float(L_GameData.TIERS.size()) if L_GameData.TIERS is Array else J.length_(L_GameData.TIERS))) if J.t(J.ge((d.get("tier") if d is Dictionary else J.g(d, "tier")), 0.0)) else J.ge((d.get("tier") if d is Dictionary else J.g(d, "tier")), 0.0)), (J.s((d.get("id") if d is Dictionary else J.g(d, "id"))) + " tier")])
					J.fcall(ok, [((not J.mc_test(BAD_TEXT, (d.get("name") if d is Dictionary else J.g(d, "name")))) if J.t((d.get("name") if d is Dictionary else J.g(d, "name"))) else (d.get("name") if d is Dictionary else J.g(d, "name"))), (J.s((d.get("id") if d is Dictionary else J.g(d, "id"))) + " name")])
					for k in J.keys((d.get("stats") if d is Dictionary else J.g(d, "stats"))):
						J.fcall(ok, [J.gi(L_GameData.STATL, k), ((J.s((d.get("id") if d is Dictionary else J.g(d, "id"))) + " unknown stat ") + J.s(k))])
						J.fcall(finite, [J.gi((d.get("stats") if d is Dictionary else J.g(d, "stats")), k), ((J.s((d.get("id") if d is Dictionary else J.g(d, "id"))) + ".") + J.s(k))])
						J.fcall(ok, [J.ge(J.gi((d.get("stats") if d is Dictionary else J.g(d, "stats")), k), 0.0), (((J.s((d.get("id") if d is Dictionary else J.g(d, "id"))) + ".") + J.s(k)) + " negative")])
						pass
					var _f12 = func(v = null):
						return J.gt(v, 0.0)
					J.fcall(ok, [J.mc_some(J.call_static("Object", "values", [(d.get("stats") if d is Dictionary else J.g(d, "stats"))]), _f12), (J.s((d.get("id") if d is Dictionary else J.g(d, "id"))) + " has no stats")])
					if J.t((d.get("flag") if d is Dictionary else J.g(d, "flag"))):
						J.fcall(ok, [J.gi(L_GameData.FLAGS, (d.get("flag") if d is Dictionary else J.g(d, "flag"))), (J.s((d.get("id") if d is Dictionary else J.g(d, "id"))) + " flag text")])
						pass
					pass
			var _f13 = func():
				for k_1 in J.iter(L_GameData.KINDS):
					var s = 1.0
					var _first14 = true
					while true:
						if not _first14:
							s = J.n(s) + 1.0
							pass
						_first14 = false
						if not (J.lt(s, 7.0)):
							break
						var a_1 = J.g(J.gi(L_GameData.ITEM, ((J.s((J.n(s) - 1.0)) + "-") + J.s(k_1))), "stats")
						var b = J.g(J.gi(L_GameData.ITEM, ((J.s(s) + "-") + J.s(k_1))), "stats")
						var _f15 = func(o = null):
							var _f16 = func(x = null, y = null):
								return J.add(x, y)
							return J.mc_reduce(J.call_static("Object", "values", [o]), _f16, 0.0)
						var sum = _f15
						J.fcall(ok, [J.gt(J.fcall(sum, [b]), J.fcall(sum, [a_1])), ((J.s(k_1) + " set ") + J.s(s))])
						pass
					pass
			var _f17 = func():
				var _f18 = func(D__1 = null, i_1 = null):
					var _f19 = func(m_4 = null):
						var id = J.gi(L_GameData.SIG, (m_4[0] if m_4 is Array and m_4.size() > 0 else J.gi(m_4, 0.0)))
						J.fcall(ok, [(J.gi(L_GameData.ITEM, id) if (id is Array or id is Dictionary or (id and id == id)) else id), (J.s((m_4[0] if m_4 is Array and m_4.size() > 0 else J.gi(m_4, 0.0))) + " has no signature")])
						J.fcall(eq, [J.g(J.gi(L_GameData.ITEM, id), "set"), i_1, (J.s((m_4[0] if m_4 is Array and m_4.size() > 0 else J.gi(m_4, 0.0))) + " signature set")])
					return J.mc_forEach((D__1.get("mobs") if D__1 is Dictionary else J.g(D__1, "mobs")), _f19)
				J.mc_forEach(L_GameData.DUNGEONS, _f18)
			return J.fcall(J.get_global("steps"), [["every gate has 8 enemies (the abbey 7) with known roles and a reaper boss", _f4], ["enemy names are unique across gates and the Tower", _f10], ["71 items, each with a slot, tier and real stats", _f11], ["item stats grow with each gate set", _f13], ["every gate enemy has a signature item from its own gate", _f17]])
		J.fcall(test, ["Data: every gate has 8 enemies (the abbey 7) with known roles and a reaper boss; enemy names are unique across gates and the Tower (and 3 more)", _f3])
		var _f20 = func():
			var _f21 = func():
				var _f22 = func(D__2 = null):
					var _f23 = func(m_5 = null):
						return J.fcall(ok, [J.gi(L_GameSkillsMarket.TROPHY, (m_5[0] if m_5 is Array and m_5.size() > 0 else J.gi(m_5, 0.0))), (m_5[0] if m_5 is Array and m_5.size() > 0 else J.gi(m_5, 0.0))])
					J.mc_forEach((D__2.get("mobs") if D__2 is Dictionary else J.g(D__2, "mobs")), _f23)
					J.fcall(ok, [J.gi(L_GameSkillsMarket.TROPHY, ("b:" + J.s(J.gi((D__2.get("boss") if D__2 is Dictionary else J.g(D__2, "boss")), 0.0)))), J.gi((D__2.get("boss") if D__2 is Dictionary else J.g(D__2, "boss")), 0.0)])
					J.fcall(ok, [J.gt(J.g(J.gi(L_GameSkillsMarket.TROPHY, ("b:" + J.s(J.gi((D__2.get("boss") if D__2 is Dictionary else J.g(D__2, "boss")), 0.0)))), "value"), J.g(J.gi(L_GameSkillsMarket.TROPHY, J.gi(J.gi((D__2.get("mobs") if D__2 is Dictionary else J.g(D__2, "mobs")), 0.0), 0.0)), "value"))])
				J.mc_forEach(L_GameData.DUNGEONS, _f22)
				var _f24 = func(m_6 = null):
					return J.fcall(ok, [J.gi(L_GameSkillsMarket.TROPHY, ("t:" + J.s((m_6[0] if m_6 is Array and m_6.size() > 0 else J.gi(m_6, 0.0))))), (m_6[0] if m_6 is Array and m_6.size() > 0 else J.gi(m_6, 0.0))])
				J.mc_forEach(L_GameData.TW_MOBS, _f24)
				var _f25 = func(n = null):
					return J.fcall(ok, [J.gi(L_GameSkillsMarket.TROPHY, ("b:" + J.s(n))), n])
				J.mc_forEach(L_GameData.TW_BOSS, _f25)
				for k_2 in J.keys(L_GameSkillsMarket.TROPHY):
					J.fcall(ok, [J.gt(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_2), "value"), 0.0), k_2])
					J.fcall(ok, [(not J.mc_test(BAD_TEXT, J.g(J.gi(L_GameSkillsMarket.TROPHY, k_2), "name"))), k_2])
					pass
			var _f26 = func():
				var _f27 = func(n_1 = null):
					return (not J.t(J.gi(L_UiIcons.IC, n_1)))
				var _f28 = func(k_3 = null):
					return (not J.t(J.gi(L_UiIcons.IC, k_3)))
				var miss = J.mc_concat(J.mc_filter(L_GamePlayer.allNames(), _f27), J.mc_filter(J.mc_map(J.call_static("Object", "values", [L_GameData.ITEM]), J.fv(L_UiIcons.iglyph)), _f28))
				var _f29 = func(k_4 = null):
					if not J.t(J.gi(L_UiIcons.IC, k_4)):
						J.mc_push(miss, k_4)
						pass
				J.mc_forEach(["Necromancer", "?", "_"], _f29)
				J.fcall(eq, [(float(miss.size()) if miss is Array else J.length_(miss)), 0.0, ("missing icons: " + J.mc_join(miss, ", "))])
			var _f30 = func():
				var _f31 = func(a_2 = null):
					var _f32 = func(x_1 = null):
						return (x_1.get("id") if x_1 is Dictionary else J.g(x_1, "id"))
					return J.mc_map(a_2, _f32)
				var ids = _f31
				var _f33 = func(a_3 = null, n_2 = null):
					return J.fcall(eq, [J.g(J.new_obj("Set", [a_3]), "size"), (float(a_3.size()) if a_3 is Array else J.length_(a_3)), (J.s(n_2) + " ids")])
				var uniq = _f33
				J.fcall(uniq, [J.fcall(ids, [L_GamePlayer.TITLES]), "title"])
				J.fcall(uniq, [J.fcall(ids, [L_GameSkillsMarket.SKILLS]), "skill"])
				J.fcall(uniq, [J.fcall(ids, [L_GameSkillsMarket.TIPS]), "tip"])
				J.fcall(eq, [(float(L_GameSkillsMarket.SKILLS.size()) if L_GameSkillsMarket.SKILLS is Array else J.length_(L_GameSkillsMarket.SKILLS)), 20.0])
				var _f34 = func(s_1 = null):
					var r = 1.0
					var _first35 = true
					while true:
						if not _first35:
							r = J.n(r) + 1.0
							pass
						_first35 = false
						if not (J.le(r, L_GameSkillsMarket.SK_MAX)):
							break
						J.fcall(ok, [(not J.mc_test(BAD_TEXT, J.mcall(s_1, "desc", [r]))), ((J.s((s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id"))) + " rank ") + J.s(r))])
						pass
					if J.eq((s_1.get("type") if s_1 is Dictionary else J.g(s_1, "type")), "active"):
						J.fcall(ok, [(J.gt((s_1.get("cd") if s_1 is Dictionary else J.g(s_1, "cd")), 0.0) if J.t(J.gt((s_1.get("cost") if s_1 is Dictionary else J.g(s_1, "cost")), 0.0)) else J.gt((s_1.get("cost") if s_1 is Dictionary else J.g(s_1, "cost")), 0.0)), (J.s((s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id"))) + " cost/cd")])
						pass
				J.mc_forEach(L_GameSkillsMarket.SKILLS, _f34)
				var _f36 = func(a_4 = null):
					return J.fcall(ok, [J.gi(L_GameGateRules.BOSS_ABIL, a_4), a_4])
				J.mc_forEach(L_GameGateRules.GATE_ABIL, _f36)
				var _f37 = func(t = null):
					return J.fcall(ok, [((not J.mc_test(BAD_TEXT, J.g(t, "req"))) if J.t((J.g(t, "req") if J.t((t.get("name") if t is Dictionary else J.g(t, "name"))) else (t.get("name") if t is Dictionary else J.g(t, "name")))) else (J.g(t, "req") if J.t((t.get("name") if t is Dictionary else J.g(t, "name"))) else (t.get("name") if t is Dictionary else J.g(t, "name")))), (t.get("id") if t is Dictionary else J.g(t, "id"))])
				J.mc_forEach(L_GamePlayer.TITLES, _f37)
			var _f38 = func():
				var _f39 = func(r_1 = null, i_2 = null):
					var _f40 = func(a_5 = null, b_1 = null):
						return J.add(a_5, b_1)
					return J.fcall(eq, [J.mc_reduce(r_1, _f40, 0.0), 100.0, ("row " + J.s(i_2))])
				J.mc_forEach(L_GameData.TIER_W, _f39)
			var _f41 = func():
				var _f42 = func(a_6 = null, i_3 = null):
					return J.fcall(eq, [(float(a_6.size()) if a_6 is Array else J.length_(a_6)), 7.0, ("table " + J.s(i_3))])
				J.mc_forEach([(L_GameData.DIFF.get("gate") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "gate")), (L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), (L_GameData.DIFF.get("foeAtk") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "foeAtk")), L_GameData.SAFE, L_GameData.REC_BASE, L_GameData.REC_AT, L_GameData.TIER_W, L_GameData.UQ, L_GameData.TM, L_GameData.SET_TIER, L_GameData.NAMES, L_GameData.GATE_RES, L_GameData.GATE_HITS, L_GameGateRules.SET_NAMES, L_GameGateRules.SET_BONUS, L_GameSkillsMarket.TROPHY_VAL, L_GameSkillsMarket.SET_PRICE, L_GameData.RANKS, L_GameData.RK], _f42)
				var _f43 = func(a_7 = null):
					return J.fcall(ok, [(J.lt(a_7, 1.0) if J.t(J.ge(a_7, 0.0)) else J.ge(a_7, 0.0))])
				J.mc_forEach((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), _f43)
				var i_4 = 1.0
				var _first44 = true
				while true:
					if not _first44:
						i_4 = J.n(i_4) + 1.0
						pass
					_first44 = false
					if not (J.lt(i_4, 7.0)):
						break
					J.fcall(ok, [(J.gt(J.g(J.gi(L_GameData.RK, i_4), "unlock"), J.g(J.gi(L_GameData.RK, (J.n(i_4) - 1.0)), "unlock")) if J.t(J.gt(J.gi(L_GameData.SAFE, i_4), J.gi(L_GameData.SAFE, (J.n(i_4) - 1.0)))) else J.gt(J.gi(L_GameData.SAFE, i_4), J.gi(L_GameData.SAFE, (J.n(i_4) - 1.0))))])
					pass
			return J.fcall(J.get_global("steps"), [["every enemy has a trophy, and boss hearts are worth more", _f21], ["every enemy, item and the player has an icon", _f26], ["titles, skills, tips and boss moves have unique ids and readable text", _f30], ["tier weights add up to 100", _f38], ["difficulty tables have one entry per gate", _f41]])
		J.fcall(test, ["Data: every enemy has a trophy, and boss hearts are worth more; every enemy, item and the player has an icon (and 3 more)", _f20])
	J.fcall(_f1, [])
	var _f45 = func():
		var _d46 = J.g(J.builtin("window"), "LOTD_T")
		var test_1 = (_d46.get("test") if _d46 is Dictionary else J.g(_d46, "test"))
		var ok_1 = (_d46.get("ok") if _d46 is Dictionary else J.g(_d46, "ok"))
		var eq_1 = (_d46.get("eq") if _d46 is Dictionary else J.g(_d46, "eq"))
		var near_1 = (_d46.get("near") if _d46 is Dictionary else J.g(_d46, "near"))
		var _finite_1 = (_d46.get("finite") if _d46 is Dictionary else J.g(_d46, "finite"))
		var _fmt_1 = (_d46.get("fmt") if _d46 is Dictionary else J.g(_d46, "fmt"))
		var _BAD_TEXT_1 = (_d46.get("BAD_TEXT") if _d46 is Dictionary else J.g(_d46, "BAD_TEXT"))
		var _cleanHTML_1 = (_d46.get("cleanHTML") if _d46 is Dictionary else J.g(_d46, "cleanHTML"))
		var _mulberry32_1 = (_d46.get("mulberry32") if _d46 is Dictionary else J.g(_d46, "mulberry32"))
		var _seed__1 = (_d46.get("seed") if _d46 is Dictionary else J.g(_d46, "seed"))
		var _fix_1 = (_d46.get("fix") if _d46 is Dictionary else J.g(_d46, "fix"))
		var _seq_1 = (_d46.get("seq") if _d46 is Dictionary else J.g(_d46, "seq"))
		var _H_1 = (_d46.get("H") if _d46 is Dictionary else J.g(_d46, "H"))
		var _fresh_1 = (_d46.get("fresh") if _d46 is Dictionary else J.g(_d46, "fresh"))
		var _setLvl_1 = (_d46.get("setLvl") if _d46 is Dictionary else J.g(_d46, "setLvl"))
		var foe_1 = (_d46.get("foe") if _d46 is Dictionary else J.g(_d46, "foe"))
		var arena_1 = (_d46.get("arena") if _d46 is Dictionary else J.g(_d46, "arena"))
		var mkMinion_1 = (_d46.get("mkMinion") if _d46 is Dictionary else J.g(_d46, "mkMinion"))
		var _corpse_1 = (_d46.get("corpse") if _d46 is Dictionary else J.g(_d46, "corpse"))
		var _raiseScene_1 = (_d46.get("raiseScene") if _d46 is Dictionary else J.g(_d46, "raiseScene"))
		var wear_1 = (_d46.get("wear") if _d46 is Dictionary else J.g(_d46, "wear"))
		var _give_1 = (_d46.get("give") if _d46 is Dictionary else J.g(_d46, "give"))
		var _canon_1 = (_d46.get("canon") if _d46 is Dictionary else J.g(_d46, "canon"))
		var _firstDiff_1 = (_d46.get("firstDiff") if _d46 is Dictionary else J.g(_d46, "firstDiff"))
		var _renderAll_1 = (_d46.get("renderAll") if _d46 is Dictionary else J.g(_d46, "renderAll"))
		var _TABS_1 = (_d46.get("TABS") if _d46 is Dictionary else J.g(_d46, "TABS"))
		var _richState_1 = (_d46.get("richState") if _d46 is Dictionary else J.g(_d46, "richState"))
		var _invariants_1 = (_d46.get("invariants") if _d46 is Dictionary else J.g(_d46, "invariants"))
		var _NODE_1 = (_d46.get("NODE") if _d46 is Dictionary else J.g(_d46, "NODE"))
		var _bossFight_1 = (_d46.get("bossFight") if _d46 is Dictionary else J.g(_d46, "bossFight"))
		var _earn_1 = (_d46.get("earn") if _d46 is Dictionary else J.g(_d46, "earn"))
		var _eventScene_1 = (_d46.get("eventScene") if _d46 is Dictionary else J.g(_d46, "eventScene"))
		var _cursedRun_1 = (_d46.get("cursedRun") if _d46 is Dictionary else J.g(_d46, "cursedRun"))
		var _wonRoom_1 = (_d46.get("wonRoom") if _d46 is Dictionary else J.g(_d46, "wonRoom"))
		var _master_1 = (_d46.get("master") if _d46 is Dictionary else J.g(_d46, "master"))
		var _board_1 = (_d46.get("board") if _d46 is Dictionary else J.g(_d46, "board"))
		var _cdx_1 = (_d46.get("cdx") if _d46 is Dictionary else J.g(_d46, "cdx"))
		var _f47 = func():
			var _f48 = func():
				var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				J.fcall(eq_1, [(P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), 1.0])
				J.fcall(eq_1, [(P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 3.0])
				J.fcall(eq_1, [(P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 0.0])
				J.fcall(eq_1, [J.g((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "strength"), 4.0])
				J.fcall(eq_1, [J.g((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "constitution"), 4.0])
				J.fcall(eq_1, [J.g((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "intelligence"), 4.0])
				J.fcall(eq_1, [J.g((P_.get("stats") if P_ is Dictionary else J.g(P_, "stats")), "will"), 4.0])
				J.fcall(eq_1, [L_GamePlayer.pMax(), 48.0])
				J.fcall(eq_1, [(P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()])
				J.fcall(eq_1, [(P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()])
				J.fcall(eq_1, [L_GamePlayer.pAtk(), 13.0])
				J.fcall(eq_1, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), L_GameData.WATCHES])
				J.fcall(eq_1, [J.g(L_GameData.S, "gold"), 0.0])
				J.fcall(eq_1, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0])
			var _f49 = func():
				var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				var h = L_GamePlayer.pMax()
				var m_7 = L_GamePlayer.pMana()
				var a_8 = L_GamePlayer.pAtk()
				L_GamePlayer.alloc("constitution")
				J.fcall(eq_1, [L_GamePlayer.pMax(), J.add(h, L_GamePlayer.CON_HP)])
				J.fcall(eq_1, [(P__1.get("hp") if P__1 is Dictionary else J.g(P__1, "hp")), J.add(h, L_GamePlayer.CON_HP)])
				J.fcall(eq_1, [L_GamePlayer.CON_HP, 5.0])
				L_GamePlayer.alloc("intelligence")
				J.fcall(eq_1, [L_GamePlayer.pMana(), J.add(m_7, 6.0)])
				J.fcall(eq_1, [(P__1.get("mana") if P__1 is Dictionary else J.g(P__1, "mana")), J.add(m_7, 6.0)])
				L_GamePlayer.alloc("strength")
				J.fcall(eq_1, [L_GamePlayer.pAtk(), J.m_round(J.add(a_8, 2.2))])
				J.fcall(eq_1, [(P__1.get("pts") if P__1 is Dictionary else J.g(P__1, "pts")), 0.0])
				L_GamePlayer.alloc("will")
				J.fcall(eq_1, [J.g((P__1.get("stats") if P__1 is Dictionary else J.g(P__1, "stats")), "will"), 4.0, "no points left"])
			var _f50 = func():
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts", 3.0)
				J.fcall(arena_1, [[J.fcall(foe_1, [])]])
				L_GamePlayer.alloc("strength")
				J.fcall(eq_1, [J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "strength"), 4.0])
				J.fcall(eq_1, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts"), 3.0])
			var _f51 = func():
				var P__2 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__2 is Dictionary: P__2["pts"] = 20.0
				else: J.sk(P__2, "pts", 20.0)
				if P__2 is Dictionary: P__2["debuff"] = true
				else: J.sk(P__2, "debuff", true)
				J.sk((P__2.get("skills") if P__2 is Dictionary else J.g(P__2, "skills")), "bonearmor", 3.0)
				if P__2 is Dictionary: P__2["hp"] = L_GamePlayer.pMax()
				else: J.sk(P__2, "hp", L_GamePlayer.pMax())
				var i_5 = 0.0
				var _first52 = true
				while true:
					if not _first52:
						i_5 = J.n(i_5) + 1.0
						pass
					_first52 = false
					if not (J.lt(i_5, 6.0)):
						break
					var h_1 = L_GamePlayer.pMax()
					var hp = (P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp"))
					L_GamePlayer.alloc("constitution")
					J.fcall(ok_1, [J.le((P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), L_GamePlayer.pMax()), "HP above max"])
					J.fcall(eq_1, [(P__2.get("hp") if P__2 is Dictionary else J.g(P__2, "hp")), J.add(hp, (J.n(L_GamePlayer.pMax()) - J.n(h_1)))])
					pass
				L_GamePlayer.checkTitles()
				J.sk(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), "t50", 1.0)
				L_GamePlayer.wearTitle("t50")
				if P__2 is Dictionary: P__2["mana"] = L_GamePlayer.pMana()
				else: J.sk(P__2, "mana", L_GamePlayer.pMana())
				var i_6 = 0.0
				var _first53 = true
				while true:
					if not _first53:
						i_6 = J.n(i_6) + 1.0
						pass
					_first53 = false
					if not (J.lt(i_6, 6.0)):
						break
					L_GamePlayer.alloc("intelligence")
					J.fcall(ok_1, [J.le((P__2.get("mana") if P__2 is Dictionary else J.g(P__2, "mana")), L_GamePlayer.pMana()), "mana above max"])
					J.fcall(eq_1, [(P__2.get("mana") if P__2 is Dictionary else J.g(P__2, "mana")), L_GamePlayer.pMana()])
					pass
				var m_8 = J.fcall(mkMinion_1, [{"lvl": 5.0}])
				var mh = (m_8.get("maxHp") if m_8 is Dictionary else J.g(m_8, "maxHp"))
				L_GamePlayer.alloc("will")
				L_GamePlayer.alloc("will")
				J.fcall(ok_1, [J.gt((m_8.get("maxHp") if m_8 is Dictionary else J.g(m_8, "maxHp")), mh), "Will reaches the army"])
				L_GamePlayer.alloc("bogus")
				J.fcall(eq_1, [J.g((P__2.get("stats") if P__2 is Dictionary else J.g(P__2, "stats")), "bogus"), null])
			var _f54 = func():
				var base = L_GamePlayer.pMax()
				J.fcall(wear_1, ["0-aa"])
				J.fcall(eq_1, [L_GamePlayer.pMax(), J.add(base, J.g(J.g(J.gi(L_GameData.ITEM, "0-aa"), "stats"), "hp"))])
				J.sk((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), "armor", null)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "debuff", true)
				J.fcall(eq_1, [L_GamePlayer.pMax(), base])
				J.del((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "debuff")
				J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills"), "bonearmor", 3.0)
				J.fcall(eq_1, [L_GamePlayer.pMax(), J.m_round((J.n(base) * 1.18))])
			return J.fcall(J.get_global("steps"), [["a new game starts at level 1 with 3 points, full HP and mana", _f48], ["spending points raises the right numbers and current HP/mana", _f49], ["points cannot be spent in battle", _f50], ["a point never lifts HP or mana above a scaled max (bug found by the fuzzer)", _f51], ["gear adds to stats, an old saved dawn debuff no longer cuts HP, Bone Armor adds 6% per rank", _f54]])
		J.fcall(test_1, ["Stats: a new game starts at level 1 with 3 points, full HP and mana; spending points raises the right numbers and current HP/mana (and 3 more)", _f47])
		var _f55 = func():
			J.fcall(eq_1, [L_GamePlayer.slots(), 2.0])
			J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 9.0)
			J.fcall(eq_1, [str([L_GamePlayer.host(), L_GamePlayer.slots(), L_GamePlayer.hostK()]), str([4.0, 3.0, 1.28])])
			J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", 10.0)
			J.fcall(eq_1, [str([L_GamePlayer.host(), L_GamePlayer.slots(), L_GamePlayer.hostK()]), str([6.0, 4.0, 1.56])])
			J.sk(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "stats"), "will", 99.0)
			J.fcall(eq_1, [str([L_GamePlayer.host(), L_GamePlayer.slots(), L_GamePlayer.hostK()]), str([10.0, 6.0, 2.12])])
			var m: Dictionary = J.fcall(mkMinion_1, [{"lvl": 9.0}])
			var was: Array = [m.maxHp, m.atk]
			J.sk(L_GameData.S, "build", {"crypt": 2.0})
			L_GamePlayer.syncArmy()
			J.fcall(eq_1, [str([L_GamePlayer.host(), L_GamePlayer.slots(), L_GamePlayer.hostK()]), str([12.0, 6.0, 2.4]), "the Crypt: no more places, stronger dead"])
			J.fcall(eq_1, [m.maxHp > was[0] and m.atk > was[1], true])
		J.fcall(test_1, ["Stats: Will (2.5 a point), levels (4) and the Crypt make a host; every second of it is a place, up to six, and all of it makes the minions stronger", _f55])
		var _f56 = func():
			var _f57 = func():
				var P__3 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				var st = (P__3.get("stats") if P__3 is Dictionary else J.g(P__3, "stats"))
				if st is Dictionary: st["strength"] = 10.0
				else: J.sk(st, "strength", 10.0)
				J.fcall(near_1, [L_GamePlayer.critChance(), 0.15, 1.0e-9])
				J.fcall(eq_1, [L_GamePlayer.strPen(), 0.05])
				if st is Dictionary: st["strength"] = 11.0
				else: J.sk(st, "strength", 11.0)
				J.fcall(eq_1, [L_GamePlayer.strPen(), 0.05, "one percent per 2 points"])
				if st is Dictionary: st["strength"] = 200.0
				else: J.sk(st, "strength", 200.0)
				J.fcall(eq_1, [L_GamePlayer.strCrit(), L_GamePlayer.STR_CRIT_CAP])
				J.fcall(eq_1, [L_GamePlayer.strPen(), J.div(J.n(L_GamePlayer.STR_PEN_CAP), 100.0)])
				if st is Dictionary: st["constitution"] = 10.0
				else: J.sk(st, "constitution", 10.0)
				J.fcall(near_1, [L_GamePlayer.conDr(), 2.5, 1.0e-9])
				J.fcall(near_1, [L_GamePlayer.conHeal(), 15.0, 1.0e-9])
				if st is Dictionary: st["constitution"] = 200.0
				else: J.sk(st, "constitution", 200.0)
				J.fcall(eq_1, [L_GamePlayer.conDr(), L_GamePlayer.CON_DR_CAP])
				J.fcall(eq_1, [L_GamePlayer.conHeal(), L_GamePlayer.CON_HEAL_CAP])
				J.fcall(eq_1, [L_GamePlayer.pDr(), J.m_min_v([L_GamePlayer.DR_CAP, J.add(L_GameFaithStory.xb("drp"), L_GamePlayer.CON_DR_CAP)])])
				if st is Dictionary: st["intelligence"] = 20.0
				else: J.sk(st, "intelligence", 20.0)
				J.fcall(near_1, [L_GamePlayer.skMul(), 1.4, 1.0e-9])
				if st is Dictionary: st["intelligence"] = 4.0
				else: J.sk(st, "intelligence", 4.0)
				J.fcall(eq_1, [L_GamePlayer.pSiph(), J.m_round(J.add((6.0 + (4.0 * 2.8)), (P__3.get("lvl") if P__3 is Dictionary else J.g(P__3, "lvl"))))])
				J.fcall(eq_1, [L_GamePlayer.pWard(), J.m_round(((10.0 + 12.0) + (J.n((P__3.get("lvl") if P__3 is Dictionary else J.g(P__3, "lvl"))) * 1.5)))])
				if st is Dictionary: st["strength"] = 4.0
				else: J.sk(st, "strength", 4.0)
				if st is Dictionary: st["constitution"] = 0.0
				else: J.sk(st, "constitution", 0.0)
				J.fcall(arena_1, [[J.fcall(foe_1, [{"hp": 999.0}])]])
				var hp0 = (P__3.get("hp") if P__3 is Dictionary else J.g(P__3, "hp"))
				if P__3 is Dictionary: P__3["hp"] = 10.0
				else: J.sk(P__3, "hp", 10.0)
				L_GameRuns.hurtAlly(P__3, 100.0)
				J.fcall(eq_1, [(P__3.get("hp") if P__3 is Dictionary else J.g(P__3, "hp")), 0.0, "no Constitution: full damage"])
				if P__3 is Dictionary: P__3["hp"] = hp0
				else: J.sk(P__3, "hp", hp0)
				if st is Dictionary: st["constitution"] = 10.0
				else: J.sk(st, "constitution", 10.0)
				if P__3 is Dictionary: P__3["hp"] = 500.0
				else: J.sk(P__3, "hp", 500.0)
				L_GameRuns.hurtAlly(P__3, 100.0)
				J.fcall(eq_1, [(P__3.get("hp") if P__3 is Dictionary else J.g(P__3, "hp")), (500.0 - J.m_round((100.0 * (1.0 - J.div(J.n(L_GamePlayer.pDr()), 100.0))))), "Constitution cuts damage taken"])
				if P__3 is Dictionary: P__3["hp"] = 1.0
				else: J.sk(P__3, "hp", 1.0)
				var h_2 = L_GameRuns.healAlly(P__3, 20.0)
				J.fcall(eq_1, [h_2, J.m_round((20.0 * 1.15)), "+15% healing received"])
				if st is Dictionary: st["strength"] = 10.0
				else: J.sk(st, "strength", 10.0)
				if st is Dictionary: st["intelligence"] = 10.0
				else: J.sk(st, "intelligence", 10.0)
				J.fcall(near_1, [L_GamePlayer.statMinion(), ((10.0 * J.n(L_GamePlayer.STR_MINION)) + (10.0 * J.n(L_GamePlayer.INT_MINION))), 1.0e-9])
				var m_9 = J.fcall(mkMinion_1, [{"lvl": 5.0}])
				var a0 = (m_9.get("atk") if m_9 is Dictionary else J.g(m_9, "atk"))
				if st is Dictionary: st["strength"] = 30.0
				else: J.sk(st, "strength", 30.0)
				L_GamePlayer.syncMinion(m_9)
				J.fcall(ok_1, [J.gt((m_9.get("atk") if m_9 is Dictionary else J.g(m_9, "atk")), a0), "Strength reaches the army"])
				if st is Dictionary: st["strength"] = 0.0
				else: J.sk(st, "strength", 0.0)
				if st is Dictionary: st["intelligence"] = 0.0
				else: J.sk(st, "intelligence", 0.0)
				L_GamePlayer.syncMinion(m_9)
				var a1 = (m_9.get("atk") if m_9 is Dictionary else J.g(m_9, "atk"))
				if st is Dictionary: st["intelligence"] = 50.0
				else: J.sk(st, "intelligence", 50.0)
				L_GamePlayer.syncMinion(m_9)
				J.fcall(near_1, [J.div(J.n((m_9.get("atk") if m_9 is Dictionary else J.g(m_9, "atk"))), J.n(a1)), (1.0 + J.div((50.0 * J.n(L_GamePlayer.INT_MINION)), 100.0)), 0.1, "Intelligence: minion attack"])
				if st is Dictionary: st["constitution"] = 0.0
				else: J.sk(st, "constitution", 0.0)
				L_GamePlayer.syncMinion(m_9)
				var h0 = (m_9.get("maxHp") if m_9 is Dictionary else J.g(m_9, "maxHp"))
				if st is Dictionary: st["constitution"] = 40.0
				else: J.sk(st, "constitution", 40.0)
				J.fcall(eq_1, [L_GamePlayer.conMinion(), (40.0 * J.n(L_GamePlayer.CON_MINION))])
				L_GamePlayer.syncMinion(m_9)
				J.fcall(near_1, [J.div(J.n((m_9.get("maxHp") if m_9 is Dictionary else J.g(m_9, "maxHp"))), J.n(h0)), (1.0 + J.div((40.0 * J.n(L_GamePlayer.CON_MINION)), 100.0)), 0.05, "Constitution: minion max HP"])
				J.fcall(ok_1, [J.le((m_9.get("hp") if m_9 is Dictionary else J.g(m_9, "hp")), (m_9.get("maxHp") if m_9 is Dictionary else J.g(m_9, "maxHp")))])
				if st is Dictionary: st["constitution"] = (-5.0)
				else: J.sk(st, "constitution", (-5.0))
				J.fcall(eq_1, [L_GamePlayer.conMinion(), 0.0, "never below zero"])
			var _f58 = func():
				var _f59 = func(_p0 = null):
					var l = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
					var r_2 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
					J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl", l)
					J.fcall(eq_1, [L_GamePlayer.pRankI(), r_2, ("level " + J.s(l))])
				J.mc_forEach([[1.0, 0.0], [4.0, 1.0], [8.0, 2.0], [12.0, 3.0], [17.0, 4.0], [23.0, 5.0], [60.0, 5.0]], _f59)
			return J.fcall(J.get_global("steps"), [["Strength adds crit and armor piercing, Constitution damage reduction and healing, Intelligence skill damage, each capped; Strength and Intelligence raise minion attack, Constitution minion HP", _f57], ["rank letter follows level", _f58]])
		J.fcall(test_1, ["Stats: Strength adds crit and armor piercing, Constitution damage reduction and healing, Intelligence skill damage, each capped; Strength and Intelligence raise minion attack, Constitution minion HP (and 1 more)", _f56])
	J.fcall(_f45, [])
	var _f60 = func():
		var _d61 = J.g(J.builtin("window"), "LOTD_T")
		var test_2 = (_d61.get("test") if _d61 is Dictionary else J.g(_d61, "test"))
		var ok_2 = (_d61.get("ok") if _d61 is Dictionary else J.g(_d61, "ok"))
		var eq_2 = (_d61.get("eq") if _d61 is Dictionary else J.g(_d61, "eq"))
		var _near_2 = (_d61.get("near") if _d61 is Dictionary else J.g(_d61, "near"))
		var _finite_2 = (_d61.get("finite") if _d61 is Dictionary else J.g(_d61, "finite"))
		var _fmt_2 = (_d61.get("fmt") if _d61 is Dictionary else J.g(_d61, "fmt"))
		var _BAD_TEXT_2 = (_d61.get("BAD_TEXT") if _d61 is Dictionary else J.g(_d61, "BAD_TEXT"))
		var _cleanHTML_2 = (_d61.get("cleanHTML") if _d61 is Dictionary else J.g(_d61, "cleanHTML"))
		var _mulberry32_2 = (_d61.get("mulberry32") if _d61 is Dictionary else J.g(_d61, "mulberry32"))
		var _seed__2 = (_d61.get("seed") if _d61 is Dictionary else J.g(_d61, "seed"))
		var _fix_2 = (_d61.get("fix") if _d61 is Dictionary else J.g(_d61, "fix"))
		var _seq_2 = (_d61.get("seq") if _d61 is Dictionary else J.g(_d61, "seq"))
		var _H_2 = (_d61.get("H") if _d61 is Dictionary else J.g(_d61, "H"))
		var _fresh_2 = (_d61.get("fresh") if _d61 is Dictionary else J.g(_d61, "fresh"))
		var _setLvl_2 = (_d61.get("setLvl") if _d61 is Dictionary else J.g(_d61, "setLvl"))
		var foe_2 = (_d61.get("foe") if _d61 is Dictionary else J.g(_d61, "foe"))
		var _arena_2 = (_d61.get("arena") if _d61 is Dictionary else J.g(_d61, "arena"))
		var mkMinion_2 = (_d61.get("mkMinion") if _d61 is Dictionary else J.g(_d61, "mkMinion"))
		var _corpse_2 = (_d61.get("corpse") if _d61 is Dictionary else J.g(_d61, "corpse"))
		var _raiseScene_2 = (_d61.get("raiseScene") if _d61 is Dictionary else J.g(_d61, "raiseScene"))
		var _wear_2 = (_d61.get("wear") if _d61 is Dictionary else J.g(_d61, "wear"))
		var _give_2 = (_d61.get("give") if _d61 is Dictionary else J.g(_d61, "give"))
		var _canon_2 = (_d61.get("canon") if _d61 is Dictionary else J.g(_d61, "canon"))
		var _firstDiff_2 = (_d61.get("firstDiff") if _d61 is Dictionary else J.g(_d61, "firstDiff"))
		var _renderAll_2 = (_d61.get("renderAll") if _d61 is Dictionary else J.g(_d61, "renderAll"))
		var _TABS_2 = (_d61.get("TABS") if _d61 is Dictionary else J.g(_d61, "TABS"))
		var _richState_2 = (_d61.get("richState") if _d61 is Dictionary else J.g(_d61, "richState"))
		var _invariants_2 = (_d61.get("invariants") if _d61 is Dictionary else J.g(_d61, "invariants"))
		var _NODE_2 = (_d61.get("NODE") if _d61 is Dictionary else J.g(_d61, "NODE"))
		var _bossFight_2 = (_d61.get("bossFight") if _d61 is Dictionary else J.g(_d61, "bossFight"))
		var _earn_2 = (_d61.get("earn") if _d61 is Dictionary else J.g(_d61, "earn"))
		var _eventScene_2 = (_d61.get("eventScene") if _d61 is Dictionary else J.g(_d61, "eventScene"))
		var _cursedRun_2 = (_d61.get("cursedRun") if _d61 is Dictionary else J.g(_d61, "cursedRun"))
		var _wonRoom_2 = (_d61.get("wonRoom") if _d61 is Dictionary else J.g(_d61, "wonRoom"))
		var _master_2 = (_d61.get("master") if _d61 is Dictionary else J.g(_d61, "master"))
		var _board_2 = (_d61.get("board") if _d61 is Dictionary else J.g(_d61, "board"))
		var _cdx_2 = (_d61.get("cdx") if _d61 is Dictionary else J.g(_d61, "cdx"))
		var _f62 = func():
			var _f63 = func():
				J.fcall(eq_2, [J.fcall(L_GameData.need, [1.0]), 64.0])
				var l_1 = 1.0
				var _first64 = true
				while true:
					if not _first64:
						l_1 = J.n(l_1) + 1.0
						pass
					_first64 = false
					if not (J.lt(l_1, 80.0)):
						break
					J.fcall(ok_2, [J.gt(J.fcall(L_GameData.need, [J.add(l_1, 1.0)]), J.fcall(L_GameData.need, [l_1]))])
					pass
			var _f65 = func():
				var P__4 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__4 is Dictionary: P__4["hp"] = 1.0
				else: J.sk(P__4, "hp", 1.0)
				if P__4 is Dictionary: P__4["mana"] = 0.0
				else: J.sk(P__4, "mana", 0.0)
				var ups = L_GamePlayer.addXp(J.fcall(L_GameData.need, [1.0]))
				J.fcall(eq_2, [ups, 1.0])
				J.fcall(eq_2, [(P__4.get("lvl") if P__4 is Dictionary else J.g(P__4, "lvl")), 2.0])
				J.fcall(eq_2, [(P__4.get("xp") if P__4 is Dictionary else J.g(P__4, "xp")), 0.0])
				J.fcall(eq_2, [(P__4.get("pts") if P__4 is Dictionary else J.g(P__4, "pts")), 6.0])
				J.fcall(eq_2, [(P__4.get("sp") if P__4 is Dictionary else J.g(P__4, "sp")), 1.0])
				J.fcall(eq_2, [(P__4.get("hp") if P__4 is Dictionary else J.g(P__4, "hp")), L_GamePlayer.pMax()])
				J.fcall(eq_2, [(P__4.get("mana") if P__4 is Dictionary else J.g(P__4, "mana")), L_GamePlayer.pMana()])
			var _f66 = func():
				var P__5 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				var t_1 = 0.0
				var l_2 = 1.0
				var _first67 = true
				while true:
					if not _first67:
						l_2 = J.n(l_2) + 1.0
						pass
					_first67 = false
					if not (J.lt(l_2, 6.0)):
						break
					t_1 = J.add(t_1, J.fcall(L_GameData.need, [l_2]))
					pass
				var ups_1 = L_GamePlayer.addXp(J.add(t_1, 5.0))
				J.fcall(eq_2, [ups_1, 5.0])
				J.fcall(eq_2, [(P__5.get("lvl") if P__5 is Dictionary else J.g(P__5, "lvl")), 6.0])
				J.fcall(eq_2, [(P__5.get("xp") if P__5 is Dictionary else J.g(P__5, "xp")), 5.0])
				J.fcall(eq_2, [(P__5.get("sp") if P__5 is Dictionary else J.g(P__5, "sp")), 5.0])
			var _f68 = func():
				L_GamePlayer.addXp(J.fcall(L_GameData.need, [1.0]))
				var _f69 = func(n_3 = null):
					return J.mc_test(_RE0, (n_3.get("m") if n_3 is Dictionary else J.g(n_3, "m")))
				J.fcall(ok_2, [J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f69), "level 2 names Bone Spear"])
			var _f70 = func():
				var m_10 = J.fcall(mkMinion_2, [{}])
				L_GamePlayer.minionXp(m_10, 10000000.0)
				J.fcall(eq_2, [(m_10.get("lvl") if m_10 is Dictionary else J.g(m_10, "lvl")), 3.0])
				J.fcall(ok_2, [J.lt((m_10.get("xp") if m_10 is Dictionary else J.g(m_10, "xp")), L_GameData.mneed(3.0))])
				J.fcall(eq_2, [L_GamePlayer.minionXp(m_10, 10000000.0), 0.0])
			return J.fcall(J.get_global("steps"), [["the curve rises every level", _f63], ["leveling gives 3 stat points, 1 skill point and refills HP/mana", _f65], ["a big gain rolls over several levels", _f66], ["a new skill unlocking is announced", _f68], ["minions level up to your level + 2 and no further", _f70]])
		J.fcall(test_2, ["XP: the curve rises every level; leveling gives 3 stat points, 1 skill point and refills HP/mana; a big gain rolls over several levels (and 2 more)", _f62])
		var _f71 = func():
			var e = J.fcall(foe_2, [{"lvl": 5.0}])
			var b_2 = L_GameRuns.killXp(e)
			J.fcall(ok_2, [J.gt(L_GameRuns.killXp(J.fcall(foe_2, [{"lvl": 6.0}])), b_2)])
			J.fcall(ok_2, [J.gt(L_GameRuns.killXp(J.fcall(foe_2, [{"lvl": 5.0, "rankI": 2.0}])), b_2)])
			J.fcall(eq_2, [L_GameRuns.killXp(J.fcall(foe_2, [{"lvl": 5.0, "boss": true}])), J.m_round(((4.0 + 12.5) * 2.5))])
			J.fcall(ok_2, [J.gt(L_GameRuns.killXp(J.fcall(foe_2, [{"lvl": 5.0, "elite": true}])), b_2)])
			J.fcall(ok_2, [J.gt(L_GameRuns.killXp(J.fcall(foe_2, [{"lvl": 5.0, "tw": 12.0}])), b_2)])
			if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 1.0
			else: J.sk(L_GameData.S, "ngp", 1.0)
			J.fcall(eq_2, [L_GameRuns.killXp(e), J.m_round((16.5 * (1.0 + L_GameData.NGP_REWARD)))])
		J.fcall(test_2, ["XP: kill XP grows with level, rank, boss, elite, tower floor and NG+", _f71])
	J.fcall(_f60, [])
	var _f72 = func():
		var _d73 = J.g(J.builtin("window"), "LOTD_T")
		var test_3 = (_d73.get("test") if _d73 is Dictionary else J.g(_d73, "test"))
		var ok_3 = (_d73.get("ok") if _d73 is Dictionary else J.g(_d73, "ok"))
		var eq_3 = (_d73.get("eq") if _d73 is Dictionary else J.g(_d73, "eq"))
		var _near_3 = (_d73.get("near") if _d73 is Dictionary else J.g(_d73, "near"))
		var _finite_3 = (_d73.get("finite") if _d73 is Dictionary else J.g(_d73, "finite"))
		var _fmt_3 = (_d73.get("fmt") if _d73 is Dictionary else J.g(_d73, "fmt"))
		var _BAD_TEXT_3 = (_d73.get("BAD_TEXT") if _d73 is Dictionary else J.g(_d73, "BAD_TEXT"))
		var _cleanHTML_3 = (_d73.get("cleanHTML") if _d73 is Dictionary else J.g(_d73, "cleanHTML"))
		var _mulberry32_3 = (_d73.get("mulberry32") if _d73 is Dictionary else J.g(_d73, "mulberry32"))
		var _seed__3 = (_d73.get("seed") if _d73 is Dictionary else J.g(_d73, "seed"))
		var fix_3 = (_d73.get("fix") if _d73 is Dictionary else J.g(_d73, "fix"))
		var _seq_3 = (_d73.get("seq") if _d73 is Dictionary else J.g(_d73, "seq"))
		var _H_3 = (_d73.get("H") if _d73 is Dictionary else J.g(_d73, "H"))
		var _fresh_3 = (_d73.get("fresh") if _d73 is Dictionary else J.g(_d73, "fresh"))
		var setLvl_3 = (_d73.get("setLvl") if _d73 is Dictionary else J.g(_d73, "setLvl"))
		var foe_3 = (_d73.get("foe") if _d73 is Dictionary else J.g(_d73, "foe"))
		var arena_3 = (_d73.get("arena") if _d73 is Dictionary else J.g(_d73, "arena"))
		var _mkMinion_3 = (_d73.get("mkMinion") if _d73 is Dictionary else J.g(_d73, "mkMinion"))
		var corpse_3 = (_d73.get("corpse") if _d73 is Dictionary else J.g(_d73, "corpse"))
		var raiseScene_3 = (_d73.get("raiseScene") if _d73 is Dictionary else J.g(_d73, "raiseScene"))
		var _wear_3 = (_d73.get("wear") if _d73 is Dictionary else J.g(_d73, "wear"))
		var _give_3 = (_d73.get("give") if _d73 is Dictionary else J.g(_d73, "give"))
		var _canon_3 = (_d73.get("canon") if _d73 is Dictionary else J.g(_d73, "canon"))
		var _firstDiff_3 = (_d73.get("firstDiff") if _d73 is Dictionary else J.g(_d73, "firstDiff"))
		var renderAll_3 = (_d73.get("renderAll") if _d73 is Dictionary else J.g(_d73, "renderAll"))
		var _TABS_3 = (_d73.get("TABS") if _d73 is Dictionary else J.g(_d73, "TABS"))
		var _richState_3 = (_d73.get("richState") if _d73 is Dictionary else J.g(_d73, "richState"))
		var _invariants_3 = (_d73.get("invariants") if _d73 is Dictionary else J.g(_d73, "invariants"))
		var _NODE_3 = (_d73.get("NODE") if _d73 is Dictionary else J.g(_d73, "NODE"))
		var _bossFight_3 = (_d73.get("bossFight") if _d73 is Dictionary else J.g(_d73, "bossFight"))
		var _earn_3 = (_d73.get("earn") if _d73 is Dictionary else J.g(_d73, "earn"))
		var _eventScene_3 = (_d73.get("eventScene") if _d73 is Dictionary else J.g(_d73, "eventScene"))
		var _cursedRun_3 = (_d73.get("cursedRun") if _d73 is Dictionary else J.g(_d73, "cursedRun"))
		var wonRoom_3 = (_d73.get("wonRoom") if _d73 is Dictionary else J.g(_d73, "wonRoom"))
		var _master_3 = (_d73.get("master") if _d73 is Dictionary else J.g(_d73, "master"))
		var _board_3 = (_d73.get("board") if _d73 is Dictionary else J.g(_d73, "board"))
		var _cdx_3 = (_d73.get("cdx") if _d73 is Dictionary else J.g(_d73, "cdx"))
		var _f74 = func():
			var _f75 = func():
				var P__6 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0}})
				if P__6 is Dictionary: P__6["xp"] = 40.0
				else: J.sk(P__6, "xp", 40.0)
				L_GamePlayer.endDay()
				J.fcall(eq_3, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0])
				J.fcall(eq_3, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), L_GameData.WATCHES])
				J.fcall(eq_3, [(P__6.get("xp") if P__6 is Dictionary else J.g(P__6, "xp")), 40.0])
				J.fcall(ok_3, [(not J.t((P__6.get("debuff") if P__6 is Dictionary else J.g(P__6, "debuff"))))])
				J.fcall(eq_3, [(P__6.get("hp") if P__6 is Dictionary else J.g(P__6, "hp")), L_GamePlayer.pMax()])
				J.fcall(eq_3, [L_GamePlayer.pMax(), 48.0])
			var _f76 = func():
				var g = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.S])])
				J.sk((g.get("player") if g is Dictionary else J.g(g, "player")), "debuff", true)
				J.fcall(ok_3, [(not J.has_key(J.g(L_GamePlayer.normalizeSave(g), "player"), "debuff"))])
			var _f77 = func():
				var P__7 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if L_GameData.S is Dictionary: L_GameData.S["quest"] = {"kills": 8.0, "rooms": 4.0, "clears": 1.0, "claimed": false}
				else: J.sk(L_GameData.S, "quest", {"kills": 8.0, "rooms": 4.0, "clears": 1.0, "claimed": false})
				J.fcall(ok_3, [L_GamePlayer.questDone()])
				J.fcall(eq_3, [L_GameData.QUEST_PTS, 1.0])
				J.fcall(eq_3, [L_GameData.QUEST_XP, 0.15])
				L_GamePlayer.claimQuest()
				J.fcall(eq_3, [(P__7.get("pts") if P__7 is Dictionary else J.g(P__7, "pts")), J.add(3.0, L_GameData.QUEST_PTS)])
				J.fcall(eq_3, [(P__7.get("xp") if P__7 is Dictionary else J.g(P__7, "xp")), J.m_round((J.n(J.fcall(L_GameData.need, [1.0])) * J.n(L_GameData.QUEST_XP)))])
				J.fcall(eq_3, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims"), 1.0])
				J.fcall(ok_3, [J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "claimed")])
				J.fcall(ok_3, [J.mc_test(_RE1, J.g(J.gi((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), 0.0), "m"))])
				L_GamePlayer.claimQuest()
				J.fcall(eq_3, [(P__7.get("pts") if P__7 is Dictionary else J.g(P__7, "pts")), J.add(3.0, L_GameData.QUEST_PTS), "second claim gives nothing"])
				J.fcall(eq_3, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims"), 1.0])
			var _f78 = func():
				if L_GameData.S is Dictionary: L_GameData.S["quest"] = {"kills": 9.0, "rooms": 5.0, "clears": 1.0, "claimed": false}
				else: J.sk(L_GameData.S, "quest", {"kills": 9.0, "rooms": 5.0, "clears": 1.0, "claimed": false})
				L_GamePlayer.endDay()
				J.fcall(eq_3, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims"), 1.0])
				J.fcall(ok_3, [(not J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "debuff")))])
			var _f79 = func():
				J.fcall(eq_3, [(L_GameData.QUEST.get("rooms") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "rooms")), 4.0])
				J.fcall(eq_3, [J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "rooms"), 0.0])
				J.fcall(wonRoom_3, [0.0])
				J.fcall(eq_3, [J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "rooms"), 1.0])
				L_GameRuns.returnTown()
				J.fcall(setLvl_3, [20.0])
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}])
				else: J.sk(L_GameData.S, "ti", J.call_static("Object", "assign", [((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}), {"clr": {"0": 1.0, "1": 1.0, "2": 1.0}}]))
				L_GameRuns.startTower(1.0)
				J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies", [J.fcall(foe_3, [{"hp": 0.0, "dead": true}])])
				L_GameRuns.roomWon()
				J.fcall(eq_3, [J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "rooms"), 2.0, "a Tower floor counts"])
				L_GameRuns.returnTown()
				var c = J.fcall(corpse_3, [{}])
				J.fcall(raiseScene_3, [[c], 20.0])
				J.fcall(fix_3, [0.0])
				L_GameRuns.tryRaise((c.get("id") if c is Dictionary else J.g(c, "id")))
				J.fcall(eq_3, [J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "raises"), null, "raising no longer feeds the quest"])
				L_GameRuns.returnTown()
				J.fcall(ok_3, [LT_GameTests.says(LT_GameTests.board_page(), ["Clear rooms"])])
				var g_1 = L_GamePlayer.normalizeSave({"v": 2.0, "player": {"lvl": 3.0}, "quest": {"kills": 5.0, "raises": 2.0, "clears": 0.0, "claimed": false}})
				J.fcall(eq_3, [J.g((g_1.get("quest") if g_1 is Dictionary else J.g(g_1, "quest")), "rooms"), 0.0])
				J.fcall(eq_3, [J.has_key((g_1.get("quest") if g_1 is Dictionary else J.g(g_1, "quest")), "raises"), false])
				J.fcall(eq_3, [J.g((g_1.get("quest") if g_1 is Dictionary else J.g(g_1, "quest")), "kills"), 5.0])
			return J.fcall(J.get_global("steps"), [["ending a day with the quest undone costs nothing, cleared gates or not", _f75], ["an old saved dawn debuff is dropped on load", _f76], ["a finished quest is claimed once for 1 point and 15% of a level", _f77], ["an unclaimed finished quest is claimed when the day ends", _f78], ["the daily quest counts cleared rooms (gate rooms and Tower floors), and old saves migrate", _f79]])
		J.fcall(test_3, ["Days: ending a day with the quest undone costs nothing, cleared gates or not; an old saved dawn debuff is dropped on load (and 3 more)", _f74])
		var _f80 = func():
			var _f81 = func():
				var P__8 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
				if P__8 is Dictionary: P__8["xp"] = 40.0
				else: J.sk(P__8, "xp", 40.0)
				if L_GameData.S is Dictionary: L_GameData.S["ti"] = {"clr": {"0": 1.0}}
				else: J.sk(L_GameData.S, "ti", {"clr": {"0": 1.0}})
				var h_3 = J.fcall(renderAll_3, ["quest"])
				J.fcall(ok_3, [(not J.mc_test(_RE4, h_3))])
				L_GamePlayer.endDay()
				J.fcall(eq_3, [(P__8.get("xp") if P__8 is Dictionary else J.g(P__8, "xp")), 40.0, "no XP lost"])
				var _f82 = func(n_4 = null):
					return J.mc_test(_RE4, (n_4.get("m") if n_4 is Dictionary else J.g(n_4, "m")))
				J.fcall(ok_3, [(not J.mc_some((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f82))])
				if L_GameData.S is Dictionary: L_GameData.S["quest"] = {"kills": 8.0, "rooms": 4.0, "clears": 1.0, "claimed": false}
				else: J.sk(L_GameData.S, "quest", {"kills": 8.0, "rooms": 4.0, "clears": 1.0, "claimed": false})
				L_GamePlayer.endDay()
				J.fcall(eq_3, [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims"), 1.0, "finishing still pays"])
			var _f83 = func():
				if L_GameData.S is Dictionary: L_GameData.S["quest"] = {"kills": 8.0, "rooms": 3.0, "clears": 1.0, "claimed": false}
				else: J.sk(L_GameData.S, "quest", {"kills": 8.0, "rooms": 3.0, "clears": 1.0, "claimed": false})
				L_GamePlayer.claimQuest()
				J.fcall(ok_3, [(not J.t(J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "claimed")))])
				J.fcall(eq_3, [J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts"), 3.0])
			var _f84 = func():
				var P_ = L_GameData.S.player
				L_GameData.S.army = [LT_GameTests.mkMinion({"lvl": 60.0, "rankI": 5.0})]
				P_.stats.constitution = 100.0
				L_GamePlayer.syncArmy()
				P_.cmd = {"a": 0.0, "h": 0.0}   # an army that grew overnight: the hero's share is counted before they are healed
				L_GamePlayer.restDay()
				L_GamePlayer.cmdSync()
				J.fcall(eq_3, [P_.hp, L_GamePlayer.pMax(), "whole at dawn"])
				var away: Array = L_GameData.S.army
				L_GameData.S.army = []
				L_GamePlayer.cmdSync()
				L_GameData.S.army = away
				L_GamePlayer.cmdSync()
				J.fcall(eq_3, [P_.hp, L_GamePlayer.pMax(), "and after sending the army away and calling it back"])
				var said: Array = L_UiPanels.statGainList("constitution").filter(func(x): return x[0] == "Max HP")
				var before := J.n(L_GamePlayer.pMax())
				P_.pts = 1.0
				L_GamePlayer.alloc("constitution")
				L_GamePlayer.syncArmy()
				L_GamePlayer.cmdSync()
				J.fcall(eq_3, [said[0][1], J.n(L_GamePlayer.pMax()) - before, "a point gives what the page said, the army's share too"])
				J.fcall(eq_3, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0])
				J.fcall(arena_3, [[J.fcall(foe_3, [])]])
				L_GamePlayer.restDay()
				J.fcall(eq_3, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0])
			var _f85 = func():
				var i_7 = 0.0
				var _first86 = true
				while true:
					if not _first86:
						i_7 = J.n(i_7) + 1.0
						pass
					_first86 = false
					if not (J.lt(i_7, L_GameData.WATCHES)):
						break
					L_GameRuns.startRun(0.0)
					J.fcall(ok_3, [J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"), ("run " + J.s(i_7))])
					L_GameRuns.flee()
					pass
				J.fcall(eq_3, [(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 2.0])
				J.fcall(eq_3, [(L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), L_GameData.WATCHES])
				J.fcall(eq_3, [(L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")), 3.0])
			var _f87 = func():
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
				else: J.sk(L_GameData.S, "watches", 0.0)
				L_GameRuns.startRun(0.0)
				J.fcall(eq_3, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
			return J.fcall(J.get_global("steps"), [["the quest panel says an unfinished quest simply lapses; finishing still pays", _f81], ["an unfinished quest cannot be claimed", _f83], ["resting skips to the next day, only from town", _f84], ["the third watch ends the day when you walk back into town", _f85], ["no runs without a watch left", _f87]])
		J.fcall(test_3, ["Days: the quest panel says an unfinished quest simply lapses; finishing still pays; an unfinished quest cannot be claimed (and 3 more)", _f80])
	J.fcall(_f72, [])
	var _f88 = func():
		var _d89 = J.g(J.builtin("window"), "LOTD_T")
		var test_4 = (_d89.get("test") if _d89 is Dictionary else J.g(_d89, "test"))
		var ok_4 = (_d89.get("ok") if _d89 is Dictionary else J.g(_d89, "ok"))
		var eq_4 = (_d89.get("eq") if _d89 is Dictionary else J.g(_d89, "eq"))
		var near_4 = (_d89.get("near") if _d89 is Dictionary else J.g(_d89, "near"))
		var _finite_4 = (_d89.get("finite") if _d89 is Dictionary else J.g(_d89, "finite"))
		var _fmt_4 = (_d89.get("fmt") if _d89 is Dictionary else J.g(_d89, "fmt"))
		var _BAD_TEXT_4 = (_d89.get("BAD_TEXT") if _d89 is Dictionary else J.g(_d89, "BAD_TEXT"))
		var _cleanHTML_4 = (_d89.get("cleanHTML") if _d89 is Dictionary else J.g(_d89, "cleanHTML"))
		var _mulberry32_4 = (_d89.get("mulberry32") if _d89 is Dictionary else J.g(_d89, "mulberry32"))
		var _seed__4 = (_d89.get("seed") if _d89 is Dictionary else J.g(_d89, "seed"))
		var _fix_4 = (_d89.get("fix") if _d89 is Dictionary else J.g(_d89, "fix"))
		var _seq_4 = (_d89.get("seq") if _d89 is Dictionary else J.g(_d89, "seq"))
		var _H_4 = (_d89.get("H") if _d89 is Dictionary else J.g(_d89, "H"))
		var _fresh_4 = (_d89.get("fresh") if _d89 is Dictionary else J.g(_d89, "fresh"))
		var setLvl_4 = (_d89.get("setLvl") if _d89 is Dictionary else J.g(_d89, "setLvl"))
		var foe_4 = (_d89.get("foe") if _d89 is Dictionary else J.g(_d89, "foe"))
		var _arena_4 = (_d89.get("arena") if _d89 is Dictionary else J.g(_d89, "arena"))
		var _mkMinion_4 = (_d89.get("mkMinion") if _d89 is Dictionary else J.g(_d89, "mkMinion"))
		var _corpse_4 = (_d89.get("corpse") if _d89 is Dictionary else J.g(_d89, "corpse"))
		var _raiseScene_4 = (_d89.get("raiseScene") if _d89 is Dictionary else J.g(_d89, "raiseScene"))
		var _wear_4 = (_d89.get("wear") if _d89 is Dictionary else J.g(_d89, "wear"))
		var _give_4 = (_d89.get("give") if _d89 is Dictionary else J.g(_d89, "give"))
		var _canon_4 = (_d89.get("canon") if _d89 is Dictionary else J.g(_d89, "canon"))
		var _firstDiff_4 = (_d89.get("firstDiff") if _d89 is Dictionary else J.g(_d89, "firstDiff"))
		var _renderAll_4 = (_d89.get("renderAll") if _d89 is Dictionary else J.g(_d89, "renderAll"))
		var _TABS_4 = (_d89.get("TABS") if _d89 is Dictionary else J.g(_d89, "TABS"))
		var _richState_4 = (_d89.get("richState") if _d89 is Dictionary else J.g(_d89, "richState"))
		var _invariants_4 = (_d89.get("invariants") if _d89 is Dictionary else J.g(_d89, "invariants"))
		var _NODE_4 = (_d89.get("NODE") if _d89 is Dictionary else J.g(_d89, "NODE"))
		var _bossFight_4 = (_d89.get("bossFight") if _d89 is Dictionary else J.g(_d89, "bossFight"))
		var _earn_4 = (_d89.get("earn") if _d89 is Dictionary else J.g(_d89, "earn"))
		var _eventScene_4 = (_d89.get("eventScene") if _d89 is Dictionary else J.g(_d89, "eventScene"))
		var _cursedRun_4 = (_d89.get("cursedRun") if _d89 is Dictionary else J.g(_d89, "cursedRun"))
		var _wonRoom_4 = (_d89.get("wonRoom") if _d89 is Dictionary else J.g(_d89, "wonRoom"))
		var _master_4 = (_d89.get("master") if _d89 is Dictionary else J.g(_d89, "master"))
		var _board_4 = (_d89.get("board") if _d89 is Dictionary else J.g(_d89, "board"))
		var _cdx_4 = (_d89.get("cdx") if _d89 is Dictionary else J.g(_d89, "cdx"))
		var _f90 = func():
			var _f91 = func():
				var a_9 = L_GamePlayer.mobStats(0.0, 1.0, 1.0, 1.0)
				J.fcall(ok_4, [J.gt(J.g(L_GamePlayer.mobStats(0.0, 5.0, 1.0, 1.0), "hp"), (a_9.get("hp") if a_9 is Dictionary else J.g(a_9, "hp")))])
				J.fcall(ok_4, [J.gt(J.g(L_GamePlayer.mobStats(1.0, 1.0, 1.0, 1.0), "atk"), (a_9.get("atk") if a_9 is Dictionary else J.g(a_9, "atk")))])
				var b_3 = L_GamePlayer.mobStats(0.0, 1.0, 1.0, 1.0, true)
				J.fcall(near_4, [J.div(J.n((b_3.get("hp") if b_3 is Dictionary else J.g(b_3, "hp"))), J.n((a_9.get("hp") if a_9 is Dictionary else J.g(a_9, "hp")))), 3.2, 0.1])
				var e_1 = L_GamePlayer.mobStats(0.0, 1.0, 1.0, 1.0, false, true)
				J.fcall(near_4, [J.div(J.n((e_1.get("hp") if e_1 is Dictionary else J.g(e_1, "hp"))), J.n((a_9.get("hp") if a_9 is Dictionary else J.g(a_9, "hp")))), 1.5, 0.1])
			var _f92 = func():
				L_GameRuns.startRun(0.0)
				var r_3 = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
				J.fcall(eq_4, [J.length_((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies"))), 2.0])
				if r_3 is Dictionary: r_3["room"] = 1.0
				else: J.sk(r_3, "room", 1.0)
				L_GameRuns.spawnRoom()
				J.fcall(eq_4, [J.length_((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies"))), 3.0])
				if r_3 is Dictionary: r_3["room"] = 2.0
				else: J.sk(r_3, "room", 2.0)
				L_GameRuns.spawnRoom()
				J.fcall(ok_4, [((J.length_((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies"))) <= 4.0) if J.t((J.length_((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies"))) >= 3.0)) else (J.length_((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies"))) >= 3.0))])
				if r_3 is Dictionary: r_3["room"] = 3.0
				else: J.sk(r_3, "room", 3.0)
				L_GameRuns.spawnRoom()
				J.fcall(ok_4, [J.g(J.gi((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies")), 0.0), "boss")])
				J.fcall(eq_4, [J.g(J.gi((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies")), 0.0), "name"), "The Rat King"])
				J.fcall(eq_4, [J.length_((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies"))), 3.0])
				J.fcall(eq_4, [J.g(J.gi((r_3.get("enemies") if r_3 is Dictionary else J.g(r_3, "enemies")), 0.0), "abil"), "swarm"])
			var _f93 = func():
				J.fcall(setLvl_4, [30.0])
				var di = 0.0
				var _first94 = true
				while true:
					if not _first94:
						di = J.n(di) + 1.0
						pass
					_first94 = false
					if not (J.lt(di, 6.0)):
						break
					if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
					else: J.sk(L_GameData.S, "watches", 3.0)
					L_GameRuns.startRun(di)
					var i_8 = 0.0
					var _first95 = true
					while true:
						if not _first95:
							i_8 = J.n(i_8) + 1.0
							pass
						_first95 = false
						if not (J.lt(i_8, 150.0)):
							break
						J.sk((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room", J.mod(i_8, 4.0))
						L_GameRuns.spawnRoom()
						var _f96 = func(e_2 = null):
							return J.eq((e_2.get("role") if e_2 is Dictionary else J.g(e_2, "role")), "mender")
						J.fcall(ok_4, [(J.length_(J.mc_filter(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f96)) <= 1.0), ("gate " + J.s(di))])
						pass
					if L_GameData.S is Dictionary: L_GameData.S["run"] = null
					else: J.sk(L_GameData.S, "run", null)
					if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
					else: J.sk(L_GameData.S, "mode", "town")
					pass
			var _f97 = func():
				J.fcall(setLvl_4, [30.0])
				var elites = 0.0
				var i_9 = 0.0
				var _first98 = true
				while true:
					if not _first98:
						i_9 = J.n(i_9) + 1.0
						pass
					_first98 = false
					if not (J.lt(i_9, 300.0)):
						break
					var e_3 = L_GameRuns.makeEnemy(J.mod(i_9, 6.0), 5.0, false)
					if J.t((e_3.get("elite") if e_3 is Dictionary else J.g(e_3, "elite"))):
						elites = J.n(elites) + 1.0
						var _f99 = func(p = null):
							return J.mc_startsWith((e_3.get("name") if e_3 is Dictionary else J.g(e_3, "name")), (J.s(p) + " "))
						J.fcall(ok_4, [J.mc_some(L_GameData.ELITE, _f99)])
						pass
					var _t100 = (J.gt((e_3.get("atk") if e_3 is Dictionary else J.g(e_3, "atk")), 0.0) if J.t((J.gt((e_3.get("hp") if e_3 is Dictionary else J.g(e_3, "hp")), 0.0) if J.t((e_3.get("id") if e_3 is Dictionary else J.g(e_3, "id"))) else (e_3.get("id") if e_3 is Dictionary else J.g(e_3, "id")))) else (J.gt((e_3.get("hp") if e_3 is Dictionary else J.g(e_3, "hp")), 0.0) if J.t((e_3.get("id") if e_3 is Dictionary else J.g(e_3, "id"))) else (e_3.get("id") if e_3 is Dictionary else J.g(e_3, "id"))))
					J.fcall(ok_4, [(J.eq((e_3.get("hp") if e_3 is Dictionary else J.g(e_3, "hp")), (e_3.get("maxHp") if e_3 is Dictionary else J.g(e_3, "maxHp"))) if (_t100 is Array or _t100 is Dictionary or (_t100 and _t100 == _t100)) else _t100)])
					pass
				J.fcall(ok_4, [(J.lt(elites, 60.0) if J.t(J.gt(elites, 10.0)) else J.gt(elites, 10.0)), ("about 10% elites, got " + J.s(elites))])
			var _f101 = func():
				J.fcall(eq_4, [L_GameData.foeArmor(), 0.0, "no armor in town"])
				J.fcall(setLvl_4, [30.0])
				var di_1 = 0.0
				var _first102 = true
				while true:
					if not _first102:
						di_1 = J.n(di_1) + 1.0
						pass
					_first102 = false
					if not (J.lt(di_1, 6.0)):
						break
					if L_GameData.S is Dictionary: L_GameData.S["watches"] = 3.0
					else: J.sk(L_GameData.S, "watches", 3.0)
					L_GameRuns.startRun(di_1)
					J.fcall(eq_4, [L_GameData.foeArmor(), J.gi((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), di_1)])
					J.fcall(near_4, [L_GameData.dmgMul(), (1.0 - J.n(J.gi((L_GameData.DIFF.get("armor") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "armor")), di_1))), 1.0e-9])
					if L_GameData.S is Dictionary: L_GameData.S["run"] = null
					else: J.sk(L_GameData.S, "run", null)
					if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
					else: J.sk(L_GameData.S, "mode", "town")
					pass
			return J.fcall(J.get_global("steps"), [["stats grow with level and gate; bosses and elites are tougher", _f91], ["rooms hold 2, then 3, then 3-4 foes, and the last room has the boss", _f92], ["a room never holds two menders", _f93], ["elites get a prefix and every foe gets an id, level and HP", _f97], ["foe armor and attack follow the gate tables", _f101]])
		J.fcall(test_4, ["Enemies: stats grow with level and gate; bosses and elites are tougher; rooms hold 2, then 3, then 3-4 foes, and the last room has the boss (and 3 more)", _f90])
		var _f103 = func():
			var _f104 = func():
				var a_10 = J.fcall(foe_4, [{"hp": 100.0, "atk": 10.0}])
				if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 1.0
				else: J.sk(L_GameData.S, "ngp", 1.0)
				L_GameData.foeScale([a_10], 1.0)
				J.fcall(eq_4, [(a_10.get("maxHp") if a_10 is Dictionary else J.g(a_10, "maxHp")), 115.0])
				J.fcall(eq_4, [(a_10.get("hp") if a_10 is Dictionary else J.g(a_10, "hp")), 115.0])
				J.fcall(eq_4, [(a_10.get("atk") if a_10 is Dictionary else J.g(a_10, "atk")), J.m_round((10.0 * 1.15))])
				if L_GameData.S is Dictionary: L_GameData.S["ngp"] = 0.0
				else: J.sk(L_GameData.S, "ngp", 0.0)
				var b_4 = J.fcall(foe_4, [{"hp": 100.0, "atk": 10.0}])
				L_GameData.foeScale([b_4], 2.0)
				J.fcall(eq_4, [(b_4.get("hp") if b_4 is Dictionary else J.g(b_4, "hp")), 100.0])
				J.fcall(eq_4, [(b_4.get("atk") if b_4 is Dictionary else J.g(b_4, "atk")), 20.0])
			var _f105 = func():
				L_GameRuns.startRun(1.0)
				J.fcall(eq_4, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"])
				J.fcall(setLvl_4, [4.0])
				L_GameRuns.startRun(1.0)
				J.fcall(eq_4, [(L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"])
				J.fcall(eq_4, [J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di"), 1.0])
			return J.fcall(J.get_global("steps"), [["New Game+ adds 15% HP and attack per ascension level", _f104], ["gates stay locked below their level", _f105]])
		J.fcall(test_4, ["Enemies: New Game+ adds 15% HP and attack per ascension level; gates stay locked below their level", _f103])
	J.fcall(_f88, [])

static var _RE0 = J.re("Bone Spear", "")
static var _RE1 = J.re("\\+1 stat point and", "")
static var _RE4 = J.re("Penalty", "")
