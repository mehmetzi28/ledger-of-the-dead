"""The bodies as they were drawn, at a man's proportions (no squat), for the film."""
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE + '/../blender')
import bodies
from mathutils import Vector
def man(bone,p):   # hands and head a touch larger than life still read well from afar
    x,y,z=p; n=bone.partition('.')[0]
    if n=='head': return Vector((x*1.1,y*1.1,1.66+(z-1.66)*1.08))
    return Vector((x*1.04,y*1.04,z))
bodies.squat=man; bodies.shape[0]=man
import people,clips,tale,bosses
for m in (people,clips,tale,bosses):
    if hasattr(m,'squat'): m.squat=man
OUT = os.environ.get('FILM', HERE + '/../../../build/film') + '/man'; os.makedirs(OUT, exist_ok=True)
if __name__ == '__main__':
    want = sys.argv[1:] or 'necromancer skeleton_warrior skeleton_minion skeleton_guard acolyte clips tale_clips crypt_warden bishop pale_sovereign ember_knight'.split()
    for f in bodies.ALL+bosses.ALL+clips.ALL+tale.ALL+people.ALL:
        if f.__name__ in want:
            try: f(OUT); print('ok',f.__name__,flush=True)
            except Exception as e: print('BAD',f.__name__,repr(e)[:200],flush=True)
