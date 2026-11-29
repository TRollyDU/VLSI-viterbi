// R sync verification.
`timescale 1ns/1ps
`default_nettype none
module tb_r_sync;

    // Driver and model data
    reg  clk;
    reg  rst_n;

    // Observed signals
    wire  reset_n;

    r_sync dut (
        .clk     (clk),
        .rst_n   (rst_n),
        .reset_n (reset_n)
    );

    // B01: Drive on falling edges; sample registered results after NBA.
    always #2.5 clk = ~clk;

    initial begin
        #0.1;
        rst_n = 1;
        #0.1;
        rst_n = 0;
        #0.1;
        if (reset_n !== 0) begin
            $display("FAIL: B01 RS async assert");
            $finish;
        end
        @(negedge clk);
        rst_n = 1;
        @(posedge clk);
        #0.1;
        if (reset_n !== 0) begin
            $display("FAIL: B01 RS R1");
            $finish;
        end
        @(posedge clk);
        #0.1;
        if (reset_n !== 1) begin
            $display("FAIL: B01 RS R2");
            $finish;
        end
        #0.2;
        rst_n = 0;
        #0.1;
        if (reset_n !== 0) begin
            $display("FAIL: B01 RS reassert");
            $finish;
        end
        $display("PASS: B01 reset synchronizer asynchronous assertion, R1/R2 release, reassertion");
        $finish;
    end

    initial begin
        clk   = 0;
        rst_n = 0;
    end

    // B01: Bound every wait and simulation run.
    initial begin
        #4000000;
        $display("FAIL: B01 watchdog");
        $finish;
    end
endmodule

`default_nettype wire
