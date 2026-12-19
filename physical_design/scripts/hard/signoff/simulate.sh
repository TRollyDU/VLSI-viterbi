#!/bin/bash
set -eu
variant=$1
count=${2:-65536}
suffix=${3:-}
cd "$variant"
python3 ../gate.py
python3 ../models.py
f=""
if [[ $variant = *1 ]]; then f=+define+CHECK_FRAME; fi
for c in FF TT SS; do
    case "$c" in
    FF) sel=MINIMUM;;
    TT) sel=TYPICAL;;
    SS) sel=MAXIMUM;;
    esac
    (
    mkdir -p "$c$suffix"
    cd "$c$suffix"
    ln -sfn ../../oracle.hex oracle.hex
    cat > annotate.v <<EOF
\`timescale 1ns/100fs
module annotate;
    initial begin
        \$sdf_annotate("../postroute.sdf", tb.dut, , "annotate.log", "$sel");
        \$display("SDF_REQUEST $c $sel");
    end
\`ifdef CHECK_FRAME
    always @(tb.dut.frame or tb.done or tb.dout or tb.rstn)
        if (\$realtime < 5.0 || !tb.rstn)
            \$display("RESET %0.4f rstn=%b frame=%h done=%b out=%h", \$realtime, tb.rstn, tb.dut.frame, tb.done, tb.dout);
\`else
    always @(tb.done or tb.dout or tb.rstn) if (!tb.rstn) \$display("RESET %0.4f done=%b out=%h",\$realtime,tb.done,tb.dout);
\`endif
endmodule
EOF
    xrun -64bit -v200x +define+GATE -timescale 1ns/100fs -top tb -top annotate -sdf_verbose -sdfstats stats.txt -negdelay $f ../tb_top.sv ../timed_cells.v ../routed.v annotate.v +N="$count" </dev/null >run.log 2>&1
    grep -E '^FAIL|^PASS|Timing violation|\*E,' run.log | tail -5
    ) &
done
wait
