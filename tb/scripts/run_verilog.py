"""Freeze and run the Verilog-2001 suite with Icarus or Questa."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys
import uuid

BLOCKS = ['tb_r_sync', 'tb_controller', 'tb_piso', 'tb_bmu', 'tb_butterfly',
          'tb_acs', 'tb_pmu', 'tb_smu', 'tb_re', 'tb_ou']
SYSTEM = ['tb_viterbi_exhaustive', 'tb_viterbi_control']


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('selection', nargs='?', default='all',
                        choices=['all', 'blocks', 'exhaustive', 'control'] + BLOCKS + SYSTEM)
    parser.add_argument('--simulator', choices=['iverilog', 'questa'], default='iverilog')
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[2]
    benches = {'all': BLOCKS + SYSTEM, 'blocks': BLOCKS,
               'exhaustive': SYSTEM[:1], 'control': SYSTEM[1:]}.get(args.selection, [args.selection])
    required = ['iverilog', 'vvp'] if args.simulator == 'iverilog' else ['vlib', 'vlog', 'vsim']
    for tool in required:
        if shutil.which(tool) is None:
            raise SystemExit('Missing simulator tool: ' + tool)
    parent = root / 'experiment/tb_runs'
    parent.mkdir(parents=True, exist_ok=True)
    run = parent / ('verilog2001_' + uuid.uuid4().hex[:12])
    run.mkdir()
    for folder in ('rtl', 'tb'):
        (run / folder).mkdir()
        for source in sorted((root / folder).glob('*.v')):
            shutil.copy2(source, run / folder / source.name)
    for script in ('generate_oracle.py', 'generate_error_vectors.py', 'run_verilog.py'):
        shutil.copy2(root / 'tb/scripts' / script, run / script)
    print('RUN ' + str(run), flush=True)
    commands = []

    def execute(command, logfile, timeout=300):
        commands.append(command)
        try:
            completed = subprocess.run(command, cwd=run, capture_output=True, text=True, timeout=timeout)
            log = completed.stdout + completed.stderr
            code = completed.returncode
        except subprocess.TimeoutExpired:
            log, code = 'FAIL: host watchdog expired\n', 124
        (run / logfile).write_text(log)
        return code, log

    if 'tb_viterbi_exhaustive' in benches:
        code, _ = execute([sys.executable, 'generate_error_vectors.py', 'data',
                           '--report', 'vector_summary.json'], 'vector_generation.log')
        if code:
            raise SystemExit('Vector generation failed: ' + str(run))
    sources = [str(p.relative_to(run)) for p in sorted((run / 'rtl').glob('*.v'))]
    if args.simulator == 'questa':
        code, _ = execute(['vlib', 'work'], 'library.log')
        if not code:
            code, _ = execute(['vlog', '-vlog01compat', '-work', 'work'] + sources +
                              ['tb/' + bench + '.v' for bench in BLOCKS + SYSTEM], 'compile.log')
        if code:
            raise SystemExit('Questa compile failed: ' + str(run))
        execute(['vsim', '-version'], 'version.txt')
    else:
        execute(['iverilog', '-V'], 'version.txt')
    results = []
    for bench in benches:
        code = 0
        if args.simulator == 'iverilog':
            code, _ = execute(['iverilog', '-g2001', '-Wall', '-s', bench, '-o', bench + '.vvp'] +
                              sources + ['tb/' + bench + '.v'], bench + '.compile.log')
        if not code:
            command = ['vvp', bench + '.vvp'] if args.simulator == 'iverilog' else [
                'vsim', '-c', '-onfinish', 'exit', '-l', bench + '.transcript', 'work.' + bench,
                '-do', 'run -all; quit -f -code 0']
            code, log = execute(command, bench + '.log')
            passed = code == 0 and 'PASS:' in log and not re.search(r'FAIL|FATAL|ERROR|\*\*\s+(?:Error|Fatal):', log)
            if bench == 'tb_viterbi_exhaustive':
                passed = passed and 'total=178432' in log
        else:
            passed = False
        results.append(dict(bench=bench, passed=passed, exit_code=code))
        print(('PASS: ' if passed else 'FAIL: ') + bench, flush=True)
    hashes = {str(p.relative_to(run)): hashlib.sha256(p.read_bytes()).hexdigest()
              for p in sorted(run.rglob('*'))
              if p.is_file() and (p.suffix in ('.v', '.py', '.hex') or p.name == 'vector_summary.json'
                                  or (p.parent.name == 'data' and p.suffix == '.txt'))}
    (run / 'source_sha256.json').write_text(json.dumps(hashes, indent=2) + '\n')
    (run / 'results.json').write_text(json.dumps(dict(simulator=args.simulator, selection=args.selection,
                                                   results=results, commands=commands), indent=2) + '\n')
    (parent / 'latest_verilog_run.txt').write_text(str(run) + '\n')
    raise SystemExit(0 if all(result['passed'] for result in results) else 1)


if __name__ == '__main__':
    main()
