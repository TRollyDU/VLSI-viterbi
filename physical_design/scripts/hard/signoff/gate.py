from pathlib import Path
import re,os
root=Path('..')
lib=(root/'pdk/lib/sky130_ss_1.62_125_nldm.lib').read_text()
blocks={p.split(')')[0]:p for p in lib.split('  cell (')[1:]}
net=Path('routed.v').read_text()
cells=set(re.findall(r'^\s*([A-Z][A-Z0-9_]+)\s+[^\s]+\s*\(',net,re.M))
models=[]
for cell in sorted(cells):
    if cell.startswith(('TLATSRX','ICGX','SDFF')):
        path=root/'ICGX1.v' if cell.startswith('ICG') else root/(cell[:-1]+'1.v')
        models.append(path.read_text().replace(cell[:-1]+'1',cell))
        continue
    if cell.startswith(('DFFX','DFFRX','DFFSX')):
        m=cell[:-1]+'1'
        ref=(root/'lib_complete.v').read_text().split('module '+m.replace('DFFSX','DFFRX')+'(')[1].split('endmodule')[0]
        if cell.startswith('DFFSX'):ref=ref.replace('RN','SN').replace("1'b0","1'b1")
        models.append('module '+cell+'('+ref+'endmodule')
        continue
    ps=blocks[cell].split('    pin (')[1:]
    inputs=[];outputs=[];eq=[]
    for p in ps:
        pin=p.split(')')[0]
        if 'direction : input;' in p:
            inputs.append(pin)
        elif 'direction : output;' in p:
            outputs.append(pin)
            expr=re.search(r'function\s*:\s*"([^"]+)"',p)[1]
            assert re.fullmatch(r'[A-Za-z0-9_() !+*^]+',expr),expr
            eq.append('assign '+pin+' = '+expr.replace('*',' & ').replace('+',' | ').replace('!','~')+';')
    assert outputs,cell
    models.append('module '+cell+'('+','.join(['input wire '+i for i in inputs]+['output wire '+o for o in outputs])+');\n'+'\n'.join(eq)+'\nendmodule')
Path('cells.v').write_text('\n'.join(models)+'\n')
