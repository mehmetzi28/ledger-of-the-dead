# Translated from src/game-board.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameBoard
extends RefCounted

static var INQ_ON = null
static var INQ_HP = null
static var INQ_DREAD = null
static var INQ_ROAD = null
static var INQ_WORK = null
static var INQ_BANNER = null
static var INQ = null
static var BOARD_SRC = null
static var BD_FILTER = null
static var APPR_BTY_K = null
static var APPR_BTY_PAY = null
static var APPR_BTY_LOY = null
static var DAWN = null
static var DAWN_SYS = null
static var DAWN_GO = null
static var DAWN_FROM = null

static func _top():
	INQ_ON = true
	INQ_HP = 0.5
	INQ_DREAD = 4.0
	INQ_ROAD = 0.25
	INQ_WORK = 0.75
	INQ_BANNER = "bn_courage"
	var _f1 = func():
		return (("Hold the siege with your HP never under " + J.s(J.m_round((J.n(INQ_HP) * 100.0)))) + "%")
	var _f2 = func():
		return ("dread -" + J.s(INQ_DREAD))
	var _f3 = func():
		return "Hold the North road"
	var _f4 = func():
		return (("+" + J.s(J.m_round((J.n(INQ_ROAD) * 100.0)))) + "% of the siege gold again")
	var _f5 = func():
		return "Hold with none of your minions down at the end"
	var _f6 = func():
		return ("a " + J.s(J.g(J.gi(L_GameBrew.BREWS, INQ_BANNER), "name")))
	var _f7 = func(c = null):
		return (("Keep the " + J.s((J.g(J.gi(L_GamePhasesTown.BUILD, (c.get("b") if c is Dictionary else J.g(c, "b"))), "name") if J.t(J.gi(L_GamePhasesTown.BUILD, (c.get("b") if c is Dictionary else J.g(c, "b")))) else "building"))) + " from the fire: guard it")
	var _f8 = func():
		return (("the next siege work costs " + J.s(J.m_round(((1.0 - J.n(INQ_WORK)) * 100.0)))) + "% less")
	INQ = {"hold": {"name": "Hold the line", "t": _f1, "pay": _f2}, "road": {"name": "The road you chose", "t": _f3, "pay": _f4}, "none": {"name": "None of yours lost", "t": _f5, "pay": _f6}, "stone": {"name": "Not one stone", "t": _f7, "pay": _f8, "tier": 4.0}}
	BOARD_SRC = {"ledger": "The Ledger", "town": "The town", "market": "The market", "inq": "The Inquisition"}
	BD_FILTER = {"today": ["ledger", "inq"], "week": ["market", "vil"], "open": ["town"]}
	APPR_BTY_K = 0.25
	APPR_BTY_PAY = 0.75
	APPR_BTY_LOY = 2.0
	DAWN = null
	DAWN_SYS = J.data("game_board", "DAWN_SYS")
	DAWN_GO = J.data("game_board", "DAWN_GO")
	DAWN_FROM = 5.0
	var _f9 = func():
		var _t10 = (L_GamePhasesTown.townOpen() if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 5.0) if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else _t10)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "board", "t": "The Board", "m": "Every contract now sits on one Board in the side panel: the Ledger's daily orders, the town's bounties, the market's commissions, each village's favor and, before a siege, the Inquisition's. The filters show today's, this week's and the open ones.", "when": _f9})
	var _f11 = func():
		var _t12 = ((J.length_(dawnList()) > 1.0) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), DAWN_FROM) if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else _t12)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "dawn", "t": "The dawn page", "m": "Each dawn's reports are gathered on one page: what happened, what is due, and three watches you can plan. Settings can make it a button or turn it off.", "when": _f11})
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["board"] = ["sys", "board"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "board", ["sys", "board"])
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["dawn"] = ["sys", "dawn"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "dawn", ["sys", "dawn"])

static func bdSrcName(s = null):
	var _t3 = null
	if J.mc_startsWith(s, "vil:"):
		var _t4 = J.gi(L_GameVillages.VILLAGES, J.mc_slice(s, 4.0))
		var _t5 = J.g((_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else {}), "name")
		_t3 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else "A village")
	else:
		_t3 = (J.gi(BOARD_SRC, s) if J.t(J.gi(BOARD_SRC, s)) else s)
	return _t3

static func bdSt():
	if (not J.t((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))) or (not J.eq(J.typeof_((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))), "object"))):
		if L_GameData.S is Dictionary: L_GameData.S["board"] = {}
		else: J.sk(L_GameData.S, "board", {})
		pass
	return (L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))

static func bdWeekEnd(d = null):
	return (J.n(J.add(L_GameBrew.weekOf(((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")) if (d == null) else d)), 1.0)) * 7.0)

static func inqPost():
	if (((not (INQ_ON is Array or INQ_ON is Dictionary or (INQ_ON and INQ_ON == INQ_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) or not J.t(J.fcall(L_GamePhasesTown.siegeOpen, []))) or J.t(L_GameSiege2.purgeDue())):
		return null
		pass
	var g = L_GamePhasesTown.sg()
	var t = L_GameSiege2.siegeTier()
	var B = bdSt()
	if ((J.t((B.get("inq") if B is Dictionary else J.g(B, "inq"))) and J.t(J.length_((B.get("inq") if B is Dictionary else J.g(B, "inq"))))) and J.eq(J.g(J.gi((B.get("inq") if B is Dictionary else J.g(B, "inq")), 0.0), "due"), (g.get("next") if g is Dictionary else J.g(g, "next")))):
		return null
		pass
	var pool = ["hold", "road", "none"]
	var burn = (L_GameSiege2.siegeBurnPick(t) if J.ge(t, J.g((INQ.get("stone") if INQ is Dictionary else J.g(INQ, "stone")), "tier")) else null)
	if (burn is Array or burn is Dictionary or (burn and burn == burn)):
		J.mc_push(pool, "stone")
		pass
	var out = []
	var i = 0.0
	while (((float(out.size()) if out is Array else J.length_(out)) < (2.0 if J.ge(t, 3.0) else 1.0)) and J.t((float(pool.size()) if pool is Array else J.length_(pool)))):
		var _t1 = J.n(i)
		i = _t1 + 1.0
		var k = J.gi(J.mc_splice(pool, J.mod(L_GameRivalTrials.dayHash((g.get("next") if g is Dictionary else J.g(g, "next")), t, _t1, 17.0), (float(pool.size()) if pool is Array else J.length_(pool))), 1.0), 0.0)
		var c = {"k": k, "due": (g.get("next") if g is Dictionary else J.g(g, "next"))}
		if (k is String and k == "stone"):
			if c is Dictionary: c["b"] = burn
			else: J.sk(c, "b", burn)
			pass
		J.mc_push(out, c)
		pass
	if B is Dictionary: B["inq"] = out
	else: J.sk(B, "inq", out)
	L_GamePlayer.tally("inqPosted", (float(out.size()) if out is Array else J.length_(out)))
	var _f2 = func(c_1 = null):
		return J.g(J.gi(INQ, (c_1.get("k") if c_1 is Dictionary else J.g(c_1, "k"))), "name")
	L_GamePlayer.notify((((("The Inquisition posts " + ("two contracts" if ((float(out.size()) if out is Array else J.length_(out)) > 1.0) else "a contract")) + " for tomorrow night: ") + J.mc_join(J.mc_map(out, _f2), ", ")) + ". They are on the Board."), "info")

static func inqHp(r = null):
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))):
		var f = J.div(J.m_max_v([0.0, J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hp")]), J.m_max_v([1.0, L_GamePlayer.pMax()]))
		if (((r.get("hpLow") if r is Dictionary else J.g(r, "hpLow")) == null) or J.lt(f, (r.get("hpLow") if r is Dictionary else J.g(r, "hpLow")))):
			if r is Dictionary: r["hpLow"] = J.div(J.m_round((J.n(f) * 1000.0)), 1000.0)
			else: J.sk(r, "hpLow", J.div(J.m_round((J.n(f) * 1000.0)), 1000.0))
			pass
		pass

static func inqMet(c = null, r = null):
	var _f1 = func(m = null):
		return (J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) if J.t((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))) else (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))))
	return (J.ge((1.0 if ((r.get("hpLow") if r is Dictionary else J.g(r, "hpLow")) == null) else (r.get("hpLow") if r is Dictionary else J.g(r, "hpLow"))), INQ_HP) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "hold") else (J.eq((r.get("road") if r is Dictionary else J.g(r, "road")), "north") if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "road") else ((not J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "none") else ((not J.eq((r.get("burnt") if r is Dictionary else J.g(r, "burnt")), (c.get("b") if c is Dictionary else J.g(c, "b")))) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "stone") else false))))

static func inqCheck(r = null, won = null):
	var B = (L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))
	var L_ = ((B.get("inq") if B is Dictionary else J.g(B, "inq")) if (B is Array or B is Dictionary or (B and B == B)) else B)
	if (not (L_ is Array or L_ is Dictionary or (L_ and L_ == L_)) or not J.t((float(L_.size()) if L_ is Array else J.length_(L_)))):
		return []
		pass
	J.del(B, "inq")
	var out = []
	if ((won is Array or won is Dictionary or (won and won == won)) and (r is Array or r is Dictionary or (r and r == r))):
		for c in J.iter(L_):
			if (not J.t(J.gi(INQ, (c.get("k") if c is Dictionary else J.g(c, "k")))) or not J.t(inqMet(c, r))):
				L_GamePlayer.tally("inqMissed")
				continue
				pass
			L_GamePlayer.tally("inqDone")
			var m = ""
			if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "hold"):
				L_GameDread.dread((-J.n(INQ_DREAD)))
				m = "the town calms"
				pass
			else:
				if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "road"):
					var _t1 = (J.g((r.get("siegePay") if r is Dictionary else J.g(r, "siegePay")), "g") if J.t((r.get("siegePay") if r is Dictionary else J.g(r, "siegePay"))) else (r.get("siegePay") if r is Dictionary else J.g(r, "siegePay")))
					var g = J.m_round((J.n((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else L_GamePhasesTown.siegeGoldPay())) * J.n(INQ_ROAD)))
					var _o2 = L_GameData.S
					var _t3 = J.add(J.g(_o2, "gold"), g)
					J.sk_acc(_o2, "gold", _t3)
					m = (("+" + J.s(g)) + " gold")
					pass
				else:
					if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "none"):
						if L_GameData.S is Dictionary: L_GameData.S["stash"] = ((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")) if J.t((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash"))) else {})
						else: J.sk(L_GameData.S, "stash", ((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")) if J.t((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash"))) else {}))
						J.si((L_GameData.S.get("stash") if L_GameData.S is Dictionary else J.g(L_GameData.S, "stash")), INQ_BANNER, J.m_min_v([L_GameBrew.BREW_STASH, J.add(L_GameBrew.stashN(INQ_BANNER), 1.0)]))
						m = ("a " + J.s(J.g(J.gi(L_GameBrew.BREWS, INQ_BANNER), "name")))
						pass
					else:
						if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "stone"):
							if B is Dictionary: B["wk"] = 1.0
							else: J.sk(B, "wk", 1.0)
							m = (("the next siege work costs " + J.s(J.m_round(((1.0 - J.n(INQ_WORK)) * 100.0)))) + "% less")
							pass
			J.mc_push(out, J.g(J.gi(INQ, (c.get("k") if c is Dictionary else J.g(c, "k"))), "name"))
			if J.t((r.get("events") if r is Dictionary else J.g(r, "events"))):
				J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((("The Inquisition's contract is met (" + J.s(J.g(J.gi(INQ, (c.get("k") if c is Dictionary else J.g(c, "k"))), "name"))) + "): ") + J.s(m)) + "."), "c": "ok"})
				pass
			pass
		pass
	return out

static func inqWorkK():
	return (INQ_WORK if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")))) and J.t(J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "wk"))) else 1.0)

static func bdBonus(src = null):
	var O = ((L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	return (not not ((((O is Array or O is Dictionary or (O and O == O)) and J.eq((O.get("day") if O is Dictionary else J.g(O, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) and J.call_static("Array", "isArray", [(O.get("bonus") if O is Dictionary else J.g(O, "bonus"))])) and J.mc_includes((O.get("bonus") if O is Dictionary else J.g(O, "bonus")), src)))

static func bdBonusPay(src = null, x = null):
	if not J.t(bdBonus(src)):
		return ""
		pass
	var O = (L_GameData.S.get("orders") if L_GameData.S is Dictionary else J.g(L_GameData.S, "orders"))
	var _f1 = func(s = null):
		return (not J.eq(s, src))
	if O is Dictionary: O["bonus"] = J.mc_filter((O.get("bonus") if O is Dictionary else J.g(O, "bonus")), _f1)
	else: J.sk(O, "bonus", J.mc_filter((O.get("bonus") if O is Dictionary else J.g(O, "bonus")), _f1))
	if not J.t(J.length_((O.get("bonus") if O is Dictionary else J.g(O, "bonus")))):
		J.del(O, "bonus")
		pass
	L_GamePlayer.tally("bonuses")
	if (src is String and src == "market"):
		L_GameDread.dread((-J.n(L_GameDread.DREAD_TITHE)))
		L_GamePlayer.notify((("Today's order pays the commission again: the town calms (dread -" + J.s(L_GameDread.DREAD_TITHE)) + ")."), "ok")
		return "dread"
		pass
	var _t2 = J.m_round((J.n((x if (x is Array or x is Dictionary or (x and x == x)) else 0.0)) * 0.5))
	var g = (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else (100.0 * J.n(J.add(L_GamePhasesTown.topGate(), 1.0))))
	var _o3 = L_GameData.S
	var _t4 = J.add(J.g(_o3, "gold"), g)
	J.sk_acc(_o3, "gold", _t4)
	L_GamePlayer.notify((("Today's order pays the bounty again: +" + J.s(g)) + " gold."), "ok")
	return g

static func favThanks(v = null):
	return ("2 grain-salt and a Healing Draught" if (v is String and v == "mill") else ((("2 ore and " + J.s((J.n(L_GameVillages.VIL_FAV_GOLD) * J.n(L_GameRoads.priceK())))) + " gold") if (v is String and v == "grey") else (((("menders heal " + J.s(J.m_round((J.n(L_GameVillages.VIL_BLESS) * 100.0)))) + "% more for ") + J.s(L_GameVillages.VIL_BLESS_DAYS)) + " days")))

static func favPeek(v = null):
	var x = (J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v) if J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))) else (L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))
	var w = L_GameVillages.vilWeek()
	if (((x is Array or x is Dictionary or (x and x == x)) and J.t((x.get("fav") if x is Dictionary else J.g(x, "fav")))) and J.eq(J.g((x.get("fav") if x is Dictionary else J.g(x, "fav")), "w"), w)):
		return (x.get("fav") if x is Dictionary else J.g(x, "fav"))
		pass
	var L_ = J.g(J.gi(L_GameVillages.VILLAGES, v), "favors")
	return {"w": w, "k": J.gi(L_, J.mod(L_GameRivalTrials.dayHash(w, (float(L_.size()) if L_ is Array else J.length_(L_)), (J.mc_indexOf(L_GameVillages.VIL_IDS, v) + 11.0)), (float(L_.size()) if L_ is Array else J.length_(L_)))), "done": 0.0}

static func bdGate(c = null):
	return ((c.get("g") if c is Dictionary else J.g(c, "g")) if ((c.get("g") if c is Dictionary else J.g(c, "g")) != null) else null)

static func boardList():
	if not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)):
		return []
		pass
	var L_ = []
	var town = J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")
	if J.t(L_GameDread.ordersOn()):
		var O = L_GameDread.orders()
		var _f1 = func(o = null, i = null):
			var D_ = J.gi(L_GameDread.ORDERS, (o.get("k") if o is Dictionary else J.g(o, "k")))
			var on = J.eq((O.get("pick") if O is Dictionary else J.g(O, "pick")), i)
			J.mc_push(L_, {"id": ("o" + J.s(i)), "src": "ledger", "k": (o.get("k") if o is Dictionary else J.g(o, "k")), "i": i, "ask": J.mcall(D_, "t", [o]), "n": ((D_.get("n") if D_ is Dictionary else J.g(D_, "n")) if J.t((D_.get("n") if D_ is Dictionary else J.g(D_, "n"))) else 1.0), "got": ((((D_.get("n") if D_ is Dictionary else J.g(D_, "n")) if J.t((D_.get("n") if D_ is Dictionary else J.g(D_, "n"))) else 1.0) if J.t((O.get("done") if O is Dictionary else J.g(O, "done"))) else J.m_min_v([(O.get("n") if O is Dictionary else J.g(O, "n")), ((D_.get("n") if D_ is Dictionary else J.g(D_, "n")) if J.t((D_.get("n") if D_ is Dictionary else J.g(D_, "n"))) else 1.0)])) if (on is Array or on is Dictionary or (on and on == on)) else 0.0), "pay": ((J.s(J.mcall(D_, "pay", [o])) + ("" if (J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "hunt") or J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "plunder")) else ((", " + J.s(L_GamePhasesTown.b100(L_GameData.QUEST_XP))) + "% of a level"))) + (((" (+" + J.s(L_GameDread.DREAD_PLUNDER)) + " dread)") if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "plunder") else "")), "due": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "done": ((O.get("done") if O is Dictionary else J.g(O, "done")) if (on is Array or on is Dictionary or (on and on == on)) else on), "claimed": ((O.get("done") if O is Dictionary else J.g(O, "done")) if (on is Array or on is Dictionary or (on and on == on)) else on), "picked": on, "can": (town if J.t(J.lt((O.get("pick") if O is Dictionary else J.g(O, "pick")), 0.0)) else J.lt((O.get("pick") if O is Dictionary else J.g(O, "pick")), 0.0)), "g": ((o.get("g") if o is Dictionary else J.g(o, "g")) if ((o.get("g") if o is Dictionary else J.g(o, "g")) != null) else null), "red": J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "plunder")})
		J.mc_forEach((O.get("list") if O is Dictionary else J.g(O, "list")), _f1)
		pass
	if J.t(L_GamePhasesTown.townOpen()):
		var _f2 = func(b = null, i_1 = null):
			var got = J.m_min_v([L_GamePhasesTown.bountyGot(b), (b.get("n") if b is Dictionary else J.g(b, "n"))])
			var _t3 = ((not J.t((b.get("claimed") if b is Dictionary else J.g(b, "claimed")))) if J.t(J.ge(got, (b.get("n") if b is Dictionary else J.g(b, "n")))) else J.ge(got, (b.get("n") if b is Dictionary else J.g(b, "n"))))
			J.mc_push(L_, {"id": ("b" + J.s(i_1)), "src": "town", "k": (b.get("id") if b is Dictionary else J.g(b, "id")), "i": i_1, "ask": J.mcall(J.gi(L_GamePhasesTown.BOUNTIES, (b.get("id") if b is Dictionary else J.g(b, "id"))), "t", [(b.get("n") if b is Dictionary else J.g(b, "n"))]), "n": (b.get("n") if b is Dictionary else J.g(b, "n")), "got": got, "pay": (b.get("rw") if b is Dictionary else J.g(b, "rw")), "due": INF, "done": J.ge(got, (b.get("n") if b is Dictionary else J.g(b, "n"))), "claimed": (b.get("claimed") if b is Dictionary else J.g(b, "claimed")), "can": (town if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3), "g": (J.g(L_GameGateRules.dayMod(), "gi") if J.eq((b.get("id") if b is Dictionary else J.g(b, "id")), "cursed") else null), "ap": J.gt((b.get("ap") if b is Dictionary else J.g(b, "ap")), 0.0)})
		J.mc_forEach(L_GamePhasesTown.bounties(), _f2)
		var C = L_GameBrew.commissions()
		var _f4 = func(c = null, i_2 = null):
			var _f5 = func(a = null, k = null):
				return J.add(a, J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k))
			var got_1 = (J.m_min_v([(c.get("n") if c is Dictionary else J.g(c, "n")), J.mc_reduce(L_GameBrew.trosOf((c.get("role") if c is Dictionary else J.g(c, "role")), (c.get("g") if c is Dictionary else J.g(c, "g"))), _f5, 0.0)]) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "tro") else (1.0 if J.t(L_GameBrew.commCan(i_2)) else 0.0))
			J.mc_push(L_, {"id": ("c" + J.s(i_2)), "src": "market", "k": (c.get("k") if c is Dictionary else J.g(c, "k")), "i": i_2, "ask": L_GameBrew.commTxt(c), "n": ((c.get("n") if c is Dictionary else J.g(c, "n")) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "tro") else 1.0), "got": (((c.get("n") if c is Dictionary else J.g(c, "n")) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "tro") else 1.0) if J.t((c.get("done") if c is Dictionary else J.g(c, "done"))) else got_1), "pay": L_GameBrew.commPay(c), "due": bdWeekEnd(), "done": (not not J.t((c.get("done") if c is Dictionary else J.g(c, "done")))), "claimed": (not not J.t((c.get("done") if c is Dictionary else J.g(c, "done")))), "can": (L_GameBrew.commCan(i_2) if J.t((not J.t((c.get("done") if c is Dictionary else J.g(c, "done"))))) else (not J.t((c.get("done") if c is Dictionary else J.g(c, "done"))))), "g": ((c.get("g") if c is Dictionary else J.g(c, "g")) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "tro") else null)})
		J.mc_forEach(C, _f4)
		pass
	if ((L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON)) and (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON))):
		for v in J.iter(L_GameVillages.VIL_IDS):
			if J.t(L_GameVillages.vilShut(v)):
				continue
				pass
			var f = favPeek(v)
			J.mc_push(L_, {"id": ("v" + J.s(v)), "src": ("vil:" + J.s(v)), "k": (f.get("k") if f is Dictionary else J.g(f, "k")), "ask": J.gi(L_GameVillages.FAVOR_TEXT, (f.get("k") if f is Dictionary else J.g(f, "k"))), "n": 1.0, "got": (1.0 if J.t((f.get("done") if f is Dictionary else J.g(f, "done"))) else 0.0), "pay": ((((("+" + J.s(L_GameVillages.VIL_FAV)) + " standing with ") + J.s(J.g(J.gi(L_GameVillages.VILLAGES, v), "name"))) + ", ") + J.s(favThanks(v))), "due": ((J.n(J.add(L_GameVillages.vilWeek(), 1.0)) * 7.0) + 1.0), "done": (not not J.t((f.get("done") if f is Dictionary else J.g(f, "done")))), "claimed": (not not J.t((f.get("done") if f is Dictionary else J.g(f, "done")))), "can": false, "g": null})
			pass
		pass
	var B = (L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))
	if ((B is Array or B is Dictionary or (B and B == B)) and J.t((B.get("inq") if B is Dictionary else J.g(B, "inq")))):
		var _f6 = func(c_1 = null, i_3 = null):
			if J.t(J.gi(INQ, (c_1.get("k") if c_1 is Dictionary else J.g(c_1, "k")))):
				J.mc_push(L_, {"id": ("q" + J.s(i_3)), "src": "inq", "k": (c_1.get("k") if c_1 is Dictionary else J.g(c_1, "k")), "i": i_3, "ask": J.mcall(J.gi(INQ, (c_1.get("k") if c_1 is Dictionary else J.g(c_1, "k"))), "t", [c_1]), "n": 1.0, "got": 0.0, "pay": J.mcall(J.gi(INQ, (c_1.get("k") if c_1 is Dictionary else J.g(c_1, "k"))), "pay", [c_1]), "due": (c_1.get("due") if c_1 is Dictionary else J.g(c_1, "due")), "done": false, "claimed": false, "can": false, "g": null, "night": 1.0})
				pass
		J.mc_forEach((B.get("inq") if B is Dictionary else J.g(B, "inq")), _f6)
		pass
	var _f7 = func(c_2 = null):
		return ((not J.t((c_2.get("claimed") if c_2 is Dictionary else J.g(c_2, "claimed")))) if J.t(J.eq((c_2.get("src") if c_2 is Dictionary else J.g(c_2, "src")), "town")) else J.eq((c_2.get("src") if c_2 is Dictionary else J.g(c_2, "src")), "town"))
	var tb = J.mc_find(L_, _f7)
	var _f8 = func(c_3 = null):
		return ((not J.t((c_3.get("claimed") if c_3 is Dictionary else J.g(c_3, "claimed")))) if J.t(J.eq((c_3.get("src") if c_3 is Dictionary else J.g(c_3, "src")), "market")) else J.eq((c_3.get("src") if c_3 is Dictionary else J.g(c_3, "src")), "market"))
	var mb = J.mc_find(L_, _f8)
	if ((tb is Array or tb is Dictionary or (tb and tb == tb)) and J.t(bdBonus("town"))):
		if tb is Dictionary: tb["bonus"] = 1.0
		else: J.sk(tb, "bonus", 1.0)
		pass
	if ((mb is Array or mb is Dictionary or (mb and mb == mb)) and J.t(bdBonus("market"))):
		if mb is Dictionary: mb["bonus"] = 1.0
		else: J.sk(mb, "bonus", 1.0)
		pass
	var by = {}
	var _f9 = func(c_4 = null):
		if ((((c_4.get("g") if c_4 is Dictionary else J.g(c_4, "g")) != null) and J.ge((c_4.get("g") if c_4 is Dictionary else J.g(c_4, "g")), 0.0)) and not J.t((c_4.get("claimed") if c_4 is Dictionary else J.g(c_4, "claimed")))):
			var _t10 = (J.gi(by, (c_4.get("g") if c_4 is Dictionary else J.g(c_4, "g"))) if J.t(J.gi(by, (c_4.get("g") if c_4 is Dictionary else J.g(c_4, "g")))) else [])
			J.si(by, (c_4.get("g") if c_4 is Dictionary else J.g(c_4, "g")), _t10)
			J.mc_push(_t10, c_4)
			pass
	J.mc_forEach(L_, _f9)
	for g in J.keys(by):
		var _f11 = func(c_5 = null):
			return (c_5.get("src") if c_5 is Dictionary else J.g(c_5, "src"))
		if ((J.length_(J.gi(by, g)) > 1.0) and J.gt(J.g(J.new_obj("Set", [J.mc_map(J.gi(by, g), _f11)]), "size"), 1.0)):
			var _f12 = func(c_6 = null):
				var _t13 = J.n(g)
				if c_6 is Dictionary: c_6["link"] = _t13
				else: J.sk(c_6, "link", _t13)
				return _t13
			J.mc_forEach(J.gi(by, g), _f12)
			pass
		pass
	return L_

static func bdIn(c = null, f = null):
	var _f1 = func(s = null):
		return (J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), s) if J.t(J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), s)) else J.mc_startsWith((c.get("src") if c is Dictionary else J.g(c, "src")), (J.s(s) + ":")))
	return (((not (f is Array or f is Dictionary or (f and f == f))) if J.t((not (f is Array or f is Dictionary or (f and f == f)))) else (f is String and f == "all")) if J.t(((not (f is Array or f is Dictionary or (f and f == f))) if J.t((not (f is Array or f is Dictionary or (f and f == f)))) else (f is String and f == "all"))) else J.mc_some((J.gi(BD_FILTER, f) if J.t(J.gi(BD_FILTER, f)) else []), _f1))

static func bdOpen(c = null):
	return ((not J.t((c.get("done") if c is Dictionary else J.g(c, "done")))) if J.t((not J.t((c.get("claimed") if c is Dictionary else J.g(c, "claimed"))))) else (not J.t((c.get("claimed") if c is Dictionary else J.g(c, "claimed")))))

static func apprBounty(a = null, t = null):
	var _t1 = (J.g((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")), "list") if J.t((L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty"))) else (L_GameData.S.get("bounty") if L_GameData.S is Dictionary else J.g(L_GameData.S, "bounty")))
	var _f2 = func(x = null):
		return ((not J.t((x.get("claimed") if x is Dictionary else J.g(x, "claimed")))) if J.t(J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), (t.get("id") if t is Dictionary else J.g(t, "id")))) else J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), (t.get("id") if t is Dictionary else J.g(t, "id"))))
	var b = J.mc_find((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else []), _f2)
	if (not (b is Array or b is Dictionary or (b and b == b)) or J.t(L_GamePhasesTown.bountyDone(b))):
		if a is Dictionary: a["task"] = null
		else: J.sk(a, "task", null)
		return "finds the bounty done and waits for a new task."
		pass
	var di = J.gi(J.mc_slice(L_GameAppr.apprFarmGates(), (-1.0)), 0.0)
	if (di == null):
		if a is Dictionary: a["task"] = null
		else: J.sk(a, "task", null)
		return "has no gate to work the bounty in."
		pass
	if J.ge(J.m_random(), L_GameAppr.apprOdds(a, {"k": "farm", "di": di})):
		var lost = L_GameAppr.apprLosses(a, di)
		L_GameAppr.apprLoy(a, (-J.n(L_GameAppr.APPR_FAIL)))
		return (("was beaten back working the bounty" + (((": " + J.mc_join(lost, ", ")) + " fell") if J.t((float(lost.size()) if lost is Array else J.length_(lost))) else "")) + ".")
		pass
	var n = J.m_max_v([1.0, J.m_round((J.n((b.get("n") if b is Dictionary else J.g(b, "n"))) * J.n(APPR_BTY_K)))])
	if b is Dictionary: b["ap"] = J.add(J.bor((b.get("ap") if b is Dictionary else J.g(b, "ap")), 0.0), n)
	else: J.sk(b, "ap", J.add(J.bor((b.get("ap") if b is Dictionary else J.g(b, "ap")), 0.0), n))
	if b is Dictionary: b["apn"] = (a.get("n") if a is Dictionary else J.g(a, "n"))
	else: J.sk(b, "apn", (a.get("n") if a is Dictionary else J.g(a, "n")))
	L_GameAppr.apprXp(a, (8.0 + (4.0 * J.n(di))))
	L_GamePlayer.tally("apprBounty")
	return (((("worked the bounty \"" + J.s(J.mcall(J.gi(L_GamePhasesTown.BOUNTIES, (b.get("id") if b is Dictionary else J.g(b, "id"))), "t", [(b.get("n") if b is Dictionary else J.g(b, "n"))]))) + "\" (+") + J.s(n)) + ").")

static func apprBountyPaid(b = null, out = null):
	if not J.gt((b.get("ap") if b is Dictionary else J.g(b, "ap")), 0.0):
		return null
		pass
	var k = APPR_BTY_PAY
	if J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g")):
		var cut = (J.n(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g")) - J.m_round((J.n(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g")) * J.n(k))))
		var _o1 = L_GameData.S
		var _t2 = (J.n(J.g(_o1, "gold")) - J.n(cut))
		J.sk_acc(_o1, "gold", _t2)
		pass
	if J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "dust")):
		var cut_1 = (J.n(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "dust")) - J.m_round((J.n(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "dust")) * J.n(k))))
		if L_GameData.S is Dictionary: L_GameData.S["dust"] = J.m_max_v([0.0, (J.n(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)) - J.n(cut_1))])
		else: J.sk(L_GameData.S, "dust", J.m_max_v([0.0, (J.n(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0)) - J.n(cut_1))]))
		pass
	var _f3 = func(x = null):
		return J.eq((x.get("n") if x is Dictionary else J.g(x, "n")), (b.get("apn") if b is Dictionary else J.g(b, "apn")))
	var a = J.mc_find(L_GameAppr.apprL(), _f3)
	if (a is Array or a is Dictionary or (a and a == a)):
		L_GameAppr.apprLoy(a, APPR_BTY_LOY)
		pass
	J.mc_push(out, (((("(" + J.s(J.m_round((J.n(k) * 100.0)))) + "%: ") + J.s(((b.get("apn") if b is Dictionary else J.g(b, "apn")) if J.t((b.get("apn") if b is Dictionary else J.g(b, "apn"))) else "an apprentice"))) + " worked it)"))

static func dawnSys(k = null):
	if (DAWN is Array or DAWN is Dictionary or (DAWN and DAWN == DAWN)):
		if DAWN is Dictionary: DAWN["sys"] = k
		else: J.sk(DAWN, "sys", k)
		pass

static func dawnStart():
	DAWN = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "sys": "day", "list": []}

static func dawnEnd():
	var D_ = DAWN
	DAWN = null
	if not (D_ is Array or D_ is Dictionary or (D_ and D_ == D_)):
		return null
		pass
	var B = bdSt()
	if B is Dictionary: B["dl"] = {"d": (D_.get("day") if D_ is Dictionary else J.g(D_, "day")), "l": J.mc_slice((D_.get("list") if D_ is Dictionary else J.g(D_, "list")), 0.0, 40.0)}
	else: J.sk(B, "dl", {"d": (D_.get("day") if D_ is Dictionary else J.g(D_, "day")), "l": J.mc_slice((D_.get("list") if D_ is Dictionary else J.g(D_, "list")), 0.0, 40.0)})
	if not J.t(J.length_(J.g((B.get("dl") if B is Dictionary else J.g(B, "dl")), "l"))):
		J.del(B, "dl")
		pass

static func dawnList():
	return (J.g(J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "dl"), "l") if ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")))) and J.t(J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "dl"))) and J.eq(J.g(J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "dl"), "d"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) else [])

static func dawnMode():
	return ((L_Scenes.VIEW.get("dawn") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "dawn")) if (J.eq((L_Scenes.VIEW.get("dawn") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "dawn")), "btn") or J.eq((L_Scenes.VIEW.get("dawn") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "dawn")), "off")) else "open")

static func dawnDue():
	var _t1 = (J.eq(dawnMode(), "open") if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), DAWN_FROM) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = ((not (J.t((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board"))) and J.eq(J.g((L_GameData.S.get("board") if L_GameData.S is Dictionary else J.g(L_GameData.S, "board")), "seen"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return ((not J.t((L_UiIcons.ui.get("title") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "title")))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)

static func dawnSeen():
	if not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)):
		return null
		pass
	var _o1 = bdSt()
	var _t2 = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	if _o1 is Dictionary: _o1["seen"] = _t2
	else: J.sk(_o1, "seen", _t2)

static func planOpts():
	var out = [{"k": "", "t": "Nothing planned"}]
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, L_GameData.GATE_N)):
			break
		if (J.t(J.gi(L_GameData.DUNGEONS, i)) and not J.t(L_GameAbbey.gateLocked(i))):
			J.mc_push(out, {"k": ("g:" + J.s(i)), "t": J.g(J.gi(L_GameData.DUNGEONS, i), "name")})
			pass
		pass
	if J.t(L_GamePhasesTown.towerOpen()):
		J.mc_push(out, {"k": "tower", "t": "The Hell Tower"})
		pass
	if J.t(L_GamePhasesTown.townOpen()):
		J.mc_push(out, {"k": "board", "t": "Town: the Board"})
		pass
	if J.t(L_GamePhasesTown.bl("library")):
		J.mc_push(out, {"k": "study", "t": "Study at the Library"})
		pass
	if (J.eq(J.typeof_(J.fv(L_GamePit.pitOpen)), "function") and J.t(L_GamePit.pitOpen())):
		J.mc_push(out, {"k": "pit", "t": "A bout in the Bone Pit"})
		pass
	if (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON)):
		J.mc_push(out, {"k": "map", "t": "Walk the valley"})
		pass
	if J.t(L_GamePhasesTown.siegeWarned()):
		J.mc_push(out, {"k": "hold", "t": "Hold a watch for the siege"})
		pass
	return out

static func planSet(i = null, k = null):
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or not (J.ge(i, 0.0) and J.lt(i, 3.0))):
		return false
		pass
	var _f1 = func(o = null):
		return J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), k)
	if ((k is Array or k is Dictionary or (k and k == k)) and not J.mc_some(planOpts(), _f1)):
		return false
		pass
	var P_ = (L_GameData.S.get("plan") if L_GameData.S is Dictionary else J.g(L_GameData.S, "plan"))
	if (not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) or (not J.eq((P_.get("day") if P_ is Dictionary else J.g(P_, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		var _t2 = {"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "w": ["", "", ""]}
		if L_GameData.S is Dictionary: L_GameData.S["plan"] = _t2
		else: J.sk(L_GameData.S, "plan", _t2)
		P_ = _t2
		pass
	J.si((P_.get("w") if P_ is Dictionary else J.g(P_, "w")), i, (k if (k is Array or k is Dictionary or (k and k == k)) else ""))
	if not J.mc_some((P_.get("w") if P_ is Dictionary else J.g(P_, "w")), J.builtin("Boolean")):
		J.del(L_GameData.S, "plan")
		pass
	return true

static func planNext():
	var P_ = ((L_GameData.S.get("plan") if L_GameData.S is Dictionary else J.g(L_GameData.S, "plan")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	if (not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) or (not J.eq((P_.get("day") if P_ is Dictionary else J.g(P_, "day")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		return null
		pass
	var used = (J.n(L_GameData.WATCHES) - J.n((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches"))))
	var _t1 = J.mc_find(J.mc_slice((P_.get("w") if P_ is Dictionary else J.g(P_, "w")), used), J.builtin("Boolean"))
	var k = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else null)
	var _f2 = func(o = null):
		return J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), k)
	var _t4 = null
	if (k is Array or k is Dictionary or (k and k == k)):
		var _f5 = func(o_1 = null):
			return J.eq((o_1.get("k") if o_1 is Dictionary else J.g(o_1, "k")), k)
		var _t6 = J.mc_find(planOpts(), _f5)
		_t4 = J.g((_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else {"t": k}), "t")
	else:
		_t4 = null
	return _t4

static func weekCells():
	var out = []
	var _t1 = (J.eq(J.typeof_(J.fv(L_GamePit.pitOpen)), "function") if J.t((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))) else (L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")))
	var _t2 = (L_GamePit.pitOpen() if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var tw = (J.ge(J.bor(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "rank"), 0.0), L_GamePit.PIT_TOUR_RANK) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var g = (L_GamePhasesTown.sg() if J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])) else null)
	var d = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	var _first3 = true
	while true:
		if not _first3:
			d = J.n(d) + 1.0
			pass
		_first3 = false
		if not (J.lt(d, J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0))):
			break
		var ic = []
		if (((g is Array or g is Dictionary or (g and g == g)) and J.gt((g.get("next") if g is Dictionary else J.g(g, "next")), 0.0)) and J.eq(d, (g.get("next") if g is Dictionary else J.g(g, "next")))):
			J.mc_push(ic, ("siege" if (J.t(L_GamePhasesTown.siegeWarned()) or J.ge((g.get("warned") if g is Dictionary else J.g(g, "warned")), ((J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - 1.0) - J.n(L_GameTown2.bellAhead())))) else ("siege~" if J.gt(L_GamePlayer.T_("sieges"), 0.0) else "")))
			pass
		if (J.t(L_GameRivalTrials.rivalWarned()) and J.eq(J.g(L_GameRivalTrials.rv(), "next"), d)):
			J.mc_push(ic, "rival")
			pass
		if (J.ge(d, L_GameBrew.BM_DAY) and J.eq(J.mod(d, L_GameBrew.BM_DAY), 0.0)):
			J.mc_push(ic, "bm")
			pass
		if (((tw is Array or tw is Dictionary or (tw and tw == tw)) and J.ge((J.mod((J.n(d) - 1.0), 25.0) + 1.0), L_GamePit.PIT_TOUR_DAY)) and J.lt((J.mod((J.n(d) - 1.0), 25.0) + 1.0), J.add(L_GamePit.PIT_TOUR_DAY, 3.0))):
			J.mc_push(ic, "tour")
			pass
		if ((L_GameWx.WX_ON is Array or L_GameWx.WX_ON is Dictionary or (L_GameWx.WX_ON and L_GameWx.WX_ON == L_GameWx.WX_ON)) and J.eq(L_GameWx.seasonDay(d), L_GameWx.FEST_DAY)):
			J.mc_push(ic, "fest")
			pass
		if (J.gt(d, 1.0) and J.eq(J.mod((J.n(d) - 1.0), 7.0), 0.0)):
			J.mc_push(ic, "trial")
			pass
		var _f4 = func(c = null):
			var _t5 = (J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "market") if J.t(J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "market")) else J.mc_startsWith((c.get("src") if c is Dictionary else J.g(c, "src")), "vil:"))
			return (bdOpen(c) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
		if (J.eq(d, bdWeekEnd()) and J.mc_some(boardList(), _f4)):
			J.mc_push(ic, "lapse")
			pass
		if ((J.t(L_GameCrypt.cryptOpen()) and J.t((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")))) and ((J.ge(L_GamePhasesTown.bl("bell"), 2.0) and J.eq(d, J.m_max_v([(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "next")]))) or ((J.t(L_GameWx.wxK("crypt", "seen")) and J.eq(d, (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) and J.le(J.g((L_GameData.S.get("crypt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "crypt")), "next"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))))):
			J.mc_push(ic, "crypt")
			pass
		J.mc_push(out, {"d": d, "s": (J.g(L_GameWx.seasonOf(d), "id") if (L_GameWx.WX_ON is Array or L_GameWx.WX_ON is Dictionary or (L_GameWx.WX_ON and L_GameWx.WX_ON == L_GameWx.WX_ON)) else ""), "ic": J.mc_filter(ic, J.builtin("Boolean")), "wx": (L_GameWx.wxOf(d) if (J.eq(d, J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)) and J.t(L_GameWx.wxSeen())) else null)})
		pass
	return out

static func boardFix(g = null):
	var B = (g.get("board") if g is Dictionary else J.g(g, "board"))
	if (not (B is Array or B is Dictionary or (B and B == B)) or (not J.eq(J.typeof_(B), "object"))):
		J.del(g, "board")
		pass
	else:
		var o = {}
		if J.call_static("Array", "isArray", [(B.get("inq") if B is Dictionary else J.g(B, "inq"))]):
			var _f1 = func(c = null):
				var _t2 = (J.is_finite_((c.get("due") if c is Dictionary else J.g(c, "due"))) if J.t((J.gi(INQ, (c.get("k") if c is Dictionary else J.g(c, "k"))) if (c is Array or c is Dictionary or (c and c == c)) else c)) else (J.gi(INQ, (c.get("k") if c is Dictionary else J.g(c, "k"))) if (c is Array or c is Dictionary or (c and c == c)) else c))
				return (J.ge((c.get("due") if c is Dictionary else J.g(c, "due")), (g.get("day") if g is Dictionary else J.g(g, "day"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
			var _f3 = func(c_1 = null):
				var x = {"k": (c_1.get("k") if c_1 is Dictionary else J.g(c_1, "k")), "due": J.m_floor((c_1.get("due") if c_1 is Dictionary else J.g(c_1, "due")))}
				if (J.eq((c_1.get("k") if c_1 is Dictionary else J.g(c_1, "k")), "stone") and J.t(J.gi(L_GamePhasesTown.BUILD, (c_1.get("b") if c_1 is Dictionary else J.g(c_1, "b"))))):
					if x is Dictionary: x["b"] = (c_1.get("b") if c_1 is Dictionary else J.g(c_1, "b"))
					else: J.sk(x, "b", (c_1.get("b") if c_1 is Dictionary else J.g(c_1, "b")))
					pass
				return x
			var _f4 = func(c_2 = null):
				return ((not J.eq((c_2.get("k") if c_2 is Dictionary else J.g(c_2, "k")), "stone")) if J.t((not J.eq((c_2.get("k") if c_2 is Dictionary else J.g(c_2, "k")), "stone"))) else (c_2.get("b") if c_2 is Dictionary else J.g(c_2, "b")))
			var L_ = J.mc_filter(J.mc_map(J.mc_slice(J.mc_filter((B.get("inq") if B is Dictionary else J.g(B, "inq")), _f1), 0.0, 2.0), _f3), _f4)
			if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
				if o is Dictionary: o["inq"] = L_
				else: J.sk(o, "inq", L_)
				pass
			pass
		if J.t((B.get("wk") if B is Dictionary else J.g(B, "wk"))):
			if o is Dictionary: o["wk"] = 1.0
			else: J.sk(o, "wk", 1.0)
			pass
		if (J.is_finite_((B.get("seen") if B is Dictionary else J.g(B, "seen"))) and J.gt((B.get("seen") if B is Dictionary else J.g(B, "seen")), 0.0)):
			if o is Dictionary: o["seen"] = J.m_floor((B.get("seen") if B is Dictionary else J.g(B, "seen")))
			else: J.sk(o, "seen", J.m_floor((B.get("seen") if B is Dictionary else J.g(B, "seen"))))
			pass
		if (((J.t((B.get("dl") if B is Dictionary else J.g(B, "dl"))) and J.eq(J.typeof_((B.get("dl") if B is Dictionary else J.g(B, "dl"))), "object")) and J.is_finite_(J.g((B.get("dl") if B is Dictionary else J.g(B, "dl")), "d"))) and J.call_static("Array", "isArray", [J.g((B.get("dl") if B is Dictionary else J.g(B, "dl")), "l")])):
			var _f5 = func(x_1 = null):
				return (J.eq(J.typeof_((x_1.get("m") if x_1 is Dictionary else J.g(x_1, "m"))), "string") if (x_1 is Array or x_1 is Dictionary or (x_1 and x_1 == x_1)) else x_1)
			var _f6 = func(x_2 = null):
				return {"s": ((x_2.get("s") if x_2 is Dictionary else J.g(x_2, "s")) if J.t(J.gi(DAWN_SYS, (x_2.get("s") if x_2 is Dictionary else J.g(x_2, "s")))) else "day"), "m": J.mc_replace((x_2.get("m") if x_2 is Dictionary else J.g(x_2, "m")), J.re("[<>]", "g"), ""), "c": ((x_2.get("c") if x_2 is Dictionary else J.g(x_2, "c")) if J.mc_test(_RE0, (x_2.get("c") if x_2 is Dictionary else J.g(x_2, "c"))) else "info")}
			var l = J.mc_map(J.mc_slice(J.mc_filter(J.g((B.get("dl") if B is Dictionary else J.g(B, "dl")), "l"), _f5), 0.0, 40.0), _f6)
			if J.t((float(l.size()) if l is Array else J.length_(l))):
				if o is Dictionary: o["dl"] = {"d": J.m_floor(J.g((B.get("dl") if B is Dictionary else J.g(B, "dl")), "d")), "l": l}
				else: J.sk(o, "dl", {"d": J.m_floor(J.g((B.get("dl") if B is Dictionary else J.g(B, "dl")), "d")), "l": l})
				pass
			pass
		if J.t(J.length_(J.call_static("Object", "keys", [o]))):
			if g is Dictionary: g["board"] = L_GameNemesis.keepOrder(B, o)
			else: J.sk(g, "board", L_GameNemesis.keepOrder(B, o))
			pass
		else:
			J.del(g, "board")
			pass
		pass
	var P_ = (g.get("plan") if g is Dictionary else J.g(g, "plan"))
	var _f7 = func(x_3 = null):
		return (((float(x_3.size()) if x_3 is Array else J.length_(x_3)) < 24.0) if J.t(J.eq(J.typeof_(x_3), "string")) else J.eq(J.typeof_(x_3), "string"))
	if (((((((P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) and J.eq(J.typeof_(P_), "object")) and J.eq((P_.get("day") if P_ is Dictionary else J.g(P_, "day")), (g.get("day") if g is Dictionary else J.g(g, "day")))) and J.call_static("Array", "isArray", [(P_.get("w") if P_ is Dictionary else J.g(P_, "w"))])) and J.eq(J.length_((P_.get("w") if P_ is Dictionary else J.g(P_, "w"))), 3.0)) and J.mc_every((P_.get("w") if P_ is Dictionary else J.g(P_, "w")), _f7)) and J.mc_some((P_.get("w") if P_ is Dictionary else J.g(P_, "w")), J.builtin("Boolean"))):
		if g is Dictionary: g["plan"] = {"day": (P_.get("day") if P_ is Dictionary else J.g(P_, "day")), "w": J.mc_slice((P_.get("w") if P_ is Dictionary else J.g(P_, "w")))}
		else: J.sk(g, "plan", {"day": (P_.get("day") if P_ is Dictionary else J.g(P_, "day")), "w": J.mc_slice((P_.get("w") if P_ is Dictionary else J.g(P_, "w")))})
		pass
	else:
		J.del(g, "plan")
		pass

static var _RE0 = J.re("^\\w+$", "")
