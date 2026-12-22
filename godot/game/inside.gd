# Translated from godot/bridge/inside.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_Inside
extends RefCounted

static var TL = null
static var log0 = null
static var ENT = null
static var VOID = null
static var SKIP = null
static var BLOCK = null
static var VW = null
static var CSSX = null
static var NAMED = null
static var INHERIT = null
static var STY_MEMO = null
static var ROOT_STY = null
static var SG_MEMO = null
static var INLINE_TAG = null
static var BODY_EL = null
static var APP_EL = null
static var APP_STY = null
static var VIEW_MEMO = null
static var ICO_CLS = null
static var ICO_MEMO = null
static var PIC_ID = null
static var PIC_SVG = null
static var RAW_ID = null
static var RAW_SVG = null
const QUIET := {"svgs": true, "icons": true, "tr": true, "export": true}   # R77: commands that only look things up
static var CMDS = null

static func _loaded() -> void:   # in town the hero's share of the army is what it is now, not what the file kept: max HP fell at the first press
	if J.eq(L_GameData.S.get("mode"), "town"): L_GamePlayer.cmdSync()

static func _top():
	TL = []
	log0 = L_GameRuns.log_
	var _f1 = func(m = null, c = null):
		J.mc_push(TL, {"t": "log", "m": J.s(m), "c": (c if (c is Array or c is Dictionary or (c and c == c)) else "")})
		return J.fcall(log0, [m, c])
	L_GameRuns.log_ = _f1
	var _f2 = func(kind = null, k = null, o = null):
		J.mc_push(TL, {"t": "fx", "kind": kind, "k": k, "o": (o if (o is Array or o is Dictionary or (o and o == o)) else null)})
	if L_Fx.FXL is Dictionary: L_Fx.FXL["spy"] = _f2
	else: J.sk(L_Fx.FXL, "spy", _f2)
	var _f3 = func(k_1_in = null):
		var k_1 = [k_1_in]
		k_1[0] = J.s(k_1[0])
		var _f4 = func(e = null):
			return (J.eq((e.get("k") if e is Dictionary else J.g(e, "k")), k_1[0]) if J.t(J.eq((e.get("t") if e is Dictionary else J.g(e, "t")), "sfx")) else J.eq((e.get("t") if e is Dictionary else J.g(e, "t")), "sfx"))
		if not J.mc_some(TL, _f4):
			J.mc_push(TL, {"t": "sfx", "k": k_1[0]})
			pass
	L_Scenes.sfx = _f3
	ENT = {"&amp;": "&", "&lt;": "<", "&gt;": ">", "&quot;": "\"", "&#39;": "'", "&middot;": "·", "&rarr;": "→", "&larr;": "←", "&times;": "×", "&minus;": "−", "&hellip;": "…", "&nbsp;": " ", "&mdash;": "—", "&ndash;": "–"}
	VOID = {"br": 1.0, "img": 1.0, "input": 1.0, "hr": 1.0, "meta": 1.0, "link": 1.0, "wbr": 1.0, "source": 1.0}
	SKIP = {"svg": 1.0, "style": 1.0, "script": 1.0, "kbd": 1.0, "template": 1.0, "noscript": 1.0, "canvas": 1.0}
	BLOCK = J.data("inside", "BLOCK")
	VW = 1280.0
	var _f5 = func():
		var src = [null]
		var vars = [null]
		var idx = [null]
		var order = [null]
		var KEEP = [null]
		var mediaOk = [null]
		var splitTop_ = [null]
		var comp = [null]
		var sel = [null]
		var addRule = [null]
		var _fn6 = func(s = null):
			s = J.mc_trim(s)
			if ((not (s is Array or s is Dictionary or (s and s == s)) or J.mc_test(_RE0, J.mc_replace(s, J.re(":not\\([^()]*\\)", "g"), ""))) or J.mc_test(_RE1, J.mc_replace(s, J.re("\\[[^\\]]*\\]", "g"), ""))):
				return null
			var toks = J.mc_split(J.mc_replace(s, J.re("\\s*>\\s*", "g"), " > "), _RE2)
			var parts = []
			var comb = null
			var i = ((float(toks.size()) if toks is Array else J.length_(toks)) - 1.0)
			var _first7 = true
			while true:
				if not _first7:
					i = J.n(i) + -1.0
					pass
				_first7 = false
				if not (J.ge(i, 0.0)):
					break
				if J.eq(J.gi(toks, i), ">"):
					comb = ">"
					continue
					pass
				var c_1 = J.fcall(comp[0], [J.gi(toks, i)])
				if not (c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)):
					return null
				if J.t((float(parts.size()) if parts is Array else J.length_(parts))):
					J.sk(J.gi(parts, ((float(parts.size()) if parts is Array else J.length_(parts)) - 1.0)), "comb", (comb if (comb is Array or comb is Dictionary or (comb and comb == comb)) else " "))
					pass
				J.mc_push(parts, c_1)
				comb = null
				pass
			var spec = 0.0
			for p in J.iter(parts):
				spec = J.add(spec, (((10000.0 if J.t((p.get("id") if p is Dictionary else J.g(p, "id"))) else 0.0) + (((J.length_((p.get("cls") if p is Dictionary else J.g(p, "cls"))) + J.length_((p.get("at") if p is Dictionary else J.g(p, "at")))) + J.length_((p.get("not") if p is Dictionary else J.g(p, "not")))) * 100.0)) + (1.0 if J.t((p.get("tag") if p is Dictionary else J.g(p, "tag"))) else 0.0)))
				pass
			var need_ = J.mc_filter(J.mc_map(J.mc_slice(parts, 1.0), J.fv(ckey)), J.builtin("Boolean"))
			return {"parts": parts, "spec": spec, "need": need_}
		sel[0] = _fn6
		var _fn8 = func(head = null, body = null):
			var decl = []
			for d in J.iter(J.fcall(splitTop_[0], [body, ";"])):
				var i_1 = J.mc_indexOf(d, ":")
				if J.lt(i_1, 0.0):
					continue
					pass
				var p_1 = J.mc_toLowerCase(J.mc_trim(J.mc_slice(d, 0.0, i_1)))
				var v = J.mc_trim(J.mc_slice(d, J.add(i_1, 1.0)))
				if not J.mc_test(KEEP[0], p_1):
					continue
					pass
				var imp = J.mc_test(_RE3, v)
				v = J.mc_replace(v, _RE4, "")
				J.mc_push(decl, [p_1, v, imp])
				pass
			if not J.t((float(decl.size()) if decl is Array else J.length_(decl))):
				return null
			for s_1 in J.iter(J.fcall(splitTop_[0], [head, ","])):
				if J.eq(J.mc_trim(s_1), ":root"):
					for _it9 in J.iter(decl):
						var p_2 = (_it9[0] if _it9 is Array and _it9.size() > 0 else J.gi(_it9, 0.0))
						var v_1 = (_it9[1] if _it9 is Array and _it9.size() > 1 else J.gi(_it9, 1.0))
						if J.mc_startsWith(p_2, "--"):
							J.si(vars[0], p_2, v_1)
							pass
						pass
					continue
					pass
				var S_ = J.fcall(sel[0], [s_1])
				if not (S_ is Array or S_ is Dictionary or (S_ and S_ == S_)):
					continue
					pass
				if S_ is Dictionary: S_["decl"] = decl
				else: J.sk(S_, "decl", decl)
				var _t10 = J.n(order[0])
				order[0] = _t10 + 1.0
				if S_ is Dictionary: S_["order"] = _t10
				else: J.sk(S_, "order", _t10)
				var r = J.gi((S_.get("parts") if S_ is Dictionary else J.g(S_, "parts")), 0.0)
				var key = (("." + J.s(J.gi((r.get("cls") if r is Dictionary else J.g(r, "cls")), 0.0))) if J.t(J.length_((r.get("cls") if r is Dictionary else J.g(r, "cls")))) else ((r.get("tag") if r is Dictionary else J.g(r, "tag")) if J.t((r.get("tag") if r is Dictionary else J.g(r, "tag"))) else "*"))
				if not J.mc_has(idx[0], key):
					J.mc_set(idx[0], key, [])
					pass
				J.mc_push(J.mc_get(idx[0], key), S_)
				pass
		addRule[0] = _fn8
		src[0] = J.mc_replace(J.s((J.g(J.builtin("window"), "__css") if J.t(J.g(J.builtin("window"), "__css")) else "")), J.re("\\/\\*[\\s\\S]*?\\*\\/", "g"), "")
		vars[0] = {}
		idx[0] = J.new_obj("Map", [])
		order[0] = 0.0
		KEEP[0] = _RE5
		var _f11 = func(h = null):
			var _f12 = func(q = null):
				q = J.mc_trim(q)
				if J.mc_test(_RE7, q):
					return false
				var ok = [null]
				ok[0] = true
				var _f13 = func(_u = null, k_2 = null, n_ = null):
					if (J.gt(VW, J.n(n_)) if (k_2 is String and k_2 == "max") else J.lt(VW, J.n(n_))):
						ok[0] = false
						pass
					return ""
				J.mc_replace(q, J.re("\\((max|min)-width:\\s*([\\d.]+)px\\)", "g"), _f13)
				return ok[0]
			return J.mc_some(J.mc_split(J.mc_replace(h, _RE6, ""), ","), _f12)
		mediaOk[0] = _f11
		var _f14 = func(s_2 = null, ch = null):
			var out = []
			var d_1 = 0.0
			var q_1 = ""
			var cur = ""
			for c_2 in J.iter(s_2):
				if (q_1 is Array or q_1 is Dictionary or (q_1 and q_1 == q_1)):
					if J.eq(c_2, q_1):
						q_1 = ""
						pass
					cur = J.add(cur, c_2)
					continue
					pass
				if ((c_2 is String and c_2 == "\"") or (c_2 is String and c_2 == "'")):
					q_1 = c_2
					cur = J.add(cur, c_2)
					continue
					pass
				if ((c_2 is String and c_2 == "(") or (c_2 is String and c_2 == "[")):
					d_1 = J.n(d_1) + 1.0
					pass
				else:
					if ((c_2 is String and c_2 == ")") or (c_2 is String and c_2 == "]")):
						d_1 = J.n(d_1) + -1.0
						pass
				if (J.eq(c_2, ch) and not (d_1 is Array or d_1 is Dictionary or (d_1 and d_1 == d_1))):
					J.mc_push(out, cur)
					cur = ""
					pass
				else:
					cur = J.add(cur, c_2)
					pass
				pass
			J.mc_push(out, cur)
			return out
		splitTop_[0] = _f14
		var _f15 = func(s_3 = null):
			var c_3 = {"tag": null, "cls": [], "at": [], "not": []}
			var _f16 = func(_u_1 = null, x = null):
				var n__1 = J.fcall(comp[0], [J.mc_trim(x)])
				if (n__1 is Array or n__1 is Dictionary or (n__1 and n__1 == n__1)):
					J.mc_push((c_3.get("not") if c_3 is Dictionary else J.g(c_3, "not")), n__1)
					pass
				else:
					if c_3 is Dictionary: c_3["bad"] = 1.0
					else: J.sk(c_3, "bad", 1.0)
					pass
				return ""
			var rest = J.mc_replace(s_3, J.re(":not\\(([^()]*)\\)", "g"), _f16)
			var _f17 = func(_u_2 = null, n__2 = null, op = null, v_2 = null):
				J.mc_push((c_3.get("at") if c_3 is Dictionary else J.g(c_3, "at")), [n__2, (op if (op is Array or op is Dictionary or (op and op == op)) else ""), (v_2 if (v_2 is Array or v_2 is Dictionary or (v_2 and v_2 == v_2)) else "")])
				return ""
			rest = J.mc_replace(rest, J.re("\\[([\\w-]+)(?:([~^$*|]?=)\\s*\"?([^\"\\]]*)\"?)?\\]", "g"), _f17)
			var _f18 = func(_u_3 = null, x_1 = null):
				J.mc_push((c_3.get("cls") if c_3 is Dictionary else J.g(c_3, "cls")), x_1)
				return ""
			var _f19 = func(_u_4 = null, x_2 = null):
				if c_3 is Dictionary: c_3["id"] = x_2
				else: J.sk(c_3, "id", x_2)
				return ""
			rest = J.mc_replace(J.mc_replace(rest, J.re("\\.([\\w-]+)", "g"), _f18), J.re("#([\\w-]+)", "g"), _f19)
			var _f20 = func(_u_5 = null, x_3 = null):
				if (not (x_3 is String and x_3 == "*")):
					if c_3 is Dictionary: c_3["tag"] = J.mc_toLowerCase(x_3)
					else: J.sk(c_3, "tag", J.mc_toLowerCase(x_3))
					pass
				return ""
			rest = J.mc_replace(rest, _RE8, _f20)
			return (null if ((rest is Array or rest is Dictionary or (rest and rest == rest)) or J.t((c_3.get("bad") if c_3 is Dictionary else J.g(c_3, "bad")))) else c_3)
		comp[0] = _f15
		var walk = [null]
		var _f21 = func(s_4 = null):
			var i_2 = 0.0
			while J.lt(i_2, (float(s_4.size()) if s_4 is Array else J.length_(s_4))):
				var ob = J.mc_indexOf(s_4, "{", i_2)
				if J.lt(ob, 0.0):
					break
					pass
				var head_1 = J.mc_trim(J.mc_slice(s_4, i_2, ob))
				var d_2 = 1.0
				var j = J.add(ob, 1.0)
				var q_2 = ""
				while (J.lt(j, (float(s_4.size()) if s_4 is Array else J.length_(s_4))) and (d_2 is Array or d_2 is Dictionary or (d_2 and d_2 == d_2))):
					var c_4 = J.gi(s_4, j)
					if (q_2 is Array or q_2 is Dictionary or (q_2 and q_2 == q_2)):
						if J.eq(c_4, q_2):
							q_2 = ""
							pass
						pass
					else:
						if ((c_4 is String and c_4 == "\"") or (c_4 is String and c_4 == "'")):
							q_2 = c_4
							pass
						else:
							if (c_4 is String and c_4 == "{"):
								d_2 = J.n(d_2) + 1.0
								pass
							else:
								if (c_4 is String and c_4 == "}"):
									d_2 = J.n(d_2) + -1.0
									pass
					j = J.n(j) + 1.0
					pass
				var body_1 = J.mc_slice(s_4, J.add(ob, 1.0), (J.n(j) - 1.0))
				if J.mc_startsWith(head_1, "@"):
					if (J.mc_test(_RE6, head_1) and J.t(J.fcall(mediaOk[0], [head_1]))):
						J.fcall(walk[0], [body_1])
						pass
					pass
				else:
					J.fcall(addRule[0], [head_1, body_1])
					pass
				i_2 = j
				pass
		walk[0] = _f21
		J.fcall(_f21, [src[0]])
		for box in [sel, addRule, mediaOk, splitTop_, comp, walk]:   # these functions hold their own boxes: let go, or they never free
			box[0] = null
		return {"vars": vars[0], "idx": idx[0]}
	CSSX = J.fcall(_f5, [])
	NAMED = {"white": "#ffffff", "black": "#000000", "red": "#ff0000", "transparent": null}
	INHERIT = ["color", "fz", "fw", "fi", "fd", "caps", "ta"]
	STY_MEMO = J.new_obj("Map", [])
	var _t22 = colr(J.gi((CSSX.get("vars") if CSSX is Dictionary else J.g(CSSX, "vars")), "--bone"))
	ROOT_STY = {"key": "", "vars": J.call_static("Object", "create", [null]), "color": (_t22 if (_t22 is Array or _t22 is Dictionary or (_t22 and _t22 == _t22)) else "#e8dec6ff"), "fz": 15.0, "fw": 400.0, "fi": false, "fd": "", "caps": "", "ta": ""}
	SG_MEMO = J.new_obj("Map", [])
	INLINE_TAG = {"span": 1.0, "b": 1.0, "strong": 1.0, "i": 1.0, "em": 1.0, "a": 1.0, "small": 1.0, "code": 1.0, "abbr": 1.0, "sup": 1.0, "sub": 1.0, "u": 1.0, "s": 1.0, "q": 1.0, "time": 1.0, "mark": 1.0, "kbd": 1.0, "label": 0.0}
	BODY_EL = {"tag": "body", "cls": [], "at": {}, "up": null}
	APP_EL = {"tag": "div", "cls": [], "at": {"id": "app"}, "up": BODY_EL}
	APP_STY = null
	VIEW_MEMO = J.new_obj("Map", [])
	ICO_CLS = J.data("inside", "ICO_CLS")
	ICO_MEMO = J.new_obj("Map", [])
	PIC_ID = J.new_obj("Map", [])
	PIC_SVG = []
	RAW_ID = J.new_obj("Map", [])
	RAW_SVG = []
	var _f23 = func(c_5 = null):
		var x_4 = [null]
		x_4[0] = (J.ushr((c_5.get("n") if c_5 is Dictionary else J.g(c_5, "n")), 0.0) if J.t(J.ushr((c_5.get("n") if c_5 is Dictionary else J.g(c_5, "n")), 0.0)) else 1.0)
		var _f24 = func():
			x_4[0] = J.ushr((J.m_imul(x_4[0], 1664525.0) + 1013904223.0), 0.0)
			return J.div(J.n(x_4[0]), 4294967296.0)
		J.sk(J.builtin("Math"), "random", _f24)
		if ((c_5.get("t") if c_5 is Dictionary else J.g(c_5, "t")) != null):
			var t = J.n((c_5.get("t") if c_5 is Dictionary else J.g(c_5, "t")))
			var _f25 = func():
				return t
			J.sk(J.builtin("Date"), "now", _f25)
			pass
		return {}
	var _f26 = func():
		return {"engine": "Ledger of the Dead (web rules)", "gates": (float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)), "saveKey": L_GameData.SAVE_KEY}
	var _f27 = func():
		return {}
	var _f28 = func():
		L_GamePlayer.newGame()
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = false
		else: J.sk(L_UiIcons.ui, "title", false)
		return {}
	var _f29 = func(c_6 = null):
		var g = (J.call_static("JSON", "parse", [(c_6.get("save") if c_6 is Dictionary else J.g(c_6, "save"))]) if J.eq(J.typeof_((c_6.get("save") if c_6 is Dictionary else J.g(c_6, "save"))), "string") else (c_6.get("save") if c_6 is Dictionary else J.g(c_6, "save")))
		if not J.t(adopt(g)):
			J.throw_(J.new_obj("Error", ["That save could not be read."]))
			return null
		_loaded()
		return {}
	var _f30 = func(c_7 = null):
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = false
		else: J.sk(L_UiIcons.ui, "title", false)
		if not J.t(L_GamePlayer.importCode((c_7.get("code") if c_7 is Dictionary else J.g(c_7, "code")))):
			J.throw_(J.new_obj("Error", ["That save code could not be read."]))
			return null
		_loaded()
		return {}
	var _f31 = func(c_x = null):   # R78: {"nocode": true} (the client's autosave) leaves out the long save code
		if c_x is Dictionary and J.t(c_x.get("nocode")):
			return {"save": J.call_static("JSON", "stringify", [L_GameData.S])}
		return {"save": J.call_static("JSON", "stringify", [L_GameData.S]), "code": L_GamePlayer.exportCode()}
	var _f32 = func(c_8 = null):
		var t_1 = {"id": J.s((c_8.get("id") if c_8 is Dictionary else J.g(c_8, "id"))), "value": J.s(("" if ((c_8.get("value") if c_8 is Dictionary else J.g(c_8, "value")) == null) else (c_8.get("value") if c_8 is Dictionary else J.g(c_8, "value")))), "tagName": "INPUT", "dataset": {}}
		for f in J.iter((J.g(J.g(J.builtin("window"), "__listeners"), "input") if J.t(J.g(J.g(J.builtin("window"), "__listeners"), "input")) else [])):
			J.fcall(f, [{"target": t_1}])
			pass
		return {}
	var _f33 = func(c_9 = null):
		var _f34 = func(x_5 = null):
			return iconSVG(J.s((x_5.get("kind") if x_5 is Dictionary else J.g(x_5, "kind"))), J.bor((x_5.get("rank") if x_5 is Dictionary else J.g(x_5, "rank")), 0.0), {"boss": (not not J.t((x_5.get("boss") if x_5 is Dictionary else J.g(x_5, "boss")))), "elite": (not not J.t((x_5.get("elite") if x_5 is Dictionary else J.g(x_5, "elite")))), "stage": J.bor((x_5.get("stage") if x_5 is Dictionary else J.g(x_5, "stage")), 0.0), "role": (x_5.get("role") if x_5 is Dictionary else J.g(x_5, "role"))})
		return {"svg": J.mc_map(((c_9.get("list") if c_9 is Dictionary else J.g(c_9, "list")) if J.t((c_9.get("list") if c_9 is Dictionary else J.g(c_9, "list"))) else []), _f34)}
	var _f35 = func(c_10 = null):
		var _f36 = func(id = null):
			var _t37 = J.gi(PIC_SVG, J.n(J.mc_slice(J.s(id), 1.0)))
			return (_t37 if (_t37 is Array or _t37 is Dictionary or (_t37 and _t37 == _t37)) else "")
		return {"svg": J.mc_map(((c_10.get("ids") if c_10 is Dictionary else J.g(c_10, "ids")) if J.t((c_10.get("ids") if c_10 is Dictionary else J.g(c_10, "ids"))) else []), _f36)}
	var _f38 = func(c_11 = null):
		var _f39 = func(x_6 = null):
			return tx(J.s(x_6))
		return {"out": J.mc_map(((c_11.get("s") if c_11 is Dictionary else J.g(c_11, "s")) if J.t((c_11.get("s") if c_11 is Dictionary else J.g(c_11, "s"))) else []), _f39)}
	var _f40 = func(c_12 = null):
		if L_Scenes.VIEW is Dictionary: L_Scenes.VIEW["lang"] = ("tr" if J.eq((c_12.get("v") if c_12 is Dictionary else J.g(c_12, "v")), "tr") else "en")
		else: J.sk(L_Scenes.VIEW, "lang", ("tr" if J.eq((c_12.get("v") if c_12 is Dictionary else J.g(c_12, "v")), "tr") else "en"))
		L_UiView.saveView()
		return {}
	var _f41 = func(c_13 = null):
		var f_1 = J.gi(L_UiInput.ACTIONS, (c_13.get("a") if c_13 is Dictionary else J.g(c_13, "a")))
		if not (f_1 is Array or f_1 is Dictionary or (f_1 and f_1 == f_1)):
			J.throw_(J.new_obj("Error", [("No such action: " + J.s((c_13.get("a") if c_13 is Dictionary else J.g(c_13, "a"))))]))
			return null
		J.fcall(f_1, [(null if ((c_13.get("k") if c_13 is Dictionary else J.g(c_13, "k")) == null) else J.s((c_13.get("k") if c_13 is Dictionary else J.g(c_13, "k"))))])
		L_UiInput.settled()
		return {}
	var _native = func(c = null):   # R55: the client draws native screens (see screens.gd)
		L_Screens.native = J.t(J.g(c, "v"))
		return {}
	CMDS = {"seed": _f23, "hello": _f26, "state": _f27, "new_game": _f28, "load_json": _f29, "load_code": _f30, "export": _f31, "type": _f32, "icons": _f33, "svgs": _f35, "tr": _f38, "lang": _f40, "press": _f41, "native": _native}
	var _f42 = func():
		J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "toggle", ["hell", (J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "tower") if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") else (not not (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw")))))])
		J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "toggle", ["fight", (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))])
		J.set_len(L_GamePlayer.MOMENTS, 0.0)
		if J.t((L_UiIcons.ui.get("title") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "title"))):
			var _xs43 = J.exc_save()
			L_Scenes.scene()
			pass
			if J.exc != null:
				var _e_1 = J.exc_take()
				pass
			J.exc_restore(_xs43)
			var _xs44 = J.exc_save()
			L_Scenes.music()
			pass
			if J.exc != null:
				var _e_2 = J.exc_take()
				pass
			J.exc_restore(_xs44)
			return null
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["scr"] = ((J.s((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))) + "|") + J.s(((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")) if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") else (((J.s((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw")) else "g")) + ":") + J.s(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"))) if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else ""))))
		else: J.sk(L_UiIcons.ui, "scr", ((J.s((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode"))) + "|") + J.s(((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")) if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") else (((J.s((J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw") if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw")) else "g")) + ":") + J.s(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "room"))) if J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) else "")))))
		if L_UiIcons.ui is Dictionary: L_UiIcons.ui["goto"] = null
		else: J.sk(L_UiIcons.ui, "goto", null)
		if (J.t((L_UiIcons.ui.get("shake") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "shake"))) and not J.t((L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm")))):
			if L_UiIcons.ui is Dictionary: L_UiIcons.ui["shake"] = false
			else: J.sk(L_UiIcons.ui, "shake", false)
			pass
		var _xs45 = J.exc_save()
		L_Scenes.bossBg()
		pass
		if J.exc != null:
			var _e_3 = J.exc_take()
			pass
		J.exc_restore(_xs45)
		var _xs46 = J.exc_save()
		L_Scenes.scene()
		pass
		if J.exc != null:
			var _e_4 = J.exc_take()
			pass
		J.exc_restore(_xs46)
		var _xs47 = J.exc_save()
		L_UiScreens.srAnnounce()
		pass
		if J.exc != null:
			var _e_5 = J.exc_take()
			pass
		J.exc_restore(_xs47)
		var _xs48 = J.exc_save()
		L_Scenes.music()
		pass
		if J.exc != null:
			var _e_6 = J.exc_take()
			pass
		J.exc_restore(_xs48)
		var _xs49 = J.exc_save()
		L_Fx.fxSync()
		pass
		if J.exc != null:
			var _e_7 = J.exc_take()
			pass
		J.exc_restore(_xs49)
		J.fcall(L_GamePlayer.save, [])
	L_UiInput.render = _f42
	var _f50 = func(cmd_ = null):
		J.set_len(TL, 0.0)
		var f_2 = J.gi(CMDS, ((cmd_.get("cmd") if cmd_ is Dictionary else J.g(cmd_, "cmd")) if (cmd_ is Array or cmd_ is Dictionary or (cmd_ and cmd_ == cmd_)) else cmd_))
		if not (f_2 is Array or f_2 is Dictionary or (f_2 and f_2 == f_2)):
			return {"ok": false, "error": ("Unknown command " + J.s(((cmd_.get("cmd") if cmd_ is Dictionary else J.g(cmd_, "cmd")) if (cmd_ is Array or cmd_ is Dictionary or (cmd_ and cmd_ == cmd_)) else cmd_)))}
		var _xs51 = J.exc_save()
		var _t52 = J.fcall(f_2, [cmd_])
		var data = (_t52 if (_t52 is Array or _t52 is Dictionary or (_t52 and _t52 == _t52)) else {})
		pass
		if J.exc == null and QUIET.has(J.s(J.g(cmd_, "cmd"))):   # R77: a look-up changes nothing: no state to send back
			return {"ok": true, "data": data, "events": []}
		if J.exc == null:
			var _f53 = func(e_8 = null):
				return ({"t": "log", "m": tx((e_8.get("m") if e_8 is Dictionary else J.g(e_8, "m"))), "c": (e_8.get("c") if e_8 is Dictionary else J.g(e_8, "c"))} if J.eq((e_8.get("t") if e_8 is Dictionary else J.g(e_8, "t")), "log") else e_8)
			var ev_ = J.mc_map(TL, _f53)
			L_Native.memo_begin()
			var st_ = state()
			L_Native.memo_end()
			return {"ok": true, "data": data, "events": ev_, "state": st_}
		if J.exc != null:
			var e_9 = J.exc_take()
			return {"ok": false, "error": J.s((((e_9.get("message") if e_9 is Dictionary else J.g(e_9, "message")) if (e_9 is Array or e_9 is Dictionary or (e_9 and e_9 == e_9)) else e_9) if J.t(((e_9.get("message") if e_9 is Dictionary else J.g(e_9, "message")) if (e_9 is Array or e_9 is Dictionary or (e_9 and e_9 == e_9)) else e_9)) else e_9)), "events": J.mc_slice(TL), "state": (state() if (L_GameData.S is Array or L_GameData.S is Dictionary or (L_GameData.S and L_GameData.S == L_GameData.S)) else null)}
		J.exc_restore(_xs51)
	J.sk(J.builtin("window"), "__bridge", {"handle": _f50})

static func musicInfo():
	var scene_ = L_Scenes.musicScene()
	var P_ = L_Scenes.themeOf(scene_)
	var _t1 = (J.gi(L_Scenes.PADS, (P_.get("pad") if P_ is Dictionary else J.g(P_, "pad"))) if J.t((P_.get("pad") if P_ is Dictionary else J.g(P_, "pad"))) else (P_.get("pad") if P_ is Dictionary else J.g(P_, "pad")))
	return {"scene": scene_, "seed": L_Scenes.strHash(scene_), "P": P_, "mode": (J.gi(L_Scenes.MODES, (P_.get("mode") if P_ is Dictionary else J.g(P_, "mode"))) if J.t(J.gi(L_Scenes.MODES, (P_.get("mode") if P_ is Dictionary else J.g(P_, "mode")))) else (L_Scenes.MODES.get("aeo") if L_Scenes.MODES is Dictionary else J.g(L_Scenes.MODES, "aeo"))), "voice": (J.gi(L_Scenes.VOICES, (P_.get("lead") if P_ is Dictionary else J.g(P_, "lead"))) if J.t(J.gi(L_Scenes.VOICES, (P_.get("lead") if P_ is Dictionary else J.g(P_, "lead")))) else null), "pad": (_t1 if (_t1 is Array or _t1 is Dictionary or (_t1 and _t1 == _t1)) else null)}

static func plain(h = null):
	return L_PageReader.plain(h)

static func plain__js(h = null):
	var _f1 = func(_u = null, n_ = null):
		return J.call_static("String", "fromCharCode", [J.n(n_)])
	var _f2 = func(e = null):
		return (J.gi(ENT, e) if J.t(J.gi(ENT, e)) else " ")
	return J.mc_trim(J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace(J.s((h if (h is Array or h is Dictionary or (h and h == h)) else "")), J.re("<kbd>[\\s\\S]*?<\\/kbd>", "g"), ""), J.re("<[^>]*>", "g"), " "), J.re("&#(\\d+);", "g"), _f1), J.re("&[a-z]+;|&#39;", "g"), _f2), J.re("\\s+", "g"), " "))

static func attr(s = null, n_ = null):
	var m = J.mc_match(s, J.new_obj("RegExp", [(("\\s" + J.s(n_)) + "=\"([^\"]*)\"")]))
	return (plain((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))) if (m is Array or m is Dictionary or (m and m == m)) else null)

static func buttons(html = null):
	var _f1 = func(b = null):
		return J.eq((b.get("t") if b is Dictionary else J.g(b, "t")), "btn")
	var _f2 = func(b_1 = null):
		return {"a": (b_1.get("a") if b_1 is Dictionary else J.g(b_1, "a")), "k": (b_1.get("k") if b_1 is Dictionary else J.g(b_1, "k")), "label": (b_1.get("label") if b_1 is Dictionary else J.g(b_1, "label")), "on": (b_1.get("on") if b_1 is Dictionary else J.g(b_1, "on")), "tip": (b_1.get("tip") if b_1 is Dictionary else J.g(b_1, "tip"))}
	return J.mc_map(J.mc_filter(blocks(html), _f1), _f2)

static func tx(s = null):
	s = plain(s)
	return (L_UiView.trText(s) if (J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr") and J.mc_test(_RE9, s)) else s)

static func blocks(html = null):
	return L_PageReader.blocks(html)

static func blocks__js(html = null):
	html = markIcons(J.s((html if (html is Array or html is Dictionary or (html and html == html)) else "")))
	var out = []
	var stack = []
	var para = [null]
	para[0] = ""
	var skip = 0.0
	var ctl = null
	var pic = [null]
	pic[0] = null
	var _f1 = func():
		var t = J.mc_trim(J.mc_replace(para[0], J.re("\\s+", "g"), " "))
		para[0] = ""
		if not (t is Array or t is Dictionary or (t and t == t)):
			return null
		var _f2 = func(x = null):
			return (x.get("head") if x is Dictionary else J.g(x, "head"))
		var h = J.mc_find(stack, _f2)
		var b = ({"t": "h", "text": t, "lv": (h.get("head") if h is Dictionary else J.g(h, "head"))} if (h is Array or h is Dictionary or (h and h == h)) else {"t": "p", "text": t})
		if (J.t(pic[0]) and not (h is Array or h is Dictionary or (h and h == h))):
			if b is Dictionary: b["icon"] = pic[0]
			else: J.sk(b, "icon", pic[0])
			pic[0] = null
			pass
		J.mc_push(out, b)
	var flush = _f1
	var re = J.re("<!--[\\s\\S]*?-->|<(\\/?)([a-zA-Z0-9]+)([^>]*)>|([^<]+)", "g")
	var m = null
	while true:
		var _t4 = J.mc_exec(re, html)
		m = _t4
		if not ((_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4))):
			break
		if ((m[4] if m is Array and m.size() > 4 else J.gi(m, 4.0)) != null):
			if (skip is Array or skip is Dictionary or (skip and skip == skip)):
				continue
				pass
			var s = tx((m[4] if m is Array and m.size() > 4 else J.gi(m, 4.0)))
			if not (s is Array or s is Dictionary or (s and s == s)):
				continue
				pass
			if (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)):
				var _o5 = ctl
				var _t6 = (J.s(J.g(_o5, "text")) + (" " + J.s(s)))
				J.sk_acc(_o5, "text", _t6)
				pass
			else:
				para[0] = (J.s(para[0]) + ((" " if (J.t(para[0]) and not J.mc_test(_RE10, para[0])) else "") + J.s(s)))
				pass
			continue
			pass
		if not J.t((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0))):
			continue
			pass
		var close = (not not J.t((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))))
		var tag = J.mc_toLowerCase((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)))
		var at = ((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0)) if J.t((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0))) else "")
		if not (close is Array or close is Dictionary or (close and close == close)):
			if (tag is String and tag == "lotdicon"):
				if not (skip is Array or skip is Dictionary or (skip and skip == skip)):
					var ic = {"k": attr(at, "k"), "tier": attr(at, "tier"), "rank": attr(at, "rank")}
					if ((ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)) and J.eq((ctl.get("t") if ctl is Dictionary else J.g(ctl, "t")), "btn")):
						if ctl is Dictionary: ctl["icon"] = ((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon")) if J.t((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon"))) else ic)
						else: J.sk(ctl, "icon", ((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon")) if J.t((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon"))) else ic))
						pass
					else:
						if J.t(J.mc_trim(para[0])):
							J.fcall(flush, [])
							pass
						pic[0] = ic
						pass
					pass
				continue
				pass
			if ((((tag is String and tag == "input") or (tag is String and tag == "textarea")) and not (skip is Array or skip is Dictionary or (skip and skip == skip))) and not (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl))):
				var id = attr(at, "id")
				var _t7 = attr(at, "type")
				var ty = (_t7 if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else "text")
				if (((id is Array or id is Dictionary or (id and id == id)) and not J.mc_test(_RE11, ty)) and not J.mc_test(_RE12, at)):
					J.fcall(flush, [])
					var _t8 = attr(at, "value")
					var _t9 = attr(at, "placeholder")
					var _t10 = (_t9 if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else attr(at, "aria-label"))
					var _t11 = attr(at, "maxlength")
					J.mc_push(out, {"t": "input", "id": id, "value": (_t8 if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else ""), "ph": tx((_t10 if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else "")), "max": J.n((_t11 if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else 0.0))})
					pass
				pass
			if (J.t(J.gi(VOID, tag)) or J.mc_test(_RE13, at)):
				if ((tag is String and tag == "br") and not (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl))):
					para[0] = (J.s(para[0]) + " ")
					pass
				continue
				pass
			var _t12 = J.mc_test(_RE14, at)
			var hidden = (_t12 if (_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12)) else J.mc_test(_RE15, at))
			var fr = {"tag": tag, "skip": (J.gi(SKIP, tag) if J.t(J.gi(SKIP, tag)) else hidden)}
			if J.t((fr.get("skip") if fr is Dictionary else J.g(fr, "skip"))):
				skip = J.n(skip) + 1.0
				pass
			if not (skip is Array or skip is Dictionary or (skip and skip == skip)):
				var _t13 = attr(at, "class")
				var cls = (_t13 if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else "")
				var head = (J.n((tag[1] if tag is Array and tag.size() > 1 else J.gi(tag, 1.0))) if J.mc_test(_RE16, tag) else (3.0 if J.mc_test(_RE17, cls) else 0.0))
				if (J.t(J.gi(BLOCK, tag)) or (head is Array or head is Dictionary or (head and head == head))):
					J.fcall(flush, [])
					pass
				if (head is Array or head is Dictionary or (head and head == head)):
					if fr is Dictionary: fr["head"] = head
					else: J.sk(fr, "head", head)
					pass
				var a = attr(at, "data-a")
				if (((not (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)) and (a is Array or a is Dictionary or (a and a == a))) and J.t(J.gi(L_UiInput.ACTIONS, a))) and ((tag is String and tag == "button") or J.mc_test(_RE18, at))):
					J.fcall(flush, [])
					var _t14 = attr(at, "title")
					var _t16 = J.mc_test(_RE20, at)
					var _t17 = _t16
					if not (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)):
						_t17 = (J.mc_test(_RE21, cls) and J.mc_test(_RE22, at))
					ctl = {"t": "btn", "a": a, "k": attr(at, "data-k"), "text": "", "on": (not J.mc_test(_RE19, at)), "tip": tx((_t14 if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else "")), "sel": _t17, "tab": J.mc_test(_RE22, at)}
					if fr is Dictionary: fr["ctl"] = true
					else: J.sk(fr, "ctl", true)
					pass
				else:
					if (((not (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)) and (tag is String and tag == "select")) and (a is Array or a is Dictionary or (a and a == a))) and J.t(J.gi(L_UiInput.ACTIONS, a))):
						J.fcall(flush, [])
						var _t18 = attr(at, "aria-label")
						ctl = {"t": "sel", "a": a, "opts": [], "text": "", "label": tx((_t18 if (_t18 is Array or _t18 is Dictionary or (_t18 and _t18 == _t18)) else ""))}
						if fr is Dictionary: fr["ctl"] = true
						else: J.sk(fr, "ctl", true)
						pass
					else:
						if (((ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)) and J.eq((ctl.get("t") if ctl is Dictionary else J.g(ctl, "t")), "sel")) and (tag is String and tag == "option")):
							J.mc_push(J.g(ctl, "opts"), {"v": attr(at, "value"), "text": "", "on": J.mc_test(_RE23, at)})
							pass
				var _t20 = null
				if ((tag is String and tag == "i") and J.mc_test(_RE24, cls)):
					var _t21 = J.mc_match(at, _RE25)
					_t20 = J.gi((_t21 if (_t21 is Array or _t21 is Dictionary or (_t21 and _t21 == _t21)) else []), 1.0)
				else:
					_t20 = null
				var w = _t20
				if ((w != null) and not (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl))):
					J.fcall(flush, [])
					var _t22 = J.mc_match(cls, _RE26)
					var _t23 = J.gi((_t22 if (_t22 is Array or _t22 is Dictionary or (_t22 and _t22 == _t22)) else []), 1.0)
					J.mc_push(out, {"t": "bar", "v": J.n(w), "k": (_t23 if (_t23 is Array or _t23 is Dictionary or (_t23 and _t23 == _t23)) else "")})
					pass
				pass
			J.mc_push(stack, fr)
			pass
		else:
			var i = ((float(stack.size()) if stack is Array else J.length_(stack)) - 1.0)
			while (J.ge(i, 0.0) and (not J.eq(J.g(J.gi(stack, i), "tag"), tag))):
				i = J.n(i) + -1.0
				pass
			if J.lt(i, 0.0):
				continue
				pass
			while J.gt((float(stack.size()) if stack is Array else J.length_(stack)), i):
				var fr_1 = J.mc_pop(stack)
				if J.t((fr_1.get("skip") if fr_1 is Dictionary else J.g(fr_1, "skip"))):
					skip = J.n(skip) + -1.0
					pass
				if (J.t((fr_1.get("ctl") if fr_1 is Dictionary else J.g(fr_1, "ctl"))) and (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl))):
					if J.eq((ctl.get("t") if ctl is Dictionary else J.g(ctl, "t")), "btn"):
						var _t24 = J.mc_trim(J.mc_replace(J.g(ctl, "text"), J.re("\\s+", "g"), " "))
						var _t25 = (_t24 if (_t24 is Array or _t24 is Dictionary or (_t24 and _t24 == _t24)) else (ctl.get("tip") if ctl is Dictionary else J.g(ctl, "tip")))
						if ctl is Dictionary: ctl["label"] = (_t25 if (_t25 is Array or _t25 is Dictionary or (_t25 and _t25 == _t25)) else ("" if (J.t((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon"))) or J.t(pic[0])) else (ctl.get("a") if ctl is Dictionary else J.g(ctl, "a"))))
						else: J.sk(ctl, "label", (_t25 if (_t25 is Array or _t25 is Dictionary or (_t25 and _t25 == _t25)) else ("" if (J.t((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon"))) or J.t(pic[0])) else (ctl.get("a") if ctl is Dictionary else J.g(ctl, "a")))))
						J.del(ctl, "text")
						if (not J.t((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon"))) and J.t(pic[0])):
							if ctl is Dictionary: ctl["icon"] = pic[0]
							else: J.sk(ctl, "icon", pic[0])
							pic[0] = null
							pass
						if (J.t((ctl.get("label") if ctl is Dictionary else J.g(ctl, "label"))) or J.t((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon")))):
							J.mc_push(out, ctl)
							pass
						pass
					else:
						J.del(ctl, "text")
						J.mc_push(out, ctl)
						pass
					ctl = null
					pass
				else:
					if (not (skip is Array or skip is Dictionary or (skip and skip == skip)) and (J.t(J.gi(BLOCK, (fr_1.get("tag") if fr_1 is Dictionary else J.g(fr_1, "tag")))) or J.t((fr_1.get("head") if fr_1 is Dictionary else J.g(fr_1, "head"))))):
						J.fcall(flush, [])
						pass
				pass
			if ((((ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)) and J.eq((ctl.get("t") if ctl is Dictionary else J.g(ctl, "t")), "sel")) and (tag is String and tag == "option")) and J.t(J.length_(J.g(ctl, "opts")))):
				var o = J.gi(J.g(ctl, "opts"), (J.length_(J.g(ctl, "opts")) - 1.0))
				J.sk_acc(o, "text", J.mc_trim(J.mc_replace(J.g(ctl, "text"), J.re("\\s+", "g"), " ")))
				J.sk_acc(ctl, "text", "")
				pass
			pass
		pass
	J.fcall(flush, [])
	return out

static func ckey(c = null):
	return (("#" + J.s((c.get("id") if c is Dictionary else J.g(c, "id")))) if J.t((c.get("id") if c is Dictionary else J.g(c, "id"))) else (("." + J.s(J.gi((c.get("cls") if c is Dictionary else J.g(c, "cls")), 0.0))) if J.t(J.length_((c.get("cls") if c is Dictionary else J.g(c, "cls")))) else ((c.get("tag") if c is Dictionary else J.g(c, "tag")) if J.t((c.get("tag") if c is Dictionary else J.g(c, "tag"))) else null)))

static func ancKeys(el = null):
	if J.t((el.get("ak") if el is Dictionary else J.g(el, "ak"))):
		return (el.get("ak") if el is Dictionary else J.g(el, "ak"))
	var a = {}
	var P_ = (el.get("up") if el is Dictionary else J.g(el, "up"))
	if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		J.call_static("Object", "assign", [a, ancKeys(P_)])
		J.si(a, (P_.get("tag") if P_ is Dictionary else J.g(P_, "tag")), 1.0)
		for c in J.iter((P_.get("cls") if P_ is Dictionary else J.g(P_, "cls"))):
			J.si(a, ("." + J.s(c)), 1.0)
			pass
		if J.t(J.g((P_.get("at") if P_ is Dictionary else J.g(P_, "at")), "id")):
			J.si(a, ("#" + J.s(J.g((P_.get("at") if P_ is Dictionary else J.g(P_, "at")), "id"))), 1.0)
			pass
		pass
	if el is Dictionary: el["ak"] = a
	else: J.sk(el, "ak", a)
	return a

static func cmatch(c = null, el = null):
	if (J.t((c.get("tag") if c is Dictionary else J.g(c, "tag"))) and (not J.eq((c.get("tag") if c is Dictionary else J.g(c, "tag")), (el.get("tag") if el is Dictionary else J.g(el, "tag"))))):
		return false
	if (J.t((c.get("id") if c is Dictionary else J.g(c, "id"))) and (not J.eq(J.g((el.get("at") if el is Dictionary else J.g(el, "at")), "id"), (c.get("id") if c is Dictionary else J.g(c, "id"))))):
		return false
	for k in J.iter((c.get("cls") if c is Dictionary else J.g(c, "cls"))):
		if not J.mc_includes((el.get("cls") if el is Dictionary else J.g(el, "cls")), k):
			return false
		pass
	for _it1 in J.iter((c.get("at") if c is Dictionary else J.g(c, "at"))):
		var n_ = (_it1[0] if _it1 is Array and _it1.size() > 0 else J.gi(_it1, 0.0))
		var op = (_it1[1] if _it1 is Array and _it1.size() > 1 else J.gi(_it1, 1.0))
		var v = (_it1[2] if _it1 is Array and _it1.size() > 2 else J.gi(_it1, 2.0))
		var x = J.gi((el.get("at") if el is Dictionary else J.g(el, "at")), n_)
		if (x == null):
			return false
		if ((op is String and op == "=") and (not J.eq(x, v))):
			return false
		if ((op is String and op == "^=") and not J.mc_startsWith(x, v)):
			return false
		if ((op is String and op == "*=") and not J.mc_includes(x, v)):
			return false
		if ((op is String and op == "~=") and not J.mc_includes(J.mc_split(x, _RE2), v)):
			return false
		if ((op is String and op == "$=") and not J.mc_endsWith(x, v)):
			return false
		pass
	for n__1 in J.iter((c.get("not") if c is Dictionary else J.g(c, "not"))):
		if J.t(cmatch(n__1, el)):
			return false
		pass
	return true

static func smatch(parts = null, i = null, el = null):
	if (not (el is Array or el is Dictionary or (el and el == el)) or not J.t(cmatch(J.gi(parts, i), el))):
		return false
	if J.eq(i, ((float(parts.size()) if parts is Array else J.length_(parts)) - 1.0)):
		return true
	if J.eq(J.g(J.gi(parts, i), "comb"), ">"):
		return smatch(parts, J.add(i, 1.0), (el.get("up") if el is Dictionary else J.g(el, "up")))
	var a = (el.get("up") if el is Dictionary else J.g(el, "up"))
	var _first1 = true
	while true:
		if not _first1:
			a = (a.get("up") if a is Dictionary else J.g(a, "up"))
			pass
		_first1 = false
		if not ((a is Array or a is Dictionary or (a and a == a))):
			break
		if J.t(smatch(parts, J.add(i, 1.0), a)):
			return true
		pass
	return false

static func cmix(v = null):
	var n_ = 0.0
	var _first1 = true
	while true:
		if not _first1:
			n_ = J.n(n_) + 1.0
			pass
		_first1 = false
		if not ((J.lt(n_, 6.0) and J.mc_test(_RE27, v))):
			break
		var _f2 = func(_u = null, a = null, p = null, b = null, q = null):
			var _t3 = colr(a)
			var A_ = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else "#00000000")
			var _t4 = colr(b)
			var B = (_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else "#00000000")
			var x = (J.div(J.n(p), 100.0) if (p != null) else ((1.0 - J.div(J.n(q), 100.0)) if (q != null) else 0.5))
			var _f5 = func(c = null):
				var _f6 = func(i = null):
					return J.parse_int(J.mc_slice(c, i, J.add(i, 2.0)), 16.0)
				return J.mc_map([1.0, 3.0, 5.0, 7.0], _f6)
			var h = _f5
			var P_ = J.fcall(h, [A_])
			var Q = J.fcall(h, [B])
			var al = ((J.n((P_[3] if P_ is Array and P_.size() > 3 else J.gi(P_, 3.0))) * J.n(x)) + (J.n((Q[3] if Q is Array and Q.size() > 3 else J.gi(Q, 3.0))) * (1.0 - J.n(x))))
			var _f7 = func(i_1 = null):
				return (J.m_round(J.div((((J.n(J.gi(P_, i_1)) * J.n((P_[3] if P_ is Array and P_.size() > 3 else J.gi(P_, 3.0)))) * J.n(x)) + ((J.n(J.gi(Q, i_1)) * J.n((Q[3] if Q is Array and Q.size() > 3 else J.gi(Q, 3.0)))) * (1.0 - J.n(x)))), J.n(al))) if (al is Array or al is Dictionary or (al and al == al)) else 0.0)
			var mix = _f7
			var _f8 = func(z = null):
				return J.mc_padStart(J.mc_toString(J.m_max_v([0.0, J.m_min_v([255.0, z])]), 16.0), 2.0, "0")
			return ("#" + J.mc_join(J.mc_map([J.fcall(mix, [0.0]), J.fcall(mix, [1.0]), J.fcall(mix, [2.0]), J.m_round(al)], _f8), ""))
		v = J.mc_replace(v, _RE28, _f2)
		pass
	return v

static func bgColr(v = null):
	var L_ = splitTop(v, ",")
	var last = J.mc_trim(J.gi(L_, ((float(L_.size()) if L_ is Array else J.length_(L_)) - 1.0)))
	var _f1 = func(x = null):
		return (not J.mc_test(_RE32, x))
	var _t6 = null
	if (J.mc_test(_RE29, last) or J.mc_test(_RE30, last)):
		var _f7 = func(x_2 = null):
			return (not J.mc_test(_RE32, x_2))
		var _t9 = null
		if (((float(L_.size()) if L_ is Array else J.length_(L_)) > 1.0) and not J.mc_test(_RE31, last)):
			_t9 = null
		else:
			var _f10 = func(x_3 = null):
				return (not J.mc_test(_RE32, x_3))
			var _t11 = J.mc_find(L_, _f10)
			_t9 = colr((_t11 if (_t11 is Array or _t11 is Dictionary or (_t11 and _t11 == _t11)) else ""))
		_t6 = _t9
	else:
		_t6 = colr(last)
	return _t6

static func splitTop(s = null, ch = null):   # written out (R54): split at ch outside () and [], one pass over the text
	var t: String = J.s(s)
	var out = []
	var d := 0
	var start := 0
	var cc: int = ch.unicode_at(0) if ch is String and ch.length() == 1 else -1
	for i in t.length():
		var c := t.unicode_at(i)
		if c == 40 or c == 91: d += 1
		elif c == 41 or c == 93: d -= 1
		if c == cc and d == 0:
			out.append(t.substr(start, i - start))
			start = i + 1
	out.append(t.substr(start))
	return out

static func colr(v_in = null):
	var v = [v_in]
	if not J.t(v[0]):
		return null
	v[0] = J.mc_trim(v[0])
	if J.mc_test(_RE27, v[0]):
		v[0] = cmix(v[0])
		pass
	var m = J.mc_match(v[0], _RE33)
	var rm = J.mc_match(v[0], _RE34)
	var _f1 = func(s = null):
		return (INF if (s == null) else J.mc_indexOf(v[0], s))
	var at = _f1
	if ((rm is Array or rm is Dictionary or (rm and rm == rm)) and (not (m is Array or m is Dictionary or (m and m == m)) or J.lt(J.fcall(at, [(rm[0] if rm is Array and rm.size() > 0 else J.gi(rm, 0.0))]), J.fcall(at, [(m[0] if m is Array and m.size() > 0 else J.gi(m, 0.0))])))):
		var a = (1.0 if ((rm[4] if rm is Array and rm.size() > 4 else J.gi(rm, 4.0)) == null) else (J.div(J.parse_float((rm[4] if rm is Array and rm.size() > 4 else J.gi(rm, 4.0))), 100.0) if J.mc_test(_RE35, (rm[4] if rm is Array and rm.size() > 4 else J.gi(rm, 4.0))) else J.n((rm[4] if rm is Array and rm.size() > 4 else J.gi(rm, 4.0)))))
		var _f2 = func(x = null):
			return J.mc_padStart(J.mc_toString(J.m_max_v([0.0, J.m_min_v([255.0, J.m_round(J.n(x))])]), 16.0), 2.0, "0")
		return (("#" + J.mc_join(J.mc_map([(rm[1] if rm is Array and rm.size() > 1 else J.gi(rm, 1.0)), (rm[2] if rm is Array and rm.size() > 2 else J.gi(rm, 2.0)), (rm[3] if rm is Array and rm.size() > 3 else J.gi(rm, 3.0))], _f2), "")) + J.mc_padStart(J.mc_toString(J.m_round((J.n(a) * 255.0)), 16.0), 2.0, "0"))
	if (m is Array or m is Dictionary or (m and m == m)):
		var h = (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))
		if (J.eq((float(h.size()) if h is Array else J.length_(h)), 3.0) or J.eq((float(h.size()) if h is Array else J.length_(h)), 4.0)):
			var _f3 = func(x_1 = null):
				return J.add(x_1, x_1)
			h = J.mc_join(J.mc_map(J.mc_split(h, ""), _f3), "")
			pass
		if J.eq((float(h.size()) if h is Array else J.length_(h)), 6.0):
			h = (J.s(h) + "ff")
			pass
		return (("#" + J.mc_toLowerCase(h)) if J.eq((float(h.size()) if h is Array else J.length_(h)), 8.0) else null)
	var w = J.mc_match(v[0], _RE36)
	if ((w is Array or w is Dictionary or (w and w == w)) and J.has_key(NAMED, J.mc_toLowerCase((w[0] if w is Array and w.size() > 0 else J.gi(w, 0.0))))):
		return J.gi(NAMED, J.mc_toLowerCase((w[0] if w is Array and w.size() > 0 else J.gi(w, 0.0))))
	return null

static func styleOf(el = null, P_ = null):
	return L_PageReader.style_of(el, P_)

static func styleOf__js(el = null, P_ = null):
	var _f1 = func(k = null):
		var _t2 = ((not (k is String and k == "data-k")) if J.t((not (k is String and k == "class"))) else (not (k is String and k == "class")))
		var _t3 = ((not (k is String and k == "data-h")) if J.t(((not (k is String and k == "title")) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not (k is String and k == "title")) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2))
		return ((not (k is String and k == "aria-label")) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var _f4 = func(k_1 = null):
		return ((J.s(k_1) + "=") + J.s(J.gi((el.get("at") if el is Dictionary else J.g(el, "at")), k_1)))
	var sig = (((((((J.s((P_.get("key") if P_ is Dictionary else J.g(P_, "key"))) + ">") + J.s((el.get("tag") if el is Dictionary else J.g(el, "tag")))) + ".") + J.mc_join((el.get("cls") if el is Dictionary else J.g(el, "cls")), ".")) + "[") + J.mc_join(J.mc_map(J.mc_filter(J.call_static("Object", "keys", [(el.get("at") if el is Dictionary else J.g(el, "at"))]), _f1), _f4), ",")) + "]")
	if J.mc_has(STY_MEMO, sig):
		return J.mc_get(STY_MEMO, sig)
	var hits = []
	var ak = ancKeys(el)
	var _f5 = func(k_2 = null):
		var L_ = J.mc_get((CSSX.get("idx") if CSSX is Dictionary else J.g(CSSX, "idx")), k_2)
		if (L_ is Array or L_ is Dictionary or (L_ and L_ == L_)):
			for r in J.iter(L_):
				var ok = true
				for x in J.iter((r.get("need") if r is Dictionary else J.g(r, "need"))):
					if not J.t(J.gi(ak, x)):
						ok = false
						break
						pass
					pass
				if ((ok is Array or ok is Dictionary or (ok and ok == ok)) and J.t(smatch((r.get("parts") if r is Dictionary else J.g(r, "parts")), 0.0, el))):
					J.mc_push(hits, r)
					pass
				pass
			pass
	var look = _f5
	for c in J.iter((el.get("cls") if el is Dictionary else J.g(el, "cls"))):
		J.fcall(look, [("." + J.s(c))])
		pass
	J.fcall(look, [(el.get("tag") if el is Dictionary else J.g(el, "tag"))])
	J.fcall(look, ["*"])
	var seen = J.new_obj("Set", [])
	var _f6 = func(r_1 = null):
		var _t7 = (not J.mc_has(seen, r_1))
		return (J.mc_add(seen, r_1) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)
	var _f8 = func(a = null, b = null):
		return ((J.n((a.get("spec") if a is Dictionary else J.g(a, "spec"))) - J.n((b.get("spec") if b is Dictionary else J.g(b, "spec")))) if J.t((J.n((a.get("spec") if a is Dictionary else J.g(a, "spec"))) - J.n((b.get("spec") if b is Dictionary else J.g(b, "spec"))))) else (J.n((a.get("order") if a is Dictionary else J.g(a, "order"))) - J.n((b.get("order") if b is Dictionary else J.g(b, "order")))))
	var H = J.mc_sort(J.mc_filter(hits, _f6), _f8)
	var d = {}
	for r_2 in J.iter(H):
		for _it9 in J.iter((r_2.get("decl") if r_2 is Dictionary else J.g(r_2, "decl"))):
			var p = (_it9[0] if _it9 is Array and _it9.size() > 0 else J.gi(_it9, 0.0))
			var v = (_it9[1] if _it9 is Array and _it9.size() > 1 else J.gi(_it9, 1.0))
			var imp = (_it9[2] if _it9 is Array and _it9.size() > 2 else J.gi(_it9, 2.0))
			if ((imp is Array or imp is Dictionary or (imp and imp == imp)) or not J.t(J.gi(d, ("!" + J.s(p))))):
				J.si(d, p, v)
				if (imp is Array or imp is Dictionary or (imp and imp == imp)):
					J.si(d, ("!" + J.s(p)), 1.0)
					pass
				pass
			pass
		pass
	if J.t(J.g((el.get("at") if el is Dictionary else J.g(el, "at")), "style")):
		for x_1 in J.iter(splitDecl(J.g((el.get("at") if el is Dictionary else J.g(el, "at")), "style"))):
			var i = J.mc_indexOf(x_1, ":")
			if J.gt(i, 0.0):
				var p_1 = J.mc_toLowerCase(J.mc_trim(J.mc_slice(x_1, 0.0, i)))
				if not J.t(J.gi(d, ("!" + J.s(p_1)))):
					J.si(d, p_1, J.mc_trim(J.mc_slice(x_1, J.add(i, 1.0))))
					pass
				pass
			pass
		pass
	var vars = J.call_static("Object", "assign", [J.call_static("Object", "create", [(P_.get("vars") if P_ is Dictionary else J.g(P_, "vars"))]), {}])
	for p_2 in J.keys(d):
		if J.mc_startsWith(p_2, "--"):
			J.si(vars, p_2, J.gi(d, p_2))
			pass
		pass
	var _f10 = func(v_1 = null):
		var n_ = 0.0
		var _first11 = true
		while true:
			if not _first11:
				n_ = J.n(n_) + 1.0
				pass
			_first11 = false
			if not (((J.lt(n_, 8.0) and (v_1 is Array or v_1 is Dictionary or (v_1 and v_1 == v_1))) and J.mc_includes(v_1, "var("))):
				break
			var _f12 = func(_u = null, k_3 = null, fb = null):
				return (J.gi(vars, k_3) if (J.gi(vars, k_3) != null) else (J.gi((CSSX.get("vars") if CSSX is Dictionary else J.g(CSSX, "vars")), k_3) if (J.gi((CSSX.get("vars") if CSSX is Dictionary else J.g(CSSX, "vars")), k_3) != null) else J.mc_trim((fb if (fb is Array or fb is Dictionary or (fb and fb == fb)) else ""))))
			v_1 = J.mc_replace(v_1, J.re("var\\(\\s*(--[\\w-]+)\\s*(?:,([^()]*(?:\\([^()]*\\))?[^()]*))?\\)", "g"), _f12)
			pass
		return v_1
	var res = _f10
	var _f13 = func(p_3 = null):
		return (J.fcall(res, [J.gi(d, p_3)]) if (J.gi(d, p_3) != null) else null)
	var g = _f13
	var s = {"key": sig, "vars": vars}
	for k_4 in J.iter(INHERIT):
		J.si(s, k_4, J.gi(P_, k_4))
		pass
	var font = J.fcall(g, ["font"])
	var fz = J.fcall(g, ["font-size"])
	var fw = J.fcall(g, ["font-weight"])
	var ff = J.fcall(g, ["font-family"])
	var fs = J.fcall(g, ["font-style"])
	if (font is Array or font is Dictionary or (font and font == font)):
		var m = J.mc_match(font, _RE37)
		if (m is Array or m is Dictionary or (m and m == m)):
			fz = (fz if (fz is Array or fz is Dictionary or (fz and fz == fz)) else J.add((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)), (m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0))))
			ff = (ff if (ff is Array or ff is Dictionary or (ff and ff == ff)) else (m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0)))
			pass
		var w = J.mc_match(font, _RE38)
		if (w is Array or w is Dictionary or (w and w == w)):
			fw = (fw if (fw is Array or fw is Dictionary or (fw and fw == fw)) else (w[1] if w is Array and w.size() > 1 else J.gi(w, 1.0)))
			pass
		if J.mc_test(_RE39, font):
			fs = (fs if (fs is Array or fs is Dictionary or (fs and fs == fs)) else "italic")
			pass
		pass
	if (fz is Array or fz is Dictionary or (fz and fz == fz)):
		var m_1 = J.mc_match(fz, _RE40)
		if (m_1 is Array or m_1 is Dictionary or (m_1 and m_1 == m_1)):
			if s is Dictionary: s["fz"] = (J.n((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0))) if J.eq((m_1[2] if m_1 is Array and m_1.size() > 2 else J.gi(m_1, 2.0)), "px") else ((15.0 * J.n((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)))) if J.eq((m_1[2] if m_1 is Array and m_1.size() > 2 else J.gi(m_1, 2.0)), "rem") else ((J.n((P_.get("fz") if P_ is Dictionary else J.g(P_, "fz"))) * J.n((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)))) if J.eq((m_1[2] if m_1 is Array and m_1.size() > 2 else J.gi(m_1, 2.0)), "em") else J.div((J.n((P_.get("fz") if P_ is Dictionary else J.g(P_, "fz"))) * J.n((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)))), 100.0))))
			else: J.sk(s, "fz", (J.n((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0))) if J.eq((m_1[2] if m_1 is Array and m_1.size() > 2 else J.gi(m_1, 2.0)), "px") else ((15.0 * J.n((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)))) if J.eq((m_1[2] if m_1 is Array and m_1.size() > 2 else J.gi(m_1, 2.0)), "rem") else ((J.n((P_.get("fz") if P_ is Dictionary else J.g(P_, "fz"))) * J.n((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)))) if J.eq((m_1[2] if m_1 is Array and m_1.size() > 2 else J.gi(m_1, 2.0)), "em") else J.div((J.n((P_.get("fz") if P_ is Dictionary else J.g(P_, "fz"))) * J.n((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0)))), 100.0)))))
			pass
		else:
			if J.mc_test(_RE41, fz):
				if s is Dictionary: s["fz"] = (J.n((P_.get("fz") if P_ is Dictionary else J.g(P_, "fz"))) * 0.85)
				else: J.sk(s, "fz", (J.n((P_.get("fz") if P_ is Dictionary else J.g(P_, "fz"))) * 0.85))
				pass
			else:
				if J.mc_test(_RE42, fz):
					if s is Dictionary: s["fz"] = (J.n((P_.get("fz") if P_ is Dictionary else J.g(P_, "fz"))) * 1.2)
					else: J.sk(s, "fz", (J.n((P_.get("fz") if P_ is Dictionary else J.g(P_, "fz"))) * 1.2))
					pass
		pass
	if (fw is Array or fw is Dictionary or (fw and fw == fw)):
		if s is Dictionary: s["fw"] = (700.0 if (fw is String and fw == "bold") else (400.0 if (fw is String and fw == "normal") else (J.n(fw) if J.t(J.n(fw)) else (s.get("fw") if s is Dictionary else J.g(s, "fw")))))
		else: J.sk(s, "fw", (700.0 if (fw is String and fw == "bold") else (400.0 if (fw is String and fw == "normal") else (J.n(fw) if J.t(J.n(fw)) else (s.get("fw") if s is Dictionary else J.g(s, "fw"))))))
		pass
	if (fs is Array or fs is Dictionary or (fs and fs == fs)):
		if s is Dictionary: s["fi"] = (fs is String and fs == "italic")
		else: J.sk(s, "fi", (fs is String and fs == "italic"))
		pass
	if (ff is Array or ff is Dictionary or (ff and ff == ff)):
		if s is Dictionary: s["fd"] = ("d" if J.mc_test(_RE43, ff) else ("h" if J.mc_test(_RE44, ff) else ""))
		else: J.sk(s, "fd", ("d" if J.mc_test(_RE43, ff) else ("h" if J.mc_test(_RE44, ff) else "")))
		pass
	if (J.mc_test(_RE45, (el.get("tag") if el is Dictionary else J.g(el, "tag"))) and not (fw is Array or fw is Dictionary or (fw and fw == fw))):
		if s is Dictionary: s["fw"] = J.m_max_v([(s.get("fw") if s is Dictionary else J.g(s, "fw")), 600.0])
		else: J.sk(s, "fw", J.m_max_v([(s.get("fw") if s is Dictionary else J.g(s, "fw")), 600.0]))
		pass
	if (J.eq((el.get("tag") if el is Dictionary else J.g(el, "tag")), "b") or J.eq((el.get("tag") if el is Dictionary else J.g(el, "tag")), "strong")):
		if s is Dictionary: s["fw"] = J.m_max_v([(s.get("fw") if s is Dictionary else J.g(s, "fw")), 700.0])
		else: J.sk(s, "fw", J.m_max_v([(s.get("fw") if s is Dictionary else J.g(s, "fw")), 700.0]))
		pass
	if (J.eq((el.get("tag") if el is Dictionary else J.g(el, "tag")), "em") or (J.eq((el.get("tag") if el is Dictionary else J.g(el, "tag")), "i") and not (fs is Array or fs is Dictionary or (fs and fs == fs)))):
		if s is Dictionary: s["fi"] = true
		else: J.sk(s, "fi", true)
		pass
	var tt = J.fcall(g, ["text-transform"])
	var fv = J.fcall(g, ["font-variant"])
	if (tt is Array or tt is Dictionary or (tt and tt == tt)):
		if s is Dictionary: s["caps"] = ("u" if (tt is String and tt == "uppercase") else ("" if (tt is String and tt == "none") else (s.get("caps") if s is Dictionary else J.g(s, "caps"))))
		else: J.sk(s, "caps", ("u" if (tt is String and tt == "uppercase") else ("" if (tt is String and tt == "none") else (s.get("caps") if s is Dictionary else J.g(s, "caps")))))
		pass
	if ((fv is Array or fv is Dictionary or (fv and fv == fv)) and J.mc_test(_RE46, fv)):
		if s is Dictionary: s["caps"] = "s"
		else: J.sk(s, "caps", "s")
		pass
	var c_1 = J.fcall(g, ["color"])
	if (c_1 is Array or c_1 is Dictionary or (c_1 and c_1 == c_1)):
		var x_2 = ((P_.get("color") if P_ is Dictionary else J.g(P_, "color")) if J.mc_test(_RE47, J.mc_trim(c_1)) else colr(J.mc_replace(c_1, J.re("currentcolor", "gi"), (P_.get("color") if P_ is Dictionary else J.g(P_, "color")))))
		if (x_2 is Array or x_2 is Dictionary or (x_2 and x_2 == x_2)):
			if s is Dictionary: s["color"] = x_2
			else: J.sk(s, "color", x_2)
			pass
		pass
	var op = J.fcall(g, ["opacity"])
	if (((op != null) and not J.is_nan_(J.n(op))) and (J.n(op) < 1.0)):
		if s is Dictionary: s["op"] = J.n(op)
		else: J.sk(s, "op", J.n(op))
		pass
	var ta = J.fcall(g, ["text-align"])
	if (ta is Array or ta is Dictionary or (ta and ta == ta)):
		if s is Dictionary: s["ta"] = ("c" if (ta is String and ta == "center") else ("r" if ((ta is String and ta == "right") or (ta is String and ta == "end")) else ""))
		else: J.sk(s, "ta", ("c" if (ta is String and ta == "center") else ("r" if ((ta is String and ta == "right") or (ta is String and ta == "end")) else "")))
		pass
	var _t14 = J.fcall(g, ["display"])
	if s is Dictionary: s["d"] = (_t14 if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else "")
	else: J.sk(s, "d", (_t14 if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else ""))
	if J.eq(J.fcall(g, ["visibility"]), "hidden"):
		if s is Dictionary: s["d"] = "none"
		else: J.sk(s, "d", "none")
		pass
	var _f15 = func(v_2 = null):
		return (J.mc_replace(v_2, J.re("currentcolor", "gi"), ((s.get("color") if s is Dictionary else J.g(s, "color")) if J.t((s.get("color") if s is Dictionary else J.g(s, "color"))) else "#e8dec6ff")) if (v_2 is Array or v_2 is Dictionary or (v_2 and v_2 == v_2)) else v_2)
	var cc0 = _f15
	var _t16 = J.fcall(g, ["background-color"])
	var bg = J.fcall(cc0, [(_t16 if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else J.fcall(g, ["background"]))])
	if ((bg is Array or bg is Dictionary or (bg and bg == bg)) and not J.mc_test(_RE48, bg)):
		if s is Dictionary: s["bg"] = bgColr(bg)
		else: J.sk(s, "bg", bgColr(bg))
		pass
	var bw = [0.0, 0.0, 0.0, 0.0]
	var bc = [null]
	bc[0] = null
	var BS = ["top", "right", "bottom", "left"]
	var bd = J.fcall(cc0, [J.fcall(g, ["border"])])
	if ((bd is Array or bd is Dictionary or (bd and bd == bd)) and not J.mc_test(_RE49, bd)):
		var _t17 = J.mc_match(bd, _RE50)
		var _t18 = J.gi((_t17 if (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)) else []), 1.0)
		var w_1 = J.n((_t18 if (_t18 is Array or _t18 is Dictionary or (_t18 and _t18 == _t18)) else 1.0))
		var _t19 = colr(bd)
		var cc = (_t19 if (_t19 is Array or _t19 is Dictionary or (_t19 and _t19 == _t19)) else ((s.get("color") if s is Dictionary else J.g(s, "color")) if J.mc_test(_RE51, bd) else null))
		if (cc is Array or cc is Dictionary or (cc and cc == cc)):
			bc[0] = cc
			var _t20 = J.m_round(w_1)
			J.mc_fill(bw, (_t20 if (_t20 is Array or _t20 is Dictionary or (_t20 and _t20 == _t20)) else 1.0))
			pass
		pass
	var _f21 = func(sd = null, i_1 = null):
		var v_3 = J.fcall(cc0, [J.fcall(g, [("border-" + J.s(sd))])])
		if (v_3 != null):
			if J.mc_test(_RE49, v_3):
				J.si(bw, i_1, 0.0)
				return null
			var _t22 = J.mc_match(v_3, _RE50)
			var _t23 = J.gi((_t22 if (_t22 is Array or _t22 is Dictionary or (_t22 and _t22 == _t22)) else []), 1.0)
			var w_2 = J.n((_t23 if (_t23 is Array or _t23 is Dictionary or (_t23 and _t23 == _t23)) else 1.0))
			var cc_1 = colr(v_3)
			if (cc_1 is Array or cc_1 is Dictionary or (cc_1 and cc_1 == cc_1)):
				var _t24 = J.m_round(w_2)
				J.si(bw, i_1, (_t24 if (_t24 is Array or _t24 is Dictionary or (_t24 and _t24 == _t24)) else 1.0))
				if (not J.t(bc[0]) or (i_1 is float and i_1 == 3.0)):
					bc[0] = (bc[0] if J.t(bc[0]) else cc_1)
					pass
				if s is Dictionary: s["bdc"] = ((s.get("bdc") if s is Dictionary else J.g(s, "bdc")) if J.t((s.get("bdc") if s is Dictionary else J.g(s, "bdc"))) else {})
				else: J.sk(s, "bdc", ((s.get("bdc") if s is Dictionary else J.g(s, "bdc")) if J.t((s.get("bdc") if s is Dictionary else J.g(s, "bdc"))) else {}))
				J.si((s.get("bdc") if s is Dictionary else J.g(s, "bdc")), i_1, cc_1)
				pass
			pass
	J.mc_forEach(BS, _f21)
	var bcc = J.fcall(cc0, [J.fcall(g, ["border-color"])])
	if ((bcc is Array or bcc is Dictionary or (bcc and bcc == bcc)) and J.t(colr(bcc))):
		bc[0] = colr(bcc)
		pass
	var _f25 = func(x_3 = null):
		return x_3
	if (J.t(bc[0]) and J.mc_some(bw, _f25)):
		if s is Dictionary: s["bd"] = bc[0]
		else: J.sk(s, "bd", bc[0])
		if s is Dictionary: s["bw"] = bw
		else: J.sk(s, "bw", bw)
		pass
	var rad = J.fcall(g, ["border-radius"])
	if (rad is Array or rad is Dictionary or (rad and rad == rad)):
		var m_2 = J.mc_match(rad, _RE50)
		if (m_2 is Array or m_2 is Dictionary or (m_2 and m_2 == m_2)):
			if s is Dictionary: s["rad"] = J.n((m_2[1] if m_2 is Array and m_2.size() > 1 else J.gi(m_2, 1.0)))
			else: J.sk(s, "rad", J.n((m_2[1] if m_2 is Array and m_2.size() > 1 else J.gi(m_2, 1.0))))
			pass
		else:
			if J.mc_test(_RE52, rad):
				if s is Dictionary: s["rad"] = 99.0
				else: J.sk(s, "rad", 99.0)
				pass
		pass
	var pad = J.fcall(g, ["padding"])
	if (pad is Array or pad is Dictionary or (pad and pad == pad)):
		var _f26 = func(x_4 = null):
			var m_3 = J.mc_match(x_4, _RE53)
			return (((J.n((m_3[1] if m_3 is Array and m_3.size() > 1 else J.gi(m_3, 1.0))) * J.n((s.get("fz") if s is Dictionary else J.g(s, "fz")))) if J.eq((m_3[2] if m_3 is Array and m_3.size() > 2 else J.gi(m_3, 2.0)), "em") else J.n((m_3[1] if m_3 is Array and m_3.size() > 1 else J.gi(m_3, 1.0)))) if (m_3 is Array or m_3 is Dictionary or (m_3 and m_3 == m_3)) else 0.0)
		var L__1 = J.mc_map(J.mc_split(pad, _RE2), _f26)
		if s is Dictionary: s["pad"] = J.mc_map([((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)) if J.t((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0))) else 0.0), ((L__1[1] if L__1 is Array and L__1.size() > 1 else J.gi(L__1, 1.0)) if ((L__1[1] if L__1 is Array and L__1.size() > 1 else J.gi(L__1, 1.0)) != null) else ((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)) if J.t((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0))) else 0.0)), ((L__1[2] if L__1 is Array and L__1.size() > 2 else J.gi(L__1, 2.0)) if ((L__1[2] if L__1 is Array and L__1.size() > 2 else J.gi(L__1, 2.0)) != null) else ((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)) if J.t((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0))) else 0.0)), ((L__1[3] if L__1 is Array and L__1.size() > 3 else J.gi(L__1, 3.0)) if ((L__1[3] if L__1 is Array and L__1.size() > 3 else J.gi(L__1, 3.0)) != null) else ((L__1[1] if L__1 is Array and L__1.size() > 1 else J.gi(L__1, 1.0)) if ((L__1[1] if L__1 is Array and L__1.size() > 1 else J.gi(L__1, 1.0)) != null) else ((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)) if J.t((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0))) else 0.0)))], J.g(J.builtin("Math"), "round"))
		else: J.sk(s, "pad", J.mc_map([((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)) if J.t((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0))) else 0.0), ((L__1[1] if L__1 is Array and L__1.size() > 1 else J.gi(L__1, 1.0)) if ((L__1[1] if L__1 is Array and L__1.size() > 1 else J.gi(L__1, 1.0)) != null) else ((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)) if J.t((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0))) else 0.0)), ((L__1[2] if L__1 is Array and L__1.size() > 2 else J.gi(L__1, 2.0)) if ((L__1[2] if L__1 is Array and L__1.size() > 2 else J.gi(L__1, 2.0)) != null) else ((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)) if J.t((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0))) else 0.0)), ((L__1[3] if L__1 is Array and L__1.size() > 3 else J.gi(L__1, 3.0)) if ((L__1[3] if L__1 is Array and L__1.size() > 3 else J.gi(L__1, 3.0)) != null) else ((L__1[1] if L__1 is Array and L__1.size() > 1 else J.gi(L__1, 1.0)) if ((L__1[1] if L__1 is Array and L__1.size() > 1 else J.gi(L__1, 1.0)) != null) else ((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)) if J.t((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0))) else 0.0)))], J.g(J.builtin("Math"), "round")))
		pass
	var _f27 = func(v_4 = null):
		var m_4 = J.mc_match((v_4 if (v_4 is Array or v_4 is Dictionary or (v_4 and v_4 == v_4)) else ""), _RE53)
		return (((J.n((m_4[1] if m_4 is Array and m_4.size() > 1 else J.gi(m_4, 1.0))) * J.n((s.get("fz") if s is Dictionary else J.g(s, "fz")))) if J.eq((m_4[2] if m_4 is Array and m_4.size() > 2 else J.gi(m_4, 2.0)), "em") else J.n((m_4[1] if m_4 is Array and m_4.size() > 1 else J.gi(m_4, 1.0)))) if (m_4 is Array or m_4 is Dictionary or (m_4 and m_4 == m_4)) else 0.0)
	var px = _f27
	var _t28 = J.fcall(px, [J.fcall(g, ["width"])])
	if s is Dictionary: s["w"] = (_t28 if (_t28 is Array or _t28 is Dictionary or (_t28 and _t28 == _t28)) else J.fcall(px, [J.fcall(g, ["min-width"])]))
	else: J.sk(s, "w", (_t28 if (_t28 is Array or _t28 is Dictionary or (_t28 and _t28 == _t28)) else J.fcall(px, [J.fcall(g, ["min-width"])])))
	if s is Dictionary: s["h"] = J.fcall(px, [J.fcall(g, ["height"])])
	else: J.sk(s, "h", J.fcall(px, [J.fcall(g, ["height"])]))
	if s is Dictionary: s["mw"] = J.fcall(px, [J.fcall(g, ["max-width"])])
	else: J.sk(s, "mw", J.fcall(px, [J.fcall(g, ["max-width"])]))
	var _t29 = J.fcall(g, ["gap"])
	var gap = (_t29 if (_t29 is Array or _t29 is Dictionary or (_t29 and _t29 == _t29)) else J.fcall(g, ["column-gap"]))
	if (gap is Array or gap is Dictionary or (gap and gap == gap)):
		var _t30 = J.fcall(px, [J.mc_pop(J.mc_split(gap, _RE2))])
		if s is Dictionary: s["gap"] = (_t30 if (_t30 is Array or _t30 is Dictionary or (_t30 and _t30 == _t30)) else J.fcall(px, [J.gi(J.mc_split(gap, _RE2), 0.0)]))
		else: J.sk(s, "gap", (_t30 if (_t30 is Array or _t30 is Dictionary or (_t30 and _t30 == _t30)) else J.fcall(px, [J.gi(J.mc_split(gap, _RE2), 0.0)])))
		pass
	if J.mc_test(_RE54, (s.get("d") if s is Dictionary else J.g(s, "d"))):
		var _t31 = J.fcall(g, ["flex-direction"])
		if s is Dictionary: s["dir"] = ("v" if J.mc_test(_RE55, (_t31 if (_t31 is Array or _t31 is Dictionary or (_t31 and _t31 == _t31)) else "")) else "h")
		else: J.sk(s, "dir", ("v" if J.mc_test(_RE55, (_t31 if (_t31 is Array or _t31 is Dictionary or (_t31 and _t31 == _t31)) else "")) else "h"))
		var _t32 = J.fcall(g, ["flex-wrap"])
		if s is Dictionary: s["wrap"] = J.mc_test(_RE56, (_t32 if (_t32 is Array or _t32 is Dictionary or (_t32 and _t32 == _t32)) else ""))
		else: J.sk(s, "wrap", J.mc_test(_RE56, (_t32 if (_t32 is Array or _t32 is Dictionary or (_t32 and _t32 == _t32)) else "")))
		var _t33 = J.fcall(g, ["justify-content"])
		if s is Dictionary: s["jc"] = (_t33 if (_t33 is Array or _t33 is Dictionary or (_t33 and _t33 == _t33)) else "")
		else: J.sk(s, "jc", (_t33 if (_t33 is Array or _t33 is Dictionary or (_t33 and _t33 == _t33)) else ""))
		pass
	if J.mc_test(_RE57, (s.get("d") if s is Dictionary else J.g(s, "d"))):
		var _t34 = J.fcall(g, ["grid-template-columns"])
		if s is Dictionary: s["cols"] = (_t34 if (_t34 is Array or _t34 is Dictionary or (_t34 and _t34 == _t34)) else "")
		else: J.sk(s, "cols", (_t34 if (_t34 is Array or _t34 is Dictionary or (_t34 and _t34 == _t34)) else ""))
		pass
	var _t35 = J.fcall(g, ["flex"])
	var fl = (_t35 if (_t35 is Array or _t35 is Dictionary or (_t35 and _t35 == _t35)) else J.fcall(g, ["flex-grow"]))
	if ((fl is Array or fl is Dictionary or (fl and fl == fl)) and J.mc_test(_RE58, fl)):
		if s is Dictionary: s["grow"] = 1.0
		else: J.sk(s, "grow", 1.0)
		pass
	var _t36 = J.fcall(g, ["margin-left"])
	if J.mc_test(_RE59, (_t36 if (_t36 is Array or _t36 is Dictionary or (_t36 and _t36 == _t36)) else "")):
		if s is Dictionary: s["ml"] = 1.0
		else: J.sk(s, "ml", 1.0)
		pass
	var gc = J.fcall(g, ["grid-column"])
	if ((gc is Array or gc is Dictionary or (gc and gc == gc)) and J.mc_test(_RE60, gc)):
		if s is Dictionary: s["span"] = 1.0
		else: J.sk(s, "span", 1.0)
		pass
	var _t37 = J.fcall(g, ["text-decoration"])
	if J.mc_test(_RE61, (_t37 if (_t37 is Array or _t37 is Dictionary or (_t37 and _t37 == _t37)) else "")):
		if s is Dictionary: s["ul"] = 1.0
		else: J.sk(s, "ul", 1.0)
		pass
	J.mc_set(STY_MEMO, sig, s)
	if J.gt((STY_MEMO.get("size") if STY_MEMO is Dictionary else J.g(STY_MEMO, "size")), 6000.0):
		J.mc_clear(STY_MEMO)
		pass
	return s

static func splitDecl(s = null):
	var out = []
	var d = 0.0
	var cur = ""
	for c in J.iter(s):
		if (c is String and c == "("):
			d = J.n(d) + 1.0
			pass
		else:
			if (c is String and c == ")"):
				d = J.n(d) + -1.0
				pass
		if ((c is String and c == ";") and not (d is Array or d is Dictionary or (d and d == d))):
			J.mc_push(out, cur)
			cur = ""
			pass
		else:
			cur = J.add(cur, c)
			pass
		pass
	J.mc_push(out, cur)
	return out

static func sgIcon(k = null, col = null):
	var key = J.add(k, col)
	if J.mc_has(SG_MEMO, key):
		return J.mc_get(SG_MEMO, key)
	var P_ = (J.gi(L_UiIcons.SG_PATH, k) if J.t((not J.eq(J.typeof_(L_UiIcons.SG_PATH), "undefined"))) else (not J.eq(J.typeof_(L_UiIcons.SG_PATH), "undefined")))
	var id = ""
	if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		var C = J.mc_slice(col, 0.0, 7.0)
		var body = J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace(P_, J.re("\\sclass=\"k\"", "g"), " fill=\"none\" stroke=\"#0a0806\" stroke-opacity=\".62\" stroke-width=\".7\" stroke-linecap=\"round\""), J.re("\\sclass=\"d\"", "g"), " fill=\"#0a0806\" fill-opacity=\".75\""), J.re("\\sclass=\"o\"", "g"), ((" fill=\"none\" stroke=\"" + J.s(C)) + "\" stroke-width=\"1.25\" stroke-linecap=\"round\" stroke-linejoin=\"round\"")), J.re("currentColor", "g"), C)
		var svg = (((("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 10 10\" width=\"40\" height=\"40\" fill=\"" + J.s(C)) + "\">") + J.s(body)) + "</svg>")
		if not J.mc_has(PIC_ID, svg):
			J.mc_set(PIC_ID, svg, ("i" + J.s((float(PIC_SVG.size()) if PIC_SVG is Array else J.length_(PIC_SVG)))))
			J.mc_push(PIC_SVG, svg)
			pass
		id = J.mc_get(PIC_ID, svg)
		pass
	J.mc_set(SG_MEMO, key, id)
	return id

static func attrs(at = null):
	var o = {}
	var _f1 = func(_u = null, k = null, v = null, w = null):
		var _o2 = o
		var _k3 = J.mc_toLowerCase(k)
		var _t4 = (v if (v != null) else (w if (w != null) else ""))
		J.si(_o2, _k3, _t4)
		return ""
	J.mc_replace(at, J.re("([\\w:-]+)(?:\\s*=\\s*\"([^\"]*)\"|\\s*=\\s*'([^']*)')?", "g"), _f1)
	return o

static func decode(s = null):
	var _f1 = func(_u = null, n_ = null):
		return J.call_static("String", "fromCharCode", [J.n(n_)])
	var _f2 = func(e = null):
		return (J.gi(ENT, e) if J.t(J.gi(ENT, e)) else " ")
	return J.mc_replace(J.mc_replace(s, J.re("&#(\\d+);", "g"), _f1), J.re("&[a-z]+;|&#39;", "g"), _f2)

static func appSty():
	var _t2 = APP_STY
	if not (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)):
		var _t3 = styleOf(APP_EL, styleOf(BODY_EL, ROOT_STY))
		APP_STY = _t3
		_t2 = _t3
	return _t2

static var _lede_rx: RegEx = null
## R103: a page's long explanation paragraph (<p class="lede"> of 100 letters or more, with no button in it) becomes a
## closed "How it works" fold, so the page starts with what you can do rather than a paragraph about it.
static func _fold_ledes(html: String) -> String:
	if not html.contains("class=\"lede\""):
		return html
	if _lede_rx == null:
		_lede_rx = RegEx.create_from_string("<p class=\"lede\">((?:(?!</p>|<button|<p)[\\s\\S]){100,}?)</p>")
	return _lede_rx.sub(html, "<details class=\"more brief q-note\"><summary><span class=\"more-l\">How it works</span><span class=\"more-h\">Hide</span></summary><div class=\"more-b\">$1</div></details>", true)


static func view(html = null):
	var key = ((J.s((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang"))) + "|") + J.s((html if (html is Array or html is Dictionary or (html and html == html)) else "")))
	var hit_ = J.mc_get(VIEW_MEMO, key)
	if (hit_ is Array or hit_ is Dictionary or (hit_ and hit_ == hit_)):
		return hit_
	if L_Screens.native and html is String:   # R103: a long lede folds away under "How it works" (native client only)
		html = _fold_ledes(html)
	var out = L_PageReader.view_blocks(html)   # R65: block by block, unchanged blocks kept
	J.mc_set(VIEW_MEMO, key, out)
	if J.gt((VIEW_MEMO.get("size") if VIEW_MEMO is Dictionary else J.g(VIEW_MEMO, "size")), 8.0):
		for k in J.iter(J.mc_keys(VIEW_MEMO)):
			J.mc_delete(VIEW_MEMO, k)
			break
			pass
		pass
	return out

static func view0(html = null):
	return L_PageReader.view0(html)

static func view0__js(html = null):
	html = markIcons(J.s((html if (html is Array or html is Dictionary or (html and html == html)) else "")))
	var root = {"t": "box", "L": "v", "kids": []}
	var top = {"el": APP_EL, "st": appSty(), "box": root, "runs": [], "skip": 0.0}
	var stack = [top]
	var ctl = null
	var _f1 = func():
		var i = ((float(stack.size()) if stack is Array else J.length_(stack)) - 1.0)
		var _first2 = true
		while true:
			if not _first2:
				i = J.n(i) + -1.0
				pass
			_first2 = false
			if not (J.ge(i, 0.0)):
				break
			if J.t(J.g(J.gi(stack, i), "box")):
				return J.gi(stack, i)
			pass
		return top
	var cur = _f1
	var _f3 = func(st = null, s = null):
		var r = {"s": s}
		if r is Dictionary: r["c"] = (st.get("color") if st is Dictionary else J.g(st, "color"))
		else: J.sk(r, "c", (st.get("color") if st is Dictionary else J.g(st, "color")))
		if r is Dictionary: r["z"] = J.div(J.m_round((J.n((st.get("fz") if st is Dictionary else J.g(st, "fz"))) * 10.0)), 10.0)
		else: J.sk(r, "z", J.div(J.m_round((J.n((st.get("fz") if st is Dictionary else J.g(st, "fz"))) * 10.0)), 10.0))
		if J.ge((st.get("fw") if st is Dictionary else J.g(st, "fw")), 600.0):
			if r is Dictionary: r["b"] = 1.0
			else: J.sk(r, "b", 1.0)
			pass
		if J.t((st.get("fi") if st is Dictionary else J.g(st, "fi"))):
			if r is Dictionary: r["i"] = 1.0
			else: J.sk(r, "i", 1.0)
			pass
		if J.t((st.get("fd") if st is Dictionary else J.g(st, "fd"))):
			if r is Dictionary: r["f"] = (st.get("fd") if st is Dictionary else J.g(st, "fd"))
			else: J.sk(r, "f", (st.get("fd") if st is Dictionary else J.g(st, "fd")))
			pass
		if J.t((st.get("caps") if st is Dictionary else J.g(st, "caps"))):
			if r is Dictionary: r["u"] = (st.get("caps") if st is Dictionary else J.g(st, "caps"))
			else: J.sk(r, "u", (st.get("caps") if st is Dictionary else J.g(st, "caps")))
			pass
		if J.t((st.get("op") if st is Dictionary else J.g(st, "op"))):
			if r is Dictionary: r["o"] = (st.get("op") if st is Dictionary else J.g(st, "op"))
			else: J.sk(r, "o", (st.get("op") if st is Dictionary else J.g(st, "op")))
			pass
		if J.t((st.get("ul") if st is Dictionary else J.g(st, "ul"))):
			if r is Dictionary: r["l"] = 1.0
			else: J.sk(r, "l", 1.0)
			pass
		return r
	var runOf = _f3
	var _f4 = func(a = null, b = null):
		var _t5 = ((not J.t((b.get("ic") if b is Dictionary else J.g(b, "ic")))) if J.t(((not J.t((a.get("ic") if a is Dictionary else J.g(a, "ic")))) if (a is Array or a is Dictionary or (a and a == a)) else a)) else ((not J.t((a.get("ic") if a is Dictionary else J.g(a, "ic")))) if (a is Array or a is Dictionary or (a and a == a)) else a))
		var _t6 = ((not J.t((b.get("bg") if b is Dictionary else J.g(b, "bg")))) if J.t(((not J.t((a.get("bg") if a is Dictionary else J.g(a, "bg")))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)) else ((not J.t((a.get("bg") if a is Dictionary else J.g(a, "bg")))) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5))
		var _t7 = (J.eq((a.get("z") if a is Dictionary else J.g(a, "z")), (b.get("z") if b is Dictionary else J.g(b, "z"))) if J.t((J.eq((a.get("c") if a is Dictionary else J.g(a, "c")), (b.get("c") if b is Dictionary else J.g(b, "c"))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6)) else (J.eq((a.get("c") if a is Dictionary else J.g(a, "c")), (b.get("c") if b is Dictionary else J.g(b, "c"))) if (_t6 is Array or _t6 is Dictionary or (_t6 and _t6 == _t6)) else _t6))
		var _t8 = (J.eq((a.get("i") if a is Dictionary else J.g(a, "i")), (b.get("i") if b is Dictionary else J.g(b, "i"))) if J.t((J.eq((a.get("b") if a is Dictionary else J.g(a, "b")), (b.get("b") if b is Dictionary else J.g(b, "b"))) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7)) else (J.eq((a.get("b") if a is Dictionary else J.g(a, "b")), (b.get("b") if b is Dictionary else J.g(b, "b"))) if (_t7 is Array or _t7 is Dictionary or (_t7 and _t7 == _t7)) else _t7))
		var _t9 = (J.eq((a.get("u") if a is Dictionary else J.g(a, "u")), (b.get("u") if b is Dictionary else J.g(b, "u"))) if J.t((J.eq((a.get("f") if a is Dictionary else J.g(a, "f")), (b.get("f") if b is Dictionary else J.g(b, "f"))) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8)) else (J.eq((a.get("f") if a is Dictionary else J.g(a, "f")), (b.get("f") if b is Dictionary else J.g(b, "f"))) if (_t8 is Array or _t8 is Dictionary or (_t8 and _t8 == _t8)) else _t8))
		return (J.eq((a.get("l") if a is Dictionary else J.g(a, "l")), (b.get("l") if b is Dictionary else J.g(b, "l"))) if J.t((J.eq((a.get("o") if a is Dictionary else J.g(a, "o")), (b.get("o") if b is Dictionary else J.g(b, "o"))) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9)) else (J.eq((a.get("o") if a is Dictionary else J.g(a, "o")), (b.get("o") if b is Dictionary else J.g(b, "o"))) if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else _t9))
	var sameRun = _f4
	var _f10 = func(F = null, r_1 = null):
		var L_ = (F.get("runs") if F is Dictionary else J.g(F, "runs"))
		var p = J.gi(L_, ((float(L_.size()) if L_ is Array else J.length_(L_)) - 1.0))
		if J.t(J.fcall(sameRun, [p, r_1])):
			var _o11 = p
			var _t12 = J.add((_o11.get("s") if _o11 is Dictionary else J.g(_o11, "s")), (r_1.get("s") if r_1 is Dictionary else J.g(r_1, "s")))
			if _o11 is Dictionary: _o11["s"] = _t12
			else: J.sk(_o11, "s", _t12)
			pass
		else:
			J.mc_push(L_, r_1)
			pass
	var addRun = _f10
	var _f13 = func(F_1 = null):
		var L__1 = (F_1.get("runs") if F_1 is Dictionary else J.g(F_1, "runs"))
		if F_1 is Dictionary: F_1["runs"] = []
		else: J.sk(F_1, "runs", [])
		while ((J.t((float(L__1.size()) if L__1 is Array else J.length_(L__1))) and not J.t(J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "ic"))) and not J.t(J.mc_trim(J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "s")))):
			J.mc_shift(L__1)
			pass
		while ((J.t((float(L__1.size()) if L__1 is Array else J.length_(L__1))) and not J.t(J.g(J.gi(L__1, ((float(L__1.size()) if L__1 is Array else J.length_(L__1)) - 1.0)), "ic"))) and not J.t(J.mc_trim(J.g(J.gi(L__1, ((float(L__1.size()) if L__1 is Array else J.length_(L__1)) - 1.0)), "s")))):
			J.mc_pop(L__1)
			pass
		if not J.t((float(L__1.size()) if L__1 is Array else J.length_(L__1))):
			return null
		if not J.t(J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "ic")):
			J.sk((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "s", J.mc_replace(J.g((L__1[0] if L__1 is Array and L__1.size() > 0 else J.gi(L__1, 0.0)), "s"), _RE62, ""))
			pass
		var z = J.gi(L__1, ((float(L__1.size()) if L__1 is Array else J.length_(L__1)) - 1.0))
		if not J.t((z.get("ic") if z is Dictionary else J.g(z, "ic"))):
			if z is Dictionary: z["s"] = J.mc_replace((z.get("s") if z is Dictionary else J.g(z, "s")), _RE63, "")
			else: J.sk(z, "s", J.mc_replace((z.get("s") if z is Dictionary else J.g(z, "s")), _RE63, ""))
			pass
		var _f14 = func(r_2 = null):
			return ((r_2.get("s") if r_2 is Dictionary else J.g(r_2, "s")) if J.t((r_2.get("s") if r_2 is Dictionary else J.g(r_2, "s"))) else "")
		var text = J.mc_trim(J.mc_replace(J.mc_join(J.mc_map(L__1, _f14), ""), J.re("\\s+", "g"), " "))
		var b_1 = {"t": ("h" if J.t((F_1.get("head") if F_1 is Dictionary else J.g(F_1, "head"))) else "p"), "text": text, "r": L__1}
		if J.t((F_1.get("head") if F_1 is Dictionary else J.g(F_1, "head"))):
			if b_1 is Dictionary: b_1["lv"] = (F_1.get("head") if F_1 is Dictionary else J.g(F_1, "head"))
			else: J.sk(b_1, "lv", (F_1.get("head") if F_1 is Dictionary else J.g(F_1, "head")))
			pass
		if J.t((F_1.get("orn") if F_1 is Dictionary else J.g(F_1, "orn"))):
			if b_1 is Dictionary: b_1["orn"] = 1.0
			else: J.sk(b_1, "orn", 1.0)
			pass
		if J.t(J.g((F_1.get("st") if F_1 is Dictionary else J.g(F_1, "st")), "ta")):
			if b_1 is Dictionary: b_1["ta"] = J.g((F_1.get("st") if F_1 is Dictionary else J.g(F_1, "st")), "ta")
			else: J.sk(b_1, "ta", J.g((F_1.get("st") if F_1 is Dictionary else J.g(F_1, "st")), "ta"))
			pass
		if not J.t((F_1.get("head") if F_1 is Dictionary else J.g(F_1, "head"))):
			var _f15 = func(r_3 = null):
				return (r_3.get("ic") if r_3 is Dictionary else J.g(r_3, "ic"))
			var ic = J.mc_find(L__1, _f15)
			if (ic is Array or ic is Dictionary or (ic and ic == ic)):
				if b_1 is Dictionary: b_1["icon"] = (ic.get("ic") if ic is Dictionary else J.g(ic, "ic"))
				else: J.sk(b_1, "icon", (ic.get("ic") if ic is Dictionary else J.g(ic, "ic")))
				pass
			pass
		J.mc_push(J.g((F_1.get("box") if F_1 is Dictionary else J.g(F_1, "box")), "kids"), b_1)
	var flush = _f13
	var push = [null]
	var _f16 = func(node = null):
		var F_2 = J.fcall(cur, [])
		J.fcall(flush, [F_2])
		J.mc_push(J.g((F_2.get("box") if F_2 is Dictionary else J.g(F_2, "box")), "kids"), node)
	push[0] = _f16
	var re = J.re("<!--[\\s\\S]*?-->|<(\\/?)([a-zA-Z0-9]+)([^>]*)>|([^<]+)", "g")
	var m = null
	while true:
		var _t18 = J.mc_exec(re, html)
		m = _t18
		if not ((_t18 is Array or _t18 is Dictionary or (_t18 and _t18 == _t18))):
			break
		var F0 = J.gi(stack, ((float(stack.size()) if stack is Array else J.length_(stack)) - 1.0))
		if ((m[4] if m is Array and m.size() > 4 else J.gi(m, 4.0)) != null):
			if J.t((F0.get("skip") if F0 is Dictionary else J.g(F0, "skip"))):
				continue
				pass
			var raw = J.mc_replace(decode((m[4] if m is Array and m.size() > 4 else J.gi(m, 4.0))), J.re("\\s+", "g"), " ")
			if not (raw is Array or raw is Dictionary or (raw and raw == raw)):
				continue
				pass
			var core = J.mc_trim(raw)
			var s_1 = ((L_UiView.trText(core) if (J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr") and J.mc_test(_RE9, core)) else core) if (core is Array or core is Dictionary or (core and core == core)) else "")
			s_1 = (((" " if J.mc_test(_RE64, raw) else "") + J.s(s_1)) + (" " if ((core is Array or core is Dictionary or (core and core == core)) and J.mc_test(_RE10, raw)) else ""))
			if (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)):
				var _o19 = ctl
				var _t20 = J.add(J.g(_o19, "text"), s_1)
				J.sk_acc(_o19, "text", _t20)
				continue
				pass
			var F_3 = J.fcall(cur, [])
			var r_4 = J.fcall(runOf, [(F0.get("st") if F0 is Dictionary else J.g(F0, "st")), s_1])
			if J.t((F0.get("chip") if F0 is Dictionary else J.g(F0, "chip"))):
				if r_4 is Dictionary: r_4["bg"] = (F0.get("chip") if F0 is Dictionary else J.g(F0, "chip"))
				else: J.sk(r_4, "bg", (F0.get("chip") if F0 is Dictionary else J.g(F0, "chip")))
				pass
			J.fcall(addRun, [F_3, r_4])
			continue
			pass
		if not J.t((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0))):
			continue
			pass
		var close = (not not J.t((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))))
		var tag = J.mc_toLowerCase((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)))
		var at = ((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0)) if J.t((m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0))) else "")
		if not (close is Array or close is Dictionary or (close and close == close)):
			var A_ = attrs(at)
			var cls = J.mc_filter(J.mc_split(((A_.get("class") if A_ is Dictionary else J.g(A_, "class")) if J.t((A_.get("class") if A_ is Dictionary else J.g(A_, "class"))) else ""), _RE2), J.builtin("Boolean"))
			if J.t((F0.get("skip") if F0 is Dictionary else J.g(F0, "skip"))):
				if ((not J.t(J.gi(VOID, tag)) and (not (tag is String and tag == "lotdicon"))) and not J.mc_test(_RE13, at)):
					J.mc_push(stack, {"el": null, "st": (F0.get("st") if F0 is Dictionary else J.g(F0, "st")), "skip": 1.0, "tag": tag})
					pass
				continue
				pass
			var el = {"tag": ("span" if (tag is String and tag == "lotdicon") else tag), "cls": cls, "at": A_, "up": (F0.get("el") if F0 is Dictionary else J.g(F0, "el"))}
			if (tag is String and tag == "lotdicon"):
				var st_1 = styleOf(el, (F0.get("st") if F0 is Dictionary else J.g(F0, "st")))
				if J.eq((st_1.get("d") if st_1 is Dictionary else J.g(st_1, "d")), "none"):
					continue
					pass
				var ic_1 = null
				if ((A_.get("sg") if A_ is Dictionary else J.g(A_, "sg")) != null):
					var id = sgIcon((A_.get("sg") if A_ is Dictionary else J.g(A_, "sg")), ((st_1.get("color") if st_1 is Dictionary else J.g(st_1, "color")) if J.t((st_1.get("color") if st_1 is Dictionary else J.g(st_1, "color"))) else "#9a8f81ff"))
					if not (id is Array or id is Dictionary or (id and id == id)):
						continue
						pass
					ic_1 = {"k": id, "g": 1.0}
					pass
				else:
					if ((A_.get("raw") if A_ is Dictionary else J.g(A_, "raw")) != null):
						var C = J.mc_slice(((st_1.get("color") if st_1 is Dictionary else J.g(st_1, "color")) if J.t((st_1.get("color") if st_1 is Dictionary else J.g(st_1, "color"))) else "#e8dec6ff"), 0.0, 7.0)
						var svg = J.mc_replace(J.mc_replace((J.gi(RAW_SVG, J.n((A_.get("raw") if A_ is Dictionary else J.g(A_, "raw")))) if J.t(J.gi(RAW_SVG, J.n((A_.get("raw") if A_ is Dictionary else J.g(A_, "raw"))))) else ""), J.re("currentColor", "g"), C), J.re("\\s(class|aria-hidden|role)=\"[^\"]*\"", "g"), "")
						if not J.mc_test(_RE65, svg):
							svg = J.mc_replace(svg, "<svg", "<svg xmlns=\"http://www.w3.org/2000/svg\"")
							pass
						if not J.mc_test(_RE66, J.mc_slice(svg, 0.0, J.mc_indexOf(svg, ">"))):
							svg = J.mc_replace(svg, "<svg", (("<svg fill=\"" + J.s(C)) + "\""))
							pass
						svg = J.mc_replace(J.mc_replace(J.mc_replace(svg, _RE67, "$1"), _RE68, "$1"), "<svg", "<svg width=\"48\" height=\"48\"")
						if not J.mc_has(PIC_ID, svg):
							J.mc_set(PIC_ID, svg, ("i" + J.s((float(PIC_SVG.size()) if PIC_SVG is Array else J.length_(PIC_SVG)))))
							J.mc_push(PIC_SVG, svg)
							pass
						ic_1 = {"k": J.mc_get(PIC_ID, svg), "g": 1.0}
						if J.t(J.n((A_.get("w") if A_ is Dictionary else J.g(A_, "w")))):
							st_1 = J.obj_spread([st_1, {"w": J.n((A_.get("w") if A_ is Dictionary else J.g(A_, "w")))}])
							pass
						pass
					else:
						ic_1 = {"k": (A_.get("k") if A_ is Dictionary else J.g(A_, "k")), "tier": ((A_.get("tier") if A_ is Dictionary else J.g(A_, "tier")) if J.t((A_.get("tier") if A_ is Dictionary else J.g(A_, "tier"))) else ""), "rank": ((A_.get("rank") if A_ is Dictionary else J.g(A_, "rank")) if J.t((A_.get("rank") if A_ is Dictionary else J.g(A_, "rank"))) else "")}
						pass
				var sz = J.m_round((((st_1.get("w") if st_1 is Dictionary else J.g(st_1, "w")) if J.t((st_1.get("w") if st_1 is Dictionary else J.g(st_1, "w"))) else (st_1.get("h") if st_1 is Dictionary else J.g(st_1, "h"))) if J.t(((st_1.get("w") if st_1 is Dictionary else J.g(st_1, "w")) if J.t((st_1.get("w") if st_1 is Dictionary else J.g(st_1, "w"))) else (st_1.get("h") if st_1 is Dictionary else J.g(st_1, "h")))) else ((J.n((st_1.get("fz") if st_1 is Dictionary else J.g(st_1, "fz"))) * 1.05) if (((A_.get("sg") if A_ is Dictionary else J.g(A_, "sg")) != null) or ((A_.get("raw") if A_ is Dictionary else J.g(A_, "raw")) != null)) else J.m_max_v([28.0, (J.n((st_1.get("fz") if st_1 is Dictionary else J.g(st_1, "fz"))) * 2.0)]))))
				if ((ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)) and J.eq((ctl.get("t") if ctl is Dictionary else J.g(ctl, "t")), "btn")):
					if ctl is Dictionary: ctl["icon"] = ((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon")) if J.t((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon"))) else ic_1)
					else: J.sk(ctl, "icon", ((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon")) if J.t((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon"))) else ic_1))
					continue
					pass
				if ic_1 is Dictionary: ic_1["z"] = sz
				else: J.sk(ic_1, "z", sz)
				J.fcall(addRun, [J.fcall(cur, []), {"s": "", "ic": ic_1}])
				continue
				pass
			if (tag is String and tag == "br"):
				if not (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)):
					J.fcall(addRun, [J.fcall(cur, []), J.fcall(runOf, [(F0.get("st") if F0 is Dictionary else J.g(F0, "st")), "\n"])])
					pass
				continue
				pass
			if (tag is String and tag == "hr"):
				if not (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)):
					J.fcall(push[0], [{"t": "hr"}])
					pass
				continue
				pass
			if (((tag is String and tag == "input") or (tag is String and tag == "textarea")) and not (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl))):
				var id_1 = (A_.get("id") if A_ is Dictionary else J.g(A_, "id"))
				var ty = ((A_.get("type") if A_ is Dictionary else J.g(A_, "type")) if J.t((A_.get("type") if A_ is Dictionary else J.g(A_, "type"))) else "text")
				if (((id_1 is Array or id_1 is Dictionary or (id_1 and id_1 == id_1)) and not J.mc_test(_RE11, ty)) and ((A_.get("readonly") if A_ is Dictionary else J.g(A_, "readonly")) == null)):
					var _t21 = ((A_.get("placeholder") if A_ is Dictionary else J.g(A_, "placeholder")) if J.t((A_.get("placeholder") if A_ is Dictionary else J.g(A_, "placeholder"))) else J.gi(A_, "aria-label"))
					J.fcall(push[0], [{"t": "input", "id": id_1, "value": ((A_.get("value") if A_ is Dictionary else J.g(A_, "value")) if J.t((A_.get("value") if A_ is Dictionary else J.g(A_, "value"))) else ""), "ph": tx((_t21 if (_t21 is Array or _t21 is Dictionary or (_t21 and _t21 == _t21)) else "")), "max": J.n(((A_.get("maxlength") if A_ is Dictionary else J.g(A_, "maxlength")) if J.t((A_.get("maxlength") if A_ is Dictionary else J.g(A_, "maxlength"))) else 0.0))}])
					pass
				continue
				pass
			if (J.t(J.gi(VOID, tag)) or J.mc_test(_RE13, at)):
				continue
				pass
			var st_2 = styleOf(el, (F0.get("st") if F0 is Dictionary else J.g(F0, "st")))
			var F_4 = {"el": el, "st": st_2, "tag": tag, "skip": 0.0}
			if ((((J.t(J.gi(SKIP, tag)) or J.eq(J.gi(A_, "aria-hidden"), "true")) or J.mc_includes(cls, "sr-only")) or J.mc_includes(cls, "vh")) or J.eq((st_2.get("d") if st_2 is Dictionary else J.g(st_2, "d")), "none")):
				if F_4 is Dictionary: F_4["skip"] = 1.0
				else: J.sk(F_4, "skip", 1.0)
				J.mc_push(stack, F_4)
				continue
				pass
			if (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)):
				J.mc_push(stack, F_4)
				if (((J.eq((ctl.get("t") if ctl is Dictionary else J.g(ctl, "t")), "btn") and not J.mc_test(_RE69, tag)) and J.t(J.g(ctl, "text"))) and not J.mc_test(_RE10, J.g(ctl, "text"))):
					var _o22 = ctl
					var _t23 = (J.s(J.g(_o22, "text")) + " ")
					J.sk_acc(_o22, "text", _t23)
					pass
				if (J.eq((ctl.get("t") if ctl is Dictionary else J.g(ctl, "t")), "sel") and (tag is String and tag == "option")):
					J.mc_push(J.g(ctl, "opts"), {"v": (plain((A_.get("value") if A_ is Dictionary else J.g(A_, "value"))) if ((A_.get("value") if A_ is Dictionary else J.g(A_, "value")) != null) else ""), "text": "", "on": ((A_.get("selected") if A_ is Dictionary else J.g(A_, "selected")) != null)})
					pass
				continue
				pass
			var a_1 = J.gi(A_, "data-a")
			if (((a_1 is Array or a_1 is Dictionary or (a_1 and a_1 == a_1)) and J.t(J.gi(L_UiInput.ACTIONS, a_1))) and ((tag is String and tag == "button") or J.eq((A_.get("role") if A_ is Dictionary else J.g(A_, "role")), "button"))):
				J.fcall(flush, [J.fcall(cur, [])])
				var _t25 = (J.eq(J.gi(A_, "aria-pressed"), "true") if J.t(J.eq(J.gi(A_, "aria-pressed"), "true")) else J.eq(J.gi(A_, "aria-selected"), "true"))
				var _t26 = _t25
				if not (_t26 is Array or _t26 is Dictionary or (_t26 and _t26 == _t26)):
					_t26 = (J.mc_includes(cls, "primary") and J.eq((A_.get("role") if A_ is Dictionary else J.g(A_, "role")), "tab"))
				ctl = {"t": "btn", "a": a_1, "k": (plain(J.gi(A_, "data-k")) if (J.gi(A_, "data-k") != null) else null), "text": "", "on": ((A_.get("disabled") if A_ is Dictionary else J.g(A_, "disabled")) == null), "tip": tx((((A_.get("title") if A_ is Dictionary else J.g(A_, "title")) if J.t((A_.get("title") if A_ is Dictionary else J.g(A_, "title"))) else J.gi(A_, "data-h")) if J.t(((A_.get("title") if A_ is Dictionary else J.g(A_, "title")) if J.t((A_.get("title") if A_ is Dictionary else J.g(A_, "title"))) else J.gi(A_, "data-h"))) else "")), "sel": _t26, "tab": J.eq((A_.get("role") if A_ is Dictionary else J.g(A_, "role")), "tab")}
				var k = []
				if J.mc_includes(cls, "primary"):
					J.mc_push(k, "primary")
					pass
				if (J.mc_includes(cls, "linkbtn") or J.mc_includes(cls, "link")):
					J.mc_push(k, "link")
					pass
				if (J.mc_includes(cls, "small") or J.mc_includes(cls, "chip-btn")):
					J.mc_push(k, "small")
					pass
				if J.mc_includes(cls, "tab"):
					J.mc_push(k, "tab")
					pass
				if (J.mc_includes(cls, "danger") or J.mc_includes(cls, "bad")):
					J.mc_push(k, "danger")
					pass
				if J.t((float(k.size()) if k is Array else J.length_(k))):
					if ctl is Dictionary: ctl["k2"] = k
					else: J.sk(ctl, "k2", k)
					pass
				if ctl is Dictionary: ctl["c"] = (st_2.get("color") if st_2 is Dictionary else J.g(st_2, "color"))
				else: J.sk(ctl, "c", (st_2.get("color") if st_2 is Dictionary else J.g(st_2, "color")))
				if ctl is Dictionary: ctl["z"] = J.m_round((st_2.get("fz") if st_2 is Dictionary else J.g(st_2, "fz")))
				else: J.sk(ctl, "z", J.m_round((st_2.get("fz") if st_2 is Dictionary else J.g(st_2, "fz"))))
				if J.t((st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg"))):
					if ctl is Dictionary: ctl["bg"] = (st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg"))
					else: J.sk(ctl, "bg", (st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg")))
					pass
				if J.t((st_2.get("bd") if st_2 is Dictionary else J.g(st_2, "bd"))):
					if ctl is Dictionary: ctl["bd"] = (st_2.get("bd") if st_2 is Dictionary else J.g(st_2, "bd"))
					else: J.sk(ctl, "bd", (st_2.get("bd") if st_2 is Dictionary else J.g(st_2, "bd")))
					pass
				if (J.t((st_2.get("grow") if st_2 is Dictionary else J.g(st_2, "grow"))) or J.mc_test(_RE70, ((A_.get("style") if A_ is Dictionary else J.g(A_, "style")) if J.t((A_.get("style") if A_ is Dictionary else J.g(A_, "style"))) else ""))):
					if ctl is Dictionary: ctl["grow"] = 1.0
					else: J.sk(ctl, "grow", 1.0)
					pass
				if J.t((st_2.get("span") if st_2 is Dictionary else J.g(st_2, "span"))):
					if ctl is Dictionary: ctl["span"] = 1.0
					else: J.sk(ctl, "span", 1.0)
					pass
				if F_4 is Dictionary: F_4["ctl"] = 1.0
				else: J.sk(F_4, "ctl", 1.0)
				J.mc_push(stack, F_4)
				continue
				pass
			if (((tag is String and tag == "select") and (a_1 is Array or a_1 is Dictionary or (a_1 and a_1 == a_1))) and J.t(J.gi(L_UiInput.ACTIONS, a_1))):
				J.fcall(flush, [J.fcall(cur, [])])
				ctl = {"t": "sel", "a": a_1, "opts": [], "text": "", "label": tx((J.gi(A_, "aria-label") if J.t(J.gi(A_, "aria-label")) else ""))}
				if F_4 is Dictionary: F_4["ctl"] = 1.0
				else: J.sk(F_4, "ctl", 1.0)
				J.mc_push(stack, F_4)
				continue
				pass
			if ((tag is String and tag == "i") and J.mc_includes(cls, "fill")):
				var _t27 = J.mc_match(((A_.get("style") if A_ is Dictionary else J.g(A_, "style")) if J.t((A_.get("style") if A_ is Dictionary else J.g(A_, "style"))) else ""), _RE25)
				var w = J.gi((_t27 if (_t27 is Array or _t27 is Dictionary or (_t27 and _t27 == _t27)) else []), 1.0)
				if (w != null):
					var bar = (F0.get("st") if F0 is Dictionary else J.g(F0, "st"))
					J.fcall(push[0], [{"t": "bar", "v": J.n(w), "k": ((cls[1] if cls is Array and cls.size() > 1 else J.gi(cls, 1.0)) if J.t((cls[1] if cls is Array and cls.size() > 1 else J.gi(cls, 1.0))) else ""), "c": ((st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg")) if J.t((st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg"))) else "#8fd46aff"), "h": J.m_max_v([3.0, J.m_min_v([14.0, (((bar.get("h") if bar is Dictionary else J.g(bar, "h")) if J.t((bar.get("h") if bar is Dictionary else J.g(bar, "h"))) else (st_2.get("h") if st_2 is Dictionary else J.g(st_2, "h"))) if J.t(((bar.get("h") if bar is Dictionary else J.g(bar, "h")) if J.t((bar.get("h") if bar is Dictionary else J.g(bar, "h"))) else (st_2.get("h") if st_2 is Dictionary else J.g(st_2, "h")))) else 6.0)])]), "bg": ((bar.get("bg") if bar is Dictionary else J.g(bar, "bg")) if J.t((bar.get("bg") if bar is Dictionary else J.g(bar, "bg"))) else null)}])
					if F_4 is Dictionary: F_4["skip"] = 1.0
					else: J.sk(F_4, "skip", 1.0)
					J.mc_push(stack, F_4)
					continue
					pass
				pass
			var item = (J.mc_test(_RE71, (J.g((F0.get("st") if F0 is Dictionary else J.g(F0, "st")), "d") if J.t(J.g((F0.get("st") if F0 is Dictionary else J.g(F0, "st")), "d")) else "")) if J.t((not not J.t((F0.get("box") if F0 is Dictionary else J.g(F0, "box"))))) else (not not J.t((F0.get("box") if F0 is Dictionary else J.g(F0, "box")))))
			var _t35 = (not (item is Array or item is Dictionary or (item and item == item)))
			if (_t35 is Array or _t35 is Dictionary or (_t35 and _t35 == _t35)):
				var _t37 = ((not J.mc_test(_RE72, (st_2.get("d") if st_2 is Dictionary else J.g(st_2, "d")))) if J.t(J.gi(INLINE_TAG, tag)) else J.gi(INLINE_TAG, tag))
				var _t38 = _t37
				if not (_t38 is Array or _t38 is Dictionary or (_t38 and _t38 == _t38)):
					_t38 = (((J.mc_test(_RE73, (st_2.get("d") if st_2 is Dictionary else J.g(st_2, "d"))) and (not (tag is String and tag == "div"))) and (not (tag is String and tag == "li"))) and (not (tag is String and tag == "section")))
				_t35 = _t38
			var inline = _t35
			var _f39 = func(c = null):
				return J.mc_test(_RE74, c)
			var head = (J.n((tag[1] if tag is Array and tag.size() > 1 else J.gi(tag, 1.0))) if J.mc_test(_RE16, tag) else (3.0 if J.mc_some(cls, _f39) else 0.0))
			if (not (inline is Array or inline is Dictionary or (inline and inline == inline)) or (head is Array or head is Dictionary or (head and head == head))):
				var P_ = J.fcall(cur, [])
				J.fcall(flush, [P_])
				var b_2 = {"t": "box", "kids": []}
				if J.mc_test(_RE75, (st_2.get("d") if st_2 is Dictionary else J.g(st_2, "d"))):
					if b_2 is Dictionary: b_2["L"] = ("v" if J.eq((st_2.get("dir") if st_2 is Dictionary else J.g(st_2, "dir")), "v") else ("w" if J.t((st_2.get("wrap") if st_2 is Dictionary else J.g(st_2, "wrap"))) else "h"))
					else: J.sk(b_2, "L", ("v" if J.eq((st_2.get("dir") if st_2 is Dictionary else J.g(st_2, "dir")), "v") else ("w" if J.t((st_2.get("wrap") if st_2 is Dictionary else J.g(st_2, "wrap"))) else "h")))
					pass
				else:
					if J.mc_test(_RE57, (st_2.get("d") if st_2 is Dictionary else J.g(st_2, "d"))):
						var c_1 = ((st_2.get("cols") if st_2 is Dictionary else J.g(st_2, "cols")) if J.t((st_2.get("cols") if st_2 is Dictionary else J.g(st_2, "cols"))) else "")
						var am = J.mc_match(c_1, _RE76)
						if (am is Array or am is Dictionary or (am and am == am)):
							if b_2 is Dictionary: b_2["L"] = "g"
							else: J.sk(b_2, "L", "g")
							if b_2 is Dictionary: b_2["minw"] = J.n((am[1] if am is Array and am.size() > 1 else J.gi(am, 1.0)))
							else: J.sk(b_2, "minw", J.n((am[1] if am is Array and am.size() > 1 else J.gi(am, 1.0))))
							pass
						else:
							var rp = J.mc_match(c_1, _RE77)
							var _f40 = func(x = null):
								return ("f" if J.mc_test(_RE78, x) else (J.parse_float(x) if J.mc_test(_RE79, x) else "a"))
							var tr_ = (J.mc_fill(J.new_array(J.n((rp[1] if rp is Array and rp.size() > 1 else J.gi(rp, 1.0)))), "f") if (rp is Array or rp is Dictionary or (rp and rp == rp)) else J.mc_map(splitTop2(c_1), _f40))
							if ((float(tr_.size()) if tr_ is Array else J.length_(tr_)) > 1.0):
								if b_2 is Dictionary: b_2["L"] = "g"
								else: J.sk(b_2, "L", "g")
								if b_2 is Dictionary: b_2["tr"] = tr_
								else: J.sk(b_2, "tr", tr_)
								pass
							else:
								if b_2 is Dictionary: b_2["L"] = "v"
								else: J.sk(b_2, "L", "v")
								pass
							pass
						pass
					else:
						if (tag is String and tag == "tr"):
							if b_2 is Dictionary: b_2["L"] = "h"
							else: J.sk(b_2, "L", "h")
							pass
						else:
							if b_2 is Dictionary: b_2["L"] = "v"
							else: J.sk(b_2, "L", "v")
							pass
				if J.mc_test(_RE73, (st_2.get("d") if st_2 is Dictionary else J.g(st_2, "d"))):
					if b_2 is Dictionary: b_2["inl"] = 1.0
					else: J.sk(b_2, "inl", 1.0)
					pass
				if J.t((st_2.get("gap") if st_2 is Dictionary else J.g(st_2, "gap"))):
					if b_2 is Dictionary: b_2["gap"] = J.m_round((st_2.get("gap") if st_2 is Dictionary else J.g(st_2, "gap")))
					else: J.sk(b_2, "gap", J.m_round((st_2.get("gap") if st_2 is Dictionary else J.g(st_2, "gap"))))
					pass
				if (J.t((st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg"))) and (J.parse_int(J.mc_slice((st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg")), 7.0), 16.0) > 8.0)):
					if b_2 is Dictionary: b_2["bg"] = (st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg"))
					else: J.sk(b_2, "bg", (st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg")))
					pass
				if J.t((st_2.get("bd") if st_2 is Dictionary else J.g(st_2, "bd"))):
					if b_2 is Dictionary: b_2["bd"] = (st_2.get("bd") if st_2 is Dictionary else J.g(st_2, "bd"))
					else: J.sk(b_2, "bd", (st_2.get("bd") if st_2 is Dictionary else J.g(st_2, "bd")))
					if b_2 is Dictionary: b_2["bw"] = (st_2.get("bw") if st_2 is Dictionary else J.g(st_2, "bw"))
					else: J.sk(b_2, "bw", (st_2.get("bw") if st_2 is Dictionary else J.g(st_2, "bw")))
					var l = (J.gi((st_2.get("bdc") if st_2 is Dictionary else J.g(st_2, "bdc")), 3.0) if J.t((st_2.get("bdc") if st_2 is Dictionary else J.g(st_2, "bdc"))) else (st_2.get("bdc") if st_2 is Dictionary else J.g(st_2, "bdc")))
					if (((l is Array or l is Dictionary or (l and l == l)) and (not J.eq(l, (st_2.get("bd") if st_2 is Dictionary else J.g(st_2, "bd"))))) and J.ge(J.gi((st_2.get("bw") if st_2 is Dictionary else J.g(st_2, "bw")), 3.0), 2.0)):
						if b_2 is Dictionary: b_2["bdl"] = l
						else: J.sk(b_2, "bdl", l)
						pass
					pass
				if (J.t((st_2.get("rad") if st_2 is Dictionary else J.g(st_2, "rad"))) and (J.t((b_2.get("bg") if b_2 is Dictionary else J.g(b_2, "bg"))) or J.t((b_2.get("bd") if b_2 is Dictionary else J.g(b_2, "bd"))))):
					if b_2 is Dictionary: b_2["rad"] = J.m_min_v([14.0, (st_2.get("rad") if st_2 is Dictionary else J.g(st_2, "rad"))])
					else: J.sk(b_2, "rad", J.m_min_v([14.0, (st_2.get("rad") if st_2 is Dictionary else J.g(st_2, "rad"))]))
					pass
				if (J.t((st_2.get("pad") if st_2 is Dictionary else J.g(st_2, "pad"))) and (J.t((b_2.get("bg") if b_2 is Dictionary else J.g(b_2, "bg"))) or J.t((b_2.get("bd") if b_2 is Dictionary else J.g(b_2, "bd"))))):
					if b_2 is Dictionary: b_2["pad"] = (st_2.get("pad") if st_2 is Dictionary else J.g(st_2, "pad"))
					else: J.sk(b_2, "pad", (st_2.get("pad") if st_2 is Dictionary else J.g(st_2, "pad")))
					pass
				if J.t((st_2.get("grow") if st_2 is Dictionary else J.g(st_2, "grow"))):
					if b_2 is Dictionary: b_2["grow"] = 1.0
					else: J.sk(b_2, "grow", 1.0)
					pass
				if J.t((st_2.get("ml") if st_2 is Dictionary else J.g(st_2, "ml"))):
					if b_2 is Dictionary: b_2["ml"] = 1.0
					else: J.sk(b_2, "ml", 1.0)
					pass
				if J.mc_test(_RE80, ((st_2.get("jc") if st_2 is Dictionary else J.g(st_2, "jc")) if J.t((st_2.get("jc") if st_2 is Dictionary else J.g(st_2, "jc"))) else "")):
					if b_2 is Dictionary: b_2["jc"] = ("b" if J.mc_test(_RE81, (st_2.get("jc") if st_2 is Dictionary else J.g(st_2, "jc"))) else "e")
					else: J.sk(b_2, "jc", ("b" if J.mc_test(_RE81, (st_2.get("jc") if st_2 is Dictionary else J.g(st_2, "jc"))) else "e"))
					pass
				if J.mc_test(_RE82, ((st_2.get("jc") if st_2 is Dictionary else J.g(st_2, "jc")) if J.t((st_2.get("jc") if st_2 is Dictionary else J.g(st_2, "jc"))) else "")):
					if b_2 is Dictionary: b_2["jc"] = "c"
					else: J.sk(b_2, "jc", "c")
					pass
				if (J.t((st_2.get("w") if st_2 is Dictionary else J.g(st_2, "w"))) and J.lt((st_2.get("w") if st_2 is Dictionary else J.g(st_2, "w")), 400.0)):
					if b_2 is Dictionary: b_2["w"] = J.m_round((st_2.get("w") if st_2 is Dictionary else J.g(st_2, "w")))
					else: J.sk(b_2, "w", J.m_round((st_2.get("w") if st_2 is Dictionary else J.g(st_2, "w"))))
					pass
				if (J.t((st_2.get("mw") if st_2 is Dictionary else J.g(st_2, "mw"))) and J.lt((st_2.get("mw") if st_2 is Dictionary else J.g(st_2, "mw")), 900.0)):
					if b_2 is Dictionary: b_2["mw"] = J.m_round((st_2.get("mw") if st_2 is Dictionary else J.g(st_2, "mw")))
					else: J.sk(b_2, "mw", J.m_round((st_2.get("mw") if st_2 is Dictionary else J.g(st_2, "mw"))))
					pass
				if J.t((st_2.get("op") if st_2 is Dictionary else J.g(st_2, "op"))):
					if b_2 is Dictionary: b_2["o"] = (st_2.get("op") if st_2 is Dictionary else J.g(st_2, "op"))
					else: J.sk(b_2, "o", (st_2.get("op") if st_2 is Dictionary else J.g(st_2, "op")))
					pass
				if J.t((st_2.get("span") if st_2 is Dictionary else J.g(st_2, "span"))):
					if b_2 is Dictionary: b_2["span"] = 1.0
					else: J.sk(b_2, "span", 1.0)
					pass
				var tip = (J.gi(A_, "data-h") if J.t(J.gi(A_, "data-h")) else ((A_.get("title") if A_ is Dictionary else J.g(A_, "title")) if (J.t((A_.get("title") if A_ is Dictionary else J.g(A_, "title"))) and (not (tag is String and tag == "details"))) else ""))
				if (tip is Array or tip is Dictionary or (tip and tip == tip)):
					if b_2 is Dictionary: b_2["tip"] = tx(tip)
					else: J.sk(b_2, "tip", tx(tip))
					pass
				if (tag is String and tag == "details"):
					if b_2 is Dictionary: b_2["fold"] = 1.0
					else: J.sk(b_2, "fold", 1.0)
					if ((A_.get("open") if A_ is Dictionary else J.g(A_, "open")) != null):
						if b_2 is Dictionary: b_2["open"] = 1.0
						else: J.sk(b_2, "open", 1.0)
						pass
					pass
				if (tag is String and tag == "summary"):
					if b_2 is Dictionary: b_2["sum"] = 1.0
					else: J.sk(b_2, "sum", 1.0)
					pass
				if J.t((float(cls.size()) if cls is Array else J.length_(cls))):
					if b_2 is Dictionary: b_2["cls"] = J.mc_join(J.mc_slice(cls, 0.0, 3.0), " ")
					else: J.sk(b_2, "cls", J.mc_join(J.mc_slice(cls, 0.0, 3.0), " "))
					pass
				J.mc_push(J.g((P_.get("box") if P_ is Dictionary else J.g(P_, "box")), "kids"), b_2)
				if F_4 is Dictionary: F_4["box"] = b_2
				else: J.sk(F_4, "box", b_2)
				if F_4 is Dictionary: F_4["runs"] = []
				else: J.sk(F_4, "runs", [])
				if (head is Array or head is Dictionary or (head and head == head)):
					if F_4 is Dictionary: F_4["head"] = head
					else: J.sk(F_4, "head", head)
					if (J.mc_includes(cls, "win-h") or (tag is String and tag == "h2")):
						if F_4 is Dictionary: F_4["orn"] = 1.0
						else: J.sk(F_4, "orn", 1.0)
						pass
					pass
				pass
			else:
				if ((J.t((st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg"))) and (J.parse_int(J.mc_slice((st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg")), 7.0), 16.0) > 16.0)) or (J.t((st_2.get("bd") if st_2 is Dictionary else J.g(st_2, "bd"))) and J.mc_test(_RE73, (st_2.get("d") if st_2 is Dictionary else J.g(st_2, "d"))))):
					if F_4 is Dictionary: F_4["chip"] = ((st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg")) if J.t((st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg"))) else "#00000000")
					else: J.sk(F_4, "chip", ((st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg")) if J.t((st_2.get("bg") if st_2 is Dictionary else J.g(st_2, "bg"))) else "#00000000"))
					pass
				else:
					if J.t((F0.get("chip") if F0 is Dictionary else J.g(F0, "chip"))):
						if F_4 is Dictionary: F_4["chip"] = (F0.get("chip") if F0 is Dictionary else J.g(F0, "chip"))
						else: J.sk(F_4, "chip", (F0.get("chip") if F0 is Dictionary else J.g(F0, "chip")))
						pass
			J.mc_push(stack, F_4)
			pass
		else:
			var i_1 = ((float(stack.size()) if stack is Array else J.length_(stack)) - 1.0)
			while (J.gt(i_1, 0.0) and (not J.eq(J.g(J.gi(stack, i_1), "tag"), tag))):
				i_1 = J.n(i_1) + -1.0
				pass
			if J.le(i_1, 0.0):
				continue
				pass
			while J.gt((float(stack.size()) if stack is Array else J.length_(stack)), i_1):
				var F_5 = J.mc_pop(stack)
				if (J.t((F_5.get("ctl") if F_5 is Dictionary else J.g(F_5, "ctl"))) and (ctl is Array or ctl is Dictionary or (ctl and ctl == ctl))):
					if J.eq((ctl.get("t") if ctl is Dictionary else J.g(ctl, "t")), "btn"):
						var _t41 = J.mc_trim(J.mc_replace(J.g(ctl, "text"), J.re("\\s+", "g"), " "))
						var _t42 = (_t41 if (_t41 is Array or _t41 is Dictionary or (_t41 and _t41 == _t41)) else (ctl.get("tip") if ctl is Dictionary else J.g(ctl, "tip")))
						if ctl is Dictionary: ctl["label"] = (_t42 if (_t42 is Array or _t42 is Dictionary or (_t42 and _t42 == _t42)) else ("" if J.t((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon"))) else (ctl.get("a") if ctl is Dictionary else J.g(ctl, "a"))))
						else: J.sk(ctl, "label", (_t42 if (_t42 is Array or _t42 is Dictionary or (_t42 and _t42 == _t42)) else ("" if J.t((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon"))) else (ctl.get("a") if ctl is Dictionary else J.g(ctl, "a")))))
						J.del(ctl, "text")
						if (J.t((ctl.get("label") if ctl is Dictionary else J.g(ctl, "label"))) or J.t((ctl.get("icon") if ctl is Dictionary else J.g(ctl, "icon")))):
							J.fcall(push[0], [ctl])
							pass
						pass
					else:
						J.del(ctl, "text")
						J.fcall(push[0], [ctl])
						pass
					ctl = null
					pass
				else:
					if ((((ctl is Array or ctl is Dictionary or (ctl and ctl == ctl)) and J.eq((ctl.get("t") if ctl is Dictionary else J.g(ctl, "t")), "sel")) and J.eq((F_5.get("tag") if F_5 is Dictionary else J.g(F_5, "tag")), "option")) and J.t(J.length_(J.g(ctl, "opts")))):
						var o = J.gi(J.g(ctl, "opts"), (J.length_(J.g(ctl, "opts")) - 1.0))
						J.sk_acc(o, "text", J.mc_trim(J.mc_replace(J.g(ctl, "text"), J.re("\\s+", "g"), " ")))
						J.sk_acc(ctl, "text", "")
						pass
					else:
						if J.t((F_5.get("box") if F_5 is Dictionary else J.g(F_5, "box"))):
							J.fcall(flush, [F_5])
							tidy((F_5.get("box") if F_5 is Dictionary else J.g(F_5, "box")))
							pass
				pass
			pass
		pass
	J.fcall(flush, [top])
	tidy(root)
	return (root.get("kids") if root is Dictionary else J.g(root, "kids"))

static func splitTop2(s = null):
	var out = []
	var d = 0.0
	var cur = ""
	for c in J.iter(J.mc_trim(s)):
		if (c is String and c == "("):
			d = J.n(d) + 1.0
			pass
		else:
			if (c is String and c == ")"):
				d = J.n(d) + -1.0
				pass
		if (J.mc_test(_RE83, c) and not (d is Array or d is Dictionary or (d and d == d))):
			if (cur is Array or cur is Dictionary or (cur and cur == cur)):
				J.mc_push(out, cur)
				pass
			cur = ""
			pass
		else:
			cur = J.add(cur, c)
			pass
		pass
	if (cur is Array or cur is Dictionary or (cur and cur == cur)):
		J.mc_push(out, cur)
		pass
	return out

static func tidy(b = null):
	var _f1 = func(k = null):
		var _t2 = ((not J.eq((k.get("t") if k is Dictionary else J.g(k, "t")), "box")) if J.t((not J.eq((k.get("t") if k is Dictionary else J.g(k, "t")), "box"))) else J.length_((k.get("kids") if k is Dictionary else J.g(k, "kids"))))
		return (_t2 if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else ((k.get("h") if k is Dictionary else J.g(k, "h")) if J.t((k.get("bg") if k is Dictionary else J.g(k, "bg"))) else (k.get("bg") if k is Dictionary else J.g(k, "bg"))))
	if b is Dictionary: b["kids"] = J.mc_filter((b.get("kids") if b is Dictionary else J.g(b, "kids")), _f1)
	else: J.sk(b, "kids", J.mc_filter((b.get("kids") if b is Dictionary else J.g(b, "kids")), _f1))
	var i = 0.0
	var _first3 = true
	while true:
		if not _first3:
			i = J.n(i) + 1.0
			pass
		_first3 = false
		if not (J.lt(i, J.length_((b.get("kids") if b is Dictionary else J.g(b, "kids"))))):
			break
		var k_1 = J.gi((b.get("kids") if b is Dictionary else J.g(b, "kids")), i)
		if ((((((((J.eq((k_1.get("t") if k_1 is Dictionary else J.g(k_1, "t")), "box") and J.eq(J.length_((k_1.get("kids") if k_1 is Dictionary else J.g(k_1, "kids"))), 1.0)) and not J.t((k_1.get("bg") if k_1 is Dictionary else J.g(k_1, "bg")))) and not J.t((k_1.get("bd") if k_1 is Dictionary else J.g(k_1, "bd")))) and not J.t((k_1.get("tip") if k_1 is Dictionary else J.g(k_1, "tip")))) and not J.t((k_1.get("fold") if k_1 is Dictionary else J.g(k_1, "fold")))) and not J.t((k_1.get("sum") if k_1 is Dictionary else J.g(k_1, "sum")))) and not J.t((k_1.get("w") if k_1 is Dictionary else J.g(k_1, "w")))) and not J.t((k_1.get("ml") if k_1 is Dictionary else J.g(k_1, "ml")))):
			var c = J.gi((k_1.get("kids") if k_1 is Dictionary else J.g(k_1, "kids")), 0.0)
			if (J.t((k_1.get("grow") if k_1 is Dictionary else J.g(k_1, "grow"))) and J.eq((c.get("t") if c is Dictionary else J.g(c, "t")), "box")):
				if c is Dictionary: c["grow"] = 1.0
				else: J.sk(c, "grow", 1.0)
				pass
			J.si((b.get("kids") if b is Dictionary else J.g(b, "kids")), i, c)
			pass
		pass

static func page():
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
		return []
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return view(mainHTML())
	return view(L_UiScreens.townHTML())

static func mixHex(a = null, b = null, t = null):
	var _f1 = func(h_in = null):
		var h = [h_in]
		h[0] = J.mc_replace(h[0], "#", "")
		if J.eq(J.length_(h[0]), 3.0):
			var _f2 = func(x = null):
				return J.add(x, x)
			h[0] = J.mc_join(J.mc_map(J.mc_split(h[0], ""), _f2), "")
			pass
		var _f3 = func(i = null):
			return J.parse_int(J.mc_slice(h[0], i, J.add(i, 2.0)), 16.0)
		return J.mc_map([0.0, 2.0, 4.0], _f3)
	var p = _f1
	var _xs4 = J.exc_save()
	var x_1 = J.fcall(p, [a])
	var y = J.fcall(p, [b])
	pass
	if J.exc == null:
		var _f5 = func(v = null, i_1 = null):
			return J.mc_padStart(J.mc_toString(J.m_round(((J.n(v) * J.n(t)) + (J.n(J.gi(y, i_1)) * (1.0 - J.n(t))))), 16.0), 2.0, "0")
		return ("#" + J.mc_join(J.mc_map(x_1, _f5), ""))
	if J.exc != null:
		var _e = J.exc_take()
		return a
	J.exc_restore(_xs4)

static func iconSVG(kind = null, rank = null, o = null):
	var key = ((((((J.s(kind) + "|") + J.s(rank)) + "|") + J.s((((o.get("stage") if o is Dictionary else J.g(o, "stage")) if (o is Array or o is Dictionary or (o and o == o)) else o) if J.t(((o.get("stage") if o is Dictionary else J.g(o, "stage")) if (o is Array or o is Dictionary or (o and o == o)) else o)) else 0.0))) + "|") + J.s((1.0 if ((o is Array or o is Dictionary or (o and o == o)) and J.t((o.get("boss") if o is Dictionary else J.g(o, "boss")))) else 0.0)))
	if J.mc_has(ICO_MEMO, key):
		return J.mc_get(ICO_MEMO, key)
	var svg = cleanIco(L_UiIcons.ico(kind, J.bor(rank, 0.0), (o if (o is Array or o is Dictionary or (o and o == o)) else {})))
	J.mc_set(ICO_MEMO, key, svg)
	return svg

static func cleanIco(h = null):
	var m = J.mc_match(h, _RE84)
	if not (m is Array or m is Dictionary or (m and m == m)):
		return ""
	var C = ((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0)) if J.mc_test(_RE85, (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))) else "#8a7f70")
	var M = mixHex(C, "#0a0807", 0.62)
	var _f1 = func(_x = null, tag = null, at = null, sl = null):
		var cls = [null]
		cls[0] = ""
		var own = [null]
		own[0] = ""
		var _f2 = func(_y = null, c = null):
			var _f3 = func(k = null):
				return J.gi(ICO_CLS, k)
			cls[0] = J.mc_join(J.mc_filter(J.mc_map(J.mc_split(c, _RE2), _f3), J.builtin("Boolean")), ";")
			return ""
		var _f4 = func(_y_1 = null, v = null):
			own[0] = (J.s(own[0]) + ((";" if J.t(own[0]) else "") + J.s(v)))
			return ""
		at = J.mc_replace(J.mc_replace(at, J.re("\\sclass=\"([^\"]*)\"", "g"), _f2), J.re("\\sstyle=\"([^\"]*)\"", "g"), _f4)
		var st = J.mc_join(J.mc_filter([cls[0], own[0]], J.builtin("Boolean")), ";")
		return ((((("<" + J.s(tag)) + J.s(at)) + (((" style=\"" + J.s(st)) + "\"") if (st is Array or st is Dictionary or (st and st == st)) else "")) + J.s(sl)) + ">")
	var body = J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace((m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0)), J.re("\\sfilter=\"[^\"]*\"", "g"), ""), J.re("<(path|circle|ellipse|rect|polygon|polyline|line)\\b[^>]*\\b(fill|stroke)=\"url\\([^\"]*\\)\"[^>]*\\/>", "g"), ""), J.re("<(path|circle|ellipse|rect|polygon|polyline|line)\\b[^>]*class=\"[^\"]*\\btx\\b[^\"]*\"[^>]*\\/>", "g"), ""), J.re("<([a-zA-Z]+)\\b([^>]*?)(\\/?)>", "g"), _f1), J.re("\\bC\\b(?=[;\"])", "g"), C), J.re("\\bM\\b(?=[;\"])", "g"), M), J.re("currentColor", "g"), C), J.re("url\\(#[^)]*\\)", "g"), "none")
	return (((("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 64 64\" width=\"64\" height=\"64\" fill=\"" + J.s(C)) + "\">") + J.s(body)) + "</svg>")

static func markIcons(html = null):
	return L_PageReader.mark_icons(html)

static func markIcons__js(html = null):
	var out = ""
	var i = 0.0
	var _first1 = true
	while true:
		_first1 = false
		var a1 = J.mc_indexOf(html, "<span class=\"ico ", i)
		var a2 = J.mc_indexOf(html, "<span class=\"sg sg-", i)
		var a3 = J.mc_indexOf(html, "<svg class=\"", i)
		var _f2 = func(x = null):
			return J.ge(x, 0.0)
		var _f3 = func(a = null, b = null):
			return J.m_min_v([a, b])
		var at = J.mc_reduce(J.mc_filter([a1, a2, a3], _f2), _f3, INF)
		if J.eq(at, INF):
			out = J.add(out, J.mc_slice(html, i))
			break
			pass
		if J.eq(at, a3):
			var end = J.mc_indexOf(html, "</svg>", at)
			if J.lt(end, 0.0):
				out = J.add(out, J.mc_slice(html, i))
				break
				pass
			var svg = J.mc_slice(html, at, J.add(end, 6.0))
			var _t4 = J.mc_match(svg, _RE86)
			var _t5 = J.gi((_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else []), 1.0)
			var cls = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else "")
			out = J.add(out, J.mc_slice(html, i, at))
			if ((((float(svg.size()) if svg is Array else J.length_(svg)) < 3000.0) and J.mc_test(_RE87, svg)) and not J.mc_test(_RE88, J.mc_slice(svg, 4.0))):
				if not J.mc_has(RAW_ID, svg):
					J.mc_set(RAW_ID, svg, (float(RAW_SVG.size()) if RAW_SVG is Array else J.length_(RAW_SVG)))
					J.mc_push(RAW_SVG, svg)
					pass
				var _t8 = (((("<lotdicon raw=\"" + J.s(J.mc_get(RAW_ID, svg))) + "\" class=\"") + J.s(cls)) + "\" w=\"")
				var _t9 = J.mc_match(svg, _RE89)
				var _t10 = J.gi((_t9 if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else []), 1.0)
				out = (J.s(out) + ((_t8 + J.s((_t10 if (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)) else ""))) + "\">"))
				pass
			i = J.add(end, 6.0)
			continue
			pass
		out = J.add(out, J.mc_slice(html, i, at))
		var d = 0.0
		var j = at
		var re = J.re("<(\\/?)span\\b[^>]*>", "g")
		if re is Dictionary: re["lastIndex"] = at
		else: J.sk(re, "lastIndex", at)
		var m = null
		while true:
			var _t12 = J.mc_exec(re, html)
			m = _t12
			if not ((_t12 is Array or _t12 is Dictionary or (_t12 and _t12 == _t12))):
				break
			d = J.add(d, ((-1.0) if J.t((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))) else 1.0))
			if (d is float and d == 0.0):
				j = (re.get("lastIndex") if re is Dictionary else J.g(re, "lastIndex"))
				break
				pass
			pass
		if (not (d is float and d == 0.0)):
			out = J.add(out, J.mc_slice(html, at))
			break
			pass
		var span = J.mc_slice(html, at, j)
		var _t13 = J.mc_match(span, _RE90)
		var _t14 = J.gi((_t13 if (_t13 is Array or _t13 is Dictionary or (_t13 and _t13 == _t13)) else []), 1.0)
		var cls_1 = (_t14 if (_t14 is Array or _t14 is Dictionary or (_t14 and _t14 == _t14)) else "")
		if J.eq(at, a2):
			var _t15 = J.mc_match(cls_1, _RE91)
			var k = J.gi((_t15 if (_t15 is Array or _t15 is Dictionary or (_t15 and _t15 == _t15)) else []), 1.0)
			out = J.add(out, ((((("<lotdicon sg=\"" + J.s(k)) + "\" class=\"") + J.s(cls_1)) + "\">") if (((k is Array or k is Dictionary or (k and k == k)) and (not J.eq(J.typeof_(L_UiIcons.SG_PATH), "undefined"))) and J.t(J.gi(L_UiIcons.SG_PATH, k))) else span))
			i = j
			continue
			pass
		var svg_1 = cleanIco(span)
		var id = ""
		if (svg_1 is Array or svg_1 is Dictionary or (svg_1 and svg_1 == svg_1)):
			if not J.mc_has(PIC_ID, svg_1):
				J.mc_set(PIC_ID, svg_1, ("i" + J.s((float(PIC_SVG.size()) if PIC_SVG is Array else J.length_(PIC_SVG)))))
				J.mc_push(PIC_SVG, svg_1)
				pass
			id = J.mc_get(PIC_ID, svg_1)
			pass
		var _t16 = J.mc_match(cls_1, _RE92)
		var tier = J.gi((_t16 if (_t16 is Array or _t16 is Dictionary or (_t16 and _t16 == _t16)) else []), 1.0)
		var _t17 = J.mc_match(cls_1, _RE93)
		var rank = J.gi((_t17 if (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)) else []), 1.0)
		out = (J.s(out) + ((((((((("<lotdicon k=\"" + J.s(id)) + "\" tier=\"") + J.s(("" if (tier == null) else tier))) + "\" rank=\"") + J.s(("" if (rank == null) else rank))) + "\" class=\"") + J.s(cls_1)) + "\">") if (id is Array or id is Dictionary or (id and id == id)) else ""))
		i = j
		pass
	return out

static func world():
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")):
		return {"scene": "fight"}
	if (J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "vmap") and (L_GameMap.MAP_ON is Array or L_GameMap.MAP_ON is Dictionary or (L_GameMap.MAP_ON and L_GameMap.MAP_ON == L_GameMap.MAP_ON))):
		var pos = L_GameMap.mapPos()
		var sc = L_GameRoads.scoutable()
		var N = L_GameMap.VALLEY_NODES
		var _f1 = func(id = null):
			var n_ = J.gi(N, id)
			var seen = L_GameMap.mapSeen(id)
			return {"id": id, "k": (n_.get("k") if n_ is Dictionary else J.g(n_, "k")), "x": (n_.get("x") if n_ is Dictionary else J.g(n_, "x")), "y": (n_.get("y") if n_ is Dictionary else J.g(n_, "y")), "g": ((n_.get("g") if n_ is Dictionary else J.g(n_, "g")) if J.eq((n_.get("k") if n_ is Dictionary else J.g(n_, "k")), "gate") else null), "seen": seen, "scout": (J.mc_includes(sc, id) if J.t((not (seen is Array or seen is Dictionary or (seen and seen == seen)))) else (not (seen is Array or seen is Dictionary or (seen and seen == seen)))), "name": (tx(L_GameMap.nodeName(id)) if (seen is Array or seen is Dictionary or (seen and seen == seen)) else ""), "steps": (L_GameMap.tripSteps(id) if (seen is Array or seen is Dictionary or (seen and seen == seen)) else 0.0), "st": L_Living.place(str(id)) if J.t(seen) else {}}
		var _f2 = func(_p0 = null):
			var p = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var q = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var _t3 = L_GameMap.mapSeen(p)
			return (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else L_GameMap.mapSeen(q))
		var _f4 = func(_p0 = null):
			var p_1 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var q_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var n__1 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			var _t5 = L_GameMap.mapSeen(p_1)
			return [p_1, q_1, n__1, (L_GameMap.mapSeen(q_1) if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else _t5)]
		return {"scene": "valley", "pos": pos, "sel": ((L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel")) if (J.t((L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel"))) and J.t(J.gi(N, (L_UiIcons.ui.get("vsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "vsel"))))) else pos), "nodes": J.mc_map(L_GameMap.MAP_IDS, _f1), "roads": J.mc_map(J.mc_filter(L_GameMap.VALLEY_ROADS, _f2), _f4), "enc": (J.g(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "s") if ((J.t((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map"))) and J.t(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"))) and J.t(J.gi(N, J.g(J.g((L_GameData.S.get("map") if L_GameData.S is Dictionary else J.g(L_GameData.S, "map")), "enc"), "s")))) else null), "life": L_Living.valley()}
	if (J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "town") and J.t(L_GamePhasesTown.townOpen())):
		var _f6 = func(k = null):
			var B = J.gi(L_GamePhasesTown.BUILD, k)
			return {"k": k, "x": J.gi(J.gi(L_UiTown.TOWN_PLAN, k), 0.0), "y": J.gi(J.gi(L_UiTown.TOWN_PLAN, k), 1.0), "b": (not not (B is Array or B is Dictionary or (B and B == B))), "lv": (L_GamePhasesTown.blRaw(k) if (B is Array or B is Dictionary or (B and B == B)) else 1.0), "dmg": (not not ((B is Array or B is Dictionary or (B and B == B)) and J.eq(J.g(L_GamePhasesTown.sg(), "dmg"), k))), "unpaid": (not not (((B is Array or B is Dictionary or (B and B == B)) and J.t((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")))) and J.t(J.gi((L_GameData.S.get("unpaid") if L_GameData.S is Dictionary else J.g(L_GameData.S, "unpaid")), k)))), "badge": tx(L_UiTown.tpBadge(k)), "name": tx(((B.get("name") if B is Dictionary else J.g(B, "name")) if (B is Array or B is Dictionary or (B and B == B)) else ("Market" if (k is String and k == "market") else ("The Pit" if (k is String and k == "pit") else "Crypt stair")))), "label": tx(L_UiTown.tpLabel(k))}
		return {"scene": "town", "sel": ((L_UiIcons.ui.get("bsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "bsel")) if J.t((L_UiIcons.ui.get("bsel") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "bsel"))) else null), "places": J.mc_map(J.mc_filter(J.call_static("Object", "keys", [L_UiTown.TOWN_PLAN]), J.fv(L_UiTown.tpOpen)), _f6), "reserve": J.length_(((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve")) if J.t((L_GameData.S.get("reserve") if L_GameData.S is Dictionary else J.g(L_GameData.S, "reserve"))) else [])), "life": L_Living.town()}
	return {"scene": "yard"}

static func rail():
	return (view(J.mc_join(J.mc_filter([L_UiPanels.goalsHTML(), L_UiPanels.statusHTML()], J.builtin("Boolean")), "")) if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town") else [])

static func n(v = null):
	return (v if (J.eq(J.typeof_(v), "number") and J.is_finite_(v)) else 0.0)

static func stList(u = null):
	return J.mc_concat(J.call_static("Object", "keys", [((u.get("st") if u is Dictionary else J.g(u, "st")) if J.t((u.get("st") if u is Dictionary else J.g(u, "st"))) else {})]), J.call_static("Object", "keys", [((u.get("dots") if u is Dictionary else J.g(u, "dots")) if J.t((u.get("dots") if u is Dictionary else J.g(u, "dots"))) else {})]))

## R99: your army as the formation board draws it: who stands in the front row and who in the back, with each
## one's face, and whether it may move (a minion bound to the wall may not).
static func formation() -> Array:
	var out := []
	for m in J.iter(J.g(L_GameData.S, "army")):
		var kind = J.g(m, "kind") if J.t(J.g(m, "kind")) else J.g(m, "name")
		out.append({"uid": J.n(J.g(m, "uid")), "name": tx(J.g(m, "nick") if J.t(J.g(m, "nick")) else J.g(m, "name")),
			"row": J.s(L_GameGateRules.rowOf(m)), "role": J.s(J.g(m, "role")), "lvl": int(J.n(J.g(m, "lvl"))),
			"ic": L_Screens._ic(L_UiIcons.ico(kind, J.g(m, "rankI"), m)), "wall": J.t(J.g(m, "wall")),
			"elite": J.t(J.g(m, "elite")), "boss": J.t(J.g(m, "boss"))})
	return out


static func unit(u = null, side = null):
	var P_ = J.eq((u.get("id") if u is Dictionary else J.g(u, "id")), "p")
	var o = {"key": L_GameRuns.fxKey(u), "side": side, "name": (tx("You") if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else ((u.get("nick") if u is Dictionary else J.g(u, "nick")) if J.t((u.get("nick") if u is Dictionary else J.g(u, "nick"))) else (u.get("name") if u is Dictionary else J.g(u, "name")))), "kind": ("Necromancer" if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else (((u.get("kind") if u is Dictionary else J.g(u, "kind")) if J.t((u.get("kind") if u is Dictionary else J.g(u, "kind"))) else (u.get("base") if u is Dictionary else J.g(u, "base"))) if J.t(((u.get("kind") if u is Dictionary else J.g(u, "kind")) if J.t((u.get("kind") if u is Dictionary else J.g(u, "kind"))) else (u.get("base") if u is Dictionary else J.g(u, "base")))) else (u.get("name") if u is Dictionary else J.g(u, "name")))), "role": ("hero" if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else (u.get("role") if u is Dictionary else J.g(u, "role"))), "rank": J.bor((u.get("rankI") if u is Dictionary else J.g(u, "rankI")), 0.0), "lvl": (J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl") if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else J.bor((u.get("lvl") if u is Dictionary else J.g(u, "lvl")), 0.0)), "hp": J.m_max_v([0.0, n((u.get("hp") if u is Dictionary else J.g(u, "hp")))]), "max": (L_GamePlayer.pMax() if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else n((u.get("maxHp") if u is Dictionary else J.g(u, "maxHp")))), "row": L_GameGateRules.rowOf(u), "boss": (not not J.t((u.get("boss") if u is Dictionary else J.g(u, "boss")))), "elite": (not not J.t((u.get("elite") if u is Dictionary else J.g(u, "elite")))), "stage": J.bor((u.get("stage") if u is Dictionary else J.g(u, "stage")), 0.0), "st": stList(u), "shield": (n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "shield")) if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)) else n(((u.get("ward") if u is Dictionary else J.g(u, "ward")) if J.t((u.get("ward") if u is Dictionary else J.g(u, "ward"))) else 0.0)))}
	if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		if o is Dictionary: o["mana"] = n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana"))
		else: J.sk(o, "mana", n(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "mana")))
		if o is Dictionary: o["maxMana"] = L_GamePlayer.pMana()
		else: J.sk(o, "maxMana", L_GamePlayer.pMana())
		pass
	var M = L_UiIcons.matOf((o.get("kind") if o is Dictionary else J.g(o, "kind")))
	var _t2 = null
	if (P_ is Array or P_ is Dictionary or (P_ and P_ == P_)):
		var _t3 = L_UiIcons.heroRobe({})
		_t2 = (_t3 if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else (M[1] if M is Array and M.size() > 1 else J.gi(M, 1.0)))
	else:
		_t2 = (M[1] if M is Array and M.size() > 1 else J.gi(M, 1.0))
	if o is Dictionary: o["mat"] = [(M[0] if M is Array and M.size() > 0 else J.gi(M, 0.0)), _t2]
	else: J.sk(o, "mat", [(M[0] if M is Array and M.size() > 0 else J.gi(M, 0.0)), _t2])
	if L_Screens.native and J.eq(J.g(L_GameData.S, "mode"), "battle") and o is Dictionary:   # R75: the inspect card's conditions
		o["pills"] = L_Screens.pills(L_UiScreens.stPills(u))
	return o

static func foeUnit(e = null):
	var o = unit(e, "foe")
	var it = L_GameGateRules.intentInfo(e)
	if o is Dictionary: o["intent"] = ({"k": (it.get("k") if it is Dictionary else J.g(it, "k")), "txt": tx((it.get("txt") if it is Dictionary else J.g(it, "txt"))), "tip": tx(((it.get("tip") if it is Dictionary else J.g(it, "tip")) if J.t((it.get("tip") if it is Dictionary else J.g(it, "tip"))) else ""))} if (it is Array or it is Dictionary or (it and it == it)) else null)
	else: J.sk(o, "intent", ({"k": (it.get("k") if it is Dictionary else J.g(it, "k")), "txt": tx((it.get("txt") if it is Dictionary else J.g(it, "txt"))), "tip": tx(((it.get("tip") if it is Dictionary else J.g(it, "tip")) if J.t((it.get("tip") if it is Dictionary else J.g(it, "tip"))) else ""))} if (it is Array or it is Dictionary or (it and it == it)) else null))
	if it is Dictionary and o is Dictionary and o.get("intent") is Dictionary and it.get("tg") != null:   # R71: whom it means to strike
		o["intent"]["tk"] = J.s(L_GameRuns.fxKey(it.get("tg")))
	if o is Dictionary: o["aim"] = (J.s(J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "t")) if (J.t((e.get("it") if e is Dictionary else J.g(e, "it"))) and (J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "t") != null)) else null)
	else: J.sk(o, "aim", (J.s(J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "t")) if (J.t((e.get("it") if e is Dictionary else J.g(e, "it"))) and (J.g((e.get("it") if e is Dictionary else J.g(e, "it")), "t") != null)) else null))
	if o is Dictionary: o["charging"] = (not not J.t((e.get("charging") if e is Dictionary else J.g(e, "charging"))))
	else: J.sk(o, "charging", (not not J.t((e.get("charging") if e is Dictionary else J.g(e, "charging")))))
	if o is Dictionary: o["reach"] = L_GameKits.reachable(e)
	else: J.sk(o, "reach", L_GameKits.reachable(e))
	if o is Dictionary: o["rival"] = (not not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival"))))
	else: J.sk(o, "rival", (not not J.t((e.get("rival") if e is Dictionary else J.g(e, "rival")))))
	if L_Screens.native and o is Dictionary and J.eq(J.g(L_GameData.S, "mode"), "battle"):   # R115: what its next blow deals, shown beside its sign once you know its kind (foeKnow keeps the rest hidden)
		var K = J.fcall(L_GameGateRules.foeKnow, [e])
		if K is Dictionary and K.get("dmg") != null:
			o["dmg"] = J.n(K.get("dmg"))
		elif K is Dictionary and K.get("sig") is Dictionary and J.t(K.sig.get("you")) and (J.t(J.g(e, "charging")) or not J.t(L_GameGateRules.sigCharged(e, J.g(it, "mv")))):   # a great move that lands next, on you
			o["dmg"] = J.n(K.sig.get("you"))
			o["dmg_you"] = true
	if o is Dictionary and e is Dictionary and e.get("boss"):   # R111: a boss in its second phase (or its second rule), for the client's look only
		o["p2"] = J.t(e.get("phase2")) or J.t(e.get("half"))
	return o

static func mainHTML():
	return (L_UiScreens.battleHTML() if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle") else (L_UiScreens.raiseHTML() if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise") else (L_UiScreens.defeatHTML() if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "defeat") else (L_UiScreens.siegeHTML() if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege") else ""))))

static func gates():
	var _f1 = func(d = null, i = null):
		var lock = L_GameAbbey.gateLocked(i)
		var road = (L_GameMap.mapCan(L_GameMap.gateNode(i)) if J.t((not (lock is Array or lock is Dictionary or (lock and lock == lock)))) else (not (lock is Array or lock is Dictionary or (lock and lock == lock))))
		var _t2 = (J.gt((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) if J.t(J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) else J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))
		return {"i": i, "name": (d.get("name") if d is Dictionary else J.g(d, "name")), "blurb": (d.get("blurb") if d is Dictionary else J.g(d, "blurb")), "unlock": J.g(J.gi(L_GameData.RK, i), "unlock"), "locked": lock, "can": ((not not (road is Array or road is Dictionary or (road and road == road))) if J.t(((not (lock is Array or lock is Dictionary or (lock and lock == lock))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)) else ((not (lock is Array or lock is Dictionary or (lock and lock == lock))) if (_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2)) else _t2)), "why": (("Sealed" if J.eq(i, L_GameData.ABBEY) else ("Needs level " + J.s(J.g(J.gi(L_GameData.RK, i), "unlock")))) if (lock is Array or lock is Dictionary or (lock and lock == lock)) else ("No watches left today" if J.le((L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), 0.0) else ("Out of reach today" if not (road is Array or road is Dictionary or (road and road == road)) else "")))}
	return J.mc_map(L_GameData.DUNGEONS, _f1)

## R92: the tier (0-5) of each piece the hero wears, by slot, with its name.
static func hero_gear() -> Dictionary:
	var out := {}
	var S_ = L_GameData.S
	var eq = S_.get("equip") if S_ is Dictionary else null
	if not (eq is Dictionary):
		return out
	for sl in eq:
		var it = eq[sl]
		if it is Dictionary:
			var I = L_GameData.ITEM.get(it.get("id")) if L_GameData.ITEM is Dictionary else null
			if I is Dictionary:
				out[str(sl)] = {"t": int(J.n(I.get("tier", 0.0))), "name": str(tx(I.get("name", ""))), "ic": L_Screens._ic(L_UiPanels.iico(I))}   # R103: its picture too
	return out

## R88: the day's weather and season for the client's sky: the kind, its name and rule, the season, and whether the
## player has met the weather yet (the bell or a faith: wxSeen), and how often a storm strikes.
static func wx_now() -> Dictionary:
	var k := str(L_GameWx.wxNow())
	var W = J.gi(L_GameWx.WEATHER, k)
	var sid = L_GameWx.seasonNow()
	var out := {"k": k, "seen": J.t(L_GameWx.wxSeen()), "every": int(J.n(L_GameWx.WX_STORM_EVERY)), "season": str(sid) if sid != null else ""}
	if W is Dictionary:
		out["name"] = str(tx(W.get("name")))
		out["d"] = str(tx(W.get("d")))
	if sid != null:
		var so = L_GameWx.seasonOf(L_GameData.S.get("day") if L_GameData.S is Dictionary else null)
		if so is Dictionary:
			out["sname"] = str(tx(so.get("name")))
			out["sd"] = str(tx(so.get("d")))
	return out

static func state():
	var P_ = (L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player"))
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var _f1 = func(m = null):
		return unit(m, "ally")
	var o = {"mode": (L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "day": (L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")), "watches": (L_GameData.S.get("watches") if L_GameData.S is Dictionary else J.g(L_GameData.S, "watches")), "gold": J.bor(J.g(L_GameData.S, "gold"), 0.0), "lvl": (P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl")), "xp": (P_.get("xp") if P_ is Dictionary else J.g(P_, "xp")), "need": J.fcall(L_GameData.need, [(P_.get("lvl") if P_ is Dictionary else J.g(P_, "lvl"))]), "hero": unit(P_, "ally"), "army": J.mc_map((L_GameData.S.get("army") if L_GameData.S is Dictionary else J.g(L_GameData.S, "army")), _f1)}
	if o is Dictionary: o["lang"] = (L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang"))
	else: J.sk(o, "lang", (L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")))
	if o is Dictionary: o["tab"] = ((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")) if J.t((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))) else "gates")
	else: J.sk(o, "tab", ((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")) if J.t((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab"))) else "gates"))
	if o is Dictionary: o["music"] = musicInfo()
	else: J.sk(o, "music", musicInfo())
	if (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle")):
		L_Screens.reset()
		if o is Dictionary: o["page"] = page()
		else: J.sk(o, "page", page())
		if o is Dictionary: o["rail"] = rail()
		else: J.sk(o, "rail", rail())
		var scr = L_Screens.data()   # R55: a native screen the page (or, R68, the rail) placed
		if scr != null: o["screens"] = scr
		pass
	if o is Dictionary: o["world"] = world()
	else: J.sk(o, "world", world())
	o["wx"] = wx_now()   # R88: the day's weather and season, for the sky the client draws
	if o.get("hero") is Dictionary:   # R92: what the hero wears, by tier, so the body can show it
		o.hero["gear"] = hero_gear()
	if J.eq(J.g(L_GameData.S, "mode"), "town") and J.s(o.get("tab", "")) == "army":   # R99: the formation board
		o["formation"] = formation()
	o["guide"] = L_GameGuide.state()   # R105: the first hour's card, its pointers and the "New" seals
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"):
		if o is Dictionary: o["gates"] = gates()
		else: J.sk(o, "gates", gates())
		return o
	var h = mainHTML()
	var _f2 = func(b = null):
		return (not J.eq((b.get("a") if b is Dictionary else J.g(b, "a")), "target"))
	if o is Dictionary: o["buttons"] = J.mc_filter(buttons(h), _f2)
	else: J.sk(o, "buttons", J.mc_filter(buttons(h), _f2))
	if L_Screens.native and J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "battle"):
		o["cmdbar"] = L_Screens.cmdbar(o.get("buttons"))   # R58 B: the fight's command bar drawn as tiles
	J.sk_acc(o, "text", J.mc_slice(plain(h), 0.0, 1600.0))
	if (r is Array or r is Dictionary or (r and r == r)):
		var place = ("tower" if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))) else ("rift" if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else ("siege" if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))) else ("trial" if J.t((r.get("trial") if r is Dictionary else J.g(r, "trial"))) else ("site" if J.t((r.get("sv") if r is Dictionary else J.g(r, "sv"))) else "gate")))))
		var _t10 = null
		if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
			_t10 = ("The Hell Tower · Floor " + J.s((r.get("tw") if r is Dictionary else J.g(r, "tw"))))
		else:
			var _t14 = null
			if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))):
				_t14 = ("The Rift · Depth " + J.s((r.get("rift") if r is Dictionary else J.g(r, "rift"))))
			else:
				var _t16 = null
				if J.t((r.get("siege") if r is Dictionary else J.g(r, "siege"))):
					_t16 = ("Siege · Wave " + J.s((J.bor((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0) + 1.0)))
				else:
					var _t17 = J.g((J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di"))) if J.t(J.gi(L_GameData.DUNGEONS, (r.get("di") if r is Dictionary else J.g(r, "di")))) else {}), "name")
					_t16 = (_t17 if (_t17 is Array or _t17 is Dictionary or (_t17 and _t17 == _t17)) else "")
				_t14 = _t16
			_t10 = _t14
		var _f18 = func(e = null):
			return (e.get("boss") if e is Dictionary else J.g(e, "boss"))
		var _f19 = func(x = null):
			return {"m": tx((x.get("m") if x is Dictionary else J.g(x, "m"))), "c": ((x.get("c") if x is Dictionary else J.g(x, "c")) if J.t((x.get("c") if x is Dictionary else J.g(x, "c"))) else "")}
		if o is Dictionary: o["run"] = {"di": J.bor((r.get("di") if r is Dictionary else J.g(r, "di")), 0.0), "place": place, "gate": tx(_t10), "room": J.bor((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0), "rooms": J.bor((r.get("rooms") if r is Dictionary else J.g(r, "rooms")), 0.0), "turn": J.bor((r.get("turn") if r is Dictionary else J.g(r, "turn")), 0.0), "kind": ((r.get("roomKind") if r is Dictionary else J.g(r, "roomKind")) if J.t((r.get("roomKind") if r is Dictionary else J.g(r, "roomKind"))) else "fight"), "tower": J.bor((r.get("tw") if r is Dictionary else J.g(r, "tw")), 0.0), "boss": (not not (J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) and J.mc_some((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f18))), "log": J.mc_map(((r.get("log") if r is Dictionary else J.g(r, "log")) if J.t((r.get("log") if r is Dictionary else J.g(r, "log"))) else []), _f19)}
		else: J.sk(o, "run", {"di": J.bor((r.get("di") if r is Dictionary else J.g(r, "di")), 0.0), "place": place, "gate": tx(_t10), "room": J.bor((r.get("room") if r is Dictionary else J.g(r, "room")), 0.0), "rooms": J.bor((r.get("rooms") if r is Dictionary else J.g(r, "rooms")), 0.0), "turn": J.bor((r.get("turn") if r is Dictionary else J.g(r, "turn")), 0.0), "kind": ((r.get("roomKind") if r is Dictionary else J.g(r, "roomKind")) if J.t((r.get("roomKind") if r is Dictionary else J.g(r, "roomKind"))) else "fight"), "tower": J.bor((r.get("tw") if r is Dictionary else J.g(r, "tw")), 0.0), "boss": (not not (J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) and J.mc_some((r.get("enemies") if r is Dictionary else J.g(r, "enemies")), _f18))), "log": J.mc_map(((r.get("log") if r is Dictionary else J.g(r, "log")) if J.t((r.get("log") if r is Dictionary else J.g(r, "log"))) else []), _f19)})
		if o is Dictionary and o.get("run") is Dictionary:   # R78: what the last room gave, for the spoils flying home
			o["run"]["lastGold"] = J.n(J.g(r, "lastGold")) if J.t(J.g(r, "lastGold")) else 0.0
			o["run"]["lastXp"] = J.n(J.g(r, "lastXp")) if J.t(J.g(r, "lastXp")) else 0.0
		if o is Dictionary: o["foes"] = J.mc_map(((r.get("enemies") if r is Dictionary else J.g(r, "enemies")) if J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) else []), J.fv(foeUnit))
		else: J.sk(o, "foes", J.mc_map(((r.get("enemies") if r is Dictionary else J.g(r, "enemies")) if J.t((r.get("enemies") if r is Dictionary else J.g(r, "enemies"))) else []), J.fv(foeUnit)))
		if o is Dictionary: o["target"] = (J.s((r.get("target") if r is Dictionary else J.g(r, "target"))) if ((r.get("target") if r is Dictionary else J.g(r, "target")) != null) else null)
		else: J.sk(o, "target", (J.s((r.get("target") if r is Dictionary else J.g(r, "target"))) if ((r.get("target") if r is Dictionary else J.g(r, "target")) != null) else null))
		if o is Dictionary: o["fx"] = {}
		else: J.sk(o, "fx", {})
		for k in J.keys(((r.get("fx") if r is Dictionary else J.g(r, "fx")) if J.t((r.get("fx") if r is Dictionary else J.g(r, "fx"))) else {})):
			J.si((o.get("fx") if o is Dictionary else J.g(o, "fx")), k, {"d": n(J.g(J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k), "d")), "h": n(J.g(J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k), "h")), "ty": (J.g(J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k), "ty") if J.t(J.g(J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k), "ty")) else null), "w": (J.g(J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k), "w") if J.t(J.g(J.gi((r.get("fx") if r is Dictionary else J.g(r, "fx")), k), "w")) else null)})
			pass
		if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "raise"):
			var _f20 = func(c = null):
				return {"id": (c.get("id") if c is Dictionary else J.g(c, "id")), "name": (c.get("name") if c is Dictionary else J.g(c, "name")), "base": (c.get("base") if c is Dictionary else J.g(c, "base")), "role": (c.get("role") if c is Dictionary else J.g(c, "role")), "rank": J.bor((c.get("rankI") if c is Dictionary else J.g(c, "rankI")), 0.0), "lvl": J.bor((c.get("lvl") if c is Dictionary else J.g(c, "lvl")), 0.0), "boss": (not not J.t((c.get("boss") if c is Dictionary else J.g(c, "boss")))), "elite": (not not J.t((c.get("elite") if c is Dictionary else J.g(c, "elite")))), "tried": (not not J.t((c.get("tried") if c is Dictionary else J.g(c, "tried")))), "result": ((c.get("result") if c is Dictionary else J.g(c, "result")) if J.t((c.get("result") if c is Dictionary else J.g(c, "result"))) else null), "chance": L_GameRuns.raiseChance(c)}
			if o is Dictionary: o["corpses"] = J.mc_map(((r.get("corpses") if r is Dictionary else J.g(r, "corpses")) if J.t((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))) else []), _f20)
			else: J.sk(o, "corpses", J.mc_map(((r.get("corpses") if r is Dictionary else J.g(r, "corpses")) if J.t((r.get("corpses") if r is Dictionary else J.g(r, "corpses"))) else []), _f20))
			pass
		pass
	return o

static func adopt(g = null):
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["title"] = false
	else: J.sk(L_UiIcons.ui, "title", false)
	for k in J.keys(L_UiIcons.ui):
		if (not (k is String and k == "confirm")):
			J.del(L_UiIcons.ui, k)
			pass
		pass
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["confirm"] = null
	else: J.sk(L_UiIcons.ui, "confirm", null)
	if L_UiIcons.ui is Dictionary: L_UiIcons.ui["tab"] = "gates"
	else: J.sk(L_UiIcons.ui, "tab", "gates")
	return L_GamePlayer.adoptSave(g)

static var _RE0 = J.re("::|:(?!not\\()", "")
static var _RE1 = J.re("[+~]", "")
static var _RE2 = J.re("\\s+", "")
static var _RE3 = J.re("!important\\s*$", "")
static var _RE4 = J.re("\\s*!important\\s*$", "")
static var _RE5 = J.re("^(display|grid-template-columns|flex-direction|flex-wrap|flex|flex-grow|justify-content|grid-column|color|background|background-color|border|border-(top|right|bottom|left)|border-color|border-width|border-style|border-radius|font|font-(size|weight|style|family|variant)|text-transform|text-align|opacity|gap|column-gap|padding|width|height|min-width|max-width|margin-left|visibility|text-decoration|--[\\w-]+)$", "")
static var _RE6 = J.re("^@media", "")
static var _RE7 = J.re("prefers-|pointer|hover|print|orientation|aspect", "")
static var _RE8 = J.re("^(\\*|[a-zA-Z][\\w-]*)", "")
static var _RE9 = J.re("[A-Za-z]", "")
static var _RE10 = J.re("\\s$", "")
static var _RE11 = J.re("file|hidden|checkbox|radio", "")
static var _RE12 = J.re("\\sreadonly", "")
static var _RE13 = J.re("\\/\\s*$", "")
static var _RE14 = J.re("aria-hidden=\"true\"", "")
static var _RE15 = J.re("class=\"[^\"]*\\b(sr-only|vh)\\b", "")
static var _RE16 = J.re("^h[1-5]$", "")
static var _RE17 = J.re("\\b(win-h|group-h|rub|sect-h|card-h)\\b", "")
static var _RE18 = J.re("role=\"button\"", "")
static var _RE19 = J.re("\\sdisabled(\\s|=|$)", "")
static var _RE20 = J.re("aria-(pressed|selected)=\"true\"", "")
static var _RE21 = J.re("\\bprimary\\b", "")
static var _RE22 = J.re("role=\"tab\"", "")
static var _RE23 = J.re("\\sselected", "")
static var _RE24 = J.re("\\bfill\\b", "")
static var _RE25 = J.re("width:\\s*([\\d.]+)%", "")
static var _RE26 = J.re("\\bfill\\s+(\\w+)", "")
static var _RE27 = J.re("color-mix\\(", "")
static var _RE28 = J.re("color-mix\\(\\s*in\\s+\\w+\\s*,\\s*((?:[^(),]|\\([^()]*\\))+?)\\s*(?:([\\d.]+)%)?\\s*,\\s*((?:[^(),]|\\([^()]*\\))+?)\\s*(?:([\\d.]+)%)?\\s*\\)", "")
static var _RE29 = J.re("gradient\\(", "")
static var _RE30 = J.re("^url\\(", "")
static var _RE31 = J.re("gradient\\(|url\\(", "")
static var _RE32 = J.re("url\\(", "")
static var _RE33 = J.re("#([0-9a-f]{3,8})\\b", "i")
static var _RE34 = J.re("rgba?\\(\\s*([\\d.]+)[\\s,]+([\\d.]+)[\\s,]+([\\d.]+)(?:\\s*[,/]\\s*([\\d.]+%?))?\\s*\\)", "i")
static var _RE35 = J.re("%$", "")
static var _RE36 = J.re("^[a-z]+$", "i")
static var _RE37 = J.re("(?:^|\\s)([\\d.]+)(px|em|rem|%)(?:\\/[\\d.]+\\w*)?\\s+(.*)$", "")
static var _RE38 = J.re("(?:^|\\s)(bold|[1-9]00)(?=\\s)", "")
static var _RE39 = J.re("(^|\\s)italic\\s", "")
static var _RE40 = J.re("^([\\d.]+)(px|em|rem|%)$", "")
static var _RE41 = J.re("smaller|small", "")
static var _RE42 = J.re("larger", "")
static var _RE43 = J.re("Cinzel", "")
static var _RE44 = J.re("Garamond", "")
static var _RE45 = J.re("^h[1-6]$", "")
static var _RE46 = J.re("small-caps", "")
static var _RE47 = J.re("^currentcolor$", "i")
static var _RE48 = J.re("^none", "")
static var _RE49 = J.re("^(none|0)\\b", "")
static var _RE50 = J.re("([\\d.]+)px", "")
static var _RE51 = J.re("currentcolor", "i")
static var _RE52 = J.re("50%|999", "")
static var _RE53 = J.re("^([\\d.]+)(px|em)$", "")
static var _RE54 = J.re("^flex|inline-flex", "")
static var _RE55 = J.re("column", "")
static var _RE56 = J.re("^wrap", "")
static var _RE57 = J.re("grid", "")
static var _RE58 = J.re("^[1-9]", "")
static var _RE59 = J.re("^auto", "")
static var _RE60 = J.re("-1|span\\s*[2-9]", "")
static var _RE61 = J.re("underline", "")
static var _RE62 = J.re("^\\s+", "")
static var _RE63 = J.re("\\s+$", "")
static var _RE64 = J.re("^\\s", "")
static var _RE65 = J.re("xmlns=", "")
static var _RE66 = J.re("\\sfill=\"", "")
static var _RE67 = J.re("(<svg[^>]*?)\\swidth=\"[^\"]*\"", "")
static var _RE68 = J.re("(<svg[^>]*?)\\sheight=\"[^\"]*\"", "")
static var _RE69 = J.re("^(b|i|em|strong|u|small)$", "")
static var _RE70 = J.re("100%", "")
static var _RE71 = J.re("flex|grid", "")
static var _RE72 = J.re("^(block|flex|grid|list-item|table)", "")
static var _RE73 = J.re("^inline", "")
static var _RE74 = J.re("^(win-h|group-h|rub|sect-h|card-h)$", "")
static var _RE75 = J.re("flex", "")
static var _RE76 = J.re("repeat\\(\\s*auto-(?:fill|fit)\\s*,\\s*minmax\\(\\s*([\\d.]+)px", "")
static var _RE77 = J.re("^repeat\\(\\s*(\\d+)\\s*,", "")
static var _RE78 = J.re("fr|minmax\\([^,]*,\\s*[\\d.]*fr", "")
static var _RE79 = J.re("^[\\d.]+px$", "")
static var _RE80 = J.re("space-between|flex-end|end", "")
static var _RE81 = J.re("between", "")
static var _RE82 = J.re("center", "")
static var _RE83 = J.re("\\s", "")
static var _RE84 = J.re("<svg[^>]*?style=\"color:([^;\"]+)[^\"]*\"[^>]*>([\\s\\S]*)<\\/svg>", "")
static var _RE85 = J.re("^#[0-9a-f]{3,6}$", "i")
static var _RE86 = J.re("^<svg class=\"([^\"]*)\"", "")
static var _RE87 = J.re("viewBox=", "")
static var _RE88 = J.re("<use\\b|url\\(#|<svg[\\s\\S]*<svg", "")
static var _RE89 = J.re("\\swidth=\"([\\d.]+)\"", "")
static var _RE90 = J.re("^<span class=\"([^\"]*)\"", "")
static var _RE91 = J.re("\\bsg-(\\w+)", "")
static var _RE92 = J.re("\\bt(\\d)\\b", "")
static var _RE93 = J.re("\\br(\\d)\\b", "")
