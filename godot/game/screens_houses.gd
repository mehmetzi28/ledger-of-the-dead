# B6: the town houses (Pit, crypt, Library, Temple) and the dawn page as boards: the choice first, what it means on hover
# or on the picked one's card. This is the rules side: it gathers what the client draws (scripts/screens_houses.gd). The
# numbers and rules are the web pages' (ui_town.gd); every press is one of theirs, but for mkpick "appr|i" (whose card is
# open), "node|id", "body|i", "god|id" and the two reports' "ptlog|1", "crlog|1", which only open something.
class_name L_ScreensHouses
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameAppr = preload("res://game/game_appr.gd")
const L_GameBoard = preload("res://game/game_board.gd")
const L_GameCrypt = preload("res://game/game_crypt.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameFights = preload("res://game/game_fights.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameMarks = preload("res://game/game_marks.gd")
const L_GamePack = preload("res://game/game_pack.gd")
const L_GamePantheon = preload("res://game/game_pantheon.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePit = preload("res://game/game_pit.gd")
const L_GamePurse = preload("res://game/game_purse.gd")
const L_GameResearch = preload("res://game/game_research.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameSpokes = preload("res://game/game_spokes.gd")
const L_GameWorkshop = preload("res://game/game_workshop.gd")
const L_GameWx = preload("res://game/game_wx.gd")
const L_PageReader = preload("res://game/page_reader.gd")
const L_Screens = preload("res://game/screens.gd")
const L_ScreensArmy = preload("res://game/screens_army.gd")
const L_ScreensHero = preload("res://game/screens_hero.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
const L_UiPanels = preload("res://game/ui_panels.gd")
const L_UiScreens = preload("res://game/ui_screens.gd")
const L_UiTown = preload("res://game/ui_town.gd")
@warning_ignore_restore("shadowed_global_identifier")

const DIG := 99.0   # crsel's number for the place where the next room is dug (the web page reads it as the last room)

static func _ui(k: String) -> Variant:
	return J.g(L_UiIcons.ui, k)

static func tx(s) -> String:
	return L_Screens.tx(s)

static func _S(k: String) -> Variant:
	return J.g(L_Screens.S(), k)

static func _n(v) -> float:
	return L_Screens._n0(v)

static func _list(v) -> Array:
	return J.to_array(v) if J.t(v) else []

static func _town() -> bool:
	return J.eq(_S("mode"), "town")

static func _open(sec: String) -> bool:   # a report folded out
	return J.t(_ui("mkp")) and J.eq(J.gi(_ui("mkp"), sec), "1")

static func _by_power(l) -> Array:
	return J.to_array(J.mc_sort(l, func(a = null, b = null): return J.n(L_GamePhasesTown.mPower(b)) - J.n(L_GamePhasesTown.mPower(a))))

static func _face(m, a: String, k: String, tip := "") -> Dictionary:   # a minion that presses something
	var f := L_ScreensArmy._face(m)
	f["a"] = a
	f["k"] = k
	f["tip"] = f.name + ", " + f.title + " · " + tx("Lv") + " " + str(f.lvl) + " · " + f.role_l + ("\n" + tip if tip != "" else "")
	return f

static func _kind_ic(kind, rank) -> Dictionary:
	return L_Screens._ic(L_UiIcons.ico(kind, rank))

# ------------------------------------------------------------------ the Bone Pit: the ladder, the bout face to face, the exhibition, what tokens buy
static func pit_html() -> String:
	if not J.t(L_GamePit.PIT_ON) or not _town() or not J.t(L_GamePit.pitOpen()): return ""
	var P_ = L_GamePit.pitSt()
	var O = L_GamePit.pitOpp()
	var next = L_GamePit.pitNext()
	var ch: Array = L_GamePit.PIT_CHAMPS
	var o := {"title": tx("The Bone Pit"), "tok": _n(J.g(P_, "tok")), "tok_t": tx("Pit tokens"),
		"q": tx("Once a day your dead fight another keeper's champions here, at their real stats. You give one order before the bout; the hero does not fight. Nothing shatters in the Pit. A win climbs the ladder of thirty champions and pays gold, Pit Tokens and Pit XP; a loss pays a little XP. Tokens buy a trait reroll (" + J.s(L_GamePit.PIT_REROLL) + ") or a beaten champion's body (" + J.s(L_GamePit.PIT_BODY) + ").")}
	# the ladder: five ranks of six champions
	var at := int(J.n(next)) if next != null else ch.size()
	o["ladder"] = []
	for r in L_GamePit.PIT_RANKS.size():
		var done := clampi(at - r * 6, 0, 6)
		o.ladder.append({"ri": r, "n": done, "on": at >= r * 6 and (at < r * 6 + 6 or r == L_GamePit.PIT_RANKS.size() - 1), "tip": tx(L_GamePit.PIT_RANKS[r]) + " " + str(done) + "/6"})
	o["at"] = tx("Champion of the Pit") if next == null else tx(L_GamePit.PIT_RANKS[mini(4, at / 6)]) + " " + str(at % 6 + 1) + "/6"
	if J.t(J.g(P_, "crown")): o["crown"] = tx("The Crown of the Pit: your fighters are " + J.s(J.m_round(J.n(L_GamePit.PIT_CROWN) * 100.0)) + "% stronger here.")
	if J.t(J.g(P_, "last")): o["last"] = _pit_last(J.g(P_, "last"))
	var tour = J.g(P_, "tour")
	if J.t(tour) and not J.t(J.g(tour, "out")) and not J.t(J.g(tour, "won")) and _n(_S("day")) <= _n(J.g(tour, "d")) + 2.0:
		o["tour"] = {"t": tx("Tournament") + " · " + tx(["quarter-finals", "semi-finals", "final"][mini(2, int(_n(J.g(tour, "r"))))]),
			"who": _list(J.g(tour, "b")).map(func(x): return {"me": J.eq(x, -1.0), "n": tx("You") if J.eq(x, -1.0) else tx(ch[int(J.n(x))][0])})}
	if J.t(O) and J.eq(J.g(O, "k"), "rematch"):
		o["rem"] = {"t": tx(J.s(ch[int(J.n(J.g(O, "i")))][0]) + " calls you back for a rematch (until day " + J.s(J.add(J.g(J.g(P_, "ch"), "d"), 6.0)) + ")."), "btn": {"a": "pitdecl", "k": null, "on": true, "label": tx("Decline (a step down)")}}
	if J.t(L_GameFights.pitStepSt()):
		var st := _pit_step()
		if not st.is_empty(): o["step"] = st
	elif J.t(O): o["bout"] = _pit_bout(O)
	o["ex"] = _pit_ex(P_)
	_pit_valley(o, P_)
	_pit_shop(o, P_)
	return L_ScreensArmy._done("ptboard", o)

static func _pit_last(L_) -> Dictionary:
	var won := J.t(J.g(L_, "won"))
	var t := ("You beat " if won else "You lost to ") + J.s(L_GamePit.PIT_CHAMPS[int(J.n(J.g(L_, "i")))][0]) + " in " + J.s(J.g(L_, "turns")) + " turn" + ("" if J.eq(J.g(L_, "turns"), 1.0) else "s")
	if won: t += ": +" + J.s(J.g(L_, "g")) + " gold, +" + J.s(J.g(L_, "tk")) + " tokens"
	if J.t(J.g(L_, "ups")): t += ", " + J.s(J.g(L_, "ups")) + " level" + ("s" if J.n(J.g(L_, "ups")) > 1.0 else "") + " gained"
	t += "."
	if J.t(J.g(L_, "bet")): t += " Your bet of " + J.s(J.g(L_, "bet")) + " gold " + ("pays " + J.s(J.add(J.g(L_, "bw"), J.g(L_, "bet"))) + "." if _n(J.g(L_, "bw")) > 0.0 else "is lost.")
	if J.t(J.g(L_, "note")): t += " " + J.s(J.g(L_, "note"))
	var o := {"won": won, "m": L_ScreensHero._words(t), "h": tx("Last bout")}
	return _log(o, "ptlog", tx("The bout, blow by blow"), _list(J.g(L_, "log")).map(func(x): return "Turn " + J.s(x[0]) + ": " + _blow(x)))

static func _blow(x) -> String:
	return J.s(x[1]) + " " + ("falls" if J.eq(x[2], "falls") else J.s(x[2]) + " " + J.s(x[3]) + " for " + J.s(x[4]))

static func _log(o: Dictionary, sec: String, tip: String, lines: Array) -> Dictionary:   # a report's lines, folded until its row is pressed
	if lines.is_empty(): return o
	var open := _open(sec)
	o["a"] = "mkpick"
	o["k"] = sec + ("|0" if open else "|1")
	o["tip"] = tip
	o["open"] = open
	if open: o["log"] = lines.map(func(l): return tx(l))
	return o

static func _foes(F) -> Array:
	return _list(F).map(func(f):
		var I = L_GamePit.pitKindInfo(J.g(f, "kind"))
		var role := J.s(J.g(f, "role"))
		return {"ic": _kind_ic(J.g(f, "kind"), J.g(I, "rankI")), "name": tx(J.g(f, "kind")), "role": role, "atk": _n(J.g(f, "atk")), "hp": _n(J.g(f, "maxHp")),
			"tr": tx(J.gi(L_GamePit.PIT_TR, J.g(f, "tr"))) if J.t(J.g(f, "tr")) else "",
			"tip": tx(J.g(f, "kind")) + "\n" + tx(J.g(J.gi(L_GameData.ROLES, role), "label")) + " · " + tx("ATK") + " " + J.s(J.g(f, "atk")) + " · " + tx("HP") + " " + J.s(J.g(f, "maxHp")) + ("\n" + tx(J.gi(L_GamePit.PIT_TR, J.g(f, "tr"))) if J.t(J.g(f, "tr")) else "")})

static func _pit_tacs(a: String, cur: String) -> Array:
	return J.keys(L_GamePit.PIT_TAC).map(func(k): return {"a": a, "k": J.s(k), "g": J.s(k), "on": true, "sel": J.s(k) == cur, "name": tx(J.g(J.gi(L_GamePit.PIT_TAC, k), "name")), "tip": tx(J.g(J.gi(L_GamePit.PIT_TAC, k), "name")) + "\n" + tx(J.g(J.gi(L_GamePit.PIT_TAC, k), "d"))})

static func _pit_bout(O) -> Dictionary:   # your side against theirs, who can go in, the order, the bet
	var i = J.g(O, "i")
	var nem := J.eq(J.g(O, "k"), "nem")
	var N = J.gi(L_GameSpokes.spkPitNems(), J.g(O, "j")) if nem else null
	var C = [J.g(N, "name"), null, J.g(N, "lvl")] if nem else L_GamePit.PIT_CHAMPS[int(J.n(i))]
	var n := int(J.n(L_GamePit.pitOppSize(O)))
	var pool := _by_power(L_GamePit.pitPool())
	var by := {}
	for m in pool: by[J.s(J.g(m, "uid"))] = m
	var sel := _list(_ui("pitSel")).filter(func(u): return by.has(J.s(u)))
	var tac := J.s(_ui("pitTac")) if J.t(J.gi(L_GamePit.PIT_TAC, _ui("pitTac"))) else "none"
	var why := J.s(L_GamePit.pitWhy(sel))
	var tour := J.eq(J.g(O, "k"), "tour")
	var ri := 4 if nem else int(J.n(L_GamePit.pitRankOf(i)))
	var sides := L_GamePit.pitSides(O, sel)
	var o := {"n": n, "ri": ri, "lvl": int(J.n(C[2])), "foe": tx(C[0]), "sub": tx("Nemesis") if nem else tx(L_GamePit.PIT_RANKS[ri]), "you": tx("Your fighters"),
		"team": _foes(sides[1]), "tacs": _pit_tacs("pittac", tac), "tac_w": tx("Orders"),
		"mine": sel.map(func(u): return _face(by[J.s(u)], "pitpick", J.s(u), tx("Take off"))),
		"pool": pool.slice(0, 24).map(func(m):
			var f := _face(m, "pitpick", J.s(J.g(m, "uid")), tx("ATK") + " " + J.s(J.g(m, "atk")) + " · " + tx("HP") + " " + J.s(J.g(m, "maxHp")))
			f["sel"] = J.mc_includes(sel, J.g(m, "uid"))
			return f)}
	if J.t(L_GamePit.pitFoughtToday()): o["done"] = tx("One bout a day. Come back tomorrow.")
	elif sel.size() < n: o["ask"] = tx("Pick " + str(n) + " fighter" + ("s" if n > 1 else "") + ".")
	var gold := _n(_S("gold"))
	var bf := _n(_ui("pitBet")) if J.mc_includes([0.0, 0.05, 0.1], _ui("pitBet")) else 0.0
	o["bet_w"] = tx("Bet:").trim_suffix(":")
	o["bets"] = [0.0, 0.05, 0.1].map(func(f): return {"a": "pitbet", "k": f, "on": true, "sel": f == bf, "n": floorf(gold * f), "name": tx("None") if f == 0.0 else "", "tip": ""})
	if floorf(gold * bf) > 0.0 and why == "":
		var p := J.n(L_GamePit.pitOdds(sides[0], sides[1], tac, i))
		o["odds"] = p
		o["pays"] = tx("Odds " + J.s(J.m_round(p * 100.0)) + "%: a win pays " + J.s(L_GamePit.pitPay(floorf(gold * bf), p)) + ".")
	o["go"] = [{"a": "pitgo", "k": null, "on": why == "", "primary": not tour, "label": tx("Fight"), "tip": tx(why)},
		{"a": "pitstep", "k": null, "on": why == "", "primary": tour, "label": tx("Fight turn by turn"), "tip": tx(why) if why != "" else tx("Give a new order each turn")}]
	return o

static func _pit_step() -> Dictionary:   # the bout under way, a turn at a time
	var v = L_GameFights.pitStepView()
	if not J.t(v): return {}
	var n := _list(J.g(L_GameFights.pitStepSt(), "o")).size()
	var side := func(l) -> Array:
		return _list(l).map(func(u):
			var I = L_GamePit.pitKindInfo(J.g(u, "kind"))
			var m = J.mc_find(L_GamePit.pitPool(), func(x = null): return J.eq(J.g(x, "uid"), J.g(u, "uid"))) if J.t(J.g(u, "uid")) else null
			return {"ic": L_ScreensArmy._face(m).ic if J.t(m) else _kind_ic(J.g(u, "kind"), J.g(I, "rankI")), "name": J.s(J.g(u, "n")) if J.t(m) else tx(J.g(u, "n")), "role": J.s(J.g(u, "role")), "hp": maxf(0.0, J.n(J.m_round(J.g(u, "hp")))), "maxHp": _n(J.g(u, "maxHp")), "down": tx("Down")})
	return {"h": tx("Turn by turn") + " · " + tx("turn " + str(n + 1)), "mine": side.call(J.g(v, "mine")), "foes": side.call(J.g(v, "foes")),
		"said": _list(J.g(v, "log")).filter(func(x): return J.eq(x[0], float(n))).map(func(x): return tx(_blow(x))),
		"ask": tx("This turn's order:").trim_suffix(":"), "tacs": _pit_tacs("pitturn", ""), "all": {"a": "pitall", "k": null, "on": true, "label": tx("Resolve at once")}}

static func _pit_ex(P_) -> Dictionary:   # today's exhibition: two champions, what a bet on each pays
	var pair := _list(L_GamePit.pitExhibit())
	var p := J.n(L_GamePit.pitExOdds())
	var amt := floorf(_n(_S("gold")) * (_n(_ui("pitBet")) if J.mc_includes([0.05, 0.1], _ui("pitBet")) else 0.05))
	var o := {"h": tx("Exhibition"), "odds": p, "sides": []}
	var over := J.eq(J.g(P_, "exD"), _S("day")) and J.t(J.g(P_, "ex"))
	for sd in 2:
		var C: Array = L_GamePit.PIT_CHAMPS[int(J.n(pair[sd]))]
		var q := p if sd == 0 else 1.0 - p
		var x := {"name": tx(C[0]), "ri": int(J.n(L_GamePit.pitRankOf(pair[sd]))), "lvl": int(J.n(C[2])), "ics": _list(C[1]).map(func(t): return {"ic": _kind_ic(t[0], J.g(L_GamePit.pitKindInfo(t[0]), "rankI")), "tip": tx(t[0])})}
		if not over: x["btn"] = {"a": "pitex", "k": sd, "on": amt >= 1.0, "bet": amt, "pays": _n(L_GamePit.pitPay(amt, q)), "label": tx("Bet:").trim_suffix(":"), "tip": tx("Bet " + J.s(amt) + " on " + J.s(C[0]) + " (" + J.s(J.m_round(q * 100.0)) + "%, pays " + J.s(L_GamePit.pitPay(amt, q)) + ")")}
		o.sides.append(x)
	if over:
		var ex = J.g(P_, "ex")
		var w = J.g(ex, "a") if J.t(J.g(ex, "won")) else J.g(ex, "b")
		o["won"] = 0 if J.eq(w, pair[0]) else 1
		o["res"] = tx(J.s(L_GamePit.PIT_CHAMPS[int(J.n(w))][0]) + " won. Your bet " + ("paid " + J.s(J.add(J.g(ex, "d"), J.g(ex, "bet"))) + " gold." if _n(J.g(ex, "d")) > 0.0 else "was lost."))
		o["good"] = _n(J.g(ex, "d")) > 0.0
	return o

static func _pit_valley(o: Dictionary, P_) -> void:   # who in the Pit the valley sent
	if not J.t(L_GameSpokes.spkOn()): return
	var L_ := _list(L_GameSpokes.spkPitNems())
	var name := func(i): return tx(L_GamePit.PIT_CHAMPS[int(J.n(i))][0])
	var fr := _list(L_GameSpokes.spkPitFriend())
	var ho := J.keys(L_GamePit.PIT_VIL).filter(func(i): return J.t(L_GameSpokes.spkPitFoe(J.n(i))))
	var v := {"h": tx("The valley in the Pit"), "rows": []}
	if not fr.is_empty(): v.rows.append({"c": "ok", "t": tx(", ".join(PackedStringArray(fr.map(name))) + " will fight beside you in the tournament.")})
	if not ho.is_empty(): v.rows.append({"c": "bad", "t": tx(", ".join(PackedStringArray(ho.map(name))) + " will fight you with hate.")})
	for N in L_:
		v.rows.append({"c": "nem", "t": J.s(J.g(N, "name")) + " · " + tx("Lv") + " " + J.s(J.g(N, "lvl")), "tip": tx("A nemesis of the Pit: beaten " + J.s(_n(J.g(N, "w"))) + "/" + J.s(L_GameSpokes.SPK_PIT_NEM_W) + ". It calls you once a week.")})
	var on := J.t(J.g(P_, "take"))
	v["btn"] = {"a": "pstake", "k": 0.0 if on else 1.0, "on": true, "primary": on, "label": tx("Taking nemeses alive" if on else "Take nemeses alive") + " (" + str(L_.size()) + "/" + J.s(L_GameSpokes.SPK_PIT_NEM_MAX) + ")", "tip": tx("A nemesis you slay while you hold a Soul goes to the Pit instead of its grave")}
	o["val"] = v

static func _pit_shop(o: Dictionary, P_) -> void:   # what tokens buy: a beaten champion's body, its parts, a new trait
	var beat := _list(J.g(P_, "beat"))
	var tok := _n(J.g(P_, "tok"))
	if tok < J.n(L_GamePit.PIT_REROLL) and beat.is_empty(): return
	var sh := {"h": tx("Token shop"), "tiles": []}
	var left := beat.filter(func(b): return not J.mc_includes(_list(J.g(P_, "bodies")), b))
	if not left.is_empty():
		var sel := L_Screens._picked("body", left.map(func(b): return J.s(b)))
		for b in left:
			var C: Array = L_GamePit.PIT_CHAMPS[int(J.n(b))]
			var k0 = C[1][0][0]
			sh.tiles.append({"a": "mkpick", "k": "body|" + J.s(b), "on": true, "sel": J.s(b) == sel, "name": tx(C[0]), "ic": _kind_ic(k0, J.g(L_GamePit.pitKindInfo(k0), "rankI")),
				"tip": tx(C[0]) + "\n" + tx(L_GamePit.PIT_RANKS[int(J.n(L_GamePit.pitRankOf(b)))]) + " · " + tx("Lv") + " " + J.s(C[2])})
			if J.s(b) != sel: continue
			sh["name"] = tx(C[0])
			sh["sub"] = tx(L_GamePit.PIT_RANKS[int(J.n(L_GamePit.pitRankOf(b)))]) + " · " + tx("Lv") + " " + J.s(C[2])
			var why = L_GamePit.pitBodyWhy(b)
			sh["btns"] = [{"a": "pitbody", "k": b, "on": not J.t(why), "primary": true, "label": tx("The whole body"), "tok": J.n(L_GamePit.PIT_BODY), "tip": tx(why) if J.t(why) else ""}]
			if J.t(L_GamePurse.PURSE_ON) and J.t(L_GameWorkshop.CONS_ON):
				var w = L_GamePurse.psCutWhy(b)
				sh.btns.append({"a": "pscut", "k": b, "on": not J.t(w), "label": tx("Cut into " + J.s(L_GamePurse.PS_CUT) + " parts"), "tok": J.n(L_GamePit.PIT_BODY), "tip": tx(w) if J.t(w) else ""})
	var hf := J.s(L_UiPanels.psHfHTML())
	if hf != "": o["rest"] = L_Screens._tree(hf)
	var who = null
	for u in _list(_ui("pitSel")):
		who = J.mc_find(L_GamePit.pitPool(), func(m = null): return J.eq(J.g(m, "uid"), u))
		if J.t(who): break
	if J.t(who) and not _list(J.g(who, "traits")).is_empty():
		sh["re_h"] = tx("Reroll a trait") + " · " + J.s(J.g(who, "nick"))
		sh["re"] = []
		var tr_ := _list(J.g(who, "traits"))
		for i in tr_.size():
			if J.eq(tr_[i], "commander"): continue
			var T_ = J.gi(L_GameSkillsMarket.TRAITS, tr_[i])
			sh.re.append({"a": "pitrr", "k": J.s(J.g(who, "uid")) + "|" + str(i), "on": tok >= J.n(L_GamePit.PIT_REROLL), "label": tx(J.g(T_, "name")), "tok": J.n(L_GamePit.PIT_REROLL), "tip": tx(J.g(T_, "desc")) if J.t(J.g(T_, "desc")) else ""})
	else: sh["none"] = tx("Pick a fighter to reroll one of their traits.")
	o["shop"] = sh

# ------------------------------------------------------------------ the crypt: its rooms in a row from the stair to the treasure, the picked one open below
static func _layout_tip(n: int, cap: int) -> String:   # what one press of it digs, pays and moves (game_crypt.gd crDefault)
	var left := _n(_S("gold")); var pay := 0.0; var dug := 0
	while n + dug < cap and left - pay > J.n(L_GameCrypt.CR_ROOM_G) * (n + dug) * 3.0:
		pay += J.n(L_GameCrypt.CR_ROOM_G) * (n + dug); dug += 1
	var out := tx("Posts the Reserve in the rooms, three a room.")
	return out if dug == 0 else tx("Digs " + str(dug) + " room" + ("" if dug == 1 else "s") + " for " + J.s(pay) + " gold.") + "\n" + out

static func crypt_html() -> String:
	if not J.t(L_GameCrypt.CRYPT_ON) or not _town() or not J.t(L_GameCrypt.cryptOpen()): return ""
	var C = _S("crypt") if J.t(_S("crypt")) else {"rooms": [{"t": "treasure", "tr": []}], "share": 0.1, "next": J.add(_S("day"), L_GameCrypt.CR_GAP[1])}
	var rooms := _list(J.g(C, "rooms"))
	var cap := int(J.n(L_GameCrypt.cryptCap()))
	var want := _n(_ui("crSel"))
	var dig := want == DIG and rooms.size() < cap
	var sel := clampi(int(want), 0, rooms.size() - 1)
	var o := {"title": tx("The crypt beneath"), "n": rooms.size(), "max": cap, "won": int(_n(J.g(C, "won"))), "won_w": tx("raids repelled"), "rooms": [], "pmax": int(J.n(L_GameCrypt.CR_POST)), "tmax": int(J.n(L_GameCrypt.CR_TRAPS)),
		"q": tx("Tomb robbers come for the treasure room every few nights, never on a siege night. Lay out the rooms, post Reserve minions (three a room) and set traps (two a room). The raid plays out on its own; posted minions never shatter, but one that falls is out for a day."),
		"def": {"a": "crdef", "k": null, "on": true, "label": tx("Default layout"), "tip": _layout_tip(rooms.size(), cap)}}
	if J.t(L_GameCrypt.crTonight()):
		o["due"] = {"now": true, "t": tx("Tomb robbers come for your crypt tonight.")}
		var led = L_GameSpokes.spkArchNext(_S("day")) if J.n(L_GamePhasesTown.bl("bell")) >= 2.0 else null
		if J.t(led): o.due["sub"] = tx(J.s(J.g(led, "name")) + " may lead them.")
		var why = L_GameCrypt.crWatchWhy()
		if not J.t(why): o.due["btn"] = {"a": "crwatch", "k": null, "on": true, "primary": true, "label": tx("Stand watch (a watch)")}
		else: o.due["sub"] = tx(why)
	else:
		var d := _n(J.g(C, "next")) - _n(_S("day"))
		o["due"] = {"now": false, "t": tx("Next raid: in about " + J.s(maxf(1.0, d)) + " day" + ("" if d == 1.0 else "s") + ".")}
	var L_ = J.gi(J.g(C, "log"), 0.0) if J.t(J.g(C, "log")) else null
	if J.t(L_): o["last"] = _log({"won": J.t(J.g(L_, "won")), "h": tx("Day " + J.s(J.g(L_, "day"))), "m": L_ScreensHero._words(L_GameCrypt.crLine(L_))}, "crlog", tx("The night, room by room"), _list(J.g(L_, "lines")))
	for i in rooms.size():
		var t := J.s(J.g(rooms[i], "t"))
		var R = J.gi(L_GameCrypt.CR_ROOM, t)
		o.rooms.append({"a": "crsel", "k": i, "on": true, "i": i, "t": t, "name": tx(J.g(R, "name")), "sel": not dig and i == sel, "tip": tx(J.g(R, "name")) + "\n" + tx(J.g(R, "d")),
			"posts": _list(L_GameCrypt.crPosts(float(i))).map(func(m): return L_ScreensArmy._face(m)), "traps": _list(J.g(rooms[i], "tr")).map(func(k): return J.s(k)), "share": tx(J.s(J.m_round(_n(J.g(C, "share")) * 100.0)) + "%") if t == "treasure" else ""})
	if rooms.size() < cap: o["dig"] = {"a": "crsel", "k": DIG, "on": true, "sel": dig, "gold": J.n(L_GameCrypt.crRoomG()), "poor": _n(_S("gold")) < J.n(L_GameCrypt.crRoomG()), "name": tx("Dig a room"), "tip": tx("Dig a room")}
	o["pan"] = _crypt_dig() if dig else _crypt_room(C, rooms[sel], sel)
	return L_ScreensArmy._done("crboard", o)

static func _crypt_dig() -> Dictionary:
	return {"dig": true, "h": tx("Dig a room"), "gold": J.n(L_GameCrypt.crRoomG()), "kinds": _list(L_GameCrypt.CR_TYPES).map(func(t):
		var why = L_GameCrypt.crAddWhy(t)
		var R = J.gi(L_GameCrypt.CR_ROOM, t)
		return {"a": "cradd", "k": J.s(t), "g": ["crypt", "room:" + J.s(t)], "on": not J.t(why), "name": tx(J.g(R, "name")), "desc": tx(J.g(R, "d")), "tip": tx(why) if J.t(why) else ""})}

static func _crypt_room(C, R, i: int) -> Dictionary:
	var t := J.s(J.g(R, "t"))
	var K = J.gi(L_GameCrypt.CR_ROOM, t)
	var gold := _n(_S("gold"))
	var posts := _list(L_GameCrypt.crPosts(float(i)))
	var o := {"i": i, "t": t, "name": str(i + 1) + ". " + tx(J.g(K, "name")), "desc": tx(J.g(K, "d")), "posts_h": tx("Posts"), "traps_h": tx("Traps"), "traps": [], "free": [],
		"posts": posts.map(func(m):
			var out := J.ge(J.g(m, "crOut"), _S("day"))
			var f := _face(m, "crpost", J.s(J.g(m, "uid")) + ":-1", (tx("out for the day") + "\n" if out else "") + tx("Take off"))
			f["dim"] = out
			return f)}
	if posts.size() < int(J.n(L_GameCrypt.CR_POST)):
		var pool := _by_power(_list(_S("reserve")).filter(func(m): return J.t(L_GameCrypt.crPostable(m)) and J.g(m, "post") == null)).slice(0, 8)
		o.free = pool.map(func(m):
			var f := _face(m, "crpost", J.s(J.g(m, "uid")) + ":" + str(i), tx("Press to post it here, or drag it to a room."))
			f["uid"] = J.s(J.g(m, "uid"))
			return f)
		o["free_h"] = tx("In the Reserve")
		if pool.is_empty(): o["none"] = tx("No free minions in the Reserve.")
	var tr_ := _list(J.g(R, "tr"))
	for k in J.keys(L_GameCrypt.CR_TRAP):
		var T_ = J.gi(L_GameCrypt.CR_TRAP, k)
		var set_ := J.mc_includes(tr_, k)
		var why = null if set_ else L_GameCrypt.crTrapWhy(float(i), k)
		var x := {"a": "cruntrap" if set_ else "crtrap", "k": str(i) + ":" + J.s(k), "g": ["crypt", "trap:" + J.s(k)], "on": set_ or not J.t(why), "sel": set_, "name": tx(J.g(T_, "name")), "gold": 0.0 if set_ else _n(L_GameCrypt.crTrapG(T_)), "dust": 0.0 if set_ else _n(J.g(T_, "d")),
			"tip": tx(J.g(T_, "name")) + "\n" + tx(J.g(T_, "desc")) + ("\n" + tx(why) if J.t(why) else "") + ("\n" + tx("Take down") if set_ else "")}
		if not set_ and J.s(L_UiPanels.psTrapBtn(float(i), k)) != "":   # half its gold, the rest in Pit tokens
			var w = L_GamePurse.psTrapWhy(float(i), k)
			x["alt"] = {"a": "pstrap", "k": x.k, "on": not J.t(w), "gold": floorf(_n(L_GameCrypt.crTrapG(T_)) / 2.0), "tok": _n(L_GamePurse.psTrapTok(T_)), "tip": tx(w) if J.t(w) else x.name + "\n" + tx("Half the gold, the rest in Pit tokens.")}
		o.traps.append(x)
	if t == "treasure":
		o["share_h"] = tx("The treasure room's share")
		o["share_q"] = tx("A bigger share draws more gold from the robbers you repel, and loses more when they get through.")
		o["shares"] = _list(L_GameCrypt.CR_SHARES).map(func(v): return {"a": "crshare", "k": v, "on": true, "sel": J.eq(J.g(C, "share"), v), "name": tx(J.s(J.m_round(J.n(v) * 100.0)) + "%"), "tip": tx(J.s(J.m_round(J.n(v) * 100.0)) + "% of your gold")})
	else:
		o["kinds_h"] = tx("Make it another room")
		o["kinds_g"] = J.n(L_GameCrypt.CR_RETYPE)
		o["kinds"] = _list(L_GameCrypt.CR_TYPES).map(func(k):
			var Q = J.gi(L_GameCrypt.CR_ROOM, k)
			return {"a": "crtype", "k": str(i) + ":" + J.s(k), "g": ["crypt", "room:" + J.s(k)], "on": J.s(k) != t and gold >= J.n(L_GameCrypt.CR_RETYPE), "sel": J.s(k) == t, "name": tx(J.g(Q, "name")), "tip": tx(J.g(Q, "name")) + "\n" + tx(J.g(Q, "d"))})
	return o

# ------------------------------------------------------------------ the Library: an apprentice beside the work they can do, or the research, a branch at a time
static func library_html() -> String:
	var o := {"title": tx("The Library")}
	if J.t(L_GameAppr.APPR_ON) and J.t(L_GameAppr.apprOpen()): _apprentices(o)
	else: o["none"] = tx("Apprentices come to the Library at level 2.")
	var html := L_ScreensArmy._done("lbboard", o)
	if J.t(L_GameResearch.RESEARCH_ON) and (J.t(_S("rp")) or J.t(_S("research")) or J.n(L_GamePhasesTown.bl("library")) >= 1.0): o["rs"] = _research()
	if o.has("rs"):   # two halves, one open at a time: the apprentice, the research
		o["open"] = L_Screens._picked("lib", ["appr", "rs"], "appr" if o.has("pan") or o.has("cand") else "rs")
		var can: bool = o.rs.trees.any(func(x): return x.mark != "")
		o["tabs"] = [{"a": "mkpick", "k": "lib|appr", "on": true, "p": "appr", "name": tx("Apprentices"), "n": "%d/%d" % [o.n, o.max] if o.has("n") else "", "sel": o.open == "appr", "mark": "!" if o.has("cand") else "", "tip": o.get("none", "")},
			{"a": "mkpick", "k": "lib|rs", "on": true, "p": "rs", "name": o.rs.h, "n": "%d/%d" % [o.rs.n, o.rs.max], "sel": o.open == "rs", "mark": "+" if can else "", "tip": o.rs.q}]
	return html

static func _apprentices(o: Dictionary) -> void:
	var L_ := _list(L_GameAppr.apprL())
	var cap := _n(L_GameAppr.apprCap())
	o["n"] = L_.size()
	o["max"] = int(maxf(cap, L_.size()))
	o["n_w"] = tx("Apprentices")
	var why = L_GameAppr.apprRecruitWhy()
	var c = _S("apprCand")
	if J.t(c) and L_.size() < cap:
		var T_ = J.gi(L_GameAppr.APPR_TEMPS, J.g(c, "t"))
		o["cand"] = {"name": J.s(J.g(c, "n")), "from": tx(J.gi(L_GameAppr.APPR_FROM, J.g(c, "o"))), "temp": tx(J.g(T_, "name")), "good": tx(J.g(T_, "good")), "bad": tx(J.g(T_, "bad")),
			"btn": {"a": "aprec", "k": null, "on": not J.t(why), "primary": true, "label": tx("Take as apprentice"), "gold": _n(L_GameAppr.apprCost()), "tip": tx(why) if J.t(why) else ""}}
	elif J.t(why) and L_.is_empty(): o["none"] = tx(why)
	if L_.is_empty(): return
	var keys := range(L_.size()).map(func(i): return str(i))
	var sel := int(L_Screens._picked("appr", keys, "0"))
	if L_.size() > 1: o["who"] = range(L_.size()).map(func(i): return {"a": "mkpick", "k": "appr|" + str(i), "on": true, "sel": i == sel, "name": J.s(J.g(L_[i], "n")), "lvl": int(_n(J.g(L_[i], "lvl"))), "g": _task_sign(J.g(L_[i], "task")), "tip": J.s(J.g(L_[i], "n")) + "\n" + _task_name(L_[i])})
	o["pan"] = _appr_card(L_[sel], sel)
	o["jobs"] = _jobs(L_[sel], sel)

static func _task_sign(t) -> String:
	return J.s(J.g(t, "k")) if J.t(t) else "rest"

static func _task_name(a) -> String:
	var t = J.g(a, "task")
	if not J.t(t): return tx("Resting")
	var k := J.s(J.g(t, "k"))
	if k == "farm": return tx("Farming the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, J.g(t, "di")), "name")))
	if k == "study": return tx("Studying the " + J.s(J.g(t, "kind")))
	if k == "climb": return tx("Climbing Tower floors " + J.s(L_GameAppr.apprClimbF()) + "+")
	if k == "exp" and J.t(J.gi(L_GameData.DUNGEONS, J.g(t, "di"))): return tx("Leading an expedition to the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, J.g(t, "di")), "name")))
	return tx(J.gi(L_GameAppr.APPR_TASKS, k))

static func _pc(v) -> int:
	return int(J.n(J.m_round(J.n(v) * 100.0)))

static func _appr_card(a, i: int) -> Dictionary:
	var T_ = J.gi(L_GameAppr.APPR_TEMPS, J.g(a, "t"))
	var t = J.g(a, "task")
	var k := _task_sign(t)
	var army := _list(J.g(a, "army"))
	var mx := int(_n(L_GameAppr.apprArmyMax(a)))
	var full := army.size() >= mx
	var o := {"name": J.s(J.g(a, "n")), "lvl": tx("Lv") + " " + J.s(J.g(a, "lvl")), "g": k, "task": _task_name(a), "loy": _n(J.g(a, "loy")), "loy_w": tx("Loyalty"), "dead_h": tx("Their dead") + " " + str(army.size()) + "/" + str(mx), "max": mx,
		"tags": [{"n": tx(J.g(T_, "name")), "tip": tx(J.g(T_, "good")) + "\n" + tx(J.g(T_, "bad"))}],
		"army": army.map(func(m): return _face(m, "aptake", str(i) + "|" + J.s(J.g(m, "uid")), tx("Back to you")))}
	if k in ["farm", "climb", "hold"]: o["odds"] = _pc(L_GameAppr.apprOdds(a))
	elif k == "exp" and J.t(J.gi(L_GameData.RK, J.g(t, "di"))): o["odds"] = _pc(L_GameSpokes.spkExpOdds(a, J.g(t, "di")))
	elif k == "pit" and J.t(L_GamePit.pitOpen()) and L_GamePit.pitNext() != null: o["odds"] = _pc(L_GameSpokes.spkApprPitOdds(a))
	if J.t(J.g(a, "p")): o.tags.append({"n": tx(J.g(J.gi(L_GameAppr.APPR_PATH, J.g(a, "p")), "name")), "tip": tx(J.g(J.gi(L_GameAppr.APPR_PATH, J.g(a, "p")), "d")), "c": "cmdr"})
	if J.t(L_GameAppr.apprDevoted(a)): o.tags.append({"n": tx("Devoted"), "tip": tx("Loyalty") + " " + J.s(J.g(a, "loy")) + "/100", "c": "cmdr"})
	var pool := _by_power(J.mc_filter(J.mc_concat(_S("army"), _list(_S("reserve"))), J.fv(L_GameAppr.apprGiveable)))
	if not full:
		o["give"] = {"a": "apsel", "k": "g" + str(i), "on": not pool.is_empty(), "sel": J.eq(_ui("apsel"), "g" + str(i)), "tip": tx("Give a minion&hellip;")}
		if o.give.sel: o["pool"] = pool.map(func(m): return _face(m, "apgive", str(i) + "|" + J.s(J.g(m, "uid"))))
	var conf := J.eq(_ui("confirm"), "apdis" + str(i))
	o["btns"] = [{"a": "apgift", "k": i, "on": J.t(L_GameAppr.apprGiftCan(a)), "label": tx("Gift"), "gold": _n(L_GameAppr.apprGiftCost(a)), "tip": tx("Loyalty +" + J.s(L_GameAppr.APPR_GIFT) + ", once a day")},
		{"a": "apdis", "k": i, "on": true, "warn": conf, "label": tx("Confirm: let " + J.s(J.g(a, "n")) + " go" if conf else "Release")}]
	if not J.t(J.g(a, "p")) and _n(J.g(a, "lvl")) >= J.n(L_GameAppr.APPR_ORD_LV):
		var w = L_GameAppr.apprOrdWhy(a)
		o["ord_h"] = tx("Ordain")
		o["ord_g"] = J.n(L_GameAppr.APPR_ORD_G)
		o["ord"] = J.keys(L_GameAppr.APPR_PATH).map(func(p): return {"a": "apord", "k": str(i) + "|" + J.s(p), "p": J.s(p), "on": not J.t(w), "name": tx(J.g(J.gi(L_GameAppr.APPR_PATH, p), "name")), "tip": tx(J.g(J.gi(L_GameAppr.APPR_PATH, p), "name")) + "\n" + tx(J.g(J.gi(L_GameAppr.APPR_PATH, p), "d")) + ("\n" + tx(w) if J.t(w) else "")})
	var log_ := _list(J.g(a, "log"))
	if not log_.is_empty():
		var said := log_.map(func(x): return tx("Day " + J.s(J.g(x, "d")) + ": " + J.s(J.g(a, "n")) + " " + J.s(J.g(x, "m"))))
		o["log"] = {"t": said[0], "tip": "\n".join(PackedStringArray(said))}
	return o

static func _jobs(a, i: int) -> Dictionary:   # the gates they can work, the posts at home, a kind to study
	var t = J.g(a, "task")
	var k := _task_sign(t)
	var at := _n(J.g(t, "di")) if J.t(t) and J.g(t, "di") != null else -1.0
	var has := not _list(J.g(a, "army")).is_empty()
	var spokes := J.t(L_GameSpokes.SPOKES_ON)
	var o := {"h": tx("Work"), "gates": [], "rows": [], "posts": []}
	var farm := _list(L_GameAppr.apprFarmGates())
	var expg := _list(L_GameSkillsMarket.raidGates()) if spokes and J.t(J.g(a, "p")) and has else []
	var gates := farm.duplicate()
	for g in expg:
		if not gates.has(g): gates.append(g)
	gates.sort()
	var names := {}
	for g in gates:
		names[g] = tx(J.g(J.gi(L_GameData.DUNGEONS, g), "name"))
		o.gates.append({"rank": J.s(J.gi(L_GameData.RANKS, g)), "ri": int(J.n(g)), "tip": names[g], "ic": L_Screens._gate_look(int(J.n(g))).ic})
	# the two jobs at a gate open their gates under the tiles; at first those of the job in hand
	var strip := L_Screens._picked("job", ["farm", "exp", "none"], k if k in ["farm", "exp"] else "none")
	for r in [["farm", "Farm", farm], ["exp", "Expedition", expg]]:
		if (r[2] as Array).is_empty(): continue
		o.rows.append({"g": r[0], "name": tx(r[1]), "tiles": gates.map(func(g):
			if not (r[2] as Array).has(g): return {}
			var p := _pc(L_GameAppr.apprOdds(a, {"k": "farm", "di": g}) if r[0] == "farm" else L_GameSpokes.spkExpOdds(a, g))
			return {"a": "apset", "k": str(i) + "|" + r[0] + "|" + J.s(g), "on": true, "sel": k == r[0] and at == J.n(g), "p": p, "tip": tx(r[1]) + ": " + J.s(names[g]) + " · " + tx(str(p) + "%")})})
		o.rows[-1]["open"] = strip == r[0]
		o.posts.append({"a": "mkpick", "k": "job|" + ("none" if strip == r[0] else r[0]), "g": r[0], "on": true, "sel": k == r[0], "open": strip == r[0], "name": tx(r[1]), "tip": tx(r[1])})
	var posts := [["rest", "Rest", ""], ["tend", "Tend the garden", L_GameAppr.apprTaskWhy("tend")], ["hold", "Hold the walls", L_GameAppr.apprTaskWhy("hold")], ["climb", "Climb the Tower", L_GameAppr.apprTaskWhy("climb")]]
	if spokes:
		for x in ["crypt", "pit"]:
			var w = L_GameAppr.apprTaskWhy(x)
			posts.append([x, J.s(J.gi(L_GameAppr.APPR_TASKS, x)), w if J.t(w) else ("" if has else "Give them a minion first.")])
	for x in posts:
		o.posts.append({"a": "apset", "k": str(i) + "|" + x[0], "g": x[0], "on": not J.t(x[2]), "sel": k == x[0], "name": tx(x[1]), "tip": tx(x[1]) + ("\n" + tx(x[2]) if J.t(x[2]) else "")})
	if J.t(L_GamePhasesTown.bl("library")):
		var kinds := _list(J.mc_slice(L_GameAppr.apprStudyKinds()))
		var open := J.eq(_ui("apsel"), "s" + str(i))
		o.posts.append({"a": "apsel", "k": "s" + str(i), "g": "study", "on": not kinds.is_empty(), "sel": k == "study", "open": open, "name": tx("Study"), "tip": tx("Studying the " + J.s(J.g(t, "kind"))) if k == "study" else tx("Study")})
		if open:
			var kills = _S("kills")
			kinds.sort_custom(func(x, y): return _n(J.gi(kills, x)) > _n(J.gi(kills, y)))
			o["kinds"] = kinds.slice(0, 10).map(func(x): return {"a": "apset", "k": str(i) + "|study|" + J.s(x), "on": true, "sel": k == "study" and J.eq(J.g(t, "kind"), x), "name": tx(x), "ic": _kind_ic(x, _n(J.g(L_GameWorkshop.kindInfo(x), "g"))), "sub": tx(J.s(_n(J.gi(kills, x))) + " kills"), "tip": tx(x)})
			o["kinds_h"] = tx("Study")
	return o

static func _research() -> Dictionary:
	var ids := _list(L_GameResearch.RS_IDS)
	var has := func(id) -> bool: return J.t(L_GameResearch.rsHas(id))
	var o := {"h": tx("Research"), "rp": _n(_S("rp")), "rp_t": tx("Research points"), "n": ids.filter(has).size(), "max": ids.size(), "trees": [],
		"q": tx("Research points come from study at the Library, bestiary pages reaching Ledgered, torn pages, apprentices' study, a boss kind's second phase seen and secret masters slain. Each node ties two systems; a node needs two of the tier below in its branch. Research is knowledge: it stays through New Game+.")}
	if _town() and J.n(L_GamePhasesTown.bl("library")) >= 1.0:
		var w = L_GameResearch.rsStudyWhy()
		o["study"] = {"a": "rsstudy", "k": null, "on": not J.t(w), "primary": true, "label": tx("Study") + "  +" + J.s(L_GameResearch.rsStudyRP()), "tip": tx("Study at the Library (a watch, +" + J.s(L_GameResearch.rsStudyRP()) + " points)") + ("\n" + tx(w) if J.t(w) else "")}
		for b in L_ScreensHero._btns(L_UiPanels.psLensBtns()):
			var n := minf(_n(L_GamePurse.psShards()), _n(L_GamePurse.psLensLeft()))
			o["lens"] = {"a": b.a, "k": b.k, "on": b.on, "shards": n, "rp": n * J.n(L_GamePurse.PS_LENS_RP), "tip": b.label + "\n" + tx(b.tip)}
		var rn := L_ScreensHero._btns(L_GameMarks.mkRuneBtn())
		if not rn.is_empty():
			var rp := not J.eq(_S("runeTo"), "dust")
			o["rune_h"] = tx("A rune you already hold becomes:").trim_suffix(":")
			o["runes"] = rn.map(func(b): return {"a": b.a, "k": b.k, "on": true, "sel": (J.s(b.k) == "rp") == rp, "c": J.s(b.k), "n": J.n(L_GameMarks.MK_RUNE_RP if J.s(b.k) == "rp" else L_GameData.RUNE_DUST), "tip": o.rune_h + ": " + b.label})
	var can := ""
	for br in J.keys(L_GameResearch.RS_BR):
		var B = J.gi(L_GameResearch.RS_BR, br)
		var mine := ids.filter(func(id): return J.eq(J.g(J.gi(L_GameResearch.RS_NODE, id), "br"), br))
		var tree := {"br": J.s(br), "name": tx(J.g(B, "name")), "n": int(_n(L_GameResearch.rsN(br))), "max": mine.size(), "tip": tx(J.g(B, "name")) + "\n" + tx(J.g(B, "d")), "tiers": []}
		for t in 4:
			tree.tiers.append(mine.filter(func(id): return J.eq(J.g(J.gi(L_GameResearch.RS_NODE, id), "t"), t + 1.0)).map(func(id):
				var N = J.gi(L_GameResearch.RS_NODE, id)
				var got: bool = has.call(id)
				return {"a": "mkpick", "k": "node|" + J.s(id), "on": true, "id": J.s(id), "got": got, "can": not got and not J.t(L_GameResearch.rsWhy(id)), "cap": J.t(J.g(N, "cap")), "name": tx(J.g(N, "name")), "rp": _n(J.g(N, "rp")), "tip": tx(J.g(N, "name")) + "\n" + tx(J.g(N, "d"))}))
			for x in tree.tiers[t]:
				if x.can and can == "": can = x.id
		var all := []
		for x in tree.tiers: all += x
		var learn := all.filter(func(x): return x.can)
		tree["go"] = (learn + all.filter(func(x): return not x.got) + all)[0].k
		tree["mark"] = "" if learn.is_empty() else "+"
		o.trees.append(tree)
	if can == "":   # nothing to take yet: the first that is missing
		for id in ids:
			if not has.call(id):
				can = J.s(id)
				break
	var sel := L_Screens._picked("node", ids.map(func(id): return J.s(id)), can)
	for t in o.trees:   # the picked node's branch is the open one
		t["sel"] = t.tiers.any(func(tier): return tier.any(func(x): return x.id == sel))
		for tier in t.tiers:
			for x in tier: x["sel"] = x.id == sel
	var N = J.gi(L_GameResearch.RS_NODE, sel)
	var p := {"id": sel, "br": J.s(J.g(N, "br")), "name": tx(J.g(N, "name")), "desc": tx(J.g(N, "d")), "ties": tx("Ties " + J.s(J.g(N, "ties")[0]) + " and " + J.s(J.g(N, "ties")[1]) + "."), "got": has.call(sel)}
	if p.got: p["done"] = tx("researched")
	else:
		var w = L_GameResearch.rsWhy(sel)
		p["btn"] = {"a": "rslearn", "k": sel, "on": not J.t(w), "primary": true, "label": tx("Research"), "tip": tx(w) if J.t(w) else ""}
		if J.t(w): p["why"] = tx(w)
		p["cost"] = [{"c": "rp", "n": _n(J.g(N, "rp")), "poor": _n(_S("rp")) < _n(J.g(N, "rp")), "tip": tx("Research points")}]
		var c2 = J.gi(L_GamePurse.RS_COST2, sel)
		if J.t(c2) and J.t(L_GamePurse.PURSE_ON): p.cost.append({"c": J.s(c2[0]), "n": _n(c2[1]), "poor": false, "tip": tx(J.gi(L_GamePurse.PS_CUR_NAME, c2[0]))})
	o["pan"] = p
	return o

# ------------------------------------------------------------------ the Temple: five altars until one hears your oath, then its god
static func temple_html() -> String:
	var o := {"title": tx("The Temple"), "q": tx("Swear to a god. Devotion grows with the deeds they like, each rank opens a boon, and each god asks a vow. Renouncing costs gold and starts devotion over.")}
	if not J.t(L_GamePhasesTown.faithOpen()):
		o["gods"] = L_GamePantheon.GODS.map(func(g): return {"sig": J.s(J.g(J.gi(L_GamePantheon.FAITH, g), "sig")), "dead": true})
		o["shut"] = tx("A ring of cracked altars at the edge of town. They will hear an oath once " + J.s(J.g(L_GamePhasesTown.OPEN_AT, "faith")) + " gates are cleared, from a necromancer of level " + J.s(L_GamePantheon.FAITH_LV) + " or more.")
		return L_ScreensArmy._done("tpboard", o)
	var id = L_GamePantheon.faithOf()
	if J.t(id):
		o["god"] = _god(id, true)
		o["omen"] = _omen(id)
		var cost := J.n(L_GamePantheon.renounceCost())
		var conf := J.eq(_ui("confirm"), "renounce")
		o["leave"] = {"a": "renounce", "k": null, "on": _n(_S("gold")) >= cost, "warn": conf, "label": tx("Confirm: renounce for " + J.s(cost) + " gold") if conf else tx("Renounce"), "gold": 0.0 if conf else cost}
	else:
		var sel := L_Screens._picked("god", L_GamePantheon.GODS)
		o["gods"] = L_GamePantheon.GODS.map(func(g):
			var F = J.gi(L_GamePantheon.FAITH, g)
			return {"a": "mkpick", "k": "god|" + J.s(g), "on": true, "sel": J.s(g) == sel, "sig": J.s(J.g(F, "sig")), "type": J.s(J.g(F, "type")), "name": tx(J.g(F, "short")), "tip": tx(J.g(F, "name")) + "\n" + tx(J.g(F, "domain"))})
		o["god"] = _god(sel, false)
		o["swear"] = {"a": "swear", "k": sel, "on": true, "primary": true, "label": tx("Confirm the oath" if J.eq(_ui("confirm"), "swear" + sel) else "Swear")}
	return L_ScreensArmy._done("tpboard", o)

static func _god(id, sworn: bool) -> Dictionary:
	var F = J.gi(L_GamePantheon.FAITH, id)
	var rank := int(_n(L_GamePantheon.faithRank())) if sworn else 0
	var two = J.gi(L_GamePantheon.BOONS2, id)
	var o := {"id": J.s(id), "sig": J.s(J.g(F, "sig")), "type": J.s(J.g(F, "type")), "name": tx(J.g(F, "name")), "domain": tx(J.g(F, "domain")), "about": tx(J.g(F, "about")), "sworn": sworn, "rank": rank, "ranks": int(J.n(L_GamePantheon.DEV_RANKS)),
		"boons_h": tx("Boons"), "vow_h": tx("Vow:").trim_suffix(":"), "vow": tx(J.g(F, "vow")), "deeds_h": tx("Deeds:").trim_suffix(":"), "reach_h": tx("In the valley")}
	o["boons"] = _list(J.gi(L_GamePantheon.BOONS, id)).map(func(b): return {"t": tx(J.g(b, "t"))})
	for i in o.boons.size():
		o.boons[i]["on"] = i < rank
		for j in [0, 2]:
			if J.eq(two[j], i + 1.0): o.boons[i]["more"] = tx(two[j + 1])
	# its deeds as rows: what, and what it pays
	o["deeds"] = []
	var said := tx(J.g(F, "deeds"))
	var end := 0
	for m in L_PageReader._re("([^()]+?)\\s*\\((\\d+)[^)]*\\)[,.]?\\s*").search_all(said):
		var w := m.get_string(1).strip_edges()
		o.deeds.append({"t": w.left(1).to_upper() + w.substr(1), "n": m.get_string(2)})
		end = m.get_end()
	if said.substr(end).strip_edges() != "": o["deeds_t"] = said.substr(end).strip_edges()
	o["reach"] = J.keys(L_GamePantheon.DEEDS_SPOKE).map(func(s):
		var R = J.gi(J.gi(L_GamePantheon.DEEDS_SPOKE, s), id)
		return {"s": J.s(s), "n": J.s(R[1]), "tip": tx(J.gi(L_GamePantheon.DEEDS_SYS, s)) + "\n" + tx(R[2])})
	if L_GamePack.GIFTS: o["night"] = {"t": tx(L_GamePack.GODS[J.s(id)].s), "on": rank >= 1, "h": tx("Goes down with you at night, from the first rank.")}
	if not sworn: return o
	var dv := floorf(_n(L_GamePantheon.faithDev()))
	var step := J.n(L_GamePantheon.DEV_STEP)
	var FT = _S("faith")
	o["dev_w"] = tx("Devotion")
	o["dev"] = dv
	if rank < o.ranks:
		o["need"] = (rank + 1.0) * step
		o["f"] = (dv - rank * step) / step
		o["dev_t"] = tx(J.s(dv) + " of " + J.s(o.need) + " devotion for rank " + str(rank + 1) + ".")
	else:
		o["f"] = 1.0
		o["dev_t"] = tx("Your devotion is complete (" + J.s(dv) + " points).")
	if J.eq(J.g(FT, "dday"), _S("day")) and J.t(J.g(FT, "dd")): o["today"] = tx("Today: +" + J.s(J.m_round(J.g(FT, "dd"))) + ".").trim_suffix(".")
	if J.eq(J.g(FT, "vb"), _S("day")): o["broken"] = tx("Broken today.")
	if J.n(L_GamePhasesTown.bl("temple")) >= 3.0:
		var ch = J.gi(L_GamePantheon.CHAPELS, id)
		o["chapel"] = tx("Temple chapel:") + " " + tx(J.g(ch, "name"))
		o["chapel_t"] = tx(J.s(J.g(ch, "name")) + ": " + J.s(J.g(ch, "d")) + ".")
	return o

static func _omen(id) -> Dictionary:   # tomorrow's omen, and what your god lets you do about it
	var f = L_GamePantheon.forecast()
	var o := {"h": tx("Tomorrow:").trim_suffix(":"), "acts": []}
	if not J.t(f):
		o["none"] = tx("your god shows you tomorrow's omen once a gate is cleared.")
		return o
	var om = J.g(f, "id")
	o["id"] = J.s(om) if J.t(om) else ""
	o["name"] = tx(J.g(J.gi(L_GameGateRules.OMENS, om), "name")) if J.t(om) else tx("no omen")
	if J.t(om): o["desc"] = tx(J.g(J.gi(L_GameGateRules.OMENS, om), "desc"))
	if J.t(J.g(f, "ward")): o["said"] = tx("(You warded off " + J.s(J.g(J.gi(L_GameGateRules.OMENS, J.g(f, "ward")), "name")) + ".)")
	elif J.t(L_GamePantheon.callUsed()): o["said"] = tx("You have spoken to your god today.")
	var cost := J.n(L_GamePantheon.CALL_COST)
	if J.eq(id, "dis"):
		var left := 7.0 - (_n(_S("day")) - _n(J.g(_S("faith"), "pc")))
		o.acts.append({"a": "gcall", "k": null, "g": "any", "on": J.t(L_GamePantheon.canCall()), "name": tx("Random omen"), "cost": 0.0, "tip": tx("Call a random omen &middot; free this week") if J.t(L_GamePantheon.profCall()) else tx("Your free call returns in " + J.s(left) + " days")})
	else:
		for x in _list(L_GamePantheon.godOmens(id)):
			var O = J.gi(L_GameGateRules.OMENS, x)
			o.acts.append({"a": "gcall", "k": J.s(x), "g": J.s(x), "on": J.t(L_GamePantheon.canCall(x)), "name": tx(J.g(O, "name")), "cost": 0.0 if J.t(L_GamePantheon.freeCall()) else cost, "tip": tx("Call " + J.s(J.g(O, "name")) + " &middot; " + ("free (the Temple)" if J.t(L_GamePantheon.freeCall()) else J.s(cost) + " devotion")) + "\n" + tx(J.g(O, "desc"))})
		if J.t(om): o.acts.append({"a": "gward", "k": null, "g": "ward", "on": J.t(L_GamePantheon.canWard()), "name": tx("Ward it off"), "cost": cost, "tip": tx("Ward it off &middot; " + J.s(cost) + " devotion")})
	if J.t(L_GameWx.WX_ON) and J.t(J.gi(L_GameWx.WX_CALLS, id)):
		var w = L_GameWx.wxCallWhy()
		var wx := J.s(J.gi(L_GameWx.WX_CALLS, id))
		var nm = J.g(J.gi(L_GameWx.WEATHER, wx), "name")
		o.acts.append({"a": "wxcall", "k": null, "g": "wx:" + wx, "on": not J.t(w), "name": tx(nm), "cost": 0.0, "tip": tx("Call " + J.s(nm).to_lower() + " skies for tomorrow") + ("\n" + tx(w) if J.t(w) else "")})
	return o

# ------------------------------------------------------------------ the dawn: the week, the day's three watches, what is due, what happened
const DUE := {"Plan": ["siege", "town"], "Gates": ["rival", "gates"], "Board": ["board", ""], "Crypt": ["crypt", "crypt"], "Market": ["bm", "bm"], "Pit": ["pit", "pit"]}
const GO := {"raid": "war", "crypt": "crypt", "pit": "pit", "appr": "library", "rs": "library", "garden": "garden", "faith": "pantheon", "god": "pantheon"}   # where a report's own page is now

static func _go(k: String, or_else := "") -> String:   # the page if it has opened, else the web page's own choice
	var H = L_UiScreens.homeOf(k)
	if J.t(H):
		for x in _list(J.g(H, "subs")):
			if J.eq(x[0], k) and J.t(L_UiScreens.subOpen(x)): return k
	return or_else

static func dawn_html() -> String:
	var day := J.s(_S("day"))
	var o := {"title": tx("Day " + day), "shut": {"a": "dawnx", "k": null, "on": true, "label": tx("Close")}, "week": [], "watches": [], "opts": [], "due": [], "news": []}
	if J.t(L_GameWx.WX_ON):
		o["wx"] = J.s(L_GameWx.wxNow())
		o["sky"] = tx(J.g(L_GameWx.seasonOf(_S("day")), "name")) + " " + J.s(L_GameWx.seasonDay()) + " · " + tx(J.g(J.gi(L_GameWx.WEATHER, L_GameWx.wxNow()), "name"))
		o["sky_t"] = tx(J.s(J.g(L_GameWx.seasonOf(_S("day")), "name")) + ", day " + J.s(L_GameWx.seasonDay()))
	# the week ahead
	if _n(_S("day")) >= J.n(L_GameBoard.DAWN_FROM):
		for c in _list(L_GameBoard.weekCells()):
			var now := J.eq(J.g(c, "d"), _S("day"))
			o.week.append({"t": tx("Today") if now else tx("Day " + J.s(J.g(c, "d"))), "now": now, "s": J.s(J.g(c, "s")) if J.t(J.g(c, "s")) else "", "wx": J.s(J.g(c, "wx")) if J.t(J.g(c, "wx")) else "", "wx_t": tx(J.g(J.gi(L_GameWx.WEATHER, J.g(c, "wx")), "name")) if J.t(J.g(c, "wx")) else "",
				"ics": _list(J.g(c, "ic")).map(func(k): return {"g": J.s(k), "tip": tx(J.gi(J.gi(L_UiPanels.WEEK_IC, k), 1.0))})})
	# the day's plan: an option goes into the first empty watch, a filled watch pressed is empty again
	var opts := _list(L_GameBoard.planOpts())
	var plan := _list(J.g(_S("plan"), "w")) if J.t(_S("plan")) and J.eq(J.g(_S("plan"), "day"), _S("day")) else ["", "", ""]
	var free := plan.find("")
	var by := {}
	for x in opts:
		var k := J.s(J.g(x, "k"))
		if k == "": continue
		var t := {"a": "plan", "k": str(maxi(0, free)) + "|" + k, "g": k, "on": free >= 0, "sel": false, "name": tx(J.g(x, "t")), "tip": tx(J.g(x, "t")) + ("" if free >= 0 else "\n" + tx("Press a watch to empty it."))}
		if k.begins_with("g:"):
			t["rank"] = J.s(J.gi(L_GameData.RANKS, J.n(k.substr(2))))
			t["ri"] = int(k.substr(2))
		by[k] = t
		o.opts.append(t)
	var left := int(_n(_S("watches")))
	o["plan_h"] = tx("The day (" + str(left) + " watch" + ("" if left == 1 else "es") + ")")
	o["plan_q"] = tx("A plan is only a reminder: it shows by the day and changes nothing.")
	for i in 3:
		var k := J.s(plan[i]) if i < plan.size() else ""
		var w := {"a": "plan", "k": str(i) + "|", "on": by.has(k), "i": i + 1, "lit": i < left, "g": k if by.has(k) else "", "name": by[k].name if by.has(k) else tx("Nothing planned"), "tip": by[k].name if by.has(k) else tx("Nothing planned")}
		if by.has(k) and by[k].has("rank"):
			w["rank"] = by[k].rank
			w["ri"] = by[k].ri
		o.watches.append(w)
	# what is due, and where it is dealt with
	o["due_h"] = tx("What's due")
	for part in J.s(L_UiTown.dawnDueLines()).split("<div class=\"b-row dawn-due\">", false):
		if part.begins_with("<p"):
			o["due_none"] = L_ScreensHero._words(part)
			continue
		var b := L_PageReader._re("<button[^>]*data-a=\"([^\"]*)\" data-k=\"([^\"]*)\">([^<]*)</button>").search(part)
		var row := {"s": "wx" if part.contains("Today's sky") else "fest", "t": L_ScreensHero._words(part.get_slice("<button", 0).trim_suffix("</div>"))}
		if b != null:
			var to: Array = DUE.get(b.get_string(3), ["board", ""])
			row["s"] = to[0]
			row["a"] = b.get_string(1)
			row["k"] = _go(to[1], b.get_string(2)) if row.a == "tab" else b.get_string(2)
			row["tip"] = tx(b.get_string(3))
		o.due.append(row)
	# what happened, a line a system
	o["news_h"] = tx("What happened")
	var at := {}
	for x in _list(L_GameBoard.dawnList()):
		var s := J.s(J.g(x, "s"))
		if s == "day":
			o["q"] = L_ScreensHero._words(J.g(x, "m"))
			continue
		var m := L_ScreensHero._words(J.g(x, "m"))
		if at.has(s):
			at[s]["more"] += 1
			at[s]["tip"] += "\n" + m
			continue
		at[s] = {"s": s, "c": J.s(J.g(x, "c")), "name": tx(J.gi(L_GameBoard.DAWN_SYS, s)), "t": m, "more": 0, "tip": m}
		var go = J.gi(L_GameBoard.DAWN_GO, s)
		if J.t(go) and _town():
			at[s]["a"] = "tab"
			at[s]["k"] = _go(GO[s], J.s(go)) if GO.has(s) else J.s(go)
		o.news.append(at[s])
	if o.news.is_empty(): o["news_none"] = tx("A quiet dawn.")
	return L_ScreensArmy._done("dnboard", o)
