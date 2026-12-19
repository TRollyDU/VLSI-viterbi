from pathlib import Path as P
import re
sdf=P('postroute.sdf').read_text()
macros=P('macros.v').read_text()
bodies={}
for b in sdf.split('(CELLTYPE')[1:]:
 name=b.split('"')[1]
 if name[0].islower() and name!='viterbi_top':bodies[name]=b
core=P('cells.v').read_text()
used=set(re.findall(r'^\s*([A-Z]\w+)\s+\S+\s*\(',P('routed.v').read_text(),re.M))
P('core.v').write_text('\n'.join(b+'endmodule' for b in core.split('endmodule') if b.strip() and re.search(r'module (\w+)',b)[1] in used))
P('inside.v').write_text('\n'.join(b+'endmodule' for b in core.split('endmodule') if b.strip() and re.search(r'module (\w+)',b)[1] not in used))
src=P('../../models.py').read_text().replace("if name=='viterbi_top'","if name[0].islower()").replace("'cells.v'","'core.v'")
exec(src)
for typ in re.findall(r'module (\w+)\(',core):
    macros=re.sub(r'(?m)^(\s*)'+typ+r'\s+',r'\1inner_'+typ+' ',macros)
out=['\n'+re.sub(r'module (\w+)\(', r'module inner_\1(',core)]
for name,b in bodies.items():
 body=re.search(r'module '+name+r'\s*\(.*?endmodule',macros,re.S)[0]
 out.append(body.replace('module '+name,'module impl_'+name,1))
 decl=re.findall(r'^   (input|output) (\[[^]]+\] )?(\w+);',body,re.M)
 out.append(body.split(';')[0]+';')
 args=[]
 for direction,bus,p in decl:
    out.append(direction+' '+bus+p+';')
    args.append('.'+p+'('+p+')')
 out.append('reg notifier; always @(notifier) $display("TIMING_NOTIFIER %m %0t",$time);')
 out.append('impl_'+name+' impl('+','.join(args)+');')
 if name in ['iu','re_bank','result_bank']:out.append('wire sample_enabled = rst_n & synced_i;')
 out.append('specify')
 for x,y in re.findall(r'\(IOPATH (\S+) (\S+) ',b):
    out.append(f'({x} => {y}) = (0,0);')
 for typ,ds,dp,cs,cp in re.findall(r'\((SETUPHOLD|RECREM) \((\w+) (\S+)\) \((\w+) (\S+)\)',b):
    evt=[cs+' '+cp,ds+' '+dp]
    if typ=='RECREM':evt.reverse()
    elif typ=="SETUPHOLD" and "input rst_n;" in body: evt[0]+=" &&& "+("sample_enabled" if name in ("iu","re_bank","result_bank") else "rst_n")
    out.append('$'+typ.lower()+'('+','.join(evt)+',0,0,notifier);')
 for edge,sig in re.findall(r'\(WIDTH \((\w+) (\S+)\)',b):
    out.append(f'$width({edge} {sig},0,0,notifier);')
 out.append('endspecify\nendmodule')
P('timed_cells.v').write_text(P('timed_cells.v').read_text()+'\n'+'\n'.join(out)+'\n')
