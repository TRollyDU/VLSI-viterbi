"""Summarize an Innovus verification directory without modifying the design."""
import json
import re
import sys
from pathlib import Path

def collect(folder):
    reports = folder / 'reports'
    logs = folder if (folder / 'innovus_console.log').exists() else reports
    def read(name):
        return (reports / (name+'.rpt')).read_text()
    def number(name, pattern):
        return float(re.search(pattern, read(name), re.M)[1])
    result = {mode+'_ns': number(mode, r'Slack:=\s*(-?[\d.]+)') for mode in ('setup','hold')}
    result['cell_um2'] = number('area',r'^viterbi_top\s+\d+\s+([\d.]+)')
    for line in (reports/'geometry.txt').read_text().splitlines():
        key, coords = line.split(' ',1)
        x,y,x1,y1 = map(float,coords.strip('{}').split())
        result['core_um2' if key=='core_bbox' else 'die_um2'] = round((x1-x)*(y1-y),4)
    result['power_mW'] = {v:number('power_'+v+'_view',r'^Total Power:\s+([\d.]+)') for v in ['ss','tt','ff']}
    result['power_below_1mW'] = max(result['power_mW'].values()) < 1
    log = (logs/'innovus_console.log').read_text()
    assert 'VERIFY_COMPLETE' in log and ' 0 error(s)' in log
    assert re.search(r'Total annotation coverage.*= 100%',log)
    assert 'frames=65814' in (logs/'simulation.log').read_text()
    assert 'No DRC violations' in read('drc_details')
    assert '0 Violations' in read('antenna')
    assert 'No violations found' in read('placement_details')
    for name in ['connectivity','power_ground','signal']:
        assert 'Found no problems or warnings' in read(name+'_details')
    for name in ['max_transition','max_fanout','max_capacitance','pulse_width']:
        block=read('constraints').split('Check type : '+name)[1].split('Check type')[0]
        assert 'no violat' in block.lower() and 'VIOLATED' not in block
    assert min(result['setup_ns'],result['hold_ns']) >= 0
    assert re.search(r'create_clock.*-period 5\.0+ ',(reports/'native.sdc').read_text())
    return result

if __name__ == '__main__':
    print(json.dumps(collect(Path(sys.argv[1])),indent=2))
