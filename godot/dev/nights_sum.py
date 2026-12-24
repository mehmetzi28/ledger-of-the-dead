#!/usr/bin/env python3
"""What the nights of a campaign did, from bots that walk them (bots_par.py with "nights": "kind", "fair" or "cold").

    python3 godot/dev/nights_sum.py OUT [OUT...]      # OUT: the folder bots_par.py wrote, with its <seed>.nights

The day and level each keeper falls, how the nights end gate by gate, the fights, what a won night pays beside a run at the
same levels, nights with and without the rival, and how many named ones each bot gave to the lantern.
"""
import glob, json, os, sys
from collections import Counter, defaultdict
from statistics import median

GOOD = ("won", "broke")


def mean(v):
    v = [x or 0 for x in v]
    return sum(v) / len(v) if v else 0


def summary(out):
    bots = [b for f in sorted(glob.glob(os.path.join(out, "*.nights"))) for b in json.load(open(f))]
    nights = [n for b in bots for n in b["nights"]]
    runs = [r for b in bots for r in b["runs"]]
    if not nights:
        return print(out, "no nights")
    good = lambda v: f"{100 * mean(n['over'] in GOOD for n in v):.0f}%"
    print(f"== {out}: {len(bots)} bots, {len(nights) / len(bots):.0f} nights each")
    fell = defaultdict(list)
    for n in nights:
        if n["next"] and n["over"] in GOOD:
            fell[int(n["gate"])].append(n)
    print("keepers fall: " + " | ".join(f"gate {g} day {median(n['day'] for n in v):.0f}, level {median(n['lvl'] for n in v):.0f} ({len(v)})" for g, v in sorted(fell.items())))
    for name, next_ in (("the campaign's", 1), ("nights again", 0)):
        for g in range(7):
            v = [n for n in nights if n["gate"] == g and n["next"] == next_]
            if v:
                print(f"  {name} gate {g}: won {good(v)} of {len(v)} {dict(Counter(n['over'] for n in v))}, knows {mean(n['signs'] for n in v):.1f}, "
                      f"light {mean(n['light'] for n in v):.0f}, caught {mean(n['caught'] for n in v):.1f}, burnt {mean(n['burnt'] for n in v):.1f}, left below {mean(n['taken'] for n in v):.1f}")
    fights = defaultdict(lambda: [0, 0, 0, 0])
    for n in nights:
        for k, x in n["fights"].items():
            for i in range(4):
                fights[int(n["gate"]), k][i] += x[i]
    print("fights: " + " | ".join(f"{g} {k} {100 * w / c:.0f}% of {c}, {t / c:.1f} turns" for (g, k), (c, w, t, _) in sorted(fights.items())))
    for a in range(1, 61, 10):
        v = [n for n in nights if a <= n["lvl"] < a + 10 and n["over"] in GOOD]
        w = [r for r in runs if a <= r["lvl"] < a + 10]
        if v and w:
            g, x, rg, rx = mean(n["bank"] for n in v), mean(n["got"] for n in v), mean(r["bank"] for r in w), mean(r["got"] for r in w)
            print(f"  levels {a}-{a + 9}: a won night {g:.0f} gold, {x:.2f} level, {mean(n['gear'] for n in v):.1f} items; a run {rg:.0f}, {rx:.2f}, {mean(r['gear'] for r in w):.1f}"
                  f" (cleared {100 * mean(r['won'] for r in w):.0f}%): x{g / max(rg, 1):.1f} gold, x{x / max(rx, 0.001):.1f} XP")
    for r in (0, 1):
        v = [n for n in nights if n["n"] >= 1 and n["rival"] == r]
        if v:
            print(f"rival {'down there' if r else 'at home'}: won {good(v)} of {len(v)}, loot {mean(n['loot'] for n in v):.0f}, met {mean(n['met'] for n in v):.1f}, torn page {100 * mean(n['torn'] for n in v):.0f}%, hoard {100 * mean(n['hoard'] for n in v):.0f}%")
    print("named ones burnt, by the last keeper / all: " + ", ".join(
        f"{sum(n['own'] for n in b['nights'] if n['day'] <= max([m['day'] for m in b['nights'] if m['next']], default=0))}/{sum(n['own'] for n in b['nights'])}" for b in bots))


for o in sys.argv[1:]:
    summary(o)
if len(sys.argv) < 2:
    print(__doc__)
