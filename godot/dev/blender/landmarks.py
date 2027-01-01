"""R120: the valley's seven gates, each known by its outline alone: `lm_NAME` while its keeper stands, `lm_NAME_fallen` once he fell.
Four units to one of the map's. The road ends at the origin, fronts look to -y. Room to build in: x -2.4 to 2.4, y -1.2 to 3.4
(your party stands before that), the body under 4.6 high, one thin part up to 6.4."""
import functools, math
from mathutils import Vector, Matrix
from kit import *
from town import R, slates, spire, done
from nature import around

COL.update({
    "tallow": "e09a38", "lamp": "d6cdb8", "ember": "b8401a", "candle": "ff8c22", "coal": "8a3018", "palegold": "e0b862", "bonelight": "f4ecd6",
    "brick": "735342", "brick2": "574136", "turf": "5d5245", "ash": "8b867c",
    "oldiron": "6b6056", "shoot": "8a8f52",
})


def both(f):
    """One function a gate: made standing, then fallen."""
    @functools.wraps(f)
    def make(out):
        for fallen in (False, True):
            f(out, fallen)
    return make


def save(name, out, fallen, light, moss, seed, gain=1.7):
    name += "_fallen" * fallen
    shear(parts, Vector(), Vector((0, 0, -1)))   # cut off at the grass: finish() would only push it up, and bend the walls that lean
    done(name, out, None if fallen else light, moss=moss, seed=seed, gain=gain)
    me = bpy.context.view_layer.objects.active.data
    lo, hi = ([f(v.co[i] for v in me.vertices) for i in range(3)] for f in (min, max))
    ok = lo[0] >= -2.42 and hi[0] <= 2.42 and lo[1] >= -1.22 and hi[1] <= 3.42 and hi[2] <= 6.42 and len(me.polygons) <= (3000 if fallen else 3500) and len(me.materials) == (1 if fallen else 2)
    assert ok, (name, "is over its limits", [round(x, 2) for x in lo + hi], len(me.polygons), len(me.materials))


def along(a, b):
    """Stands on `a` with its z toward `b`."""
    a, b = Vector(a), Vector(b)
    return Matrix.Translation(a) @ (b - a).to_track_quat('Z', 'Y').to_matrix().to_4x4()


def chain(pts, s=.3, r=.045, n=6, cols=("rust", "iron", "iron"), wall=None):
    """Links laid along a line, every other one on edge; round a `wall` (its foot, its top) they lie against it instead."""
    pts = [Vector(p) for p in pts]
    left = 0.0
    k = 0
    for a, b in zip(pts, pts[1:]):
        ln = (b - a).length
        while left < ln:
            at = a.lerp(b, left / ln)
            M = along(at, b) @ Matrix.Rotation(R * (k % 2), 4, 'Z')
            if wall:
                foot, top = map(Vector, wall)
                up = (top - foot).normalized()
                z = (b - a).normalized()
                y = (at - foot - up * (at - foot).dot(up))
                y = (y - z * y.dot(z)).normalized()
                M = Matrix.Translation(at) @ Matrix((y.cross(z), y, z)).transposed().to_4x4() @ Matrix.Rotation(.5 if k % 2 else -.35, 4, 'Z')
            link(M, s, r, n, cols[k % len(cols)])
            left += s * .78
            k += 1
        left -= ln


def link(M, s, r, n=6, col="iron"):
    tube(col, [M @ Vector((s * .33 * math.cos(i * math.tau / n + .52), 0, s * .58 * math.sin(i * math.tau / n + .52))) for i in range(n + 1)], r, 4)


def standing(M, w, d, h, col="stone2"):
    """An upright stone nobody squared."""
    rings(col, [[Vector((x * w / 2 * k + q, y * d / 2 * k, z + (rnd.uniform(-.12, .08) if z == h else 0))) for x, y in ((-1, -.6), (-.4, -1), (.6, -1), (1, .3), (.3, 1), (-.9, .8))]
                for z, k, q in ((0, 1, 0), (h * .5, rnd.uniform(.9, 1.1), rnd.uniform(-.05, .05)), (h, rnd.uniform(.6, .8), rnd.uniform(-.1, .1)))], M, 0, .02)


def rubble(n, at, spread, cols=("stone", "stone2"), s=(.2, .5)):
    for _ in range(n):
        box(rnd.choice(cols), rnd.uniform(*s), rnd.uniform(*s) * .8, rnd.uniform(.14, .3), T(at[0] + rnd.uniform(-1, 1) * spread[0], at[1] + rnd.uniform(-1, 1) * spread[1], 0, rz=rnd.uniform(0, 3), rx=rnd.uniform(-.25, .25)), 0, .03)


def shear(objs, at, no):
    """Breaks everything in `objs` off along a plane."""
    for o in objs:
        bm = bmesh.new()
        bm.from_mesh(o.data)
        g = bmesh.ops.bisect_plane(bm, geom=bm.verts[:] + bm.edges[:] + bm.faces[:], plane_co=at, plane_no=no, clear_outer=True)
        if any(f for e in g["geom_cut"] if isinstance(e, bmesh.types.BMEdge) for f in e.link_faces if len(bm.faces) > 5):
            bmesh.ops.holes_fill(bm, edges=[e for e in bm.edges if e.is_boundary and all(abs((v.co - at).dot(no)) < 1e-3 for v in e.verts)])
        bm.to_mesh(o.data)
        bm.free()


def disc(x, z, r, n=12):
    return [(x + r * math.cos(math.tau * i / n), z + r * math.sin(math.tau * i / n)) for i in range(n)]


def vault(w, spring, n=9):
    return [(-w / 2, 0), (w / 2, 0)] + [(w / 2 * math.cos(math.pi * i / n), spring + w / 2 * math.sin(math.pi * i / n)) for i in range(n + 1)]


# ---------------------------------------------------------------- the Rat Warren
def hide(M, full=True):
    """A skin laced into a frame of poles."""
    for x in (-1, 1):
        tube("wood", [(x * .62, .05, 0), (x * .56, 0, 2.5)], .07, 5, M)
    for z in (.45, 2.2):
        tube("wood", [(-.78, 0, z), (.78, 0, z + .05)], .06, 5, M)
    tube("wood", [(0, .75, 0), (0, .03, 2.2)], .055, 4, M)
    if not full:
        for x, z, l in ((-.4, 2.16, .5), (.1, 2.18, .3), (.42, 2.18, .65)):   # cut lacing
            tube("string", [(x, -.03, z), (x + .03, -.05, z - l)], .025, 3, M)
        return
    prism("hide", [(-.14, 2.16), (0, 2.02), (.14, 2.16), (.24, 1.92), (.54, 2.1), (.5, 1.78), (.3, 1.6), (.28, 1.15), (.5, .9), (.54, .56), (.26, .72), (.06, .8), (0, .5), (-.06, .8), (-.26, .72), (-.54, .56), (-.5, .9), (-.28, 1.15), (-.3, 1.6), (-.5, 1.78), (-.54, 2.1), (-.24, 1.92)], -.06, .0, M, 0, .012)


@both
def lm_warren(out, fallen):
    """The old tannery: a crooked brick stack over a low drain, hides drying on their frames."""
    reset(2401)
    V = T(-.15, 0)
    body = prism("brick2", vault(2.3, .35), -.8, 1.7, V, 0)
    cut(body, prism("void", vault(1.5, .35), -2, -.2, V, 0, keep=False))
    n = 9
    for y0, y1, w in ((-1.0, -.62, 1.14), (.35, .6, 1.2), (1.5, 1.76, 1.2)):   # rings of brick at the mouth and down the back
        for i in range(n):
            a0, a1 = math.pi * i / n + .02, math.pi * (i + 1) / n - .02
            k = 1.06 if i % 2 else 1
            prism("brick" if i % 3 else "brick2", [(q * math.cos(a), .35 + q * math.sin(a)) for q, a in ((.74 if y0 < 0 else 1.0, a0), (w * k, a0), (w * k, a1), (.74 if y0 < 0 else 1.0, a1))], y0, y1, V, 0, .01)
        for x in (-1, 1):
            box("brick", .44 if y0 < 0 else .26, y1 - y0, .36, V @ T(x * (.95 if y0 < 0 else 1.1), (y0 + y1) / 2), 0)
    light = "soot" if fallen else "tallow"
    prism(light, vault(1.34, .32), -.3, -.21, V, 0)
    box(light, 1.0, .62, .07, V @ T(0, -.55), 0)
    prism(light, disc(0, .85, .3, 8), 1.7, 1.78, V, 0)   # a vent at the back
    for x in (-.14, .14):
        box("iron", .07, .08, .7, V @ T(x, 1.8, .5), 0)
    if not fallen:
        for x in (-.34, .0, .3):   # rats at the grate
            for e in (-.05, .05):
                ball("eyes", .035, V @ T(x + e, -.93, .2 + .1 * (x == 0)), 0)
            ball("soot", .15, V @ T(x, -.8, .14 + .1 * (x == 0)), 1, (1, 1.5, .8))
    G = V @ T(0, -.84, .05) if not fallen else V @ T(.1, -1.02, .1, rx=-1.35, rz=.12) @ T(0, 0, -.05)
    for i in range(5):
        x = -.56 + i * .28
        box("iron", .075, .075, .3 + math.sqrt(max(0, .74 ** 2 - x * x)), G @ T(x, 0, 0, ry=.15 * (fallen and i == 3)), 0)
    box("iron", 1.45, .07, .09, G @ T(0, 0, .42), 0)

    # the stack: five drums, each set a little wrong on the one below
    def drum(M, i):
        w = 1.42 - .15 * i
        walls(w, w, 1.1, M, 1 - .13 / w, "brick" if i < 3 else "brick2", course=.33, long=.5, gap=.05, off=.04)
        if i in (1, 4):
            box("brick2", w * 1.1, w * 1.1, .16, M @ T(0, 0, .96), 0, .015)
    M = T(-1.45, 2.3, 0, rx=.02)
    box("stone2", 1.75, 1.75, .35, M, .04, .02)
    bend = (.0, .17, .1, -.3, -.17)
    for i in range(2 if fallen else 5):
        M = M @ T(0, 0, 0 if i == 0 else 1.09, ry=bend[i], rx=.03 * (-1) ** i)
        drum(M, i)
    if fallen:
        for i in range(7):   # the broken edge
            a = i * math.tau / 7
            box("brick" if i % 2 else "brick2", .4, .3, .2 + .6 * abs(math.sin(i * 1.9)), M @ T(.42 * math.cos(a), .42 * math.sin(a), 1.04, rz=a), 0, .03)
        box("void", .55, .55, .06, M @ T(0, 0, 1.07), 0)
        L = along((-.75, 1.55, 1.75), (1.42, -.3, .42))   # the rest lies across the drain
        for i, (z, tw) in enumerate(((0, .2), (1.12, -.15), (2.2, .35))):
            drum(L @ T(.05 * i, 0, z, rz=tw, rx=.1 * (i - 1)), i + 2)
        rubble(16, (.3, .3), (1.75, 1.1), ("brick", "brick2", "brick"), (.2, .42))
    else:
        rings("soot", [[Vector((q * math.cos(k * math.tau / 7), q * math.sin(k * math.tau / 7), z)) for k in range(7)] for z, q in ((1.05, .34), (1.4, .26))], M)
    hide(T(1.5, -.3, 0, rz=.35), not fallen)
    hide(T(1.55, 2.6, 0, rz=-.5) if not fallen else T(1.35, 3.15, .1, rz=.1, rx=1.3), not fallen)
    hide(T(.15, 3.05, 0, rz=.25 + math.pi), not fallen)
    save("lm_warren", out, fallen, "tallow", .25, 2401)


# ---------------------------------------------------------------- the Sunken Crypt
@both
def lm_crypt(out, fallen):
    """A family vault going down by one corner in its own square pool."""
    reset(2403)
    for q, (a, b) in enumerate(((4.5, 4.2), (4.2, 4.5)) * 2):   # the kerb
        n = 5
        for i in range(n):
            if fallen and q == 0 and i == 1:   # where the water got out
                continue
            box("pale" if (i + q) % 3 else "stone", a / n - .04, .4, .46 + rnd.uniform(-.03, .03), T(0, 1.05, 0, rz=q * R) @ T(-a / 2 + a * (i + .5) / n, -b / 2 + .2), 0, .025)
    for x in (-1, 1):
        for y in (-1, 1):
            P = T(x * 2.0, 1.05 + y * 1.84)
            lean = (x, y) == (1, -1) and fallen
            box("stone2", .66, .66, .78, P, .04, .01)
            if not lean:
                box("pale", .5, .5, .5, P @ T(0, 0, .78), 0, .01, .05)
    if fallen:
        box("earth", 3.9, 3.6, .12, T(0, 1.05), 0)
        for i in range(9):
            ball("earth", rnd.uniform(.3, .6), T(rnd.uniform(-1.5, 1.5), rnd.uniform(-.4, 2.6), .08, rz=i), 1, (1.2, 1, .28), .03)
        for p in (((-1.6, -.5), (-.9, -.1), (-1.0, .6)), ((-.9, -.1), (-.2, -.4), (.6, -.15)), ((-1.6, 1.7), (-1.2, 1.2), (-1.6, .9)), ((1.3, -.5), (1.6, .3), (1.4, .9))):
            tube("void", [(x, y, .13) for x, y in p], .05, 3)
        box("earth", .8, .5, .07, T(-.95, -.9, 0), 0, .03)
    else:
        box("void", 3.9, 3.6, .38, T(0, 1.05), 0)
        for x, y, a in ((.05, -.2, 0), (-1.35, 1.4, -R), (1.55, 1.4, R), (0, 2.72, math.pi)):   # the lamp on the water, rippling out on every side
            for d, w in ((0, .36), (.2, .26), (.37, .14)):
                rings("lamp", [[Vector((w * math.cos(k * math.tau / 8), .07 * math.sin(k * math.tau / 8), z)) for k in range(8)] for z in (.37, .395)], T(x, y, 0, rz=a) @ T(0, -d))
    V = T(.05, 1.42, -.98, ry=.34, rx=-.07, rz=.12) if not fallen else T(0, 1.34, -1.08, ry=.38, rx=-.1, rz=.12)
    W, D, H = 2.1, 2.3, 2.55
    b = box("inset", W, D, H, V, 0)
    yf = -D / 2
    for q in (1, 2, 3):
        a, d = ((W, D), (D, W))[q % 2]
        bricks([(.6, -a / 2, a / 2, -d / 2), (H, -a / 2, a / 2, -d / 2)], "stone", V @ T(rz=q * R), course=.5, long=.8)
    cut(b, prism("void", arch(1.15, 1.75, .9, 5, .5), yf - 1, yf + .8, V, 0, keep=False))
    fr = prism("pale", arch(1.75, 1.75, .9, 5, .5), yf - .18, yf + .05, V, 0, .01)
    cut(fr, prism("inset", arch(1.15, 1.75, .9, 5, 0), yf - 1, yf + 1, V, 0, keep=False))
    for x in (-1, 1):
        for y in (-1, 1):
            box("stone2", .42, .42, H + .1, V @ T(x * W / 2, y * D / 2), 0, .012)
            box("pale", .54, .54, .16, V @ T(x * W / 2, y * D / 2, H + .05), 0)
    if fallen:
        lost = ((-1.0, 3.4), (-.55, 3.2), (-.2, 3.45), (.25, 3.15))
    else:
        lost = ((0, H + 1.45),)
    for y0, y1 in ((yf - .16, yf + .14), (D / 2 - .1, D / 2 + .16)):
        g = [(1.25, H), (1.25, H + .12)] + ([(0, H + 1.45)] if y0 > 0 or not fallen else [(.5, H + .85), (.2, H + .5), (-.15, H + .75), (-.5, H + .45)]) + [(-1.25, H + .12), (-1.25, H)]
        prism("pale", g, y0, y1, V, 0, .01)
    was = len(parts)
    slates(1.25, yf + .1, D / 2 - .02, H + .05, 1.3, V, 3, 4, ("slate", "slate2", "slate"), 0 if not fallen else .0, .1, .14, .1)
    if fallen:   # the roof stove in
        shear(parts[was:], V @ Vector((-.1, .1, H + .62)), V.to_3x3() @ Vector((-.75, -.35, .8)).normalized())
        box("void", 2.1, 2.1, .1, V @ T(0, 0, H), 0)
        for i, x in enumerate((-.9, -.1, .7)):   # rafters
            tube("beam", [V @ Vector((-1.15, x, H + .1)), V @ Vector((-.35, x + .1, H + .75 - .25 * i))], .07, 4)
        for x, y, z, a in ((-1.5, .1, .5, .9), (-1.55, .95, .42, .8)):
            box("slate", .14, .7, .8, T(x, y, z - .35, ry=a, rz=.2), 0, .02)
        rubble(6, (-1.2, .3), (.5, .9), ("pale", "stone"), (.2, .4))
        # his bars, flat in the mud; the door stands open with his ring of keys on it
        B = T(-.35, -.48, .16, rx=-1.5, rz=.25)
        for i in range(5):
            box("iron", .07, .07, 1.0, B @ T(-.5 + i * .25, 0, -.4), 0)
        for z in (-.2, .35):
            box("iron", 1.15, .06, .08, B @ T(0, 0, z), 0)
        L = V @ T(.6, yf - .1, .0, rz=-.5)
        prism("slate", [(0, 1.15), (.85, 1.15), (.85, 2.0), (.45, 2.5), (0, 2.66)], -.14, .02, L, 0, .012)
        K = L @ T(.45, -.2, 1.78)
        tube("gold", [K @ Vector((.24 * math.cos(i * math.tau / 9), 0, .24 * math.sin(i * math.tau / 9))) for i in range(10)], .045, 4)
        for a in (-.35, .05, .4):
            J = K @ T(0, -.04, 0, ry=a)
            box("gold", .06, .05, .5, J @ T(0, 0, -.72), 0)
            box("gold", .17, .05, .13, J @ T(.07, 0, -.7), 0)
    else:
        for i in range(4):
            box("iron", .065, .065, 2.5 - (.25 if i in (0, 3) else 0) - .6, V @ T(-.39 + i * .26, yf + .02, .6), 0)
        box("iron", 1.15, .06, .08, V @ T(0, yf, 1.75), 0)
        ball("lamp", .36, V @ T(0, yf + .06, 1.88), 1, (1, .6, 1.3))
        P = V @ T(.62, 0, H + .7, ry=math.atan2(1.3, 1.25))   # slates gone on the low side, and the lamp under them
        box("soot", .66, .76, .17, P, 0, .02)
        box("lamp", .44, .5, .19, P, 0, .03)
        for q, d in ((1, W), (2, D), (3, W)):   # a slit in each other wall
            F = V @ T(rz=q * R) @ T(0, -d / 2 - .03)
            box("lamp", .3, .07, .85, F @ T(0, 0, 1.45), 0)
            box("pale", .58, .14, .15, F @ T(0, 0, 2.3), 0)
        rings("stone2", [[Vector((q * math.cos(k * math.tau / 7), q * math.sin(k * math.tau / 7), z)) for k in range(7)] for z, q in ((0, .17), (.12, .1), (.3, .2), (.42, .07))], V @ T(0, yf, H + 1.35))
    prism("stone2", [(-.24, H + .78), (.24, H + .78), (.24, H + .5), (0, H + .2), (-.24, H + .5)], yf - .26, yf - .14, V, 0) if not fallen else None
    save("lm_crypt", out, fallen, "lamp", .35, 2403)


# ---------------------------------------------------------------- the Ashen Barrow
@both
def lm_barrow(out, fallen):
    """A burnt mound split at the crown, in a ring of eleven stones and one gap where the twelfth should be."""
    reset(2405)
    C = T(0, 1.1)
    top, rad = (1.65 if fallen else 2.35), 1.82
    up = lambda d: top * (1 - min(1, d / rad) ** 2.3) - (.7 * max(0, 1 - d / .9) if fallen else 0)   # fallen: the crown gone down into itself
    ways = (-1.75, .45, 2.5)   # three cracks, so that every side sees one
    for a, b in zip(ways, ways[1:] + (ways[0] + math.tau,)):   # so the mound is three lobes of burnt turf round a heart
        rows = []
        for d in (1.82, 1.66, 1.4, 1.1, .8, .5, .25):
            g = (.025 + .13 * (1 - d / rad)) / d + rnd.uniform(0, .025)
            fan = [a + g + (b - a - 2 * g) * i / 6 for i in range(7)]
            rows.append([around(q, d, max(.02, up(d) + rnd.uniform(-.06, .06))) for q in fan] + [around(b - g, d), around(a + g, d)])
        rings("turf", rows, C)
    rings("soot" if fallen else "ember", [[around(k * math.tau / 12, d, max(.0, up(d) * .8 - .02)) for k in range(12)] for d in (1.76, 1.4, 1.0, .6, .2)], C)
    hot = "void" if fallen else "ember"
    for k in range(6):   # thinner seams between them
        a = ways[k // 2] + (.75, 1.45)[k % 2] + rnd.uniform(-.1, .1)
        d0 = (.75, .95)[k % 2]
        pts = []
        for i in range(6):
            d = d0 + (1.8 - d0) * i / 5
            pts.append(C @ around(a + rnd.uniform(-.13, .13) * (i > 0), d, max(.03, up(d))))
        tube(hot, pts, [.02, .07, .075, .065, .05, .02], 4)
    for k in range(11):   # twelve places, and nobody in the one toward the road
        a = -R + (k + 1) * math.tau / 12
        h = 1.35 + .6 * (.5 + .5 * math.sin(a)) + rnd.uniform(-.12, .15)
        S = C @ T(rz=a) @ T(2.0 if not fallen else 1.93, 0, -.05, rz=R)
        w = rnd.uniform(.58, .7)
        if fallen and k in (2, 5, 8):
            standing(C @ T(rz=a + .1) @ T(1.95, -.35, .16, rx=-1.45), w, .32, h, "stone2")
        else:
            standing(S @ T(rx=rnd.uniform(-.08, .03) + (rnd.uniform(-.1, .1) if fallen else 0), ry=rnd.uniform(-.07, .07) * (2.5 if fallen else 1)), w, .34, h, "stone2" if k % 3 else "slate")
    if fallen:
        for i in range(13):
            d, a = (0, 0) if i == 0 else (rnd.uniform(.35, 1.25), i * 2.4)
            ball("ash", rnd.uniform(.34, .52) if i else .7, C @ T(0, 0, up(d) - .04) @ Matrix.Translation(around(a, d)) @ T(rz=a, ry=.9 * (d / rad)), 1, (1.35, 1.1, .17), .02)
        for k in range(5):
            a = 1.1 + k * 1.3
            ball("ash", .34, C @ Matrix.Translation(around(a, 1.72, .08)), 1, (1.4, .9, .2), .02)
    save("lm_barrow", out, fallen, "ember", .2, 2405)


# ---------------------------------------------------------------- the Hollow Cathedral
def tooth(M, h, w=.4, col="pale"):
    """A pinnacle, set in the gable like a tooth in a jaw."""
    box("stone2", w * 1.15, w * 1.15, .22, M @ T(0, 0, -.1), 0)
    rings(col, [[Vector((x * w / 2 * k + b, y * w / 2 * k, z)) for x, y in ((-1, -1), (1, -1), (1, 1), (-1, 1))] for z, k, b in ((.1, .9, 0), (h * .45, .82, .01), (h * .8, .42, .03), (h, .05, .05))], M, 0, .008)


def gable(y, out_, whole, crown):
    """One end of the church: a doorway, a round window with nothing in it. `out_` is the way its buttresses face."""
    M = T(0, y, 0, rz=0 if out_ < 0 else math.pi)
    half, sh, ap, cz = 2.0, 2.55, 4.55, 3.0
    if whole:
        line = [(-half, 0), (half, 0), (half, sh), (0, ap), (-half, sh)]
    else:
        line = [(-half, 0), (half, 0), (half, 2.3), (1.65, 1.9), (1.35, 2.1), (1.05, 1.35), (.7, 1.5), (.55, 1.05), (-.6, 1.05), (-.75, .75), (-1.1, 1.0), (-1.45, .7), (-1.7, 1.15), (-half, .9)]
    g = prism("inset", line, -.24, .24, M, 0)
    cut(g, prism("inset", arch(1.05, .95, .95, 4, -.1), -1, 1, M, 0, keep=False))
    if whole:
        cut(g, prism("inset", disc(0, cz, .74), -1, 1, M, 0, keep=False))
    for F in (M, M @ T(rz=math.pi)):
        for s in (-1, 1):
            t = 1.9 if whole else (1.3 if (s > 0) == (F is M) else .72)
            bricks([(0, *sorted((s * half, s * .62)), -.24), (t, *sorted((s * half, s * .62)), -.24)], "stone", F, course=.45, long=.75)
        if whole:
            bricks([(1.93, -half, half, -.24), (sh, -half, half, -.24), (ap - .1, -.1, .1, -.24)], "stone", F, course=.45, long=.75, hole=(0, cz, 1.02))
    fr = prism("pale", arch(1.4, .95, .95, 4, 0), -.36, .36, M, 0, .008) if whole else None
    if fr:
        cut(fr, prism("inset", arch(1.05, .95, .95, 4, -.1), -1, 1, M, 0, keep=False))
        rose(M @ T(0, 0, cz))
        for s in (-1, 1):   # the coping under the teeth
            tube("stone2", [(s * 2.1, 0, sh), (0, 0, ap + .05)], .27, 4, M)
    for s in (-1, 1):   # buttresses
        h = 2.5 if whole else (1.9 if s * -out_ > 0 else .8)
        box("stone2", .55, .62, h * .55, M @ T(s * 1.72, -.3), 0, .015)
        box("stone", .46, .36, h * .42, M @ T(s * 1.72, -.28, h * .54), 0, .015, .9)
    for x, h in crown:
        z = sh + (ap - sh) * (1 - abs(x) / half)
        tooth(M @ T(x, 0, z + .12), h, .46 if x else .5)
    return M


def rose(M, n=12, gone=()):
    for i in range(n):
        if i in gone:
            continue
        a0, a1 = math.tau * i / n + .015, math.tau * (i + 1) / n - .015
        prism("pale" if i % 2 else "stone", [(q * math.cos(a), q * math.sin(a)) for q, a in ((.72, a0), (1.0, a0), (1.0, a1), (.72, a1))], -.34, .34, M, 0, .008)


@both
def lm_cathedral(out, fallen):
    """Two gable ends with the church between them gone; pinnacles like teeth, candles in the empty window."""
    reset(2407)
    jaw = ((-2.0, 1.25), (-1.5, .8), (-1.0, 1.15), (-.5, .85), (0, 1.7), (.5, .95), (1.0, .75), (1.5, 1.1), (2.0, 1.35))
    box("stone2", 3.7, 4.0, .1, T(0, 1.05), 0, .02)
    for x in (-1, 1):   # all that is left of the nave
        for y in (.35, 1.75):
            tube("stone", [(x * 1.35, y, .05), (x * 1.35, y, .3 + .35 * (x * y > 0))], [.3, .24], 7)
    was = len(parts)
    back = gable(2.75, 1, True, jaw if not fallen else ((2.0, 1.2), (1.5, .8), (1.0, .5), (.5, .8)))
    if fallen:   # its crown and one shoulder gone, half the window with them
        shear(parts[was:], Vector((.9, 2.75, 4.0)), Vector((-1.6, 0, 2.7)).normalized())
    front = gable(-.56, -1, not fallen, () if fallen else [(x, h if x else .3) for x, h in jaw])   # its middle tooth is snapped: whole, it cut the window behind into two eyes
    for M in ((back,) if fallen else (front, back)):
        if not fallen:   # the candles burn as one: a sheet of flame in the round window, its tongues uneven
            prism("candle", [(.72 * math.cos(a), 3 + .72 * math.sin(a)) for a in (math.pi + k * math.pi / 8 for k in range(9))] + [(.66, 3.26), (.5, 3.08), (.36, 3.5), (.22, 3.2), (.04, 3.64), (-.12, 3.24), (-.3, 3.5), (-.42, 3.12), (-.64, 3.3)], -.05, .05, M, 0)
            if M is front:   # dark at its back: seen from behind over the other gable's spire, it made a face
                prism("soot", disc(0, 3, .73), .07, .12, M, 0)
        for i, (x, h) in enumerate(((-.34, .2), (.0, .34), (.36, .24)) if not fallen else ((-.45, .3), (-.2, .55), (.06, .3), (.28, .65), (.5, .3))):
            z = 3.0 - math.sqrt(.7 ** 2 - x * x)
            for y in (-.2, .2) if not fallen else (0,):   # seen dark before it, from either side
                tube("bone2", [(x, y, z - .05), (x, y, z + h)], .065, 5, M)
    if fallen:
        F = T(.1, 1.0, .5, rx=-1.22, rz=.2)   # the round window on the grass
        rose(F, gone=(2, 3))
        for x, y, a, h in ((-1.55, .9, .5, 1.0), (1.6, .4, 2.4, 1.2), (1.5, 1.9, 1.3, .8), (-.9, -1.0, 1.9, .9)):   # teeth
            tooth(T(x, y, .2, rz=a) @ T(ry=1.5), h, .4)
        rubble(22, (0, .5), (1.8, 1.1), ("stone", "stone2", "pale"), (.25, .55))
    save("lm_cathedral", out, fallen, "candle", .45, 2407, 1.2)   # pale stone, and a lamp at its door


# ---------------------------------------------------------------- the Iron Orchard
def iron_tree(x, y, turn, h, fallen, split=False):
    """A tree of iron cut back to its knuckles every year, its boughs held up on crutches."""
    M = T(x, y, 0, rz=turn)
    crown = Vector((.06, 0, h))
    for k in range(4):   # roots
        a = k * R + .5
        tube("oldiron", [around(a, .1, .5), around(a, .36, .14), around(a + .3, .68, -.02)], [.2, .13, .02], 4, M)
    if split:
        for s in (-1, 1):
            tube("oldiron", [(s * .06, 0, 0), (s * .16, 0, .7), (s * .5, .05 * s, h * .75), (s * .95, .1 * s, h * 1.0)], [.3, .26, .24, .27], 6, M, .025)
            tube("rust", [(s * .06, -.02, .45), (s * .3, -.03, h * .6), (s * .68, 0, h * .95)], [.17, .19, .12], 4, M @ T(-s * .08, 0, .08))
            for j in range(3):
                e = Vector((s * .95, .1 * s, h))
                tube("oldiron", [e, e + Vector((s * .1 * j, (j - 1) * .3, .35 + .1 * j))], [.1, .03], 4, M)
        return M
    tube("oldiron", [(0, 0, 0), (.12, 0, h * .35), (-.1, 0, h * .7), crown], [.44, .33, .34, .42], 7, M, .03)
    n = 3
    for k in range(n):
        a = k * math.tau / n + .35
        elbow = crown + around(a, .52, .05)
        end = crown + around(a + .12, .82, .5)
        tube("oldiron", [crown - Vector((0, 0, .1)), elbow, end], [.26, .2, .22], 5, M, .015)
        ball("rust" if k % 2 else "oldiron", .36, M @ Matrix.Translation(end), 1, (1, 1, .9), .03)   # the knuckle
        for j in range(3):   # this year's shoots, all clipped at one height
            b = j * math.tau / 3 + k
            q = end + around(b, .2, .2)
            if fallen and (j + k) % 3:
                continue
            tube("oldiron", [q, q + around(b, .12, .3 if fallen else .55)], [.085, .06], 4, M)
        if not fallen:
            tube("iron", [end + around(a, .1, -.2), end + around(a, .1, -.6)], .03, 3, M)
            ball("coal", .18, M @ Matrix.Translation(end + around(a, .1, -.8)), 1, (1, 1, 1.15))
            ball("coal", .13, M @ Matrix.Translation(elbow + around(a + 1.2, .3, -.5)), 1, (1, 1, 1.15))
        if k % 2 == 0 and not (fallen and k):   # a crutch under every other bough
            foot = around(a + .5, 1.0, 0)
            fork = elbow + around(a + .3, .1, -.25)
            tube("wood", [foot, fork], .09, 5, M)
            tube("wood", [fork + around(a + R, .22, .12), fork - Vector((0, 0, .12)), fork - around(a + R, .22, -.12)], .06, 4, M)
    return M


@both
def lm_orchard(out, fallen):
    """Three little iron trees, clipped and propped, kept in behind spikes."""
    reset(2409)
    box("earth", 4.1, 3.9, .09, T(0, 1.05), 0, .03)
    for q, (a, b) in enumerate(((4.4, 4.1), (4.1, 4.4)) * 2):
        S = T(0, 1.05, 0, rz=q * R) @ T(0, -b / 2)
        n = 8
        for i in range(n):
            x = -a / 2 + a * i / n
            if q == 0 and i in ((3, 4, 5, 6) if fallen else (3, 4, 5)):   # the way in
                continue
            bent = -.45 * abs(math.sin(i * 2.3 + q)) if fallen and (i + q) % 3 == 0 else 0
            post = i == 0
            P = S @ T(x, 0, 0, rx=bent, ry=bent * .4)
            box("oldiron" if not post else "stone2", .26 if post else .07, .26 if post else .07, .95 if post else .62, P, 0)
            rings("rust" if i % 2 else "iron", [[Vector((d * w * 1.0, e * w * 1.0, z)) for d, e in ((-1, 0), (0, -1), (1, 0), (0, 1))] for z, w in ((0, .04), (.1, .11 if not post else .2), (.42, .006))], P @ T(0, 0, .95 if post else .6))
        for z in (.2, .5):
            if q == 0:
                for s in (-1, 1):
                    box("oldiron", 1.45, .05, .08, S @ T(s * 1.5, 0, z, ry=.12 * fallen * s), 0)
            elif not (fallen and q == 1 and z > .4):
                box("oldiron", a, .05, .08, S @ T(0, 0, z), 0)
    iron_tree(-1.15, .3, .5, 2.55, fallen)
    iron_tree(1.15, .2, 1.6, 2.2, fallen, fallen)
    iron_tree(.05, 2.15, 1.1, 2.95, fallen)
    if fallen:
        for i in range(15):   # windfalls, gone out
            a = i * 2.4
            ball("soot", .16, T(1.7 * math.cos(a) * (.4 + .6 * (i % 3) / 2), 1.0 + 1.6 * math.sin(a) * (.4 + .6 * (i % 3) / 2), .2), 1)
        S = T(1.15, .3, .5)   # the one living thing in there
        tube("shoot", [(0, 0, 0), (.06, -.04, .7), (-.05, 0, 1.4), (.05, 0, 2.1)], [.075, .06, .05, .02], 5, S)
        for k in range(9):
            p = around(k * 2.4, .05, .6 + k * .17)
            ball("shoot", .2, S @ Matrix.Translation(p + around(k * 2.4, .2)) @ T(rz=k * 2.4, ry=-.5), 0, (1.2, .6, .22))
        for a, b in (((-.2, -.6, .1), (1.0, -.75, .12)), ((-1.8, 2.0, .1), (-.9, 2.7, .14))):
            tube("wood", [a, b], .075, 5)
    save("lm_orchard", out, fallen, "coal", .12, 2409)


# ---------------------------------------------------------------- the Throne of Ash
@both
def lm_throne(out, fallen):
    """A stone chair far too high in the back, on its steps, chained by four posts. Nobody sits in it."""
    reset(2411)
    for i, (w, d, y) in enumerate(((3.5, 3.9, 1.15), (2.8, 3.1, 1.3), (2.1, 2.35, 1.42))):
        box(("slate", "stone2", "slate")[i], w, d, .36, T(0, y, i * .34), .05, .02, .98)
    box("slate2", 1.6, 1.5, .85, T(0, 1.35, 1.0), .03, .01)
    for s in (-1, 1):   # arms
        box("slate", .34, 1.6, 1.45, T(s * .78, 1.3, 1.0), .03, .012)
        box("stone2", .44, .5, .2, T(s * .78, .62, 2.42), .03, .01)
        box("stone2", .42, .5, .4, T(s * .78, 2.0, 2.4), .0, .01, .7)
    if fallen:
        back = [(-.92, 1.0), (.92, 1.0), (.85, 2.75), (.55, 3.25), (.32, 2.85), (.05, 3.1), (-.25, 2.55), (-.55, 2.8), (-.88, 2.35)]
    else:
        back = [(-.92, 1.0), (.92, 1.0), (.8, 4.0), (.42, 5.2), (.0, 6.4), (-.42, 5.2), (-.8, 4.0)]
    b = prism("slate", back, 2.0, 2.42, None, .035, .012)
    if not fallen:
        slot = arch(.5, 3.7, 1.2, 4, 2.3)
        cut(b, prism("slate2", slot, 1, 3, None, 0, keep=False))
        prism("palegold", slot, 2.17, 2.24, None, 0)   # seen from behind as well
        for s in (-1, 1):
            tube("stone2", [(s * .56, 1.97, 2.2), (s * .54, 1.97, 3.9), (0, 1.97, 5.3)], .07, 4)
            tube("stone2", [(s * .56, 2.45, 1.4), (s * .54, 2.45, 3.9), (0, 2.45, 5.3)], .07, 4)
    box("palegold" if not fallen else "soot", 1.1, 1.2, .09, T(0, 1.3, 1.83), 0)
    for i, (x, y) in enumerate(((-2.02, -.55), (2.02, -.55), (-2.02, 2.95), (2.02, 2.95))):
        s = 1 if x > 0 else -1
        down = fallen and i in (1, 2)
        P = T(x, y) if not down else along((1.8, -.92, .2), (-1, -.9, .22)) if i == 1 else along((-2.1, 2.5, .2), (-2.0, 0, .24))
        box("stone2", .62, .62, .3, T(x, y), 0, .02)
        box("slate", .4, .4, 2.5, P, .03, .012, .8)
        box("stone2", .52, .52, .18, P @ T(0, 0, 2.42), 0)
        box("stone2", .4, .4, .4, P @ T(0, 0, 2.58), 0, .01, .08)
        hook = Vector((x - s * .2, y, 2.15))
        seat = Vector((s * .96, .7 if y < 0 else 2.1, 2.2 if y < 0 else 3.4))
        if not fallen:
            chain([hook, seat], .34, .05)
        elif i == 0:
            chain([hook, (x + .12, y - .1, 1.1), (x + .2, y - .2, .15), (-1.2, -.7, .15), (-.5, -.75, .12)], .34, .05)
        elif i == 1:
            chain([(.97, .55, 2.1), (1.02, .45, 1.15), (1.2, .0, .8), (1.3, -.5, .45), (1.0, -.7, .12), (.2, -.75, .1)], .34, .05)
        elif i == 3:
            chain([hook, (x - .1, y, 1.0), (x - .3, y - .3, .14), (1.95, 1.4, .1), (2.05, .5, .1)], .34, .05)
    if fallen:
        K = T(-.2, .05, .95, rz=.5) @ T(rx=1.32, ry=.2)   # the top of the back, slid down the steps
        prism("slate", [(-.8, -.5), (-.4, -.2), (-.1, -.55), (.3, -.25), (.78, -.45), (.76, .3), (.42, 1.35), (0, 2.1), (-.42, 1.35), (-.76, .3)], -.2, .2, K @ T(0, 0, -.75), .03, .012)
        for x, y, z, w in ((-.9, .9, .95, .55), (.0, 1.3, 1.9, .6), (1.15, .2, .62, .6), (-1.3, -.3, .36, .6), (1.3, 1.9, .4, .6), (-1.35, 2.0, .6, .6), (.3, -.5, .1, .6), (-.4, 2.6, .5, .7), (.9, 2.55, .7, .5), (1.75, .9, .1, .5), (-1.85, 1.0, .1, .5)):
            ball("ash", w, T(x, y, z, rz=x * 3), 1, (1.2, .9, .34), .03)
        rubble(7, (.2, .2), (1.7, 1.1), ("slate", "stone2"), (.2, .4))
    save("lm_throne", out, fallen, "palegold", .1, 2411)


# ---------------------------------------------------------------- Vane Abbey
def page(M, s=1.0):
    box("page" if rnd.random() < .7 else "bone", .36 * s, .28 * s, .025, M, 0, .015)


@both
def lm_abbey(out, fallen):
    """A round stair tower that leans, bound in one great chain like a book nobody may open, its pages getting out."""
    reset(2413)
    M = T(-.4, 1.35, 0, ry=.17, rx=-.03)
    box("stone2", 2.9, 2.9, .28, T(-.4, 1.35, 0, rz=.3), .05, .03)
    n, H = 8, 4.4
    wide = lambda z: 1.16 - .05 * z   # from the middle to a face
    tops = (4.35, 3.7, 2.7, 2.15, 2.5, 2.2, 3.1, 3.9) if fallen else (H,) * n
    for k in range(n):
        S = M @ T(rz=k * math.tau / n)
        t = tops[k]
        e = lambda z: wide(z) * math.tan(math.pi / n)
        o = rings("inset", [[Vector((-e(z), -wide(z), z)), Vector((e(z), -wide(z), z)), Vector((e(z) * .7, -wide(z) + .32, z)), Vector((-e(z) * .7, -wide(z) + .32, z))] for z in (0, t)], S)
        bricks([(0, -e(0), e(0), -wide(0)), (t, -e(t), e(t), -wide(t))], "stone", S, course=.42, long=.6, off=.045)
        if fallen:
            box("stone", .4, .3, .35, S @ T(rnd.uniform(-.2, .2), -wide(t) + .16, t - .05), 0, .03)
    rings("void", [[Vector((.85 * math.cos(k * math.tau / 8), .85 * math.sin(k * math.tau / 8), z)) for k in range(8)] for z in (1.6, 2.0 if fallen else 4.3)], M)
    # one window, clean through the tower
    light = "void" if fallen else "bonelight"
    for q in (0, 4):
        if fallen and q:
            continue
        S = M @ T(rz=q * math.tau / n) @ T(0, -wide(3.3), 2.72)
        f = prism("pale", arch(1.08, .8, .95, 4, -.14), -.2, .1, S, 0, .008)
        cut(f, prism(light, arch(.72, .8, .95, 4, 0), -1, -.06, S, 0, keep=False))
        box("iron", .06, .05, 1.3, S @ T(0, -.12, 0), 0)
        box("iron", .7, .05, .06, S @ T(0, -.12, .6), 0)
        box("pale", 1.25, .34, .14, S @ T(0, -.14, -.22), 0)
    if fallen:
        K = along((1.5, 2.3, .72), (1.5, .3, .4))   # its cap on the ground
        spire(1.18, -.5, 2.1, "slate", 8, K @ T(s=.75), 4)
        rubble(16, (.6, 1.6), (1.6, 1.5), ("stone", "stone2", "pale"), (.25, .5))
        for i in range(24):   # the chain, come down in a heap
            a = i * 2.4
            d = .14 + .62 * math.sqrt(i / 24)
            link(T(-1.25 + d * math.cos(a) * 1.05, -.05 + d * math.sin(a), .12 + .5 * max(0, 1 - d / .7) + .05 * (i % 2), rz=a, rx=1.2 + .5 * (i % 3)), .6, .085, 6, ("soot", "dyed2")[i % 2])
        for k in range(6):   # and one turn of it still round the foot
            a = -.9 + k * .42
            link(M @ Matrix.Translation(around(a, 1.35, .42 - .05 * k)) @ T(rz=a + R, rx=.0) @ T(ry=R, rz=0) @ T(rz=R * (k % 2)), .6, .085, 6, "soot")
    else:
        box("stone2", 2.1, 2.1, .2, M @ T(0, 0, H - .05, rz=math.pi / 8), .05, .02)
        spire(1.18, H + .1, 1.75, "slate", 8, M, 4)
        pts = [(-1.85, -.62, .42)]
        for i in range(27):   # twice round under the windows, then up between them to the eaves
            a, z = -R - .55 + i * .46, .4 + i * .085 + max(0, i - 21) * .26
            pts.append(M @ around(a, wide(z) * 1.05 + .1, z))
        chain(pts, .95, .11, 6, ("soot", "dyed2"), (M.translation, M @ Vector((0, 0, 1))))
        box("stone2", .7, .7, .45, T(-1.95, -.75), .04, .02)
    w = M @ Vector((0, -1.15, 2.7))
    for i in range(20 if not fallen else 30):   # the pages
        t = i / 19
        if fallen:
            page(T(rnd.uniform(-.7, 1.9), rnd.uniform(-.94, .25), .02 + .015 * (i % 5), rz=i, rx=rnd.uniform(-.15, .15), ry=rnd.uniform(-.15, .15)), 1.15)
        else:
            x = w.x + .1 + .5 * t + rnd.uniform(-.14, .14)
            page(T(x, w.y - .1 - .75 * math.sin(t * R), w.z * (1 - t * t) + .05, rz=rnd.uniform(-.7, .7), rx=.2 + 1.1 * t * (t < .9), ry=rnd.uniform(-.4, .4)), 1.25)
    if not fallen:
        for i in range(12):
            page(T(rnd.uniform(-.5, 1.3), rnd.uniform(-1.0, -.3), .02 + .02 * (i % 4), rz=i), 1.2)
    save("lm_abbey", out, fallen, "bonelight", .2, 2413)


ALL = (lm_warren, lm_crypt, lm_barrow, lm_cathedral, lm_orchard, lm_throne, lm_abbey)
