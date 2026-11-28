import random, sys
random.seed(1701)
O,P,L,B,R,G,I="#ff9900","#ffcc99","#cc99cc","#9999ff","#cc6666","#ffcc66","#99ccff"
W,FH=1512,982
TOP=40
H=FH-TOP
s=[f'<svg xmlns="http://www.w3.org/2000/svg" width="{W*2}" height="{FH*2}" viewBox="0 0 {W} {FH}">',
 '<rect width="100%" height="100%" fill="#000"/>',
 '<style>text{font-family:Antonio;font-weight:700}</style>', f'<g transform="translate(0,{TOP})">']
def rect(x,y,w,h,c,label=None,rx=0):
    s.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" fill="{c}" rx="{rx}"/>')
    if label: s.append(f'<text x="{x+w-8}" y="{y+h-8}" font-size="17" text-anchor="end" fill="#000">{label}</text>')
# top elbow
s.append(f'<path d="M20,300 L20,90 A70,70 0 0 1 90,20 L640,20 L640,58 L210,58 A40,40 0 0 0 170,98 L170,300 Z" fill="{O}"/>')
s.append(f'<text x="160" y="290" font-size="17" text-anchor="end" fill="#000">01-1701</text>')
x=650
for w,c in [(160,L),(90,P),(180,B),(60,R)]:
    rect(x,20,w,38,c); x+=w+10
s.append(f'<text x="{W-70}" y="57" font-size="50" text-anchor="end" fill="{O}" letter-spacing="2">LCARS 47174</text>')
rect(W-60,20,40,38,O,rx=19)
# left column
y=310
for h,c,lab in [(70,P,"02-2366"),(130,L,"03-4729"),(50,B,"04-1031"),(100,R,"05-7418"),(46,G,"06-0047")]:
    rect(20,y,150,h,c,lab); y+=h+8
# bottom elbow
y0=y
s.append(f'<path d="M20,{y0} L170,{y0} L170,{H-98} A40,40 0 0 0 210,{H-58} L640,{H-58} L640,{H-20} L90,{H-20} A70,70 0 0 1 20,{H-90} Z" fill="{L}"/>')
s.append(f'<text x="160" y="{y0+26}" font-size="17" text-anchor="end" fill="#000">07-3054</text>')
x=650
for w,c in [(110,O),(200,P),(60,B),(140,L)]:
    rect(x,H-58,w,38,c); x+=w+10
rect(W-60,H-58,40,38,B,rx=19)
s.append(f'<text x="{W-70}" y="{H-21}" font-size="30" text-anchor="end" fill="{P}">STARDATE 47634.4</text>')
# data readout grid
cols=[I,P,O,L,B]
for r in range(7):
    for c in range(8):
        v="".join(random.choice("0123456789") for _ in range(random.choice([2,3,4,5,6])))
        col=random.choice(cols) if random.random()<.85 else "#ffffff"
        s.append(f'<text x="{W-60-c*78}" y="{110+r*24}" font-size="18" text-anchor="end" fill="{col}" opacity=".85">{v}</text>')
s.append('</g></svg>')
open(sys.argv[1],"w").write("\n".join(s))
