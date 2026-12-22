# Translated from src/game-exp.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameExp
extends RefCounted

static var EXP_TARGETS = null
static var EXP_NAME = null
static var EXP_STEPS = null
static var EXP_STEP_NAME = null
static var EXP_NO_VAN = null
static var EXP_NO_FIGHT = null
static var EXP_FIGHTER = null
static var EXP_FIGHT_MAX = null
static var EXP_TYPE = null
static var EXP_BOND = null
static var EXP_PRESS = null
static var EXP_PRESS_PAY = null
static var EXP_RISKY_PAY = null
static var EXP_CURSE = null
static var EXP_CURSE_PAY = null
static var EXP_HUNT_KIT = null
static var EXP_HUNT_TRO = null
static var EXP_HEART = null
static var EXP_WARDEN = null
static var EXP_WARDEN_HIT = null
static var EXP_BAND_AT = null
static var EXP_STEP_MIN = null
static var EXP_STEP_MAX = null
static var EXP_SCAV_XP = null
static var EXP_EVENT = null
static var EXP_CAMP_DUST = null
# B9: the Inquisition watches the roads. Each siege tier above the first makes the Approach this much harder.
static var EXP_PATROL = null
static var RALLY_DMG = null
static var RALLY_TWO = null
static var ELDER_STAGE = null
static var ELDER_SHIELD = null

static func _top():
	EXP_TARGETS = ["gate", "curse", "band", "hunt", "scav", "cache", "camp", "abbey"]
	EXP_NAME = {"gate": "Gate", "curse": "Cursed gate", "band": "Tower band", "hunt": "Hunt", "scav": "Scavenge", "cache": "The thieves' cache", "camp": "The ally's camp", "abbey": "Vane Abbey"}
	EXP_STEPS = ["approach", "fight", "haul"]
	EXP_STEP_NAME = {"approach": "Approach", "fight": "Fight", "haul": "Haul"}
	EXP_NO_VAN = 0.1
	EXP_NO_FIGHT = 0.15
	EXP_FIGHTER = 0.03
	EXP_FIGHT_MAX = 0.09
	EXP_TYPE = 0.03
	EXP_BOND = 0.03
	EXP_PRESS = 0.05
	EXP_PRESS_PAY = 0.5
	EXP_RISKY_PAY = 1.0
	EXP_CURSE = 0.05
	EXP_CURSE_PAY = 1.25
	EXP_HUNT_KIT = 0.05
	EXP_HUNT_TRO = 3.0
	EXP_HEART = 0.25
	EXP_WARDEN = 0.2
	EXP_WARDEN_HIT = 0.1
	EXP_BAND_AT = 20.0
	EXP_STEP_MIN = 0.15
	EXP_STEP_MAX = 0.97
	EXP_SCAV_XP = 0.5
	EXP_EVENT = 0.1
	EXP_CAMP_DUST = 10.0
	EXP_PATROL = 0.05
	RALLY_DMG = 0.2
	RALLY_TWO = 0.05
	ELDER_STAGE = 2.0
	ELDER_SHIELD = 1.25

static func expEvent(x = null):
	var t = (x.get("t") if x is Dictionary else J.g(x, "t"))
	var di = tDi(t)
	var k = L_GameData.pick(["patrol", "camp", "keeper"])
	var lead = J.gi((x.get("units") if x is Dictionary else J.g(x, "units")), 0.0)
	if (k is String and k == "patrol"):
		var c = {"name": "Militia Spearman", "base": "Militia Spearman", "role": "vanguard", "rankI": J.m_min_v([di, (J.n(L_GameData.GATE_N) - 1.0)]), "lvl": J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 3.0)]), "hf": 1.3, "af": 0.85, "boss": false, "elite": false}
		if (J.t(L_GamePhasesTown.bl("embalm")) and J.t(L_GameTown2.embKeep(c, true))):
			return {"k": k, "m": (J.s((lead.get("nick") if lead is Dictionary else J.g(lead, "nick"))) + "'s squad found a lost patrol of the living and brought one home for the Embalmery.")}
		L_GameDread.dread((-3.0))
		return {"k": k, "m": (J.s((lead.get("nick") if lead is Dictionary else J.g(lead, "nick"))) + "'s squad found a lost patrol of the living and let it go. The town hears of it.")}
	if (k is String and k == "camp"):
		var d = (J.n(EXP_CAMP_DUST) * J.n(J.add(di, 1.0)))
		if x is Dictionary: x["sp"] = ((x.get("sp") if x is Dictionary else J.g(x, "sp")) if J.t((x.get("sp") if x is Dictionary else J.g(x, "sp"))) else {})
		else: J.sk(x, "sp", ((x.get("sp") if x is Dictionary else J.g(x, "sp")) if J.t((x.get("sp") if x is Dictionary else J.g(x, "sp"))) else {}))
		J.sk((x.get("sp") if x is Dictionary else J.g(x, "sp")), "dust", J.add((J.g((x.get("sp") if x is Dictionary else J.g(x, "sp")), "dust") if J.t(J.g((x.get("sp") if x is Dictionary else J.g(x, "sp")), "dust")) else 0.0), d))
		L_GamePlayer.tally("expCamps")
		return {"k": k, "m": (("An old camp on the road: " + J.s(d)) + " bone dust in its ashes.")}
	var won = (J.m_random() < 0.6)
	if not (won is Array or won is Dictionary or (won and won == won)):
		var _f1 = func(m = null):
			return (not J.t(L_GameSkillsMarket.hasTrait(m, "gravebound")))
		var fol = J.mc_filter(J.mc_slice((x.get("units") if x is Dictionary else J.g(x, "units")), 1.0), _f1)
		if (J.t((float(fol.size()) if fol is Array else J.length_(fol))) and J.lt(J.m_random(), L_GameSkillsMarket.RAID_LOSS)):
			var m_1 = L_GameData.pick(fol)
			L_GameRuns.returnGear(m_1)
			L_GamePhasesTown.memorialize(m_1, {"raid": di})
			var _f2 = func(y = null):
				return (not J.eq(y, m_1))
			if x is Dictionary: x["units"] = J.mc_filter((x.get("units") if x is Dictionary else J.g(x, "units")), _f2)
			else: J.sk(x, "units", J.mc_filter((x.get("units") if x is Dictionary else J.g(x, "units")), _f2))
			if x is Dictionary: x["lostN"] = J.add(((x.get("lostN") if x is Dictionary else J.g(x, "lostN")) if J.t((x.get("lostN") if x is Dictionary else J.g(x, "lostN"))) else 0.0), 1.0)
			else: J.sk(x, "lostN", J.add(((x.get("lostN") if x is Dictionary else J.g(x, "lostN")) if J.t((x.get("lostN") if x is Dictionary else J.g(x, "lostN"))) else 0.0), 1.0))
			return {"k": k, "won": won, "m": (("Another keeper's squad on the same road. " + J.s((m_1.get("nick") if m_1 is Dictionary else J.g(m_1, "nick")))) + " fell in the skirmish.")}
		pass
	return {"k": k, "won": won, "m": ("Another keeper's squad on the same road. " + ("Your dead drove them off and took their share: spoils +50% tonight." if (won is Array or won is Dictionary or (won and won == won)) else "They slipped away."))}

static func expNights(k = null, add = null):
	var _f1 = func(n = null):
		return J.add(n, (L_GameProgression.pactWatch() if (add == null) else add))
	return J.mc_map(([1.0, 2.0] if ((k is String and k == "gate") or (k is String and k == "curse")) else ([2.0] if ((k is String and k == "band") or (k is String and k == "cache")) else ([L_GameCuts.CUT_ABBEY_NIGHTS] if (k is String and k == "abbey") else [1.0]))), _f1)

static func tDi(t = null):
	return (5.0 if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "band") else (t.get("di") if t is Dictionary else J.g(t, "di")))

static func expTargets():
	var out = []
	var G_ = L_GameSkillsMarket.raidGates()
	var _f1 = func(di = null):
		return J.mc_push(out, {"k": "gate", "di": di})
	J.mc_forEach(G_, _f1)
	L_GameCuts.cutHeatTargets(out, G_)
	L_GameCuts.cutAbbeyTarget(out)
	var m = L_GameGateRules.dayMod()
	if (((m is Array or m is Dictionary or (m and m == m)) and J.t((m.get("id") if m is Dictionary else J.g(m, "id")))) and J.mc_includes(G_, (m.get("gi") if m is Dictionary else J.g(m, "gi")))):
		J.mc_push(out, {"k": "curse", "di": (m.get("gi") if m is Dictionary else J.g(m, "gi"))})
		pass
	if (J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) and J.ge(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"), EXP_BAND_AT)):
		J.mc_push(out, {"k": "band", "di": 5.0, "f": J.m_max_v([10.0, (J.m_floor(J.div((J.n(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best")) - 10.0), 10.0)) * 10.0)])})
		pass
	var _f2 = func(di_1 = null):
		var _f3 = func(x = null):
			return (x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))
		var _f4 = func(kind = null):
			if J.t(L_GameData.masteryOf(kind)):
				J.mc_push(out, {"k": "hunt", "di": di_1, "kind": kind})
				pass
		J.mc_forEach(J.mc_concat(J.mc_map(J.g(J.gi(L_GameData.DUNGEONS, di_1), "mobs"), _f3), [J.gi(J.g(J.gi(L_GameData.DUNGEONS, di_1), "boss"), 0.0)]), _f4)
	J.mc_forEach(G_, _f2)
	J.mc_push(out, {"k": "scav", "di": (J.gi(G_, ((float(G_.size()) if G_ is Array else J.length_(G_)) - 1.0)) if J.t((float(G_.size()) if G_ is Array else J.length_(G_))) else 0.0)})
	L_GameAfter.afterTargets(out, G_)
	return out

static func tKey(t = null):
	return (((((((J.s((t.get("k") if t is Dictionary else J.g(t, "k"))) + ":") + J.s((t.get("di") if t is Dictionary else J.g(t, "di")))) + ":") + J.s(((t.get("f") if t is Dictionary else J.g(t, "f")) if J.t((t.get("f") if t is Dictionary else J.g(t, "f"))) else 0.0))) + ":") + J.s(((t.get("kind") if t is Dictionary else J.g(t, "kind")) if J.t((t.get("kind") if t is Dictionary else J.g(t, "kind"))) else ""))) + ((":h" + J.s((t.get("h") if t is Dictionary else J.g(t, "h")))) if J.t((t.get("h") if t is Dictionary else J.g(t, "h"))) else ""))

static func tValid(t = null):
	var _f1 = func(x = null):
		return J.eq(tKey(x), tKey(t))
	var _t2 = (J.mc_includes(EXP_TARGETS, (t.get("k") if t is Dictionary else J.g(t, "k"))) if J.t((not not (t is Array or t is Dictionary or (t and t == t)))) else (not not (t is Array or t is Dictionary or (t and t == t))))
	return (J.mc_some(expTargets(), _f1) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func tName(t = null):
	var D_ = J.gi(L_GameData.DUNGEONS, (t.get("di") if t is Dictionary else J.g(t, "di")))
	return ((("the " + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) + J.s(L_GameCuts.cutHeatName(t))) if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "gate") else ("Vane Abbey" if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "abbey") else (("the cursed " + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "curse") else (((("Tower floors " + J.s((t.get("f") if t is Dictionary else J.g(t, "f")))) + "-") + J.s(J.add((t.get("f") if t is Dictionary else J.g(t, "f")), 9.0))) if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "band") else (((("a hunt for " + J.s(((t.get("kind") if t is Dictionary else J.g(t, "kind")) if J.t(L_GameData.bossKind((t.get("kind") if t is Dictionary else J.g(t, "kind")))) else (J.s((t.get("kind") if t is Dictionary else J.g(t, "kind"))) + "s")))) + " in the ") + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))) if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "hunt") else ("the thieves' cache" if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "cache") else (((J.s(J.g((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally")), "name")) + "'s camp") if J.t((L_GameData.S.get("ally") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ally"))) else "the ally's camp") if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "camp") else ("a scavenge near the " + J.s((D_.get("name") if D_ is Dictionary else J.g(D_, "name")))))))))))

static func bandThreat(f = null):
	var lv = L_GameData.twLvl(f)
	var a = L_GameData.towerStats(f, lv, 1.0, 1.0, false, false)
	var b = L_GameData.towerStats(((J.n(J.add(f, 9.0)) - J.mod(J.add(f, 9.0), 10.0)) if J.t((J.n(J.add(f, 9.0)) - J.mod(J.add(f, 9.0), 10.0))) else 10.0), J.add(lv, 2.0), 1.0, 1.0, true, false)
	return {"hp": ((J.n((a.get("hp") if a is Dictionary else J.g(a, "hp"))) * 13.0) + (J.n((b.get("hp") if b is Dictionary else J.g(b, "hp"))) * 0.5)), "atk": ((J.n((a.get("atk") if a is Dictionary else J.g(a, "atk"))) * 3.0) + (J.n((b.get("atk") if b is Dictionary else J.g(b, "atk"))) * 0.3))}

static func expBase(units = null, t = null):
	if (not J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "band")):
		return L_GameCuts.cutHeatOdds(L_GameSkillsMarket.raidOdds(units, (t.get("di") if t is Dictionary else J.g(t, "di"))), t)
	var T_ = bandThreat((t.get("f") if t is Dictionary else J.g(t, "f")))
	var atk = 0.0
	var hp = 0.0
	for m in J.iter(units):
		atk = J.add(atk, (m.get("atk") if m is Dictionary else J.g(m, "atk")))
		hp = J.add(hp, (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
		pass
	var c = J.mc_find(units, J.fv(L_GameSkillsMarket.isCommander))
	var lead = (((1.0 + (0.1 * J.n(((c.get("stage") if c is Dictionary else J.g(c, "stage")) if J.t((c.get("stage") if c is Dictionary else J.g(c, "stage"))) else 0.0)))) + (0.15 if J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) else 0.0)) if (c is Array or c is Dictionary or (c and c == c)) else 1.0)
	var x = J.div((J.m_sqrt(J.div((J.n(atk) * J.n(hp)), (J.n((T_.get("hp") if T_ is Dictionary else J.g(T_, "hp"))) * J.n((T_.get("atk") if T_ is Dictionary else J.g(T_, "atk")))))) * J.n(lead)), J.n(L_GameSkillsMarket.RAID_K))
	return L_GameData.clamp_(J.add(J.div(J.n(x), J.n(J.add(1.0, x))), L_GameTown2.warOdds()), L_GameSkillsMarket.RAID_MIN, L_GameSkillsMarket.RAID_MAX)

static func expCover(units = null):
	var _f1 = func(m = null):
		return J.eq((m.get("role") if m is Dictionary else J.g(m, "role")), "vanguard")
	var _f2 = func(m_1 = null):
		return (J.eq((m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role")), "striker") if J.t(J.eq((m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role")), "striker")) else J.eq((m_1.get("role") if m_1 is Dictionary else J.g(m_1, "role")), "reaper"))
	var _f3 = func(m_2 = null):
		return J.eq((m_2.get("role") if m_2 is Dictionary else J.g(m_2, "role")), "mender")
	return {"van": J.mc_some(units, _f1), "fight": J.length_(J.mc_filter(units, _f2)), "mend": J.mc_some(units, _f3)}

static func expTypeK(units = null, t = null):
	var R = (L_GameData.TOWER_RES if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "band") else (J.gi(L_GameData.GATE_RES, (t.get("di") if t is Dictionary else J.g(t, "di"))) if J.t(J.gi(L_GameData.GATE_RES, (t.get("di") if t is Dictionary else J.g(t, "di")))) else {}))
	var k = 0.0
	for m in J.iter(units):
		var _t1 = J.gi(R, L_GameData.minionType(m))
		var v = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 0.0)
		if J.lt(v, 0.0):
			k = J.add(k, EXP_TYPE)
			pass
		else:
			if J.gt(v, 0.0):
				k = (J.n(k) - J.n(EXP_TYPE))
				pass
		pass
	return L_GameData.clamp_(k, (-J.n(EXP_FIGHT_MAX)), EXP_FIGHT_MAX)

static func expBonded(units = null):
	var _f1 = func(_p0 = null):
		var a = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var b = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var _t2 = J.mc_includes(units, a)
		return (J.mc_includes(units, b) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return J.mc_some(L_GameFaithStory.bondPairs(), _f1)

static func expOdds(units = null, t = null, o = null):
	o = (o if (o is Array or o is Dictionary or (o and o == o)) else {})
	var b = J.m_cbrt(((o.get("odds") if o is Dictionary else J.g(o, "odds")) if J.eq(J.typeof_((o.get("odds") if o is Dictionary else J.g(o, "odds"))), "number") else L_GameBrew.bannerOdds(o, expBase(units, t))))
	var cv = expCover(units)
	var pen = J.add((J.n(EXP_PRESS) * J.n(((o.get("pressed") if o is Dictionary else J.g(o, "pressed")) if J.t((o.get("pressed") if o is Dictionary else J.g(o, "pressed"))) else 0.0))), (EXP_CURSE if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "curse") else 0.0))
	var _f1 = func(x = null):
		return L_GameData.clamp_(J.add(J.add((J.n(x) - J.n(pen)), L_GameResearch.rsExp()), L_GameDeep.dpExpK(t)), EXP_STEP_MIN, EXP_STEP_MAX)
	var st = _f1
	var fight = (J.n(J.add(J.add(J.add(J.add(b, (J.m_min_v([EXP_FIGHT_MAX, (J.n(EXP_FIGHTER) * J.n((cv.get("fight") if cv is Dictionary else J.g(cv, "fight"))))]) if J.t((cv.get("fight") if cv is Dictionary else J.g(cv, "fight"))) else (-J.n(EXP_NO_FIGHT)))), expTypeK(units, t)), (EXP_BOND if J.t(expBonded(units)) else 0.0)), L_GameCuts.cutAnsK(units, t))) - J.n((EXP_HUNT_KIT if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "hunt") else 0.0)))
	var _t2 = L_GameWx.wxRule("exp")
	var W = (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else {})
	return {"approach": (1.0 if J.t((o.get("risky") if o is Dictionary else J.g(o, "risky"))) else J.fcall(st, [J.add((J.n(b) - J.n((0.0 if J.t((cv.get("van") if cv is Dictionary else J.g(cv, "van"))) else EXP_NO_VAN))), J.n((W.get("app") if W is Dictionary else J.g(W, "app")) if J.t((W.get("app") if W is Dictionary else J.g(W, "app"))) else 0.0) - J.n(expPatrol()))])), "fight": (1.0 if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "scav") else J.fcall(st, [fight])), "haul": J.fcall(st, [J.add(b, ((W.get("haul") if W is Dictionary else J.g(W, "haul")) if J.t((W.get("haul") if W is Dictionary else J.g(W, "haul"))) else 0.0))])}

# The chance a night holds: the Approach and the Fight. A failed Haul only halves the spoils, so it is not part of it
# (before the depth round it was, which made every shown night look ~10 points riskier than it was).
static func expNightOdds(units = null, t = null, o = null):
	var p = expOdds(units, t, o)
	return (J.n((p.get("approach") if p is Dictionary else J.g(p, "approach"))) * J.n((p.get("fight") if p is Dictionary else J.g(p, "fight"))))

# How much harder the Approach is while the Inquisition patrols the roads (EXP_PATROL a siege tier above the first).
static func expPatrol():
	if not (L_GameSiege2.STIERS_ON is Array or L_GameSiege2.STIERS_ON is Dictionary or (L_GameSiege2.STIERS_ON and L_GameSiege2.STIERS_ON == L_GameSiege2.STIERS_ON)) or not J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])):
		return 0.0
	return J.n(EXP_PATROL) * maxf(0.0, J.n(L_GameSiege2.stierRaw()) - 1.0)

static func expSpoils(x = null, k = null):
	var t = (x.get("t") if x is Dictionary else J.g(x, "t"))
	var di = tDi(t)
	var g0 = (((((((15.0 + (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) * 4.0)) * J.n(J.add(1.0, di))) * J.n(L_GameSkillsMarket.RAID_GOLD)) * J.n(L_GameData.ngpReward())) * J.n(L_GameBrew.bannerGold(x))) * J.n(L_GameTown2.warGold())) * J.n(L_GameMarks.mkHaul()))
	var sp = {"g": 0.0, "items": [], "tro": {}, "dust": 0.0}
	var tro = [null]
	var _f1 = func(key = null, n = null):
		if J.t(J.gi(L_GameSkillsMarket.TROPHY, key)):
			J.si((sp.get("tro") if sp is Dictionary else J.g(sp, "tro")), key, J.add((J.gi((sp.get("tro") if sp is Dictionary else J.g(sp, "tro")), key) if J.t(J.gi((sp.get("tro") if sp is Dictionary else J.g(sp, "tro")), key)) else 0.0), n))
			pass
	tro[0] = _f1
	var _f2 = func(n_1 = null):
		var i = 0.0
		var _first3 = true
		while true:
			if not _first3:
				i = J.n(i) + 1.0
				pass
			_first3 = false
			if not (J.lt(i, n_1)):
				break
			if ((i is float and i == 2.0) and J.ge(J.m_random(), L_GameSkillsMarket.RAID_ITEM3)):
				break
				pass
			var _f4 = func(r = null):
				return (not J.t(J.g(J.gi(L_GameData.ITEM, (r.get("id") if r is Dictionary else J.g(r, "id"))), "uq")))
			J.mc_push((sp.get("items") if sp is Dictionary else J.g(sp, "items")), L_GameData.pickNorm(J.mc_filter(L_GameData.tableFor(di, "vanguard", (i is float and i == 0.0), false), _f4)))
			pass
	var gear = _f2
	if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "gate"):
		if sp is Dictionary: sp["g"] = ((J.n(g0) * J.n(k)) * J.n(L_GameCuts.cutHeatPay(t)))
		else: J.sk(sp, "g", ((J.n(g0) * J.n(k)) * J.n(L_GameCuts.cutHeatPay(t))))
		J.fcall(gear, [3.0])
		pass
	else:
		if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "abbey"):
			L_GameCuts.cutAbbeySpoils(sp, k, g0, tro[0])
			pass
		else:
			if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "curse"):
				if sp is Dictionary: sp["g"] = ((J.n(g0) * J.n(EXP_CURSE_PAY)) * J.n(k))
				else: J.sk(sp, "g", ((J.n(g0) * J.n(EXP_CURSE_PAY)) * J.n(k)))
				J.fcall(gear, [2.0])
				pass
			else:
				if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "band"):
					if sp is Dictionary: sp["g"] = ((J.n(g0) * 0.5) * J.n(k))
					else: J.sk(sp, "g", ((J.n(g0) * 0.5) * J.n(k)))
					var _f5 = func(m = null):
						return ("t:" + J.s((m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0))))
					var ks = J.mc_map(L_GameData.TW_MOBS, _f5)
					var i_1 = 0.0
					var _first6 = true
					while true:
						if not _first6:
							i_1 = J.n(i_1) + 1.0
							pass
						_first6 = false
						if not (J.lt(i_1, 2.0)):
							break
						J.fcall(tro[0], [L_GameData.pick(ks), J.m_round(k)])
						pass
					J.fcall(gear, [1.0])
					if J.lt(J.m_random(), EXP_WARDEN):
						J.fcall(tro[0], [("b:" + J.s(J.gi(L_GameData.TW_BOSS, J.mod(J.div(J.n((t.get("f") if t is Dictionary else J.g(t, "f"))), 10.0), (float(L_GameData.TW_BOSS.size()) if L_GameData.TW_BOSS is Array else J.length_(L_GameData.TW_BOSS)))))), 1.0])
						pass
					pass
				else:
					if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "cache"):
						if sp is Dictionary: sp["g"] = ((J.n(g0) * 0.5) * J.n(k))
						else: J.sk(sp, "g", ((J.n(g0) * 0.5) * J.n(k)))
						J.fcall(gear, [1.0])
						pass
					else:
						if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "camp"):
							if sp is Dictionary: sp["g"] = ((J.n(g0) * 0.25) * J.n(k))
							else: J.sk(sp, "g", ((J.n(g0) * 0.25) * J.n(k)))
							pass
						else:
							if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "hunt"):
								if sp is Dictionary: sp["g"] = ((J.n(g0) * 0.25) * J.n(k))
								else: J.sk(sp, "g", ((J.n(g0) * 0.25) * J.n(k)))
								if J.t(L_GameData.bossKind((t.get("kind") if t is Dictionary else J.g(t, "kind")))):
									if (J.m_random() < (J.n(EXP_HEART) * J.n(k))):
										J.fcall(tro[0], [("b:" + J.s((t.get("kind") if t is Dictionary else J.g(t, "kind")))), 1.0])
										pass
									pass
								else:
									J.fcall(tro[0], [(t.get("kind") if t is Dictionary else J.g(t, "kind")), J.m_round((J.n(EXP_HUNT_TRO) * J.n(k)))])
									pass
								pass
							else:
								if sp is Dictionary: sp["dust"] = J.m_round(((5.0 * J.n(J.add(di, 1.0))) * J.n(k)))
								else: J.sk(sp, "dust", J.m_round(((5.0 * J.n(J.add(di, 1.0))) * J.n(k))))
								var _f7 = func(m_1 = null):
									return (m_1[0] if m_1 is Array and m_1.size() > 0 else J.gi(m_1, 0.0))
								var ks_1 = J.mc_map(J.g(J.gi(L_GameData.DUNGEONS, di), "mobs"), _f7)
								J.fcall(tro[0], [L_GameData.pick(ks_1), J.m_round((2.0 * J.n(k)))])
								pass
	if sp is Dictionary: sp["g"] = J.m_round((sp.get("g") if sp is Dictionary else J.g(sp, "g")))
	else: J.sk(sp, "g", J.m_round((sp.get("g") if sp is Dictionary else J.g(sp, "g"))))
	return sp

static func spAdd(a = null, b = null, half = null):
	var _f1 = func(v = null):
		return (J.m_floor(J.div(J.n(v), 2.0)) if (half is Array or half is Dictionary or (half and half == half)) else v)
	var h = _f1
	if a is Dictionary: a["g"] = J.add(((a.get("g") if a is Dictionary else J.g(a, "g")) if J.t((a.get("g") if a is Dictionary else J.g(a, "g"))) else 0.0), J.fcall(h, [((b.get("g") if b is Dictionary else J.g(b, "g")) if J.t((b.get("g") if b is Dictionary else J.g(b, "g"))) else 0.0)]))
	else: J.sk(a, "g", J.add(((a.get("g") if a is Dictionary else J.g(a, "g")) if J.t((a.get("g") if a is Dictionary else J.g(a, "g"))) else 0.0), J.fcall(h, [((b.get("g") if b is Dictionary else J.g(b, "g")) if J.t((b.get("g") if b is Dictionary else J.g(b, "g"))) else 0.0)])))
	if a is Dictionary: a["dust"] = J.add(((a.get("dust") if a is Dictionary else J.g(a, "dust")) if J.t((a.get("dust") if a is Dictionary else J.g(a, "dust"))) else 0.0), J.fcall(h, [((b.get("dust") if b is Dictionary else J.g(b, "dust")) if J.t((b.get("dust") if b is Dictionary else J.g(b, "dust"))) else 0.0)]))
	else: J.sk(a, "dust", J.add(((a.get("dust") if a is Dictionary else J.g(a, "dust")) if J.t((a.get("dust") if a is Dictionary else J.g(a, "dust"))) else 0.0), J.fcall(h, [((b.get("dust") if b is Dictionary else J.g(b, "dust")) if J.t((b.get("dust") if b is Dictionary else J.g(b, "dust"))) else 0.0)])))
	var _f2 = func(_u = null, i = null):
		return J.mod(i, 2.0)
	if a is Dictionary: a["items"] = J.mc_concat(((a.get("items") if a is Dictionary else J.g(a, "items")) if J.t((a.get("items") if a is Dictionary else J.g(a, "items"))) else []), (J.mc_filter((b.get("items") if b is Dictionary else J.g(b, "items")), _f2) if (half is Array or half is Dictionary or (half and half == half)) else (b.get("items") if b is Dictionary else J.g(b, "items"))))
	else: J.sk(a, "items", J.mc_concat(((a.get("items") if a is Dictionary else J.g(a, "items")) if J.t((a.get("items") if a is Dictionary else J.g(a, "items"))) else []), (J.mc_filter((b.get("items") if b is Dictionary else J.g(b, "items")), _f2) if (half is Array or half is Dictionary or (half and half == half)) else (b.get("items") if b is Dictionary else J.g(b, "items")))))
	if a is Dictionary: a["tro"] = ((a.get("tro") if a is Dictionary else J.g(a, "tro")) if J.t((a.get("tro") if a is Dictionary else J.g(a, "tro"))) else {})
	else: J.sk(a, "tro", ((a.get("tro") if a is Dictionary else J.g(a, "tro")) if J.t((a.get("tro") if a is Dictionary else J.g(a, "tro"))) else {}))
	for k in J.keys((b.get("tro") if b is Dictionary else J.g(b, "tro"))):
		var n = J.fcall(h, [J.gi((b.get("tro") if b is Dictionary else J.g(b, "tro")), k)])
		if (n is Array or n is Dictionary or (n and n == n)):
			J.si((a.get("tro") if a is Dictionary else J.g(a, "tro")), k, J.add((J.gi((a.get("tro") if a is Dictionary else J.g(a, "tro")), k) if J.t(J.gi((a.get("tro") if a is Dictionary else J.g(a, "tro")), k)) else 0.0), n))
			pass
		pass
	return a

static func spHalve(a = null):
	if a is Dictionary: a["g"] = J.m_floor(J.div(J.n(((a.get("g") if a is Dictionary else J.g(a, "g")) if J.t((a.get("g") if a is Dictionary else J.g(a, "g"))) else 0.0)), 2.0))
	else: J.sk(a, "g", J.m_floor(J.div(J.n(((a.get("g") if a is Dictionary else J.g(a, "g")) if J.t((a.get("g") if a is Dictionary else J.g(a, "g"))) else 0.0)), 2.0)))
	if a is Dictionary: a["dust"] = J.m_floor(J.div(J.n(((a.get("dust") if a is Dictionary else J.g(a, "dust")) if J.t((a.get("dust") if a is Dictionary else J.g(a, "dust"))) else 0.0)), 2.0))
	else: J.sk(a, "dust", J.m_floor(J.div(J.n(((a.get("dust") if a is Dictionary else J.g(a, "dust")) if J.t((a.get("dust") if a is Dictionary else J.g(a, "dust"))) else 0.0)), 2.0)))
	var _f1 = func(_u = null, i = null):
		return J.mod(i, 2.0)
	if a is Dictionary: a["items"] = J.mc_filter(((a.get("items") if a is Dictionary else J.g(a, "items")) if J.t((a.get("items") if a is Dictionary else J.g(a, "items"))) else []), _f1)
	else: J.sk(a, "items", J.mc_filter(((a.get("items") if a is Dictionary else J.g(a, "items")) if J.t((a.get("items") if a is Dictionary else J.g(a, "items"))) else []), _f1))
	for k in J.keys(((a.get("tro") if a is Dictionary else J.g(a, "tro")) if J.t((a.get("tro") if a is Dictionary else J.g(a, "tro"))) else {})):
		J.si((a.get("tro") if a is Dictionary else J.g(a, "tro")), k, J.m_floor(J.div(J.n(J.gi((a.get("tro") if a is Dictionary else J.g(a, "tro")), k)), 2.0)))
		if not J.t(J.gi((a.get("tro") if a is Dictionary else J.g(a, "tro")), k)):
			J.del((a.get("tro") if a is Dictionary else J.g(a, "tro")), k)
			pass
		pass

static func expNight(x = null):
	var t = (x.get("t") if x is Dictionary else J.g(x, "t"))
	var units = (x.get("units") if x is Dictionary else J.g(x, "units"))
	var lead = (units[0] if units is Array and units.size() > 0 else J.gi(units, 0.0))
	var o = {"pressed": ((x.get("pressed") if x is Dictionary else J.g(x, "pressed")) if J.t((x.get("pressed") if x is Dictionary else J.g(x, "pressed"))) else 0.0), "risky": J.eq((x.get("pick") if x is Dictionary else J.g(x, "pick")), "risky"), "odds": (null if J.gt((x.get("night") if x is Dictionary else J.g(x, "night")), 0.0) else (x.get("odds") if x is Dictionary else J.g(x, "odds"))), "bn": (x.get("bn") if x is Dictionary else J.g(x, "bn"))}
	var p = expOdds(units, t, o)
	var roll = {}
	var lost = []
	var ok = true
	var saved = null
	for s in J.iter(EXP_STEPS):
		if (((s is String and s == "approach") and J.t((o.get("risky") if o is Dictionary else J.g(o, "risky")))) or ((s is String and s == "fight") and J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "scav"))):
			J.si(roll, s, 1.0)
			continue
			pass
		J.si(roll, s, (1.0 if J.lt(J.m_random(), J.gi(p, s)) else 0.0))
		if ((s is String and s == "approach") and not J.t(J.gi(roll, s))):
			ok = false
			break
			pass
		if ((s is String and s == "fight") and not J.t(J.gi(roll, s))):
			ok = false
			break
			pass
		pass
	if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "camp"):
		for s_1 in J.iter(EXP_STEPS):
			J.si(roll, s_1, 1.0)
			pass
		ok = true
		pass
	if J.eq((roll.get("fight") if roll is Dictionary else J.g(roll, "fight")), 0.0):
		var _f1 = func(m = null):
			return (not J.t(L_GameSkillsMarket.hasTrait(m, "gravebound")))
		var fol = J.mc_filter(J.mc_slice(units, 1.0), _f1)
		if (J.t((o.get("risky") if o is Dictionary else J.g(o, "risky"))) and J.t((float(fol.size()) if fol is Array else J.length_(fol)))):
			var _f2 = func(a = null, b = null):
				return ((J.n((a.get("atk") if a is Dictionary else J.g(a, "atk"))) * J.n((a.get("maxHp") if a is Dictionary else J.g(a, "maxHp")))) - (J.n((b.get("atk") if b is Dictionary else J.g(b, "atk"))) * J.n((b.get("maxHp") if b is Dictionary else J.g(b, "maxHp")))))
			J.mc_push(lost, J.gi(J.mc_sort(J.mc_slice(fol), _f2), 0.0))
			pass
		else:
			for m_1 in J.iter(fol):
				if J.lt(J.m_random(), L_GameSkillsMarket.RAID_LOSS):
					if (not J.t((x.get("saved") if x is Dictionary else J.g(x, "saved"))) and J.t(L_GameSkillsMarket.isCommander(lead))):
						if x is Dictionary: x["saved"] = 1.0
						else: J.sk(x, "saved", 1.0)
						saved = m_1
						continue
						pass
					if (not (saved is Array or saved is Dictionary or (saved and saved == saved)) and J.t(L_GamePantheon.godExpSave())):
						saved = m_1
						continue
						pass
					J.mc_push(lost, m_1)
					pass
				pass
			pass
		pass
	if ((ok is Array or ok is Dictionary or (ok and ok == ok)) and J.t((o.get("risky") if o is Dictionary else J.g(o, "risky")))):
		if x is Dictionary: x["rk"] = 1.0
		else: J.sk(x, "rk", 1.0)
		pass
	var _f3 = func(m_2 = null):
		L_GameRuns.returnGear(m_2)
		L_GamePhasesTown.memorialize(m_2, {"raid": tDi(t)})
	J.mc_forEach(lost, _f3)
	var _f4 = func(m_3 = null):
		return (not J.mc_includes(lost, m_3))
	if x is Dictionary: x["units"] = J.mc_filter(units, _f4)
	else: J.sk(x, "units", J.mc_filter(units, _f4))
	if J.t((float(lost.size()) if lost is Array else J.length_(lost))):
		if x is Dictionary: x["lostN"] = J.add(((x.get("lostN") if x is Dictionary else J.g(x, "lostN")) if J.t((x.get("lostN") if x is Dictionary else J.g(x, "lostN"))) else 0.0), (float(lost.size()) if lost is Array else J.length_(lost)))
		else: J.sk(x, "lostN", J.add(((x.get("lostN") if x is Dictionary else J.g(x, "lostN")) if J.t((x.get("lostN") if x is Dictionary else J.g(x, "lostN"))) else 0.0), (float(lost.size()) if lost is Array else J.length_(lost))))
		pass
	var half = false
	var ev = null
	if ((ok is Array or ok is Dictionary or (ok and ok == ok)) and J.lt(J.m_random(), EXP_EVENT)):
		ev = expEvent(x)
		pass
	if (ok is Array or ok is Dictionary or (ok and ok == ok)):
		var k = (((1.0 + (J.n(EXP_PRESS_PAY) * J.n(((x.get("pressed") if x is Dictionary else J.g(x, "pressed")) if J.t((x.get("pressed") if x is Dictionary else J.g(x, "pressed"))) else 0.0)))) * J.n((J.add(1.0, EXP_RISKY_PAY) if J.t((o.get("risky") if o is Dictionary else J.g(o, "risky"))) else 1.0))) * (1.5 if (((ev is Array or ev is Dictionary or (ev and ev == ev)) and J.eq((ev.get("k") if ev is Dictionary else J.g(ev, "k")), "keeper")) and J.t((ev.get("won") if ev is Dictionary else J.g(ev, "won")))) else 1.0))
		var sp = expSpoils(x, k)
		var cv = expCover((x.get("units") if x is Dictionary else J.g(x, "units")))
		half = ((not J.t((cv.get("mend") if cv is Dictionary else J.g(cv, "mend")))) if J.t((not J.t((cv.get("mend") if cv is Dictionary else J.g(cv, "mend"))))) else (not J.t((roll.get("haul") if roll is Dictionary else J.g(roll, "haul")))))
		if not J.t((roll.get("haul") if roll is Dictionary else J.g(roll, "haul"))):
			var _t5 = ((x.get("sp") if x is Dictionary else J.g(x, "sp")) if J.t((x.get("sp") if x is Dictionary else J.g(x, "sp"))) else {})
			if x is Dictionary: x["sp"] = _t5
			else: J.sk(x, "sp", _t5)
			spHalve(_t5)
			pass
		var _t6 = ((x.get("sp") if x is Dictionary else J.g(x, "sp")) if J.t((x.get("sp") if x is Dictionary else J.g(x, "sp"))) else {})
		if x is Dictionary: x["sp"] = _t6
		else: J.sk(x, "sp", _t6)
		spAdd(_t6, sp, (not J.t((cv.get("mend") if cv is Dictionary else J.g(cv, "mend")))))
		if x is Dictionary: x["won"] = J.add(((x.get("won") if x is Dictionary else J.g(x, "won")) if J.t((x.get("won") if x is Dictionary else J.g(x, "won"))) else 0.0), 1.0)
		else: J.sk(x, "won", J.add(((x.get("won") if x is Dictionary else J.g(x, "won")) if J.t((x.get("won") if x is Dictionary else J.g(x, "won"))) else 0.0), 1.0))
		L_GamePlayer.tally("expNightsWon")
		pass
	L_GamePlayer.tally("expNights")
	if x is Dictionary: x["night"] = J.add(((x.get("night") if x is Dictionary else J.g(x, "night")) if J.t((x.get("night") if x is Dictionary else J.g(x, "night"))) else 0.0), 1.0)
	else: J.sk(x, "night", J.add(((x.get("night") if x is Dictionary else J.g(x, "night")) if J.t((x.get("night") if x is Dictionary else J.g(x, "night"))) else 0.0), 1.0))
	J.del(x, "pick")
	var _f7 = func(m_4 = null):
		return (m_4.get("nick") if m_4 is Dictionary else J.g(m_4, "nick"))
	var rec = {"n": (x.get("night") if x is Dictionary else J.g(x, "night")), "roll": roll, "ok": ok, "lost": J.mc_map(lost, _f7), "saved": ((saved.get("nick") if saved is Dictionary else J.g(saved, "nick")) if (saved is Array or saved is Dictionary or (saved and saved == saved)) else null), "half": half}
	if (ev is Array or ev is Dictionary or (ev and ev == ev)):
		if rec is Dictionary: rec["ev"] = (ev.get("k") if ev is Dictionary else J.g(ev, "k"))
		else: J.sk(rec, "ev", (ev.get("k") if ev is Dictionary else J.g(ev, "k")))
		if rec is Dictionary: rec["evm"] = (ev.get("m") if ev is Dictionary else J.g(ev, "m"))
		else: J.sk(rec, "evm", (ev.get("m") if ev is Dictionary else J.g(ev, "m")))
		pass
	if x is Dictionary: x["log"] = J.mc_slice(J.mc_concat(((x.get("log") if x is Dictionary else J.g(x, "log")) if J.t((x.get("log") if x is Dictionary else J.g(x, "log"))) else []), [rec]), (-3.0))
	else: J.sk(x, "log", J.mc_slice(J.mc_concat(((x.get("log") if x is Dictionary else J.g(x, "log")) if J.t((x.get("log") if x is Dictionary else J.g(x, "log"))) else []), [rec]), (-3.0)))
	return rec

static func expHome(x = null):
	var sp = ((x.get("sp") if x is Dictionary else J.g(x, "sp")) if J.t((x.get("sp") if x is Dictionary else J.g(x, "sp"))) else {})
	var t = (x.get("t") if x is Dictionary else J.g(x, "t"))
	var di = tDi(t)
	var items = 0.0
	var full = 0.0
	if J.t((sp.get("g") if sp is Dictionary else J.g(sp, "g"))):
		var _o1 = L_GameData.S
		var _t2 = J.add(J.g(_o1, "gold"), (sp.get("g") if sp is Dictionary else J.g(sp, "g")))
		J.sk_acc(_o1, "gold", _t2)
		pass
	if J.t((sp.get("dust") if sp is Dictionary else J.g(sp, "dust"))):
		if L_GameData.S is Dictionary: L_GameData.S["dust"] = J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (sp.get("dust") if sp is Dictionary else J.g(sp, "dust")))
		else: J.sk(L_GameData.S, "dust", J.add(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (sp.get("dust") if sp is Dictionary else J.g(sp, "dust"))))
		pass
	for k in J.keys(((sp.get("tro") if sp is Dictionary else J.g(sp, "tro")) if J.t((sp.get("tro") if sp is Dictionary else J.g(sp, "tro"))) else {})):
		J.si((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k, J.add((J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), k)) else 0.0), J.gi((sp.get("tro") if sp is Dictionary else J.g(sp, "tro")), k)))
		pass
	for id in J.iter(((sp.get("items") if sp is Dictionary else J.g(sp, "items")) if J.t((sp.get("items") if sp is Dictionary else J.g(sp, "items"))) else [])):
		if J.t(L_GameRuns.addItem(id)):
			items = J.n(items) + 1.0
			pass
		else:
			full = J.n(full) + 1.0
			pass
		pass
	var ore = L_GamePurse.psOrchard(x)
	L_GameStory.stExpHome(x)
	var nw = ((x.get("won") if x is Dictionary else J.g(x, "won")) if J.t((x.get("won") if x is Dictionary else J.g(x, "won"))) else 0.0)
	if (nw is Array or nw is Dictionary or (nw and nw == nw)):
		var _f3 = func(m = null):
			return L_GamePlayer.minionXp(m, J.m_round((((J.n(L_GameData.mneed((m.get("lvl") if m is Dictionary else J.g(m, "lvl")))) * J.n(L_GameSkillsMarket.RAID_XP)) * J.n(nw)) * J.n((EXP_SCAV_XP if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "scav") else 1.0)))))
		J.mc_forEach((x.get("units") if x is Dictionary else J.g(x, "units")), _f3)
		pass
	else:
		var _f4 = func(m_1 = null):
			return L_GamePlayer.minionXp(m_1, J.m_round(((J.n(L_GameData.mneed((m_1.get("lvl") if m_1 is Dictionary else J.g(m_1, "lvl")))) * J.n(L_GameSkillsMarket.RAID_XP)) * 0.25)))
		J.mc_forEach((x.get("units") if x is Dictionary else J.g(x, "units")), _f4)
		pass
	var won = J.gt(nw, 0.0)
	if (won is Array or won is Dictionary or (won and won == won)):
		L_GamePlayer.tally("raidWins")
		L_GamePlayer.tally(("exp_" + J.s((t.get("k") if t is Dictionary else J.g(t, "k")))))
		if not J.t((x.get("lostN") if x is Dictionary else J.g(x, "lostN"))):
			L_GamePlayer.tally("expClean")
			if J.ge(((x.get("night") if x is Dictionary else J.g(x, "night")) if J.t((x.get("night") if x is Dictionary else J.g(x, "night"))) else 1.0), 2.0):
				L_GamePlayer.tally("expLong")
				pass
			pass
		if (J.le(di, 1.0) and (not J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "scav"))):
			L_GameDread.dread(L_GameDread.DREAD_RAID)
			pass
		pass
	var _f5 = func(a = null, b = null):
		return J.add(a, b)
	var tro = J.mc_reduce(J.call_static("Object", "values", [((sp.get("tro") if sp is Dictionary else J.g(sp, "tro")) if J.t((sp.get("tro") if sp is Dictionary else J.g(sp, "tro"))) else {})]), _f5, 0.0)
	if (won is Array or won is Dictionary or (won and won == won)):
		if not J.t((x.get("lostN") if x is Dictionary else J.g(x, "lostN"))):
			L_GamePantheon.deedAt("exp", "clean")
			pass
		if (J.t(L_GameWx.wxIs("snow")) or J.eq(L_GameWx.seasonNow(), "dark")):
			L_GamePantheon.deedAt("exp", "cold")
			pass
		if J.ge(tro, 10.0):
			L_GamePantheon.deedAt("exp", "haul")
			pass
		if J.t(L_GamePantheon.named(J.gi((x.get("units") if x is Dictionary else J.g(x, "units")), 0.0))):
			L_GamePantheon.deedAt("exp", "named")
			pass
		if J.t((x.get("rk") if x is Dictionary else J.g(x, "rk"))):
			L_GamePantheon.deedAt("exp", "risky")
			pass
		pass
	var got = J.mc_join(J.mc_filter([((("+" + J.s((sp.get("g") if sp is Dictionary else J.g(sp, "g")))) + " gold") if J.t((sp.get("g") if sp is Dictionary else J.g(sp, "g"))) else ""), ((("+" + J.s((sp.get("dust") if sp is Dictionary else J.g(sp, "dust")))) + " bone dust") if J.t((sp.get("dust") if sp is Dictionary else J.g(sp, "dust"))) else ""), (((J.s(tro) + " troph") + ("ies" if J.gt(tro, 1.0) else "y")) if (tro is Array or tro is Dictionary or (tro and tro == tro)) else ""), ((((J.s(items) + " piece") + ("s" if J.gt(items, 1.0) else "")) + " of gear") if (items is Array or items is Dictionary or (items and items == items)) else ""), ((J.s(ore) + " ore") if (ore is Array or ore is Dictionary or (ore and ore == ore)) else "")], J.builtin("Boolean")), ", ")
	var msg = (((((J.s(J.g(J.gi((x.get("units") if x is Dictionary else J.g(x, "units")), 0.0), "nick")) + " is back from ") + J.s(tName(t))) + ((": " + J.s((got if (got is Array or got is Dictionary or (got and got == got)) else "nothing worth carrying"))) if (won is Array or won is Dictionary or (won and won == won)) else " with nothing")) + (((" (" + J.s(full)) + " left behind: your bag is full)") if (full is Array or full is Dictionary or (full and full == full)) else "")) + ".")
	msg = J.add(msg, L_GameAfter.afterHome(x))
	var _f6 = func(m_2 = null):
		var _t7 = J.call_static("Array", "isArray", [(x.get("res") if x is Dictionary else J.g(x, "res"))])
		return L_GamePhasesTown.placeMinion(m_2, (J.mc_includes((x.get("res") if x is Dictionary else J.g(x, "res")), (m_2.get("uid") if m_2 is Dictionary else J.g(m_2, "uid"))) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7))
	msg = J.add(msg, L_GameSkillsMarket.homeLine(J.mc_map((x.get("units") if x is Dictionary else J.g(x, "units")), _f6)))
	L_GamePlayer.notify(msg, ("ok" if (won is Array or won is Dictionary or (won and won == won)) else "bad"))
	var lostN = ((x.get("lostN") if x is Dictionary else J.g(x, "lostN")) if J.t((x.get("lostN") if x is Dictionary else J.g(x, "lostN"))) else 0.0)
	if L_GameData.S is Dictionary: L_GameData.S["raidLog"] = J.mc_slice(J.mc_concat([{"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "di": (t.get("di") if t is Dictionary else J.g(t, "di")), "won": won, "nick": J.g(J.gi((x.get("units") if x is Dictionary else J.g(x, "units")), 0.0), "nick"), "lost": lostN, "k": (t.get("k") if t is Dictionary else J.g(t, "k")), "nights": ((x.get("night") if x is Dictionary else J.g(x, "night")) if J.t((x.get("night") if x is Dictionary else J.g(x, "night"))) else 1.0)}], ((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog")) if J.t((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog"))) else [])), 0.0, L_GameSkillsMarket.RAID_LOG)
	else: J.sk(L_GameData.S, "raidLog", J.mc_slice(J.mc_concat([{"day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "di": (t.get("di") if t is Dictionary else J.g(t, "di")), "won": won, "nick": J.g(J.gi((x.get("units") if x is Dictionary else J.g(x, "units")), 0.0), "nick"), "lost": lostN, "k": (t.get("k") if t is Dictionary else J.g(t, "k")), "nights": ((x.get("night") if x is Dictionary else J.g(x, "night")) if J.t((x.get("night") if x is Dictionary else J.g(x, "night"))) else 1.0)}], ((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog")) if J.t((L_GameData.S.get("raidLog") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raidLog"))) else [])), 0.0, L_GameSkillsMarket.RAID_LOG))
	return {"won": won, "lost": lostN}

static func expChoose(i = null, c = null):
	var x = J.gi(((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if J.t((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))) else []), i)
	if (((not (x is Array or x is Dictionary or (x and x == x)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.mc_includes(["press", "risky", "home"], c)) or J.ge(((x.get("night") if x is Dictionary else J.g(x, "night")) if J.t((x.get("night") if x is Dictionary else J.g(x, "night"))) else 0.0), ((x.get("nights") if x is Dictionary else J.g(x, "nights")) if J.t((x.get("nights") if x is Dictionary else J.g(x, "nights"))) else 1.0))):
		return false
	if (c is String and c == "home"):
		J.mc_splice((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")), i, 1.0)
		expHome(x)
		return true
	if x is Dictionary: x["pick"] = c
	else: J.sk(x, "pick", c)
	return true

static func expOut():
	var _f1 = func(x = null):
		var _t2 = J.lt(((x.get("night") if x is Dictionary else J.g(x, "night")) if J.t((x.get("night") if x is Dictionary else J.g(x, "night"))) else 0.0), ((x.get("nights") if x is Dictionary else J.g(x, "nights")) if J.t((x.get("nights") if x is Dictionary else J.g(x, "nights"))) else 1.0))
		return (J.gt(((x.get("night") if x is Dictionary else J.g(x, "night")) if J.t((x.get("night") if x is Dictionary else J.g(x, "night"))) else 0.0), 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return J.mc_filter(((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if J.t((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))) else []), _f1)

static func expFix(x = null):
	var t = ({"k": J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "k"), "di": J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "di")} if ((J.t((x.get("t") if x is Dictionary else J.g(x, "t"))) and J.mc_includes(EXP_TARGETS, J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "k"))) and J.t(J.gi(L_GameData.RK, J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "di")))) else {"k": "gate", "di": (x.get("di") if x is Dictionary else J.g(x, "di"))})
	if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "band"):
		if t is Dictionary: t["f"] = J.m_max_v([10.0, (J.m_floor(J.div(J.n((J.n(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "f")) if J.t(J.n(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "f"))) else 10.0)), 10.0)) * 10.0)])
		else: J.sk(t, "f", J.m_max_v([10.0, (J.m_floor(J.div(J.n((J.n(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "f")) if J.t(J.n(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "f"))) else 10.0)), 10.0)) * 10.0)]))
		pass
	if J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "hunt"):
		if (J.eq(J.typeof_(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "kind")), "string") and J.t(J.gi(L_GameSkillsMarket.TROPHY, (("b:" + J.s(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "kind"))) if J.t(L_GameData.bossKind(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "kind"))) else J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "kind"))))):
			if t is Dictionary: t["kind"] = J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "kind")
			else: J.sk(t, "kind", J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "kind"))
			pass
		else:
			if t is Dictionary: t["k"] = "gate"
			else: J.sk(t, "k", "gate")
			pass
		pass
	if (((J.eq((t.get("k") if t is Dictionary else J.g(t, "k")), "gate") and J.t((x.get("t") if x is Dictionary else J.g(x, "t")))) and J.ge(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "h"), 1.0)) and J.lt(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "h"), (float(L_GameGateRules.HEAT.size()) if L_GameGateRules.HEAT is Array else J.length_(L_GameGateRules.HEAT)))):
		if t is Dictionary: t["h"] = J.m_floor(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "h"))
		else: J.sk(t, "h", J.m_floor(J.g((x.get("t") if x is Dictionary else J.g(x, "t")), "h")))
		pass
	var NL = J.mc_concat(expNights((t.get("k") if t is Dictionary else J.g(t, "k")), 0.0), expNights((t.get("k") if t is Dictionary else J.g(t, "k")), 1.0))
	var nights = ((x.get("nights") if x is Dictionary else J.g(x, "nights")) if (J.mc_includes(NL, (x.get("nights") if x is Dictionary else J.g(x, "nights"))) or J.mc_includes(NL, (J.n((x.get("nights") if x is Dictionary else J.g(x, "nights"))) - 1.0))) else J.gi(expNights((t.get("k") if t is Dictionary else J.g(t, "k"))), 0.0))
	var out = {"t": t, "nights": nights, "night": L_GameData.clamp_(J.m_floor((J.n((x.get("night") if x is Dictionary else J.g(x, "night"))) if J.t(J.n((x.get("night") if x is Dictionary else J.g(x, "night")))) else 0.0)), 0.0, nights)}
	if (J.t((x.get("sp") if x is Dictionary else J.g(x, "sp"))) and J.eq(J.typeof_((x.get("sp") if x is Dictionary else J.g(x, "sp"))), "object")):
		var _f1 = func(id = null):
			return J.gi(L_GameData.ITEM, id)
		var sp = {"g": J.m_max_v([0.0, J.m_floor((J.n(J.g((x.get("sp") if x is Dictionary else J.g(x, "sp")), "g")) if J.t(J.n(J.g((x.get("sp") if x is Dictionary else J.g(x, "sp")), "g"))) else 0.0))]), "dust": J.m_max_v([0.0, J.m_floor((J.n(J.g((x.get("sp") if x is Dictionary else J.g(x, "sp")), "dust")) if J.t(J.n(J.g((x.get("sp") if x is Dictionary else J.g(x, "sp")), "dust"))) else 0.0))]), "items": (J.mc_filter(J.g((x.get("sp") if x is Dictionary else J.g(x, "sp")), "items"), _f1) if J.call_static("Array", "isArray", [J.g((x.get("sp") if x is Dictionary else J.g(x, "sp")), "items")]) else []), "tro": {}}
		for k in J.keys((J.g((x.get("sp") if x is Dictionary else J.g(x, "sp")), "tro") if J.t(J.g((x.get("sp") if x is Dictionary else J.g(x, "sp")), "tro")) else {})):
			if (J.t(J.gi(L_GameSkillsMarket.TROPHY, k)) and J.gt(J.gi(J.g((x.get("sp") if x is Dictionary else J.g(x, "sp")), "tro"), k), 0.0)):
				J.si((sp.get("tro") if sp is Dictionary else J.g(sp, "tro")), k, J.m_floor(J.gi(J.g((x.get("sp") if x is Dictionary else J.g(x, "sp")), "tro"), k)))
				pass
			pass
		if out is Dictionary: out["sp"] = sp
		else: J.sk(out, "sp", sp)
		pass
	for k_1 in J.iter(["won", "pressed", "saved", "lostN", "rk"]):
		if J.gt(J.gi(x, k_1), 0.0):
			J.si(out, k_1, J.m_floor(J.gi(x, k_1)))
			pass
		pass
	if (J.eq((x.get("pick") if x is Dictionary else J.g(x, "pick")), "press") or J.eq((x.get("pick") if x is Dictionary else J.g(x, "pick")), "risky")):
		if out is Dictionary: out["pick"] = (x.get("pick") if x is Dictionary else J.g(x, "pick"))
		else: J.sk(out, "pick", (x.get("pick") if x is Dictionary else J.g(x, "pick")))
		pass
	if J.call_static("Array", "isArray", [(x.get("log") if x is Dictionary else J.g(x, "log"))]):
		var _f2 = func(r = null):
			return (J.eq(J.typeof_(r), "object") if (r is Array or r is Dictionary or (r and r == r)) else r)
		var _f3 = func(r_1 = null):
			var _f4 = func(s = null):
				return (J.has_key((r_1.get("roll") if r_1 is Dictionary else J.g(r_1, "roll")), s) if J.t((r_1.get("roll") if r_1 is Dictionary else J.g(r_1, "roll"))) else (r_1.get("roll") if r_1 is Dictionary else J.g(r_1, "roll")))
			var _f5 = func(s_1 = null):
				return [s_1, (1.0 if J.t(J.gi((r_1.get("roll") if r_1 is Dictionary else J.g(r_1, "roll")), s_1)) else 0.0)]
			var _f6 = func(s_2 = null):
				return J.eq(J.typeof_(s_2), "string")
			var kept := {"n": J.m_floor((J.n((r_1.get("n") if r_1 is Dictionary else J.g(r_1, "n"))) if J.t(J.n((r_1.get("n") if r_1 is Dictionary else J.g(r_1, "n")))) else 1.0)), "roll": J.call_static("Object", "fromEntries", [J.mc_map(J.mc_filter(EXP_STEPS, _f4), _f5)]), "ok": (not not J.t((r_1.get("ok") if r_1 is Dictionary else J.g(r_1, "ok")))), "lost": (J.mc_map(J.mc_filter((r_1.get("lost") if r_1 is Dictionary else J.g(r_1, "lost")), _f6), J.fv(L_GamePhasesTown.cleanNick)) if J.call_static("Array", "isArray", [(r_1.get("lost") if r_1 is Dictionary else J.g(r_1, "lost"))]) else []), "saved": (L_GamePhasesTown.cleanNick((r_1.get("saved") if r_1 is Dictionary else J.g(r_1, "saved"))) if J.eq(J.typeof_((r_1.get("saved") if r_1 is Dictionary else J.g(r_1, "saved"))), "string") else null), "half": (not not J.t((r_1.get("half") if r_1 is Dictionary else J.g(r_1, "half"))))}
			for k_ in ["ev", "evm"]:   # what the squad met on the road that night
				if J.g(r_1, k_) is String: kept[k_] = J.g(r_1, k_)
			return kept
		if out is Dictionary: out["log"] = J.mc_map(J.mc_slice(J.mc_filter((x.get("log") if x is Dictionary else J.g(x, "log")), _f2), (-3.0)), _f3)
		else: J.sk(out, "log", J.mc_map(J.mc_slice(J.mc_filter((x.get("log") if x is Dictionary else J.g(x, "log")), _f2), (-3.0)), _f3))
		pass
	var o = {}
	for k_2 in J.iter(J.call_static("Object", "keys", [x])):
		if J.has_key(out, k_2):
			J.si(o, k_2, J.gi(out, k_2))
			pass
		pass
	for k_3 in J.keys(out):
		if not J.has_key(o, k_3):
			J.si(o, k_3, J.gi(out, k_3))
			pass
		pass
	return o

static func expOrderFix(o = null):
	var t = (J.call_static("Object", "assign", [{"k": J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "k"), "di": J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "di")}, ({"f": J.m_max_v([10.0, (J.m_floor(J.div(J.n((J.n(J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "f")) if J.t(J.n(J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "f"))) else 10.0)), 10.0)) * 10.0)])} if J.eq(J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "k"), "band") else {}), ({"kind": J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "kind")} if (J.eq(J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "k"), "hunt") and J.eq(J.typeof_(J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "kind")), "string")) else {}), ({"h": J.m_floor(J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "h"))} if ((J.eq(J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "k"), "gate") and J.ge(J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "h"), 1.0)) and J.lt(J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "h"), (float(L_GameGateRules.HEAT.size()) if L_GameGateRules.HEAT is Array else J.length_(L_GameGateRules.HEAT)))) else {})]) if ((J.t((o.get("t") if o is Dictionary else J.g(o, "t"))) and J.mc_includes(EXP_TARGETS, J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "k"))) and J.t(J.gi(L_GameData.RK, J.g((o.get("t") if o is Dictionary else J.g(o, "t")), "di")))) else null)
	return ({"t": t, "nights": ((o.get("nights") if o is Dictionary else J.g(o, "nights")) if J.mc_includes(expNights((t.get("k") if t is Dictionary else J.g(t, "k"))), (o.get("nights") if o is Dictionary else J.g(o, "nights"))) else J.gi(expNights((t.get("k") if t is Dictionary else J.g(t, "k"))), 0.0))} if (t is Array or t is Dictionary or (t and t == t)) else {})

static func resolveRaid(x = null):
	if not J.t((x.get("t") if x is Dictionary else J.g(x, "t"))):
		if x is Dictionary: x["t"] = {"k": "gate", "di": (x.get("di") if x is Dictionary else J.g(x, "di"))}
		else: J.sk(x, "t", {"k": "gate", "di": (x.get("di") if x is Dictionary else J.g(x, "di"))})
		pass
	if not J.t((x.get("nights") if x is Dictionary else J.g(x, "nights"))):
		if x is Dictionary: x["nights"] = 1.0
		else: J.sk(x, "nights", 1.0)
		pass
	var rec = expNight(x)
	if J.ge((x.get("night") if x is Dictionary else J.g(x, "night")), (x.get("nights") if x is Dictionary else J.g(x, "nights"))):
		if J.t((rec.get("evm") if rec is Dictionary else J.g(rec, "evm"))):
			L_GamePlayer.notify((rec.get("evm") if rec is Dictionary else J.g(rec, "evm")), ("bad" if (J.eq((rec.get("ev") if rec is Dictionary else J.g(rec, "ev")), "keeper") and not J.t((rec.get("ok") if rec is Dictionary else J.g(rec, "ok")))) else "ok"))
			pass
		var r = expHome(x)
		return {"won": (r.get("won") if r is Dictionary else J.g(r, "won")), "lost": J.length_((rec.get("lost") if rec is Dictionary else J.g(rec, "lost"))), "home": true}
	if x is Dictionary: x["pressed"] = J.add(((x.get("pressed") if x is Dictionary else J.g(x, "pressed")) if J.t((x.get("pressed") if x is Dictionary else J.g(x, "pressed"))) else 0.0), 1.0)
	else: J.sk(x, "pressed", J.add(((x.get("pressed") if x is Dictionary else J.g(x, "pressed")) if J.t((x.get("pressed") if x is Dictionary else J.g(x, "pressed"))) else 0.0), 1.0))
	var P_ = J.m_round((J.n(expNightOdds((x.get("units") if x is Dictionary else J.g(x, "units")), (x.get("t") if x is Dictionary else J.g(x, "t")), {"pressed": (x.get("pressed") if x is Dictionary else J.g(x, "pressed"))})) * 100.0))
	var _f1 = func(s = null):
		return J.has_key((rec.get("roll") if rec is Dictionary else J.g(rec, "roll")), s)
	var _f2 = func(s_1 = null):
		return (J.s(J.gi(EXP_STEP_NAME, s_1)) + (" held" if J.t(J.gi((rec.get("roll") if rec is Dictionary else J.g(rec, "roll")), s_1)) else " failed"))
	L_GamePlayer.notify((((((((((((((((("Night " + J.s((rec.get("n") if rec is Dictionary else J.g(rec, "n")))) + " of ") + J.s((x.get("nights") if x is Dictionary else J.g(x, "nights")))) + ", ") + J.s(tName((x.get("t") if x is Dictionary else J.g(x, "t"))))) + ": ") + J.mc_join(J.mc_map(J.mc_filter(EXP_STEPS, _f1), _f2), ", ")) + ".") + (((" Fallen: " + J.mc_join((rec.get("lost") if rec is Dictionary else J.g(rec, "lost")), ", ")) + ".") if J.t(J.length_((rec.get("lost") if rec is Dictionary else J.g(rec, "lost")))) else "")) + (((((" " + J.s(J.g(J.gi((x.get("units") if x is Dictionary else J.g(x, "units")), 0.0), "nick"))) + " shielded ") + J.s((rec.get("saved") if rec is Dictionary else J.g(rec, "saved")))) + ".") if J.t((rec.get("saved") if rec is Dictionary else J.g(rec, "saved"))) else "")) + " ") + J.s(J.g(J.gi((x.get("units") if x is Dictionary else J.g(x, "units")), 0.0), "nick"))) + " waits for your word: press on (") + J.s(P_)) + "% tonight) or come home.") + ((" " + J.s((rec.get("evm") if rec is Dictionary else J.g(rec, "evm")))) if J.t((rec.get("evm") if rec is Dictionary else J.g(rec, "evm"))) else "")), ("ok" if J.t((rec.get("ok") if rec is Dictionary else J.g(rec, "ok"))) else "bad"))
	return {"won": (rec.get("ok") if rec is Dictionary else J.g(rec, "ok")), "lost": J.length_((rec.get("lost") if rec is Dictionary else J.g(rec, "lost"))), "home": false}

static func resolveRaids():
	var all = ((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")) if J.t((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids"))) else [])
	var out = []
	if L_GameData.S is Dictionary: L_GameData.S["raids"] = J.mc_slice(all)
	else: J.sk(L_GameData.S, "raids", J.mc_slice(all))
	for x in J.iter(all):
		var _f1 = func(y = null):
			return (not J.eq(y, x))
		if L_GameData.S is Dictionary: L_GameData.S["raids"] = J.mc_filter((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")), _f1)
		else: J.sk(L_GameData.S, "raids", J.mc_filter((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")), _f1))
		var r = resolveRaid(x)
		J.mc_push(out, r)
		if not J.t((r.get("home") if r is Dictionary else J.g(r, "home"))):
			J.mc_push((L_GameData.S.get("raids") if L_GameData.S is Dictionary else J.g(L_GameData.S, "raids")), x)
			pass
		pass
	return out

static func rallyCmdrs():
	var _f1 = func(m = null):
		var _t2 = L_GameSkillsMarket.isCommander(m)
		return (J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)

static func canRally():
	var _t1 = ((not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
	var _t2 = ((not (J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd")) and J.t(J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"), "rally")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return ((J.length_(rallyCmdrs()) > 0.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func rally(k = null):
	if (not J.t(canRally()) or ((not (k is String and k == "dmg")) and (not (k is String and k == "cleanse")))):
		return false
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var c = J.gi(rallyCmdrs(), 0.0)
	if r is Dictionary: r["cmd"] = ((r.get("cmd") if r is Dictionary else J.g(r, "cmd")) if J.t((r.get("cmd") if r is Dictionary else J.g(r, "cmd"))) else {})
	else: J.sk(r, "cmd", ((r.get("cmd") if r is Dictionary else J.g(r, "cmd")) if J.t((r.get("cmd") if r is Dictionary else J.g(r, "cmd"))) else {}))
	J.sk((r.get("cmd") if r is Dictionary else J.g(r, "cmd")), "rally", k)
	L_GamePlayer.tally("rallies")
	if (k is String and k == "dmg"):
		if r is Dictionary: r["rally"] = (r.get("turn") if r is Dictionary else J.g(r, "turn"))
		else: J.sk(r, "rally", (r.get("turn") if r is Dictionary else J.g(r, "turn")))
		J.fcall(L_GameRuns.log_, [(((("Rally: " + J.s((c.get("nick") if c is Dictionary else J.g(c, "nick")))) + " roars, and your dead strike ") + J.s(J.m_round(((J.n(rallyK(true)) - 1.0) * 100.0)))) + "% harder this turn."), "ok"])
		pass
	else:
		var n = 0.0
		for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
			if J.gt((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
				var st = J.call_static("Object", "keys", [((m.get("st") if m is Dictionary else J.g(m, "st")) if J.t((m.get("st") if m is Dictionary else J.g(m, "st"))) else {})])
				var dt = J.call_static("Object", "keys", [((m.get("dots") if m is Dictionary else J.g(m, "dots")) if J.t((m.get("dots") if m is Dictionary else J.g(m, "dots"))) else {})])
				if J.t((float(st.size()) if st is Array else J.length_(st))):
					J.del((m.get("st") if m is Dictionary else J.g(m, "st")), (st[0] if st is Array and st.size() > 0 else J.gi(st, 0.0)))
					n = J.n(n) + 1.0
					pass
				else:
					if J.t((float(dt.size()) if dt is Array else J.length_(dt))):
						J.del((m.get("dots") if m is Dictionary else J.g(m, "dots")), (dt[0] if dt is Array and dt.size() > 0 else J.gi(dt, 0.0)))
						n = J.n(n) + 1.0
						pass
				pass
			pass
		J.fcall(L_GameRuns.log_, [(((((("Rally: " + J.s((c.get("nick") if c is Dictionary else J.g(c, "nick")))) + " steadies the line. ") + J.s(n)) + " minion") + (" sheds" if (n is float and n == 1.0) else "s shed")) + " a condition."), "ok"])
		pass
	J.fcall(L_Scenes.sfx, ["skill"])
	return true

static func rallyK(any = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if (not (r is Array or r is Dictionary or (r and r == r)) or (not (any is Array or any is Dictionary or (any and any == any)) and ((((not J.eq((r.get("rally") if r is Dictionary else J.g(r, "rally")), (r.get("turn") if r is Dictionary else J.g(r, "turn")))) or not (L_GameRuns.HITTER is Array or L_GameRuns.HITTER is Dictionary or (L_GameRuns.HITTER and L_GameRuns.HITTER == L_GameRuns.HITTER))) or J.eq(L_GameRuns.HITTER, (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) or not J.mc_includes((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), L_GameRuns.HITTER)))):
		return 1.0
	return J.add(J.add(1.0, RALLY_DMG), (RALLY_TWO if (J.length_(rallyCmdrs()) > 1.0) else 0.0))

static func elderCmdr():
	var _f1 = func(m = null):
		return J.ge(((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0), ELDER_STAGE)
	return J.mc_some(rallyCmdrs(), _f1)

static func rallyHTML():
	if not J.t(J.length_(rallyCmdrs())):
		return ""
	var used = (J.g(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"), "rally") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd")) else J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"))
	return ((((((((((("<span class=\"cmd-l\" title=\"A Commander's free order, once a room\">Rally:</span><button class=\"btn small\" data-a=\"rally\" data-k=\"dmg\" title=\"Your minions deal " + J.s(J.m_round((J.n(RALLY_DMG) * 100.0)))) + "% more damage this turn\"") + (" disabled" if (used is Array or used is Dictionary or (used and used == used)) else "")) + ">Strike harder") + (" &middot; given" if (used is String and used == "dmg") else "")) + "</button>") + "<button class=\"btn small\" data-a=\"rally\" data-k=\"cleanse\" title=\"Every minion sheds one condition\"") + (" disabled" if (used is Array or used is Dictionary or (used and used == used)) else "")) + ">Steady") + (" &middot; given" if (used is String and used == "cleanse") else "")) + "</button>")

