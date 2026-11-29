// Pmu verification.
`timescale 1ns/1ps
`default_nettype none
module tb_pmu;

    // Driver and model data
    reg        clk;
    reg        init, update;
    reg [2:0]  pm_new_s0, pm_new_s1, pm_new_s2, pm_new_s3;
    reg [11:0] held;

    // Observed signals
    wire [2:0] pm_prev_s0, pm_prev_s1, pm_prev_s2, pm_prev_s3;

    // Scoreboard and indices
    integer n;

    pmu dut (
        .clk        (clk),
        .init       (init),
        .update     (update),
        .pm_new_s0  (pm_new_s0),
        .pm_new_s1  (pm_new_s1),
        .pm_new_s2  (pm_new_s2),
        .pm_new_s3  (pm_new_s3),
        .pm_prev_s0 (pm_prev_s0),
        .pm_prev_s1 (pm_prev_s1),
        .pm_prev_s2 (pm_prev_s2),
        .pm_prev_s3 (pm_prev_s3)
    );

    // B06: Drive on falling edges; sample registered results after NBA.
    always #2.5 clk = ~clk;

    initial begin
        @(negedge clk);
        init   = 1;
        update = 1;
        {pm_new_s3, pm_new_s2, pm_new_s1, pm_new_s0} = 12'hfff;
        @(posedge clk);
        #0.1;
        if ({pm_prev_s3, pm_prev_s2, pm_prev_s1, pm_prev_s0} !== {3'd4, 3'd4, 3'd4, 3'd0}) begin
            $display("FAIL: B06 PMU init priority");
            $finish;
        end
        for (n = 0; n < 4096; n = n + 1) begin
            @(negedge clk);
            init   = 0;
            update = 1;
            {pm_new_s3, pm_new_s2, pm_new_s1, pm_new_s0} = n;
            @(posedge clk);
            #0.1;
            if ({pm_prev_s3, pm_prev_s2, pm_prev_s1, pm_prev_s0} !== n[11:0]) begin
                $display("FAIL: B06 PMU update");
                $finish;
            end
        end
        held = {pm_prev_s3, pm_prev_s2, pm_prev_s1, pm_prev_s0};
        @(negedge clk);
        update = 0;
        {pm_new_s3, pm_new_s2, pm_new_s1, pm_new_s0} = 0;
        repeat (3) begin
            @(posedge clk);
            #0.1;
            if ({pm_prev_s3, pm_prev_s2, pm_prev_s1, pm_prev_s0} !== held) begin
                $display("FAIL: B06 PMU hold");
                $finish;
            end
        end
        $display("PASS: B06 PMU 4096 updates, finite-penalty initialization priority, hold");
        $finish;
    end

    initial begin
        clk    = 0;
        init   = 0;
        update = 0;
    end

    // B06: Bound every wait and simulation run.
    initial begin
        #4000000;
        $display("FAIL: B06 watchdog");
        $finish;
    end
endmodule

`default_nettype wire
