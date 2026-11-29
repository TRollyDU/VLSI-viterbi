// Compare the readable butterfly against the frozen pre-change RTL.
`timescale 1ns/1ps
`default_nettype none

module tb_butterfly_equivalence;
    // Shared inputs
    reg [2:0] pm_a;
    reg [2:0] pm_b;
    reg [1:0] metric;

    // Current and reference
    wire [2:0] actual_0, actual_1;
    wire [2:0] reference_0, reference_1;
    wire       actual_dec_0, actual_dec_1;
    wire       reference_dec_0, reference_dec_1;
    integer vector;

    butterfly dut (
        .pm_a   (pm_a),
        .pm_b   (pm_b),
        .metric (metric),
        .next_0 (actual_0),
        .next_1 (actual_1),
        .dec_0  (actual_dec_0),
        .dec_1  (actual_dec_1)
    );

    butterfly_reference reference (
        .pm_a   (pm_a),
        .pm_b   (pm_b),
        .metric (metric),
        .next_0 (reference_0),
        .next_1 (reference_1),
        .dec_0  (reference_dec_0),
        .dec_1  (reference_dec_1)
    );

    // A01: All path metrics and valid Hamming costs; metric=3 is invalid.
    initial begin
        for (vector = 0; vector < 192; vector = vector + 1) begin
            pm_a = vector / 24;
            pm_b = (vector / 3) % 8;
            metric = vector % 3;
            #1;
            if ({actual_dec_1, actual_dec_0, actual_1, actual_0} !==
                {reference_dec_1, reference_dec_0, reference_1, reference_0}) begin
                $display("FAIL: A01 pm_a=%0d pm_b=%0d metric=%0d", pm_a, pm_b, metric);
                $finish;
            end
        end
        $display("PASS: A01 butterfly old/new equivalence 192/192 valid tuples");
        $finish;
    end

    initial begin
        #1000;
        $display("FAIL: A01 watchdog");
        $finish;
    end
endmodule

`default_nettype wire
