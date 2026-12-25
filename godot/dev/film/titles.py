import os
from PIL import Image,ImageDraw,ImageFont,ImageFilter
F=os.path.dirname(os.path.abspath(__file__))+'/../../fonts/'; os.chdir(os.environ.get('FILM', F+'../../build/film'))
def line(im,t,font,size,track,y,col=(226,222,212),a=255):
    f=ImageFont.truetype(F+font,size); w=[f.getlength(c) for c in t]; W=sum(w)+track*(len(t)-1); x=(im.width-W)/2; d=ImageDraw.Draw(im)
    for c,q in zip(t,w): d.text((x,y),c,font=f,fill=(*col,a),anchor='ls'); x+=q+track
def new(): return Image.new('RGBA',(1920,804),(0,0,0,0))
i=new(); line(i,'SOMEONE HAS TO BURN','EBGaramond-Regular.ttf',50,22,420); i.save('t_burn.png')
i=new(); line(i,'WHO WERE YOU, BEFORE THE BOOK?','EBGaramond-Regular.ttf',34,12,190); i.save('t_who.png')
i=new(); line(i,'LEDGER OF THE DEAD','Cinzel-Bold.ttf',92,26,420); i.save('t_title.png')
i=new(); line(i,'WRITE CAREFULLY','EBGaramond-Regular.ttf',30,14,510,(170,166,156)); i.save('t_tag.png')
i=Image.new('RGBA',(1920,60),(0,0,0,0)); line(i,'Music: “Monomyth: The Encounter” and “Time and Space” by Scott Buckley, edited, CC BY 4.0, scottbuckley.com.au','EBGaramond-Regular.ttf',15,.6,36,(128,125,118)); i.save('t_music.png')
