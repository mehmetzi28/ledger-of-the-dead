"""What stands in the Hollow Cathedral by night (scripts/night_cathedral.gd): the box a voice confesses in, the empty
stalls, the bell nobody rings, the window that fell, silver houses for dead saints, four hundred hymn books, an organ."""
import math
from mathutils import Vector
from kit import *
from rooms import candle, done, turned


def spire(M, h, col="beam"):
    """A crocketed pinnacle in wood."""
    box(col, .12, .12, h * .35, M, .01)
    box(col, .17, .17, .04, M @ T(0, 0, h * .35), .008)
    box(col, .1, .1, h * .6, M @ T(0, 0, h * .35 + .04), 0, 0, .1)
    for k in range(3):
        for x in (-1, 1):
            box(col, .05, .04, .05, M @ T(x * .05 * (1 - k * .25), 0, h * (.47 + k * .15)), 0)


def confessional(out):
    reset(1801)   # three pointed bays: a curtain, the priest's door, a curtain drawn half back
    box("beam", 2.7, 1.25, .14, T(), .03, .006)
    box("wood", 2.6, 1.1, 2.3, T(0, .06, .14), .02, .004)
    for i, x in enumerate((-.86, 0, .86)):
        w = .66 if i != 1 else .74
        prism("soot", [(x + a, z) for a, z in arch(w, 1.55, .95, 4, .2)], -.51, -.48, None, 0)
        for s in (-1, 1):   # the arch's own moulding
            pts = [(x + a * 1.06, -.53, z) for a, z in arch(w, 1.55, .95, 4, .2)[2:]]
            half = [p for p in pts if (p[0] - x) * s >= -.001]
            tube("beam", half if s > 0 else half[::-1], .035, 4)
            tube("beam", [(x + s * w * .53, -.53, .16), (x + s * w * .53, -.53, 1.56)], .035, 4)
    for x, full in ((-.86, 1.0), (.86, .5)):   # curtains in folds
        n = 7 if full == 1.0 else 4
        for k in range(n):
            u = x - .3 + (k + .5) * .6 * full / n
            box("wine" if k % 2 else "wine2", .6 * full / n * 1.1, .05 + .03 * (k % 2), 1.42 - .03 * (k % 3), T(u, -.52, .24), 0, .008, .92)
        tube("iron", [(x - .33, -.55, 1.7), (x + .33, -.55, 1.7)], .018, 4)
    box("wood", .62, .05, .95, T(0, -.52, .2), .012)   # the half door
    for a, b in ((-.15, .3), (.15, .3), (-.15, .7), (.15, .7)):
        box("beam", .2, .02, .28, T(a, -.55, b), .01)
    for k in range(5):   # the grille above it, and something pale behind
        tube("iron", [(-.24 + k * .12, -.52, 1.16), (-.24 + k * .12, -.52, 1.78)], .012, 4)
        tube("iron", [(-.32, -.515, 1.22 + k * .12), (.32, -.515, 1.22 + k * .12)], .01, 4)
    skull(T(.04, -.44, 1.32, rz=.2), "bone2", .3, True, 1)
    box("beam", 2.76, 1.3, .12, T(0, .04, 2.44), .02, .004)
    prism("wood", [(-1.3, 2.56), (1.3, 2.56), (.42, 2.8), (0, 3.3), (-.42, 2.8)], -.42, .5, None, .025, .005)
    prism("soot", [(-.1, 2.72), (.1, 2.72), (.1, 2.9), (0, 3.0), (-.1, 2.9)], -.435, -.41, None, 0)
    for x in (-1.28, -.43, .43, 1.28):
        spire(T(x, -.45, 2.56), .8 if abs(x) > 1 else 1.0)
    for x in (-1, 1):
        candle(T(x * 1.18, -.66, 0), .28 - x * .06, .045, False)
    done("cath_confessional", out, None, sink=0)


def stalls(out):
    reset(1802)   # three seats under one long canopy, the middle one worn pale
    box("beam", 3.0, 1.3, .16, T(0, 0, 0), .025, .005)
    box("wood", 3.0, .1, 2.2, T(0, .5, .16), .015, .004)
    for i in range(4):   # the arms between, each ending in a small head
        x = -1.45 + i * .967
        prism("beam", [(-.05, .16), (.05, .16), (.05, 1.02), (-.05, 1.02)], -.35, .5, T(x, 0, 0), .015)
        ball("wood", .1, T(x, -.36, 1.02), 1, (.8, 1, .9), .01)
        tube("beam", [(x, -.3, .16), (x, -.38, .6), (x, -.32, 1.0)], [.05, .035, .05], 5)
        tube("beam", [(x, .42, 1.02), (x, .42, 2.2)], .045, 5)
    for i in range(3):
        x = -.967 + i * .967
        up = i == 2
        c = "tan" if i == 1 else "wood"
        if up:   # one seat stands folded up: a carved face under it
            box(c, .78, .07, .5, T(x, .4, .56), .015)
            skull(T(x, .33, .62), "wood", .32, False, 1)
        else:
            box(c, .82, .6, .07, T(x, .12, .6), .015)
        prism("soot", [(x + a, z) for a, z in arch(.72, 1.55, .95, 4, 1.05)], .435, .449, None, 0)
        prism(c, [(x + a, z) for a, z in arch(.56, 1.52, .95, 4, 1.12)], .42, .436, None, 0)
        for k in range(4 if i != 1 else 0):   # a name burnt in
            box("soot", .06, .01, .05, T(x - .13 + k * .085, .415, 1.42), 0)
        if i == 1:
            for k in range(6):   # this one scratched out
                tube("page", [(x - .17, .413, 1.38 + k * .018), (x + .17, .413, 1.47 - k * .02)], .006, 3)
    prism("beam", [(-1.52, 2.2), (1.52, 2.2), (1.52, 2.36), (-1.52, 2.36)], -.3, .56, None, .02, .004)
    for i in range(3):
        x = -.967 + i * .967
        prism("wood", [(x - .44, 2.2), (x - .3, 2.02), (x, 1.92), (x + .3, 2.02), (x + .44, 2.2)], -.3, -.25, None, .01)
        prism("wood", [(x - .4, 2.36), (x + .4, 2.36), (x, 3.0)], -.26, -.2, None, .015)
    for i in range(4):
        spire(T(-1.45 + i * .967, -.24, 2.36), .85)
    done("cath_stalls", out, None, sink=0)


def great_bell(out):
    reset(1803)   # hung low between two posts, green with age, a crack up its side; its rope goes through the floor
    for x in (-1, 1):
        box("beam", .3, .34, 3.3, T(x * 1.35, 0, 0), .03, .008, .9)
        box("beam", .5, 1.1, .2, T(x * 1.35, 0, 0), .03, .008)
        for s in (-1, 1):
            tube("beam", [(x * 1.35, s * .5, .15), (x * 1.35, s * .08, 1.2)], .07, 4)
        tube("beam", [(x * 1.3, 0, 2.5), (x * .75, 0, 3.2)], .08, 4)
        box("iron", .36, .4, .07, T(x * 1.35, 0, 2.95), .01)
    box("beam", 3.3, .34, .32, T(0, 0, 3.2), .03, .01)
    M = T(0, 0, 3.25, ry=.045)
    prof = [(-1.95, .86), (-1.95, .98), (-1.78, .9), (-1.4, .68), (-.85, .56), (-.5, .5), (-.3, .34), (-.22, .1)]
    turned("verdigris", prof, 14, M, .006)
    turned("void", [(-1.94, .88), (-1.9, .86), (-1.88, .1)], 14, M)
    for z, r in ((-1.62, .82), (-1.52, .765), (-.7, .55)):
        turned("gold", [(z - .025, r), (z, r + .025), (z + .025, r - .005)], 14, M)
    tube("void", [(.18, -.955, -1.95), (.1, -.81, -1.6), (.2, -.69, -1.32), (.13, -.615, -1.05)], [.035, .03, .02, .004], 4, M)
    for k in range(9):   # letters round the waist
        a = -2.4 + k * .21
        box("gold", .05, .02, .1, M @ T(.61 * math.cos(a), .61 * math.sin(a), -1.12, rz=a + math.pi / 2), 0)
    tube("iron", [(0, 0, -1.7), (0, 0, -2.08)], .04, 5, M)
    ball("iron", .15, M @ T(0, 0, -2.12), 1)
    tube("string", [(.0, -.02, 1.05), (.05, -.04, .7), (-.02, -.1, .3), (.1, -.2, .05), (.5, -.3, .04), (.62, .1, .04), (.2, .24, .04), (-.2, .05, .05)], .045, 5)
    for x in (-1, 1):
        box("iron", .12, .1, .5, T(x * .2, 0, 2.95), .01)
    done("cath_bell", out, None, sink=0, moss=.15)


def pane(col, pts, M, t=.02):
    prism(col, pts, -t, t, M, 0)


def fallen_glass(out):
    reset(1804)   # the window on the floor: lead, stone tracery, and saints in pieces
    dim = ("wine", "wine", "wine2", "ink", "verdigris", "tan", "moon", "soot")
    for k in range(64):
        a, r = rnd.uniform(0, 6.283), 1.75 * math.sqrt(rnd.random())
        s = rnd.uniform(.09, .26)
        n = rnd.choice((3, 4, 4, 5))
        pts = [(s * rnd.uniform(.6, 1.1) * math.cos(q * 6.283 / n), s * rnd.uniform(.6, 1.1) * math.sin(q * 6.283 / n)) for q in range(n)]
        flat = rnd.random() < .75
        M = T(r * math.cos(a), r * .72 * math.sin(a), .035 + .16 * max(0, 1 - r) * rnd.random(), rz=rnd.uniform(0, 6.2)) @ T(rx=(1.57 + rnd.uniform(-.16, .16)) if flat else rnd.uniform(.5, 1.1))
        pane(rnd.choice(dim), pts, M, .014)
    for k in range(9):   # bent lead
        a, r = rnd.uniform(0, 6.283), rnd.uniform(.2, 1.4)
        p = Vector((r * math.cos(a), r * .7 * math.sin(a), .07))
        d = Vector((rnd.uniform(-.5, .5), rnd.uniform(-.4, .4), 0))
        tube("iron", [p - d, p + Vector((.05, .05, .1)), p + d], .018, 4)
    for x, y, rz, w in ((-1.2, .5, .5, .9), (1.0, .45, -.7, .7), (.2, -.7, 1.9, .6)):   # a rib of its stone
        box("stone2", w, .16, .15, T(x, y, 0, rz=rz), .025, .01)
    done("cath_glass", out, None, sink=0, dist=.3)
    reset(1805)   # the last light still in its lead, leant against the wall: a saint with a book, the face scratched out
    M = T(0, 0, 0, rx=-.13)
    o = arch(1.35, 2.0, .95, 6, 0)
    f = prism("iron", o, -.05, .05, M, 0)
    cut(f, prism("void", arch(1.23, 2.0, .95, 6, .06), -2, 2, M, 0, keep=False))
    prism("ink", arch(1.24, 2.0, .95, 6, .05), 0, .03, M, 0)
    F = lambda c, pts, y=-.012: prism(c, pts, y, .01, M, 0)
    F("wine", [(-.34, .16), (.34, .16), (.27, 1.2), (.2, 1.62), (-.2, 1.62), (-.27, 1.2)])
    F("wine2", [(-.1, .16), (.12, .16), (.06, 1.5), (-.06, 1.5)], -.018)
    F("gold", [(.31 * math.cos(k * .5236), 1.86 + .31 * math.sin(k * .5236)) for k in range(12)], -.014)
    F("pallor", [(.17 * math.cos(k * .785), 1.84 + .2 * math.sin(k * .785)) for k in range(8)], -.022)
    for k in range(7):
        tube("soot", [M @ Vector((-.15 + rnd.uniform(-.02, .04), -.03, 1.72 + k * .04)), M @ Vector((.15 - rnd.uniform(-.02, .04), -.03, 1.94 - k * .035))], .011, 3)
    F("page", [(-.24, .98), (0, .93), (.24, .98), (.24, 1.3), (0, 1.25), (-.24, 1.3)], -.03)
    for s in (-1, 1):
        F("pallor", [(s * .2, 1.0), (s * .32, 1.02), (s * .32, 1.12), (s * .2, 1.12)], -.036)
        for k in range(4):
            F("ink", [(s * .04, 1.18 - k * .05), (s * .19, 1.21 - k * .05), (s * .19, 1.222 - k * .05), (s * .04, 1.192 - k * .05)], -.034)
        for z, c in ((.4, "verdigris"), (.95, "tan"), (1.45, "verdigris")):
            F(c, [(s * .4, z), (s * .56, z), (s * .56, z + .3), (s * .48, z + .4), (s * .4, z + .3)], -.01)
    for z in (.55, 1.1, 1.62):
        box("iron", 1.24, .03, .025, M @ T(0, -.03, z), 0)
    for k in range(5):
        pane("ink", [(0, 0), (.2, .05), (.1, .22)], T(-.6 + k * .3, -.3 - .1 * (k % 2), .03, rz=k) @ T(rx=1.5), .012)
    done("cath_saint", out, None, sink=0, dist=.25)


def silver_house(M, w=.7, d=.42, h=.42, col="steel"):
    """A shrine the shape of a small church, a saint's bone behind its grating."""
    box("gold", w * 1.08, d * 1.12, .05, M, .01)
    box(col, w, d, h, M @ T(0, 0, .05), .012, .002)
    prism(col, [(-d * .56, h + .05), (d * .56, h + .05), (0, h + .05 + d * .62)], -w * .52, w * .52, M @ T(rz=math.pi / 2), .012)
    tube("gold", [(-w * .54, 0, h + .06 + d * .62), (w * .54, 0, h + .06 + d * .62)], .02, 4, M)
    for k in range(3):
        x = (k - 1) * w * .31
        prism("void", [(x + a, z) for a, z in arch(w * .22, h * .62, .95, 3, .1)], -d * .5 - .012, -d * .5 + .01, M, 0)
        tube("bone", [(x, -d * .5 - .012, .13), (x, -d * .5 - .012, h * .72)], .018, 4, M)
    for x in (-1, 1):
        for y in (-1, 1):
            box("gold", .05, .05, h + .12, M @ T(x * w * .5, y * d * .5, 0), .008)
        tube("gold", [(x * w * .54, 0, h + .05 + d * .6), (x * w * .54, 0, h + .2 + d * .6)], [.03, .005], 4, M)


def reliquary(out):
    reset(1806)
    silver_house(T())
    done("cath_reliquary", out, None, sink=0, dist=.4)
    reset(1807)   # and a heap of them, the way loaves are stacked
    for x, y, z, r, s in ((-.75, 0, 0, .08, 1.1), (.15, .05, 0, -.05, 1.15), (.98, -.05, 0, .2, 1.0), (-.32, .06, .8, .02, 1.0), (.55, .02, .82, -.12, .95), (.1, .05, 1.52, .1, .9), (-.3, -.75, 0, .5, .8), (.8, -.8, 0, -.4, .75)):
        silver_house(T(x, y, z, rz=r, s=s), col=rnd.choice(("steel", "steel", "gold", "stone")))
    skull(T(.35, -.72, .02, rz=.5), "bone", .3, True, 1)
    tube("bone", [(-.75, -.95, .04), (-.35, -1.05, .05)], .035, 5)
    done("cath_relic_heap", out, None, sink=0, dist=.5)


def hymn_rack(out):
    reset(1808)   # hymn books hung by their chains, row over row
    box("beam", 2.4, .16, .12, T(0, .1, 0), .02)
    for x in (-1.15, 1.15):
        box("beam", .12, .2, 2.6, T(x, .1, 0), .02, .005)
        box("beam", .16, .6, .1, T(x, 0, 0), .015)
        spire(T(x, .1, 2.6), .6)
    box("wood", 2.3, .05, 2.4, T(0, .16, .12), .01)
    for r in range(4):
        z = 2.36 - r * .6
        box("beam", 2.3, .12, .07, T(0, .08, z), .012)
        for k in range(8):
            x = -.98 + k * .28
            if (r, k) in ((1, 5), (3, 2), (2, 7)):   # an empty hook
                tube("iron", [(x, .02, z), (x, -.05, z - .02), (x, -.05, z + .04)], .01, 3)
                continue
            c = rnd.choice(("leather", "ink", "leather", "wine2", "beam"))
            a = rnd.uniform(-.09, .09)
            tube("iron", [(x, 0, z + .02), (x, -.03, z - .08)], .012, 3)
            box(c, .21, .07, .31, T(x, -.03, z - .4, ry=a), .008, .003)
            box("page", .19, .072, .015, T(x, -.03, z - .405, ry=a), 0)
            box("gold", .07, .01, .07, T(x, -.07, z - .24, ry=a), 0)
    done("cath_hymn_rack", out, None, sink=0, dist=.4)


def organ(out):
    reset(1809)   # an organ whose pipes are bent like reeds after a flood; the tallest are mouths
    box("beam", 3.4, 1.0, .9, T(0, .1, 0), .03, .006)
    box("wood", 3.6, 1.14, .12, T(0, .08, .9), .02, .005)
    for i in range(5):
        prism("soot", [(x0 - 1.32 + i * .66, z) for x0, z in arch(.46, .55, .95, 3, .14)], -.412, -.395, None, 0)
    n = 15
    for k in range(n):
        u = abs(k - 7) / 7
        x = -1.54 + k * .22
        h = 3.5 - 1.5 * u if k not in (4, 10) else 1.3
        r = .1 - .02 * u
        b = rnd.uniform(-.05, .05) + (.3 if k == 12 else 0)
        c = "steel" if k % 3 else "iron"
        tube(c, [(x, -.08, 1.0), (x, -.08, 1.3), (x + b * .3, -.08, 1 + h * .55), (x + b, -.08 - abs(b) * .3, 1 + h)], [r * .35, r, r, r * .98], 7)
        tube("void", [(x + b, -.08 - abs(b) * .3, 1 + h - .02), (x + b, -.08 - abs(b) * .3, 1 + h + .012)], r * .74, 7)
        prism("void", [(x - r * .55, 1.42), (x + r * .55, 1.42), (x + r * .3, 1.56), (x, 1.6), (x - r * .3, 1.56)], -.08 - r - .008, -.08 - r + .05, None, 0)
        if k % 2 == 0:   # teeth in the lips of every other one
            for s in (-.5, 0, .5):
                tube("bone", [(x + s * r * .8, -.09 - r, 1.42), (x + s * r * .8, -.095 - r, 1.485)], [.012, .002], 3)
    for x in (-1, 1):
        box("beam", .26, .7, 2.9, T(x * 1.72, .1, 1.0), .03, .006, .92)
        spire(T(x * 1.72, .1, 3.9), 1.1)
        tube("wood", [(x * 1.7, -.3, 3.0), (x * 1.1, -.3, 2.1), (x * .4, -.3, 1.95)], [.06, .05, .03], 5)
    box("wood", 1.3, .34, .08, T(0, -.55, .78), .015)   # the keys, some gone
    for k in range(16):
        if k not in (3, 9, 10):
            box("bone" if k % 7 not in (2, 5) else "ink", .06, .22, .035, T(-.53 + k * .07, -.6, .86, rx=.05 * (k % 3 == 0)), 0)
    done("cath_organ", out, None, sink=0)


ALL = (confessional, stalls, great_bell, fallen_glass, reliquary, hymn_rack, organ)
