#!/bin/bash
set -eu
cd "$(dirname "$0")/.."
mkdir -p work/fsm_compare
cd work/fsm_compare
cp ../fsm01/oracle.hex .
sed 's/^module controller (/module controller_ce01 (/' ../ce01/source/rtl/controller.v >ref.v
cat >compare.sv <<'EOF'
`timescale 1ns/100fs
module compare;
    wire [7:0] hit;
    wire capture,win,gate,load,seed,publish,done;
    integer checked=0;
    controller_ce01 ref_ctrl(tb.clk,tb.dut.reset_n,tb.en,tb.dut.trace[5:0],
                             hit,capture,win,gate,load,seed,publish,done);
    always @(negedge tb.clk) begin
        if ($time>0) begin
            if ({hit,capture,win,gate,load,seed,publish,done} !==
                {tb.dut.hit,tb.dut.capture,tb.dut.win,tb.dut.gate,tb.dut.load,
                 tb.dut.seed,tb.dut.publish,tb.done})
                $fatal(1,"Controller mismatch t=%t",$time);
            checked=checked+1;
        end
    end
    final $display("Controller cycles checked=%0d",checked);
endmodule
EOF
vlib work
vlog -sv ../../tb/tb_top/tb_top.sv compare.sv
vlog ref.v ../../rtl/*.v
vsim -c -onfinish stop -do "run -all; quit -f" work.tb work.compare +N=65536 >../../sim/logs/fsm01/compare.log
grep -E 'PASS frames|cycles checked|mismatch|Errors:' ../../sim/logs/fsm01/compare.log
grep -q 'PASS frames= *65536' ../../sim/logs/fsm01/compare.log
