"""Walls, doorways and floor edges that belong to one gate, for the nights (scripts/night_place.gd) and the classic rooms.
A wall bay is four wide and four high with its face at y -.5, as rooms.bay; a doorway is as wide, open in the middle.
cath_: pale ashlar and tall shafts; pal_: the Throne's black panels and gold; abb_: plaster and oak over a stone foot;
drain_: the city's small brick; barrow_: great stones; orch_: dry stone and roots; cry_: the Crypt's doorway."""
import math
from mathutils import Vector
from kit import *
from rooms import turned, candle, books, book, done as _done, R
from sets import chain


def fin(name, out, light=None, moss=.2, **k):
    _done(name, out, light, moss=moss, dist=k.pop("dist", 1.0), sink=k.pop("sink", 0), **k)


# ---------------------------------------------------------------- the Hollow Cathedral
def nave(seed, shafts=(-1.86, 1.86)):
    """Tall pale courses between slim shafts that run up into the springing of a vault."""
    reset(seed)
    box("inset", 4, .6, 4, T(0, .06), 0)
    box("stone2", 4, .95, .22, T(), .04, .01)
    box("pale", 4, .8, .16, T(0, 0, .22), .05, .008)
    bricks([(.38, -2, 2, -.3), (4, -2, 2, -.3)], "stone", None, .72, 1.3, .035, .03)
    for x in shafts:
        turned("pale", [(.3, .2), (.42, .16), (.5, .1)], 8, T(x, -.42))
        tube("pale", [(x, -.42, .5), (x, -.42, 3.0)], .085, 7)
        turned("stone2", [(1.75, .12), (1.82, .12)], 7, T(x, -.42))
        turned("pale", [(2.95, .1), (3.1, .13), (3.22, .2), (3.3, .2)], 8, T(x, -.42))
        s = -1 if x > 0 else 1
        tube("pale", [(x, -.42, 3.3), (x + s * .12, -.5, 3.7), (x + s * .42, -.66, 4.0)], [.1, .095, .09], 6)


def cath_walls(out):
    nave(3101)   # two blind lancets
    f = prism("stone", arch(3.1, 1.9, .95, 5, .4), -.46, -.28, None, .03, .006)
    for x in (-.74, .74):
        cut(f, prism("inset", [(q + x, z) for q, z in arch(1.2, 1.8, .95, 5, .5)], -2, 1, None, 0, keep=False))
        prism("slate2", [(q + x, z) for q, z in arch(1.22, 1.8, .95, 5, .48)], -.34, -.3, None, 0)
    tube("pale", [(0, -.5, .4), (0, -.5, 2.0)], .07, 6)
    turned("inset", [(0, .2), (.03, .2)], 8, T(0, -.44, 2.85, rx=R))
    fin("cath_wall", out)
    nave(3102)   # a great window, dead saints in what is left of its glass
    f = prism("pale", arch(2.7, 2.35, .95, 6, .75), -.5, -.28, None, .035, .006)
    cut(f, prism("inset", arch(2.2, 2.35, .95, 6, .92), -2, 1, None, 0, keep=False))
    prism("moon", arch(2.24, 2.35, .95, 6, .9), -.32, -.3, None, 0)
    for r in range(6):
        for c in range(4):
            if rnd.random() < .62:
                x, z = -.82 + c * .55, 1.0 + r * .42
                box(rnd.choice(("wine", "gold", "slate", "wine2", "cloth")), .44, .02, .34, T(x, -.34, z, ry=rnd.uniform(-.06, .06)), 0, .02)
    for x in (-.55, 0, .55):
        box("soot", .05, .07, 2.5 if x == 0 else 2.2, T(x, -.36, .92), 0)
    for z in (1.4, 1.95, 2.5):
        box("soot", 2.1, .05, .04, T(0, -.36, z), 0)
    box("pale", 2.9, .62, .13, T(0, -.3, .66), .03, .008)
    fin("cath_wall_glass", out, "moon")
    nave(3103)   # a knight in his recess
    f = prism("stone2", arch(2.7, 1.3, .8, 6, .4), -.5, -.28, None, .03, .006)
    cut(f, prism("inset", arch(2.3, 1.3, .8, 6, .45), -2, 1, None, 0, keep=False))
    prism("soot", arch(2.34, 1.3, .8, 6, .4), -.32, -.3, None, 0)
    box("stone2", 2.5, .7, .62, T(0, -.42, .38), .04, .008)
    for i in range(5):
        prism("inset", [(q * .9 - .96 + i * .48, z) for q, z in arch(.36, .7, .95, 3, .46)], -.8, -.76, None, 0)
    turned("pale", [(0, .2), (.5, .24), (1.1, .17), (1.6, .13)], 8, T(.75, -.48, 1.12, ry=-R), .01)
    ball("pale", .17, T(.98, -.48, 1.18), 1)
    box("pale", .06, .5, .05, T(.3, -.48, 1.33), .01)
    box("steel", 1.15, .05, .04, T(-.2, -.48, 1.35), 0)
    for x in (-1.0, 1.1):
        candle(T(x, -.68, 1.0), .22, .05)
    fin("cath_wall_tomb", out, "window")
    nave(3104)   # a curtain on a rail, and feet under it
    tube("gold", [(-1.4, -.6, 3.05), (1.4, -.6, 3.05)], .045, 6)
    n = 13
    for i in range(n):
        x0, x1 = -1.35 + 2.7 * i / n, -1.35 + 2.7 * (i + 1) / n
        d0, d1 = .08 * math.sin(i * 2.1), .08 * math.sin((i + 1) * 2.1)
        lo = .52 + rnd.uniform(0, .1)
        rings("wine" if i % 3 else "wine2", [[Vector((x0, -.6 + d0, z)), Vector((x1, -.6 + d1, z)), Vector((x1, -.57 + d1, z)), Vector((x0, -.57 + d0, z))] for z in (lo, 1.8, 3.05)], None, 0, .012)
    for x in (-.4, -.2, .75):
        box("bone2", .1, .24, .09, T(x, -.66, .38), .02)
    fin("cath_wall_curtain", out)
    nave(3105)   # the wall has let go of its stones
    for i in range(6):
        x, z = rnd.uniform(-1.2, 1.2), .9 + i * .42
        box("void", rnd.uniform(.5, .9), .04, .42, T(x, -.33, z), 0)
    tube("void", [(-.9, -.36, 3.9), (-.4, -.37, 3.0), (-.6, -.37, 2.2), (.1, -.37, 1.3), (0, -.37, .5)], [.03, .07, .09, .06, .02], 4)
    for i in range(11):
        box(rnd.choice(("stone", "stone2", "pale")), rnd.uniform(.25, .6), .35, .28, T(rnd.uniform(-1.5, 1.5), rnd.uniform(-1.0, -.62), 0 if i < 8 else .24, rz=i, rx=.1), .04, .03)
    turned("pale", [(0, .11), (1.1, .11)], 8, T(-1.2, -.95, .12, ry=R, rz=.2))
    fin("cath_wall_worn", out, moss=.35)
    reset(3106)   # the doorway: a pointed arch in three orders, a ring of teeth on the last
    for k, (w, y) in enumerate(((3.9, -.1), (3.35, -.28), (2.95, -.44))):
        f = prism(("stone2", "pale", "stone")[k], arch(w, 1.85 - k * .06, .9, 7), y - .2, y + .35, None, .03, .006)
        cut(f, prism("inset", arch(w - .62, 1.8 - k * .06, .9, 7, -.1), -3, 3, None, 0, keep=False))
    for x in (-1, 1):
        box("stone2", .62, 1.1, .3, T(x * 1.6, -.1), .04, .01)
        tube("pale", [(x * 1.52, -.68, .3), (x * 1.52, -.68, 1.8)], .08, 7)
        turned("pale", [(1.75, .08), (1.92, .17)], 7, T(x * 1.52, -.68))
    pts = arch(2.42, 1.75, .9, 9)[2:]
    for x, z in pts[1:-1:2]:
        prism("bone", [(-.07, 0), (.07, 0), (0, -.24)], -.66, -.6, T(x, 0, z, ry=-x * .5), 0)
    skull(T(0, -.72, 3.42), "pale", .42, False, 1)
    fin("cath_door", out)


# ---------------------------------------------------------------- the Throne of Ash
def hall(seed, half=(-1, 1)):
    """Black panelling with gold lines on a high dark foot; the top is burnt."""
    reset(seed)
    box("soot", 4, .6, 3.75, T(0, .04), 0)
    box("slate2", 4, .95, .3, T(), .04, .008)
    box("slate", 4, .85, .5, T(0, 0, .3), .03, .006)
    box("gold", 4, .06, .05, T(0, -.44, .82), 0)
    for x in half:
        box("black", 1.7, .16, 2.2, T(x, -.3, .98), .03, .004)
        for q in (-.72, .72):
            box("gold", .04, .03, 1.94, T(x + q, -.39, 1.1), 0)
        for z in (1.1, 3.0):
            box("gold", 1.44, .03, .04, T(x, -.39, z), 0)
    for x in (-1.94, 0, 1.94):
        box("slate2", .24 if x else .3, .3, 3.0, T(x * .97, -.34, .4), .03, .005)
        box("gold", .3 if x else .38, .36, .1, T(x * .97, -.34, 3.28), .015)
    for i in range(9):   # what the fire left of the cornice
        box("soot" if i % 2 else "slate2", .46, .8, rnd.uniform(.16, .55), T(-1.78 + i * .445, -.02, 3.4), .03, .02)


def palace_walls(out):
    hall(3201); fin("pal_wall", out, moss=0, gain=2.3)
    hall(3202, ())   # a mirror that has given up on showing anything
    prism("gold", arch(2.9, 2.2, .9, 7, .95), -.46, -.28, None, .04, .01)
    prism("slate", arch(2.5, 2.15, .9, 7, 1.12), -.49, -.44, None, 0)
    prism("moon", arch(2.44, 2.13, .9, 7, 1.15), -.5, -.48, None, 0)
    for i in range(9):
        a = i * math.tau / 9 + .2
        L = rnd.uniform(.5, 1.1)
        tube("void", [(.2, -.51, 1.95), (.2 + math.cos(a) * L * .5, -.51, 1.95 + math.sin(a) * L * .5 + rnd.uniform(-.08, .08)), (.2 + math.cos(a) * L * .95, -.51, 1.95 + math.sin(a) * L * .8)], [.03, .02, .006], 3)
    skull(T(0, -.55, 3.3), "gold", .42, False, 1)
    fin("pal_wall_mirror", out, moss=0, gain=2.3)
    hall(3203, ())   # a hanging with a crown on it, half burnt
    n = 12
    for i in range(n):
        x0, x1 = -1.5 + 3.0 * i / n, -1.5 + 3.0 * (i + 1) / n
        lo = 1.0 + .9 * abs(math.sin(i * .9)) * (.4 + i / n)
        d = .05 * math.sin(i * 1.7)
        rings("wine2" if i % 4 == 0 else "wine", [[Vector((x0, -.44 + d, z)), Vector((x1, -.44 + d, z)), Vector((x1, -.41 + d, z)), Vector((x0, -.41 + d, z))] for z in (lo, 3.15)], None, 0, .012)
        box("soot", (x1 - x0) * 1.05, .04, .1, T((x0 + x1) / 2, -.43 + d, lo - .03), 0, .02)
    prism("gold", [(-.55, 2.2), (.55, 2.2), (.65, 2.8), (.3, 2.5), (0, 2.95), (-.3, 2.5), (-.65, 2.8)], -.54, -.49, None, 0)
    tube("gold", [(-1.65, -.5, 3.18), (1.65, -.5, 3.18)], .05, 6)
    fin("pal_wall_hanging", out, moss=0, gain=2.3)
    hall(3204, (1,))   # burnt through to the lath
    prism("void", [(-1.75, 1.0), (-.3, .95), (-.2, 1.7), (-.45, 2.3), (-.3, 2.9), (-1.0, 3.15), (-1.7, 2.8)], -.34, -.28, None, 0)
    for i in range(8):
        box("beam" if i % 3 else "soot", rnd.uniform(1.0, 1.5), .05, .07, T(-1.02 + rnd.uniform(-.1, .1), -.36, 1.1 + i * .24, ry=rnd.uniform(-.09, .09)), 0, .01)
    for i in range(3):
        box("soot", .1, .08, 2.0, T(-1.6 + i * .6, -.33, 1.0, ry=rnd.uniform(-.04, .04)), 0, .02)
    for i in range(9):
        ball(("shroud2", "soot", "stone2")[i % 3], rnd.uniform(.14, .3), T(rnd.uniform(-1.6, .2), -.72, .02), 1, (1.3, .8, .5), .03)
    fin("pal_wall_burnt", out, moss=0, gain=2.3)
    hall(3205, ())   # kings in a row, each with the same face
    for x in (-1.2, 0, 1.2):
        f = prism("slate", [(q + x, z) for q, z in arch(.98, 2.1, .9, 5, .85)], -.5, -.28, None, .03, .006)
        cut(f, prism("soot", [(q + x, z) for q, z in arch(.76, 2.1, .9, 5, .95)], -2, 1, None, 0, keep=False))
        turned("stone2", [(0, .2), (.5, .16), (.95, .22), (1.1, .09)], 8, T(x, -.42, .95), .01)
        skull(T(x, -.46, 2.02), "stone", .28, False, 1)
        turned("gold", [(0, .13), (.12, .16)], 6, T(x, -.46, 2.27))
    fin("pal_wall_kings", out, moss=0, gain=2.3)
    reset(3206)   # the doorway: black posts, a gold lintel with a crown, burnt curtains tied back
    for x in (-1, 1):
        box("slate2", .8, 1.1, .35, T(x * 1.62, 0), .04, .008)
        box("black", .6, .9, 2.6, T(x * 1.65, 0, .35), .04, .008)
        for q in (-.18, .18):
            box("gold", .04, .04, 2.3, T(x * 1.65 + q, -.47, .5), 0)
        skull(T(x * 1.65, -.55, 2.6), "gold", .38, False, 1)
        tube("wine", [(x * 1.3, -.35, 2.9), (x * 1.0, -.38, 2.3), (x * 1.28, -.38, 1.5), (x * 1.2, -.38, .5)], [.16, .2, .1, .19], 6, None, .03)
        turned("gold", [(0, .13), (.07, .13)], 7, T(x * 1.28, -.38, 1.48))
    box("slate2", 4, 1.0, .5, T(0, 0, 2.95), .05, .01)
    box("gold", 4, .08, .07, T(0, -.52, 3.05), 0)
    box("slate", 4, 1.1, .2, T(0, 0, 3.45), .04, .01)
    prism("gold", [(-.5, 3.1), (.5, 3.1), (.62, 3.85), (.28, 3.45), (0, 4.0), (-.28, 3.45), (-.62, 3.85)], -.66, -.54, None, .02)
    fin("pal_door", out, moss=0, gain=2.3)


# ---------------------------------------------------------------- Vane Abbey
def cell(seed, posts=(-1.9, 0, 1.9), braces=True):
    """A foot of field stone, then lime plaster between oak posts."""
    reset(seed)
    box("plaster", 4, .6, 3.5, T(0, .04), 0)
    bricks([(0, -2, 2, -.4), (.95, -2, 2, -.36)], "stone2", None, .32, .6, .05, .05)
    box("stone2", 4, .72, .92, T(0, .02), 0)
    box("beam", 4, .86, .16, T(0, 0, .94), .03, .01)
    for x in posts:
        box("beam", .24, .2, 2.4, T(x, -.33, 1.08), .025, .012)
    box("beam", 4, .3, .22, T(0, -.3, 3.3), .03, .012)
    if braces:
        for x in (-1, 1):
            box("beam", .17, .14, 1.35, T(x * 1.72, -.3, 2.05, ry=-x * .72), .02, .01)
    for i in range(9):   # rafters' ends
        box("beam", .2, .95, .2, T(-1.78 + i * .445, -.05, 3.52), .025, .012)
    box("wood", 4, .85, .12, T(0, 0, 3.72), .02, .01)
    for i in range(5):
        prism("inset", [(0, 0), (.3, .06), (.45, .3), (.2, .42), (-.05, .25)], -.275, -.262, T(rnd.uniform(-1.6, 1.2), 0, rnd.uniform(1.2, 2.7)), 0)


def abbey_walls(out):
    cell(3301); fin("abb_wall", out)
    cell(3302, (-1.9, 1.9), False)   # shelves let into the plaster
    box("beam", 3.3, .3, 2.1, T(0, -.3, 1.12), .03, .01)
    for r in range(4):
        z = 1.2 + r * .5
        box("soot", 3.05, .02, .42, T(0, -.46, z), 0)
        box("wood", 3.1, .3, .05, T(0, -.52, z - .04), .01)
        books(-1.45, 1.3 - .5 * (r % 2), z + .01, -.52, .34, .15, .18)
    fin("abb_wall_books", out)
    cell(3303, (-1.9, 1.9), False)   # a painted dance of the dead, most of it gone
    prism("page", [(-1.6, 1.3), (1.6, 1.25), (1.7, 2.9), (-.2, 3.05), (-1.65, 2.8)], -.285, -.27, None, 0)
    for i in range(6):
        x = -1.35 + i * .54
        c = "ink" if i % 2 else "wine"
        prism(c, [(x - .16, 1.4), (x + .14, 1.4), (x + .1, 2.1), (x - .08, 2.12)], -.3, -.286, None, 0, .02)
        turned("ink" if i % 2 == 0 else "bone2", [(0, .11), (.015, .11)], 7, T(x, -.286, 2.27, rx=R))
        tube(c, [(x + .08, -.29, 2.0), (x + .3, -.29, 1.85 + .2 * (i % 2)), (x + .5, -.29, 2.0)], .025, 3)
    box("ink", 3.0, .012, .03, T(0, -.292, 1.36), 0)
    for i in range(6):
        prism("plaster", [(0, 0), (.4, .1), (.5, .4), (.1, .5), (-.15, .2)], -.31, -.29, T(rnd.uniform(-1.5, 1.2), 0, rnd.uniform(1.25, 2.5)), 0)
    fin("abb_wall_painted", out)
    cell(3304)   # small square panes and a sill with a pot on it
    for x in (-.95, .95):
        box("beam", 1.3, .24, 1.35, T(x, -.31, 1.5), .03, .01)
        box("moon", 1.06, .03, 1.1, T(x, -.43, 1.62), 0)
        for q in (-.18, .18):
            box("soot", .035, .04, 1.1, T(x + q, -.45, 1.62), 0)
        for z in (1.98, 2.35):
            box("soot", 1.06, .04, .035, T(x, -.45, z), 0)
        box("wood", 1.5, .5, .08, T(x, -.42, 1.42), .02, .008)
    turned("tile", [(0, .11), (.2, .15), (.26, .12)], 8, T(-.7, -.58, 1.5))
    candle(T(1.2, -.56, 1.5), .2, .05)
    fin("abb_wall_panes", out, "moon")
    cell(3305, (-1.9, 1.9))   # ink has come through it
    for i in range(8):
        x = -1.3 + i * .37
        top, low = 3.2 - .25 * (i % 3), 1.1 + rnd.uniform(0, 1.2)
        prism("ink", [(x - .16, top), (x + .17, top), (x + .09, (top + low) / 2), (x + .035, low), (x - .03, low), (x - .1, (top + low) / 2)], -.3, -.27, None, 0, .015)
    turned("ink", [(0, .75), (.03, .7)], 10, T(0, -.85, 0), .04)
    fin("abb_wall_ink", out)
    reset(3306)   # the doorway: an oak frame with knees, a rush light, a line cut over it
    for x in (-1, 1):
        box("stone2", .7, 1.0, .5, T(x * 1.65, 0), .05, .015)
        box("beam", .42, .6, 2.5, T(x * 1.6, 0, .5), .04, .012)
        tube("beam", [(x * 1.5, 0, 1.95), (x * 1.1, 0, 2.55), (x * .7, 0, 2.95)], [.13, .16, .13], 5)
    box("beam", 4, .7, .42, T(0, 0, 2.95), .05, .015)
    for i in range(11):
        box("ink", .1 + .06 * (i % 3), .02, .035, T(-1.4 + i * .28, -.36, 3.14 - .1 * (i % 2)), 0)
    prism("wood", [(-2, 3.37), (2, 3.37), (0, 4.0)], -.3, .25, None, .03, .01)
    candle(T(-1.62, -.4, .5), .3, .06)
    fin("abb_door", out, "window")


# ---------------------------------------------------------------- the Rat Warren's drains
def drain(seed, skip=.02):
    """Small brick on a wet stone kerb, leaning out into the spring of a round vault."""
    reset(seed)
    box("inset", 4, .6, 3.0, T(0, .08), 0)
    box("stone2", 4, 1.2, .3, T(0, -.08), .06, .02)
    bricks([(.3, -2, 2, -.24), (2.1, -2, 2, -.24), (2.7, -2, 2, -.36), (3.15, -2, 2, -.6)], "tile", None, .2, .5, .04, .04, skip)
    box("tile2", 4, 1.0, .24, T(0, -.12, 3.1), .05, .03)


def drain_walls(out):
    drain(3401); fin("drain_wall", out, moss=.7)
    drain(3402)   # a smaller pipe comes in, and drips
    turned("stone2", [(0, .62), (.16, .62)], 12, T(0, -.2, 1.35, rx=R))
    turned("void", [(0, .46), (.02, .46)], 12, T(0, -.38, 1.35, rx=R))
    for x in (-.2, 0, .2):
        tube("rust", [(x, -.4, .92), (x, -.4, 1.78)], .025, 4)
    prism("weed", [(-.2, 1.0), (.22, 1.0), (.12, .3), (-.08, .3)], -.36, -.3, None, 0, .03)
    fin("drain_wall_pipe", out, moss=.8)
    drain(3403, .16)   # gnawed through
    prism("void", [(-.7, .3), (.6, .3), (.75, .95), (.2, 1.35), (-.5, 1.1)], -.3, -.26, None, 0, .04)
    for i in range(13):
        box("tile" if i % 3 else "tile2", .3, .16, .13, T(rnd.uniform(-1.2, 1.2), rnd.uniform(-1.0, -.7), .0 + .1 * (i % 2), rz=i * 1.3), .01, .015)
    for x in (-.16, -.04):
        ball("eyes", .03, T(x, -.32, .62), 0)
    fin("drain_wall_gnawed", out, "eyes", moss=.7)
    reset(3404)   # the doorway: a round mouth of brick, a broken grating hanging in it
    n = 15
    for i in range(n):
        a = math.pi * (i + .5) / n
        box("tile" if i % 2 else "tile2", .34, 1.0, .5, T(1.42 * math.cos(a), 0, 1.5 + 1.42 * math.sin(a), ry=R - a), .04, .02)
    for x in (-1, 1):
        walls(.62, .95, 1.6, T(x * 1.68, 0), 1.0, "tile", (0,), course=.2, long=.4)
        box("stone2", .8, 1.2, .28, T(x * 1.62, 0), .05, .02)
    for i in range(6):
        x = -1.05 + i * .42
        top = 1.5 + math.sqrt(max(0, 1.44 - x * x))
        tube("rust", [(x, -.1, top), (x + .03 * (i % 2), -.12, top - rnd.uniform(.35, .8))], .03, 4)
    box("rust", 2.3, .05, .06, T(0, -.12, 2.35), 0)
    fin("drain_door", out, moss=.7)


# ---------------------------------------------------------------- Barrow and Orchard
def barrow_more(out):
    reset(3501)   # corbelled small stones under one great slab
    box("soot", 4, .6, 3.3, T(0, .08), 0)
    for r in range(8):
        x = -2
        while x < 1.95:
            w = min(rnd.uniform(.45, .95), 2 - x)
            box(rnd.choice(("stone2", "slate", "stone")), w - .03, .5, .38, T(x + w / 2, -.12 - r * .035, r * .38), .05, .02)
            x += w
    for x in (-1, 1):
        box("stone", 1.96, 1.1, .5, T(x, -.12, 3.02, ry=x * .02), .1, .04, .92)
    fin("barrow_wall_corbel", out, gain=2.1)
    reset(3502)   # a side cell: two posts, a lintel and somebody folded up inside
    box("soot", 4, .6, 3.2, T(0, .12), 0)
    for x in (-1, 1):
        box("stone", .75, .85, 2.0, T(x * 1.15, -.15, 0, ry=-x * .04), .09, .04, .9)
        box("slate", .6, .8, 2.7, T(x * 1.75, -.1, 0, ry=x * .02), .09, .04, .9)
    box("stone2", 2.9, .95, .55, T(0, -.15, 1.98, ry=.02), .1, .03, .95)
    for k in range(5):
        box("slate" if k % 2 else "stone2", .82, .6, .6, T(-1.6 + k * .8, -.05, 2.6), .09, .05)
    box("void", 1.6, .05, 1.95, T(0, -.2), 0)
    skull(T(.1, -.42, .55, rx=.35, rz=.3), "bone", .44, True, 1)
    for x in (-1, 1):
        tube("bone2", [(x * .14, -.35, .15), (x * .26, -.68, .62), (x * .18, -.7, .05)], .05, 5)
        tube("bone", [(x * .22, -.36, .6), (x * .3, -.6, .4), (0, -.72, .42)], .035, 4)
    fin("barrow_wall_cell", out, gain=2.1)
    reset(3503)   # the doorway: two leaning stones, one across
    for x in (-1, 1):
        box("stone" if x < 0 else "stone2", .8, .95, 2.7, T(x * 1.62, 0, 0, ry=x * -.05), .1, .04, .88)
        box("slate", .5, .5, .4, T(x * 1.75, -.55, 0, rz=x), .06, .03)
    box("stone", 3.9, 1.05, .62, T(0, 0, 2.62, ry=-.02), .11, .04, .93)
    for k in range(5):
        tube("void", [(-1.0 + k * .5, -.54, 2.8), (-.88 + k * .5, -.54, 3.06), (-.76 + k * .5, -.54, 2.8)], .025, 3)
    fin("barrow_door", out, gain=2.1)


def orchard_more(out):
    reset(3511)   # a dry wall somebody stopped mending
    for r in range(4):
        x = -2
        while x < 1.95:
            w = min(rnd.uniform(.35, .75), 2 - x)
            if not (r == 3 and -.7 < x < .9):
                box(rnd.choice(("stone2", "slate", "stone")), w - .02, .62 - r * .05, .34, T(x + w / 2, 0, r * .32, ry=rnd.uniform(-.03, .03)), .06, .03)
            x += w
    for i in range(12):
        if i in (4, 5, 6, 7):
            continue
        box("slate2", .1, .55, .4, T(-1.85 + i * .335, 0, 1.24, ry=.25), .03, .02)
    for i in range(6):
        box("stone2", .3, .3, .22, T(rnd.uniform(-.8, .9), -.55 - rnd.uniform(0, .3), 0, rz=i), .05, .03)
    fin("orch_wall", out, moss=.9, gain=1.7)
    reset(3512)   # roots plaited into a hedge as high as a man
    for i in range(15):
        x = -1.95 + i * .28
        s = rnd.uniform(-.4, .4)
        tube("bark" if i % 2 else "bark2", [(x, .1 * math.sin(i), 0), (x + s, -.18 * math.cos(i * 1.3), .9), (x - s * .4, .12, 1.7), (x + s * 1.3, -.05, 2.2 + .35 * (i % 3))], [.13, .1, .08, .02], 5, None, .02)
    for i in range(5):
        z = .45 + i * .38
        tube("bark2", [(-2, 0, z), (-.9, -.2, z + .12), (0, .1, z - .08), (1, -.18, z + .1), (2, 0, z)], .06, 4, None, .02)
    for i in range(16):
        x, z = rnd.uniform(-1.9, 1.9), rnd.uniform(.5, 2.2)
        tube("rust", [(x, -.1, z), (x + rnd.uniform(-.1, .1), -.4, z + .1)], [.03, .003], 3)
    fin("orch_hedge", out, moss=.4, gain=1.7)
    reset(3513)   # the way through: two iron trees that have grown into each other
    for x in (-1, 1):
        tube("rust", [(x * 1.7, 0, 0), (x * 1.75, 0, 1.0), (x * 1.5, 0, 2.0), (x * .8, 0, 2.75), (-x * .1, -.1 * x, 3.0), (-x * .9, -.12 * x, 2.8)], [.3, .22, .18, .13, .09, .03], 7, None, .03)
        for k in range(4):
            a = k * 1.6
            tube("rust", [(x * 1.7, 0, .15), (x * 1.7 + .4 * math.cos(a), .35 * math.sin(a), .06), (x * 1.7 + .65 * math.cos(a), .55 * math.sin(a), -.02)], [.16, .1, .03], 5)
        for k in range(5):
            z = 1.2 + k * .4
            tube("rust", [(x * (1.7 - k * .13), 0, z), (x * (2.0 - k * .05), -.2, z + .4), (x * (2.05 - k * .1), -.15 + .1 * k, z + .75)], [.08, .045, .008], 4)
    fin("orch_door", out, moss=.15, gain=1.5)


# ---------------------------------------------------------------- the Crypt's doorway, and the edges of floors
def crypt_door(out):
    reset(3521)   # low and round, its iron drawn up into the stone
    n = 11
    for i in range(n):
        a = math.pi * (i + .5) / n
        box("stone" if i % 2 else "stone2", .5, 1.05, .52, T(1.45 * math.cos(a), 0, 1.35 + 1.45 * math.sin(a), ry=R - a), .05, .015)
    for x in (-1, 1):
        for k in range(3):
            box("stone2" if k % 2 else "stone", .72, 1.05, .46, T(x * 1.64, 0, k * .47), .05, .015)
        box("stone", .8, 1.0, .5, T(x * 1.6, 0, 2.75), .05, .02)
    box("stone2", 4, 1.0, .24, T(0, 0, 3.24), .05, .012)
    for i in range(6):
        x = -1.0 + i * .4
        z = 1.35 + math.sqrt(max(0, 1.3 - x * x))
        tube("iron", [(x, 0, z), (x, 0, z - .45)], .045, 5)
        turned("iron", [(0, .005), (.16, .06)], 5, T(x, 0, z - .6))
    skull(T(0, -.6, 2.72), "bone2", .42, False, 1)
    fin("cry_door", out, moss=.5)


def edges(out):
    """Where a floor steps up or drops: `floor_step` leads up to -y's far side by two steps (.55 high), `pit_side` is the
    wall of a sunken place seen from it, `pit_side_earth` the same in earth."""
    reset(3531)
    box("stone2", 4, .5, .28, T(0, -.25), .04, .012)
    box("stone", 4, .5, .55, T(0, .22), .04, .012)
    for x in (-1.3, .1, 1.2):
        box("inset", .02, .52, .02, T(x, -.25, .275), 0)
    fin("floor_step", out, moss=.25)
    reset(3532)
    bricks([(0, -2, 2, 0), (1.75, -2, 2, 0)], "stone2", None, .42, .8, .05, .05)
    box("inset", 4, .3, 1.75, T(0, .17), 0)
    box("stone", 4, .5, .16, T(0, .1, 1.7), .04, .012)
    fin("pit_side", out, moss=.5, gain=1.2)
    reset(3533)
    box("dirt", 4, .3, 1.8, T(0, .2), 0)
    for i in range(26):
        ball(("dirt", "earth", "stone2")[i % 3], rnd.uniform(.2, .36), T(rnd.uniform(-1.9, 1.9), .02, rnd.uniform(0, 1.6)), 1, (1.2, .5, .9), .04)
    for i in range(5):
        x = -1.6 + i * .8
        tube("bark", [(x, 0, 1.75), (x + .1, -.2, 1.2), (x + rnd.uniform(-.3, .3), -.15, .4)], [.07, .05, .01], 4)
    fin("pit_side_earth", out, moss=.3, gain=1.6)


ALL = (cath_walls, palace_walls, abbey_walls, drain_walls, barrow_more, orchard_more, crypt_door, edges)
