class_name L_GameWake
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_Fx = preload("res://game/fx.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameNight = preload("res://game/game_night.gd")
const L_GameNights = preload("res://game/game_nights.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameTurns = preload("res://game/game_turns.gd")
@warning_ignore_restore("shadowed_global_identifier")
## A gate you have outgrown wakes. When a room would fall to your army in a turn or two, a second rank waits below: as
## many again (three guards for a boss), who come up on your second turn, or at once when the first have fallen (rank2,
## game_fights.gd). They are weighed on your army, as the foes of a night are, so a late room stays a few decisions
## instead of one blow. Skills, crits and gear effects are not weighed: a better build is still faster.

static var ON := true      # the balance bot's "off":["wake"]
static var FROM := 30.0    # your level before any gate wakes: a young game keeps its own pace
static var EASY := 1.5     # a room with less health than this many of your rounds (round_of) wakes
static var LAST := 2.5     # and its second rank has this many rounds of health in all
static var BITE := 0.16    # each of them hits for this share of the middling body on your side
static var BOSS := 4.0     # a boss in such a room has at least this many rounds of health
static var WIDE := 1.0     # with Corpse Explosion learned, every foe past the first counts for this much more
const GUARDS := 3
# What a leader comes up already gathering, by the room. Taunt answers the first, Bone Ward the second, the
# Focus order the third; a freeze breaks any. From Brutal the third is the Edict, which executes (Guard or Taunt).
const WAIL := 0.45
const MOVES := ["sunder", "wail", "hymn"]


## Is this a run whose rooms can wake: a gate you have the level for, not a fight that sets its own foes.
static func can(r: Dictionary) -> bool:
	if not ON or L_GameNight.on: return false
	for k in ["trial", "wk", "sv", "rg", "rk", "tw", "rift", "siege"]:
		if J.t(r.get(k)): return false
	return J.ge(L_GameData.S.player.lvl, maxf(FROM, L_GameData.tierRec(r.di, J.n(r.get("heat")))))


## What your side takes off n foes in one turn: the army's plain blows (or those of `who`), and the better of your Strike and
## your Siphon.
static func round_of(n: int, who = null) -> float:
	var a := 0.0
	for m in who if who is Array else L_GameTurns.field(): a += J.n(m.atk) if J.gt(m.hp, 0.0) else 0.0
	var you := maxf(J.n(L_GamePlayer.pAtk()) * J.n(L_GameData.dmgMul()), J.n(L_GamePlayer.pSiph()) * J.n(L_GameData.pierceMul(1.0)) * J.n(L_GamePlayer.skMul()))
	return (a * J.n(L_GameData.dmgMul()) + you) * (1.0 + (WIDE * (n - 1) if J.gt(L_GameData.sk("blast"), 0.0) else 0.0))


## The middling body on your side: a blow that yours can take must not fell you, who have a fraction of their health.
static func body() -> float:
	var h := 0.0
	var army := L_GameTurns.field()
	for m in army: h += J.n(m.maxHp)
	var p := J.n(L_GamePlayer.pMax())
	return pow(p, L_GameNights.HERO) * pow(maxf(p, h / maxf(1.0, army.size())), 1.0 - L_GameNights.HERO)


static func wake(r: Dictionary, list: Array, boss) -> void:
	r.erase("rank2")
	seen = [-1.0, 0]
	if list.is_empty() or list.any(func(e): return J.t(e.get("rival"))) or not can(r): return
	var b := round_of(list.size())
	var left := 0.0
	for e in list: left += J.n(e.hp)
	seen = [snappedf(left / b, 0.01), 0]
	if left >= b * EASY: return
	seen[1] = 1
	var late := []
	for i in GUARDS if J.t(boss) else list.size():
		L_GameRuns.spawnOne(late, r.di, maxf(J.n(list[0].lvl), J.n(L_GameData.S.player.lvl) - 4.0))
	var sum := 0.0
	b = round_of(late.size())
	for e in late: sum += J.n(e.maxHp)
	for e in late:
		_least(e, b * LAST * J.n(e.maxHp) / sum)
		e["atk"] = maxf(J.n(e.atk), J.m_round(body() * BITE))
	if J.t(boss): _least(list[0], round_of(1) * BOSS)   # the boss has great moves of its own
	else: _leaders(r, late)
	r["rank2"] = late


static func _leaders(r: Dictionary, late: Array) -> void:
	var n := int(J.n(r.get("room")))
	for i in mini(2 if n > 0 else 1, late.size()):   # past the first room two gather at once, and one order does not stop both
		var mv: String = MOVES[(int(r.di) + n + i) % MOVES.size()]
		late[i]["lead"] = "edict" if mv == "hymn" and J.n(r.get("heat")) >= 2.0 else mv


## The same room when every fighter has its turn (L_GameTurns.weigh): no second rank, those in it bite and lead themselves.
static func rouse(r: Dictionary, list: Array, k: float) -> void:
	for e in list: e["atk"] = maxf(J.n(e.atk), J.m_round(body() * BITE * k))
	if not list.any(func(e): return J.t(e.get("boss"))): _leaders(r, list)


## The second rank is up (rankIn): its leaders are already gathering, so you have this one turn to answer.
static func lead(late: Array) -> void:
	for e in late:
		if not J.t(e.get("lead")): continue
		L_GameGateRules.giveAbility(e, e.lead, 1.0)   # and again a turn sooner than a boss would
		e.erase("lead")
		e["abilT"] = 1.0
		L_GameGateRules.bossTurn(e)


## Grave Wail: a share of your own health, so it weighs the same on every build; a ward raised this turn takes it whole.
static func wail(e: Dictionary) -> void:
	var r: Dictionary = L_GameData.S.run
	if J.eq(r.get("warded"), r.turn):
		J.fcall(L_GameRuns.log_, [J.s(e.name) + "'s Grave Wail breaks on your Bone Ward.", "ok"])
		return
	var d = J.m_round(J.n(L_GamePlayer.pMax()) * WAIL)
	var felt = L_GameRuns.blowOn(L_GameData.S.player, d)
	L_GameRuns.hurtAlly(L_GameData.S.player, d)
	L_Fx.fxe("hurt", L_GameData.S.player, {"crit": 1.0})
	J.fcall(L_GameRuns.log_, [J.s(e.name) + "'s Grave Wail strikes you for " + J.s(felt) + ".", "bad"])


static var seen := []   # for the log of the bots: how many rounds the last room held, and whether it woke


static func _least(e: Dictionary, hp: float) -> void:
	if J.n(e.maxHp) >= hp: return
	e["maxHp"] = J.m_round(hp)
	e["hp"] = e.maxHp
