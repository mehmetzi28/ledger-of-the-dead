# Translated from src/game-pacing.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GamePacing
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameAbbey = preload("res://game/game_abbey.gd")
const L_GameAppr = preload("res://game/game_appr.gd")
const L_GameBrew = preload("res://game/game_brew.gd")
const L_GameCrypt = preload("res://game/game_crypt.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameDread = preload("res://game/game_dread.gd")
const L_GameGarden = preload("res://game/game_garden.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameNemesis = preload("res://game/game_nemesis.gd")
const L_GameNights = preload("res://game/game_nights.gd")
const L_GamePantheon = preload("res://game/game_pantheon.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePhyl = preload("res://game/game_phyl.gd")
const L_GamePit = preload("res://game/game_pit.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameRivalTrials = preload("res://game/game_rival_trials.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameWorkshop = preload("res://game/game_workshop.gd")
const L_UiCodex = preload("res://game/ui_codex.gd")
@warning_ignore_restore("shadowed_global_identifier")

## A first game opens one thing each dawn (docs/design/systems/00-unlocks.md). S.slow: {id: the day it opened}; a save
## without it (an older one, New Game+, or a player who said "I know the way") has everything as soon as it is earned.
## In this order, among those already earned:
const ORDER := ["town", "work", "valley", "brew", "fuse", "heat", "raids", "faith", "tower", "bm"]
static var _earned := false   # true while ready() asks the open checks without the wait for a dawn

static var UNLOCK = null
static var UNLOCK_BY = null

static func _top():
	var _f1 = func():
		return true
	var _f2 = func():
		return L_GamePhasesTown.workOpen()
	var _f3 = func():
		return L_GameBrew.brewOpen()
	var _f4 = func():
		return L_GamePhasesTown.townOpen()
	var _f5 = func():
		return L_GameDread.ordersOn()
	var _f6 = func():
		return J.fcall(L_GameRivalTrials.rivalOpen, [])
	var _f7 = func():
		return L_GamePhasesTown.faithOpen()
	var _f8 = func():
		return L_GamePhasesTown.towerOpen()
	var _f9 = func():
		var _f10 = func(_D_ = null, i = null):
			return J.gt(L_GameGateRules.heatMax(i), 0.0)
		return J.mc_some(L_GameData.DUNGEONS, _f10)
	var _f11 = func():
		return J.fcall(L_GamePhasesTown.siegeOpen, [])
	var _f12 = func():
		var _t13 = (J.length_(L_GameSkillsMarket.raidGates()) > 0.0)
		if held("raids"): return false
		return (J.mc_some(L_GameSkillsMarket.raidPool(), J.fv(L_GameSkillsMarket.isCommander)) if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else _t13)
	var _f14 = func():
		return L_GamePit.pitOpen()
	var _f15 = func():
		return L_GameAppr.apprOpen()
	var _f16 = func():
		return L_GameGarden.gardenOpen()
	var _f17 = func():
		return J.ge(L_GameData.S.get("day"), L_GameBrew.BM_DAY) and not held("bm")
	var _f18 = func():
		return J.ge(J.g(L_GameData.S.get("player"), "lvl"), L_GamePhasesTown.ULT_LV)
	var _f19 = func():
		return L_GameCrypt.cryptOpen()
	var _f20 = func():
		var _t21 = J.gt(L_GamePhasesTown.blRaw("workshop"), 0.0)
		return (_t21 if (_t21 is Array or _t21 is Dictionary or (_t21 and _t21 == _t21)) else (not not (J.t((L_GamePhasesTown.BUILD.get("workshop") if L_GamePhasesTown.BUILD is Dictionary else J.g(L_GamePhasesTown.BUILD, "workshop"))) and J.t(J.mcall((L_GamePhasesTown.BUILD.get("workshop") if L_GamePhasesTown.BUILD is Dictionary else J.g(L_GamePhasesTown.BUILD, "workshop")), "open", [])))))
	var _f22 = func():
		return L_GameWorkshop.consOpen()
	var _f23 = func():
		var _t24 = L_GamePhyl.phylOn()
		return (_t24 if (_t24 is Array or _t24 is Dictionary or (_t24 and _t24 == _t24)) else L_GamePhyl.phylCan())
	var _f25 = func():
		var _t27 = (not not J.t(J.g(L_GameData.S.get("player"), "form")))
		if not (_t27 is Array or _t27 is Dictionary or (_t27 and _t27 == _t27)):
			var _t28 = L_GamePhyl.phylOn()
			_t27 = (J.ge(L_GamePhyl.corr(), L_GamePhyl.FM_FORM_AT) if (_t28 is Array or _t28 is Dictionary or (_t28 and _t28 == _t28)) else _t28)
		return _t27
	var _f29 = func():
		return L_GameRivalTrials.trialOpen()
	var _f30 = func():
		return L_GameSkillsMarket.riftOpen()
	var _f31 = func():
		return L_GameAbbey.abbeyOpen()
	var _f32 = func():
		return L_GamePlayer.canNGP()
	UNLOCK = [{"id": "gates", "ph": "core", "name": "Gates and raising", "cond": _f1, "hint": ""}, {"id": "work", "ph": "core", "name": "Salvage and enchanting", "cond": _f2, "hint": "Clear a gate with spare gear or bone dust in hand, or reach level 6."}, {"id": "brew", "ph": "core", "name": "Brewing", "cond": _f3, "hint": (("Carry " + J.s(L_GameData.PACE_BREW_TRO)) + " trophies of one kind.")}, {"id": "town", "ph": "core", "name": "The town and the Reserve", "cond": _f4, "hint": (("Clear " + J.s((L_GamePhasesTown.OPEN_AT.get("town") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "town")))) + " different gates.")}, {"id": "orders", "ph": "core", "name": "Orders and dread", "pre": "town", "cond": _f5, "hint": "Raise a building in town."}, {"id": "rival", "ph": "core", "name": "The rival", "pre": "town", "cond": _f6, "hint": (("Clear " + J.s(L_GameRivalTrials.RIVAL_AT)) + " different gates.")}, {"id": "faith", "ph": "web", "name": "Faith", "cond": _f7, "hint": (((("Clear " + J.s((L_GamePhasesTown.OPEN_AT.get("faith") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "faith")))) + " gates and reach level ") + J.s(L_GamePantheon.FAITH_LV)) + ".")}, {"id": "tower", "ph": "web", "name": "The Hell Tower", "cond": _f8, "hint": (((("Clear " + J.s((L_GamePhasesTown.OPEN_AT.get("tower") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "tower")))) + " gates and reach level ") + J.s((L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock")))) + ".")}, {"id": "heat", "ph": "web", "name": "Harder gates", "cond": _f9, "hint": "Clear a gate once to open its Hard difficulty."}, {"id": "sieges", "ph": "web", "name": "Sieges", "pre": "orders", "cond": _f11, "hint": (("Your buildings reach " + J.s(L_GamePhasesTown.SIEGE_BUILT)) + " levels in all.")}, {"id": "raids", "ph": "web", "name": "Expeditions", "pre": "town", "cond": _f12, "hint": "Raise a Commander (an elite or a boss may rise as one)."}, {"id": "pit", "ph": "web", "name": "The Bone Pit", "pre": "town", "cond": _f14, "hint": (("Raise the Charnel Yard to level " + J.s(L_GamePit.PIT_YARD)) + ", or beat the rival once.")}, {"id": "appr", "ph": "web", "name": "Apprentices", "pre": "town", "cond": _f15, "hint": "Raise the Library to level 2."}, {"id": "garden", "ph": "web", "name": "The grave garden", "pre": "town", "cond": _f16, "hint": "Build the Embalmery."}, {"id": "bm", "ph": "web", "name": "The black market", "pre": "town", "cond": _f17, "hint": (("Day " + J.s(L_GameBrew.BM_DAY)) + ": it comes every seventh day.")}, {"id": "ult", "ph": "web", "name": "Ultimates", "cond": _f18, "hint": (("Reach level " + J.s(L_GamePhasesTown.ULT_LV)) + ".")}, {"id": "crypt", "ph": "late", "name": "The crypt beneath", "pre": "town", "cond": _f19, "hint": "Build the Crypt."}, {"id": "workshop", "ph": "late", "name": "The Bone Workshop", "pre": "crypt", "cond": _f20, "hint": (("Your crypt holds " + J.s(L_GameData.PACE_WS_HELD)) + " raids, or the Crypt reaches level 2.")}, {"id": "cons", "ph": "late", "name": "Constructs", "pre": "workshop", "cond": _f22, "hint": "Build the Bone Workshop. The first construct's parts take half the trophies."}, {"id": "phyl", "ph": "late", "name": "The phylactery", "cond": _f23, "hint": (((("Reach level " + J.s(L_GamePhyl.PHYL_LV)) + " with corruption ") + J.s(L_GamePhyl.PHYL_AT)) + " (bosses and elites raised add to it).")}, {"id": "forms", "ph": "late", "name": "Hero forms", "pre": "phyl", "cond": _f25, "hint": (("Bound to a phylactery, reach corruption " + J.s(L_GamePhyl.FM_FORM_AT)) + ".")}, {"id": "trials", "ph": "late", "name": "Trials", "pre": "tower", "cond": _f29, "hint": "Break the Throne of Ash."}, {"id": "rift", "ph": "late", "name": "The Rift", "pre": "trials", "cond": _f30, "hint": (("Break the Throne of Ash and reach level " + J.s(L_GameSkillsMarket.RIFT_LV)) + ".")}, {"id": "abbey", "ph": "late", "name": "Vane Abbey", "pre": "trials", "cond": _f31, "hint": (((("Climb the Tower to floor " + J.s(L_GameAbbey.ABBEY_TOWER)) + " and gather ") + J.s(L_GameAbbey.ABBEY_PAGES)) + " torn pages, or find the secret way.")}, {"id": "ngp", "ph": "late", "name": "New Game+", "pre": "trials", "cond": _f32, "hint": "Break the Throne of Ash, then close the book or keep writing."}]
	var _f33 = func(u = null):
		return [(u.get("id") if u is Dictionary else J.g(u, "id")), u]
	UNLOCK_BY = J.call_static("Object", "fromEntries", [J.mc_map(UNLOCK, _f33)])

static func unlocked(id = null):
	var u = J.gi(UNLOCK_BY, id)
	if ((not (u is Array or u is Dictionary or (u and u == u)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) or not J.t(L_GameData.S.get("player"))):
		return false
	var _xs1 = J.exc_save()
	return (not not J.t(J.mcall(u, "cond", [])))

static func begin(g: Dictionary) -> void:
	g["slow"] = {}

## The player knows the game: everything opens as it is earned.
static func hurry() -> void:
	L_GameData.S.erase("slow")

## True while a first game still keeps this one back.
static func held(id: String) -> bool:
	var s = L_GameData.S.get("slow") if L_GameData.S is Dictionary else null
	return s is Dictionary and not _earned and not s.has(id)

## Whether it is earned, open or not.
static func ready(id: String) -> bool:
	if not J.t(L_GamePhasesTown.anyClear()):
		return false
	var was := _earned
	_earned = true
	var o := false
	match id:
		"valley": o = true
		"fuse": o = J.t(L_GamePhasesTown.townOpen()) and J.length_(L_GameRuns.allMinions()) >= 2.0
		"heat": o = J.t(unlocked("heat")) and (not L_GameNights.leads() or L_GameNights.kept(1.0))
		"raids", "bm": o = J.t(L_GamePhasesTown.townOpen()) and J.t(unlocked(id))
		_: o = J.t(unlocked(id))
	_earned = was
	return o

## A dawn: the first of ORDER that is earned and still shut opens. Its id, or "".
static func dawn() -> String:
	var s = L_GameData.S.get("slow")
	if not s is Dictionary:
		return ""
	for id in ORDER:
		if not s.has(id) and ready(id):
			s[id] = J.n(L_GameData.S.get("day"))
			return id
	return ""

## What opened this morning, or "".
static func today() -> String:
	var s = L_GameData.S.get("slow") if L_GameData.S is Dictionary else null
	if s is Dictionary:
		for id in s:
			if J.eq(s[id], L_GameData.S.get("day")):
				return id
	return ""

## Until its first gate is won, a first game goes easier: somebody who presses what the guide rings and nothing cleverer
## should win the first Warren more often than not (dev/newplayer.gd measures it; without this, 1 in 20 did).
const GENTLE_HP := 0.85
const GENTLE_ATK := 0.65
const GENTLE_RAISE := 60.0

static func learning() -> bool:
	return L_GameData.S is Dictionary and L_GameData.S.get("slow") is Dictionary and not J.t(L_GameData.S.get("custom")) and not J.t(L_GamePhasesTown.anyClear())

static func gentle(list, di) -> void:
	if not J.eq(di, 0.0) or not learning():
		return
	for e in list:
		e["maxHp"] = maxf(1.0, roundf(J.n(e.maxHp) * GENTLE_HP))
		e["hp"] = e.maxHp
		e["atk"] = maxf(1.0, roundf(J.n(e.atk) * GENTLE_ATK))

## And its first keeper is met rested: health and mana come back at his door.
static func breath() -> void:
	if not learning():
		return
	L_GameData.S.player["hp"] = L_GamePlayer.pMax()
	L_GameData.S.player["mana"] = L_GamePlayer.pMana()
	for m in L_GameData.S.army:
		m["hp"] = m.maxHp

static func slowFix(g: Dictionary) -> void:
	if not g.has("slow"):
		return
	var was = g.slow
	if not was is Dictionary:
		g.erase("slow")
		return
	var o := {}
	for id in ORDER:
		if J.eq(J.typeof_(was.get(id)), "number") and J.is_finite_(was[id]) and was[id] >= 1.0:
			o[id] = floorf(was[id])
	g["slow"] = o

static func unlkTick(say = null):
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or not J.t(L_GameData.S.get("player"))):
		return []
	var seed_ = ((not J.t(L_GameData.S.get("unlk"))) if J.t((not J.t(L_GameData.S.get("unlk")))) else (not J.eq(J.typeof_(L_GameData.S.get("unlk")), "object")))
	var _t2 = null
	if (seed_ is Array or seed_ is Dictionary or (seed_ and seed_ == seed_)):
		var _t3 = {}
		L_GameData.S["unlk"] = _t3
		_t2 = _t3
	else:
		_t2 = L_GameData.S.get("unlk")
	var U = _t2
	var fresh = []
	for u in J.iter(UNLOCK):
		if (not J.t(J.gi(U, (u.get("id") if u is Dictionary else J.g(u, "id")))) and J.t(unlocked((u.get("id") if u is Dictionary else J.g(u, "id"))))):
			J.si(U, (u.get("id") if u is Dictionary else J.g(u, "id")), J.m_max_v([1.0, J.bor(L_GameData.S.get("day"), 0.0)]))
			if (not (seed_ is Array or seed_ is Dictionary or (seed_ and seed_ == seed_)) and (not J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "gates"))):
				J.mc_push(fresh, u)
	if (say is Array or say is Dictionary or (say and say == say)):
		for u_1 in J.iter(fresh):
			L_GamePlayer.notify((("New: " + J.s((u_1.get("name") if u_1 is Dictionary else J.g(u_1, "name")))) + ". Read about it in the Codex (The road ahead)."), "story")
	return fresh

static func unlkDay(id = null):
	return J.bor((J.gi(L_GameData.S.get("unlk"), id) if J.t((L_GameData.S.get("unlk") if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else (L_GameData.S.get("unlk") if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)), 0.0)

static func unlkFix(g = null):
	if not J.has_key(g, "unlk"):
		return null
	var o = (g.get("unlk") if g is Dictionary else J.g(g, "unlk"))
	if ((not (o is Array or o is Dictionary or (o and o == o)) or (not J.eq(J.typeof_(o), "object"))) or J.call_static("Array", "isArray", [o])):
		J.del(g, "unlk")
		return null
	var x = {}
	for k in J.keys(o):
		if (((J.t(J.gi(UNLOCK_BY, k)) and J.eq(J.typeof_(J.gi(o, k)), "number")) and J.is_finite_(J.gi(o, k))) and J.ge(J.gi(o, k), 1.0)):
			J.si(x, k, J.m_floor(J.gi(o, k)))
	if g is Dictionary: g["unlk"] = L_GameNemesis.keepOrder(o, x)
	else: J.sk(g, "unlk", L_GameNemesis.keepOrder(o, x))

static func roadRows():
	var _f1 = func(u = null):
		var on = unlocked((u.get("id") if u is Dictionary else J.g(u, "id")))
		var pre = ((not J.t(unlocked((u.get("pre") if u is Dictionary else J.g(u, "pre"))))) if J.t((u.get("pre") if u is Dictionary else J.g(u, "pre"))) else (u.get("pre") if u is Dictionary else J.g(u, "pre")))
		return {"u": u, "on": on, "day": unlkDay((u.get("id") if u is Dictionary else J.g(u, "id"))), "st": ("open" if (on is Array or on is Dictionary or (on and on == on)) else ("later" if (pre is Array or pre is Dictionary or (pre and pre == pre)) else "next"))}
	return J.mc_map(UNLOCK, _f1)

static func roadHTML():
	var R = roadRows()
	var PH = {"core": "The first days", "web": "The web (days 10 to 40)", "late": "The late kit (days 40 to 70)"}
	var _f1 = func(ph = null):
		var _f2 = func(r = null):
			return J.eq(J.g((r.get("u") if r is Dictionary else J.g(r, "u")), "ph"), ph)
		var _f3 = func(r_1 = null):
			return L_UiCodex.cxRow(J.g((r_1.get("u") if r_1 is Dictionary else J.g(r_1, "u")), "name"), (((("<span>Open since day " + J.s((r_1.get("day") if r_1 is Dictionary else J.g(r_1, "day")))) + ".</span>") if J.t((r_1.get("day") if r_1 is Dictionary else J.g(r_1, "day"))) else "<span>Open.</span>") if J.eq((r_1.get("st") if r_1 is Dictionary else J.g(r_1, "st")), "open") else ("<span>Later.</span>" if J.eq((r_1.get("st") if r_1 is Dictionary else J.g(r_1, "st")), "later") else ("<span>Earned. It opens at one of the next dawns.</span>" if ORDER.has(J.g(r_1.u, "id")) and held(J.g(r_1.u, "id")) and ready(J.g(r_1.u, "id")) else ("<span>" + J.s(J.g((r_1.get("u") if r_1 is Dictionary else J.g(r_1, "u")), "hint"))) + "</span>"))), ("Open" if J.eq((r_1.get("st") if r_1 is Dictionary else J.g(r_1, "st")), "open") else ("" if J.eq((r_1.get("st") if r_1 is Dictionary else J.g(r_1, "st")), "later") else "Next")))
		return ((("<p class=\"group-h\">" + J.s(J.gi(PH, ph))) + "</p>") + J.s(L_UiCodex.cxList(J.mc_map(J.mc_filter(R, _f2), _f3))))
	return (J.s(L_UiCodex.cxP("Every system of the game, in the order it usually opens. An open one shows the day it opened; a closed one shows its next step, or Later while the step before it is still closed.")) + J.mc_join(J.mc_map(J.call_static("Object", "keys", [PH]), _f1), ""))

