from pathlib import Path
import re, sys
family=sys.argv[1]
text=Path('import.def').read_text()
lo_x,lo_y,hi_x,hi_y=(int(v) for v in re.search(r'^DIEAREA\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)',text,re.M).groups())
p,g=('VPWR','VGND') if family=='hd' else ('VDD','VSS')
lines={}
section=re.search(r'^SPECIALNETS .*?^END SPECIALNETS',text,re.M|re.S)[0]
for net in (p,g):
    part=re.search(r'^-\s+'+re.escape(net)+r'\s.*?^\s*;',section,re.M|re.S)[0]
    exact=re.compile(r'\bmet4\s+(\d+)\s+\+\s+SHAPE\s+STRIPE\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)\s+\(\s*(\*|-?\d+)\s+(-?\d+)\s*\)')
    stripes=set()
    for w,x,y0,x1,y1 in exact.findall(part):
        if x1 not in ('*',x):
            continue
        x,y0,y1,w=map(int,(x,y0,y1,w))
        if abs(y0-y1)>=8000:
            stripes.add((x,min(y0,y1),max(y0,y1),w))
    assert len(stripes)>=5,(net,stripes)
    lines[net]=sorted(stripes)
xs={p:lo_x+800,g:hi_x-800}
wire_width=1600
m=lambda v:'%.3f'%(v/1000)
out=[]
def rect(net,layer,x0,y0,x1,y1):
    out.append('create_shape -net %s -layer %s -shape stripe -status fixed -rect {%s}'%(net,layer,' '.join(map(m,(x0,y0,x1,y1)))))
def via(net,x,y):
    out.append('create_via -net %s -via_def M4M5_PR -shape stripe -status fixed -location {%s %s}'%(net,m(x),m(y)))
ypairs={}
for net in (p,g):
    queue=sorted(lines[net],key=lambda a:a[2])
    set_y=[]
    while queue:
        top=queue[0][2]
        chosen=[a for a in queue if a[1]<=top-3600]
        base=max(a[1] for a in chosen)+2000
        y=(base+top)//2 + (-1800 if net==p else 1800)
        if family=='hd' and net==p and y>=30000:
            y-=2200
        y=5*round(y/5)
        assert all(y0+800<=y<=y1-800 for _,y0,y1,_ in chosen)
        set_y.append(y)
        queue=[a for a in queue if a not in chosen]
        minx=min([xs[net], *(x for x,*_ in chosen)])-800
        maxx=max([xs[net], *(x for x,*_ in chosen)])+800
        rect(net,'met5',minx,y-800,maxx,y+800)
        for x in sorted({xs[net], *(x for x,*_ in chosen)}):
            via(net,x,y)
    ypairs[net]=set_y
    x=xs[net]
    row_base=1360 if family=='hd' else 460
    row_height=2720 if family=='hd' else 4140
    bottom=max(lo_y+100,row_base + (row_height if net==g else 0)-590)
    rect(net,'met4',x-300,bottom,x+300,max(set_y)+590)
    out.append('create_pg_pin -name %s -net %s -geometry {met4 %s %s %s %s}'%(net,net,m(x-300),m(min(set_y)-590),m(x+300),m(min(set_y)+590)))
assert all(abs(a-b)>=3200 for a in ypairs[p] for b in ypairs[g]),ypairs
Path('pg.tcl').write_text('\n'.join(out)+'\n')
print({n:{'stripes':len(lines[n]),'bridge_y_um':[m(y) for y in ys]} for n,ys in ypairs.items()})
