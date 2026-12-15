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
static var sceneOf = null
static var BOSS_LOOK = null
static var SC_W = null
static var SC_H = null
static var BACKDROPS = null
static var ARENAS = null
static var SC_TINT = null
static var SC_DEFS = null
static var scThumbsOn = null
static var VB_SHAPE = null
static var LANGS = null
static var VIEW = null
static var FX_MODES = null
static var FOLD_NAME = null
static var sfx = L_Scenes.sfx__f

static func _top():
	SFX = {"on": true, "ctx": null, "last": {}}
	var _xs1 = J.exc_save()
	if SFX is Dictionary: SFX["on"] = (not J.eq(J.call_static("localStorage", "getItem", ["lotd-sound"]), "off"))
	else: J.sk(SFX, "on", (not J.eq(J.call_static("localStorage", "getItem", ["lotd-sound"]), "off")))
	pass
	if J.exc != null:
		var e = J.exc_take()
		pass
	J.exc_restore(_xs1)
	MUSIC = {"on": false, "armed": false, "scene": null, "nodes": null, "vol": 0.7}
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
		var e_1 = J.exc_take()
		pass
	J.exc_restore(_xs2)
	MODES = {"ion": [0.0, 2.0, 4.0, 5.0, 7.0, 9.0, 11.0], "dor": [0.0, 2.0, 3.0, 5.0, 7.0, 9.0, 10.0], "phr": [0.0, 1.0, 3.0, 5.0, 7.0, 8.0, 10.0], "aeo": [0.0, 2.0, 3.0, 5.0, 7.0, 8.0, 10.0], "loc": [0.0, 1.0, 3.0, 5.0, 6.0, 8.0, 10.0], "hm": [0.0, 2.0, 3.0, 5.0, 7.0, 8.0, 11.0], "whl": [0.0, 2.0, 4.0, 6.0, 8.0, 10.0]}
	VOICES = J.data("scenes", "VOICES")
	PADS = {"drone": {"w": ["triangle"], "n": [0.0, 7.0]}, "brass": {"w": ["sawtooth"], "n": [0.0, 7.0, 12.0]}, "organ": {"w": ["square", "triangle"], "n": [0.0, 7.0, 12.0, 19.0]}, "strings": {"w": ["sawtooth"], "n": [0.0, 3.0, 7.0]}}
	THEMES = J.data("scenes", "THEMES")
	BOSS_THEME = J.data("scenes", "BOSS_THEME")
	BOSS_LEAD = {"square": "metal", "sawtooth": "brass", "triangle": "pluck"}
	sceneOf = J.fv(themeOf)
	BOSS_LOOK = J.data("scenes", "BOSS_LOOK")
	SC_W = 1600.0
	SC_H = 900.0
	var _f3 = func():
		var r = scRand(17.0)
		var _f4 = func(_p0 = null, i = null):
			var x = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var w = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			return (((((((((("<ellipse class=\"sc-fog" + (" d2" if J.t(J.mod(i, 2.0)) else "")) + "\" cx=\"") + J.s(x)) + "\" cy=\"") + J.s(y)) + "\" rx=\"") + J.s(w)) + "\" ry=\"") + J.s((J.n(w) * 0.2))) + "\" fill=\"#4a1208\" opacity=\".55\" filter=\"url(#scB)\"/>")
		var o = (((((("<defs>" + J.s(scSky("skW", "#0a0302", "#2a0805", "#5a140a"))) + "<linearGradient id=\"lava\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#ffb050\"/><stop offset=\"1\" stop-color=\"#c8321a\"/></linearGradient></defs><rect width=\"1600\" height=\"900\" fill=\"url(#skW)\"/>") + J.mc_join(J.mc_map([[300.0, 150.0, 380.0], [1250.0, 120.0, 420.0], [800.0, 230.0, 560.0]], _f4), "")) + J.s(scGlow(800.0, 820.0, 520.0, "#ff5a1a", 0.32))) + J.s(scPar(J.add(J.add(scRidge(scRand(117.0), 470.0, 150.0, 80.0, "#2a0a05", 0.85), scRuin(330.0, 560.0, 120.0, 170.0, "#220805")), scRuin(1290.0, 560.0, 110.0, 150.0, "#220805", 1.0))))) + "<path d=\"M0 560L90 500L160 530L240 470L320 520L380 480L470 530L540 460L620 510L700 490L780 530L860 470L950 520L1030 480L1120 530L1200 470L1280 515L1360 485L1440 525L1520 475L1600 520V900H0Z\" fill=\"#2e0c06\"/>")
		var i_1 = 0.0
		var _first5 = true
		while true:
			if not _first5:
				i_1 = J.n(i_1) + 1.0
				pass
			_first5 = false
			if not (J.lt(i_1, 22.0)):
				break
			var x_1 = (J.n(J.fcall(r, [])) * 1600.0)
			if (J.m_abs((J.n(x_1) - 800.0)) < 120.0):
				continue
				pass
			var h = (60.0 + (J.n(J.fcall(r, [])) * 170.0))
			var w_1 = (10.0 + (J.n(J.fcall(r, [])) * 12.0))
			var base = (560.0 + (J.n(J.fcall(r, [])) * 30.0))
			o = (J.s(o) + (((((((((((((((((((("<path d=\"M" + J.mc_toFixed((J.n(x_1) - J.n(w_1)), 0.0)) + " ") + J.mc_toFixed(base, 0.0)) + "L") + J.mc_toFixed((J.n(x_1) - (J.n(w_1) * 0.4)), 0.0)) + " ") + J.mc_toFixed((J.n(base) - (J.n(h) * 0.7)), 0.0)) + "L") + J.mc_toFixed(x_1, 0.0)) + " ") + J.mc_toFixed((J.n(base) - J.n(h)), 0.0)) + "L") + J.mc_toFixed(J.add(x_1, (J.n(w_1) * 0.4)), 0.0)) + " ") + J.mc_toFixed((J.n(base) - (J.n(h) * 0.7)), 0.0)) + "L") + J.mc_toFixed(J.add(x_1, w_1), 0.0)) + " ") + J.mc_toFixed(base, 0.0)) + "Z\" fill=\"#1c0604\"/>"))
			if J.lt(J.fcall(r, []), 0.6):
				o = (J.s(o) + (((("<rect class=\"sc-flk\" x=\"" + J.mc_toFixed((J.n(x_1) - 1.5), 0.0)) + "\" y=\"") + J.mc_toFixed((J.n(base) - (J.n(h) * 0.5)), 0.0)) + "\" width=\"3\" height=\"6\" fill=\"#ff8a3c\"/>"))
				pass
			if J.lt(J.fcall(r, []), 0.3):
				o = J.add(o, scSmoke(x_1, (J.n(base) - J.n(h)), 140.0))
				pass
			pass
		var _f6 = func(_p0 = null):
			var x_2 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return (((((J.s(scGlow(J.add(x_2, 3.0), J.add(y_1, 5.0), 14.0, "#ff7a2a", 0.3)) + "<rect class=\"sc-flk\" x=\"") + J.s(x_2)) + "\" y=\"") + J.s(y_1)) + "\" width=\"6\" height=\"11\" fill=\"#ffb050\"/>")
		o = (J.s(o) + ((((((((((("<path d=\"M700 760L715 640L735 640L740 500L755 500L760 380L775 380L785 250L800 140L815 250L825 380L840 380L845 500L860 500L865 640L885 640L900 760Z\" fill=\"#0d0302\"/>" + "<path d=\"M786 262C770 244 764 224 770 202C777 226 786 240 796 252ZM814 262C830 244 836 224 830 202C823 226 814 240 804 252Z\" fill=\"#0d0302\"/>") + "<path d=\"M800 140L815 250L825 380L840 380L845 500L860 500L865 640\" stroke=\"#ff6a2a\" stroke-opacity=\".25\" stroke-width=\"2\" fill=\"none\"/>") + J.mc_join(J.mc_map([[797.0, 300.0], [762.0, 430.0], [832.0, 430.0], [797.0, 520.0], [745.0, 600.0], [850.0, 600.0], [797.0, 680.0]], _f6), "")) + J.s(scPar(scMist("mW", 590.0, 150.0, "#ff5a1a", 0.09), 1.0))) + "<path d=\"M0 700L80 660L150 690L230 640L310 690L380 660L460 700L520 760H0ZM1080 760L1140 700L1210 670L1280 700L1350 650L1420 690L1490 655L1560 690L1600 670V760Z\" fill=\"#120403\"/>") + J.s(scBrazier(250.0, 700.0, 1.1, "#0d0302"))) + J.s(scBrazier(1350.0, 692.0, 1.1, "#0d0302"))) + J.s(scSway((J.s(J.add(J.add(J.add(scChain(130.0, 0.0, 250.0, "#140504", 4.0), scChain(215.0, 0.0, 170.0, "#140504", 3.0)), scChain(1385.0, 0.0, 210.0, "#140504", 3.0)), scChain(1470.0, 0.0, 290.0, "#140504", 4.0))) + "<path d=\"M1452 300H1488V346Q1470 356 1452 346ZM1458 300V348M1470 300V352M1482 300V348\" stroke=\"#140504\" stroke-width=\"3\" fill=\"none\"/>")))) + "<path d=\"M760 760C700 800 620 810 560 840S420 880 380 900H520C560 880 640 860 700 840S790 800 840 760Z\" fill=\"url(#lava)\" opacity=\".85\" class=\"sc-flk\"/><path d=\"M760 760C700 800 620 810 560 840S420 880 380 900\" stroke=\"#ffe0a0\" stroke-opacity=\".5\" stroke-width=\"2\" fill=\"none\"/>") + J.s(scGlow(600.0, 840.0, 140.0, "#ff7a2a", 0.35))) + "<path d=\"M0 760H1600V900H0Z\" fill=\"#0a0202\" opacity=\".5\"/>"))
		var i_2 = 0.0
		var _first7 = true
		while true:
			if not _first7:
				i_2 = J.n(i_2) + 1.0
				pass
			_first7 = false
			if not (J.lt(i_2, 9.0)):
				break
			var x_3 = (J.n(J.fcall(r, [])) * 1600.0)
			var y_2 = (120.0 + (J.n(J.fcall(r, [])) * 300.0))
			var s = (0.6 + (J.n(J.fcall(r, [])) * 0.9))
			o = (J.s(o) + (((((((((((((((((((((((((((((((((("<path class=\"sc-mote" + (" d2" if J.t(J.mod(i_2, 2.0)) else "")) + "\" d=\"M") + J.mc_toFixed(x_3, 0.0)) + " ") + J.mc_toFixed(y_2, 0.0)) + "q") + J.mc_toFixed((10.0 * J.n(s)), 1.0)) + " ") + J.mc_toFixed(((-8.0) * J.n(s)), 1.0)) + " ") + J.mc_toFixed((20.0 * J.n(s)), 1.0)) + " 0q") + J.mc_toFixed((10.0 * J.n(s)), 1.0)) + " ") + J.mc_toFixed(((-8.0) * J.n(s)), 1.0)) + " ") + J.mc_toFixed((20.0 * J.n(s)), 1.0)) + " 0q") + J.mc_toFixed(((-10.0) * J.n(s)), 1.0)) + " ") + J.mc_toFixed((3.0 * J.n(s)), 1.0)) + " ") + J.mc_toFixed(((-20.0) * J.n(s)), 1.0)) + " ") + J.mc_toFixed((4.0 * J.n(s)), 1.0)) + "q") + J.mc_toFixed(((-10.0) * J.n(s)), 1.0)) + " ") + J.mc_toFixed(((-1.0) * J.n(s)), 1.0)) + " ") + J.mc_toFixed(((-20.0) * J.n(s)), 1.0)) + " -") + J.mc_toFixed((4.0 * J.n(s)), 1.0)) + "z\" fill=\"#0a0202\"/>"))
			pass
		return J.add(o, scMotes(r, 60.0, "#ff9a48", 200.0, 880.0, "sc-ember"))
	var _f8 = func():
		var r_1 = scRand(7.0)
		var o_1 = (((((((((("<defs>" + J.s(scSky("skT", "#14130f", "#342a1c", "#4a3720"))) + "</defs><rect width=\"1600\" height=\"900\" fill=\"url(#skT)\"/>") + J.s(scStars(r_1, 70.0, 420.0))) + J.s(scGlow(1150.0, 175.0, 170.0, "#e0d6b8", 0.2))) + "<circle cx=\"1150\" cy=\"175\" r=\"54\" fill=\"#d8cfb2\" opacity=\".72\"/><circle cx=\"1134\" cy=\"162\" r=\"11\" fill=\"#b0a68a\" opacity=\".45\"/><circle cx=\"1168\" cy=\"192\" r=\"8\" fill=\"#b0a68a\" opacity=\".4\"/><circle cx=\"1158\" cy=\"150\" r=\"5\" fill=\"#b0a68a\" opacity=\".35\"/>") + "<ellipse class=\"sc-fog\" cx=\"1120\" cy=\"190\" rx=\"220\" ry=\"16\" fill=\"#14120e\" opacity=\".55\" filter=\"url(#scB2)\"/><ellipse class=\"sc-fog d2\" cx=\"1240\" cy=\"150\" rx=\"180\" ry=\"12\" fill=\"#14120e\" opacity=\".4\" filter=\"url(#scB2)\"/>") + J.s(scGlow(800.0, 650.0, 560.0, "#7a5a32", 0.26))) + J.s(scPar((J.s(J.add(scRidge(scRand(107.0), 565.0, 120.0, 90.0, "#211b14", 0.9), scRuin(250.0, 548.0, 90.0, 130.0, "#1c1712"))) + "<path d=\"M1390 560V470L1400 462L1406 476L1414 458L1426 470V560Z\" fill=\"#1c1712\"/>")))) + "<path d=\"M0 590Q240 520 470 560T900 545T1300 560T1600 530V900H0Z\" fill=\"#2a2319\"/>") + "<path d=\"M0 625Q200 585 420 610T820 600T1220 615T1600 595V900H0Z\" fill=\"#1d1913\"/>")
		var i_3 = 0.0
		var _first9 = true
		while true:
			if not _first9:
				i_3 = J.n(i_3) + 1.0
				pass
			_first9 = false
			if not (J.lt(i_3, 28.0)):
				break
			var x_4 = (J.n(J.fcall(r_1, [])) * 1600.0)
			var y_3 = (600.0 + (J.n(J.fcall(r_1, [])) * 20.0))
			o_1 = (J.s(o_1) + (((((((((((("<path d=\"M" + J.s(x_4)) + " ") + J.s(J.add(y_3, 10.0))) + "Q") + J.s(J.add(x_4, 8.0))) + " ") + J.s(((J.n(y_3) - 24.0) - (J.n(J.fcall(r_1, [])) * 20.0)))) + " ") + J.s(J.add(x_4, 16.0))) + " ") + J.s(J.add(y_3, 10.0))) + "Z\" fill=\"#191510\"/>"))
			pass
		var _f10 = func(_u = null, i_4 = null):
			return (((("<path d=\"M" + J.s(((J.n(i_4) * 27.0) + 8.0))) + " 668V") + J.s((652.0 + (J.mod(i_4, 3.0) * 2.0)))) + "\"/>")
		var _f11 = func(q = null):
			return scSway(J.add(scBanner(q, 318.0, 560.0, 34.0, 86.0, "#3a1c12", "#c8a060"), scBanner(q, 1318.0, 560.0, 34.0, 86.0, "#3a1c12", "#c8a060")))
		o_1 = (J.s(o_1) + ((((((((((((((((((((("<g>" + J.s(scHouse(470.0, 655.0, 64.0, 44.0, "#14110d", 0.9, r_1))) + J.s(scHouse(548.0, 660.0, 52.0, 36.0, "#130f0c", 0.0, r_1))) + J.s(scHouse(720.0, 662.0, 58.0, 40.0, "#14110d", 0.7, r_1))) + J.s(scHouse(880.0, 660.0, 70.0, 46.0, "#130f0c", 1.0, r_1))) + J.s(scHouse(965.0, 664.0, 50.0, 34.0, "#14110d", 0.0, r_1))) + J.s(scHouse(1040.0, 660.0, 62.0, 42.0, "#130f0c", 0.8, r_1))) + "</g>") + "<g fill=\"#0f0d0a\"><path d=\"M612 664V520L650 490L688 520V664Z\"/><path d=\"M634 500V400L650 360L666 400V500Z\"/><path d=\"M647 360V330H653V360ZM641 340H659V345H641Z\"/></g>") + J.s(scWin(644.0, 540.0, 12.0, 22.0, 1.0))) + J.s(scWin(645.0, 420.0, 10.0, 14.0, 0.7))) + "<path d=\"M0 668H1600\" stroke=\"#0e0c09\" stroke-width=\"5\"/><g stroke=\"#0e0c09\" stroke-width=\"3\">") + J.mc_join(J.call_static("Array", "from", [{"length": 60.0}, _f10]), "")) + "</g>") + J.s(scFog(660.0, 0.2, "#b8ac90"))) + J.s(scPar(scMist("mT", 600.0, 120.0, "#8a7a5c", 0.14), 1.0))) + "<g fill=\"#0c0a08\"><path d=\"M298 668V556H303V668ZM1298 668V556H1303V668Z\"/></g>") + J.s(J.fcall(_f11, [scRand(207.0)]))) + J.s(scBrazier(420.0, 712.0, 0.9))) + J.s(scBrazier(1180.0, 712.0, 0.9))) + "<path d=\"M720 900L780 668H820L880 900Z\" fill=\"#3a3024\" opacity=\".35\"/>") + "<path d=\"M0 760Q400 715 760 740T1600 720V900H0Z\" fill=\"#100e0b\"/>"))
		var i_5 = 0.0
		var _first12 = true
		while true:
			if not _first12:
				i_5 = J.n(i_5) + 1.0
				pass
			_first12 = false
			if not (J.lt(i_5, 26.0)):
				break
			var x_5 = ((30.0 + (J.n(i_5) * 62.0)) + (J.n(J.fcall(r_1, [])) * 30.0))
			if (J.gt(x_5, 690.0) and J.lt(x_5, 910.0)):
				continue
				pass
			var y_4 = (772.0 + (J.n(J.fcall(r_1, [])) * 80.0))
			var h_1 = (26.0 + (J.n(J.fcall(r_1, [])) * 30.0))
			var k = J.fcall(r_1, [])
			o_1 = (J.s(o_1) + ((((((((((((((((((((((((((("<path d=\"M" + J.s((J.n(x_5) - 2.5))) + " ") + J.s(y_4)) + "V") + J.s((J.n(y_4) - J.n(h_1)))) + "H") + J.s(J.add(x_5, 2.5))) + "V") + J.s(y_4)) + "ZM") + J.s((J.n(x_5) - 11.0))) + " ") + J.s((J.n(y_4) - (J.n(h_1) * 0.7)))) + "H") + J.s(J.add(x_5, 11.0))) + "V") + J.s(((J.n(y_4) - (J.n(h_1) * 0.7)) + 5.0))) + "H") + J.s((J.n(x_5) - 11.0))) + "Z\" fill=\"#0a0907\" transform=\"rotate(") + J.mc_toFixed(((J.n(J.fcall(r_1, [])) * 16.0) - 8.0), 1.0)) + " ") + J.s(x_5)) + " ") + J.s(y_4)) + ")\"/>") if J.lt(k, 0.45) else (((((((((((((((((((((((((((((((((("<path d=\"M" + J.s((J.n(x_5) - 13.0))) + " ") + J.s(y_4)) + "V") + J.s((J.n(y_4) - (J.n(h_1) * 0.7)))) + "Q") + J.s(x_5)) + " ") + J.s((J.n(y_4) - (J.n(h_1) * 1.1)))) + " ") + J.s(J.add(x_5, 13.0))) + " ") + J.s((J.n(y_4) - (J.n(h_1) * 0.7)))) + "V") + J.s(y_4)) + "Z\" fill=\"#0c0b09\" transform=\"rotate(") + J.mc_toFixed(((J.n(J.fcall(r_1, [])) * 10.0) - 5.0), 1.0)) + " ") + J.s(x_5)) + " ") + J.s(y_4)) + ")\"/><path d=\"M") + J.s((J.n(x_5) - 12.0))) + " ") + J.s((J.n(y_4) - (J.n(h_1) * 0.72)))) + "Q") + J.s((J.n(x_5) - 4.0))) + " ") + J.s((J.n(y_4) - (J.n(h_1) * 0.98)))) + " ") + J.s(J.add(x_5, 2.0))) + " ") + J.s((J.n(y_4) - (J.n(h_1) * 0.94)))) + "\" stroke=\"#6a604c\" stroke-opacity=\".25\" stroke-width=\"1.5\" fill=\"none\"/>")))
			pass
		o_1 = (J.s(o_1) + ((((((("<g fill=\"#080706\"><path d=\"M1330 900V690H1339V900Z\"/><path d=\"M1326 690H1424V699H1326Z\"/><path d=\"M1335 722L1364 694\" stroke=\"#080706\" stroke-width=\"6\"/></g><path d=\"M1408 699V742\" stroke=\"#080706\" stroke-width=\"2\"/><path d=\"M1401 742H1415L1412 760H1404Z\" fill=\"#080706\"/>" + J.s(scCrow(1360.0, 688.0, 1.2))) + J.s(scCrow(1395.0, 688.0, 1.0))) + J.s(scTree(r_1, 140.0, 900.0, 360.0, "#090806"))) + J.s(scCrow(205.0, 690.0, 1.3))) + J.s(scCrow(90.0, 640.0, 1.0))) + J.s(scFog(870.0, 0.14, "#a89c80", 1300.0, 1.0))) + J.s(scMotes(r_1, 24.0, "#d8c8a0", 300.0, 880.0))))
		return o_1
	var _f13 = func():
		var r_2 = scRand(2.0)
		var o_2 = "<defs><radialGradient id=\"rw\" cx=\"50%\" cy=\"54%\" r=\"62%\"><stop offset=\"0\" stop-color=\"#6a5230\"/><stop offset=\".3\" stop-color=\"#2a2014\"/><stop offset=\"1\" stop-color=\"#080706\"/></radialGradient></defs><rect width=\"1600\" height=\"900\" fill=\"url(#rw)\"/>"
		var cols = ["#0d0a07", "#140f0a", "#1b150d", "#231b10", "#2c2214", "#362a18", "#41321c"]
		var i_6 = 0.0
		var _first14 = true
		while true:
			if not _first14:
				i_6 = J.n(i_6) + 1.0
				pass
			_first14 = false
			if not (J.lt(i_6, 7.0)):
				break
			var w_2 = (1720.0 - (J.n(i_6) * 235.0))
			var h_2 = (1080.0 - (J.n(i_6) * 130.0))
			var sw = (72.0 - (J.n(i_6) * 8.0))
			var path = J.gi(J.mc_match(scArch(800.0, (700.0 + (J.n(i_6) * 4.0)), w_2, h_2, "none"), _RE0), 1.0)
			o_2 = (J.s(o_2) + ((((((((((((((((("<path d=\"" + J.s(path)) + "\" fill=\"none\" stroke=\"") + J.s(J.gi(cols, i_6))) + "\" stroke-width=\"") + J.s(sw)) + "\"/><path d=\"") + J.s(path)) + "\" fill=\"none\" stroke=\"#050403\" stroke-opacity=\".55\" stroke-width=\"") + J.s(sw)) + "\" stroke-dasharray=\"1.6 ") + J.s((14.0 + (J.n(i_6) * 2.0)))) + "\"/>") + "<path d=\"") + J.s(path)) + "\" fill=\"none\" stroke=\"#000\" stroke-opacity=\".5\" stroke-width=\"1.5\" transform=\"translate(0 ") + J.s((J.div(J.n(sw), 2.0) - 2.0))) + ")\"/>"))
			pass
		var _f15 = func(y_5 = null):
			return (("<path d=\"M770 " + J.s(y_5)) + "H830\"/>")
		var _f16 = func(y_6 = null, i_7 = null):
			return (((((((("<path class=\"sc-fog" + (" d2" if J.t(J.mod(i_7, 2.0)) else "")) + "\" d=\"M") + J.s((420.0 - (J.n(i_7) * 130.0)))) + " ") + J.s(y_6)) + "H") + J.s((1180.0 + (J.n(i_7) * 130.0)))) + "\"/>")
		var _f17 = func(_p0 = null):
			var x_6 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var a = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var b = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			return (((((("<path d=\"M" + J.s(x_6)) + " ") + J.s(a)) + "V") + J.s(b)) + "\"/>")
		var _f18 = func(_p0 = null):
			var x_7 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var l = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return (((((((((((((("<path d=\"M" + J.s(x_7)) + " 0C") + J.s(J.add(x_7, 8.0))) + " ") + J.s((J.n(l) * 0.4))) + " ") + J.s((J.n(x_7) - 6.0))) + " ") + J.s((J.n(l) * 0.7))) + " ") + J.s(J.add(x_7, 3.0))) + " ") + J.s(l)) + "\"/>")
		var _f19 = func(_p0 = null):
			var x_8 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_7 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return (((("<circle class=\"sc-flk\" cx=\"" + J.s(x_8)) + "\" cy=\"") + J.s(y_7)) + "\" r=\"2.3\"/>")
		o_2 = (J.s(o_2) + ((((((((((((((((((((((((((J.s(scGlow(800.0, 530.0, 190.0, "#e0b060", 0.24)) + "<path d=\"M770 700V560H830V700\" stroke=\"#0a0806\" stroke-width=\"5\" fill=\"none\"/>") + "<g stroke=\"#0a0806\" stroke-width=\"3\">") + J.mc_join(J.mc_map([580.0, 610.0, 640.0, 670.0], _f15), "")) + "</g>") + "<path d=\"M0 700H1600V900H0Z\" fill=\"#0c0f0b\"/><ellipse cx=\"800\" cy=\"760\" rx=\"70\" ry=\"150\" fill=\"#e0b060\" opacity=\".14\" filter=\"url(#scB)\"/>") + "<g stroke=\"#b8a070\" stroke-opacity=\".2\" stroke-width=\"2\">") + J.mc_join(J.mc_map([722.0, 745.0, 775.0, 815.0, 865.0], _f16), "")) + "</g>") + "<path d=\"M0 500H250Q275 500 275 525V700M1600 520H1350Q1325 520 1325 545V700\" stroke=\"#1d160d\" stroke-width=\"24\" fill=\"none\"/><path d=\"M0 492H250M1600 512H1350\" stroke=\"#4a3a22\" stroke-opacity=\".4\" stroke-width=\"3\"/>") + "<g stroke=\"#5a7a50\" stroke-opacity=\".35\" stroke-width=\"2\">") + J.mc_join(J.mc_map([[275.0, 540.0, 620.0], [1325.0, 560.0, 650.0], [420.0, 300.0, 380.0], [1180.0, 320.0, 420.0]], _f17), "")) + "</g>") + "<g stroke=\"#120d08\" stroke-width=\"2.5\" fill=\"none\">") + J.mc_join(J.mc_map([[560.0, 120.0], [640.0, 90.0], [960.0, 100.0], [1040.0, 130.0], [700.0, 70.0], [900.0, 60.0]], _f18), "")) + "</g>") + "<g fill=\"#ff5a3c\">") + J.mc_join(J.mc_map([[250.0, 650.0], [262.0, 650.0], [1290.0, 665.0], [1301.0, 665.0], [560.0, 690.0], [571.0, 690.0], [1050.0, 688.0], [1060.0, 688.0]], _f19), "")) + "</g>") + J.s(scTorch(150.0, 420.0, 1.1, "#100c08"))) + J.s(scTorch(1450.0, 440.0, 1.1, "#100c08"))) + J.s(scSway(J.add(J.add(J.add(scChain(380.0, 0.0, 230.0, "#120d08", 3.0), scChain(430.0, 0.0, 150.0, "#120d08", 2.4)), scChain(1220.0, 0.0, 210.0, "#120d08", 3.0)), scChain(1170.0, 0.0, 130.0, "#120d08", 2.4))))) + J.s(scRuin(120.0, 710.0, 150.0, 200.0, "#0e0b07"))) + J.s(scRuin(1480.0, 712.0, 140.0, 180.0, "#0e0b07", 1.0))) + J.s(scPar(scMist("mR", 630.0, 130.0, "#8a8a60", 0.12), 1.0))) + J.s(scFog(705.0, 0.14, "#7a7a58", 900.0))) + J.s(scMotes(r_2, 18.0, "#c8b080", 380.0, 690.0))))
		return o_2
	var _f20 = func():
		var r_3 = scRand(4.0)
		var o_3 = ((("<defs>" + J.s(scSky("skC", "#070b0a", "#16241f", "#1e302a"))) + "</defs><rect width=\"1600\" height=\"900\" fill=\"url(#skC)\"/>") + J.s(scGlow(800.0, 470.0, 280.0, "#6aa08a", 0.2)))
		var i_8 = 4.0
		var _first21 = true
		while true:
			if not _first21:
				i_8 = J.n(i_8) + -1.0
				pass
			_first21 = false
			if not (J.ge(i_8, 0.0)):
				break
			var k_1 = (1.0 - J.div(J.n(i_8), 6.0))
			o_3 = J.add(o_3, J.add(scArch(800.0, 690.0, (180.0 + (620.0 * J.n(k_1))), ((520.0 * J.n(k_1)) + 120.0), ("#0e1714" if (i_8 is Array or i_8 is Dictionary or (i_8 and i_8 == i_8)) else "#0a110f")), scArch(800.0, 690.0, (140.0 + (560.0 * J.n(k_1))), ((500.0 * J.n(k_1)) + 90.0), J.gi(["#1a2a25", "#16251f", "#13201b", "#101b17", "#0d1513"], i_8))))
			pass
		var _f22 = func(i_9 = null):
			var k_2 = (0.3 + (J.n(i_9) * 0.2))
			return (((((((((("<path d=\"M" + J.s((800.0 - (300.0 * J.n(k_2))))) + " 690V") + J.s((400.0 - (120.0 * J.n(k_2))))) + "Q800 ") + J.s((150.0 - (140.0 * J.n(k_2))))) + " ") + J.s((800.0 + (300.0 * J.n(k_2))))) + " ") + J.s((400.0 - (120.0 * J.n(k_2))))) + "V690\"/>")
		o_3 = (J.s(o_3) + ((("<g stroke=\"#2a4038\" stroke-opacity=\".5\" stroke-width=\"3\" fill=\"none\">" + J.mc_join(J.mc_map([0.0, 1.0, 2.0, 3.0], _f22), "")) + "</g>") + J.s(scPillars(5.0, 700.0, "#0b1210", 220.0))))
		for sx in J.iter([(-1.0), 1.0]):
			var row = 0.0
			var _first23 = true
			while true:
				if not _first23:
					row = J.n(row) + 1.0
					pass
				_first23 = false
				if not (J.lt(row, 4.0)):
					break
				var c = 0.0
				var _first24 = true
				while true:
					if not _first24:
						c = J.n(c) + 1.0
						pass
					_first24 = false
					if not (J.lt(c, 4.0)):
						break
					var x_9 = (800.0 + (J.n(sx) * (290.0 + (J.n(c) * 38.0))))
					var y_8 = (420.0 + (J.n(row) * 42.0))
					o_3 = (J.s(o_3) + (((((((("<ellipse cx=\"" + J.s(x_9)) + "\" cy=\"") + J.s(y_8)) + "\" rx=\"11\" ry=\"13\" fill=\"#050807\"/><ellipse cx=\"") + J.s(x_9)) + "\" cy=\"") + J.s(J.add(y_8, 1.0))) + "\" rx=\"6.5\" ry=\"7.5\" fill=\"#a8b8a0\" opacity=\".12\"/>"))
					pass
				pass
			pass
		var _f25 = func(_p0 = null):
			var x_10 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_9 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var w_3 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			return (((((((((((((((((((((("<path d=\"M" + J.s((J.n(x_10) - J.div(J.n(w_3), 2.0)))) + " ") + J.s(y_9)) + "V") + J.s((J.n(y_9) - (J.n(w_3) * 0.28)))) + "H") + J.s(J.add(x_10, J.div(J.n(w_3), 2.0)))) + "V") + J.s(y_9)) + "Z\"/><path d=\"M") + J.s(((J.n(x_10) - J.div(J.n(w_3), 2.0)) - 6.0))) + " ") + J.s((J.n(y_9) - (J.n(w_3) * 0.28)))) + "H") + J.s(J.add(J.add(x_10, J.div(J.n(w_3), 2.0)), 6.0))) + "L") + J.s(J.add(x_10, J.div(J.n(w_3), 2.0)))) + " ") + J.s((J.n(y_9) - (J.n(w_3) * 0.36)))) + "H") + J.s((J.n(x_10) - J.div(J.n(w_3), 2.0)))) + "Z\"/>")
		var _f26 = func(_p0 = null):
			var x_11 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var a_1 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var b_1 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			return (((((("<path d=\"M" + J.s(x_11)) + " ") + J.s(a_1)) + "V") + J.s(b_1)) + "\" stroke-dasharray=\"6 3\"/>")
		var _f27 = func(q_1 = null):
			return scSway(J.add(J.add(J.add(scBanner(q_1, 190.0, 30.0, 46.0, 200.0, "#1a2420", "#8aa890"), scBanner(q_1, 1410.0, 30.0, 46.0, 200.0, "#1a2420", "#8aa890")), scBanner(q_1, 400.0, 30.0, 34.0, 140.0, "#16201c", "#8aa890")), scBanner(q_1, 1200.0, 30.0, 34.0, 140.0, "#16201c", "#8aa890")))
		var _f28 = func(x_12 = null, i_10 = null):
			return (((((((((J.s(scFlame(x_12, (560.0 + (40.0 if J.gt(i_10, 1.0) else 0.0)), (0.9 if J.gt(i_10, 1.0) else 1.2))) + "<path class=\"sc-flk\" d=\"M") + J.s((J.n(x_12) - 3.0))) + " ") + J.s((700.0 + (0.0 if J.gt(i_10, 1.0) else 0.0)))) + "V") + J.s((780.0 + (20.0 if J.gt(i_10, 1.0) else 60.0)))) + "\" stroke=\"#ffb347\" stroke-opacity=\".25\" stroke-width=\"") + J.s((4.0 if J.gt(i_10, 1.0) else 6.0))) + "\"/>")
		var _f29 = func(y_10 = null, i_11 = null):
			return (((((((("<path class=\"sc-fog" + (" d2" if J.t(J.mod(i_11, 2.0)) else "")) + "\" d=\"M") + J.s((480.0 - (J.n(i_11) * 110.0)))) + " ") + J.s(y_10)) + "H") + J.s((1120.0 + (J.n(i_11) * 110.0)))) + "\"/>")
		o_3 = (J.s(o_3) + ((((((((((((((((("<g fill=\"#0a100e\">" + J.mc_join(J.mc_map([[330.0, 690.0, 200.0], [1270.0, 690.0, 200.0], [560.0, 690.0, 120.0], [1040.0, 690.0, 120.0]], _f25), "")) + "</g>") + "<g stroke=\"#0c1412\" stroke-width=\"2.4\">") + J.mc_join(J.mc_map([[620.0, 0.0, 260.0], [980.0, 0.0, 240.0], [700.0, 0.0, 170.0], [900.0, 0.0, 190.0]], _f26), "")) + "</g>") + J.s(J.fcall(_f27, [scRand(104.0)]))) + J.s(scPar(scMist("mC", 600.0, 170.0, "#7fa898", 0.12), 1.0))) + "<path d=\"M0 690H1600V900H0Z\" fill=\"#10201c\"/>") + J.mc_join(J.mc_map([470.0, 1130.0, 640.0, 960.0], _f28), "")) + "<g stroke=\"#7fc1bd\" stroke-opacity=\".16\" stroke-width=\"2\">") + J.mc_join(J.mc_map([712.0, 742.0, 782.0, 832.0, 882.0], _f29), "")) + "</g>") + J.s(scRuin(140.0, 900.0, 220.0, 300.0, "#09100e"))) + J.s(scRuin(1460.0, 900.0, 200.0, 270.0, "#09100e", 1.0))) + J.s(scFog(700.0, 0.16, "#80b0a0", 1000.0))) + J.s(scFog(560.0, 0.09, "#80b0a0", 800.0, 1.0))) + J.s(scMotes(r_3, 16.0, "#b0d0c0", 250.0, 680.0))))
		return o_3
	var _f30 = func():
		var r_4 = scRand(3.0)
		var _f31 = func(_p0 = null):
			var x_13 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_11 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var w_4 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			var c_1 = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
			var op = (_p0[4] if _p0 is Array and _p0.size() > 4 else J.gi(_p0, 4.0))
			return (((((((((((((("<ellipse class=\"sc-fog" + (" d2" if J.gt(x_13, 800.0) else "")) + "\" cx=\"") + J.s(x_13)) + "\" cy=\"") + J.s(y_11)) + "\" rx=\"") + J.s(w_4)) + "\" ry=\"") + J.s((J.n(w_4) * 0.22))) + "\" fill=\"") + J.s(c_1)) + "\" opacity=\"") + J.s(op)) + "\" filter=\"url(#scB)\"/>")
		var o_4 = (((((((("<defs>" + J.s(scSky("skB", "#0c0705", "#2c140a", "#5a240e"))) + "</defs><rect width=\"1600\" height=\"900\" fill=\"url(#skB)\"/>") + J.mc_join(J.mc_map([[400.0, 180.0, 420.0, "#3a1a0e", 0.5], [1200.0, 140.0, 380.0, "#3a1a0e", 0.45], [800.0, 260.0, 520.0, "#5a2610", 0.35], [300.0, 330.0, 300.0, "#1a0c08", 0.6], [1300.0, 300.0, 320.0, "#1a0c08", 0.6]], _f31), "")) + J.s(scGlow(800.0, 700.0, 480.0, "#d8622a", 0.3))) + J.s(scPar(J.add(J.add(scRidge(scRand(103.0), 590.0, 130.0, 80.0, "#2a120a", 0.85), scRuin(210.0, 610.0, 110.0, 160.0, "#1e0d07")), scRuin(1400.0, 606.0, 90.0, 120.0, "#1e0d07", 1.0))))) + J.s(scPar(scRidge(scRand(203.0), 630.0, 50.0, 60.0, "#25110a"), 1.0))) + "<path d=\"M0 640Q300 600 520 625T1000 610T1600 630V900H0Z\" fill=\"#221009\"/>") + "<path d=\"M370 700Q560 410 800 395Q1040 410 1230 700Z\" fill=\"#160a06\"/><path d=\"M420 700Q590 450 800 440\" stroke=\"#5a2a14\" stroke-opacity=\".5\" stroke-width=\"5\" fill=\"none\"/>")
		var i_12 = 0.0
		var _first32 = true
		while true:
			if not _first32:
				i_12 = J.n(i_12) + 1.0
				pass
			_first32 = false
			if not (J.lt(i_12, 50.0)):
				break
			var t = J.fcall(r_4, [])
			var x_14 = (420.0 + (J.n(t) * 760.0))
			var y_12 = ((700.0 - (J.m_sin((J.n(t) * PI)) * (290.0 * (0.92 + (J.n(J.fcall(r_4, [])) * 0.08))))) + (J.n(J.fcall(r_4, [])) * 10.0))
			o_4 = (J.s(o_4) + (((((("<path d=\"M" + J.mc_toFixed(x_14, 0.0)) + " ") + J.mc_toFixed(y_12, 0.0)) + "l") + J.mc_toFixed(((J.n(J.fcall(r_4, [])) * 6.0) - 3.0), 1.0)) + " -12\" stroke=\"#2a140a\" stroke-width=\"2\"/>"))
			pass
		var _f33 = func(_p0 = null):
			var x_15 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_13 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var w_5 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			var h_3 = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
			return (((((((((((((((("<path d=\"M" + J.s((J.n(x_15) - J.div(J.n(w_5), 2.0)))) + " ") + J.s(y_13)) + "L") + J.s((J.n(x_15) - (J.n(w_5) * 0.4)))) + " ") + J.s((J.n(y_13) - J.n(h_3)))) + "L") + J.s(J.add(x_15, (J.n(w_5) * 0.35)))) + " ") + J.s((J.n(y_13) - (J.n(h_3) * 1.04)))) + "L") + J.s(J.add(x_15, J.div(J.n(w_5), 2.0)))) + " ") + J.s(y_13)) + "Z\"/>")
		var _f34 = func(_p0 = null):
			var x_16 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_14 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return (((((((("<path d=\"M" + J.s((J.n(x_16) - 5.0))) + " ") + J.s(y_14)) + "l5-8 5 8M") + J.s(x_16)) + " ") + J.s(J.add(y_14, 12.0))) + "v-6\"/>")
		var _f35 = func(q_2 = null):
			return scSway(J.add(scBanner(q_2, 142.0, 524.0, 40.0, 120.0, "#3a1a10", "#c8783a"), scBanner(q_2, 1502.0, 524.0, 40.0, 120.0, "#3a1a10", "#c8783a")))
		o_4 = (J.s(o_4) + (((((((((((((("<path d=\"M755 700V612Q800 578 845 612V700Z\" fill=\"#050202\"/>" + J.s(scGlow(800.0, 655.0, 46.0, "#ff7a2c", 0.5))) + "<g stroke=\"#ff7a2c\" stroke-width=\"2\" fill=\"none\" class=\"sc-flk\" opacity=\".7\"><path d=\"M755 640L700 620L660 640M845 630L900 610L935 625M800 578L790 520L805 480M770 600L735 560\"/></g>") + "<g fill=\"#100806\">") + J.mc_join(J.mc_map([[330.0, 700.0, 40.0, 120.0], [440.0, 690.0, 34.0, 150.0], [1160.0, 690.0, 34.0, 150.0], [1270.0, 700.0, 40.0, 120.0], [560.0, 640.0, 26.0, 70.0], [1040.0, 640.0, 26.0, 70.0]], _f33), "")) + "</g>") + "<g stroke=\"#ff8a3c\" stroke-opacity=\".45\" stroke-width=\"1.5\" class=\"sc-flk\">") + J.mc_join(J.mc_map([[440.0, 600.0], [1160.0, 600.0], [330.0, 640.0], [1270.0, 640.0]], _f34), "")) + "</g>") + J.s(scPar(scMist("mB", 640.0, 150.0, "#6a3020", 0.15), 1.0))) + "<g fill=\"#0d0605\"><path d=\"M118 790V520H123V790ZM1478 790V520H1483V790Z\"/></g>") + J.s(J.fcall(_f35, [scRand(303.0)]))) + "<path d=\"M0 780Q500 740 800 760T1600 750V900H0Z\" fill=\"#0d0605\"/>") + J.s(scBrazier(250.0, 800.0, 1.0, "#080403"))) + J.s(scBrazier(1350.0, 796.0, 1.0, "#080403"))))
		var i_13 = 0.0
		var _first36 = true
		while true:
			if not _first36:
				i_13 = J.n(i_13) + 1.0
				pass
			_first36 = false
			if not (J.lt(i_13, 70.0)):
				break
			var x_17 = (J.n(J.fcall(r_4, [])) * 1600.0)
			var y_15 = (770.0 + (J.n(J.fcall(r_4, [])) * 130.0))
			o_4 = (J.s(o_4) + (((((((((("<path d=\"M" + J.mc_toFixed(x_17, 0.0)) + " ") + J.mc_toFixed(y_15, 0.0)) + "q") + J.mc_toFixed(((J.n(J.fcall(r_4, [])) * 6.0) - 3.0), 1.0)) + " -10 ") + J.mc_toFixed(((J.n(J.fcall(r_4, [])) * 10.0) - 5.0), 1.0)) + " -") + J.mc_toFixed((12.0 + (J.n(J.fcall(r_4, [])) * 14.0)), 0.0)) + "\" stroke=\"#1e100a\" stroke-width=\"1.6\" fill=\"none\"/>"))
			pass
		var _f37 = func(_p0 = null):
			var x_18 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_16 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return (((((((((((("<ellipse cx=\"" + J.s(x_18)) + "\" cy=\"") + J.s(y_16)) + "\" rx=\"11\" ry=\"9\"/><path d=\"M") + J.s(J.add(x_18, 10.0))) + " ") + J.s(J.add(y_16, 2.0))) + "l40 -6M") + J.s(J.add(x_18, 12.0))) + " ") + J.s(J.add(y_16, 6.0))) + "l34 4\" stroke=\"#2a1a12\" stroke-width=\"3\"/>")
		var _f38 = func(_p0 = null):
			var a_2 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var b_2 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var c_2 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			var d = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
			return (((((((("<path d=\"M" + J.s(a_2)) + " ") + J.s(b_2)) + "L") + J.s(c_2)) + " ") + J.s(d)) + "\"/>")
		var _f39 = func():
			return (((("<path d=\"M" + J.mc_toFixed((J.n(J.fcall(r_4, [])) * 1600.0), 0.0)) + " ") + J.mc_toFixed((J.n(J.fcall(r_4, [])) * 900.0), 0.0)) + "l-8 18\"/>")
		o_4 = (J.s(o_4) + (((((((((("<g fill=\"#2a1a12\">" + J.mc_join(J.mc_map([[220.0, 840.0], [1380.0, 830.0], [620.0, 860.0], [1020.0, 870.0]], _f37), "")) + "</g>") + "<g stroke=\"#120a06\" stroke-width=\"4\">") + J.mc_join(J.mc_map([[300.0, 900.0, 330.0, 760.0], [1300.0, 900.0, 1270.0, 770.0], [1450.0, 900.0, 1480.0, 800.0]], _f38), "")) + "</g>") + J.s(scMotes(r_4, 46.0, "#ff9a48", 260.0, 880.0, "sc-ember"))) + "<g stroke=\"#b8a898\" stroke-opacity=\".09\" stroke-width=\"1.5\">") + J.mc_join(J.call_static("Array", "from", [{"length": 60.0}, _f39]), "")) + "</g>") + J.s(scFog(720.0, 0.14, "#8a5a40", 1100.0))))
		return o_4
	var _f40 = func():
		var r_5 = scRand(8.0)
		var o_5 = [null]
		o_5[0] = (("<defs>" + J.s(scSky("skH", "#090807", "#181412", "#211b17"))) + "<linearGradient id=\"shaft\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#f0d098\" stop-opacity=\".26\"/><stop offset=\"1\" stop-color=\"#f0d098\" stop-opacity=\"0\"/></linearGradient></defs><rect width=\"1600\" height=\"900\" fill=\"url(#skH)\"/>")
		var glass = ["#8a3020", "#9a7a30", "#3f6230", "#7a4220", "#9a8a52"]
		o_5[0] = (J.s(o_5[0]) + "<circle cx=\"800\" cy=\"210\" r=\"112\" fill=\"#0c0a09\"/>")
		var i_14 = 0.0
		var _first41 = true
		while true:
			if not _first41:
				i_14 = J.n(i_14) + 1.0
				pass
			_first41 = false
			if not (J.lt(i_14, 12.0)):
				break
			var a_3 = J.div((J.n(i_14) * PI), 6.0)
			var a2 = J.add(a_3, J.div(PI, 6.0))
			o_5[0] = (J.s(o_5[0]) + (((((((((("<path d=\"M800 210L" + J.mc_toFixed((800.0 + (100.0 * J.m_cos(a_3))), 1.0)) + " ") + J.mc_toFixed((210.0 + (100.0 * J.m_sin(a_3))), 1.0)) + "A100 100 0 0 1 ") + J.mc_toFixed((800.0 + (100.0 * J.m_cos(a2))), 1.0)) + " ") + J.mc_toFixed((210.0 + (100.0 * J.m_sin(a2))), 1.0)) + "Z\" fill=\"") + J.s(J.gi(glass, J.mod(i_14, 5.0)))) + "\" opacity=\".3\" stroke=\"#0c0a09\" stroke-width=\"7\"/>"))
			pass
		var i_15 = 0.0
		var _first42 = true
		while true:
			if not _first42:
				i_15 = J.n(i_15) + 1.0
				pass
			_first42 = false
			if not (J.lt(i_15, 12.0)):
				break
			var a_4 = J.div((J.n(J.add(i_15, 0.5)) * PI), 6.0)
			o_5[0] = (J.s(o_5[0]) + (((((((((("<circle cx=\"" + J.mc_toFixed((800.0 + (70.0 * J.m_cos(a_4))), 1.0)) + "\" cy=\"") + J.mc_toFixed((210.0 + (70.0 * J.m_sin(a_4))), 1.0)) + "\" r=\"9\" fill=\"#0c0a09\"/><circle cx=\"") + J.mc_toFixed((800.0 + (70.0 * J.m_cos(a_4))), 1.0)) + "\" cy=\"") + J.mc_toFixed((210.0 + (70.0 * J.m_sin(a_4))), 1.0)) + "\" r=\"5\" fill=\"") + J.s(J.gi(glass, J.mod(J.add(i_15, 2.0), 5.0)))) + "\" opacity=\".35\"/>"))
			pass
		o_5[0] = J.add(o_5[0], J.add(scGlow(800.0, 210.0, 90.0, "#c8a060", 0.12), scPar(scArcade(700.0, 280.0, 120.0, "#0a0908", 0.55, 10.0))))
		o_5[0] = (J.s(o_5[0]) + "<circle cx=\"800\" cy=\"210\" r=\"30\" fill=\"#9a7a30\" opacity=\".35\" stroke=\"#0c0a09\" stroke-width=\"6\"/><circle cx=\"800\" cy=\"210\" r=\"100\" fill=\"none\" stroke=\"#0c0a09\" stroke-width=\"8\"/>")
		var _f43 = func(_p0 = null, i_16 = null):
			var x_19 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var w_6 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var h_4 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			o_5[0] = (J.s(o_5[0]) + (J.s(scGothic(x_19, 700.0, J.add(w_6, 24.0), J.add(h_4, 24.0), "#0c0a09")) + J.mc_replace(scGothic(x_19, 690.0, w_6, h_4, J.gi(glass, J.mod(J.add(i_16, 1.0), 5.0))), "fill=", "opacity=\".46\" fill=")))
			o_5[0] = (J.s(o_5[0]) + ((((((((((((((((((((((((((((((("<path d=\"M" + J.s(x_19)) + " ") + J.s((690.0 - J.n(h_4)))) + "V690M") + J.s((J.n(x_19) - J.div(J.n(w_6), 2.0)))) + " ") + J.s((690.0 - (J.n(h_4) * 0.45)))) + "H") + J.s(J.add(x_19, J.div(J.n(w_6), 2.0)))) + "M") + J.s((J.n(x_19) - J.div(J.n(w_6), 2.0)))) + " ") + J.s((690.0 - (J.n(h_4) * 0.2)))) + "H") + J.s(J.add(x_19, J.div(J.n(w_6), 2.0)))) + "\" stroke=\"#0c0a09\" stroke-width=\"") + J.s((J.n(w_6) * 0.06))) + "\"/>") + "<path d=\"M") + J.s((J.n(x_19) - (J.n(w_6) * 0.3)))) + " ") + J.s((690.0 - (J.n(h_4) * 0.7)))) + "l") + J.s((J.n(w_6) * 0.25))) + " ") + J.s((J.n(h_4) * 0.08))) + "l") + J.s(((-J.n(w_6)) * 0.12))) + " ") + J.s((J.n(h_4) * 0.1))) + "Z\" fill=\"#0c0a09\"/>"))
		J.mc_forEach([[480.0, 120.0, 560.0], [1120.0, 120.0, 560.0], [260.0, 90.0, 420.0], [1340.0, 90.0, 420.0]], _f43)
		var _f44 = func(q_3 = null):
			var _f45 = func(x_20 = null):
				return ((((((((((J.s(scChain(x_20, 0.0, 320.0, "#0a0908", 2.6)) + "<path d=\"M") + J.s((J.n(x_20) - 12.0))) + " 330H") + J.s(J.add(x_20, 12.0))) + "L") + J.s(J.add(x_20, 8.0))) + " 350H") + J.s((J.n(x_20) - 8.0))) + "Z\" fill=\"#0a0908\"/>") + J.s(scGlow(x_20, 346.0, 26.0, "#e8a050", 0.14)))
			return scSway((J.s(J.add(scBanner(q_3, 370.0, 50.0, 40.0, 230.0, "#2a1410", "#9a7a30"), scBanner(q_3, 1230.0, 50.0, 40.0, 230.0, "#2a1410", "#9a7a30"))) + J.mc_join(J.mc_map([150.0, 1450.0], _f45), "")))
		var _f46 = func(x_21 = null):
			return scFlame(x_21, 120.0, 0.6)
		o_5[0] = (J.s(o_5[0]) + ((((((((((((("<path d=\"M720 300L880 300L1160 900H440Z\" fill=\"url(#shaft)\" class=\"sc-flk\"/><path d=\"M440 560L520 560L700 900H300Z\" fill=\"url(#shaft)\" opacity=\".7\"/><path d=\"M1080 560L1160 560L1300 900H900Z\" fill=\"url(#shaft)\" opacity=\".7\"/>" + J.s(scMotes(r_5, 30.0, "#f0d8a8", 320.0, 860.0))) + J.s(scPillars(4.0, 760.0, "#0b0a09", 100.0))) + J.s(scTorch(222.0, 470.0, 0.9))) + J.s(scTorch(1378.0, 470.0, 0.9))) + J.s(J.fcall(_f44, [scRand(108.0)]))) + J.s(scPar(scMist("mH", 650.0, 170.0, "#c8b890", 0.09), 1.0))) + "<path d=\"M800 0V120\" stroke=\"#0a0908\" stroke-width=\"2\"/><path d=\"M740 120H860L840 136H760Z\" fill=\"#0a0908\"/>") + J.mc_join(J.mc_map([750.0, 780.0, 820.0, 850.0], _f46), "")) + "<path d=\"M740 660H860V700H740Z\" fill=\"#0d0b0a\"/>") + J.s(scFlame(760.0, 660.0, 0.55))) + J.s(scFlame(840.0, 660.0, 0.55))) + "<path d=\"M0 760H1600V900H0Z\" fill=\"#0c0a09\"/>") + J.s(scTiles(700.0, 900.0, "#18140f", 7.0))))
		var i_17 = 0.0
		var _first47 = true
		while true:
			if not _first47:
				i_17 = J.n(i_17) + 1.0
				pass
			_first47 = false
			if not (J.lt(i_17, 5.0)):
				break
			var y_17 = (790.0 + (J.n(i_17) * 24.0))
			var w_7 = (300.0 + (J.n(i_17) * 90.0))
			o_5[0] = (J.s(o_5[0]) + (((((((((((("<rect x=\"" + J.s(((560.0 - J.div(J.n(w_7), 2.0)) - 40.0))) + "\" y=\"") + J.s(y_17)) + "\" width=\"") + J.s(w_7)) + "\" height=\"12\" fill=\"#070606\"/><rect x=\"") + J.s(((1040.0 - J.div(J.n(w_7), 2.0)) + 40.0))) + "\" y=\"") + J.s(y_17)) + "\" width=\"") + J.s(w_7)) + "\" height=\"12\" fill=\"#070606\"/>"))
			pass
		return J.add(o_5[0], scFog(760.0, 0.12, "#c8b890", 1100.0))
	var _f48 = func():
		var r_6 = scRand(11.0)
		var o_6 = [null]
		o_6[0] = ((((((("<defs>" + J.s(scSky("skO", "#0b0c07", "#232812", "#353a18"))) + "</defs><rect width=\"1600\" height=\"900\" fill=\"url(#skO)\"/>") + J.s(scStars(r_6, 40.0, 300.0))) + J.s(scGlow(920.0, 470.0, 240.0, "#c8c070", 0.2))) + "<circle cx=\"920\" cy=\"470\" r=\"92\" fill=\"#b8b070\" opacity=\".32\"/>") + J.s(scPar(J.add(J.add(scRidge(scRand(111.0), 600.0, 95.0, 100.0, "#1c200e", 0.85), scRuin(1380.0, 600.0, 100.0, 140.0, "#181b0c", 1.0)), scRuin(190.0, 604.0, 80.0, 110.0, "#181b0c"))))) + "<path d=\"M0 620Q400 590 800 610T1600 600V900H0Z\" fill=\"#171a0b\"/>")
		var _f49 = func(_p0 = null):
			var k_3 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_18 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var c_3 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			var i_18 = 0.0
			var _first50 = true
			while true:
				if not _first50:
					i_18 = J.n(i_18) + 1.0
					pass
				_first50 = false
				if not (J.lt(i_18, 7.0)):
					break
				var x_22 = (((80.0 + (J.n(i_18) * 240.0)) + J.mod((J.n(k_3) * 170.0), 240.0)) + (J.n(J.fcall(r_6, [])) * 40.0))
				o_6[0] = J.add(o_6[0], scTree(r_6, x_22, y_18, (160.0 + (260.0 * J.n(k_3))), c_3, true))
				pass
			o_6[0] = J.add(o_6[0], scFog((J.n(y_18) - 20.0), (0.08 + (J.n(k_3) * 0.05)), "#a8a878", 1200.0, (1.0 if J.gt(k_3, 0.5) else 0.0)))
		J.mc_forEach([[0.35, 640.0, "#1d2110"], [0.55, 690.0, "#14170a"], [0.8, 760.0, "#0d0e07"]], _f49)
		var _f51 = func(_p0 = null):
			var x_23 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var a_5 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var b_3 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			return (((((("<path d=\"M" + J.s(x_23)) + " ") + J.s(a_5)) + "V") + J.s(b_3)) + "\"/>")
		var _f52 = func(_p0 = null):
			var x_24 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_19 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return (((((((((((((((((((((((((((((((((("<path d=\"M" + J.s((J.n(x_24) - 16.0))) + " ") + J.s(y_19)) + "H") + J.s(J.add(x_24, 16.0))) + "V") + J.s(J.add(y_19, 46.0))) + "Q") + J.s(x_24)) + " ") + J.s(J.add(y_19, 56.0))) + " ") + J.s((J.n(x_24) - 16.0))) + " ") + J.s(J.add(y_19, 46.0))) + "Z\" fill=\"none\" stroke=\"#0a0a06\" stroke-width=\"3\"/><path d=\"M") + J.s((J.n(x_24) - 8.0))) + " ") + J.s(y_19)) + "V") + J.s(J.add(y_19, 50.0))) + "M") + J.s(x_24)) + " ") + J.s(y_19)) + "V") + J.s(J.add(y_19, 53.0))) + "M") + J.s(J.add(x_24, 8.0))) + " ") + J.s(y_19)) + "V") + J.s(J.add(y_19, 50.0))) + "\" stroke=\"#0a0a06\" stroke-width=\"2\"/>")
		o_6[0] = (J.s(o_6[0]) + (J.s(J.add(J.add(J.add(J.add(scPar(scMist("mO", 560.0, 170.0, "#a8a878", 0.09), 1.0), scSway(((("<g stroke=\"#0a0a06\" stroke-width=\"2\">" + J.mc_join(J.mc_map([[300.0, 390.0, 450.0], [1290.0, 400.0, 470.0]], _f51), "")) + "</g>") + J.mc_join(J.mc_map([[300.0, 450.0], [1290.0, 470.0]], _f52), "")))), scCrow(640.0, 420.0, 1.1, "#0a0a06")), scCrow(700.0, 400.0, 0.9, "#0a0a06")), scCrow(1100.0, 380.0, 1.0, "#0a0a06"))) + "<path d=\"M0 820H1600V900H0Z\" fill=\"#080905\"/><g fill=\"#0b0b0b\">"))
		var x_25 = 10.0
		var _first53 = true
		while true:
			if not _first53:
				x_25 = J.add(x_25, 34.0)
				pass
			_first53 = false
			if not (J.lt(x_25, 1600.0)):
				break
			o_6[0] = (J.s(o_6[0]) + (((((("<path d=\"M" + J.s(x_25)) + " 900V770L") + J.s(J.add(x_25, 4.0))) + " 756L") + J.s(J.add(x_25, 8.0))) + " 770V900Z\"/>"))
			pass
		o_6[0] = (J.s(o_6[0]) + "</g><path d=\"M0 790H1600M0 850H1600\" stroke=\"#0b0b0b\" stroke-width=\"6\"/>")
		var _f54 = func():
			var x_26 = (J.n(J.fcall(r_6, [])) * 1600.0)
			var y_20 = (860.0 + (J.n(J.fcall(r_6, [])) * 36.0))
			return (((((((("<circle cx=\"" + J.mc_toFixed(x_26, 0.0)) + "\" cy=\"") + J.mc_toFixed(y_20, 0.0)) + "\" r=\"3\" fill=\"#6a1a10\"/><circle cx=\"") + J.mc_toFixed((J.n(x_26) - 1.0), 0.0)) + "\" cy=\"") + J.mc_toFixed((J.n(y_20) - 1.0), 0.0)) + "\" r=\"1\" fill=\"#e8a080\" opacity=\".5\"/>")
		o_6[0] = (J.s(o_6[0]) + (("<g>" + J.mc_join(J.call_static("Array", "from", [{"length": 14.0}, _f54]), "")) + "</g>"))
		return J.add(J.add(o_6[0], scFog(830.0, 0.12, "#8a8a60", 1200.0, 1.0)), scMotes(r_6, 18.0, "#d0d0a0", 300.0, 800.0))
	var _f55 = func():
		var r_7 = scRand(5.0)
		var _f56 = func(x_27 = null, i_19 = null):
			return (((((((((((((((((((((((((((((("<path d=\"M" + J.s((J.n(x_27) - 30.0))) + " 200H") + J.s(J.add(x_27, 30.0))) + "V") + J.s((470.0 + (J.n(i_19) * 20.0)))) + "L") + J.s(J.add(x_27, 10.0))) + " ") + J.s((450.0 + (J.n(i_19) * 20.0)))) + "L") + J.s(x_27)) + " ") + J.s((480.0 + (J.n(i_19) * 20.0)))) + "L") + J.s((J.n(x_27) - 14.0))) + " ") + J.s((455.0 + (J.n(i_19) * 20.0)))) + "L") + J.s((J.n(x_27) - 30.0))) + " ") + J.s((475.0 + (J.n(i_19) * 20.0)))) + "Z\" fill=\"#3a1812\" opacity=\".8\"/><path d=\"M") + J.s((J.n(x_27) - 12.0))) + " 240L") + J.s(x_27)) + " 220L") + J.s(J.add(x_27, 12.0))) + " 240L") + J.s(x_27)) + " 290Z\" fill=\"#8a6a2a\" opacity=\".35\"/>")
		var _f57 = func(_p0 = null):
			var x_28 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_21 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return (((((((((((((((((((((((((((("<path d=\"M" + J.s((J.n(x_28) - 18.0))) + " ") + J.s(y_21)) + "L") + J.s((J.n(x_28) - 10.0))) + " ") + J.s((J.n(y_21) - 60.0))) + "H") + J.s(J.add(x_28, 10.0))) + "L") + J.s(J.add(x_28, 18.0))) + " ") + J.s(y_21)) + "Z\" fill=\"#0a0908\"/><path d=\"M") + J.s((J.n(x_28) - 22.0))) + " ") + J.s((J.n(y_21) - 60.0))) + "H") + J.s(J.add(x_28, 22.0))) + "L") + J.s(J.add(x_28, 16.0))) + " ") + J.s((J.n(y_21) - 74.0))) + "H") + J.s((J.n(x_28) - 16.0))) + "Z\" fill=\"#0a0908\"/>") + J.s(scFlame(x_28, (J.n(y_21) - 74.0), 1.6))) + J.s(scGlow(x_28, (J.n(y_21) - 90.0), 70.0, "#ff9a40", 0.18)))
		var _f58 = func(_u_1 = null, i_20 = null):
			var side = (1.0 if J.t(J.mod(i_20, 2.0)) else (-1.0))
			var x_29 = (800.0 + (J.n(side) * (140.0 + (J.n(J.fcall(r_7, [])) * 170.0))))
			var y_22 = (715.0 + (J.n(J.fcall(r_7, [])) * 30.0))
			return (((((("<circle cx=\"" + J.mc_toFixed(x_29, 0.0)) + "\" cy=\"") + J.mc_toFixed(y_22, 0.0)) + "\" r=\"") + J.mc_toFixed((5.0 + (J.n(J.fcall(r_7, [])) * 3.0)), 1.0)) + "\"/>")
		var _f59 = func(_u_2 = null, i_21 = null):
			var side_1 = (1.0 if J.t(J.mod(i_21, 2.0)) else (-1.0))
			var x_30 = (800.0 + (J.n(side_1) * (140.0 + (J.n(J.fcall(r_7, [])) * 170.0))))
			var y_23 = (717.0 + (J.n(J.fcall(r_7, [])) * 30.0))
			return (((((((("<circle cx=\"" + J.mc_toFixed((J.n(x_30) - 2.0), 0.0)) + "\" cy=\"") + J.mc_toFixed(y_23, 0.0)) + "\" r=\"1.4\"/><circle cx=\"") + J.mc_toFixed(J.add(x_30, 2.0), 0.0)) + "\" cy=\"") + J.mc_toFixed(y_23, 0.0)) + "\" r=\"1.4\"/>")
		var o_7 = (((((((((((((((((((((("<defs>" + J.s(scSky("skA", "#0a0908", "#1e1a16", "#2c2520"))) + "<linearGradient id=\"shaftA\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#e8dec6\" stop-opacity=\".2\"/><stop offset=\"1\" stop-color=\"#e8dec6\" stop-opacity=\"0\"/></linearGradient></defs><rect width=\"1600\" height=\"900\" fill=\"url(#skA)\"/>") + J.s(scGlow(800.0, 430.0, 280.0, "#d8c8a0", 0.14))) + J.s(scPar(scArcade(720.0, 300.0, 140.0, "#0c0b0a", 0.5, 12.0)))) + J.s(scPillars(5.0, 720.0, "#0c0b0a", 120.0))) + J.s(scSway(((((J.mc_join(J.mc_map([340.0, 1260.0, 520.0, 1080.0], _f56), "") + J.s(scChain(190.0, 0.0, 330.0, "#0a0908", 3.0))) + J.s(scChain(250.0, 0.0, 240.0, "#0a0908", 2.4))) + J.s(scChain(1410.0, 0.0, 320.0, "#0a0908", 3.0))) + J.s(scChain(1350.0, 0.0, 230.0, "#0a0908", 2.4)))))) + J.s(scPar(scMist("mA", 630.0, 150.0, "#b8b0a0", 0.09), 1.0))) + "<path d=\"M720 0L880 0L960 720H640Z\" fill=\"url(#shaftA)\" class=\"sc-flk\"/>") + "<path d=\"M520 720H1080L1040 690H560ZM580 690H1020L985 662H615ZM635 662H965L935 636H665Z\" fill=\"#14120f\"/><path d=\"M560 690H1040M615 662H985M665 636H935\" stroke=\"#4a4238\" stroke-opacity=\".4\" stroke-width=\"2\"/>") + "<path d=\"M754 636V430L763 392L772 418L786 358L800 300L814 358L828 418L837 392L846 430V636Z\" fill=\"#080706\"/><path d=\"M722 572H878V594H722ZM724 594V528H744V594ZM856 594V528H876V594ZM730 594H870V636H730Z\" fill=\"#080706\"/><path d=\"M800 300L814 358L828 418L837 392L846 430V560\" stroke=\"#e8dec6\" stroke-opacity=\".12\" stroke-width=\"3\" fill=\"none\"/>") + J.mc_join(J.mc_map([[520.0, 700.0], [1080.0, 700.0]], _f57), "")) + "<path d=\"M0 720H1600V900H0Z\" fill=\"#0e0d0b\"/>") + J.s(scTiles(720.0, 900.0, "#1e1b17", 6.0))) + "<g fill=\"#bfb49c\" opacity=\".55\">") + J.mc_join(J.call_static("Array", "from", [{"length": 26.0}, _f58]), "")) + "</g>") + "<g fill=\"#1a1714\">") + J.mc_join(J.call_static("Array", "from", [{"length": 26.0}, _f59]), "")) + "</g>") + J.s(scRuin(120.0, 900.0, 200.0, 260.0, "#0b0a09"))) + J.s(scRuin(1480.0, 900.0, 190.0, 240.0, "#0b0a09", 1.0))) + J.s(scMotes(r_7, 80.0, "#cfc4b0", 0.0, 900.0, "sc-ash")))
		return J.add(o_7, scFog(720.0, 0.13, "#b8b0a0", 1100.0))
	var _f60 = func():
		var r_8 = scRand(6.0)
		var _f61 = func(_p0 = null):
			var x_31 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_24 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			return ((((((((((((((((((((((((((((((((((((((((((((((((((((("<path d=\"M" + J.s((J.n(x_31) - 70.0))) + " ") + J.s(y_24)) + "H") + J.s(J.add(x_31, 70.0))) + "L") + J.s(J.add(x_31, 60.0))) + " ") + J.s(J.add(y_24, 16.0))) + "H") + J.s((J.n(x_31) - 60.0))) + "ZM") + J.s((J.n(x_31) - 54.0))) + " ") + J.s(J.add(y_24, 16.0))) + "V") + J.s(J.add(y_24, 70.0))) + "H") + J.s((J.n(x_31) - 46.0))) + "V") + J.s(J.add(y_24, 16.0))) + "ZM") + J.s(J.add(x_31, 46.0))) + " ") + J.s(J.add(y_24, 16.0))) + "V") + J.s(J.add(y_24, 70.0))) + "H") + J.s(J.add(x_31, 54.0))) + "V") + J.s(J.add(y_24, 16.0))) + "Z\"/><path d=\"M") + J.s((J.n(x_31) - 30.0))) + " ") + J.s((J.n(y_24) - 30.0))) + "C") + J.s((J.n(x_31) - 30.0))) + " ") + J.s((J.n(y_24) - 60.0))) + " ") + J.s(J.add(x_31, 30.0))) + " ") + J.s((J.n(y_24) - 60.0))) + " ") + J.s(J.add(x_31, 30.0))) + " ") + J.s((J.n(y_24) - 30.0))) + "V") + J.s(y_24)) + "H") + J.s((J.n(x_31) - 30.0))) + "Z\"/>") + J.s(scFlame(J.add(x_31, 50.0), (J.n(y_24) - 6.0), 1.0)))
		var _f62 = func(_u_3 = null, i_22 = null):
			return (((((("<path class=\"sc-fog" + (" d2" if J.t(J.mod(i_22, 2.0)) else "")) + "\" d=\"M") + J.mc_toFixed((J.n(J.fcall(r_8, [])) * 1400.0), 0.0)) + " ") + J.s((720.0 + (J.n(i_22) * 14.0)))) + "q60 -8 120 0t120 0\"/>")
		var o_8 = (((((((((((((((("<defs>" + J.s(scSky("skV", "#06080a", "#10161a", "#1a1e1c"))) + "</defs><rect width=\"1600\" height=\"900\" fill=\"url(#skV)\"/>") + J.s(scGlow(800.0, 380.0, 300.0, "#e8c060", 0.1))) + J.s(scPar(scArcade(720.0, 300.0, 140.0, "#070a0b", 0.5, 12.0)))) + J.s(scPillars(5.0, 720.0, "#080b0c", 120.0))) + J.s(scSway(J.add(J.add(J.add(scChain(300.0, 0.0, 380.0, "#0a0d0e", 3.0), scChain(1300.0, 0.0, 360.0, "#0a0d0e", 3.0)), scChain(560.0, 0.0, 220.0, "#0a0d0e", 2.4)), scChain(1040.0, 0.0, 240.0, "#0a0d0e", 2.4))))) + "<g fill=\"#0a0c0c\">") + J.mc_join(J.mc_map([[360.0, 640.0], [560.0, 660.0], [1040.0, 660.0], [1240.0, 640.0]], _f61), "")) + "</g>") + "<path d=\"M700 720L740 560H860L900 720Z\" fill=\"#08090a\"/><path d=\"M720 560H880L860 540H740Z\" fill=\"#e8c060\" opacity=\".22\"/><path d=\"M748 548H852\" stroke=\"#e8c060\" stroke-opacity=\".5\" stroke-width=\"2\"/>") + "<path d=\"M0 700H1600V900H0Z\" fill=\"#081012\"/>") + "<g stroke=\"#8ab8c0\" stroke-opacity=\".12\" stroke-width=\"3\" fill=\"none\">") + J.mc_join(J.call_static("Array", "from", [{"length": 12.0}, _f62]), "")) + "</g>") + J.s(scPar(scMist("mV", 640.0, 170.0, "#8ab8c0", 0.08), 1.0))) + J.s(scMotes(r_8, 50.0, "#e8c060", 0.0, 900.0, "sc-mote")))
		return J.add(o_8, scFog(720.0, 0.14, "#8ab8c0", 1100.0))
	var _f63 = func():
		var r_9 = scRand(13.0)
		var _f64 = func(_p0 = null):
			var x_32 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_25 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			var w_8 = (_p0[2] if _p0 is Array and _p0.size() > 2 else J.gi(_p0, 2.0))
			var c_4 = (_p0[3] if _p0 is Array and _p0.size() > 3 else J.gi(_p0, 3.0))
			return (((((((((("<ellipse class=\"sc-fog\" cx=\"" + J.s(x_32)) + "\" cy=\"") + J.s(y_25)) + "\" rx=\"") + J.s(w_8)) + "\" ry=\"") + J.s((J.n(w_8) * 0.45))) + "\" fill=\"") + J.s(c_4)) + "\" opacity=\".45\" filter=\"url(#scB)\"/>")
		var o_9 = (("<defs><radialGradient id=\"rf\" cx=\"50%\" cy=\"45%\" r=\"70%\"><stop offset=\"0\" stop-color=\"#3a120c\"/><stop offset=\".5\" stop-color=\"#120706\"/><stop offset=\"1\" stop-color=\"#040202\"/></radialGradient></defs><rect width=\"1600\" height=\"900\" fill=\"url(#rf)\"/>" + J.s(scStars(r_9, 110.0, 900.0))) + J.mc_join(J.mc_map([[420.0, 300.0, 260.0, "#4a140e"], [1180.0, 560.0, 300.0, "#3a100a"], [800.0, 140.0, 220.0, "#5a1a10"], [300.0, 700.0, 240.0, "#2a0c08"]], _f64), ""))
		var d_1 = "M800 40"
		var pts = [[800.0, 40.0]]
		var y_26 = 100.0
		var _first65 = true
		while true:
			if not _first65:
				y_26 = J.add(y_26, 60.0)
				pass
			_first65 = false
			if not (J.le(y_26, 860.0)):
				break
			var x_33 = (800.0 + ((J.n(J.fcall(r_9, [])) - 0.5) * (150.0 if J.lt(y_26, 450.0) else 210.0)))
			d_1 = (J.s(d_1) + ((("L" + J.mc_toFixed(x_33, 0.0)) + " ") + J.s(y_26)))
			J.mc_push(pts, [x_33, y_26])
			pass
		var br = [null]
		br[0] = ""
		var _f66 = func(_p0 = null, i_23 = null):
			var x_34 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
			var y_27 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
			if J.eq(J.mod(i_23, 3.0), 1.0):
				var dir = ((-1.0) if J.lt(J.fcall(r_9, []), 0.5) else 1.0)
				br[0] = (J.s(br[0]) + ((((((((((("M" + J.mc_toFixed(x_34, 0.0)) + " ") + J.s(y_27)) + "l") + J.mc_toFixed((J.n(dir) * (40.0 + (J.n(J.fcall(r_9, [])) * 60.0))), 0.0)) + " ") + J.mc_toFixed((10.0 + (J.n(J.fcall(r_9, [])) * 30.0)), 0.0)) + "l") + J.mc_toFixed((J.n(dir) * (20.0 + (J.n(J.fcall(r_9, [])) * 30.0))), 0.0)) + " ") + J.mc_toFixed(((J.n(J.fcall(r_9, [])) * 30.0) - 10.0), 0.0)))
				pass
		J.mc_forEach(pts, _f66)
		o_9 = (J.s(o_9) + ((((((((((J.s(scGlow(800.0, 450.0, 300.0, "#e8564a", 0.22)) + "<path d=\"") + J.s(d_1)) + "\" stroke=\"#e8564a\" stroke-width=\"34\" fill=\"none\" opacity=\".22\" filter=\"url(#scB2)\"/><path d=\"") + J.s(d_1)) + J.s(br[0])) + "\" stroke=\"#ff8a6a\" stroke-width=\"6\" fill=\"none\" opacity=\".55\" filter=\"url(#scB2)\"/><path d=\"") + J.s(d_1)) + "\" stroke=\"#ffe0c8\" stroke-width=\"3\" fill=\"none\" class=\"sc-flk\"/><path d=\"") + J.s(br[0])) + "\" stroke=\"#ffd0b0\" stroke-width=\"1.4\" fill=\"none\" class=\"sc-flk\"/>"))
		var i_24 = 0.0
		var _first67 = true
		while true:
			if not _first67:
				i_24 = J.n(i_24) + 1.0
				pass
			_first67 = false
			if not (J.lt(i_24, 16.0)):
				break
			var x_35 = (J.n(J.fcall(r_9, [])) * 1600.0)
			var y_28 = (J.n(J.fcall(r_9, [])) * 820.0)
			var s_1 = (18.0 + (J.n(J.fcall(r_9, [])) * 70.0))
			var lit = (1.0 if J.lt(x_35, 800.0) else (-1.0))
			o_9 = (J.s(o_9) + (((((((((((((((((((((((((("<g class=\"sc-fog" + (" d2" if J.t(J.mod(i_24, 2.0)) else "")) + "\"><path d=\"M") + J.mc_toFixed(x_35, 0.0)) + " ") + J.mc_toFixed(y_28, 0.0)) + "l") + J.mc_toFixed(s_1, 0.0)) + " ") + J.mc_toFixed(((-J.n(s_1)) * 0.3), 0.0)) + "l") + J.mc_toFixed((J.n(s_1) * 0.45), 0.0)) + " ") + J.mc_toFixed((J.n(s_1) * 0.6), 0.0)) + "l") + J.mc_toFixed(((-J.n(s_1)) * 0.95), 0.0)) + " ") + J.mc_toFixed((J.n(s_1) * 0.42), 0.0)) + "Z\" fill=\"#0b0605\"/><path d=\"M") + J.mc_toFixed((J.add(x_35, s_1) if J.gt(lit, 0.0) else x_35), 0.0)) + " ") + J.mc_toFixed(((J.n(y_28) - (J.n(s_1) * 0.3)) if J.gt(lit, 0.0) else y_28), 0.0)) + "l") + J.mc_toFixed(((J.n(s_1) * 0.45) if J.gt(lit, 0.0) else ((-J.n(s_1)) * 0.5)), 0.0)) + " ") + J.mc_toFixed((J.n(s_1) * 0.6), 0.0)) + "\" stroke=\"#e8564a\" stroke-opacity=\".55\" stroke-width=\"2\" fill=\"none\"/></g>"))
			pass
		return J.add(J.add(J.add(J.add(o_9, scPar((J.s(J.add(scRuin(258.0, 340.0, 120.0, 150.0, "#0b0605"), scRuin(1350.0, 270.0, 90.0, 120.0, "#0b0605", 1.0))) + "<path d=\"M176 340H344L310 362H210Z\" fill=\"#0b0605\"/><path d=\"M1286 270H1414L1390 288H1310Z\" fill=\"#0b0605\"/>"))), scPar(scMist("mF", 700.0, 200.0, "#a04030", 0.1), 1.0)), scMotes(r_9, 40.0, "#ffb090", 0.0, 900.0, "sc-ember")), scFog(800.0, 0.12, "#a04030", 1100.0))
	BACKDROPS = {"tower": _f3, "town": _f8, "g0": _f13, "g1": _f20, "g2": _f30, "g3": _f40, "g4": _f48, "g5": _f55, "g6": _f60, "rift": _f63}
	for k_4 in J.keys(BACKDROPS):
		var f = J.gi(BACKDROPS, k_4)
		var _f68 = func():
			return scCalm(J.fcall(f, []))
		J.si(BACKDROPS, k_4, _f68)
		pass
	var _f69 = func(r_10 = null):
		var _f70 = func(c1 = null, c2 = null):
			var o_10 = ""
			var i_25 = 0.0
			var _first71 = true
			while true:
				if not _first71:
					i_25 = J.n(i_25) + 1.0
					pass
				_first71 = false
				if not (J.lt(i_25, 40.0)):
					break
				var a_6 = (PI * (1.05 + (J.div(J.n(i_25), 40.0) * 0.9)))
				var rr = (330.0 + (J.n(J.fcall(r_10, [])) * 30.0))
				o_10 = (J.s(o_10) + (((((((((("<path d=\"M" + J.s((800.0 + (J.m_cos(a_6) * 140.0)))) + " ") + J.s((620.0 + (J.m_sin(a_6) * 140.0)))) + "L") + J.mc_toFixed((800.0 + (J.m_cos(a_6) * J.n(rr))), 0.0)) + " ") + J.mc_toFixed((620.0 + (J.m_sin(a_6) * J.n(rr))), 0.0)) + "\" stroke=\"#d8ccb0\" stroke-opacity=\".22\" stroke-width=\"") + J.mc_toFixed((6.0 + (J.n(J.fcall(r_10, [])) * 6.0)), 0.0)) + "\" stroke-linecap=\"round\"/>"))
				pass
			var _f72 = func():
				var x_36 = (J.n(J.fcall(r_10, [])) * 1600.0)
				var y_29 = (780.0 + (J.n(J.fcall(r_10, [])) * 90.0))
				return (((((((("<ellipse cx=\"" + J.mc_toFixed(x_36, 0.0)) + "\" cy=\"") + J.mc_toFixed(y_29, 0.0)) + "\" rx=\"18\" ry=\"8\"/><path d=\"M") + J.mc_toFixed(J.add(x_36, 16.0), 0.0)) + " ") + J.mc_toFixed(y_29, 0.0)) + "q20 -4 30 8\" stroke=\"#0a0806\" stroke-width=\"2\" fill=\"none\"/>")
			o_10 = (J.s(o_10) + (((((J.s(J.add(arSil("M640 760V560Q640 470 700 440L800 380L900 440Q960 470 960 560V760Z"), arSil("M560 760V640H640V760ZM960 760V640H1040V760Z"))) + "<path d=\"M720 400L740 340L770 380L800 320L830 380L860 340L880 400Z\" fill=\"#c8a24a\" opacity=\".55\"/>") + J.s(arEyes(r_10, 40.0, "#ff4a2c", 300.0, 760.0))) + "<g fill=\"#0a0806\">") + J.mc_join(J.call_static("Array", "from", [{"length": 18.0}, _f72]), "")) + "</g>"))
			return o_10
		return arFrame("The Rat King", r_10, _f70)
	var _f73 = func(r_11 = null):
		var _f74 = func(c1_1 = null, c2_1 = null):
			var _f75 = func(_p0 = null):
				var x_37 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				var y_30 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
				return (((((((((((((((((("<circle cx=\"" + J.s(x_37)) + "\" cy=\"") + J.s(y_30)) + "\" r=\"22\"/><path d=\"M") + J.s(J.add(x_37, 22.0))) + " ") + J.s(y_30)) + "H") + J.s(J.add(x_37, 70.0))) + "M") + J.s(J.add(x_37, 56.0))) + " ") + J.s(y_30)) + "v14M") + J.s(J.add(x_37, 66.0))) + " ") + J.s(y_30)) + "v10\"/>")
			return ((((((((((((((J.s(arSil("M520 760V300Q520 160 800 140Q1080 160 1080 300V760H980V320Q980 240 800 230Q620 240 620 320V760Z")) + "<path d=\"M620 760V320Q620 240 800 230Q980 240 980 320V760Z\" fill=\"") + J.s(c2_1)) + "\" opacity=\".12\"/>") + "<circle cx=\"800\" cy=\"430\" r=\"70\" fill=\"#050403\"/><path d=\"M770 470H830L850 640H750Z\" fill=\"#050403\"/><circle cx=\"800\" cy=\"430\" r=\"40\" fill=\"") + J.s(c2_1)) + "\" opacity=\".3\" class=\"sc-flk\"/>") + J.s(arChain(520.0, 180.0, 780.0, 380.0))) + J.s(arChain(1080.0, 180.0, 820.0, 380.0))) + J.s(arChain(560.0, 760.0, 760.0, 520.0))) + J.s(arChain(1040.0, 760.0, 840.0, 520.0))) + "<g stroke=\"#c8a24a\" stroke-width=\"6\" fill=\"none\" opacity=\".45\">") + J.mc_join(J.mc_map([[360.0, 300.0], [1240.0, 320.0], [420.0, 520.0], [1180.0, 540.0]], _f75), "")) + "</g>") + "<path d=\"M0 720H1600V760H0Z\" fill=\"#3a6a5a\" opacity=\".18\"/>")
		return arFrame("The Crypt Warden", r_11, _f74, [22.0, "#a8d8c8"])
	var _f76 = func(r_12 = null):
		var _f77 = func(c1_2 = null, c2_2 = null):
			var o_11 = (J.s(J.add(arSil("M300 760V420L340 380L380 420V360L420 330L460 360V760ZM1140 760V360L1180 330L1220 360V420L1260 380L1300 420V760Z"), arSil("M620 760V480Q620 380 800 360Q980 380 980 480V760Z"))) + "<path d=\"M680 760V500Q680 430 800 420Q920 430 920 500V760Z\" fill=\"#ff7a2c\" opacity=\".35\" class=\"sc-flk\"/>")
			var i_26 = 0.0
			var _first78 = true
			while true:
				if not _first78:
					i_26 = J.n(i_26) + 1.0
					pass
				_first78 = false
				if not (J.lt(i_26, 14.0)):
					break
				var x_38 = ((380.0 + (J.n(i_26) * 64.0)) + (J.n(J.fcall(r_12, [])) * 20.0))
				var h_5 = (60.0 + (J.n(J.fcall(r_12, [])) * 60.0))
				var a_7 = ((J.n(J.fcall(r_12, [])) * 30.0) - 15.0)
				o_11 = (J.s(o_11) + (((((((((((((((((((((("<g transform=\"rotate(" + J.mc_toFixed(a_7, 0.0)) + " ") + J.mc_toFixed(x_38, 0.0)) + " 800)\"><path d=\"M") + J.s((J.n(x_38) - 3.0))) + " 800V") + J.s((800.0 - J.n(h_5)))) + "L") + J.s(x_38)) + " ") + J.s((790.0 - J.n(h_5)))) + "L") + J.s(J.add(x_38, 3.0))) + " ") + J.s((800.0 - J.n(h_5)))) + "V800Z\" fill=\"#1a120e\"/><path d=\"M") + J.s((J.n(x_38) - 10.0))) + " ") + J.s((805.0 - (J.n(h_5) * 0.2)))) + "H") + J.s(J.add(x_38, 10.0))) + "\" stroke=\"#1a120e\" stroke-width=\"4\"/></g>"))
				pass
			var _f79 = func(x_39 = null):
				return scFlame(x_39, 340.0, 3.0)
			o_11 = (J.s(o_11) + (J.mc_join(J.mc_map([420.0, 1180.0, 700.0, 900.0], _f79), "") + J.s(scGlow(800.0, 560.0, 200.0, "#ff6a1a", 0.25))))
			return o_11
		return arFrame("The Ember Knight", r_12, _f77, [50.0, "#ffb050", "sc-ember"])
	var _f80 = func(r_13 = null):
		var _f81 = func(c1_3 = null, c2_3 = null):
			var o_12 = arSil("M380 760V280Q380 90 800 70Q1220 90 1220 280V760H1120V300Q1120 170 800 160Q480 170 480 300V760Z")
			var i_27 = 0.0
			var _first82 = true
			while true:
				if not _first82:
					i_27 = J.n(i_27) + 1.0
					pass
				_first82 = false
				if not (J.lt(i_27, 22.0)):
					break
				var t_1 = J.div(J.n(i_27), 21.0)
				var a_8 = (PI * J.n(J.add(1.0, t_1)))
				var x_40 = (800.0 + (J.m_cos(a_8) * 330.0))
				var y_31 = (300.0 + (J.m_sin(a_8) * 150.0))
				o_12 = (J.s(o_12) + (((((((((((("<path d=\"M" + J.mc_toFixed((J.n(x_40) - 12.0), 0.0)) + " ") + J.mc_toFixed((J.n(y_31) - 4.0), 0.0)) + "L") + J.mc_toFixed(x_40, 0.0)) + " ") + J.mc_toFixed(J.add(y_31, 38.0), 0.0)) + "L") + J.mc_toFixed(J.add(x_40, 12.0), 0.0)) + " ") + J.mc_toFixed((J.n(y_31) - 4.0), 0.0)) + "Z\" fill=\"#e8dcc0\" opacity=\".55\"/>"))
				pass
			for sx_1 in J.iter([(-1.0), 1.0]):
				var i_28 = 0.0
				var _first83 = true
				while true:
					if not _first83:
						i_28 = J.n(i_28) + 1.0
						pass
					_first83 = false
					if not (J.lt(i_28, 9.0)):
						break
					var x_41 = (800.0 + (J.n(sx_1) * 330.0))
					var y_32 = (330.0 + (J.n(i_28) * 46.0))
					o_12 = (J.s(o_12) + (((((((((((("<path d=\"M" + J.s((J.n(x_41) - (J.n(sx_1) * 4.0)))) + " ") + J.s((J.n(y_32) - 14.0))) + "L") + J.s(J.add(x_41, (J.n(sx_1) * 30.0)))) + " ") + J.s(y_32)) + "L") + J.s((J.n(x_41) - (J.n(sx_1) * 4.0)))) + " ") + J.s(J.add(y_32, 14.0))) + "Z\" fill=\"#e8dcc0\" opacity=\".45\"/>"))
					pass
				pass
			var _f84 = func(x_42 = null):
				return ((((((((((("<path d=\"M" + J.s(x_42)) + " 0V260\" stroke=\"#0a0806\" stroke-width=\"2\"/><path d=\"M") + J.s((J.n(x_42) - 20.0))) + " 260H") + J.s(J.add(x_42, 20.0))) + "L") + J.s(J.add(x_42, 14.0))) + " 300H") + J.s((J.n(x_42) - 14.0))) + "Z\" fill=\"#c8a24a\" opacity=\".6\"/>") + J.s(scSmoke(x_42, 300.0, 160.0)))
			o_12 = (J.s(o_12) + (J.mc_join(J.mc_map([620.0, 980.0], _f84), "") + "<path d=\"M720 760V560L800 470L880 560V760Z\" fill=\"#c8a24a\" opacity=\".22\"/><path d=\"M800 500V640M760 560H840\" stroke=\"#e8dcc0\" stroke-opacity=\".5\" stroke-width=\"8\"/>"))
			return o_12
		return arFrame("The Bishop of Teeth", r_13, _f81, [24.0, "#f0e0b0"])
	var _f85 = func(r_14 = null):
		var _f86 = func(c1_4 = null, c2_4 = null):
			var o_13 = "<path d=\"M690 780C700 620 720 520 740 440C700 400 640 360 560 330C650 340 710 370 760 410C760 330 740 250 700 180C760 240 790 320 800 400C820 320 860 240 920 180C880 260 850 330 840 410C890 370 950 340 1040 330C960 360 900 400 860 440C880 520 900 620 910 780Z\" fill=\"#0a0806\"/>"
			o_13 = (J.s(o_13) + "<ellipse cx=\"800\" cy=\"210\" rx=\"430\" ry=\"190\" fill=\"#1e2a10\"/><ellipse cx=\"800\" cy=\"210\" rx=\"430\" ry=\"190\" fill=\"url(#arS)\"/>")
			var i_29 = 0.0
			var _first87 = true
			while true:
				if not _first87:
					i_29 = J.n(i_29) + 1.0
					pass
				_first87 = false
				if not (J.lt(i_29, 40.0)):
					break
				var a_9 = ((J.n(J.fcall(r_14, [])) * PI) * 2.0)
				var d_2 = J.m_sqrt(J.fcall(r_14, []))
				o_13 = (J.s(o_13) + (((((("<circle cx=\"" + J.mc_toFixed((800.0 + ((J.m_cos(a_9) * 400.0) * J.n(d_2))), 0.0)) + "\" cy=\"") + J.mc_toFixed((210.0 + ((J.m_sin(a_9) * 170.0) * J.n(d_2))), 0.0)) + "\" r=\"") + J.mc_toFixed((6.0 + (J.n(J.fcall(r_14, [])) * 5.0)), 1.0)) + "\" fill=\"#8a2416\" opacity=\".75\"/>"))
				pass
			o_13 = (J.s(o_13) + "<ellipse cx=\"775\" cy=\"520\" rx=\"12\" ry=\"16\" fill=\"#ffb347\" opacity=\".7\" class=\"sc-flk\"/><ellipse cx=\"825\" cy=\"520\" rx=\"12\" ry=\"16\" fill=\"#ffb347\" opacity=\".7\" class=\"sc-flk\"/><path d=\"M780 580Q800 600 820 580\" stroke=\"#000\" stroke-width=\"10\" fill=\"none\"/>")
			var i_30 = 0.0
			var _first88 = true
			while true:
				if not _first88:
					i_30 = J.n(i_30) + 1.0
					pass
				_first88 = false
				if not (J.lt(i_30, 10.0)):
					break
				var sx_2 = (1.0 if J.t(J.mod(i_30, 2.0)) else (-1.0))
				var x2 = (800.0 + (J.n(sx_2) * (200.0 + (J.n(J.fcall(r_14, [])) * 600.0))))
				o_13 = (J.s(o_13) + (((((((((((("<path d=\"M800 780C" + J.s((800.0 + (J.n(sx_2) * 80.0)))) + " 800 ") + J.mc_toFixed((J.n(x2) - (J.n(sx_2) * 120.0)), 0.0)) + " ") + J.mc_toFixed((820.0 + (J.n(J.fcall(r_14, [])) * 40.0)), 0.0)) + " ") + J.mc_toFixed(x2, 0.0)) + " ") + J.mc_toFixed((840.0 + (J.n(J.fcall(r_14, [])) * 50.0)), 0.0)) + "\" stroke=\"#0a0806\" stroke-width=\"") + J.mc_toFixed((10.0 + (J.n(J.fcall(r_14, [])) * 12.0)), 0.0)) + "\" fill=\"none\" stroke-linecap=\"round\"/>"))
				pass
			return o_13
		return arFrame("The Orchard Mother", r_14, _f86, [30.0, "#c8d890"])
	var _f89 = func(r_15 = null):
		var _f90 = func(c1_5 = null, c2_5 = null):
			var o_14 = J.add(arRing(800.0, 330.0, 170.0, c2_5, 6.0, 0.35, "sc-flk"), arRing(800.0, 330.0, 210.0, c2_5, 2.0, 0.2))
			var i_31 = 0.0
			var _first91 = true
			while true:
				if not _first91:
					i_31 = J.n(i_31) + 1.0
					pass
				_first91 = false
				if not (J.lt(i_31, 16.0)):
					break
				var a_10 = J.div((J.n(i_31) * PI), 8.0)
				o_14 = (J.s(o_14) + (((((((((("<path d=\"M" + J.mc_toFixed((800.0 + (J.m_cos(a_10) * 180.0)), 0.0)) + " ") + J.mc_toFixed((330.0 + (J.m_sin(a_10) * 180.0)), 0.0)) + "L") + J.mc_toFixed((800.0 + (J.m_cos(a_10) * 250.0)), 0.0)) + " ") + J.mc_toFixed((330.0 + (J.m_sin(a_10) * 250.0)), 0.0)) + "\" stroke=\"") + J.s(c2_5)) + "\" stroke-opacity=\".18\" stroke-width=\"3\"/>"))
				pass
			o_14 = (J.s(o_14) + (J.s(J.add(arSil("M700 760V380L720 320L750 360L800 280L850 360L880 320L900 380V760Z"), arSil("M640 760V600H960V760Z"))) + "<path d=\"M720 300L740 250L770 285L800 230L830 285L860 250L880 300Z\" fill=\"#e8c860\" opacity=\".6\"/>"))
			var i_32 = 0.0
			var _first92 = true
			while true:
				if not _first92:
					i_32 = J.n(i_32) + 1.0
					pass
				_first92 = false
				if not (J.lt(i_32, 10.0)):
					break
				var sx_3 = (1.0 if J.t(J.mod(i_32, 2.0)) else (-1.0))
				var x_43 = (800.0 + (J.n(sx_3) * (260.0 + (J.m_floor(J.div(J.n(i_32), 2.0)) * 110.0))))
				o_14 = (J.s(o_14) + (((((((((((("<path d=\"M" + J.s((J.n(x_43) - 22.0))) + " 760V640Q") + J.s((J.n(x_43) - 22.0))) + " 600 ") + J.s(x_43)) + " 595Q") + J.s(J.add(x_43, 22.0))) + " 600 ") + J.s(J.add(x_43, 22.0))) + " 640V760Z\" fill=\"#0a0908\" opacity=\".85\"/><circle cx=\"") + J.s(x_43)) + "\" cy=\"585\" r=\"14\" fill=\"#0a0908\" opacity=\".85\"/>"))
				pass
			return o_14
		return arFrame("The Pale Sovereign", r_15, _f90, [26.0, "#f0e8d0"])
	var _f93 = func(r_16 = null):
		var _f94 = func(c1_6 = null, c2_6 = null):
			var o_15 = "<g fill=\"#060404\">"
			var x_44 = 420.0
			var _first95 = true
			while true:
				if not _first95:
					x_44 = J.add(x_44, 60.0)
					pass
				_first95 = false
				if not (J.le(x_44, 1180.0)):
					break
				o_15 = (J.s(o_15) + (((((((("<rect x=\"" + J.s((J.n(x_44) - 7.0))) + "\" y=\"120\" width=\"14\" height=\"640\"/><path d=\"M") + J.s((J.n(x_44) - 12.0))) + " 130L") + J.s(x_44)) + " 96L") + J.s(J.add(x_44, 12.0))) + " 130Z\"/>"))
				pass
			o_15 = (J.s(o_15) + "<rect x=\"400\" y=\"200\" width=\"800\" height=\"16\"/><rect x=\"400\" y=\"600\" width=\"800\" height=\"16\"/></g>")
			o_15 = (J.s(o_15) + (("<ellipse cx=\"740\" cy=\"400\" rx=\"40\" ry=\"16\" fill=\"#ff3a1a\" class=\"sc-flk\"/><ellipse cx=\"860\" cy=\"400\" rx=\"40\" ry=\"16\" fill=\"#ff3a1a\" class=\"sc-flk\"/><ellipse cx=\"740\" cy=\"400\" rx=\"10\" ry=\"14\" fill=\"#1a0402\"/><ellipse cx=\"860\" cy=\"400\" rx=\"10\" ry=\"14\" fill=\"#1a0402\"/>" + J.s(scGlow(800.0, 400.0, 160.0, "#ff3a1a", 0.18))) + "<path d=\"M690 520L720 600L750 530L780 610L800 540L820 610L850 530L880 600L910 520\" stroke=\"#e8dcc0\" stroke-opacity=\".35\" stroke-width=\"6\" fill=\"none\"/>"))
			var i_33 = 0.0
			var _first96 = true
			while true:
				if not _first96:
					i_33 = J.n(i_33) + 1.0
					pass
				_first96 = false
				if not (J.lt(i_33, 4.0)):
					break
				var x_45 = (200.0 + (J.n(i_33) * 30.0))
				o_15 = (J.s(o_15) + (((((((("<path d=\"M" + J.s(x_45)) + " 300L") + J.s(J.add(x_45, 50.0))) + " 520\" stroke=\"#c83a2a\" stroke-opacity=\".4\" stroke-width=\"6\" stroke-linecap=\"round\"/><path d=\"M") + J.s((1300.0 + (J.n(i_33) * 30.0)))) + " 320L") + J.s((1350.0 + (J.n(i_33) * 30.0)))) + " 540\" stroke=\"#c83a2a\" stroke-opacity=\".4\" stroke-width=\"6\" stroke-linecap=\"round\"/>"))
				pass
			return o_15
		return arFrame("The Gate Hound", r_16, _f94, [40.0, "#ff7a40", "sc-ember"])
	var _f97 = func(r_17 = null):
		var _f98 = func(c1_7 = null, c2_7 = null):
			var o_16 = ""
			for sx_4 in J.iter([(-1.0), 1.0]):
				var i_34 = 0.0
				var _first99 = true
				while true:
					if not _first99:
						i_34 = J.n(i_34) + 1.0
						pass
					_first99 = false
					if not (J.lt(i_34, 7.0)):
						break
					var a_11 = (((-0.15) - (J.n(i_34) * 0.11)) * PI)
					var len_ = (420.0 - (J.n(i_34) * 30.0))
					o_16 = (J.s(o_16) + (((((((((((("<path d=\"M800 420Q" + J.s((800.0 + ((J.n(sx_4) * J.n(len_)) * 0.5)))) + " ") + J.mc_toFixed((420.0 + ((J.m_sin(a_11) * J.n(len_)) * 0.9)), 0.0)) + " ") + J.mc_toFixed((800.0 + ((J.n(sx_4) * J.n(len_)) * J.m_cos((J.n(a_11) * 0.6)))), 0.0)) + " ") + J.mc_toFixed((420.0 + ((J.m_sin(a_11) * J.n(len_)) * 0.6)), 0.0)) + "\" stroke=\"#ff8a3c\" stroke-opacity=\"") + J.mc_toFixed((0.35 - (J.n(i_34) * 0.035)), 2.0)) + "\" stroke-width=\"") + J.s((14.0 - J.n(i_34)))) + "\" fill=\"none\" stroke-linecap=\"round\" class=\"sc-flk\"/>"))
					pass
				pass
			var _f100 = func(_p0 = null):
				var x_46 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				var y_33 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
				return (((("<ellipse cx=\"" + J.s(x_46)) + "\" cy=\"") + J.s(y_33)) + "\" rx=\"40\" ry=\"8\" fill=\"#3a1406\"/>")
			o_16 = (J.s(o_16) + (("<ellipse cx=\"800\" cy=\"790\" rx=\"520\" ry=\"60\" fill=\"#ff6a1a\" opacity=\".5\" class=\"sc-flk\"/><ellipse cx=\"800\" cy=\"790\" rx=\"380\" ry=\"38\" fill=\"#ffc060\" opacity=\".45\"/>" + J.mc_join(J.mc_map([[700.0, 790.0], [900.0, 800.0], [620.0, 810.0], [980.0, 810.0]], _f100), "")) + J.s(arSil("M760 790V480Q760 440 800 430Q840 440 840 480V790Z", 0.9))))
			var i_35 = 0.0
			var _first101 = true
			while true:
				if not _first101:
					i_35 = J.n(i_35) + 1.0
					pass
				_first101 = false
				if not (J.lt(i_35, 3.0)):
					break
				o_16 = J.add(o_16, arRing(800.0, 420.0, (90.0 + (J.n(i_35) * 60.0)), "#ffb050", 2.0, (0.3 - (J.n(i_35) * 0.08)), "sc-flk"))
				pass
			return o_16
		return arFrame("Cinder Matron", r_17, _f98, [60.0, "#ffb050", "sc-ember"])
	var _f102 = func(r_18 = null):
		var _f103 = func(c1_8 = null, c2_8 = null):
			var o_17 = J.add(arRing(800.0, 380.0, 200.0, "#5a5a54", 22.0, 0.9), arRing(800.0, 380.0, 200.0, "#9a9a90", 2.0, 0.4))
			var i_36 = 0.0
			var _first104 = true
			while true:
				if not _first104:
					i_36 = J.n(i_36) + 1.0
					pass
				_first104 = false
				if not (J.lt(i_36, 12.0)):
					break
				var a_12 = J.div((J.n(i_36) * PI), 6.0)
				o_17 = (J.s(o_17) + (((((((((((("<path d=\"M800 380L" + J.mc_toFixed((800.0 + (J.m_cos(a_12) * 200.0)), 0.0)) + " ") + J.mc_toFixed((380.0 + (J.m_sin(a_12) * 200.0)), 0.0)) + "\" stroke=\"#3a3a36\" stroke-width=\"10\"/><path d=\"M") + J.mc_toFixed((800.0 + (J.m_cos(a_12) * 200.0)), 0.0)) + " ") + J.mc_toFixed((380.0 + (J.m_sin(a_12) * 200.0)), 0.0)) + "l") + J.mc_toFixed((J.m_cos(a_12) * 26.0), 0.0)) + " ") + J.mc_toFixed((J.m_sin(a_12) * 26.0), 0.0)) + "\" stroke=\"#6a6a62\" stroke-width=\"6\"/>"))
				pass
			var _f105 = func(_p0 = null):
				var x_47 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				var y_34 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
				var _f106 = func(_u_4 = null, i_37 = null):
					return (((("<circle cx=\"" + J.s(((J.n(x_47) - 24.0) + (J.n(i_37) * 12.0)))) + "\" cy=\"") + J.s((J.n(y_34) - 150.0))) + "\" r=\"2.5\" fill=\"#8a8a80\"/>")
				return ((((((((((((((((((((((("<path d=\"M" + J.s((J.n(x_47) - 50.0))) + " ") + J.s(y_34)) + "V") + J.s((J.n(y_34) - 260.0))) + "Q") + J.s(x_47)) + " ") + J.s((J.n(y_34) - 330.0))) + " ") + J.s(J.add(x_47, 50.0))) + " ") + J.s((J.n(y_34) - 260.0))) + "V") + J.s(y_34)) + "Z\" fill=\"#1a1a18\"/><path d=\"M") + J.s((J.n(x_47) - 30.0))) + " ") + J.s((J.n(y_34) - 240.0))) + "H") + J.s(J.add(x_47, 30.0))) + "\" stroke=\"#6a6a62\" stroke-width=\"3\"/>") + J.mc_join(J.call_static("Array", "from", [{"length": 5.0}, _f106]), ""))
			o_17 = (J.s(o_17) + (((("<circle cx=\"800\" cy=\"380\" r=\"34\" fill=\"#2a2a26\"/>" + J.mc_join(J.mc_map([[420.0, 760.0], [1180.0, 760.0]], _f105), "")) + J.s(scGear(560.0, 250.0, 60.0, "#2a2a26"))) + J.s(scGear(1050.0, 230.0, 46.0, "#2a2a26"))) + J.s(scGear(1180.0, 420.0, 38.0, "#2a2a26"))))
			return o_17
		return arFrame("The Iron Inquisitor", r_18, _f103, [22.0, "#c8c8c0"])
	var _f107 = func(r_19 = null):
		var _f108 = func(c1_9 = null, c2_9 = null):
			var o_18 = ""
			for x_48 in J.iter([380.0, 560.0, 1040.0, 1220.0]):
				var _f109 = func(_u_5 = null, i_38 = null):
					return (((((("<ellipse cx=\"" + J.s(x_48)) + "\" cy=\"") + J.s((320.0 + (J.n(i_38) * 70.0)))) + "\" rx=\"") + J.s((18.0 + (J.n(i_38) * 5.0)))) + "\" ry=\"9\" fill=\"#050403\"/>")
				o_18 = (J.s(o_18) + ((((((((((((((("<path d=\"M" + J.s((J.n(x_48) - 50.0))) + " 760C") + J.s((J.n(x_48) - 70.0))) + " 600 ") + J.s((J.n(x_48) - 30.0))) + " 400 ") + J.s(x_48)) + " 260C") + J.s(J.add(x_48, 30.0))) + " 400 ") + J.s(J.add(x_48, 70.0))) + " 600 ") + J.s(J.add(x_48, 50.0))) + " 760Z\" fill=\"#1e2410\"/>") + J.mc_join(J.call_static("Array", "from", [{"length": 6.0}, _f109]), "")))
				pass
			o_18 = (J.s(o_18) + "<g fill=\"#0a0c04\">")
			var i_39 = 0.0
			var _first110 = true
			while true:
				if not _first110:
					i_39 = J.n(i_39) + 1.0
					pass
				_first110 = false
				if not (J.lt(i_39, 380.0)):
					break
				var a_13 = ((J.n(J.fcall(r_19, [])) * PI) * 2.0)
				var d_3 = (J.m_pow(J.fcall(r_19, []), 0.6) * 300.0)
				o_18 = (J.s(o_18) + (((((((("<circle class=\"" + ("sc-mote" if J.t(J.mod(i_39, 3.0)) else "sc-mote d2")) + "\" cx=\"") + J.mc_toFixed((800.0 + ((J.m_cos(a_13) * J.n(d_3)) * 1.3)), 0.0)) + "\" cy=\"") + J.mc_toFixed((400.0 + ((J.m_sin(a_13) * J.n(d_3)) * 0.8)), 0.0)) + "\" r=\"") + J.mc_toFixed((1.0 + (J.n(J.fcall(r_19, [])) * 2.0)), 1.0)) + "\"/>"))
				pass
			o_18 = (J.s(o_18) + "</g>")
			o_18 = (J.s(o_18) + "<path d=\"M0 790Q400 770 800 790T1600 790V900H0Z\" fill=\"#3a4a10\" opacity=\".3\"/>")
			return o_18
		return arFrame("Lord of Flies", r_19, _f108, [20.0, "#c8d870"])
	var _f111 = func(r_20 = null):
		var _f112 = func(c1_10 = null, c2_10 = null):
			var o_19 = ""
			var i_40 = 0.0
			var _first113 = true
			while true:
				if not _first113:
					i_40 = J.n(i_40) + 1.0
					pass
				_first113 = false
				if not (J.lt(i_40, 15.0)):
					break
				var x_49 = (520.0 + (J.n(i_40) * 40.0))
				var h_6 = (200.0 + (J.m_sin((J.div(J.n(i_40), 14.0) * PI)) * 260.0))
				o_19 = (J.s(o_19) + (((((((((((((("<rect x=\"" + J.s((J.n(x_49) - 14.0))) + "\" y=\"") + J.s((700.0 - J.n(h_6)))) + "\" width=\"28\" height=\"") + J.s(h_6)) + "\" rx=\"12\" fill=\"#d8ccb0\" opacity=\".5\"/><ellipse cx=\"") + J.s(x_49)) + "\" cy=\"") + J.s((700.0 - J.n(h_6)))) + "\" rx=\"16\" ry=\"10\" fill=\"#d8ccb0\" opacity=\".6\"/><rect x=\"") + J.s((J.n(x_49) - 8.0))) + "\" y=\"") + J.s((640.0 - (J.n(h_6) * 0.2)))) + "\" width=\"16\" height=\"10\" fill=\"#050403\"/>"))
				pass
			o_19 = (J.s(o_19) + "<rect x=\"480\" y=\"700\" width=\"640\" height=\"60\" fill=\"#0a0806\"/>")
			var k_5 = 0.0
			var _first114 = true
			while true:
				if not _first114:
					k_5 = J.n(k_5) + 1.0
					pass
				_first114 = false
				if not (J.lt(k_5, 5.0)):
					break
				var y_35 = (140.0 + (J.n(k_5) * 16.0))
				o_19 = (J.s(o_19) + (((((((((((("<path class=\"sc-fog" + (" d2" if J.t(J.mod(k_5, 2.0)) else "")) + "\" d=\"M0 ") + J.s(y_35)) + "Q400 ") + J.s((J.n(y_35) - 40.0))) + " 800 ") + J.s(y_35)) + "T1600 ") + J.s(y_35)) + "\" stroke=\"") + J.s(c2_10)) + "\" stroke-opacity=\".25\" stroke-width=\"2\" fill=\"none\"/>"))
				pass
			var i_41 = 0.0
			var _first115 = true
			while true:
				if not _first115:
					i_41 = J.n(i_41) + 1.0
					pass
				_first115 = false
				if not (J.lt(i_41, 10.0)):
					break
				var x_50 = (J.n(J.fcall(r_20, [])) * 1600.0)
				var y_36 = (120.0 + (J.n(J.fcall(r_20, [])) * 90.0))
				o_19 = (J.s(o_19) + (((((((((((("<ellipse cx=\"" + J.mc_toFixed(x_50, 0.0)) + "\" cy=\"") + J.mc_toFixed(y_36, 0.0)) + "\" rx=\"8\" ry=\"6\" fill=\"") + J.s(c2_10)) + "\" opacity=\".45\" class=\"sc-mote\"/><path d=\"M") + J.mc_toFixed(J.add(x_50, 7.0), 0.0)) + " ") + J.mc_toFixed(y_36, 0.0)) + "v-30\" stroke=\"") + J.s(c2_10)) + "\" stroke-opacity=\".45\" stroke-width=\"2\" class=\"sc-mote\"/>"))
				pass
			return o_19
		return arFrame("The Bone Cantor", r_20, _f112, [24.0, "#f0e0c0"])
	var _f116 = func(r_21 = null):
		var _f117 = func(c1_11 = null, c2_11 = null):
			var o_20 = ""
			var i_42 = 0.0
			var _first118 = true
			while true:
				if not _first118:
					i_42 = J.n(i_42) + 1.0
					pass
				_first118 = false
				if not (J.lt(i_42, 16.0)):
					break
				var a_14 = (J.div((J.n(i_42) * PI), 8.0) + 0.2)
				var x_51 = (800.0 + (J.m_cos(a_14) * 1000.0))
				var y_37 = (400.0 + (J.m_sin(a_14) * 700.0))
				o_20 = J.add(o_20, arChain(800.0, 400.0, J.mc_toFixed(x_51, 0.0), J.mc_toFixed(y_37, 0.0), "#5a4a3a"))
				pass
			o_20 = (J.s(o_20) + ("<circle cx=\"800\" cy=\"400\" r=\"60\" fill=\"#0a0806\"/>" + J.s(arRing(800.0, 400.0, 60.0, c2_11, 4.0, 0.5))))
			for _it119 in J.iter([[460.0, 280.0], [1140.0, 300.0], [620.0, 520.0], [980.0, 540.0]]):
				var x_52 = (_it119[0] if _it119 is Array and _it119.size() > 0 else J.gi(_it119, 0.0))
				var y_38 = (_it119[1] if _it119 is Array and _it119.size() > 1 else J.gi(_it119, 1.0))
				var _f120 = func(_u_6 = null, i_43 = null):
					return (((((("<path d=\"M" + J.s(((J.n(x_52) - 18.0) + (J.n(i_43) * 12.0)))) + " ") + J.s(y_38)) + "V") + J.s(J.add(y_38, 98.0))) + "\" stroke=\"#0a0806\" stroke-width=\"3\"/>")
				o_20 = (J.s(o_20) + ((((((((((((((((((((("<path d=\"M" + J.s(x_52)) + " 0V") + J.s(y_38)) + "\" stroke=\"#0a0806\" stroke-width=\"3\"/><path d=\"M") + J.s((J.n(x_52) - 30.0))) + " ") + J.s(y_38)) + "H") + J.s(J.add(x_52, 30.0))) + "V") + J.s(J.add(y_38, 90.0))) + "Q") + J.s(x_52)) + " ") + J.s(J.add(y_38, 110.0))) + " ") + J.s((J.n(x_52) - 30.0))) + " ") + J.s(J.add(y_38, 90.0))) + "Z\" fill=\"none\" stroke=\"#0a0806\" stroke-width=\"5\"/>") + J.mc_join(J.call_static("Array", "from", [{"length": 4.0}, _f120]), "")))
				pass
			return o_20
		return arFrame("Duke of Chains", r_21, _f117, [22.0, "#c8b090"])
	var _f121 = func(r_22 = null):
		var _f122 = func(c1_12 = null, c2_12 = null):
			var o_21 = (((((J.s(arSil("M700 760V160H730V760ZM870 760V160H900V760ZM680 140H920V170H680Z")) + "<path d=\"M730 240L870 200V300L730 330Z\" fill=\"#c8c0b0\" opacity=\".65\"/><path d=\"M730 330L870 300\" stroke=\"#e8564a\" stroke-opacity=\".6\" stroke-width=\"3\"/>") + "<path d=\"M740 620H860V660H740Z\" fill=\"#0a0606\"/><path d=\"M780 620Q800 600 820 620\" stroke=\"#0a0606\" stroke-width=\"14\" fill=\"none\"/>") + "<path d=\"M640 760H960L930 680H670Z\" fill=\"#1a0e0c\"/><ellipse cx=\"800\" cy=\"770\" rx=\"160\" ry=\"16\" fill=\"#6a0e08\" opacity=\".7\"/>") + "<g transform=\"rotate(-25 330 600)\"><path d=\"M326 820V380H338V820Z\" fill=\"#1a1210\"/><path d=\"M338 380C420 380 450 440 440 520C400 480 370 470 338 480Z\" fill=\"#b8b0a0\" opacity=\".6\"/></g>") + "<g transform=\"rotate(25 1270 600)\"><path d=\"M1262 820V380H1274V820Z\" fill=\"#1a1210\"/><path d=\"M1262 380C1180 380 1150 440 1160 520C1200 480 1230 470 1262 480Z\" fill=\"#b8b0a0\" opacity=\".6\"/></g>")
			return o_21
		return arFrame("The Pale Executioner", r_22, _f122, [20.0, "#e0d0c0"])
	var _f123 = func(r_23 = null):
		var _f124 = func(c1_13 = null, c2_13 = null):
			var o_22 = arSil("M560 760C520 560 420 360 260 180C420 260 560 400 640 560C700 500 760 480 800 480C840 480 900 500 960 560C1040 400 1180 260 1340 180C1180 360 1080 560 1040 760Z")
			o_22 = J.add(o_22, J.add(arRing(800.0, 600.0, 180.0, "#ff5a2a", 5.0, 0.55, "sc-flk"), arRing(800.0, 600.0, 140.0, "#ff5a2a", 2.0, 0.4)))
			var i_44 = 0.0
			var _first125 = true
			while true:
				if not _first125:
					i_44 = J.n(i_44) + 1.0
					pass
				_first125 = false
				if not (J.lt(i_44, 5.0)):
					break
				var a_15 = (J.div((-PI), 2.0) + J.div(((J.n(i_44) * PI) * 2.0), 5.0))
				var b_4 = (J.div((-PI), 2.0) + J.div(((J.n(J.add(i_44, 2.0)) * PI) * 2.0), 5.0))
				o_22 = (J.s(o_22) + (((((((("<path d=\"M" + J.mc_toFixed((800.0 + (J.m_cos(a_15) * 170.0)), 0.0)) + " ") + J.mc_toFixed((600.0 + (J.m_sin(a_15) * 170.0)), 0.0)) + "L") + J.mc_toFixed((800.0 + (J.m_cos(b_4) * 170.0)), 0.0)) + " ") + J.mc_toFixed((600.0 + (J.m_sin(b_4) * 170.0)), 0.0)) + "\" stroke=\"#ff5a2a\" stroke-opacity=\".45\" stroke-width=\"3\"/>"))
				pass
			var _f126 = func(x_53 = null):
				return scFlame(x_53, 760.0, 5.0)
			o_22 = (J.s(o_22) + ("<ellipse cx=\"770\" cy=\"560\" rx=\"14\" ry=\"6\" fill=\"#ffd060\" class=\"sc-flk\"/><ellipse cx=\"830\" cy=\"560\" rx=\"14\" ry=\"6\" fill=\"#ffd060\" class=\"sc-flk\"/>" + J.mc_join(J.mc_map([300.0, 1300.0], _f126), "")))
			return o_22
		return arFrame("Archdevil Vael", r_23, _f124, [60.0, "#ff8040", "sc-ember"])
	var _f127 = func(r_24 = null):
		var _f128 = func(c1_14 = null, c2_14 = null):
			var o_23 = ""
			var i_45 = 0.0
			var _first129 = true
			while true:
				if not _first129:
					i_45 = J.n(i_45) + 1.0
					pass
				_first129 = false
				if not (J.lt(i_45, 7.0)):
					break
				var x_54 = (500.0 + (J.n(i_45) * 100.0))
				o_23 = (J.s(o_23) + (((((((("<path d=\"M" + J.s((J.n(x_54) - 20.0))) + " 0H") + J.s(J.add(x_54, 20.0))) + "L") + J.s(J.add(x_54, 70.0))) + " 900H") + J.s((J.n(x_54) - 30.0))) + "Z\" fill=\"url(#arS)\" opacity=\".7\"/>"))
				pass
			o_23 = (J.s(o_23) + "<path d=\"M640 260A160 50 0 1 1 960 260\" stroke=\"#f0d870\" stroke-width=\"12\" fill=\"none\" opacity=\".7\" class=\"sc-flk\"/><path d=\"M960 260A160 50 0 0 1 820 308\" stroke=\"#f0d870\" stroke-width=\"12\" fill=\"none\" opacity=\".3\"/>")
			for sx_5 in J.iter([(-1.0), 1.0]):
				var i_46 = 0.0
				var _first130 = true
				while true:
					if not _first130:
						i_46 = J.n(i_46) + 1.0
						pass
					_first130 = false
					if not (J.lt(i_46, 8.0)):
						break
					var a_16 = ((0.1 + (J.n(i_46) * 0.09)) * PI)
					o_23 = (J.s(o_23) + (((((((((((("<path d=\"M800 400Q" + J.mc_toFixed((800.0 + ((J.n(sx_5) * 220.0) * J.m_cos(a_16))), 0.0)) + " ") + J.mc_toFixed((400.0 - (260.0 * J.m_sin(a_16))), 0.0)) + " ") + J.mc_toFixed((800.0 + ((J.n(sx_5) * (420.0 - (J.n(i_46) * 18.0))) * J.m_cos((J.n(a_16) * 0.8)))), 0.0)) + " ") + J.mc_toFixed((420.0 - (200.0 * J.m_sin(a_16))), 0.0)) + "\" stroke=\"#e8e0c8\" stroke-opacity=\"") + J.mc_toFixed((0.3 - (J.n(i_46) * 0.025)), 2.0)) + "\" stroke-width=\"") + J.s((16.0 - J.n(i_46)))) + "\" fill=\"none\" stroke-linecap=\"round\"/>"))
					pass
				pass
			var i_47 = 0.0
			var _first131 = true
			while true:
				if not _first131:
					i_47 = J.n(i_47) + 1.0
					pass
				_first131 = false
				if not (J.lt(i_47, 22.0)):
					break
				var x_55 = (J.n(J.fcall(r_24, [])) * 1600.0)
				var y_39 = (J.n(J.fcall(r_24, [])) * 800.0)
				var a_17 = ((J.n(J.fcall(r_24, [])) * 80.0) - 40.0)
				o_23 = (J.s(o_23) + (((((((((("<path class=\"sc-ash\" transform=\"rotate(" + J.mc_toFixed(a_17, 0.0)) + " ") + J.mc_toFixed(x_55, 0.0)) + " ") + J.mc_toFixed(y_39, 0.0)) + ")\" d=\"M") + J.mc_toFixed(x_55, 0.0)) + " ") + J.mc_toFixed(y_39, 0.0)) + "q6 -14 0 -30q-6 16 0 30\" fill=\"#e8e0c8\" opacity=\".5\"/>"))
				pass
			return o_23
		return arFrame("The Hollow Seraph", r_24, _f128, [30.0, "#fff0c0"])
	var _f132 = func(r_25 = null):
		var _f133 = func(c1_15 = null, c2_15 = null):
			var o_24 = ""
			var i_48 = 0.0
			var _first134 = true
			while true:
				if not _first134:
					i_48 = J.n(i_48) + 1.0
					pass
				_first134 = false
				if not (J.lt(i_48, 4.0)):
					break
				o_24 = J.add(o_24, arRing(800.0, 820.0, (300.0 + (J.n(i_48) * 140.0)), "#ff3a1a", (8.0 - J.n(i_48)), (0.35 - (J.n(i_48) * 0.06)), "sc-flk"))
				pass
			var _f135 = func(_p0 = null):
				var x_56 = (_p0[0] if _p0 is Array and _p0.size() > 0 else J.gi(_p0, 0.0))
				var y_40 = (_p0[1] if _p0 is Array and _p0.size() > 1 else J.gi(_p0, 1.0))
				return scFlame(x_56, y_40, 4.0)
			o_24 = (J.s(o_24) + (((J.s(arSil("M420 760C400 520 480 320 620 240C560 140 600 40 660 20C640 100 660 170 720 220C760 210 840 210 880 220C940 170 960 100 940 20C1000 40 1040 140 980 240C1120 320 1200 520 1180 760Z", 0.95)) + "<ellipse cx=\"740\" cy=\"330\" rx=\"22\" ry=\"9\" fill=\"#ff5a1a\" class=\"sc-flk\"/><ellipse cx=\"860\" cy=\"330\" rx=\"22\" ry=\"9\" fill=\"#ff5a1a\" class=\"sc-flk\"/>") + J.s(arSil("M640 760V640H960V760Z"))) + J.mc_join(J.mc_map([[560.0, 640.0], [1040.0, 640.0]], _f135), "")))
			return o_24
		return arFrame("Abaddon, King of Hell", r_25, _f133, [80.0, "#ff6a2a", "sc-ember"])
	var _f136 = func(r_26 = null):
		var _f137 = func(c1_16 = null, c2_16 = null):
			var o_25 = ""
			var i_49 = 0.0
			var _first138 = true
			while true:
				if not _first138:
					i_49 = J.n(i_49) + 1.0
					pass
				_first138 = false
				if not (J.lt(i_49, 8.0)):
					break
				var x_57 = ((200.0 + (J.n(i_49) * 170.0)) + (J.n(J.fcall(r_26, [])) * 40.0))
				var y_41 = (300.0 + (J.n(J.fcall(r_26, [])) * 300.0))
				o_25 = (J.s(o_25) + (((((((((("<ellipse class=\"sc-fog" + (" d2" if J.t(J.mod(i_49, 2.0)) else "")) + "\" cx=\"") + J.mc_toFixed(x_57, 0.0)) + "\" cy=\"") + J.mc_toFixed(y_41, 0.0)) + "\" rx=\"") + J.mc_toFixed((120.0 + (J.n(J.fcall(r_26, [])) * 80.0)), 0.0)) + "\" ry=\"") + J.mc_toFixed((50.0 + (J.n(J.fcall(r_26, [])) * 30.0)), 0.0)) + "\" fill=\"#7aa02a\" opacity=\".18\" filter=\"url(#scB)\"/>"))
				pass
			var _f139 = func():
				var x_58 = (J.n(J.fcall(r_26, [])) * 1600.0)
				var y_42 = (790.0 + (J.n(J.fcall(r_26, [])) * 80.0))
				return (((("<ellipse cx=\"" + J.mc_toFixed(x_58, 0.0)) + "\" cy=\"") + J.mc_toFixed(y_42, 0.0)) + "\" rx=\"16\" ry=\"7\"/>")
			o_25 = (J.s(o_25) + (((((J.s(arSil("M600 760Q600 520 800 480Q1000 520 1000 760Z")) + "<path d=\"M760 500L780 440L800 470L820 440L840 500Z\" fill=\"#c8a24a\" opacity=\".5\"/>") + J.s(arEyes(r_26, 60.0, "#c8f050", 280.0, 760.0))) + "<g fill=\"#0a0c06\">") + J.mc_join(J.call_static("Array", "from", [{"length": 30.0}, _f139]), "")) + "</g>"))
			return o_25
		return arFrame("The Plague Matriarch", r_26, _f137, [40.0, "#c8f070"])
	var _f140 = func(r_27 = null):
		var _f141 = func(c1_17 = null, c2_17 = null):
			var o_26 = ""
			var i_50 = 0.0
			var _first142 = true
			while true:
				if not _first142:
					i_50 = J.n(i_50) + 1.0
					pass
				_first142 = false
				if not (J.lt(i_50, 6.0)):
					break
				var x_59 = (420.0 + (J.n(i_50) * 152.0))
				o_26 = (J.s(o_26) + (((((((((((((((((((((((("<path d=\"M" + J.s((J.n(x_59) - 40.0))) + " 760V") + J.s((260.0 + (J.m_abs((J.n(i_50) - 2.5)) * 40.0)))) + "Q") + J.s(x_59)) + " ") + J.s((200.0 + (J.m_abs((J.n(i_50) - 2.5)) * 40.0)))) + " ") + J.s(J.add(x_59, 40.0))) + " ") + J.s((260.0 + (J.m_abs((J.n(i_50) - 2.5)) * 40.0)))) + "V760Z\" fill=\"#0a1612\"/><path d=\"M") + J.s((J.n(x_59) - 24.0))) + " 760V") + J.s((290.0 + (J.m_abs((J.n(i_50) - 2.5)) * 40.0)))) + "Q") + J.s(x_59)) + " ") + J.s((250.0 + (J.m_abs((J.n(i_50) - 2.5)) * 40.0)))) + " ") + J.s(J.add(x_59, 24.0))) + " ") + J.s((290.0 + (J.m_abs((J.n(i_50) - 2.5)) * 40.0)))) + "V760Z\" fill=\"#3a8a6a\" opacity=\".2\"/>"))
				pass
			var i_51 = 0.0
			var _first143 = true
			while true:
				if not _first143:
					i_51 = J.n(i_51) + 1.0
					pass
				_first143 = false
				if not (J.lt(i_51, 8.0)):
					break
				var x_60 = (420.0 + (J.n(i_51) * 110.0))
				o_26 = (J.s(o_26) + (((("<path d=\"M" + J.s(x_60)) + " 0L") + J.s(J.add(x_60, 60.0))) + " 900\" stroke=\"#9ae0c0\" stroke-opacity=\".06\" stroke-width=\"40\"/>"))
				pass
			var _f144 = func():
				return (((((("<circle class=\"sc-ember\" cx=\"" + J.mc_toFixed((J.n(J.fcall(r_27, [])) * 1600.0), 0.0)) + "\" cy=\"") + J.mc_toFixed((300.0 + (J.n(J.fcall(r_27, [])) * 580.0)), 0.0)) + "\" r=\"") + J.mc_toFixed((2.0 + (J.n(J.fcall(r_27, [])) * 6.0)), 1.0)) + "\"/>")
			o_26 = (J.s(o_26) + ((("<g fill=\"none\" stroke=\"#c8f0e0\" stroke-opacity=\".5\">" + J.mc_join(J.call_static("Array", "from", [{"length": 40.0}, _f144]), "")) + "</g>") + "<path d=\"M0 120Q400 90 800 120T1600 120\" stroke=\"#9ae0c0\" stroke-opacity=\".25\" stroke-width=\"3\" fill=\"none\" class=\"sc-fog\"/>"))
			return o_26
		return arFrame("The Drowned Abbot", r_27, _f141, [10.0, "#c8f0e0"])
	var _f145 = func(r_28 = null):
		var _f146 = func(c1_18 = null, c2_18 = null):
			var o_27 = (("<path d=\"M200 700C300 420 560 760 700 520C820 300 1100 600 1200 360C1260 220 1380 200 1420 280\" stroke=\"#140604\" stroke-width=\"90\" fill=\"none\" stroke-linecap=\"round\"/>" + "<path d=\"M200 700C300 420 560 760 700 520C820 300 1100 600 1200 360C1260 220 1380 200 1420 280\" stroke=\"#ff6a1a\" stroke-opacity=\".4\" stroke-width=\"6\" fill=\"none\" stroke-dasharray=\"20 26\" class=\"sc-flk\"/>") + "<path d=\"M1380 250L1470 230L1450 290L1400 310Z\" fill=\"#140604\"/><ellipse cx=\"1440\" cy=\"262\" rx=\"8\" ry=\"4\" fill=\"#ffd060\" class=\"sc-flk\"/>")
			var i_52 = 0.0
			var _first147 = true
			while true:
				if not _first147:
					i_52 = J.n(i_52) + 1.0
					pass
				_first147 = false
				if not (J.lt(i_52, 12.0)):
					break
				var t_2 = J.div(J.n(i_52), 12.0)
				var x_61 = (220.0 + (J.n(t_2) * 1180.0))
				var y_43 = (560.0 - (J.m_sin((J.n(t_2) * 9.0)) * 150.0))
				o_27 = (J.s(o_27) + (((("<path d=\"M" + J.mc_toFixed(x_61, 0.0)) + " ") + J.mc_toFixed((J.n(y_43) - 40.0), 0.0)) + "l14 -40l14 40\" fill=\"#140604\"/>"))
				pass
			return J.add(o_27, scGlow(800.0, 700.0, 300.0, "#ff6a1a", 0.2))
		return arFrame("The Cinder Wyrm", r_28, _f146, [60.0, "#ffa040", "sc-ember"])
	var _f148 = func(r_29 = null):
		var _f149 = func(c1_19 = null, c2_19 = null):
			var o_28 = ""
			var row_1 = 0.0
			var _first150 = true
			while true:
				if not _first150:
					row_1 = J.n(row_1) + 1.0
					pass
				_first150 = false
				if not (J.lt(row_1, 4.0)):
					break
				var n = (7.0 + (J.n(row_1) * 2.0))
				var y_44 = (420.0 + (J.n(row_1) * 80.0))
				var sc = (0.6 + (J.n(row_1) * 0.2))
				var i_53 = 0.0
				var _first151 = true
				while true:
					if not _first151:
						i_53 = J.n(i_53) + 1.0
						pass
					_first151 = false
					if not (J.lt(i_53, n)):
						break
					var x_62 = (800.0 + ((J.n(i_53) - J.div((J.n(n) - 1.0), 2.0)) * (110.0 * J.n(sc))))
					o_28 = (J.s(o_28) + (((((((((((((((((((((((((((((((("<path d=\"M" + J.mc_toFixed((J.n(x_62) - (24.0 * J.n(sc))), 0.0)) + " ") + J.mc_toFixed(J.add(y_44, (90.0 * J.n(sc))), 0.0)) + "L") + J.mc_toFixed((J.n(x_62) - (18.0 * J.n(sc))), 0.0)) + " ") + J.mc_toFixed(J.add(y_44, (10.0 * J.n(sc))), 0.0)) + "Q") + J.mc_toFixed(x_62, 0.0)) + " ") + J.mc_toFixed((J.n(y_44) - (34.0 * J.n(sc))), 0.0)) + " ") + J.mc_toFixed(J.add(x_62, (18.0 * J.n(sc))), 0.0)) + " ") + J.mc_toFixed(J.add(y_44, (10.0 * J.n(sc))), 0.0)) + "L") + J.mc_toFixed(J.add(x_62, (24.0 * J.n(sc))), 0.0)) + " ") + J.mc_toFixed(J.add(y_44, (90.0 * J.n(sc))), 0.0)) + "Z\" fill=\"#0a0908\" opacity=\"") + J.s((0.6 + (J.n(row_1) * 0.1)))) + "\"/><ellipse cx=\"") + J.mc_toFixed(x_62, 0.0)) + "\" cy=\"") + J.mc_toFixed(J.add(y_44, (12.0 * J.n(sc))), 0.0)) + "\" rx=\"") + J.mc_toFixed((6.0 * J.n(sc)), 1.0)) + "\" ry=\"") + J.mc_toFixed((8.0 * J.n(sc)), 1.0)) + "\" fill=\"") + J.s(c2_19)) + "\" opacity=\".35\" class=\"sc-flk\"/>"))
					pass
				pass
			o_28 = (J.s(o_28) + (J.s(arRing(800.0, 200.0, 90.0, c2_19, 4.0, 0.4, "sc-flk")) + "<path d=\"M760 0L840 0L900 420H700Z\" fill=\"url(#arS)\"/>"))
			return o_28
		return arFrame("The Choir Eternal", r_29, _f149, [26.0, "#fff4d8"])
	var _f152 = func(r_30 = null):
		var _f153 = func(c1_20 = null, c2_20 = null):
			var o_29 = ""
			var i_54 = 0.0
			var _first154 = true
			while true:
				if not _first154:
					i_54 = J.n(i_54) + 1.0
					pass
				_first154 = false
				if not (J.lt(i_54, 26.0)):
					break
				var x0 = (J.n(J.fcall(r_30, [])) * 1600.0)
				var top = J.lt(J.fcall(r_30, []), 0.5)
				var y0 = (0.0 if (top is Array or top is Dictionary or (top and top == top)) else 900.0)
				var x1 = (800.0 + ((J.n(J.fcall(r_30, [])) - 0.5) * 300.0))
				var y1 = (420.0 + ((J.n(J.fcall(r_30, [])) - 0.5) * 120.0))
				o_29 = (J.s(o_29) + (((((((((((((((((("<path d=\"M" + J.mc_toFixed(x0, 0.0)) + " ") + J.s(y0)) + "C") + J.mc_toFixed(J.add(x0, ((J.n(J.fcall(r_30, [])) - 0.5) * 300.0)), 0.0)) + " ") + J.s((200.0 if (top is Array or top is Dictionary or (top and top == top)) else 700.0))) + " ") + J.mc_toFixed(J.add(x1, ((J.n(J.fcall(r_30, [])) - 0.5) * 300.0)), 0.0)) + " ") + J.mc_toFixed(J.add(y1, ((-120.0) if (top is Array or top is Dictionary or (top and top == top)) else 120.0)), 0.0)) + " ") + J.mc_toFixed(x1, 0.0)) + " ") + J.mc_toFixed(y1, 0.0)) + "\" stroke=\"#0c0e06\" stroke-width=\"") + J.mc_toFixed((8.0 + (J.n(J.fcall(r_30, [])) * 18.0)), 0.0)) + "\" fill=\"none\" stroke-linecap=\"round\"/>"))
				pass
			o_29 = (J.s(o_29) + "<path d=\"M720 380L740 300L770 350L800 270L830 350L860 300L880 380Z\" fill=\"#6a8a2a\" opacity=\".5\"/><circle cx=\"800\" cy=\"420\" r=\"70\" fill=\"#0c0e06\"/><ellipse cx=\"780\" cy=\"410\" rx=\"9\" ry=\"12\" fill=\"#c8e060\" class=\"sc-flk\"/><ellipse cx=\"820\" cy=\"410\" rx=\"9\" ry=\"12\" fill=\"#c8e060\" class=\"sc-flk\"/>")
			return o_29
		return arFrame("The Rootking", r_30, _f153, [30.0, "#c8e090"])
	var _f155 = func(r_31 = null):
		var _f156 = func(c1_21 = null, c2_21 = null):
			var o_30 = ""
			var i_55 = 0.0
			var _first157 = true
			while true:
				if not _first157:
					i_55 = J.n(i_55) + 1.0
					pass
				_first157 = false
				if not (J.lt(i_55, 9.0)):
					break
				var d_4 = "M800 420"
				var x_63 = 800.0
				var y_45 = 420.0
				var a_18 = (J.div(((J.n(i_55) * PI) * 2.0), 9.0) + (J.n(J.fcall(r_31, [])) * 0.3))
				var k_6 = 0.0
				var _first158 = true
				while true:
					if not _first158:
						k_6 = J.n(k_6) + 1.0
						pass
					_first158 = false
					if not (J.lt(k_6, 8.0)):
						break
					x_63 = J.add(x_63, (J.m_cos(J.add(a_18, ((J.n(J.fcall(r_31, [])) - 0.5) * 0.8))) * 70.0))
					y_45 = J.add(y_45, (J.m_sin(J.add(a_18, ((J.n(J.fcall(r_31, [])) - 0.5) * 0.8))) * 70.0))
					d_4 = (J.s(d_4) + ((("L" + J.mc_toFixed(x_63, 0.0)) + " ") + J.mc_toFixed(y_45, 0.0)))
					pass
				o_30 = (J.s(o_30) + (("<path d=\"" + J.s(d_4)) + "\" stroke=\"#e8564a\" stroke-opacity=\".55\" stroke-width=\"3\" fill=\"none\" class=\"sc-flk\"/>"))
				pass
			o_30 = (J.s(o_30) + ("<ellipse cx=\"800\" cy=\"420\" rx=\"120\" ry=\"160\" fill=\"#050303\"/><ellipse cx=\"800\" cy=\"420\" rx=\"120\" ry=\"160\" fill=\"none\" stroke=\"#e8564a\" stroke-opacity=\".4\" stroke-width=\"3\"/>" + "<path d=\"M700 290L720 220L750 270L800 200L850 270L880 220L900 290Z\" fill=\"#0a0606\" stroke=\"#e8564a\" stroke-opacity=\".6\" stroke-width=\"2\"/>"))
			return o_30
		return arFrame("The Nameless Sovereign", r_31, _f156, [36.0, "#e8564a", "sc-ember"])
	ARENAS = {"The Rat King": _f69, "The Crypt Warden": _f73, "The Ember Knight": _f76, "The Bishop of Teeth": _f80, "The Orchard Mother": _f85, "The Pale Sovereign": _f89, "The Gate Hound": _f93, "Cinder Matron": _f97, "The Iron Inquisitor": _f102, "Lord of Flies": _f107, "The Bone Cantor": _f111, "Duke of Chains": _f116, "The Pale Executioner": _f121, "Archdevil Vael": _f123, "The Hollow Seraph": _f127, "Abaddon, King of Hell": _f132, "The Plague Matriarch": _f136, "The Drowned Abbot": _f140, "The Cinder Wyrm": _f145, "The Choir Eternal": _f148, "The Rootking": _f152, "The Nameless Sovereign": _f155}
	var _f159 = func(r_32 = null):
		var _f160 = func(c1_22 = null, c2_22 = null):
			var o_31 = "<path d=\"M500 760Q520 300 800 260Q1080 300 1100 760Z\" fill=\"#050403\"/>"
			o_31 = (J.s(o_31) + (("<path d=\"M800 300L560 360V720L800 680ZM800 300L1040 360V720L800 680Z\" fill=\"#0c0908\"/><path d=\"M800 300V680\" stroke=\"" + J.s(c2_22)) + "\" stroke-opacity=\".5\" stroke-width=\"3\"/>"))
			var i_56 = 0.0
			var _first161 = true
			while true:
				if not _first161:
					i_56 = J.n(i_56) + 1.0
					pass
				_first161 = false
				if not (J.lt(i_56, 10.0)):
					break
				var y_46 = (400.0 + (J.n(i_56) * 28.0))
				o_31 = (J.s(o_31) + (((((((((("<path d=\"M590 " + J.s(J.add(y_46, 6.0))) + "L780 ") + J.s(y_46)) + "M820 ") + J.s(y_46)) + "L1010 ") + J.s(J.add(y_46, 6.0))) + "\" stroke=\"") + J.s(c2_22)) + "\" stroke-opacity=\".18\" stroke-width=\"2\"/>"))
				pass
			var i_57 = 0.0
			var _first162 = true
			while true:
				if not _first162:
					i_57 = J.n(i_57) + 1.0
					pass
				_first162 = false
				if not (J.lt(i_57, 24.0)):
					break
				var x_64 = (200.0 + (J.n(J.fcall(r_32, [])) * 1200.0))
				var y_47 = (120.0 + (J.n(J.fcall(r_32, [])) * 520.0))
				var a_19 = J.mc_toFixed(((J.n(J.fcall(r_32, [])) * 80.0) - 40.0), 0.0)
				o_31 = (J.s(o_31) + (((((((((((("<g transform=\"rotate(" + J.s(a_19)) + " ") + J.mc_toFixed(x_64, 0.0)) + " ") + J.mc_toFixed(y_47, 0.0)) + ")\" class=\"sc-fog") + (" d2" if J.t(J.mod(i_57, 2.0)) else "")) + "\"><path d=\"M") + J.mc_toFixed((J.n(x_64) - 14.0), 0.0)) + " ") + J.mc_toFixed((J.n(y_47) - 18.0), 0.0)) + "h26l4 4v32h-30z\" fill=\"#d8ccb0\" opacity=\".16\"/></g>"))
				pass
			var _f163 = func(_u_7 = null, i_58 = null):
				var x_65 = (640.0 + (J.n(i_58) * 29.0))
				return (("<path d=\"M" + J.s(x_65)) + " 640l8 -40l8 40z\"/>")
			o_31 = (J.s(o_31) + ((("<g fill=\"#e3d6b8\" opacity=\".5\">" + J.mc_join(J.call_static("Array", "from", [{"length": 12.0}, _f163]), "")) + "</g>") + J.s(arEyes(r_32, 18.0, c2_22, 200.0, 700.0))))
			return o_31
		return arFrame("The Hunger", r_32, _f160, [40.0, "#e8c060"])
	J.si(ARENAS, "The Hunger", _f159)
	SC_TINT = {"town": "#e8c890", "g0": "#e0b060", "g1": "#80c0a8", "g2": "#ff7a3c", "g3": "#f0d098", "g4": "#c8c870", "g5": "#e8dec6", "g6": "#e8c060", "rift": "#e8564a", "tower": "#ff5a2a"}
	SC_DEFS = "<defs><filter id=\"scB\" x=\"-30%\" y=\"-200%\" width=\"160%\" height=\"500%\"><feGaussianBlur stdDeviation=\"34\"/></filter><filter id=\"scB2\" x=\"-50%\" y=\"-50%\" width=\"200%\" height=\"200%\"><feGaussianBlur stdDeviation=\"6\"/></filter></defs>"
	scThumbsOn = false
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
			if VIEW is Dictionary: VIEW["calm"] = (not not (J.t(J.g(J.builtin("window"), "matchMedia")) and J.t(J.g(J.fcall(J.get_global("matchMedia"), ["(prefers-reduced-motion: reduce)"]), "matches"))))
			else: J.sk(VIEW, "calm", (not not (J.t(J.g(J.builtin("window"), "matchMedia")) and J.t(J.g(J.fcall(J.get_global("matchMedia"), ["(prefers-reduced-motion: reduce)"]), "matches")))))
			if J.le(J.g(J.builtin("window"), "innerWidth"), 540.0):
				if VIEW is Dictionary: VIEW["fold"] = {"equip": true, "bounty": true}
				else: J.sk(VIEW, "fold", {"equip": true, "bounty": true})
				pass
			pass
		pass
	if J.exc != null:
		var e_2 = J.exc_take()
		pass
	J.exc_restore(_xs164)
	FOLD_NAME = {"equip": "Equipment", "quest": "Daily quest", "bounty": "Bounty board", "goal": "What next"}

static func sfxCtx():
	if not J.t((SFX.get("ctx") if SFX is Dictionary else J.g(SFX, "ctx"))):
		var C = (J.g(J.builtin("window"), "AudioContext") if J.t(J.g(J.builtin("window"), "AudioContext")) else J.g(J.builtin("window"), "webkitAudioContext"))
		if not (C is Array or C is Dictionary or (C and C == C)):
			return null
			pass
		if SFX is Dictionary: SFX["ctx"] = J.new_call(C, [])
		else: J.sk(SFX, "ctx", J.new_call(C, []))
		pass
	if J.eq(J.g((SFX.get("ctx") if SFX is Dictionary else J.g(SFX, "ctx")), "state"), "suspended"):
		J.mcall((SFX.get("ctx") if SFX is Dictionary else J.g(SFX, "ctx")), "resume", [])
		pass
	return (SFX.get("ctx") if SFX is Dictionary else J.g(SFX, "ctx"))

static func tone(c = null, f0 = null, f1 = null, dur = null, type = null, vol = null, delay = null):
	var t = J.add((c.get("currentTime") if c is Dictionary else J.g(c, "currentTime")), (delay if (delay is Array or delay is Dictionary or (delay and delay == delay)) else 0.0))
	var o = J.mcall(c, "createOscillator", [])
	var g = J.mcall(c, "createGain", [])
	if o is Dictionary: o["type"] = (type if (type is Array or type is Dictionary or (type and type == type)) else "sine")
	else: J.sk(o, "type", (type if (type is Array or type is Dictionary or (type and type == type)) else "sine"))
	J.mcall((o.get("frequency") if o is Dictionary else J.g(o, "frequency")), "setValueAtTime", [f0, t])
	if (f1 is Array or f1 is Dictionary or (f1 and f1 == f1)):
		J.mcall((o.get("frequency") if o is Dictionary else J.g(o, "frequency")), "exponentialRampToValueAtTime", [f1, J.add(t, dur)])
		pass
	J.mcall((g.get("gain") if g is Dictionary else J.g(g, "gain")), "setValueAtTime", [0.0001, t])
	J.mcall((g.get("gain") if g is Dictionary else J.g(g, "gain")), "exponentialRampToValueAtTime", [(vol if (vol is Array or vol is Dictionary or (vol and vol == vol)) else 0.15), J.add(t, 0.01)])
	J.mcall((g.get("gain") if g is Dictionary else J.g(g, "gain")), "exponentialRampToValueAtTime", [0.0001, J.add(t, dur)])
	J.mcall(J.mcall(o, "connect", [g]), "connect", [(c.get("destination") if c is Dictionary else J.g(c, "destination"))])
	J.mcall(o, "start", [t])
	J.mcall(o, "stop", [J.add(J.add(t, dur), 0.02)])

static func noise(c = null, dur = null, vol = null, freq = null, delay = null):
	var t = J.add((c.get("currentTime") if c is Dictionary else J.g(c, "currentTime")), (delay if (delay is Array or delay is Dictionary or (delay and delay == delay)) else 0.0))
	var n = J.m_floor((J.n((c.get("sampleRate") if c is Dictionary else J.g(c, "sampleRate"))) * J.n(dur)))
	var b = J.mcall(c, "createBuffer", [1.0, n, (c.get("sampleRate") if c is Dictionary else J.g(c, "sampleRate"))])
	var d = J.mcall(b, "getChannelData", [0.0])
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, n)):
			break
		J.si(d, i, (((J.m_random() * 2.0) - 1.0) * (1.0 - J.div(J.n(i), J.n(n)))))
		pass
	var s = J.mcall(c, "createBufferSource", [])
	var f = J.mcall(c, "createBiquadFilter", [])
	var g = J.mcall(c, "createGain", [])
	if s is Dictionary: s["buffer"] = b
	else: J.sk(s, "buffer", b)
	if f is Dictionary: f["type"] = "lowpass"
	else: J.sk(f, "type", "lowpass")
	J.sk((f.get("frequency") if f is Dictionary else J.g(f, "frequency")), "value", (freq if (freq is Array or freq is Dictionary or (freq and freq == freq)) else 1200.0))
	J.sk((g.get("gain") if g is Dictionary else J.g(g, "gain")), "value", (vol if (vol is Array or vol is Dictionary or (vol and vol == vol)) else 0.2))
	J.mcall(J.mcall(J.mcall(s, "connect", [f]), "connect", [g]), "connect", [(c.get("destination") if c is Dictionary else J.g(c, "destination"))])
	J.mcall(s, "start", [t])

static func sfx__f(kind = null):
	if not J.t((SFX.get("on") if SFX is Dictionary else J.g(SFX, "on"))):
		return null
		pass
	var now = J.call_static("performance", "now", [])
	if ((J.n(now) - J.n((J.gi((SFX.get("last") if SFX is Dictionary else J.g(SFX, "last")), kind) if J.t(J.gi((SFX.get("last") if SFX is Dictionary else J.g(SFX, "last")), kind)) else 0.0))) < 70.0):
		return null
		pass
	J.si((SFX.get("last") if SFX is Dictionary else J.g(SFX, "last")), kind, now)
	var c = [null]
	var _xs1 = J.exc_save()
	c[0] = sfxCtx()
	pass
	if J.exc != null:
		var e = J.exc_take()
		return null
		pass
	J.exc_restore(_xs1)
	if not J.t(c[0]):
		return null
		pass
	var _xs2 = J.exc_save()
	var _sw3 = kind
	var _m4 = false
	while true:
		if not _m4 and (_sw3 is String and _sw3 == "strike"):
			_m4 = true
		if _m4:
			noise(c[0], 0.09, 0.25, 1800.0)
			tone(c[0], 140.0, 70.0, 0.1, "triangle", 0.18)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "skill"):
			_m4 = true
		if _m4:
			noise(c[0], 0.25, 0.12, 3000.0)
			tone(c[0], 300.0, 900.0, 0.22, "sine", 0.08)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "hurt"):
			_m4 = true
		if _m4:
			tone(c[0], 130.0, 55.0, 0.18, "square", 0.07)
			noise(c[0], 0.12, 0.15, 600.0)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "heal"):
			_m4 = true
		if _m4:
			tone(c[0], 440.0, 0.0, 0.12, "sine", 0.1)
			tone(c[0], 660.0, 0.0, 0.16, "sine", 0.1, 0.08)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "kill"):
			_m4 = true
		if _m4:
			tone(c[0], 330.0, 110.0, 0.25, "sawtooth", 0.06)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "raise"):
			_m4 = true
		if _m4:
			tone(c[0], 180.0, 420.0, 0.5, "sine", 0.12)
			tone(c[0], 183.0, 425.0, 0.5, "sine", 0.06)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "fail"):
			_m4 = true
		if _m4:
			tone(c[0], 220.0, 90.0, 0.3, "triangle", 0.08)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "coin"):
			_m4 = true
		if _m4:
			tone(c[0], 1250.0, 0.0, 0.08, "triangle", 0.08)
			tone(c[0], 1650.0, 0.0, 0.12, "triangle", 0.08, 0.06)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "level"):
			_m4 = true
		if _m4:
			var _f5 = func(f = null, i = null):
				return tone(c[0], f, 0.0, 0.18, "triangle", 0.1, (J.n(i) * 0.09))
			J.mc_forEach([523.0, 659.0, 784.0, 1047.0], _f5)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "warn"):
			_m4 = true
		if _m4:
			tone(c[0], 310.0, 0.0, 0.12, "square", 0.06)
			tone(c[0], 310.0, 0.0, 0.12, "square", 0.06, 0.18)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "boss"):
			_m4 = true
		if _m4:
			tone(c[0], 70.0, 40.0, 0.5, "sawtooth", 0.12)
			noise(c[0], 0.45, 0.2, 400.0)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "death"):
			_m4 = true
		if _m4:
			tone(c[0], 200.0, 40.0, 0.9, "sawtooth", 0.1)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "guard"):
			_m4 = true
		if _m4:
			noise(c[0], 0.12, 0.22, 700.0)
			tone(c[0], 95.0, 60.0, 0.18, "triangle", 0.16)
			tone(c[0], 880.0, 0.0, 0.3, "triangle", 0.035, 0.02)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "guardblow"):
			_m4 = true
		if _m4:
			noise(c[0], 0.18, 0.3, 900.0)
			tone(c[0], 160.0, 45.0, 0.3, "square", 0.08)
			tone(c[0], 620.0, 560.0, 0.4, "triangle", 0.05, 0.03)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "carve"):
			_m4 = true
		if _m4:
			var _f6 = func(d = null):
				return noise(c[0], 0.05, 0.22, 4200.0, d)
			J.mc_forEach([0.0, 0.11, 0.22], _f6)
			tone(c[0], 210.0, 0.0, 0.4, "triangle", 0.07, 0.3)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "phase"):
			_m4 = true
		if _m4:
			tone(c[0], 55.0, 110.0, 0.7, "sawtooth", 0.1)
			tone(c[0], 82.0, 41.0, 0.8, "sawtooth", 0.07, 0.1)
			noise(c[0], 0.6, 0.18, 300.0)
			break
			pass
		if not _m4 and (_sw3 is String and _sw3 == "crumble"):
			_m4 = true
		if _m4:
			noise(c[0], 0.3, 0.14, 1400.0)
			var _f7 = func(d_1 = null, i_1 = null):
				return tone(c[0], (900.0 - (J.n(i_1) * 150.0)), 0.0, 0.05, "triangle", 0.05, d_1)
			J.mc_forEach([0.0, 0.07, 0.15, 0.24], _f7)
			tone(c[0], 120.0, 50.0, 0.3, "triangle", 0.06)
			break
			pass
		break
	pass
	if J.exc != null:
		var e_1 = J.exc_take()
		pass
	J.exc_restore(_xs2)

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
		pass
	var _f1 = func():
		return ("town:" + J.s((J.g(L_GameDread.dreadBand(), "id") if (J.eq(J.typeof_(J.fv(L_GameDread.dreadOn)), "function") and J.t(L_GameDread.dreadOn())) else "uneasy")))
	var town = _f1
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"):
		return (("tower:" + J.s(J.m_min_v([12.0, J.m_floor(J.div(J.bor((J.g((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower")), "best") if J.t((L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))) else (L_GameData.S.get("tower") if L_GameData.S is Dictionary else J.g(L_GameData.S, "tower"))), 0.0), 10.0))]))) if J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "tower") else J.fcall(town, []))
		pass
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege"):
		return "town:terror"
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	if not (r is Array or r is Dictionary or (r and r == r)):
		return J.fcall(town, [])
		pass
	if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
		return ("tower:" + J.s(J.m_min_v([12.0, J.m_floor(J.div(J.n((r.get("tw") if r is Dictionary else J.g(r, "tw"))), 10.0))])))
		pass
	if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))):
		return "rift"
		pass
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

static func musicVol():
	return (MUSIC.get("vol") if MUSIC is Dictionary else J.g(MUSIC, "vol"))

static func stopMusic():
	var n = (MUSIC.get("nodes") if MUSIC is Dictionary else J.g(MUSIC, "nodes"))
	var c = (SFX.get("ctx") if SFX is Dictionary else J.g(SFX, "ctx"))
	if MUSIC is Dictionary: MUSIC["nodes"] = null
	else: J.sk(MUSIC, "nodes", null)
	if MUSIC is Dictionary: MUSIC["scene"] = null
	else: J.sk(MUSIC, "scene", null)
	if not (n is Array or n is Dictionary or (n and n == n)):
		return null
		pass
	J.fcall(J.get_global("clearInterval"), [(n.get("timer") if n is Dictionary else J.g(n, "timer"))])
	if not (c is Array or c is Dictionary or (c and c == c)):
		return null
		pass
	var _xs1 = J.exc_save()
	J.mcall(J.g((n.get("g") if n is Dictionary else J.g(n, "g")), "gain"), "cancelScheduledValues", [(c.get("currentTime") if c is Dictionary else J.g(c, "currentTime"))])
	pass
	if J.exc == null:
		J.mcall(J.g((n.get("g") if n is Dictionary else J.g(n, "g")), "gain"), "setValueAtTime", [J.g(J.g((n.get("g") if n is Dictionary else J.g(n, "g")), "gain"), "value"), (c.get("currentTime") if c is Dictionary else J.g(c, "currentTime"))])
		pass
		if J.exc == null:
			J.mcall(J.g((n.get("g") if n is Dictionary else J.g(n, "g")), "gain"), "linearRampToValueAtTime", [0.0001, J.add((c.get("currentTime") if c is Dictionary else J.g(c, "currentTime")), 1.5)])
			pass
	if J.exc != null:
		var e = J.exc_take()
		pass
	J.exc_restore(_xs1)
	var _f2 = func():
		var _f3 = func(o = null):
			var _xs4 = J.exc_save()
			J.mcall(o, "stop", [])
			pass
			if J.exc != null:
				var e_1 = J.exc_take()
				pass
			J.exc_restore(_xs4)
		return J.mc_forEach((n.get("src") if n is Dictionary else J.g(n, "src")), _f3)
	J.fcall(J.get_global("setTimeout"), [_f2, 1700.0])

static func musicGraph(c = null, P_ = null):
	var M = (J.gi(MODES, (P_.get("mode") if P_ is Dictionary else J.g(P_, "mode"))) if J.t(J.gi(MODES, (P_.get("mode") if P_ is Dictionary else J.g(P_, "mode")))) else (MODES.get("aeo") if MODES is Dictionary else J.g(MODES, "aeo")))
	var t = (c.get("currentTime") if c is Dictionary else J.g(c, "currentTime"))
	var g = J.mcall(c, "createGain", [])
	var lp = J.mcall(c, "createBiquadFilter", [])
	var lfo = J.mcall(c, "createOscillator", [])
	var lg = J.mcall(c, "createGain", [])
	var src = []
	J.mcall((g.get("gain") if g is Dictionary else J.g(g, "gain")), "setValueAtTime", [0.0001, t])
	J.mcall((g.get("gain") if g is Dictionary else J.g(g, "gain")), "linearRampToValueAtTime", [(J.n((P_.get("vol") if P_ is Dictionary else J.g(P_, "vol"))) * J.n(musicVol())), J.add(t, 1.5)])
	J.mcall(g, "connect", [(c.get("destination") if c is Dictionary else J.g(c, "destination"))])
	if lp is Dictionary: lp["type"] = "lowpass"
	else: J.sk(lp, "type", "lowpass")
	J.sk((lp.get("frequency") if lp is Dictionary else J.g(lp, "frequency")), "value", (P_.get("cut") if P_ is Dictionary else J.g(P_, "cut")))
	J.sk((lp.get("Q") if lp is Dictionary else J.g(lp, "Q")), "value", 2.5)
	J.sk((lfo.get("frequency") if lfo is Dictionary else J.g(lfo, "frequency")), "value", 0.06)
	J.sk((lg.get("gain") if lg is Dictionary else J.g(lg, "gain")), "value", (J.n((P_.get("cut") if P_ is Dictionary else J.g(P_, "cut"))) * 0.4))
	J.mcall(J.mcall(lfo, "connect", [lg]), "connect", [(lp.get("frequency") if lp is Dictionary else J.g(lp, "frequency"))])
	J.mcall(lfo, "start", [t])
	J.mc_push(src, lfo)
	J.mcall(lp, "connect", [g])
	var _f1 = func(n = null):
		return (J.n((P_.get("root") if P_ is Dictionary else J.g(P_, "root"))) * J.m_pow(2.0, J.div(J.n(n), 12.0)))
	var st = _f1
	var _f2 = func(d = null):
		var L_ = (float(M.size()) if M is Array else J.length_(M))
		var o = J.m_floor(J.div(J.n(d), J.n(L_)))
		return J.add(J.gi(M, J.mod(J.add(J.mod(d, L_), L_), L_)), (12.0 * J.n(o)))
	var deg = _f2
	var PD = (J.gi(PADS, (P_.get("pad") if P_ is Dictionary else J.g(P_, "pad"))) if J.t((P_.get("pad") if P_ is Dictionary else J.g(P_, "pad"))) else (P_.get("pad") if P_ is Dictionary else J.g(P_, "pad")))
	if (PD is Array or PD is Dictionary or (PD and PD == PD)):
		var padG = J.mcall(c, "createGain", [])
		J.sk((padG.get("gain") if padG is Dictionary else J.g(padG, "gain")), "value", 0.5)
		J.mcall(padG, "connect", [lp])
		var _f3 = func(n_1 = null, i = null):
			var nn = ((M[2] if M is Array and M.size() > 2 else J.gi(M, 2.0)) if (n_1 is float and n_1 == 3.0) else n_1)
			for det in J.iter([(-6.0), 5.0]):
				var o_1 = J.mcall(c, "createOscillator", [])
				if o_1 is Dictionary: o_1["type"] = J.gi((PD.get("w") if PD is Dictionary else J.g(PD, "w")), J.mod(i, J.length_((PD.get("w") if PD is Dictionary else J.g(PD, "w")))))
				else: J.sk(o_1, "type", J.gi((PD.get("w") if PD is Dictionary else J.g(PD, "w")), J.mod(i, J.length_((PD.get("w") if PD is Dictionary else J.g(PD, "w"))))))
				J.sk((o_1.get("frequency") if o_1 is Dictionary else J.g(o_1, "frequency")), "value", J.fcall(st, [nn]))
				J.sk((o_1.get("detune") if o_1 is Dictionary else J.g(o_1, "detune")), "value", det)
				J.mcall(o_1, "connect", [padG])
				J.mcall(o_1, "start", [t])
				J.mc_push(src, o_1)
				pass
		J.mc_forEach((PD.get("n") if PD is Dictionary else J.g(PD, "n")), _f3)
		pass
	var sub = J.mcall(c, "createOscillator", [])
	var sg_ = J.mcall(c, "createGain", [])
	J.sk((sub.get("frequency") if sub is Dictionary else J.g(sub, "frequency")), "value", J.div(J.n((P_.get("root") if P_ is Dictionary else J.g(P_, "root"))), 2.0))
	J.sk((sg_.get("gain") if sg_ is Dictionary else J.g(sg_, "gain")), "value", (0.5 if (PD is Array or PD is Dictionary or (PD and PD == PD)) else 0.25))
	J.mcall(J.mcall(sub, "connect", [sg_]), "connect", [g])
	J.mcall(sub, "start", [t])
	J.mc_push(src, sub)
	if J.t((P_.get("noise") if P_ is Dictionary else J.g(P_, "noise"))):
		var n_2 = J.m_floor((J.n((c.get("sampleRate") if c is Dictionary else J.g(c, "sampleRate"))) * 2.0))
		var b = J.mcall(c, "createBuffer", [1.0, n_2, (c.get("sampleRate") if c is Dictionary else J.g(c, "sampleRate"))])
		var d_1 = J.mcall(b, "getChannelData", [0.0])
		var r = scRand(strHash((P_.get("noise") if P_ is Dictionary else J.g(P_, "noise"))))
		var i_1 = 0.0
		var _first4 = true
		while true:
			if not _first4:
				i_1 = J.n(i_1) + 1.0
				pass
			_first4 = false
			if not (J.lt(i_1, n_2)):
				break
			J.si(d_1, i_1, ((J.n(J.fcall(r, [])) * 2.0) - 1.0))
			pass
		var ns = J.mcall(c, "createBufferSource", [])
		var f = J.mcall(c, "createBiquadFilter", [])
		var ng = J.mcall(c, "createGain", [])
		var _t5 = J.gi({"water": ["lowpass", 380.0, 0.05], "crackle": ["bandpass", 2600.0, 0.02], "hiss": ["highpass", 3200.0, 0.012], "scratch": ["bandpass", 1300.0, 0.018]}, (P_.get("noise") if P_ is Dictionary else J.g(P_, "noise")))
		var NZ = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else ["bandpass", 180.0, 0.03])
		if ns is Dictionary: ns["buffer"] = b
		else: J.sk(ns, "buffer", b)
		if ns is Dictionary: ns["loop"] = true
		else: J.sk(ns, "loop", true)
		if f is Dictionary: f["type"] = (NZ[0] if NZ is Array and NZ.size() > 0 else J.gi(NZ, 0.0))
		else: J.sk(f, "type", (NZ[0] if NZ is Array and NZ.size() > 0 else J.gi(NZ, 0.0)))
		J.sk((f.get("frequency") if f is Dictionary else J.g(f, "frequency")), "value", (NZ[1] if NZ is Array and NZ.size() > 1 else J.gi(NZ, 1.0)))
		J.sk((ng.get("gain") if ng is Dictionary else J.g(ng, "gain")), "value", (J.n((NZ[2] if NZ is Array and NZ.size() > 2 else J.gi(NZ, 2.0))) * 8.0))
		if J.eq((P_.get("noise") if P_ is Dictionary else J.g(P_, "noise")), "water"):
			var wl = J.mcall(c, "createOscillator", [])
			var wg = J.mcall(c, "createGain", [])
			J.sk((wl.get("frequency") if wl is Dictionary else J.g(wl, "frequency")), "value", 0.13)
			J.sk((wg.get("gain") if wg is Dictionary else J.g(wg, "gain")), "value", (J.n((NZ[2] if NZ is Array and NZ.size() > 2 else J.gi(NZ, 2.0))) * 5.0))
			J.mcall(J.mcall(wl, "connect", [wg]), "connect", [(ng.get("gain") if ng is Dictionary else J.g(ng, "gain"))])
			J.mcall(wl, "start", [t])
			J.mc_push(src, wl)
			pass
		J.mcall(J.mcall(J.mcall(ns, "connect", [f]), "connect", [ng]), "connect", [g])
		J.mcall(ns, "start", [t])
		J.mc_push(src, ns)
		pass
	var dl = J.mcall(c, "createDelay", [1.5])
	var fb = J.mcall(c, "createGain", [])
	var dlp = J.mcall(c, "createBiquadFilter", [])
	var mel = J.mcall(c, "createGain", [])
	J.sk((dl.get("delayTime") if dl is Dictionary else J.g(dl, "delayTime")), "value", (J.div(60.0, J.n((P_.get("bpm") if P_ is Dictionary else J.g(P_, "bpm")))) * 0.75))
	J.sk((fb.get("gain") if fb is Dictionary else J.g(fb, "gain")), "value", ((P_.get("echo") if P_ is Dictionary else J.g(P_, "echo")) if J.t((P_.get("echo") if P_ is Dictionary else J.g(P_, "echo"))) else 0.36))
	if dlp is Dictionary: dlp["type"] = "lowpass"
	else: J.sk(dlp, "type", "lowpass")
	J.sk((dlp.get("frequency") if dlp is Dictionary else J.g(dlp, "frequency")), "value", 1800.0)
	J.sk((mel.get("gain") if mel is Dictionary else J.g(mel, "gain")), "value", 1.0)
	J.mcall(mel, "connect", [g])
	J.mcall(mel, "connect", [dl])
	J.mcall(J.mcall(J.mcall(dl, "connect", [dlp]), "connect", [fb]), "connect", [dl])
	J.mcall(dlp, "connect", [g])
	return {"g": g, "src": src, "mel": mel, "P": P_, "st": st, "deg": deg, "rng": scRand(strHash((((MUSIC.get("scene") if MUSIC is Dictionary else J.g(MUSIC, "scene")) if J.t((MUSIC.get("scene") if MUSIC is Dictionary else J.g(MUSIC, "scene"))) else (P_.get("name") if P_ is Dictionary else J.g(P_, "name"))) if J.t(((MUSIC.get("scene") if MUSIC is Dictionary else J.g(MUSIC, "scene")) if J.t((MUSIC.get("scene") if MUSIC is Dictionary else J.g(MUSIC, "scene"))) else (P_.get("name") if P_ is Dictionary else J.g(P_, "name")))) else "m"))), "next": J.add(t, 1.2), "step": 0.0, "at": 0.0, "wander": 0.0, "crk": 0.0}

static func musicNote(c = null, n = null, at = null, d = null):
	var P_ = (n.get("P") if n is Dictionary else J.g(n, "P"))
	var V = J.gi(VOICES, (P_.get("lead") if P_ is Dictionary else J.g(P_, "lead")))
	if not (V is Array or V is Dictionary or (V and V == V)):
		return null
		pass
	var f = J.mcall(n, "st", [J.add(d, (12.0 * J.n(J.add(2.0, (V.get("oct") if V is Dictionary else J.g(V, "oct"))))))])
	var e = J.mcall(c, "createGain", [])
	var out = (J.mcall(c, "createBiquadFilter", []) if J.t((V.get("cut") if V is Dictionary else J.g(V, "cut"))) else null)
	var peak = (0.06 if (J.eq((V.get("wave") if V is Dictionary else J.g(V, "wave")), "sawtooth") or J.eq((V.get("wave") if V is Dictionary else J.g(V, "wave")), "square")) else 0.13)
	if (out is Array or out is Dictionary or (out and out == out)):
		if out is Dictionary: out["type"] = "lowpass"
		else: J.sk(out, "type", "lowpass")
		J.sk((out.get("frequency") if out is Dictionary else J.g(out, "frequency")), "value", (V.get("cut") if V is Dictionary else J.g(V, "cut")))
		J.mcall(out, "connect", [(n.get("mel") if n is Dictionary else J.g(n, "mel"))])
		pass
	J.mcall((e.get("gain") if e is Dictionary else J.g(e, "gain")), "setValueAtTime", [0.0001, at])
	J.mcall((e.get("gain") if e is Dictionary else J.g(e, "gain")), "exponentialRampToValueAtTime", [peak, J.add(at, (V.get("att") if V is Dictionary else J.g(V, "att")))])
	J.mcall((e.get("gain") if e is Dictionary else J.g(e, "gain")), "exponentialRampToValueAtTime", [0.0001, J.add(J.add(at, (V.get("att") if V is Dictionary else J.g(V, "att"))), (V.get("dec") if V is Dictionary else J.g(V, "dec")))])
	J.mcall(e, "connect", [(out if (out is Array or out is Dictionary or (out and out == out)) else (n.get("mel") if n is Dictionary else J.g(n, "mel")))])
	var _f1 = func(fr = null, det = null, amp = null):
		var o = J.mcall(c, "createOscillator", [])
		if o is Dictionary: o["type"] = (V.get("wave") if V is Dictionary else J.g(V, "wave"))
		else: J.sk(o, "type", (V.get("wave") if V is Dictionary else J.g(V, "wave")))
		J.sk((o.get("frequency") if o is Dictionary else J.g(o, "frequency")), "value", fr)
		if (det is Array or det is Dictionary or (det and det == det)):
			J.sk((o.get("detune") if o is Dictionary else J.g(o, "detune")), "value", det)
			pass
		var node = o
		if (amp != null):
			var a = J.mcall(c, "createGain", [])
			J.sk((a.get("gain") if a is Dictionary else J.g(a, "gain")), "value", amp)
			J.mcall(o, "connect", [a])
			node = a
			pass
		J.mcall(node, "connect", [e])
		J.mcall(o, "start", [at])
		J.mcall(o, "stop", [J.add(J.add(J.add(at, (V.get("att") if V is Dictionary else J.g(V, "att"))), (V.get("dec") if V is Dictionary else J.g(V, "dec"))), 0.05)])
		return o
	var osc = _f1
	var o_1 = J.fcall(osc, [f, 0.0])
	if J.t((V.get("det") if V is Dictionary else J.g(V, "det"))):
		J.fcall(osc, [f, (V.get("det") if V is Dictionary else J.g(V, "det"))])
		J.fcall(osc, [f, (-J.n((V.get("det") if V is Dictionary else J.g(V, "det"))))])
		pass
	if J.t((V.get("ring") if V is Dictionary else J.g(V, "ring"))):
		J.fcall(osc, [(J.n(f) * J.n((V.get("ring") if V is Dictionary else J.g(V, "ring")))), 0.0, 0.25])
		pass
	if J.t((V.get("vib") if V is Dictionary else J.g(V, "vib"))):
		var l = J.mcall(c, "createOscillator", [])
		var lg = J.mcall(c, "createGain", [])
		J.sk((l.get("frequency") if l is Dictionary else J.g(l, "frequency")), "value", (V.get("vib") if V is Dictionary else J.g(V, "vib")))
		J.sk((lg.get("gain") if lg is Dictionary else J.g(lg, "gain")), "value", (J.n(f) * 0.012))
		J.mcall(J.mcall(l, "connect", [lg]), "connect", [(o_1.get("frequency") if o_1 is Dictionary else J.g(o_1, "frequency"))])
		J.mcall(l, "start", [at])
		J.mcall(l, "stop", [J.add(J.add(J.add(at, (V.get("att") if V is Dictionary else J.g(V, "att"))), (V.get("dec") if V is Dictionary else J.g(V, "dec"))), 0.05)])
		pass

static func musicPulse(c = null, n = null, at = null, acc = null):
	var P_ = (n.get("P") if n is Dictionary else J.g(n, "P"))
	var o = J.mcall(c, "createOscillator", [])
	var e = J.mcall(c, "createGain", [])
	if o is Dictionary: o["type"] = "sine"
	else: J.sk(o, "type", "sine")
	J.mcall((o.get("frequency") if o is Dictionary else J.g(o, "frequency")), "setValueAtTime", [(78.0 if (acc is Array or acc is Dictionary or (acc and acc == acc)) else 66.0), at])
	J.mcall((o.get("frequency") if o is Dictionary else J.g(o, "frequency")), "exponentialRampToValueAtTime", [36.0, J.add(at, 0.25)])
	J.mcall((e.get("gain") if e is Dictionary else J.g(e, "gain")), "setValueAtTime", [0.0001, at])
	J.mcall((e.get("gain") if e is Dictionary else J.g(e, "gain")), "exponentialRampToValueAtTime", [((0.6 if (acc is Array or acc is Dictionary or (acc and acc == acc)) else 0.42) * J.n((P_.get("drum") if P_ is Dictionary else J.g(P_, "drum")))), J.add(at, 0.01)])
	J.mcall((e.get("gain") if e is Dictionary else J.g(e, "gain")), "exponentialRampToValueAtTime", [0.0001, J.add(at, 0.3)])
	J.mcall(J.mcall(o, "connect", [e]), "connect", [(n.get("g") if n is Dictionary else J.g(n, "g"))])
	J.mcall(o, "start", [at])
	J.mcall(o, "stop", [J.add(at, 0.32)])

static func musicTick(c = null, n = null, now = null, ahead = null):
	var P_ = (n.get("P") if n is Dictionary else J.g(n, "P"))
	var beat = J.div(60.0, J.n((P_.get("bpm") if P_ is Dictionary else J.g(P_, "bpm"))))
	var r = (n.get("rng") if n is Dictionary else J.g(n, "rng"))
	var mo = ((P_.get("motif") if P_ is Dictionary else J.g(P_, "motif")) if J.t((P_.get("motif") if P_ is Dictionary else J.g(P_, "motif"))) else [0.0])
	var L_ = (float(mo.size()) if mo is Array else J.length_(mo))
	var phrase = J.m_max_v([16.0, (J.n(L_) * 4.0)])
	if J.lt((n.get("next") if n is Dictionary else J.g(n, "next")), now):
		if n is Dictionary: n["next"] = J.add(now, 0.05)
		else: J.sk(n, "next", J.add(now, 0.05))
		pass
	while J.lt((n.get("next") if n is Dictionary else J.g(n, "next")), J.add(now, ahead)):
		var s = J.mod((n.get("step") if n is Dictionary else J.g(n, "step")), phrase)
		var half = J.eq(J.mod(s, 2.0), 0.0)
		if ((s is float and s == 0.0) and J.t((P_.get("atonal") if P_ is Dictionary else J.g(P_, "atonal")))):
			if n is Dictionary: n["shift"] = (J.m_floor((J.n(J.fcall(r, [])) * 12.0)) - 6.0)
			else: J.sk(n, "shift", (J.m_floor((J.n(J.fcall(r, [])) * 12.0)) - 6.0))
			pass
		if ((half is Array or half is Dictionary or (half and half == half)) and J.t((P_.get("lead") if P_ is Dictionary else J.g(P_, "lead")))):
			var i = J.div(J.n(s), 2.0)
			var d = null
			if J.lt(i, L_):
				d = J.gi(mo, i)
				pass
			else:
				if J.lt(i, (2.0 * J.n(L_))):
					d = (J.add(J.gi(mo, (J.n(i) - J.n(L_))), (0.0 if J.eq((J.n(i) - J.n(L_)), (J.n(L_) - 1.0)) else J.gi([0.0, 0.0, 1.0, (-1.0), 2.0], J.m_floor((J.n(J.fcall(r, [])) * 5.0))))) if J.lt(J.fcall(r, []), 0.7) else null)
					pass
				else:
					if (J.lt(J.fcall(r, []), (P_.get("dens") if P_ is Dictionary else J.g(P_, "dens"))) and not (J.t((P_.get("rest") if P_ is Dictionary else J.g(P_, "rest"))) and J.lt(J.fcall(r, []), (P_.get("rest") if P_ is Dictionary else J.g(P_, "rest"))))):
						if n is Dictionary: n["wander"] = J.m_max_v([(-3.0), J.m_min_v([9.0, J.add((n.get("wander") if n is Dictionary else J.g(n, "wander")), J.gi([(-2.0), (-1.0), 1.0, 1.0, 2.0], J.m_floor((J.n(J.fcall(r, [])) * 5.0))))])])
						else: J.sk(n, "wander", J.m_max_v([(-3.0), J.m_min_v([9.0, J.add((n.get("wander") if n is Dictionary else J.g(n, "wander")), J.gi([(-2.0), (-1.0), 1.0, 1.0, 2.0], J.m_floor((J.n(J.fcall(r, [])) * 5.0))))])]))
						d = (n.get("wander") if n is Dictionary else J.g(n, "wander"))
						pass
			if (d != null):
				musicNote(c, n, (n.get("next") if n is Dictionary else J.g(n, "next")), (J.add(d, ((n.get("shift") if n is Dictionary else J.g(n, "shift")) if J.t((n.get("shift") if n is Dictionary else J.g(n, "shift"))) else 0.0)) if J.t((P_.get("atonal") if P_ is Dictionary else J.g(P_, "atonal"))) else J.mcall(n, "deg", [d])))
				pass
			pass
		if ((J.t((P_.get("drum") if P_ is Dictionary else J.g(P_, "drum"))) and J.t((half if J.t((P_.get("march") if P_ is Dictionary else J.g(P_, "march"))) else J.eq(J.mod(s, 4.0), 0.0)))) and J.lt(J.fcall(r, []), (0.5 + J.div(J.n((P_.get("drum") if P_ is Dictionary else J.g(P_, "drum"))), 2.0)))):
			musicPulse(c, n, (n.get("next") if n is Dictionary else J.g(n, "next")), J.eq(J.mod(s, 8.0), 0.0))
			pass
		var _o1 = n
		var _t2 = J.add((_o1.get("next") if _o1 is Dictionary else J.g(_o1, "next")), J.div(J.n(beat), 2.0))
		if _o1 is Dictionary: _o1["next"] = _t2
		else: J.sk(_o1, "next", _t2)
		var _o3 = n
		var _t4 = J.n((_o3.get("step") if _o3 is Dictionary else J.g(_o3, "step")))
		if _o3 is Dictionary: _o3["step"] = _t4 + 1.0
		else: J.sk(_o3, "step", _t4 + 1.0)
		pass

static func music():
	if not J.t((MUSIC.get("on") if MUSIC is Dictionary else J.g(MUSIC, "on"))):
		stopMusic()
		return null
		pass
	if not J.t((MUSIC.get("armed") if MUSIC is Dictionary else J.g(MUSIC, "armed"))):
		return null
		pass
	var sc = musicScene()
	if (J.eq(sc, (MUSIC.get("scene") if MUSIC is Dictionary else J.g(MUSIC, "scene"))) and J.t((MUSIC.get("nodes") if MUSIC is Dictionary else J.g(MUSIC, "nodes")))):
		return null
		pass
	var c = [null]
	var _xs1 = J.exc_save()
	c[0] = sfxCtx()
	pass
	if J.exc != null:
		var e = J.exc_take()
		return null
		pass
	J.exc_restore(_xs1)
	if not J.t(c[0]):
		return null
		pass
	stopMusic()
	if MUSIC is Dictionary: MUSIC["scene"] = sc
	else: J.sk(MUSIC, "scene", sc)
	var n = musicGraph(c[0], themeOf(sc))
	var _f2 = func():
		if (not J.eq((MUSIC.get("nodes") if MUSIC is Dictionary else J.g(MUSIC, "nodes")), n)):
			return null
			pass
		var _xs3 = J.exc_save()
		musicTick(c[0], n, J.g(c[0], "currentTime"), (1.5 if J.t(J.g(J.builtin("document"), "hidden")) else 0.35))
		pass
		if J.exc != null:
			var e_1 = J.exc_take()
			pass
		J.exc_restore(_xs3)
	if n is Dictionary: n["timer"] = J.fcall(J.get_global("setInterval"), [_f2, 120.0])
	else: J.sk(n, "timer", J.fcall(J.get_global("setInterval"), [_f2, 120.0]))
	if MUSIC is Dictionary: MUSIC["nodes"] = n
	else: J.sk(MUSIC, "nodes", n)

static func musicSetVol(v = null):
	if MUSIC is Dictionary: MUSIC["vol"] = J.m_max_v([0.0, J.m_min_v([1.0, J.div(J.m_round((J.n(v) * 10.0)), 10.0)])])
	else: J.sk(MUSIC, "vol", J.m_max_v([0.0, J.m_min_v([1.0, J.div(J.m_round((J.n(v) * 10.0)), 10.0)])]))
	var _xs1 = J.exc_save()
	J.call_static("localStorage", "setItem", ["lotd-music-vol", J.s((MUSIC.get("vol") if MUSIC is Dictionary else J.g(MUSIC, "vol")))])
	pass
	if J.exc != null:
		var e = J.exc_take()
		pass
	J.exc_restore(_xs1)
	if (J.gt((MUSIC.get("vol") if MUSIC is Dictionary else J.g(MUSIC, "vol")), 0.0) and not J.t((MUSIC.get("on") if MUSIC is Dictionary else J.g(MUSIC, "on")))):
		if MUSIC is Dictionary: MUSIC["on"] = true
		else: J.sk(MUSIC, "on", true)
		if MUSIC is Dictionary: MUSIC["armed"] = true
		else: J.sk(MUSIC, "armed", true)
		var _xs2 = J.exc_save()
		J.call_static("localStorage", "setItem", ["lotd-music", "on"])
		pass
		if J.exc != null:
			var e_1 = J.exc_take()
			pass
		J.exc_restore(_xs2)
		pass
	var n = (MUSIC.get("nodes") if MUSIC is Dictionary else J.g(MUSIC, "nodes"))
	var c = (SFX.get("ctx") if SFX is Dictionary else J.g(SFX, "ctx"))
	if ((n is Array or n is Dictionary or (n and n == n)) and (c is Array or c is Dictionary or (c and c == c))):
		var _xs3 = J.exc_save()
		J.mcall(J.g((n.get("g") if n is Dictionary else J.g(n, "g")), "gain"), "setTargetAtTime", [J.m_max_v([0.0001, (J.n(J.g((n.get("P") if n is Dictionary else J.g(n, "P")), "vol")) * J.n((MUSIC.get("vol") if MUSIC is Dictionary else J.g(MUSIC, "vol"))))]), (c.get("currentTime") if c is Dictionary else J.g(c, "currentTime")), 0.1])
		pass
		if J.exc != null:
			var e_2 = J.exc_take()
			pass
		J.exc_restore(_xs3)
		pass

static func bossBg():
	var el = J.call_static("document", "getElementById", ["bossbg"])
	if not (el is Array or el is Dictionary or (el and el == el)):
		return null
		pass
	var b = liveBoss()
	var BL = (J.gi(BOSS_LOOK, (b.get("base") if b is Dictionary else J.g(b, "base"))) if (b is Array or b is Dictionary or (b and b == b)) else b)
	var G_ = (J.gi(BOSS_LOOK, (L_GameSiege2.siegeBossName() if J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege")) else J.gi(J.g(J.gi(L_GameData.DUNGEONS, J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "di")), "boss"), 0.0))) if (((not (BL is Array or BL is Dictionary or (BL and BL == BL)) and (not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"))) and J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")))) and not J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "tw"))) else null)
	var L_ = (BL if (BL is Array or BL is Dictionary or (BL and BL == BL)) else G_)
	J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "toggle", ["bossfight", (not not (BL is Array or BL is Dictionary or (BL and BL == BL)))])
	J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "toggle", ["gatefight", (not not (G_ is Array or G_ is Dictionary or (G_ and G_ == G_)))])
	if not (L_ is Array or L_ is Dictionary or (L_ and L_ == L_)):
		return null
		pass
	if el is Dictionary: el["className"] = ("bb-" + J.s((L_[2] if L_ is Array and L_.size() > 2 else J.gi(L_, 2.0))))
	else: J.sk(el, "className", ("bb-" + J.s((L_[2] if L_ is Array and L_.size() > 2 else J.gi(L_, 2.0)))))
	J.mcall((el.get("style") if el is Dictionary else J.g(el, "style")), "setProperty", ["--bb1", (L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0))])
	J.mcall((el.get("style") if el is Dictionary else J.g(el, "style")), "setProperty", ["--bb2", (L_[1] if L_ is Array and L_.size() > 1 else J.gi(L_, 1.0))])

static func scRand(seed_ = null):
	var a = [null]
	a[0] = J.bor(seed_, 0.0)
	var _f1 = func():
		a[0] = J.bor(((J.n(a[0]) * 1664525.0) + 1013904223.0), 0.0)
		return J.div(J.band(J.ushr(a[0], 8.0), 65535.0), 65536.0)
	return _f1

static func scFog(y = null, o = null, c = null, rx = null, d = null):
	return (((((((((("<ellipse class=\"sc-fog" + (" d2" if (d is Array or d is Dictionary or (d and d == d)) else "")) + "\" cx=\"800\" cy=\"") + J.s(y)) + "\" rx=\"") + J.s((rx if (rx is Array or rx is Dictionary or (rx and rx == rx)) else 1150.0))) + "\" ry=\"70\" fill=\"") + J.s((c if (c is Array or c is Dictionary or (c and c == c)) else "#c8bca0"))) + "\" opacity=\"") + J.mc_toFixed((J.n(o) * 0.7), 3.0)) + "\" filter=\"url(#scB)\"/>")

static func scLift(h = null, k = null):
	var _f1 = func(m = null, x = null):
		var n = J.parse_int(x, 16.0)
		var _f2 = func(c = null):
			return J.mc_padStart(J.mc_toString(J.m_min_v([255.0, J.m_round(((J.n(c) * J.n((k if (k is Array or k is Dictionary or (k and k == k)) else 1.45))) + 4.0))]), 16.0), 2.0, "0")
		var f = _f2
		return ((("#" + J.s(J.fcall(f, [J.shr(n, 16.0)]))) + J.s(J.fcall(f, [J.band(J.shr(n, 8.0), 255.0)]))) + J.s(J.fcall(f, [J.band(n, 255.0)])))
	return J.mc_replace(h, J.re("#([0-9a-f]{6})(?![0-9a-f])", "gi"), _f1)

static func scSky(id = null, top = null, mid = null, bot = null):
	return (((((((("<linearGradient id=\"" + J.s(id)) + "\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"") + J.s(top)) + "\"/><stop offset=\".62\" stop-color=\"") + J.s(mid)) + "\"/><stop offset=\"1\" stop-color=\"") + J.s(bot)) + "\"/></linearGradient>")

static func scGlow(x = null, y = null, r = null, c = null, o = null):
	return (((((((((("<circle cx=\"" + J.s(x)) + "\" cy=\"") + J.s(y)) + "\" r=\"") + J.s(r)) + "\" fill=\"") + J.s(c)) + "\" opacity=\"") + J.s((0.35 if (o == null) else o))) + "\" filter=\"url(#scB)\"/>")

static func scFlame(x = null, y = null, s = null):
	return (((((("<g class=\"sc-flk\" transform=\"translate(" + J.s(x)) + " ") + J.s(y)) + ") scale(") + J.s((s if (s is Array or s is Dictionary or (s and s == s)) else 1.0))) + ")\"><ellipse cx=\"0\" cy=\"-4\" rx=\"10\" ry=\"14\" fill=\"#ff9a40\" opacity=\".18\" filter=\"url(#scB2)\"/><path d=\"M0-12C-3-6 2-5 0 0C-4-1-5-5-2-9Z\" fill=\"#ffb347\"/><path d=\"M0-7C-1.5-4 1.5-3 0 0C-2 0-2.5-3 0-7Z\" fill=\"#ffe2a0\"/></g>")

static func scArch(cx = null, base = null, w = null, h = null, fill = null):
	return (((((((((((((((((("<path d=\"M" + J.s((J.n(cx) - J.div(J.n(w), 2.0)))) + " ") + J.s(base)) + "V") + J.s(((J.n(base) - J.n(h)) + J.div(J.n(w), 2.0)))) + "A") + J.s(J.div(J.n(w), 2.0))) + " ") + J.s(J.div(J.n(w), 2.0))) + " 0 0 1 ") + J.s(J.add(cx, J.div(J.n(w), 2.0)))) + " ") + J.s(((J.n(base) - J.n(h)) + J.div(J.n(w), 2.0)))) + "V") + J.s(base)) + "Z\" fill=\"") + J.s(fill)) + "\"/>")

static func scGothic(cx = null, base = null, w = null, h = null, fill = null):
	return (((((((((((((((((((((((((("<path d=\"M" + J.s((J.n(cx) - J.div(J.n(w), 2.0)))) + " ") + J.s(base)) + "V") + J.s((J.n(base) - (J.n(h) * 0.62)))) + "Q") + J.s((J.n(cx) - J.div(J.n(w), 2.0)))) + " ") + J.s((J.n(base) - J.n(h)))) + " ") + J.s(cx)) + " ") + J.s((J.n(base) - J.n(h)))) + "Q") + J.s(J.add(cx, J.div(J.n(w), 2.0)))) + " ") + J.s((J.n(base) - J.n(h)))) + " ") + J.s(J.add(cx, J.div(J.n(w), 2.0)))) + " ") + J.s((J.n(base) - (J.n(h) * 0.62)))) + "V") + J.s(base)) + "Z\" fill=\"") + J.s(fill)) + "\"/>")

static func scTree(r = null, x = null, y = null, h = null, fill = null, fruit = null):
	var o = (((((((((((((((((((((((((((((((((("<path d=\"M" + J.s((J.n(x) - (J.n(h) * 0.05)))) + " ") + J.s(y)) + "C") + J.s((J.n(x) - (J.n(h) * 0.03)))) + " ") + J.s((J.n(y) - (J.n(h) * 0.4)))) + " ") + J.s(J.add(x, (J.n(h) * 0.06)))) + " ") + J.s((J.n(y) - (J.n(h) * 0.55)))) + " ") + J.s(J.add(x, (J.n(h) * 0.01)))) + " ") + J.s((J.n(y) - (J.n(h) * 0.75)))) + "L") + J.s(J.add(x, (J.n(h) * 0.035)))) + " ") + J.s((J.n(y) - (J.n(h) * 0.74)))) + "C") + J.s(J.add(x, (J.n(h) * 0.1)))) + " ") + J.s((J.n(y) - (J.n(h) * 0.52)))) + " ") + J.s(J.add(x, (J.n(h) * 0.02)))) + " ") + J.s((J.n(y) - (J.n(h) * 0.4)))) + " ") + J.s(J.add(x, (J.n(h) * 0.05)))) + " ") + J.s(y)) + "Z\" fill=\"") + J.s(fill)) + "\"/>")
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, 5.0)):
			break
		var t = (0.35 + (J.n(i) * 0.1))
		var by = (J.n(y) - (J.n(h) * J.n(t)))
		var dir = (1.0 if J.t(J.mod(i, 2.0)) else (-1.0))
		var len_ = ((J.n(h) * (0.3 - (0.03 * J.n(i)))) * (0.8 + (J.n(J.fcall(r, [])) * 0.4)))
		var ex = J.add(x, (J.n(dir) * J.n(len_)))
		var ey = (J.n(by) - (J.n(len_) * (0.4 + (J.n(J.fcall(r, [])) * 0.5))))
		o = (J.s(o) + (((((((((((((((("<path d=\"M" + J.s(x)) + " ") + J.s(by)) + "Q") + J.s(J.add(x, ((J.n(dir) * J.n(len_)) * 0.5)))) + " ") + J.s((J.n(by) - (J.n(len_) * 0.05)))) + " ") + J.s(ex)) + " ") + J.s(ey)) + "\" stroke=\"") + J.s(fill)) + "\" stroke-width=\"") + J.s(((J.n(h) * 0.022) * (1.0 - (J.n(i) * 0.12))))) + "\" fill=\"none\" stroke-linecap=\"round\"/>"))
		o = (J.s(o) + (((((((((((("<path d=\"M" + J.s(J.add(x, ((J.n(dir) * J.n(len_)) * 0.6)))) + " ") + J.s((J.n(by) - (J.n(len_) * 0.2)))) + "l") + J.s(((J.n(dir) * J.n(len_)) * 0.25))) + " ") + J.s(((-J.n(len_)) * 0.35))) + "\" stroke=\"") + J.s(fill)) + "\" stroke-width=\"") + J.s((J.n(h) * 0.009))) + "\" fill=\"none\" stroke-linecap=\"round\"/>"))
		if ((fruit is Array or fruit is Dictionary or (fruit and fruit == fruit)) and J.lt(J.fcall(r, []), 0.8)):
			o = (J.s(o) + (((((((((((("<circle cx=\"" + J.s(ex)) + "\" cy=\"") + J.s(J.add(ey, 4.0))) + "\" r=\"") + J.s((J.n(h) * 0.012))) + "\" fill=\"#7a1e14\"/><circle cx=\"") + J.s((J.n(ex) - 1.0))) + "\" cy=\"") + J.s(J.add(ey, 3.0))) + "\" r=\"") + J.s((J.n(h) * 0.004))) + "\" fill=\"#e8a080\" opacity=\".6\"/>"))
			pass
		pass
	return o

static func scPillars(n = null, base = null, col = null, top = null, lit = null):
	var o = ""
	var i = (J.n(n) - 1.0)
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + -1.0
			pass
		_first1 = false
		if not (J.ge(i, 0.0)):
			break
		var k = (1.0 - J.div(J.n(i), J.n(J.add(n, 1.5))))
		var w = (26.0 + (70.0 * J.n(k)))
		var off = (120.0 + (560.0 * J.n(k)))
		var h = ((J.n(base) - J.n(top)) * (0.45 + (0.55 * J.n(k))))
		var c = (col if (i is float and i == 0.0) else (lit if ((lit is Array or lit is Dictionary or (lit and lit == lit)) and J.gt(i, (J.n(n) - 3.0))) else col))
		for sx in J.iter([(-1.0), 1.0]):
			var x = (800.0 + (J.n(sx) * J.n(off)))
			o = (J.s(o) + (((((((((((((((((((((((("<rect x=\"" + J.s((J.n(x) - J.div(J.n(w), 2.0)))) + "\" y=\"") + J.s((J.n(base) - J.n(h)))) + "\" width=\"") + J.s(w)) + "\" height=\"") + J.s(h)) + "\" fill=\"") + J.s(c)) + "\" opacity=\"") + J.s((0.55 + (0.45 * J.n(k))))) + "\"/><rect x=\"") + J.s(((J.n(x) - J.div(J.n(w), 2.0)) - (J.n(w) * 0.12)))) + "\" y=\"") + J.s((J.n(base) - J.n(h)))) + "\" width=\"") + J.s((J.n(w) * 1.24))) + "\" height=\"") + J.s((J.n(w) * 0.22))) + "\" fill=\"") + J.s(c)) + "\" opacity=\"") + J.s((0.55 + (0.45 * J.n(k))))) + "\"/>"))
			pass
		pass
	return o

static func scStars(r = null, n = null, ymax = null):
	var o = "<g fill=\"#e8e0c8\">"
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, n)):
			break
		o = (J.s(o) + (((((((("<circle cx=\"" + J.mc_toFixed((J.n(J.fcall(r, [])) * 1600.0), 0.0)) + "\" cy=\"") + J.mc_toFixed((J.n(J.fcall(r, [])) * J.n(ymax)), 0.0)) + "\" r=\"") + J.mc_toFixed((0.5 + (J.n(J.fcall(r, [])) * 1.1)), 2.0)) + "\" opacity=\"") + J.mc_toFixed((0.15 + (J.n(J.fcall(r, [])) * 0.5)), 2.0)) + "\"/>"))
		pass
	return (J.s(o) + "</g>")

static func scMotes(r = null, n = null, c = null, y0 = null, y1 = null, cls = null):
	var g = ["", "", ""]
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, n)):
			break
		var _o2 = g
		var _k3 = J.mod(i, 3.0)
		var _t4 = (J.s(J.gi(_o2, _k3)) + (((((((("<circle cx=\"" + J.mc_toFixed((J.n(J.fcall(r, [])) * 1600.0), 0.0)) + "\" cy=\"") + J.mc_toFixed(J.add(y0, (J.n(J.fcall(r, [])) * (J.n(y1) - J.n(y0)))), 0.0)) + "\" r=\"") + J.mc_toFixed((0.8 + (J.n(J.fcall(r, [])) * 1.8)), 2.0)) + "\" opacity=\"") + J.mc_toFixed((0.15 + (J.n(J.fcall(r, [])) * 0.45)), 2.0)) + "\"/>"))
		J.si(_o2, _k3, _t4)
		pass
	var _f5 = func(s = null, k = null):
		return (((((((("<g class=\"sc-amb " + J.s((cls if (cls is Array or cls is Dictionary or (cls and cls == cls)) else "sc-mote"))) + ((" d" + J.s(J.add(k, 1.0))) if (k is Array or k is Dictionary or (k and k == k)) else "")) + "\" fill=\"") + J.s(c)) + "\">") + J.s(s)) + "</g>") if (s is Array or s is Dictionary or (s and s == s)) else "")
	return J.mc_join(J.mc_map(g, _f5), "")

static func scCrow(x = null, y = null, s = null, f = null):
	return (((((((((((((((((((((((((((((((((((("<path d=\"M" + J.s(x)) + " ") + J.s(y)) + "q") + J.s(((-6.0) * J.n(s)))) + " ") + J.s(((-5.0) * J.n(s)))) + " ") + J.s(((-13.0) * J.n(s)))) + " ") + J.s(((-2.0) * J.n(s)))) + "q") + J.s((6.0 * J.n(s)))) + " 0 ") + J.s((9.0 * J.n(s)))) + " ") + J.s((3.0 * J.n(s)))) + "q") + J.s((3.0 * J.n(s)))) + " ") + J.s(((-4.0) * J.n(s)))) + " ") + J.s((10.0 * J.n(s)))) + " ") + J.s(((-5.0) * J.n(s)))) + "q") + J.s(((-5.0) * J.n(s)))) + " ") + J.s((3.0 * J.n(s)))) + " ") + J.s(((-6.0) * J.n(s)))) + " ") + J.s((4.0 * J.n(s)))) + "z\" fill=\"") + J.s((f if (f is Array or f is Dictionary or (f and f == f)) else "#060504"))) + "\"/>")

static func scSmoke(x = null, y = null, h = null):
	return (((((((((((((((((((((((("<path class=\"sc-fog d2\" d=\"M" + J.s(x)) + " ") + J.s(y)) + "C") + J.s((J.n(x) - 14.0))) + " ") + J.s((J.n(y) - (J.n(h) * 0.3)))) + " ") + J.s(J.add(x, 16.0))) + " ") + J.s((J.n(y) - (J.n(h) * 0.55)))) + " ") + J.s((J.n(x) - 6.0))) + " ") + J.s((J.n(y) - (J.n(h) * 0.8)))) + "S") + J.s(J.add(x, 20.0))) + " ") + J.s((J.n(y) - (J.n(h) * 1.1)))) + " ") + J.s(J.add(x, 8.0))) + " ") + J.s((J.n(y) - (J.n(h) * 1.3)))) + "\" stroke=\"#a89c84\" stroke-opacity=\".14\" stroke-width=\"10\" fill=\"none\" stroke-linecap=\"round\" filter=\"url(#scB2)\"/>")

static func scWin(x = null, y = null, w = null, h = null, o = null):
	return (((((((((((((((((((((((J.s(scGlow(J.add(x, J.div(J.n(w), 2.0)), J.add(y, J.div(J.n(h), 2.0)), (J.n(w) * 2.4), "#e8a050", (0.16 * J.n((o if (o is Array or o is Dictionary or (o and o == o)) else 1.0))))) + "<rect class=\"sc-flk\" x=\"") + J.s(x)) + "\" y=\"") + J.s(y)) + "\" width=\"") + J.s(w)) + "\" height=\"") + J.s(h)) + "\" fill=\"#e8a858\" opacity=\"") + J.mc_toFixed((0.6 * J.n((o if (o is Array or o is Dictionary or (o and o == o)) else 1.0))), 2.0)) + "\"/><path d=\"M") + J.s(J.add(x, J.div(J.n(w), 2.0)))) + " ") + J.s(y)) + "V") + J.s(J.add(y, h))) + "M") + J.s(x)) + " ") + J.s(J.add(y, J.div(J.n(h), 2.0)))) + "H") + J.s(J.add(x, w))) + "\" stroke=\"#1a120a\" stroke-width=\"1\"/>")

static func scTiles(y0 = null, y1 = null, col = null, n = null):
	var o = (("<g stroke=\"" + J.s(col)) + "\" stroke-width=\"1.4\" fill=\"none\">")
	var i = (-J.n(n))
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.le(i, n)):
			break
		o = (J.s(o) + (((((((("<path d=\"M" + J.s((800.0 + (J.n(i) * 14.0)))) + " ") + J.s(y0)) + "L") + J.s((800.0 + (J.n(i) * 230.0)))) + " ") + J.s(y1)) + "\"/>"))
		pass
	var k = 0.0
	var _first2 = true
	while true:
		if not _first2:
			k = J.n(k) + 1.0
			pass
		_first2 = false
		if not (J.lt(k, 8.0)):
			break
		var t = J.m_pow(J.div(J.n(k), 8.0), 1.8)
		var y = J.add(y0, ((J.n(y1) - J.n(y0)) * J.n(t)))
		o = (J.s(o) + (((("<path d=\"M0 " + J.mc_toFixed(y, 1.0)) + "H1600\" opacity=\"") + J.mc_toFixed((0.4 + (0.6 * J.n(t))), 2.0)) + "\"/>"))
		pass
	return (J.s(o) + "</g>")

static func scHouse(x = null, base = null, w = null, h = null, fill = null, lit = null, r = null):
	var o = (((((((((((((((((((((((((((((("<path d=\"M" + J.s(x)) + " ") + J.s(base)) + "V") + J.s((J.n(base) - J.n(h)))) + "L") + J.s(J.add(x, J.div(J.n(w), 2.0)))) + " ") + J.s(((J.n(base) - J.n(h)) - (J.n(w) * 0.55)))) + "L") + J.s(J.add(x, w))) + " ") + J.s((J.n(base) - J.n(h)))) + "V") + J.s(base)) + "Z\" fill=\"") + J.s(fill)) + "\"/><path d=\"M") + J.s(J.add(x, (J.n(w) * 0.7)))) + " ") + J.s(((J.n(base) - J.n(h)) - (J.n(w) * 0.3)))) + "V") + J.s(((J.n(base) - J.n(h)) - (J.n(w) * 0.62)))) + "H") + J.s(J.add(x, (J.n(w) * 0.82)))) + "V") + J.s(((J.n(base) - J.n(h)) - (J.n(w) * 0.2)))) + "Z\" fill=\"") + J.s(fill)) + "\"/>")
	if J.lt(J.fcall(r, []), 0.7):
		o = J.add(o, scSmoke(J.add(x, (J.n(w) * 0.76)), ((J.n(base) - J.n(h)) - (J.n(w) * 0.64)), 120.0))
		pass
	if (lit is Array or lit is Dictionary or (lit and lit == lit)):
		o = J.add(o, scWin(J.add(x, (J.n(w) * 0.3)), (J.n(base) - (J.n(h) * 0.65)), (J.n(w) * 0.18), (J.n(h) * 0.28), lit))
		pass
	return o

static func scPar(s = null, near = null):
	return (((("<g class=\"sc-par" + (" d2" if (near is Array or near is Dictionary or (near and near == near)) else "")) + "\">") + J.s(s)) + "</g>")

static func scSway(s = null):
	return (("<g class=\"sc-sway\">" + J.s(s)) + "</g>")

static func scCalm(h = null):
	return (J.mc_replace(J.mc_replace(h, J.re("<g class=\"sc-amb[^\"]*\"[^>]*>(?:<circle[^>]*\\/>)*<\\/g>", "g"), ""), J.re(" class=\"sc-[^\"]*\"", "g"), "") if J.t((VIEW.get("calm") if VIEW is Dictionary else J.g(VIEW, "calm"))) else h)

static func scRidge(r = null, y = null, amp = null, step = null, col = null, o = null):
	var d = ("M-60 900V" + J.s(y))
	var x = (-60.0)
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			x = J.add(x, step)
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.le(x, 1660.0)):
			break
		d = (J.s(d) + ((("L" + J.s(x)) + " ") + J.mc_toFixed((J.n(y) - (J.n(amp) * ((0.12 + (J.n(J.fcall(r, [])) * 0.35)) if J.t(J.mod(i, 2.0)) else (0.55 + (J.n(J.fcall(r, [])) * 0.45))))), 0.0)))
		pass
	return (((((((("<path d=\"" + J.s(d)) + "L1660 ") + J.s(y)) + "V900Z\" fill=\"") + J.s(col)) + "\" opacity=\"") + J.s((1.0 if (o == null) else o))) + "\"/>")

static func scRuin(x = null, base = null, w = null, h = null, col = null, flip = null):
	var R = J.div(J.n(w), 2.0)
	var p = (J.n(w) * 0.24)
	var ri = (J.n(R) - J.div(J.n(p), 2.0))
	var ro = J.add(R, J.div(J.n(p), 2.0))
	var cy = J.add((J.n(base) - J.n(h)), ro)
	var s = ((-1.0) if (flip is Array or flip is Dictionary or (flip and flip == flip)) else 1.0)
	var r = scRand(J.m_round(J.add((J.n(x) * 7.0), base)))
	var _f1 = func(v = null):
		return J.mc_toFixed(v, 0.0)
	var n = _f1
	var _f2 = func(rad = null, t = null):
		return ((J.s(J.fcall(n, [(J.n(x) - ((J.n(s) * J.n(rad)) * J.m_cos(t)))])) + " ") + J.s(J.fcall(n, [(J.n(cy) - (J.n(rad) * J.m_sin(t)))])))
	var P_ = _f2
	var _f3 = func(v_1 = null):
		return J.fcall(n, [J.add(x, (J.n(s) * J.n(v_1)))])
	var X = _f3
	var sw = (0.0 if (flip is Array or flip is Dictionary or (flip and flip == flip)) else 1.0)
	var rm = J.div(J.n(J.add(ri, ro)), 2.0)
	var ta = (1.62 + (J.n(J.fcall(r, [])) * 0.16))
	var tb = J.add(J.add(ta, 0.2), (J.n(J.fcall(r, [])) * 0.12))
	var yT = (J.n(base) - ((J.n(base) - J.n(cy)) * (0.64 + (J.n(J.fcall(r, [])) * 0.14))))
	var a = (J.n(R) - J.div(J.n(p), 2.0))
	var b = (J.n(p) * 0.1)
	var d = (((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((("M" + J.s(J.fcall(X, [(((-J.n(R)) - J.div(J.n(p), 2.0)) - (J.n(b) * 2.0))]))) + " ") + J.s(J.fcall(n, [base]))) + "v") + J.s(J.fcall(n, [((-J.n(p)) * 0.3)]))) + "h") + J.s(J.fcall(n, [(J.n(s) * J.n(J.add(J.add(w, p), (J.n(b) * 4.0))))]))) + "v") + J.s(J.fcall(n, [(J.n(p) * 0.3)]))) + "Z") + "M") + J.s(J.fcall(X, [((-J.n(R)) - J.div(J.n(p), 2.0))]))) + " ") + J.s(J.fcall(n, [base]))) + "V") + J.s(J.fcall(n, [cy]))) + "H") + J.s(J.fcall(X, [((-J.n(R)) + J.div(J.n(p), 2.0))]))) + "V") + J.s(J.fcall(n, [base]))) + "Z") + "M") + J.s(J.fcall(X, [(((-J.n(R)) - J.div(J.n(p), 2.0)) - J.n(b))]))) + " ") + J.s(J.fcall(n, [cy]))) + "h") + J.s(J.fcall(n, [(J.n(s) * J.n(J.add(p, (2.0 * J.n(b)))))]))) + "v") + J.s(J.fcall(n, [(J.n(p) * 0.2)]))) + "h") + J.s(J.fcall(n, [((-J.n(s)) * J.n(J.add(p, (2.0 * J.n(b)))))]))) + "Z") + "M") + J.s(J.fcall(X, [a]))) + " ") + J.s(J.fcall(n, [base]))) + "V") + J.s(J.fcall(n, [(J.n(yT) - (J.n(p) * 0.2))]))) + "H") + J.s(J.fcall(X, [J.add(a, (J.n(p) * 0.38))]))) + "V") + J.s(J.fcall(n, [J.add(yT, (J.n(p) * 0.12))]))) + "L") + J.s(J.fcall(X, [J.add(a, (J.n(p) * 0.7))]))) + " ") + J.s(J.fcall(n, [J.add(yT, (J.n(p) * 0.3))]))) + "V") + J.s(J.fcall(n, [J.add(yT, (J.n(p) * 0.5))]))) + "H") + J.s(J.fcall(X, [J.add(a, p)]))) + "V") + J.s(J.fcall(n, [base]))) + "Z") + "M") + J.s(J.fcall(P_, [ro, 0.0]))) + "A") + J.s(J.fcall(n, [ro]))) + " ") + J.s(J.fcall(n, [ro]))) + " 0 0 ") + J.s(sw)) + " ") + J.s(J.fcall(P_, [ro, tb]))) + "L") + J.s(J.fcall(P_, [rm, tb]))) + "L") + J.s(J.fcall(P_, [rm, J.add(ta, 0.08)]))) + "L") + J.s(J.fcall(P_, [J.add(ri, (J.n(p) * 0.1)), J.add(ta, 0.06)]))) + "L") + J.s(J.fcall(P_, [ri, ta]))) + "A") + J.s(J.fcall(n, [ri]))) + " ") + J.s(J.fcall(n, [ri]))) + " 0 0 ") + J.s((1.0 - J.n(sw)))) + " ") + J.s(J.fcall(P_, [ri, 0.0]))) + "Z")
	var i = 0.0
	var bx = (J.n(a) - (J.n(p) * 0.15))
	var _first4 = true
	while true:
		if not _first4:
			i = J.n(i) + 1.0
			pass
		_first4 = false
		if not (J.lt(i, 3.0)):
			break
		var k = (J.n(p) * (0.7 - (J.n(i) * 0.14)))
		var q = ((J.n(J.fcall(r, [])) - 0.5) * 0.5)
		var c = J.div((J.m_cos(q) * J.n(k)), 2.0)
		var si = J.div((J.m_sin(q) * J.n(k)), 2.0)
		var cx = J.add(x, (J.n(s) * (J.n(bx) - J.div(J.n(k), 2.0))))
		var by = (((J.n(base) - (J.n(p) * 0.3)) - J.div(J.n(k), 2.0)) - ((J.n(p) * 0.5) if (i is float and i == 2.0) else 0.0))
		d = (J.s(d) + (((((((((((((((("M" + J.s(J.fcall(n, [J.add((J.n(cx) - J.n(c)), si)]))) + " ") + J.s(J.fcall(n, [((J.n(by) - J.n(si)) - J.n(c))]))) + "L") + J.s(J.fcall(n, [J.add(J.add(cx, c), si)]))) + " ") + J.s(J.fcall(n, [(J.n(J.add(by, si)) - J.n(c))]))) + "L") + J.s(J.fcall(n, [(J.n(J.add(cx, c)) - J.n(si))]))) + " ") + J.s(J.fcall(n, [J.add(J.add(by, si), c)]))) + "L") + J.s(J.fcall(n, [((J.n(cx) - J.n(c)) - J.n(si))]))) + " ") + J.s(J.fcall(n, [J.add((J.n(by) - J.n(si)), c)]))) + "Z"))
		bx = (J.n(bx) - (((-J.n(k)) * 0.4) if (i is Array or i is Dictionary or (i and i == i)) else (J.n(k) * 0.95)))
		pass
	var j = ""
	var y = (J.n(base) - (J.n(p) * 0.85))
	var _first5 = true
	while true:
		if not _first5:
			y = (J.n(y) - (J.n(p) * 0.85))
			pass
		_first5 = false
		if not (J.gt(y, J.add(cy, (J.n(p) * 0.4)))):
			break
		j = (J.s(j) + (((((("M" + J.s(J.fcall(X, [((-J.n(R)) - J.div(J.n(p), 2.0))]))) + " ") + J.s(J.fcall(n, [y]))) + "h") + J.s(J.fcall(n, [(J.n(s) * J.n(p))]))) + (((((("M" + J.s(J.fcall(X, [a]))) + " ") + J.s(J.fcall(n, [y]))) + "h") + J.s(J.fcall(n, [(J.n(s) * J.n(p))]))) if J.gt(y, J.add(yT, (J.n(p) * 0.6))) else "")))
		pass
	var t_1 = 0.32
	var _first6 = true
	while true:
		if not _first6:
			t_1 = J.add(t_1, 0.34)
			pass
		_first6 = false
		if not (J.lt(t_1, (J.n(ta) - 0.1))):
			break
		j = (J.s(j) + ((("M" + J.s(J.fcall(P_, [ri, t_1]))) + "L") + J.s(J.fcall(P_, [ro, t_1]))))
		pass
	return (((((((("<path d=\"" + J.s(d)) + "\" fill=\"") + J.s(col)) + "\"/><path d=\"") + J.s(j)) + "\" stroke=\"#fff\" stroke-opacity=\".06\" stroke-width=\"") + J.mc_toFixed(J.m_max_v([1.0, (J.n(p) * 0.06)]), 1.0)) + "\" fill=\"none\"/>")

static func scArcade(y = null, h = null, w = null, col = null, o = null, sw = null):
	var d = ""
	var x = (-J.n(w))
	var _first1 = true
	while true:
		if not _first1:
			x = J.add(x, w)
			pass
		_first1 = false
		if not (J.lt(x, J.add(1600.0, w))):
			break
		if (J.gt(J.add(x, w), 560.0) and J.lt(x, 1040.0)):
			continue
			pass
		d = (J.s(d) + ((((((((((((((((((((((("M" + J.s(x)) + " ") + J.s(y)) + "V") + J.s((J.n(y) - (J.n(h) * 0.6)))) + "Q") + J.s(x)) + " ") + J.s((J.n(y) - J.n(h)))) + " ") + J.s(J.add(x, J.div(J.n(w), 2.0)))) + " ") + J.s((J.n(y) - J.n(h)))) + "Q") + J.s(J.add(x, w))) + " ") + J.s((J.n(y) - J.n(h)))) + " ") + J.s(J.add(x, w))) + " ") + J.s((J.n(y) - (J.n(h) * 0.6)))) + "V") + J.s(y)))
		pass
	return (((((((("<path d=\"" + J.s(d)) + "\" stroke=\"") + J.s(col)) + "\" stroke-width=\"") + J.s((sw if (sw is Array or sw is Dictionary or (sw and sw == sw)) else 8.0))) + "\" fill=\"none\" opacity=\"") + J.s(o)) + "\"/>")

static func scChain(x = null, y0 = null, y1 = null, col = null, w = null):
	w = (w if (w is Array or w is Dictionary or (w and w == w)) else 3.0)
	return (((((((((((((((((((((((((((("<path d=\"M" + J.s(x)) + " ") + J.s(y0)) + "V") + J.s(y1)) + "\" stroke=\"") + J.s(col)) + "\" stroke-width=\"") + J.s(w)) + "\" stroke-dasharray=\"") + J.mc_toFixed((J.n(w) * 2.2), 1.0)) + " ") + J.mc_toFixed((J.n(w) * 0.9), 1.0)) + "\"/><path d=\"M") + J.s(x)) + " ") + J.s((J.n(y1) - 2.0))) + "q") + J.s((J.n(w) * 2.0))) + " ") + J.s((J.n(w) * 3.0))) + " 0 ") + J.s((J.n(w) * 4.5))) + "\" stroke=\"") + J.s(col)) + "\" stroke-width=\"") + J.mc_toFixed((J.n(w) * 0.8), 1.0)) + "\" fill=\"none\"/>")

static func scBanner(r = null, x = null, y = null, w = null, h = null, col = null, trim = null):
	var d = ((((((("M" + J.s((J.n(x) - J.div(J.n(w), 2.0)))) + " ") + J.s(y)) + "H") + J.s(J.add(x, J.div(J.n(w), 2.0)))) + "V") + J.mc_toFixed(J.add(y, (J.n(h) * (0.8 + (J.n(J.fcall(r, [])) * 0.15)))), 0.0))
	var i = 1.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.le(i, 4.0)):
			break
		var tx = (J.n(J.add(x, J.div(J.n(w), 2.0))) - J.div((J.n(w) * J.n(i)), 4.0))
		d = (J.s(d) + ((((((("L" + J.mc_toFixed(J.add(tx, J.div(J.n(w), 8.0)), 0.0)) + " ") + J.mc_toFixed(J.add(y, (J.n(h) * ((0.92 + (J.n(J.fcall(r, [])) * 0.08)) if J.t(J.mod(i, 2.0)) else (0.7 + (J.n(J.fcall(r, [])) * 0.12))))), 0.0)) + "L") + J.mc_toFixed(tx, 0.0)) + " ") + J.mc_toFixed(J.add(y, (J.n(h) * (0.76 + (J.n(J.fcall(r, [])) * 0.16)))), 0.0)))
		pass
	return ((((((((((("<path d=\"M" + J.s(((J.n(x) - J.div(J.n(w), 2.0)) - 6.0))) + " ") + J.s(y)) + "H") + J.s(J.add(J.add(x, J.div(J.n(w), 2.0)), 6.0))) + "\" stroke=\"#0a0806\" stroke-width=\"4\"/><path d=\"") + J.s(d)) + "Z\" fill=\"") + J.s(col)) + "\"/>") + ((((((((((((((((((((((((((((((((("<path d=\"M" + J.s(((J.n(x) - J.div(J.n(w), 2.0)) + 4.0))) + " ") + J.s(J.add(y, 6.0))) + "V") + J.mc_toFixed(J.add(y, (J.n(h) * 0.6)), 0.0)) + "M") + J.s((J.n(J.add(x, J.div(J.n(w), 2.0))) - 4.0))) + " ") + J.s(J.add(y, 6.0))) + "V") + J.mc_toFixed(J.add(y, (J.n(h) * 0.6)), 0.0)) + "\" stroke=\"") + J.s(trim)) + "\" stroke-opacity=\".22\" stroke-width=\"2\"/><path d=\"M") + J.s(x)) + " ") + J.mc_toFixed(J.add(y, (J.n(h) * 0.2)), 0.0)) + "l") + J.mc_toFixed((J.n(w) * 0.16), 1.0)) + " ") + J.mc_toFixed((J.n(h) * 0.14), 1.0)) + "l") + J.mc_toFixed(((-J.n(w)) * 0.16), 1.0)) + " ") + J.mc_toFixed((J.n(h) * 0.14), 1.0)) + "l") + J.mc_toFixed(((-J.n(w)) * 0.16), 1.0)) + " ") + J.mc_toFixed(((-J.n(h)) * 0.14), 1.0)) + "Z\" fill=\"") + J.s(trim)) + "\" opacity=\".2\"/>") if (trim is Array or trim is Dictionary or (trim and trim == trim)) else ""))

static func scMist(id = null, y = null, h = null, col = null, o = null):
	return (((((((((((((((("<linearGradient id=\"" + J.s(id)) + "\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"") + J.s(col)) + "\" stop-opacity=\"0\"/><stop offset=\".55\" stop-color=\"") + J.s(col)) + "\" stop-opacity=\"") + J.s(o)) + "\"/><stop offset=\"1\" stop-color=\"") + J.s(col)) + "\" stop-opacity=\"0\"/></linearGradient><rect x=\"-120\" y=\"") + J.s(y)) + "\" width=\"1840\" height=\"") + J.s(h)) + "\" fill=\"url(#") + J.s(id)) + ")\"/>")

static func scBrazier(x = null, y = null, k = null, c = null):
	k = (k if (k is Array or k is Dictionary or (k and k == k)) else 1.0)
	c = (c if (c is Array or c is Dictionary or (c and c == c)) else "#0a0806")
	return ((((((((((((((((((((((((((((((((((((((J.s(scGlow(x, (J.n(y) - (30.0 * J.n(k))), (60.0 * J.n(k)), "#ff8a3a", 0.16)) + "<path d=\"M") + J.s((J.n(x) - (14.0 * J.n(k))))) + " ") + J.s(y)) + "L") + J.s(x)) + " ") + J.s((J.n(y) - (26.0 * J.n(k))))) + "L") + J.s(J.add(x, (14.0 * J.n(k))))) + " ") + J.s(y)) + "M") + J.s(x)) + " ") + J.s(y)) + "V") + J.s((J.n(y) - (26.0 * J.n(k))))) + "\" stroke=\"") + J.s(c)) + "\" stroke-width=\"") + J.s((2.5 * J.n(k)))) + "\" fill=\"none\"/><path d=\"M") + J.s((J.n(x) - (16.0 * J.n(k))))) + " ") + J.s((J.n(y) - (30.0 * J.n(k))))) + "H") + J.s(J.add(x, (16.0 * J.n(k))))) + "L") + J.s(J.add(x, (10.0 * J.n(k))))) + " ") + J.s((J.n(y) - (22.0 * J.n(k))))) + "H") + J.s((J.n(x) - (10.0 * J.n(k))))) + "Z\" fill=\"") + J.s(c)) + "\"/>") + J.s(scFlame(x, (J.n(y) - (30.0 * J.n(k))), (1.3 * J.n(k)))))

static func scTorch(x = null, y = null, k = null, c = null):
	k = (k if (k is Array or k is Dictionary or (k and k == k)) else 1.0)
	c = (c if (c is Array or c is Dictionary or (c and c == c)) else "#0a0806")
	return ((((((((((((((((((((((((((((J.s(scGlow(x, (J.n(y) - (14.0 * J.n(k))), (44.0 * J.n(k)), "#ff9a40", 0.14)) + "<path d=\"M") + J.s((J.n(x) - (3.0 * J.n(k))))) + " ") + J.s(J.add(y, (18.0 * J.n(k))))) + "L") + J.s((J.n(x) - (2.0 * J.n(k))))) + " ") + J.s(y)) + "H") + J.s(J.add(x, (2.0 * J.n(k))))) + "L") + J.s(J.add(x, (3.0 * J.n(k))))) + " ") + J.s(J.add(y, (18.0 * J.n(k))))) + "Z\" fill=\"") + J.s(c)) + "\"/><path d=\"M") + J.s((J.n(x) - (8.0 * J.n(k))))) + " ") + J.s(J.add(y, (12.0 * J.n(k))))) + "H") + J.s(J.add(x, (8.0 * J.n(k))))) + "\" stroke=\"") + J.s(c)) + "\" stroke-width=\"") + J.s((2.0 * J.n(k)))) + "\"/>") + J.s(scFlame(x, J.add(y, (2.0 * J.n(k))), k)))

static func arFrame(name = null, r = null, motif = null, motes = null):
	var L_ = (J.gi(BOSS_LOOK, name) if J.t(J.gi(BOSS_LOOK, name)) else ["#1a1714", "#8a7a5a"])
	var c1 = (L_[0] if L_ is Array and L_.size() > 0 else J.gi(L_, 0.0))
	var c2 = (L_[1] if L_ is Array and L_.size() > 1 else J.gi(L_, 1.0))
	var _f1 = func(_u = null, i = null):
		var th = (PI * (0.06 + (J.n(i) * 0.11)))
		var len_ = (260.0 + (J.n(J.fcall(r, [])) * 260.0))
		var x = 800.0
		var y = 790.0
		var d = "M800 790"
		var k = 0.0
		var _first2 = true
		while true:
			if not _first2:
				k = J.n(k) + 1.0
				pass
			_first2 = false
			if not (J.lt(k, 4.0)):
				break
			var t = J.add(th, ((J.n(J.fcall(r, [])) - 0.5) * 0.35))
			x = J.add(x, J.div((J.m_cos(t) * J.n(len_)), 4.0))
			y = J.add(y, (J.div((J.m_sin(t) * J.n(len_)), 16.0) + (J.n(J.fcall(r, [])) * 4.0)))
			d = (J.s(d) + ((("L" + J.mc_toFixed(x, 0.0)) + " ") + J.mc_toFixed(y, 0.0)))
			pass
		return (("<path d=\"" + J.s(d)) + "\"/>")
	var _f3 = func():
		var x_1 = (J.n(J.fcall(r, [])) * 1600.0)
		var y_1 = (790.0 + (J.n(J.fcall(r, [])) * 100.0))
		var w = (6.0 + (J.n(J.fcall(r, [])) * 16.0))
		return (((((((((((("<path d=\"M" + J.mc_toFixed(x_1, 0.0)) + " ") + J.mc_toFixed(y_1, 0.0)) + "l") + J.mc_toFixed(w, 0.0)) + " -") + J.mc_toFixed((J.n(w) * 0.6), 0.0)) + "l") + J.mc_toFixed((J.n(w) * 0.8), 0.0)) + " ") + J.mc_toFixed((J.n(w) * 0.6), 0.0)) + "Z\"/>")
	return (((((((((((((((((((((((((((((((((("<defs><radialGradient id=\"arG\" cx=\"50%\" cy=\"44%\" r=\"72%\"><stop offset=\"0\" stop-color=\"" + J.s(c2)) + "\" stop-opacity=\".55\"/><stop offset=\".38\" stop-color=\"") + J.s(c1)) + "\"/><stop offset=\"1\" stop-color=\"#030202\"/></radialGradient>") + "<linearGradient id=\"arF\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"") + J.s(c1)) + "\"/><stop offset=\"1\" stop-color=\"#030202\"/></linearGradient>") + "<linearGradient id=\"arS\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"") + J.s(c2)) + "\" stop-opacity=\".22\"/><stop offset=\"1\" stop-color=\"") + J.s(c2)) + "\" stop-opacity=\"0\"/></linearGradient></defs>") + "<rect width=\"1600\" height=\"900\" fill=\"url(#arG)\"/>") + J.s(scGlow(800.0, 400.0, 260.0, c2, 0.22))) + J.s(J.fcall(motif, [c1, c2]))) + "<path d=\"M0 760Q800 720 1600 760V900H0Z\" fill=\"url(#arF)\"/><path d=\"M0 760Q800 720 1600 760\" stroke=\"") + J.s(c2)) + "\" stroke-opacity=\".22\" stroke-width=\"2\" fill=\"none\"/>") + "<ellipse cx=\"800\" cy=\"770\" rx=\"420\" ry=\"40\" fill=\"") + J.s(c2)) + "\" opacity=\".1\" filter=\"url(#scB)\"/><ellipse cx=\"800\" cy=\"830\" rx=\"90\" ry=\"70\" fill=\"") + J.s(c2)) + "\" opacity=\".1\" filter=\"url(#scB)\"/>") + "<g stroke=\"#000\" stroke-opacity=\".55\" stroke-width=\"2.2\" fill=\"none\">") + J.mc_join(J.call_static("Array", "from", [{"length": 9.0}, _f1]), "")) + "</g>") + "<g fill=\"#050403\">") + J.mc_join(J.call_static("Array", "from", [{"length": 16.0}, _f3]), "")) + "</g>") + J.s(scSmoke(180.0, 800.0, 320.0))) + J.s(scSmoke(1420.0, 800.0, 300.0))) + J.s(scSmoke(260.0, 820.0, 240.0))) + J.s(scMotes(r, (((motes[0] if motes is Array and motes.size() > 0 else J.gi(motes, 0.0)) if (motes is Array or motes is Dictionary or (motes and motes == motes)) else motes) if J.t(((motes[0] if motes is Array and motes.size() > 0 else J.gi(motes, 0.0)) if (motes is Array or motes is Dictionary or (motes and motes == motes)) else motes)) else 28.0), (((motes[1] if motes is Array and motes.size() > 1 else J.gi(motes, 1.0)) if (motes is Array or motes is Dictionary or (motes and motes == motes)) else motes) if J.t(((motes[1] if motes is Array and motes.size() > 1 else J.gi(motes, 1.0)) if (motes is Array or motes is Dictionary or (motes and motes == motes)) else motes)) else c2), 120.0, 880.0, (((motes[2] if motes is Array and motes.size() > 2 else J.gi(motes, 2.0)) if (motes is Array or motes is Dictionary or (motes and motes == motes)) else motes) if J.t(((motes[2] if motes is Array and motes.size() > 2 else J.gi(motes, 2.0)) if (motes is Array or motes is Dictionary or (motes and motes == motes)) else motes)) else "sc-mote")))) + J.s(scFog(770.0, 0.12, c2, 1000.0)))

static func arRing(cx = null, cy = null, rr = null, c = null, w = null, o = null, cls = null):
	return (((((((((((((("<circle" + (((" class=\"" + J.s(cls)) + "\"") if (cls is Array or cls is Dictionary or (cls and cls == cls)) else "")) + " cx=\"") + J.s(cx)) + "\" cy=\"") + J.s(cy)) + "\" r=\"") + J.s(rr)) + "\" fill=\"none\" stroke=\"") + J.s(c)) + "\" stroke-width=\"") + J.s((w if (w is Array or w is Dictionary or (w and w == w)) else 3.0))) + "\" opacity=\"") + J.s((0.5 if (o == null) else o))) + "\"/>")

static func arChain(x1 = null, y1 = null, x2 = null, y2 = null, c = null):
	return (((((((((((((((((("<path d=\"M" + J.s(x1)) + " ") + J.s(y1)) + "L") + J.s(x2)) + " ") + J.s(y2)) + "\" stroke=\"") + J.s((c if (c is Array or c is Dictionary or (c and c == c)) else "#0c0a09"))) + "\" stroke-width=\"7\" stroke-dasharray=\"12 5\"/><path d=\"M") + J.s(x1)) + " ") + J.s(y1)) + "L") + J.s(x2)) + " ") + J.s(y2)) + "\" stroke=\"#000\" stroke-opacity=\".5\" stroke-width=\"2\" stroke-dasharray=\"12 5\" stroke-dashoffset=\"6\"/>")

static func arSil(d = null, o = null):
	return (((("<path d=\"" + J.s(d)) + "\" fill=\"#050403\"") + (((" opacity=\"" + J.s(o)) + "\"") if (o != null) else "")) + "/>")

static func arEyes(r = null, n = null, c = null, y0 = null, y1 = null):
	var o = (("<g fill=\"" + J.s(c)) + "\" class=\"sc-flk\">")
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, n)):
			break
		var x = (J.n(J.fcall(r, [])) * 1600.0)
		var y = J.add(y0, (J.n(J.fcall(r, [])) * (J.n(y1) - J.n(y0))))
		if ((J.gt(x, 560.0) and J.lt(x, 1040.0)) and J.lt(y, 640.0)):
			continue
			pass
		o = (J.s(o) + (((((((("<circle cx=\"" + J.mc_toFixed(x, 0.0)) + "\" cy=\"") + J.mc_toFixed(y, 0.0)) + "\" r=\"2.2\"/><circle cx=\"") + J.mc_toFixed(J.add(x, 9.0), 0.0)) + "\" cy=\"") + J.mc_toFixed(y, 0.0)) + "\" r=\"2.2\"/>"))
		pass
	return (J.s(o) + "</g>")

static func scGear(cx = null, cy = null, rr = null, c = null):
	var o = (((((((("<circle cx=\"" + J.s(cx)) + "\" cy=\"") + J.s(cy)) + "\" r=\"") + J.s(rr)) + "\" fill=\"") + J.s(c)) + "\"/>")
	var i = 0.0
	var _first1 = true
	while true:
		if not _first1:
			i = J.n(i) + 1.0
			pass
		_first1 = false
		if not (J.lt(i, 10.0)):
			break
		var a = J.div((J.n(i) * PI), 5.0)
		o = (J.s(o) + (((((((((((("<rect x=\"" + J.s((J.n(cx) - 8.0))) + "\" y=\"") + J.s(((J.n(cy) - J.n(rr)) - 14.0))) + "\" width=\"16\" height=\"20\" fill=\"") + J.s(c)) + "\" transform=\"rotate(") + J.mc_toFixed(J.div((J.n(a) * 180.0), PI), 0.0)) + " ") + J.s(cx)) + " ") + J.s(cy)) + ")\"/>"))
		pass
	return (((((((J.s(o) + "<circle cx=\"") + J.s(cx)) + "\" cy=\"") + J.s(cy)) + "\" r=\"") + J.s((J.n(rr) * 0.35))) + "\" fill=\"#050403\"/>")

static func scAtmos(k = null):
	var _t3 = null
	if J.mc_startsWith(k, "b:"):
		var _t4 = J.gi(BOSS_LOOK, J.mc_slice(k, 2.0))
		var _t5 = J.gi((_t4 if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else []), 1.0)
		_t3 = (_t5 if (_t5 is Array or _t5 is Dictionary or (_t5 and _t5 == _t5)) else "#c8b890")
	else:
		_t3 = (J.gi(SC_TINT, k) if J.t(J.gi(SC_TINT, k)) else "#c8b890")
	var tint = _t3
	var r = scRand((((float(k.size()) if k is Array else J.length_(k)) * 31.0) + 7.0))
	var o = ((((((("<defs><linearGradient id=\"atR\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"" + J.s(tint)) + "\" stop-opacity=\".16\"/><stop offset=\"1\" stop-color=\"") + J.s(tint)) + "\" stop-opacity=\"0\"/></linearGradient>") + "<linearGradient id=\"atG\" x1=\"0\" y1=\"0\" x2=\"0\" y2=\"1\"><stop offset=\"0\" stop-color=\"#050608\" stop-opacity=\".24\"/><stop offset=\".45\" stop-color=\"#000\" stop-opacity=\"0\"/><stop offset=\"1\" stop-color=\"") + J.s(tint)) + "\" stop-opacity=\".07\"/></linearGradient></defs>")
	var i = 0.0
	var _first6 = true
	while true:
		if not _first6:
			i = J.n(i) + 1.0
			pass
		_first6 = false
		if not (J.lt(i, 4.0)):
			break
		var x = ((420.0 + (J.n(i) * 250.0)) + (J.n(J.fcall(r, [])) * 80.0))
		var w = (60.0 + (J.n(J.fcall(r, [])) * 70.0))
		var sk_ = ((-120.0) + (J.n(J.fcall(r, [])) * 240.0))
		o = (J.s(o) + (((((((((("<path class=\"sc-ray" + (" d2" if J.t(J.mod(i, 2.0)) else "")) + "\" d=\"M") + J.mc_toFixed((J.n(x) - J.div(J.n(w), 2.0)), 0.0)) + " -20H") + J.mc_toFixed(J.add(x, J.div(J.n(w), 2.0)), 0.0)) + "L") + J.mc_toFixed(J.add(J.add(x, (J.n(w) * 1.6)), sk_), 0.0)) + " 900H") + J.mc_toFixed(J.add((J.n(x) - (J.n(w) * 1.6)), sk_), 0.0)) + "Z\" fill=\"url(#atR)\"/>"))
		pass
	var i_1 = 0.0
	var _first7 = true
	while true:
		if not _first7:
			i_1 = J.n(i_1) + 1.0
			pass
		_first7 = false
		if not (J.lt(i_1, 3.0)):
			break
		o = (J.s(o) + (((((((("<ellipse class=\"sc-fog" + (" d2" if J.t(J.mod(i_1, 2.0)) else "")) + "\" cx=\"") + J.s((300.0 + (J.n(i_1) * 500.0)))) + "\" cy=\"") + J.s((70.0 + (J.n(i_1) * 45.0)))) + "\" rx=\"") + J.mc_toFixed((420.0 + (J.n(J.fcall(r, [])) * 200.0)), 0.0)) + "\" ry=\"34\" fill=\"#000\" opacity=\".35\" filter=\"url(#scB)\"/>"))
		pass
	return (((J.s(o) + "<circle class=\"sc-pulse\" cx=\"800\" cy=\"440\" r=\"320\" fill=\"") + J.s(tint)) + "\" opacity=\".07\" filter=\"url(#scB)\"/><rect width=\"1600\" height=\"900\" fill=\"url(#atG)\"/>")

static func scNight(k = null):
	var r = scRand((((float(k.size()) if k is Array else J.length_(k)) * 53.0) + 11.0))
	return ((((("<rect width=\"1600\" height=\"900\" fill=\"#0a1430\" opacity=\".42\" style=\"mix-blend-mode:multiply\"/>" + J.s(scStars(r, 70.0, 360.0))) + J.s(scGlow(1240.0, 130.0, 150.0, "#c8d4ff", 0.18))) + "<circle cx=\"1240\" cy=\"130\" r=\"44\" fill=\"#dfe4f0\" opacity=\".7\"/><circle cx=\"1226\" cy=\"120\" r=\"9\" fill=\"#b8c0d4\" opacity=\".5\"/>") + J.s(scGlow(800.0, 700.0, 420.0, "#ffb060", 0.06))) + J.s(scMist("mN", 560.0, 340.0, "#4a5a8a", 0.1)))

static func sceneKey():
	if J.t((VIEW.get("nobg") if VIEW is Dictionary else J.g(VIEW, "nobg"))):
		return ""
		pass
	if J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town"):
		return ("tower" if J.eq((L_UiIcons.ui.get("tab") if L_UiIcons.ui is Dictionary else J.g(L_UiIcons.ui, "tab")), "tower") else "town")
		pass
	if (J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "siege") or (J.t((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))) and J.t(J.g((L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run")), "siege")))):
		return "town"
		pass
	var r = (L_GameData.S.get("run") if L_GameData.S is Dictionary else J.g(L_GameData.S, "run"))
	var b = liveBoss()
	if ((b is Array or b is Dictionary or (b and b == b)) and J.t(J.gi(ARENAS, (b.get("base") if b is Dictionary else J.g(b, "base"))))):
		return ("b:" + J.s((b.get("base") if b is Dictionary else J.g(b, "base"))))
		pass
	if not (r is Array or r is Dictionary or (r and r == r)):
		return ""
		pass
	if J.t((r.get("tw") if r is Dictionary else J.g(r, "tw"))):
		return "tower"
		pass
	return ("rift" if J.t((r.get("rift") if r is Dictionary else J.g(r, "rift"))) else ("g" + J.s((r.get("di") if r is Dictionary else J.g(r, "di")))))

static func scene():
	var el = J.call_static("document", "getElementById", ["scene"])
	if not (el is Array or el is Dictionary or (el and el == el)):
		return null
		pass
	var k = sceneKey()
	var boss = J.mc_startsWith(k, "b:")
	var _f1 = func():
		return scCalm(scLift(J.mcall(ARENAS, J.key(J.mc_slice(k, 2.0)), [scRand((((float(k.size()) if k is Array else J.length_(k)) * 97.0) + J.mc_charCodeAt(k, 2.0)))]), 1.22))
	var _f2 = func():
		return scLift(J.mcall(BACKDROPS, J.key(k), []))
	var build_ = (_f1 if (boss is Array or boss is Dictionary or (boss and boss == boss)) else _f2)
	J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "toggle", ["arena", boss])
	var _t3 = (J.eq(J.typeof_(J.fv(L_GameCollection.cosOf)), "function") if J.t((k if J.t((not (boss is Array or boss is Dictionary or (boss and boss == boss)))) else (not (boss is Array or boss is Dictionary or (boss and boss == boss))))) else (k if J.t((not (boss is Array or boss is Dictionary or (boss and boss == boss)))) else (not (boss is Array or boss is Dictionary or (boss and boss == boss)))))
	var _t4 = (J.eq(L_GameCollection.cosOf("stage"), k) if (_t3 is Array or _t3 is Dictionary or (_t3 and _t3 == _t3)) else _t3)
	var night = ((not J.eq((L_GameData.S.get("mode") if L_GameData.S is Dictionary else J.g(L_GameData.S, "mode")), "town")) if (_t4 is Array or _t4 is Dictionary or (_t4 and _t4 == _t4)) else _t4)
	var ck = (((J.s(k) + ("|calm" if J.t((VIEW.get("calm") if VIEW is Dictionary else J.g(VIEW, "calm"))) else "")) + ("|night" if (night is Array or night is Dictionary or (night and night == night)) else "")) if (k is Array or k is Dictionary or (k and k == k)) else k)
	if (not J.eq(J.g((el.get("dataset") if el is Dictionary else J.g(el, "dataset")), "k"), ck)):
		J.sk((el.get("dataset") if el is Dictionary else J.g(el, "dataset")), "k", ck)
		if el is Dictionary: el["innerHTML"] = ((((((((("<svg viewBox=\"0 0 " + J.s(SC_W)) + " ") + J.s(SC_H)) + "\" preserveAspectRatio=\"xMidYMax slice\"><defs><filter id=\"scB\" x=\"-30%\" y=\"-200%\" width=\"160%\" height=\"500%\"><feGaussianBlur stdDeviation=\"34\"/></filter><filter id=\"scB2\" x=\"-50%\" y=\"-50%\" width=\"200%\" height=\"200%\"><feGaussianBlur stdDeviation=\"6\"/></filter><radialGradient id=\"scV\" cx=\"50%\" cy=\"48%\" r=\"75%\"><stop offset=\".58\" stop-color=\"#000\" stop-opacity=\"0\"/><stop offset=\"1\" stop-color=\"#000\" stop-opacity=\".62\"/></radialGradient></defs>") + J.s(J.fcall(build_, []))) + J.s(scCalm(scAtmos(k)))) + J.s((scNight(k) if (night is Array or night is Dictionary or (night and night == night)) else ""))) + "<rect width=\"1600\" height=\"900\" fill=\"url(#scV)\"/></svg>") if ((k is Array or k is Dictionary or (k and k == k)) and J.t((J.gi(ARENAS, J.mc_slice(k, 2.0)) if (boss is Array or boss is Dictionary or (boss and boss == boss)) else J.gi(BACKDROPS, k)))) else "")
		else: J.sk(el, "innerHTML", ((((((((("<svg viewBox=\"0 0 " + J.s(SC_W)) + " ") + J.s(SC_H)) + "\" preserveAspectRatio=\"xMidYMax slice\"><defs><filter id=\"scB\" x=\"-30%\" y=\"-200%\" width=\"160%\" height=\"500%\"><feGaussianBlur stdDeviation=\"34\"/></filter><filter id=\"scB2\" x=\"-50%\" y=\"-50%\" width=\"200%\" height=\"200%\"><feGaussianBlur stdDeviation=\"6\"/></filter><radialGradient id=\"scV\" cx=\"50%\" cy=\"48%\" r=\"75%\"><stop offset=\".58\" stop-color=\"#000\" stop-opacity=\"0\"/><stop offset=\"1\" stop-color=\"#000\" stop-opacity=\".62\"/></radialGradient></defs>") + J.s(J.fcall(build_, []))) + J.s(scCalm(scAtmos(k)))) + J.s((scNight(k) if (night is Array or night is Dictionary or (night and night == night)) else ""))) + "<rect width=\"1600\" height=\"900\" fill=\"url(#scV)\"/></svg>") if ((k is Array or k is Dictionary or (k and k == k)) and J.t((J.gi(ARENAS, J.mc_slice(k, 2.0)) if (boss is Array or boss is Dictionary or (boss and boss == boss)) else J.gi(BACKDROPS, k)))) else ""))
		pass
	J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "toggle", ["towerscene", (k is String and k == "tower")])
	J.mcall(J.g(J.g(J.builtin("document"), "body"), "classList"), "toggle", ["scened", (not not (k is Array or k is Dictionary or (k and k == k)))])
	J.mcall((el.get("classList") if el is Dictionary else J.g(el, "classList")), "toggle", ["on", (not not (k is Array or k is Dictionary or (k and k == k)))])

static func scLectern(x = null, base = null, k_in = null, lit = null):
	var k = [k_in]
	k[0] = (k[0] if J.t(k[0]) else 1.0)
	var _f1 = func(v = null):
		return J.mc_toFixed((J.n(v) * J.n(k[0])), 1.0)
	var w = _f1
	var _f2 = func(i = null):
		return (((((((((((((((((((((((("<path d=\"M" + J.s(J.fcall(w, [((-52.0) + (J.n(i) * 2.0))]))) + " ") + J.s(J.fcall(w, [((-147.0) + (J.n(i) * 3.0))]))) + "Q") + J.s(J.fcall(w, [(-28.0)]))) + " ") + J.s(J.fcall(w, [((-156.0) + (J.n(i) * 3.0))]))) + " ") + J.s(J.fcall(w, [(-6.0)]))) + " ") + J.s(J.fcall(w, [((-149.0) + (J.n(i) * 3.0))]))) + "M") + J.s(J.fcall(w, [6.0]))) + " ") + J.s(J.fcall(w, [((-149.0) + (J.n(i) * 3.0))]))) + "Q") + J.s(J.fcall(w, [28.0]))) + " ") + J.s(J.fcall(w, [((-156.0) + (J.n(i) * 3.0))]))) + " ") + J.s(J.fcall(w, [(52.0 - (J.n(i) * 2.0))]))) + " ") + J.s(J.fcall(w, [((-147.0) + (J.n(i) * 3.0))]))) + "\" stroke=\"#4a4234\" stroke-width=\".8\" fill=\"none\" opacity=\".6\"/>")
	return ((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((J.s((scGlow(x, (J.n(base) - (170.0 * J.n(k[0]))), (150.0 * J.n(k[0])), "#8fd46a", 0.22) if (lit is Array or lit is Dictionary or (lit and lit == lit)) else "")) + "<g transform=\"translate(") + J.s(x)) + " ") + J.s(base)) + ")\"><path d=\"M") + J.s(J.fcall(w, [(-46.0)]))) + " 0H") + J.s(J.fcall(w, [46.0]))) + "L") + J.s(J.fcall(w, [30.0]))) + " ") + J.s(J.fcall(w, [(-18.0)]))) + "H") + J.s(J.fcall(w, [(-30.0)]))) + "Z\" fill=\"#0d0b09\"/><path d=\"M") + J.s(J.fcall(w, [(-16.0)]))) + " ") + J.s(J.fcall(w, [(-18.0)]))) + "H") + J.s(J.fcall(w, [16.0]))) + "L") + J.s(J.fcall(w, [12.0]))) + " ") + J.s(J.fcall(w, [(-120.0)]))) + "H") + J.s(J.fcall(w, [(-12.0)]))) + "Z\" fill=\"#14110d\"/>") + "<path d=\"M") + J.s(J.fcall(w, [(-70.0)]))) + " ") + J.s(J.fcall(w, [(-128.0)]))) + "L") + J.s(J.fcall(w, [70.0]))) + " ") + J.s(J.fcall(w, [(-128.0)]))) + "L") + J.s(J.fcall(w, [56.0]))) + " ") + J.s(J.fcall(w, [(-146.0)]))) + "H") + J.s(J.fcall(w, [(-56.0)]))) + "Z\" fill=\"#1a1612\"/>") + "<path d=\"M") + J.s(J.fcall(w, [(-62.0)]))) + " ") + J.s(J.fcall(w, [(-146.0)]))) + "Q") + J.s(J.fcall(w, [(-30.0)]))) + " ") + J.s(J.fcall(w, [(-162.0)]))) + " 0 ") + J.s(J.fcall(w, [(-150.0)]))) + "Q") + J.s(J.fcall(w, [30.0]))) + " ") + J.s(J.fcall(w, [(-162.0)]))) + " ") + J.s(J.fcall(w, [62.0]))) + " ") + J.s(J.fcall(w, [(-146.0)]))) + "L") + J.s(J.fcall(w, [58.0]))) + " ") + J.s(J.fcall(w, [(-138.0)]))) + "Q") + J.s(J.fcall(w, [30.0]))) + " ") + J.s(J.fcall(w, [(-152.0)]))) + " 0 ") + J.s(J.fcall(w, [(-142.0)]))) + "Q") + J.s(J.fcall(w, [(-30.0)]))) + " ") + J.s(J.fcall(w, [(-152.0)]))) + " ") + J.s(J.fcall(w, [(-58.0)]))) + " ") + J.s(J.fcall(w, [(-138.0)]))) + "Z\" fill=\"") + ("#d8e8b8" if (lit is Array or lit is Dictionary or (lit and lit == lit)) else "#b8ad92")) + "\" opacity=\"") + J.s((0.95 if (lit is Array or lit is Dictionary or (lit and lit == lit)) else 0.8))) + "\"/>") + "<path d=\"M0 ") + J.s(J.fcall(w, [(-150.0)]))) + "V") + J.s(J.fcall(w, [(-142.0)]))) + "\" stroke=\"#3a3226\" stroke-width=\"") + J.s(J.fcall(w, [1.5]))) + "\"/>") + J.mc_join(J.mc_map([0.0, 1.0, 2.0, 3.0], _f2), "")) + "</g>")

static func scTitle():
	var r = scRand(1717.0)
	var _f1 = func(i = null):
		return (((((((("<path d=\"M" + J.s(((420.0 + (J.n(i) * 40.0)) + (J.n(J.fcall(r, [])) * 60.0)))) + " ") + J.s((650.0 + (J.n(i) * 28.0)))) + "h") + J.s((140.0 + (J.n(J.fcall(r, [])) * 200.0)))) + "\" stroke=\"#c8d8b8\" stroke-opacity=\"") + J.mc_toFixed((0.05 + (J.n(J.fcall(r, [])) * 0.07)), 2.0)) + "\" stroke-width=\"2\"/>")
	var o = ((((((((((((((((((((((((((((("<defs>" + J.s(scSky("skT", "#07090a", "#121816", "#1e2622"))) + "</defs>") + J.s(SC_DEFS)) + "<rect width=\"1600\" height=\"900\" fill=\"url(#skT)\"/>") + J.s(scStars(r, 120.0, 420.0))) + J.s(scGlow(1240.0, 140.0, 160.0, "#e8e0c8", 0.18))) + "<circle cx=\"1240\" cy=\"140\" r=\"44\" fill=\"#e6dec6\" opacity=\".8\"/><circle cx=\"1226\" cy=\"128\" r=\"9\" fill=\"#bdb49a\" opacity=\".5\"/>") + J.s(scRidge(scRand(171.0), 470.0, 110.0, 90.0, "#0e1210", 0.95))) + J.s(scGothic(800.0, 640.0, 380.0, 420.0, "#0b0d0c"))) + J.s(scGothic(800.0, 640.0, 300.0, 500.0, "#0d100e"))) + "<path d=\"M800 140V90M786 104H814\" stroke=\"#0d100e\" stroke-width=\"7\"/>") + J.s(scGothic(560.0, 640.0, 120.0, 240.0, "#0b0d0c"))) + J.s(scGothic(1040.0, 640.0, 120.0, 260.0, "#0b0d0c"))) + J.s(scWin(780.0, 330.0, 40.0, 90.0, 0.9))) + J.s(scWin(548.0, 470.0, 22.0, 56.0, 0.6))) + J.s(scWin(1030.0, 460.0, 22.0, 60.0, 0.7))) + J.s(scRuin(300.0, 640.0, 90.0, 150.0, "#0a0c0b"))) + J.s(scRuin(1290.0, 640.0, 80.0, 140.0, "#0a0c0b", 1.0))) + "<rect y=\"630\" width=\"1600\" height=\"270\" fill=\"#070908\"/>") + "<g opacity=\".18\" transform=\"translate(0 1270) scale(1 -1)\">") + J.s(scGothic(800.0, 640.0, 300.0, 500.0, "#3a4a40"))) + J.s(scWin(780.0, 330.0, 40.0, 90.0, 0.6))) + "</g>") + J.mc_join(J.mc_map([0.0, 1.0, 2.0, 3.0, 4.0, 5.0], _f1), "")) + J.s(scFog(640.0, 0.5, "#a8b8a0", 1300.0))) + J.s(scFog(720.0, 0.35, "#8a9a88", 1100.0, 1.0))) + "<path d=\"M690 712C720 690 880 690 910 712Z\" fill=\"#0b0a08\"/><path d=\"M640 714H960\" stroke=\"#1a1f1a\" stroke-width=\"3\"/>") + J.s(scLectern(800.0, 700.0, 1.25, true))) + J.s(scMotes(r, 26.0, "#8fd46a", 560.0, 860.0, "sc-amb")))
	return scCalm(o)

static func scEpilogue(k = null):
	var r = scRand((2525.0 if (k is String and k == "closed") else 2626.0))
	var dawn = (k is String and k == "closed")
	var o = (((J.s(SC_DEFS) + "<defs>") + J.s((scSky("skE", "#2a2420", "#7a5a3a", "#d8a868") if (dawn is Array or dawn is Dictionary or (dawn and dawn == dawn)) else scSky("skE", "#060708", "#101412", "#1a1f1c")))) + "</defs><rect width=\"1600\" height=\"900\" fill=\"url(#skE)\"/>")
	if (dawn is Array or dawn is Dictionary or (dawn and dawn == dawn)):
		var _f1 = func(i = null):
			return scArch((220.0 + (J.n(i) * 230.0)), (700.0 - (J.mod(i, 2.0) * 6.0)), 46.0, 70.0, "#151210")
		o = (J.s(o) + (((((((((J.s(scGlow(800.0, 520.0, 420.0, "#f0c080", 0.35)) + "<circle cx=\"800\" cy=\"540\" r=\"80\" fill=\"#f4d8a0\" opacity=\".85\"/>") + J.s(scRidge(scRand(251.0), 600.0, 90.0, 80.0, "#3a3028", 0.9))) + J.s(scRidge(scRand(252.0), 660.0, 70.0, 60.0, "#2a221c", 0.95))) + "<path d=\"M0 700Q400 670 800 690T1600 680V900H0Z\" fill=\"#1e1914\"/>") + J.mc_join(J.mc_map([0.0, 1.0, 2.0, 3.0, 4.0, 5.0], _f1), "")) + "<path d=\"M700 770h200v-30q-100-36-200 0Z\" fill=\"#2a241e\"/><path d=\"M748 738h104l-8-18h-88Z\" fill=\"#4a3a2a\"/><path d=\"M756 730h88\" stroke=\"#8a6a3e\" stroke-width=\"2.5\"/><path d=\"M800 720v-60M780 680h40\" stroke=\"#3a3026\" stroke-width=\"8\"/>") + J.s(scCrow(560.0, 380.0, 1.4, "#1a1410"))) + J.s(scCrow(620.0, 350.0, 1.0, "#1a1410"))) + J.s(scFog(720.0, 0.4, "#e8c8a0", 1200.0))))
		pass
	else:
		var _f2 = func(i_1 = null):
			var x = (800.0 + ((1.0 if J.t(J.mod(i_1, 2.0)) else (-1.0)) * (80.0 + (J.n(i_1) * 90.0))))
			var y = (640.0 - (J.n(i_1) * 6.0))
			var s = (1.0 - (J.n(i_1) * 0.09))
			return (((((((((J.s(J.add(scArch(x, y, (40.0 * J.n(s)), (62.0 * J.n(s)), "#0c0e0c"), scGlow(x, (J.n(y) - (30.0 * J.n(s))), (50.0 * J.n(s)), "#ff9a40", 0.2))) + "<rect x=\"") + J.s((J.n(x) - (8.0 * J.n(s))))) + "\" y=\"") + J.s((J.n(y) - (40.0 * J.n(s))))) + "\" width=\"") + J.s((16.0 * J.n(s)))) + "\" height=\"") + J.s((26.0 * J.n(s)))) + "\" fill=\"#e8a050\" opacity=\".55\"/>")
		o = (J.s(o) + ((((((J.s(J.add(scStars(r, 140.0, 520.0), scGlow(300.0, 160.0, 120.0, "#e8e0c8", 0.12))) + "<circle cx=\"300\" cy=\"160\" r=\"30\" fill=\"#e0d8c0\" opacity=\".7\"/>") + J.s(scRidge(scRand(261.0), 560.0, 110.0, 90.0, "#0d100e", 0.95))) + "<path d=\"M0 640Q400 600 800 630T1600 610V900H0Z\" fill=\"#0a0c0b\"/><path d=\"M800 900L760 640H840Z\" fill=\"#14120e\" opacity=\".9\"/>") + J.mc_join(J.mc_map([0.0, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0], _f2), "")) + J.s(scLectern(800.0, 790.0, 1.0, true))) + J.s(scMotes(r, 30.0, "#8fd46a", 560.0, 800.0, "sc-amb"))))
		pass
	return scCalm(o)

static func scVillage():
	var r = scRand(31.0)
	var o = (((((((("<defs>" + J.s(scSky("skV", "#0e0d0a", "#2a2218", "#433322"))) + "</defs><rect width=\"1600\" height=\"400\" fill=\"url(#skV)\"/>") + J.s(scStars(r, 46.0, 200.0))) + J.s(scGlow(1330.0, 90.0, 110.0, "#e0d6b8", 0.2))) + "<circle cx=\"1330\" cy=\"90\" r=\"34\" fill=\"#d8cfb2\" opacity=\".66\"/><circle cx=\"1320\" cy=\"82\" r=\"7\" fill=\"#b0a68a\" opacity=\".45\"/>") + J.s(scRidge(scRand(131.0), 268.0, 90.0, 80.0, "#1e1913", 0.9))) + J.s(scRuin(160.0, 300.0, 70.0, 100.0, "#1a1511"))) + "<path d=\"M0 300Q300 270 640 290T1240 284T1600 276V400H0Z\" fill=\"#251f17\"/>")
	for _it1 in J.iter([[40.0, 56.0, 38.0, 0.8], [110.0, 44.0, 30.0, 0.0], [330.0, 50.0, 34.0, 0.6], [600.0, 42.0, 28.0, 0.0], [905.0, 54.0, 36.0, 0.9], [1130.0, 46.0, 32.0, 0.0], [1460.0, 58.0, 40.0, 0.7], [1530.0, 42.0, 28.0, 0.0]]):
		var x = (_it1[0] if _it1 is Array and _it1.size() > 0 else J.gi(_it1, 0.0))
		var w = (_it1[1] if _it1 is Array and _it1.size() > 1 else J.gi(_it1, 1.0))
		var h = (_it1[2] if _it1 is Array and _it1.size() > 2 else J.gi(_it1, 2.0))
		var l = (_it1[3] if _it1 is Array and _it1.size() > 3 else J.gi(_it1, 3.0))
		o = J.add(o, scHouse(x, 312.0, w, h, "#14110d", l, r))
		pass
	var _f2 = func(_u = null, i = null):
		return (((("<path d=\"M" + J.s(((J.n(i) * 20.0) + 6.0))) + " 330V") + J.s((318.0 + (J.mod(i, 3.0) * 2.0)))) + "\"/>")
	o = (J.s(o) + (((((((((("<g fill=\"#100d0a\"><path d=\"M1236 316V262L1262 240L1288 262V316Z\"/><path d=\"M1252 246V210L1262 192L1272 210V246Z\"/><path d=\"M1260 192V178H1264V192ZM1255 184H1269V187H1255Z\"/></g>" + J.s(scWin(1257.0, 276.0, 10.0, 18.0, 0.8))) + J.s(scTree(r, 1390.0, 330.0, 150.0, "#0c0a08"))) + J.s(scTree(r, 520.0, 330.0, 110.0, "#0d0b09"))) + J.s(scCrow(1400.0, 214.0, 1.0))) + "<path d=\"M0 330H1600\" stroke=\"#0e0c09\" stroke-width=\"4\"/><g stroke=\"#0e0c09\" stroke-width=\"2.5\">") + J.mc_join(J.call_static("Array", "from", [{"length": 80.0}, _f2]), "")) + "</g>") + "<path d=\"M0 330H1600V400H0Z\" fill=\"#14110d\"/>") + J.s(scFog(338.0, 0.22, "#b8ac90"))) + J.s(scMist("mV", 250.0, 110.0, "#8a7a5c", 0.12))))
	return o

static func scThumbs():
	if (scThumbsOn is Array or scThumbsOn is Dictionary or (scThumbsOn and scThumbsOn == scThumbsOn)):
		return null
		pass
	scThumbsOn = true
	var _xs1 = J.exc_save()
	var _f2 = func(b = null, h = null):
		return (("url(\"data:image/svg+xml," + J.uri_enc((((("<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 1600 " + J.s(h)) + "\" preserveAspectRatio=\"xMidYMid slice\"><defs><filter id=\"scB\" x=\"-30%\" y=\"-200%\" width=\"160%\" height=\"500%\"><feGaussianBlur stdDeviation=\"34\"/></filter><filter id=\"scB2\" x=\"-50%\" y=\"-50%\" width=\"200%\" height=\"200%\"><feGaussianBlur stdDeviation=\"6\"/></filter></defs>") + J.s(scLift(J.mc_replace(b, J.re(" class=\"sc-[^\"]*\"", "g"), "")))) + "</svg>"))) + "\")")
	var img = _f2
	pass
	if J.exc == null:
		var css = ((".gs-vil{background-image:" + J.s(J.fcall(img, [scVillage(), 400.0]))) + "}")
		pass
		if J.exc == null:
			var i = 0.0
			var _first3 = true
			while true:
				if not _first3:
					i = J.n(i) + 1.0
					pass
				_first3 = false
				if not (J.lt(i, (float(L_GameData.DUNGEONS.size()) if L_GameData.DUNGEONS is Array else J.length_(L_GameData.DUNGEONS)))):
					break
				if J.t(J.gi(BACKDROPS, ("g" + J.s(i)))):
					css = (J.s(css) + ((((".gs-g" + J.s(i)) + "{background-image:") + J.s(J.fcall(img, [J.mcall(BACKDROPS, J.key(("g" + J.s(i))), []), 900.0]))) + "}"))
					pass
				pass
			pass
			if J.exc == null:
				var st = J.call_static("document", "createElement", ["style"])
				pass
				if J.exc == null:
					if st is Dictionary: st["id"] = "sc-thumbs"
					else: J.sk(st, "id", "sc-thumbs")
					pass
					if J.exc == null:
						if st is Dictionary: st["textContent"] = css
						else: J.sk(st, "textContent", css)
						pass
						if J.exc == null:
							J.mcall(J.g(J.builtin("document"), "head"), "appendChild", [st])
							pass
	if J.exc != null:
		var e = J.exc_take()
		pass
	J.exc_restore(_xs1)

static func vbIcon(k = null, lv = null):
	var V = J.gi(VB_SHAPE, k)
	if not (V is Array or V is Dictionary or (V and V == V)):
		return ""
		pass
	if not (lv is Array or lv is Dictionary or (lv and lv == lv)):
		return (("<svg viewBox=\"0 0 100 90\" aria-hidden=\"true\" class=\"vb-svg ruin\"><path d=\"" + J.s((V.get("d") if V is Dictionary else J.g(V, "d")))) + "\" fill=\"#0c0a08\" fill-opacity=\".55\" stroke=\"#8a7a62\" stroke-opacity=\".55\" stroke-width=\"1.4\" stroke-dasharray=\"4 3\"/><path d=\"M14 86L20 80L28 84L36 79L44 86ZM60 86L66 81L74 83L80 78L88 86Z\" fill=\"#2a241c\"/></svg>")
		pass
	var fire = ("#7ab8ff" if (k is String and k == "altar") else "#ffae52")
	return ((((((((((((((((((("<svg viewBox=\"0 0 100 90\" aria-hidden=\"true\" class=\"vb-svg\"><ellipse cx=\"50\" cy=\"70\" rx=\"" + J.s((30.0 + (J.n(lv) * 6.0)))) + "\" ry=\"22\" fill=\"") + J.s(fire)) + "\" opacity=\"") + J.mc_toFixed((0.06 + (J.n(lv) * 0.04)), 2.0)) + "\"/><path d=\"") + J.s((V.get("d") if V is Dictionary else J.g(V, "d")))) + "\" fill=\"#17130f\" stroke=\"#000\" stroke-width=\"1\"/><path d=\"") + J.s((V.get("dim") if V is Dictionary else J.g(V, "dim")))) + "\" stroke=\"#3a3127\" stroke-width=\"2\" fill=\"none\"/>") + "<path class=\"vb-lit\" d=\"") + J.s((V.get("lit") if V is Dictionary else J.g(V, "lit")))) + "\" fill=\"") + J.s(fire)) + "\" opacity=\"") + J.mc_toFixed((0.45 + (J.n(lv) * 0.15)), 2.0)) + "\"/>") + ("<path d=\"M68 10C62 2 74-2 68-8\" stroke=\"#a89c84\" stroke-opacity=\".35\" stroke-width=\"4\" fill=\"none\" stroke-linecap=\"round\"/>" if (k is String and k == "forge") else "")) + "</svg>")

static func fxLight():
	var _t10 = J.eq((VIEW.get("fx") if VIEW is Dictionary else J.g(VIEW, "fx")), "light")
	if not (_t10 is Array or _t10 is Dictionary or (_t10 and _t10 == _t10)):
		var _t15 = J.eq((VIEW.get("fx") if VIEW is Dictionary else J.g(VIEW, "fx")), "auto")
		if _t15:
			var _t17 = J.le((J.g(J.builtin("window"), "innerWidth") if J.t(J.g(J.builtin("window"), "innerWidth")) else 1200.0), 540.0)
			var _t18 = _t17
			if not _t18:
				var _t19 = (J.g(J.builtin("navigator"), "hardwareConcurrency") if (not J.eq(J.typeof_global("navigator"), "undefined")) else (not J.eq(J.typeof_global("navigator"), "undefined")))
				_t18 = J.le((_t19 if (_t19 is Array or _t19 is Dictionary or (_t19 and _t19 == _t19)) else 8.0), 4.0)
			_t15 = _t18
		_t10 = _t15
	return _t10

static func foldBtn(k = null):
	return ((((((((("<button class=\"fold\" data-a=\"fold\" data-k=\"" + J.s(k)) + "\" aria-expanded=\"") + J.s((not J.t(J.gi((VIEW.get("fold") if VIEW is Dictionary else J.g(VIEW, "fold")), k))))) + "\" aria-label=\"") + ("Show " if J.t(J.gi((VIEW.get("fold") if VIEW is Dictionary else J.g(VIEW, "fold")), k)) else "Hide ")) + J.s(J.gi(FOLD_NAME, k))) + "\">") + ("&#9662;" if J.t(J.gi((VIEW.get("fold") if VIEW is Dictionary else J.g(VIEW, "fold")), k)) else "&#9652;")) + "</button>")

static func foldCls(k = null):
	return (" folded" if J.t(J.gi((VIEW.get("fold") if VIEW is Dictionary else J.g(VIEW, "fold")), k)) else "")

static var _RE0 = J.re("d=\"([^\"]+)\"", "")
