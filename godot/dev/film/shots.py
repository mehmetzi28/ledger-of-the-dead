"""The trailer's 19 shots: each builds its own set, light and camera. See docs/design/21-showing.md."""
import sys
import stage
from stage import *
WARM=(1,.46,.16); COLD=(.55,.75,1); STEEL=(.62,.74,.9)
SHOTS={}
def shot(sec,step=2,spp=4):
    def d(f): SHOTS[f.__name__]=(f,int(round(sec*24)),step,spp); return f
    return d
def stagemat(kind,**k): return stage._mat(kind,**k)
def fiery():
    v=S().view_settings; v.look='None'; v.view_transform='Filmic'; 
    for q in('Filmic - Very High Contrast','Very High Contrast','High Contrast'):
        try: v.look=q; break
        except TypeError: pass
    print('LOOK',v.look)
def slab(at,size,col=(.02,.02,.022),rough=.8,yaw=0):
    bpy.ops.mesh.primitive_cube_add(size=1,location=at,rotation=(0,0,math.radians(yaw))); o=bpy.context.object; o.scale=size; m=bpy.data.materials.new('slab'); m.use_nodes=True; p=m.node_tree.nodes['Principled BSDF']; p.inputs['Base Color'].default_value=(*col,1); p.inputs['Roughness'].default_value=rough
    n=m.node_tree; nz=n.nodes.new('ShaderNodeTexNoise'); nz.inputs['Scale'].default_value=1.3; nz.inputs['Detail'].default_value=9; g=n.nodes.new('ShaderNodeNewGeometry'); n.links.new(g.outputs['Position'],nz.inputs['Vector']); b=n.nodes.new('ShaderNodeBump'); b.inputs['Strength'].default_value=.7; b.inputs['Distance'].default_value=.1; n.links.new(nz.outputs[0],b.inputs['Height']); n.links.new(b.outputs[0],p.inputs['Normal']); o.data.materials.append(m); return o
def glowplane(at,w,h,col,power,yaw=0,cam_only=True):
    bpy.ops.mesh.primitive_plane_add(size=1,location=at,rotation=(math.radians(90),0,math.radians(yaw))); o=bpy.context.object; o.scale=(w,h,1); m=bpy.data.materials.new('gp'); m.use_nodes=True; p=m.node_tree.nodes['Principled BSDF']; p.inputs['Base Color'].default_value=(0,0,0,1); p.inputs['Emission Color'].default_value=(*col,1); p.inputs['Emission Strength'].default_value=power; o.data.materials.append(m); return o
def flames(at,w,h,n,yaw=0,power=14,seed=0,scale=1.0,speed=1.0,base=.0):
    """A sheet of fire: burning noise that climbs and thins out upward."""
    bpy.ops.mesh.primitive_plane_add(size=1,location=(at[0],at[1],at[2]+h/2),rotation=(math.radians(90),0,math.radians(yaw))); o=bpy.context.object; o.scale=(w,h,1)
    m=bpy.data.materials.new('fire'); m.use_nodes=True; nt=m.node_tree; nt.nodes.clear(); L=nt.links; N=nt.nodes.new
    tc=N('ShaderNodeTexCoord'); mp=N('ShaderNodeMapping'); mp.inputs['Scale'].default_value=(w*.55*scale,h*.2*scale,1); L.new(tc.outputs['Generated'],mp.inputs[0])
    lo=mp.inputs['Location']; lo.default_value=(seed*3.7,0,seed); lo.keyframe_insert('default_value',frame=1); lo.default_value=(seed*3.7,-n/24*1.5*speed*scale,seed+n/24*.35); lo.keyframe_insert('default_value',frame=n)
    a=N('ShaderNodeTexNoise'); a.inputs['Scale'].default_value=1.6; a.inputs['Detail'].default_value=6; a.inputs['Roughness'].default_value=.55; a.inputs['Distortion'].default_value=1.1; L.new(mp.outputs[0],a.inputs['Vector'])
    sx=N('ShaderNodeSeparateXYZ'); L.new(tc.outputs['Generated'],sx.inputs[0])
    mr=N('ShaderNodeMapRange'); mr.inputs['From Min'].default_value=0; mr.inputs['From Max'].default_value=1; mr.inputs['To Min'].default_value=.36+base; mr.inputs['To Max'].default_value=-.42; L.new(sx.outputs['Y'],mr.inputs[0])
    ad=N('ShaderNodeMath'); ad.operation='ADD'; L.new(a.outputs[0],ad.inputs[0]); L.new(mr.outputs[0],ad.inputs[1])
    cr=N('ShaderNodeValToRGB'); e=cr.color_ramp.elements; e[0].position=.45; e[0].color=(0,0,0,1); e[1].position=1.0; e[1].color=(1,.62,.22,1); x=e.new(.6); x.color=(.32,.04,.002,1); x=e.new(.78); x.color=(1,.27,.03,1); L.new(ad.outputs[0],cr.inputs[0])
    em=N('ShaderNodeEmission'); em.inputs[1].default_value=power; L.new(cr.outputs[0],em.inputs[0]); tr=N('ShaderNodeBsdfTransparent'); ads=N('ShaderNodeAddShader'); L.new(em.outputs[0],ads.inputs[0]); L.new(tr.outputs[0],ads.inputs[1]); out=N('ShaderNodeOutputMaterial'); L.new(ads.outputs[0],out.inputs[0]); o.data.materials.append(m); linear(nt); m.cycles.emission_sampling='NONE'; return o
def squad(name,clip,K,n,**k):
    """K bodies in different moments of a clip, to be stood in crowds."""
    t0s=k.pop('t0s',None); arm=k.pop('arm',None); out=[]
    for i in range(K):
        have=set(bpy.data.objects); r=actor(name,clip,t0=(t0s[i] if t0s else i*.37),**k); arm and hold(r,'handslot.r',arm,(0,0,0),s=1.0); c=bpy.data.collections.new('sq')
        for o in set(bpy.data.objects)-have:
            for u in list(o.users_collection): u.objects.unlink(o)
            c.objects.link(o)
        out.append(c)
    return out
def stand(c,at,yaw=0,s=1):
    e=bpy.data.objects.new('i',None); e.instance_type='COLLECTION'; e.instance_collection=c; S().collection.objects.link(e); e.location=at; e.rotation_euler=(0,0,math.radians(yaw)); e.scale=(s,)*3; return e
def pole(pts,parent=None):
    cu=bpy.data.curves.new('pole','CURVE'); cu.dimensions='3D'; cu.bevel_depth=.028; sp=cu.splines.new('BEZIER'); sp.bezier_points.add(len(pts)-1)
    for q,b in zip(pts,sp.bezier_points): b.co=q; b.handle_left_type=b.handle_right_type='AUTO'
    o=bpy.data.objects.new('pole',cu); S().collection.objects.link(o); o.data.materials.append(slab((0,0,-50),(1,1,1),(.03,.02,.015)).data.materials[0]); o.parent=parent; return o
def necro(clip,at,yaw,lantern=True,n=100,power=20,reach_to=(.62,-.62,1.75),**k):
    """You, with the lantern held out ahead and hanging upright from the hand."""
    a=actor('necromancer' if lantern else 'necromancer_free',clip,at,yaw,sat=.3,val=.5,glow=dict(col=WARM,power=.6),**k); a['lamp']=(power if lantern else 0); a['n']=n
    if lantern:
        reach(a,'l',reach_to); E,H=raise_arm(a,'r',(-.55,-.02,.7),(-.47,-.25,0))   # the other arm hangs at the side
        if clip=='walk':
            for f in range(1,n+3,3): d=.13*math.sin(f/24*math.tau*.5); E.location.y=-.02+d; H.location.y=-.2+d*1.7; E.keyframe_insert('location',frame=f); H.keyframe_insert('location',frame=f)
    return a
def lamp(a,cold=False):
    """The lantern itself, set once the body's way is keyed."""
    n,power=a['n'],a['lamp']; e=put('hand_lantern',s=.62,glow=dict(col=WARM,power=30)); l=light('POINT',(0,0,0),power,WARM,.05)
    bpy.ops.mesh.primitive_uv_sphere_add(radius=.085,segments=16,ring_count=8); g=bpy.context.object; g.data.materials.append(stage._mat('glow',col=(1,.36,.07),power=16)); g.visible_shadow=False; g.visible_diffuse=False; g.scale=(1,1,1.4); g.parent=l; stage._mats.clear()
    for f in range(1,n+2,2):
        S().frame_set(f); bpy.context.view_layer.update(); A=arm_of(a); p=(A.matrix_world@A.pose.bones['handslot.l'].head); sw=noise.noise(Vector((f*.05,2,0)))
        e.location=p; e.rotation_euler=(sw*.12,noise.noise(Vector((f*.05,7,0)))*.12,.4); e.keyframe_insert('location',frame=f); e.keyframe_insert('rotation_euler',frame=f)
        l.location=p+Vector((0,0,-.27)); l.keyframe_insert('location',frame=f); l.data.energy=power*(1+.25*noise.noise(Vector((f*.13,3,0)))+.12*noise.noise(Vector((f*.4,3,3)))); l.data.keyframe_insert('energy',frame=f)
    return l
def lamp_follow(h,n,power,step=2,seed=3):
    l=light('POINT',(0,0,0),power,WARM,.05)
    for f in range(1,n+2,step):
        S().frame_set(f); m=h.matrix_world@Vector((0,0,-.33)); l.location=m+Vector((0,0,-.02)); l.keyframe_insert('location',frame=f)
        l.data.energy=power*(1+.25*noise.noise(Vector((f*.13,seed,0)))+.12*noise.noise(Vector((f*.4,seed,3)))); l.data.keyframe_insert('energy',frame=f)
    return l
GR=['lancet','ring_cross','grave_angel','mourner','obelisk']
def look(**k): stage.LOOK.clear(); stage.LOOK.update(dict(rough=.75,bump=.35,scale=9.0,sat=.35,val=.75,wet=0.0),**k)

@shot(6.5)
def s01_plain(n):
    look(wet=.2,val=.4); sky((.05,.075,.1),.3)
    water(900,rough=.05,wave=.25,scale=.5,frames=n,dist=.1)
    fog(.0075,(.75,.85,1),.6,(400,260,60),(0,60,0))
    for x,y,z,s,t in((0,118,-9,(3.2,3.2,3.2),4),(-13,125,-6,(2.4,2.4,2.2),-5),(12,130,-14,(3,3,3.2),7)): put('crypt',(x,y,z),yaw=12,s=s,tilt=(0,t))
    for i in range(7): put('pier',(-22+i*7+(i%2)*2,96+(i*13)%17,-3-(i*7)%5),yaw=i*20,s=(2,2,3),tilt=((i*5)%9-4,(i*7)%11-5))
    light('AREA',(10,290,62),620000,COLD,90,to=(0,60,0),sy=40)
    b=put('boat',(-7,38,.0),yaw=168); a=necro('idle_staff',(-7.0,38,.18),170,n=n,power=60,reach_to=(1.1,-.1,1.72))
    move(b,[(1,(-7,36,0)),(n,(-6.2,41,0))]); move(a,[(1,(-7,36,.18)),(n,(-6.2,41,.18))]); lamp(a)
    cam([(1,(0,0,2.2),(0,60,7.5)),(n,(0,5,2.2),(0,60,7.5))],lens=40,fstop=22,focus=60)
@shot(8.0)
def s02_nave(n):
    look(wet=.2); sky((.012,.018,.026),.3)
    water(120,(0,0,.12),rough=.03,wave=.22,scale=1.5,frames=n,ripples=((0,-.6,.35,.55,.5),))
    for i in range(9):
        y=-14+i*5.0
        for x in(-1,1):
            put('pier',(x*4.4,y,-.1),yaw=90*(i%2),s=(1.15,1.15,3.6)); put('cath_wall',(x*8.2,y,-.1),yaw=-90*x,s=(1.25,1.25,2.9)); put('cath_wall',(x*8.2,y+2.5,3),yaw=-90*x,s=(1.25,1.25,2.6))
    for x in(-9,9): slab((x,27.4,9),(9.2,1,22))
    slab((0,8,15.2),(22,60,1)); slab((0,27.4,15.4),(12,1,3.0)); slab((0,27.4,.5),(12,1,2.8))
    put('great_window',(0,27,1.2),s=(2.75,2.7,2.75),glow=dict(col=(.5,.72,1),power=7))
    light('AREA',(0,29.5,8.5),9000,COLD,6,to=(0,-4,0),sy=10)
    fog(.026,(.75,.85,1),.72,(26,64,18),(0,6,.1))
    a=necro('walk',(0,-.8,.1),180,n=n,power=60,speed=.5,reach_to=(.95,-.55,1.75)); move(a,[(1,(0,-.8,.1)),(n,(0,1.9,.1))]); lamp(a)
    cam([(1,(.0,-9.2,.62),(0,8,3.3)),(n,(0,-6.6,.62),(0,8,3.3))],lens=30,fstop=2.8,focus=9)
@shot(7.5)
def s03_graves(n):
    look(val=.4); sky((.2,.16,.13),.10)
    R=random.Random(4); hill=lambda x,y,z: z*.6+1.6*math.sin(x*.035+1)*math.sin(y*.03)+7*max(0,min(1,(y-90)/90))**1.5
    ground(260,200,.5,.12,(0,100,0),(.03,.028,.026),f=hill)
    for i in range(520):
        y=9+R.random()**1.25*170; x=R.uniform(-1,1)*(6+y*.62)
        if abs(x)<1.9+y*.02 and y<130: continue
        put(R.choice(['lancet','ring_cross','ring_cross','lancet','mourner']),(x,y,hill(x,y,0)-.15),yaw=R.uniform(-25,25)+180,s=R.uniform(.8,1.5),tilt=(R.uniform(-9,9),R.uniform(-9,9)))
    light('AREA',(0,300,34),2000000,(1,.68,.42),130,to=(0,60,0),sy=26); fog(.0075,(.95,.85,.75),.65,(420,260,34),(0,85,-3))
    a=necro('walk',(0,15,hill(0,15,0)-.05),180,n=n,power=45,speed=.6,reach_to=(.95,-.5,1.75)); move(a,[(1,(0,12.5,hill(0,12.5,0)-.05)),(n,(0,16.5,hill(0,16.5,0)-.05))]); lamp(a)
    z=hill(0,13,0); cam([(1,(0,-3.0,z+2.0),(0,60,z+4.6)),(n,(0,-1.0,z+4.3),(0,60,z+.4))],lens=36,fstop=5.6,focus=lambda f:15.5+f*.012)
@shot(7.5)
def s04_book(n):
    """The page, close: old names in ink, and rain that has turned round and climbs from it."""
    look(val=.55,sat=.4); sky((.02,.03,.045),.25)
    for side in(-1,1):
        vs=[];fs=[];uv=[]; X,Y=48,30
        for j in range(Y+1):
            for i in range(X+1):
                u=i/X; x=side*(.004+u*.36); z=.055*math.exp(-((u-.22)/.24)**2)*1.0-.03*u+.012*math.sin(u*5+side)-(.05*math.exp(-u*14)); vs.append((x,(j/Y-.5)*.92,z+.004*noise.noise(Vector((u*4,j*.2,side)))))
        for j in range(Y):
            for i in range(X): a=j*(X+1)+i; q=(a,a+1,a+X+2,a+X+1); fs.append(q if side>0 else q[::-1])
        me=bpy.data.meshes.new('page'); me.from_pydata(vs,[],fs); ul=me.uv_layers.new()
        for lp in me.loops: i=lp.vertex_index%(X+1); j=lp.vertex_index//(X+1); ul.data[lp.index].uv=((i/X if side>0 else 1-i/X),j/Y)
        o=bpy.data.objects.new('page',me); S().collection.objects.link(o)
        for q in me.polygons:q.use_smooth=True
        m=bpy.data.materials.new('page'); m.use_nodes=True; N=m.node_tree; p=N.nodes['Principled BSDF']; t=N.nodes.new('ShaderNodeTexImage'); t.image=bpy.data.images.load(OUT+'/page_%s.png'%('r' if side>0 else 'l')); t.extension='EXTEND'; N.links.new(t.outputs[0],p.inputs['Base Color']); p.inputs['Roughness'].default_value=.62
        nz=N.nodes.new('ShaderNodeTexNoise'); nz.inputs['Scale'].default_value=60; nz.inputs['Detail'].default_value=8; b=N.nodes.new('ShaderNodeBump'); b.inputs['Strength'].default_value=.35; b.inputs['Distance'].default_value=.004; N.links.new(nz.outputs[0],b.inputs['Height']); N.links.new(b.outputs[0],p.inputs['Normal']); me.materials.append(m)
        slab((side*.19,0,-.06),(.375,.95,.06),(.25,.2,.13),.8)
    R=random.Random(2); m=bpy.data.materials.new('drop'); m.use_nodes=True; p=m.node_tree.nodes['Principled BSDF']; p.inputs['Base Color'].default_value=(.02,.03,.04,1); p.inputs['Roughness'].default_value=.02; p.inputs['Specular IOR Level'].default_value=1
    for i in range(170):
        bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=3,radius=R.uniform(.0012,.0042)); o=bpy.context.object; o.data.materials.append(m); o.scale=(1,1,R.uniform(1.1,1.5))
        for q in o.data.polygons:q.use_smooth=True
        x,y,z=R.uniform(-.34,.34),R.uniform(-.5,.4),R.uniform(-.25,.28); v=R.uniform(.03,.07); move(o,[(1,(x,y,z)),(n,(x,y,z+v*n/24))])
    light('AREA',(-.5,1.3,.55),20,COLD,.5,to=(0,0,0)); l=light('AREA',(.75,-.1,.22),1.6,WARM,.08,to=(0,0,0)); flicker(l,1.6,1,n); fog(.10,(.8,.88,1),.6,(3,4,1.2),(0,0,-.3))
    cam([(1,(.17,-.62,.30),(.10,.02,.02)),(n,(.06,-.46,.25),(.05,.10,.02))],lens=55,fstop=2.2,focus=(.09,-.02,.03))
@shot(7.5)
def s05_hand(n):
    """The ground opens: they climb out against the light."""
    look(val=.5,sat=.25); sky((.03,.04,.05),.15); R=random.Random(12); B=dict(col=(.4,.8,1),power=.6)
    ground(70,220,.16,.8,(0,28,0),(.035,.03,.026),res_noise=14); L=clip_of('climb_out_bones').frame_range[1]
    def riser(at,yaw,go):
        a=actor('skeleton_minion','climb_out_bones',at,yaw,val=.5,sat=.25,glow=B); st=arm_of(a).animation_data.nla_tracks[0].strips[0]; st.repeat=1; st.scale=n*.72/L; st.frame_start_ui=go
    riser((.1,1.0,-.02),14,4)
    for i in range(34):
        y=4+R.random()**1.2*26; x=R.uniform(-1,1)*(1.4+y*.5); riser((x,y,-.05),R.uniform(-50,50),R.uniform(-60,95))
    light('AREA',(.6,60,9),60000,(1,.70,.44),26,to=(0,0,.4),sy=7); fog(.03,(.95,.88,.8),.65,(70,54,11),(0,19,-.6))
    motes(200,((-1.2,-.4,.0),(1.4,2.4,.15)),.007,power=0,vel=(0,0,.3),frames=n,wander=.4)
    for i in range(14): put(['lancet','ring_cross'][i%2],(-16+i*2.5,15+(i*7)%13,-.1),s=1.1,yaw=170+i*4,tilt=(0,(i*5)%11-5))
    cam([(1,(.5,-3.6,.30),(.1,4,.95)),(n,(.1,-4.4,.42),(.1,4,1.35))],lens=36,fstop=2.0,focus=(.1,1,.6),shake=.012)
@shot(7.5)
def s06_ranks(n):
    look(val=.5,sat=.25); sky((.05,.07,.09),.3); water(300,rough=.05,wave=.3,scale=.9,frames=n,dist=.05)
    sq=squad('skeleton_warrior','idle_bones',2,n,val=.5,sat=.25,glow=dict(col=(.4,.8,1),power=2))+squad('skeleton_minion','idle_bones',2,n,val=.5,sat=.25,glow=dict(col=(.4,.8,1),power=1.5))+squad('skeleton_guard','idle_bones',3,n,val=.5,sat=.25,glow=dict(col=(.4,.8,1),power=2)); R=random.Random(1)
    for j in range(22):
        for i in range(-13,14):
            if j<1 and abs(i)<2: continue
            stand(R.choice(sq),(i*1.5+R.uniform(-.1,.1)+(.75 if j%2 else 0),4+j*2.2,-.12),R.uniform(-4,4),R.uniform(.96,1.06))
    light('AREA',(0,125,24),340000,COLD,70,to=(0,20,0),sy=18); fog(.016,(.8,.88,1),.65,(160,110,22),(0,35,0))
    a=necro('idle_staff',(0,.6,-.05),0,n=n,power=7,reach_to=(.7,-.5,1.35)); lamp(a)
    cam([(1,(-1.9,-5.2,1.3),(.1,10,1.75)),(n,(1.4,-3.7,1.45),(.1,10,1.75))],lens=38,fstop=2.8,focus=5)
@shot(7.5)
def s07_gate(n):
    look(val=.55); sky((.02,.028,.04),.35); water(160,(0,0,.02),rough=.05,wave=.2,scale=1.2,frames=n)
    for sx in(-1,1):
        h=bpy.data.objects.new('leaf',None); S().collection.objects.link(h)
        for iz in range(9):
            for ix in range(2):
                e=put('room_wall_skulls' if (iz+ix)%3==0 else 'room_wall',(sx*(2.25+ix*4.5),0,iz*4.4),s=(1.13,1.0,1.12)); e.parent=h
        o=slab((0,0,0),(9.0,.8,40)); o.parent=h; o.location=(sx*4.5,.6,20)
        for f in range(1,n+1,2): 
            k=max(0,f-20)/(n-20); h.location=(sx*(.03+3.4*k**1.8)+.012*noise.noise(Vector((f*.9,sx,0))),40,0); h.keyframe_insert('location',frame=f)
        slab((sx*16.5,39,20),(15,2,44)); 
        for i in range(6): put('pier_saint',(sx*10.6,33-i*8,-.2),yaw=-90*sx,s=(1.6,1.6,4.8))
        slab((sx*17,12,20),(9,60,44))
    slab((0,40.5,42),(40,5,10))
    light('AREA',(0,62,17),75000,(1,.62,.32),24,to=(0,0,3),sy=36); light('AREA',(0,14,44),42000,COLD,16,to=(0,36,6),sy=8)
    fog(.010,(.95,.88,.8),.7,(34,100,46),(0,18,0))
    a=necro('idle_staff',(0,12,0),180,lantern=False,n=n); move(a,[(1,(0,12,0)),(n,(0,12,0))])
    cam([(1,(0,-10,1.5),(0,40,11.6)),(n,(0,-7.0,1.5),(0,40,12.0))],lens=27,fstop=8,focus=22)
@shot(3.75)
def s08_stair(n):
    look(val=.5); sky((.02,.03,.04),.3)
    N=28; rise=.21; r=3.9
    for i in range(0,330):
        a=i/N*2*math.pi; slab((math.cos(a)*(r+.75),math.sin(a)*(r+.75),-i*rise-.12),(1.7,.93,.24),(.075,.075,.078),yaw=math.degrees(a)) 
    bpy.ops.mesh.primitive_cylinder_add(radius=5.4,depth=90,location=(0,0,-34),vertices=64,end_fill_type='NOTHING'); o=bpy.context.object; o.data.materials.append(slab((0,0,-199),(1,1,1),(.06,.06,.062)).data.materials[0])
    a=necro('walk',(0,0,0),0,n=n,power=700,reach_to=(.5,-.9,1.45))
    for f in range(1,n+2,2):
        k=9+(f/24)*2.2; t=k/N*2*math.pi; a.location=(math.cos(t)*(r+.35),math.sin(t)*(r+.35),-k*rise+.05); a.rotation_euler=(0,0,t+math.pi); a.keyframe_insert('location',frame=f); a.keyframe_insert('rotation_euler',frame=f)
    linear(a); lamp(a)
    for i in range(8): light('POINT',(0,0,-1-i*5.5),70,COLD,.6)
    light('POINT',(0,0,-60),16000,COLD,2); light('AREA',(0,0,16),2400,COLD,3,to=(0,0,0)); fog(.006,(.8,.88,1),.3,(10.6,10.6,86),(0,0,-74))
    c=cam([(1,(.2,0,8.5),(0,0,-30)),(n,(.2,0,5.5),(0,0,-30))],lens=19,fstop=11,focus=14)
    for f in range(1,n+1): c.rotation_euler=(0,0,(9+(f/24)*2.2)/N*2*math.pi+math.pi+.25-.004*f); c.keyframe_insert('rotation_euler',frame=f)
@shot(3.75)
def s09_warden(n):
    look(val=.45,wet=.25); sky((.008,.012,.016),.3); water(200,(0,0,.03),rough=.04,wave=.18,scale=1.5,frames=n)
    for i in range(26):
        y=-6+i*4.0
        for x in(-1,1): put('room_wall',(x*2.6,y,-.1),yaw=-90*x,s=(1,1,1.05)); 
        if i%2: put('pier',(-2.3,y+2,-.1),s=(.6,.6,1.05)); put('pier',(2.3,y+2,-.1),s=(.6,.6,1.05))
        slab((0,y,4.35),(6,4,.5))
        if i%3==1: slab((0,y,3.9),(6,.7,1.0))
    light('AREA',(0,94,2.2),16000,(.6,.85,.95),4,to=(0,0,1.6)); fog(.032,(.75,.9,.95),.72,(6,110,4.4),(0,46,0))
    a=actor('crypt_warden','walk',(0,16,0),0,s=1.22,speed=.7,val=.4,sat=.2,glow=dict(col=WARM,power=4)); move(a,[(1,(0,15.5,0)),(n,(0,11.2,0))]); hold(a,'handslot.r','key_mace',(0,0,0),s=1.0); hold(a,'hips','keys',(.25,0,0),s=.6)
    for y in(6,30): 
        l=light('AREA',(0,y,4.0),260,(.7,.9,1),.5,to=(0,y,0))
        for f in range(1,n+1,2): l.data.energy=260*(1 if noise.noise(Vector((f*.21,y,1)))>-.12 else .08); l.data.keyframe_insert('energy',frame=f)
    cam([(1,(.5,-3.5,.55),(0,12,1.75)),(n,(.5,-3.9,.55),(0,12,1.75))],lens=42,fstop=2.8,focus=lambda f:19-4.0*f/n)
@shot(3.75)
def s10_flame(n):
    """The light goes out, and there were eyes behind it."""
    look(val=.45,sat=.5,wet=.3); sky((.01,.013,.02),.2)
    put('hand_lantern',(0,0,1.0),s=1.0,yaw=20,glow=dict(col=(0,0,0),power=0.0)); 
    import bmesh
    for o in raw('hand_lantern',False,dict(col=(0,0,0),power=0.0)):   # our own flame in place of the model's
        if o.type!='MESH': continue
        gi=[i for i,q in enumerate(o.material_slots) if q.material.name.startswith('glow')]; b=bmesh.new(); b.from_mesh(o.data); bmesh.ops.delete(b,geom=[q for q in b.faces if q.material_index in gi],context='FACES'); b.to_mesh(o.data); b.free()
    vs=[];fs=[]; G=20
    for j in range(17):
        t=j/16; r=.027*math.sin(math.pi*min(1,t*1.02)**.62)*(1-t*.55)+.0005
        for i in range(G): a=i/G*2*math.pi; vs.append((r*math.cos(a),r*math.sin(a),t*.17))
    for j in range(16):
        for i in range(G): a=j*G+i; b=j*G+(i+1)%G; fs.append((a,b,b+G,a+G))
    me=bpy.data.meshes.new('fl'); me.from_pydata(vs,[],fs); o=bpy.data.objects.new('fl',me); S().collection.objects.link(o)
    for q in me.polygons:q.use_smooth=True
    m=bpy.data.materials.new('fl'); m.use_nodes=True; N=m.node_tree; N.nodes.clear(); L=N.links; w=N.nodes.new; tc=w('ShaderNodeTexCoord'); sx=w('ShaderNodeSeparateXYZ'); L.new(tc.outputs['Generated'],sx.inputs[0]); cr=w('ShaderNodeValToRGB'); e=cr.color_ramp.elements; e[0].position=0; e[0].color=(.03,.08,.5,1); e[1].position=1; e[1].color=(1,.16,.01,1); x=e.new(.18); x.color=(.5,.14,.05,1); x=e.new(.4); x.color=(1,.62,.25,1); x=e.new(.72); x.color=(1,.45,.1,1); L.new(sx.outputs['Z'],cr.inputs[0])
    lw=w('ShaderNodeLayerWeight'); lw.inputs[0].default_value=.35; mi=w('ShaderNodeMixShader'); tr=w('ShaderNodeBsdfTransparent'); em=w('ShaderNodeEmission'); em.inputs[1].default_value=3; L.new(cr.outputs[0],em.inputs[0]); L.new(lw.outputs['Facing'],mi.inputs[0]); L.new(em.outputs[0],mi.inputs[1]); L.new(tr.outputs[0],mi.inputs[2]); out=w('ShaderNodeOutputMaterial'); L.new(mi.outputs[0],out.inputs[0]); me.materials.append(m)
    c=slab((0,0,.58),(.05,.05,.07),(.5,.42,.3),.5); tubew=slab((0,0,.62),(.004,.004,.03),(.01,.01,.01))
    l=light('POINT',(0,0,.69),24,WARM,.03)
    for f in range(1,n+1):
        k=1 if f<n*.35 else max(0,1-((f-n*.35)/(n*.33))**1.3); k*=1+.2*noise.noise(Vector((f*.23,1,1)))+.2*noise.noise(Vector((f*.6,1,5))); k=max(0,k)
        o.location=(0,0,.622); o.scale=(.35+.65*k,.35+.65*k,max(.001,.8*k*(1+.12*noise.noise(Vector((f*.5,4,0)))))); o.rotation_euler=(.2*noise.noise(Vector((f*.16,8,0))),.3*noise.noise(Vector((f*.16,9,0))),0)
        for q in('location','scale','rotation_euler'): o.keyframe_insert(q,frame=f)
        l.data.energy=24*k+.003; l.data.keyframe_insert('energy',frame=f)
    light('AREA',(-1.6,4.6,2.0),46,COLD,1.2,to=(0,0,.7)); fog(.06,(.8,.88,1),.6,(8,12,3))
    for i,(x,y) in enumerate(((-.62,2.0),(.72,2.5),(-.15,3.6),(1.5,3.9),(-1.6,3.7))): actor('skeleton_minion','idle_bones',(x,y,-1.12),4*i-8,t0=i,val=.3,sat=.2,glow=dict(col=(.35,.75,1),power=2))
    es=[q for q in bpy.data.materials if q.name.startswith('glow') and abs( q.node_tree.nodes['Principled BSDF'].inputs['Emission Strength'].default_value-2)<.01][0].node_tree.nodes['Principled BSDF'].inputs['Emission Strength']
    for f,v in((1,0),(int(n*.62),0),(int(n*.74),2.2)): es.default_value=v; es.keyframe_insert('default_value',frame=f)
    motes(120,((-.8,-.5,.3),(.8,1.5,1.4)),.0016,(.8,.9,1),power=1.0,vel=(.02,0,-.03),frames=n)
    cam([(1,(.06,-1.55,.70),(.0,0,.68)),(n,(.03,-1.3,.70),(0,0,.69))],lens=58,fstop=2.0,focus=lambda f:1.45 if f<n*.62 else 1.45+min(1,(f-n*.62)/22)*2.0)
@shot(5.15)
def s11_fire(n):
    fiery()
    look(val=.25,sat=.2); sky((.01,.006,.004),.15); ground(40,120,.12,.7,(0,8,0),(.02,.016,.014),wet=.5)
    for i,(y,h,p) in enumerate(((9,5.5,2.4),(10,7,2.0),(11.5,9,1.5),(7.8,1.8,2.6))): flames((0,y,-.15),24,h,n,power=p,seed=i,speed=1.2,base=.0 if i<3 else -.03)
    light('AREA',(0,8.6,1.6),900,(1,.36,.08),12,to=(0,0,1),sy=2.5); fog(.008,(1,.75,.55),.6,(30,22,9),(0,2,0))
    a=actor('skeleton_minion','walk_bones',(0,1,0),180,speed=.6,val=.25,sat=.2,glow=dict(col=(.4,.8,1),power=.5)); move(a,[(1,(0,.6,-.03)),(n,(0,5.6,-.03))])
    motes(260,((-6,1,0),(6,9,4)),.014,(1,.30,.04),7,(.1,-.2,1.1),n,wander=.7)
    cam([(1,(0,-5.2,1.0),(0,6,1.55)),(n,(0,-4.4,1.0),(0,6,1.6))],lens=48,fstop=2.0,focus=lambda f:5.8+4.2*f/n)
@shot(3.8)
def l02_bell(n):
    """The great bell swings; its beam does not."""
    look(val=.5,sat=.3); sky((.01,.015,.02),.3)
    f0=put('film_bellframe',(0,10,8.2),yaw=86,s=1.7,man=True)
    h=bpy.data.objects.new('hang',None); S().collection.objects.link(h); h.location=(0,10,8.2); h.rotation_euler=(0,0,math.radians(86))
    p=bpy.data.objects.new('pv',None); S().collection.objects.link(p); p.parent=h; b=put('film_bell',s=1.7,man=True); b.parent=p; q=bpy.data.objects.new('cl',None); S().collection.objects.link(q); q.parent=h; c=put('film_clapper',s=1.7,man=True); c.parent=q
    for f in range(1,n+3):
        w=2*math.pi/3.8; t=f/24; p.rotation_euler=(math.radians(36*math.sin(w*t-.5)),0,0); q.rotation_euler=(math.radians(43*math.sin(w*t-.86)),0,0); p.keyframe_insert('rotation_euler',frame=f); q.keyframe_insert('rotation_euler',frame=f)
    for i in range(6):
        for x in(-1,1): put('pier',(x*7,4+i*5,-6),s=(1.3,1.3,5.5))
    put('great_window',(0,30,-2),s=3.4,glow=dict(col=(.5,.72,1),power=5)); light('AREA',(0,34,10),42000,COLD,8,to=(0,8,4),sy=12); fog(.02,(.8,.88,1),.7,(20,50,26),(0,16,-6))
    motes(220,((-5,2,0),(5,12,9)),.02,(.8,.9,1),power=1.0,vel=(0,0,-.4),frames=n,wander=.6)
    cam([(1,(0,-4.6,1.0),(0,10,6.9)),(n,(0,-3.2,1.0),(0,10,6.9))],lens=26,fstop=4,focus=14)
@shot(3.75,1)
def l04_orchard(n):
    fiery()
    look(val=.3,sat=.2); sky((.06,.02,.008),.12); ground(90,140,.25,.4,(0,24,0),(.03,.02,.016)); R=random.Random(8)
    for i in range(105):
        y=R.uniform(8,48); x=R.uniform(-32,32)
        put(R.choice(['iron_tree','tree_dead','tree_twisted'] if y>15 else ['tree_dead']),(x,y,-.1),yaw=R.uniform(0,360),s=R.uniform(1.1,1.9))
    put('tree_dead',(-3.9,.6,-.1),yaw=40,s=1.3)
    for i in range(5): flames((R.uniform(-10,10),15+i*6,-.3),40,4+i*1.6,n,power=2.6,seed=i+3,speed=1.4,base=.02)
    light('AREA',(0,46,5),15000,(1,.34,.07),40,to=(0,0,1),sy=6); light('AREA',(2,16,1.5),900,(1,.34,.07),12,to=(0,0,1),sy=2); fog(.010,(1,.7,.5),.6,(80,64,16),(0,24,-.5))
    a=necro('run',(0,2,0),90,lantern=False,n=n); move(a,[(1,(-3.6,3.0,0)),(n,(9.6,3.0,0))])
    motes(420,((-9,-1,0),(16,14,5)),.016,(1,.30,.04),8,(1.2,-.4,1.0),n,wander=1.0)
    cam([(1,(-3.2,-4.2,1.15),(-2.6,8,1.6)),(n,(8.6,-4.2,1.15),(9.4,8,1.6))],lens=38,fstop=2.5,focus=7.3,shake=.05)
@shot(3.8,1,4)
def l05_storm(n):
    """A swell as high as a house: the boat climbs it, hangs on the crest and falls."""
    import numpy as np
    look(val=.45,wet=.3); sky((.03,.045,.06),.25); K=math.tau; TC=2.15; BY=14.0
    def sea(x,y,t):   # how high the water stands: one great swell, and lesser waves that run with it
        u=(x+.22*(y-BY)+7.6*(t-TC))/31.0; big=2.9*(2*((1+np.cos(K*u))/2)**1.7-.8)
        z=big+.42*np.sin(K*((.86*x+.5*y)/10.5+t*.42)+1)+.2*np.sin(K*((.7*x-.7*y)/5.2+t*.6)+2)+.1*np.sin(K*((.3*x+.95*y)/2.7+t*.85))
        return z+.05*np.sin(K*((.95*x-.3*y)/1.5+t*1.2)+.7*np.sin(y*1.3))
    # a net of points, dense about the boat
    U=np.linspace(-1,1,420); V=np.linspace(-1,1,330); X=np.sinh(U*2.6)/np.sinh(2.6)*75; Y=BY+np.sinh(V*2.4)/np.sinh(2.4)*np.where(V>0,95,26)
    gx,gy=np.meshgrid(X,Y); ny,nx=gx.shape; idx=np.arange(nx*ny).reshape(ny,nx); fa=np.stack([idx[:-1,:-1],idx[:-1,1:],idx[1:,1:],idx[1:,:-1]],-1).reshape(-1,4)
    me=bpy.data.meshes.new('sea'); me.from_pydata(np.stack([gx,gy,gx*0],-1).reshape(-1,3).tolist(),[],fa.tolist()); me.polygons.foreach_set('use_smooth',[True]*len(me.polygons)); o=bpy.data.objects.new('sea',me); S().collection.objects.link(o)
    foam=me.attributes.new('foam','FLOAT','POINT')
    yaw=math.radians(75); R0=np.array([[math.cos(yaw),-math.sin(yaw)],[math.sin(yaw),math.cos(yaw)]]); lx,ly=np.meshgrid(np.linspace(-.8,.8,3),np.linspace(-2.7,2.3,9)); P=R0@np.stack([lx.ravel(),ly.ravel()])
    def raw_pose(t):   # the plane the hull floats on
        x,y=P[0],BY+P[1]; z=sea(x,y,t); A=np.stack([x,y-BY,np.ones_like(x)],1); a,b,c=np.linalg.lstsq(A,z,rcond=None)[0]; return np.array([a,b,c])
    def pose(t): return sum(raw_pose(t+d)*w for d,w in((-.16,.2),(-.08,.2),(0,.3),(-.24,.15),(.06,.15)))   # it is heavy: it answers late
    def hull(t):
        a,b,c=pose(t); nrm=Vector((-a,-b,1)).normalized(); r=Vector((0,0,1)).rotation_difference(nrm).to_matrix().to_4x4(); return Matrix.Translation((0,BY,c+.10))@r@Matrix.Rotation(yaw,4,'Z')
    m=bpy.data.materials.new('sea'); m.use_nodes=True; N=m.node_tree; L=N.links; p=N.nodes['Principled BSDF']; p.inputs['Roughness'].default_value=.12
    nz=N.nodes.new('ShaderNodeTexNoise'); nz.inputs['Scale'].default_value=1.4; nz.inputs['Detail'].default_value=9; nz.noise_dimensions='4D'; g=N.nodes.new('ShaderNodeNewGeometry'); L.new(g.outputs['Position'],nz.inputs['Vector']); w=nz.inputs['W']; w.default_value=0; w.keyframe_insert('default_value',frame=1); w.default_value=n/24*.9; w.keyframe_insert('default_value',frame=n)
    b=N.nodes.new('ShaderNodeBump'); b.inputs['Strength'].default_value=.55; b.inputs['Distance'].default_value=.16; L.new(nz.outputs[0],b.inputs['Height']); L.new(b.outputs[0],p.inputs['Normal'])
    at=N.nodes.new('ShaderNodeAttribute'); at.attribute_name='foam'; n2=N.nodes.new('ShaderNodeTexNoise'); n2.inputs['Scale'].default_value=2.6; n2.inputs['Detail'].default_value=10; n2.inputs['Roughness'].default_value=.75; L.new(g.outputs['Position'],n2.inputs['Vector'])
    ad=N.nodes.new('ShaderNodeMath'); ad.operation='ADD'; L.new(at.outputs['Fac'],ad.inputs[0]); L.new(n2.outputs[0],ad.inputs[1]); cr=N.nodes.new('ShaderNodeValToRGB'); e=cr.color_ramp.elements; e[0].position=.86; e[0].color=(.006,.012,.016,1); e[1].position=1.15; e[1].color=(.42,.47,.5,1); L.new(ad.outputs[0],cr.inputs[0]); L.new(cr.outputs[0],p.inputs['Base Color']); linear(N); me.materials.append(m)
    H=bpy.data.objects.new('hull',None); S().collection.objects.link(H); H.rotation_mode='QUATERNION'; bt=put('boat'); bt.parent=H; a=necro('guard_staff',(.05,-.62,.2),0,lantern=False,n=n); a.parent=H; reach(a,'l',(.60,-.86,1.42))
    tip=Vector((-.12,-1.62,2.12)); pole([(.62,-1.5,.35),(.62,-1.5,1.9),(.5,-1.55,2.26),(.1,-1.6,2.3),(-.12,-1.62,2.14)],H); lt=put('hand_lantern',s=.8,glow=dict(col=WARM,power=40)); lp=light('POINT',(0,0,0),230,WARM,.08)
    last=None
    for f in range(0,n+3):
        t=f/24; M=hull(t); q=M.to_quaternion(); 
        if last: q.make_compatible(last)
        last=q; H.location=M.translation; H.rotation_quaternion=q; H.keyframe_insert('location',frame=f); H.keyframe_insert('rotation_quaternion',frame=f)
        v=M@tip; acc=(hull(t+.05)@tip-2*(M@tip)+hull(t-.05)@tip)/.0025; lt.location=v; lt.rotation_euler=(max(-.5,min(.5,acc.y*.04)),max(-.5,min(.5,-acc.x*.04)),.3); lp.location=v+Vector((0,0,-.36))
        for k,w in((lt,'location'),(lt,'rotation_euler'),(lp,'location')): k.keyframe_insert(w,frame=f)
    def wet(sc,*_):
        t=(sc.frame_current+sc.frame_subframe)/24; z=sea(gx,gy,t); Mi=np.array(hull(t).inverted()); q=np.stack([gx,gy,z,np.ones_like(z)],0).reshape(4,-1); l=(Mi@q).reshape(4,ny,nx)
        k=np.clip(1-((l[1]+.25)/3.05)**2,0,1); inside=np.abs(l[0])<1.02*np.sqrt(k)   # no water stands in the boat
        low=-.24-l[2]; z=np.where(inside&(low<0),z+low,z)
        ring=np.exp(-((np.hypot(l[0]/1.35,(l[1]+.25)/3.35)-1)/.13)**2)
        u=(gx+.22*(gy-BY)+7.6*(t-TC))/31.0; crest=np.clip((np.cos(K*u)-.72)/.28,0,1)*.42
        foam.data.foreach_set('value',np.clip(crest+ring*.34,0,.6).ravel().astype('f')); c=np.stack([gx,gy,z],-1).astype('f').ravel(); me.vertices.foreach_set('co',c); me.update()
    for h in list(bpy.app.handlers.frame_change_pre): bpy.app.handlers.frame_change_pre.remove(h)
    bpy.app.handlers.frame_change_pre.append(wet)
    # spray thrown up where the bow comes down
    R=random.Random(4); f0=int((TC+.62)*24); bow=hull(f0/24)@Vector((0,-3.3,.3)); mt=stagemat('glow',col=(.7,.8,.9),power=.5)
    for i in range(150):
        bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=1,radius=R.uniform(.012,.05)); d=bpy.context.object; d.data.materials.append(mt); v=Vector((R.gauss(1.2,1.5),R.gauss(-.3,1.5),R.uniform(2.0,6.2))); s0=R.randint(0,7)
        for f in range(0,n-f0+2,3): t=max(0,f-s0)/24; d.location=bow+v*t+Vector((0,0,-4.9*t*t-.4)); d.keyframe_insert('location',frame=f0+f)
        d.hide_render=True; d.keyframe_insert('hide_render',frame=1); d.hide_render=False; d.keyframe_insert('hide_render',frame=f0+s0)
    fl=light('AREA',(-10,70,40),20000,(.75,.87,1),40,to=(0,10,0),sy=16)
    for f in range(1,n+3): fl.data.energy=11000+150000*max(0,1-abs(f-30)/4)+190000*(max(0,1-(f-38)/14) if f>=38 else 0)+60000*max(0,1-abs(f-78)/4); fl.data.keyframe_insert('energy',frame=f)
    fog(.010,(.8,.88,1),.6,(180,130,40),(0,40,-7))
    vs=[];fs=[]; R=random.Random(9)
    for i in range(1500): x,y,z=R.uniform(-14,14),R.uniform(3,24),R.uniform(-4,64); k=len(vs); vs+=[(x,y,z),(x+.010,y,z),(x-.16,y,z+.8)]; fs.append((k,k+1,k+2))
    me2=bpy.data.meshes.new('rain'); me2.from_pydata(vs,[],fs); r=bpy.data.objects.new('rain',me2); S().collection.objects.link(r); me2.materials.append(stagemat('glow',col=(.7,.85,1),power=.35)); move(r,[(1,(0,0,8)),(n,(7,0,-42))])
    keys=[]
    def need(t):   # high enough that no wave stands between
        c=pose(t)[2]; k=np.linspace(.05,.86,16); g=sea(-1.8+k*2,1.0+k*(BY-1.0),t)+.35; goal=c+.35; return max(float(((g-goal*k)/(1-k)).max()),float(sea(np.array(-1.8),np.array(1.0),t))+1.5)
    for f in range(1,n+2):   # filmed from another boat: it rides the same sea
        t=f/24; z=max(np.mean([need(t+d+q) for q in(-.12,0,.12)]) for d in(-.3,-.2,-.1,0,.1,.2,.3)); c=pose(t)[2]; keys.append((f,(-1.8,1.0,z),(.2,BY,c+.95)))
    for _ in range(3): keys=[(k[0],(k[1][0],k[1][1],sum(keys[max(0,min(len(keys)-1,i+j))][1][2] for j in range(-4,5))/9),k[2]) for i,k in enumerate(keys)]
    cam(keys,lens=33,fstop=4,focus=13,shake=.12,roll=3)
@shot(3.75)
def l06_mirror(n):
    """Two graveyards, one the other's sky, and someone walking in each."""
    look(val=.5); sky((.28,.34,.42),.12); T=4.5
    for sg in(1,-1):
        z0=0 if sg>0 else T; R=random.Random(11 if sg>0 else 12)
        g=ground(260,160,.4,.12,(0,95,z0),(.04,.04,.043)); g.scale=(1,1,sg)
        for i in range(420):
            y=6+R.random()**1.3*150; x=R.uniform(-1,1)*(5+y*.6)
            if abs(x)<2.2+y*.02 and y<100: continue
            put(R.choice(['lancet','ring_cross','mourner','grave_angel','ring_cross']),(x,y,z0-.1*sg),yaw=180+R.uniform(-20,20),s=R.uniform(.5,.95),tilt=(R.uniform(-7,7)+(180 if sg<0 else 0),R.uniform(-7,7)))
        a=necro('walk',(0,15,z0),180,n=n,power=30,reach_to=(.95,-.5,1.3))
        if sg<0:
            a.rotation_euler=(math.pi,0,0); move(a,[(1,(0,15,T)),(n,(0,17,T))]); 
            p=put('hand_lantern',(0,0,0),s=.62,tilt=(180,0),glow=dict(col=WARM,power=30)); l=light('POINT',(0,0,0),30,WARM,.05)
            for f in range(1,n+2,2): S().frame_set(f); bpy.context.view_layer.update(); A=arm_of(a); q=A.matrix_world@A.pose.bones['handslot.l'].head; p.location=q; l.location=q+Vector((0,0,.27)); p.keyframe_insert('location',frame=f); l.keyframe_insert('location',frame=f)
        else: move(a,[(1,(0,15,0)),(n,(0,17,0))]); lamp(a)
    light('AREA',(0,230,T/2),2300000,STEEL,170,to=(0,60,T/2),sy=7); fog(.011,(.85,.92,1),.65,(300,210,T),(0,75,0))
    cam([(1,(0,5.5,T/2),(0,40,T/2)),(n,(0,8.6,T/2),(0,40,T/2))],lens=24,fstop=4,focus=8.5)
    c=S().camera
    for f in range(1,n+1): S().frame_set(f); r=c.rotation_euler.to_matrix()@Matrix.Rotation(math.radians(-7+40*(f/n)**1.6),3,'Z'); c.rotation_euler=r.to_euler(); c.keyframe_insert('rotation_euler',frame=f)
@shot(3.75)
def l07_king(n):
    look(val=.5,sat=.25); sky((.02,.02,.022),.3); slab((0,8,-.5),(60,60,1),(.05,.048,.046),.5)
    for i in range(5): slab((0,12+i*.55,.13+i*.26),(9-i*1.1,5,.27),(.05,.048,.046))
    put('throne',(0,13.6,1.3),s=1.7); a=actor('pale_sovereign','sit_hold',(0,13.0,1.42),0,s=1.55,val=.5,sat=.2,glow=dict(col=(1,.4,.1),power=7))
    for x in(-1,1):
        for i in range(6): put('pier_skulls',(x*6.4,1+i*4.5,0),s=(1.2,1.2,4))
        for i in range(5): put('thr_kneeler_a',(x*2.4,2+i*2.2,0),yaw=180,s=1.5)
    light('SPOT',(0,17,21),42000,(.9,.92,1),1.0,to=(0,12.6,1),angle=34,blend=.7); light('AREA',(0,30,8),4000,STEEL,12,to=(0,8,2),sy=10); fog(.028,(.9,.92,1),.5,(18,40,22),(0,12,0))
    motes(700,((-7,-2,0),(7,16,9)),.022,(.8,.8,.85),power=.5,vel=(.1,0,-.55),frames=n,wander=.8)
    cam([(1,(0,-5.0,1.3),(0,13,3.6)),(n,(0,-3.6,1.3),(0,13,3.7))],lens=34,fstop=2.8,focus=lambda f:17.5)
@shot(3.8,1)
def l08_knight(n):
    fiery()
    look(val=.25,sat=.2); sky((.02,.008,.004),.2); ground(40,120,.12,.7,(0,8,0),(.02,.016,.014),wet=.6)
    for i,(y,h,p) in enumerate(((10,6,2.2),(12,8,1.8),(8.6,2.2,2.6))): flames((0,y,-.15),28,h,n,power=p,seed=i+20,speed=1.6,base=.0)
    light('AREA',(0,9.6,1.8),1100,(1,.34,.07),12,to=(0,0,1),sy=2.5); fog(.010,(1,.72,.5),.6,(30,24,10),(0,2,0))
    a=actor('ember_knight','walk',(0,4,0),0,s=1.3,speed=.9,val=.25,sat=.2,glow=dict(col=(1,.2,.02),power=5)); move(a,[(1,(0,6.6,0)),(n,(0,1.9,0))]); hold(a,'handslot.r','sword',(0,0,0),s=1.35)
    motes(420,((-6,-3,0),(6,9,4.5)),.014,(1,.30,.04),8,(.6,-.8,1.2),n,wander=1.0)
    cam([(1,(.6,-3.4,.5),(0,5,1.9)),(n,(.3,-3.9,.5),(0,5,1.95))],lens=38,fstop=2.0,focus=lambda f:10.1-4.3*f/n,shake=.05)
@shot(7.55)
def l09_rise(n):
    look(val=.45,sat=.25); sky((.07,.09,.11),.3); R=random.Random(6)
    hill=lambda x,y,z: z+3.0*math.exp(-((x)**2+(y)**2)/14)
    ground(260,240,.25,.3,(0,90,0),(.03,.028,.026),f=hill)
    T=[0.0,-.25,-.5,-.75,-1.0,-1.3]
    sq=[squad('skeleton_warrior',None,1,n,val=.45,sat=.25)[0]]
    var=[]
    for i,t in enumerate(T):   # risers: from the ground once, then they stand
        have=set(bpy.data.objects); r=actor('skeleton_warrior' if i%2 else 'skeleton_minion','rise_bones',val=.45,sat=.25)
        arm=arm_of(r); st=arm.animation_data.nla_tracks[0].strips[0]; st.repeat=1; L=clip_of('rise_bones').frame_range[1]; st.scale=1.5; st.frame_start_ui=14-t*62; 
        c=bpy.data.collections.new('v')
        for o in set(bpy.data.objects)-have:
            for u in list(o.users_collection): u.objects.unlink(o)
            c.objects.link(o)
        var.append(c)
    for i in range(1500):
        y=5+R.random()**1.2*110; x=R.uniform(-1,1)*(6+y*.75); k=min(5,int(max(0,(y-5)/20)+R.uniform(0,1.6))); stand(var[k],(x,y,hill(x,y,0)-.05),R.uniform(150,210),R.uniform(.95,1.08))
    light('AREA',(0,240,34),1700000,COLD,130,to=(0,40,0),sy=26); fog(.0065,(.82,.9,1),.65,(300,200,40),(0,65,-3))
    a=actor('necromancer_open','idle_staff',(0,0,2.98),180,sat=.3,val=.4)
    for sd,x in(('l',1),('r',-1)):   # the arms come up slowly, elbows bent, palms to the field
        E,H=raise_arm(a,sd,(x*.6,-.1,.9),(x*.62,-.5,.2))
        for e,way in((E,((1,(x*.55,-.02,.7)),(20,(x*.6,-.04,.72)),(64,(x*1.25,-.12,1.25)),(110,(x*1.2,-.22,1.78)),(n,(x*1.2,-.24,1.86)))),(H,((1,(x*.47,-.2,.0)),(20,(x*.56,-.25,.05)),(64,(x*1.9,-.42,1.25)),(112,(x*1.12,-.5,3.1)),(n,(x*1.05,-.5,3.3))))): move(e,way,ease=True)
        bpy.ops.mesh.primitive_uv_sphere_add(radius=.11,location=(x*.2,.03,1.58)); o=bpy.context.object; o.parent=a; m=bpy.data.materials.new('dark'); m.use_nodes=True; m.node_tree.nodes['Principled BSDF'].inputs['Base Color'].default_value=(.01,.01,.012,1); o.data.materials.append(m)   # no light through the gap at the collar
    cam([(1,(.0,-5.0,4.0),(0,30,4.9)),(n,(0,-7.4,5.7),(0,30,1.8))],lens=32,fstop=5.6,focus=8)
@shot(8.45)
def e01_lantern(n):
    look(val=.4,wet=.2); sky((.03,.045,.06),.25); water(700,rough=.045,wave=.2,scale=.6,frames=n,dist=.08,ripples=((0,12,.2,.8,.3),))
    put('boat',(0,12,0),yaw=155); pts=[(-.6,10.6,.5),(-.62,10.55,1.9),(-.5,10.7,2.25),(-.25,11.0,2.3),(-.1,11.2,2.12)]
    pole(pts)
    h=put('hand_lantern',(-.1,11.2,2.10),s=.85,glow=dict(col=WARM,power=26)); lp=light('POINT',(-.1,11.2,1.72),190,WARM,.06); flicker(lp,190,1,n)
    for f in range(1,n+1,4): h.rotation_euler=(.1*math.sin(f*.055),.08*math.sin(f*.047+1),.4); h.keyframe_insert('rotation_euler',frame=f)
    light('AREA',(0,210,44),130000,COLD,80,to=(0,30,0),sy=16,glossy=False); fog(.012,(.8,.88,1),.6,(260,190,30),(0,60,0))
    cam([(1,(.4,3.0,1.3),(0,12,1.45)),(n,(0,-8.0,6.4),(0,15,1.2))],lens=42,fstop=4,focus=lambda f:9+10*f/n)
def build(name,pct=67,spp=None):
    f,n,step,sp=SHOTS[name]; s=new(1920,804,pct,spp or sp); s.frame_start=1; s.frame_end=n; c=s.cycles; c.max_bounces=3;c.diffuse_bounces=1;c.glossy_bounces=2;c.transparent_max_bounces=10; c.use_adaptive_sampling=False; c.use_light_tree=False
    f(n)
    if step==1: s.render.use_motion_blur=True; s.render.motion_blur_shutter=.5
    for l in bpy.data.lights: l.cycles.max_bounces=2
    return n,step
if __name__=='__main__':
    if sys.argv[1]=='film':   # film OUT PCT shot... : every frame that is not there yet
        out,pct=sys.argv[2],int(sys.argv[3])
        for a in sys.argv[4:]:
            nm=[x for x in SHOTS if x.startswith(a)][0]; n,st=build(nm,pct); os.makedirs(f'{out}/{nm}',exist_ok=True)
            render(f'{out}/{nm}/f',[f for f in range(1,n+st,st) if not os.path.exists(f'{out}/{nm}/f_{f:04d}.png')]); print('DONE',nm,flush=True)
    else:   # OUT PCT SPP shot[:share] ...
        out,pct,spp=sys.argv[1],int(sys.argv[2]),int(sys.argv[3])
        for a in sys.argv[4:]:
            nm,_,k=a.partition(':'); nm=[x for x in SHOTS if x.startswith(nm)][0]
            try: n,st=build(nm,pct,spp); render(f'{out}/{nm}',[max(1,int(n*float(q))) for q in (k or '.5').split(',')])
            except Exception as e:
                import traceback; print('FAIL',nm); traceback.print_exc()
