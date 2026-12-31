class_name L_GameKeep
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_Fx = preload("res://game/fx.gd")
const L_GameArmy = preload("res://game/game_army.gd")
const L_GameBossKits = preload("res://game/game_boss_kits.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameKits = preload("res://game/game_kits.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameTurns = preload("res://game/game_turns.gd")
@warning_ignore_restore("shadowed_global_identifier")
## Keepsakes (docs/design/systems/04-army.md, "Keepsakes"): what one of yours can wear for good, and what it does in a
## fight because of it. Each is one of a kind and comes from one place only: the hunter of a gate, beaten or settled by
## night, or a deep mark in the Tower, the Rift, the Pit or the Trials. Going further there makes it stronger, twice.
##
## A keepsake is a charm: it lies in the same pouch (S.charms) and in the same place on a minion (m.charm), as {k, src}.
## S.keep: {key: its strength, 1 to 3}. In a fight, S.run.kp holds what they remember until the room is over.

const MOST := 3
## key -> its name, what it does ("#": its number for each strength), whose face it carries, the gate whose hunter
## leaves it or the activity that does, and what each strength asks for.
const THINGS := {
	"kp_tail": {"n": "Tail-knot", "s": "When it kills, it strikes the next foe at once for #% of a blow.", "v": [90.0, 105.0, 120.0], "gate": 0},
	"kp_lock": {"n": "Warden's lock", "s": "Each turn it takes the first blow meant for you, half as hard, and strikes back for #% of a blow.", "v": [75.0, 100.0, 125.0], "gate": 1},
	"kp_ember": {"n": "Ember splinter", "s": "Its blows burn for #% of its attack. A foe already burning passes the fire to all the others.", "v": [12.0, 16.0, 20.0], "gate": 2},
	"kp_tooth": {"n": "Bishop's tooth", "s": "Whenever you cast a skill, it strikes at once for #% of a blow.", "v": [60.0, 75.0, 90.0], "gate": 3},
	"kp_root": {"n": "Iron root", "s": "Foes it hits are rooted for a turn, # of them each fight.", "v": [1.0, 2.0, 3.0], "gate": 4},
	"kp_crown": {"n": "Pale circlet", "s": "It does not strike. Your strongest other minion strikes once more, for #% of a blow.", "v": [150.0, 180.0, 210.0], "gate": 5},
	"kp_mask": {"n": "Blank mask", "s": "When another of yours falls, it mends and takes on #% of their attack for the fight.", "v": [60.0, 80.0, 100.0], "gate": 6},
	"kp_step": {"n": "Hundredth step", "s": "Its blows grow #% harder every turn of a fight, eight times at most.", "v": [12.0, 15.0, 18.0], "at": [20, 50, 80], "from": "Beat the warden of floor # in the Hell Tower"},
	"kp_edge": {"n": "Torn edge", "s": "Its blow cuts every foe at once, each for #% of it.", "v": [60.0, 75.0, 90.0], "at": [3, 10, 18], "from": "Clear depth # of the Rift"},
	"kp_collar": {"n": "Pit collar", "s": "The hardest hitting foe can strike nobody else, and hits it #% lighter.", "v": [25.0, 35.0, 45.0], "at": [5, 15, 30], "from": "Win # bouts in the Bone Pit"},
	"kp_glass": {"n": "Judge's hourglass", "s": "On the first turn of a fight it strikes twice, the second time for #% of a blow.", "v": [80.0, 100.0, 125.0], "at": [1, 5, 10], "from": "Earn # hearts in the Weekly Trials"}}
const FACE := {"kp_step": "Abaddon, King of Hell", "kp_edge": "The Folded Knight", "kp_collar": "Pit Warden", "kp_glass": "The Iron Inquisitor"}
const BY := {"twWarden": "kp_step", "rifts": "kp_edge", "pitWins": "kp_collar", "trialHearts": "kp_glass"}
const STEPS := 8.0
const MASK_HEAL := 0.25
const LOCK_K := 0.5   # how much of the blow it took reaches it
const BURN_T := 3.0


static func is_keep(c) -> bool:
	return c is Dictionary and THINGS.has(c.get("k"))


static func rank(k) -> int:
	var p = L_GameData.S.get("keep") if L_GameData.S is Dictionary else null
	return clampi(int(J.n(p.get(k))), 0, MOST) if p is Dictionary and p.get(k) != null else 0


static func label(k) -> String:   # its name, with a mark for each strength past the first
	return THINGS[k].n + ["", "", " II", " III"][rank(k)]


static func says(k) -> String:
	var v: float = THINGS[k].v[maxi(0, rank(k) - 1)]
	if k == "kp_step" and L_GameTurns.want: return THINGS[k].s.replace("eight", "four").replace("#", J.s(v * L_GameTurns.STEP))
	return THINGS[k].s.replace("#", J.s(v))


static func face(k) -> String:   # whose picture it carries
	return FACE[k] if FACE.has(k) else J.s(L_GameData.DUNGEONS[THINGS[k].gate].boss[0])


## What brings it, or makes it stronger; "" when there is nothing more to get.
static func ask(k) -> String:
	var t: Dictionary = THINGS[k]
	var r := rank(k)
	if r >= MOST:
		return ""
	if t.has("at"):
		return t.from.replace("#", str(t.at[r]))
	var at := J.s(L_GameData.DUNGEONS[t.gate].name)
	return ("Win a night in " if r == 0 else "Win another night in ") + ("" if at.begins_with("Vane") else "the ") + at.trim_prefix("The ")


static func may(k) -> bool:   # Ironman has no nights, so no hunter leaves anything there
	return not (THINGS[k].has("gate") and J.t(L_GameData.S.get("iron")))


# ------------------------------------------------------------------ getting them
## One more strength of k, up to `to`; the first is the thing itself, laid in the pouch.
static func give(k: String, to: int) -> bool:
	var S_: Dictionary = L_GameData.S
	var was := rank(k)
	to = mini(to, MOST)
	if to <= was or not may(k):
		return false
	if not S_.get("keep") is Dictionary:
		S_["keep"] = {}
	S_.keep[k] = float(to)
	if was == 0:
		if not S_.get("charms") is Array:
			S_["charms"] = []
		S_.charms.append({"k": k, "src": face(k)})
	return true


static func said(k: String, was: int) -> String:   # was: its strength before
	return "A keepsake: " + label(k) + ". It lies with your charms." if was == 0 else "Your keepsake grew stronger: " + label(k) + "."


## A night was won in gate di: what its hunter leaves.
static func night_won(di: float, lines: Array) -> void:
	for k in THINGS:
		var was := rank(k)
		if THINGS[k].get("gate", -1) == int(di) and give(k, was + 1):
			lines.append([said(k, was), "ok"])


## Something was done and counted (L_GamePlayer.tally).
static func on(k: String) -> void:
	if not BY.has(k):
		return
	var it: String = BY[k]
	var n := far(it)
	var to: int = THINGS[it].at.filter(func(x): return n >= x).size()
	var was := rank(it)
	if give(it, to):
		L_GamePlayer.notify(said(it, was), "ok")


static func far(k: String) -> float:   # how far you have come where it is from
	var S_: Dictionary = L_GameData.S
	var r = S_.get("run")
	match k:
		"kp_step": return maxf(J.n(J.g(S_.get("tower"), "best")), J.n(r.get("tw", 0.0)) if r is Dictionary and r.get("tw") != null else 0.0)
		"kp_edge": return maxf(J.n(J.g(S_.get("rift"), "best")) if S_.get("rift") is Dictionary else 0.0, J.n(r.get("rift", 0.0)) if r is Dictionary and J.t(r.get("rift")) else 0.0)
		"kp_collar": return J.n(L_GamePlayer.T_("pitWins"))
	return J.n(L_GamePlayer.T_("trialHearts"))


## A save's keepsakes, made sound: each you have lies in the pouch or on one of `all`, once, and none that you have not.
static func fix(g: Dictionary, all: Array) -> void:
	if not g.has("keep") and not (g.get("charms") is Array and g.charms.any(is_keep)) and not all.any(func(m): return m is Dictionary and is_keep(m.get("charm"))):
		return
	var was = g.get("keep")
	var p := {}
	for k in THINGS:
		var v: float = L_GamePlayer.num(was.get(k), 0.0) if was is Dictionary and was.has(k) else 0.0
		if v >= 1.0:
			p[k] = float(mini(int(v), MOST))
	g["keep"] = p
	var seen := {}
	var ok := func(c) -> bool:
		if not is_keep(c):
			return true
		if seen.has(c.k) or not p.has(c.k):
			return false
		seen[c.k] = true
		c["src"] = face(c.k)
		return true
	for m in all:
		if m is Dictionary and m.has("charm") and not ok.call(m.charm):
			m.erase("charm")
	g["charms"] = (g.charms if g.get("charms") is Array else []).filter(ok)
	for k in p:
		if not seen.has(k):
			g.charms.append({"k": k, "src": face(k)})


# ------------------------------------------------------------------ in a fight
static func num(k: String) -> float:   # its number now
	return THINGS[k].v[maxi(0, rank(k) - 1)]


static func has(m, k: String) -> bool:
	return m is Dictionary and m.get("charm") is Dictionary and m.charm.get("k") == k


## Who wears k in this fight and still stands, or null.
static func who(k: String, but = null):
	for m in L_GameTurns.field():
		if has(m, k) and J.n(m.hp) > 0.0 and not is_same(m, but):
			return m
	return null


static func _mem() -> Dictionary:
	var r: Dictionary = L_GameData.S.run
	if not r.get("kp") is Dictionary:
		r["kp"] = {}
	return r.kp


static func room() -> void:   # a room begins
	if L_GameData.S.get("run") is Dictionary:
		L_GameData.S.run.erase("kp")


static func hit_k(m) -> float:   # every blow it lands goes through this
	if not m is Dictionary or not is_keep(m.get("charm")) or not L_GameData.S.get("run") is Dictionary:
		return 1.0
	var r: Dictionary = L_GameData.S.run
	match m.charm.k:
		"kp_step": return 1.0 + num("kp_step") / 100.0 * minf((J.n(r.get("turn", 1.0)) - 1.0) * (L_GameTurns.STEP if L_GameTurns.on else 1.0), STEPS)
		"kp_mask": return 1.0 + (J.n(r.kp.get("mask", 0.0)) / maxf(1.0, J.n(m.atk)) if r.get("kp") is Dictionary else 0.0)
	return 1.0


static func share(m, d) -> float:   # the Torn edge shares its blow out
	return maxf(1.0, J.m_round(J.n(d) * num("kp_edge") / 100.0)) if has(m, "kp_edge") else J.n(d)


## Its blow has landed on tg for d, of type mt.
static func landed(m, tg, d, mt) -> void:
	if not m is Dictionary or not is_keep(m.get("charm")):
		return
	match m.charm.k:
		"kp_edge":
			for o in L_GameRuns.liveFoes():
				if not is_same(o, tg):
					L_GameRuns.hurtFoe(o, d, mt)
		"kp_ember":
			var b := J.n(m.atk) * num("kp_ember") / 100.0
			if tg.get("dots") is Dictionary and J.t(tg.dots.get("burn")):
				for o in L_GameRuns.liveFoes():
					if not is_same(o, tg):
						L_GameGateRules.addDot(o, "burn", b, BURN_T)
			L_GameGateRules.addDot(tg, "burn", b, BURN_T)
		"kp_root":
			var p := _mem()
			if J.n(tg.hp) > 0.0 and J.n(p.get("root", 0.0)) < num("kp_root") and not J.t(tg.get("stun")):
				p["root"] = J.n(p.get("root", 0.0)) + 1.0
				tg["stun"] = 1.0
				J.fcall(L_GameRuns.log_, ["Iron roots hold " + J.s(tg.name) + ".", "ok"])


## The fallen are counted; tg is whom m struck. What m does on top of its own blow.
static func again(m, tg) -> void:
	if has(m, "kp_tail"):
		var n := 0
		while J.n(tg.hp) <= 0.0 and J.n(m.hp) > 0.0 and n < 8:
			tg = _strike(m, num("kp_tail") / 100.0, "strikes on")
			if tg == null:
				return
			L_GameRuns.checkDeaths()
			n += 1
	elif has(m, "kp_glass") and J.n(L_GameData.S.run.get("turn", 1.0)) == 1.0:
		if _strike(m, num("kp_glass") / 100.0, "strikes again") != null:
			L_GameRuns.checkDeaths()


## The Pale circlet: it gives its turn to the strongest of the others. False when there is nobody to give it to.
static func order(m, by = null) -> bool:   # by: the one you chose
	if not has(m, "kp_crown"):
		return false
	var best = by
	for o in ([] if by != null else L_GameTurns.field()):
		if not is_same(o, m) and J.n(o.hp) > 0.0 and not J.t(L_GameBossKits.lockedNow(o)) and (best == null or J.n(o.atk) > J.n(best.atk)):
			best = o
	if best == null:
		return false
	L_GameRuns.HITTER = best
	if _strike(best, num("kp_crown") / 100.0, "obeys " + J.s(m.nick) + " and strikes") != null:
		L_GameRuns.checkDeaths()
	return true


## You cast a skill, and the fallen are counted.
static func cast() -> void:
	var m = who("kp_tooth")
	if m == null or L_GameRuns.liveFoes().is_empty() or J.t(L_GameBossKits.lockedNow(m)):
		return
	var was = L_GameRuns.HITTER
	L_GameRuns.HITTER = m
	if _strike(m, num("kp_tooth") / 100.0, "answers and strikes") != null:
		L_GameRuns.checkDeaths()
	L_GameRuns.HITTER = was


## A plain blow outside its turn, k of a whole one: on whom, or null.
static func _strike(m, k: float, how: String, t = null):
	if t == null and not L_GameRuns.liveFoes().is_empty():
		t = L_GameGateRules.minionTarget(m)
	if not t is Dictionary:
		return null
	var r: Dictionary = L_GameData.S.run
	var d = J.fcall(L_GameRuns.hit, [J.n(m.atk) * k * J.n(L_GameData.dmgMul()) * (J.n(r.get("frenzyMul")) if J.gt(r.get("frenzy"), 0.0) else 1.0)
		* J.n(L_GameGateRules.hexK(m)) * J.n(L_GameGateRules.rowK(m)) * J.n(L_GameRuns.breakK(m, t)) * J.n(L_GameKits.echoDmg(m, t)) * J.n(L_GameArmy.mfDmg(m, t))])
	d = share(m, d)
	var mt = L_GameData.minionType(m)
	L_GameRuns.hurtFoe(t, d, mt)
	L_Fx.fxe("mhit", t, {"by": L_GameRuns.fxKey(m)})
	J.fcall(L_GameRuns.log_, [J.s(m.nick) + " " + how + " " + J.s(t.name) + " for " + J.s(d) + ".", "ok"])
	landed(m, t, d, mt)
	return t


## The Pit collar: whom foe e must strike, or null.
static func called(e, alive: Array):
	var m = who("kp_collar")
	if m == null or not alive.has(m):
		return null
	var top = null
	for o in L_GameRuns.liveFoes():
		if top == null or J.n(o.atk) > J.n(top.atk):
			top = o
	return m if is_same(e, top) else null


## Foe e's blow of d is about to land on tg: [who takes it, how much].
static func blow(e, tg, d) -> Array:
	if J.eq(tg.get("id"), "p"):
		var m = who("kp_lock")
		if m != null and J.t(L_GameBossKits.hittable(m)) and not J.eq(_mem().get("lock"), L_GameData.S.run.get("turn")):
			_mem()["lock"] = L_GameData.S.run.get("turn")
			J.fcall(L_GameRuns.log_, [J.s(m.nick) + " takes the blow meant for you.", "ok"])
			_mem()["back"] = e.id
			return [m, maxf(1.0, J.m_round(J.n(d) * LOCK_K))]
	return [tg, collared(e, tg, d)]


## The Pit collar: foe e hits its wearer lighter. The sign over the foe says so too (L_GameGateRules.foeBlow).
static func collared(e, tg, d) -> float:
	return maxf(1.0, J.m_round(J.n(d) * (1.0 - num("kp_collar") / 100.0))) if has(tg, "kp_collar") and is_same(called(e, [tg]), tg) else J.n(d)


static func back(e) -> void:   # the blow of e has landed, and the Warden's lock had taken it
	if not L_GameData.S.run.get("kp") is Dictionary or not J.eq(L_GameData.S.run.kp.get("back"), e.id):
		return
	_mem().erase("back")
	var m = who("kp_lock")
	if m != null and J.n(e.hp) > 0.0:
		var was = L_GameRuns.HITTER
		L_GameRuns.HITTER = m
		_strike(m, num("kp_lock") / 100.0, "strikes back at", e)
		L_GameRuns.checkDeaths()
		L_GameRuns.HITTER = was


static func fell(a) -> void:   # one of yours is down
	var m = who("kp_mask", a)
	if m == null or not L_GameData.S.get("run") is Dictionary:
		return
	_mem()["mask"] = J.n(_mem().get("mask", 0.0)) + J.m_round(J.n(a.atk) * num("kp_mask") / 100.0)
	L_GameRuns.healAlly(m, J.m_round(J.n(m.maxHp) * MASK_HEAL))
	J.fcall(L_GameRuns.log_, [J.s(m.nick) + " puts on the face of " + J.s(a.nick) + ".", "ok"])
