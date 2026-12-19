set -eu
for b in B0 B1;do
 (cd $b; if [ "$1" != 00 ]; then grep -q "^DONE_s$1" console || { tail -4 console;exit 1; };fi; ! grep -q "^DONE_s$2" console || exit 1; timeout 5 bash -c "echo source s$2.tcl >input"; echo "$b s$2")
done
for n in {1..75};do
 if grep -q "^DONE_s$2" B0/console && grep -q "^DONE_s$2" B1/console;then echo DONE;break;fi
 sleep 1
done
grep -h '^\*\*ERROR' B*/console|tail -4
