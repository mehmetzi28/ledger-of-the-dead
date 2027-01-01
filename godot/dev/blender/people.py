"""Heads for the kinds of people who shared one body and so one face (O10): each kind keeps its body's stance, armour and
weapons and gets a head of its own, some a piece on the chest as well. The body comes without its head (NAME_), the head
is set on its neck in the game (KayKit.WHO). Drawn in the same place and at the same size as the heads in bodies.py: the
neck at z 1.66, eyes at 1.81, the crown at 1.96, looking to -y."""
import math
from mathutils import Vector, Matrix
from kit import *
import bodies
from bodies import J, skin, sheet, cowl, face, rag, squat, _chain, _candle
from bosses import band, coronet, star, hoop, _hat, _collar, _cross, _ram, _wings, loop

TAU, sin, cos = math.tau, math.sin, math.cos
HEAD, CHEST = {}, {}


def head(f):
    HEAD[f.__name__] = f
    return f


def chest(f):
    CHEST[f.__name__] = f
    return f


def hair(col, l, n=11, a0=-15, a1=195, r=.034, top=1.93, wet=0.0, k=.118):
    """Locks from the crown down the sides and back, l long."""
    for i in range(n):
        a = math.radians(a0 + (a1 - a0) * i / (n - 1))
        d = l * rnd.uniform(.75, 1.1)
        c, s = cos(a), sin(a)
        tube(col, [(.05 * c, .02 + .05 * s, top + .02), (k * c, .012 + (k + .01) * s, top - .05), ((k + .018) * c, .015 + (k + .03) * s, top - .05 - d * .5), ((k + .014 - wet) * c, .02 + (k + .035) * s, top - .05 - d)], [r * .8, r, r * .9, .003], 4, None, .003)


def beard(col, l, w=.075, n=5, y=-.115):
    for i in range(n):
        x = w * (2 * i / (n - 1) - 1)
        d = l * (1 - .45 * abs(2 * i / (n - 1) - 1))
        tube(col, [(x, y - .012 * (1 - abs(x) / w), 1.735), (x * .9, y - .03, 1.7 - d * .4), (x * .4, y - .02, 1.7 - d)], [.024, .026, .003], 4, None, .003)


def cap(col, z0, r, top=1.99, n=12, y=.008, jit=.002, dome=1.0):
    """A close shell over the skull, open below."""
    h = top - z0
    return skin(col, [(z0, r, r * 1.1, y), (z0 + h * .35, r * 1.0, r * 1.09, y), (z0 + h * .7, r * .82 * dome, r * .92 * dome, y + .006), (z0 + h * .93, r * .42, r * .47, y + .01), (top, r * .1, r * .1, y + .01)], n, None, jit)


def helm(col, z0=1.645, r=.155, top=2.0, n=12, front=0.0):
    return skin(col, [(z0, r * .8, r * .85, -.008), (z0 + .05, r * .98, r * 1.07, -.008), (z0 + .16, r * 1.02, r * 1.13 + front, -.005), (z0 + .27, r * .96, r * 1.06, 0), (top - .02, r * .58, r * .64, .006), (top, r * .2, r * .22, .008)], n, None, .002)


def slit(h, w=.2, z=1.83, t=.022):
    cut(h, box("void", w, .2, t, T(0, -.17, z - t / 2), 0, keep=False))


def eyes(y=-.12, z=1.808, x=.048, r=.021):
    for s in (-1, 1):
        ball("glow", r, T(s * x, y, z), 1)


def nails(col, n, r, z, l, up=.4, a0=0.0, y=.008, w=.011):
    for i in range(n):
        a = a0 + i * TAU / n
        tube(col, [(r * cos(a), y + r * 1.06 * sin(a), z), ((r + l) * cos(a), y + (r + l) * 1.06 * sin(a), z + l * up)], [w, .002], 4)


def weed(col, n, z, l, r=.13, a0=0, a1=360, w=.02):
    for i in range(n):
        a = math.radians(a0 + (a1 - a0) * i / max(1, n - 1)) + rnd.uniform(-.1, .1)
        d = l * rnd.uniform(.6, 1.15)
        c, s = cos(a), sin(a)
        tube(col if i % 3 else "verdigris", [(r * c, r * 1.08 * s, z), ((r + .03) * c, (r + .035) * s, z - d * .5), ((r + .012) * c, (r + .016) * s, z - d)], [w, w * .8, .003], 4, None, .004)


def barnacles(n, r, z0, z1, a0=180, a1=360):
    for i in range(n):
        a, z = math.radians(rnd.uniform(a0, a1)), rnd.uniform(z0, z1)
        M = T(r * cos(a), r * 1.08 * sin(a), z)
        ball("pale", rnd.uniform(.012, .022), M, 0)
        ball("void", .008, T((r + .014) * cos(a), (r + .014) * 1.08 * sin(a), z), 0)


# ---------------------------------------------------------------- the seven gates
@head
def chandler():
    """A fat man who dips his own scalp: candles burn on it, tallow down his cheeks."""
    face("tan", "bark2", T(0, -.02, 0), True, 0)
    skin("tan", [(1.62, .1, .11, 0), (1.67, .125, .14, -.02), (1.73, .125, .14, -.02), (1.77, .1, .12, -.01)], 12, None, .003)
    skin("page", [(1.885, .124, .138, .008), (1.93, .11, .122, .012), (1.97, .06, .07, .015), (1.985, .02, .02, .015)], 13, None, .004, .05, (.008, .003))
    for i, (x, y, h) in enumerate(((0, .0, .13), (.06, .03, .09), (-.055, .04, .11), (.03, -.06, .06), (-.05, -.045, .05))):
        _candle(x, y, 1.95, h, None, .02)
    for x, z, l in ((-.09, 1.9, .16), (.1, 1.9, .11), (.075, 1.9, .2), (-.055, 1.91, .07)):
        tube("page", [(x, -.105 - .02 * (abs(x) < .08), z), (x * 1.05, -.12, z - l * .5), (x * 1.05, -.118, z - l)], [.016, .014, .02], 5)


@chest
def chandler_apron():
    prism("canvas", [(-.13, 1.42), (.13, 1.42), (.17, .98), (-.17, .98)], -.2, -.165, None, 0, .003)
    for i in range(6):
        tube("page", [(-.12 + i * .048, -.205, 1.3), (-.12 + i * .048, -.207, 1.12 - .02 * (i % 3))], [.012, .018], 5)
    tube("string", [(-.15, -.2, 1.305), (.0, -.215, 1.3), (.15, -.2, 1.305)], .008, 4)


@head
def tide():
    """A drowned hood of weed, a pale face with no lips, shells grown on the brow."""
    cowl("verdigris", T(0, .012, 1.645), .68, w=.33, peak=.0)
    face("pallor", "slate", T(0, -.024, 0), True, .7)
    weed("weed", 13, 1.93, .4, .165, -30, 210, .022)
    weed("weed", 5, 1.9, .16, .14, 215, 325, .012)
    barnacles(9, .172, 1.86, 1.98, 190, 350)
    for x in (-1, 1):
        for i in range(3):   # gills
            tube("wine", [(x * .1, -.085 + i * .02, 1.72 - i * .012), (x * .112, -.05 + i * .02, 1.69 - i * .012)], .006, 3)


@head
def barrow():
    """An old king's man: a ridged helm with ringed eyes and two broken wings, nothing inside it."""
    h = helm("rust", 1.68, .15, 2.0)
    cut(h, prism("void", [(-.09, 1.68), (.09, 1.68), (.07, 1.8), (-.07, 1.8)], -.5, -.08, None, 0, keep=False))
    for x in (-1, 1):
        ball("void", .045, T(x * .055, -.14, 1.83), 1, (1, .5, .8))
        ball("glow", .02, T(x * .055, -.166, 1.83), 1)
        hoop("gold", .045, .01, -.178, -.15, T(x * .055, 0, 1.83), 10)
        for i in range(4 if x < 0 else 2):
            prism("bone2", [(0, 0), (.05, .02), (.09 + .03 * i, .2 + .05 * i), (.05 + .03 * i, .17 + .04 * i)], -.01, .01, T(x * .15, .02 + i * .03, 1.85, ry=x * .25, rz=0 if x > 0 else math.pi), 0)
    prism("gold", [(-.014, 1.7), (.014, 1.7), (.018, 1.98), (-.018, 1.98)], -.19, -.15, None, .004)
    for a in range(4):
        box("iron", .028, .07, .05, T(0, -.08 + a * .06, 1.985 - .012 * abs(a - 1.5)), .006)


@head
def pyre_witch():
    """A crooked hat with its point alight, hair burnt to strings, soot to the eyes."""
    face("tan", "soot", T(0, -.022, 0), True, .9)
    prism("soot", [(-.1, 1.84), (.1, 1.84), (.095, 1.785), (-.095, 1.785)], -.142, -.1, None, .004)
    eyes(-.142)
    tube("tan", [(0, -.15, 1.8), (.004, -.2, 1.765), (0, -.19, 1.74)], [.02, .017, .006], 5)
    hair("ink", .34, 11, -20, 200, .024)
    M = T(0, .01, 1.905, rx=-.1)
    rings("wine2", [[M @ Vector((r * cos(i * TAU / 14) + dx, r * sin(i * TAU / 14) + dy, z + .025 * sin(i * 1.7) * (r > .2))) for i in range(14)] for z, r, dx, dy in ((-.005, .25, 0, 0), (.012, .255, 0, 0), (.025, .135, 0, 0), (.13, .105, .01, .01), (.24, .07, .04, .03), (.33, .04, .1, .06), (.37, .02, .16, .08))], None, 0, .006)
    band("leather", .137, .14, 1.93, .04, 14, .012)
    for i in range(5):
        tube("glow", [(.17 + .012 * i - .02, .055 + .02 * (i % 2), 2.255), (.18 + .02 * (i - 2), .06, 2.3), (.18 + .012 * (i - 2), .06, 2.34 + .05 * (i % 3))], [.02, .017, .001], 4)


@chest
def witch_charms():
    tube("string", [(-.13, -.12, 1.52), (-.08, -.19, 1.36), (0, -.205, 1.3), (.08, -.19, 1.36), (.13, -.12, 1.52)], .008, 4)
    for i, x in enumerate((-.08, 0, .08)):
        if i == 1:
            skull(T(0, -.215, 1.2), "bone2", .1, True, 1)
        else:
            tube("bone", [(x, -.2, 1.35), (x * 1.1, -.215, 1.24)], [.012, .007], 5)


@head
def rusted():
    """A great helm beaten in on one side, nails through it, red with rust."""
    h = helm("rust", 1.645, .158, 1.99)
    slit(h, .22, 1.835, .026)
    eyes(-.12, 1.825, .052)
    prism("rust", [(-.014, 1.67), (.014, 1.67), (.014, 1.98), (-.014, 1.98)], -.19, -.165, None, .004)
    prism("iron", [(-.12, 1.848), (.12, 1.848), (.12, 1.868), (-.12, 1.868)], -.182, -.1, None, .003)
    for x, z in ((-.09, 1.95), (.1, 1.76), (.06, 1.94), (-.1, 1.73), (.0, 1.99)):
        tube("iron", [(x, -.12, z), (x * 1.7, -.22, z + .03)], [.012, .002], 4)
        ball("iron", .016, T(x * 1.05, -.14, z), 0)
    ball("void", .035, T(.1, -.13, 1.9), 0, (1, .5, 1))
    tube("wine", [(.0, .05, 1.98), (.02, .12, 2.05), (.02, .2, 2.0), (.03, .24, 1.86)], [.012, .03, .024, .002], 5)


@head
def iron_crow():
    """A bucket for a head, two holes and a jagged mouth cut in it, a crow's cage hoop above."""
    o = skin("iron", [(1.66, .12, .125, 0), (1.68, .13, .135, 0), (1.93, .155, .16, 0), (1.95, .16, .165, 0), (1.955, .02, .02, 0)], 12, None, .003)
    cut(o, *[prism("void", [(x * .025, 1.84), (x * .1, 1.875), (x * .09, 1.815)], -.5, -.09, None, 0, keep=False) for x in (-1, 1)],
        prism("void", [(-.09, 1.77), (-.05, 1.745), (-.02, 1.77), (.02, 1.745), (.05, 1.77), (.09, 1.755), (.07, 1.715), (.03, 1.73), (0, 1.705), (-.04, 1.73), (-.08, 1.71)], -.5, -.09, None, 0, keep=False))
    eyes(-.12, 1.84, .066)
    for z in (1.7, 1.915):
        band("rust", .128 + (z - 1.7) * .13, .134 + (z - 1.7) * .13, z, .022, 12, 0)
    for i in range(3):
        a = i * TAU / 6
        tube("rust", [(.15 * cos(a), .15 * sin(a), 1.95), (.13 * cos(a), .13 * sin(a), 2.08), (0, 0, 2.14), (-.13 * cos(a), -.13 * sin(a), 2.08), (-.15 * cos(a), -.15 * sin(a), 1.95)], .008, 4)
    ball("ink", .045, T(0, 0, 2.0), 1, (.8, 1.3, .9))
    tube("bark2", [(0, -.05, 2.02), (0, -.1, 2.01)], [.014, .002], 4)
    for i in range(10):
        a = i * TAU / 10
        tube("thatch", [(.08 * cos(a), .08 * sin(a), 1.67), (.13 * cos(a), .13 * sin(a), 1.61), (.15 * cos(a), .15 * sin(a), 1.57)], [.009, .008, .002], 3)


@head
def rotten_fruit():
    """Windfall: a split, wormy fruit with a mouth in the split, its stalk and last leaves."""
    o = skin("wine", [(1.64, .05, .05, 0), (1.67, .11, .115, 0), (1.76, .165, .17, 0), (1.86, .175, .18, 0), (1.94, .13, .135, 0), (1.955, .06, .06, 0), (1.93, .015, .015, 0)], 14, None, .004, 0, (0, .004, .007, .007, .006))
    cut(o, prism("void", [(-.12, 1.76), (-.04, 1.735), (.05, 1.75), (.13, 1.785), (.06, 1.69), (-.04, 1.675)], -.5, -.1, None, 0, keep=False),
        *[ball("void", .036, T(x * .066, -.165, 1.85), 1, keep=False) for x in (-1, 1)], ball("void", .03, T(.15, -.08, 1.9), 1, keep=False))
    eyes(-.148, 1.85, .066, .024)
    for i in range(9):
        x = -.1 + i * .026
        tube("bone", [(x, -.158 + abs(x) * .3, 1.757 - .012 * (abs(i - 4) < 3)), (x, -.168 + abs(x) * .3, 1.715)], [.011, .002], 4)
        tube("bone2", [(x * .8, -.155 + abs(x) * .3, 1.685), (x * .8, -.168 + abs(x) * .3, 1.72)], [.01, .002], 4)
    tube("bark", [(0, 0, 1.93), (.01, .01, 2.02), (.05, .02, 2.1)], [.02, .016, .022], 5)
    for a in (.4, 2.4, 4.4):
        prism("leaf2", [(0, 0), (.05, .04), (.13, .02), (.06, -.04)], -.004, .004, T(0, 0, 1.97, rz=a, rx=.6), 0, .003)
    tube("page", [(.15, -.1, 1.9), (.19, -.14, 1.92), (.2, -.17, 1.89)], [.013, .013, .008], 5)


@head
def grove():
    """A ram's skull on a post of roots, a beard of leaves, shoots growing out of the horns."""
    skin("bark", [(1.62, .07, .08, .01), (1.72, .1, .11, .015), (1.85, .115, .125, .02), (1.93, .07, .08, .02)], 9, None, .008)
    o = skin("bone", [(1.62, .03, .03, -.2), (1.68, .05, .05, -.17), (1.77, .075, .085, -.11), (1.86, .115, .11, -.05), (1.94, .1, .1, -.02), (1.98, .03, .04, 0)], 10, None, .003)
    cut(o, *[ball("void", .038, T(x * .075, -.12, 1.83), 1, keep=False) for x in (-1, 1)], prism("void", [(-.02, 1.65), (.02, 1.65), (.0, 1.7)], -.5, -.18, None, 0, keep=False))
    eyes(-.11, 1.83, .07)
    for x in (-1, 1):
        tube("bone2", [(x * .08, .0, 1.93), (x * .18, .04, 1.98), (x * .25, .06, 1.88), (x * .23, -.02, 1.77), (x * .16, -.08, 1.77)], [.045, .042, .034, .022, .004], 7, None, .004)
        tube("bark2", [(x * .06, .03, 1.95), (x * .1, .05, 2.12), (x * .2, .06, 2.24)], [.02, .014, .003], 4)
        tube("bark2", [(x * .09, .045, 2.08), (x * .04, .03, 2.22)], [.012, .002], 4)
        for q in range(3):
            prism("verdigris", [(0, 0), (.03, .03), (.08, 0), (.03, -.03)], -.004, .004, T(x * (.1 + .04 * q), .05, 2.1 + .05 * q, rz=q * 2.1, ry=.5), 0)
    for i in range(9):
        a = math.radians(200 + i * 17)
        prism("leaf2" if i % 2 else "weed", [(-.03, 0), (0, .02), (.03, 0), (0, -.13)], -.005, .005, T(.1 * cos(a), .1 * sin(a), 1.68, rz=a + math.pi / 2, rx=-.2), 0)


@head
def bearer():
    """A hired mourner: a high black hat with a crape ribbon, a long grey face."""
    face("pallor", "slate", T(0, -.022, 0), True, 1.0)
    hair("ink", .16, 9, -5, 185, .026)
    for x in (-1, 1):
        tube("ink", [(x * .108, -.03, 1.84), (x * .112, -.06, 1.76), (x * .095, -.1, 1.72)], [.018, .022, .006], 4)
    _hat("ink", "wine2", T(0, .005, 1.875, rx=-.04), .26, .21, .124)
    sheet("ink", [[(-.07, .19, 1.52), (0, .21, 1.5), (.07, .19, 1.53)], [(-.06, .17, 1.72), (0, .185, 1.7), (.06, .17, 1.72)], [(-.03, .135, 1.92), (0, .14, 1.92), (.03, .135, 1.92)]], .012, .03)


@chest
def coffin_strap():
    prism("wood", [(-.09, 1.02), (.09, 1.02), (.14, 1.52), (.09, 1.7), (-.09, 1.7), (-.14, 1.52)], .17, .26, None, .012, .004)
    prism("bark", [(-.065, 1.06), (.065, 1.06), (.11, 1.51), (.07, 1.66), (-.07, 1.66), (-.11, 1.51)], .26, .272, None, .004)
    _cross("rust", T(0, .28, 1.28), .9)
    for x in (-1, 1):
        tube("leather", [(x * .13, .16, 1.24), (x * .19, .02, 1.42), (x * .13, -.14, 1.46), (x * .08, -.1, 1.56), (x * .1, .12, 1.58)], .014, 4)


@head
def throne():
    """The dead king's guard: a tall shut helm crowned with spikes, an old gold rim."""
    h = helm("steel", 1.645, .155, 2.04)
    slit(h, .2, 1.835, .018)
    eyes(-.12, 1.826)
    for i in range(6):
        prism("void", [(-.004, 0), (.004, 0), (.004, .09), (-.004, .09)], -.184, -.16, T(-.05 + i * .02, 0, 1.69), 0)
    prism("gold", [(-.02, 1.66), (.02, 1.66), (.03, 1.85), (0, 2.0), (-.03, 1.85)], -.192, -.165, None, .004)
    coronet("gold", "iron", .152, 1.89, 10, .2, 0, .02, .024)


@head
def whisper():
    """Three stitched, whispering faces in one veil."""
    cowl("shroud", T(0, .012, 1.645), .72, w=.36, peak=.05)
    for x, z, s, rz in ((0, 1.7, .62, 0), (-.105, 1.8, .5, .5), (.105, 1.8, .5, -.5), (0, 1.86, .5, 0)):
        M = T(x, -.05 - (.03 if x == 0 else 0), z - .16 * s, rz=-rz) @ Matrix.Scale(s, 4)
        o = skin("pale", [(0, .05, .05, -.03), (.06, .09, .1, -.02), (.16, .11, .12, 0), (.26, .09, .1, .01), (.3, .03, .04, .01)], 9, M, .003)
        cut(o, ball("void", .035, M @ T(0, -.11, .065), 1, (.8, 1, 1.3), keep=False), *[ball("void", .024, M @ T(q * .045, -.12, .17), 0, (1.2, 1, .7), keep=False) for q in (-1, 1)])
        for q in (-1, 1):
            ball("glow", .016, M @ T(q * .045, -.106, .17), 0)
            tube("ink", [M @ Vector((q * .018, -.13, .1)), M @ Vector((q * .018, -.13, .03))], .006, 3)
    sheet("shroud2", [[(-.15, -.1, 1.5), (-.06, -.17, 1.46), (.05, -.17, 1.5), (.15, -.1, 1.45)], [(-.15, -.1, 1.62), (-.06, -.17, 1.62), (.05, -.17, 1.62), (.15, -.1, 1.62)]], .01, .04)


@head
def herald():
    """An iron mask that shouts, a red hood, a fire kept in a basket on the crown."""
    cowl("wine", T(0, .012, 1.645), .67, w=.35, peak=.03)
    o = skin("rust", [(1.66, .06, .07, -.05), (1.71, .095, .105, -.045), (1.8, .115, .12, -.035), (1.9, .1, .11, -.02), (1.94, .04, .05, 0)], 10, None, .002)
    cut(o, ball("void", .052, T(0, -.15, 1.725), 1, (1, 1, 1.1), keep=False), *[prism("void", [(x * .02, 1.8), (x * .085, 1.83), (x * .075, 1.795)], -.5, -.1, None, 0, keep=False) for x in (-1, 1)])
    eyes(-.13, 1.81, .052)
    ball("glow", .03, T(0, -.1, 1.725), 0)
    for i in range(8):
        a = i * TAU / 8
        tube("iron", [(.03 * cos(a), .03 * sin(a) + .01, 1.99), (.075 * cos(a), .075 * sin(a) + .01, 2.04), (.09 * cos(a), .09 * sin(a) + .01, 2.12)], .008, 4)
    for i in range(6):
        a = i * 1.05
        q = .035 * (i > 0)
        tube("glow", [(q * cos(a), q * sin(a) + .01, 2.02), (q * 1.4 * cos(a), q * 1.4 * sin(a) + .01, 2.1), (q * .8 * cos(a), q * .8 * sin(a) + .01, 2.26 - .05 * (i % 3))], [.022, .026, .001], 4)


@head
def duelist():
    """A wide plumed hat pinned up at one side, long hair, a patch, a waxed moustache."""
    face("tan", "bark2", T(0, -.022, 0), True, .4)
    ball("ink", .034, T(.05, -.135, 1.808), 1, (1.1, .5, 1))
    tube("ink", [(.1, -.1, 1.84), (.02, -.142, 1.86), (-.09, -.11, 1.885)], .007, 4)
    hair("bark2", .3, 10, -10, 190, .034)
    for x in (-1, 1):
        tube("bark2", [(x * .005, -.158, 1.748), (x * .045, -.15, 1.738), (x * .085, -.135, 1.758)], [.012, .011, .002], 4)
    tube("bark2", [(0, -.135, 1.7), (0, -.15, 1.67), (0, -.13, 1.63)], [.02, .018, .002], 4)
    M = T(0, .01, 1.9, ry=-.06, rx=-.05)
    rings("ink", [[M @ Vector((r * cos(i * TAU / 16), r * sin(i * TAU / 16), z + (.13 * max(0, cos(i * TAU / 16)) ** 2 if r > .2 else 0))) for i in range(16)] for z, r in ((-.004, .255), (.012, .26), (.02, .135), (.12, .125), (.14, .06))], None, 0, .003)
    band("gold", .137, .137, 1.918, .03, 14, .012)
    tube("wine", [(.12, .02, 1.96), (.2, .06, 2.1), (.16, .16, 2.16), (.04, .27, 2.08), (-.02, .33, 1.95)], [.012, .035, .045, .036, .003], 5, None, .006)


# ---------------------------------------------------------------- Hell's own, and the elites
@head
def pit_warden():
    """A smith's mask bolted to a horned cap, a curtain of chain below."""
    h = helm("iron", 1.7, .152, 2.0)
    o = prism("rust", [(-.12, 1.93), (.12, 1.93), (.13, 1.8), (.09, 1.69), (-.09, 1.69), (-.13, 1.8)], -.21, -.16, None, .02)
    cut(o, box("void", .17, .2, .03, T(0, -.2, 1.81), 0, keep=False))
    eyes(-.185, 1.825)
    for x in (-1, 1):
        for z in (1.9, 1.74):
            ball("steel", .014, T(x * .09, -.215, z), 0)
        tube("bone2", [(x * .12, .0, 1.93), (x * .24, -.02, 1.96), (x * .3, -.08, 2.08), (x * .27, -.14, 2.18)], [.045, .038, .024, .003], 6, None, .003)
    for i in range(9):
        x = -.1 + i * .025
        _chain([(x, -.175 + .3 * x * x * 6, 1.7 - q * .035) for q in range(4)])


@head
def soul_lantern():
    """No head: a lantern of old glass on the neck, and what is kept in it looking out."""
    band("iron", .1, .1, 1.66, .035, 8, 0)
    skin("rust", [(1.94, .13, .13, 0), (1.96, .14, .14, 0), (2.04, .06, .06, 0), (2.08, .03, .03, 0)], 8, None, 0)
    hoop("rust", .035, .009, -.008, .008, T(0, 0, 2.11), 10)
    for i in range(8):
        a = i * TAU / 8
        tube("iron", [(.1 * cos(a), .1 * sin(a), 1.69), (.135 * cos(a), .135 * sin(a), 1.82), (.125 * cos(a), .125 * sin(a), 1.95)], .01, 4)
    skull(T(0, -.0, 1.68), "pale", .24, True, 1)
    eyes(-.105, 1.815, .042, .02)
    for i in range(7):
        a = i * .9
        tube("glow", [(.07 * cos(a), .04 + .05 * sin(a), 1.7), (.09 * cos(a), .045 + .05 * sin(a), 1.8), (.05 * cos(a), .03 + .04 * sin(a), 1.92)], [.014, .02, .001], 4)


@head
def chanter():
    """A bald, burnt singer with chimneys let into the skull, an iron gorget to hold the jaw wide."""
    o = skin("devil", [(1.63, .06, .07, .01), (1.67, .085, .105, -.03), (1.73, .1, .125, -.025), (1.81, .118, .135, 0), (1.89, .112, .128, .01), (1.95, .07, .08, .02), (1.97, .03, .03, .02)], 10, None, .003)
    cut(o, ball("void", .05, T(0, -.14, 1.72), 1, (1, 1, 1.25), keep=False), *[ball("void", .034, T(x * .05, -.13, 1.825), 1, (1.1, .9, .7), keep=False) for x in (-1, 1)])
    eyes(-.12, 1.825, .05)
    ball("glow", .03, T(0, -.09, 1.715), 0)
    for x in (-1, 1):
        prism("devil", [(x * .01, 1.845), (x * .095, 1.875), (x * .09, 1.9), (x * .012, 1.87)], -.15, -.1, None, .006)
        for i in range(2):
            tube("bone", [(x * (.014 + .02 * i), -.145, 1.775), (x * (.014 + .02 * i), -.15, 1.75)], [.009, .003], 4)
        M = T(x * .07, .03, 1.92, ry=x * .35)
        for z, r in ((0, .032), (.1, .03)):
            skin("iron", [(z, r, r), (z + .1, r * .9, r * .9)], 7, M, 0)
        skin("rust", [(.19, .036, .036), (.215, .036, .036), (.216, .02, .02)], 7, M, 0)
        ball("glow", .02, M @ T(0, 0, .215), 0, (1, 1, .6))
    band("iron", .13, .135, 1.6, .05, 12, 0)
    for i in range(8):
        a = math.radians(200 + i * 20)
        tube("iron", [(.13 * cos(a), .135 * sin(a), 1.65), (.15 * cos(a), .155 * sin(a), 1.7)], [.01, .002], 4)


@head
def bandit():
    """A rat-skin cap with the face still on it, a knotted neckcloth, a broken nose."""
    face("tan", "bark", T(0, -.022, 0), True, .3)
    for i in range(9):
        a = math.radians(215 + i * 14)
        tube("bark2", [(.085 * cos(a), -.03 + .1 * sin(a), 1.735), (.08 * cos(a), -.03 + .11 * sin(a), 1.69)], [.014, .006], 4)
    cap("fur", 1.855, .13, 2.01)
    band("fur2", .137, .15, 1.85, .05, 12, .006, .005)
    ball("fur", .06, T(0, -.13, 1.95), 1, (.9, 1.3, .75), .004)   # the rat's head over the brow
    ball("ratskin", .013, T(0, -.212, 1.945), 0)
    for x in (-1, 1):
        ball("ratskin", .028, T(x * .05, -.09, 1.995), 0, (1, .4, 1))
        ball("void", .009, T(x * .032, -.175, 1.965), 0)
        tube("bone", [(x * .008, -.2, 1.93), (x * .008, -.205, 1.905)], [.006, .003], 3)
    tube("ratskin", [(0, .13, 1.93), (.03, .2, 1.85), (.0, .22, 1.72), (.05, .24, 1.6)], [.018, .014, .01, .002], 5)
    skin("wine", [(1.58, .14, .14, 0), (1.63, .125, .13, -.005), (1.67, .1, .11, -.005)], 11, None, .005, .03, (.01, .006))
    ball("wine", .03, T(.07, -.12, 1.62), 0)


@head
def legionnaire():
    """A legion's skull in its helm: cheek plates, a brow ridge, a brush worn crossways."""
    skull(T(0, -.005, 1.655), "bone", .29, True, 2)
    eyes(-.115, 1.818, .048, .022)
    cap("rust", 1.875, .142, 2.03)
    prism("steel", [(-.14, 1.875), (.14, 1.875), (.12, 1.91), (-.12, 1.91)], -.185, -.1, None, .006)
    for x in (-1, 1):
        prism("rust", [(x * .085, 1.88), (x * .14, 1.88), (x * .135, 1.72), (x * .08, 1.67), (x * .07, 1.76)], -.12, -.02, None, .008)
    skin("rust", [(1.72, .17, .19, .06), (1.76, .15, .17, .04), (1.86, .143, .155, .012)], 11, None, .002)
    for i in range(11):
        a = math.radians(8 + i * 16.4)
        tube("wine", [(.12 * cos(a), .01, 1.93 + .09 * sin(a)), (.21 * cos(a), .012, 1.94 + .2 * sin(a))], [.016, .024 * (.7 if i in (3, 7) else 1)], 4, None, .004)


@head
def marshal():
    """A green-gone barbute, antlers and thorn through it, leaves where a plume would be."""
    h = helm("verdigris", 1.645, .153, 2.0)
    cut(h, prism("void", [(-.012, 1.64), (.012, 1.64), (.02, 1.79), (.095, 1.8), (.09, 1.85), (.02, 1.84), (0, 1.87), (-.02, 1.84), (-.09, 1.85), (-.095, 1.8), (-.02, 1.79)], -.5, -.1, None, 0, keep=False))
    eyes(-.125, 1.822, .056)
    for x in (-1, 1):
        P = [(x * .09, .03, 1.94), (x * .17, .05, 2.08), (x * .26, .03, 2.17), (x * .29, -.02, 2.32)]
        tube("bone2", P, [.026, .022, .017, .002], 5, None, .003)
        for q, e in ((1, (.1, -.02, 2.22)), (2, (.35, .06, 2.24)), (2, (.2, -.03, 2.31))):
            tube("bone2", [P[q], (x * e[0], e[1], e[2])], [.015, .002], 4)
    for i in range(10):
        a = i * TAU / 10
        prism("leaf" if i % 2 else "weed", [(-.03, 0), (0, .09), (.03, 0), (0, -.03)], -.004, .004, T(.145 * cos(a), .155 * sin(a), 1.9, rz=a + math.pi / 2, rx=-.35), 0)
    tube("bark2", [(.16 * cos(i * .7), .17 * sin(i * .7), 1.895 + .012 * (i % 2)) for i in range(10)], .012, 4)


@head
def praetorian():
    """A calm man's face in ashen steel under a tall grey horsehair crest."""
    h = helm("slate", 1.655, .15, 2.0)
    o = skin("pale", [(1.655, .05, .06, -.09), (1.7, .085, .085, -.09), (1.79, .105, .09, -.09), (1.87, .1, .09, -.085)], 10, None, .001)
    cut(o, *[box("void", .05, .12, .014, T(x * .046, -.19, 1.8, ry=x * -.1), 0, keep=False) for x in (-1, 1)], box("void", .05, .1, .01, T(0, -.18, 1.71), 0, keep=False))
    prism("pale", [(-.012, 1.82), (.012, 1.82), (.02, 1.75), (-.02, 1.75)], -.2, -.16, None, .006)
    eyes(-.165, 1.806, .046, .016)
    band("gold", .152, .168, 1.87, .03, 14, -.002)
    prism("iron", [(-.012, 1.96), (.012, 1.96), (.012, 2.06), (-.012, 2.06)], -.13, .16, None, .003)
    for i in range(10):
        t = i / 9
        a = math.radians(205 - t * 235)
        tube("inset", [(0, .01 - .15 * cos(a) * -1, 1.9 + .13 * max(0, sin(a))), (0, .02 + .25 * cos(a), 1.93 + .27 * max(-.25, sin(a)))], [.02, .03], 4, None, .004)


@head
def hell_legion():
    """A snouted bascinet with a fanged visor, bull's horns, coals behind the holes."""
    h = helm("black", 1.645, .155, 2.03)
    o = skin("iron", [(1.68, .06, .1, -.11), (1.75, .095, .16, -.1), (1.82, .11, .15, -.07), (1.88, .1, .12, -.05)], 10, None, .002)
    cut(o, *[prism("void", [(x * .015, 1.835), (x * .1, 1.87), (x * .095, 1.835)], -.5, -.1, None, 0, keep=False) for x in (-1, 1)])
    eyes(-.17, 1.848, .054, .022)
    for i in range(6):
        x = -.06 + i * .024
        tube("bone", [(x, -.235 + abs(x) * .7, 1.735), (x, -.25 + abs(x) * .7, 1.69)], [.012, .002], 4)
        ball("glow", .008, T(x, -.262 + abs(x) * 1.0, 1.77), 0)
    for x in (-1, 1):
        tube("bone2", [(x * .12, .02, 1.94), (x * .24, .02, 1.97), (x * .33, -.03, 2.06), (x * .33, -.09, 2.19)], [.046, .04, .028, .003], 6, None, .003)
        tube("iron", [(x * .155, .02, 1.945), (x * .19, .02, 1.955)], .05, 6)
    prism("wine", [(-.01, 2.0), (.01, 2.0), (.01, 2.08), (-.01, 2.08)], -.1, .14, None, 0)


# ---------------------------------------------------------------- the gates' own dead and living
@head
def sodden_mitre():
    """A drowned priest: his mitre rotted and hung with weed, a wet cloth bound over the eyes."""
    face("pallor", "slate2", T(0, -.022, 0), False, .5)
    prism("shroud", [(-.115, 1.845), (.115, 1.845), (.11, 1.775), (-.11, 1.775)], -.158, -.08, None, .01)
    eyes(-.158, 1.808, .048, .014)
    for s, y in ((1, -.05), (-1, .06)):
        prism("shroud2", [(-.13, 1.88), (.13, 1.88), (.15, 2.03), (.02, 2.24), (-.09, 2.12), (-.15, 2.03)] if s > 0 else [(-.13, 1.88), (.13, 1.88), (.15, 2.03), (0, 2.26), (-.15, 2.03)], y - .06 * (s > 0) - .02, y + .02, None, .008, .004)
    band("gold", .138, .15, 1.87, .035, 14, .006)
    prism("rust", [(-.014, 1.9), (.014, 1.9), (.014, 2.12), (-.014, 2.12)], -.14, -.11, None, 0)
    prism("rust", [(-.06, 2.02), (.06, 2.02), (.06, 2.045), (-.06, 2.045)], -.14, -.11, None, 0)
    weed("weed", 12, 1.91, .34, .14, -20, 200, .02)
    weed("weed", 3, 2.1, .2, .1, 230, 300, .013)
    beard("shroud2", .13)


@head
def tanner():
    """A tanner's hide mask, sewn on and strapped, one eye glassed over."""
    o = skin("leather", [(1.6, .11, .11, 0), (1.66, .115, .125, -.015), (1.74, .135, .155, -.015), (1.85, .138, .15, 0), (1.94, .1, .11, .01), (1.985, .03, .04, .01)], 11, None, .006)
    cut(o, *[ball("void", .038, T(x * .055, -.155, 1.82), 1, keep=False) for x in (-1, 1)], prism("void", [(-.07, 1.735), (.07, 1.75), (.06, 1.7), (-.06, 1.695)], -.5, -.12, None, 0, keep=False))
    eyes(-.135, 1.82, .055, .023)
    hoop("iron", .042, .01, -.172, -.14, T(.055, 0, 1.82), 10)
    for i in range(6):
        tube("string", [(-.06 + i * .024, -.168 + .02 * abs(i - 2.5) / 2.5, 1.765), (-.056 + i * .024, -.168 + .02 * abs(i - 2.5) / 2.5, 1.685)], .007, 4)
        tube("string", [(-.022, -.12 + i * .045, 1.96 - .006 * (i - 2) ** 2), (.03, -.12 + i * .045, 1.955 - .006 * (i - 2) ** 2)], .007, 4)
    for z, r in ((1.885, .137), (1.69, .124)):
        band("bark2", r, r * 1.12, z, .026, 12, -.005)
    box("steel", .04, .016, .04, T(-.06, -.155, 1.88), .005)
    hoop("iron", .026, .006, -.2, -.188, T(0, 0, 1.755), 9)


@head
def drowned_helm():
    """A kettle hat rusted green over a barred face, the sea still growing on it."""
    skin("slate", [(1.65, .09, .1, 0), (1.72, .12, .135, -.01), (1.84, .13, .145, 0), (1.93, .1, .11, 0)], 11, None, .003)
    prism("void", [(-.1, 1.86), (.1, 1.86), (.09, 1.7), (-.09, 1.7)], -.156, -.13, None, 0)
    eyes(-.158, 1.808, .046, .02)
    for i in range(6):
        x = -.09 + i * .036
        tube("rust", [(x, -.158, 1.88), (x, -.178, 1.79), (x, -.15, 1.68)], .009, 4)
    rings("verdigris", [[Vector((r * cos(i * TAU / 14), r * 1.03 * sin(i * TAU / 14), z)) for i in range(14)] for z, r in ((1.845, .25), (1.86, .252), (1.905, .145), (1.98, .115), (2.03, .05), (2.04, .01))], None, 0, .003)
    weed("weed", 14, 1.86, .3, .235, 0, 338, .016)
    barnacles(12, .19, 1.89, 1.93, 180, 360)


@head
def thrall():
    """Buried with a lord and kept on: an iron band nailed round the brow, a collar, lank hair."""
    face("flesh", "bone2", T(0, -.022, 0), True, 1.0)
    hair("bark2", .36, 12, -25, 205, .018, 1.94)
    band("rust", .128, .142, 1.865, .04, 12, .004)
    for a in (200, 235, 270, 305, 340):
        a = math.radians(a)
        ball("iron", .016, T(.13 * cos(a), .004 + .146 * sin(a), 1.885), 0)
    band("iron", .115, .125, 1.6, .05, 12, 0)
    _chain([(-.1, -.09, 1.6), (-.115, -.14, 1.56), (-.12, -.17, 1.51), (-.12, -.185, 1.46), (-.12, -.19, 1.41)])
    prism("void", [(-.05, 1.72), (.05, 1.715), (.04, 1.675), (-.04, 1.68)], -.142, -.1, None, 0)


@head
def cinder_face():
    """A head burnt to coal, still hot in the cracks, two horns broken short."""
    o = skin("soot", [(1.63, .06, .07, .0), (1.68, .09, .115, -.04), (1.74, .1, .135, -.035), (1.82, .12, .14, -.005), (1.9, .112, .13, .01), (1.96, .07, .08, .015), (1.98, .02, .03, .015)], 9, None, .009)
    cut(o, *[prism("void", [(x * .018, 1.8), (x * .09, 1.84), (x * .08, 1.795), (x * .045, 1.785)], -.5, -.12, None, 0, keep=False) for x in (-1, 1)], prism("void", [(-.075, 1.74), (.075, 1.74), (.05, 1.68), (0, 1.67), (-.05, 1.68)], -.5, -.11, None, 0, keep=False))
    eyes(-.13, 1.81, .055, .022)
    for i in range(6):
        x = -.055 + i * .022
        tube("bone2", [(x, -.15, 1.745), (x, -.155, 1.715)], [.01, .002], 4)
        tube("bone2", [(x * .9, -.142, 1.675), (x * .9, -.152, 1.705)], [.01, .002], 4)
    for P in ([(-.04, -.142, 1.87), (-.01, -.13, 1.92), (.03, -.09, 1.95), (.02, -.03, 1.985)], [(.1, -.09, 1.86), (.115, -.03, 1.83), (.11, .0, 1.78)], [(-.11, -.06, 1.8), (-.115, -.04, 1.74), (-.09, -.05, 1.69)], [(.01, -.128, 1.925), (-.05, -.08, 1.94)]):
        tube("glow", P, [.004] + [.008] * (len(P) - 2) + [.002], 4)
    for x, l in ((-1, .1), (1, .17)):
        tube("black", [(x * .08, -.02, 1.93), (x * .13, -.01, 1.93 + l * .6), (x * .15, -.03, 1.93 + l)], [.036, .028, .012 if x < 0 else .003], 6, None, .005)


@head
def old_mask():
    """A champion from under the hill: a masked helm with a gilt moustache, a boar along the ridge."""
    h = helm("rust", 1.655, .153, 2.0)
    o = skin("steel", [(1.66, .06, .07, -.085), (1.71, .095, .09, -.085), (1.8, .108, .095, -.085), (1.87, .1, .09, -.08)], 10, None, .001)
    cut(o, *[ball("void", .032, T(x * .048, -.18, 1.812), 1, (1.2, 1, .75), keep=False) for x in (-1, 1)])
    eyes(-.16, 1.812, .048, .019)
    for x in (-1, 1):
        tube("gold", [(x * .008, -.19, 1.85), (x * .06, -.19, 1.862), (x * .115, -.14, 1.845)], [.013, .012, .004], 5)
        tube("gold", [(x * .006, -.196, 1.745), (x * .05, -.185, 1.73), (x * .09, -.155, 1.745)], [.015, .013, .003], 5)
        prism("rust", [(x * .1, 1.84), (x * .15, 1.84), (x * .14, 1.68), (x * .09, 1.65)], -.11, .0, None, .008)
    prism("gold", [(-.012, 1.855), (.012, 1.855), (.022, 1.765), (-.022, 1.765)], -.21, -.165, None, .005)
    tube("gold", [(0, -.2, 1.87), (0, -.17, 1.95), (0, -.09, 2.03), (0, .03, 2.055), (0, .13, 2.0), (0, .17, 1.9)], [.012, .022, .03, .034, .026, .01], 6)
    ball("gold", .028, T(0, -.15, 1.99), 0, (.8, 1.4, .9))
    for x in (-1, 1):
        tube("bone", [(x * .014, -.18, 1.985), (x * .02, -.195, 2.01)], [.006, .001], 3)


@head
def wrapped():
    """Bound in altar cloth but for the mouth; iron driven in round the crown."""
    o = skin("shroud", [(1.62, .07, .08, .01), (1.68, .1, .12, -.03), (1.74, .108, .138, -.025), (1.82, .125, .145, 0), (1.9, .118, .132, .01), (1.96, .07, .08, .015), (1.98, .02, .02, .015)], 11, None, .004)
    cut(o, prism("void", [(-.085, 1.755), (0, 1.775), (.085, 1.755), (.06, 1.68), (0, 1.66), (-.06, 1.68)], -.5, -.09, None, 0, keep=False))
    for z, r, t in ((1.79, .128, .2), (1.84, .132, -.16), (1.89, .124, .12), (1.93, .1, -.2)):
        rings("pale", [[Vector((r * cos(i * TAU / 12), r * 1.15 * sin(i * TAU / 12), z + dz + t * r * cos(i * TAU / 12))) for i in range(12)] for dz in (0, .032)])
    for x in (-1, 1):
        ball("glow", .015, T(x * .05, -.158, 1.825), 0)
        for i in range(4):
            tube("bone", [(x * (.01 + i * .02), -.14 + i * .006, 1.77 - i * .004), (x * (.01 + i * .02), -.158 + i * .006, 1.725)], [.01, .002], 4)
            tube("bone", [(x * (.012 + i * .015), -.13 + i * .006, 1.67 + i * .003), (x * (.012 + i * .015), -.15 + i * .006, 1.71)], [.009, .002], 4)
    nails("iron", 9, .1, 1.94, .11, .7)
    sheet("shroud", [[(.05, .16, 1.42), (.1, .15, 1.44), (.14, .13, 1.4)], [(.05, .15, 1.65), (.09, .14, 1.65), (.12, .12, 1.65)], [(.04, .13, 1.85), (.08, .12, 1.85), (.1, .1, 1.85)]], .01, .05)


@head
def porcelain():
    """A choirboy's painted mask, mouth open on the note, black run from the eyes, a white ruff."""
    cowl("shroud2", T(0, .02, 1.645), .66, w=.36, peak=.04)
    o = skin("page", [(1.67, .045, .05, -.07), (1.71, .085, .09, -.06), (1.79, .11, .115, -.045), (1.88, .105, .105, -.035), (1.93, .05, .06, -.02)], 12, None, .001)
    cut(o, ball("void", .036, T(0, -.155, 1.725), 1, (.8, 1, 1.35), keep=False), *[ball("void", .027, T(x * .045, -.155, 1.82), 1, (1.2, 1, .8), keep=False) for x in (-1, 1)])
    eyes(-.128, 1.82, .045, .018)
    for x in (-1, 1):
        tube("ink", [(x * .046, -.158, 1.795), (x * .05, -.157, 1.74), (x * .046, -.137, 1.69)], [.009, .007, .003], 4)
    for k in range(2):
        rings("page", [[Vector(((r + (.012 if i % 2 else -.012)) * cos(i * TAU / 26), (r + (.012 if i % 2 else -.012)) * sin(i * TAU / 26), z + (.02 if i % 2 else -.012))) for i in range(26)] for r, z in ((.09, 1.63 - k * .035), (.215 + k * .02, 1.62 - k * .035), (.21 + k * .02, 1.605 - k * .035), (.09, 1.615 - k * .035))], None, 0, 0)


@head
def teeth_man():
    """A tooth-puller: brass lenses, a leather skullcap set with molars, his own jaw wired on."""
    face("pallor", "bark2", T(0, -.022, 0), False, .8)
    cap("leather", 1.87, .128, 1.995)
    for i in range(11):
        a = math.radians(188 + i * 16.4)
        tube("bone", [(.128 * cos(a), .008 + .142 * sin(a), 1.89), (.138 * cos(a), .008 + .154 * sin(a), 1.855)], [.013, .008], 4)
    for x in (-1, 1):
        tube("gold", [(x * .05, -.13, 1.81), (x * .05, -.185, 1.81)], [.042, .036 if x > 0 else .044], 9)
        ball("glow", .026, T(x * .05, -.182, 1.81), 1, (1, .35, 1))
        tube("steel", [(x * .1, -.09, 1.81), (x * .13, .0, 1.8), (x * .125, .08, 1.8)], .008, 4)
        for i in range(3):
            tube("steel", [(x * (.03 + i * .022), -.148 + i * .012, 1.745), (x * (.03 + i * .022), -.145 + i * .012, 1.69)], .005, 3)
    prism("bone", [(-.075, 1.715), (.075, 1.715), (.05, 1.66), (-.05, 1.66)], -.155, -.09, None, .01)
    for i in range(6):
        tube("bone", [(-.05 + i * .02, -.158, 1.71), (-.05 + i * .02, -.162, 1.738)], [.01, .006], 4)


@chest
def teeth_string():
    for k, (r, z) in enumerate(((.16, 1.36), (.2, 1.24))):
        P = [(r * sin(a) * .95, -.13 - .07 * cos(a), z + .24 * (1 - cos(a))) for a in [math.radians(-75 + i * 15) for i in range(11)]]
        tube("string", P, .007, 3)
        for p in P[1:-1]:
            tube("bone", [p, (p[0], p[1] - .012, p[2] - .035)], [.013, .008], 4)


@head
def empty_vestment():
    """A bishop's vestment walking with no one in it: a high stiff collar, a cope hood, two lights."""
    cowl("wine", T(0, .012, 1.645), .72, w=.35, peak=.1)
    ball("void", .13, T(0, -.02, 1.8), 1, (1, .9, 1.2))
    eyes(-.155, 1.82, .05, .023)
    a = arch(.265, 1.79, .9, 5, 1.6)
    tube("gold", [(x, -.186 + .3 * max(0, z - 1.8), z) for x, z in a[1:] + a[:1]], .014, 5)
    _collar("gold", .2, .24)
    for i in range(3):
        _cross("gold", T((i - 1) * .07, -.02 - .0 * i, 2.02 - .02 * abs(i - 1)), .22)


@head
def plague():
    """The plague year's doctor: a stitched beak, round panes, a flat black hat."""
    cowl("ink", T(0, .014, 1.64), .63, w=.36, peak=.0)
    skin("leather", [(1.68, .075, .09, -.04), (1.75, .1, .115, -.04), (1.84, .11, .115, -.03), (1.9, .09, .1, -.02)], 10, None, .002)
    tube("leather", [(0, -.1, 1.79), (0, -.2, 1.775), (0, -.31, 1.725), (0, -.39, 1.65)], [.07, .056, .034, .004], 7, None, .002)
    for i in range(6):
        tube("string", [(-.012, -.16 - i * .034, 1.842 - i * .016 - i * i * .0022), (.012, -.175 - i * .034, 1.836 - i * .016 - i * i * .0022)], .006, 3)
    for x in (-1, 1):
        hoop("gold", .032, .009, -.166, -.13, T(x * .055, 0, 1.835), 10)
        ball("glow", .026, T(x * .055, -.146, 1.835), 1, (1, .5, 1))
        ball("void", .008, T(x * .034, -.26, 1.76), 0)
    M = T(0, .01, 1.93, rx=-.04)
    rings("ink", [[M @ Vector((r * cos(i * TAU / 14), r * sin(i * TAU / 14), z)) for i in range(14)] for z, r in ((0, .235), (.014, .238), (.022, .125), (.09, .115), (.1, .02))], None, 0, .002)
    band("bark2", .127, .127, 1.95, .03, 14, .01)


@head
def novice():
    """A boy monk three days in the water: the tonsure plastered flat, mouth full of dark."""
    face("pallor", "slate", T(0, -.022, 0), True, .2)
    ball("void", .03, T(0, -.142, 1.705), 1, (1.2, .5, 1))
    for i in range(15):
        a = math.radians(-35 + i * 250 / 14)
        c, s = cos(a), sin(a)
        tube("bark2", [(.095 * c, .015 + .105 * s, 1.93), (.124 * c, .01 + .138 * s, 1.88), (.127 * c, .01 + .142 * s, 1.8 - .02 * (i % 3))], [.02, .024, .003], 4)
    for i in range(5):
        x = -.07 + i * .035
        tube("bark2", [(x, -.1, 1.93), (x * 1.05, -.14, 1.9), (x, -.15, 1.86 - .012 * (i % 2))], [.018, .016, .002], 4)
    weed("weed", 3, 1.93, .3, .13, 150, 240, .016)
    skin("shroud", [(1.57, .19, .18, .01), (1.62, .16, .16, .01), (1.67, .115, .13, .015)], 12, None, .005, .02, (.01, .007))


@head
def bound_book():
    """A brother with a page for a face, strapped shut like the book it came from."""
    cowl("leaf2", T(0, .012, 1.645), .67, w=.35, peak=.06)
    prism("page", [(-.11, 1.93), (.1, 1.94), (.115, 1.68), (-.095, 1.665)], -.145, -.125, None, 0, .003)
    for i in range(8):
        z = 1.915 - i * .028
        if abs(z - 1.81) > .02:
            box("ink", .15 - .03 * (i % 3), .008, .007, T(-.01 * (i % 2), -.148, z), 0)
    eyes(-.147, 1.812, .046, .017)
    for s in (-1, 1):
        prism("leather", [(-.018, -.17), (.018, -.17), (.018, .17), (-.018, .17)], -.163, -.15, T(0, 0, 1.8, ry=s * .72), .003)
    hoop("iron", .032, .009, -.176, -.158, T(0, 0, 1.8), 8)
    box("iron", .045, .022, .055, T(0, -.168, 1.7), .006)
    ball("void", .009, T(0, -.182, 1.73), 0)


@head
def ink_quills():
    """Spilt ink standing up: a dripping hood of it, quills stuck in like a crown."""
    cowl("ink", T(0, .012, 1.645), .7, w=.32, peak=.14)
    eyes(-.12, 1.82, .055, .023)
    for i in range(10):
        a = math.radians(185 + i * 19)
        l = .1 + .11 * ((i * 7) % 5) / 5
        tube("ink", [(.17 * cos(a), .012 + .18 * sin(a), 1.63), (.172 * cos(a), .012 + .182 * sin(a), 1.63 - l * .6), (.172 * cos(a), .012 + .182 * sin(a), 1.63 - l)], [.018, .01, .016], 5)
    for i in range(7):
        a = math.radians(170 + i * 33)
        M = T(.13 * cos(a), .02 + .14 * sin(a), 1.92, rz=a - math.pi / 2, rx=-.5)
        prism("page", [(-.006, 0), (.006, 0), (.03, .1), (.026, .22), (0, .3), (-.018, .2), (-.016, .1)], -.004, .004, M, 0)
        tube("bone2", [M @ Vector((0, -.006, 0)), M @ Vector((0, -.006, .27))], [.006, .002], 3)


@head
def gagged():
    """A lector who read too much aloud: an iron bridle through the mouth, chained at the neck."""
    face("pallor", "bark2", T(0, -.022, 0), True, .6)
    for i in range(13):
        a = math.radians(-20 + i * 220 / 12)
        tube("bark", [(.1 * cos(a), .015 + .11 * sin(a), 1.92), (.125 * cos(a), .012 + .138 * sin(a), 1.87), (.125 * cos(a), .012 + .14 * sin(a), 1.79)], [.018, .024, .004], 4)
    for z in (1.71, 1.875):
        band("iron", .123, .142, z, .026, 12, -.008)
    prism("iron", [(-.014, 1.71), (.014, 1.71), (.014, 1.98), (-.014, 1.98)], -.185, -.15, None, .003)
    tube("iron", [(0, -.15, 1.98), (0, -.05, 2.0), (0, .08, 1.97), (0, .14, 1.88)], .012, 4)
    box("rust", .08, .04, .05, T(0, -.165, 1.7), .008)
    for x in (-1, 1):
        _chain([(x * .12, -.05, 1.71), (x * .15, -.08, 1.66), (x * .16, -.11, 1.6), (x * .15, -.14, 1.55), (x * .12, -.165, 1.5)])
        ball("iron", .02, T(x * .125, -.02, 1.725), 0)


@head
def censer():
    """He carries it on his head: a pierced censer clamped to the skull, smouldering, chains for hair."""
    skin("canvas", [(1.6, .13, .13, 0), (1.66, .115, .13, -.015), (1.75, .125, .145, -.015), (1.85, .127, .14, 0), (1.9, .1, .11, .005)], 11, None, .005, .03, (.006, .004, .003))
    for x in (-1, 1):
        ball("void", .024, T(x * .05, -.15, 1.8), 0, (1.3, .5, .9))
    eyes(-.158, 1.8, .05, .015)
    o = skin("gold", [(1.88, .12, .12, 0), (1.93, .155, .155, 0), (1.99, .165, .165, 0), (2.03, .145, .145, 0), (2.11, .09, .09, 0), (2.16, .04, .04, 0), (2.18, .045, .045, 0), (2.22, .01, .01, 0)], 12, None, .001)
    for i in range(12):
        a = i * TAU / 12
        ball("glow", .017, T(.158 * cos(a), .158 * sin(a), 1.965 + .02 * (i % 2)), 0, (1, 1, 1.4))
        if i % 2:
            ball("glow", .013, T(.118 * cos(a), .118 * sin(a), 2.075), 0)
    for i in range(6):
        a = math.radians(-10 + i * 40)
        _chain([((.16 + .01 * q) * cos(a), (.16 + .01 * q) * sin(a), 1.94 - q * .06) for q in range(6)], "gold")


@head
def weeping():
    """A veil pulled down over whatever is under it, two dark stains where it cries."""
    skin("pale", [(1.5, .2, .19, .01), (1.6, .16, .165, .005), (1.72, .14, .155, -.005), (1.85, .14, .152, 0), (1.94, .11, .12, .005), (1.99, .04, .05, .01)], 14, None, .004, .08, (.022, .016, .008, .004, .002))
    for x in (-1, 1):
        ball("void", .034, T(x * .05, -.142, 1.81), 1, (1.1, .5, .9))
        ball("glow", .014, T(x * .05, -.162, 1.812), 0)
        tube("soot", [(x * .052, -.158, 1.79), (x * .056, -.168, 1.71), (x * .062, -.172, 1.62), (x * .06, -.176, 1.55)], [.016, .012, .012, .003], 4)
    ball("void", .024, T(0, -.158, 1.72), 0, (1.3, .5, 1.2))
    tube("bark2", [(.142 * cos(i * .7), .004 + .156 * sin(i * .7), 1.895 + .012 * (i % 2)) for i in range(10)], .012, 4)
    nails("bark2", 11, .14, 1.9, .06, .6, .2)


@head
def bog_hat():
    """A bog witch: toadstools along a rotten brim, moss for hair, a nose to dig with."""
    face("verdigris", "weed", T(0, -.022, 0), True, .8)
    tube("verdigris", [(0, -.145, 1.81), (.006, -.22, 1.78), (.002, -.25, 1.73), (0, -.235, 1.705)], [.022, .021, .016, .004], 6)
    tube("verdigris", [(0, -.12, 1.68), (0, -.17, 1.655), (0, -.175, 1.64)], [.03, .02, .006], 5)
    weed("weed", 14, 1.92, .42, .125, -25, 205, .024)
    M = T(0, .01, 1.9, rx=-.06, ry=.05)
    rings("bark", [[M @ Vector((r * (1 + .06 * sin(i * 2.3)) * cos(i * TAU / 14) + dx, r * sin(i * TAU / 14), z + .03 * sin(i * 1.9) * (r > .2) - (.05 if r > .2 else 0) * abs(cos(i * TAU / 14)))) for i in range(14)] for z, r, dx in ((-.005, .27, 0), (.012, .272, 0), (.03, .135, 0), (.12, .11, -.01), (.2, .07, -.05), (.22, .03, -.12))], None, 0, .008)
    for a, q, s in ((-1.9, .2, 1.2), (-1.4, .21, .8), (-.6, .2, 1), (-2.6, .2, .9), (.4, .19, 1.1), (3.4, .2, .7)):
        P = M @ Vector((q * cos(a), q * sin(a), .0))
        tube("page", [P, P + Vector((0, 0, .06 * s))], .012 * s, 5)
        rings("wine", [[P + Vector((r * s * cos(i * TAU / 8), r * s * sin(i * TAU / 8), z * s)) for i in range(8)] for z, r in ((.05, .04), (.058, .042), (.085, .025), (.093, .006))])
    band("verdigris", .14, .14, 1.925, .035, 12, .01, .004)


@head
def raven():
    """An augur behind a raven's skull, black feathers standing round the hood."""
    cowl("slate2", T(0, .014, 1.645), .66, w=.34, peak=.0)
    o = skin("bone", [(1.72, .06, .07, -.06), (1.78, .095, .11, -.05), (1.86, .105, .11, -.03), (1.93, .06, .07, -.01)], 10, None, .002)
    cut(o, *[ball("void", .036, T(x * .066, -.13, 1.835), 1, keep=False) for x in (-1, 1)])
    eyes(-.115, 1.835, .066, .022)
    tube("bone", [(0, -.12, 1.8), (0, -.22, 1.79), (0, -.33, 1.745), (0, -.38, 1.69)], [.052, .04, .024, .002], 6)
    tube("bone2", [(0, -.11, 1.745), (0, -.21, 1.735), (0, -.32, 1.7)], [.034, .026, .003], 5)
    for i in range(13):
        a = math.radians(-35 + i * 250 / 12)
        M = T(.16 * cos(a), .02 + .17 * sin(a), 1.84 + .06 * sin(i * 1.3), rz=a - math.pi / 2, rx=-.75)
        prism("ink", [(-.018, 0), (.018, 0), (.034, .1), (.02, .2), (0, .25), (-.02, .19), (-.034, .1)], -.005, .005, M, 0, .003)
    for x in (-1, 0, 1):
        prism("ink", [(-.018, 0), (.018, 0), (.03, .12), (0, .26), (-.03, .12)], -.005, .005, T(x * .06, .0, 1.97, ry=x * .35, rx=.1), 0, .003)


@head
def ash_eye():
    """A seer with ash rubbed in: blindfolded, one eye drawn on the cloth, bones in white hair."""
    face("inset", "soot", T(0, -.022, 0), False, .7)
    band("wine", .126, .146, 1.775, .075, 12, -.004)
    prism("page", [(-.07, 1.812), (0, 1.848), (.07, 1.812), (0, 1.778)], -.166, -.15, None, 0)
    ball("glow", .024, T(0, -.162, 1.813), 1, (1, .5, 1))
    for i in range(5):
        a = math.radians(30 + i * 30)
        tube("page", [(.05 * cos(a) * 1.3, -.158, 1.813 + .045 * sin(a)), (.075 * cos(a) * 1.3, -.156, 1.813 + .07 * sin(a))], .005, 3)
    hair("pale", .42, 13, -28, 208, .026)
    for x in (-1, 1):
        tube("bone", [(x * .05, .03, 1.95), (x * .16, .06, 2.09)], [.014, .01], 5)
        ball("bone", .02, T(x * .165, .062, 2.1), 0)
        tube("wine", [(x * .04, -.142, 1.76), (x * .045, -.146, 1.7)], [.01, .003], 4)
    ball("pale", .06, T(0, .06, 1.98), 1, (1.1, 1, .9), .005)


@head
def cornette():
    """A cantor under great starched wings of linen, a face as white between them."""
    face("page", "pale", T(0, -.022, 0), True, .6)
    skin("page", [(1.56, .19, .18, .01), (1.63, .14, .145, .005), (1.7, .125, .13, .02), (1.82, .13, .135, .03), (1.93, .125, .13, .03), (1.98, .05, .06, .03)], 12, None, .002, .02, (.008, .004))
    face("pallor", "bone2", T(0, -.034, 0), True, .7)
    for x in (-1, 1):
        rows = []
        for k in range(6):
            t = k / 5
            rows.append([(x * (.02 + .32 * t), -.1 - .02 * sin(t * 3), 1.95 + .22 * t ** 1.4), (x * (.02 + .34 * t), .03, 1.985 + .13 * t ** 1.4), (x * (.02 + .3 * t), .15, 1.93 + .2 * t ** 1.4)])
        sheet("page", rows if x > 0 else [r[::-1] for r in rows], .012)
    ball("void", .024, T(0, -.158, 1.708), 1, (1, .5, 1.3))
    tube("wine", [(-.06, -.142, 1.6), (0, -.165, 1.58), (.06, -.142, 1.6)], .012, 4)


@head
def oracle():
    """A sealed iron face: no slit, no mouth, only a third eye in the brow, and spikes let in all round."""
    h = helm("iron", 1.645, .152, 2.03)
    o = skin("slate", [(1.66, .055, .06, -.09), (1.71, .088, .085, -.09), (1.8, .106, .092, -.088), (1.9, .1, .09, -.08), (1.95, .05, .06, -.05)], 10, None, .001)
    for x in (-1, 1):
        prism("iron", [(x * .02, 1.815), (x * .08, 1.823), (x * .075, 1.8), (x * .03, 1.798)], -.19, -.16, None, .003)
        tube("rust", [(x * .05, -.182, 1.79), (x * .052, -.18, 1.73)], [.007, .002], 3)
    prism("iron", [(-.012, 1.82), (.012, 1.82), (.02, 1.755), (-.02, 1.755)], -.205, -.16, None, .005)
    prism("void", [(-.045, 1.895), (0, 1.925), (.045, 1.895), (0, 1.868)], -.185, -.14, None, 0)
    ball("glow", .023, T(0, -.182, 1.896), 1, (1, .5, 1))
    prism("rust", [(-.05, 1.713), (.05, 1.713), (.05, 1.703), (-.05, 1.703)], -.182, -.15, None, 0)
    nails("steel", 12, .14, 1.96, .13, .55, .26)
    nails("steel", 10, .15, 1.76, .06, .0, .9)


@head
def astrologer():
    """A tall dark cone sewn with stars, a brass ring of planets round it, a beard to the belt."""
    face("tan", "bone2", T(0, -.022, 0), True, .5)
    beard("pale", .4, .085, 7)
    for x in (-1, 1):
        tube("pale", [(x * .008, -.156, 1.75), (x * .06, -.15, 1.735), (x * .09, -.135, 1.66)], [.013, .014, .002], 4)
        tube("pale", [(x * .02, -.145, 1.862), (x * .1, -.12, 1.875)], [.011, .005], 4)
    hair("pale", .3, 9, 0, 180, .03)
    skin("slate2", [(1.88, .14, .15, .008), (1.93, .138, .148, .01), (2.1, .095, .1, .02), (2.28, .05, .055, .035), (2.42, .008, .008, .05)], 13, None, .003)
    band("gold", .143, .154, 1.875, .035, 14, .008)
    for a, z, r in ((255, 2.0, .122), (285, 2.09, .1), (240, 2.18, .078), (300, 1.98, .127), (268, 2.27, .056)):
        a = math.radians(a)
        star("gold", 8, .006, .026, -.004, .004, T(r * cos(a), .018 + r * 1.07 * sin(a), z, rz=a + math.pi / 2, rx=-.25))
    R = T(0, .02, 2.1, ry=.28, rx=.15)
    tube("gold", [R @ Vector((.23 * cos(i * TAU / 18), .23 * sin(i * TAU / 18), 0)) for i in range(19)], .007, 4)
    for i, (r, c) in enumerate(((.03, "wine"), (.02, "pale"), (.036, "gold"), (.016, "steel"))):
        ball(c, r, R @ T(.23 * cos(i * 1.7 - 2.2), .23 * sin(i * 1.7 - 2.2), 0), 1)


# ---------------------------------------------------------------- the living at your walls
@head
def kettle():
    """A levy: a kettle hat over a mail coif, a frightened stubbled face."""
    skin("iron", [(1.55, .19, .175, .01), (1.62, .15, .15, .005), (1.7, .13, .14, .02), (1.84, .135, .14, .025), (1.94, .1, .1, .02)], 13, None, .003, .02, (.008, .005))
    face("tan", "bark2", T(0, -.034, 0), True, .2)
    prism("bark2", [(-.06, 1.735), (.06, 1.735), (.05, 1.68), (-.05, 1.68)], -.148, -.1, None, .008)
    rings("steel", [[Vector((r * cos(i * TAU / 14), r * 1.04 * sin(i * TAU / 14), z)) for i in range(14)] for z, r in ((1.862, .235), (1.876, .238), (1.905, .145), (1.98, .12), (2.03, .06), (2.04, .01))], None, 0, .002)
    prism("iron", [(-.01, 1.9), (.01, 1.9), (.01, 2.05), (-.01, 2.05)], -.152, .152, None, .003)


@head
def flat_cap():
    """A bowman: a quilted arming cap tied under the chin, one feather, a scarred squint."""
    face("tan", "bark2", T(0, -.022, 0), True, .4)
    cap("canvas", 1.85, .13, 1.99)
    for x in (-1, 1):
        prism("canvas", [(x * .07, 1.88), (x * .13, 1.88), (x * .13, 1.76), (x * .1, 1.71), (x * .085, 1.77)], -.09, .07, None, .012)
        tube("string", [(x * .1, -.04, 1.73), (x * .07, -.09, 1.67), (x * .01, -.11, 1.65)], .007, 4)
    for i in range(5):
        a = math.radians(-60 + i * 30)
        tube("string", [(.132 * sin(a), .008 - .144 * cos(a), 1.87), (.11 * sin(a), .012 - .12 * cos(a), 1.94), (.03 * sin(a), .015 - .04 * cos(a), 1.99)], .005, 3)
    tube("wine", [(.03, -.14, 1.86), (.075, -.14, 1.77)], [.006, .006], 3)
    M = T(-.11, .03, 1.9, ry=-.5, rx=-.35)
    prism("verdigris", [(-.006, 0), (.006, 0), (.03, .12), (.02, .26), (0, .33), (-.018, .22), (-.014, .1)], -.004, .004, M, 0)
    beard("bark2", .05, .07, 5)


@head
def chaplain():
    """A camp priest: a tonsure, small steel spectacles, a neat grey beard, a white collar."""
    face("tan", "bone2", T(0, -.022, 0), True, .4)
    for i in range(14):
        a = math.radians(-22 + i * 224 / 13)
        tube("inset", [(.1 * cos(a), .015 + .11 * sin(a), 1.92), (.126 * cos(a), .012 + .14 * sin(a), 1.87), (.122 * cos(a), .012 + .136 * sin(a), 1.79)], [.018, .026, .005], 4)
    for x in (-1, 1):
        hoop("steel", .03, .005, -.166, -.156, T(x * .048, 0, 1.806), 10)
        tube("steel", [(x * .078, -.16, 1.81), (x * .115, -.08, 1.815), (x * .125, .0, 1.81)], .004, 3)
    tube("steel", [(-.018, -.164, 1.812), (.018, -.164, 1.812)], .004, 3)
    beard("inset", .1, .07, 6)
    band("page", .1, .115, 1.625, .04, 12, 0)
    prism("page", [(-.045, 1.63), (.045, 1.63), (.055, 1.5), (.008, 1.49), (0, 1.6), (-.008, 1.49), (-.055, 1.5)], -.16, -.125, None, 0)


@head
def hunter():
    """A witch-hunter: a buckled hat pulled low, a scarf to the eyes, nothing else of him."""
    face("tan", "bark2", T(0, -.022, 0), True, .4)
    skin("bark2", [(1.57, .16, .16, 0), (1.63, .135, .15, -.01), (1.7, .125, .155, -.02), (1.775, .118, .148, -.018)], 12, None, .005, .03, (.012, .008, .005))
    tube("bark2", [(.09, .1, 1.62), (.15, .18, 1.54), (.14, .22, 1.38)], [.03, .036, .012], 5, None, .005)
    hair("ink", .2, 9, -5, 185, .026)
    _hat("bark", "ink", T(0, -.005, 1.858, rx=.04), .2, .27, .13)
    tube("steel", [(.05, -.2, 1.89), (.06, -.17, 1.97)], .006, 4)


@head
def flat_helm():
    """The shield wall: a flat-topped pot helm, a brass cross for a face."""
    h = skin("steel", [(1.645, .12, .13, -.01), (1.69, .15, .165, -.01), (1.84, .16, .172, -.004), (1.965, .152, .162, 0), (1.975, .02, .02, 0)], 12, None, .002)
    slit(h, .24, 1.836, .02)
    eyes(-.12, 1.826, .052)
    prism("gold", [(-.018, 1.66), (.018, 1.66), (.024, 1.97), (-.024, 1.97)], -.196, -.17, None, .004)
    prism("gold", [(-.13, 1.842), (.13, 1.842), (.135, 1.872), (-.135, 1.872)], -.19, -.12, None, .004)
    band("gold", .157, .168, 1.945, .03, 12, 0)
    for x in (-1, 1):
        for i in range(8):
            box("void", .014, .03, .014, T(x * (.045 + .03 * (i % 2)), -.165 + .012 * (i % 2), 1.7 + .028 * (i // 2)), 0)


@head
def thorns():
    """A flagellant: a crown of thorn pressed in till it runs, cropped hair, eyes turned up."""
    face("tan", "wine", T(0, -.022, 0), True, .9)
    for i in range(12):
        a = math.radians(-15 + i * 210 / 11)
        tube("bark2", [(.07 * cos(a), .015 + .08 * sin(a), 1.94), (.12 * cos(a), .012 + .135 * sin(a), 1.88), (.118 * cos(a), .012 + .132 * sin(a), 1.8)], [.02, .022, .003], 4)
    for q in range(3):
        tube("bark", [((.132 + .012 * sin(i * 1.7 + q)) * cos(i * TAU / 14), .004 + (.146 + .012 * sin(i * 1.7 + q)) * sin(i * TAU / 14), 1.885 + .02 * sin(i * 1.3 + q * 2.1)) for i in range(15)], .009, 4)
    nails("bark", 16, .138, 1.89, .06, .3, .1, .004, .009)
    for x, l in ((-.07, .12), (-.03, .2), (.02, .1), (.055, .22), (.09, .14)):
        tube("wine", [(x, -.14 + abs(x) * .4, 1.88), (x * 1.05, -.15 + abs(x) * .35, 1.88 - l * .5), (x * 1.1, -.145 + abs(x) * .4, 1.88 - l)], [.008, .007, .003], 4)
    beard("bark2", .08, .07, 5)


@head
def relic():
    """A bearer with the saint's skull boxed in gold on his own bowed head."""
    face("tan", "bark2", T(0, -.022, 0), True, .5)
    skin("leaf", [(1.56, .19, .18, .01), (1.63, .145, .15, .005), (1.72, .125, .13, .03), (1.84, .132, .14, .03), (1.93, .12, .13, .025), (1.96, .05, .06, .02)], 12, None, .004, .03, (.012, .006))
    box("gold", .27, .25, .03, T(0, .01, 1.95), .006)
    for x in (-1, 1):
        for y in (-.1, .12):
            tube("gold", [(x * .115, y, 1.97), (x * .115, y, 2.16)], .011, 5)
    skull(T(0, -.01, 1.965), "bone", .19, False, 2)
    for x in (-1, 1):
        ball("glow", .013, T(x * .031, -.078, 2.072), 0)
    prism("gold", [(-.14, 2.15), (.14, 2.15), (0, 2.29)], -.12, .14, None, .006)
    _cross("gold", T(0, .01, 2.27), .3)
    for x in (-1, 1):
        tube("gold", [(x * .125, .0, 1.95), (x * .13, -.02, 1.8), (x * .1, -.06, 1.67)], .008, 4)


@head
def saturno():
    """An exorcist: a flat round black hat, white bands at the throat, a hard dry face."""
    face("pallor", "bone2", T(0, -.022, 0), True, .9)
    for i in range(10):
        a = math.radians(-8 + i * 196 / 9)
        tube("pale", [(.1 * cos(a), .015 + .11 * sin(a), 1.9), (.127 * cos(a), .012 + .14 * sin(a), 1.84), (.122 * cos(a), .012 + .136 * sin(a), 1.76)], [.018, .024, .005], 4)
    M = T(0, .008, 1.895, rx=-.03)
    rings("ink", [[M @ Vector((r * cos(i * TAU / 16), r * sin(i * TAU / 16), z)) for i in range(16)] for z, r in ((.012, .265), (.024, .268), (.022, .14), (.06, .132), (.1, .1), (.118, .04), (.12, .01))], None, 0, .001)
    band("wine", .143, .143, 1.918, .024, 14, .01)
    for x in (-1, 1):
        tube("wine", [(x * .04, .15, 1.93), (x * .06, .22, 1.8), (x * .05, .24, 1.62)], [.01, .014, .012], 4)
    band("page", .1, .115, 1.62, .045, 12, 0)
    prism("page", [(-.05, 1.63), (.05, 1.63), (.06, 1.46), (.008, 1.45), (0, 1.6), (-.008, 1.45), (-.06, 1.46)], -.165, -.13, None, 0)


@head
def fire_mitre():
    """A priest of the pyres: half his face gone to the fire, a mitre of beaten iron that still burns."""
    face("tan", "wine", T(0, -.022, 0), True, .7)
    prism("soot", [(.01, 1.9), (.115, 1.9), (.115, 1.7), (.05, 1.66), (.02, 1.74)], -.153, -.06, None, .012, .004)
    ball("glow", .024, T(.048, -.155, 1.81), 1)
    tube("glow", [(.02, -.158, 1.86), (.07, -.15, 1.77), (.05, -.15, 1.7)], [.003, .006, .002], 4)
    for y in (-.075, .085):
        prism("rust", [(-.135, 1.88), (.135, 1.88), (.155, 2.02), (0, 2.26), (-.155, 2.02)], y - .015, y + .015, None, .006, .003)
    band("gold", .138, .15, 1.87, .035, 14, .006)
    prism("void", [(-.012, 1.93), (.012, 1.93), (.012, 2.14), (-.012, 2.14)], -.098, -.08, None, 0)
    prism("void", [(-.06, 2.035), (.06, 2.035), (.06, 2.06), (-.06, 2.06)], -.098, -.08, None, 0)
    for i in range(9):
        x = -.12 + i * .03
        z = 2.04 + .16 * (1 - abs(x) / .12)
        tube("glow", [(x, .005, z - .1), (x * 1.05, .005, z + .02), (x * .95, .01, z + .1 + .05 * (i % 3))], [.024, .026, .001], 4)


@head
def pelt():
    """A master of hounds under a wolf's own face, its teeth across his brow."""
    face("tan", "bark2", T(0, -.026, 0), True, .4)
    beard("bark2", .12, .08, 6)
    skin("fur", [(1.5, .22, .2, .05), (1.6, .17, .17, .04), (1.72, .145, .145, .045), (1.86, .148, .145, .04), (1.96, .12, .13, .02), (2.01, .05, .07, .01)], 12, None, .008, .06, (.016, .012, .008, .006))
    o = skin("fur", [(1.9, .1, .19, -.06), (1.95, .105, .2, -.05), (2.0, .08, .14, -.02), (2.03, .03, .06, .0)], 10, None, .005)
    tube("fur2", [(0, -.14, 1.955), (0, -.26, 1.93), (0, -.31, 1.92)], [.062, .046, .03], 6, None, .003)
    ball("void", .02, T(0, -.335, 1.935), 0)
    for x in (-1, 1):
        prism("fur2", [(-.035, 0), (.035, 0), (.005, .12)], -.012, .012, T(x * .075, .0, 2.0, ry=x * .25), .004)
        ball("void", .015, T(x * .05, -.205, 1.985), 0)
        for i in range(5):
            tube("bone", [(x * (.03 + .012 * (i > 0)), -.31 + i * .036, 1.91), (x * (.032 + .012 * (i > 0)), -.31 + i * .036, 1.91 - (.05 if i == 1 else .028))], [.009, .001], 4)


@head
def winged():
    """A knight of Saint Aldric: white steel, a swan's wing up each side, no mercy in the slot."""
    h = helm("pale", 1.645, .153, 2.02)
    cut(h, prism("void", [(-.1, 1.835), (.1, 1.835), (.1, 1.815), (.012, 1.805), (.012, 1.7), (-.012, 1.7), (-.012, 1.805), (-.1, 1.815)], -.5, -.1, None, 0, keep=False))
    eyes(-.125, 1.822, .052)
    band("gold", .158, .175, 1.875, .028, 14, -.004)
    _cross("gold", T(0, -.178, 1.9), .4)
    for x in (-1, 1):
        for i in range(5):
            l = .3 - i * .042
            prism("page" if i % 2 else "pale", [(-.022, 0), (.022, 0), (.03, l * .6), (0, l), (-.024, l * .6)], -.007, .007, T(x * .155, .02 + i * .034, 1.86 - i * .012, ry=x * (.12 + i * .02), rx=-.25 - i * .22) @ T(0, 0, 0, rz=math.pi / 2), 0)
        ball("gold", .03, T(x * .16, .015, 1.87), 0)


@head
def rival():
    """The other necromancer: a red cowl, a crown of small bones, a jaw painted over his own mouth."""
    cowl("wine", T(0, .012, 1.645), .7, w=.34, peak=.13)
    face("pallor", "ink", T(0, -.022, 0), True, .9)
    prism("ink", [(-.085, 1.76), (.085, 1.76), (.06, 1.67), (-.06, 1.67)], -.146, -.08, None, .008)
    for i in range(7):
        box("bone", .014, .012, .036, T(-.054 + i * .018, -.15 + .012 * abs(i - 3) / 3, 1.7), .003)
    prism("ink", [(-.012, 1.76), (.012, 1.76), (.0, 1.8)], -.172, -.15, None, 0)
    band("bone2", .165, .18, 1.925, .025, 14, .012)
    for i in range(9):
        a = math.radians(170 + i * 25)
        tube("bone", [(.165 * cos(a), .012 + .18 * sin(a), 1.93), (.185 * cos(a), .012 + .2 * sin(a), 2.02), (.175 * cos(a), .012 + .19 * sin(a), 2.08 + .07 * (i % 2))], [.014, .01, .002], 4)
    skull(T(0, -.175, 1.93), "bone", .12, False, 1)
    for x in (-1, 1):
        ball("glow", .009, T(x * .02, -.225, 1.997), 0)


BASES = ("cutpurse", "acolyte", "knight", "ghoul", "scarecrow", "shade")


# ---------------------------------------------------------------- what your raised dead still carry (R117)
# one worn piece each, clear of the ribs (.25 by .2) and of raised arms; over the right shoulder (x < 0), the one the camera sees
@chest
def bedroll():
    """Townsfolk and thieves: all he owned, rolled in a blanket, his pan on the end of it."""
    n = 8
    P = [(-.37, .295, 1.535), (-.2, .3, 1.55), (0, .295, 1.54), (.2, .3, 1.545), (.36, .295, 1.53)]
    tube("canvas", P, [.098, .118, .112, .118, .1], n, None, .006)
    for x, d in ((-.372, -.012), (.362, .012)):   # the roll's ends
        tube("bark2", [(x, .295, 1.533), (x + d, .295, 1.533)], .066, 8)
        tube("canvas", [(x + d, .295, 1.533), (x + d * 1.8, .295, 1.533)], .036, 6)
    prism("page", [(-.33, .0), (.33, .0), (.32, -.05), (.1, -.035), (-.1, -.06), (-.31, -.04)], -.01, .01, T(0, .385, 1.61, rx=.75), 0, .003)   # the blanket's loose edge
    for x in (-.2, .2):
        tube("leather", [(x - .024, .3, 1.548), (x + .024, .3, 1.548)], .13, n)
        tube("leather", [(x, .2, 1.6), (x * .95, .02, 1.655), (x * .8, -.165, 1.5), (x * .85, -.155, 1.32), (x * 1.0, .03, 1.24), (x * .9, .2, 1.4)], .021, 4)
    M = T(-.4, .28, 1.32, ry=.75)   # the pan, its floor turned up and out
    tube("iron", [(-.03, 0, 0), (0, 0, 0), (.03, 0, 0)], [.118, .112, .085], 10, M, .004)
    tube("soot", [(-.042, 0, 0), (-.02, 0, 0)], .094, 10, M, .004)
    tube("steel", [(-.054, .012, .01), (-.03, .012, .01)], .06, 7, M, .004)   # worn bright in the middle
    tube("iron", [(0, 0, .09), (.0, 0, .25)], [.026, .02], 4, M)


@chest
def hump():
    """Ghouls and brutes: more ribs than a back can hold, broken out through the hide."""
    ball("hide", .17, T(0, .22, 1.47), 1, (1.3, .75, 1.05), .012)
    ball("maw", .1, T(-.02, .3, 1.56), 1, (1.5, .7, .8), .01)
    for x, z, (tx, ty, tz) in ((-.05, 1.55, (-.09, .37, 1.94)), (.055, 1.54, (.08, .37, 1.86)), (-.13, 1.51, (-.25, .37, 1.85)), (.13, 1.49, (.24, .37, 1.77)), (-.17, 1.42, (-.36, .37, 1.66)), (.17, 1.4, (.34, .37, 1.56))):
        tube("bone" if x < 0 else "bone2", [(x, .22, z), ((x + tx) / 2 + (tx - x) * .22, .37, (z + tz) / 2 - .05), (tx, ty, tz)], [.044, .04, .005], 5, None, .003)
    for i in range(3):
        box("bone2", .075, .07, .055, T(0, .36, 1.3 + i * .085, rx=.3), .012, .003, .7)
    for a, b, c in (((-.06, .33, 1.72), (-.2, .34, 1.66), (-.12, .34, 1.48)), ((-.2, .33, 1.64), (-.3, .34, 1.56), (-.18, .33, 1.4)), ((.06, .33, 1.68), (.19, .34, 1.62), (.12, .34, 1.45))):   # hide stretched between
        rings("hide", [[Vector(p) for p in (a, b, c)], [Vector(p) + Vector((0, .014, 0)) for p in (a, b, c)]])


@chest
def pauldron():
    """Soldiers and knights: the one great shoulder plate nobody stole, split by the blow that killed him."""
    bodies.spaulder("iron", "steel", -1, 3, 1.35)
    cut(parts[-2], prism("void", [(-.36, 1.8), (-.31, 1.8), (-.325, 1.7), (-.3, 1.63), (-.335, 1.65)], -.1, .3, None, 0, keep=False))
    for q, z, f in ((.232, 1.565, 1.02), (.35, 1.53, .99)):   # rusty rims
        tube("rust", [(-q - .012, 1.35 * .128 * f * cos(a), z + 1.35 * .108 * f * sin(a)) for a in [math.pi * (i / 6 * 1.2 - .1) for i in range(7)]], .015, 4)
    G = [[(-.265 - .02 * k - .05 * (1 - abs(i - 2) / 2), -.15 + i * .08, z + (.04 if i in (1, 2, 3) else -.02) * k) for i in range(5)] for k, z in ((0, 1.63), (1, 1.79))]
    rings("steel", [[Vector(p) for p in r] + [Vector(p) + Vector((.026, 0, 0)) for p in reversed(r)] for r in G])   # the guard beside the neck
    tube("rust", G[1], .018, 4)
    for y in (-.1, .1):
        ball("rust", .02, T(-.29, y * 1.15, 1.685), 0)
    tube("leather", [(-.2, -.13, 1.58), (-.07, -.17, 1.46), (.05, -.13, 1.34)], .021, 4)


@chest
def halo():
    """Clergy and choir: the brass sun they carried in processions, a third of it gone."""
    M = T(0, .34, 1.62, rx=math.radians(-35))
    n = 15
    for i in range(10):   # what is left of the ring
        a, b = (math.radians(-38 + (i + q) * 360 / n) for q in (0, 1))
        prism("rust" if i in (0, 6) else "verdigris" if i in (3, 4, 8) else "brass", [(.225 * cos(a), .225 * sin(a)), (.285 * cos(a), .285 * sin(a)), (.285 * cos(b), .285 * sin(b)), (.225 * cos(b), .225 * sin(b))], -.018, .018, M, 0)
    for i in range(8):
        a = math.radians(-26 + i * 28)
        l = (.1, .15, .11, .16, .11, .16, .06, .13)[i]
        prism("verdigris" if i in (2, 5) else "brass" if i != 6 else "rust", [(.27, -.032), (.27 + l * .5, -.026), (.27 + l, 0 if i != 6 else .02), (.27 + l * .5, .026), (.27, .032)], -.012, .012, M @ T(ry=-a), 0, .002)
    tube("rust", [(0, .15, 1.3), (0, .29, 1.42), M @ Vector((0, .03, -.02)), M @ Vector((-.05, .03, .23))], [.03, .032, .026, .022], 5)
    tube("rust", [M @ Vector((0, .03, -.02)), M @ Vector((.24, .025, .05))], .022, 4)


@chest
def net():
    """The drowned: the net that held him down, one sodden mass from the shoulder down his back."""
    def at(u, v, d=0.0):   # u from the side round to the spine, v from the shoulder down
        a = math.radians(4 + 100 * u)
        return Vector((-.1 - (.17 + .2 * v ** .6 + d) * cos(a), .13 + (.05 + .2 * v ** .6 + d) * sin(a), 1.66 - (.6 + .07 * cos(u * 9)) * v))
    ball("weed", .14, T(-.25, .1, 1.6), 1, (1.15, 1.25, .72), .014)
    for q in (-1, 1):   # the mesh over the shoulder
        for o in (-.065, .065):
            tube("hide", [(-.25 + .16 * (t * .7 - q * o * 5), .1 + .175 * (q * t * .7 + o * 5), 1.61 + .1 * math.sqrt(max(0, 1 - t * t * .98 - 50 * o * o))) for t in (-.85, -.45, 0, .45, .85)], .019, 3)
    n, m = 4, 3
    rings("weed", [[at(i / n, k / m) for i in range(n + 1)] + [at(i / n, k / m, -.05) for i in range(n, -1, -1)] for k in range(m + 1)], None, 0, .006)
    for k in range(m):   # the mesh: few knots, thick cord
        for i in range(n):
            a, b = (i, i + 1) if (i + k) % 2 else (i + 1, i)
            tube("hide", [at(a / n, k / m, .018), at(b / n, (k + 1) / m, .018)], .021, 3)
    tube("hide", [at(i / n, 1, .01) for i in range(n + 1)], .03, 4)   # its hem, and what weighs it
    for u in (.1, .5, .9):
        p = at(u, 1)
        tube("verdigris", [p + Vector((0, 0, .05)), p + Vector((0, 0, -.12))], [.05, .03], 5, None, .006)
    for u, v in ((.25, .66), (.75, .34)):
        ball("bone2", .042, Matrix.Translation(at(u, v, .03)), 0)
    tube("weed", [(-.2, -.0, 1.65), (-.11, -.17, 1.49), (.04, -.13, 1.36)], .03, 4)


@chest
def stake():
    """The burnt: still tied to it. It leans back and out past the shoulder (straight out to the side the camera looks
    down its length), burnt black, split grey where it broke."""
    a, d = Vector((.03, .26, 1.08)), Vector((-.3, .33, .85)).normalized()
    q = Vector((1, 0, 0)) - d * d.x
    q.normalize()
    w = d.cross(q)
    tube("bark", [a, a + d * .25, a + d * .5], [.078, .1, .11], 7, None, .009)
    tube("soot", [a + d * .48, a + d * .58, a + d * .69], [.114, .118, .104], 7, None, .01)
    for (u, v), (r, l, t) in zip(((.045, .01), (-.045, .02), (.0, -.05)), ((.07, .33, .08), (.068, .24, -.1), (.055, .17, .0))):   # the split top
        b, e = a + d * .62 + q * u + w * v, (d + q * t + w * v * 2).normalized()
        tube("stone2", [b, b + e * l * .55, b + e * l], [r, r * .9, r * .3], 4, None, .006)
    c = a + d * .44   # one heavy loop of chain slung round it, its end hanging
    n = 8
    P = [c + (q * cos(i * TAU / n) + w * sin(i * TAU / n)) * .155 + d * .05 * cos(i * TAU / n) for i in range(n)]
    P = list(zip(P, P[1:] + P[:1]))
    e = min((x for x, _ in P), key=lambda x: x.z) + Vector((-.02, 0, -.02))
    P += [(e, e + Vector((-.01, .0, -.13))), (e + Vector((-.01, 0, -.12)), e + Vector((.0, .01, -.25)))]
    for i, (x, y) in enumerate(P):
        box("stone2", (y - x).length * 1.15, .08 if i % 2 else .036, .036 if i % 2 else .08, Matrix.Translation((x + y) / 2) @ (y - x).to_track_quat('X', 'Z').to_matrix().to_4x4(), 0)
    tube("leather", [(-.12, .24, 1.4), (-.25, .05, 1.56), (-.14, -.165, 1.49), (.06, -.155, 1.35), (.18, .0, 1.27), (.08, .22, 1.2)], .026, 4)


@chest
def branch():
    """The Iron Orchard: a bough that took root in the shoulder and bore."""
    tube("bark", [(-.17, .16, 1.38), (-.235, .15, 1.53), (-.31, .2, 1.67), (-.4, .27, 1.76), (-.47, .33, 1.86)], [.03, .058, .05, .034, .005], 6, None, .006)
    tube("bark", [(-.285, .18, 1.62), (-.225, .3, 1.76), (-.15, .35, 1.94)], [.044, .034, .005], 5, None, .005)
    tube("bark2", [(-.225, .3, 1.76), (-.1, .36, 1.8), (-.02, .37, 1.88)], [.028, .022, .004], 4, None, .003)
    tube("bark2", [(-.37, .25, 1.73), (-.36, .34, 1.86)], [.026, .004], 4)
    tube("bark2", [(-.4, .27, 1.75), (-.46, .37, 1.68)], [.026, .014], 4)
    for P in (((-.24, .13, 1.55), (-.22, -.06, 1.62), (-.17, -.17, 1.47)), ((-.24, .15, 1.52), (-.08, .24, 1.46), (.05, .22, 1.34)), ((-.25, .14, 1.52), (-.27, .2, 1.36), (-.22, .2, 1.2))):   # roots about the ribs
        tube("bark2", P, [.036, .028, .008], 4, None, .004)
    for x, y, z, r in ((-.46, .37, 1.52, .068), (-.12, .38, 1.62, .062)):   # what it bore
        tube("bark2", [(x, y - .01, z + .17), (x, y, z + r * .7)], .014, 3)
        ball("wine", r, T(x, y, z), 1, (1, 1, 1.1), .007)


@chest
def wing():
    """Hell: one wing left, broken at the wrist and hanging."""
    _wings("devil", "bone2", "membrane", (.19, .13, 1.56), (.4, .26, 1.76), [(.48, .08, 1.3), (.48, .21, 1.03), (.41, .35, .95), (.18, .38, 1.06)], .05, None, .86, (-1,))
    tube("bone2", [(-.4, .26, 1.74), (-.46, .24, 1.84)], [.036, .006], 4)   # the break
    ball("maw", .05, T(-.4, .265, 1.75), 0)
    ball("devil", .115, T(-.2, .13, 1.55), 1, (1.15, 1.1, .95), .008)   # grown into the shoulder
    tube("devil", [(-.2, .15, 1.56), (-.29, .2, 1.67), (-.4, .26, 1.75)], [.088, .066, .05], 6, None, .005)
    tube("devil", [(-.2, .14, 1.53), (-.08, .22, 1.44), (.03, .21, 1.34)], [.07, .045, .01], 5, None, .004)


DYES = {"wine": "dyed", "wine2": "dyed2", "leaf": "dyed", "leaf2": "dyed2", "cloth": "dyed"}


def _bare(name):
    """A body as in bodies.py, saved as NAME_ without its head, its cloth undyed: the game dyes it for each kind."""
    def make(out):
        on, body, fin = bodies.on, bodies.body, bodies.finish

        def without(b):
            if b == "head":
                for o in parts[bodies._mark[0]:]:
                    bpy.data.objects.remove(o)
                del parts[bodies._mark[0]:]
            else:
                on(b)
        bodies.on, bodies.finish = without, lambda n, p, **k: fin(n + "_", p.replace(".glb", "_.glb"), **k)
        was = {c: COL[c] for c in DYES}
        COL.update({c: COL[d] for c, d in DYES.items()})
        try:
            getattr(bodies, name)(out)
        finally:
            COL.update(was)
            bodies.on, bodies.finish = on, fin
    make.__name__ = name + "_"
    return make


def _piece(f, bone, pre):
    def make(out):
        name = pre + f.__name__
        reset(500 + sum(map(ord, name)) % 400)
        f()
        at = Vector(J[bone])
        for o in parts:
            for v in o.data.vertices:
                v.co = squat(bone, v.co) - at
        finish(name, out + "/" + name + ".glb", moss=0, grime=.1 * (bone == "head"), dist=.3, shade=.68, scars=.16, glow=True, gain=1.35, sink=0 if bone == "head" else None)   # a chest piece hangs below its bone
    make.__name__ = pre + f.__name__
    return make


ALL = tuple(_bare(n) for n in BASES) + tuple(_piece(f, "head", "head_") for f in HEAD.values()) + tuple(_piece(f, "chest", "chest_") for f in CHEST.values())
