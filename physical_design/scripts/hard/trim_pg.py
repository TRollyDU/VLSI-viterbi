from pathlib import Path
import json,re,sys

base=Path(sys.argv[1])
family=sys.argv[2]
text=(base/'routed.def').read_text()
report=(base/'reports/power_ground_details.rpt').read_text()
pattern=r'^Net (VDD|VSS|VPWR|VGND): dangling Wire at \(([-\d.]+), ([-\d.]+)\) \(([-\d.]+), ([-\d.]+)\) on layer:\s+(met\d)'
targets={}
for net,x,y,x1,y1,layer in re.findall(pattern,report,re.M):
    if (x,y)==(x1,y1):
        targets.setdefault(net, set()).add((layer,round(float(x)*1000),round(float(y)*1000)))

import os
root=Pth=Path(os.environ["RTL_ROOT"])
masters={}
for f in (root/"pdk/lef").glob("*.lef"):
 for n,w in re.findall(r"\bMACRO\s+(\w+).*?\bSIZE\s+([0-9.]+)\s+BY",f.read_text(),re.S):
  masters[n]=round(float(w)*1000)
spans={}
for n,m,x,y in re.findall(r"^-\s+(\S+)\s+(\S+)\s+[^;\n]*\+\s+(?:FIXED|PLACED)\s*\(\s*(-?\d+)\s+(-?\d+)\s*\)",text,re.M):
 if (not n.startswith(("u_bmu/","u_iu/","u_re/","u_pm/","u_comb/","u_dec/","u_ou/")) ) and int(y) in [230+4140*i for i in range(9)] and m in masters:
  x,y=int(x),int(y)
  for rail in [y,y+4140]:
   spans.setdefault(rail,[]).extend([x,x+masters[m]])

patched=[]
unmatched=[]
seg=re.compile(r'^(.*?\b(met[1-5])\s+(\d+)\s+\+\s+SHAPE\s+\S+\s*)\(\s*(-?\d+)\s+(-?\d+)\s*\)\s+\(\s*(\*|-?\d+)\s+(\*|-?\d+)\s*\)(.*)$')
for net,points in targets.items():
    part=re.search(r'^-\s+'+net+r'\s.*?^\s*;',text[text.index('\nSPECIALNETS '):],re.M|re.S)
    ptext=part[0]
    vias=[]
    for x,y,dev in re.findall(r'\(\s*(-?\d+)\s+(-?\d+)\s*\)\s+(\S+)',ptext):
        hit=re.match(r'M([1-4])M([2-5])_',dev)
        if hit:
            vias.append((int(x),int(y),{'met'+hit[1],'met'+hit[2]}))
    output=[]
    remaining=set(points)
    for line in ptext.splitlines():
        match=seg.match(line)
        if not match:
            rect=re.match(r'^(.*?\+ RECT\s+(met[1-5])\s*)\(\s*(-?\d+)\s+(-?\d+)\s*\)\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)(.*)$',line)
            if rect:
                pre,layer,x0,y0,x1,y1,tail=rect.groups()
                x0,y0,x1,y1=map(int,(x0,y0,x1,y1))
                if y1-y0>x1-x0:
                    x=(x0+x1)//2
                    ys=sorted({vy for vx,vy,layers in vias if layer in layers and x0<=vx<=x1 and y0<=vy<=y1})
                    edge=(layer,x,y0)
                    if ys and edge in remaining and ys[0]-y0>=100:
                        new=ys[0]
                        line=f'{pre}( {x0} {new} ) ( {x1} {y1} ){tail}'
                        patched.append([net,edge,[x0,new],[x1,y1]])
                        remaining.remove(edge)
            output.append(line)
            continue
        prefix,layer,width,xa,ya,xb,yb,suffix=match.groups()
        a=(int(xa),int(ya))
        b=(a[0] if xb=='*' else int(xb), a[1] if yb=='*' else int(yb))
        if a==b or (a[0]!=b[0] and a[1]!=b[1]):
            output.append(line)
            continue
        axis=int(a[0]==b[0])
        fixed=a[1-axis]
        lo,hi=sorted((a[axis],b[axis]))
        anchors=sorted({(y if axis else x) for x,y,layers in vias if
                        layer in layers and abs((x if axis else y)-fixed) <= (int(width)//2-1 if layer=="met4" and axis else 0) and lo <= (y if axis else x) <= hi})
        if layer=='met1' and axis==0 and fixed in spans:
            anchors.extend(x for x in (min(spans[fixed]),max(spans[fixed])) if lo<=x<=hi)
            anchors.sort()
        found=[]
        for end in (a,b):
            target=(layer,*end)
            if target in remaining:
                rest=[c for c in anchors if abs(c-end[axis])>=100]
                if not rest:
                    continue
                new=min(rest,key=lambda c:abs(c-end[axis]))
                if abs(new-end[axis])>=int(width)//2:
                    found.append((target,new))
        if found:
            aa=list(a)
            bb=list(b)
            for target,new in found:
                if target[1:]==a:
                    aa[axis]=new
                else:
                    bb[axis]=new
            if (aa[axis]-bb[axis])*(a[axis]-b[axis])>0:
                line=f'{prefix}( {aa[0]} {aa[1]} ) ( {bb[0]} {bb[1]} ){suffix}'
                for target,new in found:
                    patched.append([net,target,aa,bb])
                    remaining.remove(target)
        output.append(line)
    unmatched.extend((net,p) for p in sorted(remaining))
    text=text.replace(ptext,'\n'.join(output),1)
Path('trim_pg.def').write_text(text)
Path('trim_pg_changes.json').write_text(json.dumps({'trimmed':patched,'unmatched':unmatched},indent=2)+'\n')
print(f'trimmed={len(patched)} unmatched={len(unmatched)}')
