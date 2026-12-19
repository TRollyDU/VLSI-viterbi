"""Expand named Genus instances and apply the recorded physical ECOs."""
import re, json, sys, hashlib
from pathlib import Path
P = Path
blocks = 'controller history io_reset metric_norm traceback'.split()

def flatten(text, top, children=None):
    text = re.sub(r'//[^\n]*|/\*.*?\*/', '', text, flags=re.S)
    modules = dict(re.findall(r'\bmodule\s+(\w+)(.*?)endmodule', text, re.S))
    cells = {}
    def expand(mod, path, port):
        def net(v):
            v = v.strip().lstrip('\\')
            base, _, bit = v.partition('[')
            if base in port:
                val = port[base]
                if val.startswith('{'):
                    return val[1:-1].split(',')[-1-int(bit[:-1])].strip()
                if ':' in val:
                    start = int(val.split(':')[1][:-1])
                    return val.split('[')[0]+'['+str(start+int(bit[:-1]))+']'
                return val+('['+bit if bit else '')
            return v if "'" in v else path+v
        for typ, inst, args in re.findall(r'^\s*(\w+)\s+(\S+?)\s*\(\s*(\..*?)\)\s*;',modules[mod],re.M|re.S):
            name = path+inst.lstrip('\\')
            pins = {k:net(v) for k,v in re.findall(r'\.(\w+)\s*\(([^()]*)\)',args)}
            if typ in modules:
                expand(typ,name+'/',pins)
            elif children and typ in children:
                for sub,(kind,wires) in children[typ].items():
                    cells[name+'/'+sub] = [kind,{k:net2(v,name,pins) for k,v in wires.items()}]
            else:
                cells[name] = [typ,pins]
    def net2(v,name,pins):
        base, _, bit = v.partition('[')
        if base not in pins:
            return v if "'" in v else name+'/'+v
        val = pins[base]
        if val.startswith('{'):
            return val[1:-1].split(',')[-1-int(bit[:-1])].strip()
        if ':' in val:
            return val.split('[')[0]+'['+str(int(val.split(':')[1][:-1])+int(bit[:-1]))+']'
        return val+('['+bit if bit else '')
    expand(top,'',{})
    return cells

def digest(obj):
    return hashlib.sha256(json.dumps(obj,sort_keys=True).encode()).hexdigest()

def modify(cells,recipe):
    if digest(cells)!=recipe['before']:
        raise ValueError("Mapping changed. Check RTL, Genus version, SDC and auto_ungroup.")
    for name in recipe['remove']:
        del cells[name]
    cells.update(recipe['insert'])
    for name,kind in recipe['resize'].items():
        cells[name][0]=kind
    for name,pins in recipe['rewire'].items():
        cells[name][1].update(pins)
    if digest(cells)!=recipe['after']:
        raise ValueError("Post-ECO pin or cell mismatch")
    return cells

def render(cells,recipe):
    # Keep instance and pin order stable for deterministic Innovus import.
    lines=[recipe['declarations']]
    def escaped(name):
        return '\\'+name+' ' if '/' in name else name
    for name,pins in recipe['order'].items():
        kind,ports=cells[name]
        assert set(pins)==set(ports)
        instance = '\\'+name+' ' if '/' in name or '[' in name else name
        args=',\n\t'.join('.'+k+'('+escaped(ports[k])+')' for k in pins)
        lines.append('   '+kind+' '+instance+' (\n\t'+args+');')
    return '\n'.join(lines)+'\nendmodule\n'

def build(raw,flow,recipes,top):
    children={}
    for b in blocks+['top']:
        recipe=json.loads((recipes/(b+'.json')).read_text())
        if b=='top':
            src=flatten((flow/'wrapper.v').read_text(),'viterbi_top',children)
            out=top
        else:
            mapped=(raw/b/'mapped.v').read_text()
            src=flatten(mapped,b)
            out=flow/'small'/b/'netlist.v'
        cells=modify(src,recipe)
        children[b]=cells
        result=mapped if b=='controller' else render(cells,recipe)
        if flatten(result,'viterbi_top' if b=='top' else b)!=cells:
            raise ValueError('Writer mismatch '+b)
        out.write_text(result)
        print(b,len(cells),digest(cells))

if __name__=='__main__':
    build(*map(P,sys.argv[1:]))

