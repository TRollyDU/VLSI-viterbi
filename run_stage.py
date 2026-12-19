#!/usr/bin/env python3
import os,sys,json,subprocess,shutil,re
from pathlib import Path
root=Path(__file__).resolve().parent
stage,name=sys.argv[1:]
if stage not in ('synthesis','physical_design') or not re.fullmatch('[a-zA-Z0-9][a-zA-Z0-9_-]*',name):raise SystemExit('Invalid stage or run name')
a='Gate5'
gate=a=='Gate5'
work=root/'work'/name
logs=root/stage/'logs'/name
marker=work/'.synthesis_ok'
if stage=='synthesis' and work.exists():raise SystemExit('Existing workspace. Choose another name.')
if stage=='physical_design' and not marker.is_file():raise SystemExit('Run synthesis with this name first.')
logs.mkdir(parents=True,exist_ok=False)
if stage=='synthesis':
 for dst,src in json.loads((root/'files.json').read_text()).items():
  p=work/dst;p.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(root/src,p)
os.environ['PDK']=str(root)
def collect():
 for p in work.rglob('*'):
  if not p.is_file():continue
  r=p.relative_to(work)
  syn=('syn' in r.parts or r.parts[0] in ('controller','reset_sync','bmu','acs_pmu','re_bank','result_bank','decision','iu','changes') or p.name.startswith('genus') or p.name in ('unresolved.rpt','post_syn.v','synth.v','eco.log'))
  part='synthesis' if syn else 'physical_design'
  if p.name=='stats.txt':folder='sim/logs'
  elif p.suffix in ('.log','.cmd','.logv') or '.log.' in p.name:
   sim='sim' in r.parts or r.parts[0].startswith('rtl_') or p.name in ('run.log','sdf.log','macro.log','synth.log','gate.log','genus_check.log','xrun.log','simulation.log')
   folder='sim/logs' if sim else part+'/logs'
  elif p.suffix=='.rpt' or p.name in ('summary.csv','metrics.json','geometry.txt'):folder=part+'/reports'
  elif p.name in ('genus.v','genus.sdc','genus_net.v','mapped.v','mapped.sdc','post_syn.v','synth.v','wrapper.v','netlist.v'):folder='synthesis/outputs'
  elif p.name in ('routed.v','top.sdf','top.spef','top_hier.v','postroute.sdf','assembled.def','routed.def','native.sdc','abstract.lef','antenna.lef') or p.name.endswith('_view.lib'):folder='physical_design/outputs'
  else:continue
  dest=root/folder/name/r
  dest.parent.mkdir(parents=True,exist_ok=True)
  if not dest.exists():shutil.copy2(p,dest)
def run(*cmd):
 print('+',' '.join(cmd),flush=True)
 subprocess.run(cmd,cwd=work,check=True)
try:
 if gate:
  syn=['init.sh','sim.sh rtl','map.sh controller history io_reset metric_norm traceback','sim.sh raw','eco.sh','sim.sh syn']
  pd=['demo.sh blocks','check_blocks.sh','demo.sh seed','demo.sh assemble','demo.sh route','proof.sh','sim.sh layout','power.sh']
  for command in (syn if stage=='synthesis' else pd):run('bash',*('03_scripts/'+command).split())
 elif stage=='synthesis':run('bash','front.sh')
 else:
  run('bash','blocks.sh');run('bash','top.sh',a);run('python3','audit.py')
finally:collect()
if stage=='synthesis':marker.touch()

