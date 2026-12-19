"""Check the controller, clock gate loads and drive sizes against design 03."""
import re,sys
from pathlib import Path
def extract(f):
    s=Path(f).read_text().replace(chr(92),'')
    cells={}
    for m,n,p in re.findall(r'^\s*([A-Z]\w*)\s+(\S+)\s*\((.*?)\);',s,re.S|re.M):
        cells[n]=(m,dict(re.findall(r'\.(\w+)\s*\(\s*([^\s)]+)',p)))
    return cells
ref=extract(sys.argv[1])
top=extract(sys.argv[2])
for driver,gate,branch in [("drive_s2","shift_gate","shift_ck"),("drive_s3","shift_east","shift_east_ck")]:
    if driver in top:
        m,p=top[driver]
        assert m=="CLKBUFX8" and p["Y"]==branch and p["A"]==top[gate][1]["ECK"]
        print(driver,"verified buffer on",branch)
        top[gate][1]["ECK"]=branch
for n in ['result_gate','result_west','shift_gate','shift_east','top_step','top_clk_tail','top_finish','result_request','finish_inv']:
    assert ref[n]==top[n],(n,ref[n],top[n])
    print(n,top[n])
for net,size in [('shift_ck',6),('shift_east_ck',6),('result_ck',4),('result_west_ck',4)]:
    def loads(d):
        return {n:p['D'] for n,(m,p) in d.items() if m.startswith('DFF') and p.get('CK')==net}
    a,b=loads(ref),loads(top)
    print(net,len(a),len(b),'same flop set',a.keys()==b.keys())
    assert a.keys()==b.keys() and len(a)==size
    if net.startswith('shift'):assert a==b,(a,b)
def controller(c):return {n:v for n,v in c.items() if n.startswith('controller/')}
assert controller(top)==controller(ref) and len(controller(top))==21
print('Matched controller 21/21')
