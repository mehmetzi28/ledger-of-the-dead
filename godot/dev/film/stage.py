"""What the film is made with: our models as instances, bodies that play our clips, lights, mist, water, embers, a camera."""
import bpy, math, random, sys, os, time
from mathutils import Vector, Matrix, Euler, noise
HERE=os.path.dirname(os.path.abspath(__file__)); OUT=os.environ.get('FILM', HERE+'/../../../build/film')
OWN=HERE+'/../../art/own/'; MAN=OUT+'/man/'
FPS=24
S=lambda: bpy.context.scene
_lib={}; _mats={}
def new(w=1920,h=804,pct=100,spp=48):
    bpy.ops.wm.read_factory_settings(use_empty=True); _lib.clear(); _mats.clear()
    s=S(); s.render.engine='CYCLES'; c=s.cycles; c.device='CPU'; c.samples=spp; c.use_adaptive_sampling=True; c.adaptive_threshold=.05
    c.use_denoising=True; c.denoiser='OPENIMAGEDENOISE'; c.denoising_input_passes='RGB_ALBEDO_NORMAL'; c.denoising_prefilter='FAST'
    c.max_bounces=4; c.diffuse_bounces=2; c.glossy_bounces=3; c.transmission_bounces=2; c.volume_bounces=0; c.transparent_max_bounces=6
    c.caustics_reflective=False; c.caustics_refractive=False; c.sample_clamp_indirect=3; c.sample_clamp_direct=0; c.blur_glossy=1
    s.render.use_persistent_data=True; s.render.resolution_x=w; s.render.resolution_y=h; s.render.resolution_percentage=pct; s.render.fps=FPS
    s.view_settings.view_transform='AgX'; s.view_settings.look='AgX - High Contrast'
    s.render.image_settings.file_format='PNG'; s.render.threads_mode='AUTO'
    w=bpy.data.worlds.new('W'); s.world=w; w.use_nodes=True; w.node_tree.nodes['Background'].inputs[0].default_value=(.01,.014,.02,1)
    return s
def sky(col,k=1.0):
    b=S().world.node_tree.nodes['Background']; b.inputs[0].default_value=(*col,1); b.inputs[1].default_value=k
def fog(d,col=(.7,.8,.9),g=.55,size=(80,80,30),at=(0,0,0)):
    """A box of even mist; light has a body in it."""
    bpy.ops.mesh.primitive_cube_add(size=1,location=(at[0],at[1],at[2]+size[2]/2)); o=bpy.context.object; o.scale=size; o.name='fog'
    m=bpy.data.materials.new('fog'); m.use_nodes=True; n=m.node_tree; n.nodes.clear(); out=n.nodes.new('ShaderNodeOutputMaterial'); v=n.nodes.new('ShaderNodeVolumeScatter')
    v.inputs['Color'].default_value=(*col,1); v.inputs['Density'].default_value=d; v.inputs['Anisotropy'].default_value=g; n.links.new(v.outputs[0],out.inputs['Volume']); o.data.materials.append(m); return o
def painted(name,rough=.75,bump=.35,scale=9.0,sat=.55,val=1.0,wet=0.0,tint=(1,1,1)):
    """The models' own paint, taken down in colour, with grain and pits in the surface."""
    m=bpy.data.materials.new(name); m.use_nodes=True; n=m.node_tree; L=n.links; p=n.nodes['Principled BSDF']
    a=n.nodes.new('ShaderNodeVertexColor'); a.layer_name='Color'
    hs=n.nodes.new('ShaderNodeHueSaturation'); hs.inputs['Saturation'].default_value=sat; hs.inputs['Value'].default_value=val
    tc=n.nodes.new('ShaderNodeTexCoord'); nz=n.nodes.new('ShaderNodeTexNoise'); nz.inputs['Scale'].default_value=scale; nz.inputs['Detail'].default_value=8; nz.inputs['Roughness'].default_value=.68
    L.new(tc.outputs['Object'],nz.inputs['Vector'])
    mr=n.nodes.new('ShaderNodeMapRange'); mr.inputs['From Min'].default_value=.3; mr.inputs['From Max'].default_value=.7; mr.inputs['To Min'].default_value=.55; mr.inputs['To Max'].default_value=1.25; L.new(nz.outputs[0],mr.inputs[0])
    mx=n.nodes.new('ShaderNodeVectorMath'); mx.operation='SCALE'; L.new(a.outputs[0],hs.inputs['Color']); L.new(hs.outputs[0],mx.inputs[0]); L.new(mr.outputs[0],mx.inputs['Scale'])
    tm=n.nodes.new('ShaderNodeVectorMath'); tm.operation='MULTIPLY'; tm.inputs[1].default_value=tint; L.new(mx.outputs[0],tm.inputs[0]); L.new(tm.outputs[0],p.inputs['Base Color'])
    rr=n.nodes.new('ShaderNodeMapRange'); rr.inputs['From Min'].default_value=.3; rr.inputs['From Max'].default_value=.7; rr.inputs['To Min'].default_value=max(.08,rough-.25-wet); rr.inputs['To Max'].default_value=max(.2,rough+.15-wet*.6); L.new(nz.outputs[0],rr.inputs[0]); L.new(rr.outputs[0],p.inputs['Roughness'])
    b=n.nodes.new('ShaderNodeBump'); b.inputs['Strength'].default_value=bump; b.inputs['Distance'].default_value=.05; L.new(nz.outputs[0],b.inputs['Height']); L.new(b.outputs[0],p.inputs['Normal'])
    return m
LOOK=dict(rough=.75,bump=.35,scale=9.0,sat=.55,val=1.0,wet=0.0)
def _mat(kind,**k):
    key=(kind,tuple(sorted(k.items())))
    if key not in _mats:
        if kind in('glow','heat'):
            m=bpy.data.materials.new(kind); m.use_nodes=True; p=m.node_tree.nodes['Principled BSDF']; p.inputs['Base Color'].default_value=(0,0,0,1); p.inputs['Emission Color'].default_value=(*k.get('col',(1,.45,.12)),1); p.inputs['Emission Strength'].default_value=k.get('power',6)
        else: m=painted(kind,**{**LOOK,**k})
        _mats[key]=m
    return _mats[key]
def raw(name,man=False,glow=None,**look):
    """A model's meshes, loaded once a look."""
    key=(name,man,str(glow),tuple(sorted(look.items())))
    if key in _lib: return _lib[key]
    before=set(bpy.data.objects); bpy.ops.import_scene.gltf(filepath=(MAN if man else OWN)+name+'.glb'); obs=[o for o in bpy.data.objects if o not in before]
    for o in obs:
        if o.type=='MESH':
            for i,sl in enumerate(o.material_slots):
                nm=sl.material.name if sl.material else ''
                if 'glow' in nm or 'heat' in nm:
                    g=glow if glow is not None else dict(col=(1,.42,.1),power=5); sl.material=_mat('glow',**g)
                else: sl.material=_mat('painted',**look)
    _lib[key]=obs; return obs
def put(name,at=(0,0,0),yaw=0,s=1,tilt=(0,0),glow=None,man=False,**look):
    """An instance of a model standing somewhere (degrees)."""
    key=('col',name,man,str(glow),tuple(sorted(look.items())))
    if key not in _lib:
        obs=raw(name,man,glow,**look); c=bpy.data.collections.new(name)
        for o in obs:
            for u in list(o.users_collection): u.objects.unlink(o)
            c.objects.link(o)
        _lib[key]=c
    e=bpy.data.objects.new(name,None); e.instance_type='COLLECTION'; e.instance_collection=_lib[key]; S().collection.objects.link(e)
    e.location=at; e.rotation_euler=(math.radians(tilt[0]),math.radians(tilt[1]),math.radians(yaw)); e.scale=(s,s,s) if not isinstance(s,tuple) else s; return e
def actor(name,clip=None,at=(0,0,0),yaw=0,s=1,t0=0.0,speed=1.0,still=None,glow=None,**look):
    """A body of our own on the rig, playing one of our clips (or held still at a second of it)."""
    before=set(bpy.data.objects); bpy.ops.import_scene.gltf(filepath=MAN+name+'.glb'); obs=[o for o in bpy.data.objects if o not in before]
    arm=[o for o in obs if o.type=='ARMATURE'][0]
    for o in obs:
        if o.type=='MESH':
            for sl in o.material_slots:
                nm=sl.material.name if sl.material else ''
                sl.material=_mat('glow',**(glow or dict(col=(.35,.8,1),power=3))) if ('glow' in nm or 'heat' in nm) else _mat('painted',**look)
            if o.name.startswith('Icosphere'): o.hide_render=True
    if clip:
        a=clip_of(clip); ad=arm.animation_data or arm.animation_data_create()
        for tr in list(ad.nla_tracks): ad.nla_tracks.remove(tr)
        ad.action=None; tr=ad.nla_tracks.new(); st=tr.strips.new(clip,1,a)
        try:
            if a.slots: st.action_slot=a.slots[0]
        except Exception as e: print('slot',e)
        L=a.frame_range[1]-a.frame_range[0]; st.scale=1/speed; st.repeat=60
        st.frame_start_ui=1-(t0*FPS)/speed if hasattr(st,'frame_start_ui') else st.frame_start
        st.extrapolation='HOLD'
        if still is not None: st.repeat=1; st.scale=1; st.mute=False; st.frame_start_ui=1-still*FPS*0; arm['still']=still
    root=bpy.data.objects.new(name+'_root',None); S().collection.objects.link(root); 
    for o in obs:
        if o.parent is None: o.parent=root
    root.location=at; root.rotation_euler=(0,0,math.radians(yaw)); root.scale=(s,)*3
    root['arm']=arm.name; return root
def arm_of(r): return bpy.data.objects[r['arm']]
def clip_of(n):
    if n not in bpy.data.actions or '_clips' not in _lib:
        if '_clips' not in _lib:
            for f in('clips','tale_clips'):
                before=set(bpy.data.objects); bpy.ops.import_scene.gltf(filepath=MAN+f+'.glb')
                for o in [o for o in bpy.data.objects if o not in before]:
                    o.hide_render=True; o.hide_viewport=True
            _lib['_clips']=1
    c=[a for a in bpy.data.actions if a.name==n or a.name.startswith(n+'_Rig') or a.name.startswith(n+'.')]
    if not c: raise KeyError(n+' '+str([a.name for a in bpy.data.actions]))
    return c[0]
def hold(root,bone,name,off=(0,0,0),rot=(0,0,0),s=1,glow=None,**look):
    e=put(name,s=s,glow=glow,**look); e.parent=arm_of(root); e.parent_type='BONE'; e.parent_bone=bone; e.location=Vector(off)-Vector((0,.12,0)); e.rotation_euler=[math.radians(a) for a in rot]; return e
def bone_at(root,bone,f=None):
    if f: S().frame_set(f)
    bpy.context.view_layer.update(); a=arm_of(root); return a.matrix_world@a.pose.bones[bone].head
def turn(root,bone,x=0,y=0,z=0,f=None):
    """Bend a joint by hand on top of a clip (degrees), through a drawn constraint-free pose bone."""
    b=arm_of(root).pose.bones[bone]; b.rotation_mode='XYZ'; b.rotation_euler=[math.radians(a) for a in(x,y,z)]
    if f is not None: b.keyframe_insert('rotation_euler',frame=f)
def reach(root,side,at):
    """An arm held toward a place beside the body, whatever the clip does."""
    e=bpy.data.objects.new('reach',None); S().collection.objects.link(e); e.parent=root; e.location=at
    for b in('upperarm','lowerarm','hand'):
        c=arm_of(root).pose.bones[b+'.'+side].constraints.new('DAMPED_TRACK'); c.target=e; c.track_axis='TRACK_Y'
    return e
def raise_arm(root,side,elbow,hand):
    """An arm with its elbow bent: the upper arm points at one place, the forearm and hand at another. Returns both, to be moved."""
    out=[]
    for bs,at in((('upperarm',),elbow),(('lowerarm','wrist','hand'),hand)):
        e=bpy.data.objects.new('aim',None); S().collection.objects.link(e); e.parent=root; e.location=at; out.append(e)
        for b in bs:
            c=arm_of(root).pose.bones[b+'.'+side].constraints.new('DAMPED_TRACK'); c.target=e; c.track_axis='TRACK_Y'
    e=bpy.data.objects.new('thumb',None); S().collection.objects.link(e); e.parent=root; e.location=(0,.05,1.95)   # thumbs in, so the palm faces ahead
    for b in('wrist','hand'): c=arm_of(root).pose.bones[b+'.'+side].constraints.new('LOCKED_TRACK'); c.target=e; c.track_axis='TRACK_Z'; c.lock_axis='LOCK_Y'
    return out
def light(kind,at,power,col=(1,1,1),size=.3,to=None,angle=60,blend=.6,sy=None,glossy=True):
    d=bpy.data.lights.new(kind,kind); d.energy=power; d.color=col; o=bpy.data.objects.new(kind,d); S().collection.objects.link(o); o.location=at
    if kind=='SUN': d.angle=math.radians(size)
    elif kind=='AREA':
        d.size=size
        if sy: d.shape='ELLIPSE'; d.size_y=sy
    else: d.shadow_soft_size=size
    if kind=='SPOT': d.spot_size=math.radians(angle); d.spot_blend=blend
    if kind=='AREA': o.visible_camera=False; o.visible_glossy=glossy
    if to is not None: o.rotation_euler=(Vector(to)-Vector(at)).to_track_quat('-Z','Y').to_euler()
    return o
def flicker(o,base,f0,f1,amp=.25,seed=0):
    for f in range(f0,f1+1,2):
        o.data.energy=base*(1+amp*(noise.noise(Vector((f*.13,seed,0)))+.5*noise.noise(Vector((f*.41,seed,3))))); o.data.keyframe_insert('energy',frame=f)
def cam(keys,lens=35,fstop=2.0,focus=None,shake=.0,roll=0,seed=1,ease=True,sensor=36):
    """keys: [(frame, where, looks at[, lens])]. The camera goes on evenly between them; shake: a hand's unrest."""
    if len(keys)==1: keys=keys+[(keys[0][0]+1,)+tuple(keys[0][1:])]
    d=bpy.data.cameras.new('C'); o=bpy.data.objects.new('C',d); S().collection.objects.link(o); S().camera=o; d.lens=lens; d.sensor_width=sensor; d.clip_end=2000; d.clip_start=.02
    if focus is not None or fstop<20: d.dof.use_dof=True; d.dof.aperture_fstop=fstop
    f0,f1=keys[0][0],keys[-1][0]
    for f in range(f0,f1+1):
        for a,b in zip(keys,keys[1:]):
            if a[0]<=f<=b[0]: break
        k=(f-a[0])/max(1,b[0]-a[0]); p=Vector(a[1]).lerp(Vector(b[1]),k); q=Vector(a[2]).lerp(Vector(b[2]),k)
        if shake: p+=Vector([noise.noise(Vector((f*.035,seed*7+i*3.1,0)))*shake+noise.noise(Vector((f*.12,seed*7+i*3.1,5)))*shake*.25 for i in range(3)])
        o.location=p; r=(q-p).to_track_quat('-Z','Y').to_matrix().to_4x4()@Matrix.Rotation(math.radians(roll),4,'Z'); e=r.to_euler('XYZ',o.rotation_euler) if f>f0 else r.to_euler(); o.rotation_euler=e
        o.keyframe_insert('location',frame=f); o.keyframe_insert('rotation_euler',frame=f)
        fo=focus(f) if callable(focus) else (Vector(focus)-p).length if isinstance(focus,(tuple,Vector)) else focus if focus is not None else (q-p).length
        d.dof.focus_distance=max(.05,fo); d.dof.keyframe_insert('focus_distance',frame=f)
        if len(a)>3: d.lens=a[3]+(b[3]-a[3])*k; d.keyframe_insert('lens',frame=f)
    return o
def water(size=200,at=(0,0,0),rough=.04,wave=.25,scale=1.2,col=(.004,.008,.01),flow=.02,frames=240,dist=.08,ripples=()):
    """Black water: a plane whose skin moves."""
    bpy.ops.mesh.primitive_plane_add(size=size,location=at); o=bpy.context.object; m=bpy.data.materials.new('water'); m.use_nodes=True; n=m.node_tree; L=n.links; p=n.nodes['Principled BSDF']
    p.inputs['Base Color'].default_value=(*col,1); p.inputs['Roughness'].default_value=rough; p.inputs['IOR'].default_value=1.33; p.inputs['Specular IOR Level'].default_value=.6
    g=n.nodes.new('ShaderNodeNewGeometry'); nz=n.nodes.new('ShaderNodeTexNoise'); nz.noise_dimensions='4D'; nz.inputs['Scale'].default_value=scale; nz.inputs['Detail'].default_value=4; nz.inputs['Roughness'].default_value=.45; L.new(g.outputs['Position'],nz.inputs['Vector'])
    w=nz.inputs['W']; w.default_value=0; w.keyframe_insert('default_value',frame=1); w.default_value=flow*frames; w.keyframe_insert('default_value',frame=frames); 
    h=nz.outputs[0]
    for (x,y,am,wl,sp) in ripples:
        v=n.nodes.new('ShaderNodeVectorMath'); v.operation='DISTANCE'; v.inputs[1].default_value=(x,y,at[2]); L.new(g.outputs['Position'],v.inputs[0])
        mu=n.nodes.new('ShaderNodeMath'); mu.operation='MULTIPLY_ADD'; mu.inputs[1].default_value=6.283/wl; L.new(v.outputs['Value'],mu.inputs[0]); mu.inputs[2].default_value=0; mu.inputs[2].keyframe_insert('default_value',frame=1); mu.inputs[2].default_value=-6.283*sp*frames/FPS; mu.inputs[2].keyframe_insert('default_value',frame=frames)
        sn=n.nodes.new('ShaderNodeMath'); sn.operation='SINE'; L.new(mu.outputs[0],sn.inputs[0]); fa=n.nodes.new('ShaderNodeMath'); fa.operation='DIVIDE'; fa.inputs[0].default_value=am; ad=n.nodes.new('ShaderNodeMath'); ad.operation='ADD'; ad.inputs[1].default_value=.6; L.new(v.outputs['Value'],ad.inputs[0]); L.new(ad.outputs[0],fa.inputs[1])
        mm=n.nodes.new('ShaderNodeMath'); mm.operation='MULTIPLY'; L.new(sn.outputs[0],mm.inputs[0]); L.new(fa.outputs[0],mm.inputs[1]); aa=n.nodes.new('ShaderNodeMath'); aa.operation='ADD'; L.new(h,aa.inputs[0]); L.new(mm.outputs[0],aa.inputs[1]); h=aa.outputs[0]
    b=n.nodes.new('ShaderNodeBump'); b.inputs['Strength'].default_value=wave; b.inputs['Distance'].default_value=dist; L.new(h,b.inputs['Height']); L.new(b.outputs[0],p.inputs['Normal']); o.data.materials.append(m)
    linear(m.node_tree); return o
def linear(idb):
    try:
        ac=idb.animation_data.action
        cs=ac.fcurves if hasattr(ac,'fcurves') else [c for l in ac.layers for s in l.strips for b in s.channelbags for c in b.fcurves]
        for c in cs:
            for k in c.keyframe_points: k.interpolation='LINEAR'
    except Exception as e: print('linear',e)
def move(o,keys,what='location',ease=False):
    for f,v in keys: setattr(o,what,v); o.keyframe_insert(what,frame=f)
    if not ease: linear(o)
def motes(n,box,size=.006,col=(1,.6,.3),power=8,vel=(0,0,.2),frames=200,seed=1,wander=.15,shape='ICO'):
    """Embers, drops or dust: small bodies that drift. One mesh, animated by an object each would be slow: groups."""
    R=random.Random(seed); m=_mat('glow',col=col,power=power) if power else None
    G=max(1,min(24,n//12)); out=[]
    for g in range(G):
        vs=[];fs=[]
        for i in range(n//G):
            c=Vector([R.uniform(box[0][k],box[1][k]) for k in range(3)]); r=size*R.uniform(.4,1.3); b=len(vs)
            vs+= [c+Vector(d)*r for d in((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))]
            fs+= [(b+a,b+q,b+e) for a,q,e in((0,2,4),(2,1,4),(1,3,4),(3,0,4),(2,0,5),(1,2,5),(3,1,5),(0,3,5))]
        me=bpy.data.meshes.new('motes'); me.from_pydata(vs,[],fs); o=bpy.data.objects.new('motes',me); S().collection.objects.link(o)
        if m: me.materials.append(m)
        sp=R.uniform(.5,1.5); ph=R.uniform(0,50)
        for f in range(1,frames+8,6):
            t=f/FPS; o.location=[vel[k]*sp*t+wander*noise.noise(Vector((t*.6,ph+k*9,0))) for k in range(3)]; o.keyframe_insert('location',frame=f)
        out.append(o)
    return out
def ground(size=60,n=160,amp=.25,scale=.5,at=(0,0,0),col=(.05,.045,.04),rough=.9,seed=0,f=None,wet=0.0,res_noise=6):
    vs=[];fs=[]
    for j in range(n+1):
        for i in range(n+1):
            x=(i/n-.5)*size; y=(j/n-.5)*size; z=amp*(noise.fractal(Vector((x*scale,y*scale,seed)),1.0,2.0,5))
            if f: z=f(x+at[0],y+at[1],z)
            vs.append((x,y,z))
    for j in range(n):
        for i in range(n): a=j*(n+1)+i; fs.append((a,a+1,a+n+2,a+n+1))
    me=bpy.data.meshes.new('ground'); me.from_pydata(vs,[],fs); o=bpy.data.objects.new('ground',me); S().collection.objects.link(o); o.location=at
    for p in me.polygons: p.use_smooth=True
    m=bpy.data.materials.new('earth'); m.use_nodes=True; nt=m.node_tree; L=nt.links; p=nt.nodes['Principled BSDF']; tc=nt.nodes.new('ShaderNodeTexCoord'); nz=nt.nodes.new('ShaderNodeTexNoise'); nz.inputs['Scale'].default_value=res_noise; nz.inputs['Detail'].default_value=10; nz.inputs['Roughness'].default_value=.7; L.new(tc.outputs['Object'],nz.inputs['Vector'])
    cr=nt.nodes.new('ShaderNodeValToRGB'); cr.color_ramp.elements[0].position=.35; cr.color_ramp.elements[1].position=.7; cr.color_ramp.elements[0].color=(*[c*.35 for c in col],1); cr.color_ramp.elements[1].color=(*[c*1.5 for c in col],1); L.new(nz.outputs[0],cr.inputs[0]); L.new(cr.outputs[0],p.inputs['Base Color'])
    rr=nt.nodes.new('ShaderNodeMapRange'); rr.inputs['From Min'].default_value=.35; rr.inputs['From Max'].default_value=.65; rr.inputs['To Min'].default_value=max(.05,rough-wet); rr.inputs['To Max'].default_value=rough; L.new(nz.outputs[0],rr.inputs[0]); L.new(rr.outputs[0],p.inputs['Roughness'])
    b=nt.nodes.new('ShaderNodeBump'); b.inputs['Strength'].default_value=.6; b.inputs['Distance'].default_value=.08; L.new(nz.outputs[0],b.inputs['Height']); L.new(b.outputs[0],p.inputs['Normal']); me.materials.append(m); return o
def size_of(name,man=False):
    obs=raw(name,man); bb=[o.matrix_world@Vector(c) for o in obs if o.type=='MESH' for c in o.bound_box]
    return [round(min(b[i] for b in bb),2) for i in range(3)],[round(max(b[i] for b in bb),2) for i in range(3)]
def render(out,frames):
    s=S()
    for f in frames:
        s.frame_set(f); s.render.filepath=f'{out}_{f:04d}.png'; t=time.time(); bpy.ops.render.render(write_still=True); print('FRAME',f,round(time.time()-t,1),flush=True)
