"""Run in the source directory. Do not declare abstract top clean just because ECO passed."""
from pathlib import Path as P
import re,csv
def read(p):return p.read_text(errors='replace')
def must(ok,label):
    if not ok:raise RuntimeError(str(label))
def passlog(p):
    s=read(p)
    must('UNIQUE input=65536 output=256' in s,p)
    if p.name=='run65536.log':must('FCOV decode=100.000000 reset=100.000000' in s,p)
    must(len(re.findall(r'(?m)^PASS frames= +65536 +max= +43 +sum= +2818048',s))==1 and not re.search(r'FAIL|Timing violation|TIMING_NOTIFIER|\*[EF],',s),p)
def physical(rep):
    checks={'drc_details':'No DRC violations','signal_details':'Found no problems','power_ground_details':'Found no problems','connectivity_details':'Found no problems','antenna':'Verification Complete: 0 Violations','placement_details':'No violations found'}
    return [key for key,val in checks.items() if val not in read(rep/(key+'.rpt'))]
rows=[]; problems=[]
for d in P('blocks').glob('asp*'):
    for f,marker in [('drc','No DRC'),('conn','Found no'),('place','No violations'),('antenna','Complete: 0')]:
        must(marker in read(d/(f+'.rpt')),d/f)
for a in ['A1']:
    top=P('hard')/a
    p=P('hard/signoff')/a
    m=P('hard/signoff/macro')/a
    passlog(P('rtl_'+a)/'run65536.log')
    passlog(p/'synth.log');passlog(p/'genus_sim/genus_check.log')
    must('No unresolved references' in read(p/'unresolved.rpt'),p)
    for name in ['postroute.sdf','routed.v']:must(read(top/name)==read(m/name),m/name)
    for stage,d,log in [('LEF',top,m),('ECO',p,p)]:
        r=d/'reports'
        errors=physical(r)
        issues=re.search(r'Total Violations\s*:\s*(\d+)',read(r/'drc_details.rpt'))
        drc=int(issues[1]) if issues else ('unknown' if 'drc_details' in errors else 0)
        if errors:problems.append((a,stage,errors))
        w=[round(1000*float(re.search(r'Slack:=\s+([-.\d]+)',read(r/(f+'.rpt')))[1])) for f in ['setup','hold']]
        must(min(w)>=0 and 'VIOLATED' not in read(r/'constraints.rpt'),(d,w))
        must('3.571' in read(r/'clocks.rpt'),r)
        df=read(d/('assembled.def' if stage=='ECO' else 'routed.def'))
        x,y=map(int,re.search(r'DIEAREA .*? \( (\d+) (\d+) \)',df).groups())
        must((x,y)==(59340 if a=='A0' else 80040,46970),d)
        if stage=='ECO':
            cell=re.search(r'(?m)^viterbi_top\s+\d+\s+([.\d]+)',read(r/'area.rpt'))[1]
            must(float(cell)<=(2580.462 if a=='A0' else 3462.199),d)
            print(a,'cell',cell,'die',x/1000,y/1000)
        for pin,n,edge in [('input_data',16,0),('output_data',8,x)]:
            coords=re.findall(r'^- '+pin+r'\[(\d+)\] \+ NET [^;]+?\+ FIXED \( (\d+) ',df,re.M)
            must(sorted((int(k),int(v)) for k,v in coords)==[(k,edge) for k in range(n)],(d,pin))
        sdf=read(log/'postroute.sdf')
        for c,mode in [('SS','MAXIMUM'),('TT','TYPICAL'),('FF','MINIMUM')]:
            f=log/c/'run.log';passlog(f);s=read(f)
            must('SDF_REQUEST '+c+' '+mode in s and s.count('Annotated = 100.00%')==2 and 'No. of Disabled Tchecks    = 0' in s and 'No. of Disabled Pathdelays = 0' in s and 'No Unannotated' in read(log/c/'stats.txt'),f)
            ports=sdf.count('(INTERCONNECT ')
            must(ports>0 and ports==read(log/c/'annotate.log').count('ABSOLUTE PORT:'),f)
            mw=''
            if stage=='ECO':
                report=read(r/('power_'+c.lower()+'_view.rpt'))
                must('Power Units = 1mW' in report and ' = 100%' in read(p/'measure.log'),p)
                mw=re.search(r'Total Power:\s+([.\d]+)',report)[1]
            rows.append([a,stage,c,*w,65536,ports,mw,drc,','.join(errors) or 'OK'])
        print(a,stage,'setup/hold ps',w,'DRC',drc,'SDF 3 x 65536 PASS','IO 16L 8R')
with open('summary.csv','w',newline='') as f:
 z=csv.writer(f);z.writerow('variant view PVT worst_setup_ps worst_hold_ps frames interconnect mW DRC physical'.split());z.writerows(rows)
if problems:print('PHYSICAL_REVIEW_REQUIRED',problems);raise SystemExit(2)
print('ALL_CHECKS_PASS')

