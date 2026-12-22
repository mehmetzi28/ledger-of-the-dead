"""Weapons, shields and what is carried with them. The grip is at the origin and the business end points up (+z), as the
hands of the shared rig expect; bows lie along y and crossbows point to -y (Godot's +z)."""
import math
import bpy, bmesh
from mathutils import Vector, Matrix
from kit import *

ARMS = dict(moss=0, grime=0, dist=.25, shade=.6, scars=.2)


def steel(rows, flat="steel", edge="edge", M=None):
    """A blade from rows of (z, back x, edge x, half thickness, ground width): dark flats, bright ground edges."""
    bm = bmesh.new()
    loops = []
    for z, a, b, t, g in rows:
        g = min(g, abs(b - a) * .45)
        loops.append([bm.verts.new(p) for p in ((a, 0, z), (a + g, -t, z), (b - g, -t, z), (b, 0, z), (b - g, t, z), (a + g, t, z))])
    for p, q in zip(loops, loops[1:]):
        for i in range(6):
            f = bm.faces.new((p[i], p[(i + 1) % 6], q[(i + 1) % 6], q[i]))
            f.material_index = 0 if i in (1, 4) else 1
    bm.faces.new(loops[0]).material_index = 0
    bm.faces.new(loops[-1]).material_index = 1
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    if M is not None:
        bm.transform(M)
    me = bpy.data.meshes.new("p")
    bm.to_mesh(me)
    bm.free()
    me.materials.append(mat(flat))
    me.materials.append(mat(edge))
    o = bpy.data.objects.new("p", me)
    bpy.context.scene.collection.objects.link(o)
    parts.append(o)
    return o


def grip(z0, z1, r=.05, wrap="leather", core="wood", turns=5):
    """A haft bound with leather, each turn a little askew."""
    tube(core, [(0, 0, z0), (0, 0, z1)], r * .85, 6)
    n = max(1, turns)
    for i in range(n):
        z = z0 + (z1 - z0) * (i + .5) / n
        box(wrap, r * 2.25, r * 2.25, (z1 - z0) / n * .78, T(0, 0, z - (z1 - z0) / n * .39, ry=.16 if i % 2 else -.1), .012, .003)


def ring8(col, z, r, h, M=None, n=8):
    """A collar round a haft."""
    return rings(col, [[Vector((q * math.cos((i + .5) * math.tau / n), q * math.sin((i + .5) * math.tau / n), z + d)) for i in range(n)] for d, q in ((0, r * .85), (h * .25, r), (h * .75, r), (h, r * .85))], M)


def done(name, out):
    finish(name, out + "/" + name + ".glb", **ARMS)


def sword(out):
    """A knight's arming sword: a notched blade, a downturned guard with pointed ends, a wheel pommel with a cross."""
    reset(201)
    steel([(.2, -.12, .12, .032, .05), (.52, -.115, .115, .032, .05), (.56, -.115, .085, .03, .04), (.61, -.113, .112, .03, .05), (.95, -.1, .1, .028, .05), (.99, -.075, .098, .026, .04), (1.05, -.095, .095, .026, .045), (1.22, -.075, .075, .022, .04), (1.42, -.006, .006, .006, .003)])
    for s in (-1, 1):
        prism("iron", [(-.028, .22), (.028, .22), (.012, .98), (-.012, .98)], s * .03, s * .036, None, 0)
    for x in (-1, 1):
        prism("iron", [(0, .1), (x * .2, .075), (x * .27, .02), (x * .25, .12), (x * .18, .17), (0, .2)], -.045, .045, None, .012)
        ball("gold", .032, T(x * .245, 0, .075), 0)
    box("gold", .09, .11, .1, T(0, 0, .1), .015)
    grip(-.24, .1, .045)
    c = prism("iron", [(.1 * math.cos(i * math.tau / 10), -.31 + .1 * math.sin(i * math.tau / 10)) for i in range(10)], -.045, .045, None, .012)
    for s in (-1, 1):
        box("gold", .1, .012, .026, T(0, s * .048, -.323), 0)
        box("gold", .026, .012, .1, T(0, s * .048, -.36), 0)
    done("sword", out)


def greatsword(out):
    """A headsman's two-hander: broad, blunt-shouldered, parrying hooks above the guard, chain on the pommel."""
    reset(203)
    steel([(.42, -.1, .1, .036, .03), (.5, -.1, .1, .036, .03), (.53, -.17, .17, .036, .06), (1.0, -.165, .165, .034, .06), (1.05, -.165, .13, .032, .05), (1.12, -.162, .16, .032, .06), (1.5, -.15, .15, .03, .06), (1.72, -.14, .14, .026, .055), (1.96, -.008, .06, .006, .01)])
    for s in (-1, 1):
        prism("iron", [(-.04, .55), (.04, .55), (.02, 1.35), (0, 1.45), (-.02, 1.35)], s * .035, s * .042, None, 0)
    for x in (-1, 1):
        prism("iron", [(x * .08, .4), (x * .2, .52), (x * .24, .66), (x * .13, .52), (x * .08, .5)], -.03, .03, None, 0)
        prism("iron", [(0, .14), (x * .22, .12), (x * .38, .02), (x * .42, .1), (x * .36, .2), (x * .2, .26), (0, .28)], -.055, .055, None, .014)
        ball("bone", .05, T(x * .4, 0, .06), 0, (1, 1, 1.3))
    skull(T(0, -.03, .09), "bone", .19, False, 1)
    box("leather", .15, .1, .16, T(0, 0, .27), .015)
    grip(-.3, .14, .052, turns=6)
    ring8("iron", -.4, .085, .11)
    prism("rust", [(-.05, -.42), (.05, -.42), (0, -.5)], -.03, .03, None, 0)
    done("greatsword", out)


def axe_head(side, z, w, h, depth=.05, notch=True):
    """One crescent of an axe, to -x or +x."""
    x0 = .05 * side
    pts = [(x0, z - .1), (side * w * .55, z - h * .32), (side * w * .8, z - h * .62), (side * w, z - h * .5), (side * w * 1.06, z - h * .12)]
    pts += [(side * w * .97, z - h * .02), (side * w * 1.05, z + h * .08)] if notch else [(side * w * 1.08, z)]
    pts += [(side * w * 1.02, z + h * .38), (side * w * .82, z + h * .58), (side * w * .55, z + h * .26), (x0, z + .1)]
    prism("steel", pts, -depth, depth, None, .0)
    for s in (-1, 1):   # the ground edge, laid over both faces
        outer = pts[2:-2]
        inner = [(p[0] - side * .085, z + (p[1] - z) * .86) for p in reversed(outer)]
        prism("edge", outer + inner, s * depth * .5, s * (depth + .006), None, 0)


def axe(out):
    """A bearded hand axe, its haft burnt dark, a rag tied below the head."""
    reset(207)
    tube("wood", [(0, 0, -.27), (.015, 0, .1), (-.01, 0, .5), (0, 0, .95)], [.045, .04, .042, .045], 6)
    axe_head(-1, .72, .5, .5, .04)
    prism("iron", [(.03, .62), (.13, .66), (.13, .78), (.03, .82)], -.045, .045, None, .012)
    for z in (.58, .84):
        ring8("iron", z, .068, .06)
    grip(-.2, .1, .046, turns=4)
    prism("leather", [(-.05, .54), (.06, .54), (.09, .3), (.03, .36), (-.02, .26)], -.055, -.04, None, 0, .005)
    done("axe", out)


def greataxe(out):
    """A double-bitted great axe with a spike, bone lashed along the haft."""
    reset(211)
    tube("wood", [(0, 0, -.43), (.01, 0, .3), (0, 0, 1.12)], [.055, .048, .052], 6)
    axe_head(-1, .92, .55, .62, .045)
    axe_head(1, .92, .55, .62, .045)
    ring8("iron", .74, .085, .08)
    ring8("iron", 1.02, .085, .08)
    rings("iron", [[Vector((r * math.cos(i * math.tau / 4), r * math.sin(i * math.tau / 4), z)) for i in range(4)] for z, r in ((1.08, .06), (1.16, .065), (1.36, .004))])
    skull(T(0, -.075, .8), "bone", .2, False, 1)
    tube("bone", [(.045, -.04, .3), (.05, -.05, .42), (.045, -.04, .66)], [.035, .02, .035], 5)
    for z, a in ((.36, .3), (.58, -.25)):
        box("leather", .15, .15, .045, T(.01, 0, z, ry=a), .01)
    grip(-.32, .14, .056, turns=5)
    ring8("iron", -.45, .075, .09)
    done("greataxe", out)


def bone_axe(out):
    """The dead's axe: a shoulder blade ground to an edge, lashed to a thigh bone."""
    reset(213)
    tube("bone", [(0, 0, -.18), (.012, 0, .1), (-.01, 0, .5), (0, 0, .86)], [.05, .036, .038, .05], 6)
    for x in (-1, 1):
        ball("bone", .062, T(x * .04, 0, -.21), 1, (1, .95, 1))
        ball("bone", .058, T(x * .038, 0, .92), 1, (1, .95, 1))
    for side in (-1, 1):
        w = .44 if side < 0 else .4
        pts = [(side * .02, .5), (side * w * .5, .44), (side * w * .85, .34), (side * w * 1.02, .48), (side * w * .95, .56), (side * w * 1.08, .64), (side * w * 1.02, .82), (side * w * .8, .94), (side * w * .45, .8), (side * .02, .78)]
        prism("iron", pts, -.036, .036, None, 0)
        out_e = pts[2:8]
        for s in (-1, 1):
            prism("edge", out_e + [(p[0] - side * .07, .64 + (p[1] - .64) * .82) for p in reversed(out_e)], s * .02, s * .042, None, 0)
            prism("rust", [(side * .06, .56), (side * .2, .55), (side * .17, .66), (side * .24, .73), (side * .06, .74)], s * .034, s * .04, None, 0)
    for z, a in ((.5, .4), (.6, -.45), (.7, .4), (.78, -.3)):
        box("leather", .15, .12, .04, T(0, 0, z, ry=a), .008)
    grip(-.12, .12, .046, core="bone", turns=3)
    done("bone_axe", out)


def dagger(out):
    """A cultist's wavy knife with an eye in its guard."""
    reset(217)
    rows = []
    for i in range(9):
        z = .16 + i * .1
        k = math.sin(i * 1.35) * .028 * (1 - i / 11)
        w = .068 * (1 - i / 9.5)
        rows.append((z, k - w, k + w, .022 * (1 - i / 12), .028))
    steel(rows)
    for x in (-1, 1):
        tube("iron", [(0, 0, .13), (x * .09, 0, .12), (x * .13, 0, .18), (x * .1, 0, .23)], [.035, .03, .022, .006], 5)
    ball("bone", .045, T(0, 0, .13), 1, (1.1, 1.2, .8))
    for s in (-1, 1):
        ball("void", .018, T(0, s * .052, .13), 0)
    grip(-.14, .1, .034, turns=4)
    prism("iron", [(-.045, -.15), (.045, -.15), (.03, -.2), (0, -.235), (-.03, -.2)], -.03, .03, None, .006)
    done("dagger", out)


def staff(out):
    """A mage's staff: a twisted root closing its fingers on a dull green stone."""
    reset(219)
    P = [(0, 0, -.9), (.015, .01, -.4), (-.015, 0, .1), (.012, -.01, .5), (0, 0, .82)]
    tube("wood", P, [.035, .045, .042, .046, .06], 6, None, .004)
    for i in range(5):
        a = i * math.tau / 5
        c, s = math.cos(a), math.sin(a)
        tube("wood", [(c * .03, s * .03, .78), (c * .13, s * .13, .9), (c * .16, s * .16, 1.04), (c * .09, s * .09, 1.2 + .03 * (i % 2))], [.03, .028, .022, .006], 4, None, .004)
    ball("moss_stone", .12, T(0, 0, 1.03), 1, (1, 1, 1.15), .006)
    for z in (-.12, .62):
        ring8("iron", z, .066, .07)
    grip(-.1, .14, .044, turns=4)
    tube("iron", [(0, 0, -.8), (0, 0, -.92)], [.05, .015], 6)
    for k, (x, z) in enumerate(((.07, .6), (.075, .48))):   # charms on a cord
        tube("leather", [(.05, -.03, .64), (x, -.05, z)], .008, 3)
        ball("bone", .032, T(x, -.05, z - .02), 0, (1, 1, 1.4))
    done("staff", out)


def skull_staff(out):
    """The necromancer's staff: a horned skull on a spine, ribs below it, burning where the hand's light sits (z 1.0)."""
    reset(223)
    tube("wood", [(0, 0, -.85), (.012, 0, -.3), (-.012, 0, .2), (0, 0, .62)], [.034, .044, .042, .046], 6, None, .004)
    for i in range(5):   # vertebrae climb to the skull
        z = .5 + i * .07
        box("bone" if i % 2 else "bone2", .1, .1, .055, T(0, 0, z), .018, .003, .85)
        box("bone2", .034, .075, .03, T(0, .07, z + .01, rx=-.4), 0)
    skull(T(0, -.02, .8), "bone", .42, True, 1)
    for x in (-1, 1):
        tube("bone2", [(x * .13, .0, 1.12), (x * .27, .02, 1.17), (x * .36, .0, 1.29), (x * .32, -.04, 1.44)], [.05, .042, .028, .005], 5)
        for k in range(2):   # ribs curl forward under it
            z = .7 - k * .13
            tube("bone", [(x * .03, 0, z), (x * .15, -.03, z + .03), (x * .16, -.14, z), (x * .07, -.19, z - .04)], [.022, .02, .016, .005], 4)
    grip(-.12, .16, .045, turns=5)
    ring8("iron", .36, .066, .07)
    tube("iron", [(0, 0, -.74), (0, 0, -.88)], [.052, .012], 6)
    prism("cloth", [(-.05, .36), (.05, .36), (.075, .08), (.03, .14), (0, .02), (-.035, .12), (-.07, .05)], -.075, -.062, None, 0, .004)
    done("skull_staff", out)


def _hero_staff(name, seed, top):
    """The necromancer's other staffs (cosmetics): the same spine under another head."""
    reset(seed)
    tube("wood", [(0, 0, -.85), (.012, 0, -.3), (-.012, 0, .2), (0, 0, .62)], [.034, .044, .042, .046], 6, None, .004)
    for i in range(4):
        z = .5 + i * .07
        box("bone" if i % 2 else "bone2", .1, .1, .055, T(0, 0, z), .018, .003, .85)
        box("bone2", .034, .075, .03, T(0, .07, z + .01, rx=-.4), 0)
    grip(-.12, .16, .045, turns=5)
    ring8("iron", .36, .066, .07)
    tube("iron", [(0, 0, -.74), (0, 0, -.88)], [.052, .012], 6)
    top()


def staff_lantern(out):
    """A crypt lantern hung in its own cage at the staff's head."""
    def top():
        ring8("gold", .78, .1, .05)
        shell = lambda c, rows, n=8: rings(c, [[Vector((r * math.cos((i + .5) * math.tau / n), r * math.sin((i + .5) * math.tau / n), z)) for i in range(n)] for z, r in rows], None)
        shell("iron", [(.82, .13), (.86, .15), (.87, .05)])
        shell("iron", [(1.16, .17), (1.19, .18), (1.28, .08), (1.32, .03), (1.36, .035), (1.4, .004)])
        for i in range(6):
            a = i * math.tau / 6
            tube("iron", [(.13 * math.cos(a), .13 * math.sin(a), .85), (.165 * math.cos(a), .165 * math.sin(a), 1.0), (.15 * math.cos(a), .15 * math.sin(a), 1.18)], .013, 4)
            tube("gold", [(.165 * math.cos(a), .165 * math.sin(a), 1.17), (.22 * math.cos(a), .22 * math.sin(a), 1.15), (.23 * math.cos(a), .23 * math.sin(a), 1.2)], [.012, .012, .002], 4)
        ring8("gold", .99, .172, .025, n=12)
        tube("page", [(0, 0, .86), (.005, 0, .95)], [.05, .045], 7)
    _hero_staff("staff_lantern", 224, top)
    done("staff_lantern", out)


def staff_quill(out):
    """A great black-shafted quill, its split nib down in an inkhorn of bone, Ledger pages tied below."""
    def top():
        cup = lambda c, rows: rings(c, [[Vector((r * math.cos(k * math.tau / 8), r * math.sin(k * math.tau / 8), z)) for k in range(8)] for z, r in rows], None)
        cup("bone", ((.76, .05), (.82, .1), (.92, .085), (.94, .07), (.9, .05)))
        cup("ink", ((.89, .06), (.915, .06)))
        P = [(0, 0, .9), (.01, 0, 1.1), (.05, 0, 1.4), (.13, 0, 1.68)]
        tube("ink", P, [.016, .018, .013, .003], 5)
        for s in (-1, 1):
            for i in range(9):
                t = i / 8
                z = 1.0 + t * .6
                x = .005 + .125 * t ** 1.8
                w = (.15 if s < 0 else .11) * math.sin(math.pi * min(1, .28 + t * .68))
                prism("page" if i % 4 else "bone2", [(0, 0), (s * w, .06), (s * w * .9, .13), (0, .1)], -.008, .008, T(x, 0, z, ry=.12 + t * .25), 0, .004)
        for i, a in enumerate((-.5, .4, 2.6)):
            prism("page", [(-.045, 0), (.045, 0), (.05, -.2), (.015, -.17), (-.01, -.215), (-.045, -.18)], -.004, .004, T(.06 * math.sin(a), -.06 * math.cos(a), .74 - i * .03, rz=a, rx=-.15), 0, .004)
        tube("string", [(.06 * math.cos(i * .9), .06 * math.sin(i * .9), .73 + .004 * i) for i in range(9)], .01, 4)
    _hero_staff("staff_quill", 225, top)
    done("staff_quill", out)


def staff_crown(out):
    """A dead king's crown riding on a clawed bone hand."""
    def top():
        for i in range(5):
            a = i * math.tau / 5 + .3
            f = lambda r, z: (r * math.cos(a), r * math.sin(a), z)
            tube("bone", [f(.03, .76), f(.1, .86), f(.17, .95), f(.16, 1.06)], [.028, .022, .018, .004], 5)
        rings("gold", [[Vector((r * math.cos(k * math.tau / 14), r * math.sin(k * math.tau / 14), z)) for k in range(14)] for z, r in ((.96, .19), (.96, .215), (1.05, .225), (1.05, .2), (.96, .19))], None)
        for k in range(8):
            a = k * math.tau / 8
            h = .2 if k % 2 == 0 else .11
            prism("gold", [(-.035, 0), (.035, 0), (.012, h * .6), (0, h), (-.012, h * .6)], -.01, .01, T(.21 * math.cos(a), .21 * math.sin(a), 1.04, rz=a + math.pi / 2, rx=-.12), .003)
            ball("wine" if k % 2 else "bone", .022, T(.226 * math.cos(a), .226 * math.sin(a), 1.005), 0)
        ring8("rust", .97, .225, .02, n=14)
    _hero_staff("staff_crown", 226, top)
    done("staff_crown", out)


def wand(out):
    """A finger-bone wand on a carved handle."""
    reset(227)
    tube("bone", [(0, 0, .08), (.006, 0, .22), (0, 0, .34)], [.032, .02, .03], 5)
    tube("bone", [(0, 0, .34), (-.012, 0, .46), (.005, 0, .55)], [.027, .017, .024], 5)
    tube("bone", [(.005, 0, .55), (.0, 0, .64), (.02, 0, .71)], [.02, .014, .002], 5)
    ring8("iron", .05, .048, .05)
    grip(-.2, .06, .03, turns=4)
    ball("moss_stone", .042, T(0, 0, -.23), 0)
    done("wand", out)


def book(out):
    """An open grimoire: thick pages, lines and a mark on them, iron corners. It lies in the xz plane, open to -y."""
    reset(229)
    for x in (-1, 1):
        M = T(0, .02, 0, rz=x * -.14)
        box("cloth", .4, .035, .56, M @ T(x * .205, .03, -.28), .01)
        prism("page", [(x * .01, -.25), (x * .37, -.25), (x * .37, .25), (x * .01, .25)], -.055, .015, M, .012)
        for i in range(6):
            if x > 0 and i < 3:
                continue
            box("ink", .26 - .05 * (i % 3), .004, .014, M @ T(x * .19, -.057, .17 - i * .065), 0)
        for z in (-.24, .24):
            box("iron", .08, .05, .08, M @ T(x * .37, .03, z - .04), .008)
    M = T(0, .02, 0, rz=-.14)
    for i in range(3):   # the seal
        a = i * math.tau / 3 + .5
        b = a + math.tau / 3
        tube("rust", [(.19 + .09 * math.cos(a), -.059, .11 + .09 * math.sin(a)), (.19 + .09 * math.cos(b), -.059, .11 + .09 * math.sin(b))], .007, 3, M)
    box("leather", .05, .06, .57, T(0, .045, -.285), .012)
    prism("rust", [(-.02, -.28), (.02, -.28), (.025, -.42), (0, -.38), (-.025, -.42)], -.03, -.02, None, 0)
    done("book", out)


def shield_face(col, rim, pts, bulge=.05, rim_w=.07, back="wood"):
    """A shield's bowed board with a rim round it; pts is its outline in x,z, front to -y."""
    def bow(o, k=1.0):
        for v in o.data.vertices:
            v.co.y += v.co.x * v.co.x * bulge * 6 * k
    b = prism(col, pts, -.03, .03, None, 0)
    # cut the board into planks so it can bow
    bm = bmesh.new()
    bm.from_mesh(b.data)
    for i in range(-3, 4):
        bmesh.ops.bisect_plane(bm, geom=bm.verts[:] + bm.edges[:] + bm.faces[:], plane_co=(i * .115, 0, 0), plane_no=(1, 0, 0))
    bm.to_mesh(b.data)
    bm.free()
    bow(b)
    n = len(pts)
    cx, cz = sum(p[0] for p in pts) / n, sum(p[1] for p in pts) / n
    inner = []
    for x, z in pts:
        d = Vector((x - cx, z - cz))
        d = d * max(0, 1 - rim_w / d.length)
        inner.append((cx + d.x, cz + d.y))
    for i in range(n):
        k = (i + 1) % n
        r = prism(rim, [pts[i], pts[k], inner[k], inner[i]], -.062, .045, None, .01)
        bow(r)
    return b


def back_strap():
    tube("leather", [(-.16, .07, .12), (-.12, .13, 0), (-.16, .07, -.12)], .022, 4)
    tube("leather", [(.12, .06, .12), (.1, .12, 0), (.12, .06, -.12)], .022, 4)


def rivets(pts, y=-.07, r=.02, col="edge"):
    for x, z in pts:
        ball(col, r, T(x, y + x * x * .3, z), 0)


def shields(out):
    """Six shields: a knight's heater and pavise, the dead's tall and small ones, whole and battered."""
    heater = [(-.44, .42), (-.2, .46), (0, .48), (.2, .46), (.44, .42), (.43, .05), (.33, -.24), (.17, -.44), (0, -.54), (-.17, -.44), (-.33, -.24), (-.43, .05)]
    reset(231)
    shield_face("cloth", "steel", heater)
    prism("page", [(-.045, -.36), (.045, -.36), (.045, .02), (.25, .02), (.25, .12), (.045, .12), (.045, .36), (-.045, .36), (-.045, .12), (-.25, .12), (-.25, .02), (-.045, .02)], -.045, -.02, None, .006)
    rivets([(-.38, .33), (.38, .33), (0, .42), (-.33, -.1), (.33, -.1), (0, -.46)])
    prism("void", [(.2, .38), (.13, .2), (.19, .12), (.15, .11), (.09, .2), (.15, .39)], -.05, -.035, None, 0)
    back_strap()
    done("shield_heater", out)
    reset(233)
    shield_face("wood", "iron", [(-.42, .6), (-.14, .56), (.14, .56), (.42, .6), (.4, .2), (.4, -.2), (.42, -.6), (.14, -.56), (-.14, -.56), (-.42, -.6), (-.4, -.2), (-.4, .2)])
    for z in (-.3, .3):
        o = box("iron", .74, .03, .075, T(0, -.05, z - .04), .006)
        for v in o.data.vertices:
            v.co.y += v.co.x ** 2 * .3
    skull(T(0, -.05, -.16), "steel", .34, False, 1)
    rivets([(x, z) for x in (-.27, 0, .27) for z in (-.3, .3)])
    back_strap()
    done("shield_pavise", out)
    tall = [(.44 * math.cos(i * math.tau / 12 + .26) * (1.0 if i % 5 else .95), .57 * math.sin(i * math.tau / 12 + .26)) for i in range(12)]
    reset(237)
    shield_face("wood", "bone2", tall, rim_w=.09)
    skull(T(0, -.06, -.24), "bone", .56, True, 1)
    for x in (-1, 1):
        tube("bone", [(x * -.3, -.05, -.4), (x * .3, -.05, .42)], [.035, .03], 5)
    back_strap()
    done("shield_skull", out)
    reset(239)
    b = shield_face("wood", "iron", tall, rim_w=.085)
    cut(b, prism("wood", [(.1, .7), (.24, .3), (.16, .2), (.3, .16), (.6, .6)], -.5, .5, None, 0, keep=False))
    for a, z, w in ((.25, .06, .62), (-.15, -.2, .66)):
        box("rust", w, .03, .07, T(0, -.045, z, ry=a), .006, .004)
    for i in range(6):
        a = i * math.tau / 6 + .5
        rings("iron", [[Vector((r * math.cos(k * math.tau / 4), r * math.sin(k * math.tau / 4), h)) for k in range(4)] for h, r in ((0, .045), (.13, .002))], T(.27 * math.cos(a), -.03, .36 * math.sin(a), rx=math.pi / 2))
    back_strap()
    done("shield_spiked", out)
    small = [(.42 * math.cos(i * math.tau / 10), .42 * math.sin(i * math.tau / 10)) for i in range(10)]
    for name, seed, hurt in (("shield_round", 241, False), ("shield_shot", 243, True)):
        reset(seed)
        shield_face("wood" if not hurt else "leather", "iron", small, .03, .07)
        rings("steel", [[Vector((r * math.cos(i * math.tau / 8), y, r * math.sin(i * math.tau / 8))) for i in range(8)] for y, r in ((-.02, .15), (-.07, .13), (-.115, .05))])
        for i in range(4):
            a = i * math.tau / 4 + .4
            box("iron", .2, .025, .05, Matrix.Rotation(-a, 4, 'Y') @ T(.24, -.045, -.025), 0)
        rivets([(.3 * math.cos(i * math.tau / 4 + 1.18), .3 * math.sin(i * math.tau / 4 + 1.18)) for i in range(4)], -.045, .024)
        if hurt:
            for x, z, l in ((-.2, .14, .4), (.17, .2, .32), (.12, -.2, .36)):
                tube("wood", [(x, -.02, z), (x * 1.25, -l, z + .05)], .013, 4)
                for q in (0, 1):
                    box("cloth", .09 if q else .008, .1, .008 if q else .09, T(x * 1.22, -l + .04, z + .05 - (.004 if q else .045)), 0)
        back_strap()
        done(name, out)


def bow(out):
    """A recurved bow of horn and yew, bound at the grip. It lies along y; the string is to -x."""
    reset(247)
    pts = [(-.3, -.98, 0), (-.18, -.93, 0), (-.02, -.72, 0), (.06, -.42, 0), (.03, -.14, 0), (0, 0, 0), (.03, .14, 0), (.06, .42, 0), (-.02, .72, 0), (-.18, .93, 0), (-.3, .98, 0)]
    tube("wood", pts, [.012, .026, .034, .042, .044, .046, .044, .042, .034, .026, .012], 6, None, .002)
    tube("string", [(-.27, -.96, 0), (-.27, .96, 0)], .006, 3)
    for y in (-1, 1):
        for k, (x, q) in enumerate(((.045, .55), (-.055, .78))):
            box("bone", .09, .05, .095, T(x, y * q, -.048, rz=y * (.2 + .35 * k)), .012)
        tube("bone", [(-.18, y * .93, 0), (-.27, y * .985, 0), (-.34, y * .97, 0)], [.03, .024, .004], 5)
    for i in range(5):
        box("leather", .105, .042, .105, T(.004, -.1 + i * .05, -.052, rz=.15 if i % 2 else -.1), .01)
    done("bow", out)


def crossbow(name, out, dead):
    """A crossbow pointing to -y; the dead's has ribs for a bow and a spine for a stock."""
    reset(251 if dead else 253)
    front = -1.0 if dead else -.85
    if dead:
        for i in range(8):
            y = .12 - i * .13
            box("bone" if i % 2 else "bone2", .11, .1, .1, T(0, y, -.05), .02, .004)
            box("bone2", .035, .06, .06, T(0, y, .045, rx=.3), 0)
    else:
        box("wood", .11, 1.05, .1, T(0, -.3, -.04), .018, .003)
        box("iron", .125, .1, .115, T(0, -.72, -.047), .01)
        box("iron", .125, .07, .115, T(0, -.2, -.047), .01)
    limb = "bone" if dead else "steel"
    fy = front + .16
    for x in (-1, 1):
        tube(limb, [(0, fy, .03), (x * .2, fy - .02, .04), (x * .38, fy + .08, .04), (x * .46, fy + .22, .04)], [.05, .042, .032, .014], 5)
        tube("string", [(x * .45, fy + .21, .045), (0, -.25, .075)], .007, 3)
        if dead:
            tube("bone", [(0, fy + .12, .02), (x * .16, fy + .11, .03), (x * .29, fy + .19, .03)], [.034, .028, .006], 4)
    ring_pts = [(0, front + .04, .0), (.07, front - .06, .0), (0, front - .13, .0), (-.07, front - .06, .0), (0, front + .04, .0)]
    tube("iron", ring_pts, .016, 4)
    tube("wood", [(0, -.24, .085), (0, front + .02, .085)], .014, 4)
    prism("edge", [(-.03, 0), (.03, 0), (0, .11)], -.012, .012, T(0, front + .03, .085, rx=math.pi / 2), 0)
    box("iron", .05, .07, .06, T(0, -.22, .045), .008)
    tube("iron", [(0, -.12, -.05), (0, -.02, -.13), (0, .08, -.14)], .015, 4)
    box("leather", .1, .12, .2, T(0, .1, -.22, rx=-.3), .02)
    if not dead:
        box("wood", .1, .2, .16, T(0, .2, -.1), .025)
    done(name, out)


def quiver(out):
    """A hide quiver with a broken buckle and a few black-fletched shafts."""
    reset(257)
    rings("leather", [[Vector((r * math.cos(i * math.tau / 7), r * math.sin(i * math.tau / 7), z)) for i in range(7)] for z, r in ((-.41, .05), (-.36, .09), (.2, .13), (.22, .12))])
    for z, r in ((-.2, .115), (.14, .14)):
        ring8("wood", z, r, .06, n=7)
    box("iron", .07, .03, .07, T(0, -.13, .14), .008)
    for i, (x, y, h) in enumerate(((-.05, .02, .5), (.04, -.03, .46), (.02, .06, .52), (.07, .03, .38), (-.03, -.05, .42))):
        tube("wood", [(x * .6, y * .6, .1), (x * 1.3, y * 1.3, h)], .011, 4)
        for q in range(2):
            box("ink" if i % 2 else "cloth", .055, .006, .1, T(x * 1.25, y * 1.25, h - .11, rz=q * math.pi / 2 + i), 0)
    done("quiver", out)


def arrows(out):
    """Arrow stubs left in a body: one whole behind the head, one snapped."""
    reset(259)
    tube("wood", [(0, 0, 0), (0, 0, .36)], .012, 4)
    for q in range(3):
        box("cloth", .05, .006, .11, Matrix.Rotation(q * math.tau / 3, 4, 'Z') @ T(.028, 0, .25), 0)
    done("arrow", out)
    reset(261)
    tube("wood", [(0, 0, 0), (0, 0, .3)], .012, 4)
    tube("wood", [(0, 0, .3), (.15, 0, .5)], [.012, .009], 4)
    prism("wood", [(-.012, .28), (.012, .29), (.004, .36), (-.004, .32)], -.008, .008, None, 0)
    for q in range(2):
        box("ink", .05, .006, .1, T(.12, 0, .44, ry=.64) @ Matrix.Rotation(q * math.pi / 2, 4, 'Z') @ T(0, 0, -.02), 0)
    done("arrow_broken", out)


def crossbows(out):
    crossbow("crossbow", out, False)
    crossbow("bone_crossbow", out, True)


# ---------------------------------------------------------------- carried by one boss each

def _haft(col, z0, z1, r=.045, z=(-.12, .14)):
    tube(col, [(0, 0, z0), (.008, 0, (z0 + z1) / 2), (0, 0, z1)], [r, r * .95, r * 1.05], 6)
    grip(z[0], z[1], r * 1.15, turns=4)


def key_mace(out):
    """The Crypt Warden's: the key of the great gate, long as a man's leg, its bit filed to teeth."""
    reset(701)
    _haft("iron", -.34, .98, .046, (-.2, .16))
    for z in (.3, .72, .98):
        ring8("rust", z, .085, .07)
    prism("iron", [(.03, .72), (.36, .7), (.4, .76), (.36, .8), (.22, .82), (.22, .86), (.33, .87), (.33, .93), (.2, .95), (.2, .98), (.38, .98), (.42, 1.05), (.36, 1.1), (.03, 1.08)], -.04, .04, None, .012, .003)
    for a in range(3):   # the bow of the key: a trefoil
        q = math.pi / 2 + a * math.tau / 3
        c = Vector((.13 * math.cos(q), 0, -.5 - .0 + .13 * math.sin(q)))
        tube("iron", [c + Vector((.1 * math.cos(k * math.tau / 10), 0, .1 * math.sin(k * math.tau / 10))) for k in range(11)], .028, 5)
    finish("key_mace", out + "/key_mace.glb", **ARMS)


def cinder_sword(out):
    """The Ember Knight's: a slab of a greatsword cracked down its middle, the fire showing."""
    reset(703)
    steel([(.16, -.1, .1, .03, .03), (.3, -.13, .13, .034, .04), (1.3, -.12, .12, .03, .04), (1.52, -.09, .1, .026, .035), (1.78, .02, .03, .006, .004)], "soot", "iron")
    for q in (-1, 1):
        tube("furnace", [(.0, q * .034, .26), (.03, q * .036, .5), (-.02, q * .036, .72), (.025, q * .034, .98), (-.01, q * .032, 1.22), (.01, q * .03, 1.5)], [.004, .017, .013, .018, .012, .002], 4)
        for z, x in ((.52, .1), (.74, -.1), (1.0, .09)):
            tube("furnace", [(x * .2, q * .036, z), (x, q * .03, z + .08)], [.012, .002], 4)
    prism("iron", [(-.36, .14), (-.3, .06), (0, .1), (.3, .06), (.36, .14), (.3, .16), (0, .2), (-.3, .16)], -.05, .05, None, .014)
    for x in (-1, 1):
        tube("iron", [(x * .33, 0, .11), (x * .42, 0, .22)], [.036, .003], 5)
    grip(-.38, .08, .05, "leather", turns=7)
    skull(T(0, -.0, -.56), "iron", .16, False, 1)
    finish("cinder_sword", out + "/cinder_sword.glb", **ARMS, glow="furnace")


def crozier(out):
    """The Bishop of Teeth's: a bone crook that ends in a jaw."""
    reset(705)
    _haft("bone2", -.95, .66, .036)
    for z in (-.4, .3, .62):
        ring8("gold", z, .062, .06)
    P = [(0, 0, .66), (0, 0, .92)] + [(.17 - .17 * math.cos(a), 0, 1.0 + .19 * math.sin(a)) for a in [k * .42 for k in range(1, 11)]]
    tube("bone", P, [.044, .044] + [.044 - .0025 * k for k in range(10)], 6, None, .003)
    for k in range(3, 11):   # teeth round the crook
        p = Vector(P[k])
        d = (p - Vector((.17, 0, 1.0))).normalized()
        tube("bone", [p, p + d * (.11 if k % 2 else .08)], [.018, .001], 4)
    skull(T(.17, -.02, .93), "bone", .15, True, 1)
    tube("gold", [(-.02, 0, .9), (.05, -.05, .7), (.02, -.055, .5)], [.012, .02, .002], 4)
    finish("crozier", out + "/crozier.glb", **ARMS)


def sceptre(out):
    """The Pale Sovereign's: a gilt rod with a crowned skull."""
    reset(707)
    _haft("gold", -.36, .62, .036, (-.1, .12))
    for z in (-.38, .2, .56):
        ring8("gold", z, .062, .06)
    skull(T(0, -.0, .66), "bone", .24, True, 1)
    for i in range(7):
        a = i * math.tau / 7
        tube("gold", [(.1 * math.cos(a), .105 * math.sin(a), .87), (.13 * math.cos(a), .135 * math.sin(a), 1.0 + .06 * (i % 2))], [.02, .002], 4)
    ball("rose", .05, T(0, 0, .94), 1)
    finish("sceptre", out + "/sceptre.glb", **ARMS, glow="rose")


def brand(out):
    """The Inquisition's: a long iron with its cross still hot."""
    reset(709)
    _haft("wood", -.6, .5, .04)
    tube("iron", [(0, 0, .46), (0, 0, .98)], [.045, .032], 6)
    ring8("iron", .46, .07, .08)
    prism("furnace", [(-.035, .96), (.035, .96), (.03, 1.14), (.16, 1.13), (.16, 1.2), (.03, 1.19), (.035, 1.38), (-.035, 1.38), (-.03, 1.19), (-.16, 1.2), (-.16, 1.13), (-.03, 1.14)], -.03, .03, None, .008)
    rings("iron", [[Vector((r * math.cos(i * math.tau / 14), y, 1.165 + r * math.sin(i * math.tau / 14))) for i in range(14)] for r, y in ((.2, .012), (.2, .03))])
    finish("brand", out + "/brand.glb", **ARMS, glow="furnace")


def torch_great(out):
    """The Saint of Pyres's: a bundle of faggots, burning."""
    reset(711)
    _haft("wood", -.4, .5, .045)
    for i in range(7):
        a = i * math.tau / 7
        tube("bark" if i % 2 else "beam", [(.03 * math.cos(a), .03 * math.sin(a), .36), (.1 * math.cos(a), .1 * math.sin(a), .8 + .05 * (i % 3))], [.034, .03], 5, None, .003)
    for z in (.44, .62):
        ring8("rust", z, .1 + (z - .44) * .15, .04)
    blaze(T(0, 0, .72), .13, .46, 6)
    finish("torch_great", out + "/torch_great.glb", **ARMS, glow="fire")


def gnaw_axe(out):
    """The Rat King's: a butcher's cleaver on a thigh bone, its edge gnawed."""
    reset(713)
    tube("bone", [(0, 0, -.34), (0, 0, -.26), (.005, 0, .3), (0, 0, .82), (0, 0, .92)], [.075, .046, .04, .05, .08], 6, None, .003)
    grip(-.14, .14, .05, turns=4)
    steel([(.36, .03, .3, .022, .05), (.46, .03, .4, .026, .06), (.66, .03, .37, .026, .06), (.72, .03, .41, .026, .06), (.88, .03, .38, .024, .05), (.94, .06, .28, .014, .03)], "rust", "steel")
    for z in (.42, .82):
        ring8("leather", z, .07, .07)
    for z in (.5, .64, .78):
        ball("iron", .022, T(.09, -.03, z), 0)
    tube("ratskin", [(0, -.05, .3), (.04, -.07, .16), (.0, -.07, .04), (.05, -.08, -.08)], [.018, .015, .01, .002], 4)
    finish("gnaw_axe", out + "/gnaw_axe.glb", **ARMS)


def headsman(out):
    """The Pale Executioner's: one huge bearded blade, a crescent bitten out of it by necks."""
    reset(715)
    tube("wood", [(0, 0, -.5), (.012, 0, .3), (0, 0, 1.1)], [.055, .048, .054], 6)
    steel([(.42, .22, .5, .012, .05), (.5, .1, .62, .026, .07), (.66, .04, .57, .032, .08), (.8, .04, .53, .032, .08), (.94, .04, .58, .032, .08), (1.08, .06, .66, .028, .07), (1.2, .2, .6, .012, .04)], "steel", "edge")
    prism("iron", [(-.16, .72), (.1, .68), (.1, 1.0), (-.16, .96), (-.2, .84)], -.06, .06, None, .016)
    for z in (.74, .92):
        for y in (-.062, .062):
            ball("rust", .022, T(.04, y, z), 0)
    prism("maw", [(.34, .52), (.6, .6), (.54, .78), (.4, .7)], -.036, .036, None, 0, .004)
    grip(-.36, .16, .056, turns=6)
    ring8("iron", -.52, .08, .1)
    finish("headsman", out + "/headsman.glb", **ARMS)


def hook_chain(out):
    """The Duke of Chains's: a hook big enough for a horse."""
    reset(717)
    _haft("iron", -.3, .42, .04, (-.16, .12))
    ring8("gold", .4, .066, .08)
    P = [(0, 0, .44), (0, 0, .66), (.05, 0, .86), (.2, 0, .98), (.36, 0, .92), (.42, 0, .76), (.36, 0, .62)]
    tube("steel", P, [.045, .048, .052, .05, .042, .03, .002], 6)
    tube("steel", [(.41, 0, .8), (.52, 0, .74)], [.026, .002], 5)
    for i in range(6):
        box("iron" if i % 2 else "rust", .034 if i % 2 else .014, .014 if i % 2 else .034, .07, T(.012 * (i % 2), 0, -.36 - i * .055), .004)
    finish("hook_chain", out + "/hook_chain.glb", **ARMS)


def hell_blade(out):
    """Abaddon's: a black iron slab with a furnace down its spine and teeth along its edge."""
    reset(719)
    steel([(.18, -.12, .14, .034, .03), (.34, -.16, .18, .04, .05), (1.2, -.15, .2, .036, .05), (1.44, -.1, .26, .03, .05), (1.8, .06, .12, .006, .01)], "soot", "iron")
    for q in (-1, 1):
        tube("furnace", [(0, q * .04, .24), (.0, q * .043, .8), (.03, q * .038, 1.3), (.08, q * .02, 1.62)], [.008, .026, .02, .002], 4)
    for i in range(6):
        z = .42 + i * .15
        prism("iron", [(-.13, z), (-.13, z + .1), (-.25, z + .09)], -.02, .02, None, .004)
    prism("iron", [(-.42, .22), (-.32, .06), (0, .1), (.32, .06), (.42, .22), (.28, .17), (0, .22), (-.28, .17)], -.06, .06, None, .016)
    skull(T(0, -.03, .06), "iron", .2, True, 1)
    grip(-.42, .06, .054, "leather", turns=7)
    tube("iron", [(0, 0, -.42), (0, 0, -.5), (0, 0, -.64)], [.06, .075, .004], 6)
    finish("hell_blade", out + "/hell_blade.glb", **ARMS, glow="furnace")


ALL = (sword, greatsword, axe, greataxe, bone_axe, dagger, staff, skull_staff, staff_lantern, staff_quill, staff_crown, wand, book, shields, bow, crossbows, quiver, arrows, key_mace, cinder_sword, crozier, sceptre, brand, torch_great, gnaw_axe, headsman, hook_chain, hell_blade)
