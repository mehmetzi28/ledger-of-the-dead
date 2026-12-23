# Translated from src/ui-screens.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiScreens
extends RefCounted

static var HOMES = null
static var LEDGER = null
static var TAB_ALIAS = null
static var GSUB_TAB = null
static var HOME_PANEL = null
static var ST_GLYPH = null
static var INTENT_ICO = null
static var KNOW_ANS = null
static var INT_SEEN = null
static var ORDER_KEYS = null
static var ORDER_KEY = null
static var ANS_M = null
static var ANS_S = null
static var AV_SORTS = null
static var QG_N = null
static var FELL_DOT = null
static var FELL_C = null

static func _top():
	var _f1 = func():
		return L_GamePhasesTown.towerOpen()
	var _f2 = func():
		return ("The Rift" + ((" &middot; next " + J.s(J.add(L_GameSkillsMarket.riftBest(), 1.0))) if J.t(L_GameSkillsMarket.riftOpen()) else (" &middot; Lv " + J.s(L_GameSkillsMarket.RIFT_LV))))
	var _f3 = func():
		return (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0))))
	var _f4 = func():
		return ("Trials" + (" &middot; tried today" if J.eq(J.g(L_GameRivalTrials.tri(), "day"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) else ""))
	var _f5 = func():
		return L_GameRivalTrials.trialOpen()
	var _f6 = func():
		return ("War table" + (((" &middot; " + J.s(J.length_(L_GameSkillsMarket.raidOrders()))) + " tonight") if J.t(J.length_(L_GameSkillsMarket.raidOrders())) else ""))
	var _f7 = func():
		return J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
	var _f8 = func():
		return J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")
	var _f9 = func():
		return L_GameWorkshop.consOpen()
	var _f10 = func():
		return L_GameGarden.gardenOpen()
	var _f11 = func():
		return L_GamePhasesTown.townOpen()
	var _f12 = func():
		return (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), L_GameBrew.BM_DAY) if J.t(J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), L_GameBrew.BM_DAY)) else L_GameBrew.bmOpen())
	var _f13 = func():
		return (L_GamePit.pitOpen() if (L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON)) else L_GamePit.PIT_ON)
	var _f14 = func():
		return (L_GameCrypt.cryptOpen() if (L_GameCrypt.CRYPT_ON is Array or L_GameCrypt.CRYPT_ON is Dictionary or (L_GameCrypt.CRYPT_ON and L_GameCrypt.CRYPT_ON == L_GameCrypt.CRYPT_ON)) else L_GameCrypt.CRYPT_ON)
	var _f15 = func():
		var _t16 = (L_GameAppr.apprOpen() if (L_GameAppr.APPR_ON is Array or L_GameAppr.APPR_ON is Dictionary or (L_GameAppr.APPR_ON and L_GameAppr.APPR_ON == L_GameAppr.APPR_ON)) else L_GameAppr.APPR_ON)
		return (_t16 if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else ((not not ((J.t((L_GameData.S.get("rp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rp"))) or J.t((L_GameData.S.get("research") if L_GameData.S is Dictionary else J.g(L_GameData.S, "research")))) or J.ge(L_GamePhasesTown.bl("library"), 1.0))) if (L_GameResearch.RESEARCH_ON is Array or L_GameResearch.RESEARCH_ON is Dictionary or (L_GameResearch.RESEARCH_ON and L_GameResearch.RESEARCH_ON == L_GameResearch.RESEARCH_ON)) else L_GameResearch.RESEARCH_ON))
	var _f17 = func():
		return L_GamePhasesTown.faithOpen()
	var _f18 = func():
		return J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "sp")
	var _f19 = func():
		return L_GameBrew.brewOpen()
	var _f20 = func():
		var _t22 = L_GameScars.SCAR_ON
		if (_t22 is Array or _t22 is Dictionary or (_t22 and _t22 == _t22)):
			_t22 = ((J.length_(L_GameScars.scarsL()) > 0.0) or (not not J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scarP"))))
		return _t22
	HOMES = [{"id": "h-valley", "name": "The Valley", "subs": [["gates", "Gates"], ["vmap", "Map"], ["tower", "Tower", _f1], ["rift", _f2, _f3], ["trial", _f4, _f5], ["war", _f6, J.fv(warOpen)]]}, {"id": "h-army", "name": "The Army", "n": _f7, "subs": [["army", "Army"], ["charms", "Charms", _f8], ["fuse", "Flesh Pit"], ["workshop", "Workshop", _f9], ["garden", "Garden", _f10]]}, {"id": "h-necro", "name": "The Necropolis", "subs": [["town", "Buildings", _f11], ["market", "Market"], ["bm", "Black market", _f12], ["pit", "The Pit", _f13], ["crypt", "The crypt", _f14], ["library", "Library", _f15], ["pantheon", "Temple", _f17]]}, {"id": "h-hero", "name": "The Hero", "n": _f18, "subs": [["skills", "Skills"], ["gear", "Gear"], ["hforge", "Heartforge"], ["brew", "Brewing", _f19], ["scars", "Scars", _f20], ["purse", "Purse"]]}, J.data("ui_screens", "HOMES[4]")]
	J.mc_push(J.g(HOMES[4], "subs"), ["cycle", "New game", func(): return L_Screens.native])
	for x in J.g(HOMES[4], "subs"):   # B5: natively these two are a view of the Records and a page of the Codex
		if x[0] in ["hist", "help"]: x.append(func(): return not L_Screens.native)
	LEDGER = J.g((HOMES[4] if HOMES is Array and HOMES.size() > 4 else J.gi(HOMES, 4.0)), "subs")
	TAB_ALIAS = {"play": "rec", "ledger": "h-ledger"}
	GSUB_TAB = {"open": "gates", "valley": "vmap", "war": "war", "rift": "rift", "trial": "trial"}
	var _f23 = func():
		return L_UiMap.valleyHTML()
	var _f24 = func():
		return L_UiValley.towerHTML()
	var _f25 = func():
		var _t26 = L_UiValley.raidHTML()
		return J.add((_t26 if (_t26 is Array or _t26 is Dictionary or (_t26 and _t26 == _t26)) else winP("war", "The War table", "<p class=\"lede\">No commander stands ready and nothing is in the field.</p>")), L_UiValley.armyBriefHTML())
	var _f27 = func():
		return J.add(L_UiValley.riftHTML(), L_UiValley.armyBriefHTML())
	var _f28 = func():
		return J.add(L_UiValley.trialHTML(), L_UiValley.armyBriefHTML())
	var _f29 = func():
		return L_UiArmy.armyTabHTML()
	var _f30 = func():
		if L_Screens.native: return L_ScreensArmy.charms_html()   # B3
		return L_UiArmy.charmsHTML()
	var _f31 = func():
		return L_UiArmy.fleshPitHTML()
	var _f32 = func():
		if L_Screens.native: return L_ScreensArmy.workshop_html()   # B3
		return winP("ws", "The Bone Workshop", L_UiArmy.wsHTML())
	var _f33 = func():
		if L_Screens.native: return L_ScreensArmy.garden_html()   # B3
		var _f34 = func(x = null, i = null):
			return (((((((("<div class=\"b-row\"><span>" + J.s(J.g((x.get("c") if x is Dictionary else J.g(x, "c")), "name"))) + " &middot; Lv ") + J.s(J.g((x.get("c") if x is Dictionary else J.g(x, "c")), "lvl"))) + "</span><span class=\"u-sub\">kept at the Embalmery</span><button class=\"btn small\" data-a=\"plant\" data-k=\"") + J.s(i)) + "\"") + ("" if J.lt(J.length_(L_GameGarden.gardenL()), L_GameGarden.gardenPlots()) else " disabled title=\"Every plot is taken\"")) + ">Plant</button></div>")
		return winP("gd", "The grave garden", (J.mc_join(J.mc_map(((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm")) if J.t((L_GameData.S.get("embalm") if L_GameData.S is Dictionary else J.g(L_GameData.S, "embalm"))) else []), _f34), "") + J.s(L_UiArmy.gardenHTML())))
	var _f35 = func():
		return L_UiTown.buildHTML()
	var _f36 = func():
		return L_Screens.market_html()   # R55: the native market's place, or the web page
	var _f37 = func():
		if L_Screens.native: return L_Screens.bm_html()   # B2
		return winP("bm", "Black market", L_UiTown.bmHTML(J.ge(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax())))
	var _f38 = func():
		if L_Screens.native: return L_ScreensHouses.pit_html()   # B6
		return L_UiTown.pitHTML()
	var _f39 = func():
		if L_Screens.native: return L_ScreensHouses.crypt_html()   # B6
		return L_UiTown.cryptHTML()
	var _f40 = func():
		if L_Screens.native: return L_ScreensHouses.library_html()   # B6
		var _t41 = L_UiTown.apprHTML()
		return J.add(winP("lib", "The Library", (_t41 if (_t41 is Array or _t41 is Dictionary or (_t41 and _t41 == _t41)) else "<p class=\"lede\">Apprentices come to the Library at level 2.</p>")), L_UiTown.researchHTML())
	var _f42 = func():
		if L_Screens.native: return L_ScreensHouses.temple_html()   # B6
		return winP("tpl", "The Temple", L_UiTown.faithHTML())
	var _f43 = func():
		if L_Screens.native: return L_ScreensHero.skills_html()   # B4
		return L_UiHero.skillsHTML()
	var _f44 = func():
		if L_Screens.native: return L_ScreensHero.gear_html()   # B4
		return J.add(L_UiHero.loadoutHTML(), L_UiHero.bagHTML())
	var _f45 = func():
		if L_Screens.native: return L_ScreensHero.forge_html()   # B4
		return winP("hf", "The Heartforge", J.add(L_UiHero.heartforgeHTML(J.ge(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax())), L_UiHero.psForgeHTML(J.ge(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax()))))
	var _f46 = func():
		if L_Screens.native: return L_ScreensHero.brew_html()   # B4
		return winP("brew", "Brewing", L_UiHero.brewHTML())
	var _f47 = func():
		if L_Screens.native: return L_ScreensHero.scars_html()   # B4
		var _t48 = L_UiHero.scarsHTML()
		return (_t48 if (_t48 is Array or _t48 is Dictionary or (_t48 and _t48 == _t48)) else winP("sc", "Scars", "<p class=\"lede\">No scars.</p>"))
	var _f49 = func():
		if L_Screens.native: return L_ScreensHero.purse_html()   # B4
		return L_UiHero.purseHTML()
	var _f50 = func():
		return L_UiValley.gatesPageHTML()
	var _f51 = func():
		if L_Screens.native: return L_ScreensLedger.story_html()   # B5
		return L_UiLedger.loreHTML()
	var _f52 = func():
		if L_Screens.native: return L_ScreensLedger.mem_html()   # B5
		return L_UiLedger.memorialHTML()
	var _f53 = func():
		if L_Screens.native: return L_ScreensLedger.coll_html()   # B5
		return L_UiLedger.titlesHTML()
	var _f54 = func():
		if L_Screens.native: return L_ScreensLedger.rec_html()   # B5
		return J.add(J.add(L_UiLedger.recordsHTML(), L_UiLedger.deathLedgerHTML()), L_UiLedger.playHTML())
	var _f55 = func():
		return L_UiLedger.histHTML()
	var _f56 = func():
		if L_Screens.native: return L_ScreensLedger.bes_html()   # B5
		return L_UiLedger.bestiaryHTML()
	var _f57 = func():
		if L_Screens.native: return L_ScreensLedger.codex_html()   # B5
		return L_UiCodex.codexHTML()
	var _f58 = func():
		return L_UiLedger.helpHTML()
	var _f59 = func():
		return L_UiPanels.saveTabHTML()
	HOME_PANEL = {"cycle": func(): return L_ScreensLedger.cycle_html(), "vmap": _f23, "tower": _f24, "war": _f25, "rift": _f27, "trial": _f28, "army": _f29, "charms": _f30, "fuse": _f31, "workshop": _f32, "garden": _f33, "town": _f35, "market": _f36, "bm": _f37, "pit": _f38, "crypt": _f39, "library": _f40, "pantheon": _f42, "skills": _f43, "gear": _f44, "hforge": _f45, "brew": _f46, "scars": _f47, "purse": _f49, "gates": _f50, "lore": _f51, "mem": _f52, "titles": _f53, "rec": _f54, "hist": _f55, "bes": _f56, "codex": _f57, "help": _f58, "settings": _f59}
	var _f60 = func(G_ = null):
		var o = {}
		for k in J.keys(G_):
			J.si(o, k, (("<svg class=\"pg\" viewBox=\"0 0 10 10\" aria-hidden=\"true\">" + J.s(J.gi(G_, k))) + "</svg>"))
			pass
		return o
	ST_GLYPH = J.fcall(_f60, [J.data("ui_screens", "ST_GLYPH")])
	INTENT_ICO = J.data("ui_screens", "INTENT_ICO")
	KNOW_ANS = J.data("ui_screens", "KNOW_ANS")
	INT_SEEN = {}   # foe id -> [the foe, last intent seen]; a JS WeakMap keyed by the foe, but a Godot map hashes a Dictionary key by its contents, which change every turn
	ORDER_KEYS = {"z": "vanguard", "x": "striker", "c": "mender", "v": "reaper"}
	var _f61 = func(_p0 = null):
		var k_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var r = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return [r, J.mc_toUpperCase(k_1)]
	ORDER_KEY = J.call_static("Object", "fromEntries", [J.mc_map(J.call_static("Object", "entries", [ORDER_KEYS]), _f61)])
	ANS_M = "<span class=\"ans-m\" aria-hidden=\"true\" title=\"Answers the charge\"></span>"
	ANS_S = "<span class=\"sr-only\">, answers the charge</span>"
	AV_SORTS = {"": "Army order", "power": "Power", "level": "Level", "rank": "Rank", "stage": "Stage"}
	QG_N = 6.0
	FELL_DOT = {"bleed": "bleeding", "burn": "burns", "poison": "poison", "blight": "blight"}
	FELL_C = {"taunt": "Taunt was not used.", "ward": "Bone Ward was down.", "chill": "Grave Chill was ready but not used.", "focus": "Focus was not used to break it.", "guard": "Guard was not used."}

static func winP(id = null, t = null, b = null):
	return (((((((("<section class=\"win\" aria-labelledby=\"h-" + J.s(id)) + "\"><h2 class=\"win-h\" id=\"h-") + J.s(id)) + "\">") + J.s(t)) + "</h2>") + J.s(b)) + "</section>")

static func warOpen():
	var _t1 = J.mc_some(L_GameSkillsMarket.raidPool(), J.fv(L_GameSkillsMarket.isCommander))
	var _t2 = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else (J.length_(L_GameSkillsMarket.raidOrders()) > 0.0))
	var _t3 = (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else (J.length_(((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog")) if J.t((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog"))) else [])) > 0.0))
	return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else (J.length_(L_GameExp.expOut()) > 0.0))

static func subOpen(x = null):
	var _xs1 = J.exc_save()
	return ((not J.t((x[2] if x is Array and x.size() > 2 else J.gi(x, 2.0)))) if J.t((not J.t((x[2] if x is Array and x.size() > 2 else J.gi(x, 2.0))))) else (not not J.t(J.mcall(x, J.key(2.0), []))))

static func homeOf(k = null):
	var _f1 = func(H = null):
		var _f2 = func(x = null):
			return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), k)
		return J.mc_some((H.get("subs") if H is Dictionary else J.g(H, "subs")), _f2)
	var _t3 = J.mc_find(HOMES, _f1)
	return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else null)

static func homeSubs(H = null):
	return J.mc_filter((H.get("subs") if H is Dictionary else J.g(H, "subs")), J.fv(subOpen))

static func homeFirst(H = null):
	var L_ = homeSubs(H)
	var last = J.gi(((L_UiIcons.ui.get("hsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hsub")) if J.t((L_UiIcons.ui.get("hsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hsub"))) else {}), (H.get("id") if H is Dictionary else J.g(H, "id")))
	var _f1 = func(x = null):
		return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), last)
	var _f2 = func(x_1 = null):
		return J.eq((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)), (H.get("def") if H is Dictionary else J.g(H, "def")))
	return (last if J.mc_some(L_, _f1) else ((H.get("def") if H is Dictionary else J.g(H, "def")) if J.mc_some(L_, _f2) else J.gi((L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0)), 0.0)))

static func tabGo(k_in = null):
	var k = [L_ScreensLedger.fold(k_in)]   # B5
	k[0] = (J.gi(TAB_ALIAS, k[0]) if J.t(J.gi(TAB_ALIAS, k[0])) else k[0])
	var _f1 = func(x = null):
		return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), k[0])
	var H = J.mc_find(HOMES, _f1)
	if (H is Array or H is Dictionary or (H and H == H)):
		k[0] = homeFirst(H)
		pass
	var h = homeOf(k[0])
	if (h is Array or h is Dictionary or (h and h == h)):
		var _f2 = func(y = null):
			return J.eq((y[0] if y is Array and y.size() > 0 else J.gi(y, 0.0)), k[0])
		var x_1 = J.mc_find((h.get("subs") if h is Dictionary else J.g(h, "subs")), _f2)
		if not J.t(subOpen(x_1)):
			return false
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["hsub"] = ((L_UiIcons.ui.get("hsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hsub")) if J.t((L_UiIcons.ui.get("hsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hsub"))) else {})
		else: J.sk(L_UiIcons.ui, "hsub", ((L_UiIcons.ui.get("hsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hsub")) if J.t((L_UiIcons.ui.get("hsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hsub"))) else {}))
		J.si((L_UiIcons.ui.get("hsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hsub")), (h.get("id") if h is Dictionary else J.g(h, "id")), k[0])
		pass
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = k[0]
	else: J.sk(L_UiIcons.ui, "tab", k[0])
	var g = J.gi({"gates": "open", "vmap": "valley", "war": "war", "rift": "rift", "trial": "trial"}, k[0])
	if (g is Array or g is Dictionary or (g and g == g)):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["gsub"] = g
		else: J.sk(L_UiIcons.ui, "gsub", g)
		pass
	return true

static func spendStrip():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (J.le((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 0.0) and not J.gt((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 0.0)):
		return ""
	var _f1 = func(_p0 = null):
		var k = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var n = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return (((((("<button class=\"btn small\" data-a=\"alloc\" data-k=\"" + J.s(k)) + "\" aria-label=\"Add a point to ") + J.s(n)) + "\">+ ") + J.s(n)) + "</button>")
	return ((("<div class=\"spend-strip\">" + (((((("<span>" + J.s((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")))) + " point") + ("s" if J.gt((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 1.0) else "")) + " to spend:</span>") + J.mc_join(J.mc_map([["strength", "Strength"], ["constitution", "Constitution"], ["intelligence", "Intelligence"], ["will", "Will"]], _f1), "")) if J.gt((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 0.0) else "")) + ((((("<button class=\"btn small primary\" data-a=\"tab\" data-k=\"skills\">" + J.s((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")))) + " skill point") + ("s" if J.gt((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 1.0) else "")) + ": open Skills</button>") if J.gt((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 0.0) else "")) + "</div>")

static func townHTML():
	J.sk(L_UiIcons.ui, "tab", L_ScreensLedger.fold(J.g(L_UiIcons.ui, "tab")))   # B5
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = (J.gi(TAB_ALIAS, (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))) if (J.t(J.gi(TAB_ALIAS, (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")))) and (not J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "ledger"))) else (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")))
	else: J.sk(L_UiIcons.ui, "tab", (J.gi(TAB_ALIAS, (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))) if (J.t(J.gi(TAB_ALIAS, (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")))) and (not J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "ledger"))) else (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))))
	if ((J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "gates") and J.t(J.gi(GSUB_TAB, (L_UiIcons.ui.get("gsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gsub"))))) and (not J.eq((L_UiIcons.ui.get("gsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gsub")), "open"))):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = J.gi(GSUB_TAB, (L_UiIcons.ui.get("gsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gsub")))
		else: J.sk(L_UiIcons.ui, "tab", J.gi(GSUB_TAB, (L_UiIcons.ui.get("gsub") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "gsub"))))
		pass
	var H = homeOf((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")))
	var _f1 = func(x = null):
		return J.eq((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)), (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")))
	if (((H is Array or H is Dictionary or (H and H == H)) and not J.t(subOpen(J.mc_find((H.get("subs") if H is Dictionary else J.g(H, "subs")), _f1)))) or (not (H is Array or H is Dictionary or (H and H == H)) and not J.t(J.gi(HOME_PANEL, (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")))))):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
		else: J.sk(L_UiIcons.ui, "tab", "gates")
		pass
	var cur = homeOf((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")))
	var h = J.add(J.add(J.add(L_UiPanels.notesHTML(), L_Screens.board_place()), ((L_ScreensHouses.dawn_html() if L_Screens.native else L_UiTown.dawnHTML()) if ((J.t(L_GameBoard.dawnDue()) or J.t((L_UiIcons.ui.get("dawn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "dawn")))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else "")), spendStrip())
	var _f2 = func(H_1 = null, i = null):
		var n = (J.mcall(H_1, "n", []) if J.t((H_1.get("n") if H_1 is Dictionary else J.g(H_1, "n"))) else 0.0)
		return ((((((((((("<button class=\"tab\" role=\"tab\" data-a=\"tab\" data-k=\"" + J.s((H_1.get("id") if H_1 is Dictionary else J.g(H_1, "id")))) + "\" aria-keyshortcuts=\"") + J.s(J.add(i, 1.0))) + "\" aria-selected=\"") + J.s(J.eq(cur, H_1))) + "\">") + J.s((H_1.get("name") if H_1 is Dictionary else J.g(H_1, "name")))) + ((" &middot; " + J.s(n)) if (n is Array or n is Dictionary or (n and n == n)) else "")) + "<kbd aria-hidden=\"true\">") + J.s(J.add(i, 1.0))) + "</kbd></button>")
	h = (J.s(h) + J.s(L_Screens.homes("homes", (("<div class=\"tabs\" role=\"tablist\">" + J.mc_join(J.mc_map(HOMES, _f2), "")) + "<button class=\"tab keyhint\" data-a=\"keys\" aria-keyshortcuts=\"?\" aria-label=\"Keyboard shortcuts\" title=\"Keyboard shortcuts\">?</button></div>"))))
	var lg = J.eq(cur, (HOMES[4] if HOMES is Array and HOMES.size() > 4 else J.gi(HOMES, 4.0)))
	var cv = L_GameCollection.cosOf("cover")
	for k in J.iter(J.call_static("Object", "keys", [(L_GameCollection.COS.get("cover") if L_GameCollection.COS is Dictionary else J.g(L_GameCollection.COS, "cover"))])):
		J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "toggle", [("cv-" + J.s(k)), (J.eq(cv, k) if (lg is Array or lg is Dictionary or (lg and lg == lg)) else lg)])
		pass
	if (cur is Array or cur is Dictionary or (cur and cur == cur)):
		if J.eq(cur, (HOMES[4] if HOMES is Array and HOMES.size() > 4 else J.gi(HOMES, 4.0))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["ledger"] = (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))
			else: J.sk(L_UiIcons.ui, "ledger", (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")))
			pass
		var L_ = homeSubs(cur)
		if ((float(L_.size()) if L_ is Array else J.length_(L_)) > 1.0):
			var _f3 = func(x_1 = null, i_1 = null):
				return (((((((((("<button class=\"btn small" + (" primary" if J.eq((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)), (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))) else "")) + "\" role=\"tab\" data-a=\"tab\" data-k=\"") + J.s((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)))) + "\" aria-selected=\"") + J.s(J.eq((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)), (L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))))) + "\"") + (((" aria-keyshortcuts=\"Shift+" + J.s(J.add(i_1, 1.0))) + "\"") if J.lt(i_1, 9.0) else "")) + ">") + J.s((J.mcall(x_1, J.key(1.0), []) if J.eq(J.typeof_((x_1[1] if x_1 is Array and x_1.size() > 1 else J.gi(x_1, 1.0))), "function") else (x_1[1] if x_1 is Array and x_1.size() > 1 else J.gi(x_1, 1.0))))) + "</button>")
			h = (J.s(h) + J.s(L_Screens.homes("hsubs", ((("<div class=\"chips sub-nav home-subs\" role=\"tablist\" aria-label=\"" + J.s((cur.get("name") if cur is Dictionary else J.g(cur, "name")))) + "\">") + J.mc_join(J.mc_map(L_, _f3), "")) + "</div>")))
			pass
		pass
	return J.add(h, J.mcall(HOME_PANEL, J.key((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))), []))

static func nick(u = null):
	return ("You" if J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p") else ((u.get("nick") if u is Dictionary else J.g(u, "nick")) if J.t((u.get("nick") if u is Dictionary else J.g(u, "nick"))) else (u.get("name") if u is Dictionary else J.g(u, "name"))))

static func stPills(u = null):
	if (not (u is Array or u is Dictionary or (u and u == u)) or J.le((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)):
		return ""
	var p = []
	var _f1 = func(t = null):
		return (((J.s(t) + " turn") + ("s" if J.gt(t, 1.0) else "")) + " left.")
	var tl = _f1
	var _f2 = func(cls = null, lab = null, tip = null):
		var _t4 = (((("<span class=\"pill " + J.s(cls)) + "\" title=\"") + J.s(tip)) + "\">")
		var _t5 = J.gi(ST_GLYPH, J.mc_slice(cls, 2.0))
		return J.mc_push(p, (((_t4 + J.s((_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else ""))) + J.s(lab)) + "</span>"))
	var add = _f2
	if J.t((u.get("dots") if u is Dictionary else J.g(u, "dots"))):
		for k in J.iter(J.call_static("Object", "keys", [(u.get("dots") if u is Dictionary else J.g(u, "dots"))])):
			var o = J.gi((u.get("dots") if u is Dictionary else J.g(u, "dots")), k)
			if J.t(J.gi(L_GameGateRules.DOTS, k)):
				J.fcall(add, [("p-" + J.s(k)), ((J.s(J.g(J.gi(L_GameGateRules.DOTS, k), "name")) + " ") + J.s((o.get("t") if o is Dictionary else J.g(o, "t")))), ((((J.s(J.g(J.gi(L_GameGateRules.DOTS, k), "tip")) + " ") + J.s((o.get("d") if o is Dictionary else J.g(o, "d")))) + " damage a turn. ") + J.s(J.fcall(tl, [(o.get("t") if o is Dictionary else J.g(o, "t"))])))])
				pass
			pass
		pass
	if J.t(L_GameSkillsMarket.hasTrait(u, "stitched")):
		J.fcall(add, ["p-shield", ("Stitched &middot; " + ("spent" if J.ge(((u.get("sx") if u is Dictionary else J.g(u, "sx")) if J.t((u.get("sx") if u is Dictionary else J.g(u, "sx"))) else 0.0), (2.0 if J.t(L_GameSkillsMarket.hasTrait(u, "patchwork")) else 1.0)) else "ready")), J.g((L_GameSkillsMarket.TRAITS.get("stitched") if L_GameSkillsMarket.TRAITS is Dictionary else J.g(L_GameSkillsMarket.TRAITS, "stitched")), "desc")])
		pass
	if J.gt((u.get("stun") if u is Dictionary else J.g(u, "stun")), 0.0):
		J.fcall(add, ["p-frozen", ("Frozen " + J.s((u.get("stun") if u is Dictionary else J.g(u, "stun")))), ("Frozen solid: skips its turn, and a charging move is lost. " + J.s(J.fcall(tl, [(u.get("stun") if u is Dictionary else J.g(u, "stun"))])))])
		pass
	if J.t((u.get("curse") if u is Dictionary else J.g(u, "curse"))):
		J.fcall(add, ["p-cursed", ("Cursed " + J.s(J.g((u.get("curse") if u is Dictionary else J.g(u, "curse")), "t"))), ((("Takes " + J.s(J.m_round(((J.n(J.g((u.get("curse") if u is Dictionary else J.g(u, "curse")), "mul")) - 1.0) * 100.0)))) + "% more damage from every source. ") + J.s(J.fcall(tl, [J.g((u.get("curse") if u is Dictionary else J.g(u, "curse")), "t")])))])
		pass
	if J.t((u.get("st") if u is Dictionary else J.g(u, "st"))):
		for k_1 in J.iter(J.call_static("Object", "keys", [L_GameGateRules.CONDS])):
			if J.gt(J.gi((u.get("st") if u is Dictionary else J.g(u, "st")), k_1), 0.0):
				J.fcall(add, [("p-" + J.s(k_1)), ((J.s(J.g(J.gi(L_GameGateRules.CONDS, k_1), "name")) + " ") + J.s(J.gi((u.get("st") if u is Dictionary else J.g(u, "st")), k_1))), ((J.s(J.g(J.gi(L_GameGateRules.CONDS, k_1), "desc")) + " ") + J.s(J.fcall(tl, [J.gi((u.get("st") if u is Dictionary else J.g(u, "st")), k_1)])))])
				pass
			pass
		pass
	if ((not J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p")) and J.gt((u.get("shield") if u is Dictionary else J.g(u, "shield")), 0.0)):
		J.fcall(add, ["p-shield", ("Shield " + J.s((u.get("shield") if u is Dictionary else J.g(u, "shield")))), "A bone shield soaks damage before HP."])
		pass
	if (J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p") and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		var t_1 = L_GameFaithStory.tetherFront()
		if (t_1 is Array or t_1 is Dictionary or (t_1 and t_1 == t_1)):
			J.fcall(add, ["p-shield", "Tethered", ((("Soul Tether: " + J.s((t_1.get("nick") if t_1 is Dictionary else J.g(t_1, "nick")))) + " stands in front. ") + J.s(L_GameFaithStory.TETHER_TXT))])
			pass
		pass
	return ((("<div class=\"pills\">" + J.mc_join(p, "")) + "</div>") if J.t((float(p.size()) if p is Array else J.length_(p))) else "")

static func aboutN(n = null):
	return (n if J.lt(n, 50.0) else (J.m_round(J.div(J.n(n), (5.0 if J.lt(n, 200.0) else 10.0))) * (5.0 if J.lt(n, 200.0) else 10.0)))

static func endDot(t = null):
	return (t if J.mc_test(_RE0, t) else (J.s(t) + "."))

static func sigHTML(s = null):
	return (((((("<b class=\"kn\">you " + J.s((s.get("you") if s is Dictionary else J.g(s, "you")))) + "</b>") if ((s.get("you") if s is Dictionary else J.g(s, "you")) != null) else "") + ((("<b class=\"kn\">army " + J.s((s.get("army") if s is Dictionary else J.g(s, "army")))) + "</b>") if J.t((s.get("army") if s is Dictionary else J.g(s, "army"))) else "")) + ((("<b class=\"kn\">vanguard " + J.s(aboutN((s.get("van") if s is Dictionary else J.g(s, "van"))))) + "</b>") if ((s.get("van") if s is Dictionary else J.g(s, "van")) != null) else "")) if (s is Array or s is Dictionary or (s and s == s)) else "")

static func ansHTML(c = null):
	var _f1 = func(k = null):
		return J.gi(J.gi(KNOW_ANS, k), 1.0)
	var _f2 = func(k_1 = null):
		return (("<span>" + J.s(J.gi(J.gi(KNOW_ANS, k_1), 0.0))) + "</span>")
	return ((((("<div class=\"kn-ans\" title=\"" + J.mc_join(J.mc_map(c, _f1), " ")) + "\">") + J.mc_join(J.mc_map(c, _f2), " &middot; ")) + "</div>") if ((c is Array or c is Dictionary or (c and c == c)) and J.t((float(c.size()) if c is Array else J.length_(c)))) else "")

static func intentHTML(u = null):
	var i = L_GameGateRules.intentInfo(u)
	if not (i is Array or i is Dictionary or (i and i == i)):
		return ""
	var K = J.fcall(L_GameGateRules.foeKnow, [u])
	var _f1 = func(a = null):
		return endDot(((J.s(J.g(J.gi(L_GamePhasesTown.AFFIX, a), "name")) + ": ") + J.s(J.g(J.gi(L_GamePhasesTown.AFFIX, a), "desc"))))
	var _f2 = func(k = null):
		return J.gi(J.gi(KNOW_ANS, k), 1.0)
	var tip = J.mc_join(J.mc_concat([(i.get("tip") if i is Dictionary else J.g(i, "tip"))], (J.mc_map((K.get("aff") if K is Dictionary else J.g(K, "aff")), _f1) if J.t((K.get("aff") if K is Dictionary else J.g(K, "aff"))) else []), (J.mc_map((K.get("ans") if K is Dictionary else J.g(K, "ans")), _f2) if J.t((K.get("ans") if K is Dictionary else J.g(K, "ans"))) else [])), " ")
	var ik = ((J.s((i.get("k") if i is Dictionary else J.g(i, "k"))) + "|") + J.s((i.get("txt") if i is Dictionary else J.g(i, "txt"))))
	var uk = J.s((u.get("id") if u is Dictionary else J.g(u, "id")))
	var _t3 = INT_SEEN.get(uk)
	var im = (_t3[1] if _t3 != null and is_same(_t3[0], u) else {})   # the same foe, not one of a new game with the same id
	var T_ = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn") if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else 0.0)
	if (not J.eq((im.get("k") if im is Dictionary else J.g(im, "k")), ik)):
		if ((im.get("k") if im is Dictionary else J.g(im, "k")) != null):
			if im is Dictionary: im["t"] = T_
			else: J.sk(im, "t", T_)
			pass
		if im is Dictionary: im["k"] = ik
		else: J.sk(im, "k", ik)
		if not INT_SEEN.has(uk) and INT_SEEN.size() >= 64: INT_SEEN.erase(INT_SEEN.keys()[0])   # the foes of past fights
		INT_SEEN[uk] = [u, im]
		pass
	return ((((((((((((((("<div class=\"intent i-" + J.s((i.get("k") if i is Dictionary else J.g(i, "k")))) + (" i-chg" if J.eq((im.get("t") if im is Dictionary else J.g(im, "t")), T_) else "")) + "\" title=\"") + J.s(tip)) + "\"><svg viewBox=\"0 0 12 12\" width=\"12\" height=\"12\" aria-hidden=\"true\"><path d=\"") + J.s(J.gi(INTENT_ICO, (i.get("k") if i is Dictionary else J.g(i, "k"))))) + "\"/></svg><span>") + J.s((i.get("txt") if i is Dictionary else J.g(i, "txt")))) + "</span>") + ((("<b class=\"kn\">about " + J.s(aboutN((K.get("dmg") if K is Dictionary else J.g(K, "dmg"))))) + "</b>") if ((K.get("dmg") if K is Dictionary else J.g(K, "dmg")) != null) else "")) + ("<span class=\"kn-crit\" title=\"A striker: its blow can crit for 80% more and open a wound.\">can crit</span>" if J.t((K.get("crit") if K is Dictionary else J.g(K, "crit"))) else "")) + J.s(sigHTML((K.get("sig") if K is Dictionary else J.g(K, "sig"))))) + "</div>") + ((("<div class=\"intent-2\"><span>then likely</span> <span>" + J.s(J.g((K.get("next") if K is Dictionary else J.g(K, "next")), "txt"))) + "</span></div>") if J.t((K.get("next") if K is Dictionary else J.g(K, "next"))) else "")) + J.s(ansHTML((K.get("ans") if K is Dictionary else J.g(K, "ans")))))

static func downTip(m = null):
	var c = L_GameRuns.shatterOdds(m)
	return ((("Down: " + J.s(c)) + "% to shatter after the room") if (c is Array or c is Dictionary or (c and c == c)) else "Down: cannot shatter")

static func unitCard(u = null, side = null, mini_ = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var isP = J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p")
	var max_ = (L_GamePlayer.pMax() if (isP is Array or isP is Dictionary or (isP and isP == isP)) else (u.get("maxHp") if u is Dictionary else J.g(u, "maxHp")))
	var _t1 = J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), L_GameRuns.fxKey(u))
	var f = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else {"d": 0.0, "h": 0.0})
	var dead = J.le((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)
	var _t2 = (J.eq((r.get("target") if r is Dictionary else J.g(r, "target")), (u.get("id") if u is Dictionary else J.g(u, "id"))) if J.t((side is String and side == "foe")) else (side is String and side == "foe"))
	var sel = ((not (dead is Array or dead is Dictionary or (dead and dead == dead))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var ch = (L_GameGateRules.chargeInfo(u) if ((side is String and side == "foe") and not (isP is Array or isP is Dictionary or (isP and isP == isP))) else null)
	var _f3 = func(a = null):
		return ((((" &middot; <span class=\"aff\" title=\"" + J.s(J.g(J.gi(L_GamePhasesTown.AFFIX, a), "desc"))) + "\">") + J.s(J.g(J.gi(L_GamePhasesTown.AFFIX, a), "name"))) + "</span>")
	var _f4 = func(k = null):
		return ((((" &middot; <span class=\"kit\" title=\"" + J.s(L_GameKits.echoTxt(k))) + "\">Echo: ") + J.s(J.g(J.gi(L_GameKits.KITS, k), "name"))) + "</span>")
	var tag = ("Necromancer" if (isP is Array or isP is Dictionary or (isP and isP == isP)) else ((((((((((J.s(J.g(J.gi(L_GameData.ROLES, (u.get("role") if u is Dictionary else J.g(u, "role"))), "label")) + (" &middot; Armed" if J.t(L_GameData.isArmed(((u.get("base") if u is Dictionary else J.g(u, "base")) if J.t((u.get("base") if u is Dictionary else J.g(u, "base"))) else (u.get("name") if u is Dictionary else J.g(u, "name"))))) else "")) + (" &middot; Boss" if J.t((u.get("boss") if u is Dictionary else J.g(u, "boss"))) else "")) + (" &middot; Elite" if J.t((u.get("elite") if u is Dictionary else J.g(u, "elite"))) else "")) + (((((" &middot; <span title=\"" + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (u.get("abil") if u is Dictionary else J.g(u, "abil"))), "desc"))) + "\">") + J.s(J.g(J.gi(L_GameGateRules.BOSS_ABIL, (u.get("abil") if u is Dictionary else J.g(u, "abil"))), "name"))) + "</span>") if ((J.t((u.get("abil") if u is Dictionary else J.g(u, "abil"))) and not (isP is Array or isP is Dictionary or (isP and isP == isP))) and not J.t((u.get("kit") if u is Dictionary else J.g(u, "kit")))) else "")) + J.s((L_GameBossKits.bossRotChip(u) if (J.t((u.get("kit") if u is Dictionary else J.g(u, "kit"))) and not (isP is Array or isP is Dictionary or (isP and isP == isP))) else ""))) + (" &middot; <span class=\"phase-t\">Second phase</span>" if (J.t((u.get("phase2") if u is Dictionary else J.g(u, "phase2"))) and not (isP is Array or isP is Dictionary or (isP and isP == isP))) else "")) + (" &middot; <span class=\"phase-t pg-lock\" title=\"It will show its twist before it falls further.\">&#128274; Held at the line</span>" if (J.t((u.get("pgate") if u is Dictionary else J.g(u, "pgate"))) and not (isP is Array or isP is Dictionary or (isP and isP == isP))) else "")) + (J.mc_join(J.mc_map((u.get("aff") if u is Dictionary else J.g(u, "aff")), _f3), "") if (J.t((u.get("aff") if u is Dictionary else J.g(u, "aff"))) and not (isP is Array or isP is Dictionary or (isP and isP == isP))) else "")) + J.s((L_GameKits.kitChip(u) if ((side is String and side == "foe") and not (isP is Array or isP is Dictionary or (isP and isP == isP))) else (J.mc_join(J.mc_map(L_GameKits.echoKits(u), _f4), "") if J.t(J.length_(L_GameKits.echoKits(u))) else "")))) + (((((" &middot; <span class=\"stash-t\" title=\"A body the rival stole. " + J.s(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, (u.get("scd") if u is Dictionary else J.g(u, "scd"))), "when"))) + "\">") + J.s(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, (u.get("scd") if u is Dictionary else J.g(u, "scd"))), "name"))) + "</span>") if (J.t((u.get("scd") if u is Dictionary else J.g(u, "scd"))) and J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (u.get("scd") if u is Dictionary else J.g(u, "scd"))))) else "")))
	var rk = ("" if (isP is Array or isP is Dictionary or (isP and isP == isP)) else (((("<span class=\"rk r" + J.s((u.get("rankI") if u is Dictionary else J.g(u, "rankI")))) + "\">") + J.s(J.gi(L_GameData.RANKS, (u.get("rankI") if u is Dictionary else J.g(u, "rankI"))))) + "</span>"))
	var D_ = (J.gi(L_FxCues.DT_FX, (f.get("ty") if f is Dictionary else J.g(f, "ty"))) if J.t(((not J.eq((f.get("ty") if f is Dictionary else J.g(f, "ty")), "phys")) if J.t((f.get("ty") if f is Dictionary else J.g(f, "ty"))) else (f.get("ty") if f is Dictionary else J.g(f, "ty")))) else ((not J.eq((f.get("ty") if f is Dictionary else J.g(f, "ty")), "phys")) if J.t((f.get("ty") if f is Dictionary else J.g(f, "ty"))) else (f.get("ty") if f is Dictionary else J.g(f, "ty"))))
	var th = (J.mc_get(L_FxCues.threatMap(), J.s(L_GameRuns.fxKey(u))) if (not (dead is Array or dead is Dictionary or (dead and dead == dead)) and (not (side is String and side == "foe"))) else null)
	var fx = ((((((((((((("<span class=\"fx neg" + ((" dt-" + J.s((f.get("ty") if f is Dictionary else J.g(f, "ty")))) if (D_ is Array or D_ is Dictionary or (D_ and D_ == D_)) else "")) + (" wk" if J.eq((f.get("w") if f is Dictionary else J.g(f, "w")), "weak") else "")) + "\"") + (((" style=\"color:" + J.s((D_.get("c") if D_ is Dictionary else J.g(D_, "c")))) + "\"") if (D_ is Array or D_ is Dictionary or (D_ and D_ == D_)) else "")) + ">") + J.s((L_FxCues.dtGlyph((f.get("ty") if f is Dictionary else J.g(f, "ty"))) if (D_ is Array or D_ is Dictionary or (D_ and D_ == D_)) else ""))) + "-") + J.s((f.get("d") if f is Dictionary else J.g(f, "d")))) + "</span>") if J.t((f.get("d") if f is Dictionary else J.g(f, "d"))) else ((("<span class=\"fx pos\">+" + J.s((f.get("h") if f is Dictionary else J.g(f, "h")))) + "</span>") if J.t((f.get("h") if f is Dictionary else J.g(f, "h"))) else "")) + ("<span class=\"fx wkt\">Weak</span>" if (J.t((f.get("d") if f is Dictionary else J.g(f, "d"))) and J.eq((f.get("w") if f is Dictionary else J.g(f, "w")), "weak")) else ("<span class=\"fx rst\">Resisted</span>" if (J.t((f.get("d") if f is Dictionary else J.g(f, "d"))) and J.eq((f.get("w") if f is Dictionary else J.g(f, "w")), "res")) else ""))) + ((("<span class=\"fx cmb\">" + J.s((f.get("c") if f is Dictionary else J.g(f, "c")))) + "</span>") if J.t((f.get("c") if f is Dictionary else J.g(f, "c"))) else "")) + ((("<span class=\"thr-t\" title=\"Gathering against it: " + J.mc_join(th, ", ")) + "\">Threatened</span>") if (th is Array or th is Dictionary or (th and th == th)) else ""))
	var dots = (J.s(stPills(u)) + ((J.s(intentHTML(u)) + ("<div class=\"kn-exe\" title=\"Below 40% HP: Execute doubles your reapers' blows on it this turn.\">Execute</div>" if (not (dead is Array or dead is Dictionary or (dead and dead == dead)) and J.t(L_GameGateRules.execMark(u))) else "")) if (side is String and side == "foe") else ""))
	var K = (J.fcall(L_GameGateRules.foeKnow, [u]) if (ch is Array or ch is Dictionary or (ch and ch == ch)) else null)
	var sub = ((((("Lv " + J.s((u.get("lvl") if u is Dictionary else J.g(u, "lvl")))) + " &middot; ATK ") + J.s((u.get("atk") if u is Dictionary else J.g(u, "atk")))) + J.s(("" if (dead is Array or dead is Dictionary or (dead and dead == dead)) else L_UiLedger.masteryTag((u.get("base") if u is Dictionary else J.g(u, "base")))))) if (side is String and side == "foe") else (((("Lv " + J.s((u.get("lvl") if u is Dictionary else J.g(u, "lvl")))) + " &middot; ATK ") + J.s(L_GamePlayer.pAtk())) if (isP is Array or isP is Dictionary or (isP and isP == isP)) else ((((J.s(L_GameSkillsMarket.mName(u)) + " &middot; Lv ") + J.s((u.get("lvl") if u is Dictionary else J.g(u, "lvl")))) + " &middot; ATK ") + J.s((u.get("atk") if u is Dictionary else J.g(u, "atk"))))))
	var inner = (((((((((((((((((((((((((((J.s(fx) + ((((((((("<div class=\"charge\"><b>Charging: " + J.s((ch.get("name") if ch is Dictionary else J.g(ch, "name")))) + "</b><span class=\"charge-h\">") + J.s((ch.get("hint") if ch is Dictionary else J.g(ch, "hint")))) + "</span>") + J.s(sigHTML((K.get("sig") if K is Dictionary else J.g(K, "sig"))))) + J.s(ansHTML((K.get("ans") if K is Dictionary else J.g(K, "ans"))))) + ("<span class=\"kn-ord\">Focus breaks this</span>" if J.t(L_GameFaithStory.canCommand("striker")) else "")) + "</div>") if (ch is Array or ch is Dictionary or (ch and ch == ch)) else "")) + "<div class=\"u-head\">") + J.s((L_UiIcons.ico("Necromancer", L_GamePlayer.pRankI(), {}) if (isP is Array or isP is Dictionary or (isP and isP == isP)) else L_UiIcons.ico((((u.get("base") if u is Dictionary else J.g(u, "base")) if J.t((u.get("base") if u is Dictionary else J.g(u, "base"))) else (u.get("kind") if u is Dictionary else J.g(u, "kind"))) if J.t(((u.get("base") if u is Dictionary else J.g(u, "base")) if J.t((u.get("base") if u is Dictionary else J.g(u, "base"))) else (u.get("kind") if u is Dictionary else J.g(u, "kind")))) else (u.get("name") if u is Dictionary else J.g(u, "name"))), (u.get("rankI") if u is Dictionary else J.g(u, "rankI")), u)))) + "<div class=\"u-id\"><div class=\"u-top\">") + J.s(rk)) + "<span class=\"u-tag\">") + J.s(tag)) + "</span></div>") + "<div class=\"u-name") + (" echo" if J.t((u.get("echo") if u is Dictionary else J.g(u, "echo"))) else "")) + "\">") + J.s(((u.get("name") if u is Dictionary else J.g(u, "name")) if (side is String and side == "foe") else nick(u)))) + "</div><div class=\"u-sub num\">") + J.s(sub)) + "</div>") + J.s(dots)) + "</div></div>") + "<div class=\"bar\"><i class=\"fill hp\" style=\"width:") + J.s(L_UiIcons.pct((u.get("hp") if u is Dictionary else J.g(u, "hp")), max_))) + "%\"></i></div>") + "<div class=\"num u-hp\">") + J.s(J.m_max_v([0.0, (u.get("hp") if u is Dictionary else J.g(u, "hp"))]))) + "/") + J.s(max_)) + (((" <span class=\"sh-t\">+" + J.s((u.get("shield") if u is Dictionary else J.g(u, "shield")))) + " ward</span>") if ((isP is Array or isP is Dictionary or (isP and isP == isP)) and J.t((u.get("shield") if u is Dictionary else J.g(u, "shield")))) else "")) + "</div>") + ((((((("<div class=\"bar\"><i class=\"fill mp\" style=\"width:" + J.s(L_UiIcons.pct((u.get("mana") if u is Dictionary else J.g(u, "mana")), L_GamePlayer.pMana()))) + "%\"></i></div><div class=\"num u-hp\">Mana ") + J.s((u.get("mana") if u is Dictionary else J.g(u, "mana")))) + "/") + J.s(L_GamePlayer.pMana())) + "</div>") if (isP is Array or isP is Dictionary or (isP and isP == isP)) else ""))
	if (mini_ is Array or mini_ is Dictionary or (mini_ and mini_ == mini_)):
		var m = ((((((((((((((("<div class=\"u-head\">" + J.s(L_UiIcons.ico((((u.get("base") if u is Dictionary else J.g(u, "base")) if J.t((u.get("base") if u is Dictionary else J.g(u, "base"))) else (u.get("kind") if u is Dictionary else J.g(u, "kind"))) if J.t(((u.get("base") if u is Dictionary else J.g(u, "base")) if J.t((u.get("base") if u is Dictionary else J.g(u, "base"))) else (u.get("kind") if u is Dictionary else J.g(u, "kind")))) else (u.get("name") if u is Dictionary else J.g(u, "name"))), (u.get("rankI") if u is Dictionary else J.g(u, "rankI")), u))) + "<div class=\"u-id\"><div class=\"u-name\">") + J.s(nick(u))) + "</div><div class=\"u-sub num\">") + ((("<span class=\"down-t\">" + J.s(downTip(u))) + "</span>") if (dead is Array or dead is Dictionary or (dead and dead == dead)) else (((("Lv " + J.s((u.get("lvl") if u is Dictionary else J.g(u, "lvl")))) + " &middot; ATK ") + J.s((u.get("atk") if u is Dictionary else J.g(u, "atk")))) + (" &middot; Wall" if J.t((u.get("wall") if u is Dictionary else J.g(u, "wall"))) else "")))) + "</div>") + J.s(dots)) + "</div></div>") + "<div class=\"bar\"><i class=\"fill hp\" style=\"width:") + J.s(L_UiIcons.pct((u.get("hp") if u is Dictionary else J.g(u, "hp")), max_))) + "%\"></i></div><div class=\"num u-hp\">") + J.s(J.m_max_v([0.0, (u.get("hp") if u is Dictionary else J.g(u, "hp"))]))) + "/") + J.s(max_)) + "</div>")
		var _f5 = func(k_1 = null):
			return J.g(J.gi(L_GameKits.KITS, k_1), "name")
		return (((((((((((((((("<div class=\"unit ally mini" + (" dead" if (dead is Array or dead is Dictionary or (dead and dead == dead)) else "")) + (" elite" if J.t((u.get("elite") if u is Dictionary else J.g(u, "elite"))) else "")) + (" hit" if J.t((f.get("d") if f is Dictionary else J.g(f, "d"))) else "")) + (" threat" if (th is Array or th is Dictionary or (th and th == th)) else "")) + "\" data-u=\"") + J.s(L_GameRuns.fxKey(u))) + "\" title=\"") + J.s(L_GameSkillsMarket.mName(u))) + ", ") + J.s(J.g(J.gi(L_GameData.ROLES, (u.get("role") if u is Dictionary else J.g(u, "role"))), "label"))) + (", on the wall" if J.t((u.get("wall") if u is Dictionary else J.g(u, "wall"))) else "")) + ((", Echo: " + J.mc_join(J.mc_map(L_GameKits.echoKits(u), _f5), ", ")) if J.t(J.length_(L_GameKits.echoKits(u))) else "")) + "\">") + J.s(fx)) + J.s(m)) + "</div>")
	var cls = (((((((("unit " + J.s(side)) + (" dead" if (dead is Array or dead is Dictionary or (dead and dead == dead)) else "")) + (" sel" if (sel is Array or sel is Dictionary or (sel and sel == sel)) else "")) + (" charging" if (ch is Array or ch is Dictionary or (ch and ch == ch)) else "")) + (" elite" if J.t((u.get("elite") if u is Dictionary else J.g(u, "elite"))) else "")) + (" hit" if J.t((f.get("d") if f is Dictionary else J.g(f, "d"))) else "")) + (" threat" if (th is Array or th is Dictionary or (th and th == th)) else "")) + ((" pose-" + J.s(J.g(L_FxCues.cueOf(((u.get("move") if u is Dictionary else J.g(u, "move")) if J.t((u.get("move") if u is Dictionary else J.g(u, "move"))) else (u.get("abil") if u is Dictionary else J.g(u, "abil")))), "pose"))) if (ch is Array or ch is Dictionary or (ch and ch == ch)) else ""))
	return ((((((((((("<button class=\"" + J.s(cls)) + "\" data-a=\"target\" data-k=\"") + J.s((u.get("id") if u is Dictionary else J.g(u, "id")))) + "\" data-u=\"") + J.s((u.get("id") if u is Dictionary else J.g(u, "id")))) + "\" aria-pressed=\"") + J.s(sel)) + "\">") + J.s(inner)) + "</button>") if ((side is String and side == "foe") and not (dead is Array or dead is Dictionary or (dead and dead == dead))) else (((((("<div class=\"" + J.s(cls)) + "\" data-u=\"") + J.s(L_GameRuns.fxKey(u))) + "\">") + J.s(inner)) + "</div>"))

static func sgnBtnHTML():
	var p = L_GameBuilds.sgnPath()
	if (not (p is Array or p is Dictionary or (p and p == p)) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return ""
	return ((((((((((("<button class=\"btn sgn" + (" primary" if J.t(L_GameBuilds.canSgn()) else "")) + "\" data-a=\"sgn\" title=\"") + J.s(J.mcall(J.gi(L_GameBuilds.SGN, p), "desc", []))) + " It does not use your turn.\"") + ("" if J.t(L_GameBuilds.canSgn()) else " disabled")) + ">") + J.s(J.g(J.gi(L_GameBuilds.SGN, p), "name"))) + " ") + J.s(L_UiIcons.manaCost(L_GameData.SGN_COST))) + (" &middot; used" if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sgnU")) else "")) + "<kbd>T</kbd></button>")

static func ultHTML():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if J.lt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), L_GamePhasesTown.ULT_LV):
		return ""
	var n = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "souls")) else 0.0)
	var U = J.gi(L_GamePhasesTown.ULTS, (P_.get("ult") if P_ is Dictionary else J.g(P_, "ult")))
	var pips = ""
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, L_GameAsc.ultCost())):
			break
		pips = (J.s(pips) + (("<i class=\"soul" + (" on" if J.lt(i, n) else "")) + "\"></i>"))
		pass
	return ((((((((((("<div class=\"btns ult-row\"><span class=\"souls\" aria-label=\"" + J.s(n)) + " of ") + J.s(L_GameAsc.ultCost())) + " Souls\">Souls ") + J.s(pips)) + "</span>") + ((((((((("<button class=\"btn ult" + (" primary" if J.t(L_GamePhasesTown.canUlt()) else "")) + "\" data-a=\"act\" data-k=\"ult\" title=\"") + J.s((U.get("desc") if U is Dictionary else J.g(U, "desc")))) + "\"") + ("" if J.t(L_GamePhasesTown.canUlt()) else " disabled")) + ">") + J.s((U.get("name") if U is Dictionary else J.g(U, "name")))) + "<kbd>R</kbd></button>") if (U is Array or U is Dictionary or (U and U == U)) else "<span class=\"u-sub\">Choose an ultimate on the Skills page.</span>")) + J.s(sgnBtnHTML())) + J.s(L_UiHero.apoBtnHTML())) + J.s(maBtnsHTML())) + "</div>")

static func chargeAns():
	var _t1 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle") if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	var c = (J.mc_find(J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), J.fv(L_GameGateRules.chargeInfo)), J.builtin("Boolean")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return ((c.get("ans") if c is Dictionary else J.g(c, "ans")) if (c is Array or c is Dictionary or (c and c == c)) else [])

static func cmdHTML():
	var _f1 = func(k = null):
		var _f2 = func(m = null):
			return (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) if J.t(J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), k)) else J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), k))
		return J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f2)
	var roles = J.mc_filter(J.call_static("Object", "keys", [L_GameFaithStory.CMDS]), _f1)
	if not J.t((float(roles.size()) if roles is Array else J.length_(roles))):
		return ""
	var ans = chargeAns()
	var oh = J.fcall(L_GameGateRules.orderHints, [])
	var _f3 = func(n = null):
		return ("pulls " + J.s(n))
	var _f4 = func(n_1 = null):
		return (("+" + J.s(n_1)) + " ward")
	var OH = {"vanguard": _f3, "mender": _f4}
	var _f5 = func(k_1 = null):
		var used = (J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"), k_1) if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd")) else J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"))
		var an = (J.mc_includes(ans, k_1) if J.t((not (used is Array or used is Dictionary or (used and used == used)))) else (not (used is Array or used is Dictionary or (used and used == used))))
		return ((((((((((((((((("<button class=\"btn small" + (" answer" if (an is Array or an is Dictionary or (an and an == an)) else "")) + "\" data-a=\"cmd\" data-k=\"") + J.s(k_1)) + "\" title=\"") + J.s(J.g(J.gi(L_GameFaithStory.CMDS, k_1), "desc"))) + "\"") + (" disabled" if (used is Array or used is Dictionary or (used and used == used)) else "")) + ">") + J.s((ANS_M if (an is Array or an is Dictionary or (an and an == an)) else ""))) + J.s(J.g(J.gi(L_GameFaithStory.CMDS, k_1), "name"))) + (" &middot; given" if (used is Array or used is Dictionary or (used and used == used)) else "")) + ((("<span class=\"ord-h\">" + J.s(J.mcall(OH, J.key(k_1), [J.gi(oh, k_1)]))) + "</span>") if (J.gi(oh, k_1) != null) else "")) + J.s((ANS_S if (an is Array or an is Dictionary or (an and an == an)) else ""))) + "<kbd>") + J.s(J.gi(ORDER_KEY, k_1))) + "</kbd></button>") + J.s((guardBtn() if (k_1 is String and k_1 == "vanguard") else "")))
	return ((("<div class=\"btns cmds\"><span class=\"cmd-l\" title=\"Free, once a room\">Orders:</span>" + J.mc_join(J.mc_map(roles, _f5), "")) + J.s(L_GameExp.rallyHTML())) + "</div>")

static func guardBtn():
	var used = (J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"), "guard") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd")) else J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"))
	return ((((((("<button class=\"btn small\" data-a=\"act\" data-k=\"guard\" title=\"" + J.s((L_GameFaithStory.GUARD.get("desc") if L_GameFaithStory.GUARD is Dictionary else J.g(L_GameFaithStory.GUARD, "desc")))) + "\"") + ("" if J.t(L_GameFaithStory.canGuard()) else " disabled")) + ">") + J.s((L_GameFaithStory.GUARD.get("name") if L_GameFaithStory.GUARD is Dictionary else J.g(L_GameFaithStory.GUARD, "name")))) + (" &middot; given" if (used is Array or used is Dictionary or (used and used == used)) else "")) + "<kbd>G</kbd></button>")

static func srAnnounce():
	var el = J.call_static("document", "getElementById", ["sr-live"])
	if not (el is Array or el is Dictionary or (el and el == el)):
		return null
	var _t1 = ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))
	var L_ = (J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var last = (J.g(J.gi(L_, ((float(L_.size()) if L_ is Array else J.length_(L_)) - 1.0)), "m") if ((L_ is Array or L_ is Dictionary or (L_ and L_ == L_)) and J.t((float(L_.size()) if L_ is Array else J.length_(L_)))) else "")
	var say = (J.mc_replace(last, J.re("<[^>]+>", "g"), "") if ((last is Array or last is Dictionary or (last and last == last)) and (not J.eq(last, (L_GamePlayer.TAB.get("sr") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "sr"))))) else "")
	if (last is Array or last is Dictionary or (last and last == last)):
		if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["sr"] = last
		else: J.sk(L_GamePlayer.TAB, "sr", last)
		pass
	var _f2 = func(e = null):
		return [e, L_GameGateRules.chargeInfo(e)]
	var _f3 = func(x = null):
		return (x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0))
	var ch = (J.mc_find(J.mc_map(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f2), _f3) if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else null)
	var ck = (((J.s(J.g((ch[0] if ch is Array and ch.size() > 0 else J.gi(ch, 0.0)), "id")) + "|") + J.s(J.g((ch[1] if ch is Array and ch.size() > 1 else J.gi(ch, 1.0)), "mv"))) if (ch is Array or ch is Dictionary or (ch and ch == ch)) else "")
	if ((ck is Array or ck is Dictionary or (ck and ck == ck)) and (not J.eq(ck, (L_GamePlayer.TAB.get("srCh") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "srCh"))))):
		if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["srCh"] = ck
		else: J.sk(L_GamePlayer.TAB, "srCh", ck)
		say = ((((((((J.s(say) + " ") if (say is Array or say is Dictionary or (say and say == say)) else "") + J.s(J.g((ch[0] if ch is Array and ch.size() > 0 else J.gi(ch, 0.0)), "name"))) + ". Charging: ") + J.s(J.g((ch[1] if ch is Array and ch.size() > 1 else J.gi(ch, 1.0)), "name"))) + ". ") + J.s(J.g((ch[1] if ch is Array and ch.size() > 1 else J.gi(ch, 1.0)), "hint"))) + ".")
		pass
	if not (ck is Array or ck is Dictionary or (ck and ck == ck)):
		if L_GamePlayer.TAB is Dictionary: L_GamePlayer.TAB["srCh"] = ""
		else: J.sk(L_GamePlayer.TAB, "srCh", "")
		pass
	if (say is Array or say is Dictionary or (say and say == say)):
		if el is Dictionary: el["textContent"] = (L_UiView.trText(say) if J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr") else say)
		else: J.sk(el, "textContent", (L_UiView.trText(say) if J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr") else say))
		pass

static func rowsHTML(list = null, cls = null, card = null):
	var _f1 = func(_p0 = null):
		var k = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var l = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var _f2 = func(u = null):
			return J.eq(L_GameGateRules.rowOf(u), k)
		var L_ = J.mc_filter(list, _f2)
		return ((((((("<div class=\"brow\"><span class=\"row-l\">" + J.s(l)) + "</span><div class=\"") + J.s(cls)) + "\">") + J.mc_join(J.mc_map(L_, card), "")) + "</div></div>") if J.t((float(L_.size()) if L_ is Array else J.length_(L_))) else "")
	return J.mc_join(J.mc_map([["f", "Front"], ["b", "Back"]], _f1), "")

static func rowBtn(m = null, cls = null, txt = null):
	var f = J.eq(L_GameGateRules.rowOf(m), "f")
	return ("" if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle") else (((((((("<button class=\"" + J.s(cls)) + "\" data-a=\"mrow\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\" title=\"") + ("Move to back" if (f is Array or f is Dictionary or (f and f == f)) else "Move to front")) + "\">") + J.s(J.fcall(txt, [f]))) + "</button>"))

static func logHTML(short = null):
	var L_ = J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "log")
	var cut = (((float(L_.size()) if L_ is Array else J.length_(L_)) > 3.0) if (short is Array or short is Dictionary or (short and short == short)) else short)
	var _f1 = func(l = null):
		return (((("<li class=\"" + J.s((l.get("c") if l is Dictionary else J.g(l, "c")))) + "\">") + J.s((l.get("m") if l is Dictionary else J.g(l, "m")))) + "</li>")
	return ((((("<ol class=\"log" + (" short" if (short is Array or short is Dictionary or (short and short == short)) else "")) + "\">") + J.mc_join(J.mc_map((J.mc_slice(L_, 0.0, 3.0) if ((cut is Array or cut is Dictionary or (cut and cut == cut)) and not J.t((L_UiIcons.ui.get("logAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "logAll")))) else L_), _f1), "")) + "</ol>") + ((((("<button class=\"linkbtn log-t\" data-a=\"logall\" aria-expanded=\"" + J.s((not not J.t((L_UiIcons.ui.get("logAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "logAll")))))) + "\">") + ("Show fewer lines" if J.t((L_UiIcons.ui.get("logAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "logAll"))) else "Show the full log")) + "</button>") if (cut is Array or cut is Dictionary or (cut and cut == cut)) else ""))

static func chipHTML(u = null, side = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var isP = J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p")
	var max_ = (L_GamePlayer.pMax() if (isP is Array or isP is Dictionary or (isP and isP == isP)) else (u.get("maxHp") if u is Dictionary else J.g(u, "maxHp")))
	var dead = J.le((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)
	var foe = (side is String and side == "foe")
	var ch = (L_GameGateRules.chargeInfo(u) if ((foe is Array or foe is Dictionary or (foe and foe == foe)) and not (dead is Array or dead is Dictionary or (dead and dead == dead))) else null)
	var i = (L_GameGateRules.intentInfo(u) if (((foe is Array or foe is Dictionary or (foe and foe == foe)) and not (dead is Array or dead is Dictionary or (dead and dead == dead))) and not (ch is Array or ch is Dictionary or (ch and ch == ch))) else null)
	var sel = (J.eq((r.get("target") if r is Dictionary else J.g(r, "target")), (u.get("id") if u is Dictionary else J.g(u, "id"))) if J.t(((not (dead is Array or dead is Dictionary or (dead and dead == dead))) if (foe is Array or foe is Dictionary or (foe and foe == foe)) else foe)) else ((not (dead is Array or dead is Dictionary or (dead and dead == dead))) if (foe is Array or foe is Dictionary or (foe and foe == foe)) else foe))
	var inner = (((((((((((((("<b class=\"c-n\">" + J.s(((u.get("name") if u is Dictionary else J.g(u, "name")) if (foe is Array or foe is Dictionary or (foe and foe == foe)) else nick(u)))) + "</b><span class=\"num c-hp\">") + J.s(J.m_max_v([0.0, (u.get("hp") if u is Dictionary else J.g(u, "hp"))]))) + "/") + J.s(max_)) + ((" +" + J.s((u.get("shield") if u is Dictionary else J.g(u, "shield")))) if ((isP is Array or isP is Dictionary or (isP and isP == isP)) and J.t((u.get("shield") if u is Dictionary else J.g(u, "shield")))) else "")) + "</span>") + ((((("<span class=\"num c-mp\">Mana " + J.s((u.get("mana") if u is Dictionary else J.g(u, "mana")))) + "/") + J.s(L_GamePlayer.pMana())) + "</span>") if (isP is Array or isP is Dictionary or (isP and isP == isP)) else "")) + ((((("<svg class=\"c-i i-" + J.s((i.get("k") if i is Dictionary else J.g(i, "k")))) + "\" viewBox=\"0 0 12 12\" width=\"12\" height=\"12\" aria-hidden=\"true\"><path d=\"") + J.s(J.gi(INTENT_ICO, (i.get("k") if i is Dictionary else J.g(i, "k"))))) + "\"/></svg>") if (i is Array or i is Dictionary or (i and i == i)) else "")) + ((((("<span class=\"c-ch\"><b>" + J.s((ch.get("name") if ch is Dictionary else J.g(ch, "name")))) + "</b> <span>") + J.s((ch.get("hint") if ch is Dictionary else J.g(ch, "hint")))) + "</span></span>") if (ch is Array or ch is Dictionary or (ch and ch == ch)) else "")) + "<div class=\"sr-only\">") + J.s(stPills(u))) + J.s((intentHTML(u) if (foe is Array or foe is Dictionary or (foe and foe == foe)) else ""))) + "</div>")
	var cls = (((("unit chip " + ("foe" if (foe is Array or foe is Dictionary or (foe and foe == foe)) else "ally")) + (" dead" if (dead is Array or dead is Dictionary or (dead and dead == dead)) else "")) + (" sel" if (sel is Array or sel is Dictionary or (sel and sel == sel)) else "")) + (" charging" if (ch is Array or ch is Dictionary or (ch and ch == ch)) else ""))
	return ((((((((((("<button class=\"" + J.s(cls)) + "\" data-a=\"target\" data-k=\"") + J.s((u.get("id") if u is Dictionary else J.g(u, "id")))) + "\" data-u=\"") + J.s((u.get("id") if u is Dictionary else J.g(u, "id")))) + "\" aria-pressed=\"") + J.s(sel)) + "\">") + J.s(inner)) + "</button>") if ((foe is Array or foe is Dictionary or (foe and foe == foe)) and not (dead is Array or dead is Dictionary or (dead and dead == dead))) else (((((("<div class=\"" + J.s(cls)) + "\" data-u=\"") + J.s(L_GameRuns.fxKey(u))) + "\">") + J.s(inner)) + "</div>"))

static func stripHTML(lab = null, list = null, side = null):
	var _f1 = func(u = null):
		return J.eq(L_GameGateRules.rowOf(u), "f")
	var _f2 = func(u_1 = null):
		return (not J.eq(L_GameGateRules.rowOf(u_1), "f"))
	var L_ = J.mc_concat(J.mc_filter(list, _f1), J.mc_filter(list, _f2))
	var _f3 = func(u_2 = null):
		return chipHTML(u_2, side)
	return (((((("<div class=\"strip\" role=\"group\" aria-label=\"" + ("Foes" if (side is String and side == "foe") else "Your side")) + "\"><span class=\"strip-l\">") + J.s(lab)) + "</span>") + J.mc_join(J.mc_map(L_, _f3), "")) + "</div>")

static func grpHTML(t = null, h = null):
	return ((((("<div class=\"cgrp\"><p class=\"rub\">" + J.s(t)) + "</p>") + J.s(h)) + "</div>") if (h is Array or h is Dictionary or (h and h == h)) else "")

static func stageTap(k = null):
	var _f1 = func(e = null):
		return (J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0) if J.t(J.eq((e.get("id") if e is Dictionary else J.g(e, "id")), k)) else J.eq((e.get("id") if e is Dictionary else J.g(e, "id")), k))
	if (((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) or not J.mc_some(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), _f1)):
		return false
	if ((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")) != null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		pass
	J.mcall(L_UiInput.ACTIONS, "target", [k])
	L_UiInput.settled()
	return true

static func stageRaise(k = null):
	var _f1 = func(x = null):
		return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), k)
	var _t2 = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"))
	var c = (J.mc_find(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "corpses"), _f1) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	if (not (c is Array or c is Dictionary or (c and c == c)) or J.t((c.get("tried") if c is Dictionary else J.g(c, "tried")))):
		return false
	if ((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")) != null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
		else: J.sk(L_UiIcons.ui, "confirm", null)
		pass
	J.fcall(((L_UiInput.ACTIONS.get("raiseres") if L_UiInput.ACTIONS is Dictionary else J.g(L_UiInput.ACTIONS, "raiseres")) if (J.ge(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()) and J.t(L_GamePhasesTown.reserveRoom())) else (L_UiInput.ACTIONS.get("raise") if L_UiInput.ACTIONS is Dictionary else J.g(L_UiInput.ACTIONS, "raise"))), [k])
	L_UiInput.settled()
	return true

static func battleHTML():
	L_GameRuns.currentTarget()
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var D_ = J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di")))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var boss = L_GameRift.roomBoss(r, (r.get("room") if r is Dictionary else J.g(r, "room")))
	var ans = chargeAns()
	var st = L_Fx.stageOn()
	var _f1 = func(t = null):
		return ((" &middot; " + J.s(t)) if (t is Array or t is Dictionary or (t and t == t)) else "")
	var foeH = ((("Foes" + ((" &middot; " + J.s(L_UiPanels.armorTag(L_GameData.foeArmor()))) if J.t(L_GameData.foeArmor()) else "")) + J.s(J.fcall(_f1, [L_UiPanels.resTag(L_GameData.placeRes(), (L_GameData.SIEGE_HITS if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else (L_GameData.TOWER_HITS if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else J.gi(L_GameData.GATE_HITS, (r.get("di") if r is Dictionary else J.g(r, "di"))))))]))) + J.s(L_GameFights.fgRankTag(r)))
	var sideH = ((("Your side" + (((" &middot; <span class=\"ok\">Frenzy " + J.s((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")))) + "</span>") if J.gt((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")), 0.0) else "")) + (((" &middot; <span class=\"bad\">Silenced " + J.s((r.get("silence") if r is Dictionary else J.g(r, "silence")))) + "</span>") if J.gt((r.get("silence") if r is Dictionary else J.g(r, "silence")), 0.0) else "")) + (((" &middot; <span class=\"ok\">Taunting " + J.s((r.get("taunt") if r is Dictionary else J.g(r, "taunt")))) + "</span>") if J.gt((r.get("taunt") if r is Dictionary else J.g(r, "taunt")), 0.0) else ""))
	var mini_ = ((((((((((((("<div class=\"mini-hp\" aria-hidden=\"true\"><div><span>HP " + J.s(J.m_max_v([0.0, (P_.get("hp") if P_ is Dictionary else J.g(P_, "hp"))]))) + "/") + J.s(L_GamePlayer.pMax())) + ((" +" + J.s((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")))) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else "")) + "</span><div class=\"bar\"><i class=\"fill hp\" style=\"width:") + J.s(L_UiIcons.pct((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()))) + "%\"></i></div></div><div><span>Mana ") + J.s((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")))) + "/") + J.s(L_GamePlayer.pMana())) + "</span><div class=\"bar\"><i class=\"fill mp\" style=\"width:") + J.s(L_UiIcons.pct((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()))) + "%\"></i></div></div></div>")
	var _f2 = func(m = null):
		return (J.gi(L_GameGateRules.MODS, m) if (m is Array or m is Dictionary or (m and m == m)) else m)
	var _f3 = func(m_1 = null):
		return (((((("<span class=\"bad\" title=\"Cursed: " + J.s(J.g(J.gi(L_GameGateRules.MODS, m_1), "name"))) + ". ") + J.s(J.g(J.gi(L_GameGateRules.MODS, m_1), "desc"))) + "\"><i aria-hidden=\"true\">&#9760;</i> ") + J.s(J.g(J.gi(L_GameGateRules.MODS, m_1), "name"))) + "</span>")
	var _f4 = func(e = null):
		return unitCard(e, "foe")
	var _f5 = func(u = null):
		return (unitCard(u, "ally") if J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p") else unitCard(u, "ally", true))
	var _f6 = func(s = null, i = null):
		var cd = L_GameSkillsMarket.skCd((s.get("id") if s is Dictionary else J.g(s, "id")))
		var _f7 = func(m_2 = null):
			return (J.lt((m_2.get("hp") if m_2 is Dictionary else J.g(m_2, "hp")), (m_2.get("maxHp") if m_2 is Dictionary else J.g(m_2, "maxHp"))) if J.t(J.gt((m_2.get("hp") if m_2 is Dictionary else J.g(m_2, "hp")), 0.0)) else J.gt((m_2.get("hp") if m_2 is Dictionary else J.g(m_2, "hp")), 0.0))
		var why = ("Silenced by the Hymn" if J.gt((r.get("silence") if r is Dictionary else J.g(r, "silence")), 0.0) else (((("Ready in " + J.s(cd)) + " turn") + ("s" if J.gt(cd, 1.0) else "")) if J.gt(cd, 0.0) else ("Needs a body that fell this room" if (J.eq((s.get("id") if s is Dictionary else J.g(s, "id")), "blast") and not J.t(L_GameSkillsMarket.freeCorpse())) else ("No wounded minions" if (J.eq((s.get("id") if s is Dictionary else J.g(s, "id")), "mend") and not J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f7)) else ("Not enough mana" if J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), (s.get("cost") if s is Dictionary else J.g(s, "cost"))) else J.mcall(s, "desc", [L_GameData.sk((s.get("id") if s is Dictionary else J.g(s, "id")))]))))))
		var _t8 = J.mc_includes(ans, (s.get("id") if s is Dictionary else J.g(s, "id")))
		var an = (L_GameSkillsMarket.canUse((s.get("id") if s is Dictionary else J.g(s, "id"))) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
		return (((((((((((((((("<button class=\"btn" + (" answer" if (an is Array or an is Dictionary or (an and an == an)) else "")) + "\" data-a=\"act\" data-k=\"sk:") + J.s((s.get("id") if s is Dictionary else J.g(s, "id")))) + "\" title=\"") + J.s(why)) + "\"") + ("" if J.t(L_GameSkillsMarket.canUse((s.get("id") if s is Dictionary else J.g(s, "id")))) else " disabled")) + ">") + J.s((ANS_M if (an is Array or an is Dictionary or (an and an == an)) else ""))) + J.s((s.get("name") if s is Dictionary else J.g(s, "name")))) + " ") + J.s(L_UiIcons.manaCost(L_GameFaithStory.skCost(s)))) + (((" &middot; " + J.s(cd)) + "t") if J.gt(cd, 0.0) else "")) + J.s((ANS_S if (an is Array or an is Dictionary or (an and an == an)) else ""))) + ((("<kbd>" + J.s(J.add(i, 4.0))) + "</kbd>") if J.lt(i, 6.0) else "")) + "</button>")
	var _f9 = func(k = null):
		return J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k)
	var _f10 = func(k_1 = null):
		var _t12 = J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_1)
		if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)):
			var _t13 = (not J.t(L_GameProgression.pactOn("dry")))
			_t12 = (_t13 if _t13 else J.gi(L_GameBrew.DRAUGHTS, k_1))
		return _t12
	var _f14 = func(k_2 = null):
		var p = L_GameBrew.drinkDef(k_2)
		var _f16 = func(u_1 = null):
			return J.gt((u_1.get("hp") if u_1 is Dictionary else J.g(u_1, "hp")), 0.0)
		var _f17 = func(u_2 = null):
			return J.ge((u_2.get("hp") if u_2 is Dictionary else J.g(u_2, "hp")), (L_GamePlayer.pMax() if J.eq((u_2.get("id") if u_2 is Dictionary else J.g(u_2, "id")), "p") else (u_2.get("maxHp") if u_2 is Dictionary else J.g(u_2, "maxHp"))))
		var _t18 = null
		if (k_2 is String and k_2 == "hp"):
			_t18 = (J.ge((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()) and (not J.t((P_.get("dots") if P_ is Dictionary else J.g(P_, "dots")))))
		else:
			var _f19 = func(u_3 = null):
				return J.gt((u_3.get("hp") if u_3 is Dictionary else J.g(u_3, "hp")), 0.0)
			var _f20 = func(u_4 = null):
				return J.ge((u_4.get("hp") if u_4 is Dictionary else J.g(u_4, "hp")), (L_GamePlayer.pMax() if J.eq((u_4.get("id") if u_4 is Dictionary else J.g(u_4, "id")), "p") else (u_4.get("maxHp") if u_4 is Dictionary else J.g(u_4, "maxHp"))))
			_t18 = (J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana()) if (k_2 is String and k_2 == "mp") else (J.mc_every(J.mc_filter(L_GameRuns.allies(), _f19), _f20) if (k_2 is String and k_2 == "blood") else false))
		var full = _t18
		return (((((((((("<button class=\"btn potion\" data-a=\"act\" data-k=\"pot:" + J.s(k_2)) + "\"") + (" disabled title=\"Already full\"" if (full is Array or full is Dictionary or (full and full == full)) else ((" title=\"" + J.s((p.get("desc") if p is Dictionary else J.g(p, "desc")))) + "\""))) + ">") + J.s((p.get("name") if p is Dictionary else J.g(p, "name")))) + " &times;") + J.s(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), k_2))) + "<kbd>") + J.s((p.get("key") if p is Dictionary else J.g(p, "key")))) + "</kbd></button>")
	return ((((((((((((((((((((((((((((((((((((((((((((("<section class=\"win" + (" staged" if (st is Array or st is Dictionary or (st and st == st)) else "")) + "\" aria-labelledby=\"h-battle\">") + J.s(mini_)) + "<h2 class=\"win-h\" id=\"h-battle\">") + ((((("Hell Tower &middot; Floor " + J.s((r.get("tw") if r is Dictionary else J.g(r, "tw")))) + (" &middot; Warden" if J.eq(J.mod((r.get("tw") if r is Dictionary else J.g(r, "tw")), 10.0), 0.0) else "")) + " &middot; Turn ") + J.s((r.get("turn") if r is Dictionary else J.g(r, "turn")))) if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else (((((("Siege &middot; Wave " + J.s(J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0))) + "/") + J.s((r.get("rooms") if r is Dictionary else J.g(r, "rooms")))) + " &middot; Turn ") + J.s((r.get("turn") if r is Dictionary else J.g(r, "turn")))) if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else (((((("Trial &middot; Room " + J.s(J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0))) + "/") + J.s((r.get("rooms") if r is Dictionary else J.g(r, "rooms")))) + " &middot; Turn ") + J.s(J.add(((r.get("tt") if r is Dictionary else J.g(r, "tt")) if J.t((r.get("tt") if r is Dictionary else J.g(r, "tt"))) else 0.0), 1.0))) if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) else ((((((("Weekly dive &middot; Depth " + J.s((r.get("rift") if r is Dictionary else J.g(r, "rift")))) + (" &middot; Guardian" if (boss is Array or boss is Dictionary or (boss and boss == boss)) else "")) + " &middot; ") + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) + " &middot; Turn ") + J.s((r.get("turn") if r is Dictionary else J.g(r, "turn")))) if J.t((r.get("wk") if r is Dictionary else J.g(r, "wk"))) else ((((((((((("The Rift &middot; Depth " + J.s((r.get("rift") if r is Dictionary else J.g(r, "rift")))) + " &middot; ") if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else "") + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) + " &middot; Room ") + J.s(J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0))) + "/") + J.s((r.get("rooms") if r is Dictionary else J.g(r, "rooms")))) + (" &middot; Boss" if (boss is Array or boss is Dictionary or (boss and boss == boss)) else "")) + " &middot; Turn ") + J.s((r.get("turn") if r is Dictionary else J.g(r, "turn"))))))))) + "</h2>") + ((((("<div class=\"facts run-mods\">" + J.mc_join(J.mc_map(J.mc_filter([(r.get("mod") if r is Dictionary else J.g(r, "mod")), (r.get("mod2") if r is Dictionary else J.g(r, "mod2"))], _f2), _f3), "")) + (((((("<span class=\"bad\" title=\"Difficulty: " + J.s(J.g(J.gi(L_GameGateRules.HEAT, (r.get("heat") if r is Dictionary else J.g(r, "heat"))), "name"))) + (", and the curse feeds on it" if J.t((r.get("mod") if r is Dictionary else J.g(r, "mod"))) else "")) + ".\">") + J.s(J.g(J.gi(L_GameGateRules.HEAT, (r.get("heat") if r is Dictionary else J.g(r, "heat"))), "name"))) + "</span>") if J.t((r.get("heat") if r is Dictionary else J.g(r, "heat"))) else "")) + ("<span class=\"ok\" title=\"Blood-blessed: you and your army hit 15% harder in this gate.\">Blood-blessed +15%</span>" if J.t((r.get("bless") if r is Dictionary else J.g(r, "bless"))) else "")) + "</div>") if (((J.t((r.get("mod") if r is Dictionary else J.g(r, "mod"))) or J.t((r.get("mod2") if r is Dictionary else J.g(r, "mod2")))) or J.t((r.get("heat") if r is Dictionary else J.g(r, "heat")))) or J.t((r.get("bless") if r is Dictionary else J.g(r, "bless")))) else "")) + "<div class=\"bat\"><div class=\"bat-main\">") + ((((("<div class=\"stage" + J.s(L_GameCuts.cutWxCls())) + "\" aria-hidden=\"true\" style=\"height:") + J.s(((L_Fx.FXS.get("h") if L_Fx.FXS is Dictionary else J.g(L_Fx.FXS, "h")) if J.t((L_Fx.FXS.get("h") if L_Fx.FXS is Dictionary else J.g(L_Fx.FXS, "h"))) else 300.0))) + "px\"></div>") if (st is Array or st is Dictionary or (st and st == st)) else "")) + J.s((stripHTML(foeH, (r.get("enemies") if r is Dictionary else J.g(r, "enemies")), "foe") if (st is Array or st is Dictionary or (st and st == st)) else ((("<p class=\"group-h\">" + J.s(foeH)) + "</p>") + J.s(rowsHTML((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), "row", _f4)))))) + J.s(L_UiPanels.armyBannerHTML())) + J.s((stripHTML(sideH, J.mc_concat([(L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))], (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), "ally") if (st is Array or st is Dictionary or (st and st == st)) else ((("<p class=\"group-h\">" + J.s(sideH)) + "</p>") + J.s(rowsHTML(J.mc_concat([(L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))], (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))), "row minis side", _f5)))))) + "</div><div class=\"bat-cmd\">") + "<div class=\"actbar\">") + J.s(partyStrip())) + "<div class=\"cgrp\"><p class=\"rub\">Actions</p><div class=\"btns acts-main\"><button class=\"btn primary\" data-a=\"act\" data-k=\"strike\">Strike +3 mana<kbd>1</kbd></button>") + "<button class=\"btn\" data-a=\"act\" data-k=\"siphon\"") + (" disabled" if J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GameFaithStory.siphonCost()) else "")) + ">Soul Siphon ") + J.s(L_UiIcons.manaCost(L_GameFaithStory.siphonCost()))) + "<kbd>2</kbd></button>") + "<button class=\"btn") + (" answer" if (J.mc_includes(ans, "ward") and J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 6.0)) else "")) + "\" data-a=\"act\" data-k=\"ward\"") + (" disabled" if J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 6.0) else "")) + ">") + J.s((ANS_M if (J.mc_includes(ans, "ward") and J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 6.0)) else ""))) + "Bone Ward ") + J.s(L_UiIcons.manaCost(6.0))) + J.s((ANS_S if (J.mc_includes(ans, "ward") and J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), 6.0)) else ""))) + "<kbd>3</kbd></button>") + "<button class=\"btn warn\" data-a=\"flee\"") + (" title=\"Fleeing a siege counts as a defeat\"" if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else "")) + ">") + ("Abandon the walls" if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else "Flee")) + "</button></div>") + J.s(ultHTML())) + J.s(lanternHTML())) + "</div>") + J.s(grpHTML("Skills", ((("<div class=\"btns\">" + J.mc_join(J.mc_map(L_GameSkillsMarket.activeSkills(), _f6), "")) + "</div>") if J.t(J.length_(L_GameSkillsMarket.activeSkills())) else "")))) + J.s(grpHTML("Orders", cmdHTML()))) + J.s(grpHTML("Potions", ((("<div class=\"btns\">" + J.mc_join(J.mc_map(J.mc_filter(L_GameBrew.DRINK_IDS, _f10), _f14), "")) + "</div>") if J.mc_some(L_GameBrew.DRINK_IDS, _f9) else "")))) + "</div>") + J.s(logHTML((st if (st is Array or st is Dictionary or (st and st == st)) else L_UiView.phoneW())))) + "</div></div></section>")

static func slotsHTML():
	var n = L_GamePlayer.slots()
	var u = L_GameSkillsMarket.armyUsed()
	var s = (((("<span class=\"slots\" aria-label=\"" + J.s(u)) + " of ") + J.s(n)) + " slots used\">")
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, n)):
			break
		s = (J.s(s) + (("<i class=\"slot" + (" on" if J.lt(i, u) else "")) + "\"></i>"))
		pass
	return (J.s(s) + "</span>")

static func minionDetail(m = null):
	var stage = ((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0)
	var next = L_GameSkillsMarket.evoNext(m)
	var g = L_GamePlayer.gearBonus(m)
	var base = L_GameData.minionBase(m)
	var _t2 = null
	if J.eq(stage, L_GameSkillsMarket.STAGE_MAX):
		_t2 = "Eternal, the last form"
	else:
		var _t3 = J.mc_trim(J.gi(L_GameSkillsMarket.STAGES, stage))
		_t2 = ((_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else "Base form") + ((((((("; next at Lv " + J.s(next)) + " (") + J.mc_trim(J.gi(L_GameSkillsMarket.STAGES, J.add(stage, 1.0)))) + ": ") + J.s(L_GameSkillsMarket.fxText(J.gi(L_GameSkillsMarket.STAGE_FX, J.add(stage, 1.0))))) + ")") if (next != null) else ""))
	var _f4 = func(n = null, i = null):
		return ((J.mc_trim(n) + " ") + J.s(L_GameSkillsMarket.fxText(J.gi(L_GameSkillsMarket.STAGE_FX, J.add(i, 1.0)))))
	var rows = J.concat_all([[["Kind", ((("Hell Tower " if J.t((m.get("tw") if m is Dictionary else J.g(m, "tw"))) else "") + J.s(L_GameSkillsMarket.mName(m))) + (", a raised boss" if J.t((m.get("boss") if m is Dictionary else J.g(m, "boss"))) else (", a raised elite" if J.t((m.get("elite") if m is Dictionary else J.g(m, "elite"))) else "")))], ["Role", ((J.s(J.g(J.gi(L_GameData.ROLES, (m.get("role") if m is Dictionary else J.g(m, "role"))), "label")) + ": ") + J.s(J.g(J.gi(L_GameData.ROLES, (m.get("role") if m is Dictionary else J.g(m, "role"))), "text")))], ["Evolution", _t2], ["Base stats", ((((("HP " + J.s((base.get("hp") if base is Dictionary else J.g(base, "hp")))) + ", ATK ") + J.s((base.get("atk") if base is Dictionary else J.g(base, "atk")))) + " at Lv ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl"))))]], J.to_array(([["Evolution buffs", J.mc_join(J.mc_map(J.mc_slice(L_GameSkillsMarket.STAGES, 1.0, J.add(stage, 1.0)), _f4), "; ")]] if (stage is Array or stage is Dictionary or (stage and stage == stage)) else [])), [["Raised at", ("Lv " + J.s((m.get("lvl0") if m is Dictionary else J.g(m, "lvl0"))))], ["Fusions", ((J.s(((m.get("fused") if m is Dictionary else J.g(m, "fused")) if J.t((m.get("fused") if m is Dictionary else J.g(m, "fused"))) else 0.0)) + " of ") + J.s(L_GamePhasesTown.FUSE_MAX))], ["Power", (((("ATK " + J.s((m.get("atk") if m is Dictionary else J.g(m, "atk")))) + ", HP ") + J.s((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))) + (((((" (gear +" + J.s((g.get("atk") if g is Dictionary else J.g(g, "atk")))) + " ATK, +") + J.s((g.get("hp") if g is Dictionary else J.g(g, "hp")))) + " HP)") if (J.t((m.get("armed") if m is Dictionary else J.g(m, "armed"))) and (J.t((g.get("atk") if g is Dictionary else J.g(g, "atk"))) or J.t((g.get("hp") if g is Dictionary else J.g(g, "hp"))))) else ""))]]])
	var _f5 = func(r = null):
		return (((("<div><b>" + J.s((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)))) + "</b><span>") + J.s((r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0)))) + "</span></div>")
	var _f6 = func(t = null):
		return (((("<div><b>" + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name"))) + "</b><span>") + J.s(L_UiPanels.traitTip(m, t))) + "</span></div>")
	return ((("<div class=\"m-det\">" + J.mc_join(J.mc_map(rows, _f5), "")) + J.mc_join(J.mc_map(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else []), _f6), "")) + "</div>")

static func moveActs(m = null, where = null, row = null):
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(L_GamePhasesTown.reserveOpen())):
		return ""
	var _f1 = func(a = null, k = null, t = null, lab = null, dis = null, why = null):
		return (((((((((((("<button class=\"btn small\" data-a=\"" + J.s(a)) + "\" data-k=\"") + J.s(k)) + "\" aria-label=\"") + J.s(lab)) + ": ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "\"") + (((" disabled title=\"" + J.s(why)) + "\"") if (dis is Array or dis is Dictionary or (dis and dis == dis)) else ((" title=\"" + J.s(lab)) + "\""))) + ">") + J.s(t)) + "</button>")
	var b = _f1
	if (where is String and where == "res"):
		return J.add(J.fcall(b, ["toarmy", (m.get("uid") if m is Dictionary else J.g(m, "uid")), ("Army" if (row is Array or row is Dictionary or (row and row == row)) else "To army"), "To army", (not J.t(L_GamePhasesTown.armyRoom())), "Your army is full"]), J.fcall(b, ["swapo", (m.get("uid") if m is Dictionary else J.g(m, "uid")), ("Swap" if (row is Array or row is Dictionary or (row and row == row)) else "Swap&hellip;"), "Swap with an army minion", (not J.t(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))))), "Your army is empty"]))
	return J.fcall(b, ["tores", (m.get("uid") if m is Dictionary else J.g(m, "uid")), ("Reserve" if (row is Array or row is Dictionary or (row and row == row)) else "To reserve"), "To reserve", (not J.t(L_GamePhasesTown.reserveRoom())), "The Reserve is full"])

static func swapPick(m = null):
	var _f1 = func(a = null):
		return (((((((((((("<button class=\"btn small\" data-a=\"swap\" data-k=\"" + J.s((a.get("uid") if a is Dictionary else J.g(a, "uid")))) + "|") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\" aria-label=\"Swap ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " with ") + J.s((a.get("nick") if a is Dictionary else J.g(a, "nick")))) + "\">") + J.s((a.get("nick") if a is Dictionary else J.g(a, "nick")))) + " &middot; Lv ") + J.s((a.get("lvl") if a is Dictionary else J.g(a, "lvl")))) + "</button>")
	return (((((("<div class=\"swap-pick\"><span class=\"u-tag\">Swap " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " with</span><div class=\"chips\">") + J.mc_join(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), "")) + "<button class=\"btn small\" data-a=\"swapo\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\">Cancel</button></div></div>")

static func minionCard(m = null, canRelease = null, where = null):
	var nx = L_GameData.mneed((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))
	var capped = J.ge((m.get("lvl") if m is Dictionary else J.g(m, "lvl")), J.add(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 2.0))
	var conf = J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), (m.get("uid") if m is Dictionary else J.g(m, "uid")))
	var _f1 = func(t = null):
		return (((((("<button class=\"linkbtn\" data-a=\"mtab\" data-k=\"" + J.s(t)) + "\" aria-pressed=\"") + J.s(J.eq((L_UiIcons.ui.get("mtab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mtab")), t))) + "\">") + ("Story" if (t is String and t == "story") else "Shaping")) + "</button>")
	var _f2 = func(f = null):
		return ("Move to back" if (f is Array or f is Dictionary or (f and f == f)) else "Move to front")
	return ((((((((((((((((((((((((((((((((((((((((((((((((((((("<div class=\"minion\"><div><div class=\"u-head\">" + J.s(L_UiIcons.ico(((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name"))), (m.get("rankI") if m is Dictionary else J.g(m, "rankI")), m))) + "<div class=\"u-id\"><div class=\"u-top\"><span class=\"rk r") + J.s((m.get("rankI") if m is Dictionary else J.g(m, "rankI")))) + "\">") + J.s(J.gi(L_GameData.RANKS, (m.get("rankI") if m is Dictionary else J.g(m, "rankI"))))) + "</span><span class=\"u-tag\">") + J.s(J.g(J.gi(L_GameData.ROLES, (m.get("role") if m is Dictionary else J.g(m, "role"))), "label"))) + (" &middot; Armed" if J.t((m.get("armed") if m is Dictionary else J.g(m, "armed"))) else "")) + (" &middot; Boss" if J.t((m.get("boss") if m is Dictionary else J.g(m, "boss"))) else "")) + (" &middot; Elite" if J.t((m.get("elite") if m is Dictionary else J.g(m, "elite"))) else "")) + " &middot; ") + ("Front row" if J.eq(L_GameGateRules.rowOf(m), "f") else "Back row")) + (" &middot; On the wall" if J.t((m.get("wall") if m is Dictionary else J.g(m, "wall"))) else "")) + "</span></div>") + ((((((((("<div class=\"rn-row\"><input id=\"rn\" class=\"rn-in\" maxlength=\"" + J.s(L_GamePhasesTown.NICK_MAX)) + "\" value=\"") + J.s(L_GamePhasesTown.cleanNick(((m.get("nick") if m is Dictionary else J.g(m, "nick")) if ((L_UiIcons.ui.get("rn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rn")) == null) else (L_UiIcons.ui.get("rn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rn")))))) + "\" aria-label=\"New name for ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "\"><button class=\"btn small primary\" data-a=\"rename\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\">Save</button><button class=\"btn small\" data-a=\"renamex\">Cancel</button></div>") if (J.eq((L_UiIcons.ui.get("rename") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rename")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) and (canRelease is Array or canRelease is Dictionary or (canRelease and canRelease == canRelease))) else (((((("<div class=\"u-name\" style=\"" + ("color:var(--gold)" if J.t((m.get("elite") if m is Dictionary else J.g(m, "elite"))) else "")) + "\">") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " <span class=\"dim\" style=\"font-size:15px\">") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m)))) + "</span></div>"))) + J.s(L_UiPanels.traitChips(m))) + J.s(armyLineHTML(m, canRelease))) + "<div class=\"m-links\"><button class=\"linkbtn\" data-a=\"mdet\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\" aria-expanded=\"") + J.s(J.eq((L_UiIcons.ui.get("mdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mdet")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))))) + "\">") + ("Hide details" if J.eq((L_UiIcons.ui.get("mdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mdet")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) else "Details")) + "</button>") + (J.mc_join(J.mc_map(["story", "shape"], _f1), "") if J.eq((L_UiIcons.ui.get("mdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mdet")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) else "")) + J.s(rowBtn(m, "linkbtn", _f2))) + ((("<button class=\"linkbtn\" data-a=\"renameo\" data-k=\"" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\">Rename</button>") if (((canRelease is Array or canRelease is Dictionary or (canRelease and canRelease == canRelease)) and (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))) and (not J.eq((L_UiIcons.ui.get("rename") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "rename")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))))) else "")) + "</div>") + J.s(((L_GameStory.stStoryHTML(m) if J.eq((L_UiIcons.ui.get("mtab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mtab")), "story") else (L_GameStory.stShapeHTML(m) if J.eq((L_UiIcons.ui.get("mtab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mtab")), "shape") else minionDetail(m))) if J.eq((L_UiIcons.ui.get("mdet") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "mdet")), (m.get("uid") if m is Dictionary else J.g(m, "uid"))) else ""))) + "</div></div>") + "<div class=\"bars\"><div class=\"meter\"><div class=\"m-top\"><span>") + J.s(L_UiIcons.sgl("hp", "HP"))) + "</span><span class=\"num\">") + J.s((m.get("hp") if m is Dictionary else J.g(m, "hp")))) + "/") + J.s((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))) + "</span></div><div class=\"bar\"><i class=\"fill hp\" style=\"width:") + J.s(L_UiIcons.pct((m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))))) + "%\"></i></div></div>") + "<div class=\"meter\"><div class=\"m-top\"><span>Lv ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + " &middot; ") + J.s(L_UiIcons.sgl("atk", "ATK"))) + J.s((m.get("atk") if m is Dictionary else J.g(m, "atk")))) + "</span><span class=\"num\">") + ("cap" if (capped is Array or capped is Dictionary or (capped and capped == capped)) else ((J.s((m.get("xp") if m is Dictionary else J.g(m, "xp"))) + "/") + J.s(nx)))) + "</span></div><div class=\"bar\"><i class=\"fill xp\" style=\"width:") + J.s((100.0 if (capped is Array or capped is Dictionary or (capped and capped == capped)) else L_UiIcons.pct((m.get("xp") if m is Dictionary else J.g(m, "xp")), nx)))) + "%\"></i></div></div></div></div>") + ((((((("<div class=\"m-acts\">" + J.s(moveActs(m, where))) + "<button class=\"btn small warn\" data-a=\"release\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\">") + ("Confirm release" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "Release")) + "</button></div>") if (canRelease is Array or canRelease is Dictionary or (canRelease and canRelease == canRelease)) else "<span></span>")) + J.s((swapPick(m) if (((where is String and where == "res") and J.eq((L_UiIcons.ui.get("swap") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "swap")), (m.get("uid") if m is Dictionary else J.g(m, "uid")))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else ""))) + J.s((gearRowHTML(m, canRelease) if J.t((m.get("armed") if m is Dictionary else J.g(m, "armed"))) else ""))) + "</div>")

static func partyStrip():
	if not J.t(J.length_((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))):
		return ""
	var _f1 = func(m = null):
		var lab = ((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + ": ") + J.s((((J.s((m.get("hp") if m is Dictionary else J.g(m, "hp"))) + "/") + J.s((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))) if J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) else downTip(m))))
		return (((((((("<i class=\"pt" + (" down" if J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) else (" low" if J.lt((m.get("hp") if m is Dictionary else J.g(m, "hp")), (J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.3)) else ""))) + "\" role=\"img\" title=\"") + J.s(lab)) + "\" aria-label=\"") + J.s(lab)) + "\"><b style=\"width:") + J.s(L_UiIcons.pct(J.m_max_v([0.0, (m.get("hp") if m is Dictionary else J.g(m, "hp"))]), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))))) + "%\"></b></i>")
	return (("<div class=\"pstrip\" role=\"group\" aria-label=\"Army health\">" + J.mc_join(J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), "")) + "</div>")

static func minionRow(m = null, canRelease = null, where = null):
	var low = (J.lt((m.get("hp") if m is Dictionary else J.g(m, "hp")), (J.n((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))) * 0.3)) if J.t(J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)) else J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0))
	var _f1 = func(t = null):
		return J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name")
	var tags = J.mc_map(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else []), _f1)
	var next = L_GameSkillsMarket.evoNext(m)
	var cmd_ = L_GameSkillsMarket.isCommander(m)
	if (next != null):
		J.mc_push(tags, ("Evolves at Lv " + J.s(next)))
		pass
	else:
		if J.eq(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), L_GameSkillsMarket.STAGE_MAX):
			J.mc_push(tags, "Eternal")
			pass
	if J.t((m.get("armed") if m is Dictionary else J.g(m, "armed"))):
		J.mc_push(tags, "Gear-bearer")
		pass
	if J.t((m.get("wall") if m is Dictionary else J.g(m, "wall"))):
		J.mc_push(tags, "On the wall")
		pass
	J.mcall(tags, "push", J.concat_all([J.to_array(L_UiArmy.bondTags(m))]))
	var tip = (((((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + ", ") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m)))) + " &middot; ") + J.s(J.g(J.gi(L_GameData.ROLES, (m.get("role") if m is Dictionary else J.g(m, "role"))), "label"))) + ((" &middot; " + J.mc_join(tags, ", ")) if J.t((float(tags.size()) if tags is Array else J.length_(tags))) else ""))
	var conf = J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), (m.get("uid") if m is Dictionary else J.g(m, "uid")))
	var _f2 = func(f = null):
		return ("Front" if (f is Array or f is Dictionary or (f and f == f)) else "Back")
	return ((((((((((((((((((((((((((((((((((((((((((((("<div class=\"mrow\">" + J.s(L_UiIcons.ico(((m.get("kind") if m is Dictionary else J.g(m, "kind")) if J.t((m.get("kind") if m is Dictionary else J.g(m, "kind"))) else (m.get("name") if m is Dictionary else J.g(m, "name"))), (m.get("rankI") if m is Dictionary else J.g(m, "rankI")), m))) + "<span class=\"rk r") + J.s((m.get("rankI") if m is Dictionary else J.g(m, "rankI")))) + "\">") + J.s(J.gi(L_GameData.RANKS, (m.get("rankI") if m is Dictionary else J.g(m, "rankI"))))) + "</span>") + "<span class=\"mr-name\" title=\"") + J.s(tip)) + "\"><b style=\"") + ("color:var(--gold)" if J.t((m.get("elite") if m is Dictionary else J.g(m, "elite"))) else "")) + "\">") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "</b>") + (" <span class=\"mr-mk\" title=\"Commander: can lead raids\">Cmdr</span>" if (cmd_ is Array or cmd_ is Dictionary or (cmd_ and cmd_ == cmd_)) else "")) + (" <span class=\"mr-mk\" title=\"On the wall: back to the Reserve after the siege\">Wall</span>" if J.t((m.get("wall") if m is Dictionary else J.g(m, "wall"))) else "")) + " <span class=\"dim\">") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName(m)))) + "</span></span>") + "<span class=\"u-tag mr-role\">") + J.s(J.g(J.gi(L_GameData.ROLES, (m.get("role") if m is Dictionary else J.g(m, "role"))), "label"))) + (" &middot; Armed" if J.t((m.get("armed") if m is Dictionary else J.g(m, "armed"))) else "")) + "</span><span class=\"num mr-st\">Lv ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + " &middot; ") + J.s(L_UiIcons.sgl("atk", "ATK"))) + J.s((m.get("atk") if m is Dictionary else J.g(m, "atk")))) + "</span>") + "<span class=\"mr-hp") + (" low" if (low is Array or low is Dictionary or (low and low == low)) else "")) + "\"><span class=\"bar\"><i class=\"fill hp\" style=\"width:") + J.s(L_UiIcons.pct((m.get("hp") if m is Dictionary else J.g(m, "hp")), (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))))) + "%\"></i></span><span class=\"num\">") + J.s((m.get("hp") if m is Dictionary else J.g(m, "hp")))) + "/") + J.s((m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))) + "</span></span>") + "<span class=\"mr-acts\">") + J.s(rowBtn(m, "btn small", _f2))) + "<button class=\"btn small\" data-a=\"mdet\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\" aria-expanded=\"false\" aria-label=\"Details: ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "\" title=\"Details\">Info</button>") + (((((((((((((("" if (where is String and where == "res") else (((("<button class=\"btn small\" data-a=\"renameo\" data-k=\"" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\" aria-label=\"Rename: ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "\" title=\"Rename\">Name</button>")) + J.s(moveActs(m, where, true))) + "<button class=\"btn small warn\" data-a=\"release\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\" aria-label=\"") + ("Confirm release" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "Release")) + ": ") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "\" title=\"") + ("Press again to release" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "Release")) + "\">") + ("Sure?" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "Release")) + "</button>") if (canRelease is Array or canRelease is Dictionary or (canRelease and canRelease == canRelease)) else "")) + "</span></div>")

static func gearRowHTML(m = null, can = null):
	var g = L_GamePlayer.gearBonus(m)
	var pk = (J.g((L_UiIcons.ui.get("pick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pick")), "slot") if (J.t((L_UiIcons.ui.get("pick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pick"))) and J.eq(J.g((L_UiIcons.ui.get("pick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "pick")), "uid"), (m.get("uid") if m is Dictionary else J.g(m, "uid")))) else null)
	var h = [null]
	h[0] = (("<div class=\"gear-row\"><div class=\"gear-h\"><span class=\"u-tag\">Gear-bearer</span><span class=\"u-sub\">" + (((((((((("Gear gives <span class=\"sv\">" + J.s(L_UiIcons.sgl("atk", "ATK"))) + "+") + J.s((g.get("atk") if g is Dictionary else J.g(g, "atk")))) + "</span> <span class=\"sv\">") + J.s(L_UiIcons.sgl("hp", "HP"))) + "+") + J.s((g.get("hp") if g is Dictionary else J.g(g, "hp")))) + "</span>") + ((" " + J.s(L_UiIcons.statG("mpow", (g.get("mpow") if g is Dictionary else J.g(g, "mpow"))))) if J.t((g.get("mpow") if g is Dictionary else J.g(g, "mpow"))) else "")) if ((J.t((g.get("atk") if g is Dictionary else J.g(g, "atk"))) or J.t((g.get("hp") if g is Dictionary else J.g(g, "hp")))) or J.t((g.get("mpow") if g is Dictionary else J.g(g, "mpow")))) else "Equip it from your bag. Gear returns to the bag if it is released or shattered.")) + "</span></div><div class=\"gear-slots\">")
	var _f1 = func(sl = null):
		var it = (J.gi((m.get("eq") if m is Dictionary else J.g(m, "eq")), sl) if J.t((m.get("eq") if m is Dictionary else J.g(m, "eq"))) else (m.get("eq") if m is Dictionary else J.g(m, "eq")))
		var d = (J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))) if (it is Array or it is Dictionary or (it and it == it)) else it)
		h[0] = (J.s(h[0]) + ((((((((((("<div class=\"gslot t" + J.s((d.get("tier") if d is Dictionary else J.g(d, "tier")))) + "\">") + J.s(L_UiPanels.iico(d))) + "<div class=\"gs-b\"><b>") + J.s((d.get("name") if d is Dictionary else J.g(d, "name")))) + "</b><small>") + J.s(J.gi(L_GameData.SLOTS, sl))) + "</small></div>") + ((((("<button class=\"btn small\" data-a=\"take\" data-k=\"" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "|") + J.s(sl)) + "\">Remove</button>") if (can is Array or can is Dictionary or (can and can == can)) else "")) + "</div>") if (d is Array or d is Dictionary or (d and d == d)) else (((((((((("<button class=\"gslot empty" + (" on" if J.eq(pk, sl) else "")) + "\" data-a=\"pick\" data-k=\"") + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "|") + J.s(sl)) + "\"") + ("" if (can is Array or can is Dictionary or (can and can == can)) else " disabled")) + ">+ ") + J.s(J.gi(L_GameData.SLOTS, sl))) + "</button>")))
	J.mc_forEach(L_GameData.GEAR_SLOTS, _f1)
	h[0] = (J.s(h[0]) + "</div>")
	if (pk is Array or pk is Dictionary or (pk and pk == pk)):
		var _f2 = func(it_1 = null):
			return J.eq(J.g(J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id"))), "slot"), pk)
		var _f3 = func(a = null, b = null):
			return (J.n(J.g(J.gi(L_GameData.ITEM, (b.get("id") if b is Dictionary else J.g(b, "id"))), "tier")) - J.n(J.g(J.gi(L_GameData.ITEM, (a.get("id") if a is Dictionary else J.g(a, "id"))), "tier")))
		var list = J.mc_sort(J.mc_filter((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f2), _f3)
		var _f4 = func(it_2 = null):
			return L_UiPanels.itemCard(it_2, (((("<button class=\"btn small primary\" data-a=\"give\" data-k=\"" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "|") + J.s((it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u")))) + "\">Give</button>"))
		h[0] = (J.s(h[0]) + (("<div class=\"items\">" + (J.mc_join(J.mc_map(list, _f4), "") if J.t((float(list.size()) if list is Array else J.length_(list))) else (("<p class=\"u-sub\">No " + J.mc_toLowerCase(J.gi(L_GameData.SLOTS, pk))) + " in your bag.</p>"))) + "</div>"))
		pass
	return (J.s(h[0]) + "</div>")

static func armyView(list = null):
	var r = (L_UiIcons.ui.get("afr") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "afr"))
	var k = ((L_UiIcons.ui.get("asv") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "asv")) if J.t((L_UiIcons.ui.get("asv") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "asv"))) else "")
	var _f1 = func(m = null):
		return (((not J.t((L_UiIcons.ui.get("agb") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "agb")))) if J.t((not J.t((L_UiIcons.ui.get("agb") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "agb"))))) else (m.get("armed") if m is Dictionary else J.g(m, "armed"))) if J.t(((not (r is Array or r is Dictionary or (r and r == r))) if J.t((not (r is Array or r is Dictionary or (r and r == r)))) else J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), r))) else ((not (r is Array or r is Dictionary or (r and r == r))) if J.t((not (r is Array or r is Dictionary or (r and r == r)))) else J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), r)))
	var L_ = J.mc_filter(list, _f1)
	if (J.t(J.gi(AV_SORTS, k)) and (k is Array or k is Dictionary or (k and k == k))):
		var _f2 = func(a = null, b = null):
			return ((J.n((b.get("lvl") if b is Dictionary else J.g(b, "lvl"))) - J.n((a.get("lvl") if a is Dictionary else J.g(a, "lvl")))) if J.t((J.n((b.get("lvl") if b is Dictionary else J.g(b, "lvl"))) - J.n((a.get("lvl") if a is Dictionary else J.g(a, "lvl"))))) else (J.n(L_GamePhasesTown.mPower(b)) - J.n(L_GamePhasesTown.mPower(a))))
		var _f3 = func(a_1 = null, b_1 = null):
			return ((J.n((b_1.get("rankI") if b_1 is Dictionary else J.g(b_1, "rankI"))) - J.n((a_1.get("rankI") if a_1 is Dictionary else J.g(a_1, "rankI")))) if J.t((J.n((b_1.get("rankI") if b_1 is Dictionary else J.g(b_1, "rankI"))) - J.n((a_1.get("rankI") if a_1 is Dictionary else J.g(a_1, "rankI"))))) else (J.n((b_1.get("lvl") if b_1 is Dictionary else J.g(b_1, "lvl"))) - J.n((a_1.get("lvl") if a_1 is Dictionary else J.g(a_1, "lvl")))))
		var _f4 = func(a_2 = null, b_2 = null):
			var _t5 = (J.n(((b_2.get("stage") if b_2 is Dictionary else J.g(b_2, "stage")) if J.t((b_2.get("stage") if b_2 is Dictionary else J.g(b_2, "stage"))) else 0.0)) - J.n(((a_2.get("stage") if a_2 is Dictionary else J.g(a_2, "stage")) if J.t((a_2.get("stage") if a_2 is Dictionary else J.g(a_2, "stage"))) else 0.0)))
			return (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else (J.n((b_2.get("lvl") if b_2 is Dictionary else J.g(b_2, "lvl"))) - J.n((a_2.get("lvl") if a_2 is Dictionary else J.g(a_2, "lvl")))))
		var _f6 = func(a_3 = null, b_3 = null):
			return (J.n(L_GamePhasesTown.mPower(b_3)) - J.n(L_GamePhasesTown.mPower(a_3)))
		L_ = J.mc_sort(J.mc_slice(L_), (_f2 if (k is String and k == "level") else (_f3 if (k is String and k == "rank") else (_f4 if (k is String and k == "stage") else _f6))))
		pass
	return L_

static func avBtn(a = null, k = null, t = null, on = null):
	return (((((((((("<button class=\"btn small" + (" primary" if (on is Array or on is Dictionary or (on and on == on)) else "")) + "\" data-a=\"") + J.s(a)) + "\" data-k=\"") + J.s(k)) + "\" aria-pressed=\"") + J.s(on)) + "\">") + J.s(t)) + "</button>")

static func condHTML(c = null):
	var K = (J.gi(L_GameGateRules.CORPSE_CONDS, (c.get("cd") if c is Dictionary else J.g(c, "cd"))) if J.t((c.get("cd") if c is Dictionary else J.g(c, "cd"))) else (c.get("cd") if c is Dictionary else J.g(c, "cd")))
	if not (K is Array or K is Dictionary or (K and K == K)):
		return ""
	return ((((((((((((((((" &middot; <span class=\"cond " + ("up" if J.gt((K.get("raise") if K is Dictionary else J.g(K, "raise")), 0.0) else "down")) + "\" title=\"") + J.s((K.get("when") if K is Dictionary else J.g(K, "when")))) + " ") + ("+" if J.gt((K.get("raise") if K is Dictionary else J.g(K, "raise")), 0.0) else "")) + J.s((K.get("raise") if K is Dictionary else J.g(K, "raise")))) + "% raise chance\">") + J.s((K.get("name") if K is Dictionary else J.g(K, "name")))) + " ") + ("+" if J.gt((K.get("raise") if K is Dictionary else J.g(K, "raise")), 0.0) else "")) + J.s((K.get("raise") if K is Dictionary else J.g(K, "raise")))) + "%</span> <span class=\"trait\" title=\"") + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, (K.get("trait") if K is Dictionary else J.g(K, "trait"))), "desc"))) + "\">Rises ") + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, (K.get("trait") if K is Dictionary else J.g(K, "trait"))), "name"))) + "</span>")

static func raiseHTML():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var D_ = J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di")))
	var full = J.ge(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots())
	var bench = (L_GamePhasesTown.reserveRoom() if (full is Array or full is Dictionary or (full and full == full)) else full)
	var _f1 = func(c = null):
		var ch = L_GameRuns.raiseChance(c)
		var cost = L_GameRuns.raiseCost(c)
		var right = null
		if J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))):
			right = (((("<span class=\"ok num\">" + ("Raised to the Reserve as " if J.t((c.get("res") if c is Dictionary else J.g(c, "res"))) else "Raised as ")) + J.s((c.get("minion") if c is Dictionary else J.g(c, "minion")))) + "</span>") if J.eq((c.get("result") if c is Dictionary else J.g(c, "result")), "raised") else ("<span class=\"dim num\">Burst apart</span>" if J.eq((c.get("result") if c is Dictionary else J.g(c, "result")), "exploded") else ((("<span class=\"dim num rival-took\">Taken by " + J.s((c.get("taken") if c is Dictionary else J.g(c, "taken")))) + "</span>") if J.eq((c.get("result") if c is Dictionary else J.g(c, "result")), "taken") else ("<span class=\"dim num\">Released as a spirit</span>" if J.eq((c.get("result") if c is Dictionary else J.g(c, "result")), "released") else "<span class=\"bad num\">Crumbled</span>"))))
			pass
		else:
			if J.t(L_GameAbbey.quietLocked()):
				right = "<span class=\"dim\" title=\"The Quiet Valley: nothing rises until your first gate clear of this cycle.\">The Ledger is quiet</span>"
				pass
			else:
				if J.t(L_GameRuns.soulBound(c)):
					right = (("<span class=\"dim num\" title=\"" + J.s(L_GameRuns.SOUL_BOUND)) + "\">Soul already bound</span>")
					pass
				else:
					if (bench is Array or bench is Dictionary or (bench and bench == bench)):
						right = (((((((((("<div class=\"btns\" style=\"margin:0\"><button class=\"btn primary small res-raise\" data-a=\"raiseres\" data-k=\"" + J.s((c.get("id") if c is Dictionary else J.g(c, "id")))) + "\"") + (" disabled" if J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), cost) else "")) + " title=\"Your army is full: the minion goes to the Reserve\">Raise to the Reserve &middot; ") + J.s(ch)) + "% &middot; ") + J.s(cost)) + " mana</button>") + ((((((((("<button class=\"btn small\" data-a=\"raiseressalt\" data-k=\"" + J.s((c.get("id") if c is Dictionary else J.g(c, "id")))) + "\"") + (" disabled" if J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), cost) else "")) + " title=\"Uses one Grave Salts (") + J.s((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")))) + " left)\">With salts &middot; ") + J.s(L_GameRuns.saltChance(c))) + "%</button>") if J.gt((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 0.0) else "")) + "</div>")
						pass
					else:
						right = ((((((((((("<div class=\"btns\" style=\"margin:0\"><button class=\"btn primary small\" data-a=\"raise\" data-k=\"" + J.s((c.get("id") if c is Dictionary else J.g(c, "id")))) + "\"") + (" disabled" if (J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), cost) or (full is Array or full is Dictionary or (full and full == full))) else "")) + (" title=\"Your first raise always answers\"" if J.t(L_GameRuns.firstRaise()) else "")) + ">Raise &middot; ") + J.s(ch)) + "% &middot; ") + J.s(cost)) + " mana</button>") + ((((((((("<button class=\"btn small\" data-a=\"raisesalt\" data-k=\"" + J.s((c.get("id") if c is Dictionary else J.g(c, "id")))) + "\"") + (" disabled" if (J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), cost) or (full is Array or full is Dictionary or (full and full == full))) else "")) + " title=\"Uses one Grave Salts (") + J.s((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")))) + " left)\">With salts &middot; ") + J.s(L_GameRuns.saltChance(c))) + "%</button>") if J.gt((L_GameData.S.get("salts") if L_GameData.S is Dictionary else J.g(L_GameData.S, "salts")), 0.0) else "")) + "</div>")
						pass
		right = J.add(right, L_GameCuts.cutRelBtn(c))
		if J.t(L_GameTown2.embCan(c)):
			right = (J.s(right) + (("<button class=\"btn small\" data-a=\"embkeep\" data-k=\"" + J.s((c.get("id") if c is Dictionary else J.g(c, "id")))) + "\" title=\"Keep it in the Embalmery and raise it in town later\">Keep for the Embalmery</button>"))
			pass
		var _f2 = func(a = null):
			return (("keeps " + J.s(J.g(J.gi(L_GamePhasesTown.AFFIX, a), "name"))) if J.eq(J.g(J.gi(L_GamePhasesTown.AFFIX, a), "name"), J.g(J.gi(L_GameSkillsMarket.TRAITS, J.g(J.gi(L_GamePhasesTown.AFFIX, a), "trait")), "name")) else ((J.s(J.g(J.gi(L_GamePhasesTown.AFFIX, a), "name")) + " &rarr; ") + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, J.g(J.gi(L_GamePhasesTown.AFFIX, a), "trait")), "name"))))
		return L_Screens.corpse_wrap(c, ((((((((((((((((((((((((((((("<div class=\"corpse" + ((" done " + J.s((c.get("result") if c is Dictionary else J.g(c, "result")))) if J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))) else "")) + "\" data-u=\"") + J.s((c.get("id") if c is Dictionary else J.g(c, "id")))) + "\"><div><div class=\"u-head\">") + J.s(L_UiIcons.ico((c.get("base") if c is Dictionary else J.g(c, "base")), (c.get("rankI") if c is Dictionary else J.g(c, "rankI")), c))) + "<div class=\"u-id\"><div class=\"u-top\"><span class=\"rk r") + J.s((c.get("rankI") if c is Dictionary else J.g(c, "rankI")))) + "\">") + J.s(J.gi(L_GameData.RANKS, (c.get("rankI") if c is Dictionary else J.g(c, "rankI"))))) + "</span><span class=\"u-tag\">") + J.s(J.g(J.gi(L_GameData.ROLES, (c.get("role") if c is Dictionary else J.g(c, "role"))), "label"))) + (" &middot; Armed" if J.t((c.get("armed") if c is Dictionary else J.g(c, "armed"))) else "")) + (" &middot; Boss" if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) else "")) + (" &middot; Elite" if J.t((c.get("elite") if c is Dictionary else J.g(c, "elite"))) else "")) + "</span></div>") + "<div class=\"u-name\" style=\"") + ("color:var(--gold)" if J.t((c.get("elite") if c is Dictionary else J.g(c, "elite"))) else "")) + "\">") + J.s((c.get("name") if c is Dictionary else J.g(c, "name")))) + "</div><div class=\"u-sub num\">Lv ") + J.s((c.get("lvl") if c is Dictionary else J.g(c, "lvl")))) + J.s(L_UiLedger.masteryTag((c.get("base") if c is Dictionary else J.g(c, "base"))))) + ((((" &middot; <span class=\"line-t\">" + J.s(L_GameLines.lineTxt((c.get("base") if c is Dictionary else J.g(c, "base"))))) + ((", " + J.s(L_GameStory.lineBestTxt((c.get("base") if c is Dictionary else J.g(c, "base"))))) if J.t(L_GameStory.lineBestTxt((c.get("base") if c is Dictionary else J.g(c, "base")))) else "")) + "</span>") if ((L_GameLines.LINES_ON is Array or L_GameLines.LINES_ON is Dictionary or (L_GameLines.LINES_ON and L_GameLines.LINES_ON == L_GameLines.LINES_ON)) and J.t(L_GameLines.lineN((c.get("base") if c is Dictionary else J.g(c, "base"))))) else "")) + (((" &middot; <span class=\"aff\" title=\"A raised elite keeps one of these as a trait\">" + J.mc_join(J.mc_map((c.get("aff") if c is Dictionary else J.g(c, "aff")), _f2), ", ")) + "</span>") if J.t((c.get("aff") if c is Dictionary else J.g(c, "aff"))) else "")) + (((" &middot; <span class=\"free-t\">Straggler: free, +" + J.s(L_GameGateRules.STRAGGLER_BONUS)) + "%</span>") if J.t((c.get("free") if c is Dictionary else J.g(c, "free"))) else "")) + J.s(condHTML(c))) + "</div></div></div></div>") + J.s(right)) + "</div>"), ch, cost)
	var corpses = J.mc_join(J.mc_map((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f1), "")
	var done = (r.get("cleared") if r is Dictionary else J.g(r, "cleared"))
	var q = (J.gi(L_GameGateRules.DOORS, (r.get("quiet") if r is Dictionary else J.g(r, "quiet"))) if J.t((r.get("quiet") if r is Dictionary else J.g(r, "quiet"))) else (r.get("quiet") if r is Dictionary else J.g(r, "quiet")))
	var _t3 = L_Fx.stageOn()
	var st = ((J.length_((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))) > 0.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _f4 = func(e = null):
		return (((("<div class=\"note " + J.s((e.get("c") if e is Dictionary else J.g(e, "c")))) + "\"><i>Log</i><span>") + J.s((e.get("m") if e is Dictionary else J.g(e, "m")))) + "</span></div>")
	var _f5 = func(c_1 = null):
		return (not J.t((c_1.get("tried") if c_1 is Dictionary else J.g(c_1, "tried"))))
	var _f6 = func(w = null):
		return (((("<div class=\"note bad\"><i>Full</i><span>" + ((("Army full &middot; Reserve: " + J.s((J.n(L_GamePhasesTown.reserveMax()) - J.length_((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")))))) + " free") if (bench is Array or bench is Dictionary or (bench and bench == bench)) else "Army full &middot; release someone")) + "</span>") + ((((("<button class=\"btn small warn\" data-a=\"release\" data-k=\"" + J.s((w.get("uid") if w is Dictionary else J.g(w, "uid")))) + "\">") + (("Confirm: release " + J.s((w.get("nick") if w is Dictionary else J.g(w, "nick")))) if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), (w.get("uid") if w is Dictionary else J.g(w, "uid"))) else (((((("Release your weakest, " + J.s((w.get("nick") if w is Dictionary else J.g(w, "nick")))) + " (Lv ") + J.s((w.get("lvl") if w is Dictionary else J.g(w, "lvl")))) + " ") + J.mc_toLowerCase(J.g(J.gi(L_GameData.ROLES, (w.get("role") if w is Dictionary else J.g(w, "role"))), "label"))) + ")"))) + "</button>") if (w is Array or w is Dictionary or (w and w == w)) else "")) + "</div>")
	var _f7 = func(c_2 = null):
		return (not J.t((c_2.get("tried") if c_2 is Dictionary else J.g(c_2, "tried"))))
	return (((((((((((((((((("<section class=\"win\" aria-labelledby=\"h-raise\"><h2 class=\"win-h\" id=\"h-raise\">" + (((("Trial &middot; " + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) + " &middot; ") + ("Complete" if (done is Array or done is Dictionary or (done and done == done)) else (((("Room " + J.s(J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0))) + "/") + J.s((r.get("rooms") if r is Dictionary else J.g(r, "rooms")))) + " cleared"))) if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) else ("Siege &middot; The necropolis holds" if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else ((("Hell Tower &middot; Floor " + J.s((r.get("tw") if r is Dictionary else J.g(r, "tw")))) + (" &middot; Conquered" if (done is Array or done is Dictionary or (done and done == done)) else " cleared")) if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else ((("Weekly dive &middot; Depth " + J.s((r.get("rift") if r is Dictionary else J.g(r, "rift")))) + " held") if J.t((r.get("wk") if r is Dictionary else J.g(r, "wk"))) else (((((("The Rift " + J.s((r.get("rift") if r is Dictionary else J.g(r, "rift")))) + " &middot; ") if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else "") + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) + " &middot; ") + ("Cleared" if (done is Array or done is Dictionary or (done and done == done)) else (("Room " + J.s(J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0))) + ("" if (q is Array or q is Dictionary or (q and q == q)) else " cleared"))))))))) + "</h2>") + "<h3 class=\"win-title\">") + J.s((("The Trial is over." if (done is Array or done is Dictionary or (done and done == done)) else "No bodies rise in a Trial. On to the next room.") if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) else ("The living break and run. Their dead are yours." if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else (("Abaddon is dead. The Tower is yours." if (done is Array or done is Dictionary or (done and done == done)) else "The floor is still.") if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else ("Swept: the gate's dead never stood a chance." if (J.t((r.get("sweep") if r is Dictionary else J.g(r, "sweep"))) and (done is Array or done is Dictionary or (done and done == done))) else ("The gate falls silent." if (done is Array or done is Dictionary or (done and done == done)) else ((q.get("name") if q is Dictionary else J.g(q, "name")) if (q is Array or q is Dictionary or (q and q == q)) else "The room is still.")))))))) + "</h3>") + ((((((((((((("<p class=\"lede\">" + J.s((r.get("rooms") if r is Dictionary else J.g(r, "rooms")))) + " rooms &middot; ") + J.s((r.get("kills") if r is Dictionary else J.g(r, "kills")))) + " kills &middot; +") + J.s((r.get("gained") if r is Dictionary else J.g(r, "gained")))) + " XP") + (((((" &middot; " + J.s((r.get("ups") if r is Dictionary else J.g(r, "ups")))) + " level") + ("s" if J.gt((r.get("ups") if r is Dictionary else J.g(r, "ups")), 1.0) else "")) + " up") if J.t((r.get("ups") if r is Dictionary else J.g(r, "ups"))) else "")) + " &middot; ") + J.s(((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot")) if J.t((r.get("goldTot") if r is Dictionary else J.g(r, "goldTot"))) else 0.0))) + " gold &middot; kill XP ") + J.s(J.m_round((J.n(L_GameKits.SWEEP_XP) * 100.0)))) + "%, nothing raised</p>") if (J.t((r.get("sweep") if r is Dictionary else J.g(r, "sweep"))) and (done is Array or done is Dictionary or (done and done == done))) else ((((("<p class=\"lede\">No fight here &middot; Mana " + J.s((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")))) + "/") + J.s(L_GamePlayer.pMana())) + "</p>") if (q is Array or q is Dictionary or (q and q == q)) else L_Screens.win_wrap(r, (((((((("<p class=\"lede\">+" + J.s((r.get("lastXp") if r is Dictionary else J.g(r, "lastXp")))) + " XP") + (" &middot; level up" if J.t((r.get("ups") if r is Dictionary else J.g(r, "ups"))) else "")) + " &middot; Mana ") + J.s((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")))) + "/") + J.s(L_GamePlayer.pMana())) + " &middot; <span title=\"Whatever you do not raise is gone when you move on\">unraised bodies are lost</span></p>"))))) + ((("<div class=\"notes\">" + J.mc_join(J.mc_map((r.get("events") if r is Dictionary else J.g(r, "events")), _f4), "")) + "</div>") if J.t(J.length_((r.get("events") if r is Dictionary else J.g(r, "events")))) else "")) + ((((("<div class=\"stage raise-st" + J.s(L_GameCuts.cutWxCls())) + "\" aria-hidden=\"true\" style=\"height:") + J.s(((L_Fx.FXS.get("h") if L_Fx.FXS is Dictionary else J.g(L_Fx.FXS, "h")) if J.t((L_Fx.FXS.get("h") if L_Fx.FXS is Dictionary else J.g(L_Fx.FXS, "h"))) else 300.0))) + "px\"></div>") if (st is Array or st is Dictionary or (st and st == st)) else "")) + J.s((J.fcall(_f6, [L_GameRuns.weakest()]) if ((full is Array or full is Dictionary or (full and full == full)) and J.mc_some((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f5)) else ""))) + ("<div class=\"btns\"><button class=\"btn small primary\" data-a=\"raisebest\" title=\"" + ("Tries every body, most valuable first; uses salts on bosses and elites\"" if L_GameRuns.canRaiseAny() else (("The Ledger is quiet\"" if J.t(L_GameAbbey.quietLocked()) else "Not enough mana\"") + " disabled")) + " aria-keyshortcuts=\"Space\">Raise the best<kbd>Space</kbd></button></div>" if (not (full is Array or full is Dictionary or (full and full == full)) and (J.length_(J.mc_filter((r.get("corpses") if r is Dictionary else J.g(r, "corpses")), _f7)) >= 2.0)) else L_Screens.raise_all_btn())) + J.s((L_UiValley.trialResultHTML(r) if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) else ""))) + J.s(eventHTML())) + J.s(scriptHTML())) + J.s(spoilsHTML())) + ("" if ((((q is Array or q is Dictionary or (q and q == q)) or J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) or J.t((r.get("sweep") if r is Dictionary else J.g(r, "sweep")))) and not J.t(J.length_((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))))) else (((("<p class=\"group-h\">The fallen</p><div class=\"corpses" + (" staged" if (st is Array or st is Dictionary or (st and st == st)) else "")) + "\">") + J.s((corpses if (corpses is Array or corpses is Dictionary or (corpses and corpses == corpses)) else "<p class=\"lede\">Nothing left to raise.</p>"))) + "</div>"))) + J.s((doorsHTML() if (J.t((r.get("doors") if r is Dictionary else J.g(r, "doors"))) and not (done is Array or done is Dictionary or (done and done == done))) else (("<div class=\"btns\">" + ((("<button class=\"btn primary\" data-a=\"town\">" + ("Back to the necropolis &middot; dawn" if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else "Return to the gate")) + "</button>") if (done is Array or done is Dictionary or (done and done == done)) else ((((((("<button class=\"btn primary\" data-a=\"descend\">" + ((("Ascend to floor " + J.s(J.add((r.get("tw") if r is Dictionary else J.g(r, "tw")), 1.0))) + " (heal ") if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else "Descend (heal ")) + J.s(J.m_round((J.n((L_GameData.DIFF.get("heal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "heal"))) * 100.0)))) + "%, mana +") + J.s(J.m_round((J.n((L_GameData.DIFF.get("mana") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "mana"))) * 100.0)))) + "%)</button><button class=\"btn\" data-a=\"town\">") + ("Descend with spoils" if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else ("Leave the Trial" if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) else "Leave with spoils"))) + "</button>"))) + "</div>")))) + "</section>") + J.s(L_UiArmy.armyHTML()))

static func doorLore(k = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var sight = (2.0 if (k is String and k == "nem") else L_GameGateRules.doorSight((r.get("di") if r is Dictionary else J.g(r, "di"))))
	var L_ = (J.gi((r.get("pre") if r is Dictionary else J.g(r, "pre")), k) if J.t((r.get("pre") if r is Dictionary else J.g(r, "pre"))) else (r.get("pre") if r is Dictionary else J.g(r, "pre")))
	if (k is String and k == "boss"):
		var b = L_GameGateRules.doorBoss((r.get("di") if r is Dictionary else J.g(r, "di")))
		return ((((("<span class=\"dl\"><span class=\"dlb\">" + J.s((b.get("name") if b is Dictionary else J.g(b, "name")))) + "</span><span>") + J.s((b.get("tip") if b is Dictionary else J.g(b, "tip")))) + "</span></span>") if (b is Array or b is Dictionary or (b and b == b)) else "")
	if (not (sight is Array or sight is Dictionary or (sight and sight == sight)) or not (L_ is Array or L_ is Dictionary or (L_ and L_ == L_))):
		return ""
	var _f1 = func(e = null):
		var _f2 = func(a = null):
			return J.g(J.gi(L_GamePhasesTown.AFFIX, a), "name")
		var af = J.mc_concat(J.mc_map(((e.get("aff") if e is Dictionary else J.g(e, "aff")) if J.t((e.get("aff") if e is Dictionary else J.g(e, "aff"))) else []), _f2), ([J.g(J.gi(L_GameKits.KITS, L_GameKits.kitOf(e)), "name")] if (J.t(L_GameKits.kitOf(e)) and J.ge(L_GameGateRules.knowLv(e), 1.0)) else []))
		var row = ("Front" if J.eq(L_GameGateRules.rowOf(e), "f") else "Back")
		var tip = J.mc_join(J.mc_concat(J.mc_concat((["Elite"] if J.t((e.get("elite") if e is Dictionary else J.g(e, "elite"))) else []), af), ([(J.s(row) + " row"), ("Lv " + J.s((e.get("lvl") if e is Dictionary else J.g(e, "lvl"))))] if J.gt(sight, 1.0) else [])), " · ")
		return (((((((("<span class=\"df" + (" el" if J.t((e.get("elite") if e is Dictionary else J.g(e, "elite"))) else "")) + "\"") + (((" title=\"" + J.s(tip)) + "\"") if (tip is Array or tip is Dictionary or (tip and tip == tip)) else "")) + ">") + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))) + ((("<small>" + J.mc_join(af, ", ")) + "</small>") if J.t((float(af.size()) if af is Array else J.length_(af))) else "")) + ((((("<small>" + J.s(row)) + "</small><small>Lv ") + J.s((e.get("lvl") if e is Dictionary else J.g(e, "lvl")))) + "</small>") if J.gt(sight, 1.0) else "")) + "</span>")
	return (("<span class=\"dl\"><span class=\"dlh\">Behind it</span>" + J.mc_join(J.mc_map(L_, _f1), "")) + "</span>")

static func _doors_or(card):   # the doors: the screen's place, or the web page's buttons
	var _n = L_Screens.doors_place()
	if _n != null: return _n
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	return ("<div class=\"doors\">" + J.mc_join(J.mc_map((r.get("doors") if r is Dictionary else J.g(r, "doors")), card), "")) + "</div>"

static func doorsHTML():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(k = null, i = null):
		return (((((((((((((((("<button class=\"door d-" + J.s(k)) + "\" data-a=\"door\" data-k=\"") + J.s(k)) + "\" aria-keyshortcuts=\"") + J.s(J.add(i, 1.0))) + "\"><b>") + J.s(J.g(J.gi(L_GameGateRules.DOORS, k), "name"))) + "<kbd>") + J.s(J.add(i, 1.0))) + "</kbd></b><span") + (((" title=\"" + J.s(J.g(J.gi(L_GameGateRules.DOORS, k), "desc"))) + "\"") if J.t(J.g(J.gi(L_GameGateRules.DOORS, k), "s")) else "")) + ">") + J.s((J.g(J.gi(L_GameGateRules.DOORS, k), "s") if J.t(J.g(J.gi(L_GameGateRules.DOORS, k), "s")) else J.g(J.gi(L_GameGateRules.DOORS, k), "desc")))) + "</span>") + J.s(doorLore(k))) + "</button>")
	return ((((((((("<p class=\"group-h\">Next room &middot; heal " + J.s(J.m_round((J.n((L_GameData.DIFF.get("heal") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "heal"))) * 100.0)))) + "%, mana +") + J.s(J.m_round((J.n((L_GameData.DIFF.get("mana") if L_GameData.DIFF is Dictionary else J.g(L_GameData.DIFF, "mana"))) * 100.0)))) + "% &middot; keys 1&ndash;") + J.s(J.length_((r.get("doors") if r is Dictionary else J.g(r, "doors"))))) + "</p>") + J.s(_doors_or(_f1)))) + "<div class=\"btns\"><button class=\"btn\" data-a=\"town\">Leave with spoils</button></div>")

static func scriptHTML():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (not (r is Array or r is Dictionary or (r and r == r)) or (not J.eq((r.get("quiet") if r is Dictionary else J.g(r, "quiet")), "script"))):
		return ""
	if J.t((r.get("crossed") if r is Dictionary else J.g(r, "crossed"))):
		return (((("<div class=\"script-pg\"><p class=\"group-h\">The Ledger</p><p class=\"lede\">You crossed out <s class=\"ink-x\">" + J.s(J.g((r.get("crossed") if r is Dictionary else J.g(r, "crossed")), "nick"))) + "</s>. The Hunger calls one echo fewer") + (((", and every minion of yours carries <b>" + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, (r.get("lbless") if r is Dictionary else J.g(r, "lbless"))), "name"))) + "</b> in the boss room.") if J.t((r.get("lbless") if r is Dictionary else J.g(r, "lbless"))) else ".")) + "</p></div>")
	var _f1 = func(m = null):
		return (not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall"))))
	var ms = J.mc_filter(J.mc_concat((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), ((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), _f1)
	var _f2 = func(m_1 = null):
		var t = L_GameAbbey.topTrait(m_1)
		var c = J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("x" + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))))
		return ((((((((((((("<div class=\"script-row\"><span class=\"script-nm\">" + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + "</span><span class=\"dim\">Lv ") + J.s((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")))) + " ") + J.mc_toLowerCase(J.g(J.gi(L_GameData.ROLES, (m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role"))), "label"))) + ((" &middot; carries " + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name"))) if (t is Array or t is Dictionary or (t and t == t)) else " &middot; no trait")) + "</span><button class=\"btn small") + (" warn" if (c is Array or c is Dictionary or (c and c == c)) else "")) + "\" data-a=\"cross\" data-k=\"") + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))) + "\">") + (("Confirm: cross out " + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) if (c is Array or c is Dictionary or (c and c == c)) else "Cross out")) + "</button></div>")
	return ((("<div class=\"script-pg\"><p class=\"group-h\">The Ledger &middot; cross out one name, or walk on</p><p class=\"lede dim\">The minion leaves for good, not to the Memorial. In return the Hunger calls one echo fewer, and its trait is carried by every minion of yours in the boss room.</p><div class=\"script-list\">" + J.mc_join(J.mc_map(ms, _f2), "")) + ("" if J.t((float(ms.size()) if ms is Array else J.length_(ms))) else "<p class=\"lede\">No name to cross out.</p>")) + "</div></div>")

static func eventHTML():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var ev = (r.get("event") if r is Dictionary else J.g(r, "event"))
	if (not (ev is Array or ev is Dictionary or (ev and ev == ev)) or J.t((ev.get("done") if ev is Dictionary else J.g(ev, "done")))):
		return ""
	var E_ = J.gi(L_GameGateRules.EVENTS, (ev.get("id") if ev is Dictionary else J.g(ev, "id")))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _f1 = func(k = null, t = null):
		return (((("Buy " + J.s(L_GameSkillsMarket.withArticle(J.g(J.gi(L_GameSkillsMarket.POTIONS, (ev.get("pot") if ev is Dictionary else J.g(ev, "pot"))), "name")))) + " &middot; ") + J.s(L_UiPanels.gold((ev.get("price") if ev is Dictionary else J.g(ev, "price"))))) if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "pedlar") and (k is String and k == "buy")) else t)
	var label = _f1
	var off = [null]
	var _f2 = func(k_1 = null):
		var _t3 = ((k_1 is String and k_1 == "buy") if J.t(J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "pedlar")) else J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "pedlar"))
		var _t4 = ((J.lt(J.g(L_GameData.S, "gold"), (ev.get("price") if ev is Dictionary else J.g(ev, "price"))) if J.t(J.lt(J.g(L_GameData.S, "gold"), (ev.get("price") if ev is Dictionary else J.g(ev, "price")))) else J.ge(J.gi((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), (ev.get("pot") if ev is Dictionary else J.g(ev, "pot"))), L_GameBrew.beltMax())) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
		return (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else (not not (J.t((E_.get("off") if E_ is Dictionary else J.g(E_, "off"))) and J.t(J.mcall(E_, "off", [k_1])))))
	off[0] = _f2
	var _f5 = func(o = null, i = null):
		return (((((((("<button class=\"btn small" + (" primary" if (i is float and i == 0.0) else "")) + "\" data-a=\"event\" data-k=\"") + J.s((o[0] if o is Array and o.size() > 0 else J.gi(o, 0.0)))) + "\"") + (" disabled" if (J.t(J.fcall(off[0], [(o[0] if o is Array and o.size() > 0 else J.gi(o, 0.0))])) or ((J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "shrine") and J.eq((o[0] if o is Array and o.size() > 0 else J.gi(o, 0.0)), "bleed")) and J.le((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), 1.0))) else "")) + ">") + J.s(J.fcall(label, [(o[0] if o is Array and o.size() > 0 else J.gi(o, 0.0)), (o[1] if o is Array and o.size() > 1 else J.gi(o, 1.0))]))) + "</button>")
	return ((((((((("<div class=\"event-box\"><h4>" + J.s((E_.get("name") if E_ is Dictionary else J.g(E_, "name")))) + "</h4><p>") + J.s(J.g(E_, "text"))) + "</p>") + ((((((("<p class=\"q-note\">It belongs to " + J.s(J.g(J.gi(L_GamePantheon.FAITH, (ev.get("g") if ev is Dictionary else J.g(ev, "g"))), "name"))) + ": ") + J.mc_toLowerCase(J.g(J.gi(L_GamePantheon.FAITH, (ev.get("g") if ev is Dictionary else J.g(ev, "g"))), "domain"))) + ". Vow: ") + J.s(J.g(J.gi(L_GamePantheon.FAITH, (ev.get("g") if ev is Dictionary else J.g(ev, "g"))), "vow"))) + "</p>") if (J.t((ev.get("g") if ev is Dictionary else J.g(ev, "g"))) and J.t(J.gi(L_GamePantheon.FAITH, (ev.get("g") if ev is Dictionary else J.g(ev, "g"))))) else "")) + ("<p class=\"q-note\">You have no blood to spare.</p>" if (J.eq((ev.get("id") if ev is Dictionary else J.g(ev, "id")), "shrine") and J.le((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), 1.0)) else "")) + "<div class=\"btns\" style=\"margin:0\">") + J.mc_join(J.mc_map(J.g(E_, "opts"), _f5), "")) + "</div></div>")

static func spoilsHTML():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(u = null):
		var _f2 = func(x = null):
			return J.eq((x.get("u") if x is Dictionary else J.g(x, "u")), u)
		return J.mc_find((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f2)
	var sp = J.mc_filter(J.mc_map(((r.get("spoils") if r is Dictionary else J.g(r, "spoils")) if J.t((r.get("spoils") if r is Dictionary else J.g(r, "spoils"))) else []), _f1), J.builtin("Boolean"))
	var h = ""
	var n = ""
	var _f3 = func(it = null):
		return J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq")
	if J.mc_some(sp, _f3):
		n = (J.s(n) + "<div class=\"note ok\"><i>Unique</i><span>Very few ever hold one.</span></div>")
		pass
	if J.t(J.length_(((r.get("lostLoot") if r is Dictionary else J.g(r, "lostLoot")) if J.t((r.get("lostLoot") if r is Dictionary else J.g(r, "lostLoot"))) else []))):
		n = (J.s(n) + (("<div class=\"note bad\"><i>Bag full</i><span>Left behind: " + J.mc_join((r.get("lostLoot") if r is Dictionary else J.g(r, "lostLoot")), ", ")) + ".</span></div>"))
		pass
	if (n is Array or n is Dictionary or (n and n == n)):
		h = (J.s(h) + (("<div class=\"notes\">" + J.s(n)) + "</div>"))
		pass
	var tro = J.call_static("Object", "keys", [((r.get("lastTroph") if r is Dictionary else J.g(r, "lastTroph")) if J.t((r.get("lastTroph") if r is Dictionary else J.g(r, "lastTroph"))) else {})])
	if ((J.t((r.get("lastGold") if r is Dictionary else J.g(r, "lastGold"))) or J.t((float(tro.size()) if tro is Array else J.length_(tro)))) or J.t((float(sp.size()) if sp is Array else J.length_(sp)))):
		var _f4 = func(k = null):
			return (("<span class=\"lf-t\">" + J.s(L_UiIcons.ico(J.g(J.gi(L_GameSkillsMarket.TROPHY, k), "ico"), J.g(J.gi(L_GameSkillsMarket.TROPHY, k), "rankI"), {"boss": J.mc_startsWith(k, "b:")}))) + "</span>")
		var _f5 = func(it_1 = null):
			return (((("<span class=\"lf-i t" + J.s(J.g(J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id"))), "tier"))) + "\">") + J.s(L_UiPanels.iico(J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id")))))) + "</span>")
		h = (J.s(h) + ((((((("<div class=\"loot-fly\" aria-hidden=\"true\" data-k=\"" + J.mc_join([(L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), (r.get("di") if r is Dictionary else J.g(r, "di")), (r.get("room") if r is Dictionary else J.g(r, "room")), ((r.get("tw") if r is Dictionary else J.g(r, "tw")) if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else 0.0), ((r.get("rift") if r is Dictionary else J.g(r, "rift")) if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else 0.0), ((r.get("lastGold") if r is Dictionary else J.g(r, "lastGold")) if J.t((r.get("lastGold") if r is Dictionary else J.g(r, "lastGold"))) else 0.0), J.mc_join(((r.get("spoils") if r is Dictionary else J.g(r, "spoils")) if J.t((r.get("spoils") if r is Dictionary else J.g(r, "spoils"))) else []), ".")], ":")) + "\">") + ((((((("<span class=\"gold-n\">" + J.s(L_UiPanels.COIN)) + "<b class=\"gold-up\" data-n=\"") + J.s((r.get("lastGold") if r is Dictionary else J.g(r, "lastGold")))) + "\">") + J.mc_toLocaleString((r.get("lastGold") if r is Dictionary else J.g(r, "lastGold")))) + "</b></span>") if J.t((r.get("lastGold") if r is Dictionary else J.g(r, "lastGold"))) else "")) + J.mc_join(J.mc_map(tro, _f4), "")) + J.mc_join(J.mc_map(sp, _f5), "")) + ((("<span class=\"lf-bag\"><svg viewBox=\"0 0 24 24\" width=\"26\" height=\"26\"><path d=\"M9 3h6l-1.6 3.2C17.5 8 20 12 20 16c0 3.3-3.6 5-8 5s-8-1.7-8-5c0-4 2.5-8 6.6-9.8z\" fill=\"#3a2c1e\" stroke=\"currentColor\" stroke-width=\"1.2\" stroke-linejoin=\"round\"/><path d=\"M9.6 6.4h4.8\" stroke=\"currentColor\" stroke-width=\"1.4\"/></svg><b>" + J.s((float(sp.size()) if sp is Array else J.length_(sp)))) + "</b></span>") if J.t((float(sp.size()) if sp is Array else J.length_(sp))) else "")) + "</div>"))
		pass
	if not L_Screens.win_on() and (J.t((r.get("lastGold") if r is Dictionary else J.g(r, "lastGold"))) or J.t((float(tro.size()) if tro is Array else J.length_(tro)))):
		var _f6 = func(k_1 = null):
			return ((("<span class=\"tro-chip\">" + J.s(J.g(J.gi(L_GameSkillsMarket.TROPHY, k_1), "name"))) + ((" &times;" + J.s(J.gi((r.get("lastTroph") if r is Dictionary else J.g(r, "lastTroph")), k_1))) if J.gt(J.gi((r.get("lastTroph") if r is Dictionary else J.g(r, "lastTroph")), k_1), 1.0) else "")) + "</span>")
		h = (J.s(h) + ((("<p class=\"group-h\">Gold and trophies</p><div class=\"loot-line\">" + J.s(L_UiPanels.gold(((r.get("lastGold") if r is Dictionary else J.g(r, "lastGold")) if J.t((r.get("lastGold") if r is Dictionary else J.g(r, "lastGold"))) else 0.0)))) + J.mc_join(J.mc_map(tro, _f6), "")) + "</div>"))
		pass
	if J.t((float(sp.size()) if sp is Array else J.length_(sp))):
		var _f7 = func(it_2 = null):
			return L_UiPanels.itemCard(it_2, (((("<button class=\"btn small primary\" data-a=\"equip\" data-k=\"" + J.s((it_2.get("u") if it_2 is Dictionary else J.g(it_2, "u")))) + "\">") + ("Swap in" if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), J.g(J.gi(L_GameData.ITEM, (it_2.get("id") if it_2 is Dictionary else J.g(it_2, "id"))), "slot"))) else "Equip")) + "</button>"), true)
		h = (J.s(h) + (("<p class=\"group-h\">Spoils from this room</p><div class=\"items\">" + J.mc_join(J.mc_map(sp, _f7), "")) + "</div>"))
		pass
	return h

static func felledHTML(b = null):
	if (not (b is Array or b is Dictionary or (b and b == b)) or not J.t((b.get("k") if b is Dictionary else J.g(b, "k")))):
		return ""
	var A_ = (J.gi(L_GameGateRules.BOSS_ABIL, (b.get("mv") if b is Dictionary else J.g(b, "mv"))) if J.t((b.get("mv") if b is Dictionary else J.g(b, "mv"))) else (b.get("mv") if b is Dictionary else J.g(b, "mv")))
	var l1 = ((("Felled by " + J.s((J.gi(FELL_DOT, (b.get("dot") if b is Dictionary else J.g(b, "dot"))) if J.t(J.gi(FELL_DOT, (b.get("dot") if b is Dictionary else J.g(b, "dot")))) else "a wound"))) + ".") if J.eq((b.get("k") if b is Dictionary else J.g(b, "k")), "dot") else (((("Felled by " + J.s((b.get("n") if b is Dictionary else J.g(b, "n")))) + "'s ") + ((J.s((A_.get("name") if A_ is Dictionary else J.g(A_, "name"))) + (((((", telegraphed " + J.s((b.get("w") if b is Dictionary else J.g(b, "w")))) + " turn") + ("s" if J.gt((b.get("w") if b is Dictionary else J.g(b, "w")), 1.0) else "")) + " ahead") if J.t((b.get("w") if b is Dictionary else J.g(b, "w"))) else "")) if (A_ is Array or A_ is Dictionary or (A_ and A_ == A_)) else ("critical hit" if J.eq((b.get("k") if b is Dictionary else J.g(b, "k")), "crit") else ("hasted strike" if J.eq((b.get("k") if b is Dictionary else J.g(b, "k")), "haste") else "blow")))) + "."))
	var _f1 = func(k = null):
		return J.gi(FELL_C, k)
	var c = J.mc_filter(((b.get("c") if b is Dictionary else J.g(b, "c")) if J.t((b.get("c") if b is Dictionary else J.g(b, "c"))) else []), _f1)
	var _f2 = func(k_1 = null):
		return J.gi(FELL_C, k_1)
	return (((("<div class=\"felled\"><p class=\"felled-1\">" + J.s(l1)) + "</p>") + ((("<p class=\"felled-2\">" + J.mc_join(J.mc_map(c, _f2), " ")) + "</p>") if J.t((float(c.size()) if c is Array else J.length_(c))) else "")) + "</div>")

static func defeatHTML():
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))):
		return (((((((("<section class=\"win siege-lost\" aria-labelledby=\"h-def\"><h2 class=\"win-h\" id=\"h-def\">Siege &middot; The walls fell</h2><h3 class=\"win-title\">" + ("You left the walls to the living." if J.t((r.get("fled") if r is Dictionary else J.g(r, "fled"))) else (("The living broke through on wave " + J.s(J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0))) + "."))) + "</h3>") + "<p class=\"lede\">") + J.s(((r.get("siegeLoss") if r is Dictionary else J.g(r, "siegeLoss")) if J.t((r.get("siegeLoss") if r is Dictionary else J.g(r, "siegeLoss"))) else ""))) + "</p><div class=\"facts\" title=\"You lose no XP, and none of your dead were lost: they dragged themselves back into the crypts before dawn.\"><span class=\"ok\">No XP lost</span><span class=\"ok\">No minions lost</span></div>") + "<div class=\"btns\"><button class=\"btn primary\" data-a=\"town\">Wait for dawn</button></div>") + J.s(logHTML())) + "</section>")
	var _f1 = func():
		var x = J.gi(((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost")) if J.t((L_GameData.S.get("lost") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lost"))) else []), 0.0)
		return (((((("<div class=\"btns lost-go\"><button class=\"linkbtn\" data-a=\"lostv\" data-k=\"0\" aria-expanded=\"" + J.s(J.eq((L_UiIcons.ui.get("lostV") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lostV")), 0.0))) + "\">") + ("Hide the room" if J.eq((L_UiIcons.ui.get("lostV") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lostV")), 0.0) else "Why did I fall? See the room, turn by turn")) + "</button></div>") + J.s((L_UiLedger.lostHTML(x) if J.eq((L_UiIcons.ui.get("lostV") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "lostV")), 0.0) else ""))) if (((x is Array or x is Dictionary or (x and x == x)) and J.eq((x.get("d") if x is Dictionary else J.g(x, "d")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) and not J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))) else "")
	return ((((((((((((("<section class=\"win\" aria-labelledby=\"h-def\"><h2 class=\"win-h\" id=\"h-def\">Fallen</h2><h3 class=\"win-title\">" + ((("You fell on floor " + J.s((r.get("tw") if r is Dictionary else J.g(r, "tw")))) + " of the Hell Tower.") if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else (("You went down in room " + J.s(J.add((r.get("room") if r is Dictionary else J.g(r, "room")), 1.0))) + "."))) + "</h3>") + J.s(L_Screens.fell_wrap(r, felledHTML((r.get("felled") if r is Dictionary else J.g(r, "felled")))))) + J.s(L_GameStory.stFellHTML(r))) + ((((((((("<div class=\"scar-left\"><p class=\"bad\">The fall left a scar: " + J.s(J.g(J.gi(L_GameScars.SCARS, (r.get("scar") if r is Dictionary else J.g(r, "scar"))), "name"))) + ".</p><p class=\"dim\">Bane: ") + J.s(L_GameScars.scarLine({"k": (r.get("scar") if r is Dictionary else J.g(r, "scar"))}, "bane"))) + "</p><p class=\"dim\">Boon: ") + J.s(L_GameScars.scarLine({"k": (r.get("scar") if r is Dictionary else J.g(r, "scar"))}, "boon"))) + "</p>") + ("<p class=\"bad\">You already carry five: choose on the Gear page.</p>" if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "scarP")) else "")) + "</div>") if (((L_GameScars.SCAR_ON is Array or L_GameScars.SCAR_ON is Dictionary or (L_GameScars.SCAR_ON and L_GameScars.SCAR_ON == L_GameScars.SCAR_ON)) and J.t((r.get("scar") if r is Dictionary else J.g(r, "scar")))) and J.t(J.gi(L_GameScars.SCARS, (r.get("scar") if r is Dictionary else J.g(r, "scar"))))) else "")) + J.s(J.fcall(_f1, []))) + "<div class=\"facts\" title=\"Loot from rooms already cleared is kept. This room's spoils are lost and you lose some XP. Your army carried you out and bound itself back together.\"><span class=\"ok\">Earlier loot kept</span><span class=\"bad\">Room spoils lost</span><span class=\"bad\">&minus;XP</span><span class=\"ok\">Army intact</span></div>") + "<div class=\"btns\"><button class=\"btn primary\" data-a=\"town\">Return to the gate</button>") + ("<button class=\"btn\" data-a=\"retry\" title=\"Retry starts this room over as it began: the same foes at full strength, you and your army as you entered. No watch is spent; the XP loss stands.\">Retry the room<kbd>R</kbd></button>" if J.t(L_GameRuns.canRetry()) else "")) + "</div>") + ("<p class=\"u-sub\">Same foes &middot; no watch spent</p>" if J.t(L_GameRuns.canRetry()) else ("<p class=\"u-sub\">A Trial room cannot be retried: its score counts every attempt.</p>" if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) else ""))) + J.s(logHTML())) + "</section>")

static func keysHTML():
	var _f1 = func(k = null, t = null):
		return (((("<div class=\"kr\"><kbd>" + J.s(k)) + "</kbd><span>") + J.s(t)) + "</span></div>")
	var row = _f1
	var _f2 = func(k_1 = null):
		return J.gi(ORDER_KEY, k_1)
	var _f3 = func(k_2 = null):
		return J.fcall(row, [J.gi(ORDER_KEY, k_2), J.g(J.gi(L_GameFaithStory.CMDS, k_2), "name")])
	var _f4 = func(k_3 = null):
		return J.fcall(row, [J.g(L_GameBrew.drinkDef(k_3), "key"), J.g(L_GameBrew.drinkDef(k_3), "name")])
	return ((((((((((((((((((((("<div class=\"keys-ov\" role=\"dialog\" aria-modal=\"true\" aria-label=\"Keyboard shortcuts\"><div class=\"win keys-win\"><div class=\"kh\"><h2>Keyboard shortcuts</h2><button class=\"btn small\" data-a=\"keys\">Close<kbd>Esc</kbd></button></div>" + "<h3>In town</h3>") + J.s(J.fcall(row, ["1-5", "Switch homes: the Valley, the Army, the Necropolis, the Hero, the Ledger"]))) + J.s(J.fcall(row, ["Shift+1-9", "Switch pages inside a home"]))) + J.s(J.fcall(row, ["Esc", "Back to the gate list, cancel a rename or a confirm"]))) + "<h3>Between rooms</h3>") + J.s(J.fcall(row, ["1-4", "Pick a door"]))) + J.s(J.fcall(row, ["Space", "Raise the best"]))) + "<h3>In battle</h3>") + J.s(J.fcall(row, ["1", "Strike"]))) + J.s(J.fcall(row, ["2", "Soul Siphon"]))) + J.s(J.fcall(row, ["3", "Bone Ward"]))) + J.s(J.fcall(row, ["4-9", "Your skills"]))) + J.s(J.fcall(row, ["R", "Ultimate"]))) + J.s(J.fcall(row, ["[ ]", "Change target"]))) + J.mc_join(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [L_GameFaithStory.CMDS]), _f2), _f3), "")) + J.s(J.fcall(row, ["G", "Guard (uses your turn)"]))) + J.mc_join(J.mc_map(L_GameBrew.DRINK_IDS, _f4), "")) + "<h3>After a fall</h3>") + J.s(J.fcall(row, ["R", "Retry the room"]))) + J.s(J.fcall(row, ["?", "Show or hide this list"]))) + "</div></div>")

static func siegeHTML():
	var di = L_GamePhasesTown.siegeGate()
	var _P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var pk = L_GamePhasesTown.siegePerks()
	var away = L_GameSkillsMarket.raidN()
	var g = L_GamePhasesTown.sg()
	var t = L_GameSiege2.siegeTier()
	var burn = L_GameSiege2.siegeBurnPick(t)
	var _f1 = func(x = null):
		return ((((((("<li" + (" class=\"bad\"" if J.eq((x.get("k") if x is Dictionary else J.g(x, "k")), burn) else "")) + "><b>") + J.s((x.get("name") if x is Dictionary else J.g(x, "name")))) + "</b>: ") + J.s((x.get("t") if x is Dictionary else J.g(x, "t")))) + (" &middot; burnt tonight" if J.eq((x.get("k") if x is Dictionary else J.g(x, "k")), burn) else "")) + "</li>")
	return (((((((((((((((((((((((((("<section class=\"win siege-intro\" aria-labelledby=\"h-siege\"><h2 class=\"win-h\" id=\"h-siege\">Siege &middot; Night of day " + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + "</h2><h3 class=\"win-title\">The living are at the walls</h3>") + "<p class=\"lede\">Torches on the hill road. The Inquisition leads the town's militia.</p>") + "<div class=\"facts\" title=\"Between waves you heal as between rooms; nothing can be raised until the last wave falls. On home ground your downed minions never shatter. Fleeing counts as a defeat.\"><span class=\"") + ("bad" if J.gt(t, 1.0) else "")) + "\" title=\"") + J.s(J.g(J.gi(L_GameSiege2.STIERS, (J.n(t) - 1.0)), "rule"))) + "\">Tier ") + J.s(t)) + ": ") + J.s(J.g(J.gi(L_GameSiege2.STIERS, (J.n(t) - 1.0)), "name"))) + "</span><span>") + J.s(L_GameSiege2.siegeRooms(t))) + " waves</span><span>Lv ") + J.s(L_GamePhasesTown.siegeLvl())) + "</span><span>Like the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, di), "name"))) + "</span><span>No raising until the end</span><span class=\"ok\">Minions never shatter</span><span class=\"bad\">Fleeing = defeat</span></div>") + "<p class=\"group-h\">Your buildings</p>") + ((("<ul class=\"siege-perks\">" + J.mc_join(J.mc_map(pk, _f1), "")) + "</ul>") if J.t((float(pk.size()) if pk is Array else J.length_(pk))) else "<p class=\"q-note\">No building lends you its strength tonight.</p>")) + ((("<p class=\"q-note bad\">The " + J.s(J.g(J.gi(L_GamePhasesTown.BUILD, (g.get("dmg") if g is Dictionary else J.g(g, "dmg"))), "name"))) + " still lies in ruins and gives nothing.</p>") if J.t((g.get("dmg") if g is Dictionary else J.g(g, "dmg"))) else "")) + ((("<p class=\"q-note\">" + J.s(away)) + " of your dead marched on a raid tonight and are not on the walls.</p>") if (away is Array or away is Dictionary or (away and away == away)) else "")) + "<div class=\"facts\" title=\"Hold, and the town pays: gold, bone dust and a piece of gear. Fall, and they burn one of your buildings until you repair it.\"><span class=\"ok\">Hold: gold, dust, gear</span><span class=\"bad\">Fall: a building burns</span></div>") + J.s(siegeChoiceHTML())) + "<div class=\"btns\"><button class=\"btn primary\" data-a=\"siegego\">Man the walls</button></div></section>") + J.s(L_UiArmy.armyHTML()))

static func siegeChoiceHTML():
	var g = L_GamePhasesTown.sg()
	var gb = ([] if J.t((g.get("dmg") if g is Dictionary else J.g(g, "dmg"))) else L_GamePhasesTown.guardable())
	var pool = L_GamePhasesTown.wallPool()
	var w = ((g.get("wall") if g is Dictionary else J.g(g, "wall")) if J.t((g.get("wall") if g is Dictionary else J.g(g, "wall"))) else [])
	var _f1 = func(a = null, k = null, t = null, on = null, dis = null):
		return (((((((((((("<button class=\"btn small" + (" primary" if (on is Array or on is Dictionary or (on and on == on)) else "")) + "\" data-a=\"") + J.s(a)) + "\" data-k=\"") + J.s(k)) + "\" aria-pressed=\"") + J.s(on)) + "\"") + (" disabled" if (dis is Array or dis is Dictionary or (dis and dis == dis)) else "")) + ">") + J.s(t)) + "</button>")
	var chip = _f1
	var rd = L_GameSiege2.siegeRoad()
	var _f2 = func(k_1 = null):
		return J.fcall(chip, ["sroad", k_1, (J.s(J.g(J.gi(L_GameSiege2.ROADS, k_1), "name")) + (((" &middot; +" + J.s(L_GamePhasesTown.b100((J.n(J.g(J.gi(L_GameSiege2.ROADS, k_1), "pay")) - 1.0)))) + "%") if J.gt(J.g(J.gi(L_GameSiege2.ROADS, k_1), "pay"), 1.0) else "")), J.eq(rd, k_1)])
	var _f3 = func(k_2 = null):
		return J.fcall(chip, ["sguard", k_2, ((J.s(J.g(J.gi(L_GamePhasesTown.BUILD, k_2), "name")) + " &middot; Lv ") + J.s(L_GamePhasesTown.blRaw(k_2))), J.eq((g.get("guard") if g is Dictionary else J.g(g, "guard")), k_2)])
	var _f4 = func(m = null):
		var _t5 = (not J.mc_includes(w, (m.get("uid") if m is Dictionary else J.g(m, "uid"))))
		return J.fcall(chip, ["swall", (m.get("uid") if m is Dictionary else J.g(m, "uid")), ((J.s((m.get("nick") if m is Dictionary else J.g(m, "nick"))) + " &middot; Lv ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))), J.mc_includes(w, (m.get("uid") if m is Dictionary else J.g(m, "uid"))), (J.ge((float(w.size()) if w is Array else J.length_(w)), L_GamePhasesTown.SIEGE_WALL) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)])
	return ((((((("<p class=\"group-h\">Hold the wall</p><p class=\"u-sub" + (" bad" if (rd is String and rd == "all") else "")) + "\">") + J.s(J.g(J.gi(L_GameSiege2.ROADS, rd), "desc"))) + "</p>") + ("" if (rd is String and rd == "all") else (("<div class=\"chips siege-roads\">" + J.mc_join(J.mc_map(L_GameSiege2.ROAD_IDS, _f2), "")) + "</div>"))) + ((("<p class=\"group-h\">Guard a building</p><p class=\"u-sub\" title=\"If the walls fall, the living cannot burn the building you guard; they fire another, or take gold if none is left.\">Spared if the walls fall</p><div class=\"chips\">" + J.mc_join(J.mc_map(gb, _f3), "")) + "</div>") if J.t((float(gb.size()) if gb is Array else J.length_(gb))) else "")) + ((((((((("<p class=\"group-h\">On the wall &middot; " + J.s((float(w.size()) if w is Array else J.length_(w)))) + "/") + J.s(L_GamePhasesTown.SIEGE_WALL)) + "</p><p class=\"u-sub\" title=\"Up to ") + J.s(L_GamePhasesTown.SIEGE_WALL)) + " minions from the Reserve fight this siege in your front row, then go back to the Reserve.\">Reserve minions in your front row, tonight only</p><div class=\"chips\">") + J.mc_join(J.mc_map(pool, _f4), "")) + "</div>") if J.t((float(pool.size()) if pool is Array else J.length_(pool))) else ""))

static func armyLineHTML(m = null, can = null):
	var town = (can if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
	var P_ = ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else [])
	var fl = L_GameArmy.mfFlags(m)
	var h = "<div class=\"u-sub m-charm\">"
	h = (J.s(h) + (((((((("<span class=\"kit\" title=\"" + J.s(L_GameKits.echoTxt(J.g((m.get("charm") if m is Dictionary else J.g(m, "charm")), "k")))) + (" (x1.5: its kind is Ledgered)" if J.gt(L_GameArmy.charmV((m.get("charm") if m is Dictionary else J.g(m, "charm"))), L_GameArmy.CHARM_K) else "")) + "\">") + J.s(L_GameArmy.charmName((m.get("charm") if m is Dictionary else J.g(m, "charm"))))) + " <span class=\"dim\">from ") + J.s(L_GamePhasesTown.cleanText(J.g((m.get("charm") if m is Dictionary else J.g(m, "charm")), "src")))) + "</span></span>") if J.t((m.get("charm") if m is Dictionary else J.g(m, "charm"))) else "<span class=\"dim\">No charm</span>"))
	if ((town is Array or town is Dictionary or (town and town == town)) and (J.t((float(P_.size()) if P_ is Array else J.length_(P_))) or J.t((m.get("charm") if m is Dictionary else J.g(m, "charm"))))):
		var _f1 = func(c = null, i = null):
			return (((((((("<option value=\"" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "|") + J.s(i)) + "\">") + J.s(L_GameArmy.charmName(c))) + " (") + J.s(L_GamePhasesTown.cleanText((c.get("src") if c is Dictionary else J.g(c, "src"))))) + ")</option>")
		h = (J.s(h) + (((((((" <select class=\"ch-sel\" data-a=\"charm\" aria-label=\"Charm for " + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + "\"><option value=\"\">") + ("Change charm" if J.t((m.get("charm") if m is Dictionary else J.g(m, "charm"))) else "Give a charm")) + "</option>") + J.mc_join(J.mc_map(P_, _f1), "")) + ((("<option value=\"" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "|x\">Take it off</option>") if J.t((m.get("charm") if m is Dictionary else J.g(m, "charm"))) else "")) + "</select>"))
		pass
	if J.t((m.get("kills") if m is Dictionary else J.g(m, "kills"))):
		h = (J.s(h) + (((" &middot; <span>Kills " + J.s((m.get("kills") if m is Dictionary else J.g(m, "kills")))) + (" (named in the Ledger)" if J.t((m.get("nl") if m is Dictionary else J.g(m, "nl"))) else "")) + "</span>"))
		pass
	if (J.t((m.get("spec") if m is Dictionary else J.g(m, "spec"))) and J.t(J.gi(L_GameArmy.SPECS, (m.get("spec") if m is Dictionary else J.g(m, "spec"))))):
		h = (J.s(h) + ((((" &middot; <span class=\"kit\" title=\"" + J.s(J.g(J.gi(L_GameArmy.SPECS, (m.get("spec") if m is Dictionary else J.g(m, "spec"))), "desc"))) + "\">") + J.s(J.g(J.gi(L_GameArmy.SPECS, (m.get("spec") if m is Dictionary else J.g(m, "spec"))), "name"))) + "</span>"))
		pass
	if ((J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "hexer") and not J.t(L_GameArmy.hexOn(m))) and J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), m)):
		h = (J.s(h) + ((" &middot; <span class=\"dim\" title=\"At most one hexer for every " + J.s(L_GameArmy.HEX_PER)) + " army places brings its conditions\">Crowded</span>"))
		pass
	if (J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), L_GameArmy.MA_AT) and J.t(J.gi(L_GameArmy.ACTIVES, (m.get("role") if m is Dictionary else J.g(m, "role"))))):
		h = (J.s(h) + ((((" &middot; <span class=\"kit\" title=\"" + J.s(J.g(J.gi(L_GameArmy.ACTIVES, (m.get("role") if m is Dictionary else J.g(m, "role"))), "desc"))) + "\">Active: ") + J.s(J.g(J.gi(L_GameArmy.ACTIVES, (m.get("role") if m is Dictionary else J.g(m, "role"))), "name"))) + "</span>"))
		pass
	h = (J.s(h) + "</div>")
	if J.t((float(fl.size()) if fl is Array else J.length_(fl))):
		var _f2 = func(f = null):
			return ((((("<span class=\"kit\" title=\"" + J.s(J.gi(L_GameArmy.MINION_FLAG, f))) + "\">") + J.s(J.gi(J.mc_split(J.gi(L_GameData.FLAGS, f), ":"), 0.0))) + "</span>: ") + J.s(J.gi(L_GameArmy.MINION_FLAG, f)))
		h = (J.s(h) + (("<div class=\"u-sub m-mf\">" + J.mc_join(J.mc_map(fl, _f2), "<br>")) + "</div>"))
		pass
	return h

static func nameLinesHTML():
	var L_ = ((L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines")) if J.call_static("Array", "isArray", [(L_GameData.S.get("nameLines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nameLines"))]) else [])
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return (((((("<p class=\"q-note\">A minion that takes " + J.s(L_GameArmy.NAME_AT)) + " lives has its name written into the Ledger: +") + J.s(J.m_round((J.n(L_GameArmy.NAME_K) * 100.0)))) + "% HP and attack for every minion of its role, for good (") + J.s(L_GameArmy.NAME_MAX)) + " names at most).</p>")
	var _f1 = func(l = null):
		var w = L_GameStory.stNameWhere((l.get("name") if l is Dictionary else J.g(l, "name")))
		return ((((((("<b>" + J.s(L_GamePhasesTown.cleanText((l.get("name") if l is Dictionary else J.g(l, "name"))))) + "</b> <span class=\"dim\">(") + J.s(J.g(J.gi(L_GameData.ROLES, (l.get("role") if l is Dictionary else J.g(l, "role"))), "label"))) + ", day ") + J.s((l.get("day") if l is Dictionary else J.g(l, "day")))) + ((", " + J.s(w)) if (w is Array or w is Dictionary or (w and w == w)) else "")) + ")</span>")
	return (((((("<p class=\"group-h\">Names in the Ledger &middot; " + J.s((float(L_.size()) if L_ is Array else J.length_(L_)))) + "/") + J.s(L_GameArmy.NAME_MAX)) + "</p><p class=\"u-sub\">") + J.mc_join(J.mc_map(L_, _f1), ", ")) + "</p>")

static func maBtnsHTML():
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return ""
	var _f1 = func(m = null):
		var _t2 = (J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), L_GameArmy.MA_AT) if J.t(J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)) else J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0))
		return (J.gi(L_GameArmy.ACTIVES, (m.get("role") if m is Dictionary else J.g(m, "role"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var L_ = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return ""
	var _f3 = func(m_1 = null):
		var ok = L_GameArmy.canActive(m_1)
		var _t5 = L_GameArmy.maUses(m_1)
		var _t6 = J.gi((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "maU") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "maU")) else {}), (m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))
		var left = (J.n(_t5) - J.n((_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else 0.0)))
		return (((((((((((((("<button class=\"btn small" + ("" if (ok is Array or ok is Dictionary or (ok and ok == ok)) else " dim")) + "\" data-a=\"act\" data-k=\"ma:") + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))) + "\" title=\"") + J.s(J.g(J.gi(L_GameArmy.ACTIVES, (m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role"))), "desc"))) + " Uses your action.") + "\"") + ("" if (ok is Array or ok is Dictionary or (ok and ok == ok)) else " disabled")) + ">") + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + ": ") + J.s(J.g(J.gi(L_GameArmy.ACTIVES, (m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role"))), "name"))) + ((" &times;" + J.s(left)) if J.gt(left, 1.0) else "")) + "</button>")
	return (("<div class=\"ma-row\" role=\"group\" aria-label=\"Elder actives\">" + J.mc_join(J.mc_map(L_, _f3), "")) + "</div>")

static func titleHTML():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _t2 = (J.gt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0) if J.t(J.gt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)) else J.gt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), 1.0))
	var _t3 = _t2
	if not (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)):
		var _t4 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
		_t3 = (J.length_(J.call_static("Object", "keys", [J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr")])) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var live = _t3
	var _t5 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
	var cl = J.length_(J.call_static("Object", "keys", [(_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else {})]))
	var pages = (((("<button class=\"ts-page primary\" data-a=\"titlego\"><b>" + ("Go on" if (live is Array or live is Dictionary or (live and live == live)) else "Open the Ledger")) + "</b><span>") + (((((((((("Day " + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + " &middot; Level ") + J.s((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")))) + " &middot; ") + J.s(cl)) + " ") + ("gate" if (cl is float and cl == 1.0) else "gates")) + " cleared") + ((" &middot; " + J.s(L_GameModes.modeLabel(L_GameData.S))) if J.t(L_GameModes.modeLabel(L_GameData.S)) else "")) if (live is Array or live is Dictionary or (live and live == live)) else "A new book, a first page")) + "</span></button>")
	var i = 1.0
	var _first6 = true
	while true:
		if not _first6:
			i = J.n(i) + 1.0
			pass
		_first6 = false
		if not (J.le(i, L_GamePlayer.SLOTS_N)):
			break
		var g = L_GamePlayer.slotRead(i)
		var d = ((g.get("data") if g is Dictionary else J.g(g, "data")) if (g is Array or g is Dictionary or (g and g == g)) else g)
		if not (d is Array or d is Dictionary or (d and d == d)):
			continue
			pass
		pages = (J.s(pages) + ((((((((("<button class=\"ts-page\" data-a=\"titleslot\" data-k=\"" + J.s(i)) + "\"><b>") + (("Press again to open slot " + J.s(i)) if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("sl" + J.s(i))) else ("Slot " + J.s(i)))) + "</b><span>Day ") + J.s((d.get("day") if d is Dictionary else J.g(d, "day")))) + " &middot; Level ") + J.s(J.g((d.get("player") if d is Dictionary else J.g(d, "player")), "lvl"))) + ((" &middot; " + J.s(L_GameModes.modeLabel(d))) if J.t(L_GameModes.modeLabel(d)) else "")) + "</span></button>"))
		pass
	if (live is Array or live is Dictionary or (live and live == live)):
		pages = (J.s(pages) + "<button class=\"ts-page\" data-a=\"titlenew\"><b>A new book</b><span>Begin again (Ledger, New game)</span></button>")
		pass
	return ((((("<section class=\"title-screen\" aria-labelledby=\"h-ts\">" + ("" if J.t((L_Scenes.VIEW.get("nobg") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "nobg"))) else (("<div class=\"ts-art\" aria-hidden=\"true\"><svg viewBox=\"0 0 1600 900\" preserveAspectRatio=\"xMidYMax slice\">" + J.s(L_Scenes.scTitle())) + "</svg></div>"))) + "<div class=\"ts-body\"><div class=\"ts-head\"><h2 class=\"ts-name\" id=\"h-ts\">Ledger of the Dead</h2><p class=\"ts-sub\">The chapel drowned. The book did not.</p></div><div class=\"ts-low\"><div class=\"ts-pages\">") + J.s(pages)) + "</div>") + "<p class=\"ts-foot\">Press Enter to go on.</p></div></div></section>")

static func lanternHTML():
	if (not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON)) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return ""
	var n = J.length_((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "lantern")) else []))
	var L_ = L_GameSpirit.spellsL()
	if (((not (n is Array or n is Dictionary or (n and n == n)) and not J.t((float(L_.size()) if L_ is Array else J.length_(L_)))) and J.lt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 5.0)) and not J.t(L_UiPanels.psDoorBtn())):
		return ""
	var why = L_GameSpirit.spellWhy()
	var _f1 = func(k = null, i = null):
		var K = L_GameSpirit.spellKit(k)
		var p = L_GameSpirit.spiritParse(k)
		return (((((((("<button class=\"btn small spell\" data-a=\"spell\" data-k=\"" + J.s(i)) + "\" title=\"") + J.s(J.g(J.gi(L_GameSpirit.SPELL, K), "d"))) + " Free: no mana, no turn; one a room.\"") + (" disabled" if (why is Array or why is Dictionary or (why and why == why)) else "")) + ">") + J.s((p.get("n") if p is Dictionary else J.g(p, "n")))) + "</button>")
	return ((((((("<div class=\"btns sp-row\"><span class=\"lantern\" title=\"Spirits of failed raises ride here until you are home. A run that falls loses them.\">Lantern " + J.s(n)) + "/") + J.s(L_GameSpirit.lanternCap())) + "</span>") + J.mc_join(J.mc_map(L_, _f1), "")) + J.s(L_UiPanels.psDoorBtn())) + "</div>")

static var _RE0 = J.re("[.!?]$", "")
