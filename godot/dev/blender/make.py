"""The game's own models (Mehmet, 2026-12-22), built from code with Blender's Python module:
    python3 -m venv v && v/bin/pip install bpy==5.1.2
    v/bin/python godot/dev/blender/make.py godot/art/own [name ...]
Units follow KayKit's (a gravestone about 2 high, the crypt 6 x 8), fronts look to -y (+z in Godot)."""
import sys, math
sys.path.insert(0, sys.argv[0].rsplit("/", 1)[0])
from kit import *
import arms, town, rooms, sets, nature, bodies, creatures, bosses, clips, effects, people, items, kin_rooms, kin_land, night_barrow, night_cathedral, night_throne, night_abbey, night_walls, tale, landmarks
OUT = sys.argv[1]
only = sys.argv[2:]


def lancet_stone():
    """A pointed headstone: a death's head under a hooded arch, two worn lines, a corner broken off."""
    reset(3)
    box("stone2", 1.9, .95, .2, T(0, 0, 0), .05, .015, .96)
    box("stone", 1.55, .7, .17, T(0, .02, .19), .045, .012, .95)
    s = prism("stone", arch(1.22, 1.15, .95, 5, .3), -.17, .19, None, .055, .012)
    cut(s, prism("stone", arch(.86, 1.12, .95, 5, .5), -.4, -.085, None, 0, keep=False),
        box("inset", .7, .9, .8, T(.72, 0, 1.62, ry=.72), 0, keep=False),
        prism("void", [(-.62, .98), (-.40, .93), (-.27, .80), (-.13, .77), (-.29, .75), (-.43, .87), (-.62, .93)], -.4, -.05, None, 0, keep=False))
    skull(T(0, -.06, .98), "pale", .64, False, 1)
    for w, z in ((.56, .8), (.44, .68), (.5, .56)):
        box("void", w, .03, .035, T(rnd.uniform(-.02, .02), -.09, z), 0)
    for x in (-1, 1):   # shoulders
        box("stone2", .2, .34, .42, T(x * .66, .01, .33), .035, .012, .8)
        prism("stone2", [(-.12, 0), (.12, 0), (0, .3)], -.15, .15, T(x * .66, .01, .75), .02, .01)
    box("stone", .3, .24, .16, T(.78, -.52, 0, rz=.5, ry=.2), .04, .02, .8)
    finish("lancet", OUT + "/lancet.glb", moss=.9, seed=1, sink=0)


def ring_cross():
    """A tall ringed cross with flared arms, sunk and leaning."""
    reset(5)
    lean = T(0, 0, .12, ry=.075, rx=-.03)
    box("stone2", 1.35, .95, .24, T(0, 0, -.03, ry=.03), .055, .02, .93)
    box("stone", .95, .7, .3, lean @ T(0, 0, .05), .05, .015, .82)
    c = 1.62
    f, m = .2, .115   # half widths at the ends and at the middle
    pts = [(-.17, .3), (.17, .3), (m, c - .34), (m, c - m), (.56, c - f), (.6, c), (.56, c + f), (m, c + m), (f, c + .56), (0, c + .72), (-f, c + .56),
           (-m, c + m), (-.56, c + f), (-.6, c), (-.56, c - f), (-m, c - m), (-m, c - .34)]
    prism("stone", pts, -.13, .13, lean, .035, .008)
    n = 16
    for i in range(n):   # the ring, one stretch missing
        if i in (1, 2):
            continue
        a0, a1 = math.tau * i / n, math.tau * (i + 1) / n
        ro, ri = .46, .335
        prism("stone2", [(ri * math.cos(a0), c + ri * math.sin(a0)), (ro * math.cos(a0), c + ro * math.sin(a0)), (ro * math.cos(a1), c + ro * math.sin(a1)), (ri * math.cos(a1), c + ri * math.sin(a1))], -.075, .075, lean, .0)
    skull(lean @ T(0, -.12, c - .22), "pale", .46, False, 1)
    for z in (.5, .72, .94):   # carved bands down the shaft
        prism("void", [(-.075, z), (0, z - .06), (.075, z), (0, z + .06)], -.145, -.1, lean, 0)
    # a rusted chain hung over the arms
    for x0 in (0,):
        P = [(-.5, 1.6), (-.36, 1.33), (-.16, 1.17), (.08, 1.13), (.3, 1.25), (.48, 1.6)]
        P2 = []
        for a, b in zip(P, P[1:]):
            for k in range(2):
                P2.append((a[0] + (b[0] - a[0]) * k / 2, a[1] + (b[1] - a[1]) * k / 2))
        P2.append(P[-1])
        for i, (a, b) in enumerate(zip(P2, P2[1:])):
            ang = math.atan2(b[1] - a[1], b[0] - a[0])
            ln = math.hypot(b[0] - a[0], b[1] - a[1])
            box("rust" if i % 3 else "iron", ln * 1.15, .075 if i % 2 else .03, .03 if i % 2 else .075, lean @ T((a[0] + b[0]) / 2, -.18, (a[1] + b[1]) / 2, ry=-ang), .01)
    box("stone2", .26, .2, .13, T(.62, -.5, 0, rz=.8), .04, .02, .8)
    finish("ring_cross", OUT + "/ring_cross.glb", moss=.95, seed=9, sink=0)


def mourner():
    """A hooded stone mourner bowed over a low tomb block."""
    reset(11)
    box("stone2", 1.6, 1.15, .2, T(), .05, .015, .96)
    box("stone", 1.25, .85, .42, T(0, .02, .19), .05, .012, .93)
    prism("inset", [(-.4, .29), (.4, .29), (.4, .52), (-.4, .52)], -.425, -.385, None, .012)
    for w, z in ((.56, .45), (.42, .36)):
        box("void", w, .02, .03, T(0, -.43, z), 0)
    # robe: loops of points, folds pushed in and out, bowing forward as it climbs
    N = 14
    prof = [(.60, .47, .36, 0), (.72, .40, .32, 0), (1.0, .34, .28, .01), (1.28, .325, .265, -.01), (1.5, .36, .25, -.05), (1.66, .32, .22, -.10), (1.76, .2, .17, -.15)]
    rows = []
    for k, (z, rx, ry, oy) in enumerate(prof):
        fold = [.085, .08, .065, .045, .02, 0, 0][k]
        rows.append([Vector(((rx + (fold if i % 2 else -fold * .6)) * math.cos(i * math.tau / N), oy + (ry + (fold if i % 2 else -fold * .6)) * math.sin(i * math.tau / N), z)) for i in range(N)])
    rings("stone", rows, None, 0, .007)
    # hood: an open cowl with nothing in it
    H = T(0, -.17, 1.62, rx=.42)
    hood = rings("stone", [[Vector((r * math.cos(i * math.tau / 10), oy + r * 1.08 * math.sin(i * math.tau / 10), z)) for i in range(10)] for z, r, oy in ((0, .235, 0), (.16, .275, .01), (.33, .25, .03), (.46, .16, .07), (.55, .045, .12))], H, 0, .007)
    cut(hood, prism("void", arch(.29, .2, .9, 3, -.02), -.5, -.05, H, 0, keep=False))
    # sleeves meeting over a sword-less, clasped grip
    for x in (-1, 1):
        tube("stone", [(x * .33, -.06, 1.5), (x * .37, -.2, 1.2), (x * .1, -.37, 1.1)], [.12, .135, .15], 6, None, .008)
        tube("pale", [(x * .1, -.38, 1.1), (x * .015, -.44, 1.16)], [.065, .05], 5)
    # a broken wing of stone at the back: the slab it stood against
    b = prism("stone2", arch(1.06, 1.3, .95, 4, .58), .24, .4, None, .04, .012)
    cut(b, box("inset", 1.2, .9, 1.2, T(-.62, .3, 1.55, ry=-.6), 0, keep=False))
    box("stone2", .3, .24, .17, T(-.72, -.4, .17, rz=.4, ry=.15), .04, .02, .75)
    for x, z in ((.5, .2), (.62, .2), (.55, .2)):   # stubs of candles
        h = rnd.uniform(.08, .2)
        tube("bone", [(x, -.44 + rnd.uniform(-.05, .05), z - .02), (x, -.44, z + h)], .04, 6)
    finish("mourner", OUT + "/mourner.glb", moss=.8, seed=4, sink=0)


def crypt():
    """A narrow gothic mausoleum: buttresses with pinnacles, a deep pointed door, a steep slate roof, a skull in the gable."""
    reset(21)
    W, D, H = 4.3, 6.0, 3.7   # walls
    # steps and floor
    box("stone2", 6.2, 8.0, .3, T(0, 0, 0), .07, .03, .98)
    box("stone", 5.6, 7.3, .3, T(0, .1, .29), .07, .03, .98)
    box("stone2", 2.7, .8, .3, T(0, -3.75, .29), .06, .03, .96)
    z0 = .58
    walls = box("stone", W, D, H, T(0, .3, z0), .05, .0, .985)
    yf = .3 - D / 2
    # front: the gable wall
    apex = 4.05
    g = prism("stone", [(-2.45, z0 + H - .15), (2.45, z0 + H - .15), (2.45, z0 + H + .12), (0, z0 + H + apex), (-2.45, z0 + H + .12)], yf - .22, yf + .35, None, .07, .02)
    gb = prism("stone", [(-2.45, z0 + H - .15), (2.45, z0 + H - .15), (2.45, z0 + H + .12), (0, z0 + H + apex), (-2.45, z0 + H + .12)], .3 + D / 2 - .3, .3 + D / 2 + .2, None, .07, .02)
    # portal: three arches stepping in
    fw = box("stone", 3.1, .5, 3.6, T(0, yf - .12, z0), .05, .01)
    door = prism("void", arch(1.5, 1.65, 1.0, 5, z0), yf - 1, yf + .55, None, 0, keep=False)
    cut(fw, prism("inset", arch(1.5, z0 + 1.65, 1.0, 5, z0 - .1), yf - 1, yf + 1, None, 0, keep=False))
    bpy.data.objects.remove(door)
    cut(walls, prism("void", arch(1.5, z0 + 1.65, 1.0, 5, z0 + .02), yf - 1, yf + .9, None, 0, keep=False))
    for w, y, d, c in ((2.5, yf - .52, .26, "stone2"), (2.0, yf - .42, .3, "pale")):
        a = prism(c, arch(w, z0 + 1.6, 1.0, 6, z0), y, y + d, None, .045, .008)
        cut(a, prism("inset", arch(w - .46, z0 + 1.6, 1.0, 6, z0 - .2), y - 1, y + 1, None, 0, keep=False))
    # iron door, one leaf ajar, a sick light behind it
    prism("glow", arch(1.34, z0 + 1.6, 1.0, 5, z0 + .03), yf + .62, yf + .66, None, 0)
    for side in (-1, 1):
        L = T(side * .75, yf + .08, 0, rz=(-.0 if side < 0 else .75))
        for i in range(4):
            x = -side * (.09 + i * .19)
            t = z0 + 1.65 + [1.0, .82, .58, .3][3 - i]
            box("iron", .07, .07, t - z0 - .1, L @ T(x, 0, z0 + .05), .012)
        for z in (.25, 1.0, 1.75):
            box("iron", .74, .1, .09, L @ T(-side * .37, 0, z0 + z), .015)
        ball("rust", .08, L @ T(-side * .62, -.08, z0 + 1.2), 1)
    # skull over the door, in a rose of stone
    zr = z0 + H + 1.2
    n = 12
    cut(g, prism("inset", [(.62 * math.cos(math.tau * i / n), zr + .62 * math.sin(math.tau * i / n)) for i in range(n)], yf - 1, yf - .06, None, 0, keep=False))
    for i in range(n):
        a0, a1 = math.tau * i / n, math.tau * (i + 1) / n
        prism("pale", [(r * math.cos(a), zr + r * math.sin(a)) for r, a in ((.6, a0), (.78, a0), (.78, a1), (.6, a1))], yf - .34, yf - .1, None, .02)
    skull(T(0, yf - .22, zr - .52), "bone", 1.0, True, 1)
    for x in (-1, 1):   # crossed bones under it
        tube("bone2", [(x * -.55, yf - .3, zr - 1.02), (x * .55, yf - .3, zr - .72)], .06, 5)
    # coping up the gables, with crockets, and the cross on top
    slope = math.atan2(apex - .12, 2.45)
    ln = math.hypot(apex - .12, 2.45)
    for y in (yf + .06, .3 + D / 2 - .05):
        for x in (-1, 1):
            M = T(x * 2.55, y, z0 + H + .02) @ Matrix.Rotation(-x * (math.pi / 2 - slope), 4, 'Y')
            box("stone2", .26, .82, ln + .1, M, .05, .012)
            if y < 0:
                for k in range(1, 5):
                    box("pale", .2, .2, .3, M @ T(x * .17, -.05, ln * k / 5.2, ry=x * .7), 0, .015, .45)
    zt = z0 + H + apex + .05
    box("stone2", .5, .6, .42, T(0, yf + .06, zt - .15), .05, .01, .7)
    for y in (yf + .06,):
        X = T(0, y, zt + .2, ry=.05)
        prism("stone", [(-.09, 0), (.09, 0), (.075, .5), (.32, .45), (.36, .58), (.32, .71), (.08, .66), (.12, 1.0), (0, 1.12), (-.12, 1.0), (-.08, .66), (-.32, .71), (-.36, .58), (-.32, .45), (-.075, .5)], -.1, .1, X, .02)
    # slates
    rows, per = 6, 7
    y0, y1 = yf + .42, .3 + D / 2 - .4
    for x in (-1, 1):
        bm_under = prism("void", [(0, z0 + H + apex - .3), (x * 2.35, z0 + H - .05), (0, z0 + H - .05)], y0 - .2, y1 + .2, None, 0)
        for r in range(rows):
            for c in range(per):
                if rnd.random() < .07 and 0 < r < rows - 1:
                    continue
                t = (r + .5) / rows
                w = (y1 - y0) / per
                M = T(x * (2.62 * (1 - t) + .02), y0 + w * (c + .5 + (.25 if r % 2 else -.0) * (1 if c < per - 1 else 0)), z0 + H - .12 + (apex - .05) * t, rz=rnd.uniform(-.05, .05)) @ Matrix.Rotation(-x * (math.pi / 2 - slope - .09 + rnd.uniform(-.04, .04)), 4, 'Y')
                box(rnd.choice(["slate", "slate", "slate2"]), .09, w * .97, ln / rows * 1.3, M @ T(0, 0, -ln / rows * .62), 0, .012, 1)
    # iron cresting along the ridge
    box("iron", .12, y1 - y0 + .3, .1, T(0, (y0 + y1) / 2, z0 + H + apex - .12), .02)
    for i in range(7):
        y = y0 + (y1 - y0) * (i + .5) / 7
        if i == 5:
            continue
        box("iron", .07, .07, .5 if i % 2 else .34, T(0, y, z0 + H + apex - .05, rx=rnd.uniform(-.12, .12)), 0, 0, .15)
    # buttresses and pinnacles
    for x in (-1, 1):
        for y in (yf - .05, .3, .3 + D / 2 - .1):
            corner = y != .3
            b = T(x * (W / 2 + .2), y, z0 - .28)
            box("stone2", .95, .95, .5, b, .06, .02, .94)
            box("stone", .74, .74, 2.0, b @ T(0, 0, .48), .05, .015, .95)
            box("stone2", .84, .84, .2, b @ T(0, 0, 2.42), 0, .012)
            box("stone", .58, .6, 1.35, b @ T(-x * .06, 0, 2.6), .045, .012, .94)
            if corner:
                box("stone2", .78, .78, .22, b @ T(-x * .06, 0, 3.92), .05, .012, 1.05)
                for q in range(4):   # little gables on each face of the pinnacle
                    prism("stone", [(-.27, 0), (.27, 0), (0, .46)], -.33, -.2, b @ T(-x * .06, 0, 4.13, rz=q * math.pi / 2), 0)
                broken = x > 0 and y > 0
                box("stone", .5, .5, .75 if broken else 1.75, b @ T(-x * .06, 0, 4.13), .03, .012, .55 if broken else .1)
                if not broken:
                    ball("pale", .13, b @ T(-x * .06, 0, 5.92), 1, (1, 1, 1.25))
            else:
                prism("stone2", [(-.42, 0), (.42, 0), (0, .5)], -.36, .36, b @ T(-x * .06, 0, 3.92), .04)
        # barred lancets down the sides
        for y in (.3 - 1.42, .3 + 1.4):
            S = T(x * W / 2, y, 0, rz=x * math.pi / 2)
            a = prism("pale", arch(1.05, z0 + 1.9, 1.0, 5, z0 + .85), -.14, .1, S, .035)
            cut(a, prism("void", arch(.72, z0 + 1.9, 1.0, 5, z0 + 1.02), -.5, .02, S, 0, keep=False))
            for i in (-1, 0, 1):
                box("iron", .05, .05, 1.55 if i == 0 else 1.25, S @ T(i * .19, -.04, z0 + 1.0), 0)
            box("iron", .7, .05, .06, S @ T(0, -.05, z0 + 1.75), 0)
    # a course of stone round the walls, a few blocks standing proud, rubble at the foot
    for x in (-1, 1):
        box("stone2", .2, D - .3, .2, T(x * W / 2, .3, z0 + H - .28), .04)
        box("stone2", .16, D - .3, .4, T(x * W / 2, .3, z0), .04)
        for k in range(6):
            box(rnd.choice(["stone2", "pale", "stone"]), .1, rnd.uniform(.35, .6), rnd.uniform(.2, .3), T(x * (W / 2 + .0), rnd.choice([-2.05, 0.95, -.4, 2.6]) + rnd.uniform(-.1, .1), z0 + rnd.uniform(.5, 2.9)), 0, .01)
    for x, y, s in ((2.75, -3.4, .4), (2.5, -3.75, .25), (-2.8, 3.5, .45), (2.9, 1.6, .3), (-2.7, -3.6, .22)):
        box("stone2", s * 1.3, s, s * .8, T(x, y, .27, rz=rnd.uniform(0, 3), rx=rnd.uniform(-.2, .2)), s * .15, s * .06, .8)
    for x in (-1, 1):   # a brazier each side of the steps
        box("stone2", .5, .5, .55, T(x * 1.75, -3.7, .29), .05, .015, .8)
        for k in range(3):
            tube("bone", [(x * 1.75 + (k - 1) * .13, -3.7 + (k % 2) * .1, .8), (x * 1.75 + (k - 1) * .13, -3.7 + (k % 2) * .1, .98 + .1 * (k % 2))], .055, 6)
    finish("crypt", OUT + "/crypt.glb", moss=.75, glow=True, dist=1.8, seed=2, sink=0, gain=1.35)


def blade():
    """A bone-hilted cleaver: a spine for a grip, ribs for a guard, a skull for a pommel, a black notched blade."""
    reset(31)
    # blade outline, x toward the cutting edge
    back = [(-.09, .2), (-.105, .5), (-.09, .8), (-.03, 1.06), (.1, 1.27)]
    edge = [(.2, 1.1), (.215, .93), (.175, .9), (.2, .83), (.185, .62), (.145, .585), (.17, .53), (.15, .36), (.12, .2)]
    pts = back + edge
    prism("iron", pts, -.034, .034, None, .0, .0)
    # bright ground edge: a wedge along the front
    bm = bmesh.new()
    outl = [(.12, .22)] + list(reversed(edge))[1:] + [(.1, 1.27)]
    fr, ba, tip = [], [], []
    for x, z in outl:
        end = z > 1.2
        fr.append(bm.verts.new((x - (.012 if end else .075), -.036, z - (.05 if end else 0))))
        ba.append(bm.verts.new((x - (.012 if end else .075), .036, z - (.05 if end else 0))))
        tip.append(bm.verts.new((x + (.012 if end else .022), 0, z + (.03 if end else 0))))
    for i in range(len(outl) - 1):
        bm.faces.new((fr[i], tip[i], tip[i + 1], fr[i + 1]))
        bm.faces.new((ba[i + 1], tip[i + 1], tip[i], ba[i]))
    o = add(bm, "edge")
    # fuller cut and rust near the guard
    for s in (-1, 1):
        prism("void", [(-.05, .3), (-.02, .3), (-.0, .75), (.035, .95), (.0, .93), (-.05, .75)], s * .034, s * .038, None, 0)
        prism("rust", [(-.092, .2), (.08, .2), (.05, .27), (.0, .24), (-.05, .31), (-.098, .28)], s * .034, s * .039, None, 0)
    # ribs for a guard
    for x in (-1, 1):
        for k, (r, z) in enumerate(((.3, .19), (.22, .12))):
            tube("bone" if k == 0 else "bone2", [(x * .03, 0, z - .02), (x * r * .6, 0, z - .035), (x * r * .98, 0, z + .03), (x * r * 1.02, 0, z + .13)], [.045, .04, .03, .008], 5)
    box("bone2", .15, .13, .13, T(0, 0, .1), .025, .004, .9)
    # vertebrae grip with a leather wrap
    for i in range(5):
        z = -.27 + i * .072
        box("bone" if i % 2 else "bone2", .092, .092, .062, T(0, 0, z), .016, .003, .85)
        box("bone2", .03, .05, .035, T(-.055, 0, z + .012, ry=-.4), .006)
    for z, a in ((-.2, .3), (-.06, -.3), (.04, .25)):
        box("leather", .115, .115, .045, T(0, 0, z, ry=a), .01)
    skull(T(0, .01, -.455), "bone", .21, False, 1)
    finish("blade", OUT + "/blade.glb", moss=0, grime=0, dist=.25, shade=.65, scars=.2)


def plinth(w, d, h=.2):
    box("stone2", w, d, h, T(), .05, .015, .96)


def round_stone():
    """A plain worn headstone, its top rubbed round, a cross cut in it."""
    reset(41)
    plinth(1.6, .9, .18)
    a = [(-.55, .15), (.55, .15), (.56, 1.15)] + [(.56 * math.cos(t * math.pi / 6), 1.2 + .5 * math.sin(t * math.pi / 6)) for t in range(1, 6)] + [(-.56, 1.12)]
    s = prism("stone", a, -.16, .17, T(rx=-.04), .06, .018)
    cut(s, prism("void", [(-.05, .75), (.05, .75), (.05, 1.08), (.2, 1.08), (.2, 1.18), (.05, 1.18), (.05, 1.4), (-.05, 1.4), (-.05, 1.18), (-.2, 1.18), (-.2, 1.08), (-.05, 1.08)], -.4, -.1, None, 0, keep=False),
        box("inset", .4, .8, .5, T(-.68, 0, 1.42, ry=-.5), 0, keep=False))
    for w, z in ((.6, .55), (.45, .43)):
        box("void", w, .03, .035, T(0, -.165, z), 0)
    finish("round", OUT + "/round.glb", moss=1.0, seed=12, sink=0)


def shoulder():
    """A coffin-shaped slab with an hourglass cut in it."""
    reset(43)
    plinth(1.55, .9)
    s = prism("stone", [(-.36, .15), (.36, .15), (.6, 1.45), (.34, 1.98), (-.34, 1.98), (-.6, 1.45)], -.15, .16, T(ry=-.04), .055, .012)
    cut(s, prism("stone", [(-.26, .4), (.26, .4), (.44, 1.42), (.26, 1.82), (-.26, 1.82), (-.44, 1.42)], -.4, -.09, T(ry=-.04), 0, keep=False))
    for z in (1.02, 1.58):
        box("pale", .4, .08, .07, T(-.05, -.12, z), .01)
    prism("pale", [(-.21, 1.09), (.11, 1.09), (-.02, 1.33), (.11, 1.58), (-.21, 1.58), (-.08, 1.33)], -.135, -.07, None, .012)
    for w, z in ((.4, .8), (.3, .68)):
        box("void", w, .03, .035, T(0, -.095, z), 0)
    finish("shoulder", OUT + "/shoulder.glb", moss=.9, seed=15, sink=0)


def wide_stone():
    """One stone for two: twin arches under a low peak."""
    reset(47)
    plinth(2.5, 1.0)
    s = prism("stone", [(-1.0, .15), (1.0, .15), (1.02, 1.15), (.8, 1.38), (0, 1.66), (-.8, 1.38), (-1.02, 1.15)], -.18, .19, None, .06, .015)
    for x in (-.48, .48):
        cut(s, prism("stone", arch(.68, .82, .9, 3, .36), -.4, -.1, T(x), 0, keep=False))
        for w, z in ((.4, .72), (.3, .58)):
            box("void", w, .03, .035, T(x, -.105, z), 0)
    prism("void", [(.9, 1.4), (.72, 1.12), (.8, .95), (.76, .95), (.67, 1.12), (.78, 1.42)], -.19, -.17, None, 0)
    skull(T(0, -.13, 1.1), "pale", .36, False, 1)
    finish("wide", OUT + "/wide.glb", moss=.95, seed=17, sink=0)


def roofed():
    """A stone under its own little roof, a candle niche in it."""
    reset(53)
    plinth(1.45, 1.05)
    s = box("stone", .95, .55, 1.25, T(0, 0, .18), .04, .012, .97)
    cut(s, prism("void", arch(.52, .95, .95, 4, .5), -.5, -.06, None, 0, keep=False))
    prism("stone2", [(-.7, 1.38), (.7, 1.38), (.7, 1.5), (0, 2.05), (-.7, 1.5)], -.42, .42, None, .05, .012)
    for x, h in ((-.1, .26), (.06, .4), (.15, .18)):
        tube("bone", [(x, -.17, .48), (x, -.17, .5 + h)], .05, 5)
    for x in (-.52, .52):
        box("stone2", .16, .42, 1.2, T(x, -.04, .18), 0, .012, .85)
    finish("roofed", OUT + "/roofed.glb", moss=.9, seed=19, sink=0)


def broken():
    """A headstone snapped across, its top lying at its foot."""
    reset(59)
    plinth(1.6, .95)
    prism("stone", [(-.56, .15), (.56, .15), (.57, .72), (.3, .86), (.12, .7), (-.15, .95), (-.32, .9), (-.57, 1.12)], -.16, .17, T(ry=.05), .035, .012)
    for w, z in ((.6, .5), (.42, .37)):
        box("void", w, .03, .035, T(0, -.165, z), 0)
    prism("stone", [(-.5, 0), (-.2, -.1), (0, .08), (.3, -.04), (.55, .1), (.42, .5), (0, .82), (-.42, .5)], -.14, .14, T(.25, -.72, .16, rx=-1.35, rz=.35), .045, .012)
    for x, y, q in ((-.6, -.6, .24), (.85, -.3, .18), (-.2, -.85, .14)):
        box("stone2", q * 1.3, q, q * .8, T(x, y, 0, rz=x * 3), 0, .03, .8)
    finish("broken", OUT + "/broken.glb", moss=1.0, seed=23, sink=0)


def wood_cross():
    """Two split boards tied into a cross, a cloth rag on one arm, on dug earth."""
    reset(61)
    L = T(0, 0, 0, ry=.07, rx=-.05)
    box("wood", .2, .13, 1.75, L @ T(0, 0, -.05), .025, .018, .85)
    box("wood", 1.05, .11, .18, L @ T(0, -.1, 1.13, ry=.09), .025, .018)
    for a in (.7, -.7):
        box("leather", .36, .3, .055, L @ T(0, -.05, 1.19, ry=a), 0, .006)
    prism("rust", [(-.5, 1.3), (-.28, 1.28), (-.3, .95), (-.36, .72), (-.42, .9), (-.48, .66)], -.2, -.165, L, 0, .012)
    ball("earth", .5, T(0, -.1, 0), 1, (1.15, .95, .32), .03)
    for x, y in ((-.42, -.4), (.4, -.42), (.52, .1)):
        box("stone2", .2, .17, .14, T(x, y, 0, rz=x * 4), 0, .02, .8)
    finish("wood_cross", OUT + "/wood_cross.glb", moss=.35, seed=27, sink=0)


def calvary():
    """A cross on a pillar on three steps."""
    reset(67)
    for w, z in ((1.7, 0), (1.25, .22), (.85, .44)):
        box("stone2" if z == 0 else "stone", w, w, .24, T(0, 0, z, rz=z * .06), .05, .015, .96)
    rings("stone", [[Vector((r * math.cos((i + .5) * math.tau / 8), r * math.sin((i + .5) * math.tau / 8), z)) for i in range(8)] for z, r in ((.64, .24), (.8, .17), (2.0, .13), (2.1, .22), (2.28, .24))], None, 0, .006)
    f, m, c = .13, .075, 2.95
    prism("pale", [(-m, 2.25), (m, 2.25), (m, c - m), (.36, c - f), (.42, c), (.36, c + f), (m, c + m), (f, c + .36), (0, c + .46), (-f, c + .36), (-m, c + m), (-.36, c + f), (-.42, c), (-.36, c - f), (-m, c - m)], -.09, .09, T(0, 0, 0), .025, .006)
    finish("calvary", OUT + "/calvary.glb", moss=.9, seed=29, sink=0)


def obelisk():
    """A tall four-sided needle, a skull set in its base, the tip chipped."""
    reset(71)
    box("stone2", 1.25, 1.25, .28, T(), .06, .015, .95)
    box("stone", .92, .92, .8, T(0, 0, .26), .05, .012, .95)
    box("stone2", 1.02, 1.02, .16, T(0, 0, 1.04), .04, .01)
    box("stone", .68, .68, 2.7, T(0, 0, 1.18), .045, .012, .62)
    rings("pale", [[Vector((x * w, y * w, z)) for x, y in ((-1, -1), (1, -1), (1, 1), (-1, 1))] for z, w in ((3.86, .215), (4.2, .06))], None, 0, .015)
    skull(T(0, -.4, .4), "pale", .5, False, 1)
    for z in (1.5, 1.8, 2.1, 2.4):   # cut marks climbing the shaft
        prism("void", [(-.09, z), (0, z - .08), (.09, z), (0, z + .08)], -.345 + (z - 1.18) * .048, -.2, None, 0)
    finish("obelisk", OUT + "/obelisk.glb", moss=.8, seed=31, sink=0)


def urn():
    """A lidded funeral urn with a rag of cloth over it."""
    reset(73)
    prof = ((0, .3), (.08, .3), (.14, .15), (.3, .17), (.62, .4), (.92, .42), (1.06, .27), (1.16, .27), (1.2, .35), (1.28, .34), (1.42, .13))
    rings("stone", [[Vector((r * math.cos(i * math.tau / 9), r * math.sin(i * math.tau / 9), z)) for i in range(9)] for z, r in prof], None, 0, .005)
    ball("pale", .1, T(0, 0, 1.49), 0)
    for x in (-1, 1):
        tube("iron", [(x * .38, 0, .95), (x * .56, 0, 1.0), (x * .54, 0, .76), (x * .4, 0, .68)], .035, 4)
    finish("urn", OUT + "/urn.glb", moss=.6, seed=33, sink=0)


def vault():
    """A low tomb for one: a chest of stone with a steep coped lid, columns at its corners."""
    reset(79)
    box("stone2", 3.2, 4.8, .3, T(), .07, .02, .97)
    box("stone", 2.3, 3.9, 1.35, T(0, 0, .28), .05, .015, .97)
    for x in (-1, 1):
        for y in (-1, 1):
            box("pale", .42, .42, 1.4, T(x * 1.1, y * 1.88, .28), .04, .012, .9)
        for y in (-1.0, 0, 1.0):
            prism("inset", arch(.66, 1.0, .9, 3, .5), -.03, .03, T(x * 1.14, y, 0, rz=x * math.pi / 2), 0)
    box("stone2", 2.75, 4.35, .2, T(0, 0, 1.62), .05, .015)
    prism("stone", [(-1.25, 1.8), (1.25, 1.8), (.9, 2.25), (0, 2.85), (-.9, 2.25)], -2.05, 2.05, None, .06, .02)
    prism("stone", arch(1.15, 1.0, .95, 4, .45), -2.06, -1.9, None, .04)
    skull(T(0, -2.02, .75), "bone", .78, False, 1)
    X = T(0, -1.9, 2.75)
    prism("pale", [(-.08, 0), (.08, 0), (.08, .32), (.28, .32), (.28, .48), (.08, .48), (.08, .75), (-.08, .75), (-.08, .48), (-.28, .48), (-.28, .32), (-.08, .32)], -.08, .08, X, .02, .006)
    for x, y, q in ((1.5, -2.2, .35), (-1.55, 1.7, .4), (1.6, .9, .25)):
        box("stone2", q * 1.3, q, q * .8, T(x, y, .1, rz=x * y), 0, .04, .8)
    finish("vault", OUT + "/vault.glb", moss=.9, seed=37, sink=0, dist=1.6)


def bars(xs, z0, top, bent=()):
    for i, x in enumerate(xs):
        h = top + (.14 if i % 2 else 0)
        M = T(x, 0, z0, ry=bent[i] if i < len(bent) else 0)
        box("iron", .075, .075, h - z0, M, 0)
        prism("iron", [(-.09, 0), (0, -.08), (.09, 0), (0, .3)], -.03, .03, M @ T(0, 0, h - z0 + .04), 0)


def fence_run(w, n, bent=(), skip=(), base=True):
    if base:
        box("stone2", w, .5, .3, T(), .05, .012)
        box("stone", w, .38, .16, T(0, 0, .28), .035, .01)
    xs = [(-w / 2 + w * (i + .5) / n) for i in range(n)]
    keep = [i for i in range(n) if i not in skip]
    bars([xs[i] for i in keep], .4 if base else .05, 1.75, [bent[i] if i < len(bent) else 0 for i in keep])
    return xs


def fences():
    """The iron fence on its stone foot: whole, broken, a pillar, a short span and a gate."""
    reset(83)
    fence_run(4, 10)
    for z in (.62, 1.5):
        box("iron", 4, .05, .08, T(0, 0, z), 0)
    finish("fence", OUT + "/fence.glb", moss=.7, seed=41, sink=0)
    reset(84)
    fence_run(4, 10, (0, 0, .1, .32, 0, 0, -.5, -.14, 0, 0), (4, 5))
    box("iron", 1.7, .05, .08, T(-1.15, 0, .62), 0)
    box("iron", 1.5, .05, .08, T(1.25, 0, .62), 0)
    box("iron", 1.5, .05, .08, T(-1.22, -.02, 1.48, ry=.07), 0)
    box("iron", 1.2, .05, .08, T(1.4, 0, 1.5), 0)
    for x, y, q in ((-.1, -.35, .3), (.35, -.42, .2)):
        box("stone2", q * 1.3, q, q * .8, T(x, y, 0, rz=x * 5), 0, .03, .8)
    tube("iron", [(-.5, -.45, .06), (.55, -.62, .06)], .045, 4)
    finish("fence_broken", OUT + "/fence_broken.glb", moss=.8, seed=42, sink=0)
    reset(85)
    box("stone2", .62, .62, .4, T(), .05, .012, .95)
    box("stone", .48, .48, 1.35, T(0, 0, .38), .04, .01, .95)
    box("stone2", .64, .64, .14, T(0, 0, 1.72), .035, .01)
    for q in range(4):
        prism("stone", [(-.24, 0), (.24, 0), (0, .36)], -.28, -.16, T(0, 0, 1.85, rz=q * math.pi / 2), 0)
    box("stone", .42, .42, .7, T(0, 0, 1.85), 0, .01, .12)
    finish("fence_pillar", OUT + "/fence_pillar.glb", moss=.8, seed=43, sink=0)
    reset(86)
    fence_run(2.5, 6)
    for z in (.62, 1.5):
        box("iron", 2.5, .05, .08, T(0, 0, z), 0)
    finish("fence_short", OUT + "/fence_short.glb", moss=.7, seed=44, sink=0)
    reset(87)
    for x in (-1, 1):
        box("stone", .4, .42, 1.9, T(x * 1.05), .04, .01, .92)
        prism("stone2", [(-.26, 1.88), (.26, 1.88), (0, 2.25)], -.25, .25, T(x * 1.05), .02)
        L = T(x * .85, 0, 0, rz=x * -.45)
        for i in range(4):
            box("iron", .06, .06, 1.35 + .1 * (3 - i), L @ T(-x * (.08 + i * .22), 0, .12), 0)
        for z in (.35, 1.3):
            box("iron", .78, .05, .08, L @ T(-x * .38, 0, z), 0)
    finish("gate", OUT + "/gate.glb", moss=.7, seed=45, sink=0)


def lamp():
    """An iron post with a crook and a caged lantern. The lantern hangs where the town puts its light."""
    reset(89)
    H = 4.0
    box("stone2", .6, .6, .3, T(), .05, .012, .85)
    tube("iron", [(0, 0, .25), (0, 0, .5), (0, 0, .55), (0, 0, 3.6)], [.13, .13, .075, .055], 6)
    tube("iron", [(0, 0, 3.5), (0, -.12, 3.88), (0, -.42, H - .03), (0, -.72, 3.85)], .05, 5)
    tube("iron", [(0, 0, 2.95), (0, -.28, 3.2), (0, -.3, 3.6)], .035, 4)
    c = T(0, -.72, 0)
    rings("iron", [[Vector((x * w, y * w, z)) for x, y in ((-1, -1), (1, -1), (1, 1), (-1, 1))] for z, w in ((3.6, .24), (3.86, .05))], c)
    box("iron", .4, .4, .06, c @ T(0, 0, 3.1), 0)
    for x in (-1, 1):
        for y in (-1, 1):
            box("iron", .05, .05, .46, c @ T(x * .17, y * .17, 3.14), 0)
    tube("bone", [(0, -.72, 3.16), (0, -.72, 3.36)], .08, 6)
    finish("lamp", OUT + "/lamp.glb", moss=0, grime=.2, seed=47, sink=0, dist=.6)


COFFIN = [(-.5, -1.45), (.5, -1.45), (.92, .55), (.55, 1.45), (-.55, 1.45), (-.92, .55)]


def coffin_box():
    """The coffin's walls and floor, hollow, its head to +y."""
    o = prism("wood", COFFIN, 0, .62, None, .04, .01, keep=True)
    # drawn standing, laid down: x stays, z becomes y
    o.data.transform(Matrix(((1, 0, 0, 0), (0, 0, 1, 0), (0, 1, 0, 0), (0, 0, 0, 1))))
    o.data.flip_normals()
    c = prism("wood", [(x * .84, z * .91) for x, z in COFFIN], .12, 1.2, None, 0, keep=False)
    c.data.transform(Matrix(((1, 0, 0, 0), (0, 0, 1, 0), (0, 1, 0, 0), (0, 0, 0, 1))))
    c.data.flip_normals()
    cut(o, c)


def lid(M):
    lay = Matrix(((1, 0, 0, 0), (0, 0, 1, 0), (0, 1, 0, 0), (0, 0, 0, 1)))
    for k, (s, z0, z1, c) in enumerate(((1.04, 0, .13, "wood"), (.8, .12, .22, "wood"))):
        o = prism(c, [(x * s, z * s) for x, z in COFFIN], z0, z1, None, .035, .01)
        o.data.transform(M @ lay)
        o.data.flip_normals()
    box("iron", .13, 1.7, .05, M @ T(0, 0, .21), 0)
    box("iron", .85, .13, .05, M @ T(0, .38, .212), 0)


def coffins():
    """A shut coffin with its lid pushed askew, and an open one with its owner in it."""
    reset(97)
    coffin_box()
    lid(T(.16, -.06, .62, rz=.13, ry=.04))
    for x in (-1, 1):
        for y in (-.6, .5):
            box("iron", .07, .3, .12, T(x * (.76 if y < 0 else .92), y, .25), 0)
    finish("coffin", OUT + "/coffin.glb", moss=0, grime=.3, seed=51, sink=0)
    reset(98)
    coffin_box()
    prism("leather", [(-.62, -1.2), (.62, -1.2), (.72, 1.2), (-.72, 1.2)], .13, .16, Matrix(((1, 0, 0, 0), (0, 0, 1, 0), (0, 1, 0, 0), (0, 0, 0, 1))), 0)
    skull(T(0, .72, .36, rx=-1.45), "bone", .52, True, 1)
    tube("bone2", [(0, .55, .26), (0, -.35, .24)], .055, 5)
    for i in range(4):
        y, w = .4 - i * .17, .34 - i * .03
        for x in (-1, 1):
            tube("bone", [(0, y, .3), (x * w * .7, y - .03, .42), (x * w, y - .06, .32), (x * w * .9, y - .08, .2)], .032, 4)
    for x in (-1, 1):
        tube("bone", [(x * .42, .4, .3), (x * .46, -.05, .27), (x * .1, -.12, .46)], .04, 4)
        tube("bone", [(x * .14, -.4, .28), (x * .2, -.85, .3), (x * .16, -1.25, .24)], .05, 4)
    box("bone2", .42, .16, .16, T(0, -.36, .2), .03, .01)
    tube("steel", [(0, .1, .5), (0, -.75, .46)], [.05, .01], 4)
    box("rust", .3, .06, .06, T(0, .0, .47), 0)
    finish("coffin_open", OUT + "/coffin_open.glb", moss=0, grime=.2, seed=52, sink=0)


def shrine():
    """A roadside shrine: a niche on a post, a skull in it, candles run down its shelf."""
    reset(101)
    box("stone2", 1.1, 1.1, .22, T(), .05, .012, .94)
    box("stone", .62, .56, .55, T(0, 0, .2), .04, .01, .85)
    box("stone2", 1.0, .86, .14, T(0, -.04, .73), .035, .01)
    s = prism("stone", arch(.84, 1.3, .95, 4, .85), -.24, .3, None, .04, .01)
    cut(s, prism("void", arch(.56, 1.26, .95, 4, .88), -.6, .1, None, 0, keep=False))
    skull(T(0, -.05, .87), "bone", .42, False, 1)
    for x, y, h in ((-.38, -.34, .3), (-.27, -.4, .16), (.3, -.38, .24), (.4, -.3, .42), (.18, -.42, .1)):
        tube("bone", [(x, y, .85), (x, y, .87 + h)], .055, 5)
        ball("bone2", .09, T(x, y, .86), 0, (1.2, 1.2, .4))
    finish("shrine", OUT + "/shrine.glb", moss=.6, seed=57, sink=0)


for f in (lancet_stone, ring_cross, mourner, crypt, blade, round_stone, shoulder, wide_stone, roofed, broken, wood_cross, calvary, obelisk, urn, vault, fences, lamp, coffins, shrine):
    if not only or f.__name__ in only:
        f()
for f in arms.ALL + town.ALL + rooms.ALL + sets.ALL + nature.ALL + bodies.ALL + creatures.ALL + bosses.ALL + clips.ALL + effects.ALL + people.ALL + kin_rooms.ALL + kin_land.ALL + night_barrow.ALL + night_cathedral.ALL + night_throne.ALL + night_abbey.ALL + night_walls.ALL + tale.ALL + landmarks.ALL + (items.ALL if only else ()):
    if not only or f.__name__ in only:
        f(OUT)
