"""The Ashen Barrow by night (scripts/night_barrow.gd): a grave of great burnt stones, and what the Ember Knight keeps in it.
A wall is a bay of the rooms' own size, four wide, its face at y -.5; the rest keeps to the rooms' scale."""
import math
from kit import *
from town import R
from rooms import loop, turned, flame, book, done as _done


def done(name, out, light="furnace", moss=0, dist=.9, sink=0, gain=1.9, **k):
    _done(name, out, light, moss=moss, dist=dist, sink=sink, gain=gain, **k)


def slab(col, w, d, h, M=None, lean=0.0):
    """An upright stone nobody ever squared: waisted, shouldered, broken at the top."""
    a = [rnd.uniform(.88, 1.06) for _ in range(4)]
    o = [rnd.uniform(-.05, .05) for _ in range(4)]
    rows = []
    for z, k, q, y in zip((0, h * .35, h * .75, h), a, o, (1, .96, .9, .72)):
        rows.append([Vector((x * w / 2 * k + q + lean * z, s * d / 2 * y, z + (rnd.uniform(-.1, .06) if z == h else 0))) for x, s in ((-1, -.62), (-.55, -1), (.5, -1), (1, -.55), (.95, 1), (-.95, 1))])
    return rings(col, rows, M, .05, .018)


def spiral(M, r=.3, col="void", turns=2.4, t=.022):
    n = int(turns * 9)
    tube(col, [(r * k / n * math.cos(k * math.tau / 9), -.02, r * k / n * math.sin(k * math.tau / 9)) for k in range(1, n + 1)], t, 3, M)


def bay(seed, wide=(1.25, 1.05, 1.35)):
    """Three great stones with dry walling between them, stones laid across, earth on top."""
    reset(seed)
    box("inset", 4, .7, 3.2, T(0, .1), 0)
    x = -2.0
    gaps = (4 - sum(wide)) / 3
    at = []
    for i, w in enumerate(wide):
        x += w / 2
        h = rnd.uniform(1.95, 2.95)
        slab(("slate", "stone2", "slate2")[(i + seed) % 3], w, .62 + rnd.uniform(-.12, .14), h, T(x, -.28 + rnd.uniform(-.06, .06), 0, rx=-.03, rz=rnd.uniform(-.07, .07)), rnd.uniform(-.03, .03))
        for k in range(3):   # the fire has been at them: scorched feet, a split, a shoulder gone
            ball("soot", rnd.uniform(.16, .3), T(x + rnd.uniform(-.4, .4) * w, -.5, rnd.uniform(0, .25), rz=k), 1, (1.3, .7, .8), .04)
        if h < 2.6:
            for k in range(3):
                box("slate2", rnd.uniform(.35, .6), .6, .24, T(x + (k - 1) * .33, -.2, h - .05 + rnd.uniform(0, .1), ry=rnd.uniform(-.1, .1), rz=rnd.uniform(-.2, .2)), .05, .04)
        q = rnd.uniform(-.25, .25) * w
        tube("void", [(x + q, -.6, h * .8), (x + q + .07, -.62, h * .6), (x + q - .04, -.62, h * .42)], [.008, .02, .004], 3)
        at.append(x)
        x += w / 2
        z = 0.0
        while z < 2.6:   # small flat stones fill what is left
            h = rnd.uniform(.12, .22)
            box(rnd.choice(("stone2", "slate", "slate2")), gaps * rnd.uniform(1.0, 1.25), .4, h, T(x + gaps / 2, -.2 + rnd.uniform(-.04, .04), z, rz=rnd.uniform(-.06, .06)), .02, .01)
            z += h + .02
        x += gaps
    for k in range(3):
        box("slate" if k != 1 else "slate2", 1.5, .95, .36, T(-1.3 + k * 1.3, -.12, 2.75 + .05 * (k % 2), ry=rnd.uniform(-.03, .03), rz=rnd.uniform(-.05, .05)), .06, .03)
    for k in range(6):
        ball("soot" if k % 2 else "dirt", rnd.uniform(.35, .55), T(-1.8 + k * .72, .05, 3.15, rz=k), 1, (1.2, .9, .5), .05)
    for k in range(5):   # roots, burnt
        x = rnd.uniform(-1.8, 1.8)
        tube("soot", [(x, -.4, 3.1), (x + rnd.uniform(-.2, .2), -.72, 2.7), (x + rnd.uniform(-.3, .3), -.68, 2.1 - .1 * k)], [.05, .035, .008], 4)
    return at


def ember_seam(pts, w, y=-.6):
    prism("fire", [(x - q / 2, z) for (x, z), q in zip(pts, w)] + [(x + q / 2, z) for (x, z), q in reversed(list(zip(pts, w)))], y, y + .05, None, 0)


def barrow_walls(out):
    at = bay(801)
    done("barrow_wall", out, None, gain=2.1)
    at = bay(802, (1.05, 1.45, 1.0))
    spiral(T(at[1] - .2, -.61, 1.75), .36)
    spiral(T(at[1] + .32, -.61, 1.2), .24)
    for k in range(5):
        tube("void", [(at[1] - .5 + k * .2, -.63, .75), (at[1] - .4 + k * .2, -.63, .9), (at[1] - .3 + k * .2, -.63, .75)], .02, 3)
    done("barrow_wall_carved", out, None, gain=2.1)
    at = bay(803, (1.3, 1.0, 1.15))   # the fire inside the hill shows between the stones
    for i in (0, 1):
        x = (at[i] + at[i + 1]) / 2 + (.06 if i == 0 else -.02)
        ember_seam([(x, 0.05), (x + .05, .6), (x - .04, 1.3), (x + .03, 2.1)], [.16, .2 - .05 * i, .13, .02], -.47)
    ember_seam([(at[1] - .1, .3), (at[1] + .08, .8), (at[1] - .05, 1.3)], [.015, .05, .01], -.62)
    for k in range(7):
        ball("fire" if k % 3 == 0 else "soot", rnd.uniform(.05, .12), T((at[k % 2] + at[k % 2 + 1]) / 2 + rnd.uniform(-.25, .25), -.68 + rnd.uniform(-.1, .1), .04), 0)
    done("barrow_wall_hot", out, "fire", gain=1.9)
    reset(804)   # a stone has come down, and the earth after it
    at = bay(804, (1.2, 1.2, 1.1))
    slab("stone", .95, .5, 1.9, T(.5, -.75, .1, rx=.0, ry=1.35, rz=.15))
    for k in range(9):
        ball(("dirt", "soot", "stone2")[k % 3], rnd.uniform(.14, .32), T(rnd.uniform(-1.2, 1.6), rnd.uniform(-1.05, -.65), .05, rz=k), 1, (1.1, 1, .65), .03)
    skull(T(-.5, -.95, .1, rz=.4), "bone2", .34, False, 1)
    done("barrow_wall_fallen", out, None, gain=2.1)


def barrow_lintel(out):
    """The way in: two stones and one across, higher than they needed to be."""
    reset(811)
    for x in (-1, 1):
        slab("stone" if x < 0 else "stone2", .85, .8, 3.0, T(x * 1.05), x * -.02)
        box("slate", .5, .5, .5, T(x * 1.55, -.2, 0, rz=x * .4), .06, .03)
    box("stone", 3.2, .95, .6, T(0, 0, 2.92, ry=.02), .09, .03, .93)
    spiral(T(0, -.5, 3.22), .2)
    spiral(T(-.75, -.5, 3.2), .15)
    spiral(T(.75, -.5, 3.24), .15)
    for k in range(6):   # what people hung there to keep it in
        x = -.75 + k * .3
        tube("string", [(x, -.42, 2.95), (x + .02, -.5, 2.6 - .12 * (k % 3))], .012, 3)
        if k % 2:
            box("page", .13, .02, .17, T(x + .02, -.5, 2.42 - .12 * (k % 3), ry=.1), .005, .004)
        else:
            skull(T(x + .02, -.5, 2.34 - .12 * (k % 3)), "bone2", .2, False, 1)
    done("barrow_lintel", out, None, moss=.5)


def helm(M, i):
    """A great helm, polished, no two alike."""
    c = ("steel", "iron", "steel", "rust")[i % 4]
    r = .155
    turned(c, [(0, r * .96), (.1, r), (.24, r * (1.02 if i % 3 else .95)), (.31, r * .72), (.33 + .07 * (i % 3 == 1), r * .12)], 8, M, 0, math.pi / 8)
    box("void", .22, .05, .026, M @ T(0, -r * .93, .19), 0)
    box("edge", .035, .05, .26, M @ T(0, -r * .98, .03), .008)
    for k in range(3):
        box("void", .014, .03, .05, M @ T(.05 + k * .028, -r * .9, .07), 0)
    if i % 4 == 2:
        for x in (-1, 1):
            tube("bone2", [(x * r * .7, 0, .26), (x * r * 1.5, 0, .34), (x * r * 1.7, -.02, .48)], [.035, .025, .006], 5, M)


def oath_table(out):
    """The long table, laid for twelve: six to a side, one place empty."""
    reset(821)
    for k in range(3):
        box("wood" if k % 2 else "beam", 3.9, .36, .1, T(rnd.uniform(-.03, .03), -.38 + k * .38, .78), .02, .008)
    for x in (-1.55, 0, 1.55):
        box("beam", .16, .95, .12, T(x, 0, .67), .02, .008)
        for y in (-.36, .36):
            box("beam", .14, .14, .68, T(x, y, 0, rx=y * -.15), .02, .01)
    box("beam", 3.2, .09, .1, T(0, 0, .22), .015, .006)
    n = 0
    for y, turn in ((.38, 0), (-.36, math.pi)):
        for i in range(6):
            x = -1.6 + i * .64
            M = T(x, y * .72, .88, rz=turn + rnd.uniform(-.12, .12))
            cup = T(x + .2, y * .78, .88)
            turned("steel" if n != 10 else "gold", [(0, .05), (.02, .02), (.09, .018), (.11, .05), (.19, .062)], 7, cup)
            if n == 10:   # the twelfth place
                box("page", .2, .16, .015, M @ T(0, 0, 0, rz=.2), .003)
                ball("furnace", .045, cup @ T(0, 0, .17), 0, (1, 1, .4))
            else:
                helm(M, n)
            n += 1
    for y in (-.98, .98):
        box("wood", 3.6, .32, .08, T(0, y, .42, rz=.01), .015, .008)
        for x in (-1.4, 1.4):
            box("beam", .1, .28, .42, T(x, y), .015, .008)
    for x in (-.95, .33, 1.28):
        turned("page", [(0, .04), (.13 + .06 * (x > 0), .036)], 6, T(x, 0, .88))
        flame(T(x, 0, 1.01 + .06 * (x > 0)), .5)
    done("oath_table", out, "furnace", dist=.6, gain=1.7)


def sleeper_eye(out):
    """The floor, split; under it an eyelid as long as a cart."""
    reset(831)
    n = 13
    for ring, (rx, ry, z, s) in enumerate(((1.75, .8, .0, .34), (2.0, 1.05, -.06, .3))):
        for k in range(n + ring * 3):   # broken slabs heaved up round it
            a = k * math.tau / (n + ring * 3) + rnd.uniform(-.08, .08)
            box(rnd.choice(("stone", "stone2", "slate")), rnd.uniform(.4, .62), rnd.uniform(.3, .45), rnd.uniform(.12, s), T(rx * math.cos(a), ry * math.sin(a), z, rz=a + R, rx=rnd.uniform(.2, .45)), .04, .03)
    turned("void", [(.015, 1.6), (.02, 1.6)], 18, Matrix.Diagonal((1, .47, 1, 1)))
    for s, m in ((1, 12), (-1, 12)):   # two lids, in rows of plates
        for row in range(4):
            q = 1 - row * .24
            for i in range(m - row):
                a = math.pi * (i + .5) / (m - row)
                x, y = 1.42 * math.cos(a) * (.55 + .45 * q), s * (.09 + .5 * q * math.sin(a) ** .8)
                ball("devil2" if (i + row) % 3 else "chitin2", .17, T(x, y, .05 + .15 * (1 - q) * math.sin(a), rz=a), 1, (1.05, .8, .45), .015)
    pts = [(-1.36 + 2.72 * k / 10, .02 * math.sin(k * 1.3), .19 * math.sin(math.pi * k / 10) + .05) for k in range(11)]
    tube("furnace", pts, [.012 + .032 * math.sin(math.pi * k / 10) for k in range(11)], 5)   # it does not close all the way
    for k in range(11):
        x = -1.15 + k * .23
        tube("bone2", [(x, -.06, .2), (x * 1.04, -.2, .3), (x * 1.1, -.3, .24)], [.022, .015, .004], 4)
    done("sleeper_eye", out, "furnace", dist=.7, gain=1.7)


def fuel_pile(out):
    """What he will burn next, sorted by length."""
    reset(841)
    for x in (-1.75, 1.75):
        for y in (-.32, .32):
            tube("beam", [(x, y, 0), (x * 1.02, y, 1.75)], [.075, .06], 6, None, .01)
    z = .12
    for row in range(6):
        k = 5 - row // 3
        for i in range(k):
            y = -.36 + .72 * (i + .5) / k
            tube("wood" if (row + i) % 3 else "bark", [(-1.62, y, z + .02 * i), (1.6 + rnd.uniform(-.2, .12), y + rnd.uniform(-.03, .03), z)], rnd.uniform(.085, .12), 6, None, .012)
        z += .21
    D = T(.55, -.62, .02, rx=-.2)   # a church door leans on it
    prism("wood", arch(.95, 1.15, .95, 5), -.05, .05, D, .02, .006)
    for q in (.35, 1.05):
        box("iron", .85, .03, .07, D @ T(0, -.07, q), .008)
        tube("iron", [(-.3, -.08, q + .03), (.1, -.09, q + .16), (.3, -.08, q + .1)], .015, 4, D)
    W = T(-1.0, -.62, .52, rx=R - .22)   # and a cartwheel
    m = 14
    tube("beam", [(.5 * math.cos(k * math.tau / m), .5 * math.sin(k * math.tau / m), 0) for k in range(m + 1)], .05, 5, W)
    for k in range(4):
        a = k * math.pi / 4
        tube("wood", [(-.48 * math.cos(a), -.48 * math.sin(a), 0), (.48 * math.cos(a), .48 * math.sin(a), 0)], .025, 4, W)
    ball("beam", .1, W, 1)
    for i in range(4):   # the dead lie on top, wrapped, feet to the front, tall ones last
        l = .75 + i * .16
        x = -1.25 + i * .72
        rings("shroud" if i % 2 else "shroud2", [loop(r * .2, q, 7, 0, 0, r * .15) for q, r in ((0, .55), (l * .12, .95), (l * .45, 1.0), (l * .8, 1.15), (l * .9, .7), (l, .75), (l * 1.08, .3))], T(x, -.42, z + .1, rx=-R) @ T(0, 0, 0), .0, .01)
        for q in (.2, .5, .74):
            tube("string", [(.21 * math.cos(a), -.42 + l * q, z + .1 + .17 * math.sin(a)) for a in (0, .8, 1.57, 2.34, 3.14)], .014, 3, T(x))
    box("beam", .55, .5, .42, T(1.9, -.95, 0, rz=.2), .05, .03)   # the chopping block, and the page on it
    box("page", .26, .34, .012, T(1.88, -.98, .43, rz=.35), 0)
    box("void", .16, .05, .004, T(1.88, -.95, .443, rz=.35), 0)
    tube("beam", [(2.05, -.8, .42), (2.42, -.55, 1.0)], .025, 5)
    prism("steel", [(-.13, 0), (.13, -.03), (.1, .2), (-.08, .17)], -.02, .02, T(2.03, -.82, .36, ry=.55, rz=.6), .006)
    done("fuel_pile", out, None, dist=.7, gain=1.8)


def last_fire(out):
    """The fire itself: a ring of the first stones, and three hundred years of ash."""
    reset(851)
    ball("soot", 1.5, T(0, 0, -.35), 2, (1.15, .85, .38), .05)
    n = 11
    for k in range(n):
        a = k * math.tau / n
        x, y = 1.65 * math.cos(a), 1.2 * math.sin(a)
        slab(("stone", "stone2", "slate")[k % 3], .48, .3, rnd.uniform(.45, .62) if y < .3 else rnd.uniform(1.0, 1.5), T(x, y, 0, rz=a + R, rx=.1))
    for k in range(16):
        a, q = rnd.uniform(0, 6.28), rnd.uniform(.3, 1.2)
        ball("furnace" if k % 2 else "soot", rnd.uniform(.07, .15), T(q * math.cos(a), q * .72 * math.sin(a), .2 - q * .08), 0)
    for k in range(5):
        a = k * 1.3
        tube("soot", [(1.0 * math.cos(a), .7 * math.sin(a), .1), (.15 * math.cos(a), .1 * math.sin(a), .55)], [.09, .06], 5, None, .015)
    for x, y, h in ((0, .1, 1.35), (-.55, .2, .9), (.6, .05, .85), (.1, -.4, .6), (-.35, -.3, .5)):
        blaze(T(x, y, .15), .3 * min(1, h), h, 5)
    done("last_fire", out, "fire", dist=.8, gain=1.5)


def cold_spring(out):
    """A basin the water made for itself, white with cold."""
    reset(861)
    for k in range(9):
        a = math.pi * (k / 8)
        slab("slate" if k % 2 else "stone2", .5, .36, .3 + 1.2 * math.sin(a) * (.8 + .2 * (k % 2)), T(.95 * math.cos(a), .15 + .62 * math.sin(a), 0, rz=a + R))
    for k in range(9):
        a = -math.pi * (k + .5) / 9
        ball("stone2" if k % 2 else "pale", .2, T(.95 * math.cos(a), .1 + .6 * math.sin(a), .06, rz=k), 1, (1.1, .9, .75), .03)
    turned("moon", [(.17, .86), (.175, .86)], 14, T(0, .1) @ Matrix.Diagonal((1, .64, 1, 1)))
    tube("moon", [(.05, .66, 1.05), (.03, .5, .95), (0, .36, .6), (.02, .3, .18)], [.05, .065, .06, .1], 6)
    for k in range(9):   # ice, in here
        x = -.7 + k * .175
        tube("edge", [(x, .52, 1.12 - abs(x) * .5), (x, .5, .8 - .12 * (k % 3) - abs(x) * .5)], [.045, .004], 4)
    turned("steel", [(0, .07), (.12, .085), (.13, .02)], 7, T(1.05, -.45, .16, rx=.5))
    done("cold_spring", out, "moon", dist=.6, moss=.2, gain=1.8)


ALL = (barrow_walls, barrow_lintel, oath_table, sleeper_eye, fuel_pile, last_fire, cold_spring)


if __name__ == "__main__":   # v/bin/python godot/dev/blender/night_barrow.py godot/art/own
    import sys
    for f in ALL:
        f(sys.argv[1])
