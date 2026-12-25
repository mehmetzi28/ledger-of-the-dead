# Translated from src/ui-town.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiTown
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameAppr = preload("res://game/game_appr.gd")
const L_GameBoard = preload("res://game/game_board.gd")
const L_GameBrew = preload("res://game/game_brew.gd")
const L_GameCrypt = preload("res://game/game_crypt.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameDread = preload("res://game/game_dread.gd")
const L_GameGarden = preload("res://game/game_garden.gd")
const L_GameKits = preload("res://game/game_kits.gd")
const L_GameLines = preload("res://game/game_lines.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePhyl = preload("res://game/game_phyl.gd")
const L_GamePit = preload("res://game/game_pit.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GamePurse = preload("res://game/game_purse.gd")
const L_GameResearch = preload("res://game/game_research.gd")
const L_GameRivalTrials = preload("res://game/game_rival_trials.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameSiege2 = preload("res://game/game_siege2.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameSpirit = preload("res://game/game_spirit.gd")
const L_GameSpokes = preload("res://game/game_spokes.gd")
const L_GameTown2 = preload("res://game/game_town2.gd")
const L_GameVillages = preload("res://game/game_villages.gd")
const L_GameWorkshop = preload("res://game/game_workshop.gd")
const L_GameWx = preload("res://game/game_wx.gd")
const L_Screens = preload("res://game/screens.gd")
const L_UiHero = preload("res://game/ui_hero.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
const L_UiPanels = preload("res://game/ui_panels.gd")
@warning_ignore_restore("shadowed_global_identifier")

static var TOWN_PLAN = null
static var TP_PAGE = null

static func _top():
	TOWN_PLAN = J.data("ui_town", "TOWN_PLAN")
	TP_PAGE = {"market": "market", "pit": "pit", "stair": "crypt"}

static func tpBadge(k = null):
	if J.t(J.gi(L_GamePhasesTown.BUILD, k)):
		var c = L_GamePhasesTown.buildCost(k)
		if (((((not J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k)) and (c is Array or c is Dictionary or (c and c == c))) and J.t(L_GameTown2.buildReady(k))) and J.ge(J.g(L_GameData.S, "gold"), (c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0)))) and J.ge((L_GameData.S.get("dust") if J.t(L_GameData.S.get("dust")) else 0.0), (c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0)))):
			return "You can build here"
		var _f1 = func(p = null):
			var g = L_GameGarden.gGrowth(p)
			return ((not J.t((g.get("rot") if g is Dictionary else J.g(g, "rot")))) if J.t(J.ge((g.get("lv") if g is Dictionary else J.g(g, "lv")), 2.0)) else J.ge((g.get("lv") if g is Dictionary else J.g(g, "lv")), 2.0))
		if ((((k is String and k == "embalm") and J.eq(J.typeof_(J.fv(L_GameGarden.gardenOpen)), "function")) and J.t(L_GameGarden.gardenOpen())) and J.mc_some(L_GameGarden.gardenL(), _f1)):
			return "A body is ripe in the garden"
		return ""
	if (k is String and k == "market"):
		var _f2 = func(_c_1 = null, i = null):
			return L_GameBrew.commCan(i)
		return ("A commission is ready" if (((J.t(L_GameData.S.get("comm")) and J.call_static("Array", "isArray", [J.g(L_GameData.S.get("comm"), "list")])) and J.eq(J.g(L_GameData.S.get("comm"), "week"), L_GameBrew.weekOf(L_GameData.S.get("day")))) and J.mc_some(J.g(L_GameData.S.get("comm"), "list"), _f2)) else "")
	if (k is String and k == "pit"):
		return ("A bout is open today" if ((((L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON)) and J.t(L_GamePit.pitOpen())) and not J.t(L_GamePit.pitFoughtToday())) and J.t(L_GamePit.pitOpp())) else "")
	if (k is String and k == "stair"):
		return (("A raid comes tonight" if J.le(J.g(L_GameData.S.get("crypt"), "next"), L_GameData.S.get("day")) else "A raid comes tomorrow") if ((((L_GameCrypt.CRYPT_ON is Array or L_GameCrypt.CRYPT_ON is Dictionary or (L_GameCrypt.CRYPT_ON and L_GameCrypt.CRYPT_ON == L_GameCrypt.CRYPT_ON)) and J.t(L_GameCrypt.cryptOpen())) and J.t(L_GameData.S.get("crypt"))) and J.le(J.g(L_GameData.S.get("crypt"), "next"), J.add(L_GameData.S.get("day"), 1.0))) else "")
	return ""

static func tpOpen(k = null):
	return (L_GameTown2.bOpen(k) if J.t(J.gi(L_GamePhasesTown.BUILD, k)) else (L_GamePhasesTown.townOpen() if (k is String and k == "market") else ((not not ((L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON)) and J.t(L_GamePit.pitOpen()))) if (k is String and k == "pit") else ((not not ((L_GameCrypt.CRYPT_ON is Array or L_GameCrypt.CRYPT_ON is Dictionary or (L_GameCrypt.CRYPT_ON and L_GameCrypt.CRYPT_ON == L_GameCrypt.CRYPT_ON)) and J.t(L_GameCrypt.cryptOpen()))) if (k is String and k == "stair") else false))))

static func tpLabel(k = null):
	var B = J.gi(L_GamePhasesTown.BUILD, k)
	var b = tpBadge(k)
	if not (B is Array or B is Dictionary or (B and B == B)):
		return (("The market square" if (k is String and k == "market") else ("The Bone Pit" if (k is String and k == "pit") else "The crypt beneath")) + ((", " + J.mc_toLowerCase(b)) if (b is Array or b is Dictionary or (b and b == b)) else ""))
	var lv = L_GamePhasesTown.blRaw(k)
	var st = ("burnt in the siege" if J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k) else ("upkeep unpaid" if (J.t(L_GameData.S.get("unpaid")) and J.t(J.gi(L_GameData.S.get("unpaid"), k))) else ("" if (lv is Array or lv is Dictionary or (lv and lv == lv)) else "not built yet")))
	return ((((J.s((B.get("name") if B is Dictionary else J.g(B, "name"))) + ", level ") + J.s(lv)) + ((", " + J.s(st)) if (st is Array or st is Dictionary or (st and st == st)) else "")) + ((", " + J.mc_toLowerCase(b)) if (b is Array or b is Dictionary or (b and b == b)) else ""))

static func buildHTML():
	return L_Screens.town_html()   # B2

static func bldRow(k_2 = null, so = null):   # one building's card (buildHTML's list)
	var B = J.gi(L_GamePhasesTown.BUILD, k_2)
	var lv_1 = L_GamePhasesTown.blRaw(k_2)
	var dmg_1 = J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k_2)
	var c_1 = L_GamePhasesTown.buildCost(k_2)
	var can_1 = (J.ge((L_GameData.S.get("dust") if J.t(L_GameData.S.get("dust")) else 0.0), (c_1[1] if c_1 is Array and c_1.size() > 1 else J.gi(c_1, 1.0))) if J.t((J.ge(J.g(L_GameData.S, "gold"), (c_1[0] if c_1 is Array and c_1.size() > 0 else J.gi(c_1, 0.0))) if (c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)) else c_1)) else (J.ge(J.g(L_GameData.S, "gold"), (c_1[0] if c_1 is Array and c_1.size() > 0 else J.gi(c_1, 0.0))) if (c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)) else c_1))
	var _f8 = func(i = null):
		return ((("<div class=\"u-sub\">" + J.s((B.get("desc") if B is Dictionary else J.g(B, "desc")))) + "</div>") if J.lt(i, 0.0) else L_UiPanels.detl(("b" + J.s(k_2)), J.mc_slice((B.get("desc") if B is Dictionary else J.g(B, "desc")), 0.0, J.add(i, 1.0)), (B.get("desc") if B is Dictionary else J.g(B, "desc")), "u-sub"))
	return ((((((((((((((((("<div class=\"tt-row bld" + (" b-dmg" if (dmg_1 is Array or dmg_1 is Dictionary or (dmg_1 and dmg_1 == dmg_1)) else "")) + "\"><div><h4>") + J.s((B.get("name") if B is Dictionary else J.g(B, "name")))) + " <span class=\"u-tag\">Level ") + J.s(lv_1)) + "/") + J.s(L_GamePhasesTown.BUILD_MAX)) + "</span>") + (" <span class=\"u-tag bad\">Damaged</span>" if (dmg_1 is Array or dmg_1 is Dictionary or (dmg_1 and dmg_1 == dmg_1)) else "")) + "</h4>") + J.s(J.fcall(_f8, [J.mc_indexOf((B.get("desc") if B is Dictionary else J.g(B, "desc")), ". ")]))) + "") + (((("<div class=\"u-sub b-now\">Now: " + J.s(("nothing until it is repaired" if (dmg_1 is Array or dmg_1 is Dictionary or (dmg_1 and dmg_1 == dmg_1)) else J.mcall(B, "now", [lv_1])))) + ".</div>") + ((("<div class=\"u-sub b-siege\">Siege: " + J.s(("nothing until it is repaired" if (dmg_1 is Array or dmg_1 is Dictionary or (dmg_1 and dmg_1 == dmg_1)) else J.mcall(J.gi(L_GamePhasesTown.SIEGE_PERK, k_2), "t", [lv_1])))) + ".</div>") if ((so is Array or so is Dictionary or (so and so == so)) and J.t(J.gi(L_GamePhasesTown.SIEGE_PERK, k_2))) else "")) if (lv_1 is Array or lv_1 is Dictionary or (lv_1 and lv_1 == lv_1)) else "")) + "</div>") + ("<span class=\"u-tag bad\">Repair first</span>" if (dmg_1 is Array or dmg_1 is Dictionary or (dmg_1 and dmg_1 == dmg_1)) else ("<span class=\"u-tag\">Level 4 waits for the Throne of Ash</span>" if ((c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)) and not J.t(L_GameTown2.buildReady(k_2))) else (((((((((("<button class=\"btn small primary\" data-a=\"build\" data-k=\"" + J.s(k_2)) + "\"") + ("" if (can_1 is Array or can_1 is Dictionary or (can_1 and can_1 == can_1)) else " disabled")) + ">") + ("Upgrade" if (lv_1 is Array or lv_1 is Dictionary or (lv_1 and lv_1 == lv_1)) else "Build")) + " &middot; ") + J.s(L_UiPanels.gold((c_1[0] if c_1 is Array and c_1.size() > 0 else J.gi(c_1, 0.0))))) + ((" + " + J.s(L_UiPanels.dust((c_1[1] if c_1 is Array and c_1.size() > 1 else J.gi(c_1, 1.0))))) if J.t((c_1[1] if c_1 is Array and c_1.size() > 1 else J.gi(c_1, 1.0))) else "")) + "</button>") if (c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)) else "<span class=\"u-tag ok\">Complete</span>")))) + "</div>") + J.s(bldExtra(k_2)))

static func bldExtra(k = null):
	if not J.t(L_GamePhasesTown.blRaw(k)):
		return ""
	var h = L_GameDread.upkeepLine(k)
	if J.t(J.gi(L_GameTown2.SPEC, k)):
		var _f1 = func(lv = null):
			var _t2 = (J.gi(L_GameData.S.get("spec"), k) if J.t(L_GameData.S.get("spec")) else L_GameData.S.get("spec"))
			return (J.gi(J.gi(L_GameData.S.get("spec"), k), lv) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		var _f3 = func(lv_1 = null):
			return ((("<b>" + J.s(L_GameTown2.specName(k, lv_1, J.gi(J.gi(L_GameData.S.get("spec"), k), lv_1)))) + "</b>: ") + J.s(J.gi(J.gi(J.gi(J.gi(L_GameTown2.SPEC, k), lv_1), (0.0 if J.eq(J.gi(J.gi(L_GameData.S.get("spec"), k), lv_1), "a") else 1.0)), 1.0)))
		var done = J.mc_map(J.mc_filter([3.0, 5.0], _f1), _f3)
		if J.t((float(done.size()) if done is Array else J.length_(done))):
			h = (J.s(h) + (("<div class=\"u-sub b-now\">" + J.mc_join(done, " ")) + "</div>"))
		for lv_2 in J.iter(L_GameTown2.specPend(k)):
			var _f4 = func(c = null, i = null):
				return (((((((((("<button class=\"btn small\" data-a=\"spec\" data-k=\"" + J.s(k)) + "|") + J.s(lv_2)) + "|") + J.s(c)) + "\" title=\"") + J.s(J.gi(J.gi(J.gi(J.gi(L_GameTown2.SPEC, k), lv_2), i), 1.0))) + "\">") + J.s(J.gi(J.gi(J.gi(J.gi(L_GameTown2.SPEC, k), lv_2), i), 0.0))) + "</button>")
			var _f5 = func(x = null):
				return ((("<b>" + J.s((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)))) + "</b>: ") + J.s((x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0))))
			h = (J.s(h) + ((((((("<p class=\"q-note\">Level " + J.s(lv_2)) + ": choose a specialization. It is final for this cycle.</p><div class=\"btns\">") + J.mc_join(J.mc_map(["a", "b"], _f4), "")) + "</div>") + "<p class=\"u-sub\">") + J.mc_join(J.mc_map(J.gi(J.gi(L_GameTown2.SPEC, k), lv_2), _f5), " ")) + "</p>"))
	if ((k is String and k == "library") and (J.t(L_GameAppr.apprOpen()) or (L_GameResearch.RESEARCH_ON is Array or L_GameResearch.RESEARCH_ON is Dictionary or (L_GameResearch.RESEARCH_ON and L_GameResearch.RESEARCH_ON == L_GameResearch.RESEARCH_ON)))):
		h = (J.s(h) + "<p class=\"u-sub\">Apprentices and research: <button class=\"linkbtn\" data-a=\"tab\" data-k=\"library\">the Library page</button>.</p>")
	if ((k is String and k == "library") and J.ge(L_GamePhasesTown.bl("library"), 2.0)):
		var c_1 = L_GameTown2.respecCost()
		var rd = L_GameTown2.respecReady()
		var conf = J.eq(L_UiIcons.ui.get("confirm"), "respec")
		h = (J.s(h) + (((((((("<div class=\"btns\"><button class=\"btn small" + (" warn" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "")) + "\" data-a=\"respec\"") + ("" if (((rd is Array or rd is Dictionary or (rd and rd == rd)) and J.ge(J.g(L_GameData.S, "gold"), (c_1.get("g") if c_1 is Dictionary else J.g(c_1, "g")))) and J.ge((L_GameData.S.get("dust") if J.t(L_GameData.S.get("dust")) else 0.0), (c_1.get("d") if c_1 is Dictionary else J.g(c_1, "d")))) else " disabled")) + ">") + ("Confirm: every stat point comes back" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else ("Respec your stats &middot; " + (((J.s(L_UiPanels.gold((c_1.get("g") if c_1 is Dictionary else J.g(c_1, "g")))) + " + ") + J.s(L_UiPanels.dust((c_1.get("d") if c_1 is Dictionary else J.g(c_1, "d"))))) if J.t((c_1.get("g") if c_1 is Dictionary else J.g(c_1, "g"))) else "free the first time")))) + "</button>") + ("" if (rd is Array or rd is Dictionary or (rd and rd == rd)) else (("<span class=\"u-sub\">Once every " + J.s(L_GameTown2.RESPEC_DAYS)) + " days.</span>"))) + "</div>"))
	if (k is String and k == "embalm"):
		var L_ = (L_GameData.S.get("embalm") if J.t(L_GameData.S.get("embalm")) else [])
		var _f6 = func(x_1 = null, i_1 = null):
			return (((((((((((((("<div class=\"b-row\"><span>" + J.s(J.g((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")), "name"))) + " &middot; Lv ") + J.s(J.g((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")), "lvl"))) + "</span><span class=\"u-sub\">spoils in ") + J.s(J.m_max_v([0.0, (J.n(L_GameTown2.embDays(L_GamePhasesTown.bl("embalm"))) - (J.n(L_GameData.S.get("day")) - J.n((x_1.get("day") if x_1 is Dictionary else J.g(x_1, "day")))))]))) + " days</span><button class=\"btn small primary\" data-a=\"embraise\" data-k=\"") + J.s(i_1)) + "\"") + ("" if J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots()) else (" title=\"Your army is full: the minion goes to the Reserve\"" if J.t(L_GamePhasesTown.reserveRoom()) else " disabled title=\"Your army and the Reserve are full.\""))) + ">Raise &middot; ") + J.s(raiseChanceEmb((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c"))))) + "%</button>") + ((((("<button class=\"btn small\" data-a=\"plant\" data-k=\"" + J.s(i_1)) + "\"") + ("" if J.lt(J.length_(L_GameGarden.gardenL()), L_GameGarden.gardenPlots()) else " disabled title=\"Every plot is taken\"")) + ">Plant</button>") if J.t(L_GameGarden.gardenOpen()) else "")) + "</div>")
		h = (J.s(h) + (((((((("<p class=\"u-sub\">Kept bodies " + J.s((float(L_.size()) if L_ is Array else J.length_(L_)))) + "/") + J.s(L_GameTown2.embHold())) + ". Each run keeps ") + J.s(L_GameTown2.embCap())) + ".</p>") + J.mc_join(J.mc_map(L_, _f6), "")) + ("<p class=\"u-sub\"></p><button class=\"linkbtn\" data-a=\"tab\" data-k=\"garden\">The grave garden</button>" if J.t(L_GameGarden.gardenOpen()) else "")))
	if (k is String and k == "embalm"):
		h = J.add(h, psSaltBtn())
	if ((k is String and k == "workshop") and J.t(L_GameWorkshop.consOpen())):
		h = (J.s(h) + "<p class=\"u-sub\">Sew and cut: <button class=\"linkbtn\" data-a=\"tab\" data-k=\"workshop\">the Workshop, on the Flesh Pit page</button>.</p>")
	if (k is String and k == "yard"):
		h = J.add(h, J.add(psDrillHTML(), retireHTML()))
	if (((k is String and k == "yard") and J.t(L_GameTown2.hasSpec("yard", 5.0, "b"))) and J.t(J.length_((L_GameData.S.get("reserve") if J.t(L_GameData.S.get("reserve")) else [])))):
		var _f7 = func(m = null):
			return ((not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if J.t((not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk"))))) else (not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))))
		var _f8 = func(m_1 = null):
			return (((((("<button class=\"btn small\" data-a=\"yardsell\" data-k=\"" + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))) + "\">") + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + " &middot; ") + J.s(L_UiPanels.gold(J.m_round(L_GameTown2.yardPrice(m_1))))) + "</button>")
		h = (J.s(h) + (("<p class=\"u-sub\">Grave Market: sell a Reserve minion.</p><div class=\"btns\">" + J.mc_join(J.mc_map(J.mc_filter(L_GameData.S.get("reserve"), _f7), _f8), "")) + "</div>"))
	if ((k is String and k == "temple") and J.t(L_GamePhyl.phylOn())):
		var conf_1 = J.eq(L_UiIcons.ui.get("confirm"), "shatter")
		h = (J.s(h) + (((((("<p class=\"u-sub ph-sh\">The priests can break the vessel that holds your soul: corruption goes to 0, and Death's Door is gone.</p><div class=\"btns\"><button class=\"btn small" + (" warn" if (conf_1 is Array or conf_1 is Dictionary or (conf_1 and conf_1 == conf_1)) else "")) + "\" data-a=\"phylshatter\"") + ("" if J.ge(J.g(L_GameData.S, "gold"), L_GamePhyl.PHYL_SHATTER) else " disabled title=\"Not enough gold\"")) + ">") + ("Confirm: shatter the phylactery" if (conf_1 is Array or conf_1 is Dictionary or (conf_1 and conf_1 == conf_1)) else ("Shatter the phylactery &middot; " + J.s(L_UiPanels.gold(L_GamePhyl.PHYL_SHATTER))))) + "</button></div>"))
	if ((k is String and k == "temple") and J.ge(L_GamePhasesTown.bl("temple"), 5.0)):
		h = (J.s(h) + (((("<div class=\"btns\"><button class=\"btn small\" data-a=\"callomen\"" + ("" if J.t(L_GameTown2.omenReady()) else " disabled")) + ">Call a new omen") + ("" if J.t(L_GameTown2.omenReady()) else " &middot; once a week")) + "</button></div>"))
	return h

static func retireHTML():
	if not (L_GameLines.LINES_ON is Array or L_GameLines.LINES_ON is Dictionary or (L_GameLines.LINES_ON and L_GameLines.LINES_ON == L_GameLines.LINES_ON)):
		return ""
	var _f1 = func(m = null):
		var _t2 = L_GameLines.lineCan(m)
		var _t3 = ((not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		return ((not J.t((m.get("wall") if m is Dictionary else J.g(m, "wall")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var L_ = J.mc_filter(J.mc_concat(L_GameData.S.get("army"), (L_GameData.S.get("reserve") if J.t(L_GameData.S.get("reserve")) else [])), _f1)
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return ""
	var _f4 = func(m_1 = null):
		var k = L_GameLines.lineKind(m_1)
		var conf = J.eq(L_UiIcons.ui.get("confirm"), ("retire" + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))))
		var _t6 = (((((((((((("<div class=\"b-row\"><span>" + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + " &middot; ") + J.s(L_GameSkillsMarket.mName(m_1))) + " &middot; Lv ") + J.s((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")))) + "</span><button class=\"btn small") + (" warn" if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "")) + "\" data-a=\"retire\" data-k=\"") + J.s((m_1.get("uid") if m_1 is Dictionary else J.g(m_1, "uid")))) + "\">") + (("Confirm: retire " + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) if (conf is Array or conf is Dictionary or (conf and conf == conf)) else "Retire")) + "</button><span class=\"u-sub\">")
		var _t7 = L_GameLines.lineTxt(k)
		return ((((_t6 + J.s((_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else "No line yet"))) + " &rarr; ") + J.s(J.m_min_v([L_GameLines.LINE_CAP, J.add(L_GameLines.lineN(k), 2.0)]))) + "</span></div>")
	return ("<p class=\"u-sub\">Retire an Elder or older minion: it leaves for the Memorial with a headstone and counts twice in its line.</p>" + J.mc_join(J.mc_map(L_, _f4), ""))

static func raiseChanceEmb(c = null):
	L_GameTown2.EMB_RAISING = true
	var _xs1 = J.exc_save()
	var _rv2 = L_GameRuns.raiseChance(J.call_static("Object", "assign", [{}, c, ({"lvl": J.m_min_v([J.add(J.g(L_GameData.S.get("player"), "lvl"), 2.0), J.add((c.get("lvl") if c is Dictionary else J.g(c, "lvl")), 3.0)])} if J.t(L_GameTown2.hasSpec("embalm", 5.0, "b")) else {})]))
	L_GameTown2.EMB_RAISING = false
	return _rv2

static func spiritRules():
	return (((((((((((((("A body that fails its raise leaves a spirit of its kind " + J.s(J.m_round((J.n(L_GameSpirit.SPIRIT_CH) * 100.0)))) + "% of the time (") + J.s(J.m_round((J.n(L_GameSpirit.SPIRIT_CH_ELITE) * 100.0)))) + "% an elite, always a boss), if its kind has a kit or is a boss. Spirits ride in the lantern (") + J.s(L_GameSpirit.LANTERN)) + " places, ") + J.s(J.add(L_GameSpirit.LANTERN, L_GameSpirit.LANTERN_ALT))) + " with the Altar at level ") + J.s(L_GameSpirit.LANTERN_ALT_LV)) + ") and bank here when you come home; a run that falls loses them. At the Altar a spirit binds into a piece of gear as its soul socket: the kind's kit gives the power, by slot. Its strength grows with the spirit's gate and the kind's bestiary mastery (Ledgered x1.5). Rebinding destroys the old spirit. Every three Souls you did not spend in a run bank as one Soul Essence, which empowers a socket (+") + J.s(J.m_round((J.n(L_GameSpirit.SO_EMP) * 100.0)))) + "% a step, up to +") + J.s(J.m_round(((J.n(L_GameSpirit.SO_EMP) * J.n(L_GameSpirit.SO_EMP_MAX)) * 100.0)))) + "%).")

static func spiritsHTML():
	if not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON)):
		return ""
	var _f1 = func(k = null):
		return J.gt(J.gi(L_GameData.S.get("spirits"), k), 0.0)
	var ks = J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [(L_GameData.S.get("spirits") if J.t(L_GameData.S.get("spirits")) else {})]), _f1))
	var sel = (L_UiIcons.ui.get("spk") if J.mc_includes(ks, L_UiIcons.ui.get("spk")) else null)
	var alt = J.gt(L_GamePhasesTown.bl("altar"), 0.0)
	var h = ((("<p class=\"group-h\">Spirit Ledger &middot; " + J.s((L_GameData.S.get("essence") if J.t(L_GameData.S.get("essence")) else 0.0))) + " Soul Essence</p>") + J.s(L_UiPanels.brief("spirits", spiritRules(), "q-note")))
	if not (alt is Array or alt is Dictionary or (alt and alt == alt)):
		h = (J.s(h) + "<p class=\"q-note\">Build the Altar to bind spirits.</p>")
	if not J.t((float(ks.size()) if ks is Array else J.length_(ks))):
		h = (J.s(h) + "<p class=\"lede\">No spirits yet. Failed raises leave them.</p>")
	else:
		var _f2 = func(k_1 = null):
			var p = L_GameSpirit.spiritParse(k_1)
			return (((((((((((("<button class=\"btn small" + (" primary" if J.eq(k_1, sel) else "")) + "\" data-a=\"spk\" data-k=\"") + J.s(k_1)) + "\" aria-pressed=\"") + J.s(J.eq(k_1, sel))) + "\">") + J.s((p.get("n") if p is Dictionary else J.g(p, "n")))) + " (") + J.s(J.gi(L_GameData.RANKS, (p.get("t") if p is Dictionary else J.g(p, "t"))))) + ") &times;") + J.s(J.gi(L_GameData.S.get("spirits"), k_1))) + "</button>")
		h = (J.s(h) + (("<div class=\"chips\">" + J.mc_join(J.mc_map(ks, _f2), "")) + "</div>"))
	if (sel is Array or sel is Dictionary or (sel and sel == sel)):
		var p_1 = L_GameSpirit.spiritParse(sel)
		var _f3 = func(sl = null):
			var _t5 = (("<b>" + J.s(J.gi(L_GameData.SLOTS, sl))) + "</b>: ")
			var _t6 = L_UiHero.soPowTxt((p_1.get("n") if p_1 is Dictionary else J.g(p_1, "n")), sl, (p_1.get("t") if p_1 is Dictionary else J.g(p_1, "t")))
			return (_t5 + J.s((_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else "no power")))
		h = (J.s(h) + (((((("<div class=\"q-note\">" + J.s((p_1.get("n") if p_1 is Dictionary else J.g(p_1, "n")))) + ": ") + J.s(L_UiHero.soKitName((p_1.get("n") if p_1 is Dictionary else J.g(p_1, "n"))))) + ". ") + J.mc_join(J.mc_map(L_GameData.GEAR_SLOTS, _f3), " &middot; ")) + "</div>"))
		var ww = L_GameSpirit.wispWhy(sel)
		var K = L_GameSpirit.spellKit(sel)
		h = (J.s(h) + (((((((((((("<div class=\"btns\"><button class=\"btn small\" data-a=\"spslot\" data-k=\"" + J.s(sel)) + "\"") + (" disabled" if J.ge(J.length_(L_GameSpirit.spellsL()), L_GameSpirit.SPELL_MAX) else "")) + " title=\"") + J.s((J.g(J.gi(L_GameSpirit.SPELL, K), "d") if (K is Array or K is Dictionary or (K and K == K)) else ""))) + "\">Slot as a spell (") + J.s(J.length_(L_GameSpirit.spellsL()))) + "/") + J.s(L_GameSpirit.SPELL_MAX)) + ")</button>") + ("" if J.t(L_GameSpirit.spiritBoss((p_1.get("n") if p_1 is Dictionary else J.g(p_1, "n")))) else (((((((("<button class=\"btn small\" data-a=\"wisp\" data-k=\"" + J.s(sel)) + "\"") + (((" disabled title=\"" + J.s(ww)) + "\"") if (ww is Array or ww is Dictionary or (ww and ww == ww)) else "")) + ">Free as a wisp (") + J.s(J.gi(L_GameSpirit.WISP_TXT, J.gi(L_GameSpirit.WISP_OF, J.gi(L_GameKits.KIT_OF, (p_1.get("n") if p_1 is Dictionary else J.g(p_1, "n"))))))) + ") &middot; ") + J.s(L_GameSpirit.WISP_ESS)) + " essence</button>"))) + "</div>"))
		var _f7 = func(sl_1 = null):
			return J.gi(L_GameData.S.get("equip"), sl_1)
		var _f8 = func(it = null):
			return (J.mc_includes(L_GameData.GEAR_SLOTS, J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot")) if J.t(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))) else J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))))
		var gear = J.mc_concat(J.mc_filter(J.mc_map(L_GameData.GEAR_SLOTS, _f7), J.builtin("Boolean")), J.mc_filter(L_GameData.S.get("inv"), _f8))
		var _f9 = func(it_1 = null):
			var why = L_GameSpirit.soBindWhy(sel, it_1)
			var _f10 = func(sl_2 = null):
				return J.eq(J.gi(L_GameData.S.get("equip"), sl_2), it_1)
			var worn = J.mc_some(L_GameData.GEAR_SLOTS, _f10)
			return (((((((((((((("<div class=\"tt-row\"><div><h4>" + J.s(J.g(J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id"))), "name"))) + (" <span class=\"u-tag\">worn</span>" if (worn is Array or worn is Dictionary or (worn and worn == worn)) else "")) + "</h4><div class=\"u-sub\">") + J.s(J.gi(L_GameData.SLOTS, J.g(J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id"))), "slot")))) + (((" &middot; holds " + J.s(J.g((it_1.get("so") if it_1 is Dictionary else J.g(it_1, "so")), "n"))) + "'s spirit (rebinding destroys it)") if J.t((it_1.get("so") if it_1 is Dictionary else J.g(it_1, "so"))) else "")) + "</div></div><button class=\"btn small") + ("" if (why is Array or why is Dictionary or (why and why == why)) else " primary")) + "\" data-a=\"sobind\" data-k=\"") + J.s(sel)) + "|") + J.s((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))) + "\"") + (((" disabled title=\"" + J.s(why)) + "\"") if (why is Array or why is Dictionary or (why and why == why)) else "")) + ">Bind</button></div>")
		h = (J.s(h) + (("<div class=\"items\">" + J.mc_join(J.mc_map(gear, _f9), "")) + "</div>"))
	if J.t(J.length_(L_GameSpirit.spellsL())):
		var _f11 = func(k_2 = null, i = null):
			var K_1 = L_GameSpirit.spellKit(k_2)
			var p_2 = L_GameSpirit.spiritParse(k_2)
			return (((((((("<div class=\"tt-row\"><div><h4>" + J.s((p_2.get("n") if p_2 is Dictionary else J.g(p_2, "n")))) + " (") + J.s(J.gi(L_GameData.RANKS, (p_2.get("t") if p_2 is Dictionary else J.g(p_2, "t"))))) + ")</h4><div class=\"u-sub\">") + J.s(J.g(J.gi(L_GameSpirit.SPELL, K_1), "d"))) + "</div></div><button class=\"btn small\" data-a=\"spun\" data-k=\"") + J.s(i)) + "\">Unslot</button></div>")
		h = (J.s(h) + (((((("<p class=\"group-h\">Spirit spells &middot; " + J.s(J.length_(L_GameSpirit.spellsL()))) + "/") + J.s(L_GameSpirit.SPELL_MAX)) + "</p><div class=\"items\">") + J.mc_join(J.mc_map(L_GameSpirit.spellsL(), _f11), "")) + "</div>"))
	if J.t(L_GameData.S.get("wisps")):
		var _f12 = func(x = null):
			return L_GameSpirit.wispB(x)
		var _f13 = func(x_1 = null):
			return J.mc_replace(J.gi(L_GameSpirit.WISP_TXT, x_1), "1%", (J.s(L_GameSpirit.wispB(x_1)) + "%"))
		h = (J.s(h) + (((((("<p class=\"group-h\">Wisps &middot; " + J.s(L_GameSpirit.wispN())) + "/") + J.s(L_GameSpirit.WISP_MAX)) + "</p><p class=\"q-note\">") + J.mc_join(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [L_GameSpirit.WISP_TXT]), _f12), _f13), " &middot; ")) + "</p>"))
	var bc = L_GameSpirit.bossCallable()
	if J.t((float(bc.size()) if bc is Array else J.length_(bc))):
		var _f14 = func(n = null):
			return (((((("<button class=\"btn small\" data-a=\"bcall\" data-k=\"" + J.s(n)) + "\"") + (" disabled" if J.t(L_GameSpirit.bossCallWhy(n)) else "")) + ">") + J.s(n)) + "</button>")
		h = (J.s(h) + (((("<p class=\"group-h\">Call a boss back &middot; " + J.s(L_GamePurse.rsBossCall())) + " essence</p><div class=\"chips\">") + J.mc_join(J.mc_map(bc, _f14), "")) + "</div>"))
	var _f15 = func(sl_3 = null):
		return J.gi(L_GameData.S.get("equip"), sl_3)
	var _f16 = func(it_2 = null):
		return ((it_2.get("so") if it_2 is Dictionary else J.g(it_2, "so")) if (it_2 is Array or it_2 is Dictionary or (it_2 and it_2 == it_2)) else it_2)
	var _f17 = func(it_3 = null):
		return (it_3.get("so") if it_3 is Dictionary else J.g(it_3, "so"))
	var so = J.mc_concat(J.mc_filter(J.mc_map(L_GameData.GEAR_SLOTS, _f15), _f16), J.mc_filter(L_GameData.S.get("inv"), _f17))
	if J.t((float(so.size()) if so is Array else J.length_(so))):
		var _f18 = func(it_4 = null):
			var c = L_GameSpirit.soEmpCost(it_4)
			return (((((("<div class=\"tt-row\"><div><h4>" + J.s(J.g(J.gi(L_GameData.ITEM, (it_4.get("id") if it_4 is Dictionary else J.g(it_4, "id"))), "name"))) + "</h4><div class=\"u-sub\">") + J.s(L_UiHero.soLineHTML(it_4))) + "</div></div>") + ("<span class=\"u-tag ok\">Fully empowered</span>" if (c == null) else (((((("<button class=\"btn small\" data-a=\"soemp\" data-k=\"" + J.s((it_4.get("u") if it_4 is Dictionary else J.g(it_4, "u")))) + "\"") + (" disabled" if J.lt((L_GameData.S.get("essence") if J.t(L_GameData.S.get("essence")) else 0.0), c) else "")) + ">Empower &middot; ") + J.s(c)) + " essence</button>"))) + "</div>")
		h = (J.s(h) + (("<p class=\"group-h\">Soul sockets</p><div class=\"items\">" + J.mc_join(J.mc_map(so, _f18), "")) + "</div>"))
	return h

static func boardRowHTML(c = null):
	var town = J.eq(L_GameData.S.get("mode"), "town")
	var cls = (" claimed" if J.t((c.get("claimed") if c is Dictionary else J.g(c, "claimed"))) else (" ready" if J.t((c.get("can") if c is Dictionary else J.g(c, "can"))) else (" done" if J.t((c.get("done") if c is Dictionary else J.g(c, "done"))) else "")))
	var _O = L_GameData.S.get("orders")
	var btn = ""
	if J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "ledger"):
		if J.t((c.get("can") if c is Dictionary else J.g(c, "can"))):
			btn = (((("<button class=\"btn small" + (" warn" if J.t((c.get("red") if c is Dictionary else J.g(c, "red"))) else "")) + "\" data-a=\"ord\" data-k=\"") + J.s((c.get("i") if c is Dictionary else J.g(c, "i")))) + "\">Take</button>")
		else:
			if (((J.t((c.get("picked") if c is Dictionary else J.g(c, "picked"))) and not J.t((c.get("done") if c is Dictionary else J.g(c, "done")))) and J.eq((c.get("k") if c is Dictionary else J.g(c, "k")), "watch")) and (town is Array or town is Dictionary or (town and town == town))):
				btn = (("<button class=\"btn small primary\" data-a=\"standwatch\"" + (" disabled" if J.lt(L_GameData.S.get("watches"), 1.0) else "")) + ">Stand watch</button>")
	else:
		if (J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "town") and J.t((c.get("can") if c is Dictionary else J.g(c, "can")))):
			var b = J.gi(J.g(L_GameData.S.get("bounty"), "list"), (c.get("i") if c is Dictionary else J.g(c, "i")))
			btn = (((("<button class=\"btn small primary\" data-a=\"claimb\" data-k=\"" + J.s((c.get("i") if c is Dictionary else J.g(c, "i")))) + "\"") + (" disabled title=\"Your bag is full\"" if (J.t(J.g((b.get("rw") if b is Dictionary else J.g(b, "rw")), "gear")) and J.ge(J.length_(L_GameData.S.get("inv")), L_GameData.bagMax())) else "")) + ">Claim</button>")
		else:
			if (J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "market") and J.t((c.get("can") if c is Dictionary else J.g(c, "can")))):
				var gone := L_GameBrew.commGives(J.g(c, "i"))
				var sure := gone != "" and J.eq(L_UiIcons.ui.get("confirm"), "comm" + gone)
				btn = "<button class=\"btn small %s\" data-a=\"comm\" data-k=\"%s\">%s</button>" % ["warn" if sure else "primary", J.s(J.g(c, "i")), "Fill" if gone == "" else (("Confirm: hand over " if sure else "Hand over ") + J.s(L_GamePhasesTown.cleanText(gone)))]
	var prog = ((((("<span class=\"num\">" + J.s(J.m_min_v([(c.get("got") if c is Dictionary else J.g(c, "got")), (c.get("n") if c is Dictionary else J.g(c, "n"))]))) + "/") + J.s((c.get("n") if c is Dictionary else J.g(c, "n")))) + "</span>") if J.gt((c.get("n") if c is Dictionary else J.g(c, "n")), 1.0) else (("<span class=\"num\">" + ("done" if J.t((c.get("done") if c is Dictionary else J.g(c, "done"))) else ("in hand" if J.t((c.get("picked") if c is Dictionary else J.g(c, "picked"))) else ""))) + "</span>"))
	return (((((((((((((((("<div class=\"b-row bd-row" + J.s(cls)) + (" bd-red" if J.t((c.get("red") if c is Dictionary else J.g(c, "red"))) else "")) + "\"><span><span class=\"bd-src\">") + J.s(L_GameBoard.bdSrcName((c.get("src") if c is Dictionary else J.g(c, "src"))))) + "</span> ") + J.s((c.get("ask") if c is Dictionary else J.g(c, "ask")))) + (" <span class=\"u-tag bd-bonus\" title=\"Today's order pays this one again\">&#9670; bonus</span>" if J.t((c.get("bonus") if c is Dictionary else J.g(c, "bonus"))) else "")) + (((((" <span class=\"u-tag bd-link\" title=\"One run in the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, (c.get("link") if c is Dictionary else J.g(c, "link"))), "name"))) + " serves both\">&#8734; ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (c.get("link") if c is Dictionary else J.g(c, "link"))), "name"))) + "</span>") if ((c.get("link") if c is Dictionary else J.g(c, "link")) != null) else "")) + (" <span class=\"u-tag\">an apprentice works it</span>" if J.t((c.get("ap") if c is Dictionary else J.g(c, "ap"))) else "")) + "</span>") + J.s(prog)) + "<span class=\"u-sub\">") + (("Fulfilled." if J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "ledger") else ("Claimed." if J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "town") else "Done.")) if J.t((c.get("claimed") if c is Dictionary else J.g(c, "claimed"))) else ((((("<span>" + J.s(L_UiPanels.bdDue(c))) + "</span> &middot; <span>Pays ") + J.s(bdPayHTML(c))) + "</span>") + (((" &middot; <span>" + ("and half its gold again today" if J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "town") else (("and dread -" + J.s(L_GameDread.DREAD_TITHE)) + " again today"))) + "</span>") if J.t((c.get("bonus") if c is Dictionary else J.g(c, "bonus"))) else "")))) + "</span>") + J.s(btn)) + "</div>")

static func bdPayHTML(c = null):
	if J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "town"):
		var r = (c.get("pay") if c is Dictionary else J.g(c, "pay"))
		return J.mc_join(J.mc_filter([(L_UiPanels.gold((r.get("g") if r is Dictionary else J.g(r, "g"))) if J.t((r.get("g") if r is Dictionary else J.g(r, "g"))) else ""), ("Grave Salts" if J.t((r.get("salt") if r is Dictionary else J.g(r, "salt"))) else ""), (L_UiPanels.dust((r.get("dust") if r is Dictionary else J.g(r, "dust"))) if J.t((r.get("dust") if r is Dictionary else J.g(r, "dust"))) else ""), ((("a " + J.s(J.gi(L_GameData.TIERS, J.gi(L_GameData.SET_TIER, L_GamePhasesTown.topGate())))) + " piece with bonus lines") if J.t((r.get("gear") if r is Dictionary else J.g(r, "gear"))) else "")], J.builtin("Boolean")), " + ")
	if J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "market"):
		return ((((J.s(L_UiPanels.gold(J.g((c.get("pay") if c is Dictionary else J.g(c, "pay")), "g"))) + " + ") + J.s(L_UiPanels.dust(J.g((c.get("pay") if c is Dictionary else J.g(c, "pay")), "d")))) + ", dread -") + J.s(L_GameDread.DREAD_COMM))
	return (c.get("pay") if c is Dictionary else J.g(c, "pay"))

static func dawnDueLines():
	var out = []
	var _f1 = func(t = null, a = null, k = null, b = null):
		return J.mc_push(out, (((("<div class=\"b-row dawn-due\"><span>" + J.s(t)) + "</span>") + ((((((("<button class=\"btn small\" data-a=\"" + J.s(a)) + "\" data-k=\"") + J.s((k if (k is Array or k is Dictionary or (k and k == k)) else ""))) + "\">") + J.s(b)) + "</button>") if (a is Array or a is Dictionary or (a and a == a)) else "")) + "</div>"))
	var add = _f1
	if (J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])) and J.t(L_GamePhasesTown.siegeWarned())):
		var t_1 = L_GameSiege2.siegeTier()
		var g = L_GamePhasesTown.sg()
		J.fcall(add, [(((((("Siege tonight" if J.ge(L_GameData.S.get("day"), (g.get("next") if g is Dictionary else J.g(g, "next"))) else "Siege tomorrow night") + " &middot; tier ") + J.s(t_1)) + " &middot; ") + J.s(L_GameSiege2.siegeBossName(t_1))) + ((" &middot; " + J.s(J.g(J.gi(L_GameSiege2.ROADS, L_GameSiege2.siegeRoad()), "name"))) if (not J.eq(L_GameSiege2.siegeRoad(), "grave")) else "")), "tab", "town", "Plan"])
	if J.t(L_GameRivalTrials.rivalWarned()):
		J.fcall(add, [("The rival's challenge is today" if J.t(L_GameRivalTrials.rivalToday()) else "The rival challenges you tomorrow"), "tab", "gates", "Gates"])
	var L_ = L_GameBoard.boardList()
	var _f2 = func(c = null):
		return J.eq((c.get("src") if c is Dictionary else J.g(c, "src")), "inq")
	var q = J.length_(J.mc_filter(L_, _f2))
	var _f3 = func(c_1 = null):
		return ((c_1.get("can") if c_1 is Dictionary else J.g(c_1, "can")) if J.t(J.eq((c_1.get("src") if c_1 is Dictionary else J.g(c_1, "src")), "ledger")) else J.eq((c_1.get("src") if c_1 is Dictionary else J.g(c_1, "src")), "ledger"))
	var o = J.length_(J.mc_filter(L_, _f3))
	var _f4 = func(c_2 = null):
		return ((c_2.get("can") if c_2 is Dictionary else J.g(c_2, "can")) if J.t(J.eq((c_2.get("src") if c_2 is Dictionary else J.g(c_2, "src")), "town")) else J.eq((c_2.get("src") if c_2 is Dictionary else J.g(c_2, "src")), "town"))
	var b_1 = J.length_(J.mc_filter(L_, _f4))
	var _f5 = func(c_3 = null):
		return ((c_3.get("can") if c_3 is Dictionary else J.g(c_3, "can")) if J.t(J.eq((c_3.get("src") if c_3 is Dictionary else J.g(c_3, "src")), "market")) else J.eq((c_3.get("src") if c_3 is Dictionary else J.g(c_3, "src")), "market"))
	var cm = J.length_(J.mc_filter(L_, _f5))
	var bits = J.mc_filter([(((J.s(q) + " Inquisition contract") + ("s" if J.gt(q, 1.0) else "")) if (q is Array or q is Dictionary or (q and q == q)) else ""), ((J.s(o) + " Ledger orders") if (o is Array or o is Dictionary or (o and o == o)) else ""), ((((J.s(b_1) + " bount") + ("ies" if J.gt(b_1, 1.0) else "y")) + " ready") if (b_1 is Array or b_1 is Dictionary or (b_1 and b_1 == b_1)) else ""), ((((J.s(cm) + " commission") + ("s" if J.gt(cm, 1.0) else "")) + " ready") if (cm is Array or cm is Dictionary or (cm and cm == cm)) else "")], J.builtin("Boolean"))
	if J.t((float(bits.size()) if bits is Array else J.length_(bits))):
		J.fcall(add, [J.mc_join(bits, " &middot; "), "goal", "||quest", "Board"])
	if (((J.t(L_GameCrypt.cryptOpen()) and J.t(L_GameData.S.get("crypt"))) and J.ge(L_GamePhasesTown.bl("bell"), 2.0)) and ((J.n(J.g(L_GameData.S.get("crypt"), "next")) - J.n(L_GameData.S.get("day"))) <= 1.0)):
		var ln = L_GameSpokes.spkArchNext(J.g(L_GameData.S.get("crypt"), "next"))
		J.fcall(add, [(("Tomb robbers are near the crypt: a raid " + ("tonight" if J.le(J.g(L_GameData.S.get("crypt"), "next"), L_GameData.S.get("day")) else "tomorrow night")) + (((", and " + J.s((ln.get("name") if ln is Dictionary else J.g(ln, "name")))) + " may lead it") if (ln is Array or ln is Dictionary or (ln and ln == ln)) else "")), "tab", "army", "Crypt"])
	if J.t(L_GameBrew.bmOpen()):
		J.fcall(add, ["The black market is open today", "tab", "market", "Market"])
	if (J.eq(J.typeof_(J.fv(L_GamePit.tourOpp)), "function") and J.t(L_GamePit.tourOpp())):
		J.fcall(add, ["A tournament round in the Bone Pit today", "tab", "army", "Pit"])
	if J.t(L_GameWx.festToday()):
		J.fcall(add, [((("Today is " + J.s(J.g(J.gi(L_GameWx.FESTS, L_GameWx.seasonNow()), "name"))) + ": ") + J.s(J.g(J.gi(L_GameWx.FESTS, L_GameWx.seasonNow()), "d")))])
	var T_ = L_GameWx.wxToday()
	if J.t((float(T_.size()) if T_ is Array else J.length_(T_))):
		var _f6 = func(t_2 = null):
			return (("<span>" + J.s(t_2)) + "</span>")
		J.fcall(add, [("<b>Today's sky:</b> " + J.mc_join(J.mc_map(T_, _f6), " "))])
	var _t7 = J.mc_join(out, "")
	return (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else "<p class=\"q-note\">Nothing is due today.</p>")

static func psDrillHTML():
	if (((((not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) or J.eq(J.typeof_(L_GamePit.PIT_ON), "undefined")) or not (L_GamePit.PIT_ON is Array or L_GamePit.PIT_ON is Dictionary or (L_GamePit.PIT_ON and L_GamePit.PIT_ON == L_GamePit.PIT_ON))) or (not J.eq(L_GameData.S.get("mode"), "town"))) or not J.t(J.length_((L_GameData.S.get("reserve") if J.t(L_GameData.S.get("reserve")) else [])))) or J.lt(L_GamePurse.psTok(), 1.0)):
		return ""
	var _f1 = func(m = null):
		var w = L_GamePurse.psDrillWhy((m.get("uid") if m is Dictionary else J.g(m, "uid")))
		return (((((((("<button class=\"btn small\" data-a=\"psdrill\" data-k=\"" + J.s((m.get("uid") if m is Dictionary else J.g(m, "uid")))) + "\"") + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">") + J.s((m.get("nick") if m is Dictionary else J.g(m, "nick")))) + " &middot; Lv ") + J.s((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) + "</button>")
	return (((("<p class=\"group-h\">Drill &middot; " + J.s(L_GamePurse.PS_DRILL)) + " Pit tokens</p><div class=\"btns\">") + J.mc_join(J.mc_map(J.mc_slice(L_GameData.S.get("reserve"), 0.0, 8.0), _f1), "")) + "</div><p class=\"u-sub\">A Reserve minion trains twice now, as a Charnel Yard of the top level trains at dawn.</p>")

static func psSaltBtn():
	if (((not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) or J.eq(J.typeof_(L_GameVillages.VIL_ON), "undefined")) or not (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))) or J.lt(L_GamePhasesTown.bl("embalm"), L_GamePurse.PS_SALT_LV)):
		return ""
	var w = L_GamePurse.psSaltWhy()
	return (((((((("<div class=\"btns\"><button class=\"btn small\" data-a=\"pssalt\"" + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">Pack grain-salt &middot; ") + J.s(L_UiPanels.dust(L_GamePurse.PS_SALT_DUST))) + "</button><span class=\"u-sub\">") + J.s(L_GamePurse.psSalt())) + "/") + J.s(L_GameVillages.VIL_SALT_MAX)) + " sacks</span></div>")

static func siegeWarNote():
	return ("<p class=\"u-sub siege-note bad\">The living march on the necropolis tonight. Raids march first: whoever you send will not be on the walls.</p>" if J.t(L_GamePhasesTown.siegeTonight()) else "")
