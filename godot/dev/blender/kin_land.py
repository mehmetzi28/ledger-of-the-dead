"""Siblings of the pieces out of doors: graves, trees, stones and weeds, the valley's houses, the town's wall and the
camps. Each keeps the footing, front and scale of the piece it is named after (KayKit.KIN)."""
import math
from mathutils import Vector, Matrix
from kit import *
from town import barrel, crate, R, arch, walls, slates, chimney, door, pane, stones, timber, done as _town
from rooms import loop, turned, candle
from sets import chain, done as _set
from nature import done as _wild, around, limb, roots, blade, boulder


def plinth(w, d, h=.2):
    box("stone2", w, d, h, T(), .05, .015, .96)


def lines(ws, z, y):
    for i, w in enumerate(ws):
        box("void", w, .03, .035, T(rnd.uniform(-.02, .02), y, z - i * .12), 0)


def more_graves(out):
    fin = lambda n, moss=.9: finish(n, out + "/" + n + ".glb", moss=moss, seed=len(n) * 1.7, sink=0)
    reset(1701)   # a headstone cloven from the top, an iron staple holding it
    plinth(1.7, .9)
    for x in (-1, 1):
        pts = [(x * .03, .15), (x * .58, .15), (x * .6, 1.3), (x * .36, 1.72), (x * .1, 1.86), (x * .05, 1.3), (x * .09, .9)]
        prism("stone", pts if x > 0 else pts[::-1], -.16, .17, T(ry=x * .05), .04, .012)
    box("rust", .5, .05, .07, T(0, -.18, 1.12), .01)
    lines((.36, .3), .62, -.175)
    fin("grave_cloven")
    reset(1702)   # winged death's head on a square-shouldered slab
    plinth(1.65, .9)
    prism("stone", [(-.6, .15), (.6, .15), (.62, 1.25), (.46, 1.3), (.4, 1.62), (0, 1.82), (-.4, 1.62), (-.46, 1.3), (-.62, 1.25)], -.16, .17, T(rx=-.05), .045, .012)
    skull(T(0, -.12, 1.12), "pale", .42, False, 1)
    for x in (-1, 1):
        for k in range(3):
            prism("pale", [(x * .16, 1.34 - k * .08), (x * (.56 - k * .08), 1.42 - k * .13), (x * (.5 - k * .08), 1.3 - k * .13), (x * .16, 1.26 - k * .08)], -.2, -.15, None, 0)
    lines((.7, .55, .62, .3), .9, -.17)
    fin("grave_winged")
    reset(1703)   # a table tomb on four legs, its slab cracked
    box("stone2", 1.5, 1.9, .14, T(), .04, .012)
    for x in (-1, 1):
        for y in (-1, 1):
            box("stone", .2, .2, .62, T(x * .5, y * .68, .12), .025, .01, .85)
    box("stone2", 1.4, .98, .15, T(0, -.52, .73, rx=.03), .03, .012)
    box("stone2", 1.4, .88, .15, T(.03, .47, .72, rx=-.04, rz=.03), .03, .012)
    skull(T(-.3, .1, .87, rz=.4), "bone2", .3, True, 1)
    for x in (.3, .42):
        tube("bone", [(x, -.6, .85), (x, -.6, 1.02 + x * .2)], .045, 5)
    fin("grave_table")
    reset(1704)   # an angel with a broken wing, her face in her hands
    box("stone2", 1.4, 1.1, .2, T(), .05, .015)
    box("stone", 1.05, .8, .55, T(0, 0, .19), .045, .012, .93)
    lines((.55, .4), .55, -.4)
    N = 12
    rings("pale", [[Vector(((r + (f if i % 2 else -f * .6)) * math.cos(i * math.tau / N), y + (r * .85 + (f if i % 2 else -f * .6)) * math.sin(i * math.tau / N), z)) for i in range(N)] for z, r, f, y in ((.74, .34, .05, 0), (1.05, .25, .04, 0), (1.35, .2, .02, 0), (1.6, .24, 0, -.04), (1.75, .13, 0, -.08))], None, 0, .006)
    ball("pale", .15, T(0, -.16, 1.87), 1, (1, 1.05, 1.15), .006)
    for x in (-1, 1):
        tube("pale", [(x * .22, -.06, 1.62), (x * .27, -.24, 1.45), (x * .05, -.3, 1.8)], [.07, .06, .045], 5)
        n = 5 if x < 0 else 2
        for k in range(n):
            a = .25 + k * .3
            prism("stone", [(x * .06, 1.55), (x * (.06 + .95 * math.sin(a)), 1.5 + .85 * math.cos(a)), (x * (.06 + .85 * math.sin(a + .22)), 1.45 + .75 * math.cos(a + .22))], .14, .2 + .01 * k, None, 0, .008)
    fin("grave_angel", .7)
    reset(1705)   # a low coped ledger stone sunk at one end
    M = T(0, 0, -.05, rx=.05, ry=.04)
    box("stone2", 1.15, 2.0, .24, M, .05, .012)
    prism("stone", [(-.46, .22), (.46, .22), (.3, .42), (-.3, .42)], -.92, .92, M, .03, .01)
    box("pale", .1, 1.4, .06, M @ T(0, 0, .41), .012)
    box("pale", .5, .1, .06, M @ T(0, .35, .41), .012)
    prism("stone", arch(.8, .55, .95, 4, .1), 1.0, 1.18, None, .04, .012)
    fin("grave_ledger")
    reset(1706)   # a wheel-head cross, short and thick, knotwork worn to rings
    plinth(1.3, .85)
    prism("stone", [(-.22, .15), (.22, .15), (.17, 1.0), (-.17, 1.0)], -.14, .15, None, .035, .01)
    turned("stone", [(-.13, .5), (.13, .5)], 12, T(0, .01, 1.35, rx=R))
    for k in range(4):
        a = k * R + R / 2
        turned("void", [(-.145, .09), (.145, .09)], 6, T(.27 * math.cos(a), .01, 1.35 + .27 * math.sin(a), rx=R))
    turned("pale", [(0, .13), (.05, .1)], 8, T(0, -.12, 1.35, rx=R))
    for k in range(3):
        turned("pale", [(0, .08), (.02, .08)], 7, T(0, -.13, .4 + k * .2, rx=R))
    fin("cross_wheel")
    reset(1707)   # an iron cross with scrolled ends, leaning on a cairn
    L = T(0, 0, 0, ry=-.12, rx=-.06)
    box("rust", .09, .06, 1.75, L, .01)
    box("rust", .95, .06, .09, L @ T(0, 0, 1.22), .01)
    for x, z in ((-.5, 1.265), (.5, 1.265), (0, 1.8)):
        turned("iron", [(-.025, .1), (.025, .1)], 7, L @ T(x, 0, z, rx=R))
    for k in range(4):
        a = k * R + R / 2
        tube("iron", [(.05 * math.cos(a), 0, 1.26 + .05 * math.sin(a)), (.26 * math.cos(a), 0, 1.26 + .26 * math.sin(a))], [.025, .008], 4, L)
    for k in range(9):
        ball("stone2" if k % 2 else "stone", .2, T(.3 * math.cos(k * .7), .26 * math.sin(k * .7), .06 + .1 * (k % 2), rz=k), 1, (1.1, .9, .7), .025)
    fin("cross_iron", .5)
    reset(1708)   # a stake with a helm and shield for one who fell far from home
    ball("earth", .55, T(0, .1, 0), 1, (1.0, 1.4, .3), .03)
    tube("wood", [(0, 0, 0), (.04, 0, 1.55)], .06, 5, None, .01)
    turned("rust", [(0, .2), (.12, .21), (.26, .17), (.34, .06)], 8, T(.04, 0, 1.45, ry=.15))
    box("void", .24, .03, .04, T(.04, -.2, 1.56), 0)
    M = T(-.05, -.2, .55, rx=-.22)
    prism("wood", [(-.3, .5), (.3, .5), (.28, .1), (0, -.35), (-.28, .1)], -.03, .03, M, .012)
    box("rust", .07, .03, .75, M @ T(0, -.04, -.28), 0)
    box("rust", .54, .03, .07, M @ T(0, -.04, .2), 0)
    for k in range(5):
        ball("stone2", .1, T(.45 * math.cos(k * 1.3), .1 + .55 * math.sin(k * 1.3), .02), 1, (1, 1, .7), .02)
    fin("grave_soldier", .35)
    for i, name in enumerate(("urn_draped", "urn_tall")):
        reset(1709 + i)
        prof = (((0, .32), (.1, .32), (.16, .2), (.3, .22), (.55, .42), (.85, .44), (1.0, .3), (1.1, .32)), ((0, .28), (.1, .28), (.2, .12), (.4, .14), (.8, .34), (1.15, .3), (1.35, .15), (1.5, .24), (1.56, .24)))[i]
        turned("stone", prof, 9, None, .005)
        if i == 0:
            rings("pale", [loop(r, z, 9, 0, 0, None, .2) for z, r in ((.62, .5), (.8, .47), (1.05, .36), (1.25, .28), (1.38, .1))], None, 0, .035)
        else:
            turned("void", [(1.55, .18), (1.565, .18)], 8)
            for k in range(4):
                tube("bark", [around(k * 1.6, .08, 1.5), around(k * 1.6 + .3, .26, 1.8), around(k * 1.6 + .5, .34, 1.7)], [.02, .014, .004], 3)
            for x in (-1, 1):
                tube("stone2", [(x * .28, 0, .7), (x * .5, 0, 1.05), (x * .22, 0, 1.4)], .04, 4)
        fin(name, .6)
    reset(1711)   # a mausoleum of the low sort: a stone hut half in the ground, its slab door ajar
    box("stone2", 3.3, 4.6, .3, T(), .07, .02)
    walls(2.5, 3.9, 1.7, T(0, .1, .28), .95, "stone", long=.7, course=.42)
    for k in range(4):
        w = 1.55 - k * .36
        box("stone2" if k % 2 else "stone", w * 2, 4.3 - k * .35, .26, T(0, .1, 1.98 + k * .25), .05, .015)
    prism("stone2", [(-.75, .28), (.75, .28), (.6, 1.8), (-.6, 1.8)], -2.1, -1.8, None, .04, .01)
    prism("void", [(-.48, .3), (.48, .3), (.4, 1.55), (-.4, 1.55)], -2.13, -2.0, None, 0)
    prism("stone", [(-.5, 0), (.5, 0), (.42, 1.3), (-.42, 1.3)], -.08, .08, T(.45, -2.35, .28, rz=.7), .03, .012)
    skull(T(0, -2.0, 2.0), "pale", .6, False, 1)
    for x in (-1, 1):
        turned("stone", [(0, .22), (.1, .15), (.4, .25), (.62, .16), (.7, .2)], 7, T(x * 1.2, -2.0, .28))
        tube("bark", [(x * 1.35, 1.0, .1), (x * 1.32, .6, 1.2), (x * 1.0, .3, 2.1), (x * .4, .1, 2.6)], [.09, .07, .05, .01], 4)
    finish("vault_sunk", out + "/vault_sunk.glb", moss=.95, seed=41, sink=0, dist=1.6)


def more_trees(out):
    fin = lambda n, light=None, **k: _wild(n, out, light, moss=k.pop("moss", .35), **k)
    # two more firs, by the same hand as nature.firs: a tiered old one with a dead crown, a leaning young one
    for i, (name, h, w, n, dead, lean) in enumerate((("fir_old", 5.0, 1.5, 7, .72, .1), ("fir_young", 3.2, .85, 6, 2, .5))):
        reset(1721 + i)
        at = lambda z: Vector((lean * (z / h) ** 2, 0, 0))
        tube("bark", [at(z) + Vector((0, 0, z)) for z in (0, h * .3, h * .7, h)], [.19, .14, .08, .012], 6, None, .015)
        roots(.17, 5, "bark", .5)
        for k in range(n):
            t = k / (n - 1)
            z = h * (.16 + .74 * t)
            r = w * (1 - t) ** .75 + .14
            c = at(z)
            if t > dead:   # the crown is dead: bare spars
                for q in range(4):
                    tube("bark", [c + Vector((0, 0, z)), c + around(q * 1.6 + k, r * .8, z - .1)], [.03, .005], 3)
                continue
            m = 8
            a0 = rnd.uniform(0, 6)
            for tier, (rr, zz, col) in enumerate(((r, z, "fir2"), (r * .72, z + h / n * .32, "fir"))):   # two skirts of boughs to a tier
                bm = bmesh.new()
                top = bm.verts.new(c + Vector((0, 0, zz + h / n * .75)))
                low = bm.verts.new(c + Vector((0, 0, zz)))
                rim = []
                for q in range(m * 2):
                    a = a0 + q * math.pi / m + tier * .2
                    d = rr * (rnd.uniform(.88, 1.12) if q % 2 else rnd.uniform(.5, .62))
                    rim.append(bm.verts.new(c + around(a, d, zz - d * .3)))
                for q in range(m * 2):
                    bm.faces.new((top, rim[q], rim[(q + 1) % (m * 2)]))
                    bm.faces.new((low, rim[(q + 1) % (m * 2)], rim[q]))
                add(bm, col)
        fin(name, moss=0, dist=.7)
    reset(1723)   # a stem snapped by the wind, its top hanging
    roots(.3, 6, "bark", .8)
    tube("bark", [(0, 0, 0), (.03, 0, 1.0), (.0, .03, 2.0)], [.3, .24, .2], 7, None, .02)
    for k in range(6):
        a = k * 1.05
        tube("page" if k % 2 else "bark2", [around(a, .13, 1.9), around(a, .15, 2.15 + .2 * (k % 3))], [.07, .005], 3)
    tube("bark", [(.1, 0, 2.05), (.75, .1, 1.75), (1.5, .15, .7), (1.85, .2, .1)], [.17, .15, .11, .05], 6, None, .015)
    for k in range(4):
        p = Vector((.75 + k * .3, .12, 1.6 - k * .38))
        limb(p, Vector((.3, (-1) ** k, .3)), .7, .06, 0, "bark", .4, 4)
    limb(Vector((0, 0, 1.3)), Vector((-1, .2, .6)), .9, .08, 1, "bark", .4, 4)
    fin("tree_snapped")
    reset(1724)   # a willow without leaves: a thick bole, long hanging withes
    roots(.38, 6, "bark2", 1.0)
    tube("bark2", [(0, 0, 0), (.08, 0, .8), (-.02, 0, 1.6)], [.42, .34, .36], 8, None, .03)
    for k in range(8):
        a = k * math.tau / 8 + rnd.uniform(-.2, .2)
        q = rnd.uniform(.9, 1.25)
        top = around(a, q * .7, 2.7 + rnd.uniform(-.15, .3))
        tube("bark2", [(0, 0, 1.5), around(a, .35, 2.2), top, around(a, q, 2.5)], [.14, .1, .06, .03], 5)
        for w in range(4):
            b = a + (w - 1.5) * .2
            p = around(b, q * (.65 + .13 * w), 2.55 + .06 * w)
            tube("grass2" if w % 2 else "bark", [p, p + around(b, .16, -.7), p + around(b, .1, -rnd.uniform(1.2, 1.9))], [.022, .016, .003], 3)
    fin("tree_willow")
    reset(1725)   # an oak ringed with offerings: a broad dead crown, rags and little bones tied in it
    roots(.42, 7, "bark", 1.2)
    tube("bark", [(0, 0, 0), (0, .03, .8), (.05, 0, 1.4)], [.46, .36, .4], 8, None, .03)
    tips = []
    for k in range(5):
        a = k * math.tau / 5 + .4
        limb(Vector((0, 0, 1.25)), around(a, 1, .65), 1.25, .19, 2, "bark", .35, 5, tips)
    for i, p in enumerate(tips[::3]):
        g = rnd.uniform(.25, .5)
        tube("string", [p, p - Vector((0, 0, g))], .01, 3)
        if i % 2:
            box("cloth" if i % 4 == 1 else "canvas", .09, .015, .28, Matrix.Translation(p - Vector((0, 0, g + .26))), 0, .012)
        else:
            tube("bone", [p - Vector((.08, 0, g)), p - Vector((-.08, 0, g + .03))], .02, 4)
    for x in (-.5, .1, .55):
        candle(T(x, -.55, 0), .22, .05)
    fin("tree_offering", "window")
    reset(1726)   # a trunk long down, hollow, ferns along it
    tube("bark2", [(-1.3, .1, .3), (-.3, 0, .28), (.6, .05, .25), (1.4, -.05, .2)], [.34, .3, .25, .17], 8, None, .025)
    turned("void", [(0, .24), (.03, .24)], 8, T(-1.33, .1, .3, ry=-R))
    for k in range(7):
        a = k * .9
        tube("bark2", [(-1.25, .1 + .2 * math.cos(a), .3 + .2 * math.sin(a)), (-1.55, .1 + .5 * math.cos(a), max(.0, .3 + .5 * math.sin(a)))], [.08, .01], 4)
    for x, s in ((-.2, 1), (.7, -1)):
        limb(Vector((x, 0, .4)), Vector((.4, s * .5, 1)), .6, .07, 0, "bark2", .4, 4)
    for k in range(5):
        turned("cap", [(0, .03), (.02, .13), (.05, .06)], 6, T(-.8 + k * .28, -.26, .22 + .06 * (k % 2)))
    for x in (-.5, .3, 1.0):
        for k in range(4):
            blade("fern", Vector((x, .3, 0)), k * 1.6, .35, .05, .25)
    fin("log_hollow", moss=.6)


def more_growth(out):
    fin = lambda n, light=None, **k: _wild(n, out, light, moss=k.pop("moss", 0), dist=.25, **k)
    reset(1731)   # grass flattened to one side by the wind
    for k in range(9):
        blade("grass" if k % 3 else "grass2", around(k * 2.4, .03 * k), rnd.uniform(-.5, .5), rnd.uniform(.25, .42), .028, rnd.uniform(.25, .4))
    fin("grass_bent")
    reset(1732)   # a tussock in seed
    for k in range(8):
        blade("grass", around(k * .8, .06), k * .8, .28, .032, .2)
    for k in range(4):
        p = around(k * 1.6, .05)
        e = p + around(k * 1.6, .12, .55 + .08 * k)
        tube("grass2", [p, e], [.012, .008], 3)
        tube("thatch", [e, e + around(k * 1.6, .05, .14)], [.03, .006], 4)
    fin("grass_seed")
    reset(1733)   # dead bracken
    for k in range(9):
        a = k * math.tau / 9 + rnd.uniform(-.2, .2)
        s = around(a + R, .7)
        P = [around(a, q, z) for q, z in ((.03, 0), (.2, .24 + .1 * (k % 3)), (.42, .2 + .08 * (k % 3)), (.6, .02))]
        rings("grass2" if k % 3 == 0 else "leaf", [[p + s * w, p + Vector((0, 0, .03)), p - s * w, p - Vector((0, 0, .015))] for p, w in zip(P, (.02, .09, .075, .006))])
    fin("fern_dead")
    reset(1734)   # corpse caps: tall pale bells
    for x, y, h, r in ((0, 0, .42, .09), (.12, .06, .3, .07), (-.1, .1, .24, .06), (.03, -.12, .18, .05), (-.13, -.06, .33, .07)):
        tube("page", [(x, y, 0), (x * 1.2, y, h)], [r * .3, r * .2], 5)
        turned("pale", [(h - r * 1.1, r * 1.05), (h - r * .4, r), (h + r * .5, r * .55), (h + r * .8, r * .1)], 7, T(x * 1.2, y))
    fin("toadstools_pale")
    reset(1735)   # a bramble creeping flat
    for k in range(8):
        a = k * .8
        P = [around(a, .05), around(a + .2, .3, rnd.uniform(.2, .35)), around(a + .5, .62, .12), around(a + .7, .8, .0)]
        tube("bark", P, [.025, .022, .016, .005], 3)
        for q in (1, 2):
            ball("leaf" if (k + q) % 3 else "fir", .1, Matrix.Translation(P[q]), 0, (1.3, 1, .5), .02)
    fin("thorn_creeping")
    reset(1736)   # a rose gone wild on its own dead wood
    for k in range(6):
        limb(Vector((0, 0, 0)), around(k * 1.05, .5, 1), .55, .035, 1, "bark", .5, 4)
    for k in range(8):
        a, q = k * 2.4, .18 + .04 * k
        ball("fir2", .11, Matrix.Translation(around(a, q, .42 + .05 * (k % 3))), 0, (1.2, 1, .7), .02)
        if k % 2:
            ball("wine", .05, Matrix.Translation(around(a, q + .06, .52 + .05 * (k % 3))), 0)
    fin("thorn_rose")
    for i, (name, parts_) in enumerate((("boulder_stack", ((0, 0, .1, .48, (1.1, .95, .6)), (.05, .02, .48, .36, (1.05, .9, .6)), (-.03, .0, .78, .24, (1.1, 1, .55)))), ("boulder_moss", ((0, 0, .12, .5, (1.2, 1, .7)), (.52, .15, .08, .3, (1, 1, .7)), (-.45, -.3, .05, .24, (1, .9, .8)))), ("boulder_shard", ((0, 0, .3, .5, (.5, .35, 1.4)), (.35, .1, .15, .36, (.55, .4, 1.1)), (-.3, .08, .08, .3, (.6, .5, .9)))))):
        reset(1741 + i)
        for x, y, z, r, s in parts_:
            boulder(r, s, 7, "stone2" if z > .2 else "stone", T(x, y, z, rz=x * 5, ry=x * .4))
        for k in range(4):
            boulder(.09, (1, 1, .8), 3, "stone", Matrix.Translation(around(k * 1.7 + i, .58, .03)))
        fin(name, moss=(.4, 1.0, .4)[i], gain=1.35)
    for i, name in enumerate(("rocks_flat", "rocks_split", "rocks_ring")):   # small stones, the size of rooms' `rocks`
        reset(1744 + i)
        if i == 0:
            for k in range(4):
                box("stone" if k % 2 else "stone2", .42 - k * .07, .34 - k * .05, .08, T(.03 * k, .02 * (-1) ** k, k * .075, rz=k * .7, rx=.05), .02, .02)
        elif i == 1:
            boulder(.24, (.6, 1, 1.2), 6, "stone2", T(-.12, 0, .08, ry=-.2))
            boulder(.22, (.55, 1, 1.0), 6, "stone", T(.14, .03, .06, ry=.3))
        else:
            for k in range(7):
                boulder(.09, (1, .9, .9), 4, "stone" if k % 2 else "stone2", Matrix.Translation(around(k * .9, .24, .04)))
            turned("soot", [(0, .2), (.02, .15)], 7)
        fin(name, moss=.7, gain=1.4)
    for i, name in enumerate(("stump_rotten", "stump_axe", "stump_shrine")):
        reset(1751 + i)
        turned("beam", [(0, .25), (.08, .19), (.24 if i else .16, .16), (.26 if i else .2, .15)], 9, None, .014)
        for k in range(6):
            tube("beam", [around(k * 1.05, .14, .1), around(k * 1.05, .28)], [.05, .012], 4)
        if i == 0:
            for k in range(6):
                tube("beam", [around(k * 1.05, .13, .15), around(k * 1.05, .14, .28 + .12 * (k % 3))], [.045, .006], 3)
            turned("void", [(.19, .1), (.205, .1)], 7)
            for k in range(3):
                turned("cap", [(0, .02), (.015, .07), (.035, .035)], 6, Matrix.Translation(around(-2 + k * .6, .17, .08 + .05 * k)))
        elif i == 1:
            turned("wood", [(.26, .14), (.265, .13)], 9)
            tube("wood", [(-.02, 0, .3), (.3, -.05, .52)], .014, 4)
            prism("steel", [(-.05, 0), (.06, .02), (.05, .12), (-.04, .1)], -.012, .012, T(-.03, 0, .24, ry=-.5), 0)
        else:
            turned("wood", [(.26, .14), (.265, .13)], 9)
            skull(T(0, 0, .26), "bone", .2, True, 1)
            for x in (-.09, .1):
                tube("page", [(x, -.06, .26), (x, -.06, .34)], .018, 5)
        fin(name, moss=.6)


def more_houses(out):
    fin = lambda n, light="window", **k: _town(n, out, light, seed=len(n) * 2.3, **k)
    reset(1761)   # a long low byre of a house, turf on its roof, a pen at its side
    walls(3.6, 5.0, 1.7, long=.7, course=.42, skip=.05)
    for y in (-2.45, 2.45):
        prism("plaster", [(-1.75, 1.7), (1.75, 1.7), (0, 3.6)], y - .08, y + .08, None, 0)
        box("beam", 3.6, .26, .2, T(0, y, 1.65), 0, .01)
    slates(2.2, -2.9, 2.9, 1.45, 2.2, None, 4, 6, ("grass", "thatch", "grass2"), .02, .3, .2)
    door(T(.7, -2.52, .05), .95, 1.5, False)
    pane(T(-.8, -2.5, .75), .6, .6, pointed=False, frame="beam")
    for x in (-1, 1):
        pane(T(x * 1.8, .6, .75, rz=x * R), .6, .6, pointed=False, frame="beam")
    chimney(T(0, 1.6, 2.6), 1.7, .6)
    for i in range(5):
        tube("wood", [(-2.0 - .02 * i, -2.3 + i * .55, 0), (-2.05, -2.3 + i * .55, .9)], .05, 4)
    for z in (.4, .75):
        tube("wood", [(-2.03, -2.4, z), (-2.05, 0, z + .04)], .045, 4)
    fin("house_long")
    reset(1762)   # a hunter's hut on stilts, hides stretched on its wall
    for x in (-1, 1):
        for y in (-1, 1):
            tube("beam", [(x * 1.35, y * 1.45, 0), (x * 1.2, y * 1.3, 1.5)], .13, 5)
    box("wood", 3.3, 3.7, .18, T(0, 0, 1.45), .02, .01)
    for r in range(5):   # log walls
        for y in (-1.35, 1.35):
            tube("bark2", [(-1.5, y, 1.8 + r * .36), (1.5, y, 1.8 + r * .36)], .19, 6)
        for x in (-1.25, 1.25):
            tube("bark2", [(x, -1.55, 1.98 + r * .36), (x, 1.55, 1.98 + r * .36)], .19, 6)
    box("soot", 2.3, 2.5, 1.9, T(0, 0, 1.6), 0)
    for y in (-1.35, 1.35):
        prism("wood", [(-1.35, 3.5), (1.35, 3.5), (0, 5.0)], y - .06, y + .06, None, 0)
    slates(1.7, -1.95, 1.95, 3.3, 1.9, None, 4, 5, ("wood", "beam", "bark2"), .06, .25, .12)
    door(T(0, -1.55, 1.62), .8, 1.45, False)
    for i in range(6):
        box("wood", .8, .22, .07, T(0, -1.95 - i * .24, 1.35 - i * .24), .01, .01)
    pane(T(1.46, 0, 2.3, rz=R), .55, .55, pointed=False, frame="beam")
    prism("leather", [(-.5, 0), (.5, .05), (.42, .5), (.55, 1.0), (.1, .9), (-.45, 1.05), (-.4, .5)], -.05, .0, T(-1.47, 0, 2.1, rz=-R), 0, .02)
    skull(T(0, -1.55, 3.85), "bone", .45, False, 1)
    fin("house_stilts")
    reset(1763)   # a round tower house with a cap of slates, ivy on it
    n = 9
    prof = ((0, 1.75), (.3, 1.6), (4.2, 1.42), (4.4, 1.6), (4.6, 1.6))
    turned("stone2", prof, n, None, .02)
    for k in range(n):
        for r in range(7):
            if rnd.random() < .55:
                a = (k + .5 + rnd.uniform(-.25, .25)) * math.tau / n
                q = (1.6 - (r * .55 + .3) * .045) * math.cos(math.pi / n)
                box(rnd.choice(("stone", "pale", "stone")), .5, .1, .3, T(rz=a + R) @ T(0, -q, .35 + r * .55), .03, .015)
    from town import spire
    spire(1.75, 4.6, 2.6, "roof", n, None, 5)
    door(T(0, -1.62, .05), .9, 1.7)
    pane(T(.0, -1.48, 2.6), .55, .85)
    for a in (R, -R):
        pane(T(rz=a) @ T(0, -1.47, 2.9), .5, .8)
    for k in range(4):
        a = -2.4 + k * .16
        P = [around(a + .1 * math.sin(z * 2 + k), 1.66 - z * .04, z) for z in (.1, 1.1, 2.2, 3.1 + .3 * k)]
        tube("bark", P, [.06, .05, .035, .01], 4)
        for p in P[1:]:
            ball("fir2", .28, Matrix.Translation(p), 0, (1.1, 1, 1.1), .05)
    chimney(T(.9, .7, 3.6), 2.2, .5)
    fin("house_round")
    reset(1764)   # a crooked tall house with a stair up its side
    walls(3.0, 3.6, 2.3, long=.65, course=.42, skip=.03)
    M = T(.12, 0, 2.3, ry=.05)
    timber(3.4, 4.0, 1.7, M)
    M2 = M @ T(-.1, 0, 1.75, ry=-.09)
    timber(3.7, 4.3, 1.5, M2, False)
    for y in (-2.15, 2.15):
        prism("plaster", [(-1.85, 1.5), (1.85, 1.5), (0, 3.7)], y - .06, y + .06, M2, 0)
    slates(2.1, -2.5, 2.5, 1.45, 2.5, M2, 5, 5, ("roof", "roof2", "tile2"))
    chimney(M2 @ T(1.0, 1.0, 2.0), 2.5, .55)
    pane(T(-.7, -1.82, .9), .55, .75, pointed=False, frame="beam")
    door(T(.6, -1.82, .05), .9, 1.7)
    for x in (-.8, .8):
        pane(M @ T(x, -2.02, .5), .55, .8, pointed=False, frame="beam")
    pane(M2 @ T(0, -2.17, .4), .9, .8, pointed=False, frame="beam")
    pane(M @ T(1.72, .5, .5, rz=R), .55, .8, pointed=False, frame="beam")
    for i in range(8):
        box("wood", .7, .28, .07, T(-1.95, -1.6 + i * .3, .2 + i * .27), .01, .01)
    tube("beam", [(-2.25, -1.7, 1.0), (-2.25, .7, 3.1)], .05, 4)
    fin("house_crooked")
    reset(1765)   # a house of the burnt kind: three walls and a black hearth
    walls(3.6, .5, 1.6, T(0, 1.9), 1, long=.7, course=.42, skip=.08)
    walls(.5, 3.4, 1.1, T(-1.6, 0), 1, long=.7, course=.42, skip=.1)
    walls(.5, 1.6, .8, T(1.6, 1.0), 1, long=.7, course=.42, skip=.1)
    prism("inset", [(-1.8, 1.6), (.6, 1.6), (.1, 2.5), (-.5, 2.9), (-1.0, 2.4), (-1.8, 2.1)], 1.7, 2.1, None, .03, .02)
    chimney(T(.9, 1.7), 3.6, .8)
    box("void", .6, .1, .6, T(.9, 1.22, .1), 0)
    for a, b in (((-1.4, -1.5, .9), (.8, .9, .15)), ((-1.0, 1.7, 2.3), (.2, -.9, .1)), ((-1.6, .6, 1.2), (1.3, -.6, .1))):
        tube("soot", [a, b], .12, 4, None, .015)
    box("soot", 1.4, .9, .5, T(-.6, -.3, 0, rz=.3), .02, .03)
    for i in range(12):
        box(rnd.choice(("stone2", "soot", "stone")), rnd.uniform(.3, .6), .35, rnd.uniform(.15, .35), T(rnd.uniform(-2.0, 2.2), rnd.uniform(-2.3, 1.2), 0, rz=rnd.uniform(0, 3), rx=rnd.uniform(-.3, .3)), .03, .03)
    fin("ruin_hearth", None, moss=.7)


def more_town(out):
    fin = lambda n, light=None, **k: _town(n, out, light, moss=k.pop("moss", .8), seed=len(n) * 1.9, **k)
    def run(gone=()):
        for r in range(4):
            n = 5
            for i in range(n + (r % 2)):
                if (r, i) in gone:
                    continue
                x0 = max(-2, -2 + 4 * (i - .5 * (r % 2)) / n)
                x1 = min(2, -2 + 4 * (i - .5 * (r % 2)) / n + 4 / n)
                box("stone" if (r * 3 + i) % 4 else "stone2", x1 - x0 - .025, .62 + rnd.uniform(-.05, .05), .5, T((x0 + x1) / 2, 0, r * .52), .04, .014)
        box("soot", 3.96, .46, 2.05, T(), 0)
        for i in range(4):
            box("stone2", .56, .7, .5, T(-1.5 + i, 0, 2.08), .04, .015)
    reset(1771); run()   # patched with timber
    for i in range(5):
        for s in (-1, 1):
            box("wood" if i % 2 else "beam", .3, .08, 1.7, T(-.7 + i * .32, s * .36, .1, ry=rnd.uniform(-.05, .05)), .01, .012)
    for z in (.5, 1.3):
        for s in (-1, 1):
            box("beam", 1.8, .08, .16, T(-.05, s * .43, z, ry=.03), .01, .01)
    for s in (-1, 1):
        tube("beam", [(.9, s * 1.0, 0), (.7, s * .4, 1.5)], .07, 4)
    fin("wall_patched")
    reset(1772); run()   # creeper over it, both faces
    for s in (-1, 1):
        for k in range(5):
            x = -1.3 + k * .6
            P = [Vector((x, s * .36, 0)), Vector((x + rnd.uniform(-.2, .2), s * .37, .8)), Vector((x + rnd.uniform(-.4, .4), s * .37, 1.6)), Vector((x + rnd.uniform(-.4, .4), s * .3, 2.2))]
            tube("bark", P, [.05, .04, .03, .01], 3)
            for p in P[1:]:
                for q in range(2):
                    ball("fir2" if q else "fir", .24, Matrix.Translation(p + Vector((rnd.uniform(-.25, .25), s * .02, rnd.uniform(-.2, .2)))), 0, (1.2, .45, 1), .04)
    fin("wall_ivy")
    reset(1773); run()   # heads on spikes, a shield hung out
    for i, x in enumerate((-1.0, 0, 1.0)):
        tube("iron", [(x, 0, 2.0), (x, 0, 2.75 + .1 * (i % 2))], .035, 4)
        skull(T(x, 0, 2.62 + .1 * (i % 2), rz=rnd.uniform(-.3, .3)), "bone" if i % 2 else "bone2", .36, i != 1, 1)
    for s in (-1, 1):
        M = T(0, s * .36, 1.15, rz=0 if s < 0 else math.pi)
        prism("cloth", [(-.4, .55), (.4, .55), (.36, 0), (0, -.55), (-.36, 0)], -.1, 0, M, .015)
        box("gold", .08, .03, .95, M @ T(0, -.1, -.45), 0)
    fin("wall_heads")
    reset(1774); run(((3, 2), (3, 3), (2, 1)))   # sagging, props against it
    for s in (-1, 1):
        for x in (-1.1, .3, 1.4):
            tube("beam", [(x, s * 1.1, 0), (x, s * .34, 1.6)], .08, 4)
            box("beam", .3, .1, .3, T(x, s * .38, 1.45), .01)
    for i in range(6):
        box("stone", rnd.uniform(.25, .5), .35, .25, T(rnd.uniform(-1.2, 1.2), rnd.choice((-1, 1)) * rnd.uniform(.5, .9), 0, rz=i, rx=.2), .04, .03)
    fin("wall_propped")
    reset(1775)   # a short round turret in the run
    run()
    turned("stone2", [(0, .85), (.3, .74), (2.7, .66), (2.85, .8), (3.05, .8)], 9, None, .015)
    for k in range(9):
        a = k * math.tau / 9
        box("stone", .3, .2, .36, T(rz=a) @ T(0, -.7, 3.0), .03, .01)
        for r in range(4):
            if (k + r) % 2:
                box("stone", .34, .08, .26, T(rz=a) @ T(0, -.71 + r * .015, .45 + r * .55), .02, .012)
    for s in (0, 2):
        prism("void", [(-.06, 1.7), (.06, 1.7), (.06, 2.3), (-.06, 2.3)], -.75, -.6, T(rz=s * R), 0)
    tube("wood", [(0, 0, 3.0), (0, 0, 4.1)], .04, 5)
    prism("cloth", [(0, 4.05), (.75, 3.85), (0, 3.6)], -.015, .015, None, 0)
    fin("wall_turret")
    for i, name in enumerate(("cobbles_e", "cobbles_f")):   # squared setts, and a rutted patch
        reset(1777 + i)
        for a in range(6):
            for b in range(5):
                if i and (b in (1, 3) or rnd.random() < .15):
                    continue
                x, y = -.75 + a * .3 + .15 * (b % 2) - .07, -.7 + b * .35
                box(rnd.choice(("stone", "stone2", "pale")), .27, .32, .08, T(x, y, 0, rz=rnd.uniform(-.08, .08)), 0, .012, .84)
        _set(name, out, None, moss=.3, dist=.2, grime=0)
    set_ = lambda n, light=None, **k: _set(n, out, light, moss=k.pop("moss", 0), dist=.6, **k)
    reset(1781)   # a round pavilion, its canvas striped
    n = 10
    for k in range(n):
        a0, a1 = k * math.tau / n, (k + 1) * math.tau / n
        c = "canvas" if k % 2 else "leather"
        P = lambda a, r, z: around(a, r, z)
        if k != 7:   # its mouth
            rings(c, [[P(a0, 1.0, 0), P(a1, 1.0, 0), P(a1, .98, 0), P(a0, .98, 0)], [P(a0, .92, .85), P(a1, .92, .85), P(a1, .9, .85), P(a0, .9, .85)]])
        rings(c, [[P(a0, 1.05, .82), P(a1, 1.05, .82), P(a1, 1.02, .8), P(a0, 1.02, .8)], [P(a0, .45, 1.25), P(a1, .45, 1.25), P(a1, .43, 1.23), P(a0, .43, 1.23)], [P(a0, .04, 1.68), P(a1, .04, 1.68), P(a1, .03, 1.66), P(a0, .03, 1.66)]])
    turned("window", [(0, .6), (.6, .5)], 7)
    tube("beam", [(0, 0, 1.6), (0, 0, 1.95)], .03, 4)
    prism("cloth", [(0, 1.93), (.3, 1.85), (0, 1.76)], -.01, .01, None, 0)
    for k in range(5):
        a = k * math.tau / 5 + .2
        tube("string", [around(a, 1.03, .82), around(a, 1.4)], .008, 3)
    set_("tent_round", "window")
    reset(1782)   # a lean-to: one sheet on two poles, a bedroll and a kettle under it
    for x in (-.8, .8):
        tube("beam", [(x, -.6, 0), (x, -.55, 1.25)], .035, 5)
        tube("string", [(x, -.55, 1.22), (x * 1.2, -1.25, 0)], .008, 3)
    tube("beam", [(-.95, -.55, 1.22), (.95, -.55, 1.22)], .03, 5)
    n = 5
    for i in range(n):
        x0, x1 = -.95 + 1.9 * i / n, -.95 + 1.9 * (i + 1) / n
        rings("canvas" if i % 3 else "plaster", [[Vector((x0, y, z)), Vector((x1, y, z)), Vector((x1, y, z - .025)), Vector((x0, y, z - .025))] for y, z in ((-.66, 1.18), (-.55, 1.24), (.2, .62), (.95, .03))], None, 0, .01)
    box("leather", .55, 1.0, .1, T(-.4, 0, 0, rz=.1), .04, .015)
    tube("cloth", [(-.65, .42, .16), (-.15, .47, .16)], .09, 6)
    turned("iron", [(0, .08), (.08, .13), (.18, .1), (.18, .07)], 7, T(.4, -.3, 0))
    box("furnace", .12, .12, .03, T(.4, -.65, .02), 0, .01)
    set_("tent_lean", "furnace")
    reset(1783)   # a barricade of carts' wheels and doors
    for x, r in ((-.5, .42), (.42, .36)):
        M = T(x, 0, r, rx=R - .15, rz=.1)
        turned("beam", [(-.04, r), (.04, r), (.04, r * .82), (-.04, r * .82)], 10, M)
        for k in range(4):
            tube("wood", [around(k * math.pi / 4, r * .85), around(k * math.pi / 4 + math.pi, r * .85)], .03, 4, M)
        turned("iron", [(-.07, .08), (.07, .08)], 6, M)
    for i in range(4):
        box("wood", .2, .06, .95, T(-.3 + i * .22, .16, 0, rx=.2, ry=rnd.uniform(-.08, .08)), .01, .015)
    box("iron", .85, .03, .07, T(.03, .1, .5, rx=.2), 0)
    for x in (-.75, .8, .1):
        tube("wood", [(x, .4, 0), (x + .05, -.45, .85)], [.045, .004], 5)
    set_("barricade_wheels", moss=.1)
    reset(1784)   # sacks of earth and a row of points
    for r in range(3):
        for i in range(4 - r):
            box("canvas" if (i + r) % 2 else "thatch", .44, .34, .2, T(-.66 + r * .22 + i * .44, 0, r * .18, rz=rnd.uniform(-.1, .1)), .06, .025)
    for i in range(5):
        x = -.7 + i * .35
        tube("wood", [(x, .3, 0), (x, -.42, .8)], [.04, .004], 5)
    set_("barricade_sacks", moss=.1)
    # lamp posts: the lantern hangs where `lamp` hangs its own (out to the front, 3.1 to 3.6 up)
    def lantern(c):
        rings("iron", [[Vector((x * w, y * w, z)) for x, y in ((-1, -1), (1, -1), (1, 1), (-1, 1))] for z, w in ((3.6, .24), (3.86, .05))], c)
        box("iron", .4, .4, .06, c @ T(0, 0, 3.1), 0)
        for x in (-1, 1):
            for y in (-1, 1):
                box("iron", .05, .05, .46, c @ T(x * .17, y * .17, 3.14), 0)
        tube("bone", [(0, 0, 3.16), (0, 0, 3.36)], .08, 6, c)
    reset(1785)   # of crooked wood
    tube("bark2", [(0, 0, 0), (.1, 0, 1.4), (-.06, .04, 2.6), (.02, -.1, 3.7), (0, -.45, 4.1), (0, -.74, 3.95)], [.15, .12, .1, .085, .06, .03], 6, None, .012)
    for k in range(6):
        ball("stone2", .2, T(.26 * math.cos(k * 1.05), .26 * math.sin(k * 1.05), .04), 1, (1, 1, .8), .03)
    tube("string", [(0, -.72, 3.98), (0, -.72, 3.84)], .02, 3)
    skull(T(-.03, -.12, 2.55), "bone2", .3, True, 1)
    lantern(T(0, -.72, 0))
    finish("lamp_crooked", out + "/lamp_crooked.glb", moss=.2, grime=.2, seed=47, sink=0, dist=.6)
    reset(1786)   # of stone, a gallows arm of iron
    box("stone2", .75, .75, .35, T(), .05, .012, .9)
    box("stone", .42, .42, 3.2, T(0, 0, .33), .04, .012, .75)
    box("stone2", .5, .5, .16, T(0, 0, 3.5), .03, .01)
    box("stone", .4, .4, .4, T(0, 0, 3.66), 0, .008, .15)
    tube("iron", [(0, -.1, 3.45), (0, -.45, 3.95), (0, -.74, 3.9)], .045, 5)
    chain((0, -.72, 3.92), (0, -.72, 3.82), 2, .025)
    lantern(T(0, -.72, 0))
    finish("lamp_stone", out + "/lamp_stone.glb", moss=.5, grime=.2, seed=49, sink=0, dist=.6)
    # the iron fence on its stone foot, four long
    def foot():
        box("stone2", 4, .5, .3, T(), .05, .012)
        box("stone", 4, .38, .16, T(0, 0, .28), .035, .01)
    reset(1791); foot()   # hoops between the bars
    for i in range(10):
        x = -1.8 + i * .4
        box("iron", .075, .075, 1.2 + (.3 if i % 2 == 0 else 0), T(x, 0, .4), 0)
        if i % 2 == 0:
            prism("iron", [(-.09, 0), (0, -.08), (.09, 0), (0, .3)], -.03, .03, T(x, 0, 1.92), 0)
            if i < 9:
                tube("iron", [(x, 0, 1.55), (x + .2, 0, 1.8), (x + .4, 0, 1.55)] if i % 4 == 0 else [(x, 0, 1.2), (x + .2, 0, 1.45), (x + .4, 0, 1.2)], .028, 4)
    for z in (.62, 1.5):
        box("iron", 4, .05, .08, T(0, 0, z), 0)
    finish("fence_hoops", out + "/fence_hoops.glb", moss=.7, seed=46, sink=0)
    reset(1792); foot()   # grown over
    for i in range(10):
        x = -1.8 + i * .4
        box("iron", .075, .075, 1.35 + .14 * (i % 2), T(x, 0, .4, ry=.12 if i == 6 else 0), 0)
        prism("iron", [(-.09, 0), (0, -.08), (.09, 0), (0, .3)], -.03, .03, T(x, 0, 1.8 + .14 * (i % 2)), 0)
    for z in (.62, 1.5):
        box("iron", 4, .05, .08, T(0, 0, z), 0)
    for k in range(4):
        P = [Vector((-1.7 + k * .8, -.12, .1)), Vector((-1.5 + k * .8, -.08, .9)), Vector((-1.1 + k * .8, .06, 1.4)), Vector((-.8 + k * .8, -.06, 1.7))]
        tube("bark", P, [.05, .04, .03, .008], 4)
        for p in P[1:]:
            ball("fir2" if k % 2 else "leaf", .24, Matrix.Translation(p), 0, (1.2, .6, 1), .04)
    finish("fence_grown", out + "/fence_grown.glb", moss=.8, seed=48, sink=0)
    reset(1793)   # a wayside shrine cut in a leaning stone, footed like `shrine`
    box("stone2", 1.1, 1.1, .2, T(), .05, .012)
    s = rings("stone", [[Vector((x * w, y * w * .6, z)) for x, y in ((-1, -1), (1, -.9), (.9, 1), (-1, .9))] for z, w in ((.15, .5), (1.1, .46), (1.7, .36), (2.0, .14))], None, .04, .015)
    cut(s, prism("void", arch(.5, 1.1, .95, 4, .8), -1, -.12, None, 0, keep=False))
    turned("pale", [(0, .1), (.2, .08), (.32, .1), (.4, .05)], 7, T(0, -.18, .82))
    ball("pale", .07, T(0, -.18, 1.27), 1)
    for x, y, h in ((-.36, -.4, .2), (-.25, -.44, .34), (.3, -.42, .14), (.4, -.36, .28)):
        tube("bone", [(x, y, .18), (x, y, .2 + h)], .05, 5)
    tube("string", [(-.42, -.26, 1.3), (0, -.34, 1.18), (.42, -.26, 1.3)], .015, 3)
    for k in range(5):
        box("page", .05, .02, .09, T(-.28 + k * .14, -.33, 1.12), 0, .004)
    finish("shrine_stone", out + "/shrine_stone.glb", moss=.7, seed=58, sink=0)


ALL = (more_graves, more_trees, more_growth, more_houses, more_town)
