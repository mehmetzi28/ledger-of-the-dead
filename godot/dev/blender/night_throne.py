"""The Throne of Ash by night: the dead who kneel, wait in line and sit at the king's table, the court's robes, forty
portraits of one man, a wall of names, the chain, and three clips (kneel_down, kneel, sit) for the shared rig.
Fronts look to -y (the game's +z). scripts/night_throne.gd places them."""
import math
import bpy
from mathutils import Vector, Matrix
from kit import *
import bodies
from rooms import loop, turned, candle, bay, book, done as _done
from sets import chain
from clips import P, REST, LOW, GUARD, keys, breathe, bake

R = math.pi / 2


def done(name, out, light=None, moss=0, dist=.6, sink=0, **k):
    _done(name, out, light, moss=moss, dist=dist, sink=sink, **k)


def drift(w, d, h, n=5, y=0.0, x=0.0):
    """Ash, blown into a low heap."""
    for i in range(n):
        ball("shroud2" if i % 3 else "stone2", 1, T(x + rnd.uniform(-w, w) * .6, y + rnd.uniform(-d, d) * .5, 0, rz=rnd.uniform(0, 3)), 2, (w * rnd.uniform(.35, .6), d * rnd.uniform(.5, .8), h * rnd.uniform(.5, 1)), .012)


def fold(col, rows, n=11, pleat=.02):
    """Cloth over a body: (centre, half width, half depth) from the ground up, pleated."""
    out = []
    for k, (c, w, d) in enumerate(rows):
        f = pleat * (1 - k / len(rows))
        out.append([Vector(c) + Vector(((w + (f if i % 2 else -f)) * math.cos(i * math.tau / n), (d + (f if i % 2 else -f)) * math.sin(i * math.tau / n), 0)) for i in range(n)])
    return rings(col, out, None, 0, .008)


def arm(col, a, b, c, r=.045, hand="bone"):
    tube(col, [a, b, c], [r * 1.5, r * 1.3, r * 1.7], 6)
    ball(hand, r * 1.1, T(*c), 1, (1.2, 1.4, .7), .004)


# ---------------------------------------------------------------- the dead who are here
def kneelers(out):
    """On their knees with the forehead on the stone: a robed one, one in rags, a guard with his helm still on."""
    for k, (name, cloth, under) in enumerate((("thr_kneeler_a", "dyed", "shroud2"), ("thr_kneeler_b", "wine2", "leather"), ("thr_kneeler_c", "shroud2", "iron"))):
        reset(2001 + k)
        # hips over the heels, the back coming down to the head
        fold(cloth, [((0, .3, .0), .27, .3), ((0, .27, .16), .25, .27), ((0, .2, .33), .2, .21), ((0, .12, .42), .13, .12)])
        spine = [((0, .26, .3), .19, .15), ((0, .02, .37), .19, .15), ((0, -.2, .3), .2, .13), ((0, -.34, .2), .13, .1)]
        rows = []
        for (c, w, d) in spine:
            rows.append([Vector(c) + Vector((w * math.cos(i * math.tau / 9), -.3 * d * math.sin(i * math.tau / 9), d * math.sin(i * math.tau / 9))) for i in range(9)])
        rings(cloth if k != 2 else under, rows, None, 0, .008)
        for i in range(5):   # what shows of the back through the cloth
            box("bone2", .05, .06, .035, T(0, .2 - i * .11, .47 - .02 * i - (.05 if i > 2 else 0), rx=-.2), .01, .004)
        if k == 2:
            turned("steel", [(0, .1), (.1, .125), (.2, .11), (.27, .05)], 8, T(0, -.42, .13, rx=2.3), .004)
            for x in (-1, 1):
                ball("steel", .1, T(x * .2, -.2, .31), 1, (1, 1.1, .8), .006)
        else:
            skull(T(0, -.42, .27, rx=2.2), "bone" if k else "pale", .27, False, 1)
        for x in (-1, 1):   # hands flat on the floor beside it
            arm(cloth, (x * .19, -.2, .28), (x * .3, -.34, .1), (x * .2, -.58, .04))
            box("bone2", .07, .16, .04, T(x * .11, .58, .02), .01)
        drift(.4, .4, .05, 3)
        done(name, out)


def waiting(out):
    """Petitioners: they stand, paper in hand, and have stood so long that the ash has settled on them."""
    for k, (name, cloth, lean) in enumerate((("thr_petitioner_a", "leather", .05), ("thr_petitioner_b", "dyed", -.04))):
        reset(2011 + k)
        fold(cloth, [((0, 0, 0), .24, .2), ((0, .01, .4), .2, .16), ((lean * .4, .02, .8), .15, .12), ((lean, .02, 1.15), .2, .13), ((lean, 0, 1.32), .13, .1), ((lean, 0, 1.4), .05, .05)], pleat=.028)
        skull(T(lean, -.04, 1.38, rx=.22, rz=.1 - k * .3), "bone" if k else "bone2", .3, True, 1)
        if k:   # a hat held against the chest
            turned("soot", [(0, .16), (.02, .16), (.03, .09), (.13, .08)], 8, T(-.06, -.24, 1.05, rx=R))
        else:
            fold("shroud", [((lean, .01, 1.24), .19, .14), ((lean, .02, 1.42), .15, .14), ((lean, .05, 1.62), .14, .14), ((lean, .06, 1.72), .06, .06)], 9, .006)
        for x in (-1, 1):
            arm(cloth, (lean + x * .19, 0, 1.24), (x * .27, -.06, .98), (x * .1, -.25, 1.02 + (.04 if x > 0 else 0)))
        box("page", .2, .012, .28, T(.05, -.29, .96, rx=-.35, rz=.1), 0, .004)
        for i in range(4):
            box("ink", .13 - i % 2 * .03, .004, .012, T(.05, -.282 - .022 * i + .02, 1.17 - i * .05, rx=-.35, rz=.1), 0)
        for x in (-1, 1):
            ball("shroud2", .1, T(lean + x * .14, .01, 1.31), 1, (1.1, 1, .3), .01)
        drift(.34, .3, .07, 4)
        done(name, out)


def guests(out):
    """Seated at the king's table, very straight: a lady, a lord. The chair is theirs."""
    for k, (name, cloth, trim) in enumerate((("thr_guest_a", "wine2", "gold"), ("thr_guest_b", "dyed2", "gold"))):
        reset(2021 + k)
        box("black", .5, .46, .07, T(0, .08, .44), .015)
        for x in (-1, 1):
            for y in (-.12, .28):
                box("black", .06, .06, .45, T(x * .21, y, 0), .01)
        prism("black", [(-.25, 0), (.25, 0), (.25, .95), (0, 1.15), (-.25, .95)], .27, .33, T(0, 0, .45), .012)
        fold(cloth, [((0, -.34, .02), .22, .12), ((0, -.33, .3), .2, .12), ((0, -.28, .5), .19, .14)], 9, .02)
        fold(cloth, [((0, -.05, .5), .21, .27), ((0, 0, .62), .17, .2), ((0, .05, .8), .13, .1), ((0, .05, 1.02), .19, .12), ((0, .04, 1.14), .1, .08)], 10, .008)
        skull(T(0, 0, 1.17, rz=(-.5, .5)[k]), "bone", .29, True, 1)
        turned(trim, [(0, .105), (.05, .11)], 9, T(0, .0, 1.4, rz=k))
        for i in range(5):
            a = i * math.tau / 5
            prism(trim, [(-.02, 0), (.02, 0), (0, .1)], -.006, .006, T(.1 * math.cos(a), .1 * math.sin(a), 1.44, rz=a + R), 0)
        turned("page", [(0, .15), (.05, .19), (.08, .17)], 10, T(0, .03, 1.08), .01)
        for x in (-1, 1):
            arm(cloth, (x * .18, .04, 1.03), (x * .27, -.1, .78), (x * .16, -.38, .72))
        done(name, out)


# ---------------------------------------------------------------- what stands in the rooms
def table(out):
    """The king's table: a cloth to the floor, plates of gold, and ash served on every one."""
    reset(2031)
    box("black", 4.4, 1.0, .08, T(0, 0, .68), .02)
    for x in (-1.9, 1.9):
        box("black", .3, .7, .68, T(x, 0, 0), .04)
    n = 22
    for y in (-1, 1):
        row = [(-2.24 + 4.48 * i / n, y * (.52 + (.03 if i % 2 else 0)), .1 + rnd.uniform(0, .12)) for i in range(n + 1)]
        rows = [[Vector((a, b, z)) for a, b, z in row] + [Vector((a, b - y * .02, z)) for a, b, z in reversed(row)], [Vector((a, y * .52, .775)) for a, b, z in row] + [Vector((a, y * .5, .775)) for a, b, z in reversed(row)]]
        rings("wine2", rows, None, 0, .003)
    box("wine2", 4.5, 1.06, .02, T(0, 0, .765), 0)
    box("page", 4.5, .34, .012, T(0, 0, .785), 0)
    for i in range(5):
        for y in (-1, 1):
            M = T(-1.75 + i * .87, y * .32, .785)
            turned("gold", [(0, .12), (.012, .17), (.03, .18)], 10, M)
            ball("shroud2", .12, M @ T(0, 0, .02), 1, (1, 1, .55), .015)
            if (i + y) % 2:
                turned("gold", [(0, .05), (.02, .02), (.1, .02), (.13, .055), (.22, .065)], 7, M @ T(.27, .02, 0))
    for x in (-1.3, 0, 1.3):
        turned("gold", [(0, .09), (.03, .04), (.25, .025), (.28, .06)], 7, T(x, 0, .79))
        candle(T(x, 0, 1.07), .16, .035)
    M = T(.62, 0, .79)   # a roast of ash with a crown of bones
    turned("gold", [(0, .2), (.03, .3), (.05, .3)], 12, M)
    ball("stone2", .22, M @ T(0, 0, .06), 2, (1.15, .8, .8), .02)
    for i in range(7):
        tube("bone", [M @ Vector((-.16 + i * .055, 0, .15)), M @ Vector((-.2 + i * .068, 0, .36 - abs(i - 3) * .02))], [.018, .01], 4)
    done("thr_table", out, "window", dist=.5)


def robes(out):
    """A court robe on its stand: hollow, brushed, a collar of gold, a chain of office."""
    for k, (name, cloth) in enumerate((("thr_robe_a", "wine"), ("thr_robe_b", "dyed2"), ("thr_robe_c", "plaster"))):
        reset(2041 + k)
        turned("black", [(0, .24), (.06, .22), (.08, .05), (1.5, .035)], 8)
        fold(cloth, [((0, 0, .1), .36, .26), ((0, 0, .45), .3, .22), ((0, 0, .85), .22, .16), ((0, 0, 1.2), .26, .16), ((0, 0, 1.42), .24, .13), ((0, 0, 1.5), .1, .08)], 16, .035)
        fold("gold", [((0, 0, .13), .365, .265), ((0, 0, .19), .355, .258)], 16, .034)
        prism("gold", [(-.045, .2), (.045, .2), (.03, 1.42), (-.03, 1.42)], -.27, -.1, None, 0)
        turned("page", [(1.38, .24), (1.46, .22), (1.52, .14)], 12, None, .012)
        for x in (-1, 1):
            tube(cloth, [(x * .22, 0, 1.4), (x * .36, -.02, 1.1), (x * .4, -.06, .78)], [.09, .1, .15], 8)
            tube("gold", [(x * .4, -.058, .8), (x * .403, -.063, .76)], [.155, .158], 8)
        chain((-.18, -.13, 1.42), (.18, -.13, 1.42), 9, .02, "gold", .28)
        turned("gold", [(0, .07), (.02, .05)], 8, T(0, -.23, 1.1, rx=R))
        drift(.3, .25, .05, 3)
        done(name, out)


def portraits(out):
    """One man on one chair, three times: upright, sunk, and with his hands before his face. The back is bare wood."""
    for k in range(3):
        reset(2051 + k)
        w, h = .62, 1.75
        box("beam", w * 2, .05, h, T(0, .03, 0), 0)
        for x in (-1, 1):
            box("gold", .1, .12, h + .16, T(x * (w + .03), -.02, -.08), .025, .006)
        for z in (-.08, h - .02):
            box("gold", w * 2 + .16, .13, .1, T(0, -.02, z), .025, .006)
        prism("gold", [(-.2, 0), (.2, 0), (.1, .14), (0, .2), (-.1, .14)], -.07, .02, T(0, 0, h + .08), .02)
        for x in (-1, 1):
            box("wood", .08, .05, h, T(x * .4, .075, 0), .01)
        box("wood", 1.1, .05, .08, T(0, .075, h * .5), .01)
        box("soot", w * 2 - .02, .012, h, T(0, -.002, 0), 0)
        flat = lambda c, p, d=0: prism(c, p, -.018 - d, -.006, None, 0)
        s = (0, .12, .24)[k]   # how far he has sunk
        flat("inset", [(-.36, .12), (.36, .12), (.36, 1.42), (.2, 1.6), (0, 1.5), (-.2, 1.6), (-.36, 1.42)])
        flat("wine2", [(-.34 - s * .2, .1), (.34 + s * .2, .1), (.27, .62), (.24, 1.05 - s), (.12, 1.16 - s), (-.12, 1.16 - s), (-.24, 1.05 - s), (-.27, .62)], .004)
        flat("pale", [(-.085, 1.14 - s), (.085, 1.14 - s), (.1, 1.3 - s), (.06, 1.38 - s), (-.06, 1.38 - s), (-.1, 1.3 - s)], .01)
        flat("gold", [(-.1, 1.35 - s), (.1, 1.35 - s), (.12, 1.52 - s), (.05, 1.42 - s), (0, 1.56 - s), (-.05, 1.42 - s), (-.12, 1.52 - s)], .014)
        if k < 2:
            for x in (-1, 1):
                flat("void", [(x * .055 - .02, 1.25 - s), (x * .055 + .02, 1.25 - s), (x * .055 + .015, 1.285 - s), (x * .055 - .015, 1.285 - s)], .016)
                flat("pale", [(x * .22 - .05, .56), (x * .22 + .05, .56), (x * .22 + .04, .68), (x * .22 - .04, .68)], .01)
            flat("void", [(-.03, 1.18 - s), (.03, 1.18 - s), (.03, 1.195 - s + .02 * k), (-.03, 1.195 - s + .02 * k)], .016)
        else:
            for x in (-1, 1):
                flat("bone2", [(x * .06 - .045, 1.14 - s), (x * .06 + .045, 1.14 - s), (x * .05 + .04, 1.33 - s), (x * .05 - .04, 1.33 - s)], .022)
        flat("inset", [(-.33, .5), (.33, .5), (.33, .545), (-.33, .545)], .02)   # painted over: a line across his knees
        done("thr_portrait_" + "abc"[k], out, None, sink=None, dist=.3)


def names(out):
    """A wall bay covered in names, row on row, smaller towards the floor; and the same bay with one line lit by a hand's
    width of bare stone round it."""
    reset(2061)
    bay("plain")
    box("inset", 3.7, .1, 2.75, T(0, -.42, .5), .02)
    z = 3.12
    row = 0
    while z > .6:
        h = .085 - row * .0022
        x = -1.75
        while x < 1.7:
            ln = rnd.uniform(.12, .36)
            if rnd.random() < .93:
                box("pale" if rnd.random() < .7 else "bone2", min(ln, 1.75 - x), .012, h * .5, T(x + min(ln, 1.75 - x) / 2, -.476, z), 0)
            x += ln + .06
        z -= h + .035
        row += 1
    done("thr_wall_names", out, None, moss=0, dist=1.0)


def desk(out):
    """The writing desk: a slope worn by two elbows, quills by the dozen, and paper up to the seat."""
    reset(2066)
    for x in (-.62, .62):
        box("black", .16, .6, .74, T(x, 0, 0), .025)
        turned("gold", [(0, .04), (.05, .05), (.08, .02)], 6, T(x, -.28, .74))
    prism("beam", [(-.42, .72), (.36, .9), (.36, .96), (-.42, .78)], -.8, .8, T(0, 0, 0, rz=R), .012)
    M = T(0, -.03, .87, rx=.225)
    book_ = lambda s: box("page", .4, .52, .07, M @ T(s * .205, 0, 0, ry=s * -.06), .012)
    box("leather", .9, .6, .03, M @ T(0, 0, -.02), .012)
    for s in (-1, 1):
        book_(s)
        for i in range(8):
            if s < 0 or i < 1:   # the right page: one name, and then nothing more
                box("ink", .28 - (i * 7 % 3) * .05, .012, .003, M @ T(s * .205 - .02, .2 - i * .055, .072 + s * 0, ry=s * -.06), 0)
    for i in range(9):
        a = i * .7
        tube("page", [(.62 + .03 * math.cos(a), .2 + .03 * math.sin(a), .98), (.62 + .12 * math.cos(a), .2 + .12 * math.sin(a), 1.3 + .04 * (i % 3))], [.008, .02], 3)
    turned("soot", [(0, .06), (.08, .07), (.11, .04)], 7, T(.62, .2, .9))
    candle(T(-.64, .22, .93), .2, .05)
    candle(T(-.52, .27, .93), .11, .045)
    for i in range(26):   # sheets, let fall
        a = i * 2.4
        q = .5 + .55 * math.sqrt(i / 26)
        box("page", .22, .3, .008, T(q * math.cos(a) * 1.2, q * math.sin(a) * .8, .01 + .012 * (i % 4), rz=a * 1.7, rx=rnd.uniform(-.06, .06)), 0, .006)
    for i, (x, y) in enumerate(((-1.05, .1), (1.1, .15), (.95, -.3))):
        for j in range(5 - i):
            box("page", .3, .38, .07, T(x, y, .075 * j, rz=rnd.uniform(-.2, .2)), .006, .004)
    done("thr_desk", out, "window", dist=.5)


def links(out):
    """The chain: one length of it to hang or stand in a line, the plate it comes through, the plate it goes into."""
    reset(2071)
    def link(M, w=.17, h=.34, r=.045, c="iron"):
        n = 10
        pts = []
        for i in range(n + 1):
            a = i * math.tau / n
            pts.append(M @ Vector((w * math.cos(a) * (1 if abs(math.sin(a)) > .5 else .92), 0, h * .5 * math.sin(a) + (.07 if math.sin(a) > .01 else -.07 if math.sin(a) < -.01 else 0))))
        tube(c, pts, r, 5)
    for i in range(8):
        link(T(0, 0, .22 + i * .33, rz=R * (i % 2)), c="iron" if i % 3 else "rust")
    done("thr_chain", out, None, sink=None, dist=.3)
    reset(2072)
    turned("iron", [(0, .62), (.08, .58), (.12, .4)], 8)
    turned("void", [(.11, .24), (.125, .24)], 8)
    for i in range(8):
        a = i * math.tau / 8 + .2
        ball("rust", .05, T(.49 * math.cos(a), .49 * math.sin(a), .1), 1, (1, 1, .6))
    for i in range(7):   # the floor has given a little
        a = i * .9
        box("stone2", rnd.uniform(.2, .4), .24, .1, T(.82 * math.cos(a), .82 * math.sin(a), -.02, rz=a, rx=rnd.uniform(-.2, .2)), .02, .01)
    done("thr_chain_plate", out)
    reset(2073)   # the shackle: a slack length across a step, and the ring for one ankle
    pts = [(-.9, .1, .06), (-.6, -.08, .05), (-.3, .06, .05), (0, -.05, .05), (.25, .02, .06)]
    for i in range(12):
        t = i / 11 * (len(pts) - 1)
        a, b = Vector(pts[int(min(t, 3))]), Vector(pts[int(min(t, 3)) + 1])
        p = a.lerp(b, t - int(min(t, 3)))
        link(Matrix.Translation(p) @ (b - a).to_track_quat('Z', 'Y').to_matrix().to_4x4() @ Matrix.Rotation(R * (i % 2), 4, 'Z') @ T(0, 0, -.0), .055, .1, .018)
    turned("steel", [(0, .12), (.12, .12)], 10, T(.38, .02, .05))
    turned("void", [(.121, .1), (.124, .1)], 10, T(.38, .02, .05))
    box("gold", .11, .03, .07, T(.38, -.11, .075), .006)
    done("thr_shackle", out, None, dist=.2)


def ashes(out):
    """Ash against a wall, and a tall lamp of the court: a gold hand holding its flame up."""
    reset(2081)
    drift(1.2, .45, .3, 9)
    done("thr_drift", out, None, dist=.3)
    reset(2082)
    turned("black", [(0, .26), (.06, .24), (.1, .08), (.9, .05), (1.4, .045)], 8)
    for z in (.45, .95):
        turned("gold", [(z, .06), (z + .04, .085), (z + .08, .06)], 8)
    turned("gold", [(1.38, .05), (1.46, .09), (1.52, .1)], 8)
    for i in range(5):
        a = i * math.tau / 5
        tube("gold", [(.07 * math.cos(a), .07 * math.sin(a), 1.5), (.16 * math.cos(a), .16 * math.sin(a), 1.62), (.12 * math.cos(a), .12 * math.sin(a), 1.76)], [.03, .024, .012], 5)
    candle(T(0, 0, 1.52), .16, .07)
    done("thr_lamp", out, "window")


# ---------------------------------------------------------------- how the dead obey
ON_KNEES = P(REST, hip=(0, .12, -.5), hr=(.12, 0, 0), sp=(.22, 0, 0), ch=(.26, 0, 0), hd=(.5, 0, 0), lf=(.13, .44, .12, 1.25, .05), rf=(-.13, .44, .12, 1.25, -.05),
             lh=(.26, -.32, .98), rh=(-.26, -.32, .98), lt=(-.3, -.9, -.2), rt=(.3, -.9, -.2))
kneel_down = keys([(0, LOW),
                   (.16, P(LOW, hip=(0, -.03, -.05), hr=(-.08, 0, 0), ch=(-.14, 0, .06), hd=(-.3, .12, .1), lh=(.5, -.02, 1.0), rh=(-.5, -.02, 1.0))),   # it will not
                   (.34, P(LOW, hip=(.03, .04, -.24), hr=(.18, .05, 0), sp=(.1, 0, 0), ch=(.1, 0, 0), hd=(.1, 0, 0), lf=(.17, -.24, .1, 0, .1), rf=(-.15, .34, .16, .8, -.1), lh=(.3, -.4, 1.05), rh=(-.42, -.2, .95))),
                   (.52, P(ON_KNEES, hip=(.03, .06, -.46), hr=(.1, .04, 0), hd=(-.1, .1, .1), lf=(.17, -.26, .1, 0, .1), lh=(.24, -.4, 1.05))),
                   (.66, P(ON_KNEES, hip=(.03, .06, -.44), hr=(.02, .04, 0), ch=(.02, 0, .08), hd=(-.25, .1, .15), lf=(.17, -.26, .1, 0, .1), lh=(.24, -.4, 1.08))),
                   (.84, ON_KNEES, "in"), (1, ON_KNEES)], .05)
SEATED = P(REST, hip=(0, .06, -.34), hr=(-.04, 0, 0), sp=(.02, 0, 0), ch=(.04, 0, 0), hd=(.06, 0, 0), lf=(.17, -.42, .1, 0, .08), rf=(-.17, -.42, .1, 0, -.08),
           lh=(.36, -.36, .96), rh=(-.36, -.36, .96), lt=(-.1, -1, 0), rt=(.1, -1, 0), le=(.8, .5, -.4), re=(-.8, .5, -.4))
CLIPS = {"kneel_down": (1.7, kneel_down), "kneel": (4.0, breathe(ON_KNEES, .5, .0, .006, .004)), "sit": (6.0, breathe(SEATED, .4, .05, .0, .003))}


def court_clips(out):
    reset(1)
    a = bodies.rig()
    for n, (length, f) in CLIPS.items():
        bake(a, n, length, f)
    bpy.ops.export_scene.gltf(filepath=out + "/thr_clips.glb", export_format='GLB', export_yup=True, export_animations=True, export_animation_mode='NLA_TRACKS')
    print("MADE thr_clips", len(CLIPS))


ALL = (kneelers, waiting, guests, table, robes, portraits, names, desk, links, ashes, court_clips)
