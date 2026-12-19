// Connect five separately mapped block interfaces.
module viterbi_top (
    input wire clk,
    input wire rstn,
    input wire viterbi_enable,
    input wire [15:0] input_data,
    output wire [7:0] output_data,
    output wire output_done
);
    wire core_reset_n, core_start, ready, step_en, sample_en, finish_en;
    wire [1:0] queued_pair, winner;
    wire [3:0] decisions;
    wire [5:0] history_s0, history_s1, history_s2, history_s3;

    io_reset io_reset (
        .clk(clk), .rst_n(rstn), .enable_i(viterbi_enable), .ready_i(ready),
        .finish_i(finish_en), .start_o(core_start),
        .core_reset_n_o(core_reset_n), .done_o(output_done)
    );
    controller controller (
        .clk(clk), .rst_n(core_reset_n), .start(core_start),
        .ready(ready), .step_en(step_en), .sample_en(sample_en),
        .finish_en(finish_en)
    );
    metric_norm metric_norm (
        .clk(clk), .init(sample_en), .update(step_en),
        .first_pairs(input_data[15:12]), .pair_bits(queued_pair),
        .decisions(decisions), .winner(winner)
    );
    history history (
        .clk(clk), .load(sample_en), .update(step_en), .data_i(input_data[11:0]),
        .decisions_i(decisions), .pair_bits_o(queued_pair),
        .decision_s0(history_s0), .decision_s1(history_s1),
        .decision_s2(history_s2), .decision_s3(history_s3)
    );
    traceback traceback (
        .clk(clk), .rst_n(core_reset_n), .finish_i(finish_en), .winner_i(winner),
        .history_s0_i(history_s0), .history_s1_i(history_s1),
        .history_s2_i(history_s2), .history_s3_i(history_s3), .result_o(output_data)
    );
endmodule
