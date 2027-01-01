extends SceneTree
# How often the rival and a siege are beaten from bot saves, minutes instead of the hour whole bots take: every save meets
# the rival in each gate it could wait in (a whole run, the bot playing), and fights its siege, "trials" times each.
#   godot --headless --path godot -s res://dev/duels.gd -- '{"saves":["7700.saves"],"trials":3,"kinds":["rival","siege"]}'
# "night" fights what a night in every gate that is open may hold (L_GameNight.fight), by the four strongest: "few" three of
# the gate's own, "weak" the hunter who almost believes you, "strong" the one who has never lost. "tired":[0.5,0.3]: health and mana you come with; "bolt":0.4: and a Crypt bolt just before.
# "saves" are what bots_par.py writes for "saveAt" (<seed>.saves: {day: save}); "days" keeps only those days; "tune" is
# bots.gd's. Prints one "DUEL {...}" line a fight; duels_par.py runs it on every core and sums up.
const BOTS := preload("res://dev/bots.gd")
const Walker := preload("res://dev/night_walker.gd")
const Race := preload("res://scripts/night_race.gd")

var style = null

func bot() -> Dictionary:
	return {"turns": style, "skills": true, "market": true, "full": true, "off": {}, "heat": 1.0, "stats": null, "hw": {}, "hwDay": {}}

func begin(snap: String, s: int) -> void:
	L_GameData.S = J.json_parse(snap)
	J.sk(J.builtin("Math"), "random", LT_BalanceTest.mulberry32(float(s)))
	var S = L_GameData.S
	S.mode = "town"
	S.run = null
	S.watches = 3.0
	L_GamePlayer.syncArmy()
	L_GamePlayer.cmdSync()
	for m in S.army: m.hp = m.maxHp
	S.player.hp = L_GamePlayer.pMax()
	S.player.mana = L_GamePlayer.pMana()

func out(o: Dictionary) -> void:
	print("DUEL " + JSON.stringify(o))

func rival(snap: String, o: Dictionary, trials: int) -> void:
	begin(snap, 1)
	if not J.t(L_GameRivalTrials.rivalOpen.call()) or not J.t(L_GameRivalTrials.rv().get("met")): return
	for g in L_GameRivalTrials.rivalGates():
		for i in trials:
			begin(snap, 7000 + i * 31 + int(g))
			var res := duel(g)
			if res == "": return
			out(o.merged({"kind": "rival", "gate": int(g), "top": int(L_GamePhasesTown.topGate()), "res": res, "succ": J.t(L_GameAfter.succLive())}))

func siege(snap: String, o: Dictionary, trials: int) -> void:
	begin(snap, 1)
	if not J.t(L_GamePhasesTown.siegeOpen.call()): return
	for i in trials:
		begin(snap, 9000 + i * 31)
		var t := int(L_GameSiege2.siegeTier())
		out(o.merged({"kind": "siege", "tier": t, "top": int(L_GamePhasesTown.topGate()), "res": "won" if walls() else "lost"}))

# "reach": n fights a save, foes stronger after each win and weaker after each loss around the target share won ("k" on
# each line): a fit over many saves (duels_par.py --fit) then tells how strong they should be at each level or tier.
func reach(snap: String, o: Dictionary, n: int, kind: String) -> void:
	begin(snap, 1)
	if kind == "rival" and (not J.t(L_GameRivalTrials.rivalOpen.call()) or not J.t(L_GameRivalTrials.rv().get("met"))): return
	if kind == "siege" and not J.t(L_GamePhasesTown.siegeOpen.call()): return
	var goal := 0.7 if kind == "rival" else 0.84
	var hp = L_GameRivalTrials.RIVAL_HP
	var atk = L_GameRivalTrials.RIVAL_ATK
	var st: Array = L_GameSiege2.STIER_K.duplicate()
	var gates = L_GameRivalTrials.rivalGates()
	var x := float(o.get("x0", 0.0))
	for i in n:
		var k := exp(x)
		var won := false
		begin(snap, 11000 + i * 31)
		if kind == "rival":
			L_GameRivalTrials.RIVAL_HP = hp * k
			L_GameRivalTrials.RIVAL_ATK = atk * k
			var res := duel(gates[i % gates.size()])
			if res == "": break
			if res == "short": continue
			won = res == "won"
			out(o.merged({"kind": kind, "k": k, "res": res, "top": int(L_GamePhasesTown.topGate()), "gate": int(gates[i % gates.size()]), "step": int(o.step)}))
		else:
			L_GameSiege2.STIER_K = st.map(func(v): return v * k)
			var t := int(L_GameSiege2.siegeTier())
			won = walls()
			out(o.merged({"kind": kind, "k": k, "res": "won" if won else "lost", "top": int(L_GamePhasesTown.topGate()), "tier": t}))
		x += (1.2 / (1.0 + i * 0.35)) * ((1.0 if won else 0.0) - goal) * 1.5
	L_GameRivalTrials.RIVAL_HP = hp
	L_GameRivalTrials.RIVAL_ATK = atk
	L_GameSiege2.STIER_K = st

func duel(g) -> String:   # "" when the rival cannot come
	var rv: Dictionary = L_GameRivalTrials.rv()
	rv["gi"] = float(g)
	rv["next"] = L_GameData.S.day
	rv["done"] = 0.0
	if not J.t(L_GameRivalTrials.rivalToday()): return ""
	var w0 = L_GamePlayer.T_("rivalWins")
	var l0 = L_GamePlayer.T_("rivalLosses")
	LT_BalanceTest.playRun(bot(), [])
	return "won" if float(L_GamePlayer.T_("rivalWins")) > float(w0) else ("lost" if float(L_GamePlayer.T_("rivalLosses")) > float(l0) else "short")

func night(snap: String, o: Dictionary, trials: int, opts_: Dictionary) -> void:
	begin(snap, 1)
	if not L_GameNights.leads(): return
	var fine := range(7).filter(func(g): return L_GameNights.can(float(g)) and float(L_GameData.S.player.lvl) >= float(L_GameData.SAFE[g]))
	for g in fine:
		for what in opts_.get("whats", ["few", "weak", "strong"]):
			for i in trials:
				begin(snap, 5000 + i * 31 + g)
				if not L_GameNights.begin(float(g), L_GameNights.roster(g).who.slice(0, 4).map(func(m): return m.uid)): return   # nobody to go down with
				if opts_.has("tired"):
					L_GameData.S.player.hp = roundf(L_GamePlayer.pMax() * opts_.tired[0])
					L_GameData.S.player.mana = roundf(L_GamePlayer.pMana() * opts_.tired[1])
					for m in L_GameNight.dead.values(): m.hp = roundf(m.maxHp * opts_.tired[0])
				if opts_.has("bolt"): L_GameNight.rest(opts_.bolt, opts_.bolt, 0.6)
				var r = Walker.GATES[g].new()
				var ids: Array = L_GameData.S.night.went
				var foes: Array = (Race.WITH[g] + [Race.WITH[g][0]]).map(func(k): return r.foe_of(k)) if what == "few" else ([r.foe_of(Race.WITH[g][0]), r.foe_of(Race.WITH[g][1])].slice(0, int(opts_.get("with", 0))) if what == "strong" else [])
				L_GameNight.fight(foes, ids, null if what == "few" else r.hunter[what])
				var t := 0
				var van := vanguard()
				var s: float = L_GameData.S.run.enemies[0].get("never", 1.0) if L_GameData.S.mode == "battle" else 1.0
				LT_BalanceTest._presses = 0
				while L_GameData.S.mode == "battle" and t < 80:
					t += 1
					LT_BalanceTest.play(bot())
				if L_GameData.S.mode == "battle": L_GameNight.over("fled")
				out(o.merged({"kind": "night", "gate": g, "what": what, "res": "won" if L_GameNight.out.how == "won" else "lost", "turns": L_GameNight.out.turns,
					"fall": ids.filter(func(x): return float(L_GameNight.dead[x].hp) <= 0.0).size(), "hero": maxf(0.0, float(L_GameData.S.player.hp)) / float(L_GamePlayer.pMax()), "pow": L_GameData.S.night.pow,
					"presses": LT_BalanceTest._presses, "van": van, "s": s}))
				L_GameNight.end()

# The hardest plain blow (enemy 0, its third round) at a vanguard of yours who taunts: [share of its full health, his great blow, his role]; [] without one.
func vanguard() -> Array:
	var r: Dictionary = L_GameData.S.run
	var v := L_GameTurns.field().filter(func(m): return m.role == "vanguard") if L_GameTurns.on else []
	if v.is_empty() or r.enemies.is_empty(): return []
	var e: Dictionary = r.enemies[0]
	var was = r.turn
	r.turn = 3.0
	var hit := roundf(e.atk * 1.15 * L_GameData.enrage(e))
	r.turn = was
	var worst := 0.0
	for m in v:
		var taunt: Dictionary = L_GameTurns._rnd(r).taunt
		taunt[J.key(m.uid)] = 1.0
		worst = maxf(worst, L_GameRuns.blowOn(m, hit, L_GameData.foeHitType(e)) / m.maxHp)
		taunt.erase(J.key(m.uid))
	return [worst, e.get("abil"), e.role]

func walls() -> bool:
	var w0 = L_GamePlayer.T_("siegeWins")
	L_GamePhasesTown.startSiege()
	LT_BalanceTest.fightSiege(bot())
	return float(L_GamePlayer.T_("siegeWins")) > float(w0)

func _init() -> void:
	var o: Dictionary = J.json_parse(OS.get_cmdline_user_args()[0])
	LT_BotOrder.run_all()
	L_GamePlayer.save = func(): pass
	L_Scenes.SFX["on"] = false
	L_GameData.secretRoll = func(): return false
	style = o.get("turns")
	L_GameTurns.want = style != null   # "turns": "fair" or "plain": every fighter has its turn
	if o.has("tune"): BOTS.tune(o.tune)
	for f in o.saves:
		var by: Dictionary = J.json_parse(FileAccess.get_file_as_string(f))
		for day in by:
			if o.has("days") and not o.days.has(float(day)): continue
			var snap: String = by[day]
			begin(snap, 1)
			var tag := {"save": String(f).get_file().get_basename(), "day": int(day), "lvl": int(L_GameData.S.player.lvl), "ngp": int(L_GameData.S.get("ngp", 0.0)), "x0": 0.0, "step": int(L_GameRivalTrials.rv().get("step", 0.0))}
			var kinds: Array = o.get("kinds", ["rival", "siege"])
			if o.has("reach"):
				for kind in kinds: reach(snap, tag, int(o.reach), kind)
				continue
			if kinds.has("rival"): rival(snap, tag, int(o.get("trials", 3)))
			if kinds.has("night"): night(snap, tag, int(o.get("trials", 3)), o)
			if kinds.has("siege"): siege(snap, tag, int(o.get("trials", 3)))
	J.release()
	quit(0)
