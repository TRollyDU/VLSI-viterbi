"""Add specify paths to the release functional cells. No SDF values are changed."""
from pathlib import Path
import re
sdf=Path('postroute.sdf').read_text()
paths={}
for block in sdf.split('(CELLTYPE')[1:]:
    name=re.search(r'"(\w+)"',block)[1]
    if name=='viterbi_top': continue
    arcs=re.findall(r'^(?:\s*)(?:\(COND (\S+) )?\(IOPATH (\w+) (\w+) ',block,re.M)
    assert arcs and set(paths.setdefault(name,arcs))==set(arcs), name
out=['`timescale 1ns/100fs']
for body in Path('cells.v').read_text().split('endmodule'):
    if not body.strip(): continue
    cell=re.search(r'module (\w+)',body)[1]
    arcs=paths.pop(cell)
    checks=[]
    if cell.startswith(('DFF','ICG')):
        isgate=cell.startswith('ICG')
        pin='E' if isgate else 'D'
        edge='negedge' if isgate else 'posedge'
        rst={'DFFRX':'RN','DFFSX':'SN'}.get(cell[:-1])
        control=' &&& adacond_'+rst if rst else ''
        at=body.index('always')
        logic=body[at:]
        body=body[:at]+f'wire CK_d, {pin}_d;\nreg notifier;\n'
        for sig in ['CK',pin]+([rst] if rst else []):
            logic=re.sub(r'\b'+sig+r'\b',sig+'_d',logic)
        if rst:
            inactive='D' if rst=='RN' else 'NOT_D'
            cond='D' if rst=='RN' else '~D'
            body+=f'wire {rst}_d;\nwire adacond_{rst} = {rst};\nwire adacond_{inactive} = {cond};\n'
            checks.append(f'$recrem(posedge {rst}, posedge CK &&& adacond_{inactive}, 0, 0, notifier, , , {rst}_d, CK_d);')
            checks.append(f'$width(negedge {rst}, 0, 0, notifier);')
        for sign in ['posedge','negedge']:
            checks.append(f'$setuphold({edge} CK{control}, {sign} {pin}, 0, 0, notifier, , , CK_d, {pin}_d);')
            checks.append(f'$width({sign} CK, 0, 0, notifier);')
        storage='enable_latched' if isgate else 'IQ'
        logic += f"\nalways @(notifier) {storage} <= 1'bx;\n"
        body+=logic+'\nalways @(notifier) $display("TIMING_NOTIFIER %m %0t", $time);\n'
    out.append(body+'specify')
    for cond,src,dst in arcs:
        assert re.fullmatch(r'[A-Za-z0-9_~&|()]*',cond)
        has_cond=any(k and s==src and t==dst for k,s,t in arcs)
        prefix=f'if ({cond}) ' if cond else 'ifnone ' if has_cond else ''
        out.append(f'    {prefix}({src} => {dst}) = (0,0);')
    out.extend('    '+line for line in checks)
    out.append('endspecify\nendmodule')
assert not paths,paths
Path('timed_cells.v').write_text('\n'.join(out)+'\n')
