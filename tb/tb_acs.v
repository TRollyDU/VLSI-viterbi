`timescale 1ns/1ps
module tb_acs;

    // Driver and model data
    reg [2:0]  pm_s0, pm_s1, pm_s2, pm_s3;
    reg [1:0]  bm_00, bm_10;
    reg [11:0] actual_paths;
    reg [3:0]  actual_decisions;

    // Observed signals
    wire [2:0] next_s0, next_s1, next_s2, next_s3;
    wire       decision_s0, decision_s1, decision_s2, decision_s3;

    // Scoreboard and indices
    integer vector, metric_a, metric_b, state_idx, checked;
    integer paths[0:3];
    integer candidate_a, candidate_b, expected;

    acs dut (
        .pm_s0       (pm_s0),
        .pm_s1       (pm_s1),
        .pm_s2       (pm_s2),
        .pm_s3       (pm_s3),
        .bm_00       (bm_00),
        .bm_10       (bm_10),
        .next_s0     (next_s0),
        .next_s1     (next_s1),
        .next_s2     (next_s2),
        .next_s3     (next_s3),
        .decision_s0 (decision_s0),
        .decision_s1 (decision_s1),
        .decision_s2 (decision_s2),
        .decision_s3 (decision_s3)
    );

    // B08: All 4096 path words and 3x3 valid Hamming metric pairs.
    initial begin
        checked = 0;
        for (vector = 0; vector < 4096; vector = vector + 1) begin
            {pm_s3, pm_s2, pm_s1, pm_s0} = vector[11:0];
            paths[0] = pm_s0;
            paths[1] = pm_s1;
            paths[2] = pm_s2;
            paths[3] = pm_s3;
            for (metric_a = 0; metric_a < 3; metric_a = metric_a + 1) begin
                for (metric_b = 0; metric_b < 3; metric_b = metric_b + 1) begin
                    bm_00 = metric_a[1:0];
                    bm_10 = metric_b[1:0];
                    #1;
                    actual_paths     = {next_s3, next_s2, next_s1, next_s0};
                    actual_decisions = {decision_s3, decision_s2, decision_s1, decision_s0};
                    for (state_idx = 0; state_idx < 4; state_idx = state_idx + 1) begin
                        if ((state_idx % 2) == 0) begin
                            candidate_a = paths[0];
                            candidate_b = paths[1];
                            expected    = metric_a;
                        end else begin
                            candidate_a = paths[2];
                            candidate_b = paths[3];
                            expected    = metric_b;
                        end
                        if (state_idx < 2) begin
                            candidate_a = candidate_a + expected;
                            candidate_b = candidate_b + 2 - expected;
                        end else begin
                            candidate_a = candidate_a + 2 - expected;
                            candidate_b = candidate_b + expected;
                        end
                        if (candidate_b < candidate_a) begin
                            expected = candidate_b;
                        end else begin
                            expected = candidate_a;
                        end
                        if (actual_paths[state_idx * 3 +:3] !== expected[2:0] ||
                            actual_decisions[state_idx] !== (candidate_b < candidate_a)) begin
                            $display("FAIL: B08 vector=%h metrics=%0d,%0d state=%0d", vector, metric_a, metric_b, state_idx);
                            $finish;
                        end
                    end
                    checked = checked + 1;
                end
            end
        end
        $display("PASS: B08 ACS %0d tuples", checked);
        $finish;
    end

    // B08: Bound every wait and simulation run.
    initial begin
        #4000000;
        $display("FAIL: B08 watchdog");
        $finish;
    end
endmodule
