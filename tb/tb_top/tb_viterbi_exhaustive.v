// File-driven whole-decoder check; Python owns encoding, errors and decoding.
`timescale 1ns/1ps
`default_nettype none

module tb_viterbi_exhaustive;
    // DUT stimulus
    reg        clk;
    reg        rstn;
    reg        viterbi_enable;
    reg [15:0] input_data;

    // DUT results
    wire [7:0] output_data;
    wire       output_done;

    // File scoreboard
    integer total_checked;
    integer error_group;
    integer vector_index;

    viterbi_top dut (
        .clk            (clk),
        .rstn           (rstn),
        .viterbi_enable (viterbi_enable),
        .input_data     (input_data),
        .output_data    (output_data),
        .output_done    (output_done)
    );

    always #2.5 clk = ~clk;

    // Drive on falling edges; check registered results after NBA at E11.
    task automatic compare_frame;
        input [15:0] received;
        input [7:0]  expected;
        integer      edge_index;
        reg [7:0] held_result;
        begin
            @(negedge clk);
            held_result    = output_data;
            input_data     = received;
            viterbi_enable = 1'b1;
            @(posedge clk);
            #0.1;
            if (output_done !== 1'b0 || output_data !== held_result) begin
                $display("FAIL: N01 group=%0d index=%0d accept/hold", error_group, vector_index);
                $finish;
            end
            @(negedge clk);
            viterbi_enable = 1'b0;
            for (edge_index = 1; edge_index <= 11; edge_index = edge_index + 1) begin
                @(posedge clk);
                #0.1;
                if (output_done !== (edge_index == 11)) begin
                    $display("FAIL: N01 group=%0d index=%0d done E%0d", error_group, vector_index, edge_index);
                    $finish;
                end
                if (edge_index < 11 && output_data !== held_result) begin
                    $display("FAIL: N01 group=%0d index=%0d early output", error_group, vector_index);
                    $finish;
                end
            end
            if (output_data !== expected) begin
                $display("FAIL: N01 group=%0d index=%0d input=%b expected=%b actual=%b",
                         error_group, vector_index, received, expected, output_data);
                $finish;
            end
            total_checked = total_checked + 1;
        end
    endtask

    // One binary vector per line: exactly 16/8 binary digits plus LF.
    // A malformed, unknown, missing, short or extra vector must fail.
    task automatic compare_files;
        input [8*256-1:0] input_name;
        input [8*256-1:0] output_name;
        input integer    expected_count;
        integer          input_file;
        integer          output_file;
        integer          input_chars;
        integer          output_chars;
        integer          input_status;
        integer          output_status;
        integer          char_index;
        reg [8*64-1:0] input_line;
        reg [8*64-1:0] output_line;
        reg [15:0]     received;
        reg [7:0]      expected;
        begin
            input_file  = $fopen(input_name, "r");
            output_file = $fopen(output_name, "r");
            if (input_file == 0 || output_file == 0) begin
                $display("FAIL: N01 group=%0d missing input/output file", error_group);
                $finish;
            end
            for (vector_index = 0; vector_index < expected_count; vector_index = vector_index + 1) begin
                input_chars  = $fgets(input_line, input_file);
                output_chars = $fgets(output_line, output_file);
                if (input_chars != 17 || output_chars != 9 ||
                    input_line[7:0] !== 8'h0a || output_line[7:0] !== 8'h0a) begin
                    $display("FAIL: N01 group=%0d index=%0d missing/invalid vector line", error_group, vector_index);
                    $finish;
                end
                for (char_index = 1; char_index <= 16; char_index = char_index + 1) begin
                    if (input_line[char_index*8 +: 8] !== 8'h30 &&
                        input_line[char_index*8 +: 8] !== 8'h31) begin
                        $display("FAIL: N01 group=%0d index=%0d input is not binary", error_group, vector_index);
                        $finish;
                    end
                end
                for (char_index = 1; char_index <= 8; char_index = char_index + 1) begin
                    if (output_line[char_index*8 +: 8] !== 8'h30 &&
                        output_line[char_index*8 +: 8] !== 8'h31) begin
                        $display("FAIL: N01 group=%0d index=%0d output is not binary", error_group, vector_index);
                        $finish;
                    end
                end
                input_status  = $sscanf(input_line, "%b", received);
                output_status = $sscanf(output_line, "%b", expected);
                if (input_status != 1 || output_status != 1) begin
                    $display("FAIL: N01 group=%0d index=%0d vector parse", error_group, vector_index);
                    $finish;
                end
                compare_frame(received, expected);
            end
            if ($fgetc(input_file) != -1 || $fgetc(output_file) != -1) begin
                $display("FAIL: N01 group=%0d extra input/output vectors", error_group);
                $finish;
            end
            $fclose(input_file);
            $fclose(output_file);
            $display("PASS: N01 errors=%0d checked=%0d", error_group, expected_count);
        end
    endtask

    // N01.0: All 256 source bytes, no flipped bits.
    // N01.1: All 16 single-bit masks for each byte: 4096 vectors.
    // N01.2: All 120 two-bit masks for each byte: 30720 vectors.
    // N01.3: All 560 three-bit masks for each byte: 143360 vectors.
    initial begin
        clk            = 1'b0;
        rstn           = 1'b0;
        viterbi_enable = 1'b0;
        input_data     = 16'd0;
        total_checked  = 0;
        error_group    = 0;
        vector_index   = 0;
        repeat (3) begin
            @(negedge clk);
        end
        rstn = 1'b1;
        repeat (4) begin
            @(posedge clk);
        end

        // N01.0-N01.3: Read Python-generated input and expected output only.
        compare_files("data/input_0errors.txt", "data/output_0errors.txt", 256);
        error_group = 1;
        compare_files("data/input_1errors.txt", "data/output_1errors.txt", 4096);
        error_group = 2;
        compare_files("data/input_2errors.txt", "data/output_2errors.txt", 30720);
        error_group = 3;
        compare_files("data/input_3errors.txt", "data/output_3errors.txt", 143360);
        repeat (12) begin
            @(posedge clk);
            #0.1;
            if (output_done !== 1'b0) begin
                $display("FAIL: N01 extra done after final vector");
                $finish;
            end
        end
        if (total_checked != 178432) begin
            $display("FAIL: N01 total=%0d expected=178432", total_checked);
            $finish;
        end
        $display("PASS: N01 four file pairs; total=%0d; E1/E11/II12", total_checked);
        $finish;
    end

    // N01: Bound every file/clock wait independently of the host timeout.
    initial begin
        #12000000;
        $display("FAIL: N01 watchdog");
        $finish;
    end
endmodule

`default_nettype wire
