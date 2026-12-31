#!/usr/bin/env python3
"""How long the ordinary rooms of a gate last, from the .nights logs of dev/bots_par.py (played with "nights").

    python3 godot/dev/rooms_sum.py OUT [FROM_DAY] [TO_DAY]      # default: day 61 to the end

A room is one row: day, gate, level, difficulty, your actions, boss room, health left, bodies, which room,
how many rounds of your damage it held (L_GameWake.round_of), whether a second rank came (L_GameWake), your lowest
health in it, how many of the army were down at its end, whether an elite stood in it, and the presses it took where every
fighter has its turn ("turns"; an action is a round there), and the great blows that landed and that were stopped.
"""
import glob, json, sys
from collections import defaultdict

out = sys.argv[1]
a, b = int(sys.argv[2]) if len(sys.argv) > 2 else 61, int(sys.argv[3]) if len(sys.argv) > 3 else 999
rows = [r for f in glob.glob(out + "/*.nights") for g in json.load(open(f)) for r in g["rooms"] if a <= r[0] <= b and r[4]]   # a room passed without a fight has no actions


def line(name, rs):
    if not rs: return
    t = sorted(r[4] for r in rs)
    n = len(t)
    print(f"{name:26} {n:5} rooms | {sum(t) / n:4.1f} actions, median {t[n // 2]}, a tenth over {t[int(n * .9)]} | within one {sum(x < 2 for x in t) / n:4.0%}, two {sum(x < 3 for x in t) / n:4.0%}"
          f" | health left {sum(r[6] for r in rs) / n:.0%} | {sum(r[14] if len(r) > 14 else 0 for r in rs) / n:.0f} presses | level {sum(r[2] for r in rs) / n:.0f}"
          + (f" | lowest health {sum(r[11] for r in rs) / n:.0%}, under half {sum(r[11] < .5 for r in rs) / n:.0%} | a minion down in {sum(r[12] > 0 for r in rs) / n:.0%}" if all(len(r) > 12 for r in rs) else "")
          + (f" | great blows landed {sum(r[15] for r in rs) / n:.2f}, stopped {sum(r[16] for r in rs) / n:.2f}" if all(len(r) > 16 for r in rs) else ""))


by = defaultdict(list)
for r in rows: by[(int(r[1]), int(r[3]))].append(r)
line("ordinary rooms", [r for r in rows if not r[5]])
for e, what in ((0, "  no elite"), (1, "  elite")): line(what, [r for r in rows if not r[5] and len(r) > 14 and r[13] == e])
line("boss rooms", [r for r in rows if r[5]])
for w, what in ((0, "  slept"), (1, "  woke")): line(what, [r for r in rows if not r[5] and len(r) > 10 and r[10] == w])
for (g, h), rs in sorted(by.items()): line(f"  gate {g}, difficulty {h}", [r for r in rs if not r[5]])
