"""The Ledger's page: names in an old hand, some struck out."""
import os, random, sys
from PIL import Image,ImageDraw,ImageFont,ImageFilter
R=random.Random(5); W,H=2200,2800
A="Aldous Berta Corwin Dame Edric Fenna Goss Hale Isolde Joss Katrin Lorne Mabel Ned Osric Pell Quill Rowan Sabine Tobias Una Verity Wystan Agnes Bram Cuthbert Dorcas Ewan".split()
B="Marrow Thorne Ashby Vane Crake Holloway Weir Pike Sedge Lamb Fallow Graves Mott Winter Harrow Coldwell Reeve Tallow Byre Stroud Black Finch Moor".split()
W1=["drowned, the ninth of March","of the fever","buried twice","fell from the bell tower","a soldier","hanged at Weir","burned","did not come home","of hunger, in the long winter","taken by the river","a mason","no one claimed","aged seven","a midwife"]
def page(path,seed):
    R.seed(seed); im=Image.new('RGB',(W,H),(196,176,138)); px=Image.effect_noise((W//8,H//8),60).resize((W,H),Image.BICUBIC).filter(ImageFilter.GaussianBlur(14)); fine=Image.effect_noise((W,H),26)
    im=Image.composite(im,Image.new('RGB',(W,H),(150,124,86)),px.point(lambda v:max(0,min(255,(v-128)*3+150)))); im=Image.composite(im,Image.new('RGB',(W,H),(120,100,72)),fine.point(lambda v:max(0,min(255,v+70))))
    ink=Image.new('L',(W,H),0); d=ImageDraw.Draw(ink); y=150
    f=os.environ['HAND']   # a handwriting font file: La Belle Aurore (OFL)
    while y<H-150:
        s=R.randint(98,108); F=ImageFont.truetype(f,s); t=R.choice(A)+' '+R.choice(B); x=120+R.randint(-10,14); l=Image.new('L',(W,230),0); q=ImageDraw.Draw(l); q.text((x,40),t+',  '+R.choice(W1),font=F,fill=R.randint(205,255)); 
        if R.random()<.38:
            w=q.textlength(t,font=F); q.line([(x-10+i*(w+20)/12,40+s*.88+R.randint(-5,5)) for i in range(13)],fill=240,width=R.randint(5,8))
        l=l.rotate(R.uniform(-.5,.5),resample=Image.BICUBIC); ink.paste(255,(0,y-40),l.point(lambda v:v)); y+=150
    b=ink.filter(ImageFilter.GaussianBlur(5)).point(lambda v:int(v*.25)); im.paste((70,40,20),(0,0),b); im.paste((22,14,12),(0,0),ink.filter(ImageFilter.GaussianBlur(.8))); im.save(path)
OUT=os.environ.get('FILM', os.path.dirname(os.path.abspath(__file__)) + '/../../../build/film'); page(OUT+'/page_l.png',5); page(OUT+'/page_r.png',9)
