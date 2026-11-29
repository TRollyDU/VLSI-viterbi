// Re verification.
`timescale 1ns/1ps
`default_nettype none
module tb_re;

    // Driver and model data
    reg       clk;
    reg       rst_n, update;
    reg       dec_s0, dec_s1, dec_s2, dec_s3;
    reg [7:0] model[0:3];
    reg [7:0] next_model[0:3];
    reg [3:0] decisions;

    // Observed signals
    wire [7:0] history_s0, history_s1, history_s2, history_s3;

    // Scoreboard and indices
    integer updates;
    integer n, j, seed;

    re dut (
        .clk        (clk),
        .rst_n      (rst_n),
        .update     (update),
        .dec_s0     (dec_s0),
        .dec_s1     (dec_s1),
        .dec_s2     (dec_s2),
        .dec_s3     (dec_s3),
        .history_s0 (history_s0),
        .history_s1 (history_s1),
        .history_s2 (history_s2),
        .history_s3 (history_s3)
    );

    // B09: Drive on falling edges; sample registered results after NBA.
    always #2.5 clk = ~clk;

    initial begin
        for (j = 0; j < 4; j = j + 1) begin
            model[j] = 0;
        end
        for (n = 0; n < 4096; n = n + 1) begin
            @(negedge clk);
            rst_n     = (n % 131 != 0);
            update    = (n % 5 != 0);
            decisions = $random(seed);
            {dec_s3, dec_s2, dec_s1, dec_s0} = decisions;
            next_model[0] = {model[dec_s0 ? 1:0][6:0], 1'b0};
            next_model[1] = {model[dec_s1 ? 3:2][6:0], 1'b0};
            next_model[2] = {model[dec_s2 ? 1:0][6:0], 1'b1};
            next_model[3] = {model[dec_s3 ? 3:2][6:0], 1'b1};
            for (j = 0; j < 4; j = j + 1) begin
                if (update) begin
                    model[j] = next_model[j];
                end
            end
            if (update) begin
                updates = updates + 1;
            end
            @(posedge clk);
            #0.1;
            if (updates >= 8 && {history_s3, history_s2, history_s1, history_s0} !== {model[3], model[2], model[1], model[0]}) begin
                $display("FAIL: B09 RE n=%0d", n);
                $finish;
            end
        end
        $display("PASS: B09 RE 4096 resetless model steps after eight-update flush, independent four-state histories");
        $finish;
    end

    initial begin
        clk     = 0;
        rst_n   = 0;
        update  = 0;
        dec_s0  = 0;
        dec_s1  = 0;
        dec_s2  = 0;
        dec_s3  = 0;
        updates = 0;
        seed    = 32'h13579bdf;
    end

    // B09: Bound every wait and simulation run.
    initial begin
        #4000000;
        $display("FAIL: B09 watchdog");
        $finish;
    end
endmodule

`default_nettype wire
