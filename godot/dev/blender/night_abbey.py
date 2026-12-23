"""What only Vane Abbey by night has (scripts/night_abbey.gd): the wall of faces and one face to wear, the seven seats,
the scribes' desks, books on chains, and what still stands of the cloister. One unit is one tile of the floor; fronts
look to -y (the game's +z)."""
import math, random
from mathutils import Vector, Matrix
from kit import *
from rooms import turned, candle, books, book, done as _done
from sets import chain, R

TAU = math.tau


def done(name, out, light=None, moss=0, dist=.5, **k):
    _done(name, out, light, moss=moss, dist=dist, sink=k.pop("sink", 0), **k)


def face(M, s=1.0, col="page", blank=False, seed=0):
    """A death mask in wax, looking to -y: eyes shut, mouth a little open. No two the same."""
    r = random.Random(seed)
    w, jaw, nose = r.uniform(.9, 1.1), r.uniform(.8, 1.05), r.uniform(.8, 1.25)
    M = M @ Matrix.Scale(s, 4)
    prof = [(-.17, .045 * jaw, .035), (-.13, .075 * jaw, .06), (-.05, .108, .082), (.03, .118, .09), (.1, .112, .085), (.16, .085, .062), (.195, .04, .03)]
    n = 10
    o = rings(col, [[Vector((w * x * math.cos(math.pi * i / (n - 1)), -y * math.sin(math.pi * i / (n - 1)), z)) for i in range(n)] + [Vector((-w * x * .9, .012, z)), Vector((w * x * .9, .012, z))] for z, x, y in prof], M, 0, .002)
    if blank:
        return
    prism(col, [(-.022 * nose, -.045), (.022 * nose, -.045), (.012, .045), (-.012, .045)], -.118 * nose, -.06, M, .006)
    box(col, .17 * w, .04, .022, M @ T(0, -.078, .047), .008)   # the brow
    for x in (-1, 1):
        ball(col, .026, M @ T(x * .045 * w, -.078, .016), 1, (1.25, .6, .85))
        tube("ink", [(x * .018 * w, -.098, .008), (x * .046 * w, -.099, .0), (x * .072 * w, -.083, .009)], [.002, .0045, .002], 4, M)   # a shut eye
        ball(col, .03, M @ T(x * .062 * w, -.06, -.045), 1, (1, .7, 1))
    a = r.uniform(.004, .016)
    prism("void", [(-.034 * w, -.088), (0, -.083), (.034 * w, -.088), (0, -.092 - a)], -.0835, -.05, M, 0)
    for dz in (-.004, -.1 + .088 - a):
        tube(col, [(-.036 * w, -.066, -.089 + dz), (0, -.09, -.086 + dz), (.036 * w, -.066, -.089 + dz)], [.004, .009, .004], 5, M)


def faces(out):
    reset(1301)   # three rows of them on dark boards, a name under each, some pegs empty
    w, h = 1.9, 2.35
    for i in range(6):
        box("beam", w / 6 - .012, .07, h, T(-w / 2 + (i + .5) * w / 6, .05), .008, .004)
    box("wood", w + .1, .2, .1, T(0, .0, h), .015)
    box("wood", w + .06, .16, .12, T(0, .02, 0), .015)
    k = 0
    for row in range(4):
        for i in range(5):
            k += 1
            x, z = -w / 2 + .2 + i * .375 + rnd.uniform(-.015, .015), .42 + row * .5
            tube("iron", [(x, .02, z + .2), (x, -.05, z + .215)], .009, 4)
            box("page", .13, .008, .04, T(x, .006, z - .26, ry=rnd.uniform(-.1, .1)), 0)
            if k in (4, 12):
                continue
            face(T(x, -.005, z, ry=rnd.uniform(-.09, .09)), 1.05, "bone" if k % 3 else "page", False, k)
    done("abb_faces", out, dist=.35)
    reset(1302)   # the fresh one: two wide holes, no more of a face than that
    r = [(-.17, .05, .04), (-.12, .085, .07), (-.03, .118, .095), (.06, .125, .1), (.14, .1, .078), (.195, .045, .035)]
    o = rings("page", [[Vector((x * math.cos(math.pi * i / 11), -y * math.sin(math.pi * i / 11), z)) for i in range(12)] + [Vector((-x * .92, .012, z)), Vector((x * .92, .012, z))] for z, x, y in r], None, 0, .001)
    cut(o, *[ball("void", .027, T(x * .047, -.1, .022), 1, (1.2, 1, .8), keep=False) for x in (-1, 1)])
    prism("page", [(-.02, -.045), (.02, -.045), (.01, .04), (-.01, .04)], -.115, -.07, None, .006)
    tube("ink", [(-.036, -.088, -.094), (0, -.1, -.1), (.036, -.088, -.094)], [.003, .005, .003], 4)
    for x in (-1, 1):   # it wept while the wax was warm
        tube("page", [(x * .047, -.104, 0), (x * .052, -.103, -.06), (x * .046, -.085, -.13)], [.006, .008, .004], 4)
    done("abb_mask", out, dist=.2, sink=None)


def seats(out):
    reset(1311)   # a keeper's seat: high back, hood, arms worn smooth
    box("beam", .92, .8, .12, T(), .02)
    box("wood", .8, .62, .4, T(0, .06, .12), .015)
    box("beam", .78, .6, .06, T(0, .02, .5), .02)
    for x in (-1, 1):
        prism("beam", [(-.42, .12), (.36, .12), (.36, 2.2), (.1, 2.2), (.06, 1.05), (-.3, .95), (-.4, .82)], -.045, .045, T(x * .43, 0, 0, rz=R), .02)
        ball("wood", .075, T(x * .43, -.33, .97), 1)
    box("wood", .8, .06, 2.0, T(0, .34, .12), .01)
    o = prism("beam", arch(.72, 1.45, .95, 4, .75), .27, .33, None, .012)
    cut(o, prism("soot", arch(.54, 1.43, .95, 4, .84), .2, .305, None, 0, keep=False))
    prism("beam", [(-.52, 2.18), (.52, 2.18), (.44, 2.34), (0, 2.72), (-.44, 2.34)], -.18, .36, None, .02)
    prism("soot", arch(.5, 2.1, .9, 3, 2.0), -.2, -.185, T(0, 0, .14), 0)
    for x in (-1, 1):
        tube("beam", [(x * .45, .1, 2.2), (x * .45, .1, 2.62), (x * .45, .1, 2.78)], [.05, .035, .004], 4)
    skull(T(0, -.23, 2.25), "wood", .2, False, 1)
    done("abb_seat", out)


def desks(out):
    for v in range(2):
        reset(1321 + v)   # a scribe's desk: slope, page, inkwell, a candle on one of them
        for x in (-1, 1):
            prism("beam", [(-.3, 0), (.3, 0), (.24, .1), (.08, .16), (.1, .82), (-.16, .72), (-.08, .16), (-.24, .1)], -.035, .035, T(x * .48, 0, 0, rz=R), .012)
        box("wood", 1.0, .06, .12, T(0, .02, .3), .01)
        S = T(0, -.02, .76, rx=.38)
        box("wood", 1.12, .66, .05, S, .012, .003)
        box("beam", 1.12, .04, .05, S @ T(0, -.33, .04), .008)
        box("beam", 1.12, .15, .05, T(0, .37, .88), .01)
        box("page", .44, .5, .008, S @ T(-.12, -.02, .05, rz=.04), 0, .002)
        for i in range(8):
            box("ink", .34 - .05 * (i * 7 % 3), .012, .003, S @ T(-.12 - .02 * (i % 2), .17 - i * .05, .058, rz=.04), 0)
        turned("iron", [(.93, .05), (.99, .055), (1.0, .03), (1.03, .035)], 7, T(.36, .37))
        tube("page", [(.36, .37, .98), (.42, .33, 1.16), (.5, .3, 1.33)], [.006, .03, .004], 4)
        if v:
            candle(T(-.42, .37, .93), .2, .045)
            book(T(.32, .0, .06) @ T(0, -.02, .76, rx=.38), "leather", .24, .3, .06)
        else:
            tube("ink", [(.36, .3, .925), (.35, .2, .87), (.36, -.1, .74), (.34, -.3, .66), (.35, -.36, .4)], [.02, .025, .02, .018, .003], 5)   # spilt
        done("abb_desk" + ("_lit" if v else ""), out, "fire" if v else None)


def chained(out):
    reset(1331)   # a reading shelf with its books on chains
    for x in (-1, 1):
        prism("beam", [(-.34, 0), (.34, 0), (.3, .12), (.1, .2), (.1, 1.75), (0, 1.95), (-.1, 1.75), (-.1, .2), (-.3, .12)], -.05, .05, T(x * .85, 0, 0, rz=R), .015)
    for s in (0, 1):
        z = .95 + s * .62
        box("wood", 1.66, .4, .05, T(0, .02, z), .01)
        books(-.8, .8, z + .05, .04, .4, .16, .28)
    box("wood", 1.66, .42, .05, T(0, -.12, .74, rx=.45), .01)
    tube("iron", [(-.86, -.2, 1.5), (.86, -.2, 1.5)], .016, 5)
    for i, x in enumerate((-.62, -.3, .02, .36, .66)):
        chain((x, -.2, 1.5), (x + .05, -.24, .92 - .12 * (i % 2)), 7, .014, "iron", .04)
    book(T(-.35, -.16, .79, rx=.45, rz=.1), "leather", .34, .26, .07)
    book(T(.38, -.16, .79, rx=.45, rz=-.15), "cloth", .3, .26, .06)
    done("abb_chained", out)


def cloister(out):
    for v in range(2):
        reset(1341 + v)   # one bay of the cloister: a knee wall and twin columns; the arch still stands in one of them
        L = 2.48 / .62
        bricks([(0, -L / 2, L / 2, -.2), (.5, -L / 2, L / 2, -.2)], "stone", None, .25, .7)
        box("stone2", L, .38, .48, T(), 0)
        box("stone", L + .04, .56, .12, T(0, 0, .48), .03, .01)
        for x, hh in ((-L / 2 + .3, 2.0), (L / 2 - .3, 2.0 if v else 1.25)):
            for y in (-.13, .13):
                turned("pale", [(.6, .15), (.68, .15), (.72, .1), (.74, .085), (hh, .08), (hh + .04, .11), (hh + .2, .16)], 8, T(x, y))
            if hh == 2.0:
                box("stone", .42, .6, .12, T(x, 0, hh + .19), .025, .01)
            else:
                ball("stone2", .13, T(x, -.13, hh + .1), 0, (1, 1, .6), .04)
        if v:
            k = 7
            P = [(-L / 2 + .3 + (L - .6) * i / k, 2.32 + 1.05 * math.sin(math.pi * i / k) ** .8) for i in range(k + 1)]
            for i, (a, b) in enumerate(zip(P, P[1:])):
                if i > 4:
                    break
                d = math.hypot(b[0] - a[0], b[1] - a[1])
                box("stone" if i % 2 else "stone2", d * .97, .44, .26, T((a[0] + b[0]) / 2, 0, (a[1] + b[1]) / 2 - .12, ry=-math.atan2(b[1] - a[1], b[0] - a[0])), .03, .015)
        else:
            for x, y, s in ((.4, -.6, .3), (1.1, -.5, .22), (.8, .55, .26)):
                box("stone2", s, s * .8, s * .7, T(x, y, 0, rz=x * 5, rx=.2), .03, .02)
        done("abb_cloister" + ("_b" if v else ""), out, moss=.7, dist=.8)


ALL = (faces, seats, desks, chained, cloister)
