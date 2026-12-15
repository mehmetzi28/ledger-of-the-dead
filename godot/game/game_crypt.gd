# Translated from src/game-crypt.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameCrypt
extends RefCounted

static var CR_DAWN = null
static var CRYPT_ON = null
static var CR_MAX = null
static var CR_POST = null
static var CR_TRAPS = null
static var CR_ROOM_G = null
static var CR_RETYPE = null
static var CR_TURNS = null
static var CR_GAP = null
static var CR_SHARES = null
static var CR_LOG = null
static var CR_RISE = null
static var CR_HALL = null
static var CR_WORKS = null
static var CR_SHRINE = null
static var CR_SHRINE_MAX = null
static var CR_LOST = null
static var CR_XP = null
static var CR_DELVER_G = null
static var CR_WATCH_ATK = null
static var CR_ROOM = null
static var CR_TYPES = null
static var CR_TRAP = null
static var CR_BAND = null
static var CR_POW = null
static var CR_DELVERS = null

static func _top():
	CR_DAWN = null
	CRYPT_ON = true
	CR_MAX = 8.0
	CR_POST = 3.0
	CR_TRAPS = 2.0
	CR_ROOM_G = 2000.0
	CR_RETYPE = 500.0
	CR_TURNS = 20.0
	CR_GAP = [5.0, 8.0]
	CR_SHARES = [0.05, 0.1, 0.15]
	CR_LOG = 6.0
	CR_RISE = 0.6
	CR_HALL = 0.1
	CR_WORKS = 0.25
	CR_SHRINE = 0.05
	CR_SHRINE_MAX = 6.0
	CR_LOST = 0.25
	CR_XP = 0.08
	CR_DELVER_G = 50000.0
	CR_WATCH_ATK = 1.5
	CR_ROOM = J.data("game_crypt", "CR_ROOM")
	CR_TYPES = ["hall", "stair", "vault", "maze", "shrine", "works"]
	CR_TRAP = J.data("game_crypt", "CR_TRAP")
	CR_BAND = J.data("game_crypt", "CR_BAND")
	CR_POW = 1.3
	CR_DELVERS = J.data("game_crypt", "CR_DELVERS")
	var _f1 = func():
		var R = {"Paladin": "vanguard", "Ranger": "striker", "Priest": "mender", "Rogue": "striker"}
		for k in J.keys(R):
			if not J.t(J.gi(L_GameSkillsMarket.TROPHY, ("d:" + J.s(k)))):
				J.si(L_GameSkillsMarket.TROPHY, ("d:" + J.s(k)), {"name": (("Delver " + J.s(k)) + "'s Seal"), "value": 300.0, "ico": k, "rankI": 5.0, "gate": null, "role": J.gi(R, k)})
				pass
			pass
	J.fcall(_f1, [])
	var _f2 = func():
		return J.ge(L_GamePlayer.T_("crRepelled"), 1.0)
	var _f3 = func():
		return J.ge(L_GamePlayer.T_("crTen"), 1.0)
	var _f4 = func():
		return J.ge(L_GamePlayer.T_("crDelvers"), 1.0)
	var _f5 = func():
		return J.ge(L_GamePlayer.T_("crypt8"), 1.0)
	var _f6 = func():
		return J.ge(L_GamePlayer.T_("crMirror"), 1.0)
	var _f7 = func():
		return J.ge(L_GamePlayer.T_("crWatch"), 10.0)
	var _f8 = func(_p0 = null):
		var id = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var name = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var req = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		var ok = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
		var b = (_p0[4] if _p0 is Array and _p0.size() > 4 else J.gi(_p0, 4.0))
		var r = (_p0[5] if _p0 is Array and _p0.size() > 5 else J.gi(_p0, 5.0))
		for k_1 in J.keys(b):
			J.si(b, k_1, J.m_max_v([J.gi(b, k_1), J.m_round((J.n(J.gi(b, k_1)) * J.n(J.gi(L_GamePlayer.RARITY_MUL, r))))]))
			pass
		J.si(L_GamePlayer.TITLE_RARITY, id, r)
		var t = {"id": id, "grp": "Deeds", "name": name, "req": req, "ok": ok, "b": b, "r": r}
		J.mc_push(L_GamePlayer.TITLES, t)
		J.si(L_GamePlayer.TITLE, id, t)
	J.mc_forEach([["cr_keeper", "Dungeon Keeper", "Repel a band of tomb robbers from your crypt.", _f2, {"mpow": 1.0}, 1.0], ["cr_nothing", "Nothing Taken", "Repel ten raids on your crypt in a row.", _f3, {"goldp": 3.0}, 4.0], ["cr_adv", "Adventurer's End", "Repel a party of delver heroes.", _f4, {"mpow": 3.0}, 4.0], ["cr_eight", "Eight Rooms", "Dig the crypt to eight rooms.", _f5, {"goldp": 2.0}, 3.0], ["cr_mirror", "Mirror of Names", "Set a Mirror of Names in your crypt.", _f6, {"mpow": 2.0}, 3.0], ["cr_home", "Home Ground", "Stand watch in your crypt ten times.", _f7, {"hpp": 2.0}, 3.0]], _f8)

static func cryptOpen():
	var _t1 = (L_GamePhasesTown.townOpen() if J.t(((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (CRYPT_ON is Array or CRYPT_ON is Dictionary or (CRYPT_ON and CRYPT_ON == CRYPT_ON)) else CRYPT_ON)) else ((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (CRYPT_ON is Array or CRYPT_ON is Dictionary or (CRYPT_ON and CRYPT_ON == CRYPT_ON)) else CRYPT_ON))
	return (J.ge(L_GamePhasesTown.bl("crypt"), 1.0) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func crSt():
	if not J.t((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt"))):
		if L_GameData.S is Dictionary: L_GameData.S["crypt"] = {"rooms": [{"t": "treasure", "tr": []}], "share": 0.1, "next": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (CR_GAP[1] if CR_GAP is Array and CR_GAP.size() > 1 else J.gi(CR_GAP, 1.0)))}
		else: J.sk(L_GameData.S, "crypt", {"rooms": [{"t": "treasure", "tr": []}], "share": 0.1, "next": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (CR_GAP[1] if CR_GAP is Array and CR_GAP.size() > 1 else J.gi(CR_GAP, 1.0)))})
		pass
	return (L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt"))

static func crGet():
	return ((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")) if J.t((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt"))) else {"rooms": [{"t": "treasure", "tr": []}], "share": 0.1, "next": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (CR_GAP[1] if CR_GAP is Array and CR_GAP.size() > 1 else J.gi(CR_GAP, 1.0)))})

static func cryptCap():
	return J.m_min_v([CR_MAX, J.add(3.0, L_GamePhasesTown.bl("crypt"))])

static func crRoomG():
	return (J.n(CR_ROOM_G) * J.length_(J.g(crGet(), "rooms")))

static func crPosts(i = null):
	var _f1 = func(m = null):
		return ((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")) if J.t(J.eq((m.get("post") if m is Dictionary else J.g(m, "post")), i)) else J.eq((m.get("post") if m is Dictionary else J.g(m, "post")), i))
	return J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1)

static func crPostable(m = null):
	var _t1 = ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if J.t(((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m))))) else ((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m)))))
	return (J.mc_includes(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), m) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func crAddWhy(t = null):
	if not J.t(cryptOpen()):
		return "Needs the Crypt."
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if (not J.t(J.gi(CR_ROOM, t)) or (t is String and t == "treasure")):
		return "No such room."
		pass
	if J.ge(J.length_(J.g(crGet(), "rooms")), cryptCap()):
		return (("The crypt holds " + J.s(cryptCap())) + " rooms at this Crypt level.")
		pass
	if ((t is String and t == "shrine") and not ((not J.eq(J.typeof_(L_GameSpirit.SPIRIT_ON), "undefined")) and (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON)))):
		return "Needs the spirits."
		pass
	if ((t is String and t == "works") and not ((not J.eq(J.typeof_(L_GameWorkshop.CONS_ON), "undefined")) and (L_GameWorkshop.CONS_ON is Array or L_GameWorkshop.CONS_ON is Dictionary or (L_GameWorkshop.CONS_ON and L_GameWorkshop.CONS_ON == L_GameWorkshop.CONS_ON)))):
		return "Needs the constructs."
		pass
	if J.lt(J.g(L_GameData.S, "gold"), crRoomG()):
		return (("Needs " + J.s(crRoomG())) + " gold.")
		pass
	return ""

static func crAdd(t = null):
	if J.t(crAddWhy(t)):
		return false
		pass
	var C = crSt()
	var ti = (J.length_((C.get("rooms") if C is Dictionary else J.g(C, "rooms"))) - 1.0)
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(crRoomG()))
	J.sk_acc(_o1, "gold", _t2)
	for m in J.iter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])):
		if J.eq((m.get("post") if m is Dictionary else J.g(m, "post")), ti):
			if m is Dictionary: m["post"] = J.add(ti, 1.0)
			else: J.sk(m, "post", J.add(ti, 1.0))
			pass
		pass
	J.mc_splice((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), ti, 0.0, {"t": t, "tr": []})
	L_GamePlayer.tally("cryptRooms")
	if J.ge(J.length_((C.get("rooms") if C is Dictionary else J.g(C, "rooms"))), CR_MAX):
		L_GamePlayer.tally("crypt8")
		pass
	return true

static func crRetype(i = null, t = null):
	var C = crSt()
	var R = J.gi((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), J.bor(i, 0.0))
	if ((((((not J.t(cryptOpen()) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not (R is Array or R is Dictionary or (R and R == R))) or J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "treasure")) or not J.mc_includes(CR_TYPES, t)) or J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), t)) or J.lt(J.g(L_GameData.S, "gold"), CR_RETYPE)):
		return false
		pass
	if ((t is String and t == "shrine") and not ((not J.eq(J.typeof_(L_GameSpirit.SPIRIT_ON), "undefined")) and (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON)))):
		return false
		pass
	if ((t is String and t == "works") and not ((not J.eq(J.typeof_(L_GameWorkshop.CONS_ON), "undefined")) and (L_GameWorkshop.CONS_ON is Array or L_GameWorkshop.CONS_ON is Dictionary or (L_GameWorkshop.CONS_ON and L_GameWorkshop.CONS_ON == L_GameWorkshop.CONS_ON)))):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(CR_RETYPE))
	J.sk_acc(_o1, "gold", _t2)
	if R is Dictionary: R["t"] = t
	else: J.sk(R, "t", t)
	return true

static func crPost(uid = null, i = null):
	var C = crSt()
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1)
	if ((not J.t(cryptOpen()) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(crPostable(m))):
		return false
		pass
	if ((i == null) or J.lt(i, 0.0)):
		J.del(m, "post")
		return true
		pass
	i = J.bor(i, 0.0)
	var _f2 = func(x_1 = null):
		return (not J.eq(x_1, m))
	if (not J.t(J.gi((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), i)) or J.ge(J.length_(J.mc_filter(crPosts(i), _f2)), CR_POST)):
		return false
		pass
	if m is Dictionary: m["post"] = i
	else: J.sk(m, "post", i)
	return true

static func crTrapWhy(i = null, k = null):
	var C = crGet()
	var R = J.gi((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), J.bor(i, 0.0))
	var T_ = J.gi(CR_TRAP, k)
	if not J.t(cryptOpen()):
		return "Needs the Crypt."
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if (not (R is Array or R is Dictionary or (R and R == R)) or not (T_ is Array or T_ is Dictionary or (T_ and T_ == T_))):
		return "No such trap."
		pass
	if J.ge(J.length_((R.get("tr") if R is Dictionary else J.g(R, "tr"))), CR_TRAPS):
		return "Two traps a room."
		pass
	if J.mc_includes((R.get("tr") if R is Dictionary else J.g(R, "tr")), k):
		return "Already set here."
		pass
	if J.lt(J.g(L_GameData.S, "gold"), crTrapG(T_)):
		return (("Needs " + J.s(crTrapG(T_))) + " gold.")
		pass
	if (J.t((T_.get("d") if T_ is Dictionary else J.g(T_, "d"))) and J.lt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (T_.get("d") if T_ is Dictionary else J.g(T_, "d")))):
		return (("Needs " + J.s((T_.get("d") if T_ is Dictionary else J.g(T_, "d")))) + " bone dust.")
		pass
	return ""

static func crTrap(i = null, k = null):
	if J.t(crTrapWhy(i, k)):
		return false
		pass
	var T_ = J.gi(CR_TRAP, k)
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(crTrapG(T_)))
	J.sk_acc(_o1, "gold", _t2)
	if J.t((T_.get("d") if T_ is Dictionary else J.g(T_, "d"))):
		var _o3 = L_GameData.S
		var _t4 = (J.n((_o3.get("dust") if _o3 is Dictionary else J.g(_o3, "dust"))) - J.n((T_.get("d") if T_ is Dictionary else J.g(T_, "d"))))
		if _o3 is Dictionary: _o3["dust"] = _t4
		else: J.sk(_o3, "dust", _t4)
		pass
	J.mc_push(J.g(J.gi(J.g(crSt(), "rooms"), J.bor(i, 0.0)), "tr"), k)
	L_GamePlayer.tally("cryptTraps")
	if (k is String and k == "mirror"):
		L_GamePlayer.tally("crMirror")
		pass
	return true

static func crUntrap(i = null, k = null):
	var R = J.gi(J.g(crSt(), "rooms"), J.bor(i, 0.0))
	if (not (R is Array or R is Dictionary or (R and R == R)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return false
		pass
	var j = J.mc_indexOf((R.get("tr") if R is Dictionary else J.g(R, "tr")), k)
	if J.lt(j, 0.0):
		return false
		pass
	J.mc_splice((R.get("tr") if R is Dictionary else J.g(R, "tr")), j, 1.0)
	return true

static func crShare(v = null):
	if (not J.mc_includes(CR_SHARES, J.n(v)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return false
		pass
	var _o1 = crSt()
	var _t2 = J.n(v)
	if _o1 is Dictionary: _o1["share"] = _t2
	else: J.sk(_o1, "share", _t2)
	return true

static func crDefault():
	if (not J.t(cryptOpen()) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return false
		pass
	var C = crSt()
	var want = ["stair", "hall", "vault", "maze", "hall", "stair", "vault"]
	while (J.lt(J.length_((C.get("rooms") if C is Dictionary else J.g(C, "rooms"))), cryptCap()) and J.gt(J.g(L_GameData.S, "gold"), (J.n(crRoomG()) * 3.0))):
		if not J.t(crAdd((J.gi(want, (J.length_((C.get("rooms") if C is Dictionary else J.g(C, "rooms"))) - 1.0)) if J.t(J.gi(want, (J.length_((C.get("rooms") if C is Dictionary else J.g(C, "rooms"))) - 1.0))) else "hall"))):
			break
			pass
		pass
	crAutoPost()
	return true

static func crAutoPost():
	if not J.t(cryptOpen()):
		return null
		pass
	var C = crSt()
	var _f1 = func(m = null):
		return crPostable(m)
	var _f2 = func(a = null, b = null):
		return (J.n(L_GamePhasesTown.mPower(b)) - J.n(L_GamePhasesTown.mPower(a)))
	var pool = J.mc_sort(J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1), _f2)
	var _f3 = func(m_1 = null):
		J.del(m_1, "post")
	J.mc_forEach(pool, _f3)
	var _f4 = func(m_2 = null, t = null):
		return ((2.0 if J.eq((m_2.get("role") if m_2 is Dictionary else J.g(m_2, "role")), "vanguard") else 1.0) if ((t is String and t == "stair") or (t is String and t == "vault")) else ((2.0 if J.eq((m_2.get("role") if m_2 is Dictionary else J.g(m_2, "role")), "mender") else 1.0) if (t is String and t == "hall") else ((3.0 if J.t((m_2.get("cons") if m_2 is Dictionary else J.g(m_2, "cons"))) else 1.0) if (t is String and t == "works") else 1.0)))
	var fit = _f4
	var i = (J.length_((C.get("rooms") if C is Dictionary else J.g(C, "rooms"))) - 1.0)
	var _first5 = true
	while true:
		if not _first5:
			i = J.n(i) + -1.0
			pass
		_first5 = false
		if not (J.ge(i, 0.0)):
			break
		var t_1 = J.g(J.gi((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), i), "t")
		var k = 0.0
		var _first6 = true
		while true:
			if not _first6:
				k = J.n(k) + 1.0
				pass
			_first6 = false
			if not (J.lt(k, CR_POST)):
				break
			var _f7 = func(m_3 = null, x = null):
				return [x, J.add((J.n(J.fcall(fit, [m_3, t_1])) * 1000.0), L_GamePhasesTown.mPower(m_3))]
			var _f8 = func(a_1 = null, b_1 = null):
				return (J.n((b_1[1] if b_1 is Array and b_1.size() > 1 else J.gi(b_1, 1.0))) - J.n((a_1[1] if a_1 is Array and a_1.size() > 1 else J.gi(a_1, 1.0))))
			var j = J.gi(J.mc_sort(J.mc_map(pool, _f7), _f8), 0.0)
			if not (j is Array or j is Dictionary or (j and j == j)):
				break
				pass
			J.sk(J.gi(pool, (j[0] if j is Array and j.size() > 0 else J.gi(j, 0.0))), "post", i)
			J.mc_splice(pool, (j[0] if j is Array and j.size() > 0 else J.gi(j, 0.0)), 1.0)
			pass
		pass

static func crBandsOpen():
	var C = crGet()
	var L_ = ["robbers"]
	if (J.length_((C.get("rooms") if C is Dictionary else J.g(C, "rooms"))) >= 3.0):
		J.mc_push(L_, "hunters")
		pass
	if (J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])) and J.ge(L_GameSiege2.siegeTier(), 2.0)):
		J.mc_push(L_, "templars")
		pass
	if ((((J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) and J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"))) and (J.bor(J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "ch"), 0.0) >= 2.0)) and not J.t(J.g(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "arc"), "end"))) or J.t(L_GameAfter.succThieves())):
		J.mc_push(L_, "thieves")
		pass
	if (J.ge(J.g(L_GameData.S, "gold"), CR_DELVER_G) and (not J.eq(J.g(L_GameDread.dreadBand(), "id"), "terror"))):
		J.mc_push(L_, "delvers")
		pass
	if J.t(L_GameSpokes.spkVbOpen((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))):
		J.mc_push(L_, "village")
		pass
	return L_

static func crBand(day = null):
	var L_ = crBandsOpen()
	if (J.mc_includes(L_, "delvers") and J.eq(J.mod(L_GameRivalTrials.dayHash(day, 3553.0), 3.0), 0.0)):
		return "delvers"
		pass
	return J.gi(L_, J.mod(L_GameRivalTrials.dayHash(day, 2980.0), (float(L_.size()) if L_ is Array else J.length_(L_))))

static func crGap():
	var b = J.g(L_GameDread.dreadBand(), "id")
	var g = ([4.0, 6.0] if ((b is String and b == "afraid") or (b is String and b == "terror")) else CR_GAP)
	var x = J.add(L_GameWx.wxK("crypt", "gap", 0.0), L_GameMarks.mkCryptGap())
	var _f1 = func(v = null):
		return J.m_max_v([1.0, J.add(v, x)])
	return (J.mc_map(g, _f1) if (x is Array or x is Dictionary or (x and x == x)) else g)

static func crTrapG(T_ = null):
	return J.m_round((J.n((T_.get("g") if T_ is Dictionary else J.g(T_, "g"))) * J.n(L_GameWx.wxK("crypt", "trap", 1.0))))

static func crTonight():
	var _t1 = cryptOpen()
	var _t2 = ((not not J.t((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "next")) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func crParty(band = null, day = null):
	var B = J.gi(CR_BAND, band)
	var rk = L_GamePhasesTown.topGate()
	var lv = J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")
	var nm = (J.mc_slice(CR_DELVERS) if (band is String and band == "delvers") else null)
	var who = (J.mc_slice((B.get("who") if B is Dictionary else J.g(B, "who")), 1.0) if ((band is String and band == "robbers") and J.t(L_GameAfter.allyGuard())) else (B.get("who") if B is Dictionary else J.g(B, "who")))
	var _f1 = func(_p0 = null, j = null):
		var title = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var kind = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var role = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		var lock = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
		var exo = (_p0[4] if _p0 is Array and _p0.size() > 4 else J.gi(_p0, 4.0))
		var I = L_GamePit.pitKindInfo(kind)
		var s = L_GamePlayer.mobStats(rk, lv, (I.get("hf") if I is Dictionary else J.g(I, "hf")), (I.get("af") if I is Dictionary else J.g(I, "af")), false, (band is String and band == "delvers"))
		var hp = J.m_round((((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n((B.get("pow") if B is Dictionary else J.g(B, "pow")))) * J.n(CR_POW)) * (1.2 if (role is String and role == "vanguard") else 1.0)))
		var n = title
		if (nm is Array or nm is Dictionary or (nm and nm == nm)):
			var x = J.mod(L_GameRivalTrials.dayHash(day, j, 3377.0), (float(nm.size()) if nm is Array else J.length_(nm)))
			n = ((J.s(J.gi(J.mc_splice(nm, x, 1.0), 0.0)) + " the ") + J.s(title))
			pass
		var u = {"n": n, "kind": kind, "role": role, "hp": hp, "maxHp": hp, "atk": J.m_round(((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n((B.get("pow") if B is Dictionary else J.g(B, "pow")))) * J.n(CR_POW))), "side": "f", "j": j, "lvl": lv}
		if (lock is Array or lock is Dictionary or (lock and lock == lock)):
			if u is Dictionary: u["lock"] = 1.0
			else: J.sk(u, "lock", 1.0)
			pass
		if (exo is Array or exo is Dictionary or (exo and exo == exo)):
			if u is Dictionary: u["exo"] = 1.0
			else: J.sk(u, "exo", 1.0)
			pass
		return u
	return J.mc_map(who, _f1)

static func crSim(rooms = null, party = null, watch = null, seed_ = null):
	var rnd_ = L_GameRivalTrials.trialRng(seed_, 9.0)
	var lines = []
	var out = []
	var fallen = []
	var ks = {}
	var _f1 = func(k = null):
		return J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k), 0.0)
	var _f2 = func(k_1 = null):
		return J.gi(J.mc_split(k_1, "|"), 0.0)
	var shrineK = (J.m_min_v([CR_SHRINE_MAX, J.g(J.new_obj("Set", [J.mc_map(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})]), _f1), _f2)]), "size")]) if ((not J.eq(J.typeof_(L_GameSpirit.SPIRIT_ON), "undefined")) and (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))) else 0.0)
	var _f3 = func():
		var _f4 = func(u = null):
			return ((not J.t((u.get("gone") if u is Dictionary else J.g(u, "gone")))) if J.t(J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)) else J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0))
		return J.mc_filter(party, _f4)
	var alive = _f3
	var ri = 0.0
	var broke = []
	var _t5 = L_GameWx.wxRule("crypt")
	var W = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else {})
	var tK = (J.n(((W.get("trapK") if W is Dictionary else J.g(W, "trapK")) if J.t((W.get("trapK") if W is Dictionary else J.g(W, "trapK"))) else 1.0)) * J.n(L_GameMarks.mkTrapK()))
	var _first6 = true
	while true:
		if not _first6:
			ri = J.n(ri) + 1.0
			pass
		_first6 = false
		if not ((J.lt(ri, (float(rooms.size()) if rooms is Array else J.length_(rooms))) and J.t(J.length_(J.fcall(alive, []))))):
			break
		var R = J.gi(rooms, ri)
		var RN = J.g(J.gi(CR_ROOM, (R.get("t") if R is Dictionary else J.g(R, "t"))), "name")
		var _f7 = func(u_1 = null):
			J.del(u_1, "gone")
			J.del(u_1, "root")
			J.del(u_1, "pois")
			J.del(u_1, "mir")
		J.mc_forEach(party, _f7)
		var _f8 = func(m = null, j = null):
			var fk = L_GameStory.stFamK((R.get("posts") if R is Dictionary else J.g(R, "posts")), m)
			var hp = ((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * J.n((J.add(1.0, CR_HALL) if J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "hall") else 1.0))) * J.n(fk))
			var atk = (J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * J.n(fk))
			if (J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "works") and J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))):
				hp = (J.n(hp) * J.n(J.add(1.0, CR_WORKS)))
				atk = (J.n(atk) * J.n(J.add(1.0, CR_WORKS)))
				pass
			return {"n": (m.get("nick") if m is Dictionary else J.g(m, "nick")), "uid": (m.get("uid") if m is Dictionary else J.g(m, "uid")), "role": (m.get("role") if m is Dictionary else J.g(m, "role")), "hp": J.m_round(hp), "maxHp": J.m_round(hp), "atk": J.m_round(atk), "side": "p", "j": j, "lvl": J.bor((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), 0.0)}
		var posts = J.mc_map((R.get("posts") if R is Dictionary else J.g(R, "posts")), _f8)
		if (J.eq(ri, ((float(rooms.size()) if rooms is Array else J.length_(rooms)) - 1.0)) and (watch is Array or watch is Dictionary or (watch and watch == watch))):
			J.mc_push(posts, {"n": "You", "hero": 1.0, "role": "vanguard", "hp": L_GamePlayer.pMax(), "maxHp": L_GamePlayer.pMax(), "atk": J.m_round((J.n(L_GamePlayer.pAtk()) * J.n(CR_WATCH_ATK))), "side": "p", "j": 9.0})
			pass
		J.mc_push(lines, [ri, (((((((J.s(RN) + ": ") + J.s(J.length_(J.fcall(alive, [])))) + " intruder") + ("s" if (J.length_(J.fcall(alive, [])) > 1.0) else "")) + " enter") + ("" if (J.length_(J.fcall(alive, [])) > 1.0) else "s")) + (((", " + J.s((float(posts.size()) if posts is Array else J.length_(posts)))) + " to meet them.") if J.t((float(posts.size()) if posts is Array else J.length_(posts))) else ", and no one stands here."))])
		var traps = J.mc_slice((R.get("tr") if R is Dictionary else J.g(R, "tr")))
		var _f9 = func(u_2 = null):
			return (u_2.get("lock") if u_2 is Dictionary else J.g(u_2, "lock"))
		var lk = J.mc_find(J.fcall(alive, []), _f9)
		if ((lk is Array or lk is Dictionary or (lk and lk == lk)) and J.t((float(traps.size()) if traps is Array else J.length_(traps)))):
			var k_2 = J.mc_shift(traps)
			J.mc_push(lines, [ri, (((J.s((lk.get("n") if lk is Dictionary else J.g(lk, "n"))) + " disarms the ") + J.s(J.g(J.gi(CR_TRAP, k_2), "name"))) + ".")])
			pass
		for k_3 in J.iter(traps):
			var A_ = J.fcall(alive, [])
			if not J.t((float(A_.size()) if A_ is Array else J.length_(A_))):
				break
				pass
			var _f10 = func(a = null, b = null):
				return (((J.n((b.get("atk") if b is Dictionary else J.g(b, "atk"))) * 2.0) + J.div(J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))), 4.0)) - ((J.n((a.get("atk") if a is Dictionary else J.g(a, "atk"))) * 2.0) + J.div(J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))), 4.0)))
			var big = J.gi(J.mc_sort(J.mc_slice(A_), _f10), 0.0)
			if (k_3 is String and k_3 == "spikes"):
				var d = J.m_round(((J.n(J.g((A_[0] if A_ is Array and A_.size() > 0 else J.gi(A_, 0.0)), "maxHp")) * 0.15) * J.n(tK)))
				J.sk((A_[0] if A_ is Array and A_.size() > 0 else J.gi(A_, 0.0)), "hp", J.m_max_v([0.0, (J.n(J.g((A_[0] if A_ is Array and A_.size() > 0 else J.gi(A_, 0.0)), "hp")) - J.n(d))]))
				J.mc_push(lines, [ri, (((((("The " + J.s(J.g(J.gi(CR_TRAP, k_3), "name"))) + " takes ") + J.s(J.g((A_[0] if A_ is Array and A_.size() > 0 else J.gi(A_, 0.0)), "n"))) + " for ") + J.s(d)) + ".")])
				pass
			else:
				if (k_3 is String and k_3 == "ceiling"):
					var _f11 = func(u_3 = null):
						if u_3 is Dictionary: u_3["hp"] = J.m_max_v([0.0, (J.n((u_3.get("hp") if u_3 is Dictionary else J.g(u_3, "hp"))) - J.m_round(((J.n((u_3.get("maxHp") if u_3 is Dictionary else J.g(u_3, "maxHp"))) * 0.25) * J.n(tK))))])
						else: J.sk(u_3, "hp", J.m_max_v([0.0, (J.n((u_3.get("hp") if u_3 is Dictionary else J.g(u_3, "hp"))) - J.m_round(((J.n((u_3.get("maxHp") if u_3 is Dictionary else J.g(u_3, "maxHp"))) * 0.25) * J.n(tK))))]))
					J.mc_forEach(A_, _f11)
					J.mc_push(broke, [ri, k_3])
					J.mc_push(lines, [ri, "The ceiling comes down on them."])
					pass
				else:
					if (k_3 is String and k_3 == "gas"):
						var _f12 = func(u_4 = null):
							if u_4 is Dictionary: u_4["pois"] = 3.0
							else: J.sk(u_4, "pois", 3.0)
						J.mc_forEach(A_, _f12)
						J.mc_push(lines, [ri, "Grave-gas fills the room."])
						pass
					else:
						if (k_3 is String and k_3 == "snare"):
							if big is Dictionary: big["root"] = 2.0
							else: J.sk(big, "root", 2.0)
							J.mc_push(lines, [ri, (("A bone snare roots " + J.s((big.get("n") if big is Dictionary else J.g(big, "n")))) + ".")])
							pass
						else:
							if (k_3 is String and k_3 == "mirror"):
								if big is Dictionary: big["mir"] = 1.0
								else: J.sk(big, "mir", 1.0)
								J.mc_push(lines, [ri, (("The Mirror of Names turns " + J.s((big.get("n") if big is Dictionary else J.g(big, "n")))) + " against its own.")])
								pass
			for u_5 in J.iter(A_):
				if (J.le((u_5.get("hp") if u_5 is Dictionary else J.g(u_5, "hp")), 0.0) and not J.mc_includes(fallen, u_5)):
					J.mc_push(fallen, u_5)
					J.mc_push(lines, [ri, (J.s((u_5.get("n") if u_5 is Dictionary else J.g(u_5, "n"))) + " falls.")])
					pass
				pass
			pass
		var _f13 = func(k_4 = null):
			return ((k_4 is String and k_4 == "spikes") if J.t((k_4 is String and k_4 == "spikes")) else (k_4 is String and k_4 == "ceiling"))
		if (J.t(L_GamePurse.psDvTrap()) and J.mc_some(traps, _f13)):
			var A__1 = J.fcall(alive, [])
			for k_5 in J.iter(traps):
				if ((k_5 is String and k_5 == "spikes") and J.t((A__1[0] if A__1 is Array and A__1.size() > 0 else J.gi(A__1, 0.0)))):
					J.sk((A__1[0] if A__1 is Array and A__1.size() > 0 else J.gi(A__1, 0.0)), "hp", J.m_max_v([0.0, (J.n(J.g((A__1[0] if A__1 is Array and A__1.size() > 0 else J.gi(A__1, 0.0)), "hp")) - J.m_round(((J.n(J.g((A__1[0] if A__1 is Array and A__1.size() > 0 else J.gi(A__1, 0.0)), "maxHp")) * 0.15) * J.n(L_GamePurse.psDvTrap()))))]))
					pass
				if (k_5 is String and k_5 == "ceiling"):
					var _f14 = func(u_6 = null):
						if u_6 is Dictionary: u_6["hp"] = J.m_max_v([0.0, (J.n((u_6.get("hp") if u_6 is Dictionary else J.g(u_6, "hp"))) - J.m_round(((J.n((u_6.get("maxHp") if u_6 is Dictionary else J.g(u_6, "maxHp"))) * 0.25) * J.n(L_GamePurse.psDvTrap()))))])
						else: J.sk(u_6, "hp", J.m_max_v([0.0, (J.n((u_6.get("hp") if u_6 is Dictionary else J.g(u_6, "hp"))) - J.m_round(((J.n((u_6.get("maxHp") if u_6 is Dictionary else J.g(u_6, "maxHp"))) * 0.25) * J.n(L_GamePurse.psDvTrap()))))]))
					J.mc_forEach(A__1, _f14)
					pass
				pass
			J.mc_push(lines, [ri, "The traps catch them a second time."])
			for u_7 in J.iter(A__1):
				if (J.le((u_7.get("hp") if u_7 is Dictionary else J.g(u_7, "hp")), 0.0) and not J.mc_includes(fallen, u_7)):
					J.mc_push(fallen, u_7)
					J.mc_push(lines, [ri, (J.s((u_7.get("n") if u_7 is Dictionary else J.g(u_7, "n"))) + " falls.")])
					pass
				pass
			pass
		if (J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "shrine") and (shrineK is Array or shrineK is Dictionary or (shrineK and shrineK == shrineK))):
			var _f15 = func(u_8 = null):
				return (u_8.get("exo") if u_8 is Dictionary else J.g(u_8, "exo"))
			var ex = J.mc_some(J.fcall(alive, []), _f15)
			if (ex is Array or ex is Dictionary or (ex and ex == ex)):
				J.mc_push(lines, [ri, "An exorcist silences the shrine."])
				pass
			else:
				var _f16 = func(u_9 = null):
					if u_9 is Dictionary: u_9["hp"] = J.m_max_v([1.0, (J.n((u_9.get("hp") if u_9 is Dictionary else J.g(u_9, "hp"))) - J.m_round(((J.n((u_9.get("hp") if u_9 is Dictionary else J.g(u_9, "hp"))) * J.n(CR_SHRINE)) * J.n(shrineK))))])
					else: J.sk(u_9, "hp", J.m_max_v([1.0, (J.n((u_9.get("hp") if u_9 is Dictionary else J.g(u_9, "hp"))) - J.m_round(((J.n((u_9.get("hp") if u_9 is Dictionary else J.g(u_9, "hp"))) * J.n(CR_SHRINE)) * J.n(shrineK))))]))
				J.mc_forEach(J.fcall(alive, []), _f16)
				J.mc_push(lines, [ri, (("The shrine's spirits haunt them (" + J.s(shrineK)) + " kinds).")])
				pass
			pass
		if not J.t((float(posts.size()) if posts is Array else J.length_(posts))):
			continue
			pass
		var vault = J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "vault")
		var stair = J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "stair")
		if ((vault is Array or vault is Dictionary or (vault and vault == vault)) and J.t(L_GamePantheon.godVaultFreeze())):
			var f0 = J.gi(J.fcall(alive, []), 0.0)
			if (f0 is Array or f0 is Dictionary or (f0 and f0 == f0)):
				if f0 is Dictionary: f0["root"] = J.m_max_v([J.bor((f0.get("root") if f0 is Dictionary else J.g(f0, "root")), 0.0), 1.0])
				else: J.sk(f0, "root", J.m_max_v([J.bor((f0.get("root") if f0 is Dictionary else J.g(f0, "root")), 0.0), 1.0]))
				J.mc_push(lines, [ri, (("Vesh's frost takes " + J.s((f0.get("n") if f0 is Dictionary else J.g(f0, "n")))) + " in the vault.")])
				pass
			pass
		var turn = 1.0
		var _first17 = true
		while true:
			if not _first17:
				turn = J.n(turn) + 1.0
				pass
			_first17 = false
			if not (J.le(turn, CR_TURNS)):
				break
			var _f18 = func(u_10 = null):
				return J.gt((u_10.get("hp") if u_10 is Dictionary else J.g(u_10, "hp")), 0.0)
			var P_ = J.mc_filter(posts, _f18)
			var F = J.fcall(alive, [])
			if (not J.t((float(P_.size()) if P_ is Array else J.length_(P_))) or not J.t((float(F.size()) if F is Array else J.length_(F)))):
				break
				pass
			if J.eq((R.get("t") if R is Dictionary else J.g(R, "t")), "maze"):
				for u_11 in J.iter(F):
					if J.lt(J.fcall(rnd_, []), CR_LOST):
						if u_11 is Dictionary: u_11["gone"] = 1.0
						else: J.sk(u_11, "gone", 1.0)
						if u_11 is Dictionary: u_11["hp"] = J.m_max_v([1.0, (J.n((u_11.get("hp") if u_11 is Dictionary else J.g(u_11, "hp"))) - J.m_round((J.n((u_11.get("maxHp") if u_11 is Dictionary else J.g(u_11, "maxHp"))) * 0.1)))])
						else: J.sk(u_11, "hp", J.m_max_v([1.0, (J.n((u_11.get("hp") if u_11 is Dictionary else J.g(u_11, "hp"))) - J.m_round((J.n((u_11.get("maxHp") if u_11 is Dictionary else J.g(u_11, "maxHp"))) * 0.1)))]))
						J.mc_push(lines, [ri, (J.s((u_11.get("n") if u_11 is Dictionary else J.g(u_11, "n"))) + " gets lost in the maze.")])
						pass
					pass
				pass
			var order = (J.mc_concat(posts, party) if J.t(L_GameFights.crInit(R, posts, party)) else J.mc_concat(party, posts))
			for a_1 in J.iter(order):
				if (J.le((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp")), 0.0) or J.t((a_1.get("gone") if a_1 is Dictionary else J.g(a_1, "gone")))):
					continue
					pass
				var foeSide = ("f" if J.eq((a_1.get("side") if a_1 is Dictionary else J.g(a_1, "side")), "p") else "p")
				if ((turn is float and turn == 1.0) and ((((J.t((W.get("blind") if W is Dictionary else J.g(W, "blind"))) and not (vault is Array or vault is Dictionary or (vault and vault == vault))) and J.eq((a_1.get("side") if a_1 is Dictionary else J.g(a_1, "side")), "p")) and not J.t((a_1.get("hero") if a_1 is Dictionary else J.g(a_1, "hero")))) or ((J.t((W.get("flood") if W is Dictionary else J.g(W, "flood"))) and (vault is Array or vault is Dictionary or (vault and vault == vault))) and J.eq((a_1.get("side") if a_1 is Dictionary else J.g(a_1, "side")), "f")))):
					continue
					pass
				var _f19 = func(u_12 = null):
					return J.gt((u_12.get("hp") if u_12 is Dictionary else J.g(u_12, "hp")), 0.0)
				var T_ = (J.fcall(alive, []) if (foeSide is String and foeSide == "f") else J.mc_filter(posts, _f19))
				if ((foeSide is String and foeSide == "f") and (stair is Array or stair is Dictionary or (stair and stair == stair))):
					T_ = J.mc_slice(T_, 0.0, 1.0)
					pass
				if ((J.eq((a_1.get("side") if a_1 is Dictionary else J.g(a_1, "side")), "f") and J.t((a_1.get("mir") if a_1 is Dictionary else J.g(a_1, "mir")))) and (turn is float and turn == 1.0)):
					var _f20 = func(u_13 = null):
						return (not J.eq(u_13, a_1))
					T_ = J.mc_filter(J.fcall(alive, []), _f20)
					pass
				if not J.t((float(T_.size()) if T_ is Array else J.length_(T_))):
					continue
					pass
				if J.gt((a_1.get("root") if a_1 is Dictionary else J.g(a_1, "root")), 0.0):
					var _o21 = a_1
					var _t22 = J.n((_o21.get("root") if _o21 is Dictionary else J.g(_o21, "root")))
					if _o21 is Dictionary: _o21["root"] = _t22 + -1.0
					else: J.sk(_o21, "root", _t22 + -1.0)
					continue
					pass
				if J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "mender"):
					var _f23 = func(u_14 = null):
						return J.gt((u_14.get("hp") if u_14 is Dictionary else J.g(u_14, "hp")), 0.0)
					var own = J.mc_filter((posts if J.eq((a_1.get("side") if a_1 is Dictionary else J.g(a_1, "side")), "p") else J.fcall(alive, [])), _f23)
					var _f24 = func(x = null, y = null):
						return (J.div(J.n((x.get("hp") if x is Dictionary else J.g(x, "hp"))), J.n((x.get("maxHp") if x is Dictionary else J.g(x, "maxHp")))) - J.div(J.n((y.get("hp") if y is Dictionary else J.g(y, "hp"))), J.n((y.get("maxHp") if y is Dictionary else J.g(y, "maxHp")))))
					var w = J.gi(J.mc_sort(own, _f24), 0.0)
					if ((w is Array or w is Dictionary or (w and w == w)) and J.lt((w.get("hp") if w is Dictionary else J.g(w, "hp")), (J.n((w.get("maxHp") if w is Dictionary else J.g(w, "maxHp"))) * 0.8))):
						if w is Dictionary: w["hp"] = J.m_min_v([(w.get("maxHp") if w is Dictionary else J.g(w, "maxHp")), J.add((w.get("hp") if w is Dictionary else J.g(w, "hp")), J.m_round((J.n((a_1.get("atk") if a_1 is Dictionary else J.g(a_1, "atk"))) * 0.9)))])
						else: J.sk(w, "hp", J.m_min_v([(w.get("maxHp") if w is Dictionary else J.g(w, "maxHp")), J.add((w.get("hp") if w is Dictionary else J.g(w, "hp")), J.m_round((J.n((a_1.get("atk") if a_1 is Dictionary else J.g(a_1, "atk"))) * 0.9)))]))
						continue
						pass
					pass
				var _f25 = func(u_15 = null):
					return J.eq((u_15.get("role") if u_15 is Dictionary else J.g(u_15, "role")), "vanguard")
				var van = J.mc_filter(T_, _f25)
				var _f26 = func(x_1 = null, y_1 = null):
					return (J.n((x_1.get("hp") if x_1 is Dictionary else J.g(x_1, "hp"))) - J.n((y_1.get("hp") if y_1 is Dictionary else J.g(y_1, "hp"))))
				var t = (J.gi(J.mc_sort(J.mc_slice(T_), _f26), 0.0) if (J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "striker") or J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "reaper")) else ((van[0] if van is Array and van.size() > 0 else J.gi(van, 0.0)) if J.t((van[0] if van is Array and van.size() > 0 else J.gi(van, 0.0))) else (T_[0] if T_ is Array and T_.size() > 0 else J.gi(T_, 0.0))))
				var d_1 = (J.n((a_1.get("atk") if a_1 is Dictionary else J.g(a_1, "atk"))) * (0.6 if J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "hexer") else 1.0))
				if (J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "striker") and J.lt(J.fcall(rnd_, []), 0.25)):
					d_1 = (J.n(d_1) * 1.8)
					pass
				if (J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "reaper") and J.lt((t.get("hp") if t is Dictionary else J.g(t, "hp")), (J.n((t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))) * 0.3))):
					d_1 = (J.n(d_1) * 2.0)
					pass
				d_1 = J.m_max_v([1.0, J.m_round((J.n(d_1) * (0.9 + (J.n(J.fcall(rnd_, [])) * 0.2))))])
				if t is Dictionary: t["hp"] = J.m_max_v([0.0, (J.n((t.get("hp") if t is Dictionary else J.g(t, "hp"))) - J.n(d_1))])
				else: J.sk(t, "hp", J.m_max_v([0.0, (J.n((t.get("hp") if t is Dictionary else J.g(t, "hp"))) - J.n(d_1))]))
				L_GameSpokes.spkWind(t, ri, lines)
				if J.le((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0):
					if J.eq((t.get("side") if t is Dictionary else J.g(t, "side")), "f"):
						J.mc_push(fallen, t)
						J.mc_push(lines, [ri, (J.s((t.get("n") if t is Dictionary else J.g(t, "n"))) + " falls.")])
						if ((a_1.get("uid") if a_1 is Dictionary else J.g(a_1, "uid")) != null):
							J.si(ks, (a_1.get("uid") if a_1 is Dictionary else J.g(a_1, "uid")), (J.bor(J.gi(ks, (a_1.get("uid") if a_1 is Dictionary else J.g(a_1, "uid"))), 0.0) + 1.0))
							pass
						pass
					else:
						J.mc_push(out, (t.get("uid") if t is Dictionary else J.g(t, "uid")))
						J.mc_push(lines, [ri, ((J.s((t.get("n") if t is Dictionary else J.g(t, "n"))) + (" are" if J.t((t.get("hero") if t is Dictionary else J.g(t, "hero"))) else " is")) + " down.")])
						pass
					pass
				if not J.t(J.length_(J.fcall(alive, []))):
					break
					pass
				pass
			for u_16 in J.iter(J.fcall(alive, [])):
				if J.gt((u_16.get("pois") if u_16 is Dictionary else J.g(u_16, "pois")), 0.0):
					var _o27 = u_16
					var _t28 = J.n((_o27.get("pois") if _o27 is Dictionary else J.g(_o27, "pois")))
					if _o27 is Dictionary: _o27["pois"] = _t28 + -1.0
					else: J.sk(_o27, "pois", _t28 + -1.0)
					if u_16 is Dictionary: u_16["hp"] = J.m_max_v([0.0, (J.n((u_16.get("hp") if u_16 is Dictionary else J.g(u_16, "hp"))) - J.m_round((J.n((u_16.get("maxHp") if u_16 is Dictionary else J.g(u_16, "maxHp"))) * 0.04)))])
					else: J.sk(u_16, "hp", J.m_max_v([0.0, (J.n((u_16.get("hp") if u_16 is Dictionary else J.g(u_16, "hp"))) - J.m_round((J.n((u_16.get("maxHp") if u_16 is Dictionary else J.g(u_16, "maxHp"))) * 0.04)))]))
					if J.le((u_16.get("hp") if u_16 is Dictionary else J.g(u_16, "hp")), 0.0):
						J.mc_push(fallen, u_16)
						J.mc_push(lines, [ri, (J.s((u_16.get("n") if u_16 is Dictionary else J.g(u_16, "n"))) + " succumbs to the gas.")])
						pass
					pass
				pass
			pass
		var _f29 = func(u_17 = null):
			return J.gt((u_17.get("hp") if u_17 is Dictionary else J.g(u_17, "hp")), 0.0)
		if (J.t(J.length_(J.fcall(alive, []))) and J.mc_some(posts, _f29)):
			J.mc_push(lines, [ri, "They push past your posts."])
			pass
		pass
	var _f30 = func(u_18 = null):
		return J.gt((u_18.get("hp") if u_18 is Dictionary else J.g(u_18, "hp")), 0.0)
	var won = (not J.mc_some(party, _f30))
	return {"won": won, "lines": lines, "fallen": fallen, "out": out, "room": J.m_min_v([ri, ((float(rooms.size()) if rooms is Array else J.length_(rooms)) - 1.0)]), "broke": broke, "ks": ks}

static func cryptNight():
	if not J.t(crTonight()):
		return null
		pass
	var C = (L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt"))
	var day = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	var band = crBand(day)
	var vb = (L_GameSpokes.spkVbOpen(day) if (band is String and band == "village") else null)
	if (vb is Array or vb is Dictionary or (vb and vb == vb)):
		L_GameSpokes.spkVbSet(vb)
		pass
	var party = crParty(band, day)
	var lead = L_GameSpokes.spkArch(band, day)
	if (lead is Array or lead is Dictionary or (lead and lead == lead)):
		J.mc_push(party, lead)
		pass
	var _f1 = func(R = null, i = null):
		var _f2 = func(m = null):
			return (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) if J.t((not J.ge((m.get("crOut") if m is Dictionary else J.g(m, "crOut")), day))) else (not J.ge((m.get("crOut") if m is Dictionary else J.g(m, "crOut")), day)))
		return {"t": (R.get("t") if R is Dictionary else J.g(R, "t")), "tr": J.mc_slice((R.get("tr") if R is Dictionary else J.g(R, "tr"))), "posts": J.mc_filter(crPosts(i), _f2)}
	var rooms = J.mc_map((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), _f1)
	var ap = L_GameSpokes.spkApprPost(rooms)
	L_GameSpokes.spkCryptPit(rooms, day)
	var res = crSim(rooms, party, (J.eq((C.get("watch") if C is Dictionary else J.g(C, "watch")), day) if J.t((not not J.t((C.get("watch") if C is Dictionary else J.g(C, "watch"))))) else (not not J.t((C.get("watch") if C is Dictionary else J.g(C, "watch"))))), L_GameRivalTrials.dayHash(day, 3115.0))
	var _f3 = func(x = null):
		return (x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0))
	var L_ = {"day": day, "band": band, "won": (res.get("won") if res is Dictionary else J.g(res, "won")), "lines": J.mc_map(J.mc_slice((res.get("lines") if res is Dictionary else J.g(res, "lines")), (-60.0)), _f3)}
	if (band is String and band == "delvers"):
		var _f4 = func(u = null):
			return (u.get("n") if u is Dictionary else J.g(u, "n"))
		if L_ is Dictionary: L_["party"] = J.mc_map(party, _f4)
		else: J.sk(L_, "party", J.mc_map(party, _f4))
		pass
	if (vb is Array or vb is Dictionary or (vb and vb == vb)):
		if L_ is Dictionary: L_["v"] = vb
		else: J.sk(L_, "v", vb)
		pass
	if J.t((float(ap.size()) if ap is Array else J.length_(ap))):
		if L_ is Dictionary: L_["ap"] = ap
		else: J.sk(L_, "ap", ap)
		pass
	L_GameSpokes.spkArchAfter(L_, res, party)
	if (vb is Array or vb is Dictionary or (vb and vb == vb)):
		L_GameSpokes.spkVbAfter(L_, (res.get("won") if res is Dictionary else J.g(res, "won")))
		pass
	if (band is String and band == "templars"):
		var t = L_GameSpokes.spkTemplars(party, (res.get("won") if res is Dictionary else J.g(res, "won")))
		if (t is Array or t is Dictionary or (t and t == t)):
			if L_ is Dictionary: L_["tpl"] = t
			else: J.sk(L_, "tpl", t)
			pass
		pass
	for _it5 in J.iter((res.get("broke") if res is Dictionary else J.g(res, "broke"))):
		var ri = (_it5[0] if _it5 is Array and _it5.size() > 0 else J.gi(_it5, 0.0))
		var k = (_it5[1] if _it5 is Array and _it5.size() > 1 else J.gi(_it5, 1.0))
		var R_1 = J.gi((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), ri)
		var j = (J.mc_indexOf((R_1.get("tr") if R_1 is Dictionary else J.g(R_1, "tr")), k) if (R_1 is Array or R_1 is Dictionary or (R_1 and R_1 == R_1)) else R_1)
		if J.ge(j, 0.0):
			J.mc_splice((R_1.get("tr") if R_1 is Dictionary else J.g(R_1, "tr")), j, 1.0)
			pass
		pass
	for uid in J.iter((res.get("out") if res is Dictionary else J.g(res, "out"))):
		var _f6 = func(x_1 = null):
			return J.eq((x_1.get("uid") if x_1 is Dictionary else J.g(x_1, "uid")), uid)
		var m_1 = J.mc_find(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f6)
		if (m_1 is Array or m_1 is Dictionary or (m_1 and m_1 == m_1)):
			if m_1 is Dictionary: m_1["crOut"] = J.add(day, 1.0)
			else: J.sk(m_1, "crOut", J.add(day, 1.0))
			pass
		pass
	var _f7 = func(m_2 = null):
		return (not J.t((m_2.get("thrall") if m_2 is Dictionary else J.g(m_2, "thrall"))))
	var _f8 = func(m_3 = null):
		return (m_3.get("lvl") if m_3 is Dictionary else J.g(m_3, "lvl"))
	var top = J.m_max_v(J.concat_all([[1.0], J.to_array(J.mc_map(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f7), _f8))]))
	for m_4 in J.iter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])):
		var _f9 = func(R_2 = null):
			var _f10 = func(x_2 = null):
				return J.eq((x_2.get("uid") if x_2 is Dictionary else J.g(x_2, "uid")), (m_4.get("uid") if m_4 is Dictionary else J.g(m_4, "uid")))
			return J.mc_some((R_2.get("posts") if R_2 is Dictionary else J.g(R_2, "posts")), _f10)
		if (J.mc_some(rooms, _f9) and J.lt((m_4.get("lvl") if m_4 is Dictionary else J.g(m_4, "lvl")), top)):
			L_GamePlayer.minionXp(m_4, J.m_round((J.n(L_GameData.mneed((m_4.get("lvl") if m_4 is Dictionary else J.g(m_4, "lvl")))) * J.n(CR_XP))))
			pass
		pass
	if J.eq((C.get("watch") if C is Dictionary else J.g(C, "watch")), day):
		L_GamePlayer.tally("crWatch")
		pass
	L_GameStory.stCryptNight(res, rooms, band)
	if (L_GameWx.WX_ON is Array or L_GameWx.WX_ON is Dictionary or (L_GameWx.WX_ON and L_GameWx.WX_ON == L_GameWx.WX_ON)):
		L_GamePlayer.tally(("crWx_" + J.s(L_GameWx.wxNow())))
		if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))):
			L_GamePlayer.tally(("crWxW_" + J.s(L_GameWx.wxNow())))
			pass
		pass
	if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))):
		crRepelled(C, L_, band, res)
		pass
	else:
		crRobbed(C, L_, band, res)
		pass
	if C is Dictionary: C["log"] = J.mc_slice(J.mc_concat([L_], ((C.get("log") if C is Dictionary else J.g(C, "log")) if J.t((C.get("log") if C is Dictionary else J.g(C, "log"))) else [])), 0.0, CR_LOG)
	else: J.sk(C, "log", J.mc_slice(J.mc_concat([L_], ((C.get("log") if C is Dictionary else J.g(C, "log")) if J.t((C.get("log") if C is Dictionary else J.g(C, "log"))) else [])), 0.0, CR_LOG))
	if C is Dictionary: C["n"] = (J.bor((C.get("n") if C is Dictionary else J.g(C, "n")), 0.0) + 1.0)
	else: J.sk(C, "n", (J.bor((C.get("n") if C is Dictionary else J.g(C, "n")), 0.0) + 1.0))
	J.del(C, "watch")
	var g = crGap()
	if C is Dictionary: C["next"] = J.add(J.add(J.add(day, 1.0), (g[0] if g is Array and g.size() > 0 else J.gi(g, 0.0))), J.mod(L_GameRivalTrials.dayHash(day, 1705.0), ((J.n((g[1] if g is Array and g.size() > 1 else J.gi(g, 1.0))) - J.n((g[0] if g is Array and g.size() > 0 else J.gi(g, 0.0)))) + 1.0)))
	else: J.sk(C, "next", J.add(J.add(J.add(day, 1.0), (g[0] if g is Array and g.size() > 0 else J.gi(g, 0.0))), J.mod(L_GameRivalTrials.dayHash(day, 1705.0), ((J.n((g[1] if g is Array and g.size() > 1 else J.gi(g, 1.0))) - J.n((g[0] if g is Array and g.size() > 0 else J.gi(g, 0.0)))) + 1.0))))
	if (J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])) and J.eq(J.g(L_GamePhasesTown.sg(), "next"), (C.get("next") if C is Dictionary else J.g(C, "next")))):
		var _o11 = C
		var _t12 = J.n((_o11.get("next") if _o11 is Dictionary else J.g(_o11, "next")))
		if _o11 is Dictionary: _o11["next"] = _t12 + 1.0
		else: J.sk(_o11, "next", _t12 + 1.0)
		pass
	return L_

static func crRepelled(C = null, L_ = null, band = null, res = null):
	if C is Dictionary: C["won"] = (J.bor((C.get("won") if C is Dictionary else J.g(C, "won")), 0.0) + 1.0)
	else: J.sk(C, "won", (J.bor((C.get("won") if C is Dictionary else J.g(C, "won")), 0.0) + 1.0))
	if C is Dictionary: C["streak"] = (J.bor((C.get("streak") if C is Dictionary else J.g(C, "streak")), 0.0) + 1.0)
	else: J.sk(C, "streak", (J.bor((C.get("streak") if C is Dictionary else J.g(C, "streak")), 0.0) + 1.0))
	L_GamePlayer.tally("crRepelled")
	if J.ge((C.get("streak") if C is Dictionary else J.g(C, "streak")), 10.0):
		L_GamePlayer.tally("crTen")
		pass
	if (band is String and band == "delvers"):
		L_GamePlayer.tally("crDelvers")
		L_GameMarks.mkRuneGift(null, "from the delvers' packs", J.bor((C.get("n") if C is Dictionary else J.g(C, "n")), 0.0))
		pass
	var share = J.div(J.n(((C.get("share") if C is Dictionary else J.g(C, "share")) if J.t((C.get("share") if C is Dictionary else J.g(C, "share"))) else 0.1)), 0.1)
	var rk = L_GamePhasesTown.topGate()
	var g = J.m_round((((((40.0 + (J.n(L_GameForge.softLv(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"))) * 12.0)) * J.n(J.add(1.0, rk))) * J.n(J.g(J.gi(CR_BAND, band), "pow"))) * J.n(share)) * J.n(L_GameData.ngpReward())))
	var _o1 = L_GameData.S
	var _t2 = J.add(J.g(_o1, "gold"), g)
	J.sk_acc(_o1, "gold", _t2)
	J.sk_acc(L_, "gold", g)
	var tro = {}
	for u in J.iter((res.get("fallen") if res is Dictionary else J.g(res, "fallen"))):
		var k = ((u.get("kind") if u is Dictionary else J.g(u, "kind")) if ((J.t(J.gi(L_GameSkillsMarket.TROPHY, (u.get("kind") if u is Dictionary else J.g(u, "kind")))) and (not (band is String and band == "village"))) and not J.t((u.get("nem") if u is Dictionary else J.g(u, "nem")))) else null)
		if (k is Array or k is Dictionary or (k and k == k)):
			J.si(tro, k, J.add((J.gi(tro, k) if J.t(J.gi(tro, k)) else 0.0), 1.0))
			pass
		pass
	if L_GameData.S is Dictionary: L_GameData.S["trophies"] = ((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {})
	else: J.sk(L_GameData.S, "trophies", ((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {}))
	for k_1 in J.keys(tro):
		J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_1)) else 0.0), J.gi(tro, k_1)))
		pass
	var _f3 = func(a = null, b = null):
		return J.add(a, b)
	if L_ is Dictionary: L_["tro"] = J.mc_reduce(J.call_static("Object", "values", [tro]), _f3, 0.0)
	else: J.sk(L_, "tro", J.mc_reduce(J.call_static("Object", "values", [tro]), _f3, 0.0))
	if (band is String and band == "delvers"):
		for u_1 in J.iter((res.get("fallen") if res is Dictionary else J.g(res, "fallen"))):
			var k_2 = ("d:" + J.s(J.mc_pop(J.mc_split((u_1.get("n") if u_1 is Dictionary else J.g(u_1, "n")), " the "))))
			if J.t(J.gi(L_GameSkillsMarket.TROPHY, k_2)):
				J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_2, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_2) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k_2)) else 0.0), 1.0))
				pass
			pass
		pass
	L_GamePurse.psRepelled(L_, band, res)
	var role = (J.g(J.gi((res.get("fallen") if res is Dictionary else J.g(res, "fallen")), 0.0), "role") if J.t(J.length_((res.get("fallen") if res is Dictionary else J.g(res, "fallen")))) else "vanguard")
	var it = L_GameRuns.addItem(L_GameData.pickRow(L_GameData.tableFor(rk, ("striker" if (role is String and role == "hexer") else role), (band is String and band == "delvers"), true)))
	if (it is Array or it is Dictionary or (it and it == it)):
		if L_ is Dictionary: L_["item"] = J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "name")
		else: J.sk(L_, "item", J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "name"))
		pass
	var _f4 = func(a_1 = null, b_1 = null):
		return (((J.n((b_1.get("atk") if b_1 is Dictionary else J.g(b_1, "atk"))) * 2.0) + J.div(J.n((b_1.get("maxHp") if b_1 is Dictionary else J.g(b_1, "maxHp"))), 4.0)) - ((J.n((a_1.get("atk") if a_1 is Dictionary else J.g(a_1, "atk"))) * 2.0) + J.div(J.n((a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp"))), 4.0)))
	var _t5 = L_GameSpokes.spkBest(res)
	var best = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else J.gi(J.mc_sort(J.mc_slice((res.get("fallen") if res is Dictionary else J.g(res, "fallen"))), _f4), 0.0))
	var risen = null
	if (((best is Array or best is Dictionary or (best and best == best)) and J.t(L_GamePhasesTown.reserveRoom())) and (J.mod(L_GameRivalTrials.dayHash((L_.get("day") if L_ is Dictionary else J.g(L_, "day")), 1054.0), 100.0) < (J.n(CR_RISE) * 100.0))):
		var I = L_GamePit.pitKindInfo((best.get("kind") if best is Dictionary else J.g(best, "kind")))
		var _o6 = L_GameData.S
		var _t7 = J.n((_o6.get("uid") if _o6 is Dictionary else J.g(_o6, "uid")))
		if _o6 is Dictionary: _o6["uid"] = _t7 + 1.0
		else: J.sk(_o6, "uid", _t7 + 1.0)
		var m = {"uid": (_t7 + 1.0), "armed": false, "eq": null, "nick": L_GameRuns.freeNick(), "name": (best.get("kind") if best is Dictionary else J.g(best, "kind")), "kind": (best.get("kind") if best is Dictionary else J.g(best, "kind")), "role": (I.get("role") if I is Dictionary else J.g(I, "role")), "rankI": J.m_min_v([rk, ((float(L_GameData.RK.size()) if L_GameData.RK is Array else J.length_(L_GameData.RK)) - 1.0)]), "lvl": J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 2.0)]), "xp": 0.0, "boss": false, "elite": (band is String and band == "delvers"), "hf": (I.get("hf") if I is Dictionary else J.g(I, "hf")), "af": (I.get("af") if I is Dictionary else J.g(I, "af")), "hp": 1.0, "maxHp": null, "atk": 0.0, "stage": 0.0, "traits": [L_GameSkillsMarket.rollTrait([])], "crypt": 1.0}
		L_GameSpokes.spkRisen(m, best, L_)
		L_GameStory.stAdd(m, "rs", "cr")
		if m is Dictionary: m["lvl0"] = (m.get("lvl") if m is Dictionary else J.g(m, "lvl"))
		else: J.sk(m, "lvl0", (m.get("lvl") if m is Dictionary else J.g(m, "lvl")))
		L_GamePlayer.syncMinion(m)
		if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
		else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
		J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m)
		if L_ is Dictionary: L_["body"] = (((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " (") + J.s((best.get("kind") if best is Dictionary else J.g(best, "kind")))) + ")")
		else: J.sk(L_, "body", (((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " (") + J.s((best.get("kind") if best is Dictionary else J.g(best, "kind")))) + ")"))
		L_GamePlayer.tally("crBodies")
		risen = best
		pass
	L_GameSpokes.spkField(L_, band, res, risen)

static func crRobbed(C = null, L_ = null, band = null, res = null):
	J.del(C, "streak")
	L_GamePlayer.tally("crRobbed")
	if (band is String and band == "thieves"):
		var _f1 = func(m = null):
			var _t2 = ((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t(((m.get("post") if m is Dictionary else J.g(m, "post")) == null)) else ((m.get("post") if m is Dictionary else J.g(m, "post")) == null))
			return ((not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if J.t(((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
		var pool = J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1)
		if J.t((float(pool.size()) if pool is Array else J.length_(pool))):
			var m_1 = J.gi(pool, J.mod(L_GameRivalTrials.dayHash((L_.get("day") if L_ is Dictionary else J.g(L_, "day")), 1969.0), (float(pool.size()) if pool is Array else J.length_(pool))))
			var _f3 = func(x = null):
				return (not J.eq(x, m_1))
			if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f3)
			else: J.sk(L_GameData.S, "reserve", J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f3))
			if L_ is Dictionary: L_["stole"] = (m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick"))
			else: J.sk(L_, "stole", (m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))
			L_GamePlayer.tally("crStolen")
			pass
		return null
		pass
	var take = J.m_round(((J.n((J.g(L_GameData.S, "gold") if J.t(J.g(L_GameData.S, "gold")) else 0.0)) * J.n(((C.get("share") if C is Dictionary else J.g(C, "share")) if J.t((C.get("share") if C is Dictionary else J.g(C, "share"))) else 0.1))) * (0.5 + J.div(J.mod(L_GameRivalTrials.dayHash((L_.get("day") if L_ is Dictionary else J.g(L_, "day")), 2467.0), 51.0), 100.0))))
	J.sk_acc(L_GameData.S, "gold", J.m_max_v([0.0, (J.n(J.g(L_GameData.S, "gold")) - J.n(take))]))
	if L_ is Dictionary: L_["lost"] = take
	else: J.sk(L_, "lost", take)
	var _f4 = func(R = null, i = null):
		return [i, R]
	var _f5 = func(_p0 = null):
		var R_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return J.length_((R_1.get("tr") if R_1 is Dictionary else J.g(R_1, "tr")))
	var withT = J.mc_filter(J.mc_map((C.get("rooms") if C is Dictionary else J.g(C, "rooms")), _f4), _f5)
	if J.t((float(withT.size()) if withT is Array else J.length_(withT))):
		var _d6 = J.gi(withT, J.mod(L_GameRivalTrials.dayHash((L_.get("day") if L_ is Dictionary else J.g(L_, "day")), 949.0), (float(withT.size()) if withT is Array else J.length_(withT))))
		var i_1 = (_d6[0] if _d6 is Array and _d6.size() > 0 else J.gi(_d6, 0.0))
		var R_2 = (_d6[1] if _d6 is Array and _d6.size() > 1 else J.gi(_d6, 1.0))
		if L_ is Dictionary: L_["broke"] = J.g(J.gi(CR_TRAP, J.mc_pop((R_2.get("tr") if R_2 is Dictionary else J.g(R_2, "tr")))), "name")
		else: J.sk(L_, "broke", J.g(J.gi(CR_TRAP, J.mc_pop((R_2.get("tr") if R_2 is Dictionary else J.g(R_2, "tr")))), "name"))
		pass

static func crLine(L_ = null):
	var B = (J.gi(L_GameSpokes.SPK_VB, (L_.get("v") if L_ is Dictionary else J.g(L_, "v"))) if (J.eq((L_.get("band") if L_ is Dictionary else J.g(L_, "band")), "village") and J.t(J.gi(L_GameSpokes.SPK_VB, (L_.get("v") if L_ is Dictionary else J.g(L_, "v"))))) else J.gi(CR_BAND, (L_.get("band") if L_ is Dictionary else J.g(L_, "band"))))
	var X = L_GameSpokes.spkCryptLine(L_)
	if J.t((L_.get("won") if L_ is Dictionary else J.g(L_, "won"))):
		return (((((((((J.s((B.get("name") if B is Dictionary else J.g(B, "name"))) + " came in the night and were repelled: +") + J.s((J.g(L_, "gold") if J.t(J.g(L_, "gold")) else 0.0))) + " gold") + ((((", " + J.s((L_.get("tro") if L_ is Dictionary else J.g(L_, "tro")))) + " troph") + ("ies" if J.gt((L_.get("tro") if L_ is Dictionary else J.g(L_, "tro")), 1.0) else "y")) if J.t((L_.get("tro") if L_ is Dictionary else J.g(L_, "tro"))) else "")) + ((", " + J.s((L_.get("item") if L_ is Dictionary else J.g(L_, "item")))) if J.t((L_.get("item") if L_ is Dictionary else J.g(L_, "item"))) else "")) + (((", and " + J.s((L_.get("body") if L_ is Dictionary else J.g(L_, "body")))) + " rises in your Reserve") if J.t((L_.get("body") if L_ is Dictionary else J.g(L_, "body"))) else "")) + ".") + (((" The purse: " + J.s((L_.get("ps") if L_ is Dictionary else J.g(L_, "ps")))) + ".") if J.t((L_.get("ps") if L_ is Dictionary else J.g(L_, "ps"))) else "")) + J.s(X))
		pass
	return (((((J.s((B.get("name") if B is Dictionary else J.g(B, "name"))) + " got into your treasure room: ") + ((J.s((L_.get("stole") if L_ is Dictionary else J.g(L_, "stole"))) + " was carried off") if J.t((L_.get("stole") if L_ is Dictionary else J.g(L_, "stole"))) else (("-" + J.s(((L_.get("lost") if L_ is Dictionary else J.g(L_, "lost")) if J.t((L_.get("lost") if L_ is Dictionary else J.g(L_, "lost"))) else 0.0))) + " gold"))) + ((("; your " + J.s((L_.get("broke") if L_ is Dictionary else J.g(L_, "broke")))) + " is broken") if J.t((L_.get("broke") if L_ is Dictionary else J.g(L_, "broke"))) else "")) + ".") + J.s(X))

static func crWatchWhy():
	if not J.t(cryptOpen()):
		return "Needs the Crypt."
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if not J.t(crTonight()):
		return "No one is coming tonight."
		pass
	if J.eq(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "watch"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))):
		return "You stand watch tonight."
		pass
	if J.lt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 1.0):
		return "Needs a watch."
		pass
	return ""

static func crWatch():
	if J.t(crWatchWhy()):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("watches") if _o1 is Dictionary else J.g(_o1, "watches")))
	if _o1 is Dictionary: _o1["watches"] = _t2 + -1.0
	else: J.sk(_o1, "watches", _t2 + -1.0)
	J.sk((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "watch", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	if J.le((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0):
		L_GamePlayer.endDay()
		pass
	return true

static func cryptFix(g = null):
	if J.has_key(g, "crypt"):
		var c = (g.get("crypt") if g is Dictionary else J.g(g, "crypt"))
		if ((not (c is Array or c is Dictionary or (c and c == c)) or (not J.eq(J.typeof_(c), "object"))) or not J.call_static("Array", "isArray", [(c.get("rooms") if c is Dictionary else J.g(c, "rooms"))])):
			J.del(g, "crypt")
			pass
		else:
			var _f1 = func(r = null):
				return ((not J.eq((r.get("t") if r is Dictionary else J.g(r, "t")), "treasure")) if J.t((J.gi(CR_ROOM, (r.get("t") if r is Dictionary else J.g(r, "t"))) if (r is Array or r is Dictionary or (r and r == r)) else r)) else (J.gi(CR_ROOM, (r.get("t") if r is Dictionary else J.g(r, "t"))) if (r is Array or r is Dictionary or (r and r == r)) else r))
			var _f2 = func(r_1 = null):
				var _f3 = func(k = null):
					return J.gi(CR_TRAP, k)
				return {"t": (r_1.get("t") if r_1 is Dictionary else J.g(r_1, "t")), "tr": J.mc_slice(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter(((r_1.get("tr") if r_1 is Dictionary else J.g(r_1, "tr")) if J.call_static("Array", "isArray", [(r_1.get("tr") if r_1 is Dictionary else J.g(r_1, "tr"))]) else []), _f3)]))]), 0.0, CR_TRAPS)}
			var R = J.mc_map(J.mc_slice(J.mc_filter((c.get("rooms") if c is Dictionary else J.g(c, "rooms")), _f1), 0.0, (J.n(CR_MAX) - 1.0)), _f2)
			var _f4 = func(r_2 = null):
				return (J.eq((r_2.get("t") if r_2 is Dictionary else J.g(r_2, "t")), "treasure") if (r_2 is Array or r_2 is Dictionary or (r_2 and r_2 == r_2)) else r_2)
			var T_ = J.mc_find((c.get("rooms") if c is Dictionary else J.g(c, "rooms")), _f4)
			var _f5 = func(k_1 = null):
				return J.gi(CR_TRAP, k_1)
			J.mc_push(R, {"t": "treasure", "tr": (J.mc_slice(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter(((T_.get("tr") if T_ is Dictionary else J.g(T_, "tr")) if J.call_static("Array", "isArray", [(T_.get("tr") if T_ is Dictionary else J.g(T_, "tr"))]) else []), _f5)]))]), 0.0, CR_TRAPS) if (T_ is Array or T_ is Dictionary or (T_ and T_ == T_)) else [])})
			for k_2 in J.iter(J.call_static("Object", "keys", [c])):
				if not J.mc_includes(["rooms", "share", "next", "log", "n", "won", "streak", "watch"], k_2):
					J.del(c, k_2)
					pass
				pass
			if c is Dictionary: c["rooms"] = R
			else: J.sk(c, "rooms", R)
			if c is Dictionary: c["share"] = (J.n((c.get("share") if c is Dictionary else J.g(c, "share"))) if J.mc_includes(CR_SHARES, J.n((c.get("share") if c is Dictionary else J.g(c, "share")))) else 0.1)
			else: J.sk(c, "share", (J.n((c.get("share") if c is Dictionary else J.g(c, "share"))) if J.mc_includes(CR_SHARES, J.n((c.get("share") if c is Dictionary else J.g(c, "share")))) else 0.1))
			if c is Dictionary: c["next"] = J.bor((c.get("next") if c is Dictionary else J.g(c, "next")), 0.0)
			else: J.sk(c, "next", J.bor((c.get("next") if c is Dictionary else J.g(c, "next")), 0.0))
			for k_3 in J.iter(["n", "won", "streak", "watch"]):
				if J.t(J.gi(c, k_3)):
					J.si(c, k_3, J.bor(J.gi(c, k_3), 0.0))
					pass
				else:
					J.del(c, k_3)
					pass
				pass
			if J.call_static("Array", "isArray", [(c.get("log") if c is Dictionary else J.g(c, "log"))]):
				var _f6 = func(L_ = null):
					return (J.is_finite_((L_.get("day") if L_ is Dictionary else J.g(L_, "day"))) if J.t((J.gi(CR_BAND, (L_.get("band") if L_ is Dictionary else J.g(L_, "band"))) if (L_ is Array or L_ is Dictionary or (L_ and L_ == L_)) else L_)) else (J.gi(CR_BAND, (L_.get("band") if L_ is Dictionary else J.g(L_, "band"))) if (L_ is Array or L_ is Dictionary or (L_ and L_ == L_)) else L_))
				if c is Dictionary: c["log"] = J.mc_slice(J.mc_filter((c.get("log") if c is Dictionary else J.g(c, "log")), _f6), 0.0, CR_LOG)
				else: J.sk(c, "log", J.mc_slice(J.mc_filter((c.get("log") if c is Dictionary else J.g(c, "log")), _f6), 0.0, CR_LOG))
				var _f7 = func(L__1 = null):
					var _f8 = func(x = null):
						return J.eq(J.typeof_(x), "string")
					if L__1 is Dictionary: L__1["lines"] = (J.mc_slice(J.mc_filter((L__1.get("lines") if L__1 is Dictionary else J.g(L__1, "lines")), _f8), (-60.0)) if J.call_static("Array", "isArray", [(L__1.get("lines") if L__1 is Dictionary else J.g(L__1, "lines"))]) else [])
					else: J.sk(L__1, "lines", (J.mc_slice(J.mc_filter((L__1.get("lines") if L__1 is Dictionary else J.g(L__1, "lines")), _f8), (-60.0)) if J.call_static("Array", "isArray", [(L__1.get("lines") if L__1 is Dictionary else J.g(L__1, "lines"))]) else []))
				J.mc_forEach((c.get("log") if c is Dictionary else J.g(c, "log")), _f7)
				if not J.t(J.length_((c.get("log") if c is Dictionary else J.g(c, "log")))):
					J.del(c, "log")
					pass
				pass
			else:
				J.del(c, "log")
				pass
			pass
		pass
	var n = (J.length_(J.g((g.get("crypt") if g is Dictionary else J.g(g, "crypt")), "rooms")) if J.t((g.get("crypt") if g is Dictionary else J.g(g, "crypt"))) else 0.0)
	var cnt = {}
	for m in J.iter(((g.get("army") if g is Dictionary else J.g(g, "army")) if J.t((g.get("army") if g is Dictionary else J.g(g, "army"))) else [])):
		if not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall"))):
			J.del(m, "post")
			pass
		pass
	var _f9 = func(m_1 = null):
		return (m_1.get("wall") if m_1 is Dictionary else J.g(m_1, "wall"))
	for m_2 in J.iter(J.mc_concat(((g.get("reserve") if g is Dictionary else J.g(g, "reserve")) if J.t((g.get("reserve") if g is Dictionary else J.g(g, "reserve"))) else []), J.mc_filter(((g.get("army") if g is Dictionary else J.g(g, "army")) if J.t((g.get("army") if g is Dictionary else J.g(g, "army"))) else []), _f9))):
		if ((m_2.get("post") if m_2 is Dictionary else J.g(m_2, "post")) != null):
			var i = J.bor((m_2.get("post") if m_2 is Dictionary else J.g(m_2, "post")), 0.0)
			if (((not J.t((g.get("crypt") if g is Dictionary else J.g(g, "crypt"))) or J.lt(i, 0.0)) or J.ge(i, n)) or J.ge(J.bor(J.gi(cnt, i), 0.0), CR_POST)):
				J.del(m_2, "post")
				pass
			else:
				if m_2 is Dictionary: m_2["post"] = i
				else: J.sk(m_2, "post", i)
				J.si(cnt, i, (J.bor(J.gi(cnt, i), 0.0) + 1.0))
				pass
			pass
		if ((m_2.get("crOut") if m_2 is Dictionary else J.g(m_2, "crOut")) != null):
			if m_2 is Dictionary: m_2["crOut"] = J.bor((m_2.get("crOut") if m_2 is Dictionary else J.g(m_2, "crOut")), 0.0)
			else: J.sk(m_2, "crOut", J.bor((m_2.get("crOut") if m_2 is Dictionary else J.g(m_2, "crOut")), 0.0))
			if not J.t((m_2.get("crOut") if m_2 is Dictionary else J.g(m_2, "crOut"))):
				J.del(m_2, "crOut")
				pass
			pass
		pass

