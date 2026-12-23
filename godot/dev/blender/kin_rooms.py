"""Siblings of the room pieces that stood about over and over: more floors, wall bays, pillars, stores, bones, and each
gate's own set. The game picks one by where it stands and which room it is (KayKit.KIN), so a sibling keeps the footing,
front and size of the piece it is named after."""
import math
from mathutils import Vector, Matrix
from kit import *
from town import barrel, crate, R, arch, walls
from rooms import loop, turned, candle, flame, bay, books, book, vial, done as _done
from sets import chain


def done(name, out, light=None, moss=.3, dist=.6, sink=0, **k):
    _done(name, out, light, moss=moss, dist=dist, sink=sink, **k)


def ribs(M, s=1.0, n=5, col="bone"):
    """A rib cage standing on its spine: z up, breast to -y."""
    M = M @ Matrix.Scale(s, 4)
    tube(col, [(0, .02, 0), (0, .05, .4), (0, 0, .85)], .045, 5, M)
    for i in range(n):
        w = .25 - abs(i - n / 2 + .5) * .025
        z = .8 - i * .11
        for x in (-1, 1):
            tube(col, [(0, .04, z), (x * w, 0, z - .02), (x * w * .8, -.16, z - .08), (x * .03, -.18, z - .1)], .022, 3, M)


def bones_heap(x, y, r, n, z=0.0, skulls=2):
    for i in range(n):
        a = rnd.uniform(0, 6.28)
        q = r * math.sqrt(rnd.random())
        h = z + max(0, (1 - q / r)) * r * .45
        ln = rnd.uniform(.12, .24)
        d = Vector((math.cos(a * 3), math.sin(a * 3), rnd.uniform(-.25, .25))) * ln
        p = Vector((x + q * math.cos(a), y + q * math.sin(a), h + .04))
        tube("bone" if i % 3 else "bone2", [p - d, p + d], .025, 4)
    for i in range(skulls):
        a = i * 2.4 + x
        skull(T(x + r * .4 * math.cos(a), y + r * .4 * math.sin(a), z + r * .22, rz=a, rx=rnd.uniform(-.4, .4)), "bone" if i % 2 else "bone2", .26, False, 1)


# ---------------------------------------------------------------- floors (two by two)
def bed():
    box("soot", 2, 2, .06, T(0, 0, -.1), 0)


def flag(x0, y0, x1, y1, c=None, z=None, g=.018):
    z = .035 + rnd.uniform(-.02, .012) if z is None else z
    box(c or rnd.choice(("stone", "stone2", "stone2")), x1 - x0 - 2 * g, y1 - y0 - 2 * g, z + .09, T((x0 + x1) / 2, (y0 + y1) / 2, -.09), .026, .006)


def more_floors(out):
    fin = lambda n, moss=.3, **k: done(n, out, None, moss=moss, dist=.3, sink=None, grime=0, **k)
    reset(1501); bed()   # narrow flags laid in a running bond
    for r in range(4):
        cuts = [-1, -.35, .4, 1] if r % 2 else [-1, 0, 1]
        for a, b in zip(cuts, cuts[1:]):
            flag(a, -1 + r * .5, b, -.5 + r * .5)
    fin("flags_b")
    reset(1502); bed()   # a pinwheel round a small stone
    for q in ((-1, -1, .3, -.3), (.3, -1, 1, .3), (-.3, .3, 1, 1), (-1, -.3, -.3, 1), (-.3, -.3, .3, .3)):
        flag(*q)
    fin("flags_c")
    reset(1503); bed()   # a grave slab let into the floor: a sword and a worn line of letters
    for q in ((-1, -1, -.55, .1), (-1, .1, -.55, 1), (.55, -1, 1, -.2), (.55, -.2, 1, 1)):
        flag(*q)
    box("pale", 1.06, 1.94, .15, T(0, 0, -.09), .03, .005)
    for a in ((0, .15, .07, 1.2), (0, .45, .5, .07)):
        box("inset", a[2], a[3], .012, T(a[0], a[1], .058), 0)
    for i in range(4):
        box("inset", rnd.uniform(.4, .75), .045, .012, T(rnd.uniform(-.04, .04), -.58 - i * .1, .058), 0)
    fin("flags_grave")
    reset(1504); bed()   # an iron drain, the flags cut to it
    for q in ((-1, -1, 0, -.4), (0, -1, 1, -.4), (-1, -.4, -.4, .4), (.4, -.4, 1, .4), (-1, .4, .2, 1), (.2, .4, 1, 1)):
        flag(*q)
    box("void", .78, .78, .02, T(0, 0, -.03), 0)
    for i in range(5):
        box("iron", .06, .76, .05, T(-.3 + i * .15, 0, .0), 0)
    for y in (-.36, .36):
        box("rust", .8, .07, .06, T(0, y, .0), .008)
    fin("flags_drain")
    for k, name in enumerate(("tiles", "tiles_worn")):   # small dark and pale tiles set in a chequer
        reset(1505 + k); bed()
        for i in range(4):
            for j in range(4):
                if k and rnd.random() < .22:
                    if rnd.random() < .6:
                        box("stone2", .2, .16, .06, T(-.75 + i * .5, -.75 + j * .5, -.06, rz=i + j, rx=.15), .015, .01)
                    continue
                x, y = -1 + i * .5, -1 + j * .5
                flag(x, y, x + .5, y + .5, "stone" if (i + j) % 2 else "slate2", .03 + rnd.uniform(-.015, .01), .01)
        fin(name, .15)
    reset(1507); bed()   # a tile with a rose cut in it, for the middle of a chequered floor
    flag(-1, -1, 1, 1, "stone2", .02)
    for k in range(8):
        a = k * math.tau / 8
        rings("pale" if k % 2 else "slate", [[Vector((r * math.cos(b), r * math.sin(b), z)) for r, b in ((.2, a), (.62, a - .3), (.86, a), (.62, a + .3))] for z in (.0, .05)], None, .01)
    turned("cloth", [(0, .17), (.06, .16)], 8)
    fin("tiles_rose", .1)
    reset(1508); bed()   # one great slab, its edge cut twice
    box("stone2", 1.97, 1.97, .11, T(0, 0, -.09), .03, .004)
    box("stone", 1.62, 1.62, .05, T(0, 0, .015), .025, .004)
    for q in range(4):
        box("inset", .12, .12, .05, T(.68 * (1 if q % 2 else -1), .68 * (1 if q > 1 else -1), .03, rz=.78), .008)
    fin("slab", .1)
    reset(1509); bed()   # and one cracked across by some great weight
    c = Vector((.15, -.1, 0))
    n = 7
    P = [Vector((x, y, 0)) for x, y in ((-.98, -.98), (.1, -.98), (.98, -.98), (.98, .2), (.98, .98), (-.3, .98), (-.98, .4))]
    for k in range(n):
        a, b = P[k], P[(k + 1) % n]
        m = (a + b + c) / 3
        pts = [m + (p - m) * .965 for p in (a, b, c)]
        z = rnd.uniform(-.03, .045)
        rings("stone" if k % 2 else "stone2", [[Vector((p.x, p.y, q)) for p in pts] for q in (-.09, z)], None, .015, .003)
    fin("slab_cracked", .1)
    for k, name in enumerate(("boards", "boards_broken")):   # old boards on joists
        reset(1510 + k); bed()
        for i in range(8):
            x = -.875 + i * .25
            c = rnd.uniform(-.6, .6)
            for y0, y1 in ((-1, c), (c, 1)):
                if k and rnd.random() < .25:
                    y1 = y0 + (y1 - y0) * rnd.uniform(.2, .6)
                box("wood" if rnd.random() < .6 else "beam", .235, y1 - y0 - .015, .06, T(x, (y0 + y1) / 2, -.03 + rnd.uniform(-.008, .008), ry=rnd.uniform(-.02, .02)), .01, .004)
        for y in (-.7, .7):
            box("beam", 2, .14, .05, T(0, y, -.09), 0)
        fin(name, 0, gain=2.0)
    for k, name in enumerate(("dirt_roots", "dirt_bones", "dirt_rutted")):
        reset(1512 + k)
        g = 7
        z = [[.03 + (rnd.uniform(-.05, .05) if 0 < a < g and 0 < b < g else 0) for b in range(g + 1)] for a in range(g + 1)]
        if k == 2:
            for a in range(1, g):
                for b in range(1, g):
                    z[a][b] = -.05 if a in (2, 5) else .06
        bm = bmesh.new()
        v = [[bm.verts.new((-1 + 2 * a / g, -1 + 2 * b / g, z[a][b])) for b in range(g + 1)] for a in range(g + 1)]
        for a in range(g):
            for b in range(g):
                bm.faces.new((v[a][b], v[a + 1][b], v[a + 1][b + 1], v[a][b + 1]))
        me = bpy.data.meshes.new("p")
        bm.to_mesh(me)
        me.materials.append(mat("dirt"))
        o = bpy.data.objects.new("p", me)
        bpy.context.scene.collection.objects.link(o)
        parts.append(o)
        if k == 0:
            for i in range(4):
                y = -.7 + i * .45
                tube("beam", [(-.95, y, .0), (-.4, y + rnd.uniform(-.2, .2), .09), (.2, y + rnd.uniform(-.3, .3), .05), (.7, y + rnd.uniform(-.3, .3), .0)], [.05, .06, .04, .01], 5)
        elif k == 1:
            for i in range(5):
                x, y, a = rnd.uniform(-.7, .7), rnd.uniform(-.7, .7), rnd.uniform(0, 3)
                d = Vector((math.cos(a), math.sin(a), 0)) * .17
                tube("bone2", [Vector((x, y, .04)) - d, Vector((x, y, .055)) + d], .025, 4)
            ball("bone2", .13, T(.3, -.35, .03), 1, (1, 1.1, .8))
        for i in range(3):
            ball("dirt", rnd.uniform(.06, .12), T(rnd.uniform(-.8, .8), rnd.uniform(-.8, .8), .02), 1, (1, .9, .5), .02)
        fin(name, .3, gain=2.5)


# ---------------------------------------------------------------- wall bays (rooms.bay: four wide, face at y -.5)
def more_walls(out):
    fin = lambda n, light=None, **k: done(n, out, light, moss=k.pop("moss", .45), dist=1.1, **k)
    reset(1521); bay("plain")   # shelves of the dead: six graves cut in the wall
    for x in (-1.0, 1.0):
        for r in range(3):
            z = .72 + r * .86
            box("stone2", 1.62, .2, .1, T(x, -.42, z - .1), .02, .008)
            prism("void", [(x - .74, z), (x + .74, z), (x + .74, z + .5), (x + .5, z + .62), (x - .5, z + .62), (x - .74, z + .5)], -.4, -.372, None, 0)
            if (r, x) == (1, -1.0):   # one still bricked up
                box("stone", 1.4, .1, .54, T(x, -.4, z), .02, .012)
                box("inset", .5, .02, .22, T(x, -.46, z + .16), 0)
                continue
            skull(T(x - .5, -.42, z + .02, rz=.5 * (-1) ** r), "bone" if r % 2 else "bone2", .33, r != 0, 1)
            for i in range(3):
                tube("bone2", [(x - .25 + i * .1, -.42, z + .05 + i * .04), (x + .55, -.45, z + .06 + i * .03)], .03, 4)
    fin("room_wall_tombs")
    reset(1522); bay("plain")   # a stepped buttress with a beast for a spout
    box("stone2", 1.1, .8, .5, T(0, -.55), .05, .015)
    box("stone", .86, .6, 1.5, T(0, -.52, .5), .045, .012, .95)
    prism("stone2", [(-.46, 1.98), (.46, 1.98), (.38, 2.25), (-.38, 2.25)], -.84, -.3, None, .03, .008)
    box("stone", .7, .4, 1.1, T(0, -.45, 2.2), .04, .012, .95)
    tube("stone2", [(0, -.5, 3.05), (0, -.85, 3.12), (0, -1.12, 3.05)], [.2, .19, .15], 6, None, .015)
    skull(T(0, -1.1, 2.88), "stone2", .4, True, 1)
    for x in (-1, 1):
        prism("stone2", [(x * .1, 3.1), (x * .55, 3.5), (x * .5, 3.15), (x * .3, 2.95)], -.72, -.66, None, 0, .01)
        tube("stone2", [(x * .1, -1.0, 3.3), (x * .2, -.95, 3.5)], [.05, .008], 4)
    fin("room_wall_buttress")
    reset(1523); bay("plain")   # a frieze of skulls between two courses
    box("stone2", 4, .2, .12, T(0, -.42, 1.62), .03, .008)
    box("stone2", 4, .2, .12, T(0, -.42, 2.32), .03, .008)
    box("soot", 4, .04, .6, T(0, -.375, 1.72), 0)
    for i in range(8):
        if i == 5:
            continue
        skull(T(-1.75 + i * .5, -.42, 1.76, rz=rnd.uniform(-.2, .2)), "bone" if i % 3 else "bone2", .44, False, 1)
    for i in range(9):
        x = -1.9 + i * .47
        tube("bone2", [(x, -.44, .75), (x + .02, -.44, 1.55)], .045, 5)
        ball("bone2", .07, T(x, -.44, 1.55), 0)
    fin("room_wall_skulls")
    reset(1524); bay("plain")   # someone left in chains
    S = T(.1, -.55, .72, rz=.12)
    ribs(S @ T(0, 0, .3), 1.1)
    box("bone2", .38, .16, .16, S @ T(0, 0, .22), .03)
    skull(S @ T(.03, -.08, 1.15, rx=.5, ry=.25), "bone", .42, True, 1)
    for x in (-1, 1):
        tube("bone", [(x * .22, 0, 1.12), (x * .55, -.02, 1.4), (x * .8, 0, 1.85)], [.045, .035, .03], 5, S)
        chain(S @ Vector((x * .8, 0, 1.85)), (x * .95 + .1, -.4, 2.7), 5, .035)
        ball("iron", .09, T(x * .95 + .1, -.4, 2.72), 0)
        tube("bone", [(x * .12, 0, .26), (x * .3, -.45, .12), (x * .22, -.5, -.7)], [.05, .04, .03], 5, S)
    for i in range(5):   # tally marks
        box("void", .025, .03, .22, T(-1.5 + i * .1, -.4, 1.4, ry=.08), 0)
    fin("room_wall_chains")
    reset(1525); bay("plain")   # blind tracery: three slim arches and a trefoil over them
    f = prism("stone2", arch(2.9, 2.0, .95, 5, .5), -.58, -.3, None, .035, .008)
    for x in (-.88, 0, .88):
        cut(f, prism("inset", [(q + x, z) for q, z in arch(.7, 1.75, .95, 4, .62)], -2, 1, None, 0, keep=False))
        prism("soot", [(q + x, z) for q, z in arch(.72, 1.75, .95, 4, .6)], -.4, -.36, None, 0)
    for k in range(3):
        a = R + k * math.tau / 3
        turned("inset", [(0, .17), (.03, .17)], 8, T(.17 * math.cos(a), -.57, 2.78 + .17 * math.sin(a), rx=R))
    for x in (-.44, .44):
        tube("pale", [(x, -.6, .55), (x, -.6, 1.8)], .06, 6)
        turned("pale", [(0, .07), (.12, .13)], 6, T(x, -.6, 1.75))
    for i, x in enumerate((-.95, -.8, .1, .95)):
        candle(T(x, -.48, .62), .2 + .1 * (i % 2), .05, i != 1)
    fin("room_wall_tracery", "window", moss=.25)
    reset(1526); bay("plain")   # a saint on a bracket, its face struck off
    box("stone2", .8, .6, .2, T(0, -.6, .95), .04, .01)
    prism("stone2", [(-.35, .95), (.35, .95), (.1, .6), (-.1, .6)], -.75, -.35, None, .02)
    turned("pale", [(0, .27), (.5, .21), (.95, .25), (1.2, .13)], 9, T(0, -.6, 1.15), .012)
    ball("pale", .16, T(0, -.6, 2.5), 1, (1, 1, 1.15), .03)
    box("inset", .2, .05, .2, T(0, -.77, 2.42), .02, .02)
    for k in range(9):
        a = k * math.pi / 8
        tube("gold", [(.24 * math.cos(a), -.5, 2.52 + .24 * math.sin(a)), (.38 * math.cos(a), -.5, 2.52 + .38 * math.sin(a))], [.02, .004], 3)
    for x in (-1, 1):
        tube("pale", [(x * .22, -.6, 2.2), (x * .33, -.72, 1.85), (x * .04, -.88, 1.95)], [.08, .08, .05], 5)
    prism("stone2", arch(1.2, 3.0, .95, 3, 2.85), -.95, -.35, None, .03)
    for x in (-.28, .25):
        candle(T(x, -.78, 1.15), .16, .045)
    fin("room_wall_saint", "window", moss=.25)
    reset(1527); bay("plain")   # trophies: a great shield, crossed blades, spears
    turned("iron", [(0, .56), (.05, .6), (.12, .36), (.2, .1)], 10, T(0, -.4, 2.1, rx=R))
    skull(T(0, -.6, 1.88), "bone", .5, True, 1)
    for x in (-1, 1):
        M = T(x * -.62, -.46, 1.2, ry=x * .62)
        box("steel", .12, .04, 1.75, M, .012, .004, .55)
        box("gold", .44, .07, .08, M @ T(0, 0, -.02), .012)
        tube("leather", [(0, 0, -.02), (0, 0, -.3)], .035, 5, M)
        tube("wood", [(x * 1.45, -.45, .6), (x * 1.45, -.45, 2.7)], .035, 5)
        prism("steel", [(-.09, 0), (0, -.08), (.09, 0), (0, .42)], -.02, .02, T(x * 1.45, -.45, 2.72), .004)
        prism("cloth", [(0, 0), (x * -.42, -.12), (x * -.36, -.5), (0, -.42)], -.02, .0, T(x * 1.45, -.45, 2.55), 0, .015)
    fin("room_wall_arms", moss=.15)
    reset(1528); bay("plain")   # dark pilasters with gold heads, a strip of cloth between them
    for x in (-1.3, 1.3):
        box("black", .55, .3, .3, T(x, -.5, .34), .03, .008)
        box("black", .42, .22, 2.5, T(x, -.46, .6), .03, .008)
        box("gold", .54, .3, .1, T(x, -.5, 3.05), .02)
        skull(T(x, -.6, 2.62), "gold", .36, False, 1)
    tube("beam", [(-.85, -.5, 3.0), (.85, -.5, 3.0)], .04, 5)
    n = 7
    for i in range(n):
        x0, x1 = -.75 + 1.5 * i / n, -.75 + 1.5 * (i + 1) / n
        d0, d1 = .05 * math.sin(i * 1.9), .05 * math.sin((i + 1) * 1.9)
        lo = .95 + rnd.uniform(0, .5) * (i % 2)
        rings("cloth" if i % 4 else "wine", [[Vector((x0, -.5 + d0, z)), Vector((x1, -.5 + d1, z)), Vector((x1, -.48 + d1, z)), Vector((x0, -.48 + d0, z))] for z in (lo, 3.0)], None, 0, .01)
    prism("gold", [(0, 1.7), (.2, 2.0), (0, 2.3), (-.2, 2.0)], -.6, -.57, None, 0)
    fin("room_wall_pilasters", moss=.05)
    reset(1529); bay("plain")   # pigeonholes for scrolls, let into the stone
    box("beam", 3.0, .22, 2.2, T(0, -.4, .62), .03, .008)
    for r in range(4):
        for c in range(6):
            x, z = -1.22 + c * .49, .74 + r * .52
            box("soot", .4, .02, .42, T(x, -.515, z), 0)
            for i in range(rnd.randint(0, 4)):
                tube("page" if i % 3 else "leather", [(x - .11 + .11 * (i % 3), -.4, z + .06 + .11 * (i // 3)), (x - .11 + .11 * (i % 3), -.58 - rnd.uniform(0, .08), z + .06 + .11 * (i // 3))], .05, 5)
    prism("beam", [(-1.6, 2.82), (1.6, 2.82), (0, 3.3)], -.56, -.35, None, .02)
    fin("room_wall_scrolls", moss=.1)
    reset(1530); bay("cracked")   # stone given way to earth: roots and a trickle of dirt
    prism("dirt", [(-1.1, .5), (1.2, .5), (1.0, 1.5), (.6, 2.3), (.1, 2.6), (-.5, 2.2), (-.9, 1.4)], -.42, -.3, None, 0, .02)
    for i in range(12):
        a = i * 2.4
        ball("dirt" if i % 3 else "stone2", rnd.uniform(.18, .34), T(.05 + .75 * math.cos(a) * (i / 12), -.42, 1.3 + .8 * math.sin(a) * (i / 12)), 1, (1, .6, .9), .05)
    for i in range(7):
        x = -.6 + i * .2
        tube("beam", [(x, -.4, 2.4 - abs(x) * .5), (x + rnd.uniform(-.2, .2), -.62, 1.8), (x + rnd.uniform(-.35, .35), -.6, 1.0)], [.055, .04, .008], 4)
    for i in range(8):
        ball("dirt", rnd.uniform(.2, .38), T(rnd.uniform(-1.1, 1.2), -.62 - rnd.uniform(0, .3), .05), 1, (1.2, 1, .7), .05)
    fin("room_wall_earth", moss=.7)
    reset(1531); bay("plain")   # a bricked-up door
    prism("stone2", arch(1.9, 1.7, .95, 5, .34), -.58, -.3, None, .035, .01)
    bricks([(.36, -.68, .68, -.6), (1.75, -.68, .68, -.6), (2.6, -.25, .25, -.6)], "stone2", None, .26, .45, skip=.06)
    box("iron", .1, .06, .1, T(.45, -.62, 1.2), .01)
    for i in range(5):
        box("stone2", rnd.uniform(.15, .3), .2, .14, T(rnd.uniform(-.7, .8), -.75, 0, rz=i), .02, .02)
    fin("room_wall_blocked")
    reset(1532); bay("plain")   # iron bars over a cell, eyes far back in it
    f = prism("stone2", [(-.95, .6), (.95, .6), (.95, 2.5), (-.95, 2.5)], -.55, -.3, None, .035, .01)
    cut(f, prism("inset", [(-.75, .75), (.75, .75), (.75, 2.35), (-.75, 2.35)], -2, 1, None, 0, keep=False))
    box("void", 1.54, .03, 1.64, T(0, -.39, .73), 0)
    for i in range(6):
        x = -.62 + i * .25
        tube("iron", [(x, -.48, .72), (x + (.12 if i == 3 else 0), -.48 - (.1 if i == 3 else 0), 1.5), (x, -.48, 2.38)], .035, 5)
    for z in (1.1, 1.95):
        box("rust", 1.5, .05, .07, T(0, -.48, z), 0)
    for x in (-.25, -.1):
        ball("eyes", .03, T(x, -.42, 1.55), 0)
    tube("bone", [(.35, -.45, .82), (.4, -.75, .9), (.42, -.85, .78)], [.03, .025, .02], 4)
    fin("room_wall_cell", "eyes")


def more_pillars(out):
    def foot(w=1.5):
        box("stone2", w, w, .28, T(), .05, .012)
    def head(w=1.5):
        box("stone2", w, w, .26, T(0, 0, 3.58), .05, .012)
        box("stone", w - .14, w - .14, .18, T(0, 0, 3.82), .04, .01)
    fin = lambda n, light=None: done(n, out, light, moss=.4, dist=1.2)
    reset(1541); foot()   # one round drum on another, a band of leaves at the head
    turned("stone", [(.28, .7), (.45, .68), (.55, .55)], 10)
    for k in range(5):
        turned("stone" if k % 2 else "stone2", [(.55 + k * .53, .5), (1.05 + k * .53, .49)], 10, T(rz=k * .3), .008)
    for k in range(8):
        a = k * math.tau / 8
        tube("pale", [(.48 * math.cos(a), .48 * math.sin(a), 3.1), (.62 * math.cos(a), .62 * math.sin(a), 3.4), (.76 * math.cos(a), .76 * math.sin(a), 3.42)], [.12, .11, .03], 4)
    turned("stone2", [(3.15, .5), (3.6, .66)], 8)
    head(); fin("pier_round")
    reset(1542); foot()   # square, with the dead let into its faces
    box("stone", 1.05, 1.05, 3.1, T(0, 0, .28), .06, .012)
    for q in range(4):
        S = T(rz=q * R)
        for r in range(4):
            z = .62 + r * .7
            box("void", .62, .04, .46, S @ T(0, -.525, z), 0)
            if q < 2 and (q, r) != (0, 2):   # nobody sees round the back
                skull(S @ T(0, -.5, z + .02), "bone" if (q + r) % 2 else "bone2", .42, False, 1)
            box("stone2", .84, .12, .08, S @ T(0, -.54, z - .1), .015)
    turned("stone2", [(3.3, .62), (3.6, .74)], 4, None, 0, R / 2)
    head(); fin("pier_skulls")
    reset(1543); foot()   # wrung like rope
    n = 8
    rings("stone", [[Vector((r * (1.12 if j % 2 else .88) * math.cos(j * math.tau / n + z * .75), r * (1.12 if j % 2 else .88) * math.sin(j * math.tau / n + z * .75), z)) for j in range(n)] for z, r in [(.28, .62), (.5, .5)] + [(.5 + .27 * k, .47) for k in range(1, 11)] + [(3.4, .52), (3.6, .66)]])
    turned("stone2", [(.5, .58), (.62, .58)], 8)
    turned("stone2", [(3.15, .6), (3.28, .6)], 8)
    head(); fin("pier_twisted")
    reset(1544); foot()   # a slim saint against a shaft, hands together
    turned("stone", [(.28, .66), (.5, .5), (3.2, .46), (3.6, .7)], 8, None, 0, .39)
    box("stone2", .6, .4, .2, T(0, -.55, .95), .03, .008)
    turned("pale", [(0, .2), (.5, .16), (.95, .2), (1.15, .1)], 8, T(0, -.55, 1.15), .01)
    ball("pale", .14, T(0, -.57, 2.42), 1, (1, 1, 1.2), .008)
    turned("pale", [(2.3, .2), (2.55, .17), (2.72, .03)], 7, T(0, -.52, 0))
    for x in (-1, 1):
        tube("pale", [(x * .18, -.55, 2.15), (x * .24, -.7, 1.9), (x * .02, -.8, 2.05)], [.07, .06, .04], 5)
    prism("stone2", [(-.34, 2.85), (.34, 2.85), (0, 3.25)], -.85, -.35, None, .02)
    head(); fin("pier_saint")
    reset(1545); foot()   # snapped half way, its top fallen against it
    turned("stone", [(.28, .72), (.42, .7), (.5, .56), (.68, .52)], 8, None, 0, .39)
    turned("stone", [(.66, .46), (1.5, .45), (2.0, .43)], 8, None, .02)
    for k in range(6):
        a = k * 1.05
        box("stone2", .3, .3, rnd.uniform(.15, .6), T(.24 * math.cos(a), .24 * math.sin(a), 1.95, rz=a), .03, .04)
    turned("stone", [(0, .42), (.75, .41)], 8, T(.35, -.95, .4, rx=R, rz=.5), .02)
    for i in range(6):
        a = -2.6 + i * .5
        box("stone2", rnd.uniform(.2, .38), .25, .2, T(.85 * math.cos(a), .85 * math.sin(a), 0, rz=i), .03, .03)
    fin("pier_broken")


# ---------------------------------------------------------------- stores and clutter
def more_stores(out):
    fin = lambda n, light=None, **k: done(n, out, light, moss=0, dist=k.pop("dist", .5), **k)
    def staves(r, h, n=9, miss=(), M=None, top=1.0):
        M = M or Matrix()
        for k in range(n):
            if k in miss:
                continue
            a = k * math.tau / n
            d = math.pi / n * .96
            hh = h * (1 if top == 1.0 else rnd.uniform(top, 1))
            rings("wood" if k % 3 else "beam", [[M @ Vector((q * w * math.cos(b), q * w * math.sin(b), z)) for w, b in ((1, a - d), (1, a + d), (.88, a + d), (.88, a - d))] for z, q in ((0, r * .86), (hh * .5, r), (hh, r * .88))])
    def hoops(r, zs, M=None):
        for z, q in zs:
            turned("iron", [(z, r * q), (z + .05, r * q + .005)], 10, M)
    reset(1551)   # stove in
    staves(.4, .9, 9, (6, 7), None, .55); hoops(.4, ((.12, .93), (.42, 1.03)))
    turned("soot", [(0, .3), (.03, .3)], 9)
    for i in range(3):
        box("wood", .13, .5, .03, T(-.1 + i * .2, -.55, .01, rz=i * .9 + .3), .005, .01)
    fin("barrel_stove")
    reset(1552)   # tipped on its side, run dry
    M = T(0, .38, .38, rx=R)
    staves(.4, .9, 9, (), M); hoops(.4, ((.12, .93), (.42, 1.03), (.72, .95)), M)
    turned("soot", [(.86, .33), (.87, .33)], 9, M)
    turned("wine2", [(0, .32), (.012, .28)], 9, T(.05, -.72))
    fin("barrel_tipped")
    reset(1553)   # open, packed with bones
    staves(.4, .85); hoops(.4, ((.1, .93), (.42, 1.03), (.68, .95)))
    bones_heap(0, 0, .3, 9, .78, 2)
    fin("barrel_bones")
    reset(1554)   # wide and low, of black iron-bound wood, a cup on its lid
    staves(.46, .62, 10); hoops(.46, ((.05, .9), (.28, 1.02), (.5, .93)))
    turned("wood", [(.56, .38), (.6, .38)], 10)
    turned("gold", [(0, .05), (.02, .015), (.08, .015), (.16, .06), (.16, .045)], 7, T(.1, -.1, .6))
    fin("barrel_low")
    reset(1555)   # a crate burst at one side, straw out of it
    crate(Matrix(), .85)
    box("void", .5, .04, .4, T(.02, -.42, .2), 0)
    for i in range(14):
        a = rnd.uniform(-2.6, -.5)
        tube("thatch", [(rnd.uniform(-.2, .2), -.4, .3), (.25 * math.cos(a), -.6, .15), (.45 * math.cos(a), -.55 - rnd.uniform(.1, .35), .01)], .012, 3)
    for i in range(3):
        box("wood", .14, .55, .03, T(.55, -.3 + i * .22, .02 + .02 * i, rz=i * .8), .005, .008)
    fin("crate_burst")
    reset(1556)   # one long and low, one small on top of it, roped
    for i in range(3):
        box("wood", 1.05, .2, .42, T(0, -.2 + i * .205, .03), .008, .006)
    for x in (-.42, .42):
        box("beam", .09, .68, .5, T(x), .01, .006)
    crate(T(.12, 0, .5, rz=.4), .42)
    tube("string", [(-.2, -.33, .02), (-.2, -.33, .5), (-.2, .33, .5), (-.2, .33, .02)], .018, 4)
    fin("crate_long")
    reset(1557)   # sacks slumped together
    for x, y, s, a in ((-.24, .08, 1, .3), (.26, .1, .92, 1.2), (.02, -.24, .78, 2.0)):
        M = T(x, y, 0, rz=a, ry=.1 * x) @ Matrix.Scale(s, 4)
        rings("canvas" if s > .8 else "thatch", [loop(q, z, 8, .04 * z, 0, q * .85) for z, q in ((0, .2), (.08, .29), (.3, .3), (.46, .18), (.54, .07), (.64, .13))], M, 0, .014)
        turned("string", [(.51, .09), (.56, .09)], 6, M)
    fin("sacks")
    reset(1558)   # a stack of three small casks, chocked
    for x, z in ((-.3, .28), (.3, .28), (0, .79)):
        M = T(x, .36, z, rx=R)
        staves(.28, .72, 8, (), M); hoops(.28, ((.08, .93), (.33, 1.03), (.58, .95)), M)
        turned("wood", [(.68, .23), (.69, .23)], 8, M)
    for x in (-.62, .62):
        box("beam", .1, .6, .12, T(x), .01)
    fin("casks_small")
    reset(1559)   # a chest thrown open and emptied
    box("wood", 1.25, .74, .4, T(), .015, .006)
    box("void", 1.1, .6, .02, T(0, 0, .395), 0)
    for x in (-.5, 0, .5):
        box("iron", .1, .78, .41, T(x), 0)
    L = T(0, .37, .4, rx=-1.25)
    prism("wood", [(0, 0), (.74, 0), (.7, .16), (.55, .28), (.37, .33), (.19, .28), (.04, .16)], -.62, .62, L @ T(rz=R) @ T(-.74, 0, 0), .01, .004)
    for i in range(5):
        turned("gold", [(0, .035), (.01, .035)], 6, T(rnd.uniform(-.5, .5), -.5 - rnd.uniform(0, .2), 0))
    box("cloth", .5, .3, .03, T(.2, -.42, .22, rx=1.1), .01, .02)
    fin("chest_open")
    reset(1560)   # an iron coffer with a coped lid and three locks
    box("iron", 1.1, .66, .42, T(0, 0, .06), .02, .005)
    prism("iron", [(-.35, .48), (.35, .48), (.24, .68), (-.24, .68)], -.56, .56, T(rz=R), .02, .004)
    for x in (-.42, 0, .42):
        box("rust", .1, .72, .46, T(x, 0, .04), .008)
        box("gold", .12, .04, .16, T(x, -.37, .36), .01)
        box("void", .025, .02, .06, T(x, -.395, .4), 0)
    for x in (-1, 1):
        for y in (-1, 1):
            ball("rust", .08, T(x * .48, y * .27, .06), 0)
    fin("coffer")
    reset(1561)   # jars, tall and squat, one cracked
    for x, y, s, a in ((-.18, .05, 1.0, 0), (.2, .12, .8, 1), (.06, -.2, .6, 2)):
        M = T(x, y, 0, rz=a) @ Matrix.Scale(s, 4)
        turned(("stone2", "rust", "plaster")[a], [(0, .1), (.05, .14), (.3, .21), (.48, .16), (.55, .08), (.64, .1), (.64, .06)], 9, M, .005)
        for q in (-1, 1):
            tube(("stone2", "rust", "plaster")[a], [(q * .1, 0, .6), (q * .2, 0, .55), (q * .18, 0, .42)], .02, 4, M)
    fin("jars", dist=.3)
    reset(1562)   # a canopic jar with a hound's head
    turned("plaster", [(0, .13), (.05, .16), (.3, .24), (.42, .2), (.44, .14)], 9)
    turned("gold", [(.2, .218), (.24, .228)], 9)
    ball("ink", .13, T(0, 0, .54), 1, (1, 1.1, 1))
    tube("ink", [(0, -.05, .53), (0, -.24, .49)], [.08, .04], 5)
    for x in (-1, 1):
        tube("ink", [(x * .06, .03, .6), (x * .09, .04, .8)], [.045, .006], 4)
    fin("jar_hound", dist=.3)


def more_bones(out):
    fin = lambda n, light=None, **k: done(n, out, light, moss=k.pop("moss", 0), dist=.35, **k)
    reset(1571)   # a skull staved in, no jaw
    skull(T(0, .02, -.1), "bone2", .92, False, 2)
    prism("void", [(0, .1), (.13, .03), (.2, -.08), (.08, -.16), (-.06, -.1), (-.1, .04)], -.015, .02, T(.16, -.1, .815, rx=-R + .15), 0)
    for a in ((.3, .1), (.05, .3), (.35, -.2)):
        tube("void", [(.18, -.1, .8), (a[0], a[1], .74)], [.02, .005], 3)
    fin("skull_staved")
    reset(1572)   # a long skull: some beast's, horns broken
    ball("bone", .3, T(0, .2, .32), 1, (1, 1.1, .9), .01)
    rings("bone", [[Vector((x * w, y, .1 + z * h)) for x, z in ((-1, 0), (1, 0), (.8, 1), (-.8, 1))] for y, w, h in ((.1, .24, .38), (-.25, .17, .27), (-.62, .12, .17))], None, .02, .005)
    for x in (-1, 1):
        ball("void", .085, T(x * .2, -.02, .38), 0)
        tube("bone2", [(x * .2, .2, .5), (x * .5, .22, .62), (x * .62, .1, .85 if x > 0 else .68)], [.09, .07, .012 if x > 0 else .05], 6)
    for x in (-.05, .05):
        ball("void", .03, T(x, -.62, .22), 0)
    fin("skull_beast")
    reset(1573)   # a little heap of skulls
    for x, y, z, a in ((-.24, .05, 0, .5), (.24, .08, 0, -.4), (.0, -.22, 0, .05), (.02, .02, .36, -.2)):
        skull(T(x, y, z, rz=a, rx=rnd.uniform(-.12, .1)), "bone" if z else "bone2", .5, z > 0, 1)
    fin("skulls")
    reset(1574)   # an arm, its hand still open
    tube("bone", [(-.55, 0, .0), (-.3, .02, .02), (-.05, .02, 0)], [.06, .04, .05], 5)
    for y in (-.03, .035):
        tube("bone", [(0, y, 0), (.36, y * .7, .01)], [.035, .028], 4)
    for k in range(5):
        a = -.6 + k * .3
        tube("bone2", [(.4, .0, .01), (.4 + .12 * math.cos(a), .12 * math.sin(a), .03), (.4 + .22 * math.cos(a), .22 * math.sin(a), -.01)], [.022, .018, .01], 3)
    fin("bone_arm", sink=None)
    reset(1575)   # a length of spine
    for k in range(9):
        x = -.44 + k * .11
        y = .06 * math.sin(k * .7)
        ball("bone" if k % 2 else "bone2", .06, T(x, y, .0), 0, (.8, 1.2, .9))
        tube("bone2", [(x, y, .02), (x - .02, y, .13)], [.03, .008], 3)
        for s in (-1, 1):
            tube("bone2", [(x, y, 0), (x, y + s * .13, .02)], [.028, .008], 3)
    fin("bone_spine", sink=None)
    reset(1576)   # ribs fallen flat, some gone
    tube("bone", [(0, .3, -.38), (0, .27, 0), (0, .3, .38)], .05, 5)
    for k in range(6):
        z = -.3 + k * .12
        for x in (-1, 1):
            if (k * 2 + x) % 5 == 0:
                continue
            tube("bone" if k % 2 else "bone2", [(0, .3, z), (x * .26, .22, z + .02), (x * .42, .02, z - .04), (x * .36, -.2 + .1 * (k % 2), z - .09)], [.035, .032, .028, .012], 4)
    fin("ribcage_b", sink=None)
    reset(1577)   # a warrior who sat down against his shield
    turned("wood", [(0, .42), (.05, .4)], 9, T(0, .3, .42, rx=R - .25))
    turned("iron", [(.03, .12), (.1, .04)], 7, T(0, .29, .43, rx=R - .25))
    ribs(T(0, .06, .1, rx=.15), .62)
    skull(T(.02, -.06, .62, rx=.45, ry=.2), "bone", .28, True, 1)
    box("bone2", .26, .13, .11, T(0, .05, .04), .02)
    for x in (-1, 1):
        tube("bone", [(x * .1, 0, .08), (x * .2, -.32, .24 if x > 0 else .06), (x * .2, -.6, .03)], [.035, .028, .02], 4)
        tube("bone", [(x * .15, .02, .55), (x * .28, -.08, .32), (x * .2, -.28, .15)], [.03, .024, .016], 4)
    fin("sitting_dead")
    reset(1578)   # broken stone: a carved corner among it
    prism("pale", [(-.2, 0), (.12, 0), (.12, .08), (.02, .08), (.02, .16), (-.1, .16), (-.1, .22), (-.2, .22)], -.09, .09, T(.02, .03, 0, rz=.5, ry=.2), .008, .005)
    for i in range(6):
        a = i * 1.05
        box("stone2" if i % 2 else "stone", rnd.uniform(.06, .13), .08, .06, T(.21 * math.cos(a), .19 * math.sin(a), 0, rz=a), .01, .012)
    fin("debris_carved", moss=.3)
    reset(1579)   # a toppled drum of a column
    turned("stone", [(-.16, .11), (.16, .108)], 9, T(0, 0, .1, ry=R, rz=.3), .005)
    for i in range(6):
        a = i * 1.05 + .4
        box("stone2", rnd.uniform(.05, .11), .07, .05, T(.22 * math.cos(a), .2 * math.sin(a), 0, rz=a), .008, .01)
    fin("debris_drum", moss=.4)
    reset(1580)   # rusted iron: a helm, a hinge, nails
    turned("rust", [(0, .13), (.06, .135), (.14, .11), (.19, .05)], 8, T(-.06, .05, 0, rx=.35))
    box("void", .15, .02, .025, T(-.06, -.085, .05), 0)
    box("rust", .3, .05, .02, T(.12, -.12, 0, rz=.6), .004)
    for i in range(6):
        a = i * 1.1
        tube("iron", [(.22 * math.cos(a), .2 * math.sin(a), .01), (.22 * math.cos(a) + .06, .2 * math.sin(a) + .03, .01)], .008, 3)
    fin("debris_iron")


def more_lights(out):
    fin = lambda n, **k: done(n, out, "window", moss=0, dist=.35, **k)
    reset(1591)   # five candles run together on a slab
    box("stone2", .6, .5, .07, T(rz=.2), .02, .008)
    for x, y, h, r in ((0, .05, .7, .1), (-.18, .0, .42, .09), (.18, .06, .5, .08), (.08, -.14, .24, .08), (-.1, -.15, .15, .08)):
        candle(T(x, y, .06), h, r, h > .2)
    turned("page", [(.06, .28), (.09, .2)], 8, None, .015)
    fin("candles_slab")
    reset(1592)   # candles in the eyes and crown of a skull
    skull(T(0, 0, 0), "bone2", .62, True, 1)
    candle(T(0, .05, .55), .28, .07)
    for x in (-1, 1):
        candle(T(x * .3, -.1, 0), .28 if x > 0 else .16, .06)
    fin("candles_skull")
    reset(1593)   # a tall iron pricket, three legged
    for k in range(3):
        a = k * math.tau / 3
        tube("iron", [(.17 * math.cos(a), .17 * math.sin(a), 0), (.03 * math.cos(a), .03 * math.sin(a), .14)], .018, 4)
    tube("iron", [(0, 0, .1), (0, 0, .55)], .022, 5)
    turned("iron", [(.52, .04), (.56, .12), (.59, .12)], 8)
    candle(T(0, 0, .57), .2, .045)
    fin("taper_iron")
    reset(1594)   # a wall lamp: an iron hand holding a bowl of fire, same foot as the wall torch
    box("iron", .2, .05, .42, T(0, -.03, -.2), .012)
    tube("iron", [(0, -.05, -.05), (0, -.24, -.02), (0, -.36, .16)], [.055, .05, .06], 6)
    turned("iron", [(.12, .06), (.2, .17), (.32, .21), (.32, .16)], 8, T(0, -.38))
    for k in range(4):
        a = -.2 + k * 1.1
        tube("iron", [(.08 * math.cos(a), -.38 + .08 * math.sin(a), .14), (.21 * math.cos(a), -.38 + .21 * math.sin(a), .22), (.22 * math.cos(a), -.38 + .22 * math.sin(a), .36)], .022, 4)
    blaze(T(0, -.38, .28), .14, .52)
    done("torch_hand", out, "fire", moss=0, dist=.4, sink=None)
    reset(1595)   # a skull bracket with the fire in its open crown
    box("iron", .26, .06, .3, T(0, -.03, -.1), .015)
    tube("iron", [(0, -.05, 0), (0, -.32, .02)], .035, 5)
    skull(T(0, -.36, .0), "bone", .4, True, 1)
    turned("iron", [(.3, .14), (.36, .17), (.36, .13)], 8, T(0, -.35))
    blaze(T(0, -.35, .34), .13, .5)
    done("torch_skull", out, "fire", moss=0, dist=.4, sink=None)
    reset(1596)   # a fire basket on a post
    tube("iron", [(0, 0, 0), (0, 0, .62)], .035, 6)
    for k in range(4):
        a = k * R + .4
        tube("iron", [(0, 0, .12), (.28 * math.cos(a), .28 * math.sin(a), 0)], .025, 4)
    for k in range(8):
        a = k * math.tau / 8
        tube("iron", [(.1 * math.cos(a), .1 * math.sin(a), .6), (.25 * math.cos(a), .25 * math.sin(a), .74), (.27 * math.cos(a), .27 * math.sin(a), 1.0)], .016, 3)
    for z, r in ((.74, .25), (.96, .27)):
        turned("rust", [(z, r), (z + .03, r + .005)], 8)
    turned("soot", [(.62, .12), (.8, .2)], 8)
    blaze(T(0, 0, .82), .2, .64, 6)
    done("fire_basket", out, "fire", moss=0, dist=.4)


# ---------------------------------------------------------------- each gate's own pieces
def more_sets(out):
    fin = lambda n, light=None, **k: done(n, out, light, moss=k.pop("moss", .3), dist=k.pop("dist", .8), **k)
    # --- the warren
    def bank(seed):
        reset(seed)
        for x, z, s in ((-.6, .15, .7), (.5, .1, .85), (.05, .8, .8), (-.45, 1.4, .62), (.4, 1.35, .66), (0, 1.95, .5)):
            ball("dirt", s, T(x, .15 + rnd.uniform(-.05, .1), z, rz=rnd.uniform(0, 6)), 2, (1.05, .75, .95), .06)
    bank(1601)   # shored with planks, some sprung
    for i in range(5):
        box("wood" if i % 2 else "beam", 1.5, .07, .24, T(rnd.uniform(-.06, .06), -.64 + i * .05, .15 + i * .36, ry=rnd.uniform(-.09, .09), rx=-.12), .01, .012)
    for x in (-.6, .62):
        tube("wood", [(x, -.78, 0), (x, -.5, 2.05)], .075, 5, None, .01)
    fin("earth_shored", gain=1.9)
    bank(1602)   # a cut face full of old bones
    for i in range(13):
        x, z = rnd.uniform(-.65, .65), rnd.uniform(.2, 1.7)
        y = -.6 + z * .08
        d = Vector((rnd.uniform(-.2, .2), -.04, rnd.uniform(-.15, .15)))
        tube("bone2", [Vector((x, y, z)) - d, Vector((x, y - .05, z)) + d], .03, 4)
    for x, z, s in ((-.3, .95, .4), (.36, .5, .34), (.3, 1.4, .3)):
        skull(T(x, -.62, z, rz=x), "bone2", s, False, 1)
    fin("earth_bones", gain=1.9)
    bank(1603)   # a great root forcing through
    tube("beam", [(-.8, -.3, 2.2), (-.35, -.68, 1.6), (.15, -.74, .9), (.3, -.95, .2), (.75, -1.1, 0)], [.2, .19, .15, .1, .02], 7, None, .015)
    for a in (((-.3, -.7, 1.5), (-.6, -.8, .9), (-.75, -.85, .2)), ((.1, -.75, 1.0), (.5, -.74, .8), (.8, -.66, .95)), ((.2, -.75, .8), (-.1, -.92, .4), (-.2, -1.05, 0))):
        tube("beam", a, [.1, .06, .012], 5)
    for k in range(4):
        turned("cap", [(0, .03), (.02, .1), (.05, .05)], 6, T(-.4 + k * .16, -.82, 1.45 - k * .24))
    fin("earth_root", gain=1.9)
    reset(1604)   # a prop that has failed: one post snapped, the beam down
    tube("wood", [(-.62, 0, 0), (-.58, 0, 2.15)], [.1, .085], 6, None, .008)
    tube("wood", [(.62, 0, 0), (.6, .02, .9)], [.1, .09], 6, None, .012)
    for k in range(4):
        tube("wood", [(.6 + .04 * math.cos(k * R), .04 * math.sin(k * R), .85), (.6 + .07 * math.cos(k * R), .07 * math.sin(k * R), 1.05 + .06 * k)], [.03, .004], 3)
    box("wood", 1.75, .2, .18, T(.08, -.02, 1.55, ry=.5), .025, .012)
    tube("string", [(-.55, -.12, 2.05), (-.5, -.14, 1.5), (-.52, -.13, 1.1)], .015, 3)
    turned("string", [(1.98, .11), (2.08, .115)], 7, T(-.58))
    for i in range(5):
        ball("stone2", .12, T(.6 + .25 * math.cos(i * 1.3), .25 * math.sin(i * 1.3), .04), 1, (1, 1, .8), .02)
    fin("pit_prop_fallen")
    reset(1605)   # a nest built of stolen cloth and spoons, eggs of nothing good in it
    turned("thatch", [(0, .5), (.12, .58), (.24, .46), (.2, .3), (.08, .22)], 10, None, .035)
    for i in range(18):
        a = i * .7
        box(("canvas", "cloth", "thatch")[i % 3], .05, .4, .02, T(.45 * math.cos(a), .45 * math.sin(a), .12 + .05 * (i % 3), rz=a + .3, rx=rnd.uniform(-.3, .3)), 0, .01)
    for x, y in ((-.08, .05), (.1, .0), (.0, -.12)):
        ball("page", .09, T(x, y, .16), 1, (1, 1, 1.25))
    fin("nest_eggs", dist=.4)
    # --- the crypt
    reset(1611)   # a column still whole, chained round
    box("stone2", .95, .95, .2, T(rz=.05), .04, .015)
    turned("stone", [(.2, .46), (.36, .36)], 8)
    turned("stone", [(.36, .33), (2.9, .3)], 8, None, .008)
    turned("stone2", [(2.9, .33), (3.05, .48), (3.15, .48)], 8)
    box("stone2", .95, .95, .16, T(0, 0, 3.15), .03, .01)
    for k in range(3):
        P = [Vector((.37 * math.cos(a * R / 2 * 1.0), .37 * math.sin(a * R / 2 * 1.0), 1.0 + k * .45 + a * .05)) for a in range(9)]
        for a, b in zip(P, P[1:]):
            chain(a, b, 2, .03, "rust" if k == 1 else "iron")
    fin("drowned_chained", moss=.6)
    reset(1612)   # a column fallen in three
    for k, (x, a) in enumerate(((-.85, .1), (.0, -.06), (.85, .2))):
        turned("stone" if k % 2 else "stone2", [(-.36, .33), (.36, .32)], 9, T(x, .06 * (-1) ** k, .3, ry=R, rz=a), .014)
    box("stone2", .3, .95, .9, T(-1.35, 0, 0, ry=.2), .04, .02)
    for k in range(8):
        x = rnd.uniform(-1.1, 1.1)
        tube("moss_stone", [(x, -.05, .6), (x + .04, -.3, .45), (x, -.36, .12)], [.05, .04, .01], 3)
    fin("drowned_fallen", moss=.7)
    lay = Matrix(((1, 0, 0, 0), (0, 0, 1, 0), (0, 1, 0, 0), (0, 0, 0, 1)))
    reset(1613)   # a stone chest-tomb with its knight on the lid (same bed as the coffins: 1.9 by 3)
    box("stone2", 1.75, 3.0, .14, T(), .03, .01)
    box("stone", 1.5, 2.75, .5, T(0, 0, .14), .03, .008)
    for x in (-1, 1):
        for y in (-.9, 0, .9):
            prism("inset", arch(.5, .42, .95, 3, .2), -.02, .02, T(x * .755, y, 0, rz=x * R), 0)
    box("stone2", 1.7, 2.95, .13, T(0, 0, .64), .035, .008)
    rings("pale", [[Vector((w * math.cos(k * math.tau / 8), y, .78 + max(0, h * math.sin(k * math.tau / 8)))) for k in range(8)] for y, w, h in ((-1.2, .16, .16), (-.6, .2, .14), (.0, .28, .2), (.5, .36, .24), (.75, .3, .2))], None, 0, .006)
    ball("pale", .19, T(0, 1.0, .9), 1, (1, 1.15, .9))
    box("pale", .09, 1.25, .05, T(0, -.35, .96, rx=-.05), .01)
    box("pale", .4, .08, .05, T(0, .2, 1.0), .01)
    fin("coffin_effigy", moss=.5)
    reset(1614)   # lead, plain, soldered, a window over the face
    o = prism("steel", [(-.45, -1.45), (.45, -1.45), (.85, .5), (.5, 1.45), (-.5, 1.45), (-.85, .5)], 0, .7, None, .06, .01)
    o.data.transform(lay)
    o.data.flip_normals()
    for y in (-.95, -.2, .55):
        box("iron", 1.75 if y > .3 else 1.4, .09, .06, T(0, y, .68), .01)
    box("moon", .42, .34, .03, T(0, 1.0, .7), 0)
    skull(T(0, .92, .5, rx=-1.45), "bone2", .3, False, 1)
    for x in (-1, 1):
        for y in (-.7, .4):
            tube("iron", [(x * .72, y - .12, .4), (x * .86, y, .34), (x * .72, y + .12, .4)], .025, 4)
    fin("coffin_lead", moss=.3)
    reset(1615)   # smashed open from within
    for x in (-1, 1):
        prism("wood", [(-1.45, 0), (1.45, 0), (1.45, .55), (.7, .6), (.3, .25), (-.2, .5), (-1.45, .6)], -.05, .05, T(x * .68, 0, 0, rz=R + x * -.08), .01, .012)
    box("wood", 1.0, .1, .58, T(0, -1.42, 0), .01, .01)
    box("wood", .95, .1, .5, T(0, 1.42, 0, rx=-.2), .01, .01)
    box("leather", 1.25, 2.75, .08, T(), 0, .01)
    for i in range(8):
        box("wood", rnd.uniform(.15, .3), rnd.uniform(.5, 1.1), .06, T(rnd.uniform(-1.0, 1.0), rnd.uniform(-1.3, 1.3), .1 + .05 * i, rz=rnd.uniform(0, 3), rx=rnd.uniform(-.25, .25), ry=rnd.uniform(-.25, .25)), .008, .015)
    fin("coffin_burst")
    # --- the barrow
    reset(1621)   # a cairn over the dead, a spear set in it
    for ring_, (n, q, z) in enumerate(((13, 1.25, .05), (10, .95, .4), (8, .65, .75), (5, .34, 1.05), (1, 0, 1.3))):
        for k in range(n):
            a = k * math.tau / n + ring_ * .3
            ball("stone" if (k + ring_) % 3 else "stone2", rnd.uniform(.3, .42), T(q * math.cos(a), .15 + q * math.sin(a), z, rz=a), 1, (1.1, .9, .65), .04)
    ball("dirt", 1.05, T(0, .15, .1), 1, (1.05, 1.05, .95), .05)
    tube("wood", [(.1, .15, .9), (.3, .1, 2.5)], .04, 5)
    prism("rust", [(-.09, 0), (0, -.1), (.09, 0), (0, .34)], -.02, .02, T(.3, .1, 2.5, ry=.12), .004)
    prism("cloth", [(0, 0), (.42, -.05), (.36, -.4), (.1, -.32)], -.01, .01, T(.26, .1, 2.25, ry=.12), 0, .015)
    skull(T(-.15, -1.15, .1, rz=.2), "bone2", .36, True, 1)
    fin("barrow_cairn", moss=.15, gain=1.7)
    reset(1622)   # a mound fallen in, its stones showing like teeth
    ball("dirt", 1.5, T(0, .35, -.4), 2, (1.05, .95, 1.0), .08)
    for k in range(9):
        a = -2.8 + k * .32
        h = rnd.uniform(.7, 1.3)
        rings("stone" if k % 2 else "stone2", [[Vector((1.05 * math.cos(a) + x * w, .25 + 1.05 * math.sin(a) + y * w * .6, z)) for x, y in ((-1, -1), (1, -.8), (.8, 1), (-.9, .9))] for z, w in ((0, .2), (h * .6, .17), (h, .07))], None, .02, .03)
    box("stone2", 1.4, .5, .24, T(.1, -.7, .5, ry=.5, rx=.2), .05, .03)
    turned("void", [(0, .5), (.03, .5)], 8, T(0, .15, .98))
    bones_heap(.1, -1.25, .35, 7, 0, 1)
    fin("barrow_fallen", moss=.15, gain=1.8)
    for i, (h, w) in enumerate(((1.9, .2), (1.2, .34))):
        reset(1623 + i)   # standing stones: a tall one holed through, a squat one with a face
        s = rings("stone2", [[Vector((x * w * q + o, y * w * .65 * q, z)) for x, y in ((-1, -.8), (.7, -1), (1, .7), (-.7, 1))] for z, q, o in ((0, 1.1, 0), (h * .5, 1.05, .02), (h * .86, .85, -.02), (h, .4, -.05))], None, .03, .012)
        if i == 0:
            cut(s, prism("void", [(.1 * math.cos(k * 1.05), h * .7 + .13 * math.sin(k * 1.05)) for k in range(6)], -1, 1, None, 0, keep=False))
            tube("string", [(-.1, -.16, h * .7), (-.14, -.2, h * .45), (-.12, -.18, h * .28)], .015, 3)
            ball("bone2", .06, T(-.12, -.19, h * .25), 0)
        else:
            for x in (-1, 1):   # a long worn face, its eyes shut
                box("void", .13, .05, .03, T(x * .12, -.235, h * .66, ry=x * .25), 0)
                box("stone", .17, .06, .05, T(x * .12, -.235, h * .7, ry=x * .3), .01)
            box("void", .05, .06, .26, T(0, -.255, h * .26), 0, 0, .6)
        for k in range(4):
            box("stone2", .16, .14, .1, T(.36 * math.cos(k * 1.7), .3 * math.sin(k * 1.7), 0, rz=k), .02, .02)
        fin("standing_stone" + ("_holed", "_face")[i])
    reset(1625)   # a pyre burnt down
    ball("soot", .42, T(), 1, (1.1, 1, .4), .04)
    for k in range(7):
        a = k * .9
        tube("soot", [(.5 * math.cos(a), .5 * math.sin(a), .04), (-.12 * math.cos(a), -.12 * math.sin(a), .3 + .05 * (k % 3))], [.06, .035], 5, None, .012)
    for i in range(6):
        ball("furnace", .035, T(.25 * math.cos(i), .25 * math.sin(i * 1.1), .16), 0)
    skull(T(.05, -.42, .02, rz=.3), "soot", .22, False, 1)
    fin("ash_pyre", "furnace", moss=0, dist=.4)
    # --- the cathedral
    reset(1631)   # a bench with its hymn books left on it, and one with a carved end
    for x in (-1, 1):
        box("beam", .12, .72, .42, T(x * .84), .02, .006)
    for y in (-.19, .19):
        box("wood", 2.0, .35, .09, T(0, y, .4), .015, .008)
    book(T(-.4, 0, .49, rz=.3), "leather", .3, .22, .06)
    book(T(-.38, .02, .55, rz=-.2), "cloth", .28, .2, .05)
    box("page", .3, .24, .015, T(.5, -.08, .49, rz=.2), 0, .005)
    fin("bench_books", moss=0)
    reset(1632)
    for x in (-1, 1):
        prism("beam", [(-.36, 0), (.36, 0), (.36, .45), (.2, .72), (0, .78), (-.2, .72), (-.36, .45)], -.06, .06, T(x * .92, 0, 0, rz=R), .02, .006)
        turned("gold", [(0, .1), (.03, .1)], 8, T(x * .99, 0, .52, ry=x * R))
    box("wood", 1.75, .6, .08, T(0, 0, .38), .015, .008)
    box("beam", 1.75, .08, .2, T(0, .1, .14), .01)
    box("cloth", 1.5, .4, .05, T(0, 0, .46), .02, .012)
    fin("bench_carved", moss=0)
    # --- the orchard
    for i in range(2):
        reset(1641 + i)   # iron trees: one split in two and wired together, one a stake hung with cages
        if i == 0:
            for s in (-1, 1):
                tube("rust", [(0, 0, 0), (s * .16, .02, .8), (s * .5, 0, 1.7), (s * .62, .1, 2.7)], [.17, .13, .1, .02], 6, None, .012)
                for k in range(5):
                    a = k * 1.7 + s
                    z = 1.1 + k * .32
                    p = Vector((s * (.25 + k * .1), .02, z))
                    e = p + Vector((math.cos(a) * .7, math.sin(a) * .6, .35))
                    tube("rust", [p, p.lerp(e, .5) + Vector((0, 0, .08)), e], [.05, .035, .008], 4)
                    for q in (.4, .65, .85):
                        c = p.lerp(e, q)
                        tube("iron", [c, c + Vector((math.sin(a) * .1, -math.cos(a) * .1, .12))], [.018, .003], 3)
            for z in (.7, .85, 1.0):
                tube("iron", [(-.2, -.14, z), (0, -.2, z + .03), (.2, -.14, z), (.2, .14, z), (-.2, .14, z)], .02, 3)
            chain((-.5, 0, 1.9), (.5, 0, 1.9), 9, .025, "iron", .35)
        else:
            tube("rust", [(0, 0, 0), (.03, 0, 1.4), (0, 0, 3.0)], [.16, .12, .015], 6, None, .01)
            for k in range(4):
                a = k * R + .5
                z = 1.75 + .28 * (k % 2)
                e = Vector((.85 * math.cos(a), .85 * math.sin(a), z + .25))
                tube("rust", [(0, 0, z), e * .6 + Vector((0, 0, z * .42)), e], [.06, .045, .02], 5)
                g = .35 + .2 * (k % 2)
                chain(e, e - Vector((0, 0, g)), 4, .02)
                q = T(e.x, e.y, e.z - g - .42)
                for zz, r in ((0, .15), (.2, .17), (.36, .1)):
                    turned("iron", [(zz, r), (zz + .02, r)], 6, q)
                for b in range(6):
                    c, s = math.cos(b * 1.047), math.sin(b * 1.047)
                    tube("iron", [(.15 * c, .15 * s, 0), (.17 * c, .17 * s, .2), (.02 * c, .02 * s, .42)], .01, 3, q)
                ball("cloth" if k % 2 else "bone2", .09, q @ T(0, 0, .1), 1)
            for k in range(14):
                a, z = k * 2.4, .4 + k * .17
                tube("iron", [(.1 * math.cos(a), .1 * math.sin(a), z), (.28 * math.cos(a), .28 * math.sin(a), z + .1)], [.025, .003], 3)
        for k in range(5):
            a = k * 1.26 + .3
            tube("rust", [(.1 * math.cos(a), .1 * math.sin(a), .22), (.35 * math.cos(a), .35 * math.sin(a), .06), (.62 * math.cos(a), .62 * math.sin(a), 0)], [.07, .05, .012], 4)
        fin("iron_tree" + ("_split", "_cages")[i], moss=.1)
    reset(1643)   # the spear fence, some down and a scythe hung through it
    for i in range(7):
        x = -.86 + i * .287
        if i == 3:
            continue
        h, t = (1.35, 0) if i not in (2, 5) else (1.1, .22 * (1 if i == 2 else -1))
        M = T(x, 0, 0, ry=t)
        tube("iron", [(0, 0, 0), (0, 0, h)], .024, 5, M)
        prism("rust", [(-.055, h), (0, h - .05), (.055, h), (0, h + .26)], -.012, .012, M, .004)
    box("iron", 2.0, .05, .05, T(0, .02, .32), .008)
    box("iron", .9, .05, .05, T(-.55, .02, 1.02), .008)
    box("iron", .8, .05, .05, T(.62, .02, .95, ry=.12), .008)
    tube("wood", [(-.2, -.08, .1), (.25, -.1, 1.55)], .025, 5)
    tube("steel", [(.24, -.1, 1.52), (.0, -.12, 1.66), (-.35, -.12, 1.52)], [.045, .035, .004], 4)
    fin("spear_fence_down", moss=.15, dist=.5)
    # --- the throne
    def hung(cols, tear, mark):
        M = T(0, -.52)
        tube("beam", [(-.72, 0, 3.6), (.72, 0, 3.6)], .05, 6, M)
        for x in (-1, 1):
            ball("gold", .08, M @ T(x * .72, 0, 3.6), 0)
            tube("iron", [(x * .5, 0, 3.6), (x * .5, .3, 3.68)], .025, 4, M)
        n = 8
        for i in range(n):
            x0, x1 = -.65 + 1.3 * i / n, -.65 + 1.3 * (i + 1) / n
            d0, d1 = .035 * math.sin(i * 1.9), .035 * math.sin((i + 1) * 1.9)
            lo = tear(i, n)
            rings(cols[i % len(cols)], [[Vector((x0, d0, z)), Vector((x1, d1, z + q)), Vector((x1, d1 + .02, z + q)), Vector((x0, d0 + .02, z))] for z, q in ((lo, rnd.uniform(-.15, .15)), (3.55, 0))], M)
        mark(M)
    reset(1651)   # torn to ribbons, a crowned skull burnt out of it
    hung(("cloth", "wine", "cloth"), lambda i, n: .8 + rnd.uniform(0, 1.2), lambda M: [prism("gold", [(-.3, 2.6), (-.3, 3.0), (-.15, 2.8), (0, 3.1), (.15, 2.8), (.3, 3.0), (.3, 2.6)], -.07, -.055, M, 0)])
    fin("banner_torn", moss=0, sink=None)
    reset(1652)   # black, with a pale hand
    hung(("ink", "black", "ink", "black"), lambda i, n: .62 + .12 * abs(i - n / 2 + .5), lambda M: [prism("pale", [(-.2, 1.7), (.18, 1.7), (.24, 2.15), (-.24, 2.15)], -.07, -.055, M, .01)] + [box("pale", .09, .02, (.5, .62, .58, .44)[k], M @ T(-.19 + k * .125, -.062, 2.12), .01) for k in range(4)] + [tube("pale", [(.2, -.062, 1.85), (.42, -.062, 2.15)], [.06, .04], 4, M)])
    for z in (1.4,):
        box("gold", 1.2, .02, .05, T(0, -.575, z), 0)
    fin("banner_hand", moss=0, sink=None)
    reset(1653)   # gold: a spilled urn of it, and a chest gone under
    ball("gold", .42, T(.1, 0, 0), 2, (1.2, .95, .4), .03)
    turned("gold", [(0, .08), (.06, .18), (.24, .22), (.34, .12), (.4, .15), (.4, .11)], 9, T(-.25, .05, .32, ry=-1.9))
    for i in range(30):
        a, q = i * 2.4, .1 + .56 * math.sqrt(i / 30)
        turned("gold", [(0, .05), (.014, .05)], 6, T(q * math.cos(a) * 1.1, q * math.sin(a), max(0, .18 * (1 - (q / .5) ** 2)), rx=rnd.uniform(-.5, .5), ry=rnd.uniform(-.4, .4)))
    fin("gold_urn", moss=0, dist=.3)
    reset(1654)
    ball("gold", .55, T(), 2, (1.1, 1, .38), .03)
    box("wood", .8, .5, .34, T(-.05, .1, .08, ry=.22, rz=.3), .015, .006)
    for x in (-.28, .28):
        box("iron", .08, .54, .36, T(-.05, .1, .08, ry=.22, rz=.3) @ T(x), 0)
    ball("gold", .3, T(-.05, .1, .4), 1, (1.1, .7, .45), .03)
    turned("gold", [(0, .13), (.06, .14)], 8, T(.36, -.3, .12, rx=.4))
    for k in range(5):
        prism("gold", [(-.03, 0), (.03, 0), (0, .1)], -.008, .008, T(.36, -.3, .12, rx=.4) @ T(rz=k * 1.257) @ T(0, -.135, .05), 0)
    for i in range(20):
        a, q = i * 2.4, .2 + .5 * math.sqrt(i / 20)
        turned("gold", [(0, .05), (.014, .05)], 6, T(q * math.cos(a), q * math.sin(a), max(0, .16 * (1 - (q / .55) ** 2)), rx=rnd.uniform(-.5, .5)))
    fin("gold_chest", moss=0, dist=.3)
    # --- the abbey: cases as wide as the great bookcase (1.8 by 2.9)
    def case(fill, h=2.5, w=1.8):
        box("soot", w - .1, .08, h, T(0, .2, .1), 0)
        for x in (-w / 2, w / 2):
            box("beam", .13, .5, h + .1, T(x), .015, .005)
            box("beam", .18, .56, .14, T(x), .015)
        box("beam", w + .2, .56, .1, T(0, 0, h + .1), .02)
        fill(w)
    reset(1661)   # its boards given way, the books slid to the floor
    def spilt(w):
        for i in range(5):
            z = .12 + i * .47
            t = (0, 0, .16, -.2, 0)[i]
            box("wood", w - .1, .46, .05, T(0, 0, z, ry=t), 0, .004)
            if t == 0:
                books(-w / 2 + .1, .1 if i == 4 else w / 2 - .4, z + .05, 0, .4, .25, .28)
    case(spilt)
    for i in range(16):
        a = rnd.uniform(-2.7, -.4)
        q = rnd.uniform(.35, .75)
        book(T(q * 1.1 * math.cos(a), -.1 + q * math.sin(a), .04 * (i % 3), rz=i * 1.3, rx=rnd.uniform(-.2, .2)), ("leather", "ink", "cloth", "moss_stone")[i % 4], .28, .2, .06)
    prism("beam", [(-.9, 2.7), (.9, 2.7), (0, 3.05)], -.2, -.1, None, .015)
    fin("great_bookcase_fallen", moss=0, dist=.5)
    reset(1662)   # jars, skulls and instruments behind iron lattice
    def cabinet(w):
        for i in range(5):
            z = .12 + i * .58
            box("wood", w - .1, .46, .05, T(0, 0, z), 0, .004)
            for k in range(5 if i < 4 else 0):
                x = -.7 + k * .35
                if (i + k) % 4 == 0:
                    skull(T(x, -.05, z + .05), "bone" if k % 2 else "bone2", .28, True, 1)
                elif (i + k) % 4 == 2:
                    turned("brew", [(0, .1), (.28, .1)], 7, T(x, -.04, z + .05))
                    turned("iron", [(.28, .11), (.33, .08)], 7, T(x, -.04, z + .05))
                else:
                    turned("rust" if k % 2 else "stone2", [(0, .06), (.1, .12), (.24, .1), (.3, .05), (.34, .07)], 7, T(x, -.05, z + .05))
        for x in (-.45, .45):
            tube("iron", [(x, -.27, .1), (x, -.27, 2.55)], .018, 3)
        for z in (.7, 1.3, 1.9):
            tube("iron", [(-.85, -.27, z), (.85, -.27, z)], .018, 3)
    case(cabinet)
    for x in (-.55, 0, .55):
        prism("beam", arch(.4, 2.75, .95, 3, 2.68), -.22, -.1, T(x), .012)
    fin("great_cabinet", "brew", moss=0, dist=.5)
    reset(1663)   # scrolls in a lattice of diamonds
    def lattice(w):
        for i in range(-3, 9):
            for s in (-1, 1):
                a, b = Vector((-.85, -.06, .1 + i * .42)), Vector((.85, -.06, .1 + i * .42 + 1.7))
                if s < 0:
                    a.x, b.x = .85, -.85
                p = [a.lerp(b, t) for t in (max(0, (.12 - a.z) / 1.7), min(1, (2.55 - a.z) / 1.7))]
                if p[1].z - p[0].z > .1:
                    box("beam", .04, .4, (p[1] - p[0]).length, Matrix.Translation(p[0]) @ T(ry=s * R / 2), 0)
        for i in range(26):
            x = rnd.uniform(-.72, .72)
            z = rnd.uniform(.25, 2.35)
            tube("page" if i % 4 else "leather", [(x, .1, z), (x, -.24 - rnd.uniform(0, .08), z)], .055, 6)
    case(lattice)
    skull(T(-.5, 0, 2.7, rz=.3), "bone", .34, True, 1)
    candle(T(.4, 0, 2.7), .2, .05, False)
    candle(T(.56, -.05, 2.7), .12, .05, False)
    fin("great_scrolls", moss=0, dist=.5)


ALL = (more_floors, more_walls, more_pillars, more_stores, more_bones, more_lights, more_sets)
