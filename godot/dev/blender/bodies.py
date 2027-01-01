"""Bodies on the shared rig. Each is drawn at a man's own proportions, then `squat` broadens it: a larger
head and hands on a sturdier frame (Mehmet picked "in between" on 2026-12-22). The clips turn bones, so they fit any
lengths (clips.py makes them). Fronts look to -y, arms stand out along x."""
import math, os
import bpy
from mathutils import Vector, Matrix
from kit import *

HERE = os.path.dirname(os.path.abspath(__file__))
# where each bone starts (the left side's; the right mirrors it)
J = {"hips": (0, 0, .98), "spine": (0, 0, 1.1), "chest": (0, 0, 1.34), "head": (0, 0, 1.66),
     "upperleg": (.115, 0, .96), "lowerleg": (.115, -.012, .53), "foot": (.115, .02, .1), "toes": (.115, -.1, .026),
     "upperarm": (.235, 0, 1.54), "lowerarm": (.52, .014, 1.54), "wrist": (.79, 0, 1.54), "hand": (.84, 0, 1.54), "handslot": (.93, 0, 1.485)}


def squat(bone, p):
    """Where a point that moves with this bone goes in the game's broader shape."""
    n = bone.partition(".")[0]
    x, y, z = p
    if n == "head":
        return Vector((x * 1.68, y * 1.68, 1.66 + (z - 1.66) * 1.6))
    if n in ("upperarm", "lowerarm", "wrist", "hand", "handslot"):
        k = 1.5 if n in ("hand", "handslot") else 1.26
        s = math.copysign(1, x)
        a = abs(x)
        if n in ("hand", "handslot"):
            a = .84 + (a - .84) * 1.25
        return Vector((s * (a + .052), y * k, 1.54 + (z - 1.54) * k))
    return Vector((x * 1.22, y * 1.22, z))


# parent, the way a bone points, and its front (what hangs on a bone in the game is placed by these)
WAY = {"root": (None, (0, 0, 1), (0, -1, 0)), "hips": ("root", (0, 0, 1), (0, -1, 0)), "spine": ("hips", (0, 0, 1), (0, -1, 0)),
       "chest": ("spine", (0, 0, 1), (0, -1, 0)), "head": ("chest", (0, 0, 1), (0, -1, 0)),
       "upperleg": ("hips", (0, 0, -1), (0, 1, 0)), "lowerleg": ("upperleg", (0, .177, -.984), (0, .984, .177)),
       "foot": ("lowerleg", (0, -.694, -.72), (0, .72, -.694)), "toes": ("foot", (0, -1, 0), (0, 0, 1)),
       "upperarm": ("chest", (1, 0, 0), (0, 0, 1)), "lowerarm": ("upperarm", (1, 0, 0), (0, 0, 1)), "wrist": ("lowerarm", (1, 0, 0), (0, 0, 1)),
       "hand": ("wrist", (1, 0, 0), (0, 0, 1)), "handslot": ("hand", (0, -1, 0), (0, 0, 1))}


def rig():
    """The rig every two-legged body shares: the bones of J, standing with the arms out."""
    a = bpy.data.armatures.new("Rig")
    arm = bpy.data.objects.new("Rig", a)
    bpy.context.scene.collection.objects.link(arm)
    bpy.context.view_layer.objects.active = arm
    bpy.ops.object.mode_set(mode='EDIT')
    for n, (parent, way, front) in WAY.items():
        for side in (("",) if n in ("root", "hips", "spine", "chest", "head") else (".l", ".r")):
            x = -1 if side == ".r" else 1
            b = a.edit_bones.new(n + side)
            p = squat(n, Vector(J[n])) if n != "root" else Vector()
            b.head = Vector((x * p.x, p.y, p.z))
            b.tail = b.head + Vector((x * way[0], way[1], way[2])) * .12
            b.align_roll(Vector(front))
            if parent:
                b.parent = a.edit_bones[parent + (side if parent + side in a.edit_bones else "")]
    bpy.ops.object.mode_set(mode='OBJECT')
    return arm


_mark = [0]
shape = [squat]   # creatures with rigs of their own are drawn as they are (creatures.py)


def on(bone):
    """Everything made since the last call moves with this bone (or, given a function of a point, with its {bone: share})."""
    for o in parts[_mark[0]:]:
        gs = {}
        for v in o.data.vertices:
            p = v.co.copy()
            ws = bone(p) if callable(bone) else {bone: 1.0}
            ws = {b: w for b, w in ws.items() if w > .001}
            t = sum(ws.values())
            v.co = sum((shape[0](b, p) * (w / t) for b, w in ws.items()), Vector())
            for b, w in ws.items():
                gs.setdefault(b, []).append((v.index, w / t))
        for b, l in gs.items():
            g = o.vertex_groups.new(name=b)
            for i, w in l:
                g.add([i], w, 'REPLACE')
    _mark[0] = len(parts)


def trunk(p):
    """A body's or a coat's trunk: hips, belly and chest in one bending skin."""
    a = max(0, min(1, (p.z - 1.0) / .14))
    b = max(0, min(1, (p.z - 1.2) / .16))
    return {"hips": 1 - a, "spine": a * (1 - b), "chest": a * b}


def drape(k=.75):
    """Skirts and robes: the hem goes with the legs, the more the lower."""
    def f(p):
        if p.z > .98:
            return trunk(p)
        d = min(1, (.98 - p.z) / .55) * k
        r = max(0, min(1, .5 + p.x / .16))
        low = max(0, min(1, (.5 - p.z) / .4)) * .5
        return {"hips": 1 - d, "upperleg.l": d * r * (1 - low), "upperleg.r": d * (1 - r) * (1 - low), "lowerleg.l": d * r * low, "lowerleg.r": d * (1 - r) * low}
    return f


def hang(p):
    """A cape: held at the shoulders, following the hips below."""
    if p.z > .95:
        return trunk(p)
    d = min(1, (.95 - p.z) / .8) * .3
    r = max(0, min(1, .5 + p.x / .3))
    return {"hips": 1 - d, "upperleg.l": d * r, "upperleg.r": d * (1 - r)}


def bone(a, b, r, col="bone", end=1.5, ends=(1, 1)):
    """A long bone: thin in the middle, knuckled at both ends."""
    a, b = Vector(a), Vector(b)
    d = b - a
    tube(col, [a, a + d * .12, a + d * .5, a + d * .88, b], [r * end, r * 1.05, r * .8, r, r * end], 6, None, .002)
    side = Vector((1, 0, 0)) if abs(d.normalized().x) < .7 else Vector((0, 1, 0))
    for p, k in ((a, ends[0]), (b, ends[1])):
        if k:
            for s in (-1, 1):
                ball(col, r * end * .95, Matrix.Translation(p + side * s * r * .85), 0 if r < .03 else 1, (1, 1, .9), .001)


def hand(x, c1, c2, k=1.0):
    """A fist closed round the grip; k: how fat its fingers are."""
    hd, sl = (Vector((x * J[n][0], J[n][1], J[n][2])) for n in ("hand", "handslot"))
    box(c1, .075, .085, .034 * k, T(hd.x + x * .04, 0, hd.z - .016), .01, .002)
    for i in range(4):   # fingers closed round the grip
        y = (i - 1.5) * .024
        c = Vector((sl.x, y, sl.z))
        P = [c + Vector((x * .052 * math.cos(q), 0, .052 * math.sin(q))) for q in (1.9, 1.0, .1, -.8, -1.8)]
        tube(c1 if i % 2 else c2, [Vector((hd.x + x * .06, y, hd.z))] + P[1:], [k * r for r in (.012, .013, .012, .012, .007)], 4)
    c = Vector((sl.x, 0, sl.z))
    tube(c1, [(hd.x + x * .01, -.045, hd.z - .01), (sl.x - x * .05, -.05, sl.z - .01), (sl.x - x * .02, -.045, sl.z - .05)], [k * r for r in (.014, .013, .006)], 4)


def claw(x, c1, c2, curl=1.0):
    """An open hand, palm down; curl: how far its fingers hook."""
    hd = Vector((x * J["hand"][0], J["hand"][1], J["hand"][2]))
    box(c1, .075, .085, .03, T(hd.x + x * .04, 0, hd.z - .014), .01, .002)
    for i in range(4):
        y, l = (i - 1.5) * .026, (.85, 1, .95, .75)[i]
        tube(c1 if i % 2 else c2, [(hd.x + x * a * l, y * w, hd.z - d * curl) for a, w, d in ((.06, 1, 0), (.11, 1.35, -.008), (.155, 1.65, .018), (.18, 1.8, .06))], [.013, .014, .012, .004], 4)
    tube(c1, [(hd.x + x * .01, -.045, hd.z - .01), (hd.x + x * .05, -.09, hd.z - .02 * curl), (hd.x + x * .09, -.1, hd.z - .05 * curl)], [.014, .013, .005], 4)


def bones(eyes=True, curl=None):
    """The bare skeleton; with a curl its left hand is open (claw)."""
    # skull
    skull(T(0, .015, 1.66), "bone", .37, True, 2)
    for x in (-1, 1):   # a light far back in each socket, temples
        if eyes:
            ball("glow", .031, T(x * .061, -.128, 1.866), 1)
        box("bone2", .03, .13, .05, T(x * .125, -.02, 1.79), .008)
    on("head")
    for i in range(3):
        box("bone2" if i % 2 else "bone", .075, .08, .038, T(0, .03, 1.545 + i * .042), .012, .002, .9)
    # collar bones, breastbone, ribs, shoulder blades, upper spine
    for x in (-1, 1):
        tube("bone", [(x * .02, -.12, 1.5), (x * .11, -.1, 1.545), (x * .22, -.0, 1.55)], [.02, .017, .024], 5)
        prism("bone2", [(x * .06, 1.52), (x * .19, 1.53), (x * .15, 1.4), (x * .09, 1.29)], .095, .118, None, .006, .002)
        for i in range(5):
            z = 1.49 - i * .062
            w = (.125, .158, .17, .165, .145)[i]
            f = (-.115, -.135, -.14, -.125, -.08)[i]
            tube("bone", [(x * .025, .085, z + .02), (x * w * .72, .09, z + .012), (x * w, .015, z - .012), (x * w * .86, f * .62, z - .035), (x * (.04 if i < 4 else .09), f, z - .04)], [.017, .017, .018, .016, .013], 4, None, .001)
    prism("bone", [(-.032, 1.515), (.032, 1.515), (.022, 1.38), (.026, 1.27), (0, 1.22), (-.026, 1.27), (-.022, 1.38)], -.15, -.122, None, .006)
    for i in range(5):
        box("bone2" if i % 2 else "bone", .07, .08, .045, T(0, .075, 1.27 + i * .055), .012, .002, .9)
        box("bone2", .02, .05, .025, T(0, .125, 1.275 + i * .055, rx=.4), 0)
    on("chest")
    for i in range(4):
        box("bone2" if i % 2 else "bone", .072, .082, .045, T(0, .055 - .004 * i, 1.055 + i * .053), .012, .002, .9)
    on("spine")
    # pelvis
    for x in (-1, 1):
        prism("bone", [(x * .02, .95), (x * .06, .89), (x * .115, .92), (x * .17, 1.04), (x * .13, 1.085), (x * .05, 1.035), (x * .02, 1.04)], -.035, .06, T(0, 0, 0), .012, .003)
        ball("bone2", .042, T(x * .115, 0, .955), 1)
    box("bone2", .09, .09, .12, T(0, .03, .93), .02, .003, 1.2)
    on("hips")
    for x, s in ((-1, "r"), (1, "l")):
        h, k, f, t = (Vector((x * J[n][0], J[n][1], J[n][2])) for n in ("upperleg", "lowerleg", "foot", "toes"))
        bone(h, k + Vector((0, 0, .02)), .03)
        on("upperleg." + s)
        bone(k - Vector((0, 0, .02)), f, .025, ends=(1, 0))
        tube("bone2", [k + Vector((x * .035, .02, -.04)), f + Vector((x * .03, .01, .01))], [.012, .014], 4)
        ball("bone", .032, T(k.x, k.y - .045, k.z), 0, (1, .6, 1.2))
        on("lowerleg." + s)
        box("bone2", .07, .1, .07, T(f.x, f.y + .03, .012), .015, .002, .8)
        for i in range(3):
            tube("bone", [(f.x + (i - 1) * .016, f.y, .075), (f.x + (i - 1) * .03, t.y, .03)], [.015, .013], 4)
        on("foot." + s)
        for i in range(3):
            tube("bone", [(f.x + (i - 1) * .031, t.y, .03), (f.x + (i - 1) * .036, t.y - .06, .03), (f.x + (i - 1) * .037, t.y - .1, .012)], [.014, .013, .005], 4)
        on("toes." + s)
        a, e, w, hd, sl = (Vector((x * J[n][0], J[n][1], J[n][2])) for n in ("upperarm", "lowerarm", "wrist", "hand", "handslot"))
        bone(a, e - Vector((x * .015, 0, 0)), .025)
        on("upperarm." + s)
        for y in (-.016, .018):
            tube("bone" if y < 0 else "bone2", [e + Vector((x * .01, y * .8, 0)), (e + w) / 2 + Vector((0, y * 1.7, 0)), w + Vector((0, y, 0))], [.022, .013, .018], 5)
        on("lowerarm." + s)
        box("bone2", .05, .06, .035, T(w.x + x * .02, 0, w.z - .018), .01)
        on("wrist." + s)
        if x > 0 and curl is not None:
            claw(x, "bone", "bone2", curl)
        else:
            hand(x, "bone", "bone2")
        on("hand." + s)


def rag(col, pts, y0, y1, M=None):
    return prism(col, pts, y0, y1, M, 0, .006)


def skin(col, rows, n=12, M=None, jit=.003, torn=0.0, fold=()):
    """A closed skin round the body from (z, half width, half depth, y, x) rows; torn frays its first row, fold pleats rows."""
    P = []
    for k, r in enumerate(rows):
        z, rx, ry, oy, ox = (*r, 0, 0)[:5]
        f = fold[k] if k < len(fold) else 0
        P.append([Vector((ox + (rx + (f if i % 2 else -f)) * math.cos(i * math.tau / n), oy + (ry + (f if i % 2 else -f)) * math.sin(i * math.tau / n), z + (rnd.uniform(0, torn) if k == 0 else 0))) for i in range(n)])
    return rings(col, P, M, 0, jit)


def sleeve(col, x, rows, n=8, jit=.002, torn=0.0):
    """A skin along an arm from (reach, half depth, half height, drop) rows."""
    P = [[Vector((x * (r[0] + (rnd.uniform(-torn, torn) if k == len(rows) - 1 else 0)), r[1] * math.cos(i * math.tau / n), 1.54 - (r[3] if len(r) > 3 else 0) + r[2] * math.sin(i * math.tau / n))) for i in range(n)] for k, r in enumerate(rows)]
    return rings(col, P, None, 0, jit)


def sheet(col, rows, thick=.014, torn=0.0):
    """A hanging cloth: rows of points from its foot up."""
    P = []
    for k, r in enumerate(rows):
        r = [Vector(p) + Vector((0, 0, rnd.uniform(0, torn) if k == 0 else 0)) for p in r]
        P.append(r + [p + Vector((0, -thick, 0)) for p in reversed(r)])
    return rings(col, P, None, 0, .003)


def cape(col, w0, w1, z0, z1, y0, y1, torn=.12, n=9, wave=.03, rows=5):
    """From the shoulders (half width w1, height z1) down to a frayed hem (w0, z0)."""
    R = []
    for k in range(rows + 1):
        t = k / rows
        w = w0 + (w1 - w0) * t ** .7
        R.append([(w * (2 * i / (n - 1) - 1), y0 + (y1 - y0) * t ** .6 + (wave * (1 - t * .7) if i % 2 else 0) - (.5 * w * abs(2 * i / (n - 1) - 1) ** 3 * (.5 + t * .5)), z0 + (z1 - z0) * t) for i in range(n)])
    return sheet(col, R, .014, torn)


def cowl(col, M, s=1.0, deep="void", w=.31, peak=.12):
    """An open hood, dark inside."""
    M = M @ Matrix.Scale(s, 4)
    h = rings(col, [[Vector((r * math.cos(i * math.tau / 12), oy + r * 1.08 * math.sin(i * math.tau / 12), z)) for i in range(12)] for z, r, oy in ((-.03, .25, .01), (.08, .275, .01), (.22, .285, .01), (.36, .25, .03), (.48, .165, .06), (.57, .05, .06 + peak))], M, 0, .006)
    cut(h, prism(deep, arch(w, .22, .9, 3, -.06), -.6, -.1, M, 0, keep=False))
    a = arch(w + .07, .22, .9, 5, -.05)   # its rolled edge
    tube(col, [M @ Vector((x, -.255 - .0 * z + .12 * max(0, z - .2), z)) for x, z in a[1:] + a[:1]], .026 * s, 5)
    return h


def face(col, dark, M=None, eyes=True, gaunt=0.0, z=1.66):
    """A living (or lately living) head: heavy brow, broken nose, a mouth pressed shut."""
    M = M or Matrix()
    g = gaunt
    o = skin(col, [(z - .02, .05, .055, .01), (z + .02, .075, .095, -.03), (z + .075, .1 - .012 * g, .12, -.018), (z + .15, .118 - .02 * g, .133, 0), (z + .22, .114, .128, .012), (z + .275, .08, .092, .02), (z + .3, .03, .035, .02)], 10, M, .002)
    cut(o, *[ball("void", .036 + .006 * g, M @ T(x * .048, -.128, z + .148), 1, (1.1, .9, .75), keep=False) for x in (-1, 1)])
    for x in (-1, 1):
        prism(col, [(x * .012, z + .168), (x * .095, z + .19), (x * .09, z + .215), (x * .014, z + .196)], -.15, -.1, M, .006)
        if eyes:
            ball("glow", .02, M @ T(x * .048, -.116, z + .148), 1)
        prism(dark, [(x * .055, z + .115), (x * .1, z + .13), (x * .092, z + .085), (x * .062, z + .05)], -.112 + .02 * (1 - g), -.07, M, .004)   # cheekbone
        prism(col, [(-.02, .02), (.024, .05), (.03, .1), (-.012, .085)], -.012, .012, M @ T(x * .118, .01, z + .07, rz=x * 1.4), .004)   # ear
    prism(col, [(-.014, z + .17), (.014, z + .17), (.027, z + .095), (-.027, z + .095)], -.168, -.12, M, .008, .002)
    prism("void", [(-.045, z + .048), (0, z + .056), (.045, z + .046), (0, z + .038)], -.13, -.1, M, 0)
    return o


def legs(cloth, boot, boot2, z_top=.99, thick=1.0, bare=None):
    """Trousers and boots."""
    k = thick
    for x, s in ((-1, "r"), (1, "l")):
        rows = [(.5, .062 * k, .068 * k, -.01), (.62, .07 * k, .078 * k, -.004), (.8, .082 * k, .09 * k, 0), (z_top, .085 * k, .092 * k, .005)]
        rings(cloth, [[Vector((x * .115 + a * math.cos(i * math.tau / 8), oy + b * math.sin(i * math.tau / 8), z)) for i in range(8)] for z, a, b, oy in rows], None, 0, .004)
        on("upperleg." + s)
        c = bare or cloth
        rings(c, [[Vector((x * .115 + a * math.cos(i * math.tau / 8), oy + a * 1.1 * math.sin(i * math.tau / 8), z)) for i in range(8)] for z, a, oy in ((.26, .048 * k, .012), (.4, .062 * k, .012), (.55, .06 * k, -.012))], None, 0, .003)
        rows = [(.05, .05, .058, .014), (.12, .048, .055, .014), (.24, .06, .068, .014), (.33, .072, .078, .012), (.35, .064, .07, .012)]
        rings(boot, [[Vector((x * .115 + a * math.cos(i * math.tau / 8), oy + b * math.sin(i * math.tau / 8), z)) for i in range(8)] for z, a, b, oy in rows], None, 0, .003)
        for z in (.15, .25):   # straps
            rings(boot2, [[Vector((x * .115 + .066 * math.cos(i * math.tau / 8), .013 + .074 * math.sin(i * math.tau / 8), z + d + .008 * math.cos(i * 2.4))) for i in range(8)] for d in (0, .028)])
        on("lowerleg." + s)
        box(boot, .1, .17, .085, T(x * .115, .0, .012), .016, .003, .82)
        box(boot2, .108, .2, .022, T(x * .115, -.004, 0), .004)
        on("foot." + s)
        box(boot, .1, .1, .062, T(x * .118, -.125, .012), .02, .003, .8)
        box(boot2, .106, .11, .02, T(x * .118, -.122, 0), .004)
        on("toes." + s)


def arms(cloth, glove, glove2, thick=1.0, cuff=None, fore=None):
    k = thick
    for x, s in ((-1, "r"), (1, "l")):
        sleeve(cloth, x, [(.17, .075 * k, .08 * k), (.25, .074 * k, .078 * k), (.38, .06 * k, .062 * k), (.53, .052 * k, .054 * k)], 8, .003)
        on("upperarm." + s)
        sleeve(fore or cloth, x, [(.5, .05 * k, .052 * k), (.6, .055 * k, .056 * k), (.72, .044 * k, .045 * k), (.8, .036 * k, .036 * k)], 8, .003)
        if cuff:
            sleeve(cuff, x, [(.62, .06 * k, .062 * k), (.64, .066 * k, .068 * k), (.77, .05 * k, .052 * k), (.79, .044 * k, .046 * k)], 8)
        on("lowerarm." + s)
        sleeve(glove, x, [(.77, .036, .034), (.85, .038, .03)], 6)
        on("wrist." + s)
        hand(x, glove, glove2, 1.45)
        on("hand." + s)


def belt(col, z=1.04, rx=.19, ry=.135, h=.055, buckle="steel", n=12):
    rings(col, [[Vector((rx * math.cos(i * math.tau / n), .01 + ry * math.sin(i * math.tau / n), z + d + .006 * math.sin(i * 1.9))) for i in range(n)] for d in (0, h)])
    if buckle:
        box(buckle, .075, .025, .075, T(0, .01 - ry - .006, z - .01), .01)
        box("void", .035, .03, .035, T(0, .008 - ry - .008, z + .01), 0)


def strap(col, z, rx, ry, tilt, w=.05, n=12):
    """A belt slung over one shoulder."""
    return rings(col, [[Vector((rx * math.cos(i * math.tau / n), .012 + ry * math.sin(i * math.tau / n), z + tilt * math.cos(i * math.tau / n) + d)) for i in range(n)] for d in (-w / 2, w / 2)])


def pouch(col, x, y, z, s=1.0, rz=0.0):
    M = T(x, y, z, rz=rz, s=s)
    box(col, .09, .06, .09, M, .014, .003, .9)
    box("leather" if col != "leather" else "bark", .096, .066, .035, M @ T(0, 0, .062), .008)
    ball("iron", .012, M @ T(0, -.036, .066), 0)


def spaulder(col, col2, x, n=3, s=1.0, spike=False):
    """Plates lapped over a shoulder."""
    for k in range(n):
        rings(col if k % 2 else col2, [[Vector((x * q, s * .125 * f * math.cos(a), z + s * .105 * f * math.sin(a))) for a in [math.pi * (i / 6 * 1.3 - .15) for i in range(7)]] + [Vector((x * q, 0, z - .02))] for q, z, f in ((.17 + k * .062, 1.565 - k * .014, 1.02 - k * .09), (.262 + k * .062, 1.545 - k * .014, 1.1 - k * .09))], None, 0, .002)
    if spike:
        for i, h in ((0, .15), (1, .1)):
            tube(col2, [(x * (.23 + i * .07), .0, 1.64 - i * .02), (x * (.26 + i * .1), .0, 1.65 + h)], [.028, .002], 5)


def body(name, out, seed, make, **k):
    reset(seed)
    _mark[0] = 0
    shape[0] = squat
    arm = rig()
    make()
    assert _mark[0] == len(parts), "parts of %s without a bone" % name

    def bind(o):
        o.parent = arm
        o.modifiers.new("Armature", 'ARMATURE').object = arm
    finish(name, out + "/" + name + ".glb", **{**dict(moss=0, grime=.3, dist=.3, shade=.68, scars=.16, rig=bind, glow=True, gain=1.35, seed=seed % 17), **k})


# ---------------------------------------------------------------- your dead

def skeleton_warrior(out):
    """What is left of a soldier: a horned iron helm, one good pauldron, a belt and a torn tabard."""
    def make():
        bones()
        H = T(0, .015, 1.66)
        prof = ((.235, .172, 0), (.27, .166, .003), (.33, .13, .01), (.375, .075, .016), (.395, .03, .02))
        rings("iron", [[Vector((r * math.cos(i * math.tau / 12), oy + r * 1.1 * math.sin(i * math.tau / 12), z)) for i in range(12)] for z, r, oy in prof], H, 0, .003)
        rings("steel", [[Vector((r * math.cos(i * math.tau / 12), r * 1.1 * math.sin(i * math.tau / 12), z)) for i in range(12)] for z, r in ((.228, .172), (.235, .19), (.268, .188), (.276, .168))], H)
        for i in range(8):
            a = (i + .5) * math.tau / 8
            ball("steel", .013, H @ T(.19 * math.cos(a), .208 * math.sin(a), .252), 0)
        box("steel", .032, .03, .14, H @ T(0, -.193, .13), .008)   # nasal
        box("steel", .035, .34, .035, H @ T(0, 0, .355), .01, .003, .7)
        for x in (-1, 1):   # cheek plates, horns
            prism("iron", [(-.05, .25), (.07, .25), (.055, .06), (.0, .0), (-.035, .1)], -.012, .012, H @ T(x * .16, -.03, 0, rz=x * math.pi / 2), .005)
            hp = [(x * .15, 0, .28), (x * .25, .0, .29), (x * .31, -.02, .38), (x * (.3 if x > 0 else .315), -.05, .51 if x > 0 else .42)]
            tube("bone2", hp, [.045, .038, .027, .003 if x > 0 else .02], 6, H, .002)
            for q in (0, .055):
                tube("iron", [(x * (.15 + q), 0, .28 + q * .1), (x * (.18 + q), 0, .285 + q * .1)], [.055 - q * .15, .052 - q * .15], 6, H)
        on("head")
        rag("wine", [(-.15, 1.53), (-.06, 1.55), (.02, 1.45), (.05, 1.3), (.1, 1.2), (.03, 1.13), (-.02, 1.22), (-.07, 1.1), (-.12, 1.19), (-.17, 1.14), (-.165, 1.35)], -.178, -.162)
        rag("wine", [(-.16, 1.54), (.16, 1.54), (.17, 1.3), (.13, 1.08), (.07, 1.17), (0, 1.02), (-.06, 1.14), (-.14, 1.05), (-.17, 1.3)], .15, .166)
        strap("leather", 1.4, .19, .175, .16)
        box("iron", .06, .02, .06, T(.0, -.175, 1.37, ry=-.6), .008)
        on("chest")
        spaulder("iron", "steel", 1, 3, 1.0, True)
        on("upperarm.l")
        for x, s in ((-1, "r"), (1, "l")):
            sleeve("leather", x, [(.6, .048, .048), (.62, .054, .054), (.74, .046, .046), (.755, .04, .04)], 7)
            box("iron", .1, .02, .05, T(x * .68, -.052, 1.515), .006)
            for q in (.63, .72):
                sleeve("rust", x, [(q, .057, .057), (q + .018, .056, .056)], 7)
            on("lowerarm." + s)
            rings("iron", [[Vector((x * .115 + r * math.cos(i * math.tau / 7), r * math.sin(i * math.tau / 7), z)) for i in range(7)] for z, r in ((.17, .05), (.2, .056), (.42, .066), (.47, .052))])
            prism("steel", [(-.045, .42), (.045, .42), (.05, .5), (0, .58), (-.05, .5)], -.085, -.055, T(x * .115), .008)
            for z in (.23, .36):
                rings("leather", [[Vector((x * .115 + r * math.cos(i * math.tau / 7), r * math.sin(i * math.tau / 7), z + d)) for i in range(7)] for d, r in ((0, .064), (.022, .068))])
            on("lowerleg." + s)
        belt("leather", 1.03, .185, .125)
        for x in (-1, 1):   # hanging plates at the hips
            for i in range(2):
                box("iron" if i else "steel", .02, .115, .11, T(x * (.19 + i * .006), .01, .93 - i * .1), .006, .003, .95)
        on("hips")
        rag("wine", [(-.1, 1.04), (.09, 1.04), (.11, .78), (.05, .62), (.02, .7), (-.03, .52), (-.07, .66), (-.12, .58)], -.135, -.12)
        rag("wine", [(-.13, 1.04), (.13, 1.04), (.16, .7), (.09, .6), (.03, .72), (-.04, .5), (-.09, .64), (-.16, .56)], .13, .145)
        on(drape(.55))
    body("skeleton_warrior", out, 301, make)


def _chain(pts, col="iron", M=None):
    """Links between points."""
    for i, (a, b) in enumerate(zip(pts, pts[1:])):
        a, b = Vector(a), Vector(b)
        d = b - a
        q = d.to_track_quat('X', 'Z').to_matrix().to_4x4()
        box(col if i % 3 else "rust", d.length * 1.2, .034 if i % 2 else .014, .014 if i % 2 else .034, (M or Matrix()) @ Matrix.Translation(a + d / 2) @ q, .004)


def skeleton_minion(out):
    """Fresh out of the ground: grave wrappings, a rope for a belt, a shroud still on one shoulder, the skull staved in."""
    def make():
        bones()
        H = T(0, .015, 1.66)
        prism("void", [(-.03, .33), (.02, .37), (.05, .33), (.03, .27), (-.01, .29)], -.02, .03, H @ T(.1, -.09, .0, rz=.7, rx=-.3), 0)
        for a, b in (((.12, -.1, .33), (.15, -.03, .27)), ((.09, -.12, .3), (.13, -.1, .22))):
            tube("void", [a, b], .008, 4, H)
        on("head")
        strap("page", 1.4, .185, .17, .15, .1)
        strap("page", 1.36, .182, .168, .11, .06)
        rag("page", [(-.17, 1.5), (-.05, 1.42), (-.02, 1.3), (-.08, 1.16), (-.11, 1.26), (-.16, 1.12), (-.18, 1.3)], .15, .163)
        on("chest")
        sleeve("page", -1, [(.17, .07, .08), (.24, .075, .08), (.33, .05, .05), (.36, .04, .055)], 8, .005, .02)
        on("upperarm.r")
        for x, s in ((-1, "r"), (1, "l")):   # wound cloth, a broken shackle
            for q in ((.58, .66, .73) if x > 0 else (.7,)):
                sleeve("page" if x > 0 else "iron", x, [(q, .046, .046), (q + .035, .044, .046, .004)], 7)
            if x < 0:
                _chain([(-.72, -.0, 1.49 - i * .045) for i in range(4)])
            on("lowerarm." + s)
            for z in ((.2, .27, .33) if x < 0 else (.24,)):
                rings("page", [[Vector((x * .115 + .047 * math.cos(i * math.tau / 7), .01 + .045 * math.sin(i * math.tau / 7), z + d + .008 * math.sin(i * 2))) for i in range(7)] for d in (0, .035)])
            on("lowerleg." + s)
        for d in (0, .03):
            belt("string", 1.03 + d, .183 - d * .1, .12, .026, None)
        tube("string", [(.06, -.12, 1.05), (.08, -.14, .95), (.07, -.135, .84)], [.014, .013, .016], 5)
        tube("string", [(.05, -.12, 1.05), (.035, -.14, .97), (.03, -.135, .9)], [.014, .013, .016], 5)
        on("hips")
        rag("bark2", [(-.13, 1.05), (.12, 1.05), (.13, .82), (.07, .72), (.03, .8), (-.02, .64), (-.07, .76), (-.13, .68)], -.125, -.111)
        rag("bark2", [(-.14, 1.05), (.14, 1.05), (.16, .76), (.08, .8), (.02, .62), (-.05, .74), (-.1, .6), (-.16, .72)], .125, .139)
        on(drape(.55))
    body("skeleton_minion", out, 311, make)


def skeleton_guard(out):
    """A levy who died in his kettle hat: rotten gambeson, a mail collar, a tin cup still on his belt."""
    def make():
        bones()
        H = T(0, .015, 1.66)
        rings("iron", [[Vector((r * math.cos(i * math.tau / 12), r * 1.08 * math.sin(i * math.tau / 12), z + .012 * math.sin(i * 1.7) * (r > .2))) for i in range(12)] for z, r in ((.2, .235), (.222, .243), (.285, .178), (.35, .155), (.4, .095), (.42, .02))], H, 0, .004)
        rings("rust", [[Vector((r * math.cos(i * math.tau / 12), r * 1.08 * math.sin(i * math.tau / 12), z)) for i in range(12)] for z, r in ((.288, .186), (.312, .18))], H)
        for x in (-1, 1):
            tube("leather", [(x * .165, -.02, .26), (x * .15, -.08, .06), (x * .04, -.15, -.035)], .012, 4, H)
        on("head")
        skin("iron", [(1.44, .2, .15, .01), (1.5, .205, .155, .01), (1.6, .1, .1, .01), (1.63, .085, .09, .01)], 14, None, .006, .0, (.008, .006, .004))
        g = skin("bark2", [(1.02, .17, .13, .01), (1.14, .168, .128, .01), (1.3, .182, .15, .0), (1.47, .185, .148, .005)], 12, None, .004, 0, (.004, .004, .004, .003))
        cut(g, prism("void", [(.05, 1.16), (.13, 1.2), (.15, 1.36), (.09, 1.33), (.06, 1.27)], -.5, -.05, None, 0, keep=False))
        for i in range(3):   # ribs through the hole
            tube("bone", [(.03, -.115, 1.2 + i * .05), (.1, -.12, 1.215 + i * .05), (.17, -.07, 1.235 + i * .05)], .014, 4)
        for i in range(5):
            ball("iron", .012, T(-.02, -.155, 1.08 + i * .07), 0)
        strap("leather", 1.32, .2, .17, .15)
        on(trunk)
        for x, s in ((-1, "r"), (1, "l")):
            sleeve("bark2", x, [(.18, .078, .078), (.28, .074, .074), (.4, .062, .066), (.44, .052, .07)], 8, .004, .02)
            on("upperarm." + s)
            sleeve("leather", x, [(.62, .046, .046), (.64, .05, .05), (.75, .044, .044), (.76, .038, .038)], 7)
            on("lowerarm." + s)
            rings("leather", [[Vector((x * .115 + r * math.cos(i * math.tau / 8), .012 + r * 1.08 * math.sin(i * math.tau / 8), z)) for i in range(8)] for z, r in ((.06, .046), (.13, .044), (.24, .056), (.26, .06), (.3, .05))], None, 0, .003)
            on("lowerleg." + s)
            if x > 0:
                box("leather", .1, .19, .07, T(x * .115, .0, .012), .016, .003, .8)
                on("foot." + s)
        belt("leather", 1.02, .185, .143)
        pouch("leather", .15, -.09, .95, .9, .5)
        tube("steel", [(-.17, -.07, .92), (-.17, -.07, 1.0)], [.03, .035], 7)
        on("hips")
        skin("bark2", [(.74, .2, .155, .01), (.88, .185, .143, .01), (1.05, .175, .132, .01)], 14, None, .004, .09, (.014, .01, .003))
        on(drape(.6))
    body("skeleton_guard", out, 317, make)


def skeleton_rogue(out):
    """A cutthroat who never stopped: a deep hood, a scarf over the teeth, knives across the ribs."""
    def make():
        bones()
        cowl("reap", T(0, .012, 1.64), .77, w=.3)
        for x in (-1, 1):
            ball("glow", .034, T(x * .061, -.15, 1.862), 1)
        skin("reap", [(1.6, .11, .13, .0), (1.65, .15, .165, -.005), (1.71, .13, .15, -.02), (1.74, .1, .12, -.02)], 10, None, .006)
        on("head")
        skin("reap", [(1.4, .205, .16, .015), (1.48, .23, .17, .012), (1.56, .19, .14, .01), (1.63, .11, .115, .01)], 12, None, .006, .06, (.01, .008))
        strap("leather", 1.32, .186, .165, .15)
        strap("leather", 1.32, .188, .167, -.15)
        for i in range(4):   # throwing knives
            M = T(-.1 + i * .06, -.175, 1.4 - i * .055, ry=.75)
            box("iron", .022, .012, .1, M @ T(0, 0, -.06), .003, 0, .6)
            box("leather", .02, .02, .05, M @ T(0, 0, .04), .004)
        on("chest")
        cape("reap", .24, .17, .42, 1.52, .23, .13, .22, 9, .03)
        on(hang)
        for x, s in ((-1, "r"), (1, "l")):
            for q in (.57, .62, .67, .72):
                sleeve("leather", x, [(q, .047 - (q - .57) * .06, .047), (q + .042, .045 - (q - .57) * .06, .045, .003)], 7)
            on("lowerarm." + s)
            for z in (.12, .18, .24, .3, .36):
                rings("leather", [[Vector((x * .115 + r * math.cos(i * math.tau / 7), .01 + r * math.sin(i * math.tau / 7), z + d + .008 * math.sin(i * 2 + z * 9))) for i in range(7)] for d, r in ((0, .043 + z * .03), (.045, .046 + z * .03))])
            on("lowerleg." + s)
        belt("leather", 1.03, .182, .122)
        pouch("leather", -.15, -.085, .96, .8, -.5)
        ball("bone", .035, T(.14, -.1, .98), 1)
        on("hips")
        rag("black", [(-.12, 1.05), (.12, 1.05), (.14, .8), (.08, .66), (.04, .76), (-.02, .56), (-.08, .7), (-.14, .62)], -.13, -.116)
        rag("black", [(-.14, 1.05), (.14, 1.05), (.17, .7), (.08, .74), (.02, .58), (-.05, .7), (-.16, .6)], .125, .139)
        on(drape(.55))
    body("skeleton_rogue", out, 331, make)


def _candle(x, y, z, h, M=None, r=.016):
    M = M or Matrix()
    tube("page", [(x, y, z), (x, y, z + h * .6), (x, y, z + h)], [r * 1.3, r, r * .9], 6, M)
    ball("glow", r * .8, M @ T(x, y, z + h + r * 1.1), 0, (1, 1, 1.9))


def skeleton_mage(out):
    """A dead priest: candles burning on the skull, a collar of ribs, a robe worn to strips, a book chained to the hip."""
    def make():
        bones()
        H = T(0, .015, 1.66)
        rings("iron", [[Vector((r * math.cos(i * math.tau / 12), r * 1.08 * math.sin(i * math.tau / 12), z)) for i in range(12)] for z, r in ((.265, .168), (.27, .178), (.3, .174), (.302, .16))], H)
        for i in range(7):
            a = i * math.tau / 7 + .25
            _candle(.155 * math.cos(a), .165 * math.sin(a), .3, (.1, .06, .13, .08, .11, .05, .09)[i], H)
            tube("page", [(.17 * math.cos(a), .18 * math.sin(a), .31), (.176 * math.cos(a), .19 * math.sin(a), .22)], [.014, .006], 4, H)
        on("head")
        skin("leaf2", [(1.4, .21, .16, .012), (1.5, .235, .165, .01), (1.57, .17, .13, .01), (1.62, .1, .105, .01)], 12, None, .005, .05, (.012, .01, .004))
        for i in range(9):   # the collar of ribs, open at the throat
            a = math.radians(-60 + i * 37.5)
            d = Vector((math.cos(a), math.sin(a), 0))
            tube("bone" if i % 2 else "bone2", [d * .13 + Vector((0, .02, 1.55)), d * .23 + Vector((0, .02, 1.6)), d * .27 + Vector((0, .02, 1.73 - .02 * (i % 2)))], [.02, .018, .004], 5)
        on("chest")
        skin("leaf", [(.98, .165, .13, .01), (1.12, .15, .12, .01), (1.3, .182, .15, 0), (1.47, .19, .15, .005)], 14, None, .004, 0, (.008, .006, .006, .004))
        rag("gold", [(-.075, 1.5), (-.025, 1.5), (-.03, 1.02), (-.08, 1.02)], -.172, -.155)
        rag("gold", [(.075, 1.5), (.025, 1.5), (.03, 1.02), (.08, 1.02)], -.172, -.155)
        on(trunk)
        skin("leaf", [(.1, .25, .23, .02), (.4, .225, .2, .015), (.75, .195, .16, .01), (1.04, .165, .13, .01)], 16, None, .005, .2, (.022, .02, .012, .006))
        for x in (-1, 1):
            rag("gold", [(x * .035, 1.04), (x * .085, 1.04), (x * .1, .56), (x * .07, .5), (x * .045, .57)], -.2, -.184, T(0, .02, 0))
        on(drape(.8))
        for x, s in ((-1, "r"), (1, "l")):
            sleeve("leaf", x, [(.17, .08, .085), (.3, .082, .09, .01), (.42, .082, .1, .02), (.55, .08, .11, .03)], 9, .005)
            on("upperarm." + s)
            sleeve("leaf", x, [(.52, .078, .105, .028), (.64, .09, .15, .07), (.74, .1, .2, .12)], 9, .005, .03)
            sleeve("leaf2", x, [(.68, .098, .178, .096), (.72, .104, .198, .114)], 9)
            on("lowerarm." + s)
        belt("string", 1.02, .182, .142, .03, None)
        box("leather", .05, .13, .17, T(.21, -.02, .78, ry=-.08), .01)
        box("page", .036, .115, .15, T(.212, -.034, .79, ry=-.08), 0)
        _chain([(.19, -.02, 1.03), (.2, -.02, .99), (.205, -.02, .95)])
        ball("bone", .036, T(-.17, -.09, .96), 1)
        on("hips")
    body("skeleton_mage", out, 341, make)


def skeleton_mender(out):
    """The wake-keeper: a wheel of candles lying on her linen wimple, a wide pleated robe, a stained apron, bandages at the hip."""
    def make():
        bones(True, .35)
        for o in parts:   # her head hangs forward a little
            if "head" in o.vertex_groups:
                o.data.transform(T(0, -.05, 0))
        w = skin("page", [(1.6, .115, .125, 0), (1.65, .15, .165, -.005), (1.75, .178, .19, -.008), (1.87, .188, .2, -.005), (1.96, .165, .178, -.005), (2.02, .1, .11, -.008), (2.045, .03, .03, -.01)], 14, None, .004, 0, (.006, .008, .004))
        cut(w, prism("void", [(x, z + 1.66) for x, z in arch(.25, .2, .9, 4, .01)], -.6, -.02, None, 0, keep=False))
        tube("canvas", [(x, -.19 + .05 * (z > .3) + .03 * (z < .05), z + 1.66) for x, z in (lambda a: a[1:] + a[:1])(arch(.27, .2, .9, 4, .0))], .016, 5)
        W = T(0, -.015, 2.005, rx=.08)   # the wheel
        n = 14
        rings("iron", [[Vector((r * math.cos(i * math.tau / n), r * math.sin(i * math.tau / n), z)) for r, z in ((.165, 0), (.21, 0), (.21, .034), (.165, .034))] for i in list(range(n)) + [0]], W)
        for i in range(2):
            box("iron", .36, .034, .024, W @ T(0, 0, .024, rz=i * math.pi / 2 + .3), 0)
        ball("rust", .038, W @ T(0, 0, .044), 1, (1, 1, .7))
        for i in range(7):
            a = i * math.tau / 7 + .25
            c, s = math.cos(a), math.sin(a)
            _candle(.187 * c, .187 * s, .03, (.1, .055, .12, .07, .11, .045, .085)[i], W, .024)
            tube("page", [(.2 * c, .2 * s, .042), (.219 * c, .219 * s, .02), (.217 * c, .217 * s, -.05 - .025 * (i % 3))], [.022, .019, .006], 4, W)
        on("head")
        skin("page", [(.98, .195, .16, .01), (1.12, .183, .148, .01), (1.3, .192, .158, .002), (1.45, .198, .156, .005), (1.54, .15, .12, .01), (1.6, .09, .1, .01)], 14, None, .004, 0, (.006, .005, .005, .004))
        on(trunk)
        skirt = [(.05, .34, .3, .02), (.32, .312, .27, .018), (.65, .262, .222, .014), (.88, .22, .182, .01), (1.05, .195, .16, .01)]
        skin("page", skirt, 20, None, .004, .11, (.034, .03, .022, .013, .004))
        skin("canvas", [(z + .02, a - .012, b - .012, y) for z, a, b, y in skirt], 20, None, .003, .05)   # what shows between the pleats

        def lap(z, x, d=.05):   # a point on the front of the skirt
            z0, z1 = next(((p, q) for p, q in zip(skirt, skirt[1:]) if z <= q[0]), (skirt[-1], (1.34, .195, .16, .01)))
            t = (z - z0[0]) / (z1[0] - z0[0])
            a, b, y = (z0[k] + (z1[k] - z0[k]) * t for k in (1, 2, 3))
            return Vector((x, y - (b + d) * math.sqrt(1 - (x / (a + d)) ** 2), z))
        sheet("leaf2", [[lap(z, w * (i / 3 - 1), d) for i in range(7)] for z, w, d in ((.24, .2, .05), (.45, .185, .048), (.75, .165, .042), (1.0, .14, .032), (1.2, .115, .03), (1.36, .1, .03))], .014, .07)
        sheet("wine2", [[lap(z, x0 + (x1 - x0) * i / 3, d) for i in range(4)] for z, x0, x1, d in ((.55, -.06, .02, .064), (.63, -.12, .07, .062), (.76, -.13, .09, .06), (.86, -.06, .1, .056), (.91, -.01, .06, .053))], .006)
        on(drape(.8))
        for x, s in ((-1, "r"), (1, "l")):
            sleeve("page", x, [(.17, .08, .085), (.3, .084, .09, .004), (.42, .076, .084, .008)], 9, .004)
            sleeve("canvas", x, [(.4, .078, .086, .006), (.42, .096, .102, .008), (.475, .098, .104, .01), (.5, .072, .078, .01)], 9, .004)   # rolled to the elbow
            on("upperarm." + s)
        belt("string", 1.03, .215, .18, .034, None)
        tube("string", [(.05, .19, 1.05), (.08, .235, .93), (.06, .25, .76)], [.018, .016, .02], 4)
        tube("string", [(.05, .19, 1.05), (.02, .235, .95), (.03, .245, .84)], [.018, .016, .02], 4)
        for y, z, r in ((-.09, .93, .062), (.05, .95, .056)):   # two rolls of bandage, tied
            M = T(.275, y, z, rz=.15)
            tube("page", [(-.05, 0, 0), (.05, 0, 0)], r, 9, M)
            tube("string", [(-.014, 0, 0), (.014, 0, 0)], r + .008, 9, M)
            tube("bark2", [(.045, 0, 0), (.056, 0, 0)], r * .35, 6, M)
        tube("page", [(.27, -.15, .93), (.285, -.155, .82), (.28, -.15, .72)], [.02, .022, .012], 4)
        tube("bone", [(.27, -.13, .84), (.29, -.09, .95), (.31, -.05, 1.08)], [.004, .013, .02], 4)
        on("hips")
    body("skeleton_mender", out, 347, make)


def skeleton_hexer(out):
    """The nailed one: coffin nails driven into the skull, a band of blue cloth nailed over the eyes, one of them burning through."""
    def make():
        bones(False, 1.0)
        o = skin("hex", [(1.815, .15, .165, .008), (1.825, .166, .186, .008), (1.905, .172, .19, .008), (1.918, .155, .17, .01)], 14, None, .003)
        cut(o, prism("void", [(-.115, 1.862), (-.075, 1.9), (-.03, 1.885), (-.012, 1.855), (-.05, 1.832), (-.09, 1.838)], -.5, -.1, None, 0, keep=False))
        ball("glow", .038, T(-.062, -.15, 1.866), 1)
        for x, l in ((-.055, .3), (.05, .24)):   # the band's tails
            sheet("hex2", [[(x * 1.6 + q * w, y, 1.875 - d) for q in (-1, 0, 1)] for d, w, y in ((l, .028, .235), (l * .55, .04, .25), (0, .03, .19))], .014, .05)
        ball("hex2", .04, T(0, .2, 1.865), 1, (1.3, .7, 1))
        for a in (-150, -20, 35, 145):   # nailed on
            a = math.radians(a)
            box("rust", .036, .036, .022, T(.17 * math.cos(a), .008 + .19 * math.sin(a), 1.865, rz=a) @ T(ry=math.pi / 2), 0)
        for a, l, y in ((-78, .17, .25), (-42, .2, -.38), (-3, .26, .05), (37, .21, .42), (76, .16, -.25)):   # the nails, from ear to ear
            M = T(0, .02, 1.885, rx=-y) @ T(ry=math.radians(a))
            P = [(0, 0, .1), (0, 0, .15), (0, 0, .15 + l)]
            if a == 37:   # one went in badly
                P = [(0, 0, .1), (0, 0, .15), (.012, 0, .24), (.09, 0, .33)]
                M2 = M @ T(.09, 0, .33, ry=.72)
            else:
                M2 = M @ T(0, 0, .15 + l)
            tube("iron", P, [.024] + [.026] * (len(P) - 2) + [.03], 4, M)
            box("rust", .082, .082, .034, M2, .006, .002, .85)
            ball("void", .034, M @ T(0, 0, .145), 0, (1.2, 1.2, .5))
        on("head")
        skin("hex", [(.98, .148, .118, .01), (1.1, .14, .11, .01), (1.28, .188, .158, 0), (1.45, .212, .172, .008), (1.54, .175, .135, .012), (1.61, .088, .095, .01)], 14, None, .003, 0, (.004, .003, .004, .004))
        rag("hex2", [(-.035, 1.56), (.035, 1.56), (.022, 1.03), (-.022, 1.03)], -.172, -.13)
        on(trunk)
        rows = []   # split in front, wider the lower
        for z, rx, ry, gap in ((.12, .185, .19, 50), (.4, .182, .175, 38), (.72, .172, .145, 22), (1.04, .148, .118, 6)):
            A = [math.radians(-90 + gap + (360 - 2 * gap) * i / 13) for i in range(14)]
            f = [(.012 if i % 2 else -.012) * (1.2 - z) for i in range(14)]
            up = [rnd.uniform(0, .12) if z < .2 else 0 for _ in A]
            rows.append([Vector(((rx + q - k) * math.cos(a), .012 + (ry + q - k) * math.sin(a), z + u)) for k, order in ((0, 1), (.016, -1)) for a, q, u in list(zip(A, f, up))[::order]])
        rings("hex", rows, None, 0, .003)
        rag("hex2", [(-.05, 1.04), (.05, 1.04), (.06, .7), (.03, .5), (.005, .6), (-.03, .44), (-.06, .62)], -.128, -.112)
        on(drape(.8))
        cape("hex2", .15, .12, .03, 1.02, .4, .15, .2, 7, .03, 4)
        on(hang)
        for x, s in ((-1, "r"), (1, "l")):
            sleeve("hex", x, [(.17, .07, .078), (.34, .056, .062), (.53, .05, .052)], 8, .003)
            on("upperarm." + s)
            sleeve("hex", x, [(.5, .05, .052), (.62, .05, .052), (.78, .04, .042)], 8, .003, .012)
            for q in (.6, .72):
                sleeve("string", x, [(q, .055, .057), (q + .026, .053, .055)], 7)
            on("lowerarm." + s)
        belt("string", 1.015, .162, .13, .036, None)
        for a, l in ((-150, .1), (-95, .15), (-35, .08)):   # three small skulls, nailed like his own
            c, s = math.cos(math.radians(a)), math.sin(math.radians(a))
            p = Vector((.178 * c, .01 + .15 * s, 1.0 - l))
            tube("string", [(.165 * c, .01 + .135 * s, 1.03), p + Vector((0, 0, .08))], .011, 4)
            M = Matrix.Translation(p) @ Matrix.Rotation(math.radians(a + 90), 4, 'Z')
            skull(M, "bone2", .09, False, 1)
            tube("rust", [M @ Vector((0, .01, .07)), M @ Vector((.012, .0, .135))], [.009, .013], 4)
        on("hips")
    body("skeleton_hexer", out, 349, make)


# ---------------------------------------------------------------- the necromancer

def necromancer(out):
    """You: a deep cowl over a wasted face, a mantle of crow feathers, skulls at the shoulders, a long robe with a worn
    gold hem, the Ledger chained at the hip."""
    def make():
        cowl("robe", T(0, .01, 1.64), .74, w=.3, peak=.16)
        face("pallor", "bone2", T(0, -.022, 0), True, 1.0)
        tube("stone2", [(-.06, -.12, 1.685), (0, -.15, 1.64), (0, -.16, 1.5)], [.012, .035, .006], 5)   # beard
        tube("inset", [(.06, -.12, 1.685), (0, -.15, 1.64), (0, -.16, 1.52)], [.012, .035, .006], 5)
        on("head")
        skin("robe", [(.98, .16, .125, .01), (1.12, .145, .115, .01), (1.3, .18, .14, 0), (1.45, .195, .145, .005), (1.55, .15, .11, .01), (1.64, .08, .085, .01)], 14, None, .003, 0, (.006, .005, .005, .004))
        for x in (-1, 1):   # the open front of the over-robe
            prism("gold", [(x * .035, 1.56), (x * .055, 1.56), (x * .045, 1.03), (x * .03, 1.03)], -.158, -.13, None, 0)
        prism("leaf2", [(-.035, 1.56), (.035, 1.56), (.03, 1.03), (-.03, 1.03)], -.15, -.12, None, 0)
        for i in range(5):
            tube("bone2", [(-.04, -.158, 1.12 + i * .085), (.04, -.158, 1.12 + i * .085)], .009, 4)
        on(trunk)
        for r, (z, w, d, L, c) in enumerate(((1.4, .265, .19, .15, "black"), (1.47, .245, .175, .14, "ink"), (1.54, .2, .145, .13, "black"))):   # feathers in rows
            for i in range(13 - r):
                a = math.radians(-62 + i * (304 / (12 - r)))
                M = Matrix.Translation((w * math.cos(a), .015 + d * math.sin(a), z)) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z') @ Matrix.Rotation(-.42, 4, 'X')
                prism(c, [(-.034, .06), (.034, .06), (.044, -.04), (rnd.uniform(-.01, .01), -L + rnd.uniform(0, .03)), (-.044, -.04)], -.008, .008, M, 0, .003)
        skin("robe", [(1.5, .2, .15, .012), (1.57, .165, .125, .01), (1.63, .12, .12, .01)], 12, None, .004)
        _chain([(-.12, -.15, 1.52), (-.06, -.185, 1.47), (0, -.2, 1.45), (.06, -.185, 1.47), (.12, -.15, 1.52)], "gold")
        skull(T(0, -.2, 1.375), "bone", .07, False, 1)
        on("chest")
        for x, s in ((-1, "r"), (1, "l")):
            skull(T(x * .255, -.03, 1.585, rz=x * .75), "bone", .17, True, 1)
            for i in range(3):
                tube("bone2", [(x * (.21 + i * .045), .055, 1.6), (x * (.23 + i * .06), .08, 1.7 + .03 * (i == 1))], [.018, .003], 4)
            sleeve("robe", x, [(.17, .078, .085), (.3, .078, .086, .008), (.42, .078, .096, .018), (.55, .076, .106, .028)], 9, .003)
            on("upperarm." + s)
            sleeve("robe", x, [(.52, .074, .102, .026), (.64, .092, .16, .078), (.76, .108, .235, .148)], 10, .004, .012)
            sleeve("gold", x, [(.725, .106, .215, .13), (.745, .11, .228, .142)], 10)
            sleeve("leaf2", x, [(.5, .04, .042), (.7, .044, .046), (.79, .036, .036)], 7)
            on("lowerarm." + s)
            sleeve("pallor", x, [(.77, .028, .026), (.85, .032, .026)], 6)
            on("wrist." + s)
            hand(x, "pallor", "pallor", 1.05)
            ball("gold", .017, T(x * .95, -.036, 1.535), 0)
            on("hand." + s)
        skin("robe", [(.03, .29, .29, .035), (.1, .28, .275, .032), (.4, .238, .215, .02), (.75, .195, .165, .01), (1.04, .165, .13, .01)], 18, None, .004, 0, (.028, .026, .022, .014, .005))
        skin("gold", [(.075, .292, .29, .034), (.1, .289, .286, .033)], 18, None, 0, 0, (.028, .027))
        prism("leaf2", [(-.03, 1.03), (.03, 1.03), (.07, .1), (-.07, .1)], -.275, -.2, T(0, 0, 0, rx=0), 0)
        for x in (-1, 1):
            tube("gold", [(x * .036, -.145, 1.03), (x * .055, -.2, .6), (x * .085, -.27, .09)], .011, 4)
        on(drape(.8))
        cape("ink", .33, .19, .1, 1.5, .33, .15, .1, 11, .035, 6)
        on(hang)
        belt("leather", 1.01, .182, .142, .06, "gold", 14)
        M = T(-.215, -.03, .74, ry=.06)   # the Ledger
        box("leather", .065, .16, .21, M, .012)
        box("page", .045, .15, .19, M @ T(0, -.014, .01), 0)
        for q in (-1, 1):
            box("gold", .075, .03, .03, M @ T(0, q * .065, .005), .004)
            box("gold", .075, .03, .03, M @ T(0, q * .065, .175), .004)
        ball("glow", .017, M @ T(-.036, 0, .105), 1, (.5, 1, 1))
        _chain([(-.19, -.02, 1.02), (-.205, -.025, .985), (-.21, -.03, .945)], "gold")
        for i in range(3):   # keys, a vial
            tube("iron", [(.17 + i * .012, -.1 + i * .02, 1.0), (.18 + i * .014, -.11 + i * .024, .88 - .02 * i)], .008, 4)
        tube("glow", [(.2, -.03, .86), (.2, -.03, .95)], [.026, .02], 6)
        tube("leather", [(.2, -.03, .95), (.2, -.03, .98)], .014, 5)
        on("hips")
        for x, s in ((-1, "r"), (1, "l")):
            box("leather", .095, .2, .08, T(x * .115, -.02, .0), .018, .003, .8)
            on("foot." + s)
            box("leather", .09, .11, .055, T(x * .118, -.14, .0), .02, .003, .8)
            on("toes." + s)
    body("necromancer", out, 351, make, gain=1.5)


# ---------------------------------------------------------------- the living, and what haunts them

def shade(out):
    """A shroud with nothing in it: an empty hood, long strips of cloth, finger bones."""
    def make():
        cowl("shroud", T(0, .01, 1.63), .74, w=.33, peak=.2)
        for x in (-1, 1):
            ball("glow", .028, T(x * .055, -.125, 1.83), 1)
        on("head")
        skin("shroud", [(1.36, .2, .15, .01), (1.48, .235, .165, .01), (1.57, .17, .13, .01), (1.65, .1, .11, .01)], 12, None, .006, .09, (.014, .012, .004))
        on("chest")
        skin("shroud2", [(1.0, .15, .11, .015), (1.15, .14, .108, .01), (1.32, .178, .138, 0), (1.5, .18, .13, .005)], 12, None, .005, 0, (.01, .008, .006, .004))
        on(trunk)
        skin("shroud", [(.34, .19, .17, .06), (.6, .2, .165, .03), (.85, .18, .14, .015), (1.05, .15, .11, .012)], 14, None, .006, .3, (.03, .026, .018, .008))
        for i in range(11):   # strips
            a = i * math.tau / 11 + .2
            x, y = .17 * math.cos(a), .02 + .14 * math.sin(a)
            L = rnd.uniform(.1, .4)
            M = Matrix.Translation((x, y, .0)) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z')
            prism("shroud" if i % 2 else "shroud2", [(-.045, .85), (.045, .85), (.05, .5), (.015, .55 - L), (-.05, .45)], -.03, -.018, M, 0, .012)
        on(drape(.5))
        for x, s in ((-1, "r"), (1, "l")):
            sleeve("shroud", x, [(.17, .078, .085), (.34, .075, .09, .012), (.55, .07, .1, .025)], 9, .005)
            on("upperarm." + s)
            sleeve("shroud", x, [(.52, .068, .097, .023), (.66, .08, .17, .09), (.8, .085, .27, .19)], 9, .008, .05)
            sleeve("shroud2", x, [(.52, .025, .025), (.8, .022, .022)], 5)
            on("lowerarm." + s)
            sleeve("bone", x, [(.78, .024, .02), (.85, .03, .022)], 5)
            on("wrist." + s)
            hand(x, "bone", "bone2")
            on("hand." + s)
    body("shade", out, 361, make, gain=1.2, grime=.1)


def cutpurse(out):
    """Bandits, militia and duelists: a leather jerkin over a dirty shirt, a hood, a cloth across the face."""
    def make():
        cowl("bark", T(0, .012, 1.65), .66, w=.33)
        face("tan", "bark2", T(0, -.022, 0), True, .2)
        skin("wine", [(1.6, .105, .12, -.005), (1.65, .125, .148, -.02), (1.72, .118, .15, -.03), (1.76, .1, .148, -.032)], 10, None, .003)
        on("head")
        skin("bark", [(1.41, .225, .165, .012), (1.5, .24, .17, .01), (1.57, .175, .135, .01), (1.63, .11, .12, .01)], 12, None, .005, .04, (.01, .008, .003))
        on("chest")
        skin("leather", [(.96, .165, .13, .01), (1.1, .15, .12, .01), (1.28, .18, .14, 0), (1.44, .195, .142, .005), (1.55, .14, .1, .01)], 12, None, .003)
        for i in range(5):   # lacing
            for q in (-1, 1):
                tube("string", [(-q * .025, -.138 - .012 * (i > 1), 1.12 + i * .06), (q * .025, -.138 - .012 * (i > 1), 1.155 + i * .06)], .007, 4)
        for x in (-1, 1):
            tube("bark", [(x * .03, -.13, 1.06), (x * .032, -.15, 1.25), (x * .036, -.146, 1.44)], .009, 4)
        strap("bark", 1.32, .2, .16, .16, .055)
        box("iron", .055, .02, .06, T(.03, -.158, 1.31, ry=-.6), .008)
        on(trunk)
        skin("leather", [(.76, .195, .16, .01), (.9, .185, .148, .01), (1.03, .165, .13, .01)], 12, None, .004, .03, (.01, .006, .002))
        on(drape(.7))
        legs("beam", "bark", "ink")
        arms("dirt", "leather", "bark", 1.0, "leather")
        spaulder("leather", "bark", -1, 2, .92)
        on("upperarm.r")
        belt("bark", 1.0, .188, .152)
        pouch("leather", .16, -.09, .93, .95, .5)
        pouch("leather", .19, .04, .94, .8, 1.5)
        box("bark", .04, .03, .2, T(-.19, -.04, .82, ry=.12), .006, 0, 1.2)   # a sheathed knife
        box("steel", .05, .025, .02, T(-.18, -.04, 1.02, ry=.12), .003)
        box("wood", .024, .022, .08, T(-.178, -.04, 1.04, ry=.12), .004)
        on("hips")
    body("cutpurse", out, 371, make)


def acolyte(out):
    """Witches, drowned priests, chanters: a heavy robe and mantle, an iron half-mask, a stole of teeth, beads."""
    def make():
        cowl("leaf", T(0, .012, 1.645), .69, w=.33, peak=.05)
        face("pallor", "bone2", T(0, -.022, 0), True, .8)
        prism("iron", [(-.07, 1.76), (.07, 1.76), (.075, 1.71), (.04, 1.66), (-.04, 1.66), (-.075, 1.71)], -.18, -.13, None, .012)
        for i in range(4):
            box("void", .012, .02, .05, T(-.036 + i * .024, -.179, 1.685), 0)
        for x in (-1, 1):   # horn stubs through the hood
            tube("bone2", [(x * .09, -.05, 1.98), (x * .13, -.06, 2.06), (x * .12, -.09, 2.14)], [.026, .02, .003], 5)
        on("head")
        skin("leaf2", [(1.3, .245, .185, .012), (1.42, .25, .18, .01), (1.53, .2, .145, .01), (1.62, .115, .12, .01)], 14, None, .004, .05, (.014, .012, .006))
        for i in range(13):
            a = math.radians(-150 + i * 10)
            tube("bone", [(.225 * math.cos(a), .01 + .172 * math.sin(a) - .005, 1.44), (.24 * math.cos(a), .01 + .185 * math.sin(a) - .01, 1.375 - .012 * (i % 2))], [.014, .003], 4)
        on("chest")
        skin("leaf", [(.98, .17, .135, .01), (1.12, .16, .128, .01), (1.3, .18, .145, 0), (1.48, .18, .135, .005)], 14, None, .003, 0, (.007, .006, .005))
        on(trunk)
        skin("leaf", [(.04, .275, .26, .025), (.12, .268, .25, .022), (.45, .23, .205, .015), (.8, .195, .162, .01), (1.04, .172, .136, .01)], 16, None, .004, .05, (.028, .026, .02, .012, .004))
        prism("bone2", [(-.06, 1.03), (.06, 1.03), (.075, .3), (.04, .24), (.0, .29), (-.04, .22), (-.075, .3)], -.245, -.228, T(0, 0, 0), 0, .004)
        prism("rust", [(-.012, .95), (.012, .95), (.012, .72), (.05, .72), (.05, .695), (.012, .695), (.012, .55), (-.012, .55), (-.012, .695), (-.05, .695), (-.05, .72), (-.012, .72)], -.252, -.24, None, 0)
        on(drape(.8))
        for x, s in ((-1, "r"), (1, "l")):
            sleeve("leaf", x, [(.17, .08, .085), (.3, .08, .088, .008), (.42, .08, .096, .016), (.55, .078, .104, .026)], 9, .003)
            on("upperarm." + s)
            sleeve("leaf", x, [(.52, .076, .1, .024), (.64, .088, .145, .066), (.74, .098, .19, .11)], 9, .004, .01)
            sleeve("leaf2", x, [(.7, .1, .178, .1), (.735, .104, .192, .112)], 9)
            sleeve("pallor", x, [(.55, .038, .038), (.8, .033, .033)], 6)
            on("lowerarm." + s)
            sleeve("pallor", x, [(.77, .03, .028), (.85, .034, .028)], 6)
            on("wrist." + s)
            hand(x, "pallor", "dirt", 1.2)
            on("hand." + s)
            box("bark", .1, .2, .08, T(x * .115, -.02, .0), .018, .003, .8)
            on("foot." + s)
            box("bark", .095, .1, .055, T(x * .118, -.135, .0), .02, .003, .8)
            on("toes." + s)
        belt("string", 1.01, .186, .15, .035, None)
        for i in range(7):   # beads to a hooked cross
            ball("bone2", .015, T(.12 + .004 * i, -.15 - .008 * i, 1.0 - i * .034), 0)
        prism("iron", [(-.01, .0), (.01, .0), (.01, .06), (.035, .06), (.035, .08), (.01, .08), (.01, .11), (-.01, .11), (-.01, .08), (-.035, .08), (-.035, .06), (-.01, .06)], -.008, .008, T(.15, -.21, .66), 0)
        on("hips")
    body("acolyte", out, 381, make)


def knight(out):
    """Templars and rusted knights: a great helm with a cross of slits, lapped plate, a tabard over mail."""
    def make():
        H = T(0, .0, 1.645)
        h = skin("steel", [(.0, .11, .12, -.01), (.05, .15, .165, -.01), (.16, .158, .175, -.005), (.28, .15, .165, 0), (.345, .1, .11, .005), (.36, .04, .045, .005)], 12, H, .003)
        cut(h, box("void", .23, .2, .022, H @ T(0, -.17, .185), 0, keep=False))
        for x in (-1, 1):
            ball("glow", .022, H @ T(x * .05, -.12, .196), 1)
            for i in range(3):   # breaths
                for q in range(2):
                    box("void", .012, .03, .024, H @ T(x * (.035 + q * .028), -.17 + .012 * q, .06 + i * .035), 0)
        prism("iron", [(-.016, .0), (.016, .0), (.014, .3), (-.014, .3)], -.19, -.165, H, .004)
        prism("iron", [(-.085, .212), (.085, .212), (.085, .234), (-.085, .234)], -.183, -.13, H, .004)
        rings("iron", [[Vector((r * math.cos(i * math.tau / 12), -.004 + r * 1.1 * math.sin(i * math.tau / 12), z)) for i in range(12)] for z, r in ((.262, .16), (.285, .158))], H)
        for a in range(3):   # a broken crest
            box("iron", .03, .08, .07 - a * .018, H @ T(0, -.06 + a * .085, .335), .006, .004, .6)
        on("head")
        skin("iron", [(1.5, .2, .15, .01), (1.56, .165, .13, .01), (1.62, .11, .12, .005), (1.66, .1, .11, 0)], 12, None, .003)   # gorget
        c = skin("steel", [(1.14, .16, .13, .01), (1.26, .185, .155, -.005), (1.4, .2, .165, -.005), (1.52, .18, .13, .005)], 12, None, .002)
        for x in (-1, 1):
            tube("iron", [(x * .185, -.06, 1.2), (x * .195, -.07, 1.48)], .01, 4)
        on("chest")
        skin("iron", [(.96, .165, .13, .01), (1.06, .16, .13, .01), (1.18, .16, .13, .01)], 14, None, .002, 0, (.004, .004, .004))
        on(trunk)
        prism("wine", [(-.12, 1.5), (.12, 1.5), (.115, 1.03), (-.115, 1.03)], -.182, -.15, None, 0, .003)
        prism("bone2", [(-.022, 1.46), (.022, 1.46), (.022, 1.36), (.075, 1.36), (.075, 1.315), (.022, 1.315), (.016, 1.08), (-.016, 1.08), (-.022, 1.315), (-.075, 1.315), (-.075, 1.36), (-.022, 1.36)], -.19, -.17, None, 0)
        prism("wine", [(-.13, 1.5), (.13, 1.5), (.12, 1.03), (-.12, 1.03)], .145, .165, None, 0, .003)
        on(trunk)
        rag("wine", [(-.11, 1.05), (.11, 1.05), (.14, .6), (.1, .5), (.06, .56), (0, .46), (-.06, .55), (-.1, .48), (-.14, .6)], -.182, -.166)
        rag("wine", [(-.12, 1.05), (.12, 1.05), (.15, .56), (.09, .5), (.04, .57), (-.03, .45), (-.09, .55), (-.15, .5)], .155, .171)
        skin("iron", [(.74, .19, .15, .01), (.88, .182, .143, .01), (1.02, .165, .13, .01)], 14, None, .003, .02, (.008, .005, .003))
        on(drape(.65))
        legs("iron", "steel", "iron", .99, 1.05)
        for x, s in ((-1, "r"), (1, "l")):
            for k in range(2):   # tassets
                box("steel" if k else "iron", .13, .03, .1, T(x * .12, -.12, .93 - k * .085, rz=x * .5), .008, .002, .92)
            on("upperleg." + s)
            prism("steel", [(-.05, .44), (.05, .44), (.058, .52), (0, .62), (-.058, .52)], -.1, -.05, T(x * .115), .01)
            prism("steel", [(-.02, .14), (.02, .14), (.045, .42), (-.045, .42)], -.082, -.05, T(x * .115), .008)
            on("lowerleg." + s)
        arms("iron", "iron", "steel", 1.08, "steel")
        for x, s in ((-1, "r"), (1, "l")):
            spaulder("iron", "steel", x, 3, 1.08)
            on("upperarm." + s)
            ball("steel", .058, T(x * .52, .012, 1.54), 1, (1, 1.15, 1.15))
            prism("steel", [(-.05, -.04), (.05, -.04), (.02, .05), (-.02, .05)], .03, .085, T(x * .52, 0, 1.54), .008)
            on("lowerarm." + s)
        belt("leather", 1.0, .19, .155, .055, "gold")
        on("hips")
    body("knight", out, 391, make, gain=1.25, scars=.2)


def ghoul(out):
    """Starved and stitched: a bald, split-mouthed head thrust forward, ribs through grey skin, claws, torn breeches."""
    def make():
        F = T(0, -.02, 0)
        o = skin("flesh", [(1.63, .06, .07, .01), (1.675, .09, .115, -.035), (1.73, .098, .13, -.025), (1.8, .118, .138, 0), (1.89, .12, .135, .012), (1.95, .082, .095, .02), (1.975, .03, .035, .02)], 10, F, .004)
        cut(o, *[ball("void", .042, F @ T(x * .05, -.13, 1.815), 1, (1.1, .9, .85), keep=False) for x in (-1, 1)],
            prism("void", [(-.075, 1.715), (0, 1.735), (.075, 1.715), (.05, 1.665), (0, 1.65), (-.05, 1.665)], -.5, -.1, F, 0, keep=False))
        for x in (-1, 1):
            ball("glow", .024, F @ T(x * .05, -.115, 1.815), 1)
            prism("flesh", [(x * .01, 1.835), (x * .1, 1.862), (x * .09, 1.89), (x * .012, 1.865)], -.155, -.1, F, .006)
            prism("flesh", [(-.02, .02), (.035, .07), (.07, .15), (.0, .1)], -.01, .01, F @ T(x * .118, .02, 1.74, rz=x * 1.2), .004)
            for i in range(3):   # teeth
                tube("bone", [F @ Vector((x * (.012 + i * .02), -.135 + .008 * i, 1.728 - .003 * i)), F @ Vector((x * (.012 + i * .02), -.142 + .008 * i, 1.695))], [.009, .002], 4)
                tube("bone", [F @ Vector((x * (.02 + i * .018), -.135 + .008 * i, 1.655)), F @ Vector((x * (.02 + i * .018), -.142 + .008 * i, 1.69))], [.009, .002], 4)
        prism("flesh", [(-.012, 1.83), (.012, 1.83), (.022, 1.77), (-.022, 1.77)], -.16, -.12, F, .006)
        for i in range(5):   # a stitched seam over the scalp
            tube("ink", [F @ Vector((-.035 + .05, -.1 + i * .035, 1.935 + .012 * min(i, 2))), F @ Vector((.02 + .05, -.1 + i * .035, 1.925 + .012 * min(i, 2)))], .006, 4)
        on("head")
        skin("flesh", [(1.0, .13, .095, .015), (1.1, .1, .08, .03), (1.2, .115, .1, .015), (1.32, .165, .135, 0), (1.45, .18, .135, .008), (1.54, .14, .105, .015), (1.64, .06, .068, .01)], 12, None, .004)
        for x in (-1, 1):
            for i in range(4):
                tube("bone2", [(x * .03, -.125 + .008 * i, 1.42 - i * .055), (x * .11, -.122 + .01 * i, 1.4 - i * .055), (x * (.158 - i * .008), -.04, 1.405 - i * .055)], [.012, .015, .008], 4)
            tube("flesh", [(x * .02, -.11, 1.52), (x * .16, -.07, 1.545)], [.016, .02], 5)
        for i in range(6):   # the spine standing out, a gash held shut with staples
            ball("flesh", .026, T(0, .105 + .035 * math.sin(i * .6), 1.1 + i * .08), 0)
        prism("wine", [(.03, 1.13), (.05, 1.15), (.1, 1.34), (.085, 1.35)], -.135, -.09, T(0, 0, 0), 0)
        for i in range(4):
            tube("iron", [(.022 + i * .018, -.137, 1.17 + i * .045), (.072 + i * .018, -.137, 1.155 + i * .045)], .008, 4)
        on(trunk)
        for x, s in ((-1, "r"), (1, "l")):
            sleeve("flesh", x, [(.17, .06, .068), (.25, .062, .064), (.36, .044, .046), (.5, .04, .042), (.54, .042, .044)], 8, .003)
            if x > 0:
                sleeve("wine", x, [(.3, .06, .06), (.33, .062, .064), (.4, .054, .056), (.42, .048, .07)], 8, .004, .02)
            on("upperarm." + s)
            sleeve("flesh", x, [(.5, .042, .044), (.6, .05, .05), (.72, .036, .036), (.8, .03, .03)], 8, .003)
            if x < 0:
                sleeve("iron", x, [(.7, .046, .046), (.715, .05, .05), (.755, .048, .048), (.765, .042, .042)], 8)
                _chain([(-.735, 0, 1.49 - i * .042) for i in range(5)])
            on("lowerarm." + s)
            sleeve("flesh", x, [(.77, .03, .028), (.85, .036, .028)], 6)
            on("wrist." + s)
            hand(x, "flesh", "flesh", 1.35)
            for i in range(4):
                tube("ink", [(x * .895, (i - 1.5) * .024, 1.44), (x * .87, (i - 1.5) * .024, 1.425)], [.01, .002], 4)
            on("hand." + s)
            rings("bark2", [[Vector((x * .115 + a * math.cos(i * math.tau / 8), oy + a * 1.1 * math.sin(i * math.tau / 8), z + (rnd.uniform(-.05, .02) if k == 0 else 0))) for i in range(8)] for k, (z, a, oy) in enumerate(((.55, .085, 0), (.75, .088, 0), (1.0, .09, .005)))], None, 0, .004)
            tube("flesh", [(x * .115, 0, .7), (x * .115, -.012, .52)], [.06, .05], 7)
            on("upperleg." + s)
            ball("flesh", .054, T(x * .115, -.022, .53), 1)
            rings("flesh", [[Vector((x * .115 + a * math.cos(i * math.tau / 8), oy + a * 1.15 * math.sin(i * math.tau / 8), z)) for i in range(8)] for z, a, oy in ((.06, .034, .018), (.16, .032, .018), (.36, .054, .02), (.53, .046, -.008))], None, 0, .003)
            on("lowerleg." + s)
            box("flesh", .08, .15, .06, T(x * .115, .01, .0), .016, .003, .7)
            on("foot." + s)
            for i in range(4):
                tube("flesh", [(x * .115 + (i - 1.5) * .024, -.06, .028), (x * .115 + (i - 1.5) * .029, -.15, .02)], [.018, .014], 5)
                tube("ink", [(x * .115 + (i - 1.5) * .029, -.15, .022), (x * .115 + (i - 1.5) * .03, -.185, .008)], [.011, .002], 4)
            on("toes." + s)
        skin("bark2", [(.9, .17, .125, .01), (1.0, .165, .122, .012), (1.05, .145, .105, .015)], 12, None, .004)
        belt("string", 1.02, .165, .122, .028, None)
        tube("string", [(.05, -.11, 1.03), (.07, -.135, .93), (.06, -.13, .82)], [.014, .012, .015], 5)
        on("hips")
    body("ghoul", out, 401, make)


def scarecrow(out):
    """Orchard things: a sewn sack for a head, a broken hat, straw at every seam, branch hands, a crow's wing on the coat."""
    def straw(c, d, n, L, r=.007):
        for i in range(n):
            a = i * math.tau / n + rnd.uniform(-.2, .2)
            u = Vector((0, 1, 0)) if abs(d.x) > .5 else Vector((1, 0, 0))
            w = d.cross(u)
            q = u * math.cos(a) + w * math.sin(a)
            tube("thatch" if i % 3 else "grass2", [c + q * .035, c + q * .05 + d * L * .5, c + q * rnd.uniform(.06, .1) + d * L * rnd.uniform(.8, 1.2)], [r, r, r * .4], 3)

    def make():
        o = skin("canvas", [(1.62, .05, .055, .0), (1.66, .085, .095, -.01), (1.74, .125, .14, -.012), (1.84, .135, .15, 0), (1.92, .12, .135, .01), (1.99, .07, .08, .015)], 11, None, .006, 0, (.004, .005, .003))
        cut(o, *[prism("void", [(x * .02, 1.8), (x * .1, 1.835), (x * .085, 1.785), (x * .05, 1.77)], -.5, -.11, None, 0, keep=False) for x in (-1, 1)],
            prism("void", [(-.085, 1.735), (-.03, 1.715), (.02, 1.73), (.085, 1.72), (.03, 1.69), (-.03, 1.685)], -.5, -.11, None, 0, keep=False))
        for x in (-1, 1):
            ball("glow", .022, T(x * .062, -.118, 1.8), 1)
        for i in range(5):   # stitches over the mouth, a patch
            tube("ink", [(-.066 + i * .033, -.142 + .012 * abs(i - 2), 1.745), (-.06 + i * .033, -.142 + .012 * abs(i - 2), 1.675)], .006, 4)
        prism("leaf", [(-.03, 0), (.035, .01), (.03, .07), (-.035, .06)], -.008, .008, T(.105, -.09, 1.86, rz=.85), 0)
        tube("string", [(.0, -.09, 1.655), (.08, -.03, 1.655), (.05, .08, 1.655), (-.05, .08, 1.655), (-.08, -.03, 1.655), (0, -.09, 1.655)], .016, 4)
        straw(Vector((0, 0, 1.65)), Vector((0, 0, -1)), 9, .1)
        M = T(0, .01, 1.915, ry=.09, rx=-.05)   # the hat
        rings("bark", [[Vector((r * math.cos(i * math.tau / 12), r * math.sin(i * math.tau / 12), z + .018 * math.sin(i * 2.1) * (r > .2))) for i in range(12)] for z, r in ((-.005, .24), (.012, .245), (.02, .14), (.11, .12), (.19, .075), (.25, .055))], M, 0, .007)
        rings("leaf", [[Vector((r * math.cos(i * math.tau / 12), r * math.sin(i * math.tau / 12), z)) for i in range(12)] for z, r in ((.022, .147), (.055, .138))], M)
        prism("bark", [(-.05, 0), (.05, 0), (.05, .1), (.01, .17), (-.03, .12)], -.03, .03, M @ T(.03, .02, .22, ry=.9), .01)
        prism("ink", [(0, 0), (.02, .06), (.01, .2), (-.02, .08)], -.004, .004, M @ T(-.13, -.03, .03, ry=-.5), 0)
        on("head")
        skin("bark2", [(1.0, .155, .12, .01), (1.12, .14, .11, .01), (1.3, .17, .13, 0), (1.45, .185, .13, .005), (1.55, .13, .1, .01), (1.61, .07, .08, .01)], 12, None, .006, 0, (.004, .004, .004))
        prism("leaf2", [(-.05, 1.2), (.04, 1.21), (.05, 1.32), (-.04, 1.33)], -.15, -.125, T(.07, 0, 0), 0, .004)
        prism("void", [(-.1, 1.12), (-.04, 1.14), (-.03, 1.28), (-.09, 1.25)], -.135, -.11, None, 0)
        straw(Vector((-.065, -.1, 1.17)), Vector((0, -1, 0)), 6, .07)
        for i in range(4):
            ball("wood", .014, T(.005, -.14, 1.08 + i * .1), 0, (1, .5, 1))
        on(trunk)
        for k in range(7):   # a crow's wing pinned on one shoulder
            prism("ink", [(-.02, 0), (.02, 0), (.016, -.2 - .025 * k), (0, -.25 - .025 * k), (-.016, -.18)], -.005, .005, T(.1 + k * .012, .12 + .006 * k, 1.55, ry=-.55 + k * .13), 0)
        on("chest")
        skin("bark2", [(.52, .245, .2, .015), (.75, .21, .165, .01), (1.03, .155, .12, .01)], 14, None, .006, .22, (.024, .016, .004))
        on(drape(.7))
        for x, s in ((-1, "r"), (1, "l")):
            sleeve("bark2", x, [(.16, .075, .08), (.3, .068, .072), (.55, .062, .066)], 8, .005)
            if x < 0:
                sleeve("leaf", x, [(.36, .07, .074), (.46, .068, .072)], 8, .004)
            on("upperarm." + s)
            sleeve("bark2", x, [(.52, .06, .064), (.66, .064, .07), (.72, .072, .08)], 8, .005, .02)
            sleeve("string", x, [(.665, .068, .074), (.68, .068, .074)], 8)
            tube("bark", [(x * .55, 0, 1.54), (x * .82, 0, 1.54)], .026, 5)
            straw(Vector((x * .71, 0, 1.54)), Vector((x, 0, 0)), 11, .12)
            on("lowerarm." + s)
            tube("bark", [(x * .78, 0, 1.54), (x * .86, 0, 1.54)], [.024, .03], 5)
            on("wrist." + s)
            hand(x, "bark", "wood", 1.05)
            on("hand." + s)
            rings("dirt", [[Vector((x * .115 + a * math.cos(i * math.tau / 8), a * 1.1 * math.sin(i * math.tau / 8), z)) for i in range(8)] for z, a in ((.5, .066), (.75, .078), (.98, .085))], None, 0, .005)
            on("upperleg." + s)
            rings("dirt", [[Vector((x * .115 + a * math.cos(i * math.tau / 8), a * 1.1 * math.sin(i * math.tau / 8), z)) for i in range(8)] for z, a in ((.27, .082), (.33, .07), (.54, .064))], None, 0, .005)
            rings("string", [[Vector((x * .115 + .076 * math.cos(i * math.tau / 8), .083 * math.sin(i * math.tau / 8), z)) for i in range(8)] for z in (.33, .345)])
            straw(Vector((x * .115, 0, .3)), Vector((0, 0, -1)), 11, .13)
            tube("bark", [(x * .115, 0, .4), (x * .115, .01, .06)], [.034, .03], 6)
            on("lowerleg." + s)
            box("bark", .085, .16, .06, T(x * .115, 0, 0), .014, .004, .7)
            on("foot." + s)
            for i in range(3):
                tube("bark", [(x * .115 + (i - 1) * .026, -.06, .03), (x * .115 + (i - 1) * .045, -.17, .012)], [.02, .006], 5)
            on("toes." + s)
        belt("string", 1.0, .172, .135, .03, None)
        tube("string", [(-.05, -.125, 1.01), (-.07, -.17, .9), (-.06, -.17, .8)], [.014, .012, .015], 5)
        ball("leaf", .04, T(.16, -.09, .95), 1)   # a blighted apple
        on("hips")
    body("scarecrow", out, 411, make)


# ---------------------------------------------------------------- creatures that walk like men

def limb(col, x, rows, jit=.005, n=8):
    """A leg's skin from (z, radius, y) rows."""
    return rings(col, [[Vector((x * .115 + (r[3] if len(r) > 3 else 0) * x + r[1] * math.cos(i * math.tau / n), r[2] + r[1] * 1.08 * math.sin(i * math.tau / n), r[0])) for i in range(n)] for r in rows], None, 0, jit)


def devil(out):
    """The lesser lords of Hell: ram's horns, a burning grin, wings torn to rags, chains hooked through the skin."""
    def make():
        o = skin("devil", [(1.64, .06, .07, .0), (1.68, .085, .11, -.03), (1.75, .1, .135, -.02), (1.82, .125, .14, 0), (1.9, .12, .13, .012), (1.97, .07, .08, .02)], 10, None, .003)
        cut(o, *[ball("void", .042, T(x * .052, -.13, 1.822), 1, (1.2, .9, .7), keep=False) for x in (-1, 1)],
            prism("void", [(-.075, 1.735), (0, 1.715), (.075, 1.735), (.045, 1.685), (0, 1.675), (-.045, 1.685)], -.5, -.1, None, 0, keep=False))
        prism("glow", [(-.06, 1.73), (0, 1.712), (.06, 1.73), (.035, 1.688), (0, 1.68), (-.035, 1.688)], -.105, -.095, None, 0)
        for x in (-1, 1):
            ball("glow", .024, T(x * .054, -.115, 1.822), 1)
            prism("devil2", [(x * .008, 1.832), (x * .11, 1.88), (x * .1, 1.905), (x * .01, 1.868)], -.165, -.1, None, .006)
            for i in range(4):
                tube("bone", [(x * (.01 + i * .019), -.14 + .007 * i, 1.722 + .004 * i), (x * (.01 + i * .019), -.145 + .007 * i, 1.695 + .004 * i)], [.009, .002], 4)
            P = [(x * .09, -.01, 1.93), (x * .17, .03, 2.02), (x * .25, .07, 1.97), (x * .26, .03, 1.86), (x * .21, -.05, 1.82), (x * .2, -.12, 1.87)]
            tube("bone2", P, [.05, .048, .042, .034, .024, .004], 7, None, .002)
            for k in range(4):
                tube("ink", [tuple(Vector(P[k]).lerp(Vector(P[k + 1]), .4)), tuple(Vector(P[k]).lerp(Vector(P[k + 1]), .5))], [.05 - k * .004, .05 - k * .004], 7)
            prism("devil", [(-.02, 0), (.03, .02), (.09, .1), (.0, .07)], -.008, .008, T(x * .12, .0, 1.77, rz=x * .9), .003)
        tube("devil2", [(0, -.15, 1.67), (0, -.17, 1.6), (0, -.15, 1.55)], [.022, .014, .003], 5)
        on("head")
        skin("devil", [(1.0, .145, .11, .015), (1.12, .13, .1, .015), (1.25, .165, .125, .0), (1.4, .21, .155, -.005), (1.52, .19, .13, .01), (1.6, .1, .09, .012), (1.67, .06, .065, .01)], 12, None, .004)
        for x in (-1, 1):   # chest and belly muscle
            prism("devil", [(x * .012, 1.5), (x * .15, 1.51), (x * .17, 1.4), (x * .08, 1.35), (x * .012, 1.37)], -.178, -.12, None, .016)
            for i in range(3):
                box("devil2", .055, .03, .05, T(x * .036, -.12 + .003 * i, 1.12 + i * .065), .012)
        for i in range(6):
            tube("bone2", [(0, .12 + .01 * (i % 2), 1.1 + i * .09), (0, .2, 1.14 + i * .09)], [.02, .002], 4)
        _chain([(-.17, -.12, 1.5), (-.1, -.19, 1.42), (0, -.2, 1.33), (.09, -.18, 1.24), (.15, -.12, 1.17), (.17, 0, 1.13)])
        _chain([(.17, -.12, 1.5), (.09, -.19, 1.42), (0, -.205, 1.34), (-.09, -.18, 1.24), (-.15, -.12, 1.17), (-.17, 0, 1.13)])
        on(trunk)
        for x in (-1, 1):   # ruined wings
            root = Vector((x * .08, .13, 1.45))
            top = Vector((x * .3, .28, 1.86))
            tips = [Vector((x * .66, .34, 1.62)), Vector((x * .6, .34, 1.2)), Vector((x * .42, .3, .96)), Vector((x * .22, .24, .98))]
            tube("devil2", [root, top], [.034, .026], 5)
            tube("bone2", [top, top + Vector((x * .03, .02, .12))], [.024, .003], 4)
            for k, t in enumerate(tips):
                tube("devil2", [top, (top + t) / 2 + Vector((x * .03, .03, .04)), t], [.02, .015, .004], 4)
            for a, b in zip(tips, tips[1:]):
                q = (a + b) / 2
                m = top.lerp(q, .72)
                pts = [top, top.lerp(a, .92), m, top.lerp(b, .9)]
                rings("membrane", [[p for p in pts], [p + Vector((0, .012, 0)) for p in pts]], None, 0, 0)
        on("chest")
        for x, s in ((-1, "r"), (1, "l")):
            sleeve("devil", x, [(.17, .075, .085), (.26, .08, .085), (.38, .066, .07), (.5, .05, .052), (.54, .05, .052)], 8, .004)
            tube("bone2", [(x * .25, 0, 1.61), (x * .29, .02, 1.72)], [.03, .003], 5)
            on("upperarm." + s)
            sleeve("devil", x, [(.5, .05, .052), (.6, .062, .064), (.72, .045, .046), (.8, .036, .036)], 8, .004)
            for q in (.63, .72):
                sleeve("iron", x, [(q, .066 - (q - .6) * .1, .068 - (q - .6) * .1), (q + .03, .064 - (q - .6) * .1, .066 - (q - .6) * .1)], 8)
            tube("bone2", [(x * .54, .05, 1.54), (x * .52, .13, 1.55)], [.022, .003], 4)
            on("lowerarm." + s)
            sleeve("devil2", x, [(.77, .036, .034), (.85, .04, .032)], 6)
            on("wrist." + s)
            hand(x, "devil2", "devil2", 1.5)
            for i in range(4):
                tube("ink", [(x * .895, (i - 1.5) * .024, 1.44), (x * .865, (i - 1.5) * .024, 1.42)], [.012, .002], 4)
            on("hand." + s)
            limb("fur2", x, [(.52, .07, -.01), (.68, .1, 0), (.85, .11, .005), (1.0, .1, .01)], .01)
            on("upperleg." + s)
            limb("fur2", x, [(.1, .05, .02), (.22, .045, .03), (.38, .07, .02), (.55, .075, -.012)], .008)
            for k in range(6):
                a = k * math.tau / 6
                tube("fur2", [(x * .115 + .05 * math.cos(a), .02 + .055 * math.sin(a), .16), (x * .115 + .075 * math.cos(a), .02 + .08 * math.sin(a), .07)], [.026, .003], 4)
            on("lowerleg." + s)
            for k in (-1, 1):   # cloven hooves
                box("ink", .05, .19, .085, T(x * .115 + k * .028, -.03, 0, rz=k * .08), .012, .003, .8)
            on("foot." + s)
        belt("leather", 1.0, .175, .135, .05, None)
        skull(T(0, -.155, .97), "bone", .1, False, 1)
        _chain([(-.15, -.08, 1.0), (-.08, -.15, .93), (0, -.165, .9), (.08, -.15, .93), (.15, -.08, 1.0)], "gold")
        tube("devil2", [(0, .12, .98), (0, .3, .86), (.04, .46, .62), (.1, .56, .5), (.12, .68, .56)], [.045, .036, .026, .018, .012], 6)
        prism("devil2", [(-.05, 0), (0, .03), (.05, 0), (0, .15)], -.01, .01, T(.12, .68, .55, rx=-.5), .003)
        on("hips")
        rag("wine2", [(-.09, 1.01), (.09, 1.01), (.11, .7), (.05, .58), (.01, .66), (-.05, .5), (-.1, .66)], -.15, -.136)
        rag("wine2", [(-.12, 1.01), (.12, 1.01), (.13, .74), (.03, .62), (-.06, .72), (-.13, .64)], .125, .139)
        on(drape(.55))
    body("devil", out, 441, make, gain=1.3)


def troll(out):
    """A thorn troll: a slab of a body, tusks, a briar grown through its back, bones and bark tied on with rope."""
    def make():
        o = skin("troll", [(1.6, .09, .1, -.02), (1.65, .12, .15, -.06), (1.71, .13, .165, -.06), (1.79, .125, .14, -.02), (1.88, .105, .115, 0), (1.93, .05, .06, .005)], 10, None, .005)
        cut(o, *[ball("void", .032, T(x * .05, -.158, 1.8), 1, (1.1, .9, .75), keep=False) for x in (-1, 1)],
            prism("void", [(-.085, 1.705), (0, 1.695), (.085, 1.705), (.07, 1.67), (-.07, 1.67)], -.5, -.16, None, 0, keep=False))
        for x in (-1, 1):
            ball("glow", .019, T(x * .05, -.144, 1.8), 1)
            tube("bone", [(x * .06, -.2, 1.665), (x * .075, -.235, 1.72), (x * .07, -.225, 1.79)], [.024, .019, .003], 5)
            prism("troll", [(-.02, 0), (.05, .02), (.15, .06), (.03, .08)], -.012, .012, T(x * .11, .0, 1.75, rz=x * .7), .004)
        prism("troll2", [(-.11, 1.815), (.11, 1.815), (.095, 1.86), (-.095, 1.86)], -.175, -.1, None, .012, .003)
        ball("troll2", .042, T(0, -.2, 1.765), 1, (1.1, 1.2, .9))
        for i in range(7):   # lank hair
            a = math.radians(20 + i * 23)
            tube("fur2", [(.05 * math.cos(a), .03 + .05 * math.sin(a), 1.92), (.13 * math.cos(a), .03 + .13 * math.sin(a), 1.84), (.16 * math.cos(a), .04 + .16 * math.sin(a), 1.68)], [.026, .022, .003], 4)
        on("head")
        skin("troll", [(.96, .2, .17, .0), (1.08, .225, .205, -.03), (1.22, .23, .2, -.03), (1.4, .26, .19, 0), (1.54, .23, .16, .02), (1.63, .13, .13, .01), (1.68, .08, .085, 0)], 12, None, .008)
        for x in (-1, 1):
            prism("troll", [(x * .015, 1.5), (x * .19, 1.52), (x * .21, 1.38), (x * .1, 1.32), (x * .015, 1.35)], -.215, -.14, None, .02)
        ball("troll2", .022, T(0, -.24, 1.12), 0)
        for i in range(3):   # scars
            tube("maw", [(-.12 + i * .035, -.218, 1.3 - i * .01), (-.06 + i * .035, -.235, 1.18 - i * .01)], .007, 4)
        on(trunk)
        for k in range(9):   # the briar
            x, z = rnd.uniform(-.17, .17), rnd.uniform(1.25, 1.6)
            d = Vector((x * 1.2, .24, .12 + (z - 1.3) * .5)).normalized()
            p = Vector((x, .12, z))
            q = p + d * rnd.uniform(.2, .36) + Vector((rnd.uniform(-.05, .05), 0, .05))
            tube("bark", [p, p + d * .12, q], [.034, .025, .003], 5)
            for m in (.3, .55, .75):
                c = p.lerp(q, m)
                tube("bark2", [c, c + Vector((rnd.uniform(-.07, .07), .02, .07))], [.011, .001], 3)
        for k in range(7):
            ball("leaf" if k % 3 else "fir", .05, T(rnd.uniform(-.2, .2), rnd.uniform(.13, .22), rnd.uniform(1.3, 1.62)), 0, (1.2, .8, .7), .01)
        strap("string", 1.36, .272, .212, .17, .045)
        for i in range(4):
            skull(T(-.16 + i * .1, -.21 - .02 * (i in (1, 2)), 1.44 - i * .075, ry=.2), "bone", .085, False, 1) if i % 2 == 0 else tube("bone2", [(-.16 + i * .1, -.23, 1.46 - i * .075), (-.14 + i * .1, -.235, 1.34 - i * .075)], .015, 5)
        on("chest")
        for x, s in ((-1, "r"), (1, "l")):
            sleeve("troll", x, [(.16, .1, .115), (.27, .108, .12), (.4, .088, .092), (.54, .07, .072)], 8, .007)
            for k in range(3):
                tube("bark", [(x * (.2 + k * .08), .03, 1.63 - k * .012), (x * (.22 + k * .1), .05, 1.75 - k * .02)], [.026, .002], 4)
            on("upperarm." + s)
            sleeve("troll", x, [(.5, .07, .072), (.62, .09, .094), (.74, .072, .074), (.81, .055, .055)], 8, .006)
            for q in (.6, .65, .7):
                sleeve("string" if q != .65 else "bark2", x, [(q, .094, .097), (q + .035, .09, .094)], 8, .003)
            on("lowerarm." + s)
            sleeve("troll", x, [(.77, .05, .046), (.86, .052, .044)], 6)
            on("wrist." + s)
            hand(x, "troll", "troll2", 1.9)
            on("hand." + s)
            limb("troll", x, [(.5, .085, -.01, .02), (.7, .11, 0, .02), (.98, .12, .01, .01)], .006)
            on("upperleg." + s)
            limb("troll", x, [(.05, .075, .02, .02), (.2, .07, .02, .02), (.38, .095, .02, .02), (.55, .088, -.01, .02)], .006)
            for z in (.2, .27):
                limb("string", x, [(z, .09, .02, .02), (z + .035, .092, .02, .02)])
            on("lowerleg." + s)
            box("troll", .15, .21, .09, T(x * .135, .0, 0), .025, .005, .75)
            on("foot." + s)
            for i in range(3):
                ball("troll", .038, T(x * .135 + (i - 1) * .048, -.13, .035), 0, (1, 1.3, .9))
                ball("ink", .02, T(x * .135 + (i - 1) * .05, -.17, .035), 0)
            on("toes." + s)
        belt("bark", .98, .222, .2, .06, None)
        on("hips")
        skin("fur", [(.62, .26, .225, 0), (.8, .24, .21, 0), (1.02, .21, .19, 0)], 14, None, .008, .12, (.022, .014, .004))
        on(drape(.7))
    body("troll", out, 451, make, gain=1.35)


def golem(out):
    """Grave slabs and boulders that stood up: a furnace crack down the chest, iron staples, moss, a brow with no face."""
    def make():
        R = lambda c, sx, sy, sz, x, y, z, **k: box(c, sx, sy, sz, T(x, y, z, **k), .03, .014, .88)
        R("stone", .2, .21, .2, 0, -.05, 1.7, rx=.08)
        R("stone2", .24, .13, .07, 0, -.13, 1.82, rx=.1)
        prism("void", [(-.075, 1.765), (.075, 1.765), (.075, 1.81), (-.075, 1.81)], -.17, -.14, None, 0)
        for x in (-1, 1):
            ball("glow", .02, T(x * .042, -.168, 1.788), 1)
        R("stone2", .14, .12, .06, 0, -.1, 1.655)
        prism("stone", [(-.08, 1.86), (.05, 1.86), (.07, 1.93), (-.02, 1.99), (-.07, 1.92)], -.07, .05, None, .012, .006)
        on("head")
        c = prism("stone", [(-.24, 1.24), (.24, 1.24), (.33, 1.42), (.3, 1.6), (.14, 1.68), (-.16, 1.67), (-.31, 1.58), (-.33, 1.4)], -.19, .2, None, .045, .016)
        crack = [(0, 1.62), (.045, 1.5), (-.02, 1.44), (.05, 1.34), (-.01, 1.25), (-.035, 1.33), (.0, 1.42), (-.06, 1.47), (-.01, 1.54)]
        cut(c, prism("void", crack, -.5, -.12, None, 0, keep=False))
        prism("glow", crack, -.145, -.135, None, 0)
        for x, z, s in ((-.17, 1.5, .13), (.18, 1.46, .15), (-.18, 1.32, .11), (.16, 1.31, .1)):
            R("pale" if x < 0 else "stone2", s * 1.3, .07, s, x, -.2, z - s / 2, ry=rnd.uniform(-.1, .1))
        for z in (1.36, 1.53):   # staples across the crack
            tube("rust", [(-.09, -.17, z), (-.085, -.235, z), (.09, -.235, z + .02), (.095, -.17, z + .02)], .014, 5)
        prism("stone2", arch(.3, .3, .95, 4), .2, .27, T(.05, 0, 1.33, ry=.25), .025, .008)   # a headstone in its back
        prism("void", [(-.012, .1), (.012, .1), (.012, .22), (.06, .22), (.06, .245), (.012, .245), (.012, .32), (-.012, .32), (-.012, .245), (-.06, .245), (-.06, .22), (-.012, .22)], .262, .275, T(.05, 0, 1.33, ry=.25), 0)
        on("chest")
        R("stone2", .32, .26, .13, 0, .01, 1.12)
        on("spine")
        R("stone", .36, .28, .15, 0, .01, .95)
        R("stone2", .12, .06, .13, 0, -.14, .9)
        on("hips")
        for x, s in ((-1, "r"), (1, "l")):
            box("stone", .26, .28, .26, T(x * .29, 0, 1.44, ry=x * .25), .05, .02, .75)
            box("stone2", .15, .17, .15, T(x * .43, 0, 1.465), .03, .012, .95)
            on("upperarm." + s)
            box("stone", .25, .22, .22, T(x * .64, 0, 1.43), .045, .016, .9)
            box("pale", .12, .05, .12, T(x * .64, -.12, 1.48, rx=.1), .015, .008, .9)
            sleeve("rust", x, [(.72, .125, .125), (.75, .125, .125)], 8)
            on("lowerarm." + s)
            box("stone2", .1, .13, .11, T(x * .81, 0, 1.485), .02, .01)
            on("wrist." + s)
            box("stone", .17, .2, .17, T(x * .9, 0, 1.42), .035, .012, .92)
            for i in range(3):
                box("stone2", .07, .055, .1, T(x * .94, (i - 1) * .062, 1.36), .014, .006, .9)
            box("stone2", .06, .05, .1, T(x * .84, -.115, 1.4, rx=.2), .012, .005)
            on("hand." + s)
            box("stone2", .19, .22, .36, T(x * .125, 0, .58), .04, .014, 1.1)
            on("upperleg." + s)
            box("stone", .23, .25, .36, T(x * .125, .0, .14), .045, .016, .82)
            box("pale", .15, .06, .13, T(x * .125, -.12, .42, rx=.12), .02, .008, .8)
            on("lowerleg." + s)
            box("stone2", .25, .27, .14, T(x * .13, -.01, 0), .035, .012, .85)
            on("foot." + s)
            for i in range(2):
                box("stone", .11, .12, .085, T(x * .13 + (i - .5) * .12, -.19, 0), .025, .01, .8)
            on("toes." + s)
    body("golem", out, 461, make, moss=.55, dist=.4, gain=1.1)


def crystal(out):
    """A thing of grave glass: long shards round a lit heart, a faceless pointed head, blades for hands, stone at the root."""
    def shard(col, a, b, r, n=5):
        a, b = Vector(a), Vector(b)
        d = b - a
        tube(col, [a, a + d * .22, a + d * .7, b], [r * .45, r, r * .72, .002], n, None, .003)

    def make():
        for q in range(2):
            shard("gem" if q else "gem2", (0, .0 + q * .02, 1.63), (0, .03, 2.06 - q * .08), .105 - q * .02, 6)
        for x in (-1, 1):
            ball("glow", .022, T(x * .04, -.088, 1.77), 1, (1, .7, 1.3))
            shard("gem2", (x * .06, .03, 1.72), (x * .17, .08, 2.0), .045)
            shard("gem", (x * .05, -.02, 1.7), (x * .12, -.06, 1.6), .035, 4)
        on("head")
        skin("gem2", [(1.2, .06, .05, .01), (1.3, .15, .11, .0), (1.44, .22, .14, 0), (1.55, .15, .1, .01), (1.63, .05, .05, .01)], 7, None, .012)
        ball("glow", .062, T(0, -.125, 1.42), 1, (1, .8, 1.35))
        for i in range(8):
            a = math.radians(-65 + i * 310 / 7)
            shard("gem", (.1 * math.cos(a), .08 * math.sin(a), 1.3), (.27 * math.cos(a), .2 * math.sin(a), 1.62 + .06 * (i % 2)), .052)
        for i in range(5):
            shard("gem2", ((i - 2) * .06, .06, 1.42), ((i - 2) * .14, .3, 1.84 - abs(i - 2) * .12), .05)
        on("chest")
        shard("gem", (0, .01, 1.34), (0, .0, .95), .09, 6)
        for x in (-1, 1):
            shard("gem2", (x * .05, .02, 1.3), (x * .1, .0, 1.02), .045)
        on("spine")
        skin("stone2", [(.86, .11, .09, .01), (.95, .17, .13, .01), (1.04, .14, .11, .01), (1.09, .07, .06, .01)], 8, None, .016)
        for i in range(6):
            a = i * math.tau / 6
            shard("gem", (.1 * math.cos(a), .08 * math.sin(a), 1.02), (.2 * math.cos(a), .16 * math.sin(a), .78), .04, 4)
        on("hips")
        for x, s in ((-1, "r"), (1, "l")):
            shard("gem", (x * .16, 0, 1.52), (x * .36, .02, 1.86), .075)
            shard("gem2", (x * .2, .03, 1.5), (x * .42, .08, 1.7), .05)
            shard("gem2", (x * .18, 0, 1.54), (x * .56, 0, 1.54), .062, 6)
            on("upperarm." + s)
            shard("gem", (x * .5, 0, 1.54), (x * .86, 0, 1.54), .07, 6)
            shard("gem2", (x * .54, .03, 1.55), (x * .5, .2, 1.6), .036, 4)
            on("lowerarm." + s)
            for i in range(3):
                shard("gem" if i % 2 else "gem2", (x * (.8 + i * .012), (i - 1) * .035, 1.54), (x * (1.2 - .1 * abs(i - 1)), (i - 1) * .07, 1.5), .04, 4)
            on("hand." + s)
            shard("gem2", (x * .115, 0, 1.0), (x * .115, -.01, .45), .075, 6)
            on("upperleg." + s)
            limb("stone2", x, [(.05, .085, .01), (.16, .075, .015), (.34, .06, .01), (.44, .03, 0)], .012, 7)
            shard("gem", (x * .115, -.02, .22), (x * .115, -.09, .64), .05)
            for i in range(3):
                a = i * 2.1 + .6
                shard("gem", (x * .115 + .05 * math.cos(a), .02 + .05 * math.sin(a), .12), (x * .115 + .13 * math.cos(a), .02 + .13 * math.sin(a), .34), .03, 4)
            on("lowerleg." + s)
            box("stone2", .15, .2, .08, T(x * .115, -.02, 0), .02, .01, .75)
            on("foot." + s)
    body("crystal", out, 471, make, gain=1.35, shade=.5)


def crown(out):
    """A boss's crown: black iron teeth and old gold round the brow, one broken."""
    reset(421)
    n = 20
    prof = ((0, .27), (.0, .305), (.075, .318), (.075, .285))
    for a in range(n):
        b0, b1 = a * math.tau / n, (a + 1) * math.tau / n
        bm = [Vector((r * math.cos(b), r * 1.05 * math.sin(b), z)) for b in (b0, b1) for z, r in prof]
        rings("gold" if a % 4 else "steel", [bm[:4], bm[4:]])
    for i in range(10):
        a = i * math.tau / 10 - math.pi / 2
        h = (.24, .11, .17, .1, .16, .05, .16, .1, .17, .11)[i]
        M = Matrix.Translation((.302 * math.cos(a), .317 * math.sin(a), .06)) @ Matrix.Rotation(a + math.pi / 2, 4, 'Z') @ Matrix.Rotation(-.12, 4, 'X')
        prism("gold" if i % 2 == 0 else "iron", [(-.045, 0), (.045, 0), (.02, h * .55), (.0, h), (-.02, h * .55)], -.014, .014, M, .004)
        if i % 2 == 0:
            ball("rose", .021, M @ T(0, -.018, .0), 0, (1, .7, 1.3))
    finish("crown", out + "/crown.glb", grime=0, dist=.2, shade=.5, glow="rose", gain=1.6)


def torc(out):
    """An elite's torc: twisted gold open at the throat, a skull at either end."""
    reset(431)
    for q in (0, math.pi):
        P = [(math.cos(a) * (.2 + .012 * math.cos(k * 1.3 + q)), math.sin(a) * (.185 + .012 * math.cos(k * 1.3 + q)), .014 * math.sin(k * 1.3 + q)) for k in range(25) for a in (math.radians(-65 + k * 310 / 24),)]
        tube("gold", P, .017, 5)
    for x in (-1, 1):
        skull(T(x * .085, -.175, -.045, rz=x * .3), "gold", .085, False, 1)
    finish("torc", out + "/torc.glb", grime=0, dist=.2, shade=.5, gain=1.6)


ALL = (crown, torc, devil, troll, golem, crystal, skeleton_warrior, skeleton_minion, skeleton_guard, skeleton_rogue, skeleton_mage, skeleton_mender, skeleton_hexer, necromancer, shade, cutpurse, acolyte, knight, ghoul, scarecrow)
