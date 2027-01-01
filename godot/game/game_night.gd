class_name L_GameNight
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameBoard = preload("res://game/game_board.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameGuide = preload("res://game/game_guide.gd")
const L_GameLastPage = preload("res://game/game_last_page.gd")
const L_GameMakes = preload("res://game/game_makes.gd")
const L_GameNights = preload("res://game/game_nights.gd")
const L_GamePack = preload("res://game/game_pack.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GamePlaylog = preload("res://game/game_playlog.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameTale = preload("res://game/game_tale.gd")
const L_GameTurns = preload("res://game/game_turns.gd")
const L_Inside = preload("res://game/inside.gd")
const L_Scenes = preload("res://game/scenes.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
@warning_ignore_restore("shadowed_global_identifier")
## A night in a gate (scripts/night.gd), the rules' side of it: a ready-made necromancer and four
## named dead, and the fights of the night. The fights are the game's own; the night walks, burns and hides elsewhere
## (scripts/night_rules.gd). It plays in a game of its own that is never written to disk, and what the rules remember
## outside a save (the play log) is put back when it ends.

const LVL := 9.0
const STATS := {"strength": 8.0, "constitution": 20.0, "intelligence": 10.0, "will": 14.0}
const SKILLS := {"spear": 2.0, "mend": 1.0, "curse": 1.0}
## A late gate's trial is played by a later necromancer, whose numbers have grown apart from a foe's own: gate -> the
## hero, what they wear and what it adds, the level of the dead, and how much more of a foe there is.
const LATE := {5: {"lvl": 30.0, "stats": {"strength": 70.0, "constitution": 170.0, "intelligence": 60.0, "will": 40.0}, "skills": {"spear": 4.0, "mend": 3.0, "curse": 3.0}, "dead": 5.0, "foes": 1.0},
	6: {"lvl": 48.0, "stats": {"strength": 37.0, "constitution": 71.0, "intelligence": 71.0, "will": 38.0}, "skills": {"spear": 3.0, "mend": 3.0, "curse": 3.0},
	"wears": {"weapon": ["r1", []], "armor": ["r2", [["hp", 28000.0], ["ward", 9000.0]]], "relic": ["r3", [["siph", 5000.0]]]}, "dead": 40.0, "foes": 4.0}}
const FOE_HP := 1.0   # the night's fights are few, small and long: its foes stand longer than a gate's
const FOE_ATK := 1.0
## name -> [role, health, blows], as the gate's own table has them
const KINDS := {"Skeleton Guard": ["vanguard", 1.3, 0.9], "Crypt Ghoul": ["striker", 0.95, 1.25], "Drowned Priest": ["mender", 0.8, 0.8],
	"Tunnel Rat": ["striker", 0.85, 1.1], "Crypt Legionnaire": ["vanguard", 1.4, 1.1], "Warren Bandit": ["striker", 0.85, 1.1], "Tannery Brute": ["vanguard", 1.3, 0.9],
	"Ash Husk": ["vanguard", 1.35, 0.85], "Barrow Wight": ["striker", 0.9, 1.3], "Pyre Witch": ["mender", 0.8, 0.8],
	"Stone Gargoyle": ["vanguard", 1.4, 0.9], "Nave Stalker": ["striker", 0.9, 1.3], "Hollow Chorister": ["mender", 0.8, 0.8],
	"Thorn Troll": ["vanguard", 1.45, 0.9], "Rust Knight": ["striker", 0.95, 1.3], "Sap Weaver": ["mender", 0.8, 0.8],
	"Throne Guard": ["vanguard", 1.4, 0.9], "Ash Revenant": ["striker", 0.95, 1.3], "Whisper Choir": ["mender", 0.8, 0.8],
	"Plague-Year Mourner": ["vanguard", 1.4, 0.9], "Drowned Novice": ["striker", 0.95, 1.3], "Chained Lector": ["vanguard", 1.35, 0.95], "Ink Wraith": ["reaper", 1.0, 1.15], "Weeping Unnamed": ["reaper", 1.0, 1.1]}
## Those a gate's own calls to its side, as shares of their kind's health and blows; a gate that is not here calls them as its runs do.
const CALLED := {4: [0.2, 0.45], 5: [0.3, 0.5], 6: [0.25, 0.6]}
## The ready-made party of the trial is far below a deep gate: what its foes keep of their health, and the gate's own.
const TRIAL := {4: [0.65, 0.2]}

static var on := false
static var real := false   # in your own game (L_GameNights), not the trial of the title screen
static var di := 1.0    # the gate it is played in
static var dead := {}   # the night's name for one of yours -> the minion
static var out := {}    # how the last fight went: {how: won, fled or fell, turns}
static var _log := {}   # the play log as it was before the night; night: this one's own record, for that log
static var _fight := {}   # the fight being fought, for the play log: {t0, foes, boss}


static func begin(who: Array, gate := 1.0) -> void:
	real = false
	di = gate
	if not on:
		_log = {"p": L_GamePlaylog.plogLoad(), "d": L_GamePlaylog.PLOG_DIRTY, "r": L_GamePlaylog.PLOG_RUN, "title": L_UiIcons.ui.get("title")}
	var logs: bool = L_GamePlaylog.plogOn() if not on else _log.has("night")
	on = true
	L_GamePlaylog.PLOG = L_GamePlaylog.plogBlank()
	L_GamePlaylog.PLOG_RUN = null
	L_GamePlayer.newGame()
	L_UiIcons.ui["title"] = false
	var S_: Dictionary = L_GameData.S
	S_["notices"] = []
	S_["firstRaise"] = 0.0
	S_["day"] = 1.0
	L_GameGuide.intro_done(false)
	var P_: Dictionary = S_.player
	var h: Dictionary = LATE.get(int(gate), {"lvl": LVL, "stats": STATS, "skills": SKILLS})
	P_["lvl"] = h.lvl
	P_["pts"] = 0.0
	P_["stats"] = h.stats.duplicate()
	P_["skills"] = h.skills.duplicate()
	S_["belt"] = {"hp": 1.0, "mp": 1.0}
	if h.has("wears"):
		for slot in h.wears:
			S_.equip[slot] = {"u": 1.0, "id": h.wears[slot][0], "ro": h.wears[slot][1].duplicate(true)}
	dead = {}
	out = {}
	for w in who:
		join(w)
	S_["army"] = dead.values()
	L_GamePlayer.syncArmy()
	for m in dead.values():
		m["hp"] = m.maxHp
	L_GamePlayer.cmdSync()   # as every fight will count it
	P_["hp"] = L_GamePlayer.pMax()
	P_["mana"] = L_GamePlayer.pMana()
	if logs:
		_log["night"] = L_GamePlaylog.night_new("trial", gate, 0.0, dead.values())
		_log.night["trial"] = 1.0
		L_GamePlaylog.night_add(_log.p, _log.night)


## Someone comes to your side: {id, n, k, lvl, elite}.
static func join(w: Dictionary) -> void:
	var S_: Dictionary = L_GameData.S
	var kind: Array = KINDS[str(w.k)]
	S_["uid"] = J.n(S_.uid) + 1.0
	var lvl := float(w.get("lvl", _late("dead", 5.0)))
	var m := {"uid": S_.uid, "armed": false, "eq": null, "nick": str(w.n), "name": str(w.k), "kind": str(w.k), "role": kind[0], "rankI": di,
		"lvl": lvl, "lvl0": lvl, "xp": 0.0, "boss": false, "elite": bool(w.get("elite", false)), "hf": kind[1], "af": kind[2], "hp": 1.0, "maxHp": null, "atk": 0.0,
		"stage": 0.0, "traits": []}
	L_GamePlayer.syncMinion(m)
	m["hp"] = J.m_ceil(m.maxHp * float(w.get("hp", 1.0)))
	dead[str(w.id)] = m


## A fight: foes [{k, lvl, elite, hp, atk}], party the names who stand with you; boss: the gate's own, as strong as it says.
static func fight(foes: Array, party: Array, boss = null) -> void:
	var S_: Dictionary = L_GameData.S
	var r_ = L_GameNights.run_for([]) if real else null
	_fight = {"t0": Time.get_ticks_msec(), "foes": foes.size() + (1 if boss is Dictionary else 0), "boss": boss is Dictionary}
	S_["army"] = party.filter(func(id): return dead.has(str(id))).map(func(id): return dead[str(id)])
	L_GamePlayer.syncArmy()
	out = {}
	var list := []
	if boss is Dictionary:
		var b: Dictionary = L_GameRuns.makeEnemy(di, float(boss.lvl), true)
		_scale(b, float(boss.get("hp", 1.0)) * _late("foes", 1.0), float(boss.get("atk", 1.0)) * _late("foes", 1.0))
		if real:
			L_GameNights.grown(b, L_GameNights.BOSS_ABOVE[str(boss.id)], str(boss.id))
		else:
			_scale(b, TRIAL.get(int(di), [1.0, 1.0])[1], 1.0)
		list.append(b)
	for f in foes:
		list.append(_foe(f))
	var kind := ["room"]   # for L_GameTurns.weigh
	if boss is Dictionary: kind[0] = "weak" if str(boss.get("id")) == "weak" else "boss"
	elif foes.any(func(f): return f.get("elite", false)): kind[0] = "elite"
	if not real and di == 1.0:   # and how much its foes have: a rat less than a guard, and powder takes half of it
		kind.append(foes.reduce(func(n, f): return n + float(f.get("hp", 1.0)), 0.0) / foes.size() if not foes.is_empty() else 1.0)
	if real:
		r_.pre["fight"] = list
		r_["weigh"] = kind
		S_["run"] = r_
		S_["mode"] = "battle"
		L_GameRuns.spawnRoom()
		return
	S_["watches"] = 3.0
	S_["run"] = {"di": di, "room": 1.0, "rooms": 9.0, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0,
		"fx": {}, "kills": 0.0, "raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null,
		"heat": 0.0, "roomKind": "fight", "pre": {"fight": list}, "night": true}
	S_["mode"] = "battle"
	S_.run["weigh"] = kind
	L_GameRuns.spawnRoom()


static func _foe(f: Dictionary) -> Dictionary:
	var S_: Dictionary = L_GameData.S
	var kind: Array = KINDS[str(f.k)]
	var lvl := float(f.get("lvl", _late("dead", 5.0)))
	var elite := bool(f.get("elite", false))
	var s: Dictionary = L_GameMakes.foe(L_GamePlayer.mobStats(di, lvl, kind[1], kind[2], false, elite), L_GameMakes.gate_k(di))
	S_["uid"] = J.n(S_.uid) + 1.0
	var e := {"id": "e" + J.s(S_.uid), "name": str(f.get("n", f.k)), "base": str(f.k), "role": kind[0], "rankI": di, "lvl": lvl, "hf": kind[1], "af": kind[2],
		"boss": false, "elite": elite, "maxHp": s.hp, "hp": s.hp, "atk": s.atk, "dead": false}
	_scale(e, _late("foes", FOE_HP) * float(f.get("hp", 1.0)), _late("foes", FOE_ATK) * float(f.get("atk", 1.0)))
	if real:
		L_GameNights.grown(e)
	else:
		_scale(e, TRIAL.get(int(di), [1.0, 1.0])[0], 1.0)
	return e


static func _late(k: String, or_: float) -> float:
	return LATE[int(di)][k] if LATE.has(int(di)) else or_


## Someone the gate's own calls into a fight: no stronger than the others who fight you here.
static func called(e: Dictionary) -> void:
	if not CALLED.has(int(di)):
		return
	var lvl := _late("dead", 5.0)
	var s: Dictionary = L_GameMakes.foe(L_GamePlayer.mobStats(di, lvl, e.hf, e.af, false, false), L_GameMakes.gate_k(di))
	e["lvl"] = lvl
	e["maxHp"] = s.hp
	e["atk"] = s.atk
	_scale(e, CALLED[int(di)][0] * _late("foes", 1.0), CALLED[int(di)][1] * _late("foes", 1.0))
	if real:
		L_GameNights.grown(e)


static func _scale(e: Dictionary, hp: float, atk: float) -> void:
	e["maxHp"] = J.m_round(J.n(e.maxHp) * hp)
	e["hp"] = e.maxHp
	e["atk"] = J.m_max_v([1.0, J.m_round(J.n(e.atk) * atk)])


## The fight is over (from roomWon, defeat, or the Flee sign): back to the walk. No gold, no levels, no doors.
static func over(how: String) -> void:
	var S_: Dictionary = L_GameData.S
	var r = S_.get("run")
	var turns := J.n(r.turn) if r is Dictionary else 0.0
	out = {"how": how, "turns": turns * (L_GameTurns.BURN if L_GameTurns.on else 1.0)}
	var rec = L_GamePlaylog.plogNight() if real else _log.get("night")
	if rec is Dictionary and not _fight.is_empty():
		L_GamePlaylog.night_fight(rec, how, turns, roundf((Time.get_ticks_msec() - _fight.t0) / 1000.0), _fight.foes, _fight.boss, r.get("blow") if r is Dictionary else null)
	_fight = {}
	for a in [S_.player] + S_.army: L_GameGateRules.clearAll(a)   # as between any two rooms: wounds stay, what was cast is over
	S_.player["shield"] = 0.0
	if r is Dictionary: r.merge({"cd": {}, "frenzy": 0.0, "silence": 0.0}, true)
	if real:
		L_GameNights.fought(how)
	S_["mode"] = "defeat" if how == "fell" else "raise"   # what the blow that ended it expects; state() puts the fight away


## What the client draws between fights: who is here, and how they are. No pages.
static func state() -> Dictionary:
	var S_: Dictionary = L_GameData.S
	var fx: Dictionary = S_.run.fx if S_.get("run") is Dictionary else {}   # the numbers of the blow that ended the fight
	S_["run"] = null
	S_["mode"] = "town"
	if real:
		var o := look()
		o["real"] = {"di": di, "n": S_.night.n, "seed": S_.night.seed, "walk": S_.night.walk, "who": L_GameNights.members(), "race": S_.night.get("race"), "pack": L_GameNights.pack_of(S_.night), "god": J.s(S_.night.get("god", "")), "gifts": L_GamePack.GIFTS, "know": L_GameTale.stage()}
		return {"mode": "night", "day": S_.day, "watches": 0.0, "gold": S_.gold, "lang": L_Scenes.VIEW.get("lang"), "hero": L_Inside.unit(S_.player, "ally"),
			"army": dead.values().map(func(m): return L_Inside.unit(m, "ally")), "world": {}, "looks": {}, "wx": {}, "fx": fx, "night": o,
			"guide": {"on": not L_GameGuide.off()}, "dawn_mode": L_GameBoard.dawnMode()}   # both are choices on the Options panel
	S_["notices"] = []
	return {"mode": "night", "day": 1.0, "watches": 0.0, "gold": 0.0, "lang": L_Scenes.VIEW.get("lang"), "hero": L_Inside.unit(S_.player, "ally"),
		"army": S_.army.map(func(m): return L_Inside.unit(m, "ally")), "world": {}, "looks": {}, "guide": {}, "wx": {}, "fx": fx, "night": look()}


## In the crypt: heal by shares of full health (rest), give back mana.
static func rest(hero: float, others: float, mana: float) -> void:
	var P_: Dictionary = L_GameData.S.player
	P_["hp"] = J.m_min_v([L_GamePlayer.pMax(), J.m_round(J.n(P_.hp) + L_GamePlayer.pMax() * hero)])
	P_["mana"] = J.m_min_v([L_GamePlayer.pMana(), J.m_round(J.n(P_.mana) + L_GamePlayer.pMana() * mana)])
	for m in dead.values():
		if J.n(m.hp) > 0.0:
			m["hp"] = J.m_min_v([m.maxHp, J.m_round(J.n(m.hp) + J.n(m.maxHp) * others)])


## The heat of the Barrow: everyone loses a share of full health, but nobody dies of it.
static func scorch(share: float) -> void:
	var P_: Dictionary = L_GameData.S.player
	P_["hp"] = J.m_max_v([minf(1.0, J.n(P_.hp)), J.m_round(J.n(P_.hp) - L_GamePlayer.pMax() * share)])
	if real:
		L_GameData.S.night.r["hurt"] = true   # no night "without losing any HP" (gateCleared)
	for m in dead.values():
		if J.n(m.hp) > 0.0:
			m["hp"] = J.m_max_v([minf(1.0, J.n(m.hp)), J.m_round(J.n(m.hp) - J.n(m.maxHp) * share)])


## One of yours who fell gets up again, barely.
static func mend(id: String, share: float) -> void:
	if dead.has(id):
		dead[id]["hp"] = J.m_max_v([1.0, J.m_round(J.n(dead[id].maxHp) * share)])


static func gone(id: String) -> void:
	if real:
		L_GameNights.gone(id)
	dead.erase(id)


static func look() -> Dictionary:
	var P_: Dictionary = L_GameData.S.player
	var d := {}
	for id in dead:
		d[id] = {"hp": maxf(0.0, J.n(dead[id].hp)), "max": J.n(dead[id].maxHp), "unit": L_Inside.unit(dead[id], "ally")}
	return {"hp": maxf(0.0, J.n(P_.hp)), "max": J.n(L_GamePlayer.pMax()), "mana": J.n(P_.mana), "maxMana": J.n(L_GamePlayer.pMana()), "hero": L_Inside.unit(P_, "ally"), "dead": d, "out": out}


## The night is over: what the rules remember outside a save is as it was.
static func end(c := {}) -> void:
	if real:   # it waits in its save
		on = false
		real = false
		dead = {}
		return
	if not on:
		return
	on = false
	dead = {}
	out = {}
	L_GamePlaylog.PLOG = _log.p
	L_GamePlaylog.PLOG_DIRTY = _log.d
	L_GamePlaylog.PLOG_RUN = _log.r
	if _log.has("night"):
		var how := str(c.get("over", ""))
		L_GamePlaylog.night_end(_log.night, {"out": how if how != "" else "quit", "rooms": c.get("rooms", 0.0), "home": c.get("home", 0.0), "left": c.get("left", 0.0)})
	L_UiIcons.ui["title"] = _log.title
	_log = {}
	L_GamePlayer.newGame()


## The play log with the trial's night so far in it, "" when it is off: the client writes it down before a crash can (Bridge.keep_log).
static func log_so_far() -> String:
	return L_GamePlaylog.plogPrune(_log.p, L_GamePlaylog.PLOG_MAX) if _log.has("night") else ""


## The client's one command: {cmd: "night", do: ..., ...}; every answer says how everyone is.
static func cmd(c: Dictionary) -> Dictionary:
	match str(c.get("do")):
		"begin": begin(c.who, float(c.get("gate", 1.0)))
		"join":
			if real: L_GameNights.rise(str(c.who.id), str(c.who.n), str(c.who.k), float(c.who.get("hp", 1.0)), bool(c.who.get("elite", false)))
			else: join(c.who)
		"roster": return L_GameNights.roster(float(c.gate))
		"go": return {"ok": L_GameNights.begin(float(c.gate), c.who, str(c.get("key", "")), c.get("pack", []))}
		"lastpage": return L_GameLastPage.scene()
		"tale": return L_GameTale.scene(str(c.get("scene", "")))
		"told": return {"ok": L_GameTale.told(str(c.scene))}
		"lastword": return {"ok": L_GameLastPage.choose(str(c.page))}
		"keep":
			L_GameData.S.night["walk"] = str(c.walk)
			if L_GameData.S.night.get("race") is Dictionary:
				L_GameData.S.night.race["walk"] = str(c.get("race", ""))
			L_GamePlaylog.night_keep()
		"finish":
			L_GameNights.finish(c)
			return {}
		"fight": fight(c.foes, c.party, c.get("boss"))
		"flee": over("fled")
		"win": over("won")   # tests and pictures only
		"rest": rest(float(c.hero), float(c.others), float(c.mana))
		"scorch": scorch(float(c.share))
		"deed":
			if real: L_GameNights.deed(str(c.what))
		"mend": mend(str(c.id), float(c.hp))
		"gone": gone(str(c.id))
		"end":
			end(c)
			return {}
	return look()
