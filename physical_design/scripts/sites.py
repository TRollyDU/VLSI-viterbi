"""Site indices -> Innovus placement constraints. One row is 4.14 um."""
from pathlib import Path as P
import csv
for f in sorted([*P('blocks').glob('asp*/sites.csv'),*P('hard').glob('A?/sites.csv')]):
    lines=[]
    used=set()
    for r in csv.DictReader(f.open()):
        name=r['instance']; column=int(r['site']);row=int(r['row'])
        assert name not in used and column>=0 and row>=0
        used.add(name)
        orientation='mx' if row%2==0 else 'r0'
        lines.append('place_inst {%s} %.3f %.3f %s -fixed\n'%(name,column*.46,.23+row*4.14,orientation))
    f.with_name('exact.tcl').write_text(''.join(lines))
    print(f.parent,len(lines),'instances')

