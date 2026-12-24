# The last page (game/game_last_page.gd): whom you burn is counted, and decides which endings you are offered.
class_name LT_LastPage
extends RefCounted

const Ending = preload("res://scripts/ending.gd")


static func _top() -> void:
	var h = J.g(J.builtin("window"), "LOTD_T")
	var test = J.g(h, "test")
	var ok = J.g(h, "ok")
	var eq = J.g(h, "eq")
	var load_ := func(txt):
		L_GamePlayer.applyLoaded(L_GamePlayer.normalizeSave(J.json_parse(txt)))
		L_Inside._loaded()
	var at_page := func(burnt) -> void:   # the Hunger is beaten, and so many went to the lantern
		load_.call(FileAccess.get_file_as_string("res://tests/fixtures/saves/day101.json"))
		var S_: Dictionary = L_GameData.S
		S_["lastPage"] = 1.0
		S_["ending"] = null
		S_["burnt"] = burnt
	J.fcall(test, ["Last page: a night writes down whom it burned, and a save keeps it", func():
		load_.call(FileAccess.get_file_as_string("res://tests/fixtures/saves/day26.json"))
		J.fcall(eq, [L_GameLastPage.count(), 0.0])
		J.fcall(eq, [L_GameData.S.get("burnt"), null, "a save without a count opens, and stays without"])
		J.fcall(ok, [L_GameNights.begin(1.0, L_GameNights.roster(1.0).who.slice(0, 4).map(func(m): return m.uid))])
		L_Inside.state()
		L_GameNight.cmd({"do": "finish", "over": "home", "loot": 0.0, "dead": [], "taken": [], "burnt": [{"n": "Ash", "k": "Tunnel Rat"}, {"n": "Tam", "k": "Skeleton Guard"}]})
		J.fcall(eq, [L_GameLastPage.count(), 2.0])
		J.fcall(eq, [L_GameData.S.burnt.who[1].n, "Tam"])
		load_.call(L_Inside.save_text())
		J.fcall(eq, [L_GameLastPage.count(), 2.0])
		J.fcall(eq, [L_GameData.S.burnt.who.size(), 2])
		for i in 20:
			L_GameLastPage.night_over(1.0, "fell", [{"n": "N%d" % i, "k": "Tunnel Rat"}])
		J.fcall(eq, [L_GameLastPage.count(), 22.0])
		J.fcall(eq, [L_GameData.S.burnt.who.size(), L_GameLastPage.WHO_MAX, "only the newest names"])
		for bad in ["x", {"n": NAN, "who": 4}, {"n": -3.0, "who": [{"n": 5}, {"n": "Ash", "k": "Tunnel Rat", "di": "?"}]}]:
			var g := {"burnt": bad}
			L_GameLastPage.fix(g)
			J.fcall(ok, [not g.has("burnt") or (g.burnt.n >= g.burnt.who.size() and g.burnt.who.size() <= 1)])])
	J.fcall(test, ["Last page: the endings follow the count, and two of them are earned", func():
		for c in [[null, ["home", "line"]], [{"n": 0.0, "who": [], "asked": 1.0}, ["home", "line", "laid"]], [{"n": 1.0, "who": [], "asked": 1.0}, ["places", "chair"]],
				[{"n": 6.0, "who": []}, ["places", "chair"]], [{"n": 7.0, "who": []}, ["house", "seat", "ashes"]]]:
			at_page.call(c[0])
			J.fcall(eq, [str(L_GameLastPage.offered()), str(c[1])])
		J.fcall(ok, [not L_GameLastPage.choose("home") and L_GameData.S.ending == null, "not what you did"])
		J.fcall(ok, [L_GameLastPage.choose("ashes") and not L_GameLastPage.choose("seat"), "one answer a cycle"])
		J.fcall(eq, [L_GameData.S.ending.s, "ashes"])
		J.fcall(ok, [L_GameData.S.story.get("end_ashes") != null])
		load_.call(L_Inside.save_text())
		J.fcall(eq, [L_GameData.S.ending.s, "ashes"])
		J.fcall(eq, [str(L_GameLastPage.seen()), str(["ashes"])])
		L_UiIcons.ui["mkp"] = {"rec": "ends"}
		L_ScreensLedger.rec_html()
		J.fcall(eq, [str(L_Screens._lists["lrec"].ends), str(["ashes"]), "the Records page has them too"])
		L_UiIcons.ui.erase("mkp")
		var s: Dictionary = L_GameLastPage.scene()
		J.fcall(ok, [s.s == "ashes" and s.army.size() > 0 and s.offered.is_empty()])
		# the next cycle starts with nobody burned, and remembers the page
		J.fcall(ok, [L_GamePlayer.startNGP(null, [])])
		J.fcall(eq, [L_GameLastPage.count(), 0.0])
		J.fcall(eq, [str(L_GameLastPage.seen()), str(["ashes"])])])
	J.fcall(test, ["Last page: an answer from before there were eight still has a page, and every page is written", func():
		at_page.call(null)
		L_GameData.S["ending"] = {"k": "kept", "day": 3.0, "cycle": 0.0, "v": 0.0}
		J.fcall(eq, [L_GameLastPage.scene().s, "line"])
		J.fcall(eq, [str(Ending.ENDS.keys().filter(func(k): return not L_GameLastPage.PAGES.has(k))), "[]"])
		for id in L_GameLastPage.PAGES:
			J.fcall(ok, [Ending.ENDS.has(id), id])])
