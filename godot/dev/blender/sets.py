"""Each room's own set pieces, the bosses' lairs, the Tower, the Rift and the siege. One unit is one tile of the floor.
Fronts look to -y (the game's +z)."""
import math
from mathutils import Vector, Matrix
from kit import *
from town import barrel, crate, R, walls, stones, buttress, pinnacle, finial
from rooms import loop, turned, candle, flame, books, done as _done


def done(name, out, light=None, moss=.3, dist=.9, sink=0, **k):
    _done(name, out, light, moss=moss, dist=dist, sink=sink, **k)


def chain(p, q, n, r=.03, col="iron", sag=0.0):
    """Links from p to q, sagging in the middle."""
    p, q = Vector(p), Vector(q)
    for i in range(n):
        a = p.lerp(q, i / n) - Vector((0, 0, sag * math.sin(math.pi * i / n)))
        b = p.lerp(q, (i + 1) / n) - Vector((0, 0, sag * math.sin(math.pi * (i + 1) / n)))
        d = b - a
        M = Matrix.Translation(a) @ d.to_track_quat('Z', 'Y').to_matrix().to_4x4() @ Matrix.Rotation(R * (i % 2), 4, 'Z')
        box(col, r * 2.6, r * .9, d.length * 1.15, M, r * .3)


# ---------------------------------------------------------------- Rat Warren
def warren(out):
    def bank(seed):
        reset(seed)
        for x, z, s in ((-.55, .1, .75), (.5, .15, .8), (0, .75, .85), (-.45, 1.35, .6), (.45, 1.45, .62), (0, 2.0, .5)):
            ball("dirt", s, T(x, .15 + rnd.uniform(-.05, .1), z, rz=rnd.uniform(0, 6)), 2, (1.05, .75, .95), .06)
        for _ in range(11):
            a = rnd.uniform(-1, 1)
            z = rnd.uniform(.1, 2.1)
            ball(rnd.choice(("stone", "stone2", "stone2")), rnd.uniform(.1, .22), T(a * .8, -.42 + abs(a) * .22 + z * .1, z, rz=a * 9), 1, (1, .8, .8), .03)
        for i in range(5):
            x = rnd.uniform(-.7, .7)
            tube("beam", [(x, -.1, 2.3), (x + rnd.uniform(-.2, .2), -.55, 1.9), (x + rnd.uniform(-.3, .3), -.62, 1.3 - .1 * i)], [.05, .035, .008], 4)

    def burrow(x, z, r, eyes=True):
        M = T(x, -.62, z)
        for k in range(10):
            a = k * math.tau / 10
            ball("dirt" if k % 3 else "stone2", r * .34, M @ T(r * 1.05 * math.cos(a), .08, r * 1.05 * math.sin(a)), 1, (1, .9, 1), .02)
        turned("void", [(-.06, r * 1.0), (.25, r * .95)], 9, M @ T(rx=-R))
        if eyes:
            for e in (-1, 1):
                ball("eyes", r * .13, M @ T(e * r * .3, -.08, r * .12), 0, (1, .6, .8))
    bank(701); burrow(.05, .55, .32)
    done("earth_burrow", out, "eyes", gain=1.9)
    bank(702); burrow(-.4, .42, .22); burrow(.45, 1.2, .2)
    done("earth_burrows", out, "eyes", gain=1.9)
    bank(703)
    skull(T(.35, -.62, .8, rz=.3), "bone2", .38, False, 1)
    tube("bone2", [(-.5, -.58, .5), (-.42, -.62, .52), (-.1, -.64, .72), (-.02, -.6, .74)], [.05, .03, .03, .05], 5)
    done("earth_bank", out, gain=1.9)
    reset(704)   # pit props: two posts, a crossbeam, wedges, a rope of teeth
    for x in (-1, 1):
        tube("wood", [(x * .62, 0, 0), (x * .58, 0, 2.15)], [.1, .085], 6, None, .008)
        tube("wood", [(x * .56, 0, 1.6), (x * .22, 0, 2.12)], .05, 5)
        turned("string", [(1.98, .11), (2.08, .115)], 7, T(x * .58))
    box("wood", 1.65, .2, .19, T(0, 0, 2.13, ry=.02), .025, .012)
    box("beam", 1.3, .16, .1, T(.05, .02, 2.32), .015, .012)
    for i in range(7):
        x = -.42 + i * .14
        box("page", .04, .03, .1, T(x, -.13, 1.92 - .1 * math.sin((i + .5) / 7 * math.pi)), .005, .004, .3)
    tube("string", [(-.55, -.12, 2.05), (0, -.13, 1.95), (.55, -.12, 2.05)], .012, 3)
    done("pit_prop", out)
    reset(705)   # a nest of straw, with what the rats brought to it
    ball("thatch", .5, T(), 1, (1.1, .95, .36), .06)
    for i in range(26):
        a = rnd.uniform(0, 6.28)
        q = rnd.uniform(.1, .5)
        box("thatch" if i % 3 else "canvas", .025, .42, .02, T(q * math.cos(a), q * math.sin(a), .17 * (1.1 - q), rz=rnd.uniform(0, 3), rx=rnd.uniform(-.4, .4)), 0)
    ball("bone2", .07, T(.12, -.12, .2), 1)
    tube("bone", [(-.25, -.2, .15), (.0, -.28, .13)], .022, 5)
    ball("gold", .03, T(-.05, .1, .21), 0, (1, 1, .4))
    done("nest", out, dist=.4)


# ---------------------------------------------------------------- Sunken Crypt
def drowned(out):
    for i, (name, h) in enumerate((("drowned_column", 3.1), ("drowned_stump", 1.5))):
        reset(711 + i)
        box("stone2", .95, .95, .2, T(rz=.1), .04, .015)
        turned("stone", [(.2, .44), (.28, .45), (.36, .36)], 9)
        n = 5 if i == 0 else 2
        dz = (h - .36) / n
        for k in range(n):   # drums, each slipped a little on the one below
            turned("stone" if k % 2 else "stone2", [(.36 + dz * k, .33), (.36 + dz * (k + 1) - .03, .325)], 9, T(rnd.uniform(-.03, .03), rnd.uniform(-.03, .03), 0, rz=k * .3), .012)
        for k in range(5):
            a = k * 1.26
            box("stone2", .2, .22, rnd.uniform(.1, .4), T(.17 * math.cos(a), .17 * math.sin(a), h - .04, rz=a, rx=.15), .03, .02)
        for k in range(9):   # weed that hung on when the water went down
            a = rnd.uniform(-3, 0)
            z = rnd.uniform(.6, h * .85)
            tube("moss_stone", [(.33 * math.cos(a), .33 * math.sin(a), z), (.38 * math.cos(a + .1), .38 * math.sin(a + .1), z - .2), (.35 * math.cos(a), .35 * math.sin(a), z - rnd.uniform(.35, .6))], [.045, .035, .008], 3)
        turned("moss_stone", [(.42, .345), (.55, .35)], 9)
        for k in range(5):   # shells at the foot
            a = k * 1.3 - 2.8
            ball("bone2", .055, T(.44 * math.cos(a), .44 * math.sin(a), .23), 0, (1.2, 1, .6))
        done(name, out, moss=.6)
    reset(713)   # the Warden's gate: a barred arch in the drowned wall, chained shut
    for x in (-1, 1):
        walls(.5, .55, 2.75, T(x * 1.08, 0), .97, long=.4, course=.34)
        box("stone2", .62, .68, .2, T(x * 1.08, 0), .03, .01)
        box("stone2", .6, .66, .16, T(x * 1.08, 0, 2.72), .03, .01)
        skull(T(x * 1.08, -.3, 1.75), "bone2", .36, True, 1)
    for i in range(7):
        a0, a1 = math.pi * i / 7 + .02, math.pi * (i + 1) / 7 - .02
        prism("stone" if i % 2 else "stone2", [(q * math.cos(a), 2.86 + q * .62 * math.sin(a)) for q, a in ((.8, a0), (1.35, a0), (1.35, a1), (.8, a1))], -.3, .28, None, .025, .008)
    prism("void", [(-.85, 0), (.85, 0), (.85, 2.86)] + [(.82 * math.cos(math.pi * i / 6), 2.86 + .5 * math.sin(math.pi * i / 6)) for i in range(1, 6)] + [(-.85, 2.86)], .2, .26, None, 0)
    for i in range(7):
        x = -.72 + i * .24
        tube("iron", [(x, 0, 0), (x, 0, 2.86 + .5 * math.sqrt(1 - (x / .85) ** 2))], .035, 5)
        rings("iron", [loop(.06, 0, 4, x), loop(.005, -.0, 4, x)]) if False else None
    for z in (.5, 1.5, 2.5):
        box("iron", 1.66, .07, .08, T(0, -.02, z), .01)
    chain((-.8, -.1, 2.3), (.75, -.1, .8), 16, .035, sag=.12)
    chain((.8, -.12, 2.3), (-.75, -.12, .9), 16, .035, "rust", .15)
    box("rust", .3, .12, .34, T(0, -.17, 1.38), .03)
    tube("iron", [(-.09, -.17, 1.7), (-.08, -.17, 1.84), (.08, -.17, 1.84), (.09, -.17, 1.7)], .028, 5)
    box("void", .045, .02, .1, T(0, -.24, 1.48), 0)
    done("warden_gate", out, moss=.6)


# ---------------------------------------------------------------- Ashen Barrow
def barrow(out):
    reset(721)   # the mound: ash over earth, a door of three great stones, bones in the passage
    ball("dirt", 1.5, T(0, .3, -.15), 2, (1.02, .95, 1.2), .07)
    for s in range(16):
        a = rnd.uniform(-3.0, -.1) if s % 2 else rnd.uniform(0, 6)
        q = rnd.uniform(1.2, 1.5)
        ball("stone2" if s % 3 else "stone", rnd.uniform(.1, .24), T(q * math.cos(a), .3 + q * .92 * math.sin(a), rnd.uniform(0, .5), rz=s), 1, (1, 1, .75), .03)
    for x in (-1, 1):
        box("stone", .32, .5, 1.05, T(x * .5, -1.12, 0, ry=x * -.06), .05, .025, .86)
        box("stone2", .4, .3, .62, T(x * .95, -.98, 0, rz=x * .5, ry=x * .1), .05, .03, .7)
    box("stone2", 1.6, .62, .3, T(0, -1.12, 1.0, ry=.03), .06, .03, .94)
    box("void", .8, .1, 1.0, T(0, -.98, 0), 0)
    for i in range(3):
        a = math.pi * (.2 + .3 * i)
        tube("void", [(.0, -1.45, 1.13), (.09 * math.cos(a * 2), -1.45, 1.13 + .09 * math.sin(a * 2))], .015, 3)
    skull(T(.12, -1.05, 0, rz=.3), "bone2", .24, False, 1)
    for i in range(5):   # stubs of burnt stakes on its back
        a = -.4 + i * .5
        tube("soot", [(1.05 * math.cos(a), .4 + .8 * math.sin(a), .8), (1.1 * math.cos(a), .45 + .8 * math.sin(a), 1.7 + .2 * (i % 2))], [.05, .012], 5)
    done("barrow_mound", out, moss=.1, gain=1.8)
    for i in range(2):   # standing stones, one with its marks still hot
        reset(722 + i)
        h = 1.75 if i else 1.45
        rings("stone", [[Vector((x * w + o, y * d, z)) for x, y in ((-1, -.7), (.6, -1), (1, .5), (-.4, 1))] for z, w, d, o in ((0, .27, .2, 0), (h * .5, .25, .17, .02), (h * .85, .2, .14, .04), (h, .1, .08, .07))], None, .035, .012)
        for k in range(3 if i else 4):
            z = h * (.35 + .16 * k)
            for (x0, z0), (x1, z1) in ((((-.09, 0), (.09, .1)), ((.09, 0), (-.03, .07))), (((0, -.02), (0, .12)), ((0, .06), (.09, .11))))[k % 2]:
                tube("furnace" if i else "void", [(x0, -.215 + z * .02, z + z0), (x1, -.215 + z * .02, z + z1)], .016, 3)
        for k in range(4):
            box("stone2", .16, .14, .1, T(.36 * math.cos(k * 1.7), .3 * math.sin(k * 1.7), 0, rz=k), .02, .02)
        done("standing_stone" + ("_hot" if i else ""), out, "furnace" if i else None, moss=.3)
    reset(724)
    ball("soot", .5, T(), 1, (1.05, 1, .7), .05)
    ball("stone2", .4, T(.05, 0, .1), 1, (1, 1, .72), .05)
    for i in range(7):
        a = i * .9
        ball("furnace", .035, T(.36 * math.cos(a), .36 * math.sin(a) - .05, .2 + .05 * (i % 2)), 0)
    for i in range(4):
        tube("soot", [(rnd.uniform(-.3, .3), rnd.uniform(-.4, 0), .2), (rnd.uniform(-.5, .5), rnd.uniform(-.5, 0), .5)], [.035, .02], 5)
    tube("bone2", [(-.3, -.25, .25), (.05, -.42, .16)], .028, 5)
    done("ash_heap", out, "furnace", moss=0, dist=.4)
    reset(725)   # the Ember Knight's forge-altar
    walls(2.2, .95, .85, T(0, 0), 1, "stone2", long=.5, course=.28)
    box("stone", 2.42, 1.12, .13, T(0, 0, .85), .035, .012)
    prism("furnace", [(-.42, .12), (.42, .12), (.42, .4), (.25, .62), (-.25, .62), (-.42, .4)], -.53, -.5, None, 0)
    for i in range(5):
        box("iron", .05, .05, .56, T(-.32 + i * .16, -.55, .1), 0)
    box("iron", .95, .08, .07, T(0, -.55, .6), .01)
    for x in (-1, 1):
        for y in (-.35, .3):
            box("iron", .1, .1, .1, T(x * 1.12, y, .98), .02)
        prism("stone2", [(-.3, 0), (.3, 0), (.24, .7), (.24, 1.2), (-.24, 1.2), (-.24, .7)], .2, .52, T(x * .72, 0, .98), .04, .015)
        skull(T(x * .72, .12, 1.5), "bone2", .36, True, 1)
        for i in range(3):
            prism("soot", [(-.05, 0), (.05, 0), (.03, .35), (0, .5)], .18, .2, T(x * .72 - .16 + i * .16, 0, .98), 0)
    B = T(0, -.1, 1.0)   # the anvil horn and a blade left half made
    prism("steel", [(-.2, 0), (.2, 0), (.12, .1), (.14, .17), (.32, .19), (.32, .3), (-.3, .3), (-.52, .26), (-.2, .17), (-.12, .1)], -.12, .12, B, .012)
    box("furnace", .5, .07, .025, B @ T(.12, 0, .31), 0)
    box("steel", .5, .07, .025, B @ T(.6, 0, .31), 0)
    done("ember_forge", out, "furnace", moss=0)


# ---------------------------------------------------------------- Hollow Cathedral
def cathedral(out):
    reset(731)   # the great window, 2.2 wide and 4.5 high, its glass the colour of a wound
    o = arch(2.4, 2.9, .95, 7, .55)
    i_ = arch(1.95, 2.9, .95, 7, .75)
    f = prism("stone2", o, -.2, .15, None, .035, .008)
    cut(f, prism("inset", i_, -2, 2, None, 0, keep=False))
    prism("rose", arch(2.0, 2.9, .95, 7, .73), 0, .05, None, 0)
    for x in (-.33, .33):
        box("stone2", .085, .16, 2.5, T(x, -.04, .72), .015)
    for x in (-.66, 0, .66):   # a small arch over each light, a ring in the head
        for s in (-1, 1):
            tube("stone2", [(x + s * .33, -.04, 2.75), (x + s * .24, -.04, 3.02), (x, -.04, 3.24)], .04, 4)
    c = Vector((0, -.04, 3.72))
    for k in range(10):
        a0, a1 = k * math.tau / 10, (k + 1) * math.tau / 10
        tube("stone2", [c + Vector((.42 * math.cos(a0), 0, .42 * math.sin(a0))), c + Vector((.42 * math.cos(a1), 0, .42 * math.sin(a1)))], .045, 4)
        if k % 2 == 0:
            tube("stone2", [c + Vector((.12 * math.cos(a0), 0, .12 * math.sin(a0))), c + Vector((.42 * math.cos(a0), 0, .42 * math.sin(a0)))], .025, 4)
    skull(T(0, -.06, 3.58), "bone2", .27, False, 1)
    for x in (-.66, 0, .66):   # lead, and the older glass between it
        for z in (1.2, 1.7, 2.2, 2.65):
            box("iron", .58, .03, .025, T(x, -.02, z), 0)
        for k in range(4):
            z = .98 + k * .5
            for s in (-1, 1):
                prism(("ink", "gold", "moss_stone", "cloth")[(k + (s > 0) + int(x * 3)) % 4], [(x + s * .06, z), (x + s * .24, z + .1), (x + s * .24, z + .22), (x + s * .06, z + .18)], -.015, .0, None, 0)
    box("stone", 2.6, .5, .16, T(0, -.05, .45), .03, .01)
    for x in (-1, 1):
        skull(T(x * 1.05, -.24, .22), "stone", .26, False, 1)
    done("great_window", out, "rose", moss=.2, sink=None)
    reset(732)   # the high altar: steps, a cloth, a screen of niches with a cross above
    box("stone2", 2.0, 1.4, .16, T(0, -.1), .03, .01)
    box("stone", 1.75, 1.05, .16, T(0, -.05, .16), .03, .01)
    box("stone2", 1.35, .6, .62, T(0, 0, .32), .02, .006)
    for i in range(4):
        prism("inset", arch(.2, .62, .95, 3, .42), -.315, -.3, T(-.45 + i * .3, 0), 0)
        ball("pale", .06, T(-.45 + i * .3, -.32, .62), 0, (1, .5, 1.3))
    box("pale", 1.5, .74, .1, T(0, 0, .94), .02, .005)
    box("cloth", .62, .77, .02, T(0, 0, 1.035), 0, .003)
    prism("cloth", [(-.31, 1.05), (.31, 1.05), (.31, .72), (.2, .62), (0, .72), (-.2, .62), (-.31, .72)], -.395, -.38, None, 0, .004)
    for x in (-.62, 0, .62):
        prism("stone", [(x - .3, .9), (x + .3, .9), (x + .3, 1.75 + (.35 if x == 0 else 0)), (x, 2.15 + (.45 if x == 0 else 0)), (x - .3, 1.75 + (.35 if x == 0 else 0))], .26, .42, None, .02, .006)
        prism("inset", [(x + a, z + (.3 if x == 0 else 0) * (z > 1.2)) for a, z in arch(.34, 1.5, .95, 4, 1.12)], .24, .262, None, 0)
        skull(T(x, .2, 1.2 + (.15 if x == 0 else 0)), "bone", .3, True, 1)
    for x in (-.95, .95, -.31, .31):
        pinnacle(T(x, .34, 1.45), .42)
    M = T(0, .34, 2.55)
    box("gold", .07, .07, .62, M, .01)
    box("gold", .36, .07, .07, M @ T(0, 0, .36), .01)
    for i, x in enumerate((-.58, -.46, .47, .6)):
        candle(T(x, -.08 + .05 * (i % 2), 1.04), .16 + .07 * (i % 3), .032, True, True)
    box("leather", .3, .22, .05, T(0, -.12, 1.05, rx=.1), .008)
    box("page", .28, .2, .02, T(0, -.12, 1.1, rx=.1), 0)
    done("high_altar", out, "window", moss=.1, dist=.7)


# ---------------------------------------------------------------- Iron Orchard
def orchard(out):
    for i in range(2):   # trees of rusted iron: plated trunks, boughs of spikes, hooks and what hangs from them
        reset(741 + i)
        h = 3.0
        pts = [(0, 0, 0), (.05, .03, .7), (-.06, 0, 1.5), (.08, .04, 2.2), (.02, 0, h)]
        tube("rust", pts, [.2, .15, .12, .09, .02], 6, None, .012)
        for z, r in ((.35, .2), (.95, .165), (1.5, .14), (2.0, .12)):
            turned("iron", [(z, r), (z + .07, r)], 6, T(pts[1][0] * min(1, z), 0))
        for k in range(5):
            a = k * 1.26 + i
            tube("rust", [(.12 * math.cos(a), .12 * math.sin(a), .25), (.35 * math.cos(a), .35 * math.sin(a), .06), (.62 * math.cos(a), .62 * math.sin(a), 0)], [.07, .05, .012], 4)
        for k in range(8):
            a = k * 2.4 + i * .7
            z = 1.0 + k * .24
            ln = 1.15 - k * .08
            c, s = math.cos(a), math.sin(a)
            tip = (ln * c, ln * s, z + ln * .5)
            tube("rust", [(0, 0, z - .1), (ln * .45 * c, ln * .45 * s, z + .08), tip], [.055, .04, .012], 5, None, .008)
            for q in range(4):
                t = .35 + q * .17
                p = Vector((ln * t * c, ln * t * s, z + ln * t * .42))
                d = Vector((-s * (1 if q % 2 else -1), c * (1 if q % 2 else -1), .7)).normalized() * .16
                tube("iron", [p, p + d], [.02, .003], 3)
            if k % 2 == 0:
                p = Vector((ln * .75 * c, ln * .75 * s, z + ln * .33))
                g = rnd.uniform(.4, .75)
                chain(p, p - Vector((0, 0, g)), 6, .02)
                q = p - Vector((0, 0, g))
                if k % 4 == 0:
                    skull(T(q.x, q.y, q.z - .24), "bone2", .22, k == 0, 1)
                else:
                    tube("iron", [q, q + Vector((.06, 0, -.08)), q + Vector((0, 0, -.16)), q + Vector((-.06, 0, -.09))], .016, 4)
        done("iron_tree" + ("_b" if i else ""), out, moss=.1)
    reset(743)   # a fence of spears, two long
    for i in range(7):
        x = -.86 + i * .287
        h = 1.35 + (.12 if i % 2 else 0)
        tube("iron", [(x, 0, 0), (x + rnd.uniform(-.02, .02), rnd.uniform(-.03, .03), h)], .024, 5)
        prism("steel" if i % 3 else "rust", [(x - .055, h), (x, h - .05), (x + .055, h), (x, h + .26)], -.012, .012, None, .004)
    for z in (.32, 1.02):
        box("iron", 2.0, .05, .05, T(0, .02, z), .008)
    skull(T(-.29, -.02, 1.5), "bone", .27, False, 1)
    box("leather", .16, .02, .4, T(.55, -.035, .68, ry=.1), 0, .015)
    done("spear_fence", out, moss=.15, dist=.5)


# ---------------------------------------------------------------- Throne of Ash
def throne(out):
    reset(751)
    for i, (w, d) in enumerate(((2.9, 2.1), (2.35, 1.75), (1.85, 1.4))):
        for k in range(3):
            box("stone" if (i + k) % 2 else "stone2", w / 3 - .012, d, .2, T(-w / 3 + k * w / 3, .1 * i, .2 * i), .025, .008)
    box("cloth", .72, .02, .56, T(0, -.62, .04), 0)
    for y, z in ((-1.0, .205), (-.75, .405), (-.35, .61)):
        box("cloth", .72, .42, .012, T(0, y + .1, z), 0, .003)
    S = T(0, .25, .6)
    box("black", 1.15, .95, .5, S, .04, .01)
    box("cloth", .82, .8, .08, S @ T(0, -.06, .5), .03, .008)
    prism("black", [(-.58, 0), (.58, 0), (.62, 1.7), (.4, 2.0), (.3, 2.45), (0, 2.15), (-.3, 2.45), (-.4, 2.0), (-.62, 1.7)], .3, .52, S, .035, .01)
    prism("cloth", arch(.72, 1.2, .95, 4, .6), .26, .31, S, 0)
    for x in (-1, 1):
        for i in range(5):   # blades fanned behind it
            a = x * (.28 + i * .2)
            box("steel" if i % 2 else "iron", .1, .025, 1.0 - i * .07, S @ T(x * .42, .46, 1.35, ry=a), 0, 0, .25)
        box("black", .2, .95, .12, S @ T(x * .58, -.02, .82), .03)
        box("black", .17, .17, .85, S @ T(x * .58, -.42, 0), .025)
        skull(S @ T(x * .58, -.5, .9), "bone", .3, True, 1)
        turned("gold", [(1.68, .07), (1.75, .09), (2.02, .01)], 6, S @ T(x * .56, .41))
    skull(S @ T(0, .26, 1.72), "bone", .52, True, 2)
    for k in range(5):
        a = -.9 + k * .45
        prism("gold", [(-.055, 0), (.055, 0), (0, .24 if k % 2 == 0 else .17)], -.015, .015, S @ T(.2 * math.sin(a), .25 - .2 * math.cos(a), 2.17, rz=a, rx=.1), 0)
    turned("gold", [(2.12, .215), (2.19, .22)], 9, S @ T(0, .25))
    for x in (-1.12, 1.12):
        for i in range(3):
            skull(T(x + rnd.uniform(-.1, .1), -.72 + i * .3, .2 + (.2 if i == 2 else 0), rz=rnd.uniform(-.6, .6)), "bone2", .24, i % 2 == 0, 1)
    done("throne", out, moss=0, dist=.8)
    reset(752)   # a drift of gold: coins, a cup, a crown, a sword through it
    ball("gold", .5, T(), 2, (1.1, 1, .55), .035)
    for i in range(34):
        a = i * 2.4
        q = .1 + .5 * math.sqrt(i / 34)
        turned("gold", [(0, .05), (.014, .05)], 6, T(q * math.cos(a) * 1.15, q * math.sin(a), max(0.0, .28 * (1 - (q / .5) ** 2)), rx=rnd.uniform(-.5, .5), ry=rnd.uniform(-.4, .4)))
    turned("gold", [(0, .07), (.02, .02), (.1, .02), (.13, .07), (.22, .08), (.22, .06)], 8, T(.3, -.28, .1, ry=.5))
    box("steel", .07, .02, .65, T(-.12, .02, .2, ry=-.25), 0)
    box("gold", .26, .05, .05, T(-.28, .02, .82, ry=-.25), .01)
    tube("leather", [(-.29, .02, .86), (-.33, .02, 1.02)], .025, 5)
    for i, c in enumerate(("cloth", "moss_stone", "cloth")):
        ball(c, .04, T(-.2 + i * .22, -.36, .13), 0)
    done("gold_heap", out, moss=0, dist=.3)


# ---------------------------------------------------------------- Vane Abbey
def abbey(out):
    reset(761)   # a case of books, 1.8 wide and 2.8 high, buttressed like a chapel
    w, h = 1.8, 2.5
    box("soot", w - .1, .08, h, T(0, .2, .1), 0)
    for x in (-w / 2, 0, w / 2):
        box("beam", .11, .5, h + .1, T(x, 0), .015, .005)
        box("beam", .16, .56, .14, T(x, 0), .015)
        rings("beam", [loop(.085, h + .1, 4, x, -.2, None, .78), loop(.01, h + .38, 4, x, -.2, None, .78)])
    for i in range(6):
        z = .12 + i * .47
        box("wood", w - .1, .46, .05, T(0, .0, z), 0, .004)
        if i < 5:
            for x0, x1 in ((-w / 2 + .07, -.07), (.07, w / 2 - .07)):
                if (i, x0 > 0) == (2, True):
                    skull(T(.3, -.05, z + .05), "bone", .3, True, 1)
                    books(.5, x1, z + .05, 0, .36, .1, .28)
                else:
                    books(x0, x1, z + .05, 0, .4, .1, .28)
    for x in (-w / 4, w / 4):
        prism("beam", [(-.42, h), (.42, h), (.42, h + .1), (0, h + .42), (-.42, h + .1)], -.24, -.14, T(x), .015)
        prism("soot", arch(.3, h + .1, .95, 3, h + .02), -.25, -.235, T(x), 0)
    for i in range(3):
        candle(T(-.7 + i * .18, -.1, h + .1), .1 + .04 * i, .03, False)
    done("great_bookcase", out, moss=0, dist=.5)
    reset(762)   # the ink well's kerb: a broken oval of cut stones with quills and spilt pages
    for k in range(15):
        a = k * math.tau / 15
        box("stone2" if k % 3 else "stone", .5, .22, .15 + .05 * (k % 2), T(1.32 * math.cos(a), .86 * math.sin(a), 0, rz=math.atan2(.86 * math.cos(a), -1.32 * math.sin(a))), .03, .015)
    for i in range(6):
        a = i * 1.1 + .4
        box("page", .2, .27, .006, T(1.55 * math.cos(a), 1.08 * math.sin(a), .01, rz=a * 2, rx=.05), 0, .004)
    for a in (.6, 2.4, 4.4):
        tube("page", [(1.3 * math.cos(a), .85 * math.sin(a), .18), (1.38 * math.cos(a), .9 * math.sin(a), .5)], [.008, .028], 3)
    done("ink_kerb", out, moss=.1, dist=.4)


# ---------------------------------------------------------------- the Hell Tower, the Rift
def beyond(out):
    for i in range(2):   # spires of black glass, fire in the seams
        reset(771 + i)
        h = 4.0
        for k, (x, y, s) in enumerate(((0, 0, 1), (.32, .1, .55), (-.3, .14, .42), (.1, -.3, .3))):
            a0 = rnd.uniform(0, 1)
            rows = [[Vector((x + s * .5 * w * (1 + .18 * math.sin(j * 2.1 + k)) * math.cos(a0 + j * math.tau / 5) + o, y + s * .5 * w * math.sin(a0 + j * math.tau / 5), z * s * h)) for j in range(5)] for z, w, o in ((0, .95, 0), (.3, .8, .02), (.62, .5, .06 * (1 if i else -1)), (1, .03, .16 * (1 if i else -1)))]
            rings("black", rows, None, .02, .02)
        for k in range(3):
            a = -2.4 + k * .8
            z0 = .15 + .3 * k
            tube("furnace", [(.49 * math.cos(a), .49 * math.sin(a), z0), (.45 * math.cos(a + .12), .45 * math.sin(a + .12), z0 + .5), (.41 * math.cos(a - .05), .41 * math.sin(a - .05), z0 + .95)], [.05, .035, .01], 4)
        for k in range(6):
            a = k * 1.1
            ball("black", .14, T(.62 * math.cos(a), .55 * math.sin(a), .03, rz=k), 0, (1.2, 1, .8), .04)
        done("hell_spire" + ("_b" if i else ""), out, "furnace", moss=0, dist=.8, gain=2.6)
    reset(773)   # a pedestal of the same stone, horned, a bowl of fire chained to it
    box("black", .72, .72, .14, T(), .03, .012)
    box("black", .52, .52, .5, T(0, 0, .14), .04, .015, .85)
    turned("iron", [(.62, .14), (.72, .34), (.84, .38), (.84, .3)], 8)
    turned("furnace", [(.78, .31), (.82, .3)], 8)
    for k in range(4):
        a = k * R + R / 2
        c, s = math.cos(a), math.sin(a)
        tube("bone2", [(.26 * c, .26 * s, .5), (.46 * c, .46 * s, .72), (.44 * c, .44 * s, 1.08)], [.05, .04, .006], 5)
        chain((.36 * c, .36 * s, .8), (.4 * c, .4 * s, .1), 5, .018)
    for k in range(4):
        ball("furnace", .13, T(.11 * math.cos(k * 1.6), .11 * math.sin(k * 1.6), .92 + .07 * (k % 2)), 0, (1, 1, 1.7), .02)
    skull(T(0, -.24, .22), "bone", .26, True, 1)
    done("hell_brazier", out, "furnace", moss=0, dist=.5)
    reset(774)   # a fire bowl on three legs, for the walls and the camp
    for k in range(3):
        a = k * math.tau / 3 + .5
        tube("iron", [(.27 * math.cos(a), .27 * math.sin(a), 0), (.1 * math.cos(a), .1 * math.sin(a), .5), (.22 * math.cos(a), .22 * math.sin(a), .95)], .025, 4)
    turned("iron", [(.68, .1), (.76, .26), (.88, .31), (.88, .25)], 8)
    turned("rust", [(.8, .3), (.83, .315)], 8)
    for k in range(6):
        ball("soot", .07, T(.17 * math.cos(k * 1.05), .17 * math.sin(k * 1.05), .87), 0)
    for k in range(4):
        ball("window", .11, T(.08 * math.cos(k * 1.6), .08 * math.sin(k * 1.6), .95 + .09 * (k % 2)), 0, (1, 1, 1.8), .02)
    done("fire_bowl", out, "window", moss=0, dist=.4)
    for i in range(3):   # what floats in the Rift: broken floor with its paving still on it, some with crystal
        reset(775 + i)
        w = (1.25, .9, .6)[i]
        rings("stone2", [[Vector((w * .5 * q * (1 + .15 * math.sin(k * 2 + i)) * math.cos(k * math.tau / 7), w * .42 * q * math.sin(k * math.tau / 7), z * w)) for k in range(7)] for z, q in ((-.62, .08), (-.35, .5), (-.12, .85), (0, 1))], None, 0, .03)
        for k in range((5, 3, 1)[i]):
            a = k * 1.5
            box("stone", .36, .28, .07, T(.27 * w * math.cos(a), .22 * w * math.sin(a), 0, rz=rnd.uniform(-.2, .2)), .02, .01)
        if i != 1:
            for k in range(4):
                a = k * 1.7
                M = T(.12 * math.cos(a), .1 * math.sin(a), .04, ry=.4 * math.cos(a), rx=-.4 * math.sin(a))
                hh = .28 + .14 * (k % 3)
                turned("rift", [(0, .05), (hh * .75, .055), (hh, .004)], 5, M)
        else:
            box("stone", .22, .2, .5, T(-.1, .08, .05, ry=.08), .03, .015)
        done("rift_isle" + ("", "_b", "_c")[i], out, "rift" if i != 1 else None, moss=.5, dist=.5, sink=None)
    reset(778)
    for k, (x, y, h, t) in enumerate(((0, 0, 1.35, .08), (.2, .05, .8, .35), (-.18, .1, .65, -.4), (.05, -.18, .45, .1))):
        turned("rift", [(0, .1 * (1 - k * .15)), (h * .8, .11 * (1 - k * .15)), (h, .005)], 5, T(x, y, 0, ry=t, rz=k))
    for k in range(6):
        box("stone2", .22, .18, .14, T(.3 * math.cos(k * 1.05), .28 * math.sin(k * 1.05), 0, rz=k), .03, .02)
    done("rift_shard", out, "rift", moss=.2, dist=.4)
    reset(779)   # the bosses' dais: two rings of cut stone, the runes laid over it by the game
    n = 14
    for k in range(n):
        a0, a1 = k * math.tau / n + .015, (k + 1) * math.tau / n - .015
        rings("stone2" if k % 2 else "stone", [[Vector((q * math.cos(a), q * math.sin(a), z)) for q, a in ((.86, a0), (1.16, a0), (1.16, a1), (.86, a1))] for z in (-.03, .032)], None, .012, .002)
    turned("inset", [(-.03, .86), (.02, .86)], 28)
    turned("stone2", [(.02, .48), (.034, .47)], 12)
    done("lair_dais", out, moss=0, dist=.2, sink=None, grime=0)


# ---------------------------------------------------------------- the siege, inside the walls and out
def siege(out):
    reset(781)   # the gatehouse: two towers, a portcullis down, a barred door behind it
    for x in (-1, 1):
        walls(1.15, 1.35, 3.3, T(x * 1.6, 0), .97, long=.6, course=.42)
        box("stone2", 1.35, 1.55, .3, T(x * 1.6, 0), .04, .015)
        box("stone2", 1.3, 1.5, .22, T(x * 1.6, 0, 3.3), .04, .01)
        for a in (-1, 1):
            for b in (-1, 1):
                box("stone", .4, .45, .42, T(x * 1.6 + a * .42, b * .5, 3.5), .035, .015)
        prism("void", arch(.16, 2.5, .95, 2, 1.9), -.69, -.66, T(x * 1.6), 0)
        tube("beam", [(x * 1.05, -.7, 1.85), (x * 1.05, -.95, 2.2)], .035, 5)
        ball("window", .1, T(x * 1.05, -.98, 2.32), 0, (1, 1, 1.7))
    walls(2.1, 1.0, .75, T(0, 0, 2.45), 1, long=.6, course=.38, sides=(0,))
    for i in range(3):
        box("stone", .42, .9, .38, T(-.66 + i * .66, 0, 3.2), .035, .015)
    for i in range(6):
        box("wood", .33, .12, 2.45, T(-.83 + i * .332, .3, 0), .01, .01)
    for z in (.5, 1.5):
        box("beam", 2.05, .14, .22, T(0, .2, z), .015, .01)
    for i in range(6):
        x = -.82 + i * .328
        box("iron", .07, .07, 2.45, T(x, -.25, .02), 0)
        prism("iron", [(x - .06, .14), (x + .06, .14), (x, 0)], -.28, -.22, None, 0)
    for z in (.4, .95, 1.5, 2.05):
        box("iron", 2.0, .05, .08, T(0, -.28, z), 0)
    skull(T(0, -.5, 2.62), "bone", .5, True, 1)
    done("gatehouse", out, "window", moss=.5)
    reset(782)   # a barricade of crossed stakes on a pole
    tube("wood", [(-.85, 0, .52), (.85, 0, .5)], .06, 6, None, .008)
    for i in range(6):
        x = -.72 + i * .29
        for s in (-1, 1):
            a, b = Vector((x, s * -.42, 0)), Vector((x + .02, s * .34, 1.0 + rnd.uniform(-.06, .06)))
            tube("beam" if (i + s) % 2 else "wood", [a, a.lerp(b, .85), b], [.045, .04, .004], 5)
        turned("string", [(-.03, .075), (.03, .075)], 6, T(x, 0, .51, ry=R))
    box("cloth", .3, .015, .34, T(.3, -.24, .55, rx=.35), 0, .02)
    done("barricade", out, moss=.1, dist=.5)
    reset(783)   # spent arrows standing in the ground
    for i in range(3):
        M = T(-.16 + i * .16, .05 * (i % 2), -.03, rx=.5 - .3 * i, ry=.25 * (i - 1))
        tube("wood", [(0, 0, 0), (0, 0, .55)], .01, 3, M)
        for q in (0, 1):
            box("page", .075, .004, .12, M @ T(0, 0, .42, rz=q * R), 0)
    done("arrows", out, moss=0, dist=.2)
    reset(784)   # the besiegers' tent: patched canvas on a ridge pole, guyed out, a lamp inside
    L, w, h = 1.5, 1.1, 1.35
    n = 4
    for s in (-1, 1):
        for i in range(n):
            y0, y1 = -L / 2 + L * i / n, -L / 2 + L * (i + 1) / n
            g = lambda y: h - .1 * math.sin((y / L + .5) * math.pi)
            sag = .07
            rows = [[Vector((s * w * t + s * -sag * math.sin(t * math.pi), y, g(y) * (1 - t))) for y in (y0, y1)] for t in (0, .35, .7, 1)]
            for a, b in zip(rows, rows[1:]):
                rings("canvas" if (i + (s > 0)) % 3 else "plaster", [[a[0], a[1], a[1] + Vector((s * -.02, 0, -.02)), a[0] + Vector((s * -.02, 0, -.02))], [b[0], b[1], b[1] + Vector((s * -.02, 0, -.02)), b[0] + Vector((s * -.02, 0, -.02))]])
    prism("canvas", [(-w * .97, 0), (w * .97, 0), (0, h - .03)], L / 2 - .05, L / 2 - .02, None, 0)
    for s in (-1, 1):   # flaps turned back from the mouth
        prism("canvas" if s > 0 else "plaster", [(s * w * .97, 0), (s * w * .45, 0), (s * .1, h - .22), (0, h - .03)], -L / 2 + .02, -L / 2 + .05, None, 0)
    prism("window", [(-.36, .02), (.36, .02), (.05, h - .38), (-.05, h - .38)], L / 2 - .3, L / 2 - .28, None, 0)
    tube("beam", [(0, -L / 2 - .15, h - .02), (0, L / 2 + .1, h - .02)], .03, 5)
    for y in (-1, 1):
        tube("beam", [(0, y * L * .5, 0), (0, y * L * .5, h + .16)], .035, 5)
        for s in (-1, 1):
            tube("string", [(0, y * L * .5, h), (s * .9, y * (L * .5 + .5), 0)], .008, 3)
            tube("beam", [(s * .9, y * (L * .5 + .5), 0), (s * .93, y * (L * .5 + .53), .14)], .022, 4)
    prism("cloth", [(0, h + .14), (.34, h + .06), (0, h - .02)], -L / 2 - .02, -L / 2, None, 0)
    box("leather", .5, .4, .02, T(.5, .0, .64, ry=.88), 0, .01)
    done("tent", out, "window", moss=0, dist=.7)
    reset(785)   # a catapult, wound and loaded
    for x in (-1, 1):
        box("wood", .13, 1.9, .16, T(x * .4, 0, .2), .015, .008)
        tube("wood", [(x * .4, -.55, .3), (x * .4, 0, 1.25)], .055, 5)
        tube("wood", [(x * .4, .55, .3), (x * .4, 0, 1.25)], .055, 5)
        for y in (-.65, .65):
            M = T(x * .56, y, .26, ry=R)
            turned("beam", [(-.05, .25), (.05, .25)], 10, M)
            turned("iron", [(-.07, .07), (.08, .07)], 6, M)
            turned("iron", [(-.03, .265), (.03, .265)], 10, M)
    for y in (-.85, 0, .85):
        box("beam", .95, .14, .13, T(0, y, .22), .01, .006)
    box("beam", 1.0, .16, .16, T(0, 0, 1.2), .02)
    box("canvas", .62, .17, .12, T(0, -.09, 1.22), .04)
    turned("string", [(-.3, .13), (.3, .13)], 8, T(0, 0, .52, ry=R))
    tube("wood", [(0, .02, .5), (0, .8, .85), (0, 1.25, 1.02)], [.075, .06, .05], 6)
    turned("iron", [(0, .08), (.05, .2), (.12, .22), (.12, .17)], 8, T(0, 1.3, 1.0))
    ball("stone2", .16, T(0, 1.3, 1.18), 1, (1, 1, .95), .02)
    tube("string", [(0, 1.0, .92), (0, .9, .35)], .02, 4)
    for i in range(3):
        ball("stone2", .14, T(.75, -.3 + i * .27, .12), 1, (1, 1, .9), .02)
    done("catapult", out, moss=.1, dist=.7)
    reset(786)   # a sharpened bone set in the ground, and its bigger brother
    tube("bone", [(0, 0, -.05), (.02, 0, .35), (-.02, .02, .7), (.05, .04, 1.0)], [.06, .05, .035, .003], 6, None, .004)
    tube("bone2", [(.11, .03, -.05), (.12, .03, .3), (.17, .05, .62)], [.045, .035, .003], 5)
    ball("dirt", .15, T(.04, 0, 0), 1, (1.2, 1, .4), .02)
    done("bone_stake", out, moss=0, dist=.3)
    reset(787)   # a shrouded body on a trestle
    for y in (-.62, .62):
        for x in (-1, 1):
            tube("beam", [(x * .26, y, 0), (x * .12, y, .5)], .035, 4)
        box("beam", .5, .07, .07, T(0, y, .47), .01)
    for i in range(3):
        box("wood", .17, 1.7, .05, T(-.18 + i * .18, 0, .54), .005, .006)
    rings("canvas", [[Vector((w * math.cos(k * math.tau / 7), y, .62 + max(-.03, q * (.7 + math.sin(k * math.tau / 7))))) for k in range(7)] for y, w, q in ((-.82, .08, .06), (-.72, .13, .1), (-.55, .1, .07), (-.42, .22, .12), (0, .2, .11), (.45, .13, .08), (.7, .1, .1), (.8, .05, .05))])
    for y, w in ((-.52, .13), (-.15, .22), (.2, .19), (.52, .14)):
        box("leather", w * 2.1, .035, .19, T(0, y, .59), .02)
    for x in (-1, 1):
        box("canvas", .04, 1.2, .26, T(x * .27, 0, .3), 0, .02)
    done("bier", out, moss=0, dist=.4)
    reset(788)
    for k in range(4):   # a caltrop
        d = [Vector((0, 0, 1)), Vector((.94, 0, -.33)), Vector((-.47, .82, -.33)), Vector((-.47, -.82, -.33))][k] * .5
        tube("iron", [Vector((0, 0, .17)), d + Vector((0, 0, .17))], [.05, .004], 4)
    done("caltrop", out, moss=0, dist=.2)


# ---------------------------------------------------------------- the yard
def yard(out):
    reset(791)   # the camp fire's ring: hearth stones, charred logs, coals (the game sets the flames on it)
    for k in range(11):
        a = k * math.tau / 11
        q = .52 + .03 * (k % 2)
        ball("stone" if k % 3 else "stone2", .13, T(q * math.cos(a), q * math.sin(a), .04, rz=a), 1, (.8, 1.1, .8), .03)
    turned("soot", [(-.02, .46), (.025, .44), (.05, .2)], 9)
    for k in range(4):
        a = k * R + .4
        tube("beam", [(.44 * math.cos(a), .44 * math.sin(a), .05), (.05 * math.cos(a), .05 * math.sin(a), .24)], [.07, .055], 6, None, .012)
        tube("soot", [(.2 * math.cos(a), .2 * math.sin(a), .16), (-.02 * math.cos(a), -.02 * math.sin(a), .28)], [.066, .05], 6)
    for k in range(9):
        a = k * 2.4
        q = .09 + .025 * k
        ball("furnace", .045, T(q * math.cos(a), q * math.sin(a), .055), 0, (1, 1, .7), .01)
    done("fire_ring", out, "furnace", moss=0, dist=.3, gain=1.6)
    reset(792)   # a grave dug and waiting: the hole shored with planks, earth heaped, a spade, a lantern's worth of roots
    box("void", .7, 1.25, .03, T(0, 0, .0), 0)
    for x in (-1, 1):
        box("wood", .05, 1.36, .09, T(x * .38, 0, 0), .008, .01)
        for i in range(6):
            y = -.6 + i * .24
            ball("dirt", rnd.uniform(.17, .26), T(x * rnd.uniform(.56, .66), y, .02, rz=i), 1, (1, 1.1, .8), .05)
    for y in (-1, 1):
        box("wood", .8, .05, .09, T(0, y * .66, 0), .008, .01)
    for i in range(4):
        ball("dirt", .24, T(-.36 + i * .24, .88, .05, rz=i), 1, (1, 1, .9), .05)
    for i in range(9):
        a = i * 2.1
        ball("stone2", .05, T(.75 * math.cos(a), .85 * math.sin(a), .02), 0)
    skull(T(.62, -.1, .16, rz=-.5), "bone2", .2, False, 1)
    M = T(-.66, .2, .1, rx=-.18, ry=.2)
    tube("wood", [(0, 0, 0), (0, 0, .85)], .022, 5, M)
    box("wood", .2, .04, .04, M @ T(0, 0, .85), .01)
    prism("iron", [(-.09, .08), (.09, .08), (.08, -.14), (0, -.22), (-.08, -.14)], -.012, .012, M, .004)
    done("open_grave", out, gain=1.9, dist=.4)


ALL = (yard, warren, drowned, barrow, cathedral, orchard, throne, abbey, beyond, siege)
