# The two ways that go on and on, as pictures: the Hell Tower with its wardens at their windows (climb) and the Rift with
# its depths (dive). This is the rules side: it gathers what scripts/screens_climb.gd draws. The numbers and rules are the
# web pages' (ui_valley.gd towerHTML, riftHTML); every press is one of theirs, but for mkpick "tw|floor", which only opens a warden.
class_name L_ScreensClimb
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GameRift = preload("res://game/game_rift.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_Screens = preload("res://game/screens.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
const L_UiPanels = preload("res://game/ui_panels.gd")
const L_UiValley = preload("res://game/ui_valley.gd")
@warning_ignore_restore("shadowed_global_identifier")

static func tx(s) -> String:
	return L_Screens.tx(s)

static func _res(res, hits) -> Array:   # what these foes fear, resist and deal
	return L_Screens._tree("<p class=\"u-sub\">" + J.s(L_UiPanels.resTag(res, hits)) + "</p>")

# ------------------------------------------------------------------ the Hell Tower
static func tower_html() -> String:
	var S0 := L_Screens.S()
	var T_: Dictionary = S0.get("tower")
	var got: Dictionary = T_.get("got", {})
	var best := J.n(T_.get("best"))
	var watch: bool = J.gt(S0.get("watches"), 0.0)
	var TW = L_GameData.TW
	var pct := func(k: String) -> String: return J.s(J.m_round(J.n(J.g(TW, k)) * 100.0))
	var o := {"title": tx("The Hell Tower"), "best": int(best), "uniq": [got.size(), int(J.length_(L_GameData.TW_UNIQ))], "l_uniq": tx("Uniques claimed"), "l_best": tx("Highest floor"),
		"q": tx("A separate climb from the gates. Each floor is a single fight; between floors you raise the dead and climb on. A warden waits on every tenth floor and carries a unique item. The first time you break a warden its unique is guaranteed. After that it drops " + pct.call("repeat") + "% of the time, as gold if you already carry it. Wardens grow wrathful if the fight drags on. A climb uses one watch, and floors you have cleared become checkpoints."
			+ (" Tower foes wear " + pct.call("armor") + "% armor." if J.t(J.g(TW, "armor")) else ""))}
	o["ws"] = []
	var names := J.to_array(L_GameData.TW_BOSS)
	var next := mini(int(best / 10.0) * 10 + 10, 100)
	var keys := range(names.size()).map(func(i): return str((i + 1) * 10)).filter(func(f): return best >= float(f) - 10.0)
	var pick := L_Screens._picked("tw", keys, str(next))
	for i in names.size():
		var f := (i + 1) * 10
		var seen := best >= f - 10
		var w := {"f": f, "seen": seen, "beat": best >= f, "next": f == next and best < f, "sel": str(f) == pick, "a": "mkpick", "k": "tw|" + str(f), "on": seen, "name": tx(names[i]) if seen else "???",
			"ic": L_Screens._ic(L_UiIcons.ico(names[i], 5.0, {"boss": true})) if seen else {}}
		w["tip"] = tx("Floor " + str(f)) + " · " + w.name if seen else tx("Reach floor " + str(f - 9) + " to learn what waits here.")
		o.ws.append(w)
		if not w.sel: continue
		var pan := {"f": tx("Floor " + str(f)), "name": w.name, "ic": w.ic, "beat": w.beat, "rec": tx("Recommended Lv " + J.s(L_GameData.recLv(float(f))) + "+"), "items": []}
		for id in J.to_array(J.gi(L_GameData.TW_IDS, float(f))) if J.t(J.gi(L_GameData.TW_IDS, float(f))) else []:
			var it := L_Screens.item({"id": id})
			it["got"] = J.t(got.get(id))
			pan.items.append(it)
		pan["l_got"] = tx("Owned")
		o["pan"] = pan
	if J.t(L_GamePhasesTown.towerOpen()):
		var st := J.to_array(L_GameData.towerStarts())
		o["starts"] = st.map(func(f): return L_Screens._btn("tower", f, "Floor " + J.s(f), watch, f == st[-1]))
		o["l_start"] = tx("Begin the climb from")
		o["rec"] = tx("Floor " + J.s(st[-1]) + ": Recommended Lv " + J.s(L_GameData.recLv(st[-1])) + "+")
		o["cost"] = tx("1 watch" if watch else "No watches left")
		o["watch"] = watch
		o["res"] = _res(L_GameData.TOWER_RES, L_GameData.TOWER_HITS)
	else:
		o["shut"] = tx("The Tower opens once " + J.s(J.g(L_GamePhasesTown.OPEN_AT, "tower")) + " gates are cleared, from level " + J.s(J.g(TW, "unlock")) + ".")
	o["abyss"] = tx("Endless &middot; every 10th floor: gold + legendary") if best >= 100.0 else tx("Beyond floor 100 lies the Abyss, a climb with no top.")
	return _done("climb", o)

# ------------------------------------------------------------------ the Rift
static func rift_html() -> Variant:
	var S0 := L_Screens.S()
	if not J.t(L_GameSkillsMarket.riftOpen()): return L_UiValley.riftHTML()   # still shut: one line
	var tree := L_Screens._tree(J.s(L_UiValley.riftHTML()))
	var by := {}   # the page's own buttons: what they say and whether they can be pressed
	for b in L_Screens._btns(tree):
		by[J.s(b.a) + ("|" + J.s(b.k) if J.s(b.a) in ["rdep", "rsig"] else "")] = {"a": b.a, "k": b.get("k"), "label": J.s(b.label), "on": b.get("on", true), "sel": b.get("sel", false), "tip": J.s(b.get("tip", ""))}
	var best := J.n(L_GameSkillsMarket.riftBest())
	var picked = L_UiIcons.ui.get("rd")
	var n := clampf(J.n(picked) if J.t(picked) else best + 1.0, 1.0, best + 1.0)
	var o := {"title": tx("The Rift"), "n": int(n), "best": int(best), "l_best": tx("deepest"), "l_n": tx("Depth " + J.s(n)), "less": by.get("rdep|-1"), "more": by.get("rdep|1"), "enter": by.get("rift"),
		"facts": tx("Foes Lv " + J.s(L_GameSkillsMarket.riftLvl(n)) + "+ &middot; x" + J.s(J.mc_toFixed(L_GameSkillsMarket.riftMul(n), 1.0)) + " strength" + (" &middot; new depth" if n > best else "")),
		"res": _res(L_GameData.riftRes(n), J.gi(L_GameData.GATE_HITS, 5.0)), "steps": []}
	o.enter["primary"] = true
	o.less["tip"] = tx("One depth higher")
	o.more["tip"] = tx("One depth deeper")
	for d in range(maxi(1, int(n) - 3), maxi(1, int(n) - 3) + 7):   # the way down round the depth picked; a guardian every fifth
		var g = L_GameRift.guardAt(float(d))
		o.steps.append({"d": d, "sel": d == int(n), "deep": d <= int(best), "g": tx(J.g(g, "name")) if J.t(g) else "", "ic": L_Screens._ic(L_UiIcons.ico(J.g(g, "name"), 5.0, {"boss": true})) if J.t(g) else {}})
	var guard = L_GameRift.guardAt(n)
	if J.t(guard):
		o["guard"] = tx("A guardian waits at the bottom:") + " " + tx(J.g(guard, "name")) + " · " + ", ".join(J.to_array(J.g(guard, "moves")).map(func(m): return tx(J.g(J.gi(L_GameGateRules.BOSS_ABIL, m), "name"))))
	# the sigils: each a seal, its rule on hover
	var open := int(J.n(L_GameRift.sigOpenN())) if J.t(L_GameRift.sigOpenN()) else 0
	o["sig_t"] = tx("Sigils") + " · " + J.s(J.length_(L_GameRift.sigPicked())) + "/" + J.s(L_GameRift.SIGIL_MAX)
	o["shards"] = [int(J.n(L_GameRift.riftShards())), tx("Rift Shards")]
	o["sig_q"] = tx("Sigils open once your deepest dive reaches depth " + J.s(L_GameRift.SIGIL_AT) + ". Each makes a dive harder and pays more for it.")
	o["sigs"] = []
	var ids := J.to_array(L_GameRift.SIGIL_IDS)
	for i in ids.size():
		var s0 = J.gi(L_GameRift.SIGILS, ids[i])
		var b: Dictionary = by.get("rsig|" + J.s(ids[i]), {"a": "rsig", "k": J.s(ids[i]), "on": false})
		o.sigs.append({"a": b.a, "k": b.k, "on": b.get("on", true), "sel": J.t(J.mc_includes(L_GameRift.sigPicked(), ids[i])), "shut": i >= open, "id": J.s(ids[i]), "name": tx(J.g(s0, "name")), "rew": tx("+" + J.s(J.m_round(J.n(J.g(s0, "rew")) * 100.0)) + "%"),
			"tip": tx(J.g(s0, "name")) + "\n" + tx(J.g(s0, "desc"))})
	if by.has("runlock"): o["unlock"] = by.runlock
	# the week's dive
	var p = L_GameRift.weekPlan()
	var wb = L_GameRift.weekBest()
	var top = J.g(J.g(S0.get("rift"), "wk"), "top") if J.t(S0.get("rift")) and J.t(J.g(S0.get("rift"), "wk")) else null
	o["week"] = {"t": tx("Weekly dive &middot; week " + J.s(J.g(p, "w"))),
		"q": tx("The same rooms all week, from depth 1 down, one room a depth, a guardian every " + J.s(L_GameRift.GUARD_EVERY) + "th. No watch, no XP, gold or gear: a new weekly best pays a shard per " + J.s(L_GameRift.WEEK_SHARD) + " depths it adds, and from depth " + J.s(L_GameRift.RB_AT) + " a Riftborn piece."),
		"best": [tx("Best this week"), int(J.n(wb)) if J.t(wb) else 0], "top": [tx("Best ever"), int(J.n(top)) if J.t(top) else 0],
		"sigs": J.to_array(J.g(p, "sig")).map(func(k): return {"id": J.s(k), "name": tx(J.g(J.gi(L_GameRift.SIGILS, k), "name")), "tip": tx(J.g(J.gi(L_GameRift.SIGILS, k), "name")) + "\n" + tx(J.g(J.gi(L_GameRift.SIGILS, k), "desc"))}),
		"btns": ["wdive", "wagain", "rheart"].filter(func(k): return by.has(k)).map(func(k): return by[k])}
	return _done("dive", o)

static func _done(k: String, o: Dictionary) -> String:
	o["k"] = k
	L_Screens._lists[k] = o
	return "<section class=\"win\">" + L_Screens._place(k) + "</section>"
