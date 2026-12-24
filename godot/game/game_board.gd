# Translated from src/game-board.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameBoard
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameAppr = preload("res://game/game_appr.gd")
const L_GameBrew = preload("res://game/game_brew.gd")
const L_GameCrypt = preload("res://game/game_crypt.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameDread = preload("res://game/game_dread.gd")
const L_GameNemesis = preload("res://game/game_nemesis.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePit = preload("res://game/game_pit.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameRivalTrials = preload("res://game/game_rival_trials.gd")
const L_GameRoads = preload("res://game/game_roads.gd")
const L_GameSiege2 = preload("res://game/game_siege2.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameTown2 = preload("res://game/game_town2.gd")
const L_GameVillages = preload("res://game/game_villages.gd")
const L_GameWx = preload("res://game/game_wx.gd")
const L_Scenes = preload("res://game/scenes.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
@warning_ignore_restore("shadowed_global_identifier")

static var INQ_ON = null
static var INQ_HP = null
static var INQ_DREAD = null
static var INQ_ROAD = null
static var INQ_WORK = null
static var INQ_BANNER = null
static var INQ = null
static var BOARD_SRC = null
static var APPR_BTY_K = null
static var APPR_BTY_PAY = null
static var APPR_BTY_LOY = null
static var DAWN = null
static var DAWN_SYS = null
static var DAWN_GO = null
static var DAWN_FROM = null

static func _top():
	INQ_ON = false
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
	APPR_BTY_K = 0.25
	APPR_BTY_PAY = 0.75
	APPR_BTY_LOY = 2.0
	DAWN = null
	DAWN_SYS = J.data("game_board", "DAWN_SYS")
	DAWN_GO = J.data("game_board", "DAWN_GO")
	DAWN_FROM = 5.0
	var _f9 = func():
		var _t10 = (L_GamePhasesTown.townOpen() if J.t(J.eq(L_GameData.S.get("mode"), "town")) else J.eq(L_GameData.S.get("mode"), "town"))
		return (J.ge(L_GameData.S.get("day"), 5.0) if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else _t10)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "board", "t": "The Board", "m": "Every contract now sits on one Board in the side panel: the Ledger's daily orders, the town's bounties, the market's commissions, each village's favor and, before a siege, the Inquisition's. The filters show today's, this week's and the open ones.", "when": _f9})
	var _f11 = func():
		var _t12 = ((J.length_(dawnList()) > 1.0) if J.t(J.eq(L_GameData.S.get("mode"), "town")) else J.eq(L_GameData.S.get("mode"), "town"))
		return (J.ge(L_GameData.S.get("day"), DAWN_FROM) if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else _t12)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "dawn", "t": "The dawn page", "m": "Each dawn's reports are gathered on one page: what happened, what is due, and three watches you can plan. Options can make it a button or turn it off.", "when": _f11})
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
	if (not J.t(L_GameData.S.get("board")) or (not J.eq(J.typeof_(L_GameData.S.get("board")), "object"))):
		L_GameData.S["board"] = {}
	return L_GameData.S.get("board")

static func bdWeekEnd(d = null):
	return (J.n(J.add(L_GameBrew.weekOf((L_GameData.S.get("day") if (d == null) else d)), 1.0)) * 7.0)

static func inqPost():
	if (((not (INQ_ON is Array or INQ_ON is Dictionary or (INQ_ON and INQ_ON == INQ_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) or not J.t(J.fcall(L_GamePhasesTown.siegeOpen, []))) or J.t(L_GameSiege2.purgeDue())):
		return null
	var g = L_GamePhasesTown.sg()
	var t = L_GameSiege2.siegeTier()
	var B = bdSt()
	if ((J.t((B.get("inq") if B is Dictionary else J.g(B, "inq"))) and J.t(J.length_((B.get("inq") if B is Dictionary else J.g(B, "inq"))))) and J.eq(J.g(J.gi((B.get("inq") if B is Dictionary else J.g(B, "inq")), 0.0), "due"), (g.get("next") if g is Dictionary else J.g(g, "next")))):
		return null
	var pool = ["hold", "road", "none"]
	var burn = (L_GameSiege2.siegeBurnPick(t) if J.ge(t, J.g((INQ.get("stone") if INQ is Dictionary else J.g(INQ, "stone")), "tier")) else null)
	if (burn is Array or burn is Dictionary or (burn and burn == burn)):
		J.mc_push(pool, "stone")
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
		J.mc_push(out, c)
	if B is Dictionary: B["inq"] = out
	else: J.sk(B, "inq", out)
	L_GamePlayer.tally("inqPosted", (float(out.size()) if out is Array else J.length_(out)))
	var _f2 = func(c_1 = null):
		return J.g(J.gi(INQ, (c_1.get("k") if c_1 is Dictionary else J.g(c_1, "k"))), "name")
	L_GamePlayer.notify((((("The Inquisition posts " + ("two contracts" if ((float(out.size()) if out is Array else J.length_(out)) > 1.0) else "a contract")) + " for tomorrow night: ") + J.mc_join(J.mc_map(out, _f2), ", ")) + ". They are on the Board."), "info")

static func inqHp(r = null):
	if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))):
		var f = J.div(J.m_max_v([0.0, J.g(L_GameData.S.get("player"), "hp")]), J.m_max_v([1.0, L_GamePlayer.pMax()]))
		if (((r.get("hpLow") if r is Dictionary else J.g(r, "hpLow")) == null) or J.lt(f, (r.get("hpLow") if r is Dictionary else J.g(r, "hpLow")))):
			if r is Dictionary: r["hpLow"] = J.div(J.m_round((J.n(f) * 1000.0)), 1000.0)
			else: J.sk(r, "hpLow", J.div(J.m_round((J.n(f) * 1000.0)), 1000.0))

static func inqMet(c = null, r = null):
	var _f1 = func(m = null):
		return (J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) if J.t((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))) else (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))))
	return (J.ge((1.0 if ((r.get("hpLow") if r is Dictionary else J.g(r, "hpLow")) == null) else (r.get("hpLow") if r is Dictionary else J.g(r, "hpLow"))), INQ_HP) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "hold") else (J.eq((r.get("road") if r is Dictionary else J.g(r, "road")), "north") if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "road") else ((not J.mc_some(L_GameData.S.get("army"), _f1)) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "none") else ((not J.eq((r.get("burnt") if r is Dictionary else J.g(r, "burnt")), (c.get("b") if c is Dictionary else J.g(c, "b")))) if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "stone") else false))))

static func inqCheck(r = null, won = null):
	var B = L_GameData.S.get("board")
	var L_ = ((B.get("inq") if B is Dictionary else J.g(B, "inq")) if (B is Array or B is Dictionary or (B and B == B)) else B)
	if (not (L_ is Array or L_ is Dictionary or (L_ and L_ == L_)) or not J.t((float(L_.size()) if L_ is Array else J.length_(L_)))):
		return []
	J.del(B, "inq")
	var out = []
	if ((won is Array or won is Dictionary or (won and won == won)) and (r is Array or r is Dictionary or (r and r == r))):
		for c in J.iter(L_):
			if (not J.t(J.gi(INQ, (c.get("k") if c is Dictionary else J.g(c, "k")))) or not J.t(inqMet(c, r))):
				L_GamePlayer.tally("inqMissed")
				continue
			L_GamePlayer.tally("inqDone")
			var m = ""
			if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "hold"):
				L_GameDread.dread((-J.n(INQ_DREAD)))
				m = "the town calms"
			else:
				if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "road"):
					var _t1 = (J.g((r.get("siegePay") if r is Dictionary else J.g(r, "siegePay")), "g") if J.t((r.get("siegePay") if r is Dictionary else J.g(r, "siegePay"))) else (r.get("siegePay") if r is Dictionary else J.g(r, "siegePay")))
					var g = J.m_round((J.n((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else L_GamePhasesTown.siegeGoldPay())) * J.n(INQ_ROAD)))
					var _o2 = L_GameData.S
					var _t3 = J.add(J.g(_o2, "gold"), g)
					J.sk_acc(_o2, "gold", _t3)
					m = (("+" + J.s(g)) + " gold")
				else:
					if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "none"):
						L_GameData.S["stash"] = (L_GameData.S.get("stash") if J.t(L_GameData.S.get("stash")) else {})
						J.si(L_GameData.S.get("stash"), INQ_BANNER, J.m_min_v([L_GameBrew.BREW_STASH, J.add(L_GameBrew.stashN(INQ_BANNER), 1.0)]))
						m = ("a " + J.s(J.g(J.gi(L_GameBrew.BREWS, INQ_BANNER), "name")))
					else:
						if J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "stone"):
							if B is Dictionary: B["wk"] = 1.0
							else: J.sk(B, "wk", 1.0)
							m = (("the next siege work costs " + J.s(J.m_round(((1.0 - J.n(INQ_WORK)) * 100.0)))) + "% less")
			J.mc_push(out, J.g(J.gi(INQ, (c.get("k") if c is Dictionary else J.g(c, "k"))), "name"))
			if J.t((r.get("events") if r is Dictionary else J.g(r, "events"))):
				J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((("The Inquisition's contract is met (" + J.s(J.g(J.gi(INQ, (c.get("k") if c is Dictionary else J.g(c, "k"))), "name"))) + "): ") + J.s(m)) + "."), "c": "ok"})
	return out

static func inqWorkK():
	return (INQ_WORK if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t(L_GameData.S.get("board"))) and J.t(J.g(L_GameData.S.get("board"), "wk"))) else 1.0)

static func bdBonus(src = null):
	var O = (L_GameData.S.get("orders") if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	return (not not ((((O is Array or O is Dictionary or (O and O == O)) and J.eq((O.get("day") if O is Dictionary else J.g(O, "day")), L_GameData.S.get("day"))) and J.call_static("Array", "isArray", [(O.get("bonus") if O is Dictionary else J.g(O, "bonus"))])) and J.mc_includes((O.get("bonus") if O is Dictionary else J.g(O, "bonus")), src)))

static func bdBonusPay(src = null, x = null):
	if not J.t(bdBonus(src)):
		return ""
	var O = L_GameData.S.get("orders")
	var _f1 = func(s = null):
		return (not J.eq(s, src))
	if O is Dictionary: O["bonus"] = J.mc_filter((O.get("bonus") if O is Dictionary else J.g(O, "bonus")), _f1)
	else: J.sk(O, "bonus", J.mc_filter((O.get("bonus") if O is Dictionary else J.g(O, "bonus")), _f1))
	if not J.t(J.length_((O.get("bonus") if O is Dictionary else J.g(O, "bonus")))):
		J.del(O, "bonus")
	L_GamePlayer.tally("bonuses")
	if (src is String and src == "market"):
		L_GameDread.dread((-J.n(L_GameDread.DREAD_TITHE)))
		L_GamePlayer.notify((("Today's order pays the commission again: the town calms (dread -" + J.s(L_GameDread.DREAD_TITHE)) + ")."), "ok")
		return "dread"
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
	var x = (J.gi(L_GameData.S.get("vil"), v) if J.t(L_GameData.S.get("vil")) else L_GameData.S.get("vil"))
	var w = L_GameVillages.vilWeek()
	if (((x is Array or x is Dictionary or (x and x == x)) and J.t((x.get("fav") if x is Dictionary else J.g(x, "fav")))) and J.eq(J.g((x.get("fav") if x is Dictionary else J.g(x, "fav")), "w"), w)):
		return (x.get("fav") if x is Dictionary else J.g(x, "fav"))
	var L_ = J.g(J.gi(L_GameVillages.VILLAGES, v), "favors")
	return {"w": w, "k": J.gi(L_, J.mod(L_GameRivalTrials.dayHash(w, (float(L_.size()) if L_ is Array else J.length_(L_)), (J.mc_indexOf(L_GameVillages.VIL_IDS, v) + 11.0)), (float(L_.size()) if L_ is Array else J.length_(L_)))), "done": 0.0}

## The day's errands, as the page shows them: what is asked, how far along, what it pays, and whether it can be taken now.
static func boardList() -> Array:
	var O = L_GameDread.orders() if L_GameData.S is Dictionary else null
	if O == null:
		return []
	var out := []
	for i in O.list.size():
		var o: Dictionary = O.list[i]
		var D_: Dictionary = L_GameDread.ORDERS[o.k]
		var on: bool = O.pick == i
		var n: float = D_.get("n", 1.0)
		var pay: String = D_.pay.call()
		if not o.k in ["hunt", "plunder"]:
			pay += ", " + J.s(L_GamePhasesTown.b100(L_GameData.QUEST_XP)) + "% of a level"
		out.append({"id": "o%d" % i, "src": "ledger", "k": o.k, "i": float(i), "ask": D_.t.call(o), "n": n, "got": (n if O.done else minf(O.n, n)) if on else 0.0, "pay": pay,
			"due": L_GameData.S.day, "done": on and O.done, "claimed": on and O.done, "picked": on, "can": O.pick < 0.0 and L_GameData.S.mode == "town", "g": o.get("g"), "red": o.k == "plunder"})
	return out


static func bdOpen(c = null):
	return ((not J.t((c.get("done") if c is Dictionary else J.g(c, "done")))) if J.t((not J.t((c.get("claimed") if c is Dictionary else J.g(c, "claimed"))))) else (not J.t((c.get("claimed") if c is Dictionary else J.g(c, "claimed")))))

static func apprBounty(a = null, t = null):
	var _t1 = (J.g(L_GameData.S.get("bounty"), "list") if J.t(L_GameData.S.get("bounty")) else L_GameData.S.get("bounty"))
	var _f2 = func(x = null):
		return ((not J.t((x.get("claimed") if x is Dictionary else J.g(x, "claimed")))) if J.t(J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), (t.get("id") if t is Dictionary else J.g(t, "id")))) else J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), (t.get("id") if t is Dictionary else J.g(t, "id"))))
	var b = J.mc_find((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else []), _f2)
	if (not (b is Array or b is Dictionary or (b and b == b)) or J.t(L_GamePhasesTown.bountyDone(b))):
		if a is Dictionary: a["task"] = null
		else: J.sk(a, "task", null)
		return "finds the bounty done and waits for a new task."
	var di = J.gi(J.mc_slice(L_GameAppr.apprFarmGates(), (-1.0)), 0.0)
	if (di == null):
		if a is Dictionary: a["task"] = null
		else: J.sk(a, "task", null)
		return "has no gate to work the bounty in."
	if J.ge(J.m_random(), L_GameAppr.apprOdds(a, {"k": "farm", "di": di})):
		var lost = L_GameAppr.apprLosses(a, di)
		L_GameAppr.apprLoy(a, (-J.n(L_GameAppr.APPR_FAIL)))
		return (("was beaten back working the bounty" + (((": " + J.mc_join(lost, ", ")) + " fell") if J.t((float(lost.size()) if lost is Array else J.length_(lost))) else "")) + ".")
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
	var k = APPR_BTY_PAY
	if J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g")):
		var cut = (J.n(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g")) - J.m_round((J.n(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "g")) * J.n(k))))
		var _o1 = L_GameData.S
		var _t2 = (J.n(J.g(_o1, "gold")) - J.n(cut))
		J.sk_acc(_o1, "gold", _t2)
	if J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "dust")):
		var cut_1 = (J.n(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "dust")) - J.m_round((J.n(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "dust")) * J.n(k))))
		L_GameData.S["dust"] = J.m_max_v([0.0, (J.n((L_GameData.S.get("dust") if J.t(L_GameData.S.get("dust")) else 0.0)) - J.n(cut_1))])
	var _f3 = func(x = null):
		return J.eq((x.get("n") if x is Dictionary else J.g(x, "n")), (b.get("apn") if b is Dictionary else J.g(b, "apn")))
	var a = J.mc_find(L_GameAppr.apprL(), _f3)
	if (a is Array or a is Dictionary or (a and a == a)):
		L_GameAppr.apprLoy(a, APPR_BTY_LOY)
	J.mc_push(out, (((("(" + J.s(J.m_round((J.n(k) * 100.0)))) + "%: ") + J.s(((b.get("apn") if b is Dictionary else J.g(b, "apn")) if J.t((b.get("apn") if b is Dictionary else J.g(b, "apn"))) else "an apprentice"))) + " worked it)"))

static func dawnSys(k = null):
	if (DAWN is Array or DAWN is Dictionary or (DAWN and DAWN == DAWN)):
		if DAWN is Dictionary: DAWN["sys"] = k
		else: J.sk(DAWN, "sys", k)

static func dawnStart():
	DAWN = {"day": L_GameData.S.get("day"), "sys": "day", "list": []}

static func dawnEnd():
	var D_ = DAWN
	DAWN = null
	if not (D_ is Array or D_ is Dictionary or (D_ and D_ == D_)):
		return null
	var B = bdSt()
	if B is Dictionary: B["dl"] = {"d": (D_.get("day") if D_ is Dictionary else J.g(D_, "day")), "l": J.mc_slice((D_.get("list") if D_ is Dictionary else J.g(D_, "list")), 0.0, 40.0)}
	else: J.sk(B, "dl", {"d": (D_.get("day") if D_ is Dictionary else J.g(D_, "day")), "l": J.mc_slice((D_.get("list") if D_ is Dictionary else J.g(D_, "list")), 0.0, 40.0)})
	if not J.t(J.length_(J.g((B.get("dl") if B is Dictionary else J.g(B, "dl")), "l"))):
		J.del(B, "dl")

static func dawnList():
	return (J.g(J.g(L_GameData.S.get("board"), "dl"), "l") if ((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t(L_GameData.S.get("board"))) and J.t(J.g(L_GameData.S.get("board"), "dl"))) and J.eq(J.g(J.g(L_GameData.S.get("board"), "dl"), "d"), L_GameData.S.get("day"))) else [])

static func dawnMode():
	return (L_Scenes.VIEW.get("dawn") if (J.eq(L_Scenes.VIEW.get("dawn"), "btn") or J.eq(L_Scenes.VIEW.get("dawn"), "off")) else "open")

static func dawnDue():
	var _t1 = (J.eq(dawnMode(), "open") if J.t((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)))) else (not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))))
	var _t2 = (J.ge(L_GameData.S.get("day"), DAWN_FROM) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (J.eq(L_GameData.S.get("mode"), "town") if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = ((not (J.t(L_GameData.S.get("board")) and J.eq(J.g(L_GameData.S.get("board"), "seen"), L_GameData.S.get("day")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return ((not J.t(L_UiIcons.ui.get("title"))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)

static func dawnSeen():
	if not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)):
		return null
	var _o1 = bdSt()
	var _t2 = L_GameData.S.get("day")
	if _o1 is Dictionary: _o1["seen"] = _t2
	else: J.sk(_o1, "seen", _t2)

static func weekCells():
	var out = []
	var _t1 = (J.eq(J.typeof_(J.fv(L_GamePit.pitOpen)), "function") if J.t(L_GameData.S.get("pit")) else L_GameData.S.get("pit"))
	var _t2 = (L_GamePit.pitOpen() if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var tw = (J.ge(J.bor(J.g(L_GameData.S.get("pit"), "rank"), 0.0), L_GamePit.PIT_TOUR_RANK) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var g = (L_GamePhasesTown.sg() if J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])) else null)
	var d = L_GameData.S.get("day")
	while J.lt(d, J.add(L_GameData.S.get("day"), 7.0)):
		var ic = []
		if (((g is Array or g is Dictionary or (g and g == g)) and J.gt((g.get("next") if g is Dictionary else J.g(g, "next")), 0.0)) and J.eq(d, (g.get("next") if g is Dictionary else J.g(g, "next")))):
			J.mc_push(ic, ("siege" if (J.t(L_GamePhasesTown.siegeWarned()) or J.ge((g.get("warned") if g is Dictionary else J.g(g, "warned")), ((J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - 1.0) - J.n(L_GameTown2.bellAhead())))) else ("siege~" if J.gt(L_GamePlayer.T_("sieges"), 0.0) else "")))
		if (J.t(L_GameRivalTrials.rivalWarned()) and J.eq(J.g(L_GameRivalTrials.rv(), "next"), d)):
			J.mc_push(ic, "rival")
		if (J.ge(d, L_GameBrew.BM_DAY) and J.eq(J.mod(d, L_GameBrew.BM_DAY), 0.0)):
			J.mc_push(ic, "bm")
		if (((tw is Array or tw is Dictionary or (tw and tw == tw)) and J.ge((J.mod((J.n(d) - 1.0), 25.0) + 1.0), L_GamePit.PIT_TOUR_DAY)) and J.lt((J.mod((J.n(d) - 1.0), 25.0) + 1.0), J.add(L_GamePit.PIT_TOUR_DAY, 3.0))):
			J.mc_push(ic, "tour")
		if ((L_GameWx.WX_ON is Array or L_GameWx.WX_ON is Dictionary or (L_GameWx.WX_ON and L_GameWx.WX_ON == L_GameWx.WX_ON)) and J.eq(L_GameWx.seasonDay(d), L_GameWx.FEST_DAY)):
			J.mc_push(ic, "fest")
		if ((J.t(L_GameCrypt.cryptOpen()) and J.t(L_GameData.S.get("crypt"))) and ((J.ge(L_GamePhasesTown.bl("bell"), 2.0) and J.eq(d, J.m_max_v([L_GameData.S.get("day"), J.g(L_GameData.S.get("crypt"), "next")]))) or ((J.t(L_GameWx.wxK("crypt", "seen")) and J.eq(d, L_GameData.S.get("day"))) and J.le(J.g(L_GameData.S.get("crypt"), "next"), L_GameData.S.get("day"))))):
			J.mc_push(ic, "crypt")
		J.mc_push(out, {"d": d, "s": (J.g(L_GameWx.seasonOf(d), "id") if (L_GameWx.WX_ON is Array or L_GameWx.WX_ON is Dictionary or (L_GameWx.WX_ON and L_GameWx.WX_ON == L_GameWx.WX_ON)) else ""), "ic": J.mc_filter(ic, J.builtin("Boolean")), "wx": (L_GameWx.wxOf(d) if (J.eq(d, J.add(L_GameData.S.get("day"), 1.0)) and J.t(L_GameWx.wxSeen())) else null)})
		d = J.n(d) + 1.0
	return out

static func boardFix(g = null):
	var B = (g.get("board") if g is Dictionary else J.g(g, "board"))
	if (not (B is Array or B is Dictionary or (B and B == B)) or (not J.eq(J.typeof_(B), "object"))):
		J.del(g, "board")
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
				return x
			var _f4 = func(c_2 = null):
				return ((not J.eq((c_2.get("k") if c_2 is Dictionary else J.g(c_2, "k")), "stone")) if J.t((not J.eq((c_2.get("k") if c_2 is Dictionary else J.g(c_2, "k")), "stone"))) else (c_2.get("b") if c_2 is Dictionary else J.g(c_2, "b")))
			var L_ = J.mc_filter(J.mc_map(J.mc_slice(J.mc_filter((B.get("inq") if B is Dictionary else J.g(B, "inq")), _f1), 0.0, 2.0), _f3), _f4)
			if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
				if o is Dictionary: o["inq"] = L_
				else: J.sk(o, "inq", L_)
		if J.t((B.get("wk") if B is Dictionary else J.g(B, "wk"))):
			if o is Dictionary: o["wk"] = 1.0
			else: J.sk(o, "wk", 1.0)
		if (J.is_finite_((B.get("seen") if B is Dictionary else J.g(B, "seen"))) and J.gt((B.get("seen") if B is Dictionary else J.g(B, "seen")), 0.0)):
			if o is Dictionary: o["seen"] = J.m_floor((B.get("seen") if B is Dictionary else J.g(B, "seen")))
			else: J.sk(o, "seen", J.m_floor((B.get("seen") if B is Dictionary else J.g(B, "seen"))))
		if (((J.t((B.get("dl") if B is Dictionary else J.g(B, "dl"))) and J.eq(J.typeof_((B.get("dl") if B is Dictionary else J.g(B, "dl"))), "object")) and J.is_finite_(J.g((B.get("dl") if B is Dictionary else J.g(B, "dl")), "d"))) and J.call_static("Array", "isArray", [J.g((B.get("dl") if B is Dictionary else J.g(B, "dl")), "l")])):
			var _f5 = func(x_1 = null):
				return (J.eq(J.typeof_((x_1.get("m") if x_1 is Dictionary else J.g(x_1, "m"))), "string") if (x_1 is Array or x_1 is Dictionary or (x_1 and x_1 == x_1)) else x_1)
			var _f6 = func(x_2 = null):
				return {"s": ((x_2.get("s") if x_2 is Dictionary else J.g(x_2, "s")) if J.t(J.gi(DAWN_SYS, (x_2.get("s") if x_2 is Dictionary else J.g(x_2, "s")))) else "day"), "m": J.mc_replace((x_2.get("m") if x_2 is Dictionary else J.g(x_2, "m")), J.re("[<>]", "g"), ""), "c": ((x_2.get("c") if x_2 is Dictionary else J.g(x_2, "c")) if J.mc_test(_RE0, (x_2.get("c") if x_2 is Dictionary else J.g(x_2, "c"))) else "info")}
			var l = J.mc_map(J.mc_slice(J.mc_filter(J.g((B.get("dl") if B is Dictionary else J.g(B, "dl")), "l"), _f5), 0.0, 40.0), _f6)
			if J.t((float(l.size()) if l is Array else J.length_(l))):
				if o is Dictionary: o["dl"] = {"d": J.m_floor(J.g((B.get("dl") if B is Dictionary else J.g(B, "dl")), "d")), "l": l}
				else: J.sk(o, "dl", {"d": J.m_floor(J.g((B.get("dl") if B is Dictionary else J.g(B, "dl")), "d")), "l": l})
		if J.t(J.length_(J.call_static("Object", "keys", [o]))):
			if g is Dictionary: g["board"] = L_GameNemesis.keepOrder(B, o)
			else: J.sk(g, "board", L_GameNemesis.keepOrder(B, o))
		else:
			J.del(g, "board")
	var P_ = (g.get("plan") if g is Dictionary else J.g(g, "plan"))
	var _f7 = func(x_3 = null):
		return (((float(x_3.size()) if x_3 is Array else J.length_(x_3)) < 24.0) if J.t(J.eq(J.typeof_(x_3), "string")) else J.eq(J.typeof_(x_3), "string"))
	if (((((((P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) and J.eq(J.typeof_(P_), "object")) and J.eq((P_.get("day") if P_ is Dictionary else J.g(P_, "day")), (g.get("day") if g is Dictionary else J.g(g, "day")))) and J.call_static("Array", "isArray", [(P_.get("w") if P_ is Dictionary else J.g(P_, "w"))])) and J.eq(J.length_((P_.get("w") if P_ is Dictionary else J.g(P_, "w"))), 3.0)) and J.mc_every((P_.get("w") if P_ is Dictionary else J.g(P_, "w")), _f7)) and J.mc_some((P_.get("w") if P_ is Dictionary else J.g(P_, "w")), J.builtin("Boolean"))):
		if g is Dictionary: g["plan"] = {"day": (P_.get("day") if P_ is Dictionary else J.g(P_, "day")), "w": J.mc_slice((P_.get("w") if P_ is Dictionary else J.g(P_, "w")))}
		else: J.sk(g, "plan", {"day": (P_.get("day") if P_ is Dictionary else J.g(P_, "day")), "w": J.mc_slice((P_.get("w") if P_ is Dictionary else J.g(P_, "w")))})
	else:
		J.del(g, "plan")

static var _RE0 = J.re("^\\w+$", "")
