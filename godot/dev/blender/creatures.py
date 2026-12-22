"""Creatures with rigs and clips of their own: hounds, rats, beetles, spiders, winged things, the Hunger.
Every bone stands upright at rest, so a pose is written in the world's turns: rx nods forward (a leg: back), ry rolls,
rz turns. Fronts look to -y; sizes are a man's (2.05 high, like bodies.py)."""
import math
import bpy
from mathutils import Vector, Matrix, Euler
from kit import *
import bodies
from bodies import on, _chain

TAU = math.tau
sin, cos = math.sin, math.cos


def skeleton(bones):
    """bones: name -> (parent or None, where it starts)."""
    a = bpy.data.armatures.new("Rig")
    arm = bpy.data.objects.new("Rig", a)
    bpy.context.scene.collection.objects.link(arm)
    bpy.context.view_layer.objects.active = arm
    bpy.ops.object.mode_set(mode='EDIT')
    for n, (p, at) in bones.items():
        b = a.edit_bones.new(n)
        b.head = Vector(at)
        b.tail = b.head + Vector((0, 0, .1))
        b.roll = 0
        if p:
            b.parent = a.edit_bones[p]
    bpy.ops.object.mode_set(mode='OBJECT')
    return arm


def clip(arm, name, length, f, n=12):
    """f(t from 0 to 1) -> {bone: (rx, ry, rz[, dx, dy, dz[, sx, sy, sz]])}, keyed n times over `length` seconds."""
    act = bpy.data.actions.new(name)
    arm.animation_data_create()
    arm.animation_data.action = act
    for pb in arm.pose.bones:
        pb.rotation_mode = 'QUATERNION'
        pb.matrix_basis = Matrix()
    B = Matrix(((1, 0, 0), (0, 0, 1), (0, -1, 0)))   # the world's axes in a standing bone's
    for i in range(n + 1):
        pose = f(i / n)
        fr = 1 + i / n * length * 24
        for pb in arm.pose.bones:
            p = tuple(pose.get(pb.name, (0, 0, 0)))
            p = p + (0, 0, 0, 0, 0, 0, 1, 1, 1)[len(p):]
            R = Euler(p[:3], 'XYZ').to_matrix()
            pb.rotation_quaternion = (B @ R @ B.transposed()).to_quaternion()
            pb.location = B @ Vector(p[3:6])
            pb.scale = (p[6], p[8], p[7])
            pb.keyframe_insert("rotation_quaternion", frame=fr)
            pb.keyframe_insert("location", frame=fr)
            if any(x != 1 for x in p[6:]) or name in SCALED:
                pb.keyframe_insert("scale", frame=fr)
    tr = arm.animation_data.nla_tracks.new()
    tr.name = name
    st = tr.strips.new(name, 1, act)
    st.name = name
    tr.mute = True
    arm.animation_data.action = None


SCALED = set()


def ease(t, a, b):
    """0 before a, 1 after b, smooth between."""
    t = max(0, min(1, (t - a) / (b - a)))
    return t * t * (3 - 2 * t)


def bump(t, a, m, b):
    return ease(t, a, m) * (1 - ease(t, m, b))


def loft(col, rows, n=10, M=None, jit=.006):
    """A body along y from (y, z, half width, half height) rows."""
    return rings(col, [[Vector((r[2] * cos(i * TAU / n), r[0], r[1] + r[3] * sin(i * TAU / n))) for i in range(n)] for r in rows], M, 0, jit)


def creature(name, out, seed, bones, make, clips, **k):
    reset(seed)
    bodies._mark[0] = 0
    bodies.shape[0] = lambda b, p: p
    arm = skeleton(bones)
    make()
    assert bodies._mark[0] == len(parts), "parts of %s without a bone" % name

    def bind(o):
        o.parent = arm
        o.modifiers.new("Armature", 'ARMATURE').object = arm
        clips(arm)
    finish(name, out + "/" + name + ".glb", **{**dict(moss=0, grime=.3, dist=.3, shade=.65, scars=.18, rig=bind, glow=True, gain=1.35, seed=seed % 17, anims=True), **k})


def mirror(bones):
    """Names ending in _l get a twin on the other side."""
    out = {}
    for n, (p, at) in bones.items():
        out[n] = (p, at)
        if n.endswith("_l"):
            out[n[:-1] + "r"] = (p[:-1] + "r" if p.endswith("_l") else p, (-at[0], at[1], at[2]))
    return out


# ---------------------------------------------------------------- four legs

def quad(hip, sho, head, k=1.0, tail=((0, .2, 0), (0, .24, -.08))):
    hy, hz = hip
    sy, sz = sho
    h = Vector((0, hy, hz)) + Vector((0, .14 * k, .02))
    t2 = h + Vector(tail[0])
    return mirror({"root": (None, (0, 0, 0)), "hips": ("root", (0, hy, hz)), "chest": ("hips", (0, sy + .1 * k, sz)), "neck": ("chest", (0, sy - .1 * k, sz + .06 * k)),
                   "head": ("neck", head), "jaw": ("head", (0, head[1] - .04 * k, head[2] - .06 * k)),
                   "fu_l": ("chest", (.14 * k, sy, sz - .06 * k)), "fl_l": ("fu_l", (.14 * k, sy + .04 * k, sz * .5)), "fp_l": ("fl_l", (.14 * k, sy, .1 * k)),
                   "bu_l": ("hips", (.13 * k, hy, hz - .02 * k)), "bl_l": ("bu_l", (.13 * k, hy - .05 * k, hz * .56)), "bf_l": ("bl_l", (.13 * k, hy + .12 * k, hz * .26)),
                   "tail1": ("hips", tuple(h)), "tail2": ("tail1", tuple(t2)), "tail3": ("tail2", tuple(t2 + Vector(tail[1])))})


def quad_clips(k=1.0, tail=0.0):
    def idle(t):
        w = sin(t * TAU)
        v = sin(2 * t * TAU)
        return {"hips": (0, 0, 0, 0, 0, -.006 * k * (1 - cos(t * TAU))), "chest": (.02 * v, 0, .015 * w), "neck": (.05 * w, 0, .06 * w), "head": (-.04 * w, .05 * w, .16 * sin(t * TAU + .7)),
                "jaw": (.1 + .08 * v, 0, 0), "tail1": (.1, 0, .3 * w), "tail2": (0, 0, .35 * sin(t * TAU - .8)), "tail3": (0, 0, .4 * sin(t * TAU - 1.6)),
                "fu_l": (-.02 * v, 0, 0), "fu_r": (-.02 * v, 0, 0)}

    def walk(t):
        p = {"hips": (.03 * sin(2 * t * TAU), .04 * sin(t * TAU), .05 * sin(t * TAU), 0, 0, .018 * k * cos(2 * t * TAU)), "chest": (0, -.05 * sin(t * TAU), -.08 * sin(t * TAU)),
             "neck": (.12 + .05 * sin(2 * t * TAU), 0, 0), "head": (-.08, 0, .05 * sin(t * TAU)), "jaw": (.12, 0, 0), "tail1": (.05, 0, .25 * sin(t * TAU)), "tail2": (0, 0, .3 * sin(t * TAU - .9)), "tail3": (0, 0, .3 * sin(t * TAU - 1.8))}
        for n, a in (("f", 0), ("b", .25)):
            for s, b in (("l", 0), ("r", .5)):
                q = (t + a + b) * TAU
                p[n + "u_" + s] = (.5 * sin(q), 0, 0)
                lift = max(0, cos(q + math.pi))
                p[n + "l_" + s] = ((.7 if n == "f" else -.35) * lift + (0 if n == "f" else -.1), 0, 0)
                p[("fp_" if n == "f" else "bf_") + s] = (.5 * lift, 0, 0)
        return p

    def attack(t):
        c, l, r = bump(t, 0, .25, .42), bump(t, .28, .48, .8), ease(t, .7, 1)
        return {"root": (0, 0, 0, 0, (.12 * c - .5 * l) * k, 0), "hips": (-.14 * c - .22 * l, 0, 0, 0, 0, (-.12 * c + .1 * l) * k), "chest": (.2 * c - .12 * l, 0, 0), "neck": (.4 * c - .25 * l, 0, .1 * c),
                "head": (-.25 * c + .3 * l, .25 * l, 0), "jaw": (.75 * bump(t, .1, .4, .52) + .1, 0, 0), "tail1": (-.4 * l, 0, 0),
                "fu_l": (.35 * c - 1.1 * l, 0, 0), "fu_r": (.35 * c - .8 * l, 0, 0), "fl_l": (-.7 * c + .5 * l, 0, 0), "fl_r": (-.7 * c + .7 * l, 0, 0),
                "bu_l": (-.4 * c + .7 * l, 0, 0), "bu_r": (-.4 * c + .6 * l, 0, 0), "bl_l": (.6 * c - .3 * l, 0, 0), "bl_r": (.6 * c - .3 * l, 0, 0)}

    def attack2(t):   # a shake of the head with its teeth in something
        l = bump(t, .1, .35, .95)
        w = sin(t * TAU * 4) * bump(t, .35, .55, .9)
        return {"root": (0, 0, 0, 0, -.3 * k * l, 0), "chest": (.12 * l, 0, .1 * w), "neck": (.35 * l, 0, .35 * w), "head": (.1 * l, .4 * w, .3 * w), "jaw": (.7 * bump(t, .05, .25, .36) + .1, 0, 0),
                "fu_l": (-.5 * l, 0, 0), "fu_r": (-.2 * l, 0, 0), "bu_l": (.3 * l, 0, 0), "bu_r": (.3 * l, 0, 0), "tail1": (-.3 * l, 0, .3 * w)}

    def hit(t):
        h = bump(t, 0, .2, 1)
        return {"root": (0, 0, 0, 0, .14 * k * h, 0), "hips": (.08 * h, .12 * h, 0, 0, 0, -.07 * k * h), "neck": (-.3 * h, 0, .5 * h), "head": (.2 * h, .3 * h, .3 * h), "jaw": (.5 * h, 0, 0), "fu_l": (-.4 * h, 0, 0), "fl_l": (.5 * h, 0, 0), "tail1": (.5 * h, 0, 0)}

    def death(t):
        f = ease(t, .15, .62)
        b = bump(t, .6, .72, .9)
        g = ease(t, .1, .5)
        p = {"root": (0, 1.45 * f - .06 * b, 0, -.3 * k * f, 0, .13 * k * f), "neck": (.3 * bump(t, 0, .2, .5) - .15 * g, 0, .2 * g), "head": (-.2 * g, 0, .1 * g), "jaw": (.6 * g, 0, 0), "tail1": (.4 * g, 0, .5 * g), "chest": (.1 * g, 0, 0)}
        for s, d in (("l", 0), ("r", .25)):
            p.update({"fu_" + s: (-.5 * g - d, 0, 0), "fl_" + s: (.7 * g, 0, 0), "bu_" + s: (.4 * g + d, 0, 0), "bl_" + s: (-.3 * g, 0, 0), "bf_" + s: (.4 * g, 0, 0)})
        return p

    def go(arm):
        for n, l, f, c in (("idle", 2.4, idle, 16), ("walk", .8, walk, 16), ("attack", .8, attack, 16), ("attack2", 1.1, attack2, 22), ("hit", .45, hit, 8), ("death", 1.0, death, 16)):
            clip(arm, n, l, f, c)
    return go


def _tuft(col, at, d, r, L):
    at, d = Vector(at), Vector(d).normalized()
    tube(col, [at, at + d * L * .4, at + d * L + Vector((0, .02, -.02))], [r, r * .8, .002], 4, None, .004)


def hound(out, name="hound", seed=501, sides=()):
    """A burnt, starved hellhound: a long skull-like muzzle, ribs, a mane of quills, embers in the cracks of its hide."""
    H = (0, -.82, 1.13)
    B = quad((.5, .82), (-.4, .86), H, 1.15, ((0, .22, -.04), (0, .22, -.14)))

    def muzzle():
        hd = loft("fur", [(-.6, 1.12, .07, .08), (-.72, 1.15, .115, .125), (-.84, 1.16, .125, .12), (-.93, 1.13, .1, .09), (-1.03, 1.1, .072, .062), (-1.17, 1.085, .06, .052), (-1.22, 1.08, .035, .035)], 9)
        cut(hd, *[ball("void", .038, T(x * .1, -.9, 1.185), 1, (.9, 1.2, .8), keep=False) for x in (-1, 1)])
        for x in (-1, 1):
            ball("glow", .026, T(x * .092, -.9, 1.185), 1)
            prism("fur2", [(-.06, .0), (.07, .02), (.05, .05), (-.05, .035)], -.02, .03, T(x * .095, -.9, 1.2, rz=x * 1.2), .006)
            prism("fur2", [(-.05, 0), (.05, 0), (.03, .12), (0, .24), (-.03, .12)], -.018, .018, T(x * .085, -.7, 1.23, ry=x * .35, rx=-.45, rz=x * .3), .006)
            for i in range(5):
                tube("bone", [(x * (.056 - .003 * i), -1.0 - i * .045, 1.075), (x * (.056 - .003 * i), -1.005 - i * .045, 1.03 - .02 * (i in (0, 3)))], [.011, .002], 4)
        box("ink", .05, .045, .035, T(0, -1.22, 1.085), .01)

    def under():
        loft("fur2", [(-.84, 1.05, .07, .03), (-.98, 1.035, .06, .026), (-1.12, 1.025, .045, .022), (-1.17, 1.025, .025, .016)], 7)
        for x in (-1, 1):
            for i in range(4):
                tube("bone", [(x * .042, -1.0 - i * .045, 1.04), (x * .042, -1.0 - i * .045, 1.08 + .015 * (i == 3))], [.01, .002], 4)
        prism("maw", [(-.03, 1.045), (.03, 1.045), (.02, 1.055), (-.02, 1.055)], -1.13, -.88, None, 0)

    def make():
        muzzle()
        on("head")
        under()
        on("jaw")
        for M in sides:   # more heads on the one neck, their jaws let down
            n = len(parts)
            under()
            for o in parts[n:]:
                o.data.transform(Matrix.Translation((0, -.8, 1.06)) @ Matrix.Rotation(.32, 4, 'X') @ Matrix.Translation((0, .8, -1.06)))
            muzzle()
            loft("fur", [(-.4, .99, .09, .11), (-.55, 1.05, .1, .125), (-.7, 1.12, .085, .1)], 9)
            for o in parts[n:]:
                o.data.transform(M)
            on("neck")
        if sides:   # the bars of the gate it was chained to, grown into its shoulders
            for k in range(7):
                x = (k - 3) * .075
                a = Vector((x, -.3 + .02 * abs(k - 3), 1.0 - .02 * abs(k - 3)))
                e = a + Vector((x * .5, .1, .34 - .04 * abs(k - 3)))
                tube("iron", [a, e], .015, 5)
                tube("rust", [e, e + Vector((x * .1, .02, .08))], [.024, .001], 4)
            for z in (.12, .24):
                tube("rust", [(-.27, -.27 + z * .3, .95 + z), (0, -.29 + z * .3, 1.0 + z), (.27, -.27 + z * .3, .95 + z)], .013, 5)
            for x in (-1, 1):
                _chain([(x * .2, -.25 + i * .02, .98 - i * .055) for i in range(9)], "rust")
            on("chest")
        loft("fur", [(-.3, .92, .15, .18), (-.46, .99, .13, .16), (-.62, 1.09, .1, .125), (-.72, 1.13, .09, .1)], 10)
        rings("iron", [[Vector((.128 * cos(i * TAU / 10), -.54 + d + .05 * sin(i * TAU / 10), 1.03 + .15 * sin(i * TAU / 10))) for i in range(10)] for d in (-.03, .03)])
        for i in range(8):
            a = i * TAU / 8 + .2
            tube("steel", [(.12 * cos(a), -.54 + .05 * sin(a), 1.03 + .14 * sin(a)), (.19 * cos(a), -.55 + .07 * sin(a), 1.03 + .22 * sin(a))], [.018, .002], 4)
        _chain([(.03, -.6, .87), (.04, -.63, .8), (.03, -.62, .73), (.04, -.64, .66)])
        on("neck")
        loft("fur", [(.12, .87, .115, .15), (-.02, .84, .14, .185), (-.2, .83, .175, .225), (-.38, .87, .175, .215), (-.5, .93, .13, .15)], 11)
        for x in (-1, 1):
            for i in range(5):
                y = -.3 + i * .085
                tube("hide", [(x * .1, y, 1.02), (x * (.178 - .01 * i), y + .01, .9), (x * (.165 - .012 * i), y - .01, .77), (x * .07, y - .03, .67)], [.008, .016, .015, .006], 4)
                if i < 4:
                    tube("glow", [(x * (.168 - .01 * i), y + .042, .93), (x * (.178 - .012 * i), y + .05, .86), (x * (.16 - .01 * i), y + .035, .8)], [.003, .009, .003], 4)
        for i in range(9):
            _tuft("fur2" if i % 2 else "ink", (rnd.uniform(-.05, .05), -.5 + i * .075, 1.07 - .006 * i), (rnd.uniform(-.35, .35), .75, .75), .03, .26 - .016 * i)
        on("chest")
        loft("fur", [(.68, .82, .06, .08), (.6, .83, .125, .15), (.46, .83, .135, .165), (.28, .86, .11, .13), (.1, .87, .115, .15)], 10)
        for i in range(5):
            _tuft("fur2", (0, .16 + i * .1, 1.0 - .01 * i), (rnd.uniform(-.2, .2), .8, .5), .024, .15)
        for x in (-1, 1):
            tube("hide", [(x * .06, .4, .985), (x * .13, .5, .93)], [.02, .03], 5)
        on("hips")
        for x, s in ((-1, "r"), (1, "l")):
            sx = x * .161
            tube("fur", [(sx * .85, -.4, .94), (sx, -.4, .76), (sx, -.36, .43)], [.075, .078, .045], 7, None, .005)
            on("fu_" + s)
            tube("fur", [(sx, -.355, .46), (sx, -.37, .3), (sx, -.41, .04)], [.044, .04, .032], 6, None, .003)
            _tuft("fur2", (sx, -.33, .42), (0, .8, -.4), .025, .12)
            tube("glow", [(sx + x * .04, -.37, .36), (sx + x * .037, -.38, .28)], [.002, .007], 4)
            on("fl_" + s)
            box("fur2", .095, .16, .07, T(sx, -.45, 0), .02, .004, .8)
            for i in range(3):
                tube("ink", [(sx + (i - 1) * .03, -.52, .035), (sx + (i - 1) * .034, -.59, .008)], [.014, .002], 4)
            on("fp_" + s)
            sx = x * .15
            tube("fur", [(sx * .8, .5, .92), (sx, .5, .78), (sx, .44, .46)], [.09, .095, .05], 7, None, .005)
            on("bu_" + s)
            tube("fur", [(sx, .44, .5), (sx, .54, .34), (sx, .63, .23)], [.052, .04, .032], 6, None, .003)
            on("bl_" + s)
            tube("fur", [(sx, .635, .24), (sx, .6, .1), (sx, .58, .05)], [.034, .03, .034], 6)
            box("fur2", .09, .15, .065, T(sx, .53, 0), .02, .004, .8)
            for i in range(3):
                tube("ink", [(sx + (i - 1) * .028, .46, .035), (sx + (i - 1) * .032, .4, .008)], [.014, .002], 4)
            on("bf_" + s)
        a, b, c = (Vector(B[n][1]) for n in ("tail1", "tail2", "tail3"))
        tube("fur", [a - Vector((0, .04, 0)), b], [.05, .036], 6)
        on("tail1")
        tube("fur", [b, c], [.036, .026], 6)
        on("tail2")
        tube("fur2", [c, c + Vector((0, .13, -.12)), c + Vector((0, .22, -.14))], [.026, .034, .002], 5)
        for i in range(4):
            _tuft("fur2", c + Vector((0, .04 * i, -.035 * i)), (cos(i * 2), .8, sin(i * 2)), .016, .11)
        on("tail3")
    creature(name, out, seed, B, make, quad_clips(1.15))


def rat(out):
    """A tunnel rat grown on corpses: a matted hump, bare scabbed ears, long yellow teeth, a whip of a tail."""
    H = (0, -.52, .5)
    B = quad((.3, .4), (-.22, .42), H, .72, ((0, .3, -.12), (0, .34, -.1)))

    def make():
        hd = loft("fur", [(-.38, .5, .07, .08), (-.48, .52, .11, .115), (-.58, .5, .1, .1), (-.7, .46, .066, .064), (-.8, .43, .04, .038), (-.83, .43, .02, .02)], 9)
        for x in (-1, 1):
            ball("glow", .025, T(x * .076, -.6, .545), 1)
            ear = [[Vector((r * cos(i * TAU / 8), d, .07 + r * 1.15 * sin(i * TAU / 8))) for i in range(8)] for d, r in ((-.012, .05), (0, .078), (.014, .06))]
            rings("ratskin", ear, T(x * .1, -.44, .57, rz=x * .5, ry=x * .4, rx=-.2))
            for i in range(3):
                tube("bone2", [(x * .035, -.78, .425 - .006 * i), (x * (.13 + .02 * i), -.77 + .03 * i, .44 - .03 * i)], [.004, .001], 3)
        ball("ratskin", .024, T(0, -.835, .44), 0)
        for x in (-1, 1):
            box("bone", .017, .02, .07, T(x * .011, -.795, .335), .002)
        on("head")
        loft("fur2", [(-.56, .42, .06, .028), (-.68, .395, .045, .022), (-.76, .39, .025, .016)], 7)
        for x in (-1, 1):
            box("bone", .013, .014, .05, T(x * .009, -.75, .395), .002)
        on("jaw")
        loft("fur", [(-.2, .47, .14, .16), (-.32, .49, .12, .14), (-.44, .51, .09, .1)], 9)
        on("neck")
        loft("fur", [(.12, .45, .18, .21), (-.05, .46, .175, .205), (-.18, .46, .155, .175), (-.27, .46, .11, .13)], 10, None, .01)
        for i in range(14):
            a = math.radians(rnd.uniform(25, 155))
            y = rnd.uniform(-.2, .1)
            _tuft("fur2" if i % 3 else "fur", (.15 * cos(a), y, .46 + .18 * sin(a)), (cos(a) * .7, 1, sin(a) * .5), .024, .11)
        on("chest")
        loft("fur", [(.5, .38, .07, .08), (.42, .41, .15, .16), (.28, .44, .195, .22), (.08, .45, .185, .21)], 10, None, .01)
        for i in range(14):
            a = math.radians(rnd.uniform(20, 160))
            y = rnd.uniform(.1, .42)
            _tuft("fur2" if i % 3 else "fur", (.17 * cos(a), y, .44 + .19 * sin(a)), (cos(a) * .7, 1, sin(a) * .4), .024, .11)
        for i in range(4):   # a sore on its flank
            ball("maw", .022, T(.17, .2 + .035 * (i % 2), .52 - .03 * i), 0, (.5, 1, 1))
        on("hips")
        for x, s in ((-1, "r"), (1, "l")):
            sx = x * .1
            tube("fur", [(sx, -.2, .44), (sx * 1.1, -.2, .34), (sx, -.19, .2)], [.05, .055, .032], 6)
            on("fu_" + s)
            tube("fur", [(sx, -.19, .22), (sx, -.22, .07)], [.03, .022], 6)
            on("fl_" + s)
            for i in range(4):
                tube("ratskin", [(sx, -.22, .05), (sx + (i - 1.5) * .024, -.28, .022), (sx + (i - 1.5) * .03, -.32, .006)], [.018, .012, .003], 4)
            on("fp_" + s)
            sx = x * .1
            tube("fur", [(sx, .3, .44), (sx * 1.45, .28, .36), (sx * 1.2, .26, .2)], [.08, .1, .05], 7)
            on("bu_" + s)
            tube("fur", [(sx * 1.2, .265, .23), (sx * 1.15, .38, .1)], [.045, .026], 6)
            on("bl_" + s)
            tube("ratskin", [(sx * 1.15, .38, .1), (sx * 1.15, .34, .03), (sx * 1.15, .24, .024)], [.026, .026, .022], 5)
            for i in range(4):
                tube("ratskin", [(sx * 1.15, .25, .024), (sx * 1.15 + (i - 1.5) * .03, .16, .008)], [.014, .003], 4)
            on("bf_" + s)
        a, b, c = (Vector(B[n][1]) for n in ("tail1", "tail2", "tail3"))
        tube("ratskin", [a, b], [.042, .032], 6)
        on("tail1")
        tube("ratskin", [b, c], [.032, .022], 6)
        on("tail2")
        tube("ratskin", [c, c + Vector((0, .25, -.02)), c + Vector((.04, .42, .04))], [.022, .013, .003], 5)
        on("tail3")
    creature("rat", out, 511, B, make, quad_clips(.72))


# ---------------------------------------------------------------- six and eight legs

def bug_rig(n, z, at, spread, head, tail, reach=1.0):
    """at(i): where leg i leaves the body (y); spread(i): how far forward it points."""
    B = {"root": (None, (0, 0, 0)), "body": ("root", (0, 0, z)), "head": ("body", head), "jaw_l": ("head", (.05, head[1] - .08, head[2] - .04)), "tail1": ("body", tail)}
    for i in range(n):
        y = at(i)
        a = spread(i)
        k = Vector((sin(1.57 - a) * .3 * reach, -sin(a) * .3 * reach, .16 * reach))
        B["leg%d_l" % i] = ("body", (.12, y, z))
        B["shin%d_l" % i] = ("leg%d_l" % i, (.12 + k.x, y + k.y, z + k.z))
    return mirror(B)


def bug_clips(n, k=1.0, top=.7):
    def legs(p, f):
        for i in range(n):
            for s, x in (("l", 1), ("r", -1)):
                up, turn, bend = f(i, x)
                p["leg%d_%s" % (i, s)] = (0, -x * up, x * turn)
                p["shin%d_%s" % (i, s)] = (0, x * bend, 0)
        return p

    def idle(t):
        w, v = sin(t * TAU), sin(2 * t * TAU)
        return legs({"body": (.02 * w, .015 * w, .03 * w, 0, 0, .012 * k * v), "head": (.05 * v, 0, .1 * w), "tail1": (.06 * w, 0, 0), "jaw_l": (0, 0, .2 * max(0, v)), "jaw_r": (0, 0, -.2 * max(0, v))},
                    lambda i, x: (.02 * v, .04 * w * (1 if i % 2 else -1), .03 * v))

    def walk(t):
        def f(i, x):
            q = (t + .5 * ((i + (x > 0)) % 2) + .08 * i) * TAU
            return .28 * max(0, sin(q)), .34 * cos(q), -.2 * max(0, sin(q))
        return legs({"body": (0, .03 * sin(t * TAU), .04 * sin(t * TAU), 0, 0, .014 * k * sin(2 * t * TAU)), "head": (0, 0, -.05 * sin(t * TAU)), "tail1": (.05 * sin(2 * t * TAU), 0, .05 * sin(t * TAU))}, f)

    def attack(t):
        c, l = bump(t, 0, .28, .45), bump(t, .3, .48, .85)
        j = bump(t, .1, .36, .5)
        return legs({"root": (0, 0, 0, 0, (.1 * c - .42 * l) * k, 0), "body": (-.32 * c + .18 * l, 0, 0, 0, 0, (.1 * c - .05 * l) * k), "head": (-.2 * c + .3 * l, 0, 0), "tail1": (.5 * c - .2 * l, 0, 0), "jaw_l": (0, 0, .7 * j), "jaw_r": (0, 0, -.7 * j)},
                    lambda i, x: ((.7 * c + .3 * l, .5 * c, -.4 * c) if i == 0 else (-.1 * c, -.25 * l, .1 * l)))

    def attack2(t):   # rears and stabs with its forelegs
        c, l = bump(t, 0, .35, .55), bump(t, .4, .55, .9)
        return legs({"root": (0, 0, 0, 0, -.2 * k * l, 0), "body": (-.5 * c, 0, 0, 0, 0, .18 * k * c), "head": (.3 * c, 0, 0), "tail1": (.3 * c, 0, 0)},
                    lambda i, x: ((1.0 * c - .1 * l, .5 * c + .5 * l, -.7 * c + .3 * l) if i <= 1 else (-.25 * c, 0, .15 * c)))

    def hit(t):
        h = bump(t, 0, .25, 1)
        return legs({"root": (0, 0, 0, 0, .12 * k * h, 0), "body": (-.15 * h, .12 * h, .1 * h, 0, 0, -.06 * k * h), "head": (.3 * h, 0, .2 * h)}, lambda i, x: (.2 * h, 0, .15 * h))

    def death(t):
        f, g = ease(t, .1, .55), ease(t, .4, .95)
        return legs({"root": (0, math.pi * .98 * f, 0, 0, 0, .6 * k * bump(t, .05, .32, .62) + top * f), "head": (.4 * g, 0, 0), "tail1": (-.2 * g, 0, 0)},
                    lambda i, x: (.75 * g + .12 * sin(t * 40 + i) * (1 - g), .1 * i * g, .9 * g))

    def go(arm):
        for nm, l, f, c in (("idle", 2.0, idle, 16), ("walk", .5, walk, 12), ("attack", .75, attack, 15), ("attack2", 1.0, attack2, 16), ("hit", .4, hit, 8), ("death", 1.1, death, 22)):
            clip(arm, nm, l, f, c)
    return go


def _legs(B, n, col, col2, r, foot, spikes=True, z=None):
    """Each leg: a thigh up to the knee, a shin down to the ground."""
    for i in range(n):
        for x, s in ((-1, "r"), (1, "l")):
            a, b = (Vector(B["%s%d_%s" % (q, i, s)][1]) for q in ("leg", "shin"))
            tube(col, [a, a.lerp(b, .5), b], [r * .8, r * 1.15, r * .75], 6, None, .003)
            on("leg%d_%s" % (i, s))
            out = Vector((b.x - a.x, b.y - a.y, 0))
            f = Vector((b.x, b.y, 0)) + out * foot
            m = b.lerp(f, .4) + out * .12 + Vector((0, 0, .03))
            ball(col2, r * .95, Matrix.Translation(b), 0)
            tube(col2, [b, m, f], [r * .7, r * .62, .004], 5, None, .002)
            if spikes:
                for q in (.35, .6):
                    c = b.lerp(m, q * 1.4) if q < .5 else m.lerp(f, .3)
                    tube(col2, [c, c + out.normalized() * .05 + Vector((0, 0, .035))], [.009, .001], 3)
            on("shin%d_%s" % (i, s))


def _jaws(B, col, L, r):
    for x, s in ((-1, "r"), (1, "l")):
        p = Vector(B["jaw_" + s][1])
        tube(col, [p, p + Vector((x * L * .35, -L * .5, -.01)), p + Vector((x * L * .05, -L, -.03))], [r, r * .75, .003], 5)
        tube(col, [p + Vector((x * L * .3, -L * .5, -.01)), p + Vector((x * L * .1, -L * .55, -.02))], [r * .4, .002], 4)
        on("jaw_" + s)


def beetle(out):
    """A grave beetle: split wing cases scored like coffin lids, a horn like a spade, hooked legs."""
    B = bug_rig(3, .42, lambda i: -.2 + i * .2, lambda i: .7 - i * .75, (0, -.36, .42), (0, .12, .5), 1.0)

    def make():
        hd = loft("chitin2", [(-.32, .43, .12, .11), (-.44, .42, .15, .11), (-.54, .39, .11, .08), (-.6, .38, .05, .04)], 9)
        for x in (-1, 1):
            ball("glow", .036, T(x * .105, -.5, .45), 1)
            tube("chitin2", [(x * .06, -.52, .48), (x * .16, -.62, .6), (x * .26, -.6, .68)], [.012, .009, .004], 4)
            ball("chitin2", .018, T(x * .26, -.6, .68), 0)
        prism("chitin", [(-.05, 0), (.05, 0), (.03, .16), (.09, .24), (0, .3), (-.09, .24), (-.03, .16)], -.025, .025, T(0, -.5, .48, rx=.75), .01)
        on("head")
        _jaws(B, "ink", .17, .026)
        th = rings("chitin", [[Vector((r * cos(i * TAU / 12), y + .0, z + .75 * r * sin(i * TAU / 12))) for i in range(12)] for y, r, z in ((-.34, .15, .44), (-.26, .23, .47), (-.12, .27, .48), (-.02, .22, .47))], None, 0, .005)
        for x in (-1, 1):
            tube("chitin2", [(x * .2, -.24, .57), (x * .3, -.3, .64)], [.03, .003], 4)
        loft("chitin2", [(-.25, .34, .16, .1), (0, .32, .2, .11), (.3, .35, .19, .11), (.5, .4, .1, .08)], 9)
        on("body")
        for x in (-1, 1):   # wing cases
            rows = []
            for y, w, h in ((-.03, .22, .2), (.12, .31, .27), (.3, .32, .27), (.46, .25, .2), (.6, .1, .08)):
                rows.append([Vector((x * (.012 + w * sin(a)), y, .42 + h * cos(a) * 1.0)) for a in (0, .35, .75, 1.15, 1.57)] + [Vector((x * .012, y, .42))])
            rings("chitin", rows, None, 0, .003)
            for k in (.35, .8):
                tube("chitin2", [(x * (.012 + .26 * sin(k)), .05, .425 + .25 * cos(k)), (x * (.012 + .325 * sin(k)), .22, .425 + .278 * cos(k)), (x * (.012 + .25 * sin(k)), .46, .425 + .205 * cos(k))], .012, 4)
            for i in range(3):
                ball("bone2", .024, T(x * (.15 + .03 * i), .12 + i * .13, .665 - .02 * i), 0, (1, 1, .5))
        prism("bone2", [(-.018, 0), (.018, 0), (.018, .1), (.06, .1), (.06, .13), (.018, .13), (.018, .2), (-.018, .2), (-.018, .13), (-.06, .13), (-.06, .1), (-.018, .1)], -.012, .012, T(0, .38, .705, rx=1.85), 0)
        on("tail1")
        _legs(B, 3, "chitin", "chitin2", .045, .55)
    creature("beetle", out, 521, B, make, bug_clips(3, 1.0, .7), gain=1.5)


def mite(out):
    """A marrow mite: a swollen pale sac, a tiny blind head, a drill of a mouth."""
    B = bug_rig(3, .34, lambda i: -.18 + i * .12, lambda i: .8 - i * .75, (0, -.3, .32), (0, .0, .4), .8)

    def make():
        loft("chitin", [(-.24, .32, .1, .09), (-.34, .32, .12, .1), (-.42, .3, .08, .07)], 8)
        for x in (-1, 1):
            for i in range(2):
                ball("glow", .022 - .005 * i, T(x * (.05 + .035 * i), -.4 + .03 * i, .365), 1)
        tube("bone", [(0, -.4, .3), (0, -.5, .24), (0, -.58, .12)], [.03, .022, .003], 5)
        on("head")
        _jaws(B, "chitin2", .12, .02)
        loft("chitin", [(-.26, .34, .14, .11), (-.12, .35, .19, .13), (.05, .36, .18, .13)], 9)
        on("body")
        rows = [(-.1, .42, .16, .15), (.02, .5, .27, .25), (.2, .54, .33, .32), (.38, .52, .29, .28), (.5, .48, .16, .16), (.55, .47, .06, .06)]
        loft("hide", rows, 12, None, .008)
        for k in range(4):   # stretched bands, veins of marrow
            y, z, w, h = rows[k + 1]
            rings("chitin", [[Vector(((w + .008) * cos(i * TAU / 12), y + d, z + (h + .008) * sin(i * TAU / 12))) for i in range(12)] for d in (-.02, .02)])
        for i in range(9):
            a = math.radians(20 + i * 17)
            tube("maw", [(.3 * cos(a), .08, .53 + .28 * sin(a)), (.335 * cos(a + .15), .2, .54 + .325 * sin(a + .15)), (.3 * cos(a), .34, .53 + .295 * sin(a))], [.004, .011, .004], 4)
        for i in range(12):
            a = rnd.uniform(.3, 2.8)
            y = rnd.uniform(.05, .4)
            tube("fur2", [(.3 * cos(a), y, .53 + .29 * sin(a)), (.4 * cos(a), y + .05, .53 + .4 * sin(a))], [.007, .001], 3)
        on("tail1")
        _legs(B, 3, "chitin", "chitin2", .035, .5)
    creature("mite", out, 531, B, make, bug_clips(3, .8, .84), gain=1.5)


def spider(out):
    """A weaver: a death's head on its back, eight hooked legs, a crown of eyes."""
    B = bug_rig(4, .5, lambda i: -.2 + i * .1, lambda i: .95 - i * .62, (0, -.28, .5), (0, .14, .54), 1.25)

    def make():
        loft("chitin", [(-.24, .5, .11, .1), (-.34, .52, .14, .12), (-.45, .49, .11, .09)], 9)
        for i, (x, z, r) in enumerate(((-.035, .55, .03), (.035, .55, .03), (-.085, .565, .02), (.085, .565, .02), (-.055, .6, .017), (.055, .6, .017))):
            ball("glow", r, T(x, -.435 + .08 * (z - .55) / .05 * .5 + abs(x) * .3, z), 1)
        on("head")
        _jaws(B, "ink", .2, .034)
        loft("chitin", [(-.28, .5, .12, .1), (-.12, .52, .2, .13), (.06, .52, .16, .11)], 9)
        for i in range(8):
            a = math.radians(20 + i * 20)
            tube("fur2", [(.17 * cos(a), -.1, .52 + .11 * sin(a)), (.25 * cos(a), -.05, .52 + .22 * sin(a))], [.01, .001], 3)
        on("body")
        loft("chitin2", [(.06, .52, .1, .1), (.16, .6, .24, .23), (.34, .66, .32, .31), (.52, .62, .26, .25), (.66, .52, .12, .12), (.72, .47, .04, .04)], 12, None, .008)
        skull(T(0, .5, .86) @ T(0, 0, 0, rz=math.pi) @ T(0, 0, 0, rx=-1.35), "bone2", .36, False, 1)   # the mark on its back
        for x in (-1, 1):
            for i in range(3):
                tube("bone2", [(x * .06, .46 + i * .07, .95 - .03 * i), (x * .2, .42 + i * .075, .87 - .03 * i), (x * .27, .4 + i * .08, .74 - .02 * i)], [.016, .018, .005], 4)
        for i in range(14):
            a = rnd.uniform(.1, 3.0)
            y = rnd.uniform(.15, .55)
            tube("fur2", [(.27 * cos(a), y, .62 + .27 * sin(a)), (.37 * cos(a), y + .06, .62 + .37 * sin(a))], [.009, .001], 3)
        for x in (-1, 0, 1):
            tube("bone2", [(x * .03, .7, .48), (x * .05, .8, .44)], [.018, .004], 4)
        on("tail1")
        _legs(B, 4, "chitin", "chitin2", .042, .75)
    creature("spider", out, 541, B, make, bug_clips(4, 1.0, .97), gain=1.5)


def crawler(out):
    """A coffin crawler: something with too many legs that wears a coffin for a shell; a hand still hangs out of it."""
    B = bug_rig(4, .46, lambda i: -.26 + i * .18, lambda i: .9 - i * .6, (0, -.42, .44), (0, .1, .56), 1.1)

    def make():
        loft("hide", [(-.36, .43, .11, .1), (-.5, .43, .13, .1), (-.6, .41, .08, .06)], 8)
        for x in (-1, 1):
            for i in range(3):
                ball("glow", .024 - .004 * i, T(x * (.03 + .04 * i), -.575 + .035 * i, .455 + .025 * i), 1)
        on("head")
        _jaws(B, "bone2", .2, .03)
        loft("hide", [(-.42, .44, .12, .09), (-.15, .42, .19, .11), (.2, .42, .2, .11), (.52, .44, .1, .08)], 9)
        for i in range(5):
            rings("chitin", [[Vector((.205 * cos(k * TAU / 10), -.24 + i * .14 + d, .42 + .118 * sin(k * TAU / 10))) for k in range(10)] for d in (-.03, .03)])
        on("body")
        O = [(-.2, .0), (-.32, .32), (-.19, 1.0), (.19, 1.0), (.32, .32), (.2, .0)]   # the coffin's outline, x and y
        M = T(0, -.42, .54, rx=.06)
        rings("beam", [[M @ Vector((x * k, y, z)) for x, y in O] for z, k in ((0, .9), (.22, 1.0))], None, 0, .004)
        rings("wood", [[M @ T(.05, .02, 0, rz=.07) @ Vector((x * k, .5 + (y - .5) * k, z)) for x, y in O] for z, k in ((.225, 1.06), (.26, 1.06), (.29, .92))], None, 0, .004)
        prism("rust", [(-.022, 0), (.022, 0), (.022, .3), (.09, .3), (.09, .34), (.022, .34), (.022, .48), (-.022, .48), (-.022, .34), (-.09, .34), (-.09, .3), (-.022, .3)], -.012, .012, M @ T(.05, .75, .292, rz=math.pi + .07, rx=-math.pi / 2), 0)
        for x in (-1, 1):
            for y in (.3, .8):
                box("rust", .02, .06, .16, M @ T(x * (.315 if y < .5 else .25), y, .04), .004)
        tube("bone", [M @ Vector((.2, .5, .22)), M @ Vector((.36, .52, .17)), M @ Vector((.4, .5, .02))], [.02, .022, .018], 5)
        for i in range(4):
            tube("bone", [M @ Vector((.4, .47 + i * .022, .02)), M @ Vector((.42, .46 + i * .03, -.08))], [.01, .005], 4)
        on("tail1")
        _legs(B, 4, "hide", "chitin", .04, .7)
    creature("crawler", out, 551, B, make, bug_clips(4, 1.0, .84), gain=1.45)


# ---------------------------------------------------------------- wings

def fly_rig(z, wing, head, tail=True, legs=True, arms=True):
    w1, w2 = wing
    B = {"root": (None, (0, 0, 0)), "body": ("root", (0, 0, z)), "head": ("body", head), "jaw": ("head", (0, head[1] - .03, head[2] - .03)), "wing1_l": ("body", w1), "wing2_l": ("wing1_l", w2)}
    if arms:
        B["arm_l"] = ("body", (.15, -.05, z + .18))
        B["fore_l"] = ("arm_l", (.24, -.14, z))
    if legs:
        B["leg_l"] = ("body", (.09, .03, z - .14))
        B["shin_l"] = ("leg_l", (.12, -.06, z - .36))
    if tail:
        B["tail1"] = ("body", (0, .1, z - .16))
        B["tail2"] = ("tail1", (0, .34, z - .3))
    return mirror(B)


def fly_clips(k=1.0, beat=.55, amp=.6, fast=False):
    def wings(p, u, fold=0.0):
        a, b = u
        for s, x in (("l", 1), ("r", -1)):
            p["wing1_" + s] = (0, -x * a, x * fold)
            p["wing2_" + s] = (0, -x * b, x * fold * .6)
        return p

    def flap(t, n=1, a=amp):
        return .15 + a * sin(n * t * TAU), a * .75 * sin(n * t * TAU - 1.0)

    def idle(t):
        w = sin(t * TAU)
        n = 10 if fast else 2
        return wings({"body": (.08 + .03 * w, 0, .04 * w, 0, 0, .05 * k * -sin(2 * t * TAU + .4)), "head": (-.05, .04 * w, .14 * w), "jaw": (.12 + .1 * sin(2 * t * TAU), 0, 0), "arm_l": (-.1 * w, 0, 0), "arm_r": (.1 * w, 0, 0), "fore_l": (-.3 + .1 * w, 0, 0), "fore_r": (-.3 - .1 * w, 0, 0),
                      "leg_l": (.25 + .06 * w, 0, 0), "leg_r": (.35 - .06 * w, 0, 0), "shin_l": (.4, 0, 0), "shin_r": (.5, 0, 0), "tail1": (.15 * w, 0, .3 * w), "tail2": (.2 * w, 0, .4 * sin(t * TAU - 1))}, flap(t, n))

    def walk(t):
        p = idle(t)
        p["body"] = (.4, 0, 0, 0, 0, .04 * k * sin(2 * t * TAU))
        p["head"] = (-.3, 0, 0)
        return p

    def attack(t):   # climbs and stoops
        c, l = bump(t, 0, .3, .46), bump(t, .34, .5, .85)
        p = wings({"root": (0, 0, 0, 0, (.12 * c - .5 * l) * k, (.16 * c - .2 * l) * k), "body": (-.35 * c + .55 * l, 0, 0), "head": (.1 * c - .35 * l, 0, 0), "jaw": (.7 * bump(t, .1, .45, .6), 0, 0), "tail1": (-.4 * c + .3 * l, 0, 0),
                   "arm_l": (.5 * c - 1.5 * l, 0, 0), "arm_r": (.5 * c - 1.3 * l, 0, 0), "fore_l": (-.6 * c + .3 * l, 0, 0), "fore_r": (-.6 * c + .3 * l, 0, 0), "leg_l": (.2 - .9 * l, 0, 0), "leg_r": (.2 - .7 * l, 0, 0), "shin_l": (.4, 0, 0), "shin_r": (.4, 0, 0)}, (.9 * c - .6 * l + .1, .5 * c - .4 * l), .3 * l)
        return p

    def attack2(t):   # a buffet, a cast
        c, l = bump(t, 0, .4, .6), bump(t, .5, .66, 1)
        return wings({"root": (0, 0, 0, 0, -.1 * k * l, .1 * k * c), "body": (-.25 * c + .3 * l, 0, 0), "head": (-.2 * c + .1 * l, 0, 0), "jaw": (.5 * c + .7 * l, 0, 0), "arm_l": (-2.0 * c - 1.2 * l, 0, 0), "arm_r": (-2.0 * c - 1.2 * l, 0, 0), "fore_l": (-.4 * c, 0, 0), "fore_r": (-.4 * c, 0, 0), "leg_l": (.4, 0, 0), "leg_r": (.4, 0, 0)}, (1.0 * c - .7 * l, .5 * c - .5 * l))

    def hit(t):
        h = bump(t, 0, .2, 1)
        return wings({"root": (0, 0, 0, 0, .16 * k * h, .05 * k * h), "body": (-.4 * h, .15 * h, .2 * h), "head": (.4 * h, 0, .2 * h), "jaw": (.6 * h, 0, 0), "arm_l": (-.8 * h, 0, 0), "arm_r": (-.6 * h, 0, 0)}, (.7 * h + .1, .3 * h))

    def death(t):
        f, g = ease(t, .05, .55), ease(t, .3, .8)
        return wings({"root": (0, 0, 0, 0, 0, 0), "body": (-1.45 * f, .15 * f, 0, 0, 0, -ZDROP[0] * f + .06 * k * bump(t, .55, .7, .85)), "head": (-.3 * g, 0, .5 * g), "jaw": (.7 * g, 0, 0), "arm_l": (-.5 * g, 0, 0), "arm_r": (.3 * g, 0, 0), "leg_l": (-.3 * g, 0, 0), "leg_r": (.2 * g, 0, 0), "shin_l": (.6 * g, 0, 0), "tail1": (.5 * g, 0, .4 * g)}, (.9 * bump(t, 0, .25, .55) - .1 * g, .2 * g), -.35 * g)

    def go(arm):
        ZDROP[0] = arm.data.bones["body"].head_local.z - .14 * k
        for nm, l, f, c in (("idle", beat * (2 if not fast else 2.2), idle, 40 if fast else 20), ("walk", beat * 2, walk, 40 if fast else 20), ("attack", .85, attack, 17), ("attack2", 1.1, attack2, 20), ("hit", .45, hit, 9), ("death", 1.0, death, 20)):
            clip(arm, nm, l, f, c)
    return go


ZDROP = [0]


def _wing(B, col, mem, tips, thick=.03, claw=True):
    """A bat's wing: an arm to the wrist, fingers from it, skin between them. tips: the finger ends of the outer half and,
    last, where the skin meets the body."""
    for x, s in ((-1, "r"), (1, "l")):
        f = lambda p: Vector((x * p[0], p[1], p[2]))
        a, b = Vector(B["wing1_" + s][1]), Vector(B["wing2_" + s][1])
        P = [f(p) for p in tips]
        tube(col, [a, a.lerp(b, .5) + Vector((0, 0, .02)), b], [thick * 1.2, thick, thick * .8], 5)
        low, root = P[-2], P[-1]
        q = [a, b, b.lerp(low, .95), a.lerp(low, .6) + Vector((0, 0, -.02)), root]
        rings(mem, [q, [p + Vector((0, .01, 0)) for p in q]])
        on("wing1_" + s)
        for t in P[:-1]:
            tube(col, [b, b.lerp(t, .5) + Vector((x * .02, 0, .03)), t], [thick * .7, thick * .5, .003], 4)
        for u, v in zip(P[:-1], P[1:-1]):
            m = b.lerp((u + v) / 2, .8)
            q = [b, u, m, v]
            rings(mem, [q, [p + Vector((0, .01, 0)) for p in q]])
        if claw:
            tube("bone2", [b, b + Vector((x * .02, -.03, .12))], [thick * .7, .002], 4)
        on("wing2_" + s)


def imp(out):
    """A pit imp: all ears, teeth and elbows, a pot belly, a barbed tail."""
    z = 1.0
    B = fly_rig(z, ((.09, .1, 1.18), (.34, .2, 1.42)), (0, -.04, 1.26))

    def make():
        hd = ball("devil", .2, T(0, -.07, 1.4), 2, (1.05, 1, .9), .006)
        cut(hd, *[ball("void", .058, T(x * .078, -.24, 1.43), 1, (1.1, .8, .9), keep=False) for x in (-1, 1)],
            prism("void", [(-.13, 1.36), (0, 1.33), (.13, 1.36), (.09, 1.285), (-.09, 1.285)], -.6, -.17, None, 0, keep=False))
        for x in (-1, 1):
            ball("glow", .04, T(x * .078, -.215, 1.43), 1)
            prism("devil2", [(x * .01, 1.45), (x * .15, 1.51), (x * .14, 1.545), (x * .015, 1.5)], -.275, -.2, None, .008)
            prism("devil", [(-.06, -.02), (.05, .03), (.3, .16), (.12, .13), (-.02, .1)], -.012, .012, T(x * .17, -.03, 1.38) @ Matrix.Diagonal((x, 1, 1, 1)), .006)
            tube("bone2", [(x * .09, -.08, 1.55), (x * .13, -.08, 1.65), (x * .1, -.12, 1.74)], [.034, .024, .002], 5)
            for i in range(4):
                tube("bone", [(x * (.014 + i * .027), -.255 + .012 * i, 1.352), (x * (.014 + i * .027), -.26 + .012 * i, 1.305)], [.013, .002], 4)
        prism("devil2", [(-.02, 1.42), (.02, 1.42), (.035, 1.365), (-.035, 1.365)], -.31, -.24, None, .008)
        on("head")
        prism("devil", [(-.1, 1.29), (.1, 1.29), (.06, 1.235), (-.06, 1.235)], -.24, -.08, None, .012)
        for x in (-1, 1):
            for i in range(3):
                tube("bone", [(x * (.02 + i * .027), -.225 + .012 * i, 1.28), (x * (.02 + i * .027), -.23 + .012 * i, 1.325)], [.011, .002], 4)
        on("jaw")
        bodies.skin("devil", [(.82, .09, .08, .02), (.9, .15, .15, -.03), (1.0, .165, .175, -.045), (1.1, .14, .13, -.01), (1.2, .1, .09, .01), (1.27, .06, .06, .0)], 10)
        ball("devil2", .016, T(0, -.22, .97), 0)
        for i in range(5):
            tube("bone2", [(0, .09 + .015 * (i % 2), .92 + i * .07), (0, .15, .95 + i * .07)], [.016, .001], 4)
        bodies.belt("leather", .85, .135, .125, .03, None, 10)
        rag("wine2", [(-.07, .86), (.07, .86), (.06, .7), (0, .64), (-.05, .7)], -.14, -.125)
        on("body")
        for x, s in ((-1, "r"), (1, "l")):
            a, b = (Vector(B[n + s][1]) for n in ("arm_", "fore_"))
            tube("devil", [a - Vector((x * .05, 0, 0)), a, b], [.04, .045, .032], 6)
            on("arm_" + s)
            h = b + Vector((x * .03, -.2, .03))
            tube("devil", [b, b.lerp(h, .4), h], [.034, .038, .026], 6)
            ball("devil2", .04, Matrix.Translation(h), 0)
            for i in range(4):
                tube("ink", [h + Vector(((i - 1.5) * .022, -.02, 0)), h + Vector(((i - 1.5) * .035, -.09, -.01)), h + Vector(((i - 1.5) * .035, -.13, -.05))], [.014, .011, .002], 4)
            on("fore_" + s)
            a, b = (Vector(B[n + s][1]) for n in ("leg_", "shin_"))
            tube("devil", [a, a.lerp(b, .4), b], [.06, .06, .036], 6)
            on("leg_" + s)
            f = b + Vector((0, .1, -.24))
            tube("devil", [b, b.lerp(f, .4), f], [.038, .034, .024], 6)
            for i in range(3):
                tube("ink", [f, f + Vector(((i - 1) * .04, -.09, -.05))], [.018, .002], 4)
            on("shin_" + s)
        a, b = Vector(B["tail1"][1]), Vector(B["tail2"][1])
        tube("devil", [a, a.lerp(b, .5) - Vector((0, 0, .03)), b], [.036, .028, .022], 5)
        on("tail1")
        tube("devil", [b, b + Vector((0, .16, .04)), b + Vector((0, .26, .16))], [.022, .016, .012], 5)
        prism("ink", [(-.05, 0), (0, .03), (.05, 0), (0, .14)], -.01, .01, Matrix.Translation(b + Vector((0, .25, .14))) @ Matrix.Rotation(-.4, 4, 'X'), .003)
        on("tail2")
        _wing(B, "devil2", "membrane", [(.94, .28, 1.5), (.86, .3, 1.12), (.62, .28, .92), (.38, .24, .92), (.09, .13, .98)])
    creature("imp", out, 561, B, make, fly_clips(1.0, .5, .55), gain=1.35)


def rag(col, pts, y0, y1):
    return prism(col, pts, y0, y1, None, 0, .005)


def gargoyle(out):
    """Carved, then woken: a heavy stone brow and beak, chipped wings, a collar of broken masonry."""
    z = .98
    B = fly_rig(z, ((.12, .12, 1.2), (.42, .24, 1.5)), (0, -.08, 1.3))

    def make():
        hd = box("stone", .3, .3, .25, T(0, -.12, 1.33), .05, .012, .82)
        cut(hd, *[ball("void", .046, T(x * .075, -.27, 1.46), 1, (1.2, .9, .8), keep=False) for x in (-1, 1)])
        for x in (-1, 1):
            ball("glow", .03, T(x * .075, -.245, 1.46), 1)
            prism("stone2", [(x * .0, 1.475), (x * .16, 1.51), (x * .15, 1.555), (x * .0, 1.53)], -.32, -.2, None, .012, .005)
            tube("stone2", [(x * .11, -.06, 1.56), (x * .2, .0, 1.66), (x * .19, .07, 1.78)] if x > 0 else [(x * .11, -.06, 1.56), (x * .19, -.01, 1.64)], [.046, .036, .004] if x > 0 else [.046, .038], 6, None, .004)
            prism("stone2", [(-.03, 0), (.05, .02), (.13, .14), (.0, .09)], -.016, .016, T(x * .15, -.07, 1.4) @ Matrix.Diagonal((x, 1, 1, 1)), .006)
        prism("pale", [(-.055, 1.46), (.055, 1.46), (.045, 1.38), (0, 1.32), (-.045, 1.38)], -.38, -.2, None, .018, .004)
        on("head")
        box("stone2", .19, .22, .07, T(0, -.16, 1.265), .02, .005)
        for x in (-1, 1):
            tube("pale", [(x * .07, -.25, 1.32), (x * .075, -.27, 1.4)], [.02, .003], 4)
        on("jaw")
        bodies.skin("stone", [(.8, .12, .1, .02), (.9, .17, .15, .0), (1.05, .22, .19, -.01), (1.2, .23, .18, .0), (1.3, .14, .12, -.02), (1.36, .1, .1, -.04)], 9, None, .012)
        for x in (-1, 1):
            prism("stone2", [(x * .015, 1.22), (x * .16, 1.23), (x * .17, 1.12), (x * .015, 1.09)], -.215, -.14, None, .016, .005)
        for i in range(9):
            a = math.radians(-50 + i * 35)
            box("pale" if i % 2 else "stone2", .1, .06, .09, T(.18 * cos(a), .15 * sin(a), 1.27, rz=a + 1.57), .012, .006)
        prism("void", [(-.1, 1.0), (-.07, 1.06), (-.02, 1.02), (.03, 1.1), (.06, 1.06), (.02, .99), (-.04, .97)], -.2, -.14, None, 0)   # a crack
        for i in range(4):
            box("stone2", .06, .07, .06, T(0, .17, .92 + i * .1, rx=-.4), .012, .005, .4)
        on("body")
        for x, s in ((-1, "r"), (1, "l")):
            a, b = (Vector(B[n + s][1]) for n in ("arm_", "fore_"))
            ball("stone", .09, Matrix.Translation(a + Vector((x * .03, 0, .03))), 1, (1, 1, 1), .008)
            tube("stone", [a, a.lerp(b, .5), b], [.07, .07, .052], 6, None, .006)
            on("arm_" + s)
            h = b + Vector((x * .02, -.22, .02))
            tube("stone", [b, b.lerp(h, .45), h], [.054, .064, .048], 6, None, .006)
            box("stone2", .11, .1, .08, Matrix.Translation(h - Vector((0, .03, .04))), .018, .006)
            for i in range(3):
                tube("pale", [h + Vector(((i - 1) * .036, -.07, 0)), h + Vector(((i - 1) * .046, -.17, -.05))], [.02, .003], 4)
            on("fore_" + s)
            a, b = (Vector(B[n + s][1]) for n in ("leg_", "shin_"))
            tube("stone", [a, a.lerp(b, .4), b], [.09, .092, .056], 7, None, .006)
            on("leg_" + s)
            f = b + Vector((0, .1, -.24))
            tube("stone", [b, b.lerp(f, .4), f], [.056, .052, .04], 6, None, .005)
            for i in range(3):
                tube("pale", [f, f + Vector(((i - 1) * .06, -.12, -.05))], [.03, .003], 4)
            on("shin_" + s)
        a, b = Vector(B["tail1"][1]), Vector(B["tail2"][1])
        tube("stone", [a, b], [.055, .036], 6)
        on("tail1")
        tube("stone2", [b, b + Vector((0, .16, .02)), b + Vector((.03, .28, .1))], [.036, .028, .02], 5)
        ball("stone2", .05, Matrix.Translation(b + Vector((.03, .3, .12))), 0)
        on("tail2")
        _wing(B, "stone2", "inset", [(1.04, .32, 1.56), (.96, .34, 1.12), (.68, .32, .9), (.42, .28, .92), (.12, .16, .98)], .042)
    creature("gargoyle", out, 571, B, make, fly_clips(1.0, .7, .5), gain=1.15, moss=.4)


def bat(out):
    """A crypt bat, for the dark above the rooms."""
    z = .3
    B = fly_rig(z, ((.05, .02, .33), (.3, .04, .42)), (0, -.1, .36), False, False, False)

    def make():
        ball("fur", .075, T(0, -.13, .38), 1, (1, 1, .95))
        for x in (-1, 1):
            prism("fur2", [(-.03, 0), (.03, 0), (.01, .12)], -.008, .008, T(x * .045, -.11, .43, ry=x * .3), .002)
            ball("glow", .012, T(x * .03, -.195, .395), 0)
            tube("bone", [(x * .014, -.2, .35), (x * .014, -.2, .325)], [.006, .001], 3)
        on("head")
        ball("fur2", .02, T(0, -.18, .345), 0)
        on("jaw")
        loft("fur", [(-.1, .33, .05, .055), (0, .32, .08, .08), (.12, .3, .055, .055), (.18, .29, .015, .015)], 8)
        on("body")
        _wing(B, "fur2", "membrane", [(.72, .06, .42), (.66, .07, .24), (.46, .07, .14), (.26, .07, .16), (.04, .06, .26)], .014, False)
    creature("bat", out, 581, B, make, fly_clips(.4, .22, .7))


def fly(out):
    """The Lord of Flies: a bloated corpse-fly in a rotten mantle, faceted eyes, a proboscis like a flensing hook."""
    z = 1.0
    B = fly_rig(z, ((.1, .1, 1.24), (.42, .3, 1.42)), (0, -.24, 1.14))

    def make():
        ball("chitin2", .15, T(0, -.32, 1.18), 1, (1.1, 1, 1), .006)
        for x in (-1, 1):
            ball("glow", .115, T(x * .12, -.36, 1.23), 2, (.8, .95, 1.15))
            tube("chitin2", [(x * .05, -.42, 1.3), (x * .1, -.52, 1.42)], [.014, .003], 4)
        for i in range(7):
            a = math.radians(i * 30)
            tube("fur2", [(.06 * cos(a), -.32, 1.3 + .03 * sin(a)), (.12 * cos(a), -.3, 1.36 + .1 * sin(a))], [.01, .001], 3)
        on("head")
        tube("chitin", [(0, -.42, 1.08), (0, -.52, .96), (0, -.5, .82)], [.05, .034, .02], 6)
        tube("bone", [(0, -.5, .84), (0, -.47, .7)], [.024, .002], 5)
        for x in (-1, 1):
            tube("chitin", [(x * .05, -.4, 1.08), (x * .1, -.5, 1.0), (x * .06, -.56, .92)], [.022, .018, .003], 4)
        on("jaw")
        loft("chitin", [(-.22, 1.12, .14, .14), (-.08, 1.14, .23, .21), (.1, 1.12, .22, .2), (.2, 1.06, .14, .14)], 10, None, .008)
        loft("hide", [(.12, 1.06, .14, .14), (.24, .98, .25, .23), (.4, .85, .3, .28), (.54, .68, .24, .26), (.62, .52, .12, .14), (.65, .44, .03, .04)], 11, None, .01)
        for y, zz, w, h in ((.24, .98, .255, .235), (.36, .885, .3, .28), (.48, .76, .28, .28), (.58, .6, .19, .21)):
            rings("chitin2", [[Vector((w * 1.03 * cos(i * TAU / 11), y + d, zz + h * 1.03 * sin(i * TAU / 11))) for i in range(11)] for d in (-.03, .03)])
        for i in range(22):
            a = rnd.uniform(.2, 2.9)
            y = rnd.uniform(-.1, .55)
            c = Vector((0, y, 1.14 - max(0, y - .1) * 1.0))
            d = Vector((cos(a), .4, sin(a)))
            tube("fur2", [c + d * .2, c + d * .36], [.012, .001], 3)
        for i in range(11):   # a mantle of torn cloth and bones round the neck
            a = math.radians(-60 + i * 30)
            M = Matrix.Translation((.2 * cos(a), -.1 + .08 * sin(a), 1.2 + .1 * sin(a))) @ Matrix.Rotation(a + 1.57, 4, 'Z')
            prism("wine2", [(-.05, .03), (.05, .03), (.05, -.12), (.0, -.2 - .05 * (i % 2)), (-.05, -.1)], -.05, -.035, M, 0, .006)
        on("body")
        for x, s in ((-1, "r"), (1, "l")):
            a, b = (Vector(B[n + s][1]) for n in ("arm_", "fore_"))
            tube("chitin2", [a, a.lerp(b, .5) + Vector((x * .08, 0, .05)), b + Vector((x * .06, 0, 0))], [.035, .034, .026], 5)
            on("arm_" + s)
            tube("chitin2", [b + Vector((x * .06, 0, 0)), b + Vector((x * .02, -.18, -.06)), b + Vector((-x * .04, -.24, -.2))], [.028, .022, .003], 5)
            on("fore_" + s)
            a, b = (Vector(B[n + s][1]) for n in ("leg_", "shin_"))
            for q in range(2):
                o = Vector((x * .1 * q, .16 * q, .02 * q))
                tube("chitin2", [a + o, a.lerp(b, .5) + o * 1.6 + Vector((x * .1, 0, .02)), b + o * 2], [.034, .032, .024], 5)
            on("leg_" + s)
            for q in range(2):
                o = Vector((x * .2 * q, .32 * q, .04 * q))
                tube("chitin2", [b + o, b + o + Vector((x * .02, .08, -.2)), b + o + Vector((x * .06, .04, -.34))], [.024, .018, .002], 4)
            on("shin_" + s)
        for x, s in ((-1, "r"), (1, "l")):   # two pairs of veined wings
            a, b = Vector(B["wing1_" + s][1]), Vector(B["wing2_" + s][1])
            tube("chitin2", [a, b], [.028, .02], 5)
            q = [a, b, b + Vector((x * .06, .2, -.14)), a + Vector((x * .06, .2, -.12))]
            rings("bone2", [q, [p + Vector((0, 0, -.008)) for p in q]])
            on("wing1_" + s)
            W = [b, b + Vector((x * .34, .04, .1)), b + Vector((x * .62, .2, .06)), b + Vector((x * .56, .36, -.06)), b + Vector((x * .3, .36, -.14)), b + Vector((x * .06, .2, -.14))]
            rings("bone2", [W, [p + Vector((0, 0, -.008)) for p in W]])
            for t in W[1:]:
                tube("chitin2", [b, t], [.014, .004], 4)
            on("wing2_" + s)
        on("tail1")
        on("tail2")
    creature("fly", out, 591, B, make, fly_clips(1.0, .5, .3, True), gain=1.45)


# ---------------------------------------------------------------- the Hunger

def hunger(out):
    """A heap that eats: a mouth across half of it, other people's hands and skulls sunk in the fat."""
    B = mirror({"root": (None, (0, 0, 0)), "body": ("root", (0, 0, 0)), "top": ("body", (0, .1, .62)), "tongue": ("body", (0, -.3, .42)), "tongue2": ("tongue", (0, -.62, .3)), "arm_l": ("body", (.42, -.1, .5)), "fore_l": ("arm_l", (.66, -.26, .42))})

    def split(p):
        k = max(0, min(1, (p.z - .5) / .16))
        return {"top": k, "body": 1 - k}

    def make():
        N = 16
        prof = [(0, .62), (.07, .72), (.22, .7), (.4, .62), (.56, .58), (.72, .52), (.9, .4), (1.04, .22), (1.1, .06)]
        o = rings("flesh", [[Vector((r * (1 + .06 * sin(i * 2.1 + z * 5)) * cos(i * TAU / N), .06 + .86 * r * (1 + .05 * cos(i * 1.7)) * sin(i * TAU / N), z)) for i in range(N)] for z, r in prof], None, 0, .014)
        cut(o, prism("maw", [(-.46, .52), (-.3, .66), (0, .72), (.3, .66), (.46, .52), (.32, .36), (0, .28), (-.32, .36)], -1.2, -.12, None, 0, keep=False))
        on(split)
        for i in range(9):   # teeth, no two alike
            x = -.36 + i * .09
            y = -.52 + .32 * (abs(x) / .42) ** 2
            zu = .7 - .16 * (abs(x) / .42) ** 1.5
            tube("bone", [(x, y, zu + .03), (x * .96, y - .03, zu - rnd.uniform(.1, .2))], [.034, .003], 5, None, .003)
        for x, z, r in ((-.16, .86, .05), (.13, .9, .06), (.03, .8, .03), (-.05, .95, .035), (.26, .8, .032)):
            y = -.44 + (z - .75) * .75 + abs(x) * .25
            ball("flesh", r * 1.5, T(x, y + .03, z), 1, (1.1, .7, 1))
            ball("glow", r, T(x, y - .025, z), 1)
        skull(T(.33, .22, .78, rz=1.9, rx=-.2), "bone2", .22, False, 1)
        on("top")
        for i in range(8):
            x = -.32 + i * .09
            y = -.6 + .34 * (abs(x) / .42) ** 2
            zl = .32 + .1 * (abs(x) / .42) ** 1.5
            tube("bone", [(x, y, zl - .02), (x * .97, y - .02, zl + rnd.uniform(.08, .16))], [.032, .003], 5, None, .003)
        skull(T(-.5, -.22, .14, rz=-1.0), "bone2", .24, False, 1)
        skull(T(.3, .48, .2, rz=2.7), "bone2", .22, False, 1)
        for i in range(7):   # boils and folds
            a = rnd.uniform(0, TAU)
            ball("maw" if i % 3 == 0 else "flesh", rnd.uniform(.05, .1), T(.66 * cos(a), .06 + .57 * sin(a), rnd.uniform(.05, .35)), 1, (1, 1, .8), .008)
        for a, z in ((2.2, .3), (.9, .42), (3.9, .26)):   # hands reaching out of it
            p = Vector((.58 * cos(a), .06 + .5 * sin(a), z))
            d = Vector((cos(a), sin(a), .5)).normalized()
            q = p + d * .26
            tube("pallor", [p, p.lerp(q, .6), q], [.045, .036, .03], 6)
            for i in range(4):
                e = Vector((-sin(a), cos(a), 0)) * (i - 1.5) * .028
                tube("pallor", [q, q + d * .06 + e, q + d * .11 + e * 1.4 + Vector((0, 0, -.03))], [.018, .014, .006], 4)
        for i in range(11):   # slime at its foot
            a = i * TAU / 11
            ball("maw", rnd.uniform(.08, .15), T(.7 * cos(a), .06 + .62 * sin(a), .0), 0, (1.3, 1.3, .3), .01)
        on("body")
        tube("maw", [(0, -.22, .42), (0, -.45, .4), (0, -.62, .3)], [.13, .11, .09], 7, None, .006)
        on("tongue")
        tube("maw", [(0, -.6, .31), (.03, -.8, .2), (.08, -.95, .12)], [.09, .065, .01], 7, None, .005)
        on("tongue2")
        for x, s in ((-1, "r"), (1, "l")):
            a, b = Vector(B["arm_" + s][1]), Vector(B["fore_" + s][1])
            tube("flesh", [a - Vector((x * .1, 0, 0)), a.lerp(b, .5), b], [.13, .1, .08], 7, None, .008)
            on("arm_" + s)
            h = b + Vector((x * .04, -.24, -.18))
            tube("flesh", [b, b.lerp(h, .5), h], [.08, .085, .07], 7, None, .006)
            for i in range(4):
                e = Vector(((i - 1.5) * .046, 0, 0))
                tube("flesh", [h + e, h + e * 1.3 + Vector((0, -.1, -.02)), h + e * 1.4 + Vector((0, -.16, -.09))], [.034, .026, .02], 5)
                tube("ink", [h + e * 1.4 + Vector((0, -.16, -.09)), h + e * 1.4 + Vector((0, -.2, -.14))], [.016, .002], 4)
            on("fore_" + s)

    def clips(arm):
        SCALED.update(("idle", "walk", "attack", "attack2", "hit", "death"))

        def idle(t):
            w = sin(t * TAU)
            return {"body": (0, 0, .03 * w, 0, 0, 0, 1 + .025 * w, 1 + .025 * w, 1 - .035 * w), "top": (-.06 - .06 * w, .03 * w, 0), "tongue": (.1 * w, 0, .2 * w), "tongue2": (.2 * w, 0, .3 * sin(t * TAU - 1)), "arm_l": (.1 * w, 0, .1 * w), "arm_r": (-.1 * w, 0, .1 * w), "fore_l": (.1 * w, 0, 0), "fore_r": (-.1 * w, 0, 0)}

        def walk(t):
            w = sin(t * TAU)
            return {"body": (.05 * w, 0, 0, 0, -.06 * w, 0, 1 - .04 * w, 1 + .08 * w, 1 - .05 * w), "top": (-.1 + .08 * w, 0, 0), "arm_l": (-.5 * w, 0, 0), "arm_r": (-.5 * w, 0, 0), "fore_l": (.3 * w, 0, 0), "fore_r": (.3 * w, 0, 0), "tongue2": (.2 * w, 0, .3 * w)}

        def attack(t):
            c, l = bump(t, 0, .32, .5), bump(t, .36, .52, .9)
            return {"root": (0, 0, 0, 0, .06 * c - .34 * l, 0), "body": (-.1 * c + .16 * l, 0, 0, 0, 0, 0, 1 + .06 * c - .05 * l, 1 - .05 * c + .1 * l, 1 - .08 * c + .08 * l), "top": (-.75 * bump(t, .05, .4, .56) + .12 * l, 0, 0), "tongue": (-.2 * c, 0, 0, 0, -.2 * l, 0), "arm_l": (.4 * c - .7 * l, 0, .3 * l), "arm_r": (.4 * c - .7 * l, 0, -.3 * l)}

        def attack2(t):
            c, l = bump(t, 0, .4, .6), bump(t, .5, .64, 1)
            return {"body": (-.12 * c + .1 * l, 0, 0, 0, 0, 0, 1, 1, 1 + .1 * c - .1 * l), "arm_l": (-1.6 * c - .3 * l, 0, 0), "arm_r": (-1.6 * c - .3 * l, 0, 0), "fore_l": (-.5 * c + .3 * l, 0, 0), "fore_r": (-.5 * c + .3 * l, 0, 0), "top": (-.4 * c, 0, 0)}

        def hit(t):
            h = bump(t, 0, .25, 1)
            return {"body": (-.08 * h, .05 * h, .08 * h, 0, .1 * h, 0, 1 + .06 * h, 1 + .06 * h, 1 - .1 * h), "top": (-.3 * h, 0, 0), "arm_l": (-.4 * h, 0, 0), "arm_r": (-.3 * h, 0, 0)}

        def death(t):
            f = ease(t, .15, .8)
            return {"body": (0, 0, 0, 0, 0, 0, 1 + .3 * f, 1 + .3 * f, 1 - .68 * f), "top": (-.6 * bump(t, 0, .3, .7) - .1 * f, .1 * f, 0), "arm_l": (.2 * f, .5 * f, 0), "arm_r": (.2 * f, -.5 * f, 0), "tongue": (.1 * f, 0, .3 * f, 0, -.1 * f, 0)}
        for nm, l, f, c in (("idle", 2.6, idle, 16), ("walk", 1.0, walk, 12), ("attack", .9, attack, 18), ("attack2", 1.2, attack2, 18), ("hit", .45, hit, 9), ("death", 1.2, death, 18)):
            clip(arm, nm, l, f, c)
        SCALED.clear()
    creature("hunger", out, 601, B, make, clips, gain=1.3)


def _paws(B, col, col2, r, claw, tuft=.0):
    """Four legs on a quad's bones: r is how thick the shoulder is, claw how long the claws are."""
    for s in "lr":
        for u, l, p, k in (("fu_", "fl_", "fp_", 1.0), ("bu_", "bl_", "bf_", 1.18)):
            a, b, c = (Vector(B[n + s][1]) for n in (u, l, p))
            tube(col, [a + Vector((0, 0, r * .6)), a.lerp(b, .45), b], [r * k, r * k * .95, r * .62], 8, None, .006)
            if tuft:
                for i in range(3):
                    _tuft(col2, a.lerp(b, .35 + .3 * i) + Vector((a.x * .2, r * .6, 0)), (a.x * .5, .9, -.7), r * .35, tuft)
            on(u + s)
            tube(col, [b + Vector((0, 0, r * .15)), b.lerp(c, .5), c], [r * .62, r * .5, r * .48], 7, None, .004)
            on(l + s)
            w = r * .62
            tube(col, [c + Vector((0, 0, .02)), Vector((c.x, c.y, w * .5))], [r * .48, r * .52], 7)
            box(col2, w * 2, w * 2.9, w * .95, T(c.x, c.y - w * .7, 0), w * .3, .004, .8)
            for i in range(4):
                x = c.x + (i - 1.5) * w * .46
                tube("bone2" if claw > .07 else "ink", [(x, c.y - w * 2.0, w * .42), (x, c.y - w * 2.1 - claw * .6, w * .4), (x, c.y - w * 2.1 - claw, .006)], [w * .2, w * .16, .002], 4)
            on(p + s)


def _maw(col, H, L, w, h, teeth, gape=.03):
    """The lower jaw, from the head's joint forward."""
    y, z = H[1] - .02, H[2] - h * 1.05
    loft(col, [(y, z + .01, w * .95, h * .45), (y - L * .5, z - .01, w * .8, h * .38), (y - L * .9, z - .012, w * .55, h * .32), (y - L, z - .01, w * .3, h * .2)], 8)
    for x in (-1, 1):
        for i in range(teeth):
            tube("bone", [(x * w * (.72 - .04 * i), y - L * (.35 + .58 * i / teeth), z + h * .2), (x * w * (.7 - .04 * i), y - L * (.36 + .58 * i / teeth), z + h * (.62 + .5 * (i == teeth - 1)))], [h * .16, .002], 4)
    prism("maw", [(-w * .5, z + h * .3), (w * .5, z + h * .3), (w * .4, z + h * .36), (-w * .4, z + h * .36)], y - L * .8, y - .02, None, 0)


def wolf(out):
    """A dire wolf of the roads: a heavy ruff, a grey mask, one torn ear, old bites."""
    H = (0, -.86, 1.12)
    B = quad((.5, .84), (-.38, .9), H, 1.1, ((0, .24, -.1), (0, .24, -.16)))

    def make():
        hd = loft("fur", [(-.66, 1.14, .1, .11), (-.78, 1.17, .145, .14), (-.9, 1.17, .14, .125), (-.99, 1.13, .1, .09), (-1.12, 1.1, .072, .066), (-1.26, 1.085, .06, .055), (-1.3, 1.08, .03, .03)], 10)
        cut(hd, *[ball("void", .034, T(x * .1, -.965, 1.19), 1, (1, 1.1, .7), keep=False) for x in (-1, 1)])
        for x in (-1, 1):
            ball("glow", .022, T(x * .09, -.965, 1.187), 1)
            prism("fur2", [(-.06, .0), (.08, .015), (.06, .05), (-.05, .04)], -.02, .03, T(x * .095, -.955, 1.205, rz=x * 1.1), .006)
            prism("fur2", [(-.055, 0), (.055, 0), (.03, .11), (0, .19 if x > 0 else .1), (-.035, .1)], -.018, .018, T(x * .09, -.77, 1.28, ry=x * .3, rx=-.2, rz=x * .3), .006)
            for i in range(4):   # cheek ruff
                _tuft("pale" if i % 2 else "fur2", (x * .125, -.82 + i * .02, 1.16 - i * .04), (x * .9, .5, -.6), .035, .17)
            for i in range(5):
                tube("bone", [(x * (.058 - .004 * i), -1.07 - i * .042, 1.065), (x * (.058 - .004 * i), -1.075 - i * .042, 1.03 - .022 * (i == 4))], [.011, .002], 4)
        loft("pale", [(-.98, 1.09, .075, .04), (-1.13, 1.065, .062, .035), (-1.26, 1.06, .045, .03)], 8)
        box("ink", .055, .045, .04, T(0, -1.3, 1.085), .01)
        on("head")
        _maw("fur2", H, .38, .062, .06, 4)
        on("jaw")
        loft("fur", [(-.28, .98, .19, .23), (-.45, 1.04, .175, .22), (-.62, 1.11, .145, .175), (-.74, 1.14, .11, .12)], 11, None, .012)
        for k in range(3):   # the ruff
            for i in range(11):
                a = i * TAU / 11 + k * .3
                y, z, r = -.66 + k * .13, 1.1 - k * .045, .13 + k * .025
                _tuft(("fur2", "fur", "pale")[(i + k) % 3], (r * cos(a), y, z + r * 1.15 * sin(a)), (cos(a) * .8, .9, sin(a) * .8 - .1), .045, .2)
        on("neck")
        loft("fur", [(.12, .92, .13, .16), (-.04, .89, .165, .21), (-.22, .89, .19, .245), (-.38, .93, .185, .23), (-.48, .98, .14, .17)], 12, None, .008)
        for i in range(9):
            _tuft("fur2" if i % 2 else "ink", (rnd.uniform(-.05, .05), -.42 + i * .07, 1.14 - .012 * i), (rnd.uniform(-.3, .3), .9, .4), .04, .19)
        for i in range(5):
            _tuft("pale", (rnd.uniform(-.06, .06), -.36 + i * .08, .69), (0, .5, -.8), .035, .14)
        for i in range(3):   # claw marks that healed badly
            tube("maw", [(-.176, -.27 + i * .055, 1.02), (-.198, -.25 + i * .055, .92), (-.186, -.22 + i * .055, .82)], [.003, .011, .003], 4)
        on("chest")
        loft("fur", [(.68, .87, .07, .09), (.6, .87, .14, .16), (.45, .87, .15, .175), (.28, .89, .125, .145), (.1, .92, .13, .16)], 11, None, .007)
        for i in range(6):
            _tuft("fur2", (rnd.uniform(-.04, .04), .14 + i * .08, 1.03 - .008 * i), (0, .95, .25), .034, .15)
        on("hips")
        _paws(B, "fur", "fur2", .088, .055, .13)
        a, b, c = (Vector(B[n][1]) for n in ("tail1", "tail2", "tail3"))
        for p, q, r, n in ((a, b, .06, "tail1"), (b, c, .08, "tail2"), (c, c + Vector((0, .2, -.16)), .085, "tail3")):
            tube("fur", [p, p.lerp(q, .6), q], [r * .8, r, r * (.9 if n != "tail3" else .05)], 7, None, .008)
            for i in range(5):
                _tuft("fur2" if i % 2 else "pale", p.lerp(q, i / 5) + Vector((r * .6 * cos(i * 2), 0, r * .6 * sin(i * 2))), (cos(i * 2) * .5, .8, sin(i * 2) * .5 - .4), .03, .13)
            on(n)
    creature("wolf", out, 611, B, make, quad_clips(1.1))


def bear(out):
    """A bear that dug up a churchyard: a hump of matted fur, a grave cross and arrows in its back, a coffin lid's nails and
    a dead man's chain about the neck, one side of the muzzle worn to the bone."""
    H = (0, -1.0, 1.16)
    B = quad((.62, 1.0), (-.46, 1.06), H, 1.55, ((0, .09, -.05), (0, .06, -.06)))

    def make():
        hd = loft("fur", [(-.78, 1.18, .15, .15), (-.92, 1.21, .2, .19), (-1.06, 1.2, .195, .175), (-1.17, 1.15, .13, .115), (-1.3, 1.12, .1, .088), (-1.42, 1.105, .085, .075), (-1.46, 1.1, .045, .045)], 11, None, .008)
        cut(hd, *[ball("void", .034, T(x * .125, -1.15, 1.25), 1, (1, 1.1, .75), keep=False) for x in (-1, 1)])
        loft("bone", [(-1.18, 1.135, .124, .06), (-1.3, 1.11, .098, .055), (-1.43, 1.095, .078, .05)], 8)
        for x in (-1, 1):
            ball("glow", .022, T(x * .118, -1.155, 1.247), 1)
            prism("fur2", [(-.07, .0), (.08, .015), (.06, .05), (-.05, .045)], -.02, .03, T(x * .12, -1.135, 1.265, rz=x * 1.0), .008)
            ball("fur2", .07, T(x * .165, -.9, 1.37), 1, (1, .55, 1), .004)
            ball("maw", .036, T(x * .168, -.935, 1.37), 0, (1, .5, 1))
            for i in range(6):
                tube("bone", [(x * (.084 - .004 * i), -1.2 - i * .042, 1.075), (x * (.084 - .004 * i), -1.205 - i * .042, 1.035 - .045 * (i == 5))], [.015, .002], 4)
            for i in range(4):
                _tuft("fur2", (x * .17, -.93 + i * .03, 1.2 - i * .05), (x * .8, .6, -.6), .05, .17)
        box("ink", .08, .05, .055, T(0, -1.45, 1.1), .014)
        on("head")
        _maw("fur2", H, .42, .09, .08, 5)
        on("jaw")
        loft("fur", [(-.34, 1.14, .27, .3), (-.54, 1.17, .245, .275), (-.74, 1.19, .2, .22), (-.88, 1.2, .16, .16)], 12, None, .014)
        for i in range(12):
            a = i * TAU / 12
            _tuft("fur2", (.22 * cos(a), -.66, 1.18 + .23 * sin(a)), (cos(a) * .7, .9, sin(a) * .7), .055, .19)
        _chain([(.24 * cos(a), -.7 - .05 * sin(a), 1.17 + .25 * sin(a)) for a in [i * TAU / 16 for i in range(17)]], "rust")
        _chain([(.02, -.76, .92), (.03, -.78, .85), (.02, -.77, .78), (.03, -.79, .71)], "rust")
        on("neck")
        loft("fur", [(.16, 1.04, .22, .25), (-.06, 1.05, .28, .32), (-.28, 1.09, .3, .37), (-.46, 1.12, .28, .34), (-.58, 1.14, .2, .24)], 13, None, .012)
        for i in range(26):
            y = rnd.uniform(-.5, .12)
            a = rnd.uniform(.35, math.pi - .35)
            _tuft(("fur2", "fur", "ink")[i % 3], (.28 * cos(a), y, 1.09 + .34 * sin(a)), (cos(a) * .5, .85, sin(a) * .5), .06, .2)
        M = T(.06, -.2, 1.3, ry=.3, rx=.35)   # the cross it carried off
        for q in ([(-.028, 0), (.028, 0), (.028, .52), (-.028, .52)], [(-.14, .3), (.14, .3), (.14, .355), (-.14, .355)]):
            prism("wood", q, -.022, .022, M, .005, .003)
        for x, y, l in ((-.16, -.35, .34), (-.2, -.05, .28), (.2, -.42, .3)):
            a = Vector((x, y, 1.33))
            e = a + Vector((x * .6, .12, l))
            tube("bark2", [a, e], .011, 4)
            for r in (0, 1.57):
                prism("page", [(-.03, -.09), (.0, -.11), (.03, -.09), (.03, .0), (-.03, .0)], -.003, .003, Matrix.Translation(e) @ (e - a).to_track_quat('Z', 'Y').to_matrix().to_4x4() @ T(0, 0, 0, rz=r), 0)
        on("chest")
        loft("fur", [(.88, .98, .1, .13), (.79, .99, .22, .24), (.6, 1.01, .27, .29), (.36, 1.02, .25, .27), (.12, 1.04, .22, .25)], 13, None, .012)
        for i in range(16):
            a = rnd.uniform(.35, math.pi - .35)
            _tuft(("fur2", "fur")[i % 2], (.25 * cos(a), .16 + i * .038, 1.0 + .26 * sin(a)), (cos(a) * .5, .9, sin(a) * .4), .055, .17)
        for i in range(3):   # ribs through a bare patch
            tube("bone2", [(.17, .2 + i * .08, 1.17), (.258, .21 + i * .08, 1.05), (.235, .2 + i * .08, .92)], [.012, .02, .01], 5)
        on("hips")
        _paws(B, "fur", "fur2", .15, .13, .17)
        a, b, c = (Vector(B[n][1]) for n in ("tail1", "tail2", "tail3"))
        for p, q, n in ((a, b, "tail1"), (b, c, "tail2"), (c, c + Vector((0, .05, -.05)), "tail3")):
            tube("fur2", [p, q], [.055, .05], 6, None, .006)
            on(n)
    creature("bear", out, 621, B, make, quad_clips(1.4))


CROWS = (("", (0, 0, .95), 1.0, 0.0), ("b", (-.52, .3, 1.32), .74, .37), ("c", (.5, .38, .72), .7, .71))


def crows(out):
    """Three carrion crows off one body: wings of ragged feathers, a bare bone beak, something shiny in a claw."""
    B = {"root": (None, (0, 0, 0))}
    for p, at, s, _ in CROWS:
        f = lambda x, y, z: (at[0] + x * s, at[1] + y * s, at[2] + z * s)
        B.update({p + "body": ("root", f(0, 0, 0)), p + "head": (p + "body", f(0, -.2, .12)), p + "jaw": (p + "head", f(0, -.28, .1)), p + "tail1": (p + "body", f(0, .2, .0))})
        for x, e in ((1, "l"), (-1, "r")):
            B.update({p + "wing1_" + e: (p + "body", f(x * .07, -.04, .07)), p + "wing2_" + e: (p + "wing1_" + e, f(x * .4, -.1, .16)), p + "leg_" + e: (p + "body", f(x * .05, .05, -.1))})

    def make():
        for p, at, s, _ in CROWS:
            n = len(parts)
            first = [n]

            def done(b):
                for o in parts[first[0]:]:
                    o.data.transform(Matrix.Translation(at) @ Matrix.Scale(s, 4))
                first[0] = len(parts)
                on(p + b)
            loft("ink", [(-.13, .1, .06, .07), (-.22, .14, .085, .09), (-.3, .14, .075, .075), (-.36, .125, .04, .042)], 9)
            tube("bone2", [(0, -.33, .135), (0, -.43, .125), (0, -.52, .085)], [.036, .028, .003], 5)
            for x in (-1, 1):
                ball("glow", .017, T(x * .068, -.3, .16), 1)
                _tuft("slate2", (x * .04, -.24, .2), (x * .3, .9, .5), .02, .1)
            _tuft("slate2", (0, -.22, .22), (0, .9, .5), .024, .12)
            done("head")
            tube("bone2", [(0, -.32, .1), (0, -.41, .085), (0, -.47, .07)], [.025, .018, .003], 5)
            done("jaw")
            loft("ink", [(-.18, .1, .07, .08), (-.08, .05, .115, .125), (.06, .0, .12, .12), (.18, -.02, .08, .07), (.24, -.02, .04, .035)], 10, None, .006)
            for i in range(9):
                a = i * TAU / 9
                _tuft("slate2" if i % 2 else "ink", (.09 * cos(a), -.12, .07 + .1 * sin(a)), (cos(a) * .6, .9, sin(a) * .6 - .2), .03, .13)
            for i in range(4):
                tube("maw", [(-.03 + i * .02, -.13, -.03), (-.03 + i * .02, -.1, -.06)], .008, 3)
            done("body")
            for i in range(7):
                a = (i - 3) * .16
                prism("ink" if i % 2 else "slate2", [(-.02, 0), (.02, 0), (.035, .22), (.012, .34 - .03 * abs(i - 3)), (-.03, .24)], -.004, .004, T(0, .2, -.02 - .004 * (i % 2), rz=a) @ T(0, 0, 0, rx=-1.75), 0)
            done("tail1")
            for x, e in ((-1, "r"), (1, "l")):
                a, b, c = Vector((x * .06, -.04, .07)), Vector((x * .4, -.1, .16)), Vector((x * .66, -.06, .17))
                tube("ink", [a, a.lerp(b, .5) + Vector((0, -.02, .03)), b], [.06, .045, .034], 6)
                for i in range(8):
                    q = a.lerp(b, (i + .5) / 8)
                    l = .3 + .02 * i
                    prism("ink" if i % 2 else "slate2", [(-.034, 0), (.034, 0), (.04, l * .7), (.008, l), (-.036, l * .8)], -.004, .004, Matrix.Translation(q + Vector((0, .0, -.004 * (i % 2)))) @ T(0, 0, 0, rz=-x * .06 * i) @ T(0, 0, 0, rx=-1.68), 0)
                done("wing1_" + e)
                tube("ink", [b, c], [.034, .012], 5)
                for i in range(7):
                    q = b.lerp(c, i / 6)
                    l = .42 - .012 * i - .05 * (i % 3 == 1)
                    prism("ink" if i % 2 else "slate2", [(-.03, 0), (.03, 0), (.036, l * .7), (.006, l), (-.03, l * .82)], -.004, .004, Matrix.Translation(q + Vector((0, 0, -.004 * (i % 2)))) @ T(0, 0, 0, rz=-x * (.3 + .2 * i)) @ T(0, 0, 0, rx=-1.62), 0)
                done("wing2_" + e)
                tube("bone2", [(x * .05, .05, -.09), (x * .055, .03, -.19), (x * .055, .04, -.24)], [.022, .013, .012], 5)
                for i in range(3):
                    tube("bone2", [(x * .055, .04, -.24), (x * (.055 + (i - 1) * .035), -.02, -.265), (x * (.055 + (i - 1) * .04), -.05, -.3)], [.012, .01, .002], 4)
                if x > 0:
                    if p == "":
                        rings("gold", [[Vector((.055 + r * cos(k * TAU / 9), .0 + z, -.32 + r * sin(k * TAU / 9))) for k in range(9)] for r, z in ((.035, 0), (.048, 0), (.048, .012), (.035, .012), (.035, 0))], None, 0, 0)
                    elif p == "b":
                        ball("pale", .035, T(.055, -.02, -.32), 1)
                        ball("void", .012, T(.055, -.052, -.32), 0)
                done("leg_" + e)

    def clips(arm):   # each bird flies the winged creatures' own clips, out of step with the others
        got = []
        g = globals()
        real = g["clip"]
        g["clip"] = lambda a, nm, l, f, c=12: got.append((nm, l, f, c))
        class A:
            class data:
                bones = {"body": arm.data.bones["body"]}
        try:
            fly_clips(.8, .42, .62)(A)
        finally:
            g["clip"] = real
        drop = ZDROP[0]
        for nm, l, f, c in got:
            def pose(t, f=f, nm=nm):
                out = {}
                for p, at, s, ph in CROWS:
                    u = (t + ph) % 1 if nm in ("idle", "walk") else max(0, min(1, t * 1.15 - ph * .15))
                    q = f(u)
                    root = q.pop("root", (0, 0, 0, 0, 0, 0))
                    for b, v in q.items():
                        if p + b in B:
                            out[p + b] = v
                    v = tuple(out[p + "body"]) + (0,) * (6 - len(out[p + "body"]))
                    low = v[5] * (at[2] - .1) / drop if nm == "death" else v[5]
                    out[p + "body"] = v[:3] + (v[3] + root[3] if len(root) > 3 else v[3], v[4] + (root[4] if len(root) > 3 else 0), low + (root[5] if len(root) > 3 else 0))
                return out
            clip(arm, nm, l, pose, c)
    creature("crows", out, 631, B, make, clips)


ALL = (hound, rat, beetle, mite, spider, crawler, imp, gargoyle, bat, fly, hunger, wolf, bear, crows)
