# Translated from src/game-spirit.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameSpirit
extends RefCounted

static var SPIRIT_ON = null
static var SPIRIT_CH = null
static var SPIRIT_CH_ELITE = null
static var LANTERN = null
static var LANTERN_ALT = null
static var LANTERN_ALT_LV = null
static var SO_EMP_MAX = null
static var SO_EMP = null
static var SO_MAST = null
static var SO_TIER_TOP = null
static var ESS_SOULS = null
static var SOCK = null
static var SOCK_BOSS = null
static var SO_SL = null
static var SPELL_MAX = null
static var WISP_MAX = null
static var WISP_ESS = null
static var BOSS_CALL = null
static var SPELL_STANCE = null
static var SPELL_THORN = null
static var SPELL = null
static var WISP_OF = null
static var WISP_TXT = null

static func _top():
	SPIRIT_ON = true
	SPIRIT_CH = 0.4
	SPIRIT_CH_ELITE = 0.6
	LANTERN = 6.0
	LANTERN_ALT = 2.0
	LANTERN_ALT_LV = 4.0
	SO_EMP_MAX = 5.0
	SO_EMP = 0.1
	SO_MAST = {"known": 1.1, "mastered": 1.25, "ledgered": 1.5}
	SO_TIER_TOP = 5.0
	ESS_SOULS = 3.0
	var _f1 = func(v = null):
		return (("A Bone Ward of " + J.s(pcs(v))) + " of your max HP at the start of every room")
	var _f2 = func(v_1 = null):
		return (("Your minions take " + J.s(pcs(v_1))) + " less damage")
	var _f3 = func(v_2 = null):
		return (("Your first Strike each room deals " + J.s(pcs(v_2))) + " more")
	var _f4 = func(v_3 = null):
		return (("Your first skill each room costs " + J.s(pcs(J.m_min_v([1.0, v_3])))) + " less mana")
	var _f5 = func(v_4 = null):
		return (("Strike gives " + J.s(J.m_round(v_4))) + " more mana")
	var _f6 = func(v_5 = null):
		return (("Mana thieves drain " + J.s(pcs(J.m_min_v([1.0, v_5])))) + " less from you")
	var _f7 = func(v_6 = null):
		return (("Soul Siphon gives back " + J.s(pcs(v_6))) + " of its mana")
	var _f8 = func(v_7 = null):
		return (("Failed raises leave a spirit " + J.s(pcs(v_7))) + " more often")
	var _f9 = func(v_8 = null):
		return (("Strike deals " + J.s(pcs(v_8))) + " more for every minion standing (up to 5)")
	var _f10 = func(v_9 = null):
		return (("You take " + J.s(pcs(v_9))) + " less damage for every minion standing (up to 5)")
	var _f11 = func(v_10 = null):
		return (("A foe your Strike kills bursts for " + J.s(pcs(v_10))) + " of the blow on every other foe")
	var _f12 = func(v_11 = null):
		return (("Bombers' bursts deal " + J.s(pcs(J.m_min_v([0.9, v_11])))) + " less to your army")
	var _f13 = func(v_12 = null):
		return (("Corpse Explosion deals " + J.s(pcs(v_12))) + " more")
	var _f14 = func(v_13 = null):
		return (("Strike tears " + J.s(pcs(v_13))) + " more off a foe's shield")
	var _f15 = func(v_14 = null):
		return (("Strike deals " + J.s(pcs(v_14))) + " more to foes below half HP")
	var _f16 = func(v_15 = null):
		return (("Strike deals " + J.s(pcs(v_15))) + " more to elites and bosses")
	var _f17 = func(v_16 = null):
		return (("Every other turn you take " + J.s(pcs(v_16))) + " less damage")
	var _f18 = func(v_17 = null):
		return (("Strike hexes its target " + J.s(pcs(J.m_min_v([1.0, v_17])))) + " of the time")
	var _f19 = func(v_18 = null):
		return (((("Your curses last " + J.s(J.m_max_v([1.0, J.m_round(v_18)]))) + " turn") + ("s" if (J.m_round(v_18) > 1.0) else "")) + " longer")
	var _f20 = func(v_19 = null):
		return (("A foe your Strike kills heals you " + J.s(pcs(v_19))) + " of your max HP")
	var _f21 = func(v_20 = null):
		return (("Strike deals " + J.s(pcs(v_20))) + " more to foes at full HP")
	var _f22 = func(v_21 = null):
		return (("Blows on you reflect " + J.s(pcs(v_21))) + " back")
	var _f23 = func(v_22 = null):
		return (("Strike deals " + J.s(pcs(v_22))) + " more for every foe fallen this room (up to 5)")
	var _f24 = func(v_23 = null):
		return (((("Unholy Frenzy lasts " + J.s(J.m_max_v([1.0, J.m_round(v_23)]))) + " turn") + ("s" if (J.m_round(v_23) > 1.0) else "")) + " longer")
	SOCK = {"shield": {"w": null, "a": {"fx": "ward", "v": 0.05, "d": _f1}, "r": {"fx": "mguard", "v": 0.04, "d": _f2}}, "ambush": {"w": {"fx": "amb", "v": 0.25, "d": _f3}, "a": null, "r": {"fx": "sk1", "v": 0.5, "d": _f4}}, "thief": {"w": {"fx": "smana", "v": 2.0, "d": _f5}, "a": {"fx": "drain", "v": 0.5, "d": _f6}, "r": {"fx": "siphm", "v": 0.1, "d": _f7}}, "call": {"w": {"fx": "spk", "v": 0.1, "d": _f8}, "a": {"st": "hp", "v": 1.0}, "r": {"st": "raise", "v": 1.0}}, "pack": {"w": {"fx": "pack", "v": 0.02, "d": _f9}, "a": {"fx": "packdr", "v": 0.015, "d": _f10}, "r": {"st": "mpow", "v": 1.0}}, "bomb": {"w": {"fx": "burst", "v": 0.1, "d": _f11}, "a": {"fx": "bombdr", "v": 0.3, "d": _f12}, "r": {"fx": "ce", "v": 0.15, "d": _f13}}, "sapper": {"w": {"fx": "sap", "v": 1.0, "d": _f14}, "a": {"st": "ward", "v": 1.0}, "r": {"st": "atk", "v": 1.0}}, "skirm": {"w": {"fx": "low", "v": 0.1, "d": _f15}, "a": {"st": "hp", "v": 1.0}, "r": {"st": "crit", "v": 1.0}}, "stance": {"w": {"fx": "big", "v": 0.1, "d": _f16}, "a": {"fx": "brace", "v": 0.1, "d": _f17}, "r": {"st": "constitution", "v": 1.0}}, "hexer": {"w": {"fx": "hex", "v": 0.1, "d": _f18}, "a": {"st": "will", "v": 1.0}, "r": {"fx": "curse", "v": 1.0, "d": _f19}}, "marker": {"w": {"st": "crit", "v": 1.0}, "a": null, "r": {"st": "mpow", "v": 1.0}}, "purify": {"w": {"fx": "kheal", "v": 0.03, "d": _f20}, "a": {"st": "hp", "v": 1.0}, "r": {"st": "intelligence", "v": 1.0}}, "burrow": {"w": {"fx": "full", "v": 0.1, "d": _f21}, "a": {"st": "hp", "v": 1.0}, "r": {"st": "mana", "v": 1.0}}, "thorns": {"w": null, "a": {"fx": "reflect", "v": 0.08, "d": _f22}, "r": null}, "frenzy": {"w": {"fx": "fz", "v": 0.05, "d": _f23}, "a": null, "r": {"fx": "frz", "v": 1.0, "d": _f24}}, "banner": {"w": {"st": "mpow", "v": 1.0}, "a": {"st": "hp", "v": 1.0}, "r": {"st": "mpow", "v": 2.0}}}
	var _f25 = func(v_24 = null):
		return (("Strike has a " + J.s(pcs(J.m_min_v([1.0, v_24])))) + " chance to call the boss's echo: 60% of the blow again as shadow")
	var _f26 = func(v_25 = null):
		return (("You take " + J.s(pcs(v_25))) + " less damage")
	SOCK_BOSS = {"w": {"fx": "echo", "v": 0.1, "d": _f25}, "a": {"fx": "bdr", "v": 0.05, "d": _f26}, "r": {"st": "mpow", "v": 2.0}}
	SO_SL = {"weapon": "w", "armor": "a", "relic": "r"}
	var _f27 = func():
		return J.ge(L_GamePlayer.T_("lanternFull"), 1.0)
	var _f28 = func():
		return J.ge(L_GamePlayer.T_("bossSocket"), 1.0)
	var _f29 = func():
		return J.ge(L_GamePlayer.T_("essence"), 300.0)
	var _f30 = func():
		return J.ge(L_GamePlayer.T_("soKitN"), (float(L_GameKits.KIT_IDS.size()) if L_GameKits.KIT_IDS is Array else J.length_(L_GameKits.KIT_IDS)))
	var _f31 = func(_p0 = null):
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
	J.mc_forEach([["sp_lantern", "Lantern Bearer", "Fill the Spirit Lantern in one run.", _f27, {"raise": 2.0}, 2.0], ["sp_king", "King in a Gem", "Bind a boss's spirit into a piece of gear.", _f28, {"mpow": 3.0}, 3.0], ["sp_hoard", "Hoarder of Souls", "Bank 300 Soul Essence.", _f29, {"mana": 20.0}, 4.0], ["sp_sixteen", "Bound Sixteen", "Bind a spirit of every one of the sixteen kits.", _f30, {"mpow": 5.0}, 5.0]], _f31)
	SPELL_MAX = 3.0
	WISP_MAX = 10.0
	WISP_ESS = 3.0
	BOSS_CALL = 20.0
	SPELL_STANCE = 0.5
	SPELL_THORN = 0.3
	SPELL = J.data("game_spirit", "SPELL")
	WISP_OF = J.data("game_spirit", "WISP_OF")
	WISP_TXT = {"mpow": "+1% minion power", "drp": "1% less damage taken", "manap": "+1% max mana", "raise": "+1% raise chance"}
	var _f32 = func():
		return J.ge(L_GamePlayer.T_("wisps"), WISP_MAX)
	var _f33 = func(_p0 = null):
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
	J.mc_forEach([["sp_wisp", "Will-o'-Wisp", "Free ten spirits as wisps.", _f32, {"mpow": 3.0}, 4.0]], _f33)

static func pcs(v = null):
	return (J.s(J.div(J.m_round((J.n(v) * 1000.0)), 10.0)) + "%")

static func spiritKey(n = null, t = null):
	return ((J.s(n) + "|") + J.s(J.bor(t, 0.0)))

static func spiritParse(k = null):
	var i = J.mc_lastIndexOf(J.s(k), "|")
	var _t2 = null
	if J.lt(i, 0.0):
		_t2 = null
	else:
		var _t3 = J.n(J.mc_slice(k, J.add(i, 1.0)))
		_t2 = {"n": J.mc_slice(k, 0.0, i), "t": (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else 0.0)}
	return _t2

static func spiritBoss(n = null):
	return L_GameData.bossKind(n)

static func spiritKit(n = null):
	return (null if J.t(spiritBoss(n)) else (J.gi(L_GameKits.KIT_OF, n) if J.t(J.gi(L_GameKits.KIT_OF, n)) else null))

static func spiritOk(n = null):
	var _t2 = (not not (n is Array or n is Dictionary or (n and n == n)))
	if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		var _t3 = spiritBoss(n)
		_t2 = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else (not not J.t(J.gi(L_GameKits.KIT_OF, n))))
	return _t2

static func spiritName(n = null):
	return (("" if J.t(spiritBoss(n)) else "") + J.s(n))

static func lanternCap():
	return J.add(J.add(J.add(LANTERN, (LANTERN_ALT if J.ge(L_GamePhasesTown.bl("altar"), LANTERN_ALT_LV) else 0.0)), L_GamePurse.rsLantern()), L_GameWx.wxK("spirit", "lantern", 0.0))

static func spiritTier(r = null):
	return J.m_max_v([0.0, J.m_min_v([((float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)) - 1.0), J.bor(((r.get("di") if r is Dictionary else J.g(r, "di")) if (r is Array or r is Dictionary or (r and r == r)) else r), 0.0)])])

static func spiritCh(c = null):
	return J.m_max_v([0.0, J.m_min_v([1.0, J.add(J.add((1.0 if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) else (SPIRIT_CH_ELITE if J.t((c.get("elite") if c is Dictionary else J.g(c, "elite"))) else SPIRIT_CH)), soV("spk")), (0.0 if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) else J.add(L_GameWx.wxK("spirit", "ch", 0.0), L_GameMarks.mkSpirit())))])])

static func spiritFrom(c = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (((not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) or not (r is Array or r is Dictionary or (r and r == r))) or not (c is Array or c is Dictionary or (c and c == c))) or not J.t(spiritOk((c.get("base") if c is Dictionary else J.g(c, "base"))))):
		return false
		pass
	if J.ge(J.m_random(), spiritCh(c)):
		return false
		pass
	if r is Dictionary: r["lantern"] = ((r.get("lantern") if r is Dictionary else J.g(r, "lantern")) if J.t((r.get("lantern") if r is Dictionary else J.g(r, "lantern"))) else [])
	else: J.sk(r, "lantern", ((r.get("lantern") if r is Dictionary else J.g(r, "lantern")) if J.t((r.get("lantern") if r is Dictionary else J.g(r, "lantern"))) else []))
	if J.ge(J.length_((r.get("lantern") if r is Dictionary else J.g(r, "lantern"))), lanternCap()):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (J.s((c.get("name") if c is Dictionary else J.g(c, "name"))) + "'s spirit slips away: your lantern is full."), "c": "bad"})
		return false
		pass
	J.mc_push((r.get("lantern") if r is Dictionary else J.g(r, "lantern")), spiritKey((c.get("base") if c is Dictionary else J.g(c, "base")), spiritTier(r)))
	L_GamePlayer.tally("spirits")
	if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))):
		L_GamePlayer.tally("bossSpirits")
		pass
	if J.ge(J.length_((r.get("lantern") if r is Dictionary else J.g(r, "lantern"))), LANTERN):
		L_GamePlayer.tally("lanternFull", (1.0 if J.eq(J.length_((r.get("lantern") if r is Dictionary else J.g(r, "lantern"))), LANTERN) else 0.0))
		pass
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((((J.s((c.get("name") if c is Dictionary else J.g(c, "name"))) + "'s spirit drifts into your lantern (") + J.s(J.length_((r.get("lantern") if r is Dictionary else J.g(r, "lantern"))))) + "/") + J.s(lanternCap())) + ")."), "c": "ok"})
	return true

static func spiritBank(r = null, res = null):
	if (not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) or not (r is Array or r is Dictionary or (r and r == r))):
		return ""
		pass
	var out = []
	var fell = (res is String and res == "fell")
	var L_ = ((r.get("lantern") if r is Dictionary else J.g(r, "lantern")) if J.t((r.get("lantern") if r is Dictionary else J.g(r, "lantern"))) else [])
	if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		if ((fell is Array or fell is Dictionary or (fell and fell == fell)) and (not J.eq(L_GamePantheon.faithOf(), "vesh"))):
			J.mc_push(out, (((("Your lantern went out when you fell: " + J.s((float(L_.size()) if L_ is Array else J.length_(L_)))) + " spirit") + ("s" if ((float(L_.size()) if L_ is Array else J.length_(L_)) > 1.0) else "")) + " lost."))
			pass
		else:
			if L_GameData.S is Dictionary: L_GameData.S["spirits"] = ((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})
			else: J.sk(L_GameData.S, "spirits", ((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {}))
			for k in J.iter(L_):
				J.si((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k, J.add((J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k) if J.t(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)) else 0.0), 1.0))
				pass
			J.mc_push(out, (((((J.s((float(L_.size()) if L_ is Array else J.length_(L_))) + " spirit") + ("s" if ((float(L_.size()) if L_ is Array else J.length_(L_)) > 1.0) else "")) + " banked in the Spirit Ledger") + (" (Vesh kept the lantern lit)" if (fell is Array or fell is Dictionary or (fell and fell == fell)) else "")) + "."))
			pass
		pass
	if r is Dictionary: r["lantern"] = []
	else: J.sk(r, "lantern", [])
	var e = L_GamePurse.psSpellsKept(r, fell)
	if (e is Array or e is Dictionary or (e and e == e)):
		J.mc_push(out, (("Your spirit spells went unspent: +" + J.s(e)) + " Soul Essence."))
		pass
	var n = (L_GamePurse.psFellSouls(r) if (fell is Array or fell is Dictionary or (fell and fell == fell)) else J.bor((r.get("souls") if r is Dictionary else J.g(r, "souls")), 0.0))
	if J.gt(n, 0.0):
		var b = (J.bor((L_GameData.S.get("soulB") if L_GameData.S is Dictionary else J.g(L_GameData.S, "soulB")), 0.0) + (J.n(n) * (2.0 if J.eq(L_GamePantheon.faithOf(), "choir") else 1.0)))
		var e_1 = J.m_floor(J.div(J.n(b), J.n(ESS_SOULS)))
		if L_GameData.S is Dictionary: L_GameData.S["soulB"] = J.mod(b, ESS_SOULS)
		else: J.sk(L_GameData.S, "soulB", J.mod(b, ESS_SOULS))
		if not J.t((L_GameData.S.get("soulB") if L_GameData.S is Dictionary else J.g(L_GameData.S, "soulB"))):
			J.del(L_GameData.S, "soulB")
			pass
		if J.gt(e_1, 0.0):
			if L_GameData.S is Dictionary: L_GameData.S["essence"] = J.add(((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0), e_1)
			else: J.sk(L_GameData.S, "essence", J.add(((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0), e_1))
			L_GamePlayer.tally("essence", e_1)
			pass
		J.mc_push(out, (((((((((J.s(n) + " unspent Soul") + ("s" if J.gt(n, 1.0) else "")) + " banked") + (((": +" + J.s(e_1)) + " Soul Essence") if J.gt(e_1, 0.0) else "")) + " (") + J.s(J.bor((L_GameData.S.get("soulB") if L_GameData.S is Dictionary else J.g(L_GameData.S, "soulB")), 0.0))) + "/") + J.s(ESS_SOULS)) + " toward the next)."))
		pass
	return J.mc_join(out, " ")

static func soK(so = null):
	if not (so is Array or so is Dictionary or (so and so == so)):
		return 0.0
		pass
	var t = J.m_min_v([1.0, J.div(J.bor((so.get("t") if so is Dictionary else J.g(so, "t")), 0.0), J.n(SO_TIER_TOP))])
	var m = L_GameData.masteryOf((so.get("n") if so is Dictionary else J.g(so, "n")))
	return (((0.6 + (0.4 * J.n(t))) * J.n(((J.gi(SO_MAST, (m.get("id") if m is Dictionary else J.g(m, "id"))) if (m is Array or m is Dictionary or (m and m == m)) else m) if J.t((J.gi(SO_MAST, (m.get("id") if m is Dictionary else J.g(m, "id"))) if (m is Array or m is Dictionary or (m and m == m)) else m)) else 1.0))) * (1.0 + (J.n(SO_EMP) * J.m_min_v([SO_EMP_MAX, J.bor((so.get("emp") if so is Dictionary else J.g(so, "emp")), 0.0)]))))

static func soPow(n = null, slot = null):
	var s = (J.gi(SO_SL, slot) if J.t(J.gi(SO_SL, slot)) else slot)
	if J.t(spiritBoss(n)):
		return (J.gi(SOCK_BOSS, s) if J.t(J.gi(SOCK_BOSS, s)) else null)
		pass
	var k = J.gi(L_GameKits.KIT_OF, n)
	return ((J.gi(J.gi(SOCK, k), s) if J.t(J.gi(J.gi(SOCK, k), s)) else null) if ((k is Array or k is Dictionary or (k and k == k)) and J.t(J.gi(SOCK, k))) else null)

static func soStatVal(it = null, P_ = null, K = null):
	var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	var _t1 = (J.gi(L_GameData.TM, (d.get("set") if d is Dictionary else J.g(d, "set"))) if J.t(J.gi(L_GameData.TM, (d.get("set") if d is Dictionary else J.g(d, "set")))) else (L_GameData.TM[0] if L_GameData.TM is Array and L_GameData.TM.size() > 0 else J.gi(L_GameData.TM, 0.0)))
	var m = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 1.0)
	return J.m_max_v([1.0, J.m_round((((J.n(J.gi(L_GameData.ROLL_KEYS, (P_.get("st") if P_ is Dictionary else J.g(P_, "st")))) * J.n(m)) * J.n((P_.get("v") if P_ is Dictionary else J.g(P_, "v")))) * J.n(K)))])

static func soStat(it = null, k = null):
	if ((not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) or not (it is Array or it is Dictionary or (it and it == it))) or not J.t((it.get("so") if it is Dictionary else J.g(it, "so")))):
		return 0.0
		pass
	var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	if not (d is Array or d is Dictionary or (d and d == d)):
		return 0.0
		pass
	var P_ = soPow(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "n"), (d.get("slot") if d is Dictionary else J.g(d, "slot")))
	if (not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) or (not J.eq((P_.get("st") if P_ is Dictionary else J.g(P_, "st")), k))):
		return 0.0
		pass
	return soStatVal(it, P_, soK((it.get("so") if it is Dictionary else J.g(it, "so"))))

static func soDesc(it = null):
	var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	var P_ = (soPow(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "n"), (d.get("slot") if d is Dictionary else J.g(d, "slot"))) if J.t((it.get("so") if it is Dictionary else J.g(it, "so"))) else (it.get("so") if it is Dictionary else J.g(it, "so")))
	if not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		return ""
		pass
	var K = soK((it.get("so") if it is Dictionary else J.g(it, "so")))
	return (L_UiPanels.statTxt((P_.get("st") if P_ is Dictionary else J.g(P_, "st")), soStatVal(it, P_, K)) if J.t((P_.get("st") if P_ is Dictionary else J.g(P_, "st"))) else J.mcall(P_, "d", [(J.n((P_.get("v") if P_ is Dictionary else J.g(P_, "v"))) * J.n(K))]))

static func soV(fx = null):
	if ((not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) or not J.t((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")))):
		return 0.0
		pass
	var v = 0.0
	for sl in J.iter(L_GameData.GEAR_SLOTS):
		var it = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)
		if ((not (it is Array or it is Dictionary or (it and it == it)) or not J.t((it.get("so") if it is Dictionary else J.g(it, "so")))) or not J.t(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))))):
			continue
			pass
		var P_ = soPow(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "n"), J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot"))
		if ((P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) and J.eq((P_.get("fx") if P_ is Dictionary else J.g(P_, "fx")), fx)):
			v = J.add(v, (J.n((P_.get("v") if P_ is Dictionary else J.g(P_, "v"))) * J.n(soK((it.get("so") if it is Dictionary else J.g(it, "so"))))))
			pass
		pass
	return v

static func soStand():
	var _f1 = func(m = null):
		return J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0)
	return J.m_min_v([5.0, J.length_(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1))])

static func soStrikeK(t = null):
	if (not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return 1.0
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var k = 1.0
	if not J.t((r.get("soA") if r is Dictionary else J.g(r, "soA"))):
		var a = soV("amb")
		if (a is Array or a is Dictionary or (a and a == a)):
			k = (J.n(k) * J.n(J.add(1.0, a)))
			pass
		if r is Dictionary: r["soA"] = 1.0
		else: J.sk(r, "soA", 1.0)
		pass
	k = (J.n(k) * (1.0 + (J.n(soV("pack")) * J.n(soStand()))))
	var _f1 = func(e = null):
		return (e.get("dead") if e is Dictionary else J.g(e, "dead"))
	k = (J.n(k) * (1.0 + (J.n(soV("fz")) * J.m_min_v([5.0, J.length_(J.mc_filter((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f1))]))))
	if (J.t((t.get("boss") if t is Dictionary else J.g(t, "boss"))) or J.t((t.get("elite") if t is Dictionary else J.g(t, "elite")))):
		k = (J.n(k) * J.n(J.add(1.0, soV("big"))))
		pass
	if J.lt((t.get("hp") if t is Dictionary else J.g(t, "hp")), J.div(J.n((t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))), 2.0)):
		k = (J.n(k) * J.n(J.add(1.0, soV("low"))))
		pass
	if J.ge((t.get("hp") if t is Dictionary else J.g(t, "hp")), (t.get("maxHp") if t is Dictionary else J.g(t, "maxHp"))):
		k = (J.n(k) * J.n(J.add(1.0, soV("full"))))
		pass
	var sp = soV("sap")
	if ((sp is Array or sp is Dictionary or (sp and sp == sp)) and J.gt((t.get("shield") if t is Dictionary else J.g(t, "shield")), 0.0)):
		if t is Dictionary: t["shield"] = J.m_max_v([0.0, (J.n((t.get("shield") if t is Dictionary else J.g(t, "shield"))) - J.m_round(((J.n(L_GamePlayer.pAtk()) * J.n(sp)) * 0.5)))])
		else: J.sk(t, "shield", J.m_max_v([0.0, (J.n((t.get("shield") if t is Dictionary else J.g(t, "shield"))) - J.m_round(((J.n(L_GamePlayer.pAtk()) * J.n(sp)) * 0.5)))]))
		pass
	return k

static func soStrikeAfter(t = null, d = null):
	if (not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return null
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var m = J.m_round(soV("smana"))
	if J.gt(m, 0.0):
		if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), m)])
		else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), m)]))
		pass
	var h = soV("hex")
	if ((((h is Array or h is Dictionary or (h and h == h)) and J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)) and J.lt(J.m_random(), h)) and J.t(L_GameGateRules.addSt(t, "hexed", 2.0))):
		J.fcall(L_GameRuns.log_, [(("The bound spirit hexes " + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + "."), "ok"])
		pass
	var e = soV("echo")
	if (((e is Array or e is Dictionary or (e and e == e)) and J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0)) and J.lt(J.m_random(), e)):
		var d2 = J.m_max_v([1.0, J.m_round((J.n(d) * 0.6))])
		L_GameRuns.hurtFoe(t, d2, "shad")
		J.fcall(L_GameRuns.log_, [(("The boss in your gem echoes the blow for " + J.s(d2)) + "."), "ok"])
		pass
	if not J.gt((t.get("hp") if t is Dictionary else J.g(t, "hp")), 0.0):
		var b = soV("burst")
		if (b is Array or b is Dictionary or (b and b == b)):
			var n = J.m_max_v([1.0, J.m_round((J.n(d) * J.n(b)))])
			for o in J.iter(L_GameRuns.liveFoes()):
				if (not J.eq(o, t)):
					L_GameRuns.hurtFoe(o, n, "fire")
					pass
				pass
			pass
		var h_1 = soV("kheal")
		if (h_1 is Array or h_1 is Dictionary or (h_1 and h_1 == h_1)):
			L_GameRuns.healAlly(P_, J.m_round((J.n(L_GamePlayer.pMax()) * J.n(h_1))))
			pass
		pass

static func soRoom(r = null):
	if (not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) or not (r is Array or r is Dictionary or (r and r == r))):
		return null
		pass
	if r is Dictionary: r["soA"] = 0.0
	else: J.sk(r, "soA", 0.0)
	if r is Dictionary: r["soS"] = 0.0
	else: J.sk(r, "soS", 0.0)
	J.del(r, "spU")
	var w = soV("ward")
	if (w is Array or w is Dictionary or (w and w == w)):
		var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
		if P_ is Dictionary: P_["shield"] = J.m_min_v([J.m_round((J.n(L_GamePlayer.pMax()) * 0.6)), J.add(((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(w))))])
		else: J.sk(P_, "shield", J.m_min_v([J.m_round((J.n(L_GamePlayer.pMax()) * 0.6)), J.add(((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield")) if J.t((P_.get("shield") if P_ is Dictionary else J.g(P_, "shield"))) else 0.0), J.m_round((J.n(L_GamePlayer.pMax()) * J.n(w))))]))
		pass

static func soSkK():
	return (J.m_max_v([0.0, (1.0 - J.n(soV("sk1")))]) if (((((SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "soS"))) else 1.0)

static func soDr(a = null, d = null):
	if ((not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) or not J.t((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")))):
		return d
		pass
	var sk_ = spellDr(a)
	if (not (sk_ is float and sk_ == 1.0)):
		d = J.m_max_v([1.0, J.m_round((J.n(d) * J.n(sk_)))])
		pass
	if J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p"):
		var k = ((1.0 - J.m_min_v([0.5, (J.n(soV("packdr")) * J.n((soStand() if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else 0.0)))])) - J.n(soV("bdr")))
		if (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.eq(J.mod(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"), 2.0), 0.0)):
			k = (J.n(k) - J.n(soV("brace")))
			pass
		return (J.m_max_v([1.0, J.m_round((J.n(d) * J.m_max_v([0.3, k])))]) if J.lt(k, 1.0) else d)
		pass
	var g = soV("mguard")
	return (J.m_max_v([1.0, J.m_round((J.n(d) * (1.0 - J.m_min_v([0.5, g]))))]) if (g is Array or g is Dictionary or (g and g == g)) else d)

static func soDrain():
	return (1.0 - J.m_min_v([1.0, soV("drain")]))

static func soBomb():
	return (1.0 - J.m_min_v([0.9, soV("bombdr")]))

static func soCE():
	return J.add(1.0, soV("ce"))

static func soCurse():
	var v = soV("curse")
	return (J.m_max_v([1.0, J.m_round(v)]) if (v is Array or v is Dictionary or (v and v == v)) else 0.0)

static func soFrenzy():
	var v = soV("frz")
	return (J.m_max_v([1.0, J.m_round(v)]) if (v is Array or v is Dictionary or (v and v == v)) else 0.0)

static func soReflect():
	return J.add(soV("reflect"), spellThorn())

static func soSiph():
	return soV("siphm")

static func spiritHave(k = null):
	return J.bor((J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else (L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))), 0.0)

static func soBindWhy(k = null, it = null):
	if not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)):
		return "Spirits are off."
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if not J.t(L_GamePhasesTown.bl("altar")):
		return "Build the Altar first."
		pass
	if not J.t(spiritHave(k)):
		return "No such spirit in the Ledger."
		pass
	if (not (it is Array or it is Dictionary or (it and it == it)) or not J.t(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))))):
		return "No such item."
		pass
	var p = spiritParse(k)
	if (not (p is Array or p is Dictionary or (p and p == p)) or not J.t(soPow((p.get("n") if p is Dictionary else J.g(p, "n")), J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "slot")))):
		return "This spirit has no power in that slot."
		pass
	return ""

static func soBind(k = null, u = null):
	var it = L_GameRuns.findItem(J.n(u))
	if J.t(soBindWhy(k, it)):
		return false
		pass
	var p = spiritParse(k)
	var _o1 = (L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))
	var _k2 = k
	var _t3 = J.n(J.gi(_o1, _k2))
	J.si(_o1, _k2, _t3 + -1.0)
	if J.le(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k), 0.0):
		J.del((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)
		pass
	var old = (it.get("so") if it is Dictionary else J.g(it, "so"))
	if it is Dictionary: it["so"] = {"n": (p.get("n") if p is Dictionary else J.g(p, "n")), "t": (p.get("t") if p is Dictionary else J.g(p, "t")), "emp": 0.0}
	else: J.sk(it, "so", {"n": (p.get("n") if p is Dictionary else J.g(p, "n")), "t": (p.get("t") if p is Dictionary else J.g(p, "t")), "emp": 0.0})
	L_GamePlayer.tally("socketed")
	if J.t(spiritBoss((p.get("n") if p is Dictionary else J.g(p, "n")))):
		L_GamePlayer.tally("bossSocket")
		pass
	else:
		var kit = J.gi(L_GameKits.KIT_OF, (p.get("n") if p is Dictionary else J.g(p, "n")))
		if not J.t(L_GamePlayer.T_(("soK_" + J.s(kit)))):
			L_GamePlayer.tally("soKitN")
			pass
		L_GamePlayer.tally(("soK_" + J.s(kit)))
		pass
	L_GamePlayer.notify(((((J.s((p.get("n") if p is Dictionary else J.g(p, "n"))) + "'s spirit is bound into ") + J.s(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "name"))) + (((" (" + J.s((old.get("n") if old is Dictionary else J.g(old, "n")))) + "'s spirit is gone)") if (old is Array or old is Dictionary or (old and old == old)) else "")) + "."), "ok")
	return true

static func soEmpCost(it = null):
	return (null if ((not (it is Array or it is Dictionary or (it and it == it)) or not J.t((it.get("so") if it is Dictionary else J.g(it, "so")))) or J.ge(J.bor(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "emp"), 0.0), SO_EMP_MAX)) else (3.0 + (2.0 * J.bor(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "emp"), 0.0))))

static func soEmpower(u = null):
	var it = L_GameRuns.findItem(J.n(u))
	var c = soEmpCost(it)
	if (((not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or (c == null)) or J.lt(((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0), c)):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n((_o1.get("essence") if _o1 is Dictionary else J.g(_o1, "essence"))) - J.n(c))
	if _o1 is Dictionary: _o1["essence"] = _t2
	else: J.sk(_o1, "essence", _t2)
	J.sk((it.get("so") if it is Dictionary else J.g(it, "so")), "emp", (J.bor(J.g((it.get("so") if it is Dictionary else J.g(it, "so")), "emp"), 0.0) + 1.0))
	L_GamePlayer.tally("soEmp")
	L_GamePlayer.syncArmy()
	return true

static func spiritFix(g = null):
	if J.has_key(g, "spirits"):
		var o = {}
		if (J.t((g.get("spirits") if g is Dictionary else J.g(g, "spirits"))) and J.eq(J.typeof_((g.get("spirits") if g is Dictionary else J.g(g, "spirits"))), "object")):
			for k in J.keys((g.get("spirits") if g is Dictionary else J.g(g, "spirits"))):
				var p = spiritParse(k)
				var n = J.m_floor(J.n(J.gi((g.get("spirits") if g is Dictionary else J.g(g, "spirits")), k)))
				if (((p is Array or p is Dictionary or (p and p == p)) and J.t(spiritOk((p.get("n") if p is Dictionary else J.g(p, "n"))))) and J.gt(n, 0.0)):
					var kk = spiritKey((p.get("n") if p is Dictionary else J.g(p, "n")), (p.get("t") if p is Dictionary else J.g(p, "t")))
					J.si(o, kk, J.add((J.gi(o, kk) if J.t(J.gi(o, kk)) else 0.0), n))
					pass
				pass
			pass
		if g is Dictionary: g["spirits"] = o
		else: J.sk(g, "spirits", o)
		pass
	if J.has_key(g, "soulB"):
		var b = J.m_floor(J.n((g.get("soulB") if g is Dictionary else J.g(g, "soulB"))))
		if (J.gt(b, 0.0) and J.lt(b, ESS_SOULS)):
			if g is Dictionary: g["soulB"] = b
			else: J.sk(g, "soulB", b)
			pass
		else:
			J.del(g, "soulB")
			pass
		pass
	if J.has_key(g, "essence"):
		var e = J.m_floor(J.n((g.get("essence") if g is Dictionary else J.g(g, "essence"))))
		if J.gt(e, 0.0):
			if g is Dictionary: g["essence"] = e
			else: J.sk(g, "essence", e)
			pass
		else:
			J.del(g, "essence")
			pass
		pass
	var _f1 = func(it = null):
		if (not (it is Array or it is Dictionary or (it and it == it)) or not J.has_key(it, "so")):
			return null
			pass
		var s = (it.get("so") if it is Dictionary else J.g(it, "so"))
		if ((not (s is Array or s is Dictionary or (s and s == s)) or (not J.eq(J.typeof_(s), "object"))) or not J.t(spiritOk((s.get("n") if s is Dictionary else J.g(s, "n"))))):
			J.del(it, "so")
			pass
		else:
			if it is Dictionary: it["so"] = {"n": (s.get("n") if s is Dictionary else J.g(s, "n")), "t": J.m_max_v([0.0, J.m_min_v([((float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)) - 1.0), J.bor((s.get("t") if s is Dictionary else J.g(s, "t")), 0.0)])]), "emp": J.m_max_v([0.0, J.m_min_v([SO_EMP_MAX, J.bor((s.get("emp") if s is Dictionary else J.g(s, "emp")), 0.0)])])}
			else: J.sk(it, "so", {"n": (s.get("n") if s is Dictionary else J.g(s, "n")), "t": J.m_max_v([0.0, J.m_min_v([((float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)) - 1.0), J.bor((s.get("t") if s is Dictionary else J.g(s, "t")), 0.0)])]), "emp": J.m_max_v([0.0, J.m_min_v([SO_EMP_MAX, J.bor((s.get("emp") if s is Dictionary else J.g(s, "emp")), 0.0)])])})
			pass
	var fixIt = _f1
	J.mc_forEach(((g.get("inv") if g is Dictionary else J.g(g, "inv")) if J.t((g.get("inv") if g is Dictionary else J.g(g, "inv"))) else []), fixIt)
	if J.t((g.get("equip") if g is Dictionary else J.g(g, "equip"))):
		for sl in J.keys((g.get("equip") if g is Dictionary else J.g(g, "equip"))):
			J.fcall(fixIt, [J.gi((g.get("equip") if g is Dictionary else J.g(g, "equip")), sl)])
			pass
		pass
	if (J.t((g.get("run") if g is Dictionary else J.g(g, "run"))) and J.has_key((g.get("run") if g is Dictionary else J.g(g, "run")), "lantern")):
		var _f2 = func(k_1 = null):
			var p_1 = spiritParse(k_1)
			return (spiritOk((p_1.get("n") if p_1 is Dictionary else J.g(p_1, "n"))) if (p_1 is Array or p_1 is Dictionary or (p_1 and p_1 == p_1)) else p_1)
		J.sk((g.get("run") if g is Dictionary else J.g(g, "run")), "lantern", (J.mc_filter(J.g((g.get("run") if g is Dictionary else J.g(g, "run")), "lantern"), _f2) if J.call_static("Array", "isArray", [J.g((g.get("run") if g is Dictionary else J.g(g, "run")), "lantern")]) else []))
		pass

static func spellKit(k = null):
	var p = spiritParse(k)
	return (null if not (p is Array or p is Dictionary or (p and p == p)) else ("B" if J.t(spiritBoss((p.get("n") if p is Dictionary else J.g(p, "n")))) else (J.gi(L_GameKits.KIT_OF, (p.get("n") if p is Dictionary else J.g(p, "n"))) if J.t(J.gi(L_GameKits.KIT_OF, (p.get("n") if p is Dictionary else J.g(p, "n")))) else null)))

static func spellsL():
	return ((L_GameData.S.get("spells") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spells")) if J.call_static("Array", "isArray", [(L_GameData.S.get("spells") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spells"))]) else [])

static func spellSlot(k = null):
	if ((((not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(spiritHave(k))) or J.ge(J.length_(spellsL()), SPELL_MAX)) or not J.t(spellKit(k))):
		return false
		pass
	var _o1 = (L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))
	var _k2 = k
	var _t3 = J.n(J.gi(_o1, _k2))
	J.si(_o1, _k2, _t3 + -1.0)
	if J.le(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k), 0.0):
		J.del((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)
		pass
	if L_GameData.S is Dictionary: L_GameData.S["spells"] = J.mc_concat(spellsL(), [k])
	else: J.sk(L_GameData.S, "spells", J.mc_concat(spellsL(), [k]))
	return true

static func spellUnslot(i = null):
	var L_ = spellsL()
	if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) or not J.t(J.gi(L_, i))):
		return false
		pass
	var k = J.gi(L_, i)
	var _f1 = func(x = null, j = null):
		return (not J.eq(j, i))
	if L_GameData.S is Dictionary: L_GameData.S["spells"] = J.mc_filter(L_, _f1)
	else: J.sk(L_GameData.S, "spells", J.mc_filter(L_, _f1))
	if not J.t(J.length_((L_GameData.S.get("spells") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spells")))):
		J.del(L_GameData.S, "spells")
		pass
	if L_GameData.S is Dictionary: L_GameData.S["spirits"] = ((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})
	else: J.sk(L_GameData.S, "spirits", ((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {}))
	J.si((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k, J.add((J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k) if J.t(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)) else 0.0), 1.0))
	return true

static func spellWhy():
	return ("off" if not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) else ("Only in battle." if ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) else ("One spirit spell a room." if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "spU")) else ("No spirit is slotted." if not J.t(J.length_(spellsL())) else ""))))

static func castSpell(i = null):
	var L_ = spellsL()
	var k = J.gi(L_, i)
	if (J.t(spellWhy()) or not (k is Array or k is Dictionary or (k and k == k))):
		return false
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var K = spellKit(k)
	var t = L_GameRuns.currentTarget()
	if not (K is Array or K is Dictionary or (K and K == K)):
		return false
		pass
	var nm = J.g(spiritParse(k), "n")
	var m = ""
	if (K is String and K == "shield"):
		var _f1 = func(x = null):
			return J.gt((x.get("hp") if x is Dictionary else J.g(x, "hp")), 0.0)
		var _f2 = func(x_1 = null, y = null):
			return (J.div(J.n((x_1.get("hp") if x_1 is Dictionary else J.g(x_1, "hp"))), J.n((x_1.get("maxHp") if x_1 is Dictionary else J.g(x_1, "maxHp")))) - J.div(J.n((y.get("hp") if y is Dictionary else J.g(y, "hp"))), J.n((y.get("maxHp") if y is Dictionary else J.g(y, "maxHp")))))
		var a = J.gi(J.mc_sort(J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1), _f2), 0.0)
		if not (a is Array or a is Dictionary or (a and a == a)):
			return false
			pass
		if a is Dictionary: a["mw"] = J.m_max_v([((a.get("mw") if a is Dictionary else J.g(a, "mw")) if J.t((a.get("mw") if a is Dictionary else J.g(a, "mw"))) else 0.0), J.m_round((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * 0.25))])
		else: J.sk(a, "mw", J.m_max_v([((a.get("mw") if a is Dictionary else J.g(a, "mw")) if J.t((a.get("mw") if a is Dictionary else J.g(a, "mw"))) else 0.0), J.m_round((J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp"))) * 0.25))]))
		L_GameRuns.mark(a, 0.0, 0.0)
		m = (J.s(L_GameRuns.nameOf(a)) + " is warded")
		pass
	else:
		if (K is String and K == "ambush"):
			if not (t is Array or t is Dictionary or (t and t == t)):
				return false
				pass
			var d = J.fcall(L_GameRuns.hit, [L_GamePlayer.pAtk()])
			L_GameRuns.hurtFoe(t, d)
			m = ((J.s((t.get("name") if t is Dictionary else J.g(t, "name"))) + " takes ") + J.s(d))
			pass
		else:
			if (K is String and K == "thief"):
				var n = J.m_round((J.n(L_GamePlayer.pMana()) * 0.2))
				if P_ is Dictionary: P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), n)])
				else: J.sk(P_, "mana", J.m_min_v([L_GamePlayer.pMana(), J.add((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), n)]))
				m = (("+" + J.s(n)) + " mana")
				pass
			else:
				if (K is String and K == "call"):
					var _f3 = func(x_2 = null):
						return J.le((x_2.get("hp") if x_2 is Dictionary else J.g(x_2, "hp")), 0.0)
					var a_1 = J.mc_find((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f3)
					if not (a_1 is Array or a_1 is Dictionary or (a_1 and a_1 == a_1)):
						return false
						pass
					if a_1 is Dictionary: a_1["hp"] = J.m_max_v([1.0, J.m_round((J.n((a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp"))) * 0.3))])
					else: J.sk(a_1, "hp", J.m_max_v([1.0, J.m_round((J.n((a_1.get("maxHp") if a_1 is Dictionary else J.g(a_1, "maxHp"))) * 0.3))]))
					m = (J.s(L_GameRuns.nameOf(a_1)) + " rises again")
					pass
				else:
					if (((K is String and K == "pack") or (K is String and K == "frenzy")) or (K is String and K == "banner")):
						var v = (1.2 if (K is String and K == "frenzy") else (1.15 if (K is String and K == "pack") else 1.1))
						var n_1 = (3.0 if (K is String and K == "banner") else 2.0)
						if r is Dictionary: r["frenzy"] = J.m_max_v([((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")) if J.t((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy"))) else 0.0), n_1])
						else: J.sk(r, "frenzy", J.m_max_v([((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")) if J.t((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy"))) else 0.0), n_1]))
						if r is Dictionary: r["frenzyMul"] = J.m_max_v([((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul")) if J.t((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul"))) else 1.0), v])
						else: J.sk(r, "frenzyMul", J.m_max_v([((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul")) if J.t((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul"))) else 1.0), v]))
						m = "your army surges"
						pass
					else:
						if (K is String and K == "bomb"):
							if not (t is Array or t is Dictionary or (t and t == t)):
								return false
								pass
							var d_1 = J.fcall(L_GameRuns.hit, [L_GamePlayer.pSiph()])
							L_GameRuns.hurtFoe(t, d_1, "fire")
							for o in J.iter(L_GameRuns.liveFoes()):
								if (not J.eq(o, t)):
									L_GameRuns.hurtFoe(o, J.m_round((J.n(d_1) * 0.3)), "fire")
									pass
								pass
							m = ((J.s((t.get("name") if t is Dictionary else J.g(t, "name"))) + " takes ") + J.s(d_1))
							pass
						else:
							if (K is String and K == "sapper"):
								if not (t is Array or t is Dictionary or (t and t == t)):
									return false
									pass
								if t is Dictionary: t["shield"] = 0.0
								else: J.sk(t, "shield", 0.0)
								L_GameGateRules.addSt(t, "sundered", 2.0)
								m = (J.s((t.get("name") if t is Dictionary else J.g(t, "name"))) + " is laid open")
								pass
							else:
								if (K is String and K == "skirm"):
									for a_2 in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
										if J.gt((a_2.get("hp") if a_2 is Dictionary else J.g(a_2, "hp")), 0.0):
											L_GameGateRules.addSt(a_2, "hasted", 1.0)
											pass
										pass
									m = "your dead quicken"
									pass
								else:
									if (K is String and K == "stance"):
										if r is Dictionary: r["spSt"] = (r.get("turn") if r is Dictionary else J.g(r, "turn"))
										else: J.sk(r, "spSt", (r.get("turn") if r is Dictionary else J.g(r, "turn")))
										m = "your side braces"
										pass
									else:
										if (K is String and K == "hexer"):
											for o_1 in J.iter(L_GameRuns.liveFoes()):
												L_GameGateRules.addSt(o_1, "hexed", 2.0)
												pass
											m = "every foe is hexed"
											pass
										else:
											if (K is String and K == "marker"):
												if not (t is Array or t is Dictionary or (t and t == t)):
													return false
													pass
												if t is Dictionary: t["curse"] = {"mul": 1.2, "t": 3.0}
												else: J.sk(t, "curse", {"mul": 1.2, "t": 3.0})
												L_GameRuns.mark(t, 0.0, 0.0)
												m = (J.s((t.get("name") if t is Dictionary else J.g(t, "name"))) + " is marked")
												pass
											else:
												if (K is String and K == "purify"):
													J.mc_forEach(L_GameRuns.allies(), J.fv(L_GameGateRules.clearDots))
													m = "your side is cleansed"
													pass
												else:
													if (K is String and K == "burrow"):
														if (not (t is Array or t is Dictionary or (t and t == t)) or J.t((t.get("boss") if t is Dictionary else J.g(t, "boss")))):
															return false
															pass
														if t is Dictionary: t["stun"] = J.m_max_v([((t.get("stun") if t is Dictionary else J.g(t, "stun")) if J.t((t.get("stun") if t is Dictionary else J.g(t, "stun"))) else 0.0), 1.0])
														else: J.sk(t, "stun", J.m_max_v([((t.get("stun") if t is Dictionary else J.g(t, "stun")) if J.t((t.get("stun") if t is Dictionary else J.g(t, "stun"))) else 0.0), 1.0]))
														m = (J.s((t.get("name") if t is Dictionary else J.g(t, "name"))) + " is held")
														pass
													else:
														if (K is String and K == "thorns"):
															if r is Dictionary: r["spTh"] = (r.get("turn") if r is Dictionary else J.g(r, "turn"))
															else: J.sk(r, "spTh", (r.get("turn") if r is Dictionary else J.g(r, "turn")))
															m = "thorns rise around you"
															pass
														else:
															if (K is String and K == "unwritten"):
																if not (t is Array or t is Dictionary or (t and t == t)):
																	return false
																	pass
																var d_2 = J.fcall(L_GameRuns.hit, [L_GamePlayer.pSiph()])
																L_GameRuns.hurtFoe(t, d_2, "shad")
																m = ((J.s((t.get("name") if t is Dictionary else J.g(t, "name"))) + " takes ") + J.s(d_2))
																pass
															else:
																if (K is String and K == "recite"):
																	if not (t is Array or t is Dictionary or (t and t == t)):
																		return false
																		pass
																	L_GameGateRules.addSt(t, "hexed", 2.0)
																	L_GameGateRules.addSt(t, "sundered", 2.0)
																	m = (J.s((t.get("name") if t is Dictionary else J.g(t, "name"))) + " is read aloud")
																	pass
																else:
																	if (K is String and K == "B"):
																		if not (t is Array or t is Dictionary or (t and t == t)):
																			return false
																			pass
																		var d_3 = J.fcall(L_GameRuns.hit, [(J.n(L_GamePlayer.pSiph()) * 2.0)])
																		L_GameRuns.hurtFoe(t, d_3, "shad")
																		m = ((J.s((t.get("name") if t is Dictionary else J.g(t, "name"))) + " takes ") + J.s(d_3))
																		pass
	var _f4 = func(x_3 = null, j = null):
		return (not J.eq(j, i))
	if L_GameData.S is Dictionary: L_GameData.S["spells"] = J.mc_filter(L_, _f4)
	else: J.sk(L_GameData.S, "spells", J.mc_filter(L_, _f4))
	if not J.t(J.length_((L_GameData.S.get("spells") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spells")))):
		J.del(L_GameData.S, "spells")
		pass
	if r is Dictionary: r["spU"] = 1.0
	else: J.sk(r, "spU", 1.0)
	if r is Dictionary: r["spX"] = 1.0
	else: J.sk(r, "spX", 1.0)
	L_GamePlayer.tally("spells")
	J.fcall(L_GameRuns.log_, [(((("Spirit spell: " + J.s(nm)) + "'s spirit is spent, ") + J.s(m)) + "."), "ok"])
	L_Fx.fxe("ward", P_)
	L_GameRuns.checkDeaths()
	if (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle") and not J.t(J.length_(L_GameRuns.liveFoes()))):
		L_GameRuns.roomWon()
		pass
	return true

static func spellDr(a = null):
	return (SPELL_STANCE if (((SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "spSt"), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))) else 1.0)

static func spellThorn():
	return (SPELL_THORN if (((SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.eq(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "spTh"), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))) else 0.0)

static func wispN():
	var _f1 = func(a = null, b = null):
		return J.add(a, J.bor(b, 0.0))
	return J.mc_reduce(J.call_static("Object", "values", [((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps")) if J.t((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps"))) else {})]), _f1, 0.0)

static func wispB(k = null):
	if ((not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) or not J.t((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps")))):
		return 0.0
		pass
	var n = 0.0
	for K in J.keys((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps"))):
		if J.eq(J.gi(WISP_OF, K), k):
			n = J.add(n, J.bor(J.gi((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps")), K), 0.0))
			pass
		pass
	return n

static func wispWhy(k = null):
	var p = spiritParse(k)
	if not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)):
		return "off"
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if not J.t(spiritHave(k)):
		return "No such spirit in the Ledger."
		pass
	if ((not (p is Array or p is Dictionary or (p and p == p)) or J.t(spiritBoss((p.get("n") if p is Dictionary else J.g(p, "n"))))) or not J.t(J.gi(L_GameKits.KIT_OF, (p.get("n") if p is Dictionary else J.g(p, "n"))))):
		return "A boss's spirit will not be a wisp."
		pass
	if J.ge(wispN(), WISP_MAX):
		return "Ten wisps already light the necropolis."
		pass
	if J.lt(((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0), WISP_ESS):
		return (("It takes " + J.s(WISP_ESS)) + " Soul Essence.")
		pass
	return ""

static func wispFree(k = null):
	if J.t(wispWhy(k)):
		return false
		pass
	var kit = J.gi(L_GameKits.KIT_OF, J.g(spiritParse(k), "n"))
	var _o1 = (L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))
	var _k2 = k
	var _t3 = J.n(J.gi(_o1, _k2))
	J.si(_o1, _k2, _t3 + -1.0)
	if J.le(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k), 0.0):
		J.del((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)
		pass
	var _o4 = L_GameData.S
	var _t5 = (J.n((_o4.get("essence") if _o4 is Dictionary else J.g(_o4, "essence"))) - J.n(WISP_ESS))
	if _o4 is Dictionary: _o4["essence"] = _t5
	else: J.sk(_o4, "essence", _t5)
	if L_GameData.S is Dictionary: L_GameData.S["wisps"] = ((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps")) if J.t((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps"))) else {})
	else: J.sk(L_GameData.S, "wisps", ((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps")) if J.t((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps"))) else {}))
	J.si((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps")), kit, J.add((J.gi((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps")), kit) if J.t(J.gi((L_GameData.S.get("wisps") if L_GameData.S is Dictionary else J.g(L_GameData.S, "wisps")), kit)) else 0.0), 1.0))
	L_GamePlayer.tally("wisps")
	L_GamePlayer.syncArmy()
	return true

static func bossTier(n = null):
	var _f1 = func(D_ = null):
		return J.eq(J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0), n)
	var i = J.mc_findIndex(L_GameData.DUNGEONS, _f1)
	return (J.m_min_v([i, ((float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)) - 1.0)]) if J.ge(i, 0.0) else SO_TIER_TOP)

static func bossCallable():
	var _f1 = func(n = null):
		var _t2 = L_GameData.bossKind(n)
		var _t4 = ((not (n is String and n == "Rival Necromancer")) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
		var _t5 = _t4
		if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)):
			var _t6 = L_GameData.masteryOf(n)
			_t5 = J.eq(J.g((_t6 if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else {}), "id"), "ledgered")
		return _t5
	return J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills")) if J.t((L_GameData.S.get("kills") if L_GameData.S is Dictionary else J.g(L_GameData.S, "kills"))) else {})]), _f1))

static func bossCallWhy(n = null):
	if not (SPIRIT_ON is Array or SPIRIT_ON is Dictionary or (SPIRIT_ON and SPIRIT_ON == SPIRIT_ON)):
		return "off"
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only in town."
		pass
	if not J.mc_includes(bossCallable(), n):
		return "Only a Ledgered boss answers."
		pass
	if J.lt(((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence")) if J.t((L_GameData.S.get("essence") if L_GameData.S is Dictionary else J.g(L_GameData.S, "essence"))) else 0.0), L_GamePurse.rsBossCall()):
		return (("It takes " + J.s(L_GamePurse.rsBossCall())) + " Soul Essence.")
		pass
	return ""

static func bossCall(n = null):
	if J.t(bossCallWhy(n)):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = (J.n((_o1.get("essence") if _o1 is Dictionary else J.g(_o1, "essence"))) - J.n(L_GamePurse.rsBossCall()))
	if _o1 is Dictionary: _o1["essence"] = _t2
	else: J.sk(_o1, "essence", _t2)
	var k = spiritKey(n, bossTier(n))
	if L_GameData.S is Dictionary: L_GameData.S["spirits"] = ((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})
	else: J.sk(L_GameData.S, "spirits", ((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {}))
	J.si((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k, J.add((J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k) if J.t(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k)) else 0.0), 1.0))
	L_GamePlayer.tally("bossCalled")
	return true

static func spellFix(g = null):
	if J.has_key(g, "spells"):
		var _f1 = func(k = null):
			var p = spiritParse(k)
			return (spiritOk((p.get("n") if p is Dictionary else J.g(p, "n"))) if (p is Array or p is Dictionary or (p and p == p)) else p)
		var L_ = (J.mc_slice(J.mc_filter((g.get("spells") if g is Dictionary else J.g(g, "spells")), _f1), 0.0, SPELL_MAX) if J.call_static("Array", "isArray", [(g.get("spells") if g is Dictionary else J.g(g, "spells"))]) else [])
		if J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
			var _f2 = func(k_1 = null):
				var p_1 = spiritParse(k_1)
				return spiritKey((p_1.get("n") if p_1 is Dictionary else J.g(p_1, "n")), (p_1.get("t") if p_1 is Dictionary else J.g(p_1, "t")))
			if g is Dictionary: g["spells"] = J.mc_map(L_, _f2)
			else: J.sk(g, "spells", J.mc_map(L_, _f2))
			pass
		else:
			J.del(g, "spells")
			pass
		pass
	if J.has_key(g, "wisps"):
		var o = {}
		var n = 0.0
		if (J.t((g.get("wisps") if g is Dictionary else J.g(g, "wisps"))) and J.eq(J.typeof_((g.get("wisps") if g is Dictionary else J.g(g, "wisps"))), "object")):
			for K in J.iter(L_GameKits.KIT_IDS):
				var v = J.m_max_v([0.0, J.m_min_v([(J.n(WISP_MAX) - J.n(n)), J.m_floor((J.n(J.gi((g.get("wisps") if g is Dictionary else J.g(g, "wisps")), K)) if J.t(J.n(J.gi((g.get("wisps") if g is Dictionary else J.g(g, "wisps")), K))) else 0.0))])])
				if (v is Array or v is Dictionary or (v and v == v)):
					J.si(o, K, v)
					n = J.add(n, v)
					pass
				pass
			pass
		if (n is Array or n is Dictionary or (n and n == n)):
			if g is Dictionary: g["wisps"] = o
			else: J.sk(g, "wisps", o)
			pass
		else:
			J.del(g, "wisps")
			pass
		pass

