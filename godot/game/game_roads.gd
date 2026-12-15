# Translated from src/game-roads.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameRoads
extends RefCounted

static var SITE_REST = null
static var SITE_KINDS = null
static var SITE_FIGHT = null
static var ENC_CH = null
static var ENC_TERROR = null
static var ENC_KINDS = null
static var CART_N = null
static var CART_GOLD = null
static var BRIBE_GOLD = null
static var PILGRIM_DREAD = null
static var ORE_K = null
static var ORE_MAX = null
static var ORE_HOLD = null
static var DEN_PELTS = null
static var FORD_TOLL = null
static var HERMIT_TRO = null
static var BOUNTY_TRO = null
static var BOUNTY_GOLD = null
static var RAVEN_GOLD = null
static var MAPSELL_GOLD = null
static var GALLOWS_DREAD = null
static var SCOUT_STEPS = null
static var BEASTS = null
static var BEAST_NAMES = null
static var MAP_SIEGE_FROM = null

static func _top():
	SITE_REST = {"shrine": 7.0, "cross": 3.0, "hermit": 7.0, "mine": 5.0, "gallows": 7.0, "stones": 7.0, "ford": 3.0, "den": 5.0}
	SITE_KINDS = J.call_static("Object", "keys", [SITE_REST])
	SITE_FIGHT = ["mine", "den"]
	ENC_CH = 0.05
	ENC_TERROR = 0.05
	ENC_KINDS = ["patrol", "elite", "cart", "pilgrim"]
	CART_N = 2.0
	CART_GOLD = 6.0
	BRIBE_GOLD = 8.0
	PILGRIM_DREAD = 2.0
	ORE_K = 0.1
	ORE_MAX = 5.0
	ORE_HOLD = 10.0
	DEN_PELTS = 3.0
	FORD_TOLL = 3.0
	HERMIT_TRO = 4.0
	BOUNTY_TRO = 3.0
	BOUNTY_GOLD = 12.0
	RAVEN_GOLD = 300.0
	MAPSELL_GOLD = 60.0
	GALLOWS_DREAD = 1.0
	SCOUT_STEPS = 1.0
	BEASTS = {"wolf": ["Dire Wolf", "striker", 0.9, 1.2], "crow": ["Carrion Crows", "reaper", 0.6, 1.15], "bear": ["Grave Bear", "vanguard", 1.6, 0.9]}
	var _f1 = func(b = null):
		return (b[0] if b is Array and b.size() > 0 else J.gi(b, 0.0))
	BEAST_NAMES = J.mc_map(J.call_static("Object", "values", [BEASTS]), _f1)
	J.call_static("Object", "assign", [L_GameKits.KIT_OF, {"Dire Wolf": "pack", "Carrion Crows": "skirm", "Grave Bear": "frenzy"}])
	MAP_SIEGE_FROM = {"north": [50.0, (-2.0)], "river": [102.0, 44.0], "grave": [46.0, 86.0], "all": [0.0, 70.0]}
	var _f2 = func():
		return (J.mc_every(L_GameMap.MAP_IDS, J.fv(L_GameMap.mapSeen)) if J.t((not not J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))))) else (not not J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))))
	var _f3 = func():
		var _t4 = (J.call_static("Array", "isArray", [J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "rw")]) if J.t((not not J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))))) else (not not J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))))
		return ((J.length_(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "rw")) >= (float(L_GameMap.VALLEY_ROADS.size()) if L_GameMap.VALLEY_ROADS is Array else J.length_(L_GameMap.VALLEY_ROADS))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var _f5 = func():
		return J.ge(L_GamePlayer.T_("mapFord"), 10.0)
	var _f6 = func():
		return J.ge(beastKills(), 30.0)
	var _f7 = func(_p0 = null):
		var id = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var name = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var req = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		var ok = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
		var b_1 = (_p0[4] if _p0 is Array and _p0.size() > 4 else J.gi(_p0, 4.0))
		var r = (_p0[5] if _p0 is Array and _p0.size() > 5 else J.gi(_p0, 5.0))
		for k in J.keys(b_1):
			J.si(b_1, k, J.m_max_v([J.gi(b_1, k), J.m_round((J.n(J.gi(b_1, k)) * J.n(J.gi(L_GamePlayer.RARITY_MUL, r))))]))
			pass
		J.si(L_GamePlayer.TITLE_RARITY, id, r)
		var t = {"id": id, "grp": "Deeds", "name": name, "req": req, "ok": ok, "b": b_1, "r": r}
		J.mc_push(L_GamePlayer.TITLES, t)
		J.si(L_GamePlayer.TITLE, id, t)
	J.mc_forEach([["v_cart", "Cartographer", "Know every place on the Valley map.", _f2, {"xpp": 3.0}, 3.0], ["v_road", "Every Road", "Walk every road of the valley.", _f3, {"goldp": 4.0}, 4.0], ["v_ford", "Ford-Crosser", "Cross the Ford 10 times: by the ferry or through the shallows.", _f5, {"hpp": 2.0}, 2.0], ["v_wolf", "Wolf-Skinner", "Kill 30 beasts in the Wolf Den.", _f6, {"dmgp": 3.0}, 3.0]], _f7)
	var _f8 = func():
		var _t9 = (L_GameMap.MAP_ON if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return ((J.length_(scoutable()) > 0.0) if J.t((J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 4.0) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)) else (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 4.0) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9))
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "roads", "t": "The roads", "m": "The valley has more than gates: shrines, a crossroads, a hermit, a mine, a wolf den and more. Places you do not know yet show as smudges: scout one from the Valley map for a step. Something may wait on the road when you walk; it stays until dawn.", "when": _f8})
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["roads"] = ["sys", "valley"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "roads", ["sys", "valley"])

static func isSite(id = null):
	return (J.mc_includes(SITE_KINDS, J.g(J.gi(L_GameMap.VALLEY_NODES, id), "k")) if J.t((not not J.t(J.gi(L_GameMap.VALLEY_NODES, id)))) else (not not J.t(J.gi(L_GameMap.VALLEY_NODES, id))))

static func siteKind(id = null):
	return J.g((J.gi(L_GameMap.VALLEY_NODES, id) if J.t(J.gi(L_GameMap.VALLEY_NODES, id)) else {}), "k")

static func beastKills():
	var _f1 = func(a = null, n = null):
		return J.add(a, J.bor((J.gi((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), n) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else (L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))), 0.0))
	return J.mc_reduce(BEAST_NAMES, _f1, 0.0)

static func oreUse():
	return J.m_min_v([ORE_MAX, J.bor((J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))), 0.0)])

static func oreK():
	return ((1.0 - (J.n(ORE_K) * J.n(oreUse()))) if (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON)) else 1.0)

static func ravenOn():
	return (not not (J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) and J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "raven"))))

static func priceK():
	return J.m_max_v([1.0, J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")])

static func crossOffer(id = null):
	var h = L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7919.0, J.mc_indexOf(L_GameMap.MAP_IDS, id))
	var o = J.gi(["pedlar", "bounty", "stranger"], J.mod(h, 3.0))
	return ("mapsell" if ((o is String and o == "stranger") and J.t(ravenOn())) else o)

static func crossPot(id = null):
	return J.gi(J.call_static("Object", "keys", [L_GameSkillsMarket.POTIONS]), J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 31.0, J.mc_indexOf(L_GameMap.MAP_IDS, id)), J.length_(J.call_static("Object", "keys", [L_GameSkillsMarket.POTIONS]))))

static func bountyKind():
	var t = ((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})
	var _f1 = func(k = null):
		var _t2 = (not J.mc_startsWith(k, "b:"))
		return (J.ge(J.gi(t, k), BOUNTY_TRO) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _f3 = func(a = null, b = null):
		return ((J.n(J.gi(t, b)) - J.n(J.gi(t, a))) if J.t((J.n(J.gi(t, b)) - J.n(J.gi(t, a)))) else ((-1.0) if J.lt(a, b) else 1.0))
	var _t4 = J.gi(J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [t]), _f1), _f3), 0.0)
	return (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else null)

static func hermitKind():
	var t = ((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})
	var _f1 = func(k = null):
		var _t2 = (not J.mc_startsWith(k, "b:"))
		return (J.ge(J.gi(t, k), HERMIT_TRO) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _f3 = func(a = null, b = null):
		return ((J.n(J.gi(t, b)) - J.n(J.gi(t, a))) if J.t((J.n(J.gi(t, b)) - J.n(J.gi(t, a)))) else ((-1.0) if J.lt(a, b) else 1.0))
	var _t4 = J.gi(J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [t]), _f1), _f3), 0.0)
	return (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else null)

static func lessonKind():
	var K = ((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else {})
	var _f1 = func(n = null):
		return (J.lt(J.bor(J.gi(K, n), 0.0), L_GameData.KNOW_AT) if J.t((J.bor(J.gi(K, n), 0.0) > 0.0)) else (J.bor(J.gi(K, n), 0.0) > 0.0))
	var _f2 = func(a = null, b = null):
		return ((J.bor(J.gi(K, b), 0.0) - J.bor(J.gi(K, a), 0.0)) if J.t((J.bor(J.gi(K, b), 0.0) - J.bor(J.gi(K, a), 0.0))) else ((-1.0) if J.lt(a, b) else 1.0))
	var _t3 = J.gi(J.mc_sort(J.mc_filter(J.mc_concat(L_GamePlayer.allNames(), L_GamePhasesTown.SIEGE_NAMES, BEAST_NAMES), _f1), _f2), 0.0)
	return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else null)

static func gallowsBody(id = null):
	var g = L_GameMap.nearGate(id)
	var _first1 = true
	while true:
		if not _first1:
			g = J.n(g) + -1.0
			pass
		_first1 = false
		if not (J.ge(g, 0.0)):
			break
		var _f2 = func(x = null):
			return J.eq((x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0)), "hexer")
		var m = J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, g), "mobs"), _f2)
		if (m is Array or m is Dictionary or (m and m == m)):
			return {"m": m, "g": g}
			pass
		pass
	return null

static func stoneOmens(id = null):
	var _f1 = func(g = null):
		return L_GamePantheon.godOmens(g)
	var _f2 = func(o = null):
		return J.gi(L_GameGateRules.OMENS, o)
	var L_ = J.mc_filter(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_flatMap(L_GamePantheon.GODS, _f1)]))]), _f2)
	var h = L_GameRivalTrials.dayHash(J.m_floor(J.div(J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), 7.0)), 97.0, J.mc_indexOf(L_GameMap.MAP_IDS, id))
	var _f3 = func(i = null):
		return J.gi(L_, J.mod(J.add(h, (J.n(i) * 5.0)), (float(L_.size()) if L_ is Array else J.length_(L_))))
	var _f4 = func(o_1 = null, i_1 = null, a = null):
		return J.eq(J.mc_indexOf(a, o_1), i_1)
	return J.mc_filter(J.mc_map([0.0, 1.0, 2.0], _f3), _f4)

static func siteOpts(id = null):
	var n = J.gi(L_GameMap.VALLEY_NODES, id)
	if not J.t(isSite(id)):
		return []
		pass
	var out = []
	var _f1 = func(k = null, t = null, why = null):
		return J.mc_push(out, {"k": k, "t": t, "why": (why if (why is Array or why is Dictionary or (why and why == why)) else "")})
	var add = _f1
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var f = L_GamePantheon.faithOf()
	var gold_ = [null]
	var _f2 = func(c = null):
		return ("" if J.ge(J.g(L_GameData.S, "gold"), c) else (("Needs " + J.s(c)) + " gold."))
	gold_[0] = _f2
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "shrine"):
		var g = (n.get("g") if n is Dictionary else J.g(n, "g"))
		if J.eq(f, g):
			J.fcall(add, ["pray", (("Pray: +" + J.s(L_GamePantheon.DEV_SHRINE)) + " devotion")])
			pass
		else:
			if not (f is Array or f is Dictionary or (f and f == f)):
				J.fcall(add, ["swear", ("Swear your oath to " + J.s(J.g(J.gi(L_GamePantheon.FAITH, g), "name"))), ("" if J.t(L_GamePhasesTown.faithOpen()) else (("You may swear an oath from level " + J.s(L_GamePantheon.FAITH_LV)) + "."))])
				pass
			else:
				J.fcall(add, ["convert", (("Convert to " + J.s(J.g(J.gi(L_GamePantheon.FAITH, g), "name"))) + " (keep half your devotion)")])
				if (f is String and f == "dis"):
					J.fcall(add, ["desecrate", "Desecrate it: gold and devotion"])
					pass
				pass
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "cross"):
		var o = crossOffer(id)
		if (o is String and o == "pedlar"):
			var k_1 = crossPot(id)
			var c_1 = J.m_ceil(J.div(J.n(J.mcall(J.gi(L_GameSkillsMarket.POTIONS, k_1), "price", [])), 2.0))
			J.fcall(add, ["pedlar", (((("Buy a " + J.s(J.g(J.gi(L_GameSkillsMarket.POTIONS, k_1), "name"))) + " for ") + J.s(c_1)) + " gold"), ("Your belt is full." if J.ge(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_1), L_GameBrew.beltMax()) else J.fcall(gold_[0], [c_1]))])
			pass
		if (o is String and o == "bounty"):
			var k_2 = bountyKind()
			J.fcall(add, ["bounty", (((("Hand over " + J.s(BOUNTY_TRO)) + " trophies for ") + J.s((J.n(BOUNTY_GOLD) * J.n(priceK())))) + " gold"), ("" if (k_2 is Array or k_2 is Dictionary or (k_2 and k_2 == k_2)) else (("Needs " + J.s(BOUNTY_TRO)) + " trophies of one kind."))])
			pass
		if (o is String and o == "stranger"):
			J.fcall(add, ["raven", (("Buy the stranger's raven for " + J.s(RAVEN_GOLD)) + " gold"), J.fcall(gold_[0], [RAVEN_GOLD])])
			pass
		if (o is String and o == "mapsell"):
			J.fcall(add, ["mapsell", (("Buy a map of two unknown places for " + J.s(MAPSELL_GOLD)) + " gold"), ("Nothing on the roads is unknown to you." if not J.t(J.length_(scoutable())) else J.fcall(gold_[0], [MAPSELL_GOLD]))])
			pass
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "hermit"):
		var k_3 = hermitKind()
		var why_1 = ("" if (k_3 is Array or k_3 is Dictionary or (k_3 and k_3 == k_3)) else (("Needs " + J.s(HERMIT_TRO)) + " trophies of one kind."))
		J.fcall(add, ["page", (("Trade " + J.s(HERMIT_TRO)) + " trophies for a torn page"), (why_1 if (why_1 is Array or why_1 is Dictionary or (why_1 and why_1 == why_1)) else ("He has no page you can read yet." if J.lt(L_GameFaithStory.nextPage(), 0.0) else ""))])
		var l = lessonKind()
		J.fcall(add, ["lesson", ((("Trade " + J.s(HERMIT_TRO)) + " trophies for a lesson") + ((" on " + J.s(l)) if (l is Array or l is Dictionary or (l and l == l)) else "")), (why_1 if (why_1 is Array or why_1 is Dictionary or (why_1 and why_1 == why_1)) else ("" if (l is Array or l is Dictionary or (l and l == l)) else "You are studying no kind."))])
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "mine"):
		J.fcall(add, ["fight", "Go down the mine (two rooms)", ("Only from town." if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else "")])
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "den"):
		J.fcall(add, ["fight", "Go into the den", ("Only from town." if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else "")])
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "gallows"):
		var b = gallowsBody(id)
		J.fcall(add, ["cut", "Cut down the hanged: a hexer's body", ("" if (b is Array or b is Dictionary or (b and b == b)) else "No hexer hangs here yet.")])
		J.fcall(add, ["sing", ((("Sing for them: +" + J.s(L_GamePantheon.DEV_SHRINE)) + " devotion") if (f is String and f == "choir") else "Sing for them: the town calms")])
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "stones"):
		for o_1 in J.iter(stoneOmens(id)):
			J.fcall(add, [("call:" + J.s(o_1)), (("Call " + J.s(J.g(J.gi(L_GameGateRules.OMENS, o_1), "name"))) + " for tomorrow"), ("Tomorrow is already called." if ((J.t((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext"))) and J.eq(J.g((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")), "day"), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0))) and J.eq(J.g((L_GameData.S.get("omenNext") if L_GameData.S is Dictionary else J.g(L_GameData.S, "omenNext")), "by"), "stones")) else "")])
			pass
		pass
	if J.eq((n.get("k") if n is Dictionary else J.g(n, "k")), "ford"):
		J.fcall(add, ["toll", (("Pay the ferryman " + J.s((J.n(FORD_TOLL) * J.n(priceK())))) + " gold: a step less on longer walks today"), ("You paid today." if (J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) and J.eq(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ford"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) else J.fcall(gold_[0], [(J.n(FORD_TOLL) * J.n(priceK()))]))])
		J.fcall(add, ["search", "Search the shallows for a drowned body"])
		pass
	return out

static func siteNeed():
	return 1.0

static func siteWhy(id = null, k = null):
	var _f1 = func(x = null):
		return J.eq((x.get("k") if x is Dictionary else J.g(x, "k")), k)
	var o = J.mc_find(siteOpts(id), _f1)
	if not (o is Array or o is Dictionary or (o and o == o)):
		return "No such choice."
		pass
	if J.t((o.get("why") if o is Dictionary else J.g(o, "why"))):
		return (o.get("why") if o is Dictionary else J.g(o, "why"))
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only from town."
		pass
	if not J.t(L_GameMap.siteReady(id)):
		return "It rests."
		pass
	if not J.t(L_GameMap.mapCan(id, siteNeed())):
		return "Too far for the watches left today."
		pass
	return ""

static func siteAct(id = null, k = null):
	if J.t(siteWhy(id, k)):
		return null
		pass
	var n = J.gi(L_GameMap.VALLEY_NODES, id)
	if J.mc_includes(SITE_FIGHT, (n.get("k") if n is Dictionary else J.g(n, "k"))):
		return ("" if J.t(svStart(id)) else null)
		pass
	var c = siteChoice(id, k, true)
	if (c == null):
		return null
		pass
	if not J.t(L_GameMap.mapGo(id, 1.0)):
		return null
		pass
	var m = siteChoice(id, k, false)
	if (m == null):
		return null
		pass
	var _o1 = L_GameMap.siteState(id)
	var _t2 = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.gi(SITE_REST, (n.get("k") if n is Dictionary else J.g(n, "k"))))
	if _o1 is Dictionary: _o1["rest"] = _t2
	else: J.sk(_o1, "rest", _t2)
	L_GamePlayer.tally("mapSites")
	L_GamePlayer.tally(("site_" + J.s((n.get("k") if n is Dictionary else J.g(n, "k")))))
	L_GamePlayer.notify(m, "ok")
	return m

static func siteChoice(id = null, k = null, dry = null):
	var n = J.gi(L_GameMap.VALLEY_NODES, id)
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var f = L_GamePantheon.faithOf()
	if (k is String and k == "pray"):
		if (not J.eq(f, (n.get("g") if n is Dictionary else J.g(n, "g")))):
			return null
			pass
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			L_GamePantheon.deed((n.get("g") if n is Dictionary else J.g(n, "g")), J.div(J.n(L_GamePantheon.DEV_SHRINE), J.n(J.gi(L_GamePantheon.DEED_K, (n.get("g") if n is Dictionary else J.g(n, "g"))))))
			L_GameVillages.favHook("shrine")
			pass
		return (((("You pray at " + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + ". ") + J.s(J.g(J.gi(L_GamePantheon.FAITH, (n.get("g") if n is Dictionary else J.g(n, "g"))), "name"))) + " hears you.")
		pass
	if (k is String and k == "swear"):
		if ((f is Array or f is Dictionary or (f and f == f)) or not J.t(L_GamePhasesTown.faithOpen())):
			return null
			pass
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			if not J.t(L_GamePantheon.swear((n.get("g") if n is Dictionary else J.g(n, "g")))):
				return null
				pass
			L_GameVillages.favHook("shrine")
			pass
		return (((("You swear your oath to " + J.s(J.g(J.gi(L_GamePantheon.FAITH, (n.get("g") if n is Dictionary else J.g(n, "g"))), "name"))) + " at ") + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + ".")
		pass
	if (k is String and k == "convert"):
		if (not (f is Array or f is Dictionary or (f and f == f)) or J.eq(f, (n.get("g") if n is Dictionary else J.g(n, "g")))):
			return null
			pass
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			if not J.t(L_GamePantheon.convert_((n.get("g") if n is Dictionary else J.g(n, "g")))):
				return null
				pass
			L_GameVillages.favHook("shrine")
			pass
		return (((("You kneel to " + J.s(J.g(J.gi(L_GamePantheon.FAITH, (n.get("g") if n is Dictionary else J.g(n, "g"))), "name"))) + " at ") + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + ". Half your devotion comes with you.")
		pass
	if (k is String and k == "desecrate"):
		if ((not (f is String and f == "dis")) or J.eq((n.get("g") if n is Dictionary else J.g(n, "g")), "dis")):
			return null
			pass
		var g = J.m_round((((10.0 + (J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) * 3.0)) * J.n(J.add(1.0, L_GamePhasesTown.topGate()))) * J.n(L_GameData.ngpReward())))
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			var _o1 = L_GameData.S
			var _t2 = J.add(J.g(_o1, "gold"), g)
			J.sk_acc(_o1, "gold", _t2)
			L_GamePantheon.deed("dis", J.div(10.0, J.n((L_GamePantheon.DEED_K.get("dis") if L_GamePantheon.DEED_K is Dictionary else J.g(L_GamePantheon.DEED_K, "dis")))))
			L_GamePantheon.deedAt("map", "desecrate")
			L_GamePlayer.tally("desecrated")
			L_GameVillages.stand("aldric", (-J.n(L_GameVillages.VIL_DESECRATE)), "a shrine broken")
			L_GamePhyl.corrAltar("a shrine broken")
			pass
		return (((("You break " + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + " and take ") + J.s(g)) + " gold from its offerings.")
		pass
	if (k is String and k == "pedlar"):
		if (not J.eq(crossOffer(id), "pedlar")):
			return null
			pass
		var p = crossPot(id)
		var c = J.m_ceil(J.div(J.n(J.mcall(J.gi(L_GameSkillsMarket.POTIONS, p), "price", [])), 2.0))
		if (J.lt(J.g(L_GameData.S, "gold"), c) or J.ge(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), p), L_GameBrew.beltMax())):
			return null
			pass
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			var _o3 = L_GameData.S
			var _t4 = (J.n(J.g(_o3, "gold")) - J.n(c))
			J.sk_acc(_o3, "gold", _t4)
			var _o5 = (L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))
			var _k6 = p
			var _t7 = J.n(J.gi(_o5, _k6))
			J.si(_o5, _k6, _t7 + 1.0)
			pass
		return (((("A pedlar at the crossroads sells you a " + J.s(J.g(J.gi(L_GameSkillsMarket.POTIONS, p), "name"))) + " for ") + J.s(c)) + " gold.")
		pass
	if (k is String and k == "bounty"):
		if (not J.eq(crossOffer(id), "bounty")):
			return null
			pass
		var t = bountyKind()
		var g_1 = (J.n(BOUNTY_GOLD) * J.n(priceK()))
		if not (t is Array or t is Dictionary or (t and t == t)):
			return null
			pass
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			var _o8 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _k9 = t
			var _t10 = (J.n(J.gi(_o8, _k9)) - J.n(BOUNTY_TRO))
			J.si(_o8, _k9, _t10)
			if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), t)):
				J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), t)
				pass
			var _o11 = L_GameData.S
			var _t12 = J.add(J.g(_o11, "gold"), g_1)
			J.sk_acc(_o11, "gold", _t12)
			L_GamePlayer.tally("bountyCross")
			pass
		return (((("A bounty-man pays " + J.s(g_1)) + " gold for ") + J.s(BOUNTY_TRO)) + " trophies.")
		pass
	if (k is String and k == "raven"):
		if ((not J.eq(crossOffer(id), "stranger")) or J.lt(J.g(L_GameData.S, "gold"), RAVEN_GOLD)):
			return null
			pass
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			var _o13 = L_GameData.S
			var _t14 = (J.n(J.g(_o13, "gold")) - J.n(RAVEN_GOLD))
			J.sk_acc(_o13, "gold", _t14)
			var _o15 = L_GameMap.mapSt()
			var _t16 = 1.0
			if _o15 is Dictionary: _o15["raven"] = _t16
			else: J.sk(_o15, "raven", _t16)
			L_GamePlayer.tally("raven")
			pass
		return "A stranger in grey sells you a raven. It will scout the roads at dawn and watch the nemeses for you."
		pass
	if (k is String and k == "mapsell"):
		if (((not J.eq(crossOffer(id), "mapsell")) or J.lt(J.g(L_GameData.S, "gold"), MAPSELL_GOLD)) or not J.t(J.length_(scoutable()))):
			return null
			pass
		var L_ = J.mc_slice(scoutable(), 0.0, 2.0)
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			var _o17 = L_GameData.S
			var _t18 = (J.n(J.g(_o17, "gold")) - J.n(MAPSELL_GOLD))
			J.sk_acc(_o17, "gold", _t18)
			var _f19 = func(x = null):
				var _o20 = J.g(L_GameMap.mapSt(), "seen")
				var _k21 = x
				var _t22 = true
				J.si(_o20, _k21, _t22)
			J.mc_forEach(L_, _f19)
			pass
		return (("A map-seller marks " + J.mc_join(J.mc_map(L_, J.fv(L_GameMap.nodeName)), " and ")) + " on your map.")
		pass
	if (k is String and k == "page"):
		var t_1 = hermitKind()
		if (not (t_1 is Array or t_1 is Dictionary or (t_1 and t_1 == t_1)) or J.lt(L_GameFaithStory.nextPage(), 0.0)):
			return null
			pass
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			var _o23 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _k24 = t_1
			var _t25 = (J.n(J.gi(_o23, _k24)) - J.n(HERMIT_TRO))
			J.si(_o23, _k24, _t25)
			if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), t_1)):
				J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), t_1)
				pass
			var i = J.bor((L_GameData.S.get("pages") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pages")), 0.0)
			if L_GameData.S is Dictionary: L_GameData.S["pages"] = J.add(i, 1.0)
			else: J.sk(L_GameData.S, "pages", J.add(i, 1.0))
			L_GameResearch.rsGain((L_GameResearch.RS_SRC.get("page") if L_GameResearch.RS_SRC is Dictionary else J.g(L_GameResearch.RS_SRC, "page")), "a page")
			L_GamePlayer.tally("pages")
			L_GamePlayer.moment(((("Torn page " + J.s(J.add(i, 1.0))) + "/") + J.s((float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES)))), "gold")
			return (((((("The hermit gives you a torn page of the Ledger (" + J.s(J.add(i, 1.0))) + "/") + J.s((float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES)))) + "): \"") + J.s(J.g(J.gi(L_GameFaithStory.LORE_PAGES, i), "t"))) + "\". Read it on the Story page (the Ledger).")
			pass
		return ""
		pass
	if (k is String and k == "lesson"):
		var t_2 = hermitKind()
		var l = lessonKind()
		if (not (t_2 is Array or t_2 is Dictionary or (t_2 and t_2 == t_2)) or not (l is Array or l is Dictionary or (l and l == l))):
			return null
			pass
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			var _o26 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
			var _k27 = t_2
			var _t28 = (J.n(J.gi(_o26, _k27)) - J.n(HERMIT_TRO))
			J.si(_o26, _k27, _t28)
			if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), t_2)):
				J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), t_2)
				pass
			J.si((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")), l, L_GameData.KNOW_AT)
			L_GamePlayer.tally("lessons")
			pass
		return (("The hermit tells you all he knows of " + J.s(l)) + ". You have studied its kind.")
		pass
	if (k is String and k == "cut"):
		var b = gallowsBody(id)
		if not (b is Array or b is Dictionary or (b and b == b)):
			return null
			pass
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			var m = (b.get("m") if b is Dictionary else J.g(b, "m"))
			mapBody({"name": (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), "base": (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)), "role": (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), "rankI": (b.get("g") if b is Dictionary else J.g(b, "g")), "lvl": L_GameMap.siteLvl((b.get("g") if b is Dictionary else J.g(b, "g"))), "hf": ((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)) if J.t((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0))) else 1.0), "af": ((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0)) if J.t((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0))) else 1.0), "boss": false, "elite": false, "old": 1.0}, id)
			pass
		return (("You cut down the hanged " + J.s(J.gi((b.get("m") if b is Dictionary else J.g(b, "m")), 0.0))) + ". Its body waits to be raised before dawn.")
		pass
	if (k is String and k == "sing"):
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			L_GamePantheon.deedAt("map", "sing")
			if (f is String and f == "choir"):
				L_GamePantheon.deed("choir", J.div(J.n(L_GamePantheon.DEV_SHRINE), J.n((L_GamePantheon.DEED_K.get("choir") if L_GamePantheon.DEED_K is Dictionary else J.g(L_GamePantheon.DEED_K, "choir")))))
				pass
			else:
				L_GameDread.dread((-J.n(GALLOWS_DREAD)))
				pass
			L_GameVillages.favHook("shrine")
			pass
		return ("You sing for the hanged, and the Choir sings with you." if (f is String and f == "choir") else "You sing for the hanged. The living hear of it, and the town breathes easier.")
		pass
	if J.mc_startsWith(k, "call:"):
		var o = J.mc_slice(k, 5.0)
		if not J.mc_includes(stoneOmens(id), o):
			return null
			pass
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			if L_GameData.S is Dictionary: L_GameData.S["omenNext"] = {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": o, "by": "stones"}
			else: J.sk(L_GameData.S, "omenNext", {"day": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "id": o, "by": "stones"})
			L_GamePlayer.tally("stoneCalls")
			pass
		return (("You call " + J.s(J.g(J.gi(L_GameGateRules.OMENS, o), "name"))) + " at the Nine Stones. Tomorrow belongs to it.")
		pass
	if (k is String and k == "toll"):
		var c_1 = (J.n(FORD_TOLL) * J.n(priceK()))
		if (J.lt(J.g(L_GameData.S, "gold"), c_1) or (J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) and J.eq(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ford"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
			return null
			pass
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			var _o29 = L_GameData.S
			var _t30 = (J.n(J.g(_o29, "gold")) - J.n(c_1))
			J.sk_acc(_o29, "gold", _t30)
			var _o31 = L_GameMap.mapSt()
			var _t32 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
			if _o31 is Dictionary: _o31["ford"] = _t32
			else: J.sk(_o31, "ford", _t32)
			L_GamePlayer.tally("mapFord")
			pass
		return "The ferryman will carry you: a step less on every longer walk today."
		pass
	if (k is String and k == "search"):
		if not (dry is Array or dry is Dictionary or (dry and dry == dry)):
			var g_2 = L_GameMap.nearGate(id)
			var _f33 = func(x_1 = null):
				return (not J.eq((x_1[1] if x_1 is Array and x_1.size() > 1 else J.gi(x_1, 1.0)), "hexer"))
			var m_1 = L_GameData.pick(J.mc_filter(J.g(J.gi(L_GameData.DUNGEONS, g_2), "mobs"), _f33))
			mapBody({"name": (m_1[0] if m_1 is Array and m_1.size() > 0 else J.gi(m_1, 0.0)), "base": (m_1[0] if m_1 is Array and m_1.size() > 0 else J.gi(m_1, 0.0)), "role": (m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)), "rankI": g_2, "lvl": L_GameMap.siteLvl(g_2), "hf": ((m_1[2] if m_1 is Array and m_1.size() > 2 else J.gi(m_1, 2.0)) if J.t((m_1[2] if m_1 is Array and m_1.size() > 2 else J.gi(m_1, 2.0))) else 1.0), "af": ((m_1[3] if m_1 is Array and m_1.size() > 3 else J.gi(m_1, 3.0)) if J.t((m_1[3] if m_1 is Array and m_1.size() > 3 else J.gi(m_1, 3.0))) else 1.0), "boss": false, "elite": false, "cd": "preserved"}, id)
			L_GamePlayer.tally("mapFord")
			L_GameVillages.favHook("ford")
			pass
		return "You pull a drowned body from the shallows, cold and whole (Preserved)."
		pass
	return null

static func mapBody(c = null, s = null):
	var M = L_GameMap.mapSt()
	if M is Dictionary: M["bodies"] = J.mc_slice(J.mc_concat(((M.get("bodies") if M is Dictionary else J.g(M, "bodies")) if J.t((M.get("bodies") if M is Dictionary else J.g(M, "bodies"))) else []), [{"c": c, "s": s}]), (-J.n(L_GameMap.MAP_BODIES)))
	else: J.sk(M, "bodies", J.mc_slice(J.mc_concat(((M.get("bodies") if M is Dictionary else J.g(M, "bodies")) if J.t((M.get("bodies") if M is Dictionary else J.g(M, "bodies"))) else []), [{"c": c, "s": s}]), (-J.n(L_GameMap.MAP_BODIES))))
	if M is Dictionary: M["dug"] = J.add(((M.get("dug") if M is Dictionary else J.g(M, "dug")) if J.t((M.get("dug") if M is Dictionary else J.g(M, "dug"))) else 0.0), 1.0)
	else: J.sk(M, "dug", J.add(((M.get("dug") if M is Dictionary else J.g(M, "dug")) if J.t((M.get("dug") if M is Dictionary else J.g(M, "dug"))) else 0.0), 1.0))

static func svFoe(name = null, role = null, hf = null, af = null, rk = null, lvl = null, elite = null):
	var s = L_GamePlayer.mobStats(rk, lvl, hf, af, false, (not not (elite is Array or elite is Dictionary or (elite and elite == elite))))
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("uid") if _o3 is Dictionary else J.g(_o3, "uid")))
	if _o3 is Dictionary: _o3["uid"] = _t4 + 1.0
	else: J.sk(_o3, "uid", _t4 + 1.0)
	return {"id": ("e" + J.s((_t4 + 1.0))), "name": (((J.s(L_GameData.pick(L_GameData.ELITE)) + " ") if (elite is Array or elite is Dictionary or (elite and elite == elite)) else "") + J.s(name)), "base": name, "role": role, "rankI": rk, "lvl": lvl, "hf": hf, "af": af, "boss": false, "elite": (not not (elite is Array or elite is Dictionary or (elite and elite == elite))), "maxHp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "hp": (s.get("hp") if s is Dictionary else J.g(s, "hp")), "atk": (s.get("atk") if s is Dictionary else J.g(s, "atk")), "dead": false}

static func svStart(id = null, enc = null, esc = null):
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return false
		pass
	if (esc is Array or esc is Dictionary or (esc and esc == esc)):
		if ((not J.t(J.gi(L_GameVillages.VILLAGES, esc)) or (not J.eq(J.g(J.gi(L_GameVillages.VILLAGES, esc), "node"), id))) or not J.t(L_GameMap.mapGo(id, 1.0))):
			return false
			pass
		L_GamePlayer.tally("mapSites")
		pass
	else:
		if (enc is Array or enc is Dictionary or (enc and enc == enc)):
			var E_ = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
			if (not (E_ is Array or E_ is Dictionary or (E_ and E_ == E_)) or not (J.mc_includes(["patrol", "elite"], (E_.get("k") if E_ is Dictionary else J.g(E_, "k"))) or J.t(L_GameSpokes.nemEncN(E_)))):
				return false
				pass
			pass
		else:
			if ((not J.mc_includes(SITE_FIGHT, siteKind(id)) or not J.t(L_GameMap.siteReady(id))) or not J.t(L_GameMap.mapGo(id, 1.0))):
				return false
				pass
			var _o1 = L_GameData.S
			var _t2 = J.n((_o1.get("watches") if _o1 is Dictionary else J.g(_o1, "watches")))
			if _o1 is Dictionary: _o1["watches"] = _t2 + -1.0
			else: J.sk(_o1, "watches", _t2 + -1.0)
			var _o3 = L_GameMap.siteState(id)
			var _t4 = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.gi(SITE_REST, siteKind(id)))
			if _o3 is Dictionary: _o3["rest"] = _t4
			else: J.sk(_o3, "rest", _t4)
			L_GamePlayer.tally("mapSites")
			L_GamePlayer.tally(("site_" + J.s(siteKind(id))))
			pass
	var sg_ = J.m_max_v([0.0, J.m_min_v([(J.n(L_GameData.GATE_N) - 1.0), L_GamePhasesTown.topGate()])])
	var k = ("escort" if (esc is Array or esc is Dictionary or (esc and esc == esc)) else ("enc" if (enc is Array or enc is Dictionary or (enc and enc == enc)) else siteKind(id)))
	var _o5 = L_GameData.S
	var _t6 = J.n((_o5.get("runs") if _o5 is Dictionary else J.g(_o5, "runs")))
	if _o5 is Dictionary: _o5["runs"] = _t6 + 1.0
	else: J.sk(_o5, "runs", _t6 + 1.0)
	if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
	else: J.sk(L_GameData.S, "notices", [])
	if L_GameData.S is Dictionary: L_GameData.S["run"] = {"di": sg_, "sv": k, "svId": (J.g(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "s") if (enc is Array or enc is Dictionary or (enc and enc == enc)) else id), "svE": (J.g(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "k") if (enc is Array or enc is Dictionary or (enc and enc == enc)) else null), "svN": (J.g(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "id") if ((enc is Array or enc is Dictionary or (enc and enc == enc)) and J.eq(J.g(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "k"), "nem")) else null), "svV": (esc if (esc is Array or esc is Dictionary or (esc and esc == esc)) else null), "room": 0.0, "rooms": (2.0 if (k is String and k == "mine") else 1.0), "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0}
	else: J.sk(L_GameData.S, "run", {"di": sg_, "sv": k, "svId": (J.g(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "s") if (enc is Array or enc is Dictionary or (enc and enc == enc)) else id), "svE": (J.g(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "k") if (enc is Array or enc is Dictionary or (enc and enc == enc)) else null), "svN": (J.g(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "id") if ((enc is Array or enc is Dictionary or (enc and enc == enc)) and J.eq(J.g(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "k"), "nem")) else null), "svV": (esc if (esc is Array or esc is Dictionary or (esc and esc == esc)) else null), "room": 0.0, "rooms": (2.0 if (k is String and k == "mine") else 1.0), "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0})
	if (enc is Array or enc is Dictionary or (enc and enc == enc)):
		J.del((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc")
		pass
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
	else: J.sk(L_GameData.S, "mode", "battle")
	L_GamePantheon.titheSouls()
	var _t38 = null
	if (k is String and k == "escort"):
		_t38 = (("You walk beside the cart from " + J.s(J.g(J.gi(L_GameVillages.VILLAGES, esc), "name"))) + ". Something follows it.")
	else:
		var _t54 = null
		if (k is String and k == "mine"):
			_t54 = "You climb down into the Old Iron Mine. Something still digs in the dark."
		else:
			var _t62 = null
			if (k is String and k == "den"):
				_t62 = "You crawl into the Wolf Den. The bones in the doorway are fresh."
			else:
				var _t66 = null
				if J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "svE"), "patrol"):
					_t66 = "A patrol of the living bars the road."
				else:
					var _t68 = null
					if J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "svE"), "nem"):
						var _t69 = L_GameNemesis.nemById(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "svN"))
						_t68 = (J.s(J.g((_t69 if (_t69 is Array or _t69 is Dictionary or (_t69 and _t69 == _t69)) else {"name": "Your nemesis"}), "name")) + " turns to face you on the road.")
					else:
						_t68 = "Something from the gates walks the road, far from home."
					_t66 = _t68
				_t62 = _t66
			_t54 = _t62
		_t38 = _t54
	J.fcall(L_GameRuns.log_, [_t38])
	L_GameRuns.spawnRoom()
	return true

static func svRoom(list = null, r = null, room = null):
	if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "escort"):
		return L_GameVillages.escortRoom(list, r)
		pass
	if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "raid"):
		return L_GameVillages.raidRoom(list, r)
		pass
	var sg_ = (r.get("di") if r is Dictionary else J.g(r, "di"))
	var lv = J.add(J.add(J.g(J.gi(L_GameData.RK, sg_), "lv"), room), (1.0 if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "den") else 0.0))
	if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "mine"):
		var _f1 = func(m = null):
			return (not J.eq((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), "hexer"))
		var M = J.mc_filter(J.g((L_GameData.DUNGEONS[4] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 4 else J.gi(L_GameData.DUNGEONS, 4.0)), "mobs"), _f1)
		var n = (3.0 if (room is float and room == 0.0) else 4.0)
		var i = 0.0
		var _first2 = true
		while true:
			if not _first2:
				i = J.n(i) + 1.0
				pass
			_first2 = false
			if not (J.lt(i, n)):
				break
			var m_1 = L_GameData.pick(M)
			J.mc_push(list, svFoe((m_1[0] if m_1 is Array and m_1.size() > 0 else J.gi(m_1, 0.0)), (m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)), (m_1[2] if m_1 is Array and m_1.size() > 2 else J.gi(m_1, 2.0)), (m_1[3] if m_1 is Array and m_1.size() > 3 else J.gi(m_1, 3.0)), sg_, lv, ((i is float and i == 0.0) if J.t((room is float and room == 1.0)) else (room is float and room == 1.0))))
			pass
		pass
	else:
		if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "den"):
			var b = BEASTS
			J.mc_push(list, svFoe(J.gi((b.get("bear") if b is Dictionary else J.g(b, "bear")), 0.0), J.gi((b.get("bear") if b is Dictionary else J.g(b, "bear")), 1.0), J.gi((b.get("bear") if b is Dictionary else J.g(b, "bear")), 2.0), J.gi((b.get("bear") if b is Dictionary else J.g(b, "bear")), 3.0), sg_, J.add(lv, 1.0), true))
			J.mc_push(list, svFoe(J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 0.0), J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 1.0), J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 2.0), J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 3.0), sg_, lv))
			J.mc_push(list, svFoe(J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 0.0), J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 1.0), J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 2.0), J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 3.0), sg_, lv))
			J.mc_push(list, svFoe(J.gi((b.get("crow") if b is Dictionary else J.g(b, "crow")), 0.0), J.gi((b.get("crow") if b is Dictionary else J.g(b, "crow")), 1.0), J.gi((b.get("crow") if b is Dictionary else J.g(b, "crow")), 2.0), J.gi((b.get("crow") if b is Dictionary else J.g(b, "crow")), 3.0), sg_, lv))
			pass
		else:
			if (J.eq((r.get("svE") if r is Dictionary else J.g(r, "svE")), "nem") and J.t(L_GameSpokes.nemRoad(list, r))):
				pass
			else:
				if J.eq((r.get("svE") if r is Dictionary else J.g(r, "svE")), "patrol"):
					var F = L_GamePhasesTown.SIEGE_FOES
					var _f3 = func(ro = null):
						return J.mc_push(list, svFoe(J.gi(J.gi(F, ro), 0.0), ro, J.gi(J.gi(F, ro), 1.0), J.gi(J.gi(F, ro), 2.0), sg_, lv))
					J.mc_forEach(["vanguard", "striker", "striker"], _f3)
					pass
				else:
					var g = L_GameMap.nearGate(((r.get("svId") if r is Dictionary else J.g(r, "svId")) if J.t((r.get("svId") if r is Dictionary else J.g(r, "svId"))) else "T"))
					var M_1 = J.g(J.gi(L_GameData.DUNGEONS, g), "mobs")
					var m_2 = L_GameData.pick(M_1)
					J.mc_push(list, svFoe((m_2[0] if m_2 is Array and m_2.size() > 0 else J.gi(m_2, 0.0)), (m_2[1] if m_2 is Array and m_2.size() > 1 else J.gi(m_2, 1.0)), (m_2[2] if m_2 is Array and m_2.size() > 2 else J.gi(m_2, 2.0)), (m_2[3] if m_2 is Array and m_2.size() > 3 else J.gi(m_2, 3.0)), g, J.add(J.g(J.gi(L_GameData.RK, g), "lv"), 2.0), true))
					var i_1 = 0.0
					var _first4 = true
					while true:
						if not _first4:
							i_1 = J.n(i_1) + 1.0
							pass
						_first4 = false
						if not (J.lt(i_1, 2.0)):
							break
						var a = L_GameData.pick(M_1)
						J.mc_push(list, svFoe((a[0] if a is Array and a.size() > 0 else J.gi(a, 0.0)), (a[1] if a is Array and a.size() > 1 else J.gi(a, 1.0)), (a[2] if a is Array and a.size() > 2 else J.gi(a, 2.0)), (a[3] if a is Array and a.size() > 3 else J.gi(a, 3.0)), g, J.add(J.g(J.gi(L_GameData.RK, g), "lv"), 1.0)))
						pass
					pass
	return list

static func svCleared(r = null):
	if r is Dictionary: r["cleared"] = true
	else: J.sk(r, "cleared", true)
	var M = L_GameMap.mapSt()
	if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "raid"):
		return L_GameVillages.raidWon(r)
		pass
	if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "mine"):
		var o = (1.0 + (1.0 if (J.m_random() < 0.5) else 0.0))
		if M is Dictionary: M["ore"] = J.m_min_v([ORE_HOLD, J.add(J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0), o)])
		else: J.sk(M, "ore", J.m_min_v([ORE_HOLD, J.add(J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0), o)]))
		L_GamePlayer.tally("ore", o)
		L_GameVillages.favHook("mine")
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((((("You carry " + J.s(o)) + " ore out of the mine (") + J.s((M.get("ore") if M is Dictionary else J.g(M, "ore")))) + " held). Each makes heart-forging ") + J.s(J.m_round((J.n(ORE_K) * 100.0)))) + "% cheaper."), "c": "ok"})
		pass
	else:
		if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "den"):
			if M is Dictionary: M["pelt"] = (J.bor((M.get("pelt") if M is Dictionary else J.g(M, "pelt")), 0.0) + 1.0)
			else: J.sk(M, "pelt", (J.bor((M.get("pelt") if M is Dictionary else J.g(M, "pelt")), 0.0) + 1.0))
			L_GamePlayer.tally("denClears")
			L_GameVillages.favHook("den")
			if J.ge((M.get("pelt") if M is Dictionary else J.g(M, "pelt")), DEN_PELTS):
				var _o1 = M
				var _t2 = (J.n((_o1.get("pelt") if _o1 is Dictionary else J.g(_o1, "pelt"))) - J.n(DEN_PELTS))
				if _o1 is Dictionary: _o1["pelt"] = _t2
				else: J.sk(_o1, "pelt", _t2)
				var b = L_GameData.pick(BEAST_NAMES)
				if L_GameData.S is Dictionary: L_GameData.S["charms"] = ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else [])
				else: J.sk(L_GameData.S, "charms", ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else []))
				J.mc_push((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")), {"k": J.gi(L_GameKits.KIT_OF, b), "src": b})
				L_GamePlayer.tally("charms")
				J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (("The pelts are cured into a charm: " + J.s(L_GameArmy.charmName({"k": J.gi(L_GameKits.KIT_OF, b)}))) + " (in the Army page's pouch)."), "c": "ok"})
				pass
			else:
				J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((("You skin the den's beasts: " + J.s((M.get("pelt") if M is Dictionary else J.g(M, "pelt")))) + "/") + J.s(DEN_PELTS)) + " pelts toward a charm."), "c": "ok"})
				pass
			pass
		else:
			if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "escort"):
				L_GameVillages.escortWon(r)
				pass
			else:
				L_GamePlayer.tally("encWon")
				J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": "The road is clear again.", "c": "ok"})
				pass
	return J.m_round((J.n(J.g(J.gi(L_GameData.RK, (r.get("di") if r is Dictionary else J.g(r, "di"))), "clear")) * (0.25 if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "enc") else 0.5)))

static func svWhere(r = null):
	return (J.g((J.gi(L_GameVillages.VILLAGES, (r.get("svV") if r is Dictionary else J.g(r, "svV"))) if J.t(J.gi(L_GameVillages.VILLAGES, (r.get("svV") if r is Dictionary else J.g(r, "svV")))) else {"name": "a village"}), "name") if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "raid") else (("the road to " + J.s(J.g((J.gi(L_GameVillages.VILLAGES, (r.get("svV") if r is Dictionary else J.g(r, "svV"))) if J.t(J.gi(L_GameVillages.VILLAGES, (r.get("svV") if r is Dictionary else J.g(r, "svV")))) else {"name": "a village"}), "name"))) if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "escort") else ("the road" if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "enc") else ("the Old Iron Mine" if J.eq((r.get("sv") if r is Dictionary else J.g(r, "sv")), "mine") else "the Wolf Den"))))

static func encRoll(d = null, path = null):
	var M = L_GameMap.mapSt()
	if ((not (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON)) or J.t((M.get("enc") if M is Dictionary else J.g(M, "enc")))) or not J.gt(d, 0.0)):
		return null
		pass
	var ch = J.add(ENC_CH, (ENC_TERROR if (J.eq(J.typeof_(J.fv(L_GameDread.dreadBand)), "function") and J.eq(J.g(L_GameDread.dreadBand(), "id"), "terror")) else 0.0))
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, d)):
			break
		if J.lt(J.m_random(), ch):
			var _t2 = J.gi(path, J.m_min_v([((float(path.size()) if path is Array else J.length_(path)) - 1.0), (1.0 + J.m_floor((J.m_random() * J.m_max_v([1.0, ((float(path.size()) if path is Array else J.length_(path)) - 1.0)]))))]))
			var s = (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else "T")
			if M is Dictionary: M["enc"] = {"k": L_GameData.pick(ENC_KINDS), "s": s, "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))}
			else: J.sk(M, "enc", {"k": L_GameData.pick(ENC_KINDS), "s": s, "d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
			L_GamePlayer.tally("encMet")
			L_GamePlayer.notify((J.s(encText((M.get("enc") if M is Dictionary else J.g(M, "enc")))) + " It waits on the Valley map until dawn."), "info")
			return null
			pass
		pass

static func encText(E_ = null):
	var w = L_GameMap.nodeName((E_.get("s") if E_ is Dictionary else J.g(E_, "s")))
	var n = L_GameSpokes.nemEncN(E_)
	if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "nem"):
		return (((((((J.s(L_GameNemesis.nemTitle(n)) + ", bars the road at ") + J.s(w)) + " (Lv +") + J.s(L_GameNemesis.nemUp(n))) + (", an arch-nemesis" if J.t((n.get("arch") if n is Dictionary else J.g(n, "arch"))) else "")) + ").") if (n is Array or n is Dictionary or (n and n == n)) else (("Something that hunted you once waited near " + J.s(w)) + "."))
		pass
	return ((("A patrol of the living stopped you near " + J.s(w)) + ".") if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "patrol") else ((("Something from the gates walks the road near " + J.s(w)) + ".") if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "elite") else ((("A corpse cart creaks along the road near " + J.s(w)) + ".") if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "cart") else (("A pilgrim kneels by the road near " + J.s(w)) + "."))))

static func encGold(k = null):
	return (J.n(((J.n(CART_GOLD) * J.n(CART_N)) if (k is String and k == "cart") else BRIBE_GOLD)) * J.n(priceK()))

static func encOpts():
	var E_ = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
	if not (E_ is Array or E_ is Dictionary or (E_ and E_ == E_)):
		return []
		pass
	var out = []
	var _f1 = func(k = null, t = null, why = null):
		return J.mc_push(out, {"k": k, "t": t, "why": (why if (why is Array or why is Dictionary or (why and why == why)) else "")})
	var add = _f1
	var g = encGold((E_.get("k") if E_ is Dictionary else J.g(E_, "k")))
	var gw = ("" if J.ge(J.g(L_GameData.S, "gold"), g) else (("Needs " + J.s(g)) + " gold."))
	if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "patrol"):
		J.fcall(add, ["fight", "Fight them"])
		J.fcall(add, ["bribe", (("Bribe them: " + J.s(g)) + " gold"), gw])
		pass
	if (J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "elite") or (J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "nem") and J.t(L_GameSpokes.nemEncN(E_)))):
		J.fcall(add, ["fight", "Fight it"])
		pass
	if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "cart"):
		J.fcall(add, ["buy", (((("Buy " + J.s(CART_N)) + " bodies: ") + J.s(g)) + " gold"), gw])
		pass
	if J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "pilgrim"):
		J.fcall(add, ["spare", "Let the pilgrim go: the town calms"])
		J.fcall(add, ["take", "Take the pilgrim's body"])
		pass
	J.fcall(add, ["leave", "Leave it on the road"])
	return out

static func encAct(k = null):
	var E_ = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
	var _f1 = func(o = null):
		return ((not J.t((o.get("why") if o is Dictionary else J.g(o, "why")))) if J.t(J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), k)) else J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), k))
	if ((not (E_ is Array or E_ is Dictionary or (E_ and E_ == E_)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.mc_some(encOpts(), _f1)):
		return null
		pass
	if (k is String and k == "fight"):
		return ("" if J.t(svStart(null, true)) else null)
		pass
	var g = encGold((E_.get("k") if E_ is Dictionary else J.g(E_, "k")))
	var m = null
	if (k is String and k == "bribe"):
		var _o2 = L_GameData.S
		var _t3 = (J.n(J.g(_o2, "gold")) - J.n(g))
		J.sk_acc(_o2, "gold", _t3)
		m = (("You pay the patrol " + J.s(g)) + " gold and walk on.")
		pass
	if (k is String and k == "buy"):
		var _o4 = L_GameData.S
		var _t5 = (J.n(J.g(_o4, "gold")) - J.n(g))
		J.sk_acc(_o4, "gold", _t5)
		var sg_ = J.m_max_v([0.0, J.m_min_v([(J.n(L_GameData.GATE_N) - 1.0), L_GamePhasesTown.topGate()])])
		var i = 0.0
		var _first6 = true
		while true:
			if not _first6:
				i = J.n(i) + 1.0
				pass
			_first6 = false
			if not (J.lt(i, CART_N)):
				break
			var x = L_GameData.pick(J.g(J.gi(L_GameData.DUNGEONS, sg_), "mobs"))
			mapBody({"name": (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), "base": (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), "role": (x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0)), "rankI": sg_, "lvl": L_GameMap.siteLvl(sg_), "hf": ((x[2] if x is Array and x.size() > 2 else J.gi(x, 2.0)) if J.t((x[2] if x is Array and x.size() > 2 else J.gi(x, 2.0))) else 1.0), "af": ((x[3] if x is Array and x.size() > 3 else J.gi(x, 3.0)) if J.t((x[3] if x is Array and x.size() > 3 else J.gi(x, 3.0))) else 1.0), "boss": false, "elite": false, "fresh": 1.0}, (E_.get("s") if E_ is Dictionary else J.g(E_, "s")))
			pass
		L_GamePlayer.tally("cartBought")
		m = (((("The carter sells you " + J.s(CART_N)) + " bodies for ") + J.s(g)) + " gold.")
		pass
	if (k is String and k == "spare"):
		L_GameDread.dread((-J.n(PILGRIM_DREAD)))
		L_GamePlayer.tally("pilgrims")
		L_GameVillages.stand("aldric", L_GameVillages.VIL_PILGRIM, "a pilgrim spared")
		m = "You let the pilgrim go. Word of it reaches the town."
		pass
	if (k is String and k == "take"):
		var F = (L_GamePhasesTown.SIEGE_FOES.get("mender") if L_GamePhasesTown.SIEGE_FOES is Dictionary else J.g(L_GamePhasesTown.SIEGE_FOES, "mender"))
		mapBody({"name": (F[0] if F is Array and F.size() > 0 else J.gi(F, 0.0)), "base": (F[0] if F is Array and F.size() > 0 else J.gi(F, 0.0)), "role": "mender", "rankI": J.m_max_v([0.0, L_GamePhasesTown.topGate()]), "lvl": J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 2.0)]), "hf": (F[1] if F is Array and F.size() > 1 else J.gi(F, 1.0)), "af": (F[2] if F is Array and F.size() > 2 else J.gi(F, 2.0)), "boss": false, "elite": false, "fresh": 1.0}, (E_.get("s") if E_ is Dictionary else J.g(E_, "s")))
		L_GameDread.dread(PILGRIM_DREAD)
		L_GameVillages.stand("aldric", (-J.n(L_GameVillages.VIL_TAKE)), "a pilgrim taken")
		m = "You take the pilgrim. The town hears of that too."
		pass
	if (k is String and k == "leave"):
		m = "You leave it on the road."
		pass
	J.del((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc")
	if (m is Array or m is Dictionary or (m and m == m)):
		L_GamePlayer.notify(m, "info")
		pass
	return m

static func scoutable():
	var _f1 = func(id = null):
		var _f2 = func(_p0 = null):
			var v = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			return L_GameMap.mapSeen(v)
		var _t3 = (not J.t(L_GameMap.mapSeen(id)))
		return (J.mc_some(J.gi(L_GameMap.VALLEY_ADJ, id), _f2) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return J.mc_filter(L_GameMap.MAP_IDS, _f1)

static func scoutWhy(id = null):
	if not (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON)):
		return "The map is off."
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only from town."
		pass
	if not J.mc_includes(scoutable(), id):
		return "No known road leads there."
		pass
	var M = ((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")) if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else {})
	return ("" if ((J.n((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))) - J.m_floor(J.div(J.n(J.add(((M.get("st") if M is Dictionary else J.g(M, "st")) if J.t((M.get("st") if M is Dictionary else J.g(M, "st"))) else 0.0), SCOUT_STEPS)), J.n(L_GameMap.MAP_STEP)))) >= 1.0) else "No watch left today.")

static func scout(id = null):
	if J.t(scoutWhy(id)):
		return false
		pass
	var M = L_GameMap.mapSt()
	if M is Dictionary: M["st"] = J.add(((M.get("st") if M is Dictionary else J.g(M, "st")) if J.t((M.get("st") if M is Dictionary else J.g(M, "st"))) else 0.0), SCOUT_STEPS)
	else: J.sk(M, "st", J.add(((M.get("st") if M is Dictionary else J.g(M, "st")) if J.t((M.get("st") if M is Dictionary else J.g(M, "st"))) else 0.0), SCOUT_STEPS))
	if M is Dictionary: M["steps"] = J.add(((M.get("steps") if M is Dictionary else J.g(M, "steps")) if J.t((M.get("steps") if M is Dictionary else J.g(M, "steps"))) else 0.0), SCOUT_STEPS)
	else: J.sk(M, "steps", J.add(((M.get("steps") if M is Dictionary else J.g(M, "steps")) if J.t((M.get("steps") if M is Dictionary else J.g(M, "steps"))) else 0.0), SCOUT_STEPS))
	while J.ge((M.get("st") if M is Dictionary else J.g(M, "st")), L_GameMap.MAP_STEP):
		var _o1 = M
		var _t2 = (J.n((_o1.get("st") if _o1 is Dictionary else J.g(_o1, "st"))) - J.n(L_GameMap.MAP_STEP))
		if _o1 is Dictionary: _o1["st"] = _t2
		else: J.sk(_o1, "st", _t2)
		var _o3 = L_GameData.S
		var _t4 = J.n((_o3.get("watches") if _o3 is Dictionary else J.g(_o3, "watches")))
		if _o3 is Dictionary: _o3["watches"] = _t4 + -1.0
		else: J.sk(_o3, "watches", _t4 + -1.0)
		L_GamePlayer.tally("mapW")
		pass
	J.si((M.get("seen") if M is Dictionary else J.g(M, "seen")), id, true)
	L_GamePlayer.tally("scouted")
	L_GamePlayer.tally("mapSteps", SCOUT_STEPS)
	return true

static func roadsDawn():
	if (not J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) or not (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON))):
		return null
		pass
	var M = (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))
	if M is Dictionary: M["seen"] = ((M.get("seen") if M is Dictionary else J.g(M, "seen")) if J.t((M.get("seen") if M is Dictionary else J.g(M, "seen"))) else {})
	else: J.sk(M, "seen", ((M.get("seen") if M is Dictionary else J.g(M, "seen")) if J.t((M.get("seen") if M is Dictionary else J.g(M, "seen"))) else {}))
	if (not J.t((M.get("raven") if M is Dictionary else J.g(M, "raven"))) and J.ge(L_GamePhasesTown.bl("library"), 3.0)):
		if M is Dictionary: M["raven"] = 1.0
		else: J.sk(M, "raven", 1.0)
		L_GamePlayer.notify("A raven has nested in the Library. It will scout the roads at dawn and watch the nemeses for you.", "ok")
		pass
	var _f1 = func(who = null):
		var L_ = scoutable()
		if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
			return null
			pass
		var id = J.gi(L_, J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (float(L_GameMap.MAP_IDS.size()) if L_GameMap.MAP_IDS is Array else J.length_(L_GameMap.MAP_IDS)), (float(who.size()) if who is Array else J.length_(who))), (float(L_.size()) if L_ is Array else J.length_(L_))))
		J.si((M.get("seen") if M is Dictionary else J.g(M, "seen")), id, true)
		L_GamePlayer.tally("scouted")
		L_GamePlayer.notify((((J.s(who) + " found ") + J.s(L_GameMap.nodeName(id))) + " on the Valley map."), "info")
	var look = _f1
	if J.ge(L_GamePhasesTown.bl("war"), 2.0):
		J.fcall(look, ["The War table's scouts"])
		pass
	if J.t((M.get("raven") if M is Dictionary else J.g(M, "raven"))):
		J.fcall(look, ["Your raven"])
		pass

static func mapNems():
	var _f1 = func(n = null):
		var _t3 = J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g")))
		if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
			var _t4 = L_GameSpokes.nemOut(n)
			_t3 = (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else ravenOn())
		return _t3
	var _f5 = func(n_1 = null):
		return {"n": n_1, "at": L_GameSpokes.nemNode(n_1)}
	return J.mc_map(J.mc_filter(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), _f1), _f5)

static func mapSquads():
	var _f1 = func(x = null):
		return {"x": x, "at": ("tw" if (J.t((x.get("t") if x is Dictionary else J.g(x, "t"))) and J.eq(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "k"), "band")) else (L_GameMap.gateNode((x.get("di") if x is Dictionary else J.g(x, "di"))) if J.t(J.gi(L_GameData.DUNGEONS, (x.get("di") if x is Dictionary else J.g(x, "di")))) else null))}
	var _f2 = func(o = null):
		return (J.gi(L_GameMap.VALLEY_NODES, (o.get("at") if o is Dictionary else J.g(o, "at"))) if J.t((o.get("at") if o is Dictionary else J.g(o, "at"))) else (o.get("at") if o is Dictionary else J.g(o, "at")))
	return J.mc_filter(J.mc_map(((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if J.t((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))) else []), _f1), _f2)

static func mapSiegeRoad():
	return (L_GameSiege2.siegeRoad() if (J.eq(J.typeof_(J.fv(L_GamePhasesTown.siegeWarned)), "function") and J.t(L_GamePhasesTown.siegeWarned())) else null)

static func roadsFix(q = null, o = null):
	if J.call_static("Array", "isArray", [(q.get("rw") if q is Dictionary else J.g(q, "rw"))]):
		var _f1 = func(j = null):
			var _t2 = J.call_static("Number", "isInteger", [j])
			var _t3 = (J.ge(j, 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
			return (J.lt(j, (float(L_GameMap.VALLEY_ROADS.size()) if L_GameMap.VALLEY_ROADS is Array else J.length_(L_GameMap.VALLEY_ROADS))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		var _f4 = func(a = null, b = null):
			return (J.n(a) - J.n(b))
		if o is Dictionary: o["rw"] = J.mc_sort(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter((q.get("rw") if q is Dictionary else J.g(q, "rw")), _f1)]))]), _f4)
		else: J.sk(o, "rw", J.mc_sort(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter((q.get("rw") if q is Dictionary else J.g(q, "rw")), _f1)]))]), _f4))
		pass
	if (J.is_finite_((q.get("ford") if q is Dictionary else J.g(q, "ford"))) and J.gt((q.get("ford") if q is Dictionary else J.g(q, "ford")), 0.0)):
		if o is Dictionary: o["ford"] = J.m_floor((q.get("ford") if q is Dictionary else J.g(q, "ford")))
		else: J.sk(o, "ford", J.m_floor((q.get("ford") if q is Dictionary else J.g(q, "ford"))))
		pass
	if (J.is_finite_((q.get("ore") if q is Dictionary else J.g(q, "ore"))) and J.gt((q.get("ore") if q is Dictionary else J.g(q, "ore")), 0.0)):
		if o is Dictionary: o["ore"] = J.m_min_v([ORE_HOLD, J.m_floor((q.get("ore") if q is Dictionary else J.g(q, "ore")))])
		else: J.sk(o, "ore", J.m_min_v([ORE_HOLD, J.m_floor((q.get("ore") if q is Dictionary else J.g(q, "ore")))]))
		pass
	if (J.is_finite_((q.get("pelt") if q is Dictionary else J.g(q, "pelt"))) and J.gt((q.get("pelt") if q is Dictionary else J.g(q, "pelt")), 0.0)):
		if o is Dictionary: o["pelt"] = J.m_min_v([(J.n(DEN_PELTS) - 1.0), J.m_floor((q.get("pelt") if q is Dictionary else J.g(q, "pelt")))])
		else: J.sk(o, "pelt", J.m_min_v([(J.n(DEN_PELTS) - 1.0), J.m_floor((q.get("pelt") if q is Dictionary else J.g(q, "pelt")))]))
		pass
	if J.t((q.get("raven") if q is Dictionary else J.g(q, "raven"))):
		if o is Dictionary: o["raven"] = 1.0
		else: J.sk(o, "raven", 1.0)
		pass
	var E_ = (q.get("enc") if q is Dictionary else J.g(q, "enc"))
	if ((((E_ is Array or E_ is Dictionary or (E_ and E_ == E_)) and J.eq(J.typeof_(E_), "object")) and J.mc_includes(ENC_KINDS, (E_.get("k") if E_ is Dictionary else J.g(E_, "k")))) and J.t(J.gi(L_GameMap.VALLEY_NODES, (E_.get("s") if E_ is Dictionary else J.g(E_, "s"))))):
		if o is Dictionary: o["enc"] = {"k": (E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "s": (E_.get("s") if E_ is Dictionary else J.g(E_, "s")), "d": (J.m_floor((E_.get("d") if E_ is Dictionary else J.g(E_, "d"))) if J.is_finite_((E_.get("d") if E_ is Dictionary else J.g(E_, "d"))) else 0.0)}
		else: J.sk(o, "enc", {"k": (E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "s": (E_.get("s") if E_ is Dictionary else J.g(E_, "s")), "d": (J.m_floor((E_.get("d") if E_ is Dictionary else J.g(E_, "d"))) if J.is_finite_((E_.get("d") if E_ is Dictionary else J.g(E_, "d"))) else 0.0)})
		pass
	else:
		if (((((E_ is Array or E_ is Dictionary or (E_ and E_ == E_)) and J.eq(J.typeof_(E_), "object")) and J.eq((E_.get("k") if E_ is Dictionary else J.g(E_, "k")), "nem")) and J.t(J.gi(L_GameMap.VALLEY_NODES, (E_.get("s") if E_ is Dictionary else J.g(E_, "s"))))) and J.call_static("Number", "isInteger", [(E_.get("id") if E_ is Dictionary else J.g(E_, "id"))])):
			if o is Dictionary: o["enc"] = {"k": "nem", "s": (E_.get("s") if E_ is Dictionary else J.g(E_, "s")), "d": (J.m_floor((E_.get("d") if E_ is Dictionary else J.g(E_, "d"))) if J.is_finite_((E_.get("d") if E_ is Dictionary else J.g(E_, "d"))) else 0.0), "id": (E_.get("id") if E_ is Dictionary else J.g(E_, "id"))}
			else: J.sk(o, "enc", {"k": "nem", "s": (E_.get("s") if E_ is Dictionary else J.g(E_, "s")), "d": (J.m_floor((E_.get("d") if E_ is Dictionary else J.g(E_, "d"))) if J.is_finite_((E_.get("d") if E_ is Dictionary else J.g(E_, "d"))) else 0.0), "id": (E_.get("id") if E_ is Dictionary else J.g(E_, "id"))})
			pass

