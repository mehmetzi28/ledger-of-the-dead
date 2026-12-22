"""The gate rooms: floors, walls and pillars, then everything that stands, hangs and lies about in them.
Each piece keeps the size and footing of the pack piece it replaced, so the scenes that place them didn't change.
Fronts look to -y (the game's +z); wall things hang from the wall behind them."""
import math
from mathutils import Vector, Matrix
from kit import *
from town import barrel, crate, pane, arch, R


def loop(r, z, n=8, x=0, y=0, ry=None, a0=0):
    return [Vector((x + r * math.cos(a0 + k * math.tau / n), y + (ry or r) * math.sin(a0 + k * math.tau / n), z)) for k in range(n)]


def turned(col, prof, n=8, M=None, jit=0.0, a0=0):
    """A lathe-turned shape from (z, radius) pairs."""
    return rings(col, [loop(r, z, n, a0=a0) for z, r in prof], M, jit=jit)


def flame(M, s=1.0):
    ball("window", .05 * s, M @ T(0, 0, .07 * s), 0, (1, 1, 1.9))


def candle(M, h, r=.09, lit=True, drip=True):
    turned("page", [(0, r * 1.35 if drip else r), (h * .12, r), (h * .9, r * .95), (h, r * .75)], 6, M, r * .08)
    if drip:
        for k in range(3):
            a = rnd.uniform(0, 6)
            box("page", r * .5, r * .5, h * rnd.uniform(.3, .6), M @ T(r * .85 * math.cos(a), r * .85 * math.sin(a), h * .3), 0, 0, .6)
    if lit:
        box("soot", r * .2, r * .2, r * .5, M @ T(0, 0, h), 0)
        flame(M @ T(0, 0, h + r * .3), r / .09 * 1.1)


def done(name, out, light="window", moss=0.0, dist=.8, sink=None, gain=1.45, shade=.55, seed=None, **k):
    finish(name, out + "/" + name + ".glb", moss=moss, glow=light, dist=dist, sink=sink, gain=gain, shade=shade, seed=seed or len(name) * 3.1, **k)


# ---------------------------------------------------------------- floors
def floors(out):
    """Two-by-two paving: worn flags, two broken ones, a carved one, and two of trodden earth."""
    lay = {
        "flags": [(-1, -1, 0, .2), (0, -1, 1, -.1), (-1, .2, -.3, 1), (-.3, .2, .45, 1), (.45, -.1, 1, 1)],
        "flags_split": [(-1, -1, .3, -.2), (.3, -1, 1, .3), (-1, -.2, -.2, 1), (-.2, -.2, .3, .3), (-.2, .3, 1, 1)],
        "flags_gone": [(-1, -1, -.1, 0), (-.1, -1, 1, -.35), (-1, 0, 0, 1), (.35, -.35, 1, .4), (0, .4, 1, 1)],
    }
    for i, (name, cells) in enumerate(lay.items()):
        reset(501 + i)
        box("soot", 2, 2, .06, T(0, 0, -.1), 0)
        for j, (x0, y0, x1, y1) in enumerate(cells):
            if name == "flags_gone" and j == 2:
                for k in range(7):
                    box("stone2", rnd.uniform(.18, .36), rnd.uniform(.15, .3), .1, T(rnd.uniform(-.85, -.15), rnd.uniform(.15, .85), -.08, rz=rnd.uniform(0, 3), rx=rnd.uniform(-.15, .15)), .03, .02)
                continue
            split = name == "flags_split" and j in (0, 4)
            z = .035 + rnd.uniform(-.02, .012)
            if split:   # cracked across
                t0, t1 = rnd.uniform(.3, .7), rnd.uniform(.3, .7)
                xa, xb = x0 + (x1 - x0) * t0, x0 + (x1 - x0) * t1
                g = .02
                for pts, dz in (([(x0 + g, y0 + g), (xa - g, y0 + g), (xb - g, y1 - g), (x0 + g, y1 - g)], 0), ([(xa + g, y0 + g), (x1 - g, y0 + g), (x1 - g, y1 - g), (xb + g, y1 - g)], -.02)):
                    rings("stone", [[Vector((x, y, q)) for x, y in pts] for q in (-.09, z + dz)], None, .022, .004)
            else:
                box("stone" if j % 2 else "stone2", x1 - x0 - .035, y1 - y0 - .035, z + .09, T((x0 + x1) / 2, (y0 + y1) / 2, -.09), .028, .006)
        done(name, out, None, moss=.35, dist=.3, grime=0)
    reset(505)   # the carved flag: a ring of letters round a skull
    box("soot", 2, 2, .06, T(0, 0, -.1), 0)
    box("stone2", 1.96, 1.96, .12, T(0, 0, -.09), .03, .006)
    n = 12
    for k in range(n):
        a0, a1 = k * math.tau / n + .03, (k + 1) * math.tau / n - .03
        rings("stone", [[Vector((r * math.cos(a), r * math.sin(a), z)) for r, a in ((.62, a0), (.88, a0), (.88, a1), (.62, a1))] for z in (.02, .055)], None, .01)
        a = (a0 + a1) / 2
        box("inset", .06, .14, .02, T(.75 * math.cos(a), .75 * math.sin(a), .05, rz=a + (.6 if k % 2 else -.4)), 0)
    turned("stone", [(.02, .52), (.05, .5)], 12)
    S = T(0, .02, .05)
    turned("pale", [(0, .3), (.06, .27), (.08, .18)], 8, S @ T(0, .06, 0))
    box("pale", .28, .2, .06, S @ T(0, -.22, 0), .02)
    for x in (-1, 1):
        turned("void", [(0, .085), (.085, .08)], 6, S @ T(x * .12, .02, 0))
    for q in range(4):
        box("stone", .2, .2, .05, T(.82 * (1 if q % 2 else -1), .82 * (1 if q > 1 else -1), .02, rz=.78), .015)
    done("flags_carved", out, None, moss=.25, dist=.25, grime=0)
    for i, name in enumerate(("dirt", "dirt_stony")):
        reset(511 + i)
        g = 7
        z = [[.03 + (rnd.uniform(-.045, .05) if 0 < a < g and 0 < b < g else 0) for b in range(g + 1)] for a in range(g + 1)]
        bm = bmesh.new()
        v = [[bm.verts.new((-1 + 2 * a / g, -1 + 2 * b / g, z[a][b])) for b in range(g + 1)] for a in range(g + 1)]
        for a in range(g):
            for b in range(g):
                bm.faces.new((v[a][b], v[a + 1][b], v[a + 1][b + 1], v[a][b + 1]))
        for f in bm.faces:
            f.normal_update()
        me = bpy.data.meshes.new("p")
        bm.to_mesh(me)
        me.materials.append(mat("dirt"))
        o = bpy.data.objects.new("p", me)
        bpy.context.scene.collection.objects.link(o)
        parts.append(o)
        for k in range(2 if i == 0 else 6):
            ball("beam" if k % 2 else "dirt", rnd.uniform(.05, .1 if i == 0 else .2), T(rnd.uniform(-.85, .85), rnd.uniform(-.85, .85), .01, rz=k), 1 if i else 0, (1, .85, .5), .02)
        done(name, out, None, moss=.3, dist=.3, grime=0, gain=2.5)


# ---------------------------------------------------------------- walls (four wide, four high, the face at y -.5)
def bay(kind):
    """The body of a wall bay: a plinth, courses of stone, a string course and a corbelled cornice."""
    F = T(0, -.36)
    box("inset", 4, .7, 3.6, T(0, .02), 0)
    hole = None
    box("stone2", 4, 1.0, .34, T(), .05, .012)
    box("stone", 4, .86, .2, T(0, 0, .34), .06, .01)
    bricks([(.54, -2, 2, -.34), (3.3, -2, 2, -.34)], course=.46, long=.85, off=.03, skip=.02 if kind != "cracked" else .1)
    for _ in range(7):
        box(rnd.choice(("stone2", "stone", "pale")), rnd.uniform(.4, .7), .12, .36, T(rnd.uniform(-1.6, 1.6), -.36, .6 + .46 * rnd.randint(0, 5)), .03, .012)
    if kind != "broken":
        box("stone2", 4, .95, .2, T(0, 0, 3.62), .05, .01)
        box("stone", 4, 1.0, .2, T(0, 0, 3.8), .05, .012)
        for i in range(8):
            box("stone", .22, .24, .26, T(-1.75 + i * .5, -.42, 3.38), .03, .008, 1.15)


def walls_all(out):
    reset(521)
    bay("plain")
    box("iron", .09, .06, .5, T(-.9, -.45, 1.6), 0)   # a ring and a length of chain
    for i in range(5):
        box("iron" if i % 2 else "rust", .13 if i % 2 else .045, .045 if i % 2 else .13, .2, T(-.9, -.47, 1.45 - i * .16), .01)
    done("room_wall", out, None, moss=.5, dist=1.2, sink=0)

    reset(522)   # a blind arch with a hooded watcher in it
    bay("arched")
    f = prism("stone2", arch(2.3, 1.75, .95, 5, .34), -.62, -.3, None, .04, .01)
    cut(f, prism("inset", arch(1.7, 1.75, .95, 5, .4), -2, 1, None, 0, keep=False))
    prism("soot", arch(1.75, 1.75, .95, 5, .4), -.41, -.35, None, 0)
    box("stone2", 1.3, .55, .5, T(0, -.42, .3), .04, .01)
    turned("pale", [(0, .36), (.5, .3), (1.1, .33), (1.3, .2)], 8, T(0, -.42, .78) @ Matrix.Diagonal((1, .6, 1, 1)), .012)
    ball("pale", .24, T(0, -.43, 2.2), 1, (1, .8, 1.25), .01)
    ball("void", .16, T(0, -.55, 2.15), 1, (1, .6, 1.2))
    skull(T(0, -.5, 1.98), "bone2", .27, False, 1)
    for x in (-1, 1):
        tube("pale", [(x * .3, -.45, 1.95), (x * .33, -.62, 1.6), (x * .06, -.72, 1.55)], [.1, .1, .07], 5)
    box("steel", .1, .05, 1.35, T(0, -.74, .75), 0)
    box("steel", .44, .07, .08, T(0, -.74, 1.82), 0)
    done("room_wall_niche", out, None, moss=.45, dist=1.2, sink=0)

    reset(523)   # split from top to foot, the dark behind it, roots coming through
    bay("cracked")
    pts = [(.3, 3.4), (.05, 2.8), (.35, 2.2), (-.05, 1.6), (.2, 1.0), (.0, .55)]
    w = [.12, .26, .42, .5, .3, .06]
    prism("void", [(x - q / 2, z) for (x, z), q in zip(pts, w)] + [(x + q / 2, z) for (x, z), q in reversed(list(zip(pts, w)))], -.44, -.3, None, 0)
    for (x, z), q in zip(pts[1:5], w[1:5]):
        for s in (-1, 1):
            box("stone2", .34, .2, .3, T(x + s * (q / 2 + .12), -.4, z - .12, ry=s * .2, rz=s * .15), .04, .03)
    for i in range(4):
        x, z = pts[2]
        tube("beam", [(x + rnd.uniform(-.1, .1), -.4, z), (x + (i - 1.5) * .25, -.55, z - .5), (x + (i - 1.5) * .4, -.5, z - 1.0 - .2 * i)], [.06, .04, .01], 4)
    for i in range(9):
        box("stone2", rnd.uniform(.15, .4), .25, .2, T(rnd.uniform(-1, 1.1), rnd.uniform(-1.0, -.6), 0, rz=i, rx=.3), .03, .03)
    done("room_wall_cracked", out, None, moss=.8, dist=1.2, sink=0)

    reset(524)   # a pair of lancets, their glass long dark but for the moon
    bay("window")
    f = prism("stone2", arch(2.6, 2.1, .95, 5, .95), -.6, -.3, None, .04, .01)
    for x in (-.55, .55):
        cut(f, prism("inset", [(q + x, z) for q, z in arch(.85, 2.1, .95, 4, 1.15)], -2, 1, None, 0, keep=False))
    prism("moon", arch(2.3, 2.1, .95, 5, 1.1), -.4, -.36, None, 0)
    box("stone", 3.0, .8, .16, T(0, -.3, .84), .03, .01)
    for x in (-.55, .55):
        for q in (-.2, .2):
            box("iron", .035, .04, 1.7, T(x + q, -.45, 1.15), 0)
        for z in (1.55, 2.0, 2.4):
            box("iron", .85, .04, .035, T(x, -.45, z), 0)
    turned("moon", [(0, .2), (.04, .2)], 8, T(0, -.6, 2.72, rx=R), 0)
    for i in range(3):
        candle(T(-.9 + i * .8 + rnd.uniform(-.1, .1), -.6, 1.0), rnd.uniform(.12, .3), .06, i != 1)
    done("room_wall_window", out, "moon", moss=.45, dist=1.2, sink=0)

    reset(525)   # its top fallen in
    bay("broken")
    box("stone2", 1.4, .95, .2, T(-1.3, 0, 3.62), .05, .02)
    for i in range(6):
        x = -.45 + i * .45
        box("stone" if i % 2 else "stone2", .5, .72, rnd.uniform(.12, .5) * (1 - i * .06), T(x, 0, 3.45, ry=rnd.uniform(-.1, .1)), .05, .03)
    for i in range(12):
        s = rnd.uniform(.2, .5)
        box(rnd.choice(("stone", "stone2", "stone2")), s * 1.3, s, s * .8, T(rnd.uniform(-.9, 1.7), rnd.uniform(-1.05, -.6), rnd.choice((0, 0, .22)), rz=i, rx=rnd.uniform(-.3, .3)), .05, .03)
    prism("void", [(.3, .54), (1.3, .54), (1.15, 1.2), (.85, 1.45), (.45, 1.1)], -.42, -.3, None, 0)
    skull(T(.8, -.55, .3), "bone2", .36, False, 1)
    done("room_wall_fallen", out, None, moss=.85, dist=1.2, sink=0)


def pillars(out):
    def shaft(n, r, z0, z1, M=None):
        turned("stone", [(z0, r * 1.02), ((z0 + z1) / 2, r), (z1, r * .97)], n, M)
    reset(531)   # a clustered gothic pier
    box("stone2", 1.5, 1.5, .28, T(), .05, .012)
    turned("stone", [(.28, .72), (.42, .7), (.5, .56), (.58, .62), (.68, .52)], 8, None, 0, .39)
    shaft(8, .42, .66, 3.2)
    for k in range(4):
        a = k * R + R / 2
        shaft(6, .16, .6, 3.25, T(.42 * math.cos(a), .42 * math.sin(a)))
    for z in (1.5, 2.35):
        turned("stone2", [(z, .52), (z + .03, .57), (z + .1, .57), (z + .13, .52)], 8, None, 0, .39)
    turned("stone2", [(3.15, .5), (3.25, .6), (3.4, .56), (3.6, .74)], 8, None, 0, .39)
    box("stone2", 1.5, 1.5, .26, T(0, 0, 3.58), .05, .012)
    box("stone", 1.36, 1.36, .18, T(0, 0, 3.82), .04, .01)
    done("pier", out, None, moss=.4, dist=1.2, sink=0)
    reset(532)   # the same with a chained skeleton hung on its face and candles at its foot
    box("stone2", 1.5, 1.5, .28, T(), .05, .012)
    turned("stone", [(.28, .72), (.42, .7), (.5, .56), (.58, .62), (.68, .52)], 8, None, 0, .39)
    shaft(8, .5, .66, 3.25)
    turned("stone2", [(3.15, .5), (3.25, .6), (3.4, .56), (3.6, .74)], 8, None, 0, .39)
    box("stone2", 1.5, 1.5, .26, T(0, 0, 3.58), .05, .012)
    box("stone", 1.36, 1.36, .18, T(0, 0, 3.82), .04, .01)
    S = T(0, -.6, 1.35)
    tube("bone", [(0, 0, .2), (0, .02, .6), (0, 0, 1.0)], .05, 5, S)
    for i in range(5):
        w = .24 - abs(i - 2) * .02
        for x in (-1, 1):
            tube("bone", [(0, .03, .95 - i * .11), (x * w, 0, .93 - i * .11), (x * w * .8, -.15, .86 - i * .11), (x * .03, -.17, .84 - i * .11)], .024, 3, S)
    box("bone2", .34, .14, .14, S @ T(0, 0, .12), .03)
    skull(S @ T(0, -.06, 1.05, rx=.35), "bone", .4, True, 1)
    for x in (-1, 1):
        tube("bone", [(x * .2, 0, .95), (x * .5, -.02, 1.2), (x * .62, 0, 1.6)], [.05, .035, .03], 5, S)
        for i in range(4):
            box("iron", .1 if i % 2 else .04, .04 if i % 2 else .1, .16, S @ T(x * .62, 0, 1.58 + i * .13), .01)
        tube("bone", [(x * .12, 0, .15), (x * .16, -.06, -.3), (x * .14, 0, -.72), (x * .15, -.12, -.76)], [.055, .035, .03, .03], 5, S)
    for i in range(4):
        candle(T(-.5 + i * .33, -.62, .28), rnd.uniform(.14, .34), .065, i % 2 == 0)
    done("pier_bound", out, moss=.35, dist=1.2, sink=0)
    reset(533)
    box("stone2", .7, .7, .2, T(), .04, .01)
    turned("stone", [(.2, .3), (.28, .24), (1.05, .22), (1.15, .3), (1.2, .33)], 8)
    box("stone2", .7, .7, .2, T(0, 0, 1.2), .04, .01)
    for q in range(4):
        skull(T(rz=q * R) @ T(0, -.2, .55), "bone2", .24, False, 1)
    done("plinth", out, None, moss=.3, sink=0)
    reset(534)   # Kenney's thin pillar, for ruins in the open
    box("stone2", .18, .18, .06, T(), .012)
    turned("stone", [(.06, .07), (.1, .055), (.78, .05), (.82, .07)], 7)
    box("stone2", .18, .16, .09, T(0, 0, .82), .012, .01)
    done("ruin_pillar", out, None, moss=.7, dist=.4, sink=0)


# ---------------------------------------------------------------- light
def lights(out):
    for i, (name, spec) in enumerate({
        "candle": [(0, 0, .72, .13, 1)], "candle_low": [(0, 0, .4, .15, 0)], "taper": [(0, 0, .66, .06, 1)],
        "candles": [(-.02, 0, .66, .09, 1), (.17, -.08, .42, .085, 1), (.06, -.16, .24, .08, 0)],
    }.items()):
        reset(541 + i)
        turned("page", [(0, .17 if len(spec) == 1 else .1), (.03, .13 if len(spec) == 1 else .08)], 7, None, .015)
        if len(spec) > 1:
            turned("page", [(0, .24), (.03, .18)], 8, T(.08, -.06), .02)
        for x, y, h, r, lit in spec:
            candle(T(x, y, 0), h, r, lit)
        done(name, out, dist=.4, sink=0)
    reset(546)   # a clutch of stubs
    turned("page", [(0, .085), (.012, .06)], 8, T(0, .01), .006)
    for x, y, h in ((-.045, .01, .085), (.02, .025, .1), (.055, -.01, .06), (0, -.035, .05)):
        candle(T(x, y, 0), h, .02, True, False)
    done("stubs", out, dist=.12, sink=0)
    for name, wall in (("torch", False), ("torch_wall", True)):
        reset(547)
        M = T(0, -.32, 0, rx=.32) if wall else Matrix()
        tube("wood", [(0, 0, -.38), (0, 0, .3)], [.05, .075], 6, M, .006)
        for z in (.05, .2):
            turned("iron", [(z, .09), (z + .05, .1)], 6, M)
        turned("iron", [(.26, .1), (.34, .2), (.42, .21), (.42, .15)], 7, M)
        for k in range(3):
            a = k * math.tau / 3
            box("iron", .035, .035, .26, M @ T(.19 * math.cos(a), .19 * math.sin(a), .34), 0)
        ball("window", .15, M @ T(0, 0, .5), 1, (1, 1, 1.5), .02)
        ball("window", .07, M @ T(.05, .02, .69), 0, (1, 1, 1.4))
        if wall:
            box("iron", .22, .06, .6, T(0, -.03, -.3), .015)
            tube("iron", [(0, -.04, -.1), (0, -.26, .0)], .03, 4)
        done(name, out, dist=.5)
    reset(549)   # a skull with a candle melted on it
    skull(T(0, 0, .05), "bone", .9, True, 2)
    turned("page", [(.86, .22), (.93, .16)], 7, None, .02)
    for k in range(6):
        a = k * 1.05
        tube("page", [(.14 * math.cos(a), .14 * math.sin(a), .93), (.3 * math.cos(a), .28 * math.sin(a), .84), (.38 * math.cos(a), .34 * math.sin(a), .7 - .1 * (k % 2))], [.05, .045, .02], 4)
    candle(T(0, 0, .9), .28, .1)
    done("skull_candle", out, dist=.5, sink=0)
    reset(551)   # a tall iron stand of five
    turned("iron", [(0, .3), (.05, .26), (.1, .08), (.16, .05)], 6)
    for k in range(3):
        a = k * math.tau / 3
        tube("iron", [(0, 0, .12), (.2 * math.cos(a), .2 * math.sin(a), .1), (.34 * math.cos(a), .34 * math.sin(a), 0)], [.035, .03, .03], 4)
    tube("iron", [(0, 0, .1), (0, 0, 1.02)], .03, 6)
    for z in (.4, .72):
        turned("iron", [(z - .03, .03), (z, .06), (z + .03, .03)], 6)
    for k in range(4):
        a = k * R
        tube("iron", [(0, 0, .72), (.2 * math.cos(a), .2 * math.sin(a), .72), (.3 * math.cos(a), .3 * math.sin(a), .88)], .02, 4)
        turned("iron", [(.88, .03), (.9, .07), (.92, .07)], 6, T(.3 * math.cos(a), .3 * math.sin(a)))
        candle(T(.3 * math.cos(a), .3 * math.sin(a), .92), rnd.uniform(.12, .2), .035, True, False)
    turned("iron", [(1.0, .04), (1.03, .08), (1.05, .08)], 6)
    candle(T(0, 0, 1.05), .18, .04, True, False)
    done("candle_stand", out, dist=.5, sink=0)
    reset(552)
    turned("gold", [(0, .11), (.03, .09), (.05, .03), (.2, .025), (.22, .04)], 7)
    tube("gold", [(-.18, 0, .26), (-.12, 0, .2), (0, 0, .22), (.12, 0, .2), (.18, 0, .26)], .016, 4)
    for x, h in ((-.18, .12), (0, .17), (.18, .12)):
        turned("gold", [(.25, .02), (.27, .042), (.28, .042)], 6, T(x, 0))
        candle(T(x, 0, .28), h, .024, True, False)
    done("candlestick", out, dist=.3, sink=0)
    reset(553)   # the chandelier: a wheel of iron on chains, hung from its origin
    for k in range(4):
        a = k * R + .4
        tube("iron", [(0, 0, -.05), (.56 * math.cos(a), .56 * math.sin(a), -1.0)], .016, 3)
    for i in range(12):
        a0, a1 = i * math.tau / 12, (i + 1) * math.tau / 12
        rings("iron", [[Vector((r * math.cos(a), r * math.sin(a), z)) for r, z in ((.55, -1.1), (.62, -1.1), (.62, -.98), (.55, -.98))] for a in (a0, a1)])
        if i % 2:
            a = a0
            turned("iron", [(-1.0, .03), (-.95, .06), (-.93, .06)], 6, T(.59 * math.cos(a), .59 * math.sin(a)))
            candle(T(.59 * math.cos(a), .59 * math.sin(a), -.93), rnd.uniform(.1, .18), .035, True, False)
    for q in range(2):
        box("iron", 1.12, .05, .05, T(0, 0, -1.07, rz=q * R + .4), 0)
    skull(T(0, -.03, -1.38), "bone", .32, True, 1)
    box("iron", .03, .03, .25, T(0, 0, -1.1), 0)
    done("chandelier", out, dist=.5)
    reset(554)   # a wall lantern on a bracket
    box("iron", .12, .05, .5, T(0, -.02, .85), .01)
    tube("iron", [(0, -.04, 1.25), (0, -.7, 1.35), (0, -1.0, 1.2)], .03, 4)
    tube("iron", [(0, -.04, .95), (0, -.5, 1.3)], .025, 4)
    tube("iron", [(0, -1.0, 1.2), (0, -1.0, .95)], .015, 3)
    turned("iron", [(.6, .17), (.64, .18)], 4, T(0, -1.0), 0, R / 2)
    turned("window", [(.64, .1), (.86, .12)], 4, T(0, -1.0), 0, R / 2)
    turned("iron", [(.86, .19), (.88, .19), (1.0, .03)], 4, T(0, -1.0), 0, R / 2)
    for k in range(4):
        a = k * R + R / 2
        box("iron", .025, .025, .24, T(.15 * math.cos(a), -1.0 + .15 * math.sin(a), .63), 0)
    done("lantern_wall", out, dist=.4)


# ---------------------------------------------------------------- bones and ruin
def bones(out):
    for i, (name, ln) in enumerate((("bone_long", .55), ("bone_short", .35))):
        reset(561 + i)
        for x in (-1, 1):
            for y in (-1, 1):
                ball("bone", .085, T(x * (ln - .07), y * .055), 1, (1, 1, .95), .008)
        tube("bone", [(-ln + .1, 0, 0), (0, .015, .01), (ln - .1, 0, 0)], [.065, .045, .065], 6)
        done(name, out, None, dist=.2)
    reset(563)   # a jaw and a snapped bone
    prism("bone", [(-.28, -.04), (.02, -.07), (.28, -.02), (.29, .05), (.02, .02), (-.27, .05)], -.05, .04, T(0, .06), .015, .006)
    tube("bone2", [(-.26, -.08, 0), (.05, -.1, .01), (.2, -.06, .03)], [.05, .035, .012], 5)
    done("bone_bits", out, None, dist=.2)
    reset(564)   # a rib cage on its back... set upright, as the pack's was
    tube("bone", [(0, .3, -.36), (0, .36, 0), (0, .3, .42)], .06, 6)
    for k in range(6):
        ball("bone2", .075, T(0, .36 - abs(k - 2.5) * .015, -.32 + k * .14), 0, (1, .8, .6))
    for k in range(5):
        z = .3 - k * .145
        w = .3 + .1 * math.sin((k + 1) / 6 * math.pi)
        for x in (-1, 1):
            if (k, x) == (3, 1):
                tube("bone", [(0, .34, z), (x * w * .8, .22, z + .02), (x * w, .0, z - .03)], [.04, .036, .02], 5)
                continue
            tube("bone", [(0, .34, z), (x * w * .8, .22, z + .02), (x * w, -.05, z - .05), (x * w * .6, -.27, z - .1), (x * .06, -.31, z - .12)], [.042, .04, .036, .03, .026], 5)
    box("bone", .13, .05, .55, T(0, -.31, -.32), .02, .008, .7)
    done("ribcage", out, None, dist=.3)
    reset(565)
    skull(T(0, .02, .02), "bone", .92, True, 2)
    done("skull", out, None, dist=.4, sink=0)
    reset(566)   # a snapped sword through half a shield
    s = prism("wood", [(-.62, .1), (-.3, .62), (.2, .66), (.05, .3), (.3, .05), (.1, -.3), (-.12, -.62), (-.5, -.3)], .02, .12, None, .02, .012)
    tube("iron", [(-.6, .0, .1), (-.3, .0, .63), (.2, .0, .67)], .04, 4)
    tube("iron", [(-.6, .0, .1), (-.5, .0, -.32), (-.12, .0, -.64)], .04, 4)
    ball("iron", .15, T(-.18, 0, .08), 1, (1, .6, 1))
    box("steel", .15, .045, 1.25, T(.42, -.06, -.55, ry=-.35), .02, .008, .75)
    box("iron", .42, .08, .09, T(-.02, -.06, .62, ry=-.35), .015)
    tube("leather", [(-.03, -.06, .68), (-.14, -.06, .95)], .045, 5)
    ball("iron", .07, T(-.16, -.06, 1.0), 0)
    done("broken_arms", out, None, dist=.3)

    def heap(x0, x1, hs, n, seed, name):
        reset(seed)
        for i in range(n):
            t = rnd.random()
            x = x0 + (x1 - x0) * t
            h = hs * (1 - t if x0 >= 0 else 1 - abs(2 * t - 1)) ** 1.2
            s = rnd.uniform(.35, .85)
            y = rnd.uniform(-1.3, 1.3)
            z = max(0, h * (1 - abs(y) / 1.6) * rnd.uniform(.55, 1) - s * .5)
            box(rnd.choice(("stone", "stone2", "stone2", "pale")), s * 1.3, s, s * .75, T(x, y, z, rz=rnd.uniform(0, 3), rx=rnd.uniform(-.4, .4), ry=rnd.uniform(-.3, .3)), .06, .05)
        ball("inset", 1.0, T(x0 + .7 if x0 >= 0 else 0, 0, 0), 1, (1.3 if x0 >= 0 else 2.2, 1.0, hs * .62), .12)
        for i in range(3):
            tube("beam", [(x0 + (x1 - x0) * rnd.random(), -1.2, .2), (x0 + (x1 - x0) * rnd.uniform(.3, .7), .5, hs * .8)], .1, 4)
        done(name, out, None, moss=.6, dist=1.0, sink=0)
    heap(0, 3.9, 3.3, 34, 567, "rubble_slope")
    heap(-3.9, 3.9, 3.2, 52, 568, "rubble")
    reset(569)
    for i in range(9):
        a = i * 2.4
        q = .05 + .016 * i
        s = rnd.uniform(.07, .14)
        box("stone" if i % 2 else "stone2", s * 1.3, s, s * .8, T(q * math.cos(a), q * math.sin(a), 0, rz=a, rx=rnd.uniform(-.3, .3)), .012, .012)
    done("debris", out, None, moss=.4, dist=.2, sink=0)
    reset(570)
    for i in range(6):
        box("wood", .07, rnd.uniform(.25, .5), .025, T(rnd.uniform(-.12, .12), rnd.uniform(-.05, .05), .01 * i, rz=i * 1.1, ry=rnd.uniform(-.1, .1)), .004, .006)
    done("debris_wood", out, None, dist=.15, sink=0)


# ---------------------------------------------------------------- wood, iron, cloth
def hoop_chest(M, w, d, h, open_=False):
    """An iron-bound chest: planked box, barrel lid, lock."""
    box("wood", w, d, h * .55, M, .015, .006)
    n = 6
    top = [(-d / 2, 0), (d / 2, 0)] + [(d / 2 * math.cos(math.pi * i / n), h * .42 * math.sin(math.pi * i / n)) for i in range(1, n)]
    L = M @ T(0, 0, h * .57)
    prism("wood", top, -w / 2, w / 2, L @ T(rz=R), .01, .004)
    for x in (-.42, 0, .42):
        box("iron", w * .09, d * 1.04, h * .56, M @ T(x * w, 0, 0), 0)
        prism("iron", [(y * 1.04, z * 1.05 + .002) for y, z in top], -w * .045, w * .045, L @ T(x * w, 0, 0, rz=R), 0)
    for q in (0, 1):
        box("iron", w * 1.02, d * 1.03, h * .07, M @ T(0, 0, h * (.0 if q == 0 else .49)), 0)
    box("gold", w * .16, .05, h * .22, M @ T(0, -d / 2 - .02, h * .42), .01)
    box("void", w * .035, .02, h * .08, M @ T(0, -d / 2 - .045, h * .47), 0)


def shelf_case(w, d, h, rows, fill, crest=True):
    """A standing case with carved head; fill(x0, x1, z, row) sets what is on each board."""
    for x in (-1, 1):
        box("beam", .09, d, h * .94, T(x * (w / 2 - .045)), .012, .004)
        box("beam", .14, d * 1.06, .12, T(x * (w / 2 - .045)), .015)
    box("soot", w - .1, .03, h * .9, T(0, d / 2 - .03, .04), 0)
    box("beam", w, d, .1, T(0, 0, .02), .012)
    for i in range(rows + 1):
        box("wood", w - .1, d * .92, .045, T(0, 0, .1 + (h * .84) * i / rows), 0, .003)
        if i < rows:
            fill(-w / 2 + .11, w / 2 - .11, .145 + (h * .84) * i / rows, i)
    box("beam", w * 1.05, d * 1.12, .07, T(0, 0, h * .94), .015)
    if crest:
        prism("beam", [(-w * .5, h * .97), (w * .5, h * .97), (w * .28, h * 1.0), (0, h * 1.09), (-w * .28, h * 1.0)], -d * .5, -d * .3, None, .012)
        skull(T(0, -d * .45, h * .955), "bone", .17, False, 1)


def books(x0, x1, z, y=0.0, tall=.32, gaps=.12, deep=.22):
    x = x0
    while x < x1 - .03:
        w = rnd.uniform(.035, .075)
        if rnd.random() < gaps:
            x += rnd.uniform(.05, .16)
            continue
        h = tall * rnd.uniform(.68, .98)
        lean = rnd.uniform(.12, .25) if rnd.random() < .1 else 0
        c = rnd.choice(("leather", "cloth", "ink", "moss_stone", "leather", "beam"))
        box(c, w * .94, deep, h, T(x + w / 2, y, z, ry=lean), 0, .002)
        if rnd.random() < .45:
            box("gold", w * .96, .01, .02, T(x + w / 2, y - deep / 2 - .004, z + h * .7, ry=lean), 0)
        x += w + (.06 if lean else 0)


def book(M, c, w=.26, d=.19, h=.055):
    box(c, w, d, h, M, .006)
    box("page", w * .94, d * 1.01, h * .62, M @ T(.012, 0, h * .19), 0)


def vial(M, s=1.0, c="brew"):
    turned(c, [(0, .045 * s), (.02 * s, .06 * s), (.09 * s, .055 * s), (.13 * s, .022 * s), (.18 * s, .02 * s)], 6, M)
    turned("wood", [(.18 * s, .024 * s), (.21 * s, .02 * s)], 5, M)


def wood_things(out):
    B = lambda name, s, top="soot": (barrel(Matrix(), s, top), done(name, out, "brew" if top == "brew" else None, sink=0))
    reset(581)
    for k in range(12):   # a great cask, staves and three hoops
        a = k * math.tau / 12
        rings("wood" if k % 3 else "beam", [[Vector((r * math.cos(b), r * math.sin(b), z)) for r, b in ((q, a - .25), (q, a + .25), (q * .86, a + .25), (q * .86, a - .25))] for z, q in ((0, .72), (.5, .87), (1.0, .9), (1.5, .87), (1.96, .74))])
    for z, r in ((.22, .82), (.95, .915), (1.62, .85)):
        turned("iron", [(z, r), (z + .13, r + .01)], 12)
    turned("wood", [(1.84, .66), (1.88, .66)], 12)
    turned("rust", [(1.88, .1), (1.92, .08)], 6)
    done("cask", out, None, sink=0)
    reset(582); B("keg", 1.2)
    reset(583); B("barrel", 1.05, "wood")
    reset(584)   # a barrel in its cradle, a tap and a cup
    M = T(0, .28, .78, rx=R) @ Matrix.Scale(.9, 4)
    barrel(M @ T(0, 0, -.12), 1.1, "wood")
    for y in (-.12, .22):
        box("beam", 1.3, .12, .12, T(0, y, .28), .015, .006)
        for x in (-1, 1):
            box("beam", .13, .12, .52, T(x * .55, y, 0, ry=x * -.12), .015, .006)
            box("beam", .3, .1, .1, T(x * .42, y, .38, ry=x * .7), 0)
    tube("gold", [(0, -.28, .62), (0, -.4, .6), (0, -.4, .52)], .025, 5)
    turned("iron", [(0, .08), (.14, .1), (.14, .07)], 7, T(.05, -.42, 0))
    done("barrel_rack", out, None, sink=0)
    reset(585); crate(Matrix(), 1.0); done("box", out, None, sink=0)
    reset(586)
    crate(T(-.42, .3, 0, rz=.12), 1.15); crate(T(.5, -.35, 0, rz=-.25), .95); crate(T(-.3, .2, 1.15, rz=.5), .85)
    barrel(T(.62, .72, 0), .95, "wood")
    ball("canvas", .4, T(-.55, -.75, .28), 1, (1, .9, .8), .04)
    turned("canvas", [(.5, .1), (.62, .16)], 6, T(-.55, -.75, .05))
    done("crates", out, None, sink=0)
    reset(587); crate(Matrix(), .85); done("crate", out, None, sink=0)
    reset(588)   # an iron strongbox, riveted
    box("iron", .82, .82, .82, T(0, 0, .02), .03, .006)
    for q in range(4):
        S = T(rz=q * R)
        for z in (0, .74):
            box("rust", .87, .05, .12, S @ T(0, -.41, z), .01)
        for x in (-.38, .38):
            box("rust", .1, .05, .86, S @ T(x, -.41, 0), .01)
            for z in (.2, .43, .66):
                ball("steel", .022, S @ T(x, -.445, z), 0)
    tube("steel", [(-.12, -.44, .5), (-.12, -.5, .42), (.12, -.5, .42), (.12, -.44, .5)], .022, 4)
    skull(T(0, -.4, .3), "rust", .22, False, 1)
    done("strongbox", out, None, sink=0)
    reset(589)
    hoop_chest(Matrix(), 1.7, 1.3, 1.28)
    done("chest_great", out, None, sink=0)
    reset(590); hoop_chest(Matrix(), 1.25, .74, .68); done("chest", out, None, sink=0)
    reset(591)
    for k in range(9):
        a = k * math.tau / 9
        rings("wood", [[Vector((r * math.cos(b), r * math.sin(b), z)) for r, b in ((q, a - .33), (q, a + .33), (q * .85, a + .33), (q * .85, a - .33))] for z, q in ((0, .15), (.28, .2))])
    for z, r in ((.05, .165), (.2, .195)):
        turned("iron", [(z, r), (z + .025, r)], 9)
    turned("void", [(.2, .15), (.205, .15)], 8)
    tube("iron", [(-.2, 0, .27), (-.17, .12, .2), (.17, .12, .2), (.2, 0, .27)], .012, 4)
    done("bucket", out, None, sink=0, dist=.3)


def furniture(out):
    reset(601)   # a church bench, pew-ended
    for x in (-1, 1):
        prism("beam", [(-.36, 0), (.36, 0), (.3, .1), (.28, .4), (-.28, .4), (-.3, .1)], -.06, .06, T(x * .84, 0, 0, rz=R), .02, .006)
    for y in (-.19, .19):
        box("wood", 2.0, .35, .09, T(0, y, .4), .015, .008)
    box("beam", 1.6, .08, .1, T(0, 0, .16), .01)
    done("bench", out, None, sink=0)
    reset(602)   # and a long one with a back
    for x in (-1.2, 0, 1.2):
        box("beam", .1, .46, .44, T(x), .015, .006)
    box("wood", 2.76, .5, .07, T(0, 0, .44), .015, .008)
    for x in (-.9, .4):
        box("iron", .06, .52, .02, T(x, 0, .505), 0)
    done("bench_long", out, None, sink=0)
    reset(603)
    box("wood", .5, .4, .06, T(-.22, 0, .4, ry=.06), .01, .01)
    box("wood", .42, .19, .06, T(.22, .08, .28, ry=.55), .01, .012)
    for x, r in ((-.42, 0), (.05, .15)):
        box("beam", .08, .4, .42, T(x, 0, 0, ry=r), .01, .008)
    for i in range(3):
        box("wood", .3, .05, .03, T(.1 + i * .12, -.2, .01 * i, rz=i * .9), 0, .008)
    done("bench_broken", out, None, sink=0, dist=.4)
    reset(604)   # a high-backed chair
    for x in (-1, 1):
        box("beam", .07, .07, 1.05, T(x * .23, .22, 0), .01, .004)
        box("beam", .07, .07, .5, T(x * .23, -.22, 0), .01, .004)
        rings("beam", [loop(.05, 1.03, 4, x * .23, .22), loop(.01, 1.13, 4, x * .23, .22)])
        box("beam", .06, .5, .06, T(x * .23, 0, .62), .01)
    box("wood", .54, .52, .06, T(0, 0, .46), .012)
    box("cloth", .46, .44, .05, T(0, 0, .51), .02, .006)
    for z in (.62, .8, .94):
        box("beam", .42, .05, .06, T(0, .22, z), .008)
    prism("wood", arch(.24, .84, .95, 3, .66), .2, .24, None, 0)
    box("beam", .44, .05, .05, T(0, -.22, .18), 0)
    done("chair", out, None, sink=0, dist=.5)
    reset(605)
    for k in range(3):
        a = k * math.tau / 3 + .5
        tube("beam", [(.2 * math.cos(a), .2 * math.sin(a), 0), (.11 * math.cos(a), .11 * math.sin(a), .52)], .035, 5)
    turned("wood", [(.5, .22), (.52, .24), (.57, .24), (.58, .22)], 8)
    done("stool", out, None, sink=0, dist=.4)
    reset(606)   # a long table, laid with maps, a candle, a dagger
    for i in range(4):
        box("wood", 2.84, .262, .07, T(0, -.4 + i * .268, .74), .01, .006)
    for x in (-1, 1):
        box("beam", .14, .84, .12, T(x * 1.05, 0, 0), .02)
        box("beam", .2, .3, .62, T(x * 1.05, 0, .1), .03, .008)
        box("beam", .14, .96, .1, T(x * 1.05, 0, .66), .015)
    box("beam", 2.1, .1, .14, T(0, 0, .3), .015)
    box("page", .7, .5, .012, T(-.3, 0, .81, rz=.2), 0, .008)
    tube("page", [(.35, -.2, .85), (.75, .1, .85)], .035, 6)
    box("steel", .05, .34, .015, T(.1, -.15, .822, rz=1.0), 0)
    book(T(1.0, .15, .81, rz=.4), "leather", .3, .24, .08)
    skull(T(-1.05, .15, .81, rz=.4), "bone", .22, True, 1)
    candle(T(-.8, .25, .81), .16, .04, True)
    done("table", out, sink=0)
    reset(607)   # a workbench, its vice and tools
    for i in range(3):
        box("wood", 2.0, .33, .09, T(0, -.33 + i * .335, .78), .012, .008)
    for x in (-1, 1):
        for y in (-1, 1):
            box("beam", .14, .14, .78, T(x * .85, y * .36, 0), .015, .006)
    box("wood", 1.7, .7, .05, T(0, 0, .22), .01, .006)
    box("iron", .2, .16, .16, T(.75, -.46, .78), .02)
    tube("iron", [(.75, -.6, .85), (.75, -.75, .85)], .02, 4)
    box("beam", .05, .32, .05, T(-.4, 0, .87, rz=.7), 0)
    box("iron", .16, .07, .08, T(-.5, .12, .87, rz=.7), .01)
    prism("steel", [(-.3, 0), (.3, .02), (.3, .12), (-.3, .07)], -.005, .005, T(.15, .1, .88, rx=1.45), 0)
    crate(T(-.4, 0, .27), .34)
    for i in range(4):
        tube("bone2", [(.1 + i * .12, -.25, .33), (.12 + i * .12, .25, .33)], .035, 5)
    done("workbench", out, None, sink=0)
    reset(608)
    shelf_case(1.46, .42, 2.32, 5, lambda a, b, z, i: books(a, b, z, 0, .36) if i != 2 else (books(a, 0, z, 0, .36), skull(T(.25, -.02, z), "bone", .26, True, 1), vial(T(.5, 0, z), 1.2)))
    done("bookcase", out, "brew", sink=0, dist=.5)
    reset(609)   # a low cabinet with two carved doors
    box("beam", 1.36, .36, .1, T(), .015)
    box("wood", 1.28, .32, .84, T(0, 0, .08), .01, .004)
    box("beam", 1.38, .38, .08, T(0, 0, .92), .015)
    for x in (-1, 1):
        f = box("beam", .58, .05, .74, T(x * .31, -.165, .13), .012)
        prism("wood", arch(.36, .5, .95, 3, .24), -.2, -.18, T(x * .31, 0), 0)
        ball("gold", .025, T(x * .06, -.21, .5), 0)
        box("iron", .05, .02, .14, T(x * .58, -.2, .62), 0)
    done("cabinet", out, None, sink=0, dist=.5)
    reset(610)   # a bracket shelf under an arch, hung on a wall
    f = prism("beam", arch(1.24, .3, .95, 5, -.55), -.08, 0, None, .012)
    cut(f, prism("beam", arch(1.02, .28, .95, 5, -.44), -1, 1, None, 0, keep=False))
    prism("soot", arch(1.1, .28, .95, 5, -.5), -.025, 0, None, 0)
    for z in (-.5, .05):
        box("wood", 1.16, .3, .05, T(0, -.15, z), .008)
    books(-.5, .2, -.45, -.14, .36, .1, .18)
    skull(T(.36, -.14, -.45), "bone", .24, True, 1)
    for i in range(4):
        vial(T(-.4 + i * .2, -.15, .1), 1 + .3 * (i % 2), ("brew", "rust", "gold", "brew")[i])
    candle(T(.42, -.15, .1), .14, .04)
    done("shelf_arch", out, "brew", dist=.4)
    reset(611)
    box("beam", 1.14, .27, .05, T(0, -.15, 0), .008)
    box("wood", 1.12, .26, .04, T(0, -.15, .3), .006)
    for x in (-1, 1):
        box("beam", .05, .28, .62, T(x * .54, -.15, 0), .01)
    for i in range(9):
        z = .05 if i < 5 else .34
        x = -.42 + (i if i < 5 else i - 4.6) * .21
        vial(T(x, -.15 + rnd.uniform(-.04, .04), z), rnd.uniform(.9, 1.25), rnd.choice(("brew", "rust", "gold", "moss_stone", "ink")))
    done("shelf_vials", out, "brew", dist=.3)
    reset(612)   # a lectern with an open book
    turned("beam", [(0, .25), (.05, .24), (.08, .1)], 6)
    tube("beam", [(0, 0, .06), (0, 0, 1.05)], .05, 6)
    for z in (.35, .75):
        turned("beam", [(z - .04, .05), (z, .09), (z + .04, .05)], 6)
    K = T(0, 0, 1.08, rx=.5)
    box("wood", .5, .42, .04, K, .01)
    box("beam", .5, .04, .08, K @ T(0, -.21, 0), .006)
    for x in (-1, 1):
        prism("page", [(0, .04), (x * .21, .055), (x * .21, .075), (x * .1, .1), (0, .07)], -.15, .16, K, 0)
        for i in range(4):
            box("ink", .13, .008, .004, K @ T(x * .11, .09 - i * .06, .092, ry=x * .1), 0)
    box("leather", .46, .34, .012, K @ T(0, 0, .04), 0)
    box("cloth", .02, .3, .004, K @ T(.02, -.05, .08), 0)
    candle(T(.2, .16, 1.24), .12, .03, True, False)
    done("lectern", out, sink=0, dist=.4)
    reset(613)   # a stand of arms
    for x in (-1, 1):
        for y in (-1, 1):
            tube("beam", [(x * .6, y * .4, 0), (x * .6, 0, 1.05)], .045, 5)
        box("beam", .07, .5, .07, T(x * .6, 0, .3), 0)
    for z, y in ((.98, 0), (.4, -.27), (.4, .27)):
        box("beam", 1.34, .08, .08, T(0, y, z), .01)
    for i in range(4):
        P = T(-.42 + i * .27, -.3, .12, rx=-.3)
        if i % 2 == 0:
            box("steel", .07, .02, .72, P, 0, 0, .8)
            box("iron", .24, .04, .05, P @ T(0, 0, .72), .006)
            tube("leather", [(0, 0, .74), (0, 0, .9)], .022, 5, P)
        else:
            tube("wood", [(0, 0, 0), (0, 0, 1.0)], .022, 5, P)
            prism("steel", [(0, .74), (.17, .68), (.2, .84), (.17, 1.0), (0, .94)], -.015, .015, P, .004)
    turned("iron", [(0, .22), (.05, .16), (.08, .06)], 8, T(.0, .36, .55, rx=-R - .35))
    done("arms_rack", out, None, sink=0, dist=.5)
    reset(614)   # a training dummy: straw sack on a post, crossed arms, struck through
    box("beam", .7, .12, .1, T(), .015)
    box("beam", .12, .58, .1, T(), .015)
    tube("beam", [(0, 0, .05), (0, 0, 1.75)], .05, 6)
    tube("wood", [(-.4, 0, 1.28), (.4, 0, 1.28)], .045, 5)
    turned("canvas", [(.75, .14), (.85, .22), (1.15, .25), (1.38, .2), (1.45, .07)], 8, None, .015)
    ball("canvas", .16, T(0, 0, 1.63), 1, (1, 1, 1.15), .01)
    for z in (.92, 1.12):
        turned("leather", [(z, .25), (z + .05, .255)], 8)
    for x in (-1, 1):
        for i in range(4):
            tube("thatch", [(x * .36, 0, 1.28), (x * .5, rnd.uniform(-.07, .07), 1.28 + rnd.uniform(-.09, .09))], .014, 3)
        tube("ink", [(x * .1 - .03, -.15, 1.68), (x * .1 + .03, -.16, 1.62)], .012, 3)
        tube("ink", [(x * .1 + .03, -.15, 1.68), (x * .1 - .03, -.16, 1.62)], .012, 3)
    box("steel", .06, .02, .6, T(.08, -.05, 1.0, rx=1.2, rz=.3), 0)
    done("dummy", out, None, sink=0, dist=.5)
    reset(615)
    box("beam", 1.18, .05, .16, T(0, -.025, -.08), .012)
    for i in range(5):
        tube("beam", [(-.46 + i * .23, -.03, 0), (-.46 + i * .23, -.11, .04)], .018, 4)
    tube("string", [(-.46, -.1, .02), (-.5, -.09, -.14), (-.42, -.09, -.14), (-.46, -.1, .02)], .014, 4)
    box("steel", .04, .015, .2, T(0, -.09, -.18), 0)
    done("pegs", out, None, dist=.2)


def iron_things(out):
    reset(621)   # an anvil (the pack's stood low, with no stump)
    turned("wood", [(0, .24), (.24, .21)], 8)
    prism("steel", [(-.2, .24), (.2, .24), (.11, .32), (.12, .4), (.3, .42), (.3, .55), (-.2, .55), (-.55, .5), (-.24, .42), (-.12, .4), (-.11, .32)], -.13, .13, None, .015)
    box("beam", .04, .4, .04, T(.05, 0, .57, rz=1.2), 0)
    box("iron", .09, .2, .09, T(.2, .06, .55, rz=1.2), .01)
    done("anvil", out, None, sink=0, dist=.4)
    reset(622)
    for k in range(3):
        a = k * math.tau / 3
        tube("iron", [(.3 * math.cos(a), .3 * math.sin(a), .3), (.42 * math.cos(a), .42 * math.sin(a), 0)], .045, 5)
    turned("iron", [(.12, .12), (.2, .36), (.42, .47), (.62, .42), (.72, .38), (.76, .45), (.8, .45), (.8, .38)], 10)
    turned("brew", [(.72, .37), (.76, .36)], 10, None, .008)
    for x, y, r in ((.1, .05, .07), (-.12, -.1, .09), (.05, -.2, .05)):
        ball("brew", r, T(x, y, .76), 0, (1, 1, .7))
    for x in (-1, 1):
        tube("iron", [(x * .43, -.08, .62), (x * .52, 0, .56), (x * .43, .08, .62)], .02, 4)
    tube("bone", [(.2, .1, .72), (.32, .22, 1.02)], .025, 5)
    done("cauldron", out, "brew", sink=0, dist=.5)
    reset(623)   # a hanging cage; something was in it
    n = 8
    for z, r in ((0, .4), (.04, .42)):
        turned("iron", [(z, r), (z + .03, r)], n)
    turned("iron", [(.5, .42), (.54, .42), (.54, .39), (.5, .39)], n)
    for k in range(n):
        a = k * math.tau / n
        c, s = math.cos(a), math.sin(a)
        tube("iron", [(.4 * c, .4 * s, .03), (.41 * c, .41 * s, .5), (.26 * c, .26 * s, .68), (.03 * c, .03 * s, .76)], .017, 4)
    skull(T(.05, -.12, .07, rz=.4, rx=.2), "bone", .24, True, 1)
    for k in range(4):
        tube("bone2", [(-.2 + k * .08, .1, .09), (.05 + k * .05, .22 - k * .1, .1)], .02, 4)
    done("cage", out, None, dist=.4)
    reset(624)   # a coil of chain, link by link
    for i in range(26):
        a = i * .52
        r = .42 - i * .009
        box("iron" if i % 2 else "rust", .13, .05 if i % 2 else .02, .02 if i % 2 else .05, T(r * math.cos(a) - .04, r * math.sin(a) + .02, .0 + .0022 * i, rz=a + R), .008)
    tube("iron", [(-.05, .1, .02), (.1, .0, .06), (.05, -.12, .02)], .02, 4)
    done("chain", out, None, dist=.15)
    reset(625)
    turned("canvas", [(0, .28), (.05, .3), (.07, .27), (.05, .2), (0, .2)], 12, None, .006)
    turned("string", [(.035, .25), (.08, .27), (.1, .24), (.08, .17), (.04, .18)], 12, T(.01, .01), .006)
    tube("string", [(.24, -.05, .06), (.3, -.2, .02), (.18, -.3, .02)], .025, 5)
    done("rope", out, None, dist=.2)
    reset(626)   # keys on a ring, hung from the origin
    tube("iron", [(0, -.02, .0), (0, -.1, .02), (0, -.1, -.1)], .025, 4)
    for i in range(10):
        a0, a1 = i * math.tau / 10, (i + 1) * math.tau / 10
        tube("iron", [(.2 * math.cos(a0), -.1, -.3 + .2 * math.sin(a0)), (.2 * math.cos(a1), -.1, -.3 + .2 * math.sin(a1))], .022, 4)
    for i in range(3):
        K = T((i - 1) * .13, -.1, -.48 + .02 * abs(i - 1), ry=(1 - i) * .25)
        tube("gold" if i == 1 else "rust", [(0, 0, 0), (0, 0, -.5)], .025, 5, K)
        for q in range(6):
            tube("gold" if i == 1 else "rust", [(.07 * math.cos(q * 1.05), 0, -.05 + .07 * math.sin(q * 1.05)), (.07 * math.cos(q * 1.05 + 1.05), 0, -.05 + .07 * math.sin(q * 1.05 + 1.05))], .018, 3, K)
        box("gold" if i == 1 else "rust", .12, .03, .1, K @ T(.06, 0, -.5), .005)
    done("keys", out, None, dist=.2)
    reset(627)   # a spade stuck in its own heap
    ball("dirt", .26, T(0, 0, 0), 1, (1, .9, .45), .03)
    tube("wood", [(.05, .02, .1), (.14, .06, .5)], .018, 5)
    box("wood", .12, .03, .03, T(.145, .065, .5, ry=.2), .005)
    prism("iron", [(-.06, 0), (0, -.06), (.06, 0), (.06, .13), (-.06, .13)], -.008, .008, T(.03, .01, .05, ry=.22), 0)
    done("spade", out, None, sink=0, dist=.2)
    reset(628)
    turned("gold", [(0, .045), (.01, .04), (.03, .012), (.09, .012), (.1, .02), (.13, .045), (.2, .05), (.2, .04), (.14, .035)], 8)
    for k in range(4):
        ball("cloth", .008, T(.049 * math.cos(k * R), .049 * math.sin(k * R), .165), 0)
    done("chalice", out, None, sink=0, dist=.1)
    reset(629)
    for i in range(16):
        a = i * 2.4
        q = .018 * math.sqrt(i)
        turned("gold", [(0, .022), (.007, .022)], 6, T(q * math.cos(a), q * math.sin(a), max(0, .035 - q * .55) + .004 * (i % 3), rx=rnd.uniform(-.4, .4), rz=i))
    done("coins", out, None, sink=0, dist=.06)


def cloth_paper(out):
    def flag(w, z0, z1, M, tail=.35, c="cloth"):
        """Hung cloth with folds: strips that wave in and out."""
        n = 6
        for i in range(n):
            x0, x1 = -w / 2 + w * i / n, -w / 2 + w * (i + 1) / n
            d0, d1 = .035 * math.sin(i * 1.9), .035 * math.sin((i + 1) * 1.9)
            e = lambda x: z0 + tail * (1 - abs(2 * x / w)) if tail > 0 else z0
            rings(c if i % 5 else "leather", [[Vector((x0, d0, z)), Vector((x1, d1, y)), Vector((x1, d1 + .02, y)), Vector((x0, d0 + .02, z))] for z, y in ((e(x0), e(x1)), (z1, z1))], M)
    reset(631)   # the great red banner, hung out from the wall on its bar
    M = T(0, -.52)
    tube("beam", [(-.72, 0, 3.6), (.72, 0, 3.6)], .05, 6, M)
    for x in (-1, 1):
        ball("gold", .08, M @ T(x * .72, 0, 3.6), 0)
        tube("iron", [(x * .5, 0, 3.6), (x * .5, .3, 3.68)], .025, 4, M)
    flag(1.3, .62, 3.55, M, .5)
    skull(M @ T(0, -.02, 1.95), "bone", .5, True, 1)
    for x in (-1, 1):
        tube("bone", [(x * .36, -.05, 1.62), (x * -.3, -.05, 1.95)], [.045, .03], 5, M)
    for z in (1.35, 2.72):
        box("gold", 1.2, .02, .05, M @ T(0, -.055, z), 0)
    done("banner_great", out, None, dist=.5)
    for i, (name, h, c) in enumerate((("banner_long", -1.5, "cloth"), ("banner_short", -1.18, "ink"))):   # swung from a side bracket, from x 0
        reset(632 + i)
        tube("iron", [(0, 0, .72), (1.55, 0, .72)], .03, 5)
        tube("iron", [(0, 0, .3), (.45, 0, .7)], .02, 4)
        ball("iron", .06, T(1.58, 0, .72), 0)
        F = T(.82, 0)
        flag(1.15, h, .7, F, .4 if i == 0 else -1, c)
        if i == 0:
            skull(F @ T(0, -.01, -.35), "bone", .42, False, 1)
        else:
            for a, b in (((0, .45), (0, -.45)), ((-.25, .12), (.25, .12))):
                tube("bone2", [(a[0], -.05, a[1]), (b[0], -.05, b[1])], .04, 4, F)
        done(name, out, None, dist=.4)
    reset(634)   # shelved books, for tables and floors
    books(-.52, .5, 0, .03, .29, .0, .2)
    done("books_row", out, None, sink=0, dist=.2)
    reset(635); books(-.1, .11, 0, .01, .28, 0, .2); done("books_few", out, None, sink=0, dist=.2)
    reset(636)
    for i in range(4):
        book(T(rnd.uniform(-.015, .015), 0, .052 * i, rz=rnd.uniform(-.4, .4)), ("leather", "ink", "cloth", "moss_stone")[i])
    done("books_pile", out, None, sink=0, dist=.15)
    reset(637)
    for i in range(3):
        book(T(0, 0, .052 * i, rz=rnd.uniform(-.5, .5)), ("ink", "leather", "beam")[i])
    candle(T(.03, 0, .156), .05, .02, True, False)
    done("books_candle", out, sink=0, dist=.15)
    reset(638)
    tube("page", [(-.11, 0, .025), (.11, 0, .025)], .022, 7)
    box("page", .2, .07, .004, T(0, -.04, .003), 0, .002)
    box("cloth", .02, .05, .05, T(0, 0, .002), .004)
    done("scroll", out, None, sink=0, dist=.08)


def clay_glass(out):
    reset(641)
    turned("rust", [(0, .14), (.03, .2), (.12, .26), (.18, .2), (.2, .23), (.2, .18)], 9)
    turned("void", [(.17, .17), (.175, .17)], 8)
    for x in (-1, 1):
        tube("rust", [(x * .22, 0, .17), (x * .28, 0, .12), (x * .24, 0, .07)], .018, 4)
    done("pot", out, None, sink=0, dist=.2)
    reset(642); vial(Matrix(), .66); done("vial", out, "brew", sink=0, dist=.1)
    reset(643)
    turned("rust", [(0, .05), (.02, .058), (.1, .05), (.17, .02), (.22, .018), (.23, .024)], 7)
    turned("wood", [(.23, .016), (.26, .014)], 5)
    box("page", .05, .012, .05, T(0, -.05, .05), 0)
    done("bottle", out, None, sink=0, dist=.1)
    reset(644)
    turned("stone2", [(0, .16), (.04, .2), (.2, .33), (.34, .33), (.44, .2), (.5, .24), (.52, .24), (.52, .18)], 9, None, .008)
    turned("void", [(.48, .17), (.485, .17)], 8)
    turned("rust", [(.24, .338), (.29, .338)], 9)
    done("jar", out, None, sink=0, dist=.3, moss=.2)
    reset(645)
    for k in range(9):
        a = k * .7
        q = .1 + .025 * k
        rings("stone2" if k % 3 else "rust", [[Vector((r * math.cos(b), r * math.sin(b), z)) for r, b in ((.13, 0), (.13, .9), (.105, .9), (.105, 0))] for z in (0, rnd.uniform(.07, .16))], T(q * math.cos(a) - .05, q * math.sin(a), .02, rz=k * 1.3, rx=rnd.uniform(-.7, .7)), 0, .008)
    turned("stone2", [(0, .1), (.03, .16), (.1, .2)], 8, T(.08, .05, 0), .012)
    done("shards", out, None, sink=0, dist=.15)
    reset(646)   # Kenney's altar stone: a block with a cloth and cut feet
    box("stone2", 1.06, .66, .08, T(), .02, .006)
    box("stone", .92, .54, .32, T(0, 0, .08), .015, .004)
    box("stone2", 1.06, .66, .09, T(0, 0, .4), .02, .006)
    for i in range(3):
        prism("inset", arch(.18, .24, .95, 3, .12), -.28, -.268, T((i - 1) * .28, 0), 0)
    skull(T(0, -.265, .16), "bone", .16, True, 1)
    box("cloth", .3, .68, .02, T(0, 0, .485), 0, .003)
    prism("cloth", [(-.15, .5), (.15, .5), (.15, .3), (0, .2), (-.15, .3)], -.35, -.335, None, 0)
    done("altar_stone", out, None, sink=0, dist=.4, moss=.3)


def stalls(out):
    reset(651)   # a wooden frame with nothing under it
    for x in (-1, 1):
        for y, h in ((-.42, 2.0), (.42, 2.45)):
            box("beam", .1, .1, h, T(x * .86, y), .01, .006)
    for y, z in ((-.42, 1.95), (.42, 2.4)):
        box("beam", 1.86, .09, .09, T(0, y, z), .01)
    for i in range(5):
        x = -.75 + i * .375
        rings("canvas" if i % 2 else "cloth", [[Vector((x - .19, y, z)), Vector((x + .19, y, z)), Vector((x + .19, y, z + .03)), Vector((x - .19, y, z + .03))] for y, z in ((.47, 2.55), (0, 2.26), (-.47, 2.04))], None, 0, .012)
    box("wood", 1.8, .6, .07, T(0, -.05, .8), .01, .006)
    for i in range(5):
        box("wood", .34, .05, .78, T(-.72 + i * .36, -.33), 0, .008)
    done("stall", out, None, sink=0)

    def wheel(x, y, r):
        for i in range(12):
            a0, a1 = i * math.tau / 12, (i + 1) * math.tau / 12
            rings("beam", [[Vector((x + q * math.cos(a), y + d, r + q * math.sin(a))) for q, d in ((r, -.04), (r, .04), (r * .82, .04), (r * .82, -.04))] for a in (a0, a1)])
        for i in range(4):
            a = i * math.pi / 4
            tube("wood", [(x - r * .85 * math.cos(a), y, r - r * .85 * math.sin(a)), (x + r * .85 * math.cos(a), y, r + r * .85 * math.sin(a))], .025, 4)
        turned("iron", [(-.07, .08), (.07, .08)], 7, T(x, y, r, rx=R))
    reset(652)   # the pedlar's cart: two wheels, a counter, a patched roof, shafts to the left
    for y in (-.5, .5):
        wheel(.1, y, .45)
    box("wood", 1.75, .82, .08, T(0, 0, .55), .01, .006)
    for x in (-1, 1):
        box("wood", .05, .82, .34, T(x * .86, 0, .62), .008, .006)
        for y in (-1, 1):
            box("beam", .07, .07, 1.7 + (.25 if y > 0 else 0), T(x * .84, y * .4, .6), .008)
    for y in (-1, 1):
        box("wood", 1.72, .05, .34, T(0, y * .4, .62), .008, .006)
        tube("beam", [(-.85, y * .32, .58), (-2.08, y * .28, .3)], .04, 5)
    for i in range(6):
        x = -.78 + i * .312
        rings("canvas" if i % 2 else "tile", [[Vector((x - .16, y, z)), Vector((x + .16, y, z)), Vector((x + .16, y, z + .03)), Vector((x - .16, y, z + .03))] for y, z in ((.5, 2.58), (0, 2.38), (-.52, 2.12))], None, 0, .012)
    for i in range(3):
        tube("string", [(-.5 + i * .5, -.45, 2.12), (-.5 + i * .5, -.45, 1.8)], .01, 3)
        (skull(T(-.5 + i * .5, -.45, 1.6), "bone", .2, False, 1) if i % 2 else vial(T(-.5 + i * .5, -.45, 1.62), 1.0))
    crate(T(-.4, .05, .63, rz=.2), .4)
    barrel(T(.4, .1, .63), .5)
    done("cart", out, "brew", sink=0)


def stones_logs(out):
    for i, (name, h) in enumerate((("rocks", .42), ("rocks_tall", .56))):
        reset(661 + i)
        for k in range(5):
            a = k * 1.3
            q = 0 if k == 0 else .24
            s = h * (.75 if k == 0 else rnd.uniform(.22, .4))
            ball("stone" if k % 2 else "stone2", s, T(q * math.cos(a), q * math.sin(a), 0, rz=k), 1, (.8, .8, 1.35 if i else 1.0), s * .16)
        done(name, out, None, moss=.7, sink=0, dist=.4)
    reset(663)   # a stump with roots and an axe left in it
    turned("beam", [(0, .24), (.08, .18), (.3, .15), (.32, .14)], 9, None, .012)
    turned("wood", [(.32, .13), (.325, .12)], 9)
    for k in range(6):
        a = k * 1.05
        tube("beam", [(.13 * math.cos(a), .13 * math.sin(a), .1), (.2 * math.cos(a), .2 * math.sin(a), .04), (.27 * math.cos(a), .27 * math.sin(a), 0)], [.05, .035, .012], 4)
    tube("wood", [(.03, 0, .34), (.17, -.04, .38)], .012, 4)
    done("stump", out, None, moss=.8, sink=0, dist=.3)
    reset(664)   # a dead trunk, snapped
    turned("beam", [(0, .27), (.1, .19), (.5, .15), (.95, .13), (1.1, .1), (1.28, .02)], 8, None, .02)
    for k in range(5):
        a = k * 1.26
        tube("beam", [(.16 * math.cos(a), .16 * math.sin(a), .12), (.32 * math.cos(a), .32 * math.sin(a), 0)], [.05, .012], 4)
    for a, z in ((.6, .7), (3.6, .9)):
        tube("beam", [(.1 * math.cos(a), .1 * math.sin(a), z), (.24 * math.cos(a), .24 * math.sin(a), z + .2), (.27 * math.cos(a), .2 * math.sin(a), z + .36)], [.05, .03, .008], 4)
    done("snag", out, None, moss=.7, sink=0, dist=.4)
    for i, name in enumerate(("cobbles_a", "cobbles_b", "cobbles_c", "cobbles_d")):   # two across, for the town's roads
        reset(665 + i)
        spots = []
        for _ in range(400):
            r = rnd.uniform(.11, .24)
            x, y = rnd.uniform(-.93 + r, .93 - r), rnd.uniform(-.93 + r, .93 - r)
            if all(math.hypot(x - a, y - b) > (r + c) * .93 for a, b, c in spots) and len(spots) < 20 - i * 2:
                spots.append((x, y, r))
        for x, y, r in spots:
            n = rnd.randint(5, 7)
            a0 = rnd.uniform(0, 6)
            pr = [(r * rnd.uniform(.85, 1.1)) for _ in range(n)]
            rings(rnd.choice(("stone", "stone2", "pale")), [[Vector((x + q * k * math.cos(a0 + j * math.tau / n), y + q * k * math.sin(a0 + j * math.tau / n), z)) for j, q in enumerate(pr)] for z, k in ((0, 1), (.06, .97), (.09, .78))])
        done(name, out, None, moss=.3, sink=0, dist=.2, grime=0)


ALL = (floors, walls_all, pillars, lights, bones, wood_things, furniture, iron_things, cloth_paper, clay_glass, stalls, stones_logs)
