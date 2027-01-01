class_name L_GameNights
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameAbbey = preload("res://game/game_abbey.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameDread = preload("res://game/game_dread.gd")
const L_GameFaithStory = preload("res://game/game_faith_story.gd")
const L_GameForge = preload("res://game/game_forge.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameKeep = preload("res://game/game_keep.gd")
const L_GameLastPage = preload("res://game/game_last_page.gd")
const L_GameMap = preload("res://game/game_map.gd")
const L_GameModes = preload("res://game/game_modes.gd")
const L_GameNight = preload("res://game/game_night.gd")
const L_GamePack = preload("res://game/game_pack.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GamePlaylog = preload("res://game/game_playlog.gd")
const L_GameRace = preload("res://game/game_race.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameStory = preload("res://game/game_story.gd")
const L_GameTale = preload("res://game/game_tale.gd")
const L_GameTurns = preload("res://game/game_turns.gd")
const L_GameVillages = preload("res://game/game_villages.gd")
const L_GameWx = preload("res://game/game_wx.gd")
@warning_ignore_restore("shadowed_global_identifier")
## A night in a gate, played in your own game (docs/design/systems/18-one-night.md): who may go down, what the night's
## fights pay, and what comes home. The walk itself is the client's (scripts/night_rules.gd); its fights, and the
## ready-made trial of the title screen, are L_GameNight's.
##
## S.night, while one is walked: {di, ids: {name on the walk: the minion's uid}, walk: the walk as the client wrote it
## down, r: the night's run, seed, n, lost}. Everyone stays in S.army; only a fight takes the others out of it.
## S.hold: gate -> {what stands in the room: {m: the minion who holds it, day: since when}}.
## S.kept: gate -> the day its keeper fell by night, in this New Game+ too. No S.kept (Ironman) means no nights lead the campaign.
## S.below: gate -> the minions left down there. S.nights: gate -> how many nights were walked in it.

const START := 4            # who goes down with you; bodies raised below come on top
static var CLEARS := 2.0    # a night pays what two runs would
static var DAY_XP := 0.3    # of a level, whichever gate it was: with what the fights teach, two runs again
static var WORTH := 0.065   # gold a point of loot, for each hero level twice over: what runs pay grows as fast
const LVL_ABOVE := 2.0      # foes above the gate's own level
const LVL_BEHIND := 4.0     # and never further than this behind yours
static var BOSS_ABOVE := {"strong": 9.0, "weak": 2.0}
const PARTY := {0: [71.0, 150.0, 216.0], 1: [172.0, 150.0, 779.0], 2: [349.0, 160.0, 1732.0], 3: [406.0, 160.0, 2184.0], 4: [480.0, 160.0, 2674.0], 5: [2852.0, 994.0, 17599.0], 6: [31517.0, 32153.0, 152526.0]}
const STEEP := [1.0, 1.0]
## What PARTY does not see (skills, gear and what a level adds to both): the health of the gate's own, of the hunter who
## almost believes you and of the one who has never lost, and how much more of it for each level from RISE_AT on.
static var RISE := {"few": [1.25, 0.015], "weak": [1.0, 0.0], "strong": [1.0, 0.06]}
static var RISE_AT := 20.0
static var WEAK := [1.0, 1.0, 0.9, 0.85, 0.6, 0.8, 0.85]   # and gate by gate: you come to him tired
## The one who has never lost: his health gate by gate, and what every turn from RAGE_AT on does to his blows. One blow a
## turn against a late army that mends itself is no wall however hard it is; a fight he does not tire of is.
static var NEVER := [3.2, 1.5, 0.8, 0.9, 1.6, 1.1, 0.9]
static var RAGE := 1.2
const RAGE_AT := 8.0
const HERO := 0.62
const HOLD_PAY := 3.0       # points of loot a held room sends up each dawn
## What the dead come to be called, for what they came through: the first one stays.
const EPI := {"returned": "the Returned", "cracked": "the Cracked", "sentry": "the Sentry", "witness": "the Witness", "constant": "the Constant"}
const SENTRY_DAYS := 3.0
const CONSTANT := 3.0       # nights
const DOES := {"vanguard": "speak", "striker": "dig", "mender": "bless"}   # anyone else hears
const CAN := {"speak": "Talks to the dead as one of their own", "dig": "Digs without tools", "bless": "Speaks for the dead, and water cannot take it",
	"hear": "Hears the hunter, and shows where he is"}
const WISH := {"speak": "Stay where I can see you.", "dig": "It is warmer when we walk together.", "bless": "Nobody said the words over me either.", "hear": "Keep the light up. Please."}
## What someone may wish for in a gate, and how they say it.
const WANT := {0: {"vats": "I know that smell. I worked the vats once. Take me there.", "nest": "Something in the nest still knows me. Please do not burn it."},
	1: {"grave": "There is a stone down here with my name on it. Take me there."},
	2: {"ring": "Someone I knew went in here with twelve knights. The name is on a stone."},
	3: {"bell": "I held the bell rope here once. Let me hear it one more time.", "shrift": "I left a confession half said in there. I want the other half back."},
	4: {"ring": "One of these graves is my mother's. Take me there.", "shed": "I kept a garden once. I would like to hold the shears."},
	5: {"table": "I carried dishes here once. I want to see the table again."},
	6: {"mask": "They took my face in wax before they buried me. I want to see it.", "pen": "I never learned to write my name. I would like to do it once."}}

static var home: Array = []   # those who are not in the fight


# ------------------------------------------------------------------ the campaign goes by night
## A keeper falls for good only at night, and that opens the next gate: first for the day's runs, then for the night.
static func leads() -> bool:
	return L_GameData.S.get("kept") is Dictionary


static func kept(di) -> bool:
	return not leads() or L_GameData.S.kept.has(J.s(di))


## The first gate whose keeper still stands, or -1.
static func next_gate() -> int:
	for i in int(L_GameData.GATE_N):
		if not kept(float(i)):
			return i
	return -1


## The gate whose keeper must fall before this one opens, or -1. The abbey has its own keys.
static func waits_for(di) -> int:
	return int(di) - 1 if J.n(di) > 0.0 and J.n(di) < J.n(L_GameData.GATE_N) and not kept(J.n(di) - 1.0) else -1


## Whether the day's runs may go there: as soon as the gate opens.
static func run_open(di) -> bool:
	return not J.t(L_GameAbbey.gateLocked(di))


## An older save, from when a run was enough, or a new campaign.
static func fix(g: Dictionary) -> void:
	L_GamePack.fix(g)
	if J.t(g.get("iron")):
		g.erase("kept")
	elif not g.get("kept") is Dictionary:
		g["kept"] = {}
		var ti = g.get("ti")
		var clr = ti.get("clr") if ti is Dictionary else null
		for i in L_GameData.DUNGEONS.size():
			if J.t(J.gi(clr, float(i))):
				g.kept[J.s(float(i))] = 1.0


# Those who hold a room or wait below are checked like the rest of the army when a save is read: away_in puts them into
# it with a tag, away_out takes them back to where they were (as L_GameAppr.apprIn does with an apprentice's).
static func away_in(g: Dictionary) -> void:
	for k in ["hold", "below", "nights", "race"]:
		if g.has(k) and not g[k] is Dictionary:
			g.erase(k)
	for di in g.get("nights", {}):
		g.nights[di] = maxf(0.0, L_GamePlayer.num(g.nights[di], 0.0))
	for di in g.get("race", {}).keys():
		if not L_GameRace.sound(g.race[di]):
			g.race.erase(di)
	for di in g.get("below", {}):
		for m in (g.below[di] if g.below[di] is Array else []):
			if m is Dictionary:
				m["_raid"] = "below|" + di
				g.army.append(m)
	for di in g.get("hold", {}):
		for k in (g.hold[di] if g.hold[di] is Dictionary else {}):
			var h = g.hold[di][k]
			if h is Dictionary and h.get("m") is Dictionary:
				h.m["_raid"] = "hold|%s|%s|%s" % [di, k, J.s(L_GamePlayer.num(h.get("day"), 1.0))]
				g.army.append(h.m)


static func away_out(g: Dictionary) -> void:
	var gone_: Array = g.army.filter(func(m): return J.s(m.get("_raid")).contains("|"))
	g["army"] = g.army.filter(func(m): return not gone_.has(m))
	for k in ["below", "hold"]:
		if g.has(k):
			var was: Dictionary = g[k]
			g[k] = {}
			for di in was:   # a gate where nobody holds a room any more stays as it was written
				if k == "hold" and _is_gate(di):
					g.hold[di] = {}
	for m in gone_:
		var t: PackedStringArray = J.s(m._raid).split("|")
		m.erase("_raid")
		if not _is_gate(t[1]):   # no such gate: home
			g.army.append(m)
		elif t[0] == "below":
			g.below.get_or_add(t[1], []).append(m)
		else:
			g.hold[t[1]][t[2]] = {"m": m, "day": float(t[3])}
	_night_fix(g)


static func _is_gate(di: String) -> bool:
	return di.is_valid_int() and WANT.has(int(di))


## A night half walked that cannot be taken up again is dropped: everyone in it is in the army.
static func _night_fix(g: Dictionary) -> void:
	var N = g.get("night")
	if N == null:
		return
	var ok: bool = N is Dictionary and WANT.has(int(L_GamePlayer.num(N.get("di"), -1.0))) and N.get("r") is Dictionary and N.get("ids") is Dictionary \
		and N.get("hold") is Dictionary and N.get("went") is Array and N.get("held") is Array and N.get("pow") is Array and N.pow.size() == 3 and N.get("walk") is String \
		and N.get("key") is String and J.t(L_GamePlayer.fin(N.get("n"))) and J.t(L_GamePlayer.fin(N.get("seed"))) and ["loot", "spoils", "enemies", "corpses", "events", "log"].all(func(k): return N.r.get(k) is Array) \
		and N.hold.values().all(func(x): return x is String)
	if not ok or (N.walk != "" and not str_to_var(N.walk) is Dictionary):
		g["night"] = null
		return
	for k in ["dt", "gold", "gained", "ups", "kills", "raised", "pending"]:
		if N.r.has(k) and not (N.r[k] is float or N.r[k] is int):
			N.r[k] = 0.0
	if N.has("pack") and not (N.pack is Array and N.pack.all(func(k): return L_GamePack.THINGS.has(k))):
		N.erase("pack")
	if not (N.get("god") is String and L_GamePack.GODS.has(N.god)):   # from before the gods went down, too
		N["god"] = ""
	if N.has("race") and not (N.race is Dictionary and N.race.get("n") is String and N.race.get("knows") is Array and N.race.get("walk") is String):
		N.erase("race")


## Everyone of yours who is down in a gate: those who hold a room and those who wait in the cells. While a night is
## walked, those of its own gate are in the army.
static func away(g: Dictionary) -> Array:
	var out := []
	for l in _or(g.get("below"), {}).values():
		out += l
	var h: Dictionary = _or(g.get("hold"), {})
	for di in h:
		if not (g.get("night") is Dictionary and J.s(g.night.di) == di):
			out += h[di].values().map(func(x): return x.m)
	return out


static func _keep(di: float, lines: Array) -> void:
	if not leads() or kept(di):
		return
	L_GameData.S.kept[J.s(di)] = L_GameData.S.day
	var nm := J.s(L_GameData.DUNGEONS[int(di)].name)
	lines.append(["The " + nm.trim_prefix("The ") + " is yours for good.", "ok"])
	if di + 1.0 < J.n(L_GameData.GATE_N):
		lines.append(["The way to the " + J.s(L_GameData.DUNGEONS[int(di) + 1].name).trim_prefix("The ") + " is open, from level " + J.s(L_GameData.RK[int(di) + 1].unlock) + ".", "ok"])


# ------------------------------------------------------------------ may you, and who
## Which gates can be walked by night: those a run has cleared once. A gate where a night was walked, or someone of yours
## is down there, or whose keeper has fallen, stays open: older saves went down without a run.
static func open(di) -> bool:
	var S_: Dictionary = L_GameData.S
	return WANT.has(int(di)) and not J.t(L_GameModes.ironOn()) and (J.gt(L_GamePlayer.T_("clrN" + J.s(di)), 0.0) or kept(di)
		or J.t(J.gi(_or(S_.get("nights"), {}), J.s(di))) or not below(di).is_empty() or not holds(di).is_empty())


static func can(di) -> bool:
	var S_: Dictionary = L_GameData.S
	return open(di) and S_.mode == "town" and not J.t(S_.get("night")) and J.gt(S_.watches, 0.0) and not J.t(L_GameAbbey.gateLocked(di)) \
		and J.t(L_GameMap.mapSeen(L_GameMap.gateNode(di)))   # however far: the walk there is what is left of the day


static func holds(di) -> Dictionary:
	return _or(J.gi(_or(L_GameData.S.get("hold"), {}), J.s(di)), {})


static func epi(m: Dictionary) -> String:
	return EPI.get(J.s(m.get("epi")), "")


static func does(m: Dictionary) -> String:
	if J.s(m.get("kind")).contains("Rat") or J.s(m.get("kind")).contains("Hound"):
		return "hear"
	return DOES.get(J.s(m.get("role")), "hear")


## Everyone who could go, the strongest first.
static func roster(di) -> Dictionary:
	var S_: Dictionary = L_GameData.S
	var list: Array = S_.army.filter(func(m): return not J.t(m.get("thrall")))
	list.sort_custom(func(a, b): return J.n(a.atk) * J.n(a.maxHp) > J.n(b.atk) * J.n(b.maxHp))
	return {"most": START, "pack": L_GamePack.shelf(S_), "slots": L_GamePack.SLOTS, "god": L_GamePack.god(), "gift": gift(di), "di": di, "n": _or(J.gi(_or(S_.get("nights"), {}), di), 0.0), "below": below(di).map(func(m): return J.s(m.nick)), "race": L_GameRace.seen(di),
		"holds": holds(di).keys().map(func(k): return {"key": k, "n": J.s(holds(di)[k].m.nick)}),
		"who": list.map(func(m): return {"uid": m.uid, "n": J.s(m.nick), "k": _pic(m), "kind": J.s(m.get("name")), "lvl": m.lvl, "hp": maxf(0.0, J.n(m.hp)), "max": m.maxHp,
			"atk": m.atk, "epi": epi(m), "nights": _nights(m), "does": does(m), "can": CAN[does(m)], "pal": J.s(_or(L_GameFaithStory.bondName(m), ""))})}


## What went down with you tonight.
static func pack_of(N: Dictionary) -> Array:
	return _or(N.get("pack"), [])


static func below(di) -> Array:
	return _or(J.gi(_or(L_GameData.S.get("below"), {}), J.s(di)), [])


## Who has something ready for you in this gate: one of those who hold a room there, or "".
static func gift(di) -> String:
	return J.s(holds(di).values()[0].m.nick) if L_GamePack.GIFTS and not holds(di).is_empty() else ""


## a, or b where a is missing or empty.
static func _or(a, b) -> Variant:
	return a if J.t(a) else b


static func _pic(m: Dictionary) -> String:
	return J.s(_or(m.get("kind"), m.get("name")))


# ------------------------------------------------------------------ down
static func begin(di, uids: Array, key := "", pack: Array = []) -> bool:
	if not can(di):
		return false
	var S_: Dictionary = L_GameData.S
	var went: Array = []
	var most := START + (1 if pack.has("earth") and L_GamePack.count(S_, "earth") > 0 else 0)
	for u in uids:
		for m in S_.army:
			if J.eq(m.uid, float(u)) and not went.has(m) and not J.t(m.get("thrall")) and went.size() < most:
				went.append(m)
	if went.is_empty():
		return false
	pack = L_GamePack.take(S_, pack)
	if not J.t(L_GameMap.mapGo(L_GameMap.gateNode(di))):
		var at := L_GameMap.mapSt() as Dictionary
		at["pos"] = L_GameMap.gateNode(di)
		at["st"] = 0.0
	S_["watches"] = 0.0
	S_["runs"] = J.n(S_.runs) + 1.0
	S_["notices"] = []
	var ids := {}
	for m in went:
		ids[_id(m)] = m.uid
	var old := below(di)
	for m in old:   # those left there come back into your count once more: they wait in the cells
		ids[_id(m)] = m.uid
		L_GamePlayer.syncMinion(m)
		m["hp"] = J.m_max_v([1.0, J.m_round(J.n(m.maxHp) * 0.6)])
		S_.army.append(m)
	if S_.get("below") is Dictionary:
		S_.below.erase(J.s(di))
	var hold := {}
	var h := holds(di)
	for k in h:
		hold[k] = _id(h[k].m)
		ids[hold[k]] = h[k].m.uid
		L_GamePlayer.syncMinion(h[k].m)   # rested, and grown with you, like those at home
		h[k].m["hp"] = h[k].m.maxHp
		S_.army.append(h[k].m)
	if not S_.get("nights") is Dictionary:
		S_["nights"] = {}
	var n := J.n(_or(S_.nights.get(J.s(di)), 0.0))
	var race := {}
	L_GameRace.begin(di, race)
	S_.nights[J.s(di)] = n + 1.0
	S_["night"] = {"di": float(di), "ids": ids, "went": went.map(func(m): return _id(m)), "held": old.map(func(m): return _id(m)), "hold": hold, "key": key, "walk": "", "n": n,
		"seed": J.m_floor(J.fcall(L_GamePlaylog.chRng(L_GamePlaylog.CH_SYS.get("night"), S_.day, di), []) * 1000000.0) if J.t(L_GamePlaylog.chOn()) else J.m_floor(J.m_random() * 1000000.0), "lost": 0.0, "pow": power(went.slice(0, START)), "pack": pack, "god": L_GamePack.god(),   # a fifth is help, not another foe
		"r": {"di": float(di), "room": 1.0, "rooms": 9.0, "enemies": [], "corpses": [], "events": [], "log": [], "turn": 1.0, "target": null, "pending": 0.0, "fx": {}, "kills": 0.0,
			"raised": 0.0, "cleared": false, "gained": 0.0, "ups": 0.0, "loot": [], "spoils": [], "lostLoot": [], "mod": null, "heat": 0.0, "roomKind": "fight", "night": true}}
	S_.night.merge(race)
	resume()
	L_GamePlaylog.plogNight(true)
	return true


static func _id(m: Dictionary) -> String:
	return "u%d" % int(J.n(m.uid))


## Takes up the night the save holds, or makes sure that none is on.
static func resume() -> void:
	var S_: Dictionary = L_GameData.S
	home = []
	if J.t(S_.get("mod")) and J.ge(J.g(S_.mod, "gi"), 0.0) and L_GameGateRules.curseable().size() < 2:   # an older save, whose only gate is cursed today
		S_["mod"] = {"day": S_.mod.day, "gi": -1.0, "id": null}
	var N = S_.get("night")
	L_GameNight.on = N is Dictionary
	L_GameNight.real = L_GameNight.on
	L_GameNight.dead = {}
	if not L_GameNight.on:
		return
	L_GameNight.di = J.n(N.di)
	L_GameNight.out = {}
	if N.r.get("had") is Array:   # closed in the middle of a fight
		N.r["loot"] = N.r.had
	N.r.erase("had")
	for id in N.ids:
		for m in S_.army:
			if J.eq(m.uid, N.ids[id]):
				L_GameNight.dead[id] = m


## Those who walk, as the client's rules want them.
static func members() -> Dictionary:
	var N: Dictionary = L_GameData.S.night
	var list := []
	var all: Array = N.went + N.held + N.hold.values()
	for id in all:
		if not L_GameNight.dead.has(id):
			continue
		var m: Dictionary = L_GameNight.dead[id]
		var d := does(m)
		list.append({"id": id, "n": J.s(m.nick), "k": _pic(m), "pal": "", "epi": epi(m), "does": d, "can": CAN[d], "wish": WISH[d], "pow": J.n(m.atk) * J.n(m.maxHp)})
	var by := func(id: String): return list.filter(func(x): return x.id == id)[0] if L_GameNight.dead.has(id) else null
	for id in all:   # friends: who is bound to whom, then the others two by two
		var mate = L_GameFaithStory.bondMate(L_GameNight.dead[id]) if L_GameNight.dead.has(id) else null
		if mate is Dictionary and L_GameNight.dead.has(_id(mate)):
			by.call(id)["pal"] = _id(mate)
	var alone := list.filter(func(x): return x.pal == "" and N.went.has(x.id))
	for i in range(0, alone.size() - 1, 2):
		alone[i]["pal"] = alone[i + 1].id
		alone[i + 1]["pal"] = alone[i].id
	var k := int(J.n(N.seed))
	for w in WANT[int(N.di)]:
		var free := list.filter(func(x): return not x.has("want") and N.went.has(x.id))
		if not free.is_empty():
			var x: Dictionary = free[k % free.size()]
			x["want"] = w
			x["wish"] = WANT[int(N.di)][w]
			k = floori(k / 7.0)
	var hold := {}
	for h in N.hold:
		if L_GameNight.dead.has(N.hold[h]):
			hold[h] = by.call(N.hold[h])
	return {"who": list.filter(func(x): return N.went.has(x.id)), "taken": list.filter(func(x): return N.held.has(x.id)),
		"hold": hold, "key": N.key, "book": lost() if N.di == 6.0 else []}


## The last ones written on the Memorial, the newest first: whom the Hunger can wear.
static func lost() -> Array:
	return J.iter(_or(L_GameData.S.get("memorial"), [])).slice(0, 3).map(func(e): return {"n": J.s(e.nick), "k": _pic(e)})


## Foes are as strong as you were when you came down, so that a night in an old gate is still a night. They were
## weighed on the trial's party (PARTY: its blows and its health); STEEP: gear and skills count more than the numbers
## say. Whom you burn on the way you miss in the next fight.
static func grown(e: Dictionary, above := 0.0, what := "few") -> void:
	var p: Array = L_GameData.S.night.pow
	var q: Array = PARTY[int(L_GameNight.di)]
	e["lvl"] = lvl() + above
	L_GameNight._scale(e, J.m_pow(J.n(p[0]) / q[0], STEEP[0]), J.m_pow(J.m_pow(J.n(p[1]) / q[1], HERO) * J.m_pow(J.n(p[2]) / q[2], 1.0 - HERO), STEEP[1]))   # they hit you as well as yours
	var k: Array = RISE[what]
	var more: float = k[0] * (1.0 + k[1] * maxf(0.0, J.n(L_GameData.S.player.lvl) - RISE_AT))
	if what == "strong":
		more *= NEVER[int(L_GameNight.di)]
		e["never"] = 1.0
	elif what == "weak":
		more *= WEAK[int(L_GameNight.di)]
	L_GameNight._scale(e, more, 1.0)


static func rage_at() -> float:
	return RAGE_AT if not L_GameTurns.on else L_GameTurns.RAGE_AT


## How much harder the one who has never lost hits by now (L_GameData.enrage).
static func rage(never := 1.0) -> float:
	return pow(RAGE, maxf(0.0, J.n(L_GameData.S.run.turn) * _pace(never) - rage_at()))


## His rounds count for more when he has fewer of them (never: L_GameTurns.weigh).
static func _pace(never: float) -> float:
	return pow(never, L_GameTurns.NEVER_RAGE)


## The first round of that. The fight log says it as the round begins, so never before the second.
static func rage_from(never: float) -> float:
	return maxf(2.0, floorf(rage_at() / _pace(never)) + 1.0)


## The blows of those who walk, your health, and theirs.
static func power(list: Array) -> Array:
	var a := J.n(L_GamePlayer.pAtk())
	var h := 0.0
	for m in list:
		a += J.n(m.atk)
		h += J.n(m.maxHp)
	return [a, J.n(L_GamePlayer.pMax()), h]


static func lvl() -> float:
	var di: float = L_GameNight.di
	return maxf(J.n(J.g(J.gi(L_GameData.RK, di), "lv")) + LVL_ABOVE, J.n(L_GameData.S.player.lvl) - LVL_BEHIND)


# ------------------------------------------------------------------ the fights
static func run_for(list: Array) -> Dictionary:
	var S_: Dictionary = L_GameData.S
	var r: Dictionary = S_.night.r
	home = S_.army.filter(func(m): return not L_GameNight.dead.values().any(func(d): return is_same(d, m)))
	r["enemies"] = []
	r["corpses"] = []
	r["events"] = []
	r["log"] = []
	r["fx"] = {}
	r["turn"] = 1.0
	r["target"] = null
	r["pending"] = 0.0
	r["pre"] = {"fight": list}
	r["had"] = r.loot   # a new room empties its spoils (spawnRoom); these come home with you (fought)
	return r


## A fight is over: what it taught is yours at once, what it dropped only once you are home.
static func fought(how: String) -> void:
	var S_: Dictionary = L_GameData.S
	var r: Dictionary = S_.night.r
	var here: Array = S_.army   # those who stood in it
	if how == "won":
		var xp := J.n(r.pending)
		r["won"] = J.n(_or(r.get("won"), 0.0)) + 1.0
		r["gained"] = J.n(r.gained) + xp
		r["ups"] = J.n(r.ups) + J.n(L_GamePlayer.addXp(xp))
		for m in S_.army:
			if J.n(m.hp) > 0.0:
				L_GamePlayer.minionXp(m, J.m_round(xp * 0.5))
		J.sk(S_.quest, "rooms", J.n(_or(S_.quest.get("rooms"), 0.0)) + 1.0)
		_deeds(r)
	r["loot"] = J.iter(r.get("had")) + (r.loot if how == "won" else [])   # who runs leaves that room's spoils
	r.erase("had")
	r["pending"] = 0.0
	r["enemies"] = []
	r["corpses"] = []
	r["pre"] = null
	S_["army"] = home + L_GameNight.dead.values()
	home = []
	if how == "won":
		L_GameFaithStory.bondsRoom__f(here)
	L_GamePlayer.syncArmy()   # a level or a deed of that fight counts for those who were not in it, too


## A room won by night counts for titles and orders as one won by day (L_GameRuns.roomWon).
static func _deeds(r: Dictionary) -> void:
	var S_: Dictionary = L_GameData.S
	L_GamePlayer.tally("rooms")
	if J.t(L_GameWx.wxIs("storm")):
		L_GamePlayer.tally("stormWins")
	if J.ge(r.turn, L_GameData.LONG_HAUL):
		L_GamePlayer.tally("longHaul")
	if J.n(S_.player.hp) > 0.0 and J.n(S_.player.hp) <= J.n(L_GamePlayer.pMax()) * 0.1:
		L_GamePlayer.tally("lastBreath")
	L_GameDread.orderEv("room", {"ok": S_.army.all(func(m): return J.n(m.hp) > 0.0), "di": r.di})


## Someone raised below, from a body of this kind. It has no name of its own until it has seen a morning.
static func rise(id: String, nick: String, k: String, hp: float, elite := false) -> void:
	var S_: Dictionary = L_GameData.S
	var r: Dictionary = S_.night.r
	var c = L_GameGateRules.corpseOf(L_GameNight._foe({"k": k, "elite": elite}))
	S_["uid"] = J.n(S_.uid) + 1.0
	var m := {"uid": S_.uid, "armed": false, "eq": null, "nick": nick, "name": J.s(J.g(c, "name")), "kind": J.s(J.g(c, "base")), "role": J.g(c, "role"), "rankI": J.g(c, "rankI"),
		"lvl": J.g(c, "lvl"), "lvl0": J.g(c, "lvl"), "xp": 0.0, "boss": false, "elite": elite, "hf": J.g(c, "hf"), "af": J.g(c, "af"), "tw": null, "hp": 1.0, "maxHp": null, "atk": 0.0,
		"stage": 0.0, "traits": [L_GameSkillsMarket.rollTrait([])]}
	L_GameStory.stRaise(m, c, r)
	L_GamePlayer.syncMinion(m)
	m["hp"] = J.m_ceil(J.n(m.maxHp) * hp)
	m["unnamed"] = 1.0
	S_.army.append(m)
	S_.night.ids[id] = m.uid
	L_GameNight.dead[id] = m
	r["raised"] = J.n(r.raised) + 1.0
	S_["firstRaise"] = 0.0
	if not S_.get("ti") is Dictionary:
		S_["ti"] = {}
	S_.ti["raised"] = J.n(_or(S_.ti.get("raised"), 0.0)) + 1.0


## Burnt, broken or laid to rest: gone for good, and written on the Memorial.
static func gone(id: String) -> void:
	var S_: Dictionary = L_GameData.S
	var m = L_GameNight.dead.get(id)
	if m == null:
		return
	S_["army"] = S_.army.filter(func(x): return not is_same(x, m))
	S_.night["lost"] = J.n(S_.night.lost) + 1.0
	L_GameRuns.returnGear(m)
	if not J.t(m.get("unnamed")):
		L_GamePhasesTown.memorialize(m, {"g": S_.night.di})
	L_GamePlayer.syncArmy()


## Something done in a side room that the world above will feel.
static func deed(what: String) -> void:
	if what == "siege":   # until the next one is over (L_GamePhasesTown.spawnSiege)
		L_GamePhasesTown.sg()["burnt"] = 1.0
		return
	var ids: Array = L_GameVillages.VIL_IDS.filter(func(v): return not J.t(L_GameVillages.vilGone(v)))
	if ids.is_empty():
		return
	var v = ids[int(J.n(L_GameNight.di)) % ids.size()]   # each gate has people of its own
	L_GameVillages.stand(v, L_GameVillages.VIL_TAKE if what == "favor" else -L_GameVillages.VIL_TAKE, "met in the dark")


# ------------------------------------------------------------------ and home
## How much gold one point of loot is worth: a good night brings home about what two of the day's runs would.
static func worth() -> float:
	return WORTH * J.m_pow(L_GameForge.softLv(L_GameData.S.player.lvl), 2.0)


## A held room pays at dawn.
static func dawn() -> void:
	var S_: Dictionary = L_GameData.S
	if not S_.get("hold") is Dictionary:
		return
	var n := 0
	for di in S_.hold:
		n += S_.hold[di].size()
	if n > 0:
		var g := J.m_round(HOLD_PAY * n * worth())
		S_["gold"] = J.n(S_.gold) + g
		L_GamePlayer.notify("The rooms you hold sent up " + J.s(g) + " gold.", "ok")


static func _nights(m: Dictionary) -> float:   # nobody has a count before their first
	return L_GamePlayer.num(m.get("nights"), 0.0)


## One of yours came through a night. What for do they call it something now?
static func _through(m: Dictionary, e: Dictionary, N: Dictionary, lines: Array) -> void:
	var id := _id(m)
	m["nights"] = _nights(m) + 1.0
	if J.t(m.get("epi")):
		return
	var since := INF
	for k in N.hold:
		if N.hold[k] == id:
			since = J.n(J.g(holds(N.di).get(k), "day"))
	var k := ""
	if L_GameData.S.day - since >= SENTRY_DAYS: k = "sentry"
	elif N.held.has(id): k = "returned"
	elif e.get("crack", []).has(id): k = "cracked"
	elif J.s(e.over) == "won": k = "witness"
	elif m.nights >= CONSTANT: k = "constant"
	if k != "":
		m["epi"] = k
		lines.append(["They call " + J.s(m.nick) + " " + EPI[k] + " now.", "ok"])


## For the night's end page, which is read before finish rolls his hoard: said when the most that can come would not fit, in words that hold when less does.
static func no_room(over: String) -> String:
	var S_: Dictionary = L_GameData.S
	var hoard := over in ["won", "broke"]
	if not S_.get("night") is Dictionary or not (hoard or over == "home"): return ""
	var n: float = S_.inv.size() + J.length_(S_.night.r.loot) + (CLEARS * J.length_(L_GameData.dropChances(true)) if hoard else 0.0)
	return "What does not fit in your bag waits in town." if n > L_GameData.bagMax() else ""


## The night ends: {over: won, broke, home, fell or locked, loot, dead: who walked with you, taken: who was locked up,
## hold: {room: who holds it}, crack: who fell once, burnt: [{n, k}] whom the lantern had}. When it ends badly he takes one of those who hold a room, too.
static func finish(e: Dictionary) -> void:
	var S_: Dictionary = L_GameData.S
	if not S_.get("night") is Dictionary:
		return
	var N: Dictionary = S_.night
	var r: Dictionary = N.r
	var di: float = J.n(N.di)
	var how := J.s(e.over)
	var good := how in ["won", "broke", "home"]
	var rope: bool = not good and pack_of(N).has("rope") and not e.dead.is_empty()   # those with you climb it, you are carried
	var stay: Array = e.taken if good or rope else e.taken + e.dead
	var left := []
	for id in stay:
		if L_GameNight.dead.has(id):
			left.append(L_GameNight.dead[id])
	S_["army"] = S_.army.filter(func(x): return not left.any(func(m): return is_same(x, m)))
	var hold := {}
	var held := holds(di)
	var lost := false
	for k in e.get("hold", {}):
		var m = L_GameNight.dead.get(e.hold[k])
		if m == null:
			continue
		if not good and not lost:   # the first of them
			lost = true
			left.append(m)
			continue
		hold[k] = {"m": m, "day": held[k].day if held.has(k) and J.eq(held[k].m.uid, m.uid) else S_.day}
	S_["army"] = S_.army.filter(func(x): return not left.any(func(m): return is_same(x, m)) and not hold.values().any(func(h): return is_same(x, h.m)))
	if not left.is_empty():
		if not S_.get("below") is Dictionary:
			S_["below"] = {}
		S_.below[J.s(di)] = left
	var lines := []
	if rope:
		lines.append(["The rope held. Those who walked with you carried you home.", "ok"])
	var walked: Array = S_.army.filter(func(m): return e.dead.has(_id(m)) and L_GameNight.dead.has(_id(m))) if good else []
	if good:
		if how in ["won", "broke"]:   # his hoard is yours, whether he fell or gave way
			var b: Dictionary = L_GameRuns.makeEnemy(di, lvl() + BOSS_ABOVE.weak, true)
			S_["run"] = r
			for i in int(CLEARS):
				J.mcall(r.loot, "push", J.to_array(L_GameData.rollDrops(b)))
			if how == "won":
				L_GameSkillsMarket.killLoot(b, r)
				r["pending"] = L_GameRuns.killXp(b)
		r["gold"] = J.m_round(J.n(_or(r.get("gold"), 0.0)) + J.n(e.loot) * worth())
		r["spoils"] = []
		for it in J.iter(r.loot):
			var g = L_GameRuns.addItem(it)
			if J.t(g):
				r.spoils.append(J.g(g, "u"))
			else: L_GameRuns.leave_behind(it)
		L_GameSkillsMarket.bankLoot(r)
		if J.n(r.lastGold) > 0.0:
			lines.append(["You bring home " + J.s(r.lastGold) + " gold.", "ok"])
		var gear: int = r.spoils.size()
		if gear > 0:
			lines.append(["You bring home a piece of gear." if gear == 1 else "You bring home %d pieces of gear." % gear, "ok"])
		if gear < r.loot.size():
			lines.append(["There was gear too, but your bag is full." + L_GameRuns.WAITS, "bad"])
	if good or rope:
		L_GamePack.bring(S_, e.get("found", []))
	if how in ["won", "broke"]:
		S_["run"] = r
		r["lostN"] = J.n(N.lost) + left.size()   # for the god who counts them (gateCleared)
		L_GameTale.settled(di, how)
		var xp := maxf(J.n(L_GameRuns.gateCleared(r)) * CLEARS, J.m_round(DAY_XP * J.n(L_GameData.need__f(S_.player.lvl)))) + J.n(r.pending)
		r["gained"] = J.n(r.gained) + xp
		r["ups"] = J.n(r.ups) + J.n(L_GamePlayer.addXp(xp))
		_keep(di, lines)
		L_GameKeep.night_won(di, lines)
	elif how == "home":
		r["fled"] = true
	elif how == "fell":
		L_GamePlayer.tally("deaths")   # a fall is a fall, as in a run (L_GameRuns.defeat)
	for m in S_.army:
		if J.t(m.get("unnamed")):   # it has seen a morning
			var was := J.s(m.nick)
			m["nick"] = L_GameRuns.freeNick()
			m.erase("unnamed")
			lines.append([was + " has remembered a name: " + J.s(m.nick) + ".", "ok"])
	for m in walked:
		_through(m, e, N, lines)
	if not S_.get("hold") is Dictionary:
		S_["hold"] = {}
	S_.hold[J.s(di)] = hold
	L_GamePhasesTown.armyOverflow()   # more came home than the crypt can hold: the Reserve takes them
	lines += L_GameLastPage.night_over(di, how, e.get("burnt", []))
	if not left.is_empty():
		lines.append(["Still down there: " + ", ".join(left.map(func(m): return J.s(m.nick))) + ". They wait in the cells.", "bad"])
	L_GameRace.finish(di, N, e.get("race"), how in ["won", "broke"], lines)
	var rec = L_GamePlaylog.plogNight()
	if rec is Dictionary:
		L_GamePlaylog.night_end(rec, {"out": how, "rooms": e.get("rooms", 0.0), "lost": N.lost, "left": left.size(), "home": walked.size(),
			"gold": J.n(_or(r.get("lastGold"), 0.0)) if good else 0.0, "gear": J.iter(r.get("spoils")).size() if good else 0, "xp": J.n(r.gained)})
	S_["night"] = null
	L_GamePlayer.syncArmy()
	L_GamePlayer.cmdSync()
	L_GameNight.on = false
	L_GameNight.real = false
	L_GameNight.dead = {}
	L_GameNight.out = {}
	r["loot"] = []
	r["pending"] = 0.0
	S_["run"] = r
	S_["mode"] = "raise" if good else "defeat"
	L_GameRuns.returnTown()
	for l in lines:
		L_GamePlayer.notify(l[0], l[1])
