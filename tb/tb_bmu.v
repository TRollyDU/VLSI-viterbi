// Bmu verification.
`timescale 1ns/1ps
`default_nettype none
module tb_bmu;

    // Driver and model data
    reg [1:0] data_in;

    // Observed signals
    wire       parity, carry_00, carry_10;
    wire [1:0] bm_00;
    wire [1:0] bm_10;

    // Scoreboard and indices
    integer x;

    assign bm_00 = {carry_00, parity};

    assign bm_10 = {carry_10, ~parity};
    bmu dut (
        .data_in  (data_in),
        .parity   (parity),
        .carry_00 (carry_00),
        .carry_10 (carry_10)
    );

    // B04: Exhaust all input tuples; sample after combinational settling.
    initial begin
        for (x = 0; x < 4; x = x + 1) begin
            data_in = x;
            #1;
            if (bm_00 !== ((x >> 1) + (x & 1)) || bm_10 !== ((1 - (x >> 1)) + (x & 1))) begin
                $display("FAIL: B04 BMU input %0d", x);
                $finish;
            end
        end
        $display("PASS: B04 BMU all four received pairs");
        $finish;
    end

    // B04: Bound every wait and simulation run.
    initial begin
        #4000000;
        $display("FAIL: B04 watchdog");
        $finish;
    end
endmodule

`default_nettype wire
