"""Trees, plants, rocks and the valley's landmarks. Trees come three to five high; the scenes scale them. Leaves are
closed little wedges, so nothing needs a see-through picture."""
import math
from mathutils import Vector, Matrix
from kit import *
from town import R, walls
from rooms import loop, turned, done as _done
from sets import chain


def done(name, out, light=None, moss=.25, dist=.8, sink=0, gain=1.7, grime=.15, **k):
    _done(name, out, light, moss=moss, dist=dist, sink=sink, gain=gain, grime=grime, **k)


def around(a, q, z=0.0):
    return Vector((q * math.cos(a), q * math.sin(a), z))


# ---------------------------------------------------------------- firs
def firs(out):
    """Ragged firs: rings of drooping boughs on a bare stem, some boughs lost, the top bent by the wind."""
    for i, (h, w, n, miss) in enumerate(((4.4, 1.25, 7, .06), (5.0, 1.05, 8, .16), (3.6, 1.35, 6, .0), (4.8, .9, 7, .42))):
        reset(801 + i)
        bend = Vector((rnd.uniform(-.25, .25), rnd.uniform(-.25, .25), 0))
        at = lambda z: bend * (z / h) ** 2 * 1.6
        tube("bark", [at(z) + Vector((0, 0, z)) for z in (0, h * .3, h * .7, h * .98)], [.15, .11, .06, .015], 6, None, .012)
        for k in range(4):
            a = k * R + .5
            tube("bark", [around(a, .1, .22), around(a, .32, 0)], [.06, .015], 4)
        for k in range(n):
            t = k / (n - 1)
            z = h * (.2 + .72 * t)
            r = w * (1 - t) ** .85 + .12
            c = at(z)
            m = 7 if t < .6 else 5
            a0 = rnd.uniform(0, 6)
            for q in range(m):   # one bough: a drooping wedge, its keel below
                if rnd.random() < miss:
                    if rnd.random() < .6:
                        tube("bark", [c + Vector((0, 0, z)), c + around(a0 + q * math.tau / m, r * .5, z - .02)], [.025, .006], 3)
                    continue
                a = a0 + q * math.tau / m + rnd.uniform(-.12, .12)
                rr = r * rnd.uniform(.82, 1.12)
                wd = rr * .5 + .05
                lift = h / n
                root = c + Vector((0, 0, z + lift * .55))
                e = around(a, 1)
                s = around(a + R, 1)
                tip = c + e * rr + Vector((0, 0, z - rr * .34))
                L = c + e * rr * .62 + s * wd * .62 + Vector((0, 0, z - rr * .17))
                Q = c + e * rr * .62 - s * wd * .62 + Vector((0, 0, z - rr * .17))
                mid = c + e * rr * .6 + Vector((0, 0, z + lift * .1))
                low = c + e * rr * .3 + Vector((0, 0, z - rr * .12))
                bm = bmesh.new()
                v = [bm.verts.new(p) for p in (root, L, tip, Q, mid, low)]
                for f in ((0, 1, 4), (1, 2, 4), (2, 3, 4), (3, 0, 4), (0, 5, 1), (1, 5, 2), (2, 5, 3), (3, 5, 0)):
                    bm.faces.new([v[x] for x in f])
                add(bm, "fir" if (k + q) % 3 else "fir2")
        done("fir" + ("", "_b", "_c", "_bare")[i], out, moss=0, dist=.7)


# ---------------------------------------------------------------- bare trees
def limb(p, d, ln, r, depth, col, twist=.5, sides=5, tips=None):
    """A crooked bough that forks as it goes."""
    d = d.normalized()
    pts, rs = [p], [r]
    q = p.copy()
    n = 3 if depth else 2
    for i in range(n):
        d = (d + Vector((rnd.uniform(-twist, twist), rnd.uniform(-twist, twist), rnd.uniform(-twist * .4, twist * .6)))).normalized()
        q = q + d * ln / n
        pts.append(q.copy())
        rs.append(r * (1 - .16 * (i + 1)) if depth else r * (1 - (i + 1) / n) + .004)
    tube(col, pts, rs, max(3, sides), None, r * .08)
    if tips is not None and depth == 0:
        tips.append(q)
    if depth:
        for i in range(2 if depth > 1 else 2):
            a = rnd.uniform(0, 6.28)
            side = d.cross(around(a, 1, .2)).normalized()
            limb(q, d * .75 + side * (.75 if i else .55) + Vector((0, 0, .25)), ln * rnd.uniform(.6, .78), rs[-1] * .92, depth - 1, col, twist, sides - 1, tips)
        side = d.cross(around(rnd.uniform(0, 6.28), 1)).normalized()
        limb(pts[1], d * .3 + side + Vector((0, 0, .2)), ln * .5, rs[1] * .45, 0, col, twist, 3, tips)


def roots(r, n=5, col="bark", ln=.7):
    for k in range(n):
        a = k * math.tau / n + rnd.uniform(-.3, .3)
        q = ln * rnd.uniform(.7, 1.2)
        tube(col, [around(a, r * .5, r * 1.9), around(a, r * 1.3, r * .7), around(a + .2, q, -.02)], [r * .55, r * .42, .012], 4)


def bare(out):
    for i, (name, h, r, tw) in enumerate((("tree_bare", 1.45, .27, .34), ("tree_bare_b", 1.2, .3, .5), ("tree_bare_c", 1.6, .25, .26))):
        reset(811 + i)
        roots(r)
        limb(Vector((0, 0, 0)), Vector((rnd.uniform(-.15, .15), rnd.uniform(-.15, .15), 1)), h, r, 3, "bark", tw, 6)
        done(name, out, moss=.35)
    reset(815)   # a tall dead one: a split trunk, a hollow with something looking out
    roots(.34, 6, "bark2", 1.05)
    tube("bark2", [(0, 0, 0), (.05, 0, .9), (-.05, .05, 1.8), (.1, .05, 2.7)], [.36, .3, .27, .22], 8, None, .025)
    limb(Vector((.1, .05, 2.6)), Vector((.5, .1, 1)), 1.4, .19, 2, "bark2", .4, 5)
    limb(Vector((.05, .05, 2.5)), Vector((-.7, -.1, .8)), 1.5, .17, 2, "bark2", .4, 5)
    limb(Vector((0, 0, 1.7)), Vector((.9, -.3, .35)), 1.0, .1, 1, "bark2", .4, 4)
    ball("void", .17, T(0, -.24, 1.35), 1, (.75, .4, 1.4))
    for x in (-.045, .045):
        ball("eyes", .02, T(x, -.31, 1.38), 0)
    for a, z in ((-1.2, .5), (-.4, 2.1), (-2.2, .9)):   # shelves of fungus
        turned("cap", [(0, .06), (.04, .15), (.07, .05)], 6, Matrix.Translation(around(a, .3, z)))
    done("tree_dead", out, "eyes", moss=.4)
    reset(816)   # the gallows tree: bent over, ropes, a body long since bone, lanterns
    roots(.3, 6, "bark2", .95)
    tube("bark2", [(0, 0, 0), (-.12, 0, .9), (.02, 0, 1.9), (.35, 0, 2.7)], [.33, .27, .23, .17], 7, None, .025)
    limb(Vector((.35, 0, 2.6)), Vector((1, -.1, .25)), 1.5, .14, 1, "bark2", .22, 5)
    limb(Vector((.3, 0, 2.6)), Vector((-.4, .3, 1)), 1.3, .13, 2, "bark2", .4, 5)
    limb(Vector((0, 0, 1.9)), Vector((-1, -.2, .5)), 1.3, .12, 1, "bark2", .25, 5)
    for x, y, z, k in ((1.15, -.1, 2.75, 0), (-.8, -.15, 2.2, 1), (.75, -.05, 2.75, 2)):
        ln = (.75, .5, .4)[k]
        tube("string", [(x, y, z), (x, y, z - ln)], .014, 3)
        if k == 0:
            S = T(x, y, z - ln - .28)
            skull(S, "bone", .3, True, 1)
            box("bone2", .05, .05, .42, S @ T(0, .02, -.4), 0)
            for q in range(3):
                box("bone2", .3 - q * .05, .13, .035, S @ T(0, 0, -.1 - q * .09), .01)
            for s in (-1, 1):
                tube("bone2", [S @ Vector((s * .07, 0, -.38)), S @ Vector((s * .1, 0, -.62)), S @ Vector((s * .08, 0, -.86))], .025, 3)
        else:
            box("iron", .16, .16, .03, T(x, y, z - ln), 0)
            box("window", .11, .11, .16, T(x, y, z - ln - .16), .01)
            box("iron", .15, .15, .025, T(x, y, z - ln - .18), 0)
    done("tree_gallows", out, "window", moss=.35)


def twisted(out):
    """Thick, wrung trunks with thin dark leaf left on them."""
    for i, (name, leaf) in enumerate((("tree_twisted", "leaf"), ("tree_twisted_b", "leaf"), ("tree_yew", "fir"))):
        reset(821 + i)
        n = 7
        rows = []
        h = 1.7 + .2 * i
        for k in range(8):   # the trunk turns as it climbs, its sinews standing out
            t = k / 7
            r = .34 * (1 - t * .5) + (.16 if k == 0 else 0)
            c = Vector((.28 * math.sin(t * 3.1 + i), .2 * math.sin(t * 4 + 2 * i), h * t))
            rows.append([c + around(j * math.tau / n + t * 2.4, r * (1.25 if j % 2 else .85)) for j in range(n)])
        rings("bark2", rows, None, 0, .012)
        roots(.36, 6, "bark2", 1.0)
        top = sum(rows[-1], Vector()) / n
        tips = []
        for k in range(4):
            a = k * R + i
            limb(top - Vector((0, 0, .1 * k)), around(a, .95, .75), 1.0, .13, 1, "bark2", .45, 5, tips)
        for k, p in enumerate(tips):
            if i == 0 and k % 3 == 2:
                continue
            for q in range(2):
                r = rnd.uniform(.26, .42)
                ball(leaf if (k + q) % 3 else leaf + "2", r, Matrix.Translation(p + Vector((rnd.uniform(-.2, .2), rnd.uniform(-.2, .2), rnd.uniform(-.05, .15)))) @ Matrix.Rotation(k, 4, 'Z'), 1, (1.25, 1.1, .6), r * .22)
        done(name, out, moss=.3)


# ---------------------------------------------------------------- what grows low
def blade(col, p, a, ln, w, lean):
    """A blade of grass: a thin three-sided spike that bows over."""
    e = around(a, 1)
    tube(col, [p, p + e * lean * .35 + Vector((0, 0, ln * .6)), p + e * lean + Vector((0, 0, ln))], [w, w * .75, .002], 3)


def plants(out):
    for name, n, h, sp in (("grass", 7, .42, .16), ("grass_tall", 9, .85, .2), ("grass_dry", 6, .5, .2)):
        reset(831 + n)
        for k in range(n):
            a = k * 2.4
            blade("grass2" if (k % 3 == 0) != (name == "grass_dry") else "grass", around(a, sp * rnd.uniform(.1, .6)), a, h * rnd.uniform(.6, 1.1), .028, h * rnd.uniform(.2, .6))
        done(name, out, moss=0, dist=.2)
    reset(841)   # reeds: stiff stems, dark heads
    for k in range(8):
        p = around(k * 2.4, .05 * k * .6)
        q = p + around(k * 2.4, .1, rnd.uniform(.8, 1.3))
        tube("grass2", [p, q], [.018, .01], 3)
        if k % 2:
            tube("bark", [q - Vector((0, 0, .05)), q + Vector((0, 0, .16))], .032, 4)
        else:
            blade("grass", p, k * 2.4, .8, .025, .4)
    done("reeds", out, moss=0, dist=.2)
    reset(842)   # a fern: fronds arched out from the middle
    for k in range(7):
        a = k * math.tau / 7 + rnd.uniform(-.2, .2)
        s = around(a + R, 1)
        P = [around(a, q, z) for q, z in ((.03, 0), (.25, .34), (.5, .36), (.72, .2))]
        rings("fern" if k % 2 else "fir", [[p + s * w, p + Vector((0, 0, .03)), p - s * w, p - Vector((0, 0, .015))] for p, w in zip(P, (.02, .1, .085, .006))])
    done("fern", out, moss=0, dist=.25)
    reset(843)   # toadstools in a ring of three
    for x, y, h, r in ((0, 0, .34, .17), (.2, .1, .22, .11), (-.12, .17, .16, .09), (.08, -.16, .12, .07)):
        tube("page", [(x, y, 0), (x + .02, y, h)], [r * .28, r * .2], 5)
        turned("cap", [(h - .02, r * .9), (h + r * .12, r), (h + r * .55, r * .55), (h + r * .7, r * .08)], 7, T(x + .02, y))
        for k in range(3):
            ball("page", r * .11, Matrix.Translation(around(k * 2.1 + x * 9, r * .62, h + r * .48) + Vector((x + .02, y, 0))), 0, (1, 1, .5))
    done("toadstools", out, moss=0, dist=.2)
    reset(844)   # shelf fungus on a rotten stump
    turned("bark", [(0, .42), (.15, .32), (.55, .28), (.6, .2)], 8, None, 0)
    for k in range(6):
        a = -2.9 + k * .75
        turned("cap", [(0, .05), (.03, .2 - .015 * k), (.08, .13)], 7, Matrix.Translation(around(a, .28, .12 + .08 * (k * 2 % 5))))
    for k in range(5):
        box("bark2", .1, .1, rnd.uniform(.08, .25), Matrix.Translation(around(k * 1.25, .2, .54)), 0, .02, .3)
    done("fungus", out, dist=.3)
    reset(845)   # nightshade: low dark leaves, black berries
    for k in range(9):
        a = k * 2.4
        q = .1 + .035 * k
        M = Matrix.Translation(around(a, q, .06 + .02 * (k % 3))) @ Matrix.Rotation(a, 4, 'Z') @ Matrix.Rotation(-.35, 4, 'Y')
        rings("fern", [[M @ Vector((x, w, 0)), M @ Vector((x, 0, .025)), M @ Vector((x, -w, 0)), M @ Vector((x, 0, -.02))] for x, w in ((-.13, .01), (0, .09), (.15, .008))])
        if k % 3 == 0:
            ball("ink", .035, Matrix.Translation(around(a, q * .8, .15)), 0)
    done("nightshade", out, moss=0, dist=.2)
    reset(846)   # thistle
    for k in range(4):
        a = k * 1.9
        p = around(a, .2, .5 + .13 * (k % 3))
        tube("grass", [(0, 0, 0), p * .5 + Vector((0, 0, .1)), p], [.025, .02, .014], 3)
        ball("grass2", .055, Matrix.Translation(p), 0, (1, 1, 1.2))
        turned("leaf", [(.03, .035), (.12, .07)], 5, Matrix.Translation(p))
    for k in range(6):
        blade("grass", around(k, .04), k * 1.05, .22, .04, .3)
    done("thistle", out, moss=0, dist=.2)
    reset(847)   # thorn: a knot of black hoops, a few leaves
    for k in range(13):
        a = k * 2.4
        b = a + rnd.uniform(1.4, 2.6)
        q = rnd.uniform(.35, .65)
        P = [around(a, q * .5), around((a + b) / 2, q * .5, rnd.uniform(.45, .85)), around(b, q, rnd.uniform(.1, .3))]
        tube("bark", P, [.035, .028, .01], 3)
        for p in (P[1], (P[1] + P[2]) / 2):
            tube("bone2", [p, p + around(a, .06, .07)], [.014, .001], 3)
        if k % 2:
            ball("fir" if k % 4 == 1 else "leaf", .16, Matrix.Translation(P[1]), 0, (1.2, 1, .7), .03)
    done("thorn", out, moss=0, dist=.4)


# ---------------------------------------------------------------- stones
def boulder(r, squash=(1, 1, .75), planes=6, col="stone2", M=None, seed=0):
    """A ball of stone with flats split off it."""
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=2, radius=r)
    for k in range(planes):
        n = Vector((rnd.uniform(-1, 1), rnd.uniform(-1, 1), rnd.uniform(-.2, 1))).normalized()
        d = r * rnd.uniform(.62, .82)
        g = bmesh.ops.bisect_plane(bm, geom=bm.verts[:] + bm.edges[:] + bm.faces[:], plane_co=n * d, plane_no=n, clear_outer=True)
        es = [e for e in g['geom_cut'] if isinstance(e, bmesh.types.BMEdge)]
        if es:
            bmesh.ops.contextual_create(bm, geom=es)
    for v in bm.verts:
        v.co = Vector((v.co.x * squash[0], v.co.y * squash[1], v.co.z * squash[2]))
    return add(bm, col, 0, r * .02, M)


def rocks(out):
    for i, (name, sq, pl) in enumerate((("boulder", (1, .9, .8), 7), ("boulder_tall", (.75, .7, 1.25), 8), ("boulder_flat", (1.25, 1, .5), 6), ("boulder_split", (1, .85, .85), 6))):
        reset(851 + i)
        if name == "boulder_split":
            boulder(.5, (.62, 1, 1), 6, M=T(-.3, 0, .15, ry=-.14))
            boulder(.5, (.6, .95, .85), 6, M=T(.33, .04, .1, ry=.2))
        else:
            boulder(.5, sq, pl, M=T(0, 0, .2 * sq[2]))
        for k in range(4):
            boulder(.09 + .03 * (k % 2), (1, 1, .8), 3, "stone", Matrix.Translation(around(k * 1.7 + i, .56, .03)))
        done(name, out, moss=.55, dist=.4, gain=1.35)
    reset(856)   # a crag for the hills
    for x, y, r, s in ((0, 0, .7, (1, .8, 1.5)), (.6, -.1, .5, (1, .9, 1.1)), (-.62, .1, .52, (.9, 1, 1.0)), (.15, -.5, .4, (1.2, 1, .7)), (-.35, -.42, .3, (1, 1, .8))):
        boulder(r, s, 7, "stone2" if x else "stone", T(x, y, r * .3, rz=x * 3))
    done("crag", out, moss=.6, gain=1.35)
    for i in range(3):
        reset(861 + i)
        for k in range((4, 3, 5)[i]):
            boulder(rnd.uniform(.06, .13), (1, .8, .55), 4, "stone" if k % 2 else "stone2", Matrix.Translation(around(k * 2.4, .055 * k + .02, .02)) @ Matrix.Rotation(k, 4, 'Z'))
        done("pebbles" + ("", "_b", "_c")[i], out, moss=.3, dist=.2, gain=1.4)
    reset(865)   # stepping stones for a ford
    for k in range(3):
        boulder(.26 - .03 * k, (1, .85, .4), 4, "stone", T(-.32 + k * .33, .06 * (-1) ** k, .02, rz=k))
    done("stepping_stones", out, moss=.6, dist=.3)


# ---------------------------------------------------------------- the valley's places
def places(out):
    reset(871)   # the Hell Tower: a black spire wrung out of the rock, windows of fire, a crown of horns round the blaze
    n = 8
    H = 9.0
    prof = ((0, 2.1), (.5, 1.55), (1.6, 1.2), (3.6, 1.0), (5.6, .86), (6.9, .82), (7.1, 1.12), (7.5, 1.16), (7.7, .95))
    rows = [[around(j * math.tau / n + z * .11, r * (1.08 if j % 2 else .93), z) for j in range(n)] for z, r in prof]
    rings("black", rows, None, 0, .035)
    for z, r in ((2.4, 1.18), (4.6, .99), (6.6, .88)):
        turned("iron", [(z, r), (z + .12, r + .06), (z + .24, r)], 8, T(rz=z * .11))
    for k in range(8):   # buttresses like claws
        a = k * math.tau / 8 + .2
        tube("black", [around(a, 2.5, -.05), around(a, 1.95, .8), around(a + .1, 1.3, 2.0), around(a + .2, 1.05, 2.9)], [.3, .26, .17, .03], 5, None, .03)
        tube("black", [around(a, 1.0, 7.3), around(a, 1.5, 7.9), around(a, 1.35, 8.9)], [.2, .13, .01], 5)
    for k in range(14):
        a = k * 2.4
        z = 1.3 + k * .4
        r = 1.24 - z * .065
        M = Matrix.Translation(around(a, r, z)) @ Matrix.Rotation(a + R, 4, 'Z')
        prism("furnace", [(-.09, 0), (.09, 0), (.09, .3), (0, .46), (-.09, .3)], -.1, .05, M, 0)
    for k in range(5):   # fire runs down its cracks
        a = k * 1.3 + .4
        tube("furnace", [around(a, 1.02, 7.1), around(a + .1, .92, 6.0), around(a - .05, .97, 5.0 - .4 * (k % 3))], [.06, .05, .005], 3)
    for k in range(6):
        q = .5 if k else 0
        tube("furnace", [around(k * 1.26, q, 7.6), around(k * 1.26 + .3, q * .9, 8.5), around(k * 1.26 + .6, q * .4, 9.2 + (.9 if k == 0 else rnd.uniform(-.3, .3)))], [.4, .28, .01], 5)
    for k in range(3):
        a = -R + (k - 1) * .5
        prism("void", arch(.55, .9, .95, 3), -.12, .1, T(0, -1.62, 0), 0) if k == 1 else None
    for k in range(12):
        boulder(rnd.uniform(.2, .45), (1, 1, .8), 4, "black", Matrix.Translation(around(k * 2.4, rnd.uniform(2.1, 3.1), .05)))
    done("hell_tower", out, "furnace", moss=0, dist=1.6, gain=2.2)
    reset(872)   # a battlefield: broken spears, a torn standard, shields, a horse's ribs, heaped earth
    for x, y, r in ((-.5, .2, .55), (.55, -.15, .45), (0, .5, .4)):
        ball("dirt", r, T(x, y, -.05), 1, (1.2, 1, .35), .04)
    for k in range(9):
        a = k * 2.4
        p = around(a, .2 + .09 * k)
        q = Vector((rnd.uniform(-.35, .35), rnd.uniform(-.35, .35), rnd.uniform(.9, 1.5)))
        tube("wood", [p, p + q], .025, 4)
        if k % 3:
            M = Matrix.Translation(p + q) @ q.to_track_quat('Z', 'Y').to_matrix().to_4x4()
            prism("steel", [(-.05, 0), (0, -.04), (.05, 0), (0, .22)], -.012, .012, M, 0)
    tube("beam", [(-.1, .1, 0), (0, .12, 2.1)], .04, 5)
    prism("cloth", [(0, 2.0), (.75, 1.9), (.6, 1.65), (.78, 1.5), (.5, 1.42), (.55, 1.2), (.02, 1.25)], .1, .125, None, 0, .02)
    for x, y, rx, rz, c in ((.75, -.55, .4, .3, "leather"), (-.75, -.45, 1.2, 1, "steel"), (-.2, -.7, .25, 2, "cloth")):
        M = T(x, y, .12, rx=rx, rz=rz)
        turned(c, [(0, .28), (.05, .24)], 8, M)
        turned("iron", [(.04, .09), (.12, .03)], 6, M)
    for k in range(5):
        x = -.95 + k * .12
        tube("bone", [(x, .1, .3), (x, -.12, .26), (x + .02, -.2, .02)], [.028, .024, .01], 4)
        tube("bone", [(x, .1, .3), (x, .3, .24), (x + .02, .36, .02)], [.028, .024, .01], 4)
    tube("bone2", [(-1.05, .1, .3), (-.4, .1, .32)], .035, 4)
    skull(T(.3, -.62, 0, rz=.4), "bone", .26, True, 1)
    done("battlefield", out, moss=.1, dist=.5, gain=1.25)
    reset(873)   # the gallows: a stage, a braced beam, two nooses, one still in use
    for x in (-1, 1):
        for y in (-1, 1):
            box("beam", .1, .1, .5, T(x * .6, y * .38, 0), .012)
    for i in range(6):
        box("wood", 1.4, .15, .05, T(0, -.4 + i * .16, .48, rz=rnd.uniform(-.015, .015)), .006, .008)
    for i in range(3):
        box("wood", .4, .14, .06, T(.45, -.55 - i * .15, .34 - i * .15), .006)
    for x in (-.55, .55):
        box("beam", .12, .12, 1.75, T(x, .2, .5), .014, .01)
    box("beam", 1.5, .13, .13, T(0, .2, 2.2), .015, .01)
    for s in (-1, 1):
        tube("beam", [(s * .53, .2, 1.8), (s * .2, .2, 2.24)], .04, 4)
    tube("string", [(.25, .13, 2.24), (.25, .13, 1.75)], .015, 3)
    turned("string", [(-.012, .1), (.012, .1)], 8, T(.25, .13, 1.64, rx=R))
    tube("string", [(-.2, .13, 2.24), (-.2, .13, 1.72)], .015, 3)
    S = T(-.2, .13, 1.42)
    skull(S, "bone", .3, True, 1)
    rings("canvas", [[S @ Vector((w * math.cos(k * math.tau / 7), w * .6 * math.sin(k * math.tau / 7), z)) for k in range(7)] for z, w in ((.03, .06), (-.08, .17), (-.3, .13), (-.72, .19))], None, 0, .012)
    for s in (-1, 1):
        tube("bone2", [S @ Vector((s * .07, 0, -.7)), S @ Vector((s * .07, 0, -.9))], .022, 3)
    for k in range(3):   # crows on the beam
        M = T(-.5 + k * .42 + (.1 if k == 1 else 0), .2, 2.36, rz=k * .8)
        ball("black", .075, M, 1, (.75, 1.25, .8))
        ball("black", .045, M @ T(0, -.08, .07), 0)
        prism("black", [(-.012, .06), (.012, .06), (0, .075)], -.16, -.11, M, 0)
    done("gallows", out, moss=.15, dist=.6)
    reset(874)   # the wolves' den: a hill of boulders with a black mouth, bones before it
    for x, y, r, s in ((-.62, .05, .55, (.9, 1, 1.1)), (.62, .05, .52, (.9, 1, 1)), (0, .15, .62, (1.3, .9, .75)), (0, .7, .75, (1.3, 1, 1)), (-.95, -.3, .3, (1, 1, .8)), (.98, -.25, .27, (1, 1, .8))):
        boulder(r, s, 7, "stone2", T(x, y, .2 if x or y > .5 else .85, rz=x * 2))
    box("void", .75, .5, .7, T(0, -.2, 0), 0)
    for x in (-.1, .1):
        ball("eyes", .03, T(x, -.47, .34), 0)
    for k in range(4):
        tube("bone", [around(-1.6 + k * .5, .75, .03), around(-1.4 + k * .5, .95, .03)], .022, 4)
    skull(T(.32, -.8, 0, rz=.5), "bone2", .2, False, 1)
    for x, y in ((-1.15, .2), (1.15, .3)):
        for k in range(4):
            blade("grass2", Vector((x, y, 0)) + around(k * 1.6, .06), k * 1.6, .4, .03, .2)
    done("den", out, "eyes", moss=.6, gain=1.45)
    reset(875)   # a ring of standing stones about a flat altar
    for k in range(9):
        a = k * math.tau / 9 + .17
        h = rnd.uniform(.85, 1.25) * (.45 if k == 4 else 1)
        M = Matrix.Translation(around(a, 1.35)) @ Matrix.Rotation(a + R, 4, 'Z') @ T(ry=rnd.uniform(-.1, .1), rx=rnd.uniform(-.08, .08))
        rings("stone" if k % 2 else "stone2", [[M @ Vector((x * w, y * w * .55, z)) for x, y in ((-1, -.8), (.7, -1), (1, .7), (-.6, 1))] for z, w in ((0, .2), (h * .6, .18), (h, .11))], None, .02, .015)
        if k in (1, 2, 6):
            box("rift", .02, .012, .2, M @ T(0, -.125, h * .4), 0)
            box("rift", .1, .012, .02, M @ T(.02, -.125, h * .55, ry=.5), 0)
    M = Matrix.Translation((around(math.tau / 6, 1.35) + around(math.tau * 2 / 9 + .17, 1.35)) / 2) if False else None
    box("stone", .8, .5, .2, T(0, 0, 0, rz=.3), .03, .02)
    skull(T(.1, -.05, .2, rz=.2), "bone", .24, False, 1)
    done("stone_ring", out, "rift", moss=.7, dist=.5, gain=1.4)
    reset(876)   # a plank bridge, two long, humped, one plank gone
    n = 10
    zf = lambda y: .16 + .14 * math.cos(y * 1.35)
    for i in range(n):
        y = -.95 + i * 1.9 / (n - 1)
        if i != 6:
            box("wood", .72, .17, .05, T(rnd.uniform(-.02, .02), y, zf(y), rx=-.19 * math.sin(y * 1.35), rz=rnd.uniform(-.04, .04)), .006, .008)
    for x in (-1, 1):
        tube("beam", [(x * .28, y, zf(y) - .02) for y in (-1.05, -.5, 0, .5, 1.05)], .045, 4)
        for y in (-.95, 0, .95):
            box("beam", .07, .07, .62, T(x * .36, y, zf(y) - .2), .01)
        tube("string", [(x * .36, y, zf(y) + (.38 if abs(y) in (.95, 0) else .28)) for y in (-.95, -.5, 0, .5, .95)], .018, 3)
    done("bridge", out, moss=.2, dist=.4)


ALL = (firs, bare, twisted, plants, rocks, places)
