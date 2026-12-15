# Translated from src/game-villages.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_GameVillages
extends RefCounted

static var VIL_ST0 = null
static var VIL_SHUT = null
static var VIL_ALLY = null
static var VIL_FRIEND = null
static var VIL_TRADE = null
static var VIL_TRIB = null
static var VIL_TRIB_ST = null
static var VIL_FAV = null
static var VIL_SIEGE_WON = null
static var VIL_SIEGE_LOST = null
static var VIL_GRAVE = null
static var VIL_BAND = null
static var VIL_PILGRIM = null
static var VIL_TAKE = null
static var VIL_DESECRATE = null
static var VIL_PRICE = null
static var VIL_SALT = null
static var VIL_SALT_MAX = null
static var VIL_POT = null
static var VIL_ORE = null
static var VIL_CHARM = null
static var VIL_RELIC = null
static var VIL_INCENSE = null
static var VIL_INCENSE_DREAD = null
static var VIL_BLESS = null
static var VIL_BLESS_DAYS = null
static var VIL_FAV_GOLD = null
static var VIL_RAID_ST = null
static var VIL_RAID_ALL = null
static var VIL_RAID_DREAD = null
static var VIL_RAID_POP = null
static var VIL_RAID_N = null
static var VIL_RAID_GOLD = null
static var VIL_RAID_SOONER = null
static var VIL_RAID_TIER = null
static var VIL_MOB = null
static var VIL_KNIGHT_AT = null
static var VIL_ALLY_ORE = null
static var VIL_EMB = null
static var VIL_GY_BIG = null
static var VIL_PEOPLE = null
static var KNIGHT = null
static var KNIGHT_NICK = null
static var VIL_ON = null
static var VILLAGES = null
static var VIL_IDS = null
static var VIL_BANDS = null
static var FAVOR_TEXT = null
static var FAVOR_NAME = null
static var GOOD_TEXT = null

static func _top():
	VIL_ST0 = (-20.0)
	VIL_SHUT = (-60.0)
	VIL_ALLY = 60.0
	VIL_FRIEND = 20.0
	VIL_TRADE = 1.0
	VIL_TRIB = 25.0
	VIL_TRIB_ST = 5.0
	VIL_FAV = 10.0
	VIL_SIEGE_WON = 3.0
	VIL_SIEGE_LOST = 5.0
	VIL_GRAVE = 3.0
	VIL_BAND = 1.0
	VIL_PILGRIM = 3.0
	VIL_TAKE = 5.0
	VIL_DESECRATE = 5.0
	VIL_PRICE = 400.0
	VIL_SALT = 6.0
	VIL_SALT_MAX = 6.0
	VIL_POT = 0.7
	VIL_ORE = 20.0
	VIL_CHARM = 60.0
	VIL_RELIC = 15.0
	VIL_INCENSE = 10.0
	VIL_INCENSE_DREAD = 3.0
	VIL_BLESS = 0.05
	VIL_BLESS_DAYS = 7.0
	VIL_FAV_GOLD = 20.0
	VIL_RAID_ST = 40.0
	VIL_RAID_ALL = 10.0
	VIL_RAID_DREAD = 8.0
	VIL_RAID_POP = [40.0, 60.0]
	VIL_RAID_N = [4.0, 6.0]
	VIL_RAID_GOLD = 40.0
	VIL_RAID_SOONER = 2.0
	VIL_RAID_TIER = false
	VIL_MOB = 1.0
	VIL_KNIGHT_AT = 100.0
	VIL_ALLY_ORE = 2.0
	VIL_EMB = 3.0
	VIL_GY_BIG = 2.0
	VIL_PEOPLE = J.data("game_villages", "VIL_PEOPLE")
	KNIGHT = ["Knight of Saint Aldric", "vanguard", 1.4, 1.1]
	KNIGHT_NICK = "Ser Aldwin"
	J.call_static("Object", "assign", [L_GameGateRules.CORPSE_CONDS, J.data("game_villages", "CORPSE_CONDS+")])
	VIL_ON = true
	VILLAGES = J.data("game_villages", "VILLAGES")
	VIL_IDS = J.call_static("Object", "keys", [VILLAGES])
	VIL_BANDS = [{"id": "hate", "min": (-100.0), "name": "Hatred"}, {"id": "fear", "min": (-59.0), "name": "Fear"}, {"id": "wary", "min": (-20.0), "name": "Wary"}, {"id": "friend", "min": VIL_FRIEND, "name": "Friendly"}, {"id": "ally", "min": VIL_ALLY, "name": "Allegiance"}]
	FAVOR_TEXT = J.data("game_villages", "FAVOR_TEXT")
	FAVOR_NAME = {"den": "The wolves", "cart": "The cart", "ford": "The drowned", "mine": "The mine", "worker": "A worker", "bury": "The dead", "shrine": "A shrine kept"}
	GOOD_TEXT = J.data("game_villages", "GOOD_TEXT")
	var _f1 = func():
		return J.ge(vilSt("mill"), VIL_ALLY)
	var _f2 = func():
		return J.ge(vilSt("grey"), VIL_ALLY)
	var _f3 = func():
		return J.ge(vilSt("aldric"), VIL_ALLY)
	var _f4 = func():
		return J.mc_every(VIL_IDS, J.fv(vilGone))
	var _f5 = func():
		var _f6 = func(v = null):
			var _t7 = (not J.t(vilGone(v)))
			return ((J.m_abs(vilSt(v)) <= 10.0) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
		var _t8 = ((not not J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))) if J.t(J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 100.0)) else J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 100.0))
		return (J.mc_every(VIL_IDS, _f6) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
	var _f9 = func():
		return J.ge(L_GamePlayer.T_("knightJoined"), 1.0)
	var _f10 = func(_p0 = null):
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
	J.mc_forEach([["vl_mill", "Friend of the Ford", (("Win Miller's Ford's allegiance (standing " + J.s(VIL_ALLY)) + ")."), _f1, {"hpp": 3.0}, 3.0], ["vl_grey", "Greyhollow's Debt", (("Win Greyhollow's allegiance (standing " + J.s(VIL_ALLY)) + ")."), _f2, {"goldp": 3.0}, 3.0], ["vl_aldric", "Saint's Keeper", (("Win Saint Aldric's allegiance (standing " + J.s(VIL_ALLY)) + ")."), _f3, {"xpp": 3.0}, 3.0], ["vl_empty", "Empty Valley", "Raid all three villages until no one is left in them.", _f4, {"dmgp": 4.0}, 4.0], ["vl_neither", "Neither Feared nor Loved", "Reach day 100 with every village standing within 10 of nothing.", _f5, {"goldp": 4.0}, 4.0], ["vl_knight", "The Knight's Oath", (("Win the oath of Saint Aldric's knight (standing " + J.s(VIL_KNIGHT_AT)) + ")."), _f9, {"hpp": 4.0}, 4.0]], _f10)
	var _f11 = func():
		var _t12 = (L_GameMap.MAP_ON if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return (J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 6.0) if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else _t12)
	J.mc_push(L_GameSkillsMarket.TIPS, {"id": "villages", "t": "The villages", "m": "Three villages of the living stand in the valley. Each remembers what you do: favors, trade, tribute, sieges, the dead you raise from their graveyards. Visit one from the Valley map to see its stall and this week's favor.", "when": _f11})
	if L_GameSkillsMarket.TIP_META is Dictionary: L_GameSkillsMarket.TIP_META["villages"] = ["sys", "villages"]
	else: J.sk(L_GameSkillsMarket.TIP_META, "villages", ["sys", "villages"])
	var _f13 = func():
		return false
	var _f14 = func():
		return false
	var _f15 = func():
		return false
	var _f16 = func():
		return false
	var _f17 = func():
		return false
	var _f18 = func():
		return false
	var _f19 = func():
		return false
	var _f20 = func():
		return false
	var _f21 = func():
		return false
	J.mcall(L_GameFaithStory.STORY, "push", [{"act": 4.0, "id": "vil_mill1", "t": "Miller's Ford", "when": _f13, "m": "The miller met you at the ford with a lantern and a cudgel, and did not use either. He looked at your dead for a long time. \"They worked these fields once,\" he said. \"Some of them I knew.\" Then he named a price for his salt, and it was a fair one."}, {"act": 4.0, "id": "vil_mill2", "t": "The ford keeps faith", "when": _f14, "m": "Miller's Ford has stopped barring its doors at night. The children leave bread on the stones by the river for the dead who walk past, and the militia drill on the far bank in case the living come for you. The Ledger writes the village's name in a plain hand, without ornament, as one writes the name of a neighbour."}, {"act": 4.0, "id": "vil_mill3", "t": "The fields lie fallow", "when": _f15, "m": "No smoke rises over Miller's Ford. The wheel turns with no one to stop it, grinding nothing, and the river carries flour to the sea. The Ledger has their names now, every one, and it is a long page. It does not say whether you wanted them."}, {"act": 4.0, "id": "vil_grey1", "t": "Greyhollow", "when": _f16, "m": "The foreman of Greyhollow spat at your feet and then shook your hand, which is how they do business in the hills. \"The iron things dig toward our tunnels,\" she said. \"Kill them, and we will talk. Do not kill them, and we will still talk, but louder.\" The Ledger noted the debt."}, {"act": 4.0, "id": "vil_grey2", "t": "A debt paid in ore", "when": _f17, "m": "Greyhollow sends its ore down the hill each week without being asked, and the forge-master has started signing her work with your mark. The miners say the dead are better neighbours than the abbey ever was. The Ledger records the debt as settled, and then, after a pause, as owed the other way."}, {"act": 4.0, "id": "vil_grey3", "t": "The seams fall silent", "when": _f18, "m": "Greyhollow is empty. Picks lie where they were dropped, and the lamps in the deep seams burn down one by one with no one to trim them. The mountain keeps the miners it did not give you. The Ledger writes the town's last line in iron-grey ink."}, {"act": 4.0, "id": "vil_aldric1", "t": "Saint Aldric's", "when": _f19, "m": "The bells of Saint Aldric's rang the whole time you stood at its gate, and the monks would not look at you. Only the knight did, from the wall, with his hand on his sword. \"Buy what you came for,\" the abbot said at last, \"and go before the bells crack.\""}, {"act": 4.0, "id": "vil_aldric2", "t": "The bells fall quiet", "when": _f20, "m": "Saint Aldric's no longer rings its bells when you come. The abbot says it is because they have cracked; the knight says it is because they have learned. Your menders hum the village's hymns now, without knowing the words. The Ledger does not know what to make of a keeper the pious can bear."}, {"act": 4.0, "id": "vil_aldric3", "t": "No one left to pray", "when": _f21, "m": "The pilgrims' road is empty, and the bells of Saint Aldric's hang still. You have the monks, and the pilgrims, and the abbot who rang for you. The Ledger wrote their names gladly. For a long while afterward its pages smell of incense, and it will not say why."}])
	var _f22 = func(id_1 = null):
		var _f23 = func(x = null):
			return J.eq((x.get("id") if x is Dictionary else J.g(x, "id")), id_1)
		J.si(L_GameFaithStory.STORY_BY, id_1, J.mc_find(L_GameFaithStory.STORY, _f23))
	J.mc_forEach(["vil_mill1", "vil_mill2", "vil_mill3", "vil_grey1", "vil_grey2", "vil_grey3", "vil_aldric1", "vil_aldric2", "vil_aldric3"], _f22)

static func vilNode(id = null):
	var _f1 = func(v = null):
		return J.eq(J.g(J.gi(VILLAGES, v), "node"), id)
	var _t2 = J.mc_find(VIL_IDS, _f1)
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else null)

static func vilWeek():
	return J.m_floor(J.div(J.m_max_v([0.0, (J.n((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) - 1.0)]), 7.0))

static func vilAll():
	if (not J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))) or (not J.eq(J.typeof_((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))), "object"))):
		if L_GameData.S is Dictionary: L_GameData.S["vil"] = {}
		else: J.sk(L_GameData.S, "vil", {})
		pass
	for v in J.iter(VIL_IDS):
		var x = J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v)
		if (not (x is Array or x is Dictionary or (x and x == x)) or (not J.eq(J.typeof_(x), "object"))):
			J.si((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v, {"st": VIL_ST0, "pop": J.g(J.gi(VILLAGES, v), "pop")})
			pass
		pass
	return (L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))

static func vil(v = null):
	return J.gi(vilAll(), v)

static func vilSt(v = null):
	var x = (J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v) if J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))) else (L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))
	return ((x.get("st") if x is Dictionary else J.g(x, "st")) if ((x is Array or x is Dictionary or (x and x == x)) and J.is_finite_((x.get("st") if x is Dictionary else J.g(x, "st")))) else VIL_ST0)

static func vilBand(v = null):
	var s = vilSt(v)
	var b = (VIL_BANDS[0] if VIL_BANDS is Array and VIL_BANDS.size() > 0 else J.gi(VIL_BANDS, 0.0))
	for x in J.iter(VIL_BANDS):
		if J.ge(s, (x.get("min") if x is Dictionary else J.g(x, "min"))):
			b = x
			pass
		pass
	return b

static func vilGone(v = null):
	return (not not ((J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))) and J.t(J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v))) and J.t(J.g(J.gi((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), v), "gone"))))

static func vilShut(v = null):
	var _t1 = vilGone(v)
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else J.le(vilSt(v), VIL_SHUT))

static func vilAlly(v = null, n = null):
	var _t1 = ((not J.t(vilGone(v))) if (VIL_ON is Array or VIL_ON is Dictionary or (VIL_ON and VIL_ON == VIL_ON)) else VIL_ON)
	return (J.ge(vilSt(v), (n if (n is Array or n is Dictionary or (n and n == n)) else VIL_ALLY)) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func knightOn():
	var _t1 = ((not not (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))) and J.t(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "knight")))) if (VIL_ON is Array or VIL_ON is Dictionary or (VIL_ON and VIL_ON == VIL_ON)) else VIL_ON)
	return (vilAlly("aldric") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)

static func stand(v = null, n = null, why = null):
	if (((not (VIL_ON is Array or VIL_ON is Dictionary or (VIL_ON and VIL_ON == VIL_ON)) or not J.t(J.gi(VILLAGES, v))) or not (n is Array or n is Dictionary or (n and n == n))) or J.t(vilGone(v))):
		return 0.0
		pass
	var x = vil(v)
	var b0 = J.g(vilBand(v), "id")
	var st0 = (x.get("st") if x is Dictionary else J.g(x, "st"))
	if x is Dictionary: x["st"] = L_GameSpokes.spkFloor(v, st0, L_GameData.clamp_(J.m_round(J.add((x.get("st") if x is Dictionary else J.g(x, "st")), n)), (-100.0), 100.0))
	else: J.sk(x, "st", L_GameSpokes.spkFloor(v, st0, L_GameData.clamp_(J.m_round(J.add((x.get("st") if x is Dictionary else J.g(x, "st")), n)), (-100.0), 100.0)))
	var b = vilBand(v)
	if (not J.eq((b.get("id") if b is Dictionary else J.g(b, "id")), b0)):
		var _f1 = func(y = null):
			return J.eq((y.get("id") if y is Dictionary else J.g(y, "id")), b0)
		L_GamePlayer.notify((((J.s(J.g(J.gi(VILLAGES, v), "name")) + ": your standing is now ") + J.s((b.get("name") if b is Dictionary else J.g(b, "name")))) + (((" (" + J.s(why)) + ")") if (why is Array or why is Dictionary or (why and why == why)) else "")), ("ok" if (J.mc_indexOf(VIL_BANDS, b) > J.mc_findIndex(VIL_BANDS, _f1)) else "bad"))
		L_GamePlayer.tally(("vband_" + J.s((b.get("id") if b is Dictionary else J.g(b, "id")))))
		pass
	if J.ge((x.get("st") if x is Dictionary else J.g(x, "st")), VIL_ALLY):
		L_GameFaithStory.unlockStory((("vil_" + J.s(v)) + "2"))
		pass
	if (v is String and v == "aldric"):
		var s = vilAll()
		if (not J.t((s.get("knight") if s is Dictionary else J.g(s, "knight"))) and J.ge((x.get("st") if x is Dictionary else J.g(x, "st")), VIL_KNIGHT_AT)):
			if s is Dictionary: s["knight"] = 1.0
			else: J.sk(s, "knight", 1.0)
			L_GamePlayer.tally("knightJoined")
			L_GamePlayer.notify((J.s(KNIGHT_NICK) + ", the knight of Saint Aldric's, swears to ride with you: he will fight beside you in every gate and on the walls while the village holds you in allegiance."), "ok")
			pass
		else:
			if (J.t((s.get("knight") if s is Dictionary else J.g(s, "knight"))) and J.lt((x.get("st") if x is Dictionary else J.g(x, "st")), VIL_ALLY)):
				J.del(s, "knight")
				L_GamePlayer.notify((J.s(KNIGHT_NICK) + " rides home to Saint Aldric's. He will not fight for a keeper they no longer trust."), "bad")
				pass
		pass
	return n

static func standAll(n = null, why = null):
	var _f1 = func(v = null):
		return stand(v, n, why)
	return J.mc_forEach(VIL_IDS, _f1)

static func vilPriceK(v = null):
	return (1.0 - J.div(J.n(vilSt(v)), J.n(VIL_PRICE)))

static func vilPrice(v = null, base = null):
	return J.m_max_v([1.0, J.m_round(((J.n(base) * J.n(L_GameRoads.priceK())) * J.n(vilPriceK(v))))])

static func vilPot(v = null):
	return J.m_max_v([1.0, J.m_round(((J.n(J.mcall((L_GameSkillsMarket.POTIONS.get("hp") if L_GameSkillsMarket.POTIONS is Dictionary else J.g(L_GameSkillsMarket.POTIONS, "hp")), "price", [])) * J.n(VIL_POT)) * J.n(vilPriceK(v))))])

static func vilBlessK():
	return (J.add(1.0, VIL_BLESS) if (J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))) and (J.ge(J.g((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")), "bless"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) or J.t(vilAlly("aldric")))) else 1.0)

static func ironKit():
	var _f1 = func(m = null):
		return J.gi(L_GameKits.KIT_OF, (m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0)))
	var _f2 = func(k = null):
		return (J.gi(L_GameKits.KITS, k) if (k is Array or k is Dictionary or (k and k == k)) else k)
	var L_ = J.mc_filter(J.mc_map(J.g((L_GameData.DUNGEONS[4] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 4 else J.gi(L_GameData.DUNGEONS, 4.0)), "mobs"), _f1), _f2)
	return (J.gi(L_, J.mod(L_GameRivalTrials.dayHash(vilWeek(), (float(L_.size()) if L_ is Array else J.length_(L_)), 77.0), (float(L_.size()) if L_ is Array else J.length_(L_)))) if J.t((float(L_.size()) if L_ is Array else J.length_(L_))) else null)

static func vilFav(v = null):
	var x = vil(v)
	var w = vilWeek()
	if (not J.t((x.get("fav") if x is Dictionary else J.g(x, "fav"))) or (not J.eq(J.g((x.get("fav") if x is Dictionary else J.g(x, "fav")), "w"), w))):
		var L_ = J.g(J.gi(VILLAGES, v), "favors")
		if x is Dictionary: x["fav"] = {"w": w, "k": J.gi(L_, J.mod(L_GameRivalTrials.dayHash(w, (float(L_.size()) if L_ is Array else J.length_(L_)), (J.mc_indexOf(VIL_IDS, v) + 11.0)), (float(L_.size()) if L_ is Array else J.length_(L_)))), "done": 0.0}
		else: J.sk(x, "fav", {"w": w, "k": J.gi(L_, J.mod(L_GameRivalTrials.dayHash(w, (float(L_.size()) if L_ is Array else J.length_(L_)), (J.mc_indexOf(VIL_IDS, v) + 11.0)), (float(L_.size()) if L_ is Array else J.length_(L_)))), "done": 0.0})
		pass
	return (x.get("fav") if x is Dictionary else J.g(x, "fav"))

static func favOpen(v = null, k = null):
	var _t1 = ((not J.t(vilShut(v))) if (VIL_ON is Array or VIL_ON is Dictionary or (VIL_ON and VIL_ON == VIL_ON)) else VIL_ON)
	var _t2 = (J.eq(J.g(vilFav(v), "k"), k) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return ((not J.t(J.g(vilFav(v), "done"))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func favHook(k = null):
	for v in J.iter(VIL_IDS):
		if J.t(favOpen(v, k)):
			favDone(v)
			pass
		pass

static func favDone(v = null):
	var f = vilFav(v)
	if J.t((f.get("done") if f is Dictionary else J.g(f, "done"))):
		return ""
		pass
	if f is Dictionary: f["done"] = 1.0
	else: J.sk(f, "done", 1.0)
	L_GamePlayer.tally("favors")
	L_GamePlayer.tally(("fav_" + J.s(v)))
	stand(v, ((J.n(VIL_FAV) * J.n(L_GameWx.wxFav())) * J.n(L_GameSpokes.spkFavK(v))), "a favor done")
	var m = null
	if (v is String and v == "mill"):
		var s = vilAll()
		if s is Dictionary: s["salt"] = J.m_min_v([VIL_SALT_MAX, (J.bor((s.get("salt") if s is Dictionary else J.g(s, "salt")), 0.0) + 2.0)])
		else: J.sk(s, "salt", J.m_min_v([VIL_SALT_MAX, (J.bor((s.get("salt") if s is Dictionary else J.g(s, "salt")), 0.0) + 2.0)]))
		var pot = (J.lt(J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp"), L_GameBrew.beltMax()) if J.t((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))) else (L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")))
		if (pot is Array or pot is Dictionary or (pot and pot == pot)):
			var _o1 = (L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))
			var _t2 = J.n((_o1.get("hp") if _o1 is Dictionary else J.g(_o1, "hp")))
			if _o1 is Dictionary: _o1["hp"] = _t2 + 1.0
			else: J.sk(_o1, "hp", _t2 + 1.0)
			pass
		m = (("Miller's Ford thanks you with two sacks of grain-salt" + (" and a Healing Draught" if (pot is Array or pot is Dictionary or (pot and pot == pot)) else "")) + ".")
		pass
	else:
		if (v is String and v == "grey"):
			var M = L_GameMap.mapSt()
			var g = (J.n(VIL_FAV_GOLD) * J.n(L_GameRoads.priceK()))
			if M is Dictionary: M["ore"] = J.m_min_v([L_GameRoads.ORE_HOLD, (J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0) + 2.0)])
			else: J.sk(M, "ore", J.m_min_v([L_GameRoads.ORE_HOLD, (J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0) + 2.0)]))
			var _o3 = L_GameData.S
			var _t4 = J.add(J.g(_o3, "gold"), g)
			J.sk_acc(_o3, "gold", _t4)
			m = (("Greyhollow pays its debt: two lumps of ore and " + J.s(g)) + " gold.")
			pass
		else:
			var _o5 = vilAll()
			var _t6 = J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), VIL_BLESS_DAYS)
			if _o5 is Dictionary: _o5["bless"] = _t6
			else: J.sk(_o5, "bless", _t6)
			m = (((("Saint Aldric's blesses your dead: menders heal " + J.s(J.m_round((J.n(VIL_BLESS) * 100.0)))) + "% more for ") + J.s(VIL_BLESS_DAYS)) + " days.")
			pass
	L_GamePlayer.notify(m, "ok")
	return m

static func vilOpts(v = null):
	var out = []
	var _f1 = func(k = null, t = null, why = null):
		return J.mc_push(out, {"k": k, "t": t, "why": (why if (why is Array or why is Dictionary or (why and why == why)) else "")})
	var add = _f1
	var gold_ = [null]
	var _f2 = func(c = null):
		return ("" if J.ge(J.g(L_GameData.S, "gold"), c) else (("Needs " + J.s(c)) + " gold."))
	gold_[0] = _f2
	var shut = ("They will not deal with you." if J.t(vilShut(v)) else "")
	var s = vilAll()
	for g in J.iter(J.g(J.gi(VILLAGES, v), "goods")):
		if (g is String and g == "salt"):
			var c_1 = vilPrice(v, VIL_SALT)
			J.fcall(add, ["salt", (("Buy grain-salt: " + J.s(c_1)) + " gold"), (shut if (shut is Array or shut is Dictionary or (shut and shut == shut)) else ("You hold all the salt you can carry." if J.ge(J.bor((s.get("salt") if s is Dictionary else J.g(s, "salt")), 0.0), VIL_SALT_MAX) else J.fcall(gold_[0], [c_1])))])
			pass
		if (g is String and g == "draught"):
			var c_2 = vilPot(v)
			J.fcall(add, ["draught", (("Buy a Healing Draught: " + J.s(c_2)) + " gold"), (shut if (shut is Array or shut is Dictionary or (shut and shut == shut)) else ("Your belt is full." if (J.t((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))) and J.ge(J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp"), L_GameBrew.beltMax())) else J.fcall(gold_[0], [c_2])))])
			pass
		if (g is String and g == "ore"):
			var c_3 = vilPrice(v, VIL_ORE)
			J.fcall(add, ["ore", (("Buy a lump of ore: " + J.s(c_3)) + " gold"), (shut if (shut is Array or shut is Dictionary or (shut and shut == shut)) else ("You hold all the ore you can carry." if J.ge(J.bor((J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "ore") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))), 0.0), L_GameRoads.ORE_HOLD) else J.fcall(gold_[0], [c_3])))])
			pass
		if (g is String and g == "charm"):
			var c_4 = vilPrice(v, VIL_CHARM)
			var k_1 = ironKit()
			J.fcall(add, ["charm", (((("Buy an iron charm" + (((" (" + J.s(J.g(J.gi(L_GameKits.KITS, k_1), "name"))) + ")") if (k_1 is Array or k_1 is Dictionary or (k_1 and k_1 == k_1)) else "")) + ": ") + J.s(c_4)) + " gold"), (shut if (shut is Array or shut is Dictionary or (shut and shut == shut)) else ((("Only for friends (standing " + J.s(VIL_FRIEND)) + ").") if J.lt(vilSt(v), VIL_FRIEND) else ("One a week." if J.eq(J.g(vil(v), "cw"), vilWeek()) else ("No charm this week." if not (k_1 is Array or k_1 is Dictionary or (k_1 and k_1 == k_1)) else J.fcall(gold_[0], [c_4])))))])
			pass
		if (g is String and g == "relic"):
			var c_5 = vilPrice(v, VIL_RELIC)
			var f = L_GamePantheon.faithOf()
			J.fcall(add, ["relic", (((("Buy a relic: +" + J.s(L_GamePantheon.DEV_SHRINE)) + " devotion, ") + J.s(c_5)) + " gold"), (shut if (shut is Array or shut is Dictionary or (shut and shut == shut)) else ("You have no god." if not (f is Array or f is Dictionary or (f and f == f)) else ("They will not sell a relic to the Profane." if (f is String and f == "dis") else J.fcall(gold_[0], [c_5]))))])
			pass
		if (g is String and g == "incense"):
			var c_6 = vilPrice(v, VIL_INCENSE)
			J.fcall(add, ["incense", (((("Buy incense for the town: dread -" + J.s(VIL_INCENSE_DREAD)) + ", ") + J.s(c_6)) + " gold"), (shut if (shut is Array or shut is Dictionary or (shut and shut == shut)) else ("The town knows no dread yet." if not J.t(L_GameDread.dreadOn()) else J.fcall(gold_[0], [c_6])))])
			pass
		pass
	var t_1 = (J.n(VIL_TRIB) * J.n(L_GameRoads.priceK()))
	J.fcall(add, ["tribute", ((("Pay tribute: " + J.s(t_1)) + " gold, standing +") + J.s(VIL_TRIB_ST)), ("They will not take your gold." if (shut is Array or shut is Dictionary or (shut and shut == shut)) else ("You paid today." if J.eq(J.g(vil(v), "td"), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) else J.fcall(gold_[0], [t_1])))])
	if not J.t(vilGone(v)):
		J.fcall(add, ["raid", "Raid the village: a fight, a watch", ("Only from town." if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else "")])
		pass
	var f_1 = vilFav(v)
	if (not (shut is Array or shut is Dictionary or (shut and shut == shut)) and not J.t((f_1.get("done") if f_1 is Dictionary else J.g(f_1, "done")))):
		if J.eq((f_1.get("k") if f_1 is Dictionary else J.g(f_1, "k")), "cart"):
			J.fcall(add, ["escort", "Escort the cart: a fight on the road", ("Only from town." if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else "")])
			pass
		if J.eq((f_1.get("k") if f_1 is Dictionary else J.g(f_1, "k")), "worker"):
			var _t3 = (J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "bodies") if J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) else (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")))
			var B = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else [])
			J.fcall(add, ["worker", ("Send them a worker" + ((": " + J.s(L_GamePhasesTown.cleanText(J.g(J.g((B[0] if B is Array and B.size() > 0 else J.gi(B, 0.0)), "c"), "name")))) if J.t((float(B.size()) if B is Array else J.length_(B))) else "")), ("" if J.t((float(B.size()) if B is Array else J.length_(B))) else "Dig a body first: they want one of today's.")])
			pass
		pass
	return out

static func vilWhy(id = null, k = null):
	var v = vilNode(id)
	if not (v is Array or v is Dictionary or (v and v == v)):
		return "No such village."
		pass
	var _f1 = func(x = null):
		return J.eq((x.get("k") if x is Dictionary else J.g(x, "k")), k)
	var o = J.mc_find(vilOpts(v), _f1)
	if not (o is Array or o is Dictionary or (o and o == o)):
		return "No such choice."
		pass
	if J.t((o.get("why") if o is Dictionary else J.g(o, "why"))):
		return (o.get("why") if o is Dictionary else J.g(o, "why"))
		pass
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return "Only from town."
		pass
	if not J.t(L_GameMap.mapCan(id, 1.0)):
		return "Too far for the watches left today."
		pass
	return ""

static func vilAct(id = null, k = null):
	if J.t(vilWhy(id, k)):
		return null
		pass
	var v = vilNode(id)
	var V = J.gi(VILLAGES, v)
	var x = vil(v)
	var s = vilAll()
	var m = null
	if (k is String and k == "escort"):
		return ("" if J.t(L_GameRoads.svStart(id, false, v)) else null)
		pass
	if (k is String and k == "raid"):
		return ("" if J.t(raidStart(id)) else null)
		pass
	if not J.t(L_GameMap.mapGo(id, 1.0)):
		return null
		pass
	if (k is String and k == "salt"):
		var c = vilPrice(v, VIL_SALT)
		var _o1 = L_GameData.S
		var _t2 = (J.n(J.g(_o1, "gold")) - J.n(c))
		J.sk_acc(_o1, "gold", _t2)
		if s is Dictionary: s["salt"] = (J.bor((s.get("salt") if s is Dictionary else J.g(s, "salt")), 0.0) + 1.0)
		else: J.sk(s, "salt", (J.bor((s.get("salt") if s is Dictionary else J.g(s, "salt")), 0.0) + 1.0))
		m = (((("You buy a sack of grain-salt for " + J.s(c)) + " gold (") + J.s((s.get("salt") if s is Dictionary else J.g(s, "salt")))) + " held). A salted body keeps through a dawn.")
		pass
	if (k is String and k == "draught"):
		var c_1 = vilPot(v)
		var _o3 = L_GameData.S
		var _t4 = (J.n(J.g(_o3, "gold")) - J.n(c_1))
		J.sk_acc(_o3, "gold", _t4)
		var _o5 = (L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt"))
		var _t6 = J.n((_o5.get("hp") if _o5 is Dictionary else J.g(_o5, "hp")))
		if _o5 is Dictionary: _o5["hp"] = _t6 + 1.0
		else: J.sk(_o5, "hp", _t6 + 1.0)
		m = (("The miller's wife sells you a Healing Draught for " + J.s(c_1)) + " gold.")
		pass
	if (k is String and k == "ore"):
		var c_2 = vilPrice(v, VIL_ORE)
		var M = L_GameMap.mapSt()
		var _o7 = L_GameData.S
		var _t8 = (J.n(J.g(_o7, "gold")) - J.n(c_2))
		J.sk_acc(_o7, "gold", _t8)
		if M is Dictionary: M["ore"] = (J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0) + 1.0)
		else: J.sk(M, "ore", (J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0) + 1.0))
		L_GamePlayer.tally("ore")
		m = (((("You buy a lump of ore for " + J.s(c_2)) + " gold (") + J.s((M.get("ore") if M is Dictionary else J.g(M, "ore")))) + " held).")
		pass
	if (k is String and k == "charm"):
		var c_3 = vilPrice(v, VIL_CHARM)
		var kk = ironKit()
		var _o9 = L_GameData.S
		var _t10 = (J.n(J.g(_o9, "gold")) - J.n(c_3))
		J.sk_acc(_o9, "gold", _t10)
		if x is Dictionary: x["cw"] = vilWeek()
		else: J.sk(x, "cw", vilWeek())
		if L_GameData.S is Dictionary: L_GameData.S["charms"] = ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else [])
		else: J.sk(L_GameData.S, "charms", ((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")) if J.call_static("Array", "isArray", [(L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms"))]) else []))
		J.mc_push((L_GameData.S.get("charms") if L_GameData.S is Dictionary else J.g(L_GameData.S, "charms")), {"k": kk, "src": "Greyhollow"})
		L_GamePlayer.tally("charms")
		m = (((("The smith of Greyhollow sells you an iron charm: " + J.s(L_GameArmy.charmName({"k": kk}))) + ", for ") + J.s(c_3)) + " gold (in the Army page's pouch).")
		pass
	if (k is String and k == "relic"):
		var c_4 = vilPrice(v, VIL_RELIC)
		var f = L_GamePantheon.faithOf()
		var _o11 = L_GameData.S
		var _t12 = (J.n(J.g(_o11, "gold")) - J.n(c_4))
		J.sk_acc(_o11, "gold", _t12)
		L_GamePantheon.deed(f, J.div(J.n(L_GamePantheon.DEV_SHRINE), J.n(J.gi(L_GamePantheon.DEED_K, f))))
		m = (((("You buy a saint's finger-bone for " + J.s(c_4)) + " gold. ") + J.s(J.g(J.gi(L_GamePantheon.FAITH, f), "name"))) + " is pleased.")
		pass
	if (k is String and k == "incense"):
		var c_5 = vilPrice(v, VIL_INCENSE)
		var _o13 = L_GameData.S
		var _t14 = (J.n(J.g(_o13, "gold")) - J.n(c_5))
		J.sk_acc(_o13, "gold", _t14)
		L_GameDread.dread((-J.n(VIL_INCENSE_DREAD)))
		m = (("Incense from Saint Aldric's burns in your streets (" + J.s(c_5)) + " gold). The living breathe easier.")
		pass
	if (k is String and k == "tribute"):
		var c_6 = (J.n(VIL_TRIB) * J.n(L_GameRoads.priceK()))
		var _o15 = L_GameData.S
		var _t16 = (J.n(J.g(_o15, "gold")) - J.n(c_6))
		J.sk_acc(_o15, "gold", _t16)
		if x is Dictionary: x["td"] = (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))
		else: J.sk(x, "td", (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
		L_GamePlayer.tally("tribute")
		stand(v, VIL_TRIB_ST, "tribute")
		m = (((("You pay " + J.s((V.get("name") if V is Dictionary else J.g(V, "name")))) + " a tribute of ") + J.s(c_6)) + " gold. They take it, and remember it.")
		pass
	if (k is String and k == "worker"):
		var M_1 = (L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))
		var b = J.mc_shift((M_1.get("bodies") if M_1 is Dictionary else J.g(M_1, "bodies")))
		m = ((("You send " + J.s(L_GamePhasesTown.cleanText(J.g((b.get("c") if b is Dictionary else J.g(b, "c")), "name")))) + " to Greyhollow to work the seams. ") + J.s(favDone(v)))
		pass
	if (m == null):
		return null
		pass
	vilMet(v)
	if J.mc_includes(["salt", "draught", "ore", "charm", "relic", "incense"], k):
		stand(v, (J.n(VIL_TRADE) * J.n(L_GameResearch.rsTrade())))
		L_GamePlayer.tally("vilTrade")
		pass
	L_GamePlayer.notify(m, "ok")
	return m

static func vilMet(v = null):
	if not J.t(vilGone(v)):
		L_GameFaithStory.unlockStory((("vil_" + J.s(v)) + "1"))
		pass

static func raidStart(id = null):
	var v = vilNode(id)
	if ((((not (v is Array or v is Dictionary or (v and v == v)) or J.t(vilGone(v))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(L_GameMap.mapCan(id, 2.0))) or not J.t(L_GameMap.mapGo(id, 1.0))):
		return false
		pass
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("watches") if _o1 is Dictionary else J.g(_o1, "watches")))
	if _o1 is Dictionary: _o1["watches"] = _t2 + -1.0
	else: J.sk(_o1, "watches", _t2 + -1.0)
	L_GamePlayer.tally("mapSites")
	var sg_ = J.m_max_v([0.0, J.m_min_v([(J.n(L_GameData.GATE_N) - 1.0), L_GamePhasesTown.topGate()])])
	var _o3 = L_GameData.S
	var _t4 = J.n((_o3.get("runs") if _o3 is Dictionary else J.g(_o3, "runs")))
	if _o3 is Dictionary: _o3["runs"] = _t4 + 1.0
	else: J.sk(_o3, "runs", _t4 + 1.0)
	if L_GameData.S is Dictionary: L_GameData.S["notices"] = []
	else: J.sk(L_GameData.S, "notices", [])
	if L_GameData.S is Dictionary: L_GameData.S["run"] = {"di": sg_, "sv": "raid", "svId": id, "svE": null, "svV": v, "room": 0.0, "rooms": 1.0, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0}
	else: J.sk(L_GameData.S, "run", {"di": sg_, "sv": "raid", "svId": id, "svE": null, "svV": v, "room": 0.0, "rooms": 1.0, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0})
	if L_GameData.S is Dictionary: L_GameData.S["mode"] = "battle"
	else: J.sk(L_GameData.S, "mode", "battle")
	L_GamePantheon.titheSouls()
	J.fcall(L_GameRuns.log_, [(("Your dead come down on " + J.s(J.g(J.gi(VILLAGES, v), "name"))) + " at dusk. The militia bar the road; bells ring behind them.")])
	L_GameRuns.spawnRoom()
	return true

static func raidRoom(list = null, r = null):
	var sg_ = (r.get("di") if r is Dictionary else J.g(r, "di"))
	var lv = J.add(J.g(J.gi(L_GameData.RK, sg_), "lv"), 1.0)
	var F = L_GamePhasesTown.SIEGE_FOES
	var P_ = J.gi(VIL_PEOPLE, (r.get("svV") if r is Dictionary else J.g(r, "svV")))
	var _f1 = func(ro = null):
		return J.mc_push(list, L_GameRoads.svFoe(J.gi(J.gi(F, ro), 0.0), ro, J.gi(J.gi(F, ro), 1.0), J.gi(J.gi(F, ro), 2.0), sg_, lv))
	J.mc_forEach(["vanguard", "striker", "vanguard"], _f1)
	if (J.eq((P_.get("best") if P_ is Dictionary else J.g(P_, "best")), "knight") and not J.t(knightOn())):
		J.mc_unshift(list, L_GameRoads.svFoe((KNIGHT[0] if KNIGHT is Array and KNIGHT.size() > 0 else J.gi(KNIGHT, 0.0)), (KNIGHT[1] if KNIGHT is Array and KNIGHT.size() > 1 else J.gi(KNIGHT, 1.0)), (KNIGHT[2] if KNIGHT is Array and KNIGHT.size() > 2 else J.gi(KNIGHT, 2.0)), (KNIGHT[3] if KNIGHT is Array and KNIGHT.size() > 3 else J.gi(KNIGHT, 3.0)), sg_, J.add(lv, 1.0), true))
		pass
	else:
		var ro_1 = ("mender" if J.eq((P_.get("best") if P_ is Dictionary else J.g(P_, "best")), "knight") else (P_.get("best") if P_ is Dictionary else J.g(P_, "best")))
		J.mc_unshift(list, L_GameRoads.svFoe(J.gi(J.gi(F, ro_1), 0.0), ro_1, J.gi(J.gi(F, ro_1), 1.0), J.gi(J.gi(F, ro_1), 2.0), sg_, J.add(lv, 1.0), true))
		pass
	return list

static func raidWon(r = null):
	var v = (r.get("svV") if r is Dictionary else J.g(r, "svV"))
	var V = J.gi(VILLAGES, v)
	var x = vil(v)
	var P_ = J.gi(VIL_PEOPLE, v)
	var M = L_GameMap.mapSt()
	var sg_ = (r.get("di") if r is Dictionary else J.g(r, "di"))
	var n = J.add((VIL_RAID_N[0] if VIL_RAID_N is Array and VIL_RAID_N.size() > 0 else J.gi(VIL_RAID_N, 0.0)), J.m_floor((J.m_random() * ((J.n((VIL_RAID_N[1] if VIL_RAID_N is Array and VIL_RAID_N.size() > 1 else J.gi(VIL_RAID_N, 1.0))) - J.n((VIL_RAID_N[0] if VIL_RAID_N is Array and VIL_RAID_N.size() > 0 else J.gi(VIL_RAID_N, 0.0)))) + 1.0))))
	var take = J.m_min_v([n, J.m_max_v([0.0, (x.get("pop") if x is Dictionary else J.g(x, "pop"))])])
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, take)):
			break
		var p = J.gi((P_.get("p") if P_ is Dictionary else J.g(P_, "p")), J.mod(i, J.length_((P_.get("p") if P_ is Dictionary else J.g(P_, "p")))))
		var f = J.gi(L_GamePhasesTown.SIEGE_FOES, (p[1] if p is Array and p.size() > 1 else J.gi(p, 1.0)))
		L_GameRoads.mapBody({"name": (p[0] if p is Array and p.size() > 0 else J.gi(p, 0.0)), "base": (f[0] if f is Array and f.size() > 0 else J.gi(f, 0.0)), "role": (p[1] if p is Array and p.size() > 1 else J.gi(p, 1.0)), "rankI": sg_, "lvl": J.m_max_v([1.0, (J.n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl")) - 2.0)]), "hf": (f[1] if f is Array and f.size() > 1 else J.gi(f, 1.0)), "af": (f[2] if f is Array and f.size() > 2 else J.gi(f, 2.0)), "boss": false, "elite": false, "cd": (P_.get("cd") if P_ is Dictionary else J.g(P_, "cd"))}, (V.get("node") if V is Dictionary else J.g(V, "node")))
		pass
	var g = J.m_round(((J.n(VIL_RAID_GOLD) * J.n(L_GameRoads.priceK())) * (1.0 + (J.n(sg_) * 0.1))))
	var _o2 = L_GameData.S
	var _t3 = J.add(J.g(_o2, "gold"), g)
	J.sk_acc(_o2, "gold", _t3)
	var goods = ""
	if (v is String and v == "mill"):
		var s = vilAll()
		if s is Dictionary: s["salt"] = J.m_min_v([VIL_SALT_MAX, (J.bor((s.get("salt") if s is Dictionary else J.g(s, "salt")), 0.0) + 2.0)])
		else: J.sk(s, "salt", J.m_min_v([VIL_SALT_MAX, (J.bor((s.get("salt") if s is Dictionary else J.g(s, "salt")), 0.0) + 2.0)]))
		goods = ", two sacks of grain-salt"
		pass
	if (v is String and v == "grey"):
		if M is Dictionary: M["ore"] = J.m_min_v([L_GameRoads.ORE_HOLD, (J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0) + 2.0)])
		else: J.sk(M, "ore", J.m_min_v([L_GameRoads.ORE_HOLD, (J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0) + 2.0)]))
		goods = ", two lumps of ore"
		pass
	if ((v is String and v == "aldric") and J.eq(L_GamePantheon.faithOf(), "dis")):
		L_GamePantheon.deed("dis", J.div(J.n(L_GamePantheon.DEV_SHRINE), J.n((L_GamePantheon.DEED_K.get("dis") if L_GamePantheon.DEED_K is Dictionary else J.g(L_GamePantheon.DEED_K, "dis")))))
		goods = ", and the Dissonance drinks the bells' silence"
		pass
	var lost = J.add((VIL_RAID_POP[0] if VIL_RAID_POP is Array and VIL_RAID_POP.size() > 0 else J.gi(VIL_RAID_POP, 0.0)), J.m_floor((J.m_random() * ((J.n((VIL_RAID_POP[1] if VIL_RAID_POP is Array and VIL_RAID_POP.size() > 1 else J.gi(VIL_RAID_POP, 1.0))) - J.n((VIL_RAID_POP[0] if VIL_RAID_POP is Array and VIL_RAID_POP.size() > 0 else J.gi(VIL_RAID_POP, 0.0)))) + 1.0))))
	if x is Dictionary: x["pop"] = J.m_max_v([0.0, (J.n((x.get("pop") if x is Dictionary else J.g(x, "pop"))) - J.n(lost))])
	else: J.sk(x, "pop", J.m_max_v([0.0, (J.n((x.get("pop") if x is Dictionary else J.g(x, "pop"))) - J.n(lost))]))
	L_GamePlayer.tally("raidsV")
	L_GamePlayer.tally(("raid_" + J.s(v)))
	stand(v, (-J.n(VIL_RAID_ST)), "a raid")
	var _f4 = func(o = null):
		return (not J.eq(o, v))
	var _f5 = func(o_1 = null):
		return stand(o_1, (-J.n(VIL_RAID_ALL)), ("a raid on " + J.s((V.get("name") if V is Dictionary else J.g(V, "name")))))
	J.mc_forEach(J.mc_filter(VIL_IDS, _f4), _f5)
	L_GameDread.dread(VIL_RAID_DREAD)
	L_GamePhyl.corrRaid()
	var inq = raidInquisition()
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((((((((("You take " + J.s(take)) + " of ") + J.s((V.get("name") if V is Dictionary else J.g(V, "name")))) + "'s people (to raise before dawn), ") + J.s(g)) + " gold") + J.s(goods)) + ". ") + J.s((x.get("pop") if x is Dictionary else J.g(x, "pop")))) + " souls are left there."), "c": "ok"})
	if (inq is Array or inq is Dictionary or (inq and inq == inq)):
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": inq, "c": "bad"})
		pass
	if J.le((x.get("pop") if x is Dictionary else J.g(x, "pop")), 0.0):
		if x is Dictionary: x["gone"] = 1.0
		else: J.sk(x, "gone", 1.0)
		J.del(x, "fav")
		L_GamePlayer.tally("abandoned")
		if (v is String and v == "aldric"):
			J.del(vilAll(), "knight")
			pass
		L_GameFaithStory.unlockStory((("vil_" + J.s(v)) + "3"), r)
		J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": (((J.s((V.get("name") if V is Dictionary else J.g(V, "name"))) + " is abandoned. No one will trade or ask favors there again; its graveyard at ") + J.s(J.g(J.gi(L_GameMap.VALLEY_NODES, (V.get("gy") if V is Dictionary else J.g(V, "gy"))), "name"))) + " lies open and deep."), "c": "bad"})
		pass
	return J.m_round((J.n(J.g(J.gi(L_GameData.RK, (r.get("di") if r is Dictionary else J.g(r, "di"))), "clear")) * 0.5))

static func raidInquisition():
	if not J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])):
		return ""
		pass
	var g = L_GamePhasesTown.sg()
	var m = ""
	if J.t((g.get("rd") if g is Dictionary else J.g(g, "rd"))):
		return ""
		pass
	if ((J.t((g.get("next") if g is Dictionary else J.g(g, "next"))) and not J.t((g.get("pending") if g is Dictionary else J.g(g, "pending")))) and J.gt((g.get("next") if g is Dictionary else J.g(g, "next")), J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0))):
		if g is Dictionary: g["next"] = J.m_max_v([J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), (J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - J.n(VIL_RAID_SOONER))])
		else: J.sk(g, "next", J.m_max_v([J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0), (J.n((g.get("next") if g is Dictionary else J.g(g, "next"))) - J.n(VIL_RAID_SOONER))]))
		m = (("The Inquisition hears of the raid: the next siege comes " + J.s(VIL_RAID_SOONER)) + " days sooner")
		pass
	if g is Dictionary: g["rd"] = 1.0
	else: J.sk(g, "rd", 1.0)
	if ((L_GameSiege2.STIERS_ON is Array or L_GameSiege2.STIERS_ON is Dictionary or (L_GameSiege2.STIERS_ON and L_GameSiege2.STIERS_ON == L_GameSiege2.STIERS_ON)) and (VIL_RAID_TIER is Array or VIL_RAID_TIER is Dictionary or (VIL_RAID_TIER and VIL_RAID_TIER == VIL_RAID_TIER))):
		var t = L_GameSiege2.stierRaw()
		if J.lt(t, L_GameSiege2.STIER_MAX):
			if g is Dictionary: g["tier"] = J.add(t, 1.0)
			else: J.sk(g, "tier", J.add(t, 1.0))
			if g is Dictionary: g["rd"] = 2.0
			else: J.sk(g, "rd", 2.0)
			m = ((((((J.s(m) + ", and at tier ") + J.s((g.get("tier") if g is Dictionary else J.g(g, "tier")))) if (m is Array or m is Dictionary or (m and m == m)) else ("The Inquisition hears of the raid: the next siege comes at tier " + J.s((g.get("tier") if g is Dictionary else J.g(g, "tier"))))) + " (") + J.s(J.g(J.gi(L_GameSiege2.STIERS, (J.n((g.get("tier") if g is Dictionary else J.g(g, "tier"))) - 1.0)), "name"))) + ")")
			pass
		pass
	return ((J.s(m) + ".") if (m is Array or m is Dictionary or (m and m == m)) else "")

static func raidTierBack():
	var g = L_GamePhasesTown.sg()
	if not J.t((g.get("rd") if g is Dictionary else J.g(g, "rd"))):
		return null
		pass
	var up = J.eq((g.get("rd") if g is Dictionary else J.g(g, "rd")), 2.0)
	J.del(g, "rd")
	if (up is Array or up is Dictionary or (up and up == up)):
		if g is Dictionary: g["tier"] = J.m_max_v([1.0, (J.n(L_GameSiege2.stierRaw()) - 1.0)])
		else: J.sk(g, "tier", J.m_max_v([1.0, (J.n(L_GameSiege2.stierRaw()) - 1.0)]))
		pass

static func knightUnit():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var st = vilSt("aldric")
	var lv = L_GameData.clamp_(((J.n((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))) - 3.0) + J.m_floor(J.div((J.n(st) - J.n(VIL_ALLY)), 10.0))), 1.0, J.add((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), 1.0))
	var rk = J.m_max_v([0.0, J.m_min_v([(J.n(L_GameData.GATE_N) - 1.0), L_GamePhasesTown.topGate()])])
	var _o1 = L_GameData.S
	var _t2 = J.n((_o1.get("uid") if _o1 is Dictionary else J.g(_o1, "uid")))
	if _o1 is Dictionary: _o1["uid"] = _t2 + 1.0
	else: J.sk(_o1, "uid", _t2 + 1.0)
	var m = {"uid": (_t2 + 1.0), "armed": false, "eq": null, "nick": KNIGHT_NICK, "name": (KNIGHT[0] if KNIGHT is Array and KNIGHT.size() > 0 else J.gi(KNIGHT, 0.0)), "kind": (KNIGHT[0] if KNIGHT is Array and KNIGHT.size() > 0 else J.gi(KNIGHT, 0.0)), "role": (KNIGHT[1] if KNIGHT is Array and KNIGHT.size() > 1 else J.gi(KNIGHT, 1.0)), "rankI": rk, "lvl": lv, "lvl0": lv, "xp": 0.0, "boss": false, "elite": false, "hf": (KNIGHT[2] if KNIGHT is Array and KNIGHT.size() > 2 else J.gi(KNIGHT, 2.0)), "af": (KNIGHT[3] if KNIGHT is Array and KNIGHT.size() > 3 else J.gi(KNIGHT, 3.0)), "hp": 1.0, "maxHp": null, "atk": 0.0, "stage": 0.0, "traits": ["stalwart"], "thrall": true, "knight": 1.0}
	L_GamePlayer.syncMinion(m)
	if m is Dictionary: m["hp"] = (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp"))
	else: J.sk(m, "hp", (m.get("maxHp") if m is Dictionary else J.g(m, "maxHp")))
	return m

static func knightJoin(r = null):
	var _f1 = func(m = null):
		return (m.get("knight") if m is Dictionary else J.g(m, "knight"))
	if ((not J.t(knightOn()) or not (r is Array or r is Dictionary or (r and r == r))) or J.mc_some((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)):
		return false
		pass
	J.mc_push((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), knightUnit())
	L_GamePlayer.tally("knightRides")
	J.fcall(L_GameRuns.log_, [(J.s(KNIGHT_NICK) + " of Saint Aldric's rides at your side."), "ok"])
	return true

static func knightLeave():
	if ((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))):
		var _f1 = func(m = null):
			return (not J.t((m.get("knight") if m is Dictionary else J.g(m, "knight"))))
		if L_GameData.S is Dictionary: L_GameData.S["army"] = J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)
		else: J.sk(L_GameData.S, "army", J.mc_filter((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1))
		pass

static func vilAid(r = null):
	if ((not J.t(vilAlly("mill")) or not (r is Array or r is Dictionary or (r and r == r))) or (not J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0))):
		return false
		pass
	var x = vil("mill")
	if J.eq((x.get("aid") if x is Dictionary else J.g(x, "aid")), vilWeek()):
		return false
		pass
	if x is Dictionary: x["aid"] = vilWeek()
	else: J.sk(x, "aid", vilWeek())
	if r is Dictionary: r["room"] = 1.0
	else: J.sk(r, "room", 1.0)
	L_GamePlayer.tally("vilAid")
	J.fcall(L_GameRuns.log_, ["The militia of Miller's Ford hold the first wave at the river road. The living who reach your walls are fewer.", "ok"])
	return true

static func vilMobs(list = null, r = null):
	if (((not (VIL_ON is Array or VIL_ON is Dictionary or (VIL_ON and VIL_ON == VIL_ON)) or not J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))) or not (r is Array or r is Dictionary or (r and r == r))) or (not J.eq((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0))):
		return null
		pass
	var _f1 = func(e = null):
		return (J.eq((e.get("role") if e is Dictionary else J.g(e, "role")), "vanguard") if J.t((not J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))))) else (not J.t((e.get("boss") if e is Dictionary else J.g(e, "boss")))))
	var _f2 = func(e_1 = null):
		return (not J.t((e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss"))))
	var _t3 = J.mc_find(list, _f1)
	var t = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else J.mc_find(list, _f2))
	if not (t is Array or t is Dictionary or (t and t == t)):
		return null
		pass
	for v in J.iter(VIL_IDS):
		if (not J.t(vilGone(v)) and J.le(vilSt(v), VIL_SHUT)):
			var i = 0.0
			var _first4 = true
			while true:
				if not _first4:
					i = J.n(i) + 1.0
					pass
				_first4 = false
				if not (J.lt(i, VIL_MOB)):
					break
				var _o7 = L_GameData.S
				var _t8 = J.n((_o7.get("uid") if _o7 is Dictionary else J.g(_o7, "uid")))
				if _o7 is Dictionary: _o7["uid"] = _t8 + 1.0
				else: J.sk(_o7, "uid", _t8 + 1.0)
				J.mc_push(list, J.call_static("Object", "assign", [{}, t, {"id": ("e" + J.s((_t8 + 1.0))), "elite": false, "st": null, "dots": null}]))
				pass
			L_GamePlayer.tally("vilMobs")
			J.fcall(L_GameRuns.log_, [(("A mob from " + J.s(J.g(J.gi(VILLAGES, v), "name"))) + " marches with them, torches and pitchforks."), "bad"])
			pass
		pass

static func vilEmbDays():
	return (VIL_EMB if J.t(vilAlly("mill", VIL_KNIGHT_AT)) else 0.0)

static func vilForge():
	return vilAlly("grey", VIL_KNIGHT_AT)

static func vilGyK(id = null):
	var _f1 = func(v = null):
		var _t2 = vilGone(v)
		return (J.eq(J.g(J.gi(VILLAGES, v), "gy"), id) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return (VIL_GY_BIG if J.mc_some(VIL_IDS, _f1) else 1.0)

static func buryOpen(id = null):
	var _t1 = (J.eq(J.g(J.gi(L_GameMap.VALLEY_NODES, id), "k"), "field") if J.t(J.gi(L_GameMap.VALLEY_NODES, id)) else J.gi(L_GameMap.VALLEY_NODES, id))
	var _t2 = (favOpen("aldric", "bury") if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	return (L_GameMap.siteReady(id) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)

static func buryField(id = null):
	if ((not J.t(buryOpen(id)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(L_GameMap.mapGo(id, 1.0))):
		return null
		pass
	L_GameMap.siteUnfresh(id)
	L_GamePlayer.tally("buried")
	L_GamePlayer.tally("mapSites")
	L_GamePantheon.deedAt("map", "bury")
	L_GamePhyl.corrBury(J.m_round(J.div(J.n(J.add((L_GameMap.MAP_BF_N[0] if L_GameMap.MAP_BF_N is Array and L_GameMap.MAP_BF_N.size() > 0 else J.gi(L_GameMap.MAP_BF_N, 0.0)), (L_GameMap.MAP_BF_N[1] if L_GameMap.MAP_BF_N is Array and L_GameMap.MAP_BF_N.size() > 1 else J.gi(L_GameMap.MAP_BF_N, 1.0)))), 2.0)))
	var m = ((("You bury the fallen at " + J.s(J.g(J.gi(L_GameMap.VALLEY_NODES, id), "name"))) + " as Saint Aldric's asked. ") + J.s(favDone("aldric")))
	return m

static func escortRoom(list = null, r = null):
	var sg_ = (r.get("di") if r is Dictionary else J.g(r, "di"))
	var lv = J.add(J.g(J.gi(L_GameData.RK, sg_), "lv"), 1.0)
	var v = (r.get("svV") if r is Dictionary else J.g(r, "svV"))
	if (v is String and v == "mill"):
		var b = L_GameRoads.BEASTS
		J.mc_push(list, L_GameRoads.svFoe(J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 0.0), J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 1.0), J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 2.0), J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 3.0), sg_, lv, true))
		J.mc_push(list, L_GameRoads.svFoe(J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 0.0), J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 1.0), J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 2.0), J.gi((b.get("wolf") if b is Dictionary else J.g(b, "wolf")), 3.0), sg_, lv))
		J.mc_push(list, L_GameRoads.svFoe(J.gi((b.get("crow") if b is Dictionary else J.g(b, "crow")), 0.0), J.gi((b.get("crow") if b is Dictionary else J.g(b, "crow")), 1.0), J.gi((b.get("crow") if b is Dictionary else J.g(b, "crow")), 2.0), J.gi((b.get("crow") if b is Dictionary else J.g(b, "crow")), 3.0), sg_, lv))
		pass
	else:
		var _f1 = func(m = null):
			return (not J.eq((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), "hexer"))
		var M = J.mc_filter((J.g((L_GameData.DUNGEONS[4] if L_GameData.DUNGEONS is Array and L_GameData.DUNGEONS.size() > 4 else J.gi(L_GameData.DUNGEONS, 4.0)), "mobs") if (v is String and v == "grey") else J.g(J.gi(L_GameData.DUNGEONS, L_GameMap.nearGate(J.g(J.gi(VILLAGES, v), "node"))), "mobs")), _f1)
		var i = 0.0
		var _first2 = true
		while true:
			if not _first2:
				i = J.n(i) + 1.0
				pass
			_first2 = false
			if not (J.lt(i, 3.0)):
				break
			var m_1 = L_GameData.pick(M)
			J.mc_push(list, L_GameRoads.svFoe((m_1[0] if m_1 is Array and m_1.size() > 0 else J.gi(m_1, 0.0)), (m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)), (m_1[2] if m_1 is Array and m_1.size() > 2 else J.gi(m_1, 2.0)), (m_1[3] if m_1 is Array and m_1.size() > 3 else J.gi(m_1, 3.0)), sg_, lv, (i is float and i == 0.0)))
			pass
		pass
	return list

static func escortWon(r = null):
	L_GamePlayer.tally("escorts")
	J.mc_push((r.get("events") if r is Dictionary else J.g(r, "events")), {"m": ((("The cart reaches " + J.s(J.g(J.gi(VILLAGES, (r.get("svV") if r is Dictionary else J.g(r, "svV"))), "name"))) + " whole. ") + J.s(favDone((r.get("svV") if r is Dictionary else J.g(r, "svV"))))), "c": "ok"})

static func vilDawn():
	if (not (VIL_ON is Array or VIL_ON is Dictionary or (VIL_ON and VIL_ON == VIL_ON)) or not J.t((L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil")))):
		return null
		pass
	if (J.eq(J.mod((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 7.0), 1.0) and J.t(vilAlly("grey"))):
		var M = L_GameMap.mapSt()
		if M is Dictionary: M["ore"] = J.m_min_v([L_GameRoads.ORE_HOLD, J.add(J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0), VIL_ALLY_ORE)])
		else: J.sk(M, "ore", J.m_min_v([L_GameRoads.ORE_HOLD, J.add(J.bor((M.get("ore") if M is Dictionary else J.g(M, "ore")), 0.0), VIL_ALLY_ORE)]))
		L_GamePlayer.tally("oreDelivered")
		L_GamePlayer.notify((("Greyhollow's cart brings " + J.s(VIL_ALLY_ORE)) + " lumps of ore, as it does each week for its friends."), "ok")
		pass
	if not J.t(L_GameDread.dreadOn()):
		return null
		pass
	var b = J.g(L_GameDread.dreadBand(), "id")
	if (b is String and b == "terror"):
		standAll((-J.n(VIL_BAND)), "the Terror")
		pass
	else:
		if (b is String and b == "calm"):
			standAll(VIL_BAND, "a calm town")
			pass

static func vilSalt(M = null):
	var s = (L_GameData.S.get("vil") if L_GameData.S is Dictionary else J.g(L_GameData.S, "vil"))
	var B = ((M.get("bodies") if M is Dictionary else J.g(M, "bodies")) if J.t((M.get("bodies") if M is Dictionary else J.g(M, "bodies"))) else [])
	if ((not (s is Array or s is Dictionary or (s and s == s)) or not J.gt((s.get("salt") if s is Dictionary else J.g(s, "salt")), 0.0)) or not J.t((float(B.size()) if B is Array else J.length_(B)))):
		return []
		pass
	var n = J.m_min_v([(s.get("salt") if s is Dictionary else J.g(s, "salt")), (float(B.size()) if B is Array else J.length_(B))])
	var keep = J.mc_slice(B, 0.0, n)
	var _o1 = s
	var _t2 = (J.n((_o1.get("salt") if _o1 is Dictionary else J.g(_o1, "salt"))) - J.n(n))
	if _o1 is Dictionary: _o1["salt"] = _t2
	else: J.sk(_o1, "salt", _t2)
	if not J.t((s.get("salt") if s is Dictionary else J.g(s, "salt"))):
		J.del(s, "salt")
		pass
	L_GamePlayer.tally("salted", n)
	L_GamePlayer.notify((((("Grain-salt keeps " + J.s(n)) + " dug bod") + ("ies" if J.gt(n, 1.0) else "y")) + " through the dawn."), "ok")
	return keep

static func vilGrave(sid = null):
	if not (VIL_ON is Array or VIL_ON is Dictionary or (VIL_ON and VIL_ON == VIL_ON)):
		return null
		pass
	for v in J.iter(VIL_IDS):
		if J.eq(J.g(J.gi(VILLAGES, v), "gy"), sid):
			stand(v, (-J.n(VIL_GRAVE)), "their dead raised")
			pass
		pass

static func vilFix(g = null):
	if not J.has_key(g, "vil"):
		return null
		pass
	var q = ((g.get("vil") if g is Dictionary else J.g(g, "vil")) if (J.t((g.get("vil") if g is Dictionary else J.g(g, "vil"))) and J.eq(J.typeof_((g.get("vil") if g is Dictionary else J.g(g, "vil"))), "object")) else {})
	var o = {}
	for v in J.iter(VIL_IDS):
		var x = (J.gi(q, v) if (J.t(J.gi(q, v)) and J.eq(J.typeof_(J.gi(q, v)), "object")) else {})
		var y = {"st": L_GameData.clamp_(J.m_round((J.n((x.get("st") if x is Dictionary else J.g(x, "st"))) if J.is_finite_((x.get("st") if x is Dictionary else J.g(x, "st"))) else VIL_ST0)), (-100.0), 100.0), "pop": L_GameData.clamp_(J.m_floor((J.n((x.get("pop") if x is Dictionary else J.g(x, "pop"))) if J.is_finite_((x.get("pop") if x is Dictionary else J.g(x, "pop"))) else J.g(J.gi(VILLAGES, v), "pop"))), 0.0, 999.0)}
		var f = (x.get("fav") if x is Dictionary else J.g(x, "fav"))
		if ((((f is Array or f is Dictionary or (f and f == f)) and J.eq(J.typeof_(f), "object")) and J.mc_includes(J.g(J.gi(VILLAGES, v), "favors"), (f.get("k") if f is Dictionary else J.g(f, "k")))) and J.is_finite_((f.get("w") if f is Dictionary else J.g(f, "w")))):
			if y is Dictionary: y["fav"] = {"w": J.m_max_v([0.0, J.m_floor((f.get("w") if f is Dictionary else J.g(f, "w")))]), "k": (f.get("k") if f is Dictionary else J.g(f, "k")), "done": (1.0 if J.t((f.get("done") if f is Dictionary else J.g(f, "done"))) else 0.0)}
			else: J.sk(y, "fav", {"w": J.m_max_v([0.0, J.m_floor((f.get("w") if f is Dictionary else J.g(f, "w")))]), "k": (f.get("k") if f is Dictionary else J.g(f, "k")), "done": (1.0 if J.t((f.get("done") if f is Dictionary else J.g(f, "done"))) else 0.0)})
			pass
		if (J.is_finite_((x.get("td") if x is Dictionary else J.g(x, "td"))) and J.gt((x.get("td") if x is Dictionary else J.g(x, "td")), 0.0)):
			if y is Dictionary: y["td"] = J.m_floor((x.get("td") if x is Dictionary else J.g(x, "td")))
			else: J.sk(y, "td", J.m_floor((x.get("td") if x is Dictionary else J.g(x, "td"))))
			pass
		if (J.is_finite_((x.get("cw") if x is Dictionary else J.g(x, "cw"))) and J.ge((x.get("cw") if x is Dictionary else J.g(x, "cw")), 0.0)):
			if y is Dictionary: y["cw"] = J.m_floor((x.get("cw") if x is Dictionary else J.g(x, "cw")))
			else: J.sk(y, "cw", J.m_floor((x.get("cw") if x is Dictionary else J.g(x, "cw"))))
			pass
		if (J.is_finite_((x.get("aid") if x is Dictionary else J.g(x, "aid"))) and J.ge((x.get("aid") if x is Dictionary else J.g(x, "aid")), 0.0)):
			if y is Dictionary: y["aid"] = J.m_floor((x.get("aid") if x is Dictionary else J.g(x, "aid")))
			else: J.sk(y, "aid", J.m_floor((x.get("aid") if x is Dictionary else J.g(x, "aid"))))
			pass
		if J.t((x.get("dbl") if x is Dictionary else J.g(x, "dbl"))):
			if y is Dictionary: y["dbl"] = 1.0
			else: J.sk(y, "dbl", 1.0)
			pass
		if (J.t((x.get("gone") if x is Dictionary else J.g(x, "gone"))) or J.le((y.get("pop") if y is Dictionary else J.g(y, "pop")), 0.0)):
			if y is Dictionary: y["gone"] = 1.0
			else: J.sk(y, "gone", 1.0)
			if y is Dictionary: y["pop"] = 0.0
			else: J.sk(y, "pop", 0.0)
			J.del(y, "fav")
			J.del(y, "dbl")
			pass
		J.si(o, v, y)
		pass
	if (J.is_finite_((q.get("salt") if q is Dictionary else J.g(q, "salt"))) and J.gt((q.get("salt") if q is Dictionary else J.g(q, "salt")), 0.0)):
		if o is Dictionary: o["salt"] = J.m_min_v([VIL_SALT_MAX, J.m_floor((q.get("salt") if q is Dictionary else J.g(q, "salt")))])
		else: J.sk(o, "salt", J.m_min_v([VIL_SALT_MAX, J.m_floor((q.get("salt") if q is Dictionary else J.g(q, "salt")))]))
		pass
	if (J.is_finite_((q.get("bless") if q is Dictionary else J.g(q, "bless"))) and J.gt((q.get("bless") if q is Dictionary else J.g(q, "bless")), 0.0)):
		if o is Dictionary: o["bless"] = J.m_floor((q.get("bless") if q is Dictionary else J.g(q, "bless")))
		else: J.sk(o, "bless", J.m_floor((q.get("bless") if q is Dictionary else J.g(q, "bless"))))
		pass
	if ((J.t((q.get("knight") if q is Dictionary else J.g(q, "knight"))) and J.t((o.get("aldric") if o is Dictionary else J.g(o, "aldric")))) and not J.t(J.g((o.get("aldric") if o is Dictionary else J.g(o, "aldric")), "gone"))):
		if o is Dictionary: o["knight"] = 1.0
		else: J.sk(o, "knight", 1.0)
		pass
	if g is Dictionary: g["vil"] = o
	else: J.sk(g, "vil", o)

