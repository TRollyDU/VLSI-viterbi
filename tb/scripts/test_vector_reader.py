"""Inject bad files and verify the file-driven TB rejects them before PASS."""
import argparse
from pathlib import Path
import shutil
import subprocess
import uuid


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('compiled_run', type=Path)
    args = parser.parse_args()
    run = args.compiled_run.resolve()
    root = Path(__file__).resolve().parents[2]
    cases = root / 'experiment/error_vectors_20261129' / ('negative_' + uuid.uuid4().hex[:8])
    cases.mkdir()
    mutations = ['missing', 'truncated', 'malformed', 'extra', 'wrong_expected']
    for case in mutations:
        folder = cases / case
        shutil.copytree(run / 'data', folder / 'data')
        inputs = folder / 'data/input_0errors.txt'
        outputs = folder / 'data/output_0errors.txt'
        if case == 'missing':
            inputs.rename(inputs.with_suffix('.missing'))
        elif case == 'truncated':
            outputs.write_text('\n'.join(outputs.read_text().splitlines()[:-1]) + '\n')
        elif case == 'malformed':
            inputs.write_text('x' + inputs.read_text()[1:])
        elif case == 'extra':
            outputs.write_text(outputs.read_text() + '00000000\n')
        else:
            outputs.write_text('11111111\n' + outputs.read_text()[9:])
        result = subprocess.run(['vvp', str(run / 'tb_viterbi_exhaustive.vvp')],
                                cwd=folder, capture_output=True, text=True, timeout=30)
        text = result.stdout + result.stderr
        (folder / 'result.log').write_text(text)
        if 'FAIL: N01' not in text or 'total=178432' in text:
            raise SystemExit('Negative test did not reject: ' + case)
        print('PASS: reader rejects ' + case)


if __name__ == '__main__':
    main()
