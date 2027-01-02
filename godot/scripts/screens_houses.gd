extends "res://scripts/screens_hero.gd"
## B6: the town houses (Pit, crypt, Library, Temple) and the dawn page drawn as boards: the choice first, its meaning on
## hover or on the picked one's card. The data is game/screens_houses.gd's; the pieces are the army and hero boards'.

const Hud = preload("res://scripts/hud.gd")
const TAC_SIGN := {"none": ["ws", "hd"], "focus": ["cb", "cmd_striker"], "guard": ["cb", "guard"], "mend": ["cb", "mend"], "fury": ["cb", "frenzy"]}
const JOB_SIGN := {"farm": ["sk", "robber"], "exp": ["own", "map"], "rest": ["job", "rest"], "tend": ["job", "tend"], "hold": ["rec", "siege"], "climb": ["rec", "tower"],
	"crypt": ["crypt", "room:hall"], "pit": ["rec", "hit"], "study": ["coin", "rp"], "bounty": ["cb", "cmd_striker"]}
const TREE_COL := {"anatomy": Color("d8cfbd"), "occult": Color("8fb070"), "logistics": Color("c9a24a"), "warfare": Color("c8584a")}
const TREE_SIGN := {"anatomy": ["ws", "ar"], "occult": ["cb", "curse"], "logistics": ["own", "map"], "warfare": ["rec", "siege"]}
const NODE_SIGN := {"clean": ["cb", "strike"], "sinew": ["ws", "ar"], "wind": ["cb", "mend"], "drills": ["rec", "hit"], "yard": ["rec", "level"], "soft": ["rec", "survive"], "deathless": ["sk", "deathless"], "perfect": ["sk", "mastery"],
	"manalines": ["cb", "siphon"], "ledgerm": ["cb", "soul"], "corr": ["cb", "curse"], "lens": ["coin", "shards"], "wells": ["sk", "soulwell"], "weights": ["cb", "ult"], "grammar": ["rec", "rewrite"], "wardmind": ["cb", "ward"], "ink": ["sk", "scholar"],
	"ledger": ["rec", "hoard"], "cold": ["cb", "chill"], "roads": ["own", "map"], "salted": ["coin", "salt"], "tithe": ["coin", "seal"], "supply": ["rec", "streak"], "grand": ["rec", "siege"], "necro": ["own", "h-necro"],
	"notes": ["rec", "rewrite"], "weak": ["cb", "cmd_striker"], "siegecraft": ["rec", "siege"], "doctrine": ["cb", "guard"], "college": ["own", "h-army"], "iron": ["ws", "pl"], "legion": ["rec", "minion"]}
const DEED_SIGN := {"exp": ["own", "map"], "lines": ["coin", "parts"], "map": ["own", "h-valley"], "nem": ["rec", "skull"], "pit": ["rec", "hit"], "research": ["coin", "rp"], "workshop": ["ws", "ar"]}
const PLAN_SIGN := {"tower": ["rec", "tower"], "board": ["rec", "rewrite"], "study": ["coin", "rp"], "pit": ["rec", "hit"], "map": ["own", "map"], "hold": ["rec", "siege"]}
const WEEK_SIGN := {"siege": ["rec", "siege"], "siege~": ["rec", "siege"], "rival": ["cb", "spear"], "bm": ["coin", "seal"], "tour": ["ws", "cr"], "fest": ["cb", "frenzy"], "trial": ["sk", "deathless"], "lapse": ["job", "lapse"], "crypt": ["crypt", "room:treasure"]}
const WEEK_COL := {"siege": Color("d0604a"), "siege~": Color("8a5a4c"), "rival": Color("d0604a"), "crypt": Color("d0604a"), "tour": Color("d8b24a"), "fest": Color("e0a040"), "bm": Color("c9a24a")}
const SEASON_COL := {"thaw": Color("6f8f5a"), "sun": Color("c9963a"), "harvest": Color("a8642e"), "dark": Color("7f8a90")}
const DUE_SIGN := {"siege": ["rec", "siege"], "rival": ["cb", "spear"], "board": ["rec", "rewrite"], "crypt": ["crypt", "room:treasure"], "bm": ["coin", "seal"], "pit": ["ws", "cr"], "fest": ["cb", "frenzy"], "wx": ["wx", ""]}
const BAD_COL := Color("d0604a")


func build(d: Dictionary, width: float) -> Control:
	match str(d.k):
		"ptboard":
			return _pit(d, width)
		"crboard":
			return _crypt(d, width)
		"lbboard":
			return _library(d, width)
		"tpboard":
			return _temple(d, width)
	return _dawn_page(d, width)


# ------------------------------------------------------------------ pieces
func _sign(ci: CanvasItem, sg: Array, c: Vector2, r: float, col: Color) -> void:   # these pages' own few signs, else the shared ones
	var g := str(sg[1])
	if str(sg[0]) == "coin":   # in the page's ink: lit, plain or shut
		s._coin_glyph(ci, g, c, r * 0.9, col)
	elif str(sg[0]) != "job":
		_glyph(ci, sg, c, r, col)
	elif g == "rest":   # a candle put out
		ci.draw_rect(Rect2(c + Vector2(-0.3, -0.15) * r, Vector2(0.6, 0.95) * r), col)
		ci.draw_rect(Rect2(c + Vector2(-0.75, 0.8) * r, Vector2(1.5, 0.18) * r), col)
		ci.draw_polyline(PackedVector2Array([c + Vector2(0, -0.2) * r, c + Vector2(-0.15, -0.5) * r, c + Vector2(0.18, -0.72) * r, c + Vector2(-0.05, -1.05) * r]), col.darkened(0.2), 1.5, true)
	elif g == "tend":   # a sprout over its mound
		ci.draw_arc(c + Vector2(0, 1.0) * r, r * 0.85, PI * 1.08, PI * 1.92, 16, col, 2.5)
		ci.draw_line(c + Vector2(0, 0.2) * r, c + Vector2(0, -0.6) * r, col, 2.0)
		for x in [-1.0, 1.0]:
			ci.draw_colored_polygon(PackedVector2Array([c + Vector2(0, -0.35) * r, c + Vector2(0.75 * x, -0.95) * r, c + Vector2(0.6 * x, -0.3) * r]), col)
	else:   # crossed out
		for x in [-1.0, 1.0]:
			ci.draw_line(c + Vector2(-0.7 * x, -0.7) * r, c + Vector2(0.7 * x, 0.7) * r, col, 2.5)


func _ink(t: Dictionary) -> Color:   # a tile's word and sign: chosen, plain, shut
	if not bool(t.get("on", true)) and not t.get("sel", false):
		return Gothic.DIM.darkened(0.45)
	return Gothic.GOLD if t.get("sel", false) else Gothic.BONE.darkened(0.12)


func _mini(t: Dictionary, w := 54.0, pic := 42) -> Button:   # a face alone: its level, its role and its health; the name on hover
	var b := _press_btn(t, Vector2(w, pic + 18))
	var fr := _quiet(main._pic_frame(t.get("ic", {}), pic))
	fr.position = Vector2(roundf((w - pic - 8.0) / 2.0), 4)
	b.add_child(fr)
	var hf := Gothic.heading_font()
	var rc: Color = s.ROLE_COL.get(str(t.get("role", "")), Gothic.DIM)
	_over(b, func(g):
		var lv := str(int(t.get("lvl", 0)))
		var at := Vector2(w - 5.0 - hf.get_string_size(lv, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM).x, 15)
		g.draw_string_outline(hf, at, lv, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, 5, Color("0b0908"))
		g.draw_string(hf, at, lv, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.BONE)
		s._sign_disc(g, _role_sign(str(t.get("role", ""))), Vector2(11, pic + 3), 8.0, rc)
		var f := clampf(float(t.get("hp", 1)) / maxf(1.0, float(t.get("maxHp", 1))), 0.0, 1.0)
		g.draw_rect(Rect2(5, pic + 13, w - 10, 2), Color("0c0a08"))
		g.draw_rect(Rect2(5, pic + 13, (w - 10) * f, 2), s._hp_col({"hp": t.get("hp", 1), "maxHp": t.get("maxHp", 1)})))
	if t.get("dim", false):
		b.modulate = Color(0.7, 0.67, 0.65)
	return b


func _minis(tiles: Array, width: float, w := 54.0, pic := 42) -> Control:
	var g := GridContainer.new()
	g.columns = maxi(1, int((width + 4.0) / (w + 4.0)))
	g.add_theme_constant_override("h_separation", 4)
	g.add_theme_constant_override("v_separation", 4)
	for t in tiles:
		g.add_child(_mini(t, w, pic))
	return g


func _hollow(sz: Vector2, tip := "", col := Color("4a3d31")) -> Control:   # a place no one stands in yet
	var g := Control.new()
	g.custom_minimum_size = sz
	g.mouse_filter = Control.MOUSE_FILTER_PASS
	g.tooltip_text = Gothic.wrap_tip(tip)
	g.draw.connect(func():
		g.draw_rect(Rect2(Vector2.ONE, sz - Vector2(2, 2)), Color("0d0b09"))
		_dashed(g, Rect2(Vector2.ONE, sz - Vector2(2, 2)), col))
	return g


func _dashed(ci: CanvasItem, r: Rect2, col: Color) -> void:
	for e in [[r.position, Vector2(r.end.x, r.position.y)], [Vector2(r.end.x, r.position.y), r.end], [r.end, Vector2(r.position.x, r.end.y)], [Vector2(r.position.x, r.end.y), r.position]]:
		ci.draw_dashed_line(e[0], e[1], col, 1.5, 5.0)


func _word_tile(t: Dictionary, sg: Array, w: float, h := 58.0) -> Button:   # a drawn sign, its name in at most two lines under it
	var b := _press_btn(t, Vector2(w, h))
	var col := _ink(t)
	_over(b, func(g): _sign(g, sg, Vector2(g.size.x / 2.0, 16), 9.5, col))
	var l: Label = s._over_label(b, str(t.name), col, Gothic.NOTE, Rect2(2, 29, 0, h - 31), Gothic.body_font())
	_two_lines(l)
	return b


func _even(tiles: Array, width: float, make: Callable, sep := 5.0) -> Control:   # tiles that share a line evenly
	var r := _row(int(sep))
	var w := floorf((width - sep * (tiles.size() - 1)) / maxi(1, tiles.size()))
	for t in tiles:
		var b: Control = make.call(t, w)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		r.add_child(b)
	return r


func _coin_btn(b: Dictionary, coin := "gold") -> Button:   # a button with its price in its own coin after the word
	var n := float(b.get("tok" if coin == "tok" else "gold", 0.0))
	var btn: Button = s._small(s._btn(b))
	if b.get("warn", false):
		btn.add_theme_color_override("font_color", Color("e0603a"))
	if n <= 0.0:
		return btn
	var f := Gothic.body_font()
	var txt: String = s.num(n)
	var tail := f.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE).x + 26.0
	for st in ["normal", "hover", "pressed", "disabled"]:
		var sb: StyleBox = btn.get_theme_stylebox(st).duplicate()
		sb.content_margin_right = tail + 15.0
		btn.add_theme_stylebox_override(st, sb)
	var ink := Gothic.GOLD if b.get("on", true) else Gothic.DIM
	_over(btn, func(g):
		var y: float = g.size.y / 2.0
		s._coin_glyph(g, coin, Vector2(g.size.x - tail - 1.0, y), 6.5, s.COIN_COL.get(coin, Gothic.GOLD) if b.get("on", true) else Gothic.DIM)
		g.draw_string(f, Vector2(g.size.x - tail + 10.0, y + 5.0), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NOTE, ink))
	return btn


func _report(x: Dictionary, v: Container, width: float) -> void:   # the last fight in one line; pressed, it folds out blow by blow
	var col := GOOD if x.won else BAD_COL
	var t := {"a": x.get("a", ""), "k": x.get("k"), "on": x.has("a"), "tip": str(x.m) + ("\n" + str(x.tip) if x.has("tip") else "")}
	var b := _press_btn(t, Vector2(width, 30))
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_over(b, func(g):
		s._sign_disc(g, ["rec", "level"] if x.won else ["rec", "skull"], Vector2(17, 15), 10.0, col)
		if x.has("a"):
			var c := Vector2(g.size.x - 14, 15)
			var up := -1.0 if x.open else 1.0
			g.draw_colored_polygon(PackedVector2Array([c + Vector2(-5, -3 * up), c + Vector2(5, -3 * up), c + Vector2(0, 4 * up)]), Gothic.DIM))
	var l: Label = s._over_label(b, str(x.h) + "  ·  " + str(x.m), Gothic.BONE.darkened(0.08), Gothic.NOTE, Rect2(34, 0, 0, 30), Gothic.body_font())
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	v.add_child(b)
	if not x.has("log"):
		return
	var g := GridContainer.new()
	g.columns = 2 if width >= 560.0 else 1
	g.add_theme_constant_override("h_separation", 14)
	g.add_theme_constant_override("v_separation", 0)
	for m in x.log:
		var w := _para(str(m), Gothic.DIM, Gothic.NOTE)
		w.custom_minimum_size.x = 60
		g.add_child(w)
	v.add_child(g)


func _then(first: String, a: String, k) -> void:   # one press, then another
	var m := main
	await m._press(first)
	await m._press(a, k)


# ------------------------------------------------------------------ the Bone Pit
func _pit(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(s._head_row(_head(d), [_word(str(d.at), Gothic.GOLD, Gothic.TEXT), _sum(float(d.tok), "tok", false, str(d.tok_t))]))
	v.add_child(_ladder(d.ladder, width))
	s._news(d, v)
	if d.has("last"):
		_report(d.last, v, width)
	if d.has("tour"):
		v.add_child(_bracket(d.tour))
	if d.has("rem"):
		var r := _row(10)
		r.add_child(_para(str(d.rem.t), Gothic.BONE, Gothic.NOTE))
		r.add_child(s._small(s._btn(d.rem.btn)))
		v.add_child(r)
	if d.has("step"):
		_turns(d.step, v, width)
	elif d.has("bout"):
		_bout(d.bout, v, width, str(d.get("crown", "")))
	v.add_child(_exhibition(d.ex, width))
	if d.has("shop"):
		_shop(d.shop, v, width)
	if d.has("rest"):
		s.page.render(v, d.rest, width)
	if d.has("val"):
		_valley(d.val, v)
	return v


func _ladder(l: Array, width: float) -> Control:   # the thirty champions: a shield a rank, six rungs after it, lit as they fall
	return _even(l, width, func(r, w):
		var col: Color = s.PIT_COL[int(r.ri)]
		var n := int(r.n)
		var lit: bool = n > 0 or r.on
		return _draw_box(Vector2(w, 24), func(g):
			_shield(g, Vector2(11, 12), 10.0, col.darkened(0.6) if lit else Color("0d0b09"), col if lit else Color("4a4035"))
			var st: float = (g.size.x - 30.0) / 6.0
			for i in 6:
				var box := Rect2(26.0 + i * st, 8, st - 3.0, 8)
				g.draw_rect(box, col.darkened(0.1) if i < n else Color("0d0b09"))
				g.draw_rect(box, Gothic.GOLD if r.on and i == n else (col if i < n else Color("3f372e")), false, 1.5), str(r.tip)), 8.0)


func _bracket(t: Dictionary) -> Control:   # who is left in the tournament
	var f := _flow(5)
	f.add_child(_draw_box(Vector2(24, 24), func(g): s._ws_glyph(g, "cr", Vector2(12, 13), 9.0, Gothic.GOLD), str(t.t)))
	f.add_child(_word(str(t.t), Gothic.GOLD, Gothic.TEXT))
	for w in t.who:
		f.add_child(_tag(str(w.n), Gothic.GOLD if w.me else Gothic.BONE))
	return f


func _bout(d: Dictionary, v: Container, width: float, crown: String) -> void:   # your side, theirs across from it; who can go in, the order, the bet
	var mid := 74.0 if width >= 640.0 else 44.0
	var sw := floorf((width - mid - 16.0) / 2.0)
	var r := _row(8)
	var n := int(d.n)
	var mine := []
	for i in n:
		mine.append(d.mine[i] if i < d.mine.size() else {})
	r.add_child(_corner(str(d.you), "%d/%d" % [d.mine.size(), n], Gothic.GOLD, mine, sw, false, crown))
	var p := float(d.get("odds", -1.0))
	r.add_child(_versus(p, mid))
	var col: Color = s.PIT_COL[int(d.ri)]
	r.add_child(_corner(str(d.foe), main.T("Lv") + " " + str(int(d.lvl)), col, d.team, sw, true, str(d.sub)))
	v.add_child(r)
	v.add_child(_minis(d.pool, width))
	var row := _row(12)
	v.add_child(row)
	var tac := _row(4)
	tac.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tac.size_flags_stretch_ratio = 1.7
	for t in d.tacs:
		var b := _word_tile(t, TAC_SIGN.get(str(t.g), ["cb", "sgn"]), 0.0, 64.0)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		tac.add_child(b)
	row.add_child(tac)
	var bets := _row(4)
	bets.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	for t in d.bets:
		bets.add_child(_bet(t, str(d.bet_w)))
	row.add_child(bets)
	var go := _row(8)
	for b in d.go:
		go.add_child(s._btn(b))
	var said := str(d.get("done", d.get("ask", d.get("pays", ""))))
	if said != "":
		go.add_child(_para(said, Gothic.GOLD if d.has("pays") else Gothic.DIM, Gothic.NOTE))
	v.add_child(go)


func _bet(t: Dictionary, word: String) -> Button:   # what you stake: nothing, or a purse
	var x := t.duplicate()
	x["tip"] = word + ": " + (str(t.name) if float(t.n) <= 0.0 else s.num(t.n))
	var b := _press_btn(x, Vector2(0, 64))
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var col := _ink(t)
	var none := float(t.k) == 0.0
	_over(b, func(g):
		var c := Vector2(g.size.x / 2.0, 17)
		if none:
			g.draw_arc(c, 8, 0, TAU, 24, col.darkened(0.2), 2.0, true)
			g.draw_line(c + Vector2(-6, 6), c + Vector2(6, -6), col.darkened(0.2), 2.0)
		else:
			for i in (1 if float(t.k) < 0.07 else 3):
				s._coin_glyph(g, "gold", c + Vector2(0, 4 - i * 5), 8.0, Gothic.GOLD))
	s._over_label(b, str(t.name) if none else s.num(t.n), col, Gothic.NOTE, Rect2(2, 32, 0, 20), Gothic.body_font())
	return b


func _versus(p: float, w: float) -> Control:   # the odds between them, once a bet asks for them
	return _draw_box(Vector2(w, 100), func(g):
		var c := Vector2(w / 2.0, 50)
		g.draw_string(Gothic.heading_font(), c + Vector2(-w / 2.0, 4), "VS", HORIZONTAL_ALIGNMENT_CENTER, w, Gothic.HEAD, Gothic.BLOOD.lightened(0.2))
		if p < 0.0:
			return
		g.draw_rect(Rect2(4, 68, (w - 8) * p, 6), Color("c9a227"))
		g.draw_rect(Rect2(4 + (w - 8) * p, 68, (w - 8) * (1.0 - p), 6), Color("7a2a24"))
		g.draw_string(Gothic.body_font(), Vector2(0, 90), Gothic.pct(roundi(p * 100.0)), HORIZONTAL_ALIGNMENT_CENTER, w, Gothic.NOTE, Gothic.GOLD))


func _corner(name: String, sub: String, col: Color, team: Array, w: float, foe: bool, tip: String) -> Control:   # one side of the ring: who fights for it
	var p: PanelContainer = s._card_box(col.darkened(0.35), 2)
	p.custom_minimum_size.x = w
	p.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := _col(6)
	p.add_child(v)
	var h := _row(8)
	var nm: Label = s._label(name, col.lightened(0.15), Gothic.TEXT, Gothic.heading_font(), false)
	nm.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	nm.clip_text = true
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(nm)
	if tip != "" and not foe:   # the Crown of the Pit is yours
		h.add_child(_draw_box(Vector2(20, 20), func(g): s._ws_glyph(g, "cr", Vector2(10, 11), 8.0, Gothic.GOLD), tip))
	h.add_child(_word(sub, Gothic.DIM, Gothic.NOTE))
	v.add_child(h)
	if foe:
		h.tooltip_text = Gothic.wrap_tip(name + "\n" + tip)
		h.mouse_filter = Control.MOUSE_FILTER_PASS
	var r := _row(6)
	r.alignment = BoxContainer.ALIGNMENT_CENTER
	var fw := floorf((w - 26.0) / maxi(1, team.size())) - 5.0
	for f in team:
		if foe:
			r.add_child(_foe(f, minf(86.0, fw)))
		elif f.is_empty():
			r.add_child(_hollow(Vector2(minf(78.0, fw), 90), L_UiSigns.word("team")))
		else:
			r.add_child(_face(f, minf(78.0, fw)))
	v.add_child(r)
	return p


func _foe(f: Dictionary, w := 86.0) -> Control:   # one of theirs: face, role, attack and health
	var b := Panel.new()
	b.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	b.custom_minimum_size = Vector2(w, 90)
	b.tooltip_text = Gothic.wrap_tip(str(f.tip))
	var fr := _quiet(main._pic_frame(f.ic, 50))
	fr.position = Vector2(w / 2.0 - 29.0, 2)
	b.add_child(fr)
	var rc: Color = s.ROLE_COL.get(str(f.role), Gothic.DIM)
	var bf := Gothic.body_font()
	var half := w / 2.0
	_over(b, func(g):
		s._sign_disc(g, _role_sign(str(f.role)), Vector2(w / 2.0 - 27.0, 50), 9.0, rc)
		if str(f.tr) != "":   # it has a trait: a red seal
			g.draw_circle(Vector2(w / 2.0 + 27.0, 50), 5.0, Gothic.BLOOD.lightened(0.15))
		if w < 80.0:   # no room for both: the attack is on hover
			s._heart(g, Vector2(half - 14.0, 80), 8.0, Color("b0443a"))
			g.draw_string(bf, Vector2(half - 6.0, 85), s.num(f.hp), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.BONE)
			return
		s._cb_glyph(g, "strike", Vector2(6, 80), 6.0, Gothic.BONE.darkened(0.2))
		g.draw_string(bf, Vector2(13, 85), s.num(f.atk), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.BONE)
		s._heart(g, Vector2(half + 5.0, 80), 8.0, Color("b0443a"))
		g.draw_string(bf, Vector2(half + 12.0, 85), s.num(f.hp), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.BONE))
	var l: Label = s._over_label(b, str(f.name), Gothic.BONE.darkened(0.1), Gothic.NOTE, Rect2(0, 58, 0, 16), bf)
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	return b


func _turns(d: Dictionary, v: Container, width: float) -> void:   # a bout fought a turn at a time: both sides' health, what the turn did, the next order
	v.add_child(s._head_row(s._label(str(d.h), Gothic.GOLD, Gothic.TEXT, Gothic.heading_font(), false), [s._small(s._btn(d.all))]))
	var r := _row(8)
	var w := floorf((width - 60.0) / 2.0)
	r.add_child(_line_up(d.mine, w, Gothic.GOLD))
	var x := _versus(-1.0, 44.0)
	r.add_child(x)
	r.add_child(_line_up(d.foes, w, Color("a8483c")))
	v.add_child(r)
	if not d.said.is_empty():
		v.add_child(_para("  ·  ".join(PackedStringArray(d.said)), Gothic.DIM, Gothic.NOTE))
	v.add_child(s._sub(str(d.ask)))
	v.add_child(_even(d.tacs, width, func(t, tw): return _word_tile(t, TAC_SIGN.get(str(t.g), ["cb", "sgn"]), tw, 64.0)))


func _line_up(l: Array, w: float, col: Color) -> Control:
	var p: PanelContainer = s._card_box(col.darkened(0.35), 2)
	p.custom_minimum_size.x = w
	p.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := _col(6)
	p.add_child(v)
	for u in l:
		var dead := float(u.hp) <= 0.0
		var r := _row(8)
		r.add_child(_quiet(main._pic_frame(u.ic, 40)))
		var c := _col(4)
		c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		c.add_child(s._head_row(_word(str(u.name), Gothic.BONE, Gothic.TEXT), [_word(str(u.down) if dead else "%s/%s" % [s.num(u.hp), s.num(u.maxHp)], BAD_COL if dead else Gothic.DIM, Gothic.NOTE)]))
		c.add_child(s._bar(float(u.hp) / maxf(1.0, float(u.maxHp)), s._hp_col(u), 8))
		r.add_child(c)
		if dead:
			r.modulate = Color(0.6, 0.55, 0.53)
		v.add_child(r)
	return p


func _exhibition(d: Dictionary, width: float) -> Control:   # today's two champions: a bet on either is one press
	var v := _col(4)
	v.add_child(s._sub(str(d.h)))
	var r := _row(8)
	var slim := width < 900.0   # large text in a small window: the name over the faces
	var gap := 50.0 if slim else 74.0
	var w := floorf((width - gap - 16.0) / 2.0)
	for i in 2:
		var x: Dictionary = d.sides[i]
		var col: Color = s.PIT_COL[int(x.ri)]
		var out: bool = d.has("won") and int(d.won) != i
		var box: PanelContainer = s._card_box(col.darkened(0.4), 2)
		box.custom_minimum_size.x = w
		box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var h := _row(6)
		var up := _col(3)
		up.add_child(h)
		box.add_child(up)
		for f in x.ics:
			var fr := _quiet(main._pic_frame(f.ic, 26 if slim else 32))
			fr.mouse_filter = Control.MOUSE_FILTER_PASS
			fr.tooltip_text = Gothic.wrap_tip(str(f.tip))
			fr.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			h.add_child(fr)
		var c := _col(0)
		c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		var nm: Label = s._label(str(x.name), Gothic.BONE, Gothic.NOTE, Gothic.heading_font(), false)
		nm.clip_text = true
		nm.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		s._fit(nm)
		c.add_child(nm)
		c.add_child(_word(main.T("Lv") + " " + str(int(x.lvl)), col, Gothic.NOTE))
		if slim:
			up.add_child(c)
			up.move_child(c, 0)
			var space := Control.new()
			space.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			h.add_child(space)
		else:
			h.add_child(c)
		if x.has("btn"):
			var t: Dictionary = x.btn
			var b := _press_btn(t, Vector2(84, 40))
			b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			var ink := _ink(t)
			_over(b, func(g):   # what goes in, what comes back
				s._coin_glyph(g, "gold", Vector2(12, 20), 7.0, Gothic.GOLD if t.on else Gothic.DIM)
				g.draw_string(Gothic.body_font(), Vector2(23, 17), s.num(t.bet), HORIZONTAL_ALIGNMENT_LEFT, 60, Gothic.NUM, ink)
				g.draw_string(Gothic.body_font(), Vector2(23, 33), "→ " + s.num(t.pays), HORIZONTAL_ALIGNMENT_LEFT, 62, Gothic.NUM, GOOD if t.on else Gothic.DIM))
			h.add_child(b)
		if out:
			box.modulate = Color(0.6, 0.56, 0.54)
		r.add_child(box)
		if i == 0:
			var p := float(d.odds)
			r.add_child(_draw_box(Vector2(gap, 40), func(g):
				var bw := gap - 4.0
				g.draw_rect(Rect2(2, 17, bw * p, 7), Color("c9a227"))
				g.draw_rect(Rect2(2 + bw * p, 17, bw * (1.0 - p), 7), Color("7a2a24"))
				g.draw_string(Gothic.body_font(), Vector2(2, 38), Gothic.pct(roundi(p * 100.0)), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Color("d8ba5a"))
				g.draw_string(Gothic.body_font(), Vector2(gap / 2.0, 38), Gothic.pct(roundi((1.0 - p) * 100.0)), HORIZONTAL_ALIGNMENT_RIGHT, gap / 2.0 - 2.0, Gothic.NUM, Color("c0766a")), L_UiSigns.word("odds")))
	v.add_child(r)
	if d.has("res"):
		v.add_child(_para(str(d.res), GOOD if d.good else BAD_COL, Gothic.NOTE))
	return v


func _shop(d: Dictionary, v: Container, width: float) -> void:   # the champions you beat, by face; the picked one's body whole or in parts; a trait for your fighter
	v.add_child(s._sub(str(d.h)))
	if not d.tiles.is_empty():
		var g := GridContainer.new()
		g.columns = maxi(1, int((width + 4.0) / 50.0))
		g.add_theme_constant_override("h_separation", 4)
		g.add_theme_constant_override("v_separation", 4)
		for t in d.tiles:
			var b := _press_btn(t, Vector2(46, 46))
			var fr := _quiet(main._pic_frame(t.ic, 32))
			fr.position = Vector2(3, 3)
			b.add_child(fr)
			g.add_child(b)
		v.add_child(g)
		var f := _flow(8)
		f.add_child(s._label(str(d.name), Gothic.GOLD, Gothic.TEXT, Gothic.heading_font(), false))
		f.add_child(_word(str(d.sub), Gothic.DIM, Gothic.NOTE))
		for b in d.btns:
			f.add_child(_coin_btn(b, "tok"))
		v.add_child(f)
	if d.has("none"):
		v.add_child(_para(str(d.none), Gothic.DIM, Gothic.NOTE))
	if d.has("re"):
		var f := _flow(6)
		f.add_child(_word(str(d.re_h), Gothic.DIM, Gothic.NOTE))
		for b in d.re:
			f.add_child(_coin_btn(b, "tok"))
		v.add_child(f)


func _valley(d: Dictionary, v: Container) -> void:   # friends, haters and nemeses the valley sent to the Pit
	var b: Button = s._small(s._btn(d.btn))
	v.add_child(s._head_row(s._sub(str(d.h)), [b]))
	for x in d.rows:
		var c := str(x.c)
		var r := _row(8)
		r.add_child(_draw_box(Vector2(22, 22), func(g): s._sign_disc(g, ["rec", "skull"] if c == "nem" else (["cb", "guard"] if c == "ok" else ["cb", "spear"]), Vector2(11, 11), 10.0, GOOD if c == "ok" else BAD_COL), L_UiSigns.word({"nem": "nem", "ok": "friend"}.get(c, "hater"))))
		r.add_child(_para(str(x.t), Gothic.BONE, Gothic.NOTE))
		if x.has("tip"):
			r.tooltip_text = Gothic.wrap_tip(str(x.tip))
			r.mouse_filter = Control.MOUSE_FILTER_STOP
		v.add_child(r)


# ------------------------------------------------------------------ the crypt
func _crypt(d: Dictionary, width: float) -> Control:
	var v := _col()
	v.add_child(s._head_row(_head(d), [_fact(["cb", "guard"], str(int(d.won)), Gothic.GOLD, str(int(d.won)) + " " + str(d.won_w)), s._small(s._btn(d.def))]))
	s._news(d, v)
	v.add_child(_due_box(d.due))
	if d.has("last"):
		_report(d.last, v, width)
	v.add_child(_plan(d, width))
	var p: Dictionary = d.pan
	var pl := _plate(width)
	v.add_child(pl[0])
	if p.has("dig"):
		_dig_card(p, pl[1], pl[2])
	else:
		_room_card(p, pl[1], pl[2])
	return v


func _due_box(d: Dictionary) -> Control:   # when they come
	if not d.now:
		return _para(str(d.t), Gothic.DIM, Gothic.NOTE)
	var p: PanelContainer = s._card_box(BAD_COL, 3)
	var r := _row(10)
	p.add_child(r)
	r.add_child(_draw_box(Vector2(26, 26), func(g): s._sign_disc(g, ["rec", "skull"], Vector2(13, 13), 12.0, BAD_COL), str(d.t)))
	r.add_child(_para(str(d.t) + (" " + str(d.sub) if d.has("sub") else ""), Gothic.BONE, Gothic.TEXT))
	if d.has("btn"):
		r.add_child(s._small(s._btn(d.btn)))
	return p


func _plan(d: Dictionary, width: float) -> Control:   # the rooms from the stair to the treasure, who stands in each, what is set; the passage runs through them
	var n: int = d.rooms.size() + (1 if d.has("dig") else 0)
	var gap := 10.0
	var fit := clampi(int((width + gap) / (106.0 + gap)), 1, maxi(1, n))
	var v := _col(8)
	var w := floorf((width - gap * (fit - 1)) / fit)
	var list: Array = d.rooms.duplicate()
	if d.has("dig"):   # a new room goes in before the treasure
		list.insert(maxi(0, list.size() - 1), d.dig)
	var row: HBoxContainer
	for i in list.size():
		if i % fit == 0:
			row = _row(0)
			v.add_child(row)
		else:
			row.add_child(_draw_box(Vector2(gap, 128), func(g):
				g.draw_rect(Rect2(0, 38, gap, 12), Color("0b0908"))
				g.draw_line(Vector2(0, 38), Vector2(gap, 38), Color("5a4c3e"), 1.0)
				g.draw_line(Vector2(0, 50), Vector2(gap, 50), Color("5a4c3e"), 1.0), L_UiSigns.word("passage")))
		var b := _room(list[i], w, d) if list[i].has("i") else _dig_tile(list[i], w)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL if list.size() <= fit else Control.SIZE_FILL
		row.add_child(b)
	return v


func _room(r: Dictionary, w: float, d: Dictionary) -> Button:
	var b := _press_btn(r, Vector2(w, 128))
	var sel := bool(r.sel)
	var chest := str(r.t) == "treasure"
	var gc: Color = Gothic.GOLD if sel or chest else Gothic.BONE.darkened(0.15)
	var tm := int(d.tmax)
	_over(b, func(g):
		var mid: float = g.size.x / 2.0
		g.draw_rect(Rect2(6, 6, mid * 2.0 - 12, 48), Color("0a0807"))
		s._crypt_glyph(g, "room:" + str(r.t), Vector2(mid, 30), 14.0, gc if not chest else Color("c9a227"))
		g.draw_string(Gothic.heading_font(), Vector2(10, 20), str(int(r.i) + 1), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, gc.darkened(0.2))
		if str(r.share) != "":   # what share of your gold lies in it
			g.draw_string(Gothic.heading_font(), Vector2(0, 50), str(r.share), HORIZONTAL_ALIGNMENT_RIGHT, mid * 2.0 - 10, Gothic.NUM, Gothic.GOLD)
		for k in tm:   # the traps set in it
			var q := Vector2(mid - (tm - 1) * 13.0 + k * 26.0, 116)
			if k < r.traps.size():
				s._crypt_glyph(g, "trap:" + str(r.traps[k]), q, 8.0, Color("d0604a"))
			else:
				g.draw_circle(q, 2.0, Color("3f372e")))
	var l: Label = s._over_label(b, str(r.name), gc, Gothic.NOTE, Rect2(3, 54, 0, 17), Gothic.body_font())
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	var pm := int(d.pmax)
	var who := _row(4)   # its posts, by face
	who.alignment = BoxContainer.ALIGNMENT_CENTER
	who.set_anchors_preset(Control.PRESET_TOP_WIDE)
	who.offset_top = 72
	for k in pm:
		who.add_child(main._pic_frame(r.posts[k].ic, 22) if k < r.posts.size() else _draw_box(Vector2(30, 30), func(g): g.draw_rect(Rect2(2, 2, 26, 26), Color("332b24"), false, 1.0)))
	b.add_child(_quiet(who))
	b.set_drag_forwarding(Callable(), func(_at, x) -> bool: return x is Dictionary and x.has("post") and r.posts.size() < pm, func(_at, x) -> void: main._press("crpost", str(x.post) + ":" + str(int(r.i))))
	return b


func _dig_tile(t: Dictionary, w: float) -> Button:   # bare rock where the next room goes
	var b := _press_btn(t, Vector2(w, 128))
	var col := Gothic.GOLD if t.sel else Gothic.DIM
	for st in ["normal", "hover"]:
		var sb: StyleBoxFlat = b.get_theme_stylebox(st).duplicate()
		sb.set_border_width_all(0)
		b.add_theme_stylebox_override(st, sb)
	_over(b, func(g):
		_dashed(g, Rect2(1, 1, g.size.x - 2, g.size.y - 2), col.darkened(0.2))
		_glyph(g, ["sk", "robber"], Vector2(g.size.x / 2.0, 38), 14.0, col))
	s._over_label(b, str(t.name), col, Gothic.NOTE, Rect2(3, 60, 0, 17), Gothic.body_font())
	var pr: Control = _quiet(s._price_row(float(t.gold), "gold", bool(t.poor), Gothic.NOTE))
	pr.set_anchors_preset(Control.PRESET_TOP_WIDE)
	pr.offset_top = 82
	pr.offset_bottom = 102
	b.add_child(pr)
	return b


func _dig_card(p: Dictionary, v: Container, w: float) -> void:   # what the new room can be
	v.add_child(s._head_row(s._label(str(p.h), Gothic.GOLD, Gothic.NAME, Gothic.heading_font(), false), [s._price_row(float(p.gold), "gold", false, Gothic.TEXT)]))
	var g := GridContainer.new()
	g.columns = 2 if w >= 520.0 else 1
	g.add_theme_constant_override("h_separation", 8)
	g.add_theme_constant_override("v_separation", 8)
	var cw := floorf((w - 8.0 * (g.columns - 1)) / g.columns)
	for t in p.kinds:
		var b := _press_btn(t, Vector2(cw, 56))
		var col := _ink(t)
		_over(b, func(ci): _sign(ci, t.g, Vector2(28, 28), 14.0, col))
		s._over_label(b, str(t.name), col, Gothic.TEXT, Rect2(54, 4, 0, 19), Gothic.heading_font()).horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		var l: Label = s._over_label(b, str(t.desc), Gothic.DIM, Gothic.NOTE, Rect2(54, 22, 0, 32), Gothic.body_font())
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		_two_lines(l)
		g.add_child(b)
	v.add_child(g)


func _room_card(p: Dictionary, v: Container, w: float) -> void:   # the open room: who stands in it and who could, its traps, what else it could be
	var t := str(p.t)
	var h := _row(10)
	h.add_child(_draw_box(Vector2(34, 34), func(g): s._crypt_glyph(g, "room:" + t, Vector2(17, 17), 13.0, Gothic.GOLD), str(p.name) + "\n" + str(p.desc)))
	h.add_child(s._label(str(p.name), Gothic.GOLD, Gothic.NAME, Gothic.heading_font(), false))
	h.add_child(_para(str(p.desc), Gothic.DIM, Gothic.NOTE))
	v.add_child(h)
	var sd := _sides(w, 0.4)
	v.add_child(sd[0])
	var a: Container = sd[1]
	a.add_child(s._sub(str(p.posts_h) + " · %d/3" % p.posts.size()))
	var r := _row(6)
	for i in 3:
		r.add_child(_face(p.posts[i], 78.0) if i < p.posts.size() else _hollow(Vector2(78, 90), L_UiSigns.word("post")))
	a.add_child(r)
	if p.has("free_h"):
		a.add_child(_word(str(p.free_h), Gothic.DIM, Gothic.NOTE))
	if p.has("none"):
		a.add_child(_para(str(p.none), Gothic.DIM, Gothic.NOTE))
	if not p.free.is_empty():
		var g := _minis(p.free, sd[2])
		for i in p.free.size():
			var x: Dictionary = p.free[i]
			var b: Button = g.get_child(i)
			b.set_drag_forwarding(func(_at):
				var prev: Control = main._pic_frame(x.ic, 42)
				prev.modulate.a = 0.8
				b.set_drag_preview(prev)
				return {"post": x.uid}, func(_at, _x) -> bool: return false, func(_at, _x) -> void: pass)
		a.add_child(g)
	var c: Container = sd[3]
	c.add_child(s._sub(str(p.traps_h) + " · %d/2" % p.traps.filter(func(x): return x.sel).size()))
	c.add_child(_even(p.traps, sd[4], _trap))
	if p.has("shares"):
		c.add_child(s._sub_q(str(p.share_h), str(p.share_q)))
		c.add_child(_even(p.shares, sd[4], func(x, tw):
			var b := _press_btn(x, Vector2(tw, 50))
			var n := int(str(x.name))
			_over(b, func(g):
				for i in n / 5:
					s._coin_glyph(g, "gold", Vector2(g.size.x / 2.0 + (i - (n / 5 - 1) / 2.0) * 12.0, 16), 8.0, Gothic.GOLD if x.sel else Gothic.GOLD.darkened(0.35)))
			s._over_label(b, str(x.name), _ink(x), Gothic.NOTE, Rect2(2, 28, 0, 18), Gothic.heading_font())
			return b))
	if p.has("kinds"):
		c.add_child(s._head_row(s._sub(str(p.kinds_h)), [s._price_row(float(p.kinds_g), "gold", false, Gothic.NOTE)]))
		c.add_child(_even(p.kinds, sd[4], func(x, tw):
			var b := _press_btn(x, Vector2(tw, 40))
			var ink := _ink(x)
			_over(b, func(g): _sign(g, x.g, g.size / 2.0, 11.0, ink))
			return b))


func _trap(t: Dictionary, w: float) -> Control:   # a trap: set (red, a press takes it down), or its price; the Pit's price under it
	var v := _col(3)
	v.custom_minimum_size.x = w
	var b := _press_btn(t, Vector2(w, 86), Color("a8483c"))
	var set_ := bool(t.sel)
	var col := Color("d0604a") if set_ else _ink(t)
	_over(b, func(g): _sign(g, t.g, Vector2(g.size.x / 2.0, 19), 11.0, col))
	_two_lines(s._over_label(b, str(t.name), col, Gothic.NOTE, Rect2(1, 30, 0, 37), Gothic.body_font()))
	if not set_:
		b.add_child(_costs([["gold", t.gold]] + ([["dust", t.dust]] if float(t.dust) > 0.0 else []), 67, bool(t.on)))
	v.add_child(b)
	if t.has("alt"):
		var x := _press_btn(t.alt, Vector2(w, 22))
		x.add_child(_costs([["gold", t.alt.gold], ["tok", t.alt.tok]], 2, bool(t.alt.on)))
		v.add_child(x)
	return v


func _costs(list: Array, y: float, on: bool) -> Control:   # small prices across a tile
	var r := _row(4)
	r.alignment = BoxContainer.ALIGNMENT_CENTER
	r.set_anchors_preset(Control.PRESET_TOP_WIDE)
	r.offset_top = y
	r.offset_bottom = y + 17
	for c in list:
		r.add_child(s._price_row(float(c[1]), str(c[0]), false, Gothic.NOTE if list.size() < 2 else Gothic.NUM))
	if not on:
		r.modulate = Color(0.75, 0.72, 0.7)
	return _quiet(r)


# ------------------------------------------------------------------ the Library
func _library(d: Dictionary, width: float) -> Control:   # two halves behind two tabs: the apprentices, the research
	var v := _col(10)
	var rs: bool = d.get("open", "appr") == "rs"
	var right := _rs_right(d.rs) if rs else []
	for t in d.get("who", []) if not rs else []:
		var b := _press_btn(t, Vector2(120, 34))
		var ink := _ink(t)
		_over(b, func(g): s._sign_disc(g, JOB_SIGN.get(str(t.g), ["cb", "sgn"]) if str(t.g) != "rest" and str(t.g) != "tend" else ["own", "h-hero"], Vector2(18, 17), 12.0, ink))
		var l: Label = s._over_label(b, str(t.name), ink, Gothic.NOTE, Rect2(34, 0, 0, 34), Gothic.heading_font())
		l.offset_right = -6
		l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		right.append(b)
	if d.has("n") and right.is_empty() and not d.has("tabs"):
		right.append(_fact(["own", "h-hero"], "%d/%d" % [int(d.n), int(d.max)], Gothic.BONE, str(d.n_w)))
	v.add_child(s._head_row(_head({"title": d.title, "q": d.rs.q if rs else ""}), right))
	s._news(d, v)
	if d.has("tabs"):
		v.add_child(_tab_bar(d.tabs.map(func(t): return t.merged({"sg": ["coin", "rp"] if t.p == "rs" else ["own", "h-hero"], "col": Gothic.GOLD})), width))
	if rs:
		_research(d.rs, v, width)
		return v
	if d.has("none"):
		v.add_child(_para(str(d.none), Gothic.DIM, Gothic.TEXT))
	if d.has("cand"):
		v.add_child(_candidate(d.cand))
	if d.has("pan"):
		var sd := _sides(width, 0.52)
		v.add_child(sd[0])
		_work(d.jobs, sd[1], sd[2])
		sd[3].add_child(_apprentice(d.pan, sd[4]))
	return v


func _tab_sign(ci: CanvasItem, sg: Array, c: Vector2, r: float, col: Color) -> void:
	_sign(ci, sg, c, r, col)


func _candidate(c: Dictionary) -> Control:   # who waits at the door
	var p: PanelContainer = s._card_box(Gothic.GOLD.darkened(0.2), 3)
	var r := _row(10)
	p.add_child(r)
	r.add_child(_draw_box(Vector2(36, 36), func(g): s._sign_disc(g, ["own", "h-hero"], Vector2(18, 18), 17.0, Gothic.BONE), str(c.name)))
	var t := _col(1)
	t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	t.add_child(s._label("%s, %s" % [c.name, c.from], Gothic.BONE, Gothic.TEXT, Gothic.heading_font()))
	var f := _flow(6)
	f.add_child(_word(str(c.good), GOOD, Gothic.NOTE))
	f.add_child(_word(str(c.bad), BAD_COL, Gothic.NOTE))
	t.add_child(f)
	r.add_child(t)
	for b in [_tag(str(c.temp), Gothic.BONE), _coin_btn(c.btn)]:
		b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		r.add_child(b)
	return p


func _work(d: Dictionary, v: Container, width: float) -> void:   # every job as a tile; a job at a gate opens its gates under them, study its kinds
	var cols := 3
	var n: int = d.posts.size()
	for at in range(0, n, cols):
		var line: Array = d.posts.slice(at, at + cols)
		while line.size() < cols:
			line.append({})
		v.add_child(_even(line, width, func(t, w):
			return Control.new() if t.is_empty() else _job_tile(t, w)))
	for r in d.rows:
		if not r.open:
			continue
		v.add_child(s._sub(str(r.name)))
		var many: int = d.gates.size()
		var g := GridContainer.new()
		g.columns = mini(many, maxi(1, int((width + 4.0) / 58.0)))
		g.add_theme_constant_override("h_separation", 4)
		g.add_theme_constant_override("v_separation", 4)
		var w := minf(76.0, floorf((width - 4.0 * (g.columns - 1)) / g.columns))
		for i in many:
			if not r.tiles[i].is_empty():
				g.add_child(_gate_job(r.tiles[i], d.gates[i], w))
		v.add_child(g)
	if d.has("kinds"):
		v.add_child(s._sub(str(d.kinds_h)))
		v.add_child(s._shelf(d.kinds, width, 72.0, 36.0))


func _job_tile(t: Dictionary, w: float) -> Button:   # a job: its sign big, its name under it; an arrow where it opens more
	var b := _press_btn(t, Vector2(w, 86))
	var col := _ink(t)
	var open: bool = t.get("open", false)
	if open and not t.sel:
		s._tile_look(b, true, Gothic.GOLD.darkened(0.3))
	_over(b, func(g):
		_sign(g, JOB_SIGN.get(str(t.g), ["cb", "sgn"]), Vector2(g.size.x / 2.0, 27), 15.0, col)
		if t.has("open"):
			var c := Vector2(g.size.x - 13.0, 13)
			var y := -4.0 if open else 4.0
			g.draw_polyline(PackedVector2Array([c + Vector2(-5, -y * 0.6), c + Vector2(0, y * 0.6), c + Vector2(5, -y * 0.6)]), Gothic.DIM, 2.0, true))
	_two_lines(s._over_label(b, str(t.name), col, Gothic.NOTE, Rect2(3, 48, 0, 36), Gothic.body_font()))
	return b


func _gate_job(t: Dictionary, gate: Dictionary, w: float) -> Button:   # a gate by its keeper, its letter in its rank's colour, the chance under it
	var b := _press_btn(t, Vector2(w, 66))
	var p := int(t.p)
	var col: Color = s._rank_col(int(gate.ri))
	var ic: Dictionary = gate.get("ic", {})
	if not ic.is_empty():
		var fr := _quiet(main._pic_frame(ic, 34))
		fr.position = Vector2(roundf((w - 42.0) / 2.0), 3)
		b.add_child(fr)
	_over(b, func(g):
		g.draw_string_outline(Gothic.heading_font(), Vector2(4, 17), str(gate.rank), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, 5, Color("0b0908"))
		g.draw_string(Gothic.heading_font(), Vector2(4, 17), str(gate.rank), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.TEXT, col)
		g.draw_string(Gothic.body_font(), Vector2(0, 60), Gothic.pct(p), HORIZONTAL_ALIGNMENT_CENTER, w, Gothic.NUM, GOOD if p >= 70 else (Color("d8b24a") if p >= 40 else BAD_COL)))
	return b


func _apprentice(p: Dictionary, width: float) -> Control:   # who they are, what they are at, whom they lead
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	var w: float = pl[2]
	var top := _row(10)
	top.add_child(_draw_box(Vector2(66, 66), func(g): s._sign_disc(g, ["own", "h-hero"], Vector2(33, 33), 32.0, Gothic.BONE), str(p.name)))
	var nm := _col(2)
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nm.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	nm.add_child(s._head_row(s._label(str(p.name), Gothic.GOLD, Gothic.NAME, Gothic.heading_font(), false), [_word(str(p.lvl), Gothic.BONE, Gothic.TEXT)]))
	nm.add_child(_chips(p.tags))
	top.add_child(nm)
	v.add_child(top)
	var now := _row(8)
	now.add_child(_draw_box(Vector2(24, 24), func(g): _sign(g, JOB_SIGN.get(str(p.g), ["cb", "sgn"]), Vector2(12, 12), 9.0, Gothic.GOLD), str(p.task)))
	now.add_child(_para(str(p.task), Gothic.BONE, Gothic.TEXT))
	if p.has("odds"):
		now.add_child(s._label(Gothic.pct(int(p.odds)), Gothic.GOLD, Gothic.TEXT, Gothic.heading_font(), false))
	if p.has("log"):   # what they have done lately
		_quiet(now)
		now.mouse_filter = Control.MOUSE_FILTER_STOP
		now.tooltip_text = Gothic.wrap_tip(str(p.log.tip))
	v.add_child(now)
	v.add_child(_meter(str(p.loy_w), float(p.loy) / 100.0, BAD_COL if float(p.loy) < 25.0 else Gothic.GOLD.darkened(0.15), "%d/100" % int(p.loy)))
	v.add_child(_word(str(p.dead_h), Gothic.DIM, Gothic.NOTE))
	var f := _minis(p.army, w)
	for i in range(p.army.size(), int(p.max)):
		if p.has("give") and i == p.army.size():
			var b := _press_btn(p.give, Vector2(54, 60))
			var on: bool = p.give.on
			_over(b, func(g):
				if on:
					_mark_plus(g, g.size / 2.0)
				else:
					g.draw_line(g.size / 2.0 - Vector2(5, 0), g.size / 2.0 + Vector2(5, 0), Color("4a4035"), 2.0))
			f.add_child(b)
		else:
			f.add_child(_hollow(Vector2(54, 60), L_UiSigns.word("raid_place")))
	v.add_child(f)
	if p.has("pool"):
		v.add_child(s._sub(str(p.give.tip)))
		v.add_child(_minis(p.pool, w))
	if p.has("ord"):
		v.add_child(s._head_row(s._sub(str(p.ord_h)), [s._price_row(float(p.ord_g), "gold", false, Gothic.NOTE)]))
		v.add_child(_even(p.ord, w, func(t, tw):
			var id := str(t.p)
			var b := _press_btn(t, Vector2(tw, 46))
			var col: Color = PATH_COL.get(id, Gothic.BONE) if t.on else Gothic.DIM.darkened(0.45)
			_over(b, func(g): _glyph(g, PATH_SIGN.get(id, ["cb", "sgn"]), Vector2(g.size.x / 2.0, 15), 9.0, col))
			s._over_label(b, str(t.name), col, Gothic.NOTE, Rect2(2, 27, 0, 16), Gothic.body_font())
			return b))
	var a := _flow(6)
	for b in p.btns:
		a.add_child(_coin_btn(b))
	v.add_child(a)
	return pl[0]


func _rs_right(d: Dictionary) -> Array:   # the points in hand, a watch of study
	var right := [_sum(float(d.rp), "rp", false, str(d.rp_t))]
	if d.has("study"):
		right.append(s._small(s._btn(d.study)))
	return right


func _research(d: Dictionary, v: Container, width: float) -> void:   # a tab a branch; the open one's nodes, tier under tier, the picked node's card beside them
	v.add_child(_tab_bar(d.trees.map(func(t): return {"a": "mkpick", "k": t.go, "on": true, "sel": t.sel, "name": t.name, "n": "%d/%d" % [int(t.n), int(t.max)], "mark": t.mark, "tip": t.tip,
		"sg": TREE_SIGN.get(str(t.br), ["cb", "sgn"]), "col": TREE_COL.get(str(t.br), Gothic.BONE)}), width))
	var sd := _sides(width, 0.58)
	v.add_child(sd[0])
	for t in d.trees:
		if t.sel:
			sd[1].add_child(_tree(t, sd[2]))
	sd[3].add_child(_node_card(d.pan, sd[4]))
	if d.has("lens"):
		var t: Dictionary = d.lens
		var b := _press_btn(t, Vector2(sd[4], 32))
		b.add_child(_costs([["shards", t.shards]], 7, bool(t.on)))
		var c: Control = b.get_child(-1)
		c.add_child(_quiet(_word("→", Gothic.DIM, Gothic.NOTE)))
		c.add_child(_quiet(s._price_row(float(t.rp), "rp", false, Gothic.NOTE)))
		sd[3].add_child(b)
	if d.has("runes"):
		var l := _row(6)
		var h := _para(str(d.rune_h), Gothic.DIM, Gothic.NOTE)
		l.add_child(h)
		for t in d.runes:
			var b := _press_btn(t, Vector2(54, 28))
			b.add_child(_costs([[t.c, t.n]], 5, true))
			b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			l.add_child(b)
		sd[3].add_child(l)


func _tree(t: Dictionary, w: float) -> Control:   # a branch: its nodes by name, a tier a line, the way down between them
	var col: Color = TREE_COL.get(str(t.br), Gothic.BONE)
	var v := _col(0)
	var nw := floorf(w / maxi(4, t.tiers.map(func(x): return x.size()).max()))
	for i in t.tiers.size():
		var r := _row(0)
		r.alignment = BoxContainer.ALIGNMENT_CENTER
		for x in t.tiers[i]:
			r.add_child(_rs_node(x, col, nw))
		v.add_child(r)
		if i < t.tiers.size() - 1:   # the way down, lit once two of the tier are known
			var lit: bool = t.tiers[i].filter(func(x): return x.got).size() >= 2
			v.add_child(_draw_box(Vector2(w, 7), func(g): g.draw_line(Vector2(g.size.x / 2.0, 0), Vector2(g.size.x / 2.0, 7), col.darkened(0.2) if lit else Color("3a332b"), 2.5), L_UiSigns.word("tier_way")))
	return v


func _rs_node(x: Dictionary, col: Color, w: float) -> Button:
	const R := 22.0
	var b := _press_btn(x, Vector2(w, 86))
	_bare(b, bool(x.sel))
	var ink := col if x.got else (col.darkened(0.3) if x.can else col.darkened(0.55))
	var sg: Array = NODE_SIGN.get(str(x.id), ["cb", "sgn"])
	_over(b, func(g):
		var c := Vector2(w / 2.0, 27)
		if x.cap:
			_shield(g, c, 24.0, col.darkened(0.8) if x.got else Color("0d0b09"), Gothic.GOLD if x.got else Color("4a4035"))
		else:
			g.draw_circle(c, R, col.darkened(0.84) if x.got else Color("0d0b09"))
			g.draw_arc(c, R, 0, TAU, 36, Gothic.GOLD if x.got else Color("3f372e"), 2.5, true)
		_sign(g, sg, c, 12.0, ink)
		if x.can:
			_mark_plus(g, c + Vector2(R + 1, -R + 5)))
	_two_lines(s._over_label(b, str(x.name), Gothic.GOLD if x.sel else (Gothic.BONE if x.got or x.can else Gothic.DIM), Gothic.NOTE, Rect2(2, 50, 0, 36), Gothic.body_font()))
	return b


func _node_card(p: Dictionary, width: float) -> Control:
	var pl := _plate(width)
	var v: VBoxContainer = pl[1]
	var col: Color = TREE_COL.get(str(p.br), Gothic.BONE)
	var sg: Array = NODE_SIGN.get(str(p.id), ["cb", "sgn"])
	var h := _row(10)
	h.add_child(_draw_box(Vector2(44, 44), func(g):
		g.draw_circle(Vector2(22, 22), 20.0, col.darkened(0.84))
		g.draw_arc(Vector2(22, 22), 20.0, 0, TAU, 40, Gothic.GOLD if p.got else Color("4a4035"), 2.5, true)
		_sign(g, sg, Vector2(22, 22), 11.0, col if p.got else col.darkened(0.25)), str(p.name) + "\n" + str(p.ties)))
	var nm: Label = s._label(str(p.name), Gothic.BONE, Gothic.TEXT, Gothic.heading_font())
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nm.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	h.add_child(nm)
	v.add_child(h)
	nm.mouse_filter = Control.MOUSE_FILTER_STOP
	nm.tooltip_text = Gothic.wrap_tip(str(p.ties))
	v.add_child(_para(str(p.desc)))
	if p.has("done"):
		v.add_child(_word("✓ " + str(p.done), Gothic.GOLD, Gothic.TEXT))
		return pl[0]
	var r := _flow(10)
	r.add_child(s._small(s._btn(p.btn)))
	for c in p.cost:
		r.add_child(_sum(float(c.n), str(c.c), bool(c.poor), str(c.tip)))
	v.add_child(r)
	if p.has("why"):
		v.add_child(_para(str(p.why), Gothic.DIM, Gothic.NOTE))
	return pl[0]


# ------------------------------------------------------------------ the Temple
func _temple(d: Dictionary, width: float) -> Control:
	var v := _col()
	var right := []
	if d.has("leave"):
		right.append(_coin_btn(d.leave))
	v.add_child(s._head_row(_head(d), right))
	s._news(d, v)
	if d.has("gods"):
		v.add_child(_even(d.gods, width, _altar, 8.0))
	if d.has("shut"):
		v.add_child(_para(str(d.shut), Gothic.DIM, Gothic.TEXT))
	if d.has("god"):
		v.add_child(_god_card(d, width))
	return v


func _altar(t: Dictionary, w: float) -> Control:   # a god's altar: its sign over the stone
	var dead: bool = t.get("dead", false)
	var b: Control
	if dead:
		b = Control.new()
		b.custom_minimum_size = Vector2(w, 116)
		b.mouse_filter = Control.MOUSE_FILTER_IGNORE
	else:
		b = _press_btn(t, Vector2(w, 116))
	var col: Color = s.GOD_COL.get(str(t.get("type", "")), Gothic.BONE)
	if dead:
		col = Color("3f372e")
	elif not t.sel:
		col = col.darkened(0.3)
	_over(b, func(g):
		var c := Vector2(g.size.x / 2.0, 42)
		g.draw_circle(c, 31, Color("0a0807"))
		g.draw_arc(c, 31, 0, TAU, 48, col.darkened(0.2), 2.0, true)
		s._god_sigil(g, str(t.sig), c, 19.0, col)
		g.draw_colored_polygon(PackedVector2Array([c + Vector2(-34, 40), c + Vector2(34, 40), c + Vector2(28, 48), c + Vector2(-28, 48)]), Color("2a241e"))
		if dead:
			g.draw_polyline(PackedVector2Array([c + Vector2(-8, 40), c + Vector2(-2, 44), c + Vector2(-6, 48)]), Color("0a0807"), 2.0))
	if not dead:
		s._over_label(b, str(t.name), col.lerp(Gothic.BONE, 0.4) if t.sel else Gothic.BONE.darkened(0.15), Gothic.NOTE, Rect2(2, 94, 0, 19), Gothic.heading_font())
	return b


func _god_card(d: Dictionary, width: float) -> Control:   # the god: what it wants on the left, what it gives on the right
	var p: Dictionary = d.god
	var col: Color = s.GOD_COL.get(str(p.type), Gothic.BONE)
	var box: PanelContainer = s._card_box(col.darkened(0.35), 3)
	var inner := _col(10)
	box.add_child(inner)
	var w: float = width - box.get_theme_stylebox("panel").get_minimum_size().x
	var sd := _sides(w, 0.47)
	inner.add_child(sd[0])
	var a: Container = sd[1]
	var top := _row(12)
	var sig := str(p.sig)
	var big := 84.0 if p.sworn else 60.0
	top.add_child(_draw_box(Vector2(big, big), func(g):
		var c := Vector2(big, big) / 2.0
		g.draw_circle(c, big / 2.0 - 2.0, Color("0a0807"))
		g.draw_arc(c, big / 2.0 - 2.0, 0, TAU, 56, col.darkened(0.2), 2.0, true)
		s._god_sigil(g, sig, c, big * 0.3, col)))
	var nm := _col(2)
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nm.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	nm.add_child(s._label(str(p.name), col.lerp(Gothic.BONE, 0.4), Gothic.NAME, Gothic.heading_font()))
	nm.add_child(_word(str(p.domain), Gothic.DIM, Gothic.NOTE))
	top.add_child(nm)
	top.tooltip_text = Gothic.wrap_tip(str(p.about))
	top.mouse_filter = Control.MOUSE_FILTER_PASS
	a.add_child(top)
	if p.sworn:
		a.add_child(_meter(str(p.dev_w), float(p.f), col.darkened(0.1), s.num(p.dev) + ("/" + s.num(p.need) if p.has("need") else ""), str(p.dev_t)))
		if p.has("today"):
			a.add_child(_word(str(p.today), GOOD, Gothic.NOTE))
	var vow := _row(8)   # the vow, a wax seal beside it; broken today, it is cracked
	var bad: bool = p.has("broken")
	vow.add_child(_draw_box(Vector2(26, 26), func(g):
		g.draw_circle(Vector2(13, 13), 11.0, Gothic.BLOOD.darkened(0.1))
		g.draw_arc(Vector2(13, 13), 7.0, 0, TAU, 24, Gothic.BLOOD.lightened(0.25), 1.5, true)
		if bad:
			g.draw_polyline(PackedVector2Array([Vector2(10, 1), Vector2(15, 9), Vector2(10, 15), Vector2(16, 25)]), Color("0a0807"), 2.5), str(p.vow_h)))
	var vt := _col(1)
	vt.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	vt.add_child(_para(str(p.vow), Gothic.BONE, Gothic.NOTE))
	if bad:
		vt.add_child(_word(str(p.broken), BAD_COL, Gothic.NOTE))
	vow.add_child(vt)
	a.add_child(vow)
	a.add_child(s._sub(str(p.deeds_h)))
	for x in p.deeds:
		var r := _row(8)
		var n := _word("+" + str(x.n), col.lightened(0.1), Gothic.TEXT)
		n.custom_minimum_size.x = 26
		r.add_child(n)
		r.add_child(_para(str(x.t), Gothic.BONE.darkened(0.08), Gothic.NOTE))
		a.add_child(r)
	if p.has("deeds_t"):
		a.add_child(_para(str(p.deeds_t), Gothic.DIM, Gothic.NOTE))
	var f := _flow(4)   # the deeds the valley offers, a sign each
	for x in p.reach:
		var sg: Array = DEED_SIGN.get(str(x.s), ["cb", "sgn"])
		f.add_child(_draw_box(Vector2(47, 24), func(g):
			_sign(g, sg, Vector2(10, 12), 8.0, Gothic.BONE.darkened(0.25))
			g.draw_string(Gothic.body_font(), Vector2(21, 17), "+" + str(x.n), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, col), str(x.tip)))
	a.add_child(f)
	var b: Container = sd[3]
	if p.sworn:
		b.add_child(s._head_row(s._sub(str(p.boons_h)), [s._pips(int(p.rank), int(p.ranks), col, 16.0)]))
	else:
		b.add_child(s._sub(str(p.boons_h)))
	for i in p.boons.size():
		b.add_child(_rung(p.boons[i], i, col, i == p.boons.size() - 1, bool(p.sworn)))
	if d.has("swear"):
		var sw: Button = s._btn(d.swear)
		sw.size_flags_horizontal = Control.SIZE_SHRINK_END
		b.add_child(sw)
	if p.has("night"):   # what it does below: a moon, lit from the first rank
		var n := _row(10)
		var ink: Color = Gothic.GOLD if p.night.on else Gothic.OFF
		n.add_child(_draw_box(Vector2(26, 26), func(g): s._day_night(g, "moon", Vector2(13, 13), 10.0, ink)))
		var nt := _para(str(p.night.t), Gothic.BONE if p.night.on else Gothic.DIM, Gothic.NOTE)
		nt.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		n.add_child(nt)
		n.tooltip_text = Gothic.wrap_tip(str(p.night.h))
		n.mouse_filter = Control.MOUSE_FILTER_PASS
		b.add_child(n)
	if p.has("chapel"):
		var c: Label = _para(str(p.chapel_t), Gothic.DIM, Gothic.NOTE)
		c.tooltip_text = Gothic.wrap_tip(str(p.chapel))
		c.mouse_filter = Control.MOUSE_FILTER_PASS
		b.add_child(c)
	if d.has("omen"):
		inner.add_child(_tomorrow(d.omen, w))
	return box


func _rung(x: Dictionary, i: int, col: Color, last: bool, sworn: bool) -> Control:   # a boon on its rung: lit once the rank is earned
	var r := _row(10)
	var on: bool = x.on
	var g := Control.new()
	g.custom_minimum_size = Vector2(26, 26)
	Gothic.hint(g, L_UiSigns._tx("Rank") + " %d: " % (i + 1) + str(x.t))
	g.draw.connect(func():
		var c := Vector2(13, 13)
		if not last:
			g.draw_line(c, Vector2(13, g.size.y + 8.0), col.darkened(0.3) if on else Color("3a332b"), 2.0)
		var pts := PackedVector2Array([c + Vector2(0, -11), c + Vector2(11, 0), c + Vector2(0, 11), c + Vector2(-11, 0)])
		g.draw_colored_polygon(pts, col.darkened(0.15) if on else Color("0d0b09"))
		pts.append(pts[0])
		g.draw_polyline(pts, col if on else Color("4a4035"), 1.5, true)
		g.draw_string(Gothic.heading_font(), Vector2(0, 18), str(i + 1), HORIZONTAL_ALIGNMENT_CENTER, 26, Gothic.NUM, Color("0d0b09") if on else Gothic.DIM))
	r.add_child(g)
	var c := _col(0)
	c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var ink := Gothic.BONE if on else (Gothic.DIM if sworn else Gothic.BONE.darkened(0.15))
	c.add_child(_para(str(x.t), ink, Gothic.NOTE))
	if x.has("more"):
		c.add_child(_para(str(x.more), ink.darkened(0.12), Gothic.NOTE))
	r.add_child(c)
	return r


func _tomorrow(d: Dictionary, width: float) -> Control:   # tomorrow's sky, and what your god can make of it
	var v := _col(6)
	var id := str(d.get("id", ""))
	var col: Color = s.OMEN_COL.get(id, Gothic.DIM)
	var sd := _sides(width, 0.47)
	v.add_child(sd[0])
	var r := _row(10)
	r.add_child(_draw_box(Vector2(54, 54), func(g): s._omen_glyph(g, id, Vector2(27, 27), 25.0, col), str(d.h) + (": " + str(d.name) if d.has("name") and not d.has("none") else "")))
	var c := _col(0)
	c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	c.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	c.add_child(_word(str(d.h), Gothic.DIM, Gothic.NOTE))
	if d.has("none"):
		c.add_child(_para(Gothic.upper(str(d.none).left(1)) + str(d.none).substr(1), Gothic.DIM, Gothic.NOTE))
	else:
		c.add_child(s._label(Gothic.upper(str(d.name).left(1)) + str(d.name).substr(1), col.lightened(0.15), Gothic.TEXT, Gothic.heading_font()))
		if d.has("desc"):
			c.add_child(_para(str(d.desc), Gothic.DIM, Gothic.NOTE))
		if d.has("said"):
			c.add_child(_para(str(d.said), Gothic.DIM, Gothic.NOTE))
	r.add_child(c)
	sd[1].add_child(r)
	if not d.acts.is_empty():
		sd[3].add_child(_even(d.acts, sd[4], _call_tile))
	return v


func _call_tile(t: Dictionary, w: float) -> Button:   # an omen to call, a ward, a sky: its sign, its name, what it takes
	var b := _press_btn(t, Vector2(w, 82))
	var g_ := str(t.g)
	var on: bool = t.on
	var col: Color = s.OMEN_COL.get(g_, Gothic.BONE) if on else Gothic.DIM.darkened(0.45)
	_over(b, func(g):
		var c := Vector2(g.size.x / 2.0, 21)
		if g_ == "ward":
			s._cb_glyph(g, "ward", c, 13.0, col)
		elif g_.begins_with("wx:"):
			Hud.wx_sign(g, c, g_.substr(3), 14.0)
		elif g_ == "any":
			s._omen_glyph(g, "", c, 16.0, col)
			g.draw_string(Gothic.heading_font(), c + Vector2(-16, 6), "?", HORIZONTAL_ALIGNMENT_CENTER, 32, Gothic.TEXT, col)
		else:
			s._omen_glyph(g, g_, c, 16.0, col)
		if float(t.cost) > 0.0:   # devotion, as a small flame
			var x: float = c.x - 4.0
			g.draw_colored_polygon(PackedVector2Array([Vector2(x - 8, 66), Vector2(x - 4, 73), Vector2(x - 8, 77), Vector2(x - 12, 73)]), Gothic.GOLD if on else Gothic.DIM.darkened(0.3))
			g.draw_string(Gothic.body_font(), Vector2(x, 78), s.num(t.cost), HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.GOLD if on else Gothic.DIM.darkened(0.3)))
	if g_.begins_with("wx:") and not on:
		b.modulate = Color(0.7, 0.67, 0.65)
	_two_lines(s._over_label(b, str(t.name), Gothic.BONE if on else Gothic.DIM, Gothic.NOTE, Rect2(2, 38, 0, 28 if float(t.cost) > 0.0 else 40), Gothic.body_font()))
	return b


# ------------------------------------------------------------------ the dawn
func _dawn_page(d: Dictionary, width: float) -> Control:
	var v := _col(7)
	var right := []
	if d.has("sky"):
		right.append(_draw_box(Vector2(26, 26), func(g): Hud.wx_sign(g, Vector2(13, 13), str(d.wx), 10.0), str(d.sky) + "\n" + str(d.sky_t)))
		var sky := _word(str(d.sky), Gothic.DIM, Gothic.NOTE)
		sky.tooltip_text = Gothic.wrap_tip(str(d.sky_t))
		sky.mouse_filter = Control.MOUSE_FILTER_PASS
		right.append(sky)
	right.append(s._small(s._btn(d.shut)))
	v.add_child(s._head_row(_head(d), right))
	if not d.week.is_empty():
		v.add_child(_even(d.week, width, _day, 4.0))
	v.add_child(s._sub_q(str(d.plan_h), str(d.plan_q)))
	v.add_child(_even(d.watches, width, _watch))
	v.add_child(_even(d.opts, width, func(t, w):
		var b := _press_btn(t, Vector2(w, 36))
		var ink := _ink(t)
		_over(b, func(g): _plan_sign(g, t, g.size / 2.0, 10.0, ink))
		return b, 4.0))
	v.add_child(s._sub(str(d.due_h)))
	if d.has("due_none"):
		v.add_child(_para(str(d.due_none), Gothic.DIM, Gothic.NOTE))
	for x in d.due:
		v.add_child(_notice(x, DUE_SIGN.get(str(x.s), ["own", "gate"]), BAD_COL if str(x.s) in ["siege", "rival", "crypt"] else Gothic.BONE, str(d.get("wx", "clear"))))
	v.add_child(s._sub(str(d.news_h)))
	if d.has("news_none"):
		v.add_child(_para(str(d.news_none), Gothic.DIM, Gothic.NOTE))
	for x in d.news:
		v.add_child(_notice(x, s.DAWN_SIGN.get(str(x.s), ["own", "gate"]), s.DAWN_COL.get(str(x.c), s.DAWN_COL[""]), str(d.get("wx", "clear"))))
	return v


func _plan_sign(ci: CanvasItem, t: Dictionary, c: Vector2, r: float, col: Color) -> void:
	if t.has("rank"):   # a gate: its letter under an arch
		ci.draw_arc(c + Vector2(0, 1), r * 1.25, PI, TAU, 20, col.darkened(0.45), 1.5, true)
		for x in [-1.25, 1.25]:
			ci.draw_line(c + Vector2(x * r, 1), c + Vector2(x * r, r * 1.2), col.darkened(0.45), 1.5)
		var rc: Color = s._rank_col(int(t.ri))
		ci.draw_string(Gothic.heading_font(), c + Vector2(-20, r * 0.75), str(t.rank), HORIZONTAL_ALIGNMENT_CENTER, 40, int(r * 1.7), rc if t.get("on", true) else rc.darkened(0.5))
	else:
		_sign(ci, PLAN_SIGN.get(str(t.g), ["own", "gate"]), c, r, col)


func _day(t: Dictionary, w: float) -> Control:   # a day of the week ahead: what comes on it, its season along the foot
	var col := Gothic.GOLD if t.now else Gothic.DIM
	var p := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("1a1510") if t.now else Color("100d0b")
	sb.border_color = Gothic.GOLD.darkened(0.15) if t.now else Color("2e2822")
	sb.set_border_width_all(1)
	sb.border_width_bottom = 3
	sb.set_corner_radius_all(3)
	sb.set_content_margin_all(3)
	p.add_theme_stylebox_override("panel", sb)
	p.custom_minimum_size = Vector2(w, 52)
	var foot: Color = SEASON_COL.get(str(t.s), Color("2e2822"))
	p.draw.connect(func(): p.draw_rect(Rect2(0, p.size.y - 3, p.size.x, 3), foot))
	var v := _col(2)
	p.add_child(v)
	var l := _word(str(t.t), col, Gothic.NOTE)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.clip_text = true
	v.add_child(l)
	var r := _row(2)
	r.alignment = BoxContainer.ALIGNMENT_CENTER
	r.size_flags_vertical = Control.SIZE_EXPAND_FILL
	for x in t.ics:
		var k := str(x.g)
		r.add_child(_draw_box(Vector2(20, 22), func(g):
			_sign(g, WEEK_SIGN.get(k, ["own", "gate"]), Vector2(10, 11), 7.5, WEEK_COL.get(k, Gothic.BONE.darkened(0.15)))
			if k == "siege~":   # only reckoned
				g.draw_string(Gothic.heading_font(), Vector2(12, 9), "?", HORIZONTAL_ALIGNMENT_LEFT, -1, Gothic.NUM, Gothic.BONE), str(x.tip)))
	p.tooltip_text = str(t.t)
	if str(t.wx) != "":
		r.add_child(_draw_box(Vector2(20, 22), func(g): Hud.wx_sign(g, Vector2(10, 11), str(t.wx), 8.0), str(t.wx_t)))
	v.add_child(r)
	return p


func _watch(t: Dictionary, w: float) -> Button:   # a watch of the day: its candle, what you mean to do with it
	var x := t.duplicate()
	var full := str(t.g) != ""
	x["on"] = true
	var b := _press_btn(x, Vector2(w, 46))
	b.disabled = not full
	_over(b, func(g):
		var c := Vector2(16, 40)
		g.draw_rect(Rect2(c + Vector2(-4, -18), Vector2(8, 18)), Color("cfc2a4") if t.lit else Color("3f382f"))
		if t.lit:
			g.draw_colored_polygon(PackedVector2Array([c + Vector2(0, -33), c + Vector2(4, -24), c + Vector2(0, -20), c + Vector2(-4, -24)]), Color("f0b040"))
		if full:
			_plan_sign(g, t, Vector2(42, 23), 10.0, Gothic.GOLD)
		else:
			_dashed(g, Rect2(29, 10, 26, 26), Color("4a4035")))
	var l: Label = s._over_label(b, str(t.name), Gothic.BONE if full else Gothic.DIM.darkened(0.15), Gothic.NOTE, Rect2(62, 4, 0, 38), Gothic.body_font())
	l.offset_right = -4
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	_two_lines(l)
	return b


func _notice(x: Dictionary, sg: Array, col: Color, wx: String) -> Control:   # a line of the morning: its sign, what it says; the whole line opens its page
	var t := {"a": x.get("a", ""), "k": x.get("k"), "on": x.has("a"), "tip": str(x.get("name", x.get("tip", ""))) + ("\n" + str(x.tip) if x.has("name") else "")}
	if not x.has("name"):
		t.tip = str(x.t) if str(x.t).length() > 60 else ""
	var b := Button.new()
	b.focus_mode = Control.FOCUS_NONE
	b.disabled = not t.on
	b.custom_minimum_size.y = 32
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.tooltip_text = Gothic.wrap_tip(str(t.tip))
	s._tile_look(b, false, Gothic.GOLD)
	if t.on:   # the page it opens would lie under this one: close the morning first
		b.pressed.connect(func(): _then("dawnx", str(t.a), t.k))
		main.tag_ak(b, t.a, t.k)
	_over(b, func(g):
		g.draw_rect(Rect2(0, 2, 3, g.size.y - 4), col.darkened(0.2))
		if str(sg[1]) == "wx" or str(sg[0]) == "wx":
			Hud.wx_sign(g, Vector2(21, 16), wx, 10.0)
		else:
			s._sign_disc(g, sg, Vector2(21, 16), 12.0, col)
		if t.on:
			_arrow(g, Vector2(g.size.x - 13, 16), Vector2(1, 0), Gothic.DIM, 5.0))
	var r := _row(8)
	r.set_anchors_preset(Control.PRESET_FULL_RECT)
	r.offset_left = 40
	r.offset_right = -26 if t.on else -8
	if x.has("name"):
		r.add_child(s._label(str(x.name), col, Gothic.NOTE, Gothic.heading_font(), false))
	var l := _word(str(x.t), Gothic.BONE.darkened(0.05), Gothic.NOTE)
	l.clip_text = true
	l.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	r.add_child(l)
	if int(x.get("more", 0)) > 0:
		r.add_child(_word("+%d" % int(x.more), Gothic.DIM, Gothic.NOTE))
	b.add_child(_quiet(r))
	return b
