# What the rules tell the screen about a fight as it happens: a blow, a fall, a spell (scripts/arena.gd draws them).
class_name L_Fx
extends RefCounted

static var spy = null   # who listens: func(kind, the fighter's key, details); set by inside.gd and by the tests

static func fxe(kind = null, u = null, o = null):
	if spy != null: J.fcall(spy, [kind, L_GameRuns.fxKey(u), o if J.t(o) else null])
