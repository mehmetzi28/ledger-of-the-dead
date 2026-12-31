# Translated from src/ui-ledger.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiLedger
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameAbbey = preload("res://game/game_abbey.gd")
const L_GameAsc = preload("res://game/game_asc.gd")
const L_GameCollection = preload("res://game/game_collection.gd")
const L_GameCuts = preload("res://game/game_cuts.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameDead = preload("res://game/game_dead.gd")
const L_GameFaithStory = preload("res://game/game_faith_story.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameLost = preload("res://game/game_lost.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GamePlayer = preload("res://game/game_player.gd")
const L_GamePlaylog = preload("res://game/game_playlog.gd")
const L_GameScars = preload("res://game/game_scars.gd")
const L_GameSkillsMarket = preload("res://game/game_skills_market.gd")
const L_GameStory = preload("res://game/game_story.gd")
const L_GameTurns = preload("res://game/game_turns.gd")
const L_Screens = preload("res://game/screens.gd")
const L_UiCodex = preload("res://game/ui_codex.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
const L_UiPanels = preload("res://game/ui_panels.gd")
const L_UiRivalTrials = preload("res://game/ui_rival_trials.gd")
const L_UiScreens = preload("res://game/ui_screens.gd")
const L_UiValley = preload("res://game/ui_valley.gd")
@warning_ignore_restore("shadowed_global_identifier")

static func _top():
	pass

static func masteryTag(name = null):
	var t = L_GameData.masteryOf(name)
	if (not (t is Array or t is Dictionary or (t and t == t)) or not J.t((t.get("dmg") if t is Dictionary else J.g(t, "dmg")))):
		return ""
	return ((((((" &middot; <span class=\"mst dim\" title=\"" + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + " in your bestiary: ") + J.s(L_GameData.masteryGives(t))) + "\">") + J.s((t.get("name") if t is Dictionary else J.g(t, "name")))) + "</span>")

static func helpHTML():
	var done = L_UiPanels.stepsDone()
	var _f1 = func(x = null, i = null):
		var ok = false
		var _xs2 = J.exc_save()
		ok = J.mcall(x, J.key(1.0), [])
		if J.exc != null:
			var _e = J.exc_take()
		J.exc_restore(_xs2)
		return (((((((("<div class=\"tt-row step" + (" on" if (ok is Array or ok is Dictionary or (ok and ok == ok)) else "")) + "\"><div><h4><span class=\"step-n\">") + J.s(("&#10003;" if (ok is Array or ok is Dictionary or (ok and ok == ok)) else J.add(i, 1.0)))) + "</span> ") + J.s((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)))) + "</h4><div class=\"u-sub\">") + J.s((x[2] if x is Array and x.size() > 2 else J.gi(x, 2.0)))) + "</div></div></div>")
	var _f3 = func(x_1 = null):
		return (((((((("<div class=\"tt-row" + (" on" if J.t((x_1[2] if x_1 is Array and x_1.size() > 2 else J.gi(x_1, 2.0))) else "")) + "\"><div><h4>") + J.s((x_1[0] if x_1 is Array and x_1.size() > 0 else J.gi(x_1, 0.0)))) + "</h4><div class=\"u-sub\">") + J.s((x_1[1] if x_1 is Array and x_1.size() > 1 else J.gi(x_1, 1.0)))) + "</div></div>") + ("<span class=\"u-tag ok\">Open</span>" if J.t((x_1[2] if x_1 is Array and x_1.size() > 2 else J.gi(x_1, 2.0))) else "")) + "</div>")
	var _f4 = func(k = null):
		return J.mc_toUpperCase(k)
	var _f5 = func(r = null):
		return J.g(J.gi(L_GameFaithStory.CMDS, r), "name")
	return ((((((((((((((((((((((((("<section class=\"win\" aria-labelledby=\"h-help\"><h2 class=\"win-h\" id=\"h-help\">How to play &middot; first steps " + J.s(done)) + "/") + J.s((float(L_UiPanels.FIRST_STEPS.size()) if L_UiPanels.FIRST_STEPS is Array else J.length_(L_UiPanels.FIRST_STEPS)))) + "</h2><h3 class=\"win-title\">Every name in this book answers to you.</h3>") + ("<div class=\"btns\"><button class=\"btn primary\" data-a=\"tab\" data-k=\"gates\">Begin: to the gates</button></div>" if (J.le(done, 1.0) and J.eq(L_GameData.S.get("day"), 1.0)) else "")) + "<p class=\"lede\">Each day has ") + J.s(L_GameData.WATCHES)) + " watches; a gate or the Tower uses one. These steps tick off as you play.</p>") + "<div class=\"items\">") + J.mc_join(J.mc_map(L_UiPanels.FIRST_STEPS, _f1), "")) + "</div>") + "<p class=\"group-h\">What opens later</p><div class=\"items\">") + J.mc_join(J.mc_map(L_UiPanels.HELP_LATER(), _f3), "")) + "</div>") + "<p class=\"group-h\">Keys in battle</p><p class=\"help-p\">1 Strike, 2 Soul Siphon, 3 Bone Ward, 4 to 9 your skills, R your ultimate (from level ") + J.s(L_GamePhasesTown.ULT_LV)) + "), Q and W potions, ") + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_UiScreens.ORDER_KEYS]), _f4), " ")) + " orders (") + J.mc_join(J.mc_map(J.call_static("Object", "values", [L_UiScreens.ORDER_KEYS]), _f5), ", ")) + "), and ] and [ to change target. Tab moves between buttons as usual.</p>") + "<p class=\"group-h\">Saving</p><p class=\"help-p\">The game saves itself after every action, and keeps your save from the start of each of the last ") + J.s(L_GamePlayer.BAK_N)) + " days. In a gate or the Tower it saves as if you had walked out, so closing the game there counts as leaving. A game that another one replaces is put aside: Bring a save on the title screen opens it again.</p>") + "<div class=\"btns\"><button class=\"btn small primary\" data-a=\"tab\" data-k=\"codex\">Open the Codex: every rule and number</button></div></section>")

static func loreHTML():
	var _f1 = func(st = null):
		return (J.gi(L_GameData.S.get("story"), (st.get("id") if st is Dictionary else J.g(st, "id"))) if J.t(L_GameData.S.get("story")) else L_GameData.S.get("story"))
	var seen = J.mc_filter(L_GameFaithStory.STORY, _f1)
	var _f2 = func(a = null, b = null):
		return (J.n(J.gi(L_GameData.S.get("story"), (b.get("id") if b is Dictionary else J.g(b, "id")))) - J.n(J.gi(L_GameData.S.get("story"), (a.get("id") if a is Dictionary else J.g(a, "id")))))
	var last = J.gi(J.mc_sort(J.mc_slice(seen), _f2), 0.0)
	var np = (L_GameData.S.get("pages") if J.t(L_GameData.S.get("pages")) else 0.0)
	var h = ((((((((("<section class=\"win\" aria-labelledby=\"h-lore\"><h2 class=\"win-h\" id=\"h-lore\">Lore</h2><h3 class=\"win-title\">What the Ledger has told you</h3>" + "<p class=\"lede\">The story unfolds as you play: passages for the gates, the Tower and the milestones along the way, and torn pages of the Ledger&#39;s own history. ") + J.s((float(seen.size()) if seen is Array else J.length_(seen)))) + "/") + J.s((float(L_GameFaithStory.STORY.size()) if L_GameFaithStory.STORY is Array else J.length_(L_GameFaithStory.STORY)))) + " passages, ") + J.s(np)) + "/") + J.s((float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES)))) + " pages.</p>")
	var a_1 = [null]
	a_1[0] = 1.0
	while J.lt(a_1[0], (float(L_GameFaithStory.ACTS.size()) if L_GameFaithStory.ACTS is Array else J.length_(L_GameFaithStory.ACTS))):
		var _f4 = func(st_1 = null):
			return J.eq((st_1.get("act") if st_1 is Dictionary else J.g(st_1, "act")), a_1[0])
		var all = J.mc_filter(L_GameFaithStory.STORY, _f4)
		var _f5 = func(st_2 = null):
			return (J.gi(L_GameData.S.get("story"), (st_2.get("id") if st_2 is Dictionary else J.g(st_2, "id"))) if J.t(L_GameData.S.get("story")) else L_GameData.S.get("story"))
		var got = J.mc_filter(all, _f5)
		var _f6 = func(st_3 = null):
			return J.eq((st_3.get("act") if st_3 is Dictionary else J.g(st_3, "act")), (J.n(a_1[0]) - 1.0))
		var _f7 = func(st_4 = null):
			return (J.gi(L_GameData.S.get("story"), (st_4.get("id") if st_4 is Dictionary else J.g(st_4, "id"))) if J.t(L_GameData.S.get("story")) else L_GameData.S.get("story"))
		if ((not J.t((float(got.size()) if got is Array else J.length_(got))) and J.gt(a_1[0], 1.0)) and not J.mc_some(J.mc_filter(L_GameFaithStory.STORY, _f6), _f7)):
			break
		var _f8 = func(x = null, y = null):
			return (J.n(J.gi(L_GameData.S.get("story"), (x.get("id") if x is Dictionary else J.g(x, "id")))) - J.n(J.gi(L_GameData.S.get("story"), (y.get("id") if y is Dictionary else J.g(y, "id")))))
		var _f9 = func(st_5 = null):
			return (((((((("<details class=\"chron\"" + (" open" if J.eq(st_5, last) else "")) + "><summary>") + J.s((st_5.get("t") if st_5 is Dictionary else J.g(st_5, "t")))) + " <span class=\"dim\">&middot; day ") + J.s(J.gi(L_GameData.S.get("story"), (st_5.get("id") if st_5 is Dictionary else J.g(st_5, "id"))))) + "</span></summary><p>") + J.s(L_GameCuts.storyM(st_5))) + "</p></details>")
		h = (J.s(h) + (((((((("<p class=\"group-h\">" + J.mc_replace(J.gi(L_GameFaithStory.ACTS, a_1[0]), " · ", " &middot; ")) + " &middot; ") + J.s((float(got.size()) if got is Array else J.length_(got)))) + "/") + J.s((float(all.size()) if all is Array else J.length_(all)))) + "</p>") + J.mc_join(J.mc_map(J.mc_sort(got, _f8), _f9), "")) + ((("<p class=\"q-note\">" + J.s(((float(all.size()) if all is Array else J.length_(all)) - (float(got.size()) if got is Array else J.length_(got))))) + " more in this act.</p>") if ((float(got.size()) if got is Array else J.length_(got)) < (float(all.size()) if all is Array else J.length_(all))) else "")))
		a_1[0] = J.n(a_1[0]) + 1.0
	var _f10 = func(P0 = null, i = null):
		return ((((((("<details class=\"chron borrowed\"><summary>" + J.s(J.add(i, 1.0))) + ". Borrowed by ") + J.s(J.g(L_GameData.S.get("rival"), "name"))) + "</summary><p class=\"dim\">The page is gone from the binding. Beat ") + J.s(J.g(L_GameData.S.get("rival"), "name"))) + " to bring it back.</p></details>") if (J.t(L_GameData.S.get("rival")) and J.eq(J.g(L_GameData.S.get("rival"), "page"), i)) else (((((((("<details class=\"chron\"" + (" open" if J.eq(i, (J.n(np) - 1.0)) else "")) + "><summary>") + J.s(J.add(i, 1.0))) + ". ") + J.s((P0.get("t") if P0 is Dictionary else J.g(P0, "t")))) + "</summary><p>") + J.s((P0.get("m") if P0 is Dictionary else J.g(P0, "m")))) + "</p></details>"))
	h = (J.s(h) + (((((("<p class=\"group-h\">Torn pages &middot; " + J.s(np)) + "/") + J.s((float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES)))) + "</p>") + J.mc_join(J.mc_map(J.mc_slice(L_GameFaithStory.LORE_PAGES, 0.0, np), _f10), "")) + ("<p class=\"q-note\">The last pages lie only in Vane Abbey: its bosses, elites and coffers may hold them.</p>" if (J.lt(np, (float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES))) and J.t(L_GameAbbey.abbeyPage(np))) else ((("<p class=\"q-note\">Bosses, Tower wardens, elites and sealed coffers sometimes hold the next page" + ((((", but page " + J.s(J.add(np, 1.0))) + " waits until you reach level ") + J.s(L_GameFaithStory.PAGE_LV(np))) if J.lt(J.g(L_GameData.S.get("player"), "lvl"), L_GameFaithStory.PAGE_LV(np)) else "")) + ". Secret masters always carry one.</p>") if J.lt(np, (float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES))) else "<p class=\"q-note ok\">Every page is home.</p>"))))
	return (J.s(h) + "</section>")

static func recordsHTML():
	var Rc = (L_GameData.S.get("rec") if J.t(L_GameData.S.get("rec")) else {})
	var _f1 = func(v = null):
		return J.mc_toLocaleString((v if (v is Array or v is Dictionary or (v and v == v)) else 0.0))
	var n = _f1
	var _f2 = func(o = null):
		return ((((("<b>" + J.s(J.fcall(n, [(o.get("v") if o is Dictionary else J.g(o, "v"))]))) + "</b> <span class=\"dim\">&middot; day ") + J.s((o.get("day") if o is Dictionary else J.g(o, "day")))) + "</span>") if (o is Array or o is Dictionary or (o and o == o)) else "<span class=\"dim\">not yet</span>")
	var on = _f2
	L_Screens.rec_reset()
	var _f3 = func(t = null, v_1 = null):
		var nat = L_Screens.rec_row(t, v_1)   # R59: a plaque on the native Records screen
		if nat != null: return nat
		return (((("<div class=\"tt-row\"><div><h4>" + J.s(t)) + "</h4></div><div class=\"rec-v\">") + J.s(v_1)) + "</div></div>")
	var row = _f3
	var _f4 = func(k = null):
		return J.g(J.gi(L_GameAsc.ASC_RULES, k), "name")
	var _f5 = func(e = null):
		return (((((("<b>" + J.s(J.g(J.gi(L_GameAbbey.ENDINGS, (e.get("k") if e is Dictionary else J.g(e, "k"))), "name"))) + "</b> <span class=\"dim\">&middot; cycle ") + J.s(J.add((e.get("cycle") if e is Dictionary else J.g(e, "cycle")), 1.0))) + ", day ") + J.s((e.get("day") if e is Dictionary else J.g(e, "day")))) + "</span>")
	var _f6 = func():
		var F = ((Rc.get("riftF") if Rc is Dictionary else J.g(Rc, "riftF")) if J.t((Rc.get("riftF") if Rc is Dictionary else J.g(Rc, "riftF"))) else {})
		var _f7 = func(m = null):
			return J.gt(m, 0.0)
		var _f8 = func(a = null, b = null):
			return (J.n(a) - J.n(b))
		var ks = J.mc_sort(J.mc_filter(J.mc_map(J.call_static("Object", "keys", [F]), J.builtin("Number")), _f7), _f8)
		var _f9 = func(m_1 = null):
			return J.fcall(row, [((("The Rift, depth " + J.s(m_1)) + "&ndash;") + J.s((J.n(J.add(m_1, L_GameGateRules.RIFT_BAND)) - 1.0))), ((((((("<b>" + J.s(J.g(J.gi(F, m_1), "t"))) + (" turn" if J.eq(J.g(J.gi(F, m_1), "t"), 1.0) else " turns")) + "</b> <span class=\"dim\">&middot; depth ") + J.s(J.g(J.gi(F, m_1), "d"))) + " &middot; day ") + J.s(J.g(J.gi(F, m_1), "day"))) + L_GameTurns.rec_note(J.gi(F, m_1), "t") + "</span>")])
		return (J.mc_join(J.mc_map(ks, _f9), "") if J.t((float(ks.size()) if ks is Array else J.length_(ks))) else J.fcall(row, ["The Rift", "<span class=\"dim\">not yet</span>"]))
	var _f10 = func(D_ = null, i = null):
		var o_1 = (J.gi((Rc.get("fast") if Rc is Dictionary else J.g(Rc, "fast")), i) if J.t((Rc.get("fast") if Rc is Dictionary else J.g(Rc, "fast"))) else (Rc.get("fast") if Rc is Dictionary else J.g(Rc, "fast")))
		return J.fcall(row, [(D_.get("name") if D_ is Dictionary else J.g(D_, "name")), (((((("<b>" + J.s((o_1.get("t") if o_1 is Dictionary else J.g(o_1, "t")))) + (" turn" if J.eq(J.g(o_1, "t"), 1.0) else " turns") + "</b> <span class=\"dim\">&middot; day ") + J.s((o_1.get("day") if o_1 is Dictionary else J.g(o_1, "day")))) + ((" &middot; " + J.s(J.g(J.gi(L_GameGateRules.HEAT, (o_1.get("heat") if o_1 is Dictionary else J.g(o_1, "heat"))), "name"))) if (J.t((o_1.get("heat") if o_1 is Dictionary else J.g(o_1, "heat"))) and J.t(J.gi(L_GameGateRules.HEAT, (o_1.get("heat") if o_1 is Dictionary else J.g(o_1, "heat"))))) else "")) + L_GameTurns.rec_note(o_1, "t") + "</span>") if (o_1 is Array or o_1 is Dictionary or (o_1 and o_1 == o_1)) else "<span class=\"dim\">not yet</span>")])
	var h = (((((((((((((((((((((((((("<section class=\"win\" aria-labelledby=\"h-rec\"><h2 class=\"win-h\" id=\"h-rec\">Records</h2><h3 class=\"win-title\">Your best, kept through every New Game+</h3>" + "<div class=\"items\">") + J.s(J.fcall(row, ["Deepest Tower floor", ((((((("<b>" + J.s(J.g((Rc.get("floor") if Rc is Dictionary else J.g(Rc, "floor")), "v"))) + "</b>") + (" <span class=\"dim\">(Abyss)</span>" if J.gt(J.g((Rc.get("floor") if Rc is Dictionary else J.g(Rc, "floor")), "v"), 100.0) else "")) + " <span class=\"dim\">&middot; day ") + J.s(J.g((Rc.get("floor") if Rc is Dictionary else J.g(Rc, "floor")), "day"))) + "</span>") if J.t((Rc.get("floor") if Rc is Dictionary else J.g(Rc, "floor"))) else "<span class=\"dim\">not yet</span>")]))) + J.s(J.fcall(row, ["Ascension", ((("Level " + J.s(L_GameData.S.get("ngp"))) + ((" &middot; " + J.mc_join(J.mc_map(L_GameAsc.ascRules(), _f4), ", ")) if J.t(J.length_(L_GameAsc.ascRules())) else "")) if J.t(L_GameData.S.get("ngp")) else "<span class=\"dim\">not yet</span>")]))) + J.s((J.fcall(row, ["Rewritten gates cleared", (("<b>" + J.s(L_GamePlayer.T_("rewritten"))) + "</b>")]) if J.t(L_GamePlayer.T_("rewritten")) else ""))) + J.s(J.fcall(row, ["Endings", (J.mc_join(J.mc_map(L_GameData.S.get("endHist"), _f5), "<br>") if J.t(J.length_((L_GameData.S.get("endHist") if J.t(L_GameData.S.get("endHist")) else []))) else "<span class=\"dim\">not yet</span>")]))) + J.s(J.fcall(row, ["Biggest single hit", J.fcall(on, [(Rc.get("hit") if Rc is Dictionary else J.g(Rc, "hit"))])]))) + J.s(J.fcall(row, ["Most foes slain in one run", J.fcall(on, [(Rc.get("kills") if Rc is Dictionary else J.g(Rc, "kills"))])]))) + J.s(J.fcall(row, ["Most gold from one run", J.fcall(on, [J.g(Rc, "gold")])]))) + J.s(J.fcall(row, ["Souls spent on ultimates", (((((("<b>" + J.s(J.fcall(n, [(J.n(L_GamePlayer.T_("ults")) * J.n(L_GamePhasesTown.SOUL_MAX))]))) + "</b> <span class=\"dim\">&middot; ") + J.s(J.fcall(n, [L_GamePlayer.T_("ults")]))) + " ultimate") + ("" if J.eq(L_GamePlayer.T_("ults"), 1.0) else "s")) + "</span>")]))) + J.s(J.fcall(row, ["Sieges fought / held", (((("<b>" + J.s(J.fcall(n, [L_GamePlayer.T_("sieges")]))) + "</b> <span class=\"dim\">&middot; ") + J.s(J.fcall(n, [L_GamePlayer.T_("siegeWins")]))) + " held</span>")]))) + J.s(J.fcall(row, ["Highest level", ((("<b>" + J.s(J.g(L_GameData.S.get("player"), "lvl"))) + "</b>") + (((" <span class=\"dim\">&middot; New Game+ " + J.s(L_GameData.S.get("ngp"))) + "</span>") if J.t(L_GameData.S.get("ngp")) else ""))]))) + J.s(J.fcall(row, ["Longest win streak", (J.s(J.fcall(on, [(Rc.get("streak") if Rc is Dictionary else J.g(Rc, "streak"))])) + (((" <span class=\"dim\">&middot; now " + J.s(J.fcall(n, [J.g(L_GameData.S.get("life"), "stk")]))) + "</span>") if (J.t(L_GameData.S.get("life")) and J.t(J.g(L_GameData.S.get("life"), "stk"))) else ""))]))) + J.s(J.fcall(row, ["Most damage taken and survived in one run", J.fcall(on, [(Rc.get("taken") if Rc is Dictionary else J.g(Rc, "taken"))])]))) + J.s(J.fcall(row, ["Highest minion level", J.fcall(on, [(Rc.get("mlv") if Rc is Dictionary else J.g(Rc, "mlv"))])]))) + J.s(J.fcall(row, ["Most traits on a fused minion", J.fcall(on, [(Rc.get("ftr") if Rc is Dictionary else J.g(Rc, "ftr"))])]))) + J.s(J.fcall(row, ["Most gold held at once", J.fcall(on, [(Rc.get("held") if Rc is Dictionary else J.g(Rc, "held"))])]))) + "</div>") + "<p class=\"group-h\">Fastest climbs and dives</p><p class=\"q-note\">The Tower: fewest turns for ten floors in a row in one climb. The Rift: fewest turns to clear a dive, for each band of ") + J.s(L_GameGateRules.RIFT_BAND)) + " depths (a dive at depth 12 counts for 10 and deeper).</p><div class=\"items\">") + J.s(J.fcall(row, [(("Hell Tower, " + J.s(L_GameGateRules.TW_SPLIT)) + " floors"), (((((("<b>" + J.s(J.g((Rc.get("tw10") if Rc is Dictionary else J.g(Rc, "tw10")), "v"))) + (" turn" if J.eq(J.g((Rc.get("tw10") if Rc is Dictionary else J.g(Rc, "tw10")), "v"), 1.0) else " turns")) + "</b> <span class=\"dim\">&middot; day ") + J.s(J.g((Rc.get("tw10") if Rc is Dictionary else J.g(Rc, "tw10")), "day"))) + L_GameTurns.rec_note(Rc.get("tw10"), "v") + "</span>") if J.t((Rc.get("tw10") if Rc is Dictionary else J.g(Rc, "tw10"))) else "<span class=\"dim\">not yet</span>")]))) + J.s(J.fcall(_f6, []))) + "</div>") + "<p class=\"group-h\">Fastest clears</p><p class=\"q-note\">Fewest turns from the first room to the fallen boss, on any difficulty.</p><div class=\"items\">") + J.mc_join(J.mc_map(L_GameData.DUNGEONS, _f10), "")) + "</div>")
	var _f11 = func(B = null, i_1 = null):
		return {"B": B, "i": i_1}
	var _f12 = func(x = null):
		return (J.gi((Rc.get("sec") if Rc is Dictionary else J.g(Rc, "sec")), (x.get("i") if x is Dictionary else J.g(x, "i"))) if J.t((Rc.get("sec") if Rc is Dictionary else J.g(Rc, "sec"))) else (Rc.get("sec") if Rc is Dictionary else J.g(Rc, "sec")))
	var sl = J.mc_filter(J.mc_map(L_GameData.SECRET, _f11), _f12)
	if J.t((float(sl.size()) if sl is Array else J.length_(sl))):
		var _f13 = func(x_1 = null):
			return J.fcall(row, [(("<span class=\"sec-k\">&#9760; " + J.s(J.g((x_1.get("B") if x_1 is Dictionary else J.g(x_1, "B")), "name"))) + "</span>"), (("<span class=\"dim\">first slain day " + J.s(J.gi((Rc.get("sec") if Rc is Dictionary else J.g(Rc, "sec")), (x_1.get("i") if x_1 is Dictionary else J.g(x_1, "i"))))) + "</span>")])
		h = (J.s(h) + (("<p class=\"group-h\">Secret masters</p><div class=\"items\">" + J.mc_join(J.mc_map(sl, _f13), "")) + "</div>"))
	return (J.s(J.add(J.add(J.add(J.add(h, L_UiRivalTrials.rivalCardHTML()), L_UiValley.trialRecHTML()), challengeRecHTML()), plogRecHTML())) + "</section>")

static func challengeRecHTML():
	var H = L_GamePlaylog.chHist()
	if (not J.t(L_GamePlaylog.chOn()) and not J.t((float(H.size()) if H is Array else J.length_(H)))):
		return ""
	var h = ("<p class=\"group-h\">Challenge codes</p>" + ((("<p class=\"q-note\">This game is the challenge <b class=\"num\">" + J.s(J.g(L_GameData.S.get("code"), "c"))) + "</b>. Anyone who starts a new game with this code gets the same valley.</p>") if J.t(L_GamePlaylog.chOn()) else ""))
	if J.t((float(H.size()) if H is Array else J.length_(H))):
		var _f1 = func(x = null):
			return ((((((((((((("<div class=\"tt-row\"><div><h4 class=\"num\">" + J.s(L_GamePhasesTown.cleanText((x.get("c") if x is Dictionary else J.g(x, "c"))))) + "</h4><div class=\"u-sub\">Day ") + J.s(J.bor((x.get("day") if x is Dictionary else J.g(x, "day")), 0.0))) + " &middot; Level ") + J.s(J.bor((x.get("lvl") if x is Dictionary else J.g(x, "lvl")), 0.0))) + " &middot; ") + J.s(J.bor((x.get("gates") if x is Dictionary else J.g(x, "gates")), 0.0))) + " gate") + ("" if J.eq(J.bor((x.get("gates") if x is Dictionary else J.g(x, "gates")), 0.0), 1.0) else "s")) + " cleared &middot; Tower ") + J.s(J.bor((x.get("tower") if x is Dictionary else J.g(x, "tower")), 0.0))) + ((((" &middot; Ironman, " + J.s(J.bor((x.get("iron") if x is Dictionary else J.g(x, "iron")), 0.0))) + " fall") + ("" if J.eq(J.bor((x.get("iron") if x is Dictionary else J.g(x, "iron")), 0.0), 1.0) else "s")) if ((x.get("iron") if x is Dictionary else J.g(x, "iron")) != null) else "")) + "</div></div></div>")
		h = (J.s(h) + (("<div class=\"items\">" + J.mc_join(J.mc_map(J.mc_slice(H, 0.0, 8.0), _f1), "")) + "</div>"))
	return h

static func plogRecHTML():
	var on = L_GamePlaylog.plogOn()
	var _f1 = func(e = null):
		return (e.get("out") if e is Dictionary else J.g(e, "out"))
	var n = J.length_(J.mc_filter(J.g(L_GamePlaylog.plogLoad(), "runs"), _f1))
	return ((((((((((((((("<p class=\"group-h\">Play log</p><p class=\"q-note\">" + ("On. " if (on is Array or on is Dictionary or (on and on == on)) else "Off. ")) + "An optional record of how you play (runs, deaths, choices, time per tab), kept only on this computer and never sent anywhere. ") + J.s(n)) + " run") + ("" if (n is float and n == 1.0) else "s")) + " logged. The Ledger's How I play page reads it.</p>") + "<div class=\"btns\"><button class=\"btn small") + ("" if (on is Array or on is Dictionary or (on and on == on)) else " primary")) + "\" data-a=\"") + ("plogoff" if (on is Array or on is Dictionary or (on and on == on)) else "plogon")) + "\">") + ("Turn the play log off" if (on is Array or on is Dictionary or (on and on == on)) else "Turn the play log on")) + "</button>") + ((("<button class=\"btn small\" data-a=\"plogexp\">Export play log</button><button class=\"btn small warn\" data-a=\"plogclr\">" + ("Press again to clear it" if J.eq(L_UiIcons.ui.get("confirm"), "plc") else "Clear the play log")) + "</button>") if (n is Array or n is Dictionary or (n and n == n)) else "")) + "</div>")

static func playHTML():
	var h = "<section class=\"win\" aria-labelledby=\"h-play\"><h2 class=\"win-h\" id=\"h-play\">How I play</h2><h3 class=\"win-title\">What the play log saw</h3>"
	var nt := L_GamePlaylog.night_stats()
	if (not J.t(L_GamePlaylog.plogOn()) and not J.t(J.length_(J.g(L_GamePlaylog.plogLoad(), "runs"))) and nt[0] == 0):
		return (J.s(h) + "<p class=\"lede\">The play log is off. Turn it on to see where you fall, what you choose and what you never open. It stays on this computer.</p><div class=\"btns\"><button class=\"btn small primary\" data-a=\"plogon\">Turn the play log on</button></div></section>")
	var st = L_GamePlaylog.plogStats()
	var _f1 = func(t = null, v = null):
		return (((("<div class=\"tt-row\"><div><h4>" + J.s(t)) + "</h4></div><div class=\"rec-v\">") + J.s(v)) + "</div></div>")
	var row = _f1
	var _f2 = func(ms = null):
		return (J.s(J.m_max_v([1.0, J.m_round(J.div(J.n(ms), 60000.0))])) + " min")
	var mins = _f2
	var nights := ""
	if nt[0] > 0:
		var ends := []
		for x in [[nt[1], "won"], [nt[2], "came home"], [nt[3], "lost"], [nt[4], "broken off"]]:
			if x[0] > 0:
				ends.append("<span class=\"dim\">&middot; %d %s</span>" % x)
		nights = J.s(J.fcall(row, ["Nights logged", "<b>%d</b> %s" % [nt[0], " ".join(ends)]]))
	if not J.t((st.get("runs") if st is Dictionary else J.g(st, "runs"))) and nights != "":
		return J.s(h) + "<div class=\"items\">" + nights + "</div>" + J.s(plogRecHTML()) + "</section>"
	if not J.t((st.get("runs") if st is Dictionary else J.g(st, "runs"))):
		return (((J.s(h) + "<p class=\"lede\">Nothing logged yet. Finish a run and come back.</p>") + J.s(plogRecHTML())) + "</section>")
	h = (J.s(h) + ((((("<div class=\"items\">" + J.s(J.fcall(row, ["Runs logged", (((((("<b>" + J.s((st.get("runs") if st is Dictionary else J.g(st, "runs")))) + "</b> <span class=\"dim\">&middot; ") + J.s((st.get("clears") if st is Dictionary else J.g(st, "clears")))) + " cleared, ") + J.s((st.get("dn") if st is Dictionary else J.g(st, "dn")))) + " fallen</span>")]))) + nights + J.s(J.fcall(row, ["Time a run", (("<b>" + J.s(J.fcall(mins, [(st.get("ms") if st is Dictionary else J.g(st, "ms"))]))) + "</b> <span class=\"dim\">of play, idle minutes left out</span>")]))) + J.s((J.fcall(row, ["Gate clears", (((("<b>" + J.s(J.m_round((st.get("gClr") if st is Dictionary else J.g(st, "gClr"))))) + "%</b> <span class=\"dim\">&middot; the bot clears ") + J.s(J.m_round((st.get("botClr") if st is Dictionary else J.g(st, "botClr"))))) + "% at the same gates</span>")]) if J.t((st.get("gn") if st is Dictionary else J.g(st, "gn"))) else ""))) + J.s((J.fcall(row, ["Actions a fight", (((("<b>" + J.mc_toFixed((st.get("apr") if st is Dictionary else J.g(st, "apr")), 1.0)) + "</b> <span class=\"dim\">&middot; the bot takes ") + J.mc_toFixed((st.get("bpr") if st is Dictionary else J.g(st, "bpr")), 1.0)) + "</span>")]) if J.t((st.get("rooms") if st is Dictionary else J.g(st, "rooms"))) else ""))) + "</div>"))
	var _f3 = func(a = null, b = null):
		return (J.n((b[1] if b is Array and b.size() > 1 else J.gi(b, 1.0))) - J.n((a[1] if a is Array and a.size() > 1 else J.gi(a, 1.0))))
	var D_ = J.mc_sort(J.call_static("Object", "entries", [(st.get("deaths") if st is Dictionary else J.g(st, "deaths"))]), _f3)
	var _f4 = func(_p0 = null):
		var k = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var n = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return J.fcall(row, [L_GamePhasesTown.cleanText(k), (("<b>" + J.s(n)) + "</b>")])
	h = (J.s(h) + ("<p class=\"group-h\">Deaths by cause</p>" + (((("<div class=\"items\">" + J.mc_join(J.mc_map(J.mc_slice(D_, 0.0, 8.0), _f4), "")) + "</div>") + ((((("<p class=\"q-note\">" + J.s((st.get("unseen") if st is Dictionary else J.g(st, "unseen")))) + " of ") + J.s((st.get("dn") if st is Dictionary else J.g(st, "dn")))) + " killing blows came from a foe whose card showed no intent.</p>") if J.t((st.get("unseen") if st is Dictionary else J.g(st, "unseen"))) else "")) if J.t((float(D_.size()) if D_ is Array else J.length_(D_))) else "<p class=\"lede\">None. Nothing has felled you while the log was on.</p>")))
	if J.t((st.get("picks") if st is Dictionary else J.g(st, "picks"))):
		var _f5 = func(a_1 = null, b_1 = null):
			return (J.n((b_1[1] if b_1 is Array and b_1.size() > 1 else J.gi(b_1, 1.0))) - J.n((a_1[1] if a_1 is Array and a_1.size() > 1 else J.gi(a_1, 1.0))))
		var _f6 = func(_p0 = null):
			var k_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var n_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return J.fcall(row, [L_GamePhasesTown.cleanText((J.gi(L_UiPanels.DOOR_NAMES, k_1) if J.t(J.gi(L_UiPanels.DOOR_NAMES, k_1)) else k_1)), (((("<b>" + J.s(J.m_round((J.div(J.n(n_1), J.n((st.get("picks") if st is Dictionary else J.g(st, "picks")))) * 100.0)))) + "%</b> <span class=\"dim\">&middot; ") + J.s(n_1)) + "</span>")])
		h = (J.s(h) + (("<p class=\"group-h\">Doors chosen</p><div class=\"items\">" + J.mc_join(J.mc_map(J.mc_sort(J.call_static("Object", "entries", [(st.get("doors") if st is Dictionary else J.g(st, "doors"))]), _f5), _f6), "")) + "</div>"))
	var _f7 = func(x = null):
		return J.ge((x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0)), 1000.0)
	var _f8 = func(a_2 = null, b_2 = null):
		return (J.n((b_2[1] if b_2 is Array and b_2.size() > 1 else J.gi(b_2, 1.0))) - J.n((a_2[1] if a_2 is Array and a_2.size() > 1 else J.gi(a_2, 1.0))))
	var T_ = J.mc_sort(J.mc_filter(J.call_static("Object", "entries", [(st.get("tab") if st is Dictionary else J.g(st, "tab"))]), _f7), _f8)
	if J.t((float(T_.size()) if T_ is Array else J.length_(T_))):
		var _f9 = func(_p0 = null):
			var k_2 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var ms_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return J.fcall(row, [L_GamePhasesTown.cleanText((J.gi(L_UiPanels.PLOG_TAB_NAMES, k_2) if J.t(J.gi(L_UiPanels.PLOG_TAB_NAMES, k_2)) else k_2)), (("<b>" + J.s(J.fcall(mins, [ms_1]))) + "</b>")])
		h = (J.s(h) + (("<p class=\"group-h\">Time by tab</p><div class=\"items\">" + J.mc_join(J.mc_map(J.mc_slice(T_, 0.0, 8.0), _f9), "")) + "</div>"))
	var nv = L_GamePlaylog.plogNever()
	var _f10 = func(a_3 = null):
		var _f11 = func(x_1 = null):
			return (("<span>" + J.s(L_GamePhasesTown.cleanText(x_1))) + "</span>")
		return J.mc_join(J.mc_map(a_3, _f11), ", ")
	var sp = _f10
	var _f12 = func(k_3 = null):
		return (J.gi(L_UiPanels.PLOG_TAB_NAMES, k_3) if J.t(J.gi(L_UiPanels.PLOG_TAB_NAMES, k_3)) else k_3)
	var _f13 = func(k_4 = null):
		return J.g(J.gi(L_GamePhasesTown.BUILD, k_4), "name")
	h = (J.s(h) + (((("<p class=\"group-h\">Never opened</p><div class=\"items\">" + J.s(J.fcall(row, ["Tabs", (J.fcall(sp, [J.mc_map((nv.get("tabs") if nv is Dictionary else J.g(nv, "tabs")), _f12)]) if J.t(J.length_((nv.get("tabs") if nv is Dictionary else J.g(nv, "tabs")))) else "<span class=\"dim\">Every tab</span>")]))) + J.s(J.fcall(row, ["Codex pages", ((((("<span>" + J.s(J.length_((nv.get("cx") if nv is Dictionary else J.g(nv, "cx"))))) + " of ") + J.s((float(L_UiCodex.CODEX.size()) if L_UiCodex.CODEX is Array else J.length_(L_UiCodex.CODEX)))) + " Codex pages</span>") if J.t(J.length_((nv.get("cx") if nv is Dictionary else J.g(nv, "cx")))) else "<span class=\"dim\">Every Codex page</span>")]))) + J.s((J.fcall(row, ["Buildings never built", (J.fcall(sp, [J.mc_map((nv.get("bld") if nv is Dictionary else J.g(nv, "bld")), _f13)]) if J.t(J.length_((nv.get("bld") if nv is Dictionary else J.g(nv, "bld")))) else "<span class=\"dim\">None</span>")]) if J.t(L_GamePhasesTown.townOpen()) else ""))) + "</div>"))
	return (J.s(J.add(h, plogRecHTML())) + "</section>")

static func memorialHTML():
	var M = (L_GameData.S.get("memorial") if J.t(L_GameData.S.get("memorial")) else [])
	var town = J.eq(L_GameData.S.get("mode"), "town")
	var list = (M if J.t(L_UiIcons.ui.get("memAll")) else J.mc_slice(M, 0.0, L_UiPanels.MEM_SHOW))
	var h = (("<section class=\"win mem-w\" aria-labelledby=\"h-mem\"><h2 class=\"win-h\" id=\"h-mem\">Memorial" + ((" &middot; " + J.s((float(M.size()) if M is Array else J.length_(M)))) if J.t((float(M.size()) if M is Array else J.length_(M))) else "")) + "</h2><h3 class=\"win-title\">Every name in this book answered to you</h3>")
	if not J.t((float(M.size()) if M is Array else J.length_(M))):
		return (J.s(h) + "<p class=\"lede\">No name has been lost yet.</p></section>")
	var _f1 = func(e = null):
		return J.ge((e.get("st") if e is Dictionary else J.g(e, "st")), 1.0)
	h = (J.s(h) + (J.s(L_UiPanels.brief("mem", "The Ledger keeps the names of those lost for good, shattered after a fight or fallen on a raid. The released are not written here.", "q-note")) + ((("<p class=\"q-note ok mem-hon\">Honoured today: <b>" + J.s(J.g(L_GameData.S.get("honor"), "nick"))) + "</b>. Your army is Remembered until dawn.</p>") if J.t(L_GamePhasesTown.remembered()) else ((("<p class=\"q-note\">Once a day, in town, you may honour one of the Greater or older: the living army has +" + J.s(J.m_round((J.n(L_GamePhasesTown.MEM_HP) * 100.0)))) + "% max HP until dawn.</p>") if J.mc_some(M, _f1) else ""))))
	h = J.add(h, J.add(J.add(mausNote(), L_UiScreens.nameLinesHTML()), L_UiPanels.psRestHTML()))
	var t = L_GamePhasesTown.headTiers()
	h = (J.s(h) + (("<p class=\"q-note mem-head-n\">" + ((((((("Headstones: " + J.s(t)) + " tiers carved. Your minions have +") + J.mc_toFixed((J.n(L_GamePhasesTown.headBonus()) * 100.0), 1.0)) + "% max HP for good, at most +") + J.s(J.m_round((J.n(L_GamePhasesTown.HEAD_CAP) * 100.0)))) + "%.") if (t is Array or t is Dictionary or (t and t == t)) else (("In town you may carve a headstone over any name here and raise it with gold, tier by tier. Each tier gives your minions a little more max HP for good, at most +" + J.s(J.m_round((J.n(L_GamePhasesTown.HEAD_CAP) * 100.0)))) + "% in all."))) + "</p>"))
	var _f2 = func(e_1 = null, i = null):
		var c = L_GamePhasesTown.honourCost(e_1)
		var _f3 = func(t_1 = null):
			return J.g(J.gi(L_GameSkillsMarket.TRAITS, t_1), "name")
		return L_Screens.mem_wrap(e_1, i, (((((((((((((((((((((((((((((((((("<div class=\"mem-row\">" + J.s(L_UiIcons.ico((e_1.get("kind") if e_1 is Dictionary else J.g(e_1, "kind")), (e_1.get("rk") if e_1 is Dictionary else J.g(e_1, "rk")), {"boss": (e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss")), "elite": (e_1.get("elite") if e_1 is Dictionary else J.g(e_1, "elite")), "role": (e_1.get("role") if e_1 is Dictionary else J.g(e_1, "role"))}))) + "<span class=\"rk r") + J.s((e_1.get("rk") if e_1 is Dictionary else J.g(e_1, "rk")))) + "\">") + J.s(J.gi(L_GameData.RANKS, (e_1.get("rk") if e_1 is Dictionary else J.g(e_1, "rk"))))) + "</span><div class=\"mem-t\"><b>") + J.s((e_1.get("nick") if e_1 is Dictionary else J.g(e_1, "nick")))) + "</b> <span class=\"dim\">") + J.s(L_GameSkillsMarket.theName(L_GameSkillsMarket.mName({"name": (e_1.get("name") if e_1 is Dictionary else J.g(e_1, "name")), "stage": (e_1.get("st") if e_1 is Dictionary else J.g(e_1, "st"))})))) + "</span>") + "<div class=\"u-sub\"><span>") + J.s(L_GamePhasesTown.memWhere(e_1))) + "</span> &middot; <span>Day ") + J.s((e_1.get("day") if e_1 is Dictionary else J.g(e_1, "day")))) + "</span> &middot; <span>Lv ") + J.s((e_1.get("lvl") if e_1 is Dictionary else J.g(e_1, "lvl")))) + "</span>") + (((" &middot; <span>Kills " + J.s((e_1.get("kl") if e_1 is Dictionary else J.g(e_1, "kl")))) + "</span>") if J.t((e_1.get("kl") if e_1 is Dictionary else J.g(e_1, "kl"))) else "")) + "</div>") + ((("<div class=\"u-sub mem-tr\">" + J.mc_join(J.mc_map((e_1.get("tr") if e_1 is Dictionary else J.g(e_1, "tr")), _f3), ", ")) + "</div>") if J.t(J.length_((e_1.get("tr") if e_1 is Dictionary else J.g(e_1, "tr")))) else "")) + ((("<div class=\"u-sub mem-bd\">Bonded to " + J.s(L_GamePhasesTown.cleanText((e_1.get("bd") if e_1 is Dictionary else J.g(e_1, "bd"))))) + "</div>") if J.t((e_1.get("bd") if e_1 is Dictionary else J.g(e_1, "bd"))) else "")) + J.s(L_GameStory.stHeadHTML(e_1))) + ("<div class=\"u-sub mem-maus\">Rests in a mausoleum</div>" if J.t((e_1.get("maus") if e_1 is Dictionary else J.g(e_1, "maus"))) else "")) + ((("<div class=\"u-sub mem-hs\">Headstone, tier " + J.s((e_1.get("hs") if e_1 is Dictionary else J.g(e_1, "hs")))) + "</div>") if J.t((e_1.get("hs") if e_1 is Dictionary else J.g(e_1, "hs"))) else "")) + ((("<div class=\"u-sub mem-sp\">" + ("Laid to rest" if J.t((e_1.get("lr") if e_1 is Dictionary else J.g(e_1, "lr"))) else "Left a spirit of its own")) + "</div>") if J.t((e_1.get("sp") if e_1 is Dictionary else J.g(e_1, "sp"))) else "")) + (((("<div class=\"u-sub mem-av\">Avenged on day " + J.s((e_1.get("av") if e_1 is Dictionary else J.g(e_1, "av")))) + ((", in your crypt" if J.eq((e_1.get("avw") if e_1 is Dictionary else J.g(e_1, "avw")), "your crypt") else (", in the Bone Pit" if J.eq((e_1.get("avw") if e_1 is Dictionary else J.g(e_1, "avw")), "the Bone Pit") else (", on the road at " + J.s(L_GamePhasesTown.cleanText((e_1.get("avw") if e_1 is Dictionary else J.g(e_1, "avw"))))))) if J.t((e_1.get("avw") if e_1 is Dictionary else J.g(e_1, "avw"))) else "")) + "</div>") if J.t((e_1.get("av") if e_1 is Dictionary else J.g(e_1, "av"))) else "")) + "</div>") + ("<div class=\"mem-b\">" if (town is Array or town is Dictionary or (town and town == town)) else "")) + J.s(mausBtn(e_1, i))) + ((((((((("<button class=\"btn small\" data-a=\"head\" data-k=\"" + J.s(i)) + "\"") + (" disabled title=\"Not enough gold\"" if J.lt(J.g(L_GameData.S, "gold"), L_GamePhasesTown.headCost(e_1)) else "")) + ">") + ("Raise headstone" if J.t((e_1.get("hs") if e_1 is Dictionary else J.g(e_1, "hs"))) else "Carve a headstone")) + " &middot; ") + J.s(L_GamePhasesTown.headCost(e_1))) + " gold</button>") if ((town is Array or town is Dictionary or (town and town == town)) and J.lt(J.bor((e_1.get("hs") if e_1 is Dictionary else J.g(e_1, "hs")), 0.0), L_GamePhasesTown.HEAD_TOP)) else "")) + J.s((J.add(L_UiPanels.psRubBtn(e_1, i), L_GameDead.dmRestBtn(e_1, i)) if (town is Array or town is Dictionary or (town and town == town)) else ""))) + ((((((("<button class=\"btn small\" data-a=\"honour\" data-k=\"" + J.s(i)) + "\"") + (" disabled title=\"Not enough gold\"" if J.lt(J.g(L_GameData.S, "gold"), c) else "")) + ">Honour &middot; ") + J.s(c)) + " gold</button>") if (((town is Array or town is Dictionary or (town and town == town)) and J.ge((e_1.get("st") if e_1 is Dictionary else J.g(e_1, "st")), 1.0)) and not J.t(L_GamePhasesTown.remembered())) else "")) + ("</div>" if (town is Array or town is Dictionary or (town and town == town)) else "")) + "</div>"))   # R59 B: a headstone on the native Memorial
	h = (J.s(h) + (("<div class=\"mem-list\">" + J.mc_join(J.mc_map(list, _f2), "")) + "</div>"))
	h = J.add(h, L_GameDead.dmLedgerHTML())
	if J.gt((float(M.size()) if M is Array else J.length_(M)), L_UiPanels.MEM_SHOW):
		h = (J.s(h) + (("<div class=\"btns\"><button class=\"linkbtn\" data-a=\"memall\">" + (("Show the newest " + J.s(L_UiPanels.MEM_SHOW)) if J.t(L_UiIcons.ui.get("memAll")) else ("Show all " + J.s((float(M.size()) if M is Array else J.length_(M)))))) + "</button></div>"))
	return (J.s(h) + "</section>")

static func histStatsHTML(L_ = null):
	var _f1 = func(v = null):
		return J.mc_toLocaleString((v if (v is Array or v is Dictionary or (v and v == v)) else 0.0))
	var n = _f1
	var rate = (J.div(J.n((L_.get("wn") if L_ is Dictionary else J.g(L_, "wn"))), J.n((L_.get("wt") if L_ is Dictionary else J.g(L_, "wt")))) if J.t((L_.get("wt") if L_ is Dictionary else J.g(L_, "wt"))) else (J.div(J.n(((L_.get("clears") if L_ is Dictionary else J.g(L_, "clears")) if J.t((L_.get("clears") if L_ is Dictionary else J.g(L_, "clears"))) else 0.0)), J.n((L_.get("runs") if L_ is Dictionary else J.g(L_, "runs")))) if J.t((L_.get("runs") if L_ is Dictionary else J.g(L_, "runs"))) else 0.0))
	var avg = (J.m_round(J.div(J.n((L_.get("ct") if L_ is Dictionary else J.g(L_, "ct"))), J.n((L_.get("cn") if L_ is Dictionary else J.g(L_, "cn"))))) if J.t((L_.get("cn") if L_ is Dictionary else J.g(L_, "cn"))) else 0.0)
	var fav = [null]
	fav[0] = (-1.0)
	var fn = [null]
	fn[0] = 0.0
	var _f2 = func(_D_ = null, i = null):
		var c = L_GamePlayer.T_(("clrN" + J.s(i)))
		if J.gt(c, fn[0]):
			fn[0] = c
			fav[0] = i
	J.mc_forEach(L_GameData.DUNGEONS, _f2)
	var _f3 = func(x = null):
		return (((("<div><span>" + J.s((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)))) + "</span><b>") + J.s((x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0)))) + "</b></div>")
	return (("<p class=\"group-h\">Lifetime analytics</p><div class=\"life h-stats\">" + J.mc_join(J.mc_map([["Win rate", ((J.s(J.m_round((J.n(rate) * 100.0))) + "%") if J.t((L_.get("runs") if L_ is Dictionary else J.g(L_, "runs"))) else "&ndash;")], ["Turns per clear", (J.fcall(n, [avg]) if (avg is Array or avg is Dictionary or (avg and avg == avg)) else "&ndash;")], ["Favorite gate", ((((J.s(J.g(J.gi(L_GameData.DUNGEONS, fav[0]), "name")) + " <span class=\"dim\">x") + J.s(J.fcall(n, [fn[0]]))) + "</span>") if J.ge(fav[0], 0.0) else "&ndash;")], ["Bosses slain", J.fcall(n, [L_GamePlayer.T_("bosses")])], ["Souls harvested", J.fcall(n, [(L_.get("souls") if L_ is Dictionary else J.g(L_, "souls"))])], ["Win streak", (J.s(J.fcall(n, [(L_.get("stk") if L_ is Dictionary else J.g(L_, "stk"))])) + (((" <span class=\"dim\">&middot; best " + J.s(J.fcall(n, [J.g(J.g(L_GameData.S.get("rec"), "streak"), "v")]))) + "</span>") if (J.t(L_GameData.S.get("rec")) and J.t(J.g(L_GameData.S.get("rec"), "streak"))) else ""))]], _f3), "")) + "</div>")

static func histDetail(x = null):
	var _f1 = func(v = null):
		return J.mc_toLocaleString((v if (v is Array or v is Dictionary or (v and v == v)) else 0.0))
	var n = _f1
	var out = []
	if J.t((x.get("bo") if x is Dictionary else J.g(x, "bo"))):
		J.mc_push(out, (((((("<div><span>Boss</span> <b>" + J.s(L_GamePhasesTown.cleanText(J.gi((x.get("bo") if x is Dictionary else J.g(x, "bo")), 0.0)))) + "</b> <span class=\"") + ("ok" if J.t(J.gi((x.get("bo") if x is Dictionary else J.g(x, "bo")), 1.0)) else "dim")) + "\">") + ("slain" if J.t(J.gi((x.get("bo") if x is Dictionary else J.g(x, "bo")), 1.0)) else "still standing")) + "</span></div>"))
	if J.t((x.get("mvp") if x is Dictionary else J.g(x, "mvp"))):
		J.mc_push(out, (((((("<div><span>Best minion</span> <b>" + J.s(L_GamePhasesTown.cleanText(J.gi((x.get("mvp") if x is Dictionary else J.g(x, "mvp")), 0.0)))) + "</b> <span class=\"dim\">") + J.s((J.g(J.gi(L_GameData.ROLES, J.gi((x.get("mvp") if x is Dictionary else J.g(x, "mvp")), 1.0)), "label") if J.t(J.gi(L_GameData.ROLES, J.gi((x.get("mvp") if x is Dictionary else J.g(x, "mvp")), 1.0))) else L_GamePhasesTown.cleanText(J.gi((x.get("mvp") if x is Dictionary else J.g(x, "mvp")), 1.0))))) + " &middot; Lv ") + J.s((J.n(J.gi((x.get("mvp") if x is Dictionary else J.g(x, "mvp")), 2.0)) if J.t(J.n(J.gi((x.get("mvp") if x is Dictionary else J.g(x, "mvp")), 2.0))) else 1.0))) + "</span></div>"))
	if J.t((x.get("lv") if x is Dictionary else J.g(x, "lv"))):
		J.mc_push(out, (("<div><span>Your level</span> <b>" + J.s((x.get("lv") if x is Dictionary else J.g(x, "lv")))) + "</b></div>"))
	if (J.t((x.get("dd") if x is Dictionary else J.g(x, "dd"))) or J.t((x.get("mh") if x is Dictionary else J.g(x, "mh")))):
		J.mc_push(out, (((("<div><span>Damage dealt</span> <b>" + J.s(J.fcall(n, [(x.get("dd") if x is Dictionary else J.g(x, "dd"))]))) + "</b> <span class=\"dim\">&middot; biggest hit ") + J.s(J.fcall(n, [(x.get("mh") if x is Dictionary else J.g(x, "mh"))]))) + "</span></div>"))
	if J.t((x.get("dt") if x is Dictionary else J.g(x, "dt"))):
		J.mc_push(out, (("<div><span>Damage taken</span> <b>" + J.s(J.fcall(n, [(x.get("dt") if x is Dictionary else J.g(x, "dt"))]))) + "</b></div>"))
	if (J.t((x.get("om") if x is Dictionary else J.g(x, "om"))) and J.t(J.gi(L_GameGateRules.OMENS, (x.get("om") if x is Dictionary else J.g(x, "om"))))):
		J.mc_push(out, (("<div><span>Omen</span> <b>" + J.s(J.g(J.gi(L_GameGateRules.OMENS, (x.get("om") if x is Dictionary else J.g(x, "om"))), "name"))) + "</b></div>"))
	var _f2 = func(c = null):
		return (J.gi(L_GameGateRules.MODS, c) if (c is Array or c is Dictionary or (c and c == c)) else c)
	var _f3 = func(c_1 = null):
		return J.g(J.gi(L_GameGateRules.MODS, c_1), "name")
	var cs = J.mc_map(J.mc_filter([(x.get("mod") if x is Dictionary else J.g(x, "mod")), (x.get("m2") if x is Dictionary else J.g(x, "m2"))], _f2), _f3)
	if J.t((float(cs.size()) if cs is Array else J.length_(cs))):
		J.mc_push(out, (("<div><span>Curse</span> <b>" + J.mc_join(cs, ", ")) + "</b></div>"))
	if ((J.t((float(out.size()) if out is Array else J.length_(out))) and not J.t((x.get("siege") if x is Dictionary else J.g(x, "siege")))) and J.ge((x.get("g") if x is Dictionary else J.g(x, "g")), 0.0)):
		J.mc_push(out, (("<div><span>Difficulty</span> <b>" + J.s((J.g(J.gi(L_GameGateRules.HEAT, ((x.get("heat") if x is Dictionary else J.g(x, "heat")) if J.t((x.get("heat") if x is Dictionary else J.g(x, "heat"))) else 0.0)), "name") if J.t(J.gi(L_GameGateRules.HEAT, ((x.get("heat") if x is Dictionary else J.g(x, "heat")) if J.t((x.get("heat") if x is Dictionary else J.g(x, "heat"))) else 0.0))) else "Normal"))) + "</b></div>"))
	return ((("<details class=\"h-det\"><summary>Details</summary>" + J.mc_join(out, "")) + "</details>") if J.t((float(out.size()) if out is Array else J.length_(out))) else "")

static func lostHTML(x = null):
	if not (x is Array or x is Dictionary or (x and x == x)):
		return ""
	var T_ = {}
	for _it1 in J.iter((x.get("turns") if x is Dictionary else J.g(x, "turns"))):
		var t = (_it1[0] if _it1 is Array and _it1.size() > 0 else J.gi(_it1, 0.0))
		var m = (_it1[1] if _it1 is Array and _it1.size() > 1 else J.gi(_it1, 1.0))
		var c = (_it1[2] if _it1 is Array and _it1.size() > 2 else J.gi(_it1, 2.0))
		var _t2 = (J.gi(T_, t) if J.t(J.gi(T_, t)) else [])
		J.si(T_, t, _t2)
		J.mc_push(_t2, [m, c])
	var _f3 = func(a = null, b = null):
		return (J.n(a) - J.n(b))
	var ts = J.mc_sort(J.mc_map(J.call_static("Object", "keys", [T_]), J.builtin("Number")), _f3)
	var sh = L_GameLost.lostShown(x)
	var an = L_GameLost.lostAnswers(x)
	var kn = L_GameLost.lostKnew(x)
	var _f4 = func(t_1 = null):
		var h = J.gi((x.get("hp") if x is Dictionary else J.g(x, "hp")), t_1)
		var _f5 = func(_p0 = null):
			var m_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var c_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return (((("<li class=\"" + J.s(L_UiPanels.escH(c_1))) + "\">") + J.s(L_UiPanels.escH(m_1))) + "</li>")
		return (((((("<li><b>Turn " + J.s(t_1)) + "</b>") + (((((((((" <span class=\"u-sub\">You " + J.s((h[0] if h is Array and h.size() > 0 else J.gi(h, 0.0)))) + "/") + J.s((h[1] if h is Array and h.size() > 1 else J.gi(h, 1.0)))) + " HP &middot; army ") + J.s((h[2] if h is Array and h.size() > 2 else J.gi(h, 2.0)))) + "/") + J.s((h[3] if h is Array and h.size() > 3 else J.gi(h, 3.0)))) + " standing</span>") if (h is Array or h is Dictionary or (h and h == h)) else "")) + "<ul>") + J.mc_join(J.mc_map(J.gi(T_, t_1), _f5), "")) + "</ul></li>")
	var row = _f4
	var _f6 = func(f = null):
		return ((((J.s(L_GamePhasesTown.cleanText((f.get("n") if f is Dictionary else J.g(f, "n")))) + " ") + J.s((f.get("hp") if f is Dictionary else J.g(f, "hp")))) + "/") + J.s((f.get("mx") if f is Dictionary else J.g(f, "mx"))))
	return ((((((((((("<div class=\"lost\"><p class=\"group-h\">The lost room &middot; " + J.s(L_GameLost.lostWhere(x))) + " &middot; Day ") + J.s((x.get("d") if x is Dictionary else J.g(x, "d")))) + " &middot; Level ") + J.s((x.get("lv") if x is Dictionary else J.g(x, "lv")))) + "</p>") + J.s(L_UiScreens.felledHTML((x.get("fb") if x is Dictionary else J.g(x, "fb"))))) + ((((("<dl class=\"lost-q\">" + ((("<dt>Was it shown?</dt><dd>" + J.s(sh)) + "</dd>") if (sh is Array or sh is Dictionary or (sh and sh == sh)) else "")) + ((("<dt>The answers</dt><dd>" + J.mc_join(an, " ")) + "</dd>") if J.t((float(an.size()) if an is Array else J.length_(an))) else "")) + ((("<dt>The bestiary</dt><dd>" + J.s(kn)) + "</dd>") if (kn is Array or kn is Dictionary or (kn and kn == kn)) else "")) + "</dl>") if (((sh is Array or sh is Dictionary or (sh and sh == sh)) or J.t((float(an.size()) if an is Array else J.length_(an)))) or (kn is Array or kn is Dictionary or (kn and kn == kn))) else "")) + ((("<p class=\"u-sub\">Still standing: " + J.mc_join(J.mc_map((x.get("foes") if x is Dictionary else J.g(x, "foes")), _f6), ", ")) + "</p>") if J.t(J.length_((x.get("foes") if x is Dictionary else J.g(x, "foes")))) else "")) + ((("<ol class=\"lost-turns\">" + J.mc_join(J.mc_map(ts, row), "")) + "</ol>") if J.t((float(ts.size()) if ts is Array else J.length_(ts))) else "<p class=\"q-note\">No turns were written down.</p>")) + "</div>")

static func lostListHTML():
	var L_ = (L_GameData.S.get("lost") if J.t(L_GameData.S.get("lost")) else [])
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return ""
	var _f1 = func(x = null, i = null):
		return (((((((((((("<li><span>Day " + J.s((x.get("d") if x is Dictionary else J.g(x, "d")))) + " &middot; ") + J.s(L_GameLost.lostWhere(x))) + "</span><button class=\"btn small\" data-a=\"lostv\" data-k=\"") + J.s(i)) + "\" aria-expanded=\"") + J.s(J.eq(L_UiIcons.ui.get("lostV"), i))) + "\">") + ("Hide the room" if J.eq(L_UiIcons.ui.get("lostV"), i) else "See the room")) + "</button>") + J.s((lostHTML(x) if J.eq(L_UiIcons.ui.get("lostV"), i) else ""))) + "</li>")
	return (((("<p class=\"group-h\">Why you fell &middot; the last " + J.s((float(L_.size()) if L_ is Array else J.length_(L_)))) + "</p><ul class=\"lost-list\">") + J.mc_join(J.mc_map(L_, _f1), "")) + "</ul>")

static func histHTML():
	var L_ = (L_GameData.S.get("life") if J.t(L_GameData.S.get("life")) else {})
	var _f1 = func(v = null):
		return J.mc_toLocaleString((v if (v is Array or v is Dictionary or (v and v == v)) else 0.0))
	var n = _f1
	var H = J.mc_reverse(J.mc_slice((L_GameData.S.get("hist") if J.t(L_GameData.S.get("hist")) else [])))
	var _f2 = func(h = null):
		return (((("Trial, week " + J.s((h.get("trial") if h is Dictionary else J.g(h, "trial")))) + " &middot; ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (h.get("g") if h is Dictionary else J.g(h, "g"))), "name"))) if (J.t((h.get("trial") if h is Dictionary else J.g(h, "trial"))) and J.t(J.gi(L_GameData.DUNGEONS, (h.get("g") if h is Dictionary else J.g(h, "g"))))) else ("Siege on the necropolis" if J.t((h.get("siege") if h is Dictionary else J.g(h, "siege"))) else (("Hell Tower, floor" + (((("s " + J.s((h.get("f0") if h is Dictionary else J.g(h, "f0")))) + "&ndash;") + J.s((h.get("f1") if h is Dictionary else J.g(h, "f1")))) if J.gt((h.get("f1") if h is Dictionary else J.g(h, "f1")), (h.get("f0") if h is Dictionary else J.g(h, "f0"))) else (" " + J.s((h.get("f0") if h is Dictionary else J.g(h, "f0")))))) if J.lt((h.get("g") if h is Dictionary else J.g(h, "g")), 0.0) else ((("The Rift, depth " + J.s((h.get("rift") if h is Dictionary else J.g(h, "rift")))) + (" &middot; new deepest" if J.t((h.get("rr") if h is Dictionary else J.g(h, "rr"))) else "")) if J.t((h.get("rift") if h is Dictionary else J.g(h, "rift"))) else J.g(J.gi(L_GameData.DUNGEONS, (h.get("g") if h is Dictionary else J.g(h, "g"))), "name")))))
	var where = _f2
	var RES = {"cleared": "Cleared", "fell": "Fell", "fled": "Fled", "left": "Walked out"}
	var _f3 = func(st = null):
		return (J.gi(L_GameData.S.get("story"), (st.get("id") if st is Dictionary else J.g(st, "id"))) if J.t(L_GameData.S.get("story")) else L_GameData.S.get("story"))
	var seen = J.mc_filter(L_GameFaithStory.STORY, _f3)
	var _f4 = func(x = null):
		return (((("<div><span>" + J.s((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0)))) + "</span><b>") + J.s(J.fcall(n, [(x[1] if x is Array and x.size() > 1 else J.gi(x, 1.0))]))) + "</b></div>")
	var _f5 = func():
		var _f6 = func(_B = null, i = null):
			return L_GamePlayer.T_(("secret_" + J.s(i)))
		var sl = J.mc_filter(L_GameData.SECRET, _f6)
		var _f7 = func(B_1 = null):
			return ((("<span class=\"sec-k\">&#9760; " + J.s((B_1.get("name") if B_1 is Dictionary else J.g(B_1, "name")))) + ((" x" + J.s(L_GamePlayer.T_(("secret_" + J.s(L_GameData.secretOf((B_1.get("name") if B_1 is Dictionary else J.g(B_1, "name")))))))) if J.gt(L_GamePlayer.T_(("secret_" + J.s(L_GameData.secretOf((B_1.get("name") if B_1 is Dictionary else J.g(B_1, "name")))))), 1.0) else "")) + "</span>")
		return ((((((("<p class=\"group-h\">Secret masters slain &middot; " + J.s((float(sl.size()) if sl is Array else J.length_(sl)))) + "/") + J.s((float(L_GameData.SECRET.size()) if L_GameData.SECRET is Array else J.length_(L_GameData.SECRET)))) + "</p><div class=\"sec-list\">") + J.mc_join(J.mc_map(sl, _f7), "")) + "</div>") if J.t((float(sl.size()) if sl is Array else J.length_(sl))) else "")
	var h_1 = ((((((((((((((((((("<section class=\"win\" aria-labelledby=\"h-hist\"><h2 class=\"win-h\" id=\"h-hist\">History</h2><h3 class=\"win-title\">The ledger keeps count</h3>" + "<p class=\"q-note\">The Ledger&#39;s story (") + J.s((float(seen.size()) if seen is Array else J.length_(seen)))) + "/") + J.s((float(L_GameFaithStory.STORY.size()) if L_GameFaithStory.STORY is Array else J.length_(L_GameFaithStory.STORY)))) + " passages, ") + J.s((L_GameData.S.get("pages") if J.t(L_GameData.S.get("pages")) else 0.0))) + "/") + J.s((float(L_GameFaithStory.LORE_PAGES.size()) if L_GameFaithStory.LORE_PAGES is Array else J.length_(L_GameFaithStory.LORE_PAGES)))) + " torn pages)</p><button class=\"linkbtn\" data-a=\"tab\" data-k=\"lore\">Story page</button>") + "<p class=\"group-h\">Every run so far") + (" (New Game+ runs included)" if J.t(L_GameData.S.get("ngp")) else "")) + "</p><div class=\"life\">") + J.mc_join(J.mc_map([["Runs", (L_.get("runs") if L_ is Dictionary else J.g(L_, "runs"))], ["Gates cleared", (L_.get("clears") if L_ is Dictionary else J.g(L_, "clears"))], ["Falls", (L_.get("deaths") if L_ is Dictionary else J.g(L_, "deaths"))], ["Fled", (L_.get("fled") if L_ is Dictionary else J.g(L_, "fled"))], ["Rooms won", (L_.get("rooms") if L_ is Dictionary else J.g(L_, "rooms"))], ["Kills", (L_.get("kills") if L_ is Dictionary else J.g(L_, "kills"))], ["XP earned", (L_.get("xp") if L_ is Dictionary else J.g(L_, "xp"))], ["Gold found", J.g(L_, "gold")], ["Gear found", (L_.get("items") if L_ is Dictionary else J.g(L_, "items"))], ["Dead raised", (L_.get("raised") if L_ is Dictionary else J.g(L_, "raised"))]], _f4), "")) + "</div>") + J.s(histStatsHTML(L_))) + J.s(J.fcall(_f5, []))) + "<p class=\"group-h\">Last ") + J.s(L_GameGateRules.HIST_N)) + " runs</p>")
	if not J.t((float(H.size()) if H is Array else J.length_(H))):
		return (((J.s(h_1) + "<p class=\"lede\">No runs yet. Enter a gate and the ledger will remember it.</p>") + J.s(lostListHTML())) + "</section>")
	var _f8 = func(x_1 = null):
		return (((((((((((((((((((((((((((("<tr><td class=\"num\">" + J.s((x_1.get("d") if x_1 is Dictionary else J.g(x_1, "d")))) + "</td><td>") + J.s(J.fcall(where, [x_1]))) + (((" <span class=\"dim\">(" + J.s(J.g(J.gi(L_GameGateRules.MODS, (x_1.get("mod") if x_1 is Dictionary else J.g(x_1, "mod"))), "name"))) + ")</span>") if (J.t((x_1.get("mod") if x_1 is Dictionary else J.g(x_1, "mod"))) and J.t(J.gi(L_GameGateRules.MODS, (x_1.get("mod") if x_1 is Dictionary else J.g(x_1, "mod"))))) else "")) + (((" <span class=\"dim\">" + J.s(J.g(J.gi(L_GameGateRules.HEAT, (x_1.get("heat") if x_1 is Dictionary else J.g(x_1, "heat"))), "name"))) + "</span>") if (J.t((x_1.get("heat") if x_1 is Dictionary else J.g(x_1, "heat"))) and J.t(J.gi(L_GameGateRules.HEAT, (x_1.get("heat") if x_1 is Dictionary else J.g(x_1, "heat"))))) else "")) + (((" <span class=\"dim h-om\">" + J.s(J.g(J.gi(L_GameGateRules.OMENS, (x_1.get("om") if x_1 is Dictionary else J.g(x_1, "om"))), "name"))) + "</span>") if (J.t((x_1.get("om") if x_1 is Dictionary else J.g(x_1, "om"))) and J.t(J.gi(L_GameGateRules.OMENS, (x_1.get("om") if x_1 is Dictionary else J.g(x_1, "om"))))) else "")) + ((("<div class=\"sec-k\">&#9760; " + J.s((x_1.get("sec") if x_1 is Dictionary else J.g(x_1, "sec")))) + " slain</div>") if J.t((x_1.get("sec") if x_1 is Dictionary else J.g(x_1, "sec"))) else "")) + J.s(histDetail(x_1))) + "</td><td class=\"res-") + J.s((x_1.get("res") if x_1 is Dictionary else J.g(x_1, "res")))) + "\">") + J.s(("Held" if (J.t((x_1.get("siege") if x_1 is Dictionary else J.g(x_1, "siege"))) and J.eq((x_1.get("res") if x_1 is Dictionary else J.g(x_1, "res")), "cleared")) else (J.gi(RES, (x_1.get("res") if x_1 is Dictionary else J.g(x_1, "res"))) if J.t(J.gi(RES, (x_1.get("res") if x_1 is Dictionary else J.g(x_1, "res")))) else (x_1.get("res") if x_1 is Dictionary else J.g(x_1, "res")))))) + (((("<div class=\"u-sub h-bo\">" + ("&#9760; " if J.t(J.gi((x_1.get("bo") if x_1 is Dictionary else J.g(x_1, "bo")), 1.0)) else "")) + J.s(L_GamePhasesTown.cleanText(J.gi((x_1.get("bo") if x_1 is Dictionary else J.g(x_1, "bo")), 0.0)))) + "</div>") if (J.t((x_1.get("bo") if x_1 is Dictionary else J.g(x_1, "bo"))) and not J.t((x_1.get("sec") if x_1 is Dictionary else J.g(x_1, "sec")))) else "")) + "</td><td class=\"num\">") + J.s(((x_1.get("tt") if x_1 is Dictionary else J.g(x_1, "tt")) if J.t((x_1.get("tt") if x_1 is Dictionary else J.g(x_1, "tt"))) else "&ndash;"))) + "</td><td class=\"num\">") + J.s((x_1.get("rooms") if x_1 is Dictionary else J.g(x_1, "rooms")))) + "</td><td class=\"num\">") + J.s((x_1.get("kills") if x_1 is Dictionary else J.g(x_1, "kills")))) + "</td><td class=\"num\">") + J.s(J.fcall(n, [(x_1.get("xp") if x_1 is Dictionary else J.g(x_1, "xp"))]))) + "</td><td class=\"num\">") + J.s(J.fcall(n, [J.g(x_1, "gold")]))) + "</td><td class=\"num\">") + J.s((x_1.get("items") if x_1 is Dictionary else J.g(x_1, "items")))) + "</td><td class=\"num\">") + J.s((x_1.get("raised") if x_1 is Dictionary else J.g(x_1, "raised")))) + "</td></tr>")
	var tbl_ = L_Screens.runs_place(H, J.mc_map(H, where), RES)   # R59 C: the runs as cards on the native History
	if tbl_ == null: tbl_ = (("<div class=\"hist-wrap\"><table class=\"hist\"><thead><tr><th>Day</th><th>Where</th><th>Result</th><th class=\"num\">Turns</th><th class=\"num\">Rooms</th><th class=\"num\">Kills</th><th class=\"num\">XP</th><th class=\"num\">Gold</th><th class=\"num\">Gear</th><th class=\"num\">Raised</th></tr></thead><tbody>" + J.mc_join(J.mc_map(H, _f8), "")) + "</tbody></table></div>")
	return (((J.s(h_1) + J.s(tbl_)) + J.s(lostListHTML())) + "</section>")

static func cosPreview(kind = null, id = null):
	if (kind is String and kind == "robe"):
		return L_UiIcons.ico("Necromancer", 0.0, {"robe": id})
	if (kind is String and kind == "staff"):
		return L_UiIcons.ico("Necromancer", 0.0, {"staff": id})
	if (kind is String and kind == "banner"):
		return (("<span class=\"cos-pv\">" + J.s(L_UiPanels.bannerSVG(id, 26.0))) + "</span>")
	if (kind is String and kind == "stage"):
		return (("<span class=\"cos-pv cos-night gs-g" + J.s(J.mc_slice(id, 1.0))) + "\"><i></i></span>")
	return (("<span class=\"cos-pv cos-cover\" style=\"background:" + J.s(J.g(J.gi((L_GameCollection.COS.get("cover") if L_GameCollection.COS is Dictionary else J.g(L_GameCollection.COS, "cover")), id), "c"))) + "\"></span>")

static func mausNote():
	var n = L_GameFaithStory.mausN()
	return (("<p class=\"q-note mem-maus-n\">" + ((((((("Mausoleums: " + J.s(n)) + "/") + J.s(L_GameFaithStory.MAUS_MAX)) + ". Your minions have +") + J.s(J.m_round(((J.n(n) * J.n(L_GameFaithStory.MAUS_K)) * 100.0)))) + "% max HP and attack for good.") if (n is Array or n is Dictionary or (n and n == n)) else (((("In town you may raise a mausoleum over any name here, at most " + J.s(L_GameFaithStory.MAUS_MAX)) + ". Each gives every minion +") + J.s(J.m_round((J.n(L_GameFaithStory.MAUS_K) * 100.0)))) + "% max HP and attack for good, kept through New Game+."))) + "</p>")

static func deathLedgerHTML():
	if not (L_GameScars.SCAR_ON is Array or L_GameScars.SCAR_ON is Dictionary or (L_GameScars.SCAR_ON and L_GameScars.SCAR_ON == L_GameScars.SCAR_ON)):
		return ""
	var L_ = (L_GameData.S.get("deaths") if J.call_static("Array", "isArray", [L_GameData.S.get("deaths")]) else [])
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return ""
	var _f1 = func(b = null):
		return ("a wound" if (b is String and b == "dot") else ("a critical hit" if (b is String and b == "crit") else ("a blow" if ((b is String and b == "hit") or (b is String and b == "haste")) else (J.g(J.gi(L_GameGateRules.BOSS_ABIL, b), "name") if J.t(J.gi(L_GameGateRules.BOSS_ABIL, b)) else "a signature move"))))
	var blow = _f1
	var _f2 = func(e = null):
		return (((((((((("<div class=\"tt-row\"><div><h4>Day " + J.s((e.get("day") if e is Dictionary else J.g(e, "day")))) + " &middot; ") + J.s(L_GameScars.deathWhere(e))) + "</h4><small>") + J.s((e.get("by") if e is Dictionary else J.g(e, "by")))) + " &middot; ") + J.s(J.fcall(blow, [(e.get("b") if e is Dictionary else J.g(e, "b"))]))) + ".") + (" An old scar reopened." if J.eq((e.get("sc") if e is Dictionary else J.g(e, "sc")), "reopened") else (((" It left a scar: " + J.s(J.g(J.gi(L_GameScars.SCARS, (e.get("sc") if e is Dictionary else J.g(e, "sc"))), "name"))) + ".") if (J.t((e.get("sc") if e is Dictionary else J.g(e, "sc"))) and J.t(J.gi(L_GameScars.SCARS, (e.get("sc") if e is Dictionary else J.g(e, "sc"))))) else ""))) + "</small></div></div>")
	return (((((("<section class=\"win\" aria-labelledby=\"h-deaths\"><h2 class=\"win-h\" id=\"h-deaths\">The death ledger</h2><h3 class=\"win-title\">" + J.s(((float(L_.size()) if L_ is Array else J.length_(L_)) + J.bor(L_GameData.S.get("deathsOld"), 0.0)))) + " deaths") + (((" &middot; " + J.s(L_GameData.S.get("deathsOld"))) + " older ones only counted") if J.t(L_GameData.S.get("deathsOld")) else "")) + "</h3><div class=\"items\">") + J.mc_join(J.mc_map(J.mc_reverse(J.mc_slice(L_, (-30.0))), _f2), "")) + "</div></section>")

static func mausBtn(e = null, i = null):
	return ((((((("<button class=\"btn small\" data-a=\"maus\" data-k=\"" + J.s(i)) + "\"") + (" disabled title=\"Not enough gold\"" if J.lt(J.g(L_GameData.S, "gold"), L_GameFaithStory.mausCost()) else "")) + ">Mausoleum &middot; ") + J.s(L_GameFaithStory.mausCost())) + " gold</button>") if ((J.eq(L_GameData.S.get("mode"), "town") and not J.t((e.get("maus") if e is Dictionary else J.g(e, "maus")))) and J.lt(L_GameFaithStory.mausN(), L_GameFaithStory.MAUS_MAX)) else "")
