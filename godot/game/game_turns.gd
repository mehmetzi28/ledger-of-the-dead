class_name L_GameTurns
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_Fx = preload("res://game/fx.gd")
const L_GameArmy = preload("res://game/game_army.gd")
const L_GameBossKits = preload("res://game/game_boss_kits.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameExp = preload("res://game/game_exp.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameKeep = preload("res://game/game_keep.gd")
const L_GameKits = preload("res://game/game_kits.gd")
const L_GameMakes = preload("res://game/game_makes.gd")
const L_GameNight = preload("res://game/game_night.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePhyl = preload("res://game/game_phyl.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GamePlaylog = preload("res://game/game_playlog.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameValley = preload("res://game/game_valley.gd")
const L_GameWake = preload("res://game/game_wake.gd")
const L_Inside = preload("res://game/inside.gd")
const L_Scenes = preload("res://game/scenes.gd")
@warning_ignore_restore("shadowed_global_identifier")
## Every fighter has its turn (docs/design/rounds/R116-every-fighter-has-its-turn.md). Off by default: L_GameRuns.act then plays
## the whole round in one press, as it always did. With `on`, you open the round, then your dead and the foes take
## turns, and the fight waits for a press at each of yours.
##
## For the screen, two things and no more:
##   view()                       what to show. The bridge sends it as state.turns (null when off):
##     up      who is waited for: "p" (you), or a fighter's key ("m12"); "" outside a fight
##     round   the number of the round
##     order   this round's turns, you first: [{k, side "you"/"foe", done, lost, waited}]
##     moves   what the one who is up can do (empty for you, whose bar is the old one):
##             [{id, name, desc, can, why, rests, answers, reach}]. id: strike, role, elder, wait. why: the words when
##             it can not. rests: used last turn. answers: it stops the great blow being gathered. reach: the keys it can
##             be aimed at, yours too; empty when it needs no target
##     by      only for the wearer of the Pale circlet: who may strike for it, the strongest first
##     beats   the turns that the last press played: [{k, fx}], fx the numbers of that turn, k "" the end of the round
##   press(who, move, target, by)   the one way to act: true when it was done. `who` names the fighter it is meant for:
##     when another is up, nothing happens. For you, move is what act() takes ("strike", "sk:spear"...). Without a
##     target it does what the fighter would by itself. From the client: press "turn", "who|move|target|by".

static var want := false    # the switch in Options: heard when the next fight begins, never in the middle of one
static var on := false      # is this fight one with turns? (begin)

const FIELD := 4            # those who stand at once, of yours and of theirs; the rest wait and fill the gaps at the start of a round
const BURN := 2.0           # a round of a night takes this much light, and counts so often for the rival who walks below
const RAGE_AT := 5.0        # from the round after this one the hunter who has never lost hits harder (L_GameNights.rage)
## The hunter who has never lost: his health past NEVER_ROUNDS rounds counts only to the power NEVER_LONG, and s is how many times shorter that
## makes the fight (kept in his mark, e.never; 1: as he was). He strikes s ^ NEVER_HAND times a round for it (_again), and each round counts as
## s ^ NEVER_RAGE for his rage: keep that under RAGE_AT, or it grows before the log has said so. Each
## blow stays as heavy as it was: one heavier blow a round fells one of yours at most, so that alone made him easier.
static var NEVER_ROUNDS := 8.0
static var NEVER_LONG := 0.5
static var NEVER_HAND := 0.45
static var NEVER_GATE := {0: 1.52, 1: 1.68, 2: 2.32, 3: 0.95, 4: 1.78, 5: 1.15, 6: 1.7}   # and by gate, his strikes times this
static var NEVER_RAGE := 0.5
const TAUNT_LESS := 0.5     # what a taunting vanguard does not take
const SHIELD := 1.5         # Bone Shield, of the mender's attack; twice that while a foe gathers
## The great blows that cost your side health. One that is stopped (_held) leaves the foe open: sundered, and a clean body if it falls so.
const BLOWS := ["sunder", "edict", "cinder", "decree", "wail", "writename", "devour", "gnaw", "bash", "lance", "bite", "harvest", "called", "plague", "drown", "breath",
	"tail", "crescendo", "nothing", "heads", "block", "hollow", "hunger", "gateedge", "pyre", "pillar"]
const OPEN := 2.0           # for so many rounds, the one it happened in among them
## By day, for Balance Designer. ROUNDS: how long a fight should last, in rounds of your side's damage (L_GameWake.round_of).
## Today's fight pulls on it: one that would have been long or short stays a little longer or shorter (PULL, within SPAN),
## so better gear is still faster. Then the foes strike harder or softer, so that a fight costs about the health it did
## (within BITE).
static var ROUNDS := {"room": 2.0, "elite": 2.7, "boss": 5.6, "weak": 2.7}
static var PULL := 0.25
static var CROWD := 1.5     # guests past the four (a siege) shorten a fight, for each of them is one more press a round
static var SPAN := [0.8, 1.6]
static var BITE := [0.6, 1.0]
static var EASE := 0.8     # and in a gate you have outgrown, whose foes L_GameWake weighs on your side's bodies
## A boss by day: long enough for its great blows to matter, so each of its other blows is lighter.
static var BOSS_SPAN := [1.0, 1.25]
static var BOSS_BITE := [0.5, 0.9]
static var BOSS_OLD := [8.5, 0.35]   # in a gate you have outgrown: rounds, and in place of EASE
static var BOSS_LATE := [1.0, 2.0]  # its first move comes so many rounds later; the second for an outgrown gate
## And by gate, its rounds times this. The first boss anybody meets stands before one or two of yours.
static var BOSS_GATE := {0: 0.5}
## Where a player goes as deep as they can (CLIMBS), the wall has to stand where it stood: more of what a foe was stays.
const CLIMBS := ["tw", "rift", "trial", "siege"]
static var HARD_PULL := 0.4
static var HARD_BOSS := 4.5   # in place of ROUNDS.boss
static var HARD_HIT := {"tw": 1.8}   # and there the foes strike this much harder: four who are well led climb far past an army that acts by itself
static var HARD_SPAN := [0.5, 2.5]
static var HARD_BITE := [0.6, 3.0]
const WEARY := 12.0         # after this round foes shield and mend less, and from the fourth after it not at all: no fight is a draw
const STEP := 2.0           # the Hundredth step grows this much faster, for half as many turns
const PAR := 14.0           # of the weekly Trial (L_GameRivalTrials.par)
## The trial in the Crypt, whose foes are weighed against each other alone, and the hunter who has never lost in any gate: [a room's health in rounds of your side's damage
## (L_GameWake.round_of), times what the night gives each of its foes; how much harder they strike]. boss: the Warden, whom
## nobody beats by strength; weak: the same one, shaken. dev/turns_bot.gd tries others with "trial".
static var TRIAL := {"room": [2.5, 1.3], "elite": [3.5, 1.3], "boss": [5.5, 2.6], "weak": [2.7, 1.3]}

const STRIKE := {"vanguard": "Strikes a foe in the front row.", "striker": "Strikes any foe.",
	"mender": "Strikes any foe, or mends the one of yours you choose.", "reaper": "Strikes a foe in the front row and cleaves a second.",
	"hexer": "Strikes any foe and leaves its condition on it."}
const ROLE := {"vanguard": ["Taunt", "Foes must strike it. It takes half."],
	"striker": ["Focus", "Sure crit on a gathering or afflicted foe. Breaks a great blow once a fight."],
	"mender": ["Bone Shield", "Wards one of yours. Twice as strong against a great blow."],
	"reaper": ["Execute", "Double damage to a sundered foe, or one below 40% health. No cleave."],
	"hexer": ["Curse", "Afflicts the whole row. No damage."]}


## Who is waited for.
static func up() -> String:
	var r = L_GameData.S.get("run")
	return str(_rnd(r).now) if r is Dictionary and J.eq(L_GameData.S.get("mode"), "battle") else ""


static func press(who: String, move: String, target = null, by = null) -> bool:
	if not on or who == "" or who != up():
		return false
	if who == "p":
		if target != null: L_GameRuns.setTarget(target)
		return act(move)
	var r: Dictionary = L_GameData.S.run
	var m: Dictionary = fighter(who)
	if why(m, move) != "":
		return false
	if by != null and (move != "strike" or not lenders(m).has(by)):
		return false
	var can := reach(m, move, by)
	if target != null and not can.has(target):
		return false
	var d := _rnd(r)
	_fight = d
	L_GamePlaylog.plogAct()
	d.beats = []
	var o: Dictionary = _next(d)
	if move == "wait":
		o.waited = true
		d.ord.erase(o)
		d.ord.append(o)
		_go(r)
		return true
	var tg = fighter(target) if target != null else null
	var mine: bool = tg is Dictionary and L_GameRuns.allies().has(tg)
	if tg is Dictionary and not mine:
		r["target"] = tg.id
	o.done = true
	_beat(r, who)
	match move:
		"strike":
			L_GameRuns.minion_turn(m, null if tg == null else (tg if mine else false), fighter(by) if by != null else null)
		"role":
			_role(r, m, tg)
		"elder":
			J.fcall(L_Scenes.sfx, ["elder"])   # the field plays it as the turn begins
			var how = L_GameArmy.useActive(m.uid)
			if how is String and how == "free":
				o.done = false   # the kill gives its turn back
	L_GameRuns.HITTER = null
	if move != "role":
		d.rest.erase(J.key(m.uid))
	if not _goes_on(r):
		return true
	if o.done and J.n(m.hp) > 0.0 and L_GameGateRules.hasSt(m, "hasted"):
		L_GameGateRules.haste_ally(m)
		if not _goes_on(r):
			return true
	_go(r)
	return true


## Your own turn, which opens the round. False when it could not be done: you are still up.
static func act(kind) -> bool:
	if up() != "p" or J.s(kind).begins_with("ma:"):   # an Elder's power is a turn of its own now
		return false
	var r: Dictionary = L_GameData.S.run
	L_GamePlaylog.plogAct(kind)
	_fight = _rnd(r)
	_fight.beats = []
	_beat(r, "p")
	var was := J.n(r.get("tt", 0.0))
	if not L_GameRuns.your_turn(kind) and J.eq(L_GameData.S.mode, "battle") and J.n(r.get("tt", 0.0)) == was and not _another(r):
		return false
	L_GameRuns.HITTER = null
	if not _goes_on(r):
		return true
	L_GameBossKits.bossRoomTurn()
	if not _goes_on(r):
		return true
	_rnd(r).ord = line_up()
	_go(r)
	return true


## For the tests and the bots: your press, then each of your dead does what it would by itself, until you are up again.
static func act_round(kind) -> void:
	L_GameRuns.act(kind)
	while on and up() not in ["", "p"]:
		press(up(), "strike")


## The turns after yours, spread evenly: fighter i of n sits at (i - 0.5) / n, yours first on a tie, a boss before its own.
static func line_up() -> Array:
	var a := []
	for m in L_GameTurns.field():
		if J.n(m.hp) > 0.0: a.append(_turn(m, "you"))
	var f := []
	for b in [true, false]:
		for e in L_GameRuns.liveFoes():
			if J.t(e.get("boss")) == b:
				f.append(_turn(e, "foe"))
				for i in _again(e): f.append(_turn(e, "foe").merged({"again": true}))
	var out := []
	var i := 0
	var k := 0
	while i < a.size() or k < f.size():
		if k >= f.size() or (i < a.size() and (2 * i + 1) * f.size() <= (2 * k + 1) * a.size()):
			out.append(a[i])
			i += 1
		else:
			out.append(f[k])
			k += 1
	return out


## How many strikes more the hunter who has never lost has this round: together about what the longer fight would have had.
static func _again(e: Dictionary) -> int:
	var s := J.n(e.get("never", 1.0))
	if s <= 1.0: return 0
	var n: float = pow(s, NEVER_HAND) * NEVER_GATE.get(int(J.n(L_GameData.S.run.di)), 1.0)
	var t := J.n(L_GameData.S.run.turn)
	return maxi(0, int(floorf(t * n) - floorf((t - 1.0) * n)) - 1)


## Why this fighter can not do that now, or "".
static func why(m: Dictionary, move: String) -> String:
	var d := _rnd(L_GameData.S.run)
	match move:
		"strike":
			return ""
		"wait":
			var o = _next(d)
			if o == null or o.waited: return "It has waited this round."
			return "" if d.ord.any(func(x): return not x.done and not is_same(x, o)) else "It is the last to act."
		"role":
			if not ROLE.has(m.role): return "It has none."
			if J.t(L_GameValley.silentNow()): return "No order is heard here."
			if d.rest.has(J.key(m.uid)) and _extra() == "": return "It rests: ready again next turn."
			if m.role == "hexer" and not J.t(L_GameArmy.hexOn(m)): return "Another hexer holds the curse."
			return "" if m.role == "vanguard" or not reach(m, move).is_empty() else "Nobody it can reach."
		"elder":
			if J.n(m.get("stage", 0.0)) < 2.0: return "Only an Elder has one."
			if _num(J.gi(L_GameData.S.run.get("maU"), m.uid)) >= J.n(L_GameArmy.maUses(m)): return "Used up in this fight."
			return "" if J.t(L_GameArmy.canActive(m)) else ("No foe is weak enough." if m.role == "reaper" else "Nobody needs it now.")
	return "It has none."


## The keys a move can be aimed at; empty when it needs no target.
static func reach(m: Dictionary, move: String, by = null) -> Array:
	var open := L_GameRuns.liveFoes().filter(func(e): return J.t(L_GameKits.reachable(e)))
	var mine := []
	match [move, m.role]:
		["strike", _], ["role", "striker"], ["role", "reaper"]:
			var hand := m   # whose arm it is
			if move == "strike":
				var L_ := lenders(m)
				if not L_.is_empty(): hand = fighter(by if by != null else L_[0])
				elif m.role == "mender":
					mine = L_GameRuns.allies().filter(func(a): return J.n(a.hp) > 0.0 and J.n(a.hp) < _full(a))
			if L_GameGateRules.MELEE.has(hand.role):
				var front := open.filter(func(e): return L_GameGateRules.rowOf(e) == "f")
				if not front.is_empty(): open = front
		["role", "mender"]:
			open = []
			mine = L_GameRuns.allies().filter(func(a): return J.n(a.hp) > 0.0)
		["elder", "reaper"]:
			open = open.filter(func(e): return not J.t(e.get("boss")) and not J.t(e.get("rival")) and J.n(e.hp) < J.n(e.maxHp) * J.n(L_GameArmy.collectAt(m)))
		["role", "hexer"], ["elder", "hexer"], ["elder", "striker"]:
			pass
		_:
			open = []
	return (open + mine).map(func(x): return L_GameRuns.fxKey(x))


## The Pale circlet: who may strike for its wearer, the strongest first.
static func lenders(m: Dictionary) -> Array:
	if not L_GameKeep.has(m, "kp_crown"):
		return []
	var L_: Array = L_GameTurns.field().filter(func(o): return not is_same(o, m) and J.n(o.hp) > 0.0 and not J.t(L_GameBossKits.lockedNow(o)))
	L_.sort_custom(func(a, b): return J.n(a.atk) > J.n(b.atk))
	return L_.map(func(o): return L_GameRuns.fxKey(o))


static func view():
	var r = L_GameData.S.get("run")
	if not on or not r is Dictionary or not J.eq(L_GameData.S.get("mode"), "battle"):
		return null
	var d := _rnd(r)
	var now := up()
	var order := [{"k": "p", "side": "you", "done": now != "p", "lost": false, "waited": false}]
	var ahead := {}   # a foe's turns still to come before this one: a stun takes only so many of them
	for x in (line_up() if now == "p" else d.ord):
		var u = fighter(x.k)
		if u == null or (J.n(u.hp) <= 0.0 and not x.done): continue
		var o: Dictionary = x.duplicate()
		if not o.done:
			o.lost = _num(u.get("stun")) > ahead.get(x.k, 0.0) if x.side == "foe" else J.t(L_GameBossKits.lockedNow(u))
			ahead[x.k] = ahead.get(x.k, 0.0) + 1.0
		order.append(o)
	var moves := []
	var m = fighter(now) if now != "p" else null
	if m is Dictionary:
		var el = L_GameArmy.ACTIVES.get(m.role)
		for q in [["strike", "Strike", STRIKE.get(m.role, "")], ["role"] + ROLE.get(m.role, ["", ""]), ["elder", el.name if el else "", el.desc if el else ""],
				["wait", "Wait", "It acts at the end of the round."]]:
			var no := why(m, q[0])
			moves.append({"id": q[0], "name": L_Inside.tx(q[1]), "desc": L_Inside.tx(q[2]), "can": no == "", "why": L_Inside.tx(no) if no else "",
				"rests": q[0] == "role" and d.rest.has(J.key(m.uid)), "answers": no == "" and q[0] == "role" and _answers(d, m), "reach": reach(m, q[0])})
	return {"up": now, "round": J.n(r.turn), "order": order, "moves": moves, "by": lenders(m) if m is Dictionary else [], "beats": d.beats}


# ------------------------------------------------------------------ who fights
## A fight begins: is it one with turns? (roomStart, and spawnRoom before it weighs the foes.)
static func begin(r) -> void:
	on = want and r is Dictionary
	if on: r.erase("rnd")


## Your dead who stand in this fight, the fallen among them. The first four of the army who can; the others wait behind and
## step up, and are never taken out of S.army: only a mark in the run says who stands. Guests of a fight stand beside the
## four. Outside a fight with turns it is the whole army.
static func field() -> Array:
	var army: Array = _or_list(L_GameData.S.get("army"))
	var r = L_GameData.S.get("run")
	if not on or not r is Dictionary or not J.eq(L_GameData.S.get("mode"), "battle"):
		return army
	var here: Dictionary = _rnd(r).here
	return army.filter(func(m): return J.t(m.get("thrall")) or here.has(J.key(m.uid)))


## Those who wait, in the order in which they will come.
static func behind() -> Array:
	var f := field()
	var out: Array = L_GameData.S.army.filter(func(m): return J.n(m.hp) > 0.0 and not f.any(func(x): return is_same(x, m)))
	return out.filter(func(m): return J.t(m.get("wall"))) + out.filter(func(m): return not J.t(m.get("wall")))   # in a siege, those on the wall come first


## A round begins: who waits takes the place of one who fell.
static func _step_up(r: Dictionary) -> void:
	var here: Dictionary = _rnd(r).here
	var wait := behind()
	var mine := field().filter(func(m): return not J.t(m.get("thrall")))
	var free := FIELD - mine.size()
	for m in mine:
		if J.n(m.hp) <= 0.0 and wait.size() > maxi(free, 0):
			here.erase(J.key(m.uid))
			free += 1
	for m in wait.slice(0, maxi(free, 0)):
		here[J.key(m.uid)] = true
		J.fcall(L_GameRuns.log_, [J.s(m.nick) + " steps up.", "ok"])


# What the rest of the rules ask. With `on` off, each answers as if this file were not there.

## Does vanguard a draw the blows while r.taunt runs? All of them do, by the old order.
static func takes(a) -> bool:
	return not on or _rnd(L_GameData.S.run).taunt.has(J.key(a.get("uid")))


static func taunting(a) -> bool:
	var r = L_GameData.S.get("run")
	return on and r is Dictionary and a.get("uid") != null and _rnd(r).taunt.has(J.key(a.uid))


## May this striker's Focus break a great blow? Once a fight.
static func breaks(m) -> bool:
	if not on: return true
	var d := _rnd(L_GameData.S.run)
	if d.broke.has(J.key(m.uid)): return false
	d.broke[J.key(m.uid)] = true
	return true


## Is a Focus on this foe a sure crit? Only while it gathers or carries a condition; else it is a plain strike.
static func sure(e: Dictionary) -> bool:
	return not on or J.t(e.get("charging")) or J.t(L_GameArmy.condOn(e))


## Was its great blow stopped, and is it still sundered from that? Then it leaves a clean body (L_GameGateRules.deathCond).
static func opened(e: Dictionary) -> bool:
	return e.has("opened") and J.n(e.opened) >= J.n(L_GameData.S.run.turn) and L_GameGateRules.hasSt(e, "sundered")


## What a foe's shield and mending are still worth in this round.
static func weary() -> float:
	return clampf(1.0 - (J.n(L_GameData.S.run.turn) - WEARY) * 0.25, 0.0, 1.0) if on else 1.0


## Hexed and hasted: a round in which it has already acted does not count.
static func lasting(u, k: String, t):
	if not on or k not in ["hexed", "hasted"] or not L_GameData.S.get("run") is Dictionary: return t
	var key = L_GameRuns.fxKey(u)
	var ord_: Array = _rnd(L_GameData.S.run).ord
	return J.n(t) + (1.0 if not ord_.is_empty() and (J.eq(key, "p") or ord_.any(func(x): return x.k == key and x.done)) else 0.0)


## Is there a place for the foes who wait?
static func gap() -> int:
	return FIELD - L_GameRuns.liveFoes().size() if on else FIELD


## As many of them as there are places.
static func fill(r: Dictionary) -> Array:
	var late: Array = r.rank2
	var n := gap()
	if late.size() > n: r["rank2"] = late.slice(n)
	else: r.erase("rank2")
	return late.slice(0, n)


## The foes of a room weighed for rounds instead of presses, before it begins. Those past FIELD wait (rank2). r.weigh: [the
## kind of fight] at night, with how much its foes have in the Crypt's trial (L_GameNight.fight).
static func weigh(r: Dictionary, list: Array) -> void:
	var w = r.get("weigh")
	r.erase("weigh")
	r.erase("rank2")
	if list.is_empty(): return
	var all := 0.0
	for e in list: all += J.n(e.maxHp)
	var was: float = all / maxf(1.0, L_GameWake.round_of(1, L_GameData.S.army))   # the whole army's rounds: the old fight
	var easy: bool = not w is Array and all < L_GameWake.EASY * L_GameWake.round_of(list.size(), L_GameData.S.army) and L_GameWake.can(r)
	var rounds: float
	var bite: float
	if w is Array and w.size() > 1:
		rounds = TRIAL[w[0]][0] * w[1]
		bite = TRIAL[w[0]][1]
	elif w is Array and w[0] == "boss":   # the one who has never lost is not cut down to a fair fight
		rounds = maxf(TRIAL.boss[0], all / maxf(1.0, L_GameWake.round_of(1)))
		bite = TRIAL.boss[1] if rounds == TRIAL.boss[0] else TRIAL.room[1]
	else:
		var lord := func(e): return J.t(e.get("boss")) or J.t(e.get("rival")) or J.t(e.get("secret"))
		var kind: String = w[0] if w is Array else ("boss" if list.any(lord) else ("elite" if list.any(func(e): return J.t(e.get("elite"))) else "room"))
		var hard := CLIMBS.any(func(c): return J.t(r.get(c)))
		var top := kind == "boss" and not hard
		var want_: float = HARD_BOSS if hard and kind == "boss" else (BOSS_OLD[0] if top and easy else ROUNDS[kind])
		var span: Array = HARD_SPAN if hard else (BOSS_SPAN if top else SPAN)
		var bites: Array = HARD_BITE if hard else (BOSS_BITE if top else BITE)
		rounds = want_ if easy else want_ * clampf(pow(was / want_, HARD_PULL if hard else PULL), span[0], span[1])
		bite = (BOSS_OLD[1] if top else EASE) if easy else clampf(was / rounds, bites[0], bites[1]) * (HARD_HIT.tw if J.t(r.get("tw")) else 1.0)
		bite *= (1.0 + field().size()) / (1.0 + L_GameData.S.army.size())   # those behind take none of the blows, so more of them find you
		if top:
			rounds *= BOSS_GATE.get(int(J.n(r.di)), 1.0)
			for e in list:
				if lord.call(e) and J.t(e.get("abil")): e["abilT"] = J.n(e.get("abilT")) + BOSS_LATE[int(easy)]
	rounds *= pow(minf(1.0, (1.0 + FIELD) / (1.0 + field().size())), CROWD)
	var s := 1.0
	if rounds > NEVER_ROUNDS and list.any(func(e): return e.has("never")):
		s = pow(rounds / NEVER_ROUNDS, 1.0 - NEVER_LONG)
		rounds /= s
	var k := rounds * L_GameWake.round_of(1) * maxf(1.0, float(list.size()) / FIELD) / maxf(1.0, all)
	for e in list:
		var part := J.n(e.hp) / maxf(1.0, J.n(e.maxHp))   # one that comes in wounded stays so
		L_GameNight._scale(e, k, bite)
		if e.has("never"): e["never"] = s
		if part < 1.0: e["hp"] = maxf(1.0, J.m_round(J.n(e.maxHp) * part))
	L_GameWake.seen = [snappedf(was, 0.01), int(easy)]
	if easy: L_GameWake.rouse(r, list, bite)
	if list.size() > FIELD:
		r["rank2"] = list.slice(FIELD)
		list.resize(FIELD)


## A record counted in turns is measured anew here, where a turn is a round. The one of the old rules stays inside the new
## one as `was`; `n` marks the new. A better score (less is better): [what to keep, whether it beat another]; else null.
static func rec(o, key: String, nu: Dictionary):
	var old = o if o is Dictionary else null
	var new_: bool = old != null and J.t(old.get("n"))
	var than = old if new_ == on else (old.get("was") if new_ else null)
	if than is Dictionary and J.n(nu[key]) >= J.n(than.get(key)): return null
	if on:
		nu["n"] = 1.0
		if new_ and old.get("was") is Dictionary: nu["was"] = old.was
		elif old != null and not new_: nu["was"] = {key: old.get(key), "day": old.get("day")}
	elif new_:
		var both: Dictionary = old.duplicate()
		both["was"] = {key: nu[key], "day": nu.get("day")}
		nu = both
	return [nu, than is Dictionary]


## What stands beside such a record on the pages.
static func rec_note(o, key: String) -> String:
	if not o is Dictionary: return ""
	if J.t(o.get("n")): return " &middot; old rules: " + J.s(J.n(o.was.get(key))) if o.get("was") is Dictionary else ""
	return " &middot; old rules" if want else ""


## A fighter by its key, or null.
static func fighter(k):
	for u in L_GameRuns.allies() + _or_list(L_GameData.S.run.get("enemies")):
		if J.eq(L_GameRuns.fxKey(u), k): return u
	return null


# What a fight remembers, cleared with ONE_FIGHT: who is up, the turns, who rests, who taunts and for how many more of its
# turns, whose Focus has broken a blow, which extra orders are spent, the turns the last press played, and who of yours stands (field).
static func _rnd(r: Dictionary) -> Dictionary:
	if not r.get("rnd") is Dictionary:
		r["rnd"] = {"now": "p", "ord": [], "rest": {}, "taunt": {}, "broke": {}, "extra": {}, "beats": [], "here": {}}
		for m in L_GameData.S.army.filter(func(x): return J.n(x.hp) > 0.0 and not J.t(x.get("thrall"))).slice(0, FIELD): r.rnd.here[J.key(m.uid)] = true
	return r.rnd


static func _turn(u, side: String) -> Dictionary:
	return {"k": L_GameRuns.fxKey(u), "side": side, "done": false, "lost": false, "waited": false}


static func _next(d: Dictionary):
	for x in d.ord:
		if not x.done: return x
	return null


## A turn begins: its numbers start from nothing.
static func _beat(r: Dictionary, k: String) -> void:
	r["fx"] = {}
	_rnd(r).beats.append({"k": k, "fx": r.fx})
	L_Fx.fxe("turn", k)


static var _fight := {}   # the marks (_rnd) of the fight that the press being played was made in


## The last blow brought the next wave of a siege: that is another fight, which you open. The turns just played are still shown.
static func _another(r: Dictionary) -> bool:
	if is_same(r.get("rnd"), _fight): return false
	var d := _rnd(r)
	if d.beats.is_empty(): d.beats = _fight.beats + [{"k": "", "fx": r.fx}]
	return true


## After every turn: the fallen are counted, the fight may be won or lost, a boss may change, and whoever aimed at somebody
## out of reach aims again. False when the fight is over.
static func _goes_on(r: Dictionary) -> bool:
	if not J.eq(L_GameData.S.mode, "battle") or _another(r):
		return false
	if J.n(L_GameData.S.player.hp) <= 0.0 and J.t(L_GameGateRules.playerFalls()):
		return false
	L_GameRuns.checkDeaths()
	if L_GameRuns._all_down(r) and (not J.eq(L_GameData.S.mode, "battle") or L_GameRuns.liveFoes().is_empty() or _another(r)):
		return false
	L_GamePhasesTown.checkPhase()
	_taunts(r)
	for e in L_GameRuns.liveFoes():
		if e.get("it") is Dictionary and not J.t(L_GameGateRules.intentOk(e)):
			L_GameGateRules.rollIntent(e)
	return true


## On to the next of yours who can act, through the foes before them; or to the end of the round.
static func _go(r: Dictionary) -> void:
	var d := _rnd(r)
	while true:
		var o = _next(d)
		if o == null:
			break
		var u = fighter(o.k)
		if u == null or J.n(u.hp) <= 0.0:
			o.done = true
			continue
		d.now = o.k
		if o.side == "you":
			if not o.waited: _begins(r, u)
			if not J.t(L_GameBossKits.lockedNow(u)):
				return
			o.done = true   # roots and the lock take one turn, whenever it comes
			o.lost = true
			u.erase("lock")
			u.erase("root")
			d.rest.erase(J.key(u.uid))
			_beat(r, o.k)
		else:
			o.done = true
			if o.get("again") and J.t(u.get("charging")): continue   # he gathers
			o.lost = J.t(u.get("stun"))
			_beat(r, o.k)
			var hp := J.n(L_GameData.S.player.hp)
			var at = u.it.get("t") if u.get("it") is Dictionary else null
			var mv := _gathers(u)
			var named = u.get("edictT")
			var side := L_GameRuns.allies().filter(func(a): return J.n(a.hp) > 0.0).map(func(a): return [a, J.n(a.hp)]) if mv != "" else []
			var he: Dictionary = u
			var abil = he.get("abil")
			if o.get("again"): he["abil"] = null   # a strike, and no step nearer to his great blow
			var how := L_GameRuns.foe_turn(he)
			if o.get("again"): he["abil"] = abil
			if how == L_GameRuns.OVER:
				return
			if mv != "" and _held(r, u, mv, named, side): _open(r, u)
			if _goes_on(r) and J.n(u.hp) > 0.0:
				L_GameGateRules.haste_foe(u, at)
			if J.n(L_GameData.S.player.hp) < hp: J.fcall(L_Scenes.sfx, ["hurt"])
		if not _goes_on(r):
			return
	d.ord = []   # before the end of the round, so that it counts for nobody's conditions
	d.now = "p"
	_beat(r, "")
	L_GameRuns.round_end(L_GameData.S.player.hp)
	if _goes_on(r): _step_up(r)


## The great blow of BLOWS that this foe is gathering, or "".
static func _gathers(e: Dictionary) -> String:
	var mv := J.s(e.get("move") if e.get("move") else e.get("abil")) if J.t(e.get("charging")) else ""
	return mv if mv in BLOWS else ""


## Its blow has come: did it cost your side nothing, or did a vanguard who taunts take it? side: [each of yours, its health
## before]; named: whom the Edict was meant for, who takes it for nobody.
static func _held(r: Dictionary, e: Dictionary, mv: String, named, side: Array) -> bool:
	if J.t(e.get("charging")): return false
	var hurt := side.filter(func(x): return J.n(x[0].hp) < x[1] or J.n(J.g(r.fx.get(L_GameRuns.fxKey(x[0])), "d")) > 0.0)
	return hurt.is_empty() or (mv in ["sunder", "edict"] and hurt.any(func(x): return taunting(x[0]) and not J.eq(L_GameRuns.fxKey(x[0]), named)))


## Its great blow was stopped.
static func _open(r: Dictionary, e: Dictionary) -> void:
	if not L_GameGateRules.addSt(e, "sundered", OPEN): return
	e["opened"] = J.n(r.turn) + OPEN - 1.0
	L_GameRuns.mark(e, 0.0, 0.0)


## One of yours is up: what it did until its next turn is over.
static func _begins(r: Dictionary, m: Dictionary) -> void:
	var t: Dictionary = _rnd(r).taunt
	if t.has(J.key(m.uid)):
		t[J.key(m.uid)] -= 1.0
		if t[J.key(m.uid)] <= 0.0: t.erase(J.key(m.uid))
	if r.get("hold") is Dictionary and J.eq(r.hold.get("uid"), m.uid): r.erase("hold")
	_goes_on(r)


## r.taunt, which the rest of the rules read: is anybody taunting?
static func _taunts(r: Dictionary) -> void:
	var t: Dictionary = _rnd(r).taunt
	r["taunt"] = 1.0 if L_GameData.S.army.any(func(m): return t.has(J.key(m.uid)) and J.n(m.hp) > 0.0) else 0.0


## The role's own move.
static func _role(r: Dictionary, m: Dictionary, tg) -> void:
	var d := _rnd(r)
	if d.rest.has(J.key(m.uid)): d.extra[_extra()] = true
	d.rest[J.key(m.uid)] = true
	if not J.t(r.get("cmd")): r["cmd"] = {}
	var first := not J.t(r.cmd.get(m.role))
	r.cmd[m.role] = true
	if first: L_GamePlayer.tally("commands")   # titles count a role's first in a fight, as they counted the orders
	match m.role:
		"vanguard":
			d.taunt[J.key(m.uid)] = 1.0 + (1.0 if J.t(L_GameExp.elderCmdr()) else 0.0) + (1.0 if J.eq(m.get("spec"), "bastion") else 0.0)
			J.fcall(L_GameRuns.log_, ["Taunt: " + J.s(m.nick) + " bellows, and every foe turns on it.", "ok"])
		"striker":
			var all := L_GameRuns.liveFoes().filter(func(e): return _gathers(e) != "")
			r["focus"] = true
			L_GameRuns.minion_turn(m)
			r["focus"] = false
			for e in all: if not J.t(e.get("charging")): _open(r, e)
		"reaper":
			if first: L_GamePhyl.corrExec()
			r["execute"] = true
			L_GameRuns.minion_turn(m)
			r["execute"] = false
		"mender":
			var a: Dictionary = tg if tg is Dictionary else L_GameData.S.player
			var you := J.eq(a.get("id"), "p")
			var k := "shield" if you else "mw"
			var w := J.m_round(J.n(m.atk) * SHIELD * (2.0 if L_GameRuns.liveFoes().any(func(e): return J.t(e.get("charging"))) else 1.0) * (J.n(L_GameExp.ELDER_SHIELD) if J.t(L_GameExp.elderCmdr()) else 1.0))
			a[k] = maxf(J.n(_num(a.get(k))), minf(J.m_round(_full(a) * 0.6), J.n(_num(a.get(k))) + w))
			L_GameRuns.mark(a, 0.0, 0.0)
			L_Fx.fxe("ward", a)
			J.fcall(L_GameRuns.log_, ["Bone Shield: " + J.s(m.nick) + " wards " + ("you" if you else ("itself" if is_same(a, m) else J.s(a.nick))) + ".", "ok"])
		"hexer":
			var e = tg if tg is Dictionary else L_GameRuns.currentTarget()
			if e is Dictionary:
				var row = L_GameGateRules.rowOf(e)
				for x in L_GameRuns.liveFoes():
					if L_GameGateRules.rowOf(x) == row and J.t(L_GameKits.reachable(x)):
						L_GameArmy.hexHit(m, x, 1.0)
						L_GameRuns.mark(x, 0.0, 0.0)
				J.fcall(L_GameRuns.log_, ["Curse: " + J.s(m.nick) + " speaks, and the whole row hears it.", "ok"])
	J.fcall(L_Scenes.sfx, ["skill"])


## Each of these lets a role move go without its rest, once a fight: the Extra Order charm, the Saint, Royal Command.
static func _extra() -> String:
	var r: Dictionary = L_GameData.S.run
	var used: Dictionary = _rnd(r).extra
	if J.eq(r.get("charm"), "ch_order") and not used.has("charm"): return "charm"
	if J.t(L_GamePhyl.formIs("saint")) and not used.has("saint"): return "saint"
	return "set" if L_GameMakes.set_on(5) and not used.has("set") else ""


## Does its role move stop a great blow that is being gathered?
static func _answers(d: Dictionary, m: Dictionary) -> bool:
	return L_GameRuns.liveFoes().any(func(e): return J.t(e.get("charging")) and ((m.role == "striker" and not d.broke.has(J.key(m.uid)))
		or (m.role == "mender" and J.mc_includes(L_GameGateRules.chargeInfo(e).ans, "ward"))
		or (m.role == "vanguard" and (e.get("move") if e.get("move") else e.get("abil")) in ["sunder", "edict"])))


static func _full(a: Dictionary) -> float:
	return J.n(L_GamePlayer.pMax()) if J.eq(a.get("id"), "p") else J.n(a.maxHp)


static func _num(x) -> float:
	return J.n(x) if J.t(x) else 0.0


static func _or_list(x) -> Array:
	return x if x is Array else []
