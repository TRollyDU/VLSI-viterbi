// Butterfly verification.
`timescale 1ns/1ps
`default_nettype none
module tb_butterfly;

    // Driver and model data
    reg [2:0] pm_a, pm_b;
    reg [1:0] metric;

    // Observed signals
    wire [2:0] next_0, next_1;
    wire       dec_0, dec_1;

    // Scoreboard and indices
    integer a, b, d, ca0, cb0, ca1, cb1, n0, n1;
    integer checked;

    butterfly dut (
        .pm_a   (pm_a),
        .pm_b   (pm_b),
        .metric (metric),
        .next_0 (next_0),
        .next_1 (next_1),
        .dec_0  (dec_0),
        .dec_1  (dec_1)
    );

    // B05: Exhaust all input tuples; sample after combinational settling.
    initial begin
        for (a = 0; a < 8; a = a + 1) begin
            for (b = 0; b < 8; b = b + 1) begin
                for (d = 0; d < 3; d = d + 1) begin
                    pm_a   = a;
                    pm_b   = b;
                    metric = d;
                    ca0    = a + d;
                    cb0    = b + 2 - d;
                    ca1    = a + 2 - d;
                    cb1    = b + d;
                    n0     = (cb0 < ca0) ? cb0 : ca0;
                    n1     = (cb1 < ca1) ? cb1 : ca1;
                    #1;
                    if (dec_0 !== (cb0 < ca0) || dec_1 !== (cb1 < ca1)) begin
                        $display("FAIL: B05 Butterfly decision a=%0d b=%0d d=%0d", a, b, d);
                        $finish;
                    end
                    if (next_0 !== n0[2:0] || next_1 !== n1[2:0]) begin
                        $display("FAIL: B05 Butterfly sum a=%0d b=%0d d=%0d", a, b, d);
                        $finish;
                    end
                    checked = checked + 1;
                end
            end
        end
        $display("PASS: B05 butterfly all %0d PM3/Hamming tuples; ties A; sums modulo 8 outside frame bound", checked);
        $finish;
    end

    initial begin
        checked = 0;
    end

    // B05: Bound every wait and simulation run.
    initial begin
        #4000000;
        $display("FAIL: B05 watchdog");
        $finish;
    end
endmodule

`default_nettype wire
