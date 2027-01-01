"""Small modelling kit on Blender's bpy: chunky bevelled parts, painted per corner (base colour, baked shade, grime, moss)."""
import bpy, bmesh, math, random
from mathutils import Vector, Matrix, noise
from mathutils.bvhtree import BVHTree

rnd = random.Random(7)
COL = {
    "stone": "a09a8e", "stone2": "8b857a", "pale": "b3ab9a", "inset": "6f6a61", "void": "100e0d", "slate": "5a5752", "slate2": "4b4844",
    "iron": "6e6a62", "rust": "7b5e4b", "steel": "77736c", "edge": "cbc5b6", "bone": "b5a98c", "bone2": "978a6e", "leather": "6a4632",
    "earth": "3a3026", "gold": "95803f", "cloth": "8a3a30", "page": "b8a988", "ink": "26211d", "string": "a39a86", "moss_stone": "56785c", "plaster": "9a8d74", "beam": "57442f", "tile": "8c5648", "tile2": "75493d", "roof": "8a8782", "roof2": "75726d", "thatch": "7a6a48", "canvas": "8c7d62", "soot": "2b2622",
    "window": "eeb25c", "rose": "e8864a", "brew": "6fae74", "furnace": "f0a04c", "violet": "b45ce0", "black": "3a343c", "dirt": "5e4f3f", "moon": "4d6460", "eyes": "ff5a30", "fire": "ff6a14", "heat": "ffb43c", "rift": "9fe8c8", "glow": "5f9a74", "wood": "76634f",
    "fir": "4e5f47", "fir2": "3f4d3f", "bark": "5f5145", "bark2": "6c6056", "leaf": "583a33", "leaf2": "46302c", "grass": "6b6c48", "grass2": "85774f", "fern": "5a6b45", "cap": "75503e",
    "fur": "6a5c4e", "fur2": "4c4239", "hide": "6e6350", "ratskin": "8d6a5c", "chitin": "655b49", "chitin2": "4a4038", "devil": "6b3a30", "devil2": "4a2a26", "troll": "6a6d52", "troll2": "525541", "gem": "8da89e", "gem2": "5f7a74", "maw": "6e2f33", "membrane": "5a3a35",
    "weed": "4c5145", "verdigris": "6b736b", "dyed": "565250", "dyed2": "3f3c3a", "robe": "a8a4a2",
    "flesh": "877f6a", "pallor": "9c8f7c", "tan": "8a6b52", "shroud": "8b8c83", "shroud2": "6d6e68", "wine": "6e3531", "wine2": "55302c",
    "hex": "5f6c7a", "hex2": "444e5a", "reap": "5d4764", "brass": "736749",
}
parts = []


def lin(h):
    c = [int(h[i:i + 2], 16) / 255 for i in (0, 2, 4)]
    return Vector([x / 12.92 if x <= .04045 else ((x + .055) / 1.055) ** 2.4 for x in c])


def reset(seed=7):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    parts.clear()
    rnd.seed(seed)


def mat(name):
    m = bpy.data.materials.get(name)
    if not m:
        m = bpy.data.materials.new(name)
    return m


def add(bm, col, bevel=0.0, jit=0.0, M=None, keep=True):
    bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
    if jit:
        for v in bm.verts:
            v.co += Vector([rnd.uniform(-jit, jit) for _ in range(3)])
    if bevel:
        es = [e for e in bm.edges if len(e.link_faces) == 2 and e.calc_face_angle(0) > 0.5]
        bmesh.ops.bevel(bm, geom=es, offset=bevel, segments=1, affect='EDGES', profile=0.5, clamp_overlap=True)
    if M is not None:
        bm.transform(M)
    me = bpy.data.meshes.new("p")
    bm.to_mesh(me)
    bm.free()
    me.materials.append(mat(col))
    o = bpy.data.objects.new("p", me)
    bpy.context.scene.collection.objects.link(o)
    if keep:
        parts.append(o)
    return o


def T(x=0, y=0, z=0, rx=0, ry=0, rz=0, s=1):
    return Matrix.Translation((x, y, z)) @ Matrix.Rotation(rz, 4, 'Z') @ Matrix.Rotation(ry, 4, 'Y') @ Matrix.Rotation(rx, 4, 'X') @ Matrix.Scale(s, 4)


def box(col, sx, sy, sz, M=None, bevel=0.04, jit=0.0, top=1.0, topy=None, keep=True):
    """A block standing on z=0; `top` narrows its upper end."""
    ty = top if topy is None else topy
    bm = bmesh.new()
    vs = [bm.verts.new((x * sx / 2 * (top if z else 1), y * sy / 2 * (ty if z else 1), z * sz)) for z in (0, 1) for x, y in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
    for f in ((0, 1, 2, 3), (4, 5, 6, 7), (0, 1, 5, 4), (1, 2, 6, 5), (2, 3, 7, 6), (3, 0, 4, 7)):
        bm.faces.new([vs[i] for i in f])
    return add(bm, col, bevel, jit, M, keep)


def prism(col, pts, y0, y1, M=None, bevel=0.03, jit=0.0, keep=True):
    """An outline drawn in x,z, given depth from y0 (front) to y1."""
    bm = bmesh.new()
    a = [bm.verts.new((x, y0, z)) for x, z in pts]
    b = [bm.verts.new((x, y1, z)) for x, z in pts]
    bm.faces.new(a)
    bm.faces.new(b)
    n = len(pts)
    for i in range(n):
        bm.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i]))
    return add(bm, col, bevel, jit, M, keep)


def rings(col, rows, M=None, bevel=0.0, jit=0.0, keep=True):
    """Closed loops of points stacked into a skin, capped at both ends."""
    bm = bmesh.new()
    vs = [[bm.verts.new(p) for p in r] for r in rows]
    n = len(rows[0])
    for a, b in zip(vs, vs[1:]):
        for i in range(n):
            bm.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i]))
    bm.faces.new(vs[0])
    bm.faces.new(vs[-1])
    return add(bm, col, bevel, jit, M, keep)


def tube(col, pts, r, n=5, M=None, jit=0.0):
    """A bar through points; r is one radius or one per point."""
    pts = [Vector(p) for p in pts]
    rs = r if isinstance(r, (list, tuple)) else [r] * len(pts)
    rows = []
    for i, p in enumerate(pts):
        d = (pts[min(i + 1, len(pts) - 1)] - pts[max(i - 1, 0)]).normalized()
        u = d.cross(Vector((0, 1, 0)) if abs(d.y) < .9 else Vector((1, 0, 0))).normalized()
        w = d.cross(u)
        rows.append([p + (u * math.cos(k * math.tau / n) + w * math.sin(k * math.tau / n)) * rs[i] for k in range(n)])
    return rings(col, rows, M, jit=jit)


def bricks(rows, col="stone", M=None, course=.52, long=.95, gap=.045, off=.035, skip=.0, hole=None):
    """Courses of stone laid on a wall that faces -y, two triangles a stone. `rows` gives (z, left x, right x, y of the
    wall) from the ground up; between two rows the edges run straight, so towers may taper and gables come to a point."""
    M = M or Matrix()
    at = lambda z: next(((a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t, a[3] + (b[3] - a[3]) * t) for a, b in zip(rows, rows[1:]) if a[0] - 1e-6 <= z <= b[0] + 1e-6 for t in ((z - a[0]) / (b[0] - a[0]),)))
    z0, z1 = rows[0][0], rows[-1][0]
    n = max(1, round((z1 - z0) / course))
    quads = {}
    for i in range(n):
        lo, hi = z0 + (z1 - z0) * i / n + gap / 2, z0 + (z1 - z0) * (i + 1) / n - gap / 2
        a, b = at(lo), at(hi)
        wide = a[1] - a[0]
        k = max(1, round(wide / long))
        cuts = [0.0] + [(j + .5 * (i % 2) + rnd.uniform(-.13, .13)) / k for j in range(0 if i % 2 else 1, k)] + [1.0]
        for u, v in zip(cuts, cuts[1:]):
            if rnd.random() < skip:
                continue
            x0, x1 = a[0] + wide * u + gap / 2, a[0] + wide * v - gap / 2
            y0, y1 = max(b[0], x0), min(b[1], x1)
            if x1 - x0 < .06 or y1 - y0 < .02:
                continue
            if hole and any(math.hypot(x - hole[0], z - hole[1]) < hole[2] - .1 for x in (x0, (x0 + x1) / 2, x1) for z in (lo, hi)):   # (x, z, r) of a round window
                continue
            c = rnd.choice((col, col, col, col + "2" if col + "2" in COL else col, "pale" if col == "stone" else col))
            quads.setdefault(c, []).append([(x0, a[2] - off, lo), (x1, a[2] - off, lo), (y1, b[2] - off, hi), (y0, b[2] - off, hi)])
    for c, qs in quads.items():
        me = bpy.data.meshes.new("p")
        me.from_pydata([M @ Vector(p) for q in qs for p in q], [], [tuple(range(i * 4, i * 4 + 4)) for i in range(len(qs))])
        me.materials.append(mat(c))
        o = bpy.data.objects.new("p", me)
        bpy.context.scene.collection.objects.link(o)
        parts.append(o)


def walls(w, d, h, M=None, top=1.0, col="stone", sides=(0, 1, 2, 3), **k):
    """A block of masonry standing on z=0, its courses laid on the given sides (0 is the front, then right, back, left)."""
    M = M or Matrix()
    o = box("inset", w, d, h, M, 0, 0, top)
    for q in sides:
        a, b = ((w, d), (d, w))[q % 2]
        bricks([(0, -a / 2, a / 2, -b / 2), (h, -a / 2 * top, a / 2 * top, -b / 2 * top)], col, M @ Matrix.Rotation(q * math.pi / 2, 4, 'Z'), **k)
    return o


def ball(col, r, M=None, sub=1, scale=(1, 1, 1), jit=0.0, keep=True):
    bm = bmesh.new()
    bmesh.ops.create_icosphere(bm, subdivisions=sub, radius=r)
    bm.transform(Matrix.Diagonal((*scale, 1)))
    return add(bm, col, 0, jit, M, keep)


def blaze(M, r=.2, h=.5, n=5):
    """A fire: a hot heart low down with tongues of flame twisting up round it, `r` wide and `h` high."""
    ball("heat", r * .72, M @ T(0, 0, r * .35), 1, (1, 1, 1.25), r * .08)
    tube("heat", [(0, 0, r * .6), (r * .12, 0, h * .45), (0, r * .1, h * .72)], [r * .45, r * .3, r * .03], 5, M)
    for k in range(n):
        a = k * math.tau / n + rnd.uniform(-.2, .2)
        t = h * (1 if k == 0 else rnd.uniform(.5, .85))
        q = [(r * .8, 0, 0), (r * .95, .25, .3), (r * .55, .6, .65), (r * .3, 1.0, 1)]
        tube("fire", [(d * math.cos(a + w), d * math.sin(a + w), z * t) for d, w, z in q], [r * .3, r * .34, r * .2, r * .02], 4, M)


def arch(w, spring, k=1.0, n=5, z0=0.0):
    """Pointed gothic arch outline: width w, straight to `spring`, then two arcs (k: how sharp)."""
    h = w / 2
    R = w * k
    cx = R - h
    a1 = math.acos(cx / R)
    right = [(-cx + R * math.cos(a1 * i / n), spring + R * math.sin(a1 * i / n)) for i in range(n + 1)]
    return [(-h, z0), (h, z0)] + right + [(-x, z) for x, z in reversed(right[:-1])]


def cut(target, *cutters):
    for c in cutters:
        m = target.modifiers.new("b", 'BOOLEAN')
        m.operation = 'DIFFERENCE'
        m.solver = 'EXACT'
        m.material_mode = 'TRANSFER'
        m.object = c
        with bpy.context.temp_override(object=target, active_object=target, selected_objects=[target]):
            bpy.ops.object.modifier_apply(modifier="b")
        bpy.data.objects.remove(c)
    return target


def skull(M, bone="bone", s=1.0, jaw=True, sub=2):
    """A blunt low-poly skull, about 1 high, looking to -y."""
    M = M @ Matrix.Scale(s, 4)
    c = ball(bone, .42, M @ T(0, 0, .62), sub, (1.0, 1.08, .92), .008)
    cut(c, *[ball("void", .135, M @ T(x * .165, -.40, .56, ry=x * .25), 0 if sub < 2 else 1, (1.05, 1.2, .95), keep=False) for x in (-1, 1)],
        prism("void", [(-.055, .32), (.055, .32), (0, .46)], -.6, -.3, M, 0, keep=False))
    face = box(bone, .46, .36, .26, M @ T(0, -.21, .17), .04, .006, 1.16)
    cut(face, prism("void", [(-.06, .30), (.06, .30), (0, .47)], -.6, -.33, M, 0, keep=False))
    for x in (-1, 1):   # cheek and brow
        box(bone, .12, .22, .1, M @ T(x * .25, -.24, .34, ry=x * .3), .025, .005)
        box(bone, .24, .1, .075, M @ T(x * .15, -.40, .66, ry=-x * .32), .02, .004)
    if jaw:
        box(bone, .38, .28, .13, M @ T(0, -.21, -.02), .035, .006, 1.1)
        for i in range(5):
            box("edge" if bone == "bone" else bone, .058, .05, .1, M @ T((i - 2) * .075, -.375, .09), .012, .003)


def finish(name, out, moss=0.0, grime=0.3, glow=False, shade=0.62, dist=1.2, seed=0.0, scars=0.12, sink=None, rig=None, gain=1.0, anims=False):
    """Join, paint and write one .glb with its look in vertex colours."""
    bpy.ops.object.select_all(action='DESELECT')
    for o in parts:
        o.select_set(True)
    bpy.context.view_layer.objects.active = parts[0]
    bpy.ops.object.join()
    o = bpy.context.view_layer.objects.active
    o.name = o.data.name = name
    me = o.data
    bm = bmesh.new()
    bm.from_mesh(me)
    if sink is not None:   # nothing under the ground is ever seen
        for v in bm.verts:
            v.co.z = max(v.co.z, sink)
    bmesh.ops.dissolve_degenerate(bm, dist=1e-4, edges=bm.edges)
    pid = bm.faces.layers.int.new("pid")
    for i, f in enumerate(bm.faces):
        f[pid] = i
    bmesh.ops.triangulate(bm, faces=bm.faces)
    bm.faces.ensure_lookup_table()
    tree = BVHTree.FromBMesh(bm)
    names = [m.name for m in me.materials]
    top = max(v.co.z for v in bm.verts)
    dirs = []
    for i in range(48):   # rays over a half ball
        z = 1 - (i + .5) / 48
        a = i * 2.39996
        r = math.sqrt(1 - z * z)
        dirs.append(Vector((r * math.cos(a), r * math.sin(a), z)))
    def closed(f):   # a face shut in on every side, or lying on the ground
        c = f.calc_center_median()
        if sink is not None and f.normal.z < -.9 and c.z < sink + .02:
            return True
        q = f.normal.to_track_quat('Z', 'Y')
        A, B, C = (v.co for v in f.verts)
        for p in [(A * i + B * j + C * (6 - i - j)) / 6 for i in range(7) for j in range(7 - i)]:
            p = p.lerp(c, .06)
            for d in dirs[::2]:
                w = q @ d
                if tree.ray_cast(p + f.normal * .004, w, 40)[0] is None and not (sink is not None and p.z < sink + .02 and w.z < 0):
                    return False
        return True
    gone = [f for f in bm.faces if closed(f)]
    bmesh.ops.delete(bm, geom=gone, context='FACES')
    bm.faces.ensure_lookup_table()
    cl = bm.loops.layers.float_color.new("Color")
    mossc = lin("4c5433")
    cache = {}
    pid = bm.faces.layers.int["pid"]
    whole = {}   # the middle shade and tint of each flat face, so long faces don't show their triangles
    def occ(p, n):
        key = (round(p.x, 2), round(p.y, 2), round(p.z, 2), round(n.x, 1), round(n.y, 1), round(n.z, 1))
        if key not in cache:
            q = n.to_track_quat('Z', 'Y')
            hit = 0
            for d in dirs:
                w = q @ d
                if p.z + w.z * dist < 0 and moss:   # the ground shades it too
                    hit += .45
                    continue
                h = tree.ray_cast(p + n * .012, w, dist)
                if h[0] is not None:
                    hit += 1 - (h[3] / dist) * .7
            cache[key] = hit / len(dirs)
        return cache[key]
    for f in bm.faces:
        whole.setdefault(f[pid], []).append((f.calc_area() + 1e-9, occ(f.calc_center_median(), f.normal), f.calc_center_median(), rnd.uniform(-scars, scars)))
    for k, v in whole.items():
        a = sum(x[0] for x in v)
        whole[k] = (sum(x[0] * x[1] for x in v) / a, sum((x[2] * x[0] for x in v), Vector()) / a, v[0][3])
    for f in bm.faces:
        n = f.normal
        base = lin(COL[names[f.material_index]])
        nm = names[f.material_index]
        ctr = f.calc_center_median()
        tint = 1 + noise.noise(whole[f[pid]][1] * 1.7 + Vector((seed, 3, 1))) * scars * 1.6 + whole[f[pid]][2] * .5
        for l in f.loops:
            p = l.vert.co.lerp(ctr, .06)
            sh = occ(p, n) * .45 + whole[f[pid]][0] * .55
            c = base * (1 - shade * min(1, sh * 1.25)) * tint
            if nm not in ("glow", "void", "window", "rose", "brew", "furnace", "violet", "moon", "eyes", "rift", "fire", "heat"):
                c *= 1 - grime * .55 * max(0, 1 - l.vert.co.z / (top * .45)) ** 1.5
                if moss and nm not in ("iron", "rust", "earth"):
                    k = max(0, n.z - .1) * .7 + noise.noise(l.vert.co * 1.3 + Vector((seed, 0, 5))) * 1.1 + .28 * max(0, 1 - l.vert.co.z / (top * .5)) - .30
                    c = c.lerp(mossc * (1 - shade * sh), max(0, min(.75, k * 1.6)) * moss)
            c *= gain if nm != "void" else 1
            l[cl] = (max(0, c.x), max(0, c.y), max(0, c.z), 1)
        f.smooth = False
    lamp = glow if isinstance(glow, str) else "glow"   # which paint gives light
    gi = names.index(lamp) if lamp in names else -1
    hot = names.index("heat") if glow and "heat" in names else -1   # a flame's heart: a second light of its own
    dye = names.index("robe") if "robe" in names else -1   # cloth the game dyes by itself
    last = 1 + bool(glow) + (hot >= 0)
    lit = [1 if f.material_index == gi and glow else 2 if f.material_index == hot and glow else last if f.material_index == dye else 0 for f in bm.faces]
    bm.to_mesh(me)
    bm.free()
    me.materials.clear()
    for nm in ["own_painted"] + (["own_glow"] if glow else []) + (["own_heat"] if hot >= 0 else []) + (["own_robe"] if dye >= 0 else []):
        m = bpy.data.materials.new(nm)
        m.use_nodes = True
        b = m.node_tree.nodes.get("Principled BSDF")
        b.inputs["Roughness"].default_value = 1.0 if moss or grime else .7
        b.inputs["Metallic"].default_value = 0.0
        if nm in ("own_glow", "own_heat"):
            b.inputs["Base Color"].default_value = (0, 0, 0, 1)   # its own light only: a lamp beside it would wash it white
            b.inputs["Emission Color"].default_value = (*lin(COL[lamp if nm == "own_glow" else "heat"]), 1)
            b.inputs["Emission Strength"].default_value = 1.0
        else:
            a = m.node_tree.nodes.new("ShaderNodeVertexColor")
            a.layer_name = "Color"
            m.node_tree.links.new(a.outputs[0], b.inputs["Base Color"])
        me.materials.append(m)
    me.polygons.foreach_set("material_index", lit)   # only now: clearing the materials set every face back to the first
    me.color_attributes.active_color = me.color_attributes["Color"]
    if rig:
        rig(o)
    bpy.ops.export_scene.gltf(filepath=out, export_format='GLB', export_yup=True, export_vertex_color='ACTIVE', export_texcoords=False, export_animations=anims, **(dict(export_animation_mode='NLA_TRACKS') if anims else {}))
    print("MADE", name, "hidden", len(gone), "->", len(me.polygons), "tris", [round(x, 2) for x in o.dimensions])
