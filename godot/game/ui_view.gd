# Translated from src/ui-view.js (phase 7, R47-R52); the source since the cut-over (R53).
class_name L_UiView
extends RefCounted

static var TR_MEMO = null
static var TR_NUM_W = null
static var TR_TEN_W = null

static func _top():
	TR_MEMO = J.new_obj("Map", [])
	TR_NUM_W = ["sıfır", "bir", "iki", "üç", "dört", "beş", "altı", "yedi", "sekiz", "dokuz"]
	TR_TEN_W = ["", "on", "yirmi", "otuz", "kırk", "elli", "altmış", "yetmiş", "seksen", "doksan"]

static func trCore(t = null):
	var nums = []
	var _f1 = func(m = null):
		J.mc_push(nums, m)
		return "#"
	var key = J.mc_replace(t, J.re("\\d+(?:[.,]\\d+)?", "g"), _f1)
	var v = J.mc_get(L_Tr.TR_DICT, key)
	var low = false
	if ((v == null) and J.mc_test(_RE0, key)):
		v = J.mc_get(L_Tr.TR_DICT, (J.mc_toUpperCase((key[0] if key is Array and key.size() > 0 else J.gi(key, 0.0))) + J.s(J.mc_slice(key, 1.0))))
		low = (v != null)
		pass
	if (v == null):
		return null
	v = trFill(key, v, nums)
	return ((J.mc_toLocaleLowerCase((v[0] if v is Array and v.size() > 0 else J.gi(v, 0.0)), "tr") + J.s(J.mc_slice(v, 1.0))) if (low is Array or low is Dictionary or (low and low == low)) else v)

static func trFill(key = null, v = null, nums = null):
	var _f1 = func(m = null):
		return ("p" if J.t((m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))) else "n")
	var kk = J.mc_map(J.concat_all([J.to_array(J.mc_matchAll(key, J.re("#(%?)", "g")))]), _f1)
	var _f2 = func(m_1 = null):
		return ("p" if J.t((m_1[1] if m_1 is Array and m_1.size() > 1 else J.gi(m_1, 1.0))) else "n")
	var vk = J.mc_map(J.concat_all([J.to_array(J.mc_matchAll(v, J.re("(%?)#", "g")))]), _f2)
	if ((not J.eq((float(kk.size()) if kk is Array else J.length_(kk)), (float(vk.size()) if vk is Array else J.length_(vk)))) or J.eq(J.mc_join(kk, ""), J.mc_join(vk, ""))):
		var i = [null]
		i[0] = 0.0
		var _f3 = func():
			var _t4 = J.n(i[0])
			i[0] = _t4 + 1.0
			return J.gi(nums, _t4)
		return J.mc_replace(v, J.re("#", "g"), _f3)
	var q = {"p": [], "n": []}
	var _f5 = func(k = null, i_1 = null):
		return J.mc_push(J.gi(q, k), J.gi(nums, i_1))
	J.mc_forEach(kk, _f5)
	var _f6 = func(k_1 = null):
		return (k_1 is String and k_1 == "p")
	if (not J.eq(J.length_((q.get("p") if q is Dictionary else J.g(q, "p"))), J.length_(J.mc_filter(vk, _f6)))):
		var i_2 = [null]
		i_2[0] = 0.0
		var _f7 = func():
			var _t8 = J.n(i_2[0])
			i_2[0] = _t8 + 1.0
			return J.gi(nums, _t8)
		return J.mc_replace(v, J.re("#", "g"), _f7)
	var j = [null]
	j[0] = 0.0
	var _f9 = func():
		var _t10 = J.n(j[0])
		j[0] = _t10 + 1.0
		return J.mc_shift(J.gi(q, J.gi(vk, _t10)))
	return J.mc_replace(v, J.re("#", "g"), _f9)

static func phoneW():
	return (J.le(J.get_global("innerWidth"), 600.0) if J.t(J.eq(J.typeof_global("innerWidth"), "number")) else J.eq(J.typeof_global("innerWidth"), "number"))

static var _DOTS := RegEx.create_from_string("(?<![.])[.][.](?![.])")

static func trText(s = null):
	if (not (s is Array or s is Dictionary or (s and s == s)) or not J.mc_test(_RE1, s)):
		return s
	var hit_ = J.mc_get(TR_MEMO, s)
	if (hit_ != null):
		return hit_
	var v = trSuffix(trText1(s))
	if v is String and v.contains(".."):
		v = _DOTS.sub(v, ".", true)   # a Turkish line that ends in a full stop where the English one already had one ("bekliyor..")
	if J.gt((TR_MEMO.get("size") if TR_MEMO is Dictionary else J.g(TR_MEMO, "size")), 20000.0):
		J.mc_clear(TR_MEMO)
		pass
	J.mc_set(TR_MEMO, s, v)
	return v

static func trNumWord(d = null):
	var f = J.mc_match(J.s(d), _RE2)
	var n = (J.n((f[1] if f is Array and f.size() > 1 else J.gi(f, 1.0))) if (f is Array or f is Dictionary or (f and f == f)) else J.parse_int(J.s(d), 10.0))
	if not J.is_finite_(n):
		return null
	if (n is float and n == 0.0):
		return "sıfır"
	if J.t(J.mod(n, 10.0)):
		return J.gi(TR_NUM_W, J.mod(n, 10.0))
	if J.t(J.mod(n, 100.0)):
		return J.gi(TR_TEN_W, J.div(J.mod(n, 100.0), 10.0))
	if J.t(J.mod(n, 1000.0)):
		return "yüz"
	if J.t(J.mod(n, 1000000.0)):
		return "bin"
	return "milyon"

static func trEnding(w = null, suf = null, pc_ = null):
	var fam = {"i": 1.0, "si": 1.0, "in": 1.0, "nin": 1.0, "ini": 1.0, "sini": 1.0, "ine": 1.0, "sine": 1.0, "inde": 1.0, "sinde": 1.0, "inden": 1.0, "sinden": 1.0, "iyle": 1.0, "siyle": 1.0, "e": 1.0, "ye": 1.0, "yi": 1.0, "de": 1.0, "den": 1.0, "lik": 1.0, "dir": 1.0}
	var c = J.mc_replace(J.mc_replace(J.mc_replace(J.mc_replace(suf, J.re("[ıuü]", "g"), "i"), J.re("a", "g"), "e"), J.re("t(?=e)", "g"), "d"), _RE3, "d")
	if J.mc_startsWith(c, "ti"):
		c = ("d" + J.s(J.mc_slice(c, 1.0)))
		pass
	if not J.t(J.gi(fam, c)):
		return null
	c = J.mc_replace(J.mc_replace(J.mc_replace(c, _RE4, ""), _RE5, ""), _RE6, "")
	var vs = J.mc_match(w, J.re("[aeıioöuü]", "g"))
	var lv = J.gi(vs, ((float(vs.size()) if vs is Array else J.length_(vs)) - 1.0))
	var vowelEnd = J.mc_test(_RE7, w)
	var hard = J.mc_test(_RE8, w)
	var H = J.gi({"e": "i", "i": "i", "a": "ı", "ı": "ı", "o": "u", "u": "u", "ö": "ü", "ü": "ü"}, lv)
	var A_ = ("e" if J.mc_test(_RE9, lv) else "a")
	var D_ = ("t" if (hard is Array or hard is Dictionary or (hard and hard == hard)) else "d")
	var poss = ((("s" + J.s(H)) if (vowelEnd is Array or vowelEnd is Dictionary or (vowelEnd and vowelEnd == vowelEnd)) else H) if (pc_ is Array or pc_ is Dictionary or (pc_ and pc_ == pc_)) else (("y" + J.s(H)) if (vowelEnd is Array or vowelEnd is Dictionary or (vowelEnd and vowelEnd == vowelEnd)) else H))
	var _sw1 = c
	var _m2 = false
	while true:
		if not _m2 and (_sw1 is String and _sw1 == "i"):
			_m2 = true
		if _m2:
			return poss
		if not _m2 and (_sw1 is String and _sw1 == "in"):
			_m2 = true
		if _m2:
			return ((("n" + J.s(H)) + "n") if (vowelEnd is Array or vowelEnd is Dictionary or (vowelEnd and vowelEnd == vowelEnd)) else (J.s(H) + "n"))
		if not _m2 and (_sw1 is String and _sw1 == "ini"):
			_m2 = true
		if _m2:
			return ((J.s(poss) + "n") + J.s(H))
		if not _m2 and (_sw1 is String and _sw1 == "ine"):
			_m2 = true
		if _m2:
			return ((J.s(poss) + "n") + J.s(A_))
		if not _m2 and (_sw1 is String and _sw1 == "inde"):
			_m2 = true
		if _m2:
			return ((J.s(poss) + "nd") + J.s(A_))
		if not _m2 and (_sw1 is String and _sw1 == "inden"):
			_m2 = true
		if _m2:
			return (((J.s(poss) + "nd") + J.s(A_)) + "n")
		if not _m2 and (_sw1 is String and _sw1 == "iyle"):
			_m2 = true
		if _m2:
			return ((J.s(poss) + "yl") + J.s(A_))
		if not _m2 and (_sw1 is String and _sw1 == "e"):
			_m2 = true
		if _m2:
			return (("y" if (vowelEnd is Array or vowelEnd is Dictionary or (vowelEnd and vowelEnd == vowelEnd)) else "") + J.s(A_))
		if not _m2 and (_sw1 is String and _sw1 == "de"):
			_m2 = true
		if _m2:
			return J.add(D_, A_)
		if not _m2 and (_sw1 is String and _sw1 == "den"):
			_m2 = true
		if _m2:
			return (J.s(J.add(D_, A_)) + "n")
		if not _m2 and (_sw1 is String and _sw1 == "lik"):
			_m2 = true
		if _m2:
			return (("l" + J.s(H)) + "k")
		if not _m2 and (_sw1 is String and _sw1 == "dir"):
			_m2 = true
		if _m2:
			return (J.s(J.add(D_, H)) + "r")
		break
	return null

static func trSuffix(v = null):
	var _f1 = func(m = null, p = null, d = null, suf = null):
		var w = trNumWord(d)
		var e = (trEnding(w, suf, (not not (p is Array or p is Dictionary or (p and p == p)))) if (w is Array or w is Dictionary or (w and w == w)) else w)
		return (((J.s(J.add(p, d)) + "'") + J.s(e)) if (e is Array or e is Dictionary or (e and e == e)) else m)
	return (v if ((not J.eq(J.typeof_(v), "string")) or (J.mc_indexOf(v, "'") < 0.0)) else J.mc_replace(v, J.re("(%?)(?<![A-Za-z\\d.,])(\\d+(?:[.,]\\d+)?)'([a-zçğıöşü]+)", "g"), _f1))

# R54: the fixed text each TR_RX pattern starts and ends with ("^Clear the (.+)$" starts "Clear the "), so trText1
# tries a pattern only on a text that has both; a pattern with a top-level "|" or flags gets none.
static var _tr_fx: Array = []
static var _tr_fx_of = null
static var _TR_LIT := true   # off only to check that the plain-words test changes no translation
const _RX_META := "\\.^$|?*+()[]{}"
static func _tr_fix() -> Array:
	if is_same(_tr_fx_of, L_Tr.TR_RX) and _tr_fx.size() == L_Tr.TR_RX.size(): return _tr_fx
	_tr_fx = []
	for e in L_Tr.TR_RX:
		var src: String = e[0].source if e is Array and e[0] is J.JRe else ""
		var pre := ""
		var suf := ""
		if src != "" and e[0].flags == "" and not _top_bar(src):
			if src.begins_with("^"):
				var i := 1
				while i < src.length() and not _RX_META.contains(src[i]): i += 1
				pre = src.substr(1, i - 1)
				if i < src.length() and "?*+{".contains(src[i]): pre = pre.substr(0, pre.length() - 1)   # its last letter is optional
			if src.ends_with("$") and not src.ends_with("\\$"):
				var j := src.length() - 2
				while j >= 0 and not _RX_META.contains(src[j]): j -= 1
				suf = src.substr(j + 1, src.length() - 2 - j)
				if j >= 0 and src[j] == "\\" and suf != "": suf = suf.substr(1)   # an escaped letter: leave it to the regex
		_tr_fx.append([pre, suf, _rx_lit(src) if src != "" and e[0].flags == "" and not _top_bar(src) else ""])
	_tr_fx_of = L_Tr.TR_RX
	return _tr_fx

static func _rx_lit(src: String) -> String:   # the longest run of plain letters every match must hold (outside groups and classes)
	var best := ""
	var cur := ""
	var d := 0
	var i := 0
	while i < src.length():
		var c := src[i]
		if c == "\\":
			cur = ""; i += 2; continue
		if c == "[":
			cur = ""
			i += 1
			while i < src.length() and src[i] != "]":
				i += 2 if src[i] == "\\" else 1
			i += 1
			continue
		if c == "(": d += 1; cur = ""
		elif c == ")": d -= 1; cur = ""
		elif "?*+{".contains(c):
			if cur != "": cur = cur.substr(0, cur.length() - 1)   # its last letter may be missing
			if cur.length() > best.length(): best = cur
			cur = ""
			if c == "{":
				while i < src.length() and src[i] != "}": i += 1
		elif _RX_META.contains(c): cur = ""
		elif d == 0:
			cur += c
			var nx := src[i + 1] if i + 1 < src.length() else ""
			if not ("?*+{".contains(nx) and nx != "") and cur.length() > best.length(): best = cur
		i += 1
	return best if best.length() >= 3 else ""

static func _top_bar(src: String) -> bool:   # a "|" outside every group
	var d := 0
	var i := 0
	while i < src.length():
		var c := src[i]
		if c == "\\": i += 2; continue
		if c == "(": d += 1
		elif c == ")": d -= 1
		elif c == "|" and d == 0: return true
		i += 1
	return false

static func trText1(s = null):
	var m = J.mc_match(s, _RE10)
	var pre = (m[1] if m is Array and m.size() > 1 else J.gi(m, 1.0))
	var core = (m[2] if m is Array and m.size() > 2 else J.gi(m, 2.0))
	var post = (m[3] if m is Array and m.size() > 3 else J.gi(m, 3.0))
	if not (core is Array or core is Dictionary or (core and core == core)):
		return s
	if J.s(pre) + J.s(post) != "":
		var whole = trCore(s)   # an entry that keeps its sign or its full stop: "+#% from the pack", "Nothing to load."
		if whole != null: return whole
	var v = trCore(core)
	if ((v == null) and J.mc_test(_RE11, core)):
		var _f1 = func(_x = null, a = null, b = null):
			return ((("(" + J.s(trCore(a))) + ((", " + J.s(trCore("gear-bearer"))) if (b is Array or b is Dictionary or (b and b == b)) else "")) + ")")
		var r2 = J.mc_replace(core, J.re("\\((vanguard|striker|mender|reaper)(, gear-bearer)?\\)", "g"), _f1)
		if (not J.eq(r2, core)):
			v = r2
			pass
		pass
	if v == null and core is String and (core.contains(". ") or (core.contains(": ") and core.length() > 60)):   # sentences the dictionary all knows, before a wide pattern swallows several of them
		var known := []
		for p in core.split(". "):
			var w = trCore(p)
			var at: int = p.find(": ")
			if w == null and at > 0:   # "Empowered: Its first 2 kills..."
				var l_ = trCore(p.left(at))
				var r_ = trCore(p.substr(at + 2))
				if l_ != null and r_ != null: w = J.s(l_) + ": " + J.s(r_)
			if w == null:
				known.clear()
				break
			known.append(J.s(w))
		if not known.is_empty(): v = ". ".join(known)
	if (v == null):
		var fx := _tr_fix()
		var ci: String = J.s(core)
		var ix := -1
		for _it2 in J.iter(L_Tr.TR_RX):
			ix += 1
			var fi: Array = fx[ix]
			if not ci.begins_with(fi[0]) or not ci.ends_with(fi[1]): continue   # its fixed start or end is not there
			if _TR_LIT and fi[2] != "" and not ci.contains(fi[2]): continue   # nor the plain words in its middle
			var re = (_it2[0] if _it2 is Array and _it2.size() > 0 else J.gi(_it2, 0.0))
			var rep = (_it2[1] if _it2 is Array and _it2.size() > 1 else J.gi(_it2, 1.0))
			var g = J.mc_match(core, re)
			if ((g is Array or g is Dictionary or (g and g == g)) and J.eq(J.typeof_(rep), "function")):
				var r = J.fcall(rep, [g])
				if (r != null):
					v = r
					break
					pass
				continue
				pass
			if (g is Array or g is Dictionary or (g and g == g)):
				var _f3 = func(_x_1 = null, n = null):
					return trText((J.gi(g, J.n(n)) if J.t(J.gi(g, J.n(n))) else ""))
				var _f4 = func(_x_2 = null, n_1 = null):
					return (J.gi(g, J.n(n_1)) if J.t(J.gi(g, J.n(n_1))) else "")
				v = J.mc_replace(J.mc_replace(rep, J.re("\\{t(\\d)\\}", "g"), _f3), J.re("\\$(\\d)", "g"), _f4)
				break
				pass
			pass
		pass
	if (v == null):
		var i = J.mc_indexOf(core, ": ")
		if (J.gt(i, 0.0) and J.lt(i, 40.0)):
			var b_1 = J.mc_slice(core, J.add(i, 2.0))
			var tb = trCore(b_1)
			if ((tb == null) and J.mc_includes(b_1, ". ")):
				var t = trText(b_1)
				if (not J.eq(t, b_1)):
					tb = t
					pass
				pass
			if (tb != null):
				v = ((J.s(trText(J.mc_slice(core, 0.0, i))) + ": ") + J.s(tb))
				pass
			pass
		pass
	if ((v == null) and J.mc_includes(core, ". ")):
		var P_ = J.mc_split(core, ". ")
		var out = []
		var changed = false
		var i_1 = 0.0
		var _first5 = true
		while true:
			_first5 = false
			if not (J.lt(i_1, (float(P_.size()) if P_ is Array else J.length_(P_)))):
				break
			var hit_ = null
			var j = (float(P_.size()) if P_ is Array else J.length_(P_))
			var _first6 = true
			while true:
				if not _first6:
					j = J.n(j) + -1.0
					pass
				_first6 = false
				if not (J.gt(j, i_1)):
					break
				hit_ = trCore(J.mc_join(J.mc_slice(P_, i_1, j), ". "))
				if (hit_ != null):
					break
					pass
				pass
			if (hit_ != null):
				J.mc_push(out, hit_)
				changed = true
				i_1 = j
				pass
			else:
				var t_1 = trText(J.gi(P_, i_1))
				if (not J.eq(t_1, J.gi(P_, i_1))):
					changed = true
					pass
				J.mc_push(out, t_1)
				i_1 = J.n(i_1) + 1.0
				pass
			pass
		if (changed is Array or changed is Dictionary or (changed and changed == changed)):
			v = J.mc_join(out, ". ")
			pass
		pass
	if (v == null):
		for sep in J.iter([" · ", "; ", ", ", ": "]):
			if not J.mc_includes(core, sep):
				continue
				pass
			var parts = _whole_parens(J.mc_split(core, sep), sep)
			if parts.size() < 2:   # every cut fell inside brackets: the line is one piece
				continue
			var _f7 = func(x_3 = null):
				return trText(x_3)
			var out_1 = J.mc_map(parts, _f7)
			var _f8 = func(x_4 = null, i_2 = null):
				return (not J.eq(x_4, J.gi(parts, i_2)))
			if J.mc_some(out_1, _f8):
				v = J.mc_join(out_1, sep)
				break
				pass
			pass
		pass
	if (v == null):
		var k = J.mc_match(core, _RE12)
		if (k is Array or k is Dictionary or (k and k == k)):
			var _t9 = trCore(("# " + J.s((k[2] if k is Array and k.size() > 2 else J.gi(k, 2.0)))))
			var r_1 = (_t9 if (_t9 is Array or _t9 is Dictionary or (_t9 and _t9 == _t9)) else trCore((k[2] if k is Array and k.size() > 2 else J.gi(k, 2.0))))
			if (r_1 != null):
				var num := J.s(k[1])
				if num.ends_with("%") and not J.s(r_1).begins_with(num):   # "+20% ATK": Turkish puts the sign before the number
					num = "%" + num.left(-1) if num.left(1).is_valid_int() else num.left(1) + "%" + num.substr(1, num.length() - 2)
					return J.s(pre) + num + " " + J.s(r_1) + J.s(post)
				v = (r_1 if J.mc_startsWith(r_1, (k[1] if k is Array and k.size() > 1 else J.gi(k, 1.0))) else ((J.s((k[1] if k is Array and k.size() > 1 else J.gi(k, 1.0))) + " ") + J.s(r_1)))
				pass
			pass
		pass
	if v is String and pre is String and pre != "" and pre.right(1) in ["+", "-", "−"] and core is String and core.left(1).is_valid_int():   # Turkish may open with the place ("Batık Kripta'da %10 hasar"): the sign stays on its number
		var at := _NUM_AT.search(v)
		if at != null and at.get_start(1) > 0:
			v = v.insert(at.get_start(1), pre.right(1))
			pre = pre.left(-1)
	return (s if (v == null) else J.add(J.add(pre, v), post))

static func _whole_parens(parts: Array, sep: String) -> Array:   # "Grave-bound (raised in the Warren, its body clean), Vicious": a list, not cut inside its brackets
	var out := []
	for p in parts:
		if not out.is_empty() and out[-1].count("(") > out[-1].count(")"): out[-1] += sep + p
		else: out.append(p)
	return out if out.is_empty() or out[-1].count("(") <= out[-1].count(")") else parts   # a bracket that never closes: cut as before

static func trDom(root = null):
	if (((not J.eq((L_Scenes.VIEW.get("lang") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "lang")), "tr")) or not (root is Array or root is Dictionary or (root and root == root))) or (not J.eq(J.typeof_(J.g(J.builtin("document"), "createTreeWalker")), "function"))):
		return null
	var w = J.call_static("document", "createTreeWalker", [root, 4.0])
	var n = null
	while true:
		var _t2 = J.mcall(w, "nextNode", [])
		n = _t2
		if not ((_t2 is Array or _t2 is Dictionary or (_t2 and _t2 == _t2))):
			break
		var v = (n.get("nodeValue") if n is Dictionary else J.g(n, "nodeValue"))
		if J.mc_test(_RE1, v):
			var t = trText(v)
			if (not J.eq(t, v)):
				if n is Dictionary: n["nodeValue"] = t
				else: J.sk(n, "nodeValue", t)
				pass
			pass
		pass
	var _f3 = func(el = null):
		for a in J.iter(["title", "aria-label", "placeholder"]):
			var v_1 = J.mcall(el, "getAttribute", [a])
			if (v_1 is Array or v_1 is Dictionary or (v_1 and v_1 == v_1)):
				var t_1 = trText(v_1)
				if (not J.eq(t_1, v_1)):
					J.mcall(el, "setAttribute", [a, t_1])
					pass
				pass
			pass
	J.mc_forEach(J.mcall(root, "querySelectorAll", ["[title],[aria-label],[placeholder]"]), _f3)

static func saveView():
	var _xs1 = J.exc_save()
	J.call_static("localStorage", "setItem", ["lotd-view", J.call_static("JSON", "stringify", [L_Scenes.VIEW])])
	pass
	if J.exc != null:
		var _e = J.exc_take()
		pass
	J.exc_restore(_xs1)

static func applyView():
	var c = J.g(J.g(J.builtin("document"), "body"), "classList")
	J.mcall(c, "toggle", ["compact", J.eq((L_Scenes.VIEW.get("size") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "size")), (-1.0))])
	J.mcall(c, "toggle", ["ts1", J.eq((L_Scenes.VIEW.get("size") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "size")), 1.0)])
	J.mcall(c, "toggle", ["ts2", J.eq((L_Scenes.VIEW.get("size") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "size")), 2.0)])
	J.mcall(c, "toggle", ["ts3", J.eq((L_Scenes.VIEW.get("size") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "size")), 3.0)])
	J.mcall(c, "toggle", ["calm", (L_Scenes.VIEW.get("calm") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "calm"))])
	J.mcall(c, "toggle", ["hc", (L_Scenes.VIEW.get("hc") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "hc"))])
	J.mcall(c, "toggle", ["nobg", (L_Scenes.VIEW.get("nobg") if L_Scenes.VIEW is Dictionary else J.g(L_Scenes.VIEW, "nobg"))])
	J.mcall(c, "toggle", ["lite", L_Scenes.fxLight()])

static func downloadSave():
	var _xs1 = J.exc_save()
	var code = L_GamePlayer.exportCode()
	pass
	if J.exc == null:
		if not (code is Array or code is Dictionary or (code and code == code)):
			return false
		pass
		if J.exc == null:
			var url = J.call_static("URL", "createObjectURL", [J.new_obj("Blob", [[code], {"type": "text/plain"}])])
			var a = J.call_static("document", "createElement", ["a"])
			pass
			if J.exc == null:
				if a is Dictionary: a["href"] = url
				else: J.sk(a, "href", url)
				pass
				if J.exc == null:
					if a is Dictionary: a["download"] = (((("ledger-of-the-dead-day" + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + "-lv") + J.s(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"))) + ".txt")
					else: J.sk(a, "download", (((("ledger-of-the-dead-day" + J.s((L_GameData.S.get("day") if L_GameData.S is Dictionary else J.g(L_GameData.S, "day")))) + "-lv") + J.s(J.g((L_GameData.S.get("player") if L_GameData.S is Dictionary else J.g(L_GameData.S, "player")), "lvl"))) + ".txt"))
					pass
					if J.exc == null:
						J.mcall(J.g(J.builtin("document"), "body"), "appendChild", [a])
						pass
						if J.exc == null:
							J.mcall(a, "click", [])
							pass
							if J.exc == null:
								J.mcall(a, "remove", [])
								pass
								if J.exc == null:
									var _f2 = func():
										return J.call_static("URL", "revokeObjectURL", [url])
									J.fcall(J.get_global("setTimeout"), [_f2, 2000.0])
									pass
									if J.exc == null:
										return true
	if J.exc != null:
		var _e = J.exc_take()
		return false
	J.exc_restore(_xs1)

static func importText(txt = null):
	txt = J.mc_trim(J.s((txt if (txt is Array or txt is Dictionary or (txt and txt == txt)) else "")))
	if J.eq(J.mc_indexOf(txt, L_GamePlayer.CODE_TAG), 0.0):
		return L_GamePlayer.importCode(txt)
	var _xs1 = J.exc_save()
	return L_GamePlayer.adoptSave(J.call_static("JSON", "parse", [txt]))

static var _RE0 = J.re("^[a-z]", "")
static var _RE1 = J.re("[A-Za-z]", "")
static var _RE2 = J.re("[.,](\\d+)$", "")
static var _RE3 = J.re("^d(?=ir$)", "")
static var _RE4 = J.re("^s(?=i)", "")
static var _RE5 = J.re("^n(?=in$)", "")
static var _RE6 = J.re("^y(?=[ei]$)", "")
static var _RE7 = J.re("[aeıioöuü]$", "")
static var _RE8 = J.re("[çfhkpsştç]$", "")
static var _RE9 = J.re("[eiöü]", "")
static var _RE10 = J.re("^([\\s·.,:;+\\-−–“]*)([\\s\\S]*?)([\\s·.,:;!?\\-–”]*)$", "")
static var _NUM_AT := RegEx.create_from_string("(?:^|\\s)(%?\\d)")
static var _RE11 = J.re("\\((vanguard|striker|mender|reaper)", "")
static var _RE12 = J.re("^([+-]?\\d+(?:[.,]\\d+)*%?) (.+)$", "")
