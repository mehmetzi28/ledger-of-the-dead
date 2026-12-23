#!/usr/bin/env python3
"""Keeps the block of preload consts at the top of every rules file (godot/game/*.gd).

    python3 godot/dev/preloads.py            # writes the blocks: run it after naming a rules class in a file that did not
    python3 godot/dev/preloads.py --check    # changes nothing; exit code 1 if a block is out of date (CI)

Why the blocks are there: when a script names another one by its global class (J.t, L_GameData.S), the engine's compiler
goes back to the disk to ask what kind of file that is, at EVERY mention. The rules hold about 98,000 mentions, which was
most of the wait behind the title on Windows. A const of the same name is looked up once per file, and the code below it
stays as it was.
"""
import re, sys
from pathlib import Path

GAME = Path(__file__).resolve().parent.parent / "game"
OPEN = '# The rules files used below, each looked up once (dev/preloads.py writes this block and says why).\n@warning_ignore_start("shadowed_global_identifier")\n'
CLOSE = '@warning_ignore_restore("shadowed_global_identifier")\n'
BLOCK = re.compile(re.escape(OPEN) + r"(?:const .*\n)*" + re.escape(CLOSE))
NAME = re.compile(r"^class_name (\w+)", re.M)
NOT_CODE = re.compile(r'"(?:[^"\\\n]|\\.)*"|#.*')


def with_block(text, home):
    """The file's text with its block as it should be. home: class -> file name."""
    text = BLOCK.sub("", text, count=1)
    own = NAME.search(text)
    named = set(re.findall(r"\b\w+\b", NOT_CODE.sub(lambda m: '""' if m[0][0] == '"' else "", text)))
    uses = sorted(c for c in home if c in named and not (own and c == own[1]))
    if not uses:
        return text
    block = OPEN + "".join(f'const {c} = preload("res://game/{home[c]}")\n' for c in uses) + CLOSE
    out, n = re.subn(r"^extends .*\n", lambda m: m[0] + block, text, count=1, flags=re.M)
    if not n:
        raise SystemExit("no extends line to put the block under")
    return out


def main():
    check = "--check" in sys.argv[1:]
    files = {p: p.read_text(encoding="utf-8") for p in sorted(GAME.glob("*.gd"))}
    home = {m[1]: p.name for p, t in files.items() if (m := NAME.search(t))}
    stale = {p: new for p, t in files.items() if (new := with_block(t, home)) != t}
    for p, new in stale.items():
        print(("out of date: " if check else "wrote ") + p.name)
        if not check:
            p.write_text(new, encoding="utf-8", newline="\n")
    print(f"{len(files)} rules files, {len(stale)} {'out of date' if check else 'changed'}")
    if check and stale:
        raise SystemExit("run: python3 godot/dev/preloads.py")


main()
