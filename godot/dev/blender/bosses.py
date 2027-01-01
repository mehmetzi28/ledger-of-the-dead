"""The bosses, each a body of its own so it is known without its name. They stand on the shared rig (bodies.py), the
Gate Hound and the Cinder Wyrm on rigs of their own (creatures.py). Everything they wear is part of them, so they take
no crown in the game; their weapons are at the end of arms.py."""
import math
import bmesh
from mathutils import Vector, Matrix
from kit import *
import bodies
from bodies import on, trunk, drape, hang, skin, sleeve, cape, cowl, face, legs, arms, belt, strap, hand, bones, rag, spaulder, body, limb, _chain, _candle
from creatures import loft, hound, quad, quad_clips, creature

TAU = math.tau
sin, cos = math.sin, math.cos
SIDES = ((-1, "r"), (1, "l"))


def loop(rx, ry, z, n=14, y=.01, f=0.0):
    return [Vector(((rx + (f if i % 2 else -f)) * cos(i * TAU / n), y + (ry + (f if i % 2 else -f)) * sin(i * TAU / n), z)) for i in range(n)]


def band(col, rx, ry, z, h, n=14, y=.01, f=0.0):
    """A ring of cloth or metal lying round the body."""
    return rings(col, [loop(rx, ry, z, n, y, f), loop(rx, ry, z + h, n, y, f)])


def coronet(col, col2, r, z, n, h, y=.01, out=.12, w=.03, ry=None):
    """A crown on the brow: a band and n points, tall and short by turns."""
    ry = ry or r * 1.06
    band(col, r, ry, z, .035, 16, y)
    for i in range(n):
        a = i * TAU / n - math.pi / 2
        M = Matrix.Translation((r * cos(a), y + ry * sin(a), z + .02)) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z') @ Matrix.Rotation(-out, 4, 'X')
        k = h * (1 if i % 2 == 0 else .55)
        prism(col if i % 2 == 0 else col2, [(-w, 0), (w, 0), (w * .5, k * .5), (0, k), (-w * .5, k * .5)], -.008, .008, M, 0, .002)


def robe(col, trim=None, w=.27, d=.255, waist=.165, chest=.19, hem=.04, torn=.0, fold=.026, back=.025, n=16):
    """A gown from the throat to the floor."""
    skin(col, [(.98, waist, waist * .8, .01), (1.12, waist * .95, waist * .76, .01), (1.3, chest * .97, chest * .78, 0), (1.46, chest, chest * .74, .005), (1.56, chest * .74, chest * .56, .01), (1.63, .08, .085, .01)], 14, None, .003, 0, (.007, .006, .005, .004))
    on(trunk)
    skin(col, [(hem, w, d, back), (hem + .09, w * .97, d * .96, back - .003), (.42, w * .84, d * .8, .015), (.78, w * .71, d * .64, .01), (1.04, waist * 1.02, waist * .82, .01)], n, None, .004, torn, (fold, fold * .95, fold * .8, fold * .5, .005))
    if trim:
        skin(trim, [(hem + .03, w * 1.005, d * 1.005, back), (hem + .075, w * .99, d * .985, back)], n, None, 0, 0, (fold, fold * .98))
    on(drape(.8))


def sleeves(col, trim, fist, fist2, under=None, wide=1.0, fat=1.2):
    """Hanging sleeves, the hands coming out of them."""
    for x, s in SIDES:
        sleeve(col, x, [(.17, .08, .085), (.3, .08, .088, .008), (.42, .08, .096, .016), (.55, .078, .104, .026)], 9, .003)
        on("upperarm." + s)
        sleeve(col, x, [(.52, .076, .1, .024), (.64, .09 * wide, .15 * wide, .07 * wide), (.75, .102 * wide, .21 * wide, .13 * wide)], 9, .004, .012)
        if trim:
            sleeve(trim, x, [(.715, .102 * wide, .195 * wide, .115 * wide), (.74, .105 * wide, .208 * wide, .127 * wide)], 9)
        sleeve(under or fist, x, [(.52, .04, .042), (.7, .042, .044), (.8, .034, .034)], 7)
        on("lowerarm." + s)
        sleeve(fist, x, [(.77, .03, .028), (.85, .034, .028)], 6)
        on("wrist." + s)
        hand(x, fist, fist2, fat)
        on("hand." + s)


def shoes(col, k=1.0):
    for x, s in SIDES:
        box(col, .1 * k, .2, .08, T(x * .115, -.02, .0), .018, .003, .8)
        on("foot." + s)
        box(col, .095 * k, .11, .055, T(x * .118, -.14, .0), .02, .003, .8)
        on("toes." + s)


def star(col, n, r0, r1, y0, y1, M, w=.012):
    """Rays round a middle: a halo's, a sunburst's."""
    for i in range(n):
        a = i * TAU / n
        k = r1 if i % 2 == 0 else r0 + (r1 - r0) * .6
        prism(col, [(r0 * cos(a - .06), r0 * sin(a - .06)), (r0 * cos(a + .06), r0 * sin(a + .06)), (k * cos(a), k * sin(a))], y0, y1, M, 0)


def hoop(col, r, w, y0, y1, M, n=20):
    """A flat ring facing front (a halo): w to either side of r, from y0 to y1."""
    bm = bmesh.new()
    P = [[bm.verts.new((q * cos(i * TAU / n), y, q * sin(i * TAU / n))) for i in range(n)] for q, y in ((r - w, y0), (r + w, y0), (r + w, y1), (r - w, y1))]
    for a, b in zip(P, P[1:] + P[:1]):
        for i in range(n):
            bm.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i]))
    return add(bm, col, 0, 0, M)


def lil_rat(M, col="fur"):
    """A rat holding on, a forearm long, nose to -y."""
    loft(col, [(.1, .02, .015, .015), (.06, .04, .045, .045), (-.02, .04, .04, .042), (-.07, .04, .03, .03), (-.13, .03, .008, .008)], 6, M, .003)
    for x in (-1, 1):
        ball("ratskin", .018, M @ T(x * .028, -.055, .072), 0, (1, .4, 1))
        tube("ratskin", [M @ Vector((x * .03, -.03, .02)), M @ Vector((x * .055, -.05, -.012))], [.011, .005], 3)
    tube("ratskin", [M @ Vector(p) for p in ((0, .09, .025), (.03, .16, .01), (.0, .22, .02), (.03, .27, .01))], [.011, .009, .006, .002], 4)


# ---------------------------------------------------------------- the seven gates

def rat_king(out):
    """The Rat King: a man-high rat gone fat on graves, a crown of finger bones and gold, a stolen royal cloak alive with
    his court."""
    def make():
        hd = loft("fur", [(.13, 1.8, .05, .06), (.06, 1.82, .115, .12), (-.05, 1.82, .13, .13), (-.15, 1.78, .1, .095), (-.25, 1.74, .062, .058), (-.33, 1.72, .036, .034)], 10, None, .004)
        cut(hd, *[ball("void", .032, T(x * .078, -.155, 1.835), 1, (.9, 1, .8), keep=False) for x in (-1, 1)])
        for x in (-1, 1):
            ball("glow", .024, T(x * .07, -.155, 1.835), 1)
            prism("fur2", [(x * .02, 1.86), (x * .11, 1.875), (x * .105, 1.9), (x * .02, 1.89)], -.19, -.12, None, .006)
            e = T(x * .135, .02, 1.88, rz=x * .35, ry=x * .5)
            ball("ratskin", .085, e, 1, (.95, .22, 1.1))
            ball("maw", .06, e @ T(0, -.014, .004), 1, (.95, .16, 1.1))
            box("bone", .02, .016, .06, T(x * .012, -.33, 1.63), .003, 0, .8)   # the gnawing teeth
            for i in range(3):
                tube("bone2", [(x * .03, -.3, 1.72), (x * (.13 + .02 * i), -.3 + .03 * i, 1.76 - .035 * i)], [.004, .001], 3)
                tube("bone", [(x * (.035 + i * .012), -.29 + i * .035, 1.69), (x * (.035 + i * .012), -.29 + i * .035, 1.655)], [.007, .001], 3)
        ball("maw", .024, T(0, -.342, 1.735), 1)
        loft("fur2", [(-.12, 1.665, .06, .03), (-.22, 1.645, .045, .022), (-.29, 1.64, .024, .014)], 7)
        band("gold", .118, .122, 1.915, .035, 14, 0)
        for i in range(9):
            a = i * TAU / 9 - math.pi / 2
            c = Vector((.118 * cos(a), .122 * sin(a), 1.93))
            d = Vector((cos(a) * .2, sin(a) * .2, 1))
            L = (.2, .1, .15, .09, .14, .07, .15, .11, .13)[i]
            tube("bone" if i % 2 else "gold", [c, c + d * L * .5, c + d * L * .56, c + d * L], [.016, .011, .017, .004], 5)
        on("head")
        skin("fur", [(.93, .2, .17, .0), (1.03, .25, .245, -.05), (1.16, .26, .265, -.07), (1.3, .235, .225, -.045), (1.44, .225, .165, 0), (1.55, .17, .13, .01), (1.66, .1, .11, 0)], 13, None, .007)
        skin("hide", [(.99, .13, .07, -.225), (1.08, .175, .08, -.262), (1.2, .175, .08, -.268), (1.32, .13, .07, -.225)], 10, None, .005)   # the bald belly
        for i in range(4):   # old bites and stitches across it
            tube("maw", [(-.09 + i * .05, -.342, 1.2 - i * .015), (-.055 + i * .05, -.342, 1.13 - i * .012)], .007, 4)
        on(trunk)
        for r, (z, w, d, L) in enumerate(((1.42, .285, .21, .12), (1.5, .26, .185, .11), (1.57, .2, .15, .09))):   # a mangy collar
            for i in range(14 - r):
                a = math.radians(-58 + i * (296 / (13 - r)))
                p = Vector((w * cos(a), .015 + d * sin(a), z))
                tube("fur2" if (i + r) % 3 else "hide", [p, p + Vector((cos(a) * .07, sin(a) * .06, -L * .5)), p + Vector((cos(a) * .06, sin(a) * .06, -L))], [.034, .026, .002], 4, None, .006)
        _chain([(-.17, -.18, 1.5), (-.1, -.25, 1.42), (0, -.275, 1.38), (.1, -.25, 1.42), (.17, -.18, 1.5)], "gold")
        for i, x in enumerate((-.1, 0, .1)):
            skull(T(x, -.29 + abs(x) * .3, 1.3 + abs(x) * .3, rz=x), "bone", .075, False, 1)
        lil_rat(T(.24, -.06, 1.6, rz=-.7), "fur2")
        lil_rat(T(-.2, .2, 1.45, rx=-1.2), "fur")
        on("chest")
        cape("wine", .42, .23, .06, 1.52, .4, .17, .16, 13, .04, 6)
        cape("wine2", .43, .4, .05, .16, .415, .4, .1, 13, .04, 1)
        lil_rat(T(.16, .39, .75, rx=-1.35), "fur")
        lil_rat(T(-.2, .4, .5, rx=-1.35, ry=.3), "fur2")
        on(hang)
        for x, s in SIDES:
            sleeve("fur", x, [(.16, .1, .11), (.27, .1, .11), (.4, .078, .082), (.54, .06, .062)], 8, .007)
            on("upperarm." + s)
            sleeve("fur", x, [(.5, .06, .062), (.61, .07, .074), (.74, .046, .046), (.79, .036, .036)], 8, .006)
            sleeve("gold", x, [(.7, .058, .06), (.735, .056, .058)], 8)
            on("lowerarm." + s)
            sleeve("ratskin", x, [(.77, .032, .03), (.85, .036, .03)], 6)
            on("wrist." + s)
            hand(x, "ratskin", "ratskin", 1.3)
            for i in range(4):
                tube("bone2", [(x * .895, (i - 1.5) * .024, 1.44), (x * .85, (i - 1.5) * .026, 1.415)], [.009, .001], 4)
            on("hand." + s)
            limb("fur", x, [(.48, .09, -.01, .01), (.68, .12, -.01, .02), (1.0, .12, .0, .01)], .008)
            on("upperleg." + s)
            limb("fur", x, [(.12, .042, .03), (.25, .05, .03), (.4, .075, .015), (.53, .082, -.01)], .006)
            on("lowerleg." + s)
            box("ratskin", .1, .2, .055, T(x * .12, -.02, 0), .018, .003, .75)
            on("foot." + s)
            for i in range(4):
                tube("ratskin", [(x * .12 + (i - 1.5) * .028, -.1, .025), (x * .12 + (i - 1.5) * .04, -.2, .02)], [.018, .012], 4)
                tube("bone2", [(x * .12 + (i - 1.5) * .04, -.2, .02), (x * .12 + (i - 1.5) * .042, -.24, .006)], [.01, .001], 4)
            on("toes." + s)
        tube("ratskin", [(0, .14, .95), (.02, .3, .78), (.1, .48, .5), (.24, .66, .24), (.44, .78, .07), (.62, .74, .05), (.72, .6, .06)], [.055, .05, .042, .034, .026, .016, .004], 7, None, .003)
        belt("leather", .97, .235, .225, .05, "gold", 14)
        for i in range(3):   # a tax of purses
            ball("bark2", .045, T(-.17 + i * .05, -.2 - .02 * i, .92 - .02 * (i % 2)), 1, (1, .9, 1.15), .004)
        on("hips")
        rag("wine2", [(-.1, .99), (.1, .99), (.12, .72), (.04, .62), (-.02, .7), (-.11, .6)], -.25, -.235)
        on(drape(.6))
    body("rat_king", out, 601, make, gain=1.4)


def crypt_warden(out):
    """The Crypt Warden: a drowned gaoler, his head shut in a barred lantern of a helm, grave slabs for plate, every key of
    the crypt on his chest, a coffin lid on his back."""
    def make():
        H = T(0, 0, 1.63)
        skull(T(0, .01, 1.67), "pallor", .34, True, 1)
        for x in (-1, 1):
            ball("glow", .032, T(x * .056, -.12, 1.862), 1)
        for z, r in ((.01, .16), (.17, .178), (.33, .162)):
            band("iron", r, r * 1.05, 1.63 + z, .035, 12, -.005)
        for i in range(10):   # the bars
            a = i * TAU / 10 + TAU / 20
            tube("rust" if i % 3 == 0 else "iron", [(.162 * cos(a), -.005 + .17 * sin(a), 1.64), (.182 * cos(a), -.005 + .19 * sin(a), 1.81), (.162 * cos(a), -.005 + .17 * sin(a), 1.98)], .0125, 4)
        rings("iron", [loop(.172, .18, 1.985, 10, -.005), loop(.13, .14, 2.05, 10, -.005), loop(.05, .055, 2.08, 10, -.005), loop(.035, .038, 2.12, 10, -.005)])
        hoop("rust", .034, .009, -.009, .009, T(0, -.005, 2.15), 10)
        on("head")
        skin("iron", [(1.18, .2, .165, .0), (1.32, .235, .185, -.01), (1.46, .235, .175, -.005), (1.56, .18, .14, .005), (1.65, .12, .125, 0)], 12, None, .003)
        prism("stone2", arch(.3, .2, .95, 4), -.245, -.17, T(0, 0, 1.18), .02, .005)   # a slab for a breastplate
        prism("void", [(-.01, .1), (.01, .1), (.01, .22), (.05, .22), (.05, .24), (.01, .24), (.01, .3), (-.01, .3), (-.01, .24), (-.05, .24), (-.05, .22), (-.01, .22)], -.252, -.24, T(0, 0, 1.18), 0)
        for x in (-1, 1):
            _chain([(x * .05, -.255, 1.24), (x * .16, -.21, 1.36), (x * .2, -.1, 1.52), (x * .12, .12, 1.58)], "rust")
        hoop("iron", .085, .012, -.295, -.272, T(0, 0, 1.19), 14)   # the ring of keys
        for i in range(7):
            a = math.radians(200 + i * 23)
            p = Vector((.085 * cos(a), -.285, 1.19 + .085 * sin(a)))
            q = p + Vector((cos(a) * .05, 0, -.13 - .02 * (i % 2)))
            tube("gold" if i in (2, 5) else "rust", [p, q], .009, 4)
            box("gold" if i in (2, 5) else "rust", .038, .01, .034, Matrix.Translation(q + Vector((.014, 0, 0))), 0)
        prism("wood", [(-.17, .0), (.17, .0), (.24, .68), (.13, .86), (-.13, .86), (-.24, .68)], .2, .25, T(0, 0, .98, ry=.12), .014, .004)   # the coffin lid
        prism("rust", [(-.018, .16), (.018, .16), (.018, .5), (.1, .5), (.1, .535), (.018, .535), (.018, .66), (-.018, .66), (-.018, .535), (-.1, .535), (-.1, .5), (-.018, .5)], .248, .262, T(0, 0, .98, ry=.12), 0)
        for z in (1.2, 1.5):
            tube("rust", [(-.2, .19, z), (0, .27, z + .02), (.22, .19, z + .04)], .012, 4)
        on("chest")
        skin("iron", [(.94, .195, .165, .0), (1.06, .19, .16, 0), (1.2, .195, .16, 0)], 14, None, .003, 0, (.005, .005, .005))
        on(trunk)
        skin("shroud2", [(.2, .25, .22, .02), (.5, .235, .205, .012), (.8, .215, .18, .005), (1.0, .195, .165, .0)], 16, None, .005, .16, (.026, .022, .014, .005))
        for i, (x, z) in enumerate(((-.15, .62), (.13, .7), (.02, .5))):   # weed and barnacles
            tube("fir2", [(x, -.19, z + .3), (x + .02, -.225, z + .1), (x - .01, -.235, z - .12)], [.022, .02, .003], 4)
            ball("shroud", .02, T(x + .04, -.21, z + .16), 0)
        on(drape(.7))
        legs("iron", "iron", "rust", .99, 1.15)
        arms("iron", "leather", "bark", 1.25, "iron", "shroud2")
        for x, s in SIDES:
            spaulder("iron", "stone2", x, 3, 1.35)
            for i in range(3):
                tube("rust", [(x * (.2 + i * .06), -.02, 1.69 - i * .02), (x * (.22 + i * .08), -.03, 1.79 - i * .025)], [.02, .002], 4)
            _chain([(x * (.3 + .012 * i), .1, 1.48 - i * .045) for i in range(6)], "rust")
            on("upperarm." + s)
            sleeve("rust", x, [(.66, .078, .08), (.72, .078, .08)], 8)
            _chain([(x * .7, .0, 1.47 - i * .042) for i in range(5)], "rust")
            on("lowerarm." + s)
        belt("rust", .98, .215, .185, .06, "iron")
        hoop("rust", .028, .008, -.01, .01, T(-.22, -.06, .97), 8)
        box("iron", .1, .1, .02, T(-.22, -.08, .93), 0)   # a dead lantern
        ball("glow", .032, T(-.22, -.08, .85), 1, (1, 1, 1.3))
        for x, y in ((-1, -1), (1, -1), (1, 1), (-1, 1)):
            tube("iron", [(-.22 + x * .042, -.08 + y * .042, .935), (-.22 + x * .042, -.08 + y * .042, .785)], .007, 4)
        box("iron", .11, .11, .02, T(-.22, -.08, .77), 0)
        on("hips")
    body("crypt_warden", out, 611, make, gain=1.4, moss=.25)


def ember_knight(out):
    """The Ember Knight: burnt-black plate split by the fire still inside it, a horned helm with a mane of flame, a cloak
    burning at its edge."""
    def seam(pts, r=.011, y=0.0):
        tube("glow", pts, [r * .3] + [r] * (len(pts) - 2) + [r * .3], 4)

    def make():
        H = T(0, .0, 1.645)
        h = skin("soot", [(.0, .105, .125, -.012), (.05, .14, .165, -.02), (.16, .152, .178, -.01), (.27, .145, .165, 0), (.34, .1, .115, .005), (.37, .04, .05, .01)], 12, H, .003)
        cut(h, prism("void", [(-.115, .2), (-.02, .165), (.02, .165), (.115, .2), (.115, .225), (.02, .195), (-.02, .195), (-.115, .225)], -.4, -.1, H, 0, keep=False),
            *[box("void", .014, .2, .085, H @ T(x * .035, -.17, .03), 0, keep=False) for x in (-1, 0, 1)])
        ball("glow", .108, H @ T(0, -.02, .17), 1, (1.05, 1.15, 1.0))   # the fire inside
        for x in (-1, 1):
            tube("iron", [H @ Vector(p) for p in ((x * .13, .0, .24), (x * .23, -.02, .28), (x * .28, -.05, .4), (x * .25, -.07, .52))], [.036, .03, .02, .002], 6)
        prism("iron", [(-.012, .02), (.012, .02), (.02, .3), (0, .4), (-.02, .3)], -.2, -.17, H, .004)
        for i in range(9):   # a mane of flame
            t = i / 8
            y = -.1 + .28 * t
            z = 2.02 - .13 * t * t
            L = .2 * (1 - abs(t - .35)) + rnd.uniform(-.03, .03)
            tube("glow", [(rnd.uniform(-.015, .015), y, z - .02), (rnd.uniform(-.03, .03), y + .05, z + L * .5), (rnd.uniform(-.02, .02), y + .15, z + L)], [.032, .026, .001], 4)
        on("head")
        skin("iron", [(1.5, .19, .15, .01), (1.57, .16, .13, .01), (1.63, .11, .125, .005), (1.67, .1, .115, 0)], 12, None, .003)
        skin("soot", [(1.12, .165, .13, .01), (1.25, .195, .165, -.01), (1.4, .215, .175, -.01), (1.52, .19, .135, .005)], 12, None, .003)
        prism("iron", [(-.012, 1.13), (.012, 1.13), (.03, 1.38), (0, 1.52), (-.03, 1.38)], -.205, -.16, None, .008)
        seam([(-.02, -.186, 1.47), (-.06, -.187, 1.4), (-.045, -.19, 1.33), (-.1, -.176, 1.25)])
        seam([(-.055, -.189, 1.36), (-.12, -.168, 1.37), (-.16, -.14, 1.42)])
        seam([(.05, -.186, 1.44), (.1, -.177, 1.36), (.075, -.18, 1.29), (.11, -.162, 1.2)])
        seam([(.09, -.18, 1.35), (.16, -.14, 1.32)])
        on("chest")
        skin("soot", [(.94, .172, .14, .01), (1.04, .165, .138, .01), (1.16, .165, .135, .01)], 14, None, .002, 0, (.004, .004, .004))
        on(trunk)
        cape("ink", .4, .2, .16, 1.52, .36, .15, .22, 13, .035, 6)
        for i in range(13):   # its edge still alight
            x = -.38 + i * .063
            y = .36 - .5 * .4 * abs(x / .4) ** 3 * .5
            tube("glow", [(x, y, .3 + rnd.uniform(-.03, .1)), (x + rnd.uniform(-.02, .02), y + .012, .2)], [.013, .002], 3)
        on(hang)
        for i, (x, w) in enumerate(((-.12, .1), (0, .12), (.12, .1))):   # a skirt of plates
            for k in range(3):
                prism("soot" if k % 2 else "iron", [(x - w / 2, .72 + k * .09), (x + w / 2, .72 + k * .09), (x + w * .42, .84 + k * .09), (x - w * .42, .84 + k * .09)], -.2 + .012 * k + abs(x) * .35, -.17 + .012 * k + abs(x) * .35, None, .006)
        seam([(-.06, -.17, .97), (-.055, -.19, .86), (-.065, -.195, .76)])
        seam([(.06, -.17, .97), (.065, -.19, .84), (.055, -.195, .74)])
        rag("wine2", [(-.15, 1.0), (.15, 1.0), (.17, .5), (.08, .4), (0, .52), (-.09, .38), (-.16, .5)], .15, .166)
        on(drape(.6))
        legs("soot", "soot", "iron", .99, 1.1)
        for x, s in SIDES:
            prism("iron", [(-.055, .44), (.055, .44), (.065, .53), (0, .68), (-.065, .53)], -.11, -.05, T(x * .115), .01)
            seam([(x * .115 - .03, -.085, .92), (x * .115 + .02, -.1, .8), (x * .115 - .01, -.095, .7)])
            on("upperleg." + s)
            prism("iron", [(-.02, .14), (.02, .14), (.05, .42), (-.05, .42)], -.088, -.05, T(x * .115), .008)
            seam([(x * .115 + .025, -.092, .38), (x * .115 + .045, -.07, .28), (x * .115 + .035, -.065, .18)], .008)
            on("lowerleg." + s)
        arms("soot", "iron", "soot", 1.15, "iron")
        for x, s in SIDES:
            spaulder("soot", "iron", x, 3, 1.3, True)
            seam([(x * .2, -.1, 1.66), (x * .27, -.13, 1.62), (x * .33, -.13, 1.57)], .009)
            on("upperarm." + s)
            ball("iron", .064, T(x * .52, .012, 1.54), 1, (1, 1.15, 1.15))
            seam([(x * .57, -.055, 1.57), (x * .65, -.066, 1.545), (x * .75, -.05, 1.555)], .008)
            tube("iron", [(x * .54, .06, 1.55), (x * .5, .17, 1.6)], [.026, .002], 5)
            on("lowerarm." + s)
        belt("iron", .99, .186, .155, .06, "iron")
        skull(T(0, -.17, .97), "soot", .1, False, 1)
        on("hips")
    body("ember_knight", out, 621, make, gain=1.45, scars=.2)


def bishop(out):
    """The Bishop of Teeth: a mitre that is a mouth, vestments sewn with teeth, a jaw hung open to the breastbone."""
    def teeth(p, q, n, L, r=.012, d=(0, 0, -1), col="bone"):
        p, q, d = Vector(p), Vector(q), Vector(d)
        for i in range(n):
            c = p.lerp(q, i / (n - 1))
            tube(col, [c, c + d * L * (1 if i % 2 else .75)], [r, .0015], 4)

    def make():
        o = face("pallor", "bone2", T(0, -.022, 0), True, 1.0)
        prism("void", [(-.055, 1.72), (.055, 1.72), (.05, 1.6), (0, 1.57), (-.05, 1.6)], -.165, -.1, None, 0)
        prism("pallor", [(-.06, 1.6), (.06, 1.6), (.045, 1.54), (0, 1.52), (-.045, 1.54)], -.16, -.08, None, .012)   # the jaw, let down
        teeth((-.045, -.166, 1.725), (.045, -.166, 1.725), 7, .035, .008)
        teeth((-.045, -.16, 1.595), (.045, -.16, 1.595), 7, .035, .008, (0, 0, 1))
        for x in (-1, 1):
            tube("maw", [(x * .058, -.15, 1.72), (x * .062, -.145, 1.6)], [.01, .008], 4)
        # the mitre: two high leaves parted like lips, teeth along both
        for y, k in ((-.13, 1), (.1, -1)):
            M = T(0, y, 1.9, rx=.13 * k)
            prism("leaf", [(-.14, 0), (.14, 0), (.165, .2), (.09, .4), (0, .52), (-.09, .4), (-.165, .2)], -.02, .02, M, .008, .003)
            prism("gold", [(-.022, .03), (.022, .03), (.022, .4), (-.022, .4)], -.03 * k - .004, -.03 * k + .004, M, 0)
            for x in (-1, 1):
                P = [M @ Vector((x * q, 0, z)) for q, z in ((.165, .2), (.09, .4), (0, .52))]
                for a, b in ((P[0], P[1]), (P[1], P[2])):
                    teeth(a, b, 5, .075, .015, (-x * .35, .9 * k, .25))
        band("gold", .15, .155, 1.895, .05, 14, -.012)
        prism("maw", [(-.09, 1.94), (.09, 1.94), (.1, 2.12), (0, 2.3), (-.1, 2.12)], -.03, .0, None, .01)
        for x in (-1, 1):   # lappets
            rag("gold", [(x * .05, 1.94), (x * .1, 1.94), (x * .12, 1.62), (x * .06, 1.6)], .13, .145)
        on("head")
        robe("leaf", "gold", .3, .28, .165, .19)
        for x in (-1, 1):   # the stole, tooth by tooth
            prism("bone2", [(x * .035, 1.54), (x * .1, 1.54), (x * .095, 1.0), (x * .035, 1.0)], -.178, -.15, None, 0)
            for i in range(5):
                teeth((x * .043, -.182, 1.5 - i * .1), (x * .09, -.182, 1.5 - i * .1), 3, .055, .011)
            on(trunk)
            prism("bone2", [(x * .035, 1.02), (x * .1, 1.02), (x * .13, .32), (x * .05, .3)], -.262, -.21, None, 0)
            for i in range(6):
                teeth((x * (.046 + .003 * i), -.268, .92 - i * .1), (x * (.096 + .005 * i), -.268, .92 - i * .1), 3, .06, .012)
            on(drape(.8))
        # the cope: a stiff mantle, its edge a row of long teeth
        skin("leaf2", [(1.14, .3, .22, .02), (1.3, .285, .205, .015), (1.45, .255, .18, .01), (1.56, .19, .14, .01), (1.62, .12, .115, .01)], 16, None, .004, 0, (.012, .012, .008, .003))
        band("gold", .305, .224, 1.125, .035, 16, .02, .012)
        for i in range(24):
            a = i * TAU / 24
            tube("bone", [(.3 * cos(a), .02 + .222 * sin(a), 1.13), (.31 * cos(a), .02 + .23 * sin(a), 1.13 - (.09 if i % 2 else .06))], [.017, .002], 4)
        box("gold", .12, .03, .08, T(0, -.2, 1.46, rx=-.1), .01)
        ball("glow", .024, T(0, -.218, 1.5), 1, (1.3, .7, 1))
        on("chest")
        sleeves("leaf", "gold", "pallor", "pallor", wide=1.1, fat=1.0)
        belt("gold", 1.0, .182, .15, .045, None)
        for i in range(9):   # a rosary of molars
            ball("bone", .02, T(-.15 - .004 * i, -.13 - .012 * i, .98 - i * .045), 0, (1, .8, 1.2), .003)
        prism("gold", [(-.012, 0), (.012, 0), (.012, .08), (.045, .08), (.045, .105), (.012, .105), (.012, .15), (-.012, .15), (-.012, .105), (-.045, .105), (-.045, .08), (-.012, .08)], -.01, .01, T(-.185, -.25, .44), 0)
        on("hips")
        shoes("bark")
    body("bishop", out, 631, make, gain=1.45)


def orchard_mother(out):
    """The Orchard Mother: a woman grafted into her own tree, bare boughs for a crown with rusted fruit on them, a gown of
    roots, a hollow in the trunk where a heart was."""
    def bough(p, d, L, r, k=0):
        p, d = Vector(p), Vector(d).normalized()
        q = p + d * L * .5 + Vector((rnd.uniform(-.03, .03), rnd.uniform(-.03, .03), .02))
        e = q + (d + Vector((rnd.uniform(-.35, .35), rnd.uniform(-.3, .3), .35))).normalized() * L * .5
        tube("bark" if k % 2 else "bark2", [p, q, e], [r, r * .66, r * (.4 if k < 2 else .1)], 5, None, .003)
        if k < 2:
            for s in (-1, 1):
                bough(e if s > 0 else q, d + Vector((s * rnd.uniform(.4, .9), rnd.uniform(-.5, .5), rnd.uniform(-.1, .5))), L * .66, r * .45, k + 1)
        return e

    def fruit(p, L=.07):
        p = Vector(p)
        tube("bark2", [p, p - Vector((0, 0, L))], .005, 3)
        ball("glow", .032, Matrix.Translation(p - Vector((0, 0, L + .025))), 1, (1, 1, 1.15), .003)
        ball("rust", .017, Matrix.Translation(p - Vector((0, 0, L - .004))), 0)

    def make():
        o = skin("bark2", [(1.62, .05, .055, 0), (1.68, .078, .095, -.03), (1.76, .1, .12, -.02), (1.84, .115, .13, 0), (1.92, .11, .12, .01), (1.97, .07, .08, .01)], 9, None, .006)
        cut(o, *[ball("void", .038, T(x * .046, -.14, 1.81), 1, (.9, .9, 1.35), keep=False) for x in (-1, 1)],
            ball("void", .034, T(0, -.145, 1.7), 1, (.8, 1, 1.5), keep=False))
        for x in (-1, 1):
            ball("glow", .017, T(x * .046, -.116, 1.812), 1)
            tube("fir2", [(x * .07, .02, 1.95), (x * .13, -.02, 1.8), (x * .14, -.03, 1.6), (x * .12, -.05, 1.42)], [.03, .034, .026, .003], 5, None, .006)   # hair of moss
            tube("fir2", [(x * .06, .07, 1.95), (x * .1, .13, 1.75), (x * .08, .15, 1.45)], [.04, .044, .004], 5, None, .006)
        for i, (x, y, dx, dy) in enumerate(((-.07, 0, -.9, .1), (.07, 0, .9, .0), (-.03, .03, -.35, .5), (.04, .02, .3, -.3), (0, .05, .1, .8))):
            bough((x, y, 1.93), (dx, dy, 1.0 + .3 * (i > 1)), .3, .036)
        for p in ((-.26, -.02, 2.07), (.27, .02, 2.05), (-.13, -.08, 2.2), (.16, -.1, 2.2), (.3, .1, 2.16), (-.31, .1, 2.18)):
            fruit(p, .05)
        on("head")
        skin("bark2", [(1.0, .125, .1, .015), (1.12, .105, .085, .015), (1.26, .15, .12, .0), (1.4, .175, .14, -.01), (1.52, .15, .105, .01), (1.6, .07, .07, .01), (1.68, .055, .06, .005)], 10, None, .007)
        for i in range(9):   # the grain, standing out in cords
            a = math.radians(-150 + i * 37)
            tube("bark", [(.12 * cos(a), .01 + .095 * sin(a), 1.02), (.125 * cos(a + .2), .01 + .1 * sin(a + .2), 1.17), (.175 * cos(a + .1), .14 * sin(a + .1), 1.36), (.12 * cos(a), .01 + .095 * sin(a), 1.55)], [.016, .02, .022, .006], 4, None, .004)
        ball("void", .062, T(.02, -.13, 1.39), 1, (.8, .45, 1.45))   # the hollow
        tube("bark", [T(.02, -.15, 1.39) @ Vector((.062 * cos(i * TAU / 9), .01 * sin(i * 2), .1 * sin(i * TAU / 9))) for i in range(10)], .019, 5, None, .004)
        ball("glow", .026, T(.02, -.158, 1.38), 1, (1, .7, 1.3))
        on(trunk)
        for i in range(12):   # a mantle of dead leaves and thorn
            a = math.radians(-50 + i * 25.5)
            p = Vector((.2 * cos(a), .01 + .145 * sin(a), 1.52))
            prism("leaf" if i % 3 else "grass2", [(-.03, .04), (.03, .04), (.045, -.05), (0, -.15), (-.045, -.05)], -.006, .006, Matrix.Translation(p) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z') @ Matrix.Rotation(-.5, 4, 'X'), 0, .006)
            if i % 2:
                tube("bark", [p, p + Vector((cos(a) * .1, sin(a) * .1, .1))], [.016, .001], 4)
        on("chest")
        skin("bark", [(.12, .19, .18, .02), (.4, .19, .175, .015), (.75, .165, .14, .01), (1.02, .13, .105, .012)], 12, None, .012, .05, (.02, .02, .014, .004))
        for i in range(17):   # the gown of roots
            a = i * TAU / 17 + rnd.uniform(-.1, .1)
            c, s = cos(a), sin(a)
            L = rnd.uniform(.0, .1)
            tube("bark2" if i % 3 else "bark", [(.12 * c, .01 + .1 * s, 1.03), (.175 * c, .01 + .155 * s, .78), (.2 * cos(a + .15), .015 + .19 * sin(a + .15), .4), (.26 * c, .02 + .25 * s, .1), ((.36 + L) * cos(a + .1), .02 + (.34 + L) * sin(a + .1), .015)], [.026, .034, .036, .032, .004], 5, None, .006)
        for i in range(5):
            a = -1.9 + i * .3
            fruit((.2 * cos(a), .19 * sin(a) - .02, .75 - .13 * (i % 2)), .04)
        on(drape(.6))
        for x, s in SIDES:
            sleeve("bark2", x, [(.16, .062, .066), (.28, .05, .054), (.42, .04, .042), (.54, .042, .044)], 7, .006)
            tube("bark", [(x * .18, -.04, 1.56), (x * .34, -.045, 1.555), (x * .53, -.03, 1.57)], [.022, .018, .01], 4)
            bough((x * .24, .03, 1.58), (x * .4, .5, 1), .2, .022, 1)
            on("upperarm." + s)
            sleeve("bark2", x, [(.5, .042, .044), (.62, .044, .046), (.8, .03, .03)], 7, .006)
            tube("bark", [(x * .52, .03, 1.57), (x * .66, .045, 1.56), (x * .8, .02, 1.55)], [.012, .02, .006], 4)
            for i in range(3):   # moss hanging from the arm
                tube("fir2", [(x * (.56 + i * .08), 0, 1.51), (x * (.565 + i * .08), .0, 1.36 + .04 * (i % 2))], [.022, .002], 4)
            on("lowerarm." + s)
            sleeve("bark2", x, [(.77, .03, .028), (.86, .034, .028)], 6)
            on("wrist." + s)
            for i in range(4):   # long twig fingers, half closed
                y = (i - 1.5) * .028
                tube("bark" if i % 2 else "bark2", [(x * .85, y, 1.54), (x * .95, y * 1.4, 1.52), (x * 1.0, y * 1.6, 1.44), (x * .98, y * 1.7, 1.33)], [.016, .014, .011, .001], 4)
            tube("bark", [(x * .85, -.04, 1.52), (x * .9, -.085, 1.48), (x * .92, -.09, 1.4)], [.015, .012, .001], 4)
            on("hand." + s)
            for i in range(3):
                tube("bark", [(x * .115, -.02, .07), (x * .115 + (i - 1) * .05, -.13, .035), (x * .115 + (i - 1) * .09, -.22, .008)], [.034, .024, .002], 4)
            on("foot." + s)
    body("orchard_mother", out, 641, make, gain=1.3)


def pale_sovereign(out):
    """The Pale Sovereign: a king laid out in white and never buried, a crown too tall for a living neck, an ermine mantle,
    his own effigy's stillness."""
    def make():
        face("shroud", "bone", T(0, -.022, 0), True, 1.0)
        for x in (-1, 1):   # long hair, gone to thread
            for i in range(4):
                a = math.radians(20 + i * 42) if x > 0 else math.radians(160 - i * 42)
                tube("pale" if i % 2 else "bone", [(.1 * cos(a), .02 + .1 * sin(a), 1.9), (.15 * cos(a), .03 + .13 * sin(a), 1.75), (.16 * cos(a), .04 + .14 * sin(a), 1.5 - .05 * (i % 2))], [.034, .034, .003], 5, None, .004)
        tube("pale", [(-.05, -.12, 1.69), (0, -.155, 1.65), (.0, -.17, 1.5), (0, -.16, 1.34)], [.014, .036, .026, .003], 5)
        band("gold", .135, .15, 1.9, .05, 16, 0)
        for i in range(12):   # the crown
            a = i * TAU / 12 - math.pi / 2
            h = .42 if i == 0 else (.32 if i % 2 == 0 else .19)
            M = Matrix.Translation((.136 * cos(a), .151 * sin(a), 1.93)) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z') @ Matrix.Rotation(-.07, 4, 'X')
            prism("gold" if i % 2 == 0 else "bone", [(-.024, 0), (.024, 0), (.012, h * .3), (.02, h * .36), (.007, h * .44), (0, h), (-.007, h * .44), (-.02, h * .36), (-.012, h * .3)], -.009, .009, M, 0)
            if i % 2 == 0:
                ball("glow", .013, M @ T(0, -.014, -.005), 0, (1, .7, 1.2))
        on("head")
        robe("plaster", "gold", .3, .29, .16, .185, fold=.03, back=.03, n=18)
        rag("gold", [(-.045, 1.04), (.045, 1.04), (.08, .14), (.0, .08), (-.08, .14)], -.285, -.272)
        rag("wine", [(-.028, 1.02), (.028, 1.02), (.055, .2), (.0, .15), (-.055, .2)], -.292, -.284)
        on(drape(.8))
        prism("gold", [(-.03, 1.56), (.03, 1.56), (.035, 1.02), (-.035, 1.02)], -.172, -.14, None, 0)
        for i in range(5):
            ball("wine", .014, T(0, -.176, 1.08 + i * .09), 0)
        on(trunk)
        # the mantle, ermine at its edges
        skin("wine", [(1.26, .275, .2, .02), (1.42, .265, .185, .015), (1.54, .2, .145, .01), (1.62, .12, .115, .01)], 16, None, .004, 0, (.012, .01, .005))
        skin("page", [(1.22, .285, .208, .02), (1.3, .287, .21, .02)], 16, None, .006, 0, (.012, .012))
        skin("page", [(1.5, .225, .165, .012), (1.57, .2, .15, .012), (1.64, .125, .125, .01), (1.67, .11, .12, .01)], 14, None, .006)
        for i in range(16):
            a = i * TAU / 16 + .1
            prism("ink", [(-.009, .025), (.009, .025), (0, -.035)], -.004, .004, Matrix.Translation((.297 * cos(a), .02 + .22 * sin(a), 1.26)) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z'), 0)
        _chain([(-.16, -.16, 1.53), (-.09, -.2, 1.44), (0, -.215, 1.4), (.09, -.2, 1.44), (.16, -.16, 1.53)], "gold")
        skull(T(0, -.215, 1.31), "gold", .085, False, 1)
        on("chest")
        cape("wine", .5, .24, .03, 1.5, .5, .17, .02, 15, .045, 7)
        cape("page", .51, .49, .02, .12, .515, .48, .02, 15, .045, 1)
        on(hang)
        sleeves("plaster", "gold", "shroud", "bone", wide=1.15, fat=1.0)
        belt("gold", 1.0, .178, .148, .05, "gold")
        on("hips")
        shoes("gold")
    body("pale_sovereign", out, 651, make, gain=1.01)


def gate_hound(out):
    """The Gate Hound: three throats on one neck, the bars of Hell's gate still through its shoulders."""
    P = Vector((0, -.42, .98))
    turn = lambda x: Matrix.Translation(P + Vector((x * .06, .06, -.05))) @ Matrix.Rotation(x * .62, 4, 'Z') @ Matrix.Rotation(.16, 4, 'X') @ Matrix.Scale(.92, 4) @ Matrix.Translation(-P)
    hound(out, "gate_hound", 605, (turn(-1), turn(1)))


# ---------------------------------------------------------------- those who come to the walls

def _hat(col, band_col, M, h=.3, w=.33, r=.125, lean=.03, n=14):
    """A tall hat with a broad, hard brim."""
    rings(col, [[M @ Vector(((q + .012 * math.cos(2 * i * TAU / n)) * cos(i * TAU / n), (q * .95) * sin(i * TAU / n), z + .035 * abs(cos(i * TAU / n)) ** 2)) for i in range(n)] for q, z in ((r, -.012), (w, .0), (w, .016), (r, .02))])
    rings(col, [[M @ Vector((q * cos(i * TAU / n), lean * z / h + q * 1.03 * sin(i * TAU / n), z)) for i in range(n)] for q, z in ((r, 0), (r * .92, h * .5), (r * .82, h * .96), (r * .6, h))])
    rings(band_col, [[M @ Vector(((r + .006) * cos(i * TAU / n), (r + .006) * 1.03 * sin(i * TAU / n), z)) for i in range(n)] for z in (.022, .07)])
    box("steel", .05, .02, .05, M @ T(0, -r * 1.04 - .008, .022), .008)


def _coat(col, trim, open_=True, w=.25, z0=.28):
    """A long coat, buttoned high, its skirts split in front."""
    skin(col, [(.98, .172, .138, .01), (1.12, .165, .13, .01), (1.3, .19, .15, 0), (1.46, .2, .148, .005), (1.56, .15, .11, .01), (1.63, .09, .095, .01)], 14, None, .003, 0, (.004, .003, .002))
    for i in range(6):
        for x in ((-1, 1) if trim else (1,)):
            ball("steel" if trim is None else trim, .013, T(x * .045, -.142 - .012 * (i in (2, 3, 4)), 1.06 + i * .075), 0)
    on(trunk)
    for x in (-1, 1):
        n = 9
        R = []
        for k in range(5):
            t = k / 4
            z = z0 + (1.03 - z0) * t
            a0, a1 = -math.pi / 2 + .12 + .22 * (1 - t), math.pi / 2 + .05
            q, d = w + (.178 - w) * t, (w - .02) + (.145 - w + .02) * t
            R.append([(x * (q + (.012 * (1 - t) if i % 2 else 0)) * cos(a0 + (a1 - a0) * i / (n - 1)), .015 + d * sin(a0 + (a1 - a0) * i / (n - 1)), z) for i in range(n)])
        bodies.sheet(col, R, .014, .05)
        on(drape(.7))


def _collar(col, h=.15, w=.17):
    n = 9
    R = [[(q * cos(a), .015 + q * .85 * sin(a), z) for i in range(n) for a in (math.radians(-50 + i * 280 / (n - 1)),)] for q, z in ((w * .72, 1.56), (w, 1.56 + h))]
    bodies.sheet(col, R, .014)


def _cross(col, M, s=1.0, y=.012):
    prism(col, [(-.02 * s, 0), (.02 * s, 0), (.014 * s, .19 * s), (.085 * s, .185 * s), (.085 * s, .225 * s), (.014 * s, .22 * s), (.02 * s, .3 * s), (-.02 * s, .3 * s), (-.014 * s, .22 * s), (-.085 * s, .225 * s), (-.085 * s, .185 * s), (-.014 * s, .19 * s)], -y, y, M, 0)


def inquisitor_captain(out):
    """The Inquisitor Captain: a kettle-hatted soldier of the Inquisition, white tabard, a banner of sentence on his back."""
    def make():
        face("pallor", "bone2", T(0, -.022, 0), True, .3)
        skin("iron", [(1.58, .11, .125, 0), (1.66, .135, .152, .0), (1.78, .132, .15, .02), (1.86, .125, .14, .03)], 12, None, .002, 0, ())
        cutface = parts[-1]
        cut(cutface, prism("void", [(-.085, 1.67), (.085, 1.67), (.095, 1.9), (-.095, 1.9)], -.6, -.06, None, 0, keep=False))
        rings("steel", [loop(.128, .14, 1.875, 14, .0), loop(.235, .25, 1.845, 14, .0), loop(.235, .25, 1.86, 14, .0), loop(.132, .145, 1.91, 14, .0), loop(.12, .13, 1.99, 14, .0), loop(.06, .065, 2.04, 14, .0)])
        prism("steel", [(-.012, 0), (.012, 0), (.012, .15), (-.012, .15)], -.15, .15, T(0, 0, 1.9), .004)
        tube("wine", [(0, .0, 2.03), (0, .06, 2.17), (0, .2, 2.18), (.0, .3, 2.05)], [.02, .045, .04, .003], 6, None, .008)
        on("head")
        skin("steel", [(1.14, .165, .135, .01), (1.27, .19, .16, -.005), (1.4, .205, .168, -.005), (1.53, .18, .13, .005), (1.6, .11, .11, .01)], 12, None, .002)
        on("chest")
        skin("iron", [(.94, .172, .138, .01), (1.05, .165, .135, .01), (1.18, .165, .132, .01)], 14, None, .002, 0, (.004, .004, .004))
        for y0, y1 in ((-.186, -.15), (.146, .166)):
            prism("page", [(-.13, 1.5), (.13, 1.5), (.125, 1.0), (-.125, 1.0)], y0, y1, None, 0, .003)
        _cross("wine", T(0, -.192, 1.1), 1.25)
        on(trunk)
        rag("page", [(-.12, 1.02), (.12, 1.02), (.16, .5), (.1, .44), (.0, .5), (-.1, .42), (-.16, .5)], -.192, -.176)
        rag("wine", [(-.14, .6), (.14, .6), (.15, .55), (-.15, .55)], -.198, -.19)
        rag("page", [(-.13, 1.02), (.13, 1.02), (.17, .5), (.05, .44), (-.06, .5), (-.17, .45)], .155, .171)
        skin("iron", [(.7, .2, .16, .01), (.86, .19, .148, .01), (1.0, .172, .138, .01)], 14, None, .003, .02, (.008, .006, .003))
        on(drape(.65))
        legs("iron", "steel", "iron", .99, 1.08)
        arms("iron", "steel", "iron", 1.08, "steel")
        for x, s in SIDES:
            spaulder("steel", "iron", x, 3, 1.12)
            on("upperarm." + s)
        tube("wood", [(.06, .2, 1.0), (.08, .24, 2.62)], [.02, .018], 6)   # the banner
        tube("wood", [(-.14, .245, 2.52), (.3, .245, 2.52)], .014, 5)
        bodies.sheet("page", [[(.08 + (i / 5 - .5) * .36, .262 + .015 * (i % 2), z) for i in range(6)] for z in (1.86, 2.1, 2.3, 2.51)], .012, .08)
        _cross("wine", T(.08, .242, 2.08), 1.2, .008)
        for x in (-1, 1):
            strap("leather", 1.36, .212, .172, x * .16, .045)
        on("chest")
        belt("leather", .99, .19, .155, .055, "steel")
        for i in range(3):   # rolled warrants
            tube("page", [(-.2, -.05 + i * .045, 1.0), (-.215, -.05 + i * .045, .82)], .02, 6)
        on("hips")
    body("inquisitor_captain", out, 661, make, gain=1.3)


def witchfinder(out):
    """The Witchfinder General: a tall black hat, a long black coat, a leather half-mask, stakes and a trial-book chained on."""
    def make():
        face("pallor", "bone2", T(0, -.022, 0), True, .7)
        prism("leather", [(-.095, 1.79), (0, 1.77), (.095, 1.79), (.1, 1.7), (.06, 1.62), (-.06, 1.62), (-.1, 1.7)], -.19, -.12, None, .014)
        for x in (-1, 1):
            for i in range(3):
                ball("void", .009, T(x * (.02 + .02 * i), -.192, 1.7 + .012 * i), 0)
            tube("pale", [(x * .1, .0, 1.88), (x * .125, .02, 1.74), (x * .13, .02, 1.58)], [.034, .036, .003], 5, None, .003)
        tube("pale", [(0, .1, 1.88), (0, .14, 1.74), (0, .15, 1.52)], [.06, .055, .004], 6, None, .003)
        _hat("black", "leather", T(0, .005, 1.865, rx=-.06), .34, .27, .128)
        on("head")
        _coat("black", "gold", True, .27, .16)
        legs("ink", "leather", "bark", .99, 1.0)
        arms("black", "leather", "bark", 1.05, "leather")
        _collar("black", .2, .19)
        skin("ink", [(1.38, .25, .18, .012), (1.5, .235, .165, .01), (1.58, .16, .125, .01)], 14, None, .003, .02, (.01, .008, .003))
        prism("page", [(-.05, 1.59), (.05, 1.59), (.07, 1.44), (0, 1.4), (-.07, 1.44)], -.2, -.17, None, .006)
        strap("leather", 1.32, .218, .172, .16, .07)
        for i in range(5):   # stakes across the chest
            M = T(-.13 + i * .062, -.195 - .012 * (i in (1, 2, 3)), 1.4 - i * .055, ry=.35)
            tube("wood", [M @ Vector((0, 0, -.06)), M @ Vector((0, 0, .1)), M @ Vector((0, 0, .15))], [.013, .015, .001], 5)
        on("chest")
        cape("black", .36, .22, .2, 1.52, .34, .16, .1, 11, .03, 6)
        on(hang)
        belt("leather", 1.0, .186, .152, .06, "gold")
        M = T(.215, -.03, .74, ry=-.06)
        box("leaf", .07, .17, .22, M, .012)
        box("page", .05, .16, .2, M @ T(0, -.014, .01), 0)
        _chain([(.19, -.02, 1.02), (.205, -.025, .985), (.21, -.03, .955)], "iron")
        tube("rust", [(-.2, -.06, 1.0), (-.215, -.08, .7)], .012, 5)   # a branding iron
        _cross("rust", T(-.215, -.08, .6), .35)
        on("hips")
    body("witchfinder", out, 671, make, gain=1.6)


def saint_of_pyres(out):
    """The Saint of Pyres: burnt at the stake and still tied to it, the stake on her back like a cross, a halo of nails,
    faggots alight about the hem."""
    def make():
        face("inset", "soot", T(0, -.022, 0), True, 1.0)
        tube("glow", [(-.09, -.1, 1.76), (-.06, -.14, 1.73), (-.065, -.13, 1.68)], [.002, .007, .002], 4)
        tube("glow", [(.07, -.13, 1.77), (.04, -.15, 1.71), (.05, -.12, 1.66)], [.002, .006, .002], 4)
        for i in range(9):   # what is left of her hair, alight at the ends
            a = math.radians(-10 + i * 25)
            tube("soot", [(.1 * cos(a), .02 + .1 * sin(a), 1.93), (.15 * cos(a), .04 + .14 * sin(a), 1.84), (.15 * cos(a), .06 + .15 * sin(a), 1.68 + .05 * (i % 3))], [.03, .03, .012], 4, None, .004)
            tube("glow", [(.15 * cos(a), .06 + .15 * sin(a), 1.7 + .05 * (i % 3)), (.155 * cos(a), .065 + .15 * sin(a), 1.62 + .05 * (i % 3))], [.013, .001], 4)
        prism("pallor", [(-.1, 1.86), (.1, 1.86), (.095, 1.77), (-.095, 1.77)], -.165, -.1, None, .01)   # blindfold, burning through
        for x in (-1, 1):
            ball("glow", .026, T(x * .048, -.165, 1.812), 1, (1.2, .5, .8))
            tube("ink", [(x * .06, .06, 1.92), (x * .1, .11, 1.8), (x * .11, .1, 1.62)], [.04, .04, .003], 5, None, .005)
        hoop("gold", .23, .014, .095, .115, T(0, 0, 1.86), 22)
        for i in range(15):
            a = math.radians(-30 + i * 240 / 14)
            tube("rust", [(.23 * cos(a), .105, 1.86 + .23 * sin(a)), (.33 * cos(a), .105, 1.86 + .33 * sin(a))], [.012, .002], 4)
        on("head")
        robe("shroud", None, .26, .24, .145, .17, .06, .14, .024)
        skin("soot", [(.05, .265, .245, .025), (.2, .255, .232, .022), (.34, .235, .21, .02)], 16, None, .006, .1, (.024, .023, .02))   # charred to the knee
        on(drape(.8))
        for z in (1.12, 1.2, 1.36, 1.43):   # the ropes
            band("string", .19 + .02 * (z > 1.3), .155, z, .03, 14, .012)
        for i in range(5):
            tube("ink", [(-.1 + i * .05, -.155, 1.02 + .02 * (i % 2)), (-.09 + i * .045, -.17, 1.3 - .05 * (i % 2))], [.012, .001], 4)
        on(trunk)
        tube("beam", [(0, .2, .45), (.01, .2, 1.3), (0, .2, 2.2)], [.055, .052, .045], 7, None, .006)
        tube("beam", [(-.48, .2, 1.5), (0, .2, 1.53), (.46, .2, 1.5)], [.036, .042, .036], 6, None, .005)
        for x in (-1, 1):
            for i in range(3):
                q = x * (.26 + i * .09)
                tube("glow", [(q, .2, 1.53), (q + .012, .2, 1.6 + .03 * i), (q, .21, 1.68 + .02 * (i % 2))], [.022, .018, .001], 4)
        tube("glow", [(0, .2, 2.18), (.02, .2, 2.32), (0, .22, 2.46)], [.036, .03, .001], 5)
        on("chest")
        for i in range(12):   # the faggots at her feet, carried with her
            a = i * TAU / 12
            c, s = cos(a), sin(a)
            tube("bark" if i % 2 else "beam", [(.24 * c, .02 + .22 * s, .1), (.33 * cos(a + .25), .02 + .31 * sin(a + .25), .34 + .05 * (i % 3))], [.024, .02], 5, None, .003)
            if i % 2:
                tube("glow", [(.3 * c, .02 + .28 * s, .16), (.31 * c + .01, .02 + .29 * s, .3), (.28 * c, .02 + .26 * s, .44)], [.034, .028, .001], 4)
        on("hips")
        for x, s in SIDES:
            sleeve("shroud", x, [(.17, .07, .074), (.3, .066, .072, .006), (.44, .064, .078, .014)], 9, .004, .03)
            sleeve("inset", x, [(.4, .038, .04), (.54, .036, .038)], 7)
            on("upperarm." + s)
            sleeve("inset", x, [(.5, .036, .038), (.62, .04, .042), (.8, .028, .028)], 7, .003)
            tube("glow", [(x * .56, -.036, 1.55), (x * .64, -.042, 1.535), (x * .74, -.034, 1.55)], [.002, .007, .002], 4)
            sleeve("string", x, [(.7, .046, .046), (.76, .044, .044)], 7)
            on("lowerarm." + s)
            sleeve("inset", x, [(.77, .028, .026), (.85, .032, .026)], 6)
            on("wrist." + s)
            hand(x, "inset", "soot", 1.0)
            on("hand." + s)
        shoes("soot")
    body("saint_of_pyres", out, 681, make, gain=1.45)


def grand_inquisitor(out):
    """The Grand Inquisitor: a dead man's face in gold under a broad red cardinal's hat hung with tassels, a golden
    breastplate over red robes, a wheel of judgement on his back, seals and ribbons."""
    def make():
        o = skin("wine", [(1.6, .12, .125, .0), (1.68, .128, .135, .01), (1.8, .132, .14, .02), (1.9, .125, .135, .02), (1.97, .08, .09, .02)], 12, None, .003)
        cut(o, prism("void", [(-.09, 1.66), (.09, 1.66), (.095, 1.9), (-.095, 1.9)], -.6, -.05, None, 0, keep=False))
        m = skin("gold", [(1.655, .05, .05, -.05), (1.7, .072, .085, -.055), (1.77, .092, .1, -.05), (1.85, .098, .1, -.045), (1.91, .092, .09, -.04)], 12, None, .001)   # the mask
        cut(m, *[prism("void", [(x * .018, 1.808), (x * .072, 1.822), (x * .068, 1.798), (x * .022, 1.79)], -.6, -.08, None, 0, keep=False) for x in (-1, 1)],
            prism("void", [(-.03, 1.712), (.03, 1.712), (.02, 1.7), (-.02, 1.7)], -.6, -.1, None, 0, keep=False))
        prism("gold", [(-.01, 1.82), (.01, 1.82), (.022, 1.742), (-.022, 1.742)], -.178, -.13, None, .006)
        for x in (-1, 1):
            ball("glow", .022, T(x * .045, -.118, 1.806), 1)
            tube("rust", [(x * .05, -.15, 1.785), (x * .055, -.146, 1.72), (x * .05, -.13, 1.68)], [.005, .007, .001], 4)   # it weeps
        n = 18
        rings("wine", [[Vector((q * cos(i * TAU / n), .0 + q * sin(i * TAU / n), z + .02 * cos(4 * i * TAU / n))) for i in range(n)] for q, z in ((.12, 1.9), (.36, 1.925), (.36, 1.945), (.14, 1.955), (.13, 2.03), (.09, 2.07), (.02, 2.085))], None, 0, .002)
        hoop("gold", .36, .008, -.012, .012, T(0, 0, 1.935, rx=math.pi / 2), 18)
        band("gold", .143, .143, 1.955, .025, 14, 0)
        for x in (-1, 1):   # tassels
            for k, (y, L) in enumerate(((-.02, .26), (.05, .34))):
                tube("gold", [(x * .33, y, 1.93), (x * (.31 - .02 * k), y, 1.93 - L)], .007, 4)
                tube("wine", [(x * (.31 - .02 * k), y, 1.935 - L), (x * (.31 - .02 * k), y, 1.9 - L), (x * (.31 - .02 * k), y, 1.8 - L)], [.012, .022, .028], 6)
        on("head")
        robe("wine", "gold", .3, .28, .17, .2, n=18)
        c = skin("gold", [(1.13, .172, .138, .01), (1.26, .2, .168, -.005), (1.4, .215, .175, -.005), (1.53, .18, .135, .005)], 12, None, .002)
        skull(T(0, -.18, 1.32), "gold", .13, False, 1)
        for x in (-1, 1):
            tube("gold", [(x * .06, -.18, 1.38), (x * .14, -.17, 1.45), (x * .19, -.1, 1.5)], [.012, .01, .004], 4)
        W = T(0, .235, 1.56)   # the wheel
        hoop("wood", .42, .03, -.03, .03, W, 24)
        hoop("iron", .455, .008, -.034, .034, W, 24)
        ball("iron", .06, W, 1, (1, .8, 1))
        for i in range(8):
            a = i * TAU / 8 + .2
            tube("wood", [W @ Vector((.05 * cos(a), 0, .05 * sin(a))), W @ Vector((.4 * cos(a), 0, .4 * sin(a)))], [.022, .017], 5)
            tube("rust", [W @ Vector((.45 * cos(a + .39), 0, .45 * sin(a + .39))), W @ Vector((.56 * cos(a + .39), 0, .56 * sin(a + .39)))], [.018, .002], 4)
        on("chest")
        rag("page", [(-.055, 1.02), (.055, 1.02), (.09, .2), (0, .14), (-.09, .2)], -.282, -.268)
        for i in range(8):   # the sentence, line by line
            box("ink", .09 + .006 * i, .006, .012, T(0, -.284, .92 - i * .08), 0)
        for x in (-1, 1):
            for i in range(2):
                q = x * (.13 + i * .055)
                rag("page", [(q - .018, .98), (q + .018, .98), (q + .022, .66 - .08 * i), (q - .02, .62 - .08 * i)], -.225 + i * .03, -.215 + i * .03)
                ball("wine", .026, T(q, -.232 + i * .03, .96), 1, (1, .5, 1))
        on(drape(.8))
        sleeves("wine", "gold", "iron", "steel", "iron", 1.1, 1.4)
        for x, s in SIDES:
            spaulder("gold", "steel", x, 3, 1.25)
            on("upperarm." + s)
        belt("leather", 1.0, .19, .156, .055, "gold")
        for i in range(3):
            tube("iron", [(.17 + i * .014, -.1 + i * .02, 1.0), (.185 + i * .016, -.115 + i * .024, .86 - .02 * i)], .009, 4)
        on("hips")
        shoes("iron")
    body("grand_inquisitor", out, 691, make, gain=1.35)


# ---------------------------------------------------------------- the Hell Tower

def _wings(col, bonec, mem, root, top, tips, r=.034, bone_="chest", torn=.72, sides=(-1, 1)):
    """A pair of spread wings held to one bone: an arm to `top`, fingers to the tips, skin between."""
    for x in sides:
        f = lambda p: Vector((x * p[0], p[1], p[2]))
        a, t, P = f(root), f(top), [f(p) for p in tips]
        tube(col, [a, a.lerp(t, .5) + Vector((x * .03, .02, .02)), t], [r, r * .85, r * .75], 5)
        tube(bonec, [t, t + Vector((x * .03, .0, .14))], [r * .7, .002], 4)
        for q in P:
            tube(col, [t, t.lerp(q, .5) + Vector((x * .03, .02, .05)), q], [r * .6, r * .42, .003], 4)
        for u, v in zip(P, P[1:]):
            m = t.lerp((u + v) / 2, torn)
            q = [t, t.lerp(u, .97), m, t.lerp(v, .97)]
            rings(mem, [q, [p + Vector((0, .01, 0)) for p in q]])
        q = [a, t, t.lerp(P[-1], .92), a + Vector((0, 0, -.2))]
        rings(mem, [q, [p + Vector((0, .01, 0)) for p in q]])
    if bone_:
        on(bone_)


def _bare(col, x, s, claw=None, fat=1.3, k=1.0):
    """A bare arm and its hand."""
    sleeve(col, x, [(.17, .075 * k, .085 * k), (.26, .08 * k, .085 * k), (.38, .064 * k, .068 * k), (.5, .05 * k, .052 * k), (.54, .05 * k, .052 * k)], 8, .003)
    on("upperarm." + s)
    sleeve(col, x, [(.5, .05 * k, .052 * k), (.6, .06 * k, .062 * k), (.72, .043 * k, .044 * k), (.8, .034 * k, .034 * k)], 8, .003)
    on("lowerarm." + s)
    sleeve(col, x, [(.77, .034, .032), (.85, .038, .03)], 6)
    on("wrist." + s)
    hand(x, col, col, fat)
    if claw:
        for i in range(4):
            tube(claw, [(x * .895, (i - 1.5) * .024, 1.44), (x * .862, (i - 1.5) * .024, 1.415)], [.012, .002], 4)
    on("hand." + s)


def _ram(col, col2, M, r=.05, turns=((.09, -.01, .27), (.18, .03, .37), (.28, .07, .32), (.3, .03, .19), (.24, -.06, .13), (.22, -.14, .19))):
    for x in (-1, 1):
        P = [M @ Vector((x * p[0], p[1], p[2])) for p in turns]
        n = len(P)
        tube(col, P, [r * (1 - .8 * (i / (n - 1)) ** 1.4) if i < n - 1 else .003 for i in range(n)], 7, None, .002)
        for k in range(n - 2):
            q = r * (1 - .8 * ((k + .5) / (n - 1)) ** 1.4) * 1.04
            tube(col2, [P[k].lerp(P[k + 1], .45), P[k].lerp(P[k + 1], .55)], [q, q], 7)


def cinder_matron(out):
    """The Cinder Matron: Hell's nurse, an apron over a gown burning up from its hem, a cap of ash, hair of live flame, a
    swaddled coal at her breast."""
    def make():
        face("devil", "devil2", T(0, -.022, 0), True, .6)
        for i in range(13):   # hair of flame
            a = math.radians(-22 + i * 224 / 12)
            c = Vector((.11 * cos(a), .02 + .11 * sin(a), 1.91))
            L = rnd.uniform(.16, .28)
            tube("glow", [c, c + Vector((cos(a) * .05, sin(a) * .05, L * .5)), c + Vector((cos(a) * .02, .03 + sin(a) * .02, L))], [.036, .034, .001], 5, None, .006)
        skin("shroud", [(1.86, .125, .14, .005), (1.92, .145, .155, .005), (2.0, .13, .14, .02), (2.05, .07, .08, .03)], 12, None, .004, 0, (0, .01, .008))
        prism("maw", [(-.022, 0), (.022, 0), (.03, .03), (.012, .055), (.004, .1), (-.012, .06), (-.03, .035)], -.008, .008, T(0, -.165, 1.915), 0)
        for x in (-1, 1):
            tube("devil2", [(x * .08, -.08, 1.97), (x * .12, -.1, 2.08), (x * .1, -.13, 2.17)], [.026, .018, .002], 5)
        on("head")
        robe("soot", None, .31, .29, .15, .185, n=18)
        for i in range(18):   # the hem, burning upward
            a = i * TAU / 18 + rnd.uniform(-.08, .08)
            h = rnd.uniform(.14, .42)
            tube("glow", [(.315 * cos(a), .025 + .295 * sin(a), .05), (.295 * cos(a), .025 + .275 * sin(a), .05 + h * .5), (.262 * cos(a), .02 + .245 * sin(a), .05 + h)], [.028, .018, .001], 4, None, .004)
        for i in range(8):   # cracks climbing the gown
            a = i * TAU / 8 + .3
            tube("glow", [(.262 * cos(a), .02 + .24 * sin(a), .4), (.24 * cos(a + .1), .018 + .22 * sin(a + .1), .55), (.222 * cos(a - .05), .015 + .2 * sin(a - .05), .7)], [.002, .009, .001], 4)
        prism("shroud", [(-.12, 1.02), (.12, 1.02), (.17, .42), (.09, .34), (0, .4), (-.1, .3), (-.17, .42)], -.265, -.225, T(0, 0, 0), 0, .004)
        prism("maw", [(-.06, .8), (.03, .84), (.07, .68), (-.01, .55), (-.08, .64)], -.272, -.26, None, 0, .006)
        on(drape(.8))
        prism("shroud", [(-.1, 1.44), (.1, 1.44), (.13, 1.02), (-.13, 1.02)], -.168, -.135, None, 0, .003)
        for x in (-1, 1):
            tube("shroud", [(x * .09, -.155, 1.43), (x * .13, -.08, 1.58), (x * .1, .1, 1.58)], .018, 4)
        on(trunk)
        ball("shroud2", .085, T(.02, -.215, 1.3, ry=.5), 1, (.8, .75, 1.35), .004)   # what she nurses
        ball("glow", .042, T(-.012, -.262, 1.35), 1)
        for k in range(3):
            tube("shroud", [(-.05 + k * .03, -.26, 1.26 + k * .03), (.05 + k * .03, -.27, 1.23 + k * .03)], .012, 4)
        on("chest")
        sleeves("soot", "shroud", "devil", "devil2", "devil", .9, 1.1)
        belt("leather", 1.0, .172, .142, .045, "iron")
        for i in range(4):   # her instruments
            tube("steel" if i % 2 else "rust", [(.13 + i * .022, -.12 + i * .025, 1.0), (.15 + i * .026, -.135 + i * .03, .82 - .02 * (i % 2))], [.008, .011], 4)
        on("hips")
        shoes("ink")
    body("cinder_matron", out, 721, make, gain=1.4)


def iron_inquisitor(out):
    """The Iron Inquisitor: an iron maiden that walks, its doors ajar on spikes and something still inside, a bell-shaped
    skirt of plates, a serene cast face."""
    def make():
        m = skin("iron", [(1.62, .08, .09, .0), (1.68, .105, .12, -.01), (1.77, .125, .14, -.008), (1.88, .125, .138, .0), (1.96, .085, .095, .008), (2.0, .03, .035, .01)], 12, None, .001)
        cut(m, *[prism("void", [(x * .02, 1.812), (x * .075, 1.818), (x * .07, 1.8), (x * .025, 1.8)], -.6, -.1, None, 0, keep=False) for x in (-1, 1)])
        prism("iron", [(-.012, 1.84), (.012, 1.84), (.022, 1.755), (-.022, 1.755)], -.17, -.12, None, .006)
        prism("void", [(-.035, 1.716), (0, 1.722), (.035, 1.716), (0, 1.706)], -.137, -.1, None, 0)
        for x in (-1, 1):
            ball("glow", .017, T(x * .048, -.118, 1.808), 1)
            tube("rust", [(x * .05, -.142, 1.795), (x * .055, -.14, 1.73), (x * .052, -.12, 1.66)], [.005, .007, .001], 4)
        skin("steel", [(1.6, .13, .13, .02), (1.75, .15, .15, .03), (1.9, .15, .155, .03), (2.0, .1, .11, .03), (2.04, .03, .03, .03)], 12, None, .002)
        cut(parts[-1], prism("void", [(-.1, 1.5), (.1, 1.5), (.11, 1.88), (0, 1.97), (-.11, 1.88)], -.6, -.02, None, 0, keep=False))
        for i in range(9):
            a = math.radians(-20 + i * 27.5)
            tube("rust", [(.12 * cos(a), .03 + .12 * sin(a), 1.98), (.17 * cos(a), .03 + .17 * sin(a), 2.12)], [.014, .002], 4)
        on("head")
        skin("void", [(1.0, .16, .1, .03), (1.2, .165, .12, .02), (1.45, .17, .12, .02), (1.56, .13, .1, .02)], 12, None)
        skin("iron", [(1.0, .2, .165, .02), (1.2, .21, .175, .015), (1.42, .235, .18, .01), (1.55, .19, .14, .01), (1.64, .1, .1, .005)], 14, None, .002)
        cut(parts[-1], prism("void", [(-.1, .9), (.1, .9), (.115, 1.4), (0, 1.52), (-.115, 1.4)], -.6, -.0, None, 0, keep=False))
        for x in (-1, 1):   # the doors
            M = T(x * .118, -.16, 1.02, rz=x * -.95)
            prism("steel", [(0, .0), (x * .12, .0), (x * .125, .36), (0, .48)] if x > 0 else [(0, .0), (x * .12, .0), (x * .125, .36), (0, .48)], -.014, .014, M @ T(-x * .0), .006)
            for i in range(4):
                for k in range(2):
                    p = M @ Vector((x * (.035 + k * .05), 0, .06 + i * .1))
                    tube("rust", [p, p + (M.to_3x3() @ Vector((0, 1, 0))).normalized() * .07], [.012, .001], 4)
            for z in (.06, .3):
                tube("rust", [M @ Vector((-x * .01, -.02, z)), M @ Vector((x * .1, -.02, z))], .011, 4)
        for i in range(5):   # ribs and hands of who is in there
            tube("bone2", [(-.07, -.07, 1.1 + i * .06), (0, -.1, 1.115 + i * .06), (.07, -.07, 1.1 + i * .06)], .012, 4)
        ball("glow", .03, T(0, -.06, 1.42), 1, (1.6, .6, .6))
        on(trunk)
        n = 12
        for k, (z0, z1, w0, w1) in enumerate(((.7, 1.03, .25, .19), (.38, .74, .295, .235), (.06, .42, .33, .275))):   # the bell of plates
            for i in range(n):
                a = i * TAU / n + (k % 2) * TAU / n / 2
                M = Matrix.Translation((0, .02, 0)) @ Matrix.Rotation(a, 4, 'Z')
                q = math.tan(math.pi / n) * 1.08
                rings("iron" if (i + k) % 3 else "steel", [[M @ Vector((x * w * q, -w * .96 - d, z)) for x, d in ((-1, 0), (1, 0), (1, .016), (-1, .016))] for z, w in ((z0, w0), (z1, w1))], None, .004)
                if i % 2 == 0:
                    ball("rust", .013, M @ T(0, -(w0 * .96 + .018), z0 + .05), 0)
        on(drape(.55))
        arms("iron", "iron", "steel", 1.1, "steel")
        for x, s in SIDES:
            spaulder("iron", "steel", x, 3, 1.2)
            for i in range(3):
                tube("rust", [(x * (.2 + i * .06), .0, 1.67 - i * .015), (x * (.22 + i * .08), .0, 1.77 - i * .02)], [.015, .001], 4)
            on("upperarm." + s)
            _chain([(x * .7, .0, 1.48 - i * .04) for i in range(6)], "rust")
            on("lowerarm." + s)
        for x, y in ((-.2, .0), (.2, .02)):
            tube("page", [(x, y - .06, 1.0), (x * 1.12, y - .08, .8)], .022, 6)
        on("hips")
    body("iron_inquisitor", out, 731, make, gain=1.5, scars=.2)


def bone_cantor(out):
    """The Bone Cantor: a choirmaster who carries the organ, pipes of long bone fanned from the spine, a ruff of singing
    skulls, a tall choir stall of a collar."""
    def make():
        bones()
        skin("gold", [(1.93, .135, .15, .015), (1.97, .14, .155, .015), (1.985, .12, .13, .015)], 12, None, .002)
        for i in range(5):   # neumes nailed round the brow
            a = math.radians(-150 + i * 30)
            tube("gold", [(.14 * cos(a), .015 + .155 * sin(a), 1.96), (.15 * cos(a), .015 + .165 * sin(a), 2.06 + .04 * (i % 2))], [.011, .002], 4)
        on("head")
        skin("leaf", [(1.0, .165, .13, .01), (1.14, .155, .125, .01), (1.3, .19, .155, 0), (1.45, .2, .15, .005), (1.54, .15, .115, .01)], 14, None, .003, 0, (.008, .006, .005))
        for x in (-1, 1):
            prism("page", [(x * .03, 1.5), (x * .1, 1.5), (x * .11, 1.02), (x * .03, 1.02)], -.172, -.145, None, 0)
            for i in range(6):
                box("ink", .05, .006, .008, T(x * .066, -.176, 1.08 + i * .065), 0)
                ball("ink", .009, T(x * (.05 + .012 * (i % 3)), -.178, 1.095 + i * .065), 0, (1, .5, 1))
        on(trunk)
        n = 11
        for i in range(n):   # the organ
            t = (i - (n - 1) / 2) / ((n - 1) / 2)
            L = .95 - .4 * abs(t) ** 1.3 + .04 * (i % 2)
            a = t * .72
            b = Vector((t * .16, .17, 1.2 + .06 * abs(t)))
            d = Vector((sin(a), .14, cos(a))).normalized()
            e = b + d * L
            r = .034 - .008 * abs(t)
            tube("bone" if i % 2 else "bone2", [b, b + d * L * .12, b + d * L * .16, b + d * L * .9, e], [r * .5, r, r * .8, r * .85, r * 1.15], 6, None, .002)
            ball("void", r * .82, Matrix.Translation(e), 1, (1, 1, .4))
            prism("void", [(-r * .5, 0), (r * .5, 0), (0, r * 1.6)], -r * 1.05, -r * .4, Matrix.Translation(b + d * L * .24) @ Matrix.Rotation(a, 4, 'Y'), 0)
        for z, w in ((1.36, .27), (1.6, .42)):
            tube("gold", [(-w, .24, z - .02), (0, .235, z + .06), (w, .24, z - .02)], .017, 5)
        for i in range(7):   # the choir at his neck
            a = math.radians(-168 + i * 26)
            skull(T(.22 * cos(a), .02 + .17 * sin(a), 1.5 - .03 * (i % 2), rz=a + math.pi / 2, rx=-.15), "bone", .125, i % 2 == 0, 1)
        on("chest")
        skin("leaf", [(.05, .29, .27, .03), (.14, .28, .262, .027), (.45, .24, .22, .015), (.8, .2, .17, .01), (1.04, .168, .134, .01)], 16, None, .004, .08, (.03, .028, .022, .014, .005))
        skin("leaf2", [(.4, .265, .24, .018), (.62, .235, .205, .014), (.86, .2, .165, .01), (1.03, .172, .138, .01)], 16, None, .004, .12, (.024, .02, .013, .005))
        on(drape(.8))
        for x, s in SIDES:
            sleeve("leaf", x, [(.17, .08, .085), (.3, .082, .09, .01), (.42, .082, .1, .02), (.55, .08, .11, .03)], 9, .004)
            on("upperarm." + s)
            sleeve("leaf", x, [(.52, .078, .105, .028), (.64, .092, .16, .08), (.75, .106, .23, .15)], 9, .004, .03)
            sleeve("gold", x, [(.72, .106, .212, .133), (.74, .109, .222, .144)], 9)
            on("lowerarm." + s)
        belt("string", 1.01, .184, .148, .035, None)
        tube("gold", [(.13, -.13, 1.0), (.16, -.17, .85), (.15, -.18, .7)], .008, 4)
        rings("gold", [loop(.02, .02, .7, 8, 0), loop(.05, .05, .63, 8, 0), loop(.055, .055, .6, 8, 0)], T(.15, -.18, 0))   # a bell
        on("hips")
    body("bone_cantor", out, 741, make, gain=1.4)


def duke_of_chains(out):
    """The Duke of Chains: a devil of the old blood in a court coat, a cage of hooks about his shoulders, every chain in
    Hell ending in his hands."""
    def make():
        face("devil", "devil2", T(0, -.022, 0), True, .4)
        tube("ink", [(0, -.15, 1.68), (0, -.18, 1.6), (.01, -.17, 1.5)], [.026, .018, .002], 5)
        _ram("bone2", "gold", T(0, 0, 1.66), .044, ((.08, .0, .27), (.14, .05, .42), (.24, .12, .5), (.33, .12, .43), (.34, .04, .33), (.3, -.02, .3)))
        coronet("gold", "gold", .128, 1.9, 8, .1, .0, .16, .02)
        for x in (-1, 1):
            tube("ink", [(x * .08, .06, 1.92), (x * .11, .12, 1.8), (x * .1, .13, 1.6)], [.05, .05, .004], 5, None, .004)
        on("head")
        _coat("wine", "gold", True, .29, .1)
        prism("page", [(-.05, 1.6), (.05, 1.6), (.08, 1.46), (.03, 1.36), (-.04, 1.4), (-.08, 1.46)], -.195, -.165, None, .008, .004)   # a lace fall
        on("chest")
        _collar("wine2", .26, .24)
        for i in range(5):   # the hoops of hooks at his back
            a = math.radians(35 + i * 27.5)
            b = Vector((.12 * cos(a), .17, 1.5 + .1 * sin(a)))
            e = Vector((.52 * cos(a), .3, 1.55 + .56 * sin(a)))
            m = b.lerp(e, .55) + Vector((0, .06, 0))
            tube("iron", [b, m, e], [.024, .02, .014], 5)
            q = e + Vector((cos(a) * .07, -.03, sin(a) * .02))
            tube("steel", [e, q, q + Vector((0, -.06, -.07)), q + Vector((-cos(a) * .06, -.07, -.09))], [.016, .015, .012, .001], 5)
            if i < 4:
                a2 = math.radians(35 + (i + 1) * 27.5)
                e2 = Vector((.52 * cos(a2), .3, 1.55 + .56 * sin(a2)))
                k = 9
                _chain([e.lerp(e2, t / k) - Vector((0, 0, .13 * sin(math.pi * t / k))) for t in range(k + 1)], "iron")
        for x in (-1, 1):
            _chain([(x * .19, -.12, 1.5), (x * .12, -.19, 1.42), (x * .04, -.205, 1.3), (-x * .05, -.19, 1.2), (-x * .13, -.15, 1.12), (-x * .18, -.06, 1.06)], "iron")
        on("chest")
        legs("ink", "leather", "ink", .99, 1.02)
        arms("wine", "leather", "ink", 1.08, "gold")
        for x, s in SIDES:
            spaulder("wine2", "gold", x, 2, 1.25)
            on("upperarm." + s)
            for q in (.6, .66, .72):
                sleeve("iron", x, [(q, .068, .07), (q + .025, .068, .07)], 8)
            _chain([(x * (.72 + .008 * i), .02, 1.47 - i * .045) for i in range(13)], "iron")
            _chain([(x * (.62 + .004 * i), -.02, 1.47 - i * .045) for i in range(9)], "rust")
            tube("steel", [(x * .815, .02, .9), (x * .82, .02, .84), (x * .86, .02, .81), (x * .89, .02, .86)], [.014, .016, .013, .001], 5)
            on("lowerarm." + s)
        belt("leather", 1.0, .19, .156, .06, "gold")
        tube("devil2", [(0, .14, .96), (0, .3, .82), (.05, .46, .55), (.12, .6, .34), (.14, .74, .32)], [.04, .032, .024, .018, .01], 6)
        prism("devil2", [(-.05, 0), (0, .03), (.05, 0), (0, .15)], -.01, .01, T(.14, .73, .31, rx=-1.2), .003)
        on("hips")
    body("duke_of_chains", out, 751, make, gain=1.4)


def pale_executioner(out):
    """The Pale Executioner: a slab of white meat under a black hood with no eyes cut in it, a block's worth of heads at
    the belt, straps, a butcher's apron stiff with use."""
    def make():
        c = cowl("black", T(0, .0, 1.62), .72, "black", w=.25, peak=.02)
        skin("ink", [(1.6, .1, .11, -.0), (1.68, .125, .142, -.015), (1.8, .128, .148, -.012), (1.92, .11, .12, .0)], 10, None, .005)
        for x in (-1, 1):   # light through the weave
            ball("glow", .016, T(x * .05, -.154, 1.82), 1, (1.5, .6, .7))
        for i in range(5):
            tube("string", [(-.04 + i * .02, -.163, 1.7), (-.035 + i * .02, -.16, 1.665)], .005, 4)
        band("string", .125, .14, 1.635, .03, 12, -.005)
        on("head")
        skin("pallor", [(.98, .21, .18, -.01), (1.08, .225, .205, -.03), (1.2, .215, .19, -.025), (1.36, .245, .185, -.005), (1.48, .25, .165, .01), (1.58, .18, .13, .015), (1.66, .1, .1, .01)], 14, None, .004)
        for x in (-1, 1):
            prism("pallor", [(x * .012, 1.5), (x * .18, 1.515), (x * .2, 1.4), (x * .1, 1.34), (x * .012, 1.36)], -.21, -.13, None, .02)
            strap("leather", 1.32, .252, .2, x * .19, .05)
        hoop("iron", .04, .01, -.222, -.202, T(0, 0, 1.32), 12)
        for i in range(5):   # stitched where they once hanged him
            tube("ink", [(-.06 + i * .03, -.115, 1.6 + .01 * (i % 2)), (-.055 + i * .03, -.125, 1.55 + .01 * (i % 2))], .006, 4)
        for i in range(7):
            ball("pallor", .03, T(0, .16 + .012 * sin(i), 1.1 + i * .07), 0)
        on(trunk)
        prism("leather", [(-.15, 1.24), (.15, 1.24), (.18, 1.0), (-.18, 1.0)], -.255, -.2, None, .008, .003)
        on(trunk)
        rag("leather", [(-.18, 1.02), (.18, 1.02), (.21, .4), (.12, .3), (.03, .36), (-.08, .28), (-.21, .38)], -.255, -.235)
        for x, z, k in ((-.06, .78, 1.2), (.08, .6, .9), (-.02, .48, .7)):
            prism("maw", [(-.07 * k, 0), (-.02 * k, .1 * k), (.06 * k, .07 * k), (.05 * k, -.06 * k), (.01 * k, -.16 * k), (-.03 * k, -.07 * k)], -.262, -.25, T(x, 0, z), 0, .004)
        on(drape(.6))
        for x, s in SIDES:
            _bare("pallor", x, s, None, 1.7, 1.45)
            sleeve("leather", x, [(.58, .09, .094), (.6, .096, .1), (.75, .07, .072), (.77, .062, .064)], 8)
            for q in (.63, .71):
                sleeve("iron", x, [(q, .094 - (q - .63) * .15, .098 - (q - .63) * .15), (q + .02, .092 - (q - .63) * .15, .096 - (q - .63) * .15)], 8)
            on("lowerarm." + s)
            for i in range(3):
                tube("maw", [(x * (.24 + i * .035), -.095, 1.58), (x * (.25 + i * .035), -.105, 1.52)], .005, 4)
            on("upperarm." + s)
        legs("beam", "leather", "ink", .99, 1.25)
        belt("leather", .98, .222, .2, .07, "iron", 14)
        for i, (x, y) in enumerate(((-.2, -.13), (.21, -.11), (.24, .04), (-.24, .05))):   # heads, by the hair
            tube("fur2", [(x, y, 1.0), (x * 1.08, y * 1.12, .9)], [.014, .03], 5)
            skull(T(x * 1.1, y * 1.16, .74, rz=[-.9, .9, 1.7, -1.7][i]), "bone" if i % 2 else "pallor", .15, True, 1)
        on("hips")
    body("pale_executioner", out, 761, make, gain=1.35)


def archdevil(out):
    """Archdevil Vael: beautiful once; tall wings folded like a cloak, a crown of six horns, black silk and gold, a brand
    of the Pit burning in the bare chest."""
    def make():
        face("devil", "devil2", T(0, -.022, 0), True, .35)
        for x in (-1, 1):
            for k, (a, b, c, r) in enumerate((((.05, -.07, 1.95), (.07, -.1, 2.12), (.05, -.12, 2.3), .024), ((.09, -.02, 1.95), (.17, -.02, 2.13), (.17, -.04, 2.38), .032), ((.11, .05, 1.92), (.24, .08, 2.02), (.32, .06, 2.2), .028))):
                P = [Vector((x * p[0], p[1], p[2])) for p in (a, b, c)]
                tube("ink", P, [r, r * .75, .002], 6)
                tube("gold", [P[0].lerp(P[1], .3), P[0].lerp(P[1], .42)], [r * 1.0, r * .97], 6)
            tube("ink", [(x * .06, .05, 1.93), (x * .11, .11, 1.8), (x * .13, .1, 1.58), (x * .15, .07, 1.4)], [.05, .055, .045, .003], 5, None, .003)
            prism("devil", [(-.02, 0), (.03, .02), (.11, .14), (.0, .08)], -.008, .008, T(x * .12, .0, 1.77, rz=x * .9), .003)
        tube("ink", [(0, .1, 1.93), (0, .16, 1.75), (0, .17, 1.4)], [.07, .075, .004], 6, None, .003)
        on("head")
        skin("devil", [(1.02, .135, .105, .015), (1.14, .13, .1, .012), (1.28, .17, .13, .0), (1.42, .2, .148, -.003), (1.52, .18, .125, .008), (1.6, .095, .09, .01), (1.67, .06, .065, .01)], 12, None, .003)
        for x in (-1, 1):
            prism("devil", [(x * .012, 1.49), (x * .14, 1.5), (x * .155, 1.4), (x * .07, 1.35), (x * .012, 1.365)], -.172, -.12, None, .015)
        star("glow", 5, .015, .06, -.182, -.172, T(0, 0, 1.4))
        hoop("glow", .062, .006, -.18, -.17, T(0, 0, 1.4), 12)
        for i in range(3):
            tube("glow", [(0, -.17 + .006 * i, 1.33 - i * .07), (.015 * (-1) ** i, -.155 + .008 * i, 1.27 - i * .07)], [.008, .002], 4)
        on(trunk)
        for x in (-1, 1):   # an open robe hung from gold shoulders
            prism("black", [(x * .1, 1.55), (x * .2, 1.55), (x * .23, 1.02), (x * .14, 1.02)], -.165, .13, None, .02)
            tube("gold", [(x * .1, -.17, 1.54), (x * .125, -.175, 1.25), (x * .145, -.17, 1.02)], .012, 4)
        on(trunk)
        _collar("black", .3, .26)
        _wings("devil2", "bone2", "membrane", (.09, .15, 1.46), (.4, .34, 2.1), ((1.0, .5, 1.9), (.98, .52, 1.25), (.78, .48, .7), (.48, .4, .45), (.24, .3, .55)), .04, "chest", .86)
        skin("black", [(.03, .3, .3, .05), (.12, .285, .28, .045), (.45, .235, .215, .025), (.8, .2, .165, .012), (1.04, .17, .135, .01)], 18, None, .004, 0, (.032, .03, .024, .014, .005))
        skin("gold", [(.055, .302, .3, .049), (.095, .295, .292, .047)], 18, None, 0, 0, (.032, .031))
        bodies.sheet("wine", [[(x * w, y, z) for x in (-1, 0, 1)] for z, w, y in ((.1, .085, -.292), (.45, .07, -.225), (.8, .055, -.175), (1.03, .045, -.146))], .02)
        on(drape(.8))
        for x, s in SIDES:
            _bare("devil", x, s, "ink", 1.2, 1.0)
            for q in (.3, .34):
                sleeve("gold", x, [(q, .082, .085), (q + .022, .082, .085)], 8)
            rings("gold", [[Vector((x * q, .13 * f * cos(a), 1.545 + .115 * f * sin(a))) for a in [math.pi * (i / 6 * 1.25 - .125) for i in range(7)]] + [Vector((x * q, 0, 1.53))] for q, f in ((.16, .95), (.26, 1.0), (.31, .8))], None, 0, .002)
            tube("gold", [(x * .26, 0, 1.65), (x * .32, .01, 1.8)], [.026, .002], 5)
            on("upperarm." + s)
            sleeve("gold", x, [(.68, .054, .056), (.74, .05, .052)], 8)
            on("lowerarm." + s)
        belt("gold", 1.0, .184, .15, .055, None)
        ball("glow", .026, T(0, -.155, 1.028), 1, (1.2, .6, 1))
        on("hips")
        shoes("ink")
    body("archdevil", out, 771, make, gain=1.35)


def hollow_seraph(out):
    """The Hollow Seraph: six wings of bone and an open robe with nobody in it, a ring of eyes for a halo, a mask on
    nothing."""
    def make():
        m = skin("page", [(1.66, .04, .045, -.06), (1.71, .072, .075, -.06), (1.79, .092, .09, -.055), (1.87, .095, .09, -.045), (1.94, .06, .055, -.04)], 12, None, .001)
        cut(m, *[prism("void", [(x * .018, 1.81), (x * .072, 1.828), (x * .07, 1.795), (x * .03, 1.785)], -.6, -.08, None, 0, keep=False) for x in (-1, 1)])
        prism("page", [(-.008, 1.83), (.008, 1.83), (.018, 1.755), (-.018, 1.755)], -.165, -.12, None, .005)
        for x in (-1, 1):
            ball("glow", .019, T(x * .045, -.115, 1.807), 1)
            tube("gold", [(x * .045, -.142, 1.785), (x * .05, -.135, 1.7)], [.007, .001], 4)
        tube("gold", [(-.014, -.14, 1.705), (.014, -.14, 1.705)], .006, 4)
        W = T(0, .09, 1.86)
        hoop("gold", .28, .012, -.012, .012, W, 26)
        hoop("gold", .345, .006, -.008, .008, W, 26)
        for i in range(10):   # the eyes
            a = i * TAU / 10 + TAU / 20
            c = W @ Vector((.312 * cos(a), -.004, .312 * sin(a)))
            ball("bone", .032, Matrix.Translation(c), 1, (1, .8, .8))
            ball("glow", .017, Matrix.Translation(c + Vector((0, -.022, 0))), 1)
        star("gold", 20, .35, .5, -.006, .006, W)
        on("head")
        # an empty robe: a shell, open down the front, dark inside
        o = skin("shroud", [(1.0, .165, .13, .01), (1.12, .16, .125, .01), (1.3, .19, .15, 0), (1.45, .195, .145, .005), (1.56, .14, .105, .01), (1.6, .11, .1, .01)], 14, None, .002, 0, (.008, .006, .005))
        cut(o, prism("void", [(-.05, .9), (.05, .9), (.085, 1.3), (.06, 1.7), (-.06, 1.7), (-.085, 1.3)], -.6, -.02, None, 0, keep=False))
        for i in range(5):
            tube("gold", [(-.07, -.13, 1.1 + i * .085), (0, -.17, 1.09 + i * .085), (.07, -.13, 1.1 + i * .085)], [.004, .008, .004], 4)
        ball("glow", .04, T(0, -.02, 1.34), 1, (.7, .7, 1.7))   # a last small light
        on(trunk)
        for k, (root, d, L, n, q0) in enumerate((((.1, .14, 1.52), (.62, .3, 1.0), .98, 8, .2), ((.1, .15, 1.42), (1.0, .32, .18), .92, 8, .12), ((.09, .14, 1.3), (.62, .28, -.8), .72, 7, .05))):
            for x in (-1, 1):   # a wing: an arm, then feathers of bone
                r = Vector((x * root[0], root[1], root[2]))
                v = Vector((x * d[0], d[1], d[2])).normalized()
                e = r + v * L * .62
                up = Vector((0, .05, 1))
                m = r.lerp(e, .55) + up * .07
                tube("bone", [r, m, e], [.034, .028, .018], 6)
                dn = (v.cross(Vector((0, 1, 0))).normalized()) * x
                if dn.z > 0:
                    dn = -dn
                for i in range(n):
                    t = (i + 1) / n
                    p = r.lerp(m, t / .55) if t < .55 else m.lerp(e, (t - .55) / .45)
                    w = (v * (.25 + .75 * t) + dn * (1.05 - .75 * t)).normalized()
                    l = L * (.3 + .32 * t)
                    side = w.cross(Vector((0, 1, 0))).normalized()
                    q = [p - side * .014, p + w * l * .5 - side * .034, p + w * l, p + w * l * .5 + side * .034, p + side * .014]
                    rings("bone" if i % 2 else "pale", [[u + Vector((0, .012 * (i % 2), 0)) for u in q], [u + Vector((0, .012 * (i % 2) + .01, 0)) for u in q]])
        on("chest")
        skin("shroud", [(.16, .24, .22, .03), (.45, .22, .195, .02), (.8, .19, .16, .012), (1.04, .168, .134, .01)], 16, None, .004, .22, (.03, .026, .016, .006))
        for x in (-1, 1):
            prism("gold", [(x * .03, 1.02), (x * .055, 1.02), (x * .085, .36), (x * .05, .34)], -.235, -.15, None, 0)
        on(drape(.7))
        sleeves("shroud", "gold", "bone", "bone2", "void", 1.15, .95)
        belt("gold", 1.0, .182, .148, .03, None)
        on("hips")
    body("hollow_seraph", out, 781, make, gain=0.88)


def abaddon(out):
    """Abaddon, King of Hell: a furnace in black iron, a second mouth grinning across the breastplate, a crown of fire
    between great horns, a train of the damned."""
    def make():
        H = T(0, 0, 1.64)
        o = skin("devil2", [(1.62, .08, .09, .0), (1.68, .105, .14, -.03), (1.76, .115, .15, -.02), (1.84, .13, .148, 0), (1.92, .125, .135, .012), (1.98, .07, .08, .02)], 10, None, .003)
        cut(o, *[ball("void", .04, T(x * .054, -.14, 1.83), 1, (1.2, .9, .6), keep=False) for x in (-1, 1)],
            prism("void", [(-.09, 1.745), (0, 1.72), (.09, 1.745), (.06, 1.68), (0, 1.665), (-.06, 1.68)], -.5, -.1, None, 0, keep=False))
        prism("glow", [(-.075, 1.738), (0, 1.716), (.075, 1.738), (.05, 1.685), (0, 1.672), (-.05, 1.685)], -.112, -.1, None, 0)
        for x in (-1, 1):
            ball("glow", .027, T(x * .056, -.122, 1.83), 1)
            prism("ink", [(x * .008, 1.842), (x * .125, 1.895), (x * .11, 1.925), (x * .01, 1.878)], -.175, -.1, None, .008)
            for i in range(5):
                tube("bone", [(x * (.01 + i * .018), -.152 + .007 * i, 1.73 + .004 * i), (x * (.01 + i * .018), -.157 + .007 * i, 1.697 + .004 * i)], [.009, .002], 4)
            P = [(x * .1, .0, 1.93), (x * .22, .02, 2.0), (x * .36, .0, 2.02), (x * .45, -.06, 2.14), (x * .46, -.12, 2.32), (x * .4, -.16, 2.46)]
            tube("ink", P, [.064, .06, .05, .04, .026, .003], 7, None, .003)
            for k in range(4):
                tube("glow" if k == 3 else "iron", [Vector(P[k]).lerp(Vector(P[k + 1]), .45), Vector(P[k]).lerp(Vector(P[k + 1]), .56)], [.062 - k * .007] * 2, 7)
        band("iron", .125, .14, 1.93, .05, 12, 0)
        for i in range(9):   # a crown of fire
            a = i * TAU / 9 - math.pi / 2
            h = .34 if i == 0 else rnd.uniform(.16, .27)
            c = Vector((.12 * cos(a), .135 * sin(a), 1.96))
            tube("glow", [c, c + Vector((cos(a) * .035, sin(a) * .035, h * .45)), c + Vector((-cos(a) * .02, -sin(a) * .02, h))], [.03, .032, .001], 5, None, .005)
        tube("ink", [(0, -.17, 1.66), (.01, -.2, 1.56), (0, -.19, 1.4)], [.04, .03, .002], 5)
        on("head")
        c = skin("soot", [(1.0, .19, .155, .0), (1.12, .195, .165, -.01), (1.26, .235, .2, -.02), (1.42, .27, .205, -.01), (1.54, .23, .16, .01), (1.63, .13, .12, .01)], 14, None, .003)
        grin = [(-.19, 1.4), (-.1, 1.34), (0, 1.325), (.1, 1.34), (.19, 1.4), (.13, 1.24), (.05, 1.19), (-.05, 1.19), (-.13, 1.24)]
        cut(c, prism("void", grin, -.6, -.13, None, 0, keep=False))
        prism("glow", [(x * .94, 1.3 + (z - 1.3) * .9) for x, z in grin], -.15, -.14, None, 0)
        for i in range(8):
            t = (i - 3.5) / 3.5
            z = 1.33 + .07 * t * t
            y = -.225 + .075 * t * t
            tube("iron", [(t * .175, y, z + .005), (t * .165, y - .005, z - .07 + .01 * abs(t))], [.018, .002], 4)
            tube("iron", [(t * .125, y + .0, 1.2 + .06 * t * t), (t * .12, y - .005, 1.265 + .05 * t * t)], [.016, .002], 4)
        for x in (-1, 1):
            tube("glow", [(x * .05, -.2, 1.5), (x * .12, -.2, 1.46), (x * .19, -.15, 1.49)], [.004, .014, .002], 4)   # its eyes
            tube("iron", [(x * .04, -.205, 1.53), (x * .14, -.2, 1.5), (x * .22, -.13, 1.55)], [.012, .02, .01], 5)
        on(trunk)
        cape("wine2", .52, .25, .02, 1.54, .52, .17, .14, 15, .05, 7)
        for i in range(6):   # faces pressing out of the train
            t = (i % 3 - 1) * .2
            skull(T(t + .06 * (i // 3), .44 - .05 * (i // 3), .3 + .33 * (i // 3) + .04 * (i % 2), rz=math.pi, rx=.25), "wine2", .17, False, 1)
        on(hang)
        legs("soot", "soot", "iron", .99, 1.3)
        arms("soot", "iron", "soot", 1.4, "iron")
        for x, s in SIDES:
            spaulder("soot", "iron", x, 3, 1.6)
            skull(T(x * .27, -.05, 1.62, rz=x * .7), "iron", .24, True, 1)
            for i in range(3):
                tube("iron", [(x * (.22 + i * .07), .06, 1.7 - i * .02), (x * (.26 + i * .1), .1, 1.92 - i * .05)], [.034, .002], 5)
            on("upperarm." + s)
            tube("glow", [(x * .56, -.07, 1.57), (x * .66, -.082, 1.54), (x * .76, -.06, 1.56)], [.003, .012, .002], 4)
            tube("iron", [(x * .54, .07, 1.55), (x * .48, .2, 1.6)], [.034, .002], 5)
            on("lowerarm." + s)
            prism("iron", [(-.06, .44), (.06, .44), (.075, .55), (0, .7), (-.075, .55)], -.13, -.05, T(x * .115), .012)
            on("upperleg." + s)
        for x, w in ((-.13, .12), (0, .14), (.13, .12)):
            for k in range(3):
                prism("soot" if k % 2 else "iron", [(x - w / 2, .66 + k * .1), (x + w / 2, .66 + k * .1), (x + w * .44, .8 + k * .1), (x, .77 + k * .1), (x - w * .44, .8 + k * .1)], -.215 + .012 * k + abs(x) * .35, -.18 + .012 * k + abs(x) * .35, None, .006)
        on(drape(.6))
        belt("iron", .97, .21, .175, .08, None, 14)
        skull(T(0, -.18, .95), "bone", .13, True, 1)
        tube("devil2", [(0, .15, .95), (0, .34, .78), (-.06, .52, .46), (-.16, .68, .22), (-.3, .78, .14)], [.055, .045, .034, .024, .008], 6)
        on("hips")
    body("abaddon", out, 791, make, gain=1.4, scars=.2)


# ---------------------------------------------------------------- what comes out of the Rift

def folded_knight(out):
    """The Folded Knight: a knight creased out of a single page, all flat planes and sharp corners, the writing still on
    him, one corner of the helm turned back like a place kept in a book."""
    def fold(pts, y, d, M=None, col="page", lines=0):
        """A leaf creased down its middle: an outline in x,z whose middle stands out by d."""
        M = M or Matrix()
        for x in (-1, 1):
            half = [(0, z) for z in (max(p[1] for p in pts), min(p[1] for p in pts))]
            P = [Vector((px * x, y + d * (1 - px / max(q[0] for q in pts)) * -1, pz)) for px, pz in pts]
            c0, c1 = Vector((0, y - d, half[0][1])), Vector((0, y - d, half[1][1]))
            L = [c0] + P + [c1]
            rings(col if x > 0 else "plaster", [[M @ p for p in L], [M @ (p + Vector((0, .012, 0))) for p in L]])
            for i in range(lines):
                z = half[1][1] + (half[0][1] - half[1][1]) * (i + 1) / (lines + 1)
                w = max(q[0] for q in pts) * .72
                yy = lambda px: y - d * (1 - px / max(q[0] for q in pts)) - .004
                tube("ink", [M @ Vector((x * .02, yy(.02), z)), M @ Vector((x * w, yy(w), z))], .005, 3)

    def make():
        H = T(0, 0, 1.62)
        rings("page", [[H @ Vector(p) for p in r] for r in ([(0, -.17, .0), (.12, .0, .02), (0, .13, .02), (-.12, .0, .02)], [(0, -.2, .17), (.15, .0, .2), (0, .16, .2), (-.15, .0, .2)], [(0, -.13, .33), (.1, .01, .36), (0, .12, .36), (-.1, .01, .36)], [(0, .0, .46), (.01, .02, .46), (0, .03, .46), (-.01, .02, .46)])])
        for x in (-1, 1):
            prism("void", [(x * .015, .165), (x * .125, .205), (x * .12, .225), (x * .015, .19)], -.012, .006, H @ T(x * .003, -.115, 0, rz=x * .93) @ T(-x * .0, -.012, 0), 0)
            ball("glow", .021, H @ T(x * .062, -.128, .192), 1)
            prism("plaster", [(-.02, 0), (.16, -.05), (.2, -.2), (.05, -.12)], -.006, .006, H @ T(x * .13, .0, .3, rz=x * 1.25), 0)   # cheek leaves, swept back
        for i in range(6):   # a crest of leaves standing like an open book's
            prism("page" if i % 2 else "pale", [(0, 0), (.1, .02), (.2, .2 - .012 * i), (.03, .17)], -.003, .003, H @ T((i - 2.5) * .012, -.02, .4, rz=math.pi / 2, ry=0) @ T(0, 0, 0, rx=(i - 2.5) * .13), 0)
        prism("pale", [(0, .02), (.1, .14), (-.03, .2)], -.008, .008, H @ T(.02, -.09, .3, rx=-.5), 0)   # the turned-down corner
        on("head")
        rings("plaster", [[Vector(p) for p in r] for r in ([(0, -.13, 1.0), (.15, .01, 1.0), (0, .14, 1.0), (-.15, .01, 1.0)], [(0, -.21, 1.36), (.22, .0, 1.38), (0, .16, 1.38), (-.22, .0, 1.38)], [(0, -.12, 1.58), (.16, .01, 1.56), (0, .12, 1.58), (-.16, .01, 1.56)], [(0, -.07, 1.66), (.07, .01, 1.66), (0, .07, 1.66), (-.07, .01, 1.66)])])
        fold([(.17, 1.5), (.2, 1.36), (.09, 1.08)], -.12, .12, None, "page", 7)
        on(trunk)
        n = 13   # a pleated cloak
        R = [[(w * (2 * i / (n - 1) - 1), y + (.05 if i % 2 else -.01), z) for i in range(n)] for z, w, y in ((.18, .4, .36), (.8, .3, .24), (1.5, .17, .13))]
        bodies.sheet("pale", R, .01)
        on(hang)
        for k, (z, w) in enumerate(((.58, .22), (.72, .2), (.86, .18))):   # a skirt of folded leaves
            for i in range(9):
                a = math.radians(-90 + (i - 4) * 40 + 20 * (k % 2))
                M = Matrix.Translation((w * cos(a), .015 + w * .86 * sin(a), z)) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z') @ Matrix.Rotation(-.12, 4, 'X')
                rings("page" if (i + k) % 2 else "plaster", [[M @ Vector(p) for p in ((-.075, .0, .17), (0, -.03, .17), (.075, .0, .17), (.07, 0, .03), (0, -.035, -.05), (-.07, 0, .03))], [M @ Vector(p) for p in ((-.075, .012, .17), (0, -.018, .17), (.075, .012, .17), (.07, .012, .03), (0, -.023, -.05), (-.07, .012, .03))]])
        on(drape(.6))
        for x, s in SIDES:
            for k in range(3):   # paper-fan shoulders
                prism("page" if k % 2 else "plaster", [(x * .16, 1.55), (x * (.3 + k * .03), 1.6 + k * .08), (x * (.42 - k * .03), 1.5 + k * .02), (x * .26, 1.46)], -.12 + k * .06, -.06 + k * .06, None, 0, .003)
            rings("plaster", [[Vector((x * q, c * d, 1.54 + e * d)) for c, e in ((0, 1), (1, 0), (0, -1), (-1, 0))] for q, d in ((.18, .07), (.34, .08), (.53, .055))])
            on("upperarm." + s)
            rings("page", [[Vector((x * q, c * d, 1.54 + e * d)) for c, e in ((0, 1), (1, 0), (0, -1), (-1, 0))] for q, d in ((.5, .05), (.6, .09), (.8, .045))])
            prism("pale", [(x * .5, 1.54), (x * .44, 1.68), (x * .62, 1.6)], -.01, .01, None, 0)
            on("lowerarm." + s)
            sleeve("plaster", x, [(.77, .034, .032), (.85, .038, .03)], 4)
            on("wrist." + s)
            hand(x, "page", "plaster", 1.3)
            on("hand." + s)
            f = lambda z, d, y=0: [Vector((x * .115 + c * d, y + e * d * 1.1, z)) for c, e in ((0, -1), (1, 0), (0, 1), (-1, 0))]
            rings("plaster", [f(.5, .075), f(.72, .1), f(1.0, .1)])
            on("upperleg." + s)
            rings("page", [f(.06, .06, .02), f(.36, .095, .01), f(.56, .075, -.01)])
            prism("pale", [(-.05, .44), (0, .4), (.05, .44), (.03, .58), (0, .66), (-.03, .58)], -.12, -.08, T(x * .115), 0)
            on("lowerleg." + s)
            prism("plaster", [(-.06, 0), (.06, 0), (.03, .1), (-.03, .1)], -.1, .1, T(x * .115), 0)
            on("foot." + s)
            rings("page", [[Vector((x * .118 + a, y, z)) for a, y, z in ((-.055, -.08, 0), (.055, -.08, 0), (.03, -.08, .07), (-.03, -.08, .07))], [Vector((x * .118 + a, -.25, z)) for a, z in ((-.004, 0), (.004, 0), (.004, .012), (-.004, .012))]])
            on("toes." + s)
    body("folded_knight", out, 801, make, gain=0.92, shade=.62, scars=.1, grime=.15)


def mother_of_gates(out):
    """The Mother of Gates: a cathedral door carved as a woman, her body the open arch and what is behind it, stone gates
    for wings, keys for hair."""
    def make():
        o = face("stone", "stone2", T(0, -.02, 0), True, .7)
        rings("stone2", [loop(.125, .14, 1.9, 12, .0), loop(.15, .16, 1.93, 12, .0), loop(.15, .16, 1.97, 12, 0), loop(.12, .13, 1.99, 12, 0)])
        for i in range(7):   # a tower crown, each tooth a small gate
            a = math.radians(-90 + (i - 3) * 38)
            M = Matrix.Translation((.125 * cos(a), .135 * sin(a), 1.97)) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z')
            h = .24 - .03 * abs(i - 3)
            g = prism("stone", arch(.085, h * .55, .95, 3), -.022, .022, M, .004)
            prism("glow" if i == 3 else "void", arch(.045, h * .4, .95, 3), -.027, -.02, M, 0)
        for i in range(8):
            a = math.radians(10 + i * 160 / 7)
            _chain([(.12 * cos(a), .02 + .12 * sin(a), 1.9 - k * .055) for k in range(5)], "rust")
        on("head")
        t = skin("stone", [(1.0, .16, .125, .01), (1.14, .145, .115, .01), (1.3, .19, .155, 0), (1.45, .215, .155, .005), (1.56, .14, .11, .01), (1.66, .06, .065, .01)], 10, None, .006)
        cut(t, prism("void", arch(.19, .22, .95, 4), -.6, -.03, T(0, 0, 1.06), 0, keep=False))
        prism("glow", arch(.18, .21, .95, 4), -.05, -.035, T(0, 0, 1.065), 0)
        P = arch(.23, .24, .95, 5)
        tube("stone2", [(x, -.165, 1.05 + z) for x, z in P[1:] + P[:1]], .025, 5)
        for x in (-1, 1):
            prism("wood", [(0, .0), (x * .1, .0), (x * .1, .22), (x * .02, .36), (0, .36)], -.01, .01, T(x * .115, -.17, 1.06, rz=-x * 1.1) @ T(0, 0, 0), 0)   # its leaves, open
        on(trunk)
        for x in (-1, 1):   # gates for wings: tracery with bars
            M = T(x * .42, .24, 1.0, rz=-x * .45, ry=x * .16)
            a = arch(.56, .72, .95, 5)
            tube("stone", [M @ Vector((q, 0, z)) for q, z in a + a[:1]], .045, 5, None, .003)
            for k in range(4):
                q = -.18 + k * .12
                h = .72 + math.sqrt(max(0, .56 ** 2 * .9 - (abs(q) + .25) ** 2)) * .75
                tube("iron", [M @ Vector((q, 0, .0)), M @ Vector((q, 0, h))], .014, 4)
            for z in (.24, .6):
                tube("rust", [M @ Vector((-.27, 0, z)), M @ Vector((.27, 0, z))], .015, 4)
            tube("stone2", [M @ Vector((0, 0, 1.18)), M @ Vector((0, 0, 1.4))], [.045, .004], 4)
        on("chest")
        n = 12
        for k, (z0, z1, w0, w1) in enumerate(((.5, 1.02, .27, .17), (.0, .52, .34, .27))):   # a skirt of arches
            for i in range(n):
                a = i * TAU / n + TAU / n / 2 * k
                M = Matrix.Translation((0, .02, 0)) @ Matrix.Rotation(a, 4, 'Z') @ Matrix.Translation((0, -w0 * .9, z0)) @ Matrix.Rotation(-(w0 - w1) * .9 / (z1 - z0), 4, 'X')
                h = z1 - z0
                q = w0 * math.tan(math.pi / n) * .98
                prism("stone" if (i + k) % 3 else "stone2", [(-q, 0), (q, 0), (q * w1 / w0, h), (-q * w1 / w0, h)], -.012, .012, M, .004, .003)
                prism("void", arch(q * 1.0, h * .5, .95, 3), -.02, -.01, M @ T(0, 0, .03), 0)
                if k and i % 4 == 0:
                    prism("glow", arch(q * .7, h * .42, .95, 3), -.024, -.018, M @ T(0, 0, .03), 0)
        on(drape(.5))
        for x, s in SIDES:
            sleeve("stone", x, [(.16, .085, .09), (.3, .075, .08), (.42, .062, .066), (.54, .06, .062)], 7, .006)
            on("upperarm." + s)
            sleeve("stone", x, [(.5, .058, .06), (.62, .062, .064), (.8, .04, .04)], 7, .006)
            sleeve("rust", x, [(.68, .062, .064), (.71, .06, .062)], 7)
            on("lowerarm." + s)
            sleeve("stone2", x, [(.77, .036, .034), (.85, .04, .034)], 6)
            on("wrist." + s)
            hand(x, "stone", "stone2", 1.4)
            on("hand." + s)
    body("mother_of_gates", out, 811, make, gain=0.74, moss=.35)


def echo(out):
    """The Echo: one shroud seen three times, each a step late, three hoods sharing a throat."""
    def make():
        for k, (x, y, z, r, s) in enumerate(((0, -.03, 1.63, 0, .74), (-.17, .07, 1.6, .42, .64), (.17, .07, 1.6, -.42, .64), (0, .16, 1.72, 0, .6))):
            M = T(x, y, z, ry=-r * .6, rz=-r)
            cowl("shroud" if k % 2 == 0 else "shroud2", M, s, w=.33, peak=.2)
            for q in (-1, 1):
                ball("glow", .028 if k == 0 else .021, M @ T(q * .072, -.17, .27), 1)
        on("head")
        for k, dz in enumerate((0, .09)):
            skin("shroud" if k else "shroud2", [(1.3 + dz, .24 - k * .02, .18, .012), (1.42 + dz, .25 - k * .03, .175, .01), (1.54 + dz * .5, .18, .14, .01), (1.63, .11, .115, .01)], 12, None, .006, .09, (.016, .012, .005))
        on("chest")
        skin("shroud2", [(1.0, .15, .11, .015), (1.15, .14, .108, .01), (1.32, .178, .138, 0), (1.5, .18, .13, .005)], 12, None, .005, 0, (.01, .008, .006, .004))
        on(trunk)
        for k, (x, y) in enumerate(((0, 0), (-.12, .1), (.12, .1))):
            skin("shroud" if k == 0 else "shroud2", [(.25 + .1 * k, .17, .15, .05 + y, x * 1.6), (.6, .17, .14, .03 + y * .7, x), (.85, .16, .125, .015 + y * .3, x * .4), (1.05, .15, .11, .012)], 12, None, .006, .28, (.03, .024, .016, .006))
        for i in range(14):
            a = i * TAU / 14
            M = Matrix.Translation((.2 * cos(a), .04 + .17 * sin(a), 0)) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z')
            L = rnd.uniform(.1, .42)
            prism("shroud" if i % 2 else "shroud2", [(-.04, .85), (.04, .85), (.045, .5), (.01, .5 - L), (-.045, .42)], -.03, -.018, M, 0, .012)
        on(drape(.5))
        for x, s in SIDES:
            for k, (dy, dz, g) in enumerate(((0, 0, 1), (.13, .07, .85), (.24, .15, .7))):   # the arm, and where it was
                for bone_, rows, col in (("upperarm.", [(.17, .078 * g, .085 * g), (.34, .075 * g, .09 * g, .012), (.55, .07 * g, .1 * g, .025)], "shroud"), ("lowerarm.", [(.52, .068 * g, .097 * g, .023), (.66, .08 * g, .16 * g, .08), (.8 - .06 * k, .085 * g, .24 * g, .16)], "shroud")):
                    n = len(parts)
                    sleeve(col if k == 0 else "shroud2", x, rows, 8, .006, .04 if bone_ == "lowerarm." else 0)
                    if k:
                        for o in parts[n:]:
                            o.data.transform(Matrix.Translation((0, dy, dz)))
                    on(bone_ + s)
            sleeve("bone", x, [(.78, .024, .02), (.85, .03, .022)], 5)
            on("wrist." + s)
            hand(x, "bone", "bone2")
            on("hand." + s)
    body("echo", out, 821, make, gain=1.3, grime=.1)


def brass_saint(out):
    """The Brass Saint: a reliquary statue come down from its niche, a sunburst at its back, six arms, candles burnt down
    along every one, a window in the chest with a finger bone in it."""
    def make():
        face("gold", "rust", T(0, -.022, 0), True, .2)
        for i in range(9):   # cast curls
            a = math.radians(-15 + i * 26)
            ball("gold", .05, T(.1 * cos(a), .02 + .1 * sin(a), 1.93 - .03 * (i % 2)), 1, (1, 1, .8))
            ball("gold", .045, T(.115 * cos(a), .025 + .11 * sin(a), 1.83), 1)
        W = T(0, .11, 1.83)
        star("gold", 28, .22, .5, -.008, .008, W)
        hoop("gold", .23, .02, -.014, .014, W, 24)
        hoop("rust", .3, .008, -.013, .013, W, 24)
        on("head")
        robe("gold", "rust", .29, .27, .16, .19, fold=.03, n=18)
        for x in (-1, 1):
            for i in range(4):   # drapery thrown across
                P = [(-.17 + i * .02, -.05 - i * .02, 1.0 - i * .07), (-.03 + i * .01, -.2 - i * .008, .92 - i * .085), (.15 + i * .01, -.14 - i * .03, .8 - i * .12)]
                if x > 0:
                    tube("gold", P, [.012, .022, .008], 5)
        on(drape(.8))
        box("rust", .17, .06, .2, T(0, -.165, 1.27), .012)   # the reliquary
        box("void", .12, .02, .15, T(0, -.196, 1.295), 0)
        tube("bone", [(0, -.21, 1.31), (0, -.212, 1.37), (.006, -.21, 1.43)], [.014, .01, .013], 5)
        ball("glow", .016, T(0, -.2, 1.3), 1)
        prism("rust", [(-.1, 0), (.1, 0), (0, .09)], -.2, -.14, T(0, 0, 1.47), .006)
        for x in (-1, 1):   # the arms that do not move: lifted, open, holding lights
            for k, (e, h) in enumerate((((.42, .0, 1.86), (.5, -.12, 2.18)), ((.5, .02, 1.3), (.66, -.2, 1.42)))):
                a, e, h = Vector((x * .2, .04, 1.54 - .06 * k)), Vector((x * e[0], e[1], e[2])), Vector((x * h[0], h[1], h[2]))
                tube("gold", [a, a.lerp(e, .5) + Vector((0, 0, .02)), e], [.07, .062, .045], 7)
                tube("gold", [e, e.lerp(h, .35), h], [.046, .048, .028], 7)
                ball("gold", .04, Matrix.Translation(h), 1, (1, .7, 1))
                for q in range(4):
                    tube("gold", [h + Vector(((q - 1.5) * .02, 0, .02)), h + Vector(((q - 1.5) * .032, -.01, .1))], [.013, .008], 4)
                _candle(h.x, h.y - .03, h.z + .06, .1 + .03 * k, None, .02)
                for t in (.35, .75):
                    p = a.lerp(e, t)
                    _candle(p.x, p.y, p.z + .05, .06 + .03 * t, None, .015)
                    tube("page", [p + Vector((0, -.04, .05)), p + Vector((.005, -.06, -.06))], [.014, .003], 4)
        on("chest")
        sleeves("gold", "rust", "gold", "gold", "gold", .9, 1.4)
        for x, s in SIDES:
            for q in (.3, .42):
                _candle(x * q, .0, 1.62, .07, None, .015)
                tube("page", [(x * q, -.05, 1.63), (x * q, -.09, 1.5)], [.014, .002], 4)
            on("upperarm." + s)
        belt("rust", 1.0, .178, .146, .045, "gold")
        on("hips")
        shoes("gold")
    body("brass_saint", out, 831, make, gain=1.45, scars=.22, grime=.45)


def tear(out):
    """The Tear Itself: a slit in the world stood upright, its edges curling like burnt paper, hands from the other side
    holding it open, the pieces it has broken hanging round it."""
    def make():
        def lens(z0, z1, w, y, n=9):
            P = [(w * sin(math.pi * i / n) ** .8 * (1 + .12 * (-1) ** i), z0 + (z1 - z0) * i / n) for i in range(n + 1)]
            return [(x, z) for x, z in P] + [(-x * .92, z) for x, z in reversed(P[1:-1])]
        rows = lens(.12, 2.42, .3, 0, 11)
        for col, k, y0, y1 in (("glow", 1.0, .02, .03), ("void", .84, -.012, .06), ("glow", .3, -.022, -.012)):
            prism(col, [(x * k, 1.27 + (z - 1.27) * (.55 + .45 * k)) for x, z in rows], y0, y1, None, 0)
        for i in range(26):   # the curled edge
            t = (i // 2 + .5) / 13
            x = 1 if i % 2 else -1
            z = .15 + 2.24 * t
            w = .3 * sin(math.pi * t) ** .8
            c = Vector((x * w, .03, z))
            o = Vector((x, -.3, (t - .5) * 1.1)).normalized()
            L = rnd.uniform(.07, .15)
            prism("ink" if i % 3 else "shroud2", [(-.09, 0), (.09, 0), (.05, L), (-.03, L * 1.25)], -.012, .012, Matrix.Translation(c) @ o.to_track_quat('Z', 'Y').to_matrix().to_4x4() @ Matrix.Rotation(math.pi / 2, 4, 'Z'), 0, .006)
        for i in range(4):   # eyes far inside
            ball("glow", .026 - .003 * i, T((-.07, .08, -.03, .05)[i], -.03, (1.62, 1.5, 1.1, .86)[i]), 1, (1, .5, 1.4))
        on("chest")
        for i in range(16):   # broken pieces, hanging
            a = rnd.uniform(0, TAU)
            r = rnd.uniform(.38, .62)
            z = rnd.uniform(.3, 2.3)
            ball("stone2" if i % 3 else "page", rnd.uniform(.03, .075), T(r * cos(a), .1 + r * .5 * sin(a), z, rx=rnd.uniform(0, 3), ry=rnd.uniform(0, 3)), 0, (1, .5, 1.3), .012)
        on("spine")
        for x, s in SIDES:   # the hands holding it
            sleeve("void", x, [(.05, .04, .044), (.3, .045, .048), (.54, .036, .038)], 6, .003)
            on("upperarm." + s)
            sleeve("void", x, [(.5, .036, .038), (.62, .042, .044), (.8, .026, .026)], 6, .003)
            sleeve("glow", x, [(.52, .04, .041), (.535, .04, .041)], 6)
            on("lowerarm." + s)
            sleeve("shroud", x, [(.77, .026, .024), (.86, .032, .026)], 6)
            on("wrist." + s)
            for i in range(5):
                y = (i - 2) * .03
                tube("shroud", [(x * .85, y * .7, 1.54), (x * .98, y * 1.4, 1.53), (x * 1.06, y * 1.8, 1.46), (x * 1.06, y * 1.9, 1.36)], [.015, .014, .011, .001], 4)
            on("hand." + s)
        for k, (x, z, d) in enumerate(((-.2, .7, -1), (.21, .78, 1), (-.17, 2.0, -1), (.16, 2.04, 1), (.24, 1.2, 1))):   # more fingers round the edge
            for i in range(4):
                c = Vector((x, .02, z + i * .035))
                tube("shroud", [c, c + Vector((d * .06, -.05, .0)), c + Vector((d * .02, -.1, -.015))], [.014, .013, .002], 4)
        on("chest")
    body("tear", out, 841, make, gain=1.26, grime=0)


def counting_dead(out):
    """The Counting Dead: the clerks who lost the count, sewn into one: three heads that never agree, an abacus of
    knucklebones for ribs, tallies cut into every inch of skin, a train of ledgers on chains."""
    def tally(M, n=5, col="maw", h=.05):
        for i in range(n - 1):
            tube(col, [M @ Vector((i * .014, 0, 0)), M @ Vector((i * .014 + .002, 0, h))], .0035, 3)
        tube(col, [M @ Vector((-.01, -.001, .008)), M @ Vector((.052, -.001, h - .008))], .0035, 3)

    def make():
        for k, (x, y, r, s, z) in enumerate(((0, -.03, 0, 1.0, 0), (-.17, .03, .5, .84, -.03), (.17, .03, -.5, .84, .02))):
            n = len(parts)
            face("shroud" if k == 0 else "pallor", "bone2", T(0, -.022, 0), True, 1.0)
            for q in range(3 + k):
                tally(T(-.05 + q * .03, -.152 + .012 * abs(q - 1), 1.885, rx=-.1), 4, h=.035)
            tube("ink", [(-.07, -.15, 1.812), (.07, -.15, 1.812)], .004, 3)   # wire spectacles
            for q in (-1, 1):
                hoop("gold", .032, .004, -.176, -.17, T(q * .048, 0, 1.808), 10)
            for q in range(6):
                a = math.radians(10 + q * 32)
                tube("shroud2", [(.1 * cos(a), .02 + .1 * sin(a), 1.91), (.13 * cos(a), .03 + .13 * sin(a), 1.78), (.13 * cos(a), .04 + .13 * sin(a), 1.62)], [.024, .02, .002], 4, None, .004)
            M = T(x, y, z) @ Matrix.Translation((0, 0, 1.66)) @ Matrix.Rotation(-r, 4, 'Z') @ Matrix.Rotation(r * .5, 4, 'Y') @ Matrix.Scale(s, 4) @ Matrix.Translation((0, 0, -1.66))
            for o in parts[n:]:
                o.data.transform(M)
        on("head")
        skin("pallor", [(1.0, .17, .13, .01), (1.12, .155, .12, .01), (1.28, .19, .15, 0), (1.42, .235, .165, .0), (1.54, .23, .14, .01), (1.62, .19, .11, .015), (1.68, .1, .08, .01)], 12, None, .004)
        F = [(-.15, 1.06), (.15, 1.06), (.15, 1.46), (-.15, 1.46)]
        for a, b in zip(F, F[1:] + F[:1]):   # the abacus set in the chest
            tube("wood", [(a[0], -.2, a[1]), (b[0], -.2, b[1])], .019, 5)
        prism("void", F, -.186, -.13, None, 0)
        for i in range(5):
            z = 1.12 + i * .07
            tube("iron", [(-.15, -.202, z), (.15, -.202, z)], .006, 4)
            for q in range(7):
                g = -.125 + q * .032 + (.05 if q >= (3, 5, 2, 4, 6)[i] else 0)
                ball("bone" if q % 4 else "gold", .019, T(g, -.204, z), 0, (.8, 1, 1.1))
        for i in range(5):
            tube("ink", [(-.2 + .4 * (i % 2), -.09, 1.1 + i * .09), (-.17 + .34 * (i % 2), -.13, 1.13 + i * .09)], .007, 4)
        on(trunk)
        skin("bark2", [(.2, .25, .23, .02), (.5, .225, .2, .015), (.8, .195, .16, .01), (1.03, .175, .137, .01)], 16, None, .005, .2, (.026, .022, .012, .004))
        for i in range(7):   # pages pinned to the gown
            a = math.radians(-150 + i * 20)
            z = .5 + .2 * (i % 3)
            M = Matrix.Translation((.225 * cos(a), .015 + .215 * sin(a), z)) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z') @ Matrix.Rotation(-.1, 4, 'X')
            prism("page", [(-.05, 0), (.05, 0), (.052, .14), (-.05, .14)], -.022, -.014, M, 0, .003)
            tally(M @ T(-.03, -.026, .07), 5, "ink")
            tally(M @ T(-.03, -.026, .015), 4, "ink", .035)
        on(drape(.7))
        for i in range(5):   # ledgers dragged behind
            x = (i - 2) * .13
            P = [Vector((x * .8, .14, 1.0)), Vector((x, .26, .72)), Vector((x * 1.2, .36, .42)), Vector((x * 1.4, .46, .2 + .04 * (i % 2)))]
            _chain([P[0].lerp(P[1], .0), P[0].lerp(P[1], .33), P[0].lerp(P[1], .66), P[1], P[1].lerp(P[2], .33), P[1].lerp(P[2], .66), P[2], P[2].lerp(P[3], .5), P[3]], "iron")
            M = Matrix.Translation(P[3] - Vector((0, -.02, .12))) @ Matrix.Rotation(.3 * (i - 2), 4, 'Y') @ Matrix.Rotation(-.25, 4, 'X')
            box("leather" if i % 2 else "leaf", .15, .055, .19, M, .008)
            box("page", .135, .04, .175, M @ T(.012, 0, .008), 0)
        on(hang)
        for x, s in SIDES:
            _bare("pallor", x, s, "ink", 1.1, .8)
            for i in range(4):
                tally(T(x * (.24 + i * .07) - .02, -.066 + .006 * i, 1.53), 5)
            on("upperarm." + s)
            for i in range(3):
                tally(T(x * (.58 + i * .06) - .02, -.052 + .005 * i, 1.52), 5, h=.04)
            on("lowerarm." + s)
        for x, s in SIDES:
            box("pallor", .085, .18, .06, T(x * .115, -.01, 0), .016, .003, .75)
            on("foot." + s)
            box("pallor", .08, .1, .04, T(x * .118, -.13, 0), .014, .003, .8)
            on("toes." + s)
            limb("pallor", x, [(.05, .036, .015), (.3, .05, .015), (.55, .05, 0)], .004)
            on("lowerleg." + s)
        belt("string", 1.01, .18, .142, .035, None)
        tube("bone", [(.17, -.1, 1.02), (.2, -.14, 1.2)], [.012, .002], 4)
        box("ink", .05, .05, .06, T(.17, -.1, .93), .008)
        on("hips")
    body("counting_dead", out, 851, make, gain=1.4)


# ---------------------------------------------------------------- the deep gates

def plague_matriarch(out):
    """The Plague Matriarch: the brood's mother, a rat in a drowned bride's veil, a belly of pups, boils with a light in
    them, censers of sickness at the hip."""
    def make():
        hd = loft("ratskin", [(.13, 1.8, .05, .06), (.06, 1.82, .11, .115), (-.05, 1.82, .122, .12), (-.15, 1.78, .092, .086), (-.26, 1.735, .054, .05), (-.35, 1.71, .032, .03)], 10, None, .005)
        for x in (-1, 1):
            for k, (y, z, r) in enumerate(((-.155, 1.835, .023), (-.11, 1.87, .015), (-.2, 1.8, .012))):   # too many eyes
                ball("glow", r, T(x * (.072 + .012 * (k == 1)), y, z), 1)
            e = T(x * .13, .02, 1.88, rz=x * .35, ry=x * .7)
            ball("ratskin", .085, e, 1, (.95, .2, 1.15))
            ball("maw", .06, e @ T(0, -.014, .004), 1, (.95, .14, 1.15))
            box("bone", .018, .014, .085, T(x * .012, -.345, 1.6), .003, 0, .7)
            for i in range(3):
                tube("bone2", [(x * .03, -.32, 1.71), (x * (.13 + .02 * i), -.3 + .03 * i, 1.75 - .04 * i)], [.004, .001], 3)
        loft("maw", [(-.12, 1.66, .055, .03), (-.22, 1.64, .042, .02), (-.3, 1.635, .022, .012)], 7)
        n = 9   # the veil
        R = [[(w * cos(a), .03 + d * sin(a), z + (.03 if i % 2 else 0)) for i in range(n) for a in (math.radians(-12 + i * 204 / (n - 1)),)] for z, w, d in ((1.2, .3, .3), (1.5, .24, .24), (1.8, .17, .17), (1.96, .1, .1))]
        bodies.sheet("shroud", R, .01, .12)
        for i in range(8):   # a wreath of dead flowers and small skulls
            a = i * TAU / 8 - math.pi / 2
            p = (.115 * cos(a), .0 + .12 * sin(a), 1.95)
            if i % 2:
                skull(Matrix.Translation(p) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z') @ T(0, 0, -.03), "bone", .075, False, 1)
            else:
                for q in range(5):
                    b = q * TAU / 5
                    tube("wine" if q % 2 else "leaf", [p, (p[0] + .05 * cos(b), p[1] + .03 * sin(b), p[2] + .04 + .02 * sin(b * 2))], [.012, .016], 4)
        on("head")
        skin("ratskin", [(.92, .22, .2, -.02), (1.02, .28, .29, -.09), (1.15, .29, .32, -.115), (1.29, .24, .25, -.07), (1.42, .22, .175, -.01), (1.54, .17, .13, .01), (1.65, .09, .1, 0)], 13, None, .008)
        for i in range(9):   # boils
            a = math.radians(-150 + i * 15)
            z = 1.04 + .05 * (i * 7 % 5)
            r = .29 - .5 * abs(z - 1.12) ** 1.5
            ball("glow" if i % 3 == 0 else "maw", .022 + .008 * (i % 2), T(r * cos(a), -.11 + (r + .015) * sin(a), z), 1, (1, .8, 1))
        for x in (-1, 1):
            for i in range(3):
                ball("maw", .016, T(x * (.07 + .012 * i), -.41 + .035 * i + .03 * (i == 0), 1.2 - i * .085), 0)
        for k, (x, z, r) in enumerate(((-.13, 1.3, .4), (.17, 1.18, -.5), (-.22, 1.05, 1.1))):   # pups
            lil_rat(T(x, -.33 + abs(x) * .5, z, rx=1.2, rz=r, s=.8), "ratskin")
        on(trunk)
        skin("shroud2", [(1.32, .25, .2, -.01), (1.44, .24, .175, .0), (1.55, .18, .14, .01), (1.61, .12, .115, .01)], 13, None, .006, .1, (.014, .01, .004))
        lil_rat(T(.24, .02, 1.6, rz=-1.2), "fur2")
        lil_rat(T(-.23, .06, 1.58, rz=1.4), "fur")
        on("chest")
        skin("shroud", [(.05, .37, .36, .05), (.2, .34, .33, .03), (.5, .3, .28, -.01), (.8, .265, .245, -.04), (.98, .24, .22, -.045)], 17, None, .007, .14, (.036, .034, .026, .014, .004))
        skin("wine2", [(.08, .35, .34, .05), (.3, .31, .3, .02), (.5, .29, .27, -.01)], 17, None, .007, .14, (.03, .028, .02))
        on(drape(.7))
        for x, s in SIDES:
            sleeve("shroud", x, [(.17, .085, .095), (.32, .085, .1, .015), (.45, .085, .12, .035)], 9, .005, .04)
            sleeve("ratskin", x, [(.38, .045, .048), (.54, .04, .042)], 7)
            on("upperarm." + s)
            sleeve("ratskin", x, [(.5, .04, .042), (.62, .048, .05), (.8, .03, .03)], 7, .004)
            ball("maw", .024, T(x * .63, -.045, 1.56), 1)
            on("lowerarm." + s)
            sleeve("ratskin", x, [(.77, .03, .028), (.85, .034, .03)], 6)
            on("wrist." + s)
            hand(x, "ratskin", "ratskin", 1.1)
            for i in range(4):
                tube("bone2", [(x * .895, (i - 1.5) * .024, 1.44), (x * .84, (i - 1.5) * .028, 1.4)], [.009, .001], 4)
            on("hand." + s)
        for k in range(3):   # tails
            x = (k - 1) * .5
            tube("ratskin", [(x * .1, .16, .9), (x * .4, .34, .6), (x * .8, .56, .22), (x * 1.1 + .1, .76, .06), (x * .9, .92, .05)], [.05, .042, .032, .02, .003], 6, None, .003)
        for x in (-1, 1):   # censers
            _chain([(x * .24, -.1, .98 - i * .05) for i in range(5)], "gold")
            ball("gold", .055, T(x * .24, -.1, .72), 1)
            band("glow", .05, .05, .715, .016, 8, -.1)
            for o in parts[-1:]:
                o.data.transform(Matrix.Translation((x * .24, 0, 0)))
            tube("gold", [(x * .24, -.1, .77), (x * .24, -.1, .82)], [.03, .004], 5)
        on("hips")
    body("plague_matriarch", out, 861, make, gain=1.4)


def drowned_abbot(out):
    """The Drowned Abbot: bloated and green from the font, a cowl streaming weed, a millstone on a chain round his neck,
    lampreys for a beard."""
    def make():
        cowl("moon", T(0, .012, 1.63), .76, w=.36, peak=.02)
        o = skin("shroud", [(1.62, .09, .09, -.01), (1.67, .115, .13, -.035), (1.74, .125, .145, -.03), (1.82, .12, .135, -.01), (1.9, .1, .1, .0)], 11, None, .004)
        cut(o, *[ball("void", .036, T(x * .05, -.15, 1.815), 1, (1.1, .9, .9), keep=False) for x in (-1, 1)])
        for x in (-1, 1):
            ball("glow", .026, T(x * .05, -.134, 1.815), 1)
            prism("shroud2", [(x * .01, 1.845), (x * .09, 1.85), (x * .085, 1.872), (x * .01, 1.872)], -.158, -.1, None, .006)
        for i in range(7):   # the beard
            t = (i - 3) / 3
            c = Vector((t * .075, -.155 + .03 * abs(t), 1.73))
            e = c + Vector((t * .07 + rnd.uniform(-.02, .02), -.08, -.2 - .06 * (i % 2)))
            tube("fir2" if i % 2 else "shroud2", [c, c.lerp(e, .5) + Vector((0, -.035, 0)), e, e + Vector((.03 * (-1) ** i, -.03, -.05))], [.022, .02, .018, .02], 6, None, .003)
            ball("maw", .016, Matrix.Translation(e + Vector((.03 * (-1) ** i, -.034, -.055))), 0)
        for x in (-1, 1):
            for i in range(3):
                tube("fir2", [(x * (.14 + .03 * i), -.1 + .08 * i, 1.95 - .05 * i), (x * (.2 + .03 * i), -.12 + .09 * i, 1.75), (x * (.19 + .03 * i), -.1 + .1 * i, 1.45 - .05 * i)], [.018, .026, .002], 4, None, .005)
        on("head")
        skin("moon", [(.96, .24, .22, -.02), (1.08, .265, .265, -.05), (1.2, .26, .26, -.05), (1.34, .24, .205, -.02), (1.48, .22, .16, .005), (1.58, .16, .12, .01), (1.64, .1, .1, .01)], 14, None, .006, 0, (.008, .008, .006, .004))
        S = T(0, -.33, 1.2, rx=-.12)   # the millstone
        hoop("stone2", .115, .065, -.035, .035, S, 14)
        for i in range(7):
            a = i * TAU / 7
            tube("inset", [S @ Vector((.07 * cos(a), -.038, .07 * sin(a))), S @ Vector((.17 * cos(a + .25), -.038, .17 * sin(a + .25)))], .007, 3)
        for x in (-1, 1):
            _chain([(x * .03, -.35, 1.3), (x * .08, -.3, 1.38), (x * .14, -.22, 1.46), (x * .18, -.12, 1.54), (x * .16, .02, 1.6)], "rust")
        on(trunk)
        skin("moon", [(.04, .33, .32, .03), (.14, .32, .305, .025), (.45, .29, .27, .0), (.8, .26, .24, -.02), (1.0, .24, .22, -.02)], 17, None, .006, .06, (.032, .03, .024, .012, .004))
        for i in range(9):   # weed, mussels, water running out of him
            a = i * TAU / 9 + .3
            z = rnd.uniform(.5, .9)
            r = .32 - .09 * z
            tube("fir2", [(r * cos(a), r * .95 * sin(a), z), ((r + .035) * cos(a), (r + .035) * .95 * sin(a), z - .2), ((r + .04) * cos(a), (r + .04) * .95 * sin(a), z - .4)], [.024, .028, .003], 4, None, .006)
            for q in range(3):
                ball("ink", .02, T((r + .045) * cos(a + .3), (r + .04) * .95 * sin(a + .3), .16 + q * .05), 0, (1, .7, 1.5), .003)
        on(drape(.7))
        sleeves("moon", "fir2", "shroud", "shroud2", "shroud", 1.2, 1.5)
        for x, s in SIDES:
            for i in range(3):
                tube("fir2", [(x * (.6 + i * .06), 0, 1.4 - .05 * i), (x * (.61 + i * .06), 0, 1.22 - .05 * i)], [.018, .002], 4)
            on("lowerarm." + s)
        belt("string", .98, .25, .235, .04, None)
        tube("string", [(.06, -.25, .99), (.08, -.29, .8), (.07, -.3, .6)], [.014, .013, .018], 5)
        _candle(-.18, -.2, .98, .001, None, .02)
        on("hips")
        shoes("shroud2", 1.1)
    body("drowned_abbot", out, 871, make, gain=1.4, moss=.3)


def choir_eternal(out):
    """The Choir Eternal: six singers in one long robe, mouths open on the one note, their hands joined in front."""
    def make():
        for k, (x, y, z, s, r) in enumerate(((0, -.05, 0, 1.0, 0), (-.15, .0, .1, .78, .3), (.15, .0, .12, .78, -.3), (0, .06, .26, .74, 0), (-.27, .06, -.06, .7, .6), (.27, .06, -.04, .7, -.6))):
            n = len(parts)
            o = skin("page" if k % 2 == 0 else "pallor", [(1.64, .05, .06, .0), (1.68, .074, .09, -.03), (1.76, .096, .118, -.02), (1.84, .112, .125, .0), (1.92, .1, .108, .01), (1.97, .05, .055, .015)], 10, None, .003)
            cut(o, ball("void", .04, T(0, -.125, 1.715), 1, (.9, 1, 1.5), keep=False), *[prism("void", [(q * .02, 1.812), (q * .074, 1.806), (q * .07, 1.824), (q * .022, 1.832)], -.6, -.09, None, 0, keep=False) for q in (-1, 1)])
            ball("glow", .026, T(0, -.085, 1.71), 1, (.9, .6, 1.4))
            for q in (-1, 1):
                ball("glow", .011, T(q * .046, -.105, 1.818), 0)
                tube("ink", [(q * .046, -.125, 1.8), (q * .05, -.122, 1.73)], [.006, .001], 3)
            skin("leaf2", [(1.62, .1, .11, .03), (1.76, .13, .13, .04), (1.9, .125, .13, .035), (2.0, .06, .065, .04)], 10, None, .004)
            cut(parts[-1], prism("void", [(-.085, 1.5), (.085, 1.5), (.09, 1.88), (0, 1.95), (-.09, 1.88)], -.6, .0, None, 0, keep=False))
            M = T(x, y, z) @ Matrix.Translation((0, 0, 1.66)) @ Matrix.Rotation(-r, 4, 'Z') @ Matrix.Rotation(r * .4, 4, 'Y') @ Matrix.Scale(s, 4) @ Matrix.Translation((0, 0, -1.66))
            for o in parts[n:]:
                o.data.transform(M)
        on("head")
        skin("leaf", [(1.0, .24, .17, .01), (1.14, .235, .17, .01), (1.3, .28, .19, .005), (1.45, .32, .19, .005), (1.56, .27, .15, .015), (1.64, .18, .12, .02)], 16, None, .003, 0, (.012, .01, .008, .006))
        for x in (-1, 0, 1):
            prism("page", [(x * .16 - .045, 1.52), (x * .16 + .045, 1.52), (x * .15 + .05, 1.0), (x * .15 - .05, 1.0)], -.215 + .03 * abs(x), -.17 + .03 * abs(x), None, 0)
            for i in range(5):
                box("ink", .066, .006, .008, T(x * .155, -.22 + .03 * abs(x), 1.08 + i * .075), 0)
        on(trunk)
        skin("leaf", [(.03, .43, .32, .04), (.12, .42, .305, .037), (.45, .36, .25, .02), (.8, .29, .2, .012), (1.04, .245, .172, .01)], 22, None, .004, .03, (.036, .034, .028, .018, .008))
        skin("gold", [(.055, .433, .322, .039), (.1, .426, .312, .037)], 22, None, 0, 0, (.036, .035))
        for x in (-.75, 0, .75):
            prism("page", [(x * .26 - .045, 1.02), (x * .26 + .045, 1.02), (x * .38 + .06, .3), (x * .38 - .06, .3)], -.275 + .05 * abs(x), -.2 + .05 * abs(x), None, 0, .003)
        on(drape(.75))
        for i in range(6):   # hands folded together down the front
            z = 1.32 - i * .055
            for x in (-1, 1):
                sleeve_ = [(x * .2, -.13, z + .02), (x * .1, -.24, z), (x * .02, -.285, z - .01)]
                tube("pallor" if i % 2 else "page", sleeve_, [.026, .02, .024], 5)
                tube("pallor" if i % 2 else "page", [(x * .02, -.285, z - .01), (-x * .035, -.31, z + .01)], [.02, .006], 4)
        on("chest")
        sleeves("leaf", "gold", "page", "pallor", "pallor", 1.2, 1.0)
        shoes("bark")
    body("choir_eternal", out, 881, make, gain=1.12)


def rootking(out):
    """The Rootking: older than the orchard: a stump with a king swallowed in it, antlers of root, a beard of moss, a crown
    the wood has grown through."""
    def root(a, b, r, c="bark", k=3):
        a, b = Vector(a), Vector(b)
        P = [a.lerp(b, t / k) + Vector((rnd.uniform(-.03, .03), rnd.uniform(-.03, .03), rnd.uniform(-.02, .03))) * (0 < t < k) for t in range(k + 1)]
        tube(c, P, [r * (1 - .85 * t / k) if t < k else .003 for t in range(k + 1)], 5, None, .004)
        return P

    def make():
        o = skin("bark2", [(1.58, .11, .11, .0), (1.68, .12, .135, -.02), (1.78, .125, .145, -.015), (1.88, .135, .14, .0), (1.96, .13, .135, .01), (2.02, .1, .1, .01)], 9, None, .009)
        cut(o, *[ball("void", .042, T(x * .055, -.15, 1.83), 0, (1.2, 1, .8), keep=False) for x in (-1, 1)],
            prism("void", [(-.06, 1.69), (.0, 1.72), (.06, 1.69), (.03, 1.65), (-.03, 1.65)], -.6, -.09, None, 0, keep=False))
        for x in (-1, 1):
            ball("glow", .024, T(x * .054, -.125, 1.828), 1)
            prism("bark", [(x * .008, 1.85), (x * .12, 1.89), (x * .12, 1.93), (x * .01, 1.89)], -.185, -.1, None, .01, .006)
            for k, (p, q, r) in enumerate((((.09, .0, 1.97), (.4, .02, 2.22), .046), ((.2, .0, 2.06), (.24, -.08, 2.42), .03), ((.3, .02, 2.14), (.56, -.05, 2.42), .026), ((.08, .05, 1.98), (.18, .2, 2.4), .036), ((.16, -.04, 2.03), (.36, -.18, 2.16), .02))):
                root([x * p[0], p[1], p[2]], [x * q[0], q[1], q[2]], r, "bark" if k % 2 else "bark2")
        coronet("gold", "gold", .142, 1.93, 9, .13, .0, .1, .022)
        for i in range(8):   # the beard
            t = (i - 3.5) / 3.5
            tube("fir2" if i % 3 else "hide", [(t * .09, -.13 + .04 * abs(t), 1.66), (t * .12, -.19 + .04 * abs(t), 1.5), (t * .1, -.2 + .05 * abs(t), 1.24 + .1 * abs(t))], [.034, .036, .003], 5, None, .007)
        on("head")
        skin("bark", [(.92, .2, .17, .01), (1.05, .185, .16, .01), (1.2, .21, .18, 0), (1.36, .26, .2, .0), (1.5, .26, .175, .01), (1.6, .17, .13, .01), (1.66, .1, .1, .01)], 11, None, .014)
        for i in range(12):
            a = i * TAU / 12 + .2
            root((.2 * cos(a), .01 + .17 * sin(a), .95), (.24 * cos(a + .3), .01 + .18 * sin(a + .3), 1.55), .034, "bark2" if i % 2 else "bark")
        # the king inside: a skull's crown and hands showing through the wood
        ball("void", .1, T(0, -.15, 1.3), 1, (1.0, .6, 1.3))
        skull(T(0, -.165, 1.22), "bone", .17, True, 1)
        for x in (-1, 1):
            for i in range(4):
                tube("bone", [(x * .14, -.165, 1.2 + i * .022), (x * .07, -.225, 1.19 + i * .024), (x * .04, -.215, 1.18 + i * .024)], [.009, .009, .003], 4)
        for i in range(5):
            a = math.radians(-150 + i * 30)
            root((.13 * cos(a), -.15, 1.3 + .14 * sin(a + 1.5)), (.02 * cos(a), -.24, 1.27 + .1 * sin(a + 1.5)), .017, "bark2", 2)
        on(trunk)
        for i in range(9):   # shelf fungus and toadstools on the shoulders
            x = (i - 4) * .06
            ball("cap" if i % 2 else "hide", .05, T(x * 1.05, .06 + .08 * abs(cos(i)), 1.62 - .4 * abs(x) ** 1.3), 1, (1.2, 1.1, .45), .005)
        on("chest")
        for i in range(19):   # roots for legs and train
            a = i * TAU / 19
            r = .3 + .12 * (i % 3)
            c, s_ = cos(a), sin(a)
            tube("bark2" if i % 3 else "bark", [(.15 * c, .01 + .13 * s_, 1.0), (.21 * c, .01 + .19 * s_, .7), (.24 * cos(a + .2), .02 + .23 * sin(a + .2), .32), (r * c, .02 + r * s_, .06), ((r + .14) * cos(a - .1), .02 + (r + .14) * sin(a - .1), .01)], [.04, .05, .048, .034, .003], 5, None, .01)
        skin("bark", [(.1, .2, .19, .015), (.5, .19, .175, .01), (1.0, .18, .155, .01)], 10, None, .015)
        on(drape(.5))
        for x, s in SIDES:
            sleeve("bark", x, [(.14, .1, .105), (.28, .095, .1), (.42, .08, .085), (.55, .085, .09)], 8, .011)
            root((x * .2, .04, 1.62), (x * .3, .1, 1.9), .034)
            root((x * .32, .0, 1.6), (x * .48, .04, 1.8), .024, "bark2")
            on("upperarm." + s)
            sleeve("bark2", x, [(.49, .085, .088), (.62, .1, .1), (.74, .085, .085), (.82, .06, .06)], 8, .011)
            for i in range(3):
                tube("fir2", [(x * (.55 + i * .1), 0, 1.46), (x * (.555 + i * .1), .0, 1.25 + .05 * (i % 2))], [.03, .003], 4)
            on("lowerarm." + s)
            ball("bark", .065, T(x * .86, 0, 1.53), 1, (1, 1.1, .9), .008)
            on("wrist." + s)
            for i in range(4):
                y = (i - 1.5) * .042
                tube("bark" if i % 2 else "bark2", [(x * .87, y, 1.53), (x * .99, y * 1.3, 1.51), (x * 1.05, y * 1.4, 1.42), (x * 1.0, y * 1.4, 1.31)], [.03, .027, .02, .002], 5, None, .004)
            tube("bark", [(x * .87, -.06, 1.51), (x * .94, -.12, 1.46), (x * .96, -.12, 1.37)], [.026, .02, .002], 5)
            on("hand." + s)
    body("rootking", out, 891, make, gain=1.35, moss=.35)


def nameless_sovereign(out):
    """The Nameless Sovereign: the throne before the throne: a king who never rose from it, the high back still at his
    shoulders, the face chiselled away, a crown of swords."""
    def make():
        o = skin("inset", [(1.62, .05, .06, .0), (1.68, .085, .1, -.025), (1.77, .108, .125, -.015), (1.86, .12, .132, .002), (1.93, .1, .11, .01)], 10, None, .003)
        for i in range(9):   # where the face was: chisel strokes
            tube("void", [(-.07 + .016 * i, -.142 + .004 * abs(i - 4), 1.85 - .012 * (i % 3)), (-.05 + .013 * i, -.14 + .006 * abs(i - 4), 1.71 + .012 * (i % 2))], [.003, .009], 3)
        ball("glow", .03, T(0, -.128, 1.79), 1, (.55, .5, 2.0))
        band("iron", .125, .138, 1.9, .055, 14, 0)
        for i in range(11):   # swords for a crown
            a = i * TAU / 11 - math.pi / 2
            M = Matrix.Translation((.13 * cos(a), .143 * sin(a), 1.93)) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z') @ Matrix.Rotation(-.16, 4, 'X')
            h = .44 if i == 0 else .22 + .1 * (i % 3 == 0) + .04 * (i % 2)
            prism("steel", [(-.013, .04), (.013, .04), (.011, h * .85), (0, h), (-.011, h * .85)], -.005, .005, M, 0)
            prism("gold", [(-.035, .03), (.035, .03), (.03, .045), (-.03, .045)], -.009, .009, M, 0)
        for x in (-1, 1):
            tube("inset", [(x * .09, .04, 1.9), (x * .12, .08, 1.7), (x * .11, .08, 1.45)], [.045, .05, .004], 5, None, .004)
        on("head")
        robe("ink", "gold", .33, .31, .17, .2, fold=.034, back=.04, n=20)
        prism("iron", [(-.05, 1.03), (.05, 1.03), (.1, .12), (-.1, .12)], -.3, -.285, None, 0)
        for i in range(6):   # the names struck out
            box("gold", .1 + .012 * (5 - i), .008, .014, T(0, -.304, .2 + i * .12), 0)
            tube("wine", [(-.07, -.31, .2 + i * .12), (.07, -.31, .222 + i * .12)], .006, 3)
        on(drape(.8))
        skin("soot", [(1.12, .175, .14, .01), (1.27, .205, .17, -.005), (1.42, .22, .175, -.005), (1.54, .18, .135, .005), (1.62, .1, .1, .01)], 12, None, .002)
        for i in range(4):
            tube("gold", [(-.12 + .02 * i, -.155 - .008 * i, 1.46 - i * .08), (0, -.2, 1.42 - i * .08), (.12 - .02 * i, -.155 - .008 * i, 1.46 - i * .08)], .009, 4)
        W = arch(.62, .84, .9, 6)   # the throne's back
        prism("inset", W, .24, .33, T(0, 0, 1.02), .02, .006)
        prism("void", arch(.46, .76, .9, 6), .225, .25, T(0, 0, 1.08), 0)
        for k in range(5):
            tube("stone", [(-.17 + k * .085, .235, 1.1), (-.17 + k * .085, .235, 1.86 + .12 * (2 - abs(k - 2)))], .014, 4)
        for x in (-1, 1):
            tube("inset", [(x * .33, .285, 1.0), (x * .33, .285, 2.02)], [.045, .036], 6)
            tube("iron", [(x * .33, .285, 2.02), (x * .33, .285, 2.3)], [.045, .003], 4)
            skull(T(x * .33, .22, 1.96), "bone2", .13, False, 1)
            _chain([(x * .3, .24, 1.62), (x * .28, .1, 1.57), (x * .24, -.06, 1.53), (x * .16, -.17, 1.46), (x * .05, -.21, 1.4)], "iron")
        skull(T(0, .24, 2.2), "bone2", .2, False, 1)
        on("chest")
        cape("wine2", .5, .24, .03, 1.02, .5, .3, .14, 13, .045, 6)
        on(hang)
        sleeves("ink", "gold", "inset", "stone2", "soot", 1.2, 1.1)
        for x, s in SIDES:
            spaulder("soot", "gold", x, 3, 1.35)
            for i in range(3):
                prism("steel", [(-.012, 0), (.012, 0), (.01, .22 - .04 * i), (0, .26 - .04 * i), (-.01, .22 - .04 * i)], -.005, .005, T(x * (.2 + i * .07), .02, 1.63 - i * .015, ry=x * (.2 + .25 * i)), 0)
            on("upperarm." + s)
        belt("iron", 1.0, .19, .158, .06, "gold")
        on("hips")
        shoes("iron")
    body("nameless_sovereign", out, 901, make, gain=1.45)


def cinder_wyrm(out):
    """The Cinder Wyrm: the barrow's burning heart: a long starved dragon of slag plates, embers between them, wings burnt
    to the bone."""
    H = (0, -1.02, 1.42)
    B = quad((.55, .74), (-.35, .8), H, 1.2, ((0, .34, -.12), (0, .4, -.2)))

    def plates(rows, n=9):
        o = loft("soot", rows, n, None, .012)
        for a, b in zip(rows, rows[1:]):   # light between the plates
            y, z = (a[0] + b[0]) / 2, (a[1] + b[1]) / 2
            w, h = (a[2] + b[2]) / 2 * .985, (a[3] + b[3]) / 2 * .985
            rings("glow", [[Vector((w * cos(i * TAU / n) * k, y + d, z + h * sin(i * TAU / n) * k)) for i in range(n)] for d, k in ((-.012, 1.03), (.012, 1.03))])
        return o

    def spikes(p0, p1, n, h, lean=.6):
        p0, p1 = Vector(p0), Vector(p1)
        for i in range(n):
            c = p0.lerp(p1, i / max(1, n - 1))
            prism("ink", [(-.05, 0), (.06, 0), (.1, h * (1 if i % 2 == 0 else .65))], -.012, .012, Matrix.Translation(c) @ Matrix.Rotation(math.pi / 2, 4, 'Z'), .003, .003)

    def make():
        hd = loft("soot", [(-.78, 1.42, .09, .1), (-.9, 1.45, .14, .13), (-1.03, 1.45, .15, .12), (-1.16, 1.41, .115, .085), (-1.34, 1.385, .085, .06), (-1.47, 1.38, .06, .045)], 9, None, .006)
        cut(hd, *[ball("void", .042, T(x * .125, -1.1, 1.475), 1, (.9, 1.3, .7), keep=False) for x in (-1, 1)])
        for x in (-1, 1):
            ball("glow", .032, T(x * .112, -1.1, 1.475), 1, (1, 1.2, .8))
            prism("ink", [(-.09, 0), (.1, .035), (.07, .075), (-.08, .035)], -.02, .03, T(x * .125, -1.09, 1.495, rz=x * 1.35), .006)
            for k, (a, b, c, r) in enumerate((((.09, -.88, 1.54), (.17, -.7, 1.68), (.19, -.45, 1.7), .044), ((.13, -.9, 1.46), (.22, -.76, 1.5), (.25, -.58, 1.46), .03), ((.1, -.95, 1.38), (.17, -.84, 1.33), (.2, -.72, 1.26), .024))):
                tube("ink", [(x * p[0], p[1], p[2]) for p in (a, b, c)], [r, r * .7, .002], 6)
            for i in range(7):
                tube("bone", [(x * (.095 - .006 * i), -1.14 - i * .048, 1.35), (x * (.097 - .006 * i), -1.145 - i * .048, 1.28 - .03 * (i % 3 == 1))], [.015, .002], 4)
            ball("glow", .013, T(x * .035, -1.475, 1.4), 0)
        spikes((0, -1.3, 1.44), (0, -.95, 1.56), 4, .07)
        on("head")
        loft("iron", [(-.96, 1.32, .1, .04), (-1.14, 1.29, .085, .034), (-1.32, 1.275, .065, .028), (-1.43, 1.28, .035, .02)], 8, None, .004)
        prism("glow", [(-.05, 1.315), (.05, 1.315), (.03, 1.33), (-.03, 1.33)], -1.34, -.98, None, 0)
        for x in (-1, 1):
            for i in range(6):
                tube("bone", [(x * (.075 - .005 * i), -1.13 - i * .05, 1.3), (x * (.075 - .005 * i), -1.13 - i * .05, 1.36)], [.013, .002], 4)
        for i in range(4):   # flame in the throat
            tube("glow", [((i - 1.5) * .025, -1.0, 1.33), ((i - 1.5) * .03, -1.12 - .04 * (i % 2), 1.36), ((i - 1.5) * .02, -1.26, 1.38)], [.024, .02, .001], 4)
        on("jaw")
        plates([(-.3, .9, .17, .18), (-.42, 1.02, .15, .155), (-.54, 1.14, .135, .135), (-.66, 1.26, .12, .12), (-.76, 1.36, .11, .11), (-.84, 1.42, .1, .1)])
        spikes((0, -.36, 1.16), (0, -.76, 1.5), 5, .15)
        on("neck")
        plates([(.16, .8, .14, .16), (.02, .8, .18, .2), (-.12, .82, .215, .245), (-.27, .86, .215, .25), (-.42, .94, .16, .18)], 11)
        spikes((0, .08, 1.0), (0, -.28, 1.12), 4, .2)
        for x in (-1, 1):
            for i in range(4):
                tube("bone2", [(x * .1, -.24 + i * .1, 1.06), (x * .225, -.23 + i * .1, .92), (x * .2, -.25 + i * .1, .7), (x * .08, -.27 + i * .1, .6)], [.01, .02, .018, .006], 4)
        _wings("ink", "bone2", "membrane", (.13, -.12, 1.0), (.62, .12, 1.72), ((1.5, .5, 1.95), (1.55, .62, 1.35), (1.25, .66, .85), (.7, .5, .62)), .05, "chest", .6)
        for x in (-1, 1):   # the skin still burning
            for p in ((1.35, .56, 1.5), (1.18, .6, 1.12), (.92, .55, .86)):
                tube("glow", [(x * p[0], p[1], p[2]), (x * (p[0] + .03), p[1], p[2] + .1), (x * p[0], p[1], p[2] + .2)], [.022, .018, .001], 4)
        on("chest")
        plates([(.86, .7, .08, .09), (.74, .73, .125, .14), (.6, .75, .15, .17), (.44, .76, .145, .165), (.28, .78, .14, .16), (.12, .8, .145, .165)], 10)
        spikes((0, .7, .84), (0, .2, .95), 5, .15)
        on("hips")
        for x, s in SIDES:
            sx = x * .168
            tube("soot", [(sx * .85, -.36, .9), (sx * 1.15, -.36, .7), (sx, -.31, .4)], [.1, .1, .055], 7, None, .008)
            tube("glow", [(sx * 1.5, -.4, .76), (sx * 1.48, -.42, .62)], [.002, .01], 4)
            on("fu_" + s)
            tube("iron", [(sx, -.3, .43), (sx, -.33, .26), (sx, -.36, .06)], [.056, .05, .042], 6, None, .005)
            tube("ink", [(sx, -.27, .42), (sx, -.14, .46)], [.03, .002], 4)
            on("fl_" + s)
            box("soot", .13, .18, .08, T(sx, -.39, 0), .024, .005, .8)
            for i in range(3):
                tube("bone2", [(sx + (i - 1) * .045, -.47, .045), (sx + (i - 1) * .055, -.57, .05), (sx + (i - 1) * .055, -.62, .005)], [.022, .017, .002], 5)
            on("fp_" + s)
            sx = x * .156
            tube("soot", [(sx * .8, .55, .84), (sx * 1.2, .53, .68), (sx, .49, .42)], [.115, .12, .06], 7, None, .008)
            on("bu_" + s)
            tube("iron", [(sx, .49, .45), (sx, .6, .3), (sx, .69, .2)], [.064, .05, .04], 6, None, .005)
            on("bl_" + s)
            tube("iron", [(sx, .69, .21), (sx, .66, .09), (sx, .64, .05)], [.042, .038, .042], 6)
            box("soot", .12, .18, .075, T(sx, .58, 0), .022, .005, .8)
            for i in range(3):
                tube("bone2", [(sx + (i - 1) * .042, .5, .04), (sx + (i - 1) * .05, .4, .045), (sx + (i - 1) * .05, .35, .005)], [.02, .016, .002], 5)
            on("bf_" + s)
        a, b, c = (Vector(B[n][1]) for n in ("tail1", "tail2", "tail3"))
        def seg(p, q, r0, r1, n=3):
            for i in range(n):
                u, v = p.lerp(q, i / n), p.lerp(q, (i + 1) / n)
                k = r0 + (r1 - r0) * i / n
                tube("soot", [u, v + (v - u) * .1], [k * 1.06, k * .86], 7, None, .005)
                tube("glow", [v - (v - u) * .04, v + (v - u) * .04], k * .92, 7)
            spikes(p + Vector((0, 0, r0)), q + Vector((0, 0, r1)), n, .12)
        seg(a - Vector((0, .06, 0)), b, .085, .064)
        on("tail1")
        seg(b, c, .064, .044)
        on("tail2")
        e = c + Vector((0, .42, -.12))
        seg(c, e, .044, .02)
        prism("ink", [(-.11, .02), (0, -.03), (.11, .02), (.04, .1), (0, .26), (-.04, .1)], -.012, .012, Matrix.Translation(e) @ Matrix.Rotation(-math.pi / 2 - .1, 4, 'X'), .004)
        on("tail3")
    creature("cinder_wyrm", out, 911, B, make, quad_clips(1.2), gain=1.5)


ALL = (rat_king, crypt_warden, ember_knight, bishop, orchard_mother, pale_sovereign, gate_hound, inquisitor_captain, witchfinder, saint_of_pyres, grand_inquisitor,
       cinder_matron, iron_inquisitor, bone_cantor, duke_of_chains, pale_executioner, archdevil, hollow_seraph, abaddon,
       folded_knight, mother_of_gates, echo, brass_saint, tear, counting_dead,
       plague_matriarch, drowned_abbot, cinder_wyrm, choir_eternal, rootking, nameless_sovereign)
