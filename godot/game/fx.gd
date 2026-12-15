# Translated from src/fx.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_Fx
extends RefCounted

static var FXL = null
static var FXB = null
static var FXS = null
static var HIT_K = null
static var ST_COL = null
static var INT_COL = null

static func _top():
	FXL = {"st": "off", "app": null, "root": null, "tex": null, "live": [], "pool": [], "q": [], "spy": null, "tag": false, "later": null, "col": null, "seed": 3107613.0, "vis": false, "MAX": 300.0, "QMAX": 80.0}
	FXB = {"run": null, "p1": J.new_obj("Set", []), "fell": J.new_obj("Set", []), "loot": null}
	FXS = {"app": null, "root": null, "floor": null, "tex": null, "col": null, "f": J.new_obj("Map", []), "ico": J.new_obj("Map", []), "css": null, "seen": null, "h": 0.0, "W": 0.0, "t": 0.0, "ok": false, "nums": [], "font": ["serif"], "fontH": ["serif"], "rs": false}
	HIT_K = {"strike": 1.0, "mhit": 1.0, "hurt": 1.0, "spear": 1.0, "burst": 1.0, "siphon": 1.0}
	ST_COL = {"poison": 10474618.0, "bleed": 15038314.0, "burn": 15769690.0, "blight": 12170346.0, "frozen": 14673634.0, "chilled": 14673634.0, "cursed": 16747114.0, "sundered": 13666898.0, "hexed": 12100748.0, "hasted": 15255146.0, "shield": 15260872.0}
	INT_COL = {"atk": 15038314.0, "heal": 10474618.0, "abil": 13870669.0, "frozen": 14673634.0}

static func fxReduced():
	var _xs1 = J.exc_save()
	return (not not (J.t(J.g(J.builtin("window"), "matchMedia")) and J.t(J.g(J.fcall(J.get_global("matchMedia"), ["(prefers-reduced-motion: reduce)"]), "matches"))))
	pass
	if J.exc != null:
		var e = J.exc_take()
		return true
		pass
	J.exc_restore(_xs1)

static func fxWeak():
	var _t1 = (J.g(J.builtin("navigator"), "hardwareConcurrency") if J.t((not J.eq(J.typeof_global("navigator"), "undefined"))) else (not J.eq(J.typeof_global("navigator"), "undefined")))
	return J.le((_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 8.0), 4.0)

static func fxAllowed():
	var _xs1 = J.exc_save()
	var _t2 = ((not J.t(fxReduced())) if J.t((not J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm"))))) else (not J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm")))))
	var _t3 = ((not J.eq((L_Scenes.VIEW.get("fx") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fx")), "light")) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	return ((not (J.eq((L_Scenes.VIEW.get("fx") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "fx")), "auto") and J.t(fxWeak()))) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	pass
	if J.exc != null:
		var e = J.exc_take()
		return false
		pass
	J.exc_restore(_xs1)

static func fxRnd():
	var x = (FXL.get("seed") if FXL is Dictionary else J.g(FXL, "seed"))
	x = J.bxor(x, J.shl(x, 13.0))
	x = J.bxor(x, J.ushr(x, 17.0))
	x = J.bxor(x, J.shl(x, 5.0))
	if FXL is Dictionary: FXL["seed"] = J.ushr(x, 0.0)
	else: J.sk(FXL, "seed", J.ushr(x, 0.0))
	return J.div(J.n((FXL.get("seed") if FXL is Dictionary else J.g(FXL, "seed"))), 4294967296.0)

static func fxR(a = null, b = null):
	return J.add(a, ((J.n(b) - J.n(a)) * J.n(fxRnd())))

static func fxe(kind = null, u = null, o = null):
	if J.t((FXL.get("spy") if FXL is Dictionary else J.g(FXL, "spy"))):
		var _xs1 = J.exc_save()
		J.mcall(FXL, "spy", [kind, L_GameRuns.fxKey(u), (o if (o is Array or o is Dictionary or (o and o == o)) else null)])
		pass
		if J.exc != null:
			var e = J.exc_take()
			pass
		J.exc_restore(_xs1)
		pass
	if ((not J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "ready")) or J.ge(J.length_((FXL.get("q") if FXL is Dictionary else J.g(FXL, "q"))), (FXL.get("QMAX") if FXL is Dictionary else J.g(FXL, "QMAX")))):
		return null
		pass
	var k = L_GameRuns.fxKey(u)
	if (k == null):
		return null
		pass
	J.mc_push((FXL.get("q") if FXL is Dictionary else J.g(FXL, "q")), {"kind": kind, "k": k, "o": (o if (o is Array or o is Dictionary or (o and o == o)) else null), "r": fxRect(k)})

static func fxEl(k = null):
	var _xs1 = J.exc_save()
	return (J.mcall(L_UiIcons.app, "querySelector", [(("[data-u=\"" + J.s(k)) + "\"]")]) if (((not J.eq(J.typeof_(L_UiIcons.app), "undefined")) and (L_UiIcons.app is Array or L_UiIcons.app is Dictionary or (L_UiIcons.app and L_UiIcons.app == L_UiIcons.app))) and J.t((L_UiIcons.app.get("querySelector") if L_UiIcons.app is Dictionary else J.g(L_UiIcons.app, "querySelector")))) else null)
	pass
	if J.exc != null:
		var e = J.exc_take()
		return null
		pass
	J.exc_restore(_xs1)

static func fxBox(el = null):
	if (not (el is Array or el is Dictionary or (el and el == el)) or not J.t((el.get("getBoundingClientRect") if el is Dictionary else J.g(el, "getBoundingClientRect")))):
		return null
		pass
	var b = J.mcall(el, "getBoundingClientRect", [])
	return ({"x": (b.get("left") if b is Dictionary else J.g(b, "left")), "y": (b.get("top") if b is Dictionary else J.g(b, "top")), "w": (b.get("width") if b is Dictionary else J.g(b, "width")), "h": (b.get("height") if b is Dictionary else J.g(b, "height"))} if (J.gt((b.get("width") if b is Dictionary else J.g(b, "width")), 0.0) and J.gt((b.get("height") if b is Dictionary else J.g(b, "height")), 0.0)) else null)

static func fxRect(k = null):
	var _t1 = fxStageRect(k)
	return (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else fxBox(fxEl(k)))

static func fxAll(sel = null):
	var _xs1 = J.exc_save()
	var _f2 = func(el = null):
		return fxRect(J.mcall(el, "getAttribute", ["data-u"]))
	return J.mc_filter(J.mc_map(J.call_static("Array", "from", [J.mcall(L_UiIcons.app, "querySelectorAll", [sel])]), _f2), J.builtin("Boolean"))
	pass
	if J.exc != null:
		var e = J.exc_take()
		return []
		pass
	J.exc_restore(_xs1)

static func fxSync():
	var _xs1 = J.exc_save()
	fxBeats()
	pass
	if J.exc != null:
		var e = J.exc_take()
		pass
	J.exc_restore(_xs1)
	var _xs2 = J.exc_save()
	fxSpoils()
	pass
	if J.exc != null:
		var e_1 = J.exc_take()
		pass
	J.exc_restore(_xs2)
	if not J.t(fxAllowed()):
		if (J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "ready") or J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "init")):
			fxDrop()
			pass
		else:
			if J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "loading"):
				if FXL is Dictionary: FXL["st"] = "off"
				else: J.sk(FXL, "st", "off")
				pass
		J.set_len((FXL.get("q") if FXL is Dictionary else J.g(FXL, "q")), 0.0)
		return null
		pass
	if J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "off"):
		fxLoad()
		pass
	else:
		if J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "ready"):
			var _xs3 = J.exc_save()
			fxStage()
			pass
			if J.exc != null:
				var e_2 = J.exc_take()
				pass
			J.exc_restore(_xs3)
			var hit_ = fxFlush()
			var _xs4 = J.exc_save()
			fxStageAfter(hit_)
			pass
			if J.exc != null:
				var e_3 = J.exc_take()
				pass
			J.exc_restore(_xs4)
			pass

static func fxBeats():
	var _t1 = (L_GameData.S if J.t((not J.eq(J.typeof_(L_GameData.S), "undefined"))) else (not J.eq(J.typeof_(L_GameData.S), "undefined")))
	var r = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	if (((not (r is Array or r is Dictionary or (r and r == r)) or J.eq(J.typeof_(L_UiIcons.app), "undefined")) or not (L_UiIcons.app is Array or L_UiIcons.app is Dictionary or (L_UiIcons.app and L_UiIcons.app == L_UiIcons.app))) or not J.t((L_UiIcons.app.get("querySelectorAll") if L_UiIcons.app is Dictionary else J.g(L_UiIcons.app, "querySelectorAll")))):
		return null
		pass
	var fresh = (not J.eq(r, (FXB.get("run") if FXB is Dictionary else J.g(FXB, "run"))))
	var _f2 = func(el = null):
		return J.mcall(el, "getAttribute", ["data-u"])
	var dead = J.new_obj("Set", [J.mc_map(J.call_static("Array", "from", [J.mcall(L_UiIcons.app, "querySelectorAll", [".unit.ally.dead[data-u]"])]), _f2)])
	if (fresh is Array or fresh is Dictionary or (fresh and fresh == fresh)):
		if FXB is Dictionary: FXB["run"] = r
		else: J.sk(FXB, "run", r)
		J.mc_clear((FXB.get("p1") if FXB is Dictionary else J.g(FXB, "p1")))
		pass
	var phase = null
	for e in J.iter(((r.get("enemies") if r is Dictionary else J.g(r, "enemies")) if J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) else [])):
		if J.t((e.get("boss") if e is Dictionary else J.g(e, "boss"))):
			if (J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2"))) and J.mc_has((FXB.get("p1") if FXB is Dictionary else J.g(FXB, "p1")), (e.get("id") if e is Dictionary else J.g(e, "id")))):
				J.mc_delete((FXB.get("p1") if FXB is Dictionary else J.g(FXB, "p1")), (e.get("id") if e is Dictionary else J.g(e, "id")))
				phase = e
				pass
			else:
				if (not J.t((e.get("phase2") if e is Dictionary else J.g(e, "phase2"))) and J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)):
					J.mc_add((FXB.get("p1") if FXB is Dictionary else J.g(FXB, "p1")), (e.get("id") if e is Dictionary else J.g(e, "id")))
					pass
			pass
		pass
	var _f3 = func(k = null):
		return ((not J.mc_has((FXB.get("fell") if FXB is Dictionary else J.g(FXB, "fell")), k)) if J.t((not (k is String and k == "p"))) else (not (k is String and k == "p")))
	var fell = ([] if (fresh is Array or fresh is Dictionary or (fresh and fresh == fresh)) else J.mc_filter(J.concat_all([J.to_array(dead)]), _f3))
	if FXB is Dictionary: FXB["fell"] = dead
	else: J.sk(FXB, "fell", dead)
	if J.t((float(fell.size()) if fell is Array else J.length_(fell))):
		J.fcall(L_Scenes.sfx, ["crumble"])
		pass
	if not J.t(fxAllowed()):
		return null
		pass
	var _f4 = func(k_1 = null):
		var el_1 = fxEl(k_1)
		if (el_1 is Array or el_1 is Dictionary or (el_1 and el_1 == el_1)):
			J.mc_add((el_1.get("classList") if el_1 is Dictionary else J.g(el_1, "classList")), "crumble")
			pass
	J.mc_forEach(fell, _f4)
	if not (phase is Array or phase is Dictionary or (phase and phase == phase)):
		return null
		pass
	var w = J.mcall(L_UiIcons.app, "querySelector", [".main > .win"])
	if (w is Array or w is Dictionary or (w and w == w)):
		J.mcall((w.get("classList") if w is Dictionary else J.g(w, "classList")), "remove", ["shake"])
		(w.get("offsetWidth") if w is Dictionary else J.g(w, "offsetWidth"))
		J.mc_add((w.get("classList") if w is Dictionary else J.g(w, "classList")), "shake")
		pass
	if (J.t(J.g(J.builtin("document"), "body")) and J.t(J.g(J.builtin("document"), "createElement"))):
		var d = J.call_static("document", "createElement", ["div"])
		if d is Dictionary: d["className"] = "fx-dim"
		else: J.sk(d, "className", "fx-dim")
		J.mcall(d, "setAttribute", ["aria-hidden", "true"])
		J.mcall(J.g(J.builtin("document"), "body"), "appendChild", [d])
		var _f5 = func():
			return J.mcall(d, "remove", [])
		J.fcall(J.get_global("setTimeout"), [_f5, 800.0])
		pass
	if (J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "ready") and J.lt(J.length_((FXL.get("q") if FXL is Dictionary else J.g(FXL, "q"))), (FXL.get("QMAX") if FXL is Dictionary else J.g(FXL, "QMAX")))):
		var k_2 = L_GameRuns.fxKey(phase)
		J.mc_push((FXL.get("q") if FXL is Dictionary else J.g(FXL, "q")), {"kind": "boss", "k": k_2, "o": null, "r": fxRect(k_2)})
		pass

static func fxSpoils():
	var _t1 = (L_UiIcons.app if J.t((not J.eq(J.typeof_(L_UiIcons.app), "undefined"))) else (not J.eq(J.typeof_(L_UiIcons.app), "undefined")))
	var el = (J.mcall(L_UiIcons.app, "querySelector", [".loot-fly"]) if J.t(((L_UiIcons.app.get("querySelector") if L_UiIcons.app is Dictionary else J.g(L_UiIcons.app, "querySelector")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((L_UiIcons.app.get("querySelector") if L_UiIcons.app is Dictionary else J.g(L_UiIcons.app, "querySelector")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	if ((not (el is Array or el is Dictionary or (el and el == el)) or not J.t(fxAllowed())) or J.t(J.mcall((el.get("classList") if el is Dictionary else J.g(el, "classList")), "contains", ["go"]))):
		return null
		pass
	var k = J.mcall(el, "getAttribute", ["data-k"])
	if J.eq(k, (FXB.get("loot") if FXB is Dictionary else J.g(FXB, "loot"))):
		J.mc_add((el.get("classList") if el is Dictionary else J.g(el, "classList")), "done")
		return null
		pass
	if FXB is Dictionary: FXB["loot"] = k
	else: J.sk(FXB, "loot", k)
	var bag = fxBox(J.mcall(el, "querySelector", [".lf-bag"]))
	var its = J.call_static("Array", "from", [J.mcall(el, "querySelectorAll", [".lf-i"])])
	var _f2 = func(i = null, n = null):
		var b = fxBox(i)
		if ((b is Array or b is Dictionary or (b and b == b)) and (bag is Array or bag is Dictionary or (bag and bag == bag))):
			J.mcall((i.get("style") if i is Dictionary else J.g(i, "style")), "setProperty", ["--dx", (J.s(((J.n(J.add((bag.get("x") if bag is Dictionary else J.g(bag, "x")), J.div(J.n((bag.get("w") if bag is Dictionary else J.g(bag, "w"))), 2.0))) - J.n((b.get("x") if b is Dictionary else J.g(b, "x")))) - J.div(J.n((b.get("w") if b is Dictionary else J.g(b, "w"))), 2.0))) + "px")])
			J.mcall((i.get("style") if i is Dictionary else J.g(i, "style")), "setProperty", ["--dy", (J.s(((J.n(J.add((bag.get("y") if bag is Dictionary else J.g(bag, "y")), J.div(J.n((bag.get("h") if bag is Dictionary else J.g(bag, "h"))), 2.0))) - J.n((b.get("y") if b is Dictionary else J.g(b, "y")))) - J.div(J.n((b.get("h") if b is Dictionary else J.g(b, "h"))), 2.0))) + "px")])
			pass
		J.mcall((i.get("style") if i is Dictionary else J.g(i, "style")), "setProperty", ["--d", (J.s((J.n(n) * 90.0)) + "ms")])
	J.mc_forEach(its, _f2)
	J.mcall((el.get("style") if el is Dictionary else J.g(el, "style")), "setProperty", ["--e", (J.s((((float(its.size()) if its is Array else J.length_(its)) * 90.0) + 1350.0)) + "ms")])
	J.mc_add((el.get("classList") if el is Dictionary else J.g(el, "classList")), "go")
	var g = J.mcall(el, "querySelector", [".gold-up"])
	var n_1 = (J.n(J.mcall(g, "getAttribute", ["data-n"])) if (g is Array or g is Dictionary or (g and g == g)) else 0.0)
	if (J.gt(n_1, 0.0) and J.t(J.g(J.builtin("window"), "requestAnimationFrame"))):
		var t0 = J.call_static("performance", "now", [])
		var f = [null]
		var _f3 = func(t = null):
			var q = J.m_min_v([1.0, J.div((J.n(t) - J.n(t0)), 800.0)])
			if g is Dictionary: g["textContent"] = J.mc_toLocaleString(J.m_round((J.n(n_1) * (1.0 - ((1.0 - J.n(q)) * (1.0 - J.n(q)))))))
			else: J.sk(g, "textContent", J.mc_toLocaleString(J.m_round((J.n(n_1) * (1.0 - ((1.0 - J.n(q)) * (1.0 - J.n(q))))))))
			if (J.lt(q, 1.0) and J.t((g.get("isConnected") if g is Dictionary else J.g(g, "isConnected")))):
				J.fcall(J.get_global("requestAnimationFrame"), [f[0]])
				pass
		f[0] = _f3
		if g is Dictionary: g["textContent"] = "0"
		else: J.sk(g, "textContent", "0")
		J.fcall(J.get_global("requestAnimationFrame"), [f[0]])
		pass

static func fxLoad():
	if (J.eq(J.typeof_global("document"), "undefined") or (not J.eq(J.typeof_(J.g(J.builtin("document"), "createElement")), "function"))):
		return null
		pass
	if J.t(J.g(J.builtin("window"), "PIXI")):
		fxInit()
		return null
		pass
	var host = (J.g(J.builtin("document"), "head") if J.t(J.g(J.builtin("document"), "head")) else J.g(J.builtin("document"), "body"))
	if (not (host is Array or host is Dictionary or (host and host == host)) or (not J.eq(J.typeof_((host.get("appendChild") if host is Dictionary else J.g(host, "appendChild"))), "function"))):
		return null
		pass
	if FXL is Dictionary: FXL["st"] = "loading"
	else: J.sk(FXL, "st", "loading")
	if J.t((FXL.get("tag") if FXL is Dictionary else J.g(FXL, "tag"))):
		return null
		pass
	var _f1 = func():
		if ((not J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "loading")) or J.t((FXL.get("tag") if FXL is Dictionary else J.g(FXL, "tag")))):
			return null
			pass
		var _xs2 = J.exc_save()
		var s = J.call_static("document", "createElement", ["script"])
		pass
		if J.exc == null:
			if s is Dictionary: s["src"] = "lib/pixi.min.js"
			else: J.sk(s, "src", "lib/pixi.min.js")
			pass
			if J.exc == null:
				if s is Dictionary: s["async"] = true
				else: J.sk(s, "async", true)
				pass
				if J.exc == null:
					var _f3 = func():
						if (not J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "loading")):
							return null
							pass
						if J.t(J.g(J.builtin("window"), "PIXI")):
							fxInit()
							pass
						else:
							fxFail("PixiJS did not define PIXI")
							pass
					if s is Dictionary: s["onload"] = _f3
					else: J.sk(s, "onload", _f3)
					pass
					if J.exc == null:
						var _f4 = func():
							return fxFail("lib/pixi.min.js could not be loaded")
						if s is Dictionary: s["onerror"] = _f4
						else: J.sk(s, "onerror", _f4)
						pass
						if J.exc == null:
							if FXL is Dictionary: FXL["tag"] = true
							else: J.sk(FXL, "tag", true)
							pass
							if J.exc == null:
								J.mcall(host, "appendChild", [s])
								pass
		if J.exc != null:
			var e = J.exc_take()
			fxFail(((e.get("message") if e is Dictionary else J.g(e, "message")) if (e is Array or e is Dictionary or (e and e == e)) else e))
			pass
		J.exc_restore(_xs2)
	J.fcall(((FXL.get("later") if FXL is Dictionary else J.g(FXL, "later")) if J.t((FXL.get("later") if FXL is Dictionary else J.g(FXL, "later"))) else J.get_global("setTimeout")), [_f1, 0.0])

static func fxFail(why = null):
	if FXL is Dictionary: FXL["st"] = "failed"
	else: J.sk(FXL, "st", "failed")
	J.set_len((FXL.get("q") if FXL is Dictionary else J.g(FXL, "q")), 0.0)
	var _xs1 = J.exc_save()
	J.call_static("console", "info", [(("Battle effects are off: " + J.s((why if (why is Array or why is Dictionary or (why and why == why)) else "unavailable"))) + ". The game plays the same without them.")])
	pass
	if J.exc != null:
		var e = J.exc_take()
		pass
	J.exc_restore(_xs1)

static func fxInit():
	if FXL is Dictionary: FXL["st"] = "init"
	else: J.sk(FXL, "st", "init")
	var _xs1 = J.exc_save()
	if (J.eq(J.typeof_(J.g(J.builtin("PIXI"), "isWebGLSupported")), "function") and not J.t(J.call_static("PIXI", "isWebGLSupported", []))):
		return fxFail("WebGL is not available")
		pass
	pass
	if J.exc == null:
		var a = J.new_call(J.g(J.builtin("PIXI"), "Application"), [])
		pass
		if J.exc == null:
			J.mcall(a, "init", [{"backgroundAlpha": 0.0, "antialias": false, "resolution": J.m_min_v([(J.g(J.builtin("window"), "devicePixelRatio") if J.t(J.g(J.builtin("window"), "devicePixelRatio")) else 1.0), 2.0]), "autoDensity": true, "resizeTo": J.builtin("window"), "autoStart": false, "sharedTicker": false, "preference": "webgl", "powerPreference": "low-power", "hello": false}])
			pass
			if J.exc == null:
				if ((not J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "init")) or not J.t(fxAllowed())):
					J.mcall(a, "destroy", [{"removeView": true}, {"children": true}])
					if J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "init"):
						if FXL is Dictionary: FXL["st"] = "off"
						else: J.sk(FXL, "st", "off")
						pass
					return null
					pass
				pass
				if J.exc == null:
					J.mcall((a.get("ticker") if a is Dictionary else J.g(a, "ticker")), "stop", [])
					pass
					if J.exc == null:
						var cv = (a.get("canvas") if a is Dictionary else J.g(a, "canvas"))
						pass
						if J.exc == null:
							if cv is Dictionary: cv["id"] = "fxl"
							else: J.sk(cv, "id", "fxl")
							pass
							if J.exc == null:
								J.mcall(cv, "setAttribute", ["aria-hidden", "true"])
								pass
								if J.exc == null:
									J.mcall(cv, "setAttribute", ["tabindex", "-1"])
									pass
									if J.exc == null:
										var _t2 = J.call_static("document", "querySelector", [".wrap"])
										J.mcall((_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else J.g(J.builtin("document"), "body")), "appendChild", [cv])
										pass
										if J.exc == null:
											if FXL is Dictionary: FXL["app"] = a
											else: J.sk(FXL, "app", a)
											pass
											if J.exc == null:
												if FXL is Dictionary: FXL["root"] = J.new_call(J.g(J.builtin("PIXI"), "Container"), [])
												else: J.sk(FXL, "root", J.new_call(J.g(J.builtin("PIXI"), "Container"), []))
												pass
												if J.exc == null:
													J.mcall((a.get("stage") if a is Dictionary else J.g(a, "stage")), "addChild", [(FXL.get("root") if FXL is Dictionary else J.g(FXL, "root"))])
													pass
													if J.exc == null:
														if FXL is Dictionary: FXL["tex"] = fxTextures((a.get("renderer") if a is Dictionary else J.g(a, "renderer")))
														else: J.sk(FXL, "tex", fxTextures((a.get("renderer") if a is Dictionary else J.g(a, "renderer"))))
														pass
														if J.exc == null:
															if FXL is Dictionary: FXL["col"] = fxColours()
															else: J.sk(FXL, "col", fxColours())
															pass
															if J.exc == null:
																J.mc_add((a.get("ticker") if a is Dictionary else J.g(a, "ticker")), J.fv(fxStep))
																pass
																if J.exc == null:
																	if not J.t((FXL.get("vis") if FXL is Dictionary else J.g(FXL, "vis"))):
																		if FXL is Dictionary: FXL["vis"] = true
																		else: J.sk(FXL, "vis", true)
																		var _f3 = func():
																			if J.t(J.g(J.builtin("document"), "hidden")):
																				fxClear()
																				pass
																			else:
																				if (J.t((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app"))) and J.t(J.g(J.g((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app")), "canvas"), "isConnected"))):
																					J.mcall(J.g((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app")), "ticker"), "start", [])
																					pass
																		J.call_static("document", "addEventListener", ["visibilitychange", _f3])
																		pass
																	pass
																	if J.exc == null:
																		if FXL is Dictionary: FXL["st"] = "ready"
																		else: J.sk(FXL, "st", "ready")
																		pass
																		if J.exc == null:
																			fxStageInit()
																			pass
	if J.exc != null:
		var e = J.exc_take()
		fxFail(((e.get("message") if e is Dictionary else J.g(e, "message")) if (e is Array or e is Dictionary or (e and e == e)) else e))
		pass
	J.exc_restore(_xs1)

static func fxDrop():
	var a = (FXL.get("app") if FXL is Dictionary else J.g(FXL, "app"))
	fxClear()
	if FXL is Dictionary: FXL["st"] = "off"
	else: J.sk(FXL, "st", "off")
	if FXL is Dictionary: FXL["app"] = null
	else: J.sk(FXL, "app", null)
	if FXL is Dictionary: FXL["root"] = null
	else: J.sk(FXL, "root", null)
	if FXL is Dictionary: FXL["pool"] = []
	else: J.sk(FXL, "pool", [])
	fxStageDrop()
	if not (a is Array or a is Dictionary or (a and a == a)):
		return null
		pass
	var _xs1 = J.exc_save()
	for k in J.keys((FXL.get("tex") if FXL is Dictionary else J.g(FXL, "tex"))):
		J.mcall(J.gi((FXL.get("tex") if FXL is Dictionary else J.g(FXL, "tex")), k), "destroy", [true])
		pass
	pass
	if J.exc != null:
		var e = J.exc_take()
		pass
	J.exc_restore(_xs1)
	if FXL is Dictionary: FXL["tex"] = null
	else: J.sk(FXL, "tex", null)
	var _xs2 = J.exc_save()
	J.mcall((a.get("ticker") if a is Dictionary else J.g(a, "ticker")), "remove", [J.fv(fxStep)])
	pass
	if J.exc == null:
		J.mcall(a, "destroy", [{"removeView": true}, {"children": true}])
		pass
	if J.exc != null:
		var e_1 = J.exc_take()
		pass
	J.exc_restore(_xs2)

static func fxClear():
	J.set_len((FXL.get("q") if FXL is Dictionary else J.g(FXL, "q")), 0.0)
	for p in J.iter((FXL.get("live") if FXL is Dictionary else J.g(FXL, "live"))):
		fxFree(p)
		pass
	J.set_len((FXL.get("live") if FXL is Dictionary else J.g(FXL, "live")), 0.0)
	var a = (FXL.get("app") if FXL is Dictionary else J.g(FXL, "app"))
	if (a is Array or a is Dictionary or (a and a == a)):
		var _xs1 = J.exc_save()
		J.mcall(a, "render", [])
		pass
		if J.exc == null:
			J.mcall((a.get("ticker") if a is Dictionary else J.g(a, "ticker")), "stop", [])
			pass
		if J.exc != null:
			var e = J.exc_take()
			pass
		J.exc_restore(_xs1)
		pass
	if J.t((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app"))):
		var _xs2 = J.exc_save()
		J.mcall(J.g((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app")), "ticker"), "stop", [])
		pass
		if J.exc != null:
			var e_1 = J.exc_take()
			pass
		J.exc_restore(_xs2)
		pass

static func fxTextures(rd = null):
	var _f1 = func():
		return J.new_call(J.g(J.builtin("PIXI"), "Graphics"), [])
	var G_ = _f1
	var _f2 = func(g = null):
		var t = J.mcall(rd, "generateTexture", [{"target": g, "resolution": 2.0}])
		J.mcall(g, "destroy", [])
		return t
	var T_ = _f2
	var dot = J.fcall(G_, [])
	var i = 8.0
	var _first3 = true
	while true:
		if not _first3:
			i = J.n(i) + -1.0
			pass
		_first3 = false
		if not (J.ge(i, 1.0)):
			break
		J.mc_fill(J.mcall(dot, "circle", [0.0, 0.0, J.div((16.0 * J.n(i)), 8.0)]), {"color": 16777215.0, "alpha": 0.13})
		pass
	var core = J.mc_fill(J.mcall(J.fcall(G_, []), "circle", [0.0, 0.0, 4.0]), 16777215.0)
	var chip = J.mc_fill(J.mcall(J.fcall(G_, []), "poly", [[0.0, 0.0, 6.0, 1.5, 8.0, 6.0, 3.0, 8.5, (-1.5), 4.5]]), 16777215.0)
	var streak = J.mc_fill(J.mcall(J.mc_fill(J.mcall(J.fcall(G_, []), "poly", [[0.0, 6.0, 40.0, 0.0, 96.0, 4.0, 100.0, 6.0, 96.0, 8.0, 40.0, 12.0]]), {"color": 16777215.0, "alpha": 0.3}), "poly", [[4.0, 6.0, 40.0, 2.5, 96.0, 5.2, 100.0, 6.0, 96.0, 6.8, 40.0, 9.5]]), 16777215.0)
	var ring = J.mcall(J.mcall(J.mcall(J.mcall(J.fcall(G_, []), "circle", [0.0, 0.0, 30.0]), "stroke", [{"width": 8.0, "color": 16777215.0, "alpha": 0.18}]), "circle", [0.0, 0.0, 30.0]), "stroke", [{"width": 2.5, "color": 16777215.0, "alpha": 0.9}])
	return {"dot": J.fcall(T_, [dot]), "core": J.fcall(T_, [core]), "chip": J.fcall(T_, [chip]), "streak": J.fcall(T_, [streak]), "ring": J.fcall(T_, [ring])}

static func fxColours():
	var _f1 = func(v = null, d = null):
		v = J.mc_trim(J.s((v if (v is Array or v is Dictionary or (v and v == v)) else "")))
		return (J.parse_int(J.mc_slice(v, 1.0), 16.0) if J.mc_test(_RE0, v) else d)
	var hex = _f1
	var cs = [null]
	cs[0] = null
	var _xs2 = J.exc_save()
	cs[0] = J.fcall(J.get_global("getComputedStyle"), [J.g(J.builtin("document"), "documentElement")])
	pass
	if J.exc != null:
		var e = J.exc_take()
		pass
	J.exc_restore(_xs2)
	var _f3 = func(n = null, d_1 = null):
		return (J.fcall(hex, [J.mcall(cs[0], "getPropertyValue", [n]), d_1]) if J.t(cs[0]) else d_1)
	var g = _f3
	return {"bone": J.fcall(g, ["--bone", 15261382.0]), "ash": J.fcall(g, ["--mute", 10129281.0]), "ember": J.fcall(g, ["--ember", 14715452.0]), "soul": J.fcall(g, ["--soul", 9426026.0]), "blood": J.fcall(g, ["--blood", 12073514.0]), "gold": J.fcall(g, ["--gold", 13870669.0]), "ward": J.fcall(g, ["--ward", 14537656.0]), "soot": 1840144.0}

static func fxFree(p = null):
	var s = (p.get("s") if p is Dictionary else J.g(p, "s"))
	if s is Dictionary: s["visible"] = false
	else: J.sk(s, "visible", false)
	if J.t((s.get("parent") if s is Dictionary else J.g(s, "parent"))):
		J.mcall((s.get("parent") if s is Dictionary else J.g(s, "parent")), "removeChild", [s])
		pass
	J.mc_push((FXL.get("pool") if FXL is Dictionary else J.g(FXL, "pool")), s)

static func fxP(o = null):
	var L_ = (FXL.get("live") if FXL is Dictionary else J.g(FXL, "live"))
	if J.ge((float(L_.size()) if L_ is Array else J.length_(L_)), (FXL.get("MAX") if FXL is Dictionary else J.g(FXL, "MAX"))):
		fxFree(J.mc_shift(L_))
		pass
	var _t1 = J.mc_pop((FXL.get("pool") if FXL is Dictionary else J.g(FXL, "pool")))
	var s = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else J.new_call(J.g(J.builtin("PIXI"), "Sprite"), []))
	if s is Dictionary: s["texture"] = J.gi((FXL.get("tex") if FXL is Dictionary else J.g(FXL, "tex")), (o.get("tex") if o is Dictionary else J.g(o, "tex")))
	else: J.sk(s, "texture", J.gi((FXL.get("tex") if FXL is Dictionary else J.g(FXL, "tex")), (o.get("tex") if o is Dictionary else J.g(o, "tex"))))
	J.mc_set((s.get("anchor") if s is Dictionary else J.g(s, "anchor")), 0.5)
	if s is Dictionary: s["tint"] = (o.get("tint") if o is Dictionary else J.g(o, "tint"))
	else: J.sk(s, "tint", (o.get("tint") if o is Dictionary else J.g(o, "tint")))
	if s is Dictionary: s["blendMode"] = ("add" if J.t((o.get("add") if o is Dictionary else J.g(o, "add"))) else "normal")
	else: J.sk(s, "blendMode", ("add" if J.t((o.get("add") if o is Dictionary else J.g(o, "add"))) else "normal"))
	if s is Dictionary: s["visible"] = false
	else: J.sk(s, "visible", false)
	if s is Dictionary: s["alpha"] = 0.0
	else: J.sk(s, "alpha", 0.0)
	J.mcall((FXL.get("root") if FXL is Dictionary else J.g(FXL, "root")), "addChild", [s])
	var sx0 = (1.0 if ((o.get("sx0") if o is Dictionary else J.g(o, "sx0")) == null) else (o.get("sx0") if o is Dictionary else J.g(o, "sx0")))
	var sy0 = (sx0 if ((o.get("sy0") if o is Dictionary else J.g(o, "sy0")) == null) else (o.get("sy0") if o is Dictionary else J.g(o, "sy0")))
	var p = {"s": s, "x": (o.get("x") if o is Dictionary else J.g(o, "x")), "y": (o.get("y") if o is Dictionary else J.g(o, "y")), "vx": ((o.get("vx") if o is Dictionary else J.g(o, "vx")) if J.t((o.get("vx") if o is Dictionary else J.g(o, "vx"))) else 0.0), "vy": ((o.get("vy") if o is Dictionary else J.g(o, "vy")) if J.t((o.get("vy") if o is Dictionary else J.g(o, "vy"))) else 0.0), "g": ((o.get("g") if o is Dictionary else J.g(o, "g")) if J.t((o.get("g") if o is Dictionary else J.g(o, "g"))) else 0.0), "age": (-J.n(((o.get("delay") if o is Dictionary else J.g(o, "delay")) if J.t((o.get("delay") if o is Dictionary else J.g(o, "delay"))) else 0.0))), "life": (o.get("life") if o is Dictionary else J.g(o, "life")), "a0": (1.0 if ((o.get("a0") if o is Dictionary else J.g(o, "a0")) == null) else (o.get("a0") if o is Dictionary else J.g(o, "a0"))), "a1": ((o.get("a1") if o is Dictionary else J.g(o, "a1")) if J.t((o.get("a1") if o is Dictionary else J.g(o, "a1"))) else 0.0), "sx0": sx0, "sy0": sy0, "sx1": (sx0 if ((o.get("sx1") if o is Dictionary else J.g(o, "sx1")) == null) else (o.get("sx1") if o is Dictionary else J.g(o, "sx1"))), "sy1": ((sy0 if ((o.get("sx1") if o is Dictionary else J.g(o, "sx1")) == null) else (J.n((o.get("sx1") if o is Dictionary else J.g(o, "sx1"))) * J.div(J.n(sy0), J.n(sx0)))) if ((o.get("sy1") if o is Dictionary else J.g(o, "sy1")) == null) else (o.get("sy1") if o is Dictionary else J.g(o, "sy1"))), "rot": ((o.get("rot") if o is Dictionary else J.g(o, "rot")) if J.t((o.get("rot") if o is Dictionary else J.g(o, "rot"))) else 0.0), "vr": ((o.get("vr") if o is Dictionary else J.g(o, "vr")) if J.t((o.get("vr") if o is Dictionary else J.g(o, "vr"))) else 0.0), "fi": ((o.get("fi") if o is Dictionary else J.g(o, "fi")) if J.t((o.get("fi") if o is Dictionary else J.g(o, "fi"))) else 0.0), "path": ((o.get("path") if o is Dictionary else J.g(o, "path")) if J.t((o.get("path") if o is Dictionary else J.g(o, "path"))) else null)}
	J.mc_push(L_, p)
	return p

static func fxStep(tk = null):
	var dt = J.m_min_v([50.0, (tk.get("deltaMS") if tk is Dictionary else J.g(tk, "deltaMS"))])
	var L_ = (FXL.get("live") if FXL is Dictionary else J.g(FXL, "live"))
	var i = ((float(L_.size()) if L_ is Array else J.length_(L_)) - 1.0)
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + -1.0
			pass
		_first1 = false
		if not (J.ge(i, 0.0)):
			break
		var p = J.gi(L_, i)
		var s = (p.get("s") if p is Dictionary else J.g(p, "s"))
		var _o2 = p
		var _t3 = J.add((_o2.get("age") if _o2 is Dictionary else J.g(_o2, "age")), dt)
		if _o2 is Dictionary: _o2["age"] = _t3
		else: J.sk(_o2, "age", _t3)
		if J.lt((p.get("age") if p is Dictionary else J.g(p, "age")), 0.0):
			continue
			pass
		var k = J.div(J.n((p.get("age") if p is Dictionary else J.g(p, "age"))), J.n((p.get("life") if p is Dictionary else J.g(p, "life"))))
		if J.ge(k, 1.0):
			fxFree(p)
			J.mc_splice(L_, i, 1.0)
			continue
			pass
		if J.t((p.get("path") if p is Dictionary else J.g(p, "path"))):
			var P_ = (p.get("path") if p is Dictionary else J.g(p, "path"))
			var e = (((2.0 * J.n(k)) * J.n(k)) if J.lt(k, 0.5) else (1.0 - J.div(J.m_pow((((-2.0) * J.n(k)) + 2.0), 2.0), 2.0)))
			var u = (1.0 - J.n(e))
			if p is Dictionary: p["x"] = ((((J.n(u) * J.n(u)) * J.n((P_[0] if P_ is Array and P_.size() > 0 else J.gi(P_, 0.0)))) + (((2.0 * J.n(u)) * J.n(e)) * J.n((P_[2] if P_ is Array and P_.size() > 2 else J.gi(P_, 2.0))))) + ((J.n(e) * J.n(e)) * J.n((P_[4] if P_ is Array and P_.size() > 4 else J.gi(P_, 4.0)))))
			else: J.sk(p, "x", ((((J.n(u) * J.n(u)) * J.n((P_[0] if P_ is Array and P_.size() > 0 else J.gi(P_, 0.0)))) + (((2.0 * J.n(u)) * J.n(e)) * J.n((P_[2] if P_ is Array and P_.size() > 2 else J.gi(P_, 2.0))))) + ((J.n(e) * J.n(e)) * J.n((P_[4] if P_ is Array and P_.size() > 4 else J.gi(P_, 4.0))))))
			if p is Dictionary: p["y"] = ((((J.n(u) * J.n(u)) * J.n((P_[1] if P_ is Array and P_.size() > 1 else J.gi(P_, 1.0)))) + (((2.0 * J.n(u)) * J.n(e)) * J.n((P_[3] if P_ is Array and P_.size() > 3 else J.gi(P_, 3.0))))) + ((J.n(e) * J.n(e)) * J.n((P_[5] if P_ is Array and P_.size() > 5 else J.gi(P_, 5.0)))))
			else: J.sk(p, "y", ((((J.n(u) * J.n(u)) * J.n((P_[1] if P_ is Array and P_.size() > 1 else J.gi(P_, 1.0)))) + (((2.0 * J.n(u)) * J.n(e)) * J.n((P_[3] if P_ is Array and P_.size() > 3 else J.gi(P_, 3.0))))) + ((J.n(e) * J.n(e)) * J.n((P_[5] if P_ is Array and P_.size() > 5 else J.gi(P_, 5.0))))))
			pass
		else:
			var _o4 = p
			var _t5 = J.add((_o4.get("vy") if _o4 is Dictionary else J.g(_o4, "vy")), (J.n((p.get("g") if p is Dictionary else J.g(p, "g"))) * J.n(dt)))
			if _o4 is Dictionary: _o4["vy"] = _t5
			else: J.sk(_o4, "vy", _t5)
			var _o6 = p
			var _t7 = J.add((_o6.get("x") if _o6 is Dictionary else J.g(_o6, "x")), (J.n((p.get("vx") if p is Dictionary else J.g(p, "vx"))) * J.n(dt)))
			if _o6 is Dictionary: _o6["x"] = _t7
			else: J.sk(_o6, "x", _t7)
			var _o8 = p
			var _t9 = J.add((_o8.get("y") if _o8 is Dictionary else J.g(_o8, "y")), (J.n((p.get("vy") if p is Dictionary else J.g(p, "vy"))) * J.n(dt)))
			if _o8 is Dictionary: _o8["y"] = _t9
			else: J.sk(_o8, "y", _t9)
			pass
		var _o10 = p
		var _t11 = J.add((_o10.get("rot") if _o10 is Dictionary else J.g(_o10, "rot")), (J.n((p.get("vr") if p is Dictionary else J.g(p, "vr"))) * J.n(dt)))
		if _o10 is Dictionary: _o10["rot"] = _t11
		else: J.sk(_o10, "rot", _t11)
		var eo = (1.0 - ((1.0 - J.n(k)) * (1.0 - J.n(k))))
		if s is Dictionary: s["visible"] = true
		else: J.sk(s, "visible", true)
		if s is Dictionary: s["x"] = (p.get("x") if p is Dictionary else J.g(p, "x"))
		else: J.sk(s, "x", (p.get("x") if p is Dictionary else J.g(p, "x")))
		if s is Dictionary: s["y"] = (p.get("y") if p is Dictionary else J.g(p, "y"))
		else: J.sk(s, "y", (p.get("y") if p is Dictionary else J.g(p, "y")))
		if s is Dictionary: s["rotation"] = (p.get("rot") if p is Dictionary else J.g(p, "rot"))
		else: J.sk(s, "rotation", (p.get("rot") if p is Dictionary else J.g(p, "rot")))
		J.mc_set((s.get("scale") if s is Dictionary else J.g(s, "scale")), J.add((p.get("sx0") if p is Dictionary else J.g(p, "sx0")), ((J.n((p.get("sx1") if p is Dictionary else J.g(p, "sx1"))) - J.n((p.get("sx0") if p is Dictionary else J.g(p, "sx0")))) * J.n(eo))), J.add((p.get("sy0") if p is Dictionary else J.g(p, "sy0")), ((J.n((p.get("sy1") if p is Dictionary else J.g(p, "sy1"))) - J.n((p.get("sy0") if p is Dictionary else J.g(p, "sy0")))) * J.n(eo))))
		if s is Dictionary: s["alpha"] = (J.n(J.add((p.get("a0") if p is Dictionary else J.g(p, "a0")), ((J.n((p.get("a1") if p is Dictionary else J.g(p, "a1"))) - J.n((p.get("a0") if p is Dictionary else J.g(p, "a0")))) * J.n(k)))) * (J.div(J.n(k), J.n((p.get("fi") if p is Dictionary else J.g(p, "fi")))) if (J.t((p.get("fi") if p is Dictionary else J.g(p, "fi"))) and J.lt(k, (p.get("fi") if p is Dictionary else J.g(p, "fi")))) else 1.0))
		else: J.sk(s, "alpha", (J.n(J.add((p.get("a0") if p is Dictionary else J.g(p, "a0")), ((J.n((p.get("a1") if p is Dictionary else J.g(p, "a1"))) - J.n((p.get("a0") if p is Dictionary else J.g(p, "a0")))) * J.n(k)))) * (J.div(J.n(k), J.n((p.get("fi") if p is Dictionary else J.g(p, "fi")))) if (J.t((p.get("fi") if p is Dictionary else J.g(p, "fi"))) and J.lt(k, (p.get("fi") if p is Dictionary else J.g(p, "fi")))) else 1.0)))
		pass
	if not J.t((float(L_.size()) if L_ is Array else J.length_(L_))):
		var _xs12 = J.exc_save()
		J.mcall((FXL.get("app") if FXL is Dictionary else J.g(FXL, "app")), "render", [])
		pass
		if J.exc != null:
			var e_1 = J.exc_take()
			pass
		J.exc_restore(_xs12)
		J.mcall(J.g((FXL.get("app") if FXL is Dictionary else J.g(FXL, "app")), "ticker"), "stop", [])
		pass

static func fxGo():
	var a = (FXL.get("app") if FXL is Dictionary else J.g(FXL, "app"))
	if (((a is Array or a is Dictionary or (a and a == a)) and J.t(J.length_((FXL.get("live") if FXL is Dictionary else J.g(FXL, "live"))))) and not J.t(J.g((a.get("ticker") if a is Dictionary else J.g(a, "ticker")), "started"))):
		J.mcall((a.get("ticker") if a is Dictionary else J.g(a, "ticker")), "start", [])
		pass

static func fxC(r = null):
	return {"x": J.add((r.get("x") if r is Dictionary else J.g(r, "x")), J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 2.0)), "y": J.add((r.get("y") if r is Dictionary else J.g(r, "y")), J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 2.0))}

static func fxChips(c = null, n = null, t = null, col = null, big = null):
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, n)):
			break
		var a = fxR((-PI), 0.0)
		var v = (J.n(fxR(0.08, 0.22)) * (1.4 if (big is Array or big is Dictionary or (big and big == big)) else 1.0))
		fxP({"tex": "chip", "x": J.add((c.get("x") if c is Dictionary else J.g(c, "x")), fxR((-6.0), 6.0)), "y": J.add((c.get("y") if c is Dictionary else J.g(c, "y")), fxR((-6.0), 6.0)), "vx": (J.m_cos(a) * J.n(v)), "vy": (J.m_sin(a) * J.n(v)), "g": 0.0009, "life": fxR(380.0, 620.0), "delay": t, "tint": ((col.get("ash") if col is Dictionary else J.g(col, "ash")) if J.eq(J.mod(i, 3.0), 0.0) else (J.g(col, "gold") if (J.eq(J.mod(i, 5.0), 4.0) and (big is Array or big is Dictionary or (big and big == big))) else (col.get("bone") if col is Dictionary else J.g(col, "bone")))), "sx0": (J.n(fxR(0.6, 1.1)) * (1.3 if (big is Array or big is Dictionary or (big and big == big)) else 1.0)), "rot": fxR(0.0, 6.3), "vr": fxR((-0.02), 0.02), "a0": 0.9})
		pass

static func fxSlash(r = null, t = null, col = null, crit = null):
	var c = fxC(r)
	var len_ = J.div((J.m_min_v([(r.get("w") if r is Dictionary else J.g(r, "w")), (r.get("h") if r is Dictionary else J.g(r, "h"))]) * (1.25 if (crit is Array or crit is Dictionary or (crit and crit == crit)) else 1.0)), 100.0)
	fxP({"tex": "streak", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "rot": (-0.75), "sx0": (J.n(len_) * 0.25), "sx1": len_, "sy0": (1.1 if (crit is Array or crit is Dictionary or (crit and crit == crit)) else 0.8), "sy1": (0.7 if (crit is Array or crit is Dictionary or (crit and crit == crit)) else 0.5), "life": (320.0 if (crit is Array or crit is Dictionary or (crit and crit == crit)) else 260.0), "delay": t, "tint": (col.get("bone") if col is Dictionary else J.g(col, "bone")), "add": 1.0, "a0": 0.9})
	if (crit is Array or crit is Dictionary or (crit and crit == crit)):
		fxP({"tex": "streak", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "rot": 0.65, "sx0": (J.n(len_) * 0.2), "sx1": (J.n(len_) * 0.85), "sy0": 0.9, "sy1": 0.5, "life": 300.0, "delay": J.add(t, 50.0), "tint": J.g(col, "gold"), "add": 1.0, "a0": 0.8})
		fxP({"tex": "dot", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "sx0": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 40.0), "sx1": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 22.0), "life": 320.0, "delay": t, "tint": J.g(col, "gold"), "add": 1.0, "a0": 0.5})
		pass
	fxChips(c, (9.0 if (crit is Array or crit is Dictionary or (crit and crit == crit)) else 5.0), J.add(t, 30.0), col, crit)

static func fxSpark(r = null, t = null, col = null, n = null):
	var c = fxC(r)
	var x = J.add((c.get("x") if c is Dictionary else J.g(c, "x")), fxR(((-J.n((r.get("w") if r is Dictionary else J.g(r, "w")))) * 0.25), (J.n((r.get("w") if r is Dictionary else J.g(r, "w"))) * 0.25)))
	var y = J.add((c.get("y") if c is Dictionary else J.g(c, "y")), fxR(((-J.n((r.get("h") if r is Dictionary else J.g(r, "h")))) * 0.2), (J.n((r.get("h") if r is Dictionary else J.g(r, "h"))) * 0.2)))
	fxP({"tex": "dot", "x": x, "y": y, "sx0": 0.5, "sx1": 0.9, "life": 220.0, "delay": t, "tint": (col.get("ember") if col is Dictionary else J.g(col, "ember")), "add": 1.0, "a0": 0.45})
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, n)):
			break
		var a = fxR(0.0, 6.3)
		var v = fxR(0.06, 0.16)
		fxP({"tex": "core", "x": x, "y": y, "vx": (J.m_cos(a) * J.n(v)), "vy": (J.m_sin(a) * J.n(v)), "g": 0.0004, "life": fxR(200.0, 320.0), "delay": t, "tint": ((col.get("bone") if col is Dictionary else J.g(col, "bone")) if J.t(J.mod(i, 2.0)) else (col.get("ember") if col is Dictionary else J.g(col, "ember"))), "add": 1.0, "sx0": fxR(0.35, 0.6), "sx1": 0.15, "a0": 0.9})
		pass

static func fxHurt(r = null, t = null, col = null, o = null):
	var c = fxC(r)
	var tint = ((col.get("ember") if col is Dictionary else J.g(col, "ember")) if ((o is Array or o is Dictionary or (o and o == o)) and J.t((o.get("fire") if o is Dictionary else J.g(o, "fire")))) else (col.get("blood") if col is Dictionary else J.g(col, "blood")))
	var big = ((o.get("crit") if o is Dictionary else J.g(o, "crit")) if (o is Array or o is Dictionary or (o and o == o)) else o)
	fxP({"tex": "dot", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "sx0": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 50.0), "sy0": J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 50.0), "sx1": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 34.0), "sy1": J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 34.0), "life": (420.0 if (big is Array or big is Dictionary or (big and big == big)) else 320.0), "delay": t, "tint": tint, "add": (1.0 if ((o is Array or o is Dictionary or (o and o == o)) and J.t((o.get("fire") if o is Dictionary else J.g(o, "fire")))) else 0.0), "a0": (0.55 if (big is Array or big is Dictionary or (big and big == big)) else 0.4)})
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, (7.0 if (big is Array or big is Dictionary or (big and big == big)) else 4.0))):
			break
		var a = fxR((-2.6), (-0.5))
		var v = fxR(0.05, 0.14)
		fxP({"tex": "core", "x": J.add((c.get("x") if c is Dictionary else J.g(c, "x")), fxR((-10.0), 10.0)), "y": J.add((c.get("y") if c is Dictionary else J.g(c, "y")), fxR((-8.0), 8.0)), "vx": (J.m_cos(a) * J.n(v)), "vy": (J.m_sin(a) * J.n(v)), "g": 0.0008, "life": fxR(350.0, 500.0), "delay": t, "tint": tint, "sx0": fxR(0.4, 0.75), "sx1": 0.3, "a0": 0.85})
		pass

static func fxSiphon(from = null, to = null, t = null, col = null, n = null):
	var a = fxC(from)
	var b = fxC(to)
	var dx = (J.n((b.get("x") if b is Dictionary else J.g(b, "x"))) - J.n((a.get("x") if a is Dictionary else J.g(a, "x"))))
	var dy = (J.n((b.get("y") if b is Dictionary else J.g(b, "y"))) - J.n((a.get("y") if a is Dictionary else J.g(a, "y"))))
	var _t1 = J.m_hypot(dx, dy)
	var d = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 1.0)
	var i = 0.0
	var _first2 = true
	while true:
		if not _first2:
			i = J.n(i) + 1.0
			pass
		_first2 = false
		if not (J.lt(i, n)):
			break
		var bend = (J.n(fxR((-0.45), 0.45)) * J.n(d))
		var mx = (J.div(J.n(J.add((a.get("x") if a is Dictionary else J.g(a, "x")), (b.get("x") if b is Dictionary else J.g(b, "x")))), 2.0) - (J.div(J.n(dy), J.n(d)) * J.n(bend)))
		var my = (J.div(J.n(J.add((a.get("y") if a is Dictionary else J.g(a, "y")), (b.get("y") if b is Dictionary else J.g(b, "y")))), 2.0) + (J.div(J.n(dx), J.n(d)) * J.n(bend)))
		var path = [J.add((a.get("x") if a is Dictionary else J.g(a, "x")), fxR((-12.0), 12.0)), J.add((a.get("y") if a is Dictionary else J.g(a, "y")), fxR((-10.0), 10.0)), mx, my, (b.get("x") if b is Dictionary else J.g(b, "x")), (b.get("y") if b is Dictionary else J.g(b, "y"))]
		var life = fxR(440.0, 600.0)
		var dl = J.add(t, (J.n(i) * 28.0))
		fxP({"tex": "dot", "x": (a.get("x") if a is Dictionary else J.g(a, "x")), "y": (a.get("y") if a is Dictionary else J.g(a, "y")), "path": path, "life": life, "delay": dl, "tint": (col.get("soul") if col is Dictionary else J.g(col, "soul")), "add": 1.0, "sx0": 0.7, "sx1": 0.35, "a0": 0.5, "a1": 0.15, "fi": 0.2})
		fxP({"tex": "core", "x": (a.get("x") if a is Dictionary else J.g(a, "x")), "y": (a.get("y") if a is Dictionary else J.g(a, "y")), "path": path, "life": life, "delay": dl, "tint": (col.get("soul") if col is Dictionary else J.g(col, "soul")), "add": 1.0, "sx0": 0.7, "sx1": 0.4, "a0": 0.95, "a1": 0.4, "fi": 0.15})
		pass

static func fxWard(r = null, t = null, col = null, strong = null):
	var c = fxC(r)
	fxP({"tex": "ring", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "sx0": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 64.0), "sy0": J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 64.0), "sx1": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 56.0), "sy1": J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 56.0), "life": (600.0 if (strong is Array or strong is Dictionary or (strong and strong == strong)) else 460.0), "delay": t, "tint": (col.get("ward") if col is Dictionary else J.g(col, "ward")), "add": 1.0, "a0": (0.75 if (strong is Array or strong is Dictionary or (strong and strong == strong)) else 0.5)})
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, (8.0 if (strong is Array or strong is Dictionary or (strong and strong == strong)) else 5.0))):
			break
		fxP({"tex": "core", "x": J.add((r.get("x") if r is Dictionary else J.g(r, "x")), (J.n(fxR(0.1, 0.9)) * J.n((r.get("w") if r is Dictionary else J.g(r, "w"))))), "y": J.add((r.get("y") if r is Dictionary else J.g(r, "y")), (J.n(fxR(0.2, 0.9)) * J.n((r.get("h") if r is Dictionary else J.g(r, "h"))))), "vy": (-J.n(fxR(0.02, 0.05))), "life": fxR(350.0, 520.0), "delay": J.add(t, fxR(0.0, 120.0)), "tint": (col.get("ward") if col is Dictionary else J.g(col, "ward")), "add": 1.0, "sx0": 0.45, "sx1": 0.1, "a0": 0.8, "fi": 0.3})
		pass

static func fxSpear(from = null, to = null, t = null, col = null):
	var a = fxC(from)
	var b = fxC(to)
	var ang = J.m_atan2((J.n((b.get("y") if b is Dictionary else J.g(b, "y"))) - J.n((a.get("y") if a is Dictionary else J.g(a, "y")))), (J.n((b.get("x") if b is Dictionary else J.g(b, "x"))) - J.n((a.get("x") if a is Dictionary else J.g(a, "x")))))
	var fly = 220.0
	fxP({"tex": "streak", "x": (a.get("x") if a is Dictionary else J.g(a, "x")), "y": (a.get("y") if a is Dictionary else J.g(a, "y")), "path": [(a.get("x") if a is Dictionary else J.g(a, "x")), (a.get("y") if a is Dictionary else J.g(a, "y")), J.div(J.n(J.add((a.get("x") if a is Dictionary else J.g(a, "x")), (b.get("x") if b is Dictionary else J.g(b, "x")))), 2.0), J.div(J.n(J.add((a.get("y") if a is Dictionary else J.g(a, "y")), (b.get("y") if b is Dictionary else J.g(b, "y")))), 2.0), (b.get("x") if b is Dictionary else J.g(b, "x")), (b.get("y") if b is Dictionary else J.g(b, "y"))], "rot": ang, "sx0": 0.9, "sx1": 1.1, "sy0": 0.7, "life": fly, "delay": t, "tint": (col.get("bone") if col is Dictionary else J.g(col, "bone")), "add": 1.0, "a0": 0.95, "a1": 0.8})
	fxSlash(to, (J.n(J.add(t, fly)) - 20.0), col, false)

static func fxDeath(r = null, t = null, col = null, ember = null):
	var c = fxC(r)
	fxP({"tex": "dot", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "sx0": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 60.0), "sx1": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 30.0), "life": 600.0, "delay": t, "tint": ((col.get("ember") if col is Dictionary else J.g(col, "ember")) if (ember is Array or ember is Dictionary or (ember and ember == ember)) else (col.get("soot") if col is Dictionary else J.g(col, "soot"))), "add": (1.0 if (ember is Array or ember is Dictionary or (ember and ember == ember)) else 0.0), "a0": (0.35 if (ember is Array or ember is Dictionary or (ember and ember == ember)) else 0.55)})
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, 14.0)):
			break
		fxP({"tex": ("chip" if J.t(J.mod(i, 3.0)) else "core"), "x": J.add((r.get("x") if r is Dictionary else J.g(r, "x")), (J.n(fxR(0.15, 0.85)) * J.n((r.get("w") if r is Dictionary else J.g(r, "w"))))), "y": J.add((r.get("y") if r is Dictionary else J.g(r, "y")), (J.n(fxR(0.15, 0.6)) * J.n((r.get("h") if r is Dictionary else J.g(r, "h"))))), "vx": fxR((-0.03), 0.03), "vy": fxR((-0.06), 0.01), "g": 0.0007, "life": fxR(480.0, 700.0), "delay": J.add(t, fxR(0.0, 80.0)), "tint": ((col.get("bone") if col is Dictionary else J.g(col, "bone")) if J.eq(J.mod(i, 4.0), 0.0) else ((col.get("ember") if col is Dictionary else J.g(col, "ember")) if ((ember is Array or ember is Dictionary or (ember and ember == ember)) and J.t(J.mod(i, 2.0))) else (col.get("ash") if col is Dictionary else J.g(col, "ash")))), "sx0": fxR(0.5, 1.0), "sx1": 0.4, "rot": fxR(0.0, 6.3), "vr": fxR((-0.012), 0.012), "a0": 0.9})
		pass

static func fxMotes(r = null, t = null, col = null, n = null, tint = null):
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, n)):
			break
		fxP({"tex": ("core" if J.t(J.mod(i, 2.0)) else "dot"), "x": J.add((r.get("x") if r is Dictionary else J.g(r, "x")), (J.n(fxR(0.15, 0.85)) * J.n((r.get("w") if r is Dictionary else J.g(r, "w"))))), "y": J.add((r.get("y") if r is Dictionary else J.g(r, "y")), (J.n(fxR(0.5, 0.95)) * J.n((r.get("h") if r is Dictionary else J.g(r, "h"))))), "vx": fxR((-0.012), 0.012), "vy": (-J.n(fxR(0.05, 0.11))), "life": fxR(560.0, 700.0), "delay": J.add(t, fxR(0.0, 160.0)), "tint": (tint if (tint is Array or tint is Dictionary or (tint and tint == tint)) else (col.get("soul") if col is Dictionary else J.g(col, "soul"))), "add": 1.0, "sx0": (fxR(0.5, 0.8) if J.t(J.mod(i, 2.0)) else fxR(0.35, 0.55)), "sx1": 0.15, "a0": (0.9 if J.t(J.mod(i, 2.0)) else 0.4), "fi": 0.25})
		pass

static func fxWisp(r = null, t = null, col = null):
	var c = fxC(r)
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, 2.0)):
			break
		fxP({"tex": "dot", "x": J.add((c.get("x") if c is Dictionary else J.g(c, "x")), fxR((-8.0), 8.0)), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "vy": (-J.n(fxR(0.025, 0.04))), "vx": fxR((-0.01), 0.01), "life": 650.0, "delay": J.add(t, (J.n(i) * 90.0)), "tint": (col.get("ash") if col is Dictionary else J.g(col, "ash")), "sx0": 0.25, "sy0": 0.9, "sx1": 0.35, "sy1": 1.6, "a0": 0.35, "fi": 0.3})
		pass

static func fxBoss(r = null, t = null, col = null):
	var c = fxC(r)
	fxP({"tex": "dot", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "sx0": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 40.0), "sx1": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 14.0), "life": 700.0, "delay": t, "tint": (col.get("soot") if col is Dictionary else J.g(col, "soot")), "a0": 0.7})
	fxP({"tex": "ring", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "sx0": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 80.0), "sx1": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 36.0), "life": 700.0, "delay": J.add(t, 60.0), "tint": (col.get("ember") if col is Dictionary else J.g(col, "ember")), "add": 1.0, "a0": 0.35})
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, 10.0)):
			break
		fxP({"tex": "core", "x": J.add((r.get("x") if r is Dictionary else J.g(r, "x")), (J.n(fxR(0.1, 0.9)) * J.n((r.get("w") if r is Dictionary else J.g(r, "w"))))), "y": J.add((r.get("y") if r is Dictionary else J.g(r, "y")), (J.n((r.get("h") if r is Dictionary else J.g(r, "h"))) * J.n(fxR(0.7, 1.0)))), "vx": fxR((-0.015), 0.015), "vy": (-J.n(fxR(0.04, 0.09))), "life": fxR(500.0, 700.0), "delay": J.add(t, fxR(80.0, 260.0)), "tint": ((col.get("ember") if col is Dictionary else J.g(col, "ember")) if J.t(J.mod(i, 3.0)) else J.g(col, "gold")), "add": 1.0, "sx0": fxR(0.35, 0.6), "sx1": 0.1, "a0": 0.9, "fi": 0.2})
		pass

static func fxCharge(r = null, t = null, col = null):
	var c = fxC(r)
	var R = (J.m_max_v([(r.get("w") if r is Dictionary else J.g(r, "w")), (r.get("h") if r is Dictionary else J.g(r, "h"))]) * 0.62)
	fxP({"tex": "ring", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "sx0": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 34.0), "sy0": J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 34.0), "sx1": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 90.0), "sy1": J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 90.0), "life": 700.0, "delay": t, "tint": (col.get("ember") if col is Dictionary else J.g(col, "ember")), "add": 1.0, "a0": 0.15, "a1": 0.7, "fi": 0.3})
	fxP({"tex": "dot", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "sx0": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 90.0), "sx1": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 36.0), "life": 700.0, "delay": J.add(t, 250.0), "tint": (col.get("blood") if col is Dictionary else J.g(col, "blood")), "a0": 0.1, "a1": 0.5, "fi": 0.4})
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, 14.0)):
			break
		var a = fxR(0.0, 6.3)
		var d = (J.n(R) * J.n(fxR(0.85, 1.15)))
		var x = J.add((c.get("x") if c is Dictionary else J.g(c, "x")), (J.m_cos(a) * J.n(d)))
		var y = J.add((c.get("y") if c is Dictionary else J.g(c, "y")), ((J.m_sin(a) * J.n(d)) * 0.8))
		var sw = fxR((-0.35), 0.35)
		fxP({"tex": "core", "x": x, "y": y, "path": [x, y, (J.n(J.add((c.get("x") if c is Dictionary else J.g(c, "x")), ((J.n(x) - J.n((c.get("x") if c is Dictionary else J.g(c, "x")))) * 0.4))) - ((J.n(y) - J.n((c.get("y") if c is Dictionary else J.g(c, "y")))) * J.n(sw))), J.add(J.add((c.get("y") if c is Dictionary else J.g(c, "y")), ((J.n(y) - J.n((c.get("y") if c is Dictionary else J.g(c, "y")))) * 0.4)), ((J.n(x) - J.n((c.get("x") if c is Dictionary else J.g(c, "x")))) * J.n(sw))), J.add((c.get("x") if c is Dictionary else J.g(c, "x")), fxR((-4.0), 4.0)), J.add((c.get("y") if c is Dictionary else J.g(c, "y")), fxR((-4.0), 4.0))], "life": fxR(520.0, 680.0), "delay": J.add(t, fxR(0.0, 140.0)), "tint": ((col.get("ember") if col is Dictionary else J.g(col, "ember")) if J.t(J.mod(i, 3.0)) else (col.get("blood") if col is Dictionary else J.g(col, "blood"))), "add": 1.0, "sx0": fxR(0.35, 0.6), "sx1": 0.2, "a0": 0.95, "a1": 0.3, "fi": 0.25})
		pass

static func fxUlt(e = null, r = null, col = null):
	var id = (J.g((e.get("o") if e is Dictionary else J.g(e, "o")), "id") if J.t((e.get("o") if e is Dictionary else J.g(e, "o"))) else (e.get("o") if e is Dictionary else J.g(e, "o")))
	var foes = fxAll(".unit.foe[data-u]")
	var ours = fxAll(".unit.ally[data-u]")
	if (id is String and id == "toll"):
		var _f1 = func(f = null, i = null):
			fxSlash(f, (J.n(i) * 40.0), col, true)
			fxDeath(f, ((J.n(i) * 40.0) + 120.0), col, true)
		J.mc_forEach(foes, _f1)
		pass
	else:
		if (id is String and id == "rise"):
			var _f2 = func(f_1 = null, i_1 = null):
				return fxMotes(f_1, (J.n(i_1) * 35.0), col, (6.0 if (i_1 is Array or i_1 is Dictionary or (i_1 and i_1 == i_1)) else 12.0))
			J.mc_forEach(ours, _f2)
			pass
		else:
			var _f3 = func(f_2 = null, i_2 = null):
				return fxWard(f_2, (J.n(i_2) * 40.0), col, true)
			J.mc_forEach((foes if J.t((float(foes.size()) if foes is Array else J.length_(foes))) else ([r] if (r is Array or r is Dictionary or (r and r == r)) else [])), _f3)
			pass

static func fxTyped(r = null, t = null, col = null, o = null):
	var c = fxC(r)
	var D_ = (J.gi(L_FxCues.DT_FX, ((o.get("ty") if o is Dictionary else J.g(o, "ty")) if (o is Array or o is Dictionary or (o and o == o)) else o)) if J.t(J.gi(L_FxCues.DT_FX, ((o.get("ty") if o is Dictionary else J.g(o, "ty")) if (o is Array or o is Dictionary or (o and o == o)) else o))) else (L_FxCues.DT_FX.get("phys") if L_FxCues.DT_FX is Dictionary else J.g(L_FxCues.DT_FX, "phys")))
	var tint = (D_.get("x") if D_ is Dictionary else J.g(D_, "x"))
	var few = L_FxCues.fxQuiet()
	if not (few is Array or few is Dictionary or (few and few == few)):
		var i = 0.0
		var _first1 = true
		while true:
			if not _first1:
				i = J.n(i) + 1.0
				pass
			_first1 = false
			if not (J.lt(i, 6.0)):
				break
			var a = fxR(0.0, 6.3)
			var v = fxR(0.04, 0.12)
			var x = J.add((c.get("x") if c is Dictionary else J.g(c, "x")), fxR((-8.0), 8.0))
			var y = J.add((c.get("y") if c is Dictionary else J.g(c, "y")), fxR((-8.0), 8.0))
			if J.eq((D_.get("fx") if D_ is Dictionary else J.g(D_, "fx")), "shard"):
				fxP({"tex": "streak", "x": x, "y": y, "rot": a, "vx": (J.m_cos(a) * J.n(v)), "vy": (J.m_sin(a) * J.n(v)), "sx0": 0.22, "sx1": 0.1, "sy0": 0.5, "sy1": 0.3, "life": fxR(260.0, 380.0), "delay": t, "tint": tint, "add": 1.0, "a0": 0.95})
				pass
			else:
				if J.eq((D_.get("fx") if D_ is Dictionary else J.g(D_, "fx")), "ember"):
					fxP({"tex": "core", "x": x, "y": y, "vx": ((J.m_cos(a) * J.n(v)) * 0.6), "vy": (-J.n(fxR(0.05, 0.12))), "life": fxR(420.0, 620.0), "delay": t, "tint": (tint if J.t(J.mod(i, 2.0)) else J.g(col, "gold")), "add": 1.0, "sx0": fxR(0.35, 0.55), "sx1": 0.1, "a0": 0.95, "fi": 0.15})
					pass
				else:
					if J.eq((D_.get("fx") if D_ is Dictionary else J.g(D_, "fx")), "mist"):
						fxP({"tex": "dot", "x": x, "y": y, "vx": fxR((-0.015), 0.015), "vy": (-J.n(fxR(0.01, 0.03))), "life": fxR(600.0, 800.0), "delay": J.add(t, (J.n(i) * 25.0)), "tint": tint, "sx0": 0.35, "sx1": 0.9, "a0": 0.35, "a1": 0.0, "fi": 0.3})
						pass
					else:
						if J.eq((D_.get("fx") if D_ is Dictionary else J.g(D_, "fx")), "ink"):
							fxP({"tex": "dot", "x": x, "y": y, "vx": ((J.m_cos(a) * J.n(v)) * 0.4), "vy": (((J.m_sin(a) * J.n(v)) * 0.4) + 0.02), "g": 0.0003, "life": fxR(450.0, 650.0), "delay": t, "tint": (tint if J.t(J.mod(i, 2.0)) else (col.get("soot") if col is Dictionary else J.g(col, "soot"))), "sx0": 0.3, "sy0": 0.45, "sx1": 0.15, "sy1": 0.7, "a0": 0.75})
							pass
						else:
							fxP({"tex": "core", "x": x, "y": y, "vx": (J.m_cos(a) * J.n(v)), "vy": (J.m_sin(a) * J.n(v)), "g": 0.0005, "life": fxR(180.0, 300.0), "delay": t, "tint": tint, "add": 1.0, "sx0": 0.4, "sx1": 0.12, "a0": 0.9})
							pass
			pass
		pass
	if ((o is Array or o is Dictionary or (o and o == o)) and J.gt((o.get("w") if o is Dictionary else J.g(o, "w")), 0.0)):
		fxP({"tex": "streak", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "rot": 0.9, "sx0": 0.2, "sx1": 0.6, "sy0": 1.0, "sy1": 0.6, "life": 260.0, "delay": J.add(t, 20.0), "tint": J.g(col, "gold"), "add": 1.0, "a0": 0.95})
		fxP({"tex": "streak", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "rot": (-0.5), "sx0": 0.15, "sx1": 0.5, "sy0": 0.9, "sy1": 0.5, "life": 240.0, "delay": J.add(t, 50.0), "tint": 16777215.0, "add": 1.0, "a0": 0.8})
		fxP({"tex": "ring", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "sx0": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 120.0), "sx1": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 48.0), "life": 300.0, "delay": J.add(t, 20.0), "tint": J.g(col, "gold"), "add": 1.0, "a0": 0.8})
		pass
	else:
		if ((o is Array or o is Dictionary or (o and o == o)) and J.lt((o.get("w") if o is Dictionary else J.g(o, "w")), 0.0)):
			fxP({"tex": "ring", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "sx0": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 70.0), "sy0": J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 70.0), "sx1": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 60.0), "sy1": J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 60.0), "life": 420.0, "delay": t, "tint": 9078144.0, "a0": 0.6})
			pass

static func fxKit(r = null, t = null, col = null, o = null):
	var m = (J.g(J.gi(L_FxCues.KIT_FX, (o.get("k") if o is Dictionary else J.g(o, "k"))), "m") if J.t(J.gi(L_FxCues.KIT_FX, ((o.get("k") if o is Dictionary else J.g(o, "k")) if (o is Array or o is Dictionary or (o and o == o)) else o))) else J.gi(L_FxCues.KIT_FX, ((o.get("k") if o is Dictionary else J.g(o, "k")) if (o is Array or o is Dictionary or (o and o == o)) else o)))
	var c = fxC(r)
	if (m is String and m == "ward"):
		fxWard(r, t, col, false)
		pass
	else:
		if (m is String and m == "dust"):
			fxChips({"x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": J.add((r.get("y") if r is Dictionary else J.g(r, "y")), (J.n((r.get("h") if r is Dictionary else J.g(r, "h"))) * 0.8))}, 10.0, t, col, false)
			fxP({"tex": "dot", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": J.add((r.get("y") if r is Dictionary else J.g(r, "y")), (J.n((r.get("h") if r is Dictionary else J.g(r, "h"))) * 0.85)), "sx0": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 80.0), "sy0": J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 200.0), "sx1": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 34.0), "sy1": J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 90.0), "life": 500.0, "delay": t, "tint": (col.get("soot") if col is Dictionary else J.g(col, "soot")), "a0": 0.6})
			pass
		else:
			if (m is String and m == "motes"):
				fxMotes(r, t, col, 10.0, (col.get("ember") if col is Dictionary else J.g(col, "ember")))
				pass
			else:
				if (m is String and m == "mark"):
					fxP({"tex": "ring", "x": (c.get("x") if c is Dictionary else J.g(c, "x")), "y": (c.get("y") if c is Dictionary else J.g(c, "y")), "sx0": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 30.0), "sy0": J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 30.0), "sx1": J.div(J.n((r.get("w") if r is Dictionary else J.g(r, "w"))), 70.0), "sy1": J.div(J.n((r.get("h") if r is Dictionary else J.g(r, "h"))), 70.0), "life": 600.0, "delay": t, "tint": 13189164.0, "add": 1.0, "a0": 0.2, "a1": 0.9, "fi": 0.3})
					pass
				else:
					if (m is String and m == "cleanse"):
						fxMotes(r, t, col, 8.0, 10474618.0)
						pass
					else:
						if (m is String and m == "step"):
							fxWisp(r, t, col)
							pass

static func fxFlush():
	var q = (FXL.get("q") if FXL is Dictionary else J.g(FXL, "q"))
	var hit_ = {}
	if FXL is Dictionary: FXL["q"] = []
	else: J.sk(FXL, "q", [])
	if not J.t((float(q.size()) if q is Array else J.length_(q))):
		return hit_
		pass
	var col = (FXL.get("col") if FXL is Dictionary else J.g(FXL, "col"))
	var _f1 = func():
		return fxRect("p")
	var me = _f1
	var _f2 = func(e = null):
		return J.eq((e.get("kind") if e is Dictionary else J.g(e, "kind")), "mhit")
	var nM = J.length_(J.mc_filter(q, _f2))
	var sparks = (2.0 if J.gt(nM, 8.0) else (3.0 if J.gt(nM, 4.0) else 4.0))
	var t = 0.0
	var prev = 0.0
	for e_1 in J.iter(q):
		if J.gt(t, 1600.0):
			break
			pass
		var _t3 = fxRect((e_1.get("k") if e_1 is Dictionary else J.g(e_1, "k")))
		var r = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else (e_1.get("r") if e_1 is Dictionary else J.g(e_1, "r")))
		if (not (r is Array or r is Dictionary or (r and r == r)) and (not J.eq((e_1.get("kind") if e_1 is Dictionary else J.g(e_1, "kind")), "ult"))):
			continue
			pass
		var at = (prev if J.eq((e_1.get("kind") if e_1 is Dictionary else J.g(e_1, "kind")), "typed") else t)
		var _sw4 = (e_1.get("kind") if e_1 is Dictionary else J.g(e_1, "kind"))
		var _m5 = false
		while true:
			if not _m5 and (_sw4 is String and _sw4 == "strike"):
				_m5 = true
			if _m5:
				fxSlash(r, at, col, (J.g((e_1.get("o") if e_1 is Dictionary else J.g(e_1, "o")), "crit") if J.t((e_1.get("o") if e_1 is Dictionary else J.g(e_1, "o"))) else (e_1.get("o") if e_1 is Dictionary else J.g(e_1, "o"))))
				t = J.add(t, 120.0)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "mhit"):
				_m5 = true
			if _m5:
				fxSpark(r, at, col, sparks)
				t = J.add(t, (35.0 if J.gt(nM, 8.0) else 55.0))
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "hurt"):
				_m5 = true
			if _m5:
				fxHurt(r, at, col, (e_1.get("o") if e_1 is Dictionary else J.g(e_1, "o")))
				t = J.add(t, (25.0 if (J.t((e_1.get("o") if e_1 is Dictionary else J.g(e_1, "o"))) and J.t(J.g((e_1.get("o") if e_1 is Dictionary else J.g(e_1, "o")), "fire"))) else 90.0))
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "siphon"):
				_m5 = true
			if _m5:
				var m = J.fcall(me, [])
				if (m is Array or m is Dictionary or (m and m == m)):
					fxSiphon(r, m, at, col, 7.0)
					pass
				t = J.add(t, 200.0)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "spear"):
				_m5 = true
			if _m5:
				var m_1 = J.fcall(me, [])
				if (m_1 is Array or m_1 is Dictionary or (m_1 and m_1 == m_1)):
					fxSpear(m_1, r, at, col)
					pass
				else:
					fxSlash(r, at, col, false)
					pass
				t = J.add(t, 260.0)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "ward"):
				_m5 = true
			if _m5:
				fxWard(r, at, col, false)
				t = J.add(t, 30.0)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "burst"):
				_m5 = true
			if _m5:
				fxDeath(r, at, col, true)
				t = J.add(t, 40.0)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "death"):
				_m5 = true
			if _m5:
				at = J.add(prev, 60.0)
				fxDeath(r, at, col, false)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "raise"):
				_m5 = true
			if _m5:
				fxMotes(r, at, col, 12.0)
				t = J.add(t, 110.0)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "rfail"):
				_m5 = true
			if _m5:
				fxWisp(r, at, col)
				t = J.add(t, 110.0)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "mend"):
				_m5 = true
			if _m5:
				fxMotes(r, at, col, 8.0)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "boss"):
				_m5 = true
			if _m5:
				fxBoss(r, at, col)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "charge"):
				_m5 = true
			if _m5:
				fxCharge(r, at, col)
				t = J.add(t, 120.0)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "ult"):
				_m5 = true
			if _m5:
				fxUlt(e_1, r, col)
				t = J.add(t, 300.0)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "typed"):
				_m5 = true
			if _m5:
				fxTyped(r, prev, col, (e_1.get("o") if e_1 is Dictionary else J.g(e_1, "o")))
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "kit"):
				_m5 = true
			if _m5:
				fxKit(r, at, col, (e_1.get("o") if e_1 is Dictionary else J.g(e_1, "o")))
				t = J.add(t, 120.0)
				break
				pass
			if not _m5 and (_sw4 is String and _sw4 == "phase"):
				_m5 = true
			if _m5:
				fxBoss(r, at, col)
				if (J.t((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app"))) and not J.t(L_FxCues.fxQuiet())):
					if FXS is Dictionary: FXS["slow"] = 400.0
					else: J.sk(FXS, "slow", 400.0)
					pass
				if FXS is Dictionary: FXS["ph"] = {"k": J.s((e_1.get("k") if e_1 is Dictionary else J.g(e_1, "k"))), "age": (-J.n(at))}
				else: J.sk(FXS, "ph", {"k": J.s((e_1.get("k") if e_1 is Dictionary else J.g(e_1, "k"))), "age": (-J.n(at))})
				t = J.add(t, 200.0)
				break
				pass
			break
		prev = at
		if J.t(J.gi(HIT_K, (e_1.get("kind") if e_1 is Dictionary else J.g(e_1, "kind")))):
			var _t7 = J.gi(hit_, (e_1.get("k") if e_1 is Dictionary else J.g(e_1, "k")))
			if not (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)):
				var _t8 = {"t": at, "c": 0.0}
				J.si(hit_, (e_1.get("k") if e_1 is Dictionary else J.g(e_1, "k")), _t8)
				_t7 = _t8
			var h = _t7
			if (J.t((e_1.get("o") if e_1 is Dictionary else J.g(e_1, "o"))) and J.t(J.g((e_1.get("o") if e_1 is Dictionary else J.g(e_1, "o")), "crit"))):
				if h is Dictionary: h["c"] = 1.0
				else: J.sk(h, "c", 1.0)
				pass
			var _xs9 = J.exc_save()
			fxStageMove(e_1, at)
			pass
			if J.exc != null:
				var x = J.exc_take()
				pass
			J.exc_restore(_xs9)
			pass
		pass
	fxGo()
	return hit_

static func stageOn():
	return (fxAllowed() if J.t((J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "ready") if J.t((FXS.get("ok") if FXS is Dictionary else J.g(FXS, "ok"))) else (FXS.get("ok") if FXS is Dictionary else J.g(FXS, "ok")))) else (J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "ready") if J.t((FXS.get("ok") if FXS is Dictionary else J.g(FXS, "ok"))) else (FXS.get("ok") if FXS is Dictionary else J.g(FXS, "ok"))))

static func fxStatus(u = null):
	var c = []
	if (not (u is Array or u is Dictionary or (u and u == u)) or J.le((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)):
		return c
		pass
	if J.t((u.get("dots") if u is Dictionary else J.g(u, "dots"))):
		for k in J.keys((u.get("dots") if u is Dictionary else J.g(u, "dots"))):
			J.mc_push(c, (J.gi(ST_COL, k) if J.t(J.gi(ST_COL, k)) else (ST_COL.get("shield") if ST_COL is Dictionary else J.g(ST_COL, "shield"))))
			pass
		pass
	if J.gt((u.get("stun") if u is Dictionary else J.g(u, "stun")), 0.0):
		J.mc_push(c, (ST_COL.get("frozen") if ST_COL is Dictionary else J.g(ST_COL, "frozen")))
		pass
	if J.t((u.get("curse") if u is Dictionary else J.g(u, "curse"))):
		J.mc_push(c, (ST_COL.get("cursed") if ST_COL is Dictionary else J.g(ST_COL, "cursed")))
		pass
	if J.t((u.get("st") if u is Dictionary else J.g(u, "st"))):
		for k_1 in J.keys((u.get("st") if u is Dictionary else J.g(u, "st"))):
			if J.gt(J.gi((u.get("st") if u is Dictionary else J.g(u, "st")), k_1), 0.0):
				J.mc_push(c, (J.gi(ST_COL, k_1) if J.t(J.gi(ST_COL, k_1)) else (ST_COL.get("shield") if ST_COL is Dictionary else J.g(ST_COL, "shield"))))
				pass
			pass
		pass
	if J.gt((u.get("shield") if u is Dictionary else J.g(u, "shield")), 0.0):
		J.mc_push(c, (ST_COL.get("shield") if ST_COL is Dictionary else J.g(ST_COL, "shield")))
		pass
	return c

static func fxStageRect(k = null):
	var F = (J.mc_get((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), J.s(k)) if J.t(((k != null) if J.t((FXS.get("ok") if FXS is Dictionary else J.g(FXS, "ok"))) else (FXS.get("ok") if FXS is Dictionary else J.g(FXS, "ok")))) else ((k != null) if J.t((FXS.get("ok") if FXS is Dictionary else J.g(FXS, "ok"))) else (FXS.get("ok") if FXS is Dictionary else J.g(FXS, "ok"))))
	var cv = (J.g((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app")), "canvas") if J.t((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app"))) else (FXS.get("app") if FXS is Dictionary else J.g(FXS, "app")))
	if ((not (F is Array or F is Dictionary or (F and F == F)) or not (cv is Array or cv is Dictionary or (cv and cv == cv))) or not J.t((cv.get("isConnected") if cv is Dictionary else J.g(cv, "isConnected")))):
		return null
		pass
	var b = J.mcall(cv, "getBoundingClientRect", [])
	return ({"x": (J.n(J.add((b.get("left") if b is Dictionary else J.g(b, "left")), (F.get("x") if F is Dictionary else J.g(F, "x")))) - J.div(J.n((F.get("s") if F is Dictionary else J.g(F, "s"))), 2.0)), "y": (J.n(J.add((b.get("top") if b is Dictionary else J.g(b, "top")), (F.get("y") if F is Dictionary else J.g(F, "y")))) - J.n((F.get("s") if F is Dictionary else J.g(F, "s")))), "w": (F.get("s") if F is Dictionary else J.g(F, "s")), "h": (F.get("s") if F is Dictionary else J.g(F, "s"))} if J.gt((b.get("width") if b is Dictionary else J.g(b, "width")), 0.0) else null)

static func fxStageInit():
	if J.t((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app"))):
		return null
		pass
	var _xs1 = J.exc_save()
	var a = J.new_call(J.g(J.builtin("PIXI"), "Application"), [])
	pass
	if J.exc == null:
		J.mcall(a, "init", [{"backgroundAlpha": 0.0, "antialias": true, "resolution": J.m_min_v([(J.g(J.builtin("window"), "devicePixelRatio") if J.t(J.g(J.builtin("window"), "devicePixelRatio")) else 1.0), 2.0]), "autoDensity": true, "width": 320.0, "height": 200.0, "autoStart": false, "sharedTicker": false, "preference": "webgl", "powerPreference": "low-power", "hello": false}])
		pass
		if J.exc == null:
			if ((not J.eq((FXL.get("st") if FXL is Dictionary else J.g(FXL, "st")), "ready")) or J.t((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app")))):
				J.mcall(a, "destroy", [{"removeView": true}, {"children": true}])
				return null
				pass
			pass
			if J.exc == null:
				J.mcall((a.get("ticker") if a is Dictionary else J.g(a, "ticker")), "stop", [])
				pass
				if J.exc == null:
					J.sk((a.get("ticker") if a is Dictionary else J.g(a, "ticker")), "maxFPS", 40.0)
					pass
					if J.exc == null:
						J.sk((a.get("canvas") if a is Dictionary else J.g(a, "canvas")), "className", "stage-cv")
						pass
						if J.exc == null:
							J.mcall((a.get("canvas") if a is Dictionary else J.g(a, "canvas")), "setAttribute", ["aria-hidden", "true"])
							pass
							if J.exc == null:
								var _f2 = func(n = null):
									var _xs3 = J.exc_save()
									var _f4 = func(x = null):
										return J.mc_replace(J.mc_trim(x), J.re("^['\"]|['\"]$", "g"), "")
									var v = J.mc_filter(J.mc_map(J.mc_split(J.mcall(J.fcall(J.get_global("getComputedStyle"), [J.g(J.builtin("document"), "documentElement")]), "getPropertyValue", [n]), ","), _f4), J.builtin("Boolean"))
									pass
									if J.exc == null:
										return (v if J.t((float(v.size()) if v is Array else J.length_(v))) else ["serif"])
										pass
									if J.exc != null:
										var e = J.exc_take()
										return ["serif"]
										pass
									J.exc_restore(_xs3)
								var fam = _f2
								pass
								if J.exc == null:
									if FXS is Dictionary: FXS["font"] = J.fcall(fam, ["--font-data"])
									else: J.sk(FXS, "font", J.fcall(fam, ["--font-data"]))
									pass
									if J.exc == null:
										if FXS is Dictionary: FXS["fontH"] = J.fcall(fam, ["--font-head"])
										else: J.sk(FXS, "fontH", J.fcall(fam, ["--font-head"]))
										pass
										if J.exc == null:
											if FXS is Dictionary: FXS["col"] = fxColours()
											else: J.sk(FXS, "col", fxColours())
											pass
											if J.exc == null:
												if FXS is Dictionary: FXS["app"] = a
												else: J.sk(FXS, "app", a)
												pass
												if J.exc == null:
													if FXS is Dictionary: FXS["root"] = J.new_call(J.g(J.builtin("PIXI"), "Container"), [])
													else: J.sk(FXS, "root", J.new_call(J.g(J.builtin("PIXI"), "Container"), []))
													pass
													if J.exc == null:
														J.sk((FXS.get("root") if FXS is Dictionary else J.g(FXS, "root")), "sortableChildren", true)
														pass
														if J.exc == null:
															if FXS is Dictionary: FXS["floor"] = J.new_call(J.g(J.builtin("PIXI"), "Graphics"), [])
															else: J.sk(FXS, "floor", J.new_call(J.g(J.builtin("PIXI"), "Graphics"), []))
															pass
															if J.exc == null:
																J.sk((FXS.get("floor") if FXS is Dictionary else J.g(FXS, "floor")), "zIndex", (-10000.0))
																pass
																if J.exc == null:
																	J.mcall((a.get("stage") if a is Dictionary else J.g(a, "stage")), "addChild", [(FXS.get("root") if FXS is Dictionary else J.g(FXS, "root"))])
																	pass
																	if J.exc == null:
																		J.mcall((FXS.get("root") if FXS is Dictionary else J.g(FXS, "root")), "addChild", [(FXS.get("floor") if FXS is Dictionary else J.g(FXS, "floor"))])
																		pass
																		if J.exc == null:
																			if FXS is Dictionary: FXS["tex"] = fxTextures((a.get("renderer") if a is Dictionary else J.g(a, "renderer")))
																			else: J.sk(FXS, "tex", fxTextures((a.get("renderer") if a is Dictionary else J.g(a, "renderer"))))
																			pass
																			if J.exc == null:
																				J.mc_add((a.get("ticker") if a is Dictionary else J.g(a, "ticker")), J.fv(fxStageStep))
																				pass
																				if J.exc == null:
																					if FXS is Dictionary: FXS["ok"] = true
																					else: J.sk(FXS, "ok", true)
																					pass
																					if J.exc == null:
																						if not J.t((FXS.get("rs") if FXS is Dictionary else J.g(FXS, "rs"))):
																							if FXS is Dictionary: FXS["rs"] = true
																							else: J.sk(FXS, "rs", true)
																							var _f5 = func():
																								if J.t((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app"))):
																									var _xs6 = J.exc_save()
																									fxStage()
																									pass
																									if J.exc != null:
																										var e_1 = J.exc_take()
																										pass
																									J.exc_restore(_xs6)
																									pass
																							J.call_static("window", "addEventListener", ["resize", _f5])
																							pass
																						pass
																						if J.exc == null:
																							if (((not J.eq(J.typeof_(L_GameData.S), "undefined")) and (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S))) and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
																								J.fcall(L_UiInput.render, [])
																								pass
																							pass
	if J.exc != null:
		var e_2 = J.exc_take()
		if FXS is Dictionary: FXS["ok"] = false
		else: J.sk(FXS, "ok", false)
		var _xs7 = J.exc_save()
		J.call_static("console", "info", [(("Battle stage is off: " + J.s(((e_2.get("message") if e_2 is Dictionary else J.g(e_2, "message")) if (e_2 is Array or e_2 is Dictionary or (e_2 and e_2 == e_2)) else e_2))) + ". The cards show the fight instead.")])
		pass
		if J.exc != null:
			var x_1 = J.exc_take()
			pass
		J.exc_restore(_xs7)
		pass
	J.exc_restore(_xs1)

static func fxStageDrop():
	var a = (FXS.get("app") if FXS is Dictionary else J.g(FXS, "app"))
	var was = (FXS.get("ok") if FXS is Dictionary else J.g(FXS, "ok"))
	if FXS is Dictionary: FXS["ok"] = false
	else: J.sk(FXS, "ok", false)
	if FXS is Dictionary: FXS["app"] = null
	else: J.sk(FXS, "app", null)
	if FXS is Dictionary: FXS["root"] = null
	else: J.sk(FXS, "root", null)
	if FXS is Dictionary: FXS["floor"] = null
	else: J.sk(FXS, "floor", null)
	J.mc_clear((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")))
	if FXS is Dictionary: FXS["nums"] = []
	else: J.sk(FXS, "nums", [])
	if FXS is Dictionary: FXS["seen"] = null
	else: J.sk(FXS, "seen", null)
	if FXS is Dictionary: FXS["W"] = 0.0
	else: J.sk(FXS, "W", 0.0)
	if FXS is Dictionary: FXS["lk"] = ""
	else: J.sk(FXS, "lk", "")
	if FXS is Dictionary: FXS["bgk"] = null
	else: J.sk(FXS, "bgk", null)
	if FXS is Dictionary: FXS["ph"] = null
	else: J.sk(FXS, "ph", null)
	if FXS is Dictionary: FXS["nud"] = 0.0
	else: J.sk(FXS, "nud", 0.0)
	if FXS is Dictionary: FXS["slow"] = 0.0
	else: J.sk(FXS, "slow", 0.0)
	if FXS is Dictionary: FXS["hs"] = 0.0
	else: J.sk(FXS, "hs", 0.0)
	var _xs1 = J.exc_save()
	J.mcall(J.g(J.g(J.builtin("document"), "body"), "style"), "removeProperty", ["--stage-bg"])
	pass
	if J.exc == null:
		if J.t((FXS.get("bgu") if FXS is Dictionary else J.g(FXS, "bgu"))):
			J.call_static("URL", "revokeObjectURL", [(FXS.get("bgu") if FXS is Dictionary else J.g(FXS, "bgu"))])
			pass
		pass
	if J.exc != null:
		var e = J.exc_take()
		pass
	J.exc_restore(_xs1)
	if FXS is Dictionary: FXS["bgu"] = null
	else: J.sk(FXS, "bgu", null)
	if (a is Array or a is Dictionary or (a and a == a)):
		var _xs2 = J.exc_save()
		J.mcall((a.get("ticker") if a is Dictionary else J.g(a, "ticker")), "remove", [J.fv(fxStageStep)])
		pass
		if J.exc == null:
			for k in J.keys((FXS.get("tex") if FXS is Dictionary else J.g(FXS, "tex"))):
				J.mcall(J.gi((FXS.get("tex") if FXS is Dictionary else J.g(FXS, "tex")), k), "destroy", [true])
				pass
			pass
			if J.exc == null:
				var _f3 = func(t = null):
					if (t is Array or t is Dictionary or (t and t == t)):
						J.mcall(t, "destroy", [true])
						pass
				J.mc_forEach((FXS.get("ico") if FXS is Dictionary else J.g(FXS, "ico")), _f3)
				pass
				if J.exc == null:
					J.mcall(a, "destroy", [{"removeView": true}, {"children": true}])
					pass
		if J.exc != null:
			var e_1 = J.exc_take()
			pass
		J.exc_restore(_xs2)
		pass
	if FXS is Dictionary: FXS["tex"] = null
	else: J.sk(FXS, "tex", null)
	J.mc_clear((FXS.get("ico") if FXS is Dictionary else J.g(FXS, "ico")))
	if (((((was is Array or was is Dictionary or (was and was == was)) and (not J.eq(J.typeof_(L_UiIcons.app), "undefined"))) and (L_UiIcons.app is Array or L_UiIcons.app is Dictionary or (L_UiIcons.app and L_UiIcons.app == L_UiIcons.app))) and J.t((L_UiIcons.app.get("querySelector") if L_UiIcons.app is Dictionary else J.g(L_UiIcons.app, "querySelector")))) and J.t(J.mcall(L_UiIcons.app, "querySelector", [".win.staged"]))):
		var _f4 = func():
			return J.fcall(L_UiInput.render, [])
		J.fcall(J.get_global("setTimeout"), [_f4, 0.0])
		pass

static func fxIcoCss():
	if ((FXS.get("css") if FXS is Dictionary else J.g(FXS, "css")) != null):
		return (FXS.get("css") if FXS is Dictionary else J.g(FXS, "css"))
		pass
	var s = ""
	for sh in J.iter(J.call_static("Array", "from", [(J.g(J.builtin("document"), "styleSheets") if J.t(J.g(J.builtin("document"), "styleSheets")) else [])])):
		var rs = null
		var _xs1 = J.exc_save()
		rs = (sh.get("cssRules") if sh is Dictionary else J.g(sh, "cssRules"))
		pass
		if J.exc != null:
			var e = J.exc_take()
			continue
			pass
		J.exc_restore(_xs1)
		for r in J.iter(J.call_static("Array", "from", [(rs if (rs is Array or rs is Dictionary or (rs and rs == rs)) else [])])):
			if ((J.t((r.get("selectorText") if r is Dictionary else J.g(r, "selectorText"))) and J.mc_test(_RE1, (r.get("selectorText") if r is Dictionary else J.g(r, "selectorText")))) and not J.mc_test(_RE2, (r.get("selectorText") if r is Dictionary else J.g(r, "selectorText")))):
				s = J.add(s, (r.get("cssText") if r is Dictionary else J.g(r, "cssText")))
				pass
			pass
		pass
	var cs = J.fcall(J.get_global("getComputedStyle"), [J.g(J.builtin("document"), "documentElement")])
	var _f2 = func(n = null):
		return J.mc_trim(J.mcall(cs, "getPropertyValue", [n]))
	var v = _f2
	var _t3 = (((((((J.s(s) + ".ico svg,.ico>svg,.ico.boss svg,.ico.boss>svg{width:64px!important;height:64px!important;overflow:visible}g.ico{--well:") + J.s(J.fcall(v, ["--well"]))) + ";--gold:") + J.s(J.fcall(v, ["--gold"]))) + ";--ember:") + J.s(J.fcall(v, ["--ember"]))) + "}")
	if FXS is Dictionary: FXS["css"] = _t3
	else: J.sk(FXS, "css", _t3)
	return _t3

static func fxIcoTex(html = null):
	if J.mc_has((FXS.get("ico") if FXS is Dictionary else J.g(FXS, "ico")), html):
		return J.mc_get((FXS.get("ico") if FXS is Dictionary else J.g(FXS, "ico")), html)
		pass
	J.mc_set((FXS.get("ico") if FXS is Dictionary else J.g(FXS, "ico")), html, null)
	var m = J.mc_exec(_RE3, html)
	var defs = J.call_static("document", "getElementById", ["paint"])
	if (((not (m is Array or m is Dictionary or (m and m == m)) or not (defs is Array or defs is Dictionary or (defs and defs == defs))) or not J.t(J.g(J.builtin("window"), "URL"))) or not J.t(J.g(J.builtin("URL"), "createObjectURL"))):
		return null
		pass
	var svg = (((((((("<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"160\" height=\"160\" viewBox=\"-4 -4 72 72\"><style>" + J.s(fxIcoCss())) + "</style><defs>") + J.s(J.g((defs.get("parentNode") if defs is Dictionary else J.g(defs, "parentNode")), "innerHTML"))) + "</defs><g class=\"") + J.s((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)))) + "\">") + J.mc_replace((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)), "<svg ", "<svg x=\"0\" y=\"0\" width=\"64\" height=\"64\" ")) + "</g></svg>")
	var img = J.new_obj("Image", [])
	var url = J.call_static("URL", "createObjectURL", [J.new_obj("Blob", [[svg], {"type": "image/svg+xml"}])])
	var _f1 = func():
		J.call_static("URL", "revokeObjectURL", [url])
		if not J.t((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app"))):
			return null
			pass
		var _xs2 = J.exc_save()
		var c = J.call_static("document", "createElement", ["canvas"])
		pass
		if J.exc == null:
			if c is Dictionary: c["height"] = 160.0
			else: J.sk(c, "height", 160.0)
			if c is Dictionary: c["width"] = 160.0
			else: J.sk(c, "width", 160.0)
			pass
			if J.exc == null:
				J.mcall(J.mcall(c, "getContext", ["2d"]), "drawImage", [img, 0.0, 0.0, 160.0, 160.0])
				pass
				if J.exc == null:
					var t = J.mcall(J.g(J.builtin("PIXI"), "Texture"), "from", [c])
					pass
					if J.exc == null:
						J.mc_set((FXS.get("ico") if FXS is Dictionary else J.g(FXS, "ico")), html, t)
						pass
						if J.exc == null:
							for F in J.iter(J.mc_values((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")))):
								if J.eq((F.get("html") if F is Dictionary else J.g(F, "html")), html):
									J.sk((F.get("spr") if F is Dictionary else J.g(F, "spr")), "texture", t)
									fxFit(F)
									pass
								pass
							pass
		if J.exc != null:
			var e = J.exc_take()
			pass
		J.exc_restore(_xs2)
	if img is Dictionary: img["onload"] = _f1
	else: J.sk(img, "onload", _f1)
	var _f3 = func():
		return J.call_static("URL", "revokeObjectURL", [url])
	if img is Dictionary: img["onerror"] = _f3
	else: J.sk(img, "onerror", _f3)
	if img is Dictionary: img["src"] = url
	else: J.sk(img, "src", url)
	return null

static func fxFit(F = null):
	var z = J.div((J.n((F.get("s") if F is Dictionary else J.g(F, "s"))) * 72.0), 64.0)
	if (J.t(J.g((F.get("spr") if F is Dictionary else J.g(F, "spr")), "texture")) and (not J.eq(J.g((F.get("spr") if F is Dictionary else J.g(F, "spr")), "texture"), J.g(J.g(J.builtin("PIXI"), "Texture"), "EMPTY")))):
		J.sk((F.get("spr") if F is Dictionary else J.g(F, "spr")), "width", z)
		J.sk((F.get("spr") if F is Dictionary else J.g(F, "spr")), "height", z)
		pass
	J.sk((F.get("spr") if F is Dictionary else J.g(F, "spr")), "y", J.div((J.n((F.get("s") if F is Dictionary else J.g(F, "s"))) * 4.0), 64.0))

static func fxFighter(k = null, foe = null):
	var c = J.new_call(J.g(J.builtin("PIXI"), "Container"), [])
	var _f1 = func(t = null, add = null):
		var s = J.new_call(J.g(J.builtin("PIXI"), "Sprite"), [J.gi((FXS.get("tex") if FXS is Dictionary else J.g(FXS, "tex")), t)])
		J.mc_set((s.get("anchor") if s is Dictionary else J.g(s, "anchor")), 0.5)
		if (add is Array or add is Dictionary or (add and add == add)):
			if s is Dictionary: s["blendMode"] = "add"
			else: J.sk(s, "blendMode", "add")
			pass
		if s is Dictionary: s["visible"] = false
		else: J.sk(s, "visible", false)
		return s
	var sp = _f1
	var F = {"k": k, "foe": foe, "c": c, "x": 0.0, "y": 0.0, "cx": null, "cy": 0.0, "s": 0.0, "ph": fxR(0.0, 6.3), "a": [], "dead": null, "key": "", "html": ""}
	if F is Dictionary: F["shadow"] = J.fcall(sp, ["dot"])
	else: J.sk(F, "shadow", J.fcall(sp, ["dot"]))
	J.sk((F.get("shadow") if F is Dictionary else J.g(F, "shadow")), "tint", 0.0)
	J.sk((F.get("shadow") if F is Dictionary else J.g(F, "shadow")), "visible", true)
	if F is Dictionary: F["glow"] = J.fcall(sp, ["dot", 1.0])
	else: J.sk(F, "glow", J.fcall(sp, ["dot", 1.0]))
	if F is Dictionary: F["ring"] = J.fcall(sp, ["ring", 1.0])
	else: J.sk(F, "ring", J.fcall(sp, ["ring", 1.0]))
	if F is Dictionary: F["chg"] = J.fcall(sp, ["ring", 1.0])
	else: J.sk(F, "chg", J.fcall(sp, ["ring", 1.0]))
	J.sk((F.get("chg") if F is Dictionary else J.g(F, "chg")), "tint", J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "ember"))
	if F is Dictionary: F["bk"] = J.fcall(sp, ["ring", 1.0])
	else: J.sk(F, "bk", J.fcall(sp, ["ring", 1.0]))
	J.sk((F.get("bk") if F is Dictionary else J.g(F, "bk")), "tint", J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "ward"))
	if F is Dictionary: F["thr"] = J.fcall(sp, ["ring", 1.0])
	else: J.sk(F, "thr", J.fcall(sp, ["ring", 1.0]))
	J.sk((F.get("thr") if F is Dictionary else J.g(F, "thr")), "tint", 13189164.0)
	if F is Dictionary: F["body"] = J.new_call(J.g(J.builtin("PIXI"), "Container"), [])
	else: J.sk(F, "body", J.new_call(J.g(J.builtin("PIXI"), "Container"), []))
	if F is Dictionary: F["spr"] = J.new_call(J.g(J.builtin("PIXI"), "Sprite"), [J.g(J.g(J.builtin("PIXI"), "Texture"), "EMPTY")])
	else: J.sk(F, "spr", J.new_call(J.g(J.builtin("PIXI"), "Sprite"), [J.g(J.g(J.builtin("PIXI"), "Texture"), "EMPTY")]))
	J.mc_set(J.g((F.get("spr") if F is Dictionary else J.g(F, "spr")), "anchor"), 0.5, 1.0)
	J.mcall((F.get("body") if F is Dictionary else J.g(F, "body")), "addChild", [(F.get("spr") if F is Dictionary else J.g(F, "spr"))])
	if F is Dictionary: F["plate"] = J.new_call(J.g(J.builtin("PIXI"), "Graphics"), [])
	else: J.sk(F, "plate", J.new_call(J.g(J.builtin("PIXI"), "Graphics"), []))
	if F is Dictionary: F["name"] = J.new_call(J.g(J.builtin("PIXI"), "Text"), [{"text": "", "style": {"fontFamily": (FXS.get("fontH") if FXS is Dictionary else J.g(FXS, "fontH")), "fontSize": 13.0, "fontWeight": "600", "fill": J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "bone"), "stroke": {"color": 657414.0, "width": 3.0}}}])
	else: J.sk(F, "name", J.new_call(J.g(J.builtin("PIXI"), "Text"), [{"text": "", "style": {"fontFamily": (FXS.get("fontH") if FXS is Dictionary else J.g(FXS, "fontH")), "fontSize": 13.0, "fontWeight": "600", "fill": J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "bone"), "stroke": {"color": 657414.0, "width": 3.0}}}]))
	J.mc_set(J.g((F.get("name") if F is Dictionary else J.g(F, "name")), "anchor"), 0.5, 0.0)
	if F is Dictionary: F["tag"] = (J.new_call(J.g(J.builtin("PIXI"), "Text"), [{"text": "", "style": {"fontFamily": (FXS.get("font") if FXS is Dictionary else J.g(FXS, "font")), "fontSize": 11.0, "fontWeight": "700", "fill": 15038314.0, "stroke": {"color": 657414.0, "width": 3.0}}}]) if (foe is Array or foe is Dictionary or (foe and foe == foe)) else J.new_call(J.g(J.builtin("PIXI"), "Graphics"), []))
	else: J.sk(F, "tag", (J.new_call(J.g(J.builtin("PIXI"), "Text"), [{"text": "", "style": {"fontFamily": (FXS.get("font") if FXS is Dictionary else J.g(FXS, "font")), "fontSize": 11.0, "fontWeight": "700", "fill": 15038314.0, "stroke": {"color": 657414.0, "width": 3.0}}}]) if (foe is Array or foe is Dictionary or (foe and foe == foe)) else J.new_call(J.g(J.builtin("PIXI"), "Graphics"), [])))
	if (foe is Array or foe is Dictionary or (foe and foe == foe)):
		J.mc_set(J.g((F.get("tag") if F is Dictionary else J.g(F, "tag")), "anchor"), 0.5, 1.0)
		pass
	J.mcall(c, "addChild", [(F.get("shadow") if F is Dictionary else J.g(F, "shadow")), (F.get("thr") if F is Dictionary else J.g(F, "thr")), (F.get("glow") if F is Dictionary else J.g(F, "glow")), (F.get("ring") if F is Dictionary else J.g(F, "ring")), (F.get("chg") if F is Dictionary else J.g(F, "chg")), (F.get("body") if F is Dictionary else J.g(F, "body")), (F.get("bk") if F is Dictionary else J.g(F, "bk")), (F.get("plate") if F is Dictionary else J.g(F, "plate")), (F.get("name") if F is Dictionary else J.g(F, "name")), (F.get("tag") if F is Dictionary else J.g(F, "tag"))])
	if (foe is Array or foe is Dictionary or (foe and foe == foe)):
		if c is Dictionary: c["eventMode"] = "static"
		else: J.sk(c, "eventMode", "static")
		if c is Dictionary: c["cursor"] = "pointer"
		else: J.sk(c, "cursor", "pointer")
		var _f2 = func():
			var _xs3 = J.exc_save()
			if (foe is float and foe == 2.0):
				L_UiScreens.stageRaise(k)
				pass
			else:
				L_UiScreens.stageTap(k)
				pass
			pass
			if J.exc != null:
				var e = J.exc_take()
				pass
			J.exc_restore(_xs3)
		J.mcall(c, "on", ["pointertap", _f2])
		pass
	J.mcall((FXS.get("root") if FXS is Dictionary else J.g(FXS, "root")), "addChild", [c])
	J.mc_set((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), k, F)
	return F

static func fxTr(t = null):
	var _xs1 = J.exc_save()
	return (L_UiView.trText(t) if J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr") else t)
	pass
	if J.exc != null:
		var e = J.exc_take()
		return t
		pass
	J.exc_restore(_xs1)

static func fxFitText(T_ = null, s = null, w = null, two = null):
	var st = (T_.get("style") if T_ is Dictionary else J.g(T_, "style"))
	var fs = (st.get("fontSize") if st is Dictionary else J.g(st, "fontSize"))
	if st is Dictionary: st["wordWrap"] = false
	else: J.sk(st, "wordWrap", false)
	J.sk_acc(T_, "text", s)
	if J.le((T_.get("width") if T_ is Dictionary else J.g(T_, "width")), w):
		return null
		pass
	if st is Dictionary: st["fontSize"] = (J.n(fs) - 1.0)
	else: J.sk(st, "fontSize", (J.n(fs) - 1.0))
	if J.le((T_.get("width") if T_ is Dictionary else J.g(T_, "width")), w):
		return null
		pass
	if (two is Array or two is Dictionary or (two and two == two)):
		if st is Dictionary: st["wordWrap"] = true
		else: J.sk(st, "wordWrap", true)
		if st is Dictionary: st["breakWords"] = true
		else: J.sk(st, "breakWords", true)
		if st is Dictionary: st["wordWrapWidth"] = w
		else: J.sk(st, "wordWrapWidth", w)
		if st is Dictionary: st["align"] = "center"
		else: J.sk(st, "align", "center")
		J.sk_acc(T_, "text", s)
		pass
	var lim = ((J.n(fs) * 2.6) if (two is Array or two is Dictionary or (two and two == two)) else (J.n(fs) * 1.6))
	var n = (float(s.size()) if s is Array else J.length_(s))
	while (J.gt(n, 3.0) and (J.gt((T_.get("width") if T_ is Dictionary else J.g(T_, "width")), J.add(w, 1.0)) or J.gt((T_.get("height") if T_ is Dictionary else J.g(T_, "height")), lim))):
		n = J.n(n) + -1.0
		J.sk_acc(T_, "text", (J.s(J.mc_slice(s, 0.0, n)) + "…"))
		pass

static func fxUpd(F = null, p = null, cell = null, tg = null, r = null):
	var u = (p.get("u") if p is Dictionary else J.g(p, "u"))
	var s = (p.get("s") if p is Dictionary else J.g(p, "s"))
	var dead = J.le((u.get("hp") if u is Dictionary else J.g(u, "hp")), 0.0)
	var isP = J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p")
	var max_ = (L_GamePlayer.pMax() if (isP is Array or isP is Dictionary or (isP and isP == isP)) else (u.get("maxHp") if u is Dictionary else J.g(u, "maxHp")))
	if F is Dictionary: F["u"] = u
	else: J.sk(F, "u", u)
	if F is Dictionary: F["x"] = (p.get("x") if p is Dictionary else J.g(p, "x"))
	else: J.sk(F, "x", (p.get("x") if p is Dictionary else J.g(p, "x")))
	if F is Dictionary: F["y"] = (p.get("y") if p is Dictionary else J.g(p, "y"))
	else: J.sk(F, "y", (p.get("y") if p is Dictionary else J.g(p, "y")))
	if ((F.get("cx") if F is Dictionary else J.g(F, "cx")) == null):
		if F is Dictionary: F["cx"] = (p.get("x") if p is Dictionary else J.g(p, "x"))
		else: J.sk(F, "cx", (p.get("x") if p is Dictionary else J.g(p, "x")))
		if F is Dictionary: F["cy"] = (p.get("y") if p is Dictionary else J.g(p, "y"))
		else: J.sk(F, "cy", (p.get("y") if p is Dictionary else J.g(p, "y")))
		pass
	if ((F.get("dead") if F is Dictionary else J.g(F, "dead")) == null):
		if F is Dictionary: F["dead"] = dead
		else: J.sk(F, "dead", dead)
		pass
	var html = (L_UiIcons.ico("Necromancer", L_GamePlayer.pRankI(), {}) if (isP is Array or isP is Dictionary or (isP and isP == isP)) else L_UiIcons.ico((((u.get("base") if u is Dictionary else J.g(u, "base")) if J.t((u.get("base") if u is Dictionary else J.g(u, "base"))) else (u.get("kind") if u is Dictionary else J.g(u, "kind"))) if J.t(((u.get("base") if u is Dictionary else J.g(u, "base")) if J.t((u.get("base") if u is Dictionary else J.g(u, "base"))) else (u.get("kind") if u is Dictionary else J.g(u, "kind")))) else (u.get("name") if u is Dictionary else J.g(u, "name"))), (u.get("rankI") if u is Dictionary else J.g(u, "rankI")), {"boss": (u.get("boss") if u is Dictionary else J.g(u, "boss")), "secret": (u.get("secret") if u is Dictionary else J.g(u, "secret")), "elite": (u.get("elite") if u is Dictionary else J.g(u, "elite")), "stage": (u.get("stage") if u is Dictionary else J.g(u, "stage")), "role": (u.get("role") if u is Dictionary else J.g(u, "role"))}))
	if (not J.eq((F.get("html") if F is Dictionary else J.g(F, "html")), html)):
		if F is Dictionary: F["html"] = html
		else: J.sk(F, "html", html)
		var _t1 = fxIcoTex(html)
		J.sk((F.get("spr") if F is Dictionary else J.g(F, "spr")), "texture", (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else J.g(J.g(J.builtin("PIXI"), "Texture"), "EMPTY")))
		if F is Dictionary: F["s"] = 0.0
		else: J.sk(F, "s", 0.0)
		pass
	if (isP is Array or isP is Dictionary or (isP and isP == isP)):
		J.sk((F.get("spr") if F is Dictionary else J.g(F, "spr")), "tint", L_GamePhyl.formTint())
		pass
	if (not J.eq((F.get("s") if F is Dictionary else J.g(F, "s")), s)):
		if F is Dictionary: F["s"] = s
		else: J.sk(F, "s", s)
		fxFit(F)
		J.mc_set(J.g((F.get("shadow") if F is Dictionary else J.g(F, "shadow")), "scale"), J.div(J.n(s), 34.0), J.div(J.n(s), 120.0))
		J.mc_set(J.g((F.get("glow") if F is Dictionary else J.g(F, "glow")), "scale"), J.div(J.n(s), 26.0), J.div(J.n(s), 76.0))
		J.mc_set(J.g((F.get("ring") if F is Dictionary else J.g(F, "ring")), "scale"), J.div(J.n(s), 52.0), J.div(J.n(s), 150.0))
		J.mc_set(J.g((F.get("thr") if F is Dictionary else J.g(F, "thr")), "scale"), J.div(J.n(s), 44.0), J.div(J.n(s), 130.0))
		J.mc_set(J.g((F.get("bk") if F is Dictionary else J.g(F, "bk")), "position"), 0.0, ((-J.n(s)) * 0.5))
		J.sk((F.get("c") if F is Dictionary else J.g(F, "c")), "hitArea", J.new_call(J.g(J.builtin("PIXI"), "Rectangle"), [J.div((-J.n(cell)), 2.0), ((-J.n(s)) - 20.0), cell, J.add(s, 64.0)]))
		pass
	var nm = ((u.get("name") if u is Dictionary else J.g(u, "name")) if J.t((F.get("foe") if F is Dictionary else J.g(F, "foe"))) else ("You" if (isP is Array or isP is Dictionary or (isP and isP == isP)) else L_UiScreens.nick(u)))
	var st = fxStatus(u)
	var sel = (J.eq((r.get("target") if r is Dictionary else J.g(r, "target")), (u.get("id") if u is Dictionary else J.g(u, "id"))) if J.t(((not (dead is Array or dead is Dictionary or (dead and dead == dead))) if J.t((F.get("foe") if F is Dictionary else J.g(F, "foe"))) else (F.get("foe") if F is Dictionary else J.g(F, "foe")))) else ((not (dead is Array or dead is Dictionary or (dead and dead == dead))) if J.t((F.get("foe") if F is Dictionary else J.g(F, "foe"))) else (F.get("foe") if F is Dictionary else J.g(F, "foe"))))
	var ch = (L_GameGateRules.chargeInfo(u) if (J.t((F.get("foe") if F is Dictionary else J.g(F, "foe"))) and not (dead is Array or dead is Dictionary or (dead and dead == dead))) else null)
	var it = (L_GameGateRules.intentInfo(u) if ((J.t((F.get("foe") if F is Dictionary else J.g(F, "foe"))) and not (dead is Array or dead is Dictionary or (dead and dead == dead))) and not (ch is Array or ch is Dictionary or (ch and ch == ch))) else null)
	var kd = (J.g(J.fcall(L_GameGateRules.foeKnow, [u]), "dmg") if ((it is Array or it is Dictionary or (it and it == it)) and J.eq((it.get("k") if it is Dictionary else J.g(it, "k")), "atk")) else null)
	var lab = (("Charging: " + J.s((ch.get("name") if ch is Dictionary else J.g(ch, "name")))) if (ch is Array or ch is Dictionary or (ch and ch == ch)) else ((J.s((it.get("txt") if it is Dictionary else J.g(it, "txt"))) + ((" · " + J.s(L_UiScreens.aboutN(kd))) if (kd != null) else "")) if (it is Array or it is Dictionary or (it and it == it)) else ""))
	var kind = ("abil" if (ch is Array or ch is Dictionary or (ch and ch == ch)) else ((it.get("k") if it is Dictionary else J.g(it, "k")) if (it is Array or it is Dictionary or (it and it == it)) else ""))
	var bw = J.m_round(J.m_max_v([(J.n(s) * 1.2), (J.n(cell) * 0.94)]))
	var bb = J.m_round(J.m_min_v([(J.n(bw) * 0.9), (J.n(s) * 1.15)]))
	var kt = (L_GameKits.kitOf(u) if (((J.t((F.get("foe") if F is Dictionary else J.g(F, "foe"))) and not (dead is Array or dead is Dictionary or (dead and dead == dead))) and J.t(L_GameKits.kitOf(u))) and J.ge(L_GameGateRules.knowLv(u), 1.0)) else "")
	var th = (J.mc_get((FXS.get("thr") if FXS is Dictionary else J.g(FXS, "thr")), (F.get("k") if F is Dictionary else J.g(F, "k"))) if ((not J.t((F.get("foe") if F is Dictionary else J.g(F, "foe"))) and not (dead is Array or dead is Dictionary or (dead and dead == dead))) and J.t((FXS.get("thr") if FXS is Dictionary else J.g(FXS, "thr")))) else null)
	if F is Dictionary: F["pose"] = (J.g(L_FxCues.cueOf(((u.get("move") if u is Dictionary else J.g(u, "move")) if J.t((u.get("move") if u is Dictionary else J.g(u, "move"))) else (u.get("abil") if u is Dictionary else J.g(u, "abil")))), "pose") if (ch is Array or ch is Dictionary or (ch and ch == ch)) else null)
	else: J.sk(F, "pose", (J.g(L_FxCues.cueOf(((u.get("move") if u is Dictionary else J.g(u, "move")) if J.t((u.get("move") if u is Dictionary else J.g(u, "move"))) else (u.get("abil") if u is Dictionary else J.g(u, "abil")))), "pose") if (ch is Array or ch is Dictionary or (ch and ch == ch)) else null))
	J.sk((F.get("thr") if F is Dictionary else J.g(F, "thr")), "visible", (not not (th is Array or th is Dictionary or (th and th == th))))
	var key = J.mc_join([nm, (u.get("hp") if u is Dictionary else J.g(u, "hp")), max_, s, bw, dead, J.mc_join(st, ","), sel, lab, kind, J.mc_has(tg, (F.get("k") if F is Dictionary else J.g(F, "k"))), (L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), ((u.get("shield") if u is Dictionary else J.g(u, "shield")) if (isP is Array or isP is Dictionary or (isP and isP == isP)) else 0.0), kt], "|")
	if J.eq(key, (F.get("key") if F is Dictionary else J.g(F, "key"))):
		return null
		pass
	if F is Dictionary: F["key"] = key
	else: J.sk(F, "key", key)
	J.sk(J.g((F.get("name") if F is Dictionary else J.g(F, "name")), "style"), "fill", (J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "gold") if (J.t((u.get("boss") if u is Dictionary else J.g(u, "boss"))) or J.t((u.get("elite") if u is Dictionary else J.g(u, "elite")))) else J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "bone")))
	J.sk(J.g((F.get("name") if F is Dictionary else J.g(F, "name")), "style"), "fontSize", (12.0 if J.lt(s, 56.0) else 14.0))
	fxFitText((F.get("name") if F is Dictionary else J.g(F, "name")), fxTr(nm), bw, true)
	J.sk((F.get("name") if F is Dictionary else J.g(F, "name")), "y", 6.0)
	var g = J.mc_clear((F.get("plate") if F is Dictionary else J.g(F, "plate")))
	var by = J.add(J.add(J.g((F.get("name") if F is Dictionary else J.g(F, "name")), "y"), J.g((F.get("name") if F is Dictionary else J.g(F, "name")), "height")), 2.0)
	var w = J.m_max_v([0.0, J.m_min_v([1.0, J.div(J.n((u.get("hp") if u is Dictionary else J.g(u, "hp"))), J.n(max_))])])
	J.mc_fill(J.mcall(J.mc_fill(J.mcall(g, "rect", [(J.div((-J.n(bb)), 2.0) - 1.0), (J.n(by) - 1.0), J.add(bb, 2.0), 8.0]), {"color": 657414.0, "alpha": 0.85}), "rect", [J.div((-J.n(bb)), 2.0), by, (J.n(bb) * J.n(w)), 6.0]), (12073514.0 if J.t((F.get("foe") if F is Dictionary else J.g(F, "foe"))) else 7313996.0))
	if ((isP is Array or isP is Dictionary or (isP and isP == isP)) and J.gt((u.get("shield") if u is Dictionary else J.g(u, "shield")), 0.0)):
		J.mc_fill(J.mcall(g, "rect", [J.div((-J.n(bb)), 2.0), by, (J.n(bb) * J.m_min_v([1.0, J.div(J.n((u.get("shield") if u is Dictionary else J.g(u, "shield"))), J.n(max_))])), 2.0]), J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "ward"))
		pass
	var _f2 = func(c = null, i = null, a = null):
		var x = ((J.n(i) - J.div(((float(a.size()) if a is Array else J.length_(a)) - 1.0), 2.0)) * 8.0)
		J.mcall(J.mc_fill(J.mcall(g, "poly", [[x, J.add(by, 10.0), J.add(x, 3.0), J.add(by, 13.0), x, J.add(by, 16.0), (J.n(x) - 3.0), J.add(by, 13.0)]]), c), "stroke", [{"width": 1.0, "color": 657414.0, "alpha": 0.8}])
	J.mc_forEach(J.mc_slice(st, 0.0, 6.0), _f2)
	if ((kt is Array or kt is Dictionary or (kt and kt == kt)) and J.t(J.gi(L_FxCues.KIT_FX, kt))):
		var x0 = (J.div(J.n(bb), 2.0) + 4.0)
		var y0 = (J.n(by) - 2.0)
		for pl in J.iter(J.g(J.gi(L_FxCues.KIT_FX, kt), "g")):
			var _f3 = func(v = null, i_1 = null):
				return J.add(v, (y0 if J.t(J.mod(i_1, 2.0)) else x0))
			J.mcall(J.mc_fill(J.mcall(g, "poly", [J.mc_map(pl, _f3)]), J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "bone")), "stroke", [{"width": 1.0, "color": 657414.0, "alpha": 0.9}])
			pass
		pass
	J.sk((F.get("glow") if F is Dictionary else J.g(F, "glow")), "visible", (not not J.t((float(st.size()) if st is Array else J.length_(st)))))
	if J.t((float(st.size()) if st is Array else J.length_(st))):
		J.sk((F.get("glow") if F is Dictionary else J.g(F, "glow")), "tint", (st[0] if st is Array and st.size() > 0 else J.gi(st, 0.0)))
		J.sk((F.get("glow") if F is Dictionary else J.g(F, "glow")), "alpha", 0.45)
		pass
	J.sk((F.get("ring") if F is Dictionary else J.g(F, "ring")), "visible", sel)
	J.sk((F.get("ring") if F is Dictionary else J.g(F, "ring")), "tint", J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "bone"))
	J.sk((F.get("chg") if F is Dictionary else J.g(F, "chg")), "visible", (not not (ch is Array or ch is Dictionary or (ch and ch == ch))))
	if J.t((F.get("foe") if F is Dictionary else J.g(F, "foe"))):
		J.sk(J.g((F.get("tag") if F is Dictionary else J.g(F, "tag")), "style"), "fill", (J.gi(INT_COL, kind) if J.t(J.gi(INT_COL, kind)) else J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "bone")))
		J.sk(J.g((F.get("tag") if F is Dictionary else J.g(F, "tag")), "style"), "fontSize", (11.0 if J.lt(s, 56.0) else 12.0))
		fxFitText((F.get("tag") if F is Dictionary else J.g(F, "tag")), fxTr(lab), J.m_max_v([(J.n(cell) * 0.96), 70.0]))
		J.sk((F.get("tag") if F is Dictionary else J.g(F, "tag")), "y", ((-J.n(s)) - 4.0))
		pass
	else:
		J.mc_clear((F.get("tag") if F is Dictionary else J.g(F, "tag")))
		if J.mc_has(tg, (F.get("k") if F is Dictionary else J.g(F, "k"))):
			J.mcall(J.mc_fill(J.mcall((F.get("tag") if F is Dictionary else J.g(F, "tag")), "poly", [[(-6.0), ((-J.n(s)) - 12.0), 6.0, ((-J.n(s)) - 12.0), 0.0, ((-J.n(s)) - 4.0)]]), 13189164.0), "stroke", [{"width": 1.5, "color": 657414.0}])
			pass
		pass

static func fxStage():
	var A_ = (FXS.get("app") if FXS is Dictionary else J.g(FXS, "app"))
	if not (A_ is Array or A_ is Dictionary or (A_ and A_ == A_)):
		return null
		pass
	var _t1 = (L_GameData.S if J.t((not J.eq(J.typeof_(L_GameData.S), "undefined"))) else (not J.eq(J.typeof_(L_GameData.S), "undefined")))
	var rs = (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise") if J.t(((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)) else ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1))
	var _t2 = (L_GameData.S if J.t((not J.eq(J.typeof_(L_GameData.S), "undefined"))) else (not J.eq(J.typeof_(L_GameData.S), "undefined")))
	var _t3 = ((J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle") if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")) else rs) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var host = (J.mcall(L_UiIcons.app, "querySelector", [".stage"]) if J.t(((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)) else ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3))
	if not (host is Array or host is Dictionary or (host and host == host)):
		if FXS is Dictionary: FXS["md"] = null
		else: J.sk(FXS, "md", null)
		if J.t(J.g((A_.get("canvas") if A_ is Dictionary else J.g(A_, "canvas")), "parentNode")):
			J.mcall(J.g((A_.get("canvas") if A_ is Dictionary else J.g(A_, "canvas")), "parentNode"), "removeChild", [(A_.get("canvas") if A_ is Dictionary else J.g(A_, "canvas"))])
			pass
		J.mcall((A_.get("ticker") if A_ is Dictionary else J.g(A_, "ticker")), "stop", [])
		if (J.t(J.g((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), "size")) or J.t(J.length_((FXS.get("nums") if FXS is Dictionary else J.g(FXS, "nums"))))):
			var _f4 = func(F = null):
				return J.mcall((F.get("c") if F is Dictionary else J.g(F, "c")), "destroy", [{"children": true}])
			J.mc_forEach((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), _f4)
			J.mc_clear((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")))
			var _f5 = func(n = null):
				return J.mcall((n.get("T") if n is Dictionary else J.g(n, "T")), "destroy", [])
			J.mc_forEach((FXS.get("nums") if FXS is Dictionary else J.g(FXS, "nums")), _f5)
			if FXS is Dictionary: FXS["nums"] = []
			else: J.sk(FXS, "nums", [])
			pass
		if (J.t((FXS.get("ph") if FXS is Dictionary else J.g(FXS, "ph"))) and J.t(J.g((FXS.get("ph") if FXS is Dictionary else J.g(FXS, "ph")), "T"))):
			J.mcall(J.g((FXS.get("ph") if FXS is Dictionary else J.g(FXS, "ph")), "T"), "destroy", [])
			pass
		if FXS is Dictionary: FXS["ph"] = null
		else: J.sk(FXS, "ph", null)
		if FXS is Dictionary: FXS["nud"] = 0.0
		else: J.sk(FXS, "nud", 0.0)
		if FXS is Dictionary: FXS["slow"] = 0.0
		else: J.sk(FXS, "slow", 0.0)
		if FXS is Dictionary: FXS["hs"] = 0.0
		else: J.sk(FXS, "hs", 0.0)
		return null
		pass
	if (not J.eq(J.g((A_.get("canvas") if A_ is Dictionary else J.g(A_, "canvas")), "parentNode"), host)):
		J.mcall(host, "appendChild", [(A_.get("canvas") if A_ is Dictionary else J.g(A_, "canvas"))])
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var fresh = (not J.t(J.g((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), "size")))
	var from = (FXS.get("md") if FXS is Dictionary else J.g(FXS, "md"))
	var W = J.m_max_v([200.0, J.bor((host.get("clientWidth") if host is Dictionary else J.g(host, "clientWidth")), 0.0)])
	var all = J.mc_concat([(L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))], (L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")))
	var foes = (fxBodies(r) if (rs is Array or rs is Dictionary or (rs and rs == rs)) else (r.get("enemies") if r is Dictionary else J.g(r, "enemies")))
	var fk = (2.0 if (rs is Array or rs is Dictionary or (rs and rs == rs)) else 1.0)
	var _f6 = func(_p0 = null):
		var l = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
		var k = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
		var foe = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
		var _f7 = func(u = null):
			return J.eq(L_GameGateRules.rowOf(u), k)
		return {"foe": foe, "u": J.mc_filter(l, _f7)}
	var _f8 = func(l_1 = null):
		return J.length_((l_1.get("u") if l_1 is Dictionary else J.g(l_1, "u")))
	var L_ = J.mc_filter(J.mc_map([[foes, "b", fk], [foes, "f", fk], [all, "f", 0.0], [all, "b", 0.0]], _f6), _f8)
	var _f9 = func(l_2 = null):
		return J.length_((l_2.get("u") if l_2 is Dictionary else J.g(l_2, "u")))
	var n_1 = J.m_max_v(J.concat_all([[3.0], J.to_array(J.mc_map(L_, _f9))]))
	var cell = J.div(J.n(W), J.n(n_1))
	var s = J.m_round(J.m_max_v([(40.0 if J.lt(W, 520.0) else 56.0), J.m_min_v([96.0, (J.n(cell) * 0.72)])]))
	var pos = J.new_obj("Map", [])
	var tg = J.new_obj("Set", [])
	if not (rs is Array or rs is Dictionary or (rs and rs == rs)):
		for e in J.iter((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))):
			var i = (L_GameGateRules.intentInfo(e) if J.t(J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0)) else J.gt((e.get("hp") if e is Dictionary else J.g(e, "hp")), 0.0))
			if (((i is Array or i is Dictionary or (i and i == i)) and J.eq((i.get("k") if i is Dictionary else J.g(i, "k")), "atk")) and J.t((i.get("tg") if i is Dictionary else J.g(i, "tg")))):
				J.mc_add(tg, L_GameRuns.fxKey((i.get("tg") if i is Dictionary else J.g(i, "tg"))))
				pass
			pass
		pass
	if FXS is Dictionary: FXS["thr"] = (null if (rs is Array or rs is Dictionary or (rs and rs == rs)) else L_FxCues.threatMap())
	else: J.sk(FXS, "thr", (null if (rs is Array or rs is Dictionary or (rs and rs == rs)) else L_FxCues.threatMap()))
	var y = [null]
	y[0] = 6.0
	var mid = 0.0
	for l_3 in J.iter(L_):
		if (not J.t((l_3.get("foe") if l_3 is Dictionary else J.g(l_3, "foe"))) and not (mid is Array or mid is Dictionary or (mid and mid == mid))):
			mid = J.add(y[0], 4.0)
			y[0] = J.add(y[0], 12.0)
			pass
		var _f10 = func(u_1 = null):
			return (u_1.get("boss") if u_1 is Dictionary else J.g(u_1, "boss"))
		var big = (1.3 if J.mc_some((l_3.get("u") if l_3 is Dictionary else J.g(l_3, "u")), _f10) else 1.0)
		y[0] = J.add(y[0], ((26.0 if J.t((l_3.get("foe") if l_3 is Dictionary else J.g(l_3, "foe"))) else 16.0) + ((J.n(s) * J.n(big)) * 1.08)))
		var _f11 = func(u_2 = null, i_1 = null):
			return J.mc_set(pos, J.s(L_GameRuns.fxKey(u_2)), {"u": u_2, "foe": (l_3.get("foe") if l_3 is Dictionary else J.g(l_3, "foe")), "x": J.m_round((J.div((J.n(W) - (J.length_((l_3.get("u") if l_3 is Dictionary else J.g(l_3, "u"))) * J.n(cell))), 2.0) + (J.n(cell) * J.n(J.add(i_1, 0.5))))), "y": J.m_round(y[0]), "s": J.m_round((J.n(s) * (1.3 if J.t((u_2.get("boss") if u_2 is Dictionary else J.g(u_2, "boss"))) else 1.0)))})
		J.mc_forEach((l_3.get("u") if l_3 is Dictionary else J.g(l_3, "u")), _f11)
		if l_3 is Dictionary: l_3["y"] = J.m_round(y[0])
		else: J.sk(l_3, "y", J.m_round(y[0]))
		y[0] = J.add(y[0], 52.0)
		pass
	var H = J.m_round(y[0])
	J.sk((host.get("style") if host is Dictionary else J.g(host, "style")), "height", (J.s(H) + "px"))
	if ((not J.eq(H, (FXS.get("h") if FXS is Dictionary else J.g(FXS, "h")))) or (not J.eq(W, (FXS.get("W") if FXS is Dictionary else J.g(FXS, "W"))))):
		if FXS is Dictionary: FXS["h"] = H
		else: J.sk(FXS, "h", H)
		if FXS is Dictionary: FXS["W"] = W
		else: J.sk(FXS, "W", W)
		J.mcall((A_.get("renderer") if A_ is Dictionary else J.g(A_, "renderer")), "resize", [W, H])
		pass
	var _f12 = func(l_4 = null):
		return (l_4.get("y") if l_4 is Dictionary else J.g(l_4, "y"))
	var lk = ((J.s(W) + ":") + J.mc_join(J.mc_map(L_, _f12), ","))
	if (not J.eq(lk, (FXS.get("lk") if FXS is Dictionary else J.g(FXS, "lk")))):
		if FXS is Dictionary: FXS["lk"] = lk
		else: J.sk(FXS, "lk", lk)
		var _f13 = func(c = null):
			return J.mcall(c, "destroy", [])
		J.mc_forEach(J.mcall((FXS.get("floor") if FXS is Dictionary else J.g(FXS, "floor")), "removeChildren", []), _f13)
		J.mc_clear((FXS.get("floor") if FXS is Dictionary else J.g(FXS, "floor")))
		for l_5 in J.iter(L_):
			var b = J.new_call(J.g(J.builtin("PIXI"), "Sprite"), [J.g((FXS.get("tex") if FXS is Dictionary else J.g(FXS, "tex")), "dot")])
			J.mc_set((b.get("anchor") if b is Dictionary else J.g(b, "anchor")), 0.5)
			if b is Dictionary: b["tint"] = 0.0
			else: J.sk(b, "tint", 0.0)
			if b is Dictionary: b["alpha"] = 0.5
			else: J.sk(b, "alpha", 0.5)
			J.mc_set((b.get("position") if b is Dictionary else J.g(b, "position")), J.div(J.n(W), 2.0), J.add((l_5.get("y") if l_5 is Dictionary else J.g(l_5, "y")), 2.0))
			J.mc_set((b.get("scale") if b is Dictionary else J.g(b, "scale")), J.div(J.n(W), 26.0), J.div(J.n(s), 70.0))
			J.mcall((FXS.get("floor") if FXS is Dictionary else J.g(FXS, "floor")), "addChild", [b])
			pass
		if (mid is Array or mid is Dictionary or (mid and mid == mid)):
			J.mc_fill(J.mcall(J.mc_fill(J.mcall((FXS.get("floor") if FXS is Dictionary else J.g(FXS, "floor")), "rect", [(J.n(W) * 0.08), mid, (J.n(W) * 0.84), 1.0]), {"color": J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "bone"), "alpha": 0.16}), "rect", [(J.n(W) * 0.2), J.add(mid, 2.0), (J.n(W) * 0.6), 1.0]), {"color": 0.0, "alpha": 0.5})
			pass
		pass
	fxStageBg()
	for _it14 in J.iter(pos):
		var k_1 = (_it14[0] if _it14 is Array and _it14.size() > 0 else J.gi(_it14, 0.0))
		var p = (_it14[1] if _it14 is Array and _it14.size() > 1 else J.gi(_it14, 1.0))
		var nw = (not J.mc_has((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), k_1))
		var _t15 = J.mc_get((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), k_1)
		var F_1 = (_t15 if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else fxFighter(k_1, (p.get("foe") if p is Dictionary else J.g(p, "foe"))))
		if J.eq((p.get("foe") if p is Dictionary else J.g(p, "foe")), 2.0):
			fxBodyUpd(F_1, p, cell, ((from is String and from == "battle") if (nw is Array or nw is Dictionary or (nw and nw == nw)) else nw))
			pass
		else:
			fxUpd(F_1, p, cell, tg, r)
			if ((((nw is Array or nw is Dictionary or (nw and nw == nw)) and (rs is Array or rs is Dictionary or (rs and rs == rs))) and not (fresh is Array or fresh is Dictionary or (fresh and fresh == fresh))) and not J.t((p.get("foe") if p is Dictionary else J.g(p, "foe")))):
				fxAnim(F_1, "spawn", 650.0, 500.0)
				pass
			pass
		J.sk((F_1.get("c") if F_1 is Dictionary else J.g(F_1, "c")), "zIndex", (p.get("y") if p is Dictionary else J.g(p, "y")))
		pass
	for _it16 in J.iter((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f"))):
		var k_2 = (_it16[0] if _it16 is Array and _it16.size() > 0 else J.gi(_it16, 0.0))
		var F_2 = (_it16[1] if _it16 is Array and _it16.size() > 1 else J.gi(_it16, 1.0))
		if not J.mc_has(pos, k_2):
			J.mcall((F_2.get("c") if F_2 is Dictionary else J.g(F_2, "c")), "destroy", [{"children": true}])
			J.mc_delete((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), k_2)
			pass
		pass
	if (fresh is Array or fresh is Dictionary or (fresh and fresh == fresh)):
		if FXS is Dictionary: FXS["seen"] = (r.get("fx") if r is Dictionary else J.g(r, "fx"))
		else: J.sk(FXS, "seen", (r.get("fx") if r is Dictionary else J.g(r, "fx")))
		if (J.t((r.get("cmd") if r is Dictionary else J.g(r, "cmd"))) and J.t(J.g((r.get("cmd") if r is Dictionary else J.g(r, "cmd")), "guard"))):
			if FXS is Dictionary: FXS["gcmd"] = (r.get("cmd") if r is Dictionary else J.g(r, "cmd"))
			else: J.sk(FXS, "gcmd", (r.get("cmd") if r is Dictionary else J.g(r, "cmd")))
			pass
		pass
	if FXS is Dictionary: FXS["md"] = (L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))
	else: J.sk(FXS, "md", (L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")))
	J.mcall((A_.get("ticker") if A_ is Dictionary else J.g(A_, "ticker")), "start", [])

static func fxBodies(r = null):
	var _f1 = func(c = null):
		var _f2 = func(e = null):
			return J.eq(("c" + J.s((e.get("id") if e is Dictionary else J.g(e, "id")))), (c.get("id") if c is Dictionary else J.g(c, "id")))
		var i = J.mc_findIndex((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f2)
		return (1000.0 if J.lt(i, 0.0) else i)
	var at = _f1
	var _f3 = func(a = null, b = null):
		return (J.n(J.fcall(at, [a])) - J.n(J.fcall(at, [b])))
	return J.mc_sort(J.mc_slice((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))), _f3)

static func fxBodyUpd(F = null, p = null, cell = null, fall = null):
	var c = (p.get("u") if p is Dictionary else J.g(p, "u"))
	var s = (p.get("s") if p is Dictionary else J.g(p, "s"))
	var res = ((c.get("result") if c is Dictionary else J.g(c, "result")) if J.t((c.get("tried") if c is Dictionary else J.g(c, "tried"))) else null)
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	if F is Dictionary: F["u"] = c
	else: J.sk(F, "u", c)
	if F is Dictionary: F["x"] = (p.get("x") if p is Dictionary else J.g(p, "x"))
	else: J.sk(F, "x", (p.get("x") if p is Dictionary else J.g(p, "x")))
	if F is Dictionary: F["y"] = (p.get("y") if p is Dictionary else J.g(p, "y"))
	else: J.sk(F, "y", (p.get("y") if p is Dictionary else J.g(p, "y")))
	if ((F.get("cx") if F is Dictionary else J.g(F, "cx")) == null):
		if F is Dictionary: F["cx"] = (p.get("x") if p is Dictionary else J.g(p, "x"))
		else: J.sk(F, "cx", (p.get("x") if p is Dictionary else J.g(p, "x")))
		if F is Dictionary: F["cy"] = (p.get("y") if p is Dictionary else J.g(p, "y"))
		else: J.sk(F, "cy", (p.get("y") if p is Dictionary else J.g(p, "y")))
		pass
	if ((F.get("res") if F is Dictionary else J.g(F, "res")) == null):
		if F is Dictionary: F["res"] = res
		else: J.sk(F, "res", res)
		if F is Dictionary: F["gone"] = (not not (res is Array or res is Dictionary or (res and res == res)))
		else: J.sk(F, "gone", (not not (res is Array or res is Dictionary or (res and res == res))))
		if ((fall is Array or fall is Dictionary or (fall and fall == fall)) and not (res is Array or res is Dictionary or (res and res == res))):
			fxAnim(F, "fall", 150.0, 450.0)
			pass
		pass
	else:
		if (not J.eq(res, (F.get("res") if F is Dictionary else J.g(F, "res")))):
			if F is Dictionary: F["res"] = res
			else: J.sk(F, "res", res)
			fxAnim(F, ("rise" if (res is String and res == "raised") else "dust"), 0.0, (1300.0 if (res is String and res == "raised") else 850.0))
			if ((not (res is String and res == "raised")) and J.t((FXL.get("root") if FXL is Dictionary else J.g(FXL, "root")))):
				var b = fxStageRect((F.get("k") if F is Dictionary else J.g(F, "k")))
				if (b is Array or b is Dictionary or (b and b == b)):
					fxDeath({"x": (b.get("x") if b is Dictionary else J.g(b, "x")), "y": J.add((b.get("y") if b is Dictionary else J.g(b, "y")), (J.n((b.get("h") if b is Dictionary else J.g(b, "h"))) * 0.55)), "w": (b.get("w") if b is Dictionary else J.g(b, "w")), "h": (J.n((b.get("h") if b is Dictionary else J.g(b, "h"))) * 0.45)}, 80.0, (FXL.get("col") if FXL is Dictionary else J.g(FXL, "col")), false)
					fxGo()
					pass
				pass
			pass
	if not J.t((F.get("arc") if F is Dictionary else J.g(F, "arc"))):
		if F is Dictionary: F["arc"] = J.new_call(J.g(J.builtin("PIXI"), "Graphics"), [])
		else: J.sk(F, "arc", J.new_call(J.g(J.builtin("PIXI"), "Graphics"), []))
		J.mcall((F.get("c") if F is Dictionary else J.g(F, "c")), "addChildAt", [(F.get("arc") if F is Dictionary else J.g(F, "arc")), 1.0])
		pass
	var html = L_UiIcons.ico((c.get("base") if c is Dictionary else J.g(c, "base")), (c.get("rankI") if c is Dictionary else J.g(c, "rankI")), {"boss": (c.get("boss") if c is Dictionary else J.g(c, "boss")), "elite": (c.get("elite") if c is Dictionary else J.g(c, "elite"))})
	if (not J.eq((F.get("html") if F is Dictionary else J.g(F, "html")), html)):
		if F is Dictionary: F["html"] = html
		else: J.sk(F, "html", html)
		var _t1 = fxIcoTex(html)
		J.sk((F.get("spr") if F is Dictionary else J.g(F, "spr")), "texture", (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else J.g(J.g(J.builtin("PIXI"), "Texture"), "EMPTY")))
		if F is Dictionary: F["s"] = 0.0
		else: J.sk(F, "s", 0.0)
		pass
	if (not J.eq((F.get("s") if F is Dictionary else J.g(F, "s")), s)):
		if F is Dictionary: F["s"] = s
		else: J.sk(F, "s", s)
		fxFit(F)
		J.mc_set(J.g((F.get("shadow") if F is Dictionary else J.g(F, "shadow")), "scale"), J.div(J.n(s), 24.0), J.div(J.n(s), 110.0))
		J.mc_set(J.g((F.get("glow") if F is Dictionary else J.g(F, "glow")), "scale"), J.div(J.n(s), 20.0), J.div(J.n(s), 40.0))
		J.sk((F.get("glow") if F is Dictionary else J.g(F, "glow")), "tint", J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "soul"))
		J.sk((F.get("c") if F is Dictionary else J.g(F, "c")), "hitArea", J.new_call(J.g(J.builtin("PIXI"), "Rectangle"), [J.div((-J.n(cell)), 2.0), ((-J.n(s)) * 0.8), cell, ((J.n(s) * 0.8) + 48.0)]))
		pass
	var _t2 = ((not J.t(L_GameRuns.soulBound(c))) if J.t((not (res is Array or res is Dictionary or (res and res == res)))) else (not (res is Array or res is Dictionary or (res and res == res))))
	var _t4 = (J.ge((P_.get("mana") if P_ is Dictionary else J.g(P_, "mana")), L_GameRuns.raiseCost(c)) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)
	var _t5 = _t4
	if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)):
		var _t6 = J.lt(L_GameSkillsMarket.armyUsed(), L_GamePlayer.slots())
		_t5 = (_t6 if _t6 else L_GamePhasesTown.reserveRoom())
	var can = _t5
	var ch = L_GameRuns.raiseChance(c)
	var K = (J.gi(L_GameGateRules.CORPSE_CONDS, (c.get("cd") if c is Dictionary else J.g(c, "cd"))) if J.t((c.get("cd") if c is Dictionary else J.g(c, "cd"))) else (c.get("cd") if c is Dictionary else J.g(c, "cd")))
	if F is Dictionary: F["can"] = can
	else: J.sk(F, "can", can)
	J.sk((F.get("c") if F is Dictionary else J.g(F, "c")), "eventMode", ("none" if (res is Array or res is Dictionary or (res and res == res)) else "static"))
	J.sk((F.get("c") if F is Dictionary else J.g(F, "c")), "cursor", ("pointer" if (can is Array or can is Dictionary or (can and can == can)) else "default"))
	var key = J.mc_join([(c.get("name") if c is Dictionary else J.g(c, "name")), s, ch, can, (not not (res is Array or res is Dictionary or (res and res == res))), (L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang"))], "|")
	if J.eq(key, (F.get("key") if F is Dictionary else J.g(F, "key"))):
		return null
		pass
	if F is Dictionary: F["key"] = key
	else: J.sk(F, "key", key)
	J.sk(J.g((F.get("name") if F is Dictionary else J.g(F, "name")), "style"), "fill", (J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "gold") if (J.t((c.get("boss") if c is Dictionary else J.g(c, "boss"))) or J.t((c.get("elite") if c is Dictionary else J.g(c, "elite")))) else J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "bone")))
	J.sk(J.g((F.get("name") if F is Dictionary else J.g(F, "name")), "style"), "fontSize", (12.0 if J.lt(s, 56.0) else 13.0))
	fxFitText((F.get("name") if F is Dictionary else J.g(F, "name")), fxTr((c.get("name") if c is Dictionary else J.g(c, "name"))), J.m_round(J.m_max_v([(J.n(s) * 1.2), (J.n(cell) * 0.94)])), true)
	J.sk((F.get("name") if F is Dictionary else J.g(F, "name")), "y", 6.0)
	J.mc_set(J.g((F.get("tag") if F is Dictionary else J.g(F, "tag")), "anchor"), 0.5, 0.0)
	J.sk(J.g((F.get("tag") if F is Dictionary else J.g(F, "tag")), "style"), "fill", (J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "soul") if (can is Array or can is Dictionary or (can and can == can)) else J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "ash")))
	J.sk(J.g((F.get("tag") if F is Dictionary else J.g(F, "tag")), "style"), "fontSize", 13.0)
	J.sk_acc((F.get("tag") if F is Dictionary else J.g(F, "tag")), "text", (J.s(ch) + "%"))
	J.sk((F.get("tag") if F is Dictionary else J.g(F, "tag")), "y", J.add(J.add(J.g((F.get("name") if F is Dictionary else J.g(F, "name")), "y"), J.g((F.get("name") if F is Dictionary else J.g(F, "name")), "height")), 1.0))
	var R = (J.n(s) * 0.64)
	var a0 = J.div((-PI), 2.0)
	var g = J.mc_clear((F.get("arc") if F is Dictionary else J.g(F, "arc")))
	J.mc_set(J.g((F.get("arc") if F is Dictionary else J.g(F, "arc")), "position"), 0.0, ((-J.n(s)) * 0.1))
	J.mc_set(J.g((F.get("arc") if F is Dictionary else J.g(F, "arc")), "scale"), 1.0, 0.42)
	J.mcall(J.mcall(g, "circle", [0.0, 0.0, R]), "stroke", [{"width": 5.0, "color": 657414.0, "alpha": 0.65}])
	if J.gt(ch, 0.0):
		J.mcall(J.mcall(J.mcall(g, "moveTo", [0.0, (-J.n(R))]), "arc", [0.0, 0.0, R, a0, J.add(a0, ((PI * 2.0) * J.m_min_v([1.0, J.div(J.n(ch), 100.0)])))]), "stroke", [{"width": 3.5, "color": (J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "soul") if (can is Array or can is Dictionary or (can and can == can)) else J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "ash")), "alpha": (1.0 if (can is Array or can is Dictionary or (can and can == can)) else 0.6)}])
		pass
	var pl = J.mc_clear((F.get("plate") if F is Dictionary else J.g(F, "plate")))
	if (K is Array or K is Dictionary or (K and K == K)):
		var x = (J.div(J.n(J.g((F.get("tag") if F is Dictionary else J.g(F, "tag")), "width")), 2.0) + 9.0)
		var y = J.add(J.g((F.get("tag") if F is Dictionary else J.g(F, "tag")), "y"), 7.0)
		var up = J.gt((K.get("raise") if K is Dictionary else J.g(K, "raise")), 0.0)
		J.mcall(J.mc_fill(J.mcall(pl, "poly", [([(J.n(x) - 5.0), J.add(y, 3.0), J.add(x, 5.0), J.add(y, 3.0), x, (J.n(y) - 5.0)] if (up is Array or up is Dictionary or (up and up == up)) else [(J.n(x) - 5.0), (J.n(y) - 3.0), J.add(x, 5.0), (J.n(y) - 3.0), x, J.add(y, 5.0)])]), (J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "soul") if (up is Array or up is Dictionary or (up and up == up)) else 13189164.0)), "stroke", [{"width": 1.5, "color": 657414.0}])
		pass

static func fxEase(k = null):
	return (1.0 - ((1.0 - J.n(k)) * (1.0 - J.n(k))))

static func fxBodyStep(F = null, dt = null, T_ = null):
	var e = J.m_min_v([1.0, J.div(J.n(dt), 120.0)])
	var _o1 = F
	var _t2 = J.add((_o1.get("cx") if _o1 is Dictionary else J.g(_o1, "cx")), ((J.n((F.get("x") if F is Dictionary else J.g(F, "x"))) - J.n((F.get("cx") if F is Dictionary else J.g(F, "cx")))) * J.n(e)))
	if _o1 is Dictionary: _o1["cx"] = _t2
	else: J.sk(_o1, "cx", _t2)
	var _o3 = F
	var _t4 = J.add((_o3.get("cy") if _o3 is Dictionary else J.g(_o3, "cy")), ((J.n((F.get("y") if F is Dictionary else J.g(F, "y"))) - J.n((F.get("cy") if F is Dictionary else J.g(F, "cy")))) * J.n(e)))
	if _o3 is Dictionary: _o3["cy"] = _t4
	else: J.sk(_o3, "cy", _t4)
	var up = 0.0
	var rk = (-1.0)
	var dk = (-1.0)
	var i = (J.length_((F.get("a") if F is Dictionary else J.g(F, "a"))) - 1.0)
	var _first5 = true
	while true:
		if not _first5:
			i = J.n(i) + -1.0
			pass
		_first5 = false
		if not (J.ge(i, 0.0)):
			break
		var a = J.gi((F.get("a") if F is Dictionary else J.g(F, "a")), i)
		var _o6 = a
		var _t7 = J.add((_o6.get("age") if _o6 is Dictionary else J.g(_o6, "age")), dt)
		if _o6 is Dictionary: _o6["age"] = _t7
		else: J.sk(_o6, "age", _t7)
		var k = J.div(J.n((a.get("age") if a is Dictionary else J.g(a, "age"))), J.n((a.get("d") if a is Dictionary else J.g(a, "d"))))
		if J.eq((a.get("k") if a is Dictionary else J.g(a, "k")), "fall"):
			if J.ge(k, 1.0):
				J.mc_splice((F.get("a") if F is Dictionary else J.g(F, "a")), i, 1.0)
				continue
				pass
			up = (1.0 if J.lt((a.get("age") if a is Dictionary else J.g(a, "age")), 0.0) else (1.0 - (J.n(k) * J.n(k))))
			continue
			pass
		if J.lt((a.get("age") if a is Dictionary else J.g(a, "age")), 0.0):
			continue
			pass
		if J.ge(k, 1.0):
			J.mc_splice((F.get("a") if F is Dictionary else J.g(F, "a")), i, 1.0)
			if F is Dictionary: F["gone"] = true
			else: J.sk(F, "gone", true)
			continue
			pass
		if J.eq((a.get("k") if a is Dictionary else J.g(a, "k")), "rise"):
			rk = k
			pass
		else:
			dk = k
			pass
		pass
	J.sk((F.get("c") if F is Dictionary else J.g(F, "c")), "visible", (not J.t((F.get("gone") if F is Dictionary else J.g(F, "gone")))))
	if J.t((F.get("gone") if F is Dictionary else J.g(F, "gone"))):
		return null
		pass
	var s = (F.get("s") if F is Dictionary else J.g(F, "s"))
	var stand_ = (fxEase(J.m_min_v([1.0, J.div(J.n(rk), 0.35)])) if J.ge(rk, 0.0) else up)
	var lie = (1.0 - J.n(stand_))
	var walk = (fxEase(J.div((J.n(rk) - 0.35), 0.65)) if J.gt(rk, 0.35) else 0.0)
	J.sk((F.get("body") if F is Dictionary else J.g(F, "body")), "rotation", ((-0.4) * J.n(lie)))
	J.sk((F.get("body") if F is Dictionary else J.g(F, "body")), "x", ((J.n(s) * 0.12) * J.n(lie)))
	J.sk((F.get("body") if F is Dictionary else J.g(F, "body")), "y", 0.0)
	J.sk((F.get("c") if F is Dictionary else J.g(F, "c")), "x", (F.get("cx") if F is Dictionary else J.g(F, "cx")))
	J.sk((F.get("c") if F is Dictionary else J.g(F, "c")), "y", J.add((F.get("cy") if F is Dictionary else J.g(F, "cy")), ((J.n(walk) * J.n(s)) * 1.1)))
	J.mc_set(J.g((F.get("body") if F is Dictionary else J.g(F, "body")), "scale"), (1.0 + (0.1 * J.n(lie))), ((1.0 - (0.45 * J.n(lie))) * ((1.0 - (0.8 * J.n(dk))) if J.ge(dk, 0.0) else 1.0)))
	J.sk((F.get("spr") if F is Dictionary else J.g(F, "spr")), "alpha", ((1.0 - J.n(dk)) if J.ge(dk, 0.0) else ((1.0 - J.div((J.n(rk) - 0.6), 0.4)) if J.gt(rk, 0.6) else 0.94)))
	J.sk((F.get("spr") if F is Dictionary else J.g(F, "spr")), "tint", (fxMix(9075560.0, 3025189.0, dk) if J.ge(dk, 0.0) else (fxMix(9075560.0, 16777215.0, stand_) if J.ge(rk, 0.0) else 9075560.0)))
	J.sk((F.get("glow") if F is Dictionary else J.g(F, "glow")), "visible", J.ge(rk, 0.0))
	if J.ge(rk, 0.0):
		J.sk((F.get("glow") if F is Dictionary else J.g(F, "glow")), "alpha", (0.75 * J.m_sin((PI * J.n(rk)))))
		pass
	var idle = (not J.t((F.get("res") if F is Dictionary else J.g(F, "res"))))
	var _t8 = (J.lt(up, 0.5) if (idle is Array or idle is Dictionary or (idle and idle == idle)) else idle)
	J.sk((F.get("tag") if F is Dictionary else J.g(F, "tag")), "visible", _t8)
	J.sk((F.get("name") if F is Dictionary else J.g(F, "name")), "visible", _t8)
	J.sk((F.get("plate") if F is Dictionary else J.g(F, "plate")), "visible", _t8)
	J.sk((F.get("arc") if F is Dictionary else J.g(F, "arc")), "visible", _t8)
	if (idle is Array or idle is Dictionary or (idle and idle == idle)):
		J.sk((F.get("arc") if F is Dictionary else J.g(F, "arc")), "alpha", ((0.75 + (0.25 * J.m_sin(J.div(J.n(T_), 380.0)))) if J.t((F.get("can") if F is Dictionary else J.g(F, "can"))) else 0.7))
		pass
	J.sk((F.get("shadow") if F is Dictionary else J.g(F, "shadow")), "alpha", ((1.0 - J.n(dk)) if J.ge(dk, 0.0) else 1.0))

static func fxStageBg():
	var sc = J.call_static("document", "getElementById", ["scene"])
	var k = ((J.g((sc.get("dataset") if sc is Dictionary else J.g(sc, "dataset")), "k") if (sc is Array or sc is Dictionary or (sc and sc == sc)) else sc) if J.t((J.g((sc.get("dataset") if sc is Dictionary else J.g(sc, "dataset")), "k") if (sc is Array or sc is Dictionary or (sc and sc == sc)) else sc)) else "")
	var sv = (J.mcall(sc, "querySelector", ["svg"]) if (k is Array or k is Dictionary or (k and k == k)) else k)
	if J.eq(k, (FXS.get("bgk") if FXS is Dictionary else J.g(FXS, "bgk"))):
		return null
		pass
	if FXS is Dictionary: FXS["bgk"] = k
	else: J.sk(FXS, "bgk", k)
	if J.t((FXS.get("bgu") if FXS is Dictionary else J.g(FXS, "bgu"))):
		var _xs1 = J.exc_save()
		J.call_static("URL", "revokeObjectURL", [(FXS.get("bgu") if FXS is Dictionary else J.g(FXS, "bgu"))])
		pass
		if J.exc != null:
			var e = J.exc_take()
			pass
		J.exc_restore(_xs1)
		pass
	if FXS is Dictionary: FXS["bgu"] = null
	else: J.sk(FXS, "bgu", null)
	var _xs2 = J.exc_save()
	if ((sv is Array or sv is Dictionary or (sv and sv == sv)) and J.t(J.g(J.builtin("window"), "XMLSerializer"))):
		if FXS is Dictionary: FXS["bgu"] = J.call_static("URL", "createObjectURL", [J.new_obj("Blob", [[J.mcall(J.new_obj("XMLSerializer", []), "serializeToString", [sv])], {"type": "image/svg+xml"}])])
		else: J.sk(FXS, "bgu", J.call_static("URL", "createObjectURL", [J.new_obj("Blob", [[J.mcall(J.new_obj("XMLSerializer", []), "serializeToString", [sv])], {"type": "image/svg+xml"}])]))
		J.mcall(J.g(J.g(J.builtin("document"), "body"), "style"), "setProperty", ["--stage-bg", (("url(\"" + J.s((FXS.get("bgu") if FXS is Dictionary else J.g(FXS, "bgu")))) + "\")")])
		pass
	else:
		J.mcall(J.g(J.g(J.builtin("document"), "body"), "style"), "removeProperty", ["--stage-bg"])
		pass
	pass
	if J.exc != null:
		var e_1 = J.exc_take()
		pass
	J.exc_restore(_xs2)

static func fxAnim(F = null, k = null, t = null, d = null, dx = null, dy = null):
	J.mc_push((F.get("a") if F is Dictionary else J.g(F, "a")), {"k": k, "age": (-J.n(t)), "d": d, "dx": (dx if (dx is Array or dx is Dictionary or (dx and dx == dx)) else 0.0), "dy": (dy if (dy is Array or dy is Dictionary or (dy and dy == dy)) else 0.0)})

static func fxStageMove(e = null, at = null):
	var T_ = J.mc_get((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), J.s((e.get("k") if e is Dictionary else J.g(e, "k"))))
	if not (T_ is Array or T_ is Dictionary or (T_ and T_ == T_)):
		return null
		pass
	var by = ("p" if ((J.eq((e.get("kind") if e is Dictionary else J.g(e, "kind")), "strike") or J.eq((e.get("kind") if e is Dictionary else J.g(e, "kind")), "spear")) or J.eq((e.get("kind") if e is Dictionary else J.g(e, "kind")), "siphon")) else (J.g((e.get("o") if e is Dictionary else J.g(e, "o")), "by") if J.t((e.get("o") if e is Dictionary else J.g(e, "o"))) else (e.get("o") if e is Dictionary else J.g(e, "o"))))
	var A_ = (J.mc_get((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), J.s(by)) if J.t((by != null)) else (by != null))
	if ((A_ is Array or A_ is Dictionary or (A_ and A_ == A_)) and (not J.eq(A_, T_))):
		var dx = (J.n((T_.get("x") if T_ is Dictionary else J.g(T_, "x"))) - J.n((A_.get("x") if A_ is Dictionary else J.g(A_, "x"))))
		var dy = (J.n((T_.get("y") if T_ is Dictionary else J.g(T_, "y"))) - J.n((A_.get("y") if A_ is Dictionary else J.g(A_, "y"))))
		var _t1 = J.m_hypot(dx, dy)
		var d = (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else 1.0)
		var go = (J.m_min_v([(J.n(d) * 0.4), (J.n((A_.get("s") if A_ is Dictionary else J.g(A_, "s"))) * 0.9)]) if ((J.eq((e.get("kind") if e is Dictionary else J.g(e, "kind")), "strike") or J.eq((e.get("kind") if e is Dictionary else J.g(e, "kind")), "mhit")) or J.eq((e.get("kind") if e is Dictionary else J.g(e, "kind")), "hurt")) else (J.n((A_.get("s") if A_ is Dictionary else J.g(A_, "s"))) * 0.15))
		fxAnim(A_, "lunge", J.m_max_v([0.0, (J.n(at) - 110.0)]), 240.0, (J.div(J.n(dx), J.n(d)) * J.n(go)), (J.div(J.n(dy), J.n(d)) * J.n(go)))
		pass
	fxAnim(T_, "recoil", at, 300.0, 0.0, ((-1.0) if J.t((T_.get("foe") if T_ is Dictionary else J.g(T_, "foe"))) else 1.0))

static func fxNum(F = null, txt = null, col = null, t = null, big = null, small = null):
	var T_ = J.new_call(J.g(J.builtin("PIXI"), "Text"), [{"text": txt, "style": {"fontFamily": (FXS.get("fontH") if FXS is Dictionary else J.g(FXS, "fontH")), "fontSize": J.m_round(((12.0 if (small is Array or small is Dictionary or (small and small == small)) else (28.0 if (big is Array or big is Dictionary or (big and big == big)) else 19.0)) * (0.85 if J.lt((F.get("s") if F is Dictionary else J.g(F, "s")), 50.0) else 1.0))), "fontWeight": "700", "fill": col, "stroke": {"color": 657414.0, "width": 4.0}}}])
	J.mc_set((T_.get("anchor") if T_ is Dictionary else J.g(T_, "anchor")), 0.5, 1.0)
	if T_ is Dictionary: T_["visible"] = false
	else: J.sk(T_, "visible", false)
	if T_ is Dictionary: T_["zIndex"] = 20000.0
	else: J.sk(T_, "zIndex", 20000.0)
	J.mcall((FXS.get("root") if FXS is Dictionary else J.g(FXS, "root")), "addChild", [T_])
	var _f1 = func(o = null):
		return (J.lt((o.get("age") if o is Dictionary else J.g(o, "age")), 500.0) if J.t(J.eq((o.get("F") if o is Dictionary else J.g(o, "F")), F)) else J.eq((o.get("F") if o is Dictionary else J.g(o, "F")), F))
	var n = J.length_(J.mc_filter((FXS.get("nums") if FXS is Dictionary else J.g(FXS, "nums")), _f1))
	J.mc_push((FXS.get("nums") if FXS is Dictionary else J.g(FXS, "nums")), {"T": T_, "F": F, "x": J.add(J.add((F.get("x") if F is Dictionary else J.g(F, "x")), fxR(((-J.n((F.get("s") if F is Dictionary else J.g(F, "s")))) * 0.1), (J.n((F.get("s") if F is Dictionary else J.g(F, "s"))) * 0.1))), ((((1.0 if J.t(J.mod(n, 2.0)) else (-1.0)) * J.m_min_v([n, 3.0])) * J.n((F.get("s") if F is Dictionary else J.g(F, "s")))) * 0.12)), "y": ((J.n((F.get("y") if F is Dictionary else J.g(F, "y"))) - (J.n((F.get("s") if F is Dictionary else J.g(F, "s"))) * (1.05 if (small is Array or small is Dictionary or (small and small == small)) else 0.7))) - (J.n(n) * 14.0)), "age": (-J.n(t)), "life": (1050.0 if (big is Array or big is Dictionary or (big and big == big)) else 850.0), "big": big, "dx": ((1.0 if J.t(J.mod(n, 2.0)) else (-1.0)) * 0.012)})

static func fxStageAfter(hit_ = null):
	var _t1 = (L_GameData.S if J.t((not J.eq(J.typeof_(L_GameData.S), "undefined"))) else (not J.eq(J.typeof_(L_GameData.S), "undefined")))
	var r = ((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")) if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else _t1)
	if ((not J.t((FXS.get("app") if FXS is Dictionary else J.g(FXS, "app"))) or not J.t(J.g((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), "size"))) or not (r is Array or r is Dictionary or (r and r == r))):
		return null
		pass
	if (not J.eq((r.get("fx") if r is Dictionary else J.g(r, "fx")), (FXS.get("seen") if FXS is Dictionary else J.g(FXS, "seen")))):
		if FXS is Dictionary: FXS["seen"] = (r.get("fx") if r is Dictionary else J.g(r, "fx"))
		else: J.sk(FXS, "seen", (r.get("fx") if r is Dictionary else J.g(r, "fx")))
		for k in J.keys((r.get("fx") if r is Dictionary else J.g(r, "fx"))):
			var f = J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k)
			var F = J.mc_get((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), k)
			if not (F is Array or F is Dictionary or (F and F == F)):
				continue
				pass
			var h = J.gi(hit_, k)
			var t = ((h.get("t") if h is Dictionary else J.g(h, "t")) if (h is Array or h is Dictionary or (h and h == h)) else 0.0)
			if J.t((f.get("d") if f is Dictionary else J.g(f, "d"))):
				var D_ = (J.gi(L_FxCues.DT_FX, (f.get("ty") if f is Dictionary else J.g(f, "ty"))) if J.t(((not J.eq((f.get("ty") if f is Dictionary else J.g(f, "ty")), "phys")) if J.t((f.get("ty") if f is Dictionary else J.g(f, "ty"))) else (f.get("ty") if f is Dictionary else J.g(f, "ty")))) else ((not J.eq((f.get("ty") if f is Dictionary else J.g(f, "ty")), "phys")) if J.t((f.get("ty") if f is Dictionary else J.g(f, "ty"))) else (f.get("ty") if f is Dictionary else J.g(f, "ty"))))
				var _t2 = ((L_GamePlayer.pMax() if J.eq(J.g((F.get("u") if F is Dictionary else J.g(F, "u")), "id"), "p") else J.g((F.get("u") if F is Dictionary else J.g(F, "u")), "maxHp")) if J.t((F.get("u") if F is Dictionary else J.g(F, "u"))) else (F.get("u") if F is Dictionary else J.g(F, "u")))
				var max_ = (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else 1.0)
				var _t3 = ((not not ((h is Array or h is Dictionary or (h and h == h)) and J.t((h.get("c") if h is Dictionary else J.g(h, "c"))))) if J.t((not not ((h is Array or h is Dictionary or (h and h == h)) and J.t((h.get("c") if h is Dictionary else J.g(h, "c")))))) else J.eq((f.get("w") if f is Dictionary else J.g(f, "w")), "weak"))
				var big = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else J.ge((f.get("d") if f is Dictionary else J.g(f, "d")), (J.n(max_) * 0.25)))
				fxNum(F, (J.s((f.get("d") if f is Dictionary else J.g(f, "d"))) + ("!" if J.eq((f.get("w") if f is Dictionary else J.g(f, "w")), "weak") else "")), (J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "gold") if ((h is Array or h is Dictionary or (h and h == h)) and J.t((h.get("c") if h is Dictionary else J.g(h, "c")))) else ((D_.get("x") if D_ is Dictionary else J.g(D_, "x")) if (D_ is Array or D_ is Dictionary or (D_ and D_ == D_)) else (J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "bone") if J.t((F.get("foe") if F is Dictionary else J.g(F, "foe"))) else 15038314.0))), J.add(t, 60.0), big, J.eq((f.get("w") if f is Dictionary else J.g(f, "w")), "res"))
				if ((J.t((F.get("foe") if F is Dictionary else J.g(F, "foe"))) and (((h is Array or h is Dictionary or (h and h == h)) and J.t((h.get("c") if h is Dictionary else J.g(h, "c")))) or J.t((f.get("x") if f is Dictionary else J.g(f, "x"))))) and not J.t(L_FxCues.fxQuiet())):
					if FXS is Dictionary: FXS["hs"] = 60.0
					else: J.sk(FXS, "hs", 60.0)
					if FXS is Dictionary: FXS["nud"] = 1.0
					else: J.sk(FXS, "nud", 1.0)
					pass
				pass
			if J.t((f.get("h") if f is Dictionary else J.g(f, "h"))):
				fxNum(F, ("+" + J.s((f.get("h") if f is Dictionary else J.g(f, "h")))), 10474618.0, J.add(t, (220.0 if J.t((f.get("d") if f is Dictionary else J.g(f, "d"))) else 0.0)))
				pass
			if J.t((f.get("c") if f is Dictionary else J.g(f, "c"))):
				fxNum(F, fxTr((f.get("c") if f is Dictionary else J.g(f, "c"))), J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "gold"), J.add(t, 300.0), false, true)
				pass
			pass
		for k_1 in J.keys(hit_):
			var f_1 = J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k_1)
			var F_1 = J.mc_get((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), k_1)
			if ((F_1 is Array or F_1 is Dictionary or (F_1 and F_1 == F_1)) and not ((f_1 is Array or f_1 is Dictionary or (f_1 and f_1 == f_1)) and (J.t((f_1.get("d") if f_1 is Dictionary else J.g(f_1, "d"))) or J.t((f_1.get("h") if f_1 is Dictionary else J.g(f_1, "h")))))):
				fxAnim(F_1, "block", J.g(J.gi(hit_, k_1), "t"), 420.0)
				pass
			pass
		pass
	if ((J.t((r.get("cmd") if r is Dictionary else J.g(r, "cmd"))) and J.t(J.g((r.get("cmd") if r is Dictionary else J.g(r, "cmd")), "guard"))) and (not J.eq((FXS.get("gcmd") if FXS is Dictionary else J.g(FXS, "gcmd")), (r.get("cmd") if r is Dictionary else J.g(r, "cmd"))))):
		if FXS is Dictionary: FXS["gcmd"] = (r.get("cmd") if r is Dictionary else J.g(r, "cmd"))
		else: J.sk(FXS, "gcmd", (r.get("cmd") if r is Dictionary else J.g(r, "cmd")))
		var v = L_GameFaithStory.guardFront()
		var V = (J.mc_get((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), J.s(L_GameRuns.fxKey(v))) if (v is Array or v is Dictionary or (v and v == v)) else v)
		var P_ = J.mc_get((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), "p")
		if ((V is Array or V is Dictionary or (V and V == V)) and (P_ is Array or P_ is Dictionary or (P_ and P_ == P_))):
			J.sk((V.get("c") if V is Dictionary else J.g(V, "c")), "zIndex", J.add((P_.get("y") if P_ is Dictionary else J.g(P_, "y")), 1.0))
			fxAnim(V, "guard", 0.0, 1500.0, (J.n(J.add((P_.get("x") if P_ is Dictionary else J.g(P_, "x")), (J.n((P_.get("s") if P_ is Dictionary else J.g(P_, "s"))) * 0.25))) - J.n((V.get("x") if V is Dictionary else J.g(V, "x")))), ((J.n((P_.get("y") if P_ is Dictionary else J.g(P_, "y"))) - (J.n((P_.get("s") if P_ is Dictionary else J.g(P_, "s"))) * 0.35)) - J.n((V.get("y") if V is Dictionary else J.g(V, "y")))))
			pass
		pass
	for F_2 in J.iter(J.mc_values((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")))):
		if J.eq((F_2.get("foe") if F_2 is Dictionary else J.g(F_2, "foe")), 2.0):
			continue
			pass
		var dead = J.le(J.g((F_2.get("u") if F_2 is Dictionary else J.g(F_2, "u")), "hp"), 0.0)
		if ((dead is Array or dead is Dictionary or (dead and dead == dead)) and J.eq((F_2.get("dead") if F_2 is Dictionary else J.g(F_2, "dead")), false)):
			fxAnim(F_2, "die", J.add((J.g(J.gi(hit_, (F_2.get("k") if F_2 is Dictionary else J.g(F_2, "k"))), "t") if J.t(J.gi(hit_, (F_2.get("k") if F_2 is Dictionary else J.g(F_2, "k")))) else 0.0), 180.0), 700.0)
			pass
		if F_2 is Dictionary: F_2["dead"] = dead
		else: J.sk(F_2, "dead", dead)
		pass

static func fxMix(a = null, b = null, k = null):
	var _f1 = func(s = null):
		return J.m_round(((J.band(J.shr(a, s), 255.0) * (1.0 - J.n(k))) + (J.band(J.shr(b, s), 255.0) * J.n(k))))
	var c = _f1
	return J.bor(J.bor(J.shl(J.fcall(c, [16.0]), 16.0), J.shl(J.fcall(c, [8.0]), 8.0)), J.fcall(c, [0.0]))

static func fxPhaseStep(ms = null):
	var P_ = (FXS.get("ph") if FXS is Dictionary else J.g(FXS, "ph"))
	if not (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		return null
		pass
	var _o1 = P_
	var _t2 = J.add((_o1.get("age") if _o1 is Dictionary else J.g(_o1, "age")), ms)
	if _o1 is Dictionary: _o1["age"] = _t2
	else: J.sk(_o1, "age", _t2)
	var F = J.mc_get((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")), (P_.get("k") if P_ is Dictionary else J.g(P_, "k")))
	if not J.t((P_.get("T") if P_ is Dictionary else J.g(P_, "T"))):
		if J.lt((P_.get("age") if P_ is Dictionary else J.g(P_, "age")), 0.0):
			return null
			pass
		if P_ is Dictionary: P_["T"] = J.new_call(J.g(J.builtin("PIXI"), "Text"), [{"text": fxTr((J.s((J.g((F.get("u") if F is Dictionary else J.g(F, "u")), "name") if ((F is Array or F is Dictionary or (F and F == F)) and J.t((F.get("u") if F is Dictionary else J.g(F, "u")))) else "The boss")) + " · Second phase")), "style": {"fontFamily": (FXS.get("fontH") if FXS is Dictionary else J.g(FXS, "fontH")), "fontSize": 24.0, "fontWeight": "700", "fill": J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "gold"), "stroke": {"color": 657414.0, "width": 5.0}}}])
		else: J.sk(P_, "T", J.new_call(J.g(J.builtin("PIXI"), "Text"), [{"text": fxTr((J.s((J.g((F.get("u") if F is Dictionary else J.g(F, "u")), "name") if ((F is Array or F is Dictionary or (F and F == F)) and J.t((F.get("u") if F is Dictionary else J.g(F, "u")))) else "The boss")) + " · Second phase")), "style": {"fontFamily": (FXS.get("fontH") if FXS is Dictionary else J.g(FXS, "fontH")), "fontSize": 24.0, "fontWeight": "700", "fill": J.g((FXS.get("col") if FXS is Dictionary else J.g(FXS, "col")), "gold"), "stroke": {"color": 657414.0, "width": 5.0}}}]))
		J.mc_set(J.g((P_.get("T") if P_ is Dictionary else J.g(P_, "T")), "anchor"), 0.5)
		J.sk((P_.get("T") if P_ is Dictionary else J.g(P_, "T")), "zIndex", 30000.0)
		J.mcall((FXS.get("root") if FXS is Dictionary else J.g(FXS, "root")), "addChild", [(P_.get("T") if P_ is Dictionary else J.g(P_, "T"))])
		pass
	var k = J.div(J.n((P_.get("age") if P_ is Dictionary else J.g(P_, "age"))), 1600.0)
	if J.ge(k, 1.0):
		J.mcall((P_.get("T") if P_ is Dictionary else J.g(P_, "T")), "destroy", [])
		if FXS is Dictionary: FXS["ph"] = null
		else: J.sk(FXS, "ph", null)
		return null
		pass
	J.sk((P_.get("T") if P_ is Dictionary else J.g(P_, "T")), "x", J.div(J.n((FXS.get("W") if FXS is Dictionary else J.g(FXS, "W"))), 2.0))
	J.sk((P_.get("T") if P_ is Dictionary else J.g(P_, "T")), "y", (J.n((FXS.get("h") if FXS is Dictionary else J.g(FXS, "h"))) * 0.42))
	J.sk((P_.get("T") if P_ is Dictionary else J.g(P_, "T")), "alpha", (J.div(J.n(k), 0.15) if J.lt(k, 0.15) else (J.div((1.0 - J.n(k)), 0.25) if J.gt(k, 0.75) else 1.0)))
	J.mc_set(J.g((P_.get("T") if P_ is Dictionary else J.g(P_, "T")), "scale"), (1.0 + (0.06 * J.n(k))))

static func fxStageStep(tk = null):
	var dt = J.m_min_v([50.0, (tk.get("deltaMS") if tk is Dictionary else J.g(tk, "deltaMS"))])
	if J.gt((FXS.get("hs") if FXS is Dictionary else J.g(FXS, "hs")), 0.0):
		var _o1 = FXS
		var _t2 = (J.n((_o1.get("hs") if _o1 is Dictionary else J.g(_o1, "hs"))) - J.n(dt))
		if _o1 is Dictionary: _o1["hs"] = _t2
		else: J.sk(_o1, "hs", _t2)
		dt = (J.n(dt) * 0.04)
		pass
	else:
		if J.gt((FXS.get("slow") if FXS is Dictionary else J.g(FXS, "slow")), 0.0):
			var _o3 = FXS
			var _t4 = (J.n((_o3.get("slow") if _o3 is Dictionary else J.g(_o3, "slow"))) - J.n(dt))
			if _o3 is Dictionary: _o3["slow"] = _t4
			else: J.sk(_o3, "slow", _t4)
			dt = (J.n(dt) * 0.3)
			pass
	if J.gt((FXS.get("nud") if FXS is Dictionary else J.g(FXS, "nud")), 0.0):
		if FXS is Dictionary: FXS["nud"] = J.m_max_v([0.0, (J.n((FXS.get("nud") if FXS is Dictionary else J.g(FXS, "nud"))) - J.div(J.n((tk.get("deltaMS") if tk is Dictionary else J.g(tk, "deltaMS"))), 160.0))])
		else: J.sk(FXS, "nud", J.m_max_v([0.0, (J.n((FXS.get("nud") if FXS is Dictionary else J.g(FXS, "nud"))) - J.div(J.n((tk.get("deltaMS") if tk is Dictionary else J.g(tk, "deltaMS"))), 160.0))]))
		J.sk((FXS.get("root") if FXS is Dictionary else J.g(FXS, "root")), "x", ((J.m_sin((J.n((FXS.get("nud") if FXS is Dictionary else J.g(FXS, "nud"))) * 20.0)) * 3.0) * J.n((FXS.get("nud") if FXS is Dictionary else J.g(FXS, "nud")))))
		pass
	else:
		if J.t(J.g((FXS.get("root") if FXS is Dictionary else J.g(FXS, "root")), "x")):
			J.sk((FXS.get("root") if FXS is Dictionary else J.g(FXS, "root")), "x", 0.0)
			pass
	fxPhaseStep((tk.get("deltaMS") if tk is Dictionary else J.g(tk, "deltaMS")))
	var _o5 = FXS
	var _t6 = J.add((_o5.get("t") if _o5 is Dictionary else J.g(_o5, "t")), dt)
	if _o5 is Dictionary: _o5["t"] = _t6
	else: J.sk(_o5, "t", _t6)
	var T_ = _t6
	for F in J.iter(J.mc_values((FXS.get("f") if FXS is Dictionary else J.g(FXS, "f")))):
		if J.eq((F.get("foe") if F is Dictionary else J.g(F, "foe")), 2.0):
			fxBodyStep(F, dt, T_)
			continue
			pass
		var e = J.m_min_v([1.0, J.div(J.n(dt), 120.0)])
		var _o7 = F
		var _t8 = J.add((_o7.get("cx") if _o7 is Dictionary else J.g(_o7, "cx")), ((J.n((F.get("x") if F is Dictionary else J.g(F, "x"))) - J.n((F.get("cx") if F is Dictionary else J.g(F, "cx")))) * J.n(e)))
		if _o7 is Dictionary: _o7["cx"] = _t8
		else: J.sk(_o7, "cx", _t8)
		var _o9 = F
		var _t10 = J.add((_o9.get("cy") if _o9 is Dictionary else J.g(_o9, "cy")), ((J.n((F.get("y") if F is Dictionary else J.g(F, "y"))) - J.n((F.get("cy") if F is Dictionary else J.g(F, "cy")))) * J.n(e)))
		if _o9 is Dictionary: _o9["cy"] = _t10
		else: J.sk(_o9, "cy", _t10)
		if not J.t(J.length_((F.get("a") if F is Dictionary else J.g(F, "a")))):
			J.sk((F.get("c") if F is Dictionary else J.g(F, "c")), "zIndex", (F.get("y") if F is Dictionary else J.g(F, "y")))
			pass
		var ox = 0.0
		var oy = 0.0
		var fl = 0.0
		var dk = (-1.0)
		var bk = (-1.0)
		var sp = 1.0
		var i = (J.length_((F.get("a") if F is Dictionary else J.g(F, "a"))) - 1.0)
		var _first11 = true
		while true:
			if not _first11:
				i = J.n(i) + -1.0
				pass
			_first11 = false
			if not (J.ge(i, 0.0)):
				break
			var a = J.gi((F.get("a") if F is Dictionary else J.g(F, "a")), i)
			var _o12 = a
			var _t13 = J.add((_o12.get("age") if _o12 is Dictionary else J.g(_o12, "age")), dt)
			if _o12 is Dictionary: _o12["age"] = _t13
			else: J.sk(_o12, "age", _t13)
			if J.lt((a.get("age") if a is Dictionary else J.g(a, "age")), 0.0):
				if J.eq((a.get("k") if a is Dictionary else J.g(a, "k")), "die"):
					dk = J.m_max_v([dk, 0.0])
					pass
				if J.eq((a.get("k") if a is Dictionary else J.g(a, "k")), "spawn"):
					sp = 0.0
					pass
				continue
				pass
			var k = J.div(J.n((a.get("age") if a is Dictionary else J.g(a, "age"))), J.n((a.get("d") if a is Dictionary else J.g(a, "d"))))
			if J.ge(k, 1.0):
				J.mc_splice((F.get("a") if F is Dictionary else J.g(F, "a")), i, 1.0)
				continue
				pass
			var w = J.m_sin((PI * J.n(k)))
			if J.eq((a.get("k") if a is Dictionary else J.g(a, "k")), "lunge"):
				ox = J.add(ox, (J.n((a.get("dx") if a is Dictionary else J.g(a, "dx"))) * J.n(w)))
				oy = J.add(oy, (J.n((a.get("dy") if a is Dictionary else J.g(a, "dy"))) * J.n(w)))
				pass
			else:
				if J.eq((a.get("k") if a is Dictionary else J.g(a, "k")), "guard"):
					var h = J.m_min_v([1.0, J.div(J.n(k), 0.2), J.div((1.0 - J.n(k)), 0.2)])
					ox = J.add(ox, (J.n((a.get("dx") if a is Dictionary else J.g(a, "dx"))) * J.n(h)))
					oy = J.add(oy, (J.n((a.get("dy") if a is Dictionary else J.g(a, "dy"))) * J.n(h)))
					pass
				else:
					if J.eq((a.get("k") if a is Dictionary else J.g(a, "k")), "recoil"):
						oy = J.add(oy, (((J.n((a.get("dy") if a is Dictionary else J.g(a, "dy"))) * J.n(w)) * J.n((F.get("s") if F is Dictionary else J.g(F, "s")))) * 0.1))
						ox = J.add(ox, ((J.m_sin((J.n(k) * 28.0)) * (1.0 - J.n(k))) * 3.0))
						fl = J.m_max_v([fl, (1.0 - J.n(k))])
						pass
					else:
						if J.eq((a.get("k") if a is Dictionary else J.g(a, "k")), "die"):
							dk = k
							pass
						else:
							if J.eq((a.get("k") if a is Dictionary else J.g(a, "k")), "block"):
								bk = k
								pass
							else:
								if J.eq((a.get("k") if a is Dictionary else J.g(a, "k")), "spawn"):
									sp = k
									pass
			pass
		var gone = (J.lt(dk, 0.0) if J.t((F.get("dead") if F is Dictionary else J.g(F, "dead"))) else (F.get("dead") if F is Dictionary else J.g(F, "dead")))
		var bob = (0.0 if (gone is Array or gone is Dictionary or (gone and gone == gone)) else J.m_sin(J.add(J.div(J.n(T_), 650.0), (F.get("ph") if F is Dictionary else J.g(F, "ph")))))
		J.sk((F.get("c") if F is Dictionary else J.g(F, "c")), "x", J.add((F.get("cx") if F is Dictionary else J.g(F, "cx")), ox))
		J.sk((F.get("c") if F is Dictionary else J.g(F, "c")), "y", (J.n(J.add((F.get("cy") if F is Dictionary else J.g(F, "cy")), oy)) - (((J.n(dk) * J.n((F.get("s") if F is Dictionary else J.g(F, "s")))) * 0.18) if J.gt(dk, 0.0) else 0.0)))
		J.sk((F.get("c") if F is Dictionary else J.g(F, "c")), "alpha", sp)
		J.sk((F.get("body") if F is Dictionary else J.g(F, "body")), "y", (((-J.n(bob)) * J.n((F.get("s") if F is Dictionary else J.g(F, "s")))) * 0.02))
		J.mc_set(J.g((F.get("body") if F is Dictionary else J.g(F, "body")), "scale"), (1.0 + ((J.n(dk) * 0.08) if J.gt(dk, 0.0) else 0.0)), ((1.0 + (J.n(bob) * 0.012)) * ((1.0 - (0.3 * J.n(dk))) if J.gt(dk, 0.0) else 1.0)))
		J.sk((F.get("spr") if F is Dictionary else J.g(F, "spr")), "alpha", (0.26 if (gone is Array or gone is Dictionary or (gone and gone == gone)) else ((1.0 - (0.74 * J.n(dk))) if J.gt(dk, 0.0) else 1.0)))
		J.sk((F.get("spr") if F is Dictionary else J.g(F, "spr")), "tint", (5919824.0 if (gone is Array or gone is Dictionary or (gone and gone == gone)) else (fxMix(16777215.0, 16738901.0, fl) if J.gt(fl, 0.0) else (fxMix(16777215.0, 5919824.0, dk) if J.gt(dk, 0.0) else 16777215.0))))
		var _t14 = (not (gone is Array or gone is Dictionary or (gone and gone == gone)))
		J.sk((F.get("tag") if F is Dictionary else J.g(F, "tag")), "visible", _t14)
		J.sk((F.get("name") if F is Dictionary else J.g(F, "name")), "visible", _t14)
		J.sk((F.get("plate") if F is Dictionary else J.g(F, "plate")), "visible", _t14)
		if J.t(J.g((F.get("ring") if F is Dictionary else J.g(F, "ring")), "visible")):
			J.sk((F.get("ring") if F is Dictionary else J.g(F, "ring")), "alpha", (0.5 + (0.25 * J.m_sin(J.div(J.n(T_), 280.0)))))
			pass
		if J.t(J.g((F.get("thr") if F is Dictionary else J.g(F, "thr")), "visible")):
			J.sk((F.get("thr") if F is Dictionary else J.g(F, "thr")), "alpha", (0.45 + (0.35 * J.m_sin(J.div(J.n(T_), 200.0)))))
			pass
		if (J.t((F.get("pose") if F is Dictionary else J.g(F, "pose"))) and not (gone is Array or gone is Dictionary or (gone and gone == gone))):
			var w_1 = (0.5 + (0.5 * J.m_sin(J.div(J.n(T_), 260.0))))
			if J.eq((F.get("pose") if F is Dictionary else J.g(F, "pose")), "rear"):
				J.sk((F.get("body") if F is Dictionary else J.g(F, "body")), "rotation", ((-0.07) * J.n(w_1)))
				pass
			else:
				if J.eq((F.get("pose") if F is Dictionary else J.g(F, "pose")), "lunge"):
					J.sk((F.get("body") if F is Dictionary else J.g(F, "body")), "rotation", (0.05 * J.n(w_1)))
					pass
				else:
					if J.eq((F.get("pose") if F is Dictionary else J.g(F, "pose")), "cast"):
						var _o15 = (F.get("body") if F is Dictionary else J.g(F, "body"))
						var _t16 = (J.n((_o15.get("y") if _o15 is Dictionary else J.g(_o15, "y"))) - ((J.n((F.get("s") if F is Dictionary else J.g(F, "s"))) * 0.05) * J.n(w_1)))
						if _o15 is Dictionary: _o15["y"] = _t16
						else: J.sk(_o15, "y", _t16)
						pass
					else:
						if J.eq((F.get("pose") if F is Dictionary else J.g(F, "pose")), "call"):
							var _o17 = J.g((F.get("body") if F is Dictionary else J.g(F, "body")), "scale")
							var _t18 = (J.n((_o17.get("x") if _o17 is Dictionary else J.g(_o17, "x"))) * (1.0 + (0.04 * J.n(w_1))))
							if _o17 is Dictionary: _o17["x"] = _t18
							else: J.sk(_o17, "x", _t18)
							pass
						else:
							var _o19 = J.g((F.get("body") if F is Dictionary else J.g(F, "body")), "scale")
							var _t20 = (J.n((_o19.get("y") if _o19 is Dictionary else J.g(_o19, "y"))) * (1.0 - (0.03 * J.n(w_1))))
							if _o19 is Dictionary: _o19["y"] = _t20
							else: J.sk(_o19, "y", _t20)
							pass
			pass
		else:
			if J.t(J.g((F.get("body") if F is Dictionary else J.g(F, "body")), "rotation")):
				J.sk((F.get("body") if F is Dictionary else J.g(F, "body")), "rotation", 0.0)
				pass
		if J.t(J.g((F.get("chg") if F is Dictionary else J.g(F, "chg")), "visible")):
			var p = J.div(J.mod(T_, 900.0), 900.0)
			J.sk((F.get("chg") if F is Dictionary else J.g(F, "chg")), "alpha", ((0.8 * (1.0 - J.n(p))) + 0.1))
			J.mc_set(J.g((F.get("chg") if F is Dictionary else J.g(F, "chg")), "scale"), (J.div(J.n((F.get("s") if F is Dictionary else J.g(F, "s"))), 34.0) * (1.35 - (0.6 * J.n(p)))), (J.div(J.n((F.get("s") if F is Dictionary else J.g(F, "s"))), 100.0) * (1.35 - (0.6 * J.n(p)))))
			pass
		J.sk((F.get("bk") if F is Dictionary else J.g(F, "bk")), "visible", J.ge(bk, 0.0))
		if J.ge(bk, 0.0):
			J.sk((F.get("bk") if F is Dictionary else J.g(F, "bk")), "alpha", (0.9 * (1.0 - J.n(bk))))
			J.mc_set(J.g((F.get("bk") if F is Dictionary else J.g(F, "bk")), "scale"), (J.div(J.n((F.get("s") if F is Dictionary else J.g(F, "s"))), 90.0) * (1.0 + (J.n(bk) * 0.6))))
			pass
		pass
	var i_1 = (J.length_((FXS.get("nums") if FXS is Dictionary else J.g(FXS, "nums"))) - 1.0)
	var _first21 = true
	while true:
		if not _first21:
			i_1 = J.n(i_1) + -1.0
			pass
		_first21 = false
		if not (J.ge(i_1, 0.0)):
			break
		var n = J.gi((FXS.get("nums") if FXS is Dictionary else J.g(FXS, "nums")), i_1)
		var _o22 = n
		var _t23 = J.add((_o22.get("age") if _o22 is Dictionary else J.g(_o22, "age")), dt)
		if _o22 is Dictionary: _o22["age"] = _t23
		else: J.sk(_o22, "age", _t23)
		if J.lt((n.get("age") if n is Dictionary else J.g(n, "age")), 0.0):
			continue
			pass
		var k_1 = J.div(J.n((n.get("age") if n is Dictionary else J.g(n, "age"))), J.n((n.get("life") if n is Dictionary else J.g(n, "life"))))
		if J.ge(k_1, 1.0):
			J.mcall((n.get("T") if n is Dictionary else J.g(n, "T")), "destroy", [])
			J.mc_splice((FXS.get("nums") if FXS is Dictionary else J.g(FXS, "nums")), i_1, 1.0)
			continue
			pass
		J.sk((n.get("T") if n is Dictionary else J.g(n, "T")), "visible", true)
		J.sk((n.get("T") if n is Dictionary else J.g(n, "T")), "x", J.add((n.get("x") if n is Dictionary else J.g(n, "x")), (J.n(((n.get("dx") if n is Dictionary else J.g(n, "dx")) if J.t((n.get("dx") if n is Dictionary else J.g(n, "dx"))) else 0.0)) * J.n((n.get("age") if n is Dictionary else J.g(n, "age"))))))
		J.sk((n.get("T") if n is Dictionary else J.g(n, "T")), "y", (J.n((n.get("y") if n is Dictionary else J.g(n, "y"))) - (36.0 * (1.0 - ((1.0 - J.n(k_1)) * (1.0 - J.n(k_1)))))))
		J.sk((n.get("T") if n is Dictionary else J.g(n, "T")), "alpha", (J.div((1.0 - J.n(k_1)), 0.4) if J.gt(k_1, 0.6) else 1.0))
		J.mc_set(J.g((n.get("T") if n is Dictionary else J.g(n, "T")), "scale"), ((1.5 - (0.5 * J.m_min_v([1.0, (J.n(k_1) * 5.0)]))) if J.t((n.get("big") if n is Dictionary else J.g(n, "big"))) else 1.0))
		pass

static var _RE0 = J.re("^#[0-9a-f]{6}$", "i")
static var _RE1 = J.re("\\.ico|\\.mt-", "")
static var _RE2 = J.re("body|\\.unit|\\.item|\\.gslot|\\.trow|\\.mrow|\\.bes", "")
static var _RE3 = J.re("^<span class=\"([^\"]*)\"[^>]*>(<svg[\\s\\S]*?<\\/svg>)", "")
