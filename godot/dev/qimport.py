# Usage: unzip the packs so SRC_P/SRC_N hold their glTF exports, then: python3 -I godot/dev/qimport.py
# Copy chosen Quaternius glTFs into the repo: drop normal/ORM maps, darken colour maps (08-art recipe), downscale.
import json, os, shutil, sys
from PIL import Image, ImageEnhance
SRC_P='/tmp/q/ex/p/Exports/glTF'; SRC_N='/tmp/q/ex/n/glTF'
DST='/home/user/ledger-of-the-dead/godot/art/quaternius'
PROPS="Anvil Banner_1 Banner_2 Barrel Barrel_Holder Bench BookGroup_Medium_1 BookGroup_Small_2 BookStand Book_Stack_1 Book_Stack_2 Bookcase_2 Bucket_Wooden_1 Cabinet Cage_Small CandleStick_Stand CandleStick_Triple Cauldron Chain_Coil Chair_1 Chandelier Chest_Wood Coin_Pile Crate_Metal Crate_Wooden Dummy Lantern_Wall Peg_Rack Pot_1 Potion_1 Potion_2 Rope_1 Scroll_1 Shelf_Arch Shelf_Small_Bottles Stall_Cart_Empty Stall_Empty Stool Table_Large Torch_Metal Vase_2 Vase_Rubble_Medium WeaponStand Workbench".split()
NATURE="DeadTree_1 DeadTree_2 DeadTree_3 DeadTree_4 DeadTree_5 TwistedTree_1 TwistedTree_2 TwistedTree_3 Pine_1 Pine_2 Pine_3 Fern_1 Grass_Common_Short Grass_Common_Tall Grass_Wispy_Short Grass_Wispy_Tall Mushroom_Common Mushroom_Laetiporus Pebble_Round_1 Pebble_Round_3 Pebble_Square_2 Pebble_Square_4 Rock_Medium_1 Rock_Medium_2 Rock_Medium_3 RockPath_Round_Small_1 RockPath_Round_Wide Bush_Common Plant_1 Clover_1".split()
def darken(src, dst, size, sat=.45, bri=.72):
    im=Image.open(src)
    a=im.getchannel('A') if im.mode in ('RGBA','LA') else None
    rgb=im.convert('RGB')
    rgb=ImageEnhance.Color(rgb).enhance(sat)
    rgb=ImageEnhance.Brightness(rgb).enhance(bri)
    rgb=ImageEnhance.Contrast(rgb).enhance(1.15)
    r,g,b=rgb.split()
    r=r.point(lambda v:min(255,int(v*1.04))); b=b.point(lambda v:int(v*.86))
    out=Image.merge('RGB',(r,g,b))
    if a: out.putalpha(a)
    if out.size[0]>size: out=out.resize((size,size),Image.LANCZOS)
    out.save(dst, optimize=True)
def take(src, names, sub, size, sat, bri):
    d=os.path.join(DST,sub); os.makedirs(d,exist_ok=True)
    done=set()
    for n in names:
        g=json.load(open(os.path.join(src,n+'.gltf')))
        keep_tex=set()
        for m in g.get('materials',[]):
            m.pop('normalTexture',None); m.pop('occlusionTexture',None); m.pop('emissiveTexture',None)
            pbr=m.setdefault('pbrMetallicRoughness',{})
            pbr.pop('metallicRoughnessTexture',None)
            pbr['metallicFactor']=0.0; pbr['roughnessFactor']=0.9
            if 'baseColorTexture' in pbr: keep_tex.add(pbr['baseColorTexture']['index'])
        # re-index textures/images
        texs=g.get('textures',[]); imgs=g.get('images',[])
        new_t=[]; new_i=[]; tmap={}; imap={}
        for ti in sorted(keep_tex):
            t=texs[ti]; si=t['source']
            if si not in imap:
                imap[si]=len(new_i); new_i.append(dict(imgs[si]))
            nt=dict(t); nt['source']=imap[si]; tmap[ti]=len(new_t); new_t.append(nt)
        for m in g.get('materials',[]):
            pbr=m['pbrMetallicRoughness']
            if 'baseColorTexture' in pbr: pbr['baseColorTexture']['index']=tmap[pbr['baseColorTexture']['index']]
        if new_t: g['textures']=new_t; g['images']=new_i
        else: g.pop('textures',None); g.pop('images',None)
        for im in new_i:
            u=im['uri']
            if u not in done:
                darken(os.path.join(src,u), os.path.join(d,u), size, sat, bri); done.add(u)
        for b in g.get('buffers',[]):
            shutil.copy(os.path.join(src,b['uri']), os.path.join(d,b['uri']))
        json.dump(g,open(os.path.join(d,n+'.gltf'),'w'),separators=(',',':'))
take(SRC_P, PROPS, 'props', 1024, .45, .72)
take(SRC_N, NATURE, 'nature', 1024, .3, .5)
