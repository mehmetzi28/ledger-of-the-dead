#!/usr/bin/env python3
"""Rival duels and sieges from bot saves (duels.gd) on every core, summed up.

    python3 godot/dev/duels_par.py '{"trials":2,"kinds":["rival"]}' OUT/*.saves      # OUT: bots_par.py run with "saveAt"

Prints the share won by the hardest gate open, by the gate the rival waited in, by day, and by siege tier. "short" fights
never reached the rival (the bot fell or turned back in the gate's earlier rooms) and are left out of the rate.
"""
import json, os, statistics, subprocess, sys
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def one(job):
    opts, f = job
    p = subprocess.run(["timeout", "2400", os.environ.get("GODOT", "godot"), "--headless", "--path", ROOT, "-s", "res://dev/duels.gd",
                        "--", json.dumps(dict(opts, saves=[os.path.abspath(f)]))], capture_output=True, text=True)
    if "SCRIPT ERROR" in p.stderr + p.stdout:
        print((p.stderr + p.stdout)[-1500:], file=sys.stderr)
    return [json.loads(ln[5:]) for ln in p.stdout.splitlines() if ln.startswith("DUEL ")]


def table(rows, name, key):
    by = defaultdict(lambda: [0, 0, 0])
    for r in rows:
        by[key(r)][0 if r["res"] == "won" else 1 if r["res"] == "lost" else 2] += 1
    print(f"  {name}: " + " | ".join(f"{k} {100 * w / max(1, w + l):.0f}% of {w + l}" + (f" ({s} short)" if s else "")
                                     for k, (w, l, s) in sorted(by.items())))


opts, files = json.loads(sys.argv[1]), sys.argv[2:]
with ThreadPoolExecutor(int(os.environ.get("J", os.cpu_count() or 4))) as ex:
    rows = [r for rs in ex.map(one, [(opts, f) for f in files]) for r in rs]
if os.environ.get("ROWS"):
    open(os.environ["ROWS"], "w").write(json.dumps(rows))
G = "EDCBASZ"
for kind in ("rival", "siege"):
    k = [r for r in rows if r["kind"] == kind]
    if not k:
        continue
    print(kind)
    table(k, "all", lambda r: "all")
    table(k, "hardest gate open", lambda r: f"{r['top']}{G[r['top']]}")
    if kind == "rival":
        table(k, "gate it waits in", lambda r: f"{r['gate']}{G[r['gate']]}")
        table(k, "open/waits", lambda r: G[r["top"]] + G[r["gate"]])
    else:
        table(k, "tier", lambda r: r["tier"])
    table(k, "day", lambda r: r["day"])
nights = [r for r in rows if r["kind"] == "night"]
if nights:
    print("night: won, turns, of yours who fall, your health at the end, median presses")
    for what in ("few", "weak", "strong"):
        for name, key in (("gate", lambda r: r["gate"]), ("level", lambda r: 10 * (r["lvl"] // 10)), ("gate and level", lambda r: f"{r['gate']}/{10 * (r['lvl'] // 10)}")):
            by = defaultdict(list)
            for r in nights:
                if r["what"] == what:
                    by[key(r)].append(r)
            print(f"  {what} by {name}: " + " | ".join(f"{k} {100 * sum(r['res'] == 'won' for r in v) / len(v):.0f}% {sum(r['turns'] for r in v) / len(v):.1f}t "
                  f"{sum(r['fall'] for r in v) / len(v):.1f}f {100 * sum(r['hero'] for r in v) / len(v):.0f}h {statistics.median(r['presses'] for r in v):.0f}p ({len(v)})" for k, v in sorted(by.items())))
