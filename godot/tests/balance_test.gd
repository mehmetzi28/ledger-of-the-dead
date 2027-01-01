# Translated from src/balance-test.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name LT_BalanceTest
extends RefCounted

static var STAT_ORDER = null
static var SKILL_ORDER = null
static var BOT_SIG = null
static var CURC = null
static var STC = null
static var RZ = null
static var SWC = null
static var HFC = null
static var BRC = null
static var EVT_PICK = null
static var BOT_SPEC = null
static var TW2C = null
static var BOT_ASC = null

static var TW_WEEK = 7.0
static var TW_BAND = 10.0
# Dev only (LOTD_GSRC=1 in dev/bots.gd): gold earned and spent, keyed by the game function that moved it.
static var GSRC = null
# Dev only (LOTD_RLOG=1 in dev/bots.gd): one line per rival duel (cycle, levels, army, rules, rival stats, won).
static var RLOG = null
# The nights of the campaign ("nights": "kind", "fair" or "cold" in dev/bots.gd): one entry per bot (simBot), see playNight.
# "none" keeps the old campaign, where a run wins a gate, and only writes the same log, to compare with.
const NightWalker := preload("res://dev/night_walker.gd")
const TurnsBrain := preload("res://dev/turns_brain.gd")
static var NLOG := []
static var RUN = null   # the last run playRun began

static func rlogFoe(rl = null):
	if rl == null or rl.has("rhp"): return
	var en = J.g(J.g(L_GameData.S, "run"), "enemies")
	for e in J.iter(en):
		if e is Dictionary and J.t(e.get("rival")):
			rl["rhp"] = e.get("maxHp"); rl["ratk"] = e.get("atk"); rl["rlv"] = e.get("lvl")
			rl["fol"] = J.length_(en) - 1.0
			var ah = 0.0
			var aa = 0.0
			for m in J.iter(J.g(L_GameData.S, "army")):
				ah += J.n(J.g(m, "maxHp")); aa += J.n(J.g(m, "atk"))
			rl["ahp"] = ah; rl["aatk"] = aa
			return

static func gsrcNote(d = null):
	var where = "?"
	for f in get_stack():
		if String(f.source).begins_with("res://game/") and not String(f.source).ends_with("/j.gd"):
			where = String(f.source).get_file().get_basename() + "." + String(f.function)
			break
	var k = ("+" if d > 0 else "-") + where
	GSRC[k] = GSRC.get(k, 0.0) + absf(d)

static func _top():
	STAT_ORDER = ["intelligence", "constitution", "will", "intelligence", "constitution", "strength"]
	SKILL_ORDER = ["spear", "bonearmor", "mend", "blast", "soulwell", "curse", "gravepact", "chill", "frenzy", "edge", "mastery", "reap", "lance", "robber", "scholar", "calcify", "sanguine", "thrift", "deathless", "pest"]
	BOT_SIG = ["thin", "wounds", "iron", "short", "hands", "loud", "typed", "hungry", "mirror", "named"]
	CURC = {}
	STC = {"t": {}, "d60": [], "d100": [], "pn": 0.0, "pw": 0.0}
	RZ = {"t": 0.0, "ok": 0.0}
	SWC = {"n": 0.0, "stop": 0.0}
	HFC = {"n": 0.0, "g": 0.0}
	BRC = {"n": 0.0, "g": 0.0, "comm": 0.0, "commG": 0.0, "bm": 0.0}
	var _f1 = func(f = null):
		return ("bleed" if J.ge((f.get("hp") if f is Dictionary else J.g(f, "hp")), 0.6) else "pass")
	var _f2 = func(_f_1 = null):
		return "buy"
	var _f3 = func(f_2 = null):
		return ("open" if J.ge((f_2.get("hp") if f_2 is Dictionary else J.g(f_2, "hp")), 0.5) else "pass")
	var _f4 = func(_f_3 = null):
		return "pray"
	var _f5 = func(f_4 = null):
		return ("take" if J.ge((f_4.get("hp") if f_4 is Dictionary else J.g(f_4, "hp")), 0.4) else "pass")
	var _f6 = func(_f_5 = null):
		return "pray"
	var _f7 = func(_f_6 = null):
		return "pray"
	var _f8 = func(_f_7 = null):
		return "pray"
	var _f9 = func(f_8 = null):
		return ("desecrate" if J.t(J.mcall(f_8, "can", ["desecrate"])) else "pass")
	var _f10 = func(f_9 = null):
		return ("raise" if J.t((f_9.get("room") if f_9 is Dictionary else J.g(f_9, "room"))) else "finish")
	var _f11 = func(f_10 = null):
		return ("spare" if J.ge((f_10.get("hp") if f_10 is Dictionary else J.g(f_10, "hp")), 0.4) else "pass")
	var _f12 = func(f_11 = null):
		return ("bless" if J.lt((f_11.get("hp") if f_11 is Dictionary else J.g(f_11, "hp")), 0.6) else "warn")
	var _f13 = func(f_12 = null):
		return ("pay" if J.t(J.mcall(f_12, "can", ["pay"])) else ("fight" if J.ge((f_12.get("hp") if f_12 is Dictionary else J.g(f_12, "hp")), 0.5) else "pass"))
	var _f14 = func(f_13 = null):
		return ("offer" if J.t(J.mcall(f_13, "can", ["offer"])) else "pass")
	var _f15 = func(f_14 = null):
		return ("return" if J.t(J.mcall(f_14, "can", ["return"])) else ("endure" if J.ge((f_14.get("hp") if f_14 is Dictionary else J.g(f_14, "hp")), 0.5) else "pass"))
	var _f16 = func(_f_15 = null):
		return "take"
	var _f17 = func(f_16 = null):
		return ("pay" if J.t(J.mcall(f_16, "can", ["pay"])) else "bread")
	var _f18 = func(_f_17 = null):
		return "take"
	var _f19 = func(f_18 = null):
		return ("pay" if J.t(J.mcall(f_18, "can", ["pay"])) else ("fight" if J.ge((f_18.get("hp") if f_18 is Dictionary else J.g(f_18, "hp")), 0.5) else "pass"))
	var _f20 = func(f_19 = null):
		return ("skip" if J.ge((f_19.get("hp") if f_19 is Dictionary else J.g(f_19, "hp")), 0.8) else "pass")
	var _f21 = func(f_20 = null):
		return ("raise" if J.t((f_20.get("room") if f_20 is Dictionary else J.g(f_20, "room"))) else "free")
	var _f22 = func(_f_21 = null):
		return "read"
	var _f23 = func(f_22 = null):
		return ("tear" if J.ge((f_22.get("hp") if f_22 is Dictionary else J.g(f_22, "hp")), 0.7) else "pass")
	var _f24 = func(f_23 = null):
		return ("take" if J.t((f_23.get("room") if f_23 is Dictionary else J.g(f_23, "room"))) else "bless")
	var _f25 = func(f_24 = null):
		return ("cut" if J.ge((f_24.get("hp") if f_24 is Dictionary else J.g(f_24, "hp")), 0.6) else "leave")
	var _f26 = func(_f_25 = null):
		return "spare"
	var _f27 = func(_f_26 = null):
		return "pass"
	var _f28 = func(_f_27 = null):
		return "pass"
	var _f29 = func(_f_28 = null):
		return "tears"
	var _f30 = func(f_29 = null):
		return ("duel" if J.ge((f_29.get("hp") if f_29 is Dictionary else J.g(f_29, "hp")), 0.6) else "pass")
	var _f31 = func(_f_30 = null):
		return "pass"
	var _f32 = func(_f_31 = null):
		return "cargo"
	var _f33 = func(f_32 = null):
		return ("break" if (J.t(J.mcall(f_32, "can", ["break"])) and J.eq(L_GamePantheon.faithOf(), "dis")) else "pass")
	var _f34 = func(_f_33 = null):
		return "take"
	var _f35 = func(f_34 = null):
		return ("pay" if J.t(J.mcall(f_34, "can", ["pay"])) else ("fight" if J.ge((f_34.get("hp") if f_34 is Dictionary else J.g(f_34, "hp")), 0.5) else "pass"))
	var _f36 = func(f_35 = null):
		return ("settle" if J.t(J.mcall(f_35, "can", ["settle"])) else "pass")
	var _f37 = func(_f_36 = null):
		return "take"
	var _f38 = func(f_37 = null):
		return ("rest" if J.ge((f_37.get("hp") if f_37 is Dictionary else J.g(f_37, "hp")), 0.5) else "pass")
	var _f39 = func(f_38 = null):
		return ("stand" if J.ge((f_38.get("hp") if f_38 is Dictionary else J.g(f_38, "hp")), 0.5) else "pass")
	var _f40 = func(_f_39 = null):
		return "listen"
	var _f41 = func(f_40 = null):
		return ("search" if J.ge((f_40.get("hp") if f_40 is Dictionary else J.g(f_40, "hp")), 0.4) else "pass")
	var _f42 = func(f_41 = null):
		return ("bind" if J.t((f_41.get("room") if f_41 is Dictionary else J.g(f_41, "room"))) else "free")
	EVT_PICK = {"shrine": _f1, "pedlar": _f2, "coffer": _f3, "oldgods": _f4, "defiled": _f5, "vshrine": _f6, "ushrine": _f7, "cshrine": _f8, "godshrine": _f9, "straggler": _f10, "priest": _f11, "priest_back": _f12, "priest_kin": _f13, "reliquary": _f14, "relic_curse": _f15, "relic_gift": _f16, "deserter": _f17, "deserter_true": _f18, "deserter_false": _f19, "rfold": _f20, "rmem": _f21, "rfrag": _f22, "rshrine": _f23, "mourners": _f24, "hanged": _f25, "patrol": _f26, "bonemerch": _f27, "bell": _f28, "statue": _f29, "thief": _f30, "fever": _f31, "wagon": _f32, "saint": _f33, "tanner": _f34, "tanner_2": _f35, "tanner_3": _f36, "warden": _f37, "warden_2": _f38, "warden_3": _f39, "ashchoir": _f40, "ashchoir_2": _f41, "ashchoir_3": _f42}
	BOT_SPEC = {"crypt": {"3": "b", "5": "b"}, "forge": {"3": "a", "5": "a"}, "ossuary": {"3": "b", "5": "b"}, "altar": {"3": "a", "5": "b"}, "yard": {"3": "b", "5": "a"}, "library": {"3": "a", "5": "a"}, "embalm": {"3": "b", "5": "a"}, "bell": {"3": "b", "5": "a"}, "apoth": {"3": "a", "5": "b"}, "war": {"3": "a", "5": "a"}}
	TW2C = {"n": 0.0, "spec": 0.0, "emb": 0.0, "omen": 0.0, "ord": 0.0}
	BOT_ASC = ["hungry", "noretreat", "deepscars", "bookhungers", "coldtown", "blackomens", "ironmarket", "bloodprice", "wandering", "thintether", "kitsplus", "fewsouls", "twofaces", "elitedoors", "crowded"]
	J.sk(J.builtin("window"), "LOTD_BALANCE", {"run": J.fv(run), "probe": J.fv(probe), "duel": J.fv(duel)})

static func itemScore(d = null):
	return J.add(((J.n((d.get("tier") if d is Dictionary else J.g(d, "tier"))) * 10.0) + (25.0 if J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))) else 0.0)), (6.5 if J.t((d.get("rival") if d is Dictionary else J.g(d, "rival"))) else ((d.get("set") if d is Dictionary else J.g(d, "set")) if J.t((d.get("set") if d is Dictionary else J.g(d, "set"))) else 0.0)))

static func botOmens():
	var id = L_GamePantheon.faithOf()
	var f = L_GamePantheon.forecast()
	var _t1 = J.ge(L_GamePantheon.faithRank(), L_GamePantheon.DEV_RANKS)
	var spare = (((J.n(L_GamePantheon.faithDev()) - J.n(L_GamePantheon.CALL_COST)) >= (J.n(L_GamePantheon.DEV_RANKS) * J.n(L_GamePantheon.DEV_STEP))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	if (id is String and id == "dis"):
		if J.t(L_GamePantheon.canCall()):
			L_GamePantheon.callGodOmen()
			pass
		return null
	var want = J.gi({"hon": "paletide", "vesh": "longnight", "ulm": "boneharvest", "choir": "eclipse"}, id)
	if J.eq((f.get("id") if f is Dictionary else J.g(f, "id")), want):
		return null
	if (((J.eq((f.get("id") if f is Dictionary else J.g(f, "id")), "soulstorm") and (not (id is String and id == "vesh"))) and (spare is Array or spare is Dictionary or (spare and spare == spare))) and J.t(L_GamePantheon.canWard())):
		L_GamePantheon.wardOmen()
		return null
	if (J.t(L_GamePantheon.canCall(want)) and (J.t(L_GamePantheon.freeCall()) or (spare is Array or spare is Dictionary or (spare and spare == spare)))):
		L_GamePantheon.callGodOmen(want)
		pass

static func cval(c = null):
	var _f1 = func(t = null):
		return ((t is String and t == "necrotic") if J.t((t is String and t == "necrotic")) else (t is String and t == "witchrot"))
	return (J.n(J.add(J.add(J.add(J.add((J.n((c.get("rankI") if c is Dictionary else J.g(c, "rankI"))) * 100.0), (c.get("lvl") if c is Dictionary else J.g(c, "lvl"))), (300.0 if J.t((c.get("cons") if c is Dictionary else J.g(c, "cons"))) else 0.0)), (40.0 if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) else 0.0)), (15.0 if J.t((c.get("elite") if c is Dictionary else J.g(c, "elite"))) else 0.0))) - (150.0 if (((J.t((c.get("traits") if c is Dictionary else J.g(c, "traits"))) and J.eq(J.typeof_(J.fv(L_GamePantheon.faithOf)), "function")) and J.eq(L_GamePantheon.faithOf(), "vesh")) and J.mc_some((c.get("traits") if c is Dictionary else J.g(c, "traits")), _f1)) else 0.0))

static func mulberry32(a_in = null):
	var a = [a_in]
	var _f1 = func():
		a[0] = J.bor(a[0], 0.0)
		a[0] = J.bor(J.add(a[0], 1831565813.0), 0.0)
		var t = J.m_imul(J.bxor(a[0], J.ushr(a[0], 15.0)), J.bor(1.0, a[0]))
		t = J.bxor(J.add(t, J.m_imul(J.bxor(t, J.ushr(t, 7.0)), J.bor(61.0, t))), t)
		return J.div(J.ushr(J.bxor(t, J.ushr(t, 14.0)), 0.0), 4294967296.0)
	return _f1

static func siteFight(B = null):
	var g = 0.0
	while true:
		var _c5 = (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		if _c5:
			var _t6 = J.n(g)
			g = _t6 + 1.0
			_c5 = (_t6 < 3000.0)
		if not (_c5):
			break
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
			play(B)
			pass
		else:
			if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
				raisePhase(B)
				if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")):
					L_GameRuns.returnTown()
					break
					pass
				L_GameRuns.descend()
				pass
			else:
				L_GameRuns.returnTown()
				break
				pass
		pass

static func roadsBot(B = null):
	var E_ = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
	if (E_ is Array or E_ is Dictionary or (E_ and E_ == E_)):
		var k = (("bribe" if J.gt(J.g(L_GameData.S, "gold"), (J.n(L_GameRoads.encGold("patrol")) * 5.0)) else "fight") if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "patrol") else ("fight" if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "elite") else (("fight" if ((not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "nemesis")) and J.t(L_GameSpokes.nemEncN(E_))) and J.le(L_GameNemesis.nemUp(L_GameSpokes.nemEncN(E_)), L_GameNemesis.NEM_DOOR_LV)) else "leave") if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "nem") else (("buy" if ((J.t(L_GamePhasesTown.armyRoom()) or J.t(L_GamePhasesTown.reserveRoom())) and J.gt(J.g(L_GameData.S, "gold"), (J.n(L_GameRoads.encGold("cart")) * 3.0))) else "leave") if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "cart") else "spare"))))
		if J.eq(L_GameRoads.encAct(k), ""):
			siteFight(B)
			pass
		pass
	if (J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0), 0.0) and J.ge((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 2.0)):
		var L_ = L_GameRoads.scoutable()
		if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
			L_GameRoads.scout((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)))
			pass
		pass
	var f = L_GamePantheon.faithOf()
	var _f1 = func(id = null):
		var n = J.gi(L_GameMap.VALLEY_NODES, id)
		var o = L_GameRoads.siteOpts(id)
		var _f2 = func(k_1 = null):
			var _f3 = func(x = null):
				return ((not J.t((x.get("why") if x is Dictionary else J.g(x, "why")))) if J.t(J.eq((x.get("k") if x is Dictionary else J.g(x, "k")), k_1)) else J.eq((x.get("k") if x is Dictionary else J.g(x, "k")), k_1))
			return J.mc_some(o, _f3)
		var has = _f2
		if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "shrine"):
			return ("pray" if J.t(J.fcall(has, ["pray"])) else null)
		if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "cross"):
			return ("raven" if (J.t(J.fcall(has, ["raven"])) and J.gt(J.g(L_GameData.S, "gold"), (J.n(L_GameRoads.RAVEN_GOLD) * 4.0))) else ("pedlar" if J.t(J.fcall(has, ["pedlar"])) else ("bounty" if J.t(J.fcall(has, ["bounty"])) else null)))
		if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "hermit"):
			return ("page" if J.t(J.fcall(has, ["page"])) else ("lesson" if J.t(J.fcall(has, ["lesson"])) else null))
		if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "gallows"):
			return ("cut" if (J.t(J.fcall(has, ["cut"])) and (J.t(L_GamePhasesTown.armyRoom()) or J.t(L_GamePhasesTown.reserveRoom()))) else ("sing" if (J.t(J.fcall(has, ["sing"])) and ((f is String and f == "choir") or J.ge(L_GameDread.dreadOf(), 50.0))) else null))
		var _f4 = func(v = null, k_2 = null):
			var _t5 = ((not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "villages"))) if J.t(J.eq(J.typeof_(J.fv(L_GameVillages.favOpen)), "function")) else J.eq(J.typeof_(J.fv(L_GameVillages.favOpen)), "function"))
			var _t6 = (favLeft(B) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
			var _t7 = (L_GameVillages.favOpen(v, k_2) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
			return (J.le(L_GameMap.tripSteps(id), 2.0) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
		var fo = _f4
		if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "ford"):
			return ("search" if (J.t(J.fcall(has, ["search"])) and ((J.t(L_GamePhasesTown.armyRoom()) or J.t(L_GamePhasesTown.reserveRoom())) or J.t(J.fcall(fo, ["mill", "ford"])))) else null)
		if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "mine"):
			return ("fight" if (J.eq((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), L_GameData.WATCHES) and (((J.t(J.length_(L_GameForge.hfHearts())) and J.lt(J.bor(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore"), 0.0), L_GameRoads.ORE_MAX)) and J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 14.0), 3.0)) or J.t(J.fcall(fo, ["grey", "mine"])))) else null)
		if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "den"):
			return ("fight" if (J.eq((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), L_GameData.WATCHES) and (J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 14.0), 10.0) or J.t(J.fcall(fo, ["mill", "den"])))) else null)
		return null
	var want = _f1
	if (J.eq((B.get("siteDay") if B is Dictionary else J.g(B, "siteDay")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) or J.t(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 3.0))):
		return null
	if B is Dictionary: B["siteDay"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(B, "siteDay", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	var t = 0.0
	var _first8 = true
	while true:
		if not _first8:
			t = J.n(t) + 1.0
			pass
		_first8 = false
		if not (((J.lt(t, 1.0) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) and J.ge((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 2.0))):
			break
		var _f9 = func(id_1 = null):
			var _t10 = L_GameRoads.isSite(id_1)
			var _t11 = (L_GameMap.mapSeen(id_1) if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else _t10)
			var _t12 = (L_GameMap.siteReady(id_1) if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else _t11)
			var _t14 = (L_GameMap.mapCan(id_1, 1.0) if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else _t12)
			var _t15 = _t14
			if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)):
				var _t16 = (not J.mc_includes(L_GameRoads.SITE_FIGHT, J.g(J.gi(L_GameMap.VALLEY_NODES, id_1), "k")))
				_t15 = (_t16 if _t16 else L_GameMap.mapCan(id_1, 2.0))
			var _t18 = _t15
			var _t19 = _t18
			if (_t19 is Array or _t19 is Dictionary or (_t19 and _t19 == _t19)):
				_t19 = (J.mc_includes(L_GameRoads.SITE_FIGHT, J.g(J.gi(L_GameMap.VALLEY_NODES, id_1), "k")) or J.le(L_GameMap.tripSteps(id_1), 1.0))
			return _t19
		var _f20 = func(id_2 = null):
			return [id_2, J.fcall(want, [id_2])]
		var _f21 = func(x_1 = null):
			return (x_1[1] if x_1 is Array and x_1.size() > 1 else J.gi(x_1, 1.0))
		var _f22 = func(a = null, b = null):
			return (J.n(L_GameMap.tripSteps((a[0] if a is Array and a.size() > 0 else J.gi(a, 0.0)))) - J.n(L_GameMap.tripSteps((b[0] if b is Array and b.size() > 0 else J.gi(b, 0.0)))))
		var c = J.gi(J.mc_sort(J.mc_filter(J.mc_map(J.mc_filter(L_GameMap.MAP_IDS, _f9), _f20), _f21), _f22), 0.0)
		if not (c is Array or c is Dictionary or (c and c == c)):
			break
			pass
		var m = L_GameRoads.siteAct((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)), (c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0)))
		if (m == null):
			break
			pass
		if (m is String and m == ""):
			siteFight(B)
			pass
		pass

static func favLeft(B = null):
	var w = L_GameVillages.vilWeek()
	if (not J.eq((B.get("fw") if B is Dictionary else J.g(B, "fw")), w)):
		if B is Dictionary: B["fw"] = w
		else: J.sk(B, "fw", w)
		if B is Dictionary: B["f0"] = L_GamePlayer.T_("favors")
		else: J.sk(B, "f0", L_GamePlayer.T_("favors"))
		pass
	return (J.eq(L_GamePlayer.T_("favors"), (B.get("f0") if B is Dictionary else J.g(B, "f0"))) if J.t(J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 10.0)) else J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 10.0))

static func vilBot(B = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON))):
		return null
	if J.eq((B.get("villages") if B is Dictionary else J.g(B, "villages")), "raid"):
		if (((J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 10.0) and (not J.eq((B.get("raidW") if B is Dictionary else J.g(B, "raidW")), L_GameVillages.vilWeek()))) and J.eq((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), L_GameData.WATCHES)) and (J.t(L_GamePhasesTown.armyRoom()) or J.t(L_GamePhasesTown.reserveRoom()))):
			var _f1 = func(x = null):
				var _t2 = (not J.t(L_GameVillages.vilGone(x)))
				return (L_GameMap.mapCan(J.g(J.gi(L_GameVillages.VILLAGES, x), "node"), 2.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
			var _f3 = func(a = null, b = null):
				return (J.n(L_GameMap.tripSteps(J.g(J.gi(L_GameVillages.VILLAGES, a), "node"))) - J.n(L_GameMap.tripSteps(J.g(J.gi(L_GameVillages.VILLAGES, b), "node"))))
			var v = J.gi(J.mc_sort(J.mc_filter(L_GameVillages.VIL_IDS, _f1), _f3), 0.0)
			if ((v is Array or v is Dictionary or (v and v == v)) and J.eq(L_GameVillages.vilAct(J.g(J.gi(L_GameVillages.VILLAGES, v), "node"), "raid"), "")):
				if B is Dictionary: B["raidW"] = L_GameVillages.vilWeek()
				else: J.sk(B, "raidW", L_GameVillages.vilWeek())
				siteFight(B)
				pass
			pass
		return null
	if J.t(favLeft(B)):
		var _f4 = func(id = null):
			var _t5 = L_GameVillages.buryOpen(id)
			var _t6 = (L_GameMap.mapSeen(id) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
			return (L_GameMap.mapCan(id, 1.0) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)
		var f = J.mc_find(L_GameMap.MAP_IDS, _f4)
		if (f is Array or f is Dictionary or (f and f == f)):
			L_GameVillages.buryField(f)
			pass
		pass
	if (((J.t(favLeft(B)) and J.t(L_GameVillages.favOpen("grey", "worker"))) and J.t(J.length_((J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies") if J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies")) else [])))) and J.t(L_GameMap.mapCan("vg", 1.0))):
		L_GameVillages.vilAct("vg", "worker")
		pass
	if (J.t(favLeft(B)) and J.eq((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), L_GameData.WATCHES)):
		var _f7 = func(x_1 = null):
			var _t8 = L_GameVillages.favOpen(x_1, "cart")
			var _t9 = (J.le(L_GameMap.tripSteps(J.g(J.gi(L_GameVillages.VILLAGES, x_1), "node")), 2.0) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
			return (L_GameMap.mapCan(J.g(J.gi(L_GameVillages.VILLAGES, x_1), "node"), 2.0) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)
		var v_1 = J.mc_find(L_GameVillages.VIL_IDS, _f7)
		if ((v_1 is Array or v_1 is Dictionary or (v_1 and v_1 == v_1)) and J.eq(L_GameVillages.vilAct(J.g(J.gi(L_GameVillages.VILLAGES, v_1), "node"), "escort"), "")):
			siteFight(B)
			pass
		pass
	if ((((J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0) >= 2.0) and (not J.eq((B.get("tribW") if B is Dictionary else J.g(B, "tribW")), L_GameVillages.vilWeek()))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) and J.ge((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 2.0)):
		var t = (J.n(L_GameVillages.VIL_TRIB) * J.n(L_GameRoads.priceK()))
		var _f10 = func(x_2 = null):
			var _t11 = (not J.t(L_GameVillages.vilShut(x_2)))
			var _t12 = (J.le(L_GameVillages.vilSt(x_2), J.add(L_GameSpokes.SPK_VB_AT, 10.0)) if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else _t11)
			return (L_GameMap.mapCan(J.g(J.gi(L_GameVillages.VILLAGES, x_2), "node"), 1.0) if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else _t12)
		var _f13 = func(a_1 = null, b_1 = null):
			return (J.n(L_GameVillages.vilSt(a_1)) - J.n(L_GameVillages.vilSt(b_1)))
		var near = (J.gi(J.mc_sort(J.mc_filter(L_GameVillages.VIL_IDS, _f10), _f13), 0.0) if (((not J.eq(J.typeof_(L_GameSpokes.SPOKES_ON), "undefined")) and (L_GameSpokes.SPOKES_ON is Array or L_GameSpokes.SPOKES_ON is Dictionary or (L_GameSpokes.SPOKES_ON and L_GameSpokes.SPOKES_ON == L_GameSpokes.SPOKES_ON))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "spokes"))) else null)
		var _f14 = func(x_3 = null):
			var _t15 = (not J.t(L_GameVillages.vilShut(x_3)))
			var _t16 = (J.le(L_GameMap.tripSteps(J.g(J.gi(L_GameVillages.VILLAGES, x_3), "node")), 2.0) if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else _t15)
			return (L_GameMap.mapCan(J.g(J.gi(L_GameVillages.VILLAGES, x_3), "node"), 1.0) if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else _t16)
		var _f17 = func(a_2 = null, b_2 = null):
			return (J.n(L_GameVillages.vilSt(a_2)) - J.n(L_GameVillages.vilSt(b_2)))
		var v_2 = (near if (near is Array or near is Dictionary or (near and near == near)) else J.gi(J.mc_sort(J.mc_filter(L_GameVillages.VIL_IDS, _f14), _f17), 0.0))
		if ((v_2 is Array or v_2 is Dictionary or (v_2 and v_2 == v_2)) and J.gt(J.g(L_GameData.S, "gold"), (J.n(t) * 8.0))):
			var id_1 = J.g(J.gi(L_GameVillages.VILLAGES, v_2), "node")
			if J.t(L_GameVillages.vilAct(id_1, "tribute")):
				if B is Dictionary: B["tribW"] = L_GameVillages.vilWeek()
				else: J.sk(B, "tribW", L_GameVillages.vilWeek())
				pass
			if ((v_2 is String and v_2 == "aldric") and J.ge(L_GameDread.dreadOf(), 50.0)):
				L_GameVillages.vilAct(id_1, "incense")
				pass
			pass
		pass

static func phylBot(B = null):
	if (((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "phyl"))) or (not J.eq(J.typeof_(J.fv(L_GamePhyl.phylCan)), "function"))):
		return null
	var c = L_GamePhyl.corr()
	if (J.ge(c, 50.0) and not J.t((B.get("c50") if B is Dictionary else J.g(B, "c50")))):
		if B is Dictionary: B["c50"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		else: J.sk(B, "c50", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		pass
	if (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 50.0) and ((B.get("cAt50") if B is Dictionary else J.g(B, "cAt50")) == null)):
		if B is Dictionary: B["cAt50"] = c
		else: J.sk(B, "cAt50", c)
		pass
	if (J.t(L_GamePhyl.phylCan()) and J.t(L_GamePhyl.phylBind("clasp"))):
		if B is Dictionary: B["phylDay"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		else: J.sk(B, "phylDay", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		pass
	if ((J.eq(J.typeof_(J.fv(L_GamePhyl.takeForm)), "function") and not J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "form"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "forms"))):
		var k = ((B.get("form") if B is Dictionary else J.g(B, "form")) if (J.t((B.get("form") if B is Dictionary else J.g(B, "form"))) and J.t(L_GamePhyl.formCan((B.get("form") if B is Dictionary else J.g(B, "form"))))) else J.mc_find(L_GamePhyl.FORM_IDS, J.fv(L_GamePhyl.formCan)))
		if ((k is Array or k is Dictionary or (k and k == k)) and J.t(L_GamePhyl.takeForm(k))):
			if B is Dictionary: B["formK"] = k
			else: J.sk(B, "formK", k)
			if B is Dictionary: B["formDay"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(B, "formDay", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			pass
		pass
	if J.t(L_GamePhyl.hungerOpen()):
		L_GamePhyl.hungerAnswer((not not J.t(L_GamePhyl.hungerVictim())))
		pass
	if (J.ge(c, 80.0) and J.eq(J.typeof_(J.fv(L_GamePhasesTown.canHonour)), "function")):
		var L_ = ((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else [])
		var _f1 = func(e = null):
			return L_GamePhasesTown.canHonour(e)
		var i = J.mc_findIndex(L_, _f1)
		if (J.ge(i, 0.0) and J.gt(J.g(L_GameData.S, "gold"), (J.n(L_GamePhasesTown.honourCost(J.gi(L_, i))) * 6.0))):
			L_GamePhasesTown.honour(i)
			pass
		pass

static func town(B = null):
	if (J.eq(J.typeof_(J.fv(L_GameCollection.collCheck)), "function") and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		var sel = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
		L_GamePlayer.checkTitles()
		if (J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and (not J.eq(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel"), sel))):
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel", sel)
			L_GamePlayer.syncArmy()
			pass
		pass
	if (((J.eq(J.typeof_(J.fv(L_GameCollection.titleInscribe)), "function") and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "insc"))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) and J.lt(J.length_(L_GameCollection.inscList()), L_GameCollection.inscSlots())):
		for f in J.iter(["army", "endless", "hero", "rival", "gate"]):
			if J.ge(J.length_(L_GameCollection.inscList()), L_GameCollection.inscSlots()):
				break
				pass
			if J.t(L_GameCollection.inscOn(f)):
				continue
				pass
			var _f1 = func(t = null):
				var _t2 = J.eq(L_GameCollection.famOf(t), f)
				var _t3 = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
				var _t4 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got") if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
				var _t5 = (J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "got"), (t.get("id") if t is Dictionary else J.g(t, "id"))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
				return (((not (f is String and f == "gate")) if J.t((not (f is String and f == "gate"))) else (L_GameCollection.titleGate(t) == null)) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
			var t_1 = J.mc_find(L_GamePlayer.TITLES, _f1)
			if (t_1 is Array or t_1 is Dictionary or (t_1 and t_1 == t_1)):
				L_GameCollection.titleInscribe((t_1.get("id") if t_1 is Dictionary else J.g(t_1, "id")))
				pass
			pass
		pass
	if ((((J.eq(J.typeof_(J.fv(L_GameMap.siteVisit)), "function") and (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) and J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0)) and not J.t((B.get("force") if B is Dictionary else J.g(B, "force")))):
		if (((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "villages"))) and J.eq(J.typeof_(J.fv(vilBot)), "function")) and J.eq(J.typeof_(J.fv(L_GameVillages.vilAct)), "function")):
			vilBot(B)
			pass
		if J.t((B.get("full") if B is Dictionary else J.g(B, "full"))):
			phylBot(B)
			pass
		var _f6 = func(id = null):
			var _t7 = J.mc_includes(["grave", "field"], J.g(J.gi(L_GameMap.VALLEY_NODES, id), "k"))
			var _t8 = (L_GameMap.mapSeen(id) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
			var _t9 = (L_GameMap.siteReady(id) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
			var _t11 = (L_GameMap.mapCan(id, 1.0) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)
			var _t12 = _t11
			if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)):
				var _t13 = L_GamePhasesTown.armyRoom()
				_t12 = (_t13 if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else (L_GamePhasesTown.reserveRoom() if J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id), "k"), "field") else J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id), "k"), "field")))
			return _t12
		var _f14 = func(a = null, b = null):
			return (J.n(L_GameMap.tripSteps(a)) - J.n(L_GameMap.tripSteps(b)))
		var ids = J.mc_sort(J.mc_filter(L_GameMap.MAP_IDS, _f6), _f14)
		if J.t((float(ids.size()) if ids is Array else J.length_(ids))):
			L_GameMap.siteVisit((ids[0] if ids is Array and ids.size() > 0 else J.gi(ids, 0.0)))
			pass
		if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "roads"))) and J.eq(J.typeof_(J.fv(L_GameRoads.siteAct)), "function")):
			roadsBot(B)
			pass
		var _t15 = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
		var i = (J.length_((_t15 if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else [])) - 1.0)
		var _first16 = true
		while true:
			if not _first16:
				i = J.n(i) + -1.0
				pass
			_first16 = false
			if not (J.ge(i, 0.0)):
				break
			if (not J.t(L_GamePhasesTown.armyRoom()) and not J.t(L_GamePhasesTown.reserveRoom())):
				break
				pass
			L_GameMap.siteRaise(i)
			pass
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var SO = ((B.get("stats") if B is Dictionary else J.g(B, "stats")) if J.t((B.get("stats") if B is Dictionary else J.g(B, "stats"))) else STAT_ORDER)
	while J.gt((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 0.0):
		var _o17 = B
		var _t18 = J.n((_o17.get("statI") if _o17 is Dictionary else J.g(_o17, "statI")))
		if _o17 is Dictionary: _o17["statI"] = _t18 + 1.0
		else: J.sk(_o17, "statI", _t18 + 1.0)
		L_GamePlayer.alloc(J.gi(SO, J.mod(_t18, (float(SO.size()) if SO is Array else J.length_(SO)))))
		pass
	if (J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))) and J.t((B.get("mod") if B is Dictionary else J.g(B, "mod")))):
		var id_1 = J.gi(J.mc_split((B.get("mod") if B is Dictionary else J.g(B, "mod")), ":"), 0.0)
		while ((J.gt((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 0.0) and J.lt(L_GameData.sk(id_1), L_GameSkillsMarket.SK_MAX)) and J.ge((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), L_GameSkillsMarket.skReq(J.gi(L_GameSkillsMarket.SKILL, id_1), J.add(L_GameData.sk(id_1), 1.0)))):
			var sp = (P_.get("sp") if P_ is Dictionary else J.g(P_, "sp"))
			L_GameSkillsMarket.learnSkill(id_1)
			if J.eq((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), sp):
				break
				pass
			pass
		pass
	if J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))):
		var again = true
		while ((again is Array or again is Dictionary or (again and again == again)) and J.gt((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 0.0)):
			again = false
			var rank = 1.0
			var _first19 = true
			while true:
				if not _first19:
					rank = J.n(rank) + 1.0
					pass
				_first19 = false
				if not ((J.le(rank, L_GameSkillsMarket.SK_MAX) and not (again is Array or again is Dictionary or (again and again == again)))):
					break
				var _f20 = func(x = null):
					return (not J.mc_includes(J.g(J.gi(L_GameProgression.PATHS, (B.get("lean") if B is Dictionary else J.g(B, "lean"))), "skills"), x))
				for id_2 in J.iter((J.concat_all([J.to_array(J.g(J.gi(L_GameProgression.PATHS, (B.get("lean") if B is Dictionary else J.g(B, "lean"))), "skills")), J.to_array(J.mc_filter(SKILL_ORDER, _f20))]) if (J.t((B.get("lean") if B is Dictionary else J.g(B, "lean"))) and J.t(J.gi(L_GameProgression.PATHS, (B.get("lean") if B is Dictionary else J.g(B, "lean"))))) else SKILL_ORDER)):
					if (J.eq(L_GameData.sk(id_2), (J.n(rank) - 1.0)) and J.ge((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), L_GameSkillsMarket.skReq(J.gi(L_GameSkillsMarket.SKILL, id_2), rank))):
						var sp_1 = (P_.get("sp") if P_ is Dictionary else J.g(P_, "sp"))
						L_GameSkillsMarket.learnSkill(id_2)
						if J.lt((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), sp_1):
							again = true
							break
							pass
						pass
					pass
				pass
			pass
		pass
	if (((J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))) and J.t((B.get("lean") if B is Dictionary else J.g(B, "lean")))) and J.t(J.gi(L_GameProgression.PATHS, (B.get("lean") if B is Dictionary else J.g(B, "lean"))))) and (not J.eq((P_.get("capPath") if P_ is Dictionary else J.g(P_, "capPath")), (B.get("lean") if B is Dictionary else J.g(B, "lean"))))):
		L_GameProgression.choosePath((B.get("lean") if B is Dictionary else J.g(B, "lean")))
		pass
	if (J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))) and (J.t((B.get("mods") if B is Dictionary else J.g(B, "mods"))) or J.t((B.get("mod") if B is Dictionary else J.g(B, "mod"))))):
		for id_3 in J.keys(L_GameFaithStory.SKILL_MODS):
			if (J.ge(L_GameData.sk(id_3), L_GameSkillsMarket.SK_MAX) and not J.t(L_GameFaithStory.skMod(id_3))):
				var f_1 = (J.mc_split((B.get("mod") if B is Dictionary else J.g(B, "mod")), ":") if J.t((B.get("mod") if B is Dictionary else J.g(B, "mod"))) else (B.get("mod") if B is Dictionary else J.g(B, "mod")))
				var c = ((f_1[1] if f_1 is Array and f_1.size() > 1 else J.gi(f_1, 1.0)) if ((f_1 is Array or f_1 is Dictionary or (f_1 and f_1 == f_1)) and J.eq((f_1[0] if f_1 is Array and f_1.size() > 0 else J.gi(f_1, 0.0)), id_3)) else (B.get("mods") if B is Dictionary else J.g(B, "mods")))
				if ((c is String and c == "a") or (c is String and c == "b")):
					L_GameFaithStory.chooseMod(id_3, c)
					pass
				pass
			pass
		pass
	if ((J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))) and J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), L_GamePhasesTown.ULT_LV)) and (not J.eq(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "ult"), ((B.get("ult") if B is Dictionary else J.g(B, "ult")) if J.t((B.get("ult") if B is Dictionary else J.g(B, "ult"))) else "toll")))):
		L_GamePhasesTown.chooseUlt(((B.get("ult") if B is Dictionary else J.g(B, "ult")) if J.t((B.get("ult") if B is Dictionary else J.g(B, "ult"))) else "toll"))
		pass
	if ((J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "runes"))) and J.eq(J.typeof_(J.fv(L_GameBuilds.slotRune)), "function")):
		for s in J.iter(L_GameSkillsMarket.SKILLS):
			if (J.eq((s.get("type") if s is Dictionary else J.g(s, "type")), "active") and J.t(L_GameData.sk((s.get("id") if s is Dictionary else J.g(s, "id"))))):
				var want = J.mc_find([((J.s((s.get("id") if s is Dictionary else J.g(s, "id"))) + "_") + J.s(((B.get("runes") if B is Dictionary else J.g(B, "runes")) if J.t((B.get("runes") if B is Dictionary else J.g(B, "runes"))) else "a"))), ((J.s((s.get("id") if s is Dictionary else J.g(s, "id"))) + "_") + ("b" if J.eq(((B.get("runes") if B is Dictionary else J.g(B, "runes")) if J.t((B.get("runes") if B is Dictionary else J.g(B, "runes"))) else "a"), "a") else "a"))], J.fv(L_GameBuilds.runeOwned))
				if ((want is Array or want is Dictionary or (want and want == want)) and not (J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes")) and J.eq(J.gi(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "runes"), (s.get("id") if s is Dictionary else J.g(s, "id"))), want))):
					L_GameBuilds.slotRune((s.get("id") if s is Dictionary else J.g(s, "id")), want)
					pass
				pass
			pass
		pass
	if ((J.t((B.get("faith") if B is Dictionary else J.g(B, "faith"))) and J.t((L_GamePhasesTown.faithOpen() if J.eq(J.typeof_(J.fv(L_GamePhasesTown.faithOpen)), "function") else J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), L_GamePantheon.FAITH_LV)))) and not J.t(L_GamePantheon.faithOf())):
		L_GamePantheon.swear((B.get("faith") if B is Dictionary else J.g(B, "faith")))
		pass
	if (((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "calls"))) and J.eq(J.typeof_(J.fv(L_GamePantheon.forecast)), "function")) and J.t(L_GamePantheon.forecast())):
		botOmens()
		pass
	if (J.eq(J.typeof_(J.fv(L_GameSkillsMarket.markPend)), "function") and not (J.t((B.get("off") if B is Dictionary else J.g(B, "off"))) and J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "marks")))):
		for m in J.iter(L_GameSkillsMarket.raidPool()):
			while (J.t(L_GameSkillsMarket.markPend(m)) and J.t(L_GameSkillsMarket.chooseMark((m.get("uid") if m is Dictionary else J.g(m, "uid")), J.gi(L_GameSkillsMarket.markOpts(m), 0.0)))):
				pass
			pass
		pass
	var _f21 = func(it = null):
		return J.add(J.add(J.add(J.add(itemScore(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))), (((40.0 + J.div(J.n(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d")), 2.0)) if J.t((B.get("rbOn") if B is Dictionary else J.g(B, "rbOn"))) else (((40.0 + J.div(J.n(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d")), 2.0)) * J.n((L_GamePurse.rsRbOut() if J.eq(J.typeof_(J.fv(L_GamePurse.rsRbOut)), "function") else L_GameRift.RB_OUT))) if ((not J.eq(J.typeof_(L_GameData.PACE_ON), "undefined")) and (L_GameData.PACE_ON is Array or L_GameData.PACE_ON is Dictionary or (L_GameData.PACE_ON and L_GameData.PACE_ON == L_GameData.PACE_ON))) else 0.0)) if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "riftborn"))) and J.t((it.get("rb") if it is Dictionary else J.g(it, "rb")))) else 0.0)), (30.0 if (J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.t((it.get("hf") if it is Dictionary else J.g(it, "hf")))) else 0.0)), (40.0 if (J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.t((it.get("ab") if it is Dictionary else J.g(it, "ab")))) else 0.0)), (10.0 if (J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.t((it.get("dv") if it is Dictionary else J.g(it, "dv")))) else 0.0))
	var isc = _f21
	for sl in J.iter(L_GameData.GEAR_SLOTS):
		var cur = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)
		var best = null
		var bs = (J.fcall(isc, [cur]) if (cur is Array or cur is Dictionary or (cur and cur == cur)) else (-1.0))
		for it_1 in J.iter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))):
			var d = J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id")))
			if (J.eq((d.get("slot") if d is Dictionary else J.g(d, "slot")), sl) and J.gt(J.fcall(isc, [it_1]), bs)):
				best = it_1
				bs = J.fcall(isc, [it_1])
				pass
			pass
		if (best is Array or best is Dictionary or (best and best == best)):
			L_GameRuns.equip((best.get("u") if best is Dictionary else J.g(best, "u")))
			pass
		pass
	if ((J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "mgear"))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		for m_1 in J.iter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))):
			if J.t((m_1.get("armed") if m_1 is Dictionary else J.g(m_1, "armed"))):
				for sl_1 in J.iter(L_GameData.GEAR_SLOTS):
					var cur_1 = (J.gi((m_1.get("eq") if m_1 is Dictionary else J.g(m_1, "eq")), sl_1) if J.t((m_1.get("eq") if m_1 is Dictionary else J.g(m_1, "eq"))) else (m_1.get("eq") if m_1 is Dictionary else J.g(m_1, "eq")))
					var best_1 = null
					var bs_1 = (J.add(itemScore(J.gi(L_GameData.ITEM, (cur_1.get("id") if cur_1 is Dictionary else J.g(cur_1, "id")))), (50.0 if J.t(J.g(J.gi(L_GameData.ITEM, (cur_1.get("id") if cur_1 is Dictionary else J.g(cur_1, "id"))), "flag")) else 0.0)) if (cur_1 is Array or cur_1 is Dictionary or (cur_1 and cur_1 == cur_1)) else (-1.0))
					for it_2 in J.iter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))):
						var d_1 = J.gi(L_GameData.ITEM, (it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id")))
						var sc = J.add(itemScore(d_1), (50.0 if J.t((d_1.get("flag") if d_1 is Dictionary else J.g(d_1, "flag"))) else 0.0))
						if (J.eq((d_1.get("slot") if d_1 is Dictionary else J.g(d_1, "slot")), sl_1) and J.gt(sc, bs_1)):
							best_1 = it_2
							bs_1 = sc
							pass
						pass
					if (best_1 is Array or best_1 is Dictionary or (best_1 and best_1 == best_1)):
						L_GameRuns.giveGear((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), (best_1.get("u") if best_1 is Dictionary else J.g(best_1, "u")))
						pass
					pass
				pass
			pass
		pass
	if ((not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "specs")) and J.eq(J.typeof_(J.fv(L_GameArmy.chooseMSpec)), "function")) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		var T_ = {"vanguard": "bastion", "striker": "cleaver", "mender": "saint", "reaper": "executioner", "hexer": "malign"}
		for m_2 in J.iter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))):
			if J.t(L_GameArmy.mspecPend(m_2)):
				L_GameArmy.chooseMSpec((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")), J.gi(T_, (m_2.get("role") if m_2 is Dictionary else J.g(m_2, "role"))))
				pass
			pass
		pass
	if not J.t(J.g(B.get("off"), "keep")): wearKeeps()
	if (((J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "charms"))) and J.eq(J.typeof_(J.fv(L_GameArmy.craftCharm)), "function")) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		var want_1 = ["banner", "shield", "call", "stance", "pack", "frenzy", "marker", "ambush", "thief", "skirm", "burrow", "thorns", "hexer", "bomb", "purify", "sapper"]
		var _f22 = func(m_3 = null):
			return (not J.t((m_3.get("charm") if m_3 is Dictionary else J.g(m_3, "charm"))))
		var need_ = J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f22))
		var g = 0.0
		var _first23 = true
		while true:
			if not _first23:
				g = J.n(g) + 1.0
				pass
			_first23 = false
			if not (J.lt(g, need_)):
				break
			var _f24 = func(x_1 = null):
				return (not J.t(L_GameArmy.craftWhy(x_1)))
			var _f25 = func(a_1 = null, b_1 = null):
				var _t26 = (J.mc_indexOf(want_1, J.gi(L_GameKits.KIT_OF, a_1)) - J.mc_indexOf(want_1, J.gi(L_GameKits.KIT_OF, b_1)))
				return (_t26 if (_t26 is Array or _t26 is Dictionary or (_t26 and _t26 == _t26)) else (J.n(L_GameArmy.charmV({"k": J.gi(L_GameKits.KIT_OF, b_1), "src": b_1})) - J.n(L_GameArmy.charmV({"k": J.gi(L_GameKits.KIT_OF, a_1), "src": a_1}))))
			var n = J.gi(J.mc_sort(J.mc_filter(L_GameArmy.charmKinds(), _f24), _f25), 0.0)
			if (not (n is Array or n is Dictionary or (n and n == n)) or J.lt(J.g(L_GameData.S, "gold"), (J.n(L_GameArmy.charmCost(n)) * 3.0))):
				break
				pass
			L_GameArmy.craftCharm(n)
			pass
		var DEF = ["shield", "stance", "skirm", "burrow", "thorns", "call"]
		var _f27 = func(x_2 = null):
			return (not J.t((x_2.get("charm") if x_2 is Dictionary else J.g(x_2, "charm"))))
		for m_4 in J.iter(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f27)):
			var P__1 = ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.t((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))) else [])
			if not J.t((float(P__1.size()) if P__1 is Array else J.length_(P__1))):
				break
				pass
			var front = J.eq((m_4.get("role") if m_4 is Dictionary else J.g(m_4, "role")), "vanguard")
			var _f28 = func(c_1 = null):
				return J.eq(front, J.mc_includes(DEF, (c_1.get("k") if c_1 is Dictionary else J.g(c_1, "k"))))
			var i_1 = J.mc_findIndex(P__1, _f28)
			if J.lt(i_1, 0.0):
				i_1 = 0.0
				pass
			L_GameArmy.giveCharm((m_4.get("uid") if m_4 is Dictionary else J.g(m_4, "uid")), i_1)
			pass
		pass
	if (((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "riftborn"))) and J.eq(J.typeof_(J.fv(L_GameRift.attune)), "function")) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		for sl_2 in J.iter(L_GameData.GEAR_SLOTS):
			var it_3 = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_2)
			if ((it_3 is Array or it_3 is Dictionary or (it_3 and it_3 == it_3)) and J.t((it_3.get("rb") if it_3 is Dictionary else J.g(it_3, "rb")))):
				while J.t(L_GameRift.attune((it_3.get("u") if it_3 is Dictionary else J.g(it_3, "u")))):
					pass
				pass
			pass
		pass
	if J.t((B.get("full") if B is Dictionary else J.g(B, "full"))):
		if ((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.eq(J.typeof_(J.fv(L_GameRivalArc.wagerOpen)), "function")) and J.t(L_GameRivalArc.wagerOpen())) and J.t(L_GameRivalTrials.rivalToday())) and not J.t(J.g(L_GameRivalArc.arc(), "wg"))):
			var _f29 = func(a_2 = null, b_2 = null):
				return (J.n(cval(a_2)) - J.n(cval(b_2)))
			var c_2 = J.gi(J.mc_sort(J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), J.fv(L_GameRivalArc.canStake)), _f29), 0.0)
			if (c_2 is Array or c_2 is Dictionary or (c_2 and c_2 == c_2)):
				L_GameRivalArc.wager((c_2.get("uid") if c_2 is Dictionary else J.g(c_2, "uid")))
				pass
			pass
		if not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "town2")):
			botOrders(B)
			pass
		if (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "bounty")) and J.t(L_GamePhasesTown.townOpen())):
			var i_2 = 0.0
			var _first30 = true
			while true:
				if not _first30:
					i_2 = J.n(i_2) + 1.0
					pass
				_first30 = false
				if not (J.lt(i_2, 3.0)):
					break
				L_GamePhasesTown.claimBounty(i_2)
				pass
			pass
		if not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "salvage")):
			for it_4 in J.iter(J.mc_slice((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))):
				if (((((not J.t(J.g(J.gi(L_GameData.ITEM, (it_4.get("id") if it_4 is Dictionary else J.g(it_4, "id"))), "uq")) and J.ge(J.g(J.gi(L_GameData.ITEM, (it_4.get("id") if it_4 is Dictionary else J.g(it_4, "id"))), "tier"), 2.0)) and not J.t((it_4.get("rb") if it_4 is Dictionary else J.g(it_4, "rb")))) and not J.t((it_4.get("hf") if it_4 is Dictionary else J.g(it_4, "hf")))) and not J.t((it_4.get("ab") if it_4 is Dictionary else J.g(it_4, "ab")))) and not J.t((it_4.get("dv") if it_4 is Dictionary else J.g(it_4, "dv")))):
					L_GamePhasesTown.salvage((it_4.get("u") if it_4 is Dictionary else J.g(it_4, "u")))
					pass
				pass
			pass
		pass
	if J.t((B.get("market") if B is Dictionary else J.g(B, "market"))):
		if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "forge"))) and J.eq(J.typeof_(J.fv(L_GameForge.heartforge)), "function")):
			hfPolicy(B)
			pass
		if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "brew"))) and J.eq(J.typeof_(J.fv(L_GameBrew.brewIt)), "function")):
			brewPolicy(B)
			pass
		var consKept = (consSew(B) if J.eq(J.typeof_(J.fv(consSew)), "function") else {})
		if not (J.eq(J.typeof_(J.fv(L_GamePantheon.vowWarn)), "function") and J.t(L_GamePantheon.vowWarn("sell"))):
			L_GameSkillsMarket.sellAllTrophies()
			pass
		J.call_static("Object", "assign", [(L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), consKept])
		for it_5 in J.iter(J.mc_slice((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))):
			if ((not J.t(J.g(J.gi(L_GameData.ITEM, (it_5.get("id") if it_5 is Dictionary else J.g(it_5, "id"))), "uq")) and not J.t((it_5.get("rb") if it_5 is Dictionary else J.g(it_5, "rb")))) and not J.t((it_5.get("hf") if it_5 is Dictionary else J.g(it_5, "hf")))):
				L_GameGateRules.sellItem((it_5.get("u") if it_5 is Dictionary else J.g(it_5, "u")))
				pass
			pass
		var _f31 = func(s_1 = null, i_3 = null):
			if J.t((s_1.get("sold") if s_1 is Dictionary else J.g(s_1, "sold"))):
				return null
			var d_2 = J.gi(L_GameData.ITEM, (s_1.get("id") if s_1 is Dictionary else J.g(s_1, "id")))
			var cur_2 = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), (d_2.get("slot") if d_2 is Dictionary else J.g(d_2, "slot")))
			if (((not (cur_2 is Array or cur_2 is Dictionary or (cur_2 and cur_2 == cur_2)) or J.gt(itemScore(d_2), J.fcall(isc, [cur_2]))) and ((J.n(J.g(L_GameData.S, "gold")) - J.n(L_GameSkillsMarket.buyPrice(d_2))) >= (J.n(J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", [])) * 2.0))) and J.t(L_GameSkillsMarket.buyStock(i_3))):
				var it_6 = J.gi((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), (J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))) - 1.0))
				L_GameRuns.equip((it_6.get("u") if it_6 is Dictionary else J.g(it_6, "u")))
				for x_3 in J.iter(J.mc_slice((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")))):
					if ((not J.t(J.g(J.gi(L_GameData.ITEM, (x_3.get("id") if x_3 is Dictionary else J.g(x_3, "id"))), "uq")) and not J.t((x_3.get("rb") if x_3 is Dictionary else J.g(x_3, "rb")))) and not J.t((x_3.get("hf") if x_3 is Dictionary else J.g(x_3, "hf")))):
						L_GameGateRules.sellItem((x_3.get("u") if x_3 is Dictionary else J.g(x_3, "u")))
						pass
					pass
				pass
		J.mc_forEach(L_GameSkillsMarket.shopStock(), _f31)
		while J.t(L_GameSkillsMarket.buyPotion("hp")):
			pass
		while J.t(L_GameSkillsMarket.buyPotion("mp")):
			pass
		while J.t(L_GameSkillsMarket.buySalt()):
			pass
		var reserve = (J.n(J.add(J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", []), J.mcall((L_GameSkillsMarket.POTIONS.get("mp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "mp")), "price", []))) * J.n(L_GameSkillsMarket.BELT_MAX))
		if J.t((B.get("full") if B is Dictionary else J.g(B, "full"))):
			if ((J.eq(J.typeof_(J.fv(L_GamePhasesTown.repairBuilding)), "function") and J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")))) and J.t(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "dmg"))):
				L_GamePhasesTown.repairBuilding()
				pass
			if (((J.t(L_GamePhasesTown.townOpen()) and (not J.eq(J.typeof_(L_GameWorkshop.CONS_ON), "undefined"))) and (L_GameWorkshop.CONS_ON is Array or L_GameWorkshop.CONS_ON is Dictionary or (L_GameWorkshop.CONS_ON and L_GameWorkshop.CONS_ON == L_GameWorkshop.CONS_ON))) and J.t(L_GameTown2.bOpen("workshop"))):
				if J.lt(L_GamePhasesTown.blRaw("workshop"), 2.0):
					var c_3 = L_GamePhasesTown.buildCost("workshop")
					if ((c_3 is Array or c_3 is Dictionary or (c_3 and c_3 == c_3)) and J.ge((J.n(J.g(L_GameData.S, "gold")) - J.n((c_3[0] if c_3 is Array and c_3.size() > 0 else J.gi(c_3, 0.0)))), reserve)):
						L_GamePhasesTown.build("workshop")
						pass
					pass
				consBot(B, reserve)
				pass
			if J.t(L_GamePhasesTown.townOpen()):
				for k in J.iter(["crypt", "ossuary", "altar", "forge"]):
					var c_4 = L_GamePhasesTown.buildCost(k)
					if ((not J.t(J.gi((B.get("off") if B is Dictionary else J.g(B, "off")), k)) and (c_4 is Array or c_4 is Dictionary or (c_4 and c_4 == c_4))) and J.ge((J.n(J.g(L_GameData.S, "gold")) - J.n((c_4[0] if c_4 is Array and c_4.size() > 0 else J.gi(c_4, 0.0)))), reserve)):
						L_GamePhasesTown.build(k)
						pass
					pass
				pass
			if ((J.t(L_GamePhasesTown.townOpen()) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "town2"))) and J.eq(J.typeof_(J.fv(townPolicy)), "function")):
				townPolicy(B, reserve)
				pass
			if (J.eq(J.typeof_(J.fv(L_GameSiege2.buildWork)), "function") and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "siegetiers"))):
				for k_1 in J.iter(["caltrops", "palisade"]):
					if (J.t(J.gi(L_GameSiege2.WORKS, k_1)) and J.ge((J.n(J.g(L_GameData.S, "gold")) - J.n(J.g(J.gi(L_GameSiege2.WORKS, k_1), "g"))), reserve)):
						L_GameSiege2.buildWork(k_1)
						pass
					pass
				pass
			if not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "enchant")):
				for sl_3 in J.iter(L_GameData.GEAR_SLOTS):
					var it_7 = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_3)
					if ((it_7 is Array or it_7 is Dictionary or (it_7 and it_7 == it_7)) and not J.t(J.g(J.gi(L_GameData.ITEM, (it_7.get("id") if it_7 is Dictionary else J.g(it_7, "id"))), "uq"))):
						while (J.lt(J.length_(((it_7.get("ro") if it_7 is Dictionary else J.g(it_7, "ro")) if J.t((it_7.get("ro") if it_7 is Dictionary else J.g(it_7, "ro"))) else [])), L_GamePhasesTown.lineMax(it_7)) and J.t(L_GamePhasesTown.enchant((it_7.get("u") if it_7 is Dictionary else J.g(it_7, "u")), (-1.0)))):
							pass
						pass
					pass
				pass
			if (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "awaken")) and J.eq(J.typeof_(J.fv(L_GamePhasesTown.awaken)), "function")):
				var g_1 = 0.0
				var _first32 = true
				while true:
					if not _first32:
						g_1 = J.n(g_1) + 1.0
						pass
					_first32 = false
					if not (J.lt(g_1, 25.0)):
						break
					var _f33 = func(sl_4 = null):
						return J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_4)
					var _f34 = func(it_8 = null):
						return (L_GamePhasesTown.canAwaken(it_8) if (it_8 is Array or it_8 is Dictionary or (it_8 and it_8 == it_8)) else it_8)
					var _f35 = func(a_3 = null, b_3 = null):
						return (J.n(J.g(L_GamePhasesTown.awakenCost(a_3), "g")) - J.n(J.g(L_GamePhasesTown.awakenCost(b_3), "g")))
					var c_5 = J.gi(J.mc_sort(J.mc_filter(J.mc_map(L_GameData.GEAR_SLOTS, _f33), _f34), _f35), 0.0)
					if ((not (c_5 is Array or c_5 is Dictionary or (c_5 and c_5 == c_5)) or ((J.n(J.g(L_GameData.S, "gold")) - J.n(J.g(L_GamePhasesTown.awakenCost(c_5), "g"))) < 10000.0)) or not J.t(L_GamePhasesTown.awaken((c_5.get("u") if c_5 is Dictionary else J.g(c_5, "u"))))):
						break
						pass
					pass
				pass
			if (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "temper")) and J.eq(J.typeof_(J.fv(L_GamePhasesTown.temper)), "function")):
				var g_2 = 0.0
				var _first36 = true
				while true:
					if not _first36:
						g_2 = J.n(g_2) + 1.0
						pass
					_first36 = false
					if not ((J.lt(g_2, 200.0) and J.gt(J.g(L_GameData.S, "gold"), 10000.0))):
						break
					var c_6 = []
					for sl_5 in J.iter(L_GameData.GEAR_SLOTS):
						var it_9 = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_5)
						if (it_9 is Array or it_9 is Dictionary or (it_9 and it_9 == it_9)):
							var _f37 = func(_r = null, i_4 = null):
								if (L_GamePhasesTown.temperTo(it_9, i_4) != null):
									J.mc_push(c_6, [L_GamePhasesTown.temperCost(it_9), it_9, i_4])
									pass
							J.mc_forEach(((it_9.get("ro") if it_9 is Dictionary else J.g(it_9, "ro")) if J.t((it_9.get("ro") if it_9 is Dictionary else J.g(it_9, "ro"))) else []), _f37)
							pass
						pass
					var _f38 = func(a_4 = null, b_4 = null):
						return (J.n((a_4[0] if a_4 is Array and a_4.size() > 0 else J.gi(a_4, 0.0))) - J.n((b_4[0] if b_4 is Array and b_4.size() > 0 else J.gi(b_4, 0.0))))
					J.mc_sort(c_6, _f38)
					if ((not J.t((float(c_6.size()) if c_6 is Array else J.length_(c_6))) or ((J.n(J.g(L_GameData.S, "gold")) - J.n(J.gi((c_6[0] if c_6 is Array and c_6.size() > 0 else J.gi(c_6, 0.0)), 0.0))) < 10000.0)) or not J.t(L_GamePhasesTown.temper(J.g(J.gi((c_6[0] if c_6 is Array and c_6.size() > 0 else J.gi(c_6, 0.0)), 1.0), "u"), J.gi((c_6[0] if c_6 is Array and c_6.size() > 0 else J.gi(c_6, 0.0)), 2.0)))):
						break
						pass
					pass
				pass
			if (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "fuse")) and J.ge(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots())):
				var by = {}
				for m_5 in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
					var _t39 = (J.gi(by, (m_5.get("role") if m_5 is Dictionary else J.g(m_5, "role"))) if J.t(J.gi(by, (m_5.get("role") if m_5 is Dictionary else J.g(m_5, "role")))) else [])
					J.si(by, (m_5.get("role") if m_5 is Dictionary else J.g(m_5, "role")), _t39)
					J.mc_push(_t39, m_5)
					pass
				var _f40 = func(a_5 = null):
					return ((float(a_5.size()) if a_5 is Array else J.length_(a_5)) >= 2.0)
				var _f41 = func(a_6 = null):
					var _f42 = func(x_4 = null, y = null):
						return (J.n(cval(x_4)) - J.n(cval(y)))
					return J.mc_slice(J.mc_sort(a_6, _f42), 0.0, 2.0)
				var _f43 = func(a_7 = null, b_5 = null):
					return (J.n(cval((a_7[0] if a_7 is Array and a_7.size() > 0 else J.gi(a_7, 0.0)))) - J.n(cval((b_5[0] if b_5 is Array and b_5.size() > 0 else J.gi(b_5, 0.0)))))
				var pair = J.gi(J.mc_sort(J.mc_map(J.mc_filter(J.call_static("Object", "values", [by]), _f40), _f41), _f43), 0.0)
				if ((pair is Array or pair is Dictionary or (pair and pair == pair)) and J.ge((J.n(J.g(L_GameData.S, "gold")) - J.n(L_GamePhasesTown.fuseCost((pair[0] if pair is Array and pair.size() > 0 else J.gi(pair, 0.0)), (pair[1] if pair is Array and pair.size() > 1 else J.gi(pair, 1.0))))), reserve)):
					L_GamePhasesTown.fuse(J.g((pair[0] if pair is Array and pair.size() > 0 else J.gi(pair, 0.0)), "uid"), J.g((pair[1] if pair is Array and pair.size() > 1 else J.gi(pair, 1.0)), "uid"))
					pass
				pass
			pass
		var _f44 = func(a_8 = null, b_6 = null):
			return (J.n(cval(b_6)) - J.n(cval(a_8)))
		for m_6 in J.iter(J.mc_sort(J.mc_slice((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), _f44)):
			while (J.ge((J.n(J.g(L_GameData.S, "gold")) - J.n(L_GameSkillsMarket.empowerCost(m_6))), reserve) and J.t(L_GameSkillsMarket.empower((m_6.get("uid") if m_6 is Dictionary else J.g(m_6, "uid"))))):
				pass
			pass
		if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "maus"))) and J.eq(J.typeof_(J.fv(L_GameFaithStory.raiseMaus)), "function")):
			var i_5 = 0.0
			var _first45 = true
			while true:
				if not _first45:
					i_5 = J.n(i_5) + 1.0
					pass
				_first45 = false
				if not (J.lt(i_5, L_GameFaithStory.MAUS_MAX)):
					break
				var _f46 = func(e = null):
					return (not J.t((e.get("maus") if e is Dictionary else J.g(e, "maus"))))
				var j = J.mc_findIndex(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), _f46)
				if ((J.lt(j, 0.0) or J.lt((J.n(J.g(L_GameData.S, "gold")) - J.n(L_GameFaithStory.mausCost())), reserve)) or not J.t(L_GameFaithStory.raiseMaus(j))):
					break
					pass
				pass
			pass
		if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "head"))) and J.eq(J.typeof_(J.fv(L_GamePhasesTown.carveHead)), "function")):
			var g_3 = 0.0
			var _first47 = true
			while true:
				if not _first47:
					g_3 = J.n(g_3) + 1.0
					pass
				_first47 = false
				if not (J.lt(g_3, 500.0)):
					break
				var M = ((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else [])
				var j_1 = [null]
				j_1[0] = (-1.0)
				var _f48 = func(e_1 = null, i_6 = null):
					if (J.lt(J.bor((e_1.get("hs") if e_1 is Dictionary else J.g(e_1, "hs")), 0.0), L_GamePhasesTown.HEAD_TOP) and (J.lt(j_1[0], 0.0) or J.lt(L_GamePhasesTown.headCost(e_1), L_GamePhasesTown.headCost(J.gi(M, j_1[0]))))):
						j_1[0] = i_6
						pass
				J.mc_forEach(M, _f48)
				if ((J.lt(j_1[0], 0.0) or ((J.n(J.g(L_GameData.S, "gold")) - J.n(L_GamePhasesTown.headCost(J.gi(M, j_1[0])))) < J.m_max_v([10000.0, reserve]))) or not J.t(L_GamePhasesTown.carveHead(j_1[0]))):
					break
					pass
				pass
			pass
		pass
	if J.t(useRes(B)):
		var i_7 = 0.0
		var _first49 = true
		while true:
			if not _first49:
				i_7 = J.n(i_7) + 1.0
				pass
			_first49 = false
			if not (J.lt(i_7, 20.0)):
				break
			var R = ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])
			var _f50 = func(a_9 = null, b_7 = null):
				return (J.n(cval(b_7)) - J.n(cval(a_9)))
			var r_1 = J.gi(J.mc_sort(J.mc_slice(R), _f50), 0.0)
			var _f51 = func(a_10 = null, b_8 = null):
				return (J.n(cval(a_10)) - J.n(cval(b_8)))
			var w = J.gi(J.mc_sort(J.mc_slice((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), _f51), 0.0)
			if not (r_1 is Array or r_1 is Dictionary or (r_1 and r_1 == r_1)):
				break
				pass
			if J.t(L_GamePhasesTown.armyRoom()):
				L_GamePhasesTown.toArmy((r_1.get("uid") if r_1 is Dictionary else J.g(r_1, "uid")))
				continue
				pass
			if (not (w is Array or w is Dictionary or (w and w == w)) or J.le(cval(r_1), cval(w))):
				break
				pass
			L_GamePhasesTown.swapReserve((w.get("uid") if w is Dictionary else J.g(w, "uid")), (r_1.get("uid") if r_1 is Dictionary else J.g(r_1, "uid")))
			pass
		if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.eq(J.typeof_(J.fv(L_GameLines.retireCan)), "function")) and (L_GameLines.LINES_ON is Array or L_GameLines.LINES_ON is Dictionary or (L_GameLines.LINES_ON and L_GameLines.LINES_ON == L_GameLines.LINES_ON))):
			var _f52 = func(a_11 = null, b_9 = null):
				return (J.n(cval(a_11)) - J.n(cval(b_9)))
			var w_1 = J.gi(J.mc_sort(J.mc_slice((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), _f52), 0.0)
			for m_7 in J.iter(J.mc_slice(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))):
				if (((w_1 is Array or w_1 is Dictionary or (w_1 and w_1 == w_1)) and J.t(L_GameLines.retireCan(m_7))) and J.lt(cval(m_7), cval(w_1))):
					L_GameLines.retire((m_7.get("uid") if m_7 is Dictionary else J.g(m_7, "uid")))
					pass
				pass
			var _f53 = func(a_12 = null, b_10 = null):
				return (J.n(b_10) - J.n(a_12))
			var A_ = J.mc_sort(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), J.fv(cval)), _f53)
			var _t54 = J.gi(A_, J.m_floor(J.div((float(A_.size()) if A_ is Array else J.length_(A_)), 2.0)))
			var top = (_t54 if (_t54 is Array or _t54 is Dictionary or (_t54 and _t54 == _t54)) else 0.0)
			for m_8 in J.iter(J.mc_slice((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))):
				if ((J.ge(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()) and J.t(L_GameLines.retireCan(m_8))) and J.le(cval(m_8), (J.n(top) - 100.0))):
					L_GameLines.retire((m_8.get("uid") if m_8 is Dictionary else J.g(m_8, "uid")))
					pass
				pass
			pass
		while J.ge(J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), L_GamePhasesTown.reserveMax()):
			var n0 = J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))
			var _f55 = func(a_13 = null, b_11 = null):
				return (J.n(cval(a_13)) - J.n(cval(b_11)))
			relOrRetire(J.g(J.gi(J.mc_sort(J.mc_slice((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), _f55), 0.0), "uid"))
			if J.ge(J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))), n0):
				break
				pass
			pass
		for m_9 in J.iter(J.mc_slice(((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")) if J.t((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting"))) else []))):
			L_GameRuns.release((m_9.get("uid") if m_9 is Dictionary else J.g(m_9, "uid")))
			pass
		pass
	else:
		if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.eq(J.typeof_(J.fv(L_GamePhasesTown.reserveOpen)), "function")) and J.t(L_GamePhasesTown.reserveOpen())):
			var _f56 = func(a_14 = null, b_12 = null):
				return (J.n(cval(b_12)) - J.n(cval(a_14)))
			for r_2 in J.iter(J.mc_sort(L_GamePhasesTown.benched(), _f56)):
				var _f57 = func(a_15 = null, b_13 = null):
					return (J.n(cval(a_15)) - J.n(cval(b_13)))
				var w_2 = J.gi(J.mc_sort(J.mc_slice((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), _f57), 0.0)
				if ((not J.t(L_GamePhasesTown.armyRoom()) and (w_2 is Array or w_2 is Dictionary or (w_2 and w_2 == w_2))) and J.gt(cval(r_2), cval(w_2))):
					relOrRetire((w_2.get("uid") if w_2 is Dictionary else J.g(w_2, "uid")))
					pass
				if (J.t(L_GamePhasesTown.armyRoom()) and J.mc_includes((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), r_2)):
					L_GamePhasesTown.toArmy((r_2.get("uid") if r_2 is Dictionary else J.g(r_2, "uid")))
					pass
				else:
					if (J.t(L_GamePhasesTown.armyRoom()) and J.mc_includes((L_GameData.S.get("waiting") if L_GameData.S is Dictionary else J.g(L_GameData.S, "waiting")), r_2)):
						L_GamePhasesTown.fromGate((r_2.get("uid") if r_2 is Dictionary else J.g(r_2, "uid")), "army")
						pass
					else:
						relOrRetire((r_2.get("uid") if r_2 is Dictionary else J.g(r_2, "uid")))
						pass
				pass
			pass
	if (((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "raid"))) and J.eq(J.typeof_(J.fv(L_GameExp.expChoose)), "function")) and not (J.t((B.get("off") if B is Dictionary else J.g(B, "off"))) and J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "exp")))):
		var i_8 = (J.length_(((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if J.t((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))) else [])) - 1.0)
		var _first58 = true
		while true:
			if not _first58:
				i_8 = J.n(i_8) + -1.0
				pass
			_first58 = false
			if not (J.ge(i_8, 0.0)):
				break
			var x_5 = J.gi((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")), i_8)
			if (not J.gt((x_5.get("night") if x_5 is Dictionary else J.g(x_5, "night")), 0.0) or J.ge((x_5.get("night") if x_5 is Dictionary else J.g(x_5, "night")), (x_5.get("nights") if x_5 is Dictionary else J.g(x_5, "nights")))):
				continue
				pass
			L_GameExp.expChoose(i_8, ("press" if not (not J.t(J.g(B.get("off"), "sbell")) and J.t(L_GamePhasesTown.siegeTonight())) and J.ge(L_GameExp.expNightOdds((x_5.get("units") if x_5 is Dictionary else J.g(x_5, "units")), (x_5.get("t") if x_5 is Dictionary else J.g(x_5, "t")), {"pressed": ((x_5.get("pressed") if x_5 is Dictionary else J.g(x_5, "pressed")) if J.t((x_5.get("pressed") if x_5 is Dictionary else J.g(x_5, "pressed"))) else 0.0)}), 0.7) else "home"))
			pass
		pass
	if (((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "raid"))) and J.eq(J.typeof_(J.fv(L_GameSkillsMarket.sendRaid)), "function")) and not J.t(J.length_(((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders")) if J.t((L_GameData.S.get("raidOrders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidOrders"))) else [])))) and (J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) >= 4.0)) and J.eq((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0) and not (not J.t(J.g(B.get("off"), "sbell")) and J.t(L_GamePhasesTown.siegeTonight()))):
		var _f59 = func(m_10 = null):
			var _t60 = L_GameSkillsMarket.isCommander(m_10)
			return ((not J.t(L_GameSkillsMarket.inOrder(m_10))) if (_t60 is Array or _t60 is Dictionary or (_t60 and _t60 == _t60)) else _t60)
		var _f61 = func(a_16 = null, b_14 = null):
			return (J.n(cval(b_14)) - J.n(cval(a_16)))
		var c_7 = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f59), _f61), 0.0)
		if (c_7 is Array or c_7 is Dictionary or (c_7 and c_7 == c_7)):
			var _f62 = func(m_11 = null):
				return ((not J.t(L_GameSkillsMarket.inOrder(m_11))) if J.t((not J.eq(m_11, c_7))) else (not J.eq(m_11, c_7)))
			var _f63 = func(a_17 = null, b_15 = null):
				return (J.n(cval(a_17)) - J.n(cval(b_15)))
			var pool = J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f62), _f63)
			# an army is six at most: the strongest of the Reserve go first, so that the best stay for the runs
			var spare_ = J.mc_filter(L_GameData.S.reserve if L_GameData.S.get("reserve") is Array else [], _f62)
			spare_.sort_custom(func(a_, b_): return J.n(cval(a_)) > J.n(cval(b_)))
			pool = spare_ + pool
			var max_ = J.m_min_v([2.0, (J.n(L_GameSkillsMarket.squadMax(c_7)) - 1.0)])
			var fol = []
			if (J.t((B.get("off") if B is Dictionary else J.g(B, "off"))) and J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "exp"))):
				J.mcall(fol, "push", J.concat_all([J.to_array(J.mc_slice(pool, 0.0, max_))]))
				pass
			else:
				var _f64 = func(m_12 = null):
					return J.eq((m_12.get("role") if m_12 is Dictionary else J.g(m_12, "role")), "vanguard")
				var _f65 = func(m_13 = null):
					return (J.eq((m_13.get("role") if m_13 is Dictionary else J.g(m_13, "role")), "striker") if J.t(J.eq((m_13.get("role") if m_13 is Dictionary else J.g(m_13, "role")), "striker")) else J.eq((m_13.get("role") if m_13 is Dictionary else J.g(m_13, "role")), "reaper"))
				var _f66 = func(m_14 = null):
					return J.eq((m_14.get("role") if m_14 is Dictionary else J.g(m_14, "role")), "mender")
				var need__1 = [_f64, _f65, _f66]
				for f_2 in J.iter(need__1):
					if J.ge((float(fol.size()) if fol is Array else J.length_(fol)), max_):
						break
						pass
					if ((J.mc_some(fol, f_2) or (J.eq(f_2, (need__1[0] if need__1 is Array and need__1.size() > 0 else J.gi(need__1, 0.0))) and J.eq((c_7.get("role") if c_7 is Dictionary else J.g(c_7, "role")), "vanguard"))) or (J.eq(f_2, (need__1[1] if need__1 is Array and need__1.size() > 1 else J.gi(need__1, 1.0))) and (J.eq((c_7.get("role") if c_7 is Dictionary else J.g(c_7, "role")), "striker") or J.eq((c_7.get("role") if c_7 is Dictionary else J.g(c_7, "role")), "reaper")))):
						continue
						pass
					var _f67 = func(y_1 = null):
						var _t68 = J.fcall(f_2, [y_1])
						return ((not J.mc_includes(fol, y_1)) if (_t68 is Array or _t68 is Dictionary or (_t68 and _t68 == _t68)) else _t68)
					var m_15 = J.mc_find(pool, _f67)
					if (m_15 is Array or m_15 is Dictionary or (m_15 and m_15 == m_15)):
						J.mc_push(fol, m_15)
						pass
					pass
				for m_16 in J.iter(pool):
					if J.ge((float(fol.size()) if fol is Array else J.length_(fol)), max_):
						break
						pass
					if not J.mc_includes(fol, m_16):
						J.mc_push(fol, m_16)
						pass
					pass
				pass
			var units = J.mc_concat([c_7], fol)
			var _f69 = func(di = null):
				return {"k": "gate", "di": di}
			var T__1 = (L_GameExp.expTargets() if (J.eq(J.typeof_(J.fv(L_GameExp.expTargets)), "function") and not (J.t((B.get("off") if B is Dictionary else J.g(B, "off"))) and J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "exp")))) else J.mc_map(L_GameSkillsMarket.raidGates(), _f69))
			var _f70 = func(t_2 = null):
				return (L_GameExp.expNightOdds(units, t_2, {}) if J.eq(J.typeof_(J.fv(L_GameExp.expNightOdds)), "function") else L_GameSkillsMarket.raidOdds(units, (t_2.get("di") if t_2 is Dictionary else J.g(t_2, "di"))))
			var od = _f70
			var _f71 = func(t_3 = null):
				return (J.ge(J.fcall(od, [t_3]), 0.55) if J.t(J.eq((t_3.get("k") if t_3 is Dictionary else J.g(t_3, "k")), "curse")) else J.eq((t_3.get("k") if t_3 is Dictionary else J.g(t_3, "k")), "curse"))
			var _f72 = func(t_4 = null):
				return (J.ge(J.fcall(od, [t_4]), 0.75) if J.t(J.eq((t_4.get("k") if t_4 is Dictionary else J.g(t_4, "k")), "abbey")) else J.eq((t_4.get("k") if t_4 is Dictionary else J.g(t_4, "k")), "abbey"))
			var _t73 = J.gi(J.mc_filter(T__1, _f71), 0.0)
			var _f74 = func(t_5 = null):
				return ((t_5.get("h") if t_5 is Dictionary else J.g(t_5, "h")) if J.t(J.eq((t_5.get("k") if t_5 is Dictionary else J.g(t_5, "k")), "gate")) else J.eq((t_5.get("k") if t_5 is Dictionary else J.g(t_5, "k")), "gate"))
			var _f75 = func(t_6 = null):
				return J.ge(J.fcall(od, [t_6]), 0.75)
			var _t76 = (_t73 if (_t73 is Array or _t73 is Dictionary or (_t73 and _t73 == _t73)) else J.mc_find(T__1, _f72))
			var _f77 = func(t_7 = null):
				return ((not J.t((t_7.get("h") if t_7 is Dictionary else J.g(t_7, "h")))) if J.t(J.eq((t_7.get("k") if t_7 is Dictionary else J.g(t_7, "k")), "gate")) else J.eq((t_7.get("k") if t_7 is Dictionary else J.g(t_7, "k")), "gate"))
			var _f78 = func(t_8 = null):
				return J.ge(J.fcall(od, [t_8]), 0.55)
			var _t79 = (_t76 if (_t76 is Array or _t76 is Dictionary or (_t76 and _t76 == _t76)) else J.mc_find(J.mc_reverse(J.mc_filter(T__1, _f74)), _f75))
			var _f80 = func(t_9 = null):
				return (J.ge(J.fcall(od, [t_9]), 0.55) if J.t(J.eq((t_9.get("k") if t_9 is Dictionary else J.g(t_9, "k")), "cache")) else J.eq((t_9.get("k") if t_9 is Dictionary else J.g(t_9, "k")), "cache"))
			var _t81 = (_t79 if (_t79 is Array or _t79 is Dictionary or (_t79 and _t79 == _t79)) else J.mc_find(J.mc_reverse(J.mc_filter(T__1, _f77)), _f78))
			var _f82 = func(t_10 = null):
				return (J.ge(J.fcall(od, [t_10]), 0.55) if J.t(J.eq((t_10.get("k") if t_10 is Dictionary else J.g(t_10, "k")), "band")) else J.eq((t_10.get("k") if t_10 is Dictionary else J.g(t_10, "k")), "band"))
			var _t83 = (_t81 if (_t81 is Array or _t81 is Dictionary or (_t81 and _t81 == _t81)) else J.mc_find(T__1, _f80))
			var _f84 = func(t_11 = null):
				return (J.ge(J.fcall(od, [t_11]), 0.55) if J.t(J.eq((t_11.get("k") if t_11 is Dictionary else J.g(t_11, "k")), "scav")) else J.eq((t_11.get("k") if t_11 is Dictionary else J.g(t_11, "k")), "scav"))
			var _t85 = (_t83 if (_t83 is Array or _t83 is Dictionary or (_t83 and _t83 == _t83)) else J.mc_find(T__1, _f82))
			var pick_ = (_t85 if (_t85 is Array or _t85 is Dictionary or (_t85 and _t85 == _t85)) else J.mc_find(T__1, _f84))
			if (((pick_ is Array or pick_ is Dictionary or (pick_ and pick_ == pick_)) and J.t((float(fol.size()) if fol is Array else J.length_(fol)))) and J.t((pick_.get("h") if pick_ is Dictionary else J.g(pick_, "h")))):
				if B is Dictionary: B["heatExp"] = J.add(((B.get("heatExp") if B is Dictionary else J.g(B, "heatExp")) if J.t((B.get("heatExp") if B is Dictionary else J.g(B, "heatExp"))) else 0.0), 1.0)
				else: J.sk(B, "heatExp", J.add(((B.get("heatExp") if B is Dictionary else J.g(B, "heatExp")) if J.t((B.get("heatExp") if B is Dictionary else J.g(B, "heatExp"))) else 0.0), 1.0))
				pass
			if ((pick_ is Array or pick_ is Dictionary or (pick_ and pick_ == pick_)) and J.t((float(fol.size()) if fol is Array else J.length_(fol)))):
				var _f86 = func(m_17 = null):
					return (m_17.get("uid") if m_17 is Dictionary else J.g(m_17, "uid"))
				L_GameSkillsMarket.sendRaid((c_7.get("uid") if c_7 is Dictionary else J.g(c_7, "uid")), (pick_.get("di") if pick_ is Dictionary else J.g(pick_, "di")), J.mc_map(fol, _f86), pick_, (J.gi(L_GameExp.expNights("abbey"), 0.0) if J.eq((pick_.get("k") if pick_ is Dictionary else J.g(pick_, "k")), "abbey") else (2.0 if ((((J.eq((pick_.get("k") if pick_ is Dictionary else J.g(pick_, "k")), "gate") or J.eq((pick_.get("k") if pick_ is Dictionary else J.g(pick_, "k")), "curse")) and J.ge(J.fcall(od, [pick_]), 0.8)) and not ((J.t((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege"))) and J.t(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next"))) and ((J.n(J.g((L_GameData.S.get("siege") if L_GameData.S is Dictionary else J.g(L_GameData.S, "siege")), "next")) - J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) <= 2.0))) and not (J.t((B.get("lastDay") if B is Dictionary else J.g(B, "lastDay"))) and J.gt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (J.n((B.get("lastDay") if B is Dictionary else J.g(B, "lastDay"))) - 2.0)))) else 1.0)))
				pass
			pass
		pass
	if (J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))) > 20.0):
		var _f87 = func(a_18 = null, b_16 = null):
			return (J.n(itemScore(J.gi(L_GameData.ITEM, (b_16.get("id") if b_16 is Dictionary else J.g(b_16, "id"))))) - J.n(itemScore(J.gi(L_GameData.ITEM, (a_18.get("id") if a_18 is Dictionary else J.g(a_18, "id"))))))
		J.mc_sort((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f87)
		var _f88 = func(it_10 = null, i_9 = null):
			var _t89 = (J.lt(i_9, 12.0) if J.t(J.lt(i_9, 12.0)) else J.g(J.gi(L_GameData.ITEM, (it_10.get("id") if it_10 is Dictionary else J.g(it_10, "id"))), "uq"))
			var _t90 = ((_t89 if (_t89 is Array or _t89 is Dictionary or (_t89 and _t89 == _t89)) else (it_10.get("rb") if it_10 is Dictionary else J.g(it_10, "rb"))) if J.t((_t89 if (_t89 is Array or _t89 is Dictionary or (_t89 and _t89 == _t89)) else (it_10.get("rb") if it_10 is Dictionary else J.g(it_10, "rb")))) else (it_10.get("hf") if it_10 is Dictionary else J.g(it_10, "hf")))
			return ((_t90 if (_t90 is Array or _t90 is Dictionary or (_t90 and _t90 == _t90)) else (it_10.get("ab") if it_10 is Dictionary else J.g(it_10, "ab"))) if J.t((_t90 if (_t90 is Array or _t90 is Dictionary or (_t90 and _t90 == _t90)) else (it_10.get("ab") if it_10 is Dictionary else J.g(it_10, "ab")))) else (it_10.get("dv") if it_10 is Dictionary else J.g(it_10, "dv")))
		if L_GameData.S is Dictionary: L_GameData.S["inv"] = J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f88)
		else: J.sk(L_GameData.S, "inv", J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f88))
		pass

static func pickGate(B = null):
	if ((B.get("force") if B is Dictionary else J.g(B, "force")) != null):
		return (B.get("force") if B is Dictionary else J.g(B, "force"))
	var l = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")
	var g = 0.0
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, (float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)))):
			break
		if (((not J.t(L_GameAbbey.gateLocked(i))) if J.eq(J.typeof_(J.fv(L_GameAbbey.gateLocked)), "function") else J.ge(l, J.g(J.gi(L_GameData.RK, i), "unlock"))) and (J.t((B.get("push") if B is Dictionary else J.g(B, "push"))) or J.ge(l, J.add(J.gi(L_GameData.SAFE, i), (J.m_round(L_GameData.ngpRec(i)) if J.eq(J.typeof_(J.fv(L_GameData.ngpRec)), "function") else 0.0))))):
			g = i
			pass
		pass
	return g

static func chooseTarget(B = null):
	var all = L_GameRuns.liveFoes()
	var f0 = (J.mc_filter(all, J.fv(L_GameKits.reachable)) if J.eq(J.typeof_(J.fv(L_GameKits.reachable)), "function") else all)
	var f = (f0 if J.t((float(f0.size()) if f0 is Array else J.length_(f0))) else all)
	if (((B is Array or B is Dictionary or (B and B == B)) and not (J.t((B.get("off") if B is Dictionary else J.g(B, "off"))) and J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "kits")))) and J.eq(J.typeof_(J.fv(L_GameKits.kitOf)), "function")):
		var _f1 = func(e = null):
			var k = L_GameKits.kitOf(e)
			var _f2 = func(m = null):
				return (J.eq(L_GameGateRules.rowOf(m), "f") if J.t(J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)) else J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0))
			return (0.0 if (k is String and k == "banner") else (1.0 if ((k is String and k == "call") and not J.t((e.get("gcU") if e is Dictionary else J.g(e, "gcU")))) else (2.0 if (k is String and k == "shield") else (3.0 if (k is String and k == "purify") else (4.0 if J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "mender") else (9.0 if ((k is String and k == "bomb") and J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)) else 5.0))))))
		var rank = _f1
		var _f3 = func(e_1 = null):
			return J.eq((e_1.get("twist") if e_1 is Dictionary else J.g(e_1, "twist")), "bloom")
		var bloom = J.mc_some(all, _f3)
		var _f4 = func(e_2 = null):
			return ((-1.0) if ((bloom is Array or bloom is Dictionary or (bloom and bloom == bloom)) and ((e_2.get("seed") if e_2 is Dictionary else J.g(e_2, "seed")) != null)) else 0.0)
		var seedR = _f4
		var _f5 = func(a = null, b = null):
			var _t6 = (J.n(J.fcall(seedR, [a])) - J.n(J.fcall(seedR, [b])))
			var _t7 = (_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else (J.n(J.fcall(rank, [a])) - J.n(J.fcall(rank, [b]))))
			return (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else (J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))) - J.n((b.get("hp") if b is Dictionary else J.g(b, "hp")))))
		var pool = J.mc_sort(J.mc_slice(f), _f5)
		L_GameRuns.setTarget(J.g((pool[0] if pool is Array and pool.size() > 0 else J.gi(pool, 0.0)), "id"))
		return (pool[0] if pool is Array and pool.size() > 0 else J.gi(pool, 0.0))
	var _f8 = func(e_3 = null):
		return J.eq((e_3.get("role") if e_3 is Dictionary else J.g(e_3, "role")), "mender")
	var men = J.mc_filter(f, _f8)
	var _f9 = func(a_1 = null, b_1 = null):
		return (J.n((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp"))) - J.n((b_1.get("hp") if b_1 is Dictionary else J.g(b_1, "hp"))))
	var pool_1 = J.mc_sort(J.mc_slice((men if J.t((float(men.size()) if men is Array else J.length_(men))) else f)), _f9)
	L_GameRuns.setTarget(J.g((pool_1[0] if pool_1 is Array and pool_1.size() > 0 else J.gi(pool_1, 0.0)), "id"))
	return (pool_1[0] if pool_1 is Array and pool_1.size() > 0 else J.gi(pool_1, 0.0))

static func kitWard(B = null, want = null):
	if ((not (B is Array or B is Dictionary or (B and B == B)) or (J.t((B.get("off") if B is Dictionary else J.g(B, "off"))) and J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "kits")))) or (not J.eq(J.typeof_(J.fv(L_GameKits.kitOf)), "function"))):
		return want
	var _f1 = func(e = null):
		var _t2 = ((e.get("it") if e is Dictionary else J.g(e, "it")) if J.t((not J.gt((e.get("stun") if e is Dictionary else J.g(e, "stun")), 0.0))) else (not J.gt((e.get("stun") if e is Dictionary else J.g(e, "stun")), 0.0)))
		return (J.eq(J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "t"), "p") if J.t((J.eq(J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "k"), "atk") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else (J.eq(J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "k"), "atk") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	var its = J.mc_filter(L_GameRuns.liveFoes(), _f1)
	var _f3 = func(e_1 = null):
		return L_GameKits.hasKit(e_1, "sapper")
	if J.mc_some(its, _f3):
		return false
	var _f4 = func(e_2 = null):
		return (J.g((e_2.get("it") if e_2 is Dictionary else J.g(e_2, "it")), "amb") if J.t(J.g((e_2.get("it") if e_2 is Dictionary else J.g(e_2, "it")), "amb")) else J.g((e_2.get("it") if e_2 is Dictionary else J.g(e_2, "it")), "sf"))
	if J.mc_some(its, _f4):
		return true
	return want

static func goOn(B = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (((not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "nemesis")) and J.eq(J.typeof_(J.fv(L_GameNemesis.nemUp)), "function")) and J.t((r.get("doors") if r is Dictionary else J.g(r, "doors")))) and J.mc_includes((r.get("doors") if r is Dictionary else J.g(r, "doors")), "nem")):
		var _f1 = func(e = null):
			return (e.get("nem") if e is Dictionary else J.g(e, "nem"))
		var ne = J.mc_find(((J.g((r.get("pre") if r is Dictionary else J.g(r, "pre")), "nem") if J.t((r.get("pre") if r is Dictionary else J.g(r, "pre"))) else (r.get("pre") if r is Dictionary else J.g(r, "pre"))) if J.t((J.g((r.get("pre") if r is Dictionary else J.g(r, "pre")), "nem") if J.t((r.get("pre") if r is Dictionary else J.g(r, "pre"))) else (r.get("pre") if r is Dictionary else J.g(r, "pre")))) else []), _f1)
		var n = (L_GameNemesis.nemById((ne.get("nem") if ne is Dictionary else J.g(ne, "nem"))) if (ne is Array or ne is Dictionary or (ne and ne == ne)) else ne)
		if ((n is Array or n is Dictionary or (n and n == n)) and J.le(L_GameNemesis.nemUp(n), L_GameNemesis.NEM_DOOR_LV)):
			return L_GameRuns.descend("nem")
		pass
	return L_GameRuns.descend()

## The leaders of a second rank gather their blows (L_GameWake): what a player who looks does about them, "" if nothing.
## Taunt for the Sundering Blow, the Focus order on one, Bone Ward for what strikes you, a freeze when Focus is spent.
static func answer(B: Dictionary) -> String:
	if J.t(J.g(B.get("off"), "answers")): return ""
	var th: Array = L_GameRuns.liveFoes().filter(func(e): return J.t(e.get("charging")) and not J.t(e.get("boss")) and not J.gt(e.get("stun"), 0.0))
	if th.is_empty(): return ""
	if th.any(func(e): return e.move == "sunder") and J.t(L_GameFaithStory.canCommand("vanguard")):
		L_GameFaithStory.command("vanguard")
		th = th.filter(func(e): return e.move != "sunder")
	if th.is_empty(): return ""
	var brk := th.filter(func(e): return e.move != "wail")   # what only a break stops now
	var wails: bool = brk.size() < th.size()
	if J.t(L_GameFaithStory.canCommand("striker")):
		L_GameRuns.setTarget((brk + th)[0].id)
		L_GameFaithStory.command("striker")
		if not brk.is_empty(): brk.pop_front()
		else: wails = th.size() > 1
		if not wails and brk.is_empty(): return "sk:spear" if J.t(B.get("skills")) and J.t(L_GameSkillsMarket.canUse("spear")) else "strike"
	if wails and J.ge(L_GameData.S.player.mana, 6.0): return "ward"
	if not brk.is_empty() and J.t(B.get("skills")) and J.t(L_GameSkillsMarket.canUse("chill")):
		L_GameRuns.setTarget(brk[0].id)
		return "sk:chill"
	return ""


## One press as the game was, or a whole round of it where every fighter has its turn ("turns": "fair" or "plain", dev/turns_brain.gd).
static func play(B) -> void:
	if not L_GameTurns.on:
		L_GameRuns.act(decide(B))
		return
	var gathers := TurnsBrain.gathering()
	if L_GameTurns.up() == "p":
		var k = decide(B)
		_presses += 1
		if L_GameTurns.up() == "p" and not L_GameRuns.act(k) and L_GameTurns.up() == "p": L_GameRuns.act("strike")
	TurnsBrain.came(gathers)
	while L_GameTurns.on and L_GameTurns.up() not in ["", "p"]:
		gathers = TurnsBrain.gathering()
		TurnsBrain.minion(str(B.turns))
		TurnsBrain.came(gathers)
		_presses += 1


static var _presses := 0


static func decide(B = null):
	var ans := answer(B)
	if ans != "": return ans
	if not L_GameTurns.on and (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "actives")) and J.eq(J.typeof_(J.fv(L_GameArmy.canActive)), "function")):
		var fo = L_GameRuns.liveFoes()
		var _f1 = func(e = null):
			return (e.get("boss") if e is Dictionary else J.g(e, "boss"))
		var boss = J.mc_some(fo, _f1)
		var t0 = L_GameRuns.currentTarget()
		for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
			if not J.t(L_GameArmy.canActive(m)):
				continue
				pass
			var R = (m.get("role") if m is Dictionary else J.g(m, "role"))
			if (((R is String and R == "striker") and (t0 is Array or t0 is Dictionary or (t0 and t0 == t0))) and J.lt((t0.get("hp") if t0 is Dictionary else J.g(t0, "hp")), ((((J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * J.n(L_GameData.dmgMul())) * J.n(L_GameArmy.MA_EXEC)) * J.n(L_GameArmy.maEmp(m))) * 0.8))):
				return ("ma:" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid"))))
			if ((R is String and R == "reaper") and ((float(fo.size()) if fo is Array else J.length_(fo)) >= 2.0)):
				return ("ma:" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid"))))
			if (R is String and R == "mender"):
				var _f2 = func(a = null):
					return J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0)
				var L_ = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)
				var _f3 = func(s = null, a_1 = null):
					return J.add(s, J.div(J.n((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp"))), J.n((a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp")))))
				if (((float(L_.size()) if L_ is Array else J.length_(L_)) >= 3.0) and (J.div(J.n(J.mc_reduce(L_, _f3, 0.0)), (float(L_.size()) if L_ is Array else J.length_(L_))) < 0.5)):
					return ("ma:" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid"))))
				pass
			var _f4 = func(e_1 = null):
				return (e_1.get("charging") if e_1 is Dictionary else J.g(e_1, "charging"))
			if ((R is String and R == "vanguard") and J.mc_some(fo, _f4)):
				return ("ma:" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid"))))
			if (((((R is String and R == "hexer") and (boss is Array or boss is Dictionary or (boss and boss == boss))) and (t0 is Array or t0 is Dictionary or (t0 and t0 == t0))) and J.t((t0.get("boss") if t0 is Dictionary else J.g(t0, "boss")))) and J.le(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 2.0)):
				return ("ma:" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid"))))
			pass
		pass
	if (((J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "sig"))) and J.eq(J.typeof_(J.fv(L_GameBuilds.canSgn)), "function")) and J.t(L_GameBuilds.canSgn())):
		var sp = L_GameBuilds.sgnPath()
		var fo_1 = L_GameRuns.liveFoes()
		var _f5 = func(m_1 = null):
			return J.gt((m_1.get("hp") if m_1 is Dictionary else J.g(m_1, "hp")), 0.0)
		var live = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f5)
		var _f6 = func(e_2 = null):
			return (e_2.get("boss") if e_2 is Dictionary else J.g(e_2, "boss"))
		var _f7 = func(a_2 = null, m_2 = null):
			return J.add(a_2, J.div(J.n((m_2.get("hp") if m_2 is Dictionary else J.g(m_2, "hp"))), J.n((m_2.get("maxHp") if m_2 is Dictionary else J.g(m_2, "maxHp")))))
		if ((J.mc_some(fo_1, _f6) or ((float(fo_1.size()) if fo_1 is Array else J.length_(fo_1)) >= 3.0)) or (((sp is String and sp == "blood") and J.t((float(live.size()) if live is Array else J.length_(live)))) and (J.div(J.n(J.mc_reduce(live, _f7, 0.0)), (float(live.size()) if live is Array else J.length_(live))) < 0.5))):
			L_GameBuilds.useSgn()
			if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
				return "none"
			pass
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var t = chooseTarget(B)
	var max_ = L_GamePlayer.pMax()
	var res = J.m_min_v([15.0, J.m_round((J.n(L_GamePlayer.pMana()) * 0.2))])
	var foes = L_GameRuns.liveFoes()
	if (((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not (J.t((B.get("off") if B is Dictionary else J.g(B, "off"))) and J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "rally")))) and J.eq(J.typeof_(J.fv(L_GameExp.canRally)), "function")) and J.t(L_GameExp.canRally())):
		var _f8 = func(m_3 = null):
			var _t10 = J.gt((m_3.get("hp") if m_3 is Dictionary else J.g(m_3, "hp")), 0.0)
			if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)):
				var _t11 = J.length_(J.call_static("Object", "keys", [((m_3.get("st") if m_3 is Dictionary else J.g(m_3, "st")) if J.t((m_3.get("st") if m_3 is Dictionary else J.g(m_3, "st"))) else {})]))
				_t10 = (_t11 if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else J.length_(J.call_static("Object", "keys", [((m_3.get("dots") if m_3 is Dictionary else J.g(m_3, "dots")) if J.t((m_3.get("dots") if m_3 is Dictionary else J.g(m_3, "dots"))) else {})])))
			return _t10
		var aff = J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f8))
		L_GameExp.rally(("cleanse" if J.ge(aff, 2.0) else "dmg"))
		pass
	var _f12 = func(e_3 = null):
		return (e_3.get("charging") if e_3 is Dictionary else J.g(e_3, "charging"))
	var charging = J.mc_find(foes, _f12)
	if charging is Dictionary and not J.t(J.g(B.get("off"), "answers")):   # "off":["answers"]: a player who does not look at what is coming
		var mv = ((charging.get("move") if charging is Dictionary else J.g(charging, "move")) if J.t((charging.get("move") if charging is Dictionary else J.g(charging, "move"))) else (charging.get("abil") if charging is Dictionary else J.g(charging, "abil")))
		if (((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "orders"))) and (mv is String and mv == "sunder")) and J.t(L_GameFaithStory.canCommand("vanguard"))):
			L_GameFaithStory.command("vanguard")
			pass
		if ((mv is String and mv == "edict") and J.t((charging.get("charging") if charging is Dictionary else J.g(charging, "charging")))):
			var _f13 = func(m_4 = null):
				var _t14 = J.eq(L_GameRuns.fxKey(m_4), (charging.get("edictT") if charging is Dictionary else J.g(charging, "edictT")))
				return (J.gt((m_4.get("hp") if m_4 is Dictionary else J.g(m_4, "hp")), 0.0) if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else _t14)
			var named_ = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f13)
			var _f15 = func(m_5 = null):
				var _t16 = (J.eq((m_5.get("role") if m_5 is Dictionary else J.g(m_5, "role")), "vanguard") if J.t((not J.eq(m_5, named_))) else (not J.eq(m_5, named_)))
				return (J.gt((m_5.get("hp") if m_5 is Dictionary else J.g(m_5, "hp")), 0.0) if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else _t16)
			if (((((named_ is Array or named_ is Dictionary or (named_ and named_ == named_)) and J.t((B.get("full") if B is Dictionary else J.g(B, "full")))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "orders"))) and J.t(L_GameFaithStory.canCommand("vanguard"))) and J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f15)):
				L_GameFaithStory.command("vanguard")
				pass
			else:
				if (((((((named_ is Array or named_ is Dictionary or (named_ and named_ == named_)) and J.t((B.get("full") if B is Dictionary else J.g(B, "full")))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "guard"))) and J.eq(J.typeof_(J.fv(L_GameFaithStory.canGuard)), "function")) and J.t(L_GameFaithStory.canGuard())) and (not J.eq(L_GameFaithStory.guardFront(), named_))) and not (J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))) and J.t(L_GameSkillsMarket.canUse("chill")))):
					return "guard"
			pass
		if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "orders"))) and J.t(L_GameFaithStory.canCommand("striker"))):
			L_GameRuns.setTarget((charging.get("id") if charging is Dictionary else J.g(charging, "id")))
			L_GameFaithStory.command("striker")
			pass
		if (((J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))) and J.t((charging.get("charging") if charging is Dictionary else J.g(charging, "charging")))) and J.t(L_GameSkillsMarket.canUse("chill"))) and J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.g((L_GameSkillsMarket.SKILL.get("chill") if L_GameSkillsMarket.SKILL is Dictionary else J.g(L_GameSkillsMarket.SKILL, "chill")), "cost"))):
			L_GameRuns.setTarget((charging.get("id") if charging is Dictionary else J.g(charging, "id")))
			return "sk:chill"
		if ((((((((mv is String and mv == "decree") or (mv is String and mv == "cinder")) or (mv is String and mv == "sunder")) or (mv is String and mv == "lance")) or (mv is String and mv == "called")) and J.t((charging.get("charging") if charging is Dictionary else J.g(charging, "charging")))) and J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 6.0)) and J.lt((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), (J.n(max_) * 0.3))):
			return "ward"
		pass
	var _f17 = func(e_4 = null):
		return ((not J.gt((e_4.get("stun") if e_4 is Dictionary else J.g(e_4, "stun")), 0.0)) if J.t(J.ge((e_4.get("tide") if e_4 is Dictionary else J.g(e_4, "tide")), (J.n(L_GameBossKits.BK_TIDE) - 1.0))) else J.ge((e_4.get("tide") if e_4 is Dictionary else J.g(e_4, "tide")), (J.n(L_GameBossKits.BK_TIDE) - 1.0)))
	var ab = (J.mc_find(foes, _f17) if J.t((not J.eq(J.typeof_(L_GameBossKits.BK_TIDE), "undefined"))) else (not J.eq(J.typeof_(L_GameBossKits.BK_TIDE), "undefined")))
	if (((ab is Array or ab is Dictionary or (ab and ab == ab)) and J.t((B.get("skills") if B is Dictionary else J.g(B, "skills")))) and J.t(L_GameSkillsMarket.canUse("chill"))):
		L_GameRuns.setTarget((ab.get("id") if ab is Dictionary else J.g(ab, "id")))
		return "sk:chill"
	if (J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "conf")) and J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 6.0)):
		return "ward"
	var _f18 = func(e_5 = null):
		if (not J.t((e_5.get("charging") if e_5 is Dictionary else J.g(e_5, "charging"))) or J.gt((e_5.get("stun") if e_5 is Dictionary else J.g(e_5, "stun")), 0.0)):
			return false
		var s_1 = L_GameGateRules.sigBlow(e_5, ((e_5.get("move") if e_5 is Dictionary else J.g(e_5, "move")) if J.t((e_5.get("move") if e_5 is Dictionary else J.g(e_5, "move"))) else (e_5.get("abil") if e_5 is Dictionary else J.g(e_5, "abil"))))
		return (J.ge((s_1.get("you") if s_1 is Dictionary else J.g(s_1, "you")), (P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) if (s_1 is Array or s_1 is Dictionary or (s_1 and s_1 == s_1)) else s_1)
	var _f19 = func(e_6 = null):
		var i = (null if J.gt((e_6.get("stun") if e_6 is Dictionary else J.g(e_6, "stun")), 0.0) else L_GameGateRules.intentInfo(e_6))
		var _t20 = (J.eq(J.g((i.get("tg") if i is Dictionary else J.g(i, "tg")), "id"), "p") if J.t((J.eq((i.get("k") if i is Dictionary else J.g(i, "k")), "atk") if (i is Array or i is Dictionary or (i and i == i)) else i)) else (J.eq((i.get("k") if i is Dictionary else J.g(i, "k")), "atk") if (i is Array or i is Dictionary or (i and i == i)) else i))
		return (J.ge(L_GameGateRules.foeBlow(e_6, (i.get("tg") if i is Dictionary else J.g(i, "tg"))), (P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))) if (_t20 is Array or _t20 is Dictionary or (_t20 and _t20 == _t20)) else _t20)
	if ((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "guard"))) and J.eq(J.typeof_(J.fv(L_GameFaithStory.canGuard)), "function")) and J.t(L_GameFaithStory.canGuard())) and (J.mc_some(foes, _f18) or (J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(max_) * 0.25)) and J.mc_some(foes, _f19)))):
		return "guard"
	if ((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "purse"))) and J.eq(J.typeof_(J.fv(L_GamePurse.psDoorWhy)), "function")) and not J.t(L_GamePurse.psDoorWhy())) and J.ge(L_GamePurse.psEss(), 25.0)):
		L_GamePurse.psDoor()
		pass
	if (((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.eq(J.typeof_(J.fv(L_GameSpirit.castSpell)), "function")) and (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))) and J.t(J.length_(L_GameSpirit.spellsL()))) and not J.t(L_GameSpirit.spellWhy())) and (J.t((t.get("boss") if t is Dictionary else J.g(t, "boss"))) or J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(max_) * 0.4)))):
		var _f21 = func(k = null):
			var _f22 = func(m_6 = null):
				return J.le((m_6.get("hp") if m_6 is Dictionary else J.g(m_6, "hp")), 0.0)
			var _t23 = (not J.eq(L_GameSpirit.spellKit(k), "call"))
			return (_t23 if (_t23 is Array or _t23 is Dictionary or (_t23 and _t23 == _t23)) else J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f22))
		var i_1 = J.mc_findIndex(L_GameSpirit.spellsL(), _f21)
		if J.ge(i_1, 0.0):
			L_GameSpirit.castSpell(i_1)
			pass
		pass
	if (((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.eq(J.typeof_(J.fv(L_GamePhyl.canApo)), "function")) and J.t(L_GamePhyl.canApo())) and ((J.t((t.get("boss") if t is Dictionary else J.g(t, "boss"))) or ((float(foes.size()) if foes is Array else J.length_(foes)) >= 3.0)) or J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(max_) * 0.35)))):
		return "apo"
	if (J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))) and J.t(L_GamePhasesTown.canUlt())):
		var u = (P_.get("ult") if P_ is Dictionary else J.g(P_, "ult"))
		var _f24 = func(m_7 = null):
			return J.le((m_7.get("hp") if m_7 is Dictionary else J.g(m_7, "hp")), 0.0)
		var down = J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f24))
		if ((u is String and u == "toll") and ((float(foes.size()) if foes is Array else J.length_(foes)) >= 2.0)):
			return "ult"
		if ((u is String and u == "rise") and ((J.ge(down, 2.0) or J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(max_) * 0.4))) or (J.ge(down, 1.0) and J.t((t.get("boss") if t is Dictionary else J.g(t, "boss")))))):
			return "ult"
		if ((u is String and u == "prison") and ((J.t((t.get("boss") if t is Dictionary else J.g(t, "boss"))) or ((float(foes.size()) if foes is Array else J.length_(foes)) >= 3.0)) or (charging is Array or charging is Dictionary or (charging and charging == charging)))):
			return "ult"
		var _f25 = func(m_8 = null):
			return J.gt((m_8.get("hp") if m_8 is Dictionary else J.g(m_8, "hp")), 0.0)
		if ((u is String and u == "requiem") and (J.t((t.get("boss") if t is Dictionary else J.g(t, "boss"))) or (J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f25)) >= 3.0))):
			return "ult"
		var _f26 = func(e_7 = null):
			return (not J.t((e_7.get("boss") if e_7 is Dictionary else J.g(e_7, "boss"))))
		if ((u is String and u == "longname") and (J.length_(J.mc_filter(foes, _f26)) >= 3.0)):
			return "ult"
		pass
	if (((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "brew"))) and J.t(J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "iron"))) and (charging is Array or charging is Dictionary or (charging and charging == charging))) and J.t((charging.get("charging") if charging is Dictionary else J.g(charging, "charging")))) and not J.ge(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "iron"), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))):
		return "pot:iron"
	var _f27 = func(m_9 = null):
		return J.gt((m_9.get("hp") if m_9 is Dictionary else J.g(m_9, "hp")), 0.0)
	var _f28 = func(m_10 = null):
		return J.gt((m_10.get("hp") if m_10 is Dictionary else J.g(m_10, "hp")), 0.0)
	var _f29 = func(a_3 = null, m_11 = null):
		return J.add(a_3, J.div(J.n((m_11.get("hp") if m_11 is Dictionary else J.g(m_11, "hp"))), J.n((m_11.get("maxHp") if m_11 is Dictionary else J.g(m_11, "maxHp")))))
	var _f30 = func(m_12 = null):
		return J.gt((m_12.get("hp") if m_12 is Dictionary else J.g(m_12, "hp")), 0.0)
	if ((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "brew"))) and J.t(J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "blood"))) and (J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f27)) >= 2.0)) and (J.div(J.n(J.mc_reduce(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f28), _f29, 0.0)), J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f30))) < 0.45)):
		return "pot:blood"
	if ((J.t((B.get("market") if B is Dictionary else J.g(B, "market"))) and J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(max_) * 0.3))) and J.t(J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp"))):
		return "pot:hp"
	if (((J.t((B.get("market") if B is Dictionary else J.g(B, "market"))) and J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 10.0)) and J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(max_) * 0.6))) and J.t(J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "mp"))):
		return "pot:mp"
	if (J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(max_) * 0.35)) and J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 8.0)):
		return "siphon"
	if J.t((B.get("skills") if B is Dictionary else J.g(B, "skills"))):
		var _f31 = func(id = null):
			var _t32 = L_GameSkillsMarket.canUse(id)
			return (J.ge((J.n((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana"))) - J.n(J.g(J.gi(L_GameSkillsMarket.SKILL, id), "cost"))), res) if (_t32 is Array or _t32 is Dictionary or (_t32 and _t32 == _t32)) else _t32)
		var ok = _f31
		var _f33 = func(m_13 = null):
			return J.gt((m_13.get("hp") if m_13 is Dictionary else J.g(m_13, "hp")), 0.0)
		var live_1 = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f33)
		if ((J.t(J.fcall(ok, ["reap"])) and J.lt((t.get("hp") if t is Dictionary else J.g(t, "hp")), (J.n((t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))) * J.n((L_GameSkillsMarket.reapLow() if J.eq(J.typeof_(J.fv(L_GameSkillsMarket.reapLow)), "function") else 0.35))))) and J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), L_GamePlayer.pAtk())):
			return "sk:reap"
		var _f34 = func(f = null):
			return (J.g((f.get("dots") if f is Dictionary else J.g(f, "dots")), "blight") if J.t((f.get("dots") if f is Dictionary else J.g(f, "dots"))) else (f.get("dots") if f is Dictionary else J.g(f, "dots")))
		if ((J.t(J.fcall(ok, ["blast"])) and ((float(foes.size()) if foes is Array else J.length_(foes)) >= 2.0)) and not ((J.t(J.fv(L_GamePantheon.faithOf)) and J.eq(L_GamePantheon.faithOf(), "vesh")) and J.mc_some(foes, _f34))):
			return "sk:blast"
		var _f35 = func(a_4 = null, m_14 = null):
			return J.add(a_4, J.div(J.n((m_14.get("hp") if m_14 is Dictionary else J.g(m_14, "hp"))), J.n((m_14.get("maxHp") if m_14 is Dictionary else J.g(m_14, "maxHp")))))
		if ((J.t(J.fcall(ok, ["mend"])) and J.t((float(live_1.size()) if live_1 is Array else J.length_(live_1)))) and (J.div(J.n(J.mc_reduce(live_1, _f35, 0.0)), (float(live_1.size()) if live_1 is Array else J.length_(live_1))) < 0.55)):
			return "sk:mend"
		if (J.t(J.fcall(ok, ["chill"])) and (J.t((t.get("boss") if t is Dictionary else J.g(t, "boss"))) or ((float(foes.size()) if foes is Array else J.length_(foes)) >= 3.0))):
			return "sk:chill"
		if (((J.t((L_GameSkillsMarket.SKILL.get("lance") if L_GameSkillsMarket.SKILL is Dictionary else J.g(L_GameSkillsMarket.SKILL, "lance"))) and J.t(J.fcall(ok, ["lance"]))) and (J.t((t.get("boss") if t is Dictionary else J.g(t, "boss"))) or ((float(foes.size()) if foes is Array else J.length_(foes)) >= 2.0))) and not J.gt((t.get("stun") if t is Dictionary else J.g(t, "stun")), 0.0)):
			return "sk:lance"
		if (J.t(J.fcall(ok, ["frenzy"])) and ((float(live_1.size()) if live_1 is Array else J.length_(live_1)) >= 2.0)):
			return "sk:frenzy"
		if (J.t(J.fcall(ok, ["curse"])) and J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), (J.n(L_GamePlayer.pSiph()) * 3.0))):
			return "sk:curse"
		if (J.t(J.fcall(ok, ["spear"])) and J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), L_GamePlayer.pAtk())):
			return "sk:spear"
		pass
	if ((J.eq((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")), 0.0) and J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.add(6.0, res))) and J.t(kitWard(B, J.lt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(max_) * 0.6))))):
		return "ward"
	if (J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), J.add(8.0, res)) and J.ge(L_GamePlayer.pSiph(), L_GamePlayer.pAtk())):
		return "siphon"
	return "strike"

static func useRes(B = null):
	var _t1 = ((not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "reserve"))) if J.t(((B.get("full") if B is Dictionary else J.g(B, "full")) if (B is Array or B is Dictionary or (B and B == B)) else B)) else ((B.get("full") if B is Dictionary else J.g(B, "full")) if (B is Array or B is Dictionary or (B and B == B)) else B))
	var _t2 = (J.eq(J.typeof_(J.fv(L_GamePhasesTown.reserveOpen)), "function") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (L_GamePhasesTown.reserveOpen() if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func raisePhase(B = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _f1 = func(c = null):
		return (not J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))))
	var _f2 = func(a = null, b = null):
		return (J.n(cval(b)) - J.n(cval(a)))
	for c_1 in J.iter(J.mc_sort(J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f1), _f2)):
		if J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GameRuns.raiseCost(c_1)):
			continue
			pass
		if (J.eq(J.typeof_(J.fv(L_GamePantheon.vowWarn)), "function") and J.t(L_GamePantheon.vowWarn("raise"))):
			break
			pass
		if ((((J.t((c_1.get("boss") if c_1 is Dictionary else J.g(c_1, "boss"))) and (B is Array or B is Dictionary or (B and B == B))) and J.t((B.get("full") if B is Dictionary else J.g(B, "full")))) and J.eq(J.typeof_(J.fv(L_GamePhyl.corr)), "function")) and J.ge(L_GamePhyl.corr(), 87.0)):
			continue
			pass
		var _f3 = func(m = null):
			return J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "hexer")
		if (J.eq((c_1.get("role") if c_1 is Dictionary else J.g(c_1, "role")), "hexer") and (J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "hexer")) or (J.eq(J.typeof_(J.fv(L_GameArmy.hexCap)), "function") and J.ge(J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3)), L_GameArmy.hexCap())))):
			continue
			pass
		if J.ge(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots()):
			var _f4 = func(a_1 = null, b_1 = null):
				return (J.n(cval(a_1)) - J.n(cval(b_1)))
			var w = J.gi(J.mc_sort(J.mc_slice((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), _f4), 0.0)
			var _t5 = (J.lt(cval(w), (J.n(cval(c_1)) - 3.0)) if (w is Array or w is Dictionary or (w and w == w)) else w)
			var better = (J.ge(L_GameRuns.raiseChance(c_1), 40.0) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
			if ((((((not (better is Array or better is Dictionary or (better and better == better)) and J.t(useRes(B))) and J.t((r.get("cleared") if r is Dictionary else J.g(r, "cleared")))) and J.t(L_GamePhasesTown.reserveRoom())) and (w is Array or w is Dictionary or (w and w == w))) and J.gt(cval(c_1), cval(w))) and J.ge(L_GameRuns.raiseChance(c_1), 40.0)):
				L_GameRuns.tryRaise((c_1.get("id") if c_1 is Dictionary else J.g(c_1, "id")), (((c_1.get("boss") if c_1 is Dictionary else J.g(c_1, "boss")) if J.t((c_1.get("boss") if c_1 is Dictionary else J.g(c_1, "boss"))) else (c_1.get("elite") if c_1 is Dictionary else J.g(c_1, "elite"))) if J.t(J.gt((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 0.0)) else J.gt((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 0.0)), true)
				continue
				pass
			if not (better is Array or better is Dictionary or (better and better == better)):
				continue
				pass
			L_GameRuns.release((w.get("uid") if w is Dictionary else J.g(w, "uid")))
			pass
		var _t6 = (J.gt((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 0.0) if J.t(J.eq(J.typeof_((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts"))), "number")) else J.eq(J.typeof_((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts"))), "number"))
		L_GameRuns.tryRaise((c_1.get("id") if c_1 is Dictionary else J.g(c_1, "id")), (((c_1.get("boss") if c_1 is Dictionary else J.g(c_1, "boss")) if J.t((c_1.get("boss") if c_1 is Dictionary else J.g(c_1, "boss"))) else (c_1.get("elite") if c_1 is Dictionary else J.g(c_1, "elite"))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6))
		pass
	if ((((B is Array or B is Dictionary or (B and B == B)) and J.t((B.get("full") if B is Dictionary else J.g(B, "full")))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "embalm"))) and J.eq(J.typeof_(J.fv(L_GameTown2.embCan)), "function")):
		var _f7 = func(c_2 = null):
			return ((not J.t((c_2.get("boss") if c_2 is Dictionary else J.g(c_2, "boss")))) if J.t((not J.t((c_2.get("tried") if c_2 is Dictionary else J.g(c_2, "tried"))))) else (not J.t((c_2.get("tried") if c_2 is Dictionary else J.g(c_2, "tried")))))
		var _f8 = func(a_2 = null, b_2 = null):
			return (J.n(cval(b_2)) - J.n(cval(a_2)))
		for c_3 in J.iter(J.mc_sort(J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f7), _f8)):
			if (J.t(L_GameTown2.embCan(c_3)) and J.ge(cval(c_3), J.m_min_v(J.concat_all([J.to_array(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), J.fv(cval))), [99.0]])))):
				L_GameTown2.embKeepId((c_3.get("id") if c_3 is Dictionary else J.g(c_3, "id")))
				pass
			pass
		pass
	for c_4 in J.iter((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))):
		if ((J.t((c_4.get("tried") if c_4 is Dictionary else J.g(c_4, "tried"))) and not J.t((c_4.get("_z") if c_4 is Dictionary else J.g(c_4, "_z")))) and (J.eq((c_4.get("result") if c_4 is Dictionary else J.g(c_4, "result")), "raised") or J.eq((c_4.get("result") if c_4 is Dictionary else J.g(c_4, "result")), "failed"))):
			if c_4 is Dictionary: c_4["_z"] = 1.0
			else: J.sk(c_4, "_z", 1.0)
			var _o9 = RZ
			var _t10 = J.n((_o9.get("t") if _o9 is Dictionary else J.g(_o9, "t")))
			if _o9 is Dictionary: _o9["t"] = _t10 + 1.0
			else: J.sk(_o9, "t", _t10 + 1.0)
			if J.eq((c_4.get("result") if c_4 is Dictionary else J.g(c_4, "result")), "raised"):
				var _o11 = RZ
				var _t12 = J.n((_o11.get("ok") if _o11 is Dictionary else J.g(_o11, "ok")))
				if _o11 is Dictionary: _o11["ok"] = _t12 + 1.0
				else: J.sk(_o11, "ok", _t12 + 1.0)
				pass
			pass
		pass

static func playEvent(B = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var ev = ((r.get("event") if r is Dictionary else J.g(r, "event")) if (r is Array or r is Dictionary or (r and r == r)) else r)
	if ((((not J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) or J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "events"))) or not (ev is Array or ev is Dictionary or (ev and ev == ev))) or J.t((ev.get("done") if ev is Dictionary else J.g(ev, "done")))) or not J.t(J.gi(L_GameGateRules.EVENTS, (ev.get("id") if ev is Dictionary else J.g(ev, "id"))))):
		return null
	var E_ = J.gi(L_GameGateRules.EVENTS, (ev.get("id") if ev is Dictionary else J.g(ev, "id")))
	var _f1 = func(k = null):
		return ((not J.t((E_.get("off") if E_ is Dictionary else J.g(E_, "off")))) if J.t((not J.t((E_.get("off") if E_ is Dictionary else J.g(E_, "off"))))) else (not J.t(J.mcall(E_, "off", [k]))))
	var f = {"hp": J.div(J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp")), J.n(L_GamePlayer.pMax())), "room": J.lt(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), L_GamePlayer.slots()), "can": _f1}
	var _f2 = func():
		return "pass"
	var ch = J.fcall((J.gi(EVT_PICK, (ev.get("id") if ev is Dictionary else J.g(ev, "id"))) if J.t(J.gi(EVT_PICK, (ev.get("id") if ev is Dictionary else J.g(ev, "id")))) else _f2), [f])
	var got = (ch if J.t(L_GameGateRules.resolveEvent(ch)) else ("pass" if J.t(L_GameGateRules.resolveEvent("pass")) else "none"))
	var last = J.gi((r.get("events") if r is Dictionary else J.g(r, "events")), (J.length_((r.get("events") if r is Dictionary else J.g(r, "events"))) - 1.0))
	var k_1 = (((("chain " if J.t((E_.get("chain") if E_ is Dictionary else J.g(E_, "chain"))) else "") + J.s((ev.get("id") if ev is Dictionary else J.g(ev, "id")))) + ":") + J.s(got))
	if B is Dictionary: B["ev"] = ((B.get("ev") if B is Dictionary else J.g(B, "ev")) if J.t((B.get("ev") if B is Dictionary else J.g(B, "ev"))) else {})
	else: J.sk(B, "ev", ((B.get("ev") if B is Dictionary else J.g(B, "ev")) if J.t((B.get("ev") if B is Dictionary else J.g(B, "ev"))) else {}))
	J.si((B.get("ev") if B is Dictionary else J.g(B, "ev")), k_1, J.add((J.gi((B.get("ev") if B is Dictionary else J.g(B, "ev")), k_1) if J.t(J.gi((B.get("ev") if B is Dictionary else J.g(B, "ev")), k_1)) else 0.0), 1.0))
	if ((not (got is String and got == "none")) and J.t((last.get("c") if last is Dictionary else J.g(last, "c")))):
		J.si((B.get("ev") if B is Dictionary else J.g(B, "ev")), (last.get("c") if last is Dictionary else J.g(last, "c")), J.add((J.gi((B.get("ev") if B is Dictionary else J.g(B, "ev")), (last.get("c") if last is Dictionary else J.g(last, "c"))) if J.t(J.gi((B.get("ev") if B is Dictionary else J.g(B, "ev")), (last.get("c") if last is Dictionary else J.g(last, "c")))) else 0.0), 1.0))
		pass

static func hfPolicy(B = null):
	var pref = ["atk", "mpow", "crit", "hp", "will", "raise", "siph", "ward", "mana", "constitution", "strength", "intelligence", "fdmg", "frdmg", "rdmg", "sdmg", "fres", "frres", "rres", "sres"]
	for sl in J.iter(L_GameData.GEAR_SLOTS):
		var cur = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)
		if ((cur is Array or cur is Dictionary or (cur and cur == cur)) and ((J.t(J.g(J.gi(L_GameData.ITEM, (cur.get("id") if cur is Dictionary else J.g(cur, "id"))), "uq")) or J.t((cur.get("hf") if cur is Dictionary else J.g(cur, "hf")))) or (J.t((cur.get("rb") if cur is Dictionary else J.g(cur, "rb"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "riftborn"))))):
			continue
			pass
		var cs = (J.g(J.gi(L_GameData.ITEM, (cur.get("id") if cur is Dictionary else J.g(cur, "id"))), "set") if (cur is Array or cur is Dictionary or (cur and cur == cur)) else (-1.0))
		var _f1 = func(k = null):
			return J.ge((J.n((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) else 0.0)) - 1.0), L_GamePhasesTown.heartsKept(k))
		var _f2 = func(k_1 = null):
			return J.mc_slice(k_1, 2.0)
		var _f3 = func(b = null):
			return J.ge(J.g(L_GameForge.hfInfo(b), "set"), cs)
		var _f4 = func(a = null, b_1 = null):
			var _t5 = (J.n(J.g(L_GameForge.hfInfo(b_1), "set")) - J.n(J.g(L_GameForge.hfInfo(a), "set")))
			return (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else (J.n(J.g(L_GameForge.hfInfo(a), "gold")) - J.n(J.g(L_GameForge.hfInfo(b_1), "gold"))))
		var hs = J.mc_sort(J.mc_filter(J.mc_map(J.mc_filter(L_GameForge.hfHearts(), _f1), _f2), _f3), _f4)
		for boss in J.iter(hs):
			var I = L_GameForge.hfInfo(boss)
			var c = L_GameForge.hfCost(boss)
			if (((J.n(J.g(L_GameData.S, "gold")) - J.n((c.get("g") if c is Dictionary else J.g(c, "g")))) < 3000.0) or J.lt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (c.get("d") if c is Dictionary else J.g(c, "d")))):
				continue
				pass
			var _f6 = func(a_1 = null, b_2 = null):
				return (J.mc_indexOf(pref, a_1) - J.mc_indexOf(pref, b_2))
			var lines = J.mc_slice(J.mc_sort(L_GameForge.hfLinesFor(boss, sl), _f6), 0.0, (J.n((I.get("n") if I is Dictionary else J.g(I, "n"))) - (1.0 if J.t((I.get("pw") if I is Dictionary else J.g(I, "pw"))) else 0.0)))
			var it = L_GameForge.heartforge(boss, sl, lines)
			if (it is Array or it is Dictionary or (it and it == it)):
				L_GameRuns.equip((it.get("u") if it is Dictionary else J.g(it, "u")))
				var _o7 = HFC
				var _t8 = J.n((_o7.get("n") if _o7 is Dictionary else J.g(_o7, "n")))
				if _o7 is Dictionary: _o7["n"] = _t8 + 1.0
				else: J.sk(_o7, "n", _t8 + 1.0)
				var _o9 = HFC
				var _t10 = J.add((_o9.get("g") if _o9 is Dictionary else J.g(_o9, "g")), (c.get("g") if c is Dictionary else J.g(c, "g")))
				if _o9 is Dictionary: _o9["g"] = _t10
				else: J.sk(_o9, "g", _t10)
				pass
			break
			pass
		pass

static func botOrders(B = null):
	if (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "orders")) and J.eq(J.typeof_(J.fv(L_GameDread.orders)), "function")):
		var O = L_GameDread.orders()
		if ((O is Array or O is Dictionary or (O and O == O)) and J.lt((O.get("pick") if O is Dictionary else J.g(O, "pick")), 0.0)):
			var pref = ["hunt", "debt", "tribute", "harvest", "clean", "climb", "watch"]
			var _f1 = func(m = null):
				return (m.get("role") if m is Dictionary else J.g(m, "role"))
			var roles = J.new_obj("Set", [J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)])
			var best = [null]
			best[0] = (-1.0)
			var bs = [null]
			bs[0] = 99.0
			var _f2 = func(o = null, i = null):
				var r = J.mc_indexOf(pref, (o.get("k") if o is Dictionary else J.g(o, "k")))
				if J.lt(r, 0.0):
					return null
				if (J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "harvest") and not J.mc_has(roles, (o.get("role") if o is Dictionary else J.g(o, "role")))):
					r = J.add(r, 5.0)
					pass
				if J.lt(r, bs[0]):
					bs[0] = r
					best[0] = i
					pass
			J.mc_forEach((O.get("list") if O is Dictionary else J.g(O, "list")), _f2)
			if (J.ge(best[0], 0.0) and J.t(L_GameDread.pickOrder(best[0]))):
				var _o3 = TW2C
				var _t4 = J.n((_o3.get("ord") if _o3 is Dictionary else J.g(_o3, "ord")))
				if _o3 is Dictionary: _o3["ord"] = _t4 + 1.0
				else: J.sk(_o3, "ord", _t4 + 1.0)
				if (J.eq(J.g(J.gi((O.get("list") if O is Dictionary else J.g(O, "list")), best[0]), "k"), "watch") and J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0)):
					L_GameDread.standWatch()
					pass
				pass
			pass
		pass

static func townPolicy(B = null, reserve = null):
	if (((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and (not J.eq(J.typeof_(L_GameAppr.APPR_ON), "undefined"))) and (L_GameAppr.APPR_ON is Array or L_GameAppr.APPR_ON is Dictionary or (L_GameAppr.APPR_ON and L_GameAppr.APPR_ON == L_GameAppr.APPR_ON))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "library"))) and J.t(L_GameTown2.bOpen("library"))) and J.lt(L_GamePhasesTown.blRaw("library"), 2.0)):
		var c = L_GamePhasesTown.buildCost("library")
		if (((c is Array or c is Dictionary or (c and c == c)) and ((J.n(J.g(L_GameData.S, "gold")) - J.n((c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)))) >= 5000.0)) and J.t(L_GamePhasesTown.build("library"))):
			var _o1 = TW2C
			var _t2 = J.n((_o1.get("n") if _o1 is Dictionary else J.g(_o1, "n")))
			if _o1 is Dictionary: _o1["n"] = _t2 + 1.0
			else: J.sk(_o1, "n", _t2 + 1.0)
			pass
		pass
	for k in J.iter(J.mc_concat(["yard", "library", "embalm"], (["workshop"] if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and (not J.eq(J.typeof_(L_GameWorkshop.CONS_ON), "undefined"))) and (L_GameWorkshop.CONS_ON is Array or L_GameWorkshop.CONS_ON is Dictionary or (L_GameWorkshop.CONS_ON and L_GameWorkshop.CONS_ON == L_GameWorkshop.CONS_ON))) else []), ["apoth", "war", "bell", "temple"])):
		if (J.t(J.gi((B.get("off") if B is Dictionary else J.g(B, "off")), k)) or not J.t(L_GameTown2.bOpen(k))):
			continue
			pass
		var c_1 = L_GamePhasesTown.buildCost(k)
		if (((c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)) and ((J.n(J.g(L_GameData.S, "gold")) - J.n((c_1[0] if c_1 is Array and c_1.size() > 0 else J.gi(c_1, 0.0)))) >= J.m_max_v([reserve, 5000.0]))) and J.t(L_GamePhasesTown.build(k))):
			var _o3 = TW2C
			var _t4 = J.n((_o3.get("n") if _o3 is Dictionary else J.g(_o3, "n")))
			if _o3 is Dictionary: _o3["n"] = _t4 + 1.0
			else: J.sk(_o3, "n", _t4 + 1.0)
			pass
		pass
	for k_1 in J.keys(L_GameTown2.SPEC):
		for lv in J.iter(L_GameTown2.specPend(k_1)):
			if J.t(L_GameTown2.chooseSpec(k_1, lv, (J.gi((J.gi(BOT_SPEC, k_1) if J.t(J.gi(BOT_SPEC, k_1)) else {}), lv) if J.t(J.gi((J.gi(BOT_SPEC, k_1) if J.t(J.gi(BOT_SPEC, k_1)) else {}), lv)) else "a"))):
				var _o5 = TW2C
				var _t6 = J.n((_o5.get("spec") if _o5 is Dictionary else J.g(_o5, "spec")))
				if _o5 is Dictionary: _o5["spec"] = _t6 + 1.0
				else: J.sk(_o5, "spec", _t6 + 1.0)
				pass
			pass
		pass
	if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.eq(J.typeof_(J.fv(L_GameGarden.gardenOpen)), "function")) and J.t(L_GameGarden.gardenOpen())):
		var i = (J.length_(L_GameGarden.gardenL()) - 1.0)
		var _first7 = true
		while true:
			if not _first7:
				i = J.n(i) + -1.0
				pass
			_first7 = false
			if not (J.ge(i, 0.0)):
				break
			if (not J.t(L_GamePhasesTown.armyRoom()) and not J.t(L_GamePhasesTown.reserveRoom())):
				break
				pass
			if J.ge(J.g(L_GameGarden.gGrowth(J.gi(L_GameGarden.gardenL(), i)), "d"), 5.0):
				L_GameGarden.gardenRaise(i)
				pass
			pass
		var _f8 = func(x = null, i_1 = null):
			return [x, i_1]
		var _f9 = func(a = null, b = null):
			return (J.n(L_GameRuns.bodyValue(J.g((b[0] if b is Array and b.size() > 0 else J.gi(b, 0.0)), "c"))) - J.n(L_GameRuns.bodyValue(J.g((a[0] if a is Array and a.size() > 0 else J.gi(a, 0.0)), "c"))))
		var E_ = J.mc_sort(J.mc_map(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else []), _f8), _f9)
		for _it10 in J.iter(E_):
			var x_1 = (_it10[0] if _it10 is Array and _it10.size() > 0 else J.gi(_it10, 0.0))
			if J.ge(J.length_(L_GameGarden.gardenL()), L_GameGarden.gardenPlots()):
				break
				pass
			var i_2 = J.mc_indexOf((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")), x_1)
			if J.ge(i_2, 0.0):
				L_GameGarden.plant(i_2)
				pass
			pass
		var _f11 = func(p = null, i_3 = null):
			if J.gt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), 2000.0):
				L_GameGarden.fertilize(i_3, "meal")
				pass
			if (not J.t((p.get("g") if p is Dictionary else J.g(p, "g"))) and J.eq(J.g((p.get("c") if p is Dictionary else J.g(p, "c")), "role"), "vanguard")):
				var _f12 = func(n = null):
					return J.eq(J.gi(L_GameKits.KIT_OF, n), "shield")
				var k_2 = J.mc_find(L_GameGarden.graftOpts(p), _f12)
				if (k_2 is Array or k_2 is Dictionary or (k_2 and k_2 == k_2)):
					L_GameGarden.graft(i_3, k_2)
					pass
				pass
		J.mc_forEach(L_GameGarden.gardenL(), _f11)
		pass
	if (((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.eq(J.typeof_(J.fv(L_GameAppr.apprCap)), "function")) and (L_GameAppr.APPR_ON is Array or L_GameAppr.APPR_ON is Dictionary or (L_GameAppr.APPR_ON and L_GameAppr.APPR_ON == L_GameAppr.APPR_ON))) and J.gt(L_GameAppr.apprCap(), 0.0)):
		if ((((J.lt(J.length_(L_GameAppr.apprL()), L_GameAppr.apprCap()) and J.t((L_GameData.S.get("apprCand") if L_GameData.S is Dictionary else J.g(L_GameData.S, "apprCand")))) and J.gt(J.g(L_GameData.S, "gold"), (J.n(L_GameAppr.apprCost()) * 3.0))) and J.t(L_GameAppr.apprRecruit())) and not J.t((B.get("apprDay") if B is Dictionary else J.g(B, "apprDay")))):
			if B is Dictionary: B["apprDay"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(B, "apprDay", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			pass
		var _f13 = func(a_1 = null, i_4 = null):
			var _f14 = func(x_2 = null, y = null):
				return (J.n(cval(x_2)) - J.n(cval(y)))
			var spare = J.mc_sort(J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), J.fv(L_GameAppr.apprGiveable)), _f14)
			while ((J.lt(J.length_((a_1.get("army") if a_1 is Dictionary else J.g(a_1, "army"))), L_GameAppr.apprArmyMax(a_1)) and J.t((float(spare.size()) if spare is Array else J.length_(spare)))) and (J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])) > 3.0)):
				L_GameAppr.apprGive(i_4, J.g(J.mc_shift(spare), "uid"))
				pass
			if (J.lt((a_1.get("loy") if a_1 is Dictionary else J.g(a_1, "loy")), 40.0) and J.gt(J.g(L_GameData.S, "gold"), (J.n(L_GameAppr.apprGiftCost(a_1)) * 10.0))):
				L_GameAppr.apprGift(i_4)
				pass
			if (((J.eq(J.typeof_(J.fv(L_GameAppr.apprOrdain)), "function") and not J.t((a_1.get("p") if a_1 is Dictionary else J.g(a_1, "p")))) and not J.t(L_GameAppr.apprOrdWhy(a_1))) and J.gt(J.g(L_GameData.S, "gold"), (J.n(L_GameAppr.APPR_ORD_G) * 3.0))):
				L_GameAppr.apprOrdain(i_4, "bone")
				pass
			var _f15 = func(di = null):
				return [di, L_GameAppr.apprOdds(a_1, {"k": "farm", "di": di})]
			var _f16 = func(x_3 = null):
				return J.ge((x_3[1] if x_3 is Array and x_3.size() > 1 else J.gi(x_3, 1.0)), 0.45)
			var _f17 = func(x_4 = null, y_1 = null):
				return (J.n((y_1[0] if y_1 is Array and y_1.size() > 0 else J.gi(y_1, 0.0))) - J.n((x_4[0] if x_4 is Array and x_4.size() > 0 else J.gi(x_4, 0.0))))
			var G_ = J.mc_sort(J.mc_filter(J.mc_map(L_GameAppr.apprFarmGates(), _f15), _f16), _f17)
			var _f18 = func(di_1 = null):
				return [di_1, L_GameSpokes.spkExpOdds(a_1, di_1)]
			var _f19 = func(x_5 = null):
				return J.ge((x_5[1] if x_5 is Array and x_5.size() > 1 else J.gi(x_5, 1.0)), 0.75)
			var _f20 = func(x_6 = null, y_2 = null):
				return (J.n((y_2[0] if y_2 is Array and y_2.size() > 0 else J.gi(y_2, 0.0))) - J.n((x_6[0] if x_6 is Array and x_6.size() > 0 else J.gi(x_6, 0.0))))
			var X = (J.mc_sort(J.mc_filter(J.mc_map(L_GameSkillsMarket.raidGates(), _f18), _f19), _f20) if (((J.eq(J.typeof_(J.fv(L_GameSpokes.spkExpOdds)), "function") and (L_GameSpokes.SPOKES_ON is Array or L_GameSpokes.SPOKES_ON is Dictionary or (L_GameSpokes.SPOKES_ON and L_GameSpokes.SPOKES_ON == L_GameSpokes.SPOKES_ON))) and J.t((a_1.get("p") if a_1 is Dictionary else J.g(a_1, "p")))) and J.t(J.length_((a_1.get("army") if a_1 is Dictionary else J.g(a_1, "army"))))) else [])
			if (J.t(L_GamePhasesTown.siegeWarned()) and J.ge(L_GameAppr.apprOdds(a_1, {"k": "hold"}), 0.45)):
				L_GameAppr.apprSet(i_4, "hold")
				pass
			else:
				if (((((((L_GameSpokes.SPOKES_ON is Array or L_GameSpokes.SPOKES_ON is Dictionary or (L_GameSpokes.SPOKES_ON and L_GameSpokes.SPOKES_ON == L_GameSpokes.SPOKES_ON)) and J.eq(J.typeof_(J.fv(L_GameSpokes.spkApprWhy)), "function")) and J.t(J.length_((a_1.get("army") if a_1 is Dictionary else J.g(a_1, "army"))))) and J.t((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")))) and J.t(L_GameCrypt.cryptOpen())) and ((J.n(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "next")) - J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) <= 1.0)) and not (J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])) and J.eq(J.g(L_GamePhasesTown.sg(), "next"), J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "next")))):
					L_GameAppr.apprSet(i_4, "crypt")
					pass
				else:
					if J.t((float(X.size()) if X is Array else J.length_(X))):
						L_GameAppr.apprSet(i_4, "exp", {"di": J.gi((X[0] if X is Array and X.size() > 0 else J.gi(X, 0.0)), 0.0)})
						pass
					else:
						if (J.t((float(G_.size()) if G_ is Array else J.length_(G_))) and (not J.eq((a_1.get("t") if a_1 is Dictionary else J.g(a_1, "t")), "bookish"))):
							L_GameAppr.apprSet(i_4, "farm", {"di": J.gi((G_[0] if G_ is Array and G_.size() > 0 else J.gi(G_, 0.0)), 0.0)})
							pass
						else:
							if ((((((L_GameSpokes.SPOKES_ON is Array or L_GameSpokes.SPOKES_ON is Dictionary or (L_GameSpokes.SPOKES_ON and L_GameSpokes.SPOKES_ON == L_GameSpokes.SPOKES_ON)) and J.eq(J.typeof_(J.fv(L_GameSpokes.spkApprPitOdds)), "function")) and J.t(L_GamePit.pitOpen())) and J.t(J.length_((a_1.get("army") if a_1 is Dictionary else J.g(a_1, "army"))))) and (L_GamePit.pitNext() != null)) and J.ge(L_GameSpokes.spkApprPitOdds(a_1), 0.5)):
								L_GameAppr.apprSet(i_4, "pit")
								pass
							else:
								if (J.t(J.length_(L_GameGarden.gardenL())) and not J.t((a_1.get("task") if a_1 is Dictionary else J.g(a_1, "task")))):
									L_GameAppr.apprSet(i_4, "tend")
									pass
								else:
									var _f21 = func(x_7 = null, y_3 = null):
										return (J.bor(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), x_7), 0.0) - J.bor(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), y_3), 0.0))
									var k_3 = J.gi(J.mc_sort(L_GameAppr.apprStudyKinds(), _f21), 0.0)
									if (k_3 is Array or k_3 is Dictionary or (k_3 and k_3 == k_3)):
										L_GameAppr.apprSet(i_4, "study", {"kind": k_3})
										pass
									pass
		J.mc_forEach(L_GameAppr.apprL(), _f13)
		pass
	if (((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.eq(J.typeof_(J.fv(L_GamePit.pitOpen)), "function")) and (L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON))) and J.t(L_GamePit.pitOpen())) and not J.t(L_GamePit.pitFoughtToday())) and (L_GamePit.pitNext() != null)):
		var o0 = (L_GamePit.pitOpp() if J.eq(J.typeof_(J.fv(L_GameSpokes.spkPitNemOpp)), "function") else null)
		var nm = (J.eq((o0.get("k") if o0 is Dictionary else J.g(o0, "k")), "nem") if (o0 is Array or o0 is Dictionary or (o0 and o0 == o0)) else o0)
		var i_5 = ((o0.get("i") if o0 is Dictionary else J.g(o0, "i")) if (nm is Array or nm is Dictionary or (nm and nm == nm)) else L_GamePit.pitNext())
		var n_1 = (3.0 if (nm is Array or nm is Dictionary or (nm and nm == nm)) else L_GamePit.pitSize(i_5))
		var _f22 = func(L_ = null):
			var _f23 = func(x_8 = null, y_4 = null):
				return (J.n(L_GamePhasesTown.mPower(y_4)) - J.n(L_GamePhasesTown.mPower(x_8)))
			var _f24 = func(m = null):
				return (m.get("uid") if m is Dictionary else J.g(m, "uid"))
			return J.mc_map(J.mc_slice(J.mc_sort(J.mc_slice(L_), _f23), 0.0, n_1), _f24)
		var best = _f22
		var _f25 = func(L__1 = null):
			var _f26 = func(u = null):
				var _f27 = func(x_9 = null):
					return J.eq((x_9.get("uid") if x_9 is Dictionary else J.g(x_9, "uid")), u)
				var m_1 = J.mc_find(L_GamePit.pitPool(), _f27)
				return (J.eq((m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role")), "vanguard") if (m_1 is Array or m_1 is Dictionary or (m_1 and m_1 == m_1)) else m_1)
			return ("guard" if J.mc_some(L__1, _f26) else "focus")
		var tac = _f25
		var _f28 = func(m_2 = null):
			return (not J.t((m_2.get("thrall") if m_2 is Dictionary else J.g(m_2, "thrall"))))
		var team = J.fcall(best, [J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f28)])
		if (J.lt((float(team.size()) if team is Array else J.length_(team)), n_1) or not J.t(J.g(L_GamePit.pitSim(L_GamePit.pitMine(team), (L_GameSpokes.spkPitNemFoes(o0) if (nm is Array or nm is Dictionary or (nm and nm == nm)) else L_GamePit.pitChamp(i_5)), J.fcall(tac, [team]), ((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) * 7.0) + 1.0)), "won"))):
			team = J.fcall(best, [L_GamePit.pitPool()])
			pass
		if J.eq((float(team.size()) if team is Array else J.length_(team)), n_1):
			var r = L_GamePit.pitFight(team, J.fcall(tac, [team]))
			if ((((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("won") if r is Dictionary else J.g(r, "won")))) and not J.t((B.get("pitGold") if B is Dictionary else J.g(B, "pitGold")))) and J.ge(L_GamePit.pitRankOf(i_5), 3.0)):
				if B is Dictionary: B["pitGold"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
				else: J.sk(B, "pitGold", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
				pass
			pass
		var P_ = L_GamePit.pitSt()
		if ((((L_GameSpokes.SPOKES_ON is Array or L_GameSpokes.SPOKES_ON is Dictionary or (L_GameSpokes.SPOKES_ON and L_GameSpokes.SPOKES_ON == L_GameSpokes.SPOKES_ON)) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "spokes"))) and J.eq(J.typeof_(J.fv(L_GameSpokes.spkPitTake)), "function")) and not J.t((P_.get("take") if P_ is Dictionary else J.g(P_, "take")))):
			L_GameSpokes.spkPitTake(true)
			pass
		for b_1 in J.iter(J.mc_reverse(J.mc_slice(((P_.get("beat") if P_ is Dictionary else J.g(P_, "beat")) if J.t((P_.get("beat") if P_ is Dictionary else J.g(P_, "beat"))) else [])))):
			if (not J.t(L_GamePit.pitBodyWhy(b_1)) and J.ge(L_GamePit.pitRankOf(b_1), 2.0)):
				L_GamePit.pitBody(b_1)
				pass
			pass
		pass
	if ((((not J.eq(J.typeof_(L_GameResearch.RESEARCH_ON), "undefined")) and (L_GameResearch.RESEARCH_ON is Array or L_GameResearch.RESEARCH_ON is Dictionary or (L_GameResearch.RESEARCH_ON and L_GameResearch.RESEARCH_ON == L_GameResearch.RESEARCH_ON))) and (J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0) >= 10.0)) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		var pref = (["anatomy", "warfare", "occult", "logistics"] if J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) else ["warfare", "occult", "anatomy", "logistics"])
		var k_4 = 0.0
		var _first29 = true
		while true:
			if not _first29:
				k_4 = J.n(k_4) + 1.0
				pass
			_first29 = false
			if not (J.lt(k_4, 6.0)):
				break
			var _f30 = func(id = null):
				return (not J.t(L_GameResearch.rsWhy(id)))
			var _f31 = func(a_2 = null, b_2 = null):
				var _t32 = (J.n(J.g(J.gi(L_GameResearch.RS_NODE, a_2), "rp")) - J.n(J.g(J.gi(L_GameResearch.RS_NODE, b_2), "rp")))
				return (_t32 if (_t32 is Array or _t32 is Dictionary or (_t32 and _t32 == _t32)) else (J.mc_indexOf(pref, J.g(J.gi(L_GameResearch.RS_NODE, a_2), "br")) - J.mc_indexOf(pref, J.g(J.gi(L_GameResearch.RS_NODE, b_2), "br"))))
			var L__2 = J.mc_sort(J.mc_filter(L_GameResearch.RS_IDS, _f30), _f31)
			if (not J.t((float(L__2.size()) if L__2 is Array else J.length_(L__2))) or not J.t(L_GameResearch.rsLearn((L__2[0] if L__2 is Array and L__2.size() > 0 else J.gi(L__2, 0.0))))):
				break
				pass
			pass
		pass
	if ((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "purse"))) and (not J.eq(J.typeof_(L_GamePurse.PURSE_ON), "undefined"))) and (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		pursePolicy(B)
		pass
	if (((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and (not J.eq(J.typeof_(L_GameCrypt.CRYPT_ON), "undefined"))) and (L_GameCrypt.CRYPT_ON is Array or L_GameCrypt.CRYPT_ON is Dictionary or (L_GameCrypt.CRYPT_ON and L_GameCrypt.CRYPT_ON == L_GameCrypt.CRYPT_ON))) and J.t(L_GameCrypt.cryptOpen())):
		var C = L_GameCrypt.crSt()
		var want = ["stair", "hall", "vault", "maze", "hall", "stair", "vault"]
		if (J.lt(J.length_((C.get("rooms") if C is Dictionary else J.g(C, "rooms"))), L_GameCrypt.cryptCap()) and J.gt(J.g(L_GameData.S, "gold"), (J.n(L_GameCrypt.crRoomG()) * 4.0))):
			L_GameCrypt.crAdd((J.gi(want, (J.length_((C.get("rooms") if C is Dictionary else J.g(C, "rooms"))) - 1.0)) if J.t(J.gi(want, (J.length_((C.get("rooms") if C is Dictionary else J.g(C, "rooms"))) - 1.0))) else "hall"))
			pass
		L_GameCrypt.crAutoPost()
		var _f33 = func(R = null, i_6 = null):
			for k_5 in J.iter(["spikes", "gas"]):
				if ((J.lt(J.length_((R.get("tr") if R is Dictionary else J.g(R, "tr"))), L_GameCrypt.CR_TRAPS) and not J.mc_includes((R.get("tr") if R is Dictionary else J.g(R, "tr")), k_5)) and J.gt(J.g(L_GameData.S, "gold"), (J.n(J.g(J.gi(L_GameCrypt.CR_TRAP, k_5), "g")) * 8.0))):
					L_GameCrypt.crTrap(i_6, k_5)
					pass
				pass
			if (((J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "treasure") and J.lt(J.length_((R.get("tr") if R is Dictionary else J.g(R, "tr"))), L_GameCrypt.CR_TRAPS)) and J.gt(J.g(L_GameData.S, "gold"), 40000.0)) and J.gt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), 60.0)):
				L_GameCrypt.crTrap(i_6, "mirror")
				pass
		J.mc_forEach((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), _f33)
		if ((J.t(L_GameCrypt.crTonight()) and J.eq(L_GameCrypt.crBand((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "delvers")) and J.ge((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0)):
			L_GameCrypt.crWatch()
			pass
		pass
	if ((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and (not J.eq(J.typeof_(L_GameScars.SCAR_ON), "undefined"))) and (L_GameScars.SCAR_ON is Array or L_GameScars.SCAR_ON is Dictionary or (L_GameScars.SCAR_ON and L_GameScars.SCAR_ON == L_GameScars.SCAR_ON))) and J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) and (J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars")) or J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scarP")))):
		var W = {"hpp": 2.0, "dmgp": 2.0, "drp": 2.5, "manap": 0.6, "healp": 0.8, "xpp": 0.5, "goldp": 0.5, "crit": 0.4, "skd": 0.6, "siph": 0.3, "thorn": 0.8, "slot": 12.0, "dotT": (-3.0), "sk1": (-2.0), "pay": 0.3}
		var _f34 = func(s = null):
			var v = 0.0
			for side in J.iter(["bane", "boon"]):
				for _it35 in J.iter(L_GameScars.scarSide(J.call_static("Object", "assign", [{"deep": 0.0, "rit": 0.0}, s]), side)):
					var k_6 = (_it35[0] if _it35 is Array and _it35.size() > 0 else J.gi(_it35, 0.0))
					var x_10 = (_it35[1] if _it35 is Array and _it35.size() > 1 else J.gi(_it35, 1.0))
					var p_1 = (_it35[2] if _it35 is Array and _it35.size() > 2 else J.gi(_it35, 2.0))
					v = J.add(v, ((J.n(x_10) * J.n((J.gi(W, k_6) if (J.gi(W, k_6) != null) else (0.3 if J.mc_startsWith(k_6, "r_") else 0.5)))) * (0.3 if (p_1 is Array or p_1 is Dictionary or (p_1 and p_1 == p_1)) else 1.0)))
					pass
				pass
			return v
		var sc = _f34
		var P__1 = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		if J.t((P__1.get("scarP") if P__1 is Dictionary else J.g(P__1, "scarP"))):
			var L__3 = ((P__1.get("scars") if P__1 is Dictionary else J.g(P__1, "scars")) if J.t((P__1.get("scars") if P__1 is Dictionary else J.g(P__1, "scars"))) else [])
			var wi = [null]
			wi[0] = (-1.0)
			var wv = [null]
			wv[0] = 1000000000.0
			var _f36 = func(s_1 = null, i_7 = null):
				var v_1 = J.fcall(sc, [s_1])
				if J.lt(v_1, wv[0]):
					wv[0] = v_1
					wi[0] = i_7
					pass
			J.mc_forEach(L__3, _f36)
			if (J.ge(wi[0], 0.0) and J.gt(J.fcall(sc, [(P__1.get("scarP") if P__1 is Dictionary else J.g(P__1, "scarP"))]), wv[0])):
				L_GameScars.scarReplace(wi[0])
				pass
			else:
				L_GameScars.scarFade()
				pass
			pass
		var i_8 = (J.length_(((P__1.get("scars") if P__1 is Dictionary else J.g(P__1, "scars")) if J.t((P__1.get("scars") if P__1 is Dictionary else J.g(P__1, "scars"))) else [])) - 1.0)
		var _first37 = true
		while true:
			if not _first37:
				i_8 = J.n(i_8) + -1.0
				pass
			_first37 = false
			if not (J.ge(i_8, 0.0)):
				break
			var s_2 = J.gi((P__1.get("scars") if P__1 is Dictionary else J.g(P__1, "scars")), i_8)
			if (not J.t((s_2.get("rit") if s_2 is Dictionary else J.g(s_2, "rit"))) and not J.t(L_GameScars.scarRitWhy(i_8))):
				L_GameScars.scarRit(i_8)
				pass
			else:
				if (J.gt(J.fcall(sc, [s_2]), 0.0) and not J.t(L_GameScars.scarDeepWhy(i_8))):
					L_GameScars.scarDeep(i_8)
					pass
				else:
					if ((J.lt(J.fcall(sc, [s_2]), 0.0) and not J.t(L_GameScars.scarHealWhy(i_8))) and J.gt(J.g(L_GameData.S, "gold"), (J.n(L_GameScars.scarHealG()) * 15.0))):
						L_GameScars.scarHeal(i_8)
						pass
			pass
		pass
	if ((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and (not J.eq(J.typeof_(L_GameSpirit.SPIRIT_ON), "undefined"))) and (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))) and J.gt(L_GamePhasesTown.bl("altar"), 0.0)) and J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")))):
		var PREF = {"weapon": ["B", "pack", "frenzy", "ambush", "stance", "skirm", "burrow", "thief", "bomb", "hexer", "purify", "call", "sapper", "marker", "banner"], "armor": ["shield", "pack", "thorns", "stance", "B", "thief", "bomb", "sapper", "hexer", "skirm", "purify", "burrow", "call", "banner"], "relic": ["B", "pack", "banner", "marker", "call", "frenzy", "bomb", "hexer", "thief", "ambush", "shield", "sapper", "skirm", "stance", "purify", "burrow"]}
		var _f38 = func(n_2 = null, sl = null):
			var k_7 = ("B" if J.t(L_GameSpirit.spiritBoss(n_2)) else J.gi(L_GameKits.KIT_OF, n_2))
			var i_9 = J.mc_indexOf(J.gi(PREF, sl), k_7)
			return (99.0 if J.lt(i_9, 0.0) else i_9)
		var rank = _f38
		var _f39 = func(n_3 = null, t = null, sl_1 = null):
			return ((J.n(J.fcall(rank, [n_3, sl_1])) * 10.0) - J.n(t))
		var val = _f39
		for sl_2 in J.iter(L_GameData.GEAR_SLOTS):
			var it = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_2)
			if not (it is Array or it is Dictionary or (it and it == it)):
				continue
				pass
			var _f40 = func(k_8 = null):
				return ((not J.t(L_GameSpirit.soBindWhy(k_8, it))) if J.t(J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k_8), 0.0)) else J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k_8), 0.0))
			var _f41 = func(k_9 = null):
				return [k_9, L_GameSpirit.spiritParse(k_9)]
			var _f42 = func(x_11 = null, y_5 = null):
				return (J.n(J.fcall(val, [J.g((x_11[1] if x_11 is Array and x_11.size() > 1 else J.gi(x_11, 1.0)), "n"), J.g((x_11[1] if x_11 is Array and x_11.size() > 1 else J.gi(x_11, 1.0)), "t"), sl_2])) - J.n(J.fcall(val, [J.g((y_5[1] if y_5 is Array and y_5.size() > 1 else J.gi(y_5, 1.0)), "n"), J.g((y_5[1] if y_5 is Array and y_5.size() > 1 else J.gi(y_5, 1.0)), "t"), sl_2])))
			var ks = J.mc_sort(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [(L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))]), _f40), _f41), _f42)
			if (J.t((float(ks.size()) if ks is Array else J.length_(ks))) and (not J.t((it.get("so") if it is Dictionary else J.g(it, "so"))) or J.lt(J.fcall(val, [J.g(J.gi((ks[0] if ks is Array and ks.size() > 0 else J.gi(ks, 0.0)), 1.0), "n"), J.g(J.gi((ks[0] if ks is Array and ks.size() > 0 else J.gi(ks, 0.0)), 1.0), "t"), sl_2]), (J.n(J.fcall(val, [J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "n"), J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "t"), sl_2])) - (J.bor(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "emp"), 0.0) * 10.0))))):
				L_GameSpirit.soBind(J.gi((ks[0] if ks is Array and ks.size() > 0 else J.gi(ks, 0.0)), 0.0), (it.get("u") if it is Dictionary else J.g(it, "u")))
				pass
			pass
		for sl_3 in J.iter(L_GameData.GEAR_SLOTS):
			var it_1 = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_3)
			while ((((it_1 is Array or it_1 is Dictionary or (it_1 and it_1 == it_1)) and J.t((it_1.get("so") if it_1 is Dictionary else J.g(it_1, "so")))) and (L_GameSpirit.soEmpCost(it_1) != null)) and J.ge(((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0), L_GameSpirit.soEmpCost(it_1))):
				if not J.t(L_GameSpirit.soEmpower((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))):
					break
					pass
				pass
			pass
		if J.eq(J.typeof_(J.fv(L_GameSpirit.spellSlot)), "function"):
			var SP = ["B", "stance", "bomb", "frenzy", "pack", "shield", "call"]
			while J.lt(J.length_(L_GameSpirit.spellsL()), L_GameSpirit.SPELL_MAX):
				var _f43 = func(k_10 = null):
					var _t45 = (J.mc_includes(SP, L_GameSpirit.spellKit(k_10)) if J.t(J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k_10), 0.0)) else J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k_10), 0.0))
					var _t46 = _t45
					if (_t46 is Array or _t46 is Dictionary or (_t46 and _t46 == _t46)):
						_t46 = (J.eq(L_GameSpirit.spellKit(k_10), "B") or J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k_10), 1.0))
					return _t46
				var _f47 = func(x_12 = null, y_6 = null):
					return (J.mc_indexOf(SP, L_GameSpirit.spellKit(x_12)) - J.mc_indexOf(SP, L_GameSpirit.spellKit(y_6)))
				var k_11 = J.gi(J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [(L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))]), _f43), _f47), 0.0)
				if (not (k_11 is Array or k_11 is Dictionary or (k_11 and k_11 == k_11)) or not J.t(L_GameSpirit.spellSlot(k_11))):
					break
					pass
				pass
			var _f48 = func(sl_4 = null):
				var _t49 = ((not J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_4))) if J.t((not J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_4)))) else (not J.t(J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_4), "so"))))
				return (_t49 if (_t49 is Array or _t49 is Dictionary or (_t49 and _t49 == _t49)) else (L_GameSpirit.soEmpCost(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_4)) == null))
			if J.mc_every(L_GameData.GEAR_SLOTS, _f48):
				for k_12 in J.iter(J.call_static("Object", "keys", [(L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))])):
					while (J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k_12), 2.0) and not J.t(L_GameSpirit.wispWhy(k_12))):
						L_GameSpirit.wispFree(k_12)
						pass
					pass
				pass
			pass
		pass
	if not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "embalm")):
		var i_10 = (J.length_(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else [])) - 1.0)
		var _first50 = true
		while true:
			if not _first50:
				i_10 = J.n(i_10) + -1.0
				pass
			_first50 = false
			if not (J.ge(i_10, 0.0)):
				break
			if (not J.t(L_GamePhasesTown.armyRoom()) and not J.t(L_GamePhasesTown.reserveRoom())):
				break
				pass
			if J.t(L_GameTown2.embRaise(i_10)):
				var _o51 = TW2C
				var _t52 = J.n((_o51.get("emb") if _o51 is Dictionary else J.g(_o51, "emb")))
				if _o51 is Dictionary: _o51["emb"] = _t52 + 1.0
				else: J.sk(_o51, "emb", _t52 + 1.0)
				pass
			pass
		pass
	if ((J.t((B.get("dread") if B is Dictionary else J.g(B, "dread"))) and J.eq(J.typeof_(J.fv(L_GameDread.dreadOn)), "function")) and J.t(L_GameDread.dreadOn())):
		if L_GameData.S is Dictionary: L_GameData.S["dread"] = (J.m_min_v([L_GameDread.dreadOf(), 10.0]) if J.eq((B.get("dread") if B is Dictionary else J.g(B, "dread")), "calm") else (L_GameData.clamp_(L_GameDread.dreadOf(), 55.0, 75.0) if J.eq((B.get("dread") if B is Dictionary else J.g(B, "dread")), "afraid") else (J.m_max_v([L_GameDread.dreadOf(), 85.0]) if J.eq((B.get("dread") if B is Dictionary else J.g(B, "dread")), "terror") else L_GameDread.dreadOf())))
		else: J.sk(L_GameData.S, "dread", (J.m_min_v([L_GameDread.dreadOf(), 10.0]) if J.eq((B.get("dread") if B is Dictionary else J.g(B, "dread")), "calm") else (L_GameData.clamp_(L_GameDread.dreadOf(), 55.0, 75.0) if J.eq((B.get("dread") if B is Dictionary else J.g(B, "dread")), "afraid") else (J.m_max_v([L_GameDread.dreadOf(), 85.0]) if J.eq((B.get("dread") if B is Dictionary else J.g(B, "dread")), "terror") else L_GameDread.dreadOf()))))
		pass
	if ((J.eq(J.typeof_(J.fv(L_GameDread.titheReady)), "function") and J.t(L_GameDread.titheReady())) and (J.eq((B.get("dread") if B is Dictionary else J.g(B, "dread")), "calm") or (((not J.eq((B.get("dread") if B is Dictionary else J.g(B, "dread")), "terror")) and J.ge(L_GameDread.dreadOf(), 45.0)) and J.gt(J.g(L_GameData.S, "gold"), 20000.0)))):
		L_GameDread.payTithe()
		pass
	if ((((J.eq(J.typeof_(J.fv(L_GameTown2.omenReady)), "function") and J.t(L_GameTown2.omenReady())) and J.t(J.g(L_GameGateRules.dayOmen(), "id"))) and J.mc_test(_RE0, J.g(L_GameGateRules.dayOmen(), "id"))) and J.t(L_GameTown2.callOmen())):
		var _o53 = TW2C
		var _t54 = J.n((_o53.get("omen") if _o53 is Dictionary else J.g(_o53, "omen")))
		if _o53 is Dictionary: _o53["omen"] = _t54 + 1.0
		else: J.sk(_o53, "omen", _t54 + 1.0)
		pass

static func relOrRetire(uid = null):
	var m = (L_GamePhasesTown.findMinion(uid) if (J.eq(J.typeof_(J.fv(L_GameLines.retireCan)), "function") and (L_GameLines.LINES_ON is Array or L_GameLines.LINES_ON is Dictionary or (L_GameLines.LINES_ON and L_GameLines.LINES_ON == L_GameLines.LINES_ON))) else null)
	if (((m is Array or m is Dictionary or (m and m == m)) and J.t(L_GameLines.retireCan(m))) and J.t(L_GameLines.retire(uid))):
		return null
	L_GameRuns.release(uid)

static func consWish(B = null):
	if (J.t((B.get("consW") if B is Dictionary else J.g(B, "consW"))) and ((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.n(J.g((B.get("consW") if B is Dictionary else J.g(B, "consW")), "day"))) < 10.0)):
		return (B.get("consW") if B is Dictionary else J.g(B, "consW"))
	var _f1 = func(d = null):
		return (d.get("mobs") if d is Dictionary else J.g(d, "mobs"))
	var src = J.mc_concat(J.mc_map(L_GameData.DUNGEONS, _f1), [L_GameData.TW_MOBS])
	var _f2 = func(m = null, tw = null):
		return J.bor(J.gi(((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {}), (("t:" if (tw is Array or tw is Dictionary or (tw and tw == tw)) else "") + J.s((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0))))), 0.0)
	var tro = _f2
	var best = [null]
	best[0] = null
	var bn = [null]
	bn[0] = 0.0
	var _f3 = func(mobs = null, i = null):
		var _f4 = func(a = null, m_1 = null):
			return J.add(a, J.fcall(tro, [m_1, J.eq(i, ((float(src.size()) if src is Array else J.length_(src)) - 1.0))]))
		var n = J.mc_reduce(mobs, _f4, 0.0)
		if J.gt(n, bn[0]):
			bn[0] = n
			best[0] = i
			pass
	J.mc_forEach(src, _f3)
	if (best[0] == null):
		return null
	var mobs_1 = J.gi(src, best[0])
	var _f5 = func(f = null):
		var _t6 = J.mc_find(mobs_1, f)
		return J.gi((_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else []), 0.0)
	var of = _f5
	var _f7 = func(x = null):
		return J.eq(J.gi(L_GameKits.KIT_OF, (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))), "shield")
	var _f8 = func(x_1 = null):
		return J.eq((x_1[1] if x_1 is Array and x_1.size() > 1 else J.gi(x_1, 1.0)), "mender")
	var _t9 = J.fcall(of, [_f7])
	var hd = (_t9 if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else J.fcall(of, [_f8]))
	var _f10 = func(x_2 = null):
		return ((not J.eq((x_2[0] if x_2 is Array and x_2.size() > 0 else J.gi(x_2, 0.0)), hd)) if J.t(J.eq((x_2[1] if x_2 is Array and x_2.size() > 1 else J.gi(x_2, 1.0)), "vanguard")) else J.eq((x_2[1] if x_2 is Array and x_2.size() > 1 else J.gi(x_2, 1.0)), "vanguard"))
	var _f11 = func(x_3 = null):
		return J.eq((x_3[1] if x_3 is Array and x_3.size() > 1 else J.gi(x_3, 1.0)), "vanguard")
	var _t12 = J.fcall(of, [_f10])
	var fr = (_t12 if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else J.fcall(of, [_f11]))
	var _f13 = func(x_4 = null):
		return J.eq((x_4[1] if x_4 is Array and x_4.size() > 1 else J.gi(x_4, 1.0)), "striker")
	var ar = J.fcall(of, [_f13])
	if B is Dictionary: B["consW"] = ({"fr": fr, "ar": ar, "hd": hd, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))} if (((fr is Array or fr is Dictionary or (fr and fr == fr)) and (ar is Array or ar is Dictionary or (ar and ar == ar))) and (hd is Array or hd is Dictionary or (hd and hd == hd))) else null)
	else: J.sk(B, "consW", ({"fr": fr, "ar": ar, "hd": hd, "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))} if (((fr is Array or fr is Dictionary or (fr and fr == fr)) and (ar is Array or ar is Dictionary or (ar and ar == ar))) and (hd is Array or hd is Dictionary or (hd and hd == hd))) else null))
	return (B.get("consW") if B is Dictionary else J.g(B, "consW"))

static func consEvo():
	if J.eq(J.typeof_(L_GameWorkshop.CONS_EVO_IDS), "undefined"):
		return null
	var _f1 = func(x = null):
		return (x.get("cons") if x is Dictionary else J.g(x, "cons"))
	for m in J.iter(J.mc_filter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f1)):
		for e in J.iter(L_GameWorkshop.CONS_EVO_IDS):
			if (not J.t(L_GameWorkshop.evoOpen(m, e)) or J.t(J.gi((m.get("cons") if m is Dictionary else J.g(m, "cons")), e))):
				continue
				pass
			var T_ = L_GameWorkshop.consTier((m.get("cons") if m is Dictionary else J.g(m, "cons")))
			var g = (J.n(L_GameWorkshop.CONS_REPLACE) * J.n(J.add(((T_.get("t") if T_ is Dictionary else J.g(T_, "t")) if (T_ is Array or T_ is Dictionary or (T_ and T_ == T_)) else 0.0), 1.0)))
			if ((J.n(J.g(L_GameData.S, "gold")) - J.n(g)) < 3000.0):
				return null
			if (e is String and e == "c2"):
				var o = L_GameWorkshop.coreOpts()
				var _f2 = func(x_1 = null):
					return J.mc_startsWith((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)), "heart:")
				var _f3 = func(x_2 = null):
					return J.eq((x_2[0] if x_2 is Array and x_2.size() > 0 else J.gi(x_2, 0.0)), "soul")
				var _t4 = J.mc_find(o, _f2)
				var _t5 = (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else J.mc_find(o, _f3))
				var co = J.gi((_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else []), 0.0)
				if (co is Array or co is Dictionary or (co and co == co)):
					L_GameWorkshop.replacePart((m.get("uid") if m is Dictionary else J.g(m, "uid")), e, co)
					pass
				continue
				pass
			var _f6 = func(k = null):
				return L_GameWorkshop.evoOk(e, k)
			var fit = _f6
			var k_1 = J.mc_find(L_GameWorkshop.partKinds(), fit)
			if not (k_1 is Array or k_1 is Dictionary or (k_1 and k_1 == k_1)):
				var n = J.mc_find(L_GameWorkshop.sewable(), fit)
				if ((n is Array or n is Dictionary or (n and n == n)) and J.t(L_GameWorkshop.sewPart(n))):
					k_1 = n
					pass
				pass
			if (k_1 is Array or k_1 is Dictionary or (k_1 and k_1 == k_1)):
				L_GameWorkshop.replacePart((m.get("uid") if m is Dictionary else J.g(m, "uid")), e, k_1)
				pass
			pass
		pass

static func consSew(B = null):
	var keep = {}
	if ((not J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) or (not J.eq(J.typeof_(J.fv(L_GameWorkshop.consOpen)), "function"))) or not J.t(L_GameWorkshop.consOpen())):
		return keep
	consEvo()
	if J.ge(L_GameWorkshop.consN(), L_GameWorkshop.consCap()):
		return keep
	var W = consWish(B)
	if not (W is Array or W is Dictionary or (W and W == W)):
		return keep
	var need_ = {}
	var _f1 = func(k = null):
		var _t2 = J.add((J.gi(need_, k) if J.t(J.gi(need_, k)) else 0.0), 1.0)
		J.si(need_, k, _t2)
		return _t2
	J.mc_forEach([(W.get("fr") if W is Dictionary else J.g(W, "fr")), (W.get("ar") if W is Dictionary else J.g(W, "ar")), (W.get("hd") if W is Dictionary else J.g(W, "hd"))], _f1)
	for k_1 in J.keys(need_):
		while (J.lt(L_GameWorkshop.partsOf(k_1), J.gi(need_, k_1)) and J.t(L_GameWorkshop.sewPart(k_1))):
			pass
		var key = (("t:" if J.t(J.g(L_GameWorkshop.kindInfo(k_1), "tw")) else "") + J.s(k_1))
		if (J.lt(L_GameWorkshop.partsOf(k_1), J.gi(need_, k_1)) and J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key))):
			J.si(keep, key, J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key))
			J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), key)
			pass
		pass
	return keep

static func consBot(B = null, reserve = null):
	if (not J.t(L_GameWorkshop.consOpen()) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return null
	for m in J.iter(J.mc_slice(((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken")) if J.t((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken"))) else []))):
		if (J.t(L_GameWorkshop.consRepairReady(m)) and J.ge((J.n(J.g(L_GameData.S, "gold")) - J.n(J.g(L_GameWorkshop.consRepairCost(m), "g"))), reserve)):
			L_GameWorkshop.repairCons((m.get("uid") if m is Dictionary else J.g(m, "uid")))
			pass
		pass
	if ((J.ge(L_GameWorkshop.consN(), L_GameWorkshop.consCap()) or J.lt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0)) or not J.t((B.get("consW") if B is Dictionary else J.g(B, "consW")))):
		return null
	var W = (B.get("consW") if B is Dictionary else J.g(B, "consW"))
	var cores = L_GameWorkshop.coreOpts()
	var _f1 = func(o = null):
		return J.mc_startsWith((o[0] if o is Array and o.size() > 0 else J.gi(o, 0.0)), "heart:")
	var _f2 = func(o_1 = null):
		return J.eq((o_1[0] if o_1 is Array and o_1.size() > 0 else J.gi(o_1, 0.0)), "soul")
	var _t3 = J.mc_find(cores, _f1)
	var _t4 = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else J.mc_find(cores, _f2))
	var co = J.gi((_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else []), 0.0)
	if not (co is Array or co is Dictionary or (co and co == co)):
		return null
	var c = {"fr": (W.get("fr") if W is Dictionary else J.g(W, "fr")), "ar": (W.get("ar") if W is Dictionary else J.g(W, "ar")), "hd": (W.get("hd") if W is Dictionary else J.g(W, "hd")), "co": co}
	if (J.t(L_GameWorkshop.consWhy(c)) or J.lt((J.n(J.g(L_GameData.S, "gold")) - J.n(J.g(L_GameWorkshop.consCost(c), "g"))), reserve)):
		return null
	if J.t(L_GameWorkshop.buildCons(c)):
		if B is Dictionary: B["consDay"] = ((B.get("consDay") if B is Dictionary else J.g(B, "consDay")) if J.t((B.get("consDay") if B is Dictionary else J.g(B, "consDay"))) else (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		else: J.sk(B, "consDay", ((B.get("consDay") if B is Dictionary else J.g(B, "consDay")) if J.t((B.get("consDay") if B is Dictionary else J.g(B, "consDay"))) else (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))
		if B is Dictionary: B["consW"] = null
		else: J.sk(B, "consW", null)
		pass

static func pursePolicy(B = null):
	var _f1 = func():
		var c = []
		for sl in J.iter(L_GameData.GEAR_SLOTS):
			var it = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)
			if (it is Array or it is Dictionary or (it and it == it)):
				var _f2 = func(_r = null, i = null):
					if (L_GamePhasesTown.temperTo(it, i) != null):
						J.mc_push(c, [L_GamePhasesTown.temperCost(it), it, i])
						pass
				J.mc_forEach(((it.get("ro") if it is Dictionary else J.g(it, "ro")) if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))) else []), _f2)
				pass
			pass
		var _f3 = func(a = null, b = null):
			return (J.n((b[0] if b is Array and b.size() > 0 else J.gi(b, 0.0))) - J.n((a[0] if a is Array and a.size() > 0 else J.gi(a, 0.0))))
		return J.mc_sort(c, _f3)
	var worn = _f1
	if J.gt(L_GamePurse.psShards(), 10.0):
		var c_1 = J.gi(J.fcall(worn, []), 0.0)
		if (c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)):
			L_GamePhasesTown.temper(J.g((c_1[1] if c_1 is Array and c_1.size() > 1 else J.gi(c_1, 1.0)), "u"), (c_1[2] if c_1 is Array and c_1.size() > 2 else J.gi(c_1, 2.0)), "s")
			pass
		pass
	if J.gt(L_GamePurse.psShards(), 20.0):
		L_GamePurse.psLens(J.m_min_v([(J.n(L_GamePurse.psShards()) - 10.0), L_GamePurse.psLensLeft()]))
		pass
	if J.ge(L_GamePurse.psOre(), (J.n(L_GameRoads.ORE_HOLD) - 2.0)):
		var c_2 = J.gi(J.fcall(worn, []), 0.0)
		if ((c_2 is Array or c_2 is Dictionary or (c_2 and c_2 == c_2)) and J.gt(J.g(L_GameData.S, "gold"), J.add(L_GamePurse.psOreGold((c_2[0] if c_2 is Array and c_2.size() > 0 else J.gi(c_2, 0.0))), 5000.0))):
			L_GamePhasesTown.temper(J.g((c_2[1] if c_2 is Array and c_2.size() > 1 else J.gi(c_2, 1.0)), "u"), (c_2[2] if c_2 is Array and c_2.size() > 2 else J.gi(c_2, 2.0)), "o")
			pass
		pass
	if J.gt(L_GamePurse.psTok(), 20.0):
		var _f4 = func(x = null):
			return (not J.t(L_GamePurse.psDrillWhy((x.get("uid") if x is Dictionary else J.g(x, "uid")))))
		var _f5 = func(a_1 = null, b_1 = null):
			return (J.n(L_GamePhasesTown.mPower(b_1)) - J.n(L_GamePhasesTown.mPower(a_1)))
		var m = J.gi(J.mc_sort(J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f4), _f5), 0.0)
		if (m is Array or m is Dictionary or (m and m == m)):
			L_GamePurse.psDrill((m.get("uid") if m is Dictionary else J.g(m, "uid")))
			pass
		pass
	if ((J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "form")) or J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "forms"))) and J.gt(L_GamePhyl.corr(), 40.0)):
		var _f6 = func(k = null):
			return J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k), 1.0)
		var _f7 = func(a_2 = null, b_2 = null):
			return (J.n(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), b_2)) - J.n(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), a_2)))
		var ks = J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})]), _f6), _f7)
		for k_1 in J.iter(ks):
			if not J.t(L_GamePurse.psRest(k_1)):
				break
				pass
			pass
		pass
	if J.t(L_GameBrew.bmOpen()):
		var _f8 = func(a_3 = null, k_2 = null):
			return J.add(a_3, J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_2))
		if J.ge(J.mc_reduce(L_GamePurse.PS_TROC(), _f8, 0.0), 40.0):
			L_GamePurse.psCv("shard")
			pass
		if J.gt(L_GamePurse.psShards(), 30.0):
			L_GamePurse.psCv("tok")
			pass
		if J.lt(L_GamePurse.psEss(), 20.0):
			L_GamePurse.psCv("ess")
			pass
		if J.gt(L_GamePurse.psTok(), 40.0):
			L_GamePurse.psCv("part")
			pass
		if (J.gt(L_GamePurse.psEss(), 30.0) and J.lt(L_GamePurse.psOre(), 6.0)):
			L_GamePurse.psCv("ore")
			pass
		if (J.gt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), 300.0) and J.lt(L_GamePurse.psSalt(), 2.0)):
			L_GamePurse.psCv("salt")
			pass
		if (not (L_GameCrypt.CRYPT_ON is Array or L_GameCrypt.CRYPT_ON is Dictionary or (L_GameCrypt.CRYPT_ON and L_GameCrypt.CRYPT_ON == L_GameCrypt.CRYPT_ON)) and J.gt(J.g(L_GameData.S, "gold"), 20000.0)):
			L_GamePurse.psCv("seal")
			pass
		pass
	if (J.ge(L_GamePurse.psAbyss(), L_GamePurse.PS_AB_N) and J.gt(J.g(L_GameData.S, "gold"), J.add(L_GamePurse.PS_AB_G, 10000.0))):
		L_GamePurse.psAbyssForge("weapon", "deep")
		pass
	if ((J.ge(L_GamePurse.psSeals(), L_GamePurse.PS_DV_N) and J.gt(J.g(L_GameData.S, "gold"), J.add(L_GamePurse.psDvG(), 10000.0))) and J.lt(L_GamePurse.psDvN(), 2.0)):
		var _f9 = func(sl_1 = null):
			return (not (J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1)) and (J.t(J.g(J.gi(L_GameData.ITEM, J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1), "id")), "uq")) or J.t(J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1), "dv")))))
		var sl_2 = J.mc_find(L_GameData.GEAR_SLOTS, _f9)
		if (sl_2 is Array or sl_2 is Dictionary or (sl_2 and sl_2 == sl_2)):
			L_GamePurse.psDvForge(sl_2)
			pass
		pass
	if (J.t((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))) and J.t(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "hfl"))):
		var _f10 = func(sl_3 = null):
			return J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_3)
		var it_1 = J.mc_find(J.mc_map(L_GameData.GEAR_SLOTS, _f10), J.fv(L_GamePurse.psHfFree))
		if (it_1 is Array or it_1 is Dictionary or (it_1 and it_1 == it_1)):
			var _f11 = func(x_1 = null):
				return J.mc_includes(L_GamePurse.psHfKeys(it_1), x_1)
			var _t12 = J.mc_find(["mpow", "atk", "hp", "crit"], _f11)
			var k_3 = (_t12 if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else J.gi(L_GamePurse.psHfKeys(it_1), 0.0))
			if (k_3 is Array or k_3 is Dictionary or (k_3 and k_3 == k_3)):
				L_GamePurse.psHfApply((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")), k_3)
				pass
			pass
		pass

static func brewPolicy(_B = null):
	var keep = 3000.0
	var _f1 = func(id = null):
		if J.lt((J.n(J.g(L_GameData.S, "gold")) - J.n(L_GameBrew.brewGold(id))), keep):
			return false
		var g = J.g(L_GameData.S, "gold")
		if J.t(L_GameBrew.brewIt(id)):
			var _o2 = BRC
			var _t3 = J.n((_o2.get("n") if _o2 is Dictionary else J.g(_o2, "n")))
			if _o2 is Dictionary: _o2["n"] = _t3 + 1.0
			else: J.sk(_o2, "n", _t3 + 1.0)
			var _o4 = BRC
			var _t5 = J.add((_o4.get("g") if _o4 is Dictionary else J.g(_o4, "g")), (J.n(g) - J.n(J.g(L_GameData.S, "gold"))))
			if _o4 is Dictionary: _o4["g"] = _t5
			else: J.sk(_o4, "g", _t5)
			return true
		return false
	var mk = _f1
	var _f6 = func(c = null, i = null):
		if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "tro"):
			var p = L_GameBrew.commFill(i)
			if (p is Array or p is Dictionary or (p and p == p)):
				var _o7 = BRC
				var _t8 = J.n((_o7.get("comm") if _o7 is Dictionary else J.g(_o7, "comm")))
				if _o7 is Dictionary: _o7["comm"] = _t8 + 1.0
				else: J.sk(_o7, "comm", _t8 + 1.0)
				var _o9 = BRC
				var _t10 = J.add((_o9.get("commG") if _o9 is Dictionary else J.g(_o9, "commG")), (p.get("g") if p is Dictionary else J.g(p, "g")))
				if _o9 is Dictionary: _o9["commG"] = _t10
				else: J.sk(_o9, "commG", _t10)
				pass
			pass
	J.mc_forEach(L_GameBrew.commissions(), _f6)
	if J.t(L_GameBrew.bmOpen()):
		for k in J.iter(["dust", "warden"]):
			if J.t(L_GameBrew.bmTrade(k)):
				var _o11 = BRC
				var _t12 = J.n((_o11.get("bm") if _o11 is Dictionary else J.g(_o11, "bm")))
				if _o11 is Dictionary: _o11["bm"] = _t12 + 1.0
				else: J.sk(_o11, "bm", _t12 + 1.0)
				pass
			pass
		if (J.gt(J.g(L_GameData.S, "gold"), 20000.0) and J.t(L_GameBrew.bmTrade("soul"))):
			var _o13 = BRC
			var _t14 = J.n((_o13.get("bm") if _o13 is Dictionary else J.g(_o13, "bm")))
			if _o13 is Dictionary: _o13["bm"] = _t14 + 1.0
			else: J.sk(_o13, "bm", _t14 + 1.0)
			pass
		pass
	var _f15 = func(gi = null):
		var res = (J.gi(L_GameData.GATE_RES, gi) if J.t(J.gi(L_GameData.GATE_RES, gi)) else {})
		var _f16 = func(t = null):
			return J.lt(J.gi(res, t), 0.0)
		var w = J.gi(J.mc_filter(J.call_static("Object", "keys", [res]), _f16), 0.0)
		return (("oil_" + J.s(w)) if (w is Array or w is Dictionary or (w and w == w)) else null)
	var weakOf_ = _f15
	for gi_1 in J.iter([L_GamePhasesTown.topGate(), J.m_max_v([0.0, (J.n(L_GamePhasesTown.topGate()) - 1.0)])]):
		var o = J.fcall(weakOf_, [gi_1])
		if ((o is Array or o is Dictionary or (o and o == o)) and J.lt(L_GameBrew.stashN(o), 1.0)):
			J.fcall(mk, [o])
			pass
		pass
	var want = [["inc_grave", "inc"], ["inc_low", "inc"], ["ch_draft", "charm"], ["bn_courage", "banner"]]
	for _it17 in J.iter(want):
		var id_1 = (_it17[0] if _it17 is Array and _it17.size() > 0 else J.gi(_it17, 0.0))
		var kind = (_it17[1] if _it17 is Array and _it17.size() > 1 else J.gi(_it17, 1.0))
		if (not (id_1 is Array or id_1 is Dictionary or (id_1 and id_1 == id_1)) or not J.t(J.gi(L_GameBrew.BREWS, id_1))):
			continue
			pass
		if ((J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep"))) and J.t(J.gi((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), kind))) and J.gt(L_GameBrew.stashN(J.gi((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), kind)), 0.0)):
			continue
			pass
		if J.lt(L_GameBrew.stashN(id_1), 1.0):
			J.fcall(mk, [id_1])
			pass
		if J.gt(L_GameBrew.stashN(id_1), 0.0):
			L_GameBrew.prepSet(kind, id_1)
			pass
		pass
	for id_2 in J.iter(["dr_iron", "dr_blood"]):
		while (J.lt((J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), J.g(J.gi(L_GameBrew.BREWS, id_2), "belt")) if J.t(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), J.g(J.gi(L_GameBrew.BREWS, id_2), "belt"))) else 0.0), 2.0) and J.t(J.fcall(mk, [id_2]))):
			pass
		pass

# Everything the hero ever learnt, in points.
static func allXp() -> float:
	var x := float(J.n(L_GameData.S.player.xp))
	for l in range(1, int(J.n(L_GameData.S.player.lvl))): x += float(J.n(L_GameData.need__f(float(l))))
	return x

# Which gate tonight, or -1: the campaign's next, once your level is the one its runs advise; else, one night in
# B.again (3) days, the hardest gate that is won. Never on the night the siege bell rings.
static func nightGate(B: Dictionary) -> float:
	var S = L_GameData.S
	if J.t(L_GamePhasesTown.siegeTonight()) or S.army.size() < 2: return -1.0
	var g := float(L_GameNights.next_gate())
	if J.t(L_GameAbbey.abbeyOpen()) and not L_GameNights.kept(L_GameData.ABBEY): g = float(L_GameData.ABBEY)
	if g >= 0.0 and L_GameNights.can(g) and J.ge(S.player.lvl, J.add(J.gi(L_GameData.SAFE, g), J.m_round(L_GameData.ngpRec(g)))): return g
	var again := float(B.get("again", 3.0))
	if again <= 0.0 or fmod(float(J.n(S.day)), again) != 0.0: return -1.0
	for i in range(int(J.n(L_GameData.GATE_N)) - 1, -1, -1):
		if L_GameNights.kept(float(i)) and L_GameNights.can(float(i)): return float(i)
	return -1.0

# Each keepsake goes to the one it suits: to the front, to the weakest, or to those who hit hardest, one each.
static func wearKeeps() -> void:
	var S = L_GameData.S
	if not J.eq(S.mode, "town") or not S.get("keep") is Dictionary: return
	for k in ["kp_crown", "kp_lock", "kp_collar", "kp_glass", "kp_tail", "kp_tooth", "kp_edge", "kp_step", "kp_ember", "kp_root", "kp_mask"]:
		var i := -1
		for j in J.iter(S.get("charms")).size():
			if S.charms[j].k == k: i = j
		if i < 0: continue
		var who: Array = S.army.filter(func(m): return not L_GameKeep.is_keep(m.get("charm")) and not J.t(m.get("thrall")))
		if who.is_empty(): return
		var by := func(m) -> float: return J.n(m.maxHp) if k in ["kp_lock", "kp_collar"] else (-J.n(m.atk) if k == "kp_crown" else J.n(m.atk) * (0.1 if m.role == "mender" else 1.0))
		who.sort_custom(func(x, y): return by.call(x) > by.call(y))
		L_GameArmy.giveCharm(who[0].uid, float(i))

# The last watch of the day is a night (dev/night_walker.gd walks it, and the bot's own hand fights).
static func playNight(B: Dictionary, L: Dictionary) -> bool:
	var S = L_GameData.S
	if not J.eq(S.mode, "town") or not J.le(S.watches, 1.0) or J.eq(B.nights, "none"): return false
	var g := nightGate(B)
	if g < 0.0: return false
	var next: bool = not L_GameNights.kept(g)
	var had := [float(J.n(S.gold)), allXp(), float(J.n(S.player.lvl))]
	var w = NightWalker.new(str(B.nights), L.book, func(): play(B))
	var o: Dictionary = w.night(g, L_GameNights.roster(g).who.slice(0, 4).map(func(m): return m.uid))
	if o.is_empty(): return false
	o["lvl"] = had[2]
	o["next"] = 1 if next else 0
	o["got"] /= float(J.n(L_GameData.need__f(had[2])))
	o["gold"] = float(J.n(L_GameData.S.gold)) - had[0]
	o["xp"] = (allXp() - had[1]) / float(J.n(L_GameData.need__f(had[2])))
	L.nights.append(o)
	return true

static func playRun(B = null, rec = null):
	var _t1 = (L_GameRivalTrials.rivalToday() if J.t(J.eq(J.typeof_(J.fv(L_GameRivalTrials.rivalToday)), "function")) else J.eq(J.typeof_(J.fv(L_GameRivalTrials.rivalToday)), "function"))
	var duel_ = (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), J.g(J.gi(L_GameData.RK, J.g(L_GameRivalTrials.rv(), "gi")), "unlock")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var gi = (J.g(L_GameRivalTrials.rv(), "gi") if (duel_ is Array or duel_ is Dictionary or (duel_ and duel_ == duel_)) else pickGate(B))
	var lvl = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")
	if (((J.t((B.get("heat") if B is Dictionary else J.g(B, "heat"))) and J.t((B.get("hw") if B is Dictionary else J.g(B, "hw")))) and (J.gi((B.get("hw") if B is Dictionary else J.g(B, "hw")), gi) != null)) and ((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - J.n(J.gi((B.get("hwDay") if B is Dictionary else J.g(B, "hwDay")), gi))) >= 3.0)):
		J.del((B.get("hw") if B is Dictionary else J.g(B, "hw")), gi)
		pass
	if J.t((B.get("heat") if B is Dictionary else J.g(B, "heat"))):
		if B is Dictionary: B["hw"] = ((B.get("hw") if B is Dictionary else J.g(B, "hw")) if J.t((B.get("hw") if B is Dictionary else J.g(B, "hw"))) else {})
		else: J.sk(B, "hw", ((B.get("hw") if B is Dictionary else J.g(B, "hw")) if J.t((B.get("hw") if B is Dictionary else J.g(B, "hw"))) else {}))
		L_GameGateRules.setHeat(gi, J.m_min_v([(B.get("heat") if B is Dictionary else J.g(B, "heat")), L_GameGateRules.heatMax(gi), (9.0 if (J.gi((B.get("hw") if B is Dictionary else J.g(B, "hw")), gi) == null) else J.gi((B.get("hw") if B is Dictionary else J.g(B, "hw")), gi))]))
		pass
	if (((not (duel_ is Array or duel_ is Dictionary or (duel_ and duel_ == duel_)) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "sweep"))) and J.eq(J.typeof_(J.fv(L_GameKits.sweepOk)), "function")) and J.t(L_GameKits.sweepOk(gi))):
		L_GameKits.sweep(gi)
		var _o2 = SWC
		var _t3 = J.n((_o2.get("n") if _o2 is Dictionary else J.g(_o2, "n")))
		if _o2 is Dictionary: _o2["n"] = _t3 + 1.0
		else: J.sk(_o2, "n", _t3 + 1.0)
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
			L_GameRuns.returnTown()
			return null
		var _o4 = SWC
		var _t5 = J.n((_o4.get("stop") if _o4 is Dictionary else J.g(_o4, "stop")))
		if _o4 is Dictionary: _o4["stop"] = _t5 + 1.0
		else: J.sk(_o4, "stop", _t5 + 1.0)
		var g = 0.0
		while true:
			var _c10 = J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")
			if _c10:
				var _t11 = J.n(g)
				g = _t11 + 1.0
				_c10 = (_t11 < 400.0)
			if not (_c10):
				break
			play(B)
			pass
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
			raisePhase(B)
			pass
		L_GameRuns.returnTown()
		return null
	if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "brew"))) and J.eq(J.typeof_(J.fv(L_GameBrew.prepSet)), "function")):
		var res = (J.gi(L_GameData.GATE_RES, gi) if J.t(J.gi(L_GameData.GATE_RES, gi)) else {})
		var _f12 = func(t = null):
			return J.lt(J.gi(res, t), 0.0)
		var w = J.gi(J.mc_filter(J.call_static("Object", "keys", [res]), _f12), 0.0)
		var o = (("oil_" + J.s(w)) if (w is Array or w is Dictionary or (w and w == w)) else null)
		if L_GameData.S is Dictionary: L_GameData.S["prep"] = ((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")) if J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep"))) else {})
		else: J.sk(L_GameData.S, "prep", ((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")) if J.t((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep"))) else {}))
		if ((o is Array or o is Dictionary or (o and o == o)) and J.gt(L_GameBrew.stashN(o), 0.0)):
			J.sk((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "oil", o)
			pass
		else:
			J.del((L_GameData.S.get("prep") if L_GameData.S is Dictionary else J.g(L_GameData.S, "prep")), "oil")
			pass
		pass
	L_GameRuns.startRun(gi)
	RUN = L_GameData.S.get("run")
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		if L_GameData.S is Dictionary: L_GameData.S["watches"] = 0.0
		else: J.sk(L_GameData.S, "watches", 0.0)
		L_GamePlayer.endDay()
		return null
	var run_ = {"gate": gi, "lvl": lvl, "diff": (J.n(lvl) - J.n(J.gi(L_GameData.SAFE, gi))), "heat": (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "heat")) else 0.0), "mod": (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "mod")) else null), "cleared": false, "died": false, "left": false, "rooms": 0.0, "turns": 0.0, "hpEnd": []}
	if (duel_ is Array or duel_ is Dictionary or (duel_ and duel_ == duel_)):
		if run_ is Dictionary: run_["rival"] = 1.0
		else: J.sk(run_, "rival", 1.0)
		pass
	var rl = null
	if RLOG != null and run_.get("rival"):
		rl = {"ngp": J.n(J.g(L_GameData.S, "ngp")), "day": J.g(L_GameData.S, "day"), "lvl": lvl, "army": J.length_(J.g(L_GameData.S, "army")), "rules": L_GameAsc.ascRules(), "w0": L_GamePlayer.T_("rivalWins"), "l0": L_GamePlayer.T_("rivalLosses"), "succ": J.t(L_GameAfter.succLive()), "step": J.g(L_GameRivalTrials.rv(), "step"), "gi": gi, "top": L_GamePhasesTown.topGate(), "rec": L_GameData.gateRec(gi), "unl": J.g(J.gi(L_GameData.RK, gi), "unlock")}
	var _acts := 0
	var _elite := 0
	var _at := 0
	var low_ := [1.0, 0]   # the lowest health of the room, and how many of the army were down at its end
	var guard_ = 0.0
	var _first13 = true
	while true:
		_first13 = false
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
			var _t14 = J.n(guard_)
			guard_ = _t14 + 1.0
			if ((_t14 + 1.0) > 400.0):
				L_GameRuns.flee()
				if run_ is Dictionary: run_["left"] = true
				else: J.sk(run_, "left", true)
				break
				pass
			var _f15 = func(e = null):
				return ((not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))) if J.t(((not J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else (e.get("boss") if e is Dictionary else J.g(e, "boss")))) else ((not J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) else (e.get("boss") if e is Dictionary else J.g(e, "boss"))))
			if J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f15):
				if run_ is Dictionary: run_["bossIn"] = 1.0
				else: J.sk(run_, "bossIn", 1.0)
				if run_ is Dictionary: run_["bossT"] = J.add(((run_.get("bossT") if run_ is Dictionary else J.g(run_, "bossT")) if J.t((run_.get("bossT") if run_ is Dictionary else J.g(run_, "bossT"))) else 0.0), 1.0)
				else: J.sk(run_, "bossT", J.add(((run_.get("bossT") if run_ is Dictionary else J.g(run_, "bossT")) if J.t((run_.get("bossT") if run_ is Dictionary else J.g(run_, "bossT"))) else 0.0), 1.0))
				pass
			if rl != null: rlogFoe(rl)
			if _acts == 0:
				_elite = 1 if J.iter(L_GameData.S.run.enemies).any(func(e): return J.t(e.get("elite"))) else 0
				_at = _presses
				TurnsBrain.landed = 0
				TurnsBrain.stopped = 0
			play(B)
			var _o16 = run_
			_acts += 1
			if L_GameData.S.get("run") is Dictionary: low_ = [minf(low_[0], snappedf(maxf(0.0, J.n(L_GameData.S.player.hp)) / J.n(L_GamePlayer.pMax()), 0.01)), L_GameData.S.army.filter(func(m): return not J.gt(m.hp, 0.0)).size()]
			var _t17 = J.n((_o16.get("turns") if _o16 is Dictionary else J.g(_o16, "turns")))
			if _o16 is Dictionary: _o16["turns"] = _t17 + 1.0
			else: J.sk(_o16, "turns", _t17 + 1.0)
			continue
			pass
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
			var _o18 = run_
			var _t19 = J.n((_o18.get("rooms") if _o18 is Dictionary else J.g(_o18, "rooms")))
			if _o18 is Dictionary: _o18["rooms"] = _t19 + 1.0
			else: J.sk(_o18, "rooms", _t19 + 1.0)
			if J.t(B.get("nights")) and not NLOG.is_empty():   # how long every room lasted: day, gate, level, difficulty, your actions, was it the boss's, health left, how many fell
				var R_: Dictionary = L_GameData.S.run
				NLOG.back().rooms.append([L_GameData.S.day, gi, lvl, J.n(run_.get("heat")), _acts, 1 if J.t(R_.get("cleared")) else 0,
					snappedf(J.n(L_GameData.S.player.hp) / J.n(L_GamePlayer.pMax()), 0.01), J.iter(R_.get("corpses")).size(), J.n(R_.get("room"))] + L_GameWake.seen + low_ + [_elite, _presses - _at, TurnsBrain.landed, TurnsBrain.stopped])
			_acts = 0
			low_ = [1.0, 0]
			J.mc_push((run_.get("hpEnd") if run_ is Dictionary else J.g(run_, "hpEnd")), J.div(J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp")), J.n(L_GamePlayer.pMax())))
			playEvent(B)
			raisePhase(B)
			if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")):
				if run_ is Dictionary: run_["cleared"] = true
				else: J.sk(run_, "cleared", true)
				L_GameRuns.returnTown()
				break
				pass
			var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var _f20 = func(m = null):
				return J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)
			var live = J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f20))
			if (J.ge(J.add((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) * J.n((L_GameData.DIFF.get("heal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "heal"))))), (J.n(L_GamePlayer.pMax()) * 0.5)) or (J.ge((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) * 0.3)) and J.ge(live, 2.0))):
				goOn(B)
				pass
			else:
				if run_ is Dictionary: run_["left"] = true
				else: J.sk(run_, "left", true)
				L_GameRuns.returnTown()
				break
				pass
			continue
			pass
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"):
			if run_ is Dictionary: run_["died"] = true
			else: J.sk(run_, "died", true)
			if J.t((B.get("heat") if B is Dictionary else J.g(B, "heat"))):
				J.si((B.get("hw") if B is Dictionary else J.g(B, "hw")), gi, J.m_max_v([0.0, (J.n((run_.get("heat") if run_ is Dictionary else J.g(run_, "heat"))) - 1.0)]))
				if B is Dictionary: B["hwDay"] = ((B.get("hwDay") if B is Dictionary else J.g(B, "hwDay")) if J.t((B.get("hwDay") if B is Dictionary else J.g(B, "hwDay"))) else {})
				else: J.sk(B, "hwDay", ((B.get("hwDay") if B is Dictionary else J.g(B, "hwDay")) if J.t((B.get("hwDay") if B is Dictionary else J.g(B, "hwDay"))) else {}))
				J.si((B.get("hwDay") if B is Dictionary else J.g(B, "hwDay")), gi, (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
				pass
			L_GameRuns.returnTown()
			break
			pass
		break
		pass
	J.mc_push(rec, run_)
	if rl != null:
		rl["won"] = J.n(L_GamePlayer.T_("rivalWins")) - J.n(rl.w0)
		rl["lost"] = J.n(L_GamePlayer.T_("rivalLosses")) - J.n(rl.l0)
		rl["died"] = J.t(run_.get("died")); rl["left"] = J.t(run_.get("left"))
		RLOG.append(rl)
	if not J.t((run_.get("rival") if run_ is Dictionary else J.g(run_, "rival"))):
		var k = ((run_.get("mod") if run_ is Dictionary else J.g(run_, "mod")) if J.t((run_.get("mod") if run_ is Dictionary else J.g(run_, "mod"))) else "-")
		var _t21 = (J.gi(CURC, k) if J.t(J.gi(CURC, k)) else {"n": 0.0, "c": 0.0})
		J.si(CURC, k, _t21)
		var c = _t21
		var _o22 = c
		var _t23 = J.n((_o22.get("n") if _o22 is Dictionary else J.g(_o22, "n")))
		if _o22 is Dictionary: _o22["n"] = _t23 + 1.0
		else: J.sk(_o22, "n", _t23 + 1.0)
		if J.t((run_.get("cleared") if run_ is Dictionary else J.g(run_, "cleared"))):
			var _o24 = c
			var _t25 = J.n((_o24.get("c") if _o24 is Dictionary else J.g(_o24, "c")))
			if _o24 is Dictionary: _o24["c"] = _t25 + 1.0
			else: J.sk(_o24, "c", _t25 + 1.0)
			pass
		pass

static func climb(B = null, from = null):
	if L_GameData.S is Dictionary: L_GameData.S["watches"] = J.m_max_v([1.0, (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))])
	else: J.sk(L_GameData.S, "watches", J.m_max_v([1.0, (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))]))
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
	else: J.sk(L_GameData.S, "mode", "town")
	if L_GameData.S is Dictionary: L_GameData.S["run"] = null
	else: J.sk(L_GameData.S, "run", null)
	L_GameRuns.startTower((from if (from is Array or from is Dictionary or (from and from == from)) else 1.0))
	var guard_ = 0.0
	while true:
		var _c5 = (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		if _c5:
			var _t6 = J.n(guard_)
			guard_ = _t6 + 1.0
			_c5 = (_t6 < 60000.0)
		if not (_c5):
			break
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
			play(B)
			pass
		else:
			if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
				playEvent(B)
				raisePhase(B)
				if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")):
					break
					pass
				L_GameRuns.descend()
				pass
			else:
				break
				pass
		pass
	return J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best")

static func tierProbe(B = null, seed_ = null, out = null):
	var T_ = (B.get("tiers") if B is Dictionary else J.g(B, "tiers"))
	var snap = J.call_static("JSON", "stringify", [L_GameData.S])
	var rand = J.g(J.builtin("Math"), "random")
	var lvl = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")
	var _xs1 = J.exc_save()
	for gi in J.iter((T_.get("gates") if T_ is Dictionary else J.g(T_, "gates"))):
		for h in J.iter(((T_.get("heats") if T_ is Dictionary else J.g(T_, "heats")) if J.t((T_.get("heats") if T_ is Dictionary else J.g(T_, "heats"))) else [1.0, 2.0, 3.0])):
			if (J.lt(lvl, J.g(J.gi(L_GameData.RK, gi), "unlock")) or (((T_.get("near") if T_ is Dictionary else J.g(T_, "near")) != null) and J.gt(J.m_abs((J.n(lvl) - J.n(L_GameData.tierRec(gi, h)))), (T_.get("near") if T_ is Dictionary else J.g(T_, "near"))))):
				continue
				pass
			L_GameData.S = J.call_static("JSON", "parse", [snap])
			J.sk(J.builtin("Math"), "random", mulberry32(J.add((((J.n(seed_) * 7919.0) + (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) * 31.0)) + (J.n(gi) * 5.0)), h)))
			if ((not J.eq(J.typeof_(L_GameData.ABBEY), "undefined")) and J.eq(gi, L_GameData.ABBEY)):
				var _o2 = L_GameAbbey.abbeyState()
				var _t3 = 1.0
				if _o2 is Dictionary: _o2["open"] = _t3
				else: J.sk(_o2, "open", _t3)
				pass
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = J.m_max_v([1.0, (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))])
			else: J.sk(L_GameData.S, "watches", J.m_max_v([1.0, (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))]))
			if J.t(L_GameGateRules.gateMod(gi)):
				continue
				pass
			if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
			else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
			J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr", (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr")) else {}))
			J.si(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), gi, 1.0)
			if L_GameData.S is Dictionary: L_GameData.S["heatMax"] = ((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax")) if J.t((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax"))) else {})
			else: J.sk(L_GameData.S, "heatMax", ((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax")) if J.t((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax"))) else {}))
			J.si((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax")), gi, (float(L_GameGateRules.HEAT.size()) if L_GameGateRules.HEAT is Array else J.length_(L_GameGateRules.HEAT)))
			if L_GameData.S is Dictionary: L_GameData.S["heat"] = ((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat")) if J.t((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat"))) else {})
			else: J.sk(L_GameData.S, "heat", ((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat")) if J.t((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat"))) else {}))
			J.si((L_GameData.S.get("heat") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heat")), gi, h)
			L_GameRuns.startRun(gi)
			if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
				continue
				pass
			var r = {"gate": gi, "heat": h, "lvl": lvl, "cleared": false}
			var guard_ = 0.0
			var _first4 = true
			while true:
				_first4 = false
				if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
					var _t5 = J.n(guard_)
					guard_ = _t5 + 1.0
					if ((_t5 + 1.0) > 400.0):
						break
						pass
					play(B)
					continue
					pass
				if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
					raisePhase(B)
					if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")):
						if r is Dictionary: r["cleared"] = true
						else: J.sk(r, "cleared", true)
						break
						pass
					var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
					var _f6 = func(m = null):
						return J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)
					var live = J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f6))
					if (J.ge(J.add((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) * J.n((L_GameData.DIFF.get("heal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "heal"))))), (J.n(L_GamePlayer.pMax()) * 0.5)) or (J.ge((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) * 0.3)) and J.ge(live, 2.0))):
						L_GameRuns.descend()
						pass
					else:
						break
						pass
					continue
					pass
				break
				pass
			J.mc_push(out, r)
			pass
		pass
	pass
	L_GameData.S = J.call_static("JSON", "parse", [snap])
	J.sk(J.builtin("Math"), "random", rand)
	J.exc_restore(_xs1)

static func fightSiege(B = null):
	if (J.eq(J.typeof_(J.fv(L_GamePhasesTown.siegeWallPick)), "function") and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege")):
		L_GamePhasesTown.siegeGuard(L_GamePhasesTown.guardDefault())
		var _f1 = func(x = null, y = null):
			return ((J.n((y.get("lvl") if y is Dictionary else J.g(y, "lvl"))) - J.n((x.get("lvl") if x is Dictionary else J.g(x, "lvl")))) if J.t((J.n((y.get("lvl") if y is Dictionary else J.g(y, "lvl"))) - J.n((x.get("lvl") if x is Dictionary else J.g(x, "lvl"))))) else (J.n((y.get("atk") if y is Dictionary else J.g(y, "atk"))) - J.n((x.get("atk") if x is Dictionary else J.g(x, "atk")))))
		var _f2 = func(m = null):
			return L_GamePhasesTown.siegeWallPick((m.get("uid") if m is Dictionary else J.g(m, "uid")))
		J.mc_forEach(J.mc_slice(J.mc_sort(L_GamePhasesTown.wallPool(), _f1), 0.0, L_GamePhasesTown.SIEGE_WALL), _f2)
		pass
	if (J.eq(J.typeof_(J.fv(L_GameSiege2.siegeRoadPick)), "function") and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege")):
		L_GameSiege2.siegeRoadPick(((B.get("siege") if B is Dictionary else J.g(B, "siege")) if J.t((B.get("siege") if B is Dictionary else J.g(B, "siege"))) else ("grave" if (J.ge(L_GamePhasesTown.bl("ossuary"), 3.0) or J.lt(L_GameSiege2.siegeTier(), 2.0)) else "river")))
		pass
	if not J.t(L_GamePhasesTown.beginSiege()):
		return null
	var guard_ = 0.0
	var st = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tier") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tier")) else 1.0)
	var w0 = L_GamePlayer.T_("siegeWins")
	var at := [L_GameData.S.day, L_GameData.S.player.lvl, L_GameData.S.army.size(), st]
	var pg = (not not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "purge")))
	while true:
		var _t4 = J.n(guard_)
		guard_ = _t4 + 1.0
		if not ((_t4 < 2000.0)):
			break
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
			play(B)
			continue
			pass
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
			raisePhase(B)
			L_GameRuns.returnTown()
			break
			pass
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"):
			L_GameRuns.returnTown()
			break
			pass
		break
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		L_GameRuns.returnTown()
		pass
	var _t5 = (J.gi((STC.get("t") if STC is Dictionary else J.g(STC, "t")), st) if J.t(J.gi((STC.get("t") if STC is Dictionary else J.g(STC, "t")), st)) else {"n": 0.0, "w": 0.0})
	J.si((STC.get("t") if STC is Dictionary else J.g(STC, "t")), st, _t5)
	var z = _t5
	var _o6 = z
	var _t7 = J.n((_o6.get("n") if _o6 is Dictionary else J.g(_o6, "n")))
	if _o6 is Dictionary: _o6["n"] = _t7 + 1.0
	else: J.sk(_o6, "n", _t7 + 1.0)
	if J.t(B.get("nights")) and not NLOG.is_empty(): NLOG.back().sieges.append(at + [1 if J.gt(L_GamePlayer.T_("siegeWins"), w0) else 0])
	if J.gt(L_GamePlayer.T_("siegeWins"), w0):
		var _o8 = z
		var _t9 = J.n((_o8.get("w") if _o8 is Dictionary else J.g(_o8, "w")))
		if _o8 is Dictionary: _o8["w"] = _t9 + 1.0
		else: J.sk(_o8, "w", _t9 + 1.0)
		pass
	if (pg is Array or pg is Dictionary or (pg and pg == pg)):
		var _o10 = STC
		var _t11 = J.n((_o10.get("pn") if _o10 is Dictionary else J.g(_o10, "pn")))
		if _o10 is Dictionary: _o10["pn"] = _t11 + 1.0
		else: J.sk(_o10, "pn", _t11 + 1.0)
		if J.gt(L_GamePlayer.T_("siegeWins"), w0):
			var _o12 = STC
			var _t13 = J.n((_o12.get("pw") if _o12 is Dictionary else J.g(_o12, "pw")))
			if _o12 is Dictionary: _o12["pw"] = _t13 + 1.0
			else: J.sk(_o12, "pw", _t13 + 1.0)
			pass
		pass

static func playTrial(B = null, out = null):
	var p = L_GameRivalTrials.trialPlan()
	var lvl = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")
	if not J.t(L_GameRivalTrials.startTrial()):
		return null
	var guard_ = 0.0
	while true:
		var _c5 = (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		if _c5:
			var _t6 = J.n(guard_)
			guard_ = _t6 + 1.0
			_c5 = (_t6 < 1000.0)
		if not (_c5):
			break
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
			play(B)
			pass
		else:
			if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
				if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")):
					break
					pass
				L_GameRuns.descend()
				pass
			else:
				break
				pass
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var x = {"di": (p.get("di") if p is Dictionary else J.g(p, "di")), "t": (p.get("tier") if p is Dictionary else J.g(p, "tier")), "lvl": lvl, "done": (not not ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")))))}
	if J.t((x.get("done") if x is Dictionary else J.g(x, "done"))):
		if x is Dictionary: x["s"] = J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "s")
		else: J.sk(x, "s", J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "s"))
		if x is Dictionary: x["tt"] = J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "turns")
		else: J.sk(x, "tt", J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "turns"))
		if x is Dictionary: x["downs"] = J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "downs")
		else: J.sk(x, "downs", J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "downs"))
		if x is Dictionary: x["par"] = L_GameRivalTrials.TRIAL_PAR
		else: J.sk(x, "par", L_GameRivalTrials.TRIAL_PAR)
		if x is Dictionary: x["hearts"] = (J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "h") if J.t(J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "h")) else 0.0)
		else: J.sk(x, "hearts", (J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "h") if J.t(J.g((r.get("trialRes") if r is Dictionary else J.g(r, "trialRes")), "h")) else 0.0))
		pass
	J.mc_push(out, x)
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		L_GameRuns.returnTown()
		pass

static func playWeek(B = null):
	if B is Dictionary: B["rbOn"] = true
	else: J.sk(B, "rbOn", true)
	town(B)
	if not J.t(L_GameRift.startWeek()):
		if B is Dictionary: B["rbOn"] = false
		else: J.sk(B, "rbOn", false)
		return null
	var guard_ = 0.0
	while true:
		var _c5 = (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		if _c5:
			var _t6 = J.n(guard_)
			guard_ = _t6 + 1.0
			_c5 = (_t6 < 6000.0)
		if not (_c5):
			break
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
			play(B)
			continue
			pass
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
			raisePhase(B)
			var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var _f7 = func(m = null):
				return J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)
			var live = J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f7))
			if (J.ge((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) * 0.45)) and J.ge(live, 2.0)):
				L_GameRuns.descend()
				pass
			else:
				break
				pass
			continue
			pass
		break
		pass
	L_GameRuns.returnTown()
	if B is Dictionary: B["rbOn"] = false
	else: J.sk(B, "rbOn", false)

# The full bot climbs the Tower once every TW_WEEK days from its highest start, as a player would: one band of TW_BAND
# floors at most (the next start), coming down sooner when the hero is under 45% HP or fewer than two minions stand ("off":["twweek"] skips it). Before the depth round it only
# climbed once, after its days, so the Tower's floors, wardens' pages and hearts, the Tower band and the abbey's deep
# key never reached it in the 100 days.
static func playTowerWeek(B = null):
	var st = L_GameData.towerStarts()
	L_GameRuns.startTower(st[st.size() - 1])
	if not J.eq(L_GameData.S.get("mode"), "battle"):
		return null
	B["twN"] = J.n(B.get("twN", 0.0)) + 1.0
	var guard_ = 0
	while not J.eq(L_GameData.S.get("mode"), "town") and guard_ < 6000:
		guard_ += 1
		var md = L_GameData.S.get("mode")
		if J.eq(md, "battle"):
			play(B)
			continue
		if J.eq(md, "raise"):
			playEvent(B)
			raisePhase(B)
			var P_ = L_GameData.S.get("player")
			var live = 0
			for m in L_GameData.S.get("army"):
				if J.gt(m.get("hp"), 0.0): live += 1
			if J.ge(P_.get("hp"), J.n(L_GamePlayer.pMax()) * 0.45) and live >= 2 and J.lt(J.g(L_GameData.S.get("run"), "tw"), J.n(st[st.size() - 1]) + TW_BAND - 1.0):
				L_GameRuns.descend()
			else:
				break
			continue
		break
	if not J.eq(L_GameData.S.get("mode"), "town"):
		L_GameRuns.returnTown()

static func playArc(B = null):
	if (not J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) or (not J.eq(J.typeof_(J.fv(L_GameRivalArc.rgReady)), "function"))):
		return null
	var go = (L_GameRivalArc.startRivalGate() if J.t(L_GameRivalArc.rgReady()) else (L_GameRivalArc.startReckoning() if J.t(L_GameRivalArc.reckReady()) else false))
	if not (go is Array or go is Dictionary or (go and go == go)):
		return null
	var rk = (not not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "rk")))
	var guard_ = 0.0
	while true:
		var _c5 = (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		if _c5:
			var _t6 = J.n(guard_)
			guard_ = _t6 + 1.0
			_c5 = (_t6 < 2000.0)
		if not (_c5):
			break
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
			play(B)
			continue
			pass
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
			raisePhase(B)
			if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")):
				L_GameRuns.returnTown()
				break
				pass
			var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
			var _f7 = func(m = null):
				return J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)
			var live = J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f7))
			if (J.ge(J.add((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) * J.n((L_GameData.DIFF.get("heal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "heal"))))), (J.n(L_GamePlayer.pMax()) * 0.5)) or (J.ge((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), (J.n(L_GamePlayer.pMax()) * 0.3)) and J.ge(live, 2.0))):
				L_GameRuns.descend()
				pass
			else:
				L_GameRuns.returnTown()
				break
				pass
			continue
			pass
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"):
			L_GameRuns.returnTown()
			break
			pass
		break
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		L_GameRuns.returnTown()
		pass
	if ((rk is Array or rk is Dictionary or (rk and rk == rk)) and J.t(J.g(L_GameRivalArc.arc(), "pick"))):
		L_GameRivalArc.arcEnd(("spare" if J.eq((B.get("rival") if B is Dictionary else J.g(B, "rival")), "spare") else "end"))
		pass

static func simBot(seed_ = null, B = null, days = null):
	if (not J.eq(J.typeof_(L_GameMap.MAP_ON), "undefined")):
		L_GameMap.MAP_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "map")))
		pass
	if (not J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined")):
		L_GameVillages.VIL_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "villages")))
		pass
	if (not J.eq(J.typeof_(L_GamePhyl.PHYL_ON), "undefined")):
		L_GamePhyl.PHYL_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "phyl")))
		pass
	if (not J.eq(J.typeof_(L_GameWorkshop.CONS_ON), "undefined")):
		L_GameWorkshop.CONS_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "constructs")))
		pass
	if (not J.eq(J.typeof_(L_GameLines.LINES_ON), "undefined")):
		L_GameLines.LINES_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "lines")))
		pass
	if (not J.eq(J.typeof_(L_GameGarden.GARDEN_ON), "undefined")):
		L_GameGarden.GARDEN_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "garden")))
		pass
	if (not J.eq(J.typeof_(L_GameAppr.APPR_ON), "undefined")):
		L_GameAppr.APPR_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "appr")))
		pass
	if (not J.eq(J.typeof_(L_GameWx.WX_ON), "undefined")):
		L_GameWx.WX_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "weather")))
		pass
	if (not J.eq(J.typeof_(L_GameSpirit.SPIRIT_ON), "undefined")):
		L_GameSpirit.SPIRIT_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "spirits")))
		pass
	if (not J.eq(J.typeof_(L_GamePit.PIT_ON), "undefined")):
		L_GamePit.PIT_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "pit")))
		pass
	if (not J.eq(J.typeof_(L_GameScars.SCAR_ON), "undefined")):
		L_GameScars.SCAR_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "scars")))
		pass
	if (not J.eq(J.typeof_(L_GameCrypt.CRYPT_ON), "undefined")):
		L_GameCrypt.CRYPT_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "crypt")))
		pass
	if (not J.eq(J.typeof_(L_GameResearch.RESEARCH_ON), "undefined")):
		L_GameResearch.RESEARCH_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "research")))
		pass
	if (not J.eq(J.typeof_(L_GameBoard.INQ_ON), "undefined")):
		L_GameBoard.INQ_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "inq")))
		pass
	if (not J.eq(J.typeof_(L_GamePurse.PURSE_ON), "undefined")):
		L_GamePurse.PURSE_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "purse")))
		pass
	if (not J.eq(J.typeof_(L_GameSpokes.SPOKES_ON), "undefined")):
		L_GameSpokes.SPOKES_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "spokes")))
		pass
	if (not J.eq(J.typeof_(L_GameStory.STORY_ON), "undefined")):
		L_GameStory.STORY_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "story")))
		pass
	if (not J.eq(J.typeof_(L_GameAfter.SUCC_ON), "undefined")):
		L_GameAfter.SUCC_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "succ")))
		pass
	if (not J.eq(J.typeof_(L_GamePantheon.GODS_REACH_ON), "undefined")):
		L_GamePantheon.GODS_REACH_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "gods2")))
		pass
	if (not J.eq(J.typeof_(L_GameMarks.MARKS_ON), "undefined")):
		L_GameMarks.MARKS_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "marks")))
		pass
	if (not J.eq(J.typeof_(L_GameDeep.DEEP_ON), "undefined")):
		L_GameDeep.DEEP_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "deep")))
		pass
	if (not J.eq(J.typeof_(L_GameDead.DEAD_ON), "undefined")):
		L_GameDead.DEAD_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "dead")))
		pass
	if (not J.eq(J.typeof_(L_GameCuts.CUTS_ON), "undefined")):
		L_GameCuts.CUTS_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "cuts")))
		pass
	L_GameWake.ON = not J.t(J.g(B.get("off"), "wake"))
	L_GamePack.GIFTS = not J.t(J.g(B.get("off"), "gifts"))
	if (not J.eq(J.typeof_(L_GameData.PACE_ON), "undefined")):
		L_GameData.PACE_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "pace")))
		pass
	if (not J.eq(J.typeof_(L_GameFights.PGATE_ON), "undefined")):
		L_GameFights.PGATE_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "pgate")))
		L_GameFights.RANKS_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "ranks")))
		pass
	J.sk(J.builtin("Math"), "random", mulberry32(seed_))
	if J.t((B.get("cont") if B is Dictionary else J.g(B, "cont"))):
		if B is Dictionary: B["cont"] = false
		else: J.sk(B, "cont", false)
		pass
	else:
		L_GamePlayer.newGame()
		pass
	var nl := {"nights": [], "book": {}, "days": [], "runs": [], "sieges": [], "rooms": []}
	if J.t(B.get("nights")):
		if not J.eq(B.nights, "none"):
			L_GameNights.fix(L_GameData.S)
			if not J.t(B.get("rush")): L_GamePacing.begin(L_GameData.S)   # as the title's new game: one thing opens a dawn
		NLOG.append(nl)
	if (J.gt((B.get("ngp") if B is Dictionary else J.g(B, "ngp")), 0.0) and J.eq(J.typeof_(J.fv(L_GameAsc.ascBegin)), "function")):
		if L_GameData.S is Dictionary: L_GameData.S["ngp"] = (B.get("ngp") if B is Dictionary else J.g(B, "ngp"))
		else: J.sk(L_GameData.S, "ngp", (B.get("ngp") if B is Dictionary else J.g(B, "ngp")))
		var _f1 = func(k = null):
			return J.gi(L_GameAsc.ASC_RULES, k)
		if L_GameData.S is Dictionary: L_GameData.S["asc"] = {"rules": J.mc_filter(((B.get("asc") if B is Dictionary else J.g(B, "asc")) if J.t((B.get("asc") if B is Dictionary else J.g(B, "asc"))) else []), _f1), "kp": 0.0}
		else: J.sk(L_GameData.S, "asc", {"rules": J.mc_filter(((B.get("asc") if B is Dictionary else J.g(B, "asc")) if J.t((B.get("asc") if B is Dictionary else J.g(B, "asc"))) else []), _f1), "kp": 0.0})
		if L_GameData.S is Dictionary: L_GameData.S["pacts"] = L_GameProgression.cleanPacts(((B.get("pacts") if B is Dictionary else J.g(B, "pacts")) if J.t((B.get("pacts") if B is Dictionary else J.g(B, "pacts"))) else []))
		else: J.sk(L_GameData.S, "pacts", L_GameProgression.cleanPacts(((B.get("pacts") if B is Dictionary else J.g(B, "pacts")) if J.t((B.get("pacts") if B is Dictionary else J.g(B, "pacts"))) else [])))
		if L_GameData.S is Dictionary: L_GameData.S["watches"] = (J.n(L_GameData.WATCHES) - J.n(L_GameProgression.pactWatch()))
		else: J.sk(L_GameData.S, "watches", (J.n(L_GameData.WATCHES) - J.n(L_GameProgression.pactWatch())))
		L_GameAsc.ascBegin()
		pass
	if B is Dictionary: B["lastDay"] = days
	else: J.sk(B, "lastDay", days)
	if B is Dictionary: B["statI"] = 0.0
	else: J.sk(B, "statI", 0.0)
	if B is Dictionary: B["hw"] = {}
	else: J.sk(B, "hw", {})
	if B is Dictionary: B["hwDay"] = {}
	else: J.sk(B, "hwDay", {})
	if (not J.eq(J.typeof_(L_GameBossKits.BOSS_KITS_ON), "undefined")):
		L_GameBossKits.BOSS_KITS_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "bosskits")))
		pass
	if (not J.eq(J.typeof_(L_GameSiege2.STIERS_ON), "undefined")):
		L_GameSiege2.STIERS_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "siegetiers")))
		pass
	if (not J.eq(J.typeof_(L_GameCollection.INSC_ON), "undefined")):
		L_GameCollection.INSC_ON = (not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "insc")))
		pass
	if (J.t((B.get("custom") if B is Dictionary else J.g(B, "custom"))) and J.eq(J.typeof_(J.fv(L_GameModes.custClamp)), "function")):
		if L_GameData.S is Dictionary: L_GameData.S["custom"] = L_GameModes.custClamp((B.get("custom") if B is Dictionary else J.g(B, "custom")))
		else: J.sk(L_GameData.S, "custom", L_GameModes.custClamp((B.get("custom") if B is Dictionary else J.g(B, "custom"))))
		pass
	if J.t((B.get("iron") if B is Dictionary else J.g(B, "iron"))):
		if L_GameData.S is Dictionary: L_GameData.S["iron"] = true
		else: J.sk(L_GameData.S, "iron", true)
		if L_GameData.S is Dictionary: L_GameData.S["ironDeaths"] = 0.0
		else: J.sk(L_GameData.S, "ironDeaths", 0.0)
		pass
	var abbeyDay = null
	if HFC is Dictionary: HFC["n"] = 0.0
	else: J.sk(HFC, "n", 0.0)
	if HFC is Dictionary: HFC["g"] = 0.0
	else: J.sk(HFC, "g", 0.0)
	if TW2C is Dictionary: TW2C["n"] = 0.0
	else: J.sk(TW2C, "n", 0.0)
	if TW2C is Dictionary: TW2C["spec"] = 0.0
	else: J.sk(TW2C, "spec", 0.0)
	if TW2C is Dictionary: TW2C["emb"] = 0.0
	else: J.sk(TW2C, "emb", 0.0)
	if TW2C is Dictionary: TW2C["omen"] = 0.0
	else: J.sk(TW2C, "omen", 0.0)
	if TW2C is Dictionary: TW2C["ord"] = 0.0
	else: J.sk(TW2C, "ord", 0.0)
	if BRC is Dictionary: BRC["n"] = 0.0
	else: J.sk(BRC, "n", 0.0)
	if BRC is Dictionary: BRC["g"] = 0.0
	else: J.sk(BRC, "g", 0.0)
	if BRC is Dictionary: BRC["comm"] = 0.0
	else: J.sk(BRC, "comm", 0.0)
	if BRC is Dictionary: BRC["commG"] = 0.0
	else: J.sk(BRC, "commG", 0.0)
	if BRC is Dictionary: BRC["bm"] = 0.0
	else: J.sk(BRC, "bm", 0.0)
	var rec = []
	var lvAt = {}
	var firstClear = {}
	var loreAt = {}
	var tiers = []
	var trials = []
	var goldAt = {}
	var gl = {"earn": 0.0, "spend": 0.0, "S": null}
	var _f2 = func():
		if J.eq((gl.get("S") if gl is Dictionary else J.g(gl, "S")), L_GameData.S):
			return null
		if gl is Dictionary: gl["S"] = L_GameData.S
		else: J.sk(gl, "S", L_GameData.S)
		var v = [null]
		v[0] = (J.g(L_GameData.S, "gold") if J.t(J.g(L_GameData.S, "gold")) else 0.0)
		var _f3 = func():
			return v[0]
		var _f4 = func(x = null):
			if GSRC != null: gsrcNote(J.n(x) - J.n(v[0]))
			if J.gt(x, v[0]):
				var _o5 = gl
				var _t6 = J.add((_o5.get("earn") if _o5 is Dictionary else J.g(_o5, "earn")), (J.n(x) - J.n(v[0])))
				if _o5 is Dictionary: _o5["earn"] = _t6
				else: J.sk(_o5, "earn", _t6)
				pass
			else:
				var _o7 = gl
				var _t8 = J.add((_o7.get("spend") if _o7 is Dictionary else J.g(_o7, "spend")), (J.n(v[0]) - J.n(x)))
				if _o7 is Dictionary: _o7["spend"] = _t8
				else: J.sk(_o7, "spend", _t8)
				pass
			v[0] = x
		J.call_static("Object", "defineProperty", [L_GameData.S, "gold", {"enumerable": true, "configurable": true, "get": _f3, "set": _f4}])
	var goldWatch = _f2
	while J.le((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), days):
		if not J.t(B.get("nights")): J.fcall(goldWatch, [])   # dawn() writes the purse directly
		if ((J.gt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 70.0) and (not J.eq((B.get("thD") if B is Dictionary else J.g(B, "thD")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))) and J.t(J.fcall(L_GameRivalTrials.rivalOpen, []))):
			if B is Dictionary: B["thD"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			else: J.sk(B, "thD", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
			if B is Dictionary: B["thN"] = J.add(((B.get("thN") if B is Dictionary else J.g(B, "thN")) if J.t((B.get("thN") if B is Dictionary else J.g(B, "thN"))) else 0.0), 1.0)
			else: J.sk(B, "thN", J.add(((B.get("thN") if B is Dictionary else J.g(B, "thN")) if J.t((B.get("thN") if B is Dictionary else J.g(B, "thN"))) else 0.0), 1.0))
			pass
		if ((J.t((B.get("tiers") if B is Dictionary else J.g(B, "tiers"))) and J.eq((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), L_GameData.WATCHES)) and J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (J.g((B.get("tiers") if B is Dictionary else J.g(B, "tiers")), "every") if J.t(J.g((B.get("tiers") if B is Dictionary else J.g(B, "tiers")), "every")) else 2.0)), 0.0)):
			var m = (L_GameMap.MAP_ON if J.t((not J.eq(J.typeof_(L_GameMap.MAP_ON), "undefined"))) else (not J.eq(J.typeof_(L_GameMap.MAP_ON), "undefined")))
			if (m is Array or m is Dictionary or (m and m == m)):
				L_GameMap.MAP_ON = false
				pass
			tierProbe(B, seed_, tiers)
			if (m is Array or m is Dictionary or (m and m == m)):
				L_GameMap.MAP_ON = true
				pass
			pass
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"):
			fightSiege(B)
			pass
		town(B)
		var d = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		if (((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "trials"))) and J.eq(J.typeof_(J.fv(L_GameRivalTrials.trialReady)), "function")) and J.t(L_GameRivalTrials.trialReady())) and not J.t(L_GameRivalTrials.trialBestWeek())) and J.lt((J.g((B.get("trw") if B is Dictionary else J.g(B, "trw")), "n") if (J.t((B.get("trw") if B is Dictionary else J.g(B, "trw"))) and J.eq(J.g((B.get("trw") if B is Dictionary else J.g(B, "trw")), "w"), L_GameRivalTrials.trialWeek())) else 0.0), 3.0)):
			if B is Dictionary: B["trw"] = ((B.get("trw") if B is Dictionary else J.g(B, "trw")) if (J.t((B.get("trw") if B is Dictionary else J.g(B, "trw"))) and J.eq(J.g((B.get("trw") if B is Dictionary else J.g(B, "trw")), "w"), L_GameRivalTrials.trialWeek())) else {"w": L_GameRivalTrials.trialWeek(), "n": 0.0})
			else: J.sk(B, "trw", ((B.get("trw") if B is Dictionary else J.g(B, "trw")) if (J.t((B.get("trw") if B is Dictionary else J.g(B, "trw"))) and J.eq(J.g((B.get("trw") if B is Dictionary else J.g(B, "trw")), "w"), L_GameRivalTrials.trialWeek())) else {"w": L_GameRivalTrials.trialWeek(), "n": 0.0}))
			var _o9 = (B.get("trw") if B is Dictionary else J.g(B, "trw"))
			var _t10 = J.n((_o9.get("n") if _o9 is Dictionary else J.g(_o9, "n")))
			if _o9 is Dictionary: _o9["n"] = _t10 + 1.0
			else: J.sk(_o9, "n", _t10 + 1.0)
			playTrial(B, trials)
			town(B)
			pass
		if ((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "weekly"))) and J.eq(J.typeof_(J.fv(L_GameRift.weekReady)), "function")) and J.t(L_GameRift.weekReady())) and J.lt((J.g((B.get("wkw") if B is Dictionary else J.g(B, "wkw")), "n") if (J.t((B.get("wkw") if B is Dictionary else J.g(B, "wkw"))) and J.eq(J.g((B.get("wkw") if B is Dictionary else J.g(B, "wkw")), "w"), L_GameRift.weekNo())) else 0.0), 2.0)):
			if B is Dictionary: B["wkw"] = ((B.get("wkw") if B is Dictionary else J.g(B, "wkw")) if (J.t((B.get("wkw") if B is Dictionary else J.g(B, "wkw"))) and J.eq(J.g((B.get("wkw") if B is Dictionary else J.g(B, "wkw")), "w"), L_GameRift.weekNo())) else {"w": L_GameRift.weekNo(), "n": 0.0})
			else: J.sk(B, "wkw", ((B.get("wkw") if B is Dictionary else J.g(B, "wkw")) if (J.t((B.get("wkw") if B is Dictionary else J.g(B, "wkw"))) and J.eq(J.g((B.get("wkw") if B is Dictionary else J.g(B, "wkw")), "w"), L_GameRift.weekNo())) else {"w": L_GameRift.weekNo(), "n": 0.0}))
			var _o11 = (B.get("wkw") if B is Dictionary else J.g(B, "wkw"))
			var _t12 = J.n((_o11.get("n") if _o11 is Dictionary else J.g(_o11, "n")))
			if _o11 is Dictionary: _o11["n"] = _t12 + 1.0
			else: J.sk(_o11, "n", _t12 + 1.0)
			playWeek(B)
			town(B)
			pass
		if J.t(B.get("full")) and not J.t(J.g(B.get("off"), "twweek")) and J.eq(J.mod(J.n(L_GameData.S.get("day")), TW_WEEK), 0.0) and J.gt(L_GameData.S.get("watches"), 0.0) and J.t(L_GamePhasesTown.towerOpen()):
			playTowerWeek(B)
			town(B)
		if (J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0)):
			playArc(B)
			if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"):
				fightSiege(B)
				pass
			town(B)
			pass
		if J.t(B.get("nights")):
			var was := [float(J.n(L_GameData.S.gold)), allXp(), float(J.n(L_GameData.S.player.lvl)), float(rec.size())]
			if not playNight(B, nl):
				playRun(B, rec)
				if rec.size() > was[3]: nl.runs.append({"day": d, "gate": rec.back().gate, "lvl": was[2], "bank": float(J.n(J.g(RUN, "goldTot"))) if J.t(J.g(RUN, "goldTot")) else 0.0, "gear": J.iter(J.g(RUN, "spoils")).size(), "got": float(J.n(J.g(RUN, "gained"))) / float(J.n(L_GameData.need__f(was[2]))), "won": 1 if rec.back().cleared else 0, "died": 1 if rec.back().died else 0, "turns": rec.back().turns,
					"gold": float(J.n(L_GameData.S.gold)) - was[0], "xp": (allXp() - was[1]) / float(J.n(L_GameData.need__f(was[2])))})
			if not J.eq(L_GameData.S.day, d): nl.days.append([d, L_GameData.S.player.lvl, L_GameData.S.gold, (L_GameData.S.kept.size() if L_GameData.S.get("kept") is Dictionary else 0), L_GameLastPage.count(), L_GameData.S.army.size(), J.n(J.g(L_GameData.S.get("tower"), "best")), J.n(L_GameData.S.get("pages"))])
		else:
			playRun(B, rec)
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"):
			fightSiege(B)
			pass
		var last = J.gi(rec, ((float(rec.size()) if rec is Array else J.length_(rec)) - 1.0))
		if (((last is Array or last is Dictionary or (last and last == last)) and J.t((last.get("cleared") if last is Dictionary else J.g(last, "cleared")))) and (J.gi(firstClear, (last.get("gate") if last is Dictionary else J.g(last, "gate"))) == null)):
			J.si(firstClear, (last.get("gate") if last is Dictionary else J.g(last, "gate")), d)
			pass
		if (J.t((B.get("saveAt") if B is Dictionary else J.g(B, "saveAt"))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
			var _t13 = (J.g(J.builtin("globalThis"), "BOT_SAVES") if J.t(J.g(J.builtin("globalThis"), "BOT_SAVES")) else {})
			J.sk(J.builtin("globalThis"), "BOT_SAVES", _t13)
			var W = _t13
			for t in J.iter((B.get("saveAt") if B is Dictionary else J.g(B, "saveAt"))):
				if (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), t) and not J.t(J.gi(W, t))):
					J.si(W, t, J.call_static("JSON", "stringify", [L_GamePlayer.snapshot()]))
					pass
				pass
			pass
		if (((abbeyDay == null) and J.t((L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey")))) and J.t(J.g((L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey")), "open"))):
			abbeyDay = d
			pass
		if (((not J.eq((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), d)) and J.eq(J.typeof_(J.fv(L_GamePantheon.faithRank)), "function")) and J.t(L_GamePantheon.faithOf())):
			var k_1 = L_GamePantheon.faithRank()
			if B is Dictionary: B["fr"] = ((B.get("fr") if B is Dictionary else J.g(B, "fr")) if J.t((B.get("fr") if B is Dictionary else J.g(B, "fr"))) else {})
			else: J.sk(B, "fr", ((B.get("fr") if B is Dictionary else J.g(B, "fr")) if J.t((B.get("fr") if B is Dictionary else J.g(B, "fr"))) else {}))
			var i = 1.0
			var _first14 = true
			while true:
				if not _first14:
					i = J.n(i) + 1.0
					pass
				_first14 = false
				if not (J.le(i, k_1)):
					break
				if (J.gi((B.get("fr") if B is Dictionary else J.g(B, "fr")), i) == null):
					J.si((B.get("fr") if B is Dictionary else J.g(B, "fr")), i, d)
					pass
				pass
			pass
		if (not J.eq((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), d)):
			if J.eq(J.typeof_(J.fv(L_GameFaithStory.loreCheck)), "function"):
				L_GameFaithStory.loreCheck()
				pass
			J.si(lvAt, d, J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"))
			if ((J.eq(J.typeof_(J.fv(L_GameSiege2.stierRaw)), "function") and J.t(J.fcall(L_GamePhasesTown.siegeOpen, []))) and ((d is float and d == 60.0) or (d is float and d == 100.0))):
				J.mc_push(J.gi(STC, ("d" + J.s(d))), L_GameSiege2.stierRaw())
				pass
			J.si(goldAt, d, [J.g(L_GameData.S, "gold"), (gl.get("earn") if gl is Dictionary else J.g(gl, "earn")), (gl.get("spend") if gl is Dictionary else J.g(gl, "spend"))])
			J.si(loreAt, d, [J.length_(J.call_static("Object", "keys", [((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story")) if J.t((L_GameData.S.get("story") if L_GameData.S is Dictionary else J.g(L_GameData.S, "story"))) else {})])), ((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")) if J.t((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages"))) else 0.0)])
			pass
		pass
	town(B)
	if B is Dictionary: B["unlk"] = J.call_static("Object", "assign", [{}, ((L_GameData.S.get("unlk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unlk")) if J.t((L_GameData.S.get("unlk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unlk"))) else {})])
	else: J.sk(B, "unlk", J.call_static("Object", "assign", [{}, ((L_GameData.S.get("unlk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unlk")) if J.t((L_GameData.S.get("unlk") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unlk"))) else {})]))
	if B is Dictionary: B["fs2"] = (1.0 if (J.eq(J.typeof_(J.fv(L_GamePhyl.formSt)), "function") and J.ge(L_GamePhyl.formSt(), 2.0)) else 0.0)
	else: J.sk(B, "fs2", (1.0 if (J.eq(J.typeof_(J.fv(L_GamePhyl.formSt)), "function") and J.ge(L_GamePhyl.formSt(), 2.0)) else 0.0))
	if B is Dictionary: B["ab100"] = (1.0 if (abbeyDay != null) else 0.0)
	else: J.sk(B, "ab100", (1.0 if (abbeyDay != null) else 0.0))
	if (not J.eq(J.typeof_(L_GameMap.MAP_ON), "undefined")):
		L_GameMap.MAP_ON = false
		pass
	var tower = (climb(B) if J.t((L_GamePhasesTown.towerOpen() if J.eq(J.typeof_(J.fv(L_GamePhasesTown.towerOpen)), "function") else J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), (L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock"))))) else 0.0)
	var abbeyEnd = false
	var abbeyProbe = false
	if J.eq(J.typeof_(J.fv(L_GameAbbey.abbeyCheck)), "function"):
		L_GameAbbey.abbeyCheck()
		var _t15 = (not not (J.t((L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey"))) and J.t(J.g((L_GameData.S.get("abbey") if L_GameData.S is Dictionary else J.g(L_GameData.S, "abbey")), "open"))))
		abbeyEnd = ((abbeyDay == null) if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else _t15)
		if (abbeyEnd is Array or abbeyEnd is Dictionary or (abbeyEnd and abbeyEnd == abbeyEnd)):
			abbeyDay = J.add(days, 1.0)
			pass
		if (not J.t(L_GameAbbey.abbeyOpen()) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "abbeyprobe"))):
			var _o16 = L_GameAbbey.abbeyState()
			var _t17 = 1.0
			if _o16 is Dictionary: _o16["open"] = _t17
			else: J.sk(_o16, "open", _t17)
			abbeyProbe = true
			pass
		if J.t(L_GameAbbey.abbeyOpen()):
			if B is Dictionary: B["force"] = L_GameData.ABBEY
			else: J.sk(B, "force", L_GameData.ABBEY)
			var i_1 = 0.0
			var _first18 = true
			while true:
				if not _first18:
					i_1 = J.n(i_1) + 1.0
					pass
				_first18 = false
				if not ((J.lt(i_1, 8.0) and not ((J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr")) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), L_GameData.ABBEY))) and J.ge(i_1, 4.0)))):
					break
				if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
				else: J.sk(L_GameData.S, "mode", "town")
				if L_GameData.S is Dictionary: L_GameData.S["run"] = null
				else: J.sk(L_GameData.S, "run", null)
				if L_GameData.S is Dictionary: L_GameData.S["watches"] = L_GameData.WATCHES
				else: J.sk(L_GameData.S, "watches", L_GameData.WATCHES)
				town(B)
				playRun(B, rec)
				if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
					L_GameRuns.returnTown()
					pass
				pass
			J.del(B, "force")
			pass
		pass
	var riftDeaths = 0.0
	if B is Dictionary: B["rbOn"] = true
	else: J.sk(B, "rbOn", true)
	if ((J.eq(J.typeof_(J.fv(L_GameSkillsMarket.riftOpen)), "function") and J.t(L_GameSkillsMarket.riftOpen())) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "rift"))):
		var i_2 = 0.0
		var _first19 = true
		while true:
			if not _first19:
				i_2 = J.n(i_2) + 1.0
				pass
			_first19 = false
			if not ((J.lt(i_2, 120.0) and J.lt(riftDeaths, 3.0))):
				break
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = J.m_max_v([1.0, (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))])
			else: J.sk(L_GameData.S, "watches", J.m_max_v([1.0, (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))]))
			town(B)
			if not J.t(L_GameSkillsMarket.startRift(J.add(L_GameSkillsMarket.riftBest(), 1.0))):
				break
				pass
			var guard_ = 0.0
			while true:
				var _c24 = (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
				if _c24:
					var _t25 = J.n(guard_)
					guard_ = _t25 + 1.0
					_c24 = (_t25 < 4000.0)
				if not (_c24):
					break
				if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
					play(B)
					pass
				else:
					if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
						playEvent(B)
						raisePhase(B)
						if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")):
							break
							pass
						L_GameRuns.descend()
						pass
					else:
						break
						pass
				pass
			if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat"):
				riftDeaths = J.n(riftDeaths) + 1.0
				pass
			L_GameRuns.returnTown()
			pass
		pass
	var sg_ = {"n": 0.0, "won": 0.0, "k": 0.0}
	if (((((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "sigils"))) and J.eq(J.typeof_(J.fv(L_GameRift.sigOpenN)), "function")) and J.t(L_GameSkillsMarket.riftOpen())) and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "rift"))) and J.t(L_GameRift.sigOpenN())):
		var i_3 = 0.0
		var _first26 = true
		while true:
			if not _first26:
				i_3 = J.n(i_3) + 1.0
				pass
			_first26 = false
			if not (J.lt(i_3, 12.0)):
				break
			if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
			else: J.sk(L_GameData.S, "mode", "town")
			if L_GameData.S is Dictionary: L_GameData.S["run"] = null
			else: J.sk(L_GameData.S, "run", null)
			if L_GameData.S is Dictionary: L_GameData.S["watches"] = J.m_max_v([1.0, (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))])
			else: J.sk(L_GameData.S, "watches", J.m_max_v([1.0, (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))]))
			town(B)
			while J.t(L_GameRift.unlockSigil()):
				pass
			var _f27 = func(a = null, b = null):
				return (J.mc_indexOf(BOT_SIG, a) - J.mc_indexOf(BOT_SIG, b))
			J.sk((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "sig", J.mc_slice(J.mc_sort(J.mc_filter(L_GameRift.SIGIL_IDS, J.fv(L_GameRift.sigOpen)), _f27), 0.0, L_GameRift.SIGIL_MAX))
			if not J.t(L_GameSkillsMarket.startRift(J.m_max_v([1.0, (J.n(L_GameSkillsMarket.riftBest()) - 4.0)]))):
				break
				pass
			var _o28 = sg_
			var _t29 = J.n((_o28.get("n") if _o28 is Dictionary else J.g(_o28, "n")))
			if _o28 is Dictionary: _o28["n"] = _t29 + 1.0
			else: J.sk(_o28, "n", _t29 + 1.0)
			var _o30 = sg_
			var _t31 = J.add((_o30.get("k") if _o30 is Dictionary else J.g(_o30, "k")), J.length_(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sig")))
			if _o30 is Dictionary: _o30["k"] = _t31
			else: J.sk(_o30, "k", _t31)
			var guard__1 = 0.0
			while true:
				var _c36 = (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
				if _c36:
					var _t37 = J.n(guard__1)
					guard__1 = _t37 + 1.0
					_c36 = (_t37 < 4000.0)
				if not (_c36):
					break
				if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
					play(B)
					pass
				else:
					if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
						playEvent(B)
						raisePhase(B)
						if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared")):
							break
							pass
						L_GameRuns.descend()
						pass
					else:
						break
						pass
				pass
			if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cleared"))):
				var _o38 = sg_
				var _t39 = J.n((_o38.get("won") if _o38 is Dictionary else J.g(_o38, "won")))
				if _o38 is Dictionary: _o38["won"] = _t39 + 1.0
				else: J.sk(_o38, "won", _t39 + 1.0)
				pass
			L_GameRuns.returnTown()
			pass
		pass
	var _f40 = func(sl = null):
		return (J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl), "rb") if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)) else J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl))
	if B is Dictionary: B["rbW"] = J.length_(J.mc_filter(L_GameData.GEAR_SLOTS, _f40))
	else: J.sk(B, "rbW", J.length_(J.mc_filter(L_GameData.GEAR_SLOTS, _f40)))
	var _f41 = func(sl_1 = null):
		return (J.g(J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1), "rb"), "d") if (J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1)) and J.t(J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1), "rb"))) else 0.0)
	if B is Dictionary: B["rbWd"] = J.m_max_v(J.concat_all([[0.0], J.to_array(J.mc_map(L_GameData.GEAR_SLOTS, _f41))]))
	else: J.sk(B, "rbWd", J.m_max_v(J.concat_all([[0.0], J.to_array(J.mc_map(L_GameData.GEAR_SLOTS, _f41))])))
	if B is Dictionary: B["rbOn"] = false
	else: J.sk(B, "rbOn", false)
	if (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") and not J.t(J.g((B.get("off") if B is Dictionary else J.g(B, "off")), "riftborn"))):
		town(B)
		pass
	var _f42 = func(sl_2 = null):
		return (J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_2), "rb") if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_2)) else J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_2))
	if B is Dictionary: B["rbWo"] = J.length_(J.mc_filter(L_GameData.GEAR_SLOTS, _f42))
	else: J.sk(B, "rbWo", J.length_(J.mc_filter(L_GameData.GEAR_SLOTS, _f42)))
	var sieges = {"fought": L_GamePlayer.T_("sieges"), "won": L_GamePlayer.T_("siegeWins")}
	var raids = {"sent": L_GamePlayer.T_("raidsSent"), "won": L_GamePlayer.T_("raidWins")}
	var _f43 = func(a_1 = null, id = null):
		return J.add(a_1, L_GameData.sk(id))
	var passives = J.mc_reduce(["robber", "scholar", "calcify", "sanguine", "thrift", "deathless"], _f43, 0.0)
	var _f44 = func(a_2 = null, _B_1 = null, i_4 = null):
		return J.add(a_2, L_GamePlayer.T_(("secret_" + J.s(i_4))))
	var sec = {"met": L_GamePlayer.T_("secretMet"), "slain": J.mc_reduce(L_GameData.SECRET, _f44, 0.0)}
	var _t45 = (J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "met") if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))
	var rival = {"met": L_GamePlayer.T_("rivalMet"), "wins": L_GamePlayer.T_("rivalWins"), "losses": L_GamePlayer.T_("rivalLosses"), "thefts": L_GamePlayer.T_("rivalThefts"), "day": (_t45 if (_t45 is Array or _t45 is Dictionary or (_t45 and _t45 == _t45)) else 0.0)}
	var head = ({"g": L_GamePlayer.T_("headG"), "t": L_GamePhasesTown.headTiers(), "b": L_GamePhasesTown.headBonus()} if J.eq(J.typeof_(J.fv(L_GamePhasesTown.headBonus)), "function") else null)
	var awk = {"g": L_GamePlayer.T_("awakenG"), "n": L_GamePlayer.T_("awakened")}
	var _t46 = (J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc") if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))
	var _t47 = (J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc") if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))
	var _t48 = (J.gi(J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "op"), 2.0) if (_t47 is Array or _t47 is Dictionary or (_t47 and _t47 == _t47)) else _t47)
	var _t49 = (J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc") if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))
	var _t50 = (J.gi(J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "op"), 3.0) if (_t49 is Array or _t49 is Dictionary or (_t49 and _t49 == _t49)) else _t49)
	var _t51 = (J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc") if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))
	var _t52 = (J.gi(J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "op"), 4.0) if (_t51 is Array or _t51 is Dictionary or (_t51 and _t51 == _t51)) else _t51)
	var _t53 = (J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc") if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))
	var _t54 = (J.gi(J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "op"), 5.0) if (_t53 is Array or _t53 is Dictionary or (_t53 and _t53 == _t53)) else _t53)
	var _t55 = (J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc") if J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) else (L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")))
	var _f56 = func(id_1 = null):
		var _f57 = func(sl_3 = null):
			return (J.eq(J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_3), "id"), id_1) if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_3)) else J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_3))
		return J.mc_some(L_GameData.GEAR_SLOTS, _f57)
	var _t58 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "claims") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
	var _f59 = func(b_1 = null):
		return L_GamePlayer.T_(("band_" + J.s(b_1)))
	var _f60 = func(k_2 = null):
		return [k_2, L_GamePhasesTown.blRaw(k_2)]
	var _t61 = (J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk") if J.t((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift"))) else (L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")))
	var _f62 = func(x_1 = null, a_3 = null):
		return J.add(x_1, (a_3.get("lvl") if a_3 is Dictionary else J.g(a_3, "lvl")))
	var _f63 = func():
		var all = J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))
		var _f64 = func(a_4 = null, m_1 = null):
			return J.add(a_4, J.length_(((m_1.get("sty") if m_1 is Dictionary else J.g(m_1, "sty")) if J.t((m_1.get("sty") if m_1 is Dictionary else J.g(m_1, "sty"))) else [])))
		var _f65 = func(e = null):
			return (e.get("st5") if e is Dictionary else J.g(e, "st5"))
		return {"on": (1.0 if ((not J.eq(J.typeof_(L_GameStory.STORY_ON), "undefined")) and (L_GameStory.STORY_ON is Array or L_GameStory.STORY_ON is Dictionary or (L_GameStory.STORY_ON and L_GameStory.STORY_ON == L_GameStory.STORY_ON))) else 0.0), "nl": J.length_(((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines")) if J.t((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines"))) else [])), "mk": L_GamePlayer.T_("mKills"), "kg": L_GamePlayer.T_("stK_g"), "kpit": L_GamePlayer.T_("stK_pit"), "kcr": L_GamePlayer.T_("stK_cr"), "ksg": L_GamePlayer.T_("stK_sg"), "kex": L_GamePlayer.T_("stK_ex"), "la": L_GamePlayer.T_("stLineAvenged"), "ap": L_GamePlayer.T_("stApprLine"), "ent": (J.div(J.n(J.mc_reduce(all, _f64, 0.0)), (float(all.size()) if all is Array else J.length_(all))) if J.t((float(all.size()) if all is Array else J.length_(all))) else 0.0), "head": J.length_(J.mc_filter(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), _f65)), "kb": J.div(J.length_(J.call_static("JSON", "stringify", [L_GameData.S])), 1024.0)}
	var _f66 = func():
		var g = (J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "g") if (J.t((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc"))) and J.t(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"))) else null)
		if (g == null):
			return null
		var _f67 = func(x_2 = null):
			return J.eq((x_2.get("gate") if x_2 is Dictionary else J.g(x_2, "gate")), g)
		var R = J.mc_filter(rec, _f67)
		var _f68 = func(x_3 = null):
			return (J.lt((x_3.get("gate") if x_3 is Dictionary else J.g(x_3, "gate")), L_GameData.GATE_N) if J.t((not J.eq((x_3.get("gate") if x_3 is Dictionary else J.g(x_3, "gate")), g))) else (not J.eq((x_3.get("gate") if x_3 is Dictionary else J.g(x_3, "gate")), g)))
		var _O = J.mc_filter(rec, _f68)
		var _f69 = func(x_4 = null):
			return (x_4.get("cleared") if x_4 is Dictionary else J.g(x_4, "cleared"))
		return {"g": g, "n": (float(R.size()) if R is Array else J.length_(R)), "c": J.length_(J.mc_filter(R, _f69))}
	var _f70 = func(d_1 = null):
		return (d_1 is float and d_1 == 1.0)
	var _f71 = func(d_2 = null):
		var _f72 = func(x_5 = null):
			return J.eq(x_5, d_2)
		return J.length_(J.mc_filter(J.call_static("Object", "values", [((B.get("unlk") if B is Dictionary else J.g(B, "unlk")) if J.t((B.get("unlk") if B is Dictionary else J.g(B, "unlk"))) else {})]), _f72))
	var _f73 = func(k_3 = null):
		return J.ge(J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), k_3), L_GameData.KNOW_AT)
	var _f74 = func(a_5 = null, R_1 = null):
		return J.add(a_5, J.length_((R_1.get("tr") if R_1 is Dictionary else J.g(R_1, "tr"))))
	var _f75 = func(s = null):
		return (s.get("deep") if s is Dictionary else J.g(s, "deep"))
	var _f76 = func(sl_4 = null):
		return (J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_4), "so") if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_4)) else J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_4))
	var _f77 = func(a_6 = null, b_2 = null):
		return J.add(a_6, b_2)
	var _f78 = func(a_7 = null, k_4 = null):
		return J.m_max_v([a_7, L_GameLines.lineN(k_4)])
	var _f79 = func(a_8 = null, m_2 = null):
		return J.add(a_8, J.bor((m_2.get("lin") if m_2 is Dictionary else J.g(m_2, "lin")), 0.0))
	var _f80 = func(m_3 = null):
		return (m_3.get("cons") if m_3 is Dictionary else J.g(m_3, "cons"))
	var _f81 = func(a_9 = null, m_4 = null):
		return J.m_max_v([a_9, ((m_4.get("stage") if m_4 is Dictionary else J.g(m_4, "stage")) if J.t((m_4.get("stage") if m_4 is Dictionary else J.g(m_4, "stage"))) else 0.0)])
	var _t83 = null
	if (J.eq(J.typeof_(J.fv(L_GamePhyl.corr)), "function") and J.t((B.get("full") if B is Dictionary else J.g(B, "full")))):
		var _t84 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "corrTop") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
		_t83 = {"c": L_GamePhyl.corr(), "top": (_t84 if (_t84 is Array or _t84 is Dictionary or (_t84 and _t84 == _t84)) else 0.0), "bd": ((B.get("phylDay") if B is Dictionary else J.g(B, "phylDay")) if J.t((B.get("phylDay") if B is Dictionary else J.g(B, "phylDay"))) else 0.0), "c50": ((B.get("c50") if B is Dictionary else J.g(B, "c50")) if J.t((B.get("c50") if B is Dictionary else J.g(B, "c50"))) else 0.0), "at50": ((B.get("cAt50") if B is Dictionary else J.g(B, "cAt50")) if J.t((B.get("cAt50") if B is Dictionary else J.g(B, "cAt50"))) else 0.0), "door": L_GamePlayer.T_("door"), "hun": L_GamePlayer.T_("hungers"), "fed": L_GamePlayer.T_("fedHunger"), "named": (1.0 if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "named")) else 0.0), "cf": L_GamePlayer.T_("corrFoes"), "fk": ((B.get("formK") if B is Dictionary else J.g(B, "formK")) if J.t((B.get("formK") if B is Dictionary else J.g(B, "formK"))) else ""), "fd": ((B.get("formDay") if B is Dictionary else J.g(B, "formDay")) if J.t((B.get("formDay") if B is Dictionary else J.g(B, "formDay"))) else 0.0), "fst": (L_GamePhyl.formSt() if J.eq(J.typeof_(J.fv(L_GamePhyl.formSt)), "function") else 0.0), "apo": L_GamePlayer.T_("apo")}
	else:
		_t83 = null
	return {"god": ({"id": L_GamePantheon.faithOf(), "rank": L_GamePantheon.faithRank(), "r1": (J.gi(((B.get("fr") if B is Dictionary else J.g(B, "fr")) if J.t((B.get("fr") if B is Dictionary else J.g(B, "fr"))) else {}), 1.0) if J.t(J.gi(((B.get("fr") if B is Dictionary else J.g(B, "fr")) if J.t((B.get("fr") if B is Dictionary else J.g(B, "fr"))) else {}), 1.0)) else 0.0), "r3": (J.gi(((B.get("fr") if B is Dictionary else J.g(B, "fr")) if J.t((B.get("fr") if B is Dictionary else J.g(B, "fr"))) else {}), 3.0) if J.t(J.gi(((B.get("fr") if B is Dictionary else J.g(B, "fr")) if J.t((B.get("fr") if B is Dictionary else J.g(B, "fr"))) else {}), 3.0)) else 0.0), "r5": (J.gi(((B.get("fr") if B is Dictionary else J.g(B, "fr")) if J.t((B.get("fr") if B is Dictionary else J.g(B, "fr"))) else {}), 5.0) if J.t(J.gi(((B.get("fr") if B is Dictionary else J.g(B, "fr")) if J.t((B.get("fr") if B is Dictionary else J.g(B, "fr"))) else {}), 5.0)) else 0.0), "vb": L_GamePlayer.T_("vowsBroken"), "cv": L_GamePlayer.T_("converted"), "calls": L_GamePlayer.T_("godCalls"), "wards": L_GamePlayer.T_("wards")} if (J.eq(J.typeof_(J.fv(L_GamePantheon.faithOf)), "function") and J.t(L_GamePantheon.faithOf())) else null), "arc": {"ch": ((J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "ch") if (_t46 is Array or _t46 is Dictionary or (_t46 and _t46 == _t46)) else _t46) if J.t((J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "ch") if (_t46 is Array or _t46 is Dictionary or (_t46 and _t46 == _t46)) else _t46)) else 0.0), "d2": (_t48 if (_t48 is Array or _t48 is Dictionary or (_t48 and _t48 == _t48)) else 0.0), "d3": (_t50 if (_t50 is Array or _t50 is Dictionary or (_t50 and _t50 == _t50)) else 0.0), "ww": L_GamePlayer.T_("wagerWins"), "wl": L_GamePlayer.T_("wagerLosses"), "sw": L_GamePlayer.T_("rivalSiegeWins"), "sl": L_GamePlayer.T_("rivalSiegeLosses"), "rec": L_GamePlayer.T_("reclaimed"), "d4": (_t52 if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else 0.0), "d5": (_t54 if (_t54 is Array or _t54 is Dictionary or (_t54 and _t54 == _t54)) else 0.0), "ed": ((J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "ed") if (_t55 is Array or _t55 is Dictionary or (_t55 and _t55 == _t55)) else _t55) if J.t((J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "ed") if (_t55 is Array or _t55 is Dictionary or (_t55 and _t55 == _t55)) else _t55)) else 0.0), "rgR": L_GamePlayer.T_("rgRuns"), "rgC": L_GamePlayer.T_("rgClears"), "rkT": L_GamePlayer.T_("reckTries"), "rkW": L_GamePlayer.T_("reckWins"), "uq": (J.length_(J.mc_filter(L_GameRivalArc.RIVAL_UQ, _f56)) if (not J.eq(J.typeof_(L_GameRivalArc.RIVAL_UQ), "undefined")) else 0.0)}, "exp": {"nights": L_GamePlayer.T_("expNights"), "won": L_GamePlayer.T_("expNightsWon"), "clean": L_GamePlayer.T_("expClean"), "long": L_GamePlayer.T_("expLong"), "hunt": L_GamePlayer.T_("exp_hunt"), "curse": L_GamePlayer.T_("exp_curse"), "band": L_GamePlayer.T_("exp_band"), "scav": L_GamePlayer.T_("exp_scav"), "gate": L_GamePlayer.T_("exp_gate"), "rallies": L_GamePlayer.T_("rallies"), "camps": L_GamePlayer.T_("expCamps")}, "map": ({"enc": L_GamePlayer.T_("encMet"), "encW": L_GamePlayer.T_("encWon"), "sc": L_GamePlayer.T_("scouted"), "ore": L_GamePlayer.T_("ore"), "den": L_GamePlayer.T_("denClears"), "mine": L_GamePlayer.T_("site_mine"), "shr": L_GamePlayer.T_("site_shrine"), "vil": (J.mc_map(L_GameVillages.VIL_IDS, J.fv(L_GameVillages.vilSt)) if J.eq(J.typeof_(J.fv(L_GameVillages.vilSt)), "function") else null), "fav": L_GamePlayer.T_("favors"), "esc": L_GamePlayer.T_("escorts"), "bur": L_GamePlayer.T_("buried"), "trib": L_GamePlayer.T_("tribute"), "raids": L_GamePlayer.T_("raidsV"), "gone": (J.length_(J.mc_filter(L_GameVillages.VIL_IDS, J.fv(L_GameVillages.vilGone))) if J.eq(J.typeof_(J.fv(L_GameVillages.vilGone)), "function") else 0.0), "kn": L_GamePlayer.T_("knightRides"), "aid": L_GamePlayer.T_("vilAid"), "mobs": L_GamePlayer.T_("vilMobs"), "seen": (J.length_(J.mc_filter(L_GameMap.MAP_IDS, J.fv(L_GameMap.mapSeen))) if J.eq(J.typeof_(J.fv(L_GameMap.mapSeen)), "function") else 0.0), "st": L_GamePlayer.T_("mapSteps"), "w": L_GamePlayer.T_("mapW"), "sites": L_GamePlayer.T_("mapSites"), "dug": J.add(L_GamePlayer.T_("mapDug"), L_GamePlayer.T_("mapField")), "raised": L_GamePlayer.T_("mapRaised"), "all": L_GamePlayer.T_("raised"), "days": days} if (not J.eq(J.typeof_(L_GameMap.MAP_ON), "undefined")) else null), "town2": {"n": (TW2C.get("n") if TW2C is Dictionary else J.g(TW2C, "n")), "spec": (TW2C.get("spec") if TW2C is Dictionary else J.g(TW2C, "spec")), "emb": (TW2C.get("emb") if TW2C is Dictionary else J.g(TW2C, "emb")), "omen": (TW2C.get("omen") if TW2C is Dictionary else J.g(TW2C, "omen")), "yard": L_GamePlayer.T_("yardSold"), "ord": L_GamePlayer.T_("orders"), "pick": (TW2C.get("ord") if TW2C is Dictionary else J.g(TW2C, "ord")), "hunts": L_GamePlayer.T_("ord_hunt"), "claims": (_t58 if (_t58 is Array or _t58 is Dictionary or (_t58 and _t58 == _t58)) else 0.0), "dread": (L_GameDread.dreadOf() if J.eq(J.typeof_(J.fv(L_GameDread.dreadOf)), "function") else 0.0), "upk": L_GamePlayer.T_("upkeepG"), "tithes": L_GamePlayer.T_("tithes"), "bands": J.mc_map(["calm", "uneasy", "afraid", "terror"], _f59), "lv": J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), _f60)])}, "hf": {"n": (HFC.get("n") if HFC is Dictionary else J.g(HFC, "n")), "g": (HFC.get("g") if HFC is Dictionary else J.g(HFC, "g"))}, "brew": {"n": (BRC.get("n") if BRC is Dictionary else J.g(BRC, "n")), "g": (BRC.get("g") if BRC is Dictionary else J.g(BRC, "g")), "comm": (BRC.get("comm") if BRC is Dictionary else J.g(BRC, "comm")), "commG": (BRC.get("commG") if BRC is Dictionary else J.g(BRC, "commG")), "bm": (BRC.get("bm") if BRC is Dictionary else J.g(BRC, "bm")), "prep": L_GamePlayer.T_("prepUsed")}, "abbeyDay": abbeyDay, "abbeyEnd": abbeyEnd, "abbeyProbe": abbeyProbe, "trials": trials, "ev": ((B.get("ev") if B is Dictionary else J.g(B, "ev")) if J.t((B.get("ev") if B is Dictionary else J.g(B, "ev"))) else {}), "chainsEnded": L_GamePlayer.T_("chains"), "head": head, "awk": awk, "maus": (L_GameFaithStory.mausN() if J.eq(J.typeof_(J.fv(L_GameFaithStory.mausN)), "function") else 0.0), "bonds": (J.length_(L_GameFaithStory.bondPairs()) if J.eq(J.typeof_(J.fv(L_GameFaithStory.bondPairs)), "function") else 0.0), "rec": rec, "tiers": tiers, "lvAt": lvAt, "goldAt": goldAt, "firstClear": firstClear, "lvl": J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), "tower": tower, "sec": sec, "loreAt": loreAt, "raids": raids, "sieges": sieges, "rival": rival, "rift": (L_GameSkillsMarket.riftBest() if J.eq(J.typeof_(J.fv(L_GameSkillsMarket.riftBest)), "function") else 0.0), "sig": {"n": (sg_.get("n") if sg_ is Dictionary else J.g(sg_, "n")), "won": (sg_.get("won") if sg_ is Dictionary else J.g(sg_, "won")), "k": (sg_.get("k") if sg_ is Dictionary else J.g(sg_, "k")), "sh": (J.add(L_GameRift.riftShards(), (J.n(L_GamePlayer.T_("sigUnlocks")) * 0.0)) if J.eq(J.typeof_(J.fv(L_GameRift.riftShards)), "function") else 0.0), "gu": L_GamePlayer.T_("guardians"), "gt": L_GamePlayer.T_("shards"), "rb": L_GamePlayer.T_("riftborn"), "at": L_GamePlayer.T_("attuned"), "wd": L_GamePlayer.T_("weekDives"), "wt": ((J.g(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk"), "top") if (_t61 is Array or _t61 is Dictionary or (_t61 and _t61 == _t61)) else _t61) if J.t((J.g(J.g((L_GameData.S.get("rift") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rift")), "wk"), "top") if (_t61 is Array or _t61 is Dictionary or (_t61 and _t61 == _t61)) else _t61)) else 0.0), "worn": ((B.get("rbW") if B is Dictionary else J.g(B, "rbW")) if J.t((B.get("rbW") if B is Dictionary else J.g(B, "rbW"))) else 0.0), "rbd": ((B.get("rbWd") if B is Dictionary else J.g(B, "rbWd")) if J.t((B.get("rbWd") if B is Dictionary else J.g(B, "rbWd"))) else 0.0)}, "passives": passives, "nem": {"born": L_GamePlayer.T_("nemBorn"), "slain": L_GamePlayer.T_("nemSlain"), "arch": L_GamePlayer.T_("nemArch"), "alive": J.length_(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []))}, "appr": ({"rec": L_GamePlayer.T_("apprRecruited"), "n": J.length_(L_GameAppr.apprL()), "lv": J.div(J.n(J.mc_reduce(L_GameAppr.apprL(), _f62, 0.0)), J.m_max_v([1.0, J.length_(L_GameAppr.apprL())])), "tasks": L_GamePlayer.T_("apprTasks"), "wins": L_GamePlayer.T_("apprWins"), "lost": L_GamePlayer.T_("apprLost"), "left": L_GamePlayer.T_("apprLeft"), "held": L_GamePlayer.T_("apprHeld"), "raised": L_GamePlayer.T_("apprRaised"), "army": J.length_(L_GameAppr.apprMinions()), "d": ((B.get("apprDay") if B is Dictionary else J.g(B, "apprDay")) if J.t((B.get("apprDay") if B is Dictionary else J.g(B, "apprDay"))) else 0.0), "ord": L_GamePlayer.T_("apprOrdained"), "dev": L_GamePlayer.T_("apprDevoted"), "def": L_GamePlayer.T_("apprDefected"), "grd": L_GamePlayer.T_("apprGuarded"), "turn": L_GamePlayer.T_("turncoatMet")} if (J.eq(J.typeof_(J.fv(L_GameAppr.apprL)), "function") and J.t((B.get("full") if B is Dictionary else J.g(B, "full")))) else null), "rs": ({"got": L_GamePlayer.T_("rpGot"), "nodes": L_GamePlayer.T_("rsNodes"), "left": J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0), "an": L_GameResearch.rsN("anatomy"), "oc": L_GameResearch.rsN("occult"), "lo": L_GameResearch.rsN("logistics"), "wa": L_GameResearch.rsN("warfare")} if ((not J.eq(J.typeof_(L_GameResearch.RESEARCH_ON), "undefined")) and (L_GameResearch.RESEARCH_ON is Array or L_GameResearch.RESEARCH_ON is Dictionary or (L_GameResearch.RESEARCH_ON and L_GameResearch.RESEARCH_ON == L_GameResearch.RESEARCH_ON))) else null), "inq": ({"posted": L_GamePlayer.T_("inqPosted"), "done": L_GamePlayer.T_("inqDone"), "bonus": L_GamePlayer.T_("bonuses"), "dread": J.m_round(((L_GameData.S.get("dread") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dread")) if J.t((L_GameData.S.get("dread") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dread"))) else 0.0))} if (((not J.eq(J.typeof_(L_GameBoard.INQ_ON), "undefined")) and (L_GameBoard.INQ_ON is Array or L_GameBoard.INQ_ON is Dictionary or (L_GameBoard.INQ_ON and L_GameBoard.INQ_ON == L_GameBoard.INQ_ON))) and J.t(L_GamePlayer.T_("inqPosted"))) else null), "purse": ({"shards": L_GamePurse.psShards(), "tok": L_GamePurse.psTok(), "ess": L_GamePurse.psEss(), "spirits": L_GamePurse.psSpiritN(), "rp": J.bor((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp")), 0.0), "parts": L_GamePurse.psPartN(), "ore": L_GamePurse.psOre(), "salt": L_GamePurse.psSalt(), "abyss": L_GamePurse.psAbyss(), "seal": L_GamePurse.psSeals(), "shardsGot": L_GamePlayer.T_("shards"), "shardsOut": L_GamePlayer.T_("psShardsOut"), "tokGot": L_GamePlayer.T_("psTok"), "tokOut": L_GamePlayer.T_("psTokOut"), "essGot": L_GamePlayer.T_("essence"), "essOut": L_GamePlayer.T_("psEssOut"), "oreOut": L_GamePlayer.T_("psOreOut"), "cv": L_GamePlayer.T_("psCv"), "abF": L_GamePlayer.T_("psAbyss"), "dvF": L_GamePlayer.T_("psDelver"), "hf": L_GamePlayer.T_("psHfLine"), "door": L_GamePlayer.T_("psDoor"), "rest": L_GamePlayer.T_("psRest"), "drill": L_GamePlayer.T_("psDrill"), "stemp": L_GamePlayer.T_("psShardTemper"), "lens": L_GamePlayer.T_("psLens")} if ((not J.eq(J.typeof_(L_GamePurse.PURSE_ON), "undefined")) and (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON))) else null), "spk": ({"steps": L_GamePlayer.T_("nemSteps"), "met": L_GamePlayer.T_("nemMet"), "road": L_GamePlayer.T_("nemRoad"), "gate": L_GamePlayer.T_("nemGate"), "sg": L_GamePlayer.T_("nemSieges"), "sgS": L_GamePlayer.T_("nemSiegeSlain"), "raids": L_GamePlayer.T_("nemRaids"), "cr": L_GamePlayer.T_("nemCrypt"), "slain": L_GamePlayer.T_("nemSlain"), "prey": L_GamePlayer.T_("nemPrey"), "vb": L_GamePlayer.T_("vilBands"), "bf": L_GamePlayer.T_("crFields"), "tf": L_GamePlayer.T_("tplFled"), "tl": L_GamePlayer.T_("tplFell"), "lair": L_GamePlayer.T_("nemLairs"), "apC": L_GamePlayer.T_("apprCrypt"), "apP": L_GamePlayer.T_("apprPit"), "apPW": L_GamePlayer.T_("apprPitW"), "apE": L_GamePlayer.T_("apprExp"), "apEW": L_GamePlayer.T_("apprExpW"), "ev": L_GamePlayer.T_("spkEvents"), "take": L_GamePlayer.T_("nemTaken"), "pnw": L_GamePlayer.T_("pitNemWins"), "pit": L_GamePlayer.T_("nemPit"), "ch": L_GamePlayer.T_("nemChallenged"), "pva": L_GamePlayer.T_("pitVilAlly"), "apn": L_GamePlayer.T_("nemAppr"), "tc": L_GamePlayer.T_("tourCalm"), "tf2": L_GamePlayer.T_("tourFear"), "vil": (J.mc_map(L_GameVillages.VIL_IDS, J.fv(L_GameVillages.vilSt)) if J.eq(J.typeof_(J.fv(L_GameVillages.vilSt)), "function") else null)} if (((not J.eq(J.typeof_(L_GameSpokes.SPOKES_ON), "undefined")) and (L_GameSpokes.SPOKES_ON is Array or L_GameSpokes.SPOKES_ON is Dictionary or (L_GameSpokes.SPOKES_ON and L_GameSpokes.SPOKES_ON == L_GameSpokes.SPOKES_ON))) and J.t((B.get("full") if B is Dictionary else J.g(B, "full")))) else null), "sty": (J.fcall(_f63, []) if J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) else null), "wx": ({"cf": L_GamePlayer.T_("crWx_fog"), "cfw": L_GamePlayer.T_("crWxW_fog"), "cc": L_GamePlayer.T_("crWx_clear"), "ccw": L_GamePlayer.T_("crWxW_clear"), "sp": L_GamePlayer.T_("spirits"), "ch": L_GamePlayer.T_("wxConsHeal"), "br": L_GamePlayer.T_("wxBrew"), "ga": L_GamePlayer.T_("wxGardenAge"), "at": L_GamePlayer.T_("wxApprTend")} if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and (not J.eq(J.typeof_(L_GameWx.WX_SYS), "undefined"))) and (L_GameWx.WX_ON is Array or L_GameWx.WX_ON is Dictionary or (L_GameWx.WX_ON and L_GameWx.WX_ON == L_GameWx.WX_ON))) else null), "cuts": ({"abbey": L_GamePlayer.T_("exp_abbey"), "reg": L_GamePlayer.T_("cutRegalia"), "rel": L_GamePlayer.T_("cutRelease"), "wx": L_GamePlayer.T_("cutWeekX"), "heat": ((B.get("heatExp") if B is Dictionary else J.g(B, "heatExp")) if J.t((B.get("heatExp") if B is Dictionary else J.g(B, "heatExp"))) else 0.0), "nights": L_GamePlayer.T_("expNights"), "won": L_GamePlayer.T_("expNightsWon")} if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and (not J.eq(J.typeof_(L_GameCuts.CUTS_ON), "undefined"))) and (L_GameCuts.CUTS_ON is Array or L_GameCuts.CUTS_ON is Dictionary or (L_GameCuts.CUTS_ON and L_GameCuts.CUTS_ON == L_GameCuts.CUTS_ON))) else null), "fights": ({"pg": L_GamePlayer.T_("pgate"), "r2": L_GamePlayer.T_("rank2"), "bn": L_GamePlayer.T_("bannerSave"), "court": L_GamePlayer.T_("court"), "sw": L_GamePlayer.T_("sgWaves"), "swT": L_GamePlayer.T_("sgWaveT"), "bb": L_GamePlayer.T_("bbRooms"), "bbT": L_GamePlayer.T_("bbT"), "ph": L_GamePlayer.T_("phases")} if (J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and (not J.eq(J.typeof_(L_GameFights.PGATE_ON), "undefined"))) else null), "cyc": ({"c": (B.get("cycN") if B is Dictionary else J.g(B, "cycN")), "ngp": J.bor((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 0.0), "rules": (J.mc_slice(L_GameAsc.ascRules()) if J.eq(J.typeof_(J.fv(L_GameAsc.ascRules)), "function") else []), "carry": ((B.get("carried") if B is Dictionary else J.g(B, "carried")) if J.t((B.get("carried") if B is Dictionary else J.g(B, "carried"))) else []), "rw": J.fcall(_f66, []), "ending": ((L_GameData.S.get("cycle") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cycle")) if J.t((L_GameData.S.get("cycle") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cycle"))) else null)} if J.t((B.get("cycN") if B is Dictionary else J.g(B, "cycN"))) else null), "pace": ({"d1": J.length_(J.mc_filter(J.call_static("Object", "values", [((B.get("unlk") if B is Dictionary else J.g(B, "unlk")) if J.t((B.get("unlk") if B is Dictionary else J.g(B, "unlk"))) else {})]), _f70)), "mx": J.m_max_v(J.concat_all([[0.0], J.to_array(J.mc_map([2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0, 10.0], _f71))])), "u": ((B.get("unlk") if B is Dictionary else J.g(B, "unlk")) if J.t((B.get("unlk") if B is Dictionary else J.g(B, "unlk"))) else {}), "fs2": J.bor((B.get("fs2") if B is Dictionary else J.g(B, "fs2")), 0.0), "ab": J.bor((B.get("ab100") if B is Dictionary else J.g(B, "ab100")), 0.0), "rbWo": J.bor((B.get("rbWo") if B is Dictionary else J.g(B, "rbWo")), 0.0), "rbD": (1.0 if (J.eq(J.typeof_(J.fv(L_GameSkillsMarket.riftBest)), "function") and J.ge(L_GameSkillsMarket.riftBest(), 10.0)) else 0.0)} if (J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and (not J.eq(J.typeof_(L_GamePacing.UNLOCK), "undefined"))) else null), "dead": ({"sp": L_GamePlayer.T_("dmAncSp"), "rest": L_GamePlayer.T_("dmRest"), "study": L_GamePlayer.T_("dmStudy"), "rp": L_GamePlayer.T_("dmBossRP"), "mile": L_GamePlayer.T_("dmMile"), "known": J.length_(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else {})]), _f73)), "kb": J.div(J.length_(J.call_static("JSON", "stringify", [L_GameData.S])), 1024.0), "lost": J.div(J.length_(J.call_static("JSON", "stringify", [((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")) if J.t((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost"))) else [])])), 1024.0)} if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and (not J.eq(J.typeof_(L_GameDead.DEAD_ON), "undefined"))) and (L_GameDead.DEAD_ON is Array or L_GameDead.DEAD_ON is Dictionary or (L_GameDead.DEAD_ON and L_GameDead.DEAD_ON == L_GameDead.DEAD_ON))) else null), "deep": ({"fold": L_GamePlayer.T_("dpFolds"), "fw": L_GamePlayer.T_("dpFoldWon"), "rv": L_GamePlayer.T_("dpRiftVil"), "sig": L_GamePlayer.T_("dpSigRP"), "mile": L_GamePlayer.T_("dpMile"), "cl": L_GamePlayer.T_("dpClimb"), "par": L_GamePlayer.T_("dpParVil"), "hun": L_GamePlayer.T_("dpHunger")} if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and (not J.eq(J.typeof_(L_GameDeep.DEEP_ON), "undefined"))) and (L_GameDeep.DEEP_ON is Array or L_GameDeep.DEEP_ON is Dictionary or (L_GameDeep.DEEP_ON and L_GameDeep.DEEP_ON == L_GameDeep.DEEP_ON))) else null), "marks": ({"av": L_GamePlayer.T_("mkScarAvenged"), "pit": L_GamePlayer.T_("mkPitScars"), "arch": L_GamePlayer.T_("mkNamedArch"), "runes": L_GamePlayer.T_("mkRunes"), "herald": L_GamePlayer.T_("mkHerald")} if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and (not J.eq(J.typeof_(L_GameMarks.MARKS_ON), "undefined"))) and (L_GameMarks.MARKS_ON is Array or L_GameMarks.MARKS_ON is Dictionary or (L_GameMarks.MARKS_ON and L_GameMarks.MARKS_ON == L_GameMarks.MARKS_ON))) else null), "gods2": ({"id": L_GamePantheon.faithOf(), "sp": L_GamePlayer.T_("deedSpoke"), "pts": L_GamePlayer.T_("devPts"), "save": L_GamePlayer.T_("godExpSave")} if ((J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) and J.eq(J.typeof_(J.fv(L_GamePantheon.faithOf)), "function")) and J.t(L_GamePantheon.faithOf())) else null), "succ": ({"on": (1.0 if ((not J.eq(J.typeof_(L_GameAfter.SUCC_ON), "undefined")) and (L_GameAfter.SUCC_ON is Array or L_GameAfter.SUCC_ON is Dictionary or (L_GameAfter.SUCC_ON and L_GameAfter.SUCC_ON == L_GameAfter.SUCC_ON))) else 0.0), "ended": L_GamePlayer.T_("rivalEnded"), "spared": L_GamePlayer.T_("rivalSpared"), "met": L_GamePlayer.T_("succMet"), "ch": L_GamePlayer.T_("succMetN"), "w": L_GamePlayer.T_("succWins"), "l": L_GamePlayer.T_("succLosses"), "gone": L_GamePlayer.T_("succGone"), "rw": L_GamePlayer.T_("rivalWins"), "rl": L_GamePlayer.T_("rivalLosses"), "rc": L_GamePlayer.T_("nemRecruited"), "hunt": L_GamePlayer.T_("allyHunts"), "cache": L_GamePlayer.T_("exp_cache"), "cb": L_GamePlayer.T_("cacheBodies"), "camp": L_GamePlayer.T_("exp_camp"), "inq": L_GamePlayer.T_("apprInq"), "th": ((B.get("thN") if B is Dictionary else J.g(B, "thN")) if J.t((B.get("thN") if B is Dictionary else J.g(B, "thN"))) else 0.0)} if J.t((B.get("full") if B is Dictionary else J.g(B, "full"))) else null), "crypt": ({"rooms": J.length_(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "rooms")), "raids": J.bor(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "n"), 0.0), "won": J.bor(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "won"), 0.0), "traps": J.mc_reduce(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "rooms"), _f74, 0.0), "bodies": L_GamePlayer.T_("crBodies"), "stolen": L_GamePlayer.T_("crStolen"), "watch": L_GamePlayer.T_("crWatch"), "delv": L_GamePlayer.T_("crDelvers")} if (((not J.eq(J.typeof_(L_GameCrypt.CRYPT_ON), "undefined")) and (L_GameCrypt.CRYPT_ON is Array or L_GameCrypt.CRYPT_ON is Dictionary or (L_GameCrypt.CRYPT_ON and L_GameCrypt.CRYPT_ON == L_GameCrypt.CRYPT_ON))) and J.t((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")))) else null), "scar": ({"deaths": L_GamePlayer.T_("deaths"), "got": L_GamePlayer.T_("scars"), "now": J.length_((J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars")) else [])), "deep": J.length_(J.mc_filter((J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scars")) else []), _f75)), "rit": L_GamePlayer.T_("scarRit"), "heals": L_GamePlayer.T_("scarHeals")} if ((not J.eq(J.typeof_(L_GameScars.SCAR_ON), "undefined")) and (L_GameScars.SCAR_ON is Array or L_GameScars.SCAR_ON is Dictionary or (L_GameScars.SCAR_ON and L_GameScars.SCAR_ON == L_GameScars.SCAR_ON))) else null), "pit": ({"rank": J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "rank"), "bouts": L_GamePlayer.T_("pitBouts"), "wins": L_GamePlayer.T_("pitWins"), "bodies": L_GamePlayer.T_("pitBodies"), "tok": J.bor(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "tok"), 0.0), "gold": ((B.get("pitGold") if B is Dictionary else J.g(B, "pitGold")) if J.t((B.get("pitGold") if B is Dictionary else J.g(B, "pitGold"))) else 0.0)} if (J.eq(J.typeof_(J.fv(L_GamePit.pitSt)), "function") and J.t((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")))) else null), "spirit": ({"sp": L_GamePlayer.T_("spirits"), "bs": L_GamePlayer.T_("bossSpirits"), "so": L_GamePlayer.T_("socketed"), "ess": L_GamePlayer.T_("essence"), "emp": L_GamePlayer.T_("soEmp"), "boss": L_GamePlayer.T_("bossSocket"), "worn": J.length_(J.mc_filter(L_GameData.GEAR_SLOTS, _f76)), "spells": L_GamePlayer.T_("spells"), "wisps": L_GamePlayer.T_("wisps"), "bc": L_GamePlayer.T_("bossCalled"), "bank": J.mc_reduce(J.call_static("Object", "values", [((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})]), _f77, 0.0)} if J.eq(J.typeof_(J.fv(L_GameSpirit.soV)), "function") else null), "garden": ({"pl": L_GamePlayer.T_("planted"), "r": L_GamePlayer.T_("gardenRaised"), "rot": L_GamePlayer.T_("overripe"), "gr": L_GamePlayer.T_("graftRaised"), "fz": L_GamePlayer.T_("fertilized"), "all": L_GamePlayer.T_("raised")} if J.eq(J.typeof_(J.fv(L_GameGarden.gardenL)), "function") else null), "lines": ({"anc": L_GamePlayer.T_("ancestors"), "ret": L_GamePlayer.T_("retired"), "tr": L_GamePlayer.T_("lineTraits"), "mk": L_GamePlayer.T_("lineMarks"), "kinds": J.length_(J.call_static("Object", "keys", [((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")) if J.t((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))) else {})])), "top": J.mc_reduce(J.call_static("Object", "keys", [((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")) if J.t((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))) else {})]), _f78, 0.0), "lin": (J.div(J.n(J.mc_reduce((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f79, 0.0)), J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))) if J.t(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))) else 0.0)} if J.eq(J.typeof_(J.fv(L_GameLines.lineN)), "function") else null), "cons": ({"evo": L_GamePlayer.T_("evoSlots"), "st": J.mc_reduce(J.mc_filter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), ((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken")) if J.t((L_GameData.S.get("broken") if L_GameData.S is Dictionary else J.g(L_GameData.S, "broken"))) else [])), _f80), _f81, 0.0), "n": L_GamePlayer.T_("constructs"), "own": L_GameWorkshop.consN(), "br": L_GamePlayer.T_("consBroken"), "rep": L_GamePlayer.T_("repairs"), "sewn": L_GamePlayer.T_("partsSewn"), "d": ((B.get("consDay") if B is Dictionary else J.g(B, "consDay")) if J.t((B.get("consDay") if B is Dictionary else J.g(B, "consDay"))) else 0.0), "lv": L_GamePhasesTown.blRaw("workshop"), "hc": L_GamePlayer.T_("heartCores")} if (J.eq(J.typeof_(J.fv(L_GameWorkshop.consN)), "function") and J.t((B.get("full") if B is Dictionary else J.g(B, "full")))) else null), "phyl": _t83}

static func pc(a = null, b = null):
	return ((J.s(J.m_round((J.div(J.n(a), J.n(b)) * 100.0))) + "%") if (b is Array or b is Dictionary or (b and b == b)) else "-")

static func avg(a = null):
	var _f1 = func(x = null, y = null):
		return J.add(x, y)
	return (J.div(J.m_round((J.div(J.n(J.mc_reduce(a, _f1, 0.0)), (float(a.size()) if a is Array else J.length_(a))) * 10.0)), 10.0) if J.t((float(a.size()) if a is Array else J.length_(a))) else "-")

static func botNGP(B = null):
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))):
			L_GameRuns.returnTown()
			pass
		if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
		else: J.sk(L_GameData.S, "mode", "town")
		if L_GameData.S is Dictionary: L_GameData.S["run"] = null
		else: J.sk(L_GameData.S, "run", null)
		pass
	if ((not J.eq(J.typeof_(J.fv(L_GamePlayer.canNGP)), "function")) or not J.t(L_GamePlayer.canNGP())):
		return false
	if ((J.eq(J.typeof_(J.fv(L_GameAbbey.chooseEnding)), "function") and J.t((L_GameData.S.get("lastPage") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lastPage")))) and not J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")))):
		L_GameAbbey.chooseEnding(("closed" if J.eq((B.get("ending") if B is Dictionary else J.g(B, "ending")), "close") else "kept"))
		pass
	var off = (L_GameAsc.ascOffer() if J.eq(J.typeof_(J.fv(L_GameAsc.ascOffer)), "function") else [])
	var _f1 = func(k = null):
		return J.mc_includes(off, k)
	var _f2 = func(k_1 = null):
		return (not J.mc_includes(BOT_ASC, k_1))
	var rules = J.mc_slice(J.mc_concat(J.mc_filter(BOT_ASC, _f1), J.mc_filter(off, _f2)), 0.0, (L_GameAsc.ascPicks() if J.eq(J.typeof_(J.fv(L_GameAsc.ascPicks)), "function") else 1.0))
	var _f3 = func(it = null):
		return (J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq") if J.t((J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it)) else (J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it))
	var _f4 = func(a = null, b = null):
		return (J.n(itemScore(J.gi(L_GameData.ITEM, (b.get("id") if b is Dictionary else J.g(b, "id"))))) - J.n(itemScore(J.gi(L_GameData.ITEM, (a.get("id") if a is Dictionary else J.g(a, "id"))))))
	var U = J.mc_sort(J.mc_filter(J.mc_concat(J.call_static("Object", "values", [(L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))]), (L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), _f3), _f4)
	var carry = (J.g((U[0] if U is Array and U.size() > 0 else J.gi(U, 0.0)), "id") if J.t((float(U.size()) if U is Array else J.length_(U))) else null)
	var C = (L_GameAsc.carryOpts() if J.eq(J.typeof_(J.fv(L_GameAsc.carryOpts)), "function") else [])
	var _f5 = func(a_1 = null, b_1 = null):
		return (J.n(J.add((J.n((b_1.get("lvl") if b_1 is Dictionary else J.g(b_1, "lvl"))) * 10.0), (b_1.get("stage") if b_1 is Dictionary else J.g(b_1, "stage")))) - J.n(J.add((J.n((a_1.get("lvl") if a_1 is Dictionary else J.g(a_1, "lvl"))) * 10.0), (a_1.get("stage") if a_1 is Dictionary else J.g(a_1, "stage")))))
	var top = J.gi(J.mc_sort(J.mc_slice((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), _f5), 0.0)
	var _f6 = func(o = null):
		var _f7 = func(t = null):
			return J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), ("trait:" + J.s(t)))
		return (J.mc_some(((top.get("traits") if top is Dictionary else J.g(top, "traits")) if J.t((top.get("traits") if top is Dictionary else J.g(top, "traits"))) else []), _f7) if J.t(J.eq((o.get("kind") if o is Dictionary else J.g(o, "kind")), "trait")) else J.eq((o.get("kind") if o is Dictionary else J.g(o, "kind")), "trait"))
	var tr_ = (J.mc_find(C, _f6) if (top is Array or top is Dictionary or (top and top == top)) else top)
	var _f8 = func(o_1 = null):
		return J.eq((o_1.get("kind") if o_1 is Dictionary else J.g(o_1, "kind")), "trait")
	var _f9 = func(o_2 = null):
		return J.eq((o_2.get("kind") if o_2 is Dictionary else J.g(o_2, "kind")), "build")
	var _t10 = (tr_ if (tr_ is Array or tr_ is Dictionary or (tr_ and tr_ == tr_)) else J.mc_find(C, _f8))
	var _f11 = func(o_3 = null):
		return J.eq((o_3.get("kind") if o_3 is Dictionary else J.g(o_3, "kind")), "build")
	var _f12 = func(o_4 = null):
		return (o_4.get("k") if o_4 is Dictionary else J.g(o_4, "k"))
	var _f13 = func(k_2 = null, i = null, a_2 = null):
		return J.eq(J.mc_indexOf(a_2, k_2), i)
	var pick_ = J.mc_slice(J.mc_filter(J.mc_map(J.mc_filter(J.mc_concat([(_t10 if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else J.mc_find(C, _f9))], J.mc_filter(C, _f11)), J.builtin("Boolean")), _f12), _f13), 0.0, (L_GameAsc.carryN() if J.eq(J.typeof_(J.fv(L_GameAsc.carryN)), "function") else 1.0))
	if not J.t(L_GamePlayer.startNGP(carry, [], rules, pick_)):
		return false
	var _f14 = func(k_3 = null):
		return J.gi(J.mc_split(k_3, ":"), 0.0)
	if B is Dictionary: B["carried"] = J.mc_map(pick_, _f14)
	else: J.sk(B, "carried", J.mc_map(pick_, _f14))
	if L_GameData.S is Dictionary: L_GameData.S["watches"] = J.m_max_v([1.0, (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))])
	else: J.sk(L_GameData.S, "watches", J.m_max_v([1.0, (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))]))
	return true

static func summarize(res = null, days = null, raw0 = null):
	var _f1 = func(D_ = null, i = null):
		var _f2 = func(r = null):
			return (r.get("rec") if r is Dictionary else J.g(r, "rec"))
		var _f3 = func(x = null):
			return ((not J.t((x.get("rival") if x is Dictionary else J.g(x, "rival")))) if J.t(J.eq((x.get("gate") if x is Dictionary else J.g(x, "gate")), i)) else J.eq((x.get("gate") if x is Dictionary else J.g(x, "gate")), i))
		var g = J.mc_filter(J.mcall([], "concat", J.concat_all([J.to_array(J.mc_map(res, _f2))])), _f3)
		var _f4 = func(r_1 = null):
			return J.gi((r_1.get("firstClear") if r_1 is Dictionary else J.g(r_1, "firstClear")), i)
		var _f5 = func(x_1 = null):
			return (x_1 != null)
		var fc = J.mc_filter(J.mc_map(res, _f4), _f5)
		var _f6 = func(a = null, x_2 = null):
			return J.add(a, (x_2.get("rooms") if x_2 is Dictionary else J.g(x_2, "rooms")))
		var _t7 = J.mc_reduce(g, _f6, 0.0)
		var rooms = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else 1.0)
		var _f8 = func(x_3 = null):
			return (x_3.get("diff") if x_3 is Dictionary else J.g(x_3, "diff"))
		var _f9 = func(x_4 = null):
			return (x_4.get("cleared") if x_4 is Dictionary else J.g(x_4, "cleared"))
		var _f10 = func(x_5 = null):
			return (x_5.get("died") if x_5 is Dictionary else J.g(x_5, "died"))
		var _f11 = func(a_1 = null, x_6 = null):
			return J.add(a_1, (x_6.get("turns") if x_6 is Dictionary else J.g(x_6, "turns")))
		var _f12 = func(h = null):
			var _f13 = func(a_2 = null, b = null):
				return J.add(a_2, b)
			return ((J.s(J.m_round((J.div(J.n(J.mc_reduce(h, _f13, 0.0)), (float(h.size()) if h is Array else J.length_(h))) * 100.0))) + "%") if J.t((float(h.size()) if h is Array else J.length_(h))) else "-")
		var _f14 = func(x_7 = null):
			return (x_7.get("hpEnd") if x_7 is Dictionary else J.g(x_7, "hpEnd"))
		var _f15 = func(x_8 = null):
			return ((x_8.get("cleared") if x_8 is Dictionary else J.g(x_8, "cleared")) if J.t((x_8.get("bossIn") if x_8 is Dictionary else J.g(x_8, "bossIn"))) else (x_8.get("bossIn") if x_8 is Dictionary else J.g(x_8, "bossIn")))
		var _f16 = func(x_9 = null):
			return (x_9.get("bossIn") if x_9 is Dictionary else J.g(x_9, "bossIn"))
		var _f17 = func(x_10 = null):
			return ((x_10.get("cleared") if x_10 is Dictionary else J.g(x_10, "cleared")) if J.t((x_10.get("bossIn") if x_10 is Dictionary else J.g(x_10, "bossIn"))) else (x_10.get("bossIn") if x_10 is Dictionary else J.g(x_10, "bossIn")))
		var _f18 = func(x_11 = null):
			return (x_11.get("bossT") if x_11 is Dictionary else J.g(x_11, "bossT"))
		return {"gate": ((J.s(J.gi(L_GameData.RANKS, i)) + " ") + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))), "runs": (float(g.size()) if g is Array else J.length_(g)), "avgLvlVsSafe": avg(J.mc_map(g, _f8)), "clear": pc(J.length_(J.mc_filter(g, _f9)), (float(g.size()) if g is Array else J.length_(g))), "death": pc(J.length_(J.mc_filter(g, _f10)), (float(g.size()) if g is Array else J.length_(g))), "turnsPerRoom": J.div(J.m_round((J.div(J.n(J.mc_reduce(g, _f11, 0.0)), J.n(rooms)) * 10.0)), 10.0), "hpAfterRoom": J.fcall(_f12, [J.mcall([], "concat", J.concat_all([J.to_array(J.mc_map(g, _f14))]))]), "bossWin": pc(J.length_(J.mc_filter(g, _f15)), J.length_(J.mc_filter(g, _f16))), "bossActs": avg(J.mc_map(J.mc_filter(g, _f17), _f18)), "firstClearDay": avg(fc), "botsCleared": ((J.s((float(fc.size()) if fc is Array else J.length_(fc))) + "/") + J.s((float(res.size()) if res is Array else J.length_(res))))}
	var gates = J.mc_map(L_GameData.DUNGEONS, _f1)
	var _f19 = func(r_2 = null):
		return (r_2.get("rec") if r_2 is Dictionary else J.g(r_2, "rec"))
	var all = J.mcall([], "concat", J.concat_all([J.to_array(J.mc_map(res, _f19))]))
	var lv = {}
	var _f20 = func(d = null):
		if J.le(d, days):
			var _f21 = func(r_3 = null):
				return J.gi((r_3.get("lvAt") if r_3 is Dictionary else J.g(r_3, "lvAt")), d)
			var _f22 = func(x_12 = null):
				return (x_12 != null)
			J.si(lv, ("day" + J.s(d)), avg(J.mc_filter(J.mc_map(res, _f21), _f22)))
			pass
	J.mc_forEach([10.0, 20.0, 30.0, days], _f20)
	var _f23 = func(H = null, h_1 = null):
		var _f24 = func(x_13 = null):
			return J.eq((x_13.get("heat") if x_13 is Dictionary else J.g(x_13, "heat")), h_1)
		var g_1 = J.mc_filter(all, _f24)
		var _f25 = func(x_14 = null):
			return (x_14.get("cleared") if x_14 is Dictionary else J.g(x_14, "cleared"))
		var _f26 = func(x_15 = null):
			return (x_15.get("died") if x_15 is Dictionary else J.g(x_15, "died"))
		return (((((((J.s((H.get("name") if H is Dictionary else J.g(H, "name"))) + " ") + J.s((float(g_1.size()) if g_1 is Array else J.length_(g_1)))) + " runs, clear ") + J.s(pc(J.length_(J.mc_filter(g_1, _f25)), (float(g_1.size()) if g_1 is Array else J.length_(g_1))))) + ", death ") + J.s(pc(J.length_(J.mc_filter(g_1, _f26)), (float(g_1.size()) if g_1 is Array else J.length_(g_1))))) if J.t((float(g_1.size()) if g_1 is Array else J.length_(g_1))) else null)
	var heat = J.mc_filter(J.mc_map(L_GameGateRules.HEAT, _f23), J.builtin("Boolean"))
	var lore = {}
	var _f27 = func(d_1 = null):
		var _f28 = func(r_4 = null):
			return (J.gi((r_4.get("loreAt") if r_4 is Dictionary else J.g(r_4, "loreAt")), d_1) if J.t((r_4.get("loreAt") if r_4 is Dictionary else J.g(r_4, "loreAt"))) else (r_4.get("loreAt") if r_4 is Dictionary else J.g(r_4, "loreAt")))
		var a_3 = J.mc_filter(J.mc_map(res, _f28), J.builtin("Boolean"))
		if J.t((float(a_3.size()) if a_3 is Array else J.length_(a_3))):
			var _f29 = func(x_16 = null):
				return (x_16[0] if x_16 is Array and x_16.size() > 0 else J.gi(x_16, 0.0))
			var _f30 = func(x_17 = null):
				return (x_17[1] if x_17 is Array and x_17.size() > 1 else J.gi(x_17, 1.0))
			J.si(lore, ("day" + J.s(d_1)), (((J.s(avg(J.mc_map(a_3, _f29))) + " passages, ") + J.s(avg(J.mc_map(a_3, _f30)))) + " pages"))
			pass
	J.mc_forEach([10.0, 30.0, 60.0, days], _f27)
	var _f31 = func(a_4 = null, r_5 = null):
		return J.add(a_4, (J.g((r_5.get("sec") if r_5 is Dictionary else J.g(r_5, "sec")), "met") if J.t((r_5.get("sec") if r_5 is Dictionary else J.g(r_5, "sec"))) else 0.0))
	var _f32 = func(a_5 = null, r_6 = null):
		return J.add(a_5, (J.g((r_6.get("sec") if r_6 is Dictionary else J.g(r_6, "sec")), "slain") if J.t((r_6.get("sec") if r_6 is Dictionary else J.g(r_6, "sec"))) else 0.0))
	var sec = {"met": J.mc_reduce(res, _f31, 0.0), "slain": J.mc_reduce(res, _f32, 0.0)}
	var _f33 = func(a_6 = null, r_7 = null):
		return J.add(a_6, (J.g((r_7.get("raids") if r_7 is Dictionary else J.g(r_7, "raids")), "sent") if J.t((r_7.get("raids") if r_7 is Dictionary else J.g(r_7, "raids"))) else 0.0))
	var _f34 = func(a_7 = null, r_8 = null):
		return J.add(a_7, (J.g((r_8.get("raids") if r_8 is Dictionary else J.g(r_8, "raids")), "won") if J.t((r_8.get("raids") if r_8 is Dictionary else J.g(r_8, "raids"))) else 0.0))
	var raids = {"sent": J.mc_reduce(res, _f33, 0.0), "won": J.mc_reduce(res, _f34, 0.0)}
	var _f35 = func(a_8 = null, r_9 = null):
		return J.add(a_8, (J.g((r_9.get("sieges") if r_9 is Dictionary else J.g(r_9, "sieges")), "fought") if J.t((r_9.get("sieges") if r_9 is Dictionary else J.g(r_9, "sieges"))) else 0.0))
	var _f36 = func(a_9 = null, r_10 = null):
		return J.add(a_9, (J.g((r_10.get("sieges") if r_10 is Dictionary else J.g(r_10, "sieges")), "won") if J.t((r_10.get("sieges") if r_10 is Dictionary else J.g(r_10, "sieges"))) else 0.0))
	var sieges = {"fought": J.mc_reduce(res, _f35, 0.0), "won": J.mc_reduce(res, _f36, 0.0)}
	var _f37 = func(a_10 = null, r_11 = null):
		return J.add(a_10, (J.g((r_11.get("rival") if r_11 is Dictionary else J.g(r_11, "rival")), "met") if J.t((r_11.get("rival") if r_11 is Dictionary else J.g(r_11, "rival"))) else 0.0))
	var _f38 = func(a_11 = null, r_12 = null):
		return J.add(a_11, (J.g((r_12.get("rival") if r_12 is Dictionary else J.g(r_12, "rival")), "wins") if J.t((r_12.get("rival") if r_12 is Dictionary else J.g(r_12, "rival"))) else 0.0))
	var _f39 = func(a_12 = null, r_13 = null):
		return J.add(a_12, (J.g((r_13.get("rival") if r_13 is Dictionary else J.g(r_13, "rival")), "losses") if J.t((r_13.get("rival") if r_13 is Dictionary else J.g(r_13, "rival"))) else 0.0))
	var _f40 = func(a_13 = null, r_14 = null):
		return J.add(a_13, (J.g((r_14.get("rival") if r_14 is Dictionary else J.g(r_14, "rival")), "thefts") if J.t((r_14.get("rival") if r_14 is Dictionary else J.g(r_14, "rival"))) else 0.0))
	var _f41 = func(r_15 = null):
		return (J.g((r_15.get("rival") if r_15 is Dictionary else J.g(r_15, "rival")), "day") if J.t((r_15.get("rival") if r_15 is Dictionary else J.g(r_15, "rival"))) else (r_15.get("rival") if r_15 is Dictionary else J.g(r_15, "rival")))
	var _f42 = func(x_18 = null):
		return J.gt(x_18, 0.0)
	var rival = {"fights": J.mc_reduce(res, _f37, 0.0), "wins": J.mc_reduce(res, _f38, 0.0), "losses": J.mc_reduce(res, _f39, 0.0), "thefts": J.mc_reduce(res, _f40, 0.0), "metDay": avg(J.mc_filter(J.mc_map(res, _f41), _f42))}
	if rival is Dictionary: rival["winRate"] = pc((rival.get("wins") if rival is Dictionary else J.g(rival, "wins")), J.add((rival.get("wins") if rival is Dictionary else J.g(rival, "wins")), (rival.get("losses") if rival is Dictionary else J.g(rival, "losses"))))
	else: J.sk(rival, "winRate", pc((rival.get("wins") if rival is Dictionary else J.g(rival, "wins")), J.add((rival.get("wins") if rival is Dictionary else J.g(rival, "wins")), (rival.get("losses") if rival is Dictionary else J.g(rival, "losses")))))
	var _f43 = func(r_16 = null):
		return ((r_16.get("sig") if r_16 is Dictionary else J.g(r_16, "sig")) if J.t((r_16.get("sig") if r_16 is Dictionary else J.g(r_16, "sig"))) else {})
	var SG = J.mc_map(res, _f43)
	var _f44 = func(x_19 = null):
		return (x_19.get("n") if x_19 is Dictionary else J.g(x_19, "n"))
	var _f45 = func(x_20 = null):
		return ((x_20.get("n") if x_20 is Dictionary else J.g(x_20, "n")) if J.t((x_20.get("n") if x_20 is Dictionary else J.g(x_20, "n"))) else 0.0)
	var _f46 = func(a_14 = null, x_21 = null):
		return J.add(a_14, ((x_21.get("won") if x_21 is Dictionary else J.g(x_21, "won")) if J.t((x_21.get("won") if x_21 is Dictionary else J.g(x_21, "won"))) else 0.0))
	var _f47 = func(a_15 = null, x_22 = null):
		return J.add(a_15, ((x_22.get("n") if x_22 is Dictionary else J.g(x_22, "n")) if J.t((x_22.get("n") if x_22 is Dictionary else J.g(x_22, "n"))) else 0.0))
	var _f48 = func(x_23 = null):
		return (J.div(J.n((x_23.get("k") if x_23 is Dictionary else J.g(x_23, "k"))), J.n((x_23.get("n") if x_23 is Dictionary else J.g(x_23, "n")))) if J.t((x_23.get("n") if x_23 is Dictionary else J.g(x_23, "n"))) else 0.0)
	var _f49 = func(x_24 = null):
		return ((x_24.get("gt") if x_24 is Dictionary else J.g(x_24, "gt")) if J.t((x_24.get("gt") if x_24 is Dictionary else J.g(x_24, "gt"))) else 0.0)
	var _f50 = func(x_25 = null):
		return ((x_25.get("gu") if x_25 is Dictionary else J.g(x_25, "gu")) if J.t((x_25.get("gu") if x_25 is Dictionary else J.g(x_25, "gu"))) else 0.0)
	var _f51 = func(x_26 = null):
		return ((x_26.get("rb") if x_26 is Dictionary else J.g(x_26, "rb")) if J.t((x_26.get("rb") if x_26 is Dictionary else J.g(x_26, "rb"))) else 0.0)
	var _f52 = func(x_27 = null):
		return ((x_27.get("at") if x_27 is Dictionary else J.g(x_27, "at")) if J.t((x_27.get("at") if x_27 is Dictionary else J.g(x_27, "at"))) else 0.0)
	var _f53 = func(x_28 = null):
		return ((x_28.get("wd") if x_28 is Dictionary else J.g(x_28, "wd")) if J.t((x_28.get("wd") if x_28 is Dictionary else J.g(x_28, "wd"))) else 0.0)
	var _f54 = func(x_29 = null):
		return ((x_29.get("wt") if x_29 is Dictionary else J.g(x_29, "wt")) if J.t((x_29.get("wt") if x_29 is Dictionary else J.g(x_29, "wt"))) else 0.0)
	var _f55 = func(x_30 = null):
		return (x_30.get("worn") if x_30 is Dictionary else J.g(x_30, "worn"))
	var _f56 = func(x_31 = null):
		return ((x_31.get("rbd") if x_31 is Dictionary else J.g(x_31, "rbd")) if J.t((x_31.get("rbd") if x_31 is Dictionary else J.g(x_31, "rbd"))) else 0.0)
	var _f57 = func(r_17 = null):
		return ((r_17.get("rift") if r_17 is Dictionary else J.g(r_17, "rift")) if J.t((r_17.get("rift") if r_17 is Dictionary else J.g(r_17, "rift"))) else 0.0)
	var _f58 = func(a_16 = null, b_1 = null):
		return (J.n(a_16) - J.n(b_1))
	var _f59 = func(r_18 = null):
		return ((r_18.get("rift") if r_18 is Dictionary else J.g(r_18, "rift")) if J.t((r_18.get("rift") if r_18 is Dictionary else J.g(r_18, "rift"))) else 0.0)
	var _f60 = func(r_19 = null):
		return J.gt((r_19.get("rift") if r_19 is Dictionary else J.g(r_19, "rift")), 0.0)
	var _f61 = func(r_20 = null):
		return ((r_20.get("rift") if r_20 is Dictionary else J.g(r_20, "rift")) if J.t((r_20.get("rift") if r_20 is Dictionary else J.g(r_20, "rift"))) else 0.0)
	var rift = {"sig": ({"dives": avg(J.mc_map(SG, _f45)), "won": pc(J.mc_reduce(SG, _f46, 0.0), J.mc_reduce(SG, _f47, 0.0)), "k": avg(J.mc_map(SG, _f48)), "shards": avg(J.mc_map(SG, _f49)), "guards": avg(J.mc_map(SG, _f50)), "rb": avg(J.mc_map(SG, _f51)), "at": avg(J.mc_map(SG, _f52)), "wd": avg(J.mc_map(SG, _f53)), "wt": avg(J.mc_map(SG, _f54)), "worn": pc(J.length_(J.mc_filter(SG, _f55)), (float(SG.size()) if SG is Array else J.length_(SG))), "rbd": avg(J.mc_map(SG, _f56))} if J.mc_some(SG, _f44) else null), "all": J.mc_join(J.mc_sort(J.mc_map(res, _f57), _f58), ","), "best": avg(J.mc_map(res, _f59)), "open": ((J.s(J.length_(J.mc_filter(res, _f60))) + "/") + J.s((float(res.size()) if res is Array else J.length_(res)))), "deepest": J.m_max_v(J.concat_all([[0.0], J.to_array(J.mc_map(res, _f61))]))}
	var _f62 = func(_D__1 = null, i_1 = null):
		var _f63 = func(x_32 = null):
			return ((not J.t((x_32.get("heat") if x_32 is Dictionary else J.g(x_32, "heat")))) if J.t(J.eq((x_32.get("gate") if x_32 is Dictionary else J.g(x_32, "gate")), i_1)) else J.eq((x_32.get("gate") if x_32 is Dictionary else J.g(x_32, "gate")), i_1))
		var g_2 = J.mc_filter(all, _f63)
		var o = {}
		for x_33 in J.iter(g_2):
			var k = (x_33.get("lvl") if x_33 is Dictionary else J.g(x_33, "lvl"))
			var _t65 = (J.gi(o, k) if J.t(J.gi(o, k)) else [0.0, 0.0])
			J.si(o, k, _t65)
			var _o64 = _t65
			var _k66 = 0.0
			var _t67 = J.n(J.gi(_o64, _k66))
			J.si(_o64, _k66, _t67 + 1.0)
			if J.t((x_33.get("cleared") if x_33 is Dictionary else J.g(x_33, "cleared"))):
				var _o68 = J.gi(o, k)
				var _k69 = 1.0
				var _t70 = J.n(J.gi(_o68, _k69))
				J.si(_o68, _k69, _t70 + 1.0)
				pass
			pass
		var _f71 = func(x_34 = null, y = null):
			return (J.n(x_34) - J.n(y))
		var _f72 = func(l = null):
			return ((((("Lv" + J.s(l)) + " ") + J.s(pc(J.gi(J.gi(o, l), 1.0), J.gi(J.gi(o, l), 0.0)))) + "/") + J.s(J.gi(J.gi(o, l), 0.0)))
		return ((J.s(J.gi(L_GameData.RANKS, i_1)) + ": ") + J.mc_join(J.mc_map(J.mc_sort(J.mc_map(J.call_static("Object", "keys", [o]), J.builtin("Number")), _f71), _f72), "  "))
	var byLvl = J.mc_map(L_GameData.DUNGEONS, _f62)
	var _f73 = func(r_21 = null):
		return ((r_21.get("tiers") if r_21 is Dictionary else J.g(r_21, "tiers")) if J.t((r_21.get("tiers") if r_21 is Dictionary else J.g(r_21, "tiers"))) else [])
	var tp = J.mcall([], "concat", J.concat_all([J.to_array(J.mc_map(res, _f73))]))
	var tiers = []
	var _f74 = func(x_35 = null):
		return (x_35.get("gate") if x_35 is Dictionary else J.g(x_35, "gate"))
	for gi in J.iter(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_map(tp, _f74)]))])):
		var _f75 = func(x_36 = null):
			return (x_36.get("heat") if x_36 is Dictionary else J.g(x_36, "heat"))
		for h_2 in J.iter(J.mc_sort(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_map(tp, _f75)]))]))):
			var _f76 = func(x_37 = null):
				return (J.eq((x_37.get("heat") if x_37 is Dictionary else J.g(x_37, "heat")), h_2) if J.t(J.eq((x_37.get("gate") if x_37 is Dictionary else J.g(x_37, "gate")), gi)) else J.eq((x_37.get("gate") if x_37 is Dictionary else J.g(x_37, "gate")), gi))
			var g_3 = J.mc_filter(tp, _f76)
			var o_1 = {}
			if not J.t((float(g_3.size()) if g_3 is Array else J.length_(g_3))):
				continue
				pass
			for x_38 in J.iter(g_3):
				var k_1 = (J.n((x_38.get("lvl") if x_38 is Dictionary else J.g(x_38, "lvl"))) - J.mod((x_38.get("lvl") if x_38 is Dictionary else J.g(x_38, "lvl")), 2.0))
				var _t78 = (J.gi(o_1, k_1) if J.t(J.gi(o_1, k_1)) else [0.0, 0.0])
				J.si(o_1, k_1, _t78)
				var _o77 = _t78
				var _k79 = 0.0
				var _t80 = J.n(J.gi(_o77, _k79))
				J.si(_o77, _k79, _t80 + 1.0)
				if J.t((x_38.get("cleared") if x_38 is Dictionary else J.g(x_38, "cleared"))):
					var _o81 = J.gi(o_1, k_1)
					var _k82 = 1.0
					var _t83 = J.n(J.gi(_o81, _k82))
					J.si(_o81, _k82, _t83 + 1.0)
					pass
				pass
			var _f84 = func(x_39 = null, y_1 = null):
				return (J.n(x_39) - J.n(y_1))
			var _f85 = func(l_1 = null):
				return ((((("Lv" + J.s(l_1)) + " ") + J.s(pc(J.gi(J.gi(o_1, l_1), 1.0), J.gi(J.gi(o_1, l_1), 0.0)))) + "/") + J.s(J.gi(J.gi(o_1, l_1), 0.0)))
			J.mc_push(tiers, ((((((J.s(J.gi(L_GameData.RANKS, gi)) + " ") + J.s(J.g(J.gi(L_GameGateRules.HEAT, h_2), "name"))) + " [rec ") + J.s(L_GameData.tierRec(gi, h_2))) + "]: ") + J.mc_join(J.mc_map(J.mc_sort(J.mc_map(J.call_static("Object", "keys", [o_1]), J.builtin("Number")), _f84), _f85), "  ")))
			pass
		pass
	var _f86 = func(a_17 = null):
		if not J.t((float(a_17.size()) if a_17 is Array else J.length_(a_17))):
			return "-"
		var _f87 = func(x_40 = null, y_2 = null):
			return (J.n(x_40) - J.n(y_2))
		var b_2 = J.mc_sort(J.mc_slice(a_17), _f87)
		var m = J.shr((float(b_2.size()) if b_2 is Array else J.length_(b_2)), 1.0)
		return J.m_round((J.gi(b_2, m) if J.t(J.mod((float(b_2.size()) if b_2 is Array else J.length_(b_2)), 2.0)) else J.div(J.n(J.add(J.gi(b_2, (J.n(m) - 1.0)), J.gi(b_2, m))), 2.0)))
	var med = _f86
	var gold_ = {}
	var _f88 = func(d_2 = null):
		if J.gt(d_2, days):
			return null
		var _f89 = func(r_22 = null):
			return (J.gi((r_22.get("goldAt") if r_22 is Dictionary else J.g(r_22, "goldAt")), d_2) if J.t((r_22.get("goldAt") if r_22 is Dictionary else J.g(r_22, "goldAt"))) else (r_22.get("goldAt") if r_22 is Dictionary else J.g(r_22, "goldAt")))
		var a_18 = J.mc_filter(J.mc_map(res, _f89), J.builtin("Boolean"))
		if J.t((float(a_18.size()) if a_18 is Array else J.length_(a_18))):
			var _f90 = func(x_41 = null):
				return (x_41[0] if x_41 is Array and x_41.size() > 0 else J.gi(x_41, 0.0))
			var _f91 = func(x_42 = null):
				return (x_42[0] if x_42 is Array and x_42.size() > 0 else J.gi(x_42, 0.0))
			var _f92 = func(x_43 = null):
				return (x_43[1] if x_43 is Array and x_43.size() > 1 else J.gi(x_43, 1.0))
			var _f93 = func(x_44 = null):
				return (x_44[2] if x_44 is Array and x_44.size() > 2 else J.gi(x_44, 2.0))
			J.si(gold_, ("day" + J.s(d_2)), {"avg": J.m_round(avg(J.mc_map(a_18, _f90))), "median": J.fcall(med, [J.mc_map(a_18, _f91)]), "earned": J.m_round(avg(J.mc_map(a_18, _f92))), "spent": J.m_round(avg(J.mc_map(a_18, _f93)))})
			pass
	J.mc_forEach([30.0, 60.0, 100.0, days], _f88)
	var late := []   # the purse at every day's end from day 81 on: one evening says little, the bot spends in bursts
	for r_l in J.iter(res):
		for d_l in range(81, int(J.n(days)) + 1):
			var g_l = J.gi(J.g(r_l, "goldAt"), float(d_l))
			if g_l is Array: late.append(g_l[0])
	if late.size() > 0: gold_["late"] = J.m_round(avg(late))
	var _f94 = func(r_23 = null):
		return ((r_23.get("maus") if r_23 is Dictionary else J.g(r_23, "maus")) if J.t((r_23.get("maus") if r_23 is Dictionary else J.g(r_23, "maus"))) else 0.0)
	if gold_ is Dictionary: gold_["maus"] = avg(J.mc_map(res, _f94))
	else: J.sk(gold_, "maus", avg(J.mc_map(res, _f94)))
	var _f95 = func(r_24 = null):
		return ((r_24.get("bonds") if r_24 is Dictionary else J.g(r_24, "bonds")) if J.t((r_24.get("bonds") if r_24 is Dictionary else J.g(r_24, "bonds"))) else 0.0)
	if gold_ is Dictionary: gold_["bonds"] = avg(J.mc_map(res, _f95))
	else: J.sk(gold_, "bonds", avg(J.mc_map(res, _f95)))
	var _f96 = func(r_25 = null):
		return (r_25.get("hf") if r_25 is Dictionary else J.g(r_25, "hf"))
	var f = J.mc_filter(J.mc_map(res, _f96), J.builtin("Boolean"))
	var _f97 = func(x_45 = null):
		return (x_45.get("n") if x_45 is Dictionary else J.g(x_45, "n"))
	if J.mc_some(f, _f97):
		var _f98 = func(x_46 = null):
			return (x_46.get("n") if x_46 is Dictionary else J.g(x_46, "n"))
		var _f99 = func(x_47 = null):
			return (x_47.get("g") if x_47 is Dictionary else J.g(x_47, "g"))
		if gold_ is Dictionary: gold_["hforge"] = {"n": avg(J.mc_map(f, _f98)), "spent": J.m_round(avg(J.mc_map(f, _f99)))}
		else: J.sk(gold_, "hforge", {"n": avg(J.mc_map(f, _f98)), "spent": J.m_round(avg(J.mc_map(f, _f99)))})
		pass
	var _f100 = func(r_26 = null):
		return (r_26.get("brew") if r_26 is Dictionary else J.g(r_26, "brew"))
	var f_1 = J.mc_filter(J.mc_map(res, _f100), J.builtin("Boolean"))
	var _f101 = func(x_48 = null):
		return ((x_48.get("n") if x_48 is Dictionary else J.g(x_48, "n")) if J.t((x_48.get("n") if x_48 is Dictionary else J.g(x_48, "n"))) else (x_48.get("comm") if x_48 is Dictionary else J.g(x_48, "comm")))
	if J.mc_some(f_1, _f101):
		var _f102 = func(x_49 = null):
			return (x_49.get("n") if x_49 is Dictionary else J.g(x_49, "n"))
		var _f103 = func(x_50 = null):
			return (x_50.get("g") if x_50 is Dictionary else J.g(x_50, "g"))
		var _f104 = func(x_51 = null):
			return (x_51.get("comm") if x_51 is Dictionary else J.g(x_51, "comm"))
		var _f105 = func(x_52 = null):
			return (x_52.get("commG") if x_52 is Dictionary else J.g(x_52, "commG"))
		var _f106 = func(x_53 = null):
			return (x_53.get("bm") if x_53 is Dictionary else J.g(x_53, "bm"))
		var _f107 = func(x_54 = null):
			return (x_54.get("prep") if x_54 is Dictionary else J.g(x_54, "prep"))
		if gold_ is Dictionary: gold_["brew"] = {"n": avg(J.mc_map(f_1, _f102)), "spent": J.m_round(avg(J.mc_map(f_1, _f103))), "comm": avg(J.mc_map(f_1, _f104)), "commG": J.m_round(avg(J.mc_map(f_1, _f105))), "bm": avg(J.mc_map(f_1, _f106)), "prep": avg(J.mc_map(f_1, _f107))}
		else: J.sk(gold_, "brew", {"n": avg(J.mc_map(f_1, _f102)), "spent": J.m_round(avg(J.mc_map(f_1, _f103))), "comm": avg(J.mc_map(f_1, _f104)), "commG": J.m_round(avg(J.mc_map(f_1, _f105))), "bm": avg(J.mc_map(f_1, _f106)), "prep": avg(J.mc_map(f_1, _f107))})
		pass
	var _f108 = func(r_27 = null):
		return (r_27.get("god") if r_27 is Dictionary else J.g(r_27, "god"))
	var _f109 = func(r_28 = null):
		var _f110 = func(x_55 = null):
			return (J.lt((x_55.get("gate") if x_55 is Dictionary else J.g(x_55, "gate")), 6.0) if J.t((not J.t((x_55.get("rival") if x_55 is Dictionary else J.g(x_55, "rival"))))) else (not J.t((x_55.get("rival") if x_55 is Dictionary else J.g(x_55, "rival")))))
		return J.call_static("Object", "assign", [{}, (r_28.get("god") if r_28 is Dictionary else J.g(r_28, "god")), {"runs": J.mc_filter((r_28.get("rec") if r_28 is Dictionary else J.g(r_28, "rec")), _f110), "tw": (r_28.get("tower") if r_28 is Dictionary else J.g(r_28, "tower")), "rift": (r_28.get("rift") if r_28 is Dictionary else J.g(r_28, "rift"))}])
	var f_2 = J.mc_map(J.mc_filter(res, _f108), _f109)
	if J.t((float(f_2.size()) if f_2 is Array else J.length_(f_2))):
		var by = {}
		var _f111 = func(x_56 = null):
			var _t112 = (J.gi(by, (x_56.get("id") if x_56 is Dictionary else J.g(x_56, "id"))) if J.t(J.gi(by, (x_56.get("id") if x_56 is Dictionary else J.g(x_56, "id")))) else [])
			J.si(by, (x_56.get("id") if x_56 is Dictionary else J.g(x_56, "id")), _t112)
			J.mc_push(_t112, x_56)
		J.mc_forEach(f_2, _f111)
		var _f113 = func(id = null):
			var L_ = J.gi(by, id)
			var _f114 = func(k_2 = null):
				var _f115 = func(x_57 = null):
					return J.gi(x_57, k_2)
				var _f116 = func(x_58 = null):
					return J.gt(x_58, 0.0)
				var v = J.mc_filter(J.mc_map(L_, _f115), _f116)
				return ((((J.s(avg(v)) + " (") + J.s((float(v.size()) if v is Array else J.length_(v)))) + ")") if J.t((float(v.size()) if v is Array else J.length_(v))) else "-")
			var d_3 = _f114
			var _f117 = func(x_59 = null):
				return (x_59.get("runs") if x_59 is Dictionary else J.g(x_59, "runs"))
			var rn = J.mcall([], "concat", J.concat_all([J.to_array(J.mc_map(L_, _f117))]))
			var _f118 = func(x_60 = null):
				return (x_60.get("cleared") if x_60 is Dictionary else J.g(x_60, "cleared"))
			var _f119 = func(x_61 = null):
				return (x_61.get("tw") if x_61 is Dictionary else J.g(x_61, "tw"))
			var _f120 = func(x_62 = null):
				return (x_62.get("rift") if x_62 is Dictionary else J.g(x_62, "rift"))
			var _f121 = func(x_63 = null):
				return (x_63.get("rank") if x_63 is Dictionary else J.g(x_63, "rank"))
			var _f122 = func(x_64 = null):
				return (x_64.get("vb") if x_64 is Dictionary else J.g(x_64, "vb"))
			var _f123 = func(x_65 = null):
				return ((x_65.get("calls") if x_65 is Dictionary else J.g(x_65, "calls")) if J.t((x_65.get("calls") if x_65 is Dictionary else J.g(x_65, "calls"))) else 0.0)
			var _f124 = func(x_66 = null):
				return ((x_66.get("wards") if x_66 is Dictionary else J.g(x_66, "wards")) if J.t((x_66.get("wards") if x_66 is Dictionary else J.g(x_66, "wards"))) else 0.0)
			return ((((((((((((((((((((J.s(id) + ": clears ") + J.s((J.m_round(J.div((100.0 * J.length_(J.mc_filter(rn, _f118))), (float(rn.size()) if rn is Array else J.length_(rn)))) if J.t((float(rn.size()) if rn is Array else J.length_(rn))) else 0.0))) + "%, Tower ") + J.s(avg(J.mc_map(L_, _f119)))) + ", Rift ") + J.s(avg(J.mc_map(L_, _f120)))) + ", rank ") + J.s(avg(J.mc_map(L_, _f121)))) + ", rank 1 on day ") + J.s(J.fcall(d_3, ["r1"]))) + ", 3 on ") + J.s(J.fcall(d_3, ["r3"]))) + ", 5 on ") + J.s(J.fcall(d_3, ["r5"]))) + ", vows broken ") + J.s(avg(J.mc_map(L_, _f122)))) + ", omens called ") + J.s(avg(J.mc_map(L_, _f123)))) + ", warded ") + J.s(avg(J.mc_map(L_, _f124))))
		if gold_ is Dictionary: gold_["gods"] = J.mc_map(J.call_static("Object", "keys", [by]), _f113)
		else: J.sk(gold_, "gods", J.mc_map(J.call_static("Object", "keys", [by]), _f113))
		pass
	var _f125 = func(r_29 = null):
		return (r_29.get("arc") if r_29 is Dictionary else J.g(r_29, "arc"))
	var f_3 = J.mc_filter(J.mc_map(res, _f125), J.builtin("Boolean"))
	var _f126 = func(x_67 = null):
		return J.gt((x_67.get("ch") if x_67 is Dictionary else J.g(x_67, "ch")), 0.0)
	if (J.t((float(f_3.size()) if f_3 is Array else J.length_(f_3))) and J.mc_some(f_3, _f126)):
		var _f127 = func(k_3 = null):
			var _f128 = func(x_68 = null):
				return J.gi(x_68, k_3)
			var _f129 = func(x_69 = null):
				return J.gt(x_69, 0.0)
			var v_1 = J.mc_filter(J.mc_map(f_3, _f128), _f129)
			return ((((J.s(avg(v_1)) + " (") + J.s((float(v_1.size()) if v_1 is Array else J.length_(v_1)))) + " bots)") if J.t((float(v_1.size()) if v_1 is Array else J.length_(v_1))) else "-")
		var d_4 = _f127
		var _f130 = func(x_70 = null):
			return (x_70.get("ch") if x_70 is Dictionary else J.g(x_70, "ch"))
		var _f131 = func(x_71 = null):
			return (x_71.get("ww") if x_71 is Dictionary else J.g(x_71, "ww"))
		var _f132 = func(x_72 = null):
			return (x_72.get("wl") if x_72 is Dictionary else J.g(x_72, "wl"))
		var _f133 = func(a_19 = null, x_73 = null):
			return J.add(a_19, (x_73.get("sw") if x_73 is Dictionary else J.g(x_73, "sw")))
		var _f134 = func(a_20 = null, x_74 = null):
			return J.add(a_20, (x_74.get("sl") if x_74 is Dictionary else J.g(x_74, "sl")))
		var _f135 = func(x_75 = null):
			return (x_75.get("rec") if x_75 is Dictionary else J.g(x_75, "rec"))
		var _f136 = func(a_21 = null, x_76 = null):
			return J.add(a_21, ((x_76.get("rgR") if x_76 is Dictionary else J.g(x_76, "rgR")) if J.t((x_76.get("rgR") if x_76 is Dictionary else J.g(x_76, "rgR"))) else 0.0))
		var _f137 = func(a_22 = null, x_77 = null):
			return J.add(a_22, ((x_77.get("rgC") if x_77 is Dictionary else J.g(x_77, "rgC")) if J.t((x_77.get("rgC") if x_77 is Dictionary else J.g(x_77, "rgC"))) else 0.0))
		var _f138 = func(a_23 = null, x_78 = null):
			return J.add(a_23, ((x_78.get("rkT") if x_78 is Dictionary else J.g(x_78, "rkT")) if J.t((x_78.get("rkT") if x_78 is Dictionary else J.g(x_78, "rkT"))) else 0.0))
		var _f139 = func(a_24 = null, x_79 = null):
			return J.add(a_24, ((x_79.get("rkW") if x_79 is Dictionary else J.g(x_79, "rkW")) if J.t((x_79.get("rkW") if x_79 is Dictionary else J.g(x_79, "rkW"))) else 0.0))
		var _f140 = func(x_80 = null):
			return ((x_80.get("uq") if x_80 is Dictionary else J.g(x_80, "uq")) if J.t((x_80.get("uq") if x_80 is Dictionary else J.g(x_80, "uq"))) else 0.0)
		if gold_ is Dictionary: gold_["arc"] = {"ch": avg(J.mc_map(f_3, _f130)), "d2": J.fcall(d_4, ["d2"]), "d3": J.fcall(d_4, ["d3"]), "ww": avg(J.mc_map(f_3, _f131)), "wl": avg(J.mc_map(f_3, _f132)), "sw": J.mc_reduce(f_3, _f133, 0.0), "sl": J.mc_reduce(f_3, _f134, 0.0), "rec": avg(J.mc_map(f_3, _f135)), "d4": J.fcall(d_4, ["d4"]), "d5": J.fcall(d_4, ["d5"]), "ed": J.fcall(d_4, ["ed"]), "rgR": J.mc_reduce(f_3, _f136, 0.0), "rgC": J.mc_reduce(f_3, _f137, 0.0), "rkT": J.mc_reduce(f_3, _f138, 0.0), "rkW": J.mc_reduce(f_3, _f139, 0.0), "uq": avg(J.mc_map(f_3, _f140))}
		else: J.sk(gold_, "arc", {"ch": avg(J.mc_map(f_3, _f130)), "d2": J.fcall(d_4, ["d2"]), "d3": J.fcall(d_4, ["d3"]), "ww": avg(J.mc_map(f_3, _f131)), "wl": avg(J.mc_map(f_3, _f132)), "sw": J.mc_reduce(f_3, _f133, 0.0), "sl": J.mc_reduce(f_3, _f134, 0.0), "rec": avg(J.mc_map(f_3, _f135)), "d4": J.fcall(d_4, ["d4"]), "d5": J.fcall(d_4, ["d5"]), "ed": J.fcall(d_4, ["ed"]), "rgR": J.mc_reduce(f_3, _f136, 0.0), "rgC": J.mc_reduce(f_3, _f137, 0.0), "rkT": J.mc_reduce(f_3, _f138, 0.0), "rkW": J.mc_reduce(f_3, _f139, 0.0), "uq": avg(J.mc_map(f_3, _f140))})
		pass
	var _f141 = func(r_30 = null):
		return (r_30.get("exp") if r_30 is Dictionary else J.g(r_30, "exp"))
	var f_4 = J.mc_filter(J.mc_map(res, _f141), J.builtin("Boolean"))
	var _f142 = func(x_81 = null):
		return ((x_81.get("nights") if x_81 is Dictionary else J.g(x_81, "nights")) if J.t((x_81.get("nights") if x_81 is Dictionary else J.g(x_81, "nights"))) else (x_81.get("rallies") if x_81 is Dictionary else J.g(x_81, "rallies")))
	if (J.t((float(f_4.size()) if f_4 is Array else J.length_(f_4))) and J.mc_some(f_4, _f142)):
		if gold_ is Dictionary: gold_["exp"] = {}
		else: J.sk(gold_, "exp", {})
		for k_4 in J.keys((f_4[0] if f_4 is Array and f_4.size() > 0 else J.gi(f_4, 0.0))):
			var _f143 = func(x_82 = null):
				return J.gi(x_82, k_4)
			J.si((gold_.get("exp") if gold_ is Dictionary else J.g(gold_, "exp")), k_4, avg(J.mc_map(f_4, _f143)))
			pass
		pass
	var _f144 = func(r_31 = null):
		return (r_31.get("rs") if r_31 is Dictionary else J.g(r_31, "rs"))
	var f_5 = J.mc_filter(J.mc_map(res, _f144), J.builtin("Boolean"))
	if J.t((float(f_5.size()) if f_5 is Array else J.length_(f_5))):
		var _f145 = func(k_5 = null):
			var _f146 = func(x_83 = null):
				return (J.gi(x_83, k_5) if J.t(J.gi(x_83, k_5)) else 0.0)
			return [k_5, avg(J.mc_map(f_5, _f146))]
		if gold_ is Dictionary: gold_["rs"] = J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_5[0] if f_5 is Array and f_5.size() > 0 else J.gi(f_5, 0.0))]), _f145)]), {"n": (float(f_5.size()) if f_5 is Array else J.length_(f_5))}])
		else: J.sk(gold_, "rs", J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_5[0] if f_5 is Array and f_5.size() > 0 else J.gi(f_5, 0.0))]), _f145)]), {"n": (float(f_5.size()) if f_5 is Array else J.length_(f_5))}]))
		pass
	var _f147 = func(r_32 = null):
		return (r_32.get("spk") if r_32 is Dictionary else J.g(r_32, "spk"))
	var f_6 = J.mc_filter(J.mc_map(res, _f147), J.builtin("Boolean"))
	if J.t((float(f_6.size()) if f_6 is Array else J.length_(f_6))):
		var _f148 = func(k_6 = null):
			return (not (k_6 is String and k_6 == "vil"))
		var _f149 = func(k_7 = null):
			var _f150 = func(x_84 = null):
				return (J.gi(x_84, k_7) if J.t(J.gi(x_84, k_7)) else 0.0)
			return [k_7, avg(J.mc_map(f_6, _f150))]
		var _f151 = func(x_85 = null):
			return J.ge((x_85.get("vb") if x_85 is Dictionary else J.g(x_85, "vb")), 2.0)
		if gold_ is Dictionary: gold_["spk"] = J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.mc_filter(J.call_static("Object", "keys", [(f_6[0] if f_6 is Array and f_6.size() > 0 else J.gi(f_6, 0.0))]), _f148), _f149)]), {"n": (float(f_6.size()) if f_6 is Array else J.length_(f_6)), "vb2": J.length_(J.mc_filter(f_6, _f151))}])
		else: J.sk(gold_, "spk", J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.mc_filter(J.call_static("Object", "keys", [(f_6[0] if f_6 is Array and f_6.size() > 0 else J.gi(f_6, 0.0))]), _f148), _f149)]), {"n": (float(f_6.size()) if f_6 is Array else J.length_(f_6)), "vb2": J.length_(J.mc_filter(f_6, _f151))}]))
		pass
	var _f152 = func(r_33 = null):
		return (r_33.get("sty") if r_33 is Dictionary else J.g(r_33, "sty"))
	var f_7 = J.mc_filter(J.mc_map(res, _f152), J.builtin("Boolean"))
	if J.t((float(f_7.size()) if f_7 is Array else J.length_(f_7))):
		var _f153 = func(k_8 = null):
			var _f154 = func(x_86 = null):
				return (J.gi(x_86, k_8) if J.t(J.gi(x_86, k_8)) else 0.0)
			return [k_8, avg(J.mc_map(f_7, _f154))]
		if gold_ is Dictionary: gold_["sty"] = J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_7[0] if f_7 is Array and f_7.size() > 0 else J.gi(f_7, 0.0))]), _f153)])
		else: J.sk(gold_, "sty", J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_7[0] if f_7 is Array and f_7.size() > 0 else J.gi(f_7, 0.0))]), _f153)]))
		pass
	var _f155 = func(r_34 = null):
		return (r_34.get("wx") if r_34 is Dictionary else J.g(r_34, "wx"))
	var f_8 = J.mc_filter(J.mc_map(res, _f155), J.builtin("Boolean"))
	if J.t((float(f_8.size()) if f_8 is Array else J.length_(f_8))):
		var _f156 = func(k_9 = null):
			var _f157 = func(x_87 = null):
				return (J.gi(x_87, k_9) if J.t(J.gi(x_87, k_9)) else 0.0)
			return [k_9, avg(J.mc_map(f_8, _f157))]
		if gold_ is Dictionary: gold_["wx"] = J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_8[0] if f_8 is Array and f_8.size() > 0 else J.gi(f_8, 0.0))]), _f156)])
		else: J.sk(gold_, "wx", J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_8[0] if f_8 is Array and f_8.size() > 0 else J.gi(f_8, 0.0))]), _f156)]))
		pass
	var _f158 = func(r_35 = null):
		return (r_35.get("gods2") if r_35 is Dictionary else J.g(r_35, "gods2"))
	var f_9 = J.mc_filter(J.mc_map(res, _f158), J.builtin("Boolean"))
	if J.t((float(f_9.size()) if f_9 is Array else J.length_(f_9))):
		if gold_ is Dictionary: gold_["gods2"] = {}
		else: J.sk(gold_, "gods2", {})
		for g_4 in J.iter(L_GamePantheon.GODS):
			var _f159 = func(x_88 = null):
				return J.eq((x_88.get("id") if x_88 is Dictionary else J.g(x_88, "id")), g_4)
			var L__1 = J.mc_filter(f_9, _f159)
			if J.t((float(L__1.size()) if L__1 is Array else J.length_(L__1))):
				var _f160 = func(x_89 = null):
					return (x_89.get("sp") if x_89 is Dictionary else J.g(x_89, "sp"))
				var _f161 = func(x_90 = null):
					return (x_90.get("pts") if x_90 is Dictionary else J.g(x_90, "pts"))
				J.si((gold_.get("gods2") if gold_ is Dictionary else J.g(gold_, "gods2")), g_4, {"sp": avg(J.mc_map(L__1, _f160)), "pts": avg(J.mc_map(L__1, _f161))})
				pass
			pass
		pass
	var _f162 = func(r_36 = null):
		return (r_36.get("marks") if r_36 is Dictionary else J.g(r_36, "marks"))
	var f_10 = J.mc_filter(J.mc_map(res, _f162), J.builtin("Boolean"))
	if J.t((float(f_10.size()) if f_10 is Array else J.length_(f_10))):
		if gold_ is Dictionary: gold_["marks"] = {}
		else: J.sk(gold_, "marks", {})
		for k_10 in J.iter(["av", "pit", "arch", "runes", "herald"]):
			var _f163 = func(x_91 = null):
				return J.gi(x_91, k_10)
			J.si((gold_.get("marks") if gold_ is Dictionary else J.g(gold_, "marks")), k_10, avg(J.mc_map(f_10, _f163)))
			pass
		pass
	var _f164 = func(r_37 = null):
		return (r_37.get("deep") if r_37 is Dictionary else J.g(r_37, "deep"))
	var f_11 = J.mc_filter(J.mc_map(res, _f164), J.builtin("Boolean"))
	if J.t((float(f_11.size()) if f_11 is Array else J.length_(f_11))):
		if gold_ is Dictionary: gold_["deep"] = {}
		else: J.sk(gold_, "deep", {})
		for k_11 in J.iter(["fold", "fw", "rv", "sig", "mile", "cl", "par", "hun"]):
			var _f165 = func(x_92 = null):
				return J.gi(x_92, k_11)
			J.si((gold_.get("deep") if gold_ is Dictionary else J.g(gold_, "deep")), k_11, avg(J.mc_map(f_11, _f165)))
			pass
		pass
	var _f166 = func(r_38 = null):
		return (r_38.get("dead") if r_38 is Dictionary else J.g(r_38, "dead"))
	var f_12 = J.mc_filter(J.mc_map(res, _f166), J.builtin("Boolean"))
	if J.t((float(f_12.size()) if f_12 is Array else J.length_(f_12))):
		if gold_ is Dictionary: gold_["dead"] = {}
		else: J.sk(gold_, "dead", {})
		for k_12 in J.iter(["sp", "rest", "study", "rp", "mile", "known", "kb", "lost"]):
			var _f167 = func(x_93 = null):
				return J.gi(x_93, k_12)
			J.si((gold_.get("dead") if gold_ is Dictionary else J.g(gold_, "dead")), k_12, avg(J.mc_map(f_12, _f167)))
			pass
		pass
	var _f168 = func(r_39 = null):
		return (r_39.get("fights") if r_39 is Dictionary else J.g(r_39, "fights"))
	var f_13 = J.mc_filter(J.mc_map(res, _f168), J.builtin("Boolean"))
	if J.t((float(f_13.size()) if f_13 is Array else J.length_(f_13))):
		var _f169 = func(k_13 = null):
			var _f170 = func(a_25 = null, x_94 = null):
				return J.add(a_25, (J.gi(x_94, k_13) if J.t(J.gi(x_94, k_13)) else 0.0))
			return J.mc_reduce(f_13, _f170, 0.0)
		var s = _f169
		if gold_ is Dictionary: gold_["fights"] = {"pg": J.div(J.n(J.fcall(s, ["pg"])), (float(f_13.size()) if f_13 is Array else J.length_(f_13))), "r2": J.div(J.n(J.fcall(s, ["r2"])), (float(f_13.size()) if f_13 is Array else J.length_(f_13))), "bn": J.div(J.n(J.fcall(s, ["bn"])), (float(f_13.size()) if f_13 is Array else J.length_(f_13))), "court": J.div(J.n(J.fcall(s, ["court"])), (float(f_13.size()) if f_13 is Array else J.length_(f_13))), "waveT": (J.div(J.n(J.fcall(s, ["swT"])), J.n(J.fcall(s, ["sw"]))) if J.t(J.fcall(s, ["sw"])) else 0.0), "bbT": (J.div(J.n(J.fcall(s, ["bbT"])), J.n(J.fcall(s, ["bb"]))) if J.t(J.fcall(s, ["bb"])) else 0.0), "ph": J.div(J.n(J.fcall(s, ["ph"])), (float(f_13.size()) if f_13 is Array else J.length_(f_13)))}
		else: J.sk(gold_, "fights", {"pg": J.div(J.n(J.fcall(s, ["pg"])), (float(f_13.size()) if f_13 is Array else J.length_(f_13))), "r2": J.div(J.n(J.fcall(s, ["r2"])), (float(f_13.size()) if f_13 is Array else J.length_(f_13))), "bn": J.div(J.n(J.fcall(s, ["bn"])), (float(f_13.size()) if f_13 is Array else J.length_(f_13))), "court": J.div(J.n(J.fcall(s, ["court"])), (float(f_13.size()) if f_13 is Array else J.length_(f_13))), "waveT": (J.div(J.n(J.fcall(s, ["swT"])), J.n(J.fcall(s, ["sw"]))) if J.t(J.fcall(s, ["sw"])) else 0.0), "bbT": (J.div(J.n(J.fcall(s, ["bbT"])), J.n(J.fcall(s, ["bb"]))) if J.t(J.fcall(s, ["bb"])) else 0.0), "ph": J.div(J.n(J.fcall(s, ["ph"])), (float(f_13.size()) if f_13 is Array else J.length_(f_13)))})
		pass
	var _f171 = func(r_40 = null):
		return (r_40.get("cyc") if r_40 is Dictionary else J.g(r_40, "cyc"))
	var f_14 = J.mc_filter(J.mc_map(res, _f171), J.builtin("Boolean"))
	if J.t((float(f_14.size()) if f_14 is Array else J.length_(f_14))):
		var _f172 = func(L__2 = null):
			var o_2 = {}
			var _f173 = func(k_14 = null):
				var _t174 = J.add((J.gi(o_2, k_14) if J.t(J.gi(o_2, k_14)) else 0.0), 1.0)
				J.si(o_2, k_14, _t174)
				return _t174
			J.mc_forEach(L__2, _f173)
			return o_2
		var cnt = _f172
		var _f175 = func(x_95 = null):
			return (x_95.get("rw") if x_95 is Dictionary else J.g(x_95, "rw"))
		var rw = J.mc_filter(J.mc_map(f_14, _f175), J.builtin("Boolean"))
		var _f176 = func(x_96 = null):
			return (x_96.get("ngp") if x_96 is Dictionary else J.g(x_96, "ngp"))
		var _f177 = func(x_97 = null):
			return (x_97.get("rules") if x_97 is Dictionary else J.g(x_97, "rules"))
		var _f178 = func(x_98 = null):
			return (x_98.get("carry") if x_98 is Dictionary else J.g(x_98, "carry"))
		var _f179 = func(x_99 = null):
			return ((x_99.get("ending") if x_99 is Dictionary else J.g(x_99, "ending")) if J.t((x_99.get("ending") if x_99 is Dictionary else J.g(x_99, "ending"))) else "plain")
		var _f180 = func(a_26 = null, x_100 = null):
			return J.add(a_26, (x_100.get("n") if x_100 is Dictionary else J.g(x_100, "n")))
		var _f181 = func(a_27 = null, x_101 = null):
			return J.add(a_27, (x_101.get("c") if x_101 is Dictionary else J.g(x_101, "c")))
		var _f182 = func(x_102 = null):
			return (x_102.get("g") if x_102 is Dictionary else J.g(x_102, "g"))
		if gold_ is Dictionary: gold_["cyc"] = {"n": (float(f_14.size()) if f_14 is Array else J.length_(f_14)), "c": J.g((f_14[0] if f_14 is Array and f_14.size() > 0 else J.gi(f_14, 0.0)), "c"), "ngp": avg(J.mc_map(f_14, _f176)), "rules": J.fcall(cnt, [J.mcall([], "concat", J.concat_all([J.to_array(J.mc_map(f_14, _f177))]))]), "carry": J.fcall(cnt, [J.mcall([], "concat", J.concat_all([J.to_array(J.mc_map(f_14, _f178))]))]), "end": J.fcall(cnt, [J.mc_map(f_14, _f179)]), "rwN": J.mc_reduce(rw, _f180, 0.0), "rwC": J.mc_reduce(rw, _f181, 0.0), "rwG": J.fcall(cnt, [J.mc_map(rw, _f182)])}
		else: J.sk(gold_, "cyc", {"n": (float(f_14.size()) if f_14 is Array else J.length_(f_14)), "c": J.g((f_14[0] if f_14 is Array and f_14.size() > 0 else J.gi(f_14, 0.0)), "c"), "ngp": avg(J.mc_map(f_14, _f176)), "rules": J.fcall(cnt, [J.mcall([], "concat", J.concat_all([J.to_array(J.mc_map(f_14, _f177))]))]), "carry": J.fcall(cnt, [J.mcall([], "concat", J.concat_all([J.to_array(J.mc_map(f_14, _f178))]))]), "end": J.fcall(cnt, [J.mc_map(f_14, _f179)]), "rwN": J.mc_reduce(rw, _f180, 0.0), "rwC": J.mc_reduce(rw, _f181, 0.0), "rwG": J.fcall(cnt, [J.mc_map(rw, _f182)])})
		pass
	var _f183 = func(r_41 = null):
		return (r_41.get("pace") if r_41 is Dictionary else J.g(r_41, "pace"))
	var f_15 = J.mc_filter(J.mc_map(res, _f183), J.builtin("Boolean"))
	if J.t((float(f_15.size()) if f_15 is Array else J.length_(f_15))):
		var _f184 = func(a_28 = null):
			var _f185 = func(x_103 = null, y_3 = null):
				return (J.n(x_103) - J.n(y_3))
			a_28 = J.mc_sort(J.mc_slice(a_28), _f185)
			return (J.gi(a_28, J.m_floor(J.div((float(a_28.size()) if a_28 is Array else J.length_(a_28)), 2.0))) if J.t((float(a_28.size()) if a_28 is Array else J.length_(a_28))) else 0.0)
		var med_1 = _f184
		var _f186 = func(x_104 = null):
			return (x_104.get("d1") if x_104 is Dictionary else J.g(x_104, "d1"))
		var _f187 = func(x_105 = null):
			return (x_105.get("mx") if x_105 is Dictionary else J.g(x_105, "mx"))
		var _f188 = func(a_29 = null, x_106 = null):
			return J.add(a_29, (x_106.get("fs2") if x_106 is Dictionary else J.g(x_106, "fs2")))
		var _f189 = func(a_30 = null, x_107 = null):
			return J.add(a_30, (x_107.get("ab") if x_107 is Dictionary else J.g(x_107, "ab")))
		var _f190 = func(x_108 = null):
			return (x_108.get("rbD") if x_108 is Dictionary else J.g(x_108, "rbD"))
		var _f191 = func(a_31 = null, x_109 = null):
			return J.add(a_31, (1.0 if J.gt((x_109.get("rbWo") if x_109 is Dictionary else J.g(x_109, "rbWo")), 0.0) else 0.0))
		var _f192 = func(a_32 = null, x_110 = null):
			return J.add(a_32, (x_110.get("rbD") if x_110 is Dictionary else J.g(x_110, "rbD")))
		if gold_ is Dictionary: gold_["pace"] = {"d1": avg(J.mc_map(f_15, _f186)), "mx": avg(J.mc_map(f_15, _f187)), "n": (float(f_15.size()) if f_15 is Array else J.length_(f_15)), "fs2": J.mc_reduce(f_15, _f188, 0.0), "ab": J.mc_reduce(f_15, _f189, 0.0), "rbWo": J.mc_reduce(J.mc_filter(f_15, _f190), _f191, 0.0), "rbD": J.mc_reduce(f_15, _f192, 0.0), "u": {}}
		else: J.sk(gold_, "pace", {"d1": avg(J.mc_map(f_15, _f186)), "mx": avg(J.mc_map(f_15, _f187)), "n": (float(f_15.size()) if f_15 is Array else J.length_(f_15)), "fs2": J.mc_reduce(f_15, _f188, 0.0), "ab": J.mc_reduce(f_15, _f189, 0.0), "rbWo": J.mc_reduce(J.mc_filter(f_15, _f190), _f191, 0.0), "rbD": J.mc_reduce(f_15, _f192, 0.0), "u": {}})
		for u in J.iter(L_GamePacing.UNLOCK):
			var _f193 = func(x_111 = null):
				return J.gi((x_111.get("u") if x_111 is Dictionary else J.g(x_111, "u")), (u.get("id") if u is Dictionary else J.g(u, "id")))
			var d_5 = J.mc_filter(J.mc_map(f_15, _f193), J.builtin("Boolean"))
			if J.t((float(d_5.size()) if d_5 is Array else J.length_(d_5))):
				J.si(J.g((gold_.get("pace") if gold_ is Dictionary else J.g(gold_, "pace")), "u"), (u.get("id") if u is Dictionary else J.g(u, "id")), [J.fcall(med_1, [d_5]), (float(d_5.size()) if d_5 is Array else J.length_(d_5))])
				pass
			pass
		pass
	var _f194 = func(r_42 = null):
		return (r_42.get("cuts") if r_42 is Dictionary else J.g(r_42, "cuts"))
	var f_16 = J.mc_filter(J.mc_map(res, _f194), J.builtin("Boolean"))
	if J.t((float(f_16.size()) if f_16 is Array else J.length_(f_16))):
		if gold_ is Dictionary: gold_["cuts"] = {}
		else: J.sk(gold_, "cuts", {})
		for k_15 in J.iter(["abbey", "reg", "rel", "wx", "heat", "nights", "won"]):
			var _f195 = func(x_112 = null):
				return J.gi(x_112, k_15)
			J.si((gold_.get("cuts") if gold_ is Dictionary else J.g(gold_, "cuts")), k_15, avg(J.mc_map(f_16, _f195)))
			pass
		pass
	var _f196 = func(r_43 = null):
		return (r_43.get("succ") if r_43 is Dictionary else J.g(r_43, "succ"))
	var f_17 = J.mc_filter(J.mc_map(res, _f196), J.builtin("Boolean"))
	if J.t((float(f_17.size()) if f_17 is Array else J.length_(f_17))):
		var _f197 = func(k_16 = null):
			var _f198 = func(x_113 = null):
				return (J.gi(x_113, k_16) if J.t(J.gi(x_113, k_16)) else 0.0)
			return [k_16, avg(J.mc_map(f_17, _f198))]
		if gold_ is Dictionary: gold_["succ"] = J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_17[0] if f_17 is Array and f_17.size() > 0 else J.gi(f_17, 0.0))]), _f197)])
		else: J.sk(gold_, "succ", J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_17[0] if f_17 is Array and f_17.size() > 0 else J.gi(f_17, 0.0))]), _f197)]))
		pass
	var _f199 = func(r_44 = null):
		return (r_44.get("purse") if r_44 is Dictionary else J.g(r_44, "purse"))
	var f_18 = J.mc_filter(J.mc_map(res, _f199), J.builtin("Boolean"))
	if J.t((float(f_18.size()) if f_18 is Array else J.length_(f_18))):
		var _f200 = func(k_17 = null):
			var _f201 = func(x_114 = null):
				return (J.gi(x_114, k_17) if J.t(J.gi(x_114, k_17)) else 0.0)
			return [k_17, avg(J.mc_map(f_18, _f201))]
		if gold_ is Dictionary: gold_["purse"] = J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_18[0] if f_18 is Array and f_18.size() > 0 else J.gi(f_18, 0.0))]), _f200)]), {"n": (float(f_18.size()) if f_18 is Array else J.length_(f_18))}])
		else: J.sk(gold_, "purse", J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_18[0] if f_18 is Array and f_18.size() > 0 else J.gi(f_18, 0.0))]), _f200)]), {"n": (float(f_18.size()) if f_18 is Array else J.length_(f_18))}]))
		pass
	var _f202 = func(r_45 = null):
		return (r_45.get("inq") if r_45 is Dictionary else J.g(r_45, "inq"))
	var f_19 = J.mc_filter(J.mc_map(res, _f202), J.builtin("Boolean"))
	if J.t((float(f_19.size()) if f_19 is Array else J.length_(f_19))):
		var _f203 = func(k_18 = null):
			var _f204 = func(x_115 = null):
				return (J.gi(x_115, k_18) if J.t(J.gi(x_115, k_18)) else 0.0)
			return [k_18, avg(J.mc_map(f_19, _f204))]
		if gold_ is Dictionary: gold_["inq"] = J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_19[0] if f_19 is Array and f_19.size() > 0 else J.gi(f_19, 0.0))]), _f203)]), {"n": (float(f_19.size()) if f_19 is Array else J.length_(f_19))}])
		else: J.sk(gold_, "inq", J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_19[0] if f_19 is Array and f_19.size() > 0 else J.gi(f_19, 0.0))]), _f203)]), {"n": (float(f_19.size()) if f_19 is Array else J.length_(f_19))}]))
		pass
	var _f205 = func(r_46 = null):
		return (r_46.get("crypt") if r_46 is Dictionary else J.g(r_46, "crypt"))
	var f_20 = J.mc_filter(J.mc_map(res, _f205), J.builtin("Boolean"))
	if J.t((float(f_20.size()) if f_20 is Array else J.length_(f_20))):
		var _f206 = func(k_19 = null):
			var _f207 = func(x_116 = null):
				return (J.gi(x_116, k_19) if J.t(J.gi(x_116, k_19)) else 0.0)
			return [k_19, avg(J.mc_map(f_20, _f207))]
		if gold_ is Dictionary: gold_["crypt"] = J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_20[0] if f_20 is Array and f_20.size() > 0 else J.gi(f_20, 0.0))]), _f206)]), {"n": (float(f_20.size()) if f_20 is Array else J.length_(f_20))}])
		else: J.sk(gold_, "crypt", J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_20[0] if f_20 is Array and f_20.size() > 0 else J.gi(f_20, 0.0))]), _f206)]), {"n": (float(f_20.size()) if f_20 is Array else J.length_(f_20))}]))
		pass
	var _f208 = func(r_47 = null):
		return (r_47.get("scar") if r_47 is Dictionary else J.g(r_47, "scar"))
	var f_21 = J.mc_filter(J.mc_map(res, _f208), J.builtin("Boolean"))
	if J.t((float(f_21.size()) if f_21 is Array else J.length_(f_21))):
		var _f209 = func(k_20 = null):
			var _f210 = func(x_117 = null):
				return (J.gi(x_117, k_20) if J.t(J.gi(x_117, k_20)) else 0.0)
			return [k_20, avg(J.mc_map(f_21, _f210))]
		if gold_ is Dictionary: gold_["scar"] = J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_21[0] if f_21 is Array and f_21.size() > 0 else J.gi(f_21, 0.0))]), _f209)]), {"n": (float(f_21.size()) if f_21 is Array else J.length_(f_21))}])
		else: J.sk(gold_, "scar", J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_21[0] if f_21 is Array and f_21.size() > 0 else J.gi(f_21, 0.0))]), _f209)]), {"n": (float(f_21.size()) if f_21 is Array else J.length_(f_21))}]))
		pass
	var _f211 = func(r_48 = null):
		return (r_48.get("pit") if r_48 is Dictionary else J.g(r_48, "pit"))
	var f_22 = J.mc_filter(J.mc_map(res, _f211), J.builtin("Boolean"))
	if J.t((float(f_22.size()) if f_22 is Array else J.length_(f_22))):
		var _f212 = func(k_21 = null):
			var _f213 = func(x_118 = null):
				return (J.gi(x_118, k_21) if J.t(J.gi(x_118, k_21)) else 0.0)
			return [k_21, avg(J.mc_map(f_22, _f213))]
		var _f214 = func(x_119 = null):
			return J.g(x_119, "gold")
		var _f215 = func(x_120 = null):
			return J.g(x_120, "gold")
		var _f216 = func(x_121 = null):
			return J.g(x_121, "gold")
		if gold_ is Dictionary: gold_["pit"] = J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_22[0] if f_22 is Array and f_22.size() > 0 else J.gi(f_22, 0.0))]), _f212)]), {"n": (float(f_22.size()) if f_22 is Array else J.length_(f_22)), "gold": avg(J.mc_map(J.mc_filter(f_22, _f214), _f215)), "goldN": J.length_(J.mc_filter(f_22, _f216))}])
		else: J.sk(gold_, "pit", J.call_static("Object", "assign", [J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_22[0] if f_22 is Array and f_22.size() > 0 else J.gi(f_22, 0.0))]), _f212)]), {"n": (float(f_22.size()) if f_22 is Array else J.length_(f_22)), "gold": avg(J.mc_map(J.mc_filter(f_22, _f214), _f215)), "goldN": J.length_(J.mc_filter(f_22, _f216))}]))
		pass
	var _f217 = func(r_49 = null):
		return (r_49.get("spirit") if r_49 is Dictionary else J.g(r_49, "spirit"))
	var f_23 = J.mc_filter(J.mc_map(res, _f217), J.builtin("Boolean"))
	if J.t((float(f_23.size()) if f_23 is Array else J.length_(f_23))):
		var _f218 = func(k_22 = null):
			var _f219 = func(x_122 = null):
				return (J.gi(x_122, k_22) if J.t(J.gi(x_122, k_22)) else 0.0)
			return [k_22, avg(J.mc_map(f_23, _f219))]
		if gold_ is Dictionary: gold_["spirit"] = J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_23[0] if f_23 is Array and f_23.size() > 0 else J.gi(f_23, 0.0))]), _f218)])
		else: J.sk(gold_, "spirit", J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "keys", [(f_23[0] if f_23 is Array and f_23.size() > 0 else J.gi(f_23, 0.0))]), _f218)]))
		pass
	var _f220 = func(r_50 = null):
		return (r_50.get("appr") if r_50 is Dictionary else J.g(r_50, "appr"))
	var f_24 = J.mc_filter(J.mc_map(res, _f220), J.builtin("Boolean"))
	if J.t((float(f_24.size()) if f_24 is Array else J.length_(f_24))):
		var _f221 = func(x_123 = null):
			return (x_123.get("rec") if x_123 is Dictionary else J.g(x_123, "rec"))
		var _f222 = func(x_124 = null):
			return (x_124.get("n") if x_124 is Dictionary else J.g(x_124, "n"))
		var _f223 = func(x_125 = null):
			return (x_125.get("lv") if x_125 is Dictionary else J.g(x_125, "lv"))
		var _f224 = func(x_126 = null):
			return (x_126.get("tasks") if x_126 is Dictionary else J.g(x_126, "tasks"))
		var _f225 = func(x_127 = null):
			return (x_127.get("wins") if x_127 is Dictionary else J.g(x_127, "wins"))
		var _f226 = func(x_128 = null):
			return (x_128.get("lost") if x_128 is Dictionary else J.g(x_128, "lost"))
		var _f227 = func(x_129 = null):
			return (x_129.get("left") if x_129 is Dictionary else J.g(x_129, "left"))
		var _f228 = func(x_130 = null):
			return (x_130.get("held") if x_130 is Dictionary else J.g(x_130, "held"))
		var _f229 = func(x_131 = null):
			return (x_131.get("raised") if x_131 is Dictionary else J.g(x_131, "raised"))
		var _f230 = func(x_132 = null):
			return (x_132.get("army") if x_132 is Dictionary else J.g(x_132, "army"))
		var _f231 = func(x_133 = null):
			return (x_133.get("d") if x_133 is Dictionary else J.g(x_133, "d"))
		var _f232 = func(x_134 = null):
			return ((x_134.get("ord") if x_134 is Dictionary else J.g(x_134, "ord")) if J.t((x_134.get("ord") if x_134 is Dictionary else J.g(x_134, "ord"))) else 0.0)
		var _f233 = func(x_135 = null):
			return ((x_135.get("dev") if x_135 is Dictionary else J.g(x_135, "dev")) if J.t((x_135.get("dev") if x_135 is Dictionary else J.g(x_135, "dev"))) else 0.0)
		var _f234 = func(x_136 = null):
			return ((x_136.get("def") if x_136 is Dictionary else J.g(x_136, "def")) if J.t((x_136.get("def") if x_136 is Dictionary else J.g(x_136, "def"))) else 0.0)
		var _f235 = func(x_137 = null):
			return ((x_137.get("grd") if x_137 is Dictionary else J.g(x_137, "grd")) if J.t((x_137.get("grd") if x_137 is Dictionary else J.g(x_137, "grd"))) else 0.0)
		var _f236 = func(x_138 = null):
			return ((x_138.get("turn") if x_138 is Dictionary else J.g(x_138, "turn")) if J.t((x_138.get("turn") if x_138 is Dictionary else J.g(x_138, "turn"))) else 0.0)
		if gold_ is Dictionary: gold_["appr"] = {"rec": avg(J.mc_map(f_24, _f221)), "n": avg(J.mc_map(f_24, _f222)), "lv": avg(J.mc_map(f_24, _f223)), "tasks": avg(J.mc_map(f_24, _f224)), "wins": avg(J.mc_map(f_24, _f225)), "lost": avg(J.mc_map(f_24, _f226)), "left": avg(J.mc_map(f_24, _f227)), "held": avg(J.mc_map(f_24, _f228)), "raised": avg(J.mc_map(f_24, _f229)), "army": avg(J.mc_map(f_24, _f230)), "d": avg(J.mc_map(f_24, _f231)), "ord": avg(J.mc_map(f_24, _f232)), "dev": avg(J.mc_map(f_24, _f233)), "def": avg(J.mc_map(f_24, _f234)), "grd": avg(J.mc_map(f_24, _f235)), "turn": avg(J.mc_map(f_24, _f236))}
		else: J.sk(gold_, "appr", {"rec": avg(J.mc_map(f_24, _f221)), "n": avg(J.mc_map(f_24, _f222)), "lv": avg(J.mc_map(f_24, _f223)), "tasks": avg(J.mc_map(f_24, _f224)), "wins": avg(J.mc_map(f_24, _f225)), "lost": avg(J.mc_map(f_24, _f226)), "left": avg(J.mc_map(f_24, _f227)), "held": avg(J.mc_map(f_24, _f228)), "raised": avg(J.mc_map(f_24, _f229)), "army": avg(J.mc_map(f_24, _f230)), "d": avg(J.mc_map(f_24, _f231)), "ord": avg(J.mc_map(f_24, _f232)), "dev": avg(J.mc_map(f_24, _f233)), "def": avg(J.mc_map(f_24, _f234)), "grd": avg(J.mc_map(f_24, _f235)), "turn": avg(J.mc_map(f_24, _f236))})
		pass
	var _f237 = func(r_51 = null):
		return (r_51.get("garden") if r_51 is Dictionary else J.g(r_51, "garden"))
	var f_25 = J.mc_filter(J.mc_map(res, _f237), J.builtin("Boolean"))
	if J.t((float(f_25.size()) if f_25 is Array else J.length_(f_25))):
		var _f238 = func(x_139 = null):
			return (x_139.get("pl") if x_139 is Dictionary else J.g(x_139, "pl"))
		var _f239 = func(x_140 = null):
			return (x_140.get("r") if x_140 is Dictionary else J.g(x_140, "r"))
		var _f240 = func(x_141 = null):
			return (x_141.get("rot") if x_141 is Dictionary else J.g(x_141, "rot"))
		var _f241 = func(x_142 = null):
			return (x_142.get("gr") if x_142 is Dictionary else J.g(x_142, "gr"))
		var _f242 = func(x_143 = null):
			return (x_143.get("fz") if x_143 is Dictionary else J.g(x_143, "fz"))
		var _f243 = func(x_144 = null):
			return (x_144.get("all") if x_144 is Dictionary else J.g(x_144, "all"))
		if gold_ is Dictionary: gold_["garden"] = {"pl": avg(J.mc_map(f_25, _f238)), "r": avg(J.mc_map(f_25, _f239)), "rot": avg(J.mc_map(f_25, _f240)), "gr": avg(J.mc_map(f_25, _f241)), "fz": avg(J.mc_map(f_25, _f242)), "all": avg(J.mc_map(f_25, _f243))}
		else: J.sk(gold_, "garden", {"pl": avg(J.mc_map(f_25, _f238)), "r": avg(J.mc_map(f_25, _f239)), "rot": avg(J.mc_map(f_25, _f240)), "gr": avg(J.mc_map(f_25, _f241)), "fz": avg(J.mc_map(f_25, _f242)), "all": avg(J.mc_map(f_25, _f243))})
		pass
	var _f244 = func(r_52 = null):
		return (r_52.get("lines") if r_52 is Dictionary else J.g(r_52, "lines"))
	var f_26 = J.mc_filter(J.mc_map(res, _f244), J.builtin("Boolean"))
	if J.t((float(f_26.size()) if f_26 is Array else J.length_(f_26))):
		var _f245 = func(x_145 = null):
			return (x_145.get("anc") if x_145 is Dictionary else J.g(x_145, "anc"))
		var _f246 = func(x_146 = null):
			return (x_146.get("ret") if x_146 is Dictionary else J.g(x_146, "ret"))
		var _f247 = func(x_147 = null):
			return (x_147.get("tr") if x_147 is Dictionary else J.g(x_147, "tr"))
		var _f248 = func(x_148 = null):
			return (x_148.get("mk") if x_148 is Dictionary else J.g(x_148, "mk"))
		var _f249 = func(x_149 = null):
			return (x_149.get("kinds") if x_149 is Dictionary else J.g(x_149, "kinds"))
		var _f250 = func(x_150 = null):
			return (x_150.get("top") if x_150 is Dictionary else J.g(x_150, "top"))
		var _f251 = func(x_151 = null):
			return (x_151.get("lin") if x_151 is Dictionary else J.g(x_151, "lin"))
		if gold_ is Dictionary: gold_["lines"] = {"anc": avg(J.mc_map(f_26, _f245)), "ret": avg(J.mc_map(f_26, _f246)), "tr": avg(J.mc_map(f_26, _f247)), "mk": avg(J.mc_map(f_26, _f248)), "kinds": avg(J.mc_map(f_26, _f249)), "top": avg(J.mc_map(f_26, _f250)), "lin": avg(J.mc_map(f_26, _f251))}
		else: J.sk(gold_, "lines", {"anc": avg(J.mc_map(f_26, _f245)), "ret": avg(J.mc_map(f_26, _f246)), "tr": avg(J.mc_map(f_26, _f247)), "mk": avg(J.mc_map(f_26, _f248)), "kinds": avg(J.mc_map(f_26, _f249)), "top": avg(J.mc_map(f_26, _f250)), "lin": avg(J.mc_map(f_26, _f251))})
		pass
	var _f252 = func(r_53 = null):
		return (r_53.get("cons") if r_53 is Dictionary else J.g(r_53, "cons"))
	var f_27 = J.mc_filter(J.mc_map(res, _f252), J.builtin("Boolean"))
	if J.t((float(f_27.size()) if f_27 is Array else J.length_(f_27))):
		var _f253 = func(x_152 = null):
			return (x_152.get("n") if x_152 is Dictionary else J.g(x_152, "n"))
		var b_3 = J.mc_filter(f_27, _f253)
		var _f254 = func(x_153 = null):
			return ((x_153.get("evo") if x_153 is Dictionary else J.g(x_153, "evo")) if J.t((x_153.get("evo") if x_153 is Dictionary else J.g(x_153, "evo"))) else 0.0)
		var _f255 = func(x_154 = null):
			return ((x_154.get("st") if x_154 is Dictionary else J.g(x_154, "st")) if J.t((x_154.get("st") if x_154 is Dictionary else J.g(x_154, "st"))) else 0.0)
		var _f256 = func(x_155 = null):
			return (x_155.get("n") if x_155 is Dictionary else J.g(x_155, "n"))
		var _f257 = func(x_156 = null):
			return (x_156.get("own") if x_156 is Dictionary else J.g(x_156, "own"))
		var _f258 = func(x_157 = null):
			return (x_157.get("br") if x_157 is Dictionary else J.g(x_157, "br"))
		var _f259 = func(x_158 = null):
			return (x_158.get("rep") if x_158 is Dictionary else J.g(x_158, "rep"))
		var _f260 = func(x_159 = null):
			return (x_159.get("sewn") if x_159 is Dictionary else J.g(x_159, "sewn"))
		var _f261 = func(x_160 = null):
			return (x_160.get("d") if x_160 is Dictionary else J.g(x_160, "d"))
		var _f262 = func(x_161 = null):
			return (x_161.get("lv") if x_161 is Dictionary else J.g(x_161, "lv"))
		var _f263 = func(x_162 = null):
			return (x_162.get("hc") if x_162 is Dictionary else J.g(x_162, "hc"))
		if gold_ is Dictionary: gold_["cons"] = {"evo": avg(J.mc_map(f_27, _f254)), "st": avg(J.mc_map(f_27, _f255)), "built": avg(J.mc_map(f_27, _f256)), "own": avg(J.mc_map(f_27, _f257)), "br": avg(J.mc_map(f_27, _f258)), "rep": avg(J.mc_map(f_27, _f259)), "sewn": avg(J.mc_map(f_27, _f260)), "any": ((J.s((float(b_3.size()) if b_3 is Array else J.length_(b_3))) + "/") + J.s((float(f_27.size()) if f_27 is Array else J.length_(f_27)))), "d": (avg(J.mc_map(b_3, _f261)) if J.t((float(b_3.size()) if b_3 is Array else J.length_(b_3))) else 0.0), "lv": avg(J.mc_map(f_27, _f262)), "hc": avg(J.mc_map(f_27, _f263))}
		else: J.sk(gold_, "cons", {"evo": avg(J.mc_map(f_27, _f254)), "st": avg(J.mc_map(f_27, _f255)), "built": avg(J.mc_map(f_27, _f256)), "own": avg(J.mc_map(f_27, _f257)), "br": avg(J.mc_map(f_27, _f258)), "rep": avg(J.mc_map(f_27, _f259)), "sewn": avg(J.mc_map(f_27, _f260)), "any": ((J.s((float(b_3.size()) if b_3 is Array else J.length_(b_3))) + "/") + J.s((float(f_27.size()) if f_27 is Array else J.length_(f_27)))), "d": (avg(J.mc_map(b_3, _f261)) if J.t((float(b_3.size()) if b_3 is Array else J.length_(b_3))) else 0.0), "lv": avg(J.mc_map(f_27, _f262)), "hc": avg(J.mc_map(f_27, _f263))})
		pass
	var _f264 = func(r_54 = null):
		return (r_54.get("phyl") if r_54 is Dictionary else J.g(r_54, "phyl"))
	var f_28 = J.mc_filter(J.mc_map(res, _f264), J.builtin("Boolean"))
	if J.t((float(f_28.size()) if f_28 is Array else J.length_(f_28))):
		var _f265 = func(x_163 = null):
			return (x_163.get("bd") if x_163 is Dictionary else J.g(x_163, "bd"))
		var b_4 = J.mc_filter(f_28, _f265)
		var _f266 = func(x_164 = null):
			return (x_164.get("c") if x_164 is Dictionary else J.g(x_164, "c"))
		var _f267 = func(x_165 = null):
			return (x_165.get("top") if x_165 is Dictionary else J.g(x_165, "top"))
		var _f268 = func(x_166 = null):
			return (x_166.get("bd") if x_166 is Dictionary else J.g(x_166, "bd"))
		var _f269 = func(x_167 = null):
			return (x_167.get("c50") if x_167 is Dictionary else J.g(x_167, "c50"))
		var _f270 = func(x_168 = null):
			return (x_168.get("c50") if x_168 is Dictionary else J.g(x_168, "c50"))
		var _f271 = func(x_169 = null):
			return (x_169.get("at50") if x_169 is Dictionary else J.g(x_169, "at50"))
		var _f272 = func(x_170 = null):
			return (x_170.get("door") if x_170 is Dictionary else J.g(x_170, "door"))
		var _f273 = func(x_171 = null):
			return (x_171.get("hun") if x_171 is Dictionary else J.g(x_171, "hun"))
		var _f274 = func(x_172 = null):
			return (x_172.get("fed") if x_172 is Dictionary else J.g(x_172, "fed"))
		var _f275 = func(x_173 = null):
			return (x_173.get("named") if x_173 is Dictionary else J.g(x_173, "named"))
		var _f276 = func(x_174 = null):
			return (x_174.get("cf") if x_174 is Dictionary else J.g(x_174, "cf"))
		var _f277 = func(o_3 = null, x_175 = null):
			if J.t((x_175.get("fk") if x_175 is Dictionary else J.g(x_175, "fk"))):
				J.si(o_3, (x_175.get("fk") if x_175 is Dictionary else J.g(x_175, "fk")), J.add((J.gi(o_3, (x_175.get("fk") if x_175 is Dictionary else J.g(x_175, "fk"))) if J.t(J.gi(o_3, (x_175.get("fk") if x_175 is Dictionary else J.g(x_175, "fk")))) else 0.0), 1.0))
				pass
			return o_3
		var _f278 = func(_p0 = null):
			var k_23 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var n = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return ((J.s(k_23) + " ") + J.s(n))
		var _t279 = J.mc_join(J.mc_map(J.call_static("Object", "entries", [J.mc_reduce(f_28, _f277, {})]), _f278), ", ")
		var _f280 = func(x_176 = null):
			return (x_176.get("fd") if x_176 is Dictionary else J.g(x_176, "fd"))
		var _f281 = func(x_177 = null):
			return (x_177.get("fd") if x_177 is Dictionary else J.g(x_177, "fd"))
		var _f282 = func(x_178 = null):
			return J.ge((x_178.get("fst") if x_178 is Dictionary else J.g(x_178, "fst")), 2.0)
		var _f283 = func(x_179 = null):
			return (x_179.get("apo") if x_179 is Dictionary else J.g(x_179, "apo"))
		if gold_ is Dictionary: gold_["phyl"] = {"c": avg(J.mc_map(f_28, _f266)), "top": avg(J.mc_map(f_28, _f267)), "bound": ((J.s((float(b_4.size()) if b_4 is Array else J.length_(b_4))) + "/") + J.s((float(f_28.size()) if f_28 is Array else J.length_(f_28)))), "bd": (avg(J.mc_map(b_4, _f268)) if J.t((float(b_4.size()) if b_4 is Array else J.length_(b_4))) else 0.0), "c50": avg(J.mc_map(J.mc_filter(f_28, _f269), _f270)), "at50": avg(J.mc_map(f_28, _f271)), "door": avg(J.mc_map(f_28, _f272)), "hun": avg(J.mc_map(f_28, _f273)), "fed": avg(J.mc_map(f_28, _f274)), "named": J.length_(J.mc_filter(f_28, _f275)), "cf": avg(J.mc_map(f_28, _f276)), "forms": (_t279 if (_t279 is Array or _t279 is Dictionary or (_t279 and _t279 == _t279)) else "none"), "fd": avg(J.mc_map(J.mc_filter(f_28, _f280), _f281)), "st2": J.length_(J.mc_filter(f_28, _f282)), "apo": avg(J.mc_map(f_28, _f283))}
		else: J.sk(gold_, "phyl", {"c": avg(J.mc_map(f_28, _f266)), "top": avg(J.mc_map(f_28, _f267)), "bound": ((J.s((float(b_4.size()) if b_4 is Array else J.length_(b_4))) + "/") + J.s((float(f_28.size()) if f_28 is Array else J.length_(f_28)))), "bd": (avg(J.mc_map(b_4, _f268)) if J.t((float(b_4.size()) if b_4 is Array else J.length_(b_4))) else 0.0), "c50": avg(J.mc_map(J.mc_filter(f_28, _f269), _f270)), "at50": avg(J.mc_map(f_28, _f271)), "door": avg(J.mc_map(f_28, _f272)), "hun": avg(J.mc_map(f_28, _f273)), "fed": avg(J.mc_map(f_28, _f274)), "named": J.length_(J.mc_filter(f_28, _f275)), "cf": avg(J.mc_map(f_28, _f276)), "forms": (_t279 if (_t279 is Array or _t279 is Dictionary or (_t279 and _t279 == _t279)) else "none"), "fd": avg(J.mc_map(J.mc_filter(f_28, _f280), _f281)), "st2": J.length_(J.mc_filter(f_28, _f282)), "apo": avg(J.mc_map(f_28, _f283))})
		pass
	var _f284 = func(r_55 = null):
		return (r_55.get("map") if r_55 is Dictionary else J.g(r_55, "map"))
	var f_29 = J.mc_filter(J.mc_map(res, _f284), J.builtin("Boolean"))
	if J.t((float(f_29.size()) if f_29 is Array else J.length_(f_29))):
		var _f285 = func(x_180 = null):
			return J.div(J.n((x_180.get("st") if x_180 is Dictionary else J.g(x_180, "st"))), J.n((x_180.get("days") if x_180 is Dictionary else J.g(x_180, "days"))))
		var _f286 = func(a_33 = null, x_181 = null):
			return J.add(a_33, (x_181.get("w") if x_181 is Dictionary else J.g(x_181, "w")))
		var _f287 = func(a_34 = null, x_182 = null):
			return J.add(a_34, (J.n((x_182.get("days") if x_182 is Dictionary else J.g(x_182, "days"))) * J.n(L_GameData.WATCHES)))
		var _f288 = func(x_183 = null):
			return (x_183.get("sites") if x_183 is Dictionary else J.g(x_183, "sites"))
		var _f289 = func(x_184 = null):
			return (x_184.get("dug") if x_184 is Dictionary else J.g(x_184, "dug"))
		var _f290 = func(x_185 = null):
			return (x_185.get("raised") if x_185 is Dictionary else J.g(x_185, "raised"))
		var _f291 = func(a_35 = null, x_186 = null):
			return J.add(a_35, (x_186.get("raised") if x_186 is Dictionary else J.g(x_186, "raised")))
		var _f292 = func(a_36 = null, x_187 = null):
			return J.add(a_36, (x_187.get("all") if x_187 is Dictionary else J.g(x_187, "all")))
		var _f293 = func(x_188 = null):
			return ((x_188.get("enc") if x_188 is Dictionary else J.g(x_188, "enc")) if J.t((x_188.get("enc") if x_188 is Dictionary else J.g(x_188, "enc"))) else 0.0)
		var _f294 = func(x_189 = null):
			return ((x_189.get("encW") if x_189 is Dictionary else J.g(x_189, "encW")) if J.t((x_189.get("encW") if x_189 is Dictionary else J.g(x_189, "encW"))) else 0.0)
		var _f295 = func(x_190 = null):
			return ((x_190.get("sc") if x_190 is Dictionary else J.g(x_190, "sc")) if J.t((x_190.get("sc") if x_190 is Dictionary else J.g(x_190, "sc"))) else 0.0)
		var _f296 = func(x_191 = null):
			return ((x_191.get("ore") if x_191 is Dictionary else J.g(x_191, "ore")) if J.t((x_191.get("ore") if x_191 is Dictionary else J.g(x_191, "ore"))) else 0.0)
		var _f297 = func(x_192 = null):
			return ((x_192.get("den") if x_192 is Dictionary else J.g(x_192, "den")) if J.t((x_192.get("den") if x_192 is Dictionary else J.g(x_192, "den"))) else 0.0)
		var _f298 = func(x_193 = null):
			return ((x_193.get("mine") if x_193 is Dictionary else J.g(x_193, "mine")) if J.t((x_193.get("mine") if x_193 is Dictionary else J.g(x_193, "mine"))) else 0.0)
		var _f299 = func(x_194 = null):
			return ((x_194.get("shr") if x_194 is Dictionary else J.g(x_194, "shr")) if J.t((x_194.get("shr") if x_194 is Dictionary else J.g(x_194, "shr"))) else 0.0)
		var _f300 = func(i_2 = null):
			var _f301 = func(x_195 = null):
				return J.gi((x_195.get("vil") if x_195 is Dictionary else J.g(x_195, "vil")), i_2)
			return avg(J.mc_map(f_29, _f301))
		var _f302 = func(x_196 = null):
			return ((x_196.get("fav") if x_196 is Dictionary else J.g(x_196, "fav")) if J.t((x_196.get("fav") if x_196 is Dictionary else J.g(x_196, "fav"))) else 0.0)
		var _f303 = func(x_197 = null):
			return ((x_197.get("esc") if x_197 is Dictionary else J.g(x_197, "esc")) if J.t((x_197.get("esc") if x_197 is Dictionary else J.g(x_197, "esc"))) else 0.0)
		var _f304 = func(x_198 = null):
			return ((x_198.get("bur") if x_198 is Dictionary else J.g(x_198, "bur")) if J.t((x_198.get("bur") if x_198 is Dictionary else J.g(x_198, "bur"))) else 0.0)
		var _f305 = func(x_199 = null):
			return ((x_199.get("trib") if x_199 is Dictionary else J.g(x_199, "trib")) if J.t((x_199.get("trib") if x_199 is Dictionary else J.g(x_199, "trib"))) else 0.0)
		var _f306 = func(x_200 = null):
			return ((x_200.get("raids") if x_200 is Dictionary else J.g(x_200, "raids")) if J.t((x_200.get("raids") if x_200 is Dictionary else J.g(x_200, "raids"))) else 0.0)
		var _f307 = func(x_201 = null):
			return ((x_201.get("gone") if x_201 is Dictionary else J.g(x_201, "gone")) if J.t((x_201.get("gone") if x_201 is Dictionary else J.g(x_201, "gone"))) else 0.0)
		var _f308 = func(x_202 = null):
			return ((x_202.get("kn") if x_202 is Dictionary else J.g(x_202, "kn")) if J.t((x_202.get("kn") if x_202 is Dictionary else J.g(x_202, "kn"))) else 0.0)
		var _f309 = func(x_203 = null):
			return ((x_203.get("aid") if x_203 is Dictionary else J.g(x_203, "aid")) if J.t((x_203.get("aid") if x_203 is Dictionary else J.g(x_203, "aid"))) else 0.0)
		var _f310 = func(x_204 = null):
			return ((x_204.get("mobs") if x_204 is Dictionary else J.g(x_204, "mobs")) if J.t((x_204.get("mobs") if x_204 is Dictionary else J.g(x_204, "mobs"))) else 0.0)
		var _f311 = func(x_205 = null):
			return ((x_205.get("seen") if x_205 is Dictionary else J.g(x_205, "seen")) if J.t((x_205.get("seen") if x_205 is Dictionary else J.g(x_205, "seen"))) else 0.0)
		if gold_ is Dictionary: gold_["map"] = {"spd": avg(J.mc_map(f_29, _f285)), "wpc": J.n(J.mc_toFixed((J.div(J.n(J.mc_reduce(f_29, _f286, 0.0)), J.n(J.mc_reduce(f_29, _f287, 0.0))) * 100.0), 1.0)), "sites": avg(J.mc_map(f_29, _f288)), "dug": avg(J.mc_map(f_29, _f289)), "raised": avg(J.mc_map(f_29, _f290)), "rpc": J.n(J.mc_toFixed((J.div(J.n(J.mc_reduce(f_29, _f291, 0.0)), J.m_max_v([1.0, J.mc_reduce(f_29, _f292, 0.0)])) * 100.0), 1.0)), "enc": avg(J.mc_map(f_29, _f293)), "encW": avg(J.mc_map(f_29, _f294)), "sc": avg(J.mc_map(f_29, _f295)), "ore": avg(J.mc_map(f_29, _f296)), "den": avg(J.mc_map(f_29, _f297)), "mine": avg(J.mc_map(f_29, _f298)), "shr": avg(J.mc_map(f_29, _f299)), "vil": (J.mc_map([0.0, 1.0, 2.0], _f300) if J.t(J.g((f_29[0] if f_29 is Array and f_29.size() > 0 else J.gi(f_29, 0.0)), "vil")) else null), "fav": avg(J.mc_map(f_29, _f302)), "esc": avg(J.mc_map(f_29, _f303)), "bur": avg(J.mc_map(f_29, _f304)), "trib": avg(J.mc_map(f_29, _f305)), "raids": avg(J.mc_map(f_29, _f306)), "gone": avg(J.mc_map(f_29, _f307)), "kn": avg(J.mc_map(f_29, _f308)), "aid": avg(J.mc_map(f_29, _f309)), "mobs": avg(J.mc_map(f_29, _f310)), "seen": avg(J.mc_map(f_29, _f311))}
		else: J.sk(gold_, "map", {"spd": avg(J.mc_map(f_29, _f285)), "wpc": J.n(J.mc_toFixed((J.div(J.n(J.mc_reduce(f_29, _f286, 0.0)), J.n(J.mc_reduce(f_29, _f287, 0.0))) * 100.0), 1.0)), "sites": avg(J.mc_map(f_29, _f288)), "dug": avg(J.mc_map(f_29, _f289)), "raised": avg(J.mc_map(f_29, _f290)), "rpc": J.n(J.mc_toFixed((J.div(J.n(J.mc_reduce(f_29, _f291, 0.0)), J.m_max_v([1.0, J.mc_reduce(f_29, _f292, 0.0)])) * 100.0), 1.0)), "enc": avg(J.mc_map(f_29, _f293)), "encW": avg(J.mc_map(f_29, _f294)), "sc": avg(J.mc_map(f_29, _f295)), "ore": avg(J.mc_map(f_29, _f296)), "den": avg(J.mc_map(f_29, _f297)), "mine": avg(J.mc_map(f_29, _f298)), "shr": avg(J.mc_map(f_29, _f299)), "vil": (J.mc_map([0.0, 1.0, 2.0], _f300) if J.t(J.g((f_29[0] if f_29 is Array and f_29.size() > 0 else J.gi(f_29, 0.0)), "vil")) else null), "fav": avg(J.mc_map(f_29, _f302)), "esc": avg(J.mc_map(f_29, _f303)), "bur": avg(J.mc_map(f_29, _f304)), "trib": avg(J.mc_map(f_29, _f305)), "raids": avg(J.mc_map(f_29, _f306)), "gone": avg(J.mc_map(f_29, _f307)), "kn": avg(J.mc_map(f_29, _f308)), "aid": avg(J.mc_map(f_29, _f309)), "mobs": avg(J.mc_map(f_29, _f310)), "seen": avg(J.mc_map(f_29, _f311))})
		pass
	var _f312 = func(r_56 = null):
		return (r_56.get("town2") if r_56 is Dictionary else J.g(r_56, "town2"))
	var f_30 = J.mc_filter(J.mc_map(res, _f312), J.builtin("Boolean"))
	var _f313 = func(x_206 = null):
		return ((x_206.get("n") if x_206 is Dictionary else J.g(x_206, "n")) if J.t((x_206.get("n") if x_206 is Dictionary else J.g(x_206, "n"))) else (x_206.get("spec") if x_206 is Dictionary else J.g(x_206, "spec")))
	if (J.t((float(f_30.size()) if f_30 is Array else J.length_(f_30))) and J.mc_some(f_30, _f313)):
		var _f314 = func(x_207 = null):
			return (x_207.get("n") if x_207 is Dictionary else J.g(x_207, "n"))
		var _f315 = func(x_208 = null):
			return (x_208.get("spec") if x_208 is Dictionary else J.g(x_208, "spec"))
		var _f316 = func(x_209 = null):
			return (x_209.get("emb") if x_209 is Dictionary else J.g(x_209, "emb"))
		var _f317 = func(x_210 = null):
			return (x_210.get("omen") if x_210 is Dictionary else J.g(x_210, "omen"))
		var _f318 = func(x_211 = null):
			return ((x_211.get("ord") if x_211 is Dictionary else J.g(x_211, "ord")) if J.t((x_211.get("ord") if x_211 is Dictionary else J.g(x_211, "ord"))) else 0.0)
		var _f319 = func(x_212 = null):
			return ((x_212.get("hunts") if x_212 is Dictionary else J.g(x_212, "hunts")) if J.t((x_212.get("hunts") if x_212 is Dictionary else J.g(x_212, "hunts"))) else 0.0)
		var _f320 = func(x_213 = null):
			return ((x_213.get("claims") if x_213 is Dictionary else J.g(x_213, "claims")) if J.t((x_213.get("claims") if x_213 is Dictionary else J.g(x_213, "claims"))) else 0.0)
		var _f321 = func(x_214 = null):
			return ((x_214.get("pick") if x_214 is Dictionary else J.g(x_214, "pick")) if J.t((x_214.get("pick") if x_214 is Dictionary else J.g(x_214, "pick"))) else 0.0)
		var _f322 = func(x_215 = null):
			return ((x_215.get("dread") if x_215 is Dictionary else J.g(x_215, "dread")) if J.t((x_215.get("dread") if x_215 is Dictionary else J.g(x_215, "dread"))) else 0.0)
		var _f323 = func(x_216 = null):
			return ((x_216.get("upk") if x_216 is Dictionary else J.g(x_216, "upk")) if J.t((x_216.get("upk") if x_216 is Dictionary else J.g(x_216, "upk"))) else 0.0)
		var _f324 = func(x_217 = null):
			return ((x_217.get("tithes") if x_217 is Dictionary else J.g(x_217, "tithes")) if J.t((x_217.get("tithes") if x_217 is Dictionary else J.g(x_217, "tithes"))) else 0.0)
		var _f325 = func(i_3 = null):
			var _f326 = func(x_218 = null):
				return (J.gi(((x_218.get("bands") if x_218 is Dictionary else J.g(x_218, "bands")) if J.t((x_218.get("bands") if x_218 is Dictionary else J.g(x_218, "bands"))) else []), i_3) if J.t(J.gi(((x_218.get("bands") if x_218 is Dictionary else J.g(x_218, "bands")) if J.t((x_218.get("bands") if x_218 is Dictionary else J.g(x_218, "bands"))) else []), i_3)) else 0.0)
			return avg(J.mc_map(f_30, _f326))
		var _f327 = func(k_24 = null):
			var _f328 = func(x_219 = null):
				return (J.gi((x_219.get("lv") if x_219 is Dictionary else J.g(x_219, "lv")), k_24) if J.t(J.gi((x_219.get("lv") if x_219 is Dictionary else J.g(x_219, "lv")), k_24)) else 0.0)
			return ((J.s(k_24) + " ") + J.s(avg(J.mc_map(f_30, _f328))))
		if gold_ is Dictionary: gold_["town2"] = {"n": avg(J.mc_map(f_30, _f314)), "spec": avg(J.mc_map(f_30, _f315)), "emb": avg(J.mc_map(f_30, _f316)), "omen": avg(J.mc_map(f_30, _f317)), "ord": avg(J.mc_map(f_30, _f318)), "hunts": avg(J.mc_map(f_30, _f319)), "claims": avg(J.mc_map(f_30, _f320)), "pick": avg(J.mc_map(f_30, _f321)), "dread": avg(J.mc_map(f_30, _f322)), "upk": J.m_round(avg(J.mc_map(f_30, _f323))), "tithes": avg(J.mc_map(f_30, _f324)), "bands": J.mc_join(J.mc_map([0.0, 1.0, 2.0, 3.0], _f325), "/"), "lv": J.mc_join(J.mc_map(J.call_static("Object", "keys", [J.g((f_30[0] if f_30 is Array and f_30.size() > 0 else J.gi(f_30, 0.0)), "lv")]), _f327), ", ")}
		else: J.sk(gold_, "town2", {"n": avg(J.mc_map(f_30, _f314)), "spec": avg(J.mc_map(f_30, _f315)), "emb": avg(J.mc_map(f_30, _f316)), "omen": avg(J.mc_map(f_30, _f317)), "ord": avg(J.mc_map(f_30, _f318)), "hunts": avg(J.mc_map(f_30, _f319)), "claims": avg(J.mc_map(f_30, _f320)), "pick": avg(J.mc_map(f_30, _f321)), "dread": avg(J.mc_map(f_30, _f322)), "upk": J.m_round(avg(J.mc_map(f_30, _f323))), "tithes": avg(J.mc_map(f_30, _f324)), "bands": J.mc_join(J.mc_map([0.0, 1.0, 2.0, 3.0], _f325), "/"), "lv": J.mc_join(J.mc_map(J.call_static("Object", "keys", [J.g((f_30[0] if f_30 is Array and f_30.size() > 0 else J.gi(f_30, 0.0)), "lv")]), _f327), ", ")})
		pass
	var _f329 = func(r_57 = null):
		return (r_57.get("awk") if r_57 is Dictionary else J.g(r_57, "awk"))
	var a_37 = J.mc_filter(J.mc_map(res, _f329), J.builtin("Boolean"))
	var _f330 = func(x_220 = null):
		return (x_220.get("n") if x_220 is Dictionary else J.g(x_220, "n"))
	if J.mc_some(a_37, _f330):
		var _f331 = func(x_221 = null):
			return (x_221.get("g") if x_221 is Dictionary else J.g(x_221, "g"))
		var _f332 = func(x_222 = null):
			return (x_222.get("n") if x_222 is Dictionary else J.g(x_222, "n"))
		if gold_ is Dictionary: gold_["awaken"] = {"spent": J.m_round(avg(J.mc_map(a_37, _f331))), "ranks": avg(J.mc_map(a_37, _f332))}
		else: J.sk(gold_, "awaken", {"spent": J.m_round(avg(J.mc_map(a_37, _f331))), "ranks": avg(J.mc_map(a_37, _f332))})
		pass
	var _f333 = func(r_58 = null):
		return (r_58.get("head") if r_58 is Dictionary else J.g(r_58, "head"))
	var h_3 = J.mc_filter(J.mc_map(res, _f333), J.builtin("Boolean"))
	var _f334 = func(x_223 = null):
		return (x_223.get("g") if x_223 is Dictionary else J.g(x_223, "g"))
	if J.mc_some(h_3, _f334):
		var _f335 = func(x_224 = null):
			return (x_224.get("g") if x_224 is Dictionary else J.g(x_224, "g"))
		var _f336 = func(x_225 = null):
			return (x_225.get("g") if x_225 is Dictionary else J.g(x_225, "g"))
		var _f337 = func(x_226 = null):
			return (x_226.get("t") if x_226 is Dictionary else J.g(x_226, "t"))
		var _f338 = func(x_227 = null):
			return (J.n((x_227.get("b") if x_227 is Dictionary else J.g(x_227, "b"))) * 100.0)
		if gold_ is Dictionary: gold_["headstones"] = {"spent": J.m_round(avg(J.mc_map(h_3, _f335))), "medianSpent": J.fcall(med, [J.mc_map(h_3, _f336)]), "tiers": avg(J.mc_map(h_3, _f337)), "hpBonus": (J.s(avg(J.mc_map(h_3, _f338))) + "%")}
		else: J.sk(gold_, "headstones", {"spent": J.m_round(avg(J.mc_map(h_3, _f335))), "medianSpent": J.fcall(med, [J.mc_map(h_3, _f336)]), "tiers": avg(J.mc_map(h_3, _f337)), "hpBonus": (J.s(avg(J.mc_map(h_3, _f338))) + "%")})
		pass
	var events = {}
	for r_59 in J.iter(res):
		for k_25 in J.keys(((r_59.get("ev") if r_59 is Dictionary else J.g(r_59, "ev")) if J.t((r_59.get("ev") if r_59 is Dictionary else J.g(r_59, "ev"))) else {})):
			J.si(events, k_25, J.add((J.gi(events, k_25) if J.t(J.gi(events, k_25)) else 0.0), J.gi((r_59.get("ev") if r_59 is Dictionary else J.g(r_59, "ev")), k_25)))
			pass
		pass
	if J.t(J.length_(J.call_static("Object", "keys", [events]))):
		var _f339 = func(k_26 = null):
			var _f340 = func(x_228 = null):
				return J.fcall(k_26, [x_228])
			var _f341 = func(a_38 = null, x_229 = null):
				return J.add(a_38, J.gi(events, x_229))
			return J.mc_reduce(J.mc_filter(J.call_static("Object", "keys", [events]), _f340), _f341, 0.0)
		var n_1 = _f339
		var _f342 = func(r_60 = null):
			var _f343 = func(x_230 = null):
				return J.mc_includes(x_230, ":")
			var _f344 = func(a_39 = null, x_231 = null):
				return J.add(a_39, J.gi((r_60.get("ev") if r_60 is Dictionary else J.g(r_60, "ev")), x_231))
			return J.mc_reduce(J.mc_filter(J.call_static("Object", "keys", [((r_60.get("ev") if r_60 is Dictionary else J.g(r_60, "ev")) if J.t((r_60.get("ev") if r_60 is Dictionary else J.g(r_60, "ev"))) else {})]), _f343), _f344, 0.0)
		if events is Dictionary: events["perBot"] = avg(J.mc_map(res, _f342))
		else: J.sk(events, "perBot", avg(J.mc_map(res, _f342)))
		var _f345 = func(x_232 = null):
			var _t346 = J.mc_includes(x_232, ":")
			return ((not J.mc_startsWith(x_232, "chain ")) if (_t346 is Array or _t346 is Dictionary or (_t346 and _t346 == _t346)) else _t346)
		if events is Dictionary: events["met"] = J.fcall(n_1, [_f345])
		else: J.sk(events, "met", J.fcall(n_1, [_f345]))
		var _f347 = func(x_233 = null):
			return J.mc_startsWith(x_233, "chain ")
		if events is Dictionary: events["chainMet"] = J.fcall(n_1, [_f347])
		else: J.sk(events, "chainMet", J.fcall(n_1, [_f347]))
		var _f348 = func(a_40 = null, r_61 = null):
			return J.add(a_40, ((r_61.get("chainsEnded") if r_61 is Dictionary else J.g(r_61, "chainsEnded")) if J.t((r_61.get("chainsEnded") if r_61 is Dictionary else J.g(r_61, "chainsEnded"))) else 0.0))
		if events is Dictionary: events["chainsEnded"] = J.mc_reduce(res, _f348, 0.0)
		else: J.sk(events, "chainsEnded", J.mc_reduce(res, _f348, 0.0))
		pass
	var _f349 = func(r_62 = null):
		return ((r_62.get("trials") if r_62 is Dictionary else J.g(r_62, "trials")) if J.t((r_62.get("trials") if r_62 is Dictionary else J.g(r_62, "trials"))) else [])
	var tr_ = J.mcall([], "concat", J.concat_all([J.to_array(J.mc_map(res, _f349))]))
	var _f350 = func(x_234 = null):
		return (x_234.get("done") if x_234 is Dictionary else J.g(x_234, "done"))
	var _f351 = func(r_63 = null):
		return J.length_(((r_63.get("trials") if r_63 is Dictionary else J.g(r_63, "trials")) if J.t((r_63.get("trials") if r_63 is Dictionary else J.g(r_63, "trials"))) else []))
	var _f352 = func(H_1 = null, h_4 = null):
		var _f353 = func(x_235 = null):
			return (J.eq((x_235.get("t") if x_235 is Dictionary else J.g(x_235, "t")), h_4) if J.t((x_235.get("done") if x_235 is Dictionary else J.g(x_235, "done"))) else (x_235.get("done") if x_235 is Dictionary else J.g(x_235, "done")))
		var g_5 = J.mc_filter(tr_, _f353)
		var _f354 = func(x_236 = null):
			return (x_236.get("s") if x_236 is Dictionary else J.g(x_236, "s"))
		var _f355 = func(x_237 = null):
			return (x_237.get("tt") if x_237 is Dictionary else J.g(x_237, "tt"))
		var _f356 = func(x_238 = null):
			return (x_238.get("downs") if x_238 is Dictionary else J.g(x_238, "downs"))
		var _f357 = func(x_239 = null):
			return J.le((x_239.get("s") if x_239 is Dictionary else J.g(x_239, "s")), (x_239.get("par") if x_239 is Dictionary else J.g(x_239, "par")))
		return (((((((((((J.s((H_1.get("name") if H_1 is Dictionary else J.g(H_1, "name"))) + " ") + J.s((float(g_5.size()) if g_5 is Array else J.length_(g_5)))) + ": score median ") + J.s(J.fcall(med, [J.mc_map(g_5, _f354)]))) + " (turns ") + J.s(J.fcall(med, [J.mc_map(g_5, _f355)]))) + ", downed ") + J.s(avg(J.mc_map(g_5, _f356)))) + ")") + ((", par beaten " + J.s(pc(J.length_(J.mc_filter(g_5, _f357)), (float(g_5.size()) if g_5 is Array else J.length_(g_5))))) if (J.g((g_5[0] if g_5 is Array and g_5.size() > 0 else J.gi(g_5, 0.0)), "par") != null) else "")) if J.t((float(g_5.size()) if g_5 is Array else J.length_(g_5))) else null)
	var _f358 = func(r_64 = null):
		var _f359 = func(a_41 = null, x_240 = null):
			return J.add(a_41, ((x_240.get("hearts") if x_240 is Dictionary else J.g(x_240, "hearts")) if J.t((x_240.get("hearts") if x_240 is Dictionary else J.g(x_240, "hearts"))) else 0.0))
		return J.mc_reduce(((r_64.get("trials") if r_64 is Dictionary else J.g(r_64, "trials")) if J.t((r_64.get("trials") if r_64 is Dictionary else J.g(r_64, "trials"))) else []), _f359, 0.0)
	var trials = ({"n": (float(tr_.size()) if tr_ is Array else J.length_(tr_)), "done": pc(J.length_(J.mc_filter(tr_, _f350)), (float(tr_.size()) if tr_ is Array else J.length_(tr_))), "perBot": avg(J.mc_map(res, _f351)), "tiers": J.mc_filter(J.mc_map(J.mc_slice(L_GameGateRules.HEAT, 0.0, 3.0), _f352), J.builtin("Boolean")), "hearts": avg(J.mc_map(res, _f358))} if J.t((float(tr_.size()) if tr_ is Array else J.length_(tr_))) else null)
	var _f360 = func(r_65 = null):
		return (r_65.get("abbeyDay") if r_65 is Dictionary else J.g(r_65, "abbeyDay"))
	var _f361 = func(x_241 = null):
		return (x_241 != null)
	var ad = J.mc_filter(J.mc_map(res, _f360), _f361)
	var _f362 = func(r_66 = null):
		return ((not J.t((r_66.get("abbeyEnd") if r_66 is Dictionary else J.g(r_66, "abbeyEnd")))) if J.t(((r_66.get("abbeyDay") if r_66 is Dictionary else J.g(r_66, "abbeyDay")) != null)) else ((r_66.get("abbeyDay") if r_66 is Dictionary else J.g(r_66, "abbeyDay")) != null))
	var _f363 = func(r_67 = null):
		return (r_67.get("abbeyProbe") if r_67 is Dictionary else J.g(r_67, "abbeyProbe"))
	var _f364 = func(r_68 = null):
		return ((not J.t((r_68.get("abbeyEnd") if r_68 is Dictionary else J.g(r_68, "abbeyEnd")))) if J.t(((r_68.get("abbeyDay") if r_68 is Dictionary else J.g(r_68, "abbeyDay")) != null)) else ((r_68.get("abbeyDay") if r_68 is Dictionary else J.g(r_68, "abbeyDay")) != null))
	var _f365 = func(r_69 = null):
		return (r_69.get("abbeyDay") if r_69 is Dictionary else J.g(r_69, "abbeyDay"))
	var abbey = {"open": ((J.s((float(ad.size()) if ad is Array else J.length_(ad))) + "/") + J.s((float(res.size()) if res is Array else J.length_(res)))), "inSim": J.length_(J.mc_filter(res, _f362)), "probed": J.length_(J.mc_filter(res, _f363)), "day": avg(J.mc_map(J.mc_filter(res, _f364), _f365))}
	var _f366 = func(x_242 = null):
		return (not J.t((x_242.get("rival") if x_242 is Dictionary else J.g(x_242, "rival"))))
	var _f367 = func(x_243 = null):
		return {"g": (x_243.get("gate") if x_243 is Dictionary else J.g(x_243, "gate")), "l": (x_243.get("lvl") if x_243 is Dictionary else J.g(x_243, "lvl")), "h": J.bor((x_243.get("heat") if x_243 is Dictionary else J.g(x_243, "heat")), 0.0), "c": (1.0 if J.t((x_243.get("cleared") if x_243 is Dictionary else J.g(x_243, "cleared"))) else 0.0), "d": (1.0 if J.t((x_243.get("died") if x_243 is Dictionary else J.g(x_243, "died"))) else 0.0), "rm": (x_243.get("rooms") if x_243 is Dictionary else J.g(x_243, "rooms")), "t": (x_243.get("turns") if x_243 is Dictionary else J.g(x_243, "turns"))}
	var raw = (J.mc_map(J.mc_filter(all, _f366), _f367) if (raw0 is Array or raw0 is Dictionary or (raw0 and raw0 == raw0)) else null)
	var _f368 = func(r_70 = null):
		return ((r_70.get("passives") if r_70 is Dictionary else J.g(r_70, "passives")) if J.t((r_70.get("passives") if r_70 is Dictionary else J.g(r_70, "passives"))) else 0.0)
	var _f369 = func(z = null):
		if STC is Dictionary: STC["t"] = {}
		else: J.sk(STC, "t", {})
		if STC is Dictionary: STC["d60"] = []
		else: J.sk(STC, "d60", [])
		if STC is Dictionary: STC["d100"] = []
		else: J.sk(STC, "d100", [])
		if STC is Dictionary: STC["pw"] = 0.0
		else: J.sk(STC, "pw", 0.0)
		if STC is Dictionary: STC["pn"] = 0.0
		else: J.sk(STC, "pn", 0.0)
		return z
	var _f370 = func(t = null):
		return ((((("t" + J.s(t)) + " ") + J.s(J.m_round((J.div(J.n(J.g(J.gi((STC.get("t") if STC is Dictionary else J.g(STC, "t")), t), "w")), J.n(J.g(J.gi((STC.get("t") if STC is Dictionary else J.g(STC, "t")), t), "n"))) * 100.0)))) + "% of ") + J.s(J.g(J.gi((STC.get("t") if STC is Dictionary else J.g(STC, "t")), t), "n")))
	var _f371 = func(a_42 = null, b_5 = null):
		return J.add(a_42, b_5)
	var _f372 = func(a_43 = null, b_6 = null):
		return J.add(a_43, b_6)
	var _f373 = func(z_1 = null):
		for k_27 in J.keys(CURC):
			J.del(CURC, k_27)
			pass
		return z_1
	var _f374 = func(k_28 = null):
		return ((((J.s(k_28) + " ") + J.s(J.m_round((J.div(J.n(J.g(J.gi(CURC, k_28), "c")), J.n(J.g(J.gi(CURC, k_28), "n"))) * 100.0)))) + "% of ") + J.s(J.g(J.gi(CURC, k_28), "n")))
	var _f375 = func(r_71 = null):
		return (J.g((r_71.get("nem") if r_71 is Dictionary else J.g(r_71, "nem")), "born") if J.t((r_71.get("nem") if r_71 is Dictionary else J.g(r_71, "nem"))) else 0.0)
	var _f376 = func(r_72 = null):
		return (J.g((r_72.get("nem") if r_72 is Dictionary else J.g(r_72, "nem")), "slain") if J.t((r_72.get("nem") if r_72 is Dictionary else J.g(r_72, "nem"))) else 0.0)
	var _f377 = func(r_73 = null):
		return (J.g((r_73.get("nem") if r_73 is Dictionary else J.g(r_73, "nem")), "arch") if J.t((r_73.get("nem") if r_73 is Dictionary else J.g(r_73, "nem"))) else 0.0)
	var _f378 = func(r_74 = null):
		return (J.g((r_74.get("nem") if r_74 is Dictionary else J.g(r_74, "nem")), "alive") if J.t((r_74.get("nem") if r_74 is Dictionary else J.g(r_74, "nem"))) else 0.0)
	var _f379 = func(z_2 = null):
		if RZ is Dictionary: RZ["ok"] = 0.0
		else: J.sk(RZ, "ok", 0.0)
		if RZ is Dictionary: RZ["t"] = 0.0
		else: J.sk(RZ, "t", 0.0)
		return z_2
	var _f380 = func(z_3 = null):
		if SWC is Dictionary: SWC["stop"] = 0.0
		else: J.sk(SWC, "stop", 0.0)
		if SWC is Dictionary: SWC["n"] = 0.0
		else: J.sk(SWC, "n", 0.0)
		return z_3
	var _f381 = func(x_244 = null):
		return (x_244.get("died") if x_244 is Dictionary else J.g(x_244, "died"))
	var _f382 = func(x_245 = null):
		return (x_245.get("cleared") if x_245 is Dictionary else J.g(x_245, "cleared"))
	var _f383 = func(r_75 = null):
		return (r_75.get("tower") if r_75 is Dictionary else J.g(r_75, "tower"))
	return {"raw": raw, "abbey": abbey, "trials": trials, "gold": gold_, "events": events, "gates": gates, "heat": heat, "byLvl": byLvl, "tiers": tiers, "sec": sec, "lore": lore, "raids": raids, "sieges": sieges, "rival": rival, "rift": rift, "passives": avg(J.mc_map(res, _f368)), "stiers": J.fcall(_f369, [({"purge": ((J.s((STC.get("pw") if STC is Dictionary else J.g(STC, "pw"))) + " of ") + J.s((STC.get("pn") if STC is Dictionary else J.g(STC, "pn")))), "held": J.mc_join(J.mc_map(J.mc_sort(J.call_static("Object", "keys", [(STC.get("t") if STC is Dictionary else J.g(STC, "t"))])), _f370), ", "), "d60": (J.mc_toFixed(J.div(J.n(J.mc_reduce((STC.get("d60") if STC is Dictionary else J.g(STC, "d60")), _f371, 0.0)), J.length_((STC.get("d60") if STC is Dictionary else J.g(STC, "d60")))), 1.0) if J.t(J.length_((STC.get("d60") if STC is Dictionary else J.g(STC, "d60")))) else "-"), "d100": (J.mc_toFixed(J.div(J.n(J.mc_reduce((STC.get("d100") if STC is Dictionary else J.g(STC, "d100")), _f372, 0.0)), J.length_((STC.get("d100") if STC is Dictionary else J.g(STC, "d100")))), 1.0) if J.t(J.length_((STC.get("d100") if STC is Dictionary else J.g(STC, "d100")))) else "-")} if J.t(J.length_(J.call_static("Object", "keys", [(STC.get("t") if STC is Dictionary else J.g(STC, "t"))]))) else null)]), "curses": J.fcall(_f373, [J.mc_join(J.mc_map(J.mc_sort(J.call_static("Object", "keys", [CURC])), _f374), ", ")]), "nem": {"born": avg(J.mc_map(res, _f375)), "slain": avg(J.mc_map(res, _f376)), "arch": avg(J.mc_map(res, _f377)), "alive": avg(J.mc_map(res, _f378))}, "raise": J.fcall(_f379, [(((J.s(pc((RZ.get("ok") if RZ is Dictionary else J.g(RZ, "ok")), (RZ.get("t") if RZ is Dictionary else J.g(RZ, "t")))) + " of ") + J.s((RZ.get("t") if RZ is Dictionary else J.g(RZ, "t")))) if J.t((RZ.get("t") if RZ is Dictionary else J.g(RZ, "t"))) else null)]), "sweeps": J.fcall(_f380, [({"n": (SWC.get("n") if SWC is Dictionary else J.g(SWC, "n")), "perBot": J.n(J.mc_toFixed(J.div(J.n((SWC.get("n") if SWC is Dictionary else J.g(SWC, "n"))), (float(res.size()) if res is Array else J.length_(res))), 1.0)), "stopped": (SWC.get("stop") if SWC is Dictionary else J.g(SWC, "stop"))} if J.t((SWC.get("n") if SWC is Dictionary else J.g(SWC, "n"))) else null)]), "runs": (float(all.size()) if all is Array else J.length_(all)), "deathRate": pc(J.length_(J.mc_filter(all, _f381)), (float(all.size()) if all is Array else J.length_(all))), "clearRate": pc(J.length_(J.mc_filter(all, _f382)), (float(all.size()) if all is Array else J.length_(all))), "level": lv, "towerBest": avg(J.mc_map(res, _f383))}

static func run(opts_in = null):
	var opts = [opts_in]
	opts[0] = J.call_static("Object", "assign", [{"bots": 30.0, "days": 40.0, "seed": 1000.0, "diff": null, "tw": null, "push": false, "early": 0.0, "modes": ["noSkills", "skills"]}, (opts[0] if J.t(opts[0]) else {})])
	var keep = {"bondsRoom": (L_GameFaithStory.bondsRoom if J.eq(J.typeof_(L_GameFaithStory.bondsRoom), "function") else null), "siegeOpen": (L_GamePhasesTown.siegeOpen if J.eq(J.typeof_(L_GamePhasesTown.siegeOpen), "function") else null), "rivalOpen": (L_GameRivalTrials.rivalOpen if J.eq(J.typeof_(L_GameRivalTrials.rivalOpen), "function") else null), "rivalArcOn": (L_GameRivalArc.rivalArcOn if J.eq(J.typeof_(L_GameRivalArc.rivalArcOn), "function") else null), "S": J.call_static("JSON", "stringify", [L_GameData.S]), "rand": J.g(J.builtin("Math"), "random"), "save": L_GamePlayer.save, "DIFF": J.call_static("JSON", "stringify", [L_GameData.DIFF]), "TW": J.call_static("JSON", "stringify", [L_GameData.TW]), "SAFE": J.mc_slice(L_GameData.SAFE)}
	var _f1 = func():
		pass
	L_GamePlayer.save = _f1
	var sfxWas = ((L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on")) if J.t((not J.eq(J.typeof_(L_Scenes.SFX), "undefined"))) else (not J.eq(J.typeof_(L_Scenes.SFX), "undefined")))
	if (not J.eq(J.typeof_(L_Scenes.SFX), "undefined")):
		if L_Scenes.SFX is Dictionary: L_Scenes.SFX["on"] = false
		else: J.sk(L_Scenes.SFX, "on", false)
		pass
	if J.t(J.g(opts[0], "early")):
		var _o2 = L_GameData.SAFE
		var _k3 = 4.0
		var _t4 = (J.n(J.gi(_o2, _k3)) - J.n(J.g(opts[0], "early")))
		J.si(_o2, _k3, _t4)
		var _o5 = L_GameData.SAFE
		var _k6 = 5.0
		var _t7 = (J.n(J.gi(_o5, _k6)) - J.n(J.g(opts[0], "early")))
		J.si(_o5, _k6, _t7)
		pass
	if J.t(J.g(opts[0], "diff")):
		J.call_static("Object", "assign", [L_GameData.DIFF, J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [J.g(opts[0], "diff")])])])
		pass
	if J.t(J.g(opts[0], "tw")):
		J.call_static("Object", "assign", [L_GameData.TW, J.g(opts[0], "tw")])
		pass
	if J.t(J.g(opts[0], "js")):
		J.fcall(J.get_global("eval"), [J.g(opts[0], "js")])
		pass
	var out = {"settings": {"DIFF": J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [L_GameData.DIFF])]), "TW": J.call_static("Object", "assign", [{}, L_GameData.TW]), "bots": J.g(opts[0], "bots"), "days": J.g(opts[0], "days")}}
	var t0 = J.call_static("Date", "now", [])
	var _xs8 = J.exc_save()
	var _f9 = func(m = null):
		return J.mc_includes(J.g(opts[0], "modes"), (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)))
	for _it10 in J.iter(J.mc_filter([["noSkills", false, false, false], ["skills", true, false, false], ["market", true, true, false], ["full", true, true, true]], _f9)):
		var name = (_it10[0] if _it10 is Array and _it10.size() > 0 else J.gi(_it10, 0.0))
		var skills = (_it10[1] if _it10 is Array and _it10.size() > 1 else J.gi(_it10, 1.0))
		var market = (_it10[2] if _it10 is Array and _it10.size() > 2 else J.gi(_it10, 2.0))
		var full = (_it10[3] if _it10 is Array and _it10.size() > 3 else J.gi(_it10, 3.0))
		if J.t((keep.get("bondsRoom") if keep is Dictionary else J.g(keep, "bondsRoom"))):
			var _f11 = func():
				pass
			L_GameFaithStory.bondsRoom = (_f11 if J.mc_includes((J.g(opts[0], "off") if J.t(J.g(opts[0], "off")) else []), "bonds") else (keep.get("bondsRoom") if keep is Dictionary else J.g(keep, "bondsRoom")))
			pass
		if J.t((keep.get("siegeOpen") if keep is Dictionary else J.g(keep, "siegeOpen"))):
			var _f12 = func():
				return false
			L_GamePhasesTown.siegeOpen = (_f12 if J.mc_includes((J.g(opts[0], "off") if J.t(J.g(opts[0], "off")) else []), "siege") else (keep.get("siegeOpen") if keep is Dictionary else J.g(keep, "siegeOpen")))
			pass
		if J.t((keep.get("rivalOpen") if keep is Dictionary else J.g(keep, "rivalOpen"))):
			var _f13 = func():
				return false
			L_GameRivalTrials.rivalOpen = (_f13 if (not (full is Array or full is Dictionary or (full and full == full)) or J.mc_includes((J.g(opts[0], "off") if J.t(J.g(opts[0], "off")) else []), "rival")) else (keep.get("rivalOpen") if keep is Dictionary else J.g(keep, "rivalOpen")))
			pass
		if J.t((keep.get("rivalArcOn") if keep is Dictionary else J.g(keep, "rivalArcOn"))):
			var _f14 = func():
				return false
			L_GameRivalArc.rivalArcOn = (_f14 if J.mc_includes((J.g(opts[0], "off") if J.t(J.g(opts[0], "off")) else []), "rivalarc") else (keep.get("rivalArcOn") if keep is Dictionary else J.g(keep, "rivalArcOn")))
			pass
		var res = []
		var cyc_ = []
		var b = 0.0
		var _first15 = true
		while true:
			if not _first15:
				b = J.n(b) + 1.0
				pass
			_first15 = false
			if not (J.lt(b, J.g(opts[0], "bots"))):
				break
			var _f16 = func(k = null):
				return [k, 1.0]
			var B = {"skills": skills, "market": market, "full": full, "push": J.g(opts[0], "push"), "rush": J.g(opts[0], "rush"), "dread": J.g(opts[0], "dread"), "faith": (J.g(opts[0], "faith") if J.t(J.g(opts[0], "faith")) else ((J.gi(L_GamePantheon.GODS, J.mod(b, (float(L_GamePantheon.GODS.size()) if L_GamePantheon.GODS is Array else J.length_(L_GamePantheon.GODS)))) if (not J.eq(J.typeof_(L_GamePantheon.GODS), "undefined")) else ("dis" if J.t(J.mod(b, 2.0)) else "hon")) if (full is Array or full is Dictionary or (full and full == full)) else null)), "ult": J.g(opts[0], "ult"), "heat": (J.g(opts[0], "heat") if (J.g(opts[0], "heat") != null) else (1.0 if (full is Array or full is Dictionary or (full and full == full)) else 0.0)), "tiers": J.g(opts[0], "tiers"), "stats": J.g(opts[0], "stats"), "mods": J.g(opts[0], "mods"), "mod": J.g(opts[0], "mod"), "rival": J.g(opts[0], "rival"), "runes": J.g(opts[0], "runes"), "lean": J.g(opts[0], "lean"), "ngp": J.g(opts[0], "ngp"), "asc": J.g(opts[0], "asc"), "pacts": J.g(opts[0], "pacts"), "siege": J.g(opts[0], "siege"), "custom": J.g(opts[0], "custom"), "iron": J.g(opts[0], "iron"), "villages": J.g(opts[0], "villages"), "form": J.g(opts[0], "form"), "saveAt": J.g(opts[0], "saveAt"), "off": J.call_static("Object", "fromEntries", [J.mc_map((J.g(opts[0], "off") if J.t(J.g(opts[0], "off")) else []), _f16)])}
			L_GameTurns.want = J.t(J.g(opts[0], "turns"))
			for k_n in ["nights", "again", "turns"]:
				if J.g(opts[0], k_n) != null: B[k_n] = J.g(opts[0], k_n)
			if J.gt(J.g(opts[0], "cycles"), 0.0):
				J.sk((B.get("off") if B is Dictionary else J.g(B, "off")), "abbeyprobe", 1.0)
				if B is Dictionary: B["ending"] = J.g(opts[0], "ending")
				else: J.sk(B, "ending", J.g(opts[0], "ending"))
				pass
			J.mc_push(res, simBot(J.add(J.g(opts[0], "seed"), b), B, J.g(opts[0], "days")))
			var c = 1.0
			var _first17 = true
			while true:
				if not _first17:
					c = J.n(c) + 1.0
					pass
				_first17 = false
				if not (J.le(c, J.bor(J.g(opts[0], "cycles"), 0.0))):
					break
				if not J.t(botNGP(B)):
					break
					pass
				if B is Dictionary: B["cont"] = true
				else: J.sk(B, "cont", true)
				if B is Dictionary: B["cycN"] = c
				else: J.sk(B, "cycN", c)
				var _t18 = (J.gi(cyc_, c) if J.t(J.gi(cyc_, c)) else [])
				J.si(cyc_, c, _t18)
				J.mc_push(_t18, simBot(J.add(J.add(J.g(opts[0], "seed"), b), (J.n(c) * 977.0)), B, (J.g(opts[0], "cycleDays") if J.t(J.g(opts[0], "cycleDays")) else 60.0)))
				pass
			pass
		J.si(out, name, summarize(res, J.g(opts[0], "days"), (not not J.t(J.g(opts[0], "raw")))))
		var _f19 = func(R = null, c_1 = null):
			if ((R is Array or R is Dictionary or (R and R == R)) and J.t((float(R.size()) if R is Array else J.length_(R)))):
				J.si(out, ((J.s(name) + "_c") + J.s(c_1)), summarize(R, (J.g(opts[0], "cycleDays") if J.t(J.g(opts[0], "cycleDays")) else 60.0), (not not J.t(J.g(opts[0], "raw")))))
				pass
		J.mc_forEach(cyc_, _f19)
		pass
	pass
	if J.t((keep.get("bondsRoom") if keep is Dictionary else J.g(keep, "bondsRoom"))):
		L_GameFaithStory.bondsRoom = (keep.get("bondsRoom") if keep is Dictionary else J.g(keep, "bondsRoom"))
		pass
	if J.t((keep.get("siegeOpen") if keep is Dictionary else J.g(keep, "siegeOpen"))):
		L_GamePhasesTown.siegeOpen = (keep.get("siegeOpen") if keep is Dictionary else J.g(keep, "siegeOpen"))
		pass
	if J.t((keep.get("rivalOpen") if keep is Dictionary else J.g(keep, "rivalOpen"))):
		L_GameRivalTrials.rivalOpen = (keep.get("rivalOpen") if keep is Dictionary else J.g(keep, "rivalOpen"))
		pass
	if J.t((keep.get("rivalArcOn") if keep is Dictionary else J.g(keep, "rivalArcOn"))):
		L_GameRivalArc.rivalArcOn = (keep.get("rivalArcOn") if keep is Dictionary else J.g(keep, "rivalArcOn"))
		pass
	J.sk(J.builtin("Math"), "random", (keep.get("rand") if keep is Dictionary else J.g(keep, "rand")))
	L_GamePlayer.save = (keep.get("save") if keep is Dictionary else J.g(keep, "save"))
	var _f20 = func(v = null, i = null):
		J.si(L_GameData.SAFE, i, v)
		return v
	J.mc_forEach((keep.get("SAFE") if keep is Dictionary else J.g(keep, "SAFE")), _f20)
	if (not J.eq(J.typeof_(L_Scenes.SFX), "undefined")):
		if L_Scenes.SFX is Dictionary: L_Scenes.SFX["on"] = sfxWas
		else: J.sk(L_Scenes.SFX, "on", sfxWas)
		pass
	J.call_static("Object", "assign", [L_GameData.DIFF, J.call_static("JSON", "parse", [(keep.get("DIFF") if keep is Dictionary else J.g(keep, "DIFF"))])])
	J.call_static("Object", "assign", [L_GameData.TW, J.call_static("JSON", "parse", [(keep.get("TW") if keep is Dictionary else J.g(keep, "TW"))])])
	L_GameData.S = J.call_static("JSON", "parse", [(keep.get("S") if keep is Dictionary else J.g(keep, "S"))])
	J.exc_restore(_xs8)
	if out is Dictionary: out["ms"] = (J.call_static("Date", "now", []) - J.n(t0))
	else: J.sk(out, "ms", (J.call_static("Date", "now", []) - J.n(t0)))
	return out

static func probe(seed_ = null, days = null, climbs = null):
	var B = {"skills": true, "market": true, "full": true, "off": {}}
	var keep = {"S": J.call_static("JSON", "stringify", [L_GameData.S]), "rand": J.g(J.builtin("Math"), "random"), "save": L_GamePlayer.save}
	var _f1 = func():
		pass
	L_GamePlayer.save = _f1
	var _xs2 = J.exc_save()
	simBot(seed_, B, days)
	pass
	if J.exc == null:
		var out = []
		pass
		if J.exc == null:
			var i = 0.0
			var _first3 = true
			while true:
				if not _first3:
					i = J.n(i) + 1.0
					pass
				_first3 = false
				if not (J.lt(i, climbs)):
					break
				town(B)
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp", L_GamePlayer.pMax())
				J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana", L_GamePlayer.pMana())
				var _f4 = func(m = null):
					var _t5 = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
					if m is Dictionary: m["hp"] = _t5
					else: J.sk(m, "hp", _t5)
					return _t5
				J.mc_forEach((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f4)
				var f = J.m_max_v(J.concat_all([J.to_array(L_GameData.towerStarts())]))
				climb(B, f)
				J.mc_push(out, J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"))
				if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
					L_GameRuns.returnTown()
					pass
				pass
			pass
			if J.exc == null:
				var _rv6 = {"lvl": J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), "best": J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), "path": out}
				J.sk(J.builtin("Math"), "random", (keep.get("rand") if keep is Dictionary else J.g(keep, "rand")))
				L_GamePlayer.save = (keep.get("save") if keep is Dictionary else J.g(keep, "save"))
				L_GameData.S = J.call_static("JSON", "parse", [(keep.get("S") if keep is Dictionary else J.g(keep, "S"))])
				return _rv6
	J.sk(J.builtin("Math"), "random", (keep.get("rand") if keep is Dictionary else J.g(keep, "rand")))
	L_GamePlayer.save = (keep.get("save") if keep is Dictionary else J.g(keep, "save"))
	L_GameData.S = J.call_static("JSON", "parse", [(keep.get("S") if keep is Dictionary else J.g(keep, "S"))])
	J.exc_restore(_xs2)

static func duel(seed_ = null, days = null, trials = null, opts = null):
	opts = (opts if (opts is Array or opts is Dictionary or (opts and opts == opts)) else {})
	var B = {"skills": true, "market": true, "full": true, "off": {}, "faith": (opts.get("faith") if opts is Dictionary else J.g(opts, "faith")), "ult": (opts.get("ult") if opts is Dictionary else J.g(opts, "ult"))}
	var keep = {"S": J.call_static("JSON", "stringify", [L_GameData.S]), "rand": J.g(J.builtin("Math"), "random"), "save": L_GamePlayer.save, "roll": L_GameData.secretRoll}
	var _f1 = func():
		pass
	L_GamePlayer.save = _f1
	var _xs2 = J.exc_save()
	simBot(seed_, B, days)
	pass
	if J.exc == null:
		if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
			L_GameRuns.returnTown()
			pass
		pass
		if J.exc == null:
			town(B)
			pass
			if J.exc == null:
				var snap = J.call_static("JSON", "stringify", [L_GameData.S])
				var _f3 = func(m = null):
					return J.add(J.add(J.gi((m.get("role") if m is Dictionary else J.g(m, "role")), 0.0), L_GameGateRules.rowOf(m)), (m.get("lvl") if m is Dictionary else J.g(m, "lvl")))
				var out = {"lvl": J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), "gates": [], "army": J.mc_join(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3), " ")}
				pass
				if J.exc == null:
					var di = 0.0
					var _first4 = true
					while true:
						if not _first4:
							di = J.n(di) + 1.0
							pass
						_first4 = false
						if not (J.lt(di, (float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)))):
							break
						if not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), di))):
							continue
							pass
						var row = {"gate": J.g(J.gi(L_GameData.DUNGEONS, di), "name")}
						for sec in J.iter([false, true]):
							var win = 0.0
							var turns = 0.0
							var i = 0.0
							var _first5 = true
							while true:
								if not _first5:
									i = J.n(i) + 1.0
									pass
								_first5 = false
								if not (J.lt(i, trials)):
									break
								L_GameData.S = J.call_static("JSON", "parse", [snap])
								if L_GameData.S is Dictionary: L_GameData.S["mode"] = "town"
								else: J.sk(L_GameData.S, "mode", "town")
								if L_GameData.S is Dictionary: L_GameData.S["watches"] = 1.0
								else: J.sk(L_GameData.S, "watches", 1.0)
								if L_GameData.S is Dictionary: L_GameData.S["run"] = null
								else: J.sk(L_GameData.S, "run", null)
								if J.t((opts.get("heat") if opts is Dictionary else J.g(opts, "heat"))):
									L_GameGateRules.setHeat(di, J.m_min_v([(opts.get("heat") if opts is Dictionary else J.g(opts, "heat")), L_GameGateRules.heatMax(di)]))
									pass
								var _f6 = func():
									return sec
								L_GameData.secretRoll = _f6
								L_GameRuns.startRun(di)
								var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
								if r is Dictionary: r["room"] = (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0)
								else: J.sk(r, "room", (J.n((r.get("rooms") if r is Dictionary else J.g(r, "rooms"))) - 1.0))
								L_GameRuns.spawnRoom()
								var g = 0.0
								while true:
									var _c11 = J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")
									if _c11:
										var _t12 = J.n(g)
										g = _t12 + 1.0
										_c11 = (_t12 < 400.0)
									if not (_c11):
										break
									play(B)
									turns = J.n(turns) + 1.0
									pass
								if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
									win = J.n(win) + 1.0
									pass
								else:
									if (((J.t((opts.get("log") if opts is Dictionary else J.g(opts, "log"))) and (sec is Array or sec is Dictionary or (sec and sec == sec))) and J.eq(di, J.g((opts.get("log") if opts is Dictionary else J.g(opts, "log")), "gate"))) and (i is float and i == 0.0)):
										var _f13 = func(l = null):
											return (l.get("m") if l is Dictionary else J.g(l, "m"))
										if row is Dictionary: row["log"] = J.mc_slice((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "full") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "full")) else J.mc_map(J.mc_reverse(J.mc_slice(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"))), _f13)), (-J.n((J.g((opts.get("log") if opts is Dictionary else J.g(opts, "log")), "n") if J.t(J.g((opts.get("log") if opts is Dictionary else J.g(opts, "log")), "n")) else 25.0))))
										else: J.sk(row, "log", J.mc_slice((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "full") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "full")) else J.mc_map(J.mc_reverse(J.mc_slice(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log"))), _f13)), (-J.n((J.g((opts.get("log") if opts is Dictionary else J.g(opts, "log")), "n") if J.t(J.g((opts.get("log") if opts is Dictionary else J.g(opts, "log")), "n")) else 25.0)))))
										var _f14 = func(e = null):
											return (((((J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " ") + J.s((e.get("hp") if e is Dictionary else J.g(e, "hp")))) + "/") + J.s((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp")))) + ((" sh" + J.s((e.get("shield") if e is Dictionary else J.g(e, "shield")))) if J.t((e.get("shield") if e is Dictionary else J.g(e, "shield"))) else ""))
										if row is Dictionary: row["end"] = ((((((((J.s((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))) + " turn ") + J.s(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))) + " foes ") + J.mc_join(J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f14), ", ")) + " P ") + J.s(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"))) + "/") + J.s(L_GamePlayer.pMax()))
										else: J.sk(row, "end", ((((((((J.s((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))) + " turn ") + J.s(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))) + " foes ") + J.mc_join(J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f14), ", ")) + " P ") + J.s(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp"))) + "/") + J.s(L_GamePlayer.pMax())))
										pass
								pass
							J.si(row, ("secret" if (sec is Array or sec is Dictionary or (sec and sec == sec)) else "boss"), (J.s(J.m_round((J.div(J.n(win), J.n(trials)) * 100.0))) + "%"))
							J.si(row, ("secretTurns" if (sec is Array or sec is Dictionary or (sec and sec == sec)) else "bossTurns"), J.m_round(J.div(J.n(turns), J.n(trials))))
							pass
						J.mc_push((out.get("gates") if out is Dictionary else J.g(out, "gates")), row)
						pass
					pass
					if J.exc == null:
						var _rv15 = out
						J.sk(J.builtin("Math"), "random", (keep.get("rand") if keep is Dictionary else J.g(keep, "rand")))
						L_GamePlayer.save = (keep.get("save") if keep is Dictionary else J.g(keep, "save"))
						L_GameData.secretRoll = (keep.get("roll") if keep is Dictionary else J.g(keep, "roll"))
						L_GameData.S = J.call_static("JSON", "parse", [(keep.get("S") if keep is Dictionary else J.g(keep, "S"))])
						return _rv15
	J.sk(J.builtin("Math"), "random", (keep.get("rand") if keep is Dictionary else J.g(keep, "rand")))
	L_GamePlayer.save = (keep.get("save") if keep is Dictionary else J.g(keep, "save"))
	L_GameData.secretRoll = (keep.get("roll") if keep is Dictionary else J.g(keep, "roll"))
	L_GameData.S = J.call_static("JSON", "parse", [(keep.get("S") if keep is Dictionary else J.g(keep, "S"))])
	J.exc_restore(_xs2)

static var _RE0 = J.re("drought|plague|still", "i")
