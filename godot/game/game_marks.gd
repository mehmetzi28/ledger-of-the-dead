# Translated from src/game-marks.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameMarks
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameAppr = preload("res://game/game_appr.gd")
const L_GameBuilds = preload("res://game/game_builds.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameGarden = preload("res://game/game_garden.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePhyl = preload("res://game/game_phyl.gd")
const L_GamePit = preload("res://game/game_pit.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameResearch = preload("res://game/game_research.gd")
const L_GameRivalTrials = preload("res://game/game_rival_trials.gd")
const L_GameScars = preload("res://game/game_scars.gd")
const L_UiCodex = preload("res://game/ui_codex.gd")
@warning_ignore_restore("shadowed_global_identifier")

static var MARKS_ON = null
static var MK_PIT_SCAR_HP = null
static var MK_PIT_SCAR_DMG = null
static var MK_RUNE_RP = null
static var MK_CRYPT_GAP = null
static var MK_EXP_HAUL = null
static var MK_PIT_FEAR = null
static var MK_TOUR_HATE = null
static var MK_SPIRIT = null
static var MK_LICH_TRAP = null
static var MK_BLOOD_LEECH = null
static var MK_COLOSSUS_G = null
static var FORM_SPOKE = null

static func _top():
	MARKS_ON = true
	MK_PIT_SCAR_HP = 0.05
	MK_PIT_SCAR_DMG = 0.1
	MK_RUNE_RP = 2.0
	MK_CRYPT_GAP = 1.0
	MK_EXP_HAUL = 0.1
	MK_PIT_FEAR = 0.05
	MK_TOUR_HATE = 0.75
	MK_SPIRIT = 0.05
	MK_LICH_TRAP = 1.5
	MK_BLOOD_LEECH = 0.05
	MK_COLOSSUS_G = 0.75
	FORM_SPOKE = J.data("game_marks", "FORM_SPOKE")

static func mkOn():
	return ((not not J.t(L_GameData.S.get("player"))) if J.t(((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (MARKS_ON is Array or MARKS_ON is Dictionary or (MARKS_ON and MARKS_ON == MARKS_ON)) else MARKS_ON)) else ((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (MARKS_ON is Array or MARKS_ON is Dictionary or (MARKS_ON and MARKS_ON == MARKS_ON)) else MARKS_ON))

static func mkScarNem(r = null, k = null):
	if (not J.t(mkOn()) or (not (k is String and k == "hunted"))):
		return null
	var fb = (((r.get("blow") if r is Dictionary else J.g(r, "blow")) if J.t((r.get("blow") if r is Dictionary else J.g(r, "blow"))) else (r.get("felled") if r is Dictionary else J.g(r, "felled"))) if J.t(((r.get("blow") if r is Dictionary else J.g(r, "blow")) if J.t((r.get("blow") if r is Dictionary else J.g(r, "blow"))) else (r.get("felled") if r is Dictionary else J.g(r, "felled")))) else {})
	var _f1 = func(x = null):
		return ((x.get("nem") if x is Dictionary else J.g(x, "nem")) if J.t(J.eq((x.get("name") if x is Dictionary else J.g(x, "name")), (fb.get("n") if fb is Dictionary else J.g(fb, "n")))) else J.eq((x.get("name") if x is Dictionary else J.g(x, "name")), (fb.get("n") if fb is Dictionary else J.g(fb, "n"))))
	var e = (J.mc_find(((r.get("enemies") if r is Dictionary else J.g(r, "enemies")) if J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) else []), _f1) if J.t((fb.get("n") if fb is Dictionary else J.g(fb, "n"))) else null)
	return ({"nem": (e.get("nem") if e is Dictionary else J.g(e, "nem")), "nn": J.mc_slice(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))), 0.0, 40.0)} if (e is Array or e is Dictionary or (e and e == e)) else null)

static func scarName(s = null):
	return ((J.s((s.get("nn") if s is Dictionary else J.g(s, "nn"))) + "'s Bite") if ((s is Array or s is Dictionary or (s and s == s)) and J.t((s.get("nn") if s is Dictionary else J.g(s, "nn")))) else J.g((J.gi(L_GameScars.SCARS, (s.get("k") if s is Dictionary else J.g(s, "k"))) if J.t(J.gi(L_GameScars.SCARS, (s.get("k") if s is Dictionary else J.g(s, "k")))) else {}), "name"))

static func mkNemScarHeal(n = null, r = null):
	if (not J.t(mkOn()) or not (n is Array or n is Dictionary or (n and n == n))):
		return null
	for s in J.iter(L_GameScars.scarsL()):
		if (J.eq((s.get("nem") if s is Dictionary else J.g(s, "nem")), (n.get("id") if n is Dictionary else J.g(n, "id"))) and not J.t((s.get("av") if s is Dictionary else J.g(s, "av")))):
			if s is Dictionary: s["av"] = 1.0
			else: J.sk(s, "av", 1.0)
			L_GamePlayer.tally("mkScarAvenged")
			var m = (((("With " + J.s((n.get("name") if n is Dictionary else J.g(n, "name")))) + " dead, its scar stops aching: ") + J.s(scarName(s))) + " keeps only its boon.")
			if ((r is Array or r is Dictionary or (r and r == r)) and J.t((r.get("events") if r is Dictionary else J.g(r, "events")))):
				J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": m, "c": "ok"})
			else:
				L_GamePlayer.notify(m, "ok")
			L_GamePlayer.syncArmy()

static func mkPitScars(res = null, _uids = null):
	if not J.t(mkOn()):
		return null
	for u in J.iter((res.get("mine") if res is Dictionary else J.g(res, "mine"))):
		if J.le((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0):
			var _f1 = func(x = null):
				return J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), (u.get("uid") if u is Dictionary else J.g(u, "uid")))
			var m = J.mc_find(L_GamePit.pitPool(), _f1)
			if (((m is Array or m is Dictionary or (m and m == m)) and not J.t((m.get("pitScar") if m is Dictionary else J.g(m, "pitScar")))) and not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))):
				if m is Dictionary: m["pitScar"] = 1.0
				else: J.sk(m, "pitScar", 1.0)
				L_GamePlayer.tally("mkPitScars")
				L_GamePlayer.syncMinion(m)

static func mkPitScarK(m = null, k = null):
	return ((J.add(1.0, MK_PIT_SCAR_DMG) if (k is String and k == "atk") else (1.0 - J.n(MK_PIT_SCAR_HP))) if (((MARKS_ON is Array or MARKS_ON is Dictionary or (MARKS_ON and MARKS_ON == MARKS_ON)) and (m is Array or m is Dictionary or (m and m == m))) and J.t((m.get("pitScar") if m is Dictionary else J.g(m, "pitScar")))) else 1.0)

static func mkBand(n = null):
	var _t1 = mkOn()
	var _t2 = ((not J.eq(J.typeof_(L_GamePhyl.PHYL_ON), "undefined")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (L_GamePhyl.PHYL_ON if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (J.ge(L_GamePhyl.corr(), n) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func mkApprWeek(a = null):
	if ((not J.t(mkBand(L_GamePhyl.PHYL_AT)) or (not J.eq(J.mod((J.n(L_GameData.S.get("day")) - 1.0), 7.0), 0.0))) or not (a is Array or a is Dictionary or (a and a == a))):
		return null
	if J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "devout"):
		L_GameAppr.apprLoy(a, (-1.0))
	else:
		if J.eq((a.get("t") if a is Dictionary else J.g(a, "t")), "cruel"):
			L_GameAppr.apprLoy(a, 1.0)

static func mkPitFear():
	return ((1.0 - J.n(MK_PIT_FEAR)) if J.t(mkBand(L_GamePhyl.CORR_SEEN)) else 1.0)

static func mkTourGold():
	return (MK_TOUR_HATE if J.t(mkBand(L_GamePhyl.CORR_SEEN)) else 1.0)

static func mkSpirit():
	return (MK_SPIRIT if J.t(mkBand(L_GamePhyl.CORR_SEEN)) else 0.0)

static func mkCryptGap():
	return (MK_CRYPT_GAP if J.t(mkBand(L_GamePhyl.CORR_HUNGER)) else 0.0)

static func mkHaul():
	return (J.add(1.0, MK_EXP_HAUL) if J.t(mkBand(L_GamePhyl.CORR_HUNGER)) else 1.0)

static func mkNamedArch(n = null):
	if ((J.t(mkBand(L_GamePhyl.CORR_NAMED)) and (n is Array or n is Dictionary or (n and n == n))) and not J.t((n.get("arch") if n is Dictionary else J.g(n, "arch")))):
		if n is Dictionary: n["arch"] = 1.0
		else: J.sk(n, "arch", 1.0)
		L_GamePlayer.tally("mkNamedArch")

static func mkForm(k = null, st = null):
	var _t1 = mkOn()
	var _t2 = (L_GamePhyl.formIs(k) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.ge(L_GamePhyl.formSt(), (st if (st is Array or st is Dictionary or (st and st == st)) else 1.0)) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func mkTrapK():
	return (MK_LICH_TRAP if J.t(mkForm("lich")) else 1.0)

static func mkStudy():
	return (1.0 if J.t(mkForm("lich", 2.0)) else 0.0)

static func mkLeech():
	return (MK_BLOOD_LEECH if J.t(mkForm("blood")) else 0.0)

static func mkConsG():
	return (MK_COLOSSUS_G if J.t(mkForm("colossus")) else 1.0)

static func mkSaintDay():
	if (not J.t(mkForm("saint")) or (not J.eq(L_GameData.S.get("mode"), "town"))):
		return null
	for a in J.iter(L_GameAppr.apprL()):
		L_GameAppr.apprLoy(a, 1.0)

static func mkSaintLine():
	return mkForm("saint", 2.0)

static func mkHeraldDawn():
	if (not J.t(mkForm("herald")) or not J.t(J.length_(L_GameGarden.gardenL()))):
		return null
	var _f1 = func(p = null):
		if p is Dictionary: p["d"] = (J.bor((p.get("d") if p is Dictionary else J.g(p, "d")), 0.0) - 1.0)
		else: J.sk(p, "d", (J.bor((p.get("d") if p is Dictionary else J.g(p, "d")), 0.0) - 1.0))
	J.mc_forEach(L_GameGarden.gardenL(), _f1)
	L_GamePlayer.tally("mkHerald")

static func mkRuneGift(r = null, why = null, salt = null):
	if (not J.t(mkOn()) or J.eq(J.typeof_(L_GameBuilds.RUNE_IDS), "undefined")):
		return null
	var own = (L_GameData.S.get("runes") if J.call_static("Array", "isArray", [L_GameData.S.get("runes")]) else [])
	var _f1 = func(id = null):
		return (not J.mc_includes(own, id))
	var L_ = J.mc_filter(L_GameBuilds.RUNE_IDS, _f1)
	var P_ = (L_ if J.t((float(L_.size()) if L_ is Array else J.length_(L_))) else L_GameBuilds.RUNE_IDS)
	L_GamePlayer.tally("mkRunes")
	L_GameBuilds.gainRune(J.gi(P_, J.mod(L_GameRivalTrials.dayHash(L_GameData.S.get("day"), J.bor(L_GameData.S.get("runs"), 0.0), J.bor(salt, 0.0), 2020.0), (float(P_.size()) if P_ is Array else J.length_(P_)))), r, why)

static func mkRuneRP():
	var _t1 = mkOn()
	var _t2 = ((not J.eq(J.typeof_(L_GameResearch.RESEARCH_ON), "undefined")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (L_GameResearch.RESEARCH_ON if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = (J.ge(L_GamePhasesTown.bl("library"), 1.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return ((not J.eq(L_GameData.S.get("runeTo"), "dust")) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)

static func mkRuneTo(k = null):
	if ((not (k is String and k == "rp")) and (not (k is String and k == "dust"))):
		return false
	if (k is String and k == "rp"):
		J.del(L_GameData.S, "runeTo")
	else:
		L_GameData.S["runeTo"] = "dust"
	return true

static func mkFix(g = null):
	if (J.has_key(g, "runeTo") and (not J.eq((g.get("runeTo") if g is Dictionary else J.g(g, "runeTo")), "dust"))):
		J.del(g, "runeTo")
	for m in J.iter(J.mc_concat(((g.get("army") if g is Dictionary else J.g(g, "army")) if J.t((g.get("army") if g is Dictionary else J.g(g, "army"))) else []), ((g.get("reserve") if g is Dictionary else J.g(g, "reserve")) if J.t((g.get("reserve") if g is Dictionary else J.g(g, "reserve"))) else []), ((g.get("waiting") if g is Dictionary else J.g(g, "waiting")) if J.t((g.get("waiting") if g is Dictionary else J.g(g, "waiting"))) else []))):
		if ((m is Array or m is Dictionary or (m and m == m)) and J.has_key(m, "pitScar")):
			if J.t((m.get("pitScar") if m is Dictionary else J.g(m, "pitScar"))):
				if m is Dictionary: m["pitScar"] = 1.0
				else: J.sk(m, "pitScar", 1.0)
			else:
				J.del(m, "pitScar")

static func mkCxHTML():
	var _f1 = func(k = null):
		var _f2 = func(t = null):
			return (("<span>" + J.s(t)) + "</span>")
		return L_UiCodex.cxRow(J.g(J.gi(L_GamePhyl.FORMS, k), "name"), J.mc_join(J.mc_map(J.mc_filter(J.gi(FORM_SPOKE, k), J.builtin("Boolean")), _f2), " "))
	return ("<p class=\"group-h\">The hero's marks in the valley</p>" + J.s(L_UiCodex.cxList(J.mc_concat([L_UiCodex.cxRow("A nemesis's scar", "A scar a nemesis leaves is named for it. Kill that nemesis and the scar keeps only its boon."), L_UiCodex.cxRow("Pit scars", "A fighter that falls in a bout carries a Pit scar: 5% less HP, 10% more damage."), L_UiCodex.cxRow("Stained", "Devout apprentices lose a loyalty a week; cruel ones gain one."), L_UiCodex.cxRow("Marked", "Pit champions fear you (5% less attack) and the crowd hates you (tournaments pay 25% less gold); failed raises leave spirits 5 points more often."), L_UiCodex.cxRow("Hungering", "Tomb robbers come a day later; expeditions carry 10% more."), L_UiCodex.cxRow("Named", "Every nemesis born now is an arch-nemesis."), L_UiCodex.cxRow("Runes", (("A tournament won, a delver party repelled or an arch-nemesis slain gives a rune. A rune you already hold becomes " + J.s(MK_RUNE_RP)) + " research points (or bone dust, your choice at the Library)."))], J.mc_map(L_GamePhyl.FORM_IDS, _f1)))))

static func mkRuneBtn():
	if (not (MARKS_ON is Array or MARKS_ON is Dictionary or (MARKS_ON and MARKS_ON == MARKS_ON)) or J.eq(J.typeof_(L_GameBuilds.RUNE_IDS), "undefined")):
		return ""
	var rp = (not J.eq(L_GameData.S.get("runeTo"), "dust"))
	return (((((((("<p class=\"u-sub\">A rune you already hold becomes: <button class=\"btn small" + (" on" if (rp is Array or rp is Dictionary or (rp and rp == rp)) else "")) + "\" data-a=\"runeto\" data-k=\"rp\">") + J.s(MK_RUNE_RP)) + " research points</button> <button class=\"btn small") + ("" if (rp is Array or rp is Dictionary or (rp and rp == rp)) else " on")) + "\" data-a=\"runeto\" data-k=\"dust\">") + J.s(L_GameData.RUNE_DUST)) + " bone dust</button></p>")

