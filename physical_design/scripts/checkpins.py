import re,sys
from pathlib import Path
for file in sys.argv[1:]:
 s=Path(file).read_text()
 section=s.split('\nPINS ')[1].split('END PINS')[0]
 pins=dict(re.findall(r'^- (\S+)(.*?);',section,re.S|re.M))
 signal={n for n,p in pins.items() if 'USE SIGNAL' in p or 'USE CLOCK' in p}
 exp={'clk','rstn','viterbi_enable','output_done'}|{f'input_data[{i}]' for i in range(16)}|{f'output_data[{i}]' for i in range(8)}
 assert signal==exp,signal^exp
 missing=[n for n,p in pins.items() if 'LAYER' not in p or not re.search(r'\+ (FIXED|PLACED) ',p)]
 print(file,len(signal),'signals',len(pins),'ports, missing geometry',missing)
 assert not missing
 if '\nNETS ' in s:
  nets=dict(re.findall(r'^- (\S+)(.*?);',s.split('\nNETS ')[1].split('END NETS')[0],re.M|re.S))
  for n in signal:
   assert '( PIN '+n+' )' in nets[n] and re.search(r'\+ (ROUTED|FIXED) ',nets[n]),n
  print('All external signals have routed wires.')
