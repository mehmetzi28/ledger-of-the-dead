# The foes' kits: what each kind does besides striking (KITS, KIT_OF), and the echoes your own dead keep of them (ECHO).
# Plain typed GDScript since C5. Numbers in the save are floats and a field may be missing: read them with J.n and J.t.
class_name L_GameKits
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_Fx = preload("res://game/fx.gd")
const L_FxCues = preload("res://game/fx_cues.gd")
const L_GameAbbey = preload("res://game/game_abbey.gd")
const L_GameArmy = preload("res://game/game_army.gd")
const L_GameBrew = preload("res://game/game_brew.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameGarden = preload("res://game/game_garden.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameKeep = preload("res://game/game_keep.gd")
const L_GameMap = preload("res://game/game_map.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameProgression = preload("res://game/game_progression.gd")
const L_GameRivalTrials = preload("res://game/game_rival_trials.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameSiege2 = preload("res://game/game_siege2.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameSpirit = preload("res://game/game_spirit.gd")
const L_GameTurns = preload("res://game/game_turns.gd")
const L_GameWorkshop = preload("res://game/game_workshop.gd")
const L_GameWx = preload("res://game/game_wx.gd")
@warning_ignore_restore("shadowed_global_identifier")

const KIT_SHIELD := 0.15
const KIT_AMBUSH := 1.3
const KIT_THIEF := 0.1
const KIT_CALL := 0.4
const KIT_PACK := 0.1
const KIT_PACK_MAX := 3.0
const KIT_BOMB := 0.4
const KIT_SAP := 2.0
const KIT_SKIRM := 0.5
const KIT_STANCE := 0.5
const KIT_SURFACE := 1.5
const KIT_THORN := 0.15
const KIT_FRENZY := 0.15
const KIT_BANNER := 0.1
const KIT_SHIELD_CAP := 0.4
const ECHO_PACK_MAX := 3.0
const ECHO_SKIRM_AT := 0.3
const SWEEP_LV := 12.0
const SWEEP_CLEARS := 5.0
const SWEEP_XP := 0.8
static var KITS: Dictionary
static var KIT_IDS: Array
static var KIT_OF: Dictionary   # a foe's kind -> its kit; the abbey, the sieges and the roads add theirs
static var KIND_RES: Dictionary
static var ECHO: Dictionary

static func _top():
	KITS = J.data("game_kits", "KITS")
	KIT_IDS = J.keys(KITS)
	KIT_OF = J.data("game_kits", "KIT_OF")
	KIND_RES = {"Glass Sentinel": {"phys": -0.25}}
	ECHO = J.data("game_kits", "ECHO")

# ------------------------------------------------------------------ small readings
static func _num(v) -> float:   # a number that may not be set yet
	return J.n(v) if J.t(v) else 0.0

static func _alive(u: Dictionary) -> bool:
	return J.n(u.get("hp")) > 0.0

static func _run():
	return L_GameData.S.get("run")

static func _foe(id):   # the foe with this id, or null
	for o: Dictionary in _run()["enemies"]:
		if J.eq(o.get("id"), id): return o
	return null

static func _ally(key):   # the living hero or minion with this key, or null
	for a: Dictionary in L_GameRuns.allies():
		if _alive(a) and J.eq(L_GameRuns.fxKey(a), key): return a
	return null

static func _most_hurt(list: Array):   # the one with the smallest share of its HP, or null
	var out = null
	var least := INF
	for u: Dictionary in list:
		var share := J.div(J.n(u.get("hp")), J.n(u.get("maxHp")))
		if share < least:
			least = share
			out = u
	return out

static func _body_lies(o: Dictionary) -> bool:   # its corpse is there and nobody has tried to raise it
	for c: Dictionary in _run()["corpses"]:
		if J.eq(c.get("id"), "c" + J.s(o.get("id"))) and not J.t(c.get("tried")): return true
	return false

static func _say(text: String, kind: String) -> void:
	J.fcall(L_GameRuns.log_, [text, kind])

# ------------------------------------------------------------------ the foes' kits
static func kitOf(e = null):   # a foe's kit, or null (bosses, the rival, secret bosses and anything that is no foe have none)
	if not (e is Dictionary) or J.t(e.get("boss")) or J.t(e.get("rival")) or J.t(e.get("secret")) or e.get("id") == null: return null
	var k = e.get("kitO")
	if not J.t(k): k = KIT_OF.get(e.get("base"))
	return k if J.t(k) else null

static func hasKit(e = null, k = null) -> bool:
	var own = kitOf(e)
	if own == null: return false
	return own == k or J.t(e.get("kit2")) and e["kit2"] == k

static func kitNum(e = null) -> float:
	var n := J.parse_int(J.s(e.get("id")).substr(1), 10.0)
	return 0.0 if is_nan(n) else n

static func stanceOn(e = null, t = null) -> bool:   # braced this turn (every other turn, and the first under the pact)
	if not hasKit(e, "stance") or J.t(L_GameGateRules.hasSt(e, "sundered")): return false
	var turn := J.n(_run().get("turn") if t == null else t)
	return fmod(turn + kitNum(e), 2.0) == 0.0 or turn == 1.0 and J.t(L_GameProgression.pactOn("hides"))

static func kitBack(e = null) -> bool:
	return hasKit(e, "banner") or J.t(e.get("back"))

static func reachable(e = null) -> bool:
	return _alive(e) and not J.t(e.get("burrow"))

static func otherBanner(e = null) -> bool:
	var r = _run()
	if not J.t(r): return false
	for o: Dictionary in r["enemies"]:
		if _alive(o) and not is_same(o, e) and hasKit(o, "banner"): return true
	return false

static func packN(e = null) -> float:
	var n := 0.0
	for o: Dictionary in _run()["enemies"]:
		if _alive(o) and not is_same(o, e): n += 1.0
	return minf(KIT_PACK_MAX, n)

static func kitAtk(e = null, it = null) -> float:   # what its kit makes of a foe's blow
	var k := 1.0
	if hasKit(e, "pack"): k *= 1.0 + KIT_PACK * packN(e)
	if hasKit(e, "frenzy") and J.t(e.get("fz")): k *= 1.0 + KIT_FRENZY * J.n(e["fz"])
	if otherBanner(e): k *= 1.0 + KIT_BANNER
	if J.t(it):
		if J.t(it.get("amb")): k *= 1.0 + (KIT_AMBUSH - 1.0) * J.n(L_GameWx.wxAmbush())
		if J.t(it.get("sf")): k *= KIT_SURFACE
	return k * J.n(L_GameSiege2.sermonK())

static func kitTaken(e = null, d = null) -> float:   # what its kit leaves of the damage to a foe
	var n := J.n(d)
	if stanceOn(e): n = J.m_round(n * KIT_STANCE)
	if otherBanner(e): n = J.m_round(n * (1.0 - KIT_BANNER))
	return n

static func kitIntent(e = null, k = null, T_ = null, alive = null):   # what its kit makes it want to do on turn T_, or null
	var K = kitOf(e)
	if K == null: return null
	var ab = L_GameAbbey.abbeyIntent(e, K, T_, alive)
	if J.t(ab): return ab
	var turn := J.n(T_)
	var now = e.get("it") if J.eq(k, "it2") else null   # planning a second blow: what the first one is
	match K:
		"burrow":
			if J.t(e.get("burrow")) or J.t(now) and J.eq(now.get("k"), "burrow"): return {"sf": 1.0}
			if fmod(turn, 3.0) == 0.0: return {"k": "burrow"}
		"shield":
			if fmod(turn, 2.0) == 0.0:
				var f = _most_hurt(L_GameRuns.liveFoes().filter(func(o): return not J.n(o.get("shield")) >= J.n(o.get("maxHp")) * KIT_SHIELD_CAP))
				if f != null: return {"k": "shield", "t": f.get("id")}
		"marker":
			if fmod(turn, 3.0) == 1.0:
				var big = null
				for a: Dictionary in alive:
					if not J.eq(a.get("id"), "p") and (big == null or J.n(a.get("maxHp")) > J.n(big.get("maxHp"))): big = a
				if big != null: return {"k": "mark", "t": L_GameRuns.fxKey(big)}
		"purify":
			var worst = null
			var most := 1.0
			for o: Dictionary in L_GameRuns.liveFoes():
				if woundN(o) > most:
					most = woundN(o)
					worst = o
			if worst != null: return {"k": "cleanse", "t": worst.get("id")}
		"call":
			var c = callable() if not J.t(e.get("gcU")) else null
			if c != null: return {"k": "call", "t": c.get("id")}
		"ambush":
			if not J.t(e.get("ambU")) and not (J.t(now) and J.t(now.get("amb"))): return {"amb": 1.0}
	return null

static func woundN(o = null) -> float:   # how many wounds and conditions it carries
	var n := 0.0
	if J.t(o.get("dots")): n += o["dots"].size()
	if J.t(o.get("st")):
		for k in o["st"]:
			if J.n(o["st"][k]) > 0.0: n += 1.0
	return n

static func callable():   # the fallen foe a gravecaller can call back, or null
	for o: Dictionary in _run()["enemies"]:
		if J.t(o.get("dead")) and not J.t(o.get("boss")) and not J.t(o.get("rival")) and not J.t(o.get("risen")) and not J.t(o.get("split")) and _body_lies(o): return o
	return null

static func kitIntentOk(_e = null, it = null):   # can it still do what it meant to? null when that is no kit's move
	match it.get("k"):
		"shield", "cleanse":
			var f = _foe(it.get("t"))
			return f != null and _alive(f)
		"call":
			var f = _foe(it.get("t"))
			return f != null and J.t(f.get("dead")) and not J.t(f.get("risen")) and _body_lies(f)
		"mark": return _ally(it.get("t")) != null
		"burrow": return true
		"read": return J.t(L_GameAbbey.readable())
	return null

const ACT_KIT := {"shield": "shield", "mark": "marker", "cleanse": "purify", "call": "call", "burrow": "burrow"}

static func kitAct(e = null, it = null) -> bool:   # a foe's kit move; false when `it` is none
	if J.t(L_GameAbbey.abbeyKitAct(e, it)): return true
	var k = it.get("k")
	if not ACT_KIT.has(k): return false
	var r: Dictionary = _run()
	var name := J.s(e.get("name"))
	var on = e   # who the move is seen on
	if k == "shield" or k == "cleanse": on = _foe(it.get("t"))
	elif k == "mark":
		on = null
		for a: Dictionary in L_GameRuns.allies():
			if on == null and J.eq(L_GameRuns.fxKey(a), it.get("t")): on = a
	if on != null: L_Fx.fxe("kit", on, {"k": ACT_KIT[k]})
	match k:
		"shield":
			if on == null or not _alive(on): return true
			var cap := J.m_round(J.n(on.get("maxHp")) * KIT_SHIELD_CAP)
			on["shield"] = minf(cap, _num(on.get("shield")) + J.m_round(J.n(e.get("maxHp")) * KIT_SHIELD * L_GameTurns.weary()))
			L_Fx.fxe("ward", on)
			_say(name + " raises a shield over " + ("itself" if is_same(on, e) else J.s(on.get("name"))) + ".", "bad")
		"mark":
			var tg = _ally(it.get("t"))
			if tg != null:
				r["mk"] = {"t": it.get("t"), "turn": J.n(r.get("turn")) + 1.0}
				_say(name + " marks " + J.s(L_GameRuns.nameOf(tg)) + ": next turn every foe that can reach it strikes it.", "bad")
		"cleanse":
			if on != null and _alive(on):
				on.erase("dots")
				on.erase("st")
				_say(name + " cleanses " + ("itself" if is_same(on, e) else J.s(on.get("name"))) + " of every wound and condition.", "bad")
		"call":
			var f = _foe(it.get("t"))
			if f != null and J.t(f.get("dead")) and not J.t(f.get("risen")): _call_back(e, f)
		"burrow":
			e["burrow"] = 1.0
			if J.eq(r.get("target"), e.get("id")):   # your target is out of reach: the first foe that is not
				for o: Dictionary in L_GameRuns.liveFoes():
					if reachable(o):
						r["target"] = o.get("id")
						break
			_say(name + " burrows out of reach.", "bad")
	return true

static func _call_back(e: Dictionary, f: Dictionary) -> void:
	var r: Dictionary = _run()
	f["dead"] = false
	f["risen"] = 1.0
	f["hp"] = maxf(1.0, J.m_round(J.n(f.get("maxHp")) * KIT_CALL))
	for k in ["cd", "dots", "st", "stun"]: f.erase(k)
	f["shield"] = 0.0
	r["corpses"] = r["corpses"].filter(func(c): return not J.eq(c.get("id"), "c" + J.s(f.get("id"))))
	e["gcU"] = 1.0
	L_Fx.fxe("raise", f)
	_say(J.s(e.get("name")) + " calls " + J.s(f.get("name")) + " back up at " + J.s(f["hp"]) + " HP.", "bad")

static func kitDeath(e = null) -> void:
	var r: Dictionary = _run()
	if J.t(r.get("sweep")): return
	if hasKit(e, "call") and not J.t(e.get("gcU")): L_GamePlayer.tally("gcBane")
	L_GameAbbey.abbeyKitDeath(e)
	if hasKit(e, "bomb"):
		if J.eq(e.get("cd"), "preserved") or J.eq(e.get("cd"), "clean") or J.eq(e.get("lt"), "frost"):
			L_GamePlayer.tally("defused")
			_say(J.s(e.get("name")) + " falls without bursting.", "ok")
		else: bomb(e)
	for o: Dictionary in r["enemies"]:
		if not is_same(o, e) and _alive(o) and hasKit(o, "frenzy"): o["fz"] = _num(o.get("fz")) + 1.0
	if J.t(e.get("lt")) and J.n(L_GameData.foeRes(e, e["lt"])) < 0.0: L_GamePlayer.tally("weakK")

static func bomb(e = null) -> void:
	if J.t(_run().get("sweep")): return
	var d := maxf(1.0, J.m_round(J.n(e.get("atk")) * KIT_BOMB * J.n(L_GameSpirit.soBomb())))
	var hit := false
	for a: Dictionary in L_GameTurns.field():
		if not _alive(a) or not J.eq(L_GameGateRules.rowOf(a), "f"): continue
		L_GameRuns.hurtAlly(a, d, "fire")
		L_Fx.fxe("hurt", a, {"fire": 1.0})
		hit = true
		if not _alive(a): _say(J.s(a.get("nick")) + " is down.", "bad")
	_say(J.s(e.get("name")) + " bursts in fire" + (" over your front row, " + J.s(d) + " to each" if hit else ", but no one stands in front") + ".", "bad")

static func kitOnHit(e = null, tg = null) -> String:
	if not hasKit(e, "thief") or not J.eq(tg.get("id"), "p"): return ""
	var you: Dictionary = L_GameData.S["player"]
	var m := minf(J.n(you.get("mana")), J.m_round(J.n(L_GamePlayer.pMana()) * KIT_THIEF * J.n(L_GameSpirit.soDrain())))
	if not m > 0.0: return ""
	you["mana"] = J.n(you["mana"]) - m
	return ", " + J.s(m) + " mana stolen"

static func kitHurt(e = null) -> void:
	if hasKit(e, "skirm") and _alive(e) and J.n(e["hp"]) < J.n(e.get("maxHp")) * KIT_SKIRM and not J.t(e.get("back")):
		e["back"] = 1.0
		L_Fx.fxe("kit", e, {"k": "skirm"})
		_say(J.s(e.get("name")) + " steps back out of reach.", "bad")

static func kitReflect(e = null, m = null, d = null) -> String:
	if not hasKit(e, "thorns") or not J.t(L_GameGateRules.MELEE.get(m.get("role"))) or not _alive(m): return ""
	var t := maxf(1.0, J.m_round(J.n(d) * KIT_THORN))
	L_GameRuns.hurtAlly(m, t, "phys")
	return ", and the thorns bite back for " + J.s(t)

static func kitSeen(list = null) -> void:
	for e in list:
		var k = kitOf(e)
		if k != null and not J.t(L_GamePlayer.T_("ks_" + k)): L_GamePlayer.tally("ks_" + k)

static func kitState(e = null):   # where its kit stands now, in a few words
	var K = kitOf(e)
	if K == null or not J.t(_run()): return ""
	match K:
		"unwritten", "recite": return L_GameAbbey.abbeyKitState(e, K)
		"stance": return "Braced: takes 50% less this turn" if stanceOn(e) else "Open this turn"
		"burrow": return "Burrowed: out of reach" if J.t(e.get("burrow")) else "Burrows every third turn"
		"call": return "Call spent" if J.t(e.get("gcU")) else "Can call one body back"
		"ambush": return "Ambush spent" if J.t(e.get("ambU")) else "Ambush ready"
		"pack":
			var n := packN(e)
			return "+" + J.s(J.m_round(KIT_PACK * n * 100.0)) + "% from the pack" if n > 0.0 else "Alone"
		"frenzy": return "+" + J.s(J.m_round(KIT_FRENZY * J.n(e["fz"]) * 100.0)) + "% from the fallen" if J.t(e.get("fz")) else "Not yet frenzied"
		"skirm": return "Stepped back" if J.t(e.get("back")) else "Steps back below half HP"
	return ""

static func kitChip(e = null) -> String:   # a foe's kit on its card, as much of it as you know
	var K = kitOf(e)
	if K == null or not _alive(e): return ""
	var lv := J.n(L_GameGateRules.knowLv(e))
	if lv < 1.0:
		return " &middot; <span class=\"kit unk\" title=\"It has a kit you have not learned. Study its kind to read it.\">Kit ?</span>" + kit2Chip(e)
	var kit: Dictionary = KITS[K]
	var tip := J.s(kit.get("rule")) + (" Answer: " + J.s(kit.get("ans")) if lv >= 4.0 else "")
	var st := J.s(kitState(e)) if lv >= 2.0 else ""
	return " &middot; <span class=\"kit\" title=\"" + tip + "\">" + J.s(L_FxCues.kitGlyph(K)) + J.s(kit.get("name")) + "</span>" + (" <span class=\"kit-st\">" + st + "</span>" if st != "" else "") + kit2Chip(e)

static func kit2Chip(e = null) -> String:
	var kit = KITS.get(e.get("kit2")) if J.t(e.get("kit2")) else null
	if kit == null: return ""
	return " &middot; <span class=\"kit kit2\" title=\"Kits Plus: " + J.s(kit.get("rule")) + "\">+ " + J.s(kit.get("name")) + "</span>"

# ------------------------------------------------------------------ the echoes: what your own dead keep of a kit
static func echoV(m = null, k = null) -> float:   # how strongly m echoes kit k (undone, a charm, a consort, a crown beside it, a graft)
	if not J.t(m) or J.eq(m.get("id"), "p"): return 0.0
	var v := 1.0 if KIT_OF.get(m.get("kind")) == k and J.t(L_GameSkillsMarket.hasTrait(m, "undone")) else 0.0
	var ch = m.get("charm")
	if J.t(ch) and J.eq(ch.get("k"), k): v = maxf(v, J.n(L_GameArmy.charmV(ch)))
	if J.t(L_GameWorkshop.consEchoK(m, k)): v = maxf(v, 1.0)
	elif v == 0.0: v = J.n(L_GameWorkshop.crownV(m, k))
	return maxf(v, J.n(L_GameGarden.graftV(m, k)))

static func _best_echo(k: String, but) -> float:   # the strongest echo of kit k among your standing dead, `but` left out
	var v := 0.0
	for o: Dictionary in L_GameTurns.field():
		if _alive(o) and not is_same(o, but): v = maxf(v, echoV(o, k))
	return v

static func echoKits(m = null) -> Array:   # every kit m echoes
	if not J.t(m) or J.eq(m.get("id"), "p"): return []
	var all := []
	if J.t(L_GameSkillsMarket.hasTrait(m, "undone")): all.append(KIT_OF.get(m.get("kind")))
	if J.t(m.get("charm")) and KITS.has(m["charm"].get("k")): all.append(m["charm"]["k"])
	all.append_array(L_GameWorkshop.consKits(m))
	all.append_array(L_GameWorkshop.crownKits(m))
	all.append_array(L_GameGarden.graftKits(m))
	var out := []
	for k in all:
		if echoTxt(k) != "" and not out.has(k): out.append(k)   # only kits that have an echo (not the abbey's Unwritten or Recitation)
	return out

static func echoDmg(m = null, tg = null) -> float:   # what the echoes make of a minion's blow
	var S: Dictionary = L_GameData.S
	var r = S.get("run")
	var k := 1.0
	var v := echoV(m, "pack")
	if v != 0.0:
		var n := 0.0
		for o: Dictionary in L_GameTurns.field():
			if _alive(o) and not is_same(o, m) and J.eq(o.get("rankI"), m.get("rankI")): n += 1.0
		k *= 1.0 + ECHO["pack"] * v * minf(ECHO_PACK_MAX, n)
	v = echoV(m, "frenzy")
	if v != 0.0:
		var fallen := 0.0
		for o: Dictionary in r["enemies"]:
			if J.t(o.get("dead")): fallen += 1.0
		k *= 1.0 + ECHO["frenzy"] * v * fallen
	v = echoV(m, "ambush")
	if v != 0.0 and not J.t(m.get("amU")):
		m["amU"] = 1.0
		k *= 1.0 + ECHO["ambush"] * v
	v = _best_echo("banner", m)
	if v != 0.0: k *= 1.0 + ECHO["banner"] * v
	if J.t(tg) and tg.get("mkd") != null and J.n(tg["mkd"]) >= J.n(r.get("turn")):
		k *= 1.0 + ECHO["marker"] * (J.n(tg["mkv"]) if J.t(tg.get("mkv")) else 1.0)
	return k

static func echoHit(m = null, tg = null) -> String:   # what the echoes do with a hit, in words for the log
	var S: Dictionary = L_GameData.S
	var x := ""
	var v := echoV(m, "marker")
	if v != 0.0 and not J.t(m.get("mkU")) and _alive(tg):
		m["mkU"] = 1.0
		tg["mkd"] = J.n(S["run"].get("turn")) + 1.0
		tg["mkv"] = v
		x += " and marks it"
	v = echoV(m, "thief")
	if v != 0.0:
		var you: Dictionary = S["player"]
		you["mana"] = minf(J.n(L_GamePlayer.pMana()), J.n(you.get("mana")) + J.m_round(ECHO["thief"] * v))
	v = echoV(m, "sapper")
	if v != 0.0 and J.n(tg.get("shield")) > 0.0:
		var s := J.m_round(J.n(tg["shield"]) * minf(1.0, ECHO["sapper"] * v))
		tg["shield"] = J.n(tg["shield"]) - s
		if s != 0.0: x += " and tears " + J.s(s) + " shield off"
	v = echoV(m, "hexer")
	if v != 0.0 and _alive(tg):
		m["hxN"] = _num(m.get("hxN")) + 1.0
		if m["hxN"] >= maxf(1.0, J.m_round(ECHO["hexer"] / v)):
			m["hxN"] = 0.0
			if J.t(L_GameGateRules.addSt(tg, "hexed", 2.0)): x += " and hexes it"
	return x

static func echoDr(a = null, d = null) -> float:   # what the echoes leave of the damage to one of yours
	var n := J.n(d)
	var r = _run()
	var v := echoV(a, "stance")
	if v != 0.0 and J.t(r) and fmod(J.n(r.get("turn")), 2.0) == 0.0: n = _less(n, minf(0.6, ECHO["stance"] * v))
	v = echoV(a, "skirm")
	if v != 0.0 and J.n(a.get("hp")) < J.n(a.get("maxHp")) * ECHO_SKIRM_AT: n = _less(n, minf(0.6, ECHO["skirm"] * v))
	v = echoV(a, "burrow")
	if v != 0.0 and J.t(r) and J.n(r.get("turn")) == 1.0: n = _less(n, minf(0.75, ECHO["burrow"] * v))
	return n

static func _less(d: float, share: float) -> float:
	return maxf(1.0, J.m_round(d * (1.0 - share)))

static func echoThorns(e = null, tg = null, d = null) -> String:
	var v := echoV(tg, "thorns")
	if v == 0.0 or not _alive(e) or not (J.t(L_GameGateRules.MELEE.get(e.get("role"))) or J.t(e.get("boss"))): return ""
	var t := maxf(1.0, J.m_round(J.n(d) * ECHO["thorns"] * v))
	L_GameRuns.hurtFoe(e, t, "phys")
	return ", " + J.s(t) + " bitten back"

static func echoCall(a = null) -> bool:   # once a room a fallen minion gets up again
	var r = _run()
	if not J.t(r) or J.eq(a.get("id"), "p") or _alive(a) or J.eq(r.get("gcR"), r.get("room")): return false
	var v := _best_echo("call", a)
	if v == 0.0: return false
	r["gcR"] = r.get("room")
	a["hp"] = maxf(1.0, J.m_round(J.n(a.get("maxHp")) * ECHO["call"] * v))
	_say(J.s(a.get("nick")) + " is called back up at " + J.s(a["hp"]) + " HP by a gravecaller's echo.", "ok")
	return true

static func echoBomb(a = null) -> void:
	var v := echoV(a, "bomb")
	if v == 0.0 or not J.t(_run()) or not J.eq(L_GameData.S.get("mode"), "battle"): return
	var d := maxf(1.0, J.m_round(J.n(a.get("maxHp")) * ECHO["bomb"] * v))
	for o in L_GameRuns.liveFoes(): L_GameRuns.hurtFoe(o, d, "fire")
	_say(J.s(a.get("nick")) + " bursts as it falls: " + J.s(d) + " fire on every foe.", "ok")

static func echoTurn() -> void:   # at the end of a turn
	var army: Array = L_GameTurns.field()
	for m: Dictionary in army:
		if not _alive(m) or not J.t(m.get("st")) or echoV(m, "purify") == 0.0: continue
		for k in m["st"]:
			if J.n(m["st"][k]) > 0.0:
				m["st"].erase(k)
				break
	if fmod(J.n(_run().get("turn")), 2.0) != 0.0: return
	for m: Dictionary in army:
		if not _alive(m): continue
		var v := echoV(m, "shield")
		if v == 0.0: continue
		var t = _most_hurt(army.filter(_alive))
		if t != null: t["mw"] = maxf(_num(t.get("mw")), minf(J.m_round(J.n(t.get("maxHp")) * 0.3), _num(t.get("mw")) + J.m_round(J.n(m.get("maxHp")) * ECHO["shield"] * v)))

static func echoRoom() -> void:
	for m: Dictionary in L_GameData.S["army"]:
		m.erase("mkU")
		m.erase("amU")
	L_GameArmy.mfRoom()
	L_GameKeep.room()

const ECHO_TXT := {
	"shield": "Every second turn it wards your most hurt minion for 9% of its own max HP.",
	"pack": "+6% damage for every other minion of its gate in your army, up to +18%.",
	"stance": "Takes 30% less damage every other turn.",
	"thorns": "Reflects 9% of melee damage it takes.",
	"frenzy": "+9% damage for every foe fallen this fight.",
	"banner": "Your other minions deal 6% more while it stands.",
	"marker": "Its first hit each fight marks the target: your minions deal 15% more to it for 2 turns.",
	"call": "Once a room, the first of your minions to fall gets up at 25% HP.",
	"ambush": "Its first blow each fight deals 30% more.",
	"thief": "Each of its hits gives you 1 mana.",
	"bomb": "When it falls it bursts for 30% of its max HP as fire on every foe.",
	"sapper": "Its hits tear half of a foe's shield away.",
	"skirm": "Below 30% HP it takes 30% less damage.",
	"hexer": "Every third hit hexes the target for 2 turns.",
	"purify": "At the end of each turn it sheds one condition.",
	"burrow": "Takes 50% less damage on the first turn of each fight.",
}

static func echoTxt(k = null) -> String:   # a kit with no echo (the abbey's Unwritten and Recitation) reads as none
	return L_GameKeep.says(k) if L_GameKeep.THINGS.has(k) else ECHO_TXT.get(k, "")

# ------------------------------------------------------------------ sweeping a gate far below you
static func sweepOk(di = null) -> bool:
	var S = L_GameData.S
	if not J.t(S) or not J.eq(S.get("mode"), "town") or not J.n(S.get("watches")) > 0.0: return false
	var cleared = J.g(S.get("ti"), "clr") if J.t(S.get("ti")) else null
	if not J.t(cleared) or not J.t(J.gi(cleared, di)): return false
	if not J.n(L_GamePlayer.T_("clrN" + J.s(di))) >= SWEEP_CLEARS or J.t(L_GameGateRules.heatOf(di)) or J.t(L_GameGateRules.gateMod(di)): return false
	if not J.n(S["player"].get("lvl")) >= J.n(L_GameData.gateRec(di)) + SWEEP_LV or J.t(L_GameRivalTrials.rivalHere(di)): return false
	return J.t(L_GameMap.mapCan(L_GameMap.gateNode(di)))

static func sweep(di = null) -> bool:
	if not sweepOk(di): return false
	var S: Dictionary = L_GameData.S
	L_GameBrew.PREP_SKIP = true
	var xs = J.exc_save()
	L_GameRuns.startRun(di)
	L_GameBrew.PREP_SKIP = false
	J.exc_restore(xs)
	var r: Dictionary = S["run"]
	r["sweep"] = 1.0
	r["hurt"] = true
	r["swSp"] = []   # the spoils of every room
	L_GamePlayer.tally("sweeps")
	for _room in 20:
		for e: Dictionary in r["enemies"]:
			if J.t(e.get("secret")) or J.t(e.get("rival")):
				r["sweepStop"] = 1.0
				r.erase("sweep")
				L_GamePlayer.notify("The sweep stops at the boss room: " + J.s(e.get("name")) + " waits there. Fight it.", "bad")
				return true
		if J.eq(S.get("mode"), "battle"):
			for _wave in 10:
				var foes: Array = L_GameRuns.liveFoes()
				if foes.is_empty(): break
				for e: Dictionary in foes:
					e["lt"] = null
					e["hp"] = 0.0
				L_GameRuns.checkDeaths()
			L_GameRuns.roomWon()
			r["swSp"].append_array(J.to_array(r.get("spoils")))
			r["spoils"] = []
		r["corpses"] = []
		r["event"] = null
		S["mode"] = "raise"
		if J.t(r.get("cleared")): break
		var doors = r.get("doors")
		var way = "fight"
		if J.t(doors) and not doors.has("fight"): way = "elite" if doors.has("elite") else doors[0]
		if not J.t(L_GameRuns.descend(way)): break
	r["spoils"] = r["swSp"]
	S["mode"] = "raise"
	return true
