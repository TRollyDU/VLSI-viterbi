"""Build the working tree required by the commands in docs/index.html."""
from pathlib import Path
import json,shutil,hashlib
root=Path(__file__).resolve().parent
dest=root/'work'/'Guide200'
if dest.exists():raise SystemExit('Existing workspace: '+str(dest)+' . Use a fresh copy to keep the previous results.')
for name,src in json.loads((root/'files.json').read_text(encoding='utf8')).items():
    p=dest/name
    p.parent.mkdir(parents=True,exist_ok=True)
    shutil.copyfile(root/src,p)
if dest.name=='Guide200':
    (dest/'SHA256SUMS').write_bytes(''.join(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+p.relative_to(dest).as_posix()+'\n' for p in sorted(dest.rglob('*')) if p.is_file()).encode())
print(dest)
