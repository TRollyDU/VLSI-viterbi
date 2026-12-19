"""Extend OU access wires down by 20 nm after the PG spacing ECO."""
import re
from pathlib import Path
s=Path('before_patch.def').read_text()
nets=[]
for bit,x,y in [(2,67620,3280),(5,73600,16090),(6,76360,5110)]:
    name='trace[%d]'%bit
    net=re.search(r'(?m)^- '+re.escape(name)+r'\n[^;]+;',s)[0]
    mark='met2 ( %d %d 0 )'%(x,y)
    if net.count(mark)!=1:raise RuntimeError('inspect new access point on '+name)
    nets.append(net.replace(mark,'met2 ( %d %d 0 )'%(x,y-20)))
Path('patch.def').write_text(s[s.index('VERSION '):s.index('UNITS DISTANCE')]+'UNITS DISTANCE MICRONS 1000 ;\nNETS 3 ;\n'+'\n'.join(nets)+'\nEND NETS\nEND DESIGN\n')
