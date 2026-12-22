# Translated from src/ui-panels.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiPanels
extends RefCounted

static var ITEM_HUE = null
static var GLINT = null
static var TIER_MARK = null
static var BAG_SORTS = null
static var BAG_PAGE = null
static var GAIN_G = null
static var GAIN_W = null
static var NOTE_N = null
static var G_UNKNOWN = null
static var G_SEAL = null
static var HEAT_SKULL = null
static var COIN = null
static var MK_SECS = null
static var FIRST_STEPS = null
static var DOOR_NAMES = null
static var PLOG_TAB_NAMES = null
static var MEM_SHOW = null
static var BD_F = null
static var WEEK_IC = null
static var PS_CX_NAME = null
static var GOAL_N = null

static func _top():
	J.call_static("Object", "assign", [L_UiIcons.GLYPH, J.data("ui_panels", "GLYPH+")])
	ITEM_HUE = {"weapon": "#6f665a", "armor": "#5f5a52", "relic": "#6e5e40"}
	GLINT = "<path class=\"glint\" d=\"M51 5L52.2 9.8L57 11L52.2 12.2L51 17L49.8 12.2L45 11L49.8 9.8Z\"/>"
	var _f1 = func(_n = null, t = null):
		var _f2 = func(_x = null, i = null):
			return (((((((("<path d=\"M" + J.s(((J.n(i) * 5.0) + 2.0))) + " 1.5L") + J.s(((J.n(i) * 5.0) + 4.0))) + " 4L") + J.s(((J.n(i) * 5.0) + 2.0))) + " 6.5L") + J.s((J.n(i) * 5.0))) + " 4Z\"/>")
		return (((("<svg class=\"tmark\" viewBox=\"0 0 " + J.s((8.0 if J.ge(t, 5.0) else ((J.n(t) * 5.0) + 4.0)))) + " 8\" aria-hidden=\"true\">") + ("<path d=\"M4 0L5 3L8 4L5 5L4 8L3 5L0 4L3 3Z\"/>" if J.ge(t, 5.0) else J.mc_join(J.call_static("Array", "from", [{"length": J.add(t, 1.0)}, _f2]), ""))) + "</svg>")
	TIER_MARK = J.mc_map(L_GameData.TIERS, _f1)
	BAG_SORTS = {"tier": "Best first", "slot": "By slot", "new": "Newest"}
	BAG_PAGE = 30.0
	GAIN_G = J.data("ui_panels", "GAIN_G")
	GAIN_W = {"Slots": "Army slots", "crit": "Crit chance", "raise": "Raise chance", "minions": "Minion power"}
	NOTE_N = 2.0
	G_UNKNOWN = "<svg viewBox=\"0 0 64 64\"><path d=\"M32 7C21 7 15 16 15 27c0 7-3 11-7 15 5 3 7 9 7 18h34c0-9 2-15 7-18-4-4-7-8-7-15C49 16 43 7 32 7Z\" fill=\"#050403\"/><path d=\"M22 30c2-9 6-13 10-13s8 4 10 13c-3-2-6-3-10-3s-7 1-10 3Z\" fill=\"#000\"/></svg><b>?</b>"
	G_SEAL = "<svg class=\"g-seal\" viewBox=\"0 0 200 100\" preserveAspectRatio=\"none\"><path d=\"M-10 6L210 94M-10 94L210 6\" stroke=\"#0a0806\" stroke-width=\"9\" stroke-dasharray=\"14 5\"/><path d=\"M-10 6L210 94M-10 94L210 6\" stroke=\"#6a5a44\" stroke-opacity=\".5\" stroke-width=\"2\" stroke-dasharray=\"14 5\" stroke-dashoffset=\"7\"/></svg><svg class=\"g-lock\" viewBox=\"0 0 24 28\"><path d=\"M6 13V9a6 6 0 0 1 12 0v4\" stroke=\"#3a3128\" stroke-width=\"3\" fill=\"none\"/><rect x=\"3\" y=\"13\" width=\"18\" height=\"14\" rx=\"2\" fill=\"#1a1612\" stroke=\"#5a4a38\"/><path d=\"M12 18v4\" stroke=\"#000\" stroke-width=\"2.4\"/></svg>"
	HEAT_SKULL = "<svg viewBox=\"0 0 10 10\"><path d=\"M5 .8C2.5.8 1 2.5 1 4.6c0 1.3.6 2.2 1.5 2.7V9.2h5V7.3C8.4 6.8 9 5.9 9 4.6 9 2.5 7.5.8 5 .8Z\"/><circle cx=\"3.5\" cy=\"4.9\" r=\"1.1\" fill=\"#0a0806\"/><circle cx=\"6.5\" cy=\"4.9\" r=\"1.1\" fill=\"#0a0806\"/></svg>"
	COIN = "<svg class=\"coin\" viewBox=\"0 0 16 16\" width=\"14\" height=\"14\" aria-hidden=\"true\"><circle cx=\"8\" cy=\"8\" r=\"6.5\" fill=\"currentColor\"/><circle cx=\"8\" cy=\"8\" r=\"4.3\" fill=\"none\" stroke=\"#5a4420\" stroke-width=\"1.1\"/><path d=\"M8 5.2v5.6M6.4 6.6h3.2\" stroke=\"#5a4420\" stroke-width=\"1.1\"/></svg>"
	MK_SECS = [["buy", "Buy"], ["forge", "Forge"], ["altar", "Altar and bag"], ["spirits", "Spirit Ledger"], ["sell", "Sell"]]
	var _f3 = func():
		return (J.eq(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts"), 0.0) if J.t(J.eq(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "pts"), 0.0)) else J.gt(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), 1.0))
	var _f4 = func():
		return J.gt(L_GamePlayer.T_("raised"), 0.0)
	var _f5 = func():
		return (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 0.0))))
	var _f6 = func():
		return (J.length_(J.call_static("Object", "keys", [(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills") if J.t(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "skills")) else {})])) > 0.0)
	var _f7 = func():
		var _t8 = J.gt(J.add(J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "hp"), J.g((L_GameData.S.get("belt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "belt")), "mp")), 0.0)
		return (_t8 if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else J.gt(L_GamePlayer.T_("drank"), 0.0))
	var _f9 = func():
		return J.gt(L_GamePlayer.T_("claims"), 0.0)
	var _f10 = func():
		return L_GamePhasesTown.townOpen()
	var _f11 = func():
		return L_GamePhasesTown.towerOpen()
	var _f12 = func():
		return (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), 5.0))))
	FIRST_STEPS = [["Spend your stat points", _f3, "Press + next to a stat. Constitution keeps you alive early; Will lets you raise more of the dead."], ["Raise your first minion", _f4, "Win a room, then raise what fell. Raising costs mana; your first raise always answers, later ones can fail. Your army fights beside you and grows."], ["Clear the Rat Warren", _f5, "Four rooms, the last holding the Rat King. Between rooms, pick a door: a fight, a stronger room with better loot, a rest or a vault."], ["Learn a skill", _f6, "You get a skill point each level. Bone Spear (Skills page) is a strong first pick; active skills sit on keys 4 and up in battle."], ["Stock up at the Market", _f7, "Healing Draughts (Q) and Mana Tonics (W) save runs. Sell trophies and spare gear there to pay for them."], ["Finish a daily quest", _f9, "Defeat foes, clear rooms and clear a dungeon in one day for a stat point and XP. An unfinished quest costs nothing."], ["Open the town", _f10, (("Clear " + J.s((L_GamePhasesTown.OPEN_AT.get("town") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "town")))) + " gates and a Necropolis and a bounty board appear: buildings, fusion and contracts.")], ["Reach the Hell Tower", _f11, (((("Once " + J.s((L_GamePhasesTown.OPEN_AT.get("tower") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "tower")))) + " gates are cleared, from level ") + J.s((L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock")))) + ", a separate climb opens: one fight per floor, a warden with a unique every tenth floor, checkpoints as you go.")], ["Break the Throne of Ash", _f12, "The last gate. Clearing it opens New Game+ in Settings and makes cursed gates rise to just below your level."]]
	DOOR_NAMES = {"fight": "Fight", "elite": "Bloodied arch (elite)", "rest": "Rest", "treasure": "Treasure", "nem": "Sigil door (nemesis)", "boss": "Boss", "script": "Scriptorium", "floor": "Tower floor"}
	PLOG_TAB_NAMES = J.data("ui_panels", "PLOG_TAB_NAMES")
	MEM_SHOW = 30.0
	BD_F = [["all", "All"], ["today", "Today"], ["week", "This week"], ["open", "Open"]]
	WEEK_IC = J.data("ui_panels", "WEEK_IC")
	PS_CX_NAME = J.data("ui_panels", "PS_CX_NAME")
	GOAL_N = 3.0

static func iico(d = null):
	var _t1 = ((not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) if J.t((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))))) else (not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq")))))
	var set_ = ((J.gi(L_GameData.RANKS, (d.get("set") if d is Dictionary else J.g(d, "set"))) != null) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	var g = L_UiIcons.iglyph(d)
	var M = (J.gi(L_UiIcons.IMAT, g) if J.t(J.gi(L_UiIcons.IMAT, g)) else ["metal", (J.gi(ITEM_HUE, (d.get("slot") if d is Dictionary else J.g(d, "slot"))) if J.t(J.gi(ITEM_HUE, (d.get("slot") if d is Dictionary else J.g(d, "slot")))) else "#6a655c")])
	return (((((((((((((("<span class=\"ico t" + J.s((d.get("tier") if d is Dictionary else J.g(d, "tier")))) + ((" s" + J.s((d.get("set") if d is Dictionary else J.g(d, "set")))) if (set_ is Array or set_ is Dictionary or (set_ and set_ == set_)) else "")) + "\" aria-hidden=\"true\"><svg viewBox=\"0 0 64 64\" class=\"mt-") + J.s((M[0] if M is Array and M.size() > 0 else J.gi(M, 0.0)))) + "\" style=\"color:") + J.s((M[1] if M is Array and M.size() > 1 else J.gi(M, 1.0)))) + "\"><g data-pic=\"" + J.s(g) + "\" filter=\"url(#paint)\">") + J.s((J.gi(L_UiIcons.IC, g) if J.t(J.gi(L_UiIcons.IC, g)) else (L_UiIcons.IC.get("_") if L_UiIcons.IC is Dictionary else J.g(L_UiIcons.IC, "_"))))) + "</g>") + J.s((GLINT if J.ge((d.get("tier") if d is Dictionary else J.g(d, "tier")), 4.0) else ""))) + "</svg>") + ((((("<span class=\"rb gl r" + J.s((d.get("set") if d is Dictionary else J.g(d, "set")))) + "\">") + J.s(J.gi(L_GameData.RANKS, (d.get("set") if d is Dictionary else J.g(d, "set"))))) + "</span>") if (set_ is Array or set_ is Dictionary or (set_ and set_ == set_)) else "")) + J.s((J.gi(TIER_MARK, (d.get("tier") if d is Dictionary else J.g(d, "tier"))) if J.t(J.gi(TIER_MARK, (d.get("tier") if d is Dictionary else J.g(d, "tier")))) else ""))) + "</span>")

static func statTxt(k = null, v = null):
	return ((((("+" if J.gt(v, 0.0) else "&minus;") + J.s(J.m_abs(v))) + J.s(J.gi(J.gi(L_GameData.STATL, k), 1.0))) + " ") + J.s(J.gi(J.gi(L_GameData.STATL, k), 0.0)))

static func statsHTML(d = null, it = null):
	var _f1 = func(k = null):
		return J.gi((d.get("stats") if d is Dictionary else J.g(d, "stats")), k)
	var _f2 = func(k_1 = null):
		return (("<span>" + J.s(L_UiIcons.statG(k_1, L_GameData.baseStat(it, d, k_1)))) + "</span>")
	var _f3 = func(r = null):
		return (("<span class=\"roll\" title=\"Bonus line\">" + J.s(L_UiIcons.statG((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)), (r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0))))) + "</span>")
	return (J.mc_join(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [(d.get("stats") if d is Dictionary else J.g(d, "stats"))]), _f1), _f2), "") + J.mc_join(J.mc_map((((it.get("ro") if it is Dictionary else J.g(it, "ro")) if (it is Array or it is Dictionary or (it and it == it)) else it) if J.t(((it.get("ro") if it is Dictionary else J.g(it, "ro")) if (it is Array or it is Dictionary or (it and it == it)) else it)) else []), _f3), ""))

static func detl(k = null, sum = null, body = null, cls = null, keep = null):
	return ((((((((((("<details class=\"more" + (" keep" if (keep is Array or keep is Dictionary or (keep and keep == keep)) else "")) + ((" " + J.s(cls)) if (cls is Array or cls is Dictionary or (cls and cls == cls)) else "")) + "\" data-det=\"") + J.s(k)) + "\"") + (" open" if (J.t((L_UiIcons.ui.get("det") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "det"))) and J.t(J.gi((L_UiIcons.ui.get("det") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "det")), k))) else "")) + "><summary>") + J.s((sum if (keep is Array or keep is Dictionary or (keep and keep == keep)) else (("<span class=\"more-1\">" + J.s(sum)) + "</span>")))) + ("" if L_Screens.native else " <span class=\"more-l\">Details</span>") + " <span class=\"more-h\">Hide details</span></summary><div class=\"more-b\">") + J.s(body)) + "</div></details>")

static func brief(k = null, t = null, cls = null):
	return (((((((((("<details class=\"more brief " + J.s((cls if (cls is Array or cls is Dictionary or (cls and cls == cls)) else "q-note"))) + "\" data-det=\"") + J.s(k)) + "\"") + (" open" if (J.t((L_UiIcons.ui.get("det") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "det"))) and J.t(J.gi((L_UiIcons.ui.get("det") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "det")), k))) else "")) + "><summary title=\"") + J.mc_replace(J.mc_replace(t, J.re("<[^>]+>", "g"), ""), J.re("\"", "g"), "&quot;")) + "\"><span class=\"more-l\">How it works</span><span class=\"more-h\">Hide</span></summary><div class=\"more-b\">") + J.s(t)) + "</div></details>")

static func cmpHTML(it = null):
	var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	var cur = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), (d.get("slot") if d is Dictionary else J.g(d, "slot")))
	if ((cur is Array or cur is Dictionary or (cur and cur == cur)) and J.eq((cur.get("u") if cur is Dictionary else J.g(cur, "u")), (it.get("u") if it is Dictionary else J.g(it, "u")))):
		return ""
	if not (cur is Array or cur is Dictionary or (cur and cur == cur)):
		return (("<div class=\"cmp\">Your " + J.mc_toLowerCase(J.gi(L_GameData.SLOTS, (d.get("slot") if d is Dictionary else J.g(d, "slot"))))) + " slot is empty.</div>")
	var a = L_GameData.itStats(it)
	var b = L_GameData.itStats(cur)
	var _f1 = func(k = null):
		return (not J.eq((J.gi(a, k) if J.t(J.gi(a, k)) else 0.0), (J.gi(b, k) if J.t(J.gi(b, k)) else 0.0)))
	var keys = J.mc_filter(J.concat_all([J.to_array(J.new_obj("Set", [J.mc_concat(J.call_static("Object", "keys", [a]), J.call_static("Object", "keys", [b]))]))]), _f1)
	var _f2 = func(k_1 = null):
		var v = (J.n((J.gi(a, k_1) if J.t(J.gi(a, k_1)) else 0.0)) - J.n((J.gi(b, k_1) if J.t(J.gi(b, k_1)) else 0.0)))
		return (((("<span class=\"" + ("up" if J.gt(v, 0.0) else "down")) + "\">") + J.s(L_UiIcons.statG(k_1, v))) + "</span>")
	return (((("<div class=\"cmp\">vs " + J.s(J.g(J.gi(L_GameData.ITEM, (cur.get("id") if cur is Dictionary else J.g(cur, "id"))), "name"))) + ": ") + (J.mc_join(J.mc_map(keys, _f2), "") if J.t((float(keys.size()) if keys is Array else J.length_(keys))) else "<span>same stats</span>")) + "</div>")

static func usetLine(d = null):
	if ((d.get("uset") if d is Dictionary else J.g(d, "uset")) == null):
		return ""
	var U = J.gi(L_GameGateRules.USET, (d.get("uset") if d is Dictionary else J.g(d, "uset")))
	var n = L_GameGateRules.usetCount((d.get("uset") if d is Dictionary else J.g(d, "uset")))
	var _f1 = func(id = null):
		var _f2 = func(sl = null):
			return (J.eq(J.g(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl), "id"), id) if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)) else J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl))
		return J.mc_some(L_GameData.GEAR_SLOTS, _f2)
	var worn = _f1
	var _f3 = func(id_1 = null):
		return (((("<span class=\"" + ("on" if J.t(J.fcall(worn, [id_1])) else "")) + "\">") + J.s(J.g(J.gi(L_GameData.ITEM, id_1), "name"))) + "</span>")
	return detl(("us" + J.s((d.get("uset") if d is Dictionary else J.g(d, "uset")))), ((("Unique set: <b>" + J.s((U.get("name") if U is Dictionary else J.g(U, "name")))) + "</b>") + (((" (" + J.s(n)) + "/3 worn)") if (n is Array or n is Dictionary or (n and n == n)) else "")), (((((((((J.mc_join(J.mc_map((U.get("ids") if U is Dictionary else J.g(U, "ids")), _f3), ", ") + "<br><span class=\"") + ("on" if J.ge(n, 2.0) else "")) + "\">2: ") + J.s(L_GamePlayer.buffTxt(J.gi((U.get("b") if U is Dictionary else J.g(U, "b")), 2.0)))) + "</span> &middot; <span class=\"") + ("on" if J.ge(n, 3.0) else "")) + "\">3: ") + J.s(L_GamePlayer.buffTxt(J.gi((U.get("b") if U is Dictionary else J.g(U, "b")), 3.0)))) + "</span>"), "setl uset", 1.0)

static func setLine(d = null):
	if (J.t((d.get("tower") if d is Dictionary else J.g(d, "tower"))) or (J.gi(L_GameGateRules.SET_NAMES, (d.get("set") if d is Dictionary else J.g(d, "set"))) == null)):
		return usetLine(d)
	var n = L_GameGateRules.setCount((d.get("set") if d is Dictionary else J.g(d, "set")))
	var B = J.gi(L_GameGateRules.SET_BONUS, (d.get("set") if d is Dictionary else J.g(d, "set")))
	return J.add(detl(("gs" + J.s((d.get("set") if d is Dictionary else J.g(d, "set")))), ((J.s(J.gi(L_GameGateRules.SET_NAMES, (d.get("set") if d is Dictionary else J.g(d, "set")))) + " set") + (((" (" + J.s(n)) + "/3 worn)") if (n is Array or n is Dictionary or (n and n == n)) else "")), (((((((("<span class=\"" + ("on" if J.ge(n, 2.0) else "")) + "\">2: ") + J.s(L_GamePlayer.buffTxt((B[2] if B is Array and B.size() > 2 else J.gi(B, 2.0))))) + "</span> &middot; <span class=\"") + ("on" if J.ge(n, 3.0) else "")) + "\">3: ") + J.s(L_GamePlayer.buffTxt((B[3] if B is Array and B.size() > 3 else J.gi(B, 3.0)))) + L_GameMakes.set_txt(d.get("set") if d is Dictionary else J.g(d, "set"))) + "</span>"), "setl", 1.0), usetLine(d))

static func itemCard(it = null, acts = null, cmp = null):
	var nat = L_Screens.item_place(it, acts, cmp)   # R55: the native card's place
	if nat != null:
		return nat
	var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
	return ((((((((((((((((((((((((((((("<div class=\"item t" + J.s((d.get("tier") if d is Dictionary else J.g(d, "tier")))) + (" f-uq" if J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))) else "")) + (" f-hf" if J.t((it.get("hf") if it is Dictionary else J.g(it, "hf"))) else "")) + (" f-rb" if J.t((it.get("rb") if it is Dictionary else J.g(it, "rb"))) else "")) + (" f-aw" if J.t((it.get("aw") if it is Dictionary else J.g(it, "aw"))) else "")) + "\">") + J.s(iico(d))) + "<div class=\"i-body\"><div class=\"i-top\"><span class=\"i-name\">") + J.s((d.get("name") if d is Dictionary else J.g(d, "name")))) + "</span><span class=\"i-tag\">") + J.s(J.gi(L_GameData.TIERS, (d.get("tier") if d is Dictionary else J.g(d, "tier"))))) + " &middot; ") + J.s(J.gi(L_GameData.SLOTS, (d.get("slot") if d is Dictionary else J.g(d, "slot"))))) + ((("<span class=\"sr\"> &middot; gate " + J.s(J.gi(L_GameData.RANKS, (d.get("set") if d is Dictionary else J.g(d, "set"))))) + " set</span>") if ((not J.t((d.get("uq") if d is Dictionary else J.g(d, "uq"))) and not J.t((d.get("tower") if d is Dictionary else J.g(d, "tower")))) and J.t(J.gi(L_GameData.RANKS, (d.get("set") if d is Dictionary else J.g(d, "set"))))) else "")) + (((" &middot; <span class=\"i-floor\">Hell Tower " + J.s((d.get("floor") if d is Dictionary else J.g(d, "floor")))) + "</span>") if J.t((d.get("tower") if d is Dictionary else J.g(d, "tower"))) else "")) + (((((" &middot; <span class=\"i-aw\" title=\"" + J.s(L_GamePhasesTown.AWAKEN_TXT)) + "\">Awakened ") + J.s(J.gi(L_GamePhasesTown.AWAKEN_RN, (it.get("aw") if it is Dictionary else J.g(it, "aw"))))) + "</span>") if J.t((it.get("aw") if it is Dictionary else J.g(it, "aw"))) else "")) + "</span></div>") + "<div class=\"i-stats\">") + J.s(statsHTML(d, it))) + "</div>") + ((((((("<div class=\"i-rb\">Riftborn &middot; depth " + J.s(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d"))) + " &middot; <b>") + J.s(J.g(J.gi(L_GameRift.RB_POW, J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "p")), "name"))) + "</b>: ") + J.s(L_GameRift.rbDesc(it))) + "</div>") if (J.t((it.get("rb") if it is Dictionary else J.g(it, "rb"))) and J.t(J.gi(L_GameRift.RB_POW, J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "p")))) else "")) + (((("<div class=\"i-hf\">Heartforged from " + J.s((it.get("hf") if it is Dictionary else J.g(it, "hf")))) + ((((" &middot; <b>" + J.s(J.g(J.gi(L_GameForge.HF_POW, (it.get("pw") if it is Dictionary else J.g(it, "pw"))), "name"))) + "</b>: ") + J.s(J.g(J.gi(L_GameForge.HF_POW, (it.get("pw") if it is Dictionary else J.g(it, "pw"))), "desc"))) if J.t((it.get("pw") if it is Dictionary else J.g(it, "pw"))) else "")) + "</div>") if J.t((it.get("hf") if it is Dictionary else J.g(it, "hf"))) else "")) + J.s(L_UiHero.soLineHTML(it))) + J.s((detl(("fx" + J.s((d.get("flag") if d is Dictionary else J.g(d, "flag")))), J.gi(J.mc_split(J.gi(L_GameData.FLAGS, (d.get("flag") if d is Dictionary else J.g(d, "flag"))), ":"), 0.0), J.gi(L_GameData.FLAGS, (d.get("flag") if d is Dictionary else J.g(d, "flag"))), "i-fx") if J.t((d.get("flag") if d is Dictionary else J.g(d, "flag"))) else ""))) + L_GameMakes.line(d) + J.s(setLine(d))) + J.s((cmpHTML(it) if (cmp is Array or cmp is Dictionary or (cmp and cmp == cmp)) else ""))) + "</div><div class=\"i-acts\">") + J.s((acts if (acts is Array or acts is Dictionary or (acts and acts == acts)) else ""))) + "</div></div>")

static func lockBtn(it = null):
	return (((((((((("<button class=\"btn small lockb" + (" on" if J.t((it.get("lk") if it is Dictionary else J.g(it, "lk"))) else "")) + "\" data-a=\"lock\" data-k=\"") + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "\" aria-pressed=\"") + J.s((not not J.t((it.get("lk") if it is Dictionary else J.g(it, "lk")))))) + "\" title=\"") + ("Locked: never sold, salvaged or discarded. Press to unlock." if J.t((it.get("lk") if it is Dictionary else J.g(it, "lk"))) else "Lock it so it is never sold, salvaged or discarded")) + "\">") + ("Locked" if J.t((it.get("lk") if it is Dictionary else J.g(it, "lk"))) else "Lock")) + "</button>")

static func reforgeBtn(it = null):
	return ("" if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else (awakenBtn(it) if J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq")) else (((((((("<button class=\"btn small\" data-a=\"reforge\" data-k=\"" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "\"") + (" disabled" if J.lt(J.g(L_GameData.S, "gold"), L_GameRuns.reforgeCost(it)) else "")) + " title=\"Re-roll its bonus lines\">Reforge &middot; ") + J.s(gold(L_GameRuns.reforgeCost(it)))) + "</button>") + J.s(enchBtn(it))) + J.s(attuneBtn(it)))))

static func attuneBtn(it = null):
	return ("" if (not J.t((it.get("rb") if it is Dictionary else J.g(it, "rb"))) or J.ge(J.g((it.get("rb") if it is Dictionary else J.g(it, "rb")), "d"), L_GameRift.RB_DMAX)) else (((((((("<button class=\"btn small\" data-a=\"attune\" data-k=\"" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "\"") + (" disabled" if J.lt(L_GameRift.riftShards(), L_GameRift.attuneCost(it)) else "")) + " title=\"Raise its depth by ") + J.s(L_GameRift.RB_ATT_STEP)) + " with Rift Shards\">Attune &middot; ") + J.s(L_GameRift.attuneCost(it))) + " shards</button>"))

static func dust(n = null):
	return (("<span class=\"dust-n\">" + J.mc_toLocaleString(n)) + " dust</span>")

static func enchBtn(it = null):
	if (((J.t(J.g(J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id"))), "uq")) or J.t((it.get("hf") if it is Dictionary else J.g(it, "hf")))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(L_GamePhasesTown.workOpen())):
		return L_UiHero.hfSwapHTML(it)
	var open = J.eq((L_UiIcons.ui.get("ench") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ench")), (it.get("u") if it is Dictionary else J.g(it, "u")))
	var c = L_GamePhasesTown.enchCost(it)
	var poor = J.lt(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), c)
	var ro = ((it.get("ro") if it is Dictionary else J.g(it, "ro")) if J.t((it.get("ro") if it is Dictionary else J.g(it, "ro"))) else [])
	var h = (((("<button class=\"btn small\" data-a=\"ench\" data-k=\"" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "\" aria-expanded=\"") + J.s(open)) + "\" title=\"Spend bone dust on its bonus lines\">Enchant</button>")
	if (open is Array or open is Dictionary or (open and open == open)):
		var _f1 = func(r = null, i = null):
			return (((((((((((("<button class=\"btn small\" data-a=\"enchline\" data-k=\"" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "|") + J.s(i)) + "\"") + (" disabled" if (poor is Array or poor is Dictionary or (poor and poor == poor)) else "")) + ">Re-roll ") + J.s(statTxt((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)), (r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0))))) + " &middot; ") + J.s(dust(c))) + "</button>") + J.s(temperBtn(it, i))) + J.s(psTemperBtns(it, i)))
		h = (J.s(h) + (((("<div class=\"ench\">" + ((((((("<button class=\"btn small primary\" data-a=\"enchadd\" data-k=\"" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "\"") + (" disabled" if (poor is Array or poor is Dictionary or (poor and poor == poor)) else "")) + ">Add a line &middot; ") + J.s(dust(c))) + "</button>") if J.lt((float(ro.size()) if ro is Array else J.length_(ro)), L_GamePhasesTown.lineMax(it)) else "")) + J.mc_join(J.mc_map(ro, _f1), "")) + ("<span class=\"u-sub\">Common gear has no room for a bonus line.</span>" if (not J.t((float(ro.size()) if ro is Array else J.length_(ro))) and not J.t(L_GamePhasesTown.lineMax(it))) else "")) + "</div>"))
		pass
	return h

static func awakenBtn(it = null):
	if not J.t(L_GamePhasesTown.workOpen()):
		return ""
	var c = L_GamePhasesTown.awakenCost(it)
	if not (c is Array or c is Dictionary or (c and c == c)):
		return "<span class=\"u-sub\">Fully awakened</span>"
	var T_ = J.gi(L_GameSkillsMarket.TROPHY, (c.get("key") if c is Dictionary else J.g(c, "key")))
	var have = (J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (c.get("key") if c is Dictionary else J.g(c, "key"))) if J.t(J.gi((L_GameData.S.get("trophies") if L_GameData.S is Dictionary else J.g(L_GameData.S, "trophies")), (c.get("key") if c is Dictionary else J.g(c, "key")))) else 0.0)
	return (((((((((((((((((("<button class=\"btn small\" data-a=\"awaken\" data-k=\"" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "\"") + ("" if J.t(L_GamePhasesTown.canAwaken(it)) else " disabled")) + " title=\"") + J.s(L_GamePhasesTown.AWAKEN_TXT)) + "\">Awaken ") + J.s(J.gi(L_GamePhasesTown.AWAKEN_RN, (J.bor((it.get("aw") if it is Dictionary else J.g(it, "aw")), 0.0) + 1.0)))) + " &middot; ") + J.s(gold((c.get("g") if c is Dictionary else J.g(c, "g"))))) + " &middot; ") + J.s(dust((c.get("d") if c is Dictionary else J.g(c, "d"))))) + " &middot; ") + J.s(((T_.get("name") if T_ is Dictionary else J.g(T_, "name")) if (T_ is Array or T_ is Dictionary or (T_ and T_ == T_)) else "hearts"))) + " ") + J.s(have)) + "/") + J.s((c.get("h") if c is Dictionary else J.g(c, "h")))) + "</button>")

static func temperBtn(it = null, i = null):
	var r = J.gi((it.get("ro") if it is Dictionary else J.g(it, "ro")), i)
	var to = L_GamePhasesTown.temperTo(it, i)
	var mx = L_GamePhasesTown.rollMax(it, (r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)))
	var c = L_GamePhasesTown.temperCost(it)
	return ((("<span class=\"u-sub\">" + J.s(statTxt((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)), (r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0))))) + ": at its best</span>") if (to == null) else (((((((((((((("<button class=\"btn small\" data-a=\"temper\" data-k=\"" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "|") + J.s(i)) + "\"") + (" disabled" if J.lt(J.g(L_GameData.S, "gold"), c) else "")) + " title=\"Move this line a quarter of the way to its best roll\">Temper: ") + J.s((r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0)))) + " &rarr; ") + J.s(to)) + " (max ") + J.s(mx)) + ") &middot; ") + J.s(gold(c))) + "</button>"))

static func pc(p = null):
	p = (J.n(p) * 100.0)
	return ((J.mc_toFixed(p, 0.0) if J.ge(p, 10.0) else (J.mc_toFixed(p, 1.0) if J.ge(p, 1.0) else J.mc_toFixed(p, 2.0))) + "%")

static func equipHTML():
	var locked = J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")
	var _f1 = func(sl = null):
		var it = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)
		return (itemCard(it, ("" if (locked is Array or locked is Dictionary or (locked and locked == locked)) else ((("<button class=\"btn small\" data-a=\"unequip\" data-k=\"" + J.s(sl)) + "\">Unequip</button>") + J.s(reforgeBtn(it))))) if (it is Array or it is Dictionary or (it and it == it)) else (("<div class=\"gempty\">No " + J.mc_toLowerCase(J.gi(L_GameData.SLOTS, sl))) + " equipped.</div>"))
	var rows = J.mc_join(J.mc_map(["weapon", "armor", "relic"], _f1), "")
	var _f2 = func(n = null, i = null):
		return {"n": n, "i": i, "c": L_GameGateRules.setCount(i)}
	var _f3 = func(x = null):
		return J.ge((x.get("c") if x is Dictionary else J.g(x, "c")), 2.0)
	var sets = J.mc_filter(J.mc_map(L_GameGateRules.SET_NAMES, _f2), _f3)
	var _f4 = func(sl_1 = null):
		return J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl_1)
	var _f5 = func(x_1 = null):
		return ((((((("<p class=\"q-note ok\">" + J.s((x_1.get("n") if x_1 is Dictionary else J.g(x_1, "n")))) + " set (") + J.s((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")))) + "/3): ") + J.s(L_GamePlayer.buffTxt(J.gi(J.gi(L_GameGateRules.SET_BONUS, (x_1.get("i") if x_1 is Dictionary else J.g(x_1, "i"))), 2.0)))) + ((", " + J.s(L_GamePlayer.buffTxt(J.gi(J.gi(L_GameGateRules.SET_BONUS, (x_1.get("i") if x_1 is Dictionary else J.g(x_1, "i"))), 3.0))) + L_GameMakes.set_txt(x_1.i)) if J.ge((x_1.get("c") if x_1 is Dictionary else J.g(x_1, "c")), 3.0) else "")) + "</p>")
	var _f6 = func(U = null, i_1 = null):
		return {"U": U, "c": L_GameGateRules.usetCount(i_1)}
	var _f7 = func(x_2 = null):
		return J.ge((x_2.get("c") if x_2 is Dictionary else J.g(x_2, "c")), 2.0)
	var _f8 = func(x_3 = null):
		return ((((((("<p class=\"q-note uset-on\">" + J.s(J.g((x_3.get("U") if x_3 is Dictionary else J.g(x_3, "U")), "name"))) + " (") + J.s((x_3.get("c") if x_3 is Dictionary else J.g(x_3, "c")))) + "/3): ") + J.s(L_GamePlayer.buffTxt(J.gi(J.g((x_3.get("U") if x_3 is Dictionary else J.g(x_3, "U")), "b"), 2.0)))) + ((", " + J.s(L_GamePlayer.buffTxt(J.gi(J.g((x_3.get("U") if x_3 is Dictionary else J.g(x_3, "U")), "b"), 3.0)))) if J.ge((x_3.get("c") if x_3 is Dictionary else J.g(x_3, "c")), 3.0) else "")) + "</p>")
	return (((((((((((("<section class=\"win" + J.s(L_Scenes.foldCls("equip"))) + "\" aria-labelledby=\"h-gear\"><h2 class=\"win-h\" id=\"h-gear\">Equipment<span class=\"fold-sum\">") + J.s(J.length_(J.mc_filter(L_GameData.GEAR_SLOTS, _f4)))) + "/3 worn</span>") + J.s(L_Scenes.foldBtn("equip"))) + "</h2><div class=\"items\">") + J.s(rows)) + "</div>") + (J.mc_join(J.mc_map(sets, _f5), "") if J.t((float(sets.size()) if sets is Array else J.length_(sets))) else "")) + J.mc_join(J.mc_map(J.mc_filter(J.mc_map(L_GameGateRules.USET, _f6), _f7), _f8), "")) + ("<p class=\"q-note\">Gear is locked while you fight.</p>" if (locked is Array or locked is Dictionary or (locked and locked == locked)) else "")) + "</section>")

static func traitTip(m = null, t = null):
	return ((J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "desc")) + ((" " + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "story"))) if J.t(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "story")) else "")) + ((" " + J.s(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, (m.get("cd") if m is Dictionary else J.g(m, "cd"))), "story"))) if ((J.t((m.get("cd") if m is Dictionary else J.g(m, "cd"))) and J.t(J.gi(L_GameGateRules.CORPSE_CONDS, (m.get("cd") if m is Dictionary else J.g(m, "cd"))))) and J.eq(J.g(J.gi(L_GameGateRules.CORPSE_CONDS, (m.get("cd") if m is Dictionary else J.g(m, "cd"))), "trait"), t)) else ""))

static func traitChips(m = null):
	var stage = ((m.get("stage") if m is Dictionary else J.g(m, "stage")) if J.t((m.get("stage") if m is Dictionary else J.g(m, "stage"))) else 0.0)
	var next = L_GameSkillsMarket.evoNext(m)
	var _f1 = func(t = null):
		return (((((("<span class=\"trait" + (" cmdr" if (t is String and t == "commander") else "")) + "\" title=\"") + J.s(traitTip(m, t))) + "\">") + J.s(J.g(J.gi(L_GameSkillsMarket.TRAITS, t), "name"))) + "</span>")
	return (((((("<div class=\"traits\">" + J.mc_join(J.mc_map(((m.get("traits") if m is Dictionary else J.g(m, "traits")) if J.t((m.get("traits") if m is Dictionary else J.g(m, "traits"))) else []), _f1), "")) + ((("<span class=\"trait recl\" title=\"Won back from the rival: +" + J.s(J.m_round((J.n(L_GameRivalArc.RECL_K) * 100.0)))) + "% to its stats\">Reclaimed</span>") if J.t((m.get("recl") if m is Dictionary else J.g(m, "recl"))) else "")) + J.s(markChips(m))) + J.s(L_UiArmy.bondChips(m))) + ((("<span class=\"evo\">Evolves at Lv " + J.s(next)) + "</span>") if (next != null) else ("<span class=\"evo\">Eternal</span>" if J.eq(stage, L_GameSkillsMarket.STAGE_MAX) else ""))) + "</div>")

static func markChips(m = null):
	var _f1 = func(k = null):
		return ((((("<span class=\"trait mark\" title=\"" + J.s(L_GameSkillsMarket.markDesc(m, k))) + "\">") + J.s(J.g(J.gi(L_GameSkillsMarket.MARK, k), "name"))) + (" (empowered)" if J.gt(L_GameSkillsMarket.markLv(m, k), 1.0) else "")) + "</span>")
	return (J.mc_join(J.mc_map(J.concat_all([J.to_array(J.new_obj("Set", [((m.get("marks") if m is Dictionary else J.g(m, "marks")) if J.t((m.get("marks") if m is Dictionary else J.g(m, "marks"))) else [])]))]), _f1), "") + ("<span class=\"trait mark-pend\" title=\"Choose its mark out of battle, on its card on the Army page\">Ready to choose</span>" if J.t(L_GameSkillsMarket.markPend(m)) else ""))

static func statGainList(k = null):
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _f1 = func():
		return {"Strike": L_GamePlayer.pAtk(), "Max HP": L_GamePlayer.pMax(), "Mana": L_GamePlayer.pMana(), "Siphon": L_GamePlayer.pSiph(), "Ward": L_GamePlayer.pWard(), "Slots": L_GamePlayer.slots()}
	var f = _f1
	var _f2 = func():
		return {"crit": L_GamePlayer.strCrit(), "armor pierce": (J.n(L_GamePlayer.strPen()) * 100.0), "damage taken": (-J.n(L_GamePlayer.conDr())), "healing received": L_GamePlayer.conHeal(), "skill damage": L_GamePlayer.intSkill(), "minion attack": L_GamePlayer.statMinion(), "minion HP": L_GamePlayer.conMinion()}
	var g = _f2
	var a = J.fcall(f, [])
	var ga = J.fcall(g, [])
	var _o3 = (P_.get("stats") if P_ is Dictionary else J.g(P_, "stats"))
	var _k4 = k
	var _t5 = J.n(J.gi(_o3, _k4))
	J.si(_o3, _k4, _t5 + 1.0)
	var b = J.fcall(f, [])
	var gb = J.fcall(g, [])
	var _o6 = (P_.get("stats") if P_ is Dictionary else J.g(P_, "stats"))
	var _k7 = k
	var _t8 = J.n(J.gi(_o6, _k7))
	J.si(_o6, _k7, _t8 + -1.0)
	var _f9 = func(x = null):
		return (not J.eq(J.gi(b, x), J.gi(a, x)))
	var _f10 = func(x_1 = null):
		return [x_1, (J.n(J.gi(b, x_1)) - J.n(J.gi(a, x_1))), ""]
	var out = J.mc_map(J.mc_filter(J.call_static("Object", "keys", [a]), _f9), _f10)
	for x_2 in J.keys(ga):
		var d = J.div(J.m_round(((J.n(J.gi(gb, x_2)) - J.n(J.gi(ga, x_2))) * 100.0)), 100.0)
		if (d is Array or d is Dictionary or (d and d == d)):
			J.mc_push(out, [x_2, d, "%"])
			pass
		pass
	if (k is String and k == "will"):
		J.mc_push(out, ["raise", L_GameRuns.RAISE_WILL, "%"], ["minions", 2.0, "%"])
		pass
	return out

static func statGain(k = null):
	var _f1 = func(_p0 = null):
		var x = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var d = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var u = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		return ((((J.s(x) + " ") + ("+" if J.gt(d, 0.0) else "")) + J.s(d)) + J.s(u))
	return J.mc_join(J.mc_map(statGainList(k), _f1), ", ")

static func gainG(k = null):
	var _f1 = func(_p0 = null):
		var x = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var d = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var u = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		return ((((("<span class=\"sv\">" + J.s(L_UiIcons.sgl(J.gi(GAIN_G, x), (J.gi(GAIN_W, x) if J.t(J.gi(GAIN_W, x)) else (J.mc_toUpperCase((x[0] if x is Array and x.size() > 0 else J.gi(x, 0.0))) + J.s(J.mc_slice(x, 1.0))))))) + ("+" if J.gt(d, 0.0) else "")) + J.s(d)) + J.s(u)) + "</span>")
	return J.mc_join(J.mc_map(statGainList(k), _f1), " ")

static func statusHTML():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var st = (P_.get("stats") if P_ is Dictionary else J.g(P_, "stats"))
	var ri = L_GamePlayer.pRankI()
	var rows = [["strength", "Strength", "Strike damage, crit chance, armor piercing, minion attack, Command", ["atk", "crit", "pierce", "matk"]], ["constitution", "Constitution", "Max HP, damage taken, healing received, minion HP, Command, Endurance", ["hp", "dr", "heal", "mhp"]], ["intelligence", "Intelligence", "Mana, Siphon, Ward, skill damage, minion attack, Command", ["mana", "siph", "ward", "skill", "matk"]], ["will", "Will", "Mana, army slots, raise odds, minion bond", ["mana", "slot", "raise", "mpow"]]]
	var canAlloc = ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) if J.t(J.gt((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 0.0)) else J.gt((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 0.0))
	var _f1 = func(id = null):
		return J.g(J.gi(L_GamePlayer.TITLE, id), "name")
	var _f2 = func(r = null):
		var _f3 = func(g = null):
			return L_UiIcons.sgl(g)
		return (((((((("<div class=\"stat\"><div>" + J.s(detl(("st" + J.s((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)))), (((("<b>" + J.s((r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0)))) + "</b><span class=\"st-g\">") + J.mc_join(J.mc_map((r[3] if r is Array and r.size() > 3 else J.gi(r, 3.0)), _f3), "")) + "</span>"), ((("<small>" + J.s((r[2] if r is Array and r.size() > 2 else J.gi(r, 2.0)))) + "</small>") + ((("<small>Next point: " + J.s(statGain((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0))))) + "</small>") if (canAlloc is Array or canAlloc is Dictionary or (canAlloc and canAlloc == canAlloc)) else "")), "sdesc", 1.0))) + ((("<small class=\"gain\">Next: " + J.s(gainG((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0))))) + "</small>") if (canAlloc is Array or canAlloc is Dictionary or (canAlloc and canAlloc == canAlloc)) else "")) + "</div><span class=\"val\">") + J.s(J.gi(st, (r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0))))) + ((("<small class=\"gb\"> +" + J.s(J.fcall(L_GameData.G, [(r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0))]))) + "</small>") if J.t(J.fcall(L_GameData.G, [(r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0))])) else "")) + "</span>") + ((((("<button class=\"plus\" data-a=\"alloc\" data-k=\"" + J.s((r[0] if r is Array and r.size() > 0 else J.gi(r, 0.0)))) + "\" aria-label=\"Add a point to ") + J.s((r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0)))) + "\">+</button>") if (canAlloc is Array or canAlloc is Dictionary or (canAlloc and canAlloc == canAlloc)) else "<span class=\"plus-slot\"></span>")) + "</div>")
	var _h = J.s((((((((((((((((((((((((((((((((((((((((((((("<section class=\"win\" aria-labelledby=\"h-status\"><h2 class=\"win-h\" id=\"h-status\">Status</h2>" + "\u0001<div class=\"id-row\"><div class=\"badge r") + J.s(ri)) + "\" title=\"Necromancer rank\">") + J.s(J.gi(L_GameData.RANKS, ri))) + "</div><div><div class=\"who\">Gravewalker</div>") + ((((((((((("<div class=\"faith-l " + J.s(L_GamePantheon.faithOf())) + "\" title=\"Devotion rank ") + J.s(L_GamePantheon.faithRank())) + " of ") + J.s(L_GamePantheon.DEV_RANKS)) + "\">") + J.s(J.g(J.gi(L_GamePantheon.FAITH, L_GamePantheon.faithOf()), "name"))) + " &middot; ") + J.s(L_GamePantheon.faithRank())) + "</div>") if J.t(L_GamePantheon.faithOf()) else "")) + ((((("<div class=\"ttl\" title=\"" + J.s(L_GamePlayer.buffTxt(J.g(J.gi(L_GamePlayer.TITLE, J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "sel")), "b")))) + "\">") + J.s(L_GamePlayer.titleName())) + "</div>") if J.t(L_GamePlayer.titleName()) else "")) + ((("<div class=\"ttl insc-l\" title=\"Inscribed titles\">" + J.mc_join(J.mc_map(L_GameCollection.inscList(), _f1), " &middot; ")) + "</div>") if J.t(J.length_(L_GameCollection.inscList())) else "")) + J.s(sealsHTML())) + "<div class=\"num dim\" style=\"font-size:12px\">Level ") + J.s((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")))) + "</div></div></div>") + "<div class=\"vials\">") + J.s(L_UiIcons.vial("HP", (P_.get("hp") if P_ is Dictionary else J.g(P_, "hp")), L_GamePlayer.pMax(), "hp"))) + J.s(L_UiIcons.vial("Mana", (P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GamePlayer.pMana(), "mp"))) + "</div>") + "<div class=\"xp-eng\">") + J.s(L_UiIcons.meter("XP", (P_.get("xp") if P_ is Dictionary else J.g(P_, "xp")), J.fcall(L_GameData.need, [(P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))]), "xp"))) + "</div>\u0002") + (((("<div class=\"chips\">" + ((((("<span class=\"chip pts\">" + J.s((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")))) + " unspent point") + ("s" if J.gt((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 1.0) else "")) + "</span>") if J.gt((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 0.0) else "")) + ((((("<span class=\"chip pts\">" + J.s((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")))) + " skill point") + ("s" if J.gt((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 1.0) else "")) + "</span>") if J.gt((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 0.0) else "")) + "</div>") if (J.gt((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 0.0) or J.gt((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 0.0)) else "")) + ((("<div class=\"chips\"><span class=\"chip mem-buff\" title=\"Honoured a fallen minion today\">Remembered: +" + J.s(J.m_round((J.n(L_GamePhasesTown.MEM_HP) * 100.0)))) + "% minion max HP until dawn</span></div>") if J.t(L_GamePhasesTown.remembered()) else "")) + J.s(L_UiProgression.pactChipsHTML())) + J.s(L_UiHero.phylHTML())) + J.s(L_UiHero.scarStripHTML())) + "\u0003<div class=\"stats\">") + J.mc_join(J.mc_map(rows, _f2), "")) + "</div>\u0004") + "<div class=\"derived\"><div>") + J.s(L_UiIcons.sgl("atk"))) + "<b>") + J.s(L_GamePlayer.pAtk())) + "</b></div><div>") + J.s(L_UiIcons.sgl("siph"))) + "<b>") + J.s(L_GamePlayer.pSiph())) + "</b></div><div>") + J.s(L_UiIcons.sgl("slot"))) + "<b>") + J.s(L_GamePlayer.slots())) + "</b></div></div>") + ((((((("<p class=\"cmd-line u-sub\" title=\"Command: your hero draws on the power of your three strongest minions\">Command: +" + J.s(L_GamePlayer.cmdAtk())) + " Strike, +") + J.s(L_GamePlayer.cmdSiph())) + " Siphon, +") + J.s(L_GamePlayer.cmdHp())) + " max HP</p>") if ((J.t(L_GamePlayer.cmdAtk()) or J.t(L_GamePlayer.cmdSiph())) or J.t(L_GamePlayer.cmdHp())) else "")) + ((((((("<p class=\"u-sub\" title=\"Endurance: Constitution in long fights (game-builds.js)\">Endurance: +" + J.s(J.div(J.m_round((J.div((J.n(L_GameData.CON_ENDURE) * J.n(L_GameData.A("constitution"))), 10.0) * 1000.0)), 10.0))) + "% damage a turn after turn ") + J.s(L_GameData.ENDURE_FROM)) + ", up to +") + J.s(J.m_round((J.n(L_GameData.CON_ENDURE_CAP) * 100.0)))) + "%</p>") if J.gt(L_GameData.A("constitution"), 0.0) else "")) + J.s(L_UiHero.buildLineHTML())) + "</section>"))
	if not L_Screens.native:
		return _h.replace("\u0001", "").replace("\u0002", "").replace("\u0003", "").replace("\u0004", "")
	# R68: who you are and your four stats drawn; HP, mana and XP are on the hero's plate already
	var rws := []
	for r in rows:
		rws.append({"id": r[0], "name": L_Screens.tx(r[1]), "desc": L_Screens.tx(r[2]), "val": J.gi(st, r[0]), "gb": J.fcall(L_GameData.G, [r[0]]),
			"next": (L_Screens.tx("Next point") + ": " + J.s(L_Screens.tx(statGain(r[0])))) if J.t(canAlloc) else "", "can": J.t(canAlloc)})
	var insc := []
	for id in J.to_array(L_GameCollection.inscList()): insc.append(L_Screens.tx(_f1.call(id)))
	var o := {"rank": J.s(J.gi(L_GameData.RANKS, ri)), "ri": int(J.n(ri)), "who": L_Screens.tx("Gravewalker"), "lvl": int(J.n(J.g(P_, "lvl"))),
		"faith": (L_Screens.tx(J.g(J.gi(L_GamePantheon.FAITH, L_GamePantheon.faithOf()), "name")) + " · " + J.s(L_GamePantheon.faithRank())) if J.t(L_GamePantheon.faithOf()) else "",
		"faith_id": J.s(L_GamePantheon.faithOf()) if J.t(L_GamePantheon.faithOf()) else "",
		"title": L_Screens.tx(L_GamePlayer.titleName()) if J.t(L_GamePlayer.titleName()) else "", "insc": insc, "stats": rws,
		"atk": J.n(L_GamePlayer.pAtk()), "siph": J.n(L_GamePlayer.pSiph()), "slots": J.n(L_GamePlayer.slots())}
	var h1 := _h.get_slice("\u0001", 0)
	var seals := J.s(sealsHTML())
	var mid := _h.get_slice("\u0002", 1).get_slice("\u0003", 0)
	var tail := _h.get_slice("\u0004", 1)
	return h1 + L_Screens.status_place(o) + seals + mid + tail

static func questHTML():
	if J.t(L_GameDread.ordersOn()):
		return L_GameDread.ordersHTML()
	var q = (L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest"))
	var rows = [["Defeat foes", (q.get("kills") if q is Dictionary else J.g(q, "kills")), (L_GameData.QUEST.get("kills") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "kills"))], ["Clear rooms", (q.get("rooms") if q is Dictionary else J.g(q, "rooms")), (L_GameData.QUEST.get("rooms") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "rooms"))], ["Clear a dungeon", (q.get("clears") if q is Dictionary else J.g(q, "clears")), (L_GameData.QUEST.get("clears") if L_GameData.QUEST is Dictionary else J.g(L_GameData.QUEST, "clears"))]]
	var done = L_GamePlayer.questDone()
	var _f1 = func(r = null):
		return J.ge((r[1] if r is Array and r.size() > 1 else J.gi(r, 1.0)), (r[2] if r is Array and r.size() > 2 else J.gi(r, 2.0)))
	var _f2 = func(r_1 = null):
		return (((((((("<div class=\"q-row\"><span class=\"box" + (" on" if J.ge((r_1[1] if r_1 is Array and r_1.size() > 1 else J.gi(r_1, 1.0)), (r_1[2] if r_1 is Array and r_1.size() > 2 else J.gi(r_1, 2.0))) else "")) + "\"></span><span>") + J.s((r_1[0] if r_1 is Array and r_1.size() > 0 else J.gi(r_1, 0.0)))) + "</span><span class=\"num\">") + J.s(J.m_min_v([(r_1[1] if r_1 is Array and r_1.size() > 1 else J.gi(r_1, 1.0)), (r_1[2] if r_1 is Array and r_1.size() > 2 else J.gi(r_1, 2.0))]))) + "/") + J.s((r_1[2] if r_1 is Array and r_1.size() > 2 else J.gi(r_1, 2.0)))) + "</span></div>")
	return ((((((((((("<section class=\"win" + J.s(L_Scenes.foldCls("quest"))) + "\" aria-labelledby=\"h-quest\"><h2 class=\"win-h\" id=\"h-quest\">Daily quest &middot; Day ") + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + "<span class=\"fold-sum\">") + ("claimed" if J.t((q.get("claimed") if q is Dictionary else J.g(q, "claimed"))) else ("ready to claim" if (done is Array or done is Dictionary or (done and done == done)) else (J.s(J.length_(J.mc_filter(rows, _f1))) + "/3")))) + "</span>") + J.s(L_Scenes.foldBtn("quest"))) + "</h2>") + J.mc_join(J.mc_map(rows, _f2), "")) + ("<p class=\"q-note ok\">Reward claimed for today.</p>" if J.t((q.get("claimed") if q is Dictionary else J.g(q, "claimed"))) else ("<button class=\"btn primary\" data-a=\"claim\">Claim reward</button>" if (done is Array or done is Dictionary or (done and done == done)) else (((("<p class=\"q-note\" title=\"Unfinished at dawn, it simply lapses.\">Reward: +" + J.s(L_GameData.QUEST_PTS)) + " stat point") + ("s" if J.gt(L_GameData.QUEST_PTS, 1.0) else "")) + " &middot; XP</p>")))) + "</section>")

static func bountyHTML():
	var list = L_GamePhasesTown.bounties()
	var town = J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")
	var _f1 = func(r = null):
		return J.mc_join(J.mc_filter([(gold((r.get("g") if r is Dictionary else J.g(r, "g"))) if J.t((r.get("g") if r is Dictionary else J.g(r, "g"))) else ""), ("Grave Salts" if J.t((r.get("salt") if r is Dictionary else J.g(r, "salt"))) else ""), (dust((r.get("dust") if r is Dictionary else J.g(r, "dust"))) if J.t((r.get("dust") if r is Dictionary else J.g(r, "dust"))) else ""), ((("a " + J.s(J.gi(L_GameData.TIERS, J.gi(L_GameData.SET_TIER, L_GamePhasesTown.topGate())))) + " piece with bonus lines") if J.t((r.get("gear") if r is Dictionary else J.g(r, "gear"))) else "")], J.builtin("Boolean")), " + ")
	var rw = _f1
	var _f2 = func(b = null):
		var _t3 = L_GamePhasesTown.bountyDone(b)
		return ((not J.t((b.get("claimed") if b is Dictionary else J.g(b, "claimed")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _f4 = func(b_1 = null, i = null):
		var got = J.m_min_v([L_GamePhasesTown.bountyGot(b_1), (b_1.get("n") if b_1 is Dictionary else J.g(b_1, "n"))])
		var done = J.ge(got, (b_1.get("n") if b_1 is Dictionary else J.g(b_1, "n")))
		return ((((((((((((("<div class=\"b-row" + (" claimed" if J.t((b_1.get("claimed") if b_1 is Dictionary else J.g(b_1, "claimed"))) else (" done" if (done is Array or done is Dictionary or (done and done == done)) else ""))) + "\"><span>") + J.s(J.mcall(J.gi(L_GamePhasesTown.BOUNTIES, (b_1.get("id") if b_1 is Dictionary else J.g(b_1, "id"))), "t", [(b_1.get("n") if b_1 is Dictionary else J.g(b_1, "n"))]))) + "</span><span class=\"num\">") + J.s(got)) + "/") + J.s((b_1.get("n") if b_1 is Dictionary else J.g(b_1, "n")))) + "</span>") + "<span class=\"u-sub\">") + ("Claimed." if J.t((b_1.get("claimed") if b_1 is Dictionary else J.g(b_1, "claimed"))) else ("Pays " + J.s(J.fcall(rw, [(b_1.get("rw") if b_1 is Dictionary else J.g(b_1, "rw"))]))))) + "</span>") + ((((("<button class=\"btn small primary\" data-a=\"claimb\" data-k=\"" + J.s(i)) + "\"") + (" disabled title=\"Your bag is full\"" if (J.t(J.g((b_1.get("rw") if b_1 is Dictionary else J.g(b_1, "rw")), "gear")) and J.ge(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax())) else "")) + ">Claim</button>") if (((done is Array or done is Dictionary or (done and done == done)) and not J.t((b_1.get("claimed") if b_1 is Dictionary else J.g(b_1, "claimed")))) and (town is Array or town is Dictionary or (town and town == town))) else "")) + "</div>")
	return (((((((((("<section class=\"win" + J.s(L_Scenes.foldCls("bounty"))) + "\" aria-labelledby=\"h-bty\"><h2 class=\"win-h\" id=\"h-bty\">Bounty board<span class=\"fold-sum\">") + J.s(J.length_(J.mc_filter(list, _f2)))) + " ready</span>") + J.s(L_Scenes.foldBtn("bounty"))) + "</h2>") + J.mc_join(J.mc_map(list, _f4), "")) + J.s(brief("bty", (("Up to " + J.s(L_GamePhasesTown.BOUNTY_N)) + " contracts; a new one goes up each dawn while there is room. They never expire. Claim finished ones in town."), "q-note"))) + J.s(L_UiTown.commHTML())) + "</section>")

static func notesHTML():
	var tip = (not not J.t(L_GameSkillsMarket.currentTip()))
	var _f1 = func(n = null):
		return (not ((tip is Array or tip is Dictionary or (tip and tip == tip)) and J.eq((n.get("c") if n is Dictionary else J.g(n, "c")), "story")))
	var ns = J.mc_filter((L_GameData.S.get("notices") if L_GameData.S is Dictionary else J.g(L_GameData.S, "notices")), _f1)
	var dl = (L_GameBoard.dawnList() if ((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") and (not J.eq(L_GameBoard.dawnMode(), "off"))) and J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), L_GameBoard.DAWN_FROM)) else [])
	if ((float(dl.size()) if dl is Array else J.length_(dl)) > 1.0):
		var _f2 = func(x = null):
			return (x.get("m") if x is Dictionary else J.g(x, "m"))
		var ms = J.new_obj("Set", [J.mc_map(dl, _f2)])
		var n0 = (float(ns.size()) if ns is Array else J.length_(ns))
		var _f3 = func(n_1 = null):
			return (not J.mc_has(ms, (n_1.get("m") if n_1 is Dictionary else J.g(n_1, "m"))))
		ns = J.mc_filter(ns, _f3)
		if (J.lt((float(ns.size()) if ns is Array else J.length_(ns)), n0) and not (J.t(L_GameBoard.dawnDue()) or J.t((L_UiIcons.ui.get("dawn") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "dawn"))))):
			J.mc_unshift(ns, {"m": (((("Day " + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + ": ") + J.s((float(dl.size()) if dl is Array else J.length_(dl)))) + " reports. <button class=\"linkbtn\" data-a=\"dawn\">Open the dawn</button>"), "c": "info"})
			pass
		pass
	if not J.t((float(ns.size()) if ns is Array else J.length_(ns))):
		return ""
	var all = ((L_UiIcons.ui.get("notesAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "notesAll")) if J.t((L_UiIcons.ui.get("notesAll") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "notesAll"))) else J.le((float(ns.size()) if ns is Array else J.length_(ns)), NOTE_N))
	if L_Screens.native:   # R69: the notices as signed cards; their words (and links) laid out from the page
		var shown = (ns if (all is Array or all is Dictionary or (all and all == all)) else J.mc_slice(ns, 0.0, NOTE_N))
		var acts := ((((("<button class=\"linkbtn\" data-a=\"notesall\" aria-expanded=\"" + J.s(all)) + "\">") + ("Show fewer" if (all is Array or all is Dictionary or (all and all == all)) else (("Show all (" + J.s((float(ns.size()) if ns is Array else J.length_(ns)))) + ")"))) + "</button>") if J.gt((float(ns.size()) if ns is Array else J.length_(ns)), NOTE_N) else "") + "<button class=\"linkbtn\" data-a=\"dismiss\">Dismiss</button>"
		return L_Screens.notes_place(shown, acts)
	var _f4 = func(n_2 = null):
		return (((("<div class=\"note " + J.s((n_2.get("c") if n_2 is Dictionary else J.g(n_2, "c")))) + "\"><span>") + J.s((n_2.get("m") if n_2 is Dictionary else J.g(n_2, "m")))) + "</span></div>")
	return (((("<div class=\"notes\">" + J.mc_join(J.mc_map((ns if (all is Array or all is Dictionary or (all and all == all)) else J.mc_slice(ns, 0.0, NOTE_N)), _f4), "")) + "<div class=\"note-acts\">") + ((((("<button class=\"linkbtn\" data-a=\"notesall\" aria-expanded=\"" + J.s(all)) + "\">") + ("Show fewer" if (all is Array or all is Dictionary or (all and all == all)) else (("Show all (" + J.s((float(ns.size()) if ns is Array else J.length_(ns)))) + ")"))) + "</button>") if J.gt((float(ns.size()) if ns is Array else J.length_(ns)), NOTE_N) else "")) + "<button class=\"linkbtn\" data-a=\"dismiss\">Dismiss</button></div></div>")

static func armorTag(a = null):
	var p = J.m_round((J.n(a) * 100.0))
	var t = (("Foes shrug off " + J.s(p)) + "% of every hit you and your minions land. Piercing skills such as Bone Spear ignore part of it")
	return (((((("<span class=\"armor-tag\" title=\"" + J.s(t)) + ".\">armor ") + J.s(p)) + "%<span class=\"sr-only\">. ") + J.s(t)) + ".</span></span>")

static func resTag(res_in = null, hits = null):
	var res = [res_in]
	res[0] = (res[0] if J.t(res[0]) else {})
	var _f1 = func(t = null):
		return ((((("<b class=\"dt dt-" + J.s(t)) + "\">") + J.s(L_FxCues.dtGlyph(t))) + J.s(J.g(J.gi(L_GameData.DTYPE, t), "name"))) + "</b>")
	var nm = _f1
	var _f2 = func(lab = null, l = null):
		return ((((("<span class=\"dt-g\">" + J.s(lab)) + ": ") + J.mc_join(J.mc_map(l, nm), ", ")) + "</span>") if J.t((float(l.size()) if l is Array else J.length_(l))) else "")
	var grp = _f2
	var _f3 = func(t_1 = null):
		return J.lt(J.gi(res[0], t_1), 0.0)
	var w = J.mc_filter(L_GameData.DT_IDS, _f3)
	var _f4 = func(t_2 = null):
		return (J.lt(J.gi(res[0], t_2), 0.5) if J.t(J.gt(J.gi(res[0], t_2), 0.0)) else J.gt(J.gi(res[0], t_2), 0.0))
	var r = J.mc_filter(L_GameData.DT_IDS, _f4)
	var _f5 = func(t_3 = null):
		return J.ge(J.gi(res[0], t_3), 0.5)
	var rs = J.mc_filter(L_GameData.DT_IDS, _f5)
	var parts = J.mc_filter([J.fcall(grp, ["Weak", w]), J.fcall(grp, ["Resists", r]), J.fcall(grp, ["Resists strongly", rs]), (J.fcall(grp, ["Strikers deal", [hits]]) if ((hits is Array or hits is Dictionary or (hits and hits == hits)) and (not (hits is String and hits == "phys"))) else "")], J.builtin("Boolean"))
	if not J.t((float(parts.size()) if parts is Array else J.length_(parts))):
		return ""
	return (("<span class=\"dt-tag\" title=\"Weak: takes 25% more damage of that type. Resists: takes 25% less. Resists strongly: takes 50% less. Strikers deal: the damage type of their hits; your resistance lines soften it.\">" + J.mc_join(parts, " &middot; ")) + "</span>")

static func heatMarks(lv = null):
	return (((("<i class=\"hm h" + J.s(lv)) + "\" aria-hidden=\"true\">") + J.mc_repeat(HEAT_SKULL, J.add(lv, 1.0))) + "</i>")

static func bossMet(i = null):
	var _t1 = L_UiCodex.metName(J.gi(J.g(J.gi(L_GameData.DUNGEONS, i), "boss"), 0.0))
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i)))))

static func gateStars(i = null):
	var _f1 = func(_x = null, lv = null):
		return ((not not (J.t((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax"))) and J.ge(J.gi((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax")), i), lv))) if (lv is Array or lv is Dictionary or (lv and lv == lv)) else (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i)))))
	return J.mc_map(L_GameGateRules.HEAT, _f1)

static func inscChips():
	var o = L_GameAbbey.inscOffer()
	var _f1 = func(id = null):
		var I = J.gi(L_GameAbbey.INSCRIPTIONS, id)
		return (((((((("<button class=\"btn small\" data-a=\"inscribe\" data-k=\"" + J.s(id)) + "\" title=\"Earned: ") + J.s((I.get("need") if I is Dictionary else J.g(I, "need")))) + "\"><b>") + J.s((I.get("name") if I is Dictionary else J.g(I, "name")))) + "</b> &middot; ") + J.s((I.get("desc") if I is Dictionary else J.g(I, "desc")))) + "</button>")
	return ((("<p class=\"group-h\">Write one inscription &middot; it stays in the Ledger for every cycle to come</p><div class=\"insc-list\">" + J.mc_join(J.mc_map(o, _f1), "")) + "</div>") if J.t((float(o.size()) if o is Array else J.length_(o))) else "")

static func epilogueArt(k = null):
	return ("" if J.t((L_Scenes.VIEW.get("nobg") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "nobg"))) else (("<div class=\"epi-art\" aria-hidden=\"true\"><svg viewBox=\"0 0 1600 900\" preserveAspectRatio=\"xMidYMid slice\">" + J.s(L_Scenes.scEpilogue(k))) + "</svg></div>"))

static func lastPageHTML():
	if not J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending"))):
		var _f1 = func(_p0 = null):
			var k = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var E_ = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return (((((((((((((((("<div class=\"lp-choice\"><h4>" + J.s((E_.get("name") if E_ is Dictionary else J.g(E_, "name")))) + "</h4><p class=\"lp-line\">&ldquo;") + J.s((E_.get("line") if E_ is Dictionary else J.g(E_, "line")))) + "&rdquo;</p><p class=\"dim\">Title: ") + J.s((E_.get("title") if E_ is Dictionary else J.g(E_, "title")))) + ". New Game+ becomes ") + J.s((E_.get("cycle") if E_ is Dictionary else J.g(E_, "cycle")))) + ": ") + J.s((E_.get("ngp") if E_ is Dictionary else J.g(E_, "ngp")))) + "</p><button class=\"btn ") + ("warn" if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("end:" + J.s(k))) else "primary")) + "\" data-a=\"ending\" data-k=\"") + J.s(k)) + "\">") + J.s((("Press again: " + J.mc_toLowerCase((E_.get("name") if E_ is Dictionary else J.g(E_, "name")))) if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("end:" + J.s(k))) else (E_.get("name") if E_ is Dictionary else J.g(E_, "name"))))) + "</button></div>")
		return ((("<section class=\"win last-page\" aria-labelledby=\"h-lp\"><h2 class=\"win-h\" id=\"h-lp\">The last page</h2><h3 class=\"win-title\">The Ledger lies open, and the pen is in your hand</h3>" + "<p class=\"lede\">The Hunger is gone. What is left is a blank page and a choice Oswin never made. Answer now, or leave it: the page waits, and the gates stay open.</p><div class=\"lp-choices\">") + J.mc_join(J.mc_map(J.call_static("Object", "entries", [L_GameAbbey.ENDINGS]), _f1), "")) + "</div><div class=\"btns\"><button class=\"btn small\" data-a=\"lplater\">Not yet</button></div></section>")
	var st = J.gi(L_GameFaithStory.STORY_BY, ("end_closed" if J.eq(J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "k"), "closed") else "end_kept"))
	return (((((((((((((("<section class=\"win last-page\" aria-labelledby=\"h-lp\"><h2 class=\"win-h\" id=\"h-lp\">" + J.s(J.g(J.gi(L_GameAbbey.ENDINGS, J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "k")), "name"))) + "</h2>") + J.s(epilogueArt(J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "k")))) + "<h3 class=\"win-title\">") + J.s((st.get("t") if st is Dictionary else J.g(st, "t")))) + "</h3><p class=\"lp-text\">") + J.s((st.get("m") if st is Dictionary else J.g(st, "m")))) + "</p><p class=\"lp-text\">") + J.s(J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "v"))) + "</p>") + J.s(inscChips())) + "<p class=\"q-note\">You can keep playing this cycle. New Game+ (Ledger, Settings) now begins ") + J.s(J.g(J.gi(L_GameAbbey.ENDINGS, J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "k")), "cycle"))) + ".</p><div class=\"btns\"><button class=\"btn primary\" data-a=\"lpseen\">Close the Ledger</button></div></section>")

static func lastPageBanner():
	if (not J.t((L_GameData.S.get("lastPage") if L_GameData.S is Dictionary else J.g(L_GameData.S, "lastPage"))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return ""
	if not J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending"))):
		return "<div class=\"note story lp-banner\"><i>Ledger</i><span>The last page waits for your answer.</span><button class=\"btn small\" data-a=\"lpopen\">Open the Ledger</button></div>"
	return ("<div class=\"note story lp-banner\"><i>Ledger</i><span>An inscription waits to be written.</span><button class=\"btn small\" data-a=\"lpopen\">Open the Ledger</button></div>" if J.t(J.length_(L_GameAbbey.inscOffer())) else "")

static func gold(n = null):
	return ((("<span class=\"gold-n\">" + J.s(COIN)) + J.mc_toLocaleString(n)) + "</span>")

static func ascPickHTML():
	var off = L_GameAsc.ascOffer()
	var N = L_GameAsc.ascPicks()
	var pk = ascPickList()
	var kept = L_GameAsc.ascRules()
	var _f1 = func(k = null):
		return (((((("<b title=\"" + J.s(J.g(J.gi(L_GameAsc.ASC_RULES, k), "desc"))) + " ") + J.s(J.g(J.gi(L_GameAsc.ASC_RULES, k), "rew"))) + "\">") + J.s(J.g(J.gi(L_GameAsc.ASC_RULES, k), "name"))) + "</b>")
	var h = ((("<p class=\"q-note\">" + ((("Rules the valley remembers: " + J.mc_join(J.mc_map(kept, _f1), ", ")) + ". ") if J.t((float(kept.size()) if kept is Array else J.length_(kept))) else "")) + ("The Quiet Valley draws no rule." if not (N is Array or N is Dictionary or (N and N == N)) else (((((("Pick up to two rules for ascension level " if J.gt(N, 1.0) else "Pick a rule for ascension level ") + J.s(J.add(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 1.0))) + " (optional): ") + ("they stay" if J.gt(N, 1.0) else "it stays")) + " for every later cycle.") if J.t((float(off.size()) if off is Array else J.length_(off))) else "Every rule is already yours."))) + "</p>")
	if J.t((float(off.size()) if off is Array else J.length_(off))):
		var _f2 = func(k_1 = null):
			var R = J.gi(L_GameAsc.ASC_RULES, k_1)
			var on = J.mc_includes(pk, k_1)
			return (((((((((((((((("<div class=\"item" + (" on" if (on is Array or on is Dictionary or (on and on == on)) else "")) + "\"><div class=\"i-body\"><div class=\"i-top\"><span class=\"i-name\">") + J.s((R.get("name") if R is Dictionary else J.g(R, "name")))) + "</span></div><div class=\"i-stats\">") + J.s((R.get("desc") if R is Dictionary else J.g(R, "desc")))) + "</div><div class=\"i-hf\">") + J.s((R.get("rew") if R is Dictionary else J.g(R, "rew")))) + "</div></div><div class=\"i-acts\"><button class=\"btn small") + (" primary" if (on is Array or on is Dictionary or (on and on == on)) else "")) + "\" data-a=\"ascpick\" data-k=\"") + J.s(k_1)) + "\" aria-pressed=\"") + J.s(on)) + "\">") + ("Chosen" if (on is Array or on is Dictionary or (on and on == on)) else "Choose")) + "</button></div></div>")
		h = (J.s(h) + (("<div class=\"items\">" + J.mc_join(J.mc_map(off, _f2), "")) + "</div>"))
		pass
	var C = L_GameAsc.carryOpts()
	var cn = L_GameAsc.carryN()
	var cp = carryPickList()
	h = (J.s(h) + (("<p class=\"q-note\">" + ((("Carry " + ("up to two more things" if J.gt(cn, 1.0) else "one more thing")) + " into the new cycle (optional):") if J.t((float(C.size()) if C is Array else J.length_(C))) else (("Nothing else to carry: a minion's trait, a building at level " + J.s(L_GameAsc.CARRY_BUILD)) + " or more, a Riftborn or heartforged piece could cross."))) + "</p>"))
	if J.t((float(C.size()) if C is Array else J.length_(C))):
		var _f3 = func(o = null):
			var on_1 = J.mc_includes(cp, (o.get("k") if o is Dictionary else J.g(o, "k")))
			return (((((((((((("<button class=\"btn small" + (" primary" if (on_1 is Array or on_1 is Dictionary or (on_1 and on_1 == on_1)) else "")) + "\" data-a=\"carrypick\" data-k=\"") + J.s((o.get("k") if o is Dictionary else J.g(o, "k")))) + "\" aria-pressed=\"") + J.s(on_1)) + "\" title=\"") + J.s((o.get("desc") if o is Dictionary else J.g(o, "desc")))) + "\">") + J.s(J.gi({"trait": "Trait", "build": "Building", "rb": "Riftborn", "hf": "Heartforged"}, (o.get("kind") if o is Dictionary else J.g(o, "kind"))))) + ": ") + J.s((o.get("name") if o is Dictionary else J.g(o, "name")))) + "</button>")
		h = (J.s(h) + (("<div class=\"chips\">" + J.mc_join(J.mc_map(C, _f3), "")) + "</div>"))
		pass
	return h

static func ascPickList():
	var _f1 = func(k = null):
		return J.mc_includes(L_GameAsc.ascOffer(), k)
	return J.mc_slice(J.mc_filter(((L_UiIcons.ui.get("ascPick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ascPick")) if J.call_static("Array", "isArray", [(L_UiIcons.ui.get("ascPick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ascPick"))]) else []), _f1), 0.0, L_GameAsc.ascPicks())

static func carryPickList():
	var _f1 = func(k = null):
		var _f2 = func(o = null):
			return J.eq((o.get("k") if o is Dictionary else J.g(o, "k")), k)
		return J.mc_some(L_GameAsc.carryOpts(), _f2)
	return J.mc_slice(J.mc_filter(((L_UiIcons.ui.get("carry") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "carry")) if J.call_static("Array", "isArray", [(L_UiIcons.ui.get("carry") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "carry"))]) else []), _f1), 0.0, L_GameAsc.carryN())

static func ngpHTML():
	var n = J.add(((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else 0.0), 1.0)
	var h = (("<p class=\"group-h\">New Game+" + ((" &middot; you are in New Game+ " + J.s((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp")))) if J.t((L_GameData.S.get("ngp") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ngp"))) else "")) + "</p>")
	if not J.t(L_GamePlayer.canNGP()):
		return (((((((J.s(h) + "<p class=\"q-note\">Clear the Throne of Ash to unlock New Game+ ") + J.s(n)) + ". You start again at level 1 with your titles, your bestiary and one unique, against foes with ") + J.s(J.m_round(((J.n(L_GameData.NGP_FOE) * J.n(n)) * 100.0)))) + "% more HP and attack that pay ") + J.s(J.m_round(((J.n(L_GameData.NGP_REWARD) * J.n(n)) * 100.0)))) + "% more XP and gold." + J.s(L_GameData.ngpShareTxt()) + "</p>")
	var own = L_GamePlayer.ownedUniques()
	var sel = ((L_UiIcons.ui.get("ngpPick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngpPick")) if J.mc_includes(own, (L_UiIcons.ui.get("ngpPick") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngpPick"))) else null)
	h = (J.s(h) + (((((((("<div class=\"danger-zone\"><p class=\"q-note\" style=\"margin-top:0\">Begin New Game+ " + J.s(n)) + ": level 1, day 1, a fresh army, bag and gold. You keep your titles and bestiary, and one unique. Foes get ") + J.s(J.m_round(((J.n(L_GameData.NGP_FOE) * J.n(n)) * 100.0)))) + "% more HP and attack and pay ") + J.s(J.m_round(((J.n(L_GameData.NGP_REWARD) * J.n(n)) * 100.0)))) + "% more XP and gold, and you pick a rule for ascension level ") + J.s(n)) + " and one more thing to carry." + J.s(L_GameData.ngpShareTxt()) + "</p>"))
	var _f1 = func(id = null):
		return (((((((("<button class=\"btn small" + (" primary" if J.eq(sel, id) else "")) + "\" data-a=\"ngppick\" data-k=\"") + J.s(id)) + "\" aria-pressed=\"") + J.s(J.eq(sel, id))) + "\">") + J.s(J.g(J.gi(L_GameData.ITEM, id), "name"))) + "</button>")
	h = (J.s(h) + ((("<p class=\"q-note\">Choose the unique to carry:</p><div class=\"chips\">" + J.mc_join(J.mc_map(own, _f1), "")) + "</div>") if J.t((float(own.size()) if own is Array else J.length_(own))) else "<p class=\"q-note\">You hold no unique to carry.</p>"))
	if J.t((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending"))):
		h = (J.s(h) + (((("<p class=\"q-note\"><b>" + J.s(J.g(J.gi(L_GameAbbey.ENDINGS, J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "k")), "cycle"))) + ".</b> ") + J.s(J.g(J.gi(L_GameAbbey.ENDINGS, J.g((L_GameData.S.get("ending") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ending")), "k")), "ngp"))) + "</p>"))
		pass
	if J.t(L_GameAppr.heirOpen()):
		var _f2 = func(i = null):
			var a = J.gi(L_GameAppr.apprL(), i)
			var on = J.eq((L_GameData.S.get("heirPick") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heirPick")), i)
			return (((((((((((("<button class=\"btn small" + (" primary" if (on is Array or on is Dictionary or (on and on == on)) else "")) + "\" data-a=\"apheir\" data-k=\"") + J.s(i)) + "\" aria-pressed=\"") + J.s(on)) + "\" title=\"") + J.s(J.g(J.gi(L_GameAppr.APPR_HEIR, (a.get("t") if a is Dictionary else J.g(a, "t"))), "d"))) + "\">") + J.s((a.get("n") if a is Dictionary else J.g(a, "n")))) + " &middot; ") + J.s(J.g(J.gi(L_GameAppr.APPR_TEMPS, (a.get("t") if a is Dictionary else J.g(a, "t"))), "name"))) + "</button>")
		h = (J.s(h) + (("<p class=\"q-note\">Pass the Ledger to an ordained apprentice (optional): they become the hero of the new cycle, and you stay on as the Mentor.</p><div class=\"chips\">" + J.mc_join(J.mc_map(L_GameAppr.apprHeirs(), _f2), "")) + "</div>"))
		pass
	if J.t(J.length_(((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions")) if J.t((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions"))) else []))):
		var _f3 = func(id_1 = null):
			return J.g(J.gi(L_GameAbbey.INSCRIPTIONS, id_1), "name")
		h = (J.s(h) + (("<p class=\"q-note\">Ledger inscriptions you carry: " + J.mc_join(J.mc_map((L_GameData.S.get("inscriptions") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inscriptions")), _f3), ", ")) + ".</p>"))
		pass
	h = J.add(h, J.add(ascPickHTML(), L_UiProgression.pactPickHTML()))
	return (((J.s(h) + "<div class=\"btns\"><button class=\"btn small warn\" data-a=\"ngp\">") + ("Press again: this replaces your current game" if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "ngp") else (("Begin New Game+ " + J.s(n)) + ((" with " + J.s(J.g(J.gi(L_GameData.ITEM, sel), "name"))) if (sel is Array or sel is Dictionary or (sel and sel == sel)) else "")))) + "</button></div></div>")

static func HELP_LATER():
	var _f1 = func(_D_ = null, i = null):
		return J.gt(L_GameGateRules.heatMax(i), 0.0)
	var _f2 = func(_D__1 = null, i_1 = null):
		var _t3 = (J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr") if J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) else (L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")))
		return (J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i_1) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _t4 = (J.length_(L_GameSkillsMarket.raidGates()) > 0.0)
	var _t5 = J.fcall(L_GameRivalTrials.rivalOpen, [])
	return [["Town and bounties", (((("Once " + J.s((L_GamePhasesTown.OPEN_AT.get("town") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "town")))) + " gates are cleared: buildings, the Flesh Pit, the Reserve (a row of ") + J.s(L_GamePlayer.RESERVE_BASE)) + " places for spare minions) and a board of up to three contracts."), L_GamePhasesTown.townOpen()], ["Salvage and enchanting", "At level 6 or once you have bone dust: break spare gear into dust and add bonus lines.", L_GamePhasesTown.workOpen()], ["Faith", (((("Once " + J.s((L_GamePhasesTown.OPEN_AT.get("faith") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "faith")))) + " gates are cleared, from level ") + J.s(L_GamePantheon.FAITH_LV)) + ", the Pantheon (the Necropolis) takes an oath to one of five Old Gods or to none: devotion grows with deeds, every rank gives a boon, and each god asks a vow."), L_GamePhasesTown.faithOpen()], ["The Hell Tower", (((("Once " + J.s((L_GamePhasesTown.OPEN_AT.get("tower") if L_GamePhasesTown.OPEN_AT is Dictionary else J.g(L_GamePhasesTown.OPEN_AT, "tower")))) + " gates are cleared, from level ") + J.s((L_GameData.TW.get("unlock") if L_GameData.TW is Dictionary else J.g(L_GameData.TW, "unlock")))) + ": one fight per floor and a unique on every tenth floor."), L_GamePhasesTown.towerOpen()], ["Harder gates", "A cleared gate offers Hard, then Brutal and Nightmare: stronger foes, bigger rewards.", J.mc_some(L_GameData.DUNGEONS, _f1)], ["Cursed gates", "Each day one cleared gate is cursed: harder, and pays more.", J.mc_some(L_GameData.DUNGEONS, _f2)], ["Sieges", (((((("Once your buildings have " + J.s(L_GamePhasesTown.SIEGE_BUILT)) + " levels, the living march on the necropolis every ") + J.s((L_GamePhasesTown.SIEGE_GAP[0] if L_GamePhasesTown.SIEGE_GAP is Array and L_GamePhasesTown.SIEGE_GAP.size() > 0 else J.gi(L_GamePhasesTown.SIEGE_GAP, 0.0)))) + " to ") + J.s((L_GamePhasesTown.SIEGE_GAP[1] if L_GamePhasesTown.SIEGE_GAP is Array and L_GamePhasesTown.SIEGE_GAP.size() > 1 else J.gi(L_GamePhasesTown.SIEGE_GAP, 1.0)))) + " days, at the end of a day you are warned about."), J.fcall(L_GamePhasesTown.siegeOpen, [])], ["Raids", "A raised elite or boss may rise as a Commander. From the War table on the Gates page it leads a squad against a cleared gate for gold, gear and XP.", (J.mc_some(L_GameSkillsMarket.raidPool(), J.fv(L_GameSkillsMarket.isCommander)) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)], ["The Rift", (("Once the Throne of Ash has fallen, from level " + J.s(L_GameSkillsMarket.RIFT_LV)) + ": a dive through the dead of every gate, one depth deeper each time you clear your deepest."), L_GameSkillsMarket.riftOpen()], ["Ultimates", (((("At level " + J.s(L_GamePhasesTown.ULT_LV)) + " choose an ultimate on the Skills page. Gather ") + J.s(L_GamePhasesTown.SOUL_MAX)) + " Souls in a run and press R."), J.ge(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"), L_GamePhasesTown.ULT_LV)], ["The Rival", (("After " + J.s(L_GameRivalTrials.RIVAL_AT)) + " different gate clears a rival necromancer steals bodies now and then and, about every two weeks, waits in one of your cleared gates."), ((not not (J.t((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival"))) and J.t(J.g((L_GameData.S.get("rival") if L_GameData.S is Dictionary else J.g(L_GameData.S, "rival")), "met")))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)], ["Trials", "Once the Throne of Ash has fallen: one fixed four-room challenge each week, scored by turns, on the Gates page.", L_GameRivalTrials.trialOpen()]]

static func stepsDone():
	var _f1 = func(x = null):
		var _xs2 = J.exc_save()
		return J.mcall(x, J.key(1.0), [])
	return J.length_(J.mc_filter(FIRST_STEPS, _f1))

static func saveTabHTML():
	var ok = L_GamePlayer.storageOk()
	var _f1 = func(t = null):
		return (J.mc_toLocaleString(J.new_obj("Date", [t]), [], {"month": "short", "day": "numeric", "hour": "2-digit", "minute": "2-digit"}) if (t is Array or t is Dictionary or (t and t == t)) else "never")
	var when_ = _f1
	var tipsOff = (not not (J.t((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips"))) and J.t(J.g((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), "off"))))
	var _f2 = func(t_1 = null):
		return (J.gi((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")), (t_1.get("id") if t_1 is Dictionary else J.g(t_1, "id"))) if J.t((L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips"))) else (L_GameData.S.get("tips") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tips")))
	var seenTips = J.length_(J.mc_filter(L_GameSkillsMarket.TIPS, _f2))
	var _f3 = func(k = null):
		return (((((((((("<button class=\"btn small" + (" primary" if J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), k) else "")) + "\" data-a=\"view\" data-k=\"lang|") + J.s(k)) + "\" aria-pressed=\"") + J.s(J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), k))) + "\" lang=\"") + J.s(k)) + "\">") + J.s(J.gi(L_Scenes.LANGS, k))) + "</button>")
	var _f4 = func(_p0 = null):
		var t_2 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var i = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return (((((((("<button class=\"btn small" + (" primary" if J.eq((L_Scenes.VIEW.get("size") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "size")), i) else "")) + "\" data-a=\"view\" data-k=\"size|") + J.s(i)) + "\" aria-pressed=\"") + J.s(J.eq((L_Scenes.VIEW.get("size") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "size")), i))) + "\">") + J.s(t_2)) + "</button>")
	var _f5 = func(_p0 = null):
		var k_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var t_3 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		return (((((((("<button class=\"btn small" + (" primary" if J.eq(L_GameBoard.dawnMode(), k_1) else "")) + "\" data-a=\"view\" data-k=\"dawn|") + J.s(k_1)) + "\" aria-pressed=\"") + J.s(J.eq(L_GameBoard.dawnMode(), k_1))) + "\">") + J.s(t_3)) + "</button>")
	var _f6 = func(k_2 = null):
		return (((((((("<button class=\"btn small" + (" primary" if J.eq((L_Scenes.VIEW.get("fx") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fx")), k_2) else "")) + "\" data-a=\"view\" data-k=\"fx|") + J.s(k_2)) + "\" aria-pressed=\"") + J.s(J.eq((L_Scenes.VIEW.get("fx") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fx")), k_2))) + "\">") + J.s(J.gi(L_Scenes.FX_MODES, k_2))) + "</button>")
	var h = ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((("<section class=\"win\" aria-labelledby=\"h-sv\"><h2 class=\"win-h\" id=\"h-sv\">Settings</h2>" + "<p class=\"group-h\">Help</p><div class=\"items\"><div class=\"tt-row\"><div><h4>How to play</h4><div class=\"u-sub\">First steps, ticked off as you play.</div></div>") + "<button class=\"btn small primary\" data-a=\"tab\" data-k=\"help\">Open</button></div>") + "<div class=\"tt-row") + ("" if (tipsOff is Array or tipsOff is Dictionary or (tipsOff and tipsOff == tipsOff)) else " on")) + "\"><div><h4>Tips</h4><div class=\"u-sub\">") + ("Tips are hidden." if (tipsOff is Array or tipsOff is Dictionary or (tipsOff and tipsOff == tipsOff)) else (((J.s(seenTips) + " of ") + J.s((float(L_GameSkillsMarket.TIPS.size()) if L_GameSkillsMarket.TIPS is Array else J.length_(L_GameSkillsMarket.TIPS)))) + " seen."))) + "</div></div>") + "<div class=\"btns\" style=\"margin:0\">") + ("<button class=\"btn small primary\" data-a=\"tipson\">Show tips</button>" if (tipsOff is Array or tipsOff is Dictionary or (tipsOff and tipsOff == tipsOff)) else "")) + ("<button class=\"btn small\" data-a=\"tipsreset\">Show all again</button>" if (seenTips is Array or seenTips is Dictionary or (seenTips and seenTips == seenTips)) else ("" if (tipsOff is Array or tipsOff is Dictionary or (tipsOff and tipsOff == tipsOff)) else "<button class=\"btn small\" disabled>No tips seen yet</button>"))) + "</div></div></div>") + "<p class=\"group-h\">Sound</p><div class=\"tt-row") + (" on" if J.t((L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on"))) else "")) + "\"><div><h4>Sound effects</h4><div class=\"u-sub\">Remembered in this browser.</div></div>") + "<button class=\"btn small") + ("" if J.t((L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on"))) else " primary")) + "\" data-a=\"sound\" aria-pressed=\"") + J.s((L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on")))) + "\">") + ("Turn off" if J.t((L_Scenes.SFX.get("on") if L_Scenes.SFX is Dictionary else J.g(L_Scenes.SFX, "on"))) else "Turn on")) + "</button></div>") + "<div class=\"tt-row") + (" on" if J.t((L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on"))) else "")) + "\"><div><h4>Music</h4><div class=\"u-sub\">A theme for each gate, the Tower, the Rift, the town as its fear changes, and every boss. Its own volume; sound effects keep theirs.</div></div>") + "<div class=\"btns\" style=\"margin:0\"><button class=\"btn small\" data-a=\"mvol\" data-k=\"-1\"") + (" disabled" if J.le((L_Scenes.MUSIC.get("vol") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "vol")), 0.0) else "")) + " aria-label=\"Music quieter\">&minus;</button><span class=\"num mvol\" aria-label=\"Music volume\">") + J.s(J.m_round((J.n((L_Scenes.MUSIC.get("vol") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "vol"))) * 100.0)))) + "%</span><button class=\"btn small\" data-a=\"mvol\" data-k=\"1\"") + (" disabled" if J.ge((L_Scenes.MUSIC.get("vol") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "vol")), 1.0) else "")) + " aria-label=\"Music louder\">+</button>") + "<button class=\"btn small") + ("" if J.t((L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on"))) else " primary")) + "\" data-a=\"music\" aria-pressed=\"") + J.s((L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on")))) + "\">") + ("Turn off" if J.t((L_Scenes.MUSIC.get("on") if L_Scenes.MUSIC is Dictionary else J.g(L_Scenes.MUSIC, "on"))) else "Turn on")) + "</button></div></div>") + "<p class=\"group-h\">Language</p><div class=\"tt-row\"><div><h4>Language</h4><div class=\"u-sub\">Names of places, foes and items stay in English.</div></div><div class=\"btns\" style=\"margin:0\">") + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_Scenes.LANGS]), _f3), "")) + "</div></div>") + "<p class=\"group-h\">Display</p><div class=\"items\"><div class=\"tt-row\"><div><h4>Text size</h4><div class=\"u-sub\">90% is the compact view: it fits more on a phone, with tighter spacing and tabs on one swipeable line") + (" (recommended on this screen)" if (J.le(J.g(J.builtin("window"), "innerWidth"), 540.0) and (not J.eq((L_Scenes.VIEW.get("size") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "size")), (-1.0)))) else "")) + ". 110% to 130% make the whole page bigger.</div></div><div class=\"btns\" style=\"margin:0\">") + J.mc_join(J.mc_map([["90%", (-1.0)], ["100%", 0.0], ["110%", 1.0], ["120%", 2.0], ["130%", 3.0]], _f4), "")) + "</div></div>") + "<div class=\"tt-row") + (" on" if J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm"))) else "")) + "\"><div><h4>Reduce motion</h4><div class=\"u-sub\">Stops embers, flames, pulses and shake.</div></div><button class=\"btn small") + ("" if J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm"))) else " primary")) + "\" data-a=\"view\" data-k=\"calm\" aria-pressed=\"") + J.s((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm")))) + "\">") + ("Turn off" if J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm"))) else "Turn on")) + "</button></div>") + "<div class=\"tt-row") + ("" if J.t((L_Scenes.VIEW.get("notitle") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "notitle"))) else " on")) + "\"><div><h4>Title screen</h4><div class=\"u-sub\">The drowned chapel when the page opens.</div></div><button class=\"btn small") + (" primary" if J.t((L_Scenes.VIEW.get("notitle") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "notitle"))) else "")) + "\" data-a=\"view\" data-k=\"notitle\" aria-pressed=\"") + J.s((not J.t((L_Scenes.VIEW.get("notitle") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "notitle")))))) + "\">") + ("Turn on" if J.t((L_Scenes.VIEW.get("notitle") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "notitle"))) else "Turn off")) + "</button></div>") + "<div class=\"tt-row\"><div><h4>Dawn page</h4><div class=\"u-sub\">Each dawn's reports on one page, from day ") + J.s(L_GameBoard.DAWN_FROM)) + ". Button only keeps it a press away on the day bar; off shows the old notices.</div></div><div class=\"btns\" style=\"margin:0\">") + J.mc_join(J.mc_map([["open", "Open each dawn"], ["btn", "Button only"], ["off", "Off"]], _f5), "")) + "</div></div>") + "<div class=\"tt-row") + ("" if J.t((L_Scenes.VIEW.get("nobg") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "nobg"))) else " on")) + "\"><div><h4>Backgrounds</h4><div class=\"u-sub\">Painted scenes and boss arenas.</div></div><button class=\"btn small") + (" primary" if J.t((L_Scenes.VIEW.get("nobg") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "nobg"))) else "")) + "\" data-a=\"view\" data-k=\"nobg\" aria-pressed=\"") + J.s((not J.t((L_Scenes.VIEW.get("nobg") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "nobg")))))) + "\">") + ("Turn on" if J.t((L_Scenes.VIEW.get("nobg") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "nobg"))) else "Turn off")) + "</button></div>") + "<div class=\"tt-row\"><div><h4>Effects</h4><div class=\"u-sub\">Light uses simpler icon shading and still backgrounds, for phones. Full also draws battle effects. Auto picks Light shading on small or slow devices and keeps battle effects unless the device is slow") + (((" (now: " + ("Light" if J.t(L_Scenes.fxLight()) else "Full")) + ")") if J.eq((L_Scenes.VIEW.get("fx") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fx")), "auto") else "")) + ".</div></div><div class=\"btns\" style=\"margin:0\">") + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_Scenes.FX_MODES]), _f6), "")) + "</div></div>") + "<div class=\"tt-row") + (" on" if J.t((L_Scenes.VIEW.get("hc") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "hc"))) else "")) + "\"><div><h4>High contrast</h4><div class=\"u-sub\">Brighter text and bolder bars.</div></div><button class=\"btn small") + ("" if J.t((L_Scenes.VIEW.get("hc") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "hc"))) else " primary")) + "\" data-a=\"view\" data-k=\"hc\" aria-pressed=\"") + J.s((L_Scenes.VIEW.get("hc") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "hc")))) + "\">") + ("Turn off" if J.t((L_Scenes.VIEW.get("hc") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "hc"))) else "Turn on")) + "</button></div></div>") + "<p class=\"group-h\">Save &amp; load</p><p class=\"lede\">The game saves itself after every action (in a gate or the Tower, as if you had walked out). Slots are for keeping a safe copy before something risky, like a Tower warden. A save code lets you carry your progress to another browser or device.</p>")
	if not (ok is Array or ok is Dictionary or (ok and ok == ok)):
		h = (J.s(h) + "<div class=\"note bad\"><i>Storage</i><span>This browser is not letting the page store anything, so autosave and slots will not persist. Use a save code below to keep your progress.</span></div>")
		pass
	if J.t((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg"))):
		h = (J.s(h) + (((("<div class=\"note " + J.s((J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c") if J.t(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "c")) else ""))) + "\"><i>Save</i><span>") + J.s(J.g((L_UiIcons.ui.get("msg") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "msg")), "m"))) + "</span></div>"))
		pass
	h = (J.s(h) + ((((("<div class=\"u-sub\">Autosave: " + (("on &middot; last saved " + J.s(J.fcall(when_, [(L_GameData.S.get("savedAt") if L_GameData.S is Dictionary else J.g(L_GameData.S, "savedAt"))]))) if (ok is Array or ok is Dictionary or (ok and ok == ok)) else "off")) + "</div>") + ((("<div class=\"u-sub mode-line\">This game: " + J.s(L_GameModes.modeLabel(L_GameData.S))) + "</div>") if J.t(L_GameModes.modeLabel(L_GameData.S)) else "")) + ("<p class=\"q-note bad\">Ironman: this game cannot be saved to a slot.</p>" if J.t(L_GameModes.ironOn()) else "")) + "<p class=\"group-h\">Slots</p><div class=\"items\">"))
	var i_1 = 1.0
	var _first7 = true
	while true:
		if not _first7:
			i_1 = J.n(i_1) + 1.0
			pass
		_first7 = false
		if not (J.le(i_1, L_GamePlayer.SLOTS_N)):
			break
		var g = L_GamePlayer.slotRead(i_1)
		var d = ((g.get("data") if g is Dictionary else J.g(g, "data")) if (g is Array or g is Dictionary or (g and g == g)) else g)
		var info = (((((((((((("Level " + J.s(J.g((d.get("player") if d is Dictionary else J.g(d, "player")), "lvl"))) + " &middot; Day ") + J.s((d.get("day") if d is Dictionary else J.g(d, "day")))) + " &middot; Tower ") + J.s(((J.g((d.get("tower") if d is Dictionary else J.g(d, "tower")), "best") if J.t((d.get("tower") if d is Dictionary else J.g(d, "tower"))) else (d.get("tower") if d is Dictionary else J.g(d, "tower"))) if J.t((J.g((d.get("tower") if d is Dictionary else J.g(d, "tower")), "best") if J.t((d.get("tower") if d is Dictionary else J.g(d, "tower"))) else (d.get("tower") if d is Dictionary else J.g(d, "tower")))) else 0.0))) + "/100 &middot; ") + J.s(J.length_(J.call_static("Object", "keys", [((J.g((d.get("ti") if d is Dictionary else J.g(d, "ti")), "got") if J.t((d.get("ti") if d is Dictionary else J.g(d, "ti"))) else (d.get("ti") if d is Dictionary else J.g(d, "ti"))) if J.t((J.g((d.get("ti") if d is Dictionary else J.g(d, "ti")), "got") if J.t((d.get("ti") if d is Dictionary else J.g(d, "ti"))) else (d.get("ti") if d is Dictionary else J.g(d, "ti")))) else {})])))) + " titles") + ((" &middot; " + J.s(L_GameModes.modeLabel(d))) if J.t(L_GameModes.modeLabel(d)) else "")) + " &middot; saved ") + J.s(J.fcall(when_, [(g.get("t") if g is Dictionary else J.g(g, "t"))]))) if (d is Array or d is Dictionary or (d and d == d)) else "Empty")
		h = (J.s(h) + ((((((((((((((("<div class=\"tt-row" + (" on" if (d is Array or d is Dictionary or (d and d == d)) else "")) + "\"><div><h4>Slot ") + J.s(i_1)) + "</h4><div class=\"u-sub\">") + J.s(info)) + "</div></div><div class=\"btns\" style=\"margin:0\">") + "<button class=\"btn small primary\" data-a=\"slotsave\" data-k=\"") + J.s(i_1)) + "\"") + (" disabled title=\"Ironman games cannot be saved to a slot\"" if J.t(L_GameModes.ironOn()) else "")) + ">") + (("Confirm overwrite" if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("ss" + J.s(i_1))) else "Save over") if (d is Array or d is Dictionary or (d and d == d)) else "Save here")) + "</button>") + ((((((((("<button class=\"btn small\" data-a=\"slotload\" data-k=\"" + J.s(i_1)) + "\">") + ("Confirm load" if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("sl" + J.s(i_1))) else "Load")) + "</button><button class=\"btn small warn\" data-a=\"slotdel\" data-k=\"") + J.s(i_1)) + "\">") + ("Confirm" if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("sd" + J.s(i_1))) else "Delete")) + "</button>") if (d is Array or d is Dictionary or (d and d == d)) else "")) + "</div></div>"))
		pass
	h = (J.s(h) + (("</div><p class=\"group-h\">Earlier autosaves</p><p class=\"q-note\">The game keeps your save from the start of each of the last " + J.s(L_GamePlayer.BAK_N)) + " days. Restore one if something went wrong.</p><div class=\"items\">"))
	var anyBak = false
	var i_2 = 1.0
	var _first8 = true
	while true:
		if not _first8:
			i_2 = J.n(i_2) + 1.0
			pass
		_first8 = false
		if not (J.le(i_2, L_GamePlayer.BAK_N)):
			break
		var g_1 = L_GamePlayer.bakRead(i_2)
		var d_1 = ((g_1.get("data") if g_1 is Dictionary else J.g(g_1, "data")) if (g_1 is Array or g_1 is Dictionary or (g_1 and g_1 == g_1)) else g_1)
		if not (d_1 is Array or d_1 is Dictionary or (d_1 and d_1 == d_1)):
			continue
			pass
		anyBak = true
		h = (J.s(h) + ((((((((((((((("<div class=\"tt-row\"><div><h4>Start of day " + J.s((d_1.get("day") if d_1 is Dictionary else J.g(d_1, "day")))) + "</h4><div class=\"u-sub\">Level ") + J.s(J.g((d_1.get("player") if d_1 is Dictionary else J.g(d_1, "player")), "lvl"))) + " &middot; ") + J.mc_toLocaleString((J.g(d_1, "gold") if J.t(J.g(d_1, "gold")) else 0.0))) + " gold &middot; ") + J.s(J.length_(((d_1.get("army") if d_1 is Dictionary else J.g(d_1, "army")) if J.t((d_1.get("army") if d_1 is Dictionary else J.g(d_1, "army"))) else [])))) + " minions &middot; saved ") + J.s(J.fcall(when_, [(g_1.get("t") if g_1 is Dictionary else J.g(g_1, "t"))]))) + "</div></div>") + "<button class=\"btn small\" data-a=\"bakload\" data-k=\"") + J.s(i_2)) + "\">") + ("Confirm: replaces your current game" if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), ("bl" + J.s(i_2))) else "Restore")) + "</button></div>"))
		pass
	if not (anyBak is Array or anyBak is Dictionary or (anyBak and anyBak == anyBak)):
		h = (J.s(h) + "<p class=\"lede\">None yet. One is kept at the start of every day.</p>")
		pass
	h = (J.s(h) + (("</div><p class=\"group-h\">Save file</p><p class=\"q-note\">Download your game as a small file to keep as a backup or move to another browser, then load it back here.</p>" + "<div class=\"btns\"><button class=\"btn small primary\" data-a=\"dlsave\">Download save file</button><label class=\"btn small filebtn\">Load a save file<input type=\"file\" id=\"loadfile\" accept=\".txt,.json,text/plain,application/json\"></label></div>") + ((("<div class=\"btns\"><button class=\"btn small warn\" data-a=\"loadfile\">" + ((("Press again: " + J.s(J.g((L_UiIcons.ui.get("file") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "file")), "name"))) + " replaces your current game") if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "lf") else ("Load " + J.s(J.g((L_UiIcons.ui.get("file") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "file")), "name"))))) + "</button><button class=\"linkbtn\" data-a=\"dropfile\">Cancel</button></div>") if J.t((L_UiIcons.ui.get("file") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "file"))) else "")))
	h = (J.s(h) + (((("<p class=\"u-sub save-size\">Save size: " + J.mc_toLocaleString(J.m_max_v([1.0, J.m_round(J.div(J.n(((L_GamePlayer.TAB.get("size") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "size")) if J.t((L_GamePlayer.TAB.get("size") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "size"))) else 0.0)), 1024.0))]))) + " KB") + (" &middot; <b class=\"bad\">large: download a save file</b>" if J.gt((L_GamePlayer.TAB.get("size") if L_GamePlayer.TAB is Dictionary else J.g(L_GamePlayer.TAB, "size")), L_GamePlayer.SAVE_WARN) else "")) + "</p>"))
	h = (J.s(h) + ((((((((((((("<p class=\"group-h\">Save code</p><p class=\"q-note\">Copy this text somewhere safe. Pasting it back restores this exact character.</p>" + ((("<textarea id=\"exp\" class=\"codebox\" readonly rows=\"4\">" + J.s((L_UiIcons.ui.get("exp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "exp")))) + "</textarea><div class=\"btns\"><button class=\"btn small primary\" data-a=\"copycode\">Copy code</button></div>") if J.t((L_UiIcons.ui.get("exp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "exp"))) else "<div class=\"btns\"><button class=\"btn small primary\" data-a=\"mkcode\">Create save code</button></div>")) + "<p class=\"group-h\">Restore from a code</p><textarea id=\"imp\" class=\"codebox\" rows=\"3\" placeholder=\"Paste a save code here\">") + J.s(((L_UiIcons.ui.get("imp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "imp")) if J.t((L_UiIcons.ui.get("imp") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "imp"))) else ""))) + "</textarea>") + "<div class=\"btns\"><button class=\"btn small\" data-a=\"loadcode\">") + ("Confirm: replaces your current game" if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "lc") else "Load code")) + "</button></div>") + J.s(ngpHTML())) + "<p class=\"group-h\">New game</p><div class=\"danger-zone\"><p class=\"q-note\" style=\"margin-top:0\">Erases this character, its army, gear, skills and titles, and starts again on day 1. Save slots are kept, so save to a slot first if you might want this character back.</p>") + J.s((ngModesHTML() if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "new") else ""))) + "<div class=\"btns\"><button class=\"btn small warn\" data-a=\"newgame\">") + (("Press again to erase everything and start: " + J.s(J.g(J.gi(L_GameModes.NG_MODES, J.g(ngPick(), "mode")), "name"))) if J.eq((L_UiIcons.ui.get("confirm") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "confirm")), "new") else "New game")) + "</button></div></div></section>"))
	return h

static func escH(t = null):
	var _f1 = func(c = null):
		return J.gi({"&": "&amp;", "<": "&lt;", ">": "&gt;", "\"": "&quot;"}, c)
	return J.mc_replace(J.s(("" if (t == null) else t)), J.re("[&<>\"]", "g"), _f1)

static func partsTxt(B = null):
	var _f1 = func(P_ = null):
		var _f2 = func(r = null):
			return ((J.s(J.gi(P_, r)) + " ") + J.s(r))
		return J.mc_map(J.call_static("Object", "keys", [P_]), _f2)
	return ((J.s((B.get("hearts") if B is Dictionary else J.g(B, "hearts"))) + " spare boss hearts") if J.t((B.get("hearts") if B is Dictionary else J.g(B, "hearts"))) else ((J.mc_join(J.fcall(_f1, [L_GamePantheon.granary(B)]), " + ") + " parts") + (((" from a gate of rank " + J.s(J.gi(L_GameData.RANKS, (B.get("g") if B is Dictionary else J.g(B, "g"))))) + " or deeper") if J.t((B.get("g") if B is Dictionary else J.g(B, "g"))) else "")))

static func ngPick():
	var n = ((L_UiIcons.ui.get("ng") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ng")) if (J.t((L_UiIcons.ui.get("ng") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ng"))) and J.t(J.gi(L_GameModes.NG_MODES, J.g((L_UiIcons.ui.get("ng") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ng")), "mode")))) else {"mode": "normal"})
	var _t1 = ((n.get("c") if n is Dictionary else J.g(n, "c")) if J.t((n.get("c") if n is Dictionary else J.g(n, "c"))) else J.g((J.gi(L_GameModes.CUSTOM_PRESETS, (n.get("mode") if n is Dictionary else J.g(n, "mode"))) if J.t(J.gi(L_GameModes.CUSTOM_PRESETS, (n.get("mode") if n is Dictionary else J.g(n, "mode")))) else {}), "c"))
	return {"mode": (n.get("mode") if n is Dictionary else J.g(n, "mode")), "c": L_GameModes.custClamp((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else {}))}

static func ngModesHTML():
	var n = ngPick()
	var _f1 = func(k = null):
		return (((((((("<button class=\"btn small" + (" primary" if J.eq((n.get("mode") if n is Dictionary else J.g(n, "mode")), k) else "")) + "\" data-a=\"ngmode\" data-k=\"") + J.s(k)) + "\" aria-pressed=\"") + J.s(J.eq((n.get("mode") if n is Dictionary else J.g(n, "mode")), k))) + "\">") + J.s(J.g(J.gi(L_GameModes.NG_MODES, k), "name"))) + "</button>")
	var _f2 = func(k_1 = null):
		var K = J.gi(L_GameModes.CUSTOM_KEYS, k_1)
		var v = J.gi((n.get("c") if n is Dictionary else J.g(n, "c")), k_1)
		return (((((((((((("<div class=\"tt-row\"><div><h4>" + J.s((K[3] if K is Array and K.size() > 3 else J.gi(K, 3.0)))) + "</h4><div class=\"u-sub num\">") + ("Off" if ((k_1 is String and k_1 == "siege") and not (v is Array or v is Dictionary or (v and v == v))) else (J.s(v) + "%"))) + "</div></div><div class=\"btns\" style=\"margin:0\"><button class=\"btn small\" data-a=\"ngstep\" data-k=\"") + J.s(k_1)) + "|-1\"") + (" disabled" if J.le(v, (K[0] if K is Array and K.size() > 0 else J.gi(K, 0.0))) else "")) + " aria-label=\"Less\">&minus;</button><button class=\"btn small\" data-a=\"ngstep\" data-k=\"") + J.s(k_1)) + "|1\"") + (" disabled" if J.ge(v, (K[1] if K is Array and K.size() > 1 else J.gi(K, 1.0))) else "")) + " aria-label=\"More\">+</button></div></div>")
	return (((((("<p class=\"group-h\">Mode</p><div class=\"chips ng-modes\">" + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GameModes.NG_MODES]), _f1), "")) + "</div><p class=\"u-sub\">") + J.s(J.g(J.gi(L_GameModes.NG_MODES, (n.get("mode") if n is Dictionary else J.g(n, "mode"))), "desc"))) + "</p>") + (((("<div class=\"items ng-custom\">" + J.mc_join(J.mc_map(L_GameModes.CUSTOM_IDS, _f2), "")) + "</div>") + ("<p class=\"q-note bad\">Custom: this game will earn no titles.</p>" if J.t(L_GameModes.custEasy((n.get("c") if n is Dictionary else J.g(n, "c")))) else "")) if (J.eq((n.get("mode") if n is Dictionary else J.g(n, "mode")), "custom") or J.t(J.gi(L_GameModes.CUSTOM_PRESETS, (n.get("mode") if n is Dictionary else J.g(n, "mode"))))) else "")) + J.s((ngCodeHTML() if J.eq((n.get("mode") if n is Dictionary else J.g(n, "mode")), "code") else "")))

static func ngCodeHTML():
	var d = L_GamePlaylog.chDecode((L_UiIcons.ui.get("ngcode") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngcode")))
	return ((((("<div class=\"ng-code\"><input id=\"ngcode\" class=\"codebox\" maxlength=\"20\" autocomplete=\"off\" spellcheck=\"false\" placeholder=\"Type or paste a code, such as 1A2B3C-4D5E\" aria-label=\"Challenge code\" value=\"" + J.s(L_GamePhasesTown.cleanText(((L_UiIcons.ui.get("ngcode") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngcode")) if J.t((L_UiIcons.ui.get("ngcode") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngcode"))) else "")))) + "\">") + "<div class=\"btns\"><button class=\"btn small\" data-a=\"ngcode\" data-k=\"normal\">New random code</button><button class=\"btn small\" data-a=\"ngcode\" data-k=\"iron\">New random Ironman code</button></div>") + (((("<p class=\"u-sub ok\">Rules: " + J.s(chRulesText(d))) + ".</p>") if (d is Array or d is Dictionary or (d and d == d)) else "<p class=\"u-sub bad\">Not a valid code yet.</p>") if J.t((L_UiIcons.ui.get("ngcode") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "ngcode"))) else "")) + "</div>")

static func chRulesText(d = null):
	var t = [("Ironman" if J.t((d.get("iron") if d is Dictionary else J.g(d, "iron"))) else "Normal")]
	if not J.t(L_GameModes.custNorm((d.get("c") if d is Dictionary else J.g(d, "c")))):
		var _f1 = func(k = null):
			return (not J.eq(J.gi((d.get("c") if d is Dictionary else J.g(d, "c")), k), 100.0))
		var _f2 = func(k_1 = null):
			return ((J.s(J.gi(J.gi(L_GameModes.CUSTOM_KEYS, k_1), 3.0)) + " ") + ("off" if ((k_1 is String and k_1 == "siege") and not J.t(J.gi((d.get("c") if d is Dictionary else J.g(d, "c")), k_1))) else (J.s(J.gi((d.get("c") if d is Dictionary else J.g(d, "c")), k_1)) + "%")))
		J.mc_push(t, (J.mc_join(J.mc_map(J.mc_filter(L_GameModes.CUSTOM_IDS, _f1), _f2), ", ") + (" (Custom: no titles)" if J.t(L_GameModes.custEasy((d.get("c") if d is Dictionary else J.g(d, "c")))) else "")))
		pass
	return J.mc_join(t, ", ")

static func sealsHTML():
	var F = J.mc_filter(L_GameCollection.FAM_IDS, J.fv(L_GameCollection.famDone))
	var _f1 = func(f = null):
		return (((((("<span class=\"seal fam-" + J.s(f)) + "\" title=\"") + J.s(J.g(J.gi(L_GameCollection.FAMS, f), "name"))) + " family complete\">") + J.mc_charAt(J.g(J.gi(L_GameCollection.FAMS, f), "name"), 0.0)) + "</span>")
	return ((("<div class=\"seals\" title=\"Title families complete\">" + J.mc_join(J.mc_map(F, _f1), "")) + "</div>") if J.t((float(F.size()) if F is Array else J.length_(F))) else "")

static func bannerSVG(id = null, w = null):
	var B = J.gi((L_GameCollection.COS.get("banner") if L_GameCollection.COS is Dictionary else J.g(L_GameCollection.COS, "banner")), id)
	if not (B is Array or B is Dictionary or (B and B == B)):
		return ""
	return ((((((((((((("<svg class=\"bn-svg\" viewBox=\"0 0 40 72\" width=\"" + J.s((w if (w is Array or w is Dictionary or (w and w == w)) else 28.0))) + "\" aria-hidden=\"true\"><path d=\"M2 3H38\" stroke=\"#2a221a\" stroke-width=\"3\"/><path d=\"M5 4H35V54L28 47L20 58L12 47L5 54Z\" fill=\"") + J.s((B.get("c") if B is Dictionary else J.g(B, "c")))) + "\"/><path d=\"M5 4H35V54L28 47L20 58L12 47L5 54Z\" fill=\"none\" stroke=\"") + J.s((B.get("t") if B is Dictionary else J.g(B, "t")))) + "\" stroke-width=\"1.4\" opacity=\".8\"/>") + "<circle cx=\"20\" cy=\"22\" r=\"7\" fill=\"") + J.s((B.get("t") if B is Dictionary else J.g(B, "t")))) + "\" opacity=\".85\"/><path d=\"M16.5 21.5h2.5v2.5h-2.5zM21 21.5h2.5v2.5H21z\" fill=\"") + J.s((B.get("c") if B is Dictionary else J.g(B, "c")))) + "\"/><path d=\"M17 29h6v4h-6z\" fill=\"") + J.s((B.get("t") if B is Dictionary else J.g(B, "t")))) + "\" opacity=\".85\"/></svg>")

static func armyBannerHTML():
	var b = L_GameCollection.cosOf("banner")
	return ((((("<div class=\"army-bn\" aria-hidden=\"true\" title=\"" + J.s(J.g(J.gi((L_GameCollection.COS.get("banner") if L_GameCollection.COS is Dictionary else J.g(L_GameCollection.COS, "banner")), b), "name"))) + " banner\">") + J.s(bannerSVG(b))) + "</div>") if (b is Array or b is Dictionary or (b and b == b)) else "")

static func cxPhylHTML():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var _f1 = func(k = null):
		return L_UiCodex.cxRow(J.g(J.gi(L_GamePhyl.VESSELS, k), "name"), J.g(J.gi(L_GamePhyl.VESSELS, k), "desc"), ("Your soul" if (J.t(L_GamePhyl.phylOn()) and J.eq(J.g((P_.get("phyl") if P_ is Dictionary else J.g(P_, "phyl")), "v"), k)) else ""))
	var _f2 = func(k_1 = null):
		var F = J.gi(L_GamePhyl.FORMS, k_1)
		return L_UiCodex.cxRow((J.s((F.get("name") if F is Dictionary else J.g(F, "name"))) + (" (yours)" if J.t(L_GamePhyl.formIs(k_1)) else "")), (((((((((((J.s((F.get("gain") if F is Dictionary else J.g(F, "gain"))) + ". Cost: ") + J.s((F.get("cost") if F is Dictionary else J.g(F, "cost")))) + ". Second stage, ") + J.s(J.gi((F.get("s2") if F is Dictionary else J.g(F, "s2")), 0.0))) + ": ") + J.s(J.gi((F.get("s2") if F is Dictionary else J.g(F, "s2")), 1.0))) + ". Apotheosis, ") + J.s(J.gi((F.get("apo") if F is Dictionary else J.g(F, "apo")), 0.0))) + ": ") + J.s(J.gi((F.get("apo") if F is Dictionary else J.g(F, "apo")), 1.0))) + "."), (F.get("need") if F is Dictionary else J.g(F, "need")))
	return ((((((((((((J.s(L_UiCodex.cxP((((("Corruption runs from 0 to 100 and shows what the Ledger has made of you. It is on the Status panel as an ink stain that spreads. You stand at " + J.s(L_GamePhyl.corrI())) + " (") + J.s(J.g(L_GamePhyl.corrBand(), "name"))) + ")."))) + "<p class=\"group-h\">What raises it</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("A boss raised", ("+" + J.s(L_GamePhyl.CORR_BOSS))), L_UiCodex.cxRow((("Corpse Explosion, Reap, an Execute order (each, at most +" + J.s(L_GamePhyl.CORR_DARK_DAY)) + " a day)"), ("+" + J.s(L_GamePhyl.CORR_DARK))), L_UiCodex.cxRow("A defiled altar, a broken shrine", ("+" + J.s(L_GamePhyl.CORR_ALTAR))), L_UiCodex.cxRow("An Eternal in your army", ("+" + J.s(L_GamePhyl.CORR_ETERNAL))), L_UiCodex.cxRow("A village raided", ("+" + J.s(L_GamePhyl.CORR_RAID))), L_UiCodex.cxRow("A day at Terror", ("+" + J.s(L_GamePhyl.CORR_TERROR)))]))) + "<p class=\"group-h\">What lowers it</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("A day without raising", ("-" + J.s(L_GamePhyl.CORR_CLEAN))), L_UiCodex.cxRow("A battlefield buried (per body)", ("-" + J.s(L_GamePhyl.CORR_BURY))), L_UiCodex.cxRow("The Memorial honoured", ("-" + J.s(L_GamePhyl.CORR_MEM))), L_UiCodex.cxRow((("Morrow or the Choir at rank " + J.s(L_GamePantheon.DEV_RANKS)) + " (each day)"), ("-" + J.s(L_GamePhyl.CORR_GOD)))]))) + "<p class=\"group-h\">The phylactery</p>") + J.s(L_UiCodex.cxP((((((((("At level " + J.s(L_GamePhyl.PHYL_LV)) + " and corruption ") + J.s(L_GamePhyl.PHYL_AT)) + " the Ledger offers to bind your soul into a vessel. Bound, Death's Door holds a killing blow at 1 HP once a day, and the vessel stays cracked until dawn. Corruption never falls under ") + J.s(L_GamePhyl.PHYL_FLOOR)) + " while you are bound. New Game+ keeps the soul bound. The Temple can shatter the vessel for ") + J.s(L_GamePhyl.PHYL_SHATTER)) + " gold, and corruption goes to 0.")))) + J.s(L_UiCodex.cxList(J.mc_map(L_GamePhyl.VESSEL_IDS, _f1)))) + "<p class=\"group-h\">Forms</p>") + J.s(L_UiCodex.cxP((((((("Bound, at corruption " + J.s(L_GamePhyl.FM_FORM_AT)) + ", you may take one form for the cycle; only a shattering or New Game+ clears it. Each needs its build. Its second stage opens at corruption ") + J.s(L_GamePhyl.FM_FORM_S2)) + " and its apotheosis, a once-a-run power, at ") + J.s(L_GamePhyl.FM_FORM_S3)) + ". Both stay open once reached.")))) + J.s(L_UiCodex.cxList(J.mc_map(L_GamePhyl.FORM_IDS, _f2)))) + "<p class=\"group-h\">The other edge</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("Marked", "Sieges bring one more foe each wave; every village loses 1 standing a day.", ("Corruption " + J.s(L_GamePhyl.CORR_SEEN))), L_UiCodex.cxRow("Hungering", "Some dawns the Ledger asks for a Reserve minion: +5% damage that day, or refuse and lose 5% max HP that day.", ("Corruption " + J.s(L_GamePhyl.CORR_HUNGER))), L_UiCodex.cxRow("Named", "The Grand Inquisitor knows you: siege captains come 15% harder, and the Hunger reads your own echo from the book.", ("Corruption " + J.s(L_GamePhyl.CORR_NAMED)))])))

static func bdDue(c = null):
	return ("no deadline" if J.eq((c.get("due") if c is Dictionary else J.g(c, "due")), INF) else ("tonight's siege" if J.t((c.get("night") if c is Dictionary else J.g(c, "night"))) else ("today" if J.le((c.get("due") if c is Dictionary else J.g(c, "due")), (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day"))) else ("by day " + J.s((c.get("due") if c is Dictionary else J.g(c, "due")))))))

static func boardCxHTML():
	var _f1 = func(k = null):
		return L_UiCodex.cxRow(J.g(J.gi(L_GameBoard.INQ, k), "name"), (((J.s(J.mcall(J.gi(L_GameBoard.INQ, k), "t", [{"b": "crypt"}])) + ". Pays ") + J.s(J.mcall(J.gi(L_GameBoard.INQ, k), "pay", []))) + "."), (("From tier " + J.s(J.g(J.gi(L_GameBoard.INQ, k), "tier"))) if J.t(J.g(J.gi(L_GameBoard.INQ, k), "tier")) else ""))
	return ((((((J.s(J.add(L_UiCodex.cxP("One Board in the side panel holds every contract. Each line names its source, what it asks, how far along it is, when it lapses and everything it pays. Contracts you can finish now sort first, with a gold edge."), L_UiCodex.cxList([L_UiCodex.cxRow("The Ledger", "Three orders at dawn (daily orders). Take one a day; they lapse at dawn. Only a Hunt pays a stat point. Plunder shows in red with the dread it costs."), L_UiCodex.cxRow("The town", (("Bounties: up to " + J.s(L_GamePhasesTown.BOUNTY_N)) + " banked, one new a dawn while there is room. They never expire.")), L_UiCodex.cxRow("The market", (("Three commissions a week, lapsing when the week ends. Each also calms the town (dread -" + J.s(L_GameDread.DREAD_COMM)) + ").")), L_UiCodex.cxRow("Each village", "One favor a week per village, lapsing when the week ends. Pays standing and the village's thanks."), L_UiCodex.cxRow("The Inquisition", "At a siege warning: one contract for that night, two from tier 3. Met when the siege is won; a lost siege loses them. The Purge posts none.")]))) + "<p class=\"group-h\">The Inquisition's contracts</p>") + J.s(L_UiCodex.cxList(J.mc_map(J.call_static("Object", "keys", [L_GameBoard.INQ]), _f1)))) + "<p class=\"group-h\">Bonuses and links</p>") + J.s(L_UiCodex.cxP((("Tribute and Old debt are no longer orders. On a day the Ledger would have drawn one, the first commission you fill (or the first bounty you claim) pays again: dread -" + J.s(L_GameDread.DREAD_TITHE)) + ", or half the bounty's gold. A link mark joins two contracts from different sources that one run in the same gate can serve.")))) + "<p class=\"group-h\">Apprentices</p>") + J.s(L_UiCodex.cxP((((("An ordained apprentice can work an open bounty as their task: each dawn they fight in their best gate, and a win moves it a quarter of the way. A bounty they worked pays " + J.s(J.m_round((J.n(L_GameBoard.APPR_BTY_PAY) * 100.0)))) + "%, and they gain ") + J.s(L_GameBoard.APPR_BTY_LOY)) + " loyalty."))))

static func dawnCxHTML():
	var _f1 = func(k = null):
		return L_UiCodex.cxRow(((J.s(J.gi(J.gi(WEEK_IC, k), 0.0)) + " ") + J.s(J.gi(J.gi(WEEK_IC, k), 1.0))), "")
	return (((J.s(L_UiCodex.cxP((("From day " + J.s(L_GameBoard.DAWN_FROM)) + " every report a dawn brings is gathered on one page instead of a stack of notices: what happened (one line per system, with the rest one press away), what is due today, and three watches you can plan. A plan is only a reminder on the day bar. Settings can make the page a button or turn it off."))) + "<p class=\"group-h\">The week strip</p>") + J.s(L_UiCodex.cxP("Seven days ahead, each with its season and what the game already knows: a siege once warned (a ~ for one you reckon after your first), the rival's challenge once warned, the black market, the Pit's tournament (from its fourth step), festivals, a new Trial week, the day contracts lapse, and a crypt raid only when the Bell Tower stands at level 2. What is hidden stays hidden."))) + J.s(L_UiCodex.cxList(J.mc_map(J.call_static("Object", "keys", [WEEK_IC]), _f1))))

static func psTemperBtns(it = null, i = null):
	if ((not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or (L_GamePhasesTown.temperTo(it, i) == null)):
		return ""
	var h = ""
	if J.gt(L_GamePurse.psShards(), 0.0):
		var w = L_GamePurse.psTemperWhy(it, "s")
		h = (J.s(h) + (((((((("<button class=\"btn small\" data-a=\"temper\" data-k=\"" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "|") + J.s(i)) + "|s\"") + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">Temper &middot; ") + J.s(L_GamePurse.psShardTemper(it))) + " Rift Shards</button>"))
		pass
	if ((L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON)) and J.gt(L_GamePurse.psOre(), 0.0)):
		var c = L_GamePurse.psOreGold(L_GamePhasesTown.temperCost(it))
		h = (J.s(h) + (((((((((("<button class=\"btn small\" data-a=\"temper\" data-k=\"" + J.s((it.get("u") if it is Dictionary else J.g(it, "u")))) + "|") + J.s(i)) + "|o\"") + (" disabled" if J.lt(J.g(L_GameData.S, "gold"), c) else "")) + ">Temper &middot; ") + J.s(gold(c))) + " + ") + J.s(L_GamePurse.psOreUse())) + " ore</button>"))
		pass
	return h

static func psLensBtns():
	if (not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) or J.lt(L_GamePurse.psShards(), 1.0)):
		return ""
	var n = J.m_min_v([L_GamePurse.psShards(), L_GamePurse.psLensLeft()])
	var w = L_GamePurse.psLensWhy(J.m_max_v([1.0, n]))
	return (((((((((((("<button class=\"btn small\" data-a=\"pslens\" data-k=\"" + J.s(n)) + "\"") + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + " title=\"") + J.s(L_GamePurse.PS_LENS_RP)) + " research points a shard, ") + J.s(L_GamePurse.PS_LENS_WK)) + " shards a week\">The lens: ") + J.s(n)) + " Rift Shards &rarr; ") + J.s((J.n(n) * J.n(L_GamePurse.PS_LENS_RP)))) + " points</button>")

static func psTrapBtn(i = null, k = null):
	if (not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) or J.lt(L_GamePurse.psTok(), 1.0)):
		return ""
	var w = L_GamePurse.psTrapWhy(i, k)
	if (w is String and w == "off"):
		return ""
	return (((((((((((("<button class=\"btn small\" data-a=\"pstrap\" data-k=\"" + J.s(i)) + ":") + J.s(k)) + "\"") + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">") + J.s(J.g(J.gi(L_GameCrypt.CR_TRAP, k), "name"))) + " &middot; ") + J.s(J.m_floor(J.div(J.n(J.g(J.gi(L_GameCrypt.CR_TRAP, k), "g")), 2.0)))) + " gold + ") + J.s(L_GamePurse.psTrapTok(J.gi(L_GameCrypt.CR_TRAP, k)))) + " tokens</button>")

static func psDoorBtn():
	var w = L_GamePurse.psDoorWhy()
	if ((w is Array or w is Dictionary or (w and w == w)) and not J.mc_test(_RE0, w)):
		return ""
	if (w is String and w == "Once a run."):
		return ""
	return (((("<button class=\"btn small\" data-a=\"psdoor\"" + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + " title=\"Once a run, at a gate's boss room\">A Soul at the door &middot; ") + J.s(L_GamePurse.PS_DOOR)) + " Soul Essence</button>")

static func psRestHTML():
	if (((((not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) or not (L_GameSpirit.SPIRIT_ON is Array or L_GameSpirit.SPIRIT_ON is Dictionary or (L_GameSpirit.SPIRIT_ON and L_GameSpirit.SPIRIT_ON == L_GameSpirit.SPIRIT_ON))) or not (L_GamePhyl.PHYL_ON is Array or L_GamePhyl.PHYL_ON is Dictionary or (L_GamePhyl.PHYL_ON and L_GamePhyl.PHYL_ON == L_GamePhyl.PHYL_ON))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) or not J.t(L_GamePurse.psSpiritN())) or not J.gt(L_GamePhyl.corr(), 0.0)):
		return ""
	var _f1 = func(k = null):
		return J.gt(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k), 0.0)
	var _f2 = func(a = null, b = null):
		return (J.n(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), b)) - J.n(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), a)))
	var ks = J.mc_slice(J.mc_sort(J.mc_filter(J.call_static("Object", "keys", [((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")) if J.t((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits"))) else {})]), _f1), _f2), 0.0, 4.0)
	var _f3 = func(k_1 = null):
		var w = L_GamePurse.psRestWhy(k_1)
		return (((((((("<button class=\"btn small\" data-a=\"psrest\" data-k=\"" + J.s(k_1)) + "\"") + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">") + J.s(J.g(L_GameSpirit.spiritParse(k_1), "n"))) + " &middot; ") + J.s(J.gi((L_GameData.S.get("spirits") if L_GameData.S is Dictionary else J.g(L_GameData.S, "spirits")), k_1))) + "</button>")
	return (((((("<p class=\"q-note\">Lay a spirit to rest: corruption -1, " + J.s(L_GamePurse.PS_REST)) + " a day (") + J.s(L_GamePurse.psRestLeft())) + " left today).</p><div class=\"btns\">") + J.mc_join(J.mc_map(ks, _f3), "")) + "</div>")

static func psRubBtn(e = null, i = null):
	var k = L_GamePurse.psRubKey(e)
	if (not (k is Array or k is Dictionary or (k and k == k)) or J.ge(J.bor((e.get("hs") if e is Dictionary else J.g(e, "hs")), 0.0), L_GamePhasesTown.HEAD_TOP)):
		return ""
	var c = L_GamePurse.psRubCost(e)
	return (((((("<button class=\"btn small\" data-a=\"psrub\" data-k=\"" + J.s(i)) + "\"") + (" disabled title=\"Not enough gold\"" if J.lt(J.g(L_GameData.S, "gold"), c) else "")) + " title=\"A spirit of its kind is spent\">Rub it &middot; ") + J.s(c)) + " gold + a spirit</button>")

static func psCharmBtn(n = null):
	var p = L_GamePurse.psCharmParts(n)
	if not (p is Array or p is Dictionary or (p and p == p)):
		return ""
	var w = L_GameArmy.craftWhy(n, true)
	return (((((((((("<button class=\"btn small\" data-a=\"craftc\" data-k=\"" + J.s(n)) + "|p\"") + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">Make with ") + J.s(p)) + " part") + ("s" if J.gt(p, 1.0) else "")) + " &middot; ") + J.s(L_GamePurse.psCharmTro(n))) + " trophies</button>")

static func psClothHTML():
	if ((not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) or not (L_GameWorkshop.CONS_ON is Array or L_GameWorkshop.CONS_ON is Dictionary or (L_GameWorkshop.CONS_ON and L_GameWorkshop.CONS_ON == L_GameWorkshop.CONS_ON))) or J.lt(L_GamePurse.psPartN(), 1.0)):
		return ""
	var _f1 = func(id = null):
		return J.eq(J.g(J.gi(L_GameBrew.BREWS, id), "kind"), "banner")
	var ids = J.mc_filter(J.call_static("Object", "keys", [L_GameBrew.BREWS]), _f1)
	var _f2 = func(id_1 = null):
		var w = L_GamePurse.psClothWhy(id_1)
		return (((((("<button class=\"btn small\" data-a=\"pscloth\" data-k=\"" + J.s(id_1)) + "\"") + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">") + J.s(J.g(J.gi(L_GameBrew.BREWS, id_1), "name"))) + "</button>")
	return (((("<div class=\"chips\"><span class=\"u-sub\">Banner cloth (" + J.s(L_GamePurse.PS_CLOTH)) + " parts):</span>") + J.mc_join(J.mc_map(ids, _f2), "")) + "</div>")

static func psCvHTML():
	if not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)):
		return ""
	var _f1 = func(k = null):
		return J.mcall(J.gi(L_GamePurse.PURSE_CV, k), "on", [])
	var L_ = J.mc_filter(L_GamePurse.PS_CV_IDS, _f1)
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return ""
	var _f2 = func(k_1 = null):
		var C = J.gi(L_GamePurse.PURSE_CV, k_1)
		var w = L_GamePurse.psCvWhy(k_1)
		var used = L_GamePurse.psCvUsed(k_1)
		return (((((((((((("<div class=\"tt-row\"><div><h4>" + J.s((C.get("name") if C is Dictionary else J.g(C, "name")))) + "</h4><div class=\"u-sub\">For ") + J.s((C.get("tk") if C is Dictionary else J.g(C, "tk")))) + ".") + (" Traded this week." if (used is Array or used is Dictionary or (used and used == used)) else "")) + "</div></div><div class=\"btns\" style=\"margin:0\"><button class=\"btn small primary\" data-a=\"pscv\" data-k=\"") + J.s(k_1)) + "\"") + (" disabled" if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">") + ("Traded" if (used is Array or used is Dictionary or (used and used == used)) else "Trade")) + "</button></div></div>")
	return (("<p class=\"group-h\">The converter</p><div class=\"items\">" + J.mc_join(J.mc_map(L_, _f2), "")) + "</div>")

static func psCutBtn(b = null):
	if (not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) or not (L_GameWorkshop.CONS_ON is Array or L_GameWorkshop.CONS_ON is Dictionary or (L_GameWorkshop.CONS_ON and L_GameWorkshop.CONS_ON == L_GameWorkshop.CONS_ON))):
		return ""
	var w = L_GamePurse.psCutWhy(b)
	return (((((((("<button class=\"btn small\" data-a=\"pscut\" data-k=\"" + J.s(b)) + "\"") + (((" disabled title=\"" + J.s(w)) + "\"") if (w is Array or w is Dictionary or (w and w == w)) else "")) + ">Cut into ") + J.s(L_GamePurse.PS_CUT)) + " parts &middot; ") + J.s(L_GamePit.PIT_BODY)) + " tokens</button>")

static func psHfHTML():
	if ((not (L_GamePurse.PURSE_ON is Array or L_GamePurse.PURSE_ON is Dictionary or (L_GamePurse.PURSE_ON and L_GamePurse.PURSE_ON == L_GamePurse.PURSE_ON)) or not J.t((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")))) or not J.t(J.g((L_GameData.S.get("pit") if L_GameData.S is Dictionary else J.g(L_GameData.S, "pit")), "hfl"))):
		return ""
	var L_ = L_GamePurse.psHfPieces()
	var _f1 = func(it = null):
		return J.eq((it.get("u") if it is Dictionary else J.g(it, "u")), (L_UiIcons.ui.get("hfSel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "hfSel")))
	var sel = J.mc_find(L_, _f1)
	var h = (((("<p class=\"group-h\">The tournament's line</p><p class=\"u-sub\">One bonus line of your choice, at " + J.s(J.m_round((J.n(L_GamePurse.PS_HF_K) * 100.0)))) + "% of its best roll, on a piece with fewer than ") + J.s(L_GamePurse.PS_HF_FREE)) + " lines. It waits until you choose.</p>")
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		return (J.s(h) + "<p class=\"q-note\">No piece has room for another line.</p>")
	var _f2 = func(it_1 = null):
		return (((((("<button class=\"btn small" + (" primary" if J.eq(sel, it_1) else "")) + "\" data-a=\"pshfsel\" data-k=\"") + J.s((it_1.get("u") if it_1 is Dictionary else J.g(it_1, "u")))) + "\">") + J.s(J.g(J.gi(L_GameData.ITEM, (it_1.get("id") if it_1 is Dictionary else J.g(it_1, "id"))), "name"))) + "</button>")
	h = (J.s(h) + (("<div class=\"chips\">" + J.mc_join(J.mc_map(J.mc_slice(L_, 0.0, 12.0), _f2), "")) + "</div>"))
	if (sel is Array or sel is Dictionary or (sel and sel == sel)):
		var _f3 = func(k = null):
			return (((((("<button class=\"btn small\" data-a=\"pshf\" data-k=\"" + J.s((sel.get("u") if sel is Dictionary else J.g(sel, "u")))) + "|") + J.s(k)) + "\">") + J.s(statTxt(k, J.m_max_v([1.0, J.m_round((J.n(L_GamePhasesTown.rollMax(sel, k)) * J.n(L_GamePurse.PS_HF_K)))])))) + "</button>")
		h = (J.s(h) + (("<div class=\"chips\">" + J.mc_join(J.mc_map(L_GamePurse.psHfKeys(sel), _f3), "")) + "</div>"))
		pass
	return h

static func purseCxHTML():
	var _f1 = func(k = null):
		return L_UiCodex.cxRow(J.g(J.gi(L_GamePurse.PURSE_CV, k), "name"), (("For " + J.s(J.g(J.gi(L_GamePurse.PURSE_CV, k), "tk"))) + "."))
	var _f2 = func(l = null):
		return (((J.s(J.g(J.gi(L_GamePurse.ABYSS_LINE, l), "name")) + " (") + J.mc_replace(J.g(J.gi(L_GamePurse.ABYSS_LINE, l), "d"), _RE1, "")) + ")")
	return (((((((((J.s(L_UiCodex.cxP("Eight currencies besides gold and bone dust: Rift Shards, Pit tokens, Soul Essence, spirits, research points, construct parts, ore and grain-salt. Each has sources and sinks outside its home system, and every sink is a second price on a button you already use. The Purse page in the Ledger lists them all.")) + "<p class=\"group-h\">Second prices</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("Shard temper", (("One temper step for a Rift Shard per " + J.s(L_GamePurse.PS_SHARD_G)) + " gold of its price, once a day.")), L_UiCodex.cxRow("Ore temper", (((("Each ore pays " + J.s(J.m_round((J.n(L_GamePurse.PS_ORE_K) * 100.0)))) + "% of a temper step's gold, up to ") + J.s(L_GamePurse.PS_ORE_MAX)) + " a step.")), L_UiCodex.cxRow("The Library's lens", (((("A Rift Shard grinds into " + J.s(L_GamePurse.PS_LENS_RP)) + " research points, up to ") + J.s(L_GamePurse.PS_LENS_WK)) + " shards a week.")), L_UiCodex.cxRow("Drill", (("The Charnel Yard trains a Reserve minion twice now, as at its top level, for " + J.s(L_GamePurse.PS_DRILL)) + " Pit tokens.")), L_UiCodex.cxRow("Trap tokens", (("A crypt trap for half its gold and a Pit token for every " + J.s(L_GamePurse.PS_TRAP_G)) + " gold of its price.")), L_UiCodex.cxRow("A Soul at the door", (("At a gate's boss room, " + J.s(L_GamePurse.PS_DOOR)) + " Soul Essence for a Soul, once a run.")), L_UiCodex.cxRow("Essence in the garden", (("A plot ripens a day sooner for " + J.s(L_GamePurse.PS_FERT)) + " Soul Essence, once a plot.")), L_UiCodex.cxRow("Grain-salt in the garden", "A sack counts as a Grave Salt."), L_UiCodex.cxRow("Lay to rest", (("At the Memorial a banked spirit lowers corruption by 1, up to " + J.s(L_GamePurse.PS_REST)) + " a day.")), L_UiCodex.cxRow("Headstone rubbing", (("A headstone costs " + J.s(J.m_round((J.n(L_GamePurse.PS_RUB) * 100.0)))) + "% less with a spirit of the dead one's kind.")), L_UiCodex.cxRow("Charm stock", (("A construct part counts as " + J.s(L_GamePurse.PS_CHARM_K)) + " trophies of its kind toward a charm.")), L_UiCodex.cxRow("Banner cloth", (J.s(L_GamePurse.PS_CLOTH) + " construct parts make a banner for your stash.")), L_UiCodex.cxRow("Plates", (("A construct's repair takes " + J.s(L_GamePurse.PS_PLATE)) + " ore in place of its gold."))]))) + "<p class=\"group-h\">New sources</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("The crypt", "A repelled raid pays Pit tokens (1 to 3 by the band). Delvers add 2 Rift Shards and 5 research points; a lockbreaker among the fallen leaves a lump of ore."), L_UiCodex.cxRow("Nemeses", "Every nemesis slain pays 3 research points; one of the Throne of Ash or deeper, 3 Rift Shards."), L_UiCodex.cxRow("The Bone Pit", (("A village's champion beaten fairly sends 2 tokens; a tournament won pays 5 research points and a heartforged line; a champion's body can be cut into " + J.s(L_GamePurse.PS_CUT)) + " parts.")), L_UiCodex.cxRow("Expeditions", "The Iron Orchard pays a lump of ore for each night held."), L_UiCodex.cxRow("Spirits", (("A run in which you cast no spirit spell banks 1 Soul Essence for every " + J.s(L_GamePurse.PS_SPELL)) + " spells you carried. The Choir at rank 5 keeps half a fallen run's Souls.")), L_UiCodex.cxRow("The Embalmery", (((("At level " + J.s(L_GamePurse.PS_SALT_LV)) + " it packs a sack of grain-salt from ") + J.s(L_GamePurse.PS_SALT_DUST)) + " bone dust."))]))) + "<p class=\"group-h\">The converter</p>") + J.s(L_UiCodex.cxP("The black market's converter trades one currency for another, each line once a week. Every line loses value, and no chain of trades comes back to where it started."))) + J.s(L_UiCodex.cxList(J.mc_map(L_GamePurse.PS_CV_IDS, _f1)))) + "<p class=\"group-h\">Loot that finishes</p>") + J.s(L_UiCodex.cxList([L_UiCodex.cxRow("Abyssal trophies", (((("Every abyssal warden (floor 101 and up) leaves one. " + J.s(L_GamePurse.PS_AB_N)) + " forge a Throne of Ash piece with one abyssal line: ") + J.mc_join(J.mc_map(J.call_static("Object", "keys", [L_GamePurse.ABYSS_LINE]), _f2), " or ")) + ".")), L_UiCodex.cxRow("Delver pieces", (((((J.s(L_GamePurse.PS_DV_N) + " delver seals forge a piece of your best gate with the Delver mark. Two worn: +") + J.s(L_GamePurse.PS_DV_ROAD)) + "% damage on the roads and at map sites. Three: crypt traps fire again at half, and repelled delvers leave one more seal and ") + J.s(L_GamePurse.PS_DV_RP)) + " more research points. With the crypt shut, the converter sells a seal a week.")), L_UiCodex.cxRow("The tournament's line", (("A tournament won adds a bonus line of your choice at " + J.s(J.m_round((J.n(L_GamePurse.PS_HF_K) * 100.0)))) + "% of its best roll to a piece with room for it."))])))

static func nextObjective():
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return null
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var clr = [null]
	var _f1 = func(i = null):
		return (not not ((J.t((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti"))) and J.t(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"))) and J.t(J.gi(J.g((L_GameData.S.get("ti") if L_GameData.S is Dictionary else J.g(L_GameData.S, "ti")), "clr"), i))))
	clr[0] = _f1
	var _f2 = func(i_1 = null):
		var _t3 = (J.gi((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax")), i_1) if J.t((L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax"))) else (L_GameData.S.get("heatMax") if L_GameData.S is Dictionary else J.g(L_GameData.S, "heatMax")))
		return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else 0.0)
	var beat = _f2
	var _f4 = func(t = null, b = null, k = null):
		return {"t": t, "b": b, "k": k}
	var o = _f4
	var _f5 = func(_D_ = null, i_2 = null):
		return ((not J.t(J.fcall(clr[0], [i_2]))) if J.t(J.lt(i_2, L_GameData.GATE_N)) else J.lt(i_2, L_GameData.GATE_N))
	var ng = J.mc_findIndex(L_GameData.DUNGEONS, _f5)
	if J.ge(ng, 0.0):
		var D__1 = J.gi(L_GameData.DUNGEONS, ng)
		var rec = J.m_max_v([J.g(J.gi(L_GameData.RK, ng), "unlock"), L_GameData.tierRec(ng, 0.0)])
		if J.ge((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), rec):
			return J.fcall(o, [(((("Clear the " + J.s((D__1.get("name") if D__1 is Dictionary else J.g(D__1, "name")))) + " (recommended Lv ") + J.s(rec)) + ")."), "Gates", "gates|open"])
		var pre = (((("Grow stronger for the " + J.s((D__1.get("name") if D__1 is Dictionary else J.g(D__1, "name")))) + " (recommended Lv ") + J.s(rec)) + "): ")
		var _f6 = func(_x = null, i_3 = null):
			return i_3
		var _f7 = func(i_4 = null):
			var _t8 = J.fcall(clr[0], [i_4])
			var _t9 = (J.gt(L_GameGateRules.heatMax(i_4), J.fcall(beat, [i_4])) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
			return (J.ge((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), L_GameData.tierRec(i_4, L_GameGateRules.heatMax(i_4))) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)
		var hg = J.mc_find(J.mc_reverse(J.mc_map(L_GameData.DUNGEONS, _f6)), _f7)
		if (hg != null):
			return J.fcall(o, [(((((J.s(pre) + "take on the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, hg), "name"))) + " on ") + J.s(J.g(J.gi(L_GameGateRules.HEAT, L_GameGateRules.heatMax(hg)), "name"))) + "."), "Gates", "gates|open"])
		if J.t(L_GamePhasesTown.towerOpen()):
			return J.fcall(o, [(J.s(pre) + "climb the Hell Tower."), "Hell Tower", "tower"])
		if J.t(L_GamePhasesTown.armyRoom()):
			return J.fcall(o, [(J.s(pre) + "raise more of the dead."), "Gates", "gates|open"])
		if J.t(betterGear()):
			return J.fcall(o, [(J.s(pre) + "wear the better gear in your bag."), "Gear", "gear"])
		return J.fcall(o, [(J.s(pre) + "clear the gates you know again."), "Gates", "gates|open"])
	if (J.t(L_GameAbbey.abbeyOpen()) and not J.t(J.fcall(clr[0], [L_GameData.ABBEY]))):
		return J.fcall(o, [(("Descend into Vane Abbey and face what waits under the book (recommended Lv " + J.s(L_GameData.tierRec(L_GameData.ABBEY, 0.0))) + ")."), "Gates", "gates|open"])
	var top = (J.n(L_GameData.GATE_N) - 1.0)
	var h = L_GameGateRules.heatMax(top)
	var heat = J.fcall(o, [(((((("Break the " + J.s(J.g(J.gi(L_GameData.DUNGEONS, top), "name"))) + " on ") + J.s(J.g(J.gi(L_GameGateRules.HEAT, h), "name"))) + " (recommended Lv ") + J.s(L_GameData.tierRec(top, h))) + ")."), "Gates", "gates|open"])
	if (J.lt(J.fcall(beat, [top]), ((float(L_GameGateRules.HEAT.size()) if L_GameGateRules.HEAT is Array else J.length_(L_GameGateRules.HEAT)) - 1.0)) and J.ge((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), L_GameData.tierRec(top, h))):
		return heat
	if J.t(L_GameSkillsMarket.riftOpen()):
		return J.fcall(o, [(("Reach depth " + J.s(J.add(L_GameSkillsMarket.riftBest(), 1.0))) + " of the Rift."), "The Rift", "gates|rift"])
	if J.t(L_GamePhasesTown.towerOpen()):
		return J.fcall(o, [((("Climb the Hell Tower: your best floor is " + J.s(J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best"))) + ".") + (((" The Rift opens at level " + J.s(L_GameSkillsMarket.RIFT_LV)) + ".") if J.lt((P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), L_GameSkillsMarket.RIFT_LV) else "")), "Hell Tower", "tower"])
	return (heat if J.lt(J.fcall(beat, [top]), ((float(L_GameGateRules.HEAT.size()) if L_GameGateRules.HEAT is Array else J.length_(L_GameGateRules.HEAT)) - 1.0)) else null)

static func goalsAll():
	if (not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))):
		return []
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var g = []
	var _f1 = func(t = null, b = null, k = null):
		return J.mc_push(g, {"t": t, "b": b, "k": k})
	var add = _f1
	var _f2 = func(b_1 = null):
		var _t3 = L_GamePhasesTown.bountyDone(b_1)
		return ((not J.t((b_1.get("claimed") if b_1 is Dictionary else J.g(b_1, "claimed")))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	if (J.t(L_GamePhasesTown.townOpen()) and J.mc_some(L_GamePhasesTown.bounties(), _f2)):
		J.fcall(add, ["A bounty is ready to claim.", "Bounty board", "||bounty"])
		pass
	if (J.t(L_GamePlayer.questDone()) and not J.t(J.g((L_GameData.S.get("quest") if L_GameData.S is Dictionary else J.g(L_GameData.S, "quest")), "claimed"))):
		J.fcall(add, ["Today's quest is done: claim the reward.", "Daily quest", "||quest"])
		pass
	if J.gt((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 0.0):
		J.fcall(add, [(((J.s((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts"))) + " stat point") + ("s" if J.gt((P_.get("pts") if P_ is Dictionary else J.g(P_, "pts")), 1.0) else "")) + " to spend."), "Status", "||status"])
		pass
	if (J.eq(J.typeof_(J.fv(L_GameCrypt.crTonight)), "function") and J.t(L_GameCrypt.crTonight())):
		J.fcall(add, ["Tomb robbers come for your crypt tonight: check its posts and traps.", "Army", "army"])
		pass
	if J.t(L_GamePhasesTown.siegeWarned()):
		J.fcall(add, [(("A siege comes when " + ("this" if J.ge((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), J.g(L_GamePhasesTown.sg(), "next")) else "tomorrow's")) + " day ends: look to the walls."), "Town", "town"])
		pass
	if (J.t(L_GameDread.ordersOn()) and J.lt(J.g(L_GameDread.orders(), "pick"), 0.0)):
		J.fcall(add, ["Today's orders are posted: take one.", "Daily orders", "||quest"])
		pass
	if J.gt((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 0.0):
		J.fcall(add, [(((J.s((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp"))) + " skill point") + ("s" if J.gt((P_.get("sp") if P_ is Dictionary else J.g(P_, "sp")), 1.0) else "")) + " to spend."), "Skills", "skills"])
		pass
	var _f4 = func(s = null):
		var _t5 = (J.ge(L_GameData.sk((s.get("id") if s is Dictionary else J.g(s, "id"))), L_GameSkillsMarket.SK_MAX) if J.t(J.gi(L_GameFaithStory.SKILL_MODS, (s.get("id") if s is Dictionary else J.g(s, "id")))) else J.gi(L_GameFaithStory.SKILL_MODS, (s.get("id") if s is Dictionary else J.g(s, "id"))))
		return ((not J.t(L_GameFaithStory.skMod((s.get("id") if s is Dictionary else J.g(s, "id"))))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)
	if J.mc_some(L_GameSkillsMarket.SKILLS, _f4):
		J.fcall(add, ["A rank 3 skill upgrade is waiting for your choice.", "Skills", "skills"])
		pass
	if J.t(betterGear()):
		J.fcall(add, ["Your bag holds gear of a higher tier than you wear.", "Gear", "gear"])
		pass
	var _f6 = func(k_1 = null):
		var c = L_GamePhasesTown.buildCost(k_1)
		return (J.ge(((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust")) if J.t((L_GameData.S.get("dust") if L_GameData.S is Dictionary else J.g(L_GameData.S, "dust"))) else 0.0), (c[1] if c is Array and c.size() > 1 else J.gi(c, 1.0))) if J.t((J.ge(J.g(L_GameData.S, "gold"), (c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0))) if (c is Array or c is Dictionary or (c and c == c)) else c)) else (J.ge(J.g(L_GameData.S, "gold"), (c[0] if c is Array and c.size() > 0 else J.gi(c, 0.0))) if (c is Array or c is Dictionary or (c and c == c)) else c))
	if (J.t(L_GamePhasesTown.townOpen()) and J.mc_some(J.call_static("Object", "keys", [L_GamePhasesTown.BUILD]), _f6)):
		J.fcall(add, ["You can afford a building.", "Town", "town"])
		pass
	if J.t(J.length_(L_GameExp.expOut())):
		J.fcall(add, [("A squad in the field waits for your word." if J.eq(J.length_(L_GameExp.expOut()), 1.0) else (J.s(J.length_(L_GameExp.expOut())) + " squads in the field wait for your word.")), "War table", "gates|war"])
		pass
	var _f7 = func(m = null):
		var _t8 = L_GameSkillsMarket.isCommander(m)
		return ((not J.t(L_GameSkillsMarket.inOrder(m))) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)
	if (J.t(J.length_(L_GameSkillsMarket.raidGates())) and J.mc_some(L_GameSkillsMarket.raidPool(), _f7)):
		J.fcall(add, ["A Commander is free to lead a raid tonight.", "War table", "gates|war"])
		pass
	if ((J.t(L_GameRivalTrials.trialOpen()) and J.t(L_GameRivalTrials.trialReady())) and not J.t(L_GameRivalTrials.trialBestWeek())):
		J.fcall(add, ["This week's Trial is not done yet.", "Trial", "gates|trial"])
		pass
	var _f9 = func(m_1 = null):
		return L_GameSkillsMarket.markPend(m_1)
	if J.mc_some(L_GameSkillsMarket.raidPool(), _f9):
		J.fcall(add, ["A minion is ready to choose its mark.", "Army", "army"])
		pass
	if J.mc_some(((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial")) if J.t((L_GameData.S.get("memorial") if L_GameData.S is Dictionary else J.g(L_GameData.S, "memorial"))) else []), J.fv(L_GamePhasesTown.canHonour)):
		J.fcall(add, ["You can honour a fallen minion in the Memorial.", "Memorial", "mem"])
		pass
	var _f10 = func(sl = null):
		return (L_GamePhasesTown.canAwaken(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)) if J.t(J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)) else J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl))
	if J.mc_some(L_GameData.GEAR_SLOTS, _f10):
		J.fcall(add, ["A unique you wear can be awakened.", "Gear", "gear"])
		pass
	var n = J.gi(((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem")) if J.t((L_GameData.S.get("nem") if L_GameData.S is Dictionary else J.g(L_GameData.S, "nem"))) else []), 0.0)
	if ((n is Array or n is Dictionary or (n and n == n)) and J.t(J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g"))))):
		J.fcall(add, [(((J.s((n.get("name") if n is Dictionary else J.g(n, "name"))) + " waits for you in the ") + J.s(J.g(J.gi(L_GameData.DUNGEONS, (n.get("g") if n is Dictionary else J.g(n, "g"))), "name"))) + "."), "Gates", "gates|open"])
		pass
	if J.gt(L_GameCollection.inscSlots(), J.length_(L_GameCollection.inscList())):
		J.fcall(add, ["An inscription slot is free.", "Collection", "titles"])
		pass
	var _f11 = func(k_2 = null):
		return (not J.t(L_GameForge.hfGuard(J.mc_slice(k_2, 2.0))))
	if ((J.t(L_GamePhasesTown.workOpen()) and J.mc_some(L_GameForge.hfHearts(), _f11)) and J.lt(J.length_((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv"))), L_GameData.bagMax())):
		J.fcall(add, ["A boss heart can be forged into gear.", "Forge", "market"])
		pass
	if (J.t(L_GameDread.titheReady()) and J.ge(L_GameDread.dreadOf(), J.g((L_GameDread.DREAD_BANDS[2] if L_GameDread.DREAD_BANDS is Array and L_GameDread.DREAD_BANDS.size() > 2 else J.gi(L_GameDread.DREAD_BANDS, 2.0)), "min"))):
		J.fcall(add, ["The living are afraid: a tithe would calm them.", "Town", "town"])
		pass
	if J.mc_some(J.call_static("Object", "keys", [L_GameBrew.BREWS]), J.fv(L_GameBrew.brewCan)):
		J.fcall(add, ["You have the parts for a brew.", "Market", "market"])
		pass
	if J.t(L_GameBrew.bmOpen()):
		J.fcall(add, ["The black market is open today.", "Market", "market"])
		pass
	return g

static func goalsHTML():
	var g = goals()
	var n = nextObjective()
	if (not J.t((float(g.size()) if g is Array else J.length_(g))) and not (n is Array or n is Dictionary or (n and n == n))):
		return ""
	if L_Screens.native:   # R68: the goals as drawn cards; the heading (and its fold) stays the page's
		return (((("<section class=\"win goals" + J.s(L_Scenes.foldCls("goal"))) + "\" aria-labelledby=\"h-goal\"><h2 class=\"win-h\" id=\"h-goal\">What next<span class=\"fold-sum\">") + J.s(((float(g.size()) if g is Array else J.length_(g)) + (1.0 if (n is Array or n is Dictionary or (n and n == n)) else 0.0)))) + "</span>" + J.s(L_Scenes.foldBtn("goal")) + "</h2>" + L_Screens.goals_place(g, n) + "</section>")
	var _f1 = func(x = null):
		return (((((("<li><span>" + J.s((x.get("t") if x is Dictionary else J.g(x, "t")))) + "</span><button class=\"btn small\" data-a=\"goal\" data-k=\"") + J.s((x.get("k") if x is Dictionary else J.g(x, "k")))) + "\">") + J.s((x.get("b") if x is Dictionary else J.g(x, "b")))) + "</button></li>")
	return (((((((((("<section class=\"win goals" + J.s(L_Scenes.foldCls("goal"))) + "\" aria-labelledby=\"h-goal\"><h2 class=\"win-h\" id=\"h-goal\">What next<span class=\"fold-sum\">") + J.s(((float(g.size()) if g is Array else J.length_(g)) + (1.0 if (n is Array or n is Dictionary or (n and n == n)) else 0.0)))) + "</span>") + J.s(L_Scenes.foldBtn("goal"))) + "</h2>") + ((((((("<button class=\"next-obj\" data-a=\"goal\" data-k=\"" + J.s((n.get("k") if n is Dictionary else J.g(n, "k")))) + "\"><b>Next objective</b><span>") + J.s((n.get("t") if n is Dictionary else J.g(n, "t")))) + "</span><span class=\"next-go\">") + J.s((n.get("b") if n is Dictionary else J.g(n, "b")))) + "</span></button>") if (n is Array or n is Dictionary or (n and n == n)) else "")) + "<ul class=\"goal-list\">") + J.mc_join(J.mc_map(g, _f1), "")) + "</ul></section>")

static func goGoal(k = null):
	var a = J.mc_split(J.s((k if (k is Array or k is Dictionary or (k and k == k)) else "")), "|")
	if J.t((a[0] if a is Array and a.size() > 0 else J.gi(a, 0.0))):
		J.mcall(L_UiInput.ACTIONS, "tab", [(a[0] if a is Array and a.size() > 0 else J.gi(a, 0.0))])
		pass
	if J.t((a[1] if a is Array and a.size() > 1 else J.gi(a, 1.0))):
		J.mcall(L_UiInput.ACTIONS, "gsub", [(a[1] if a is Array and a.size() > 1 else J.gi(a, 1.0))])
		pass
	var id = J.gi({"bounty": "h-bty", "quest": "h-quest", "status": "h-status"}, (a[2] if a is Array and a.size() > 2 else J.gi(a, 2.0)))
	if L_Screens.native and (id is String) and id in ["h-bty", "h-quest"]:   # B7: nothing to scroll to: the Board opens over the page
		L_Screens.board_toggle()
		return
	if (id is Array or id is Dictionary or (id and id == id)):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["goto"] = id
		else: J.sk(L_UiIcons.ui, "goto", id)
		if J.t(J.gi((L_Scenes.VIEW.get("fold") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fold")), (a[2] if a is Array and a.size() > 2 else J.gi(a, 2.0)))):
			J.del((L_Scenes.VIEW.get("fold") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fold")), (a[2] if a is Array and a.size() > 2 else J.gi(a, 2.0)))
			L_UiView.saveView()
			pass
		pass

static func wxChip():
	if (not (L_GameWx.WX_ON is Array or L_GameWx.WX_ON is Dictionary or (L_GameWx.WX_ON and L_GameWx.WX_ON == L_GameWx.WX_ON)) or not (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))):
		return ""
	var s = L_GameWx.seasonOf((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))
	var w = L_GameWx.wxNow()
	var t = (L_GameWx.wxOf(J.add((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), 1.0)) if J.t(L_GameWx.wxSeen()) else null)
	return (((((((((((((((("<span class=\"wx-chip wx-" + J.s(w)) + "\" title=\"") + J.s((s.get("name") if s is Dictionary else J.g(s, "name")))) + ": ") + J.s((s.get("d") if s is Dictionary else J.g(s, "d")))) + " ") + J.s(J.g(J.gi(L_GameWx.WEATHER, w), "name"))) + ": ") + J.s(J.g(J.gi(L_GameWx.WEATHER, w), "d"))) + (((" Tomorrow: " + J.s(J.g(J.gi(L_GameWx.WEATHER, t), "name"))) + ".") if (t is Array or t is Dictionary or (t and t == t)) else "")) + "\">") + J.s((s.get("name") if s is Dictionary else J.g(s, "name")))) + " &middot; ") + J.s(J.g(J.gi(L_GameWx.WEATHER, w), "name"))) + "</span>") + ((((("<span class=\"wx-chip wx-fest\" title=\"" + J.s(J.g(J.gi(L_GameWx.FESTS, (s.get("id") if s is Dictionary else J.g(s, "id"))), "d"))) + "\">") + J.s(J.g(J.gi(L_GameWx.FESTS, (s.get("id") if s is Dictionary else J.g(s, "id"))), "name"))) + "</span>") if J.eq(L_GameWx.seasonDay(), L_GameWx.FEST_DAY) else ""))

static func betterGear():
	var _f1 = func(sl = null):
		var cur = J.gi((L_GameData.S.get("equip") if L_GameData.S is Dictionary else J.g(L_GameData.S, "equip")), sl)
		var _f2 = func(it = null):
			var d = J.gi(L_GameData.ITEM, (it.get("id") if it is Dictionary else J.g(it, "id")))
			return (((not (cur is Array or cur is Dictionary or (cur and cur == cur))) if J.t((not (cur is Array or cur is Dictionary or (cur and cur == cur)))) else J.gt((d.get("tier") if d is Dictionary else J.g(d, "tier")), J.g(J.gi(L_GameData.ITEM, (cur.get("id") if cur is Dictionary else J.g(cur, "id"))), "tier"))) if J.t(J.eq((d.get("slot") if d is Dictionary else J.g(d, "slot")), sl)) else J.eq((d.get("slot") if d is Dictionary else J.g(d, "slot")), sl))
		return J.mc_some((L_GameData.S.get("inv") if L_GameData.S is Dictionary else J.g(L_GameData.S, "inv")), _f2)
	return J.mc_some(L_GameData.GEAR_SLOTS, _f1)

static func goals():
	return J.mc_slice(goalsAll(), 0.0, GOAL_N)

static var _RE0 = J.re("Essence|Souls|Once", "")
static var _RE1 = J.re("\\.$", "")
