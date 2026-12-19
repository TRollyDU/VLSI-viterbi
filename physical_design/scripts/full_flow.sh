set -euo pipefail
cd "$(dirname "$0")"
: "${PDK:?Set PDK to an existing absolute Sky130 library directory}"
if [[ -e hard/A0/synth.v || -e blocks/aspx0/database ]];then
 echo 'Use a new extraction directory to avoid mixing results.' >&2;exit 1
fi
bash front.sh | tee front.log
bash blocks.sh | tee blocks.log
for a in A0;do bash top.sh "$a" | tee "$a.log";done
python3 audit.py | tee audit.log

