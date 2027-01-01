class_name L_GameLastPage
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameAbbey = preload("res://game/game_abbey.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_Inside = preload("res://game/inside.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
@warning_ignore_restore("shadowed_global_identifier")
## The last page (docs/design/systems/20-last-pages.md): which endings your game can have. The book asks once a cycle, as
## it always did (L_GameAbbey.chooseEnding, S.ending); what the answer turns into depends on whom you gave to the lantern.
##
## S.burnt: {n: how many, who: [{n: name, k: kind, di, day}] the newest last, asked: 1 once the Hunger gave them back}.
## S.ending.s and endHist[].s: which of the eight it was. All of them are optional: a save without them opens as before.

const MANY := 7.0        # as many as there are seats
const WHO_MAX := 12      # how many names the book shows you again
const CROWD := 8
## The eight: the answer each belongs to, and when it can be had.
const PAGES := {
	"home": {"k": "closed", "band": 0}, "places": {"k": "closed", "band": 1}, "house": {"k": "closed", "band": 2},
	"line": {"k": "kept", "band": 0}, "chair": {"k": "kept", "band": 1}, "seat": {"k": "kept", "band": 2},
	"laid": {"k": "closed", "band": 0, "own": true}, "ashes": {"k": "closed", "band": 2, "own": true}}
const STORY := {"laid": "end_laid", "ashes": "end_ashes"}   # the others have the page of their answer


# ------------------------------------------------------------------ who burned
static func book() -> Dictionary:
	var b = L_GameData.S.get("burnt")
	return b if b is Dictionary else {}


static func count() -> float:
	return J.n(book().get("n", 0.0))


## 0 nobody, 1 some, 2 as many as there are seats.
static func band() -> int:
	return 0 if count() <= 0.0 else (2 if count() >= MANY else 1)


## A night is over. burnt: [{n, k}] whom it cost; how: how it ended. Returns what there is to say about it: [text, tone].
static func night_over(di: float, how: String, burnt: Array) -> Array:
	var S_: Dictionary = L_GameData.S
	var asked: bool = J.eq(di, L_GameData.ABBEY) and how == "won"
	if burnt.is_empty() and not asked:
		return []
	var b := book()
	if b.is_empty():
		b = {"n": 0.0, "who": []}
		S_["burnt"] = b
	if asked:
		b["asked"] = 1.0
	if burnt.is_empty():
		return []
	for x in burnt:
		# Until Jan 2027 the burnt came home by mistake, counted here but without a line on the Memorial: one of those burnt again counts once.
		var was: int = b.who.filter(func(e): return e.n == x.n and e.k == x.k).size()
		if was > 0 and was >= J.iter(S_.get("memorial")).filter(func(e): return J.eq(e.nick, x.n) and J.eq(e.kind, x.k)).size():
			continue
		b["n"] = J.n(b.n) + 1.0
		b.who.append({"n": J.s(x.n), "k": J.s(x.k), "di": di, "day": S_.day})
	b["who"] = b.who.slice(-WHO_MAX)
	return [["Given to the lantern so far: " + J.s(b.n) + ". The book keeps count.", "story"]]


# ------------------------------------------------------------------ which endings
## What this answer turns into for you.
static func page_of(k: String) -> String:
	for id in PAGES:
		if PAGES[id].k == k and PAGES[id].band == band() and not PAGES[id].has("own"):
			return id
	return ""


## Every ending open to you now, in the order they are offered.
static func offered() -> Array:
	var out := [page_of("closed"), page_of("kept")]
	if band() == 0 and J.t(book().get("asked")):
		out.append("laid")
	elif band() == 2:
		out.append("ashes")
	return out


static func choose(id: String) -> bool:
	return offered().has(id) and J.t(L_GameAbbey.chooseEnding(PAGES[id].k, id))


## The endings this game has had, through every New Game+.
static func seen() -> Array:
	var out := []
	for e in J.iter(L_GameData.S.get("endHist") if J.t(L_GameData.S.get("endHist")) else []):
		if PAGES.has(e.get("s")) and not out.has(e.s):
			out.append(e.s)
	return out


## Does the book lie open on this page of the town?
static func due() -> bool:
	var S_: Dictionary = L_GameData.S
	return J.t(S_.get("lastPage")) and J.eq(S_.mode, "town") and not J.t(S_.get("ending")) and not J.t(L_UiIcons.ui.get("lpLater")) and J.eq(L_UiIcons.ui.get("tab"), "gates")


## All the scene needs (scripts/ending.gd).
static func scene() -> Dictionary:
	var S_: Dictionary = L_GameData.S
	var e = S_.get("ending")
	var mine: Array = J.iter(S_.army).filter(func(m): return not J.t(m.get("thrall")))
	if S_.get("hold") is Dictionary:   # those who hold a room come up for this
		for g in S_.hold.values():
			mine += g.values().map(func(h): return h.m)
	mine.sort_custom(func(a, b): return J.n(a.atk) * J.n(a.maxHp) > J.n(b.atk) * J.n(b.maxHp))
	var o := {"offered": offered() if not J.t(e) else [], "n": count(), "who": book().get("who", []), "hero": L_Inside.unit(S_.player, "ally"), "seen": seen(), "s": "", "cycle": "", "insc": [],
		"army": mine.slice(0, CROWD).map(func(m): return {"n": J.s(m.nick), "unit": L_Inside.unit(m, "ally")})}
	if J.t(e):
		o["s"] = J.s(e.s) if J.t(e.get("s")) else page_of(J.s(e.k))   # one answered before there were eight
		o["cycle"] = J.s(J.g(J.gi(L_GameAbbey.ENDINGS, e.k), "cycle"))
		o["insc"] = J.iter(L_GameAbbey.inscOffer()).map(func(id): return {"id": id, "n": J.s(J.g(J.gi(L_GameAbbey.INSCRIPTIONS, id), "name")), "d": J.s(J.g(J.gi(L_GameAbbey.INSCRIPTIONS, id), "desc"))})
	return o


# ------------------------------------------------------------------ saves
## Which ending an entry of a save names; "" when it names none.
static func kept_page(e) -> String:
	if not e is Dictionary or not e.get("s") is String or not PAGES.has(e.s):
		return ""
	return e.s if PAGES[e.s].k == J.s(e.get("k")) else ""


## A save's count, as it may be; a save without one stays without.
static func fix(g: Dictionary) -> void:
	var b = g.get("burnt")
	if not b is Dictionary:
		g.erase("burnt")
		return
	var who := []
	for x in (b.who if b.get("who") is Array else []):
		if x is Dictionary and x.get("n") is String and x.get("k") is String:
			who.append({"n": J.s(L_GamePhasesTown.cleanNick(x.n)), "k": J.s(L_GamePhasesTown.cleanText(x.k)).left(40), "di": _num(x.get("di")), "day": _num(x.get("day"))})
	who = who.slice(-WHO_MAX)
	var o := {"n": maxf(_num(b.get("n")), float(who.size())), "who": who}
	if J.t(b.get("asked")):
		o["asked"] = 1.0
	g["burnt"] = o


static func _num(v) -> float:
	return maxf(0.0, floorf(float(v))) if (v is float or v is int) and is_finite(float(v)) else 0.0
