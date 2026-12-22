"""The fight effects (O9): each one a burst of cut shards, drops, puffs or tongues of flame like the models themselves,
built frame by frame and rendered as one sheet, art/vfx/NAME_COLSxROWS_FRAMES.png (scripts/vfx.gd reads the grid from
the name). A frame is a square from -1 to 1, seen from the front; keep everything inside .97 or it spills into the next.
Sheets that the game tints are drawn in greys. Light sheets are added to what is behind them, so black shows nothing."""
import math, os, random
import bpy
from mathutils import Vector, Matrix, Euler, noise
TAU = math.tau
SUN = Vector((-.45, .7, .55)).normalized()
WHITE, PALE = (1, 1, 1), (.8, .82, .84)
HEAT, AMBER, FIRE, RED, COAL = (1, .93, .68), (1, .72, .24), (1, .42, .08), (.72, .13, .04), (.25, .05, .03)


def mix(a, b, t):
    t = max(0, min(1, t))
    return tuple(x + (y - x) * t for x, y in zip(a, b))


def ramp(cols, t):
    t = max(0, min(.9999, t)) * (len(cols) - 1)
    return mix(cols[int(t)], cols[int(t) + 1], t - int(t))


def ease(t, p=2.5):
    return 1 - (1 - max(0, min(1, t))) ** p


def fade(t, a, b=1.0):
    """1 until a, then down to 0 at b."""
    return max(0, min(1, (b - t) / (b - a)))


class Pen:
    def __init__(self):
        self.v, self.f, self.c, self.at = [], [], [], Vector((0, 0, 0))

    def tri(self, pts, col, a=1.0, shade=.5):
        n = (pts[1] - pts[0]).cross(pts[2] - pts[0])
        if n.length < 1e-9 or a <= .004:
            return
        n.normalize()
        if n.z < 0:
            n = -n
        k = 1 - shade + shade * max(0, n.dot(SUN)) * 1.15
        i = len(self.v)
        self.v += [p + self.at for p in pts]
        self.f.append((i, i + 1, i + 2))
        self.c.append((min(1, col[0] * k), min(1, col[1] * k), min(1, col[2] * k), a))

    def fan(self, mid, rim, col, a=1.0, shade=.5, close=True):
        for i in range(len(rim) - (0 if close else 1)):
            self.tri([mid, rim[i], rim[(i + 1) % len(rim)]], col, a, shade)

    def shard(self, p, ang, l, w, col, a=1.0, roll=0.0, shade=.5, back=.35):
        """A cut splinter with its point along ang: four long faces, `back` of its length behind the widest part."""
        if l < .006:
            return
        d, s, up = Vector((math.cos(ang), math.sin(ang), 0)), Vector((-math.sin(ang), math.cos(ang), 0)), Vector((0, 0, 1))
        p = Vector(p)
        rim = [p + (s * math.cos(roll + k * TAU / 4) + up * math.sin(roll + k * TAU / 4)) * w for k in range(4)]
        self.fan(p + d * l * (1 - back), rim, col, a, shade)
        self.fan(p - d * l * back, rim, col, a, shade)

    def puff(self, p, r, col, a=1.0, seed=0.0, turn=0.0, shade=.55, sub=1, sq=1.0):
        """A lump of smoke or fire with flat faces."""
        if r < .008:
            return
        m = Euler((seed * 3.1 + turn * .5, seed * 5.7 + turn, seed)).to_matrix()
        vs = []
        for v in ICO[sub][0]:
            q = m @ v
            q *= r * (1 + .32 * noise.noise(v * 1.4 + Vector((seed * 7.3, turn * .35, 2.2))))
            vs.append(Vector(p) + Vector((q.x, q.y * sq, q.z)))
        for f in ICO[sub][1]:
            if (vs[f[1]] - vs[f[0]]).cross(vs[f[2]] - vs[f[0]]).z > 0:   # only what faces us: the far side would show through
                self.tri([vs[i] for i in f], col, a, shade)

    def plate(self, r0, r1, a0, a1, col, a=1.0, z=0.0, tilt=0.0, shade=.5, cut=0.0):
        """A piece of a ring between two angles, ridged along its middle, its ends cut slantwise."""
        P = lambda r, w, h: Vector((r * math.cos(w), r * math.sin(w), z + h))
        rm, h = (r0 + r1) / 2, (r1 - r0) * .5
        n = max(1, int((a1 - a0) / .16))
        for i in range(n):
            u, v = a0 + (a1 - a0) * i / n, a0 + (a1 - a0) * (i + 1) / n
            c0, c1 = (cut if i == 0 else 0), (cut if i == n - 1 else 0)
            for x, y in ((r0, rm), (r1, rm)):
                q = [P(x, u + c0, 0), P(x, v - c1, 0), P(y, v, h), P(y, u, h)]
                self.tri([q[0], q[1], q[2]], col, a, shade)
                self.tri([q[0], q[2], q[3]], col, a, shade)

    def tongue(self, p, ang, l, w, bend, col, tip, a=1.0, z=0.0, n=4):
        """A flame or a trail: wide at its foot, bending to a point, its colour going from col to tip."""
        if l < .01:
            return
        last = None
        for i in range(n + 1):
            t = i / n
            q = ang + bend * t * t
            mid = Vector(p) + Vector((math.cos(ang), math.sin(ang), 0)) * l * t + Vector((-math.sin(ang), math.cos(ang), 0)) * bend * l * t * t * .5
            s = Vector((-math.sin(q), math.cos(q), 0)) * w * (1 - t) ** .8 * (1 + .7 * t)
            row = [mid - s + Vector((0, 0, z)), mid + Vector((0, 0, z + w * (1 - t) * .8)), mid + s + Vector((0, 0, z))]
            if last:
                c = mix(col, tip, t - .5 / n)
                for k in (0, 1):
                    self.tri([last[k], last[k + 1], row[k + 1]], c, a, .35)
                    self.tri([last[k], row[k + 1], row[k]], c, a, .35)
            last = row


def _ico(sub):
    import bmesh
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=sub + 1, radius=1)
    bm.verts.index_update()
    out = [v.co.copy() for v in bm.verts], [[v.index for v in f.verts] for f in bm.faces]
    bm.free()
    return out


ICO = [_ico(0), _ico(1)]


def star(d, p, r, points, col, a=1.0, turn=0.0, thin=.3, rnd=None):
    for k in range(points):
        l = r * (1 if k % 2 == 0 else .55) * (rnd.uniform(.75, 1.1) if rnd else 1)
        d.shard(p, turn + k * TAU / points, l, r * thin * .4, col, a, 0, .25, .1)


# ---------------------------------------------------------------- the effects: t runs 0..1
def hit(d, t):
    r = random.Random(11)
    if t < .3:   # the clash: a cut star of light, gone almost at once
        star(d, (0, 0, .2), .62 * ease(t / .12 + .4) * fade(t, .1, .32), 8, WHITE, 1, .3, .42, random.Random(3))
    for k in range(15):   # splinters thrown wide, most of them to the sides
        a = k * TAU / 15 + r.uniform(-.2, .2)
        far, l, w = r.uniform(.45, .8) * (1 - .25 * abs(math.sin(a))), r.uniform(.28, .5), r.uniform(.026, .048)
        q = ease(t * 1.1, 3) * far
        d.shard((q * math.cos(a), q * math.sin(a) - .12 * t * t, 0), a, min(l, q * 1.3) * fade(t, .25), w * fade(t, .4), mix(WHITE, PALE, t), fade(t, .55), k)
    for k in range(12):   # and grit that falls
        a = r.uniform(0, TAU)
        q = ease(t, 2) * r.uniform(.3, .85)
        d.shard((q * math.cos(a), q * math.sin(a) - .35 * t * t, .1), a + t * 9, .06 * fade(t, .5), .02, PALE, fade(t, .6), k + t * 6, .5, .5)


def big_hit(d, t):
    r = random.Random(23)
    if t < .5:
        star(d, (0, 0, .4), .92 * ease(t / .15 + .35) * fade(t, .12, .5), 12, ramp([WHITE, HEAT, AMBER], t * 2.2), 1, .15, .36, random.Random(5))
        d.puff((0, 0, .3), .3 * fade(t, .05, .4), ramp([WHITE, HEAT, AMBER], t * 2.5), 1, 2, 0, .2)
    for k in range(26):
        a = k * TAU / 26 + r.uniform(-.15, .15)
        q = ease(t * 1.05, 3) * r.uniform(.5, .86)
        l = min(r.uniform(.2, .5), q * 1.2)
        d.shard((q * math.cos(a), q * math.sin(a) - .1 * t * t, 0), a, min(l, (.95 - q) * 1.5) * fade(t, .35), r.uniform(.018, .04), ramp([HEAT, AMBER, FIRE, RED], t * 1.1 + r.uniform(-.1, .15)), fade(t, .7), k)
    for k in range(5):   # the ring of the blow, in broken pieces
        a = k * TAU / 5 + .4
        q = .25 + .6 * ease(t, 2.4)
        d.plate(q, q + .07 * fade(t, .1, .8), a, a + .8 * fade(t, 0, .9), ramp([HEAT, AMBER, FIRE], t), .9 * fade(t, .4, .85), -.1, cut=.06)


def blood(d, t):
    r = random.Random(37)
    if t < .3:
        for k in range(7):   # the first gout, a crown of tongues
            a = .2 + k * .42 + r.uniform(-.15, .15)
            d.tongue((0, -.05, .1), a, .55 * ease(t * 5, 2) * r.uniform(.6, 1) * fade(t, .12, .3), .09, r.uniform(-.5, .5), WHITE, PALE, 1)
        d.puff((0, 0, .1), .2 * fade(t, .08, .3), WHITE, 1, 4, t * 3, .5)
    for k in range(34):   # drops: long while they fly, round as they slow, all falling
        a = r.gauss(1.35, .85)
        v, w = r.uniform(.7, 1.75), r.uniform(.02, .06)
        u = min(1, .04 + t * r.uniform(.85, 1.05))
        x, y = v * math.cos(a) * ease(u, 2.2) * .62, v * math.sin(a) * ease(u, 1.5) * .8 - 1.55 * u * u
        x, y = max(-.9, min(.9, x)), max(-.92, min(.9, y))
        vy = v * math.sin(a) * 1.2 * (1 - u) ** .5 - 3.1 * u
        d.shard((x, y, k * .004), math.atan2(vy, v * math.cos(a) * .75), w * (2.2 + 1.6 * abs(vy)) * fade(t, .55), w * fade(t, .6), mix(WHITE, PALE, r.random()), 1, k, .6, .62)


def ring(d, t):
    """The ward: plates of bone-light close round the bearer, turn, flare and come apart."""
    grow, out = ease(t / .22), max(0, (t - .72) / .28)
    for k in range(10):
        a = k * TAU / 10 + 1.1 * ease(t, 1.6)
        q = .66 * (1.35 - .35 * grow) + .2 * out * out
        glint = max(0, 1 - abs(((a / TAU - t * 1.7) % 1) - .5) * 5)
        d.plate(q, q + .13 * grow, a + .03, a + TAU / 10 - .05, mix(PALE, WHITE, glint), (.45 + .55 * glint) * grow * fade(out, 0, 1), 0, cut=.07)
        d.shard(((q + .2) * math.cos(a), (q + .2) * math.sin(a), 0), a, .14 * grow * (1 - out), .025, WHITE, .8 * fade(out, 0), 0, .3, .5)   # a nail of light between plates
    for k in range(20):   # the thin inner ring turns the other way, ticked like a dial
        a = k * TAU / 20 - 1.8 * t
        d.plate(.52, .545, a, a + TAU / 20 * .82, WHITE, .75 * grow * fade(t, .7), 0)
        if k % 5 == 0:
            d.shard((.44 * math.cos(a), .44 * math.sin(a), 0), a + math.pi, .13 * grow, .03, WHITE, .8 * fade(t, .7), 0, .3, .4)
    d.at = d.at + Vector((0, 0, 0))


def fire_ring(d, t):
    r = random.Random(41)
    q = .18 + .5 * ease(t * 1.15, 2.6)
    life = fade(t, .45)
    for layer, (n, w, l, c0, c1) in enumerate(((44, .05, .4, FIRE, RED), (36, .036, .25, AMBER, FIRE), (30, .026, .13, HEAT, AMBER))):
        for k in range(n):
            a = k * TAU / n + r.uniform(-.08, .08) + layer
            f = max(.2, .62 + .95 * noise.noise(Vector((k * 1.7, layer * 9, t * 7))))   # some leap, some gutter
            p = (q * math.cos(a), q * math.sin(a), layer * .08)
            ln = min(l * f * (.5 + life), .93 - q) * (life ** .6)
            d.tongue(p, a, ln, w * life ** .7 * (.6 + .6 * q), .95 + .5 * math.sin(k * 2.3 + t * 14), mix(c0, RED, t * .7), mix(c1, COAL, t), min(1, life * 2))
    for k in range(18):   # the hot line they stand on
        a = k * TAU / 18
        d.plate(q - .035 * life, q + .035 * life, a, a + TAU / 18 * 1.02, ramp([HEAT, AMBER, FIRE, RED], t * 1.2), min(1, life * 1.6), .1)
    for k in range(22):   # embers left in the air
        a, u = r.uniform(0, TAU), ease(t, 1.8)
        p = min(.92, .2 + u * r.uniform(.4, .72))
        d.shard((p * math.cos(a), min(.92, p * math.sin(a) + .12 * t), .3), a + t * 5, .06 * fade(t, .6), .018, ramp([HEAT, FIRE, RED], t), fade(t, .7), k + t * 5, .3, .5)


def blast(d, t):
    r = random.Random(53)
    if t < .3:
        star(d, (0, 0, .5), .8 * ease(t / .1 + .3) * fade(t, .08, .3), 9, ramp([WHITE, HEAT, AMBER], t * 4), 1, .3, .4, random.Random(4))
    for k in range(46):   # a cloud of torn flames: each flies out on its own, climbs, and burns down from white to red
        a = k * 2.39996 + r.uniform(-.3, .3)
        far, heat, big, late = math.sqrt(r.random()) * .62, r.uniform(-.12, .2), r.uniform(.6, 1.15), r.uniform(0, .1)
        u = max(0, t - late) / (1 - late)
        q = ease(u * 1.25, 3) * far
        x, y = q * math.cos(a), q * math.sin(a) * .85 + .3 * u * u
        lean = a + (math.pi / 2 - (a % TAU)) * .45 * min(1, u * 2) if math.sin(a) > -.3 else a
        l = min(.42 * big * ease(u * 6, 2) * fade(u, .16, .78), .94 - max(abs(x), abs(y)))
        c = u * 1.5 + heat + far * .35
        d.tongue((x, y, .3 - far * .6 + .15 * (k % 3)), lean, l, l * .3, .9 * math.sin(k * 1.9 + u * 9), ramp([WHITE, HEAT, AMBER, FIRE, RED, COAL], c), ramp([HEAT, AMBER, FIRE, RED, COAL, COAL], c), fade(u, .4, .8))
    for k in range(9):   # a few burning lumps thrown among them
        a, v = r.uniform(0, TAU), r.uniform(.35, .8)
        q = ease(t, 2.2) * v
        d.puff((q * math.cos(a), q * math.sin(a) + .25 * t - .7 * t * t, .5), r.uniform(.04, .085) * fade(t, .2, .7), ramp([HEAT, AMBER, FIRE, RED, COAL], t * 1.5), 1, k, t * 9, .45, 0)
    for k in range(30):
        a, v = r.uniform(0, TAU), r.uniform(.5, .92)
        q = ease(t, 2.4) * v
        d.shard((q * math.cos(a), max(-.92, q * math.sin(a) - .3 * t * t), .3), a, r.uniform(.06, .16) * fade(t, .4, .9), .022, ramp([HEAT, AMBER, FIRE, RED], t * 1.3), 1, k + t * 7, .3, .5)


def smoke(d, t):
    r = random.Random(61)
    for k in range(24):   # it rolls out at once, thins as it climbs, and breaks into rags
        a, far = k * 2.39996 + r.uniform(-.3, .3), math.sqrt((k + .5) / 24)
        u = min(1, t * r.uniform(.85, 1.15) + .03)
        q = far * (.16 + .56 * ease(u, 2.4))
        s = (.13 + .15 * r.random()) * (.35 + .65 * ease(u * 3, 2) + .25 * u) * fade(u, .45, 1.3)
        x, y = q * math.cos(a) * 1.05 + .06 * math.sin(u * 5 + k), q * math.sin(a) * .7 - .3 + .5 * u * (.6 + .6 * r.random())
        s = min(s, .95 - max(abs(x), abs(y)))
        d.puff((x, y, .4 - far * .5 + .3 * r.random()), s, mix((.86, .86, .86), (.5, .5, .5), r.random() * .7 + far * .3), .5 * fade(u, .15, 1.02) ** .8, k + 1, u * 3.2, .42, 1, .86)


def stars(d, t):
    """Struck silly: cold glints wheel round a head, over a thin broken orbit."""
    a0, on = t * TAU * 1.25, min(1, t * 7) * fade(t, .75)
    for k in range(5):
        a = a0 + k * TAU / 5
        z = math.sin(a)
        p, s = Vector((.7 * math.cos(a), -.26 * z, -z)), (.25 - .07 * z) * (.6 + .4 * on) * (1 + .18 * math.sin(t * 30 + k * 2))
        for j in range(8):   # a cold glint: four long points, four short
            w = math.pi / 2 + j * TAU / 8 + .12 * math.sin(t * 9 + k)
            d.shard(p + Vector((0, 0, .1 if j % 2 == 0 else 0)), w, s * ((1.05 if j % 4 == 0 else .75) if j % 2 == 0 else .34), s * .1, WHITE if j % 2 == 0 else PALE, on, 0, .35, .06)
        for j in range(4):   # each drags a few sparks
            b = a - .22 - j * .13
            d.shard((.7 * math.cos(b), -.26 * math.sin(b), -math.sin(b) - .1), b, .07 - .013 * j, .02, PALE, on * (.8 - .17 * j), 0, .3, .5)


def vortex(d, t):
    r = random.Random(71)
    on = min(1, t * 5) * fade(t, .8)
    for arm in range(4):   # four blades of wind drawn into the middle
        n = 9
        for j in range(n):
            u = j / n
            q = .88 * (1 - u) ** 1.25 * (1 - .55 * ease(t, 1.5)) + .03
            a = arm * TAU / 4 + u * 3.0 + t * 7.5
            d.shard((q * math.cos(a), q * math.sin(a), u * .2), a + math.pi / 2 + .5, (.1 + .26 * q) * on, .02 + .055 * q * (1 - abs(u - .4)), mix(PALE, WHITE, u), on * (.45 + .55 * u), j * .7, .5, .5)
    for k in range(22):
        u = (r.random() + t * 1.4) % 1
        q, a = .85 * (1 - u), r.uniform(0, TAU) + t * 5 + u * 2
        d.shard((q * math.cos(a), q * math.sin(a), .3), a + 2, .08 * on * (1 - u * .6), .016, WHITE, on * min(1, u * 5), k, .3, .5)
    d.puff((0, 0, .3), .13 * ease(t * 2) * fade(t, .75) * (1 + .15 * math.sin(t * 40)), WHITE, 1, 3, t * 6, .5, 0)


def charge(d, t):
    r = random.Random(83)
    gather = min(1, t / .68)
    for k in range(34):   # splinters of light drawn in from all sides, faster the nearer
        born = r.uniform(-.45, .6)
        u = (gather - born) / (1 - born) if gather > born else 0
        if 0 < u < 1:
            q, a = .9 * (1 - u * u), r.uniform(0, TAU) + u * .9
            d.shard((q * math.cos(a), q * math.sin(a), 0), a + math.pi, min(.32, .12 + u * .3) * min(1, (1 - u) * 5) * min(1, .95 - q + .12), .024, mix(PALE, WHITE, u), min(1, u * 4, t * 12), k, .4, .4)
    if t < .8:
        d.puff((0, 0, .3), .19 * gather ** 2 * fade(t, .7, .8), WHITE, 1, 6, t * 8, .45, 0)
        for k in range(3):
            a = k * TAU / 3 - gather * 5
            d.plate(.3 - .06 * gather, .345 - .06 * gather, a, a + 1.5 * gather, WHITE, gather * fade(t, .68, .78), .1, cut=.08)
    if t > .66:   # then it lets go
        u = (t - .66) / .34
        star(d, (0, 0, .4), .9 * ease(u * 2.4 + .2) * fade(u, .3), 10, WHITE, 1, .2, .3, random.Random(8))
        q = .2 + .62 * ease(u, 2)
        for k in range(8):
            a = k * TAU / 8 + .1
            d.plate(q, q + .1 * fade(u, 0), a, a + .7, WHITE, .9 * fade(u, .2), 0, cut=.08)


def wisp(d, t):
    """A soul getting up: a small skull of light with a torn tail, others half made beside it."""
    up, on = ease(t, 1.7), min(1, t * 5) * fade(t, .68)
    for k, (x, s, late) in enumerate(((0, 1, 0), (-.46, .5, .12), (.44, .56, .2), (-.24, .36, .3), (.25, .32, .05))):
        u = max(0, t - late) / (1 - late)
        e, a = ease(u, 1.7), on * (min(1, u * 5) if late else 1)
        cx = x * (1 - .25 * e) + .07 * math.sin(u * 8 + k * 2)
        y = -.72 + (1.12 if k == 0 else 1.2) * e
        z = -.3 * (k > 0)
        n = 5 if k == 0 else 3
        for j in range(n):   # the tail: rags that wave under it
            w = (j - (n - 1) / 2) * .075 * s
            l = min(.8 * s * (.5 + .8 * e) * (1 - .18 * abs(j - (n - 1) / 2)), y + .95)
            d.tongue((cx + w, y - .04 * s, z), -math.pi / 2 + w * .8, l, .06 * s, .8 * math.sin(u * 11 + j * 1.3 + k), WHITE, (.22, .25, .24), a * .85, 0, 6)
        if s > .45:
            d.puff((cx, y + .1 * s, z + .1), .165 * s, WHITE, a, 9 + k, .3 * math.sin(u * 6), .55, 1, 1.15)
            d.shard((cx, y - .07 * s, z + .15), -math.pi / 2, .3 * s, .095 * s, PALE, a, 0, .55, .45)   # a long hanging jaw
            for m in (-1, 1):   # slanting sockets and an open mouth, cut out in the dark
                d.shard((cx + m * .068 * s, y + .07 * s, z + .5), -math.pi / 2 + m * .55, .15 * s, .043 * s, (0, 0, 0), a, 0, 0, .45)
            d.shard((cx, y - .115 * s, z + .5), -math.pi / 2, .15 * s, .042 * s, (0, 0, 0), a, 0, 0, .4)
        else:
            d.tongue((cx, y, z), math.pi / 2, .2 * s, .1 * s, .5 * math.sin(u * 9 + k), WHITE, PALE, a)
    r = random.Random(97)
    for k in range(16):
        u = (r.random() + t * .9) % 1
        d.shard((r.uniform(-.7, .7) * (1 - .3 * u), -.85 + 1.65 * u, .1), math.pi / 2, .07 * math.sin(u * math.pi), .014, WHITE, on * .9, k, .3, .5)


SHEETS = {"hit": (hit, 8, 2, 13, 160), "big_hit": (big_hit, 8, 2, 11, 192), "blood": (blood, 8, 3, 24, 128), "ring": (ring, 8, 4, 30, 160),
    "fire_ring": (fire_ring, 8, 4, 30, 192), "blast": (blast, 8, 4, 26, 192), "smoke": (smoke, 8, 8, 64, 128), "stars": (stars, 8, 4, 26, 128),
    "vortex": (vortex, 8, 3, 24, 160), "charge": (charge, 8, 4, 26, 160), "wisp": (wisp, 8, 4, 30, 160)}


def sheet(name, out):
    fn, cols, rows, n, px = SHEETS[name]
    d = Pen()
    for i in range(n):   # every frame has its own square of one flat scene, so a sheet is a single picture
        d.at = Vector((i % cols * 2 + 1, (rows - 1 - i // cols) * 2 + 1, 0))
        fn(d, (i + .35) / n)
    bpy.ops.wm.read_factory_settings(use_empty=True)
    me = bpy.data.meshes.new(name)
    me.from_pydata([tuple(v) for v in d.v], [], d.f)
    at = me.attributes.new("Paint", "FLOAT_COLOR", "FACE")
    at.data.foreach_set("color", [x for c in d.c for x in c])
    m = bpy.data.materials.new("paint")
    m.use_nodes = True
    t = m.node_tree
    t.nodes.clear()
    a, e, tr, mx, o = [t.nodes.new("ShaderNode" + x) for x in ("Attribute", "Emission", "BsdfTransparent", "MixShader", "OutputMaterial")]
    a.attribute_name = "Paint"
    for x, y in ((a.outputs["Color"], e.inputs[0]), (a.outputs["Alpha"], mx.inputs[0]), (tr.outputs[0], mx.inputs[1]), (e.outputs[0], mx.inputs[2]), (mx.outputs[0], o.inputs[0])):
        t.links.new(x, y)
    me.materials.append(m)
    sc = bpy.context.scene
    sc.collection.objects.link(bpy.data.objects.new(name, me))
    cam = bpy.data.cameras.new("cam")
    cam.type, cam.ortho_scale = "ORTHO", 2 * max(cols, rows)
    co = bpy.data.objects.new("cam", cam)
    co.location = (cols, rows, 20)
    sc.collection.objects.link(co)
    sc.camera = co
    sc.render.engine = "CYCLES"
    sc.cycles.device, sc.cycles.samples, sc.cycles.use_denoising, sc.cycles.transparent_max_bounces = "CPU", 48, False, 48
    sc.render.film_transparent = True
    sc.render.resolution_x, sc.render.resolution_y, sc.render.resolution_percentage = cols * px, rows * px, 100
    sc.view_settings.view_transform = "Raw"   # the paints above are what the picture holds
    sc.render.image_settings.file_format, sc.render.image_settings.color_mode = "PNG", "RGBA"
    sc.render.filepath = os.path.join(out, "%s_%dx%d_%d.png" % (name, cols, rows, n))
    bpy.ops.render.render(write_still=True)
    print("MADE", name, len(d.f), "faces")


def effects(out, names=()):
    """Into art/vfx, the folder beside art/own."""
    for name in names or SHEETS:
        sheet(name, os.path.join(os.path.dirname(os.path.abspath(out)), "vfx"))


ALL = (effects,)
