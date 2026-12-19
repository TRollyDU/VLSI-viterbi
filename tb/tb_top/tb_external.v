`timescale 1ns/1ps
module tb_external;
initial begin $dumpfile("activity.vcd"); $dumpvars(1,dut);  end
reg clk;
    reg rstn;
    reg viterbi_enable;
    reg [15:0] input_data;
    wire [7:0] output_data;
    wire output_done;
    reg [7:0] oracle [0:65535];
    reg [15:0] clean_codewords [0:255];
    reg [7:0] expected;
    integer word_index;
    integer phase_index;
    integer edge_index;
    integer frames;

    viterbi_top dut (
        .clk(clk),
        .rstn(rstn),
        .viterbi_enable(viterbi_enable),
        .input_data(input_data),
        .output_data(output_data),
        .output_done(output_done)
    );
    always #2.5 clk = ~clk;

    task fail;
        input [1279:0] reason;
        begin
            $display("FAIL: EXT_CONTRACT %0s word=%h frames=%0d", reason, input_data, frames);
            $finish;
        end
    endtask

    task reset_design;
        integer n;
        begin
            @(negedge clk);
            rstn = 1'b0;
            viterbi_enable = 1'b0;
            #0.1;
            if (output_done !== 1'b0) begin
                fail("RST01 asynchronous done mask");
            end
            repeat (4) @(negedge clk);
            rstn = 1'b1;
            for (n = 1; n <= 3; n = n + 1) begin
                viterbi_enable = (n != 2);
                @(posedge clk); #0.1;
                if (output_done !== 1'b0) begin
                    fail("RST02 release warmup");
                end
                @(negedge clk);
            end
            viterbi_enable = 1'b0;
            repeat (4) begin
                @(posedge clk); #0.1;
                if (output_done !== 1'b0) begin
                    fail("RST03 aborted frame must not finish");
                end
            end
        end
    endtask

    task frame;
        input [15:0] received;
        input [7:0] answer;
        input integer busy_pulse;
        integer e;
        reg [7:0] held;
        begin
            // EXT01 E0 accept, delayed E1 capture, E11 result, II12.
            @(negedge clk);
            held = output_data;
            viterbi_enable = 1'b1;
            input_data = ~received;
            @(posedge clk); #0.1;
            if (output_done !== 1'b0 || output_data !== held) begin
                fail("EXT01 E0 accept and output hold");
            end
            for (e = 1; e <= 11; e = e + 1) begin
                @(negedge clk);
                viterbi_enable = (e == busy_pulse);
                input_data = (e == 1) ? received : ~received;
                @(posedge clk); #0.1;
                if (output_done !== (e == 11)) begin
                    fail("EXT02 exact E11 latency");
                end
                if (e < 11 && output_data !== held) begin
                    fail("EXT03 output holds during busy");
                end
                if (e == 11 && output_data !== answer) begin
                    $display("EXT04 received=%h got=%h expected=%h", received, output_data, answer);
                    fail("EXT04 integer oracle mismatch");
                end
            end
            frames = frames + 1;
        end
    endtask

`ifdef CHECK_MCP_NORM
    integer mcp_cycle;
    integer mcp_captures;
    integer mcp_last_update;
    reg mcp_work;
    reg [63:0] mcp_previous;
    reg mcp_have_previous;
    initial begin
        mcp_cycle = 0;
        mcp_captures = 0;
        $display("MCP_NORM_CHECK_ENABLED");
        mcp_last_update = -100;
        mcp_previous = 64'd0;
        mcp_have_previous = 1'b0;
    end
    // MCP01 Functional capture must be four edges after the last source update.
    always @(posedge clk) begin
        mcp_cycle = mcp_cycle + 1;
        mcp_work = dut.metrics.init || dut.metrics.update;
        if (mcp_work) begin
            mcp_last_update = mcp_cycle;
        end
        if (dut.core_reset_n && dut.finish_en) begin
            mcp_captures = mcp_captures + 1;
            if (mcp_cycle - mcp_last_update < 4) begin
                fail("MCP01 fewer than four data cycles before result capture");
            end
        end
        #0.1;
        if (!mcp_work && mcp_have_previous) begin
            if ({dut.metrics.pm_s0,dut.metrics.pm_s1,dut.metrics.pm_s2,dut.metrics.pm_s3,
                 dut.smu_ins.decision_s0,dut.smu_ins.decision_s1,dut.smu_ins.decision_s2,dut.smu_ins.decision_s3} !== mcp_previous) begin
                fail("MCP02 data sources changed without update enable");
            end
        end
        mcp_previous = {dut.metrics.pm_s0,dut.metrics.pm_s1,dut.metrics.pm_s2,dut.metrics.pm_s3,
                        dut.smu_ins.decision_s0,dut.smu_ins.decision_s1,dut.smu_ins.decision_s2,dut.smu_ins.decision_s3};
        mcp_have_previous = 1'b1;
    end
`endif

    initial begin
        clk = 1'b0;
        rstn = 1'b0;
        viterbi_enable = 1'b0;
        input_data = 16'd0;
        frames = 0;
        $readmemh("oracle.hex", oracle);
        $readmemh("clean_codewords.hex", clean_codewords);
        reset_design();
        // EXT05 Exhaustive received words and clean encoder words.
        for (word_index = 0; word_index < 65536; word_index = word_index + 1) begin
            expected = oracle[word_index];
            if (word_index == 0 && $test$plusargs("INJECT_EXPECTED_ERROR")) begin
                expected = expected ^ 8'h01;
            end
            frame(word_index[15:0], expected, -1);
        end
        for (word_index = 0; word_index < 256; word_index = word_index + 1) begin
            frame(clean_codewords[word_index], word_index[7:0], -1);
        end
        // EXT06 Busy pulses at every forbidden edge.
        for (phase_index = 1; phase_index <= 11; phase_index = phase_index + 1) begin
            frame(16'he2f6, 8'ha7, phase_index);
        end
        // EXT07 Reset abort at each transaction edge and restart.
        for (phase_index = 0; phase_index <= 10; phase_index = phase_index + 1) begin
            @(negedge clk);
            viterbi_enable = 1'b1;
            @(posedge clk); #0.1;
            for (edge_index = 1; edge_index <= phase_index; edge_index = edge_index + 1) begin
                @(negedge clk); viterbi_enable = 1'b0;
                @(posedge clk); #0.1;
            end
            reset_design();
            frame(16'he2f6, 8'ha7, -1);
        end
        @(negedge clk); viterbi_enable = 1'b0;
        repeat (20) begin
            @(posedge clk); #0.1;
            if (output_done !== 1'b0) begin
                fail("EXT08 no pending or repeated done");
            end
        end
`ifdef CHECK_MCP_NORM
        $display("MCP_CHECKED_CAPTURES=%0d", mcp_captures);
        if (mcp_captures < frames) begin
            fail("MCP03 capture monitor coverage");
        end
`endif
        $display("PASS: EXT_CONTRACT 65536 received +256 clean; E1/E11/II12; busy/hold/reset; frames=%0d", frames);
        $finish;
    end
endmodule
