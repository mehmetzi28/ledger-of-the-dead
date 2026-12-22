"""The clips of the shared rig: every move a two-legged body makes. A move is a few poses in time, written as a person
would describe them (where the hips are, where the feet stand, where each hand is and which way its blade points); the
legs and arms are solved to reach, so a planted foot stays planted. One file, art/own/clips.glb; names in CLIPS.

A pose is a dict of numbers:
  hip (dx dy dz)  hr (rx ry rz)   the hips, moved and turned
  sp ch hd (rx ry rz)             spine, chest and head, each turned on the one below it
  lf rf (x y z pitch yaw)         the ankles; `loose` 0..1 lets the feet go with the hips (a fall)
  lh rh (x y z)                   the grips, where they would be with the chest at rest; lt rt the way a thumb (a blade)
                                  points; la ra the way the fingers point (0 0 0: along the forearm); le re the elbows
Turns: rx nods forward, ry leans to its left, rz turns to its left. Fronts look to -y, its left is +x."""
import math
import bpy
from mathutils import Vector, Matrix, Quaternion, Euler
from kit import *
import bodies
from creatures import ease, bump

TAU = math.tau
sin, cos = math.sin, math.cos
FPS = 30

REST = dict(hip=(0, 0, -.025), hr=(0, 0, 0), sp=(0, 0, 0), ch=(0, 0, 0), hd=(0, 0, 0),
            lf=(.15, .024, .1, 0, .12), rf=(-.15, .024, .1, 0, -.12), loose=(0,),
            lh=(.42, -.1, .92), rh=(-.42, -.1, .92), lt=(-.1, -.9, -.2), rt=(.05, -.9, -.35),
            la=(0, 0, 0), ra=(0, 0, 0), le=(.5, .9, -.3), re=(-.5, .9, -.3))


def P(base=None, **k):
    d = dict(base or REST)
    for n, v in k.items():
        d[n] = v if isinstance(v, tuple) else (v,)
    return d


def mix(a, b, t):
    return {n: tuple(x + (y - x) * t for x, y in zip(a[n], b[n])) for n in a}


EASE = {"s": lambda t: t * t * (3 - 2 * t), "in": lambda t: t * t * t, "out": lambda t: 1 - (1 - t) ** 3, "l": lambda t: t}
LAG = {"hd": .5, "ch": .25, "sp": .1, "lh": .4, "rh": .35, "lt": .5, "rt": .55}   # of `drag`: the hips lead, the blade trails


def keys(ks, drag=.06):
    """ks: (share of the clip, pose[, how it is reached]). The parts higher up arrive a little later, except where a
    blow lands: there ("in") they all meet."""
    def at(t, names):
        t = max(0, min(1, t))
        for (a, pa, *_), (b, pb, *e) in zip(ks, ks[1:]):
            if t <= b:
                q = EASE[e[0] if e else "s"]((t - a) / (b - a))
                return {n: tuple(x + (y - x) * q for x, y in zip(pa[n], pb[n])) for n in names}
        return {n: ks[-1][1][n] for n in names}

    def f(t):
        d = 1.0
        for (a, *_), (b, _, *e) in zip(ks, ks[1:]):
            if e and e[0] == "in" and a - .1 < t < b + .12:
                d = min(d, abs(t - b) / (b - a) if t < b else (t - b) / .12)
        out = {}
        for n in REST:
            out.update(at(t - LAG.get(n, 0) * drag * d * (t < .999), (n,)))
        return out
    return f


# ---------------------------------------------------------------- solving

def frame(d, up):
    """A turn's axes from a direction and roughly what stands across it."""
    d = Vector(d).normalized()
    u = Vector(up)
    u = u - d * u.dot(d)
    if u.length < 1e-4:
        u = d.orthogonal()
    u.normalize()
    return Matrix((d, u, d.cross(u))).transposed()


def turn(d0, u0, d1, u1):
    return frame(d1, u1) @ frame(d0, u0).transposed()


def reach(a, c, l1, l2, pole):
    """The middle joint of a limb from a to c, bent toward the pole; c comes nearer if it is too far."""
    v = c - a
    d = min(v.length, (l1 + l2) * .9985)
    d = max(d, abs(l1 - l2) + .02)
    v = v.normalized()
    x = (l1 * l1 - l2 * l2 + d * d) / (2 * d)
    h = math.sqrt(max(0, l1 * l1 - x * x))
    p = pole - v * pole.dot(v)
    p = p.normalized() if p.length > 1e-4 else v.orthogonal()
    return a + v * x + p * h, a + v * d


def solve(arm, p, free=None):
    """Bone name -> (world turn, world place of its start)."""
    R0 = {b.name: b.head_local.copy() for b in arm.data.bones}
    E = lambda r: Euler(r, 'XYZ').to_matrix()
    out = {"root": (Matrix.Identity(3), R0["root"].copy())}
    hp, hr = R0["hips"] + Vector(p["hip"]), E(p["hr"])
    out["hips"] = (hr, hp)
    at, r = hp, hr
    prev = "hips"
    for n, k in (("spine", "sp"), ("chest", "ch"), ("head", "hd")):
        at = at + r @ (R0[n] - R0[prev])
        r = r @ E(p[k])
        out[n] = (r, at)
        prev = n
    cr, cp = out["chest"]
    loose = p["loose"][0]
    for s, x in (("l", 1), ("r", -1)):
        # leg
        hipj = hp + hr @ (R0["upperleg." + s] - R0["hips"])
        f = p[s + "f"]
        t = Vector(f[:3])
        fr = E((f[3], 0, f[4]))
        if loose > 0:
            t = t.lerp(hp + hr @ (t - R0["hips"]), loose)
            fr = fr.to_quaternion().slerp((hr @ fr).to_quaternion(), loose).to_matrix()
        l1, l2 = (R0["lowerleg." + s] - R0["upperleg." + s]).length, (R0["foot." + s] - R0["lowerleg." + s]).length
        fwd = (hr @ Vector((0, -1, 0))).lerp(fr @ Vector((0, -1, 0)), .5) + hr @ Vector((x * .12, 0, 0))
        k, e = reach(hipj, t, l1, l2, fwd)
        side = lambda a, b: (b - a).cross(fwd)
        d0a, d0b = R0["lowerleg." + s] - R0["upperleg." + s], R0["foot." + s] - R0["lowerleg." + s]
        X = Vector((1, 0, 0))
        h = -(e - hipj).cross(fwd).normalized()   # the knee's hinge
        out["upperleg." + s] = (turn(d0a, X, k - hipj, h), hipj)
        out["lowerleg." + s] = (turn(d0b, X, e - k, h), k)
        out["foot." + s] = (fr, e)
        toe = max(0, min(.9, f[3])) * (1 - loose) if f[2] > .1 else 0
        out["toes." + s] = (fr @ E((-toe, 0, 0)), e + fr @ (R0["toes." + s] - R0["foot." + s]))
        # arm
        sh = cp + cr @ (R0["upperarm." + s] - R0["chest"])
        grip = cp + cr @ (Vector(p[s + "h"]) - R0["chest"])
        T_ = cr @ Vector(p[s + "t"])
        A_ = cr @ Vector(p[s + "a"])
        pole = cr @ Vector(p[s + "e"])
        l1, l2 = (R0["lowerarm." + s] - R0["upperarm." + s]).length, (R0["wrist." + s] - R0["lowerarm." + s]).length
        off = R0["handslot." + s] - R0["wrist." + s]
        d0, t0 = Vector((x, 0, 0)), Vector((0, -1, 0))
        F = grip - sh
        for i in range(8):   # the wrist that brings the grip where it should be
            Fn = A_ * .8 + F.normalized() * .2 if A_.length > .01 else F
            # a wrist bends only so far off the forearm
            hr_ = turn(t0, d0, T_, Fn)
            e, w = reach(sh, grip - hr_ @ off, l1, l2, pole)
            F = w - e
        h0 = Vector((0, 0, -x))
        h = (e - sh).cross(w - e)
        h = h.normalized() if h.length > 1e-5 else h0
        ua = turn(d0, h0, e - sh, h)
        la = turn(d0, h0, w - e, h)
        # the forearm takes half the hand's twist, so the wrist's skin does not wring
        near = la.to_quaternion().slerp(turn(d0, t0, w - e, hr_ @ t0).to_quaternion(), .5).to_matrix()
        out["upperarm." + s] = (ua, sh)
        out["lowerarm." + s] = (near, e)
        out["wrist." + s] = (hr_, w)
        out["hand." + s] = (hr_, w + hr_ @ (R0["hand." + s] - R0["wrist." + s]))
        out["handslot." + s] = (hr_, w + hr_ @ off)
    for n, (at, rot, w) in (free or {}).items():   # a bone on its own (a skeleton falling apart)
        r, a = out[n]
        out[n] = (r.to_quaternion().slerp(E(rot).to_quaternion(), w).to_matrix(), a.lerp(Vector(at), w))
    for s in "lr" if free else "":   # what it held and its toes stay with the hand and the foot
        for n, on in (("handslot.", "hand."), ("toes.", "foot.")):
            r, a = out[on + s]
            out[n + s] = (r, a + r @ (R0[n + s] - R0[on + s]))
    return out


def bake(arm, name, length, f):
    act = bpy.data.actions.new(name)
    arm.animation_data_create()
    arm.animation_data.action = act
    n = max(2, round(length * FPS))
    M = {b.name: b.matrix_local.to_3x3() for b in arm.data.bones}
    R0 = {b.name: b.head_local.copy() for b in arm.data.bones}
    par = {b.name: b.parent.name if b.parent else None for b in arm.data.bones}
    last = {}
    for i in range(n + 1):
        got = f(i / n)
        pose, free = got if isinstance(got, tuple) else (got, None)
        W = solve(arm, pose, free)
        for pb in arm.pose.bones:
            b = pb.name
            r, at = W[b]
            if par[b]:
                pr, pa = W[par[b]]
                D = pr.transposed() @ r
                L = pr.transposed() @ (at - pa) - (R0[b] - R0[par[b]])
            else:
                D, L = r, at - R0[b]
            q = (M[b].transposed() @ D @ M[b]).to_quaternion()
            if b in last and q.dot(last[b]) < 0:
                q.negate()
            last[b] = q
            pb.rotation_mode = 'QUATERNION'
            pb.rotation_quaternion = q
            pb.keyframe_insert("rotation_quaternion", frame=i)
            if b == "hips" or free:
                pb.location = M[b].transposed() @ L
                pb.keyframe_insert("location", frame=i)
            else:
                pb.location = (0, 0, 0)
    tr = arm.animation_data.nla_tracks.new()
    tr.name = name
    st = tr.strips.new(name, 0, act)
    st.name = name
    tr.mute = True
    arm.animation_data.action = None


# ---------------------------------------------------------------- standing

LOW = P(rh=(-.44, -.16, .95), rt=(.12, -.9, -.45), lh=(.44, -.08, .92))
GUARD = P(hip=(0, .02, -.085), hr=(.06, 0, -.16), sp=(.08, 0, 0), ch=(.06, 0, -.1), hd=(-.12, 0, .24),
          lf=(.19, -.15, .1, 0, .1), rf=(-.2, .2, .1, 0, -.55), rh=(-.42, -.34, 1.1), rt=(-.02, -.7, .72), lh=(.36, -.36, 1.16), lt=(-.4, -.4, .8))
TWO = P(GUARD, rh=(-.2, -.4, 1.02), rt=(.55, -.5, .7), lh=(-.02, -.42, .84), lt=(.55, -.5, .7), re=(-1, .3, -.3), le=(1, .3, -.3))
SHIELD = P(GUARD, hr=(.05, 0, -.3), ch=(.08, 0, -.12), hd=(-.12, 0, .4), lh=(.12, -.5, 1.3), lt=(0, -.05, 1), la=(-1, -.15, 0), le=(1, .1, -.5),
           rh=(-.5, .02, 1.16), rt=(.3, -.7, .7))
FISTS = P(GUARD, rh=(-.26, -.38, 1.36), rt=(.35, .1, 1), lh=(.24, -.48, 1.4), lt=(-.35, .1, 1), re=(-.7, .2, -.8), le=(.7, .2, -.8))
DUAL = P(GUARD, hip=(0, .0, -.13), hr=(.14, 0, 0), lf=(.24, -.1, .1, 0, .3), rf=(-.24, .12, .1, 0, -.4), hd=(-.2, 0, .1),
         rh=(-.48, -.3, 1.08), rt=(.5, -.7, .35), lh=(.48, -.3, 1.08), lt=(-.5, -.7, .35))
STAFF = P(GUARD, hip=(0, .03, -.05), lf=(.17, -.08, .1, 0, .15), rf=(-.17, .12, .1, 0, -.4), rh=(-.46, -.3, 1.14), rt=(.06, -.12, 1), lh=(.3, -.44, 1.2), lt=(.9, .1, .3), la=(-.1, -1, .15))
BOW = P(GUARD, hip=(0, .03, -.06), hr=(.03, 0, -.75), ch=(.04, 0, -.15), hd=(-.06, 0, .85), lf=(.2, -.14, .1, 0, -.3), rf=(-.16, .2, .1, 0, -1.2),
        lh=(.36, -.36, 1.02), lt=(-.55, -.3, .75), la=(.1, -1, -.2), rh=(-.02, -.36, 1.08), rt=(.4, .1, .9), ra=(.8, -.5, 0))
XBOW = P(GUARD, rh=(-.2, -.38, 1.08), rt=(.15, .35, 1), ra=(.35, -1, -.35), lh=(.06, -.5, 1.02), lt=(.8, -.4, .3), la=(-.5, -.6, .5), re=(-.8, .6, -.6), le=(.8, .3, -.8))


def breathe(base, amp=1.0, look=.0, sway=.012, lift=.012, beats=1):
    """A stance that lives: weight from foot to foot, breath in the chest, a slow turn of the head."""
    def f(t):
        a, b = sin(t * TAU), sin(t * TAU * 2 * beats)
        c = cos(t * TAU * 2 * beats)
        p = dict(base)
        add = lambda n, *d: p.__setitem__(n, tuple(x + y for x, y in zip(p[n], d)))
        add("hip", sway * a, 0, -.006 * amp * (1 - c))
        add("hr", 0, .025 * a * amp, .02 * a * amp)
        add("sp", .012 * b * amp, -.02 * a * amp, 0)
        add("ch", -.022 * b * amp, -.01 * a * amp, -.02 * a * amp)
        add("hd", .015 * b * amp, 0, look * sin(t * TAU + .6) + look * .4 * sin(t * TAU * 2))
        add("lh", .004 * b, 0, lift * sin(t * TAU * 2 * beats - .7) * amp)
        add("rh", -.004 * b, 0, lift * sin(t * TAU * 2 * beats - .9) * amp)
        add("rt", 0, 0, .03 * sin(t * TAU * 2 * beats - 1.3) * amp)
        return p
    return f


def idle_bones(t):
    """The dead do not breathe: they hang, sway, and now and then something slips and is caught."""
    a = sin(t * TAU)
    j = bump(t, .56, .6, .68)
    k = bump(t, .14, .22, .4)
    return P(LOW, hip=(.022 * a, .02, -.05 - .015 * j), hr=(.05, .05 * a, .05 * a), sp=(.14, -.05 * a, 0), ch=(.12 + .05 * j, -.03 * a, -.05 * a + .1 * j),
             hd=(-.12 + .16 * j - .05 * k, .13 * sin(t * TAU + .5) + .16 * k, .2 * sin(t * TAU + 1) - .25 * j), lf=(.17, -.05, .1, 0, .35), rf=(-.17, .08, .1, 0, -.3),
             rh=(-.44, -.24, .92 - .02 * j), rt=(.15, -.85, -.5 + .06 * a), lh=(.42, -.24 + .02 * a, .93 + .05 * j), lt=(-.3, -.8, -.3))


# ---------------------------------------------------------------- walking

def gait(A, lift, duty, hipz, bob, lean, arms, base, wide=.13, limp=0.0, twist=.1, up=.0):
    """A walk or a run: each foot is down for `duty` of the cycle and passes from A before the hips to A behind them."""
    def foot(p, x, k=1.0):
        p %= 1.0
        a = A * k
        if p < duty:
            q = p / duty
            y = -a + 2 * a * q
            pitch = -.32 * (1 - ease(q, 0, .22)) + .55 * ease(q, .7, 1)
            z = .1 + .075 * ease(q, .7, 1)
        else:
            q = (p - duty) / (1 - duty)
            y = a - 2 * a * EASE["s"](q)
            z = .1 + .075 * (1 - ease(q, 0, .4)) + lift * k * sin(math.pi * q) ** 1.2 + .02 * ease(q, .7, 1)
            pitch = .55 + .45 * bump(q, 0, .25, .6) - (.55 + .32) * ease(q, .3, .95)
        return (x * wide, y + .02, z, pitch, x * .1)

    def f(t):
        s, c = sin(t * TAU), cos(t * TAU)
        c2 = cos(2 * t * TAU)
        p = dict(base)
        p["lf"], p["rf"] = foot(t, 1), foot(t + .5, -1, 1 - limp)
        # the left foot is forward at t = 0, so the right hand is
        p["hip"] = (.022 * sin((t - .02) * TAU) * (1 - up), 0, hipz - bob * cos(2 * (t - .02) * TAU) - limp * .1 * max(0, -s))
        p["hr"] = (lean, .045 * s + limp * .2 * max(0, -s), -twist * c)
        p["sp"] = (lean * .5, -.03 * s, twist * .7 * c)
        p["ch"] = (lean * .4, -.03 * s, twist * 1.1 * c)
        p["hd"] = (-lean * 1.3 + .02 * c2, .02 * s, -twist * .8 * c)
        b = base
        p["rh"] = (b["rh"][0], b["rh"][1] - arms * c, b["rh"][2] + abs(arms) * .25 * max(0, c))
        p["lh"] = (b["lh"][0], b["lh"][1] + arms * c, b["lh"][2] + abs(arms) * .25 * max(0, -c))
        return p
    return f


WALK = P(LOW, rh=(-.42, -.06, .98), rt=(.1, -.95, -.1), lh=(.42, -.04, .96))
SHAMBLE = P(LOW, rh=(-.46, -.22, .95), rt=(.1, -.85, -.5), lh=(.4, -.34, 1.02), lt=(-.6, -.7, .1))
RUN = P(LOW, rh=(-.4, -.14, 1.16), rt=(.2, -.8, .5), lh=(.38, -.12, 1.16), lt=(-.3, -.7, .5), le=(.3, 1, -.2), re=(-.3, 1, -.2))

# ---------------------------------------------------------------- blows

chop = keys([(0, GUARD),
             (.32, P(GUARD, hip=(-.05, .1, -.05), hr=(-.08, 0, -.4), sp=(-.1, 0, -.1), ch=(-.16, 0, -.3), hd=(.05, 0, .72), rh=(-.44, -.0, 1.98), rt=(.15, .75, .7), re=(-1, .3, .2), lh=(.34, -.46, 1.34), lf=(.19, -.2, .16, -.2, .1))),
             (.4, P(GUARD, hip=(-.05, .11, -.06), hr=(-.08, 0, -.42), sp=(-.12, 0, -.1), ch=(-.18, 0, -.34), hd=(.05, 0, .76), rh=(-.42, .03, 2.0), rt=(.15, .9, .5), re=(-1, .3, .2), lh=(.34, -.46, 1.34), lf=(.19, -.26, .17, -.2, .1))),
             (.54, P(GUARD, hip=(.02, -.16, -.17), hr=(.22, 0, .25), sp=(.2, 0, .1), ch=(.22, 0, .22), hd=(-.35, 0, -.45), rh=(-.14, -.62, 1.22), rt=(.1, -.95, -.1), lh=(.5, .02, 1.12), lf=(.2, -.42, .1, 0, .1), rf=(-.2, .22, .16, .5, -.4)), "in"),
             (.64, P(GUARD, hip=(.03, -.18, -.2), hr=(.28, 0, .32), sp=(.24, 0, .12), ch=(.25, 0, .28), hd=(-.42, 0, -.55), rh=(-.02, -.5, .92), rt=(.35, -.7, -.65), lh=(.5, .06, 1.1), lf=(.2, -.42, .1, 0, .1), rf=(-.2, .22, .17, .55, -.4)), "out"),
             (.74, P(GUARD, hip=(.02, -.14, -.18), hr=(.24, 0, .26), sp=(.2, 0, .1), ch=(.2, 0, .2), hd=(-.38, 0, -.42), rh=(-.05, -.48, .94), rt=(.35, -.7, -.6), lh=(.48, .0, 1.1), lf=(.2, -.4, .1, 0, .1), rf=(-.2, .22, .14, .35, -.45))),
             (1, GUARD)])

slash = keys([(0, GUARD),
              (.3, P(GUARD, hip=(-.07, .08, -.08), hr=(0, -.04, -.5), sp=(0, 0, -.18), ch=(-.05, -.05, -.4), hd=(0, 0, .95), rh=(-.56, .1, 1.72), rt=(-.35, .7, .65), re=(-1, .6, -.2), lh=(.22, -.5, 1.34))),
              (.45, P(GUARD, hip=(.04, -.14, -.15), hr=(.14, 0, .28), sp=(.1, 0, .16), ch=(.12, .04, .34), hd=(-.24, 0, -.65), rh=(-.22, -.62, 1.36), rt=(-.1, -1, .05), lh=(.5, .06, 1.14), lf=(.2, -.4, .1, 0, .1), rf=(-.2, .2, .15, .45, -.4)), "in"),
              (.57, P(GUARD, hip=(.06, -.15, -.17), hr=(.16, .03, .48), sp=(.12, 0, .22), ch=(.15, .06, .48), hd=(-.26, 0, -.98), rh=(.3, -.44, 1.06), rt=(.9, -.25, -.35), re=(-.6, -.2, -.6), lh=(.52, .12, 1.12), lf=(.2, -.4, .1, 0, .1), rf=(-.2, .2, .17, .5, -.3)), "out"),
              (.7, P(GUARD, hip=(.05, -.12, -.16), hr=(.14, .02, .4), sp=(.12, 0, .2), ch=(.14, .05, .4), hd=(-.24, 0, -.84), rh=(.26, -.44, 1.06), rt=(.9, -.3, -.3), re=(-.6, -.2, -.6), lh=(.5, .08, 1.12), lf=(.2, -.38, .1, 0, .1), rf=(-.2, .2, .14, .35, -.35))),
              (1, GUARD)])

sweep = keys([(0, GUARD),
              (.26, P(GUARD, hip=(.05, .05, -.1), hr=(.05, 0, .38), sp=(.05, 0, .16), ch=(.05, 0, .4), hd=(-.1, 0, -.8), rh=(.24, -.4, 1.44), rt=(.75, .55, .3), re=(-.4, -.5, -.6), lh=(.46, -.1, 1.14))),
              (.42, P(GUARD, hip=(0, -.12, -.14), hr=(.12, 0, -.05), sp=(.08, 0, -.08), ch=(.08, 0, -.12), hd=(-.2, 0, .2), rh=(-.2, -.66, 1.4), rt=(.05, -1, .02), lh=(.4, -.12, 1.16), lf=(.2, -.38, .1, 0, .1), rf=(-.2, .2, .12, .2, -.4)), "in"),
              (.54, P(GUARD, hip=(-.05, -.1, -.14), hr=(.08, 0, -.5), sp=(.04, 0, -.2), ch=(.02, -.04, -.42), hd=(-.12, 0, .95), rh=(-.68, -.2, 1.4), rt=(-.85, .4, .1), re=(-.4, 1, -.4), lh=(.3, -.34, 1.18), lf=(.2, -.38, .1, 0, .0), rf=(-.2, .2, .1, 0, -.6)), "out"),
              (.68, P(GUARD, hip=(-.04, -.08, -.13), hr=(.08, 0, -.42), sp=(.04, 0, -.17), ch=(.02, -.03, -.35), hd=(-.12, 0, .8), rh=(-.66, -.2, 1.36), rt=(-.85, .3, .1), re=(-.4, 1, -.4), lh=(.32, -.34, 1.18), lf=(.2, -.34, .1, 0, .0), rf=(-.2, .2, .1, 0, -.6))),
              (1, GUARD)])

stab = keys([(0, GUARD),
             (.28, P(GUARD, hip=(-.03, .14, -.13), hr=(.04, 0, -.5), sp=(.02, 0, -.12), ch=(0, 0, -.35), hd=(-.06, 0, .9), rh=(-.46, .12, 1.3), rt=(.12, -1, .12), re=(-.6, 1, .3), lh=(.24, -.56, 1.36))),
             (.42, P(GUARD, hip=(.02, -.24, -.2), hr=(.2, 0, .3), sp=(.12, 0, .12), ch=(.1, 0, .3), hd=(-.35, 0, -.6), rh=(-.2, -.7, 1.45), rt=(.02, -1, .04), ra=(.25, -.9, .4), re=(-.8, .2, -.8), lh=(.52, .12, 1.16), lf=(.19, -.52, .1, 0, .05), rf=(-.2, .24, .19, .65, -.3)), "in"),
             (.54, P(GUARD, hip=(.02, -.26, -.21), hr=(.22, 0, .32), sp=(.13, 0, .12), ch=(.11, 0, .32), hd=(-.38, 0, -.64), rh=(-.2, -.7, 1.44), rt=(.02, -1, .0), ra=(.25, -.9, .4), re=(-.8, .2, -.8), lh=(.52, .13, 1.15), lf=(.19, -.52, .1, 0, .05), rf=(-.2, .24, .19, .65, -.3))),
             (.72, P(GUARD, hip=(0, -.08, -.14), hr=(.1, 0, -.1), rh=(-.42, -.2, 1.26), rt=(.1, -1, .2), lh=(.4, -.2, 1.16), lf=(.19, -.3, .14, 0, .05), rf=(-.2, .22, .12, .2, -.4))),
             (1, GUARD)])


def both(p, d=.2, **k):
    """The left hand on the same haft, d below the right."""
    r, b = Vector(p["rh"]), Vector(p["rt"]).normalized()
    return P(p, lh=tuple(r - b * d), lt=tuple(b), **k)


TWO = both(TWO)
chop2 = keys([(0, TWO),
              (.34, both(P(TWO, hip=(0, .1, -.04), hr=(-.12, 0, -.2), sp=(-.14, 0, 0), ch=(-.2, 0, -.05), hd=(.14, 0, .28), rh=(-.1, -.58, 1.98), rt=(.05, .75, .7), re=(-1, -.1, .2), le=(1, -.1, .2), lf=(.2, -.22, .16, -.2, .1)))),
              (.42, both(P(TWO, hip=(0, .12, -.05), hr=(-.14, 0, -.2), sp=(-.16, 0, 0), ch=(-.24, 0, -.05), hd=(.18, 0, .28), rh=(-.1, -.58, 2.02), rt=(.05, .95, .45), re=(-1, -.1, .2), le=(1, -.1, .2), lf=(.2, -.3, .18, -.2, .1)))),
              (.56, both(P(TWO, hip=(0, -.18, -.22), hr=(.34, 0, .05), sp=(.28, 0, 0), ch=(.28, 0, .06), hd=(-.55, 0, -.1), rh=(-.06, -.62, 1.2), rt=(.0, -.85, .7), re=(-1, .1, -.5), le=(1, .1, -.5), lf=(.21, -.46, .1, 0, .1), rf=(-.21, .22, .17, .55, -.4))), "in"),
              (.63, both(P(TWO, hip=(0, -.2, -.26), hr=(.4, 0, .06), sp=(.32, 0, 0), ch=(.3, 0, .06), hd=(-.62, 0, -.1), rh=(-.05, -.56, .98), rt=(.0, -.95, .42), re=(-1, .1, -.5), le=(1, .1, -.5), lf=(.21, -.46, .1, 0, .1), rf=(-.21, .22, .18, .6, -.4))), "out"),
              (.78, both(P(TWO, hip=(0, -.17, -.24), hr=(.36, 0, .05), sp=(.3, 0, 0), ch=(.28, 0, .05), hd=(-.58, 0, -.1), rh=(-.05, -.55, .99), rt=(.0, -.95, .45), re=(-1, .1, -.5), le=(1, .1, -.5), lf=(.21, -.46, .1, 0, .1), rf=(-.21, .22, .17, .55, -.4)))),
              (1, TWO)])

sweep2 = keys([(0, TWO),
               (.32, both(P(TWO, hip=(-.07, .08, -.12), hr=(.04, 0, -.55), sp=(.04, 0, -.2), ch=(.02, -.05, -.45), hd=(-.06, 0, 1.05), rh=(-.4, -.22, 1.32), rt=(-.75, .5, .4), re=(-.8, .8, -.2), le=(.4, -.4, -.8)))),
               (.48, both(P(TWO, hip=(.02, -.15, -.19), hr=(.18, 0, .15), sp=(.12, 0, .1), ch=(.14, .02, .2), hd=(-.3, 0, -.35), rh=(-.12, -.6, 1.28), rt=(-.05, -1, 0), re=(-1, .1, -.4), le=(1, .1, -.4), lf=(.21, -.44, .1, 0, .1), rf=(-.21, .22, .14, .4, -.4))), "in"),
               (.6, both(P(TWO, hip=(.07, -.12, -.18), hr=(.14, .02, .5), sp=(.12, 0, .22), ch=(.12, .05, .5), hd=(-.24, 0, -1.0), rh=(.26, -.44, 1.24), rt=(.95, .1, .1), re=(-.6, -.4, -.5), le=(.8, .7, -.3), lf=(.21, -.44, .1, 0, .1), rf=(-.21, .22, .17, .55, -.2))), "out"),
               (.74, both(P(TWO, hip=(.06, -.1, -.17), hr=(.14, .02, .42), sp=(.12, 0, .2), ch=(.12, .04, .42), hd=(-.24, 0, -.86), rh=(.24, -.44, 1.2), rt=(.95, .05, .1), re=(-.6, -.4, -.5), le=(.8, .7, -.3), lf=(.21, -.42, .1, 0, .1), rf=(-.21, .22, .15, .4, -.25)))),
               (1, TWO)])

stab2 = keys([(0, TWO),
              (.3, both(P(TWO, hip=(-.03, .15, -.15), hr=(.06, 0, -.5), sp=(.04, 0, -.1), ch=(.02, 0, -.3), hd=(-.1, 0, .85), rh=(-.36, -.14, 1.2), rt=(.3, -.95, .1), re=(-.6, 1, .1), le=(.7, -.2, -.6)))),
              (.44, both(P(TWO, hip=(.01, -.26, -.23), hr=(.26, 0, .15), sp=(.16, 0, .06), ch=(.14, 0, .14), hd=(-.42, 0, -.3), rh=(-.08, -.64, 1.36), rt=(.0, -1, .06), re=(-1, .2, -.6), le=(1, .2, -.6), lf=(.2, -.55, .1, 0, .05), rf=(-.21, .24, .2, .7, -.3))), "in"),
              (.58, both(P(TWO, hip=(.01, -.28, -.24), hr=(.28, 0, .16), sp=(.17, 0, .06), ch=(.15, 0, .15), hd=(-.45, 0, -.32), rh=(-.08, -.64, 1.34), rt=(.0, -1, .04), re=(-1, .2, -.6), le=(1, .2, -.6), lf=(.2, -.55, .1, 0, .05), rf=(-.21, .24, .2, .7, -.3)))),
              (.76, both(P(TWO, hip=(0, -.08, -.16), hr=(.12, 0, -.1), rh=(-.22, -.36, 1.12), rt=(.3, -.85, .35), lf=(.2, -.3, .15, 0, .05), rf=(-.21, .22, .12, .2, -.4)))),
              (1, TWO)])

dual_chop = keys([(0, DUAL),
                  (.33, P(DUAL, hip=(0, .1, -.06), hr=(-.1, 0, 0), sp=(-.12, 0, 0), ch=(-.2, 0, 0), hd=(.2, 0, 0), rh=(-.46, .02, 1.92), rt=(-.1, .8, .6), lh=(.46, .02, 1.92), lt=(.1, .8, .6), re=(-1, .2, .2), le=(1, .2, .2), lf=(.22, -.18, .17, -.2, .15))),
                  (.47, P(DUAL, hip=(0, -.2, -.22), hr=(.32, 0, 0), sp=(.24, 0, 0), ch=(.22, 0, 0), hd=(-.5, 0, 0), rh=(-.2, -.62, 1.22), rt=(.35, -.9, -.1), lh=(.2, -.62, 1.22), lt=(-.35, -.9, -.1), lf=(.22, -.48, .1, 0, .1), rf=(-.22, .2, .18, .6, -.3)), "in"),
                  (.58, P(DUAL, hip=(0, -.22, -.25), hr=(.38, 0, 0), sp=(.28, 0, 0), ch=(.25, 0, 0), hd=(-.6, 0, 0), rh=(.04, -.48, .98), rt=(.75, -.4, -.5), lh=(-.02, -.56, 1.04), lt=(-.75, -.4, -.5), lf=(.22, -.48, .1, 0, .1), rf=(-.22, .2, .18, .6, -.3)), "out"),
                  (.72, P(DUAL, hip=(0, -.18, -.22), hr=(.32, 0, 0), sp=(.24, 0, 0), ch=(.22, 0, 0), hd=(-.5, 0, 0), rh=(-.08, -.5, 1.0), rt=(.6, -.55, -.45), lh=(.08, -.54, 1.04), lt=(-.6, -.55, -.45), lf=(.22, -.46, .1, 0, .1), rf=(-.22, .2, .16, .5, -.3))),
                  (1, DUAL)])

dual_slash = keys([(0, DUAL),   # right across, left after it
                   (.22, P(DUAL, hip=(-.05, .05, -.12), hr=(.05, 0, -.45), ch=(0, 0, -.4), hd=(-.1, 0, .8), rh=(-.58, .04, 1.62), rt=(-.4, .6, .6), lh=(.3, -.46, 1.2))),
                   (.38, P(DUAL, hip=(.03, -.16, -.18), hr=(.18, 0, .3), ch=(.1, 0, .4), hd=(-.26, 0, -.65), rh=(-.1, -.6, 1.3), rt=(.1, -1, .0), lh=(.62, .06, 1.42), lt=(.5, .5, .6), lf=(.22, -.44, .1, 0, .1), rf=(-.22, .2, .16, .5, -.3)), "in"),
                   (.48, P(DUAL, hip=(.04, -.18, -.19), hr=(.18, 0, .36), ch=(.12, 0, .45), hd=(-.28, 0, -.78), rh=(.26, -.44, 1.06), rt=(.9, -.3, -.3), lh=(.62, .02, 1.5), lt=(.4, .6, .6), lf=(.22, -.44, .1, 0, .1), rf=(-.22, .2, .17, .55, -.3)), "out"),
                   (.62, P(DUAL, hip=(-.02, -.2, -.2), hr=(.2, 0, -.25), ch=(.12, 0, -.35), hd=(-.28, 0, .55), rh=(-.4, -.2, 1.1), rt=(.5, -.7, .2), lh=(.06, -.62, 1.3), lt=(-.1, -1, 0), lf=(.22, -.46, .1, 0, .1), rf=(-.22, .2, .15, .4, -.3)), "in"),
                   (.72, P(DUAL, hip=(-.03, -.18, -.19), hr=(.2, 0, -.35), ch=(.12, 0, -.42), hd=(-.28, 0, .7), rh=(-.5, -.08, 1.1), rt=(.3, -.8, .2), lh=(-.26, -.44, 1.1), lt=(-.9, -.3, -.3), lf=(.22, -.46, .1, 0, .1), rf=(-.22, .2, .15, .4, -.3)), "out"),
                   (1, DUAL)])

dual_stab = keys([(0, DUAL),
                  (.26, P(DUAL, hip=(0, .1, -.16), hr=(.1, 0, 0), ch=(-.05, 0, 0), hd=(-.08, 0, 0), rh=(-.46, .06, 1.24), rt=(.15, -1, .1), lh=(.46, .06, 1.24), lt=(-.15, -1, .1))),
                  (.4, P(DUAL, hip=(0, -.26, -.22), hr=(.3, 0, 0), sp=(.14, 0, 0), ch=(.1, 0, 0), hd=(-.45, 0, 0), rh=(-.18, -.7, 1.4), rt=(.08, -1, .05), lh=(.18, -.7, 1.4), lt=(-.08, -1, .05), lf=(.22, -.52, .1, 0, .1), rf=(-.22, .2, .2, .7, -.2)), "in"),
                  (.54, P(DUAL, hip=(0, -.27, -.23), hr=(.31, 0, 0), sp=(.14, 0, 0), ch=(.1, 0, 0), hd=(-.46, 0, 0), rh=(-.3, -.64, 1.4), rt=(-.3, -1, .05), lh=(.3, -.64, 1.4), lt=(.3, -1, .05), lf=(.22, -.52, .1, 0, .1), rf=(-.22, .2, .2, .7, -.2))),
                  (.74, P(DUAL, hip=(0, -.08, -.16), lf=(.23, -.28, .14, 0, .1))),
                  (1, DUAL)])

SH2 = P(SHIELD, hip=(0, -.2, -.17), hr=(.22, 0, .1), sp=(.1, 0, .06), ch=(.1, 0, .2), hd=(-.3, 0, -.25), lh=(.06, -.68, 1.36), rh=(-.56, .14, 1.16), lf=(.19, -.46, .1, 0, .05), rf=(-.2, .22, .18, .6, -.3))
bash_ = keys([(0, SHIELD), (.22, P(SHIELD, hip=(-.03, .12, -.14), hr=(.02, 0, -.5), ch=(0, 0, -.2), hd=(-.05, 0, .62), lh=(.2, -.36, 1.24))), (.38, SH2, "in"),
              (.52, P(SH2, lh=(.02, -.68, 1.42), hd=(-.3, 0, -.3))), (1, SHIELD)])

punch = keys([(0, FISTS),
              (.26, P(FISTS, hip=(-.04, .08, -.1), hr=(.02, 0, -.45), ch=(-.04, 0, -.4), hd=(-.04, 0, .8), rh=(-.46, .08, 1.4), rt=(.2, 0, 1), re=(-.8, 1, -.1))),
              (.4, P(FISTS, hip=(.03, -.2, -.18), hr=(.2, 0, .35), sp=(.1, 0, .12), ch=(.1, 0, .42), hd=(-.32, 0, -.75), rh=(-.12, -.76, 1.52), rt=(.9, 0, .4), re=(-1, .1, -.4), lh=(.36, -.22, 1.34), lf=(.2, -.46, .1, 0, .1), rf=(-.2, .22, .18, .6, -.25)), "in"),
              (.52, P(FISTS, hip=(.03, -.21, -.18), hr=(.2, 0, .38), sp=(.1, 0, .12), ch=(.1, 0, .45), hd=(-.32, 0, -.8), rh=(-.12, -.76, 1.5), rt=(.9, 0, .4), re=(-1, .1, -.4), lh=(.36, -.22, 1.34), lf=(.2, -.46, .1, 0, .1), rf=(-.2, .22, .18, .6, -.25))),
              (1, FISTS)])

slam = keys([(0, FISTS),   # both fists brought down together
             (.34, P(FISTS, hip=(0, .1, -.04), hr=(-.12, 0, 0), sp=(-.14, 0, 0), ch=(-.22, 0, 0), hd=(.18, 0, .1), rh=(-.3, -.06, 2.06), rt=(.7, .3, .4), lh=(.3, -.06, 2.06), lt=(-.7, .3, .4), re=(-1, 0, .2), le=(1, 0, .2))),
             (.5, P(FISTS, hip=(0, -.2, -.24), hr=(.4, 0, 0), sp=(.3, 0, 0), ch=(.26, 0, 0), hd=(-.6, 0, 0), rh=(-.12, -.6, 1.06), rt=(.8, -.3, .2), lh=(.12, -.6, 1.06), lt=(-.8, -.3, .2), lf=(.22, -.44, .1, 0, .1), rf=(-.22, .2, .17, .55, -.3)), "in"),
             (.66, P(FISTS, hip=(0, -.21, -.26), hr=(.42, 0, 0), sp=(.3, 0, 0), ch=(.26, 0, 0), hd=(-.62, 0, 0), rh=(-.12, -.58, 1.02), rt=(.8, -.3, .2), lh=(.12, -.58, 1.02), lt=(-.8, -.3, .2), lf=(.22, -.44, .1, 0, .1), rf=(-.22, .2, .17, .55, -.3))),
             (1, FISTS)])

kick = keys([(0, FISTS),
             (.26, P(FISTS, hip=(.08, .04, -.06), hr=(-.05, 0, -.2), ch=(.1, 0, .1), rf=(-.12, -.12, .5, .5, 0), rh=(-.42, -.1, 1.2), lh=(.3, -.4, 1.4))),
             (.4, P(FISTS, hip=(.08, -.06, -.05), hr=(-.3, 0, .1), sp=(.05, 0, 0), ch=(.16, 0, 0), hd=(.05, 0, 0), rf=(-.08, -.78, .78, -1.0, 0), rh=(-.5, .1, 1.24), lh=(.44, -.26, 1.34), lf=(.17, -.05, .1, 0, .3)), "in"),
             (.54, P(FISTS, hip=(.07, -.02, -.08), hr=(-.05, 0, 0), ch=(.1, 0, 0), rf=(-.12, -.26, .44, .3, 0), rh=(-.42, -.1, 1.24), lf=(.17, -.05, .1, 0, .3))),
             (.72, P(FISTS, hip=(0, -.06, -.12), rf=(-.18, -.02, .12, .1, -.3))),
             (1, FISTS)])

# ---------------------------------------------------------------- shooting and spells

DRAW = P(BOW, hip=(0, .06, -.09), hr=(.02, 0, -1.0), sp=(-.02, 0, -.1), ch=(-.02, 0, -.2), hd=(-.02, 0, 1.25), lh=(.78, -.42, 1.52), lt=(.05, .1, 1), la=(.8, -.6, 0), le=(.2, .3, -1), rh=(.02, -.46, 1.5), rt=(.1, 0, 1), ra=(1, -.3, 0), re=(-1, -.2, .1),
         lf=(.24, -.2, .1, 0, -.4), rf=(-.2, .22, .1, 0, -1.4))
FULL = P(DRAW, hip=(0, .09, -.1), ch=(-.05, 0, -.3), rh=(-.3, -.26, 1.56), re=(-1, .3, .1))
bow_shot = keys([(0, BOW), (.2, DRAW), (.4, FULL), (.52, P(FULL, ch=(-.06, 0, -.32), rh=(-.31, -.25, 1.56))),
                 (.56, P(FULL, rh=(-.48, .0, 1.56), ra=(.6, -.2, .6), hip=(0, .1, -.1), lh=(.8, -.42, 1.5), lt=(.25, -.25, 1)), "out"), (.72, P(FULL, rh=(-.46, .0, 1.52), ra=(.6, -.2, .6), lt=(.2, -.2, 1))), (1, BOW)], .03)

AIM = P(XBOW, hip=(0, -.02, -.1), hr=(.06, 0, -.35), ch=(.06, 0, -.12), hd=(-.02, -.12, .5), rh=(-.16, -.44, 1.58), rt=(.02, .02, 1), ra=(.05, -1, 0), re=(-1, .3, -.5), lh=(.08, -.62, 1.48), lt=(.9, -.3, .2), la=(-.3, -.8, .5), le=(.7, .1, -1))
xbow_shot = keys([(0, XBOW), (.26, AIM), (.44, AIM),
                  (.48, P(AIM, hip=(0, .03, -.09), sp=(-.06, 0, 0), ch=(-.04, 0, -.18), hd=(-.02, -.1, .55), rh=(-.17, -.36, 1.66), rt=(.02, .3, 1), ra=(.05, -1, .3)), "out"),
                  (.66, P(AIM, rh=(-.16, -.42, 1.56))), (1, XBOW)], .03)

cast = keys([(0, STAFF),
             (.3, P(STAFF, hip=(-.02, .1, -.06), hr=(-.03, 0, -.4), sp=(-.05, 0, -.1), ch=(-.1, 0, -.3), hd=(.02, 0, .75), rh=(-.5, .06, 1.56), rt=(-.12, .4, .9), re=(-1, .7, -.1), lh=(.16, -.5, 1.4), lt=(.9, .1, .3))),
             (.44, P(STAFF, hip=(.02, -.18, -.14), hr=(.16, 0, .22), sp=(.1, 0, .08), ch=(.1, 0, .26), hd=(-.3, 0, -.5), rh=(-.22, -.64, 1.52), rt=(.05, -.6, .85), re=(-1, .2, -.5), lh=(.5, .06, 1.2), lt=(.5, -.4, .6), la=(.6, -.2, -.6), lf=(.18, -.4, .1, 0, .1), rf=(-.19, .2, .16, .5, -.3)), "in"),
             (.62, P(STAFF, hip=(.02, -.19, -.15), hr=(.17, 0, .24), sp=(.1, 0, .08), ch=(.1, 0, .28), hd=(-.3, 0, -.54), rh=(-.22, -.64, 1.54), rt=(.05, -.5, .9), re=(-1, .2, -.5), lh=(.5, .08, 1.2), lt=(.5, -.4, .6), la=(.6, -.2, -.6), lf=(.18, -.4, .1, 0, .1), rf=(-.19, .2, .16, .5, -.3))),
             (1, STAFF)])

UP = P(STAFF, hip=(0, .05, -.03), hr=(-.08, 0, -.05), sp=(-.1, 0, 0), ch=(-.16, 0, 0), hd=(-.12, 0, .05), rh=(-.52, -.2, 1.96), rt=(.0, -.12, 1), re=(-1, .4, -.3), lh=(.54, -.2, 1.94), lt=(.7, .3, .4), la=(.2, -.2, 1), le=(1, .4, -.3))
cast_up = keys([(0, STAFF),
                (.2, P(STAFF, hip=(0, .0, -.14), hr=(.14, 0, 0), sp=(.1, 0, 0), ch=(.12, 0, 0), hd=(.05, 0, .1), rh=(-.34, -.4, 1.06), lh=(.24, -.44, 1.06))),
                (.38, UP, "in"), (.56, P(UP, rh=(-.53, -.18, 1.99), lh=(.56, -.17, 1.97), hip=(0, .06, -.02))), (.72, P(UP, rh=(-.52, -.2, 1.95))), (1, STAFF)])


def chant(t):
    a, b = sin(t * TAU), cos(t * TAU)
    return P(STAFF, hip=(.01 * a, .03, -.06 + .008 * sin(2 * t * TAU)), hr=(.03, .02 * a, -.14), sp=(-.02 + .02 * b, 0, .03 * a), ch=(-.04, 0, .05 * a), hd=(.06, .04 * a, .1 - .05 * a),
             rh=(-.5, -.3 + .03 * a, 1.36 + .05 * b), rt=(.06 + .06 * a, -.14, 1), lh=(.36 + .1 * a, -.48 + .06 * b, 1.44 + .1 * b), lt=(.9, .1 + .3 * a, .3), la=(-.1 + .3 * a, -1, .35 + .2 * b))


# ---------------------------------------------------------------- struck, falling, rising

hit_a = keys([(0, GUARD), (.16, P(GUARD, hip=(-.03, .12, -.12), hr=(-.16, .06, -.35), sp=(-.14, 0, -.1), ch=(-.16, .05, -.3), hd=(.25, .15, .1), rh=(-.56, -.16, 1.2), rt=(-.2, -.6, .8), lh=(.44, -.4, 1.34), rf=(-.2, .3, .1, 0, -.6)), "out"),
              (.45, P(GUARD, hip=(0, .08, -.13), hr=(.08, 0, -.2), ch=(.12, 0, -.1), hd=(.02, 0, .22), rf=(-.2, .28, .1, 0, -.6))), (1, GUARD)], .08)
hit_b = keys([(0, GUARD), (.16, P(GUARD, hip=(.05, .08, -.14), hr=(.1, -.05, .3), sp=(.16, -.05, .1), ch=(.2, -.1, .25), hd=(.3, -.2, -.1), rh=(-.38, -.26, 1.02), rt=(.3, -.8, .1), lh=(.2, -.36, 1.3), lf=(.22, -.05, .1, 0, .2)), "out"),
              (.5, P(GUARD, hip=(.02, .06, -.14), hr=(.12, 0, .1), ch=(.14, 0, .05), hd=(-.05, 0, .05), lf=(.22, -.08, .1, 0, .2))), (1, GUARD)], .08)
hit_block = keys([(0, SHIELD), (.18, P(SHIELD, hip=(-.02, .16, -.19), hr=(-.02, 0, -.42), sp=(.08, 0, 0), ch=(.02, .06, -.22), hd=(.1, .06, .55), lh=(.12, -.34, 1.32), lt=(.12, .22, 1), rf=(-.2, .34, .1, 0, -.6)), "out"),
                  (.45, P(SHIELD, hip=(0, .1, -.16), lh=(.12, -.44, 1.3), rf=(-.2, .32, .1, 0, -.6))), (1, SHIELD)], .05)

BACK = P(REST, hip=(.03, .42, -.8), hr=(-1.5, .05, .12), sp=(.04, 0, .03), ch=(-.02, .05, .02), hd=(.2, .1, .4), loose=1, lf=(.24, .06, .11, .5, .5), rf=(-.2, -.16, .22, .6, -.6),
         rh=(-.8, .1, 1.5), rt=(-.6, .08, .8), re=(-.3, .4, -1), lh=(.7, .02, 1.1), lt=(.3, -.6, .6), le=(.6, .5, .4))
fall_back = keys([(0, GUARD),
                  (.14, P(GUARD, hip=(0, .12, -.1), hr=(-.26, 0, -.1), sp=(-.16, 0, 0), ch=(-.2, 0, 0), hd=(.35, .1, .1), rh=(-.66, -.24, 1.5), rt=(-.5, -.3, .8), lh=(.62, -.3, 1.5), rf=(-.2, .34, .12, 0, -.4))),
                  (.36, P(BACK, hip=(.02, .34, -.44), hr=(-.8, .03, .05), loose=.35, hd=(.45, 0, .2), rh=(-.72, -.3, 1.7), lh=(.7, -.3, 1.6), lf=(.2, -.3, .3, -.3, .2), rf=(-.2, .1, .1, 0, -.4))),
                  (.54, P(BACK, hip=(.03, .42, -.82), hd=(-.12, .1, .3), lf=(.24, -.2, .34, .3, .4))),
                  (.63, P(BACK, hip=(.03, .43, -.77), hr=(-1.42, .05, .12), hd=(.22, .1, .35), lf=(.24, -.1, .2, .4, .45))),
                  (.76, BACK), (1, BACK)], .04)

DOWN = P(REST, hip=(.02, -.16, -.82), hr=(1.5, .06, -.15), sp=(.0, 0, 0), ch=(.02, .03, -.03), hd=(-.35, .3, .75), loose=1, lf=(.17, .02, .1, .9, .3), rf=(-.26, -.14, .2, .9, -.5),
         rh=(-.6, -.1, 1.96), rt=(-.3, .1, 1), re=(-1, .2, 0), lh=(.62, -.1, 1.3), lt=(.2, .1, 1), le=(1, .2, .6))
KNEEL = P(GUARD, hip=(0, .1, -.48), hr=(.05, .04, -.05), sp=(.12, 0, 0), ch=(.18, 0, 0), hd=(.3, .1, .1), lf=(.17, .42, .12, 1.25, .1), rf=(-.17, .42, .12, 1.25, -.1), rh=(-.5, -.1, 1.0), rt=(-.1, -.9, .35), lh=(.3, -.3, 1.1))
fall_front = keys([(0, GUARD),
                   (.1, P(GUARD, hip=(0, .06, -.14), hr=(.12, 0, 0), sp=(.18, 0, 0), ch=(.22, 0, 0), hd=(.2, 0, .1), lh=(.1, -.34, 1.3))),
                   (.27, KNEEL, "in"),
                   (.46, P(KNEEL, hr=(.1, -.06, .05), hd=(.42, -.12, .05), ch=(.24, 0, 0), lh=(.34, -.16, 1.0), hip=(0, .1, -.5))),
                   (.62, P(DOWN, hip=(0, .0, -.8), hr=(1.32, .02, -.1), hd=(-.3, .1, .5), loose=.8, lf=(.17, .02, .1, .9, .1), rf=(-.18, .02, .1, .9, -.1)), "in"),
                   (.7, P(DOWN, hr=(1.46, .04, -.12), hip=(.01, -.1, -.79))), (.8, DOWN), (1, DOWN)], .04)

# where each bone of a skeleton lies when it has come apart: place, turn
HEAP = {"hips": ((.02, .1, .15), (.5, .35, .5)), "spine": ((.02, .02, .17), (1.2, .2, .4)), "chest": ((-.04, -.16, .19), (1.45, .25, .35)),
        "head": ((.3, -.52, .25), (.25, 1.25, .5)),
        "upperarm.l": ((.5, -.1, .07), (.1, .06, -.7)), "lowerarm.l": ((.62, -.34, .06), (0, .05, -1.5)), "wrist.l": ((.56, -.62, .06), (0, .05, -1.2)), "hand.l": ((.58, -.66, .06), (0, .05, -1.2)),
        "upperarm.r": ((-.42, .02, .07), (0, 0, .9)), "lowerarm.r": ((-.6, -.3, .06), (0, 0, .35)), "wrist.r": ((-.86, -.36, .06), (.0, .0, .6)), "hand.r": ((-.9, -.38, .06), (0, 0, .6)),
        "upperleg.l": ((.3, .24, .08), (-1.5, 0, 1.0)), "lowerleg.l": ((.44, .5, .07), (-1.5, 0, -.5)), "foot.l": ((.66, .3, .09), (.2, 1.3, .9)),
        "upperleg.r": ((-.24, .3, .08), (-1.5, 0, -.8)), "lowerleg.r": ((-.5, .4, .07), (-1.5, 0, -2.3)), "foot.r": ((-.3, .72, .09), (.1, -.1, -2.4))}


def apart(stand, w):
    """The share of the way each bone has gone from standing to the heap."""
    return stand, {n: (at, rot, w(n)) for n, (at, rot) in HEAP.items()}


ORDER = {n: i for i, n in enumerate(("head", "hand.r", "wrist.r", "lowerarm.r", "hand.l", "wrist.l", "lowerarm.l", "upperarm.l", "upperarm.r", "chest", "spine", "hips", "upperleg.r", "upperleg.l", "lowerleg.l", "lowerleg.r", "foot.r", "foot.l"))}


def fall_bones(t):
    shock = keys([(0, GUARD), (.12, P(GUARD, hip=(0, .1, -.1), hr=(-.12, 0, -.2), ch=(-.2, 0, -.2), hd=(.3, .2, .2), rh=(-.56, -.2, 1.2), lh=(.5, -.3, 1.3))), (.3, P(GUARD, hip=(0, .06, -.3), hr=(.2, 0, 0), ch=(.2, 0, 0), hd=(.4, .2, .2))), (1, P(GUARD, hip=(0, .06, -.4), hr=(.2, 0, 0), ch=(.2, 0, 0)))])(t)

    def w(n):
        a = .1 + .012 * ORDER[n]
        q = max(0, min(1, (t - a) / .36))
        up = bump(t, a + .36, a + .43, a + .52) * .045   # a bone bounces once
        return max(0, q * q - up)
    return apart(shock, w)


def rise_bones(t):
    """The heap draws together from the hips up; the skull last, set straight with a jerk."""
    stand = keys([(0, P(GUARD, hip=(0, .06, -.4))), (.4, P(GUARD, hip=(0, .06, -.4), hr=(.2, 0, 0), ch=(.3, 0, 0), hd=(.3, 0, 0))), (.78, P(GUARD, hip=(0, .03, -.12), hd=(.2, .35, .1))), (.86, P(GUARD, hd=(-.25, -.12, .2))), (1, GUARD)])(t)

    def w(n):
        i = {"hips": 0, "spine": 1, "chest": 2, "head": 9}.get(n, 0)
        if i == 0 and n != "hips":
            i = {"upperleg": .3, "lowerleg": .6, "foot": .9, "upperarm": 4, "lowerarm": 5, "wrist": 6, "hand": 6}[n.partition(".")[0]] + (.5 if n.endswith("r") else 0)
        a = .08 + .05 * i
        shake = .02 * sin(t * 70 + i) * bump(t, 0, a, a + .05)
        return max(0, min(1, 1 - ease(t, a, a + .26) + shake))
    return apart(stand, w)


CROUCH = P(GUARD, hip=(0, .05, -.45), hr=(.45, 0, 0), sp=(.25, 0, 0), ch=(.2, 0, 0), hd=(-.3, 0, .1), lf=(.2, -.22, .1, 0, .1), rf=(-.2, .3, .16, .7, -.2), rh=(-.4, -.4, .95), rt=(.5, -.5, .7), lh=(.34, -.5, .96), lt=(-.4, -.6, .2))
get_up = keys([(0, BACK),
               (.2, P(BACK, hip=(.02, .36, -.76), hr=(-1.05, 0, .05), sp=(.2, 0, 0), ch=(.2, 0, 0), hd=(.3, 0, .1), rh=(-.5, .3, 1.2), lh=(.46, .3, 1.2), rf=(-.18, -.3, .4, -.3, -.2))),
               (.42, P(CROUCH, hip=(0, .2, -.62), hr=(-.1, 0, .1), hd=(.0, 0, 0), loose=0, lf=(.2, -.3, .1, 0, .1), rf=(-.22, .1, .1, 0, -.4))),
               (.62, CROUCH), (.84, P(GUARD, hip=(0, .0, -.16), hr=(.2, 0, -.1), hd=(-.1, 0, .1))), (1, GUARD)], .04)

push_up = keys([(0, DOWN),
                (.24, P(DOWN, hip=(.01, -.12, -.72), hr=(1.2, 0, -.08), sp=(-.1, 0, 0), ch=(-.2, 0, 0), hd=(-.35, 0, .2), loose=.6, rh=(-.42, -.5, 1.52), rt=(.9, -.1, .3), lh=(.42, -.5, 1.52), lt=(-.9, -.1, .3), re=(-1, .4, 0), le=(1, .4, 0))),
                (.48, P(CROUCH, hip=(0, .1, -.52), hr=(.75, 0, 0), rh=(-.4, -.55, 1.2), lh=(.36, -.55, 1.2), lf=(.2, -.1, .1, 0, .1))),
                (.64, CROUCH), (.85, P(GUARD, hip=(0, .0, -.16), hr=(.2, 0, -.1), hd=(-.1, 0, .1))), (1, GUARD)], .04)


def out_of_ground(slow):
    """A hand first, then the head and shoulders, a knee over the edge, and up."""
    U = P(REST, lf=(.12, .02, -1.55, .4, 0), rf=(-.12, .02, -1.55, .4, 0))
    ks = [(0, P(U, hip=(0, .1, -1.95), rh=(-.3, -.3, 2.05), rt=(.6, -.3, .4), ra=(0, 0, 1), lh=(.2, -.1, 1.2), hd=(.4, 0, 0))),
          (.18, P(U, hip=(0, .1, -1.55), rh=(-.34, -.34, 2.1), rt=(.6, -.3, .4), ra=(0, -.3, 1), lh=(.3, -.3, 1.9), lt=(-.6, -.3, .4), la=(0, 0, 1), hd=(.4, .1, .1))),
          (.34, P(U, hip=(0, .1, -1.2), sp=(.1, 0, 0), ch=(.15, 0, 0), hd=(-.25, -.1, -.1), rh=(-.46, -.42, 1.3), rt=(.9, -.2, .1), ra=(0, -1, -.1), lh=(.46, -.42, 1.3), lt=(-.9, -.2, .1), la=(0, -1, -.1))),
          (.54, P(U, hip=(0, .0, -.72), hr=(.4, 0, 0), sp=(.2, 0, 0), ch=(.2, 0, 0), hd=(-.35, 0, .15), rh=(-.42, -.44, .92), rt=(.9, -.2, .1), ra=(0, -1, -.1), lh=(.42, -.44, .92), lt=(-.9, -.2, .1), la=(0, -1, -.1), lf=(.18, -.14, -.3, .3, 0), rf=(-.14, .1, -.8, .5, 0))),
          (.7, CROUCH), (.88, P(GUARD, hip=(0, .0, -.14), hr=(.16, 0, -.1), hd=(-.05, .2 if slow else 0, .1))), (1, GUARD)]
    return keys(ks, .05)


# ---------------------------------------------------------------- out of a fight

taunt = keys([(0, GUARD),
              (.25, P(GUARD, hip=(0, .06, -.05), hr=(-.08, 0, 0), ch=(-.18, 0, 0), hd=(-.2, 0, 0), rh=(-.62, -.2, 1.62), rt=(-.2, .1, 1), lh=(.6, -.16, 1.5), lt=(.4, -.2, .9))),
              (.42, P(GUARD, hip=(0, .03, -.09), ch=(-.1, .06, .1), hd=(-.12, .22, 0), rh=(-.6, -.24, 1.72), rt=(-.1, -.1, 1), lh=(.62, -.2, 1.56), lt=(.4, -.2, .9))),
              (.58, P(GUARD, hip=(0, .05, -.06), ch=(-.16, -.06, -.1), hd=(-.16, -.22, 0), rh=(-.62, -.2, 1.6), rt=(-.2, .1, 1), lh=(.6, -.16, 1.48), lt=(.4, -.2, .9))), (1, GUARD)])
use = keys([(0, LOW),
            (.25, P(LOW, sp=(.06, 0, 0), ch=(.06, 0, -.05), hd=(.3, 0, -.05), rh=(-.14, -.42, 1.24), rt=(.5, -.3, .7), lh=(.18, -.42, 1.2), lt=(-.4, -.3, .8))),
            (.42, P(LOW, sp=(.07, 0, 0), ch=(.07, 0, .05), hd=(.34, 0, .06), rh=(-.06, -.44, 1.28), rt=(.6, -.2, .6), lh=(.18, -.42, 1.18), lt=(-.4, -.3, .8))),
            (.6, P(LOW, sp=(.06, 0, 0), ch=(.06, 0, -.05), hd=(.3, 0, -.05), rh=(-.16, -.42, 1.22), rt=(.5, -.3, .7), lh=(.16, -.43, 1.2), lt=(-.4, -.3, .8))),
            (.75, P(LOW, sp=(.06, 0, 0), ch=(.06, 0, 0), hd=(.25, 0, 0), rh=(-.12, -.42, 1.26), rt=(.5, -.3, .7), lh=(.17, -.42, 1.2), lt=(-.4, -.3, .8))), (1, LOW)])
work = keys([(0, LOW),   # bends to something low and works at it
             (.3, P(LOW, hip=(0, .1, -.26), hr=(.42, 0, 0), sp=(.2, 0, 0), ch=(.18, 0, .06), hd=(-.1, 0, 0), lf=(.2, -.2, .1, 0, .15), rf=(-.19, .16, .13, .3, -.25), rh=(-.16, -.5, 1.0), rt=(.3, -.6, .6), lh=(.2, -.5, 1.0), lt=(-.3, -.8, .1))),
             (.48, P(LOW, hip=(.01, .1, -.29), hr=(.46, 0, 0), sp=(.22, 0, 0), ch=(.2, 0, -.08), hd=(-.1, 0, 0), lf=(.2, -.2, .1, 0, .15), rf=(-.19, .16, .13, .3, -.25), rh=(-.12, -.56, .92), rt=(.3, -.6, .6), lh=(.2, -.46, 1.04), lt=(-.3, -.8, .1))),
             (.66, P(LOW, hip=(0, .1, -.26), hr=(.42, 0, 0), sp=(.2, 0, 0), ch=(.18, 0, .06), hd=(-.1, 0, 0), lf=(.2, -.2, .1, 0, .15), rf=(-.19, .16, .13, .3, -.25), rh=(-.16, -.5, 1.02), rt=(.3, -.6, .6), lh=(.18, -.54, .94), lt=(-.3, -.8, -.1))), (1, LOW)])

LOOK = P(LOW, hip=(-.03, .0, -.035), hr=(0, -.03, -.08), lf=(.18, -.06, .1, 0, .35), rh=(-.4, -.2, .95), lh=(.4, -.12, .93))
REST_STAFF = P(LOW, hip=(-.02, .01, -.03), rh=(-.47, -.3, 1.12), rt=(.03, -.06, 1), lh=(.42, -.1, .92), rf=(-.17, .06, .1, 0, -.3))
STRIDE_STAFF = P(LOW, rh=(-.48, -.26, 1.14), rt=(0, -.12, 1), lh=(.42, -.04, .96))
CLIPS = {
    "idle": (3.2, breathe(LOW, 1.0, .06)), "idle_look": (4.8, breathe(LOOK, 1.0, .4, .02)), "idle_bones": (4.4, idle_bones),
    "idle_staff": (3.6, breathe(REST_STAFF, 1.0, .1)), "walk_staff": (1.05, gait(.34, .1, .6, -.045, .018, .06, .13, STRIDE_STAFF)),
    "guard": (1.9, breathe(GUARD, 1.5, .03, .014, .018)), "guard_two": (2.1, breathe(TWO, 1.0, .03, .014, .0)), "guard_shield": (2.2, breathe(SHIELD, 1.2, .03, .01, .01)),
    "guard_fists": (1.6, breathe(FISTS, 1.5, .03, .02, .025)), "guard_dual": (1.7, breathe(DUAL, 1.5, .05, .025, .02)), "guard_staff": (2.6, breathe(STAFF, 1.2, .05, .012, .018)),
    "guard_bow": (2.4, breathe(BOW, 1.0, .06, .01, .01)), "guard_crossbow": (2.4, breathe(XBOW, 1.0, .06, .01, .008)),
    "walk": (1.0, gait(.34, .1, .6, -.045, .018, .05, .2, WALK)), "walk_bones": (1.35, gait(.29, .07, .62, -.075, .02, .16, .1, SHAMBLE, .15, .28, .13)),
    "run": (.64, gait(.5, .26, .4, -.1, .035, .26, .3, RUN, .1, 0, .2, .5)),
    "chop": (1.05, chop), "slash": (1.0, slash), "sweep": (1.1, sweep), "stab": (1.0, stab),
    "chop_two": (1.3, chop2), "sweep_two": (1.15, sweep2), "stab_two": (1.15, stab2),
    "chop_dual": (1.1, dual_chop), "slash_dual": (1.15, dual_slash), "stab_dual": (1.0, dual_stab), "bash": (.95, bash_),
    "punch": (.95, punch), "slam": (1.2, slam), "kick": (.95, kick),
    "shoot_bow": (1.35, bow_shot), "shoot_crossbow": (1.2, xbow_shot), "cast": (1.05, cast), "cast_up": (1.9, cast_up), "chant": (2.4, chant),
    "hit": (.6, hit_a), "hit_low": (.65, hit_b), "hit_shield": (.6, hit_block), "fall_back": (1.15, fall_back), "fall_front": (1.9, fall_front), "fall_bones": (1.5, fall_bones),
    "get_up": (1.8, get_up), "push_up": (1.8, push_up), "rise_bones": (2.2, rise_bones), "climb_out": (1.6, out_of_ground(False)), "climb_out_bones": (2.8, out_of_ground(True)),
    "taunt": (1.3, taunt), "use": (2.0, use), "work": (2.0, work),
}


def clips(out):
    reset(1)
    arm = bodies.rig()
    for n, (length, f) in CLIPS.items():
        bake(arm, n, length, f)
    bpy.ops.export_scene.gltf(filepath=out + "/clips.glb", export_format='GLB', export_yup=True, export_animations=True, export_animation_mode='NLA_TRACKS')
    print("MADE clips", len(CLIPS))


ALL = (clips,)
