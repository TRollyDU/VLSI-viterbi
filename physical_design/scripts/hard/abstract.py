from pathlib import Path as P
import re
tech=next(P('pdk/lef').glob('*.tlef')).read_text()
vias={}
for name,body in re.findall(r'^VIA (\w+) DEFAULT(.*?)^END ',tech,re.M|re.S):
 vias[name]=[(l,list(map(float,r.split()))) for l,r in re.findall(r'LAYER (\w+) ;\s+RECT (.*?) ;',body)]
for f in P().glob('asp*/cut.lef'):
 if not f.parent.name.startswith('asp'):continue
 t=f.read_text()
 raw=(P('../blocks')/f.parent/'routed.def').read_text().split('\nNETS ')[1].split('END NETS')[0]
 obs={}; pins={}; pin=None
 def rect(l,a,b,c,d):
    if l in ('met1','via'):return
    dest=pins.setdefault(pin,{}) if pin and l.startswith('met') else obs
    dest.setdefault(l,set()).add(tuple(round(i,4) for i in (a,b,c,d)))
 for line in raw.splitlines():
    if line.startswith('- '):pin=None
    if '( PIN ' in line:pin=line.split('( PIN ')[1].split()[0]
    line=line.replace(" VIRTUAL "," ")
    if not re.search(r'(NEW|ROUTED) met',line):continue
    m=re.search(r'(met\d) \( (\d+) (\d+)(?: \d+)? \)(?: \( (\d+|\*) (\d+|\*)(?: \d+)? \))?(?: (M\w+))?$',line.strip())
    if " RECT " in line:
        l=line.split(" (")[0].split()[-1]; x,y,a,b,c,d=[int(z)/1000 for z in line.split() if z.lstrip("-").isdigit()];rect(l,x+a,y+b,x+c,y+d);continue
    assert m,line
    l,x,y,a,b,v=m.groups()
    x,y=int(x)/1000,int(y)/1000
    X=x if a in (None,'*') else int(a)/1000
    Y=y if b in (None,'*') else int(b)/1000
    h=.8 if l=='met5' else (.07 if l=='met2' else .15)
    if a:rect(l,min(x,X)-h,min(y,Y)-h,max(x,X)+h,max(y,Y)+h)
    if v:
        for la,(p,q,r,s) in vias[v]:rect(la,X+p,Y+q,X+r,Y+s)
 pin=None
 for pn,shapes in pins.items():
    part=t.split('  PIN '+pn+'\n')[1].split('  END '+pn+'\n')[0]
    assert '    PORT\n' in part,(pn,f)
    q=''
    for ll,rs in sorted(shapes.items()):
        q+='      LAYER '+ll+' ;\n'
        for rr in sorted(rs):q+='        RECT '+' '.join('%.4f'%z for z in rr)+' ;\n'
    t=t.replace('  PIN '+pn+'\n'+part+'  END '+pn+'\n','  PIN '+pn+'\n'+part.replace('    END\n',q+'    END\n',1)+'  END '+pn+'\n')
 prefix,tail=t.split('  OBS\n',1)
 tail=re.sub(r'    LAYER met2 ;.*?(?=    LAYER met3 ;)','',tail,flags=re.S)
 pg=tail.split('    LAYER met3 ;')[1].split('    LAYER')[0]
 for rr in re.findall(r'RECT ([^;]+) ;',pg):
    a,b,c,d=map(float,rr.split());rect('met2',a,b,c,d)
 t=prefix+'  OBS\n'+tail
 extra='' 
 for la,rs in sorted(obs.items()):
    extra+='    LAYER '+la+' ;\n'
    for rr in sorted(rs):extra+='      RECT '+' '.join('%.4f'%z for z in rr)+' ;\n'
 t=t.replace('  OBS\n','  OBS\n'+extra).replace('FULLDRC LAYER met3 LAYER met5','FULLDRC LAYER met2 LAYER met3 LAYER met4 LAYER met5')
 (f.parent/'access.lef').write_text(t)
 print(f,len(obs.get('met5',[])))

from pathlib import Path as P
import re
for b in [f.parent.name for f in P().glob("asp*/access.lef")]:
 lef=(P(b)/'access.lef').read_text()
 t=next((P('../blocks')/b).glob('*.antenna.lef')).read_text()
 for pin,body in re.findall(r'^  PIN (\S+) *\n(.*?)^  END ',t,re.M|re.S):
    key='  END '+pin+'\n'
    assert key in lef
    lef=lef.replace(key,body+key)
 (P(b)/'antenna.lef').write_text(lef)
 print(b,lef.count('ANTENNAGATEAREA'))
