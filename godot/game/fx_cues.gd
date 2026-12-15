# Translated from src/fx-cues.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_FxCues
extends RefCounted

static var DT_FX = null
static var KIT_FX = null
static var BOSS_CUE = null
static var CUE_AT = null
static var ROLE_GLOW = null
static var STAGE_LOOK = null

static func _top():
	DT_FX = J.data("fx_cues", "DT_FX")
	KIT_FX = J.data("fx_cues", "KIT_FX")
	BOSS_CUE = J.data("fx_cues", "BOSS_CUE")
	CUE_AT = {"p": "you", "all": "your whole side", "front": "your front row", "back": "your back row", "one": "one of your minions", "foes": "its own side", "self": "itself"}
	ROLE_GLOW = {"vanguard": "#c9b98f", "striker": "#e5776a", "mender": "#9fd47a", "reaper": "#d3a64d", "hexer": "#b8a48c"}
	STAGE_LOOK = [null, {"ol": 1.0}, {"ol": 1.0, "glow": 1.0}, {"ol": 1.0, "glow": 1.0, "big": 1.1, "motes": 1.0}, {"ol": 1.0, "glow": 1.0, "big": 1.1, "motes": 1.0, "halo": 1.0}]

static func glyphSVG(g = null, c = null, cls = null):
	var _f1 = func(p = null):
		return (((("<polygon points=\"" + J.mc_join(p, ",")) + "\" fill=\"") + J.s(c)) + "\"/>")
	return (((("<svg class=\"" + J.s((cls if (cls is Array or cls is Dictionary or (cls and cls == cls)) else "dtg"))) + "\" viewBox=\"0 0 10 10\" width=\"10\" height=\"10\" aria-hidden=\"true\">") + J.mc_join(J.mc_map(g, _f1), "")) + "</svg>")

static func dtGlyph(ty = null):
	return (glyphSVG(J.g(J.gi(DT_FX, ty), "g"), J.g(J.gi(DT_FX, ty), "c")) if J.t(J.gi(DT_FX, ty)) else "")

static func kitGlyph(k = null):
	return (glyphSVG(J.g(J.gi(KIT_FX, k), "g"), "currentColor", "ktg") if J.t(J.gi(KIT_FX, k)) else "")

static func cueOf(mv = null):
	return (J.gi(BOSS_CUE, mv) if J.t(J.gi(BOSS_CUE, mv)) else {"pose": "cast", "at": "p"})

static func threatKeys(e = null):
	if (((not (e is Array or e is Dictionary or (e and e == e)) or not J.t((e.get("charging") if e is Dictionary else J.g(e, "charging")))) or not J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) or not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		return []
		pass
	var mv = ((e.get("move") if e is Dictionary else J.g(e, "move")) if J.t((e.get("move") if e is Dictionary else J.g(e, "move"))) else (e.get("abil") if e is Dictionary else J.g(e, "abil")))
	var at = J.g(cueOf(mv), "at")
	var _f1 = func(u = null):
		return ((not J.gt((u.get("lock") if u is Dictionary else J.g(u, "lock")), J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "turn"))) if J.t(J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)) else J.gt((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0))
	var side = J.mc_filter(J.mc_concat([(L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))], ((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")) if J.t((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army"))) else [])), _f1)
	var _f2 = func(u_1 = null):
		return J.s(L_GameRuns.fxKey(u_1))
	var K = _f2
	if (at is String and at == "p"):
		return ["p"]
		pass
	if (at is String and at == "all"):
		return J.mc_map(side, K)
		pass
	if (at is String and at == "front"):
		var _f3 = func(u_2 = null):
			return (J.eq(L_GameGateRules.rowOf(u_2), "f") if J.t((not J.eq((u_2.get("id") if u_2 is Dictionary else J.g(u_2, "id")), "p"))) else (not J.eq((u_2.get("id") if u_2 is Dictionary else J.g(u_2, "id")), "p")))
		var f = J.mc_filter(side, _f3)
		return J.mc_map((f if J.t((float(f.size()) if f is Array else J.length_(f))) else [(L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))]), K)
		pass
	if (at is String and at == "back"):
		var _f4 = func(u_3 = null):
			return J.eq(L_GameGateRules.rowOf(u_3), "b")
		return J.mc_map(J.mc_filter(side, _f4), K)
		pass
	if (at is String and at == "one"):
		var k = ((e.get("edictT") if e is Dictionary else J.g(e, "edictT")) if (mv is String and mv == "edict") else ((e.get("blockT") if e is Dictionary else J.g(e, "blockT")) if (mv is String and mv == "block") else null))
		if (k != null):
			return [J.s(k)]
			pass
		var m = (L_GameBossKits.strongestMinion() if J.eq(J.typeof_(J.fv(L_GameBossKits.strongestMinion)), "function") else null)
		return [(J.fcall(K, [m]) if (m is Array or m is Dictionary or (m and m == m)) else "p")]
		pass
	return []

static func threatMap():
	var m = J.new_obj("Map", [])
	if (not J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) or (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"))):
		return m
		pass
	for e in J.iter((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "enemies")) else [])):
		var ks = threatKeys(e)
		if not J.t((float(ks.size()) if ks is Array else J.length_(ks))):
			continue
			pass
		var n = (J.g(J.gi(L_GameGateRules.BOSS_ABIL, ((e.get("move") if e is Dictionary else J.g(e, "move")) if J.t((e.get("move") if e is Dictionary else J.g(e, "move"))) else (e.get("abil") if e is Dictionary else J.g(e, "abil")))), "name") if J.t(J.gi(L_GameGateRules.BOSS_ABIL, ((e.get("move") if e is Dictionary else J.g(e, "move")) if J.t((e.get("move") if e is Dictionary else J.g(e, "move"))) else (e.get("abil") if e is Dictionary else J.g(e, "abil"))))) else (e.get("name") if e is Dictionary else J.g(e, "name")))
		for k in J.iter(ks):
			if not J.mc_has(m, k):
				J.mc_set(m, k, [])
				pass
			J.mc_push(J.mc_get(m, k), n)
			pass
		pass
	return m

static func evoLook(o = null):
	var st = (J.bor((o.get("stage") if o is Dictionary else J.g(o, "stage")), 0.0) if (o is Array or o is Dictionary or (o and o == o)) else o)
	var L_ = J.gi(STAGE_LOOK, J.m_min_v([st, ((float(STAGE_LOOK.size()) if STAGE_LOOK is Array else J.length_(STAGE_LOOK)) - 1.0)]))
	if not (L_ is Array or L_ is Dictionary or (L_ and L_ == L_)):
		return null
		pass
	var f = ["drop-shadow(0 0 1px #0a0807)", "drop-shadow(0 0 1px #0a0807)"]
	if J.t((L_.get("glow") if L_ is Dictionary else J.g(L_, "glow"))):
		J.mc_push(f, (("drop-shadow(0 0 3px " + J.s((J.gi(ROLE_GLOW, (o.get("role") if o is Dictionary else J.g(o, "role"))) if J.t(J.gi(ROLE_GLOW, (o.get("role") if o is Dictionary else J.g(o, "role")))) else "#c9b98f"))) + ")"))
		pass
	return {"cls": (" st" + J.s(st)), "style": ("filter:" + J.mc_join(f, " ")), "pre": ((("<g transform=\"translate(32 36) scale(" + J.s((L_.get("big") if L_ is Dictionary else J.g(L_, "big")))) + ") translate(-32 -36)\">") if J.t((L_.get("big") if L_ is Dictionary else J.g(L_, "big"))) else ""), "post": ((("</g>" if J.t((L_.get("big") if L_ is Dictionary else J.g(L_, "big"))) else "") + ((("<g class=\"motes\" fill=\"" + J.s((J.gi(ROLE_GLOW, (o.get("role") if o is Dictionary else J.g(o, "role"))) if J.t(J.gi(ROLE_GLOW, (o.get("role") if o is Dictionary else J.g(o, "role")))) else "#c9b98f"))) + "\"><circle cx=\"8\" cy=\"40\" r=\"1.4\"/><circle cx=\"57\" cy=\"30\" r=\"1.2\"/><circle cx=\"12\" cy=\"18\" r=\"1\"/><circle cx=\"54\" cy=\"52\" r=\"1.3\"/></g>") if J.t((L_.get("motes") if L_ is Dictionary else J.g(L_, "motes"))) else "")) + ("<ellipse class=\"halo\" cx=\"32\" cy=\"3\" rx=\"13\" ry=\"3.2\" fill=\"none\" stroke=\"#d3a64d\" stroke-width=\"2.2\"/>" if J.t((L_.get("halo") if L_ is Dictionary else J.g(L_, "halo"))) else ""))}

static func fxQuiet():
	var _xs1 = J.exc_save()
	var _t2 = ((not not J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm")))) if J.t((not not J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm"))))) else L_Fx.fxReduced())
	return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else L_Scenes.fxLight())
	pass
	if J.exc != null:
		var e = J.exc_take()
		return true
		pass
	J.exc_restore(_xs1)

