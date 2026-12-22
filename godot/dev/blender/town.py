"""The town: every building with a trade, the houses of the valley, the wall, a gate's arch. Fronts look to -y.
Sizes are in metres or so; the game scales each to the height it wants."""
import math
from mathutils import Vector, Matrix
from kit import *

R = math.pi / 2


def slates(half, y0, y1, z0, rise, M=None, rows=5, per=6, cols=("roof", "roof", "roof2"), gaps=.05, over=.25, thick=.09, inset=.5):
    """A pitched roof, its ridge along y: overlapping slates, a few slipped or gone."""
    M = M or Matrix()
    s = math.atan2(rise, half)
    ln = math.hypot(half, rise) + over
    prism("soot", [(-half, z0 - .02), (half, z0 - .02), (0, z0 + rise - .06)], y0 + inset, y1 - inset, M, 0)
    w = (y1 - y0) / per
    for x in (-1, 1):
        for r in range(rows):
            for c in range(per):
                if rnd.random() < gaps and 0 < r < rows - 1:
                    continue
                d = ln * (r + .5) / rows - over   # up the slope from the eaves
                at = M @ T(x * (half - d * math.cos(s)), y0 + w * (c + .5), z0 + d * math.sin(s) + .03) @ Matrix.Rotation(-x * (R - s - .07 + rnd.uniform(-.03, .03)), 4, 'Y') @ Matrix.Rotation(rnd.uniform(-.04, .04), 4, 'X')
                box(rnd.choice(cols), thick, w * .98, ln / rows * 1.25, at @ T(0, 0, -ln / rows * .62), 0, .012)
    box(cols[-1], .2, y1 - y0 + .1, .16, M @ T(0, (y0 + y1) / 2, z0 + rise - .02), .03, .01, .6, 1)


def spire(w, z0, h, col="roof", n=4, M=None, rows=4, turn=None):
    """A pointed roof on n sides, in courses that step in."""
    M = M or Matrix()
    a0 = math.pi / n if turn is None else turn
    for i in range(rows):
        t0, t1 = i / rows, (i + 1) / rows
        r0, r1 = w * (1 - t0) * 1.0 + .06, w * (1 - t1) + .03
        rings(col if i % 2 else "roof2", [[Vector((r * math.cos(a0 + k * math.tau / n), r * math.sin(a0 + k * math.tau / n), z)) for k in range(n)] for z, r in ((z0 + h * t0 - .05, r0), (z0 + h * t0 + .03, r0), (z0 + h * t1, r1))], M, 0, .01)


def finial(M, s=1.0, cross=True):
    if cross:
        X = M @ Matrix.Scale(s, 4)
        prism("iron", [(-.05, 0), (.05, 0), (.04, .42), (.24, .42), (.24, .52), (.04, .52), (.04, .82), (-.04, .82), (-.04, .52), (-.24, .52), (-.24, .42), (-.04, .42)], -.04, .04, X, 0)
    else:
        rings("iron", [[Vector((r * s * math.cos(k * math.tau / 4), r * s * math.sin(k * math.tau / 4), z * s)) for k in range(4)] for z, r in ((0, .06), (.2, .11), (.8, .005))], M)


def pane(M, w, h, light="window", pointed=True, frame="stone2", deep=.1):
    """A window on a wall facing -y: a frame, a lit pane, lead bars. M puts its sill's middle on the wall."""
    o = arch(w + .26, h * .62, .95, 3, -.1) if pointed else [(-w / 2 - .13, -.1), (w / 2 + .13, -.1), (w / 2 + .13, h + .12), (-w / 2 - .13, h + .12)]
    i = arch(w, h * .62, .95, 3, 0) if pointed else [(-w / 2, 0), (w / 2, 0), (w / 2, h), (-w / 2, h)]
    f = prism(frame, o, -deep, .06, M, .015)
    cut(f, prism(light, i, -1, -deep * .55, M, 0, keep=False))
    top = h * .62 + w * .62 if pointed else h
    box("iron", .045, .03, top, M @ T(0, -deep * .75, 0), 0)
    for z in (.33, .62):
        box("iron", w, .03, .04, M @ T(0, -deep * .75, h * z), 0)


def door(M, w, h, pointed=True, light=None):
    o = arch(w + .4, h * .68, .95, 4, 0) if pointed else [(-w / 2 - .2, 0), (w / 2 + .2, 0), (w / 2 + .2, h + .2), (-w / 2 - .2, h + .2)]
    i = arch(w, h * .68, .95, 4, 0) if pointed else [(-w / 2, 0), (w / 2, 0), (w / 2, h), (-w / 2, h)]
    f = prism("stone2" if pointed else "beam", o, -.16, .1, M, .025, .006)
    cut(f, prism("void", i, -1, -.02, M, 0, keep=False))
    n = max(3, int(w / .26))
    for k in range(n):
        x = -w / 2 + w * (k + .5) / n
        hh = h * .68 + (w * .78 * (1 - (2 * abs(x) / w) ** 1.6) if pointed else h * .32)
        box("wood", w / n * .9, .06, max(.2, hh - .06), M @ T(x, -.05, .02), .008, .006)
    for z in (.22, .6):
        box("iron", w * .96, .04, .07, M @ T(0, -.09, h * z), 0)
    ball("gold", .05, M @ T(w * .3, -.12, h * .42), 0)
    box("stone2", w + .5, .4, .12, M @ T(0, -.25, -.04), .02, .01)


def stones(M, w, h, n, r=(.22, .5)):
    """A few blocks standing proud of a wall that faces -y."""
    for _ in range(n):
        box(rnd.choice(("stone2", "pale", "stone")), rnd.uniform(*r), .08, rnd.uniform(.14, .24), M @ T(rnd.uniform(-w / 2, w / 2), 0, rnd.uniform(.15, h)), 0, .012)


def buttress(M, h, w=.5, d=.55):
    """A stepped buttress against a wall facing -y."""
    box("stone2", w * 1.2, d * 1.25, .35, M @ T(0, -d * .4), .04, .015)
    box("stone", w, d, h * .55, M @ T(0, -d * .38), .035, .012, .97)
    prism("stone2", [(-w / 2, 0), (w / 2, 0), (w / 2, .1), (-w / 2, .1)], -d * .95, .05, M @ T(0, 0, h * .55), .02)
    box("stone", w * .82, d * .6, h * .4, M @ T(0, -d * .2, h * .58), .03, .012, .95)
    rings("stone2", [[Vector(p) for p in ((-w * .45, -d * .55, 0), (w * .45, -d * .55, 0), (w * .45, .05, 0), (-w * .45, .05, 0))], [Vector(p) for p in ((-w * .45, .0, .3), (w * .45, .0, .3), (w * .45, .05, .3), (-w * .45, .05, .3))]], M @ T(0, 0, h * .97))


def four(f):
    """Calls f with each side's turn (front, right, back, left)."""
    for q in range(4):
        f(q, Matrix.Rotation(q * R, 4, 'Z'))


def pinnacle(M, s=1.0):
    P = M @ Matrix.Scale(s, 4)
    box("stone", .46, .46, .6, P, .03, .008)
    for q in range(4):
        prism("stone2", [(-.26, 0), (.26, 0), (0, .36)], -.29, -.2, P @ T(0, 0, .58, rz=q * R), 0)
    box("stone", .38, .38, 1.1, P @ T(0, 0, .58), 0, .008, .06)


def timber(w, d, h, M=None, cross=True, wall="plaster"):
    """A plastered storey in a frame of dark beams."""
    M = M or Matrix()
    box(wall, w, d, h, M, 0)
    for x in (-1, 1):
        for y in (-1, 1):
            box("beam", .2, .2, h, M @ T(x * w / 2, y * d / 2), .02, .012)
    for q, (a, b) in enumerate(((w, d), (d, w), (w, d), (d, w))):
        S = M @ T(rz=q * R) @ T(0, -b / 2)
        for z in (0, h - .16):
            box("beam", a, .14, .17, S @ T(0, 0, z), .015, .01)
        for x in (-.2, .22):
            box("beam", .13, .1, h, S @ T(a * x * 1.2, -.01), 0, .01)
        if cross:
            for x in (-1, 1):
                ln = math.hypot(a * .24, h - .3)
                box("beam", .11, .08, ln, S @ T(x * a * .49, -.01, .14, ry=-x * math.atan2(a * .24, h - .3)), 0, .008)


def chimney(M, h, w=.6, smoke=True):
    box("stone2", w * 1.15, w * 1.15, h * .3, M, .035, .015, .95)
    walls(w, w, h * .72, M @ T(0, 0, h * .28), .9, course=.36, long=.36)
    box("stone2", w * 1.12, w * 1.12, .18, M @ T(0, 0, h - .06), .03, .01)
    box("soot", w * .6, w * .6, .06, M @ T(0, 0, h + .1), 0)


def base(w, d, h=.25, y=0):
    box("stone2", w, d, h, T(0, y), .05, .02, .98)


def barrel(M, s=1.0, top="soot"):
    B = M @ Matrix.Scale(s, 4)
    rings("wood", [[Vector((r * math.cos(k * math.tau / 8), r * math.sin(k * math.tau / 8), z)) for k in range(8)] for z, r in ((0, .3), (.4, .38), (.85, .3))], B)
    for z, r in ((.14, .35), (.62, .37)):
        rings("iron", [[Vector((q * math.cos(k * math.tau / 8), q * math.sin(k * math.tau / 8), z + d)) for k in range(8)] for d, q in ((0, r), (.08, r))], B)
    rings(top, [[Vector((.25 * math.cos(k * math.tau / 8), .25 * math.sin(k * math.tau / 8), z)) for k in range(8)] for z in (.84, .87)], B)


def crate(M, s=.6):
    box("soot", s * .94, s * .94, s * .97, M, 0)
    for k in range(4):
        box("wood", s * .235, s * .97, s * .05, M @ T(s * (k - 1.5) * .245, 0, s * .94), 0, .004)
    for q in range(4):
        S = M @ T(rz=q * R)
        for k in range(4):
            box("wood", s * .235, s * .05, s * .96, S @ T(s * (k - 1.5) * .245, -s * .465, 0), 0, .004)
        box("beam", s * 1.04, .04, s * .16, S @ T(0, -s / 2, .0), 0)
        box("beam", s * 1.04, .04, s * .16, S @ T(0, -s / 2, s * .85), 0)
        box("beam", s * .14, .035, s * 1.25, S @ T(-s * .42, -s / 2, .06, ry=.78), 0)


def lantern(M, s=1.0):
    L = M @ Matrix.Scale(s, 4)
    box("iron", .06, .5, .06, L @ T(0, -.22, .3), 0)
    box("window", .16, .16, .24, L @ T(0, -.42, 0), 0)
    rings("iron", [[Vector((x * r, y * r - .42, z)) for x, y in ((-1, -1), (1, -1), (1, 1), (-1, 1))] for z, r in ((.24, .14), (.36, .02))], L)
    box("iron", .22, .22, .04, L @ T(0, -.42, -.04), 0)


def done(name, out, light="window", moss=.45, gain=1.7, **k):   # the town is seen from afar and at night: lighter paint
    finish(name, out + "/" + name + ".glb", moss=moss, glow=light, dist=1.5, sink=0, gain=gain, shade=.55, **k)


# ---------------------------------------------------------------- the trades
def bell_tower(out):
    """The bell tower: buttressed, narrow, an open belfry (its bell swings in the game) and a steep spire."""
    reset(401)
    base(5.4, 5.4)
    walls(3.7, 3.7, 8.1, T(0, 0, .2), .93)

    def side(q, M):
        F = M @ T(0, -1.85)
        stones(M @ T(0, -1.82), 2.6, 5, 9)
        box("stone2", 3.9, .2, .22, M @ T(0, -1.82, 4.4), .03)
        for x in (-1, 1):
            buttress(M @ T(x * 1.62, -1.75, .1), 5.6, .55, .6)
        if q == 0:
            door(F @ T(0, .0, .25), 1.2, 2.2)
            skull(F @ T(0, -.05, 3.0), "bone", .75, True, 1)
        else:
            pane(F @ T(0, .0, 2.0), .6, 1.5)
        pane(F @ T(0, .04, 5.4), .62, 1.7)
        # belfry arch
        for x in (-1, 1):
            box("stone", .62, .62, 2.3, M @ T(x * 1.44, -1.44, 8.5), .04, .01)
            box("stone2", .74, .74, .16, M @ T(x * 1.44, -1.44, 9.75), .02)
        a = prism("stone", [(-1.7, 10.2), (1.7, 10.2), (1.7, 11.05), (-1.7, 11.05)], -1.72, -1.4, M, .02)
        cut(a, prism("stone", arch(1.9, 9.9, .8, 4, 8), -3, 0, M, 0, keep=False))
        prism("stone2", [(-1.0, 11.1), (1.0, 11.1), (0, 12.3)], -1.95, -1.6, M, .03)
        prism("void", arch(.42, 11.45, .9, 2, 11.2), -1.97, -1.9, M, 0)
        pinnacle(M @ T(1.72, -1.72, 11.0), .9)
    four(side)
    box("stone2", 4.1, 4.1, .32, T(0, 0, 8.25), .06, .012)
    box("beam", .2, 3.0, .2, T(0, 0, 10.35), 0)
    box("stone2", 3.9, 3.9, .24, T(0, 0, 10.95), .04)
    spire(2.45, 11.2, 4.4)
    finial(T(0, 0, 15.5), 1.2)
    done("bell_tower", out, seed=61)


def temple(out):
    """The temple: a tall nave, a burning rose window between two thin towers, flying buttresses down the sides."""
    reset(403)
    base(7.4, 9.6)
    W, D, H = 4.0, 7.6, 4.6
    walls(W, D, H, T(0, .3, .2), 1, sides=(1, 2, 3))
    yf = .3 - D / 2
    z = .2 + H
    f = prism("inset", [(-2.15, .2), (2.15, .2), (2.15, z), (0, z + 3.3), (-2.15, z)], yf - .26, yf + .2, None, 0)
    bricks([(.2, -2.15, 2.15, yf - .26), (z, -2.15, 2.15, yf - .26), (z + 3.2, -.07, .07, yf - .26)], hole=(0, 5.0, 1.3))
    tube('stone2', [(-2.2, yf - .2, z), (0, yf - .2, z + 3.38), (2.2, yf - .2, z)], .13, 4)
    n = 12
    cz = 5.0
    cut(f, prism("inset", [(1.02 * math.cos(math.tau * i / n), cz + 1.02 * math.sin(math.tau * i / n)) for i in range(n)], yf - 1, yf - .12, None, 0, keep=False))
    prism("rose", [(1.0 * math.cos(math.tau * i / n), cz + 1.0 * math.sin(math.tau * i / n)) for i in range(n)], yf - .16, yf - .1, None, 0)
    for i in range(n):
        a0, a1 = math.tau * i / n, math.tau * (i + 1) / n
        prism("pale", [(r * math.cos(a), cz + r * math.sin(a)) for r, a in ((1.0, a0), (1.2, a0), (1.2, a1), (1.0, a1))], yf - .4, yf - .2, None, .015)
        prism("stone2" if i % 2 else "stone", [(q * math.cos(a), cz + q * math.sin(a)) for q, a in ((1.18, a0 + .02), (1.72, a0 + .02), (1.72, a1 - .02), (1.18, a1 - .02))], yf - .33, yf - .2, None, .015)
    for i in range(6):   # tracery
        a = math.tau * i / 6 + .26
        tube("stone2", [(.24 * math.cos(a), yf - .24, cz + .24 * math.sin(a)), (1.02 * math.cos(a), yf - .24, cz + 1.02 * math.sin(a))], .055, 4)
        b = a + math.tau / 12
        ball("stone2", .13, T(.66 * math.cos(b), yf - .2, cz + .66 * math.sin(b)), 0, (1, .4, 1))
    skull(T(0, yf - .2, cz - .3), "bone", .52, False, 1)
    door(T(0, yf - .28, .3), 1.5, 2.7)
    for w, y in ((2.5, -.42), (3.0, -.32)):
        a = prism("stone2" if w < 2.8 else "stone", arch(w, 2.05, .95, 5, .2), yf + y - .1, yf + y + .15, None, .03)
        cut(a, prism("inset", arch(w - .44, 2.05, .95, 5, 0), yf - 3, yf + 3, None, 0, keep=False))
    slates(2.3, yf + .2, .3 + D / 2 + .15, z - .05, 3.2, None, 5, 6)
    finial(T(0, yf - .05, z + 3.2), 1.3)
    for x in (-1, 1):
        t = T(x * 2.35, yf - .1)
        walls(1.05, 1.05, 6.2, t @ T(0, 0, .2), .96, long=.6)
        for zz in (2.2, 4.4, 6.3):
            box("stone2", 1.2, 1.2, .18, t @ T(0, 0, zz), .03)
        for zz in (2.8, 4.9):
            prism("void", arch(.3, zz + .8, .9, 2, zz), -.56, -.49, t, 0)
        for q in range(4):
            prism("stone2", [(-.5, 6.45), (.5, 6.45), (0, 7.2)], -.58, -.42, t @ T(rz=q * R), 0)
        spire(.72, 6.5, 2.8, M=t, rows=3)
        finial(t @ T(0, 0, 9.25), .7)
        for y in (-1.3, .7, 2.7):   # side windows, buttresses and their flying arms
            S = T(x * W / 2, y, 0, rz=x * R)
            pane(S @ T(0, 0, 1.7), .7, 2.3, "rose")
            if y > -1:
                box("stone2", .6, .6, .4, T(x * 3.2, y - 1.0, .15), .04, .01)
                box("stone", .46, .46, 3.1, T(x * 3.2, y - 1.0, .4), .035, .01, .92)
                pinnacle(T(x * 3.2, y - 1.0, 3.4), .72)
                tube("stone", [(x * 3.15, y - 1.0, 3.1), (x * 2.6, y - 1.0, 3.95), (x * 1.95, y - 1.0, 4.4)], .15, 4)
        stones(T(x * W / 2, .6, 0, rz=x * R), 5.5, 4, 7)
    box("roof2", .5, .5, .5, T(0, 1.2, z + 3.0), .03)
    spire(.42, z + 3.4, 1.9, M=T(0, 1.2, 0), rows=2)
    done("temple", out, "rose", seed=63)


def barracks(out):
    """The war hall: a squat keep with broken battlements, two towers, hung banners, racks at the door."""
    reset(405)
    base(8.4, 7.6)
    walls(5.2, 4.8, 4.6, T(0, .5, .2), .97)
    box("stone2", 5.6, 5.2, .3, T(0, .5, 4.7), .04)

    def crenel(cx, cy, w, d, z, n, skip=()):
        k = 0
        for q in range(4):
            a, b = ((w, d), (d, w))[q % 2]
            for i in range(n):
                k += 1
                if k in skip:
                    continue
                box("stone", a / n * .58, .34, .62 if k % 5 else .36, T(cx, cy, z, rz=q * R) @ T(-a / 2 + a * (i + .5) / n, -b / 2 + .17), .03, .012)
    crenel(0, .5, 5.6, 5.2, 4.98, 5, (3, 14))
    slates(1.9, -.9, 2.4, 5.0, 1.8, None, 3, 4, ("tile", "tile2", "tile"))
    prism("plaster", [(-1.85, 5.0), (1.85, 5.0), (0, 6.75)], -.7, -.5, None, 0)
    box("beam", .15, .1, 1.7, T(0, -.72, 5.0), 0)
    for x in (-1, 1):
        t = T(x * 2.75, -1.75)
        walls(1.8, 1.8, 6.4, t @ T(0, 0, .2), .94, long=.8)
        box("stone2", 2.05, 2.05, .28, t @ T(0, 0, 6.5), .04)
        crenel(x * 2.75, -1.75, 2.0, 2.0, 6.76, 3, (5,) if x > 0 else (2, 8))
        stones(t @ T(0, -.88), 1.3, 5, 6)
        prism("void", arch(.22, 5.3, .9, 2, 4.6), -.98, -.8, t, 0)
        pane(t @ T(0, -.86, 2.9), .4, .9, pointed=True)
        # banner with a skull
        B = T(x * 1.45, -1.98, 0)
        box("beam", .9, .08, .09, B @ T(0, -.04, 4.25), 0)
        prism("cloth", [(-.38, 4.25), (.38, 4.25), (.38, 2.7), (.2, 2.95), (0, 2.45), (-.2, 2.95), (-.38, 2.7)], -.06, -.02, B, 0, .012)
        skull(B @ T(0, -.02, 3.25), "bone", .44, False, 1)
        # torches
        tube("beam", [(x * .98, -2.0, 2.1), (x * .98, -2.35, 2.6)], .05, 5)
        ball("window", .13, T(x * .98, -2.38, 2.72), 0, (1, 1, 1.6))
    door(T(0, -1.95, .25), 1.5, 2.3)
    box("iron", .12, .08, 1.6, T(-.2, -2.02, 3.2, ry=.78), 0)   # crossed blades over the door
    box("iron", .12, .08, 1.6, T(.95, -2.02, 3.2, ry=-.78), 0)
    for x in (-1, 1):
        S = T(x * 2.55, 1.2, 0, rz=x * R)
        pane(S @ T(0, .02, 2.2), .5, 1.2)
        stones(S, 3, 4, 7)
    # a rack of spears and stakes at the front
    for x in (-1, 1):
        box("beam", 1.3, .1, .1, T(x * 2.75, -3.2, .95), 0)
        for k in range(4):
            tube("wood", [(x * 2.75 - .5 + k * .33, -3.45, .2), (x * 2.75 - .5 + k * .33, -3.12, 2.1)], .035, 4)
            rings("steel", [[Vector((r * math.cos(i * R), r * .5 * math.sin(i * R), z)) for i in range(4)] for z, r in ((0, .03), (.12, .09), (.42, .005))], T(x * 2.75 - .5 + k * .33, -3.12, 2.08))
    done("barracks", out, seed=65)


def library(out):
    """The library: an eight-sided reading tower full of lit windows, a hall beside it, books piled at the step."""
    reset(407)
    base(7.4, 6.4)
    t = T(1.1, -.3)
    ap = 1.75   # the tower's apothem
    rad = ap / math.cos(math.pi / 8)
    ring = lambda z, r: [Vector((r * math.cos((k + .5) * math.tau / 8), r * math.sin((k + .5) * math.tau / 8), z)) for k in range(8)]
    rings("inset", [ring(.2, rad * 1.04), ring(7.6, rad * .97)], t)
    for z, r in ((3.3, 1.07), (6.9, 1.07), (7.5, 1.12)):
        rings("stone2", [ring(z, rad * r * .97), ring(z + .08, rad * r), ring(z + .24, rad * r)], t)
    for k in range(8):
        S = t @ T(rz=k * math.tau / 8)
        e = ap * math.tan(math.pi / 8)
        bricks([(.2, -e * 1.04, e * 1.04, -ap * 1.04), (7.6, -e * .97, e * .97, -ap * .97)], M=S, long=.75)
        if k == 0:
            door(S @ T(0, -ap * 1.02, .25), .95, 1.9)
        elif k != 6:
            pane(S @ T(0, -ap * 1.035, 1.1), .6, 1.6)
        pane(S @ T(0, -ap * 1.005, 4.0), .72, 2.4)
        box("stone2", .24, .3, 7.2, t @ T(rz=(k + .5) * math.tau / 8) @ T(0, -rad * 1.0, .2), .03, .01, .9)
    spire(rad * 1.2, 7.7, 3.6, n=8, M=t, rows=5)
    finial(t @ T(0, 0, 11.2), 1.1, False)
    # the hall
    h = T(-1.85, .5)
    walls(2.7, 4.6, 3.6, h @ T(0, 0, .2), 1, sides=(0, 2, 3))
    bricks([(3.7, -1.4, 1.4, -2.45), (5.6, -.05, .05, -2.45)], M=h)
    prism("stone", [(-1.45, 3.7), (1.45, 3.7), (0, 5.7)], -2.45, -2.1, h, .04)
    prism("stone", [(-1.45, 3.7), (1.45, 3.7), (0, 5.7)], 2.1, 2.45, h, .04)
    slates(1.5, -2.2, 2.2, 3.7, 1.95, h, 4, 5)
    pane(h @ T(0, -2.3, 1.2), 1.0, 2.5)
    pane(h @ T(0, -2.44, 4.15), .4, .8)
    for y in (-1.2, .1, 1.4):
        pane(h @ T(-1.33, y, 1.2, rz=-R), .62, 2.0)
    for y in (-1.85, -.55, .75, 2.05):
        buttress(h @ T(-1.32, y, .1, rz=-R), 3.0, .4, .45)
    # an owl-eyed sign and books by the door
    for i, (x, w) in enumerate(((2.35, .5), (2.4, .42), (2.32, .46), (2.38, .36))):
        box(("cloth", "leather", "moss_stone", "leather")[i], w, .34, .12, T(x, -2.55, .24 + i * .125, rz=i * .5), .01)
        box("page", w * .9, .355, .07, T(x, -2.55, .265 + i * .125, rz=i * .5), 0)
    lantern(t @ T(-.85, -1.85, 2.4))
    done("library", out, seed=67)


def forge(out):
    """The forge: an open smithy under a sooty roof, a great cone of a furnace with fire in its mouth, an anvil."""
    reset(409)
    base(7.8, 6.2)
    # furnace
    F = T(1.75, .1)
    ring = lambda z, r: [Vector((r * math.cos((k + .5) * math.tau / 9), r * math.sin((k + .5) * math.tau / 9), z)) for k in range(9)]
    body = rings("stone", [ring(.2, 1.65), ring(1.4, 1.6), ring(2.8, 1.25), ring(4.2, .75), ring(6.2, .55)], F, 0, .03)
    cut(body, prism("soot", arch(1.15, .95, .8, 4, .45), -3, -.7, F, 0, keep=False))
    prism("furnace", arch(1.1, .95, .8, 4, .45), -.78, -.72, F, 0)
    a = prism("stone2", arch(1.7, .95, .8, 5, .2), -1.85, -1.3, F, .04, .01)
    cut(a, prism("soot", arch(1.14, .95, .8, 4, .45), -5, 5, F, 0, keep=False))
    for z, r in ((2.0, 1.52), (3.5, 1.08), (6.1, .66)):
        rings("iron" if z < 5 else "stone2", [ring(z, r), ring(z + .16, r - .01)], F)
    rings("furnace", [ring(6.2, .4), ring(6.3, .38)], F)
    for i in range(16):
        k = rnd.uniform(0, math.tau)
        z = rnd.uniform(.5, 3.6)
        q = 1.62 - max(0, z - 1.4) * .27
        box(rnd.choice(("stone2", "pale")), .42, .1, .22, F @ T(rz=k) @ T(0, -q, z, rx=-.2 if z > 1.4 else 0), 0, .015)
    # smithy: back walls, posts, roof
    walls(3.5, .4, 2.7, T(-1.7, 2.0, .2), long=.7)
    walls(.4, 3.6, 2.7, T(-3.25, .3, .2), long=.7)
    stones(T(-3.45, .3, 0, rz=-R), 3, 2.5, 7)
    for x, y in ((-3.2, -1.7), (.05, -1.7), (.05, 1.9)):
        box("beam", .24, .24, 2.75, T(x, y, .2), .02, .01)
        box("beam", .16, .16, .9, T(x + (.32 if x < 0 else -.32), y, 2.15, ry=.75 if x > 0 else -.75), 0)
    box("beam", 3.6, .24, .24, T(-1.6, -1.7, 2.85), .02)
    slates(2.15, -1.75, 1.95, 3.0, 1.35, T(-1.6, .1), 4, 5, ("tile", "tile2", "roof2"), .08)
    for y in (-1.6, 1.95):
        prism("beam", [(-1.9, 3.0), (1.9, 3.0), (0, 4.2)], -.06, .06, T(-1.6, y), 0)
    # anvil on a stump, tools, quench barrel, blades on the wall
    rings("wood", [[Vector((r * math.cos(k * math.tau / 7), r * math.sin(k * math.tau / 7), z)) for k in range(7)] for z, r in ((.2, .4), (.75, .34))], T(-1.3, -1.9))
    prism("steel", [(-.25, 0), (.25, 0), (.14, .14), (.16, .24), (.42, .26), (.42, .42), (-.3, .42), (-.7, .36), (-.34, .26), (-.14, .22), (-.14, .14)], -.15, .15, T(-1.3, -1.9, .75), .015)
    box("beam", .07, .07, .6, T(-1.0, -1.95, 1.2, ry=1.35), 0)
    box("iron", .16, .16, .3, T(-1.02, -1.95, 1.13), 0)
    barrel(T(-2.7, -2.3, .2), 1.0)
    for k in range(4):
        box("steel", .1, .04, 1.1, T(-2.7 + k * .5, 1.76, 1.2), 0, 0, .3)
        box("leather", .3, .07, .07, T(-2.7 + k * .5, 1.75, 1.18), 0)
    for i in range(6):
        box("soot", .3, .26, .2, T(2.9 + rnd.uniform(-.4, .4), -2.0 + rnd.uniform(-.4, .4), .2, rz=i), .03, .03)
    done("forge", out, "furnace", moss=.35, seed=69)


def apothecary(out):
    """The apothecary: a crooked house leaning over its own door, green light in the panes, herbs drying, a bent flue."""
    reset(411)
    base(5.6, 5.4)
    walls(3.8, 3.8, 2.1, T(0, 0, .2), long=.75, course=.42)
    for q in range(4):
        stones(T(rz=q * R) @ T(0, -1.9), 3, 1.9, 5)
    L = T(.0, -.15, 2.25, ry=.045)
    box("beam", 4.5, 4.6, .22, L, .02, .012)
    for x in (-1.6, -.55, .55, 1.6):
        box("beam", .2, .5, .2, L @ T(x, -2.2, -.2), 0)
    timber(4.2, 4.2, 1.9, L @ T(0, 0, .2))
    K = L @ T(0, 0, 2.05, ry=.03)
    for y in (-2.1, 2.1):
        prism("plaster", [(-2.1, 0), (2.1, 0), (0, 2.9)], y - .06, y + .06, K, 0)
        for x in (-1, 1):
            box("beam", .16, .2, 3.4, K @ T(x * 2.15, y * 1.05, 0, ry=-x * .625), 0)
        box("beam", .16, .2, 2.7, K @ T(0, y * 1.04), 0)
    slates(2.35, -2.35, 2.35, 0, 3.0, K, 5, 5, ("tile", "tile2", "roof2"))
    chimney(T(1.25, 1.0, 3.4, ry=-.08), 4.1, .62)
    door(T(-.75, -1.92, .25), 1.0, 1.75)
    pane(T(.95, -1.9, 1.0), .8, .85, "brew", False, "beam")
    for x in (-1.05, 1.05):
        pane(L @ T(x, -2.12, .65), .66, .95, "brew", False, "beam")
    pane(K @ T(.0, -2.2, .7), .5, .8, "brew", True, "beam")
    for x in (-1, 1):
        pane(L @ T(x * 2.12, 0, .65, rz=x * R), .66, .95, "brew", False, "beam")
    # herbs and a bottle sign under the jetty, a cauldron, pots
    for i in range(6):
        x = .3 + i * .27
        ball("moss_stone" if i % 2 else "thatch", .13, T(x, -2.25, 1.88 - .06 * (i % 3)), 0, (.7, .7, 1.7), .02)
    box("beam", .07, .8, .07, T(-1.75, -2.5, 2.1), 0)
    prism("brew", [(-.16, 0), (.16, 0), (.16, .3), (.06, .42), (.06, .58), (-.06, .58), (-.06, .42), (-.16, .3)], -.05, .05, T(-1.75, -2.75, 1.45), 0)
    C = T(1.7, -2.6, .2)
    rings("iron", [[Vector((r * math.cos(k * math.tau / 8), r * math.sin(k * math.tau / 8), z)) for k in range(8)] for z, r in ((.12, .25), (.35, .5), (.62, .46), (.7, .54))], C)
    rings("brew", [[Vector((.42 * math.cos(k * math.tau / 8), .42 * math.sin(k * math.tau / 8), z)) for k in range(8)] for z in (.68, .73)], C)
    for i in range(4):
        box("wood", .7, .13, .12, C @ T(0, 0, 0, rz=i * .8), 0, .02)
    done("apothecary", out, "brew", seed=71)


def embalmery(out):
    """The embalmery: a cold stone hall with a vented roof, brine vats, a coffin stood open at the door."""
    reset(413)
    base(7.6, 6.0)
    walls(5.6, 4.2, 2.9, T(0, .4, .2))
    for x in (-1, 1):
        prism("stone", [(-2.25, 3.0), (2.25, 3.0), (0, 4.9)], -.2, .2, T(x * 2.7, .4, 0, rz=R), .04, .01)
        bricks([(3.05, -2.1, 2.1, -.2), (4.8, -.08, .08, -.2)], M=T(x * 2.7, .4, 0, rz=x * R))
    slates(2.3, -2.6, 2.6, 3.05, 1.85, T(0, .4, 0, rz=R), 4, 6)
    for x in (-1, 1):
        chimney(T(x * 1.5, 1.2, 3.5), 2.4, .5)
    # porch
    for x in (-1, 1):
        tube("stone2", [(x * 1.0, -2.3, .2), (x * 1.0, -2.3, 2.4)], .16, 7)
        box("stone2", .5, .5, .16, T(x * 1.0, -2.3, 2.35), .02)
    prism("stone", [(-1.5, 2.5), (1.5, 2.5), (1.5, 2.7), (0, 3.7), (-1.5, 2.7)], -2.65, -1.4, None, .04, .01)
    skull(T(0, -2.62, 2.72), "bone", .5, False, 1)
    door(T(0, -1.72, .25), 1.2, 1.9)
    for x in (-1.95, 1.95):
        pane(T(x, -1.68, 1.1), .6, 1.3)
        pane(T(x * 1.43, .4, 1.1, rz=(R if x > 0 else -R)), .6, 1.3)
    stones(T(0, -1.7), 5, 2.7, 9)
    for i, x in enumerate((2.0, 2.85)):
        barrel(T(x, -2.5 + i * .3, .2), 1.1, "brew")
    # a coffin leant on the wall, its owner wrapped in it
    C = T(-2.25, -2.1, .2, rx=-.16)
    pts = [(-.28, 0), (.28, 0), (.46, 1.35), (.27, 1.9), (-.27, 1.9), (-.46, 1.35)]
    k = prism("wood", pts, -.2, .22, C, .02, .008)
    cut(k, prism("soot", [(x * .8, .12 + z * .88) for x, z in pts], -1, .08, C, 0, keep=False))
    prism("canvas", [(-.16, .15), (.16, .15), (.27, 1.2), (.15, 1.38), (-.15, 1.38), (-.27, 1.2)], -.12, .1, C, .05, .01)
    ball("canvas", .17, C @ T(0, -.02, 1.52), 1, (1, 1, 1.15))
    for z in (.45, .75, 1.05):
        box("leather", .5, .26, .04, C @ T(0, 0, z, ry=.15), 0)
    lantern(T(1.05, -2.45, 1.7), .9)
    done("embalmery", out, seed=73)


def workshop(out):
    """The bone workshop: a long timber shed open at the front, a crane, long bones stacked like lumber."""
    reset(415)
    base(8.0, 6.0)
    timber(5.6, .3, 2.9, T(-.6, 2.0, .2), wall="wood")
    timber(.3, 3.6, 2.9, T(-3.4, .2, .2), False, "wood")
    timber(2.0, 3.4, 2.9, T(1.2, .3, .2))
    pane(T(1.2, -1.42, 1.1), .9, 1.1, pointed=False, frame="beam")
    for x in (-3.3, -1.5, .2):
        box("beam", .24, .24, 2.95, T(x, -1.7, .2), .02, .01)
        box("beam", .15, .15, .85, T(x + .3, -1.7, 2.2, ry=-.78), 0)
    box("beam", 6.0, .26, .24, T(-.55, -1.7, 3.0), .02)
    slates(2.35, -3.1, 3.1, 3.15, 1.75, T(-.55, .15, 0, rz=R), 4, 7, ("thatch", "roof2", "thatch"), .1)
    for x in (-3.55, 2.45):
        prism("wood", [(-2.0, 3.1), (2.0, 3.1), (0, 4.7)], -.05, .05, T(x, .15, 0, rz=R), 0)
    # crane
    box("beam", .3, .3, 5.6, T(3.2, -1.5, .1), .03, .012, .85)
    tube("beam", [(3.2, -1.5, 5.4), (1.5, -2.5, 6.3)], .11, 4)
    tube("beam", [(3.2, -1.5, 4.2), (2.3, -2.03, 5.8)], .08, 4)
    tube("string", [(1.55, -2.45, 6.25), (1.55, -2.45, 3.9)], .025, 3)
    tube("iron", [(1.55, -2.45, 3.95), (1.68, -2.45, 3.78), (1.55, -2.45, 3.62), (1.43, -2.45, 3.74)], .035, 4)
    for x in (-1, 1):   # a rib cage on the hook
        for k in range(4):
            tube("bone", [(1.55, -2.3, 3.5 - k * .2), (1.55 + x * .3, -2.4, 3.48 - k * .2), (1.55 + x * .26, -2.62, 3.36 - k * .2), (1.55 + x * .06, -2.68, 3.32 - k * .2)], .035, 4)
    tube("bone", [(1.55, -2.3, 3.62), (1.55, -2.28, 2.7)], .05, 5)
    # stacks and a bench with a saw
    for r in range(3):
        for i in range(5 - r):
            y = -2.75 + (i + r * .5) * .24
            tube("bone" if (i + r) % 2 else "bone2", [(-3.4, y, .34 + r * .2), (-3.25, y, .33 + r * .2), (-2.0, y, .33 + r * .2), (-1.85, y, .34 + r * .2)], [.13, .085, .085, .13], 5)
    box("wood", 1.9, .7, .1, T(-.7, -.6, 1.0), .01)
    for x in (-1, 1):
        box("beam", .12, .6, .85, T(-.7 + x * .8, -.6, .2), 0)
    skull(T(-1.2, -.6, 1.1), "bone", .4, True, 1)
    prism("steel", [(-.5, 0), (.45, 0), (.45, .2), (-.5, .12)], -.01, .01, T(-.3, -.7, 1.12), 0)
    crate(T(2.4, -2.2, .2), .7)
    done("workshop", out, seed=75)


def ossuary(out):
    """The ossuary: a round house walled with skulls, ribs of stone over its dome, a giant's skull for a door."""
    reset(417)
    base(6.4, 6.4)
    ring = lambda z, r, n=12: [Vector((r * math.cos((k + .5) * math.tau / n), r * math.sin((k + .5) * math.tau / n), z)) for k in range(n)]
    rings("inset", [ring(.2, 2.6), ring(3.3, 2.5)])
    for k in range(12):
        c, e = math.cos(math.pi / 12), math.sin(math.pi / 12)
        bricks([(.6, -2.58 * e, 2.58 * e, -2.58 * c), (3.2, -2.5 * e, 2.5 * e, -2.5 * c)], M=T(rz=k * math.tau / 12 + R), long=.7)
    rings("stone2", [ring(.2, 2.8), ring(.6, 2.75)])
    rings("stone2", [ring(3.2, 2.72), ring(3.32, 2.85), ring(3.6, 2.8)])
    rings("roof", [ring(3.55, 2.6), ring(4.3, 2.3), ring(5.0, 1.65), ring(5.45, .8), ring(5.55, .3)], None, 0, .02)
    for k in range(6):
        a = (k + .5) * math.tau / 6
        c, s = math.cos(a), math.sin(a)
        tube("bone2", [(c * 2.72, s * 2.72, 3.5), (c * 2.42, s * 2.42, 4.4), (c * 1.72, s * 1.72, 5.12), (c * .5, s * .5, 5.65)], [.17, .15, .13, .1], 5)
        box("stone", .5, .5, 3.0, T(c * 2.62, s * 2.62, .2, rz=a), .04, .01, .94)
        skull(T(c * 2.9, s * 2.9, 3.4, rz=a + R), "bone", .55, False, 1)
    skull(T(0, 0, 5.55), "bone", .75, False, 1)
    # skulls set in the wall in two rows
    for r in range(2):
        for k in range(12):
            a = (k + .5 * r) * math.tau / 12 + .02
            if abs(math.atan2(math.sin(a + R), math.cos(a + R))) < .55:
                continue
            c = T(rz=a + R) @ T(0, -2.42, 1.15 + r * .95)
            box("void", .62, .3, .66, c, 0)
            ball("bone2" if (k + r) % 3 else "bone", .24, c @ T(0, -.08, .34), 1, (.95, .8, 1), .01)
            for x in (-1, 1):
                ball("void", .06, c @ T(x * .09, -.27, .32), 0)
            box("bone2", .22, .16, .1, c @ T(0, -.14, .06), .01)
    # the great skull: its jaw is the way in
    M = T(0, -2.3, 1.25)
    o = ball("bone", 1.15, M @ T(0, 0, 1.0), 2, (1.0, .8, .85), .02)
    cut(o, *[ball("void", .34, M @ T(x * .44, -.82, .92), 1, (1, 1.2, .95), keep=False) for x in (-1, 1)], prism("void", [(-.15, .35), (.15, .35), (0, .72)], -2, -.6, M, 0, keep=False))
    for x in (-1, 1):
        box("bone", .62, .28, .18, M @ T(x * .42, -.84, 1.2, ry=-x * .3), .04, .01)
        box("bone", .3, .8, 1.35, M @ T(x * .72, -.25, -1.05), .06, .015, 1.1)
    box("bone", 1.5, .8, .4, M @ T(0, -.35, .1), .06, .015, 1.05)
    for i in range(6):
        box("page", .19, .16, .26, M @ T((i - 2.5) * .22, -.72, -.1), .02, .008)
    prism("window", [(-.56, .22), (.56, .22), (.56, 1.3), (-.56, 1.3)], -2.62, -2.56, None, 0)
    for i in range(3):
        box("iron", .06, .06, 1.15, T((i - 1) * .32, -2.72, .2), 0)
    for i in range(7):
        a = rnd.uniform(-1.2, 1.2)
        ball("bone2", .16, T(rz=a) @ T(0, -3.0 + rnd.uniform(-.1, .1), .3), 1, (1, 1.1, .9), .01)
    done("ossuary", out, seed=77)


def market(out):
    """The market: three patched stalls round a hanging lamp, heaped with crates, barrels and bones."""
    reset(419)

    def stall(M, c, w=2.6):
        for x in (-1, 1):
            for y, h in ((-.8, 2.0), (.8, 2.5)):
                box("beam", .12, .12, h, M @ T(x * w / 2, y), 0, .01)
        n = 6
        for i in range(n):
            x = -w / 2 - .15 + (w + .3) * (i + .5) / n
            k = c if i % 2 else "canvas"
            rings(k, [[Vector((x + s * (w + .3) / n / 2, y, z + d)) for s, d in ((-1, 0), (1, 0), (1, .05), (-1, .05))] for y, z in ((1.0, 2.62), (0, 2.42 - .08), (-1.1, 2.0))], M, 0, .012)
            prism(k, [(x - (w + .3) / n / 2, 2.04), (x + (w + .3) / n / 2, 2.04), (x + (w + .3) / n / 4, 1.72), (x - (w + .3) / n / 5, 1.7)], -1.13, -1.09, M, 0)
        box("wood", w, .9, .12, M @ T(0, -.35, .85), .015, .01)
        for i in range(5):
            box("wood", w / 5 * .92, .07, .85, M @ T(-w / 2 + w * (i + .5) / 5, -.76), 0, .012)
    stall(T(-2.5, .3, 0, rz=.5), "cloth")
    stall(T(2.4, .5, 0, rz=-.55), "tile")
    stall(T(0, 2.0), "moss_stone", 3.0)
    for i in range(5):
        P = T(-2.5, .3, .97, rz=.5) @ T(-1.0 + i * .5, -.45)
        ball("bone" if i % 2 else "bone2", .16, P @ T(0, 0, .12), 1, (1, 1.1, .9))
    for i in range(6):
        P = T(2.4, .5, .97, rz=-.55) @ T(-1.0 + i * .4, -.4)
        rings(("brew", "rust", "gold")[i % 3], [[Vector((r * math.cos(k * math.tau / 5), r * math.sin(k * math.tau / 5), z)) for k in range(5)] for z, r in ((0, .1), (.18, .1), (.24, .04), (.32, .045))], P)
    for i in range(4):
        box(("cloth", "leather", "canvas", "moss_stone")[i], .5, .4, .14, T(-.9 + i * .6, 1.6, .97, rz=.1 * i), .02, .01)
    box("beam", .2, .2, 4.6, T(0, -.3), .02, .012, .8)
    for q in range(4):
        tube("beam", [(0, -.3, 4.2), (.7 * math.cos(q * R + .78), -.3 + .7 * math.sin(q * R + .78), 4.4)], .05, 4)
        box("window", .2, .2, .28, T(.7 * math.cos(q * R + .78), -.3 + .7 * math.sin(q * R + .78), 3.95), 0)
        box("iron", .26, .26, .05, T(.7 * math.cos(q * R + .78), -.3 + .7 * math.sin(q * R + .78), 4.23), 0)
    box("stone2", .9, .9, .3, T(0, -.3), .04, .015)
    skull(T(0, -.34, 4.5), "bone", .5, False, 1)
    crate(T(-1.5, -1.8, 0, rz=.3), .75)
    crate(T(-1.55, -1.75, .75, rz=.8), .55)
    crate(T(3.7, -1.2, 0, rz=.2), .7)
    barrel(T(1.3, -1.9), 1.0)
    barrel(T(1.95, -2.1), .85, "brew")
    for x, y in ((-3.9, -1.2), (-.6, -2.2)):
        ball("canvas", .38, T(x, y, .25), 1, (1, .9, .8), .03)
    done("market", out, moss=.2, grime=.25, seed=79)


# ---------------------------------------------------------------- the rest of the town and the valley
def scaffold(out):
    """A plot being built: a stone footing, a corner of wall, poles, planks and a hoist."""
    reset(421)
    base(6.6, 5.4)
    for i in range(3):
        box("stone", 4.6 - i * 1.3, .5, .62, T(-.9 - i * .5, 1.9, .2 + i * .62), .04, .02)
        box("stone", .5, 3.4 - i * 1.0, .62, T(-2.9, .3 + i * .5, .2 + i * .62), .04, .02)
    for x in (-2.4, -.2, 2.2):
        for y in (-1.7, 1.2):
            tube("beam", [(x, y, .1), (x + .05, y, 4.7 + .3 * ((x + y) % 1))], .09, 5)
    for z in (2.0, 3.8):
        for y in (-1.7, 1.2):
            tube("beam", [(-2.8, y, z), (2.6, y, z + .04)], .075, 4)
        for i in range(5):
            box("wood", 5.0, .5, .09, T(-.1 + rnd.uniform(-.2, .2), -1.45 + i * .56, z + .08, rz=rnd.uniform(-.03, .03)), .01, .015)
    for a, b in (((-2.4, -1.75, .3), (-.2, -1.75, 3.8)), ((2.2, -1.75, .3), (-.2, -1.75, 2.0))):
        tube("beam", [a, b], .06, 4)
    for i in range(9):   # ladder
        box("wood", .55, .06, .06, T(1.3, -2.45 + i * .07, .4 + i * .42), 0)
    for x in (-1, 1):
        tube("wood", [(1.3 + x * .28, -2.55, .1), (1.3 + x * .28, -1.75, 4.4)], .045, 4)
    for i in range(6):
        box("stone2", .5, .34, .28, T(2.5 + .5 * (i % 2), -.9 + .4 * (i // 2 % 2), .2 + .28 * (i // 4), rz=i * .1), .03, .015)
    tube("beam", [(-2.4, 1.2, 4.6), (-3.4, -.3, 5.3)], .07, 4)
    tube("string", [(-3.35, -.25, 5.25), (-3.35, -.25, 2.8)], .025, 3)
    crate(T(-3.35, -.25, 2.25), .5)
    done("scaffold", out, None, seed=81)


def house(out):
    """A valley cottage: low stone walls, a sagging thatch, one lit window."""
    reset(423)
    walls(3.8, 4.4, 2.0, long=.7, course=.4, skip=.04)
    for q in range(4):
        stones(T(rz=q * R) @ T(0, -(2.2 if q % 2 == 0 else 1.9)), 2.8, 1.8, 5)
    for y in (-2.15, 2.15):
        prism("plaster", [(-1.85, 2.0), (1.85, 2.0), (0, 4.3)], y - .08, y + .08, None, 0)
        box("beam", .16, .24, 2.2, T(0, y, 2.0), 0)
        box("beam", 3.8, .26, .2, T(0, y, 1.95), 0, .01)
    slates(2.2, -2.6, 2.6, 1.8, 2.7, None, 4, 5, ("thatch", "thatch", "roof2"), .04, .3, .16)
    chimney(T(1.0, 1.1, 2.4), 2.5, .6)
    door(T(-.7, -2.22, .05), .95, 1.7, False)
    pane(T(.85, -2.2, .85), .65, .8, pointed=False, frame="beam")
    for x in (-1, 1):
        pane(T(x * 1.9, .2, .85, rz=x * R), .65, .8, pointed=False, frame="beam")
    pane(T(0, -2.26, 2.75), .42, .55, pointed=False, frame="beam")
    barrel(T(1.6, -2.75), .8)
    for i in range(4):
        tube("wood", [(-2.25, -.8 + i * .28, .15), (-2.25, .9 + i * .05, .15 + .02 * i)], .12, 5)
    done("house", out, seed=83)


def house_tall(out):
    """A taller house: a timbered storey jutting over a stone one, shutters hanging loose."""
    reset(425)
    walls(3.4, 4.0, 2.2, long=.7, course=.44, skip=.03)
    for q in range(4):
        stones(T(rz=q * R) @ T(0, -(2.0 if q % 2 == 0 else 1.7)), 2.5, 2, 5)
    box("beam", 4.0, 4.7, .2, T(0, 0, 2.2), .02, .01)
    timber(3.8, 4.5, 1.9, T(0, 0, 2.35))
    for y in (-2.25, 2.25):
        prism("plaster", [(-1.9, 4.2), (1.9, 4.2), (0, 6.6)], y - .06, y + .06, None, 0)
        box("beam", .16, .2, 2.3, T(0, y, 4.2), 0)
    slates(2.15, -2.55, 2.55, 4.15, 2.7, None, 5, 5, ("tile", "tile2", "roof2"))
    chimney(T(-.95, 1.2, 4.6), 2.8, .6)
    door(T(.6, -2.02, .05), 1.0, 1.8)
    pane(T(-.85, -2.0, .9), .6, .8, pointed=False, frame="beam")
    for x in (-.9, .9):
        pane(T(x, -2.27, 2.95), .6, .9, pointed=False, frame="beam")
        box("wood", .3, .05, .95, T(x + .5, -2.36, 2.93, ry=.1 if x > 0 else 0), 0, .008)
    pane(T(0, -2.32, 4.8), .42, .65, pointed=False, frame="beam")
    for x in (-1, 1):
        pane(T(x * 1.92, .3, 2.95, rz=x * R), .6, .9, pointed=False, frame="beam")
    crate(T(-1.9, -2.3, 0, rz=.4), .6)
    done("house_tall", out, seed=85)


def ruin(out):
    """A house after the fire: broken walls, black rafters, its chimney still up."""
    reset(427)
    for x0, x1, h0, h1, M in ((-2, 2, 2.4, 1.2, T(0, 2.0)), (-2.2, 1.4, 1.0, 2.7, T(-2.0, 0, 0, rz=-R)), (-2, -.4, 1.7, .8, T(0, -2.0)), (.6, 2, .7, 1.3, T(0, -2.0)), (-1.2, 2.2, .5, 1.6, T(2.0, 0, 0, rz=R))):
        n = 5
        top = [(x1 + (x0 - x1) * i / n, max(.3, h1 + (h0 - h1) * i / n + rnd.uniform(-.35, .35))) for i in range(n + 1)]
        prism("inset", [(x0, 0), (x1, 0)] + top, -.22, .22, M, 0)
        lo, hi = min(z for _, z in top), max(z for _, z in top)
        up = [x for x, z in top if z > (lo + hi) / 2]
        a, b = min(up), max(up) + .01
        for F, f in ((M, 1), (M @ T(rz=2 * R), -1)):   # both faces
            bricks([(0, *sorted((x0 * f, x1 * f)), -.22), (lo, *sorted((x0 * f, x1 * f)), -.22), (hi * .96, *sorted((a * f, b * f)), -.22)], M=F, long=.7, course=.42, skip=.05)
    chimney(T(-1.3, 1.5), 4.3, .8)
    for a, b in (((-1.8, -1.6, 1.5), (.6, 1.4, 2.9)), ((1.8, -1.2, .2), (-.6, 1.7, 2.5)), ((1.7, 1.8, 1.6), (1.2, -1.7, .2)), ((-.4, -1.8, .15), (1.5, .6, .3))):
        tube("soot", [a, b], .11, 4, None, .015)
    for i in range(12):
        box(rnd.choice(("stone2", "soot", "stone")), rnd.uniform(.3, .6), .35, rnd.uniform(.15, .35), T(rnd.uniform(-2.4, 2.4), rnd.uniform(-2.6, 1.6), 0, rz=rnd.uniform(0, 3), rx=rnd.uniform(-.3, .3)), .03, .03)
    done("ruin", out, None, moss=.8, seed=87)


def well(out):
    """A village well under a little roof, its bucket up."""
    reset(429)
    n = 9
    ring = lambda z, r: [Vector((r * math.cos(k * math.tau / n), r * math.sin(k * math.tau / n), z)) for k in range(n)]
    for i in range(3):
        for k in range(n):
            a = (k + .5 * (i % 2)) * math.tau / n
            box("stone" if (i + k) % 3 else "stone2", .74, .3, .34, T(rz=a) @ T(0, -.95, i * .34), .035, .018)
    rings("void", [ring(.5, .8), ring(.55, .8)])
    for x in (-1, 1):
        box("beam", .16, .16, 2.6, T(x * 1.0, 0, .1), .015, .01)
    tube("beam", [(-1.2, 0, 2.0), (1.35, 0, 2.0)], .1, 6)
    tube("iron", [(1.35, 0, 2.0), (1.4, 0, 1.65), (1.6, 0, 1.65)], .035, 4)
    slates(.95, -1.35, 1.35, 2.55, .8, T(0, 0, 0, rz=R), 3, 4)
    tube("string", [(0, 0, 2.0), (0, 0, 1.45)], .03, 3)
    rings("wood", [[Vector((r * math.cos(k * math.tau / 7), r * math.sin(k * math.tau / 7), z)) for k in range(7)] for z, r in ((1.05, .18), (1.45, .25))])
    done("well", out, None, moss=.95, seed=89)


def mine(out):
    """A mine's mouth: timber props in a heap of broken rock, a cart of ore on its rails."""
    reset(431)
    for i in range(20):
        a = rnd.uniform(-.3, math.pi + .3)
        q = rnd.uniform(1.4, 2.7)
        s = rnd.uniform(.9, 1.7) * (1.25 - q * .16)
        x, y = q * math.cos(a), q * math.sin(a) * .9 + .2
        if abs(x) < 1.35 and y < .6:
            continue
        ball("stone2" if i % 3 else "stone", s, T(x, y, rnd.uniform(.0, .9), rz=i), 1, (1, .9, rnd.uniform(.9, 1.3)), s * .12)
    ball("stone", 1.9, T(0, 1.5, 2.2, rz=.4), 1, (1.25, .9, .85), .2)
    ball("stone2", 1.1, T(-1.0, 1.3, 3.3), 1, (1.1, 1, .9), .14)
    prism("void", [(-1.0, 0), (1.0, 0), (.85, 2.2), (-.85, 2.2)], -.25, 1.2, None, 0)
    for y in (-.45, .1):
        for x in (-1, 1):
            box("beam", .3, .3, 2.45, T(x * 1.12, y, 0, ry=-x * .07), .03, .015)
        box("beam", 2.9, .34, .32, T(0, y, 2.35, ry=.02), .03, .015)
    for i in range(6):
        box("beam", 1.5, .18, .08, T(0, -.6 - i * .42, 0, rz=rnd.uniform(-.05, .05)), 0, .01)
    for x in (-1, 1):
        box("iron", .07, 2.9, .08, T(x * .45, -1.6, .08), 0)
    C = T(0, -1.7, .32, rz=.03)
    rings("wood", [[Vector((x * w, y * d, z)) for x, y in ((-1, -1), (1, -1), (1, 1), (-1, 1))] for z, w, d in ((0, .42, .6), (.62, .58, .78))], C)
    box("iron", 1.2, 1.6, .07, C @ T(0, 0, .56), 0)
    for i in range(7):
        ball("stone2" if i % 3 else "gold", .24, C @ T(rnd.uniform(-.3, .3), rnd.uniform(-.45, .45), .66), 0, (1, 1, .8), .04)
    for x in (-1, 1):
        for y in (-1, 1):
            rings("iron", [[Vector((x * .47 + d, y * .4 + .19 * math.cos(k * math.tau / 7), .02 + .19 * math.sin(k * math.tau / 7))) for k in range(7)] for d in (-.04, .04)], C)
    lantern(T(1.15, -.55, 1.7), .9)
    done("mine", out, moss=.85, seed=91)


def gate_arch(out):
    """The arch over a gate to the deep: old cut stone, a skull for a keystone, chains down its piers."""
    reset(433)
    for x in (-1, 1):
        box("stone2", 1.1, 1.05, .4, T(x * 1.5), .05, .02)
        for i in range(4):
            box("stone" if i % 2 else "stone2", .82 + .05 * (i % 2), .8, .62, T(x * 1.5 + rnd.uniform(-.02, .02), 0, .38 + i * .62), .05, .018)
        box("stone2", 1.05, .98, .22, T(x * 1.5, 0, 2.82), .04)
        for i in range(5):
            box("iron" if i % 2 else "rust", .13 if i % 2 else .05, .05 if i % 2 else .13, .24, T(x * 1.5 - x * .2, -.48, 2.4 - i * .2), .01)
        pinnacle(T(x * 1.75, 0, 3.0), .95)
        skull(T(x * 1.5, -.36, 1.3), "bone2", .42, False, 1)
    n = 9
    for i in range(n):
        a0, a1 = math.pi * i / n, math.pi * (i + 1) / n
        k = 1.14 if i % 2 else 1.0
        o = [(1.92 * k * math.cos(a), 3.0 + (1.5 * k) * math.sin(a)) for a in (a0 + .012, a1 - .012)]
        q = [(1.1 * math.cos(a), 3.0 + .78 * math.sin(a)) for a in (a1 - .02, a0 + .02)]
        prism("stone" if i % 2 else "stone2", o + q, -.42, .42, None, .04, .015)
    skull(T(0, -.42, 3.72), "bone", .95, True, 1)
    for x in (-1, 1):
        tube("bone2", [(x * .35, -.45, 4.4), (x * .85, -.5, 4.65), (x * 1.0, -.5, 5.15)], [.12, .09, .01], 5)
    for x, y, s in ((2.2, -.7, .4), (-2.25, -.5, .5), (-1.0, -.85, .25)):
        box("stone2", s * 1.3, s, s * .7, T(x, y, 0, rz=x), .04, .04)
    done("gate_arch", out, None, moss=.95, seed=93)


def town_wall(out):
    """The town's wall, four long: whole, breached, and a tower for every third piece."""
    def run(h, hole):
        for r in range(4):
            n = 5
            for i in range(n + (r % 2)):
                x0 = -2 + 4 * (i - .5 * (r % 2)) / n
                x1 = min(2, x0 + 4 / n)
                x0 = max(-2, x0)
                if hole and ((r == 3 and i in (1, 2, 3)) or (r == 2 and i in (2, 3))):
                    continue
                box("stone" if (r * 3 + i) % 4 else "stone2", x1 - x0 - .025, .62 + rnd.uniform(-.05, .05), .5, T((x0 + x1) / 2, 0, r * .52), .04, .014)
        box("soot", 3.96, .46, 1.0 if hole else 2.05, T(), 0)
        for i in range(4):
            if hole and i in (1, 2):
                continue
            box("stone2", .56, .7, .5, T(-1.5 + i, 0, 2.08), .04, .015)
    reset(435)
    run(2.6, False)
    done("wall", out, None, moss=.8, seed=95)
    reset(436)
    run(2.6, True)
    for i in range(7):
        box("stone", rnd.uniform(.3, .6), .4, .3, T(rnd.uniform(-.9, 1.3), -.75 + rnd.uniform(-.3, .3), 0, rz=i, rx=.2), .04, .03)
    done("wall_broken", out, None, moss=.9, seed=96)
    reset(437)
    run(2.6, False)
    box("stone2", 1.5, 1.4, .4, T(), .05, .02)
    walls(1.2, 1.1, 2.7, T(0, 0, .35), .94, long=.6)
    box("stone2", 1.35, 1.25, .2, T(0, 0, 3.0), .04)
    skull(T(0, -.52, 1.9), "bone2", .5, False, 1)
    spire(.88, 3.15, 1.0, rows=2)
    done("wall_tower", out, None, moss=.8, seed=97)


def altar(out):
    """The black altar: worn steps up to a horned monolith, its sigil burning violet, chains to four posts, candles."""
    reset(439)
    for i, (r, h) in enumerate(((3.6, .4), (2.9, .4), (2.2, .4))):
        for k in range(8):   # each step is eight worn slabs
            a0, a1 = (k + .5) * math.tau / 8 + .012, (k + 1.5) * math.tau / 8 - .012
            z = i * .4
            box_ = [(r * math.cos(a), r * math.sin(a)) for a in (a0, a1)] + [((r - .95) * math.cos(a), (r - .95) * math.sin(a)) for a in (a1, a0)]
            rings("stone2" if (k + i) % 2 else "stone", [[Vector((x, y, q)) for x, y in box_] for q in (z, z + h)], None, .04, .015)
    rings("inset", [[Vector((1.5 * math.cos((k + .5) * math.tau / 8), 1.5 * math.sin((k + .5) * math.tau / 8), z)) for k in range(8)] for z in (.8, 1.17)])
    M = T(0, .45, 1.15)
    prism("black", [(-.75, 0), (.75, 0), (.62, 3.6), (.95, 4.9), (.35, 4.35), (0, 4.6), (-.35, 4.35), (-.95, 4.9), (-.62, 3.6)], -.36, .36, M, .07, .02)
    ring = [(.36 * math.cos(i * math.tau / 10), 2.75 + .36 * math.sin(i * math.tau / 10)) for i in range(10)]
    for i in range(10):
        (x0, z0), (x1, z1) = ring[i], ring[(i + 1) % 10]
        tube("violet", [(x0, -.37, z0), (x1, -.37, z1)], .045, 4, M)
    for a, b in (((0, 3.4), (0, 1.5)), ((-.26, 1.9), (.26, 1.9)), ((-.2, 2.45), (.2, 3.05)), ((.2, 2.45), (-.2, 3.05)), ((0, 1.5), (.2, 1.25)), ((0, 1.5), (-.2, 1.25))):
        tube("violet", [(a[0], -.37, a[1]), (b[0], -.37, b[1])], .045, 4, M)
    skull(M @ T(0, -.3, 3.72), "bone", .85, True, 1)
    box("stone2", 1.6, .8, .75, T(0, -.75, 1.15), .05, .015, .92)   # the slab before it
    box("pale", 1.95, 1.05, .2, T(0, -.75, 1.88), .04, .012)
    rings("iron", [[Vector((q * math.cos(k * math.tau / 7), q * math.sin(k * math.tau / 7), z)) for k in range(7)] for z, q in ((0, .1), (.12, .08), (.3, .3), (.33, .24))], T(-.45, -.8, 2.08))
    box("steel", .09, .62, .03, T(.4, -.8, 2.1, rz=.5), 0)
    box("leather", .1, .2, .06, T(.21, -1.13, 2.09, rz=.5), 0)
    for k in range(4):
        a = k * R + R / 2
        P = T(2.55 * math.cos(a), 2.55 * math.sin(a), .4)
        box("stone", .5, .5, 1.5, P, .05, .015, .82)
        box("stone2", .58, .58, .14, P @ T(0, 0, 1.5), .03)
        for i, (x, y, h) in enumerate(((-.1, -.08, .4), (.12, .02, .26), (-.02, .14, .18))):
            rings("page", [[Vector((x + .075 * math.cos(j * math.tau / 5), y + .075 * math.sin(j * math.tau / 5), z)) for j in range(5)] for z in (0, h)], P @ T(0, 0, 1.64))
            ball("violet", .06, P @ T(x, y, 1.72 + h), 0, (1, 1, 1.9))
        c, s = math.cos(a), math.sin(a)   # a chain, link by link
        tube("iron", [((2.35 - 1.6 * t) * c, (2.35 - 1.6 * t) * s + .3 * t, 1.9 + 1.5 * t - 1.7 * t * (1 - t)) for t in (0, .2, .4, .6, .8, 1)], .07, 4, None, .012)
    for k in range(5):
        a = .5 + k * 1.3
        skull(T(3.1 * math.cos(a), 3.1 * math.sin(a), .4, rz=a + R), "bone2", .42, k % 2 == 0, 1)
    done("altar", out, "violet", moss=.25, seed=98)


def bone_yard(out):
    """The charnel yard: a crooked paling round heaps of bones, a loaded cart, an open grave and its spade."""
    reset(441)
    box("earth", 6.6, 6.6, .14, T(), .05, .03)
    for q in range(4):
        S = T(rz=q * R) @ T(0, -3.2)
        for z in (.55, 1.15):
            if q == 0:
                for x in (-2.3, 2.3):
                    box("beam", 1.9, .09, .13, S @ T(x, 0, z), 0, .02)
            else:
                box("beam", 6.4, .09, .13, S @ T(0, 0, z), 0, .02)
        for i in range(15):
            x = -3.1 + i * .443
            if q == 0 and abs(x) < 1.3:
                continue
            h = rnd.uniform(1.25, 1.7)
            prism("wood", [(-.13, 0), (.13, 0), (.13, h - .2), (0, h), (-.13, h - .2)], -.1, -.04, S @ T(x, 0, 0, ry=rnd.uniform(-.07, .07)), 0)
    for x in (-1.3, 1.3):
        box("beam", .26, .26, 2.5, T(x, -3.2, 0), .03, .015)
        skull(T(x, -3.2, 2.5), "bone", .5, False, 1)
    box("beam", 3.1, .16, .2, T(0, -3.2, 2.1), .02, .01)
    for i in range(4):
        tube("bone", [(-.75 + i * .5, -3.3, 2.1), (-.75 + i * .5, -3.3, 1.65)], [.06, .04], 4)

    def heap(cx, cy, r, h, n):
        ball("bone2", r, T(cx, cy, 0), 2, (1, 1, h / r), .1)
        for i in range(n):
            a, t = rnd.uniform(0, math.tau), rnd.uniform(.1, .95)
            q = r * math.sqrt(t)
            z = h * math.sqrt(max(.02, 1 - t))
            P = T(cx + q * math.cos(a), cy + q * math.sin(a), z, rz=rnd.uniform(0, 6), ry=rnd.uniform(-.5, .5))
            if i % 4 == 0:
                skull(P @ T(0, 0, -.06), "bone", .5, False, 1)
            else:
                tube("bone" if i % 2 else "pale", [(-.42, 0, .03), (-.3, 0, .02), (.3, 0, .02), (.42, 0, .03)], [.1, .055, .055, .1], 4, P)
    heap(-1.55, 1.3, 1.35, 1.25, 18)
    heap(1.9, 2.0, .85, .7, 12)
    C = T(1.55, -.6, 0, rz=.5)   # the cart
    box("wood", 1.5, 2.3, .12, C @ T(0, 0, .72), 0, .01)
    for x in (-.75, .75):
        for z in (.86, 1.12):
            box("wood", .07, 2.3, .22, C @ T(x, 0, z, ry=x * .15), 0, .012)
        for i in range(10):
            a0, a1 = i * math.tau / 10, (i + 1) * math.tau / 10
            box("beam", .13, .37, .13, C @ T(x * 1.25, .2 + .52 * math.cos((a0 + a1) / 2), .55 + .52 * math.sin((a0 + a1) / 2), rx=(a0 + a1) / 2 + R) @ T(0, 0, -.06), 0)
        for i in range(3):
            tube("beam", [(x * 1.25, .2 - .5 * math.cos(i * 1.05), .55 - .5 * math.sin(i * 1.05)), (x * 1.25, .2 + .5 * math.cos(i * 1.05), .55 + .5 * math.sin(i * 1.05))], .035, 4, C)
        tube("beam", [(x * .7, -1.1, .75), (x * .55, -2.3, .2)], .06, 5, C)
    for i in range(6):
        P = C @ T(rnd.uniform(-.45, .45), rnd.uniform(-.8, .8), .95 + .04 * i, rz=rnd.uniform(0, 3), ry=.2)
        if i % 3 == 0:
            skull(P, "bone", .5, True, 1)
        else:
            tube("bone", [(-.5, 0, 0), (-.36, 0, 0), (.36, 0, 0), (.5, 0, 0)], [.11, .06, .06, .11], 5, P)
    box("void", 1.0, 1.7, .05, T(-1.6, -1.4, .12), 0)
    for x, y, sx, sy in ((-2.2, -1.4, .3, 1.9), (-1.0, -1.4, .3, 1.9), (-1.6, -.45, 1.2, .3), (-1.6, -2.35, 1.2, .3)):
        box("earth", sx, sy, .28, T(x, y, .1), .08, .05, .6)
    tube("wood", [(-.75, -.75, .2), (-.62, -.6, 1.75)], .05, 5)
    prism("iron", [(-.17, 0), (0, -.12), (.17, 0), (.17, .42), (-.17, .42)], -.02, .02, T(-.77, -.77, .1), 0)
    done("bone_yard", out, None, moss=.35, seed=99)


def pit(out):
    """The pit: a well of broken stone ringed with iron, fire somewhere below."""
    reset(443)
    n = 14
    for k in range(n):
        a = k * math.tau / n
        box("stone" if k % 3 else "stone2", 1.0, .75, rnd.uniform(.5, .85), T(rz=a) @ T(0, -2.1, 0, rx=.1), .06, .03, .9)
        box("stone2", .9, .55, .22, T(rz=a + .2) @ T(0, -2.75, 0), .05, .04)
    ring = lambda z, r: [Vector((r * math.cos(k * math.tau / n), r * math.sin(k * math.tau / n), z)) for k in range(n)]
    rings("soot", [ring(.0, 1.95), ring(.3, 1.9)])
    rings("furnace", [ring(.3, 1.45), ring(.36, 1.4)], None, 0, .02)
    for k in range(9):
        a = k * math.tau / 9 + .3
        ball("soot", .38, T(1.45 * math.cos(a), 1.45 * math.sin(a), .3, rz=k), 0, (1.1, .8, .6), .06)
    for k in range(7):   # hooks of iron leaning in
        a = k * math.tau / 7 + .2
        c, s = math.cos(a), math.sin(a)
        tube("iron", [(2.45 * c, 2.45 * s, 0), (2.4 * c, 2.4 * s, 1.0), (1.95 * c, 1.95 * s, 1.6), (1.4 * c, 1.4 * s, 1.75)], [.11, .1, .08, .01], 5)
        if k % 2:
            skull(T(2.5 * c, 2.5 * s, .62, rz=a + R), "bone2", .5, True, 1)
    done("pit", out, "furnace", moss=.2, seed=100)


def dead_stair(out):
    """The stair down to the crypts: a hooded stairhead of old stone, its steps going under into the dark."""
    reset(445)
    box("stone2", 4.6, 5.2, .22, T(), .05, .02)
    for i in range(3):   # up over the sill
        for k in range(3):
            box("stone" if (i + k) % 3 else "pale", .82, .46, .16 * (i + 1), T(-.85 + k * .85, -2.35 + i * .42, .2), .035, .015)
    for x in (-1, 1):
        prism("inset", [(-1.2, .2), (2.3, .2), (2.3, 1.3), (-1.2, 3.3)], -.25, .25, T(x * 1.6, 0, 0, rz=R), 0)   # side walls falling to the back
        S = T(x * 1.6, 0, 0, rz=x * R)
        bricks([(.2, *sorted((-1.2 * x, 2.3 * x)), -.25), (1.3, *sorted((-1.2 * x, 2.3 * x)), -.25), (3.2, *sorted((-1.2 * x, -1.05 * x)), -.25)], M=S, long=.6, course=.4)
        buttress(T(x * 1.75, -1.3, .1), 2.6, .5, .5)
        pinnacle(T(x * 1.75, -1.25, 2.95), .8)
    for i in range(6):   # the sloping roof, slab over slab
        t = i / 5
        box("roof" if i % 2 else "roof2", 3.9, .82, .14, T(0, -1.05 + 3.2 * t, 3.28 - 1.92 * t, rx=-.54), .02, .015)
    f = prism("stone", [(-1.75, .2), (1.75, .2), (1.75, 3.1), (0, 4.6), (-1.75, 3.1)], -1.5, -1.05, None, .04, .012)
    cut(f, prism("inset", arch(2.3, 1.7, .95, 5, 0), -4, 4, None, 0, keep=False))
    for k, w in enumerate((2.75, 3.15)):
        a = prism("stone2" if k else "pale", arch(w, 1.7, .95, 5, .2), -1.72 + k * .1, -1.4, None, .03)
        cut(a, prism("inset", arch(w - .42, 1.7, .95, 5, 0), -4, 4, None, 0, keep=False))
    box("void", 2.7, .1, 1.7, T(0, .65, .3), 0)
    for i, c in enumerate(("stone2", "inset", "soot", "soot")):   # the first treads, each darker
        box(c, 2.3, .42, .5 - .09 * i, T(0, -1.05 + i * .42, .2), .02, .01)
    skull(T(0, -1.5, 3.25), "bone", .95, True, 1)
    for x in (-1, 1):
        box("stone", .6, .6, 1.2, T(x * 1.75, -2.3, .2), .04, .015, .9)
        rings("iron", [[Vector((q * math.cos(k * math.tau / 7), q * math.sin(k * math.tau / 7), z)) for k in range(7)] for z, q in ((0, .12), (.2, .3), (.26, .24))], T(x * 1.75, -2.3, 1.4))
        ball("brew", .17, T(x * 1.75, -2.3, 1.72), 0, (1, 1, 1.7), .02)
    done("dead_stair", out, "brew", seed=101)


def bell(out):
    """The great bell, hung from its yoke; its pivot is the origin so the game can swing it."""
    reset(447)
    n = 10
    ring = lambda z, r: [Vector((r * math.cos(k * math.tau / n), r * math.sin(k * math.tau / n), z)) for k in range(n)]
    rings("gold", [ring(-1.5, .66), ring(-1.5, .78), ring(-1.32, .7), ring(-.95, .5), ring(-.45, .42), ring(-.25, .28), ring(-.2, .1)])
    rings("rust", [ring(-1.2, .655), ring(-1.1, .61)])
    box("beam", 1.4, .22, .22, T(0, 0, -.12), .02)
    ball("iron", .16, T(0, 0, -1.55), 1)
    finish("bell", out + "/bell.glb", dist=1.0, seed=102)


def gate_post(out):
    """A post of the town's own gates: a squat tower with a fire bowl on its head."""
    reset(449)
    box("stone2", 1.7, 1.7, .4, T(), .05, .02)
    walls(1.35, 1.35, 3.4, T(0, 0, .35), .92, long=.62)
    box("stone2", 1.55, 1.55, .25, T(0, 0, 3.72), .04)
    for q in range(4):
        box("stone", .4, .4, .4, T(rz=q * R) @ T(.55, -.55, 3.96), .04, .015)
        skull(T(rz=q * R) @ T(0, -.64, 2.3), "bone2", .55, False, 1)
    n = 8
    rings("iron", [[Vector((r * math.cos(k * math.tau / n), r * math.sin(k * math.tau / n), z)) for k in range(n)] for z, r in ((3.95, .15), (4.3, .42), (4.4, .45), (4.4, .36), (4.3, .3))])
    for i in range(4):
        ball("window", .17, T(.13 * math.cos(i * 1.6), .13 * math.sin(i * 1.6), 4.5 + .1 * (i % 2)), 0, (1, 1, 1.7), .02)
    done("gate_post", out, seed=103)


ALL = (altar, bone_yard, pit, dead_stair, bell, gate_post, bell_tower, temple, barracks, library, forge, apothecary, embalmery, workshop, ossuary, market, scaffold, house, house_tall, ruin, well, mine, gate_arch, town_wall)
