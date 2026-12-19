from pathlib import Path as P
import re,json,sys,hashlib
def sdc(p):
 def norm(l):
  if l.startswith("set_false_path"):return re.sub(r"\{([^{} ]+/RN)\}",r"\1",l)
  if not l.startswith('set_multicycle_path'):return l
  return re.sub(r'\{(?:\{[^{}]+\} *)+\}',lambda m:'{'+ ' '.join(sorted(m[0][1:-1].split()))+'}',l)
 return sorted(norm(l.strip()) for l in p.read_text().splitlines() if l.strip() and not l.startswith('#'))
def cells(p):
 s=p.read_text().replace(chr(92),'')
 return {n:m for m,n in re.findall(r'^\s*([A-Z][A-Z0-9_]+)\s+(\S+)\s*\(',s,re.M)}
def placed(p):
 s=p.read_text().replace(chr(92),'')
 return {n:(m,int(x),int(y),o) for n,m,x,y,o in re.findall(r'^- (\S+) (\w+) [^;\n]*\+ (?:FIXED|PLACED) \( (\d+) (\d+) \) (\w+)',s,re.M)}
d=P(sys.argv[1])
src=P(sys.argv[2])
r=d/'reports'
top=cells(d/'routed.v')
loc=placed(d/'routed.def')
regions={n:tuple(map(int,(x,y,u,v))) for n,x,y,u,v in re.findall(r'^- (\w+) \( (\d+) (\d+) \) \( (\d+) (\d+) \) \+ TYPE FENCE', (d/'routed.def').read_text(),re.M)}
assert len(regions)==5
for b,(x,y,u,v) in regions.items():
 view=src/b
 path=P('audit/small',b) if (view/'floor.tcl').exists() else P('audit/orig/blocks',b)
 lef=next(view.glob('abstract.lef' if (view/'abstract.lef').exists() else 'outputs_hybrid.lef')).read_text()
 assert 'CLASS BLOCK' in lef
 assert tuple(round(float(z)*1000) for z in re.search(r'SIZE ([\d.]+) BY ([\d.]+)',lef).groups())==(u-x,v-y)
 inst={n[len(b)+1:]:m for n,m in top.items() if n.startswith(b+'/')}
 assert inst==cells(next(view.glob('*routed.v')))
 print(b,len(inst),end=' ')
 if not (path/'routed.def').exists() and not (view/'floor.tcl').exists():path=view
 if (path/'routed.def').exists():
  orig=placed(path/'routed.def')
  bad=[]
  for n in inst:
   m,a,c,o=orig[n]
   if loc[b+'/'+n]!=(m,x+a,y+c,o):bad.append(n)
  print('placement differences',len(bad),bad[:3])
  assert not bad, (b,bad[:3])
 else:raise FileNotFoundError(path/'routed.def')
print('SDC identical',sdc(P('reference.sdc'))==sdc(r/'native.sdc'))
assert sdc(P('reference.sdc'))==sdc(r/'native.sdc')
