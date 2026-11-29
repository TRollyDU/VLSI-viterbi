// Piso verification.
`timescale 1ns/1ps
`default_nettype none
module tb_piso;

    // Driver and model data
    reg        clk;
    reg        load, shift;
    reg [13:0] data_i;
    reg [13:0] expected;

    // Observed signals
    wire [1:0] data_o;

    // Scoreboard and indices
    integer word, k;

    piso14_7 dut (
        .clk    (clk),
        .load   (load),
        .shift  (shift),
        .data_i (data_i),
        .data_o (data_o)
    );

    // B03: Drive on falling edges; sample registered results after NBA.
    always #2.5 clk = ~clk;

    initial begin

        // No reset-value contract: the first load establishes valid data.
        for (word = 0; word < 16384; word = word + 1) begin
            @(negedge clk);
            load     = 1;
            shift    = 1;
            data_i   = word;
            expected = word;
            @(posedge clk);
            #0.1;
            if (data_o !== expected[13:12]) begin
                $display("FAIL: B03 PISO load priority");
                $finish;
            end
            @(negedge clk);
            load   = 0;
            shift  = 0;
            data_i = ~word;
            @(posedge clk);
            #0.1;
            if (data_o !== expected[13:12]) begin
                $display("FAIL: B03 PISO hold");
                $finish;
            end
            for (k = 0; k < 8; k = k + 1) begin
                @(negedge clk);
                shift    = 1;
                expected = expected << 2;
                @(posedge clk);
                #0.1;
                if (data_o !== expected[13:12]) begin
                    $display("FAIL: B03 PISO shift word=%h", word);
                    $finish;
                end
            end
        end
        @(negedge clk);
        load   = 1;
        data_i = 14'h3fff;
        @(posedge clk);
        #0.1;
        if (data_o !== 2'b11) begin
            $display("FAIL: B03 PISO load independent of reset");
            $finish;
        end
        $display("PASS: B03 PISO all 16384 words, load/shift priority, hold, zero flush, resetless load");
        $finish;
    end

    initial begin
        clk    = 0;
        load   = 0;
        shift  = 0;
        data_i = 0;
    end

    // B03: Bound every wait and simulation run.
    initial begin
        #4000000;
        $display("FAIL: B03 watchdog");
        $finish;
    end
endmodule

`default_nettype wire
