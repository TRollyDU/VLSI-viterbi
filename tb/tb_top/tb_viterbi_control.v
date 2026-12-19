// Viterbi control verification.
`timescale 1ns/1ps
`default_nettype none
module tb_viterbi_control;

    // Test constants
    localparam [15:0] FIXED_CODEWORD = 16'he2f6;
    localparam [7:0] FIXED_RESULT = 8'ha7;

    // Driver and model data
    reg  clk;
    reg  rstn, viterbi_enable;
    reg  reset_seen;

    // Observed signals
    wire [15:0] input_data;
    wire [7:0]  output_data;
    wire        output_done;

    // Scoreboard and indices
    integer e, phase, r;
    integer completed;
    integer reset_edges;

    assign input_data = FIXED_CODEWORD;
    viterbi_top dut (
        .clk            (clk),
        .rstn           (rstn),
        .viterbi_enable (viterbi_enable),
        .input_data     (input_data),
        .output_data    (output_data),
        .output_done    (output_done)
    );

    always @(posedge clk) begin
        if (!rstn) begin
            reset_edges = reset_edges + 1;
        end
        if (reset_edges >= 2) begin
            reset_seen = 1;
        end
        #0.1;
        if (reset_seen && !rstn && output_done !== 0) begin
            $display("FAIL: N02 done escaped during reset propagation");
            $finish;
        end
    end

    always @(negedge rstn) begin
        #0.01;
        if (reset_seen && output_done !== 0) begin
            $display("FAIL: N02 done not masked on asynchronous reset assertion");
            $finish;
        end
    end

    always #2.5 clk = ~clk;

    task automatic idle_check;
        input integer clocks;
        begin
            repeat (clocks) begin
                @(posedge clk);
                #0.1;
                if (output_done !== 0) begin
                    $display("FAIL: N02 ghost done while idle");
                    $finish;
                end
            end
        end
    endtask

    task automatic release_reset;
        begin
            @(negedge clk);
            viterbi_enable = 0;
            rstn           = 0;
            repeat (4) begin
                @(negedge clk);
            end
            rstn = 1;

            // Pulses during R1/R2/R3 must not start a transaction.
            for (r = 1; r <= 3; r = r + 1) begin
                viterbi_enable = (r != 2);
                @(posedge clk);
                #0.1;
                if (output_done !== 0) begin
                    $display("FAIL: N02 warmup done R%0d", r);
                    $finish;
                end
                @(negedge clk);
            end
            viterbi_enable = 0;
            idle_check(12);
        end
    endtask

    task automatic normal_frame;
        input integer busy_pulse;
        reg   [7:0] held;
        begin
            @(negedge clk);
            held           = output_data;
            viterbi_enable = 1;
            @(posedge clk);
            #0.1;
            if (output_done !== 0) begin
                $display("FAIL: N02 accept done");
                $finish;
            end
            for (e = 1; e <= 11; e = e + 1) begin
                @(negedge clk);
                viterbi_enable = (e == busy_pulse);
                @(posedge clk);
                #0.1;
                if (output_done !== (e == 11)) begin
                    $display("FAIL: N02 control latency E%0d", e);
                    $finish;
                end
                if (e < 11 && output_data !== held) begin
                    $display("FAIL: N02 control hold");
                    $finish;
                end
                if (e == 11 && output_data !== FIXED_RESULT) begin
                    $display("FAIL: N02 control result");
                    $finish;
                end
            end
            completed = completed + 1;
        end
    endtask

    // N02: Drive on falling edges; sample registered results after NBA.
    initial begin
        release_reset();
        idle_check(20);
        for (phase = 1; phase <= 11; phase = phase + 1) begin
            normal_frame(phase);
            @(negedge clk);
            viterbi_enable = 0;
            idle_check(12);
        end

        // Consecutive tasks accept at exactly E12, immediately after done.
        repeat (8) begin
            normal_frame(- 1);
        end
        @(negedge clk);
        viterbi_enable = 0;
        idle_check(12);
        for (phase = 0; phase <= 11; phase = phase + 1) begin
            @(negedge clk);
            viterbi_enable = 1;
            @(posedge clk);
            #0.1;
            for (e = 1; e <= phase; e = e + 1) begin
                @(negedge clk);
                viterbi_enable = 0;
                @(posedge clk);
                #0.1;
            end
            #0.3;
            rstn = 0;
            release_reset();
            normal_frame(- 1);
            @(negedge clk);
            viterbi_enable = 0;
            idle_check(12);
        end
        $display("PASS: N02 fixed e2f6 -> a7; busy pulses E1-E11, E12 restart, reset E0-E11, R1-R3 ignored, no ghost done; completed=%0d", completed);
        $finish;
    end

    initial begin
        #100000;
        begin
            $display("FAIL: N02 control watchdog");
            $finish;
        end
    end

    initial begin
        clk            = 0;
        rstn           = 0;
        viterbi_enable = 0;
        completed      = 0;
        reset_edges    = 0;
        reset_seen     = 0;
    end
endmodule

`default_nettype wire
