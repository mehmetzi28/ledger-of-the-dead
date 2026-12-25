"""Pieces only the film needs: a bell without its frame, the beam it hangs from, and you with open or resting hands."""
import sys,math
from bodies_tall import OUT   # a man's proportions, and the way to our models' tools
from kit import *
import bodies
from night_cathedral import turned
_fist=bodies.hand; _sleeve=bodies.sleeve
def open_hand(x,c1,c2,k=1.0,spread=1.15,curl=.13,rest=False):
    """An open hand. Raised: the palm faces ahead, fingers apart. At rest: palm to the thigh, fingers together, half bent."""
    J=bodies.J; hx,hz=J['hand'][0],J['hand'][2]
    def P(a,b,c): return Vector((x*(hx+a),b,hz+c))   # along the arm, ahead (-) or behind, up toward the thumb
    pts=[P(-.02,0,.03),P(.03,-.004,.046),P(.095,-.004,.05),P(.1,-.004,-.05),P(.03,-.004,-.042),P(-.02,0,-.03)]
    vs=[(p.x,p.z) for p in pts]; vs=vs if x<0 else vs[::-1]
    prism(c1,vs,-.02,.02,None,.008,.002)
    for i,(z,L,a) in enumerate(((.040,.088,.16),(.014,.1,.05),(-.013,.093,-.07),(-.038,.072,-.2))):
        a*=spread; q=P(.09,-.002,z); o=[q]; ang=0
        for s in range(3):
            ang+=curl*(1.0 if not rest else 1.5); d=L/3*1.25; o.append(o[-1]+Vector((x*math.cos(a)*math.cos(ang)*d,-math.sin(ang)*d,math.sin(a)*d)))
        tube(c1 if i%2 else c2,o,[.0135*k,.0125*k,.011*k,.005*k],5)
    t=.7 if not rest else .3
    tube(c1,[P(.005,-.006,.036),P(.045,-.018,.036+.045*t+.012),P(.085,-.03,.036+.07*t+.01)],[.016*k,.0135*k,.006*k],5)
def shorter(f):
    def g(col,x,rows,*a,**k):
        if col in('robe','gold') and rows[0][0]>.5: rows=[(r[0],r[1],r[2]*(.72 if r[0]>.6 else .9),r[3]*.55) for r in rows]
        return _sleeve(col,x,rows,*a,**k)
    return g
def necro(name,left,right,sleeves=False):
    bodies.hand=lambda x,c1,c2,k=1.0:(left if x>0 else right)(x,c1,c2,k)
    bodies.sleeve=shorter(_sleeve) if sleeves else _sleeve
    b0=bodies.body; bodies.body=lambda n,*a,**k:b0(name,*a,**k)
    try: bodies.necromancer(OUT)
    finally: bodies.body=b0; bodies.hand=_fist; bodies.sleeve=_sleeve
rest=lambda x,c1,c2,k:open_hand(x,c1,c2,k,.35,.2,True)
necro('necromancer',_fist,rest)                 # the lantern in the left, the right at rest
necro('necromancer_free',rest,rest)
necro('necromancer_open',open_hand,open_hand,True)
def bell():
    reset(1803); M=T(0,0,0)
    prof=[(-1.95,.86),(-1.95,.98),(-1.78,.9),(-1.4,.68),(-.85,.56),(-.5,.5),(-.3,.34),(-.22,.1)]
    turned("verdigris",prof,28,M,.004); turned("void",[(-1.94,.88),(-1.9,.86),(-1.88,.1)],28,M)
    for z,r in((-1.62,.82),(-1.52,.765),(-.7,.55)): turned("gold",[(z-.025,r),(z,r+.025),(z+.025,r-.005)],28,M)
    box("beam",1.5,.3,.3,T(0,0,-.13),.03,.006)       # the headstock turns with the bell
    for x in(-1,1): tube("iron",[(x*.75,0,.02),(x*.95,0,.02)],.055,8); box("iron",.1,.34,.36,T(x*.34,0,-.16),.01)
    for x in(-1,1): box("iron",.09,.12,.34,T(x*.17,0,-.36),.01)
    finish('film_bell',OUT+'/film_bell.glb',moss=.1,grime=.3,seed=3)
    reset(1804); tube("iron",[(0,0,.1),(0,0,-1.62)],.05,8); ball("iron",.17,T(0,0,-1.7),2)
    finish('film_clapper',OUT+'/film_clapper.glb',seed=4)
    reset(1805)                                          # what stays still: two beams across the tower and the irons the bell turns in
    for x in(-1,1):
        box("iron",.13,.2,1.25,T(x*1.0,0,-.12),.01); box("iron",.17,.34,.3,T(x*1.0,0,-.13),.02); box("beam",.5,15,.55,T(x*1.0,0,1.05),.04,.02)
    finish('film_bellframe',OUT+'/film_bellframe.glb',seed=5)
bell(); print('MADE EXTRA')
