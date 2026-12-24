class_name L_GameRace
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameData = preload("res://game/game_data.gd")
const L_GameRivalTrials = preload("res://game/game_rival_trials.gd")
@warning_ignore_restore("shadowed_global_identifier")
## The rival's race (docs/design/systems/18-one-night.md): some nights your rival goes down into the same gate, gets to
## rooms before you, and wants its keeper's secret too. Here: which nights those are, and what is remembered of them.
## How they walk is the client's (scripts/night_race.gd). The rival's own fights are L_GameRivalTrials'.
##
## S.race, once there was such a night: gate -> {n: who, at: the room they were last seen in, day, knows: what they have
## learned there}. S.night.race, while they walk: {n, knows, walk: their walk as the client wrote it down}.
## A save without either still opens: nobody walks then.

const AFTER := 1.0     # nights you had to yourself first
static var REST := 3.0      # one night in so many they stay at home


## Who walks this gate tonight beside you, or "". Known all day, so the page to choose who goes can say it.
static func who(di) -> String:
	var S_: Dictionary = L_GameData.S
	if not J.t(J.fcall(L_GameRivalTrials.rivalOpen, [])):
		return ""
	var g = L_GameRivalTrials.rv()
	var walked = J.gi(S_.get("nights"), J.s(di)) if S_.get("nights") is Dictionary else 0.0
	if not J.t(J.g(g, "met")) or not J.t(J.g(g, "name")) or J.n(walked if J.t(walked) else 0.0) < AFTER:
		return ""
	if J.mod(L_GameRivalTrials.dayHash(S_.day, di, S_.get("ngp") if J.t(S_.get("ngp")) else 0.0, 71.0), REST) == 0.0:
		return ""
	return J.s(J.g(g, "name"))


## What is known of them in this gate: {tonight: who comes, at: the room, day: when}.
static func seen(di) -> Dictionary:
	var r := of(di)
	var n := who(di)
	var same: bool = not r.is_empty() and (n == "" or J.s(r.n) == n)
	return {"tonight": n, "n": J.s(r.n) if same else n, "at": J.s(r.at) if same else "", "day": r.day if same else 0.0}


static func of(di) -> Dictionary:
	var a = L_GameData.S.get("race")
	var r = a.get(J.s(di)) if a is Dictionary else null
	return r if sound(r) else {}


## Is this one entry of S.race, whole?
static func sound(r) -> bool:
	return r is Dictionary and r.get("n") is String and r.get("at") is String and r.get("knows") is Array and (r.get("day") is float or r.get("day") is int)


## The night begins (L_GameNights.begin, before it is counted).
static func begin(di, N: Dictionary) -> void:
	var n := who(di)
	if n != "":
		var r := of(di)
		N["race"] = {"n": n, "knows": r.knows.duplicate() if not r.is_empty() and J.s(r.n) == n else [], "walk": ""}


## And ends. o: {at: the room you last saw a sign of them in, knows, hoard: they were at the keeper's hoard}.
## Whoever settles the hunter has the secret, and they must begin again.
static func finish(di, N: Dictionary, o, won: bool, lines: Array) -> void:
	if not N.get("race") is Dictionary or not o is Dictionary:
		return
	var S_: Dictionary = L_GameData.S
	if not S_.get("race") is Dictionary:
		S_["race"] = {}
	var at := J.s(o.get("at", ""))
	var old := of(di)
	var n := J.s(N.race.n)
	var keep: bool = at == "" and not old.is_empty() and J.s(old.n) == n   # not a trace of them tonight
	S_.race[J.s(di)] = {"n": n, "at": old.at if keep else at, "day": old.day if keep else S_.day, "knows": [] if won else o.get("knows", [])}
	if won:
		lines.append([n + " wanted the same secret. You were first.", "ok"])
	elif J.t(o.get("hoard")):
		lines.append([n + " was at the keeper's hoard while you were down there.", "bad"])
