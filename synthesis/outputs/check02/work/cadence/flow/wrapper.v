// Connect five hard macros and preserve their mandatory boundary pin aliases.
module viterbi_top (
    input wire clk,
    input wire rstn,
    input wire viterbi_enable,
    input wire [15:0] input_data,
    output wire [7:0] output_data,
    output wire output_done
);
    wire core_reset_n, core_start, ready, step_en, sample_en, finish_en;
    wire [1:0] winner;
    wire [3:0] decisions;
    wire [5:0] history_s0, history_s1, history_s2, history_s3;

    wire shift_local, east_local;
    wire clk_tail, step_en_src, finish_en_src, result_west_ck, shift_ck, shift_east_ck, result_ck, finish_bar, result_enable;
    CLKBUFX8 top_clk_tail (.A(clk),.Y(clk_tail));
    BUFX16 top_step (.A(step_en_src),.Y(step_en));
    BUFX4 top_finish (.A(finish_en_src),.Y(finish_en));
    INVX1 finish_inv (.A(finish_en),.Y(finish_bar));
    NAND2X1 result_request (.A(core_reset_n),.B(finish_bar),.Y(result_enable));
    ICGX4 result_gate (.CK(clk),.E(result_enable),.ECK(result_ck));
    ICGX4 result_west (.CK(clk),.E(result_enable),.ECK(result_west_ck));
    ICGX4 shift_gate (.CK(clk),.E(step_en),.ECK(shift_local));
    ICGX4 shift_east (.CK(clk),.E(step_en),.ECK(east_local));
    CLKBUFX8 drive_s2 (.A(shift_local), .Y(shift_ck));
    CLKBUFX8 drive_s3 (.A(east_local), .Y(shift_east_ck));

    io_reset io_reset (
        .clk(clk_tail), .rst_n(rstn), .enable_i(viterbi_enable), .ready_i(ready),
        .finish_i(finish_en), .start_o(core_start),
        .core_reset_n_o(core_reset_n), .done_o(output_done)
    );
    controller controller (
        .clk(clk_tail), .rst_n(core_reset_n), .start(core_start),
        .ready(ready), .step_en(step_en_src), .sample_en(sample_en),
        .finish_en(finish_en_src)
    );
    metric_norm metric_norm (
        .clk(clk_tail), .init(sample_en), .update(step_en),
        .first_pairs(input_data[15:12]), .pair_bits({history_s0[5], history_s1[5]}),
        .decisions(decisions), .winner(winner)
    );
    history history (
        .clk(clk), .shift_ck(shift_ck), .shift_east_ck(shift_east_ck), .load(sample_en), .update(step_en), .data_i(input_data[11:0]),
        // Duplicate pair outputs are internally tied to the decision outputs.
        .decisions_i(decisions), .pair_bits_o(),
        .decision_s0(history_s0), .decision_s1(history_s1),
        .decision_s2(history_s2), .decision_s3(history_s3)
    );
    traceback traceback (
        .clk(result_ck), .result_west_ck(result_west_ck), .rst_n(core_reset_n), .finish_i(finish_en), .winner_i(winner),
        .history_s0_i(history_s0), .history_s1_i(history_s1),
        .history_s2_i(history_s2), .history_s3_i(history_s3), .result_o(output_data)
    );
endmodule
