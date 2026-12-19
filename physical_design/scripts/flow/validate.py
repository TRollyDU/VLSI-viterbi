from pathlib import Path as P
import re,json,sys
def status(p):
 r=p/'reports'
 def read(n):return (r/(n+'.rpt')).read_text()
 t=read('constraints')
 status={}
 for k in ['setup','hold']:
  status[k]=float(re.search(r'Slack:=\s*([-\d.]+)',read(k))[1])
 for k in ['pulse_width','max_capacitance','max_transition','max_fanout']:
  region=t.split('Check type : '+k)[1].split('Check type')[0]
  status[k]='no violat' in region.lower()
 for k in ['drc','signal','power_ground','connectivity','antenna']:
  status[k]=int(re.search(r'Verification Complete\s*:?\s*(\d+)',read(k))[1])
 status['placement']='No violations found' in read('placement_details')
 status['period5']=bool(re.search(r'create_clock.*-period 5\.0+ ',(r/'native.sdc').read_text()))
 status['pass']=all(v>=0 if k in ['setup','hold'] else v==0 if type(v)==int else v for k,v in status.items())
 return status
if __name__=='__main__':
 for p in [*P('audit').glob('*/*/reports'),*P('audit/orig/blocks').glob('*/reports'),*P('.').glob('t?/reports'),*P('.').glob('t?/test/reports')]:
  if not (p/'native.sdc').exists():continue
  a=status(p.parent)
  print(str(p.parent),a['setup'],a['hold'],a['pass'],[k for k,v in a.items() if v is False or (type(v)==int and v)])
