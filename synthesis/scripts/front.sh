set -euo pipefail
cd "$(dirname "$0")"
PDK=$(realpath "$PDK")
python3 oracle.py .
test -r "$PDK/qrc/qrcTechFile_RCgen"
for d in . blocks hard hard/signoff;do
 test -e "$d/pdk" || ln -s "$PDK" "$d/pdk"
done
for d in hard/signoff hard/signoff/macro;do cp oracle.hex "$d/";done
cp ICGX1.v lib_complete.v hard/signoff/
for a in A1;do
 mkdir -p rtl_$a
 (cd rtl_$a;cp ../oracle.hex .;f="";if [[ $a == A1 ]];then f=+define+CHECK_FRAME;fi
 for n in 16 65536;do
 cov=""
 if [[ $n == 65536 ]];then cov="+define+FCOV -coverage all -covdut viterbi_top -covtest $a -covoverwrite";fi
 xrun -64bit -v200x $f $cov ../tb_top.sv ../ICGX1.v ../rtl/*.v +N=$n >run$n.log 2>&1
 grep -E "^UNIQUE|^FCOV" run$n.log
 grep -E "^PASS frames= +$n +max= +43" run$n.log
 done)
done
for b in acs_pmu bmu decision re_bank result_bank iu controller reset_sync;do
 mkdir -p "$b"
 (cd "$b"; BLOCK=$b genus -no_gui -files ../map280.tcl </dev/null >map.log 2>&1;grep '^SYNTH_OK' map.log) &
 if [[ $b == decision || $b == iu ]];then wait;fi
done
wait
for b in acs_pmu bmu decision re_bank result_bank iu controller reset_sync;do grep -q '^SYNTH_OK' "$b/map.log";done
python3 eco.py
python3 sites.py

