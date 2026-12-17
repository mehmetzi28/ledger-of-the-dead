# Translated from src/game-pit.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GamePit
extends RefCounted

static var PIT_ON = null
static var PIT_RANKS = null
static var PIT_K = null
static var PIT_TURNS = null
static var PIT_XP_WIN = null
static var PIT_XP_LOSS = null
static var PIT_TOK = null
static var PIT_GOLD = null
static var PIT_REROLL = null
static var PIT_BODY = null
static var PIT_YARD = null
static var PIT_BET_CAP = null
static var PIT_HOUSE = null
static var PIT_ODDS_N = null
static var PIT_CROWN = null
static var PIT_VIL_ST = null
static var PIT_TOUR_DAY = null
static var PIT_TOUR_RANK = null
static var PIT_TOUR_TOK = null
static var PIT_TOUR_GOLD = null
static var PIT_VIL = null
static var PIT_TAC = null
static var PIT_CHAMPS = null
static var PIT_TR = null

static func _top():
	PIT_ON = true
	PIT_RANKS = ["Bronze", "Iron", "Silver", "Gold", "Bone King"]
	PIT_K = [1.0, 1.12, 1.25, 1.4, 1.6]
	PIT_TURNS = 30.0
	PIT_XP_WIN = 0.15
	PIT_XP_LOSS = 0.06
	PIT_TOK = [2.0, 3.0, 4.0, 6.0, 10.0]
	PIT_GOLD = [60.0, 140.0, 300.0, 600.0, 1200.0]
	PIT_REROLL = 5.0
	PIT_BODY = 15.0
	PIT_YARD = 2.0
	PIT_BET_CAP = 0.1
	PIT_HOUSE = 0.05
	PIT_ODDS_N = 16.0
	PIT_CROWN = 0.1
	PIT_VIL_ST = 5.0
	PIT_TOUR_DAY = 23.0
	PIT_TOUR_RANK = 3.0
	PIT_TOUR_TOK = 30.0
	PIT_TOUR_GOLD = 2000.0
	PIT_VIL = {"1": "mill", "2": "grey", "7": "aldric"}
	PIT_TAC = J.data("game_pit", "PIT_TAC")
	PIT_CHAMPS = J.data("game_pit", "PIT_CHAMPS")
	PIT_TR = {"stalwart": "Stalwart", "venom": "Venomous", "thick": "Thick-boned", "berserk": "Berserk", "mending": "Self-mending"}
	var _f1 = func():
		return J.ge(L_GamePlayer.T_("pitRank0"), 1.0)
	var _f2 = func():
		return J.ge(L_GamePlayer.T_("pitRank1"), 1.0)
	var _f3 = func():
		return J.ge(L_GamePlayer.T_("pitRank2"), 1.0)
	var _f4 = func():
		return J.ge(L_GamePlayer.T_("pitRank3"), 1.0)
	var _f5 = func():
		return J.ge(L_GamePlayer.T_("pitRank4"), 1.0)
	var _f6 = func(_p0 = null):
		var id = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var name = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var req = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		var ok = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
		var b = (_p0[4] if _p0 is Array and _p0.size() > 4 else J.gi(_p0, 4.0))
		var r = (_p0[5] if _p0 is Array and _p0.size() > 5 else J.gi(_p0, 5.0))
		for k in J.keys(b):
			J.si(b, k, J.m_max_v([J.gi(b, k), J.m_round((J.n(J.gi(b, k)) * J.n(J.gi(L_GamePlayer.RARITY_MUL, r))))]))
			pass
		J.si(L_GamePlayer.TITLE_RARITY, id, r)
		var t = {"id": id, "grp": "Deeds", "name": name, "req": req, "ok": ok, "b": b, "r": r}
		J.mc_push(L_GamePlayer.TITLES, t)
		J.si(L_GamePlayer.TITLE, id, t)
	J.mc_forEach([["pit_bronze", "Bronze of the Pit", "Beat the six Bronze champions of the Bone Pit.", _f1, {"mpow": 2.0}, 1.0], ["pit_iron", "Iron of the Pit", "Beat the six Iron champions.", _f2, {"mpow": 2.0}, 2.0], ["pit_silver", "Silver of the Pit", "Beat the six Silver champions.", _f3, {"mpow": 3.0}, 3.0], ["pit_gold", "Gold of the Pit", "Beat the six Gold champions.", _f4, {"mpow": 3.0}, 4.0], ["pit_king", "Bone King", "Beat the Bone King in his own pit.", _f5, {"mpow": 4.0}, 5.0]], _f6)
	var _f7 = func():
		return J.ge(L_GamePlayer.T_("tourWins"), 1.0)
	var _f8 = func():
		return J.ge(L_GamePlayer.T_("betWins"), 20.0)
	var _f9 = func(_p0 = null):
		var id_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var name_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var req_1 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		var ok_1 = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
		var b_1 = (_p0[4] if _p0 is Array and _p0.size() > 4 else J.gi(_p0, 4.0))
		var r_1 = (_p0[5] if _p0 is Array and _p0.size() > 5 else J.gi(_p0, 5.0))
		for k_1 in J.keys(b_1):
			J.si(b_1, k_1, J.m_max_v([J.gi(b_1, k_1), J.m_round((J.n(J.gi(b_1, k_1)) * J.n(J.gi(L_GamePlayer.RARITY_MUL, r_1))))]))
			pass
		J.si(L_GamePlayer.TITLE_RARITY, id_1, r_1)
		var t_1 = {"id": id_1, "grp": "Deeds", "name": name_1, "req": req_1, "ok": ok_1, "b": b_1, "r": r_1}
		J.mc_push(L_GamePlayer.TITLES, t_1)
		J.si(L_GamePlayer.TITLE, id_1, t_1)
	J.mc_forEach([["pit_tour", "Tournament Champion", "Win a tournament of the Bone Pit.", _f7, {"mpow": 3.0}, 4.0], ["pit_house", "House Edge", "Win 20 bets in the Bone Pit.", _f8, {"goldp": 3.0}, 3.0]], _f9)

static func pitRankOf(i = null):
	return J.m_min_v([((float(PIT_RANKS.size()) if PIT_RANKS is Array else J.length_(PIT_RANKS)) - 1.0), J.m_floor(J.div(J.n(i), 6.0))])

static func pitSt():
	if L_GameData.S is Dictionary: L_GameData.S["pit"] = ((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")) if J.t((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))) else {"rank": 0.0, "tok": 0.0})
	else: J.sk(L_GameData.S, "pit", ((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")) if J.t((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))) else {"rank": 0.0, "tok": 0.0}))
	return (L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))

static func pitOpen():
	var _t2 = (L_GamePhasesTown.townOpen() if J.t(((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (PIT_ON is Array or PIT_ON is Dictionary or (PIT_ON and PIT_ON == PIT_ON)) else PIT_ON)) else ((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (PIT_ON is Array or PIT_ON is Dictionary or (PIT_ON and PIT_ON == PIT_ON)) else PIT_ON))
	var _t3 = _t2
	if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
		_t3 = (J.ge(L_GamePhasesTown.blRaw("yard"), PIT_YARD) or J.ge(L_GamePlayer.T_("rivalWins"), 1.0))
	return _t3

static func pitNext():
	return (J.g(pitSt(), "rank") if J.lt(J.g(pitSt(), "rank"), (float(PIT_CHAMPS.size()) if PIT_CHAMPS is Array else J.length_(PIT_CHAMPS))) else null)

static func pitFoughtToday():
	return J.eq(J.g(pitSt(), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))

static func pitPool():
	var _f1 = func(m = null):
		var _t2 = ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if J.t((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))) else (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))))
		return (J.gt((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")), 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return J.mc_filter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f1)

static func pitKindInfo(n = null):
	var g = 0.0
	var _first1 = true
	while true:
		if not _first1:
			g = J.n(g) + 1.0
			pass
		_first1 = false
		if not (J.lt(g, (float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)))):
			break
		var _f2 = func(x = null):
			return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), n)
		var m = J.mc_find(J.g(J.gi(L_GameData.DUNGEONS, g), "mobs"), _f2)
		if (m is Array or m is Dictionary or (m and m == m)):
			return {"role": (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), "hf": ((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)) if J.t((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0))) else 1.0), "af": ((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0)) if J.t((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0))) else 1.0), "rankI": J.m_min_v([g, ((float(L_GameData.RK.size()) if L_GameData.RK is Array else J.length_(L_GameData.RK)) - 1.0)])}
		pass
	return {"role": "vanguard", "hf": 1.0, "af": 1.0, "rankI": 0.0}

static func pitChamp(i = null):
	var C = J.gi(PIT_CHAMPS, i)
	if not (C is Array or C is Dictionary or (C and C == C)):
		return null
	var k = J.gi(PIT_K, pitRankOf(i))
	var _f1 = func(_p0 = null, j = null):
		var n = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var tr_ = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var I = pitKindInfo(n)
		var s = L_GamePlayer.mobStats((I.get("rankI") if I is Dictionary else J.g(I, "rankI")), (C[2] if C is Array and C.size() > 2 else J.gi(C, 2.0)), (I.get("hf") if I is Dictionary else J.g(I, "hf")), (I.get("af") if I is Dictionary else J.g(I, "af")), false, false)
		var hp = J.m_round(((J.n((s.get("hp") if s is Dictionary else J.g(s, "hp"))) * J.n(k)) * (1.25 if (tr_ is String and tr_ == "thick") else 1.0)))
		return {"n": (n if (J.length_((C[1] if C is Array and C.size() > 1 else J.gi(C, 1.0))) > 1.0) else (C[0] if C is Array and C.size() > 0 else J.gi(C, 0.0))), "kind": n, "role": (I.get("role") if I is Dictionary else J.g(I, "role")), "hp": hp, "maxHp": hp, "atk": J.m_round((J.n((s.get("atk") if s is Dictionary else J.g(s, "atk"))) * J.n(k))), "tr": tr_, "side": "f", "j": j}
	return J.mc_map((C[1] if C is Array and C.size() > 1 else J.gi(C, 1.0)), _f1)

static func pitSize(i = null):
	return (J.length_(J.gi(J.gi(PIT_CHAMPS, i), 1.0)) if J.t(J.gi(PIT_CHAMPS, i)) else 1.0)

static func pitMine(uids = null):
	var _f1 = func(u = null):
		var _f2 = func(m = null):
			return J.eq((m.get("uid") if m is Dictionary else J.g(m, "uid")), u)
		return J.mc_find(pitPool(), _f2)
	var _f3 = func(m_1 = null, j = null):
		return {"n": (m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")), "uid": (m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")), "kind": (m_1.get("kind") if m_1 is Dictionary else J.g(m_1, "kind")), "role": (m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role")), "hp": (m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp")), "maxHp": (m_1.get("maxHp") if m_1 is Dictionary else J.g(m_1, "maxHp")), "atk": J.m_round((J.n((m_1.get("atk") if m_1 is Dictionary else J.g(m_1, "atk"))) * J.n(L_GamePantheon.godPitNamed(m_1)))), "tr": ("stalwart" if J.t(L_GameSkillsMarket.hasTrait(m_1, "stalwart")) else ("venom" if J.t(L_GameSkillsMarket.hasTrait(m_1, "venom")) else "")), "side": "p", "j": j}
	var _f4 = func(u_1 = null, _j_1 = null):
		var _f5 = func(m_2 = null):
			return J.eq((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")), (u_1.get("uid") if u_1 is Dictionary else J.g(u_1, "uid")))
		return L_GameStory.stPitTr(u_1, J.mc_find(pitPool(), _f5))
	return J.mc_map(J.mc_map(J.mc_filter(J.mc_map(uids, _f1), J.builtin("Boolean")), _f3), _f4)

static func pitSim(mine = null, foes = null, tacs = null, seed_ = null, upto = null):
	var rnd_ = L_GameRivalTrials.trialRng(seed_, 7.0)
	var log_ = []
	var all = J.mc_concat(mine, foes)
	var _f1 = func(s = null):
		var _f2 = func(u = null):
			return (J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0) if J.t(J.eq((u.get("side") if u is Dictionary else J.g(u, "side")), s)) else J.eq((u.get("side") if u is Dictionary else J.g(u, "side")), s))
		return J.mc_filter(all, _f2)
	var alive = _f1
	var _f3 = func(t = null):
		return ((J.gi(tacs, (J.m_min_v([t, (float(tacs.size()) if tacs is Array else J.length_(tacs))]) - 1.0)) if J.t(J.gi(PIT_TAC, J.gi(tacs, (J.m_min_v([t, (float(tacs.size()) if tacs is Array else J.length_(tacs))]) - 1.0)))) else "none") if J.call_static("Array", "isArray", [tacs]) else tacs)
	var tacAt = _f3
	var tac = [null]
	tac[0] = J.fcall(tacAt, [1.0])
	var hexd = {}
	var _f4 = func(u_1 = null):
		return ((u_1.get("trK") if u_1 is Dictionary else J.g(u_1, "trK")) if J.t((u_1.get("trK") if u_1 is Dictionary else J.g(u_1, "trK"))) else 1.0)
	var tk = _f4
	var _f5 = func(a = null, _t_1 = null):
		return ((((1.15 if (J.eq((a.get("side") if a is Dictionary else J.g(a, "side")), "p") and J.eq(tac[0], "fury")) else 1.0) * ((1.0 + (0.1 * J.n(J.fcall(tk, [a])))) if J.eq((a.get("tr") if a is Dictionary else J.g(a, "tr")), "venom") else 1.0)) * ((1.0 + (0.25 * J.n(J.fcall(tk, [a])))) if (J.eq((a.get("tr") if a is Dictionary else J.g(a, "tr")), "berserk") and J.lt((a.get("hp") if a is Dictionary else J.g(a, "hp")), J.div(J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))), 2.0))) else 1.0)) * (0.8 if J.gt(J.gi(hexd, J.add((a.get("side") if a is Dictionary else J.g(a, "side")), (a.get("j") if a is Dictionary else J.g(a, "j")))), 0.0) else 1.0))
	var dmgK = _f5
	var _f6 = func(t_2 = null):
		return ((((1.0 - (0.2 * J.n(J.fcall(tk, [t_2])))) if J.eq((t_2.get("tr") if t_2 is Dictionary else J.g(t_2, "tr")), "stalwart") else 1.0) * (0.75 if ((J.eq((t_2.get("side") if t_2 is Dictionary else J.g(t_2, "side")), "p") and J.eq(tac[0], "guard")) and J.eq((t_2.get("role") if t_2 is Dictionary else J.g(t_2, "role")), "vanguard")) else 1.0)) * (1.15 if (J.eq((t_2.get("side") if t_2 is Dictionary else J.g(t_2, "side")), "p") and J.eq(tac[0], "fury")) else 1.0))
	var takeK = _f6
	var lch = L_GameMarks.mkLeech()
	var turn = 1.0
	var _t7 = L_GameWx.wxRule("pit")
	var W = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else {})
	var wx = (not J.t((W.get("nowx") if W is Dictionary else J.g(W, "nowx"))))
	var maxT = ((W.get("turns") if W is Dictionary else J.g(W, "turns")) if ((wx is Array or wx is Dictionary or (wx and wx == wx)) and J.t((W.get("turns") if W is Dictionary else J.g(W, "turns")))) else PIT_TURNS)
	var stopT = (J.m_min_v([maxT, upto]) if J.gt(upto, 0.0) else maxT)
	var _first8 = true
	while true:
		if not _first8:
			turn = J.n(turn) + 1.0
			pass
		_first8 = false
		if not (((J.le(turn, stopT) and J.t(J.length_(J.fcall(alive, ["p"])))) and J.t(J.length_(J.fcall(alive, ["f"]))))):
			break
		tac[0] = J.fcall(tacAt, [turn])
		if (((wx is Array or wx is Dictionary or (wx and wx == wx)) and J.t((W.get("storm") if W is Dictionary else J.g(W, "storm")))) and J.eq(J.mod(turn, L_GameWx.WX_STORM_EVERY), 0.0)):
			var _f9 = func(u_2 = null):
				return J.gt((u_2.get("hp") if u_2 is Dictionary else J.g(u_2, "hp")), 0.0)
			var L_ = J.mc_filter(all, _f9)
			var u_3 = J.gi(L_, J.m_floor((J.n(J.fcall(rnd_, [])) * (float(L_.size()) if L_ is Array else J.length_(L_)))))
			if (u_3 is Array or u_3 is Dictionary or (u_3 and u_3 == u_3)):
				var d = J.m_max_v([1.0, J.m_round((J.n((u_3.get("maxHp") if u_3 is Dictionary else J.g(u_3, "maxHp"))) * J.n(L_GameWx.WX_STORM)))])
				if u_3 is Dictionary: u_3["hp"] = J.m_max_v([1.0, (J.n((u_3.get("hp") if u_3 is Dictionary else J.g(u_3, "hp"))) - J.n(d))])
				else: J.sk(u_3, "hp", J.m_max_v([1.0, (J.n((u_3.get("hp") if u_3 is Dictionary else J.g(u_3, "hp"))) - J.n(d))]))
				J.mc_push(log_, [turn, "Lightning", "hits", (u_3.get("n") if u_3 is Dictionary else J.g(u_3, "n")), d])
				pass
			pass
		for a_1 in J.iter(all):
			if J.le((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp")), 0.0):
				continue
				pass
			var foe = ("f" if J.eq((a_1.get("side") if a_1 is Dictionary else J.g(a_1, "side")), "p") else "p")
			var F = J.fcall(alive, [foe])
			var A_ = J.fcall(alive, [(a_1.get("side") if a_1 is Dictionary else J.g(a_1, "side"))])
			if not J.t((float(F.size()) if F is Array else J.length_(F))):
				break
				pass
			if (J.eq((a_1.get("tr") if a_1 is Dictionary else J.g(a_1, "tr")), "mending") and J.lt((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp")), (a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp")))):
				if a_1 is Dictionary: a_1["hp"] = J.m_min_v([(a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp")), J.add((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp")), J.m_round(((J.n((a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp"))) * 0.05) * J.n(J.fcall(tk, [a_1])))))])
				else: J.sk(a_1, "hp", J.m_min_v([(a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp")), J.add((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp")), J.m_round(((J.n((a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp"))) * 0.05) * J.n(J.fcall(tk, [a_1])))))]))
				pass
			if J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "mender"):
				var _f10 = func(x = null, y = null):
					return (J.div(J.n((x.get("hp") if x is Dictionary else J.g(x, "hp"))), J.n((x.get("maxHp") if x is Dictionary else J.g(x, "maxHp")))) - J.div(J.n((y.get("hp") if y is Dictionary else J.g(y, "hp"))), J.n((y.get("maxHp") if y is Dictionary else J.g(y, "maxHp")))))
				var w = J.gi(J.mc_sort(J.mc_slice(A_), _f10), 0.0)
				if ((w is Array or w is Dictionary or (w and w == w)) and J.lt((w.get("hp") if w is Dictionary else J.g(w, "hp")), (w.get("maxHp") if w is Dictionary else J.g(w, "maxHp")))):
					var h = J.m_round(((J.n((a_1.get("atk") if a_1 is Dictionary else J.g(a_1, "atk"))) * 0.9) * (1.5 if (J.eq((a_1.get("side") if a_1 is Dictionary else J.g(a_1, "side")), "p") and J.eq(tac[0], "mend")) else 1.0)))
					if w is Dictionary: w["hp"] = J.m_min_v([(w.get("maxHp") if w is Dictionary else J.g(w, "maxHp")), J.add((w.get("hp") if w is Dictionary else J.g(w, "hp")), h)])
					else: J.sk(w, "hp", J.m_min_v([(w.get("maxHp") if w is Dictionary else J.g(w, "maxHp")), J.add((w.get("hp") if w is Dictionary else J.g(w, "hp")), h)]))
					J.mc_push(log_, [turn, (a_1.get("n") if a_1 is Dictionary else J.g(a_1, "n")), "heals", (w.get("n") if w is Dictionary else J.g(w, "n")), h])
					continue
					pass
				pass
			var _f11 = func(u_4 = null):
				return J.eq((u_4.get("role") if u_4 is Dictionary else J.g(u_4, "role")), "vanguard")
			var van = J.mc_filter(F, _f11)
			var _f12 = func(x_1 = null, y_1 = null):
				return (J.n((x_1.get("hp") if x_1 is Dictionary else J.g(x_1, "hp"))) - J.n((y_1.get("hp") if y_1 is Dictionary else J.g(y_1, "hp"))))
			var _f13 = func(x_2 = null, y_2 = null):
				return (J.n((x_2.get("hp") if x_2 is Dictionary else J.g(x_2, "hp"))) - J.n((y_2.get("hp") if y_2 is Dictionary else J.g(y_2, "hp"))))
			var t_3 = (J.gi(J.mc_sort(J.mc_slice(F), _f12), 0.0) if (J.eq((a_1.get("side") if a_1 is Dictionary else J.g(a_1, "side")), "p") and J.eq(tac[0], "focus")) else (J.gi(J.mc_sort(J.mc_slice(F), _f13), 0.0) if (J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "striker") or J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "reaper")) else ((van[0] if van is Array and van.size() > 0 else J.gi(van, 0.0)) if J.t((float(van.size()) if van is Array else J.length_(van))) else (F[0] if F is Array and F.size() > 0 else J.gi(F, 0.0)))))
			if (((J.t((float(van.size()) if van is Array else J.length_(van))) and (not J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "striker"))) and (not J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "reaper"))) and not (J.eq((a_1.get("side") if a_1 is Dictionary else J.g(a_1, "side")), "p") and J.eq(tac[0], "focus"))):
				t_3 = (van[0] if van is Array and van.size() > 0 else J.gi(van, 0.0))
				pass
			var d_1 = (((J.n((a_1.get("atk") if a_1 is Dictionary else J.g(a_1, "atk"))) * J.n(J.fcall(dmgK, [a_1, t_3]))) * (0.6 if J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "hexer") else 1.0)) * (1.1 if ((J.eq((a_1.get("side") if a_1 is Dictionary else J.g(a_1, "side")), "p") and J.eq(tac[0], "focus")) and (not J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "mender"))) else 1.0))
			var crit = (J.lt(J.fcall(rnd_, []), 0.25) if J.t(J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "striker")) else J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "striker"))
			if (crit is Array or crit is Dictionary or (crit and crit == crit)):
				d_1 = (J.n(d_1) * 1.8)
				pass
			if (J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "reaper") and J.lt((t_3.get("hp") if t_3 is Dictionary else J.g(t_3, "hp")), (J.n((t_3.get("maxHp") if t_3 is Dictionary else J.g(t_3, "maxHp"))) * 0.3))):
				d_1 = (J.n(d_1) * 2.0)
				pass
			d_1 = J.m_max_v([1.0, J.m_round(((J.n(d_1) * J.n(J.fcall(takeK, [t_3]))) * (0.9 + (J.n(J.fcall(rnd_, [])) * 0.2))))])
			if t_3 is Dictionary: t_3["hp"] = J.m_max_v([0.0, (J.n((t_3.get("hp") if t_3 is Dictionary else J.g(t_3, "hp"))) - J.n(d_1))])
			else: J.sk(t_3, "hp", J.m_max_v([0.0, (J.n((t_3.get("hp") if t_3 is Dictionary else J.g(t_3, "hp"))) - J.n(d_1))]))
			if (J.eq((a_1.get("side") if a_1 is Dictionary else J.g(a_1, "side")), "p") and (lch is Array or lch is Dictionary or (lch and lch == lch))):
				if a_1 is Dictionary: a_1["hp"] = J.m_min_v([(a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp")), J.add((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp")), J.m_round((J.n(d_1) * J.n(lch))))])
				else: J.sk(a_1, "hp", J.m_min_v([(a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp")), J.add((a_1.get("hp") if a_1 is Dictionary else J.g(a_1, "hp")), J.m_round((J.n(d_1) * J.n(lch))))]))
				pass
			if J.eq((a_1.get("role") if a_1 is Dictionary else J.g(a_1, "role")), "hexer"):
				J.si(hexd, J.add((t_3.get("side") if t_3 is Dictionary else J.g(t_3, "side")), (t_3.get("j") if t_3 is Dictionary else J.g(t_3, "j"))), 2.0)
				pass
			J.mc_push(log_, [turn, (a_1.get("n") if a_1 is Dictionary else J.g(a_1, "n")), ("crits" if (crit is Array or crit is Dictionary or (crit and crit == crit)) else "hits"), (t_3.get("n") if t_3 is Dictionary else J.g(t_3, "n")), d_1])
			if J.le((t_3.get("hp") if t_3 is Dictionary else J.g(t_3, "hp")), 0.0):
				J.mc_push(log_, [turn, (t_3.get("n") if t_3 is Dictionary else J.g(t_3, "n")), "falls"])
				pass
			pass
		for k in J.keys(hexd):
			if J.gt(J.gi(hexd, k), 0.0):
				var _o14 = hexd
				var _k15 = k
				var _t16 = J.n(J.gi(_o14, _k15))
				J.si(_o14, _k15, _t16 + -1.0)
				pass
			pass
		pass
	var _f17 = func(s_1 = null):
		var _f18 = func(u_5 = null):
			return J.eq((u_5.get("side") if u_5 is Dictionary else J.g(u_5, "side")), s_1)
		var L__1 = J.mc_filter(all, _f18)
		var _f19 = func(a_2 = null, u_6 = null):
			return J.add(a_2, J.m_max_v([0.0, (u_6.get("hp") if u_6 is Dictionary else J.g(u_6, "hp"))]))
		var _f20 = func(a_3 = null, u_7 = null):
			return J.add(a_3, (u_7.get("maxHp") if u_7 is Dictionary else J.g(u_7, "maxHp")))
		return J.div(J.n(J.mc_reduce(L__1, _f19, 0.0)), J.m_max_v([1.0, J.mc_reduce(L__1, _f20, 0.0)]))
	var hpF = _f17
	var _t25 = (J.length_(J.fcall(alive, ["p"])) > 0.0)
	var _t26 = _t25
	if (_t26 is Array or _t26 is Dictionary or (_t26 and _t26 == _t26)):
		var _t28 = (not J.t(J.length_(J.fcall(alive, ["f"]))))
		var _t29 = _t28
		if not _t29:
			var _t30 = (J.gt(turn, maxT) if J.t(((not not J.t((W.get("turns") if W is Dictionary else J.g(W, "turns")))) if (wx is Array or wx is Dictionary or (wx and wx == wx)) else wx)) else ((not not J.t((W.get("turns") if W is Dictionary else J.g(W, "turns")))) if (wx is Array or wx is Dictionary or (wx and wx == wx)) else wx))
			_t29 = (J.gt(J.fcall(hpF, ["p"]), J.fcall(hpF, ["f"])) if (_t30 is Array or _t30 is Dictionary or (_t30 and _t30 == _t30)) else _t30)
		_t26 = _t29
	var won = _t26
	var _t31 = (not J.t(J.length_(J.fcall(alive, ["p"]))))
	var _t32 = (_t31 if (_t31 is Array or _t31 is Dictionary or (_t31 and _t31 == _t31)) else (not J.t(J.length_(J.fcall(alive, ["f"])))))
	return {"won": won, "turns": (J.n(turn) - 1.0), "log": log_, "mine": mine, "foes": foes, "done": (_t32 if (_t32 is Array or _t32 is Dictionary or (_t32 and _t32 == _t32)) else J.gt(turn, maxT))}

static func pitOpp():
	var P_ = pitSt()
	var t = tourOpp()
	if (t is Array or t is Dictionary or (t and t == t)):
		return t
	if (((J.t((P_.get("ch") if P_ is Dictionary else J.g(P_, "ch"))) and J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.g((P_.get("ch") if P_ is Dictionary else J.g(P_, "ch")), "d"))) and J.lt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.add(J.g((P_.get("ch") if P_ is Dictionary else J.g(P_, "ch")), "d"), 7.0))) and J.t(J.gi(PIT_CHAMPS, J.g((P_.get("ch") if P_ is Dictionary else J.g(P_, "ch")), "i")))):
		return {"k": "rematch", "i": J.g((P_.get("ch") if P_ is Dictionary else J.g(P_, "ch")), "i")}
	var sn = L_GameSpokes.spkPitNemOpp()
	if (sn is Array or sn is Dictionary or (sn and sn == sn)):
		return sn
	var i = pitNext()
	return (null if (i == null) else {"k": "ladder", "i": i})

static func pitOppSize(o = null):
	return (3.0 if ((o is Array or o is Dictionary or (o and o == o)) and (J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "tour") or J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "nem"))) else (pitSize((o.get("i") if o is Dictionary else J.g(o, "i"))) if (o is Array or o is Dictionary or (o and o == o)) else 1.0))

static func pitWhy(uids = null):
	if not (PIT_ON is Array or PIT_ON is Dictionary or (PIT_ON and PIT_ON == PIT_ON)):
		return "off"
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
	if not J.t(pitOpen()):
		return "The Pit is closed."
	if J.t(pitFoughtToday()):
		return "One bout a day. Come back tomorrow."
	var o = pitOpp()
	if not (o is Array or o is Dictionary or (o and o == o)):
		return "You hold the Pit: every champion has fallen."
	var n = pitOppSize(o)
	if ((not J.call_static("Array", "isArray", [uids]) or (not J.eq((float(uids.size()) if uids is Array else J.length_(uids)), n))) or (not J.eq(J.g(J.new_obj("Set", [uids]), "size"), n))):
		return (((("Pick " + J.s(n)) + " fighter") + ("s" if J.gt(n, 1.0) else "")) + ".")
	if (not J.eq(J.length_(pitMine(uids)), n)):
		return "Pick fighters from your army or the Reserve."
	return ""

static func pitBetMax():
	return J.m_floor((J.n((J.g(L_GameData.S, "gold") if J.t(J.g(L_GameData.S, "gold")) else 0.0)) * J.n(PIT_BET_CAP)))

static func pitOdds(mine = null, foes = null, tac = null, salt = null):
	var w = 0.0
	var j = 0.0
	var _first1 = true
	while true:
		if not _first1:
			j = J.n(j) + 1.0
			pass
		_first1 = false
		if not (J.lt(j, PIT_ODDS_N)):
			break
		var _f2 = func(u = null):
			return J.call_static("Object", "assign", [{}, u])
		var _f3 = func(u_1 = null):
			return J.call_static("Object", "assign", [{}, u_1])
		if J.t(J.g(pitSim(J.mc_map(mine, _f2), J.mc_map(foes, _f3), tac, L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.bor(salt, 0.0), j, 3047.0)), "won")):
			w = J.n(w) + 1.0
			pass
		pass
	return J.m_max_v([0.05, J.m_min_v([0.95, J.div(J.n(J.add(w, 0.5)), J.n(J.add(PIT_ODDS_N, 1.0)))])])

static func pitPay(bet = null, p = null):
	return J.m_round(J.div((J.n(bet) * (1.0 - J.n(L_GamePantheon.godHouse()))), J.n(p)))

static func pitFight(uids = null, tac = null, bet = null):
	if J.t(pitWhy(uids)):
		return null
	var P_ = pitSt()
	var o = pitOpp()
	var i = (o.get("i") if o is Dictionary else J.g(o, "i"))
	var _f1 = func(k = null):
		return (k if J.t(J.gi(PIT_TAC, k)) else "none")
	tac = (J.mc_map(tac, _f1) if J.call_static("Array", "isArray", [tac]) else (tac if J.t(J.gi(PIT_TAC, tac)) else "none"))
	bet = J.m_max_v([0.0, J.m_min_v([pitBetMax(), J.m_floor((J.n(bet) if J.t(J.n(bet)) else 0.0))])])
	var mine = pitMine(uids)
	var foes = (L_GameSpokes.spkPitNemFoes(o) if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "nem") else pitChamp(i))
	var sideN = L_GameSpokes.spkPitSides(o, mine, foes)
	if J.t((P_.get("crown") if P_ is Dictionary else J.g(P_, "crown"))):
		var _f2 = func(u = null):
			if u is Dictionary: u["atk"] = J.m_round((J.n((u.get("atk") if u is Dictionary else J.g(u, "atk"))) * J.n(J.add(1.0, PIT_CROWN))))
			else: J.sk(u, "atk", J.m_round((J.n((u.get("atk") if u is Dictionary else J.g(u, "atk"))) * J.n(J.add(1.0, PIT_CROWN)))))
			var _t3 = J.m_round((J.n((u.get("maxHp") if u is Dictionary else J.g(u, "maxHp"))) * J.n(J.add(1.0, PIT_CROWN))))
			if u is Dictionary: u["maxHp"] = _t3
			else: J.sk(u, "maxHp", _t3)
			if u is Dictionary: u["hp"] = _t3
			else: J.sk(u, "hp", _t3)
		J.mc_forEach(mine, _f2)
		pass
	if (not J.eq(L_GameMarks.mkPitFear(), 1.0)):
		var _f4 = func(u_1 = null):
			if u_1 is Dictionary: u_1["atk"] = J.m_max_v([1.0, J.m_round((J.n((u_1.get("atk") if u_1 is Dictionary else J.g(u_1, "atk"))) * J.n(L_GameMarks.mkPitFear())))])
			else: J.sk(u_1, "atk", J.m_max_v([1.0, J.m_round((J.n((u_1.get("atk") if u_1 is Dictionary else J.g(u_1, "atk"))) * J.n(L_GameMarks.mkPitFear())))]))
		J.mc_forEach(foes, _f4)
		pass
	var odds = (pitOdds(mine, foes, tac, i) if (bet is Array or bet is Dictionary or (bet and bet == bet)) else 0.0)
	var res = pitSim(mine, foes, tac, L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.bor((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")), 0.0), i, 2327.0))
	if P_ is Dictionary: P_["day"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(P_, "day", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	L_GamePlayer.tally("pitBouts")
	L_GamePurse.psPitFought(uids)
	var rk = pitRankOf(i)
	var xp = (J.n((PIT_XP_WIN if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))) else PIT_XP_LOSS)) * J.n(L_GameAfter.allyPitK()))
	var _f5 = func(m = null):
		return (m.get("lvl") if m is Dictionary else J.g(m, "lvl"))
	var top = J.m_max_v(J.concat_all([[1.0], J.to_array(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f5))]))
	var ups = 0.0
	for u_2 in J.iter(uids):
		var _f6 = func(x = null):
			return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), u_2)
		var m_1 = J.mc_find(pitPool(), _f6)
		if not (m_1 is Array or m_1 is Dictionary or (m_1 and m_1 == m_1)):
			continue
			pass
		var gain = J.m_round((J.n(L_GameData.mneed((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")))) * J.n(xp)))
		var cap = (top if J.mc_includes(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), m_1) else J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0))
		while ((J.gt(gain, 0.0) and J.lt((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")), cap)) and J.lt((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0))):
			var step = J.m_min_v([gain, J.m_max_v([1.0, (J.n(L_GameData.mneed((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")))) - J.n((m_1.get("xp") if m_1 is Dictionary else J.g(m_1, "xp"))))])])
			gain = (J.n(gain) - J.n(step))
			ups = J.add(ups, L_GamePlayer.minionXp(m_1, step))
			pass
		pass
	var g = 0.0
	var tk = 0.0
	var note = ""
	if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "ladder"):
		if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))):
			if P_ is Dictionary: P_["rank"] = J.add(i, 1.0)
			else: J.sk(P_, "rank", J.add(i, 1.0))
			g = J.m_round((J.n(J.gi(PIT_GOLD, rk)) * (1.0 + (J.mod(i, 6.0) * 0.15))))
			tk = J.gi(PIT_TOK, rk)
			if P_ is Dictionary: P_["beat"] = J.mc_concat(((P_.get("beat") if P_ is Dictionary else J.g(P_, "beat")) if J.t((P_.get("beat") if P_ is Dictionary else J.g(P_, "beat"))) else []), [i])
			else: J.sk(P_, "beat", J.mc_concat(((P_.get("beat") if P_ is Dictionary else J.g(P_, "beat")) if J.t((P_.get("beat") if P_ is Dictionary else J.g(P_, "beat"))) else []), [i]))
			L_GamePlayer.tally("pitWins")
			if (J.eq(J.mod(i, 6.0), 5.0) or J.eq(i, ((float(PIT_CHAMPS.size()) if PIT_CHAMPS is Array else J.length_(PIT_CHAMPS)) - 1.0))):
				L_GamePlayer.tally(("pitRank" + J.s(rk)))
				pass
			var v = J.gi(PIT_VIL, i)
			if (((((((v is Array or v is Dictionary or (v and v == v)) and (not J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined"))) and (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))) and J.eq(J.typeof_(J.fv(L_GameVillages.stand)), "function")) and J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))) and J.t(J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v))) and not J.mc_includes(((P_.get("vb") if P_ is Dictionary else J.g(P_, "vb")) if J.t((P_.get("vb") if P_ is Dictionary else J.g(P_, "vb"))) else []), i)):
				L_GameVillages.stand(v, PIT_VIL_ST, "their champion beaten fairly in the Pit")
				if P_ is Dictionary: P_["vb"] = J.mc_concat(((P_.get("vb") if P_ is Dictionary else J.g(P_, "vb")) if J.t((P_.get("vb") if P_ is Dictionary else J.g(P_, "vb"))) else []), [i])
				else: J.sk(P_, "vb", J.mc_concat(((P_.get("vb") if P_ is Dictionary else J.g(P_, "vb")) if J.t((P_.get("vb") if P_ is Dictionary else J.g(P_, "vb"))) else []), [i]))
				note = (((((" " + J.s(J.g(J.gi(L_GameVillages.VILLAGES, v), "name"))) + " respects a fair fight (+") + J.s(PIT_VIL_ST)) + ")") + (" and its people send two tokens." if J.t(L_GamePurse.psVillageChamp()) else "."))
				pass
			if (J.eq(i, ((float(PIT_CHAMPS.size()) if PIT_CHAMPS is Array else J.length_(PIT_CHAMPS)) - 1.0)) and not J.t((P_.get("crown") if P_ is Dictionary else J.g(P_, "crown")))):
				if P_ is Dictionary: P_["crown"] = 1.0
				else: J.sk(P_, "crown", 1.0)
				note = (J.s(note) + " The Crown of the Pit is yours.")
				pass
			pass
		else:
			L_GamePlayer.tally("pitLosses")
			pass
		pass
	else:
		if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "nem"):
			note = L_GameSpokes.spkPitNemAfter(o, (res.get("won") if res is Dictionary else J.g(res, "won")))
			L_GamePlayer.tally(("pitWins" if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))) else "pitLosses"))
			if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))):
				g = J.m_round((J.n(J.gi(PIT_GOLD, rk)) * 0.5))
				pass
			pass
		else:
			if J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), "rematch"):
				J.del(P_, "ch")
				if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))):
					g = J.m_round((J.n(J.gi(PIT_GOLD, rk)) * 0.5))
					tk = J.gi(PIT_TOK, rk)
					L_GamePlayer.tally("pitWins")
					note = " The rematch is yours."
					pass
				else:
					if P_ is Dictionary: P_["rank"] = J.m_max_v([0.0, (J.n((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank"))) - 1.0)])
					else: J.sk(P_, "rank", J.m_max_v([0.0, (J.n((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank"))) - 1.0)]))
					L_GamePlayer.tally("pitLosses")
					note = " You lose the rematch and a step of the ladder."
					pass
				pass
			else:
				note = tourAfter((res.get("won") if res is Dictionary else J.g(res, "won")))
				if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))):
					L_GamePlayer.tally("pitWins")
					pass
				else:
					L_GamePlayer.tally("pitLosses")
					pass
				pass
	note = J.mc_join(J.mc_filter([sideN, note, L_GameSpokes.spkPitAfter(o, res, uids)], J.builtin("Boolean")), " ")
	L_GameStory.stPitAfter(o, res, uids)
	L_GameMarks.mkPitScars(res, uids)
	if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))):
		var _f7 = func(u_3 = null):
			return J.gt((u_3.get("hp") if u_3 is Dictionary else J.g(u_3, "hp")), 0.0)
		if J.mc_every((res.get("mine") if res is Dictionary else J.g(res, "mine")), _f7):
			L_GamePantheon.deedAt("pit", "clean")
			pass
		if (J.t(L_GameWx.wxIs("snow")) or J.eq(L_GameWx.seasonNow(), "dark")):
			L_GamePantheon.deedAt("pit", "cold")
			pass
		var _f8 = func(u_4 = null):
			return J.eq((u_4.get("tr") if u_4 is Dictionary else J.g(u_4, "tr")), "venom")
		if J.mc_some((res.get("mine") if res is Dictionary else J.g(res, "mine")), _f8):
			L_GamePantheon.deedAt("pit", "venom")
			pass
		var _f9 = func(u_5 = null):
			var _f10 = func(m_2 = null):
				return J.eq((m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid")), u_5)
			return L_GamePantheon.named(J.mc_find(pitPool(), _f10))
		if J.mc_some(uids, _f9):
			L_GamePantheon.deedAt("pit", "named")
			pass
		pass
	var bw = 0.0
	if (bet is Array or bet is Dictionary or (bet and bet == bet)):
		if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))):
			bw = (J.n(pitPay(bet, odds)) - J.n(bet))
			L_GamePlayer.tally("betWins")
			L_GamePantheon.deedAt("pit", "bet")
			pass
		else:
			bw = (-J.n(bet))
			pass
		var _o11 = L_GameData.S
		var _t12 = J.add(J.g(_o11, "gold"), bw)
		J.sk_acc(_o11, "gold", _t12)
		L_GamePlayer.tally("bets")
		pass
	var _o13 = L_GameData.S
	var _t14 = J.add(J.g(_o13, "gold"), g)
	J.sk_acc(_o13, "gold", _t14)
	if P_ is Dictionary: P_["tok"] = J.add(J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0), tk)
	else: J.sk(P_, "tok", J.add(J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0), tk))
	var _f15 = func(u_6 = null):
		return [(u_6.get("n") if u_6 is Dictionary else J.g(u_6, "n")), (u_6.get("hp") if u_6 is Dictionary else J.g(u_6, "hp")), (u_6.get("maxHp") if u_6 is Dictionary else J.g(u_6, "maxHp"))]
	var _f16 = func(u_7 = null):
		return [(u_7.get("n") if u_7 is Dictionary else J.g(u_7, "n")), (u_7.get("hp") if u_7 is Dictionary else J.g(u_7, "hp")), (u_7.get("maxHp") if u_7 is Dictionary else J.g(u_7, "maxHp"))]
	if P_ is Dictionary: P_["last"] = {"i": i, "k": (o.get("k") if o is Dictionary else J.g(o, "k")), "won": (res.get("won") if res is Dictionary else J.g(res, "won")), "turns": (res.get("turns") if res is Dictionary else J.g(res, "turns")), "tac": tac, "g": g, "tk": tk, "ups": ups, "bet": bet, "bw": bw, "note": J.mc_trim(note), "log": J.mc_slice((res.get("log") if res is Dictionary else J.g(res, "log")), (-40.0)), "mine": J.mc_map((res.get("mine") if res is Dictionary else J.g(res, "mine")), _f15), "foes": J.mc_map((res.get("foes") if res is Dictionary else J.g(res, "foes")), _f16)}
	else: J.sk(P_, "last", {"i": i, "k": (o.get("k") if o is Dictionary else J.g(o, "k")), "won": (res.get("won") if res is Dictionary else J.g(res, "won")), "turns": (res.get("turns") if res is Dictionary else J.g(res, "turns")), "tac": tac, "g": g, "tk": tk, "ups": ups, "bet": bet, "bw": bw, "note": J.mc_trim(note), "log": J.mc_slice((res.get("log") if res is Dictionary else J.g(res, "log")), (-40.0)), "mine": J.mc_map((res.get("mine") if res is Dictionary else J.g(res, "mine")), _f15), "foes": J.mc_map((res.get("foes") if res is Dictionary else J.g(res, "foes")), _f16)})
	return (P_.get("last") if P_ is Dictionary else J.g(P_, "last"))

static func pitReroll(uid = null, ti = null):
	var P_ = pitSt()
	var _f1 = func(x = null):
		return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), uid)
	var m = J.mc_find(pitPool(), _f1)
	if ((((((not (PIT_ON is Array or PIT_ON is Dictionary or (PIT_ON and PIT_ON == PIT_ON)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not (m is Array or m is Dictionary or (m and m == m))) or J.lt(J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0), PIT_REROLL)) or not J.t((m.get("traits") if m is Dictionary else J.g(m, "traits")))) or not J.t(J.gi((m.get("traits") if m is Dictionary else J.g(m, "traits")), ti))) or J.eq(J.gi((m.get("traits") if m is Dictionary else J.g(m, "traits")), ti), "commander")):
		return false
	var nt = L_GameSkillsMarket.rollTrait((m.get("traits") if m is Dictionary else J.g(m, "traits")))
	if not (nt is Array or nt is Dictionary or (nt and nt == nt)):
		return false
	J.si((m.get("traits") if m is Dictionary else J.g(m, "traits")), ti, nt)
	var _o2 = P_
	var _t3 = (J.n((_o2.get("tok") if _o2 is Dictionary else J.g(_o2, "tok"))) - J.n(PIT_REROLL))
	if _o2 is Dictionary: _o2["tok"] = _t3
	else: J.sk(_o2, "tok", _t3)
	L_GamePlayer.syncMinion(m)
	L_GamePlayer.tally("pitRerolls")
	return nt

static func pitBodyWhy(i = null):
	var _t10 = null
	if not (PIT_ON is Array or PIT_ON is Dictionary or (PIT_ON and PIT_ON == PIT_ON)):
		_t10 = "off"
	else:
		var _t15 = null
		if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
			_t15 = "Only in town."
		else:
			var _t16 = J.g(pitSt(), "beat")
			var _t18 = null
			if not J.mc_includes((_t16 if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else []), i):
				_t18 = "Beat this champion first."
			else:
				var _t19 = J.g(pitSt(), "bodies")
				_t18 = ("Their body is already yours." if J.mc_includes((_t19 if (_t19 is Array or _t19 is Dictionary or (_t19 and _t19 == _t19)) else []), i) else ((("It takes " + J.s(PIT_BODY)) + " tokens.") if J.lt(J.bor(J.g(pitSt(), "tok"), 0.0), PIT_BODY) else ("Your army and the Reserve are full." if (not J.t(L_GamePhasesTown.reserveRoom()) and J.ge(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots())) else "")))
			_t15 = _t18
		_t10 = _t15
	return _t10

static func pitBody(i = null):
	if J.t(pitBodyWhy(i)):
		return null
	var P_ = pitSt()
	var C = J.gi(PIT_CHAMPS, i)
	var _f1 = func(a = null, b = null):
		return (((J.n((b.get("atk") if b is Dictionary else J.g(b, "atk"))) * 2.0) + J.div(J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp"))), 4.0)) - ((J.n((a.get("atk") if a is Dictionary else J.g(a, "atk"))) * 2.0) + J.div(J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))), 4.0)))
	var f = J.gi(J.mc_sort(pitChamp(i), _f1), 0.0)
	var I = pitKindInfo((f.get("kind") if f is Dictionary else J.g(f, "kind")))
	var _o2 = L_GameData.S
	var _t3 = J.n((_o2.get("uid") if _o2 is Dictionary else J.g(_o2, "uid")))
	if _o2 is Dictionary: _o2["uid"] = _t3 + 1.0
	else: J.sk(_o2, "uid", _t3 + 1.0)
	var m = {"uid": (_t3 + 1.0), "armed": false, "eq": null, "nick": L_GameRuns.freeNick(), "name": (f.get("kind") if f is Dictionary else J.g(f, "kind")), "kind": (f.get("kind") if f is Dictionary else J.g(f, "kind")), "role": (I.get("role") if I is Dictionary else J.g(I, "role")), "rankI": (I.get("rankI") if I is Dictionary else J.g(I, "rankI")), "lvl": J.m_min_v([J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0), (C[2] if C is Array and C.size() > 2 else J.gi(C, 2.0))]), "xp": 0.0, "boss": false, "elite": true, "hf": (I.get("hf") if I is Dictionary else J.g(I, "hf")), "af": (I.get("af") if I is Dictionary else J.g(I, "af")), "hp": 1.0, "maxHp": null, "atk": 0.0, "stage": 0.0, "traits": [L_GameSkillsMarket.rollTrait([])], "pit": i}
	if m is Dictionary: m["lvl0"] = (m.get("lvl") if m is Dictionary else J.g(m, "lvl"))
	else: J.sk(m, "lvl0", (m.get("lvl") if m is Dictionary else J.g(m, "lvl")))
	L_GameStory.stAdd(m, "rp", (C[0] if C is Array and C.size() > 0 else J.gi(C, 0.0)))
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
	else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
	if J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()):
		J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)
		pass
	else:
		J.mc_push((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), m)
		pass
	var _o4 = P_
	var _t5 = (J.n((_o4.get("tok") if _o4 is Dictionary else J.g(_o4, "tok"))) - J.n(PIT_BODY))
	if _o4 is Dictionary: _o4["tok"] = _t5
	else: J.sk(_o4, "tok", _t5)
	if P_ is Dictionary: P_["bodies"] = J.mc_concat(((P_.get("bodies") if P_ is Dictionary else J.g(P_, "bodies")) if J.t((P_.get("bodies") if P_ is Dictionary else J.g(P_, "bodies"))) else []), [i])
	else: J.sk(P_, "bodies", J.mc_concat(((P_.get("bodies") if P_ is Dictionary else J.g(P_, "bodies")) if J.t((P_.get("bodies") if P_ is Dictionary else J.g(P_, "bodies"))) else []), [i]))
	L_GamePlayer.tally("pitBodies")
	L_GamePantheon.vowSpoke("raise")
	return m

static func pitFix(g = null):
	if not J.has_key(g, "pit"):
		return null
	var p = (g.get("pit") if g is Dictionary else J.g(g, "pit"))
	if (not (p is Array or p is Dictionary or (p and p == p)) or (not J.eq(J.typeof_(p), "object"))):
		J.del(g, "pit")
		return null
	var _f1 = func(a = null):
		var _f2 = func(x = null):
			return J.bor(x, 0.0)
		var _f3 = func(x_1 = null):
			return (J.lt(x_1, (float(PIT_CHAMPS.size()) if PIT_CHAMPS is Array else J.length_(PIT_CHAMPS))) if J.t(J.ge(x_1, 0.0)) else J.ge(x_1, 0.0))
		return (J.concat_all([J.to_array(J.new_obj("Set", [J.mc_filter(J.mc_map(a, _f2), _f3)]))]) if J.call_static("Array", "isArray", [a]) else [])
	var ix = _f1
	var o = {"rank": J.m_max_v([0.0, J.m_min_v([(float(PIT_CHAMPS.size()) if PIT_CHAMPS is Array else J.length_(PIT_CHAMPS)), J.bor((p.get("rank") if p is Dictionary else J.g(p, "rank")), 0.0)])]), "tok": J.m_max_v([0.0, J.bor((p.get("tok") if p is Dictionary else J.g(p, "tok")), 0.0)])}
	if ((p.get("day") if p is Dictionary else J.g(p, "day")) != null):
		if o is Dictionary: o["day"] = J.bor((p.get("day") if p is Dictionary else J.g(p, "day")), 0.0)
		else: J.sk(o, "day", J.bor((p.get("day") if p is Dictionary else J.g(p, "day")), 0.0))
		pass
	var b = J.fcall(ix, [(p.get("beat") if p is Dictionary else J.g(p, "beat"))])
	var _f4 = func(i = null):
		return J.mc_includes(b, i)
	var bo = J.mc_filter(J.fcall(ix, [(p.get("bodies") if p is Dictionary else J.g(p, "bodies"))]), _f4)
	if J.t((float(b.size()) if b is Array else J.length_(b))):
		if o is Dictionary: o["beat"] = b
		else: J.sk(o, "beat", b)
		pass
	if J.t((float(bo.size()) if bo is Array else J.length_(bo))):
		if o is Dictionary: o["bodies"] = bo
		else: J.sk(o, "bodies", bo)
		pass
	if ((J.t((p.get("last") if p is Dictionary else J.g(p, "last"))) and J.eq(J.typeof_((p.get("last") if p is Dictionary else J.g(p, "last"))), "object")) and J.t(J.gi(PIT_CHAMPS, J.g((p.get("last") if p is Dictionary else J.g(p, "last")), "i")))):
		if o is Dictionary: o["last"] = (p.get("last") if p is Dictionary else J.g(p, "last"))
		else: J.sk(o, "last", (p.get("last") if p is Dictionary else J.g(p, "last")))
		pass
	if J.t((p.get("crown") if p is Dictionary else J.g(p, "crown"))):
		if o is Dictionary: o["crown"] = 1.0
		else: J.sk(o, "crown", 1.0)
		pass
	var vb = J.fcall(ix, [(p.get("vb") if p is Dictionary else J.g(p, "vb"))])
	if J.t((float(vb.size()) if vb is Array else J.length_(vb))):
		if o is Dictionary: o["vb"] = vb
		else: J.sk(o, "vb", vb)
		pass
	if ((p.get("exD") if p is Dictionary else J.g(p, "exD")) != null):
		if o is Dictionary: o["exD"] = J.bor((p.get("exD") if p is Dictionary else J.g(p, "exD")), 0.0)
		else: J.sk(o, "exD", J.bor((p.get("exD") if p is Dictionary else J.g(p, "exD")), 0.0))
		pass
	var ex = p.get("ex") if p is Dictionary else null   # today's exhibition bet, shown until the day ends (was lost on load)
	if ex is Dictionary and J.t(J.gi(PIT_CHAMPS, ex.get("a"))) and J.t(J.gi(PIT_CHAMPS, ex.get("b"))):
		o["ex"] = {"a": J.n(ex.get("a")), "b": J.n(ex.get("b")), "side": J.bor(ex.get("side"), 0.0), "won": not not J.t(ex.get("won")), "bet": J.bor(ex.get("bet"), 0.0), "d": J.bor(ex.get("d"), 0.0)}
	if (J.t((p.get("ch") if p is Dictionary else J.g(p, "ch"))) and J.t(J.gi(PIT_CHAMPS, J.g((p.get("ch") if p is Dictionary else J.g(p, "ch")), "i")))):
		if o is Dictionary: o["ch"] = {"d": J.bor(J.g((p.get("ch") if p is Dictionary else J.g(p, "ch")), "d"), 0.0), "i": J.bor(J.g((p.get("ch") if p is Dictionary else J.g(p, "ch")), "i"), 0.0)}
		else: J.sk(o, "ch", {"d": J.bor(J.g((p.get("ch") if p is Dictionary else J.g(p, "ch")), "d"), 0.0), "i": J.bor(J.g((p.get("ch") if p is Dictionary else J.g(p, "ch")), "i"), 0.0)})
		pass
	L_GameFights.pitStepFix(p, o)
	if J.t((p.get("hfl") if p is Dictionary else J.g(p, "hfl"))):
		if o is Dictionary: o["hfl"] = 1.0
		else: J.sk(o, "hfl", 1.0)
		pass
	if J.call_static("Array", "isArray", [(p.get("du") if p is Dictionary else J.g(p, "du"))]):
		if o is Dictionary: o["du"] = (p.get("du") if p is Dictionary else J.g(p, "du"))
		else: J.sk(o, "du", (p.get("du") if p is Dictionary else J.g(p, "du")))
		pass
	L_GameSpokes.spkPitFix(p, o)
	var _f5 = func(x_2 = null):
		return (J.eq(x_2, (-1.0)) if J.t(J.eq(x_2, (-1.0))) else J.gi(PIT_CHAMPS, x_2))
	if (((J.t((p.get("tour") if p is Dictionary else J.g(p, "tour"))) and J.call_static("Array", "isArray", [J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "b")])) and J.mc_includes([1.0, 2.0, 4.0, 8.0], J.length_(J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "b")))) and J.mc_every(J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "b"), _f5)):
		if o is Dictionary: o["tour"] = {"d": J.bor(J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "d"), 0.0), "b": J.mc_slice(J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "b")), "r": J.m_max_v([0.0, J.m_min_v([3.0, J.bor(J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "r"), 0.0)])]), "out": (not not J.t(J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "out"))), "won": (not not J.t(J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "won")))}
		else: J.sk(o, "tour", {"d": J.bor(J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "d"), 0.0), "b": J.mc_slice(J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "b")), "r": J.m_max_v([0.0, J.m_min_v([3.0, J.bor(J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "r"), 0.0)])]), "out": (not not J.t(J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "out"))), "won": (not not J.t(J.g((p.get("tour") if p is Dictionary else J.g(p, "tour")), "won")))})
		pass
	if g is Dictionary: g["pit"] = o
	else: J.sk(g, "pit", o)

static func pitDawn():
	if ((not (PIT_ON is Array or PIT_ON is Dictionary or (PIT_ON and PIT_ON == PIT_ON)) or not J.t((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")))) or not J.t(pitOpen())):
		return ""
	var P_ = (L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit"))
	var m = ""
	if (J.t((P_.get("ch") if P_ is Dictionary else J.g(P_, "ch"))) and J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.add(J.g((P_.get("ch") if P_ is Dictionary else J.g(P_, "ch")), "d"), 7.0))):
		J.del(P_, "ch")
		if P_ is Dictionary: P_["rank"] = J.m_max_v([0.0, (J.n((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank"))) - 1.0)])
		else: J.sk(P_, "rank", J.m_max_v([0.0, (J.n((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank"))) - 1.0)]))
		L_GamePlayer.tally("pitDeclined")
		m = "You never answered the rematch: a step down the Pit's ladder."
		pass
	var sd = (J.mod((J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0), 25.0) + 1.0)
	if ((J.eq(sd, PIT_TOUR_DAY) and J.ge((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank")), PIT_TOUR_RANK)) and not (J.t((P_.get("tour") if P_ is Dictionary else J.g(P_, "tour"))) and J.eq(J.g((P_.get("tour") if P_ is Dictionary else J.g(P_, "tour")), "d"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		if P_ is Dictionary: P_["tour"] = tourDraw()
		else: J.sk(P_, "tour", tourDraw())
		m = (((J.s(m) + " ") if (m is Array or m is Dictionary or (m and m == m)) else "") + "The Pit's tournament begins today: eight teams, three days, 3v3.")
		L_GamePlayer.tally("tours")
		pass
	else:
		if (J.t((P_.get("tour") if P_ is Dictionary else J.g(P_, "tour"))) and J.gt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.add(J.g((P_.get("tour") if P_ is Dictionary else J.g(P_, "tour")), "d"), 2.0))):
			J.del(P_, "tour")
			pass
	if ((((not J.t((P_.get("tour") if P_ is Dictionary else J.g(P_, "tour"))) and not J.t((P_.get("ch") if P_ is Dictionary else J.g(P_, "ch")))) and J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0), 0.0)) and J.gt((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank")), 0.0)) and J.lt((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank")), (float(PIT_CHAMPS.size()) if PIT_CHAMPS is Array else J.length_(PIT_CHAMPS)))):
		if P_ is Dictionary: P_["ch"] = {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "i": (J.n((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank"))) - 1.0)}
		else: J.sk(P_, "ch", {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "i": (J.n((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank"))) - 1.0)})
		m = ((((J.s(m) + " ") if (m is Array or m is Dictionary or (m and m == m)) else "") + J.s(J.gi(J.gi(PIT_CHAMPS, J.g((P_.get("ch") if P_ is Dictionary else J.g(P_, "ch")), "i")), 0.0))) + " calls you back to the Pit for a rematch this week.")
		pass
	return m

static func pitDecline():
	var P_ = pitSt()
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t((P_.get("ch") if P_ is Dictionary else J.g(P_, "ch")))):
		return false
	J.del(P_, "ch")
	if P_ is Dictionary: P_["rank"] = J.m_max_v([0.0, (J.n((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank"))) - 1.0)])
	else: J.sk(P_, "rank", J.m_max_v([0.0, (J.n((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank"))) - 1.0)]))
	L_GamePlayer.tally("pitDeclined")
	return true

static func tourDraw():
	var P_ = pitSt()
	var N = (float(PIT_CHAMPS.size()) if PIT_CHAMPS is Array else J.length_(PIT_CHAMPS))
	var lo = J.m_max_v([0.0, (J.n((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank"))) - 4.0)])
	var hi = J.m_min_v([(J.n(N) - 1.0), J.add(lo, 6.0)])
	lo = J.m_max_v([0.0, (J.n(hi) - 6.0)])
	var L_ = []
	var i = lo
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.le(i, hi)):
			break
		J.mc_push(L_, i)
		pass
	var i_1 = ((float(L_.size()) if L_ is Array else J.length_(L_)) - 1.0)
	var _first2 = true
	while true:
		if not _first2:
			i_1 = J.n(i_1) + -1.0
			pass
		_first2 = false
		if not (J.gt(i_1, 0.0)):
			break
		var j = J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), i_1, 1802.0), J.add(i_1, 1.0))
		var _t3 = [J.gi(L_, j), J.gi(L_, i_1)]
		J.si(L_, i_1, (_t3[0] if _t3 is Array and _t3.size() > 0 else J.gi(_t3, 0.0)))
		J.si(L_, j, (_t3[1] if _t3 is Array and _t3.size() > 1 else J.gi(_t3, 1.0)))
		pass
	return {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "b": J.mc_concat([(-1.0)], J.mc_slice(L_, 0.0, 7.0)), "r": 0.0, "out": false, "won": false}

static func tourOpp():
	var P_ = ((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)
	var T_ = ((P_.get("tour") if P_ is Dictionary else J.g(P_, "tour")) if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else P_)
	if (((not (T_ is Array or T_ is Dictionary or (T_ and T_ == T_)) or J.t((T_.get("out") if T_ is Dictionary else J.g(T_, "out")))) or J.t((T_.get("won") if T_ is Dictionary else J.g(T_, "won")))) or (not J.eq((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.add((T_.get("d") if T_ is Dictionary else J.g(T_, "d")), (T_.get("r") if T_ is Dictionary else J.g(T_, "r")))))):
		return null
	var i = J.gi((T_.get("b") if T_ is Dictionary else J.g(T_, "b")), J.bxor(J.mc_indexOf((T_.get("b") if T_ is Dictionary else J.g(T_, "b")), (-1.0)), 1.0))
	return ({"k": "tour", "i": i, "r": (T_.get("r") if T_ is Dictionary else J.g(T_, "r"))} if J.t(J.gi(PIT_CHAMPS, i)) else null)

static func tourAfter(won = null):
	var T_ = J.g(pitSt(), "tour")
	if not (T_ is Array or T_ is Dictionary or (T_ and T_ == T_)):
		return ""
	var b = (T_.get("b") if T_ is Dictionary else J.g(T_, "b"))
	var next = []
	var p = 0.0
	var _first1 = true
	while true:
		if not _first1:
			p = J.add(p, 2.0)
			pass
		_first1 = false
		if not (J.lt(p, (float(b.size()) if b is Array else J.length_(b)))):
			break
		var a = J.gi(b, p)
		var c = J.gi(b, J.add(p, 1.0))
		if (J.eq(a, (-1.0)) or J.eq(c, (-1.0))):
			J.mc_push(next, ((-1.0) if (won is Array or won is Dictionary or (won and won == won)) else (c if J.eq(a, (-1.0)) else a)))
			pass
		else:
			var _f2 = func(u = null):
				return J.call_static("Object", "assign", [u, {"side": "p"}])
			var res = pitSim(J.mc_map(pitChamp(a), _f2), pitChamp(c), "none", L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), a, c, 1803.0))
			J.mc_push(next, (a if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))) else c))
			pass
		pass
	if T_ is Dictionary: T_["b"] = next
	else: J.sk(T_, "b", next)
	var _o3 = T_
	var _t4 = J.n((_o3.get("r") if _o3 is Dictionary else J.g(_o3, "r")))
	if _o3 is Dictionary: _o3["r"] = _t4 + 1.0
	else: J.sk(_o3, "r", _t4 + 1.0)
	if not (won is Array or won is Dictionary or (won and won == won)):
		if T_ is Dictionary: T_["out"] = true
		else: J.sk(T_, "out", true)
		return "You are out of the tournament."
	if J.eq((float(next.size()) if next is Array else J.length_(next)), 1.0):
		if T_ is Dictionary: T_["won"] = true
		else: J.sk(T_, "won", true)
		var P_ = pitSt()
		var tk = L_GameWx.wxK("pit", "tour", 1.0)
		var tt = J.m_round((J.n(PIT_TOUR_TOK) * J.n(tk)))
		if P_ is Dictionary: P_["tok"] = J.add(J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0), tt)
		else: J.sk(P_, "tok", J.add(J.bor((P_.get("tok") if P_ is Dictionary else J.g(P_, "tok")), 0.0), tt))
		var g = J.m_round((((J.n(PIT_TOUR_GOLD) * (1.0 + J.div(J.n((P_.get("rank") if P_ is Dictionary else J.g(P_, "rank"))), 10.0))) * J.n(tk)) * J.n(L_GameMarks.mkTourGold())))
		L_GameMarks.mkRuneGift(null, "the tournament's prize", 112.0)
		var _o5 = L_GameData.S
		var _t6 = J.add(J.g(_o5, "gold"), g)
		J.sk_acc(_o5, "gold", _t6)
		L_GamePlayer.tally("tourWins")
		return (((((((("You win the tournament: +" + J.s(tt)) + " tokens, +") + J.s(g)) + " gold") + (" (High Sun crowds)" if J.gt(tk, 1.0) else "")) + ".") + J.s(L_GamePurse.psTour())) + J.s(L_GameSpokes.spkTourDread()))
	return (("Through to the " + ("final" if J.eq((float(next.size()) if next is Array else J.length_(next)), 2.0) else "semi-final")) + ".")

static func pitExhibit():
	var a = J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 231.0), (float(PIT_CHAMPS.size()) if PIT_CHAMPS is Array else J.length_(PIT_CHAMPS)))
	var b = J.mod(J.add(J.add(a, 1.0), J.mod(L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 232.0), ((float(PIT_CHAMPS.size()) if PIT_CHAMPS is Array else J.length_(PIT_CHAMPS)) - 1.0))), (float(PIT_CHAMPS.size()) if PIT_CHAMPS is Array else J.length_(PIT_CHAMPS)))
	return [J.m_min_v([a, b]), J.m_max_v([a, b])]

static func pitExOdds():
	var _d1 = pitExhibit()
	var a = (_d1[0] if _d1 is Array and _d1.size() > 0 else J.gi(_d1, 0.0))
	var b = (_d1[1] if _d1 is Array and _d1.size() > 1 else J.gi(_d1, 1.0))
	var _f2 = func(u = null):
		return J.call_static("Object", "assign", [u, {"side": "p"}])
	return pitOdds(J.mc_map(pitChamp(a), _f2), pitChamp(b), "none", J.add((J.n(a) * 31.0), b))

static func pitExBet(side = null, bet = null):
	var P_ = pitSt()
	if (((not (PIT_ON is Array or PIT_ON is Dictionary or (PIT_ON and PIT_ON == PIT_ON)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(pitOpen())) or J.eq((P_.get("exD") if P_ is Dictionary else J.g(P_, "exD")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))):
		return null
	bet = J.m_floor((J.n(bet) if J.t(J.n(bet)) else 0.0))
	if (J.lt(bet, 1.0) or J.gt(bet, pitBetMax())):
		return null
	var _d1 = pitExhibit()
	var a = (_d1[0] if _d1 is Array and _d1.size() > 0 else J.gi(_d1, 0.0))
	var b = (_d1[1] if _d1 is Array and _d1.size() > 1 else J.gi(_d1, 1.0))
	var p = pitExOdds()
	var _f2 = func(u = null):
		return J.call_static("Object", "assign", [u, {"side": "p"}])
	var res = pitSim(J.mc_map(pitChamp(a), _f2), pitChamp(b), "none", L_GameRivalTrials.dayHash((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), a, b, 233.0))
	var win = J.eq((0.0 if J.t((res.get("won") if res is Dictionary else J.g(res, "won"))) else 1.0), J.bor(side, 0.0))
	var q = ((1.0 - J.n(p)) if (side is Array or side is Dictionary or (side and side == side)) else p)
	var d = ((J.n(pitPay(bet, q)) - J.n(bet)) if (win is Array or win is Dictionary or (win and win == win)) else (-J.n(bet)))
	var _o3 = L_GameData.S
	var _t4 = J.add(J.g(_o3, "gold"), d)
	J.sk_acc(_o3, "gold", _t4)
	if P_ is Dictionary: P_["exD"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(P_, "exD", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	L_GamePlayer.tally("bets")
	if (win is Array or win is Dictionary or (win and win == win)):
		L_GamePlayer.tally("betWins")
		pass
	if P_ is Dictionary: P_["ex"] = {"a": a, "b": b, "side": J.bor(side, 0.0), "won": (res.get("won") if res is Dictionary else J.g(res, "won")), "bet": bet, "d": d}
	else: J.sk(P_, "ex", {"a": a, "b": b, "side": J.bor(side, 0.0), "won": (res.get("won") if res is Dictionary else J.g(res, "won")), "bet": bet, "d": d})
	return (P_.get("ex") if P_ is Dictionary else J.g(P_, "ex"))

