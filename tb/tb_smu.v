// Smu verification.
`timescale 1ns/1ps
`default_nettype none
module tb_smu;

    // Driver and model data
    reg       clk;
    reg       rst_n, update, finish;
    reg       select_en;
    reg [3:0] decisions;
    reg [2:0] pm_s0, pm_s1, pm_s2, pm_s3;
    reg [7:0] history[0:3];
    reg [7:0] next_history[0:3];
    reg [7:0] held;

    // Observed signals
    wire [7:0] result;

    // Scoreboard and indices
    integer k, n, s;
    integer pm[0:3];
    integer winner;
    integer seed;

    smu dut (
        .clk       (clk),
        .rst_n     (rst_n),
        .update    (update),
        .select_en (select_en),
        .finish    (finish),
        .decisions (decisions),
        .pm_s0     (pm_s0),
        .pm_s1     (pm_s1),
        .pm_s2     (pm_s2),
        .pm_s3     (pm_s3),
        .result    (result)
    );

    always #2.5 clk = ~clk;

    task automatic history_step;
        input [3:0] decision;
        integer state_idx;
        begin
            @(negedge clk);
            update    = 1;
            decisions = decision;
            for (state_idx = 0; state_idx < 4; state_idx = state_idx + 1) begin
                next_history[state_idx] = {history[(state_idx & 1) * 2 + decision[state_idx]][6:0], (state_idx >= 2)
                    ? 1'b1
                    : 1'b0};
            end
            @(posedge clk);
            #0.1;
            for (state_idx = 0; state_idx < 4; state_idx = state_idx + 1) begin
                history[state_idx] = next_history[state_idx];
            end
        end
    endtask

    // B07: Drive on falling edges; sample registered results after NBA.
    initial begin
        for (s = 0; s < 4; s = s + 1) begin
            history[s] = 0;
        end
        repeat (2) begin
            @(negedge clk);
        end
        rst_n = 1;

        // Eight updates establish valid histories without datapath reset.
        for (k = 0; k < 8; k = k + 1) begin
            history_step(k[3:0]);
        end
        @(negedge clk);
        update = 0;
        for (n = 0; n < 4096; n = n + 1) begin
            if ((n % 7) == 0) begin
                history_step($random(seed));
                @(negedge clk);
                update = 0;
            end
            {pm_s3, pm_s2, pm_s1, pm_s0} = n[11:0];
            pm[0]  = pm_s0;
            pm[1]  = pm_s1;
            pm[2]  = pm_s2;
            pm[3]  = pm_s3;
            winner = 0;
            for (s = 1; s < 4; s = s + 1) begin
                if (pm[s] < pm[winner]) begin
                    winner = s;
                end
            end
            select_en = 1;
            @(posedge clk);
            #0.1;
            @(negedge clk);
            select_en = 0;
            // B07: Changing metrics after select must not change the endpoint.
            {pm_s3, pm_s2, pm_s1, pm_s0} = ~n[11:0];
            finish = 1;
            @(posedge clk);
            #0.1;
            if (result !== history[winner]) begin
                $display("FAIL: B07 SMU endpoint/tie n=%h winner=%0d got=%h expected=%h", n, winner, result, history[winner]);
                $finish;
            end
            held = result;
            @(negedge clk);
            finish    = 0;
            decisions = ~decisions;
            @(posedge clk);
            #0.1;
            if (result !== held) begin
                $display("FAIL: B07 SMU output hold");
                $finish;
            end
            @(negedge clk);
        end
        rst_n  = 0;
        finish = 1;
        @(posedge clk);
        #0.1;
        if (result !== 0) begin
            $display("FAIL: B07 SMU result reset priority");
            $finish;
        end
        $display("PASS: B07 SMU 4096 metric tuples, history model, all endpoint ties, hold and reset");
        $finish;
    end

    initial begin
        clk       = 0;
        select_en = 0;
        rst_n     = 0;
        update    = 0;
        finish    = 0;
        decisions = 0;
        seed      = 32'h16210021;
    end

    // B07: Bound every wait and simulation run.
    initial begin
        #4000000;
        $display("FAIL: B07 watchdog");
        $finish;
    end
endmodule

`default_nettype wire
