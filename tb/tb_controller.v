// Controller phase and busy-request verification.
`timescale 1ns/1ps
`default_nettype none
module tb_controller;

    // Driver and model data
    reg  clk;
    reg  rst_n, start;

    // Observed signals
    wire  ready, step_en, sample_en, re_en, finish_en, select_en;
    wire  piso_load, piso_shift;

    // Scoreboard and indices
    integer injection, edge_index, phase;

    controller dut (
        .clk        (clk),
        .rst_n      (rst_n),
        .start      (start),
        .ready      (ready),
        .step_en    (step_en),
        .sample_en  (sample_en),
        .re_en      (re_en),
        .finish_en  (finish_en),
        .select_en  (select_en),
        .piso_load  (piso_load),
        .piso_shift (piso_shift)
    );

    // B02: E0 reserve, E1 sample, E2-E9 PM, E3-E10 RE, E11 finish.
    // Check enables after NBA: each enable controls the following edge.
    always #2.5 clk = ~clk;

    initial begin
        clk   = 0;
        rst_n = 0;
        start = 0;
        repeat (2) begin
            @(negedge clk);
        end
        rst_n = 1;
        for (injection = 1; injection <= 11; injection = injection + 1) begin
            @(negedge clk);
            start = 1;
            for (edge_index = 0; edge_index <= 11; edge_index = edge_index + 1) begin
                @(posedge clk);
                #0.1;
                if (sample_en !== (edge_index == 0) ||
                    piso_load !== (edge_index == 0) ||
                    step_en !== (edge_index >= 1 && edge_index <= 8) ||
                    re_en !== (edge_index >= 2 && edge_index <= 9) ||
                    select_en !== (edge_index == 9) ||
                    finish_en !== (edge_index == 10) ||
                    piso_shift !== (edge_index >= 1 && edge_index <= 7) ||
                    ready !== (edge_index == 11)) begin
                    $display("FAIL: B02 E%0d busy injection=%0d", edge_index, injection);
                    $finish;
                end
                @(negedge clk);
                start = (edge_index + 1 == injection);
            end
            start = 0;
        end

        // B02: Reset overrides start in every reachable phase.
        for (phase = 0; phase <= 11; phase = phase + 1) begin
            @(negedge clk);
            start = 1;
            @(posedge clk);
            @(negedge clk);
            start = 0;
            repeat (phase) begin
                @(negedge clk);
            end
            rst_n = 0;
            start = 1;
            @(posedge clk);
            #0.1;
            if ({ready, step_en, sample_en, re_en, finish_en, select_en, piso_load, piso_shift} !== 8'd0) begin
                $display("FAIL: B02 reset priority phase=%0d", phase);
                $finish;
            end
            @(negedge clk);
            rst_n = 1;
            start = 0;
        end
        $display("PASS: B02 E1/E11/II12, busy E1-E11 ignored, reset all phases");
        $finish;
    end

    initial begin
        #100000;
        $display("FAIL: B02 watchdog");
        $finish;
    end
endmodule

`default_nettype wire
