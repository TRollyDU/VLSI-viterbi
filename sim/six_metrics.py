from pathlib import Path
import sys,re
cov=Path(sys.argv[1])
rows=['metric,bins,hits,misses']
data=(cov/'code.txt').read_text()
for name in ['Branches','Conditions','Expressions','FSM States','FSM Transitions','Statements','Toggles']:
    entries=re.findall(r'^ +'+name+r' +(\d+) +(\d+) +(\d+) +[\d.]+%',data,re.M)
    if not entries: sys.exit('Missing '+name)
    bins,hits,misses=[sum(map(int,col)) for col in zip(*entries)]
    if not bins or hits!=bins or misses: sys.exit('Incomplete '+name)
    rows.append(f'{name},{bins},{hits},{misses}')
(cov/'summary.csv').write_text('\n'.join(rows)+'\n')
print(*rows,sep='\n')
