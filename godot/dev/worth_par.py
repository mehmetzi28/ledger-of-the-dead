#!/usr/bin/env python3
"""What every skill, upgrade, rune, item and stat build is worth, on every core (dev/worth.gd).

    python3 godot/dev/worth_par.py SAVE.json GATE GROUPS [TRIALS] [reach]     # GROUPS: skills,mods,gear,uniq,strikes,stats,builds,paths,runes,keeps

SAVE.json is one game (a fixture in tests/fixtures/saves, or a save bots.gd printed with "saveAt"). First finds how
much stronger foes must be for the plain hero to get through half of the gauntlet, then fights the same seeds with one
thing changed and prints how far each change moves it, best first. "reach" prints instead how much tougher (in %) foes
can be before that hero gets only half way: use it to compare strong choices, which all look alike near the end.
"""
import json, os, re, subprocess, sys
from concurrent.futures import ThreadPoolExecutor
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GODOT, J = os.environ.get("GODOT", "godot"), int(os.environ.get("J", os.cpu_count() or 4))
PATHS = json.load(open(ROOT + "/data/game_progression.json"))["PATHS"]
SK = [s for p in PATHS.values() for s in p["skills"]]
FULL = {s: 3 for s in SK}
STRIKER = ["edge", "gravepact", "frenzy", "curse", "mend", "bonearmor", "calcify", "sanguine", "soulwell"]   # one who Strikes between a few orders to the army


def groups(kind, tier):
    g = {}
    gear = {"weapon": f"{tier}-wa", "armor": f"{tier}-aa", "relic": f"{tier}-ta"}
    if kind == "skills":
        return {"only": {}}, {s: {"only": {s: 3}} for s in SK}
    if kind == "mods":
        return {"only": FULL, "clearmods": 1}, {f"{s}:{c}": {"mods": {s: c}} for s in SK for c in "ab"}
    if kind == "gear":
        for sl, ids in (("weapon", ["wb"]), ("armor", ["ab"]), ("relic", ["tb", "tc"])):
            for i in ids + [None]:
                g[i or "no " + sl] = {"equip": dict(gear, **{sl: i and f"{tier}-{i}"})}
        return {"equip": gear}, g
    if kind == "uniq":
        U = json.load(open(ROOT + "/data/game_data.json"))
        for p, l, o in (("u", U["UNIQ"], 0), ("w", U["TW_UNIQ"], 1)):
            for i, u in enumerate(l):
                g[f"{u['name']} [{u['flag']}]"] = {"equip": dict(gear, **{u["slot"]: p + str(i + o)})}
        return {"equip": gear}, g
    if kind == "strikes":   # the weapons of a hero who Strikes, over a full set with its Blade and its rule
                             # (with every skill learned a hero has something better to do on 9 turns of 10)
        U = json.load(open(ROOT + "/data/game_data.json"))
        base = {"equip": gear, "hand": "strike", "only": {s: 3 for s in STRIKER}, "stats": {"strength": .6, "will": .4}}
        for p, l, o in (("u", U["UNIQ"], 0), ("w", U["TW_UNIQ"], 1)):
            for i, u in enumerate(l):
                if u["slot"] == "weapon":
                    g[f"{u['name']} [{u['flag']}]"] = {"equip": dict(gear, weapon=p + str(i + o))}
        return base, dict(g, **{"no weapon": {"equip": dict(gear, weapon=None)}})
    if kind == "stats":
        st = ["strength", "constitution", "intelligence", "will"]
        for a in st:
            g[a] = {"stats": {a: 1}}
            for b in st[st.index(a) + 1:]:
                g[a + "+" + b] = {"stats": {a: .5, b: .5}}
        return {"stats": dict.fromkeys(st, .25)}, g
    if kind == "builds":   # each stat's hero in each weapon and armor
        for a in ["strength", "constitution", "intelligence", "will"]:
            for w in ("wa", "wb"):
                for b in ("aa", "ab"):
                    g[f"{a} {w} {b}"] = {"stats": {a: .7, "will": .3} if a != "will" else {a: 1}, "equip": dict(gear, weapon=f"{tier}-{w}", armor=f"{tier}-{b}")}
        return {"stats": dict.fromkeys(["strength", "constitution", "intelligence", "will"], .25), "equip": gear}, g
    if kind == "paths":
        return {"only": {}}, {p: {"only": {s: 3 for s in v["skills"]}, "path": p} for p, v in PATHS.items()}
    if kind == "keeps":   # each keepsake at its first and last strength, in place of the charm its wearer had
        keeps = re.findall(r'^\t"(kp_\w+)"', open(ROOT + "/game/game_keep.gd").read(), re.M)
        return {}, {f"{k} {n}": {"keep": [k, n]} for k in keeps for n in (1, 3)}
    if kind == "runes":
        R = json.load(open(ROOT + "/data/game_builds.json"))["RUNES"]
        return {"only": FULL, "runes": {}}, {k: {"runes": {r["sk"]: k}} for k, r in R.items()}
    raise SystemExit("no group " + kind)


def godot(o):
    p = subprocess.run(["timeout", "3000", GODOT, "--headless", "--path", ROOT, "-s", "res://dev/worth.gd", "--", json.dumps(o)], capture_output=True, text=True)
    out = [l[6:] for l in p.stdout.splitlines() if l.startswith("WORTH ")]
    if not out:
        sys.exit(p.stdout[-3000:] + p.stderr[-3000:])
    return out


def main(save, gate, kinds, trials=32, how=""):
    tier = min(5, int(gate))
    with ThreadPoolExecutor(J) as ex:
        def calib(k):
            base, vs = groups(k, tier)
            o = {"save": os.path.abspath(save), "gate": int(gate), "trials": int(trials), "base": base}
            o["k"] = float(re.search(r"k=([\d.]+)", godot(dict(o, trials=1))[0])[1])
            if how == "reach":
                o["reach"] = 1
                o["k"] = float(re.search(r"k=([\d.]+)", godot(dict(o, trials=2 * int(trials), variants={"base": {}}))[0])[1])
            return k, o, vs
        jobs = []
        for k, o, vs in list(ex.map(calib, kinds.split(","))):
            names = list(vs)
            jobs += [(k, o["k"], ex.submit(godot, dict(o, variants={n: vs[n] for n in names[i::J]}))) for i in range(min(J, len(names)))]
        res = {}
        for k, k0, f in jobs:
            res.setdefault((k, k0), []).extend(f.result())
    for (k, k0), lines in res.items():
        print(f"== {k}\n" + next((l for l in lines if l.startswith("base")), f"base k={k0:.2f}"))
        rows = [l for l in lines if not l.startswith("base")]
        for l in sorted(rows, key=lambda l: -float(l.rsplit("d=", 1)[1])):
            print("  " + l)


main(*sys.argv[1:])
