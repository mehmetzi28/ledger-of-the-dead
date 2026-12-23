# What the rules tell the screen about a fight as it happens: a blow, a fall, a spell (scripts/arena.gd draws them).
class_name L_Fx
extends RefCounted
# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).
@warning_ignore_start("shadowed_global_identifier")
const J = preload("res://game/j.gd")
const L_GameRuns = preload("res://game/game_runs.gd")
@warning_ignore_restore("shadowed_global_identifier")

static var spy = null   # who listens: func(kind, the fighter's key, details); set by inside.gd and by the tests

static func fxe(kind = null, u = null, o = null):
	if spy != null: J.fcall(spy, [kind, L_GameRuns.fxKey(u), o if J.t(o) else null])
