# The war table as one board: where the squad may go as gates on one side, tonight's order and who stands in it on the other,
# the squads already out as single lines over them. This is the rules side: it gathers what scripts/screens_war.gd draws.
# Every press is one the page always had: rtgt (where), rcmd (who leads), rsq (who goes), rnight, raid, recall, expc.
class_name L_ScreensWar
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameCuts = preload("res://game/game_cuts.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameExp = preload("res://game/game_exp.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameKits = preload("res://game/game_kits.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_Screens = preload("res://game/screens.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
@warning_ignore_restore("shadowed_global_identifier")

const NEED := {"approach": ["van", "vanguard", "no vanguard"], "fight": ["fight", "striker", "no striker or reaper"], "haul": ["mend", "mender", "no mender: half the spoils lost"]}

static func tx(s) -> String:
	return L_Screens.tx(s)

static func _pc(x) -> int:
	return int(J.n(J.m_round(J.n(x) * 100.0)))

static func _face(m) -> Dictionary:   # a minion's small face; the nickname is a name and stays as it is
	var role := J.s(J.g(m, "role"))
	return {"ic": L_Screens._ic(L_UiIcons.ico(J.g(m, "kind") if J.t(J.g(m, "kind")) else J.g(m, "name"), J.g(m, "rankI"), m)), "role": role, "lvl": int(J.n(J.g(m, "lvl"))),
		"hp": J.n(J.g(m, "hp")), "maxHp": J.n(J.g(m, "maxHp")), "nick": J.s(J.g(m, "nick")),
		"tip": J.s(J.g(m, "nick")) + " · " + tx(J.g(J.gi(L_GameData.ROLES, role), "label")) + " · " + tx("Lv") + " " + J.s(J.g(m, "lvl"))
			+ ("\n" + tx("Reserve") if J.t(L_GamePhasesTown.inReserve(m)) else "")}

# ------------------------------------------------------------------ the squads already sent
static func _out(x, i: int) -> Dictionary:   # a squad between two nights: how last night went, what it carries, the three ways on
	var log_ := J.to_array(J.g(x, "log")) if J.t(J.g(x, "log")) else []
	var roll = J.g(log_[-1], "roll") if not log_.is_empty() else null
	var sp = J.g(x, "sp") if J.t(J.g(x, "sp")) else {}
	var steps := []
	for k in J.to_array(L_GameExp.EXP_STEPS):
		if J.t(roll) and J.has_key(roll, k):
			var ok := J.t(J.gi(roll, k))
			steps.append({"g": J.s(k), "ok": ok, "tip": tx(J.s(J.gi(L_GameExp.EXP_STEP_NAME, k)) + (" held" if ok else " failed"))})
	var tro := 0
	for n in (J.g(sp, "tro").values() if J.g(sp, "tro") is Dictionary else []): tro += int(J.n(n))
	var units = J.g(x, "units")
	var pressed = J.g(x, "pressed") if J.t(J.g(x, "pressed")) else 0.0
	var risky := J.eq(J.g(x, "pick"), "risky")
	var way := func(k: String, label: String, sel: bool, p := -1) -> Dictionary:
		return {"a": "expc", "k": J.s(i) + "|" + k, "label": tx(label), "p": p, "on": true, "sel": sel}
	return {"lead": _face(J.gi(units, 0.0)), "n": int(J.length_(units)), "name": tx(L_GameExp.tName(J.g(x, "t"))), "night": int(J.n(J.g(x, "night"))), "nights": int(J.n(J.g(x, "nights"))),
		"steps": steps, "gold": int(J.n(J.g(sp, "g"))) if J.t(J.g(sp, "g")) else 0, "tro": tro, "gear": int(J.length_(J.g(sp, "items"))) if J.t(J.g(sp, "items")) else 0,
		"ways": [way.call("press", "Press on", not risky, _pc(L_GameExp.expNightOdds(units, J.g(x, "t"), {"pressed": pressed}))),
			way.call("risky", "Risky path", risky, _pc(L_GameExp.expNightOdds(units, J.g(x, "t"), {"pressed": pressed, "risky": 1.0}))),
			way.call("home", "Come home", false)]}

static func _order(x, i: int) -> Dictionary:   # an order given for tonight
	var u = L_GameSkillsMarket.orderSquad(x)
	if not J.t(J.length_(u)): return {}
	var t = J.g(x, "t") if J.t(J.g(x, "t")) else {"k": "gate", "di": J.g(x, "di")}
	return {"lead": _face(J.gi(u, 0.0)), "n": int(J.length_(u)), "name": tx(L_GameExp.tName(t)), "night": 0, "nights": int(maxf(1.0, J.n(J.g(x, "nights")))) if J.t(J.g(x, "nights")) else 1,
		"p": _pc(L_GameExp.expNightOdds(u, t, x)), "ways": [{"a": "recall", "k": J.s(i), "label": tx("Cancel"), "p": -1, "on": true, "sel": false}]}

# ------------------------------------------------------------------ where
static func _where(x, sel: bool) -> Dictionary:   # a gate shows its keeper once met; the other goals have a sign
	var k := J.s(J.g(x, "k"))
	var o := {"a": "rtgt", "k": J.s(L_GameExp.tKey(x)), "g": k, "sel": sel, "on": true}
	if k in ["gate", "curse", "abbey"]:
		var L := L_Screens._gate_look(int(J.n(J.g(x, "di"))))
		o.merge({"i": L.i, "rank": L.rank, "name": L.name, "g1": L.g1, "g2": L.g2, "ic": L.ic})
		o["tip"] = L.name + ("\n" + tx("Cursed gate") if k == "curse" else "")
	else:
		var f = J.g(x, "f")
		o["name"] = tx(J.s(J.gi(L_GameExp.EXP_NAME, k)) + ((" " + J.s(f) + "-" + J.s(J.n(f) + 9.0)) if k == "band" else ""))
		o["tip"] = o.name
	return o

static func _spots(T: Array, t) -> Dictionary:   # one tile a gate, at the difficulty in hand if it may be tried there; that gate's difficulties and hunts
	var gate := J.eq(J.g(t, "k"), "gate")
	var hot := J.n(J.g(t, "h")) if gate and J.t(J.g(t, "h")) else 0.0
	var byd := {}   # gate -> {difficulty: target}
	var spots := []
	var hunts := []
	for x in T:
		var di := int(J.n(J.g(x, "di")))
		if J.eq(J.g(x, "k"), "hunt"):
			if J.eq(J.g(x, "di"), J.g(t, "di")): hunts.append(x)
		elif J.eq(J.g(x, "k"), "gate"):
			if not byd.has(di):
				byd[di] = {}
				spots.append(di)
			byd[di][J.n(J.g(x, "h")) if J.t(J.g(x, "h")) else 0.0] = x
		else: spots.append(x)
	var key := J.s(L_GameExp.tKey(t))
	var out := {"tiles": []}
	for x in spots:
		var y = (byd[x][hot] if byd[x].has(hot) else byd[x].values()[0]) if x is int else x
		out.tiles.append(_where(y, J.s(L_GameExp.tKey(y)) == key))
	var gdi := int(J.n(J.g(t, "di")))
	if gate and byd.has(gdi) and byd[gdi].size() > 1:
		out["heats"] = []
		for h in byd[gdi]:
			out.heats.append({"a": "rtgt", "k": J.s(L_GameExp.tKey(byd[gdi][h])), "lv": int(h), "name": tx(J.g(J.gi(L_GameGateRules.HEAT, h), "name")), "rec": "", "on": true, "sel": h == hot, "tip": ""})
	if not hunts.is_empty():
		out["l_hunts"] = tx("Hunts")
		out["hunts"] = hunts.map(func(x): return {"a": "rtgt", "k": J.s(L_GameExp.tKey(x)), "label": tx(J.g(x, "kind")), "tip": tx("Hunt") + ": " + tx(J.g(x, "kind")), "on": true,
			"sel": J.s(L_GameExp.tKey(x)) == key, "ic": L_Screens._ic(L_UiIcons.ico(J.g(x, "kind")))})
	return out

# ------------------------------------------------------------------ the order in hand
static func _threats(t, units) -> Array:   # what waits there, by the role that answers it; the how-to is on hover
	if not J.t(L_GameCuts.cutOn()) or not J.t(L_GameCuts.cutKitT(t)): return []
	var out := []
	for k in J.to_array(L_GameCuts.cutKits(J.g(t, "di"))):
		var K = J.gi(L_GameKits.KITS, k)
		var role := J.s(J.gi(L_GameCuts.KIT_ANSWER, k))
		var met: bool = J.to_array(units).any(func(m): return J.eq(J.g(m, "role"), role))
		out.append({"role": role, "name": tx(J.g(K, "name")), "met": met, "tip": tx(J.g(K, "name")) + " · " + tx(J.g(J.gi(L_GameData.ROLES, role), "label")) + "\n" + tx(J.g(K, "ans"))
			+ ("\n" + tx("Your squad carries an answer: Fight +" + J.s(_pc(L_GameCuts.CUT_ANS)) + "%.") if met else "")})
	return out

static func _hand(cmds: Array, pool: Array) -> Dictionary:
	var T := J.to_array(L_GameExp.expTargets())
	var c = L_Screens._war_lead()
	var t = null
	for x in T:
		if J.eq(L_GameExp.tKey(x), J.g(L_UiIcons.ui, "rt")):
			t = x
			break
	if t == null: t = T.filter(func(x): return J.eq(J.g(x, "k"), "gate"))[-1]
	var NN := J.to_array(L_GameExp.expNights(J.g(t, "k")))
	var nights = J.g(L_UiIcons.ui, "rn") if NN.any(func(n): return J.eq(n, J.g(L_UiIcons.ui, "rn"))) else NN[0]
	var most := int(J.n(L_GameSkillsMarket.squadMax(c))) - 1
	var others := pool.filter(func(m): return not J.eq(m, c) and not J.t(L_GameSkillsMarket.inOrder(m)))
	var squad := []
	for u in L_Screens.squad_now(c):
		for m in others:
			if J.eq(J.g(m, "uid"), u) and squad.size() < most:
				squad.append(m)
				break
	var units := [c] + squad
	var p = L_GameExp.expOdds(units, t, {})
	var cv = L_GameExp.expCover(units)
	var patrol := J.n(L_GameExp.expPatrol())
	var steps := []
	for k in J.to_array(L_GameExp.EXP_STEPS):
		if J.s(k) == "fight" and J.eq(J.g(t, "k"), "scav"): continue
		var nd: Array = NEED[J.s(k)]
		var met := J.t(J.g(cv, nd[0]))
		var tip := tx(J.gi(L_GameExp.EXP_STEP_NAME, k)) + ("" if met else ": " + tx(nd[2]))
		if J.s(k) == "approach" and patrol > 0.0: tip += "\n" + tx("The Inquisition patrols the roads: the Approach is " + J.s(_pc(patrol)) + "% harder.")
		steps.append({"g": J.s(k), "name": tx(J.gi(L_GameExp.EXP_STEP_NAME, k)), "p": _pc(J.gi(p, k)), "role": nd[1], "met": met, "tip": tip})
	var night := _pc(L_GameExp.expNightOdds(units, t, {}))
	var ready := not squad.is_empty()
	var full := squad.size() >= most
	var o := _spots(T, t)
	o.merge({"to": tx(L_GameExp.tName(t)), "lead": _face(c), "max": most, "steps": steps, "threats": _threats(t, units),
		"squad": squad.map(func(m): return _tile(m, "rsq", false, true, tx("Press: stays home"))),
		"nights": NN.map(func(n): return {"a": "rnight", "k": J.s(n), "label": tx(J.s(n) + " night" + ("s" if J.n(n) > 1.0 else "")), "on": true, "primary": J.eq(n, nights)}) if NN.size() > 1 else [],
		"send": L_Screens._btn("raid", null, "Send", ready, true, "" if ready else "Pick at least one follower"), "p": night,
		"cmds": cmds.map(func(m): return _tile(m, "rcmd", J.eq(m, c), true, tx("Leads the squad"))) if cmds.size() > 1 else [],
		"pool": others.map(func(m): return _tile(m, "rsq", m in squad, m in squad or not full))})
	if J.t(L_GamePhasesTown.siegeTonight()):
		o["siege"] = {"name": tx("Siege tonight"), "tip": tx("The living march on the necropolis tonight. Raids march first: whoever you send will not be on the walls.")}
	return o

static func _tile(m, a: String, sel: bool, on: bool, more := "") -> Dictionary:
	var f := _face(m)
	f.merge({"a": a, "k": J.s(J.g(m, "uid")), "sel": sel, "on": on, "dim": not on})
	if more != "": f.tip += "\n" + more
	return f

# ------------------------------------------------------------------ the page
static func war_html() -> String:
	var S0 := L_Screens.S()
	if not J.eq(S0.get("mode"), "town"): return ""
	var pool := J.to_array(L_GameSkillsMarket.raidPool())
	var cmds := pool.filter(func(m): return J.t(L_GameSkillsMarket.isCommander(m)) and not J.t(L_GameSkillsMarket.inOrder(m)))
	var orders := J.to_array(L_GameSkillsMarket.raidOrders())
	var logs := J.to_array(S0.get("raidLog")) if J.t(S0.get("raidLog")) else []
	var field := J.to_array(S0.get("raids")) if J.t(S0.get("raids")) else []
	if cmds.is_empty() and orders.is_empty() and logs.is_empty() and field.is_empty(): return ""
	var o := {"k": "warb", "title": tx("War table"),
		"q": tx("An expedition is an order for tonight: the squad fights the rest of today's runs with you and marches when the day ends. Each night has three steps: a vanguard covers the Approach, strikers and reapers the Fight, a mender the Haul. Away, each keeps its place in the army or the Reserve. Cancel any time before nightfall."),
		"field": [], "tonight": [], "past": [], "l_tonight": tx("Tonight"), "l_past": tx("Last expeditions"), "l_where": tx("Where to"), "l_who": tx("Who goes"), "l_lead": tx("Who leads"),
		"l_night": tx("Night"), "l_gold": tx("Gold"), "l_tro": tx("Trophies"), "l_gear": tx("Gear")}
	for i in field.size():
		if J.n(J.g(field[i], "night")) > 0.0 and J.n(J.g(field[i], "night")) < J.n(J.g(field[i], "nights")): o.field.append(_out(field[i], i))
	for i in orders.size():
		var r := _order(orders[i], i)
		if not r.is_empty(): o.tonight.append(r)
	if not cmds.is_empty():
		if J.t(J.length_(L_GameSkillsMarket.raidGates())): o["hand"] = _hand(cmds, pool)
		else: o["none"] = tx("Clear a gate first.")
	else: o["none"] = tx("No commander stands ready at home.")
	for x in logs.slice(0, 3):
		var won := J.t(J.g(x, "won"))
		var what := ""
		if J.t(J.g(x, "k")) and not J.eq(J.g(x, "k"), "gate"): what = tx(J.gi(L_GameExp.EXP_NAME, J.g(x, "k"))) + ", "
		o.past.append({"won": won, "nick": J.s(J.g(x, "nick")), "lost": int(J.n(J.g(x, "lost"))) if J.t(J.g(x, "lost")) else 0, "l_won": tx("won") if won else tx("lost"),
			"name": what + tx(J.g(J.gi(L_GameData.DUNGEONS, J.g(x, "di")), "name")), "day": tx("Day " + J.s(J.g(x, "day"))),
			"tip": tx(J.s(J.g(x, "nights")) + " nights") if J.t(J.g(x, "nights")) and J.n(J.g(x, "nights")) > 1.0 else ""})
	L_Screens._lists["warb"] = o
	return "<section class=\"win\">" + L_Screens._place("warb") + "</section>"
