#!/usr/bin/env python3
"""The game tests on every core: n Godot processes, each running every n-th test (dev/tests.gd --shard=k/n).

    python3 godot/dev/tests_par.py [filter]      # J=n sets how many run at once (default: the number of cores)

Prints the failures in full and one line per shard, then "N passed, M failed" like dev/tests.gd.
Exit code 1 if any test failed or a shard did not finish. GODOT names the Godot binary (default: godot).
Tests share nothing between processes: the save store (localStorage) lives in memory, and each test starts from a
fresh seeded game, so a shard gives the same results as the full run.
"""
import os, re, subprocess, sys, time
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))   # godot/
GODOT = os.environ.get("GODOT", "godot")
N = int(os.environ.get("J") or os.cpu_count() or 4)
FILTER = sys.argv[1:2]
NOISE = re.compile(r"^ *\[|^ *at: |^ERROR: |^WARNING: |^J: ")
SUM = re.compile(r"^(\d+) passed, (\d+) failed")


def shard(k):
    cmd = ["timeout", "1500", GODOT, "--headless", "--path", ROOT, "-s", "res://dev/tests.gd", "--", *FILTER, f"--shard={k}/{N}"]
    run = subprocess.run(cmd, capture_output=True, text=True)
    return k, run.returncode, [l for l in run.stdout.splitlines() if not NOISE.search(l)]


t0 = time.time()
ok = True
passed = failed = 0
with ThreadPoolExecutor(N) as ex:
    for k, code, lines in ex.map(shard, range(N)):
        s = next((SUM.match(l) for l in lines if SUM.match(l)), None)
        if not s:
            ok = False
            print(f"shard {k}/{N} did not finish:\n" + "\n".join(lines[-30:]))
            continue
        passed += int(s[1])
        failed += int(s[2])
        group = ""
        for i, l in enumerate(lines):
            if l and not l.startswith(" "):
                group = l
            if l.startswith("  FAIL "):
                print(f"{group}\n{l}\n{lines[i + 1] if i + 1 < len(lines) else ''}")
        print(f"shard {k}/{N}: {s[0]}")
        if code and not int(s[2]):   # a script error outside the tests, or a crash at the end
            ok = False
            print(f"shard {k}/{N} ended with code {code}, though no test failed")
print(f"\n{passed} passed, {failed} failed ({passed + failed} tests, {N} at once, {time.time() - t0:.0f} s)")
if passed + failed == 0:   # a test file that does not compile runs no tests at all: that is a failure, not a pass
    print("no test ran: a test file does not compile, or the filter matches nothing")
sys.exit(0 if ok and failed == 0 and passed > 0 else 1)
