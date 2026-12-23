"""The things in your bag (O10): a small model of every item picture the rules name (i_*), photographed by dev/items.gd into
art/pics. Only the photographs ship. Each is about a unit high, looks to -y and is drawn bold: it is seen 50 pixels wide."""
import math
from mathutils import Vector, Matrix
from kit import *
import bodies
from bodies import skin, sheet, cowl, _chain, _candle
from bosses import band, coronet, star, hoop, _cross
from arms import steel, grip, ring8

TAU, sin, cos, pi = math.tau, math.sin, math.cos, math.pi
ITEMS = {}
LEAN = T(0, 0, 0, ry=.62)   # how a weapon lies across its picture


def item(key, glow="glow", lean=None):
    def deco(f):
        ITEMS[key] = (f, glow, lean)
        return f
    return deco


# ---------------------------------------------------------------- shared shapes
def blade(rows, flat="steel", edge="edge", M=None):
    """steel() about a middle line: rows of (z, half width[, bend])."""
    return steel([(z, (r[0] if len(r) > 1 else 0) - w, (r[0] if len(r) > 1 else 0) + w, max(.006, min(.035, w * .4)), w * .45) for z, w, *r in rows], flat, edge, M)


def hilt(col="gold", w=.2, z=.0, h=.34, wrap="leather", gem=None, drop=.05):
    tube(col, [(-w, 0, z + drop), (-w * .5, 0, z), (0, 0, z - .01), (w * .5, 0, z), (w, 0, z + drop)], [.034, .034, .05, .034, .034], 6)
    for x in (-1, 1):
        ball(col, .046, T(x * w, 0, z + drop), 1)
    tube(wrap, [(0, 0, z), (0, 0, z - h)], .044, 7)
    for i in range(4):
        ring8("bark", z - h * (.2 + .2 * i), .05, .018)
    ball(col, .07, T(0, 0, z - h - .03), 1)
    if gem:
        ball(gem, .045, T(0, -.05, z), 1)


def shaft(col="wood", z0=-.9, z1=.5, r=.035, wrap=True, bend=.012):
    tube(col, [(0, 0, z0), (bend, 0, z0 + (z1 - z0) * .35), (-bend, 0, z0 + (z1 - z0) * .7), (0, 0, z1)], [r * .85, r, r, r * 1.05], 7, None, .003)
    if wrap:
        m = z0 + (z1 - z0) * .5
        for i in range(5):
            ring8("leather", m + i * .05, r * 1.35, .038)
    tube("iron", [(0, 0, z0 + .1), (0, 0, z0 - .04)], [r * 1.3, r * .5], 7)


def chain_up(w=.24, z=.45, h=.42, col="iron", y=0, n=9):
    """A necklace's chain, up and out of the picture."""
    pts = [Vector((w * (2 * t - 1), y, z + h * abs(2 * t - 1) ** 1.6)) for t in [i / (2 * n) for i in range(2 * n + 1)]]
    for i, (a, b) in enumerate(zip(pts, pts[1:])):
        d = b - a
        box(col, d.length * 1.3, .05 if i % 2 else .02, .02 if i % 2 else .05, Matrix.Translation(a + d / 2) @ d.to_track_quat('X', 'Z').to_matrix().to_4x4(), .006)


def cord(w=.24, z=.45, h=.42, col="leather", r=.018):
    tube(col, [(w * (2 * t - 1), 0, z + h * abs(2 * t - 1) ** 1.6) for t in [i / 10 for i in range(11)]], r, 5)


def disc(col, r, y0, y1, z=0, n=16, bevel=.012):
    return prism(col, [(r * cos(i * TAU / n), z + r * sin(i * TAU / n)) for i in range(n)], y0, y1, None, bevel)


def trunk(col, w=.34, d=.19, z0=0.0, z1=.92, waist=.86, hem=1.0, torn=0.0, fold=0.0, n=16):
    """The body of a coat or cuirass, dark at the neck."""
    o = skin(col, [(z0, w * hem, d * hem), (z0 + (z1 - z0) * .3, w * waist, d * waist), (z0 + (z1 - z0) * .7, w, d), (z1 - .08, w * .93, d * .9), (z1, w * .5, d * .66), (z1 + .02, w * .4, d * .55)], n, None, .003, torn, (fold, fold * .7, fold * .3))
    skin("void", [(z1 + .012, w * .36, d * .5), (z1 + .024, w * .34, d * .46)], n)
    return o


def arm(col, x, l=.34, r=.1, w=.34, z=.82, out=.55, flare=1.0, torn=0.0, cuff=None):
    """A sleeve hanging from the shoulder."""
    a = Vector((x * w * .82, 0, z - .02))
    d = Vector((x * sin(out), 0, -cos(out)))
    q = d.to_track_quat('Z', 'Y').to_matrix().to_4x4()
    rows = [(-.02, r * .95), (l * .4, r), (l, r * flare)]
    n = 9
    P = [[Matrix.Translation(a) @ q @ Vector((k * cos(i * TAU / n), k * .85 * sin(i * TAU / n), t - (rnd.uniform(0, torn) if t == l else 0))) for i in range(n)] for t, k in rows]
    rings(col, P, None, 0, .003)
    e = l + .002
    rings("void", [[Matrix.Translation(a) @ q @ Vector((k * cos(i * TAU / n), k * .85 * sin(i * TAU / n), t)) for i in range(n)] for t, k in ((e - torn, r * flare * .86), (e + .004 - torn, r * flare * .84))])
    if cuff:
        rings(cuff, [[Matrix.Translation(a) @ q @ Vector((k * cos(i * TAU / n), k * .85 * sin(i * TAU / n), t)) for i in range(n)] for t, k in ((l - .05, r * flare * 1.04), (l + .001, r * flare * 1.08))])


def pauldron(col, x, w=.34, z=.86, n=3, s=1.0, col2=None):
    for k in range(n):
        M = T(x * (w * .84 + k * .05 * s), 0, z - k * .065 * s, ry=x * (.35 + .22 * k), s=s)
        skin(col if k % 2 == 0 or not col2 else col2, [(-.05, .15, .17), (.0, .145, .165), (.055, .1, .12), (.075, .03, .04)], 10, M, .002)


def breast(col, w=.3, z0=.4, z1=.82, y=-.2, ridge=True):
    """Two plates over the ribs with a keel between them."""
    for x in (-1, 1):
        prism(col, [(0, z0), (x * w * .72, z0 + .04), (x * w * .95, (z0 + z1) / 2), (x * w * .74, z1), (0, z1 - .05)], y, y + .1, None, .02)
    if ridge:
        prism(col, [(-.02, z0 - .03), (.02, z0 - .03), (.012, z1 - .06), (-.012, z1 - .06)], y - .03, y + .02, None, .006)


def lames(col, z0, z1, n, w, d, col2=None):
    for i in range(n):
        z = z0 + (z1 - z0) * i / n
        h = (z1 - z0) / n
        skin(col if i % 2 == 0 or not col2 else col2, [(z, w * 1.05, d * 1.05), (z + h * .75, w, d), (z + h * 1.1, w * .96, d * .96)], 14, None, .002)


def scales(col, col2, w, d, z0, z1, rows=6, n=13, s=.075):
    for k in range(rows):
        z = z0 + (z1 - z0) * k / (rows - 1)
        for i in range(n):
            a = pi + pi * (i + .5 * (k % 2)) / (n - .5)
            prism(col if (i + k) % 3 else col2, [(-s * .55, .0), (s * .55, 0), (s * .5, -s * .7), (0, -s * 1.15), (-s * .5, -s * .7)], -.012, .012, Matrix.Translation((w * cos(a), d * sin(a), z)) @ Matrix.Rotation(a + pi / 2, 4, 'Z') @ Matrix.Rotation(-.2, 4, 'X'), 0)


def cracks(col, *paths):
    for p in paths:
        tube(col, p, [.004] + [.015] * (len(p) - 2) + [.004], 4)


def ring_band(col, r=.27, w=.055, d=.09, z=0.0):
    hoop(col, r, w, -d, d, T(0, 0, z), 22)
    hoop(col, r, w * .6, -d * 1.18, d * 1.18, T(0, 0, z), 22)


def beads(col, n, rx, rz, r, z=0.0, a0=0.0, col2=None, every=0, skip=()):
    for i in range(n):
        if i in skip:
            continue
        a = a0 + i * TAU / n
        ball(col2 if every and i % every == 0 else col, r, T(rx * cos(a), 0, z + rz * sin(a)), 1)


def book(cover, w=.42, h=.52, open_=True, red=False):
    """A book lying open to the reader."""
    for x in (-1, 1):
        M = T(0, 0, 0, rz=-x * .24)
        prism(cover, [(0, -.03), (x * (w + .04), -.03), (x * (w + .04), h + .03), (0, h + .03)], .02, .05, M, .008)
        prism("bone2", [(0, 0), (x * w, 0), (x * w, h), (0, h)], -.03, .02, M, .006)
        prism("page", [(0, .005), (x * (w - .015), .005), (x * (w - .015), h - .005), (0, h - .005)], -.045, -.03, M, .004)
        for i in range(6):
            l = w * (.7 if i % 3 else .5)
            box("wine" if red and x > 0 and i in (1, 2, 4) else "ink", l, .008, .016, M @ T(x * (.05 + l / 2), -.048, h * .84 - i * h * .13), 0)
        if red and x > 0:
            tube("wine", [M @ Vector((.08, -.05, h * .75)), M @ Vector((w * .9, -.05, h * .2))], .013, 4)
    tube(cover, [(0, .03, -.03), (0, .03, h + .03)], .035, 6)


def feather(M, l=1.0, w=.13, col="page", col2="bone2", bare=.25):
    """A quill: vane from `bare` up, split here and there."""
    P = lambda t: Vector((.16 * t * t * l * .6, 0, t * l))
    tube("bone", [M @ P(0), M @ P(bare), M @ P(.7), M @ P(1)], [.018, .02, .013, .003], 6)
    for s in (-1, 1):
        n = 9
        for i in range(n):
            t = bare + (1 - bare) * i / n
            k = sin(pi * min(1, .22 + (t - bare) / (1 - bare) * .78)) * (1 if s < 0 else .72)
            q = P(t)
            u = l / n * .95
            prism(col if (i * 3 + (s > 0)) % 5 else col2, [(0, 0), (s * w * k, u * .55), (s * w * k * .92, u * 1.35), (0, u * .95)], -.011, .011, M @ Matrix.Translation(q) @ T(0, 0, 0, ry=.2 * t), .004)


def fangs(col, xs, z, l, r=.05):
    for i, x in enumerate(xs):
        k = l * (1 if i % 2 == 0 else .85)
        tube(col, [(x, 0, z), (x * 1.12, -.02, z - k * .5), (x * .95, 0, z - k)], [r, r * .8, .003], 7)


# ---------------------------------------------------------------- plain pieces
@item("wa", lean=LEAN)
def _():
    blade([(.02, .085), (.5, .08), (.82, .07), (1.0, .003)])
    hilt()


@item("wb", lean=T(0, 0, 0, ry=.4))
def _():
    shaft(z0=-.75, z1=.35)
    skull(T(0, -.02, .32), "bone", .5, True, 2)
    for x in (-1, 1):
        ball("glow", .035, T(x * .075, -.19, .62), 1)
        tube("bone2", [(x * .14, 0, .75), (x * .3, 0, .85), (x * .3, -.03, 1.02)], [.05, .035, .004], 6)


@item("aa")
def _():
    trunk("slate", z0=.0)
    for x in (-1, 1):
        arm("slate2", x, .22, .12)
        prism("iron", [(x * .02, .3), (x * .27, .32), (x * .3, .6), (x * .22, .8), (x * .02, .78)], -.22, -.16, None, .016)
    band("leather", .31, .18, .22, .07, 16, 0)
    box("gold", .09, .05, .09, T(0, -.19, .21), .012)


@item("ab")
def _():
    robe("slate", "slate2", hood=True)
    ball("gold", .045, T(0, -.21, .72), 1)


def robe(col, col2, hood=False, sleeves=True, trim=None, torn=.05, z0=-.15, hem=1.25, void=True):
    trunk(col, .32, .19, z0, .92, .82, hem, torn, .02)
    prism(col2, [(-.05, z0 + .05), (.05, z0 + .05), (.035, .84), (-.035, .84)], -.22, -.14, None, .006)
    if sleeves:
        for x in (-1, 1):
            arm(col, x, .46, .1, .32, .82, .42, 1.55, torn, trim)
    if hood:
        cowl(col, T(0, .02, .86), .66, w=.33, peak=.05)
        ball("void", .13, T(0, 0, 1.0), 1, (1, .9, 1.2))
    else:
        band(col2, .16, .15, .88, .06, 12, 0)
    if trim:
        skin(trim, [(z0 + torn * .5, .32 * hem * 1.02, .19 * hem * 1.03), (z0 + .06 + torn * .5, .32 * hem * .99, .19 * hem)], 16, None, 0, 0, (.02, .02))


@item("ta")
def _():
    chain_up(z=.3)
    prism("gold", [(0, .34), (.17, .1), (0, -.16), (-.17, .1)], -.04, .04, None, .014)
    prism("gem2", [(0, .24), (.1, .1), (0, -.06), (-.1, .1)], -.08, -.03, None, .03)
    ball("gold", .04, T(0, 0, .37), 1)


@item("tb")
def _():
    ring_band("gold", .27, .05)
    box("gold", .2, .17, .09, T(0, 0, .27), .02, 0, 1.2)
    ball("wine", .1, T(0, 0, .41), 1, (1, 1, .8))


@item("tc")
def _():
    prism("gold", [((.42 if i % 2 == 0 else .19) * cos(pi / 2 + i * TAU / 10), (.42 if i % 2 == 0 else .19) * sin(pi / 2 + i * TAU / 10)) for i in range(10)], -.04, .04, None, .014)
    hoop("bark", .14, .03, -.07, .0, T(), 14)
    ball("wine", .11, T(0, -.05, 0), 1, (1, .6, 1))


# ---------------------------------------------------------------- the Warren
@item("0-wa", lean=LEAN)
def _():
    blade([(.0, .06), (.12, .075), (.17, .05), (.26, .078), (.32, .045), (.42, .06), (.6, .003)], "rust", "steel")
    tube("bone2", [(0, 0, .03), (0, 0, -.3)], [.05, .045], 6)
    for i in range(5):
        ring8("string", -.02 - i * .045, .06, .03)
    tube("string", [(.05, 0, -.18), (.12, -.02, -.26), (.1, 0, -.36)], [.014, .012, .002], 4)


@item("0-wb", lean=T(0, 0, 0, ry=.55))
def _():
    tube("bone", [(0, 0, -.5), (.02, 0, 0), (0, 0, .5)], [.075, .055, .08], 9, None, .004)
    for z, s in ((.56, 1), (-.56, -1)):
        for x in (-1, 1):
            ball("bone", .115, T(x * .085, 0, z), 2, (1, 1, .95), .004)
    for i in range(6):
        ring8("leather", -.12 + i * .045, .068, .036)
    tube("leather", [(.06, 0, -.08), (.16, -.03, -.16), (.13, -.02, -.3)], [.016, .014, .004], 4)
    cracks("void", [(-.03, -.066, .2), (.01, -.07, .28), (-.02, -.075, .38)])


@item("0-aa")
def _():
    for x in (-1, 1):   # two wing cases laced together
        prism("chitin", [(x * .015, .0), (x * .16, .04), (x * .31, .3), (x * .33, .6), (x * .22, .86), (x * .02, .88)], -.17, .03, None, .055)
        prism("chitin2", [(x * .06, .15), (x * .17, .26), (x * .22, .55), (x * .15, .76), (x * .06, .76)], -.195, -.15, None, .012)
        for i in range(3):
            ball("moss_stone", .024, T(x * (.12 + .035 * i), -.2, .36 + .13 * i), 0)
        tube("chitin2", [(x * .16, 0, .84), (x * .25, -.02, .98), (x * .2, -.06, 1.08)], [.055, .035, .004], 5)
    for i in range(5):
        tube("string", [(-.05, -.17, .2 + i * .13), (0, -.2, .23 + i * .13), (.05, -.17, .2 + i * .13)], .013, 4)


@item("0-ab")
def _():
    trunk("fur", .32, .19, .0, .9, .88, 1.08, .14, .018)
    for i in range(46):
        a = pi + rnd.uniform(.05, .95) * pi
        z = rnd.uniform(.12, .84)
        P = Vector((.32 * cos(a), .19 * sin(a), z))
        tube("fur2" if i % 3 else "fur", [P, P + Vector((cos(a) * .03, sin(a) * .04, -.12))], [.034, .003], 4)
    for x in (-1, 1):
        arm("fur", x, .16, .11, .32, .8, .6, 1.0, .06)
    tube("ratskin", [(.22, -.1, .12), (.36, -.12, -.05), (.52, -.1, -.02), (.56, -.08, .12)], [.03, .024, .017, .003], 6)
    band("leather", .3, .18, .3, .05, 16, 0)
    ball("fur2", .08, T(0, -.2, .8), 1, (1, 1.2, .8))
    for x in (-1, 1):
        ball("ratskin", .035, T(x * .06, -.2, .87), 0, (1, .5, 1))


@item("0-ta")
def _():
    cord(z=.28)
    ring8("leather", .24, .09, .08)
    for x in (-1, 1):
        prism("bone", [(x * .01, .27), (x * .095, .27), (x * .1, -.12), (x * .055, -.26), (x * .015, -.16)], -.05, .04, None, .018)
        prism("bone2", [(x * .025, .2), (x * .05, .2), (x * .05, -.08), (x * .03, -.08)], -.06, -.04, None, 0)
    band("gold", .11, .07, .22, .05, 10, 0)


@item("0-tb", "fire")
def _():
    hoop("gold", .05, .014, -.012, .012, T(0, 0, .86), 12)
    for x in (-1, 1):
        tube("gold", [(0, 0, .8), (x * .12, 0, .5), (x * .24, 0, .02)], .014, 5)
    prism("gold", [(-.27, -.06), (.27, -.06), (.23, .05), (-.23, .05)], -.14, .14, None, .02)
    tube("page", [(0, 0, .04), (.01, 0, .2), (0, 0, .34)], [.14, .11, .09], 9, None, .006)
    for x, l in ((-.09, .2), (.1, .26), (.03, .14)):
        tube("page", [(x, -.08, .3), (x * 1.2, -.1, .3 - l)], [.03, .036], 5)
    tube("ink", [(0, 0, .33), (0, 0, .39)], .012, 4)
    blaze(T(0, 0, .37), .06, .22, 4)


@item("0-tc")
def _():
    disc("chitin", .3, -.05, .05, 0, 14, .025)
    hoop("chitin2", .27, .03, -.08, .0, T(), 14)
    ball("ink", .1, T(0, -.06, -.05), 1, (1, .6, 1.2))
    ball("ink", .055, T(0, -.07, .1), 1)
    for x in (-1, 1):
        for i, (a, b) in enumerate((((.14, .1), (.2, .2)), ((.17, .02), (.23, .03)), ((.16, -.1), (.21, -.17)))):
            tube("ink", [(x * .07, -.07, -.02), (x * a[0], -.1, a[1]), (x * b[0], -.07, b[1])], [.018, .016, .006], 4)
    hoop("leather", .06, .018, -.015, .015, T(0, 0, .36), 12)


# ---------------------------------------------------------------- the Crypt
@item("1-wa", lean=LEAN)
def _():
    blade([(.02, .08), (.3, .078), (.34, .055), (.4, .075), (.62, .07), (.66, .05), (.72, .066), (.9, .05), (.98, .003)], "rust", "steel")
    hilt("iron", .19)
    cracks("wine", [(-.02, -.034, .2), (.02, -.034, .3), (0, -.034, .5)])


@item("1-wb")
def _():
    shaft("iron", -.75, .35, .034)
    ring8("gold", .33, .09, .05)
    box("gold", .3, .26, .05, T(0, 0, .38), .012)
    for x in (-1, 1):
        for y in (-1, 1):
            tube("gold", [(x * .115, y * .1, .42), (x * .115, y * .1, .7)], .018, 6)
    box("void", .2, .17, .28, T(0, 0, .42), 0)
    skull(T(0, -.03, .43), "bone", .23, False, 1)
    for x in (-1, 1):
        ball("glow", .018, T(x * .035, -.13, .565), 0)
    prism("gold", [(-.19, .7), (.19, .7), (0, .92)], -.16, .16, None, .012)
    _cross("gold", T(0, 0, .9), .7)


@item("1-aa")
def _():
    trunk("iron", .33, .2, .0, .9, .9, 1.02)
    scales("steel", "iron", .335, .205, .1, .8, 8, 15, .085)
    for x in (-1, 1):
        arm("steel", x, .22, .115, .33, .82, .6)
    band("gold", .17, .14, .87, .05, 14, 0)
    band("leather", .33, .2, .26, .05, 16, 0)


@item("1-ab")
def _():
    skin("shroud", [(-.2, .28, .18), (.1, .3, .19), (.45, .31, .19), (.65, .27, .17), (.8, .19, .16)], 14, None, .004, .08, (.02, .015, .01))
    cowl("shroud", T(0, .01, .72), .66, w=.33, peak=.04)
    ball("void", .13, T(0, -.01, .86), 1, (1, .9, 1.2))
    for z, t in ((.0, .14), (.18, -.12), (.36, .12), (.54, -.1)):
        rings("page", [[Vector((.315 * cos(i * TAU / 14), .205 * sin(i * TAU / 14), z + d + t * cos(i * TAU / 14))) for i in range(14)] for d in (0, .045)])
    tube("string", [(-.1, -.2, .28), (.02, -.225, .3), (.12, -.2, .26), (.14, -.19, .12)], [.016, .02, .016, .006], 5)


@item("1-ta")
def _():
    cord(z=.24, col="bark2")
    for i in range(7):   # a scallop
        a = (i - 3) * .27
        prism("gem2" if i % 2 else "gem", [(-.016, 0), (.016, 0), (.062, .32), (0, .38), (-.062, .32)], -.05 - .01 * (3 - abs(i - 3)), .03, T(0, 0, -.18, ry=a), .012)
    prism("gem2", [(-.09, -.24), (.09, -.24), (.05, -.12), (-.05, -.12)], -.06, .04, None, .012)
    ball("gold", .045, T(0, -.05, .23), 1)
    for x, z in ((-.26, -.14), (.27, -.2)):
        tube("gem", [(x, 0, z + .1), (x, 0, z), (x, 0, z - .03)], [.002, .032, .01], 6)


@item("1-tb")
def _():
    for x in (-1, 1):
        prism("wine2", [(x * .02, -.1), (x * .17, -.1), (x * .22, -.48), (x * .13, -.42), (x * .06, -.5)], -.02, .02, None, .004)
    P = [((.29 + .035 * sin(i * 2.7)) * cos(i * TAU / 18), .05 + (.29 + .035 * sin(i * 2.7)) * sin(i * TAU / 18)) for i in range(18)]
    prism("wine", P, -.08, .02, None, .03)
    hoop("wine2", .2, .02, -.1, -.05, T(0, 0, .05), 18)
    skull(T(0, .0, -.12), "cloth", .33, True, 1)


@item("1-tc")
def _():
    n = 14
    tube("iron", [(.25 * cos(a), -.03 + .06 * i / n, .25 * sin(a)) for i, a in enumerate([pi * .35 + (TAU - .1) * i / n for i in range(n + 1)])], [.05] * n + [.03], 7)
    tube("iron", [(.08, .03, .27), (.3, .02, .31), (.42, 0, .36)], [.045, .03, .003], 6)
    box("iron", .22, .16, .07, T(-.05, -.02, .24, ry=-.15), .02)
    for i in range(4):
        ball("rust", .03, T(.25 * cos(3 + i), -.05, .25 * sin(3 + i)), 0)


# ---------------------------------------------------------------- the Barrow
@item("2-wa", lean=LEAN)
def _():
    o = blade([(.02, .075), (.25, .1), (.32, .07), (.5, .095), (.57, .065), (.72, .075), (.95, .003)], "bone", "page")
    for i in range(4):
        tube("bone2", [(-.09, 0, .16 + i * .17), (-.17, 0, .24 + i * .17)], [.026, .003], 5)
    tube("bone", [(-.2, 0, -.02), (0, 0, 0), (.2, 0, .02)], [.055, .04, .055], 7)
    tube("leather", [(0, 0, -.02), (0, 0, -.32)], .045, 7)
    ball("gold", .065, T(0, 0, -.35), 1)


@item("2-wb", "fire")
def _():
    tube("wood", [(.05, 0, -.8), (-.03, 0, -.3), (.03, 0, .1), (0, 0, .42)], [.035, .045, .042, .055], 7, None, .006)
    for i in range(5):
        a = i * TAU / 5
        tube("bark2", [(.03 * cos(a), .03 * sin(a), .36), (.15 * cos(a), .15 * sin(a), .5), (.12 * cos(a), .12 * sin(a), .68)], [.034, .026, .003], 5)
    blaze(T(0, 0, .46), .11, .42, 5)
    tube("string", [(-.05, -.03, .3), (-.14, -.06, .16), (-.15, -.06, .06)], .01, 4)
    skull(T(-.15, -.06, -.08), "bone", .15, True, 1)
    for i in range(4):
        ring8("leather", -.3 + i * .05, .058, .038)


@item("2-aa", "fire")
def _():
    trunk("slate2", .33, .2, .0, .9, .86, .96)
    breast("slate2")
    lames("slate2", .0, .36, 3, .31, .19, "iron")
    for x in (-1, 1):
        pauldron("slate2", x, n=2)
        ball("gold", .03, T(x * .2, -.22, .78), 0)
    cracks("fire", [(-.2, -.215, .72), (-.12, -.225, .6), (-.17, -.225, .5), (-.08, -.215, .4)], [(.06, -.225, .74), (.16, -.225, .62), (.1, -.225, .52)], [(.05, -.215, .3), (.15, -.21, .2), (.1, -.21, .1)])


@item("2-ab", "fire")
def _():
    robe("bark", "slate2", torn=.1)
    band("ink", .29, .185, .34, .07, 16, 0)
    for i in range(11):
        a = pi + pi * i / 10
        tube("fire", [(.4 * cos(a), .238 * sin(a), -.12 + .03 * (i % 2)), (.38 * cos(a), .232 * sin(a), -.02 + .04 * (i % 3))], [.022, .002], 4)


@item("2-ta", "fire")
def _():
    chain_up(z=.36, col="gold")
    prism("gold", [(.21 * cos(i * TAU / 16), .27 * sin(i * TAU / 16)) for i in range(16)], -.06, .06, None, .02)
    prism("void", [(.14 * cos(i * TAU / 14), .2 * sin(i * TAU / 14)) for i in range(14)], -.07, -.05, None, 0)
    blaze(T(0, -.07, -.12), .06, .26, 4)
    box("gold", .1, .08, .1, T(0, 0, .25), .02)
    tube("gold", [(.2, 0, -.1), (.26, 0, 0), (.2, 0, .1)], .02, 5)


@item("2-tb", "fire")
def _():
    beads("slate2", 14, .27, .27, .052, .24, pi / 2, "fire", 5)
    tube("string", [(0, 0, -.03), (0, 0, -.16)], .012, 4)
    _cross("gold", T(0, -.02, -.5, s=1.15), 1.0, .03)
    ball("fire", .03, T(0, -.04, -.255), 1)


@item("2-tc")
def _():
    A = [pi * 1.5 + .5 + (TAU - 1.0) * i / 20 for i in range(21)]
    tube("gold", [(.32 * cos(a), .012 * sin(i * 2), .32 * sin(a)) for i, a in enumerate(A)], .055, 8)
    for k in range(2):
        tube("bark2" if k else "gold", [((.32 + .035 * cos(i * 1.6 + k * pi)) * cos(a), -.05 + .02 * sin(i * 1.6 + k * pi), (.32 + .035 * cos(i * 1.6 + k * pi)) * sin(a)) for i, a in enumerate(A)], .02, 5)
    for a in (A[0], A[-1]):
        P = Vector((.32 * cos(a), 0, .32 * sin(a)))
        ball("gold", .1, Matrix.Translation(P), 1)
        ball("wine", .04, Matrix.Translation(P + Vector((0, -.09, 0))), 1)


# ---------------------------------------------------------------- the Cathedral
@item("3-wa", lean=LEAN)
def _():
    steel([(.02, -.09, .09, .035, .05), (.35, -.1, .12, .035, .06), (.65, -.06, .14, .03, .05), (.86, .04, .16, .02, .04), (1.0, .17, .175, .008, .003)], "stone", "pale")
    for x in (-1, 1):
        prism("slate", [(0, -.05), (x * .13, -.02), (x * .34, .14), (x * .22, .12), (x * .16, .16), (x * .06, .08)], -.035, .035, None, .01)
    tube("leather", [(0, 0, -.02), (0, 0, -.32)], .044, 7)
    skull(T(0, 0, -.5), "stone", .2, False, 1)


@item("3-wb")
def _():
    tube("wood", [(0, 0, -.8), (.01, 0, 0), (0, 0, .5), (.06, 0, .68), (.2, 0, .74), (.32, 0, .66), (.33, 0, .58)], [.036, .042, .042, .04, .036, .03, .02], 7, None, .002)
    hoop("iron", .035, .01, -.01, .01, T(.33, 0, .55), 10)
    skin("gold", [(.18, .16, .16, 0, .33), (.21, .155, .155, 0, .33), (.3, .11, .11, 0, .33), (.42, .09, .09, 0, .33), (.49, .05, .05, 0, .33), (.52, .02, .02, 0, .33)], 12, None, .001)
    ball("bark2", .05, T(.33, -.02, .17), 1)
    for z in (-.1, -.05, 0, .05):
        ring8("wine", z, .056, .036)


@item("3-aa")
def _():
    for x in (-1, 1):
        P = [(x * .24, .82), (x * .4, 1.12), (x * .7, 1.02), (x * .62, .86), (x * .56, .62), (x * .46, .7), (x * .36, .52)]
        prism("slate", P, .08, .12, None, .006)
        for e in P[2:7:2]:
            tube("stone2", [(x * .26, .07, .84), (e[0], .07, e[1])], [.035, .008], 5)
    trunk("stone2", .3, .19, .0, .9, .88, .96)
    breast("stone", .28)
    lames("stone2", .0, .36, 3, .28, .185, "stone")
    for x in (-1, 1):
        prism("void", [(x * .04, .62), (x * .16, .68), (x * .14, .58)], -.235, -.19, None, 0)
        ball("glow", .02, T(x * .1, -.235, .625), 0)
    fangs("pale", (-.09, -.03, .03, .09), .48, .08, .02)
    prism("void", [(-.12, .5), (.12, .5), (.08, .4), (-.08, .4)], -.222, -.19, None, 0)


@item("3-ab")
def _():
    robe("wine", "gold", torn=.0, trim="gold")
    for x in (-1, 1):
        prism("page", [(x * .07, -.02), (x * .15, -.02), (x * .13, .86), (x * .07, .86)], -.235, -.15, None, .006)
        _cross("wine2", T(x * .11, -.245, .08), .4)
    _cross("ink", T(0, -.235, .42), 1.0)
    band("gold", .19, .15, .86, .08, 14, 0)


@item("3-ta", "fire")
def _():
    prism("slate2", arch(.72, .5, .95, 6, -.1), -.05, .06, None, .02)
    cols = ("wine", "gold", "moss_stone", "leaf2", "gold", "wine", "moss_stone", "wine", "gold")
    k = 0
    for r, (z0, z1) in enumerate(((-.02, .2), (.23, .46), (.49, .72))):
        for c in range(3):
            x0 = -.28 + c * .19
            w = .17
            if r == 2 and c != 1:
                pts = [(x0, z0), (x0 + w, z0), (x0 + w, z1 + .05), (x0 + (.13 if c == 0 else .04), z1 - .04)]
            else:
                pts = [(x0, z0), (x0 + w, z0), (x0 + w, z1), (x0, z1)]
            prism({"wine": "cloth", "gold": "gold", "moss_stone": "weed", "leaf2": "slate"}[cols[k]], pts, -.085, -.03, None, .012)
            k += 1
    prism("gold", [(-.05, .78), (.05, .78), (0, .93)], -.08, -.03, None, .008)
    star("fire", 8, .03, .1, -.1, -.08, T(0, 0, .345))
    ball("fire", .045, T(0, -.09, .345), 1)


@item("3-tb")
def _():
    box("gold", .8, .4, .07, T(0, 0, -.1), .015)
    for x in (-1, 1):
        for y in (-1, 1):
            box("gold", .08, .08, .12, T(x * .33, y * .14, -.2), .01)
    box("gold", .7, .32, .38, T(0, 0, -.03), .015)
    for x in (-.22, 0, .22):
        prism("void", [(x + p, z) for p, z in arch(.15, .15, .9, 4, .02)], -.18, -.1, None, 0)
        ball("bone" if x == 0 else "glow", .045, T(x, -.165, .1), 1)
    prism("gold", [(-.42, .33), (.42, .33), (0, .68)], -.21, .21, None, .012)
    for i in range(5):
        for x in (-1, 1):
            box("bark2", .008, .44, .02, T(x * (.36 - i * .075), 0, .38 + i * .062, ry=x * .69), 0)
    _cross("gold", T(0, 0, .64), .9)
    ball("wine", .05, T(0, -.22, .44), 1)


@item("3-tc")
def _():
    chain_up(z=.34)
    band("gold", .15, .1, .2, .13, 12, 0)
    ball("wine", .045, T(0, -.1, .27), 1)
    o = skin("page", [(-.02, .17, .12), (.12, .18, .13), (.21, .14, .1)], 10, None, .003)
    for x in (-1, 1):
        tube("page", [(x * .085, 0, .04), (x * .11, 0, -.15), (x * .07, 0, -.34)], [.09, .065, .006], 8)
    cracks("bone2", [(-.05, -.125, .16), (-.02, -.13, .08), (-.06, -.12, 0)])


# ---------------------------------------------------------------- the Orchard
@item("4-wa", lean=LEAN)
def _():
    blade([(.02, .07), (.3, .085), (.6, .07), (.8, .05), (1.0, .003)], "bark2", "moss_stone")
    for i in range(6):
        s = -1 if i % 2 else 1
        tube("bark2", [(s * .07, 0, .12 + i * .13), (s * .19, 0, .22 + i * .13)], [.035, .002], 5)
    tube("moss_stone", [(.09 * sin(i * 1.1), -.05 - .02 * cos(i * 1.1), .04 + i * .09) for i in range(10)], [.02] * 9 + [.004], 5)
    for i in range(4):
        prism("weed", [(0, 0), (.06, .03), (.13, 0), (.06, -.04)], -.006, .006, T(.05 * (-1) ** i, -.06, .15 + i * .19, ry=-.5 + i, rz=pi * (i % 2)), 0)
    tube("bark", [(-.19, 0, .07), (-.1, 0, 0), (.1, 0, 0), (.2, 0, .08)], [.02, .045, .045, .015], 6)
    tube("wood", [(0, 0, 0), (0, 0, -.32)], .042, 7)
    ball("gold", .065, T(0, 0, -.35), 1)


@item("4-wb")
def _():
    tube("wood", [(0, 0, -.8), (.02, 0, -.2), (0, 0, .25)], [.034, .045, .055], 7, None, .005)
    for x in (-1, 1):
        tube("wood", [(0, 0, .2), (x * .17, 0, .34), (x * .23, 0, .55), (x * .15, 0, .72)], [.05, .04, .03, .004], 6)
        prism("weed", [(0, 0), (.06, .04), (.15, .0), (.06, -.04)], -.006, .006, T(x * .2, -.02, .46, rz=0 if x > 0 else pi, ry=-.4), 0)
    heart("gold", T(0, -.02, .37), .3)
    cracks("glow", [(0, -.11, .6), (.03, -.12, .52), (-.02, -.115, .45)])
    for i in range(5):
        ring8("leather", -.25 + i * .05, .06, .038)


def heart(col, M, s=.4):
    P = [(0, 0), (.36, .34), (.48, .6), (.42, .82), (.25, .92), (.08, .86), (0, .74), (-.08, .86), (-.25, .92), (-.42, .82), (-.48, .6), (-.36, .34)]
    return prism(col, [(x * s, z * s) for x, z in P], -.24 * s, .24 * s, M, .13 * s, .003)


@item("4-aa")
def _():
    trunk("bark", .33, .2, .0, .9, .88, 1.0)
    for i in range(9):   # slabs of bark
        a = pi + pi * (i + .5) / 9
        prism("bark2" if i % 2 else "wood", [(-.05, .04), (.045, .0), (.055, .4), (.035, .82), (-.03, .86), (-.055, .45)], -.03, .03, Matrix.Translation((.33 * cos(a), .2 * sin(a), 0)) @ Matrix.Rotation(a + pi / 2, 4, 'Z'), .012, .006)
    for x in (-1, 1):
        arm("bark", x, .2, .12, .33, .82, .6)
        for i in range(3):
            tube("bark2", [(x * (.3 + .06 * i), -.03, .9 - .05 * i), (x * (.42 + .07 * i), -.06, 1.04 - .09 * i)], [.035, .003], 5)
    band("iron", .345, .22, .3, .05, 16, 0)
    band("iron", .35, .22, .62, .05, 16, 0)
    ball("moss_stone", .06, T(-.2, -.17, .84), 1, (1.6, 1, .6), .01)


@item("4-ab")
def _():
    robe("rust", "bark2", torn=.16)
    band("gold", .29, .18, .33, .045, 16, 0)
    cracks("wine2", [(-.2, -.18, .7), (-.16, -.2, .5), (-.22, -.2, .2)], [(.18, -.2, .55), (.2, -.21, .3), (.17, -.22, .1)])
    for x, z in ((-.12, .12), (.14, .64), (.22, .02)):
        box("leaf2", .11, .02, .1, T(x, -.215, z, rz=x * .8), .004)


@item("4-ta")
def _():
    chain_up(z=.4)
    prism("wood", [(0, -.38), (.1, -.2), (.15, .02), (.12, .22), (0, .34), (-.12, .22), (-.15, .02), (-.1, -.2)], -.09, .09, None, .06, .004)
    prism("bark", [(-.012, -.3), (.018, -.1), (-.01, .1), (.012, .26), (.03, .26), (.012, .1), (.04, -.1), (.012, -.3)], -.105, -.08, None, 0)
    ball("glow", .03, T(.01, -.1, -.08), 1, (.7, 1, 1.6))
    tube("weed", [(0, 0, .32), (.05, -.02, .42), (.13, -.03, .47)], [.022, .018, .008], 5)
    prism("weed", [(0, 0), (.08, .07), (.22, .03), (.1, -.05)], -.01, .01, T(.1, -.03, .45, ry=-.2), .004)


@item("4-tb")
def _():
    beads("cloth", 13, .27, .27, .06, .26, pi / 2)
    tube("bark2", [(0, 0, 0), (0, 0, -.12)], .014, 4)
    tube("wine", [(0, 0, -.1), (0, 0, -.22), (0, 0, -.33), (0, 0, -.4)], [.012, .07, .095, .02], 8)
    band("gold", .035, .035, -.13, .03, 8, 0)


@item("4-tc")
def _():
    ball("iron", .32, T(0, 0, 0), 2, (1, .9, .95), .004)
    for i in range(5):
        a = pi + (i + .5) * pi / 5
        tube("slate2", [(.33 * cos(a) * sin(t), .3 * sin(a) * sin(t), .315 * cos(t)) for t in (.35, .8, 1.3, 1.8, 2.3, 2.75)], .014, 4)
    tube("bark", [(0, 0, .27), (.01, 0, .38), (.05, 0, .46)], [.035, .026, .034], 6)
    prism("weed", [(0, 0), (.09, .08), (.25, .03), (.11, -.06)], -.01, .01, T(.03, -.02, .4), .004)
    for x in (-1, 1):
        ball("gold", .028, T(x * .17, -.25, .05), 0)
    prism("void", [(-.04, -.16), (.04, -.16), (.02, .1), (-.02, .1)], -.305, -.26, None, 0)


# ---------------------------------------------------------------- the Throne of Ash
@item("5-wa", "fire", lean=LEAN)
def _():
    blade([(.04, .1), (.4, .095), (.75, .08), (1.02, .003)], "slate2", "steel")
    cracks("fire", [(0, -.04, .08), (.015, -.042, .3), (-.015, -.042, .55), (0, -.035, .86)])
    for x in (-1, 1):
        prism("gold", [(0, -.06), (x * .1, -.05), (x * .25, .05), (x * .2, .2), (x * .15, .1), (x * .06, .1), (0, .06)], -.05, .05, None, .012)
    ball("wine", .05, T(0, -.05, .01), 1)
    tube("leather", [(0, 0, -.04), (0, 0, -.33)], .044, 7)
    ball("gold", .07, T(0, 0, -.36), 1)


@item("5-wb")
def _():
    shaft("gold", -.75, .4, .034)
    hoop("gold", .19, .035, -.04, .04, T(0, 0, .6), 18)
    skull(T(0, .0, .44), "bone", .3, True, 2)
    for x in (-1, 1):
        ball("glow", .022, T(x * .045, -.135, .62), 1)
        tube("steel", [(x * (.3 + .05 * cos(a)), 0, .6 + .16 * sin(a)) for a in (-1.1, -.5, 0, .5, 1.1)], .013, 4)
    coronet("gold", "gold", .1, .74, 7, .12, 0, .1, .02)


@item("5-aa")
def _():
    trunk("steel", .33, .2, .0, .9, .86, .98)
    breast("steel")
    lames("steel", .0, .36, 3, .31, .19, "iron")
    for x in (-1, 1):
        pauldron("steel", x, n=3, s=1.1, col2="gold")
    band("steel", .17, .15, .88, .1, 14, 0)
    for i in range(3):
        prism("gold", [(-.035, .52), (.035, .52), (.02, .66 + .06 * (i == 1)), (0, .7 + .06 * (i == 1)), (-.02, .66 + .06 * (i == 1))], -.245, -.21, T((i - 1) * .08, 0, 0), .004)
    box("gold", .25, .05, .06, T(0, -.23, .48), .008)


@item("5-ab")
def _():
    skin("slate2", [(-.2, .44, .2), (.2, .4, .2), (.6, .33, .19), (.82, .22, .16), (.92, .12, .12)], 16, None, .004, .04, (.03, .025, .014))
    skin("void", [(.915, .1, .1), (.93, .09, .09)], 12)
    _cross("gold", T(0, -.21, .12, rx=.03), 2.1)
    for i in range(12):
        a = pi + pi * (i + .5) / 12
        tube("gold", [(.44 * cos(a), .205 * sin(a), -.16), (.445 * cos(a), .21 * sin(a), -.28)], [.014, .02], 4)
    band("gold", .14, .14, .88, .045, 12, 0)


@item("5-ta", "fire")
def _():
    prism("gold", [(-.32, -.2), (.25, -.26), (.3, .02), (.38, .2), (.2, .12), (.12, .42), (.0, .1), (-.14, .36), (-.2, .06), (-.38, .22)], -.05, .05, T(0, 0, 0, ry=.15), .015)
    ball("wine", .07, T(.02, -.06, -.08), 1)
    cracks("fire", [(-.3, -.055, .1), (-.2, -.057, -.02), (-.24, -.057, -.14)], [(.2, -.055, .05), (.16, -.057, -.08), (.23, -.057, -.18)])
    for x, z, r in ((.42, .36, .03), (.34, .46, .02), (.46, .1, .018), (-.3, .4, .022)):
        ball("slate", r, T(x, 0, z), 0)


@item("5-tb")
def _():
    chain_up(z=.32)
    disc("gold", .27, -.05, .05, .02)
    hoop("bark2", .2, .02, -.07, -.04, T(0, 0, .02), 18)
    prism("void", [(-.11, -.13), (-.05, -.09), (0, -.13), (.05, -.09), (.11, -.13), (.11, .08), (.06, .16), (-.06, .16), (-.11, .08)], -.075, -.04, None, .004)
    for x in (-1, 1):
        ball("glow", .026, T(x * .045, -.08, .06), 1)
    box("gold", .1, .08, .08, T(0, 0, .27), .015)
    for i in range(3):   # the lid, open
        tube("gem2", [(.28 + i * .05, 0, .08 + i * .03), (.33 + i * .05, 0, .2 + i * .04), (.29 + i * .05, 0, .32 + i * .04)], [.003, .014, .003], 4)


@item("5-tc")
def _():
    ring_band("gold", .25, .05, .09, -.08)
    box("gold", .4, .24, .3, T(0, 0, .13), .05)
    box("void", .3, .05, .2, T(0, -.1, .18), 0)
    prism("gold", [(-.12, .2), (.12, .2), (.14, .34), (.06, .28), (0, .36), (-.06, .28), (-.14, .34)], -.145, -.1, None, .006)
    for x in (-1, 1):
        ball("wine", .03, T(x * .17, -.12, .28), 1)


# ---------------------------------------------------------------- uniques
@item("u0")
def _():
    coronet("bone", "bone2", .34, .0, 11, .34, 0, .12, .055, .3)
    band("bone2", .35, .31, -.05, .1, 16, 0)
    for i in range(9):
        a = pi + pi * (i + .5) / 9
        ball("gold" if i % 2 else "wine", .035, T(.355 * cos(a), .315 * sin(a), .0), 1)
    skull(T(0, -.3, -.03), "bone", .24, False, 1)


@item("u4")
def _():
    heart("wood", T(0, 0, -.4), .95)
    cracks("glow", [(0, -.23, .3), (.04, -.24, .15), (-.03, -.24, .0), (.02, -.22, -.18)], [(.0, -.24, .08), (.13, -.23, .02), (.2, -.21, .1)])
    for x in (-1, 1):
        tube("bark2", [(x * .03, -.03, .38), (x * .22, -.2, .3), (x * .38, -.18, .08), (x * .2, -.22, -.16), (x * .03, -.2, -.3)], [.03, .028, .022, .018, .005], 5)
    tube("bark", [(0, 0, .3), (.02, 0, .5), (.08, 0, .58)], [.05, .035, .04], 6)
    prism("weed", [(0, 0), (.1, .1), (.28, .05), (.12, -.06)], -.012, .012, T(.05, 0, .5), .005)
    ball("gold", .05, T(0, -.25, .1), 1)


@item("censer", "fire")
def _():
    for i in range(3):
        a = i * TAU / 3 + pi / 6
        _chain([Vector((.24 * cos(a), .24 * sin(a), .3)).lerp(Vector((0, 0, .8)), t / 6) for t in range(7)], "iron")
    hoop("gold", .05, .015, -.015, .015, T(0, 0, .84), 12)
    skin("gold", [(-.3, .13, .13), (-.26, .05, .05), (-.2, .1, .1), (-.05, .25, .25), (.06, .28, .28), (.1, .29, .29), (.11, .25, .25)], 14, None, .001)
    skin("gold", [(.13, .27, .27), (.22, .22, .22), (.34, .12, .12), (.4, .05, .05), (.46, .06, .06), (.5, .01, .01)], 14, None, .001)
    for i in range(9):
        a = i * TAU / 9 + .2
        prism("fire", [(-.03, 0), (.03, 0), (.02, .09), (0, .12), (-.02, .09)], -.012, .012, Matrix.Translation((.245 * cos(a), .245 * sin(a), .15)) @ Matrix.Rotation(a + pi / 2, 4, 'Z') @ Matrix.Rotation(-.5, 4, 'X'), 0)


@item("axe", lean=T(0, 0, 0, ry=.5))
def _():
    shaft("wood", -.75, .6, .045)
    steel([(.02, -.02, .42, .008, .06), (.1, -.03, .5, .03, .09), (.3, -.05, .53, .036, .1), (.48, -.03, .5, .03, .09), (.58, -.02, .4, .008, .06)], "steel", "edge")
    prism("iron", [(-.12, .18), (.1, .14), (.1, .44), (-.12, .4)], -.07, .07, None, .014)
    tube("iron", [(-.1, 0, .29), (-.26, 0, .29)], [.06, .004], 5)
    cracks("wine", [(.3, -.04, .5), (.42, -.036, .38), (.4, -.036, .2)])


@item("halo", "fire")
def _():
    M = T(0, 0, .3, rx=-1.15)
    A = [.5 + (TAU - .55) * i / 22 for i in range(23)]
    tube("fire", [M @ Vector((.36 * cos(a), 0, .36 * sin(a))) for a in A], .034, 7)
    tube("gold", [M @ Vector((.43 * cos(a), 0, .43 * sin(a))) for a in A], .024, 6)
    for i in range(11):
        a = A[i * 2 + 1]
        tube("gold", [M @ Vector((.44 * cos(a), 0, .44 * sin(a))), M @ Vector((.56 * cos(a), 0, .56 * sin(a)))], [.026, .003], 4)
    for x in (-1, 1):
        for i in range(6):
            prism("page" if i % 2 else "bone", [(-.03, 0), (.03, 0), (.045, .2), (0, .42 - .035 * i), (-.04, .2)], -.012, .012, T(x * .06, .05 - .015 * i, -.12, ry=x * (.75 + .24 * i)), .005)


@item("greatsword", "fire", lean=T(0, 0, 0, ry=.5))
def _():
    blade([(.05, .13), (.3, .12), (.34, .15), (.42, .115), (.7, .11), (.74, .14), (.82, .1), (1.1, .003)], "black", "steel")
    cracks("fire", [(0, -.05, .1), (.03, -.05, .35), (-.02, -.05, .6), (0, -.045, .95)])
    skull(T(0, -.03, -.13), "bone", .3, True, 2)
    for x in (-1, 1):
        ball("fire", .024, T(x * .045, -.135, .05), 1)
        tube("bone2", [(x * .1, 0, .05), (x * .28, 0, .05), (x * .36, 0, .2)], [.05, .04, .004], 6)
    tube("leather", [(0, 0, -.1), (0, 0, -.5)], .045, 7)
    ball("iron", .075, T(0, 0, -.53), 1)


@item("keyblade", lean=T(0, 0, 0, ry=.6))
def _():
    tube("steel", [(0, 0, 0), (0, 0, .95)], [.05, .045], 7)
    for z in (.1, .5, .97):
        ring8("iron", z, .07, .05)
    prism("steel", [(.02, .6), (.3, .6), (.3, .7), (.2, .7), (.2, .76), (.3, .76), (.3, .88), (.02, .88)], -.03, .03, None, .01)
    prism("edge", [(.3, .6), (.34, .65), (.3, .7)], -.02, .02, None, 0)
    prism("edge", [(.3, .76), (.35, .82), (.3, .88)], -.02, .02, None, 0)
    tube("steel", [(0, 0, 1.0), (0, 0, 1.12)], [.05, .003], 6)
    tube("gold", [(-.17, 0, .03), (0, 0, 0), (.17, 0, .03)], [.03, .045, .03], 6)
    tube("leather", [(0, 0, 0), (0, 0, -.22)], .042, 7)
    hoop("gold", .12, .035, -.035, .035, T(0, 0, -.35), 16)


@item("cinderplate", "fire")
def _():
    trunk("ink", .33, .2, .0, .9, .86, .98)
    breast("slate2")
    lames("ink", .0, .36, 3, .31, .19, "slate2")
    for x in (-1, 1):
        pauldron("slate2", x, n=3, s=1.1, col2="ink")
        blaze(T(x * .33, 0, .94), .07, .26, 4)
    cracks("fire", [(0, -.23, .82), (.05, -.235, .66), (-.03, -.235, .52), (.03, -.225, .38), (-.02, -.215, .16)], [(-.03, -.235, .55), (-.15, -.23, .5), (-.22, -.21, .38)], [(.05, -.235, .65), (.17, -.23, .7), (.24, -.21, .62)])


@item("tithestaff")
def _():
    shaft("wood", -.85, .3, .036)
    tube("gold", [(0, 0, .28), (0, 0, .55), (.06, 0, .74), (.22, 0, .8), (.35, 0, .7), (.34, 0, .54), (.22, 0, .5), (.17, 0, .59)], [.05, .045, .042, .04, .036, .032, .026, .01], 8)
    prism("gold", [(-.17, .27), (.17, .27), (.17, .33), (-.17, .33)], -.06, .06, None, .01)
    for i, x in enumerate((-.15, -.05, .05, .15)):
        tube("string", [(x, -.05, .28), (x, -.055, .16)], .008, 4)
        prism("bone", [(-.035, .02), (.035, .02), (.04, -.04), (.022, -.12), (0, -.06), (-.022, -.12), (-.04, -.04)], -.02, .02, T(x, -.055, .15 - .03 * (i % 2)), .006)
    ball("wine", .05, T(0, -.05, .42), 1)


@item("paleshroud")
def _():
    robe("shroud", "page", hood=True, sleeves=False, torn=.03, z0=-.25, hem=1.3)
    coronet("gold", "gold", .185, 1.14, 9, .13, .02, .05, .022, .2)
    for x in (-1, 1):
        sheet("page", [[(x * .1, -.24, -.18), (x * .24, -.22, -.22), (x * .36, -.14, -.16)], [(x * .06, -.23, .3), (x * .2, -.21, .3), (x * .3, -.13, .3)], [(x * .04, -.2, .84), (x * .12, -.19, .84), (x * .22, -.12, .82)]], .012, .05)
    ball("gold", .045, T(0, -.225, .8), 1)


@item("houndfang", lean=LEAN)
def _():
    steel([(.04, -.07, .07, .035, .04), (.3, -.05, .085, .035, .04), (.52, .02, .11, .026, .03), (.72, .16, .165, .006, .003)], "bone", "page")
    for i in range(12):
        a = i * TAU / 12
        tube("fur" if i % 2 else "fur2", [(.05 * cos(a), .05 * sin(a), .05), (.1 * cos(a), .1 * sin(a), -.06 - .02 * (i % 3))], [.035, .003], 4)
    tube("leather", [(0, 0, 0), (0, 0, -.28)], .046, 7)
    for i in range(3):
        ring8("bark", -.12 - i * .05, .052, .02)
    ball("bone", .06, T(0, 0, -.31), 1)
    tube("string", [(.04, 0, -.26), (.14, -.02, -.32), (.14, -.02, -.42)], .009, 4)
    tube("bone", [(.14, -.02, -.4), (.15, -.02, -.54)], [.026, .003], 5)


@item("embermantle", "fire")
def _():
    trunk("leaf2", .28, .18, -.2, .84, .9, 1.1, .08, .02)
    skin("wine", [(.36, .46, .27), (.55, .42, .25), (.75, .3, .19), (.88, .16, .14), (.95, .15, .14)], 16, None, .004, .04, (.02, .014, .006))
    skin("void", [(.945, .12, .11), (.96, .11, .1)], 12)
    for i in range(9):
        a = pi + pi * (i + .5) / 9
        blaze(T(.44 * cos(a), .265 * sin(a), .33), .032, .17, 3)
    ball("gold", .055, T(0, -.2, .82), 1)


@item("flychitin")
def _():
    for x in (-1, 1):
        prism("membrane", [(x * .2, .72), (x * .5, .92), (x * .72, .8), (x * .68, .6), (x * .42, .5)], .1, .12, None, .004)
        for e in ((.5, .9), (.7, .79), (.66, .61)):
            tube("chitin2", [(x * .2, .09, .7), (x * e[0], .09, e[1])], [.022, .006], 4)
    trunk("chitin", .32, .21, .0, .9, .92, .7)
    lames("chitin", -.02, .56, 5, .3, .215, "chitin2")
    for x in (-1, 1):
        prism("chitin", [(x * .01, .5), (x * .24, .54), (x * .28, .72), (x * .16, .88), (x * .01, .86)], -.26, -.14, None, .04)
        ball("cloth", .055, T(x * .2, -.18, .88), 1)
        tube("ink", [(x * .3, 0, .8), (x * .44, -.08, .66), (x * .38, -.14, .46)], [.03, .024, .003], 5)
    for i in range(3):
        ball("moss_stone", .025, T(0, -.24 + .01 * i, .42 - i * .11), 0)


@item("ribstaff")
def _():
    tube("wood", [(0, 0, -.85), (0, 0, .1)], [.034, .044], 7, None, .003)
    for i in range(8):
        box("bone" if i % 2 else "bone2", .095, .095, .07, T(0, 0, .08 + i * .08), .02, .002)
    for i in range(3):
        for x in (-1, 1):
            r = .2 - .03 * abs(i - 1)
            tube("bone", [(0, .02, .22 + i * .17), (x * r * .8, .0, .28 + i * .17), (x * r, -.08, .2 + i * .17), (x * r * .55, -.16, .12 + i * .17)], [.03, .028, .024, .008], 6)
    skull(T(0, -.02, .7), "bone", .26, True, 1)
    ball("glow", .05, T(0, -.05, .38), 1)
    for i in range(4):
        ring8("leather", -.3 + i * .05, .055, .038)


@item("collar")
def _():
    R = T(0, 0, .15, rx=.45)
    skin("iron", [(-.07, .34, .32), (-.06, .37, .35), (.06, .37, .35), (.07, .34, .32), (.06, .3, .28), (-.06, .3, .28), (-.07, .34, .32)], 18, R, 0)
    for i in range(12):
        a = i * TAU / 12 + .26
        tube("gold", [R @ Vector((.36 * cos(a), .34 * sin(a), 0)), R @ Vector((.5 * cos(a), .48 * sin(a), .02))], [.04, .003], 5)
    box("gold", .17, .09, .16, T(0, -.38, -.2), .02)
    tube("gold", [(-.05, -.37, -.06), (-.05, -.37, .03), (0, -.37, .07), (.05, -.37, .03), (.05, -.37, -.06)], .018, 6)
    ball("void", .025, T(0, -.43, -.11), 0)
    for x in (-1, 1):
        _chain([(x * (.24 + .03 * i), -.3 - .01 * i, -.02 - i * .075) for i in range(7)], "iron")


@item("hellplate", "fire")
def _():
    trunk("devil2", .33, .2, .0, .9, .86, .98)
    breast("devil")
    lames("devil2", .0, .36, 3, .31, .19, "ink")
    for x in (-1, 1):
        pauldron("devil", x, n=3, s=1.15, col2="devil2")
        tube("bone", [(x * .34, 0, .92), (x * .52, 0, .98), (x * .6, -.03, 1.14), (x * .52, -.05, 1.27)], [.065, .055, .036, .004], 7)
    prism("fire", [(0, .46), (.07, .58), (0, .72), (-.07, .58)], -.265, -.2, None, .014)
    hoop("gold", .11, .016, -.25, -.2, T(0, 0, .59), 12)


@item("ruincrown", "fire")
def _():
    coronet("gold", "gold", .36, -.05, 9, .36, 0, .1, .07, .32)
    band("gold", .37, .33, -.12, .1, 16, 0)
    prism("void", [(-.02, -.13), (.03, -.13), (.01, -.04), (.05, .03), (-.01, .12), (.0, .02), (-.03, -.04)], -.36, -.3, None, 0)
    for i in range(7):
        a = pi + pi * (i + .5) / 7
        ball("wine" if i % 2 else "ink", .045, T(.375 * cos(a), .335 * sin(a), -.06), 1)
    blaze(T(-.13, -.28, .16), .05, .24, 3)
    blaze(T(.2, -.22, .14), .06, .3, 4)


@item("lastmantle")
def _():
    skin("wine", [(-.25, .46, .24), (.1, .42, .23), (.5, .36, .21), (.74, .27, .18), (.84, .16, .14)], 16, None, .004, .03, (.03, .024, .012))
    skin("ink", [(-.24, .15, .05, -.21), (.3, .12, .05, -.2), (.66, .07, .05, -.17)], 8, None, .003)
    skin("page", [(.6, .37, .23), (.66, .38, .24), (.78, .3, .2), (.88, .2, .17), (.93, .17, .15)], 16, None, .008, .05, (.02, .02, .012))
    skin("void", [(.925, .14, .12), (.94, .13, .11)], 12)
    for i in range(9):
        a = pi + pi * (i + .5) / 9
        prism("ink", [(-.016, .03), (.016, .03), (0, -.07)], -.01, .01, T(.355 * cos(a), .235 * sin(a), .73, rz=a + pi / 2, rx=-.5), 0)
    prism("gold", [(-.1, .62), (.1, .62), (.12, .78), (.05, .71), (0, .8), (-.05, .71), (-.12, .78)], -.29, -.24, None, .008)


# ---------------------------------------------------------------- the Abbey
@item("6-wa", lean=T(0, 0, 0, ry=.55))
def _():
    feather(T(0, 0, -.2), 1.15, .17)
    tube("iron", [(0, 0, -.18), (0, 0, -.3), (0, 0, -.44)], [.032, .036, .003], 6)
    ball("ink", .03, T(0, 0, -.42), 0)


@item("6-wb", "fire")
def _():
    shaft("gold", -.85, .3, .032)
    skin("gold", [(.26, .06, .06), (.32, .14, .14), (.44, .18, .18), (.5, .17, .17)], 12, None, .001)
    skin("gold", [(.53, .18, .18), (.62, .13, .13), (.72, .05, .05), (.8, .012, .012)], 12, None, .001)
    for i in range(8):
        a = i * TAU / 8 + .2
        box("fire", .05, .03, .035, T(.165 * cos(a), .165 * sin(a), .435, rz=a + pi / 2), 0)
    for x in (-1, 1):
        tube("iron", [(x * .05, 0, .78), (x * .09, 0, .9), (x * .03, 0, 1.02)], [.012, .02, .003], 5)
        _chain([(x * (.18 + .01 * i), -.02, .48 - i * .055) for i in range(6)], "gold")


@item("6-aa")
def _():
    skin("black", [(-.2, .44, .24), (.1, .4, .22), (.38, .27, .19), (.52, .2, .18)], 16, None, .004, .05, (.024, .02, .01))
    cowl("black", T(0, .01, .42), .92, w=.33, peak=.1)
    ball("gold", .05, T(0, -.22, .4), 1)
    for x in (-1, 1):
        ball("glow", .022, T(x * .06, -.12, .68), 0)


@item("6-ab")
def _():
    robe("canvas", "inset", torn=.05)
    for P in ([(-.2, -.18, .72), (-.18, -.2, .5), (-.21, -.21, .3), (-.2, -.22, .2)], [(.12, -.2, .5), (.15, -.21, .3), (.12, -.225, .1), (.13, -.235, .0)], [(.24, -.16, .3), (.26, -.18, .15), (.25, -.19, .08)]):
        tube("ink", P, [.05, .034, .028, .004][:len(P)] if len(P) == 4 else [.045, .026, .004], 5)
    band("string", .285, .18, .34, .05, 16, 0)
    tube("string", [(.05, -.19, .34), (.07, -.22, .15), (.06, -.22, .02)], .016, 5)


@item("6-ta")
def _():
    chain_up(z=.18, h=.5)
    tube("iron", [(-.26, 0, 0), (.26, 0, 0)], .17, 12)
    for x in (-.2, .2):
        tube("steel", [(x - .035, 0, 0), (x + .035, 0, 0)], .185, 12)
        for i in range(5):
            a = pi + i * pi / 4
            ball("iron", .022, T(x, .19 * sin(a), .19 * cos(a)), 0)
    tube("void", [(.255, 0, 0), (.264, 0, 0)], .13, 12)
    box("rust", .11, .06, .14, T(0, -.17, -.07), .015)
    ball("void", .02, T(0, -.205, .01), 0)


@item("6-tb", lean=T(0, 0, 0, ry=-.7))
def _():
    disc("slate", .23, -.015, .02, .25, 18, .004)
    hoop("gold", .27, .04, -.045, .045, T(0, 0, .25), 20)
    for z, l in ((.32, .22), (.25, .27), (.18, .18)):
        box("page", l, .006, .018, T(-.01, -.018, z, ry=.7), 0)
    prism("page", [(-.17, .33), (-.08, .43), (-.06, .4), (-.14, .31)], -.022, -.014, None, 0)
    ring8("gold", -.08, .05, .07)
    tube("wood", [(0, 0, -.04), (0, 0, -.42)], [.036, .05], 7)
    ball("gold", .055, T(0, 0, -.43), 1)


@item("6-tc")
def _():
    P = [((.32 + .045 * sin(i * 2.3) + (.1 if i == 0 else 0)) * cos(i * TAU / 20), (.32 + .045 * sin(i * 2.3)) * sin(i * TAU / 20)) for i in range(20)]
    prism("wine", P, -.09, .03, None, .035)
    hoop("wine2", .23, .022, -.115, -.05, T(), 20)
    prism("wine2", [(-.1, -.12), (.1, -.12), (.1, .13), (0, .1), (-.1, .13)], -.115, -.07, None, .01)
    box("wine2", .02, .03, .2, T(0, -.11, -.1), 0)
    _cross("cloth", T(0, -.115, -.1), .5)


@item("ledgerchain")
def _():
    book("bark", .4, .46)
    chain_up(.4, .5, .4, "steel")
    for x in (-1, 1):
        _chain([(x * (.1 + .07 * i), -.16 - .01 * i, .2 + .02 * i - .09 * sin(i)) for i in range(6)], "steel")
    box("gold", .13, .06, .15, T(0, -.15, .1), .015)
    ball("void", .022, T(0, -.185, .18), 0)


@item("rquill", lean=T(0, 0, 0, ry=.55))
def _():
    feather(T(0, 0, -.2), 1.15, .17)
    tube("wine", [(0, 0, -.1), (0, 0, -.28), (0, 0, -.44)], [.032, .034, .003], 6)
    ring8("gold", -.12, .042, .04)
    ball("cloth", .04, T(0, 0, -.46), 1, (1, 1, 1.3))
    for x, z in ((-.05, -.6), (.04, -.7)):
        ball("cloth", .022, T(x, 0, z), 0)


@item("rcoat")
def _():
    trunk("wine2", .31, .19, -.2, .92, .84, 1.2, .03, .02)
    for x in (-1, 1):
        arm("wine2", x, .5, .1, .31, .84, .35, 1.1, 0, "bark")
        prism("wine", [(x * .02, .5), (x * .14, .66), (x * .2, .9), (x * .06, .93)], -.225, -.16, None, .008)
        for i in range(8):
            box("page", .035, .012, .012, T(x * .17, -.205 - .004 * i, .55 - i * .085, ry=x * .3), 0)
    prism("ink", [(-.012, -.15), (.012, -.15), (.012, .55), (-.012, .55)], -.225, -.17, None, 0)
    for i in range(4):
        ball("gold", .026, T(.045, -.215, .46 - i * .13), 1)
    for x in (-1, 1):
        prism("page", [(-.06, 0), (.06, 0), (.065, .13), (-.055, .12)], -.012, .012, T(x * .2, -.2, -.04, rz=x * .6, ry=x * .15), .003)


@item("rledger")
def _():
    book("wine", .42, .5, True, True)
    for x in (-1, 1):
        for z in (-.02, .5):
            box("gold", .08, .05, .05, T(x * .42, -.1, z - .02, rz=-x * .24), .01)
    sheet("wine", [[(-.03, -.09, -.22), (.03, -.09, -.2)], [(-.025, -.075, .02), (.025, -.075, .02)]], .01, .03)
    tube("wine", [(.27, -.13, .2), (.27, -.135, .06), (.27, -.135, .02)], [.02, .014, .022], 5)


def _made(key, f, glow, lean):
    def make(out):
        reset(700 + sum(map(ord, key)) % 250)
        f()
        if lean is not None:
            for o in parts:
                o.data.transform(lean)
        finish("i_" + key, out + "/i_" + key + ".glb", grime=0, dist=.5, shade=.6, scars=.2, glow=glow, gain=1.35)
    make.__name__ = "i_" + key
    return make


ALL = tuple(_made(k, *v) for k, v in ITEMS.items())
