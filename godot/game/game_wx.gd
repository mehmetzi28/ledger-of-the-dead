# Translated from src/game-wx.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameWx
extends RefCounted

static var WX_ON = null
static var SEASON_LEN = null
static var YEAR_LEN = null
static var SEASONS = null
static var WEATHER = null
static var WX_TABLE = null
static var WX_RAIN_FIRE = null
static var WX_RAIN_ROT = null
static var WX_SNOW_FROST = null
static var WX_DARK_FROST = null
static var WX_AMBUSH = null
static var WX_HEAT_REGEN = null
static var WX_STORM = null
static var WX_STORM_EVERY = null
static var WX_BLOOD_CRIT = null
static var WX_BLOOD_RAISE = null
static var WX_SUN_K = null
static var WX_HARVEST_TRO = null
static var WX_ULM = null
static var FEST_DAY = null
static var FEST_WEEK = null
static var FEST_REAP = null
static var FEST_NAMES = null
static var WX_VAR = null
static var WX_SCARE = null
static var WX_VAR_RES = null
static var WX_GOD = null
static var WX_CALL_RANK = null
static var FESTS = null
static var WX_VARS = null
static var GOD_SEASON = null
static var WX_CALLS = null
static var WX_SYS = null
static var WX_SYS_NAME = null
static var WX_SYS_OPEN = null

static func _top():
	WX_ON = true
	SEASON_LEN = 25.0
	YEAR_LEN = 100.0
	SEASONS = J.data("game_wx", "SEASONS")
	WEATHER = J.data("game_wx", "WEATHER")
	WX_TABLE = J.data("game_wx", "WX_TABLE")
	WX_RAIN_FIRE = 0.15
	WX_RAIN_ROT = 0.1
	WX_SNOW_FROST = 0.15
	WX_DARK_FROST = 0.1
	WX_AMBUSH = 1.5
	WX_HEAT_REGEN = 0.1
	WX_STORM = 0.1
	WX_STORM_EVERY = 3.0
	WX_BLOOD_CRIT = 0.1
	WX_BLOOD_RAISE = 5.0
	WX_SUN_K = 0.95
	WX_HARVEST_TRO = 1.15
	WX_ULM = 1.5
	var _f1 = func():
		return J.ge(L_GamePlayer.T_("seasons"), 4.0)
	var _f2 = func():
		return J.ge(L_GamePlayer.T_("stormWins"), 20.0)
	var _f3 = func():
		return J.ge(L_GamePlayer.T_("snowWins"), 10.0)
	var _f4 = func():
		return J.ge(L_GamePlayer.T_("bloodRaised"), 10.0)
	var _f5 = func(_p0 = null):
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
	J.mc_forEach([["wx_year", "Four Seasons", "See a whole year through: every season once.", _f1, {"xpp": 3.0}, 3.0], ["wx_storm", "Stormcaller", "Win 20 fights in a storm.", _f2, {"dmgp": 3.0}, 3.0], ["wx_snow", "Snowbound", "Clear 10 gates in the snow.", _f3, {"hpp": 3.0}, 3.0], ["wx_blood", "Blood Rain", "Raise 10 bodies under a blood rain.", _f4, {"mpow": 3.0}, 3.0]], _f5)
	var _f6 = func():
		var _t7 = (WX_ON if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return ((not J.eq(wxNow(), "clear")) if J.t((J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 3.0) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)) else (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 3.0) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7))
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "weather", "t": "Seasons and weather", "m": "The year has four seasons of 25 days, and every day has weather beside the day count. Rain weakens fire, snow strengthens frost, fog hides what foes will do. The Bell Tower or a god shows you tomorrow's sky.", "when": _f6})
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["weather"] = ["sys", "town"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "weather", ["sys", "town"])
	FEST_DAY = 13.0
	FEST_WEEK = 7.0
	FEST_REAP = 30.0
	FEST_NAMES = 7.0
	WX_VAR = 0.2
	WX_SCARE = 0.125
	WX_VAR_RES = 0.25
	WX_GOD = 1.25
	WX_CALL_RANK = 5.0
	FESTS = J.data("game_wx", "FESTS")
	WX_VARS = {"thaw": {"gates": [0.0, 1.0], "pre": "Mud-born", "res": "phys"}, "sun": {"gates": [2.0, 4.0], "pre": "Sun-scorched", "res": "fire"}, "dark": {"gates": [3.0, 5.0], "pre": "Frost-wight", "res": "frost"}}
	GOD_SEASON = {"hon": "thaw", "choir": "sun", "ulm": "harvest", "vesh": "dark"}
	WX_CALLS = {"vesh": "snow", "hon": "clear"}
	var _f8 = func():
		return false
	var _f9 = func():
		return false
	var _f10 = func():
		return false
	var _f11 = func():
		return false
	J.mc_push(L_GameFaithStory.STORY, {"act": 5.0, "id": "season_thaw", "t": "The thaw", "when": _f8, "m": "The ice let go of the river in the night with a sound like a door. By morning the graves were soft again, and the dead you had not raised yet lay a little closer to the surface, as if they had heard you were looking for them."}, {"act": 5.0, "id": "season_sun", "t": "High sun", "when": _f9, "m": "The days stretched until the Ledger's ink would not dry in the heat. The living worked their fields at dawn and dusk and slept through noon, and your dead stood in the shade of the walls and did not complain."}, {"act": 5.0, "id": "season_harvest", "t": "The harvest", "when": _f10, "m": "Every farm in the valley is cutting and stacking now, and every field has a scarecrow. Some of the scarecrows were not there last week. The villages leave a sheaf at the crossroads for whatever walks at night, and this year they leave one for you."}, {"act": 5.0, "id": "season_dark", "t": "The first snow", "when": _f11, "m": "The first snow fell on the necropolis without a sound. It settled on your dead and did not melt, and for a whole morning the valley was so quiet you could hear the Ledger's pages turning on their own."})
	var _f12 = func(id_1 = null):
		var _f13 = func(s = null):
			return J.eq((s.get("id") if s is Dictionary else J.g(s, "id")), id_1)
		J.si(L_GameFaithStory.STORY_BY, id_1, J.mc_find(L_GameFaithStory.STORY, _f13))
	J.mc_forEach(["season_thaw", "season_sun", "season_harvest", "season_dark"], _f12)
	var _f14 = func():
		return J.ge(L_GamePlayer.T_("nightNames"), 1.0)
	var _f15 = func(_p0 = null):
		var id_2 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var name_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var req_1 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		var ok_1 = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
		var b_1 = (_p0[4] if _p0 is Array and _p0.size() > 4 else J.gi(_p0, 4.0))
		var r_1 = (_p0[5] if _p0 is Array and _p0.size() > 5 else J.gi(_p0, 5.0))
		for k_1 in J.keys(b_1):
			J.si(b_1, k_1, J.m_max_v([J.gi(b_1, k_1), J.m_round((J.n(J.gi(b_1, k_1)) * J.n(J.gi(L_GamePlayer.RARITY_MUL, r_1))))]))
			pass
		J.si(L_GamePlayer.TITLE_RARITY, id_2, r_1)
		var t_1 = {"id": id_2, "grp": "Deeds", "name": name_1, "req": req_1, "ok": ok_1, "b": b_1, "r": r_1}
		J.mc_push(L_GamePlayer.TITLES, t_1)
		J.si(L_GamePlayer.TITLE, id_2, t_1)
	J.mc_forEach([["wx_names", "Night of Names", "Honor a name at the Memorial on the Night of Names.", _f14, {"hpp": 3.0}, 3.0]], _f15)
	WX_SYS = J.data("game_wx", "WX_SYS")
	WX_SYS_NAME = J.data("game_wx", "WX_SYS_NAME")
	var _f16 = func():
		return (J.length_(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else [])) > 0.0)
	var _f17 = func():
		return L_GameCrypt.cryptOpen()
	var _f18 = func():
		var _t19 = (L_GameResearch.RESEARCH_ON if J.t((not J.eq(J.typeof_(L_GameResearch.RESEARCH_ON), "undefined"))) else (not J.eq(J.typeof_(L_GameResearch.RESEARCH_ON), "undefined")))
		return (J.ge(L_GamePhasesTown.bl("library"), 1.0) if (_t19 is Array or _t19 is Dictionary or (_t19 and _t19 == _t19)) else _t19)
	var _f20 = func():
		return L_GamePit.pitOpen()
	var _f21 = func():
		return (J.mc_some(L_GameSkillsMarket.raidPool(), J.fv(L_GameSkillsMarket.isCommander)) if J.t(J.eq(J.typeof_(J.fv(L_GameSkillsMarket.raidPool)), "function")) else J.eq(J.typeof_(J.fv(L_GameSkillsMarket.raidPool)), "function"))
	var _f22 = func():
		var _t23 = (L_GameSpirit.SPIRIT_ON if J.t((not J.eq(J.typeof_(L_GameSpirit.SPIRIT_ON), "undefined"))) else (not J.eq(J.typeof_(L_GameSpirit.SPIRIT_ON), "undefined")))
		return (J.gt(L_GamePlayer.T_("spirits"), 0.0) if (_t23 is Array or _t23 is Dictionary or (_t23 and _t23 == _t23)) else _t23)
	var _f24 = func():
		return L_GameWorkshop.consOpen()
	var _f25 = func():
		return J.ge(L_GamePhasesTown.bl("apoth"), 1.0)
	var _f26 = func():
		return L_GameSkillsMarket.riftOpen()
	var _f27 = func():
		var _t28 = (L_GamePhyl.PHYL_ON if J.t((not J.eq(J.typeof_(L_GamePhyl.PHYL_ON), "undefined"))) else (not J.eq(J.typeof_(L_GamePhyl.PHYL_ON), "undefined")))
		return (J.gt(L_GamePhyl.corr(), 0.0) if (_t28 is Array or _t28 is Dictionary or (_t28 and _t28 == _t28)) else _t28)
	var _f29 = func():
		return (J.length_(L_GameScars.scarsL()) > 0.0)
	var _f30 = func():
		return L_GameGarden.gardenOpen()
	var _f31 = func():
		var _t32 = (L_GameLines.LINES_ON if J.t((not J.eq(J.typeof_(L_GameLines.LINES_ON), "undefined"))) else (not J.eq(J.typeof_(L_GameLines.LINES_ON), "undefined")))
		return ((J.length_(J.call_static("Object", "keys", [((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines")) if J.t((L_GameData.S.get("lines") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lines"))) else {})])) > 0.0) if (_t32 is Array or _t32 is Dictionary or (_t32 and _t32 == _t32)) else _t32)
	var _f33 = func():
		return L_GameAppr.apprOpen()
	WX_SYS_OPEN = {"nem": _f16, "crypt": _f17, "research": _f18, "pit": _f20, "exp": _f21, "spirit": _f22, "workshop": _f24, "brew": _f25, "rift": _f26, "phyl": _f27, "scars": _f29, "garden": _f30, "lines": _f31, "appr": _f33}

# R54: the calendar and the weather in plain GDScript. A day's weather is the same for the same day, NG+ cycle and
# reroll count, so it is kept (wxOf); a system's weather rule is the same for the same system, day and weather (wxRule,
# handed out as a copy).
static func _yday(d) -> float:   # the day of the year, from 0
	var day = d
	if d == null: day = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")) if J.t(L_GameData.S) else 1.0
	var y: float = YEAR_LEN
	return fmod(fmod(J.n(day) - 1.0, y) + y, y)

static func seasonIx(d = null):
	return floor(_yday(d) / J.n(SEASON_LEN))

static func seasonOf(d = null):
	return J.gi(SEASONS, seasonIx(d))

static func seasonNow():
	return (J.g(seasonOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "id") if ((WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) else null)

static func seasonDay(d = null):
	var day = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")) if d == null else d
	var y: float = YEAR_LEN
	return fmod(fmod(fmod(J.n(day) - 1.0, y) + y, y), J.n(SEASON_LEN)) + 1.0

static var _wx_of := {}
static func wxOf(d = null):
	var S_ = L_GameData.S
	if not J.t(WX_ON) or not J.t(S_): return "clear"
	var call_ = J.g(S_, "wxCall")
	if J.t(call_) and J.eq(J.g(call_, "d"), d) and J.t(J.gi(WEATHER, J.g(call_, "k"))): return J.g(call_, "k")
	var ngp = J.bor(J.g(S_, "ngp"), 0.0)
	var wxs = J.bor(J.g(S_, "wxs"), 0.0)
	var key := ("%s|%s|%s" % [J.num_s(J.n(d)), J.num_s(ngp), J.num_s(wxs)]) if (d is float or d is int) else ""   # no day: its season comes from S, so not kept
	var hit = _wx_of.get(key) if key != "" else null
	if hit != null: return hit
	var T_ = J.gi(WX_TABLE, J.g(seasonOf(d), "id"))
	var ks: Array = J.keys(T_)
	var tot = 0.0
	for k in ks: tot = J.add(tot, J.gi(T_, k))
	var x: float = fmod(J.n(L_GameRivalTrials.dayHash(d, ngp, wxs, 24229.0)), 100000.0) / 100000.0 * J.n(tot)
	var out = "clear"
	for k in ks:
		x = x - J.n(J.gi(T_, k))
		if x < 0.0:
			out = k
			break
	if key != "":
		if _wx_of.size() > 2000: _wx_of.clear()
		_wx_of[key] = out
	return out

static var _wn := []   # [S, day, ngp, wxs, wxCall's d, wxCall's k, answer]: the last wxNow, which a fight asks thousands of times
static func wxNow():
	var S_ = L_GameData.S
	if not J.t(WX_ON) or not J.t(S_): return "clear"
	var day = S_.get("day") if S_ is Dictionary else J.g(S_, "day")
	if not (day is float): return wxOf(day)
	var c = J.g(S_, "wxCall")
	var cd = J.g(c, "d") if J.t(c) else null
	var ck = J.g(c, "k") if J.t(c) else null
	var ngp = J.g(S_, "ngp")
	var wxs = J.g(S_, "wxs")
	if _wn.size() == 7 and is_same(_wn[0], S_) and _same(_wn[1], day) and _same(_wn[2], ngp) and _same(_wn[3], wxs) and _same(_wn[4], cd) and _same(_wn[5], ck):
		return _wn[6]
	var out = wxOf(day)
	_wn = [S_, day, ngp, wxs, cd, ck, out]
	return out

static func wxIs(k = null):
	return J.eq(wxNow(), k)

static func wxSeen():
	var _t2 = ((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) else WX_ON)
	if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		_t2 = (J.gt(L_GamePhasesTown.bl("bell"), 0.0) or (not not J.t(L_GamePantheon.faithOf())))
	return _t2

static func wxRes(ty = null):
	if ((not (WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return 0.0
	var w = wxNow()
	var s = seasonNow()
	var v = 0.0
	if (w is String and w == "rain"):
		if (ty is String and ty == "fire"):
			v = J.add(v, WX_RAIN_FIRE)
			pass
		if (ty is String and ty == "rot"):
			v = (J.n(v) - J.n(WX_RAIN_ROT))
			pass
		pass
	if (ty is String and ty == "frost"):
		if (w is String and w == "snow"):
			v = (J.n(v) - J.n(WX_SNOW_FROST))
			pass
		if (s is String and s == "dark"):
			v = (J.n(v) - J.n(WX_DARK_FROST))
			pass
		pass
	return v

static func wxBurn():
	return (1.0 if J.t(wxIs("heat")) else 0.0)

static func wxFrozen():
	return (1.0 if J.t(wxIs("snow")) else 0.0)

static func wxFogHide(e = null):
	var _t1 = wxIs("fog")
	var _t2 = ((not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((J.bor(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 0.0) <= 1.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = ((not not (e is Array or e is Dictionary or (e and e == e))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return ((not J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)

static func wxSight():
	return (1.0 if J.t(wxIs("fog")) else 0.0)

static func wxAmbush():
	return (WX_AMBUSH if J.t(wxIs("fog")) else 1.0)

static func wxCrit():
	return (WX_BLOOD_CRIT if J.t(wxIs("bloodrain")) else 0.0)

static func wxRaise():
	return (WX_BLOOD_RAISE if J.t(wxIs("bloodrain")) else 0.0)

static func wxTro():
	return (WX_HARVEST_TRO if J.eq(seasonNow(), "harvest") else 1.0)

static func wxEmb():
	return (1.0 if J.eq(seasonNow(), "thaw") else ((-1.0) if J.eq(seasonNow(), "harvest") else 0.0))

static func wxGarden(d = null):
	return (1.0 if (J.eq(seasonNow(), "thaw") and J.ge(d, 1.0)) else 0.0)

static func wxDeed(g = null):
	return J.m_max_v([(WX_ULM if (J.eq(seasonNow(), "harvest") and (g is String and g == "ulm")) else 1.0), wxGod(g)])

static func wxStep():
	return (1.0 if J.eq(seasonNow(), "sun") else 0.0)

static func wxLong(d = null):
	return (1.0 if ((J.t(wxIs("snow")) or J.eq(seasonNow(), "dark")) and J.ge(d, 3.0)) else 0.0)

static func wxFord():
	return wxIs("rain")

static func wxSun(m = null):
	return (WX_SUN_K if ((((((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sun"))) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"), 0.0)) and (m is Array or m is Dictionary or (m and m == m))) and (not J.eq((m.get("id") if m is Dictionary else J.g(m, "id")), "p"))) else 1.0)

static func wxRunStart(r = null):
	if ((not (r is Array or r is Dictionary or (r and r == r)) or (not J.eq(seasonNow(), "sun"))) or J.eq((L_GameData.S.get("sunD") if L_GameData.S is Dictionary else J.g(L_GameData.S, "sunD")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))):
		return null
	if L_GameData.S is Dictionary: L_GameData.S["sunD"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
	else: J.sk(L_GameData.S, "sunD", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	if r is Dictionary: r["sun"] = 1.0
	else: J.sk(r, "sun", 1.0)

static func wxRegen(r = null, g = null):
	if (not J.t(wxIs("heat")) or not (r is Array or r is Dictionary or (r and r == r))):
		return g
	if r is Dictionary: r["hx"] = J.add(((r.get("hx") if r is Dictionary else J.g(r, "hx")) if J.t((r.get("hx") if r is Dictionary else J.g(r, "hx"))) else 0.0), (J.n(g) * J.n(WX_HEAT_REGEN)))
	else: J.sk(r, "hx", J.add(((r.get("hx") if r is Dictionary else J.g(r, "hx")) if J.t((r.get("hx") if r is Dictionary else J.g(r, "hx"))) else 0.0), (J.n(g) * J.n(WX_HEAT_REGEN))))
	var x = J.m_floor((r.get("hx") if r is Dictionary else J.g(r, "hx")))
	var _o1 = r
	var _t2 = (J.n((_o1.get("hx") if _o1 is Dictionary else J.g(_o1, "hx"))) - J.n(x))
	if _o1 is Dictionary: _o1["hx"] = _t2
	else: J.sk(_o1, "hx", _t2)
	return J.m_max_v([0.0, (J.n(g) - J.n(x))])

static func wxStorm(r = null):
	if (((not J.t(wxIs("storm")) or not (r is Array or r is Dictionary or (r and r == r))) or not J.gt((r.get("turn") if r is Dictionary else J.g(r, "turn")), 0.0)) or J.t(J.mod((r.get("turn") if r is Dictionary else J.g(r, "turn")), WX_STORM_EVERY))):
		return null
	var _f1 = func(m = null):
		return J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)
	var L_ = J.mc_concat(L_GameRuns.liveFoes(), J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1))
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return null
	var u = J.gi(L_, J.m_floor((J.m_random() * (float(L_.size()) if L_ is Array else J.length_(L_)))))
	var d = J.m_max_v([1.0, J.m_round((J.n((u.get("maxHp") if u is Dictionary else J.g(u, "maxHp"))) * J.n(WX_STORM)))])
	L_GamePlayer.tally("lightning")
	if ((J.t((u.get("cons") if u is Dictionary else J.g(u, "cons"))) and J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), u)) and J.t(wxK("workshop", "heal"))):
		if u is Dictionary: u["hp"] = J.m_min_v([(u.get("maxHp") if u is Dictionary else J.g(u, "maxHp")), J.add((u.get("hp") if u is Dictionary else J.g(u, "hp")), d)])
		else: J.sk(u, "hp", J.m_min_v([(u.get("maxHp") if u is Dictionary else J.g(u, "maxHp")), J.add((u.get("hp") if u is Dictionary else J.g(u, "hp")), d)]))
		L_GamePlayer.tally("wxConsHeal")
		J.fcall(L_GameRuns.log_, [(((("Lightning strikes " + J.s((u.get("nick") if u is Dictionary else J.g(u, "nick")))) + ", and the iron drinks it: +") + J.s(d)) + " HP."), "ok"])
		return null
	if u is Dictionary: u["hp"] = J.m_max_v([1.0, (J.n((u.get("hp") if u is Dictionary else J.g(u, "hp"))) - J.n(d))])
	else: J.sk(u, "hp", J.m_max_v([1.0, (J.n((u.get("hp") if u is Dictionary else J.g(u, "hp"))) - J.n(d))]))
	J.fcall(L_GameRuns.log_, [(((("Lightning strikes " + J.s(((u.get("nick") if u is Dictionary else J.g(u, "nick")) if J.t((u.get("nick") if u is Dictionary else J.g(u, "nick"))) else L_GameSkillsMarket.theName((u.get("name") if u is Dictionary else J.g(u, "name")))))) + " for ") + J.s(d)) + "."), ("bad" if J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), u) else "ok")])

static func wxName(k = null):
	return J.g((J.gi(WEATHER, k) if J.t(J.gi(WEATHER, k)) else (WEATHER.get("clear") if WEATHER is Dictionary else J.g(WEATHER, "clear"))), "name")

static func wxLine():
	if not (WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)):
		return ""
	var s = seasonOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	var w = wxNow()
	return (((((((J.s((s.get("name") if s is Dictionary else J.g(s, "name"))) + ", day ") + J.s(seasonDay())) + " of ") + J.s(SEASON_LEN)) + ". ") + J.s(wxName(w))) + ("." if (w is String and w == "clear") else (": " + J.s(J.g(J.gi(WEATHER, w), "d")))))

static func wxDawnLine():
	if not (WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)):
		return ""
	var w = wxNow()
	var m = (((((" " + ((J.s(J.g(seasonOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))), "name")) + " begins. ") if J.eq(seasonDay(), 1.0) else "")) + ((("Today is " + J.s(J.g(J.gi(FESTS, seasonNow()), "name"))) + ". ") if J.eq(seasonDay(), FEST_DAY) else "")) + "The sky: ") + J.s(wxName(w))) + ".")
	if J.t(wxSeen()):
		m = (J.s(m) + ((" Tomorrow: " + J.s(wxName(wxOf(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0))))) + "."))
		pass
	return m

static func wxDawn():
	if not (WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)):
		return null
	wxSeasonStory()
	wxReap()
	if J.eq(seasonDay(), 1.0):
		L_GamePlayer.tally("seasons")
		pass
	if ((J.gt((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), YEAR_LEN) and J.eq(seasonDay(), 1.0)) and J.eq(seasonIx(), 0.0)):
		L_GamePlayer.tally("years")
		pass

static func wxWin(r = null):
	if (not (WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) or not (r is Array or r is Dictionary or (r and r == r))):
		return null
	var w = wxNow()
	if (w is String and w == "storm"):
		L_GamePlayer.tally("stormWins")
		pass
	if (w is String and w == "snow"):
		L_GamePlayer.tally("snowWins")
		pass

static func wxRaised():
	if ((WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) and J.t(wxIs("bloodrain"))):
		L_GamePlayer.tally("bloodRaised")
		pass

static func wxFix(g = null):
	wxCallFix(g)
	if ((not J.eq(J.typeof_((g.get("wxs") if g is Dictionary else J.g(g, "wxs"))), "number")) or not J.is_finite_((g.get("wxs") if g is Dictionary else J.g(g, "wxs")))):
		J.del(g, "wxs")
		pass
	else:
		if g is Dictionary: g["wxs"] = J.mod(J.m_floor(J.m_abs((g.get("wxs") if g is Dictionary else J.g(g, "wxs")))), 2147483647.0)
		else: J.sk(g, "wxs", J.mod(J.m_floor(J.m_abs((g.get("wxs") if g is Dictionary else J.g(g, "wxs")))), 2147483647.0))
		pass
	if (not J.eq(J.typeof_((g.get("sunD") if g is Dictionary else J.g(g, "sunD"))), "number")):
		J.del(g, "sunD")
		pass
	if (not J.call_static("Number", "isInteger", [(g.get("wxb") if g is Dictionary else J.g(g, "wxb"))]) or J.lt((g.get("wxb") if g is Dictionary else J.g(g, "wxb")), 0.0)):
		J.del(g, "wxb")
		pass

static func festToday(s = null):
	var _t1 = (J.eq(seasonDay(), FEST_DAY) if J.t(((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) else WX_ON)) else ((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) else WX_ON))
	return (((not (s is Array or s is Dictionary or (s and s == s))) if J.t((not (s is Array or s is Dictionary or (s and s == s)))) else J.eq(seasonNow(), s)) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func pyresWeek():
	var _t1 = (J.eq(seasonNow(), "sun") if J.t(((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) else WX_ON)) else ((not not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) if (WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) else WX_ON))
	var _t2 = (J.ge(seasonDay(), FEST_DAY) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.lt(seasonDay(), J.add(FEST_DAY, FEST_WEEK)) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func wxFav():
	return (2.0 if J.t(festToday("thaw")) else 1.0)

static func wxPyresTier():
	return ((-1.0) if J.t(pyresWeek()) else 0.0)

static func wxPyresPay():
	return (0.5 if J.t(pyresWeek()) else 1.0)

static func wxHonor(d = null):
	return (FEST_NAMES if ((((WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) and (d != null)) and J.eq(seasonDay(d), FEST_DAY)) and J.eq(J.g(seasonOf(d), "id"), "dark")) else 0.0)

static func wxOil():
	return (not J.t(wxIs("snow")))

static func wxGod(id = null):
	var s = J.gi(GOD_SEASON, id)
	return (WX_GOD if ((((WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and (s is Array or s is Dictionary or (s and s == s))) and J.eq(seasonNow(), s)) else 1.0)

static func wxVariants(list = null, di = null, _room = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (((((((((not (WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) or not (r is Array or r is Dictionary or (r and r == r))) or J.t((r.get("trial") if r is Dictionary else J.g(r, "trial")))) or J.t((r.get("rift") if r is Dictionary else J.g(r, "rift")))) or J.t((r.get("sv") if r is Dictionary else J.g(r, "sv")))) or J.t((r.get("rg") if r is Dictionary else J.g(r, "rg")))) or J.t((r.get("rk") if r is Dictionary else J.g(r, "rk")))) or J.t((r.get("wk") if r is Dictionary else J.g(r, "wk")))) or J.t((r.get("tw") if r is Dictionary else J.g(r, "tw")))) or J.t((r.get("siege") if r is Dictionary else J.g(r, "siege")))):
		return null
	var s = seasonNow()
	var V = J.gi(WX_VARS, s)
	if ((V is Array or V is Dictionary or (V and V == V)) and J.mc_includes((V.get("gates") if V is Dictionary else J.g(V, "gates")), di)):
		for e in J.iter(list):
			if ((J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))) or J.t((e.get("wxv") if e is Dictionary else J.g(e, "wxv")))) or J.ge(J.m_random(), WX_VAR)):
				continue
				pass
			if e is Dictionary: e["wxv"] = s
			else: J.sk(e, "wxv", s)
			if e is Dictionary: e["name"] = ((J.s((V.get("pre") if V is Dictionary else J.g(V, "pre"))) + " ") + J.s((e.get("name") if e is Dictionary else J.g(e, "name"))))
			else: J.sk(e, "name", ((J.s((V.get("pre") if V is Dictionary else J.g(V, "pre"))) + " ") + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))))
			if e is Dictionary: e["res"] = J.call_static("Object", "assign", [{}, ((e.get("res") if e is Dictionary else J.g(e, "res")) if J.t((e.get("res") if e is Dictionary else J.g(e, "res"))) else {})])
			else: J.sk(e, "res", J.call_static("Object", "assign", [{}, ((e.get("res") if e is Dictionary else J.g(e, "res")) if J.t((e.get("res") if e is Dictionary else J.g(e, "res"))) else {})]))
			J.si((e.get("res") if e is Dictionary else J.g(e, "res")), (V.get("res") if V is Dictionary else J.g(V, "res")), J.add((J.gi((e.get("res") if e is Dictionary else J.g(e, "res")), (V.get("res") if V is Dictionary else J.g(V, "res"))) if J.t(J.gi((e.get("res") if e is Dictionary else J.g(e, "res")), (V.get("res") if V is Dictionary else J.g(V, "res")))) else 0.0), WX_VAR_RES))
			L_GamePlayer.tally("wxVariants")
			pass
		pass
	var _f1 = func(e_1 = null):
		return (e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss"))
	if (((s is String and s == "harvest") and not J.mc_some(list, _f1)) and J.lt(J.m_random(), WX_SCARE)):
		var _f2 = func(e_2 = null):
			return ((not J.t((e_2.get("elite") if e_2 is Dictionary else J.g(e_2, "elite")))) if J.t((not J.t((e_2.get("boss") if e_2 is Dictionary else J.g(e_2, "boss"))))) else (not J.t((e_2.get("boss") if e_2 is Dictionary else J.g(e_2, "boss")))))
		var t = J.mc_find(list, _f2)
		if (t is Array or t is Dictionary or (t and t == t)):
			if t is Dictionary: t["name"] = "Scarecrow-thing"
			else: J.sk(t, "name", "Scarecrow-thing")
			if t is Dictionary: t["elite"] = true
			else: J.sk(t, "elite", true)
			if t is Dictionary: t["wxv"] = "scare"
			else: J.sk(t, "wxv", "scare")
			var _t3 = J.m_round((J.n((t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))) * 1.6))
			if t is Dictionary: t["hp"] = _t3
			else: J.sk(t, "hp", _t3)
			if t is Dictionary: t["maxHp"] = _t3
			else: J.sk(t, "maxHp", _t3)
			if t is Dictionary: t["atk"] = J.m_max_v([1.0, J.m_round((J.n((t.get("atk") if t is Dictionary else J.g(t, "atk"))) * 1.3))])
			else: J.sk(t, "atk", J.m_max_v([1.0, J.m_round((J.n((t.get("atk") if t is Dictionary else J.g(t, "atk"))) * 1.3))]))
			if t is Dictionary: t["res"] = J.call_static("Object", "assign", [{}, ((t.get("res") if t is Dictionary else J.g(t, "res")) if J.t((t.get("res") if t is Dictionary else J.g(t, "res"))) else {}), {"fire": (-0.25)}])
			else: J.sk(t, "res", J.call_static("Object", "assign", [{}, ((t.get("res") if t is Dictionary else J.g(t, "res")) if J.t((t.get("res") if t is Dictionary else J.g(t, "res"))) else {}), {"fire": (-0.25)}]))
			L_GamePlayer.tally("scarecrows")
			pass
		pass

static func wxReap():
	if ((not J.t(festToday("harvest")) or not J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))) or (not J.eq(J.typeof_(J.fv(L_GameVillages.vilSt)), "function"))):
		return false
	var _f1 = func(x = null):
		var _t2 = (not J.t(L_GameVillages.vilGone(x)))
		return (J.ge(L_GameVillages.vilSt(x), FEST_REAP) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var v = J.mc_find(L_GameVillages.VIL_IDS, _f1)
	if not (v is Array or v is Dictionary or (v and v == v)):
		return false
	var c = {"name": "Farmhand", "base": "Militia Spearman", "role": "vanguard", "rankI": J.m_min_v([(J.n(L_GameData.GATE_N) - 1.0), J.m_max_v([0.0, L_GamePhasesTown.topGate()])]), "lvl": J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 2.0)]), "hf": 1.1, "af": 1.0, "boss": false, "elite": false}
	if (J.t(L_GamePhasesTown.bl("embalm")) and J.t(L_GameTown2.embKeep(c, true))):
		L_GamePlayer.tally("reaped")
		L_GamePlayer.notify((("The Reaping: " + J.s(J.g(J.gi(L_GameVillages.VILLAGES, v), "name"))) + " sends you one of its own, laid out in a cart. The body waits in your Embalmery."), "ok")
		return true
	return false

static func wxNames():
	if J.t(festToday("dark")):
		L_GamePlayer.tally("nightNames")
		pass

static func wxCallGod():
	var id = L_GamePantheon.faithOf()
	return (id if ((((WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.t(J.gi(WX_CALLS, id))) and J.ge(L_GamePantheon.faithRank(id), WX_CALL_RANK)) else null)

static func wxCallWhy():
	return ((("Vesh or Morrow at rank " + J.s(WX_CALL_RANK)) + ".") if not J.t(wxCallGod()) else ("Once a week." if (J.t((L_GameData.S.get("wxCall") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wxCall"))) and J.eq(J.g((L_GameData.S.get("wxCall") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wxCall")), "w"), L_GameVillages.vilWeek())) else ("Only in town." if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else "")))

static func wxCall():
	if J.t(wxCallWhy()):
		return false
	var id = wxCallGod()
	var k = J.gi(WX_CALLS, id)
	if L_GameData.S is Dictionary: L_GameData.S["wxCall"] = {"d": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "k": k, "w": L_GameVillages.vilWeek()}
	else: J.sk(L_GameData.S, "wxCall", {"d": J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), "k": k, "w": L_GameVillages.vilWeek()})
	L_GamePlayer.tally("wxCalls")
	L_GamePlayer.notify((((J.s(J.g(J.gi(L_GamePantheon.FAITH, id), "short")) + " answers: tomorrow will be ") + J.mc_toLowerCase(J.g(J.gi(WEATHER, k), "name"))) + "."), "ok")
	return true

static func wxCallFix(g = null):
	var c = (g.get("wxCall") if g is Dictionary else J.g(g, "wxCall"))
	if ((((c is Array or c is Dictionary or (c and c == c)) and J.eq(J.typeof_(c), "object")) and J.t(J.gi(WEATHER, (c.get("k") if c is Dictionary else J.g(c, "k"))))) and J.call_static("Number", "isInteger", [(c.get("d") if c is Dictionary else J.g(c, "d"))])):
		if g is Dictionary: g["wxCall"] = {"d": (c.get("d") if c is Dictionary else J.g(c, "d")), "k": (c.get("k") if c is Dictionary else J.g(c, "k")), "w": J.m_floor((J.n((c.get("w") if c is Dictionary else J.g(c, "w"))) if J.t(J.n((c.get("w") if c is Dictionary else J.g(c, "w")))) else 0.0))}
		else: J.sk(g, "wxCall", {"d": (c.get("d") if c is Dictionary else J.g(c, "d")), "k": (c.get("k") if c is Dictionary else J.g(c, "k")), "w": J.m_floor((J.n((c.get("w") if c is Dictionary else J.g(c, "w"))) if J.t(J.n((c.get("w") if c is Dictionary else J.g(c, "w")))) else 0.0))})
		pass
	else:
		J.del(g, "wxCall")
		pass

static func wxSeasonStory():
	if ((WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) and J.eq(seasonDay(), 1.0)):
		L_GameFaithStory.unlockStory(("season_" + J.s(seasonNow())))
		pass

static func wxRowOn(r = null, s = null, w = null):
	return (J.eq((r.get("s") if r is Dictionary else J.g(r, "s")), s) if J.t((r.get("s") if r is Dictionary else J.g(r, "s"))) else (J.eq((r.get("w") if r is Dictionary else J.g(r, "w")), w) if J.t((r.get("w") if r is Dictionary else J.g(r, "w"))) else festToday((r.get("f") if r is Dictionary else J.g(r, "f")))))

static var _wx_rule := {}
static var _wx_last := {}   # sys -> [day, weather, rule]: the last answer, checked without building the key
static func wxRule(sys = null):
	var c = _wx_rule_of(sys)
	return c.duplicate() if c is Dictionary else c

static func _wx_rule_of(sys):   # wxRule's remembered answer itself (callers that only read it skip the copy)
	var S_ = L_GameData.S
	if not J.t(WX_ON) or not J.t(S_): return null
	var w = wxNow()
	var day = J.g(S_, "day")
	var last = _wx_last.get(sys) if sys is String else null
	if last != null and _same(last[0], day) and _same(last[1], w): return last[2]
	var key := "%s|%s|%s" % [J.s(sys), J.s(day), J.s(w)]
	var o = null
	if _wx_rule.has(key):
		o = _wx_rule[key]
	else:
		var s = seasonNow()
		for r in J.iter(WX_SYS):
			if J.eq(J.g(r, "sys"), sys) and J.t(wxRowOn(r, s, w)):
				if not J.t(o): o = {}
				J.obj_assign(o, J.g(r, "k"))
		if _wx_rule.size() > 2000: _wx_rule.clear()
		_wx_rule[key] = o
	if sys is String: _wx_last[sys] = [day, w, o]
	return o

static func _same(a, b) -> bool:
	return typeof(a) == typeof(b) and a == b

static func wxK(sys = null, k = null, d = null):
	var R = _wx_rule_of(sys)
	if not J.t(R): return d
	var v = J.gi(R, k)
	return v if v != null else d

static func wxToday():
	if (not (WX_ON is Array or WX_ON is Dictionary or (WX_ON and WX_ON == WX_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))):
		return []
	var s = seasonNow()
	var w = wxNow()
	var _f1 = func(r = null):
		var _f2 = func():
			var _xs3 = J.exc_save()
			return (not not J.t(J.mcall(WX_SYS_OPEN, J.key((r.get("sys") if r is Dictionary else J.g(r, "sys"))), [])))
		var _t4 = wxRowOn(r, s, w)
		return (((not J.t(J.gi(WX_SYS_OPEN, (r.get("sys") if r is Dictionary else J.g(r, "sys"))))) if J.t((not J.t(J.gi(WX_SYS_OPEN, (r.get("sys") if r is Dictionary else J.g(r, "sys")))))) else J.fcall(_f2, [])) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var _f5 = func(r_1 = null):
		return (r_1.get("t") if r_1 is Dictionary else J.g(r_1, "t"))
	return J.mc_map(J.mc_filter(WX_SYS, _f1), _f5)

static func wxSysCxHTML():
	var _f1 = func(r = null):
		var _f2 = func(x = null):
			return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), (r.get("s") if r is Dictionary else J.g(r, "s")))
		return (J.g(J.mc_find(SEASONS, _f2), "name") if J.t((r.get("s") if r is Dictionary else J.g(r, "s"))) else (wxName((r.get("w") if r is Dictionary else J.g(r, "w"))) if J.t((r.get("w") if r is Dictionary else J.g(r, "w"))) else J.g(J.gi(FESTS, (r.get("f") if r is Dictionary else J.g(r, "f"))), "name")))
	var nm = _f1
	var _f3 = func(r_1 = null):
		return L_UiCodex.cxRow(((J.s(J.fcall(nm, [r_1])) + ": ") + J.s(J.gi(WX_SYS_NAME, (r_1.get("sys") if r_1 is Dictionary else J.g(r_1, "sys"))))), (r_1.get("t") if r_1 is Dictionary else J.g(r_1, "t")))
	return ("<p class=\"group-h\">The seasons and the weather in every house</p>" + J.s(L_UiCodex.cxList(J.mc_map(WX_SYS, _f3))))

