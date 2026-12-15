# Translated from src/game-asc.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameAsc
extends RefCounted

static var ASC_OFFER = null
static var ASC_BOSS_HEART = null
static var ASC_ELITE_DROP = null
static var ASC_RAISE_COST = null
static var ASC_RAISE = null
static var ASC_XP = null
static var ASC_DREAD = null
static var ASC_DREAD_REST = null
static var ASC_SIEGE = null
static var ASC_TETHER = null
static var ASC_ARMY_HP = null
static var ASC_OMEN = null
static var ASC_OMEN_PAY = null
static var ASC_SECRET = null
static var ASC_SECRET_HP = null
static var ASC_BIND = null
static var ASC_SHATTER = null
static var ASC_STOCK = null
static var ASC_HF = null
static var ASC_READ = null
static var ASC_READ_XP = null
static var ASC_CROWD_DROP = null
static var ASC_POT_PRICE = null
static var ASC_POT_HEAL = null
static var ASC_ULT = null
static var ASC_KIT2 = null
static var RW_HP = null
static var RW_TRO = null
static var CARRY_RB = null
static var CARRY_HF = null
static var CARRY_BUILD = null
static var ASC_HARSH = null
static var ASC_RULES = null
static var ASC_IDS = null

static func _top():
	ASC_OFFER = 3.0
	ASC_BOSS_HEART = 1.0
	ASC_ELITE_DROP = 1.25
	ASC_RAISE_COST = 1.2
	ASC_RAISE = 5.0
	ASC_XP = 0.15
	ASC_DREAD = 60.0
	ASC_DREAD_REST = 50.0
	ASC_SIEGE = 1.25
	ASC_TETHER = 0.6
	ASC_ARMY_HP = 1.1
	ASC_OMEN = 0.4
	ASC_OMEN_PAY = 0.1
	ASC_SECRET = 2.0
	ASC_SECRET_HP = 1.25
	ASC_BIND = 0.25
	ASC_SHATTER = 10.0
	ASC_STOCK = 2.0
	ASC_HF = 0.8
	ASC_READ = 0.8
	ASC_READ_XP = 2.0
	ASC_CROWD_DROP = 1.2
	ASC_POT_PRICE = 2.0
	ASC_POT_HEAL = 1.25
	ASC_ULT = 1.25
	ASC_KIT2 = ["pack", "stance", "thief", "bomb", "sapper", "skirm", "thorns", "frenzy", "hexer", "banner"]
	RW_HP = 1.15
	RW_TRO = 2.0
	CARRY_RB = 0.5
	CARRY_HF = 0.7
	CARRY_BUILD = 2.0
	ASC_HARSH = ["bloodmoon", "ashfall", "ironrain"]
	ASC_RULES = J.data("game_asc", "ASC_RULES")
	ASC_IDS = J.call_static("Object", "keys", [ASC_RULES])
	var _f1 = func():
		return false
	J.mc_push(L_GameFaithStory.STORY, {"act": 6.0, "id": "rewritten", "t": "The page was written over", "when": _f1, "m": "You knew this gate. You had its turns by heart, the drip of it, the place the floor gave. The Ledger knew it too, and it has written over the page: the same walls in a wetter ink, the same dead with new habits, and its master waiting in the shape the book remembers best. Nothing here is a mistake. The book is practising."})
	var _f2 = func(x = null):
		return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), "rewritten")
	if L_GameFaithStory.STORY_BY is Dictionary: L_GameFaithStory.STORY_BY["rewritten"] = J.mc_find(L_GameFaithStory.STORY, _f2)
	else: J.sk(L_GameFaithStory.STORY_BY, "rewritten", J.mc_find(L_GameFaithStory.STORY, _f2))

static func ascRules():
	var _f1 = func(k = null):
		return J.gi(ASC_RULES, k)
	return J.mc_filter((J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rules") if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")))) and J.call_static("Array", "isArray", [J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rules")])) else []), _f1)

static func ascOn(k = null):
	var _t1 = (J.gt((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 0.0) if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	return (J.mc_includes(ascRules(), k) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func ascLvl():
	return (((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S) if J.t(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else 0.0)

static func ascNext():
	return (J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "k") if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")))) else null)

static func ascPicks():
	return (0.0 if J.eq(ascNext(), "closed") else (2.0 if J.eq(ascNext(), "kept") else 1.0))

static func carryN():
	return (2.0 if J.eq(ascNext(), "closed") else 1.0)

static func ascOffer():
	if not J.t(ascPicks()):
		return []
		pass
	var _f1 = func(k = null):
		var _t2 = (not J.mc_includes(ascRules(), k))
		return ((not (((k is String and k == "earlyrival") and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.t((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally"))))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var L_ = J.mc_filter(ASC_IDS, _f1)
	var out = []
	var n = J.add(ascLvl(), 1.0)
	var i = 0.0
	var _first3 = true
	while true:
		if not _first3:
			i = J.n(i) + 1.0
			pass
		_first3 = false
		if not ((J.lt(i, (J.n(J.add(ASC_OFFER, ascPicks())) - 1.0)) and J.t((float(L_.size()) if L_ is Array else J.length_(L_))))):
			break
		J.mc_push(out, J.gi(J.mc_splice(L_, J.mod(L_GameRivalTrials.dayHash(n, J.length_(ascRules()), i, 401.0), (float(L_.size()) if L_ is Array else J.length_(L_))), 1.0), 0.0))
		pass
	return out

static func ascStart(keep = null, rule = null, carry = null):
	var R = J.mc_slice(ascRules())
	var off = ascOffer()
	var _f1 = func(k = null, i = null, a = null):
		var _t2 = J.mc_includes(off, k)
		return (J.eq(J.mc_indexOf(a, k), i) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var want = J.mc_slice(J.mc_filter((rule if J.call_static("Array", "isArray", [rule]) else ([rule] if (rule is Array or rule is Dictionary or (rule and rule == rule)) else [])), _f1), 0.0, ascPicks())
	J.mcall(R, "push", J.concat_all([J.to_array(want)]))
	if keep is Dictionary: keep["asc"] = J.call_static("Object", "assign", [{"rules": R}, ({"rwP": J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "g")} if ((J.t((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc"))) and J.t(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"))) and J.call_static("Number", "isInteger", [J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "g")])) else {}), {"kp": 0.0}])
	else: J.sk(keep, "asc", J.call_static("Object", "assign", [{"rules": R}, ({"rwP": J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "g")} if ((J.t((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc"))) and J.t(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"))) and J.call_static("Number", "isInteger", [J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "g")])) else {}), {"kp": 0.0}]))
	if keep is Dictionary: keep["carryPack"] = carryPack(carry)
	else: J.sk(keep, "carryPack", carryPack(carry))
	return keep

static func ascBegin():
	if J.t(ascOn("coldtown")):
		if L_GameData.S is Dictionary: L_GameData.S["dread"] = ASC_DREAD
		else: J.sk(L_GameData.S, "dread", ASC_DREAD)
		pass
	if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
	else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
	for k in J.iter(ascRules()):
		J.si((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), ("asc_" + J.s(k)), 1.0)
		pass
	carryApply((L_GameData.S.get("carryPack") if L_GameData.S is Dictionary else J.g(L_GameData.S, "carryPack")))
	J.del(L_GameData.S, "carryPack")
	rwPick()

static func carryOpts():
	var out = []
	var seen = J.new_obj("Set", [])
	for m in J.iter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []))):
		for t in J.iter(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else [])):
			if (J.t(J.gi(L_GameSkillsMarket.TRAITS, t)) and not J.mc_has(seen, t)):
				J.mc_add(seen, t)
				J.mc_push(out, {"k": ("trait:" + J.s(t)), "kind": "trait", "name": J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name"), "desc": (((("Your first raise of the cycle rises with " + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name"))) + " (from ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + ").")})
				pass
			pass
		pass
	for k in J.iter(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD])):
		var _t1 = (J.gi((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), k) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else (L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")))
		if J.ge((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0), CARRY_BUILD):
			J.mc_push(out, {"k": ("build:" + J.s(k)), "kind": "build", "name": J.g(J.gi(L_GamePhasesTown.BUILD, k), "name"), "desc": (((("The " + J.s(J.g(J.gi(L_GamePhasesTown.BUILD, k), "name"))) + " stands at level ") + J.s(CARRY_BUILD)) + " from the first day.")})
			pass
		pass
	for it in J.iter(J.mc_concat((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), J.call_static("Object", "values", [(L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip"))]))):
		if (((it is Array or it is Dictionary or (it and it == it)) and (J.t((it.get("rb") if it is Dictionary else J.g(it, "rb"))) or J.t((it.get("hf") if it is Dictionary else J.g(it, "hf"))))) and J.t(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))))):
			J.mc_push(out, {"k": ("item:" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))), "kind": ("rb" if J.t((it.get("rb") if it is Dictionary else J.g(it, "rb"))) else "hf"), "name": J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "name"), "desc": ((((("This Riftborn piece crosses at depth " + J.s(J.m_max_v([1.0, J.m_floor((J.n(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d")) * J.n(CARRY_RB)))]))) + " (now ") + J.s(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d"))) + ").") if J.t((it.get("rb") if it is Dictionary else J.g(it, "rb"))) else (("This heartforged piece crosses with its lines at " + J.s(J.m_round((J.n(CARRY_HF) * 100.0)))) + "%."))})
			pass
		pass
	return out

static func carryPack(carry = null):
	var want = (carry if J.call_static("Array", "isArray", [carry]) else ([carry] if (carry is Array or carry is Dictionary or (carry and carry == carry)) else []))
	var _f1 = func(o = null):
		return (o.get("k") if o is Dictionary else J.g(o, "k"))
	var ok = J.mc_map(carryOpts(), _f1)
	var pack = []
	for k in J.iter(want):
		var _f2 = func(p = null):
			return J.eq((p.get("k") if p is Dictionary else J.g(p, "k")), k)
		if ((J.mc_includes(ok, k) and not J.mc_some(pack, _f2)) and J.lt((float(pack.size()) if pack is Array else J.length_(pack)), carryN())):
			var _d3 = [J.mc_slice(k, 0.0, J.mc_indexOf(k, ":")), J.mc_slice(k, (J.mc_indexOf(k, ":") + 1.0))]
			var kind = (_d3[0] if _d3 is Array and _d3.size() > 0 else J.gi(_d3, 0.0))
			var v = (_d3[1] if _d3 is Array and _d3.size() > 1 else J.gi(_d3, 1.0))
			if (kind is String and kind == "item"):
				var it = L_GameRuns.findItem(J.n(v))
				if not (it is Array or it is Dictionary or (it and it == it)):
					continue
					pass
				var c = J.call_static("JSON", "parse", [J.call_static("JSON", "stringify", [it])])
				if J.t((c.get("rb") if c is Dictionary else J.g(c, "rb"))):
					J.del((c.get("rb") if c is Dictionary else J.g(c, "rb")), "a")
					pass
				J.mc_push(pack, {"k": k, "it": c})
				pass
			else:
				J.mc_push(pack, {"k": k})
				pass
			pass
		pass
	return pack

static func carryApply(pack = null):
	if not J.call_static("Array", "isArray", [pack]):
		return null
		pass
	var got = []
	for p in J.iter(pack):
		var k = (p.get("k") if p is Dictionary else J.g(p, "k"))
		var kind = J.mc_slice(k, 0.0, J.mc_indexOf(k, ":"))
		var v = J.mc_slice(k, (J.mc_indexOf(k, ":") + 1.0))
		if ((kind is String and kind == "trait") and J.t(J.gi(L_GameSkillsMarket.TRAITS, v))):
			J.sk((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "ct", v)
			J.mc_push(got, (J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, v), "name")) + " waits for your first raise"))
			pass
		else:
			if ((kind is String and kind == "build") and J.t(J.gi(L_GamePhasesTown.BUILD, v))):
				if L_GameData.S is Dictionary: L_GameData.S["build"] = ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {})
				else: J.sk(L_GameData.S, "build", ((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")) if J.t((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build"))) else {}))
				J.si((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), v, J.m_max_v([(J.gi((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), v) if J.t(J.gi((L_GameData.S.get("build") if L_GameData.S is Dictionary else J.g(L_GameData.S, "build")), v)) else 0.0), CARRY_BUILD]))
				J.mc_push(got, ((("the " + J.s(J.g(J.gi(L_GamePhasesTown.BUILD, v), "name"))) + " stands at level ") + J.s(CARRY_BUILD)))
				pass
			else:
				if (((kind is String and kind == "item") and J.t((p.get("it") if p is Dictionary else J.g(p, "it")))) and J.t(J.gi(L_GameData.ITEM, J.g((p.get("it") if p is Dictionary else J.g(p, "it")), "id")))):
					var it = (p.get("it") if p is Dictionary else J.g(p, "it"))
					var _o1 = L_GameData.S
					var _t2 = J.n((_o1.get("uid") if _o1 is Dictionary else J.g(_o1, "uid")))
					if _o1 is Dictionary: _o1["uid"] = _t2 + 1.0
					else: J.sk(_o1, "uid", _t2 + 1.0)
					if it is Dictionary: it["u"] = (_t2 + 1.0)
					else: J.sk(it, "u", (_t2 + 1.0))
					if J.t((it.get("rb") if it is Dictionary else J.g(it, "rb"))):
						J.sk((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d", J.m_max_v([1.0, J.m_floor((J.n(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d")) * J.n(CARRY_RB)))]))
						pass
					if (J.t((it.get("hf") if it is Dictionary else J.g(it, "hf"))) and J.call_static("Array", "isArray", [(it.get("ro") if it is Dictionary else J.g(it, "ro"))])):
						var _f3 = func(_p0 = null):
							var l = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
							var x = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
							return [l, (x if (not J.eq(J.typeof_(x), "number")) else (J.m_max_v([1.0, J.m_round((J.n(x) * J.n(CARRY_HF)))]) if J.call_static("Number", "isInteger", [x]) else J.div(J.m_round(((J.n(x) * J.n(CARRY_HF)) * 1000.0)), 1000.0)))]
						if it is Dictionary: it["ro"] = J.mc_map((it.get("ro") if it is Dictionary else J.g(it, "ro")), _f3)
						else: J.sk(it, "ro", J.mc_map((it.get("ro") if it is Dictionary else J.g(it, "ro")), _f3))
						pass
					J.del(it, "aw")
					J.mc_push((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), it)
					J.mc_push(got, (J.s(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "name")) + " is in your bag"))
					pass
		pass
	if J.t((float(got.size()) if got is Array else J.length_(got))):
		L_GamePlayer.tally("carried")
		L_GamePlayer.notify((("Carried into the new cycle: " + J.mc_join(got, "; ")) + "."), "ok")
		pass

static func carryTrait(m = null):
	var t = (J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "ct") if J.t((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc"))) else (L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")))
	if ((not (t is Array or t is Dictionary or (t and t == t)) or not J.t(J.gi(L_GameSkillsMarket.TRAITS, t))) or not (m is Array or m is Dictionary or (m and m == m))):
		return null
		pass
	if not J.mc_includes((m.get("traits") if m is Dictionary else J.g(m, "traits")), t):
		J.mc_push((m.get("traits") if m is Dictionary else J.g(m, "traits")), t)
		pass
	J.del((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "ct")
	return t

static func rwPick():
	if ((not J.t((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc"))) or not J.gt((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 0.0)) or J.eq((L_GameData.S.get("cycle") if L_GameData.S is Dictionary else J.g(L_GameData.S, "cycle")), "quiet")):
		return null
		pass
	var n = (L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))
	var prev = J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rwP")
	var _f1 = func(i = null):
		return ((not J.eq(i, (L_GameData.S.get("ledgerBoss") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ledgerBoss")))) if J.t((not J.eq(i, prev))) else (not J.eq(i, prev)))
	var L_ = J.mc_filter(J.concat_all([J.to_array(J.mc_keys(J.new_array(L_GameData.GATE_N)))]), _f1)
	var g = J.gi(L_, J.mod(L_GameRivalTrials.dayHash(n, (9.0 if (prev == null) else prev), 0.0, 403.0), (float(L_.size()) if L_ is Array else J.length_(L_))))
	var _f2 = func(x = null):
		return (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))
	var _f3 = func(k = null):
		return J.gi(L_GameKits.KIT_OF, k)
	var kinds = J.mc_filter(J.mc_map(J.g(J.gi(L_GameData.DUNGEONS, g), "mobs"), _f2), _f3)
	var a = J.gi(J.mc_splice(kinds, J.mod(L_GameRivalTrials.dayHash(n, g, 1.0, 403.0), (float(kinds.size()) if kinds is Array else J.length_(kinds))), 1.0), 0.0)
	var b = J.gi(kinds, J.mod(L_GameRivalTrials.dayHash(n, g, 2.0, 403.0), (float(kinds.size()) if kinds is Array else J.length_(kinds))))
	var _f4 = func(k_1 = null, i_1 = null):
		var _f5 = func(x_1 = null):
			return ((not (x_1 is String and x_1 == "call")) if J.t((not J.eq(x_1, J.gi(L_GameKits.KIT_OF, k_1)))) else (not J.eq(x_1, J.gi(L_GameKits.KIT_OF, k_1))))
		var K = J.mc_filter(L_GameKits.KIT_IDS, _f5)
		return J.gi(K, J.mod(L_GameRivalTrials.dayHash(n, g, J.add(3.0, i_1), 403.0), (float(K.size()) if K is Array else J.length_(K))))
	var kit = _f4
	var _f6 = func(x_2 = null, i_2 = null):
		return (not J.eq(i_2, g))
	var mv = J.mc_filter(L_GameGateRules.GATE_ABIL, _f6)
	J.sk((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw", {"g": g, "foes": [a, b], "kits": [J.fcall(kit, [a, 0.0]), J.fcall(kit, [b, 1.0])], "mv": J.gi(mv, J.mod(L_GameRivalTrials.dayHash(n, g, 5.0, 403.0), (float(mv.size()) if mv is Array else J.length_(mv)))), "seen": 0.0, "clr": 0.0})
	L_GamePlayer.notify((("The Ledger has written over " + J.s(J.g(J.gi(L_GameData.DUNGEONS, g), "name"))) + ". Its boss waits in Ledger form with a borrowed move, and two of its kinds have changed."), "story")

static func rwGate():
	return (J.g(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"), "g") if ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.gt((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 0.0)) and J.t((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")))) and J.t(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw"))) else (-1.0))

static func rwRun(r = null):
	var _t1 = (J.eq((r.get("di") if r is Dictionary else J.g(r, "di")), rwGate()) if J.t((not not (r is Array or r is Dictionary or (r and r == r)))) else (not not (r is Array or r is Dictionary or (r and r == r))))
	var _t2 = (ascGateRun(r) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return ((not J.t((r.get("sweep") if r is Dictionary else J.g(r, "sweep")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func rwRoom(list = null, di = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var W = (J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw") if J.t((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc"))) else (L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")))
	if (not (W is Array or W is Dictionary or (W and W == W)) or not J.t(rwRun(r))):
		return null
		pass
	for e in J.iter(list):
		if (((((J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) and not J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) and not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))) and not J.t((e.get("guard") if e is Dictionary else J.g(e, "guard")))) and J.eq((e.get("base") if e is Dictionary else J.g(e, "base")), J.gi(J.g(J.gi(L_GameData.DUNGEONS, di), "boss"), 0.0))) and not J.t((e.get("rw") if e is Dictionary else J.g(e, "rw")))):
			if e is Dictionary: e["rw"] = 1.0
			else: J.sk(e, "rw", 1.0)
			if e is Dictionary: e["ledger"] = 1.0
			else: J.sk(e, "ledger", 1.0)
			if e is Dictionary: e["name"] = (J.mc_replace((e.get("name") if e is Dictionary else J.g(e, "name")), _RE0, "") + ", Written Over")
			else: J.sk(e, "name", (J.mc_replace((e.get("name") if e is Dictionary else J.g(e, "name")), _RE0, "") + ", Written Over"))
			if (J.t((e.get("abil") if e is Dictionary else J.g(e, "abil"))) and not J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2")))):
				if e is Dictionary: e["phase2"] = true
				else: J.sk(e, "phase2", true)
				if e is Dictionary: e["fast"] = J.add(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0), 1.0)
				else: J.sk(e, "fast", J.add(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0), 1.0))
				if e is Dictionary: e["alt"] = true
				else: J.sk(e, "alt", true)
				if e is Dictionary: e["abilT"] = J.m_min_v([(e.get("abilT") if e is Dictionary else J.g(e, "abilT")), 2.0])
				else: J.sk(e, "abilT", J.m_min_v([(e.get("abilT") if e is Dictionary else J.g(e, "abilT")), 2.0]))
				L_GameBossKits.bossTwist(e)
				pass
			if ((J.call_static("Array", "isArray", [(e.get("kit") if e is Dictionary else J.g(e, "kit"))]) and J.t(J.gi(L_GameGateRules.BOSS_ABIL, (W.get("mv") if W is Dictionary else J.g(W, "mv"))))) and not J.mc_includes((e.get("kit") if e is Dictionary else J.g(e, "kit")), (W.get("mv") if W is Dictionary else J.g(W, "mv")))):
				J.mc_push((e.get("kit") if e is Dictionary else J.g(e, "kit")), (W.get("mv") if W is Dictionary else J.g(W, "mv")))
				pass
			pass
		else:
			if (not J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) and not J.t((e.get("rw") if e is Dictionary else J.g(e, "rw")))):
				var i = J.mc_indexOf((W.get("foes") if W is Dictionary else J.g(W, "foes")), (e.get("base") if e is Dictionary else J.g(e, "base")))
				if J.lt(i, 0.0):
					continue
					pass
				if e is Dictionary: e["rw"] = 1.0
				else: J.sk(e, "rw", 1.0)
				if e is Dictionary: e["rwv"] = 1.0
				else: J.sk(e, "rwv", 1.0)
				if e is Dictionary: e["name"] = ("Ink-Wet " + J.s((e.get("name") if e is Dictionary else J.g(e, "name"))))
				else: J.sk(e, "name", ("Ink-Wet " + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))))
				if e is Dictionary: e["kitO"] = J.gi((W.get("kits") if W is Dictionary else J.g(W, "kits")), i)
				else: J.sk(e, "kitO", J.gi((W.get("kits") if W is Dictionary else J.g(W, "kits")), i))
				var _t1 = J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(RW_HP)))
				if e is Dictionary: e["hp"] = _t1
				else: J.sk(e, "hp", _t1)
				if e is Dictionary: e["maxHp"] = _t1
				else: J.sk(e, "maxHp", _t1)
				pass
		pass

static func rwEnter(r = null):
	var W = (J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw") if J.t((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc"))) else (L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")))
	if ((not (W is Array or W is Dictionary or (W and W == W)) or J.t((W.get("seen") if W is Dictionary else J.g(W, "seen")))) or not J.t(rwRun(r))):
		return null
		pass
	if W is Dictionary: W["seen"] = 1.0
	else: J.sk(W, "seen", 1.0)
	L_GameFaithStory.unlockStory("rewritten")
	J.fcall(L_GameRuns.log_, [(("The page was written over. " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))), "name"))) + " is not the place you remember."), "story"])

static func rwCleared(r = null):
	var W = (J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "rw") if J.t((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc"))) else (L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")))
	if ((not (W is Array or W is Dictionary or (W and W == W)) or J.t((W.get("clr") if W is Dictionary else J.g(W, "clr")))) or not J.t(rwRun(r))):
		return null
		pass
	if W is Dictionary: W["clr"] = 1.0
	else: J.sk(W, "clr", 1.0)
	L_GamePlayer.tally("rewritten")
	L_GamePlayer.notify((("You cleared the rewritten " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))), "name"))) + "."), "ok")
	L_GameCuts.cutRwPage(r)

static func rwTro(e = null):
	return (RW_TRO if ((e is Array or e is Dictionary or (e and e == e)) and J.t((e.get("rwv") if e is Dictionary else J.g(e, "rwv")))) else 1.0)

static func ascKits(list = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if ((not J.t(ascOn("kitsplus")) or not J.t(ascGateRun(r))) or not J.t(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))))):
		return null
		pass
	var _f1 = func(x = null):
		return J.gi(L_GameKits.KIT_OF, (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)))
	var _f2 = func(k = null):
		return J.mc_includes(ASC_KIT2, k)
	var pool = J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter(J.mc_map(J.g(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))), "mobs"), _f1), _f2)]))])
	for e in J.iter(list):
		var K = L_GameKits.kitOf(e)
		if (not (K is Array or K is Dictionary or (K and K == K)) or J.t((e.get("kit2") if e is Dictionary else J.g(e, "kit2")))):
			continue
			pass
		var _f3 = func(k_1 = null):
			return (not J.eq(k_1, K))
		var L_ = J.mc_filter(pool, _f3)
		if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
			if e is Dictionary: e["kit2"] = J.gi(L_, J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")), (r.get("room") if r is Dictionary else J.g(r, "room")), L_GameKits.kitNum(e), 405.0), (float(L_.size()) if L_ is Array else J.length_(L_))))
			else: J.sk(e, "kit2", J.gi(L_, J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("runs") if L_GameData.S is Dictionary else J.g(L_GameData.S, "runs")), (r.get("room") if r is Dictionary else J.g(r, "room")), L_GameKits.kitNum(e), 405.0), (float(L_.size()) if L_ is Array else J.length_(L_)))))
			pass
		pass

static func ascStudy(e = null):
	if ((not (e is Array or e is Dictionary or (e and e == e)) or not J.t((e.get("kit2") if e is Dictionary else J.g(e, "kit2")))) or not J.t(ascOn("kitsplus"))):
		return 0.0
		pass
	J.sk((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "kp", J.add((J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "kp") if J.t(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "kp")) else 0.0), 1.0))
	return (1.0 if J.eq(J.mod(J.g((L_GameData.S.get("asc") if L_GameData.S is Dictionary else J.g(L_GameData.S, "asc")), "kp"), 2.0), 0.0) else 0.0)

static func ultCost():
	return J.add(L_GamePhasesTown.SOUL_MAX, (1.0 if J.t(ascOn("fewsouls")) else 0.0))

static func ascUlt():
	return (ASC_ULT if J.t(ascOn("fewsouls")) else 1.0)

static func ascGateRun(r = null):
	var _t1 = ((not J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) if J.t(((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if J.t((not not (r is Array or r is Dictionary or (r and r == r)))) else (not not (r is Array or r is Dictionary or (r and r == r))))) else ((not J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) if J.t((not not (r is Array or r is Dictionary or (r and r == r)))) else (not not (r is Array or r is Dictionary or (r and r == r)))))
	var _t2 = ((not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) if J.t(((not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((not J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t3 = ((not J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) if J.t(((not J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
	return ((not J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func ascRoom(list = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (not J.t(ascOn("twofaces")) or not J.t(ascGateRun(r))):
		return null
		pass
	for e in J.iter(list):
		if (((((J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) and not J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) and not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))) and not J.t((e.get("guard") if e is Dictionary else J.g(e, "guard")))) and J.t((e.get("abil") if e is Dictionary else J.g(e, "abil")))) and not J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2")))):
			if e is Dictionary: e["phase2"] = true
			else: J.sk(e, "phase2", true)
			if e is Dictionary: e["fast"] = J.add(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0), 1.0)
			else: J.sk(e, "fast", J.add(((e.get("fast") if e is Dictionary else J.g(e, "fast")) if J.t((e.get("fast") if e is Dictionary else J.g(e, "fast"))) else 0.0), 1.0))
			if e is Dictionary: e["alt"] = true
			else: J.sk(e, "alt", true)
			if e is Dictionary: e["abilT"] = J.m_min_v([(e.get("abilT") if e is Dictionary else J.g(e, "abilT")), 2.0])
			else: J.sk(e, "abilT", J.m_min_v([(e.get("abilT") if e is Dictionary else J.g(e, "abilT")), 2.0]))
			L_GameBossKits.bossTwist(e)
			if e is Dictionary: e["asc2"] = 1.0
			else: J.sk(e, "asc2", 1.0)
			pass
		pass

static func ascHearts(e = null):
	return J.add((ASC_BOSS_HEART if (((J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) and not J.t((e.get("secret") if e is Dictionary else J.g(e, "secret")))) and not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))) and J.t((e.get("asc2") if e is Dictionary else J.g(e, "asc2")))) else 0.0), (ASC_BOSS_HEART if (J.t((e.get("secret") if e is Dictionary else J.g(e, "secret"))) and J.t(ascOn("wandering"))) else 0.0))

static func ascExtra():
	return (1.0 if (J.t(ascOn("crowded")) and J.t(ascGateRun((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))))) else 0.0)

static func ascDoors(r = null, out = null):
	if (((not J.t(ascOn("elitedoors")) or J.mc_includes(out, "elite")) or J.mc_includes(out, "boss")) or J.mc_includes(out, "script")):
		return out
		pass
	if ((float(out.size()) if out is Array else J.length_(out)) > 1.0):
		J.si(out, ((float(out.size()) if out is Array else J.length_(out)) - 1.0), "elite")
		pass
	else:
		J.mc_push(out, "elite")
		pass
	return out

static func ascDrop():
	return (J.n((ASC_ELITE_DROP if (J.t(ascOn("elitedoors")) and J.eq(L_GameGateRules.roomKind(), "elite")) else 1.0)) * J.n((ASC_CROWD_DROP if (J.t(ascOn("crowded")) and J.t(ascGateRun(((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)))) else 1.0)))

static func ascRaiseCost():
	return (ASC_RAISE_COST if J.t(ascOn("hungry")) else 1.0)

static func ascRaise():
	return (ASC_RAISE if J.t(ascOn("hungry")) else 0.0)

static func ascRetry():
	return (not J.t(ascOn("noretreat")))

static func ascReward():
	return J.add(J.add(1.0, (ASC_XP if J.t(ascOn("noretreat")) else 0.0)), (ASC_OMEN_PAY if J.t(ascOn("blackomens")) else 0.0))

static func ascDreadRest():
	return (ASC_DREAD_REST if J.t(ascOn("coldtown")) else null)

static func ascSiege():
	return (ASC_SIEGE if J.t(ascOn("coldtown")) else 1.0)

static func ascTether():
	return (J.n((ASC_TETHER if J.t(ascOn("thintether")) else L_GameFaithStory.TETHER)) - J.n(L_GameResearch.rsTether()))

static func ascArmyHp():
	return (ASC_ARMY_HP if J.t(ascOn("thintether")) else 1.0)

static func ascOmen():
	return ((L_GameData.pick(ASC_HARSH) if J.lt(J.m_random(), ASC_OMEN) else null) if J.t(ascOn("blackomens")) else false)

static func ascSecret():
	return (ASC_SECRET if J.t(ascOn("wandering")) else 1.0)

static func ascSecretHp():
	return (ASC_SECRET_HP if J.t(ascOn("wandering")) else 1.0)

static func ascBind():
	return J.add((ASC_BIND if J.t(ascOn("deepscars")) else L_GameRuns.BIND_HP), L_GameResearch.rsBind())

static func ascShatter():
	return (ASC_SHATTER if J.t(ascOn("deepscars")) else 0.0)

static func ascStock():
	return (ASC_STOCK if J.t(ascOn("ironmarket")) else L_GameSkillsMarket.STOCK_N)

static func ascHf():
	return (ASC_HF if J.t(ascOn("ironmarket")) else 1.0)

static func ascPotPrice():
	return (ASC_POT_PRICE if J.t(ascOn("bloodprice")) else 1.0)

static func ascPotHeal():
	return (ASC_POT_HEAL if J.t(ascOn("bloodprice")) else 1.0)

static func ascRead(r = null):
	if (not J.t(ascOn("bookhungers")) or not J.t(ascGateRun(r))):
		return null
		pass
	var _f1 = func(m = null):
		return (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))
	var L_ = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return null
		pass
	var m_1 = J.gi(L_, J.m_floor((J.m_random() * (float(L_.size()) if L_ is Array else J.length_(L_)))))
	if r is Dictionary: r["read"] = (m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid"))
	else: J.sk(r, "read", (m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))
	L_GamePlayer.syncMinion(m_1)
	J.fcall(L_GameRuns.log_, [(((("The Ledger reads " + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + ". It fights at ") + J.s(J.m_round((J.n(ASC_READ) * 100.0)))) + "% this run, and learns twice as fast."), "story"])

static func ascReadK(m = null):
	return (ASC_READ if ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and (m is Array or m is Dictionary or (m and m == m))) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "read"), (m.get("uid") if m is Dictionary else J.g(m, "uid")))) else 1.0)

static func ascReadXp(r = null, m = null):
	return (ASC_READ_XP if ((r is Array or r is Dictionary or (r and r == r)) and J.eq((r.get("read") if r is Dictionary else J.g(r, "read")), (m.get("uid") if m is Dictionary else J.g(m, "uid")))) else 1.0)

static func ascFix(g = null):
	if ((not J.t((g.get("asc") if g is Dictionary else J.g(g, "asc"))) or (not J.eq(J.typeof_((g.get("asc") if g is Dictionary else J.g(g, "asc"))), "object"))) or J.call_static("Array", "isArray", [(g.get("asc") if g is Dictionary else J.g(g, "asc"))])):
		J.del(g, "asc")
		return null
		pass
	var o = (g.get("asc") if g is Dictionary else J.g(g, "asc"))
	var _f1 = func(v = null, d = null):
		return (J.m_floor(v) if (J.eq(J.typeof_(v), "number") and J.is_finite_(v)) else d)
	var n = _f1
	var _f2 = func(k = null, i = null, a = null):
		return (J.eq(J.mc_indexOf(a, k), i) if J.t(J.gi(ASC_RULES, k)) else J.gi(ASC_RULES, k))
	if g is Dictionary: g["asc"] = {"rules": (J.mc_filter((o.get("rules") if o is Dictionary else J.g(o, "rules")), _f2) if J.call_static("Array", "isArray", [(o.get("rules") if o is Dictionary else J.g(o, "rules"))]) else []), "kp": J.m_max_v([0.0, J.fcall(n, [(o.get("kp") if o is Dictionary else J.g(o, "kp")), 0.0])])}
	else: J.sk(g, "asc", {"rules": (J.mc_filter((o.get("rules") if o is Dictionary else J.g(o, "rules")), _f2) if J.call_static("Array", "isArray", [(o.get("rules") if o is Dictionary else J.g(o, "rules"))]) else []), "kp": J.m_max_v([0.0, J.fcall(n, [(o.get("kp") if o is Dictionary else J.g(o, "kp")), 0.0])])})
	if ((J.call_static("Number", "isInteger", [(o.get("rwP") if o is Dictionary else J.g(o, "rwP"))]) and J.ge((o.get("rwP") if o is Dictionary else J.g(o, "rwP")), 0.0)) and J.lt((o.get("rwP") if o is Dictionary else J.g(o, "rwP")), L_GameData.GATE_N)):
		J.sk((g.get("asc") if g is Dictionary else J.g(g, "asc")), "rwP", (o.get("rwP") if o is Dictionary else J.g(o, "rwP")))
		pass
	if (J.eq(J.typeof_((o.get("ct") if o is Dictionary else J.g(o, "ct"))), "string") and J.t(J.gi(L_GameSkillsMarket.TRAITS, (o.get("ct") if o is Dictionary else J.g(o, "ct"))))):
		J.sk((g.get("asc") if g is Dictionary else J.g(g, "asc")), "ct", (o.get("ct") if o is Dictionary else J.g(o, "ct")))
		pass
	var W = (o.get("rw") if o is Dictionary else J.g(o, "rw"))
	var _f3 = func(k_1 = null):
		return J.gi(L_GameKits.KIT_OF, k_1)
	var _f4 = func(k_2 = null):
		return J.gi(L_GameKits.KITS, k_2)
	if ((((((((((((W is Array or W is Dictionary or (W and W == W)) and J.eq(J.typeof_(W), "object")) and J.call_static("Number", "isInteger", [(W.get("g") if W is Dictionary else J.g(W, "g"))])) and J.ge((W.get("g") if W is Dictionary else J.g(W, "g")), 0.0)) and J.lt((W.get("g") if W is Dictionary else J.g(W, "g")), L_GameData.GATE_N)) and J.call_static("Array", "isArray", [(W.get("foes") if W is Dictionary else J.g(W, "foes"))])) and J.eq(J.length_((W.get("foes") if W is Dictionary else J.g(W, "foes"))), 2.0)) and J.mc_every((W.get("foes") if W is Dictionary else J.g(W, "foes")), _f3)) and J.call_static("Array", "isArray", [(W.get("kits") if W is Dictionary else J.g(W, "kits"))])) and J.eq(J.length_((W.get("kits") if W is Dictionary else J.g(W, "kits"))), 2.0)) and J.mc_every((W.get("kits") if W is Dictionary else J.g(W, "kits")), _f4)) and J.t(J.gi(L_GameGateRules.BOSS_ABIL, (W.get("mv") if W is Dictionary else J.g(W, "mv"))))):
		J.sk((g.get("asc") if g is Dictionary else J.g(g, "asc")), "rw", {"g": (W.get("g") if W is Dictionary else J.g(W, "g")), "foes": J.mc_slice((W.get("foes") if W is Dictionary else J.g(W, "foes"))), "kits": J.mc_slice((W.get("kits") if W is Dictionary else J.g(W, "kits"))), "mv": (W.get("mv") if W is Dictionary else J.g(W, "mv")), "seen": (1.0 if J.t((W.get("seen") if W is Dictionary else J.g(W, "seen"))) else 0.0), "clr": (1.0 if J.t((W.get("clr") if W is Dictionary else J.g(W, "clr"))) else 0.0)})
		pass

static var _RE0 = J.re("^The ", "")
