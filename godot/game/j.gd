# The runtime of the GDScript rules: JavaScript's semantics for the code translated from the old JavaScript game (one
# class per former source file, godot/game/*.gd; R54 rewrites it into plain GDScript system by system). Values are JavaScript's, held as Godot's: undefined and null are both null, every
# number is a float, strings are String, arrays Array, objects Dictionary (keys always String, kept in JavaScript's
# order), functions Callable. Set, Map, RegExp and Date are small classes below. The browser the rules lean on
# (document, window, localStorage) is the same small fake browser the Node tests use (tests/load-game.js).
# Hand-written: unlike the generated files, edit this one.
class_name J
extends RefCounted

const NA = "\u0001na"   # an argument that was not passed (where JavaScript tells it from undefined)

class JGetter:   # a property read through a function (get x(){}, Object.defineProperty), and maybe written through one
	var f: Callable
	var s = null   # the setter, if any
	func _init(fn: Callable, setter = null) -> void:
		f = fn
		s = setter

class JSet:
	var d := {}
	func _init(items = null) -> void:
		if items != null:
			for v in J.to_array(items): d[J._mk(v)] = v

class JMap:
	var d := {}
	func _init(items = null) -> void:
		if items != null:
			for e in J.to_array(items): d[J._mk(J.gi(e, 0.0))] = [J.gi(e, 0.0), J.gi(e, 1.0)]

class JRe:
	var rx: RegEx
	var source := ""
	var flags := ""
	var global := false
	var sticky := false
	var last := 0
	func _init(r: RegEx, src: String, fl: String) -> void:
		rx = r; source = src; flags = fl; global = fl.contains("g"); sticky = fl.contains("y")

class JDate:
	var t := 0.0
	func _init(ms: float) -> void: t = ms

# ------------------------------------------------------------------ the clock, the dice, the fake browser
static var now_ms := -1.0          # Date.now(): fixed by the harness (seed command); -1 = the real clock
static var lcg := 1                # Math.random's state (the bridge's seed command: the same dice in every engine)
static var store := {}             # localStorage
static var timers := 0             # how many setTimeout calls there were: their callbacks never run (as the rules host between presses), so they are not kept
static var _B := {}                # builtins by name
static var GLOB := {}              # window: the page's own globals (names the translation could not place)
static var warned := {}

static func _lcg_next(_a = null) -> float:
	lcg = (lcg * 1664525 + 1013904223) & 0xFFFFFFFF
	return float(lcg) / 4294967296.0

static func seed_dice(n_: int) -> void:
	lcg = n_ & 0xFFFFFFFF
	if lcg == 0: lcg = 1
	_boot()
	_B["Math"]["random"] = J._lcg_next

static func clock(_a = null) -> float:
	return now_ms if now_ms >= 0.0 else floor(Time.get_unix_time_from_system() * 1000.0)

# exceptions, emulated (GDScript has none): throw records the value and returns; a try block stops once one is pending
static var exc = null
static func throw_(v = null) -> void:
	if exc == null: exc = v if v != null else "undefined"
static func exc_save() -> Variant:
	var x = exc
	exc = null
	return x
static func exc_take() -> Variant:
	var x = exc
	exc = null
	return x
static func exc_restore(x = null) -> void:
	if exc == null and x != null: exc = x

static func fv(f) -> Variant:   # a function used as a value (not called): typed loosely, so truthiness checks compile
	return f

static func warn(what: String) -> void:
	if warned.has(what): return
	warned[what] = true
	var st := get_stack()
	var where := []
	for fr in st:
		if str(fr.source).ends_with("j.gd"): continue
		where.append(str(fr.source).get_file() + ":" + str(fr.line) + " " + str(fr.function))
		if where.size() >= 3: break
	printerr("J: " + what + "  <- " + ", ".join(where))

static func _noop(_a = null, _b = null, _c = null, _d = null) -> Variant: return null
static func _zero(_a = null, _b = null, _c = null) -> float: return 0.0
static func _null_fn(_a = null, _b = null) -> Variant: return null
static func _empty_list(_a = null) -> Array: return []
static func _set_timeout(_f = null, _ms = null, _a = null) -> float:
	timers += 1
	return float(timers)

static func _ls_get(k = null) -> Variant: return store.get(s(k))
static func _ls_set(k = null, v = null) -> Variant:
	store[s(k)] = s(v)
	return null
static func _ls_remove(k = null) -> Variant:
	store.erase(s(k))
	return null
static func _ls_clear() -> Variant:
	store.clear()
	return null
static func _ls_key(i = null) -> Variant:
	var ks := store.keys()
	var n__ := int(J.n(i))
	return ks[n__] if n__ >= 0 and n__ < ks.size() else null
static func _ls_len() -> float: return float(store.size())

static var classes := {}
static func _cl_toggle(c = null, v = null) -> Variant:
	var on: bool = (not classes.has(c)) if v == null else t(v)
	if on: classes[c] = true
	else: classes.erase(c)
	return on
static func _cl_contains(c = null) -> bool: return classes.has(c)
static func _cl_add(c = null) -> Variant:
	classes[c] = true
	return null
static func _cl_remove(c = null) -> Variant:
	classes.erase(c)
	return null
static var app := {}
static func _by_id(id = null) -> Variant:
	if id == "app": return app
	if id == "embers": return {}
	return null
static func _match_media(_q = null) -> Dictionary: return {"matches": true}
static func _create_element(tag = null) -> Dictionary:   # a page element nobody shows (the rules make a few for the browser)
	return {"tagName": s(tag).to_upper(), "style": {}, "dataset": {}, "appendChild": J._noop, "setAttribute": J._noop, "remove": J._noop,
		"classList": {"add": J._noop, "remove": J._noop, "toggle": J._noop, "contains": J._noop}}
static func _console(a = null, b = null, c = null, d = null) -> Variant:
	var parts := []
	for x in [a, b, c, d]:
		if x != null: parts.append(s(x))
	printerr(" ".join(parts))
	return null

# addEventListener, kept as tests/load-game.js keeps it: document's by type, window's as "w:" + type (the tests fire them)
static var _listeners := {}

## At exit: the page's globals and listeners hold functions that hold their own scripts, so nothing would free them
## (the engine then lists those scripts as leaked). The rules can't be used after this.
static func release() -> void:
	GLOB.clear()
	_listeners.clear()

static func _doc_listen(t__ = null, f = null, _o = null) -> Variant:
	var k := s(t__)
	if not _listeners.has(k): _listeners[k] = []
	_listeners[k].append(f)
	return null
static func _win_listen(t___ = null, f = null, _o = null) -> Variant:
	return _doc_listen("w:" + s(t___), f)

static func _boot() -> void:
	if not _B.is_empty(): return
	var listeners := _listeners
	app = {"innerHTML": "", "querySelector": J._null_fn, "querySelectorAll": J._empty_list}
	GLOB = {"innerWidth": 1200.0, "innerHeight": 800.0, "devicePixelRatio": 1.0, "requestAnimationFrame": J._zero,
		"matchMedia": J._match_media, "setTimeout": J._set_timeout, "clearTimeout": J._noop, "addEventListener": J._win_listen,
		"__listeners": listeners, "__css": L_PageCss.CSS}
	_B = {
		"Math": {"__name": "Math", "random": J._lcg_next, "round": J.m_round, "floor": J.m_floor, "ceil": J.m_ceil, "abs": J.m_abs,
			"max": J.m_max_a, "min": J.m_min_a, "pow": J.m_pow, "sqrt": J.m_sqrt, "sign": J.m_sign, "trunc": J.m_trunc,
			"log": J.m_log, "exp": J.m_exp, "sin": J.m_sin, "cos": J.m_cos, "imul": J.m_imul, "PI": PI},
		"JSON": {"__name": "JSON", "stringify": J.json_stringify, "parse": J.json_parse},
		"Object": {"__name": "Object", "keys": J.keys, "values": J.obj_values, "entries": J.obj_entries, "assign": J.obj_assign,
			"fromEntries": J.obj_from_entries, "defineProperty": J.obj_define, "create": J.obj_create, "freeze": J.ident},
		"Array": {"__name": "Array", "isArray": J.is_array, "from": J.array_from},
		"Number": {"__name": "Number", "__call": J.n, "isInteger": J.is_integer, "isFinite": J.num_is_finite, "isNaN": J.num_is_nan,
			"parseFloat": J.parse_float, "parseInt": J.parse_int, "MAX_SAFE_INTEGER": 9007199254740991.0, "EPSILON": 2.220446049250313e-16},
		"String": {"__name": "String", "__call": J.s, "fromCharCode": J.from_char_code},
		"Boolean": {"__name": "Boolean", "__call": J.t},
		"Date": {"__name": "Date", "now": J.clock},
		"performance": {"now": J.clock},
		"console": {"log": J._console, "info": J._console, "warn": J._console, "error": J._console},
		"localStorage": {"getItem": J._ls_get, "setItem": J._ls_set, "removeItem": J._ls_remove, "clear": J._ls_clear, "key": J._ls_key,
			"length": JGetter.new(J._ls_len)},
		"document": {"body": {"classList": {"toggle": J._cl_toggle, "contains": J._cl_contains, "add": J._cl_add, "remove": J._cl_remove},
			"insertAdjacentHTML": J._noop}, "activeElement": null, "getElementById": J._by_id, "addEventListener": J._doc_listen,
			"execCommand": J._noop, "createElement": J._create_element, "head": {"appendChild": J._noop}},
		"navigator": {},
		"URL": {"createObjectURL": J._noop, "revokeObjectURL": J._noop},
		"Set": {"__name": "Set"}, "Map": {"__name": "Map"}, "RegExp": {"__name": "RegExp"}, "Error": {"__name": "Error"},
		"WeakMap": {"__name": "Map"},
	}
	GLOB["window"] = GLOB
	GLOB["document"] = _B["document"]
	GLOB["localStorage"] = _B["localStorage"]
	_B["window"] = GLOB
	_B["globalThis"] = GLOB

static func builtin(name: String) -> Variant:
	_boot()
	return _B.get(name)

static func get_global(name: String) -> Variant:
	_boot()
	return GLOB.get(name)

static func set_global(name: String, v) -> void:
	_boot()
	GLOB[name] = v

static func typeof_global(name: String) -> String:
	_boot()
	if _B.has(name): return typeof_(_B[name])
	return typeof_(GLOB.get(name))

static func call_static(ob: String, m: String, args: Array) -> Variant:
	_boot()
	var o = _B.get(ob)
	if o == null: return null
	if ob == "Object" and m == "assign":
		var target = args[0] if args.size() > 0 else {}
		for src in args.slice(1): obj_assign(target, src)
		return target
	var f = o.get(m)
	if f == null:
		warn("no " + ob + "." + m)
		return null
	return fcall(f, args)

static func ident(x = null) -> Variant: return x

# ------------------------------------------------------------------ conversions
static func t(v) -> bool:   # JavaScript truthiness
	if v == null: return false
	var ty := typeof(v)
	if ty == TYPE_BOOL: return v
	if ty == TYPE_FLOAT: return v != 0.0 and v == v
	if ty == TYPE_STRING: return v != ""
	if ty == TYPE_INT: return v != 0
	return true

static func s(v) -> String:   # String(v)
	var _mv2 := typeof(v)
	if _mv2 == TYPE_STRING: return v
	elif _mv2 == TYPE_FLOAT: return num_s(v)
	elif _mv2 == TYPE_INT: return str(v)
	elif _mv2 == TYPE_NIL: return "undefined"
	elif _mv2 == TYPE_BOOL: return "true" if v else "false"
	elif _mv2 == TYPE_ARRAY: return mc_join(v)
	elif _mv2 == TYPE_DICTIONARY: return "[object Object]"
	elif _mv2 == TYPE_CALLABLE: return "function"
	elif _mv2 == TYPE_STRING_NAME: return String(v)
	elif _mv2 == TYPE_OBJECT:
		if v is JRe: return "/" + v.source + "/" + v.flags
		if v is JDate: return "Date"
		return "[object Object]"
	return str(v)

static func num_s(x: float) -> String:   # Number.prototype.toString(): the shortest string that reads back the same
	if x == floor(x) and absf(x) < 1e18: return str(int(x))
	if is_nan(x): return "NaN"
	if is_inf(x): return "Infinity" if x > 0 else "-Infinity"
	var r := String.num_scientific(x)
	if r.contains("e"):   # JavaScript: 1e-7, 1.5e+21
		var parts := r.split("e")
		var ex := int(parts[1])
		if absf(x) >= 1e21 or ex < -6: return parts[0] + "e" + ("+" if ex > 0 else "-") + str(absi(ex))
		return _plain(x)
	return r

static func _plain(x: float) -> String:
	for d in range(1, 21):
		var r := String.num(x, d)
		if r.to_float() == x: return r
	return String.num(x, 20)

static func n(v = null) -> float:   # Number(v)
	var _mv3 := typeof(v)
	if _mv3 == TYPE_FLOAT: return v
	elif _mv3 == TYPE_INT: return float(v)
	elif _mv3 == TYPE_BOOL: return 1.0 if v else 0.0
	elif _mv3 == TYPE_NIL: return NAN
	elif _mv3 == TYPE_STRING: return _str_num(v)
	elif _mv3 == TYPE_ARRAY:
		if v.is_empty(): return 0.0
		if v.size() == 1: return n(s(v[0]) if v[0] != null else "")
		return NAN
	elif _mv3 == TYPE_OBJECT:
		if v is JDate: return v.t
	return NAN

static func _str_num(x: String) -> float:
	var q := x.strip_edges()
	if q == "": return 0.0
	if q.is_valid_float(): return dec(q)
	if q.begins_with("0x") or q.begins_with("0X"):
		return float(q.substr(2).hex_to_int()) if q.substr(2).is_valid_hex_number() else NAN
	if q == "Infinity" or q == "+Infinity": return INF
	if q == "-Infinity": return -INF
	return NAN

# Godot reads decimals up to an ulp off ("99.99859474575437" gives ...436). JavaScript writes every number in the
# shortest form that reads back exactly, so the right double is the neighbour that writes back as the same text.
static func dec(q: String) -> float:
	var v := q.to_float()
	if not (q.contains(".") or q.contains("e") or q.contains("E")) or num_s(v) == q: return v
	var b := PackedByteArray()
	b.resize(8)
	b.encode_double(0, v)
	var bits := b.decode_s64(0)
	for d in [1, -1, 2, -2]:
		b.encode_s64(0, bits + d)
		var c := b.decode_double(0)
		if num_s(c) == q: return c
	return v

static func key(k) -> String:   # a property key
	if typeof(k) == TYPE_STRING: return k
	return s(k)

static func typeof_(v) -> String:
	var _mv4 := typeof(v)
	if _mv4 == TYPE_NIL: return "undefined"
	elif _mv4 == TYPE_BOOL: return "boolean"
	elif _mv4 == TYPE_FLOAT or _mv4 == TYPE_INT: return "number"
	elif _mv4 == TYPE_STRING or _mv4 == TYPE_STRING_NAME: return "string"
	elif _mv4 == TYPE_CALLABLE: return "function"
	elif _mv4 == TYPE_DICTIONARY:
		return "function" if v.has("__call") else "object"
	return "object"

# ------------------------------------------------------------------ operators
static func add(a, b) -> Variant:
	var ta := typeof(a)
	var tb := typeof(b)
	if (ta == TYPE_FLOAT or ta == TYPE_INT) and (tb == TYPE_FLOAT or tb == TYPE_INT): return float(a) + float(b)
	if ta == TYPE_STRING and tb == TYPE_STRING: return a + b
	if ta == TYPE_STRING or tb == TYPE_STRING or ta == TYPE_ARRAY or tb == TYPE_ARRAY or ta == TYPE_DICTIONARY or tb == TYPE_DICTIONARY:
		return s(a) + s(b)
	return n(a) + n(b)

static func eq(a, b) -> bool:   # ===
	var ta := typeof(a)
	var tb := typeof(b)
	if ta == tb:
		if ta == TYPE_ARRAY or ta == TYPE_DICTIONARY: return is_same(a, b)
		return a == b
	if (ta == TYPE_FLOAT and tb == TYPE_INT) or (ta == TYPE_INT and tb == TYPE_FLOAT): return float(a) == float(b)
	return false

static func leq(a, b) -> bool:   # ==
	if a == null or b == null: return a == null and b == null
	var ta := typeof(a)
	var tb := typeof(b)
	if ta == tb or ta == TYPE_ARRAY or tb == TYPE_ARRAY or ta == TYPE_DICTIONARY or tb == TYPE_DICTIONARY or ta == TYPE_OBJECT or tb == TYPE_OBJECT:
		return eq(a, b)
	return n(a) == n(b)

static func _cmp_prim(a, b) -> int:   # -2: incomparable (NaN)
	if typeof(a) == TYPE_STRING and typeof(b) == TYPE_STRING:
		return -1 if a < b else (1 if a > b else 0)
	var x := n(a if typeof(a) != TYPE_ARRAY else s(a))
	var y := n(b if typeof(b) != TYPE_ARRAY else s(b))
	if is_nan(x) or is_nan(y): return -2
	return -1 if x < y else (1 if x > y else 0)

static func lt(a, b) -> bool: return _cmp_prim(a, b) == -1
static func gt(a, b) -> bool: return _cmp_prim(a, b) == 1
static func le(a, b) -> bool:
	var c := _cmp_prim(a, b)
	return c == -1 or c == 0
static func ge(a, b) -> bool:
	var c := _cmp_prim(a, b)
	return c == 1 or c == 0

static func div(a: float, b: float) -> float:
	if b == 0.0 and (a == 0.0 or is_nan(a)): return NAN
	return a / b

static func mod(a, b) -> float:
	var x := n(a)
	var y := n(b)
	if y == 0.0 or is_nan(x) or is_nan(y) or is_inf(x): return NAN
	if is_inf(y): return x
	return fmod(x, y)

static func i32(v) -> int:
	var x := n(v) if typeof(v) != TYPE_FLOAT else float(v)
	if is_nan(x) or is_inf(x): return 0
	var i := int(x) if absf(x) < 9.2e18 else int(fmod(x, 4294967296.0))
	i = i & 0xFFFFFFFF
	if i >= 0x80000000: i -= 0x100000000
	return i

static func u32(v) -> int: return i32(v) & 0xFFFFFFFF

static func bor(a, b) -> float: return float(i32(i32(a) | i32(b)))
static func band(a, b) -> float: return float(i32(i32(a) & i32(b)))
static func bxor(a, b) -> float: return float(i32(i32(a) ^ i32(b)))
static func bnot(a) -> float: return float(i32(~i32(a)))
static func shl(a, b) -> float: return float(i32((i32(a) << (u32(b) & 31)) & 0xFFFFFFFF))
static func shr(a, b) -> float: return float(i32(a) >> (u32(b) & 31))
static func ushr(a, b) -> float: return float(u32(a) >> (u32(b) & 31))

# ------------------------------------------------------------------ Math
static func m_abs(x = null) -> float: return absf(n(x))
static func m_floor(x = null) -> float: return floor(n(x))
static func m_ceil(x = null) -> float: return ceil(n(x))
static func m_round(x = null) -> float:
	var v := n(x)
	if is_nan(v) or is_inf(v): return v
	return floor(v + 0.5)
static func m_trunc(x = null) -> float:
	var v := n(x)
	return floor(v) if v >= 0 else ceil(v)
static func m_sign(x = null) -> float:
	var v := n(x)
	if is_nan(v): return NAN
	return 1.0 if v > 0 else (-1.0 if v < 0 else v)
static func m_max_v(a: Array) -> float:
	var r := -INF
	for x in a:
		var v := n(x)
		if is_nan(v): return NAN
		if v > r: r = v
	return r
static func m_min_v(a: Array) -> float:
	var r := INF
	for x in a:
		var v := n(x)
		if is_nan(v): return NAN
		if v < r: r = v
	return r
static func m_max_a(a = NA, b = NA, c = NA, d = NA, e = NA, f = NA) -> float: return m_max_v(_args([a, b, c, d, e, f]))
static func m_min_a(a = NA, b = NA, c = NA, d = NA, e = NA, f = NA) -> float: return m_min_v(_args([a, b, c, d, e, f]))
static func m_pow(a = null, b = null) -> float:
	var x := n(a)
	var y := n(b)
	if is_nan(y): return NAN
	if y == 0.0: return 1.0
	return pow(x, y)
static func m_sqrt(x = null) -> float:
	var v := n(x)
	return sqrt(v) if v >= 0 else NAN
static func m_random() -> float:
	_boot()
	var v = fcall(_B["Math"]["random"], [])
	if typeof(v) == TYPE_FLOAT: return v
	return 0.0 if v == null else n(v)   # a stub that returns null: null * 100 is 0 in JavaScript
static func m_sin(x = null) -> float: return sin(n(x))
static func m_cos(x = null) -> float: return cos(n(x))
static func m_tan(x = null) -> float: return tan(n(x))
static func m_atan(x = null) -> float: return atan(n(x))
static func m_atan2(a = null, b = null) -> float: return atan2(n(a), n(b))
static func m_exp(x = null) -> float: return exp(n(x))
static func m_log(x = null) -> float:
	var v := n(x)
	if v < 0: return NAN
	return log(v) if v > 0 else -INF
static func m_log2(x = null) -> float: return m_log(x) / log(2.0)
static func m_log10(x = null) -> float: return m_log(x) / log(10.0)
static func m_cbrt(x = null) -> float:
	var v := n(x)
	return -pow(-v, 1.0 / 3.0) if v < 0 else pow(v, 1.0 / 3.0)
static func m_hypot(a = null, b = null, c = null) -> float: return sqrt(n(a) * n(a) + n(b) * n(b) + (n(c) * n(c) if c != null else 0.0))
static func m_imul(a = null, b = null) -> float:
	var x := u32(a)
	var y := u32(b)
	var lo := ((x & 0xFFFF) * y) & 0xFFFFFFFF
	var hi := ((((x >> 16) & 0xFFFF) * y) & 0xFFFF) << 16
	return float(i32((lo + hi) & 0xFFFFFFFF))

# ------------------------------------------------------------------ properties
static func g(o, k: String) -> Variant:   # o.k
	var _mv5 := typeof(o)
	if _mv5 == TYPE_DICTIONARY:
		var v = o.get(k)
		if typeof(v) == TYPE_OBJECT and v is JGetter: return v.f.call()
		return v
	elif _mv5 == TYPE_ARRAY or _mv5 == TYPE_STRING:
		if k == "length": return float(o.length() if typeof(o) == TYPE_STRING else o.size())
		if k.is_valid_int(): return gi(o, k.to_float())
		return null
	elif _mv5 == TYPE_OBJECT: return _obj_get(o, k)
	elif _mv5 == TYPE_CALLABLE:
		if k == "name": return o.get_method()
	return null

static func _obj_get(o, k: String) -> Variant:
	if o is JSet or o is JMap:
		if k == "size": return float(o.d.size())
	elif o is JRe:
		var _mv6 = k
		if _mv6 == "lastIndex": return float(o.last)
		elif _mv6 == "source": return o.source
		elif _mv6 == "flags": return o.flags
		elif _mv6 == "global": return o.global
	return null

static func gi(o, k) -> Variant:   # o[k]
	var _mv7 := typeof(o)
	if _mv7 == TYPE_ARRAY:
		var tk := typeof(k)
		if tk == TYPE_FLOAT or tk == TYPE_INT:
			var i := int(k)
			if i >= 0 and i < o.size() and i == k: return o[i]
			return null
		if tk == TYPE_STRING:
			if k == "length": return float(o.size())
			if k.is_valid_int(): return gi(o, k.to_float())
		return null
	elif _mv7 == TYPE_DICTIONARY:
		var v = o.get(k if typeof(k) == TYPE_STRING else key(k))
		if typeof(v) == TYPE_OBJECT and v is JGetter: return v.f.call()
		return v
	elif _mv7 == TYPE_STRING:
		var tk := typeof(k)
		if tk == TYPE_FLOAT or tk == TYPE_INT:
			var i := int(k)
			if i >= 0 and i < o.length() and i == k: return o[i]
			return null
		return g(o, key(k))
	elif _mv7 == TYPE_OBJECT: return _obj_get(o, key(k))
	return null

static func sk_acc(o, k: String, v) -> Variant:   # o.k = v for a name some object reads through a getter: its setter, if it has one
	if typeof(o) == TYPE_DICTIONARY:
		var cur = o.get(k)
		if typeof(cur) == TYPE_OBJECT and cur is JGetter:
			if cur.s != null: cur.s.call(v)
			return v
	return sk(o, k, v)

static func sk(o, k: String, v) -> Variant:   # o.k = v
	var _mv8 := typeof(o)
	if _mv8 == TYPE_DICTIONARY:
		o[k] = v
	elif _mv8 == TYPE_ARRAY:
		if k == "length": set_len(o, v)
		elif k.is_valid_int(): si(o, k.to_float(), v)
	elif _mv8 == TYPE_OBJECT:
		if o is JRe and k == "lastIndex": o.last = int(n(v))
	elif _mv8 == TYPE_NIL:
		warn("set ." + k + " on undefined")
	return v

static func si(o, k, v) -> Variant:   # o[k] = v
	var _mv9 := typeof(o)
	if _mv9 == TYPE_ARRAY:
		var tk := typeof(k)
		if tk == TYPE_FLOAT or tk == TYPE_INT:
			var i := int(k)
			if i < 0 or i != k: return v
			if i >= o.size(): o.resize(i + 1)
			o[i] = v
			return v
		if tk == TYPE_STRING:
			if k == "length": set_len(o, v)
			elif k.is_valid_int(): si(o, k.to_float(), v)
	elif _mv9 == TYPE_DICTIONARY:
		o[k if typeof(k) == TYPE_STRING else key(k)] = v
	elif _mv9 == TYPE_OBJECT:
		sk(o, key(k), v)
	elif _mv9 == TYPE_NIL:
		warn("set [" + key(k) + "] on undefined")
	return v

static func set_len(o, v) -> Variant:
	if typeof(o) == TYPE_ARRAY: o.resize(int(n(v)))
	return v

static func length_(o) -> Variant:
	var _mv10 := typeof(o)
	if _mv10 == TYPE_ARRAY: return float(o.size())
	elif _mv10 == TYPE_STRING: return float(o.length())
	elif _mv10 == TYPE_DICTIONARY: return g(o, "length")
	elif _mv10 == TYPE_CALLABLE: return float(o.get_argument_count())
	return null

static func del(o, k) -> bool:
	var _mv11 := typeof(o)
	if _mv11 == TYPE_DICTIONARY: o.erase(key(k))
	elif _mv11 == TYPE_ARRAY:
		var i := int(n(k))
		if i >= 0 and i < o.size(): o[i] = null
	return true

static func has_key(o, k) -> bool:   # k in o
	var _mv12 := typeof(o)
	if _mv12 == TYPE_DICTIONARY: return o.has(key(k))
	elif _mv12 == TYPE_ARRAY:
		if typeof(k) == TYPE_STRING and k == "length": return true
		var i := n(k)
		return i >= 0 and i < o.size() and i == floor(i)
	elif _mv12 == TYPE_OBJECT:
		return _obj_get(o, key(k)) != null
	return false

static func getter(f) -> JGetter: return JGetter.new(f)

static func instance_of(a, b) -> bool:
	if typeof(b) != TYPE_DICTIONARY: return false
	var _mv13 = b.get("__name", "")
	if _mv13 == "Array": return typeof(a) == TYPE_ARRAY
	elif _mv13 == "Object": return typeof(a) == TYPE_DICTIONARY or typeof(a) == TYPE_ARRAY or typeof(a) == TYPE_OBJECT
	elif _mv13 == "Set": return typeof(a) == TYPE_OBJECT and a is JSet
	elif _mv13 == "Map": return typeof(a) == TYPE_OBJECT and a is JMap
	elif _mv13 == "RegExp": return typeof(a) == TYPE_OBJECT and a is JRe
	elif _mv13 == "Date": return typeof(a) == TYPE_OBJECT and a is JDate
	elif _mv13 == "Error": return typeof(a) == TYPE_DICTIONARY and a.has("__error")
	return false

static func _mk(v) -> Variant:   # a Set/Map key (SameValueZero: every number a float)
	if typeof(v) == TYPE_INT: return float(v)
	return v

# ------------------------------------------------------------------ objects
static func keys(o = null) -> Array:   # Object.keys and for..in, in JavaScript's order
	var _mv14 := typeof(o)
	if _mv14 == TYPE_DICTIONARY:
		var ks: Array = o.keys()
		var ints := []
		for k in ks:
			if _is_index(k): ints.append(k)
		if ints.is_empty(): return ks
		ints.sort_custom(func(a, b): return a.to_int() < b.to_int())
		var rest := []
		for k in ks:
			if not _is_index(k): rest.append(k)
		return ints + rest
	elif _mv14 == TYPE_ARRAY:
		var r := []
		for i in o.size(): r.append(str(i))
		return r
	elif _mv14 == TYPE_STRING:
		var r := []
		for i in o.length(): r.append(str(i))
		return r
	return []

static func _is_index(k: String) -> bool:
	if k.is_empty() or k.length() > 9: return false
	var c := k.unicode_at(0)
	if c < 48 or c > 57: return false
	return k.is_valid_int() and (k == "0" or c != 48)

static func obj_values(o = null) -> Array:
	if typeof(o) == TYPE_ARRAY: return o.duplicate()
	var r := []
	for k in keys(o): r.append(gi(o, k))
	return r

static func obj_entries(o = null) -> Array:
	var r := []
	for k in keys(o): r.append([k, gi(o, k)])
	return r

static func obj_assign(target = null, a = NA, b = NA, c = NA, d = NA, e = NA, f = NA) -> Variant:
	for src in [a, b, c, d, e, f]:
		if typeof(src) == TYPE_STRING and src == NA: break
		if typeof(src) == TYPE_DICTIONARY:
			for k in src: si(target, k, gi(src, k))
		elif typeof(src) == TYPE_ARRAY:
			for i in src.size(): si(target, str(i), src[i])
	return target

static func obj_from_entries(list = null) -> Dictionary:
	var r := {}
	for e in to_array(list): r[key(gi(e, 0.0))] = gi(e, 1.0)
	return r

static func obj_define(o = null, k = null, desc = null) -> Variant:
	if typeof(desc) == TYPE_DICTIONARY and typeof(o) == TYPE_DICTIONARY:
		if desc.get("get") != null: o[key(k)] = JGetter.new(_fn(desc["get"]), _fn(desc["set"]) if desc.get("set") != null else null)
		else: o[key(k)] = desc.get("value")
	return o

static func obj_create(proto = null, _p = null) -> Dictionary:   # the prototype's properties, copied (read as inherited ones)
	return proto.duplicate() if typeof(proto) == TYPE_DICTIONARY else {}

static func obj_spread(parts: Array) -> Dictionary:
	var r := {}
	for p in parts:
		var _mv15 := typeof(p)
		if _mv15 == TYPE_DICTIONARY:
			for k in p: r[k] = gi(p, k)
		elif _mv15 == TYPE_ARRAY:
			for i in p.size(): r[str(i)] = p[i]
		elif _mv15 == TYPE_STRING:
			for i in p.length(): r[str(i)] = p[i]
	return r

static func omit(o, taken: Array) -> Dictionary:
	var r := {}
	if typeof(o) == TYPE_DICTIONARY:
		for k in o:
			if not taken.has(k): r[k] = gi(o, k)
	return r

static func to_object(x = null) -> Variant: return {} if x == null else x

# ------------------------------------------------------------------ arrays and iteration
static func is_array(x = null) -> bool: return typeof(x) == TYPE_ARRAY

static func to_array(x) -> Array:   # what [...x] spreads
	var _mv16 := typeof(x)
	if _mv16 == TYPE_ARRAY: return x
	elif _mv16 == TYPE_STRING:
		var r := []
		for c in x: r.append(c)
		return r
	elif _mv16 == TYPE_OBJECT:
		if x is JSet: return x.d.values()
		if x is JMap: return x.d.values().map(func(e): return [e[0], e[1]])
	elif _mv16 == TYPE_NIL:
		warn("spread of undefined")
	return []

static func iter(x) -> Array:   # for..of
	if typeof(x) == TYPE_ARRAY: return x
	return to_array(x)

static func concat_all(groups: Array) -> Array:
	var r := []
	for gr in groups: r.append_array(gr)
	return r

static func array_from(x = null, f = null) -> Array:
	var r: Array
	if typeof(x) == TYPE_DICTIONARY:
		r = []
		r.resize(maxi(0, int(n(g(x, "length")))))
	elif typeof(x) == TYPE_ARRAY: r = x.duplicate()
	else: r = to_array(x).duplicate()
	if f == null: return r
	var c := _argc(f)
	var fn := _fn(f)
	for i in r.size(): r[i] = _cb(fn, c, r[i], i, null)
	return r

static func new_array(a = NA, b = NA, c = NA, d = NA, e = NA, f = NA, g_ = NA, h = NA) -> Array:
	var items := _args([a, b, c, d, e, f, g_, h])
	if items.size() == 1 and (typeof(items[0]) == TYPE_FLOAT or typeof(items[0]) == TYPE_INT):
		var r := []
		r.resize(int(items[0]))
		return r
	return items

static func rest_args(a: Array) -> Array:
	var r := a.duplicate()
	while not r.is_empty() and r.back() == null: r.pop_back()
	return r

static func spread_arg(a: Array) -> Variant: return a[0] if a.size() > 0 else null

static func slice(o, i) -> Variant: return mc_slice(o, i)

static func _args(list: Array) -> Array:   # the arguments passed, up to the first NA
	var r := []
	for x in list:
		if typeof(x) == TYPE_STRING and x == NA: break
		r.append(x)
	return r

static func _na(x) -> bool: return typeof(x) == TYPE_STRING and x == NA

# ------------------------------------------------------------------ calls
static func _fn(f) -> Callable:
	var _mv17 := typeof(f)
	if _mv17 == TYPE_CALLABLE: return f
	elif _mv17 == TYPE_DICTIONARY:
		var c = f.get("__call")
		if typeof(c) == TYPE_CALLABLE: return c
	return Callable()

static func _argc(f) -> int:
	var c := _fn(f)
	if not c.is_valid(): return 0
	return c.get_argument_count()

static func _cb(f: Callable, c: int, a, i, arr) -> Variant:   # a callback with as many arguments as it takes
	var _mv18 = c
	if _mv18 == 0: return f.call()
	elif _mv18 == 1: return f.call(a)
	elif _mv18 == 2: return f.call(a, float(i))
	else: return f.call(a, float(i), arr)

static func fcall(f, args: Array) -> Variant:   # f(...args)
	var c := _fn(f)
	if not c.is_valid():
		warn("call of a non-function: " + typeof_(f))
		return null
	var k := c.get_argument_count()
	if args.size() > k: return c.callv(args.slice(0, k))
	return c.callv(args)

static func apply(f, args) -> Variant: return fcall(f, to_array(args))

static func new_call(f, args: Array) -> Variant: return fcall(f, args)

static var _MT := {}
static func _methods() -> Dictionary:
	if _MT.is_empty():
		_MT = {"map": J.mc_map, "filter": J.mc_filter, "forEach": J.mc_forEach, "push": J.mc_push, "join": J.mc_join,
			"includes": J.mc_includes, "slice": J.mc_slice, "find": J.mc_find, "some": J.mc_some, "every": J.mc_every,
			"indexOf": J.mc_indexOf, "reduce": J.mc_reduce, "concat": J.mc_concat, "sort": J.mc_sort, "unshift": J.mc_unshift,
			"splice": J.mc_splice, "shift": J.mc_shift, "pop": J.mc_pop, "findIndex": J.mc_findIndex, "keys": J.mc_keys,
			"values": J.mc_values, "replace": J.mc_replace, "split": J.mc_split, "startsWith": J.mc_startsWith,
			"endsWith": J.mc_endsWith, "toFixed": J.mc_toFixed, "trim": J.mc_trim, "toUpperCase": J.mc_toUpperCase,
			"toLowerCase": J.mc_toLowerCase, "has": J.mc_has, "add": J.mc_add, "get": J.mc_get, "set": J.mc_set,
			"delete": J.mc_delete, "test": J.mc_test, "padStart": J.mc_padStart, "padEnd": J.mc_padEnd, "repeat": J.mc_repeat,
			"charAt": J.mc_charAt, "charCodeAt": J.mc_charCodeAt, "toLocaleString": J.mc_toLocaleString,
			"toString": J.mc_toString, "lastIndexOf": J.mc_lastIndexOf, "reverse": J.mc_reverse, "fill": J.mc_fill,
			"flatMap": J.mc_flatMap, "match": J.mc_match, "localeCompare": J.mc_localeCompare, "substring": J.mc_substring,
			"substr": J.mc_substr, "entries": J.mc_entries, "toLocaleLowerCase": J.mc_toLocaleLowerCase, "toLocaleUpperCase": J.mc_toLocaleUpperCase, "clear": J.mc_clear,
			"replaceAll": J.mc_replaceAll, "exec": J.mc_exec, "matchAll": J.mc_matchAll, "search": J.mc_search, "flat": J.mc_flat,
			"trimStart": J.mc_trimStart, "trimEnd": J.mc_trimEnd, "at": J.mc_at, "findLast": J.mc_findLast,
			"toUpperCaseFirst": J.mc_toUpperCase, "codePointAt": J.mc_charCodeAt, "normalize": J.ident,
			"getTime": J.mc_getTime, "toISOString": J.mc_toISOString, "valueOf": J.ident}
	return _MT

static func mcall(o, m: String, args: Array) -> Variant:   # o.m(...args)
	var _mv19 := typeof(o)
	if _mv19 == TYPE_DICTIONARY:
		var fd = gi(o, m)
		if fd != null: return fcall(fd, args)
		if m == "hasOwnProperty": return o.has(key(args[0] if args.size() > 0 else null))
		if m == "toString": return "[object Object]"
		warn("no method " + m + " on an object")
		return null
	elif _mv19 == TYPE_CALLABLE:
		match m:
			"call": return fcall(o, args.slice(1))
			"apply": return fcall(o, to_array(args[1]) if args.size() > 1 and args[1] != null else [])
			"bind":
				var pre := args.slice(1)
				return func(a = NA, b = NA, c = NA, d = NA, e = NA, f = NA): return J.fcall(o, pre + J._args([a, b, c, d, e, f]))
	elif _mv19 == TYPE_NIL:
		warn("method " + m + " of undefined")
		return null
	if typeof(o) == TYPE_ARRAY and m.is_valid_int():   # a function held in an array: x[2]()
		return fcall(gi(o, m), args)
	if typeof(o) == TYPE_ARRAY and args.size() > 6:   # long argument lists
		var _mv20 = m
		if _mv20 == "push":
			o.append_array(args)
			return float(o.size())
		elif _mv20 == "unshift":
			for i in range(args.size() - 1, -1, -1): o.push_front(args[i])
			return float(o.size())
		elif _mv20 == "concat":
			var r: Array = o.duplicate()
			for x in args:
				if typeof(x) == TYPE_ARRAY: r.append_array(x)
				else: r.append(x)
			return r
	var t_: Dictionary = _methods()
	var fm = t_.get(m)
	if fm == null:
		warn("no method " + m + " on " + typeof_(o))
		return null
	return fm.callv([o] + args)

static func _dcall(o, m: String, args: Array) -> Variant:   # a method J has a helper for, on an object holding a function
	return mcall(o, m, _args(args)) if typeof(o) != TYPE_ARRAY and typeof(o) != TYPE_STRING else null

# ------------------------------------------------------------------ array and string methods
static func mc_map(o, f = null, _x = NA) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "map", [f])
	var fn := _fn(f)
	var c := fn.get_argument_count()
	var r := []
	r.resize(o.size())
	for i in o.size(): r[i] = _cb(fn, c, o[i], i, o)
	return r

static func mc_forEach(o, f = null, _x = NA) -> Variant:
	if typeof(o) == TYPE_ARRAY:
		var fn := _fn(f)
		var c := fn.get_argument_count()
		var i := 0
		while i < o.size():
			_cb(fn, c, o[i], i, o)
			i += 1
		return null
	if typeof(o) == TYPE_OBJECT and (o is JSet or o is JMap):
		var fn := _fn(f)
		var c := fn.get_argument_count()
		for k in o.d.keys():
			if not o.d.has(k): continue
			var v = o.d[k]
			if o is JMap:
				var _mv21 = c
				if _mv21 == 0: fn.call()
				elif _mv21 == 1: fn.call(v[1])
				else: fn.call(v[1], v[0])
			else:
				var _mv22 = c
				if _mv22 == 0: fn.call()
				elif _mv22 == 1: fn.call(v)
				else: fn.call(v, v)
		return null
	return _dcall(o, "forEach", [f])

static func mc_filter(o, f = null) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "filter", [f])
	var fn := _fn(f)
	var c := fn.get_argument_count()
	var r := []
	for i in o.size():
		var v = o[i]
		if t(_cb(fn, c, v, i, o)): r.append(v)
	return r

static func mc_find(o, f = null) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "find", [f])
	var fn := _fn(f)
	var c := fn.get_argument_count()
	for i in o.size():
		if t(_cb(fn, c, o[i], i, o)): return o[i]
	return null

static func mc_findLast(o, f = null) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "findLast", [f])
	var fn := _fn(f)
	var c := fn.get_argument_count()
	for i in range(o.size() - 1, -1, -1):
		if t(_cb(fn, c, o[i], i, o)): return o[i]
	return null

static func mc_findIndex(o, f = null) -> float:
	if typeof(o) != TYPE_ARRAY: return n(_dcall(o, "findIndex", [f]))
	var fn := _fn(f)
	var c := fn.get_argument_count()
	for i in o.size():
		if t(_cb(fn, c, o[i], i, o)): return float(i)
	return -1.0

static func mc_some(o, f = null) -> bool:
	if typeof(o) != TYPE_ARRAY: return t(_dcall(o, "some", [f]))
	var fn := _fn(f)
	var c := fn.get_argument_count()
	for i in o.size():
		if t(_cb(fn, c, o[i], i, o)): return true
	return false

static func mc_every(o, f = null) -> bool:
	if typeof(o) != TYPE_ARRAY: return t(_dcall(o, "every", [f]))
	var fn := _fn(f)
	var c := fn.get_argument_count()
	for i in o.size():
		if not t(_cb(fn, c, o[i], i, o)): return false
	return true

static func mc_reduce(o, f = null, init = NA) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "reduce", [f, init])
	var fn := _fn(f)
	var c := fn.get_argument_count()
	var i := 0
	var acc = init
	if _na(init):
		if o.is_empty():
			warn("reduce of an empty array")
			return null
		acc = o[0]
		i = 1
	while i < o.size():
		var _mv23 = c
		if _mv23 == 0 or _mv23 == 1 or _mv23 == 2: acc = fn.call(acc, o[i]) if c == 2 else (fn.call(acc) if c == 1 else fn.call())
		elif _mv23 == 3: acc = fn.call(acc, o[i], float(i))
		else: acc = fn.call(acc, o[i], float(i), o)
		i += 1
	return acc

static func mc_flatMap(o, f = null) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "flatMap", [f])
	var r := []
	for v in mc_map(o, f):
		if typeof(v) == TYPE_ARRAY: r.append_array(v)
		else: r.append(v)
	return r

static func mc_flat(o, depth = 1.0) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "flat", [depth])
	var r := []
	for v in o:
		if typeof(v) == TYPE_ARRAY and n(depth) >= 1: r.append_array(mc_flat(v, n(depth) - 1))
		else: r.append(v)
	return r

static func mc_push(o, a = NA, b = NA, c = NA, d = NA, e = NA, f = NA, g_ = NA, h = NA) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "push", [a, b, c, d, e, f, g_, h])
	if not _na(a):
		o.append(a)
		if not _na(b): o.append_array(_args([b, c, d, e, f, g_, h]))
	return float(o.size())

static func mc_unshift(o, a = NA, b = NA, c = NA, d = NA, e = NA, f = NA) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "unshift", [a, b, c, d, e, f])
	var items := _args([a, b, c, d, e, f])
	for i in range(items.size() - 1, -1, -1): o.push_front(items[i])
	return float(o.size())

static func mc_pop(o) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "pop", [])
	return o.pop_back() if not o.is_empty() else null

static func mc_shift(o) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "shift", [])
	return o.pop_front() if not o.is_empty() else null

static func _rel(i, size: int, dflt: int) -> int:   # a relative index, clamped
	if i == null or _na(i): return dflt
	var x := n(i)
	if is_nan(x): return 0
	if x < 0: return maxi(0, size + int(ceil(x)) if x > -INF else 0)
	return mini(size, int(x) if x < INF else size)

static func mc_slice(o, a = null, b = null) -> Variant:
	var _mv24 := typeof(o)
	if _mv24 == TYPE_ARRAY:
		var i := _rel(a, o.size(), 0)
		var e := _rel(b, o.size(), o.size())
		return o.slice(i, e) if e > i else []
	elif _mv24 == TYPE_STRING:
		var i := _rel(a, o.length(), 0)
		var e := _rel(b, o.length(), o.length())
		return o.substr(i, e - i) if e > i else ""
	return _dcall(o, "slice", [a, b])

static func mc_splice(o, start = NA, count = NA, a = NA, b = NA, c = NA, d = NA, e = NA, f = NA) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "splice", [start, count, a, b, c, d, e, f])
	if _na(start): return []
	var i := _rel(start, o.size(), 0)
	var k: int
	if _na(count): k = o.size() - i
	else:
		var x := n(count)
		k = 0 if is_nan(x) else clampi(int(x), 0, o.size() - i)
	var removed: Array = o.slice(i, i + k)
	for j in k: o.remove_at(i)
	var items := _args([a, b, c, d, e, f])
	for j in items.size(): o.insert(i + j, items[j])
	return removed

static func mc_concat(o, a = NA, b = NA, c = NA, d = NA, e = NA, f = NA) -> Variant:
	if typeof(o) == TYPE_STRING:
		var rs: String = o
		for x in _args([a, b, c, d, e, f]): rs += s(x)
		return rs
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "concat", [a, b, c, d, e, f])
	var r: Array = o.duplicate()
	for x in _args([a, b, c, d, e, f]):
		if typeof(x) == TYPE_ARRAY: r.append_array(x)
		else: r.append(x)
	return r

static func mc_join(o, sep = null) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "join", [sep])
	var sp := "," if sep == null else s(sep)
	var parts := PackedStringArray()
	for v in o: parts.append("" if v == null else s(v))
	return sp.join(parts)

static func _same_zero(a, b) -> bool:
	if eq(a, b): return true
	return typeof(a) == TYPE_FLOAT and typeof(b) == TYPE_FLOAT and is_nan(a) and is_nan(b)

static func mc_includes(o, x = null, from = null) -> bool:
	var _mv25 := typeof(o)
	if _mv25 == TYPE_ARRAY:
		var tx := typeof(x)
		if from == null and (tx == TYPE_STRING or tx == TYPE_NIL or (tx == TYPE_FLOAT and x == x)): return o.has(x)
		if tx == TYPE_STRING or tx == TYPE_NIL or tx == TYPE_BOOL:
			for i in range(_rel(from, o.size(), 0), o.size()):
				if typeof(o[i]) == tx and o[i] == x: return true
			return false
		for i in range(_rel(from, o.size(), 0), o.size()):
			if _same_zero(o[i], x): return true
		return false
	elif _mv25 == TYPE_STRING: return o.find(s(x), _rel(from, o.length(), 0)) >= 0
	elif _mv25 == TYPE_OBJECT:
		if o is JSet: return o.d.has(_mk(x))
	return t(_dcall(o, "includes", [x]))

static func mc_indexOf(o, x = null, from = null) -> float:
	var _mv26 := typeof(o)
	if _mv26 == TYPE_ARRAY:
		var tx := typeof(x)
		if from == null and (tx == TYPE_STRING or tx == TYPE_NIL or (tx == TYPE_FLOAT and x == x)): return float(o.find(x))
		for i in range(_rel(from, o.size(), 0), o.size()):
			if eq(o[i], x): return float(i)
		return -1.0
	elif _mv26 == TYPE_STRING: return float(o.find(s(x), _rel(from, o.length(), 0)))
	return n(_dcall(o, "indexOf", [x]))

static func mc_lastIndexOf(o, x = null, from = NA) -> float:
	var _mv27 := typeof(o)
	if _mv27 == TYPE_ARRAY:
		var st: int = o.size() - 1
		if not (typeof(from) == TYPE_STRING and from == NA):
			var f := n(from)
			if not is_nan(f): st = mini(st, int(f) if f >= 0 else o.size() + int(f))
		for i in range(st, -1, -1):
			if eq(o[i], x): return float(i)
		return -1.0
	elif _mv27 == TYPE_STRING:
		var sx := s(x)
		if typeof(from) == TYPE_STRING and from == NA: return float(o.rfind(sx))
		var f2 := n(from)
		var at: int = o.length() if is_nan(f2) else clampi(int(f2), 0, o.length())
		for i in range(mini(at, o.length() - sx.length()), -1, -1):
			if o.substr(i, sx.length()) == sx: return float(i)
		return -1.0
	return n(_dcall(o, "lastIndexOf", [x] if typeof(from) == TYPE_STRING and from == NA else [x, from]))

static func mc_at(o, i = null) -> Variant:
	var size: int = o.size() if typeof(o) == TYPE_ARRAY else (o.length() if typeof(o) == TYPE_STRING else 0)
	var k := int(n(i))
	if k < 0: k += size
	return gi(o, float(k))

static func mc_reverse(o) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "reverse", [])
	o.reverse()
	return o

static func mc_fill(o, v = null, a = null, b = null) -> Variant:
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "fill", [v, a, b])
	for i in range(_rel(a, o.size(), 0), _rel(b, o.size(), o.size())): o[i] = v
	return o

static func _default_cmp(a, b) -> float:
	if a == null: return 0.0 if b == null else 1.0
	if b == null: return -1.0
	var x := s(a)
	var y := s(b)
	return -1.0 if x < y else (1.0 if x > y else 0.0)

static func mc_sort(o, f = null) -> Variant:   # stable, as JavaScript's
	if typeof(o) != TYPE_ARRAY: return _dcall(o, "sort", [f])
	if o.size() < 2: return o
	var fn: Callable = _fn(f) if f != null else Callable(J._default_cmp)
	var src: Array = o.duplicate()
	var tmp_ := []
	tmp_.resize(src.size())
	var width := 1
	var size := src.size()
	# insertion sort runs of 8, then merges
	var run := 8
	var lo := 0
	while lo < size:
		var hi := mini(lo + run, size)
		for i in range(lo + 1, hi):
			var v = src[i]
			var j := i - 1
			while j >= lo and _cmpv(fn, src[j], v) > 0:
				src[j + 1] = src[j]
				j -= 1
			src[j + 1] = v
		lo = hi
	width = run
	while width < size:
		var i := 0
		while i < size:
			var mid := mini(i + width, size)
			var hi := mini(i + 2 * width, size)
			var a := i
			var b := mid
			var k := i
			while a < mid and b < hi:
				if _cmpv(fn, src[b], src[a]) < 0:
					tmp_[k] = src[b]
					b += 1
				else:
					tmp_[k] = src[a]
					a += 1
				k += 1
			while a < mid:
				tmp_[k] = src[a]
				a += 1
				k += 1
			while b < hi:
				tmp_[k] = src[b]
				b += 1
				k += 1
			i += 2 * width
		var sw := src
		src = tmp_
		tmp_ = sw
		width *= 2
	for i in size: o[i] = src[i]
	return o

static func _cmpv(fn: Callable, a, b) -> float:
	if a == null and b != null: return 1.0   # undefined sorts last, without the comparator
	if b == null and a != null: return -1.0
	var r := n(fn.call(a, b))
	return 0.0 if is_nan(r) else r

static func mc_keys(o) -> Variant:
	var _mv28 := typeof(o)
	if _mv28 == TYPE_ARRAY:
		var r := []
		for i in o.size(): r.append(float(i))
		return r
	elif _mv28 == TYPE_OBJECT:
		if o is JSet: return o.d.values()
		if o is JMap: return o.d.values().map(func(e): return e[0])
	return _dcall(o, "keys", [])

static func mc_values(o) -> Variant:
	var _mv29 := typeof(o)
	if _mv29 == TYPE_ARRAY: return o
	elif _mv29 == TYPE_OBJECT:
		if o is JSet: return o.d.values()
		if o is JMap: return o.d.values().map(func(e): return e[1])
	return _dcall(o, "values", [])

static func mc_entries(o) -> Variant:
	var _mv30 := typeof(o)
	if _mv30 == TYPE_ARRAY:
		var r := []
		for i in o.size(): r.append([float(i), o[i]])
		return r
	elif _mv30 == TYPE_OBJECT:
		if o is JSet: return o.d.values().map(func(v): return [v, v])
		if o is JMap: return o.d.values().map(func(e): return [e[0], e[1]])
	return _dcall(o, "entries", [])

# Set and Map
static func mc_has(o, k = null) -> bool:
	if typeof(o) == TYPE_OBJECT and (o is JSet or o is JMap): return o.d.has(_mk(k))
	return t(_dcall(o, "has", [k]))
static func mc_add(o, v = null) -> Variant:
	if typeof(o) == TYPE_OBJECT and o is JSet:
		o.d[_mk(v)] = v
		return o
	return _dcall(o, "add", [v])
static func mc_get(o, k = null) -> Variant:
	if typeof(o) == TYPE_OBJECT and o is JMap:
		var e = o.d.get(_mk(k))
		return e[1] if e != null else null
	return _dcall(o, "get", [k])
static func mc_set(o, k = null, v = null) -> Variant:
	if typeof(o) == TYPE_OBJECT and o is JMap:
		var mk = _mk(k)
		if o.d.has(mk): o.d[mk][1] = v
		else: o.d[mk] = [k, v]
		return o
	return _dcall(o, "set", [k, v])
static func mc_delete(o, k = null) -> bool:
	if typeof(o) == TYPE_OBJECT and (o is JSet or o is JMap): return o.d.erase(_mk(k))
	return t(_dcall(o, "delete", [k]))
static func mc_clear(o) -> Variant:
	if typeof(o) == TYPE_OBJECT and (o is JSet or o is JMap):
		o.d.clear()
		return null
	return _dcall(o, "clear", [])

# strings
static func mc_startsWith(o, x = null, at = null) -> bool:
	if typeof(o) != TYPE_STRING: return t(_dcall(o, "startsWith", [x]))
	var i := 0 if at == null else int(n(at))
	return o.substr(i).begins_with(s(x))
static func mc_endsWith(o, x = null) -> bool:
	if typeof(o) != TYPE_STRING: return t(_dcall(o, "endsWith", [x]))
	return o.ends_with(s(x))
static func _ws(c: int) -> bool:
	return c == 32 or (c >= 9 and c <= 13) or c == 0xA0 or c == 0xFEFF or c == 0x2028 or c == 0x2029 or (c >= 0x2000 and c <= 0x200A) or c == 0x3000 or c == 0x1680 or c == 0x202F or c == 0x205F
static func mc_trim(o) -> Variant:
	if typeof(o) != TYPE_STRING: return _dcall(o, "trim", [])
	return mc_trimEnd(mc_trimStart(o))
static func mc_trimStart(o) -> Variant:
	var i := 0
	while i < o.length() and _ws(o.unicode_at(i)): i += 1
	return o.substr(i)
static func mc_trimEnd(o) -> Variant:
	var e: int = o.length()
	while e > 0 and _ws(o.unicode_at(e - 1)): e -= 1
	return o.substr(0, e)
static func mc_toUpperCase(o) -> Variant:
	if typeof(o) != TYPE_STRING: return _dcall(o, "toUpperCase", [])
	return o.to_upper()
static func mc_toLowerCase(o) -> Variant:
	if typeof(o) != TYPE_STRING: return _dcall(o, "toLowerCase", [])
	return o.to_lower()
static func mc_toLocaleLowerCase(o, loc = null) -> Variant:
	if typeof(o) == TYPE_STRING and s(loc).begins_with("tr"): return o.replace("I", "ı").replace("İ", "i").to_lower()
	return mc_toLowerCase(o)
static func mc_toLocaleUpperCase(o, loc = null) -> Variant:
	if typeof(o) == TYPE_STRING and s(loc).begins_with("tr"): return o.replace("i", "İ").replace("ı", "I").to_upper()
	return mc_toUpperCase(o)
static func mc_padStart(o, w = null, p = " ") -> Variant:
	var x := s(o)
	var fill := " " if p == null else s(p)
	var need := int(n(w)) - x.length()
	if need <= 0 or fill == "": return x
	@warning_ignore("integer_division")
	return (fill.repeat(need / fill.length() + 1)).substr(0, need) + x
static func mc_padEnd(o, w = null, p = " ") -> Variant:
	var x := s(o)
	var fill := " " if p == null else s(p)
	var need := int(n(w)) - x.length()
	if need <= 0 or fill == "": return x
	@warning_ignore("integer_division")
	return x + (fill.repeat(need / fill.length() + 1)).substr(0, need)
static func mc_repeat(o, k = null) -> Variant:
	if typeof(o) != TYPE_STRING: return _dcall(o, "repeat", [k])
	var c := int(n(k))
	return o.repeat(c) if c > 0 else ""
static func mc_charAt(o, i = 0.0) -> Variant:
	if typeof(o) != TYPE_STRING: return _dcall(o, "charAt", [i])
	var k := int(n(i)) if i != null else 0
	return o[k] if k >= 0 and k < o.length() else ""
static func mc_charCodeAt(o, i = 0.0) -> float:
	if typeof(o) != TYPE_STRING: return n(_dcall(o, "charCodeAt", [i]))
	var k := int(n(i)) if i != null else 0
	return float(o.unicode_at(k)) if k >= 0 and k < o.length() else NAN
static func mc_substring(o, a = null, b = null) -> Variant:
	if typeof(o) != TYPE_STRING: return _dcall(o, "substring", [a, b])
	var size: int = o.length()
	var i := clampi(0 if a == null or is_nan(n(a)) else int(n(a)), 0, size)
	var e := size if b == null else clampi(0 if is_nan(n(b)) else int(n(b)), 0, size)
	if i > e:
		var x := i
		i = e
		e = x
	return o.substr(i, e - i)
static func mc_substr(o, a = null, k = null) -> Variant:
	if typeof(o) != TYPE_STRING: return _dcall(o, "substr", [a, k])
	var i := _rel(a, o.length(), 0)
	var c: int = o.length() - i if k == null else clampi(int(n(k)), 0, o.length() - i)
	return o.substr(i, c)
static func from_char_code(a = NA, b = NA, c = NA, d = NA, e = NA, f = NA, g_ = NA, h = NA) -> String:
	var r := ""
	for x in _args([a, b, c, d, e, f, g_, h]): r += String.chr(int(n(x)) & 0xFFFF)
	return r

static func _fold(x: String) -> String:
	var r := ""
	for ch in x:
		var i := "àáâãäåāăąçćĉċčďèéêëēĕėęěĝğġģĥìíîïĩīĭįİĵķĺļľñńņňòóôõöōŏőŕŗřśŝşšţťùúûüũūŭůűųŵýÿŷźżž".find(ch)
		if i < 0:
			i = "ÀÁÂÃÄÅĀĂĄÇĆĈĊČĎÈÉÊËĒĔĖĘĚĜĞĠĢĤÌÍÎÏĨĪĬĮİĴĶĹĻĽÑŃŅŇÒÓÔÕÖŌŎŐŔŖŘŚŜŞŠŢŤÙÚÛÜŨŪŬŮŰŲŴÝŸŶŹŻŽ".find(ch)
		if i >= 0: r += "aaaaaaaaacccccdeeeeeeeeegggghiiiiiiiiijklllnnnnooooooooorrrsssssttuuuuuuuuuuwyyyzzz"[i]
		else: r += ch
	return r.to_lower()

static func mc_localeCompare(o, b = null) -> float:   # close to ICU's default order, as the old QuickJS host did
	var a := s(o)
	var y := s(b)
	var fa := _fold(a)
	var fb := _fold(y)
	if fa != fb: return -1.0 if fa < fb else 1.0
	if a == y: return 0.0
	return -1.0 if a.to_lower() == a else 1.0

# numbers
static func mc_toFixed(o, d = 0.0) -> Variant:
	if typeof(o) != TYPE_FLOAT and typeof(o) != TYPE_INT: return _dcall(o, "toFixed", [d])
	return to_fixed(float(o), int(n(d)) if d != null else 0)

static func to_fixed(x: float, d: int) -> String:
	if is_nan(x): return "NaN"
	if absf(x) >= 1e21: return num_s(x)
	if x == 0.0: x = 0.0
	var m := absf(x) * pow(10.0, d)
	var r: String
	if m - floor(m) == 0.5 and m < 4503599627370496.0:   # an exact tie: JavaScript rounds away from zero
		var i := int(floor(m)) + 1
		var digits := str(i)
		if d > 0:
			digits = digits.lpad(d + 1, "0")
			r = digits.substr(0, digits.length() - d) + "." + digits.substr(digits.length() - d)
		else: r = digits
		if x < 0: r = "-" + r
	else:
		r = ("%." + str(d) + "f") % x
	if r.begins_with("-") and r.trim_prefix("-").replace("0", "").replace(".", "") == "": r = r.trim_prefix("-")
	return r

static func mc_toLocaleString(o, _loc = null, _opts = null) -> Variant:   # en-US, up to 3 decimals, as the old QuickJS host did
	if typeof(o) == TYPE_OBJECT and o is JDate: return _date_locale(o.t)
	if typeof(o) != TYPE_FLOAT and typeof(o) != TYPE_INT: return _dcall(o, "toLocaleString", [])
	var v := float(o)
	if is_nan(v): return "NaN"
	if is_inf(v): return "-∞" if v < 0 else "∞"
	var r := m_round(absf(v) * 1000.0) / 1000.0
	var parts := num_s(r).split(".")
	var i := parts[0]
	var grouped := ""
	var c := 0
	for k in range(i.length() - 1, -1, -1):
		grouped = i[k] + grouped
		c += 1
		if c % 3 == 0 and k > 0: grouped = "," + grouped
	return ("-" if v < 0 and r != 0.0 else "") + grouped + ("." + parts[1] if parts.size() > 1 else "")

static func mc_toString(o, radix = null) -> Variant:
	if (typeof(o) == TYPE_FLOAT or typeof(o) == TYPE_INT) and radix != null and int(n(radix)) != 10:
		var x := float(o)
		var neg := x < 0
		var ip := int(floor(absf(x)))
		var fp: float = absf(x) - floor(absf(x))
		var base := int(n(radix))
		var digits := "0123456789abcdefghijklmnopqrstuvwxyz"
		var r := ""
		if ip == 0: r = "0"
		while ip > 0:
			r = digits[ip % base] + r
			@warning_ignore("integer_division")
			ip = ip / base
		if fp > 0:
			r += "."
			var k := 0
			while fp > 0 and k < 20:
				fp *= base
				var dgt := int(floor(fp))
				r += digits[dgt]
				fp -= dgt
				k += 1
		return ("-" if neg else "") + r
	if typeof(o) == TYPE_DICTIONARY and o.get("toString") != null: return _dcall(o, "toString", [])
	return s(o)

# dates (the few the rules show: a save's time)
static func mc_getTime(o) -> Variant: return o.t if typeof(o) == TYPE_OBJECT and o is JDate else null
static func mc_toISOString(o) -> Variant:
	if not (typeof(o) == TYPE_OBJECT and o is JDate): return null
	var sec := int(floor(o.t / 1000.0))
	var ms := int(o.t) - sec * 1000
	return Time.get_datetime_string_from_unix_time(sec) + "." + str(ms).lpad(3, "0") + "Z"
static func _date_locale(ms: float) -> String:
	var d := Time.get_datetime_dict_from_unix_time(int(floor(ms / 1000.0)) + int(Time.get_time_zone_from_system().get("bias", 0)) * 60)
	var mon := ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
	var h: int = d.hour
	var h12 := h % 12
	if h12 == 0: h12 = 12
	return mon[d.month - 1] + " " + str(d.day) + ", " + str(h12).lpad(2, "0") + ":" + str(d.minute).lpad(2, "0") + " " + ("AM" if h < 12 else "PM")

# ------------------------------------------------------------------ regular expressions
static var _rx_cache := {}

static func re(pattern: String, flags: String) -> JRe:
	var ck := pattern + "/" + flags
	var r: RegEx = _rx_cache.get(ck)
	if r == null:
		r = RegEx.new()
		var p := _pcre(pattern)
		var pre := ""
		if flags.contains("i"): pre += "i"
		if flags.contains("m"): pre += "m"
		if flags.contains("s"): pre += "s"
		if r.compile(("(?" + pre + ")" if pre != "" else "") + p) != OK:
			warn("regex did not compile: /" + pattern + "/")
		_rx_cache[ck] = r
	return JRe.new(r, pattern, flags)

static func _pcre(p: String) -> String:   # JavaScript's regex syntax where PCRE2 reads it differently
	var out := ""
	var i := 0
	var in_class := false
	while i < p.length():
		var c := p[i]
		if c == "\\" and i + 1 < p.length():
			var nx := p[i + 1]
			if nx == "u" and i + 5 < p.length() and p.substr(i + 2, 4).is_valid_hex_number():
				out += "\\x{" + p.substr(i + 2, 4) + "}"
				i += 6
				continue
			if nx == "u" and i + 2 < p.length() and p[i + 2] == "{":
				var e := p.find("}", i)
				out += "\\x{" + p.substr(i + 3, e - i - 3) + "}"
				i = e + 1
				continue
			if nx == "d" or nx == "D":   # JavaScript's \d is ASCII only (PCRE with UCP would take other digits)
				out += ("[0-9]" if nx == "d" else "[^0-9]") if not in_class else ("0-9" if nx == "d" else "\\D")
				i += 2
				continue
			out += c + nx
			i += 2
			continue
		if in_class:
			if c == "]": in_class = false
			out += c
		elif c == "[":
			if p.substr(i, 3) == "[^]":
				out += "[\\s\\S]"
				i += 3
				continue
			if p.substr(i, 2) == "[]":
				out += "(?!)"
				i += 2
				continue
			in_class = true
			out += c
		else:
			out += c
		i += 1
	return out

static func _as_re(x) -> JRe:
	if typeof(x) == TYPE_OBJECT and x is JRe: return x
	return null

static func _exec_at(r: JRe, str_: String, from: int) -> RegExMatch:
	if from > str_.length(): return null
	var m := r.rx.search(str_, from)
	if m != null and r.sticky and m.get_start() != from: return null
	return m

static func _match_arr(m: RegExMatch) -> Array:
	var a := []
	for i in m.get_group_count() + 1:
		a.append(m.get_string(i) if m.get_start(i) >= 0 else null)
	return a

static func mc_exec(o, str_ = null) -> Variant:
	var r := _as_re(o)
	if r == null: return _dcall(o, "exec", [str_])
	var x := s(str_)
	var from := r.last if (r.global or r.sticky) else 0
	var m := _exec_at(r, x, from)
	if m == null:
		if r.global or r.sticky: r.last = 0
		return null
	if r.global or r.sticky: r.last = m.get_end() if m.get_end() > m.get_start() else m.get_end()
	return _match_arr(m)

static func mc_test(o, str_ = null) -> bool:
	var r := _as_re(o)
	if r == null: return t(_dcall(o, "test", [str_]))
	if r.global or r.sticky: return mc_exec(o, str_) != null
	return r.rx.search(s(str_)) != null

static func _all(r: JRe, x: String) -> Array:   # every match of a /g regex, as String.replace walks them
	var out := []
	var at := 0
	while at <= x.length():
		var m := r.rx.search(x, at)
		if m == null: break
		out.append(m)
		at = m.get_end() if m.get_end() > m.get_start() else m.get_end() + 1
	return out

static func mc_match(o, pat = null) -> Variant:
	if typeof(o) != TYPE_STRING: return _dcall(o, "match", [pat])
	var r := _as_re(pat)
	if r == null: r = re(_re_escape(s(pat)) if typeof(pat) == TYPE_STRING else s(pat), "")
	if not r.global:
		var m := r.rx.search(o)
		return _match_arr(m) if m != null else null
	var all := _all(r, o)
	if all.is_empty(): return null
	return all.map(func(m): return m.get_string())

static func mc_matchAll(o, pat = null) -> Variant:
	var r := _as_re(pat)
	if typeof(o) != TYPE_STRING or r == null: return _dcall(o, "matchAll", [pat])
	return _all(r, o).map(func(m): return J._match_arr(m))

static func mc_search(o, pat = null) -> float:
	var r := _as_re(pat)
	if typeof(o) != TYPE_STRING or r == null: return n(_dcall(o, "search", [pat]))
	var m := r.rx.search(o)
	return float(m.get_start()) if m != null else -1.0

static func _re_escape(x: String) -> String:
	var r := ""
	for c in x:
		if "\\^$.*+?()[]{}|/".contains(c): r += "\\"
		r += c
	return r

static func _expand(rep: String, m: Array, at: int, whole: String) -> String:   # $1, $&, $$, $` and $' in a replacement
	if not rep.contains("$"): return rep
	var r := ""
	var i := 0
	while i < rep.length():
		var c := rep[i]
		if c == "$" and i + 1 < rep.length():
			var nx := rep[i + 1]
			if nx == "$":
				r += "$"
				i += 2
				continue
			if nx == "&":
				r += m[0]
				i += 2
				continue
			if nx == "`":
				r += whole.substr(0, at)
				i += 2
				continue
			if nx == "'":
				r += whole.substr(at + m[0].length())
				i += 2
				continue
			if nx >= "0" and nx <= "9":
				var two := rep.substr(i + 1, 2)
				if two.length() == 2 and two.is_valid_int() and int(two) < m.size() and int(two) > 0:
					r += s(m[int(two)]) if m[int(two)] != null else ""
					i += 3
					continue
				var k := int(nx)
				if k > 0 and k < m.size():
					r += m[k] if m[k] != null else ""
					i += 2
					continue
		r += c
		i += 1
	return r

static func _replace_with(x: String, matches: Array, rep) -> String:   # matches: [start, groups array]
	var r := ""
	var at := 0
	var fn := _fn(rep)
	var is_fn := fn.is_valid()
	var c := fn.get_argument_count() if is_fn else 0
	var rs := "" if is_fn else s(rep)
	for mm in matches:
		var start: int = mm[0]
		var groups: Array = mm[1]
		r += x.substr(at, start - at)
		if is_fn:
			var args := groups.duplicate()
			args.append(float(start))
			args.append(x)
			r += s(fn.callv(args.slice(0, c)))
		else:
			r += _expand(rs, groups, start, x)
		at = start + groups[0].length()
	return r + x.substr(at)

static func mc_replace(o, pat = null, rep = null) -> Variant:
	if typeof(o) != TYPE_STRING: return _dcall(o, "replace", [pat, rep])
	var r := _as_re(pat)
	if r == null:
		var p := s(pat)
		var i: int = o.find(p)
		if i < 0: return o
		return _replace_with(o, [[i, [p]]], rep)
	if typeof(rep) == TYPE_STRING and not rep.contains("$"):   # a plain replacement: PCRE2 does it natively
		if r.global: r.last = 0
		return r.rx.sub(o, rep, r.global)
	var first := r.rx.search(o)
	if first == null:
		if r.global: r.last = 0
		return o
	var list := []
	if r.global:
		for m in _all(r, o): list.append([m.get_start(), _match_arr(m)])
		r.last = 0
	else:
		var m := r.rx.search(o)
		if m != null: list.append([m.get_start(), _match_arr(m)])
	return _replace_with(o, list, rep)

static func mc_replaceAll(o, pat = null, rep = null) -> Variant:
	if typeof(o) != TYPE_STRING: return _dcall(o, "replaceAll", [pat, rep])
	if _as_re(pat) != null: return mc_replace(o, pat, rep)
	var p := s(pat)
	var list := []
	var at := 0
	if p == "":
		for i in o.length() + 1: list.append([i, [""]])
	else:
		while true:
			var i: int = o.find(p, at)
			if i < 0: break
			list.append([i, [p]])
			at = i + p.length()
	return _replace_with(o, list, rep)

static func mc_split(o, sep = null, limit = null) -> Variant:
	if typeof(o) != TYPE_STRING: return _dcall(o, "split", [sep, limit])
	var lim := -1 if limit == null else int(n(limit))
	var out := []
	if sep == null: out = [o]
	else:
		var r := _as_re(sep)
		if r == null:
			var p := s(sep)
			if p == "":
				for ch in o: out.append(ch)
			else:
				for part in o.split(p, true): out.append(part)
		else:
			if o == "":
				out = [] if r.rx.search(o) != null else [""]
			else:
				var at := 0
				var q := 0
				while q < o.length():
					var m := r.rx.search(o, q)
					if m == null: break
					var e := m.get_end()
					if e == m.get_start() and (e >= o.length() or e == at):
						if e >= o.length(): break
						q = m.get_start() + 1
						if e == at: continue
					if e == at and m.get_start() == at and e == m.get_start():
						q += 1
						continue
					out.append(o.substr(at, m.get_start() - at))
					for gi_ in range(1, m.get_group_count() + 1): out.append(m.get_string(gi_) if m.get_start(gi_) >= 0 else null)
					at = e
					q = e if e > m.get_start() else e + 1
				out.append(o.substr(at))
	if lim >= 0 and out.size() > lim: out = out.slice(0, lim)
	return out

# ------------------------------------------------------------------ numbers from strings, and the rest of the globals
static func parse_int(x = null, radix = null) -> float:
	var q := mc_trimStart(s(x)) as String
	var neg := false
	if q.begins_with("-") or q.begins_with("+"):
		neg = q.begins_with("-")
		q = q.substr(1)
	var base := 10 if radix == null or n(radix) == 0 else int(n(radix))
	if (base == 16 or radix == null) and (q.begins_with("0x") or q.begins_with("0X")):
		base = 16
		q = q.substr(2)
	var digits := "0123456789abcdefghijklmnopqrstuvwxyz"
	var v := 0.0
	var any := false
	for ch in q.to_lower():
		var d := digits.find(ch)
		if d < 0 or d >= base: break
		v = v * base + d
		any = true
	if not any: return NAN
	return -v if neg else v

static func parse_float(x = null) -> float:
	var q := mc_trimStart(s(x)) as String
	var rx := RegEx.create_from_string("^[+-]?(Infinity|\\d+\\.?\\d*(e[+-]?\\d+)?|\\.\\d+(e[+-]?\\d+)?)")
	var m := rx.search(q)
	if m == null: return NAN
	var t_ := m.get_string()
	if t_.ends_with("Infinity"): return -INF if t_.begins_with("-") else INF
	return t_.to_float()

static func is_nan_(x = null) -> bool: return is_nan(n(x))
static func is_na(x = null) -> bool: return typeof(x) == TYPE_STRING and x == NA
static func is_finite_(x = null) -> bool:
	var v := n(x)
	return not is_nan(v) and not is_inf(v)
static func is_integer(x = null) -> bool:
	return (typeof(x) == TYPE_FLOAT or typeof(x) == TYPE_INT) and not is_inf(float(x)) and float(x) == floor(float(x))
static func num_is_finite(x = null) -> bool: return (typeof(x) == TYPE_FLOAT or typeof(x) == TYPE_INT) and is_finite_(x)
static func num_is_nan(x = null) -> bool: return typeof(x) == TYPE_FLOAT and is_nan(x)

const _HEX := "0123456789ABCDEF"
static func _ishex(t____: String) -> bool:
	if t____ == "": return false
	for ch in t____:
		if not "0123456789abcdefABCDEF".contains(ch): return false
	return true
static func _pct(b: int) -> String: return "%" + _HEX[b >> 4] + _HEX[b & 15]
static func uri_enc(x = null) -> String:   # encodeURIComponent: UTF-8, all but A-Z a-z 0-9 - _ . ! ~ * ' ( )
	var keep := "-_.!~*'()"
	var r := PackedStringArray()
	for ch in s(x):
		var c := ch.unicode_at(0)
		if (c >= 48 and c <= 57) or (c >= 65 and c <= 90) or (c >= 97 and c <= 122) or (c < 128 and keep.contains(ch)): r.append(ch)
		else:
			for b in ch.to_utf8_buffer(): r.append(_pct(b))
	return "".join(r)
static func uri_dec(x = null) -> String:   # decodeURIComponent: %XX runs read as UTF-8; '+' stays '+'
	var t_____ := s(x)
	var r := PackedStringArray()
	var i := 0
	while i < t_____.length():
		if t_____[i] == "%" and i + 2 < t_____.length() + 0 and _ishex(t_____.substr(i + 1, 2)):
			var bytes := PackedByteArray()
			while i + 2 < t_____.length() + 0 and t_____[i] == "%" and _ishex(t_____.substr(i + 1, 2)):
				bytes.append(t_____.substr(i + 1, 2).hex_to_int())
				i += 3
			r.append(bytes.get_string_from_utf8())
			continue
		r.append(t_____[i])
		i += 1
	return "".join(r)
static func _units(t______: String) -> Array:   # the UTF-16 code units JavaScript sees
	var u := []
	for ch in t______:
		var c := ch.unicode_at(0)
		if c > 0xFFFF:
			c -= 0x10000
			u.append(0xD800 + (c >> 10))
			u.append(0xDC00 + (c & 0x3FF))
		else: u.append(c)
	return u
static func _from_units(u: Array) -> String:
	var r := PackedStringArray()
	var i := 0
	while i < u.size():
		var c: int = u[i]
		if c >= 0xD800 and c < 0xDC00 and i + 1 < u.size() and u[i + 1] >= 0xDC00 and u[i + 1] < 0xE000:
			r.append(String.chr(0x10000 + ((c - 0xD800) << 10) + (u[i + 1] - 0xDC00)))
			i += 2
			continue
		r.append(String.chr(c))
		i += 1
	return "".join(r)
static func js_escape(x = null) -> String:   # escape(): all but A-Z a-z 0-9 @ * _ + - . /; %XX below 256, %uXXXX above
	var keep := "@*_+-./"
	var r := PackedStringArray()
	for c in _units(s(x)):
		if (c >= 48 and c <= 57) or (c >= 65 and c <= 90) or (c >= 97 and c <= 122) or (c < 128 and keep.contains(String.chr(c))): r.append(String.chr(c))
		elif c < 256: r.append(_pct(c))
		else: r.append("%u" + _HEX[(c >> 12) & 15] + _HEX[(c >> 8) & 15] + _HEX[(c >> 4) & 15] + _HEX[c & 15])
	return "".join(r)
static func js_unescape(x = null) -> String:   # unescape(): %XX and %uXXXX back to the code units they name
	var t_______ := s(x)
	var u := []
	var src := _units(t_______)
	var i := 0
	while i < src.size():
		var c: int = src[i]
		if c == 37:
			var rest := _from_units(src.slice(i + 1, i + 6))
			if rest.length() >= 5 and rest[0] == "u" and _ishex(rest.substr(1, 4)):
				u.append(rest.substr(1, 4).hex_to_int())
				i += 6
				continue
			if rest.length() >= 2 and _ishex(rest.substr(0, 2)):
				u.append(rest.substr(0, 2).hex_to_int())
				i += 3
				continue
		u.append(c)
		i += 1
	return _from_units(u)
static func btoa(x = null) -> String:
	var b := PackedByteArray()
	for ch in s(x): b.append(ch.unicode_at(0) & 0xFF)
	return Marshalls.raw_to_base64(b)
static var _B64: RegEx
static func atob(x = null) -> String:   # throws on text that is not base64, as the browser's does (Godot would print an engine error)
	var t := s(x).replace(" ", "").replace("\t", "").replace("\n", "").replace("\r", "")
	if _B64 == null: _B64 = RegEx.create_from_string("^[A-Za-z0-9+/]*={0,2}$")
	if t.length() % 4 == 1 or _B64.search(t) == null:
		throw_(new_obj("Error", ["The string to be decoded is not correctly encoded."]))
		return ""
	while t.length() % 4 != 0: t += "="
	var b := Marshalls.base64_to_raw(t)
	var r := ""
	for v in b: r += String.chr(v)
	return r

static func new_obj(name: String, args: Array) -> Variant:
	var a0 = args[0] if args.size() > 0 else null
	var _mv31 = name
	if _mv31 == "RegExp":
		var r := _as_re(a0)
		var fl := s(args[1]) if args.size() > 1 and args[1] != null else (r.flags if r != null else "")
		return re(r.source if r != null else s(a0), fl)
	elif _mv31 == "Set": return JSet.new(a0)
	elif _mv31 == "Map" or _mv31 == "WeakMap": return JMap.new(a0)
	elif _mv31 == "Date": return JDate.new(clock() if a0 == null else n(a0))
	elif _mv31 == "Error": return {"__error": true, "message": s(a0) if a0 != null else ""}
	elif _mv31 == "Array": return new_array.callv(args.slice(0, 8))
	elif _mv31 == "Object": return {}
	warn("new " + name)
	return {}

# ------------------------------------------------------------------ JSON, as JavaScript writes and reads it
static func json_stringify(v = null, _replacer = null, indent = null) -> Variant:
	var ind := ""
	if typeof(indent) == TYPE_FLOAT or typeof(indent) == TYPE_INT: ind = " ".repeat(clampi(int(indent), 0, 10))
	elif typeof(indent) == TYPE_STRING: ind = indent
	if _replacer != null and typeof(_replacer) != TYPE_ARRAY: v = _rep("", v, _replacer)   # a replacer function: run it over every key first, as JavaScript does
	if v == null or typeof(v) == TYPE_CALLABLE: return null
	if ind == "":
		var fast = json_text(v)
		if fast != null: return fast
	var out := PackedStringArray()
	_js(v, ind, "", out)
	return "".join(out)

# JSON.stringify(v) through Godot's own writer (R54): json_ready makes a tree it writes the way JavaScript would
# (JavaScript's key order, whole numbers as ints, other numbers as a marked string of their JavaScript text, which
# json_text then unquotes). Godot leaves control characters raw where JavaScript escapes them as \u00XX: a text
# that has one left over is written the slow way (null here).
const _NUM := "\u0001\u0002"
static var _jnum_rx: RegEx = null
static var _jctl_rx: RegEx = null
static func json_text(v) -> Variant:
	var t________ := JSON.stringify(json_ready(v), "", false, true)
	if not t________.contains(_NUM) and not t________.contains("\u0001"):
		if _jctl_rx == null: _jctl_rx = RegEx.create_from_string("[\\x00-\\x07\\x0b\\x0e-\\x1f]")
		return null if _jctl_rx.search(t________) != null else t________
	if _jnum_rx == null:
		_jnum_rx = RegEx.create_from_string("\"\u0001\u0002([^\"]*)\"")
		_jctl_rx = RegEx.create_from_string("[\\x00-\\x07\\x0b\\x0e-\\x1f]")
	t________ = _jnum_rx.sub(t________, "$1", true)
	return null if _jctl_rx.search(t________) != null else t________

static func _jnum(x: float) -> Variant:
	if is_nan(x) or is_inf(x): return null
	if x == floor(x) and absf(x) < 1e18: return int(x)
	return _NUM + num_s(x)

static func json_ready(v) -> Variant:
	var ty := typeof(v)
	if ty == TYPE_DICTIONARY:
		var o := {}
		for k in keys(v):
			var x = v[k]
			var tx := typeof(x)
			if tx == TYPE_CALLABLE: continue
			if tx == TYPE_STRING or tx == TYPE_BOOL or tx == TYPE_NIL or tx == TYPE_INT: o[k] = x
			elif tx == TYPE_FLOAT: o[k] = _jnum(x)
			else: o[k] = json_ready(x)
		return o
	if ty == TYPE_ARRAY:
		var a := []
		a.resize(v.size())
		for i in v.size():
			var x = v[i]
			var tx := typeof(x)
			if tx == TYPE_STRING or tx == TYPE_BOOL or tx == TYPE_NIL or tx == TYPE_INT: a[i] = x
			elif tx == TYPE_FLOAT: a[i] = _jnum(x)
			elif tx == TYPE_CALLABLE: a[i] = null
			else: a[i] = json_ready(x)
		return a
	if ty == TYPE_FLOAT: return _jnum(v)
	if ty == TYPE_OBJECT:
		if v is JGetter: return json_ready(v.f.call())
		if v is JDate: return mc_toISOString(v)
		return {}
	return v

static var _esc_rx: RegEx = null
static func _quote(x: String) -> String:
	if _esc_rx == null: _esc_rx = RegEx.create_from_string("[\"\\\\\\x00-\\x1f]")
	if _esc_rx.search(x) == null: return "\"" + x + "\""   # nothing to escape: most strings
	var r := "\""
	for ch in x:
		var c := ch.unicode_at(0)
		var _mv32 = ch
		if _mv32 == "\"": r += "\\\""
		elif _mv32 == "\\": r += "\\\\"
		elif _mv32 == "\n": r += "\\n"
		elif _mv32 == "\r": r += "\\r"
		elif _mv32 == "\t": r += "\\t"
		elif _mv32 == "\b": r += "\\b"
		elif _mv32 == "\f": r += "\\f"
		else:
			if c < 0x20: r += "\\u" + ("%04x" % c)
			else: r += ch
	return r + "\""

# JSON.parse(JSON.stringify(v)) without the text: the same values (functions left out of objects and null in arrays,
# getters read, NaN and infinities null, dates as their ISO text, whole numbers as floats, other objects empty).
static func json_clone(v) -> Variant:
	var ty := typeof(v)
	if ty == TYPE_DICTIONARY:
		var o := {}
		for k in keys(v):   # JavaScript's order (index-like keys first), as the text would have it
			var x = v[k]
			var tx := typeof(x)
			if tx == TYPE_CALLABLE: continue
			if tx == TYPE_STRING or tx == TYPE_BOOL or tx == TYPE_NIL: o[k] = x
			elif tx == TYPE_FLOAT: o[k] = null if is_nan(x) or is_inf(x) else x
			else: o[k] = json_clone(x)
		return o
	if ty == TYPE_ARRAY:
		var a := []
		a.resize(v.size())
		for i in v.size():
			var x = v[i]
			var tx := typeof(x)
			if tx == TYPE_STRING or tx == TYPE_BOOL or tx == TYPE_NIL: a[i] = x
			elif tx == TYPE_FLOAT: a[i] = null if is_nan(x) or is_inf(x) else x
			elif tx == TYPE_CALLABLE: a[i] = null
			else: a[i] = json_clone(x)
		return a
	if ty == TYPE_FLOAT: return null if is_nan(v) or is_inf(v) else v
	if ty == TYPE_INT: return float(v)
	if ty == TYPE_OBJECT:
		if v is JGetter: return json_clone(v.f.call())
		if v is JDate: return mc_toISOString(v)
		return {}
	return v

static func _rep(k: String, v, f) -> Variant:   # JSON.stringify's replacer: called on the holder's key and value, then on the result's own keys
	if typeof(v) == TYPE_OBJECT and v is JGetter: v = v.f.call()
	v = fcall(f, [k, v])
	if typeof(v) == TYPE_ARRAY:
		var a := []
		for i in v.size(): a.append(_rep(str(i), v[i], f))
		return a
	if typeof(v) == TYPE_DICTIONARY:
		var o := {}
		for x in keys(v):
			if typeof(v[x]) == TYPE_CALLABLE: continue
			var y = _rep(x, v[x], f)
			if y != null or v[x] == null: o[x] = y
		return o
	return v

static func _js(v, ind: String, cur: String, out: PackedStringArray) -> void:
	var _mv33 := typeof(v)
	if _mv33 == TYPE_NIL: out.append("null")
	elif _mv33 == TYPE_BOOL: out.append("true" if v else "false")
	elif _mv33 == TYPE_FLOAT:
		out.append("null" if is_nan(v) or is_inf(v) else num_s(v))
	elif _mv33 == TYPE_INT: out.append(str(v))
	elif _mv33 == TYPE_STRING: out.append(_quote(v))
	elif _mv33 == TYPE_ARRAY:
		if v.is_empty():
			out.append("[]")
			return
		var inner := cur + ind
		out.append("[")
		for i in v.size():
			if i > 0: out.append(",")
			if ind != "": out.append("\n" + inner)
			var x = v[i]
			if x == null or typeof(x) == TYPE_CALLABLE: out.append("null")
			else: _js(x, ind, inner, out)
		if ind != "": out.append("\n" + cur)
		out.append("]")
	elif _mv33 == TYPE_DICTIONARY:
		var inner := cur + ind
		var first := true
		out.append("{")
		for k in keys(v):
			var x = v[k]
			if typeof(x) == TYPE_CALLABLE: continue
			if typeof(x) == TYPE_OBJECT and x is JGetter: x = x.f.call()
			if not first: out.append(",")
			first = false
			if ind != "": out.append("\n" + inner)
			out.append(_quote(k) + (": " if ind != "" else ":"))
			_js(x, ind, inner, out)
		if ind != "" and not first: out.append("\n" + cur)
		out.append("}")
	elif _mv33 == TYPE_OBJECT:
		if v is JDate: out.append(_quote(mc_toISOString(v)))
		else: out.append("{}")
	else: out.append("null")

# the fixed tables (godot/data/<file>.json: literals taken out of the code at translation; edited by hand since R53). Each value
# is handed out once, as parsed; a literal that runs again (in a loop) gets a fresh parse, as JavaScript would make it
# anew. The files are let go once every file's top level has run.
static var _data := {}
static var _data_plain := {}   # the files with no decimals in them, which Godot's own JSON reads exactly (rules_order.gd)
static func data_plain(files: Array) -> void:
	for f in files: _data_plain[f] = true
static func _data_file(file: String) -> Dictionary:
	var text := FileAccess.get_file_as_string("res://data/" + file + ".json")
	if text == "": warn("data file missing: " + file)
	var d = JSON.parse_string(text) if _data_plain.has(file) else json_parse(text)
	return d if d is Dictionary else {}
static func data(file: String, key_: String) -> Variant:
	var d = _data.get(file)
	if d == null:
		d = _data_file(file)
		_data[file] = d
	if not d.has(key_): d = _data_file(file)
	var v = d.get(key_)
	d.erase(key_)
	return v
static func data_done() -> void:
	_data.clear()

static var _num_rx: RegEx = null
static func json_parse(x = null, _reviver = null) -> Variant:
	var text := s(x)
	var j := JSON.new()
	if j.parse(text) != OK:
		warn("JSON.parse failed")
		return null
	# Godot reads some decimals an ulp off: the numbers that are not whole are read again exactly (see dec()), in the
	# order they appear, which is the order the parsed values are walked in. Whole numbers are exact already.
	if _num_rx == null: _num_rx = RegEx.create_from_string("\"(?:[^\"\\\\]|\\\\.)*\"|-?\\d+(?:\\.\\d+(?:[eE][+-]?\\d+)?|[eE][+-]?\\d+)")
	var toks := []
	for m in _num_rx.search_all(text):
		var t_ := m.get_string()
		if t_.begins_with("\""): continue
		var f := t_.to_float()
		if f != floor(f): toks.append(t_)
	if toks.is_empty(): return j.data
	var at := [0]
	return _from_json(j.data, toks, at)

static func _from_json(v, toks: Array, at: Array) -> Variant:   # the numbers that are not whole, made exact
	var ty := typeof(v)
	if ty == TYPE_ARRAY:
		for i in v.size():
			var x = v[i]
			var tx := typeof(x)
			if tx == TYPE_ARRAY or tx == TYPE_DICTIONARY: _from_json(x, toks, at)
			elif tx == TYPE_FLOAT and x != floor(x): v[i] = _num_tok(x, toks, at)
	elif ty == TYPE_DICTIONARY:
		for k in v:
			var x = v[k]
			var tx := typeof(x)
			if tx == TYPE_ARRAY or tx == TYPE_DICTIONARY: _from_json(x, toks, at)
			elif tx == TYPE_FLOAT and x != floor(x): v[k] = _num_tok(x, toks, at)
	elif ty == TYPE_FLOAT and v != floor(v): return _num_tok(v, toks, at)
	return v

static func _num_tok(x, toks: Array, at: Array) -> float:
	var i: int = at[0]
	at[0] = i + 1
	if i < toks.size():
		var t_: String = toks[i]
		if t_.contains(".") or t_.contains("e") or t_.contains("E"): return dec(t_)
	return float(x)

# ------------------------------------------------------------------ a profiler for the generated code (JS2GD_PROF=1)
static var _pst := []
static var prof := {}
static func prof_in(name: String) -> void:
	_pst.append([name, Time.get_ticks_usec(), 0])
static func prof_out() -> void:
	var e = _pst.pop_back()
	var dt: int = Time.get_ticks_usec() - e[1]
	var r = prof.get(e[0])
	if r == null:
		r = [0, 0, 0]
		prof[e[0]] = r
	r[0] += 1
	r[1] += dt - e[2]
	var nested := false
	for x in _pst:
		if x[0] == e[0]: nested = true
	if not nested: r[2] += dt
	if not _pst.is_empty(): _pst.back()[2] += dt
static func prof_dump(top: int = 40) -> void:
	var ks := prof.keys()
	ks.sort_custom(func(a, b): return prof[a][1] > prof[b][1])
	printerr("self ms / total ms / calls")
	for k in ks.slice(0, top): printerr("%8.1f %8.1f %8d  %s" % [prof[k][1] / 1000.0, prof[k][2] / 1000.0, prof[k][0], k])
