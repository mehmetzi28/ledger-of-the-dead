#!/usr/bin/env python3
"""A function profiler for the game's GDScript (Godot has none from the command line).

    python3 godot/dev/profile.py [script.gd] [stdin file] [-- user args]
    python3 godot/dev/profile.py                       # split.gd on dev/scripts/compare-cmds.jsonl

Copies godot/ to a temporary folder, wraps every top-level static function of game/*.gd so it counts its calls and
its time (total, and self: without the wrapped functions it called), runs the script there headless, and prints the
top functions. Lambdas are not wrapped: their time counts toward the function that runs them. The wrapping costs
about a microsecond a call, so tiny hot functions look heavier than they are.
"""
import os, re, shutil, subprocess, sys, tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))   # godot/
args = sys.argv[1:]
user = []
if '--' in args:
    i = args.index('--'); user = args[i + 1:]; args = args[:i]
script = args[0] if args else 'res://dev/split.gd'
stdin = args[1] if len(args) > 1 else os.path.join(ROOT, 'dev', 'scripts', 'compare-cmds.jsonl')
top = int(os.environ.get('PROF_TOP', '45'))

tmp = tempfile.mkdtemp(prefix='lotd-prof-')
dst = os.path.join(tmp, 'godot')
shutil.copytree(ROOT, dst, ignore=shutil.ignore_patterns('.godot'))
if os.path.isdir(os.path.join(ROOT, '.godot')):
    shutil.copytree(os.path.join(ROOT, '.godot'), os.path.join(dst, '.godot'))

open(os.path.join(dst, 'game', 'zz_prof.gd'), 'w').write('''class_name Z_Prof
extends RefCounted
static var tot := {}
static var own := {}
static var calls := {}
static var stack: Array[int] = []   # the time each open call spent in wrapped callees
static func enter() -> int:
	stack.append(0)
	return Time.get_ticks_usec()
static func leave(name: String, t0: int) -> void:
	var dt := Time.get_ticks_usec() - t0
	var inner: int = stack.pop_back()
	if not stack.is_empty(): stack[-1] += dt
	tot[name] = tot.get(name, 0) + dt
	own[name] = own.get(name, 0) + dt - inner
	calls[name] = calls.get(name, 0) + 1
static func dump(n: int) -> void:
	var ks := own.keys()
	ks.sort_custom(func(a, b): return own[a] > own[b])
	printerr("PROF %-46s %9s %9s %8s" % ["function (self time first)", "self ms", "total ms", "calls"])
	for k in ks.slice(0, n):
		printerr("PROF %-46s %9.1f %9.1f %8d" % [k, own[k] / 1000.0, tot[k] / 1000.0, calls[k]])
''')

FUNC = re.compile(r'^static func ([A-Za-z_][A-Za-z0-9_]*)\((.*?)\)(\s*->\s*[A-Za-z]+)?\s*:\s*$')
for fn in sorted(os.listdir(os.path.join(dst, 'game'))):
    if not fn.endswith('.gd') or fn in ('j.gd', 'zz_prof.gd', 'rules_order.gd'):
        continue
    p = os.path.join(dst, 'game', fn)
    lines = open(p).read().split('\n')
    out = []
    stem = fn[:-3]
    for ln in lines:
        m = FUNC.match(ln)
        if not m:
            out.append(ln); continue
        name, params, ret = m.group(1), m.group(2), m.group(3) or ''
        names = [q.split('=')[0].split(':')[0].strip() for q in params.split(',') if q.strip()]
        void = '-> void' in ret
        out.append('static func %s(%s)%s:' % (name, params, ret))
        out.append('\tvar __t := Z_Prof.enter()')
        call = '%s__praw(%s)' % (name, ', '.join(names))
        if void:
            out.append('\t' + call)
            out.append('\tZ_Prof.leave("%s.%s", __t)' % (stem, name))
        else:
            out.append('\tvar __r = ' + call)
            out.append('\tZ_Prof.leave("%s.%s", __t)' % (stem, name))
            out.append('\treturn __r')
        out.append('')
        out.append('static func %s__praw(%s)%s:' % (name, params, ret))
    open(p, 'w').write('\n'.join(out))

# the runner prints the profile when it quits
runner = os.path.join(dst, script.replace('res://', ''))
s = open(runner).read()
s = re.sub(r'^(\s*)quit\((.*?)\)', lambda m: m.group(1) + 'Z_Prof.dump(%d)\n' % top + m.group(1) + 'quit(' + m.group(2) + ')', s, flags=re.M)
open(runner, 'w').write(s)

godot = os.environ.get('GODOT', 'godot')
subprocess.run([godot, '--headless', '--path', dst, '--import'], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=900)
with open(stdin) if stdin and os.path.exists(stdin) else open(os.devnull) as f:
    r = subprocess.run([godot, '--headless', '--path', dst, '-s', script, '--'] + user, stdin=f, capture_output=True, text=True, timeout=3600)
for line in (r.stderr + r.stdout).split('\n'):
    if line.startswith('PROF') or 'SCRIPT ERROR' in line or 'Parse Error' in line:
        print(line)
shutil.rmtree(tmp, ignore_errors=True)
