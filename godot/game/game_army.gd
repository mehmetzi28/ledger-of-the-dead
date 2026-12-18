# Translated from src/game-army.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameArmy
extends RefCounted

static var CHARM_TROPHIES = null
static var CHARM_GOLD = null
static var CHARM_LEDGER = null
static var CHARM_K = null
static var KNOWN_TIERS = null
static var MF_K = null
static var MF_STAT = null
static var MINION_FLAG = null
static var MF_STATS = null
static var NAME_AT = null
static var NAME_MAX = null
static var NAME_K = null
static var HEX_T = null
static var HEX_PER = null
static var SEER_K = null
static var SPECS = null
static var SPEC_AT = null
static var ACTIVES = null
static var MA_AT = null
static var MA_HOLD = null
static var MA_EXEC = null
static var MA_RITES = null
static var MA_COLLECT = null
static var MA_DOOM = null
static var MA_DOOM_N = null
static var MA_EMP = null

static func _top():
	CHARM_TROPHIES = 6.0
	CHARM_GOLD = 60.0
	CHARM_LEDGER = 0.5
	CHARM_K = 0.75
	KNOWN_TIERS = ["known", "mastered", "ledgered"]
	MF_K = 0.4
	MF_STAT = 0.08
	MINION_FLAG = J.data("game_army", "MINION_FLAG")
	MF_STATS = ["cheapraise", "bindsouls", "ledgerchain", "quill", "secondhand", "twobooks"]
	NAME_AT = 100.0
	NAME_MAX = 10.0
	NAME_K = 0.01
	HEX_T = 2.0
	HEX_PER = 4.0
	SEER_K = 0.1
	SPECS = J.data("game_army", "SPECS")
	SPEC_AT = 2.0
	ACTIVES = J.data("game_army", "ACTIVES")
	MA_AT = 2.0
	MA_HOLD = 0.3
	MA_EXEC = 1.6
	MA_RITES = 0.15
	MA_COLLECT = 0.15
	MA_DOOM = 0.25
	MA_DOOM_N = 3.0
	MA_EMP = 1.5

static func charmKey(name = null):
	return (name if J.t(J.gi(L_GameSkillsMarket.TROPHY, name)) else (("t:" + J.s(name)) if J.t(J.gi(L_GameSkillsMarket.TROPHY, ("t:" + J.s(name)))) else null))

static func charmTier(name = null):
	var k = charmKey(name)
	return ((J.bor(J.g(J.gi(L_GameSkillsMarket.TROPHY, k), "rankI"), 0.0) + 1.0) if (k is Array or k is Dictionary or (k and k == k)) else 1.0)

static func charmCost(name = null):
	return (J.n(CHARM_GOLD) * J.n(charmTier(name)))

static func charmKnown(name = null):
	var t = L_GameData.masteryOf(name)
	return (J.mc_includes(KNOWN_TIERS, (t.get("id") if t is Dictionary else J.g(t, "id"))) if J.t((not not (t is Array or t is Dictionary or (t and t == t)))) else (not not (t is Array or t is Dictionary or (t and t == t))))

static func charmV(c = null):
	return (0.0 if (not (c is Array or c is Dictionary or (c and c == c)) or not J.t(J.gi(L_GameKits.KITS, (c.get("k") if c is Dictionary else J.g(c, "k"))))) else (J.n(CHARM_K) * J.n(J.add(1.0, (CHARM_LEDGER if ((J.t((c.get("src") if c is Dictionary else J.g(c, "src"))) and J.t(L_GameData.masteryOf((c.get("src") if c is Dictionary else J.g(c, "src"))))) and J.eq(J.g(L_GameData.masteryOf((c.get("src") if c is Dictionary else J.g(c, "src"))), "id"), "ledgered")) else 0.0)))))

static func charmName(c = null):
	return ((J.s(J.g(J.gi(L_GameKits.KITS, (c.get("k") if c is Dictionary else J.g(c, "k"))), "name")) + " charm") if ((c is Array or c is Dictionary or (c and c == c)) and J.t(J.gi(L_GameKits.KITS, (c.get("k") if c is Dictionary else J.g(c, "k"))))) else "")

static func charmKinds():
	var _f1 = func(n = null):
		return J.t(charmKey(n)) and charmEcho(n)
	return J.mc_filter(J.call_static("Object", "keys", [L_GameKits.KIT_OF]), _f1)

static func charmEcho(name = null) -> bool:   # the abbey's Unwritten and Recitation kits have no echo a charm could carry
	return L_GameKits.echoTxt(J.gi(L_GameKits.KIT_OF, name)) != ""

static func craftWhy(name = null, pp = null):
	if (not J.t(J.gi(L_GameKits.KIT_OF, name)) or not J.t(charmKey(name)) or not charmEcho(name)):
		return "No charm comes from it."
	if not J.t(charmKnown(name)):
		var _f1 = func(x = null):
			return J.eq(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "id"), "known")
		return (("Know the kind first (" + J.s(J.g(J.mc_find(L_GameData.masteryRungs(name), _f1), "at"))) + " kills).")
	var _t2 = J.gi(((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")) if J.t((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))) else {}), charmKey(name))
	var n = (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else 0.0)
	var need_ = (L_GamePurse.psCharmTro(name) if (pp is Array or pp is Dictionary or (pp and pp == pp)) else CHARM_TROPHIES)
	if ((pp is Array or pp is Dictionary or (pp and pp == pp)) and not J.t(L_GamePurse.psCharmParts(name))):
		return "No parts of this kind."
	if J.lt(n, need_):
		return (((("Needs " + J.s(need_)) + " trophies (") + J.s(n)) + ").")
	if J.lt(J.g(L_GameData.S, "gold"), charmCost(name)):
		return (("Needs " + J.s(charmCost(name))) + " gold.")
	return ""

static func craftCharm(name = null, pp = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or J.t(craftWhy(name, pp))):
		return false
	var k = charmKey(name)
	var need_ = (L_GamePurse.psCharmTro(name) if (pp is Array or pp is Dictionary or (pp and pp == pp)) else CHARM_TROPHIES)
	if (pp is Array or pp is Dictionary or (pp and pp == pp)):
		var i = L_GamePurse.psCharmParts(name)
		var _first1 = true
		while true:
			if not _first1:
				i = J.n(i) + -1.0
				pass
			_first1 = false
			if not (J.gt(i, 0.0)):
				break
			L_GameWorkshop.usePart(name)
			pass
		L_GamePlayer.tally("psCharm")
		pass
	if (need_ is Array or need_ is Dictionary or (need_ and need_ == need_)):
		var _o2 = (L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies"))
		var _k3 = k
		var _t4 = (J.n(J.gi(_o2, _k3)) - J.n(need_))
		J.si(_o2, _k3, _t4)
		if not J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)):
			J.del((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)
			pass
		pass
	var _o5 = L_GameData.S
	var _t6 = (J.n(J.g(_o5, "gold")) - J.n(charmCost(name)))
	J.sk_acc(_o5, "gold", _t6)
	if L_GameData.S is Dictionary: L_GameData.S["charms"] = ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else [])
	else: J.sk(L_GameData.S, "charms", ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else []))
	var c = {"k": J.gi(L_GameKits.KIT_OF, name), "src": name}
	J.mc_push((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")), c)
	L_GamePlayer.tally("charms")
	L_GamePlayer.tally(("chK_" + J.s((c.get("k") if c is Dictionary else J.g(c, "k")))))
	return c

static func giveCharm(uid = null, i = null):
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return false
	var m = L_GamePhasesTown.findMinion(uid)
	if L_GameData.S is Dictionary: L_GameData.S["charms"] = ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else [])
	else: J.sk(L_GameData.S, "charms", ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else []))
	var c = J.gi((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")), i)
	if (not (m is Array or m is Dictionary or (m and m == m)) or not (c is Array or c is Dictionary or (c and c == c))):
		return false
	J.mc_splice((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")), i, 1.0)
	if J.t((m.get("charm") if m is Dictionary else J.g(m, "charm"))):
		J.mc_push((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")), (m.get("charm") if m is Dictionary else J.g(m, "charm")))
		pass
	if m is Dictionary: m["charm"] = c
	else: J.sk(m, "charm", c)
	L_GameStory.stAdd(m, "ch", (c.get("k") if c is Dictionary else J.g(c, "k")))
	return true

static func takeCharm(uid = null):
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return false
	var m = L_GamePhasesTown.findMinion(uid)
	if (not (m is Array or m is Dictionary or (m and m == m)) or not J.t((m.get("charm") if m is Dictionary else J.g(m, "charm")))):
		return false
	if L_GameData.S is Dictionary: L_GameData.S["charms"] = ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else [])
	else: J.sk(L_GameData.S, "charms", ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else []))
	J.mc_push((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")), (m.get("charm") if m is Dictionary else J.g(m, "charm")))
	J.del(m, "charm")
	return true

static func charmHome(m = null):
	if (not (m is Array or m is Dictionary or (m and m == m)) or not J.t((m.get("charm") if m is Dictionary else J.g(m, "charm")))):
		return null
	if L_GameData.S is Dictionary: L_GameData.S["charms"] = ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else [])
	else: J.sk(L_GameData.S, "charms", ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else []))
	J.mc_push((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")), (m.get("charm") if m is Dictionary else J.g(m, "charm")))
	J.del(m, "charm")

static func charmFuse(k = null, x = null):
	if (J.t((x.get("charm") if x is Dictionary else J.g(x, "charm"))) and (not J.t((k.get("charm") if k is Dictionary else J.g(k, "charm"))) or J.gt(charmV((x.get("charm") if x is Dictionary else J.g(x, "charm"))), charmV((k.get("charm") if k is Dictionary else J.g(k, "charm")))))):
		var t = (k.get("charm") if k is Dictionary else J.g(k, "charm"))
		if k is Dictionary: k["charm"] = (x.get("charm") if x is Dictionary else J.g(x, "charm"))
		else: J.sk(k, "charm", (x.get("charm") if x is Dictionary else J.g(x, "charm")))
		if (t is Array or t is Dictionary or (t and t == t)):
			if x is Dictionary: x["charm"] = t
			else: J.sk(x, "charm", t)
			pass
		else:
			J.del(x, "charm")
			pass
		pass

static func mfFlags(m = null):
	if (not (m is Array or m is Dictionary or (m and m == m)) or not J.t((m.get("eq") if m is Dictionary else J.g(m, "eq")))):
		return []
	var o = []
	for sl in J.iter(L_GameData.GEAR_SLOTS):
		var it = J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl)
		var f = (J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "flag") if J.t((J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it)) else (J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it))
		if (((f is Array or f is Dictionary or (f and f == f)) and J.t(J.gi(MINION_FLAG, f))) and not J.mc_includes(o, f)):
			J.mc_push(o, f)
			pass
		pass
	return o

static func mfHas(m = null, f = null):
	var _t1 = ((not not J.t((m.get("eq") if m is Dictionary else J.g(m, "eq")))) if J.t(((not J.eq((m.get("id") if m is Dictionary else J.g(m, "id")), "p")) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m))))) else ((not J.eq((m.get("id") if m is Dictionary else J.g(m, "id")), "p")) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m)))))
	return (J.mc_includes(mfFlags(m), f) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func mfStat(m = null):
	var _f1 = func(f = null):
		return J.mc_includes(MF_STATS, f)
	return (0.0 if (not (m is Array or m is Dictionary or (m and m == m)) or not J.t((m.get("eq") if m is Dictionary else J.g(m, "eq")))) else (J.length_(J.mc_filter(mfFlags(m), _f1)) * J.n(MF_STAT)))

static func mfDmg(m = null, tg = null):
	var k = 1.0
	if J.t(mfHas(m, "ruin")):
		k = (J.n(k) * 1.1)
		pass
	if ((J.t(mfHas(m, "execute")) and (tg is Array or tg is Dictionary or (tg and tg == tg))) and J.lt((tg.get("hp") if tg is Dictionary else J.g(tg, "hp")), (J.n((tg.get("maxHp") if tg is Dictionary else J.g(tg, "maxHp"))) * 0.35))):
		k = (J.n(k) * 1.2)
		pass
	if (J.t(L_GameSkillsMarket.markLv(m, "malefic")) and J.t(condOn(tg))):
		k = (J.n(k) * J.n(J.add(1.0, L_GameSkillsMarket.markV(m, "malefic"))))
		pass
	return k

static func mfDr(a = null, d = null):
	if J.t(mfHas(a, "swarmguard")):
		d = J.m_max_v([1.0, J.m_round((J.n(d) * 0.9))])
		pass
	if J.t(holdOn(a)):
		d = J.m_max_v([1.0, J.m_round((J.n(d) * (1.0 - J.n(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "hold"), "k")))))])
		pass
	return d

static func mfHit(m = null, tg = null, d = null, mt = null):
	if (not J.t((m.get("eq") if m is Dictionary else J.g(m, "eq"))) or not J.gt(d, 0.0)):
		return ""
	var x = ""
	var fl = mfFlags(m)
	if not J.t((float(fl.size()) if fl is Array else J.length_(fl))):
		return ""
	var _f1 = func():
		var _f2 = func(o = null):
			return (not J.eq(o, tg))
		return J.mc_filter(L_GameRuns.liveFoes(), _f2)
	var others = _f1
	if (J.mc_includes(fl, "lifedrain") and J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)):
		var h = L_GameRuns.healAlly(m, J.m_round((J.n(d) * 0.32)))
		if (h is Array or h is Dictionary or (h and h == h)):
			x = (J.s(x) + ((" and drains " + J.s(h)) + " HP"))
			pass
		pass
	if J.mc_includes(fl, "cleave"):
		var o_1 = J.fcall(others, [])
		if J.t((float(o_1.size()) if o_1 is Array else J.length_(o_1))):
			var t = (o_1[0] if o_1 is Array and o_1.size() > 0 else J.gi(o_1, 0.0))
			var d2 = J.m_max_v([1.0, J.m_round((J.n(d) * 0.24))])
			L_GameRuns.hurtFoe(t, d2, mt)
			x = (J.s(x) + (((" and cuts " + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " for ") + J.s(d2)))
			pass
		pass
	if J.mc_includes(fl, "hellfire"):
		var o_2 = J.fcall(others, [])
		if J.t((float(o_2.size()) if o_2 is Array else J.length_(o_2))):
			var d2_1 = J.m_max_v([1.0, J.m_round((J.n(d) * 0.16))])
			var _f3 = func(t_1 = null):
				return L_GameRuns.hurtFoe(t_1, d2_1, "fire")
			J.mc_forEach(o_2, _f3)
			x = (J.s(x) + (" and scorches the rest for " + J.s(d2_1)))
			pass
		pass
	if J.mc_includes(fl, "chorus"):
		var o_3 = J.fcall(others, [])
		if J.t((float(o_3.size()) if o_3 is Array else J.length_(o_3))):
			var t_2 = J.gi(o_3, ((float(o_3.size()) if o_3 is Array else J.length_(o_3)) - 1.0))
			var d2_2 = J.m_max_v([1.0, J.m_round((J.n(d) * 0.2))])
			L_GameRuns.hurtFoe(t_2, d2_2, "shad")
			x = (J.s(x) + (((" and drains " + J.s((t_2.get("name") if t_2 is Dictionary else J.g(t_2, "name")))) + " for ") + J.s(d2_2)))
			pass
		pass
	if (J.mc_includes(fl, "echo") and J.gt((tg.get("hp") if tg is Dictionary else J.g(tg, "hp")), 0.0)):
		if m is Dictionary: m["ecN"] = J.add(((m.get("ecN") if m is Dictionary else J.g(m, "ecN")) if J.t((m.get("ecN") if m is Dictionary else J.g(m, "ecN"))) else 0.0), 1.0)
		else: J.sk(m, "ecN", J.add(((m.get("ecN") if m is Dictionary else J.g(m, "ecN")) if J.t((m.get("ecN") if m is Dictionary else J.g(m, "ecN"))) else 0.0), 1.0))
		if J.ge((m.get("ecN") if m is Dictionary else J.g(m, "ecN")), 10.0):
			if m is Dictionary: m["ecN"] = 0.0
			else: J.sk(m, "ecN", 0.0)
			L_GameRuns.hurtFoe(tg, d, mt)
			x = (J.s(x) + (", and again for " + J.s(d)))
			pass
		pass
	return x

static func mfThorns(e = null, tg = null, d = null):
	var x = ""
	if (J.t(mfHas(tg, "thorns")) and J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)):
		var t = J.m_max_v([1.0, J.m_round((J.n(d) * 0.08))])
		L_GameRuns.hurtFoe(e, t, "phys")
		x = (J.s(x) + ((", " + J.s(t)) + " thrown back"))
		pass
	if ((J.eq((tg.get("spec") if tg is Dictionary else J.g(tg, "spec")), "avenger") and J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) and J.gt(d, 0.0)):
		var t_1 = J.m_max_v([1.0, J.m_round((J.n(d) * 0.3))])
		L_GameRuns.hurtFoe(e, t_1, "phys")
		x = (J.s(x) + (((", and " + J.s((tg.get("nick") if tg is Dictionary else J.g(tg, "nick")))) + " avenges ") + J.s(t_1)))
		pass
	return x

static func mfKill(m = null):
	if (not (m is Array or m is Dictionary or (m and m == m)) or not J.t((m.get("eq") if m is Dictionary else J.g(m, "eq")))):
		return null
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if J.t(mfHas(m, "soulharvest")):
		if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 2.0)])
		else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 2.0)]))
		pass
	if J.t(mfHas(m, "censer")):
		if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 4.0)])
		else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 4.0)]))
		if J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
			L_GameRuns.healAlly(m, J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.05)))
			pass
		pass

static func mfRoom():
	for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		if (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) and J.t(mfHas(m, "infernal"))):
			if m is Dictionary: m["mw"] = J.m_max_v([((m.get("mw") if m is Dictionary else J.g(m, "mw")) if J.t((m.get("mw") if m is Dictionary else J.g(m, "mw"))) else 0.0), J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.1))])
			else: J.sk(m, "mw", J.m_max_v([((m.get("mw") if m is Dictionary else J.g(m, "mw")) if J.t((m.get("mw") if m is Dictionary else J.g(m, "mw"))) else 0.0), J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.1))]))
			pass
		pass

static func mfTurn():
	for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
		if (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) and J.t(mfHas(m, "halo"))):
			L_GameRuns.healAlly(m, J.m_max_v([1.0, J.m_round((J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.016))]))
			pass
		pass

static func mfSave(a = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (not (r is Array or r is Dictionary or (r and r == r)) or not J.t((a.get("eq") if a is Dictionary else J.g(a, "eq")))):
		return false
	if r is Dictionary: r["mfS"] = ((r.get("mfS") if r is Dictionary else J.g(r, "mfS")) if J.t((r.get("mfS") if r is Dictionary else J.g(r, "mfS"))) else {})
	else: J.sk(r, "mfS", ((r.get("mfS") if r is Dictionary else J.g(r, "mfS")) if J.t((r.get("mfS") if r is Dictionary else J.g(r, "mfS"))) else {}))
	var n = (J.gi((r.get("mfS") if r is Dictionary else J.g(r, "mfS")), (a.get("uid") if a is Dictionary else J.g(a, "uid"))) if J.t(J.gi((r.get("mfS") if r is Dictionary else J.g(r, "mfS")), (a.get("uid") if a is Dictionary else J.g(a, "uid")))) else 0.0)
	var cap = ((1.0 if J.t(mfHas(a, "undying")) else 0.0) + (2.0 if J.t(mfHas(a, "deathless")) else 0.0))
	if J.ge(n, cap):
		return false
	J.si((r.get("mfS") if r is Dictionary else J.g(r, "mfS")), (a.get("uid") if a is Dictionary else J.g(a, "uid")), J.add(n, 1.0))
	if a is Dictionary: a["hp"] = J.m_max_v([1.0, J.m_round((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * (0.2 if (J.t(mfHas(a, "deathless")) and J.ge(n, (1.0 if J.t(mfHas(a, "undying")) else 0.0))) else 0.12)))])
	else: J.sk(a, "hp", J.m_max_v([1.0, J.m_round((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * (0.2 if (J.t(mfHas(a, "deathless")) and J.ge(n, (1.0 if J.t(mfHas(a, "undying")) else 0.0))) else 0.12)))]))
	J.fcall(L_GameRuns.log_, [(((J.s((a.get("nick") if a is Dictionary else J.g(a, "nick"))) + " refuses to fall and stands at ") + J.s((a.get("hp") if a is Dictionary else J.g(a, "hp")))) + " HP."), "ok"])
	return true

static func minionKill(m = null, _e = null):
	if (((not (m is Array or m is Dictionary or (m and m == m)) or J.eq((m.get("id") if m is Dictionary else J.g(m, "id")), "p")) or ((m.get("uid") if m is Dictionary else J.g(m, "uid")) == null)) or not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)):
		return null
	if m is Dictionary: m["kills"] = J.add(((m.get("kills") if m is Dictionary else J.g(m, "kills")) if J.t((m.get("kills") if m is Dictionary else J.g(m, "kills"))) else 0.0), 1.0)
	else: J.sk(m, "kills", J.add(((m.get("kills") if m is Dictionary else J.g(m, "kills")) if J.t((m.get("kills") if m is Dictionary else J.g(m, "kills"))) else 0.0), 1.0))
	L_GameStory.stKl(m, ("sg" if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege"))) else "g"), 1.0)
	L_GamePlayer.tally("mKills")
	mfKill(m)
	specKill(m)
	L_GameWorkshop.consKill(m)
	nameCheck(m)

static func nameCheck(m = null):
	if (J.ge((m.get("kills") if m is Dictionary else J.g(m, "kills")), NAME_AT) and not J.t((m.get("nl") if m is Dictionary else J.g(m, "nl")))):
		if L_GameData.S is Dictionary: L_GameData.S["nameLines"] = ((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines")) if J.call_static("Array", "isArray", [(L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines"))]) else [])
		else: J.sk(L_GameData.S, "nameLines", ((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines")) if J.call_static("Array", "isArray", [(L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines"))]) else []))
		if J.lt(J.length_((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines"))), NAME_MAX):
			if m is Dictionary: m["nl"] = 1.0
			else: J.sk(m, "nl", 1.0)
			J.mc_push((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines")), {"name": (m.get("nick") if m is Dictionary else J.g(m, "nick")), "role": (m.get("role") if m is Dictionary else J.g(m, "role")), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
			L_GamePlayer.syncArmy()
			L_GamePlayer.tally("nameLines")
			L_GamePlayer.notify((((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " has taken ") + J.s(NAME_AT)) + " lives: its name is written into the Ledger. Every ") + J.mc_toLowerCase(J.g(J.gi(L_GameData.ROLES, (m.get("role") if m is Dictionary else J.g(m, "role"))), "label"))) + " of yours is a little stronger."), "ok")
			if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))):
				J.fcall(L_GameRuns.log_, [(("The Ledger writes " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "'s name."), "story"])
				pass
			L_GameStory.stAdd(m, "nm", (m.get("kills") if m is Dictionary else J.g(m, "kills")))
			pass
		pass

static func nameK(role = null):
	var _f1 = func(l = null):
		return J.eq((l.get("role") if l is Dictionary else J.g(l, "role")), role)
	return (0.0 if not J.call_static("Array", "isArray", [((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)]) else (J.length_(J.mc_filter((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines")), _f1)) * J.n(NAME_K)))

static func armyFix(g = null):
	var _f1 = func(c = null):
		var _t2 = (J.gi(L_GameKits.KITS, (c.get("k") if c is Dictionary else J.g(c, "k"))) if J.t((J.eq(J.typeof_(c), "object") if J.t((not not (c is Array or c is Dictionary or (c and c == c)))) else (not not (c is Array or c is Dictionary or (c and c == c))))) else (J.eq(J.typeof_(c), "object") if J.t((not not (c is Array or c is Dictionary or (c and c == c)))) else (not not (c is Array or c is Dictionary or (c and c == c)))))
		return (J.eq(J.gi(L_GameKits.KIT_OF, (c.get("src") if c is Dictionary else J.g(c, "src"))), (c.get("k") if c is Dictionary else J.g(c, "k"))) if J.t((J.eq(J.typeof_((c.get("src") if c is Dictionary else J.g(c, "src"))), "string") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else (J.eq(J.typeof_((c.get("src") if c is Dictionary else J.g(c, "src"))), "string") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	var okC = _f1
	if J.has_key(g, "charms"):
		var _f3 = func(c_1 = null):
			return {"k": (c_1.get("k") if c_1 is Dictionary else J.g(c_1, "k")), "src": (c_1.get("src") if c_1 is Dictionary else J.g(c_1, "src"))}
		if g is Dictionary: g["charms"] = (J.mc_map(J.mc_filter((g.get("charms") if g is Dictionary else J.g(g, "charms")), okC), _f3) if J.call_static("Array", "isArray", [(g.get("charms") if g is Dictionary else J.g(g, "charms"))]) else [])
		else: J.sk(g, "charms", (J.mc_map(J.mc_filter((g.get("charms") if g is Dictionary else J.g(g, "charms")), okC), _f3) if J.call_static("Array", "isArray", [(g.get("charms") if g is Dictionary else J.g(g, "charms"))]) else []))
		pass
	if J.has_key(g, "nameLines"):
		var _f4 = func(l = null):
			return (J.gi(L_GameData.ROLES, (l.get("role") if l is Dictionary else J.g(l, "role"))) if J.t((J.eq(J.typeof_((l.get("name") if l is Dictionary else J.g(l, "name"))), "string") if (l is Array or l is Dictionary or (l and l == l)) else l)) else (J.eq(J.typeof_((l.get("name") if l is Dictionary else J.g(l, "name"))), "string") if (l is Array or l is Dictionary or (l and l == l)) else l))
		var _f5 = func(l_1 = null):
			return {"name": J.mc_slice(L_GamePhasesTown.cleanText((l_1.get("name") if l_1 is Dictionary else J.g(l_1, "name"))), 0.0, 40.0), "role": (l_1.get("role") if l_1 is Dictionary else J.g(l_1, "role")), "day": J.m_max_v([1.0, J.m_floor((J.n((l_1.get("day") if l_1 is Dictionary else J.g(l_1, "day"))) if J.t(J.n((l_1.get("day") if l_1 is Dictionary else J.g(l_1, "day")))) else 1.0))])}
		if g is Dictionary: g["nameLines"] = (J.mc_map(J.mc_slice(J.mc_filter((g.get("nameLines") if g is Dictionary else J.g(g, "nameLines")), _f4), 0.0, NAME_MAX), _f5) if J.call_static("Array", "isArray", [(g.get("nameLines") if g is Dictionary else J.g(g, "nameLines"))]) else [])
		else: J.sk(g, "nameLines", (J.mc_map(J.mc_slice(J.mc_filter((g.get("nameLines") if g is Dictionary else J.g(g, "nameLines")), _f4), 0.0, NAME_MAX), _f5) if J.call_static("Array", "isArray", [(g.get("nameLines") if g is Dictionary else J.g(g, "nameLines"))]) else []))
		pass
	var _f6 = func(x = null):
		return (((x.get("units") if x is Dictionary else J.g(x, "units")) if (x is Array or x is Dictionary or (x and x == x)) else x) if J.t(((x.get("units") if x is Dictionary else J.g(x, "units")) if (x is Array or x is Dictionary or (x and x == x)) else x)) else [])
	var all = J.mcall(((g.get("army") if g is Dictionary else J.g(g, "army")) if J.t((g.get("army") if g is Dictionary else J.g(g, "army"))) else []), "concat", J.concat_all([[((g.get("reserve") if g is Dictionary else J.g(g, "reserve")) if J.t((g.get("reserve") if g is Dictionary else J.g(g, "reserve"))) else []), ((g.get("waiting") if g is Dictionary else J.g(g, "waiting")) if J.t((g.get("waiting") if g is Dictionary else J.g(g, "waiting"))) else [])], J.to_array(J.mc_map(((g.get("raids") if g is Dictionary else J.g(g, "raids")) if J.call_static("Array", "isArray", [(g.get("raids") if g is Dictionary else J.g(g, "raids"))]) else []), _f6))]))
	for m in J.iter(all):
		if (not (m is Array or m is Dictionary or (m and m == m)) or (not J.eq(J.typeof_(m), "object"))):
			continue
			pass
		if (J.has_key(m, "charm") and not J.t(J.fcall(okC, [(m.get("charm") if m is Dictionary else J.g(m, "charm"))]))):
			J.del(m, "charm")
			pass
		else:
			if J.t((m.get("charm") if m is Dictionary else J.g(m, "charm"))):
				if m is Dictionary: m["charm"] = {"k": J.g((m.get("charm") if m is Dictionary else J.g(m, "charm")), "k"), "src": J.g((m.get("charm") if m is Dictionary else J.g(m, "charm")), "src")}
				else: J.sk(m, "charm", {"k": J.g((m.get("charm") if m is Dictionary else J.g(m, "charm")), "k"), "src": J.g((m.get("charm") if m is Dictionary else J.g(m, "charm")), "src")})
				pass
		if J.has_key(m, "kills"):
			if m is Dictionary: m["kills"] = J.m_max_v([0.0, J.m_floor((J.n((m.get("kills") if m is Dictionary else J.g(m, "kills"))) if J.t(J.n((m.get("kills") if m is Dictionary else J.g(m, "kills")))) else 0.0))])
			else: J.sk(m, "kills", J.m_max_v([0.0, J.m_floor((J.n((m.get("kills") if m is Dictionary else J.g(m, "kills"))) if J.t(J.n((m.get("kills") if m is Dictionary else J.g(m, "kills")))) else 0.0))]))
			pass
		if J.has_key(m, "nl"):
			if m is Dictionary: m["nl"] = 1.0
			else: J.sk(m, "nl", 1.0)
			pass
		for k in J.iter(["amU", "hxN", "ecN"]):
			if (J.has_key(m, k) and (not J.eq(J.typeof_(J.gi(m, k)), "number"))):
				J.del(m, k)
				pass
			pass
		specFix(m)
		L_GameStory.stFixM(m)
		pass

static func hexCap():
	return J.m_max_v([1.0, J.m_floor(J.div(J.n(L_GamePlayer.slots()), J.n(HEX_PER)))])

static func hexOn(m = null):
	var _f1 = func(x = null):
		return J.eq((x.get("role") if x is Dictionary else J.g(x, "role")), "hexer")
	return (J.lt(J.mc_indexOf(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), m), hexCap()) if J.t((J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "hexer") if (m is Array or m is Dictionary or (m and m == m)) else m)) else (J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "hexer") if (m is Array or m is Dictionary or (m and m == m)) else m))

static func hexHit(m = null, tg = null):
	if (not J.t(hexOn(m)) or not J.gt((tg.get("hp") if tg is Dictionary else J.g(tg, "hp")), 0.0)):
		return ""
	var t = J.add(HEX_T, L_GameSkillsMarket.markLv(m, "augur"))
	var a = ((m.get("atk") if m is Dictionary else J.g(m, "atk")) if J.t((m.get("atk") if m is Dictionary else J.g(m, "atk"))) else 1.0)
	var x = ""
	if J.t(L_GameSkillsMarket.hasTrait(m, "rimeborn")):
		if J.t(L_GameGateRules.addSt(tg, "chilled", t)):
			x = " and chills it"
			pass
		pass
	else:
		if J.t(L_GameSkillsMarket.hasTrait(m, "venom")):
			L_GameGateRules.addDot(tg, "poison", (J.n(a) * 0.2), J.add(t, 1.0))
			x = " and poisons it"
			pass
		else:
			if J.t(L_GameSkillsMarket.hasTrait(m, "necrotic")):
				L_GameGateRules.addDot(tg, "blight", (J.n(a) * 0.15), t)
				if (J.t((tg.get("dots") if tg is Dictionary else J.g(tg, "dots"))) and J.t(J.g((tg.get("dots") if tg is Dictionary else J.g(tg, "dots")), "blight"))):
					x = " and blights it"
					pass
				pass
			else:
				if J.t(L_GameSkillsMarket.hasTrait(m, "cinderborn")):
					L_GameGateRules.addDot(tg, "burn", (J.n(a) * 0.2), t)
					x = " and burns it"
					pass
				else:
					if J.t(L_GameGateRules.addSt(tg, "hexed", t)):
						x = " and hexes it"
						pass
	if (((J.eq((m.get("spec") if m is Dictionary else J.g(m, "spec")), "malign") and (x is Array or x is Dictionary or (x and x == x))) and not J.mc_includes(x, "hexes")) and J.t(L_GameGateRules.addSt(tg, "hexed", t))):
		x = (J.s(x) + " and hexes it")
		pass
	if J.eq((m.get("spec") if m is Dictionary else J.g(m, "spec")), "seer"):
		if tg is Dictionary: tg["mkd"] = J.add(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 1.0)
		else: J.sk(tg, "mkd", J.add(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 1.0))
		if tg is Dictionary: tg["mkv"] = J.div(J.n(SEER_K), J.n((L_GameKits.ECHO.get("marker") if L_GameKits.ECHO is Dictionary else J.g(L_GameKits.ECHO, "marker"))))
		else: J.sk(tg, "mkv", J.div(J.n(SEER_K), J.n((L_GameKits.ECHO.get("marker") if L_GameKits.ECHO is Dictionary else J.g(L_GameKits.ECHO, "marker")))))
		pass
	return x

static func condOn(e = null):
	var _f1 = func(k = null):
		return J.gt(J.gi((e.get("st") if e is Dictionary else J.g(e, "st")), k), 0.0)
	var _t3 = (not not (e is Array or e is Dictionary or (e and e == e)))
	if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
		var _f4 = func(k_1 = null):
			return J.gt(J.gi((e.get("st") if e is Dictionary else J.g(e, "st")), k_1), 0.0)
		var _t5 = (J.mc_some(J.call_static("Object", "keys", [(e.get("st") if e is Dictionary else J.g(e, "st"))]), _f4) if J.t((e.get("st") if e is Dictionary else J.g(e, "st"))) else (e.get("st") if e is Dictionary else J.g(e, "st")))
		_t3 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else ((J.length_(J.call_static("Object", "keys", [(e.get("dots") if e is Dictionary else J.g(e, "dots"))])) > 0.0) if J.t((e.get("dots") if e is Dictionary else J.g(e, "dots"))) else (e.get("dots") if e is Dictionary else J.g(e, "dots"))))
	return _t3

static func roleSpecs(r = null):
	var _f1 = func(k = null):
		return J.eq(J.g(J.gi(SPECS, k), "role"), r)
	return J.mc_filter(J.call_static("Object", "keys", [SPECS]), _f1)

static func mspecPend(m = null):
	var _t1 = (J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), SPEC_AT) if J.t(((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m))))) else ((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t((not not (m is Array or m is Dictionary or (m and m == m)))) else (not not (m is Array or m is Dictionary or (m and m == m)))))
	return ((J.length_(roleSpecs((m.get("role") if m is Dictionary else J.g(m, "role")))) > 0.0) if J.t(((not J.t((m.get("spec") if m is Dictionary else J.g(m, "spec")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not J.t((m.get("spec") if m is Dictionary else J.g(m, "spec")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))

static func chooseMSpec(uid = null, k = null):
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
		return false
	var m = L_GamePhasesTown.findMinion(uid)
	if (((not (m is Array or m is Dictionary or (m and m == m)) or not J.t(mspecPend(m))) or not J.t(J.gi(SPECS, k))) or (not J.eq(J.g(J.gi(SPECS, k), "role"), (m.get("role") if m is Dictionary else J.g(m, "role"))))):
		return false
	if m is Dictionary: m["spec"] = k
	else: J.sk(m, "spec", k)
	L_GamePlayer.tally("specs")
	L_GamePlayer.syncMinion(m)
	return true

static func specHp(m = null):
	return (0.2 if ((m is Array or m is Dictionary or (m and m == m)) and J.eq((m.get("spec") if m is Dictionary else J.g(m, "spec")), "bastion")) else 0.0)

static func execAt(m = null):
	return (0.5 if ((m is Array or m is Dictionary or (m and m == m)) and J.eq((m.get("spec") if m is Dictionary else J.g(m, "spec")), "executioner")) else 0.4)

static func duelK(m = null, tg = null):
	return (0.2 if (((J.eq((m.get("spec") if m is Dictionary else J.g(m, "spec")), "duelist") and (tg is Array or tg is Dictionary or (tg and tg == tg))) and J.t((tg.get("dh") if tg is Dictionary else J.g(tg, "dh")))) and J.mc_includes((tg.get("dh") if tg is Dictionary else J.g(tg, "dh")), (m.get("uid") if m is Dictionary else J.g(m, "uid")))) else 0.0)

static func healK(m = null):
	return (((1.25 if J.eq((m.get("spec") if m is Dictionary else J.g(m, "spec")), "saint") else (0.85 if J.eq((m.get("spec") if m is Dictionary else J.g(m, "spec")), "plague") else 1.0)) * J.n(L_GameVillages.vilBlessK())) * J.n(L_GamePhyl.formMendK()))

static func specHeal(m = null, a = null):
	if (J.eq((m.get("spec") if m is Dictionary else J.g(m, "spec")), "plague") and (a is Array or a is Dictionary or (a and a == a))):
		L_GameGateRules.clearDots(a)
		if J.t((a.get("st") if a is Dictionary else J.g(a, "st"))):
			J.del(a, "st")
			pass
		pass

static func specHit(m = null, tg = null, d = null, mt = null):
	var x = ""
	if J.eq((m.get("spec") if m is Dictionary else J.g(m, "spec")), "duelist"):
		if tg is Dictionary: tg["dh"] = ((tg.get("dh") if tg is Dictionary else J.g(tg, "dh")) if J.t((tg.get("dh") if tg is Dictionary else J.g(tg, "dh"))) else [])
		else: J.sk(tg, "dh", ((tg.get("dh") if tg is Dictionary else J.g(tg, "dh")) if J.t((tg.get("dh") if tg is Dictionary else J.g(tg, "dh"))) else []))
		if not J.mc_includes((tg.get("dh") if tg is Dictionary else J.g(tg, "dh")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))):
			J.mc_push((tg.get("dh") if tg is Dictionary else J.g(tg, "dh")), (m.get("uid") if m is Dictionary else J.g(m, "uid")))
			pass
		pass
	if J.eq((m.get("spec") if m is Dictionary else J.g(m, "spec")), "cleaver"):
		var _f1 = func(e = null):
			return (not J.eq(e, tg))
		var o = J.mc_filter(L_GameRuns.liveFoes(), _f1)
		if J.t((float(o.size()) if o is Array else J.length_(o))):
			var t = (o[0] if o is Array and o.size() > 0 else J.gi(o, 0.0))
			var d2 = J.m_max_v([1.0, J.m_round((J.n(d) * 0.25))])
			L_GameRuns.hurtFoe(t, d2, mt)
			x = (J.s(x) + (((" and cleaves " + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " for ") + J.s(d2)))
			pass
		pass
	if J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "hexer"):
		x = J.add(x, hexHit(m, tg))
		pass
	return x

static func specKill(m = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (J.eq((m.get("spec") if m is Dictionary else J.g(m, "spec")), "soultaker") and (r is Array or r is Dictionary or (r and r == r))):
		if r is Dictionary: r["stk"] = ((r.get("stk") if r is Dictionary else J.g(r, "stk")) if J.t((r.get("stk") if r is Dictionary else J.g(r, "stk"))) else {})
		else: J.sk(r, "stk", ((r.get("stk") if r is Dictionary else J.g(r, "stk")) if J.t((r.get("stk") if r is Dictionary else J.g(r, "stk"))) else {}))
		if (not J.eq(J.gi((r.get("stk") if r is Dictionary else J.g(r, "stk")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))), (r.get("room") if r is Dictionary else J.g(r, "room")))):
			J.si((r.get("stk") if r is Dictionary else J.g(r, "stk")), (m.get("uid") if m is Dictionary else J.g(m, "uid")), (r.get("room") if r is Dictionary else J.g(r, "room")))
			L_GamePhasesTown.gainSoul()
			pass
		pass

static func maEmp(m = null):
	return (MA_EMP if J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), 3.0) else 1.0)

static func maUses(m = null):
	return (2.0 if J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), 4.0) else 1.0)

static func collectAt(m = null):
	return (J.n((0.25 if J.eq((m.get("spec") if m is Dictionary else J.g(m, "spec")), "executioner") else MA_COLLECT)) * J.n(maEmp(m)))

static func collectFoe(m = null):
	var t = L_GameRuns.currentTarget()
	var _f1 = func(e = null):
		var _t2 = ((not J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))) if J.t((J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0) if (e is Array or e is Dictionary or (e and e == e)) else e)) else (J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0) if (e is Array or e is Dictionary or (e and e == e)) else e))
		return (J.lt((e.get("hp") if e is Dictionary else J.g(e, "hp")), (J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(collectAt(m)))) if J.t(((not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	var ok = _f1
	var _f3 = func(a = null, b = null):
		return (J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))) - J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))))
	var _t5 = null
	if J.t(J.fcall(ok, [t])):
		_t5 = t
	else:
		var _f6 = func(a_1 = null, b_1 = null):
			return (J.n((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp"))) - J.n((b_1.get("hp") if b_1 is Dictionary else J.g(b_1, "hp"))))
		var _t7 = J.gi(J.mc_sort(J.mc_filter(L_GameRuns.liveFoes(), ok), _f6), 0.0)
		_t5 = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else null)
	return _t5

static func canActive(m = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if ((((((((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) or not (r is Array or r is Dictionary or (r and r == r))) or not (m is Array or m is Dictionary or (m and m == m))) or not J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)) or not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)) or J.lt(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), MA_AT)) or not J.t(J.gi(ACTIVES, (m.get("role") if m is Dictionary else J.g(m, "role"))))) or not J.t(J.length_(L_GameRuns.liveFoes()))):
		return false
	if J.ge((J.gi(((r.get("maU") if r is Dictionary else J.g(r, "maU")) if J.t((r.get("maU") if r is Dictionary else J.g(r, "maU"))) else {}), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) if J.t(J.gi(((r.get("maU") if r is Dictionary else J.g(r, "maU")) if J.t((r.get("maU") if r is Dictionary else J.g(r, "maU"))) else {}), (m.get("uid") if m is Dictionary else J.g(m, "uid")))) else 0.0), maUses(m)):
		return false
	if J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "reaper"):
		return (not not J.t(collectFoe(m)))
	if J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "mender"):
		var _f1 = func(a = null):
			return (J.lt((a.get("hp") if a is Dictionary else J.g(a, "hp")), (a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) if J.t(J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0)) else J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0))
		return J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	if (J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "hexer") or J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "striker")):
		return (not not J.t(L_GameRuns.currentTarget()))
	return true

static func useActive(uid = null):
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	if not J.t(canActive(m)):
		return false
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var k = maEmp(m)
	if r is Dictionary: r["maU"] = ((r.get("maU") if r is Dictionary else J.g(r, "maU")) if J.t((r.get("maU") if r is Dictionary else J.g(r, "maU"))) else {})
	else: J.sk(r, "maU", ((r.get("maU") if r is Dictionary else J.g(r, "maU")) if J.t((r.get("maU") if r is Dictionary else J.g(r, "maU"))) else {}))
	J.si((r.get("maU") if r is Dictionary else J.g(r, "maU")), (m.get("uid") if m is Dictionary else J.g(m, "uid")), J.add((J.gi((r.get("maU") if r is Dictionary else J.g(r, "maU")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) if J.t(J.gi((r.get("maU") if r is Dictionary else J.g(r, "maU")), (m.get("uid") if m is Dictionary else J.g(m, "uid")))) else 0.0), 1.0))
	L_GamePlayer.tally("actives")
	L_GamePlayer.tally(("ma_" + J.s((m.get("role") if m is Dictionary else J.g(m, "role")))))
	if J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "vanguard"):
		if r is Dictionary: r["hold"] = {"uid": (m.get("uid") if m is Dictionary else J.g(m, "uid")), "t": (r.get("turn") if r is Dictionary else J.g(r, "turn")), "k": J.m_min_v([0.6, (J.n(MA_HOLD) * J.n(k))])}
		else: J.sk(r, "hold", {"uid": (m.get("uid") if m is Dictionary else J.g(m, "uid")), "t": (r.get("turn") if r is Dictionary else J.g(r, "turn")), "k": J.m_min_v([0.6, (J.n(MA_HOLD) * J.n(k))])})
		J.fcall(L_GameRuns.log_, [(J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " holds the line: every foe turns on it."), "ok"])
		return true
	if J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "mender"):
		var tot = 0.0
		for a in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
			if J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0):
				tot = J.add(tot, L_GameRuns.healAlly(a, J.m_round(((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * J.n(MA_RITES)) * J.n(k)))))
				pass
			pass
		J.fcall(L_GameRuns.log_, [(((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " speaks the last rites: your army mends ") + J.s(tot)) + " HP."), "ok"])
		return true
	if J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "hexer"):
		var t = L_GameRuns.currentTarget()
		if t is Dictionary: t["doom"] = MA_DOOM_N
		else: J.sk(t, "doom", MA_DOOM_N)
		if t is Dictionary: t["doomK"] = (1.0 + (J.n(MA_DOOM) * J.n(k)))
		else: J.sk(t, "doomK", (1.0 + (J.n(MA_DOOM) * J.n(k))))
		L_GameRuns.mark(t, 0.0, 0.0)
		J.fcall(L_GameRuns.log_, [(((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " dooms ") + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + ": the next three hits land harder."), "ok"])
		return true
	if J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "reaper"):
		var t_1 = collectFoe(m)
		L_GameRuns.HITTER = m
		if t_1 is Dictionary: t_1["shield"] = 0.0
		else: J.sk(t_1, "shield", 0.0)
		if t_1 is Dictionary: t_1["cd"] = "clean"
		else: J.sk(t_1, "cd", "clean")
		if t_1 is Dictionary: t_1["kb"] = (t_1.get("hp") if t_1 is Dictionary else J.g(t_1, "hp"))
		else: J.sk(t_1, "kb", (t_1.get("hp") if t_1 is Dictionary else J.g(t_1, "hp")))
		if t_1 is Dictionary: t_1["lt"] = null
		else: J.sk(t_1, "lt", null)
		L_GameRuns.mark(t_1, (t_1.get("hp") if t_1 is Dictionary else J.g(t_1, "hp")), 0.0)
		if t_1 is Dictionary: t_1["hp"] = 0.0
		else: J.sk(t_1, "hp", 0.0)
		J.fcall(L_GameRuns.log_, [(((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " collects ") + J.s((t_1.get("name") if t_1 is Dictionary else J.g(t_1, "name")))) + "."), "ok"])
		L_GameRuns.checkDeaths()
		L_GameRuns.HITTER = null
		return true
	var t_2 = L_GameRuns.currentTarget()
	var d = J.fcall(L_GameRuns.hit, [(((((J.n((m.get("atk") if m is Dictionary else J.g(m, "atk"))) * J.n(L_GameData.dmgMul())) * J.n(MA_EXEC)) * J.n(k)) * J.n(L_GameKits.echoDmg(m, t_2))) * J.n(mfDmg(m, t_2)))])
	L_GameRuns.HITTER = m
	L_GameRuns.hurtFoe(t_2, d, L_GameData.minionType(m))
	J.fcall(L_GameRuns.log_, [(((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " strikes ") + J.s((t_2.get("name") if t_2 is Dictionary else J.g(t_2, "name")))) + " on your order for ") + J.s(d)) + "."), "ok"])
	L_GameRuns.checkDeaths()
	L_GameRuns.HITTER = null
	if not J.gt((t_2.get("hp") if t_2 is Dictionary else J.g(t_2, "hp")), 0.0):
		J.fcall(L_GameRuns.log_, ["The kill gives you your action back.", "ok"])
		return "free"
	return true

static func holdOn(a = null):
	var h = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "hold") if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	var _t1 = (J.eq((h.get("uid") if h is Dictionary else J.g(h, "uid")), (a.get("uid") if a is Dictionary else J.g(a, "uid"))) if J.t((not not (h is Array or h is Dictionary or (h and h == h)))) else (not not (h is Array or h is Dictionary or (h and h == h))))
	return (J.eq((h.get("t") if h is Dictionary else J.g(h, "t")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func holdPool(alive = null):
	var h = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "hold") if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	if (not (h is Array or h is Dictionary or (h and h == h)) or (not J.eq((h.get("t") if h is Dictionary else J.g(h, "t")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn")))):
		return null
	var _f1 = func(a = null):
		return (J.gt((a.get("hp") if a is Dictionary else J.g(a, "hp")), 0.0) if J.t(J.eq((a.get("uid") if a is Dictionary else J.g(a, "uid")), (h.get("uid") if h is Dictionary else J.g(h, "uid")))) else J.eq((a.get("uid") if a is Dictionary else J.g(a, "uid")), (h.get("uid") if h is Dictionary else J.g(h, "uid"))))
	var m = J.mc_find(alive, _f1)
	return ([m] if (m is Array or m is Dictionary or (m and m == m)) else null)

static func specFix(m = null):
	if (J.has_key(m, "spec") and not ((J.t(J.gi(SPECS, (m.get("spec") if m is Dictionary else J.g(m, "spec")))) and J.eq(J.g(J.gi(SPECS, (m.get("spec") if m is Dictionary else J.g(m, "spec"))), "role"), (m.get("role") if m is Dictionary else J.g(m, "role")))) and J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), SPEC_AT))):
		J.del(m, "spec")
		pass

