# Translated from src/scenes.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_Scenes
extends RefCounted

static var SFX = null
static var MUSIC = null
static var MODES = null
static var VOICES = null
static var PADS = null
static var THEMES = null
static var BOSS_THEME = null
static var BOSS_LEAD = null
static var BOSS_LOOK = null
static var VB_SHAPE = null
static var LANGS = null
static var VIEW = null
static var FX_MODES = null
static var FOLD_NAME = null
static var sfx = func(_kind = null): return null   # a sound to play: inside.gd passes it on to scripts/sound.gd

static func _top():
	SFX = {"on": true}
	var _xs1 = J.exc_save()
	if SFX is Dictionary: SFX["on"] = (not J.eq(J.call_static("localStorage", "getItem", ["lotd-sound"]), "off"))
	else: J.sk(SFX, "on", (not J.eq(J.call_static("localStorage", "getItem", ["lotd-sound"]), "off")))
	pass
	if J.exc != null:
		var _e = J.exc_take()
		pass
	J.exc_restore(_xs1)
	MUSIC = {"on": false, "vol": 0.7}
	var _xs2 = J.exc_save()
	if MUSIC is Dictionary: MUSIC["on"] = J.eq(J.call_static("localStorage", "getItem", ["lotd-music"]), "on")
	else: J.sk(MUSIC, "on", J.eq(J.call_static("localStorage", "getItem", ["lotd-music"]), "on"))
	pass
	if J.exc == null:
		var v = J.parse_float(J.call_static("localStorage", "getItem", ["lotd-music-vol"]))
		pass
		if J.exc == null:
			if J.is_finite_(v):
				if MUSIC is Dictionary: MUSIC["vol"] = J.m_max_v([0.0, J.m_min_v([1.0, v])])
				else: J.sk(MUSIC, "vol", J.m_max_v([0.0, J.m_min_v([1.0, v])]))
				pass
			pass
	if J.exc != null:
		var _e_1 = J.exc_take()
		pass
	J.exc_restore(_xs2)
	MODES = {"ion": [0.0, 2.0, 4.0, 5.0, 7.0, 9.0, 11.0], "dor": [0.0, 2.0, 3.0, 5.0, 7.0, 9.0, 10.0], "phr": [0.0, 1.0, 3.0, 5.0, 7.0, 8.0, 10.0], "aeo": [0.0, 2.0, 3.0, 5.0, 7.0, 8.0, 10.0], "loc": [0.0, 1.0, 3.0, 5.0, 6.0, 8.0, 10.0], "hm": [0.0, 2.0, 3.0, 5.0, 7.0, 8.0, 11.0], "whl": [0.0, 2.0, 4.0, 6.0, 8.0, 10.0]}
	VOICES = J.data("scenes", "VOICES")
	PADS = {"drone": {"w": ["triangle"], "n": [0.0, 7.0]}, "brass": {"w": ["sawtooth"], "n": [0.0, 7.0, 12.0]}, "organ": {"w": ["square", "triangle"], "n": [0.0, 7.0, 12.0, 19.0]}, "strings": {"w": ["sawtooth"], "n": [0.0, 3.0, 7.0]}}
	THEMES = J.data("scenes", "THEMES")
	BOSS_THEME = J.data("scenes", "BOSS_THEME")
	BOSS_LEAD = {"square": "metal", "sawtooth": "brass", "triangle": "pluck"}
	BOSS_LOOK = J.data("scenes", "BOSS_LOOK")
	VB_SHAPE = J.data("scenes", "VB_SHAPE")
	LANGS = {"en": "English", "tr": "Türkçe"}
	VIEW = {"size": 0.0, "calm": false, "hc": false, "nobg": false, "lang": "en", "fx": "auto", "army": "grid", "fold": {}, "notitle": false, "dawn": "open", "bag": "all", "tmap": "plan"}
	FX_MODES = {"auto": "Auto", "full": "Full", "light": "Light"}
	var _xs164 = J.exc_save()
	var _t165 = J.call_static("localStorage", "getItem", ["lotd-view"])
	var v_1 = J.call_static("JSON", "parse", [(_t165 if (_t165 is Array or _t165 is Dictionary or (_t165 and _t165 == _t165)) else "null")])
	pass
	if J.exc == null:
		if ((v_1 is Array or v_1 is Dictionary or (v_1 and v_1 == v_1)) and J.eq(J.typeof_(v_1), "object")):
			if VIEW is Dictionary: VIEW["size"] = L_GameData.clamp_((J.n((v_1.get("size") if v_1 is Dictionary else J.g(v_1, "size"))) if J.t(J.n((v_1.get("size") if v_1 is Dictionary else J.g(v_1, "size")))) else 0.0), (-1.0), 3.0)
			else: J.sk(VIEW, "size", L_GameData.clamp_((J.n((v_1.get("size") if v_1 is Dictionary else J.g(v_1, "size"))) if J.t(J.n((v_1.get("size") if v_1 is Dictionary else J.g(v_1, "size")))) else 0.0), (-1.0), 3.0))
			if VIEW is Dictionary: VIEW["calm"] = (not not J.t((v_1.get("calm") if v_1 is Dictionary else J.g(v_1, "calm"))))
			else: J.sk(VIEW, "calm", (not not J.t((v_1.get("calm") if v_1 is Dictionary else J.g(v_1, "calm")))))
			if VIEW is Dictionary: VIEW["hc"] = (not not J.t((v_1.get("hc") if v_1 is Dictionary else J.g(v_1, "hc"))))
			else: J.sk(VIEW, "hc", (not not J.t((v_1.get("hc") if v_1 is Dictionary else J.g(v_1, "hc")))))
			if VIEW is Dictionary: VIEW["nobg"] = (not not J.t((v_1.get("nobg") if v_1 is Dictionary else J.g(v_1, "nobg"))))
			else: J.sk(VIEW, "nobg", (not not J.t((v_1.get("nobg") if v_1 is Dictionary else J.g(v_1, "nobg")))))
			if VIEW is Dictionary: VIEW["notitle"] = (not not J.t((v_1.get("notitle") if v_1 is Dictionary else J.g(v_1, "notitle"))))
			else: J.sk(VIEW, "notitle", (not not J.t((v_1.get("notitle") if v_1 is Dictionary else J.g(v_1, "notitle")))))
			if VIEW is Dictionary: VIEW["bag"] = ((v_1.get("bag") if v_1 is Dictionary else J.g(v_1, "bag")) if J.mc_includes(["all", "weapon", "armor", "relic"], (v_1.get("bag") if v_1 is Dictionary else J.g(v_1, "bag"))) else "all")
			else: J.sk(VIEW, "bag", ((v_1.get("bag") if v_1 is Dictionary else J.g(v_1, "bag")) if J.mc_includes(["all", "weapon", "armor", "relic"], (v_1.get("bag") if v_1 is Dictionary else J.g(v_1, "bag"))) else "all"))
			if VIEW is Dictionary: VIEW["tmap"] = ("list" if J.eq((v_1.get("tmap") if v_1 is Dictionary else J.g(v_1, "tmap")), "list") else "plan")
			else: J.sk(VIEW, "tmap", ("list" if J.eq((v_1.get("tmap") if v_1 is Dictionary else J.g(v_1, "tmap")), "list") else "plan"))
			if VIEW is Dictionary: VIEW["lang"] = ((v_1.get("lang") if v_1 is Dictionary else J.g(v_1, "lang")) if J.t(J.gi(LANGS, (v_1.get("lang") if v_1 is Dictionary else J.g(v_1, "lang")))) else "en")
			else: J.sk(VIEW, "lang", ((v_1.get("lang") if v_1 is Dictionary else J.g(v_1, "lang")) if J.t(J.gi(LANGS, (v_1.get("lang") if v_1 is Dictionary else J.g(v_1, "lang")))) else "en"))
			if VIEW is Dictionary: VIEW["fx"] = ((v_1.get("fx") if v_1 is Dictionary else J.g(v_1, "fx")) if J.t(J.gi(FX_MODES, (v_1.get("fx") if v_1 is Dictionary else J.g(v_1, "fx")))) else "auto")
			else: J.sk(VIEW, "fx", ((v_1.get("fx") if v_1 is Dictionary else J.g(v_1, "fx")) if J.t(J.gi(FX_MODES, (v_1.get("fx") if v_1 is Dictionary else J.g(v_1, "fx")))) else "auto"))
			if VIEW is Dictionary: VIEW["army"] = ("compact" if J.eq((v_1.get("army") if v_1 is Dictionary else J.g(v_1, "army")), "compact") else "grid")
			else: J.sk(VIEW, "army", ("compact" if J.eq((v_1.get("army") if v_1 is Dictionary else J.g(v_1, "army")), "compact") else "grid"))
			if VIEW is Dictionary: VIEW["dawn"] = ((v_1.get("dawn") if v_1 is Dictionary else J.g(v_1, "dawn")) if (J.eq((v_1.get("dawn") if v_1 is Dictionary else J.g(v_1, "dawn")), "btn") or J.eq((v_1.get("dawn") if v_1 is Dictionary else J.g(v_1, "dawn")), "off")) else "open")
			else: J.sk(VIEW, "dawn", ((v_1.get("dawn") if v_1 is Dictionary else J.g(v_1, "dawn")) if (J.eq((v_1.get("dawn") if v_1 is Dictionary else J.g(v_1, "dawn")), "btn") or J.eq((v_1.get("dawn") if v_1 is Dictionary else J.g(v_1, "dawn")), "off")) else "open"))
			if (J.t((v_1.get("fold") if v_1 is Dictionary else J.g(v_1, "fold"))) and J.eq(J.typeof_((v_1.get("fold") if v_1 is Dictionary else J.g(v_1, "fold"))), "object")):
				for k_7 in J.iter(["equip", "quest", "bounty", "goal"]):
					if J.t(J.gi((v_1.get("fold") if v_1 is Dictionary else J.g(v_1, "fold")), k_7)):
						J.si((VIEW.get("fold") if VIEW is Dictionary else J.g(VIEW, "fold")), k_7, true)
						pass
					pass
				pass
			pass
		else:
			VIEW["calm"] = true
	if J.exc != null:
		var _e_2 = J.exc_take()
		pass
	J.exc_restore(_xs164)
	FOLD_NAME = {"equip": "Equipment", "quest": "Daily quest", "bounty": "Bounty board", "goal": "What next"}

static func strHash(s = null):
	var h = 2166136261.0
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, (float(s.size()) if s is Array else J.length_(s)))):
			break
		h = J.m_imul(J.bxor(h, J.mc_charCodeAt(s, i)), 16777619.0)
		pass
	return J.ushr(h, 0.0)

static func liveBoss():
	var _f1 = func(e = null):
		return (e.get("boss") if e is Dictionary else J.g(e, "boss"))
	var _t3 = null
	if (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle") and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))):
		var _f4 = func(e_1 = null):
			return (e_1.get("boss") if e_1 is Dictionary else J.g(e_1, "boss"))
		var _t5 = J.mc_find(L_GameRuns.liveFoes(), _f4)
		_t3 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else null)
	else:
		_t3 = null
	return _t3

static func musicScene():
	var b = liveBoss()
	if (b is Array or b is Dictionary or (b and b == b)):
		return (("boss:" + J.s((b.get("base") if b is Dictionary else J.g(b, "base")))) + ("|2" if J.t((b.get("phase2") if b is Dictionary else J.g(b, "phase2"))) else ""))
	var _f1 = func():
		return ("town:" + J.s((J.g(L_GameDread.dreadBand(), "id") if (J.eq(J.typeof_(J.fv(L_GameDread.dreadOn)), "function") and J.t(L_GameDread.dreadOn())) else "uneasy")))
	var town = _f1
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"):
		return (("tower:" + J.s(J.m_min_v([12.0, J.m_floor(J.div(J.bor((J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best") if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else (L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))), 0.0), 10.0))]))) if J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "tower") else J.fcall(town, []))
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"):
		return "town:terror"
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if not (r is Array or r is Dictionary or (r and r == r)):
		return J.fcall(town, [])
	if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
		return ("tower:" + J.s(J.m_min_v([12.0, J.m_floor(J.div(J.n((r.get("tw") if r is Dictionary else J.g(r, "tw"))), 10.0))])))
	if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))):
		return "rift"
	return ("g" + J.s(J.m_max_v([0.0, J.m_min_v([6.0, J.bor((r.get("di") if r is Dictionary else J.g(r, "di")), 0.0)])])))

static func themeOf(sc = null):
	sc = J.s((sc if (sc is Array or sc is Dictionary or (sc and sc == sc)) else ""))
	var P_ = null
	if J.mc_startsWith(sc, "boss:"):
		var _d1 = J.mc_split(J.mc_slice(sc, 5.0), "|")
		var n = (_d1[0] if _d1 is Array and _d1.size() > 0 else J.gi(_d1, 0.0))
		var ph = (_d1[1] if _d1 is Array and _d1.size() > 1 else J.gi(_d1, 1.0))
		var _f2 = func(D_ = null):
			return J.eq(J.gi((D_.get("boss") if D_ is Dictionary else J.g(D_, "boss")), 0.0), n)
		var gi = J.mc_findIndex(L_GameData.DUNGEONS, _f2)
		var _t3 = (J.gi(THEMES, ("g" + J.s(gi))) if J.t(J.gi(THEMES, ("g" + J.s(gi)))) else J.gi(THEMES, ("tower" if (((L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw"))) else ("g" + J.s(J.bor((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di") if J.t(((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)) else ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else L_GameData.S)), 0.0))))))
		var G_ = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else (THEMES.get("g0") if THEMES is Dictionary else J.g(THEMES, "g0")))
		var t = J.gi(BOSS_THEME, n)
		P_ = J.call_static("Object", "assign", [{}, G_, {"boss": n, "dens": J.add((G_.get("dens") if G_ is Dictionary else J.g(G_, "dens")), 0.12), "vol": 0.06, "cut": J.add((G_.get("cut") if G_ is Dictionary else J.g(G_, "cut")), 140.0), "drum": J.m_min_v([1.0, J.add((G_.get("drum") if G_ is Dictionary else J.g(G_, "drum")), 0.2)]), "bpm": J.m_round((J.n((G_.get("bpm") if G_ is Dictionary else J.g(G_, "bpm"))) * 1.15)), "rest": 0.0}])
		if (t is Array or t is Dictionary or (t and t == t)):
			J.call_static("Object", "assign", [P_, {"root": (t[0] if t is Array and t.size() > 0 else J.gi(t, 0.0)), "mode": (t[1] if t is Array and t.size() > 1 else J.gi(t, 1.0)), "bpm": (t[2] if t is Array and t.size() > 2 else J.gi(t, 2.0)), "drum": (t[4] if t is Array and t.size() > 4 else J.gi(t, 4.0)), "noise": ("hiss" if J.gt((t[5] if t is Array and t.size() > 5 else J.gi(t, 5.0)), 0.04) else (P_.get("noise") if P_ is Dictionary else J.g(P_, "noise"))), "lead": ((G_.get("lead") if G_ is Dictionary else J.g(G_, "lead")) if J.ge(gi, 0.0) else (J.gi(BOSS_LEAD, (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0))) if J.t(J.gi(BOSS_LEAD, (t[3] if t is Array and t.size() > 3 else J.gi(t, 3.0)))) else "lead"))}])
			pass
		if J.lt(gi, 0.0):
			var _f4 = func(i = null):
				return J.mod(J.ushr(strHash(n), (J.n(i) * 3.0)), 7.0)
			if P_ is Dictionary: P_["motif"] = J.mc_slice(J.mc_map([0.0, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0], _f4), 0.0, (4.0 + J.mod(strHash(n), 3.0)))
			else: J.sk(P_, "motif", J.mc_slice(J.mc_map([0.0, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0], _f4), 0.0, (4.0 + J.mod(strHash(n), 3.0))))
			pass
		if (ph is String and ph == "2"):
			J.call_static("Object", "assign", [P_, {"bpm": J.m_round((J.n((P_.get("bpm") if P_ is Dictionary else J.g(P_, "bpm"))) * 1.25)), "root": (J.n((P_.get("root") if P_ is Dictionary else J.g(P_, "root"))) * J.m_pow(2.0, J.div(2.0, 12.0))), "drum": J.m_min_v([1.0, J.add((P_.get("drum") if P_ is Dictionary else J.g(P_, "drum")), 0.25)]), "dens": J.m_min_v([0.8, J.add((P_.get("dens") if P_ is Dictionary else J.g(P_, "dens")), 0.1)]), "phase": 2.0}])
			pass
		pass
	else:
		if J.mc_startsWith(sc, "tower:"):
			var _t5 = J.parse_int(J.mc_slice(sc, 6.0))
			var band = J.m_max_v([0.0, J.m_min_v([12.0, (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else 0.0)])])
			P_ = J.call_static("Object", "assign", [{}, (THEMES.get("tower") if THEMES is Dictionary else J.g(THEMES, "tower")), {"root": (J.n(J.g((THEMES.get("tower") if THEMES is Dictionary else J.g(THEMES, "tower")), "root")) * J.m_pow(2.0, J.div(J.n(band), 12.0))), "bpm": J.add(J.g((THEMES.get("tower") if THEMES is Dictionary else J.g(THEMES, "tower")), "bpm"), (J.n(band) * 2.0)), "band": band}])
			pass
		else:
			P_ = J.call_static("Object", "assign", [{}, (J.gi(THEMES, sc) if J.t(J.gi(THEMES, sc)) else J.gi(THEMES, "town:uneasy"))])
			pass
	return P_

static func musicSetVol(v = null):
	MUSIC["vol"] = clampf(roundf(J.n(v) * 10.0) / 10.0, 0.0, 1.0)
	J.store["lotd-music-vol"] = J.s(MUSIC["vol"])
	if MUSIC["vol"] > 0.0 and not J.t(MUSIC["on"]):
		MUSIC["on"] = true
		J.store["lotd-music"] = "on"

static func vbIcon(k = null, lv = null):
	var V = J.gi(VB_SHAPE, k)
	if not (V is Array or V is Dictionary or (V and V == V)):
		return ""
	if not (lv is Array or lv is Dictionary or (lv and lv == lv)):
		return (("<svg viewBox=\"0 0 100 90\" aria-hidden=\"true\" class=\"vb-svg ruin\"><path d=\"" + J.s((V.get("d") if V is Dictionary else J.g(V, "d")))) + "\" fill=\"#0c0a08\" fill-opacity=\".55\" stroke=\"#8a7a62\" stroke-opacity=\".55\" stroke-width=\"1.4\" stroke-dasharray=\"4 3\"/><path d=\"M14 86L20 80L28 84L36 79L44 86ZM60 86L66 81L74 83L80 78L88 86Z\" fill=\"#2a241c\"/></svg>")
	var fire = ("#7ab8ff" if (k is String and k == "altar") else "#ffae52")
	return ((((((((((((((((((("<svg viewBox=\"0 0 100 90\" aria-hidden=\"true\" class=\"vb-svg\"><ellipse cx=\"50\" cy=\"70\" rx=\"" + J.s((30.0 + (J.n(lv) * 6.0)))) + "\" ry=\"22\" fill=\"") + J.s(fire)) + "\" opacity=\"") + J.mc_toFixed((0.06 + (J.n(lv) * 0.04)), 2.0)) + "\"/><path d=\"") + J.s((V.get("d") if V is Dictionary else J.g(V, "d")))) + "\" fill=\"#17130f\" stroke=\"#000\" stroke-width=\"1\"/><path d=\"") + J.s((V.get("dim") if V is Dictionary else J.g(V, "dim")))) + "\" stroke=\"#3a3127\" stroke-width=\"2\" fill=\"none\"/>") + "<path class=\"vb-lit\" d=\"") + J.s((V.get("lit") if V is Dictionary else J.g(V, "lit")))) + "\" fill=\"") + J.s(fire)) + "\" opacity=\"") + J.mc_toFixed((0.45 + (J.n(lv) * 0.15)), 2.0)) + "\"/>") + ("<path d=\"M68 10C62 2 74-2 68-8\" stroke=\"#a89c84\" stroke-opacity=\".35\" stroke-width=\"4\" fill=\"none\" stroke-linecap=\"round\"/>" if (k is String and k == "forge") else "")) + "</svg>")

static func foldBtn(k = null):
	return ((((((((("<button class=\"fold\" data-a=\"fold\" data-k=\"" + J.s(k)) + "\" aria-expanded=\"") + J.s((not J.t(J.gi((VIEW.get("fold") if VIEW is Dictionary else J.g(VIEW, "fold")), k))))) + "\" aria-label=\"") + ("Show " if J.t(J.gi((VIEW.get("fold") if VIEW is Dictionary else J.g(VIEW, "fold")), k)) else "Hide ")) + J.s(J.gi(FOLD_NAME, k))) + "\">") + ("&#9662;" if J.t(J.gi((VIEW.get("fold") if VIEW is Dictionary else J.g(VIEW, "fold")), k)) else "&#9652;")) + "</button>")

static func foldCls(k = null):
	return (" folded" if J.t(J.gi((VIEW.get("fold") if VIEW is Dictionary else J.g(VIEW, "fold")), k)) else "")

