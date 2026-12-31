# R113: what a worn piece does for the whole army, not only for you. Every ordinary piece is one of seven makes (its
# "kind"); each make is a rule, so the choice between two pieces of a tier is a choice of how you fight. A set of three
# has a rule too. The rules are shares of the army's own numbers, so they mean the same on day 5 and on day 100.
class_name L_GameMakes
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameTurns = preload("res://game/game_turns.gd")
@warning_ignore_restore("shadowed_global_identifier")

static var MAKES = null       # kind -> {name, desc}; "#" in desc is the rule's number for that piece
static var MAKE_V = null      # kind -> the number at a Throne piece (percent, or points)
static var MAKE_LEAN = null   # kind -> the stat it grows with
static var MAKE_TIER = null   # share of it by set (Rat Warren .. Vane Abbey)
static var SET_RULE = null    # set -> {name, desc}
static var ON = true          # the bots' "off":["makes"] turns every rule here off

const UQ_KIND := {"echo": "wa", "execute": "wa", "cleave": "wa", "hellfire": "wa", "lifedrain": "wb", "chorus": "wb"}   # a unique weapon keeps its kind's rule beside its own power
const LEAN := 1.5   # a piece that grows with a stat is worth (1 + LEAN x that stat's share of your points)
# Since gear reaches the army (R113) foes are this much tougher, by gate, then on a Tower floor, so the clears stay where they were.
const FOE_K := [1.0, 1.03, 1.08, 1.12, 1.07, 1.06, 1.04]
const TOWER_K := 1.05
const RIVAL_K := 1.1   # and the rival this much
const SWARM_K := 0.04
const VAULT_COLD := 2.0
const SMOULDER := 1.5
const CHOIR_HEAL := 0.04
const THORNWALL := 0.25
const WAKE_MAX := 4
const HEADSMAN := 1.75
const ARC_K := 1.35
const ECHO_N := 3
const THORN_ROW := 0.4
const INFERNAL := 0.15
const EDGE_K := 0.10
const WELL_K := 0.10
const SPEAR_K := 0.12
const BLAST_K := 0.08
const WILL_COST := 8.0
const WILL_HP := 0.25
const BONE_HP := 5.0
const HIDE_DR := 5.0
const RITE_HEAL := 0.08

static func _top() -> void:
	MAKES = J.data("game_makes", "MAKES")
	MAKE_V = J.data("game_makes", "MAKE_V")
	MAKE_LEAN = J.data("game_makes", "MAKE_LEAN")
	MAKE_TIER = J.data("game_makes", "MAKE_TIER")
	SET_RULE = J.data("game_makes", "SET_RULE")

# ------------------------------------------------------------------ what is worn
static func kind(d) -> String:   # the make a piece follows; "" for a unique armor or relic, which has only its own power
	if not d is Dictionary: return ""
	var k: String = UQ_KIND.get(d.get("flag"), "") if J.t(d.get("uq")) else J.s(d.get("kind"))
	return k if MAKE_V.has(k) else ""

static func value(id) -> float:   # a piece's rule number; 0 without a rule
	var d = J.gi(L_GameData.ITEM, id)
	var k := kind(d)
	if k == "": return 0.0
	return J.m_round(J.n(MAKE_V[k]) * J.n(MAKE_TIER[int(J.n(d.set))]) * (1.0 + LEAN * share(MAKE_LEAN.get(k))))

static func share(stat) -> float:   # how much of your points sits in one stat, 0 to 1
	var st = J.g(L_GameData.S.get("player"), "stats")
	if stat == null or not st is Dictionary: return 0.0
	var all := 0.0
	for k in st: all += J.n(st[k])
	return J.n(st.get(stat, 0.0)) / all if all > 0.0 else 0.0

static func worn(k: String) -> float:   # the rule number of the make you wear, 0 without it
	if not ON: return 0.0
	var eq = L_GameData.S.get("equip")
	if not eq is Dictionary: return 0.0
	for it in eq.values():
		if not it is Dictionary: continue
		var d = L_GameData.ITEM.get(it.get("id"))
		if d is Dictionary and kind(d) == k: return value(it.id)
	return 0.0

static func set_on(i: int) -> bool:   # three pieces of set i worn (its unique counts)
	return ON and J.n(L_GameGateRules.setCount(float(i))) >= 3.0

static func rule(k: String, v, cap := false) -> String:   # cap: starts a sentence
	var t: String = J.s(MAKES[k].desc).replace("#", J.s(v))
	return t[0].to_upper() + t.substr(1) if cap else t

static func text(d) -> String:   # the piece's rule, as a power line ("Blade: ...")
	var k := kind(d)
	return "" if k == "" else J.s(MAKES[k].name) + ": " + rule(k, value(d.id))

static func line(d) -> String:   # that rule on the item's card, in the open: it is what you choose by
	var t := text(d)
	return "" if t == "" else "<div class=\"i-mk\">" + t + "</div>"

static func set_txt(i) -> String:   # ", Vermin: ..." after a set's three-piece numbers
	var r = SET_RULE.get(J.s(i))
	return "" if r == null else "; " + J.s(r.name) + ": " + J.s(r.desc)

static func gate_k(di) -> float: return FOE_K[clampi(int(J.n(di)), 0, FOE_K.size() - 1)]

static func foe(s, k):   # a foe's HP and attack
	if ON:
		s.hp = J.m_round(J.n(s.hp) * k)
		s.atk = J.m_round(J.n(s.atk) * k)
	return s

# ------------------------------------------------------------------ your minions' blows
static func _strongest():
	var best = null
	for m in L_GameTurns.field():
		if J.n(m.hp) > 0.0 and (best == null or J.n(m.atk) > J.n(best.atk)): best = m
	return best

static func _bodies(r) -> int:   # bodies lying in the room that nobody raised or burst
	var n := 0
	for c in J.iter(r.get("corpses")):
		if not J.t(J.g(c, "tried")): n += 1
	return n

static func hit_k(m, tg) -> float:   # every blow a minion lands goes through this
	var r = L_GameData.S.get("run")
	if not ON or not r is Dictionary or not tg is Dictionary: return 1.0
	var k := 1.0
	var turn := J.n(r.get("turn", 0.0))
	if tg.get("mkT") != null and J.n(tg.mkT) >= turn: k += J.n(tg.mkV)
	if tg.get("spT") != null and J.n(tg.spT) >= turn: k += J.n(tg.spV)
	if r.get("rouse") != null and J.n(r.rouse) == turn: k += worn("wb") / 100.0
	var v := worn("tb")
	if v > 0.0: k += v / 100.0 * mini(WAKE_MAX, _bodies(r))
	v = worn("tc")
	if v > 0.0 and is_same(m, _strongest()): k += v / 100.0
	if set_on(0): k += SWARM_K * L_GameTurns.field().filter(func(x): return J.n(x.hp) > 0.0).size()
	if J.t(L_GameData.hasFlag("execute")) and J.n(tg.hp) < J.n(tg.maxHp) * 0.35: k *= HEADSMAN
	var w := J.n(L_GameData.sk("soulwell"))
	if w > 0.0 and (J.n(tg.get("stun", 0.0)) > 0.0 or J.t(L_GameGateRules.hasSt(tg, "chilled"))): k *= 1.0 + WELL_K * w
	return k

static func _mark(e, v: float) -> void:   # the Strike's mark: the army's blows on e, until the end of your next turn
	if v <= 0.0 or J.n(e.hp) <= 0.0: return
	var turn := J.n(L_GameData.S.run.get("turn", 0.0))
	e["mkV"] = maxf(v, J.n(e.get("mkV", 0.0)) if J.n(e.get("mkT", 0.0)) >= turn else 0.0)
	e["mkT"] = turn + 1.0

static func speared(t, rk) -> void:   # Bone Spear cracks its target open for the army, beside any Blade's mark
	if not ON or J.n(t.hp) <= 0.0: return
	t["spV"] = SPEAR_K * J.n(rk)
	t["spT"] = J.n(L_GameData.S.run.get("turn", 0.0)) + 1.0

static func burst(rk) -> float:   # Corpse Explosion: what the army's attack adds to the blast on each foe
	return J.n(L_GamePlayer.cmd().a) * BLAST_K * J.n(rk) if ON else 0.0

static func struck(t, main := false) -> void:   # after your Strike lands on t (main) or its arc catches t
	if not ON: return
	var v := worn("wa") / 100.0
	_mark(t, v + (ARC_K - 1.0 if J.t(L_GameData.hasFlag("cleave")) else 0.0))
	if not main: return
	if J.t(L_GameData.hasFlag("hellfire")):   # Hellmaw's fire marks every foe it scorches
		for o in J.iter(L_GameRuns.liveFoes()): _mark(o, v)
	var e_ := J.n(L_GameData.sk("edge"))
	if e_ > 0.0:   # Necrotic Edge: the wound is as deep as the dead you command
		L_GameGateRules.addDot(t, "poison", (J.n(L_GamePlayer.pAtk()) * 0.1 + J.n(L_GamePlayer.cmd().a) * EDGE_K) * e_ * J.n(L_GameData.pierceMul(1.0)), 3.0)

static func echo(t) -> void:   # the Key-Blade: your three strongest minions strike with you, Strike or Siphon
	var up: Array = L_GameTurns.field().filter(func(m): return J.n(m.hp) > 0.0)
	up.sort_custom(func(x, y): return J.n(x.atk) > J.n(y.atk))
	for m in up.slice(0, ECHO_N):
		if J.n(t.hp) <= 0.0:   # the foe is down: the rest go on to the next one
			var left: Array = L_GameRuns.liveFoes()
			if left.is_empty(): return
			t = left[0]
		var d = J.fcall(L_GameRuns.hit, [J.n(m.atk) * J.n(L_GameData.dmgMul()) * J.n(L_GameGateRules.hexK(m)) * J.n(L_GameRuns.breakK(m, t))])
		L_GameRuns.hurtFoe(t, d, L_GameData.minionType(m))
		J.fcall(L_GameRuns.log_, ["Echo: " + J.s(m.nick) + " strikes with you for " + J.s(d) + ".", "ok"])

# ------------------------------------------------------------------ skills and wards
static func cast() -> void:   # after you cast any skill
	if not ON: return
	if worn("wb") > 0.0: L_GameData.S.run["rouse"] = L_GameData.S.run.get("turn", 0.0)
	if set_on(3):
		for m in L_GameTurns.field():
			if J.n(m.hp) > 0.0: L_GameRuns.healAlly(m, J.m_round(J.n(m.maxHp) * CHOIR_HEAL))

static func cooldown(cd, cost):   # the Talisman: the first skill of a room costs nothing and is ready again at once
	var r = L_GameData.S.get("run")
	var v := worn("ta")
	if v <= 0.0 or not r is Dictionary or J.n(r.get("chU", 0.0)) >= v: return cd
	r["chU"] = J.n(r.get("chU", 0.0)) + 1.0
	var P = L_GameData.S.player
	P.mana = minf(J.n(L_GamePlayer.pMana()), J.n(P.mana) + J.n(cost))
	return 0.0

static func ward(k: float, cap: float) -> void:
	if k <= 0.0: return
	for m in L_GameTurns.field():
		if J.n(m.hp) > 0.0:
			m["mw"] = maxf(J.n(m.get("mw", 0.0)), minf(J.m_round(J.n(m.maxHp) * cap), J.n(m.get("mw", 0.0)) + J.m_round(J.n(m.maxHp) * k)))

static func warded() -> void:   # after Bone Ward: the Robe spreads it over the dead
	ward(worn("ab") / 100.0, worn("ab") / 50.0)

static func room() -> void:   # a room begins
	var r = L_GameData.S.get("run")
	if not r is Dictionary: return
	J.del(r, "chU")
	J.del(r, "rouse")
	J.del(r, "dwU")
	J.del(r, "cmd2")
	ward(worn("ab") / 100.0, worn("ab") / 50.0)
	if ON and J.t(L_GameData.hasFlag("infernal")): ward(INFERNAL, INFERNAL)
	if set_on(1):
		for e in J.iter(r.get("enemies")): L_GameGateRules.addSt(e, "chilled", VAULT_COLD)

static func mended(h):   # Sanguine Rites reaches the dead too
	var v := J.n(L_GameData.sk("sanguine")) if ON else 0.0
	return h if v <= 0.0 else J.m_round(J.n(h) * (1.0 + RITE_HEAL * v))

static func again(role) -> bool:   # Royal Command: an order given this room can be given once more
	var r = L_GameData.S.get("run")
	return r is Dictionary and set_on(5) and J.t(J.gi(r.get("cmd"), role)) and not J.t(J.gi(r.get("cmd2"), role))

static func said(role) -> void:
	var r = L_GameData.S.run
	if not r.get("cmd2") is Dictionary: r["cmd2"] = {}
	r.cmd2[role] = true

static func wound(u, d):   # the Barrow's set: wounds your side lays burn deeper
	return J.n(d) * SMOULDER if u is Dictionary and u.get("uid") == null and u.get("id") != null and not J.eq(u.id, "p") and set_on(2) else d

static func refund() -> void:   # Soul Harvest: a kill brings every waiting skill a turn nearer
	var cd = L_GameData.S.run.get("cd")
	if cd is Dictionary:
		for k in cd: cd[k] = maxf(0.0, J.n(cd[k]) - 1.0)

# ------------------------------------------------------------------ blows on your side
static func taken(a, d):   # plate and Calcified Hide shield the front row
	if not ON or J.eq(a.get("id"), "p") or not J.eq(L_GameGateRules.rowOf(a), "f"): return d
	var v := worn("aa") + HIDE_DR * J.n(L_GameData.sk("calcify"))
	return d if v <= 0.0 else maxf(1.0, J.m_round(J.n(d) * (1.0 - v / 100.0)))

static func thorns(e, tg, d) -> void:   # a front-row minion was hit: the Orchard's set and the Ember Mantle bite back
	if not ON or J.n(e.hp) <= 0.0 or J.eq(tg.get("id"), "p") or not J.eq(L_GameGateRules.rowOf(tg), "f"): return
	var k := (THORNWALL if set_on(4) else 0.0) + (THORN_ROW if J.t(L_GameData.hasFlag("thorns")) else 0.0)
	if k > 0.0: L_GameRuns.hurtFoe(e, maxf(1.0, J.m_round(J.n(d) * k * (1.0 - J.n(L_GameData.foeArmor())))))

static func hold(a) -> bool:   # Deathless Will: mana holds a minion up at a quarter of its HP, once a room a rank
	var r = L_GameData.S.get("run")
	var P = L_GameData.S.player
	if not ON or not r is Dictionary or J.n(r.get("dwU", 0.0)) >= J.n(L_GameData.sk("deathless")) or J.n(P.mana) < WILL_COST: return false
	r["dwU"] = J.n(r.get("dwU", 0.0)) + 1.0
	P.mana = J.n(P.mana) - WILL_COST
	a["hp"] = maxf(1.0, J.m_round(J.n(a.maxHp) * WILL_HP))
	J.fcall(L_GameRuns.log_, ["Deathless Will: " + J.s(a.nick) + " will not go down.", "ok"])
	return true

static func rise() -> void:   # Undying: your army rises with you
	for m in L_GameData.S.army:
		if J.n(m.hp) < J.m_round(J.n(m.maxHp) * 0.3): m["hp"] = J.m_round(J.n(m.maxHp) * 0.3)
