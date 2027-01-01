# R112: what the 3D town, valley and camp show of the game's state: who is home and who is away, what the living do
# about you, what stands ready. It only reads the save: nothing here rolls, spends or changes a thing.
class_name L_Living
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameBrew = preload("res://game/game_brew.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameDread = preload("res://game/game_dread.gd")
const L_GameGarden = preload("res://game/game_garden.gd")
const L_GameGateRules = preload("res://game/game_gate_rules.gd")
const L_GameMap = preload("res://game/game_map.gd")
const L_GameNights = preload("res://game/game_nights.gd")
const L_GamePhasesTown = preload("res://game/game_phases_town.gd")
const L_GameRoads = preload("res://game/game_roads.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
const L_GameSiege2 = preload("res://game/game_siege2.gd")
const L_GameSpokes = preload("res://game/game_spokes.gd")
const L_GameTown2 = preload("res://game/game_town2.gd")
const L_GameVillages = preload("res://game/game_villages.gd")
const L_GameWx = preload("res://game/game_wx.gd")
const L_Inside = preload("res://game/inside.gd")
const L_UiIcons = preload("res://game/ui_icons.gd")
@warning_ignore_restore("shadowed_global_identifier")

const RESERVE_SEEN := 8   # of the reserve, how many are drawn on the walls
const SQUAD_SEEN := 3     # of a raiding squad, how many stand round its fire


static func _d(v) -> Dictionary:
	return v if v is Dictionary else {}


static func _l(v) -> Array:
	return v if v is Array else []


## What a small body on the map needs: enough for Model.build, nothing of its numbers.
static func rig(u) -> Dictionary:
	var m := _d(u)
	var kind := str(m.get("kind") if m.get("kind") != null else m.get("name", ""))
	var M = L_UiIcons.matOf(kind)
	var nick = m.get("nick")
	return {"key": str(L_GameRuns.fxKey(u)), "kind": kind, "role": str(m.get("role", "")),
		"mat": [J.gi(M, 0.0), J.gi(M, 1.0)] if M != null else [], "elite": J.t(m.get("elite")), "boss": J.t(m.get("boss")), "stage": J.bor(m.get("stage"), 0.0),
		"name": str(nick) if J.t(nick) else str(m.get("name", ""))}


## The siege the player has been told of: days until it comes (0: tonight), or -1.
static func siege_in() -> int:
	if not J.t(J.fcall(L_GamePhasesTown.siegeOpen, [])):
		return -1
	var next := J.n(_d(L_GameData.S.get("siege")).get("next", 0.0))
	var day := J.n(L_GameData.S.get("day"))
	if next <= 0.0 or day < next - 1.0 - J.n(L_GameTown2.bellAhead()):
		return -1
	return maxi(0, int(next - day))


static func siege() -> Dictionary:
	var n := siege_in()
	return {"in": n, "road": str(L_GameSiege2.siegeRoad()) if n >= 0 else ""}


## The apprentices: at home (nothing to do, or told to hold the walls), or away at a gate.
static func apprentices(home: bool) -> Array:
	var out: Array = []
	for a in _l(L_GameData.S.get("appr")):
		var t := _d(_d(a).get("task"))
		var away: bool = not t.is_empty() and str(t.get("k", "")) != "hold"
		if away == home:
			continue
		var e := {"name": str(a.get("n", "")), "key": "a" + str(a.get("n", ""))}
		if away:
			e["at"] = str(L_GameMap.gateNode(t.di)) if t.get("di") != null else ""
			if e.at == "" or not J.t(J.gi(L_GameMap.VALLEY_NODES, e.at)):
				continue
		out.append(e)
	return out


## The town: the land's own state (what is built from it stays until it changes) and who moves about on it.
static func town() -> Dictionary:
	var S: Dictionary = L_GameData.S
	var works: Array = []
	for k in _d(L_GameSiege2.WORKS):
		if J.t(L_GameSiege2.worksOwn(k)):
			works.append(str(k))
	var res := _l(S.get("reserve"))
	return {
		"land": {"works": works, "siege": siege(), "embalm": _l(S.get("embalm")).size(), "garden": _l(S.get("garden")).size(),
			"plots": int(J.n(L_GameGarden.gardenPlots())), "graves": mini(40, _l(S.get("memorial")).size()),
			"dread": str(J.g(L_GameDread.dreadBand(), "id")), "bm": J.t(L_GameBrew.bmOpen())},
		"folk": {"reserve": res.slice(0, RESERVE_SEEN).map(rig), "appr": apprentices(true), "jobs": jobs()}}


## The words for what one of your dead is doing, shown over it when the pointer is on it.
static func jobs() -> Dictionary:
	var out := {}
	for k in JOBS:
		out[k] = str(L_Inside.tx(JOBS[k]))
	return out

const JOBS := {"guard": "on guard", "wall": "keeps the wall", "drill": "drills at the war table", "forge": "works the forge",
	"dig": "digs a grave", "bones": "sorts the bones", "tend": "tends the bodies", "brew": "stirs the cauldron", "rite": "holds a rite", "study": "studies",
	"pray": "prays at the temple", "build": "works the timber", "repair": "clears the damage", "walk": "walks the town", "home": "waits for you"}


## A village as it looks from the hills.
static func village(id: String) -> String:
	var v = L_GameVillages.vilNode(id)
	if v == null:
		return ""
	if J.t(L_GameVillages.vilGone(v)):
		return "gone"
	if J.t(L_GameVillages.vilShut(v)):
		return "shut"
	return "ally" if J.t(L_GameVillages.vilAlly(v)) else "open"


## One place of the valley: what its look depends on.
static func place(id: String) -> Dictionary:
	var S: Dictionary = L_GameData.S
	var n := _d(J.gi(L_GameMap.VALLEY_NODES, id))
	var out := {}
	match str(n.get("k", "")):
		"gate":
			var g = n.get("g")
			out["clear"] = J.t(J.gi(_d(_d(S.get("ti")).get("clr")), g))
			out["fell"] = L_GameNights.kept(g) if L_GameNights.leads() else out["clear"]   # its keeper: only a night fells him, and Ironman has none
			out["curse"] = J.t(L_GameGateRules.gateMod(g))
			var f := _d(_d(S.get("dp")).get("fold"))
			out["fold"] = not f.is_empty() and J.eq(f.get("g"), g) and J.n(f.get("until")) >= J.n(S.get("day"))
		"village":
			out["vil"] = village(id)
		"grave", "field":
			out["ready"] = J.t(L_GameMap.siteReady(id))
	return out


static func valley() -> Dictionary:
	var S: Dictionary = L_GameData.S
	var squads: Array = []
	for o in _l(L_GameRoads.mapSquads()):
		var us := _l(_d(o.x).get("units"))
		squads.append({"at": str(o.at), "n": us.size(), "units": us.slice(0, SQUAD_SEEN).map(rig)})
	var nems: Array = []
	for o in _l(L_GameRoads.mapNems()):
		var hid: bool = J.t(L_GameSpokes.nemOut(o.n)) and J.t(L_GameWx.wxK("nem", "hide"))   # in the fog nobody can say who
		var e := {"at": str(o.at), "hid": hid}
		if not hid:
			var r := rig({"kind": o.n.get("base"), "name": o.n.get("base"), "role": o.n.get("role"), "elite": true})
			r["name"] = str(L_Inside.tx(o.n.get("name", "")))
			r["key"] = "n" + str(o.n.get("id", ""))
			e["u"] = r
		nems.append(e)
	var enc := _d(_d(S.get("map")).get("enc"))
	return {"squads": squads, "nems": nems, "appr": apprentices(false), "siege": siege().merged({"left": int(J.n(S.get("watches")))}), "enc": str(enc.get("k", "")),
		"dread": str(J.g(L_GameDread.dreadBand(), "id")), "patrol": _l(S.get("reserve")).slice(RESERVE_SEEN, RESERVE_SEEN + 2).map(rig)}
