"""What the story needs (scripts/tale_place.gd): Linnet and the lantern she held, the ferryman you were, the boat and its
landing, and the small stone with her name. Sizes follow the rooms' (S .62), the bodies the shared rig's."""
import math
from kit import *
from rooms import turned, done as _done
import bodies
from bodies import J, on, skin, sleeve, hand, cowl, face, drape, trunk, belt, cape, hang, legs, arms, body
from clips import P, REST, LOW, bake, breathe, keys, TAU, sin, cos
from night_throne import SEATED, ON_KNEES

COL.update({"drowned": "8f9590", "cloak": "5d5648", "wethair": "3b332c"})


def done(name, out, light="window", moss=0, dist=.6, **k):
    _done(name, out, light, moss=moss, dist=dist, **k)


# ---------------------------------------------------------------- the people
def linnet(out):
    """A girl of nine or so, a long time under water: hair plastered down, a dress grown too short, a shawl knotted
    behind, no shoes."""
    def make():
        z = 1.66
        o = skin("drowned", [(z - .02, .045, .05, .01), (z + .01, .066, .08, -.022), (z + .06, .1, .118, -.018), (z + .13, .127, .137, -.004), (z + .21, .128, .138, .01), (z + .28, .092, .1, .02), (z + .31, .03, .035, .02)], 12, T(0, -.014, 0), .001)
        cut(o, *[ball("void", .034, T(x * .052, -.144, z + .125), 1, (1.05, .8, .95), keep=False) for x in (-1, 1)])
        for x in (-1, 1):
            ball("glow", .017, T(x * .052, -.132, z + .124), 1)
            prism("bark2", [(x * .026, z + .168), (x * .078, z + .172), (x * .076, z + .18), (x * .028, z + .178)], -.158, -.12, None, 0)
        prism("drowned", [(-.01, z + .125), (.01, z + .125), (.015, z + .085), (-.015, z + .085)], -.172, -.13, None, .005)
        prism("wine2", [(-.026, z + .048), (0, z + .055), (.026, z + .048), (0, z + .038)], -.135, -.1, None, 0)
        skin("wethair", [(z + .185, .137, .145, .022), (z + .25, .125, .134, .022), (z + .31, .07, .075, .022), (z + .325, .02, .02, .022)], 12, T(0, -.004, 0), .003)
        for i in range(19):   # wet hair, to the elbows behind
            a = math.radians(-28 + i * 236 / 18)
            c, s = cos(a), sin(a)
            d = .34 + .2 * max(0, s) + rnd.uniform(-.05, .05)
            tube("wethair" if i % 3 else "bark", [(.1 * c, .02 + .1 * s, z + .27), (.139 * c, .018 + .15 * s, z + .2), (.146 * c, .02 + .156 * s, z + .05), (.128 * c, .028 + .15 * s, z + .15 - d)], [.03, .034, .028, .004], 4, None, .003)
        for x, d in ((-.085, .15), (-.05, .1), (.03, .075), (.07, .12), (.1, .17)):   # some of it over her brow
            tube("wethair", [(x * .6, -.08, z + .3), (x * 1.05, -.146, z + .23), (x * 1.18, -.15, z + .27 - d)], [.02, .02, .003], 4)
        on("head")
        skin("cloak", [(1.33, .235, .16, .016), (1.45, .25, .16, .012), (1.54, .2, .13, .01), (1.62, .085, .095, .012)], 12, None, .005, .05, (.012, .008, .004))
        ball("cloak", .045, T(.03, -.15, 1.4), 1, (1.2, .8, 1))
        for x, l in ((-.02, .2), (.07, .15)):
            prism("cloak", [(x, 1.4), (x + .05, 1.4), (x + .07, 1.4 - l), (x + .01, 1.38 - l)], -.172, -.155, None, 0, .004)
        on("chest")
        skin("shroud2", [(1.0, .145, .11, .01), (1.14, .13, .102, .01), (1.3, .145, .115, .004), (1.5, .15, .11, .005)], 12, None, .003, 0, (.008, .005, .004))
        on(trunk)
        skin("shroud2", [(.5, .235, .21, .02), (.62, .22, .195, .015), (.82, .185, .155, .01), (1.04, .148, .113, .01)], 14, None, .005, .08, (.026, .022, .014, .005))
        for i in range(6):   # what the river left on the hem
            a = i * TAU / 6 + .4
            tube("weed", [(.215 * cos(a), .02 + .19 * sin(a), .66), (.24 * cos(a), .02 + .215 * sin(a), .54), (.235 * cos(a), .02 + .21 * sin(a), .42 - .05 * (i % 2))], [.014, .014, .003], 4)
        on(drape(.8))
        tube("string", [(.15 * cos(i * TAU / 10), .01 + .115 * sin(i * TAU / 10), 1.05 + .008 * sin(i * 2.0)) for i in range(11)], .014, 4)
        tube("string", [(-.05, -.115, 1.05), (-.06, -.15, .95), (-.05, -.16, .86)], [.013, .013, .01], 4)
        on("hips")
        for x, s in ((-1, "r"), (1, "l")):
            sleeve("shroud2", x, [(.15, .046, .048), (.26, .054, .056, .004), (.42, .056, .066, .012), (.5, .06, .076, .02)], 8, .003, .015)
            on("upperarm." + s)
            sleeve("drowned", x, [(.46, .036, .037), (.6, .036, .036), (.8, .026, .026)], 7)
            on("lowerarm." + s)
            sleeve("drowned", x, [(.77, .026, .025), (.85, .03, .024)], 6)
            on("wrist." + s)
            was = len(parts)
            hand(x, "drowned", "drowned", 1.0)
            for o in parts[was:]:   # a child's hands
                for v in o.data.vertices:
                    v.co = Vector((x * .83, 0, 1.54)) + (v.co - Vector((x * .83, 0, 1.54))) * .72
            on("hand." + s)
            rings("drowned", [[Vector((x * .115 + a * cos(i * TAU / 8), .002 + a * sin(i * TAU / 8), h)) for i in range(8)] for h, a in ((.52, .05), (.7, .06), (.95, .07))], None, 0, .002)
            on("upperleg." + s)
            rings("drowned", [[Vector((x * .115 + a * cos(i * TAU / 8), oy + a * sin(i * TAU / 8), h)) for i in range(8)] for h, a, oy in ((.08, .032, .018), (.2, .036, .014), (.38, .05, .012), (.54, .048, -.01))], None, 0, .002)
            on("lowerleg." + s)
            box("drowned", .075, .15, .06, T(x * .115, -.0, 0), .018, .002, .7)
            on("foot." + s)
            box("drowned", .08, .1, .036, T(x * .117, -.115, 0), .014, .002, .8)
            for i in range(4):
                ball("drowned", .013, T(x * .117 + (i - 1.5) * .02, -.165, .014), 0)
            on("toes." + s)
    body("linnet", out, 611, make, gain=1.5, grime=.2, scars=.06)


def ferryman(out):
    """You, before the book: an oilskin with its hood up, a scarf, river boots, a coil of wet rope at the belt."""
    def make():
        cowl("beam", T(0, .012, 1.645), .69, w=.32, peak=.04)
        face("tan", "bark2", T(0, -.022, 0), False, .3)
        skin("dyed", [(1.6, .115, .13, -.005), (1.65, .135, .15, -.02), (1.7, .115, .14, -.028)], 10, None, .004)
        on("head")
        skin("beam", [(1.36, .25, .185, .012), (1.46, .25, .18, .01), (1.55, .195, .145, .01), (1.63, .115, .12, .01)], 14, None, .004, .03, (.01, .008, .004))
        on("chest")
        skin("bark", [(.98, .172, .137, .01), (1.12, .16, .128, .01), (1.3, .182, .145, 0), (1.48, .185, .138, .005)], 14, None, .003, 0, (.004, .003, .003))
        for i in range(4):
            box("wood", .035, .02, .02, T(.02, -.15, 1.08 + i * .09), .004)
        on(trunk)
        skin("bark", [(.42, .25, .23, .02), (.6, .225, .2, .015), (.82, .195, .162, .01), (1.04, .172, .138, .01)], 16, None, .004, .03, (.018, .015, .01, .004))
        on(drape(.8))
        legs("dirt", "ink", "bark", .9)
        arms("bark", "tan", "tan", 1.05, "beam")
        belt("ink", 1.0, .19, .152, .05, "iron")
        for k in range(3):   # the rope
            tube("string", [(.2 + .075 * cos(i * TAU / 9) * .5, -.06 + k * .022, .9 + .1 * sin(i * TAU / 9)) for i in range(10)], .014, 4)
        on("hips")
    body("ferryman", out, 612, make)


# ---------------------------------------------------------------- the lantern, and how it is held
def hand_lantern(out):
    """The lantern: it hangs from its ring at the origin. One side is dented, the size of a small hand."""
    reset(621)
    H = T(0, 0, -.62)
    tube("iron", [(.075 * cos(i * TAU / 10), 0, -.03 + .06 * sin(i * TAU / 10)) for i in range(11)], .012, 4)
    tube("iron", [(-.158, 0, -.285), (-.155, 0, -.2), (-.12, 0, -.1), (0, 0, -.07), (.12, 0, -.1), (.155, 0, -.2), (.158, 0, -.285)], .011, 4)
    for x in (-1, 1):   # the lugs on the roof's edge that hold the handle
        box("iron", .05, .034, .036, T(x * .148, 0, -.302), 0)
    turned("iron", [(0, .13), (.03, .15), (.06, .14), (.075, .1)], 8, H)
    turned("iron", [(.33, .135), (.35, .155), (.4, .11), (.45, .045), (.48, .04), (.5, .004)], 8, H)
    for i in range(6):
        a = i * TAU / 6 + .26
        k = .8 if i in (4, 5) else 1   # the dent
        tube("rust" if i == 2 else "iron", [(.125 * cos(a), .125 * sin(a), .06), (.145 * k * cos(a), .145 * k * sin(a), .2), (.125 * cos(a), .125 * sin(a), .345)], .011, 4, H)
    turned("iron", [(.19, .146), (.205, .15), (.22, .146)], 12, H)
    turned("page", [(.07, .05), (.17, .045), (.18, .02)], 7, H)
    ball("window", .1, H @ T(0, 0, .2), 1, (1, 1, 1.25))   # big enough to be seen from above, under the roof
    done("hand_lantern", out, dist=.25, sink=None, grime=0)   # it hangs below its origin, where grime would paint it black


HOLD = P(LOW, rh=(-.34, -.44, 1.3), rt=(0, -1, .05), re=(-.7, .3, -.8), hd=(-.05, 0, .1))
HIGH = P(HOLD, hip=(0, 0, .0), rh=(-.3, -.2, 2.5), re=(-1, .1, .1), hd=(-.32, 0, .15), ch=(-.06, 0, 0), lh=(.36, -.06, .95))
SIT_LOW = P(SEATED, rh=(-.34, -.5, 1.28), rt=(0, -1, .05), re=(-.7, .3, -.8), lh=(.2, -.4, .98))
SIT_HIGH = P(SIT_LOW, rh=(-.3, -.22, 2.48), re=(-1, .1, .1), hd=(-.3, 0, 0), ch=(-.06, 0, 0))
POINT = P(LOW, rh=(-.34, -.44, 1.3), rt=(0, -1, .05), re=(-.7, .3, -.8), lh=(.5, -.62, 1.52), lt=(0, 0, 1), la=(.5, -1, 0), hd=(0, 0, .35))
WAIT = P(REST, lh=(.12, -.24, .98), rh=(-.1, -.26, .96), lt=(-.8, -.4, 0), rt=(.8, -.4, 0), hd=(.14, 0, 0))   # hands folded before her
LEAN = P(ON_KNEES, hip=(.02, -.06, -.42), sp=(.34, 0, 0), ch=(.4, 0, -.1), hd=(-.35, 0, 0), rh=(-.3, -.72, 1.0), rt=(.2, -.3, -1), lh=(.36, -.74, 1.16), lt=(-.2, -.3, -1))
STROKE = P(LOW, hip=(0, .02, -.08), lf=(.17, -.18, .1, 0, .1), rf=(-.17, .16, .1, 0, -.3))
row = keys([(0, P(STROKE, hip=(0, -.1, -.12), hr=(.12, 0, 0), sp=(.14, 0, 0), ch=(.16, 0, -.1), hd=(-.25, 0, .1), rh=(-.2, -.6, 1.12), rt=(.2, .3, 1), lh=(.14, -.62, 1.46), lt=(.2, .3, 1))),
            (.45, P(STROKE, hip=(0, .1, -.06), hr=(-.06, 0, 0), sp=(-.04, 0, 0), ch=(-.04, 0, .12), hd=(0, 0, 0), rh=(-.26, -.26, 1.1), rt=(.2, -.25, 1), lh=(.12, -.3, 1.46), lt=(.2, -.25, 1))),
            (.72, P(STROKE, hip=(0, .04, -.05), hr=(.02, 0, 0), ch=(.02, 0, 0), rh=(-.24, -.4, 1.2), rt=(.2, .05, 1), lh=(.14, -.42, 1.56), lt=(.2, .05, 1))),
            (1, P(STROKE, hip=(0, -.1, -.12), hr=(.12, 0, 0), sp=(.14, 0, 0), ch=(.16, 0, -.1), hd=(-.25, 0, .1), rh=(-.2, -.6, 1.12), rt=(.2, .3, 1), lh=(.14, -.62, 1.46), lt=(.2, .3, 1)))], .02)
CLIPS = {"hold": (3.6, breathe(HOLD, .7, .1, .008, .006)), "high": (3.6, breathe(HIGH, .6, .06, .006, .008)), "sit_hold": (4.0, breathe(SIT_LOW, .5, .08, 0, .005)),
         "sit_high": (3.4, breathe(SIT_HIGH, .5, .05, 0, .01)), "point": (3.6, breathe(POINT, .6, .0, .006, .006)), "wait": (4.4, breathe(WAIT, .7, .12, .01, .004)),
         "lean": (2.2, breathe(LEAN, 1.4, .1, .014, .02)), "row": (2.6, row)}


def tale_clips(out):
    reset(1)
    a = bodies.rig()
    for n, (length, f) in CLIPS.items():
        bake(a, n, length, f)
    bpy.ops.export_scene.gltf(filepath=out + "/tale_clips.glb", export_format='GLB', export_yup=True, export_animations=True, export_animation_mode='NLA_TRACKS')
    print("MADE tale_clips", len(CLIPS))


# ---------------------------------------------------------------- the river
def boat(out):
    """The ferry: flat in the bottom, tarred, patched, wide enough for four who would rather not sit close. The water is at
    z 0, the bow looks to -y."""
    reset(631)
    # (y, half width at the rail, at the bottom, rail height, bottom height)
    ribs = [(-3.0, .1, .05, 1.02, .42), (-2.55, .55, .32, .86, .06), (-1.7, .93, .66, .68, -.14), (-.4, 1.08, .8, .58, -.2), (1.0, 1.05, .78, .58, -.2), (2.1, .92, .68, .66, -.14), (2.75, .74, .54, .78, -.02)]
    lerp = lambda a, b, t: a + (b - a) * t
    for x in (-1, 1):
        for k in range(3):   # three strakes a side, lapped
            P1 = []
            for y, w, b, top, low in ribs:
                a, c = k / 3, (k + 1.12) / 3
                P1.append([Vector((x * (lerp(b, w, a) + .03 * k), y, lerp(low, top, a))), Vector((x * (lerp(b, w, c) + .03 * k), y, lerp(low, top, c))),
                           Vector((x * (lerp(b, w, c) + .03 * k - .06), y, lerp(low, top, c))), Vector((x * (lerp(b, w, a) + .03 * k - .06), y, lerp(low, top, a)))])
            rings(("bark", "beam", "bark2")[k], P1, None, 0, .008)
        tube("wood", [(x * (w + .05), y, top + .02) for y, w, b, top, low in ribs], .055, 5, None, .006)
        for y in (-1.9, -.9, .1, 1.1, 2.0):   # its ribs, inside
            i = next(n for n in range(len(ribs) - 1) if ribs[n][0] <= y <= ribs[n + 1][0])
            t = (y - ribs[i][0]) / (ribs[i + 1][0] - ribs[i][0])
            r = [lerp(p, q, t) for p, q in zip(ribs[i], ribs[i + 1])]
            tube("wood", [(x * .1, y, r[4] + .06), (x * (r[2] - .06), y, r[4] + .07), (x * (r[1] - .05), y, r[3])], .045, 4)
        tube("iron", [(x * 1.08, 1.25, .6), (x * 1.12, 1.25, .78), (x * 1.02, 1.32, .82)], .025, 4)   # a rowlock
    for k in range(5):   # the bottom boards
        x = -.56 + k * .28
        box("beam" if k % 2 else "bark", .27, 4.5, .06, T(x, .1, -.17, rz=rnd.uniform(-.01, .01)), .012, .01)
    box("bark", 1.44, .1, .82, T(0, 2.76, -.04), .03, .01, 1.0)   # the stern
    for y, w in ((-1.55, 1.7), (.25, 2.0), (1.9, 1.75)):   # where they sit
        box("wood", w, .42, .07, T(0, y, .3, ry=rnd.uniform(-.015, .015)), .02, .01)
        box("beam", .1, .3, .42, T(0, y, -.14), .02)
    box("wood", .16, .16, 1.0, T(0, -2.98, .42, rx=.18), .03, .01, .8)   # the bow post, and the hook a lantern hung on before
    tube("iron", [(0, -3.0, 1.32), (0, -3.2, 1.46), (0, -3.32, 1.34)], .024, 4)
    box("canvas", .5, .34, .02, T(.97, .62, .18, ry=1.32, rz=.03), .005, .006)   # a tarred patch
    for i in range(6):
        ball("iron", .016, T(1.02 + .02 * (i % 2), .42 + .08 * i, .22 + .26 * (i % 2)), 0)
    for k in range(3):   # a wet coil of rope
        tube("string", [(-.35 + (.26 - .03 * k) * cos(i * TAU / 11), 1.2 + (.26 - .03 * k) * sin(i * TAU / 11), -.07 + k * .05) for i in range(12)], .035, 4)
    done("boat", out, None, dist=.8, sink=None, gain=1.9)
    reset(632)   # the oar, its grip at the origin's height of two hands
    tube("wood", [(0, 0, 1.4), (0, 0, -1.2)], [.035, .045], 6)
    prism("wood", [(-.06, -1.1), (.06, -1.1), (.13, -1.5), (.12, -2.2), (-.12, -2.25), (-.13, -1.5)], -.025, .025, None, .012, .004)
    prism("rust", [(-.13, -2.08), (.13, -2.08), (.13, -2.14), (-.13, -2.14)], -.03, .03, None, 0)
    done("oar", out, None, sink=None, gain=1.9)


def landing(out):
    """The landing: seven planks out over the water on leaning posts. It starts at y 0 and goes out to -y 5; the water is at
    z -.55."""
    reset(641)
    y = .3
    while y > -5.0:
        w = rnd.uniform(.3, .42)
        if not -3.3 < y < -3.0:   # one board has gone
            box(rnd.choice(("wood", "beam", "bark2")), rnd.uniform(2.35, 2.75), w, .08, T(rnd.uniform(-.09, .09), y - w / 2, -.08, rx=rnd.uniform(-.02, .02), rz=rnd.uniform(-.03, .03)), .02, .012)
        y -= w + .035
    for x in (-1.05, 1.05):
        box("beam", .16, 5.3, .16, T(x, -2.4, -.25), .02, .01)
        for k, y in enumerate((-.3, -2.5, -4.75)):
            h = (.55, .35, 1.15)[k] if x > 0 else (.3, .8, .5)[k]
            tube("bark", [(x * 1.12, y, -2.2), (x * 1.16, y, -.3), (x * 1.2, y + rnd.uniform(-.05, .05), h)], [.16, .15, .13], 7, None, .015)
            tube("weed", [(x * 1.13 + .15 * cos(i * TAU / 7), y + .15 * sin(i * TAU / 7), -.42) for i in range(8)], .03, 4)
    for k in range(4):   # the rope round the last post
        tube("string", [(1.26 + .155 * cos(i * TAU / 9), -4.75 + .155 * sin(i * TAU / 9), .5 + k * .06 + .01 * sin(i)) for i in range(10)], .034, 4)
    tube("string", [(1.3, -4.9, .55), (1.5, -5.05, .1), (1.75, -5.3, -.2)], .03, 4)
    box("wood", .5, .06, .32, T(-1.27, -2.45, .52, rz=-.2, rx=.05), .015, .008)   # what a crossing costs: one mark, cut and cut again
    for k in range(3):
        box("void", .022, .03, .16, T(-1.37 + k * .07, -2.5 + .015 * k, .6, rz=-.2), 0)
    done("landing", out, None, dist=1.2, sink=None, gain=1.9)


# ---------------------------------------------------------------- her stone
LETTERS = {"L": (((0, 1), (0, 0)), ((0, 0), (.55, 0))), "I": (((.1, 1), (.1, 0)),), "N": (((0, 0), (0, 1)), ((0, 1), (.6, 0)), ((.6, 0), (.6, 1))),
           "E": (((0, 1), (0, 0)), ((0, 1), (.52, 1)), ((0, .52), (.42, .52)), ((0, 0), (.55, 0))), "T": (((-.05, 1), (.6, 1)), ((.28, 1), (.28, 0)))}


def small_stone(out):
    """A river stone somebody dragged here alone and cut with a boat knife: LINNET, and a small lantern under it."""
    reset(651)
    rings("stone2", [[Vector((sx * cos(i * TAU / 12) * (1 + .05 * sin(i * 2.3)) + .02, .02 + sy * sin(i * TAU / 12), z)) for i in range(12)] for z, sx, sy in ((-.1, .52, .24), (.12, .55, .23), (.5, .53, .2), (.82, .42, .16), (.98, .22, .1))], None, 0, .012)
    face_ = prism("stone", [(-.44, .16), (.44, .14), (.45, .56), (.33, .82), (-.3, .84), (-.45, .58)], -.225, -.05, T(0, 0, 0, rx=-.03), .03, .006)
    x = -.375
    for n, ch in enumerate("LINNET"):
        k = .19
        for (a, b), (c, d) in LETTERS[ch]:
            q = lambda u, v: (x + u * k * .72 + rnd.uniform(-.004, .004), -.232, .47 + v * k + (n % 2) * .012 + rnd.uniform(-.005, .005))
            tube("void", [q(a, b), q(c, d)], .013, 4)
        x += {"I": .075, "L": .125, "E": .125}.get(ch, .14)
    for a, b in (((-.045, .22), (-.045, .32)), ((.045, .22), (.045, .32)), ((-.06, .22), (.06, .22)), ((-.06, .32), (0, .39)), ((0, .39), (.06, .32)), ((0, .25), (0, .29))):
        tube("void", [(a[0], -.232, a[1]), (b[0], -.232, b[1])], .009, 4)
    for k in range(7):
        ball("stone2" if k % 2 else "slate", rnd.uniform(.05, .1), T(-.6 + k * .2, -.25 - .08 * (k % 3), .0, rz=k), 1, (1.2, 1, .6), .01)
    done("small_stone", out, None, moss=.5, dist=.4, gain=1.7, sink=0)


def book_stand(out):
    """A desk to read at standing up, with a flat top: the Ledger lies on it, open to whoever stands behind (night_place.gd ledger_on)."""
    reset(652)
    box("stone2", .74, .62, .12, T(), .03, .008)
    turned("beam", [(.12, .2), (.2, .19), (.28, .1), (.62, .085), (.68, .12), (.74, .085), (1.0, .1), (1.1, .2)], 8)
    for z in (.3, .96):
        turned("iron", [(z - .025, .125), (z + .025, .125)], 8)
    for q in range(4):   # four brackets under the top
        a = q * TAU / 4 + TAU / 8
        tube("wood", [(.08 * cos(a), .08 * sin(a), .8), (.2 * cos(a), .2 * sin(a), .95), (.36 * cos(a), .3 * sin(a), 1.1)], [.035, .04, .03], 5)
    box("wood", .96, .7, .07, T(0, 0, 1.1), .02, .006)
    box("beam", 1.0, .06, .1, T(0, -.35, 1.085), .012, .004)
    box("beam", 1.0, .06, .1, T(0, .35, 1.085), .012, .004)
    skull(T(0, -.12, .86), "bone2", .2, False, 1)
    done("book_stand", out, None, dist=.4, sink=0)


ALL = (linnet, ferryman, hand_lantern, tale_clips, boat, landing, small_stone, book_stand)
