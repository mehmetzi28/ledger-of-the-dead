# Translated from src/game-phyl.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GamePhyl
extends RefCounted

static var PHYL_ON = null
static var CORR_ELITE = null
static var CORR_BOSS = null
static var CORR_DARK = null
static var CORR_DARK_DAY = null
static var CORR_ALTAR = null
static var CORR_ETERNAL = null
static var CORR_RAID = null
static var CORR_TERROR = null
static var CORR_CLEAN = null
static var CORR_BURY = null
static var CORR_MEM = null
static var CORR_GOD = null
static var PHYL_LV = null
static var PHYL_AT = null
static var PHYL_FLOOR = null
static var PHYL_SHATTER = null
static var CORR_SEEN = null
static var CORR_HUNGER = null
static var CORR_HUNGER_P = null
static var CORR_NAMED = null
static var HUNGER_DMG = null
static var HUNGER_HP = null
static var NAMED_BOSS = null
static var VESSELS = null
static var VESSEL_IDS = null
static var CORR_BANDS = null
static var FM_FORM_AT = null
static var FM_FORM_S2 = null
static var FM_FORM_S3 = null
static var FM_LICH_ELEM = null
static var FM_LICH_HEAL = null
static var FM_LICH_WARD = null
static var FM_LICH_PW = null
static var FM_BLOOD_HEAL = null
static var FM_BLOOD_FIEND = null
static var FM_BLOOD_SUN = null
static var FM_BLOOD_KILL = null
static var FM_COL_HP = null
static var FM_COL_ROW = null
static var FM_COL_SIPH = null
static var FM_COL_DR = null
static var FM_SAINT_DMG = null
static var FM_SAINT_ORDERS = null
static var FM_SAINT_ARMY = null
static var FM_HERALD_MEND = null
static var FM_HERALD_PLAGUE = null
static var FM_HERALD_AIR = null
static var FM_APO_WINTER = null
static var FM_APO_FEAST = null
static var FM_APO_FEAST_HEAL = null
static var FM_APO_QUAKE = null
static var FM_APO_HYMN = null
static var FM_APO_PANDEMIC = null
static var FORMS = null
static var FORM_IDS = null
static var FORM_TINT = null

static func _top():
	PHYL_ON = true
	CORR_ELITE = 1.0
	CORR_BOSS = 3.0
	CORR_DARK = 0.2
	CORR_DARK_DAY = 0.5
	CORR_ALTAR = 5.0
	CORR_ETERNAL = 5.0
	CORR_RAID = 10.0
	CORR_TERROR = 1.0
	CORR_CLEAN = 2.0
	CORR_BURY = 1.0
	CORR_MEM = 2.0
	CORR_GOD = 1.0
	PHYL_LV = 30.0
	PHYL_AT = 25.0
	PHYL_FLOOR = 25.0
	PHYL_SHATTER = 20000.0
	CORR_SEEN = 50.0
	CORR_HUNGER = 75.0
	CORR_HUNGER_P = 0.1
	CORR_NAMED = 100.0
	HUNGER_DMG = 0.05
	HUNGER_HP = 0.05
	NAMED_BOSS = 1.15
	VESSELS = J.data("game_phyl", "VESSELS")
	VESSEL_IDS = J.call_static("Object", "keys", [VESSELS])
	CORR_BANDS = [{"min": 0.0, "name": "Clean"}, {"min": PHYL_AT, "name": "Stained"}, {"min": CORR_SEEN, "name": "Marked"}, {"min": CORR_HUNGER, "name": "Hungering"}, {"min": CORR_NAMED, "name": "Named"}]
	var _f1 = func():
		return J.ge(L_GamePlayer.T_("shattered"), 1.0)
	var _f2 = func(_p0 = null):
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
	J.mc_forEach([["ph_mortal", "Mortal Again", "Shatter the phylactery at the Temple.", _f1, {"hpp": 4.0}, 4.0]], _f2)
	var _f3 = func():
		var _t4 = (PHYL_ON if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (phylCan() if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "phyl", "t": "The phylactery", "m": (((("The Ledger has been watching what you do with it. Your corruption is on the Status panel, under the ink stain. At level " + J.s(PHYL_LV)) + " and corruption ") + J.s(PHYL_AT)) + ", you may bind your soul into a vessel: once a day, a killing blow leaves you standing."), "when": _f3})
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["phyl"] = ["sys", "phyl"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "phyl", ["sys", "phyl"])
	var _f5 = func():
		return false
	var _f6 = func():
		return false
	var _f7 = func():
		return false
	J.mc_push(L_GameFaithStory.STORY, {"act": 4.0, "id": "phyl_bound", "t": "The vessel", "when": _f5, "m": "You did not feel your soul leave. You felt it arrive, somewhere small and cold, and settle the way a dog settles at the foot of a bed. The Ledger turned one page on its own. Oswin's hand shook when he did this, the margins say. Yours does not, and that is the thing you notice."}, {"act": 4.0, "id": "phyl_named", "t": "Named", "when": _f6, "m": "A priest came to the gate in daylight with a scroll and no guard, which is its own kind of courage. He read your name aloud, all of it, the name your mother gave you and the one the Ledger did, and nailed the scroll to the post. \"The Grand Inquisitor knows you now,\" he said. \"That is all I was sent to say.\" The dead let him walk away. You told them to."}, {"act": 4.0, "id": "phyl_mortal", "t": "Mortal again", "when": _f7, "m": "The vessel broke with a sound like a book dropped in an empty church. For a while you could not get warm. Then you could, and your hands were your own again, and you found you were afraid of dying, which you had forgotten how to be. The Ledger said nothing at all. It only waited, as it always has."})
	var _f8 = func(id_1 = null):
		var _f9 = func(x = null):
			return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), id_1)
		J.si(L_GameFaithStory.STORY_BY, id_1, J.mc_find(L_GameFaithStory.STORY, _f9))
	J.mc_forEach(["phyl_bound", "phyl_named", "phyl_mortal"], _f8)
	FM_FORM_AT = 40.0
	FM_FORM_S2 = 65.0
	FM_FORM_S3 = 90.0
	FM_LICH_ELEM = 1.15
	FM_LICH_HEAL = 0.7
	FM_LICH_WARD = 0.8
	FM_LICH_PW = 0.2
	FM_BLOOD_HEAL = 0.15
	FM_BLOOD_FIEND = 2.0
	FM_BLOOD_SUN = 0.9
	FM_BLOOD_KILL = 0.04
	FM_COL_HP = 1.4
	FM_COL_ROW = 0.5
	FM_COL_SIPH = 0.75
	FM_COL_DR = 0.85
	FM_SAINT_DMG = 0.8
	FM_SAINT_ORDERS = 2.0
	FM_SAINT_ARMY = 1.1
	FM_HERALD_MEND = 0.85
	FM_HERALD_PLAGUE = 0.08
	FM_HERALD_AIR = 0.03
	FM_APO_WINTER = 2.0
	FM_APO_FEAST = 1.5
	FM_APO_FEAST_HEAL = 0.5
	FM_APO_QUAKE = 1.5
	FM_APO_HYMN = 1.5
	FM_APO_PANDEMIC = 0.2
	var _f10 = func():
		return topStat("intelligence")
	var _f11 = func():
		return topStat("strength")
	var _f12 = func():
		return topStat("constitution")
	var _f13 = func():
		return topStat("will")
	var _f14 = func():
		var _f15 = func(p = null):
			return ((p is String and p == "rot") if J.t((p is String and p == "rot")) else J.le(pathDepth(p), pathDepth("rot")))
		var _t16 = J.gt(pathDepth("rot"), 0.0)
		return (J.mc_every(J.call_static("Object", "keys", [L_GameProgression.PATHS]), _f15) if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else _t16)
	FORMS = {"lich": {"name": "Lich", "need": "Intelligence your highest stat", "ok": _f10, "gain": "Soul Siphon becomes Soul Rend and hits a second foe; +1 Soul to hold; your frost and shadow damage +15%", "cost": "Healing you receive -30%; Bone Ward -20%", "s2": ["Phylactery Ward", "The first blow each room that would destroy a minion leaves it at 1 HP and costs you 20% of your max mana"], "apo": ["Winter of the Book", "Every foe takes 200% of your Siphon as frost and is frozen for a turn"]}, "blood": {"name": "Blood Lord", "need": "Strength your highest stat", "ok": _f11, "gain": "Strike heals you for 15% of its damage; your Bloodfiend minions drink twice as deep", "cost": "In sunlight (the first room of each day) you deal 10% less damage", "s2": ["Red Tithe", "Each foe that falls heals you for 4% of your max HP"], "apo": ["Red Feast", "Every foe takes 150% of your Strike, and you heal for half of it"]}, "colossus": {"name": "Bone Colossus", "need": "Constitution your highest stat", "ok": _f12, "gain": "You stand in the front row with 40% more max HP; Strike hits every foe in its target's row (50% to the others)", "cost": "Foes reach you first (no shelter in the back row); Soul Siphon -25%", "s2": ["Ossuary Mass", "You take 15% less damage"], "apo": ["Earthshaker", "Every foe takes 150% of your Strike and is stunned for a turn"]}, "saint": {"name": "Choir Saint", "need": "Will your highest stat", "ok": _f13, "gain": "Every evolution mark on your minions counts one step higher; each order may be given twice a room (two extra orders in all)", "cost": "Your own damage -20%", "s2": ["Choir of Many", "Your minions deal 10% more damage"], "apo": ["Hymn of All", "Your whole army is healed and fallen minions stand again; they deal 50% more damage for 3 turns"]}, "herald": {"name": "Plague Herald", "need": "The Rot path your deepest", "ok": _f14, "gain": "A foe that falls passes its poison and blight to another; Corpse Explosion leaves plague on every foe", "cost": "Your menders heal 15% less", "s2": ["Rotting Air", "Every room's foes start poisoned (3% of their max HP a turn for 3 turns)"], "apo": ["Pandemic", "Every foe is poisoned and blighted for 20% of its max HP over three turns"]}}
	FORM_IDS = J.call_static("Object", "keys", [FORMS])
	var _f17 = func():
		return J.ge(L_GamePlayer.T_("form_lich"), 1.0)
	var _f18 = func():
		return J.ge(L_GamePlayer.T_("form_blood"), 1.0)
	var _f19 = func():
		return J.ge(L_GamePlayer.T_("form_colossus"), 1.0)
	var _f20 = func():
		return J.ge(L_GamePlayer.T_("form_saint"), 1.0)
	var _f21 = func():
		return J.ge(L_GamePlayer.T_("form_herald"), 1.0)
	var _f22 = func():
		return J.ge(L_GamePlayer.T_("apo"), 1.0)
	var _f23 = func(_p0 = null):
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
	J.mc_forEach([["fm_lich", "The Lich", "Take the form of the Lich.", _f17, {"siph": 4.0}, 4.0], ["fm_blood", "The Blood Lord", "Take the form of the Blood Lord.", _f18, {"atk": 4.0}, 4.0], ["fm_colossus", "The Bone Colossus", "Take the form of the Bone Colossus.", _f19, {"hpp": 4.0}, 4.0], ["fm_saint", "The Choir Saint", "Take the form of the Choir Saint.", _f20, {"mpow": 4.0}, 4.0], ["fm_herald", "The Plague Herald", "Take the form of the Plague Herald.", _f21, {"dmgp": 3.0}, 4.0], ["fm_apo", "Apotheosis", "Use a form's apotheosis.", _f22, {"dmgp": 4.0}, 5.0]], _f23)
	var _f24 = func():
		return false
	var _f25 = func():
		return false
	var _f26 = func():
		return false
	var _f27 = func():
		return false
	var _f28 = func():
		return false
	J.mc_push(L_GameFaithStory.STORY, {"act": 4.0, "id": "form_lich", "t": "The cold hand", "when": _f24, "m": "The warmth went out of your fingers first, and then out of the rest of you, and you did not miss it. Ink dries faster on your skin now. When you siphon, the soul comes to you the way water comes to a drain, and something in your chest that used to beat only listens."}, {"act": 4.0, "id": "form_blood", "t": "The red thirst", "when": _f25, "m": "You found you could hear hearts across a room, and then across a field. The dawn hurts now, a little, the way a bright window hurts after a long night. Your dead keep a step behind you when you have not fed, and close in when you have."}, {"act": 4.0, "id": "form_colossus", "t": "Bone upon bone", "when": _f26, "m": "The bones of the dead you raised did not all go back into the ground. Some came to you instead, and settled over your own like plates of a wall. You stand at the front now. You are the wall. The dead behind you have learned to like it there."}, {"act": 4.0, "id": "form_saint", "t": "The choir sings back", "when": _f27, "m": "You began to hear them at night: every name in the book, singing one note each. When you speak to your dead now they answer in harmony. The Ledger calls you its cantor in the margins. Your own hands have grown weak on the blade, and you do not mind."}, {"act": 4.0, "id": "form_herald", "t": "The bearer of the sickness", "when": _f28, "m": "The flies found you before you understood what you had become. Where you walk the grass yellows and the wells go sweet and wrong. Your menders work slower, coughing. The living run from your shadow now, and the Ledger fills faster than it ever has."})
	var _f29 = func(k_2 = null):
		var _f30 = func(x_1 = null):
			return J.eq((x_1.get("id") if x_1 is Dictionary else J.g(x_1, "id")), ("form_" + J.s(k_2)))
		J.si(L_GameFaithStory.STORY_BY, ("form_" + J.s(k_2)), J.mc_find(L_GameFaithStory.STORY, _f30))
	J.mc_forEach(FORM_IDS, _f29)
	FORM_TINT = {"lich": 11060479.0, "blood": 16751246.0, "colossus": 15392708.0, "saint": 16769696.0, "herald": 12574860.0}

static func corr():
	return (J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr") if ((((PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) and J.is_finite_(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr"))) else 0.0)

static func corrI():
	return J.m_floor(corr())

static func corrBand():
	var c = corr()
	var b = (CORR_BANDS[0] if CORR_BANDS is Array and CORR_BANDS.size() > 0 else J.gi(CORR_BANDS, 0.0))
	for x in J.iter(CORR_BANDS):
		if J.ge(c, (x.get("min") if x is Dictionary else J.g(x, "min"))):
			b = x
			pass
		pass
	return b

static func phylOn():
	return ((not not (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) and J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl")))) if (PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) else PHYL_ON)

static func corrFloor():
	return (PHYL_FLOOR if J.t(phylOn()) else 0.0)

static func corrSeen():
	return J.ge(corr(), CORR_SEEN)

static func phylNamed():
	return ((not not (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) and J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "named")))) if (PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) else PHYL_ON)

static func corrAdd(n = null, why = null):
	n = L_GameResearch.rsCorr(n)
	if J.gt(n, 0.0):
		n = (J.n(n) * J.n(L_GameWx.wxK("phyl", "gain", 1.0)))
		pass
	if (((not (PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) or not (n is Array or n is Dictionary or (n and n == n))) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) or not J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))):
		return 0.0
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var c0 = corr()
	var b0 = corrBand()
	if P_ is Dictionary: P_["corr"] = J.div(J.m_round((J.n(L_GameData.clamp_(J.add(c0, n), corrFloor(), 100.0)) * 10.0)), 10.0)
	else: J.sk(P_, "corr", J.div(J.m_round((J.n(L_GameData.clamp_(J.add(c0, n), corrFloor(), 100.0)) * 10.0)), 10.0))
	var b = corrBand()
	if (not J.eq(b, b0)):
		var up = (J.mc_indexOf(CORR_BANDS, b) > J.mc_indexOf(CORR_BANDS, b0))
		L_GamePlayer.notify(((((("Corruption " + J.s(corrI())) + ": ") + J.s((b.get("name") if b is Dictionary else J.g(b, "name")))) + (((" (" + J.s(why)) + ")") if (why is Array or why is Dictionary or (why and why == why)) else "")) + "."), ("bad" if (up is Array or up is Dictionary or (up and up == up)) else "ok"))
		if (up is Array or up is Dictionary or (up and up == up)):
			L_GamePlayer.tally(("corrBand_" + J.s(J.mc_indexOf(CORR_BANDS, b))))
			pass
		pass
	if (J.ge((P_.get("corr") if P_ is Dictionary else J.g(P_, "corr")), CORR_NAMED) and not J.t((P_.get("named") if P_ is Dictionary else J.g(P_, "named")))):
		if P_ is Dictionary: P_["named"] = 1.0
		else: J.sk(P_, "named", 1.0)
		L_GamePlayer.tally("named")
		L_GamePlayer.notify("The Grand Inquisitor has written your name on the Church's rolls. Its sieges will come for you by name.", "bad")
		L_GameFaithStory.unlockStory("phyl_named")
		pass
	if J.gt(n, 0.0):
		if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
		else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
		J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "corrTop", J.m_max_v([(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "corrTop") if J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "corrTop")) else 0.0), (P_.get("corr") if P_ is Dictionary else J.g(P_, "corr"))]))
		pass
	if (J.gt(n, 0.0) and J.t((P_.get("form") if P_ is Dictionary else J.g(P_, "form")))):
		formStage()
		pass
	return (J.n((P_.get("corr") if P_ is Dictionary else J.g(P_, "corr"))) - J.n(c0))

static func corrRaised(c = null):
	if not (PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)):
		return null
		pass
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "rday", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	if ((c is Array or c is Dictionary or (c and c == c)) and J.t((c.get("boss") if c is Dictionary else J.g(c, "boss")))):
		corrAdd(CORR_BOSS, "a boss raised")
		pass
	else:
		if (((c is Array or c is Dictionary or (c and c == c)) and J.t((c.get("elite") if c is Dictionary else J.g(c, "elite")))) and (L_GameData.PACE_ON is Array or L_GameData.PACE_ON is Dictionary or (L_GameData.PACE_ON and L_GameData.PACE_ON == L_GameData.PACE_ON))):
			corrAdd(CORR_ELITE, "an elite raised")
			pass

static func corrDark():
	if not (PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)):
		return 0.0
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (not J.t((P_.get("cdk") if P_ is Dictionary else J.g(P_, "cdk"))) or (not J.eq(J.g((P_.get("cdk") if P_ is Dictionary else J.g(P_, "cdk")), "d"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		if P_ is Dictionary: P_["cdk"] = {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "n": 0.0}
		else: J.sk(P_, "cdk", {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "n": 0.0})
		pass
	if J.ge(J.g((P_.get("cdk") if P_ is Dictionary else J.g(P_, "cdk")), "n"), (J.n(CORR_DARK_DAY) - 1.0e-9)):
		return 0.0
		pass
	var n = J.m_min_v([CORR_DARK, (J.n(CORR_DARK_DAY) - J.n(J.g((P_.get("cdk") if P_ is Dictionary else J.g(P_, "cdk")), "n")))])
	J.sk((P_.get("cdk") if P_ is Dictionary else J.g(P_, "cdk")), "n", J.div(J.m_round((J.n(J.add(J.g((P_.get("cdk") if P_ is Dictionary else J.g(P_, "cdk")), "n"), n)) * 10.0)), 10.0))
	return corrAdd(n)

static func corrSkill(id = null):
	if ((id is String and id == "blast") or (id is String and id == "reap")):
		corrDark()
		pass

static func corrExec():
	return corrDark()

static func corrAltar(why = null):
	return corrAdd(CORR_ALTAR, why)

static func corrEternal():
	return corrAdd(CORR_ETERNAL, "an Eternal")

static func corrRaid():
	return corrAdd(CORR_RAID, "a village raided")

static func corrBury(n = null):
	return corrAdd(((-J.n(CORR_BURY)) * J.m_max_v([1.0, J.bor(n, 0.0)])), "the dead buried")

static func corrMem():
	return corrAdd((-J.n(CORR_MEM)), "the Memorial honoured")

static func corrDawn():
	if not (PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)):
		return null
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var was = (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0)
	if J.t((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl"))):
		J.sk((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "cr", 0.0)
		pass
	if ((not J.eq((P_.get("rday") if P_ is Dictionary else J.g(P_, "rday")), was)) if J.is_finite_((P_.get("rday") if P_ is Dictionary else J.g(P_, "rday"))) else J.ge(was, 1.0)):
		corrAdd(((-J.n(J.add(CORR_CLEAN, L_GameWx.wxK("phyl", "clean", 0.0)))) * J.n(L_GameWx.wxK("phyl", "cleanK", 1.0))), "a day without raising")
		pass
	if (J.t(L_GameDread.dreadOn()) and J.eq(J.g(L_GameDread.dreadBand(), "id"), "terror")):
		corrAdd(CORR_TERROR, "the Terror")
		pass
	if ((J.eq(L_GamePantheon.faithOf(), "hon") or J.eq(L_GamePantheon.faithOf(), "choir")) and J.ge(L_GamePantheon.faithRank(), L_GamePantheon.DEV_RANKS)):
		corrAdd((-J.n(CORR_GOD)), J.g(J.gi(L_GamePantheon.FAITH, L_GamePantheon.faithOf()), "short"))
		pass
	if ((J.t(corrSeen()) and (L_GameVillages.VIL_ON is Array or L_GameVillages.VIL_ON is Dictionary or (L_GameVillages.VIL_ON and L_GameVillages.VIL_ON == L_GameVillages.VIL_ON))) and J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))):
		L_GameVillages.standAll((-1.0), "they fear a corrupted keeper")
		pass
	if (J.t((P_.get("hunP") if P_ is Dictionary else J.g(P_, "hunP"))) and (not J.eq((P_.get("hunP") if P_ is Dictionary else J.g(P_, "hunP")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		J.del(P_, "hunP")
		pass
	if (J.ge(corr(), CORR_HUNGER) and J.lt(J.m_random(), CORR_HUNGER_P)):
		if P_ is Dictionary: P_["hunP"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		else: J.sk(P_, "hunP", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		L_GamePlayer.tally("hungers")
		L_GamePlayer.notify("The Ledger hungers. It asks for one of your Reserve, and promises strength for today.", "bad")
		pass

static func phylCan():
	var _t1 = ((not J.t(phylOn())) if (PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) else PHYL_ON)
	var _t2 = (J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), PHYL_LV) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.ge(corr(), PHYL_AT) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func phylBind(v = null):
	if ((not J.t(phylCan()) or not J.t(J.gi(VESSELS, v))) or J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		return false
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if P_ is Dictionary: P_["phyl"] = {"v": v, "cr": 0.0}
	else: J.sk(P_, "phyl", {"v": v, "cr": 0.0})
	L_GamePlayer.tally("bound")
	if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
	else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
	J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "bound", 1.0)
	L_GameFaithStory.unlockStory("phyl_bound")
	J.fcall(L_Scenes.sfx, ["raise"])
	L_GamePlayer.moment("Your soul is bound", "gold")
	L_GamePlayer.notify((((("You bind your soul into " + J.mc_replace(J.mc_replace(J.g(J.gi(VESSELS, v), "name"), _RE0, "the "), _RE1, "a ")) + ". Death's Door holds a killing blow once a day; your corruption will never fall under ") + J.s(PHYL_FLOOR)) + "."), "ok")
	return true

static func phylDoor():
	if not J.t(phylOn()):
		return false
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if J.t(J.g((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "cr")):
		return false
		pass
	J.sk((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "cr", 1.0)
	if P_ is Dictionary: P_["hp"] = 1.0
	else: J.sk(P_, "hp", 1.0)
	L_GamePlayer.tally("door")
	J.fcall(L_GameRuns.log_, ["The phylactery cracks. Death's Door holds: you stand at 1 HP.", "story"])
	L_GamePlayer.moment("Death's Door", "gold")
	J.fcall(L_Scenes.sfx, ["carve"])
	return true

static func phylShatterReady():
	var _t1 = phylOn()
	var _t2 = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (J.ge(L_GamePhasesTown.bl("temple"), 1.0) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func phylShatter():
	if (not J.t(phylShatterReady()) or J.lt(J.g(L_GameData.S, "gold"), PHYL_SHATTER)):
		return false
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _o1 = L_GameData.S
	var _t2 = (J.n(J.g(_o1, "gold")) - J.n(PHYL_SHATTER))
	J.sk_acc(_o1, "gold", _t2)
	J.del(P_, "phyl")
	J.del(P_, "form")
	J.del(P_, "named")
	J.del(P_, "hunP")
	if P_ is Dictionary: P_["corr"] = 0.0
	else: J.sk(P_, "corr", 0.0)
	L_GamePlayer.tally("shattered")
	if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
	else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
	J.sk((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "mortal", 1.0)
	J.fcall(L_Scenes.sfx, ["carve"])
	L_GamePlayer.notify("The Temple's priests break the vessel on the altar stone. Your soul comes home to your body, and your corruption is gone.", "ok")
	L_GameFaithStory.unlockStory("phyl_mortal")
	return true

static func phylWave(list = null, r = null):
	if (not (PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) or not (r is Array or r is Dictionary or (r and r == r))):
		return null
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if J.t(corrSeen()):
		var _f1 = func(e = null):
			return (J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "striker") if J.t((not J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))))) else (not J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))))
		var _f2 = func(e_1 = null):
			return (not J.t((e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss"))))
		var _t3 = J.mc_find(list, _f1)
		var t = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else J.mc_find(list, _f2))
		if (t is Array or t is Dictionary or (t and t == t)):
			var _o6 = L_GameData.S
			var _t7 = J.n((_o6.get("uid") if _o6 is Dictionary else J.g(_o6, "uid")))
			if _o6 is Dictionary: _o6["uid"] = _t7 + 1.0
			else: J.sk(_o6, "uid", _t7 + 1.0)
			J.mc_push(list, J.call_static("Object", "assign", [{}, t, {"id": ("e" + J.s((_t7 + 1.0))), "elite": false, "st": null, "dots": null}]))
			L_GamePlayer.tally("corrFoes")
			if J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0):
				J.fcall(L_GameRuns.log_, ["The living have heard what you are becoming. More of them came.", "bad"])
				pass
			pass
		pass
	if J.t((P_.get("named") if P_ is Dictionary else J.g(P_, "named"))):
		var _f8 = func(e_2 = null):
			return (e_2.get("boss") if e_2 is Dictionary else J.g(e_2, "boss"))
		var _f9 = func(e_3 = null):
			var _t10 = J.m_round((J.n((e_3.get("maxHp") if e_3 is Dictionary else J.g(e_3, "maxHp"))) * J.n(NAMED_BOSS)))
			if e_3 is Dictionary: e_3["hp"] = _t10
			else: J.sk(e_3, "hp", _t10)
			if e_3 is Dictionary: e_3["maxHp"] = _t10
			else: J.sk(e_3, "maxHp", _t10)
			if e_3 is Dictionary: e_3["atk"] = J.m_round((J.n((e_3.get("atk") if e_3 is Dictionary else J.g(e_3, "atk"))) * J.n(NAMED_BOSS)))
			else: J.sk(e_3, "atk", J.m_round((J.n((e_3.get("atk") if e_3 is Dictionary else J.g(e_3, "atk"))) * J.n(NAMED_BOSS))))
		J.mc_forEach(J.mc_filter(list, _f8), _f9)
		pass

static func hungerOpen():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	return (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") if J.t((J.eq((P_.get("hunP") if P_ is Dictionary else J.g(P_, "hunP")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) if (PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) else PHYL_ON)) else (J.eq((P_.get("hunP") if P_ is Dictionary else J.g(P_, "hunP")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) if (PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) else PHYL_ON))

static func hungerVictim():
	var _f1 = func(m = null):
		var _t2 = ((not J.t((m.get("thrall") if m is Dictionary else J.g(m, "thrall")))) if J.t((not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk"))))) else (not J.t((m.get("lk") if m is Dictionary else J.g(m, "lk")))))
		return ((not J.t((m.get("cons") if m is Dictionary else J.g(m, "cons")))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _f3 = func(a = null, b = null):
		return (J.n(L_GamePhasesTown.mPower(a)) - J.n(L_GamePhasesTown.mPower(b)))
	var _t4 = J.gi(J.mc_sort(J.mc_filter(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else []), _f1), _f3), 0.0)
	return (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else null)

static func hungerAnswer(feed = null):
	if not J.t(hungerOpen()):
		return null
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var m = null
	if (feed is Array or feed is Dictionary or (feed and feed == feed)):
		var v = hungerVictim()
		if not (v is Array or v is Dictionary or (v and v == v)):
			return null
			pass
		L_GameRuns.returnGear(v)
		var _f1 = func(x = null):
			return (not J.eq((x.get("uid") if x is Dictionary else J.g(x, "uid")), (v.get("uid") if v is Dictionary else J.g(v, "uid"))))
		if L_GameData.S is Dictionary: L_GameData.S["reserve"] = J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f1)
		else: J.sk(L_GameData.S, "reserve", J.mc_filter((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")), _f1))
		L_GameFaithStory.bondsClean()
		if P_ is Dictionary: P_["hun"] = {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "k": "dmg"}
		else: J.sk(P_, "hun", {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "k": "dmg"})
		L_GamePlayer.tally("fedHunger")
		m = (("The Ledger takes " + J.s((v.get("nick") if v is Dictionary else J.g(v, "nick")))) + ". The page where the name was is warm. Your dead strike 5% harder today.")
		pass
	else:
		if P_ is Dictionary: P_["hun"] = {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "k": "hp"}
		else: J.sk(P_, "hun", {"d": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "k": "hp"})
		m = "You close the book on its hunger. It takes its due from you instead: 5% less max HP today."
		pass
	J.del(P_, "hunP")
	if J.gt((P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax()):
		if P_ is Dictionary: P_["hp"] = L_GamePlayer.pMax()
		else: J.sk(P_, "hp", L_GamePlayer.pMax())
		pass
	return m

static func hungerDmgK():
	return (J.add(1.0, HUNGER_DMG) if ((((((PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) and J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hun"))) and J.eq(J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hun"), "d"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) and J.eq(J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hun"), "k"), "dmg")) else 1.0)

static func hungerHpK():
	return ((1.0 - J.n(HUNGER_HP)) if ((((((PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) and J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hun"))) and J.eq(J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hun"), "d"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) and J.eq(J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hun"), "k"), "hp")) else 1.0)

static func hungerLeave():
	if J.eq(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "hunP"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))):
		hungerAnswer(false)
		pass

static func phylEcho(e = null):
	if ((not J.t(phylNamed()) or J.t((e.get("selfE") if e is Dictionary else J.g(e, "selfE")))) or (J.length_(L_GameRuns.liveFoes()) >= 6.0)):
		return null
		pass
	if e is Dictionary: e["selfE"] = 1.0
	else: J.sk(e, "selfE", 1.0)
	var a = L_GameAbbey.makeEcho(e, {"nick": "the Gravewalker", "role": "striker", "st": 3.0, "tr": ["vicious"], "kind": "Necromancer", "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))})
	L_GameData.foeScale([a], L_GameGateRules.foeAtkMul(L_GameData.ABBEY))
	L_GameGateRules.heatScale([a])
	L_GameGateRules.foeRise([a])
	J.mc_push(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies"), a)
	J.fcall(L_GameRuns.log_, [(J.s((e.get("name") if e is Dictionary else J.g(e, "name"))) + " turns to the last written page and reads your own name. Your echo stands up across from you."), "bad"])

static func phylNgp(old = null):
	if (not (old is Array or old is Dictionary or (old and old == old)) or not J.t((old.get("phyl") if old is Dictionary else J.g(old, "phyl")))):
		return null
		pass
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl", {"v": J.g((old.get("phyl") if old is Dictionary else J.g(old, "phyl")), "v"), "cr": 0.0})
	J.sk((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "corr", PHYL_FLOOR)

static func phylFix(P_ = null):
	if ((P_.get("corr") if P_ is Dictionary else J.g(P_, "corr")) != null):
		if P_ is Dictionary: P_["corr"] = L_GameData.clamp_((J.n((P_.get("corr") if P_ is Dictionary else J.g(P_, "corr"))) if J.is_finite_((P_.get("corr") if P_ is Dictionary else J.g(P_, "corr"))) else 0.0), 0.0, 100.0)
		else: J.sk(P_, "corr", L_GameData.clamp_((J.n((P_.get("corr") if P_ is Dictionary else J.g(P_, "corr"))) if J.is_finite_((P_.get("corr") if P_ is Dictionary else J.g(P_, "corr"))) else 0.0), 0.0, 100.0))
		pass
	if ((J.t((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl"))) and J.eq(J.typeof_((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl"))), "object")) and J.t(J.gi(VESSELS, J.g((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "v")))):
		if P_ is Dictionary: P_["phyl"] = {"v": J.g((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "v"), "cr": (1.0 if J.t(J.g((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "cr")) else 0.0)}
		else: J.sk(P_, "phyl", {"v": J.g((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "v"), "cr": (1.0 if J.t(J.g((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "cr")) else 0.0)})
		pass
	else:
		J.del(P_, "phyl")
		pass
	if J.t((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl"))):
		if P_ is Dictionary: P_["corr"] = J.m_max_v([(P_.get("corr") if P_ is Dictionary else J.g(P_, "corr")), PHYL_FLOOR])
		else: J.sk(P_, "corr", J.m_max_v([(P_.get("corr") if P_ is Dictionary else J.g(P_, "corr")), PHYL_FLOOR]))
		pass
	if (((P_.get("rday") if P_ is Dictionary else J.g(P_, "rday")) != null) and not J.is_finite_((P_.get("rday") if P_ is Dictionary else J.g(P_, "rday")))):
		J.del(P_, "rday")
		pass
	if P_ is Dictionary: P_["named"] = (1.0 if J.t((P_.get("named") if P_ is Dictionary else J.g(P_, "named"))) else 0.0)
	else: J.sk(P_, "named", (1.0 if J.t((P_.get("named") if P_ is Dictionary else J.g(P_, "named"))) else 0.0))
	if not J.t((P_.get("named") if P_ is Dictionary else J.g(P_, "named"))):
		J.del(P_, "named")
		pass
	if not J.gt((P_.get("hunP") if P_ is Dictionary else J.g(P_, "hunP")), 0.0):
		J.del(P_, "hunP")
		pass
	if not (((J.t((P_.get("form") if P_ is Dictionary else J.g(P_, "form"))) and J.eq(J.typeof_((P_.get("form") if P_ is Dictionary else J.g(P_, "form"))), "object")) and J.t(J.gi(FORMS, J.g((P_.get("form") if P_ is Dictionary else J.g(P_, "form")), "k")))) and J.t((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")))):
		J.del(P_, "form")
		pass
	else:
		if P_ is Dictionary: P_["form"] = {"k": J.g((P_.get("form") if P_ is Dictionary else J.g(P_, "form")), "k"), "st": L_GameData.clamp_(J.m_floor((J.n(J.g((P_.get("form") if P_ is Dictionary else J.g(P_, "form")), "st")) if J.t(J.n(J.g((P_.get("form") if P_ is Dictionary else J.g(P_, "form")), "st"))) else 1.0)), 1.0, 3.0)}
		else: J.sk(P_, "form", {"k": J.g((P_.get("form") if P_ is Dictionary else J.g(P_, "form")), "k"), "st": L_GameData.clamp_(J.m_floor((J.n(J.g((P_.get("form") if P_ is Dictionary else J.g(P_, "form")), "st")) if J.t(J.n(J.g((P_.get("form") if P_ is Dictionary else J.g(P_, "form")), "st"))) else 1.0)), 1.0, 3.0)})
		pass
	if (((P_.get("sunD") if P_ is Dictionary else J.g(P_, "sunD")) != null) and not J.is_finite_((P_.get("sunD") if P_ is Dictionary else J.g(P_, "sunD")))):
		J.del(P_, "sunD")
		pass
	if not (((J.t((P_.get("cdk") if P_ is Dictionary else J.g(P_, "cdk"))) and J.eq(J.typeof_((P_.get("cdk") if P_ is Dictionary else J.g(P_, "cdk"))), "object")) and J.is_finite_(J.g((P_.get("cdk") if P_ is Dictionary else J.g(P_, "cdk")), "d"))) and J.is_finite_(J.g((P_.get("cdk") if P_ is Dictionary else J.g(P_, "cdk")), "n"))):
		J.del(P_, "cdk")
		pass
	if not (((J.t((P_.get("hun") if P_ is Dictionary else J.g(P_, "hun"))) and J.eq(J.typeof_((P_.get("hun") if P_ is Dictionary else J.g(P_, "hun"))), "object")) and J.is_finite_(J.g((P_.get("hun") if P_ is Dictionary else J.g(P_, "hun")), "d"))) and (J.eq(J.g((P_.get("hun") if P_ is Dictionary else J.g(P_, "hun")), "k"), "dmg") or J.eq(J.g((P_.get("hun") if P_ is Dictionary else J.g(P_, "hun")), "k"), "hp"))):
		J.del(P_, "hun")
		pass

static func pathDepth(p = null):
	var _f1 = func(a = null, id = null):
		return J.add(a, L_GameData.sk(id))
	return (J.mc_reduce(J.g(J.gi(L_GameProgression.PATHS, p), "skills"), _f1, 0.0) if J.t(J.gi(L_GameProgression.PATHS, p)) else 0.0)

static func topStat(k = null):
	var v = L_GameData.A(k)
	var _f1 = func(o = null):
		return (J.eq(o, k) if J.t(J.eq(o, k)) else J.le(L_GameData.A(o), v))
	return J.mc_every(["strength", "constitution", "intelligence", "will"], _f1)

static func formOf():
	return (J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "form"), "k") if ((((((PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.t((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")))) and J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "form"))) and J.t(J.gi(FORMS, J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "form"), "k")))) and J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "phyl"))) else null)

static func formIs(k = null):
	return J.eq(formOf(), k)

static func formSt():
	return (J.bor(J.g(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "form"), "st"), 0.0) if J.t(formOf()) else 0.0)

static func formCan(k = null):
	var _t1 = (phylOn() if (PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) else PHYL_ON)
	var _t2 = ((not J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "form"))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = (J.ge(corr(), FM_FORM_AT) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = ((not not J.t(J.gi(FORMS, k))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t5 = (J.mcall(J.gi(FORMS, k), "ok", []) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	return ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)

static func takeForm(k = null):
	if not J.t(formCan(k)):
		return false
		pass
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if P_ is Dictionary: P_["form"] = {"k": k, "st": 1.0}
	else: J.sk(P_, "form", {"k": k, "st": 1.0})
	formStage()
	L_GamePlayer.tally(("form_" + J.s(k)))
	if L_GameData.S is Dictionary: L_GameData.S["ti"] = ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {})
	else: J.sk(L_GameData.S, "ti", ((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")) if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else {}))
	L_GamePlayer.syncArmy()
	J.fcall(L_Scenes.sfx, ["raise"])
	L_GamePlayer.moment(J.g(J.gi(FORMS, k), "name"), "gold")
	L_GamePlayer.notify((("The Ledger rewrites you. You take the form of the " + J.s(J.g(J.gi(FORMS, k), "name"))) + "."), "story")
	L_GameFaithStory.unlockStory(("form_" + J.s(k)))
	return true

static func formStage():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var f = (P_.get("form") if P_ is Dictionary else J.g(P_, "form"))
	if (not (f is Array or f is Dictionary or (f and f == f)) or not J.t(J.gi(FORMS, (f.get("k") if f is Dictionary else J.g(f, "k"))))):
		return null
		pass
	var c = corr()
	var st = (3.0 if J.ge(c, FM_FORM_S3) else (2.0 if J.ge(c, FM_FORM_S2) else 1.0))
	if J.gt(st, J.bor((f.get("st") if f is Dictionary else J.g(f, "st")), 0.0)):
		var F = J.gi(FORMS, (f.get("k") if f is Dictionary else J.g(f, "k")))
		if (J.ge(st, 2.0) and (J.bor((f.get("st") if f is Dictionary else J.g(f, "st")), 0.0) < 2.0)):
			L_GamePlayer.notify((((((("The " + J.s((F.get("name") if F is Dictionary else J.g(F, "name")))) + "'s second stage: ") + J.s(J.gi((F.get("s2") if F is Dictionary else J.g(F, "s2")), 0.0))) + ". ") + J.s(J.gi((F.get("s2") if F is Dictionary else J.g(F, "s2")), 1.0))) + "."), "ok")
			pass
		if J.ge(st, 3.0):
			L_GamePlayer.notify((((("Apotheosis: " + J.s(J.gi((F.get("apo") if F is Dictionary else J.g(F, "apo")), 0.0))) + ". ") + J.s(J.gi((F.get("apo") if F is Dictionary else J.g(F, "apo")), 1.0))) + ", once a run."), "ok")
			pass
		if f is Dictionary: f["st"] = st
		else: J.sk(f, "st", st)
		L_GamePlayer.syncArmy()
		pass

static func formDmgK(ty = null):
	if (not J.t(formOf()) or (not J.eq(L_GameRuns.HITTER, (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))))):
		return 1.0
		pass
	var k = 1.0
	if (J.t(formIs("lich")) and ((ty is String and ty == "frost") or (ty is String and ty == "shad"))):
		k = (J.n(k) * J.n(FM_LICH_ELEM))
		pass
	if J.t(formIs("saint")):
		k = (J.n(k) * J.n(FM_SAINT_DMG))
		pass
	if ((J.t(formIs("blood")) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "sun"))):
		k = (J.n(k) * J.n(FM_BLOOD_SUN))
		pass
	return k

static func formHealK():
	return (FM_LICH_HEAL if J.t(formIs("lich")) else 1.0)

static func formWardK():
	return (FM_LICH_WARD if J.t(formIs("lich")) else 1.0)

static func formSouls():
	return (1.0 if J.t(formIs("lich")) else 0.0)

static func formSiphK():
	return (FM_COL_SIPH if J.t(formIs("colossus")) else 1.0)

static func formHpK():
	return (FM_COL_HP if J.t(formIs("colossus")) else 1.0)

static func formFront():
	return formIs("colossus")

static func formFiendK():
	return (FM_BLOOD_FIEND if J.t(formIs("blood")) else 1.0)

static func formMendK():
	return (FM_HERALD_MEND if J.t(formIs("herald")) else 1.0)

static func formArmyK():
	return (FM_SAINT_ARMY if (J.t(formIs("saint")) and J.ge(formSt(), 2.0)) else 1.0)

static func formDr(d = null):
	return (J.m_max_v([1.0, J.m_round((J.n(d) * J.n(FM_COL_DR)))]) if (J.t(formIs("colossus")) and J.ge(formSt(), 2.0)) else d)

static func formMark(n = null):
	return (J.add(n, 1.0) if ((n is Array or n is Dictionary or (n and n == n)) and J.t(formIs("saint"))) else n)

static func formSiphon(t = null, d = null):
	if not J.t(formIs("lich")):
		return null
		pass
	var _f1 = func(x = null):
		return (L_GameKits.reachable(x) if J.t((not J.eq(x, t))) else (not J.eq(x, t)))
	var o = J.mc_find(L_GameRuns.liveFoes(), _f1)
	if not (o is Array or o is Dictionary or (o and o == o)):
		return null
		pass
	L_GameAbbey.SIPHONING = true
	L_GameRuns.hurtFoe(o, d, "shad")
	L_GameAbbey.SIPHONING = false
	J.fcall(L_GameRuns.log_, [(((("Soul Rend tears into " + J.s((o.get("name") if o is Dictionary else J.g(o, "name")))) + " too, for ") + J.s(d)) + "."), "ok"])

static func formStrike(t = null, d = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if J.t(formIs("blood")):
		var h = L_GameRuns.healAlly(P_, J.m_round((J.n(d) * J.n(FM_BLOOD_HEAL))))
		if (h is Array or h is Dictionary or (h and h == h)):
			J.fcall(L_GameRuns.log_, [(("The Blood Lord drinks: +" + J.s(h)) + " HP."), "ok"])
			pass
		pass
	if J.t(formIs("colossus")):
		var row = L_GameGateRules.rowOf(t)
		var n = 0.0
		for o in J.iter(L_GameRuns.liveFoes()):
			if ((not J.eq(o, t)) and J.eq(L_GameGateRules.rowOf(o), row)):
				L_GameRuns.hurtFoe(o, J.m_round((J.n(d) * J.n(FM_COL_ROW))))
				n = J.n(n) + 1.0
				pass
			pass
		if (n is Array or n is Dictionary or (n and n == n)):
			J.fcall(L_GameRuns.log_, [(("The Colossus's blow carries through " + J.s(n)) + " more in that row."), "ok"])
			pass
		pass

static func saintOrder(role = null):
	var _t1 = formIs("saint")
	var _t2 = ((not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((not not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t4 = ((not not J.t(J.gi(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "cmd"), role))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	return (J.lt(J.bor(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "saintN"), 0.0), FM_SAINT_ORDERS) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)

static func formDeath(e = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (J.t(formIs("herald")) and J.t((e.get("dots") if e is Dictionary else J.g(e, "dots")))):
		var _f1 = func(x = null):
			return (not J.eq(x, e))
		var o = J.mc_filter(L_GameRuns.liveFoes(), _f1)
		if J.t((float(o.size()) if o is Array else J.length_(o))):
			var to = (o[0] if o is Array and o.size() > 0 else J.gi(o, 0.0))
			var n = 0.0
			for k in J.iter(["poison", "blight"]):
				if J.t(J.gi((e.get("dots") if e is Dictionary else J.g(e, "dots")), k)):
					L_GameGateRules.addDot(to, k, J.g(J.gi((e.get("dots") if e is Dictionary else J.g(e, "dots")), k), "d"), J.m_max_v([2.0, J.g(J.gi((e.get("dots") if e is Dictionary else J.g(e, "dots")), k), "t")]))
					n = J.n(n) + 1.0
					pass
				pass
			if (n is Array or n is Dictionary or (n and n == n)):
				L_GamePlayer.tally("plagueSpread")
				J.fcall(L_GameRuns.log_, [(((("The plague leaves " + J.s((e.get("name") if e is Dictionary else J.g(e, "name")))) + " for ") + J.s((to.get("name") if to is Dictionary else J.g(to, "name")))) + "."), "ok"])
				pass
			pass
		pass
	if (J.t(formIs("blood")) and J.ge(formSt(), 2.0)):
		L_GameRuns.healAlly(P_, J.m_round((J.n(L_GamePlayer.pMax()) * J.n(FM_BLOOD_KILL))))
		pass

static func formBlast():
	if not J.t(formIs("herald")):
		return null
		pass
	var d = J.m_max_v([1.0, J.m_round((J.n(L_GamePlayer.pSiph()) * J.n(FM_HERALD_PLAGUE)))])
	for o in J.iter(L_GameRuns.liveFoes()):
		L_GameGateRules.addDot(o, "poison", d, 3.0)
		pass
	J.fcall(L_GameRuns.log_, ["The burst leaves plague on every foe.", "ok"])

static func formWard(a = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (((((not J.t(formIs("lich")) or J.lt(formSt(), 2.0)) or not (r is Array or r is Dictionary or (r and r == r))) or J.t((r.get("pwU") if r is Dictionary else J.g(r, "pwU")))) or J.eq((a.get("id") if a is Dictionary else J.g(a, "id")), "p")) or J.t((a.get("thrall") if a is Dictionary else J.g(a, "thrall")))):
		return false
		pass
	var c = J.m_round((J.n(L_GamePlayer.pMana()) * J.n(FM_LICH_PW)))
	if J.lt((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), c):
		return false
		pass
	var _o1 = P_
	var _t2 = (J.n((_o1.get("mana") if _o1 is Dictionary else J.g(_o1, "mana"))) - J.n(c))
	if _o1 is Dictionary: _o1["mana"] = _t2
	else: J.sk(_o1, "mana", _t2)
	if r is Dictionary: r["pwU"] = 1.0
	else: J.sk(r, "pwU", 1.0)
	if a is Dictionary: a["hp"] = 1.0
	else: J.sk(a, "hp", 1.0)
	L_GamePlayer.tally("pward")
	J.fcall(L_GameRuns.log_, [(((("Phylactery Ward: your mana holds " + J.s((a.get("nick") if a is Dictionary else J.g(a, "nick")))) + " at the edge. -") + J.s(c)) + " mana."), "ok"])
	return true

static func formRoom(list = null):
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if (not (r is Array or r is Dictionary or (r and r == r)) or not J.t(formOf())):
		return null
		pass
	if r is Dictionary: r["sun"] = 0.0
	else: J.sk(r, "sun", 0.0)
	if (J.t(formIs("blood")) and (not J.eq((P_.get("sunD") if P_ is Dictionary else J.g(P_, "sunD")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))))):
		if P_ is Dictionary: P_["sunD"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		else: J.sk(P_, "sunD", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		if r is Dictionary: r["sun"] = 1.0
		else: J.sk(r, "sun", 1.0)
		J.fcall(L_GameRuns.log_, ["Sunlight finds you. The Blood Lord is weaker this room.", "bad"])
		pass
	if (J.t(formIs("herald")) and J.ge(formSt(), 2.0)):
		for e in J.iter(list):
			if J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0):
				L_GameGateRules.addDot(e, "poison", J.m_max_v([1.0, J.m_round((J.n((e.get("maxHp") if e is Dictionary else J.g(e, "maxHp"))) * J.n(FM_HERALD_AIR)))]), 3.0)
				pass
			pass
		pass

static func canApo():
	var _t1 = ((not not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))
	var _t2 = (J.ge(formSt(), 3.0) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var _t3 = ((not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "apoU"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return ((J.length_(L_GameRuns.liveFoes()) > 0.0) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)

static func useApo():
	if not J.t(canApo()):
		return false
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var k = formOf()
	var F = J.gi(FORMS, k)
	if r is Dictionary: r["apoU"] = 1.0
	else: J.sk(r, "apoU", 1.0)
	L_GamePlayer.tally("apo")
	L_GamePlayer.moment(J.gi((F.get("apo") if F is Dictionary else J.g(F, "apo")), 0.0), "gold")
	var tot = 0.0
	if (k is String and k == "lich"):
		for o in J.iter(L_GameRuns.liveFoes()):
			var d = J.fcall(L_GameRuns.hit, [(J.n(L_GamePlayer.pSiph()) * J.n(FM_APO_WINTER))])
			L_GameRuns.hurtFoe(o, d, "frost")
			tot = J.add(tot, d)
			if J.gt((o.get("hp") if o is Dictionary else J.g(o, "hp")), 0.0):
				if o is Dictionary: o["stun"] = J.m_max_v([((o.get("stun") if o is Dictionary else J.g(o, "stun")) if J.t((o.get("stun") if o is Dictionary else J.g(o, "stun"))) else 0.0), 1.0])
				else: J.sk(o, "stun", J.m_max_v([((o.get("stun") if o is Dictionary else J.g(o, "stun")) if J.t((o.get("stun") if o is Dictionary else J.g(o, "stun"))) else 0.0), 1.0]))
				pass
			pass
		pass
	else:
		if (k is String and k == "blood"):
			for o_1 in J.iter(L_GameRuns.liveFoes()):
				var d_1 = J.fcall(L_GameRuns.hit, [(J.n(L_GamePlayer.pAtk()) * J.n(FM_APO_FEAST))])
				L_GameRuns.hurtFoe(o_1, d_1)
				tot = J.add(tot, d_1)
				pass
			L_GameRuns.healAlly(P_, J.m_round((J.n(tot) * J.n(FM_APO_FEAST_HEAL))))
			pass
		else:
			if (k is String and k == "colossus"):
				for o_2 in J.iter(L_GameRuns.liveFoes()):
					var d_2 = J.fcall(L_GameRuns.hit, [(J.n(L_GamePlayer.pAtk()) * J.n(FM_APO_QUAKE))])
					L_GameRuns.hurtFoe(o_2, d_2)
					tot = J.add(tot, d_2)
					if J.gt((o_2.get("hp") if o_2 is Dictionary else J.g(o_2, "hp")), 0.0):
						if o_2 is Dictionary: o_2["stun"] = J.m_max_v([((o_2.get("stun") if o_2 is Dictionary else J.g(o_2, "stun")) if J.t((o_2.get("stun") if o_2 is Dictionary else J.g(o_2, "stun"))) else 0.0), 1.0])
						else: J.sk(o_2, "stun", J.m_max_v([((o_2.get("stun") if o_2 is Dictionary else J.g(o_2, "stun")) if J.t((o_2.get("stun") if o_2 is Dictionary else J.g(o_2, "stun"))) else 0.0), 1.0]))
						pass
					pass
				pass
			else:
				if (k is String and k == "saint"):
					for m in J.iter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))):
						if J.le((m.get("hp") if m is Dictionary else J.g(m, "hp")), 0.0):
							if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
							else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
							pass
						else:
							L_GameRuns.healAlly(m, (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
							pass
						pass
					if r is Dictionary: r["frenzy"] = J.m_max_v([((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")) if J.t((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy"))) else 0.0), 3.0])
					else: J.sk(r, "frenzy", J.m_max_v([((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy")) if J.t((r.get("frenzy") if r is Dictionary else J.g(r, "frenzy"))) else 0.0), 3.0]))
					if r is Dictionary: r["frenzyMul"] = J.m_max_v([((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul")) if J.t((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul"))) else 1.0), FM_APO_HYMN])
					else: J.sk(r, "frenzyMul", J.m_max_v([((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul")) if J.t((r.get("frenzyMul") if r is Dictionary else J.g(r, "frenzyMul"))) else 1.0), FM_APO_HYMN]))
					pass
				else:
					if (k is String and k == "herald"):
						for o_3 in J.iter(L_GameRuns.liveFoes()):
							var d_3 = J.m_max_v([1.0, J.m_round(J.div((J.n((o_3.get("maxHp") if o_3 is Dictionary else J.g(o_3, "maxHp"))) * J.n(FM_APO_PANDEMIC)), 3.0))])
							L_GameGateRules.addDot(o_3, "poison", d_3, 3.0)
							L_GameGateRules.addDot(o_3, "blight", d_3, 3.0)
							pass
						pass
	J.fcall(L_GameRuns.log_, [(J.s(J.gi((F.get("apo") if F is Dictionary else J.g(F, "apo")), 0.0)) + (((": " + J.s(tot)) + " damage in all.") if (tot is Array or tot is Dictionary or (tot and tot == tot)) else ".")), "ok"])
	L_Fx.fxe("ult", P_)
	return true

static func phylEnding(k = null):
	if (not (PHYL_ON is Array or PHYL_ON is Dictionary or (PHYL_ON and PHYL_ON == PHYL_ON)) or (not (k is String and k == "closed"))):
		return ""
		pass
	var c = corr()
	if J.lt(c, PHYL_AT):
		return "The Clean Hand: you close the book with less of it in you than most who ever held it, and the last line you write is steady."
		pass
	if J.gt(c, CORR_HUNGER):
		return "The Ledger's Own: the name you write on the last page is the one it gave you, not the one you were born with. The book closes around you like a hand."
		pass
	return ""

static func formTint():
	var _t1 = J.gi(FORM_TINT, formOf())
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 16777215.0)

static var _RE0 = J.re("^The ", "")
static var _RE1 = J.re("^A ", "")
