#!/usr/bin/env python3
"""The balance bot on every core: one Godot process per bot seed, then one summary of what balance reads.

    python3 godot/dev/bots_par.py OUT '{"days":100,"modes":["full"]}' 7700 12 9100 12   # seeds 7700-7711 and 9100-9111
    python3 godot/dev/bots_par.py --sum OUT [OUT...]                                    # summarise finished runs

Copies godot/ to a temporary folder first, so the run measures the code as it was when started even while you keep
editing. Each bot's result is written to OUT/<seed>.json (a bot already there is skipped, so a stopped run resumes);
J=n sets how many run at once (default: the number of cores). The summary pools every bot of a folder: clears per gate,
the Tower, sieges and their tiers, the Purge, expedition nights held, the rival, crypt raids and the abbey.
"""
import glob, json, os, re, shutil, statistics as st, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))   # godot/


def pct(a, b):
    return f"{100 * a / b:.0f}%" if b else "-"


def summary(out, key=None):
    rows = [json.load(open(f)) for f in sorted(glob.glob(os.path.join(out, "*.json")))]
    if key is None:   # the first cycle, then each New Game+ cycle a "cycles" run played ("full_c1", "full_c2", ...)
        cyc = sorted({k for r in rows for k in r if re.fullmatch(r"\w+_c\d+", k)}, key=lambda k: int(k.rsplit("c", 1)[1]))
        summary(out, "")
        for k in cyc:
            summary(out, k)
        return
    rows = [r.get(key) for r in rows] if key else [r.get("full") or r.get("market") for r in rows]
    rows = [r for r in rows if r]
    if not rows:
        return print(out, "no bots")
    runs = clr = 0
    gate = {}
    for m in rows:
        for g in m["gates"]:
            n, c = g["runs"], (float(g["clear"].rstrip("%")) / 100 if g["clear"] != "-" else 0)
            gate.setdefault(g["gate"].split()[0], [0, 0])
            gate[g["gate"].split()[0]][0] += n
            gate[g["gate"].split()[0]][1] += n * c
            runs += n
            clr += n * c
    tw = [m["towerBest"] for m in rows]
    sf = sum((m.get("sieges") or {}).get("fought", 0) for m in rows)
    sw = sum((m.get("sieges") or {}).get("won", 0) for m in rows)
    purge, t100, held = [0, 0], [], {}
    for m in rows:
        if not m.get("stiers"):
            continue   # the market bot plays no sieges
        a, b = re.match(r"(\d+) of (\d+)", m["stiers"]["purge"]).groups()
        purge[0] += int(a)
        purge[1] += int(b)
        if m["stiers"]["d100"] not in ("-", None):
            t100.append(float(m["stiers"]["d100"]))
        for t, p, n in re.findall(r"t(\d) (\d+)% of (\d+)", m["stiers"]["held"]):
            held.setdefault(t, [0, 0])
            held[t][0] += int(n) * int(p) / 100
            held[t][1] += int(n)
    ex = [m["gold"].get("exp") or {} for m in rows]
    en, ew = sum(e.get("nights", 0) for e in ex), sum(e.get("won", 0) for e in ex)
    rv = [m["rival"] for m in rows if m.get("rival")]
    cr = [m["gold"]["crypt"] for m in rows if m["gold"].get("crypt")]
    lv = [m["level"]["day100"] for m in rows if m["level"].get("day100", "-") != "-"]
    pages = [int(re.search(r"(\d+) pages", m["lore"]["day100"]).group(1)) for m in rows if "day100" in m["lore"]]
    gold = [m["gold"]["day100"]["avg"] for m in rows if "day100" in m["gold"]]
    late = [m["gold"]["late"] for m in rows if "late" in m["gold"]]
    abd = [m["abbey"]["day"] for m in rows if (m.get("abbey") or {}).get("day", "-") != "-"]
    print(f"== {out}{' ' + key if key else ''}: {len(rows)} bots")
    print(f"clears {pct(clr, runs)} of {runs} runs | " + " ".join(f"{k} {pct(v[1], v[0])}" for k, v in gate.items()))
    print(f"Tower {st.mean(tw):.1f} (min {min(tw)}, max {max(tw)}) | level at day 100 {st.mean(lv) if lv else 0:.1f}"
          f" | pages {st.mean(pages) if pages else 0:.1f} | gold {st.mean(gold) / 1000 if gold else 0:.1f}k"
          f" (median {st.median(gold) / 1000 if gold else 0:.1f}k)"
          + (f", evenings from day 81 {st.mean(late) / 1000:.1f}k (median bot {st.median(late) / 1000:.1f}k)" if late else ""))
    print(f"sieges held {pct(sw, sf)} of {sf} ({sf / len(rows):.1f} a bot) | "
          + " ".join(f"t{t} {pct(v[0], v[1])} of {v[1]}" for t, v in sorted(held.items()))
          + f" | tier at day 100 {st.mean(t100) if t100 else 0:.2f} | Purge held {purge[0]} of {purge[1]}")
    print(f"expedition nights held {pct(ew, en)} of {en} | rival {pct(sum(r['wins'] for r in rv), sum(r['fights'] for r in rv))}"
          f" | crypt raids {pct(sum(c['won'] for c in cr), sum(c['raids'] for c in cr))}"
          f" | abbey opened in {len(abd)} of {len(rows)} (days {sorted(int(d) for d in abd)})")


def run(out, opts, pairs):
    seeds = []
    for i in range(0, len(pairs), 2):
        seeds += range(int(pairs[i]), int(pairs[i]) + int(pairs[i + 1]))
    os.makedirs(out, exist_ok=True)
    tmp = tempfile.mkdtemp(prefix="lotd-bots-")
    copy = os.path.join(tmp, "godot")
    shutil.copytree(ROOT, copy, ignore=shutil.ignore_patterns("*.import.tmp"))

    def one(seed):
        path = os.path.join(out, f"{seed}.json")
        if os.path.exists(path):
            return
        o = dict(opts, bots=1, seed=seed)
        p = subprocess.run(["timeout", "3000", os.environ.get("GODOT", "godot"), "--headless", "--path", copy,
                            "-s", "res://dev/bots.gd", "--", json.dumps(o)], capture_output=True, text=True)
        line = next((ln for ln in p.stdout.splitlines() if ln.startswith("BOTS ")), None)
        if line:
            open(path + ".tmp", "w").write(line[5:])
            os.replace(path + ".tmp", path)   # whole or not there: a stopped run resumes
            g = next((ln for ln in p.stdout.splitlines() if ln.startswith("GSRC ")), None)
            if g:
                open(os.path.join(out, f"{seed}.gsrc"), "w").write(g[5:])
            r = next((ln for ln in p.stdout.splitlines() if ln.startswith("RLOG ")), None)
            if r:
                open(os.path.join(out, f"{seed}.rlog"), "w").write(r[5:])
            n = next((ln for ln in p.stdout.splitlines() if ln.startswith("NIGHTS ")), None)
            if n:
                open(os.path.join(out, f"{seed}.nights"), "w").write(n[7:])
            v = next((ln for ln in p.stdout.splitlines() if ln.startswith("SAVES ")), None)
            if v:
                open(os.path.join(out, f"{seed}.saves"), "w").write(v[6:])
        else:
            open(os.path.join(out, f"{seed}.err"), "w").write(p.stdout[-4000:] + p.stderr[-4000:])

    with ThreadPoolExecutor(int(os.environ.get("J", os.cpu_count() or 4))) as ex:
        list(ex.map(one, seeds))
    shutil.rmtree(tmp, ignore_errors=True)
    summary(out)


if __name__ == "__main__":
    a = sys.argv[1:]
    if a and a[0] == "--sum":
        for o in a[1:]:
            summary(o)
    elif len(a) >= 4:
        run(a[0], json.loads(a[1]), a[2:])
    else:
        print(__doc__)
